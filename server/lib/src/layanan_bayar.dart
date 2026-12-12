import 'package:nusarempah_protokol/protokol.dart';

import 'keamanan.dart';
import 'penyimpanan.dart';
import 'slip.dart';

/// Pelanggaran aturan pembayaran yang dilaporkan ke klien.
class GalatBayar implements Exception {
  GalatBayar(this.pesan);
  final String pesan;
  @override
  String toString() => pesan;
}

/// Satu baris daftar pembayaran beserta status saat ini (F5).
class BarisBayar {
  BarisBayar({required this.beli, required this.status, this.diterimaPada, this.peristiwa = const []});
  final Rekaman beli;
  final StatusBayar status;
  final DateTime? diterimaPada;
  final List<Rekaman> peristiwa;

  Map<String, Object?> toJson() => {
        'pembelian_id': beli.id,
        'no_nota': beli.data['no_nota'],
        'petani_nama': beli.data['petani_nama'],
        'kecamatan': beli.kecamatan,
        'total_rp': beli.data['total_rp'],
        'status': status.kode,
        'diterima_pada': diterimaPada?.toIso8601String(),
      };
}

/// Hasil impor mutasi bank.
class HasilImpor {
  int dibayar = 0, gagal = 0, sudahTercatat = 0;
  final tidakCocok = <String>[];
  Map<String, Object?> toJson() =>
      {'dibayar': dibayar, 'gagal': gagal, 'sudah_tercatat': sudahTercatat, 'tidak_cocok': tidakCocok};
}

/// Alur pembayaran (F5, F6, ADR 6 integrasi periodik dengan berkas bank):
/// barang diterima → disetujui keuangan → diekspor ke berkas transfer bank →
/// mutasi bank diimpor dan dicocokkan → dibayar (atau gagal).
///
/// Setiap perubahan status dicatat sebagai peristiwa `status_bayar` yang
/// tidak pernah diubah (jejak audit), lalu ikut tersinkron ke perangkat.
class LayananBayar {
  LayananBayar(this._simpan, {required PembuatSlip slip, DateTime Function()? jam})
      : _slip = slip,
        _jam = jam ?? (() => DateTime.now().toUtc());

  final Penyimpanan _simpan;
  final PembuatSlip _slip;
  final DateTime Function() _jam;

  static final _pola = RegExp(r'NR-([A-Za-z0-9-]+)');

  static String berita(String noNota) => 'NR-$noNota';

  void _wajibKeuangan(Klaim k) {
    if (k.peran != Peran.keuangan) throw GalatBayar('Hanya bagian keuangan yang memproses pembayaran');
  }

  /// Daftar pembelian beserta status bayarnya.
  Future<List<BarisBayar>> daftar({String? kecamatan, StatusBayar? status}) async {
    final beli = await _simpan.semua(Entitas.pembelian, kecamatan: kecamatan);
    final batal = {for (final r in await _simpan.semua(Entitas.pembatalan, kecamatan: kecamatan)) r.id};
    final terima = {for (final r in await _simpan.semua(Entitas.penerimaan, kecamatan: kecamatan)) r.id: r};
    final peristiwa = <String, List<Rekaman>>{};
    for (final r in await _simpan.semua(Entitas.statusBayar, kecamatan: kecamatan)) {
      (peristiwa[r.data['pembelian_id']! as String] ??= []).add(r);
    }
    final hasil = <BarisBayar>[];
    for (final b in beli) {
      final ev = (peristiwa[b.id] ?? [])..sort(_urutPeristiwa);
      final st = statusBayarSaatIni(
        dibatalkan: batal.contains(b.id),
        diterima: terima.containsKey(b.id),
        peristiwaTerakhir: ev.isEmpty ? null : ev.last.data['status'] as String,
      );
      if (status != null && st != status) continue;
      hasil.add(BarisBayar(beli: b, status: st, diterimaPada: terima[b.id]?.diubahPada, peristiwa: ev));
    }
    hasil.sort((a, b) => a.beli.diubahPada.compareTo(b.beli.diubahPada));
    return hasil;
  }

