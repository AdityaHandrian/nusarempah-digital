import 'package:drift/drift.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../../core/galat.dart';
import '../../../data/lokal/basis_data.dart';
import '../../../data/lokal/pencatat_perubahan.dart';
import '../../../data/sinkron/pemeta_sinkron.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../foto/layanan_foto.dart';
import '../domain/mutu.dart';

class RepositoriMutuImpl implements RepositoriMutu {
  RepositoriMutuImpl(this._db, this._pencatat, this._foto);

  final BasisData _db;
  final PencatatPerubahan _pencatat;
  final LayananFoto _foto;
  static const _uuid = Uuid();

  Pengguna get _p => _pencatat.konteks.pengguna;

  StandarGrade _standar(BarisStandarGrade b) => StandarGrade(
      id: b.id, komoditas: b.komoditas, grade: b.grade, nama: b.nama, kriteria: b.kriteria, fotoPanduanId: b.fotoPanduanId, urutan: b.urutan, aktif: b.aktif);

  HargaGrade _harga(BarisHarga b) => HargaGrade(
      id: b.id, komoditas: b.komoditas, grade: b.grade, hargaPerKg: b.hargaPerKg, berlakuMulai: b.berlakuMulai, catatan: b.catatan, dicatatPada: b.diubahPada);

  @override
  Future<List<StandarGrade>> gradeKomoditas(String komoditas) async => (await (_db.select(_db.tabelStandarGrade)
            ..where((t) => t.komoditas.equals(komoditas) & t.aktif.equals(true))
            ..orderBy([(t) => OrderingTerm.asc(t.urutan), (t) => OrderingTerm.asc(t.grade)]))
          .get())
      .map(_standar)
      .toList();

  @override
  Stream<List<StandarGrade>> tontonStandar() => (_db.select(_db.tabelStandarGrade)
        ..orderBy([(t) => OrderingTerm.asc(t.komoditas), (t) => OrderingTerm.asc(t.urutan), (t) => OrderingTerm.asc(t.grade)]))
      .watch()
      .map((l) => l.map(_standar).toList());

  @override
  Future<HargaGrade?> hargaBerlaku(String komoditas, String grade, {DateTime? pada}) async {
    final t = pada ?? _pencatat.sekarang();
    final b = await (_db.select(_db.tabelHarga)
          ..where((h) => h.komoditas.equals(komoditas) & h.grade.equals(grade) & h.berlakuMulai.isSmallerOrEqualValue(t))
          ..orderBy([(h) => OrderingTerm.desc(h.berlakuMulai), (h) => OrderingTerm.desc(h.diubahPada)])
          ..limit(1))
        .getSingleOrNull();
    return b == null ? null : _harga(b);
  }

  @override
  Stream<List<HargaGrade>> tontonHarga() =>
      (_db.select(_db.tabelHarga)..orderBy([(h) => OrderingTerm.desc(h.berlakuMulai), (h) => OrderingTerm.asc(h.komoditas), (h) => OrderingTerm.asc(h.grade)]))
          .watch()
          .map((l) => l.map(_harga).toList());

  void _wajib(String entitas) {
    if (!Entitas.cari(entitas)!.izinkan(_p.peran)) throw const GalatHakAkses();
  }

  @override
  Future<void> tetapkanHarga({required String komoditas, required String grade, required int? hargaPerKg, required DateTime berlakuMulai, String? catatan}) async {
    _wajib(Entitas.harga);
    final k = await (_db.select(_db.tabelKomoditas)..where((t) => t.id.equals(komoditas))).getSingleOrNull();
    if (k == null) throw const GalatValidasi('Pilih komoditas.', kolom: 'komoditas');
    if (await (_db.select(_db.tabelStandarGrade)..where((t) => t.id.equals(StandarGrade.idUntuk(komoditas, grade)))).getSingleOrNull() == null) {
      throw const GalatValidasi('Pilih grade yang ada di standar grading.', kolom: 'grade');
    }
    validasiHarga(harga: hargaPerKg, hargaMin: k.hargaMin, hargaMaks: k.hargaMaks);
    final pada = _pencatat.sekarang();
    await _db.transaction(() async {
      final b = BarisHarga(
        id: _uuid.v4(),
        komoditas: komoditas,
        grade: grade,
        hargaPerKg: hargaPerKg!,
        berlakuMulai: berlakuMulai.toUtc(),
        catatan: (catatan?.trim().isEmpty ?? true) ? null : catatan!.trim(),
        kecamatan: kecamatanSemua,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelHarga).insert(b);
      await _pencatat.catat(entitas: Entitas.harga, id: b.id, data: PemetaSinkron.dataHarga(b), kecamatan: kecamatanSemua, aksi: 'buat', pada: pada);
    });
  }

