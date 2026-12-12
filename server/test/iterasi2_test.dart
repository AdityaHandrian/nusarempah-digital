import 'package:nusarempah_protokol/protokol.dart';
import 'package:nusarempah_server/server.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'server_test.dart' show Uji, rek;

/// Acuan iterasi 2 yang dibuat pengurus: standar grade dan harga.
Future<void> isiAcuanIterasi2(Uji u, String tPengurus) async {
  final h = await u.kirim(tPengurus, [
    for (final g in ['A', 'B'])
      rek(Entitas.standarGrade, 'cengkeh-$g', {'komoditas': 'cengkeh', 'grade': g, 'kriteria': 'CONTOH $g'},
          kec: kecamatanSemua, peran: Peran.pengurus),
    rek(Entitas.harga, 'h-A', {'komoditas': 'cengkeh', 'grade': 'A', 'harga_per_kg': 100000, 'berlaku_mulai': '2027-02-01T00:00:00Z'},
        kec: kecamatanSemua, peran: Peran.pengurus),
    rek(Entitas.harga, 'h-B', {'komoditas': 'cengkeh', 'grade': 'B', 'harga_per_kg': 90000, 'berlaku_mulai': '2027-02-01T00:00:00Z'},
        kec: kecamatanSemua, peran: Peran.pengurus),
  ]);
  expect(h.map((e) => e.status), everyElement(StatusKirim.diterima), reason: h.map((e) => e.alasan).join('; '));
}

Map<String, Object?> dataBeli(String petaniId, {String grade = 'A', String hargaId = 'h-A', num harga = 100000, String? foto = 'f-1', String nota = 'N1'}) => {
      'no_nota': nota,
      'petani_id': petaniId,
      'petani_nama': 'Petani A',
      'komoditas': 'cengkeh',
      'grade': grade,
      'harga_id': hargaId,
      'harga_per_kg': harga,
      'berat_bersih_kg': 10,
      'total_rp': 10 * harga,
      'foto_sampel_id': foto,
      'durasi_catat_detik': 90,
      'dicatat_oleh_kode': 'AGN01',
    };

