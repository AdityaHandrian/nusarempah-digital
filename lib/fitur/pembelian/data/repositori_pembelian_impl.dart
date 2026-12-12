import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../../core/galat.dart';
import '../../../data/lokal/basis_data.dart';
import '../../../data/lokal/pencatat_perubahan.dart';
import '../../../data/sinkron/pemeta_sinkron.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../foto/layanan_foto.dart';
import '../../mutu/domain/mutu.dart';
import '../domain/pembelian.dart';

class RepositoriPembelianImpl implements RepositoriPembelian {
  RepositoriPembelianImpl(this._db, this._pencatat, this._mutu, this._foto);

  final BasisData _db;
  final PencatatPerubahan _pencatat;
  final RepositoriMutu _mutu;
  final LayananFoto _foto;
  static const _uuid = Uuid();

  Pengguna get _p => _pencatat.konteks.pengguna;

  @override
  Future<List<Komoditas>> daftarKomoditas() async => (await (_db.select(_db.tabelKomoditas)..orderBy([(t) => OrderingTerm.asc(t.nama)])).get())
      .map((k) => Komoditas(id: k.id, nama: k.nama, beratMinKg: k.beratMinKg, beratMaksKg: k.beratMaksKg, hargaMin: k.hargaMin, hargaMaks: k.hargaMaks))
      .toList();

  @override
  Future<Gudang?> gudangKecamatan() async {
    final g = await (_db.select(_db.tabelGudang)..where((t) => t.kecamatan.equals(_p.kecamatan))..limit(1)).getSingleOrNull();
    return g == null ? null : Gudang(id: g.id, nama: g.nama, kecamatan: g.kecamatan);
  }

  @override
  Future<PeringatanGanda?> cekGanda(DraftPembelian draft) async {
    final batas = _pencatat.sekarang().subtract(const Duration(minutes: 15));
    final l = await _query(where: 'p.petani_id = ? AND p.komoditas = ? AND p.berat_bersih_kg = ? AND p.diubah_pada >= ? AND b.id IS NULL',
        args: [Variable(draft.petaniId), Variable(draft.komoditasId), Variable(draft.beratBersihKg), Variable(batas)]);
    return l.isEmpty ? null : PeringatanGanda(l.first);
  }

  Future<String> _noNota(DateTime pada) async {
    final awalan = '${_p.kode}-${DateFormat('yyMMdd').format(pada.toLocal())}-';
    final n = await (_db.selectOnly(_db.tabelPembelian)
          ..addColumns([_db.tabelPembelian.id.count()])
          ..where(_db.tabelPembelian.noNota.like('$awalan%')))
        .map((r) => r.read(_db.tabelPembelian.id.count()) ?? 0)
        .getSingle();
    return '$awalan${(n + 1).toString().padLeft(3, '0')}';
  }

