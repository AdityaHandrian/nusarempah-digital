import 'dart:convert';

import 'package:nusarempah_protokol/protokol.dart';
import 'package:nusarempah_server/server.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

const rahasiaUji = 'rahasia-uji-yang-panjangnya-minimal-32-karakter';

class Uji {
  Uji() {
    simpan = PenyimpananMemori(jam: () => jam);
    api = ApiServer(simpan: simpan, token: PenerbitToken(rahasiaUji), jam: () => jam);
  }

  DateTime jam = DateTime.utc(2027, 3, 1, 8);
  late PenyimpananMemori simpan;
  late ApiServer api;

  Future<void> akun(String kode, Peran peran, String kec, {String pin = '123456'}) => simpan.simpanPengguna(
      Pengguna(id: 'u-$kode', kode: kode, nama: kode, peran: peran, kecamatan: kec, hashSandi: hashSandi(pin, iterasi: 1000)));

  Future<(int, Map<String, Object?>)> panggil(String metode, String jalur, {Object? badan, String? token}) async {
    final res = await api.handler(Request(metode, Uri.parse('http://x$jalur'),
        body: badan == null ? null : jsonEncode(badan),
        headers: {if (token != null) 'authorization': 'Bearer $token'}));
    final teks = await res.readAsString();
    return (res.statusCode, res.headers['content-type']!.contains('json') ? Map<String, Object?>.from(jsonDecode(teks) as Map) : {'teks': teks});
  }

  Future<String> masuk(String kode, {String pin = '123456'}) async {
    final (s, j) = await panggil('POST', '/v1/masuk', badan: {'kode': kode, 'sandi': pin});
    expect(s, 200, reason: '$j');
    return j['token']! as String;
  }

  Future<List<HasilKirim>> kirim(String token, List<Rekaman> r) async {
    final (s, j) = await panggil('POST', '/v1/sinkron/kirim', badan: {'rekaman': r.map((e) => e.toJson()).toList()}, token: token);
    expect(s, 200, reason: '$j');
    return (j['hasil']! as List).map((e) => HasilKirim.fromJson(Map<String, Object?>.from(e as Map))).toList();
  }
}

Rekaman rek(String e, String id, Map<String, Object?> data, {String kec = 'K1', DateTime? pada, int? dasar, Peran peran = Peran.agen}) =>
    Rekaman(entitas: e, id: id, data: data, kecamatan: kec, diubahPada: pada ?? DateTime.utc(2027, 3, 1, 7), diubahOleh: 'klien', peran: peran, seqDasar: dasar);

Rekaman petani(String id, {String nama = 'Petani A', String kec = 'K1', DateTime? pada, int? dasar}) =>
    rek(Entitas.petani, id, {'nama': nama, 'persetujuan_data': true, 'kecamatan': kec}, kec: kec, pada: pada, dasar: dasar);

Rekaman beli(String id, String petaniId, {num berat = 10, DateTime? pada, int durasi = 90}) => rek(
    Entitas.pembelian,
    id,
    {'petani_id': petaniId, 'berat_bersih_kg': berat, 'harga_per_kg': 100000, 'komoditas': 'cengkeh', 'durasi_catat_detik': durasi},
    pada: pada);

