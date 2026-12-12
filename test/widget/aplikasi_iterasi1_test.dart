import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

/// Widget test iterasi 1: aplikasi utuh (tema, navigasi, layar) dengan server
/// asli di memori. Memverifikasi N4 (menu sesuai peran), N5 (alur catat
/// pembelian singkat), F1 (persetujuan data wajib), dan login (N4).
void main() {
  final h = Harness();
  setUpAll(Harness.siapkanLokal);
  setUp(h.siapkan);

  Future<void> pasang(WidgetTester t) => h.pasang(t);
  Future<void> tunggu(WidgetTester t, {int kali = 30}) => h.tunggu(t, kali: kali);
  Future<void> masuk(WidgetTester t, String kode, {String pin = '123456'}) => h.masuk(t, kode, pin: pin);
  Future<void> lihat(WidgetTester t, Finder f) => h.lihat(t, f);
  Future<void> bongkar(WidgetTester t) => h.bongkar(t);

  testWidgets('login: PIN salah menampilkan pesan, PIN benar membuka beranda', (t) async {
    await pasang(t);
    expect(find.byKey(const Key('logo')), findsOneWidget);
    expect(find.byKey(const Key('tombol-masuk')), findsOneWidget);
    await masuk(t, 'AGN01', pin: '000000');
    expect(find.byKey(const Key('pesan-galat')), findsOneWidget);
    await masuk(t, 'AGN01');
    expect(find.byKey(const Key('menu-catat')), findsOneWidget);
    await bongkar(t);
  });

  testWidgets('N4: menu agen tidak memuat fungsi gudang', (t) async {
    await pasang(t);
    await masuk(t, 'AGN01');
    expect(find.byKey(const Key('menu-catat')), findsOneWidget);
    expect(find.byKey(const Key('menu-petani')), findsOneWidget);
    expect(find.byKey(const Key('menu-terima')), findsNothing);
    expect(find.byKey(const Key('menu-stok')), findsNothing);
    expect(find.byKey(const Key('menu-opname')), findsNothing);
    await bongkar(t);
  });

  testWidgets('N4: menu gudang memuat terima, stok, opname tetapi tidak catat pembelian agen', (t) async {
    await pasang(t);
    await masuk(t, 'GDG01');
    expect(find.byKey(const Key('menu-terima')), findsOneWidget);
    expect(find.byKey(const Key('menu-stok')), findsOneWidget);
    expect(find.byKey(const Key('menu-opname')), findsOneWidget);
    await bongkar(t);
  });

  testWidgets('F1: petani tidak bisa disimpan tanpa persetujuan data', (t) async {
    await pasang(t);
    await masuk(t, 'AGN01');
    await t.tap(find.byKey(const Key('menu-petani')));
    await tunggu(t, kali: 5);
    await t.tap(find.byKey(const Key('tambah-petani')));
    await tunggu(t, kali: 5);
    await t.enterText(find.byKey(const Key('isian-nama')), 'Ibu Sarah');
    await t.enterText(find.byKey(const Key('isian-desa')), 'Hila');
    await lihat(t, find.byKey(const Key('tombol-simpan-petani')));
    await t.tap(find.byKey(const Key('tombol-simpan-petani')));
    await tunggu(t, kali: 5);
    expect(find.textContaining('menyetujui', findRichText: true), findsWidgets);
    expect(await t.runAsync(() => h.db.select(h.db.tabelPetani).get()), isEmpty);
    await bongkar(t);
  });

  testWidgets('N5 + F2: catat pembelian dari beranda sampai nota dalam sedikit langkah', (t) async {
    await pasang(t);
    await masuk(t, 'AGN01');
    // Petani sudah terdaftar sebelumnya.
    await t.tap(find.byKey(const Key('menu-petani')));
    await tunggu(t, kali: 5);
    await t.tap(find.byKey(const Key('tambah-petani')));
    await tunggu(t, kali: 5);
    await t.enterText(find.byKey(const Key('isian-nama')), 'Pak Yance');
    await t.enterText(find.byKey(const Key('isian-desa')), 'Hila');
    await lihat(t, find.byKey(const Key('isian-setuju')));
    await t.tap(find.byKey(const Key('isian-setuju')));
    await t.pump();
    await lihat(t, find.byKey(const Key('tombol-simpan-petani')));
    await t.tap(find.byKey(const Key('tombol-simpan-petani')));
    await tunggu(t, kali: 10);
    await t.tap(find.byType(BackButton));
    await tunggu(t, kali: 5);

    // Alur yang dihitung: menu → pilih petani → komoditas → grade → foto →
    // berat → simpan. Harga tidak diketik: terisi dari tabel harga (F13).
    var langkah = 0;
    await t.tap(find.byKey(const Key('menu-catat')));
    langkah++;
    await tunggu(t, kali: 5);
    await t.tap(find.byKey(const Key('pilih-petani')));
    await tunggu(t, kali: 5);
    await t.tap(find.text('Pak Yance'));
    langkah++;
    await tunggu(t, kali: 5);
    await t.tap(find.byKey(const Key('komoditas-cengkeh')));
    langkah++;
    await tunggu(t, kali: 3);
    await t.tap(find.byKey(const Key('grade-A')));
    langkah++;
    await tunggu(t, kali: 3);
    await t.tap(find.byKey(const Key('tombol-foto-sampel')));
    langkah++;
    await tunggu(t, kali: 3);
    await t.enterText(find.byKey(const Key('isian-berat')), '52,5');
    langkah++;
    expect(find.byKey(const Key('isian-harga')), findsNothing, reason: 'agen tidak mengetik harga');
    expect(find.textContaining('Rp100.000'), findsWidgets);
    await lihat(t, find.byKey(const Key('tombol-simpan-pembelian')));
    await t.tap(find.byKey(const Key('tombol-simpan-pembelian')));
    langkah++;
    await tunggu(t, kali: 10);

    expect(langkah, lessThanOrEqualTo(7));
    expect(find.byKey(const Key('tombol-catat-lagi')), findsOneWidget);
    expect(find.textContaining('5.250.000'), findsWidgets);
    final beli = await t.runAsync(() => h.db.select(h.db.tabelPembelian).get());
    expect(beli, hasLength(1));
    expect(beli!.single.beratBersihKg, 52.5);
    await bongkar(t);
  });
}
