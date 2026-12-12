import 'peran.dart';

/// Satu rekaman yang dipertukarkan saat sinkronisasi.
///
/// [data] berisi seluruh kolom entitas (snapshot penuh, bukan selisih) supaya
/// pengiriman ulang aman dan idempoten.
class Rekaman {
  Rekaman({
    required this.entitas,
    required this.id,
    required this.data,
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    required this.peran,
    this.seqDasar,
    this.seq,
    this.diterimaServer,
  });

  final String entitas;

  /// ID dibuat oleh klien (UUID), sehingga pencatatan offline tidak butuh
  /// server dan pengiriman ulang tidak menggandakan data.
  final String id;
  final Map<String, Object?> data;

  /// Kecamatan pemilik data. Dipakai server untuk membatasi data yang ditarik
  /// oleh peran yang tidak lintas kecamatan (N4, N9).
  final String kecamatan;

  /// Waktu perubahan menurut jam perangkat (UTC).
  final DateTime diubahPada;
  final String diubahOleh;
  final Peran peran;

  /// Nomor urut server yang terakhir dilihat klien saat mengubah data master.
  /// Null berarti data baru.
  final int? seqDasar;

  /// Nomor urut server (diisi server).
  final int? seq;

  /// Waktu server menerima rekaman (diisi server). Dipakai mengukur
  /// "tersinkron dalam 24 jam" (N2) tanpa bergantung pada jam perangkat saja.
  final DateTime? diterimaServer;

  Map<String, Object?> toJson() => {
        'entitas': entitas,
        'id': id,
        'data': data,
        'kecamatan': kecamatan,
        'diubah_pada': diubahPada.toUtc().toIso8601String(),
        'diubah_oleh': diubahOleh,
        'peran': peran.kode,
        if (seqDasar != null) 'seq_dasar': seqDasar,
        if (seq != null) 'seq': seq,
        if (diterimaServer != null) 'diterima_server': diterimaServer!.toUtc().toIso8601String(),
      };

  factory Rekaman.fromJson(Map<String, Object?> j) => Rekaman(
        entitas: j['entitas']! as String,
        id: j['id']! as String,
        data: Map<String, Object?>.from(j['data']! as Map),
        kecamatan: j['kecamatan']! as String,
        diubahPada: DateTime.parse(j['diubah_pada']! as String).toUtc(),
        diubahOleh: j['diubah_oleh']! as String,
        peran: Peran.dariKode(j['peran']! as String),
        seqDasar: (j['seq_dasar'] as num?)?.toInt(),
        seq: (j['seq'] as num?)?.toInt(),
        diterimaServer: j['diterima_server'] == null ? null : DateTime.parse(j['diterima_server']! as String).toUtc(),
      );

  Rekaman salin({int? seq, DateTime? diterimaServer}) => Rekaman(
        entitas: entitas,
        id: id,
        data: data,
        kecamatan: kecamatan,
        diubahPada: diubahPada,
        diubahOleh: diubahOleh,
        peran: peran,
        seqDasar: seqDasar,
        seq: seq ?? this.seq,
        diterimaServer: diterimaServer ?? this.diterimaServer,
      );
}

/// Status hasil pengiriman satu rekaman.
enum StatusKirim {
  /// Diterima dan disimpan (atau sudah ada dengan isi sama: idempoten).
  diterima,

  /// Kalah dalam konflik. [HasilKirim.pemenang] berisi data yang berlaku.
  kalah,

  /// Ditolak karena tidak berizin atau tidak valid. Tidak akan dicoba ulang.
  ditolak,
}

class HasilKirim {
  HasilKirim({required this.entitas, required this.id, required this.status, this.seq, this.pemenang, this.alasan});

  final String entitas;
  final String id;
  final StatusKirim status;
  final int? seq;
  final Rekaman? pemenang;
  final String? alasan;

  Map<String, Object?> toJson() => {
        'entitas': entitas,
        'id': id,
        'status': status.name,
        if (seq != null) 'seq': seq,
        if (pemenang != null) 'pemenang': pemenang!.toJson(),
        if (alasan != null) 'alasan': alasan,
      };

  factory HasilKirim.fromJson(Map<String, Object?> j) => HasilKirim(
        entitas: j['entitas']! as String,
        id: j['id']! as String,
        status: StatusKirim.values.byName(j['status']! as String),
        seq: (j['seq'] as num?)?.toInt(),
        pemenang: j['pemenang'] == null ? null : Rekaman.fromJson(Map<String, Object?>.from(j['pemenang']! as Map)),
        alasan: j['alasan'] as String?,
      );
}
