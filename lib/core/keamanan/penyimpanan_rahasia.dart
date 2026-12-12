import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Penyimpanan nilai rahasia (token, kunci enkripsi, hash PIN).
/// Di Android disimpan terenkripsi dengan kunci Android Keystore (N9).
abstract interface class PenyimpananRahasia {
  Future<String?> baca(String kunci);
  Future<void> tulis(String kunci, String nilai);
  Future<void> hapus(String kunci);
}

class PenyimpananRahasiaAman implements PenyimpananRahasia {
  PenyimpananRahasiaAman([FlutterSecureStorage? s]) : _s = s ?? const FlutterSecureStorage();
  final FlutterSecureStorage _s;

  @override
  Future<String?> baca(String kunci) => _s.read(key: kunci);
  @override
  Future<void> tulis(String kunci, String nilai) => _s.write(key: kunci, value: nilai);
  @override
  Future<void> hapus(String kunci) => _s.delete(key: kunci);
}

/// Implementasi memori untuk pengujian.
class PenyimpananRahasiaMemori implements PenyimpananRahasia {
  final isi = <String, String>{};
  @override
  Future<String?> baca(String kunci) async => isi[kunci];
  @override
  Future<void> tulis(String kunci, String nilai) async => isi[kunci] = nilai;
  @override
  Future<void> hapus(String kunci) async => isi.remove(kunci);
}
