import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_server/server.dart' show isiDataDemo;

import '../test/pendukung.dart';
import '../test/widget/harness.dart';

/// Menangkap layar utama aplikasi memakai data demo, tanpa HP.
///
///   flutter test tool/tangkap_layar.dart --dart-define=KELUARAN=build/tangkapan
void main() {
  const keluaran = String.fromEnvironment('KELUARAN', defaultValue: 'build/tangkapan');
  const lebar = int.fromEnvironment('LEBAR', defaultValue: 412);
  const skala = int.fromEnvironment('SKALA_PERSEN', defaultValue: 100);
  const tinggi = int.fromEnvironment('TINGGI', defaultValue: 915);
  final h = Harness();

  Future<void> muatHuruf() async {
    final flutter = Platform.environment['FLUTTER_ROOT'] ?? 'C:/flutter';
    final dir = '$flutter/bin/cache/artifacts/material_fonts';
    Future<ByteData> baca(String f) async => ByteData.sublistView(await File(f).readAsBytes());
    final r = FontLoader('Roboto');
    for (final b in ['regular', 'medium', 'bold']) {
      r.addFont(baca('$dir/roboto-$b.ttf'));
    }
    await r.load();
    await (FontLoader('MaterialIcons')..addFont(baca('$dir/materialicons-regular.otf'))).load();
    final huruf = Directory('assets/huruf');
    if (huruf.existsSync()) {
      final a = FontLoader('Atkinson');
      for (final f in huruf.listSync().whereType<File>().where((f) => f.path.endsWith('.ttf'))) {
        a.addFont(baca(f.path));
      }
      await a.load();
    }
  }

  setUpAll(() async {
    await Harness.siapkanLokal();
    await muatHuruf();
  });
  setUp(() async {
    await h.siapkan();
    final s = ServerUji(h.jam);
    await isiDataDemo(s.simpan, pin: pinUji, sekarang: h.jam.sekarang, iterasiPin: 1000);
    h.server = s;
  });

  Future<void> simpan(WidgetTester t, String nama) async {
    await t.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        // Hanya aset: foto berkas bisa membuat penantian ini tidak selesai.
        final g = (e.widget as Image).image;
        if (g is AssetImage) await precacheImage(g, e);
      }
    });
    await t.pump(const Duration(milliseconds: 400));
    final lapis = t.binding.renderViews.first.debugLayer! as OffsetLayer;
    await t.runAsync(() async {
      final g = await lapis.toImage(Offset.zero & t.view.physicalSize, pixelRatio: 1);
      final b = await g.toByteData(format: ui.ImageByteFormat.png);
      await (await File('$keluaran/$nama.png').create(recursive: true)).writeAsBytes(b!.buffer.asUint8List());
    });
  }

  Future<void> mulai(WidgetTester t, String? kode) async {
    await h.pasang(t);
    t.platformDispatcher.textScaleFactorTestValue = skala / 100;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    t.view.physicalSize = const Size(lebar * 2.625, tinggi * 2.625);
    await t.pump();
    if (kode != null) {
      await h.masuk(t, kode, bukaSemuaMenu: false);
      await h.tunggu(t, kali: 60);
    }
  }

  Future<void> buka(WidgetTester t, String kunci) async {
    // Layar ditinggikan sebentar supaya semua menu terbangun dan bisa diketuk.
    t.view.physicalSize = const Size(lebar * 2.625, 2400 * 2.625);
    await t.pump();
    if (find.byKey(Key(kunci)).evaluate().isEmpty) await h.ketuk(t, const Key('menu-semua'), kali: 1);
    await h.ketuk(t, Key(kunci), kali: 5);
    t.view.physicalSize = const Size(lebar * 2.625, tinggi * 2.625);
    await h.tunggu(t, kali: 20);
  }

  Future<void> kembali(WidgetTester t) async {
    await t.tap(find.byType(BackButton).last);
    await h.tunggu(t, kali: 5);
  }

  testWidgets('masuk', (t) async {
    await mulai(t, null);
    await simpan(t, '01-masuk');
    await h.bongkar(t);
  });

  testWidgets('agen', (t) async {
    await mulai(t, 'AGN01');
    await simpan(t, '02-beranda-agen');
    await buka(t, 'menu-catat');
    await t.tap(find.byKey(const Key('komoditas-cengkeh')));
    await h.tunggu(t, kali: 5);
    await t.tap(find.byKey(const Key('grade-A')));
    await h.tunggu(t, kali: 5);
    await h.lihat(t, find.byKey(const Key('isian-berat')));
    await t.enterText(find.byKey(const Key('isian-berat')), '52,5');
    FocusManager.instance.primaryFocus?.unfocus();
    await h.tunggu(t, kali: 5);
    await simpan(t, '04-catat-bawah');
    await t.drag(find.byType(ListView).last, const Offset(0, 2000));
    await h.tunggu(t, kali: 3);
    await simpan(t, '03-catat-atas');
    await kembali(t);
    await buka(t, 'menu-riwayat');
    await simpan(t, '05-riwayat');
    await t.tap(find.byType(ListTile).at(1));
    await h.tunggu(t, kali: 15);
    await simpan(t, '06-nota');
    await h.bongkar(t);
  });

  for (final (kode, layar) in [
    ('GDG01', {'menu-terima': '11-terima', 'menu-stok': '12-stok', 'menu-opname': '13-opname', 'menu-batch': '14-batch', 'menu-kirim': '15-pengiriman', 'menu-telusur': '16-telusur'}),
    ('KEU01', {'menu-bayar': '21-pembayaran', 'menu-slip': '22-slip'}),
    ('PGR01', {'menu-dasbor': '31-dasbor', 'menu-laporan': '32-indikator', 'menu-harga': '33-harga', 'menu-akun': '34-akun', 'menu-uji': '35-uji-silang', 'menu-grade': '36-grade', 'menu-petani': '37-petani', 'menu-sinkron': '38-sinkron'}),
  ]) {
    testWidgets(kode, (t) async {
      await mulai(t, kode);
      await simpan(t, '${layar.values.first[0]}0-beranda-$kode');
      for (final e in layar.entries) {
        await buka(t, e.key);
        await simpan(t, e.value);
        await kembali(t);
      }
      await h.bongkar(t);
    });
  }
}