  static int _urutPeristiwa(Rekaman a, Rekaman b) =>
      (a.data['urutan'] as int).compareTo(b.data['urutan'] as int);

  Future<void> _catat(SesiPenyimpanan s, Klaim k, BarisBayar b, StatusBayar baru,
      {String? batch, DateTime? tanggalBank, String? keterangan}) async {
    final urutan = b.peristiwa.length + 1;
    await s.simpan(Rekaman(
      entitas: Entitas.statusBayar,
      id: 'sb-${b.beli.id}-$urutan',
      data: {
        'pembelian_id': b.beli.id,
        'status': baru.kode,
        'urutan': urutan,
        'batch': batch,
        'tanggal_bank': tanggalBank?.toIso8601String(),
        'keterangan': keterangan,
        'oleh_kode': k.kode,
      },
      kecamatan: b.beli.kecamatan,
      diubahPada: _jam(),
      diubahOleh: k.penggunaId,
      peran: k.peran,
    ));
  }

  Future<Map<String, BarisBayar>> _petakan(Iterable<String> ids) async {
    final semua = {for (final b in await daftar()) b.beli.id: b};
    return {for (final id in ids) if (semua[id] != null) id: semua[id]!};
  }

  /// Menyetujui pembayaran untuk pembelian yang sudah diterima gudang.
  Future<({int disetujui, List<String> dilewati})> setujui(Klaim k, List<String> ids) async {
    _wajibKeuangan(k);
    final peta = await _petakan(ids);
    final dilewati = <String>[];
    var n = 0;
    await _simpan.transaksi((s) async {
      for (final id in ids) {
        final b = peta[id];
        if (b == null || !b.status.bolehMenjadi(StatusBayar.disetujui)) {
          dilewati.add(id);
          continue;
        }
        await _catat(s, k, b, StatusBayar.disetujui);
        n++;
      }
    });
    return (disetujui: n, dilewati: dilewati);
  }

  /// Membuat berkas transfer massal (CSV) untuk semua pembelian berstatus
  /// disetujui, lalu menandainya diekspor. Pembelian yang petaninya belum
  /// punya rekening dilewati dan dilaporkan.
  Future<({String batch, String csv, int jumlah, int totalRp, List<String> tanpaRekening})> ekspor(Klaim k) async {
    _wajibKeuangan(k);
    final siap = await daftar(status: StatusBayar.disetujui);
    final batch = 'TRF-${_jam().toIso8601String().substring(0, 19).replaceAll(RegExp('[-:T]'), '')}';
    final baris = <String>['no,nama_bank,no_rekening,nama_rekening,jumlah,berita'];
    final tanpa = <String>[];
    var no = 0, total = 0;
    await _simpan.transaksi((s) async {
      for (final b in siap) {
        final p = await s.ambil(Entitas.petani, b.beli.data['petani_id'] as String? ?? '');
        final rek = p?.data['no_rekening'] as String?;
        final bank = p?.data['bank'] as String?;
        if (rek == null || rek.trim().isEmpty || bank == null) {
          tanpa.add(b.beli.data['no_nota'] as String? ?? b.beli.id);
          continue;
        }
        final jumlah = (b.beli.data['total_rp'] as num).round();
        no++;
        total += jumlah;
        baris.add([
          '$no',
          _csv(bank),
          _csv(rek.replaceAll(RegExp(r'\s'), '')),
          _csv((p!.data['nama_rekening'] as String?) ?? (p.data['nama'] as String? ?? '')),
          '$jumlah',
          berita(b.beli.data['no_nota'] as String? ?? b.beli.id),
        ].join(','));
        await _catat(s, k, b, StatusBayar.diekspor, batch: batch);
      }
    });
    return (batch: batch, csv: '${baris.join('\n')}\n', jumlah: no, totalRp: total, tanpaRekening: tanpa);
  }

