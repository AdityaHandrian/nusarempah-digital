import '../../../core/galat.dart';
import '../../../core/konfigurasi.dart';

/// Saldo stok satu komoditas di gudang (F3).
///
/// Stok tidak disimpan sebagai angka yang bisa diubah, tetapi dihitung dari
/// catatan: penerimaan + mutasi (keluar, penyesuaian). Dengan begitu setiap
/// perubahan stok punya jejak (N3) dan tidak ada konflik saat sinkron.
class SaldoStok {
  const SaldoStok({required this.komoditasId, required this.namaKomoditas, required this.stokKg, required this.dalamPerjalananKg});
  final String komoditasId;
  final String namaKomoditas;
  final double stokKg;

  /// Sudah dibeli agen tetapi belum diterima gudang.
  final double dalamPerjalananKg;
}

/// Hasil timbang ulang saat gudang menerima pembelian.
class HasilTimbangUlang {
  HasilTimbangUlang({required this.beratNotaKg, required this.beratTerimaKg});
  final double beratNotaKg;
  final double beratTerimaKg;

  /// Selisih terhadap berat di nota, positif jika berkurang.
  double get selisihPersen => beratNotaKg == 0 ? 0 : _bulat((beratNotaKg - beratTerimaKg) * 100 / beratNotaKg);

  /// R6: selisih timbang ulang > 2% perlu diperiksa.
  bool get perluDiperiksa => selisihPersen.abs() > Konfigurasi.ambangSelisihTimbangPersen;
}

/// Hasil stock opname (F4).
class HasilOpname {
  HasilOpname({required this.beratSistemKg, required this.beratFisikKg});
  final double beratSistemKg;
  final double beratFisikKg;

  /// Positif berarti fisik lebih sedikit dari sistem (susut/hilang).
  double get selisihKg => _bulat(beratSistemKg - beratFisikKg);

  /// Indikator MOV: selisih stok sistem dan fisik dibagi stok sistem.
  double get selisihPersen {
    if (beratSistemKg == 0) return beratFisikKg == 0 ? 0 : 100;
    return _bulat(selisihKg.abs() * 100 / beratSistemKg);
  }

  /// Target MOV ≤ 5%, target 3 bulan ≤ 8% (Soal 1c).
  bool get memenuhiTargetMov => selisihPersen <= 5;
}

double _bulat(double v) => (v * 100).round() / 100;

class Opname {
  const Opname({
    required this.id,
    required this.komoditasId,
    required this.beratSistemKg,
    required this.beratFisikKg,
    required this.selisihKg,
    required this.selisihPersen,
    required this.disesuaikan,
    required this.catatan,
    required this.pada,
  });
  final String id;
  final String komoditasId;
  final double beratSistemKg;
  final double beratFisikKg;
  final double selisihKg;
  final double selisihPersen;
  final bool disesuaikan;
  final String catatan;
  final DateTime pada;
}

class MutasiStok {
  const MutasiStok({required this.id, required this.komoditasId, required this.jenis, required this.beratKg, required this.catatan, required this.pada});
  final String id;
  final String komoditasId;
  final String jenis;
  final double beratKg;
  final String catatan;
  final DateTime pada;
}

typedef MenungguTerima = ({String id, String noNota, String petaniNama, String komoditas, String? grade, double beratKg, DateTime pada});

void validasiBeratGudang(double? berat, {required String kolom}) {
  if (berat == null || berat < 0) throw GalatValidasi('Isi berat dengan benar.', kolom: kolom);
  if (berat > 100000) throw GalatValidasi('Berat terlalu besar. Periksa timbangan.', kolom: kolom);
}

abstract interface class RepositoriStok {
  /// Pembelian di kecamatan ini yang belum diterima dan tidak dibatalkan.
  Stream<List<MenungguTerima>> tontonMenungguPenerimaan();

  /// F3 stok masuk: gudang menerima pembelian dengan berat timbang ulang,
  /// sekaligus cek ulang grade (F7, mitigasi R5).
  Future<HasilTimbangUlang> terima(String pembelianId, double beratTerimaKg, {String? gradeGudang});

  Stream<List<SaldoStok>> tontonSaldo();
  Future<double> stokSistem(String komoditasId);

  /// F3 stok keluar (selain pengiriman yang dicatat di iterasi 3).
  Future<void> catatKeluar(String komoditasId, double beratKg, String catatan);

  /// F4 stock opname. Jika [sesuaikan], stok sistem disamakan dengan fisik
  /// lewat mutasi penyesuaian yang beralasan.
  Future<HasilOpname> opname(String komoditasId, double beratFisikKg, {required bool sesuaikan, required String catatan});

  Stream<List<Opname>> tontonRiwayatOpname();
  Stream<List<MutasiStok>> tontonMutasi();
}
