import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:nusarempah_protokol/protokol.dart';

import '../../core/galat.dart';

/// Klien HTTP ke server pusat (kontrak di `docs/api.md`).
class KlienApi {
  KlienApi({required this.urlDasar, required http.Client http, required Future<String?> Function() token})
      : _http = http,
        _token = token;

  final String urlDasar;
  final http.Client _http;
  final Future<String?> Function() _token;
  static const _waktuHabis = Duration(seconds: 30);

  Uri _uri(String jalur, [Map<String, String>? q]) {
    if (urlDasar.isEmpty) throw const GalatJaringan('Alamat server belum diatur.');
    final dasar = urlDasar.endsWith('/') ? urlDasar.substring(0, urlDasar.length - 1) : urlDasar;
    return Uri.parse('$dasar$jalur').replace(queryParameters: q);
  }

  Future<Map<String, Object?>> _minta(Future<http.Response> Function() f) async {
    final http.Response r;
    try {
      r = await f().timeout(_waktuHabis);
    } on TimeoutException {
      throw const GalatJaringan();
    } on SocketException {
      throw const GalatJaringan();
    } on http.ClientException {
      throw const GalatJaringan();
    } on HandshakeException {
      throw const GalatJaringan('Sambungan aman ke server gagal.');
    }
    Map<String, Object?> isi;
    try {
      isi = Map<String, Object?>.from(jsonDecode(utf8.decode(r.bodyBytes)) as Map);
    } on Object {
      isi = const {};
    }
    // Pesan 401 dari server bersifat teknis; pengguna cukup diminta masuk lagi.
    if (r.statusCode == 401) throw const GalatOtorisasi();
    if (r.statusCode == 403) throw GalatHakAkses((isi['galat'] as String?) ?? 'Anda tidak berhak melakukan ini.');
    if (r.statusCode >= 500) throw const GalatJaringan('Server sedang bermasalah. Data tetap tersimpan di ponsel.');
    if (r.statusCode < 200 || r.statusCode >= 300) throw GalatPengguna((isi['galat'] as String?) ?? 'Permintaan gagal (${r.statusCode}).');
    return isi;
  }

  /// Seperti [_minta] tetapi untuk jawaban bukan JSON (CSV, foto).
  Future<List<int>> _mintaMentah(Future<http.Response> Function() f) async {
    final http.Response r;
    try {
      r = await f().timeout(_waktuHabis);
    } on TimeoutException {
      throw const GalatJaringan();
    } on SocketException {
      throw const GalatJaringan();
    } on http.ClientException {
      throw const GalatJaringan();
    } on HandshakeException {
      throw const GalatJaringan('Sambungan aman ke server gagal.');
    }
    if (r.statusCode == 200) return r.bodyBytes;
    String? pesan;
    try {
      pesan = (jsonDecode(utf8.decode(r.bodyBytes)) as Map)['galat'] as String?;
    } on Object {
      pesan = null;
    }
    if (r.statusCode == 401) throw const GalatOtorisasi();
    if (r.statusCode == 403) throw GalatHakAkses(pesan ?? 'Anda tidak berhak melakukan ini.');
    if (r.statusCode >= 500) throw const GalatJaringan('Server sedang bermasalah.');
    throw GalatPengguna(pesan ?? 'Permintaan gagal (${r.statusCode}).');
  }

  /// GET JSON pada [jalur] (laporan, daftar bayar, akun).
  Future<Map<String, Object?>> ambilJson(String jalur, [Map<String, String>? q]) async {
    final kepala = await _kepala();
    return _minta(() => _http.get(_uri(jalur, q), headers: kepala));
  }

  /// POST JSON pada [jalur].
  Future<Map<String, Object?>> kirimJson(String jalur, [Object? badan]) async {
    final kepala = await _kepala();
    return _minta(() => _http.post(_uri(jalur), headers: kepala, body: badan == null ? null : jsonEncode(badan)));
  }

  /// POST teks (mis. CSV mutasi bank) dan terima JSON.
  Future<Map<String, Object?>> kirimTeks(String jalur, String teks) async {
    final kepala = {...await _kepala(), 'content-type': 'text/csv; charset=utf-8'};
    return _minta(() => _http.post(_uri(jalur), headers: kepala, body: utf8.encode(teks)));
  }

  /// POST lalu terima teks (mis. simulasi mutasi bank berupa CSV).
  Future<String> kirimTerimaTeks(String jalur) async {
    final kepala = await _kepala();
    return utf8.decode(await _mintaMentah(() => _http.post(_uri(jalur), headers: kepala)));
  }

  /// GET teks (ekspor CSV, N10).
  Future<String> ambilTeks(String jalur, [Map<String, String>? q]) async {
    final kepala = await _kepala();
    return utf8.decode(await _mintaMentah(() => _http.get(_uri(jalur, q), headers: kepala)));
  }

  /// Akun contoh untuk "Masuk cepat"; hanya dijawab server demo di laptop.
  Future<Map<String, Object?>> akunDemo() => _minta(() => _http.get(_uri('/v1/demo/akun')));

  Future<Map<String, Object?>> sehat() => _minta(() => _http.get(_uri('/v1/sehat')));

  Future<void> unggahFoto(String id, List<int> isi) async {
    final kepala = {...await _kepala(), 'content-type': 'image/jpeg'};
    await _minta(() => _http.put(_uri('/v1/foto/$id'), headers: kepala, body: isi));
  }

  Future<List<int>> ambilFoto(String id) async {
    final kepala = await _kepala();
    return _mintaMentah(() => _http.get(_uri('/v1/foto/$id'), headers: kepala));
  }

  Future<Map<String, String>> _kepala() async {
    final t = await _token();
    if (t == null) throw const GalatOtorisasi();
    return {'authorization': 'Bearer $t', 'content-type': 'application/json'};
  }

  Future<({String token, Map<String, Object?> pengguna})> masuk(String kode, String sandi) async {
    final j = await _minta(() => _http.post(_uri('/v1/masuk'),
        headers: {'content-type': 'application/json'}, body: jsonEncode({'kode': kode, 'sandi': sandi})));
    return (token: j['token']! as String, pengguna: Map<String, Object?>.from(j['pengguna']! as Map));
  }

  Future<List<HasilKirim>> kirim(List<Rekaman> rekaman) async {
    final kepala = await _kepala();
    final j = await _minta(() => _http.post(_uri('/v1/sinkron/kirim'),
        headers: kepala, body: jsonEncode({'rekaman': rekaman.map((r) => r.toJson()).toList()})));
    return (j['hasil']! as List).map((e) => HasilKirim.fromJson(Map<String, Object?>.from(e as Map))).toList();
  }

  Future<({List<Rekaman> rekaman, int seqAkhir, bool masihAda})> tarik(int sejak, {int batas = 300}) async {
    final kepala = await _kepala();
    final j = await _minta(() => _http.get(_uri('/v1/sinkron/tarik', {'sejak': '$sejak', 'batas': '$batas'}), headers: kepala));
    return (
      rekaman: (j['rekaman']! as List).map((e) => Rekaman.fromJson(Map<String, Object?>.from(e as Map))).toList(),
      seqAkhir: (j['seq_akhir']! as num).toInt(),
      masihAda: j['masih_ada']! as bool,
    );
  }
}
