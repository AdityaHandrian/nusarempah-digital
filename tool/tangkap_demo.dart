import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/app/widget_umum.dart';
import 'package:nusarempah_server/server.dart' show ApiServer, PenerbitToken, fotoDemo, isiDataDemo;

import '../test/pendukung.dart';
import '../test/widget/harness.dart';

/// Server uji dalam mode demo, supaya tombol simulasi bank tampil.
class _ServerDemo extends ServerUji {
  _ServerDemo(super.jam);
  late final ApiServer _api = ApiServer(simpan: simpan, token: PenerbitToken(rahasiaUji), jam: jam.call, demo: true, pinMasukCepat: pinUji);
  @override
  ApiServer get api => _api;
  @override
  set api(ApiServer _) {}
}

/// Kamera tiruan yang memberi gambar sungguhan agar fotonya terlihat.
class _KameraDemo extends PengambilFotoUji {
  @override
  Future<List<int>?> ambil() async => fotoDemo('cengkeh', 'A');
}

class _HarnessDemo extends Harness {
  @override
  // ignore: overridden_fields
  final PengambilFotoUji kamera = _KameraDemo();
}

/// Menjalankan alur demo "satu karung cengkeh" dan menangkap layarnya untuk
/// catatan demo. Sekaligus memastikan langkah di catatan bisa dijalankan.
///
///   flutter test tool/tangkap_demo.dart --dart-define=KELUARAN=build/demo
void main() {
  const keluaran = String.fromEnvironment('KELUARAN', defaultValue: 'build/tangkapan');
  const lebar = int.fromEnvironment('LEBAR', defaultValue: 412);
  const skala = int.fromEnvironment('SKALA_PERSEN', defaultValue: 100);
  const tinggi = int.fromEnvironment('TINGGI', defaultValue: 915);
  const petani = String.fromEnvironment('PETANI', defaultValue: 'Abdul Ohorella');
  final h = _HarnessDemo();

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
    h.jam.sekarang = DateTime.utc(2026, 12, 15, 2);
    final s = _ServerDemo(h.jam);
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

  Future<void> keluar(WidgetTester t) async {
    await t.tap(find.byIcon(Icons.logout));
    await h.tunggu(t, kali: 5);
    await t.tap(find.widgetWithText(FilledButton, 'Keluar'));
    await h.tunggu(t, kali: 15);
  }

  Future<void> masukLagi(WidgetTester t, String peran) async {
    await h.tunggu(t, kali: 10);
    await h.ketuk(t, Key('demo-$peran'));
    await h.tunggu(t, kali: 60);
  }

  Future<void> lihatKetuk(WidgetTester t, Finder f, {int kali = 15}) async {
    await h.lihat(t, f);
    await t.tap(f);
    await h.tunggu(t, kali: kali);
  }

  testWidgets('satu karung cengkeh', (t) async {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('dev.fluttercommunity.plus/share'), (c) async => 'ok');
    await mulai(t, null);
    await h.tunggu(t, kali: 10);
    await simpan(t, '00-masuk');
    await masukLagi(t, 'agen');
    await simpan(t, '01-beranda-agen');

    // Foto panduan diunduh saat pertama dibuka, jadi buka sekali selagi ada sinyal.
    await buka(t, 'menu-catat');
    await h.ketuk(t, const Key('komoditas-cengkeh'));
    await h.ketuk(t, const Key('tombol-panduan'), kali: 40);
    await t.tapAt(const Offset(200, 40));
    await h.tunggu(t, kali: 5);
    await kembali(t);

    // Agen, tanpa sinyal
    h.server.putus = true;
    await buka(t, 'menu-catat');
    await h.ketuk(t, const Key('pilih-petani'), kali: 10);
    await simpan(t, '02-pilih-petani');
    await t.enterText(find.byType(TextField).last, petani);
    await h.tunggu(t, kali: 15);
    await t.tap(find.widgetWithText(ListTile, petani).first);
    await h.tunggu(t, kali: 8);
    await h.ketuk(t, const Key('komoditas-cengkeh'));
    await simpan(t, '02b-lahan');
    await h.ketuk(t, const Key('tombol-panduan'));
    await simpan(t, '03-panduan');
    await t.tapAt(const Offset(200, 40));
    await h.tunggu(t, kali: 5);
    await h.ketuk(t, const Key('grade-A'));
    await lihatKetuk(t, find.byKey(const Key('tombol-foto-sampel')), kali: 5);
    await h.lihat(t, find.byKey(const Key('isian-berat')));
    await t.enterText(find.byKey(const Key('isian-berat')), '52,5');
    FocusManager.instance.primaryFocus?.unfocus();
    await h.tunggu(t, kali: 3);
    await h.lihat(t, find.byKey(const Key('tombol-simpan-pembelian')));
    await simpan(t, '04-catat');
    await h.ketuk(t, const Key('tombol-simpan-pembelian'), kali: 25);
    await simpan(t, '05-nota');
    await kembali(t);
    await h.tunggu(t, kali: 10);
    await simpan(t, '06-belum-terkirim');
    h.server.putus = false;
    await t.tap(find.byType(KartuStatusSinkron));
    await h.tunggu(t, kali: 10);
    await t.tap(find.text('Sinkron sekarang'));
    await h.tunggu(t, kali: 40);
    await kembali(t);
    await simpan(t, '07-terkirim');
    await keluar(t);

    // Gudang
    await masukLagi(t, 'gudang');
    await buka(t, 'menu-terima');
    await simpan(t, '10-terima');
    await lihatKetuk(t, find.widgetWithText(ListTile, petani).first);
    await t.enterText(find.byKey(const Key('isian-berat-terima')), '51');
    await h.tunggu(t, kali: 3);
    await simpan(t, '11-timbang-ulang');
    await h.ketuk(t, const Key('tombol-terima'), kali: 10);
    await simpan(t, '12-peringatan');
    await h.tunggu(t, kali: 60);
    await kembali(t);
    await buka(t, 'menu-batch');
    await simpan(t, '13-siap-batch');
    await h.ketuk(t, const Key('bentuk-cengkeh-A'), kali: 15);
    await h.tunggu(t, kali: 60);
    final kode = t.widget<SelectableText>(find.byKey(const Key('kode-batch'))).data!;
    debugPrint('BATCH $kode lengkap=${find.textContaining('Bisa ditelusuri').evaluate().isNotEmpty}');
    await simpan(t, '14-qr');
    await t.drag(find.byType(ListView).last, const Offset(0, -520));
    await h.tunggu(t, kali: 5);
    await simpan(t, '15-jejak');
    await kembali(t);
    await kembali(t);
    await buka(t, 'menu-kirim');
    await t.tap(find.text('Kirim batch'));
    await h.tunggu(t, kali: 10);
    await t.enterText(find.byKey(const Key('isian-pembeli')), 'PT Rempah Contoh');
    await h.tunggu(t, kali: 2);
    await lihatKetuk(t, find.byKey(Key('pilih-$kode')), kali: 5);
    FocusManager.instance.primaryFocus?.unfocus();
    await h.tunggu(t, kali: 3);
    await simpan(t, '16-kirim');
    await h.ketuk(t, const Key('simpan-pengiriman'), kali: 15);
    await h.tunggu(t, kali: 60);
    await t.tap(find.text('PT Rempah Contoh'));
    await h.tunggu(t, kali: 10);
    await simpan(t, '17-surat-jalan');
    await kembali(t);
    await kembali(t);
    await keluar(t);

    // Keuangan
    await masukLagi(t, 'keuangan');
    await buka(t, 'menu-bayar');
    await simpan(t, '20-bayar');
    final baris = find.ancestor(of: find.text('$petani · cengkeh A'), matching: find.byType(ListTile)).first;
    await h.lihat(t, baris);
    await t.tap(find.descendant(of: baris, matching: find.byType(Checkbox)));
    await h.tunggu(t, kali: 3);
    await simpan(t, '21-setujui');
    await h.ketuk(t, const Key('tombol-setujui'), kali: 30);
    await t.tap(find.byKey(const Key('tab-disetujui')));
    await h.tunggu(t, kali: 10);
    await simpan(t, '22-disetujui');
    await h.ketuk(t, const Key('tombol-ekspor'), kali: 40);
    await simpan(t, '22b-ekspor');
    await h.tunggu(t, kali: 60);
    await t.tap(find.text('Di bank'));
    await h.tunggu(t, kali: 10);
    await simpan(t, '23-di-bank');
    await h.ketuk(t, const Key('tombol-simulasi-bank'), kali: 40);
    await simpan(t, '24-simulasi');
    await h.tunggu(t, kali: 60);
    await t.tap(find.text('Dibayar'));
    await h.tunggu(t, kali: 10);
    await simpan(t, '25-dibayar');
    debugPrint('DIBAYAR ${find.text('$petani · cengkeh A').evaluate().length}');
    await kembali(t);
    await keluar(t);

    // Pengurus
    await masukLagi(t, 'pengurus');
    await simpan(t, '30-beranda-pengurus');
    await buka(t, 'menu-dasbor');
    await h.tunggu(t, kali: 20);
    await simpan(t, '31-dasbor');
    await t.tap(find.text('Selisih stok'));
    await h.tunggu(t, kali: 10);
    await simpan(t, '32-dasbor-rinci');
    await kembali(t);
    await buka(t, 'menu-harga');
    await simpan(t, '33-harga');
    await kembali(t);
    await h.bongkar(t);
  });
}
