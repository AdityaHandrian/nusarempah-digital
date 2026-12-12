/// Kesalahan yang pesannya aman dan dimengerti untuk ditampilkan ke pengguna
/// (Bahasa Indonesia sederhana, N7).
class GalatPengguna implements Exception {
  const GalatPengguna(this.pesan);
  final String pesan;
  @override
  String toString() => pesan;
}

/// Isian formulir tidak valid. [kolom] menunjuk isian yang salah.
class GalatValidasi extends GalatPengguna {
  const GalatValidasi(super.pesan, {this.kolom});
  final String? kolom;
}

/// Server tidak bisa dihubungi (tidak ada sinyal, waktu habis).
class GalatJaringan extends GalatPengguna {
  const GalatJaringan([super.pesan = 'Tidak ada sambungan ke server. Data tetap tersimpan di ponsel.']);
}

/// Server menolak karena belum masuk atau token tidak berlaku.
class GalatOtorisasi extends GalatPengguna {
  const GalatOtorisasi([super.pesan = 'Sesi berakhir. Silakan masuk lagi saat ada sinyal.']);
}

/// Pengguna tidak berhak melakukan aksi ini (N4).
class GalatHakAkses extends GalatPengguna {
  const GalatHakAkses([super.pesan = 'Anda tidak berhak melakukan ini.']);
}
