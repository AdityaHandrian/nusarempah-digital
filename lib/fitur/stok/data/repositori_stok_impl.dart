import 'package:drift/drift.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../../core/galat.dart';
import '../../../data/lokal/basis_data.dart';
import '../../../data/lokal/pencatat_perubahan.dart';
import '../../../data/sinkron/pemeta_sinkron.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/stok.dart';

class RepositoriStokImpl implements RepositoriStok {
  RepositoriStokImpl(this._db, this._pencatat);

  final BasisData _db;
  final PencatatPerubahan _pencatat;
  static const _uuid = Uuid();

  Pengguna get _p => _pencatat.konteks.pengguna;

  void _wajibGudang() {
    if (!Entitas.cari(Entitas.penerimaan)!.izinkan(_p.peran)) throw const GalatHakAkses();
  }

  Future<BarisGudang> _gudang() async {
    final g = await (_db.select(_db.tabelGudang)..where((t) => t.kecamatan.equals(_p.kecamatan))..limit(1)).getSingleOrNull();
    if (g == null) throw const GalatPengguna('Data gudang belum ada. Sinkronkan dulu saat ada sinyal.');
    return g;
  }

  @override
  Stream<List<MenungguTerima>> tontonMenungguPenerimaan() =>
      _db.customSelect(
        'SELECT p.id, p.no_nota, p.petani_nama, p.komoditas, p.grade, p.berat_bersih_kg, p.diubah_pada FROM pembelian p '
        'LEFT JOIN pembatalan b ON b.id = p.id LEFT JOIN penerimaan t ON t.id = p.id '
        'WHERE b.id IS NULL AND t.id IS NULL AND p.kecamatan = ? ORDER BY p.diubah_pada',
        variables: [Variable(_p.kecamatan)],
        readsFrom: {_db.tabelPembelian, _db.tabelPembatalan, _db.tabelPenerimaan},
      ).watch().map((l) => l
          .map((r) => (
                id: r.read<String>('id'),
                noNota: r.read<String>('no_nota'),
                petaniNama: r.read<String>('petani_nama'),
                komoditas: r.read<String>('komoditas'),
                grade: r.readNullable<String>('grade'),
                beratKg: r.read<double>('berat_bersih_kg'),
                pada: DateTime.fromMillisecondsSinceEpoch(r.read<int>('diubah_pada') * 1000, isUtc: true),
              ))
          .toList());

  @override
  Future<HasilTimbangUlang> terima(String pembelianId, double beratTerimaKg, {String? gradeGudang}) async {
    _wajibGudang();
    validasiBeratGudang(beratTerimaKg, kolom: 'berat');
    if (beratTerimaKg == 0) throw const GalatValidasi('Berat terima harus lebih dari 0.', kolom: 'berat');
    final g = await _gudang();
    final pada = _pencatat.sekarang();
    return _db.transaction(() async {
      final beli = await (_db.select(_db.tabelPembelian)..where((t) => t.id.equals(pembelianId))).getSingleOrNull();
      if (beli == null) throw const GalatPengguna('Pembelian tidak ditemukan.');
      if (await (_db.select(_db.tabelPembatalan)..where((t) => t.id.equals(pembelianId))).getSingleOrNull() != null) {
        throw const GalatPengguna('Pembelian ini sudah dibatalkan.');
      }
      if (await (_db.select(_db.tabelPenerimaan)..where((t) => t.id.equals(pembelianId))).getSingleOrNull() != null) {
        throw const GalatPengguna('Pembelian ini sudah diterima.');
      }
      final hasil = HasilTimbangUlang(beratNotaKg: beli.beratBersihKg, beratTerimaKg: beratTerimaKg);
      final b = BarisPenerimaan(
        id: pembelianId,
        gudangId: g.id,
        komoditas: beli.komoditas,
        beratTerimaKg: beratTerimaKg,
        selisihPersen: hasil.selisihPersen,
        gradeGudang: gradeGudang,
        kecamatan: beli.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelPenerimaan).insert(b);
      await _pencatat.catat(
          entitas: Entitas.penerimaan, id: b.id, data: PemetaSinkron.dataPenerimaan(b), kecamatan: b.kecamatan, aksi: 'terima', pada: pada);
      return hasil;
    });
  }

  Selectable<QueryRow> _saldo() => _db.customSelect(
        'SELECT k.id, k.nama, '
        ' COALESCE((SELECT SUM(t.berat_terima_kg) FROM penerimaan t WHERE t.komoditas = k.id AND t.kecamatan = ?1), 0.0) '
        ' + COALESCE((SELECT SUM(m.berat_kg) FROM mutasi_stok m WHERE m.komoditas = k.id AND m.kecamatan = ?1), 0.0) AS stok, '
        ' COALESCE((SELECT SUM(p.berat_bersih_kg) FROM pembelian p LEFT JOIN pembatalan b ON b.id = p.id '
        '   LEFT JOIN penerimaan t ON t.id = p.id WHERE p.komoditas = k.id AND p.kecamatan = ?1 AND b.id IS NULL AND t.id IS NULL), 0.0) AS jalan '
        'FROM komoditas k ORDER BY k.nama',
        variables: [Variable(_p.kecamatan)],
        readsFrom: {_db.tabelKomoditas, _db.tabelPenerimaan, _db.tabelMutasiStok, _db.tabelPembelian, _db.tabelPembatalan},
      );

