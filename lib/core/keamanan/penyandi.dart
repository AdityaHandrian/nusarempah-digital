import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

import 'penyimpanan_rahasia.dart';

/// Enkripsi data pribadi petani (NIK, telepon) saat tersimpan di ponsel (N9,
/// respons R15). Kunci AES-256 dibuat sekali per perangkat dan disimpan di
/// [PenyimpananRahasia] (Android Keystore), tidak pernah di kode.
class PenyandiData {
  PenyandiData._(this._kunciEnkripsi, this._kunciIndeks);

  static const _namaKunciEnkripsi = 'kunci_pii_v1';
  static const _namaKunciIndeks = 'kunci_indeks_pii_v1';

  final SecretKey _kunciEnkripsi;
  final SecretKey _kunciIndeks;
  static final _aes = AesGcm.with256bits();
  static final _hmac = Hmac.sha256();

  static Future<PenyandiData> muat(PenyimpananRahasia rahasia) async {
    Future<SecretKey> ambilAtauBuat(String nama) async {
      var b64 = await rahasia.baca(nama);
      if (b64 == null) {
        final r = Random.secure();
        b64 = base64Encode(List<int>.generate(32, (_) => r.nextInt(256)));
        await rahasia.tulis(nama, b64);
      }
      return SecretKey(base64Decode(b64));
    }

    return PenyandiData._(await ambilAtauBuat(_namaKunciEnkripsi), await ambilAtauBuat(_namaKunciIndeks));
  }

  /// Hasil: base64(nonce ‖ ciphertext ‖ mac).
  Future<String?> sandikan(String? teks) async {
    if (teks == null || teks.isEmpty) return null;
    final kotak = await _aes.encryptString(teks, secretKey: _kunciEnkripsi);
    return base64Encode(kotak.concatenation());
  }

  Future<String?> buka(String? sandi) async {
    if (sandi == null || sandi.isEmpty) return null;
    final kotak = SecretBox.fromConcatenation(base64Decode(sandi),
        nonceLength: _aes.nonceLength, macLength: _aes.macAlgorithm.macLength);
    return _aes.decryptString(kotak, secretKey: _kunciEnkripsi);
  }

  /// Indeks pencarian (HMAC) supaya NIK ganda bisa dideteksi tanpa menyimpan
  /// NIK dalam bentuk asli.
  Future<String?> indeks(String? teks) async {
    if (teks == null || teks.isEmpty) return null;
    final mac = await _hmac.calculateMac(utf8.encode(teks.trim()), secretKey: _kunciIndeks);
    return base64Encode(mac.bytes);
  }
}

/// Hash PIN untuk masuk offline (PBKDF2-HMAC-SHA256). PIN asli tidak disimpan.
abstract final class HashPin {
  static Future<String> buat(String pin, {int iterasi = 20000, Random? acak}) async {
    final r = acak ?? Random.secure();
    final garam = List<int>.generate(16, (_) => r.nextInt(256));
    final h = await _turunkan(pin, garam, iterasi);
    return 'pbkdf2\$$iterasi\$${base64Encode(garam)}\$${base64Encode(h)}';
  }

  static Future<bool> cocok(String pin, String tersimpan) async {
    final b = tersimpan.split(r'$');
    if (b.length != 4) return false;
    final iterasi = int.tryParse(b[1]);
    if (iterasi == null) return false;
    final h = await _turunkan(pin, base64Decode(b[2]), iterasi);
    final harap = base64Decode(b[3]);
    if (h.length != harap.length) return false;
    var beda = 0;
    for (var i = 0; i < h.length; i++) {
      beda |= h[i] ^ harap[i];
    }
    return beda == 0;
  }

  static Future<List<int>> _turunkan(String pin, List<int> garam, int iterasi) async {
    final k = await Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: iterasi, bits: 256)
        .deriveKeyFromPassword(password: pin, nonce: garam);
    return k.extractBytes();
  }
}
