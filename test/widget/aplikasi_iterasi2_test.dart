import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/app/penyedia.dart';
import 'package:nusarempah_digital/fitur/autentikasi/data/repositori_autentikasi_impl.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../pendukung.dart';
import 'harness.dart';

/// Widget test iterasi 2: menu per peran (N4), formulir pembelian dengan
/// grade, harga tabel, dan foto wajib (F7, F13, N5), alur persetujuan bayar
/// (F5), pengumuman harga oleh pengurus (F13), dan kelola akun (F9).
void main() {
  final h = Harness();
  setUpAll(Harness.siapkanLokal);
  setUp(h.siapkan);

  Future<void> buatPetaniDiServer(WidgetTester t) => t.runAsync(() async {
    await h.server.simpan.transaksi((s) => s.simpan(Rekaman(
          entitas: Entitas.petani,
          id: 'p-1',
          data: {
            'kode': 'P-AGN01-0001',
            'nama': 'Pak Yance',
            'desa': 'Hila',
            'kecamatan': 'K1',
            'telepon': '081234567890',
            'bank': 'BRI',
            'no_rekening': '1234567890',
            'persetujuan_data': true,
            'aktif': true,
          },
          kecamatan: 'K1',
          diubahPada: h.jam.sekarang,
          diubahOleh: 'u-AGN01',
          peran: Peran.agen,
        )));
  });

  testWidgets('N4: menu sesuai peran untuk keuangan, pengurus, dan agen', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'KEU01');
    for (final k in ['menu-bayar', 'menu-slip', 'menu-laporan', 'menu-harga']) {
      expect(find.byKey(Key(k)), findsOneWidget, reason: k);
    }
    for (final k in ['menu-catat', 'menu-akun', 'menu-terima']) {
      expect(find.byKey(Key(k)), findsNothing, reason: k);
    }
    await h.bongkar(t);
  });

  testWidgets('N4: pengurus punya menu akun dan standar grading; agen tidak', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'PGR01');
    expect(find.byKey(const Key('menu-akun')), findsOneWidget);
    expect(find.byKey(const Key('menu-bayar')), findsNothing);
    await h.bongkar(t);
  });

  testWidgets('Masuk cepat: tombol peran hanya ada di server demo, dan formulir akun tetap ada', (t) async {
    await h.pasang(t);
    await h.tunggu(t, kali: 5);
    expect(find.byKey(const Key('demo-gudang')), findsNothing);
    expect(find.byKey(const Key('isian-kode')), findsOneWidget);
    await h.bongkar(t);
  });

  testWidgets('Masuk cepat: satu ketukan langsung masuk sesuai peran', (t) async {
    final s = ServerUji(h.jam, masukCepat: true);
    await t.runAsync(s.siapkan);
    h.server = s;
    await h.pasang(t);
    await h.tunggu(t, kali: 5);
    expect(find.byKey(const Key('isian-kode')), findsOneWidget);
    await h.ketuk(t, const Key('demo-gudang'), kali: 30);
    expect(find.byKey(const Key('menu-terima')), findsOneWidget);
    expect(find.text('Nama GDG01'), findsOneWidget);
    await h.bongkar(t);
  });

  testWidgets('F7 + R5: pembelian tanpa foto sampel ditolak; panduan grading bisa dibuka; harga dari tabel', (t) async {
    await buatPetaniDiServer(t);
    await h.pasang(t);
    await h.masuk(t, 'AGN01');
    await h.ketuk(t, const Key('menu-catat'));
    await h.ketuk(t, const Key('pilih-petani'));
    await t.tap(find.text('Pak Yance'));
    await h.tunggu(t, kali: 5);
    await h.ketuk(t, const Key('komoditas-cengkeh'), kali: 3);
    await h.ketuk(t, const Key('tombol-panduan'), kali: 3);
    expect(find.textContaining('Panduan grading'), findsOneWidget);
    expect(find.textContaining('CONTOH kriteria A'), findsOneWidget);
    await t.tapAt(const Offset(200, 40)); // tutup lembar panduan
    await h.tunggu(t, kali: 3);
    await h.ketuk(t, const Key('grade-B'), kali: 3);
    expect(find.textContaining('Rp90.000'), findsWidgets);
    await t.enterText(find.byKey(const Key('isian-berat')), '10');
    await h.lihat(t, find.byKey(const Key('tombol-simpan-pembelian')));
    await h.ketuk(t, const Key('tombol-simpan-pembelian'));
    expect(find.textContaining('Ambil foto sampel'), findsWidgets);
    expect(await t.runAsync(() => h.db.select(h.db.tabelPembelian).get()), isEmpty);

    await h.lihat(t, find.byKey(const Key('tombol-foto-sampel')));
    await h.ketuk(t, const Key('tombol-foto-sampel'), kali: 3);
    expect(h.kamera.dipanggil, 1);
    await h.lihat(t, find.byKey(const Key('tombol-simpan-pembelian')));
    await h.ketuk(t, const Key('tombol-simpan-pembelian'), kali: 15);
    expect(find.byKey(const Key('nota-grade')), findsOneWidget);
    expect(find.textContaining('900.000'), findsWidgets);
    final beli = (await t.runAsync(() => h.db.select(h.db.tabelPembelian).get()))!.single;
    expect(beli.grade, 'B');
    expect(beli.fotoSampelId, isNotNull);
    await h.bongkar(t);
  });

  Future<void> buatLahan(WidgetTester t, String id, String nama, String komoditas) => t.runAsync(() => h.server.simpan.transaksi((s) => s.simpan(Rekaman(
        entitas: Entitas.lahan,
        id: id,
        data: {'petani_id': 'p-1', 'nama': nama, 'desa': 'Hila', 'luas_ha': 1.5, 'komoditas': komoditas, 'aktif': true},
        kecamatan: 'K1',
        diubahPada: h.jam.sekarang,
        diubahOleh: 'u-AGN01',
        peran: Peran.agen,
      ))));

  Future<void> isiCengkeh(WidgetTester t) async {
    await h.pasang(t);
    await h.masuk(t, 'AGN01');
    await h.ketuk(t, const Key('menu-catat'));
    await h.ketuk(t, const Key('pilih-petani'));
    await t.tap(find.text('Pak Yance'));
    await h.tunggu(t, kali: 5);
    await h.ketuk(t, const Key('komoditas-cengkeh'), kali: 5);
    await h.ketuk(t, const Key('grade-B'), kali: 3);
    await h.lihat(t, find.byKey(const Key('tombol-foto-sampel')));
    await h.ketuk(t, const Key('tombol-foto-sampel'), kali: 3);
    await h.lihat(t, find.byKey(const Key('isian-berat')));
    await t.enterText(find.byKey(const Key('isian-berat')), '10');
    await h.lihat(t, find.byKey(const Key('tombol-simpan-pembelian')));
    await h.ketuk(t, const Key('tombol-simpan-pembelian'), kali: 15);
  }

  testWidgets('F11: satu lahan yang cocok dengan komoditas terpilih sendiri', (t) async {
    await buatPetaniDiServer(t);
    await buatLahan(t, 'l-1', 'Kebun Atas', 'cengkeh');
    await buatLahan(t, 'l-2', 'Kebun Pantai', 'pala');
    await isiCengkeh(t);
    expect(find.byKey(const Key('nota-grade')), findsOneWidget);
    final beli = (await t.runAsync(() => h.db.select(h.db.tabelPembelian).get()))!.single;
    expect(beli.lahanId, 'l-1');
    await h.bongkar(t);
  });

  testWidgets('F11: beberapa lahan yang cocok wajib dipilih salah satu', (t) async {
    await buatPetaniDiServer(t);
    await buatLahan(t, 'l-1', 'Kebun Atas', 'cengkeh');
    await buatLahan(t, 'l-2', 'Kebun Bawah', 'cengkeh');
    await isiCengkeh(t);
    expect(find.textContaining('Pilih lahan asal barang'), findsWidgets);
    expect(await t.runAsync(() => h.db.select(h.db.tabelPembelian).get()), isEmpty);
    await h.tunggu(t, kali: 60); // pesan di bawah layar hilang dulu
    await t.drag(find.byType(ListView).last, const Offset(0, 2000));
    await h.tunggu(t, kali: 3);
    await h.ketuk(t, const Key('lahan-l-2'), kali: 3);
    await h.lihat(t, find.byKey(const Key('tombol-simpan-pembelian')));
    await h.ketuk(t, const Key('tombol-simpan-pembelian'), kali: 15);
    final beli = (await t.runAsync(() => h.db.select(h.db.tabelPembelian).get()))!.single;
    expect(beli.lahanId, 'l-2');
    await h.bongkar(t);
  });

  testWidgets('F5: keuangan menyetujui pembayaran yang sudah diterima gudang', (t) async {
    // Data dari lapangan: pembelian bergrade yang sudah diterima gudang.
    await buatPetaniDiServer(t);
    // Server dipanggil di luar fake-async (kunci transaksinya memakai
    // Future nyata).
    await t.runAsync(() => h.server.simpan.simpanFoto('foto-12345678', fotoUji));
    await t.runAsync(() => h.server.simpan.transaksi((s) async {
      Rekaman r(String e, Map<String, Object?> d, Peran p) =>
          Rekaman(entitas: e, id: e == Entitas.foto ? 'foto-12345678' : 'b-1', data: d, kecamatan: 'K1', diubahPada: h.jam.sekarang, diubahOleh: 'x', peran: p);
      await s.simpan(r(Entitas.pembelian, {
        'no_nota': 'AGN01-270301-001',
        'petani_id': 'p-1',
        'petani_nama': 'Pak Yance',
        'komoditas': 'cengkeh',
        'grade': 'A',
        'harga_id': 'harga-cengkeh-A',
        'harga_per_kg': 100000,
        'berat_kotor_kg': 10,
        'potongan_kg': 0,
        'berat_bersih_kg': 10,
        'total_rp': 1000000,
        'foto_sampel_id': 'foto-12345678',
        'dicatat_oleh_kode': 'AGN01',
        'gudang_id': 'gd-1',
        'desa': 'Hila',
        'petani_kode': 'P-AGN01-0001',
        'durasi_catat_detik': 80,
      }, Peran.agen));
      await s.simpan(r(Entitas.penerimaan, {'pembelian_id': 'b-1', 'gudang_id': 'gd-1', 'komoditas': 'cengkeh', 'berat_terima_kg': 10, 'selisih_persen': 0}, Peran.gudang));
    }));
    await h.pasang(t);
    await h.masuk(t, 'KEU01');
    await h.ketuk(t, const Key('menu-bayar'));
    expect(find.text('Pak Yance · cengkeh A'), findsOneWidget);
    expect(find.textContaining('1 transaksi'), findsOneWidget);
    await t.tap(find.byType(Checkbox).first);
    await t.pump();
    await h.ketuk(t, const Key('tombol-setujui'), kali: 30);
    expect(find.textContaining('1 pembayaran disetujui'), findsOneWidget);
    final ev = await t.runAsync(() => h.server.simpan.semua(Entitas.statusBayar));
    expect(ev!.single.data['status'], 'disetujui');
    await h.ketuk(t, const Key('tab-disetujui'));
    expect(find.text('Pak Yance · cengkeh A'), findsOneWidget);
    await h.bongkar(t);
  });

  testWidgets('F13: pengurus mengumumkan harga baru dari layar Tabel Harga', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'PGR01');
    await h.ketuk(t, const Key('menu-harga'));
    expect(find.textContaining('Rp100.000'), findsWidgets);
    await h.ketuk(t, const Key('tombol-harga-baru'));
    await h.ketuk(t, const Key('harga-kom-pala'), kali: 2);
    await h.ketuk(t, const Key('harga-grade-B'), kali: 2);
    await t.enterText(find.byKey(const Key('isian-harga-baru')), '85000');
    await h.ketuk(t, const Key('tombol-simpan-harga'), kali: 30);
    final harga = await t.runAsync(() => h.server.simpan.semua(Entitas.harga));
    expect(harga!.where((x) => x.data['harga_per_kg'] == 85000), hasLength(1), reason: 'harga baru sampai di server');
    expect(find.textContaining('Rp85.000'), findsWidgets);
    await h.bongkar(t);
  });

  testWidgets('F9: pengurus membuat akun agen baru', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'PGR01');
    await h.ketuk(t, const Key('menu-akun'), kali: 15);
    expect(find.byKey(const Key('akun-AGN01')), findsOneWidget);
    await h.ketuk(t, const Key('tombol-akun-baru'));
    await t.enterText(find.byKey(const Key('isian-kode-akun')), 'AGN09');
    await t.enterText(find.byKey(const Key('isian-nama-akun')), 'Agen Baru Hila');
    await h.ketuk(t, const Key('pilih-kecamatan'), kali: 2);
    await t.tap(find.text('K1').last);
    await h.tunggu(t, kali: 2);
    await t.enterText(find.byKey(const Key('isian-pin-akun')), '246810');
    await h.ketuk(t, const Key('tombol-simpan-akun'), kali: 20);
    expect(find.byKey(const Key('akun-AGN09')), findsOneWidget);
    await h.bongkar(t);
  });

  testWidgets('Sesi berakhir: token ditolak server, kartu status mengajak masuk lagi', (t) async {
    await h.pasang(t);
    await h.masuk(t, 'AGN01');
    // Token lama tidak berlaku lagi (mis. rahasia server diganti).
    await t.runAsync(() => h.rahasia.tulis(RepositoriAutentikasiImpl.kunciToken, 'token-kedaluwarsa'));
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).first));
    unawaited(c.read(pengendaliSinkronProvider.notifier).sinkronkan());
    await h.tunggu(t);
    expect(find.byKey(const Key('kartu-sesi-berakhir')), findsOneWidget);
    expect(find.text('Sesi berakhir'), findsOneWidget);
    expect(find.textContaining('Token'), findsNothing);
    await h.ketuk(t, const Key('kartu-sesi-berakhir'));
    expect(find.byKey(const Key('isian-kode')), findsOneWidget);
    await h.bongkar(t);
  });
}
