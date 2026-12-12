import '../../data/jarak_jauh/klien_api.dart';

/// Hasil ekspor berkas transfer bank (F6).
class HasilEkspor {
  const HasilEkspor({required this.batch, required this.csv, required this.jumlah, required this.totalRp, required this.tanpaRekening});
  final String batch;
  final String csv;
  final int jumlah;
  final int totalRp;

  /// Nomor nota yang dilewati karena petaninya belum punya rekening.
  final List<String> tanpaRekening;
}

/// Hasil impor mutasi bank (F6).
class HasilImporMutasi {
  const HasilImporMutasi({required this.dibayar, required this.gagal, required this.sudahTercatat, required this.tidakCocok});
  final int dibayar;
  final int gagal;
  final int sudahTercatat;
  final List<String> tidakCocok;
}

/// Proses pembayaran oleh bagian keuangan (F5, F6). Persetujuan, ekspor,
/// dan impor mutasi dikerjakan di server supaya satu sumber kebenaran dan
/// punya jejak audit; status hasilnya ikut tersinkron ke semua perangkat.
/// Keuangan bekerja dari kantor koperasi, jadi fitur ini butuh sinyal.
class LayananPembayaran {
  LayananPembayaran(this._api);
  final KlienApi _api;

  Future<({int disetujui, List<String> dilewati})> setujui(List<String> pembelianId) async {
    final j = await _api.kirimJson('/v1/bayar/setujui', {'pembelian_id': pembelianId});
    return (disetujui: (j['disetujui']! as num).toInt(), dilewati: (j['dilewati']! as List).cast<String>());
  }

  Future<HasilEkspor> ekspor() async {
    final j = await _api.kirimJson('/v1/bayar/ekspor');
    return HasilEkspor(
      batch: j['batch']! as String,
      csv: j['csv']! as String,
      jumlah: (j['jumlah']! as num).toInt(),
      totalRp: (j['total_rp']! as num).toInt(),
      tanpaRekening: (j['tanpa_rekening']! as List).cast<String>(),
    );
  }

  Future<HasilImporMutasi> imporMutasi(String csv) async {
    final j = await _api.kirimTeks('/v1/bayar/impor-mutasi', csv);
    return HasilImporMutasi(
      dibayar: (j['dibayar']! as num).toInt(),
      gagal: (j['gagal']! as num).toInt(),
      sudahTercatat: (j['sudah_tercatat']! as num).toInt(),
      tidakCocok: (j['tidak_cocok']! as List).cast<String>(),
    );
  }

  /// Khusus server mode demo: berkas mutasi tiruan untuk pembayaran yang
  /// sedang diekspor.
  Future<String> simulasiMutasiBank() => _api.kirimTerimaTeks('/v1/bayar/simulasi-bank');
}
