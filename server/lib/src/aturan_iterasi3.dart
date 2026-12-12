import 'package:nusarempah_protokol/protokol.dart';

import 'aturan_iterasi2.dart';
import 'keamanan.dart';
import 'layanan_sinkron.dart';
import 'penyimpanan.dart';

/// Aturan bisnis iterasi 3: batch dengan daftar transaksi asal (F11, ADR 5),
/// pengiriman (F12), hasil penerimaan pembeli (F8), dan uji telusur.
///
/// Keunikan lintas rekaman (satu pembelian hanya di satu batch, satu batch
/// hanya sekali dikirim) dijaga lewat rekaman [Entitas.indeksUnik] yang
/// ditulis di transaksi yang sama dengan rekaman asalnya.
final Map<String, Pemeriksa> pemeriksaIterasi3 = {
  Entitas.batch: (s, r, k) async {
    final d = r.data;
    if (QrBatch.kodeDari(d['kode'] as String? ?? '') != d['kode']) throw Penolakan('Kode batch tidak valid');
    final kom = d['komoditas'] as String? ?? '';
    final grade = d['grade'] as String? ?? '';
    if (await s.ambil(Entitas.standarGrade, idStandarGrade(kom, grade)) == null) throw Penolakan('Komoditas atau grade batch tidak sesuai standar');
    final ids = _daftar(d['pembelian_ids']);
    if (ids.isEmpty) throw Penolakan('Batch harus berisi minimal satu pembelian');
    if (ids.length > 500) throw Penolakan('Batch terlalu besar (maksimal 500 pembelian)');
    if (ids.toSet().length != ids.length) throw Penolakan('Pembelian ganda di dalam batch');
    var total = 0.0;
    for (final id in ids) {
      final beli = await s.ambil(Entitas.pembelian, id);
      final terima = await s.ambil(Entitas.penerimaan, id);
      if (beli == null || terima == null) throw Penolakan('Pembelian $id belum diterima gudang');
      if (beli.kecamatan != r.kecamatan) throw Penolakan('Pembelian dari kecamatan lain tidak bisa masuk batch ini');
      if (await s.ambil(Entitas.pembatalan, id) != null) throw Penolakan('Pembelian ${beli.data['no_nota']} sudah dibatalkan');
      if (beli.data['komoditas'] != kom) throw Penolakan('Komoditas ${beli.data['no_nota']} berbeda dengan batch');
      final g = terima.data['grade_gudang'] ?? beli.data['grade'];
      if (g != grade) throw Penolakan('Grade ${beli.data['no_nota']} berbeda dengan batch');
      final lain = await s.ambil(Entitas.indeksUnik, _anggota(id));
      if (lain != null) throw Penolakan('Pembelian ${beli.data['no_nota']} sudah ada di batch ${lain.data['kode']}');
      total += (terima.data['berat_terima_kg'] as num).toDouble();
    }
    final berat = (d['berat_kg'] as num?)?.toDouble();
    if (berat == null || (berat - total).abs() > 0.01) throw Penolakan('Berat batch tidak sama dengan jumlah berat terima');
  },
  Entitas.pengiriman: (s, r, k) async {
    final d = r.data;
    if ((d['no_surat_jalan'] as String? ?? '').trim().isEmpty) throw Penolakan('Nomor surat jalan wajib diisi');
    if ((d['pembeli'] as String? ?? '').trim().isEmpty) throw Penolakan('Nama pembeli wajib diisi');
    final ids = _daftar(d['batch_ids']);
    if (ids.isEmpty) throw Penolakan('Pengiriman harus berisi minimal satu batch');
    if (ids.toSet().length != ids.length) throw Penolakan('Batch ganda di dalam pengiriman');
    var total = 0.0;
    for (final id in ids) {
      final b = await s.ambil(Entitas.batch, id);
      if (b == null) throw Penolakan('Batch tidak ditemukan');
      if (b.kecamatan != r.kecamatan) throw Penolakan('Batch dari gudang lain');
      final lain = await s.ambil(Entitas.indeksUnik, _terkirim(id));
      if (lain != null) throw Penolakan('Batch ${b.data['kode']} sudah dikirim (${lain.data['no_surat_jalan']})');
      total += (b.data['berat_kg'] as num).toDouble();
    }
    final berat = (d['berat_kg'] as num?)?.toDouble();
    if (berat == null || (berat - total).abs() > 0.01) throw Penolakan('Berat pengiriman tidak sama dengan jumlah berat batch');
  },
  Entitas.mutasiStok: (s, r, k) async {
    // Stok keluar karena pengiriman harus merujuk ke pengiriman yang sah, supaya
    // pengiriman yang ditolak tidak meninggalkan stok keluar.
    if (r.data['jenis'] != 'kirim') return;
    final p = await s.ambil(Entitas.pengiriman, r.data['ref_id'] as String? ?? '');
    if (p == null || p.kecamatan != r.kecamatan) throw Penolakan('Pengiriman untuk stok keluar ini tidak ditemukan');
  },
  Entitas.hasilPembeli: (s, r, k) async {
    final d = r.data;
    final kirim = await s.ambil(Entitas.pengiriman, d['pengiriman_id'] as String? ?? '');
    if (kirim == null) throw Penolakan('Pengiriman tidak ditemukan');
    if (r.id != kirim.id) throw Penolakan('Hasil pembeli harus memakai ID pengiriman');
    if (r.kecamatan != kirim.kecamatan) throw Penolakan('Kecamatan hasil pembeli tidak sesuai pengiriman');
    if (DateTime.tryParse(d['tanggal_terima'] as String? ?? '') == null) throw Penolakan('Tanggal terima pembeli tidak valid');
    final item = (d['item'] as List?)?.whereType<Map<String, Object?>>().toList() ?? const <Map<String, Object?>>[];
    final batchKirim = _daftar(kirim.data['batch_ids']).toSet();
    final batchHasil = {for (final i in item) i['batch_id']};
    if (batchHasil.length != item.length || !batchHasil.containsAll(batchKirim) || !batchKirim.containsAll(batchHasil)) {
      throw Penolakan('Hasil pembeli harus mencakup setiap batch di pengiriman tepat satu kali');
    }
    for (final i in item) {
      final terima = (i['berat_diterima_kg'] as num?)?.toDouble();
      final tolak = (i['berat_ditolak_kg'] as num?)?.toDouble();
      final turun = (i['berat_turun_kelas_kg'] as num?)?.toDouble();
      if (terima == null || tolak == null || turun == null || terima < 0 || tolak < 0 || turun < 0) {
        throw Penolakan('Berat hasil pembeli tidak valid');
      }
      final b = await s.ambil(Entitas.batch, i['batch_id'] as String);
      final dikirim = (b!.data['berat_kg'] as num).toDouble();
      // Timbangan pembeli boleh sedikit berbeda (susut perjalanan), tetapi
      // tidak lebih besar dari yang dikirim.
      if (terima + tolak + turun > dikirim * 1.02 + 0.01) throw Penolakan('Berat hasil pembeli melebihi berat batch ${b.data['kode']}');
      final alasan = _daftar(i['alasan']);
      if (alasan.any((a) => AlasanTolak.dariKode(a) == null)) throw Penolakan('Alasan penolakan tidak dikenal');
      if (tolak + turun > 0 && alasan.isEmpty) throw Penolakan('Isi alasan penolakan atau turun kelas');
      if (alasan.contains(AlasanTolak.lainnya.kode) && (i['keterangan'] as String? ?? '').trim().isEmpty) {
        throw Penolakan('Tulis keterangan untuk alasan "Lainnya"');
      }
    }
  },
  Entitas.ujiTelusur: (s, r, k) async {
    final b = await s.ambil(Entitas.batch, r.data['batch_id'] as String? ?? '');
    if (b == null) throw Penolakan('Batch yang diuji tidak ditemukan');
    if (r.kecamatan != b.kecamatan) throw Penolakan('Kecamatan uji telusur tidak sesuai batch');
    if (r.data['terlacak'] is! bool) throw Penolakan('Hasil uji telusur wajib diisi');
    if (r.data['terlacak'] == false && (r.data['catatan'] as String? ?? '').trim().length < 5) {
      throw Penolakan('Tulis alasan batch tidak terlacak');
    }
  },
};

