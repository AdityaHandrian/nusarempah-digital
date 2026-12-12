import 'dart:convert';

import 'package:nusarempah_protokol/protokol.dart';

import 'aturan_iterasi2.dart';
import 'aturan_iterasi3.dart';
import 'keamanan.dart';
import 'penyimpanan.dart';
import 'slip.dart';

/// Penolakan aturan bisnis untuk satu rekaman.
class Penolakan implements Exception {
  Penolakan(this.alasan);
  final String alasan;
  @override
  String toString() => alasan;
}

/// Pemeriksa aturan bisnis per entitas sebelum rekaman disimpan.
typedef Pemeriksa = Future<void> Function(SesiPenyimpanan s, Rekaman r, Klaim k);

/// Tindakan setelah rekaman baru tersimpan, di transaksi yang sama
/// (misalnya membuat slip untuk petani).
typedef Pasca = Future<void> Function(SesiPenyimpanan s, Rekaman disimpan);

/// Logika sinkronisasi server: izin (N4), aturan konflik (R1), sifat
/// append-only catatan transaksi (N3), dan aturan bisnis per entitas.
class LayananSinkron {
  LayananSinkron(this._simpan, {DateTime Function()? jam, PembuatSlip? slip})
      : _jam = jam ?? (() => DateTime.now().toUtc()),
        slip = slip ?? PembuatSlip(PengirimSlipSimulasi(), jam: jam) {
    for (final m in [_pemeriksaIterasi1, pemeriksaIterasi2, pemeriksaIterasi3]) {
      m.forEach((e, f) => _pemeriksa.putIfAbsent(e, () => []).add(f));
    }
    _pasca[Entitas.pembelian] = this.slip.pembelian;
    _pasca[Entitas.pembatalan] = this.slip.pembatalan;
    _pasca.addAll(pascaIterasi3);
  }

  final Penyimpanan _simpan;
  final DateTime Function() _jam;
  final PembuatSlip slip;
  final _pemeriksa = <String, List<Pemeriksa>>{};
  final _pasca = <String, Pasca>{};

  Future<void> _periksa(SesiPenyimpanan s, Rekaman r, Klaim k) async {
    for (final f in _pemeriksa[r.entitas] ?? const <Pemeriksa>[]) {
      await f(s, r, k);
    }
  }

  Future<List<HasilKirim>> kirim(Klaim k, List<Rekaman> masuk) => _simpan.transaksi((s) async {
        final hasil = <HasilKirim>[];
        for (final r in masuk) {
          hasil.add(await _prosesSatu(s, k, r));
        }
        return hasil;
      });

  Future<HasilKirim> _prosesSatu(SesiPenyimpanan s, Klaim k, Rekaman asli) async {
    HasilKirim tolak(String alasan) =>
        HasilKirim(entitas: asli.entitas, id: asli.id, status: StatusKirim.ditolak, alasan: alasan);

    final def = Entitas.cari(asli.entitas);
    if (def == null) return tolak('Entitas tidak dikenal');
    if (!def.izinkan(k.peran)) return tolak('Peran ${k.peran.label} tidak berhak mengubah ${asli.entitas}');
    if (!k.peran.lintasKecamatan && asli.kecamatan != k.kecamatan) {
      return tolak('Data di luar kecamatan pengguna');
    }

    // Identitas diambil dari token, bukan dari isi kiriman. Jam perangkat yang
    // maju tidak boleh membuat sebuah versi selalu menang konflik.
    final sekarang = _jam();
    final r = Rekaman(
      entitas: asli.entitas,
      id: asli.id,
      data: asli.data,
      kecamatan: asli.kecamatan,
      diubahPada: asli.diubahPada.isAfter(sekarang) ? sekarang : asli.diubahPada,
      diubahOleh: k.penggunaId,
      peran: k.peran,
      seqDasar: asli.seqDasar,
    );

    final ada = await s.ambil(r.entitas, r.id);

    if (def.sifat == SifatEntitas.catatan) {
      if (ada != null) {
        // Pengiriman ulang dengan isi yang sama aman (idempoten).
        if (jsonEncode(ada.data) == jsonEncode(r.data)) {
          return HasilKirim(entitas: r.entitas, id: r.id, status: StatusKirim.diterima, seq: ada.seq);
        }
        return tolak('Catatan transaksi tidak boleh diubah. Gunakan pembatalan.');
      }
      try {
        await _periksa(s, r, k);
      } on Penolakan catch (e) {
        return tolak(e.alasan);
      }
      final disimpan = await s.simpan(r);
      await _pasca[r.entitas]?.call(s, disimpan);
      return HasilKirim(entitas: r.entitas, id: r.id, status: StatusKirim.diterima, seq: disimpan.seq);
    }

    // Data master.
    try {
      await _periksa(s, r, k);
    } on Penolakan catch (e) {
      return tolak(e.alasan);
    }
    if (ada == null || !berbasisVersiLama(ada, r)) {
      final disimpan = await s.simpan(r);
      return HasilKirim(entitas: r.entitas, id: r.id, status: StatusKirim.diterima, seq: disimpan.seq);
    }
    if (pilihPemenang(ada, r) == Pemenang.masuk) {
      final disimpan = await s.simpan(r);
      await s.catatKonflik(kalah: ada, pemenang: disimpan);
      return HasilKirim(entitas: r.entitas, id: r.id, status: StatusKirim.diterima, seq: disimpan.seq);
    }
    await s.catatKonflik(kalah: r, pemenang: ada);
    return HasilKirim(entitas: r.entitas, id: r.id, status: StatusKirim.kalah, seq: ada.seq, pemenang: ada);
  }

