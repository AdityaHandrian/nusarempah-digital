import 'package:nusarempah_protokol/protokol.dart';

/// Akun pengguna di server.
class Pengguna {
  Pengguna({
    required this.id,
    required this.kode,
    required this.nama,
    required this.peran,
    required this.kecamatan,
    required this.hashSandi,
    this.aktif = true,
    this.gagalBeruntun = 0,
    this.terkunciSampai,
  });

  final String id;
  final String kode;
  final String nama;
  final Peran peran;
  final String kecamatan;
  final String hashSandi;
  final bool aktif;
  final int gagalBeruntun;
  final DateTime? terkunciSampai;

  Pengguna salin({String? hashSandi, bool? aktif, int? gagalBeruntun, DateTime? terkunciSampai, bool hapusKunci = false}) => Pengguna(
        id: id,
        kode: kode,
        nama: nama,
        peran: peran,
        kecamatan: kecamatan,
        hashSandi: hashSandi ?? this.hashSandi,
        aktif: aktif ?? this.aktif,
        gagalBeruntun: gagalBeruntun ?? this.gagalBeruntun,
        terkunciSampai: hapusKunci ? null : (terkunciSampai ?? this.terkunciSampai),
      );

  Map<String, Object?> profil() => {
        'id': id,
        'kode': kode,
        'nama': nama,
        'peran': peran.kode,
        'kecamatan': kecamatan,
      };
}

/// Operasi baca-tulis di dalam satu transaksi penyimpanan.
abstract interface class SesiPenyimpanan {
  Future<Rekaman?> ambil(String entitas, String id);

  /// Menyimpan rekaman, memberi nomor `seq` baru dan waktu terima server.
  /// [diterimaPada] hanya untuk impor data contoh demo (riwayat lampau);
  /// jalur sinkronisasi dari perangkat tidak pernah mengisinya.
  Future<Rekaman> simpan(Rekaman r, {DateTime? diterimaPada});

  /// Mencatat versi yang kalah konflik agar tidak hilang (N3).
  Future<void> catatKonflik({required Rekaman kalah, required Rekaman pemenang});
}

/// Penyimpanan server. Implementasi: [PenyimpananMemori] untuk pengujian dan
/// pengembangan, `PenyimpananPostgres` untuk produksi (Soal 8f).
abstract interface class Penyimpanan {
  /// Menjalankan [kerja] secara atomik dan berurutan (tidak tumpang tindih
  /// dengan penulisan lain), supaya `seq` yang terlihat saat penarikan tidak
  /// pernah melompati data yang belum di-commit.
  Future<T> transaksi<T>(Future<T> Function(SesiPenyimpanan s) kerja);

  /// Rekaman dengan `seq` > [sejak], urut naik. Jika [kecamatan] diisi, hanya
  /// rekaman kecamatan itu dan rekaman berlaku umum ([kecamatanSemua]).
  /// Entitas dalam [kecuali] dilewati.
  Future<List<Rekaman>> tarik({required int sejak, String? kecamatan, int batas = 500, Set<String> kecuali = const {}});

  /// Semua rekaman satu entitas (untuk laporan).
  Future<List<Rekaman>> semua(String entitas, {String? kecamatan});

  Future<List<Map<String, Object?>>> daftarKonflik();

  Future<Pengguna?> penggunaDariKode(String kode);
  Future<void> simpanPengguna(Pengguna p);
  Future<List<Pengguna>> semuaPengguna();

  /// Isi berkas foto (JPEG). Metadatanya berupa rekaman entitas `foto`.
  Future<void> simpanFoto(String id, List<int> isi);
  Future<List<int>?> ambilFoto(String id);

  Future<void> tutup();
}
