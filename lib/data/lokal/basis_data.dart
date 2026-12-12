import 'package:drift/drift.dart';

part 'basis_data.g.dart';

/// Kolom umum data yang disinkronkan.
mixin KolomSinkron on Table {
  TextColumn get kecamatan => text()();
  DateTimeColumn get diubahPada => dateTime()();
  TextColumn get diubahOleh => text()();

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  IntColumn get seqServer => integer().nullable()();
}

// ---------------------------------------------------------------------------
// Data acuan (dikelola server)
// ---------------------------------------------------------------------------

@DataClassName('BarisGudang')
class TabelGudang extends Table {
  @override
  String get tableName => 'gudang';
  TextColumn get id => text()();
  TextColumn get nama => text()();
  TextColumn get kecamatan => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisKomoditas')
class TabelKomoditas extends Table {
  @override
  String get tableName => 'komoditas';
  TextColumn get id => text()();
  TextColumn get nama => text()();
  RealColumn get beratMinKg => real().withDefault(const Constant(0.1))();
  RealColumn get beratMaksKg => real().withDefault(const Constant(5000))();
  IntColumn get hargaMin => integer().withDefault(const Constant(0))();
  IntColumn get hargaMaks => integer().withDefault(const Constant(10000000))();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// F1 Registrasi petani dan lahan
// ---------------------------------------------------------------------------

@DataClassName('BarisPetani')
class TabelPetani extends Table with KolomSinkron {
  @override
  String get tableName => 'petani';
  TextColumn get id => text()();
  TextColumn get kode => text()();
  TextColumn get nama => text()();

  /// NIK terenkripsi AES-GCM (N9).
  TextColumn get nikSandi => text().nullable()();

  /// HMAC NIK untuk deteksi ganda tanpa menyimpan NIK asli.
  TextColumn get nikIndeks => text().nullable()();
  TextColumn get teleponSandi => text().nullable()();

  /// Rekening untuk transfer pembayaran (F5, F6). Nomor rekening terenkripsi.
  TextColumn get bank => text().nullable()();
  TextColumn get rekeningSandi => text().nullable()();
  TextColumn get namaRekening => text().nullable()();
  TextColumn get desa => text()();
  TextColumn get kelompokTani => text().nullable()();
  BoolColumn get persetujuanData => boolean()();
  DateTimeColumn get persetujuanPada => dateTime().nullable()();
  BoolColumn get aktif => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisLahan')
class TabelLahan extends Table with KolomSinkron {
  @override
  String get tableName => 'lahan';
  TextColumn get id => text()();
  TextColumn get petaniId => text()();
  TextColumn get nama => text()();
  TextColumn get desa => text()();
  RealColumn get luasHa => real()();
  TextColumn get komoditas => text()();
  IntColumn get jumlahPohon => integer().nullable()();
  BoolColumn get aktif => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// F2 Pencatatan pembelian dan hasil timbang (append-only)
// ---------------------------------------------------------------------------

@DataClassName('BarisPembelian')
class TabelPembelian extends Table with KolomSinkron {
  @override
  String get tableName => 'pembelian';
  TextColumn get id => text()();
  TextColumn get noNota => text()();

  /// Nomor nota kertas selama uji paralel (AC iterasi 1: ≥ 98% cocok).
  TextColumn get noNotaKertas => text().nullable()();
  TextColumn get petaniId => text()();
  TextColumn get petaniKode => text()();
  TextColumn get petaniNama => text()();
  TextColumn get lahanId => text().nullable()();
  TextColumn get desa => text()();
  TextColumn get komoditas => text()();
  TextColumn get gudangId => text()();
  RealColumn get beratKotorKg => real()();
  RealColumn get potonganKg => real()();
  RealColumn get beratBersihKg => real()();
  IntColumn get hargaPerKg => integer()();
  IntColumn get totalRp => integer()();

  /// Grade sesuai standar grading (F7) dan harga yang dirujuk dari tabel
  /// harga (F13). Null untuk pembelian iterasi 1.
  TextColumn get grade => text().nullable()();
  TextColumn get hargaId => text().nullable()();
  TextColumn get fotoSampelId => text().nullable()();

  /// Lama pengisian formulir (N5 ≤ 3 menit), untuk pengukuran lapangan.
  IntColumn get durasiCatatDetik => integer()();
  TextColumn get dicatatOlehKode => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisPembatalan')
class TabelPembatalan extends Table with KolomSinkron {
  @override
  String get tableName => 'pembatalan';

