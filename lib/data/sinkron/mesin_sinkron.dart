import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../core/galat.dart';
import '../../fitur/autentikasi/domain/pengguna.dart';
import '../jarak_jauh/klien_api.dart';
import '../lokal/basis_data.dart';
import 'pemeta_sinkron.dart';

/// Ringkasan satu putaran sinkronisasi.
class HasilSinkron {
  const HasilSinkron({required this.berhasil, required this.terkirim, required this.ditarik, required this.ditolak, this.galat});
  final bool berhasil;
  final int terkirim;
  final int ditarik;
  final int ditolak;
  final GalatPengguna? galat;
}

/// Sinkronisasi offline-first (ADR 2, ADR 6, N1, N2).
///
/// 1. **Kirim**: antrean outbox dikirim bertahap (paket kecil, cocok untuk
///    sinyal lemah). Paket yang berhasil langsung dihapus dari antrean,
///    sehingga putus di tengah jalan tidak mengulang dari awal.
/// 2. **Tarik**: perubahan dari server diambil sejak nomor urut terakhir.
///    Data lokal yang masih menunggu dikirim tidak ditimpa.
class MesinSinkron {
  MesinSinkron({
    required BasisData db,
    required KlienApi api,
    required PemetaSinkron pemeta,
    required KonteksPengguna konteks,
    DateTime Function()? jam,
    this.ukuranPaket = 50,
    Future<int> Function()? unggahFoto,
  })  : _unggahFoto = unggahFoto,
        _db = db,
        _api = api,
        _pemeta = pemeta,
        _konteks = konteks,
        _jam = jam ?? (() => DateTime.now().toUtc());

  final BasisData _db;
  final KlienApi _api;
  final PemetaSinkron _pemeta;
  final KonteksPengguna _konteks;
  final DateTime Function() _jam;
  final int ukuranPaket;

  /// Mengunggah foto tertunda sebelum data dikirim (F7).
  final Future<int> Function()? _unggahFoto;

  static const kunciSeqTarik = 'seq_tarik';
  static const kunciTerakhirBerhasil = 'sinkron_terakhir_berhasil';

  Future<HasilSinkron>? _berjalan;

  /// Menjalankan sinkronisasi. Panggilan bersamaan digabung menjadi satu.
  Future<HasilSinkron> jalankan() => _berjalan ??= _jalankan().whenComplete(() => _berjalan = null);

  Future<HasilSinkron> _jalankan() async {
    final mulai = _jam();
    var terkirim = 0, ditarik = 0, ditolak = 0;
    GalatPengguna? galat;
    try {
      await _unggahFoto?.call();
      final k = await _kirim();
      terkirim = k.terkirim;
      ditolak = k.ditolak;
      ditarik = await _tarik();
      await _db.tulisMeta(kunciTerakhirBerhasil, _jam().toIso8601String());
    } on GalatPengguna catch (e) {
      galat = e;
    }
    await _catatLog(mulai, terkirim, ditarik, ditolak, galat);
    return HasilSinkron(berhasil: galat == null, terkirim: terkirim, ditarik: ditarik, ditolak: ditolak, galat: galat);
  }

  Future<({int terkirim, int ditolak})> _kirim() async {
    var terkirim = 0, ditolak = 0;
    while (true) {
      final antre = await (_db.select(_db.tabelOutbox)
            ..where((o) => o.status.equals('menunggu'))
            ..orderBy([(o) => OrderingTerm.asc(o.urut)])
            ..limit(ukuranPaket))
          .get();
      if (antre.isEmpty) break;
      final rekaman = antre.map((o) => Rekaman.fromJson(Map<String, Object?>.from(jsonDecode(o.muatan) as Map))).toList();
      final List<HasilKirim> hasil;
      try {
        hasil = await _api.kirim(rekaman);
      } on GalatPengguna catch (e) {
        await (_db.update(_db.tabelOutbox)..where((o) => o.urut.isIn(antre.map((a) => a.urut))))
            .write(TabelOutboxCompanion.custom(percobaan: _db.tabelOutbox.percobaan + const Constant(1), galatTerakhir: Variable(e.pesan)));
        rethrow;
      }
      await _db.transaction(() async {
        for (var i = 0; i < antre.length; i++) {
          final o = antre[i];
          final h = hasil.firstWhere((x) => x.entitas == o.entitas && x.id == o.entitasId,
              orElse: () => HasilKirim(entitas: o.entitas, id: o.entitasId, status: StatusKirim.ditolak, alasan: 'Tidak ada jawaban server'));
          switch (h.status) {
            case StatusKirim.diterima:
              terkirim++;
              await _selesaikan(o, h.seq);
              if (h.seq != null) await _pemeta.tandaiSeq(o.entitas, o.entitasId, h.seq!);
            case StatusKirim.kalah:
              // Versi lain menang (mis. data gudang). Terapkan versi pemenang.
              terkirim++;
              await _selesaikan(o, null);
              if (h.pemenang != null) await _pemeta.terapkan(h.pemenang!);
            case StatusKirim.ditolak:
              ditolak++;
              await (_db.update(_db.tabelOutbox)..where((x) => x.urut.equals(o.urut)))
                  .write(TabelOutboxCompanion(status: const Value('ditolak'), alasanTolak: Value(h.alasan)));
              await _pemeta.hapusYangDitolak(o.entitas, o.entitasId);
          }
        }
      });
    }
    return (terkirim: terkirim, ditolak: ditolak);
  }

