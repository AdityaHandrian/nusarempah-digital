/// Peran pengguna (N4: hak akses berbeda untuk pencatat, gudang, keuangan,
/// dan pengurus).
enum Peran {
  /// Agen pengumpul atau petugas pencatat pembelian di lapangan (ADR 3).
  agen('agen', 'Agen pencatat', 1),

  /// Petugas gudang: penerimaan, stok, stock opname.
  gudang('gudang', 'Petugas gudang', 2),

  /// Bagian keuangan: pembayaran ke petani.
  keuangan('keuangan', 'Keuangan', 1),

  /// Pengurus koperasi: pemantauan dan pengelolaan akun.
  pengurus('pengurus', 'Pengurus', 3);

  const Peran(this.kode, this.label, this.peringkatKonflik);

  /// Kode yang disimpan dan dikirim lewat API.
  final String kode;

  /// Label berbahasa Indonesia untuk antarmuka (N7).
  final String label;

  /// Peringkat saat konflik data master. Nilai lebih tinggi menang.
  /// Gudang di atas agen sesuai aturan "data gudang menang" (R1).
  final int peringkatKonflik;

  static Peran dariKode(String kode) => Peran.values.firstWhere(
        (p) => p.kode == kode,
        orElse: () => throw ArgumentError('Peran tidak dikenal: $kode'),
      );

  /// Peran yang melihat data semua kecamatan. Peran lain hanya kecamatannya.
  bool get lintasKecamatan => this == Peran.keuangan || this == Peran.pengurus;
}