  /// Sama dengan id pembelian: satu pembelian paling banyak satu pembatalan.
  TextColumn get id => text()();
  TextColumn get alasan => text()();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// F3 Stok gudang masuk dan keluar
// ---------------------------------------------------------------------------

@DataClassName('BarisPenerimaan')
class TabelPenerimaan extends Table with KolomSinkron {
  @override
  String get tableName => 'penerimaan';

  /// Sama dengan id pembelian yang diterima.
  TextColumn get id => text()();
  TextColumn get gudangId => text()();
  TextColumn get komoditas => text()();
  RealColumn get beratTerimaKg => real()();
  RealColumn get selisihPersen => real()();

  /// Grade hasil cek ulang di gudang (F7, mitigasi R5).
  TextColumn get gradeGudang => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisMutasiStok')
class TabelMutasiStok extends Table with KolomSinkron {
  @override
  String get tableName => 'mutasi_stok';
  TextColumn get id => text()();
  TextColumn get gudangId => text()();
  TextColumn get komoditas => text()();

  /// `keluar`, `masuk_lain`, atau `penyesuaian` (hasil stock opname).
  TextColumn get jenis => text()();

  /// Bertanda: masuk positif, keluar negatif.
  RealColumn get beratKg => real()();
  TextColumn get refId => text().nullable()();
  TextColumn get catatan => text()();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// F4 Stock opname dan rekonsiliasi
// ---------------------------------------------------------------------------

@DataClassName('BarisOpname')
class TabelOpname extends Table with KolomSinkron {
  @override
  String get tableName => 'opname';
  TextColumn get id => text()();
  TextColumn get gudangId => text()();
  TextColumn get komoditas => text()();
  RealColumn get beratSistemKg => real()();
  RealColumn get beratFisikKg => real()();
  RealColumn get selisihKg => real()();
  RealColumn get selisihPersen => real()();
  BoolColumn get disesuaikan => boolean()();
  TextColumn get catatan => text()();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Iterasi 2: F7 grading, F13 harga, F10 slip, F5 status bayar
// ---------------------------------------------------------------------------

@DataClassName('BarisStandarGrade')
class TabelStandarGrade extends Table with KolomSinkron {
  @override
  String get tableName => 'standar_grade';

  /// `<komoditas>-<grade>`.
  TextColumn get id => text()();
  TextColumn get komoditas => text()();
  TextColumn get grade => text()();
  TextColumn get nama => text()();
  TextColumn get kriteria => text()();
  TextColumn get fotoPanduanId => text().nullable()();
  IntColumn get urutan => integer().withDefault(const Constant(0))();
  BoolColumn get aktif => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisHarga')
class TabelHarga extends Table with KolomSinkron {
  @override
  String get tableName => 'harga';
  TextColumn get id => text()();
  TextColumn get komoditas => text()();
  TextColumn get grade => text()();
  IntColumn get hargaPerKg => integer()();
  DateTimeColumn get berlakuMulai => dateTime()();
  TextColumn get catatan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// Foto sampel dan panduan. Isi foto disimpan sebagai berkas; tabel ini
/// mencatat di mana berkasnya dan apakah sudah diunggah.
@DataClassName('BarisFoto')
class TabelFoto extends Table with KolomSinkron {
  @override
  String get tableName => 'foto';
  TextColumn get id => text()();

  /// `sampel` atau `panduan`.
  TextColumn get jenis => text()();
  TextColumn get jalurLokal => text().nullable()();
  BoolColumn get terunggah => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisUjiSilang')
class TabelUjiSilang extends Table with KolomSinkron {
  @override
  String get tableName => 'uji_silang';
  TextColumn get id => text()();
  TextColumn get pembelianId => text()();
  TextColumn get gradePetugas => text()();
  TextColumn get gradePembeli => text()();
  TextColumn get pembeli => text()();
  TextColumn get catatan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisSlip')
class TabelSlip extends Table with KolomSinkron {
  @override
  String get tableName => 'slip';
  TextColumn get id => text()();

  /// `pembelian`, `pembatalan`, atau `pembayaran`.
  TextColumn get jenis => text()();
  TextColumn get refId => text()();
  TextColumn get noNota => text().nullable()();
  TextColumn get petaniNama => text().nullable()();
  TextColumn get tujuan => text().nullable()();
  TextColumn get kanal => text()();
  TextColumn get status => text()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get isi => text()();
  @override
  Set<Column> get primaryKey => {id};
}

/// Peristiwa status bayar (dibuat server). Status saat ini adalah peristiwa
/// dengan urutan tertinggi.
@DataClassName('BarisStatusBayar')
class TabelStatusBayar extends Table with KolomSinkron {
  @override
  String get tableName => 'status_bayar';
  TextColumn get id => text()();
  TextColumn get pembelianId => text()();
  TextColumn get status => text()();
  IntColumn get urutan => integer()();
  TextColumn get batch => text().nullable()();
  DateTimeColumn get tanggalBank => dateTime().nullable()();
  TextColumn get keterangan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Iterasi 3: batch QR, pengiriman, hasil pembeli, uji telusur (F8, F11, F12)
// ---------------------------------------------------------------------------

/// Batch gudang (F11). Daftar pembelian asalnya juga disimpan di
/// [TabelAnggotaBatch] supaya mudah dicari.
@DataClassName('BarisBatch')
class TabelBatch extends Table with KolomSinkron {
  @override
  String get tableName => 'batch';
  TextColumn get id => text()();
  TextColumn get kode => text()();
  TextColumn get gudangId => text()();
  TextColumn get komoditas => text()();
  TextColumn get grade => text()();

