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

    // Opname selisih 3–5%: memenuhi target MOV ≤ 5%.
    for (final o in await simpan.semua(Entitas.opname)) {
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

    // Foto contoh tersimpan dan berupa PNG.
    final foto = await simpan.ambilFoto('foto-demo-cengkeh-A');
    expect(foto!.sublist(1, 4), 'PNG'.codeUnits);
  });
}
