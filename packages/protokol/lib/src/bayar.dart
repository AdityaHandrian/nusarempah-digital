/// Status pembayaran satu pembelian (F5). Urutannya mengikuti alur di
/// dokumen: barang diterima gudang → diverifikasi dan disetujui keuangan →
/// masuk berkas transfer bank → dana masuk ke rekening petani (dicocokkan dari
/// mutasi bank, ADR 6).
enum StatusBayar {
  /// Barang belum diterima gudang; pembayaran belum bisa diproses.
  belumDiterima('belum_diterima', 'Belum diterima gudang'),

  /// Barang sudah diterima, menunggu verifikasi dan persetujuan keuangan.
  menunggu('menunggu', 'Menunggu persetujuan'),
  disetujui('disetujui', 'Disetujui, siap ditransfer'),
  diekspor('diekspor', 'Dikirim ke bank'),
  dibayar('dibayar', 'Sudah dibayar'),

  /// Transfer gagal (misalnya rekening salah); kembali perlu disetujui ulang.
  gagal('gagal', 'Transfer gagal'),

  /// Pembelian dibatalkan; tidak dibayar.
  batal('batal', 'Dibatalkan');

  const StatusBayar(this.kode, this.label);
  final String kode;
  final String label;

  static StatusBayar dariKode(String k) => values.firstWhere((s) => s.kode == k);

  /// Status yang dicatat sebagai peristiwa `status_bayar`.
  static const peristiwa = {disetujui, diekspor, dibayar, gagal};

  /// Peralihan yang sah dari status saat ini.
  bool bolehMenjadi(StatusBayar baru) => switch (baru) {
        disetujui => this == menunggu || this == gagal,
        diekspor => this == disetujui,
        dibayar => this == diekspor,
        gagal => this == diekspor,
        _ => false,
      };
}

/// Status pembayaran saat ini dari fakta-fakta yang ada.
StatusBayar statusBayarSaatIni({required bool dibatalkan, required bool diterima, String? peristiwaTerakhir}) {
  if (dibatalkan) return StatusBayar.batal;
  if (peristiwaTerakhir != null) return StatusBayar.dariKode(peristiwaTerakhir);
  return diterima ? StatusBayar.menunggu : StatusBayar.belumDiterima;
}
