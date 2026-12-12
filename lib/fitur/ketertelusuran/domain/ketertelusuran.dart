import 'package:nusarempah_protokol/protokol.dart';

import '../../../core/format.dart';
import '../../../core/galat.dart';

/// Batch gudang dengan daftar transaksi asal (F11, ADR 5).
class Batch {
  const Batch({
    required this.id,
    required this.kode,
    required this.komoditas,
    required this.namaKomoditas,
    required this.grade,
    required this.beratKg,
    required this.jumlahTransaksi,
    required this.kecamatan,
    required this.dibentukPada,
    this.noSuratJalan,
    this.dikirimPada,
    this.terkirimKeServer = false,
  });
  final String id;
  final String kode;
  final String komoditas;
  final String namaKomoditas;
  final String grade;
  final double beratKg;
  final int jumlahTransaksi;
  final String kecamatan;
  final DateTime dibentukPada;
  final String? noSuratJalan;
  final DateTime? dikirimPada;
  final bool terkirimKeServer;

  bool get sudahDikirim => noSuratJalan != null;

  /// Isi QR Code label (hanya kode batch, tanpa data pribadi, N9).
  String get isiQr => QrBatch.isi(kode);
}

/// Pembelian yang sudah diterima gudang dan belum masuk batch.
class CalonBatch {
  const CalonBatch({required this.pembelianId, required this.noNota, required this.petaniNama, required this.beratKg, required this.diterimaPada});
  final String pembelianId;
  final String noNota;
  final String petaniNama;
  final double beratKg;
  final DateTime diterimaPada;
}

/// Calon batch dikelompokkan per komoditas dan grade (batch tidak boleh
/// mencampur komoditas atau grade).
class KelompokSiapBatch {
  const KelompokSiapBatch({required this.komoditas, required this.namaKomoditas, required this.grade, required this.item});
  final String komoditas;
  final String namaKomoditas;
  final String grade;
  final List<CalonBatch> item;
  double get beratKg => item.fold(0, (t, i) => t + i.beratKg);
}

/// Satu transaksi asal di dalam batch, sampai ke petani dan lahan.
class JejakTransaksi {
  const JejakTransaksi({
    required this.pembelianId,
    required this.noNota,
    required this.tanggal,
    required this.petaniId,
    required this.petaniKode,
    required this.petaniNama,
    required this.desa,
    required this.beratTerimaKg,
    required this.grade,
    required this.petaniDitemukan,
    this.lahanNama,
    this.lahanLuasHa,
    this.dicatatOleh,
  });
  final String pembelianId;
  final String noNota;
  final DateTime tanggal;
  final String petaniId;
  final String petaniKode;
  final String petaniNama;
  final String desa;
  final double beratTerimaKg;
  final String? grade;
  final bool petaniDitemukan;
  final String? lahanNama;
  final double? lahanLuasHa;
  final String? dicatatOleh;
}

/// Hasil penelusuran batch: batch → transaksi → petani → lahan.
class JejakBatch {
  const JejakBatch({required this.batch, required this.transaksi, required this.masalah, this.pengiriman, this.ujiTerakhir});
  final Batch batch;
  final List<JejakTransaksi> transaksi;

  /// Hal yang membuat batch tidak bisa ditelusuri penuh (dicek otomatis).
  final List<String> masalah;
  final Pengiriman? pengiriman;
  final UjiTelusur? ujiTerakhir;
  bool get lengkap => masalah.isEmpty;
  int get jumlahPetani => transaksi.map((t) => t.petaniId).toSet().length;
}

/// Hasil pembeli untuk satu batch (F8).
class ItemHasil {
  const ItemHasil({
    required this.batchId,
    required this.diterimaKg,
    required this.ditolakKg,
    required this.turunKelasKg,
    this.alasan = const [],
    this.keterangan,
  });
  final String batchId;
  final double diterimaKg;
  final double ditolakKg;
  final double turunKelasKg;
  final List<AlasanTolak> alasan;
  final String? keterangan;

  Map<String, Object?> toJson() => {
        'batch_id': batchId,
        'berat_diterima_kg': diterimaKg,
        'berat_ditolak_kg': ditolakKg,
        'berat_turun_kelas_kg': turunKelasKg,
        'alasan': [for (final a in alasan) a.kode],
        'keterangan': keterangan,
      };

  factory ItemHasil.fromJson(Map<String, Object?> j) => ItemHasil(
        batchId: j['batch_id']! as String,
        diterimaKg: (j['berat_diterima_kg']! as num).toDouble(),
        ditolakKg: (j['berat_ditolak_kg']! as num).toDouble(),
        turunKelasKg: (j['berat_turun_kelas_kg']! as num).toDouble(),
        alasan: [for (final k in (j['alasan'] as List? ?? const []).cast<String>()) ?AlasanTolak.dariKode(k)],
        keterangan: j['keterangan'] as String?,
      );
}

