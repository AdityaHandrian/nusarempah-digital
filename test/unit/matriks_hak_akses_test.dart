import 'package:flutter_test/flutter_test.dart';
import 'package:nusarempah_digital/fitur/autentikasi/domain/pengguna.dart';
import 'package:nusarempah_digital/fitur/dasbor/layanan_dasbor.dart';
import 'package:nusarempah_protokol/protokol.dart';

/// Uji telusur hak akses: aplikasi harus sama dengan matriks hak akses di
/// Rancangan Sistem Bab 8.4 (N4). J = menjalankan, L = hanya melihat,
/// - = tidak ada akses. Jika test ini gagal, rancangan atau kode berubah
/// sendiri-sendiri; ubah rancangan lebih dulu lewat permintaan perubahan.
void main() {
  const a = Peran.agen, g = Peran.gudang, k = Peran.keuangan, p = Peran.pengurus;

  // Tingkat akses aplikasi per use case, dihitung dari HakAkses.
  final aktual = <String, String Function(Peran)>{
    'UC-02': (x) => HakAkses.kelolaPetani(x) ? 'J' : 'L',
    'UC-03': (x) => HakAkses.catatPembelian(x) ? 'J' : (HakAkses.lihatRiwayatPembelian(x) ? 'L' : '-'),
    'UC-04': (x) => Entitas.cari(Entitas.pembatalan)!.izinkan(x) ? 'J' : '-',
    'UC-05': (x) => HakAkses.kelolaGudang(x) ? 'J' : '-',
    'UC-06': (x) => HakAkses.kelolaGudang(x) ? 'J' : (HakAkses.lihatStok(x) ? 'L' : '-'),
    'UC-07': (x) => HakAkses.kelolaGudang(x) ? 'J' : '-',
    'UC-09': (x) => HakAkses.kelolaAkun(x) ? 'J' : '-',
    'UC-10': (x) => HakAkses.kelolaHarga(x) ? 'J' : 'L',
    'UC-11': (x) => HakAkses.kelolaStandarGrade(x) ? 'J' : 'L',
    'UC-12': (x) => HakAkses.catatUjiSilang(x) ? 'J' : (HakAkses.lihatUjiSilang(x) ? 'L' : '-'),
    'UC-13': (x) => HakAkses.lihatSlip(x) ? 'L' : '-',
    'UC-14': (x) => HakAkses.prosesPembayaran(x) ? 'J' : '-',
    'UC-15': (x) => HakAkses.lihatLaporan(x) ? 'L' : '-',
    'UC-16': (x) => HakAkses.kelolaBatch(x) ? 'J' : (HakAkses.telusuriBatch(x) ? 'L' : '-'),
    'UC-17': (x) => HakAkses.telusuriBatch(x) ? 'J' : '-',
    'UC-18': (x) => HakAkses.kirimBatch(x) ? 'J' : (HakAkses.lihatPengiriman(x) ? 'L' : '-'),
    'UC-19': (x) => HakAkses.catatHasilPembeli(x) ? 'J' : (HakAkses.lihatPengiriman(x) ? 'L' : '-'),
    'UC-20': (x) => HakAkses.catatUjiTelusur(x) ? 'J' : '-',
    'UC-21': (x) => HakAkses.lihatDasbor(x) ? 'J' : '-',
    'UC-22': (x) => HakAkses.ekspor(x) ? 'J' : '-',
  };

  // Matriks Rancangan Sistem Bab 8.4, urutan kolom: agen, gudang, keuangan, pengurus.
  const rancangan = <String, List<String>>{
    'UC-02': ['J', 'J', 'L', 'J'],
    'UC-03': ['J', 'J', 'L', 'L'],
    'UC-04': ['J', 'J', '-', '-'],
    'UC-05': ['-', 'J', '-', '-'],
    'UC-06': ['-', 'J', 'L', 'L'],
    'UC-07': ['-', 'J', '-', '-'],
    'UC-09': ['-', '-', '-', 'J'],
    'UC-10': ['L', 'L', 'L', 'J'],
    'UC-11': ['L', 'L', 'L', 'J'],
    'UC-12': ['-', 'J', 'L', 'J'],
    'UC-13': ['-', '-', 'L', 'L'],
    'UC-14': ['-', '-', 'J', '-'],
    'UC-15': ['-', 'L', 'L', 'L'],
    'UC-16': ['-', 'J', 'L', 'L'],
    'UC-17': ['-', 'J', 'J', 'J'],
    'UC-18': ['-', 'J', 'L', 'L'],
    'UC-19': ['-', 'J', 'L', 'J'],
    'UC-20': ['-', 'J', '-', 'J'],
    'UC-21': ['-', '-', 'J', 'J'],
    'UC-22': ['-', 'J', 'J', 'J'],
  };

  for (final e in rancangan.entries) {
    test('${e.key} sesuai matriks hak akses Rancangan Sistem', () {
      expect([for (final x in [a, g, k, p]) aktual[e.key]!(x)], e.value);
    });
  }

  test('Laporan audit hanya untuk pengurus (UC-22)', () {
    expect(JenisEkspor.audit.boleh(Peran.pengurus), isTrue);
    for (final x in [a, g, k]) {
      expect(JenisEkspor.audit.boleh(x), isFalse);
    }
  });
}
