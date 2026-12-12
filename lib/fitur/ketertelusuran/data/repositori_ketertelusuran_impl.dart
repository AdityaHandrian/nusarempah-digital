import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' hide Batch;
import 'package:intl/intl.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../../data/lokal/basis_data.dart';
import '../../../data/lokal/pencatat_perubahan.dart';
import '../../../data/sinkron/pemeta_sinkron.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/ketertelusuran.dart';

/// Ketertelusuran di perangkat (offline-first, ADR 2): gudang membentuk batch
/// dan mencatat pengiriman tanpa sinyal; penelusuran memakai data lokal yang
/// sudah tersinkron (gudang: kecamatannya; pengurus: semua kecamatan).
class RepositoriKetertelusuranImpl implements RepositoriKetertelusuran {
  RepositoriKetertelusuranImpl(this._db, this._pencatat, this._pemeta);

  final BasisData _db;
  final PencatatPerubahan _pencatat;
  final PemetaSinkron _pemeta;
  static const _uuid = Uuid();

  Pengguna get _p => _pencatat.konteks.pengguna;

  /// Klausa lingkup kecamatan untuk kolom [kolom].
  ({String sql, List<Variable> args}) _lingkup(String kolom) =>
      _p.peran.lintasKecamatan ? (sql: '1 = 1', args: const []) : (sql: '$kolom = ?', args: [Variable(_p.kecamatan)]);

  void _wajib(String entitas) {
    if (!Entitas.cari(entitas)!.izinkan(_p.peran)) throw const GalatHakAkses();
  }

  Future<BarisGudang> _gudang() async {
    final g = await (_db.select(_db.tabelGudang)..where((t) => t.kecamatan.equals(_p.kecamatan))..limit(1)).getSingleOrNull();
    if (g == null) throw const GalatPengguna('Data gudang belum ada. Sinkronkan dulu saat ada sinyal.');
    return g;
  }

  Future<String> _kode(String awalan, TableInfo<Table, Object?> tabel, GeneratedColumn<String> kolom, DateTime pada) async {
    final dasar = '$awalan-${_p.kode}-${DateFormat('yyMMdd').format(pada.toLocal())}-';
    final n = await (_db.selectOnly(tabel)
          ..addColumns([kolom.count()])
          ..where(kolom.like('$dasar%')))
        .map((r) => r.read(kolom.count()) ?? 0)
        .getSingle();
    return '$dasar${(n + 1).toString().padLeft(3, '0')}';
  }

  static DateTime _waktu(int detik) => DateTime.fromMillisecondsSinceEpoch(detik * 1000, isUtc: true);

  // ------------------------------------------------------------------ batch

  static const _sqlSiap = 'SELECT p.id, p.no_nota, p.petani_nama, p.komoditas, k.nama AS nama_kom, '
      'COALESCE(t.grade_gudang, p.grade) AS grade, t.berat_terima_kg, t.diubah_pada AS diterima '
      'FROM penerimaan t JOIN pembelian p ON p.id = t.id LEFT JOIN komoditas k ON k.id = p.komoditas '
      'LEFT JOIN pembatalan b ON b.id = p.id '
      'WHERE b.id IS NULL AND COALESCE(t.grade_gudang, p.grade) IS NOT NULL AND p.kecamatan = ? '
      'AND NOT EXISTS (SELECT 1 FROM anggota_batch a WHERE a.pembelian_id = p.id) '
      'ORDER BY p.komoditas, grade, t.diubah_pada';

