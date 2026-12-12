import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/core/alamat_server.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/core/keamanan/penyimpanan_rahasia.dart';
import 'package:nusarempah_digital/core/konfigurasi.dart';
import 'package:nusarempah_digital/data/lokal/basis_data.dart';
import 'package:nusarempah_digital/data/sinkron/mesin_sinkron.dart';

/// Alamat server bisa diganti dari layar masuk untuk demo dengan laptop
/// (hotspot atau tunnel) tanpa membangun ulang APK.
void main() {
  group('validasi dan normalisasi', () {
    test('menerima http/https dengan host dan port', () {
      expect(AlamatServer.validasi('http://192.168.43.10:8080'), isNull);
      expect(AlamatServer.validasi('https://abc-def.trycloudflare.com/'), isNull);
      expect(AlamatServer.normalkan('  https://abc.trycloudflare.com//  '), 'https://abc.trycloudflare.com');
    });

    test('menolak isian kosong, skema lain, dan path', () {
      expect(AlamatServer.validasi(''), isNotNull);
      expect(AlamatServer.validasi('192.168.43.10:8080'), isNotNull);
      expect(AlamatServer.validasi('ftp://server'), isNotNull);
      expect(AlamatServer.validasi('http://server/v1'), isNotNull);
    });
  });

  test('alamat tersimpan didahulukan dari alamat bawaan build', () async {
    final r = PenyimpananRahasiaMemori();
    expect(await AlamatServer.muat(r), Konfigurasi.urlServer);
    await r.tulis(AlamatServer.kunci, 'http://10.0.0.2:8080');
    expect(await AlamatServer.muat(r), 'http://10.0.0.2:8080');
  });

  group('ganti server', () {
    late BasisData db;
    late PenyimpananRahasiaMemori r;
    setUp(() async {
      db = BasisData(NativeDatabase.memory());
      r = PenyimpananRahasiaMemori();
      await r.tulis('token', 'lama');
      await db.tulisMeta(MesinSinkron.kunciSeqTarik, '120');
      await db.into(db.tabelGudang).insert(TabelGudangCompanion.insert(id: 'g1', nama: 'Gudang', kecamatan: 'Pilot Maluku'));
    });
    tearDown(() => db.close());

    Future<String> ganti(String isian) =>
        AlamatServer.ganti(isian: isian, sekarang: 'http://127.0.0.1:8080', db: db, rahasia: r, kunciToken: 'token');

    test('menghapus data server lama, token, dan posisi sinkron', () async {
      expect(await ganti('http://192.168.43.10:8080/'), 'http://192.168.43.10:8080');
      expect(await db.bacaMeta(MesinSinkron.kunciSeqTarik), isNull);
      expect(await db.select(db.tabelGudang).get(), isEmpty);
      expect(await r.baca('token'), isNull);
      expect(await r.baca(AlamatServer.kunci), 'http://192.168.43.10:8080');
    });

    test('alamat sama tidak menghapus apa pun', () async {
      await ganti('http://127.0.0.1:8080/');
      expect(await db.bacaMeta(MesinSinkron.kunciSeqTarik), '120');
      expect(await r.baca('token'), 'lama');
    });

    test('ditolak jika masih ada data belum terkirim', () async {
      await db.into(db.tabelOutbox).insert(TabelOutboxCompanion.insert(
          entitas: 'pembelian', entitasId: 'b1', muatan: '{}', dibuatPada: DateTime.utc(2026, 12, 1), status: const Value('menunggu')));
      await expectLater(ganti('http://192.168.43.10:8080'), throwsA(isA<GalatPengguna>()));
      expect(await db.bacaMeta(MesinSinkron.kunciSeqTarik), '120');
      expect(await r.baca(AlamatServer.kunci), isNull);
    });

    test('isian tidak valid ditolak', () async {
      await expectLater(ganti('server-saya'), throwsA(isA<GalatValidasi>()));
    });
  });
}
