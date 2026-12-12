/// Konfigurasi saat build. Tidak ada kredensial di kode: alamat server
/// diberikan lewat `--dart-define=NR_SERVER_URL=https://...`.
abstract final class Konfigurasi {
  static const urlServer = String.fromEnvironment('NR_SERVER_URL');

  /// N1: aplikasi tetap bisa dipakai offline minimal 7 hari. Masuk offline
  /// diizinkan sampai 14 hari sejak terakhir terverifikasi online, setelah itu
  /// pengguna harus tersambung sekali untuk memastikan akunnya masih aktif.
  static const masaMasukOffline = Duration(days: 14);

  /// Batas percobaan PIN offline sebelum harus masuk online (N9).
  static const maksGagalOffline = 5;

  /// N2: data harus tersinkron ≤ 24 jam setelah ada sinyal. Peringatan
  /// ditampilkan jika ada data yang belum terkirim lebih lama dari ini.
  static const batasTertunda = Duration(hours: 24);

  /// Jeda sinkronisasi latar belakang (minimal harian menurut ADR 6).
  static const jedaSinkronLatar = Duration(hours: 1);

  /// R6: selisih timbang ulang di gudang di atas ini perlu diperiksa.
  static const ambangSelisihTimbangPersen = 2.0;

  /// N5: target waktu pencatatan satu transaksi.
  static const targetDurasiCatat = Duration(minutes: 3);
}
