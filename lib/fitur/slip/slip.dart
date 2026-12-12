import 'package:drift/drift.dart';

import '../../data/lokal/basis_data.dart';

/// Slip SMS/WhatsApp yang dikirim server ke petani (F10).
class Slip {
  const Slip({
    required this.id,
    required this.jenis,
    required this.refId,
    required this.status,
    required this.kanal,
    required this.isi,
    required this.pada,
    this.noNota,
    this.petaniNama,
    this.tujuan,
    this.keterangan,
  });
  final String id;
  final String jenis;
  final String refId;
  final String status;
  final String kanal;
  final String isi;
  final DateTime pada;
  final String? noNota;
  final String? petaniNama;
  final String? tujuan;
  final String? keterangan;
  bool get terkirim => status == 'terkirim';
}

/// Target AC iterasi 2: slip terkirim ≥ 95%.
const targetSlipTerkirimPersen = 95.0;

/// Slip tersinkron dari server, untuk dipantau pengurus dan keuangan.
class RepositoriSlip {
  RepositoriSlip(this._db);
  final BasisData _db;

  Stream<List<Slip>> tonton({String? status, int batas = 300}) {
    final q = _db.select(_db.tabelSlip)
      ..orderBy([(t) => OrderingTerm.desc(t.diubahPada)])
      ..limit(batas);
    if (status != null) q.where((t) => t.status.equals(status));
    return q.watch().map((l) => l
        .map((b) => Slip(
              id: b.id,
              jenis: b.jenis,
              refId: b.refId,
              status: b.status,
              kanal: b.kanal,
              isi: b.isi,
              pada: b.diubahPada,
              noNota: b.noNota,
              petaniNama: b.petaniNama,
              tujuan: b.tujuan,
              keterangan: b.keterangan,
            ))
        .toList());
  }

  /// Jumlah slip pembelian per status, untuk indikator terkirim.
  Stream<({int total, int terkirim})> tontonRingkasan() => _db
      .customSelect(
        "SELECT COUNT(*) AS total, SUM(CASE WHEN status = 'terkirim' THEN 1 ELSE 0 END) AS terkirim FROM slip WHERE jenis = 'pembelian'",
        readsFrom: {_db.tabelSlip},
      )
      .watchSingle()
      .map((r) => (total: r.read<int>('total'), terkirim: r.readNullable<int>('terkirim') ?? 0));
}
