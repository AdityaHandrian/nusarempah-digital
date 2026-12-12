import 'dart:convert';

import 'package:uuid/uuid.dart';

import '../../../core/galat.dart';
import '../../../core/keamanan/penyandi.dart';
import '../../../core/keamanan/penyimpanan_rahasia.dart';
import '../../../core/konfigurasi.dart';
import '../../../data/jarak_jauh/klien_api.dart';
import '../domain/pengguna.dart';

/// Masuk online dengan server, dan masuk offline dengan PIN yang tersimpan
/// sebagai hash di Keystore (N1, N9).
class RepositoriAutentikasiImpl implements RepositoriAutentikasi {
  RepositoriAutentikasiImpl({
    required KlienApi api,
    required PenyimpananRahasia rahasia,
    DateTime Function()? jam,
    this.iterasiPin = 20000,
  })  : _api = api,
        _rahasia = rahasia,
        _jam = jam ?? (() => DateTime.now().toUtc());

  final KlienApi _api;
  final PenyimpananRahasia _rahasia;
  final DateTime Function() _jam;
  final int iterasiPin;

  static const kunciToken = 'token';
  static const _kunciSesi = 'sesi_aktif';
  static const _kunciPerangkat = 'perangkat_id';
  static String _kunciKredensial(String kode) => 'kred_$kode';

  @override
  Future<Pengguna> masuk(String kode, String pin) async {
    final k = kode.trim().toUpperCase();
    if (k.isEmpty) throw const GalatValidasi('Kode pengguna wajib diisi.', kolom: 'kode');
    if (!RegExp(r'^\d{6}$').hasMatch(pin)) throw const GalatValidasi('PIN terdiri dari 6 angka.', kolom: 'pin');
    try {
      final h = await _api.masuk(k, pin);
      final p = Pengguna.fromJson(h.pengguna);
      await _rahasia.tulis(kunciToken, h.token);
      await _rahasia.tulis(_kunciKredensial(k), jsonEncode({
        'hash_pin': await HashPin.buat(pin, iterasi: iterasiPin),
        'pengguna': p.toJson(),
        'terakhir_online': _jam().toIso8601String(),
        'gagal': 0,
      }));
      await _rahasia.tulis(_kunciSesi, jsonEncode(p.toJson()));
      return p;
    } on GalatOtorisasi {
      throw const GalatPengguna('Kode atau PIN salah.');
    } on GalatJaringan {
      return _masukOffline(k, pin);
    }
  }

  Future<Pengguna> _masukOffline(String kode, String pin) async {
    final raw = await _rahasia.baca(_kunciKredensial(kode));
    if (raw == null) {
      throw const GalatPengguna('Tidak ada sinyal. Masuk pertama kali di ponsel ini harus tersambung internet.');
    }
    final kred = Map<String, Object?>.from(jsonDecode(raw) as Map);
    final gagal = (kred['gagal'] as num?)?.toInt() ?? 0;
    if (gagal >= Konfigurasi.maksGagalOffline) {
      throw const GalatPengguna('PIN salah terlalu banyak. Sambungkan internet untuk masuk.');
    }
    final terakhir = DateTime.parse(kred['terakhir_online']! as String);
    if (_jam().difference(terakhir) > Konfigurasi.masaMasukOffline) {
      throw const GalatPengguna('Sudah lebih dari 14 hari tanpa sinyal. Sambungkan internet sekali untuk masuk.');
    }
    if (!await HashPin.cocok(pin, kred['hash_pin']! as String)) {
      kred['gagal'] = gagal + 1;
      await _rahasia.tulis(_kunciKredensial(kode), jsonEncode(kred));
      throw const GalatPengguna('Kode atau PIN salah.');
    }
    kred['gagal'] = 0;
    await _rahasia.tulis(_kunciKredensial(kode), jsonEncode(kred));
    final p = Pengguna.fromJson(Map<String, Object?>.from(kred['pengguna']! as Map));
    await _rahasia.tulis(_kunciSesi, jsonEncode(p.toJson()));
    return p;
  }

  @override
  Future<Pengguna?> sesiTersimpan() async {
    final raw = await _rahasia.baca(_kunciSesi);
    return raw == null ? null : Pengguna.fromJson(Map<String, Object?>.from(jsonDecode(raw) as Map));
  }

  @override
  Future<void> keluar() => _rahasia.hapus(_kunciSesi);

  @override
  Future<String> perangkatId() async {
    var id = await _rahasia.baca(_kunciPerangkat);
    if (id == null) {
      id = const Uuid().v4();
      await _rahasia.tulis(_kunciPerangkat, id);
    }
    return id;
  }
}