/// Tindakan setelah rekaman tersimpan: menulis indeks keunikan.
final Map<String, Pasca> pascaIterasi3 = {
  Entitas.batch: (s, r) async {
    for (final id in _daftar(r.data['pembelian_ids'])) {
      await s.simpan(_indeks(r, _anggota(id), {'batch_id': r.id, 'kode': r.data['kode']}));
    }
  },
  Entitas.pengiriman: (s, r) async {
    for (final id in _daftar(r.data['batch_ids'])) {
      await s.simpan(_indeks(r, _terkirim(id), {'pengiriman_id': r.id, 'no_surat_jalan': r.data['no_surat_jalan']}));
    }
  },
};

List<String> _daftar(Object? v) => (v as List?)?.whereType<String>().toList() ?? const [];
String _anggota(String pembelianId) => 'anggota:$pembelianId';
String _terkirim(String batchId) => 'kirim:$batchId';

Rekaman _indeks(Rekaman asal, String id, Map<String, Object?> data) => Rekaman(
      entitas: Entitas.indeksUnik,
      id: id,
      data: data,
      kecamatan: asal.kecamatan,
      diubahPada: asal.diubahPada,
      diubahOleh: asal.diubahOleh,
      peran: asal.peran,
    );

/// Penulisan angka bulanan dasbor (F14) lewat API. Pengisi dibatasi per jenis
/// (N4): biaya oleh keuangan, survei dan jumlah nota oleh pengurus.
Future<Rekaman> simpanInputIndikator(Penyimpanan simpan, Klaim k, Map<String, Object?> j, DateTime sekarang) async {
  final jenis = JenisInput.dariKode(j['jenis'] as String?);
  if (jenis == null) throw Penolakan('Jenis angka tidak dikenal');
  if (k.peran != jenis.pengisi) throw GalatHak('${jenis.label} diisi oleh ${jenis.pengisi.label}');
  final bulan = j['bulan'] as String? ?? '';
  final dasar = jenis == JenisInput.biayaDasarPerTransaksi;
  if (dasar ? bulan != JenisInput.bulanDasar : !JenisInput.polaBulan.hasMatch(bulan)) throw Penolakan('Bulan tidak valid');
  final nilai = j['nilai'];
  if (nilai is! num || nilai < 0) throw Penolakan('Nilai harus angka 0 atau lebih');
  if (jenis == JenisInput.surveiTransparansi && nilai > 100) throw Penolakan('Hasil survei dalam persen (0–100)');
  if (dasar && nilai == 0) throw Penolakan('Biaya awal per transaksi harus lebih dari 0');
  return simpan.transaksi((s) => s.simpan(Rekaman(
        entitas: Entitas.inputIndikator,
        id: '$bulan:${jenis.kode}',
        data: {'bulan': bulan, 'jenis': jenis.kode, 'nilai': nilai, 'catatan': (j['catatan'] as String?)?.trim()},
        kecamatan: kecamatanSemua,
        diubahPada: sekarang,
        diubahOleh: k.penggunaId,
        peran: k.peran,
      )));
}

/// Pengisi tidak berhak untuk jenis angka ini.
class GalatHak implements Exception {
  GalatHak(this.pesan);
  final String pesan;
}
