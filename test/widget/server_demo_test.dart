import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/core/alamat_server.dart';

import 'harness.dart';

/// Pengaturan alamat server di layar masuk (demo dengan laptop sebagai
/// server lewat hotspot atau tunnel, tanpa akun hosting).
void main() {
  final h = Harness();
  setUpAll(Harness.siapkanLokal);
  setUp(h.siapkan);

  Future<void> bukaDialog(WidgetTester t) async {
    await t.tap(find.byKey(const Key('atur-server')));
    await t.pumpAndSettle();
  }

  testWidgets('menampilkan alamat, menolak isian salah, dan menguji server', (t) async {
    await h.pasang(t);
    expect(find.text('Server: http://server.uji'), findsOneWidget);
    await bukaDialog(t);

    await t.enterText(find.byKey(const Key('isian-server')), '192.168.43.10:8080');
    await t.tap(find.byKey(const Key('uji-server')));
    await h.tunggu(t, kali: 3);
    expect(find.textContaining('http://'), findsWidgets);
    expect(find.byKey(const Key('status-server')), findsOneWidget);

    await t.enterText(find.byKey(const Key('isian-server')), 'http://server.uji/');
    await t.tap(find.byKey(const Key('uji-server')));
    await h.tunggu(t, kali: 5);
    expect(find.text('Server tersambung.'), findsOneWidget);

    h.server.putus = true;
    await t.tap(find.byKey(const Key('uji-server')));
    await h.tunggu(t, kali: 5);
    expect(find.textContaining('tidak dapat dihubungi'), findsOneWidget);
    await h.bongkar(t);
  });

  testWidgets('menyimpan alamat baru lalu tetap bisa masuk', (t) async {
    await h.pasang(t);
    await bukaDialog(t);
    await t.enterText(find.byKey(const Key('isian-server')), 'http://192.168.43.10:8080/');
    await t.tap(find.byKey(const Key('simpan-server')));
    await h.tunggu(t, kali: 5);
    expect(find.byKey(const Key('isian-server')), findsNothing);
    expect(find.text('Server: http://192.168.43.10:8080'), findsOneWidget);
    expect(h.rahasia.isi[AlamatServer.kunci], 'http://192.168.43.10:8080');

    // Server uji menjawab semua host, jadi masuk tetap berhasil.
    await h.masuk(t, 'AGN01');
    expect(find.byKey(const Key('tombol-masuk')), findsNothing);
    await h.bongkar(t);
  });
}