  Future<({List<Rekaman> rekaman, int seqAkhir, bool masihAda})> tarik(Klaim k, {required int sejak, int batas = 500}) async {
    final l = await _simpan.tarik(
        sejak: sejak, kecamatan: k.peran.lintasKecamatan ? null : k.kecamatan, batas: batas, kecuali: Entitas.tidakDitarik);
    return (rekaman: l, seqAkhir: l.isEmpty ? sejak : l.last.seq!, masihAda: l.length >= batas);
  }

  // ---------------------------------------------------------------------------
  // Aturan bisnis iterasi 1
  // ---------------------------------------------------------------------------

  static num? _angka(Rekaman r, String kunci) => r.data[kunci] as num?;

  static final Map<String, Pemeriksa> _pemeriksaIterasi1 = {
    Entitas.petani: (s, r, k) async {
      final nama = (r.data['nama'] as String?)?.trim() ?? '';
      if (nama.isEmpty) throw Penolakan('Nama petani wajib diisi');
      // Kebijakan data: petani harus menyetujui sebelum didaftarkan (Soal 3d, N9).
      if (r.data['persetujuan_data'] != true) throw Penolakan('Persetujuan data petani belum dicatat');
    },
    Entitas.lahan: (s, r, k) async {
      final petaniId = r.data['petani_id'] as String?;
      if (petaniId == null || await s.ambil(Entitas.petani, petaniId) == null) {
        throw Penolakan('Petani pemilik lahan tidak ditemukan');
      }
    },
    Entitas.pembelian: (s, r, k) async {
      final berat = _angka(r, 'berat_bersih_kg');
      final harga = _angka(r, 'harga_per_kg');
      if (berat == null || berat <= 0) throw Penolakan('Berat bersih harus lebih dari 0');
      if (harga == null || harga < 0) throw Penolakan('Harga tidak valid');
      final petaniId = r.data['petani_id'] as String?;
      if (petaniId == null || await s.ambil(Entitas.petani, petaniId) == null) {
        throw Penolakan('Petani tidak ditemukan');
      }
    },
    Entitas.pembatalan: (s, r, k) async {
      final beli = await s.ambil(Entitas.pembelian, r.id);
      if (beli == null) throw Penolakan('Pembelian yang dibatalkan tidak ditemukan');
      if (k.peran == Peran.agen && beli.diubahOleh != k.penggunaId) {
        throw Penolakan('Agen hanya boleh membatalkan pembelian yang dicatatnya sendiri');
      }
      if (await s.ambil(Entitas.penerimaan, r.id) != null) {
        throw Penolakan('Pembelian sudah diterima gudang sehingga tidak bisa dibatalkan');
      }
    },
    Entitas.penerimaan: (s, r, k) async {
      if (await s.ambil(Entitas.pembelian, r.id) == null) throw Penolakan('Pembelian tidak ditemukan');
      if (await s.ambil(Entitas.pembatalan, r.id) != null) throw Penolakan('Pembelian sudah dibatalkan');
      final berat = _angka(r, 'berat_terima_kg');
      if (berat == null || berat < 0) throw Penolakan('Berat terima tidak valid');
    },
    Entitas.mutasiStok: (s, r, k) async {
      final berat = _angka(r, 'berat_kg');
      if (berat == null || berat == 0) throw Penolakan('Berat mutasi tidak boleh 0');
    },
  };
}