  /// Menghapus baris antrean yang sudah terkirim. Jika baris itu diubah lagi
  /// selama pengiriman (data master), baris dipertahankan dengan seqDasar baru.
  Future<void> _selesaikan(BarisOutbox terkirim, int? seqBaru) async {
    final kini = await (_db.select(_db.tabelOutbox)..where((x) => x.urut.equals(terkirim.urut))).getSingleOrNull();
    if (kini == null) return;
    if (kini.muatan == terkirim.muatan || seqBaru == null) {
      await (_db.delete(_db.tabelOutbox)..where((x) => x.urut.equals(terkirim.urut))).go();
      return;
    }
    final j = Map<String, Object?>.from(jsonDecode(kini.muatan) as Map)..['seq_dasar'] = seqBaru;
    await (_db.update(_db.tabelOutbox)..where((x) => x.urut.equals(terkirim.urut)))
        .write(TabelOutboxCompanion(muatan: Value(jsonEncode(j))));
  }

  Future<int> _tarik() async {
    var sejak = int.tryParse(await _db.bacaMeta(kunciSeqTarik) ?? '') ?? 0;
    var jumlah = 0;
    while (true) {
      final h = await _api.tarik(sejak);
      await _db.transaction(() async {
        final tertunda = {
          for (final o in await (_db.select(_db.tabelOutbox)..where((o) => o.status.equals('menunggu'))).get()) '${o.entitas}/${o.entitasId}',
        };
        for (final r in h.rekaman) {
          if (tertunda.contains('${r.entitas}/${r.id}')) continue;
          await _pemeta.terapkan(r);
          jumlah++;
        }
        await _db.tulisMeta(kunciSeqTarik, '${h.seqAkhir}');
      });
      sejak = h.seqAkhir;
      if (!h.masihAda) break;
    }
    return jumlah;
  }

  Future<void> _catatLog(DateTime mulai, int terkirim, int ditarik, int ditolak, GalatPengguna? galat) async {
    final selesai = _jam();
    final id = const Uuid().v4();
    final berhasil = galat == null;
    await _db.into(_db.tabelLogSinkron).insert(BarisLogSinkron(
        id: id, mulai: mulai, selesai: selesai, berhasil: berhasil, terkirim: terkirim, ditarik: ditarik, ditolak: ditolak, galat: galat?.pesan));
    // Log dikirim ke server pada putaran berikutnya (pembelajaran iterasi 1:
    // "mencatat kegagalan sinkronisasi").
    final p = _konteks.pengguna;
    await _db.into(_db.tabelOutbox).insert(TabelOutboxCompanion.insert(
          entitas: Entitas.logSinkron,
          entitasId: id,
          dibuatPada: selesai,
          muatan: jsonEncode(Rekaman(
            entitas: Entitas.logSinkron,
            id: id,
            data: {
              'mulai': mulai.toIso8601String(),
              'selesai': selesai.toIso8601String(),
              'berhasil': berhasil,
              'terkirim': terkirim,
              'ditarik': ditarik,
              'ditolak': ditolak,
              'galat': galat?.pesan,
              'perangkat_id': _konteks.perangkatId,
            },
            kecamatan: p.kecamatan,
            diubahPada: selesai,
            diubahOleh: p.id,
            peran: p.peran,
          ).toJson()),
        ));
  }
}

/// Status antrean untuk ditampilkan (N2).
class StatusAntrean {
  const StatusAntrean({required this.menunggu, required this.ditolak, this.tertuaSejak, this.terakhirBerhasil});
  final int menunggu;
  final int ditolak;
  final DateTime? tertuaSejak;
  final DateTime? terakhirBerhasil;

  /// Ada data yang belum terkirim lebih dari [batas] (N2: ≤ 24 jam).
  bool terlambat(DateTime sekarang, Duration batas) => tertuaSejak != null && sekarang.difference(tertuaSejak!) > batas;
}

Stream<StatusAntrean> tontonStatusAntrean(BasisData db) {
  final q = db.customSelect(
    "SELECT "
    "(SELECT COUNT(*) FROM outbox WHERE status = 'menunggu' AND entitas NOT IN ('audit_log','log_sinkron')) AS menunggu, "
    "(SELECT COUNT(*) FROM outbox WHERE status = 'ditolak') AS ditolak, "
    "(SELECT MIN(dibuat_pada) FROM outbox WHERE status = 'menunggu') AS tertua, "
    "(SELECT nilai FROM meta WHERE kunci = '${MesinSinkron.kunciTerakhirBerhasil}') AS terakhir",
    readsFrom: {db.tabelOutbox, db.tabelMeta},
  );
  return q.watchSingle().map((r) {
    final tertua = r.readNullable<int>('tertua');
    final terakhir = r.readNullable<String>('terakhir');
    return StatusAntrean(
      menunggu: r.read<int>('menunggu'),
      ditolak: r.read<int>('ditolak'),
      tertuaSejak: tertua == null ? null : DateTime.fromMillisecondsSinceEpoch(tertua * 1000, isUtc: true),
      terakhirBerhasil: terakhir == null ? null : DateTime.parse(terakhir),
    );
  });
}