void main() {
  test('Masuk cepat hanya dijawab server demo yang mengaktifkannya', () async {
    Future<(int, String)> minta({required bool demo, String? pin}) async {
      final api = ApiServer(simpan: PenyimpananMemori(), token: PenerbitToken(rahasiaUji), demo: demo, pinMasukCepat: pin);
      final r = await api.handler(Request('GET', Uri.parse('http://x/v1/demo/akun')));
      return (r.statusCode, await r.readAsString());
    }

    for (final (s, isi) in [await minta(demo: false), await minta(demo: true), await minta(demo: false, pin: '123456')]) {
      expect(s, 404);
      expect(isi, isNot(contains('123456')));
    }
    final (s, isi) = await minta(demo: true, pin: '123456');
    expect(s, 200);
    final akun = ((jsonDecode(isi) as Map)['akun'] as List).map((a) => (a as Map)['kode']);
    expect(akun, ['AGN01', 'GDG01', 'KEU01', 'PGR01']);
  });

  late Uji u;
  setUp(() async {
    u = Uji();
    await u.akun('AGN01', Peran.agen, 'K1');
    await u.akun('AGN02', Peran.agen, 'K1');
    await u.akun('GDG01', Peran.gudang, 'K1');
    await u.akun('AGN09', Peran.agen, 'K9');
    await u.akun('KEU01', Peran.keuangan, 'K1');
    await u.akun('PGR01', Peran.pengurus, 'K1');
  });

  group('Masuk dan keamanan akun (N4, N9)', () {
    test('PIN benar menghasilkan token dan profil peran', () async {
      final (s, j) = await u.panggil('POST', '/v1/masuk', badan: {'kode': 'agn01', 'sandi': '123456'});
      expect(s, 200);
      expect((j['pengguna']! as Map)['peran'], 'agen');
    });

    test('lima kali PIN salah mengunci akun 15 menit', () async {
      for (var i = 0; i < 5; i++) {
        expect((await u.panggil('POST', '/v1/masuk', badan: {'kode': 'AGN01', 'sandi': '000000'})).$1, 401);
      }
      expect((await u.panggil('POST', '/v1/masuk', badan: {'kode': 'AGN01', 'sandi': '123456'})).$1, 429);
      u.jam = u.jam.add(const Duration(minutes: 16));
      expect((await u.panggil('POST', '/v1/masuk', badan: {'kode': 'AGN01', 'sandi': '123456'})).$1, 200);
    });

    test('tanpa token atau token palsu ditolak', () async {
      expect((await u.panggil('GET', '/v1/sinkron/tarik')).$1, 401);
      expect((await u.panggil('GET', '/v1/sinkron/tarik', token: 'abc.def')).$1, 401);
    });

    test('token kedaluwarsa ditolak', () async {
      final t = await u.masuk('AGN01');
      u.jam = u.jam.add(const Duration(days: 31));
      expect((await u.panggil('GET', '/v1/sinkron/tarik', token: t)).$1, 401);
    });

    test('hash PIN tidak memuat PIN asli', () {
      final h = hashSandi('123456', iterasi: 1000);
      expect(h.contains('123456'), isFalse);
      expect(cocokSandi('123456', h), isTrue);
      expect(cocokSandi('654321', h), isFalse);
    });
  });

  group('Sinkronisasi (ADR 2, N2, N3)', () {
    test('kirim lalu tarik; identitas diambil dari token, bukan kiriman', () async {
      final t = await u.masuk('AGN01');
      final h = await u.kirim(t, [petani('p1'), beli('b1', 'p1')]);
      expect(h.map((e) => e.status), everyElement(StatusKirim.diterima));
      final (_, j) = await u.panggil('GET', '/v1/sinkron/tarik?sejak=0', token: t);
      final l = (j['rekaman']! as List).map((e) => Rekaman.fromJson(Map<String, Object?>.from(e as Map))).toList();
      expect(l.map((r) => r.id), ['p1', 'b1', 'slip-pembelian-b1']);
      expect(l.first.diubahOleh, 'u-AGN01');
      expect(j['seq_akhir'], 3);
    });

    test('pengiriman ulang catatan yang sama idempoten (tidak ganda)', () async {
      final t = await u.masuk('AGN01');
      await u.kirim(t, [petani('p1'), beli('b1', 'p1')]);
      final h = await u.kirim(t, [beli('b1', 'p1')]);
      expect(h.single.status, StatusKirim.diterima);
      expect(await u.simpan.semua(Entitas.pembelian), hasLength(1));
    });

    test('catatan transaksi tidak boleh diubah (append-only)', () async {
      final t = await u.masuk('AGN01');
      await u.kirim(t, [petani('p1'), beli('b1', 'p1')]);
      final h = await u.kirim(t, [beli('b1', 'p1', berat: 99)]);
      expect(h.single.status, StatusKirim.ditolak);
    });

    test('tarik hanya data kecamatan sendiri; pengurus melihat semua', () async {
      await u.kirim(await u.masuk('AGN01'), [petani('p1')]);
      await u.kirim(await u.masuk('AGN09'), [petani('p9', kec: 'K9')]);
      Future<List<Object?>> ids(String kode) async =>
          ((await u.panggil('GET', '/v1/sinkron/tarik?sejak=0', token: await u.masuk(kode))).$2['rekaman']! as List).map((e) => (e as Map)['id']).toList();
      expect(await ids('AGN01'), ['p1']);
      expect(await ids('PGR01'), ['p1', 'p9']);
    });

    test('tidak boleh mengirim data kecamatan lain', () async {
      final h = await u.kirim(await u.masuk('AGN01'), [petani('px', kec: 'K9')]);
      expect(h.single.status, StatusKirim.ditolak);
    });

    test('penarikan bertahap dengan batas', () async {
      final t = await u.masuk('AGN01');
      await u.kirim(t, [for (var i = 0; i < 5; i++) petani('p$i')]);
      final (_, j) = await u.panggil('GET', '/v1/sinkron/tarik?sejak=0&batas=2', token: t);
      expect(j['masih_ada'], isTrue);
      expect(j['seq_akhir'], 2);
    });
  });

  group('Izin per peran (N4)', () {
    test('keuangan tidak boleh mencatat pembelian', () async {
      final h = await u.kirim(await u.masuk('KEU01'), [beli('b1', 'p1')]);
      expect(h.single.status, StatusKirim.ditolak);
    });
    test('agen tidak boleh mencatat penerimaan gudang', () async {
      final t = await u.masuk('AGN01');
      await u.kirim(t, [petani('p1'), beli('b1', 'p1')]);
      final h = await u.kirim(t, [rek(Entitas.penerimaan, 'b1', {'berat_terima_kg': 10})]);
      expect(h.single.status, StatusKirim.ditolak);
    });
    test('data acuan tidak bisa dikirim klien', () async {
      final h = await u.kirim(await u.masuk('PGR01'), [rek(Entitas.gudang, 'g1', {'nama': 'x'})]);
      expect(h.single.status, StatusKirim.ditolak);
    });
  });

  group('Konflik data master (R1: data gudang menang)', () {
    test('agen mengubah versi lama setelah gudang mengubah: gudang menang', () async {
      final agen = await u.masuk('AGN01');
      final gudang = await u.masuk('GDG01');
      final h0 = await u.kirim(agen, [petani('p1', nama: 'Awal')]);
      final seq0 = h0.single.seq;
      await u.kirim(gudang, [petani('p1', nama: 'Versi gudang', dasar: seq0, pada: DateTime.utc(2027, 3, 1, 9))]);
      final h = await u.kirim(agen, [petani('p1', nama: 'Versi agen', dasar: seq0, pada: DateTime.utc(2027, 3, 1, 10))]);
      expect(h.single.status, StatusKirim.kalah);
      expect(h.single.pemenang!.data['nama'], 'Versi gudang');
      expect(await u.simpan.daftarKonflik(), hasLength(1));
    });

    test('dua agen: perubahan terakhir menang, versi kalah tetap tercatat', () async {
      final a1 = await u.masuk('AGN01');
      final a2 = await u.masuk('AGN02');
      final seq0 = (await u.kirim(a1, [petani('p1', nama: 'Awal')])).single.seq;
      await u.kirim(a1, [petani('p1', nama: 'A1', dasar: seq0, pada: DateTime.utc(2027, 3, 1, 7, 10))]);
      final h = await u.kirim(a2, [petani('p1', nama: 'A2', dasar: seq0, pada: DateTime.utc(2027, 3, 1, 7, 20))]);
      expect(h.single.status, StatusKirim.diterima);
      expect((await u.simpan.ambil(Entitas.petani, 'p1'))!.data['nama'], 'A2');
      expect(await u.simpan.daftarKonflik(), hasLength(1));
    });

    test('jam perangkat yang maju dibatasi ke jam server', () async {
      final a1 = await u.masuk('AGN01');
      final a2 = await u.masuk('AGN02');
      final seq0 = (await u.kirim(a1, [petani('p1', nama: 'Awal')])).single.seq;
      await u.kirim(a1, [petani('p1', nama: 'Masa depan', dasar: seq0, pada: DateTime.utc(2030))]);
      expect((await u.simpan.ambil(Entitas.petani, 'p1'))!.diubahPada, u.jam);
      await u.kirim(a2, [petani('p1', nama: 'Kemudian', dasar: seq0, pada: u.jam)]);
      expect((await u.simpan.ambil(Entitas.petani, 'p1'))!.data['nama'], 'Masa depan',
          reason: 'waktu sama: tersimpan dipertahankan');
    });
  });

  group('Aturan bisnis iterasi 1', () {
    test('petani tanpa persetujuan data ditolak (kebijakan data, N9)', () async {
      final h = await u.kirim(await u.masuk('AGN01'), [rek(Entitas.petani, 'p1', {'nama': 'X', 'persetujuan_data': false})]);
      expect(h.single.status, StatusKirim.ditolak);
    });

    test('pembelian dengan berat 0 ditolak', () async {
      final t = await u.masuk('AGN01');
      final h = await u.kirim(t, [petani('p1'), beli('b1', 'p1', berat: 0)]);
      expect(h.last.status, StatusKirim.ditolak);
    });

    test('agen tidak boleh membatalkan pembelian agen lain', () async {
      await u.kirim(await u.masuk('AGN01'), [petani('p1'), beli('b1', 'p1')]);
      final h = await u.kirim(await u.masuk('AGN02'), [rek(Entitas.pembatalan, 'b1', {'alasan': 'x'})]);
      expect(h.single.status, StatusKirim.ditolak);
    });

    test('pembatalan setelah diterima gudang ditolak, dan sebaliknya', () async {
      final agen = await u.masuk('AGN01');
      final gudang = await u.masuk('GDG01');
      await u.kirim(agen, [petani('p1'), beli('b1', 'p1'), beli('b2', 'p1')]);
      await u.kirim(gudang, [rek(Entitas.penerimaan, 'b1', {'berat_terima_kg': 10})]);
      expect((await u.kirim(agen, [rek(Entitas.pembatalan, 'b1', {'alasan': 'salah'})])).single.status, StatusKirim.ditolak);
      expect((await u.kirim(agen, [rek(Entitas.pembatalan, 'b2', {'alasan': 'salah'})])).single.status, StatusKirim.diterima);
      expect((await u.kirim(gudang, [rek(Entitas.penerimaan, 'b2', {'berat_terima_kg': 10})])).single.status, StatusKirim.ditolak);
    });
  });

  group('Laporan acceptance criteria iterasi 1', () {
    test('persentase tersinkron ≤ 24 jam dan durasi pencatatan', () async {
      final t = await u.masuk('AGN01');
      await u.kirim(t, [petani('p1')]);
      // Dicatat 2 jam lalu: dalam 24 jam.
      await u.kirim(t, [beli('b1', 'p1', pada: u.jam.subtract(const Duration(hours: 2)), durasi: 100)]);
      // Dicatat 3 hari lalu (perangkat lama offline): terlambat.
      await u.kirim(t, [beli('b2', 'p1', pada: u.jam.subtract(const Duration(days: 3)), durasi: 200)]);
      final (s, j) = await u.panggil('GET', '/v1/laporan/iterasi1', token: await u.masuk('PGR01'));
      expect(s, 200);
      final sinkron = j['sinkron_24_jam']! as Map;
      expect(sinkron['persen'], 50.0);
      expect(sinkron['terpenuhi'], isFalse);
      expect((j['durasi_catat_detik']! as Map)['persen_maks_3_menit'], 50.0);
    });

    test('agen tidak berhak melihat laporan', () async {
      expect((await u.panggil('GET', '/v1/laporan/iterasi1', token: await u.masuk('AGN01'))).$1, 403);
    });

    test('CSV pembelian untuk pencocokan nota memuat status batal', () async {
      final t = await u.masuk('AGN01');
      await u.kirim(t, [petani('p1'), beli('b1', 'p1'), rek(Entitas.pembatalan, 'b1', {'alasan': 'salah timbang, ulang'})]);
      final (s, j) = await u.panggil('GET', '/v1/laporan/pembelian.csv', token: await u.masuk('GDG01'));
      expect(s, 200);
      final baris = (j['teks']! as String).trim().split('\n');
      expect(baris, hasLength(2));
      expect(baris[1], contains('true'));
      expect(baris[1], contains('"salah timbang, ulang"'));
    });
  });

  group('Data acuan', () {
    test('isiAcuan memuat gudang, komoditas, dan akun tanpa menyimpan PIN asli', () async {
      final s = PenyimpananMemori();
      await isiAcuan(s, {
        'gudang': [{'id': 'g1', 'nama': 'G', 'kecamatan': 'K1'}],
        'komoditas': [{'id': 'cengkeh', 'nama': 'Cengkeh'}],
        'pengguna': [{'kode': 'a1', 'nama': 'A', 'peran': 'agen', 'kecamatan': 'K1'}],
      }, pinAwal: '112233');
      expect((await s.ambil(Entitas.komoditas, 'cengkeh'))!.kecamatan, kecamatanSemua);
      final p = await s.penggunaDariKode('A1');
      expect(p!.hashSandi.contains('112233'), isFalse);
    });
  });
}