  static double _b(double v) => (v * 1000).round() / 1000;

  @override
  Stream<List<SaldoStok>> tontonSaldo() => _saldo().watch().map((l) => l
      .map((r) => SaldoStok(
            komoditasId: r.read<String>('id'),
            namaKomoditas: r.read<String>('nama'),
            stokKg: _b(r.read<double>('stok')),
            dalamPerjalananKg: _b(r.read<double>('jalan')),
          ))
      .toList());

  @override
  Future<double> stokSistem(String komoditasId) async {
    final l = await _saldo().get();
    final r = l.where((r) => r.read<String>('id') == komoditasId).firstOrNull;
    return r == null ? 0 : _b(r.read<double>('stok'));
  }

  Future<void> _mutasi(BarisGudang g, String komoditas, String jenis, double berat, String catatan, DateTime pada, {String? refId}) async {
    final b = BarisMutasiStok(
      id: _uuid.v4(),
      gudangId: g.id,
      komoditas: komoditas,
      jenis: jenis,
      beratKg: berat,
      refId: refId,
      catatan: catatan,
      kecamatan: g.kecamatan,
      diubahPada: pada,
      diubahOleh: _p.id,
    );
    await _db.into(_db.tabelMutasiStok).insert(b);
    await _pencatat.catat(entitas: Entitas.mutasiStok, id: b.id, data: PemetaSinkron.dataMutasi(b), kecamatan: b.kecamatan, aksi: jenis, pada: pada);
  }

  @override
  Future<void> catatKeluar(String komoditasId, double beratKg, String catatan) async {
    _wajibGudang();
    validasiBeratGudang(beratKg, kolom: 'berat');
    if (beratKg == 0) throw const GalatValidasi('Berat keluar harus lebih dari 0.', kolom: 'berat');
    if (catatan.trim().length < 5) throw const GalatValidasi('Tulis keterangan stok keluar.', kolom: 'catatan');
    final stok = await stokSistem(komoditasId);
    if (beratKg > stok) throw GalatValidasi('Stok tidak cukup. Stok sistem $stok kg.', kolom: 'berat');
    final g = await _gudang();
    final pada = _pencatat.sekarang();
    await _db.transaction(() => _mutasi(g, komoditasId, 'keluar', -beratKg, catatan.trim(), pada));
  }

  @override
  Future<HasilOpname> opname(String komoditasId, double beratFisikKg, {required bool sesuaikan, required String catatan}) async {
    _wajibGudang();
    validasiBeratGudang(beratFisikKg, kolom: 'berat');
    if (sesuaikan && catatan.trim().length < 5) {
      throw const GalatValidasi('Tulis alasan penyesuaian stok.', kolom: 'catatan');
    }
    final g = await _gudang();
    final pada = _pencatat.sekarang();
    return _db.transaction(() async {
      final hasil = HasilOpname(beratSistemKg: await stokSistem(komoditasId), beratFisikKg: beratFisikKg);
      final b = BarisOpname(
        id: _uuid.v4(),
        gudangId: g.id,
        komoditas: komoditasId,
        beratSistemKg: hasil.beratSistemKg,
        beratFisikKg: beratFisikKg,
        selisihKg: hasil.selisihKg,
        selisihPersen: hasil.selisihPersen,
        disesuaikan: sesuaikan && hasil.selisihKg != 0,
        catatan: catatan.trim(),
        kecamatan: g.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelOpname).insert(b);
      await _pencatat.catat(entitas: Entitas.opname, id: b.id, data: PemetaSinkron.dataOpname(b), kecamatan: b.kecamatan, aksi: 'opname', pada: pada);
      if (b.disesuaikan) {
        await _mutasi(g, komoditasId, 'penyesuaian', -hasil.selisihKg, 'Penyesuaian stock opname: ${catatan.trim()}', pada, refId: b.id);
      }
      return hasil;
    });
  }

  @override
  Stream<List<Opname>> tontonRiwayatOpname() => (_db.select(_db.tabelOpname)
        ..where((t) => t.kecamatan.equals(_p.kecamatan))
        ..orderBy([(t) => OrderingTerm.desc(t.diubahPada)])
        ..limit(100))
      .watch()
      .map((l) => l
          .map((b) => Opname(
                id: b.id,
                komoditasId: b.komoditas,
                beratSistemKg: b.beratSistemKg,
                beratFisikKg: b.beratFisikKg,
                selisihKg: b.selisihKg,
                selisihPersen: b.selisihPersen,
                disesuaikan: b.disesuaikan,
                catatan: b.catatan,
                pada: b.diubahPada,
              ))
          .toList());

  @override
  Stream<List<MutasiStok>> tontonMutasi() => (_db.select(_db.tabelMutasiStok)
        ..where((t) => t.kecamatan.equals(_p.kecamatan))
        ..orderBy([(t) => OrderingTerm.desc(t.diubahPada)])
        ..limit(100))
      .watch()
      .map((l) => l
          .map((b) => MutasiStok(id: b.id, komoditasId: b.komoditas, jenis: b.jenis, beratKg: b.beratKg, catatan: b.catatan, pada: b.diubahPada))
          .toList());
}
