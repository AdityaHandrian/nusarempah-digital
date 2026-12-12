import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:uuid/uuid.dart';

import '../../fitur/autentikasi/domain/pengguna.dart';
import 'basis_data.dart';

/// Mencatat setiap perubahan data lokal ke jejak audit (N3) dan antrean
/// kirim (outbox, ADR 2). Harus dipanggil di dalam transaksi basis data yang
/// sama dengan perubahan datanya, supaya data, audit, dan antrean tidak pernah
/// berbeda.
class PencatatPerubahan {
  PencatatPerubahan(this._db, this._konteks, {DateTime Function()? jam}) : _jam = jam ?? (() => DateTime.now().toUtc());

  final BasisData _db;
  final KonteksPengguna _konteks;
  final DateTime Function() _jam;
  static const _uuid = Uuid();

  KonteksPengguna get konteks => _konteks;
  DateTime sekarang() => _jam();

  Future<void> catat({
    required String entitas,
    required String id,
    required Map<String, Object?> data,
    required String kecamatan,
    required String aksi,
    required DateTime pada,
    Map<String, Object?>? sebelum,
    int? seqDasar,
  }) async {
    final p = _konteks.pengguna;
    final rekaman = Rekaman(
      entitas: entitas,
      id: id,
      data: data,
      kecamatan: kecamatan,
      diubahPada: pada,
      diubahOleh: p.id,
      peran: p.peran,
      seqDasar: seqDasar,
    );
    await _antre(rekaman, gabungkan: Entitas.cari(entitas)?.sifat == SifatEntitas.master);

    // Jejak audit: siapa, kapan, dari perangkat mana, sebelum dan sesudah.
    final auditId = _uuid.v4();
    final audit = BarisAudit(
      id: auditId,
      entitas: entitas,
      entitasId: id,
      aksi: aksi,
      sebelum: sebelum == null ? null : jsonEncode(sebelum),
      sesudah: jsonEncode(data),
      oleh: p.id,
      peran: p.peran.kode,
      perangkatId: _konteks.perangkatId,
      kecamatan: kecamatan,
      pada: pada,
    );
    await _db.into(_db.tabelAudit).insert(audit);
    await _antre(
      Rekaman(
        entitas: Entitas.auditLog,
        id: auditId,
        data: {
          'entitas': entitas,
          'entitas_id': id,
          'aksi': aksi,
          'sebelum': sebelum,
          'sesudah': data,
          'perangkat_id': _konteks.perangkatId,
          'pada': pada.toIso8601String(),
        },
        kecamatan: kecamatan,
        diubahPada: pada,
        diubahOleh: p.id,
        peran: p.peran,
      ),
      gabungkan: false,
    );
  }

  /// Data master yang diubah berkali-kali saat offline cukup dikirim versi
  /// terakhirnya, dengan `seqDasar` dari perubahan pertama.
  Future<void> _antre(Rekaman r, {required bool gabungkan}) async {
    if (gabungkan) {
      final ada = await (_db.select(_db.tabelOutbox)
            ..where((o) => o.entitas.equals(r.entitas) & o.entitasId.equals(r.id) & o.status.equals('menunggu')))
          .getSingleOrNull();
      if (ada != null) {
        final lama = Rekaman.fromJson(Map<String, Object?>.from(jsonDecode(ada.muatan) as Map));
        final baru = Rekaman(
          entitas: r.entitas,
          id: r.id,
          data: r.data,
          kecamatan: r.kecamatan,
          diubahPada: r.diubahPada,
          diubahOleh: r.diubahOleh,
          peran: r.peran,
          seqDasar: lama.seqDasar,
        );
        await (_db.update(_db.tabelOutbox)..where((o) => o.urut.equals(ada.urut)))
            .write(TabelOutboxCompanion(muatan: Value(jsonEncode(baru.toJson()))));
        return;
      }
    }
    await _db.into(_db.tabelOutbox).insert(TabelOutboxCompanion.insert(
          entitas: r.entitas,
          entitasId: r.id,
          muatan: jsonEncode(r.toJson()),
          dibuatPada: _jam(),
        ));
  }
}
