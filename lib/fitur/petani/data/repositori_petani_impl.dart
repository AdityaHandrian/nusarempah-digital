import 'package:drift/drift.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../../core/galat.dart';
import '../../../core/keamanan/penyandi.dart';
import '../../../data/lokal/basis_data.dart';
import '../../../data/lokal/pencatat_perubahan.dart';
import '../../../data/sinkron/pemeta_sinkron.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/petani.dart';

class RepositoriPetaniImpl implements RepositoriPetani {
  RepositoriPetaniImpl(this._db, this._pencatat, this._penyandi);

  final BasisData _db;
  final PencatatPerubahan _pencatat;
  final PenyandiData _penyandi;
  static const _uuid = Uuid();

  Pengguna get _p => _pencatat.konteks.pengguna;

  Future<Petani> _keDomain(BarisPetani b) async => Petani(
        id: b.id,
        kode: b.kode,
        nama: b.nama,
        nik: await _penyandi.buka(b.nikSandi),
        telepon: await _penyandi.buka(b.teleponSandi),
        bank: b.bank,
        noRekening: await _penyandi.buka(b.rekeningSandi),
        namaRekening: b.namaRekening,
        desa: b.desa,
        kecamatan: b.kecamatan,
        kelompokTani: b.kelompokTani,
        persetujuanData: b.persetujuanData,
        persetujuanPada: b.persetujuanPada,
        aktif: b.aktif,
        seqServer: b.seqServer,
      );

  /// Daftar tanpa membuka NIK/telepon (lebih cepat untuk ponsel kelas bawah, N6).
  Petani _ringkas(BarisPetani b) => Petani(
        id: b.id,
        kode: b.kode,
        nama: b.nama,
        desa: b.desa,
        kecamatan: b.kecamatan,
        kelompokTani: b.kelompokTani,
        persetujuanData: b.persetujuanData,
        aktif: b.aktif,
        seqServer: b.seqServer,
      );

  @override
  Stream<List<Petani>> tonton({String cari = ''}) {
    final q = _db.select(_db.tabelPetani)..where((t) => t.aktif.equals(true));
    final c = cari.trim();
    if (c.isNotEmpty) {
      q.where((t) => t.nama.like('%$c%') | t.kode.like('%$c%') | t.desa.like('%$c%'));
    }
    if (!_p.peran.lintasKecamatan) q.where((t) => t.kecamatan.equals(_p.kecamatan));
    q
      ..orderBy([(t) => OrderingTerm.asc(t.nama)])
      ..limit(300);
    return q.watch().map((l) => l.map(_ringkas).toList());
  }

  @override
  Future<Petani?> ambil(String id) async {
    final b = await (_db.select(_db.tabelPetani)..where((t) => t.id.equals(id))).getSingleOrNull();
    return b == null ? null : _keDomain(b);
  }

  @override
  Future<List<KemungkinanGanda>> cariGanda(DraftPetani draft) async {
    final hasil = <KemungkinanGanda>[];
    final nik = draft.nik?.trim() ?? '';
    if (nik.isNotEmpty) {
      final idx = await _penyandi.indeks(nik);
      for (final b in await (_db.select(_db.tabelPetani)..where((t) => t.nikIndeks.equals(idx!))).get()) {
        if (b.id != draft.id) hasil.add(KemungkinanGanda(_ringkas(b), 'NIK sama'));
      }
    }
    final sama = await (_db.select(_db.tabelPetani)
          ..where((t) => t.nama.lower().equals(draft.nama.trim().toLowerCase()) & t.desa.lower().equals(draft.desa.trim().toLowerCase())))
        .get();
    for (final b in sama) {
      if (b.id != draft.id && !hasil.any((h) => h.petani.id == b.id)) hasil.add(KemungkinanGanda(_ringkas(b), 'Nama dan desa sama'));
    }
    return hasil;
  }

  Future<String> _kodeBaru() async {
    // Kode unik tanpa server: kode pengguna + urutan di perangkat ini.
    final awalan = 'P-${_p.kode}-';
    final n = await (_db.selectOnly(_db.tabelPetani)
          ..addColumns([_db.tabelPetani.id.count()])
          ..where(_db.tabelPetani.kode.like('$awalan%')))
        .map((r) => r.read(_db.tabelPetani.id.count()) ?? 0)
        .getSingle();
    return '$awalan${(n + 1).toString().padLeft(4, '0')}';
  }

