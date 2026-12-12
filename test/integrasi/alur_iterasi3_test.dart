// Test integrasi iterasi 3: aplikasi melawan server pusat asli.
// Memverifikasi F8, F11, F12, F14, N4, N9, N10 dan AC iterasi 3:
// batch bisa ditelusuri, dasbor sama dengan rekonsiliasi manual, uji akses.
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/fitur/dasbor/layanan_dasbor.dart';
import 'package:nusarempah_digital/fitur/ketertelusuran/domain/ketertelusuran.dart';
import 'package:nusarempah_digital/fitur/petani/domain/petani.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../pendukung.dart';

void main() {
  late JamUji jam;
  late ServerUji server;
  final perangkat = <PerangkatUji>[];

  Future<PerangkatUji> hp(String kode) async {
    final d = await PerangkatUji.masuk(server, kode);
    perangkat.add(d);
    final h = await d.mesin.jalankan();
    expect(h.berhasil, isTrue, reason: h.galat?.pesan);
    return d;
  }

  Future<void> sinkron(PerangkatUji d) async {
    final h = await d.mesin.jalankan();
    expect(h.berhasil, isTrue, reason: h.galat?.pesan);
    expect(h.ditolak, 0, reason: 'tidak ada kiriman yang ditolak server');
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

  /// Agen mencatat 3 pembelian (2 grade A dengan lahan, 1 grade B tanpa
  /// lahan), gudang menerimanya. Mengembalikan id pembelian.
  Future<({PerangkatUji agen, PerangkatUji gudang, List<String> a, String b})> barangDiGudang() async {
    final a = await hp('AGN01');
    final p = await a.petani.simpan(const DraftPetani(nama: 'Ibu Halijah', desa: 'Hila', telepon: '081234567890', persetujuanData: true));
    final l = await a.petani.simpanLahan(DraftLahan(petaniId: p.id, nama: 'Kebun Wairua', desa: 'Hila', luasHa: 1.5, komoditas: 'cengkeh'));
    final a1 = await a.pembelian.catat(await a.draf(p.id, berat: 24, lahanId: l.id));
    final a2 = await a.pembelian.catat(await a.draf(p.id, berat: 20, lahanId: l.id));
    final b1 = await a.pembelian.catat(await a.draf(p.id, berat: 10, grade: 'B'));
    await sinkron(a);
    final g = await hp('GDG01');
    await g.stok.terima(a1.id, 24);
    await g.stok.terima(a2.id, 19.5);
    await g.stok.terima(b1.id, 10);
    await sinkron(g);
    return (agen: a, gudang: g, a: [a1.id, a2.id], b: b1.id);
  }

  test('F11: batch dibentuk offline per komoditas+grade, tersinkron, QR menelusuri sampai petani dan lahan', () async {
    final s = await barangDiGudang();
    final g = s.gudang;

    final siap = await g.telusur.tontonSiapBatch().first;
    expect(siap.map((k) => '${k.komoditas}-${k.grade}'), unorderedEquals(['cengkeh-A', 'cengkeh-B']));

    // Gudang tanpa sinyal tetap bisa membentuk batch (N1).
    server.putus = true;
    final ba = await g.telusur.bentukBatch('cengkeh', 'A', s.a);
    final bb = await g.telusur.bentukBatch('cengkeh', 'B', [s.b]);
    expect(ba.beratKg, 43.5, reason: 'berat batch = jumlah berat terima gudang');
    expect(QrBatch.kodeDari(ba.isiQr), ba.kode);
    expect(await g.telusur.tontonSiapBatch().first, isEmpty, reason: 'pembelian yang sudah dibatch tidak muncul lagi');
    await expectLater(g.telusur.bentukBatch('cengkeh', 'B', [s.b]), throwsA(isA<GalatPengguna>()), reason: 'satu pembelian hanya di satu batch');
    server.putus = false;
    await sinkron(g);

    final j = (await g.telusur.telusuri(ba.isiQr))!;
    expect(j.lengkap, isTrue, reason: j.masalah.join('; '));
    expect(j.transaksi, hasLength(2));
    expect(j.transaksi.first.petaniNama, 'Ibu Halijah');
    expect(j.transaksi.first.lahanNama, 'Kebun Wairua');
    // Kode yang diketik tangan (huruf kecil) juga diterima.
    expect((await g.telusur.telusuri(ba.kode.toLowerCase()))!.batch.id, ba.id);

    // Transaksi tanpa lahan terdeteksi sebagai jejak tidak lengkap.
    final jb = (await g.telusur.telusuriId(bb.id))!;
    expect(jb.lengkap, isFalse);
    expect(jb.masalah.single, contains('Lahan asal'));

    // Pengurus kecamatan lain pun bisa menelusuri dari ponselnya sendiri.
    final pg = await hp('PGR01');
    final jp = (await pg.telusur.telusuri(ba.isiQr))!;
    expect(jp.lengkap, isTrue);
    await expectLater(pg.telusur.telusuri('https://contoh.com'), throwsA(isA<GalatValidasi>()));
  });

  test('F12 + F8: pengiriman mengurangi stok, hasil pembeli dengan alasan, persen tolak', () async {
    final s = await barangDiGudang();
    final g = s.gudang;
    final ba = await g.telusur.bentukBatch('cengkeh', 'A', s.a);
    final bb = await g.telusur.bentukBatch('cengkeh', 'B', [s.b]);
    final k = await g.telusur.kirim(pembeli: 'PT Rempah Uji', tujuan: 'Surabaya', batchIds: [ba.id, bb.id]);
    expect(k.beratKg, 53.5);
    expect(k.noSuratJalan, startsWith('SJ-'));
    await expectLater(g.telusur.kirim(pembeli: 'PT Lain', batchIds: [ba.id]), throwsA(isA<GalatPengguna>()), reason: 'batch tidak dikirim dua kali');
    await sinkron(g);
    expect(await g.telusur.tontonBatch(sudahDikirim: false).first, isEmpty);

    // Alasan wajib bila ada yang ditolak.
    await expectLater(
      g.telusur.catatHasilPembeli(k.id, jam(), [
        ItemHasil(batchId: ba.id, diterimaKg: 41.5, ditolakKg: 2, turunKelasKg: 0),
        ItemHasil(batchId: bb.id, diterimaKg: 10, ditolakKg: 0, turunKelasKg: 0),
      ]),
      throwsA(isA<GalatValidasi>()),
    );
    jam.maju(const Duration(days: 3));
    await g.telusur.catatHasilPembeli(k.id, jam(), [
      ItemHasil(batchId: ba.id, diterimaKg: 41.5, ditolakKg: 2, turunKelasKg: 0, alasan: const [AlasanTolak.kadarAir]),
      ItemHasil(batchId: bb.id, diterimaKg: 9, ditolakKg: 0, turunKelasKg: 1, alasan: const [AlasanTolak.lainnya], keterangan: 'Warna kusam'),
    ]);
    await sinkron(g);
    final k2 = (await g.telusur.pengiriman(k.id))!;
    expect(k2.persenTolak, closeTo(3 * 100 / 53.5, 0.01));

    // Pengurus melihat pengiriman dan hasilnya setelah sinkron.
    final pg = await hp('PGR01');
    final dariPengurus = (await pg.telusur.tontonPengiriman().first).single;
    expect(dariPengurus.hasil, isNotNull);
    expect(dariPengurus.batch, hasLength(2));
  });

  test('F14: dasbor sama dengan rekonsiliasi manual (penolakan, ketertelusuran, cakupan)', () async {
    final s = await barangDiGudang();
    final g = s.gudang;
    final ba = await g.telusur.bentukBatch('cengkeh', 'A', s.a);
    final bb = await g.telusur.bentukBatch('cengkeh', 'B', [s.b]);
    final k = await g.telusur.kirim(pembeli: 'PT Rempah Uji', batchIds: [ba.id, bb.id]);
    await g.telusur.catatHasilPembeli(k.id, jam(), [
      ItemHasil(batchId: ba.id, diterimaKg: 39.5, ditolakKg: 4, turunKelasKg: 0, alasan: const [AlasanTolak.bendaAsing]),
      ItemHasil(batchId: bb.id, diterimaKg: 10, ditolakKg: 0, turunKelasKg: 0),
    ]);
    await sinkron(g);

    final pg = await hp('PGR01');
    await pg.telusur.catatUjiTelusur(ba.id, terlacak: true);
    await pg.telusur.catatUjiTelusur(bb.id, terlacak: false, catatan: 'Lahan asal tidak tercatat');
    await sinkron(pg);
    final dasbor = LayananDasbor(pg.api);
    final bulan = (await dasbor.ambil()).bulan;
    await dasbor.isi(bulan, JenisInput.totalTransaksiPilot, 4);

    final d = await dasbor.ambil(bulan);
    // Rekonsiliasi manual: 4 kg ditolak dari 53,5 kg dikirim.
    expect(d.ambil(IndikatorMov.penolakanMutu).nilai, closeTo(4 * 100 / 53.5, 0.1));
    expect(d.ambil(IndikatorMov.penolakanMutu).status, 'target_6_bulan');
    // 1 dari 2 batch diuji terlacak.
    expect(d.ambil(IndikatorMov.ketertelusuran).nilai, 50);
    expect(d.ambil(IndikatorMov.ketertelusuran).status, 'belum_tercapai');
    // 3 transaksi di sistem dari 4 transaksi pilot menurut nota.
    expect(d.ambil(IndikatorMov.cakupanTransaksi).nilai, 75);
    expect(d.ambil(IndikatorMov.cakupanTransaksi).status, 'target_3_bulan');
    expect(d.isian[JenisInput.totalTransaksiPilot.kode], 4);
    final pareto = (d.ambil(IndikatorMov.penolakanMutu).rincian['pareto']! as List).cast<Map<String, Object?>>();
    expect(pareto.single['alasan'], AlasanTolak.bendaAsing.kode);
  });

  test('N4 + N9 + N10: dasbor, isian, dan ekspor dibatasi per peran; data pribadi tidak ikut diekspor', () async {
    await barangDiGudang();
    final agen = LayananDasbor((await hp('AGN02')).api);
    final gudang = LayananDasbor((await hp('GDG01')).api);
    final keu = LayananDasbor((await hp('KEU01')).api);
    final pgr = LayananDasbor((await hp('PGR01')).api);

    await expectLater(agen.ambil(), throwsA(isA<GalatHakAkses>()));
    await expectLater(gudang.ambil(), throwsA(isA<GalatHakAkses>()));
    final bulan = (await keu.ambil()).bulan;
    await expectLater(keu.isi(bulan, JenisInput.surveiTransparansi, 80), throwsA(isA<GalatHakAkses>()), reason: 'survei diisi pengurus');
    await expectLater(pgr.isi(bulan, JenisInput.biayaCloud, 1000000), throwsA(isA<GalatHakAkses>()), reason: 'biaya diisi keuangan');
    await keu.isi(bulan, JenisInput.biayaCloud, 6000000);
    final cloud = (await pgr.ambil(bulan)).ambil(IndikatorMov.biayaPerTransaksi).rincian;
    expect(cloud['biaya_cloud_melebihi_batas'], isTrue, reason: 'N11: peringatan biaya cloud');

    await expectLater(agen.ekspor(JenisEkspor.petani), throwsA(isA<GalatHakAkses>()));
    await expectLater(keu.ekspor(JenisEkspor.audit), throwsA(isA<GalatHakAkses>()), reason: 'laporan audit hanya pengurus');
    final petani = await gudang.ekspor(JenisEkspor.petani);
    final kepala = petani.split('\n').first.toLowerCase();
    expect(kepala, isNot(contains('nik')));
    expect(kepala, isNot(contains('telepon')));
    expect(petani, contains('Ibu Halijah'));
    expect(petani, isNot(contains('081234567890')));
    final audit = await pgr.ekspor(JenisEkspor.audit);
    expect(audit, isNot(contains('081234567890')), reason: 'audit menyamarkan data pribadi');
    expect(await gudang.ekspor(JenisEkspor.batch), startsWith('kode'));
  });
}
