import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/core/keamanan/penyimpanan_rahasia.dart';
import 'package:nusarempah_digital/data/jarak_jauh/klien_api.dart';
import 'package:nusarempah_digital/fitur/autentikasi/data/repositori_autentikasi_impl.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../pendukung.dart';

void main() {
  late JamUji jam;
  late ServerUji server;
  late PenyimpananRahasiaMemori rahasia;
  late RepositoriAutentikasiImpl auth;

  setUp(() async {
    jam = JamUji();
    server = ServerUji(jam);
    await server.siapkan();
    rahasia = PenyimpananRahasiaMemori();
    final api = KlienApi(urlDasar: 'http://server.uji', http: server.klien(), token: () => rahasia.baca('token'));
    auth = RepositoriAutentikasiImpl(api: api, rahasia: rahasia, jam: jam.call, iterasiPin: 500);
  });

  Matcher galat(String isi) => throwsA(isA<GalatPengguna>().having((g) => g.pesan, 'pesan', contains(isi)));

  test('masuk online menyimpan sesi, token, dan hash PIN (bukan PIN)', () async {
    final p = await auth.masuk('agn01', pinUji);
    expect(p.peran, Peran.agen);
    expect(p.kecamatan, 'K1');
    expect((await auth.sesiTersimpan())!.kode, 'AGN01');
    expect(rahasia.isi.values.any((v) => v.contains(pinUji)), isFalse);
  });

  test('PIN salah online ditolak', () => expect(auth.masuk('AGN01', '000000'), galat('PIN salah')));

  test('format PIN divalidasi sebelum dikirim', () {
    expect(auth.masuk('AGN01', '12'), throwsA(isA<GalatValidasi>()));
    expect(auth.masuk('', pinUji), throwsA(isA<GalatValidasi>()));
  });

  test('masuk pertama kali tanpa sinyal tidak bisa', () {
    server.putus = true;
    expect(auth.masuk('AGN01', pinUji), galat('pertama kali'));
  });

  test('N1: setelah pernah online, bisa masuk offline sampai 14 hari', () async {
    await auth.masuk('AGN01', pinUji);
    await auth.keluar();
    server.putus = true;
    jam.maju(const Duration(days: 7));
    expect((await auth.masuk('AGN01', pinUji)).kode, 'AGN01');
    jam.maju(const Duration(days: 8));
    await expectLater(auth.masuk('AGN01', pinUji), galat('14 hari'));
  });

  test('N9: lima kali PIN salah offline mewajibkan masuk online', () async {
    await auth.masuk('AGN01', pinUji);
    server.putus = true;
    for (var i = 0; i < 5; i++) {
      await expectLater(auth.masuk('AGN01', '999999'), galat('PIN salah'));
    }
    await expectLater(auth.masuk('AGN01', pinUji), galat('terlalu banyak'));
    server.putus = false;
    expect((await auth.masuk('AGN01', pinUji)).kode, 'AGN01');
  });

  test('keluar menghapus sesi tetapi ID perangkat tetap', () async {
    final id = await auth.perangkatId();
    await auth.masuk('AGN01', pinUji);
    await auth.keluar();
    expect(await auth.sesiTersimpan(), isNull);
    expect(await auth.perangkatId(), id);
  });
}