  @override
  Future<Petani> simpan(DraftPetani draft) async {
    if (!Entitas.cari(Entitas.petani)!.izinkan(_p.peran)) throw const GalatHakAkses();
    draft.validasi();
    final pada = _pencatat.sekarang();
    final nik = (draft.nik?.trim().isEmpty ?? true) ? null : draft.nik!.trim();
    final telp = (draft.telepon?.trim().isEmpty ?? true) ? null : draft.telepon!.replaceAll(RegExp(r'[\s-]'), '');
    final rek = (draft.noRekening?.trim().isEmpty ?? true) ? null : draft.noRekening!.replaceAll(RegExp(r'[\s-]'), '');
    String? kosong(String? s) => (s?.trim().isEmpty ?? true) ? null : s!.trim();
    return _db.transaction(() async {
      final lama = draft.id == null ? null : await (_db.select(_db.tabelPetani)..where((t) => t.id.equals(draft.id!))).getSingleOrNull();
      if (draft.id != null && lama == null) throw const GalatPengguna('Petani tidak ditemukan.');
      final baris = BarisPetani(
        id: lama?.id ?? _uuid.v4(),
        kode: lama?.kode ?? await _kodeBaru(),
        nama: draft.nama.trim(),
        nikSandi: await _penyandi.sandikan(nik),
        nikIndeks: await _penyandi.indeks(nik),
        teleponSandi: await _penyandi.sandikan(telp),
        bank: rek == null ? null : kosong(draft.bank),
        rekeningSandi: await _penyandi.sandikan(rek),
        namaRekening: rek == null ? null : (kosong(draft.namaRekening) ?? draft.nama.trim()),
        desa: draft.desa.trim(),
        kelompokTani: (draft.kelompokTani?.trim().isEmpty ?? true) ? null : draft.kelompokTani!.trim(),
        persetujuanData: true,
        persetujuanPada: lama?.persetujuanPada ?? pada,
        aktif: true,
        kecamatan: lama?.kecamatan ?? _p.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
        seqServer: lama?.seqServer,
      );
      await _db.into(_db.tabelPetani).insertOnConflictUpdate(baris);
      await _pencatat.catat(
        entitas: Entitas.petani,
        id: baris.id,
        data: PemetaSinkron.dataPetani(baris, nik: nik, telepon: telp, rekening: rek),
        kecamatan: baris.kecamatan,
        aksi: lama == null ? 'buat' : 'ubah',
        pada: pada,
        sebelum: lama == null
            ? null
            : PemetaSinkron.dataPetani(lama,
                nik: await _penyandi.buka(lama.nikSandi),
                telepon: await _penyandi.buka(lama.teleponSandi),
                rekening: await _penyandi.buka(lama.rekeningSandi)),
        seqDasar: lama?.seqServer,
      );
      return _keDomain(baris);
    });
  }

  Lahan _lahan(BarisLahan b) => Lahan(
      id: b.id, petaniId: b.petaniId, nama: b.nama, desa: b.desa, luasHa: b.luasHa, komoditas: b.komoditas, jumlahPohon: b.jumlahPohon, aktif: b.aktif, seqServer: b.seqServer);

  @override
  Stream<List<Lahan>> tontonLahan(String petaniId) =>
      (_db.select(_db.tabelLahan)..where((t) => t.petaniId.equals(petaniId) & t.aktif.equals(true))).watch().map((l) => l.map(_lahan).toList());

  @override
  Future<Lahan> simpanLahan(DraftLahan draft) async {
    if (!Entitas.cari(Entitas.lahan)!.izinkan(_p.peran)) throw const GalatHakAkses();
    draft.validasi();
    final pada = _pencatat.sekarang();
    return _db.transaction(() async {
      final petani = await (_db.select(_db.tabelPetani)..where((t) => t.id.equals(draft.petaniId))).getSingleOrNull();
      if (petani == null) throw const GalatPengguna('Petani tidak ditemukan.');
      final lama = draft.id == null ? null : await (_db.select(_db.tabelLahan)..where((t) => t.id.equals(draft.id!))).getSingleOrNull();
      final b = BarisLahan(
        id: lama?.id ?? _uuid.v4(),
        petaniId: draft.petaniId,
        nama: draft.nama.trim(),
        desa: draft.desa.trim(),
        luasHa: draft.luasHa!,
        komoditas: draft.komoditas!,
        jumlahPohon: draft.jumlahPohon,
        aktif: true,
        kecamatan: petani.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
        seqServer: lama?.seqServer,
      );
      await _db.into(_db.tabelLahan).insertOnConflictUpdate(b);
      await _pencatat.catat(
        entitas: Entitas.lahan,
        id: b.id,
        data: PemetaSinkron.dataLahan(b),
        kecamatan: b.kecamatan,
        aksi: lama == null ? 'buat' : 'ubah',
        pada: pada,
        sebelum: lama == null ? null : PemetaSinkron.dataLahan(lama),
        seqDasar: lama?.seqServer,
      );
      return _lahan(b);
    });
  }
}