  /// Mengimpor mutasi bank (CSV `tanggal,keterangan,jumlah`). Baris yang
  /// beritanya memuat `NR-<no nota>` dan jumlahnya sama dicatat dibayar.
  /// Baris berisi kata RETUR/GAGAL dicatat sebagai transfer gagal.
  Future<HasilImpor> imporMutasi(Klaim k, String csv) async {
    _wajibKeuangan(k);
    final hasil = HasilImpor();
    final perNota = {
      for (final b in await daftar()) (b.beli.data['no_nota'] as String? ?? b.beli.id): b,
    };
    final baris = csv.split(RegExp(r'\r?\n')).map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
    if (baris.isEmpty) throw GalatBayar('Berkas mutasi kosong');
    await _simpan.transaksi((s) async {
      for (final l in baris) {
        final kol = _pecahCsv(l);
        if (kol.length < 3) continue;
        final tanggal = DateTime.tryParse(kol[0]);
        if (tanggal == null) continue; // baris judul atau tidak terbaca
        final m = _pola.firstMatch(kol[1]);
        final jumlah = num.tryParse(kol[2].replaceAll(RegExp(r'[^0-9.\-]'), ''));
        final b = m == null ? null : perNota[m.group(1)];
        if (b == null || jumlah == null) {
          hasil.tidakCocok.add(l);
          continue;
        }
        final gagal = RegExp('RETUR|GAGAL', caseSensitive: false).hasMatch(kol[1]);
        final tujuan = gagal ? StatusBayar.gagal : StatusBayar.dibayar;
        if (b.status == tujuan) {
          hasil.sudahTercatat++;
          continue;
        }
        if (!b.status.bolehMenjadi(tujuan) || (!gagal && jumlah.abs().round() != (b.beli.data['total_rp'] as num).round())) {
          hasil.tidakCocok.add(l);
          continue;
        }
        final tgl = DateTime.utc(tanggal.year, tanggal.month, tanggal.day, tanggal.hour, tanggal.minute);
        await _catat(s, k, b, tujuan, tanggalBank: tgl, keterangan: kol[1]);
        if (gagal) {
          hasil.gagal++;
        } else {
          hasil.dibayar++;
          await _slip.pembayaran(s, b.beli, tgl);
        }
      }
    });
    return hasil;
  }

  /// Khusus mode demo: membuat berkas mutasi seolah-olah dari bank untuk
  /// semua pembayaran yang sedang diekspor, supaya alur F6 bisa diperagakan
  /// tanpa rekening bank sungguhan.
  Future<String> simulasiMutasi(Klaim k) async {
    _wajibKeuangan(k);
    final t = _jam();
    final baris = ['tanggal,keterangan,jumlah'];
    for (final b in await daftar(status: StatusBayar.diekspor)) {
      baris.add('${t.toIso8601String()},TRF ${berita(b.beli.data['no_nota'] as String? ?? b.beli.id)},${(b.beli.data['total_rp'] as num).round()}');
    }
    return '${baris.join('\n')}\n';
  }

  static String _csv(String s) => s.contains(RegExp('[,"\n]')) ? '"${s.replaceAll('"', '""')}"' : s;

  static List<String> _pecahCsv(String l) {
    final hasil = <String>[];
    final b = StringBuffer();
    var kutip = false;
    for (var i = 0; i < l.length; i++) {
      final c = l[i];
      if (c == '"') {
        if (kutip && i + 1 < l.length && l[i + 1] == '"') {
          b.write('"');
          i++;
        } else {
          kutip = !kutip;
        }
      } else if (c == ',' && !kutip) {
        hasil.add(b.toString().trim());
        b.clear();
      } else {
        b.write(c);
      }
    }
    hasil.add(b.toString().trim());
    return hasil;
  }
}
