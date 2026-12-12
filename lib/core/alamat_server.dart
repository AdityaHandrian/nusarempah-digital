import '../data/lokal/basis_data.dart';
import 'galat.dart';
import 'keamanan/penyimpanan_rahasia.dart';
import 'konfigurasi.dart';

/// Alamat server yang dipakai aplikasi. Bawaannya ditanam saat build
/// (`NR_SERVER_URL`), tetapi bisa diganti dari layar masuk. Ini dibutuhkan
/// untuk demo tanpa akun hosting: laptop menjadi server dan alamatnya (IP
/// hotspot atau tunnel) bisa berubah tanpa harus membangun ulang APK.
abstract final class AlamatServer {
  static const kunci = 'nr_url_server';

  /// Alamat tersimpan, atau alamat bawaan build jika belum pernah diganti.
  static Future<String> muat(PenyimpananRahasia rahasia) async {
    final s = await rahasia.baca(kunci);
    return (s == null || s.isEmpty) ? Konfigurasi.urlServer : s;
  }

  /// Merapikan isian: membuang spasi dan garis miring di akhir.
  static String normalkan(String isian) {
    var s = isian.trim();
    while (s.endsWith('/')) {
      s = s.substring(0, s.length - 1);
    }
    return s;
  }

  /// Pesan galat untuk isian yang tidak valid, atau null jika valid.
  static String? validasi(String isian) {
    final s = normalkan(isian);
    if (s.isEmpty) return 'Alamat server wajib diisi.';
    final u = Uri.tryParse(s);
    if (u == null || !(u.scheme == 'http' || u.scheme == 'https') || u.host.isEmpty) {
      return 'Alamat harus diawali http:// atau https://, misalnya http://192.168.43.10:8080';
    }
    if (u.path.isNotEmpty || u.hasQuery || u.hasFragment) {
      return 'Cukup alamat server saja, tanpa /v1 atau path lain.';
    }
    return null;
  }

  /// Mengganti server. Data lokal milik server lama dihapus supaya tidak
  /// tercampur dengan data server baru, dan posisi sinkron mulai dari awal.
  /// Ditolak jika masih ada data yang belum terkirim ke server lama, supaya
  /// tidak ada catatan pembelian yang hilang.
  static Future<String> ganti({
    required String isian,
    required String sekarang,
    required BasisData db,
    required PenyimpananRahasia rahasia,
    required String kunciToken,
  }) async {
    final galat = validasi(isian);
    if (galat != null) throw GalatValidasi(galat, kolom: 'server');
    final baru = normalkan(isian);
    if (baru == normalkan(sekarang)) return baru;

    final tertunda = await (db.select(db.tabelOutbox)..where((o) => o.status.equals('menunggu'))).get();
    if (tertunda.isNotEmpty) {
      throw GalatPengguna('Masih ada ${tertunda.length} data yang belum terkirim ke server lama. '
          'Sinkronkan dulu sebelum mengganti server.');
    }
    await db.transaction(() async {
      for (final t in db.allTables) {
        await db.delete(t).go();
      }
    });
    await rahasia.hapus(kunciToken);
    await rahasia.tulis(kunci, baru);
    return baru;
  }
}
