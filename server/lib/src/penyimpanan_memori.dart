import 'dart:async';

import 'package:nusarempah_protokol/protokol.dart';

import 'penyimpanan.dart';

/// Penyimpanan di memori. Dipakai untuk pengujian otomatis dan pengembangan
/// lokal. Tidak untuk produksi: data hilang saat server berhenti.
class PenyimpananMemori implements Penyimpanan, SesiPenyimpanan {
  PenyimpananMemori({DateTime Function()? jam}) : _jam = jam ?? (() => DateTime.now().toUtc());

  final DateTime Function() _jam;
  final _rekaman = <String, Rekaman>{};
  final _konflik = <Map<String, Object?>>[];
  final _pengguna = <String, Pengguna>{};
  final _foto = <String, List<int>>{};
  var _seq = 0;
  Future<void> _antrean = Future.value();

  String _kunci(String e, String id) => '$e/$id';

  @override
  Future<T> transaksi<T>(Future<T> Function(SesiPenyimpanan s) kerja) {
    final selesai = Completer<T>();
    _antrean = _antrean.then((_) async {
      final cadangan = Map<String, Rekaman>.of(_rekaman);
      final seqAwal = _seq;
      final konflikAwal = _konflik.length;
      try {
        selesai.complete(await kerja(this));
      } catch (e, st) {
        // rollback
        _rekaman
          ..clear()
          ..addAll(cadangan);
        _seq = seqAwal;
        _konflik.removeRange(konflikAwal, _konflik.length);
        selesai.completeError(e, st);
      }
    });
    return selesai.future;
  }

  @override
  Future<Rekaman?> ambil(String entitas, String id) async => _rekaman[_kunci(entitas, id)];

  @override
  Future<Rekaman> simpan(Rekaman r, {DateTime? diterimaPada}) async {
    final disimpan = r.salin(seq: ++_seq, diterimaServer: diterimaPada ?? _jam());
    _rekaman[_kunci(r.entitas, r.id)] = disimpan;
    return disimpan;
  }

  @override
  Future<void> catatKonflik({required Rekaman kalah, required Rekaman pemenang}) async {
    _konflik.add({'kalah': kalah.toJson(), 'pemenang': pemenang.toJson(), 'pada': _jam().toIso8601String()});
  }

  @override
  Future<List<Rekaman>> tarik({required int sejak, String? kecamatan, int batas = 500, Set<String> kecuali = const {}}) async {
    final l = _rekaman.values
        .where((r) => r.seq! > sejak && !kecuali.contains(r.entitas))
        .where((r) => kecamatan == null || r.kecamatan == kecamatan || r.kecamatan == kecamatanSemua)
        .toList()
      ..sort((a, b) => a.seq!.compareTo(b.seq!));
    return l.take(batas).toList();
  }

  @override
  Future<List<Rekaman>> semua(String entitas, {String? kecamatan}) async => _rekaman.values
      .where((r) => r.entitas == entitas && (kecamatan == null || r.kecamatan == kecamatan))
      .toList()
    ..sort((a, b) => a.seq!.compareTo(b.seq!));

  @override
  Future<List<Map<String, Object?>>> daftarKonflik() async => List.unmodifiable(_konflik);

  @override
  Future<Pengguna?> penggunaDariKode(String kode) async => _pengguna[kode];

  @override
  Future<void> simpanPengguna(Pengguna p) async => _pengguna[p.kode] = p;

  @override
  Future<List<Pengguna>> semuaPengguna() async => _pengguna.values.toList();

  @override
  Future<void> simpanFoto(String id, List<int> isi) async {
    _foto.putIfAbsent(id, () => List.unmodifiable(isi));
  }

  @override
  Future<List<int>?> ambilFoto(String id) async => _foto[id];

  @override
  Future<void> tutup() async {}
}