  /// JSON daftar ID pembelian, urut seperti saat dibentuk.
  TextColumn get pembelianIds => text()();
  RealColumn get beratKg => real()();
  TextColumn get catatan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisAnggotaBatch')
class TabelAnggotaBatch extends Table {
  @override
  String get tableName => 'anggota_batch';
  TextColumn get batchId => text()();
  TextColumn get pembelianId => text()();
  @override
  Set<Column> get primaryKey => {batchId, pembelianId};
}

/// Pengiriman ke pembeli (F12). Batch di dalamnya juga di [TabelKirimBatch].
@DataClassName('BarisPengiriman')
class TabelPengiriman extends Table with KolomSinkron {
  @override
  String get tableName => 'pengiriman';
  TextColumn get id => text()();
  TextColumn get noSuratJalan => text()();
  TextColumn get gudangId => text()();
  TextColumn get pembeli => text()();
  TextColumn get tujuan => text().nullable()();
  TextColumn get batchIds => text()();
  RealColumn get beratKg => real()();
  TextColumn get catatan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisKirimBatch')
class TabelKirimBatch extends Table {
  @override
  String get tableName => 'kirim_batch';
  TextColumn get pengirimanId => text()();
  TextColumn get batchId => text()();
  @override
  Set<Column> get primaryKey => {pengirimanId, batchId};
}

/// Hasil penerimaan pembeli untuk satu pengiriman (F8). ID = ID pengiriman.
@DataClassName('BarisHasilPembeli')
class TabelHasilPembeli extends Table with KolomSinkron {
  @override
  String get tableName => 'hasil_pembeli';
  TextColumn get id => text()();
  DateTimeColumn get tanggalTerima => dateTime()();

  /// JSON daftar hasil per batch (berat diterima/ditolak/turun kelas, alasan).
  TextColumn get item => text()();
  TextColumn get catatan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisUjiTelusur')
class TabelUjiTelusur extends Table with KolomSinkron {
  @override
  String get tableName => 'uji_telusur';
  TextColumn get id => text()();
  TextColumn get batchId => text()();
  BoolColumn get terlacak => boolean()();
  TextColumn get catatan => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// N3 Jejak audit dan antrean sinkron
// ---------------------------------------------------------------------------

@DataClassName('BarisAudit')
class TabelAudit extends Table {
  @override
  String get tableName => 'audit_log';
  TextColumn get id => text()();
  TextColumn get entitas => text()();
  TextColumn get entitasId => text()();
  TextColumn get aksi => text()();
  TextColumn get sebelum => text().nullable()();
  TextColumn get sesudah => text().nullable()();
  TextColumn get oleh => text()();
  TextColumn get peran => text()();
  TextColumn get perangkatId => text()();
  TextColumn get kecamatan => text()();
  DateTimeColumn get pada => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

/// Antrean perubahan yang belum terkirim ke server (pola outbox).
@DataClassName('BarisOutbox')
class TabelOutbox extends Table {
  @override
  String get tableName => 'outbox';
  IntColumn get urut => integer().autoIncrement()();
  TextColumn get entitas => text()();
  TextColumn get entitasId => text()();

  /// JSON [Rekaman] lengkap.
  TextColumn get muatan => text()();
  DateTimeColumn get dibuatPada => dateTime()();
  IntColumn get percobaan => integer().withDefault(const Constant(0))();
  TextColumn get galatTerakhir => text().nullable()();

