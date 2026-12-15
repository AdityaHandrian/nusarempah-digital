import 'dart:convert';
import 'dart:io';

import 'package:nusarempah_server/server.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;

/// Menjalankan server pusat.
///
/// Variabel lingkungan:
/// - `NR_TOKEN_SECRET` (wajib, ≥ 32 karakter): rahasia tanda tangan token.
/// - `DATABASE_URL` (opsional): `postgres://user:sandi@host:5432/db`. Jika
///   kosong, server berjalan dengan penyimpanan memori (khusus pengembangan).
/// - `NR_DB_SSL` (opsional, `0` untuk mematikan SSL ke basis data lokal).
/// - `NR_ACUAN` (opsional): berkas JSON data acuan dan akun awal.
/// - `NR_PIN_AWAL` (opsional): PIN untuk akun awal di `NR_ACUAN`.
/// - `NR_DEMO_PIN` (opsional): jika diisi, server mengisi data contoh demo
///   (fiktif) bila belum ada, dengan PIN ini untuk semua akun demo.
/// - `NR_DEMO_MASUK_CEPAT` (opsional, `1`): aplikasi menampilkan tombol masuk
///   per peran tanpa mengetik PIN. Jangan dipakai di server internet.
/// - `PORT` (opsional, bawaan 8080).
Future<void> main() async {
  final env = Platform.environment;
  final rahasia = env['NR_TOKEN_SECRET'];
  if (rahasia == null || rahasia.length < 32) {
    stderr.writeln('NR_TOKEN_SECRET wajib diisi (minimal 32 karakter).');
    exit(64);
  }
  final url = env['DATABASE_URL'];
  final Penyimpanan simpan;
  if (url == null || url.isEmpty) {
    stderr.writeln('PERINGATAN: DATABASE_URL kosong. Memakai penyimpanan memori; data hilang saat server berhenti.');
    simpan = PenyimpananMemori();
  } else {
    simpan = await PenyimpananPostgres.buka(url, ssl: env['NR_DB_SSL'] != '0');
  }
  final berkasAcuan = env['NR_ACUAN'];
  if (berkasAcuan != null && berkasAcuan.isNotEmpty) {
    final isi = Map<String, Object?>.from(jsonDecode(await File(berkasAcuan).readAsString()) as Map);
    await isiAcuan(simpan, isi, pinAwal: env['NR_PIN_AWAL']);
  }
  final pinDemo = env['NR_DEMO_PIN'];
  if (pinDemo != null && pinDemo.isNotEmpty) {
    final r = await isiDataDemo(simpan, pin: pinDemo);
    stdout.writeln(r == null ? 'Data demo sudah ada, tidak diisi ulang.' : 'Data demo diisi: $r');
  }
  final demo = pinDemo != null && pinDemo.isNotEmpty;
  final api = ApiServer(
    simpan: simpan,
    token: PenerbitToken(rahasia),
    demo: demo,
    pinMasukCepat: demo && env['NR_DEMO_MASUK_CEPAT'] == '1' ? pinDemo : null,
  );
  final port = int.tryParse(env['PORT'] ?? '') ?? 8080;
  final server = await io.serve(const Pipeline().addMiddleware(logRequests()).addHandler(api.handler), InternetAddress.anyIPv4, port);
  stdout.writeln('Server NusaRempah berjalan di port ${server.port}');
}