class HasilPembeli {
  const HasilPembeli({required this.tanggalTerima, required this.item, this.catatan});
  final DateTime tanggalTerima;
  final List<ItemHasil> item;
  final String? catatan;
  double get ditolakKg => item.fold(0, (t, i) => t + i.ditolakKg + i.turunKelasKg);
}

class Pengiriman {
  const Pengiriman({
    required this.id,
    required this.noSuratJalan,
    required this.pembeli,
    required this.beratKg,
    required this.dikirimPada,
    required this.batch,
    required this.kecamatan,
    this.tujuan,
    this.hasil,
  });
  final String id;
  final String noSuratJalan;
  final String pembeli;
  final String? tujuan;
  final double beratKg;
  final DateTime dikirimPada;
  final List<Batch> batch;
  final String kecamatan;
  final HasilPembeli? hasil;

  /// Penolakan mutu pengiriman ini (indikator MOV), jika hasil sudah ada.
  double? get persenTolak => hasil == null || beratKg == 0 ? null : hasil!.ditolakKg * 100 / beratKg;
}

class UjiTelusur {
  const UjiTelusur({required this.id, required this.batchId, required this.kodeBatch, required this.terlacak, required this.pada, this.catatan});
  final String id;
  final String batchId;
  final String kodeBatch;
  final bool terlacak;
  final String? catatan;
  final DateTime pada;
}

/// Validasi hasil pembeli, sama dengan aturan server (F8).
void validasiHasilPembeli(Pengiriman kirim, DateTime tanggal, List<ItemHasil> item, DateTime sekarang) {
  if (tanggal.isBefore(kirim.dikirimPada.subtract(const Duration(days: 1)))) {
    throw const GalatValidasi('Tanggal terima tidak boleh sebelum tanggal kirim.', kolom: 'tanggal');
  }
  if (tanggal.isAfter(sekarang.add(const Duration(days: 1)))) throw const GalatValidasi('Tanggal terima belum terjadi.', kolom: 'tanggal');
  final perBatch = {for (final b in kirim.batch) b.id: b};
  if (item.length != perBatch.length || !item.every((i) => perBatch.containsKey(i.batchId))) {
    throw const GalatValidasi('Isi hasil untuk setiap batch di pengiriman ini.');
  }
  for (final i in item) {
    final b = perBatch[i.batchId]!;
    if (i.diterimaKg < 0 || i.ditolakKg < 0 || i.turunKelasKg < 0) throw GalatValidasi('Berat ${b.kode} tidak boleh negatif.', kolom: b.id);
    if (i.diterimaKg + i.ditolakKg + i.turunKelasKg > b.beratKg * 1.02 + 0.01) {
      throw GalatValidasi('Berat hasil ${b.kode} melebihi berat dikirim (${Format.kg(b.beratKg)}).', kolom: b.id);
    }
    if (i.ditolakKg + i.turunKelasKg > 0 && i.alasan.isEmpty) throw GalatValidasi('Pilih alasan penolakan untuk ${b.kode}.', kolom: b.id);
    if (i.alasan.contains(AlasanTolak.lainnya) && (i.keterangan?.trim().isEmpty ?? true)) {
      throw GalatValidasi('Tulis keterangan alasan "Lainnya" untuk ${b.kode}.', kolom: b.id);
    }
  }
}

abstract interface class RepositoriKetertelusuran {
  /// Pembelian diterima yang belum masuk batch, per komoditas dan grade.
  Stream<List<KelompokSiapBatch>> tontonSiapBatch();

  /// F11: membentuk batch dari pembelian yang dipilih (gudang).
  Future<Batch> bentukBatch(String komoditas, String grade, List<String> pembelianIds, {String? catatan});

  /// Batch di gudang ini (gudang) atau semua kecamatan (pengurus).
  Stream<List<Batch>> tontonBatch({bool? sudahDikirim});

  /// Penelusuran dari hasil pindai QR atau kode yang diketik.
  Future<JejakBatch?> telusuri(String qrAtauKode);
  Future<JejakBatch?> telusuriId(String batchId);

  /// F12: mengirim batch ke pembeli; stok keluar tercatat otomatis.
  Future<Pengiriman> kirim({required String pembeli, String? tujuan, required List<String> batchIds, String? catatan});
  Stream<List<Pengiriman>> tontonPengiriman();
  Future<Pengiriman?> pengiriman(String id);

  /// F8: hasil penerimaan pembeli per batch, dengan alasan penolakan.
  Future<void> catatHasilPembeli(String pengirimanId, DateTime tanggalTerima, List<ItemHasil> item, {String? catatan});

  /// Uji telusur batch (indikator ketertelusuran).
  Future<void> catatUjiTelusur(String batchId, {required bool terlacak, String? catatan});
  Stream<List<UjiTelusur>> tontonUjiTelusur();

  /// Batch acak yang belum diuji bulan ini, untuk sampel uji telusur.
  Future<List<Batch>> sampelUjiTelusur(int jumlah, {int? benih});
}
