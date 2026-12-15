import 'package:nusarempah_protokol/protokol.dart';
import 'package:nusarempah_server/server.dart';
import 'package:test/test.dart';

void main() {
  test('data demo: lengkap, realistis, dan tidak terisi dua kali', () async {
    final kini = DateTime.utc(2027, 3, 10, 6);
    final simpan = PenyimpananMemori(jam: () => kini);
    final r = await isiDataDemo(simpan, pin: '135790', sekarang: kini, iterasiPin: 1000);
    expect(r, isNotNull);
    expect(r!.petani, 120);
    expect(r.pembelian, greaterThan(300));
    expect(r.terlambat, greaterThan(0));
    expect(r.selisihTimbangBesar, greaterThan(0));
    expect(r.opname, greaterThan(0));

    // Indikator N2 dari laporan: sebagian besar, tetapi tidak semua, tersinkron ≤ 24 jam.
    final lap = await Laporan(simpan).iterasi1();
    final persen = (lap['sinkron_24_jam']! as Map)['persen']! as num;
    expect(persen, inInclusiveRange(90, 99.9));

    // Opname akhir bulan pertama ±5–7%, opname terakhir 3–5% (target MOV ≤ 5%).
    final terakhir = <String, Rekaman>{};
    for (final o in await simpan.semua(Entitas.opname)) {
      expect(o.data['selisih_persen'] as num, inInclusiveRange(2.9, 7.1));
      final k = '${o.kecamatan}|${o.data['komoditas']}';
      if (terakhir[k] == null || o.diubahPada.isAfter(terakhir[k]!.diubahPada)) terakhir[k] = o;
    }
    for (final o in terakhir.values) {
      expect(o.data['selisih_persen'] as num, inInclusiveRange(2.9, 5.1));
    }

    // Akun demo bisa masuk dengan PIN dari parameter, bukan dari kode.
    final agen = await simpan.penggunaDariKode('AGN01');
    expect(cocokSandi('135790', agen!.hashSandi), isTrue);

    expect(await isiDataDemo(simpan, pin: '135790', sekarang: kini, iterasiPin: 1000), isNull);
  });

  test('data demo iterasi 2: indikator AC dekat target, semua pembelian lolos aturan', () async {
    final kini = DateTime.utc(2027, 3, 10, 6);
    final simpan = PenyimpananMemori(jam: () => kini);
    final r = (await isiDataDemo(simpan, pin: '135790', sekarang: kini, iterasiPin: 1000))!;
    expect(r.slip, r.pembelian);
    expect(r.dibayar, greaterThan(200));
    expect(r.ujiSilang, greaterThan(30));

    final lap = await Laporan(simpan).iterasi2(totalPilot: 1000);
    expect((lap['kesesuaian_grading']! as Map)['persen'] as num, inInclusiveRange(85, 99));
    expect((lap['slip_terkirim']! as Map)['persen'] as num, inInclusiveRange(95, 99.9));
    final bayar = lap['waktu_bayar_hari']! as Map;
    expect(bayar['rata_rata'] as num, inInclusiveRange(5, 8));
    expect(bayar['maks'] as num, lessThan(11));
    expect((lap['grade_agen_vs_gudang']! as Map)['persen_berbeda'] as num, lessThan(10));

    // Data demo harus lolos aturan yang sama dengan data dari perangkat.
    final klaim = Klaim(penggunaId: 'u-AGN01', kode: 'AGN01', peran: Peran.agen, kecamatan: 'Pilot Maluku', kedaluwarsa: kini);
    final contoh = (await simpan.semua(Entitas.pembelian, kecamatan: 'Pilot Maluku')).take(20);
    await simpan.transaksi((s) async {
      for (final b in contoh) {
        await pemeriksaIterasi2[Entitas.pembelian]!(s, b, klaim);
      }
    });

    // Foto contoh tiap komoditas dan grade tersimpan dan berupa JPEG.
    for (final kom in ['cengkeh', 'pala', 'fuli']) {
      for (final g in ['A', 'B', 'C']) {
        final foto = await simpan.ambilFoto('foto-demo-$kom-$g');
        expect(foto!.sublist(0, 3), [0xFF, 0xD8, 0xFF], reason: '$kom $g');
      }
    }
  });

  test('data demo iterasi 3: batch, pengiriman, hasil pembeli, dan dasbor konsisten', () async {
    final kini = DateTime.utc(2027, 3, 10, 6);
    final simpan = PenyimpananMemori(jam: () => kini);
    final r = (await isiDataDemo(simpan, pin: '135790', sekarang: kini, iterasiPin: 1000))!;
    expect(r.batch, greaterThan(50));
    expect(r.pengiriman, greaterThan(10));
    expect(r.hasilPembeli, greaterThan(5));
    expect(r.ujiTelusur, greaterThan(30));

    // Setiap pembelian paling banyak di satu batch; berat batch = jumlah berat terima.
    final terima = {for (final t in await simpan.semua(Entitas.penerimaan)) t.id: t};
    final dipakai = <String>{};
    final batch = await simpan.semua(Entitas.batch);
    for (final b in batch) {
      final ids = (b.data['pembelian_ids']! as List).cast<String>();
      expect(ids.every(dipakai.add), isTrue, reason: 'pembelian ganda di ${b.data['kode']}');
      expect(QrBatch.kodeDari(b.data['kode']! as String), b.data['kode']);
      final total = ids.fold(0.0, (t, id) => t + (terima[id]!.data['berat_terima_kg']! as num));
      expect((b.data['berat_kg']! as num).toDouble(), closeTo(total, 0.02));
    }
    // Setiap batch paling banyak sekali dikirim; masih ada batch di gudang untuk demo.
    final terkirim = <String>{};
    for (final k in await simpan.semua(Entitas.pengiriman)) {
      expect((k.data['batch_ids']! as List).cast<String>().every(terkirim.add), isTrue);
    }
    expect(terkirim.length, lessThan(batch.length));

    // Hasil pembeli, stok keluar, dan uji telusur lolos aturan server.
    final klaim = Klaim(penggunaId: 'u-PGR01', kode: 'PGR01', peran: Peran.pengurus, kecamatan: 'Pilot Maluku', kedaluwarsa: kini);
    await simpan.transaksi((s) async {
      for (final e in [Entitas.hasilPembeli, Entitas.ujiTelusur, Entitas.mutasiStok]) {
        for (final x in await simpan.semua(e)) {
          await pemeriksaIterasi3[e]!(s, x, klaim);
        }
      }
    });

    // Stok sistem tidak pernah negatif setelah pengiriman.
    final stok = <String, double>{};
    for (final t in terima.values) {
      stok.update('${t.kecamatan}|${t.data['komoditas']}', (v) => v + (t.data['berat_terima_kg']! as num), ifAbsent: () => (t.data['berat_terima_kg']! as num).toDouble());
    }
    for (final m in await simpan.semua(Entitas.mutasiStok)) {
      stok.update('${m.kecamatan}|${m.data['komoditas']}', (v) => v + (m.data['berat_kg']! as num), ifAbsent: () => (m.data['berat_kg']! as num).toDouble());
    }
    expect(stok.values.every((v) => v > -0.1), isTrue, reason: '$stok');

    // Dasbor bulan berjalan: semua indikator punya angka dan memenuhi target 6 bulan.
    final h = await Dasbor(simpan).hitung(Dasbor.bulanDari(kini));
    for (final i in (h['indikator']! as List).cast<Map<String, Object?>>()) {
      expect(i['status'], 'target_6_bulan', reason: '${i['kode']}: ${i['nilai']}');
    }
  });
}
