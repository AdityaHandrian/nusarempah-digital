import '../../data/jarak_jauh/klien_api.dart';

/// Indikator acceptance criteria dari server (Soal 4c, Soal 5e). Dihitung di
/// server dari data semua perangkat, sehingga angkanya sama untuk semua peran.
class LayananLaporan {
  LayananLaporan(this._api);
  final KlienApi _api;

  Future<Map<String, Object?>> iterasi1() => _api.ambilJson('/v1/laporan/iterasi1');

  Future<Map<String, Object?>> iterasi2({int? totalPilot}) =>
      _api.ambilJson('/v1/laporan/iterasi2', {if (totalPilot != null) 'total_pilot': '$totalPilot'});

  /// Mode demo aktif di server (data contoh, simulasi bank).
  Future<bool> modeDemo() async {
    try {
      return (await _api.sehat())['demo'] == true;
    } on Object {
      return false;
    }
  }
}