  @override
  Future<Pembelian> catat(DraftPembelian draft) async {
    if (!Entitas.cari(Entitas.pembelian)!.izinkan(_p.peran)) throw const GalatHakAkses();
    final komoditas = (await daftarKomoditas()).where((k) => k.id == draft.komoditasId).firstOrNull;
    draft.validasi(komoditas);
    final gudang = await gudangKecamatan();
    if (gudang == null) throw const GalatPengguna('Data gudang belum ada. Sinkronkan dulu saat ada sinyal.');
    final pada = _pencatat.sekarang();
    // Harga harus sama dengan tabel harga yang berlaku sekarang (F13).
    final harga = await _mutu.hargaBerlaku(komoditas!.id, draft.grade!, pada: pada);
    if (harga == null || harga.id != draft.hargaId || harga.hargaPerKg != draft.hargaPerKg) {
      throw const GalatValidasi('Tabel harga baru saja berubah. Periksa lagi harga sebelum menyimpan.', kolom: 'harga');
    }
    final id = await _db.transaction(() async {
      final petani = await (_db.select(_db.tabelPetani)..where((t) => t.id.equals(draft.petaniId!))).getSingleOrNull();
      if (petani == null) throw const GalatPengguna('Petani tidak ditemukan.');
      final foto = await _foto.simpanBaru(draft.fotoSampel!, jenis: 'sampel', kecamatan: petani.kecamatan, oleh: _p.id, pada: pada);
      final b = BarisPembelian(
        id: _uuid.v4(),
        noNota: await _noNota(pada),
        noNotaKertas: (draft.noNotaKertas?.trim().isEmpty ?? true) ? null : draft.noNotaKertas!.trim(),
        petaniId: petani.id,
        petaniKode: petani.kode,
        petaniNama: petani.nama,
        lahanId: draft.lahanId,
        desa: petani.desa,
        komoditas: komoditas.id,
        gudangId: gudang.id,
        beratKotorKg: draft.beratKotorKg!,
        potonganKg: draft.potonganKg,
        beratBersihKg: draft.beratBersihKg,
        hargaPerKg: draft.hargaPerKg!,
        totalRp: draft.totalRp,
        grade: draft.grade,
        hargaId: harga.id,
        fotoSampelId: foto.id,
        durasiCatatDetik: draft.durasiCatat.inSeconds,
        dicatatOlehKode: _p.kode,
        kecamatan: petani.kecamatan,
        diubahPada: pada,
        diubahOleh: _p.id,
      );
      await _db.into(_db.tabelPembelian).insert(b);
      // Metadata foto dikirim lebih dulu dari pembelian yang merujuknya.
      await _pencatat.catat(
          entitas: Entitas.foto,
          id: foto.id,
          data: PemetaSinkron.dataFoto(foto, pembelianId: b.id, komoditas: b.komoditas, grade: b.grade),
          kecamatan: b.kecamatan,
          aksi: 'buat',
          pada: pada);
      await _pencatat.catat(
          entitas: Entitas.pembelian, id: b.id, data: PemetaSinkron.dataPembelian(b), kecamatan: b.kecamatan, aksi: 'buat', pada: pada);
      return b.id;
    });
    return (await ambil(id))!;
  }

  @override
  Future<void> batalkan(String pembelianId, String alasan) async {
    if (!Entitas.cari(Entitas.pembatalan)!.izinkan(_p.peran)) throw const GalatHakAkses();
    if (alasan.trim().length < 5) throw const GalatValidasi('Tulis alasan pembatalan (minimal 5 huruf).', kolom: 'alasan');
    final beli = await ambil(pembelianId);
    if (beli == null) throw const GalatPengguna('Pembelian tidak ditemukan.');
    if (beli.status == StatusPembelian.dibatalkan) throw const GalatPengguna('Pembelian ini sudah dibatalkan.');
    if (beli.status == StatusPembelian.diterimaGudang) {
      throw const GalatPengguna('Pembelian sudah diterima gudang sehingga tidak bisa dibatalkan.');
    }
    if (_p.peran == Peran.agen && beli.dicatatOleh != _p.id) {
      throw const GalatHakAkses('Agen hanya boleh membatalkan pembelian yang dicatatnya sendiri.');
    }
    final pada = _pencatat.sekarang();
    await _db.transaction(() async {
      final b = BarisPembatalan(id: pembelianId, alasan: alasan.trim(), kecamatan: beli.kecamatan, diubahPada: pada, diubahOleh: _p.id);
      await _db.into(_db.tabelPembatalan).insert(b);
      await _pencatat.catat(
          entitas: Entitas.pembatalan, id: b.id, data: PemetaSinkron.dataPembatalan(b), kecamatan: b.kecamatan, aksi: 'batal', pada: pada);
    });
  }

  @override
  Future<Pembelian?> ambil(String id) async => (await _query(where: 'p.id = ?', args: [Variable(id)])).firstOrNull;

  @override
  Stream<List<Pembelian>> tonton({String? petaniId, StatusPembelian? status, StatusBayar? statusBayar, int batas = 200}) {
    final syarat = <String>[];
    final args = <Variable>[];
    if (!_p.peran.lintasKecamatan) {
      syarat.add('p.kecamatan = ?');
      args.add(Variable(_p.kecamatan));
    }
    if (petaniId != null) {
      syarat.add('p.petani_id = ?');
      args.add(Variable(petaniId));
    }
    switch (status) {
      case StatusPembelian.dibatalkan:
        syarat.add('b.id IS NOT NULL');
      case StatusPembelian.diterimaGudang:
        syarat.add('t.id IS NOT NULL AND b.id IS NULL');
      case StatusPembelian.menungguGudang:
        syarat.add('t.id IS NULL AND b.id IS NULL');
      case null:
        break;
    }
    const terakhir = '(SELECT s.status FROM status_bayar s WHERE s.pembelian_id = p.id ORDER BY s.urutan DESC LIMIT 1)';
    switch (statusBayar) {
      case null:
        break;
      case StatusBayar.batal:
        syarat.add('b.id IS NOT NULL');
      case StatusBayar.belumDiterima:
        syarat.add('t.id IS NULL AND b.id IS NULL AND $terakhir IS NULL');
      case StatusBayar.menunggu:
        syarat.add('t.id IS NOT NULL AND b.id IS NULL AND $terakhir IS NULL');
      default:
        syarat.add('b.id IS NULL AND $terakhir = ?');
        args.add(Variable(statusBayar.kode));
    }
    return _pilih(syarat.isEmpty ? '1=1' : syarat.join(' AND '), args, batas).watch().map((l) => l.map(_dariBaris).toList());
  }

