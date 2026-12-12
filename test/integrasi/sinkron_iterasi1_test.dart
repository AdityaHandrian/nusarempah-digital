// Test integrasi iterasi 1: aplikasi (DB lokal, repositori, mesin sinkron)
// melawan server pusat asli. Memverifikasi ADR 2, N1, N2, N3, N4, dan R1.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/data/sinkron/mesin_sinkron.dart';
import 'package:nusarempah_digital/fitur/pembelian/domain/pembelian.dart';
import 'package:nusarempah_digital/fitur/petani/domain/petani.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../pendukung.dart';

DraftPetani draftPetani(String nama, {String desa = 'Hila', String? nik}) => DraftPetani(nama: nama, desa: desa, nik: nik, persetujuanData: true);

void main() {
  late JamUji jam;
  late ServerUji server;
  final perangkat = <PerangkatUji>[];

  Future<PerangkatUji> hp(String kode, {int ukuranPaket = 50}) async {
    final d = await PerangkatUji.masuk(server, kode, ukuranPaket: ukuranPaket);
    perangkat.add(d);
    final h = await d.mesin.jalankan(); // tarik data acuan
    expect(h.berhasil, isTrue, reason: h.galat?.pesan);
    return d;
  }

  setUp(() async {
    jam = JamUji();
    server = ServerUji(jam);
    await server.siapkan();
  });

  tearDown(() async {
    for (final d in perangkat) {
      await d.tutup();
    }
    perangkat.clear();
  });

  test('data acuan (gudang, komoditas) tertarik saat sinkron pertama, hanya gudang kecamatan sendiri', () async {
    final a = await hp('AGN01');
    expect((await a.pembelian.daftarKomoditas()).map((k) => k.id), ['cengkeh', 'pala']);
    expect((await a.pembelian.gudangKecamatan())!.id, 'gd-1');
    expect(await a.db.select(a.db.tabelGudang).get(), hasLength(1), reason: 'agen K1 tidak menerima gudang K2');
  });

  test('N1 + AC iterasi 1: 7 hari offline tetap mencatat; semua terkirim tanpa ganda setelah sinyal kembali', () async {
    final a = await hp('AGN01');
    server.putus = true;
    final p = await a.petani.simpan(draftPetani('Ibu Halijah'));
    for (var hari = 0; hari < 7; hari++) {
      for (var i = 0; i < 3; i++) {
        await a.pembelian.catat(await a.draf(p.id, berat: 10.0 + hari + i));
      }
      final h = await a.mesin.jalankan();
      expect(h.berhasil, isFalse);
      expect(h.galat, isA<GalatJaringan>());
      jam.maju(const Duration(days: 1));
    }
    expect(await a.pembelian.tonton().first, hasLength(21), reason: 'pencatatan offline tidak terganggu');

    server.putus = false;
    final h = await a.mesin.jalankan();
    expect(h.berhasil, isTrue);
    expect(h.ditolak, 0);
    expect(await server.simpan.semua(Entitas.pembelian), hasLength(21));
    final status = await tontonStatusAntrean(a.db).first;
    expect(status.menunggu, 0);
    expect((await a.pembelian.tonton().first).every((b) => b.tersinkron), isTrue);
  });

  test('jawaban server hilang di tengah jalan: kirim ulang tidak menggandakan data', () async {
    final a = await hp('AGN01');
    final p = await a.petani.simpan(draftPetani('Pak Yusuf'));
    await a.pembelian.catat(await a.draf(p.id));
    server.hilangkanJawabanBerikut = true;
    expect((await a.mesin.jalankan()).berhasil, isFalse);
    expect(await server.simpan.semua(Entitas.pembelian), hasLength(1), reason: 'server sudah memproses');
    expect((await a.mesin.jalankan()).berhasil, isTrue);
    expect(await server.simpan.semua(Entitas.pembelian), hasLength(1));
    expect(await server.simpan.semua(Entitas.petani), hasLength(1));
  });

  test('paket kecil: antrean besar terkirim bertahap', () async {
    final a = await hp('AGN01', ukuranPaket: 5);
    final p = await a.petani.simpan(draftPetani('Pak Ali'));
    for (var i = 0; i < 12; i++) {
      await a.pembelian.catat(await a.draf(p.id, berat: 5.0 + i));
    }
    final h = await a.mesin.jalankan();
    expect(h.berhasil, isTrue);
    expect(await server.simpan.semua(Entitas.pembelian), hasLength(12));
  });

  test('F1–F4: agen membeli, gudang menerima dengan timbang ulang, stok dan opname terhitung', () async {
    final agen = await hp('AGN01');
    final gudang = await hp('GDG01');
    final p = await agen.petani.simpan(draftPetani('Ibu Maria'));
    final b1 = await agen.pembelian.catat(await agen.draf(p.id, berat: 100));
    final b2 = await agen.pembelian.catat(await agen.draf(p.id, berat: 50));
    await agen.mesin.jalankan();
    await gudang.mesin.jalankan();

    final menunggu = await gudang.stok.tontonMenungguPenerimaan().first;
    expect(menunggu.map((m) => m.id), containsAll([b1.id, b2.id]));
    var saldo = (await gudang.stok.tontonSaldo().first).firstWhere((s) => s.komoditasId == 'cengkeh');
    expect(saldo.stokKg, 0);
    expect(saldo.dalamPerjalananKg, 150);

    final t1 = await gudang.stok.terima(b1.id, 97); // susut 3% > 2%: perlu diperiksa (R6)
    expect(t1.selisihPersen, 3);
    expect(t1.perluDiperiksa, isTrue);
    final t2 = await gudang.stok.terima(b2.id, 49.5);
    expect(t2.perluDiperiksa, isFalse);

    saldo = (await gudang.stok.tontonSaldo().first).firstWhere((s) => s.komoditasId == 'cengkeh');
    expect(saldo.stokKg, 146.5);
    expect(saldo.dalamPerjalananKg, 0);

    await gudang.stok.catatKeluar('cengkeh', 6.5, 'Sampel uji mutu pembeli');
    expect(await gudang.stok.stokSistem('cengkeh'), 140);

    // F4: stock opname, fisik 133 kg dari sistem 140 kg = selisih 5%.
    final o = await gudang.stok.opname('cengkeh', 133, sesuaikan: true, catatan: 'Susut pengeringan');
    expect(o.selisihKg, 7);
    expect(o.selisihPersen, 5);
    expect(o.memenuhiTargetMov, isTrue);
    expect(await gudang.stok.stokSistem('cengkeh'), 133, reason: 'disesuaikan lewat mutasi penyesuaian');

    final h = await gudang.mesin.jalankan();
    expect(h.berhasil && h.ditolak == 0, isTrue);
    expect(await server.simpan.semua(Entitas.penerimaan), hasLength(2));
    expect(await server.simpan.semua(Entitas.mutasiStok), hasLength(2));
    expect(await server.simpan.semua(Entitas.opname), hasLength(1));

    // Agen melihat status pembelian berubah menjadi diterima gudang.
    await agen.mesin.jalankan();
    expect((await agen.pembelian.ambil(b1.id))!.status, StatusPembelian.diterimaGudang);
    expect((await agen.pembelian.ambil(b1.id))!.beratTerimaKg, 97);
  });

  test('R1: agen dan gudang mengubah petani yang sama saat offline, data gudang menang di semua perangkat', () async {
    final agen = await hp('AGN01');
    final gudang = await hp('GDG01');
    final p = await agen.petani.simpan(draftPetani('Abdul Rahman', desa: 'Hila'));
    await agen.mesin.jalankan();
    await gudang.mesin.jalankan();

    server.putus = true;
    jam.maju(const Duration(hours: 1));
    await gudang.petani.simpan(DraftPetani(id: p.id, nama: 'Abdul Rahman', desa: 'Kaitetu', persetujuanData: true));
    jam.maju(const Duration(hours: 1));
    await agen.petani.simpan(DraftPetani(id: p.id, nama: 'Abdul Rachman', desa: 'Hila', persetujuanData: true));
    server.putus = false;

    await gudang.mesin.jalankan();
    await agen.mesin.jalankan(); // kalah konflik walaupun lebih baru
    await gudang.mesin.jalankan();

    for (final d in [agen, gudang]) {
      final x = (await d.petani.ambil(p.id))!;
      expect(x.desa, 'Kaitetu');
      expect(x.nama, 'Abdul Rahman');
    }
    expect(await server.simpan.daftarKonflik(), hasLength(1), reason: 'versi agen tetap tercatat di server (N3)');
  });

  test('pembatalan agen bertabrakan dengan penerimaan gudang: server menolak, status agen kembali sesuai server', () async {
    final agen = await hp('AGN01');
    final gudang = await hp('GDG01');
    final p = await agen.petani.simpan(draftPetani('Ibu Sarah'));
    final b = await agen.pembelian.catat(await agen.draf(p.id));
    await agen.mesin.jalankan();
    await gudang.mesin.jalankan();

    server.putus = true;
    await agen.pembelian.batalkan(b.id, 'Salah pilih petani');
    expect((await agen.pembelian.ambil(b.id))!.status, StatusPembelian.dibatalkan);
    server.putus = false;
    await gudang.stok.terima(b.id, 25);
    await gudang.mesin.jalankan();

    final h = await agen.mesin.jalankan();
    expect(h.ditolak, 1);
    expect((await agen.pembelian.ambil(b.id))!.status, StatusPembelian.diterimaGudang);
    final st = await tontonStatusAntrean(agen.db).first;
    expect(st.ditolak, 1, reason: 'penolakan tampil di layar Sinkron');
  });

  test('N3: setiap perubahan punya jejak audit lokal dan audit terkirim ke server', () async {
    final a = await hp('AGN01');
    final p = await a.petani.simpan(draftPetani('Pak Rudi'));
    await a.petani.simpan(DraftPetani(id: p.id, nama: 'Pak Rudi', desa: 'Wakal', persetujuanData: true));
    final b = await a.pembelian.catat(await a.draf(p.id));
    await a.pembelian.batalkan(b.id, 'Timbangan belum ditera');
    final audit = await a.db.select(a.db.tabelAudit).get();
    expect(audit.map((x) => '${x.entitas}:${x.aksi}'), ['petani:buat', 'petani:ubah', 'foto:buat', 'pembelian:buat', 'pembatalan:batal']);
    final ubah = audit[1];
    expect(jsonDecode(ubah.sebelum!)['desa'], 'Hila');
    expect(jsonDecode(ubah.sesudah!)['desa'], 'Wakal');
    expect(ubah.oleh, 'u-AGN01');
    await a.mesin.jalankan();
    expect(await server.simpan.semua(Entitas.auditLog), hasLength(5));
    expect(await server.simpan.semua(Entitas.logSinkron), isNotEmpty);
  });

  test('N4: peran keuangan tidak bisa mencatat pembelian atau penerimaan; agen tidak bisa opname', () async {
    final keu = await hp('KEU01');
    final agen = await hp('AGN01');
    final p = await agen.petani.simpan(draftPetani('Pak Musa'));
    await expectLater(keu.pembelian.catat(await keu.draf(p.id)), throwsA(isA<GalatHakAkses>()));
    expect(() => keu.petani.simpan(draftPetani('X Y')), throwsA(isA<GalatHakAkses>()));
    expect(() => agen.stok.opname('cengkeh', 1, sesuaikan: false, catatan: ''), throwsA(isA<GalatHakAkses>()));
    expect(() => agen.stok.terima('x', 1), throwsA(isA<GalatHakAkses>()));
  });

  test('N9: NIK dan telepon tidak tersimpan dalam bentuk asli di basis data ponsel', () async {
    final a = await hp('AGN01');
    final p = await a.petani.simpan(const DraftPetani(nama: 'Ibu Nur', desa: 'Hila', nik: '8101234567890001', telepon: '081234567890', persetujuanData: true));
    final baris = await a.db.customSelect('SELECT * FROM petani').getSingle();
    final mentah = baris.data.values.join('|');
    expect(mentah.contains('8101234567890001'), isFalse);
    expect(mentah.contains('081234567890'), isFalse);
    expect((await a.petani.ambil(p.id))!.nik, '8101234567890001');
    // Perangkat lain menerima NIK lewat sinkron, lalu menyimpannya terenkripsi dengan kuncinya sendiri.
    await a.mesin.jalankan();
    final g = await hp('GDG01');
    expect((await g.petani.ambil(p.id))!.nik, '8101234567890001');
  });

  test('deteksi ganda: petani NIK sama dan pembelian serupa dalam 15 menit', () async {
    final a = await hp('AGN01');
    final p = await a.petani.simpan(draftPetani('Ibu Nur', nik: '8101234567890001'));
    final ganda = await a.petani.cariGanda(draftPetani('Nur Aini', desa: 'Lain', nik: '8101234567890001'));
    expect(ganda.single.alasan, 'NIK sama');
    expect((await a.petani.cariGanda(draftPetani('ibu nur'))).single.alasan, 'Nama dan desa sama');
    await a.pembelian.catat(await a.draf(p.id, berat: 30));
    expect(await a.pembelian.cekGanda(await a.draf(p.id, berat: 30)), isNotNull);
    jam.maju(const Duration(minutes: 20));
    expect(await a.pembelian.cekGanda(await a.draf(p.id, berat: 30)), isNull);
  });

  test('agen kecamatan lain tidak menerima data petani K1', () async {
    final a = await hp('AGN01');
    await a.petani.simpan(draftPetani('Petani K1'));
    await a.mesin.jalankan();
    final b = await hp('AGN21');
    expect(await b.petani.tonton().first, isEmpty);
  });

  test('laporan AC iterasi 1 dari data hasil sinkron', () async {
    final a = await hp('AGN01');
    final p = await a.petani.simpan(draftPetani('Pak Tono'));
    await a.pembelian.catat(await a.draf(p.id));
    await a.mesin.jalankan();
    server.putus = true;
    await a.pembelian.catat(await a.draf(p.id, berat: 40));
    jam.maju(const Duration(hours: 30));
    server.putus = false;
    await a.mesin.jalankan();
    final lap = await server.api.laporan.iterasi1();
    expect((lap['sinkron_24_jam']! as Map)['persen'], 50.0);
    expect((lap['durasi_catat_detik']! as Map)['persen_maks_3_menit'], 100.0);
  });
}
