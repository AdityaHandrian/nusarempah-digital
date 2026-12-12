import 'package:nusarempah_protokol/protokol.dart';

import '../../core/galat.dart';
import '../../data/jarak_jauh/klien_api.dart';

/// Akun pengguna seperti yang dilihat pengurus (F9).
class Akun {
  const Akun({required this.kode, required this.nama, required this.peran, required this.kecamatan, required this.aktif, this.terkunci = false});
  final String kode;
  final String nama;
  final Peran peran;
  final String kecamatan;
  final bool aktif;
  final bool terkunci;

  factory Akun.fromJson(Map<String, Object?> j) => Akun(
        kode: j['kode']! as String,
        nama: j['nama']! as String,
        peran: Peran.dariKode(j['peran']! as String),
        kecamatan: j['kecamatan']! as String,
        aktif: j['aktif'] != false,
        terkunci: j['terkunci'] == true,
      );
}

/// Validasi PIN 6 angka sebelum dikirim (N9).
void validasiPin(String pin) {
  if (!RegExp(r'^\d{6}$').hasMatch(pin)) throw const GalatValidasi('PIN harus 6 angka.', kolom: 'pin');
}

/// Pengelolaan akun agen dan petugas oleh pengurus (F9). Akun disimpan di
/// server, sehingga fitur ini butuh sinyal.
class LayananAkun {
  LayananAkun(this._api);
  final KlienApi _api;

  Future<List<Akun>> daftar() async =>
      ((await _api.ambilJson('/v1/akun'))['akun']! as List).map((e) => Akun.fromJson(Map<String, Object?>.from(e as Map))).toList();

  Future<void> buat({required String kode, required String nama, required Peran peran, required String kecamatan, required String pin}) async {
    if (!RegExp(r'^[A-Za-z]{3}\d{2,3}$').hasMatch(kode.trim())) {
      throw const GalatValidasi('Kode akun 3 huruf dan 2–3 angka, misalnya AGN05.', kolom: 'kode');
    }
    if (nama.trim().length < 3) throw const GalatValidasi('Isi nama lengkap.', kolom: 'nama');
    validasiPin(pin);
    await _api.kirimJson('/v1/akun', {'kode': kode.trim().toUpperCase(), 'nama': nama.trim(), 'peran': peran.kode, 'kecamatan': kecamatan, 'pin': pin});
  }

  Future<void> gantiPin(String kode, String pin) async {
    validasiPin(pin);
    await _api.kirimJson('/v1/akun/$kode/pin', {'pin': pin});
  }

  Future<void> ubahAktif(String kode, bool aktif) => _api.kirimJson('/v1/akun/$kode/aktif', {'aktif': aktif});
}
