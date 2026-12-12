import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/fitur/petani/domain/petani.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../pendukung.dart';
import 'harness.dart';

/// Widget test iterasi 3: menu per peran (N4), alur gudang membentuk batch
/// sampai jejak dan QR (F11), pengiriman dan hasil pembeli (F12, F8), dan
/// dasbor MOV (F14).
void main() {
  final h = Harness();
  setUpAll(Harness.siapkanLokal);
  setUp(h.siapkan);

  /// Ponsel agen dan ponsel gudang lain (bukan aplikasi yang diuji) mencatat
  /// dua pembelian cengkeh A dan menerimanya di gudang.
  Future<void> siapkanBarang(WidgetTester t, {bool terima = true}) => t.runAsync(() async {
        final a = await PerangkatUji.masuk(h.server, 'AGN01');
        await a.mesin.jalankan();
        final p = await a.petani.simpan(const DraftPetani(nama: 'Ibu Halijah', desa: 'Hila', telepon: '081234567890', persetujuanData: true));
        final l = await a.petani.simpanLahan(DraftLahan(petaniId: p.id, nama: 'Kebun Wairua', desa: 'Hila', luasHa: 1.5, komoditas: 'cengkeh'));
        final b1 = await a.pembelian.catat(await a.draf(p.id, berat: 24, lahanId: l.id));
        final b2 = await a.pembelian.catat(await a.draf(p.id, berat: 20, lahanId: l.id));
        await a.mesin.jalankan();
        await a.tutup();
        if (!terima) return;
        final g = await PerangkatUji.masuk(h.server, 'GDG01');
        await g.mesin.jalankan();
        await g.stok.terima(b1.id, 24);
        await g.stok.terima(b2.id, 19.5);
        await g.mesin.jalankan();
        await g.tutup();
      });

  Future<void> kembali(WidgetTester t) async {
    await t.tap(find.byType(BackButton).last);
    await h.tunggu(t, kali: 5);
  }

  testWidgets('N4: menu iterasi 3 per peran (gudang, keuangan, agen)', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'GDG01');
    for (final k in ['menu-batch', 'menu-telusur', 'menu-kirim', 'menu-uji-telusur', 'menu-ekspor']) {
      expect(find.byKey(Key(k)), findsOneWidget, reason: k);
    }
    expect(find.byKey(const Key('menu-dasbor')), findsNothing);
    await h.bongkar(t);
  });

  testWidgets('N4: keuangan melihat dasbor dan ekspor, tidak mengelola batch; agen tidak melihat menu iterasi 3', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'KEU01');
    expect(find.byKey(const Key('menu-dasbor')), findsOneWidget);
    expect(find.byKey(const Key('menu-ekspor')), findsOneWidget);
    expect(find.byKey(const Key('menu-uji-telusur')), findsNothing);
    await h.bongkar(t);

    await h.siapkan();
    await h.pasang(t);
    await h.masuk(t, 'AGN01');
    for (final k in ['menu-dasbor', 'menu-batch', 'menu-telusur', 'menu-kirim', 'menu-uji-telusur', 'menu-ekspor']) {
      expect(find.byKey(Key(k)), findsNothing, reason: k);
    }
    await h.bongkar(t);
  });

  testWidgets('F11 + F12 + F8: gudang membentuk batch, melihat QR dan jejak, mengirim, lalu mencatat hasil pembeli', (t) async {
    await siapkanBarang(t);
    await h.pasang(t);
    await h.masuk(t, 'GDG01');
    await h.ketuk(t, const Key('menu-batch'));
    expect(find.text('Cengkeh · Grade A'), findsOneWidget);
    await h.ketuk(t, const Key('bentuk-cengkeh-A'), kali: 15);

    // Langsung ke jejak batch: QR, kode, dan rantai sampai petani dan lahan.
    expect(find.byKey(const Key('qr-batch')), findsOneWidget);
    expect(find.textContaining('Bisa ditelusuri sampai petani dan lahan'), findsOneWidget);
    await h.lihat(t, find.textContaining('Ibu Halijah').first);
    expect(find.textContaining('Kebun Wairua'), findsWidgets);
    final kode = (t.widget<SelectableText>(find.byKey(const Key('kode-batch')))).data!;
    expect(QrBatch.kodeDari(kode), kode);

    // Kembali ke beranda, buat pengiriman.
    await kembali(t);
    await kembali(t);
    await h.ketuk(t, const Key('menu-kirim'));
    await h.ketuk(t, const Key('kirim-baru'));
    await t.enterText(find.byKey(const Key('isian-pembeli')), 'PT Rempah Uji');
    await h.ketuk(t, Key('pilih-$kode'), kali: 3);
    await h.ketuk(t, const Key('simpan-pengiriman'), kali: 15);
    expect(find.textContaining('PT Rempah Uji'), findsOneWidget);
    expect(find.text('Menunggu hasil'), findsOneWidget);

    // Hasil pembeli: ada yang ditolak, alasan wajib dipilih.
    await t.tap(find.textContaining('PT Rempah Uji'));
    await h.tunggu(t, kali: 10);
    await h.ketuk(t, const Key('catat-hasil'));
    await t.enterText(find.byKey(Key('tolak-$kode')), '2');
    await h.tunggu(t, kali: 3);
    expect(find.descendant(of: find.byKey(Key('terima-$kode')), matching: find.text('41,5')), findsOneWidget,
        reason: 'diterima menyesuaikan otomatis: 43,5 - 2');
    await h.ketuk(t, const Key('simpan-hasil'), kali: 10);
    expect(find.textContaining('Pilih alasan penolakan'), findsOneWidget);
    await h.ketuk(t, Key('alasan-$kode-kadar_air'), kali: 3);
    await h.ketuk(t, const Key('simpan-hasil'), kali: 15);
    expect(find.byKey(const Key('persen-tolak')), findsOneWidget);
    expect(find.textContaining('4,6%'), findsWidgets);
    await h.bongkar(t);
  });

  testWidgets('Telusuri: kode yang diketik membuka jejak; kode asing ditolak dengan pesan', (t) async {
    await siapkanBarang(t);
    await h.pasang(t);
    await h.masuk(t, 'GDG01');
    await h.ketuk(t, const Key('menu-batch'));
    await h.ketuk(t, const Key('bentuk-cengkeh-A'), kali: 15);
    final kode = (t.widget<SelectableText>(find.byKey(const Key('kode-batch')))).data!;
    await kembali(t);
    await kembali(t);

    await h.ketuk(t, const Key('menu-telusur'));
    await t.enterText(find.byKey(const Key('isian-kode-batch')), 'ABC');
    await h.ketuk(t, const Key('cari-batch'));
    expect(find.textContaining('Bukan label batch'), findsOneWidget);
    await t.enterText(find.byKey(const Key('isian-kode-batch')), kode.toLowerCase());
    await h.ketuk(t, const Key('cari-batch'), kali: 10);
    expect(find.byKey(const Key('qr-batch')), findsOneWidget);
    expect(find.text(kode), findsWidgets);
    await h.bongkar(t);
  });

  testWidgets('F14: pengurus membuka dasbor 7 indikator dan hanya bisa mengisi angka bagiannya', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'PGR01');
    await h.ketuk(t, const Key('menu-dasbor'), kali: 15);
    for (final m in IndikatorMov.values) {
      await h.lihat(t, find.byKey(Key('indikator-${m.kode}')));
      expect(find.byKey(Key('indikator-${m.kode}')), findsOneWidget, reason: m.kode);
    }
    await h.lihat(t, find.byKey(const Key('isi-angka')));
    await h.ketuk(t, const Key('isi-angka'));
    expect(find.byKey(Key('isian-${JenisInput.surveiTransparansi.kode}')), findsOneWidget);
    expect(find.byKey(Key('isian-${JenisInput.biayaCloud.kode}')), findsNothing, reason: 'biaya diisi keuangan');
    await t.enterText(find.byKey(Key('isian-${JenisInput.surveiTransparansi.kode}')), '78');
    await h.ketuk(t, const Key('simpan-angka'), kali: 15);
    await h.lihat(t, find.byKey(Key('nilai-${IndikatorMov.transparansiHarga.kode}')));
    expect(t.widget<Text>(find.byKey(Key('nilai-${IndikatorMov.transparansiHarga.kode}'))).data, '78%');
    await h.bongkar(t);
  });
}
