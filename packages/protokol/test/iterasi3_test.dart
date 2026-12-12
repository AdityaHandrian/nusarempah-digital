import 'package:nusarempah_protokol/protokol.dart';
import 'package:test/test.dart';

void main() {
  group('QR batch (F11, N9)', () {
    test('isi QR hanya kode batch dan bisa dibaca kembali', () {
      final isi = QrBatch.isi('B-GDG01-261212-001');
      expect(isi, 'nusarempah:batch:B-GDG01-261212-001');
      expect(QrBatch.kodeDari(isi), 'B-GDG01-261212-001');
    });
    test('kode diketik manual (huruf kecil, spasi) tetap dikenali', () {
      expect(QrBatch.kodeDari('  b-gdg01-261212-001 '), 'B-GDG01-261212-001');
    });
    test('QR lain ditolak', () {
      expect(QrBatch.kodeDari('https://contoh.id'), isNull);
      expect(QrBatch.kodeDari('nusarempah:batch:AGN01-261212-001'), isNull);
    });
  });

  group('Indikator MOV (Soal 1c)', () {
    test('tujuh indikator dengan target 6 bulan sesuai dokumen', () {
      expect(IndikatorMov.values, hasLength(7));
      expect(IndikatorMov.selisihStok.target6, 5);
      expect(IndikatorMov.waktuBayar.target6, 5);
      expect(IndikatorMov.penolakanMutu.target6, 10);
      expect(IndikatorMov.cakupanTransaksi.target6, 80);
      expect(IndikatorMov.ketertelusuran.target6, 90);
      expect(IndikatorMov.transparansiHarga.target6, 75);
      expect(IndikatorMov.biayaPerTransaksi.target6, 100);
    });
    test('arah target: paling banyak vs minimal', () {
      expect(IndikatorMov.selisihStok.memenuhi(5, 5), isTrue);
      expect(IndikatorMov.selisihStok.memenuhi(5.1, 5), isFalse);
      expect(IndikatorMov.ketertelusuran.memenuhi(89.9, 90), isFalse);
    });
    test('input biaya diisi keuangan, survei dan jumlah nota diisi pengurus (N4)', () {
      for (final j in JenisInput.komponenBiaya) {
        expect(j.pengisi, Peran.keuangan);
      }
      expect(JenisInput.surveiTransparansi.pengisi, Peran.pengurus);
      expect(JenisInput.totalTransaksiPilot.pengisi, Peran.pengurus);
    });
  });

  test('entitas iterasi 3: hak kirim per peran', () {
    expect(Entitas.cari(Entitas.batch)!.izinkan(Peran.gudang), isTrue);
    expect(Entitas.cari(Entitas.batch)!.izinkan(Peran.agen), isFalse);
    expect(Entitas.cari(Entitas.pengiriman)!.izinkan(Peran.pengurus), isFalse);
    expect(Entitas.cari(Entitas.hasilPembeli)!.izinkan(Peran.pengurus), isTrue);
    expect(Entitas.cari(Entitas.inputIndikator)!.izinkan(Peran.keuangan), isFalse);
    expect(Entitas.tidakDitarik, containsAll([Entitas.inputIndikator, Entitas.indeksUnik]));
  });
}
