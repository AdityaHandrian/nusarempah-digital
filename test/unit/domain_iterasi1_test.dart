import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:nusarempah_digital/core/format.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/core/keamanan/penyandi.dart';
import 'package:nusarempah_digital/core/keamanan/penyimpanan_rahasia.dart';
import 'package:nusarempah_digital/fitur/pembelian/domain/pembelian.dart';
import 'package:nusarempah_digital/fitur/petani/domain/petani.dart';
import 'package:nusarempah_digital/fitur/stok/domain/stok.dart';

Matcher galatKolom(String kolom) => throwsA(isA<GalatValidasi>().having((g) => g.kolom, 'kolom', kolom));

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  group('Validasi petani (F1, Quality plan data)', () {
    DraftPetani d({String nama = 'Ibu Halijah', String desa = 'Hila', String? nik, String? telp, bool setuju = true}) =>
        DraftPetani(nama: nama, desa: desa, nik: nik, telepon: telp, persetujuanData: setuju);

    test('isian minimal sah', () => expect(d().validasi, returnsNormally));
    test('nama wajib', () => expect(d(nama: ' ').validasi, galatKolom('nama')));
    test('desa wajib', () => expect(d(desa: '').validasi, galatKolom('desa')));
    test('NIK harus 16 angka', () {
      expect(d(nik: '123').validasi, galatKolom('nik'));
      expect(d(nik: '8101234567890001').validasi, returnsNormally);
    });
    test('nomor HP Indonesia', () {
      expect(d(telp: '12345').validasi, galatKolom('telepon'));
      expect(d(telp: '0812-3456-7890').validasi, returnsNormally);
      expect(d(telp: '+6281234567890').validasi, returnsNormally);
    });
    test('kebijakan data wajib disetujui sebelum registrasi (Soal 3d, N9)', () => expect(d(setuju: false).validasi, galatKolom('persetujuan')));
  });

  group('Validasi lahan', () {
    test('luas 0–100 ha dan komoditas wajib', () {
      expect(const DraftLahan(petaniId: 'p', nama: 'Kebun 1', desa: 'Hila', luasHa: 0, komoditas: 'cengkeh').validasi, galatKolom('luas'));
      expect(const DraftLahan(petaniId: 'p', nama: 'Kebun 1', desa: 'Hila', luasHa: 1, komoditas: null).validasi, galatKolom('komoditas'));
      expect(const DraftLahan(petaniId: 'p', nama: 'Kebun 1', desa: 'Hila', luasHa: 1.5, komoditas: 'pala').validasi, returnsNormally);
    });
  });

  group('Pencatatan pembelian (F2)', () {
    const cengkeh = Komoditas(id: 'cengkeh', nama: 'Cengkeh', beratMinKg: 0.5, beratMaksKg: 2000, hargaMin: 20000, hargaMaks: 300000);
    DraftPembelian d({double? kotor = 50, double pot = 0, int? harga = 100000, String? petani = 'p1', String? grade = 'A', List<int>? foto = const [1]}) =>
        DraftPembelian(
            petaniId: petani,
            komoditasId: 'cengkeh',
            beratKotorKg: kotor,
            potonganKg: pot,
            hargaPerKg: harga,
            hargaId: harga == null ? null : 'h1',
            grade: grade,
            fotoSampel: foto,
            durasiCatat: Duration.zero);

    test('berat bersih dan total dihitung', () {
      final x = d(kotor: 50.4, pot: 0.9, harga: 98500);
      expect(x.beratBersihKg, 49.5);
      expect(x.totalRp, 4875750);
    });
    test('petani wajib', () => expect(() => d(petani: null).validasi(cengkeh), galatKolom('petani')));
    test('komoditas wajib', () => expect(() => d().validasi(null), galatKolom('komoditas')));
    test('berat di luar rentang komoditas ditolak (validasi rentang berat)', () {
      expect(() => d(kotor: 0.2).validasi(cengkeh), galatKolom('berat'));
      expect(() => d(kotor: 2500).validasi(cengkeh), galatKolom('berat'));
    });
    test('potongan tidak boleh ≥ berat', () => expect(() => d(kotor: 10, pot: 10).validasi(cengkeh), galatKolom('potongan')));
    test('harga di luar batas wajar ditolak (validasi harga)', () {
      expect(() => d(harga: 5000).validasi(cengkeh), galatKolom('harga'));
      expect(() => d(harga: null).validasi(cengkeh), galatKolom('harga'));
      expect(() => d().validasi(cengkeh), returnsNormally);
    });
    test('iterasi 2: grade wajib (F7) dan foto sampel wajib (R5)', () {
      expect(() => d(grade: null).validasi(cengkeh), galatKolom('grade'));
      expect(() => d(foto: null).validasi(cengkeh), galatKolom('foto'));
      expect(() => d(foto: const []).validasi(cengkeh), galatKolom('foto'));
    });
  });

  group('Stok gudang (F3, F4)', () {
    test('timbang ulang: selisih > 2% perlu diperiksa (R6)', () {
      expect(HasilTimbangUlang(beratNotaKg: 100, beratTerimaKg: 98).perluDiperiksa, isFalse);
      expect(HasilTimbangUlang(beratNotaKg: 100, beratTerimaKg: 97.9).perluDiperiksa, isTrue);
      expect(HasilTimbangUlang(beratNotaKg: 100, beratTerimaKg: 103).selisihPersen, -3);
    });
    test('opname: selisih stok = |sistem − fisik| / sistem (indikator MOV)', () {
      final o = HasilOpname(beratSistemKg: 1000, beratFisikKg: 960);
      expect(o.selisihKg, 40);
      expect(o.selisihPersen, 4);
      expect(o.memenuhiTargetMov, isTrue);
      expect(HasilOpname(beratSistemKg: 1000, beratFisikKg: 880).memenuhiTargetMov, isFalse);
      expect(HasilOpname(beratSistemKg: 0, beratFisikKg: 0).selisihPersen, 0);
    });
  });

  group('Format Indonesia (N7)', () {
    test('membaca angka dengan koma atau titik', () {
      expect(Format.bacaAngka('12,5'), 12.5);
      expect(Format.bacaAngka('1.250,75'), 1250.75);
      expect(Format.bacaAngka('12.5'), 12.5);
      expect(Format.bacaAngka(''), isNull);
      expect(Format.bacaAngka('abc'), isNull);
    });
    test('rupiah dan kg', () {
      expect(Format.rupiah(1250000), 'Rp1.250.000');
      expect(Format.kg(12.5), '12,5 kg');
    });
    test('penyamaran NIK (N9)', () => expect(Format.samarkan('8101234567890001'), '••••••••••••0001'));
  });

  group('Keamanan data (N9)', () {
    test('penyandi: enkripsi bolak-balik, hasil acak, indeks stabil', () async {
      final r = PenyimpananRahasiaMemori();
      final p = await PenyandiData.muat(r);
      final a = await p.sandikan('8101234567890001');
      final b = await p.sandikan('8101234567890001');
      expect(a, isNot(b));
      expect(a!.contains('8101234567890001'), isFalse);
      expect(await p.buka(a), '8101234567890001');
      expect(await p.indeks('8101234567890001'), await p.indeks(' 8101234567890001 '));
      // Kunci tersimpan dan dipakai ulang saat aplikasi dibuka lagi.
      final p2 = await PenyandiData.muat(r);
      expect(await p2.buka(a), '8101234567890001');
    });
    test('hash PIN tidak memuat PIN dan hanya cocok dengan PIN benar', () async {
      final h = await HashPin.buat('246810', iterasi: 500);
      expect(h.contains('246810'), isFalse);
      expect(await HashPin.cocok('246810', h), isTrue);
      expect(await HashPin.cocok('246811', h), isFalse);
    });
  });
}
