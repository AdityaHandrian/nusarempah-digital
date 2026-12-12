import 'dart:io';

import 'package:nusarempah_protokol/protokol.dart';
import 'package:nusarempah_server/server.dart';
import 'package:test/test.dart';

/// Kontrak penyimpanan server, dijalankan pada penyimpanan memori dan (jika
/// `NR_TEST_DATABASE_URL` diisi) pada PostgreSQL sungguhan, supaya keduanya
/// berperilaku sama. Contoh:
///   docker run -d --rm -e POSTGRES_PASSWORD=... -p 55432:5432 postgres:16-alpine
///   NR_TEST_DATABASE_URL=postgres://postgres:...@localhost:55432/postgres dart test
void main() {
  final urlPg = Platform.environment['NR_TEST_DATABASE_URL'];

  kontrak('memori', () async => PenyimpananMemori());
  kontrak(
    'postgres',
    () async {
      final s = await PenyimpananPostgres.buka(urlPg!, ssl: false);
      await s.kosongkanUntukUji();
      return s;
    },
    lewati: urlPg == null || urlPg.isEmpty ? 'NR_TEST_DATABASE_URL tidak diisi' : null,
  );
}

Rekaman rek(String entitas, String id, {String kec = 'K1', Map<String, Object?>? data, DateTime? pada}) => Rekaman(
      entitas: entitas,
      id: id,
      data: data ?? {'nama': id},
      kecamatan: kec,
      diubahPada: pada ?? DateTime.utc(2027, 3, 1, 8),
      diubahOleh: 'AGN01',
      peran: Peran.agen,
    );

void kontrak(String nama, Future<Penyimpanan> Function() buat, {String? lewati}) {
  group('kontrak penyimpanan ($nama)', skip: lewati, () {
    late Penyimpanan s;
    setUp(() async => s = await buat());
    tearDown(() => s.tutup());

    test('seq naik, upsert memberi seq baru, data JSON utuh', () async {
      final a = await s.transaksi((t) => t.simpan(rek(Entitas.petani, 'p1', data: {'nama': 'A', 'luas': 1.5, 'aktif': true})));
      final b = await s.transaksi((t) => t.simpan(rek(Entitas.petani, 'p2')));
      expect(b.seq, greaterThan(a.seq!));
      final a2 = await s.transaksi((t) => t.simpan(rek(Entitas.petani, 'p1', data: {'nama': 'A2'})));
      expect(a2.seq, greaterThan(b.seq!));
      final ambil = await s.transaksi((t) => t.ambil(Entitas.petani, 'p1'));
      expect(ambil!.data, {'nama': 'A2'});
      expect(ambil.diubahPada, DateTime.utc(2027, 3, 1, 8));
      expect((await s.semua(Entitas.petani)).length, 2);
    });

    test('tarik: kursor, kecamatan, rekaman umum, dan pengecualian', () async {
      await s.transaksi((t) async {
        await t.simpan(rek(Entitas.petani, 'k1', kec: 'K1'));
        await t.simpan(rek(Entitas.petani, 'k2', kec: 'K2'));
        await t.simpan(rek(Entitas.komoditas, 'cengkeh', kec: kecamatanSemua));
        await t.simpan(rek(Entitas.auditLog, 'a1', kec: 'K1'));
      });
      final k1 = await s.tarik(sejak: 0, kecamatan: 'K1', kecuali: {Entitas.auditLog});
      expect(k1.map((r) => r.id), ['k1', 'cengkeh']);
      final semua = await s.tarik(sejak: 0);
      expect(semua, hasLength(4));
      final lanjut = await s.tarik(sejak: semua[1].seq!);
      expect(lanjut.map((r) => r.id), ['cengkeh', 'a1']);
      expect(await s.tarik(sejak: 0, batas: 2), hasLength(2));
    });

    test('transaksi gagal dibatalkan seluruhnya', () async {
      await expectLater(
        s.transaksi((t) async {
          await t.simpan(rek(Entitas.petani, 'x1'));
          throw StateError('gagal di tengah');
        }),
        throwsStateError,
      );
      expect(await s.transaksi((t) => t.ambil(Entitas.petani, 'x1')), isNull);
      expect(await s.tarik(sejak: 0), isEmpty);
    });

    test('waktu terima server: sekarang, kecuali impor demo', () async {
      final sebelum = DateTime.now().toUtc().subtract(const Duration(minutes: 5));
      final biasa = await s.transaksi((t) => t.simpan(rek(Entitas.petani, 'w1')));
      expect(biasa.diterimaServer!.isAfter(sebelum), isTrue);
      final lampau = DateTime.utc(2027, 1, 2, 3, 4, 5);
      final impor = await s.transaksi((t) => t.simpan(rek(Entitas.petani, 'w2'), diterimaPada: lampau));
      expect(impor.diterimaServer, lampau);
    });

    test('konflik tercatat dan pengguna tersimpan', () async {
      final a = rek(Entitas.petani, 'c1', data: {'nama': 'kalah'});
      final b = rek(Entitas.petani, 'c1', data: {'nama': 'menang'});
      await s.transaksi((t) => t.catatKonflik(kalah: a, pemenang: b));
      expect(await s.daftarKonflik(), hasLength(1));

      final p = Pengguna(id: 'u-1', kode: 'AGN01', nama: 'Agen', peran: Peran.agen, kecamatan: 'K1', hashSandi: hashSandi('111111', iterasi: 1000));
      await s.simpanPengguna(p);
      await s.simpanPengguna(p.salin(gagalBeruntun: 3));
      final dibaca = await s.penggunaDariKode('AGN01');
      expect(dibaca!.gagalBeruntun, 3);
      expect(dibaca.peran, Peran.agen);
      expect(await s.semuaPengguna(), hasLength(1));
    });

    test('foto: simpan, ambil, dan tidak tertimpa', () async {
      expect(await s.ambilFoto('f1'), isNull);
      await s.simpanFoto('f1', [1, 2, 3, 255]);
      await s.simpanFoto('f1', [9]);
      expect(await s.ambilFoto('f1'), [1, 2, 3, 255]);
    });

    test('data demo terisi dan laporan iterasi 1 terhitung', () async {
      final r = await isiDataDemo(s, pin: '135790', iterasiPin: 1000);
      expect(r!.pembelian, greaterThan(300));
      final lap = await Laporan(s).iterasi1();
      expect(((lap['sinkron_24_jam']! as Map)['persen']! as num), inInclusiveRange(90, 99.9));
      expect(await isiDataDemo(s, pin: '135790', iterasiPin: 1000), isNull);
    });
  });
}
