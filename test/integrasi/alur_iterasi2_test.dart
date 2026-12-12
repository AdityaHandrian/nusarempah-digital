// Test integrasi iterasi 2: aplikasi melawan server pusat asli.
// Memverifikasi F5, F6, F7, F9 (lewat server), F10, F13, dan AC iterasi 2.
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/fitur/akun/layanan_akun.dart';
import 'package:nusarempah_digital/fitur/laporan/layanan_laporan.dart';
import 'package:nusarempah_digital/fitur/pembayaran/layanan_pembayaran.dart';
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

  Future<Petani> petani(PerangkatUji a, {bool rekening = true}) => a.petani.simpan(DraftPetani(
        nama: 'Ibu Halijah',
        desa: 'Hila',
        telepon: '081234567890',
        bank: rekening ? 'BRI' : null,
        noRekening: rekening ? '1234 5678 90' : null,
        persetujuanData: true,
      ));

  test('F7 + F13 + F10: pembelian bergrade dengan harga tabel dan foto sampel; server membuat slip', () async {
    final a = await hp('AGN01');
    expect((await a.mutu.gradeKomoditas('cengkeh')).map((g) => g.grade), ['A', 'B']);
    final p = await petani(a);
    final b = await a.pembelian.catat(await a.draf(p.id, grade: 'B', berat: 10));
    expect(b.hargaPerKg, 90000);
    expect(b.totalRp, 900000);
    expect(b.statusSlip, isNull, reason: 'slip baru dibuat server setelah sinkron');

    await sinkron(a);
    final diServer = (await server.simpan.semua(Entitas.pembelian)).single;
    expect(diServer.data['grade'], 'B');
    expect(diServer.data['harga_id'], 'harga-cengkeh-B');
    expect(await server.simpan.ambilFoto(diServer.data['foto_sampel_id']! as String), fotoUji, reason: 'foto sampel terunggah');

    final nota = (await a.pembelian.ambil(b.id))!;
    expect(nota.statusSlip, 'terkirim');
    final slip = (await a.db.select(a.db.tabelSlip).get()).single;
    expect(slip.isi, allOf(contains('mutu B'), contains('Rp90.000/kg'), contains('Rp900.000')));
    expect(slip.tujuan, isNot(contains('4567')), reason: 'nomor HP disamarkan (N9)');
  });

  test('F13: harga baru dari pengurus sampai ke agen; harga lama tidak bisa dipakai lagi', () async {
    final a = await hp('AGN01');
    final pgr = await hp('PGR01');
    final p = await petani(a);
    final lama = await a.draf(p.id);
    jam.maju(const Duration(hours: 1));
    await pgr.mutu.tetapkanHarga(komoditas: 'cengkeh', grade: 'A', hargaPerKg: 105000, berlakuMulai: jam.sekarang, catatan: 'Naik');
    await sinkron(pgr);
    await sinkron(a);
    jam.maju(const Duration(minutes: 1));
    expect((await a.mutu.hargaBerlaku('cengkeh', 'A'))!.hargaPerKg, 105000);
    await expectLater(a.pembelian.catat(lama), throwsA(isA<GalatValidasi>()), reason: 'draf memakai harga yang sudah diganti');
    final b = await a.pembelian.catat(await a.draf(p.id));
    expect(b.hargaPerKg, 105000);
    await sinkron(a);
  });

  test('F13 + N4: agen tidak bisa mengubah tabel harga', () async {
    final a = await hp('AGN01');
    await expectLater(
        a.mutu.tetapkanHarga(komoditas: 'cengkeh', grade: 'A', hargaPerKg: 1, berlakuMulai: jam.sekarang), throwsA(isA<GalatHakAkses>()));
  });

  test('F7: gudang cek ulang grade, uji silang dengan pembeli, laporan kesesuaian', () async {
    final a = await hp('AGN01');
    final g = await hp('GDG01');
    final p = await petani(a);
    final ids = <String>[];
    for (var i = 0; i < 10; i++) {
      ids.add((await a.pembelian.catat(await a.draf(p.id, berat: 10.0 + i))).id);
    }
    await sinkron(a);
    await sinkron(g);
    for (final (i, id) in ids.indexed) {
      await g.stok.terima(id, 10.0 + i, gradeGudang: i == 0 ? 'B' : 'A');
      await g.mutu.catatUjiSilang(pembelianId: id, gradePetugas: i == 0 ? 'B' : 'A', gradePembeli: i == 1 ? 'B' : (i == 0 ? 'B' : 'A'), pembeli: 'PT Uji');
    }
    await sinkron(g);
    expect((await g.mutu.tontonUjiSilang().first), hasLength(10));

    // Foto sampel dari agen bisa dibuka di ponsel gudang.
    final b = (await g.pembelian.ambil(ids.first))!;
    expect(b.gradeBerbeda, isTrue);
    final f = await g.foto.berkas(b.fotoSampelId!);
    expect(await f!.readAsBytes(), fotoUji);

    final lap = await LayananLaporan(g.api).iterasi2();
    expect((lap['kesesuaian_grading']! as Map)['persen'], 90.0);
    expect((lap['kesesuaian_grading']! as Map)['terpenuhi'], isTrue);
    expect((lap['grade_agen_vs_gudang']! as Map)['berbeda'], 1);
  });

  test('F5 + F6: setujui → berkas bank → impor mutasi → dibayar; agen melihat status dan slip pembayaran', () async {
    final a = await hp('AGN01');
    final g = await hp('GDG01');
    final keu = await hp('KEU01');
    final p = await petani(a);
    final tanpa = await petani(a, rekening: false);
    final b1 = await a.pembelian.catat(await a.draf(p.id, berat: 20));
    final b2 = await a.pembelian.catat(await a.draf(tanpa.id, berat: 15));
    await sinkron(a);
    await sinkron(g);
    await g.stok.terima(b1.id, 20);
    await g.stok.terima(b2.id, 15);
    await sinkron(g);

    // Rekening tersimpan terenkripsi di ponsel (N9), terbaca utuh di server.
    final baris = await (a.db.select(a.db.tabelPetani)..where((t) => t.id.equals(p.id))).getSingle();
    expect(baris.rekeningSandi, isNot(contains('1234567890')));
    expect((await server.simpan.semua(Entitas.petani)).firstWhere((r) => r.id == p.id).data['no_rekening'], '1234567890');

    await sinkron(keu);
    expect((await keu.pembelian.tonton(statusBayar: StatusBayar.menunggu).first).map((b) => b.id), unorderedEquals([b1.id, b2.id]));

    final bayar = LayananPembayaran(keu.api);
    expect((await bayar.setujui([b1.id, b2.id])).disetujui, 2);
    final e = await bayar.ekspor();
    expect(e.jumlah, 1);
    expect(e.tanpaRekening, [b2.noNota]);
    expect(e.csv, contains('NR-${b1.noNota}'));

    jam.maju(const Duration(days: 3));
    final h = await bayar.imporMutasi('tanggal,keterangan,jumlah\n${jam.sekarang.toIso8601String()},TRF NR-${b1.noNota},${b1.totalRp}\n');
    expect(h.dibayar, 1);
    await sinkron(keu);
    expect((await keu.pembelian.tonton(statusBayar: StatusBayar.dibayar).first).single.id, b1.id);
    expect((await keu.pembelian.tonton(statusBayar: StatusBayar.disetujui).first).single.id, b2.id, reason: 'tanpa rekening tertahan');

    await sinkron(a);
    final nota = (await a.pembelian.ambil(b1.id))!;
    expect(nota.statusBayar, StatusBayar.dibayar);
    expect(nota.tanggalDibayar, isNotNull);
    expect((await a.db.select(a.db.tabelSlip).get()).map((s) => s.jenis), contains('pembayaran'));

    final lap = await LayananLaporan(keu.api).iterasi2();
    final w = lap['waktu_bayar_hari']! as Map;
    expect(w['dibayar'], 1);
    expect(w['rata_rata'] as num, closeTo(3, 0.2));
  });

  test('N4: hanya keuangan yang memproses pembayaran', () async {
    final a = await hp('AGN01');
    await expectLater(LayananPembayaran(a.api).ekspor(), throwsA(isA<GalatHakAkses>()));
  });

  test('F9: pengurus membuat akun agen baru yang langsung bisa masuk; nonaktif tidak bisa', () async {
    final pgr = await hp('PGR01');
    final akun = LayananAkun(pgr.api);
    await expectLater(akun.buat(kode: 'AGN07', nama: 'Agen Baru', peran: Peran.agen, kecamatan: 'K1', pin: '12'), throwsA(isA<GalatValidasi>()));
    await akun.buat(kode: 'agn07', nama: 'Agen Baru', peran: Peran.agen, kecamatan: 'K1', pin: pinUji);
    expect((await akun.daftar()).map((x) => x.kode), contains('AGN07'));
    final baru = await hp('AGN07');
    expect(baru.pengguna.peran, Peran.agen);
    await akun.ubahAktif('AGN07', false);
    await expectLater(PerangkatUji.masuk(server, 'AGN07'), throwsA(isA<GalatPengguna>()));
    await expectLater(LayananAkun(baru.api).daftar(), throwsA(isA<GalatPengguna>()));
  });

  test('foto: diunggah sebelum data, dan pengunggahan ulang tidak menggandakan', () async {
    final a = await hp('AGN01');
    final p = await petani(a);
    await a.pembelian.catat(await a.draf(p.id));
    server.putus = true;
    expect((await a.mesin.jalankan()).berhasil, isFalse);
    server.putus = false;
    await sinkron(a);
    expect(await a.db.select(a.db.tabelFoto).get(), everyElement(predicate((f) => (f as dynamic).terunggah == true)));
    expect(await a.foto.unggahTertunda(), 0);
  });
}
