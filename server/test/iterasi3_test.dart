import 'package:nusarempah_protokol/protokol.dart';
import 'package:nusarempah_server/server.dart';
import 'package:test/test.dart';

import 'iterasi2_test.dart' show dataBeli, isiAcuanIterasi2;
import 'server_test.dart' show Uji, rek;

/// Iterasi 3: batch QR (F11), pengiriman (F12), hasil pembeli (F8), uji
/// telusur, dasbor MOV (F14), ekspor terbuka dan laporan audit (N3, N9, N10).
void main() {
  late Uji u;
  late String agen, gudang, gudang2, keu, pgr;

  Rekaman batch(String id, List<String> beli, {String kode = 'B-GDG01-270301-001', String grade = 'A', num? berat, String kec = 'K1'}) =>
      rek(Entitas.batch, id, {
        'kode': kode,
        'gudang_id': 'g1',
        'komoditas': 'cengkeh',
        'grade': grade,
        'pembelian_ids': beli,
        'berat_kg': berat ?? beli.length * 9.9,
      }, kec: kec, peran: Peran.gudang);

  Rekaman kirim(String id, List<String> batchIds, num berat, {String sj = 'SJ-GDG01-270302-001'}) => rek(Entitas.pengiriman, id, {
        'no_surat_jalan': sj,
        'gudang_id': 'g1',
        'pembeli': 'PT Eksportir Contoh',
        'batch_ids': batchIds,
        'berat_kg': berat,
      }, peran: Peran.gudang);

  Map<String, Object?> item(String batchId, {num terima = 19.8, num tolak = 0, num turun = 0, List<String> alasan = const [], String? ket}) => {
        'batch_id': batchId,
        'berat_diterima_kg': terima,
        'berat_ditolak_kg': tolak,
        'berat_turun_kelas_kg': turun,
        'alasan': alasan,
        'keterangan': ket,
      };

  Rekaman hasil(String kirimId, List<Map<String, Object?>> items, {Peran peran = Peran.gudang, String tgl = '2027-03-05T03:00:00Z'}) =>
      rek(Entitas.hasilPembeli, kirimId, {'pengiriman_id': kirimId, 'tanggal_terima': tgl, 'item': items}, peran: peran);

  Future<void> diterima(String token, List<Rekaman> r) async {
    final h = await u.kirim(token, r);
    expect(h.map((e) => e.status), everyElement(StatusKirim.diterima), reason: h.map((e) => e.alasan).join('; '));
  }

  Future<HasilKirim> satu(String token, Rekaman r) async => (await u.kirim(token, [r])).single;

  setUp(() async {
    u = Uji();
    await u.akun('AGN01', Peran.agen, 'K1');
    await u.akun('GDG01', Peran.gudang, 'K1');
    await u.akun('GDG02', Peran.gudang, 'K2');
    await u.akun('KEU01', Peran.keuangan, 'K1');
    await u.akun('PGR01', Peran.pengurus, 'K1');
    await isiAcuan(u.simpan, {
      'gudang': [
        {'id': 'g1', 'nama': 'Gudang 1', 'kecamatan': 'K1'},
        {'id': 'g2', 'nama': 'Gudang 2', 'kecamatan': 'K2'},
      ],
      'komoditas': [
        {'id': 'cengkeh', 'nama': 'Cengkeh', 'harga_min': 20000, 'harga_maks': 300000},
      ],
    });
    agen = await u.masuk('AGN01');
    gudang = await u.masuk('GDG01');
    gudang2 = await u.masuk('GDG02');
    keu = await u.masuk('KEU01');
    pgr = await u.masuk('PGR01');
    await isiAcuanIterasi2(u, pgr);
    await diterima(agen, [
      rek(Entitas.petani, 'p1', {'nama': 'Petani A', 'persetujuan_data': true, 'kecamatan': 'K1', 'nik': '7101010101010001', 'telepon': '081200001111'}),
      for (final (i, g) in [(1, 'A'), (2, 'A'), (3, 'A'), (4, 'B')])
        rek(Entitas.pembelian, 'b$i', dataBeli('p1', grade: g, hargaId: 'h-$g', harga: g == 'A' ? 100000 : 90000, nota: 'AGN01-270301-00$i')),
    ]);
    await diterima(gudang, [
      for (final i in [1, 2, 3, 4])
        rek(Entitas.penerimaan, 'b$i', {'pembelian_id': 'b$i', 'gudang_id': 'g1', 'komoditas': 'cengkeh', 'berat_terima_kg': 9.9, 'selisih_persen': 1.0},
            peran: Peran.gudang),
    ]);
  });

  group('Batch dengan daftar transaksi asal (F11, ADR 5)', () {
    test('batch dari pembelian yang sudah diterima, komoditas dan grade sama, diterima', () async {
      await diterima(gudang, [batch('bt1', ['b1', 'b2'])]);
    });

    test('satu pembelian tidak boleh masuk dua batch', () async {
      await diterima(gudang, [batch('bt1', ['b1', 'b2'])]);
      final h = await satu(gudang, batch('bt2', ['b2', 'b3'], kode: 'B-GDG01-270301-002'));
      expect(h.status, StatusKirim.ditolak);
      expect(h.alasan, contains('sudah ada di batch B-GDG01-270301-001'));
    });

    test('grade berbeda, berat tidak cocok, atau kode salah ditolak', () async {
      expect((await satu(gudang, batch('bt1', ['b1', 'b4']))).alasan, contains('Grade'));
      expect((await satu(gudang, batch('bt1', ['b1'], berat: 12))).alasan, contains('Berat batch'));
      expect((await satu(gudang, batch('bt1', ['b1'], kode: 'BATCH-1'))).alasan, contains('Kode batch'));
    });

    test('pembelian yang belum diterima gudang tidak bisa dibatch', () async {
      await diterima(agen, [rek(Entitas.pembelian, 'b9', dataBeli('p1', nota: 'AGN01-270301-009'))]);
      expect((await satu(gudang, batch('bt1', ['b9']))).alasan, contains('belum diterima'));
    });

    test('grade cek ulang gudang yang dipakai untuk batch', () async {
      await diterima(agen, [rek(Entitas.pembelian, 'b5', dataBeli('p1', nota: 'AGN01-270301-005'))]);
      await diterima(gudang, [
        rek(Entitas.penerimaan, 'b5', {'pembelian_id': 'b5', 'komoditas': 'cengkeh', 'berat_terima_kg': 9.9, 'grade_gudang': 'B'}, peran: Peran.gudang),
      ]);
      await diterima(gudang, [batch('bt1', ['b4', 'b5'], grade: 'B')]);
    });

    test('N4: agen tidak boleh membuat batch; gudang lain tidak boleh memakai pembelian kecamatan ini', () async {
      expect((await satu(agen, batch('bt1', ['b1']))).status, StatusKirim.ditolak);
      expect((await satu(gudang2, batch('bt1', ['b1'], kec: 'K2', kode: 'B-GDG02-270301-001'))).alasan, contains('kecamatan lain'));
    });
  });

  group('Pengiriman (F12)', () {
    setUp(() async => diterima(gudang, [batch('bt1', ['b1', 'b2'])]));

    test('pengiriman batch dan stok keluar yang merujuk ke pengiriman diterima', () async {
      await diterima(gudang, [
        kirim('k1', ['bt1'], 19.8),
        rek(Entitas.mutasiStok, 'm1', {'komoditas': 'cengkeh', 'jenis': 'kirim', 'berat_kg': -19.8, 'ref_id': 'k1'}, peran: Peran.gudang),
      ]);
    });

    test('batch tidak bisa dikirim dua kali', () async {
      await diterima(gudang, [kirim('k1', ['bt1'], 19.8)]);
      final h = await satu(gudang, kirim('k2', ['bt1'], 19.8, sj: 'SJ-GDG01-270302-002'));
      expect(h.alasan, contains('sudah dikirim (SJ-GDG01-270302-001)'));
    });

    test('stok keluar "kirim" tanpa pengiriman yang sah ditolak', () async {
      final h = await satu(gudang, rek(Entitas.mutasiStok, 'm1', {'komoditas': 'cengkeh', 'jenis': 'kirim', 'berat_kg': -5, 'ref_id': 'tidak-ada'}, peran: Peran.gudang));
      expect(h.status, StatusKirim.ditolak);
    });

    test('berat pengiriman harus sama dengan jumlah berat batch; pembeli wajib', () async {
      expect((await satu(gudang, kirim('k1', ['bt1'], 30))).alasan, contains('Berat pengiriman'));
      final tanpaPembeli = kirim('k1', ['bt1'], 19.8);
      expect((await satu(gudang, rek(Entitas.pengiriman, 'k1', {...tanpaPembeli.data, 'pembeli': ' '}, peran: Peran.gudang))).alasan,
          contains('pembeli'));
    });
  });

  group('Hasil penerimaan pembeli (F8)', () {
    setUp(() async {
      await diterima(gudang, [batch('bt1', ['b1', 'b2']), kirim('k1', ['bt1'], 19.8)]);
    });

    test('hasil dengan penolakan beralasan diterima; pengurus juga boleh mencatat', () async {
      await diterima(pgr, [
        hasil('k1', [item('bt1', terima: 17.8, tolak: 1, turun: 1, alasan: ['kadar_air'])], peran: Peran.pengurus),
      ]);
    });

    test('penolakan tanpa alasan, alasan tak dikenal, atau "lainnya" tanpa keterangan ditolak', () async {
      expect((await satu(gudang, hasil('k1', [item('bt1', terima: 18.8, tolak: 1)]))).alasan, contains('alasan'));
      expect((await satu(gudang, hasil('k1', [item('bt1', terima: 18.8, tolak: 1, alasan: ['cuaca'])]))).alasan, contains('tidak dikenal'));
      expect((await satu(gudang, hasil('k1', [item('bt1', terima: 18.8, tolak: 1, alasan: ['lainnya'])]))).alasan, contains('Lainnya'));
    });

    test('berat hasil melebihi batch atau batch tidak lengkap ditolak', () async {
      expect((await satu(gudang, hasil('k1', [item('bt1', terima: 25)]))).alasan, contains('melebihi'));
      expect((await satu(gudang, hasil('k1', []))).alasan, contains('setiap batch'));
    });

    test('agen tidak boleh mencatat hasil pembeli (N4)', () async {
      expect((await satu(agen, hasil('k1', [item('bt1')]))).status, StatusKirim.ditolak);
    });
  });

  group('Uji telusur', () {
    setUp(() async => diterima(gudang, [batch('bt1', ['b1', 'b2'])]));

    test('batch tidak terlacak wajib diberi alasan', () async {
      final h = await satu(pgr, rek(Entitas.ujiTelusur, 'u1', {'batch_id': 'bt1', 'terlacak': false}, peran: Peran.pengurus));
      expect(h.alasan, contains('alasan'));
      await diterima(pgr, [
        rek(Entitas.ujiTelusur, 'u2', {'batch_id': 'bt1', 'terlacak': false, 'catatan': 'Label rusak terkena air'}, peran: Peran.pengurus),
      ]);
    });
  });

  group('Dasbor MOV (F14) sama dengan rekonsiliasi', () {
    Future<Map<String, Object?>> indikator(String token, String kode, {String bulan = '2027-03'}) async {
      final (s, j) = await u.panggil('GET', '/v1/dasbor?bulan=$bulan', token: token);
      expect(s, 200, reason: '$j');
      return (j['indikator']! as List).cast<Map<String, Object?>>().firstWhere((i) => i['kode'] == kode);
    }

    Future<void> isi(String token, String jenis, num nilai, {String bulan = '2027-03'}) async {
      final (s, j) = await u.panggil('POST', '/v1/dasbor/input', token: token, badan: {'bulan': bulan, 'jenis': jenis, 'nilai': nilai});
      expect(s, 200, reason: '$j');
    }

    setUp(() async {
      // Dua batch dikirim; pembeli menolak 1 kg dan menurunkan kelas 1 kg dari 29,7 kg.
      await diterima(gudang, [
        batch('bt1', ['b1', 'b2']),
        batch('bt2', ['b3'], kode: 'B-GDG01-270301-002'),
        kirim('k1', ['bt1', 'bt2'], 29.7),
        hasil('k1', [
          item('bt1', terima: 17.8, tolak: 1, turun: 1, alasan: ['kadar_air', 'benda_asing']),
          item('bt2', terima: 9.9),
        ]),
        rek(Entitas.opname, 'o1', {'komoditas': 'cengkeh', 'berat_sistem_kg': 200, 'berat_fisik_kg': 192}, peran: Peran.gudang),
      ]);
      for (final (i, ok) in [(1, true), (2, true), (3, true), (4, false)]) {
        await diterima(pgr, [
          rek(Entitas.ujiTelusur, 'u$i', {'batch_id': i.isEven ? 'bt2' : 'bt1', 'terlacak': ok, 'catatan': ok ? null : 'Isi karung tidak sesuai label'},
              peran: Peran.pengurus),
        ]);
      }
      // Pembayaran b1: diterima gudang 1 Mar 07.00, dana masuk menurut bank 5 Mar 07.00 → 4 hari.
      await u.simpan.transaksi((s) => s.simpan(Rekaman(
            entitas: Entitas.statusBayar,
            id: 'sb-b1',
            data: {'pembelian_id': 'b1', 'status': 'dibayar', 'urutan': 3, 'tanggal_bank': '2027-03-05T07:00:00Z'},
            kecamatan: 'K1',
            diubahPada: DateTime.utc(2027, 3, 5, 9),
            diubahOleh: 'u-KEU01',
            peran: Peran.keuangan,
          )));
    });

    test('selisih stok, waktu bayar, penolakan, dan ketertelusuran dihitung dari catatan bukti', () async {
      expect((await indikator(pgr, 'selisih_stok'))['nilai'], 4.0); // 8 / 200
      expect((await indikator(pgr, 'waktu_bayar'))['nilai'], 4.0);
      final tolak = await indikator(pgr, 'penolakan_mutu');
      expect(tolak['nilai'], closeTo(2 * 100 / 29.7, 0.05)); // 6,7%
      expect(tolak['status'], 'target_6_bulan');
      final pareto = ((tolak['rincian']! as Map)['pareto']! as List).cast<Map<String, Object?>>();
      expect(pareto.map((p) => p['alasan']), containsAll(['kadar_air', 'benda_asing']));
      expect(pareto.last['persen_kumulatif'], 100.0);
      final telusur = await indikator(pgr, 'ketertelusuran');
      expect(telusur['nilai'], 75.0);
      expect(telusur['status'], 'target_3_bulan');
      expect(telusur['catatan'], contains('4 dari 30'));
    });

    test('cakupan, transparansi, dan biaya memakai angka bulanan yang diisi peran berhak', () async {
      expect((await indikator(pgr, 'cakupan_transaksi'))['status'], 'belum_ada_data');
      await isi(pgr, 'total_transaksi_pilot', 5);
      await isi(pgr, 'survei_transparansi', 60, bulan: '2027-01');
      await isi(pgr, 'survei_transparansi', 82);
      for (final j in ['biaya_administrasi', 'biaya_komunikasi', 'biaya_perangkat', 'biaya_cloud']) {
        await isi(keu, j, 100000);
      }
      await isi(keu, 'biaya_dasar_per_transaksi', 125000, bulan: 'dasar');

      expect((await indikator(pgr, 'cakupan_transaksi'))['nilai'], 80.0); // 4 pembelian / 5 nota
      final tr = await indikator(pgr, 'transparansi_harga');
      expect(tr['nilai'], 82.0);
      expect(tr['target_3_bulan'], 80); // survei awal 60 + 20 poin
      final biaya = await indikator(keu, 'biaya_per_transaksi');
      expect((biaya['rincian']! as Map)['biaya_per_transaksi_rp'], 100000); // 400.000 / 4
      expect(biaya['nilai'], 80.0); // 100.000 / 125.000 × 100
      expect((biaya['rincian']! as Map)['biaya_cloud_melebihi_batas'], isFalse);
    });

    test('N4: hanya pengurus dan keuangan yang membuka dasbor; isian dibatasi per jenis', () async {
      expect((await u.panggil('GET', '/v1/dasbor?bulan=2027-03', token: gudang)).$1, 403);
      expect((await u.panggil('GET', '/v1/dasbor?bulan=2027-03', token: agen)).$1, 403);
      expect((await u.panggil('POST', '/v1/dasbor/input', token: keu, badan: {'bulan': '2027-03', 'jenis': 'survei_transparansi', 'nilai': 90})).$1, 403);
      expect((await u.panggil('POST', '/v1/dasbor/input', token: pgr, badan: {'bulan': '2027-03', 'jenis': 'biaya_cloud', 'nilai': 1})).$1, 403);
      expect((await u.panggil('POST', '/v1/dasbor/input', token: pgr, badan: {'bulan': '2027-3', 'jenis': 'survei_transparansi', 'nilai': 90})).$1, 400);
      expect((await u.panggil('POST', '/v1/dasbor/input', token: pgr, badan: {'bulan': '2027-03', 'jenis': 'survei_transparansi', 'nilai': 120})).$1, 400);
      expect((await u.panggil('GET', '/v1/dasbor?bulan=maret', token: pgr)).$1, 400);
    });

    test('N11: biaya cloud di atas Rp5 juta per bulan diberi peringatan', () async {
      await isi(keu, 'biaya_cloud', 6000000);
      final b = await indikator(keu, 'biaya_per_transaksi');
      expect((b['rincian']! as Map)['biaya_cloud_melebihi_batas'], isTrue);
    });

    test('ekspor dasbor CSV (N10) berisi tujuh indikator', () async {
      final (s, j) = await u.panggil('GET', '/v1/ekspor/dasbor.csv?bulan=2027-03', token: pgr);
      expect(s, 200);
      expect((j['teks']! as String).trim().split('\n'), hasLength(8));
    });
  });

  group('Ekspor terbuka dan laporan audit (N3, N9, N10)', () {
    test('CSV petani tanpa NIK dan telepon', () async {
      final (s, j) = await u.panggil('GET', '/v1/ekspor/petani.csv', token: pgr);
      expect(s, 200);
      final teks = j['teks']! as String;
      expect(teks, contains('Petani A'));
      expect(teks, isNot(contains('7101010101010001')));
      expect(teks, isNot(contains('081200001111')));
    });

    test('CSV batch menelusur batch → nota → petani', () async {
      await diterima(gudang, [batch('bt1', ['b1', 'b2']), kirim('k1', ['bt1'], 19.8)]);
      final (_, j) = await u.panggil('GET', '/v1/ekspor/batch.csv', token: gudang);
      final baris = (j['teks']! as String).trim().split('\n');
      expect(baris, hasLength(3));
      expect(baris[1], allOf(contains('B-GDG01-270301-001'), contains('AGN01-270301-001'), contains('Petani A'), contains('SJ-GDG01-270302-001')));
    });

    test('laporan audit hanya untuk pengurus dan menyamarkan data pribadi', () async {
      await diterima(agen, [
        rek(Entitas.auditLog, 'a1', {
          'entitas': 'petani',
          'entitas_id': 'p1',
          'aksi': 'ubah',
          'sebelum': {'nama': 'Petani A', 'nik': '7101010101010001'},
          'sesudah': {'nama': 'Petani A', 'nik': '7101010101010001', 'telepon': '081200001111'},
          'perangkat_id': 'hp-1',
          'pada': '2027-03-01T06:00:00Z',
        }),
      ]);
      expect((await u.panggil('GET', '/v1/ekspor/audit.csv', token: keu)).$1, 403);
      final (s, j) = await u.panggil('GET', '/v1/ekspor/audit.csv', token: pgr);
      expect(s, 200);
      final teks = j['teks']! as String;
      expect(teks, allOf(contains('u-AGN01'), contains('hp-1'), contains('nik=***'), contains('telepon=***')));
      expect(teks, isNot(contains('7101010101010001')));
    });

    test('gudang hanya mengekspor kecamatannya sendiri', () async {
      final (_, j) = await u.panggil('GET', '/v1/ekspor/petani.csv?kecamatan=K1', token: gudang2);
      expect((j['teks']! as String).trim().split('\n'), hasLength(1)); // hanya kepala kolom
    });
  });
}
