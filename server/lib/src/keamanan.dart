import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:nusarempah_protokol/protokol.dart';

/// PBKDF2-HMAC-SHA256. Sandi/PIN tidak pernah disimpan dalam bentuk asli (N9).
Uint8List pbkdf2(List<int> sandi, List<int> garam, int iterasi, int panjang) {
  final hmac = Hmac(sha256, sandi);
  final hasil = BytesBuilder();
  var blok = 1;
  while (hasil.length < panjang) {
    final awal = [...garam, (blok >> 24) & 0xff, (blok >> 16) & 0xff, (blok >> 8) & 0xff, blok & 0xff];
    var u = hmac.convert(awal).bytes;
    final t = List<int>.from(u);
    for (var i = 1; i < iterasi; i++) {
      u = hmac.convert(u).bytes;
      for (var j = 0; j < t.length; j++) {
        t[j] ^= u[j];
      }
    }
    hasil.add(t);
    blok++;
  }
  return Uint8List.fromList(hasil.toBytes().sublist(0, panjang));
}

/// Format: `pbkdf2$<iterasi>$<garam b64>$<hash b64>`.
String hashSandi(String sandi, {int iterasi = 60000, Random? acak}) {
  final r = acak ?? Random.secure();
  final garam = List<int>.generate(16, (_) => r.nextInt(256));
  final h = pbkdf2(utf8.encode(sandi), garam, iterasi, 32);
  return 'pbkdf2\$$iterasi\$${base64Encode(garam)}\$${base64Encode(h)}';
}

bool cocokSandi(String sandi, String tersimpan) {
  final bagian = tersimpan.split(r'$');
  if (bagian.length != 4 || bagian[0] != 'pbkdf2') return false;
  final iterasi = int.tryParse(bagian[1]);
  if (iterasi == null) return false;
  final garam = base64Decode(bagian[2]);
  final harap = base64Decode(bagian[3]);
  final h = pbkdf2(utf8.encode(sandi), garam, iterasi, harap.length);
  return _samaWaktuKonstan(h, harap);
}

bool _samaWaktuKonstan(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var beda = 0;
  for (var i = 0; i < a.length; i++) {
    beda |= a[i] ^ b[i];
  }
  return beda == 0;
}

/// Identitas pengguna yang terbaca dari token.
class Klaim {
  Klaim({required this.penggunaId, required this.kode, required this.peran, required this.kecamatan, required this.kedaluwarsa});

  final String penggunaId;
  final String kode;
  final Peran peran;
  final String kecamatan;
  final DateTime kedaluwarsa;
}

/// Token bertanda tangan HMAC-SHA256. Rahasia dibaca dari lingkungan,
/// tidak ditulis di kode.
class PenerbitToken {
  PenerbitToken(String rahasia, {this.masaBerlaku = const Duration(days: 30)})
      : _hmac = Hmac(sha256, utf8.encode(rahasia)) {
    if (rahasia.length < 32) {
      throw ArgumentError('Rahasia token minimal 32 karakter');
    }
  }

  final Hmac _hmac;
  final Duration masaBerlaku;

  String terbitkan({required String penggunaId, required String kode, required Peran peran, required String kecamatan, DateTime? sekarang}) {
    final exp = (sekarang ?? DateTime.now().toUtc()).add(masaBerlaku);
    final isi = base64Url.encode(utf8.encode(jsonEncode({
      'sub': penggunaId,
      'kode': kode,
      'peran': peran.kode,
      'kec': kecamatan,
      'exp': exp.millisecondsSinceEpoch,
    })));
    final ttd = base64Url.encode(_hmac.convert(utf8.encode(isi)).bytes);
    return '$isi.$ttd';
  }

  /// Mengembalikan null jika token rusak, palsu, atau kedaluwarsa.
  Klaim? periksa(String token, {DateTime? sekarang}) {
    final bagian = token.split('.');
    if (bagian.length != 2) return null;
    final harap = _hmac.convert(utf8.encode(bagian[0])).bytes;
    final List<int> ttd;
    try {
      ttd = base64Url.decode(bagian[1]);
    } on FormatException {
      return null;
    }
    if (!_samaWaktuKonstan(harap, ttd)) return null;
    final Map<String, Object?> j;
    try {
      j = Map<String, Object?>.from(jsonDecode(utf8.decode(base64Url.decode(bagian[0]))) as Map);
    } on FormatException {
      return null;
    }
    final exp = DateTime.fromMillisecondsSinceEpoch((j['exp']! as num).toInt(), isUtc: true);
    if ((sekarang ?? DateTime.now().toUtc()).isAfter(exp)) return null;
    return Klaim(
      penggunaId: j['sub']! as String,
      kode: j['kode']! as String,
      peran: Peran.dariKode(j['peran']! as String),
      kecamatan: j['kec']! as String,
      kedaluwarsa: exp,
    );
  }
}