  /// `menunggu` atau `ditolak` (ditolak server, tidak dicoba ulang).
  TextColumn get status => text().withDefault(const Constant('menunggu'))();
  TextColumn get alasanTolak => text().nullable()();
}

@DataClassName('BarisLogSinkron')
class TabelLogSinkron extends Table {
  @override
  String get tableName => 'log_sinkron';
  TextColumn get id => text()();
  DateTimeColumn get mulai => dateTime()();
  DateTimeColumn get selesai => dateTime()();
  BoolColumn get berhasil => boolean()();
  IntColumn get terkirim => integer()();
  IntColumn get ditarik => integer()();
  IntColumn get ditolak => integer()();
  TextColumn get galat => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BarisMeta')
class TabelMeta extends Table {
  @override
  String get tableName => 'meta';
  TextColumn get kunci => text()();
  TextColumn get nilai => text()();
  @override
  Set<Column> get primaryKey => {kunci};
}

@DriftDatabase(tables: [
  TabelGudang,
  TabelKomoditas,
  TabelPetani,
  TabelLahan,
  TabelPembelian,
  TabelPembatalan,
  TabelPenerimaan,
  TabelMutasiStok,
  TabelOpname,
  TabelStandarGrade,
  TabelHarga,
  TabelFoto,
  TabelUjiSilang,
  TabelSlip,
  TabelStatusBayar,
  TabelBatch,
  TabelAnggotaBatch,
  TabelPengiriman,
  TabelKirimBatch,
  TabelHasilPembeli,
  TabelUjiTelusur,
  TabelAudit,
  TabelOutbox,
  TabelLogSinkron,
  TabelMeta,
])
class BasisData extends _$BasisData {
  BasisData(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement('CREATE INDEX idx_petani_nama ON petani (nama)');
          await customStatement('CREATE INDEX idx_pembelian_petani ON pembelian (petani_id)');
          await customStatement('CREATE INDEX idx_pembelian_pada ON pembelian (diubah_pada)');
          await customStatement('CREATE INDEX idx_outbox_entitas ON outbox (entitas, entitas_id)');
          await _indeksIterasi2();
          await _indeksIterasi3();
        },
        onUpgrade: (m, dari, ke) async {
          if (dari < 2) {
            // Iterasi 2: tabel dan kolom baru. Data lama tetap ada; penanda
            // tarik diulang dari awal supaya kolom baru (grade, rekening, dll.)
            // terisi dari server.
            for (final TableInfo t in [tabelStandarGrade, tabelHarga, tabelFoto, tabelUjiSilang, tabelSlip, tabelStatusBayar]) {
              await m.createTable(t);
            }
            await m.addColumn(tabelPetani, tabelPetani.bank);
            await m.addColumn(tabelPetani, tabelPetani.rekeningSandi);
            await m.addColumn(tabelPetani, tabelPetani.namaRekening);
            await m.addColumn(tabelPembelian, tabelPembelian.grade);
            await m.addColumn(tabelPembelian, tabelPembelian.hargaId);
            await m.addColumn(tabelPembelian, tabelPembelian.fotoSampelId);
            await m.addColumn(tabelPenerimaan, tabelPenerimaan.gradeGudang);
            await _indeksIterasi2();
            await customStatement("DELETE FROM meta WHERE kunci = 'seq_tarik'");
          }
          if (dari < 3) {
            // Iterasi 3: tabel baru saja; data yang ada tidak berubah.
            for (final TableInfo t in [tabelBatch, tabelAnggotaBatch, tabelPengiriman, tabelKirimBatch, tabelHasilPembeli, tabelUjiTelusur]) {
              await m.createTable(t);
            }
            await _indeksIterasi3();
          }
        },
        beforeOpen: (d) async => customStatement('PRAGMA foreign_keys = ON'),
      );

  Future<void> _indeksIterasi2() async {
    await customStatement('CREATE INDEX IF NOT EXISTS idx_status_bayar_beli ON status_bayar (pembelian_id, urutan)');
    await customStatement('CREATE INDEX IF NOT EXISTS idx_slip_ref ON slip (ref_id)');
    await customStatement('CREATE INDEX IF NOT EXISTS idx_harga_kg ON harga (komoditas, grade, berlaku_mulai)');
  }

  Future<void> _indeksIterasi3() async {
    await customStatement('CREATE INDEX IF NOT EXISTS idx_anggota_beli ON anggota_batch (pembelian_id)');
    await customStatement('CREATE INDEX IF NOT EXISTS idx_kirim_batch ON kirim_batch (batch_id)');
    await customStatement('CREATE UNIQUE INDEX IF NOT EXISTS idx_batch_kode ON batch (kode)');
    await customStatement('CREATE INDEX IF NOT EXISTS idx_uji_telusur_batch ON uji_telusur (batch_id)');
  }

  Future<String?> bacaMeta(String kunci) async =>
      (await (select(tabelMeta)..where((t) => t.kunci.equals(kunci))).getSingleOrNull())?.nilai;

  Future<void> tulisMeta(String kunci, String nilai) =>
      into(tabelMeta).insertOnConflictUpdate(BarisMeta(kunci: kunci, nilai: nilai));
}
