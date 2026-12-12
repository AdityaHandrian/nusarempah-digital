import 'package:nusarempah_protokol/protokol.dart';
import 'package:test/test.dart';

Rekaman r(Peran p, DateTime t, {int? seq, int? dasar}) => Rekaman(
      entitas: Entitas.petani,
      id: 'p1',
      data: const {'nama': 'x'},
      kecamatan: 'K1',
      diubahPada: t,
      diubahOleh: 'u',
      peran: p,
      seq: seq,
      seqDasar: dasar,
    );

void main() {
  final t0 = DateTime.utc(2027, 3, 1, 8);
  final t1 = t0.add(const Duration(hours: 1));

  group('Aturan konflik data master (R1: data gudang menang)', () {
    test('gudang menang atas agen walaupun perubahan agen lebih baru', () {
      expect(pilihPemenang(r(Peran.gudang, t0), r(Peran.agen, t1)), Pemenang.tersimpan);
      expect(pilihPemenang(r(Peran.agen, t1), r(Peran.gudang, t0)), Pemenang.masuk);
    });

    test('peran setara: waktu perubahan lebih akhir menang', () {
      expect(pilihPemenang(r(Peran.agen, t0), r(Peran.agen, t1)), Pemenang.masuk);
      expect(pilihPemenang(r(Peran.agen, t1), r(Peran.agen, t0)), Pemenang.tersimpan);
    });

    test('waktu sama dan peran sama: data tersimpan dipertahankan', () {
      expect(pilihPemenang(r(Peran.agen, t0), r(Peran.agen, t0)), Pemenang.tersimpan);
    });

    test('pengurus menang atas gudang', () {
      expect(pilihPemenang(r(Peran.gudang, t1), r(Peran.pengurus, t0)), Pemenang.masuk);
    });
  });

  group('Deteksi versi lama', () {
    test('seqDasar sama dengan seq tersimpan bukan konflik', () {
      expect(berbasisVersiLama(r(Peran.agen, t0, seq: 5), r(Peran.agen, t1, dasar: 5)), isFalse);
    });
    test('seqDasar lebih kecil adalah konflik', () {
      expect(berbasisVersiLama(r(Peran.agen, t0, seq: 7), r(Peran.agen, t1, dasar: 5)), isTrue);
    });
    test('tanpa seqDasar tetapi data sudah ada adalah konflik', () {
      expect(berbasisVersiLama(r(Peran.agen, t0, seq: 1), r(Peran.agen, t1)), isTrue);
    });
  });

  group('Izin kirim per peran (N4)', () {
    test('keuangan tidak boleh mencatat pembelian atau mengubah petani', () {
      expect(Entitas.cari(Entitas.pembelian)!.izinkan(Peran.keuangan), isFalse);
      expect(Entitas.cari(Entitas.petani)!.izinkan(Peran.keuangan), isFalse);
    });
    test('hanya gudang yang mencatat penerimaan, mutasi, dan opname', () {
      for (final e in [Entitas.penerimaan, Entitas.mutasiStok, Entitas.opname]) {
        expect(Entitas.cari(e)!.bolehKirim, {Peran.gudang});
      }
    });
    test('data acuan tidak bisa dikirim klien', () {
      expect(Entitas.cari(Entitas.gudang)!.bolehKirim, isEmpty);
    });
  });

  test('Rekaman bolak-balik JSON', () {
    final a = r(Peran.gudang, t0, seq: 3, dasar: 2);
    final b = Rekaman.fromJson(a.toJson());
    expect(b.toJson(), a.toJson());
  });
}
