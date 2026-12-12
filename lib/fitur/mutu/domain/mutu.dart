import '../../../core/galat.dart';

/// Standar grade satu komoditas (F7). Kriterianya disusun petugas mutu;
/// selama standar resmi belum ada, isinya contoh yang ditandai CONTOH.
class StandarGrade {
  const StandarGrade({
    required this.id,
    required this.komoditas,
    required this.grade,
    required this.nama,
    required this.kriteria,
    this.fotoPanduanId,
    this.urutan = 0,
    this.aktif = true,
  });
  final String id;
  final String komoditas;
  final String grade;
  final String nama;
  final String kriteria;
  final String? fotoPanduanId;
  final int urutan;
  final bool aktif;

  static String idUntuk(String komoditas, String grade) => '$komoditas-$grade';
}

/// Harga per kg satu grade yang berlaku mulai tanggal tertentu (F13).
/// Harga tidak pernah diubah; harga baru dicatat sebagai baris baru.
class HargaGrade {
  const HargaGrade({
    required this.id,
    required this.komoditas,
    required this.grade,
    required this.hargaPerKg,
    required this.berlakuMulai,
    this.catatan,
    this.dicatatPada,
  });
  final String id;
  final String komoditas;
  final String grade;
  final int hargaPerKg;
  final DateTime berlakuMulai;
  final String? catatan;
  final DateTime? dicatatPada;
}

/// Hasil uji silang grade petugas dengan grade pembeli pada sampel
/// (AC iterasi 2: kesesuaian ≥ 90%).
class UjiSilang {
  const UjiSilang({
    required this.id,
    required this.pembelianId,
    required this.gradePetugas,
    required this.gradePembeli,
    required this.pembeli,
    required this.pada,
    this.noNota,
    this.komoditas,
    this.catatan,
  });
  final String id;
  final String pembelianId;
  final String gradePetugas;
  final String gradePembeli;
  final String pembeli;
  final DateTime pada;
  final String? noNota;
  final String? komoditas;
  final String? catatan;
  bool get sama => gradePetugas == gradePembeli;
}

/// Persentase kesesuaian grading dari daftar uji silang.
double? kesesuaianGrading(List<UjiSilang> l) => l.isEmpty ? null : l.where((u) => u.sama).length * 100 / l.length;

/// Target AC iterasi 2.
const targetKesesuaianGradingPersen = 90.0;

void validasiHarga({required int? harga, required int hargaMin, required int hargaMaks}) {
  if (harga == null || harga <= 0) throw const GalatValidasi('Isi harga per kg.', kolom: 'harga');
  if (harga < hargaMin || harga > hargaMaks) {
    throw GalatValidasi('Harga di luar batas wajar komoditas ($hargaMin–$hargaMaks per kg).', kolom: 'harga');
  }
}

abstract interface class RepositoriMutu {
  /// Grade aktif satu komoditas, berurutan dari mutu terbaik.
  Future<List<StandarGrade>> gradeKomoditas(String komoditas);
  Stream<List<StandarGrade>> tontonStandar();

  /// Harga yang berlaku untuk komoditas dan grade pada waktu [pada]
  /// (bawaan: sekarang). Null jika tabel harga belum memuatnya.
  Future<HargaGrade?> hargaBerlaku(String komoditas, String grade, {DateTime? pada});

  /// Semua baris tabel harga, terbaru dulu.
  Stream<List<HargaGrade>> tontonHarga();

  /// Pengurus mengumumkan harga baru untuk satu grade (F13).
  Future<void> tetapkanHarga({required String komoditas, required String grade, required int? hargaPerKg, required DateTime berlakuMulai, String? catatan});

  /// Pengurus menyusun atau mengubah standar grade, opsional dengan foto panduan.
  Future<void> simpanStandar({required String komoditas, required String grade, required String nama, required String kriteria, List<int>? fotoPanduan});

  /// Gudang mencatat hasil uji silang dengan pembeli.
  Future<void> catatUjiSilang({required String pembelianId, required String gradePetugas, required String gradePembeli, required String pembeli, String? catatan});
  Stream<List<UjiSilang>> tontonUjiSilang();
}