  Future<List<Pembelian>> _query({required String where, required List<Variable> args}) async =>
      (await _pilih(where, args, 50).get()).map(_dariBaris).toList();

  Selectable<QueryRow> _pilih(String where, List<Variable> args, int batas) => _db.customSelect(
        'SELECT p.*, b.alasan AS alasan_batal, b.id AS batal_id, t.id AS terima_id, t.berat_terima_kg, t.grade_gudang, '
        ' (SELECT s.status FROM status_bayar s WHERE s.pembelian_id = p.id ORDER BY s.urutan DESC LIMIT 1) AS status_bayar, '
        ' (SELECT s.tanggal_bank FROM status_bayar s WHERE s.pembelian_id = p.id AND s.status = \'dibayar\' ORDER BY s.urutan DESC LIMIT 1) AS tanggal_bayar, '
        " (SELECT sl.status FROM slip sl WHERE sl.id = 'slip-pembelian-' || p.id) AS status_slip "
        'FROM pembelian p LEFT JOIN pembatalan b ON b.id = p.id LEFT JOIN penerimaan t ON t.id = p.id '
        'WHERE $where ORDER BY p.diubah_pada DESC LIMIT $batas',
        variables: args,
        readsFrom: {_db.tabelPembelian, _db.tabelPembatalan, _db.tabelPenerimaan, _db.tabelStatusBayar, _db.tabelSlip},
      );

  Pembelian _dariBaris(QueryRow r) {
    final b = _db.tabelPembelian.map(r.data);
    final batal = r.readNullable<String>('batal_id') != null;
    final terima = r.readNullable<String>('terima_id') != null;
    return Pembelian(
      id: b.id,
      noNota: b.noNota,
      noNotaKertas: b.noNotaKertas,
      petaniId: b.petaniId,
      petaniKode: b.petaniKode,
      petaniNama: b.petaniNama,
      lahanId: b.lahanId,
      desa: b.desa,
      kecamatan: b.kecamatan,
      komoditas: b.komoditas,
      gudangId: b.gudangId,
      beratKotorKg: b.beratKotorKg,
      potonganKg: b.potonganKg,
      beratBersihKg: b.beratBersihKg,
      hargaPerKg: b.hargaPerKg,
      totalRp: b.totalRp,
      durasiCatatDetik: b.durasiCatatDetik,
      dicatatPada: b.diubahPada,
      dicatatOleh: b.diubahOleh,
      dicatatOlehKode: b.dicatatOlehKode,
      status: batal ? StatusPembelian.dibatalkan : (terima ? StatusPembelian.diterimaGudang : StatusPembelian.menungguGudang),
      alasanBatal: r.readNullable<String>('alasan_batal'),
      beratTerimaKg: r.readNullable<double>('berat_terima_kg'),
      tersinkron: b.seqServer != null,
      grade: b.grade,
      hargaId: b.hargaId,
      fotoSampelId: b.fotoSampelId,
      gradeGudang: r.readNullable<String>('grade_gudang'),
      statusBayar: statusBayarSaatIni(dibatalkan: batal, diterima: terima, peristiwaTerakhir: r.readNullable<String>('status_bayar')),
      statusSlip: r.readNullable<String>('status_slip'),
      tanggalDibayar: switch (r.readNullable<int>('tanggal_bayar')) {
        final int t => DateTime.fromMillisecondsSinceEpoch(t * 1000, isUtc: true),
        null => null,
      },
    );
  }
}