void main() {
  late Uji u;
  late String agen, gudang, keu, pgr;

  setUp(() async {
    u = Uji();
    await u.akun('AGN01', Peran.agen, 'K1');
    await u.akun('GDG01', Peran.gudang, 'K1');
    await u.akun('KEU01', Peran.keuangan, 'K1');
    await u.akun('PGR01', Peran.pengurus, 'K1');
    await isiAcuan(u.simpan, {
      'gudang': [
        {'id': 'g1', 'nama': 'Gudang 1', 'kecamatan': 'K1'},
      ],
      'komoditas': [
        {'id': 'cengkeh', 'nama': 'Cengkeh', 'harga_min': 20000, 'harga_maks': 300000},
      ],
    });
    agen = await u.masuk('AGN01');
    gudang = await u.masuk('GDG01');
    keu = await u.masuk('KEU01');
    pgr = await u.masuk('PGR01');
    await isiAcuanIterasi2(u, pgr);
    final h = await u.kirim(agen, [
      rek(Entitas.petani, 'p1', {
        'nama': 'Petani A',
        'persetujuan_data': true,
        'kecamatan': 'K1',
        'telepon': '0812 3456 7890',
        'bank': 'BRI',
        'no_rekening': '1234567890',
        'nama_rekening': 'Petani A',
      }),
    ]);
    expect(h.single.status, StatusKirim.diterima);
  });

  group('Grading dan harga (F7, F13, R5)', () {
    test('pembelian dengan grade, harga tabel, dan foto sampel diterima', () async {
      final h = await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1'))]);
      expect(h.single.status, StatusKirim.diterima, reason: h.single.alasan);
    });

    test('harga yang diubah agen ditolak', () async {
      final h = await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1', harga: 95000))]);
      expect(h.single.status, StatusKirim.ditolak);
      expect(h.single.alasan, contains('tabel harga'));
    });

    test('harga grade lain ditolak', () async {
      final h = await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1', grade: 'A', hargaId: 'h-B', harga: 90000))]);
      expect(h.single.status, StatusKirim.ditolak);
    });

    test('grade di luar standar ditolak', () async {
      final h = await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1', grade: 'Z'))]);
      expect(h.single.alasan, contains('standar grading'));
    });

    test('tanpa foto sampel ditolak', () async {
      final h = await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1', foto: null))]);
      expect(h.single.alasan, contains('Foto sampel'));
    });

    test('harga yang belum berlaku pada tanggal pembelian ditolak', () async {
      await u.kirim(pgr, [
        rek(Entitas.harga, 'h-A2', {'komoditas': 'cengkeh', 'grade': 'A', 'harga_per_kg': 110000, 'berlaku_mulai': '2027-04-01T00:00:00Z'},
            kec: kecamatanSemua, peran: Peran.pengurus),
      ]);
      final h = await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1', hargaId: 'h-A2', harga: 110000))]);
      expect(h.single.alasan, contains('belum berlaku'));
    });

    test('agen tidak boleh mengubah tabel harga', () async {
      final h = await u.kirim(agen, [
        rek(Entitas.harga, 'h-x', {'komoditas': 'cengkeh', 'grade': 'A', 'harga_per_kg': 1, 'berlaku_mulai': '2027-02-01T00:00:00Z'},
            kec: kecamatanSemua),
      ]);
      expect(h.single.status, StatusKirim.ditolak);
    });

    test('harga di luar rentang wajar komoditas ditolak', () async {
      final h = await u.kirim(pgr, [
        rek(Entitas.harga, 'h-x', {'komoditas': 'cengkeh', 'grade': 'A', 'harga_per_kg': 5000, 'berlaku_mulai': '2027-02-01T00:00:00Z'},
            kec: kecamatanSemua, peran: Peran.pengurus),
      ]);
      expect(h.single.alasan, contains('rentang'));
    });

    test('grade gudang dan uji silang harus sesuai standar', () async {
      await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1'))]);
      var h = await u.kirim(gudang, [
        rek(Entitas.penerimaan, 'b1', {'pembelian_id': 'b1', 'berat_terima_kg': 10, 'grade_gudang': 'Z'}, peran: Peran.gudang),
      ]);
      expect(h.single.status, StatusKirim.ditolak);
      h = await u.kirim(gudang, [
        rek(Entitas.ujiSilang, 'u1', {'pembelian_id': 'b1', 'grade_petugas': 'A', 'grade_pembeli': 'B', 'pembeli': 'PT X'}, peran: Peran.gudang),
      ]);
      expect(h.single.status, StatusKirim.diterima, reason: h.single.alasan);
    });
  });

  group('Slip ke petani (F10)', () {
    test('server membuat slip berisi grade dan harga, nomor disamarkan', () async {
      await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1'))]);
      final s = (await u.simpan.semua(Entitas.slip)).single;
      expect(s.id, 'slip-pembelian-b1');
      expect(s.data['status'], 'terkirim');
      expect(s.data['tujuan'], isNot(contains('3456')));
      expect(s.data['isi'] as String, allOf(contains('mutu A'), contains('Rp100.000/kg')));
    });

    test('kirim ulang tidak membuat slip ganda; pembatalan membuat slip pembatalan', () async {
      await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1'))]);
      await u.kirim(agen, [rek(Entitas.pembelian, 'b1', dataBeli('p1'))]);
      await u.kirim(agen, [rek(Entitas.pembatalan, 'b1', {'pembelian_id': 'b1', 'alasan': 'Salah berat'})]);
      expect((await u.simpan.semua(Entitas.slip)).map((s) => s.id), unorderedEquals(['slip-pembelian-b1', 'slip-pembatalan-b1']));
    });

    test('perangkat tidak boleh mengirim slip sendiri', () async {
      final h = await u.kirim(agen, [rek(Entitas.slip, 'slip-palsu', {'status': 'terkirim'})]);
      expect(h.single.status, StatusKirim.ditolak);
    });
  });

  group('Pembayaran (F5, F6, ADR 6)', () {
    Future<void> beliDanTerima(String id, String nota) async {
      await u.kirim(agen, [rek(Entitas.pembelian, id, dataBeli('p1', nota: nota))]);
      await u.kirim(gudang, [rek(Entitas.penerimaan, id, {'pembelian_id': id, 'berat_terima_kg': 10}, peran: Peran.gudang)]);
    }

    Future<String> status(String id) async =>
        (await u.api.bayar.daftar()).firstWhere((b) => b.beli.id == id).status.kode;

    test('alur lengkap: menunggu → disetujui → diekspor → dibayar, dengan slip pembayaran', () async {
      await beliDanTerima('b1', 'AGN01-270301-001');
      await u.kirim(agen, [rek(Entitas.pembelian, 'b2', dataBeli('p1', nota: 'AGN01-270301-002'))]); // belum diterima
      expect(await status('b1'), 'menunggu');
      expect(await status('b2'), 'belum_diterima');

      var (s, j) = await u.panggil('POST', '/v1/bayar/setujui', badan: {'pembelian_id': ['b1', 'b2']}, token: keu);
      expect(s, 200);
      expect(j['disetujui'], 1);
      expect(j['dilewati'], ['b2']);

      (s, j) = await u.panggil('POST', '/v1/bayar/ekspor', token: keu);
      expect(j['jumlah'], 1);
      expect(j['csv'] as String, contains('BRI,1234567890,Petani A,1000000,NR-AGN01-270301-001'));
      expect(await status('b1'), 'diekspor');

      u.jam = u.jam.add(const Duration(days: 3));
      final res = await u.api.handler(Request('POST', Uri.parse('http://x/v1/bayar/impor-mutasi'),
          body: 'tanggal,keterangan,jumlah\n2027-03-04,TRF NR-AGN01-270301-001,1000000\n2027-03-04,SETOR TUNAI,50000\n',
          headers: {'authorization': 'Bearer $keu'}));
      expect(res.statusCode, 200);
      expect(await res.readAsString(), allOf(contains('"dibayar":1'), contains('SETOR TUNAI')));
      expect(await status('b1'), 'dibayar');
      expect((await u.simpan.semua(Entitas.slip)).map((e) => e.id), contains('slip-pembayaran-b1'));

      final lap = await u.api.laporan.iterasi2();
      expect((lap['waktu_bayar_hari']! as Map)['dibayar'], 1);
    });

    test('jumlah mutasi tidak sama tidak dicatat dibayar; retur dicatat gagal', () async {
      await beliDanTerima('b1', 'N-1');
      await u.api.bayar.setujui(await _klaim(u, keu), ['b1']);
      await u.api.bayar.ekspor(await _klaim(u, keu));
      var h = await u.api.bayar.imporMutasi(await _klaim(u, keu), '2027-03-04,TRF NR-N-1,999\n');
      expect(h.dibayar, 0);
      expect(h.tidakCocok, hasLength(1));
      h = await u.api.bayar.imporMutasi(await _klaim(u, keu), '2027-03-04,RETUR NR-N-1,1000000\n');
      expect(h.gagal, 1);
      expect(await status('b1'), 'gagal');
      // Gagal boleh disetujui ulang setelah rekening diperbaiki.
      expect((await u.api.bayar.setujui(await _klaim(u, keu), ['b1'])).disetujui, 1);
    });

    test('impor mutasi dua kali tidak menggandakan pembayaran', () async {
      await beliDanTerima('b1', 'N-1');
      await u.api.bayar.setujui(await _klaim(u, keu), ['b1']);
      await u.api.bayar.ekspor(await _klaim(u, keu));
      await u.api.bayar.imporMutasi(await _klaim(u, keu), '2027-03-04,TRF NR-N-1,1000000\n');
      final h = await u.api.bayar.imporMutasi(await _klaim(u, keu), '2027-03-04,TRF NR-N-1,1000000\n');
      expect(h.sudahTercatat, 1);
      expect((await u.simpan.semua(Entitas.statusBayar)).where((e) => e.data['status'] == 'dibayar'), hasLength(1));
    });

    test('petani tanpa rekening dilewati saat ekspor', () async {
      await u.kirim(agen, [rek(Entitas.petani, 'p2', {'nama': 'Tanpa Rek', 'persetujuan_data': true, 'kecamatan': 'K1'})]);
      await u.kirim(agen, [rek(Entitas.pembelian, 'b9', dataBeli('p2', nota: 'N-9'))]);
      await u.kirim(gudang, [rek(Entitas.penerimaan, 'b9', {'pembelian_id': 'b9', 'berat_terima_kg': 10}, peran: Peran.gudang)]);
      await u.api.bayar.setujui(await _klaim(u, keu), ['b9']);
      final e = await u.api.bayar.ekspor(await _klaim(u, keu));
      expect(e.jumlah, 0);
      expect(e.tanpaRekening, ['N-9']);
    });

    test('hanya keuangan yang memproses pembayaran (N4); simulasi bank hanya di mode demo', () async {
      expect((await u.panggil('POST', '/v1/bayar/setujui', badan: {'pembelian_id': ['b1']}, token: agen)).$1, 403);
      expect((await u.panggil('POST', '/v1/bayar/ekspor', token: pgr)).$1, 403);
      expect((await u.panggil('POST', '/v1/bayar/simulasi-bank', token: keu)).$1, 404);
    });

    test('perangkat tidak boleh mengirim status bayar sendiri', () async {
      final h = await u.kirim(keu, [rek(Entitas.statusBayar, 'sb-x', {'pembelian_id': 'b1', 'status': 'dibayar'}, peran: Peran.keuangan)]);
      expect(h.single.status, StatusKirim.ditolak);
    });
  });

  group('Akun agen (F9)', () {
    test('pengurus membuat akun, akun baru bisa masuk, lalu dinonaktifkan', () async {
      var (s, j) = await u.panggil('POST', '/v1/akun',
          badan: {'kode': 'agn05', 'nama': 'Agen Baru', 'peran': 'agen', 'kecamatan': 'K1', 'pin': '246802'}, token: pgr);
      expect(s, 201, reason: '$j');
      await u.masuk('AGN05', pin: '246802');
      (s, j) = await u.panggil('POST', '/v1/akun', badan: {'kode': 'AGN05', 'nama': 'Lagi', 'peran': 'agen', 'kecamatan': 'K1', 'pin': '246802'}, token: pgr);
      expect(s, 409);
      (s, _) = await u.panggil('POST', '/v1/akun/AGN05/aktif', badan: {'aktif': false}, token: pgr);
      expect(s, 200);
      expect((await u.panggil('POST', '/v1/masuk', badan: {'kode': 'AGN05', 'sandi': '246802'})).$1, 401);
    });

    test('validasi: PIN 6 angka, kecamatan dikenal, peran bukan pengurus', () async {
      Future<int> buat(Map<String, Object?> b) async => (await u.panggil('POST', '/v1/akun', badan: b, token: pgr)).$1;
      final dasar = {'kode': 'AGN06', 'nama': 'Agen', 'peran': 'agen', 'kecamatan': 'K1', 'pin': '123456'};
      expect(await buat({...dasar, 'pin': '12'}), 400);
      expect(await buat({...dasar, 'kecamatan': 'KX'}), 400);
      expect(await buat({...dasar, 'peran': 'pengurus'}), 400);
      expect(await buat({...dasar, 'kode': 'X'}), 400);
    });

    test('reset PIN membuka kunci; selain pengurus ditolak; tidak bisa menonaktifkan diri sendiri', () async {
      expect((await u.panggil('GET', '/v1/akun', token: agen)).$1, 403);
      expect((await u.panggil('POST', '/v1/akun/AGN01/pin', badan: {'pin': '999999'}, token: pgr)).$1, 200);
      await u.masuk('AGN01', pin: '999999');
      expect((await u.panggil('POST', '/v1/akun/PGR01/aktif', badan: {'aktif': false}, token: pgr)).$1, 400);
      final (_, j) = await u.panggil('GET', '/v1/akun', token: pgr);
      expect((j['akun']! as List).map((e) => (e as Map)['kode']), containsAll(['AGN01', 'PGR01']));
      expect((j['akun']! as List).first, isNot(contains('hash_sandi')));
    });
  });

  group('Foto (F7)', () {
    final jpeg = [0xFF, 0xD8, 0xFF, 0xE0, 1, 2, 3];
    Future<Response> unggah(String id, List<int> isi, String token) =>
        Future.value(u.api.handler(Request('PUT', Uri.parse('http://x/v1/foto/$id'), body: isi, headers: {'authorization': 'Bearer $token'})));

    test('unggah lalu ambil; bukan gambar ditolak; terlalu besar ditolak', () async {
      expect((await unggah('foto-12345678', jpeg, agen)).statusCode, 200);
      final r = await u.api.handler(Request('GET', Uri.parse('http://x/v1/foto/foto-12345678'), headers: {'authorization': 'Bearer $gudang'}));
      expect(r.headers['content-type'], 'image/jpeg');
      expect((await unggah('foto-87654321', [1, 2, 3, 4], agen)).statusCode, 415);
      expect((await unggah('foto-big-0001', [...jpeg, ...List.filled(ApiServer.ukuranMaksFoto, 0)], agen)).statusCode, 413);
      expect((await unggah('../rahasia', jpeg, agen)).statusCode, isNot(200));
    });

    test('foto sampel kecamatan lain tidak bisa dibuka', () async {
      await u.akun('AGN09', Peran.agen, 'K9');
      await unggah('foto-12345678', jpeg, agen);
      await u.kirim(agen, [rek(Entitas.foto, 'foto-12345678', {'jenis': 'sampel'})]);
      final t9 = await u.masuk('AGN09');
      final r = await u.api.handler(Request('GET', Uri.parse('http://x/v1/foto/foto-12345678'), headers: {'authorization': 'Bearer $t9'}));
      expect(r.statusCode, 403);
    });
  });
}

Future<Klaim> _klaim(Uji u, String token) async => u.api.token.periksa(token, sekarang: u.jam)!;
