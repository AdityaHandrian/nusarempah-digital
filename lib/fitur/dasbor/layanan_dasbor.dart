import 'package:nusarempah_protokol/protokol.dart';

import '../../data/jarak_jauh/klien_api.dart';

/// Satu indikator MOV di dasbor (F14).
class NilaiIndikator {
  const NilaiIndikator({
    required this.indikator,
    required this.nilai,
    required this.target3,
    required this.target6,
    required this.status,
    required this.rincian,
    this.catatan,
  });
  final IndikatorMov indikator;
  final double? nilai;
  final num? target3;
  final num target6;

  /// `target_6_bulan`, `target_3_bulan`, `belum_tercapai`, `belum_ada_data`.
  final String status;
  final Map<String, Object?> rincian;
  final String? catatan;

  factory NilaiIndikator.fromJson(Map<String, Object?> j) => NilaiIndikator(
        indikator: IndikatorMov.values.firstWhere((m) => m.kode == j['kode']),
        nilai: (j['nilai'] as num?)?.toDouble(),
        target3: j['target_3_bulan'] as num?,
        target6: j['target_6_bulan']! as num,
        status: j['status']! as String,
        rincian: Map<String, Object?>.from(j['rincian']! as Map),
        catatan: j['catatan'] as String?,
      );
}

class DataDasbor {
  const DataDasbor({required this.bulan, required this.indikator, required this.bulanTersedia, required this.isian});
  final String bulan;
  final List<NilaiIndikator> indikator;
  final List<String> bulanTersedia;

  /// Angka bulanan yang sudah diisi (kode jenis → nilai).
  final Map<String, num> isian;

  NilaiIndikator ambil(IndikatorMov m) => indikator.firstWhere((i) => i.indikator == m);
}

/// Jenis berkas ekspor format terbuka (N10).
enum JenisEkspor {
  petani('petani.csv', 'Data petani (tanpa NIK, telepon, rekening)'),
  pembelian('pembelian.csv', 'Transaksi pembelian'),
  batch('batch.csv', 'Batch dan transaksi asalnya'),
  pengiriman('pengiriman.csv', 'Pengiriman dan hasil pembeli'),
  dasbor('dasbor.csv', 'Indikator MOV bulan ini'),
  audit('audit.csv', 'Laporan audit (jejak perubahan data)');

  const JenisEkspor(this.berkas, this.label);
  final String berkas;
  final String label;

  /// Hak unduh per peran (N4). Laporan audit hanya untuk pengurus.
  bool boleh(Peran p) => switch (this) {
        JenisEkspor.audit => p == Peran.pengurus,
        JenisEkspor.dasbor => p == Peran.pengurus || p == Peran.keuangan,
        _ => p != Peran.agen,
      };
}

/// Dasbor dihitung di server dari data semua kecamatan, jadi butuh sinyal.
class LayananDasbor {
  LayananDasbor(this._api);
  final KlienApi _api;

  Future<DataDasbor> ambil([String? bulan]) async {
    final j = await _api.ambilJson('/v1/dasbor', {'bulan': ?bulan});
    return DataDasbor(
      bulan: j['bulan']! as String,
      indikator: [for (final i in (j['indikator']! as List).cast<Map<String, Object?>>()) NilaiIndikator.fromJson(i)],
      bulanTersedia: (j['bulan_tersedia']! as List).cast<String>(),
      isian: {for (final e in Map<String, Object?>.from(j['isian']! as Map).entries) e.key: e.value! as num},
    );
  }

  Future<void> isi(String bulan, JenisInput jenis, num nilai, {String? catatan}) =>
      _api.kirimJson('/v1/dasbor/input', {'bulan': bulan, 'jenis': jenis.kode, 'nilai': nilai, 'catatan': catatan});

  Future<String> ekspor(JenisEkspor jenis, {String? bulan}) =>
      _api.ambilTeks('/v1/ekspor/${jenis.berkas}', {if (jenis == JenisEkspor.dasbor) 'bulan': ?bulan});
}
