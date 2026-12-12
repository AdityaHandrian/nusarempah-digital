import 'package:nusarempah_protokol/protokol.dart';
import 'package:test/test.dart';

void main() {
  group('status bayar (F5)', () {
    test('status dari fakta', () {
      expect(statusBayarSaatIni(dibatalkan: true, diterima: true, peristiwaTerakhir: 'dibayar'), StatusBayar.batal);
      expect(statusBayarSaatIni(dibatalkan: false, diterima: false), StatusBayar.belumDiterima);
      expect(statusBayarSaatIni(dibatalkan: false, diterima: true), StatusBayar.menunggu);
      expect(statusBayarSaatIni(dibatalkan: false, diterima: true, peristiwaTerakhir: 'diekspor'), StatusBayar.diekspor);
    });

    test('peralihan sah mengikuti alur keuangan', () {
      expect(StatusBayar.menunggu.bolehMenjadi(StatusBayar.disetujui), isTrue);
      expect(StatusBayar.belumDiterima.bolehMenjadi(StatusBayar.disetujui), isFalse);
      expect(StatusBayar.disetujui.bolehMenjadi(StatusBayar.diekspor), isTrue);
      expect(StatusBayar.menunggu.bolehMenjadi(StatusBayar.diekspor), isFalse);
      expect(StatusBayar.diekspor.bolehMenjadi(StatusBayar.dibayar), isTrue);
      expect(StatusBayar.dibayar.bolehMenjadi(StatusBayar.disetujui), isFalse);
      expect(StatusBayar.gagal.bolehMenjadi(StatusBayar.disetujui), isTrue);
      expect(StatusBayar.batal.bolehMenjadi(StatusBayar.disetujui), isFalse);
    });
  });

  group('slip (F10, F13)', () {
    test('slip pembelian memuat grade, harga per kg, dan total', () {
      final t = IsiSlip.pembelian(
        noNota: 'AGN01-270301-001',
        namaPetani: 'Yance',
        pada: DateTime.utc(2027, 3, 1, 1, 30),
        komoditas: 'Cengkeh',
        grade: 'A',
        beratKg: 52.5,
        hargaPerKg: 105000,
        totalRp: 5512500,
        agen: 'AGN01',
      );
      expect(t, contains('mutu A'));
      expect(t, contains('52,5 kg'));
      expect(t, contains('Rp105.000/kg'));
      expect(t, contains('Rp5.512.500'));
      expect(t, contains('01/03/2027 09:30'));
      expect(t.length, lessThan(400));
    });

    test('nomor disamarkan dan divalidasi', () {
      expect(IsiSlip.samarkanNomor('081234567890'), '0812****890');
      expect(IsiSlip.nomorValid('0812-3456-7890'), isTrue);
      expect(IsiSlip.nomorValid('+6281234567890'), isTrue);
      expect(IsiSlip.nomorValid('12345'), isFalse);
      expect(IsiSlip.nomorValid(null), isFalse);
    });
  });
}
