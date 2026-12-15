import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:nusarempah_digital/app/aplikasi.dart';
import 'package:nusarempah_digital/app/penyedia.dart';
import 'package:nusarempah_digital/core/keamanan/penyandi.dart';
import 'package:nusarempah_digital/core/keamanan/penyimpanan_rahasia.dart';
import 'package:nusarempah_digital/data/lokal/basis_data.dart';
import 'package:nusarempah_digital/fitur/autentikasi/data/repositori_autentikasi_impl.dart';

import '../pendukung.dart';

/// Aplikasi utuh (tema, navigasi, layar) dengan server asli di memori.
class Harness {
  late JamUji jam;
  late ServerUji server;
  late BasisData db;
  late PenyimpananRahasiaMemori rahasia;
  final kamera = PengambilFotoUji();

  static Future<void> siapkanLokal() async {
    Intl.defaultLocale = 'id_ID';
    await initializeDateFormatting('id_ID');
  }

  Future<void> siapkan() async {
    jam = JamUji();
    server = ServerUji(jam);
    await server.siapkan();
    db = BasisData(NativeDatabase.memory());
    rahasia = PenyimpananRahasiaMemori();
  }

  Future<void> pasang(WidgetTester t) async {
    final penyandi = await t.runAsync(() => PenyandiData.muat(rahasia));
    // Lebar ponsel umum (412 dp); dibuat tinggi agar formulir jarang perlu digulir.
    t.view.devicePixelRatio = 2.625;
    t.view.physicalSize = const Size(412 * 2.625, 1400 * 2.625);
    addTearDown(t.view.reset);
    final folder = folderUji();
    await t.pumpWidget(ProviderScope(
      overrides: [
        basisDataProvider.overrideWithValue(db),
        penyimpananRahasiaProvider.overrideWithValue(rahasia),
        penyandiProvider.overrideWithValue(penyandi!),
        httpProvider.overrideWithValue(server.klien()),
        urlServerAwalProvider.overrideWithValue('http://server.uji'),
        jamProvider.overrideWithValue(jam.call),
        konektivitasProvider.overrideWithValue(const Stream.empty()),
        pengambilFotoProvider.overrideWithValue(kamera),
        folderAplikasiProvider.overrideWithValue(folder),
        repoAutentikasiProvider.overrideWith((ref) => RepositoriAutentikasiImpl(
            api: ref.watch(klienApiProvider), rahasia: rahasia, jam: jam.call, iterasiPin: 1000)),
      ],
      child: const AplikasiNusaRempah(),
    ));
    await t.pump();
  }

  /// Pekerjaan nyata (PBKDF2, server, SQLite, berkas) berjalan di luar fake-async.
  Future<void> tunggu(WidgetTester t, {int kali = 30}) async {
    for (var i = 0; i < kali; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await t.pump(const Duration(milliseconds: 100));
    }
    // Pastikan animasi pindah layar selesai (rute yang sedang beranimasi
    // mengabaikan sentuhan).
    await t.pump(const Duration(milliseconds: 600));
    await t.pump();
  }

  Future<void> masuk(WidgetTester t, String kode, {String pin = pinUji, bool bukaSemuaMenu = true}) async {
    await t.enterText(find.byKey(const Key('isian-kode')), kode);
    await t.enterText(find.byKey(const Key('isian-pin')), pin);
    await t.tap(find.byKey(const Key('tombol-masuk')));
    await tunggu(t);
    // Sebagian menu ada di balik "Semua menu".
    if (bukaSemuaMenu && find.byKey(const Key('menu-semua')).evaluate().isNotEmpty) await ketuk(t, const Key('menu-semua'), kali: 1);
  }

  /// Gulir layar sampai [f] terlihat (daftar dibangun malas).
  Future<void> lihat(WidgetTester t, Finder f) async {
    await t.scrollUntilVisible(f, 200, scrollable: find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down).last);
    await t.ensureVisible(f);
    await t.pump();
  }

  Future<void> ketuk(WidgetTester t, Key k, {int kali = 5}) async {
    await t.tap(find.byKey(k));
    await tunggu(t, kali: kali);
  }

  Future<void> bongkar(WidgetTester t) async {
    // Tutup di zona fake-async (bukan runAsync): sinkron yang masih tertunda
    // di zona ini harus bisa selesai dulu, kalau tidak terjadi deadlock.
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    final tutup = db.close();
    await t.pump(const Duration(seconds: 1));
    await tutup;
  }
}