  @override
  Stream<List<KelompokSiapBatch>> tontonSiapBatch() => _db
      .customSelect(_sqlSiap,
          variables: [Variable(_p.kecamatan)],
          readsFrom: {_db.tabelPenerimaan, _db.tabelPembelian, _db.tabelPembatalan, _db.tabelAnggotaBatch, _db.tabelKomoditas})
      .watch()
      .map((rows) {
        final kelompok = <String, KelompokSiapBatch>{};
        for (final r in rows) {
          final kom = r.read<String>('komoditas'), grade = r.read<String>('grade');
          final k = kelompok.putIfAbsent(
              '$kom|$grade', () => KelompokSiapBatch(komoditas: kom, namaKomoditas: r.readNullable<String>('nama_kom') ?? kom, grade: grade, item: []));
          k.item.add(CalonBatch(
            pembelianId: r.read<String>('id'),
            noNota: r.read<String>('no_nota'),
            petaniNama: r.read<String>('petani_nama'),
            beratKg: r.read<double>('berat_terima_kg'),
            diterimaPada: _waktu(r.read<int>('diterima')),
          ));
        }
        return kelompok.values.toList();
      });

  @override
  Future<Batch> bentukBatch(String komoditas, String grade, List<String> pembelianIds, {String? catatan}) async {
    _wajib(Entitas.batch);
    final ids = pembelianIds.toSet().toList();
    if (ids.isEmpty) throw const GalatValidasi('Pilih minimal satu pembelian.');
    if (ids.length > 500) throw const GalatValidasi('Satu batch paling banyak 500 pembelian.');
    final g = await _gudang();
    final pada = _pencatat.sekarang();
    final baris = await _db.transaction(() async {
      final siap = {
        for (final r in await _db.customSelect(_sqlSiap, variables: [Variable(_p.kecamatan)]).get()) r.read<String>('id'): r,
      };
      var berat = 0.0;
      for (final id in ids) {
        final r = siap[id];
        if (r == null) throw const GalatPengguna('Ada pembelian yang belum diterima, sudah dibatalkan, atau sudah masuk batch lain.');
        if (r.read<String>('komoditas') != komoditas || r.read<String>('grade') != grade) {
          throw const GalatPengguna('Satu batch hanya untuk satu komoditas dan satu grade.');
        }
        berat += r.read<double>('berat_terima_kg');
      }
      final b = BarisBatch(
        id: _uuid.v4(),
        kode: await _kode('B', _db.tabelBatch, _db.tabelBatch.kode, pada),
        gudangId: g.id,
        komoditas: komoditas,
        grade: grade,
        pembelianIds: jsonEncode(ids),
        beratKg: (berat * 100).round() / 100,
        catatan: (catatan?.trim().isEmpty ?? true) ? null : catatan!.trim(),
        kecamatan: g.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _pemeta.simpanBatch(b);
      await _pencatat.catat(entitas: Entitas.batch, id: b.id, data: PemetaSinkron.dataBatch(b), kecamatan: b.kecamatan, aksi: 'bentuk', pada: pada);
      return b;
    });
    return (await _batch('b.id = ?', [Variable(baris.id)])).single;
  }

  static const _sqlBatch = 'SELECT b.*, k.nama AS nama_kom, kp.no_surat_jalan, kp.diubah_pada AS dikirim, '
      '(SELECT COUNT(*) FROM anggota_batch a WHERE a.batch_id = b.id) AS jumlah, '
      '(SELECT COUNT(*) FROM outbox o WHERE o.entitas = \'batch\' AND o.entitas_id = b.id) AS antre '
      'FROM batch b LEFT JOIN komoditas k ON k.id = b.komoditas '
      'LEFT JOIN kirim_batch x ON x.batch_id = b.id LEFT JOIN pengiriman kp ON kp.id = x.pengiriman_id ';

  Batch _keBatch(QueryRow r) => Batch(
        id: r.read<String>('id'),
        kode: r.read<String>('kode'),
        komoditas: r.read<String>('komoditas'),
        namaKomoditas: r.readNullable<String>('nama_kom') ?? r.read<String>('komoditas'),
        grade: r.read<String>('grade'),
        beratKg: r.read<double>('berat_kg'),
        jumlahTransaksi: r.read<int>('jumlah'),
        kecamatan: r.read<String>('kecamatan'),
        dibentukPada: _waktu(r.read<int>('diubah_pada')),
        noSuratJalan: r.readNullable<String>('no_surat_jalan'),
        dikirimPada: r.readNullable<int>('dikirim') == null ? null : _waktu(r.read<int>('dikirim')),
        terkirimKeServer: r.read<int>('antre') == 0,
      );

  Selectable<QueryRow> _pilihBatch(String where, List<Variable> args) => _db.customSelect(
        '$_sqlBatch WHERE $where ORDER BY b.diubah_pada DESC',
        variables: args,
        readsFrom: {_db.tabelBatch, _db.tabelAnggotaBatch, _db.tabelKirimBatch, _db.tabelPengiriman, _db.tabelKomoditas, _db.tabelOutbox},
      );

  Future<List<Batch>> _batch(String where, List<Variable> args) async => (await _pilihBatch(where, args).get()).map(_keBatch).toList();

  @override
  Stream<List<Batch>> tontonBatch({bool? sudahDikirim}) {
    final l = _lingkup('b.kecamatan');
    final kirim = sudahDikirim == null ? '' : (sudahDikirim ? ' AND kp.id IS NOT NULL' : ' AND kp.id IS NULL');
    return _pilihBatch('${l.sql}$kirim', l.args).watch().map((rows) => rows.map(_keBatch).toList());
  }

  @override
  Future<JejakBatch?> telusuri(String qrAtauKode) async {
    final kode = QrBatch.kodeDari(qrAtauKode);
    if (kode == null) throw const GalatValidasi('Bukan label batch NusaRempah. Periksa kode di bawah QR.', kolom: 'kode');
    final l = _lingkup('b.kecamatan');
    final b = await _batch('b.kode = ? AND ${l.sql}', [Variable(kode), ...l.args]);
    return b.isEmpty ? null : _jejak(b.single);
  }

  @override
  Future<JejakBatch?> telusuriId(String batchId) async {
    final b = await _batch('b.id = ?', [Variable(batchId)]);
    return b.isEmpty ? null : _jejak(b.single);
  }

  Future<JejakBatch> _jejak(Batch b) async {
    final baris = await (_db.select(_db.tabelBatch)..where((t) => t.id.equals(b.id))).getSingle();
    final ids = (jsonDecode(baris.pembelianIds) as List).cast<String>();
    final rows = await _db.customSelect(
      'SELECT p.id, p.no_nota, p.diubah_pada, p.petani_id, p.petani_kode, p.petani_nama, p.desa, p.grade, p.dicatat_oleh_kode, '
      't.berat_terima_kg, t.grade_gudang, pt.id AS ada_petani, l.nama AS lahan_nama, l.luas_ha '
      'FROM pembelian p LEFT JOIN penerimaan t ON t.id = p.id LEFT JOIN petani pt ON pt.id = p.petani_id '
      'LEFT JOIN lahan l ON l.id = p.lahan_id WHERE p.id IN (${List.filled(ids.length, '?').join(',')})',
      variables: [for (final id in ids) Variable(id)],
    ).get();
    final perId = {for (final r in rows) r.read<String>('id'): r};
    final masalah = <String>[];
    final transaksi = <JejakTransaksi>[];
    var berat = 0.0;
    for (final id in ids) {
      final r = perId[id];
      if (r == null) {
        masalah.add('Satu transaksi asal belum ada di ponsel ini. Sinkronkan lalu coba lagi.');
        continue;
      }
      final t = JejakTransaksi(
        pembelianId: id,
        noNota: r.read<String>('no_nota'),
        tanggal: _waktu(r.read<int>('diubah_pada')),
        petaniId: r.read<String>('petani_id'),
        petaniKode: r.read<String>('petani_kode'),
        petaniNama: r.read<String>('petani_nama'),
        desa: r.read<String>('desa'),
        beratTerimaKg: r.readNullable<double>('berat_terima_kg') ?? 0,
        grade: r.readNullable<String>('grade_gudang') ?? r.readNullable<String>('grade'),
        petaniDitemukan: r.readNullable<String>('ada_petani') != null,
        lahanNama: r.readNullable<String>('lahan_nama'),
        lahanLuasHa: r.readNullable<double>('luas_ha'),
        dicatatOleh: r.readNullable<String>('dicatat_oleh_kode'),
      );
      berat += t.beratTerimaKg;
      if (!t.petaniDitemukan) masalah.add('Data petani ${t.petaniNama} (${t.noNota}) tidak ditemukan.');
      if (t.lahanNama == null) masalah.add('Lahan asal ${t.noNota} belum dicatat.');
      transaksi.add(t);
    }
    if ((berat - b.beratKg).abs() > 0.05 && masalah.isEmpty) {
      masalah.add('Berat batch (${Format.kg(b.beratKg)}) tidak sama dengan jumlah berat transaksi (${Format.kg(berat)}).');
    }
    transaksi.sort((a, c) => a.tanggal.compareTo(c.tanggal));
    final x = await (_db.select(_db.tabelKirimBatch)..where((t) => t.batchId.equals(b.id))).getSingleOrNull();
    final uji = await (_db.select(_db.tabelUjiTelusur)
          ..where((t) => t.batchId.equals(b.id))
          ..orderBy([(t) => OrderingTerm.desc(t.diubahPada)])
          ..limit(1))
        .getSingleOrNull();
    return JejakBatch(
      batch: b,
      transaksi: transaksi,
      masalah: masalah.toSet().toList(),
      pengiriman: x == null ? null : await pengiriman(x.pengirimanId),
      ujiTerakhir: uji == null ? null : _keUji(uji, b.kode),
    );
  }

  // ------------------------------------------------------------- pengiriman

  @override
  Future<Pengiriman> kirim({required String pembeli, String? tujuan, required List<String> batchIds, String? catatan}) async {
    _wajib(Entitas.pengiriman);
    if (pembeli.trim().length < 3) throw const GalatValidasi('Isi nama pembeli.', kolom: 'pembeli');
    final ids = batchIds.toSet().toList();
    if (ids.isEmpty) throw const GalatValidasi('Pilih minimal satu batch.', kolom: 'batch');
    final g = await _gudang();
    final pada = _pencatat.sekarang();
    final id = await _db.transaction(() async {
      final batch = await _batch('b.id IN (${List.filled(ids.length, '?').join(',')}) AND b.kecamatan = ?', [for (final i in ids) Variable(i), Variable(g.kecamatan)]);
      if (batch.length != ids.length) throw const GalatPengguna('Ada batch yang tidak ditemukan di gudang ini.');
      final sudah = batch.where((b) => b.sudahDikirim).map((b) => b.kode);
      if (sudah.isNotEmpty) throw GalatPengguna('Batch ${sudah.join(', ')} sudah dikirim.');
      // Stok keluar per komoditas, tidak boleh melebihi stok sistem.
      final perKom = <String, double>{};
      for (final b in batch) {
        perKom[b.komoditas] = (perKom[b.komoditas] ?? 0) + b.beratKg;
      }
      for (final e in perKom.entries) {
        final stok = await _stok(e.key, g.kecamatan);
        if (e.value > stok + 0.01) {
          throw GalatPengguna('Stok ${e.key} di sistem hanya ${Format.kg(stok)}. Lakukan stock opname dulu.');
        }
      }
      final b = BarisPengiriman(
        id: _uuid.v4(),
        noSuratJalan: await _kode('SJ', _db.tabelPengiriman, _db.tabelPengiriman.noSuratJalan, pada),
        gudangId: g.id,
        pembeli: pembeli.trim(),
        tujuan: (tujuan?.trim().isEmpty ?? true) ? null : tujuan!.trim(),
        batchIds: jsonEncode(ids),
        beratKg: (batch.fold(0.0, (t, b) => t + b.beratKg) * 100).round() / 100,
        catatan: (catatan?.trim().isEmpty ?? true) ? null : catatan!.trim(),
        kecamatan: g.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _pemeta.simpanPengiriman(b);
      // Pengiriman dicatat lebih dulu di antrean, lalu stok keluarnya, supaya
      // server bisa memeriksa rujukannya.
      await _pencatat.catat(entitas: Entitas.pengiriman, id: b.id, data: PemetaSinkron.dataPengiriman(b), kecamatan: b.kecamatan, aksi: 'kirim', pada: pada);
      for (final e in perKom.entries) {
        final m = BarisMutasiStok(
          id: _uuid.v4(),
          gudangId: g.id,
          komoditas: e.key,
          jenis: 'kirim',
          beratKg: -(e.value * 100).round() / 100,
          refId: b.id,
          catatan: 'Pengiriman ${b.noSuratJalan} ke ${b.pembeli}',
          kecamatan: g.kecamatan,
          diubahPada: pada,
          diubahOleh: _p.id,
        );
        await _db.into(_db.tabelMutasiStok).insert(m);
        await _pencatat.catat(entitas: Entitas.mutasiStok, id: m.id, data: PemetaSinkron.dataMutasi(m), kecamatan: m.kecamatan, aksi: 'kirim', pada: pada);
      }
      return b.id;
    });
    return (await pengiriman(id))!;
  }

  Future<double> _stok(String komoditas, String kecamatan) async {
    final r = await _db.customSelect(
      'SELECT COALESCE((SELECT SUM(berat_terima_kg) FROM penerimaan WHERE komoditas = ?1 AND kecamatan = ?2), 0.0) '
      '+ COALESCE((SELECT SUM(berat_kg) FROM mutasi_stok WHERE komoditas = ?1 AND kecamatan = ?2), 0.0) AS stok',
      variables: [Variable(komoditas), Variable(kecamatan)],
    ).getSingle();
    return r.read<double>('stok');
  }

  Future<Pengiriman> _kePengiriman(BarisPengiriman k) async {
    final ids = (jsonDecode(k.batchIds) as List).cast<String>();
    final batch = ids.isEmpty ? <Batch>[] : await _batch('b.id IN (${List.filled(ids.length, '?').join(',')})', [for (final i in ids) Variable(i)]);
    final h = await (_db.select(_db.tabelHasilPembeli)..where((t) => t.id.equals(k.id))).getSingleOrNull();
    return Pengiriman(
      id: k.id,
      noSuratJalan: k.noSuratJalan,
      pembeli: k.pembeli,
      tujuan: k.tujuan,
      beratKg: k.beratKg,
      dikirimPada: k.diubahPada,
      batch: batch,
      kecamatan: k.kecamatan,
      hasil: h == null
          ? null
          : HasilPembeli(
              tanggalTerima: h.tanggalTerima,
              item: [for (final i in (jsonDecode(h.item) as List).cast<Map<String, Object?>>()) ItemHasil.fromJson(i)],
              catatan: h.catatan,
            ),
    );
  }

  @override
  Stream<List<Pengiriman>> tontonPengiriman() {
    final l = _lingkup('kecamatan');
    // readsFrom hasil_pembeli: daftar ikut diperbarui saat hasil pembeli tercatat.
    return _db
        .customSelect('SELECT * FROM pengiriman WHERE ${l.sql} ORDER BY diubah_pada DESC LIMIT 100',
            variables: l.args, readsFrom: {_db.tabelPengiriman, _db.tabelHasilPembeli, _db.tabelKirimBatch})
        .watch()
        .asyncMap((rows) => Future.wait(rows.map((r) => _kePengiriman(_db.tabelPengiriman.map(r.data)))));
  }

  @override
  Future<Pengiriman?> pengiriman(String id) async {
    final k = await (_db.select(_db.tabelPengiriman)..where((t) => t.id.equals(id))).getSingleOrNull();
    return k == null ? null : _kePengiriman(k);
  }

  @override
  Future<void> catatHasilPembeli(String pengirimanId, DateTime tanggalTerima, List<ItemHasil> item, {String? catatan}) async {
    _wajib(Entitas.hasilPembeli);
    final k = await pengiriman(pengirimanId);
    if (k == null) throw const GalatPengguna('Pengiriman tidak ditemukan.');
    if (!_p.peran.lintasKecamatan && k.kecamatan != _p.kecamatan) throw const GalatHakAkses();
    if (k.hasil != null) throw const GalatPengguna('Hasil pembeli untuk pengiriman ini sudah dicatat.');
    final pada = _pencatat.sekarang();
    validasiHasilPembeli(k, tanggalTerima.toUtc(), item, pada);
    await _db.transaction(() async {
      final b = BarisHasilPembeli(
        id: k.id,
        tanggalTerima: tanggalTerima.toUtc(),
        item: jsonEncode([for (final i in item) i.toJson()]),
        catatan: (catatan?.trim().isEmpty ?? true) ? null : catatan!.trim(),
        kecamatan: k.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelHasilPembeli).insert(b);
      await _pencatat.catat(
          entitas: Entitas.hasilPembeli, id: b.id, data: PemetaSinkron.dataHasilPembeli(b), kecamatan: b.kecamatan, aksi: 'hasil_pembeli', pada: pada);
    });
  }

  // ------------------------------------------------------------ uji telusur

  UjiTelusur _keUji(BarisUjiTelusur u, String kode) =>
      UjiTelusur(id: u.id, batchId: u.batchId, kodeBatch: kode, terlacak: u.terlacak, catatan: u.catatan, pada: u.diubahPada);

  @override
  Future<void> catatUjiTelusur(String batchId, {required bool terlacak, String? catatan}) async {
    _wajib(Entitas.ujiTelusur);
    final b = await (_db.select(_db.tabelBatch)..where((t) => t.id.equals(batchId))).getSingleOrNull();
    if (b == null) throw const GalatPengguna('Batch tidak ditemukan.');
    if (!_p.peran.lintasKecamatan && b.kecamatan != _p.kecamatan) throw const GalatHakAkses();
    if (!terlacak && (catatan?.trim().length ?? 0) < 5) throw const GalatValidasi('Tulis alasan batch tidak terlacak.', kolom: 'catatan');
    final pada = _pencatat.sekarang();
    await _db.transaction(() async {
      final u = BarisUjiTelusur(
        id: _uuid.v4(),
        batchId: batchId,
        terlacak: terlacak,
        catatan: (catatan?.trim().isEmpty ?? true) ? null : catatan!.trim(),
        kecamatan: b.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelUjiTelusur).insert(u);
      await _pencatat.catat(entitas: Entitas.ujiTelusur, id: u.id, data: PemetaSinkron.dataUjiTelusur(u), kecamatan: u.kecamatan, aksi: 'uji_telusur', pada: pada);
    });
  }

  @override
  Stream<List<UjiTelusur>> tontonUjiTelusur() {
    final l = _lingkup('u.kecamatan');
    return _db
        .customSelect(
          'SELECT u.*, b.kode FROM uji_telusur u JOIN batch b ON b.id = u.batch_id WHERE ${l.sql} ORDER BY u.diubah_pada DESC LIMIT 200',
          variables: l.args,
          readsFrom: {_db.tabelUjiTelusur, _db.tabelBatch},
        )
        .watch()
        .map((rows) => [
              for (final r in rows)
                UjiTelusur(
                  id: r.read<String>('id'),
                  batchId: r.read<String>('batch_id'),
                  kodeBatch: r.read<String>('kode'),
                  terlacak: r.read<bool>('terlacak'),
                  catatan: r.readNullable<String>('catatan'),
                  pada: _waktu(r.read<int>('diubah_pada')),
                ),
            ]);
  }

  @override
  Future<List<Batch>> sampelUjiTelusur(int jumlah, {int? benih}) async {
    final kini = _pencatat.sekarang().toLocal();
    final awalBulan = DateTime(kini.year, kini.month).toUtc();
    final l = _lingkup('b.kecamatan');
    final calon = await _batch(
      '${l.sql} AND NOT EXISTS (SELECT 1 FROM uji_telusur u WHERE u.batch_id = b.id AND u.diubah_pada >= ?)',
      [...l.args, Variable(awalBulan.millisecondsSinceEpoch ~/ 1000)],
    );
    calon.shuffle(Random(benih));
    return calon.take(jumlah).toList();
  }
}