  @override
  Future<void> simpanStandar({required String komoditas, required String grade, required String nama, required String kriteria, List<int>? fotoPanduan}) async {
    _wajib(Entitas.standarGrade);
    final g = grade.trim().toUpperCase();
    if (!RegExp(r'^[A-Z0-9]{1,3}$').hasMatch(g)) throw const GalatValidasi('Kode grade 1–3 huruf/angka, misalnya A.', kolom: 'grade');
    if (kriteria.trim().length < 5) throw const GalatValidasi('Tulis kriteria grade.', kolom: 'kriteria');
    final pada = _pencatat.sekarang();
    final id = StandarGrade.idUntuk(komoditas, g);
    await _db.transaction(() async {
      final lama = await (_db.select(_db.tabelStandarGrade)..where((t) => t.id.equals(id))).getSingleOrNull();
      String? fotoId = lama?.fotoPanduanId;
      if (fotoPanduan != null) {
        final f = await _foto.simpanBaru(fotoPanduan, jenis: 'panduan', kecamatan: kecamatanSemua, oleh: _p.id, pada: pada);
        await _pencatat.catat(
            entitas: Entitas.foto, id: f.id, data: PemetaSinkron.dataFoto(f, komoditas: komoditas, grade: g), kecamatan: kecamatanSemua, aksi: 'buat', pada: pada);
        fotoId = f.id;
      }
      final b = BarisStandarGrade(
        id: id,
        komoditas: komoditas,
        grade: g,
        nama: nama.trim().isEmpty ? 'Mutu $g' : nama.trim(),
        kriteria: kriteria.trim(),
        fotoPanduanId: fotoId,
        urutan: lama?.urutan ?? (await gradeKomoditas(komoditas)).length,
        aktif: true,
        kecamatan: kecamatanSemua,
        diubahPada: pada,
        diubahOleh: _p.id,
        seqServer: lama?.seqServer,
      );
      await _db.into(_db.tabelStandarGrade).insertOnConflictUpdate(b);
      await _pencatat.catat(
        entitas: Entitas.standarGrade,
        id: id,
        data: PemetaSinkron.dataStandarGrade(b),
        kecamatan: kecamatanSemua,
        aksi: lama == null ? 'buat' : 'ubah',
        pada: pada,
        sebelum: lama == null ? null : PemetaSinkron.dataStandarGrade(lama),
        seqDasar: lama?.seqServer,
      );
    });
  }

  @override
  Future<void> catatUjiSilang({required String pembelianId, required String gradePetugas, required String gradePembeli, required String pembeli, String? catatan}) async {
    _wajib(Entitas.ujiSilang);
    if (pembeli.trim().length < 2) throw const GalatValidasi('Isi nama pembeli.', kolom: 'pembeli');
    final beli = await (_db.select(_db.tabelPembelian)..where((t) => t.id.equals(pembelianId))).getSingleOrNull();
    if (beli == null) throw const GalatPengguna('Pembelian tidak ditemukan.');
    final grade = {for (final g in await gradeKomoditas(beli.komoditas)) g.grade};
    if (!grade.contains(gradePetugas) || !grade.contains(gradePembeli)) throw const GalatValidasi('Pilih grade petugas dan pembeli.', kolom: 'grade');
    final pada = _pencatat.sekarang();
    await _db.transaction(() async {
      final b = BarisUjiSilang(
        id: _uuid.v4(),
        pembelianId: pembelianId,
        gradePetugas: gradePetugas,
        gradePembeli: gradePembeli,
        pembeli: pembeli.trim(),
        catatan: (catatan?.trim().isEmpty ?? true) ? null : catatan!.trim(),
        kecamatan: beli.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelUjiSilang).insert(b);
      await _pencatat.catat(entitas: Entitas.ujiSilang, id: b.id, data: PemetaSinkron.dataUjiSilang(b), kecamatan: b.kecamatan, aksi: 'buat', pada: pada);
    });
  }

  @override
  Stream<List<UjiSilang>> tontonUjiSilang() {
    final lintas = _p.peran.lintasKecamatan;
    return _db.customSelect(
      'SELECT u.*, p.no_nota, p.komoditas FROM uji_silang u LEFT JOIN pembelian p ON p.id = u.pembelian_id '
      '${lintas ? '' : 'WHERE u.kecamatan = ? '}ORDER BY u.diubah_pada DESC LIMIT 300',
      variables: [if (!lintas) Variable(_p.kecamatan)],
      readsFrom: {_db.tabelUjiSilang, _db.tabelPembelian},
    ).watch().map((l) => l.map((r) {
          final u = _db.tabelUjiSilang.map(r.data);
          return UjiSilang(
            id: u.id,
            pembelianId: u.pembelianId,
            gradePetugas: u.gradePetugas,
            gradePembeli: u.gradePembeli,
            pembeli: u.pembeli,
            pada: u.diubahPada,
            catatan: u.catatan,
            noNota: r.readNullable<String>('no_nota'),
            komoditas: r.readNullable<String>('komoditas'),
          );
        }).toList());
  }
}
