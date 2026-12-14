import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:nusarempah_digital/core/format.dart';
import 'package:nusarempah_digital/core/galat.dart';
import 'package:nusarempah_digital/fitur/autentikasi/domain/pengguna.dart';
import 'package:nusarempah_digital/fitur/dasbor/layanan_dasbor.dart';
import 'package:nusarempah_digital/fitur/ketertelusuran/domain/ketertelusuran.dart';
import 'package:nusarempah_digital/fitur/ketertelusuran/presentasi/label_batch.dart';
import 'package:nusarempah_digital/fitur/ketertelusuran/presentasi/surat_jalan.dart';
import 'package:nusarempah_protokol/protokol.dart';

void main() {
  setUpAll(() async {
    Intl.defaultLocale = 'id_ID';
    await initializeDateFormatting('id_ID');
  });

  final kirim = DateTime.utc(2027, 3, 1);
  Batch batch(String id, double kg) => Batch(
        id: id,
        kode: 'B-GDG01-270301-00${id.substring(1)}',
        komoditas: 'cengkeh',
        namaKomoditas: 'Cengkeh',
        grade: 'A',
        beratKg: kg,
        jumlahTransaksi: 2,
        kecamatan: 'K1',
        dibentukPada: kirim,
      );
  final p = Pengiriman(
    id: 'k1',
    noSuratJalan: 'SJ-GDG01-270301-001',
    pembeli: 'PT Uji',
    beratKg: 60,
    dikirimPada: kirim,
    batch: [batch('b1', 40), batch('b2', 20)],
    kecamatan: 'K1',
  );

  group('validasiHasilPembeli (F8, sama dengan aturan server)', () {
    void cek(List<ItemHasil> item, {DateTime? tanggal}) => validasiHasilPembeli(p, tanggal ?? kirim.add(const Duration(days: 2)), item, kirim.add(const Duration(days: 3)));

    test('hasil lengkap dan wajar diterima', () {
      cek([
        const ItemHasil(batchId: 'b1', diterimaKg: 38, ditolakKg: 2, turunKelasKg: 0, alasan: [AlasanTolak.kadarAir]),
        const ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
      ]);
    });

    test('setiap batch wajib diisi, alasan wajib bila ada tolakan, "lainnya" butuh keterangan', () {
      expect(() => cek([const ItemHasil(batchId: 'b1', diterimaKg: 40, ditolakKg: 0, turunKelasKg: 0)]), throwsA(isA<GalatValidasi>()));
      expect(
        () => cek([
          const ItemHasil(batchId: 'b1', diterimaKg: 38, ditolakKg: 2, turunKelasKg: 0),
          const ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
        ]),
        throwsA(isA<GalatValidasi>().having((g) => g.kolom, 'kolom', 'b1')),
      );
      expect(
        () => cek([
          const ItemHasil(batchId: 'b1', diterimaKg: 39, ditolakKg: 0, turunKelasKg: 1, alasan: [AlasanTolak.lainnya]),
          const ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
        ]),
        throwsA(isA<GalatValidasi>()),
      );
    });

    test('berat melebihi kiriman (lebih dari 2%) dan tanggal sebelum kirim ditolak', () {
      expect(
        () => cek([
          const ItemHasil(batchId: 'b1', diterimaKg: 40.8, ditolakKg: 0, turunKelasKg: 0),
          const ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
        ]),
        returnsNormally,
        reason: 'toleransi timbangan 2%',
      );
      expect(
        () => cek([
          const ItemHasil(batchId: 'b1', diterimaKg: 41.5, ditolakKg: 0, turunKelasKg: 0),
          const ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
        ]),
        throwsA(isA<GalatValidasi>()),
      );
      expect(
        () => cek([
          const ItemHasil(batchId: 'b1', diterimaKg: 40, ditolakKg: 0, turunKelasKg: 0),
          const ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
        ], tanggal: kirim.subtract(const Duration(days: 3))),
        throwsA(isA<GalatValidasi>()),
      );
    });

    test('persen tolak pengiriman = (ditolak + turun kelas) / dikirim', () {
      final h = HasilPembeli(tanggalTerima: kirim, item: const [
        ItemHasil(batchId: 'b1', diterimaKg: 37, ditolakKg: 2, turunKelasKg: 1, alasan: [AlasanTolak.ukuran]),
        ItemHasil(batchId: 'b2', diterimaKg: 20, ditolakKg: 0, turunKelasKg: 0),
      ]);
      final k = Pengiriman(
          id: p.id, noSuratJalan: p.noSuratJalan, pembeli: p.pembeli, beratKg: 60, dikirimPada: kirim, batch: p.batch, kecamatan: 'K1', hasil: h);
      expect(k.persenTolak, 5);
      expect(ItemHasil.fromJson(h.item.first.toJson()).alasan, [AlasanTolak.ukuran]);
    });
  });

  test('Format.angkaIsian dibaca kembali tanpa salah ribuan', () {
    for (final v in [1250.5, 43.5, 24.0, 2000.0]) {
      expect(Format.bacaAngka(Format.angkaIsian(v)), v);
    }
  });

  test('N9: label batch PDF terbentuk dan QR hanya berisi kode batch', () async {
    final b = batch('b1', 40);
    expect(b.isiQr, 'nusarempah:batch:${b.kode}');
    final pdf = await buatLabelBatch(b);
    expect(String.fromCharCodes(pdf.take(5)), '%PDF-');
  });

  test('UC-18: surat jalan PDF terbentuk untuk pengiriman', () async {
    final k = Pengiriman(
      id: 'k1',
      noSuratJalan: 'SJ-GDG01-270301-001',
      pembeli: 'PT Contoh Rempah',
      tujuan: 'Surabaya',
      beratKg: 60,
      dikirimPada: kirim,
      batch: [batch('b1', 40), batch('b2', 20)],
      kecamatan: 'K1',
    );
    final pdf = await buatSuratJalan(k);
    expect(String.fromCharCodes(pdf.take(5)), '%PDF-');
  });

  test('N4: hak iterasi 3 dan ekspor per peran', () {
    expect(HakAkses.kelolaBatch(Peran.gudang), isTrue);
    expect(HakAkses.kelolaBatch(Peran.agen), isFalse);
    expect(HakAkses.kelolaBatch(Peran.pengurus), isFalse);
    expect(HakAkses.catatUjiTelusur(Peran.pengurus), isTrue);
    expect(HakAkses.lihatDasbor(Peran.gudang), isFalse);
    expect(JenisEkspor.audit.boleh(Peran.keuangan), isFalse);
    expect(JenisEkspor.audit.boleh(Peran.pengurus), isTrue);
    expect(JenisEkspor.values.where((j) => j.boleh(Peran.agen)), isEmpty);
  });
}
