import 'peran.dart';

/// Isi QR Code label batch (F11, N8). QR hanya berisi kode batch, tanpa data
/// pribadi petani (N9); rinciannya dibaca dari sistem oleh pengguna berhak.
abstract final class QrBatch {
  static const _awalan = 'nusarempah:batch:';

  /// Kode batch: `B-<kode pengguna>-<yymmdd>-<urut 3 angka>`.
  static final polaKode = RegExp(r'^B-[A-Z]{3}\d{2,3}-\d{6}-\d{3}$');

  static String isi(String kodeBatch) => '$_awalan$kodeBatch';

  /// Kode batch dari hasil pindai atau ketikan (label rusak, N7). Mengembalikan
  /// null jika bukan label batch NusaRempah.
  static String? kodeDari(String teks) {
    var t = teks.trim();
    if (t.toLowerCase().startsWith(_awalan)) t = t.substring(_awalan.length);
    t = t.toUpperCase();
    return polaKode.hasMatch(t) ? t : null;
  }
}

/// Alasan penolakan atau turun kelas dari pembeli (F8). Daftar tertutup supaya
/// bisa dianalisis Pareto (Soal 1c, Soal 8d).
enum AlasanTolak {
  kadarAir('kadar_air', 'Kadar air tinggi'),
  bendaAsing('benda_asing', 'Benda asing / kotoran'),
  ukuran('ukuran', 'Ukuran tidak sesuai'),
  lainnya('lainnya', 'Lainnya');

  const AlasanTolak(this.kode, this.label);
  final String kode;
  final String label;

  static AlasanTolak? dariKode(String? kode) => values.where((a) => a.kode == kode).firstOrNull;
}

/// Arah target indikator.
enum ArahTarget { paling, minimal }

/// Tujuh indikator MOV (Soal 1c) yang dipantau di dasbor (F14).
enum IndikatorMov {
  selisihStok('selisih_stok', 'Selisih stok', '%', ArahTarget.paling, 12, 8, 5, 'Logistik, diperiksa keuangan'),
  waktuBayar('waktu_bayar', 'Waktu pembayaran', 'hari', ArahTarget.paling, 14, 8, 5, 'Keuangan'),
  penolakanMutu('penolakan_mutu', 'Penolakan mutu', '%', ArahTarget.paling, 15, 12, 10, 'Petugas mutu'),
  cakupanTransaksi('cakupan_transaksi', 'Cakupan transaksi', '%', ArahTarget.minimal, 0, 60, 80, 'Manajer proyek, lalu admin koperasi'),
  ketertelusuran('ketertelusuran', 'Ketertelusuran batch', '%', ArahTarget.minimal, null, 70, 90, 'Petugas mutu'),
  transparansiHarga('transparansi_harga', 'Transparansi harga', '%', ArahTarget.minimal, null, null, 75, 'Sponsor, pelaksana independen'),
  biayaPerTransaksi('biaya_per_transaksi', 'Biaya per transaksi (indeks)', '', ArahTarget.paling, 100, 110, 100, 'Keuangan');

  const IndikatorMov(this.kode, this.nama, this.satuan, this.arah, this.baseline, this.target3, this.target6, this.penanggungJawab);
  final String kode;
  final String nama;
  final String satuan;
  final ArahTarget arah;

  /// Baseline dari kasus (null = diukur pada bulan pertama).
  final num? baseline;

  /// Target 3 bulan (null untuk transparansi: "naik 20 poin" dari survei awal).
  final num? target3;
  final num target6;
  final String penanggungJawab;

  /// Apakah [nilai] memenuhi [target].
  bool memenuhi(num nilai, num target) => arah == ArahTarget.paling ? nilai <= target : nilai >= target;
}

/// Angka bulanan yang diisi manual di dasbor (bukan dari transaksi).
enum JenisInput {
  /// Jumlah transaksi pembelian pilot menurut pencocokan nota dan bukti bayar
  /// (penyebut indikator cakupan).
  totalTransaksiPilot('total_transaksi_pilot', 'Jumlah transaksi pilot (dari nota)', 'transaksi', Peran.pengurus),

  /// Persentase petani yang memahami dasar harga, hasil survei pihak luar.
  surveiTransparansi('survei_transparansi', 'Hasil survei transparansi harga', '%', Peran.pengurus),
  biayaAdministrasi('biaya_administrasi', 'Biaya administrasi', 'Rp', Peran.keuangan),
  biayaKomunikasi('biaya_komunikasi', 'Biaya komunikasi (kuota, SMS/WA)', 'Rp', Peran.keuangan),
  biayaPerangkat('biaya_perangkat', 'Biaya perangkat', 'Rp', Peran.keuangan),
  biayaCloud('biaya_cloud', 'Biaya layanan cloud', 'Rp', Peran.keuangan),

  /// Biaya per transaksi sebelum sistem (indeks 100). Disimpan dengan bulan
  /// [bulanDasar].
  biayaDasarPerTransaksi('biaya_dasar_per_transaksi', 'Biaya per transaksi awal (baseline)', 'Rp', Peran.keuangan);

  const JenisInput(this.kode, this.label, this.satuan, this.pengisi);
  final String kode;
  final String label;
  final String satuan;

  /// Peran yang berhak mengisi (N4).
  final Peran pengisi;

  static const bulanDasar = 'dasar';
  static final polaBulan = RegExp(r'^\d{4}-(0[1-9]|1[0-2])$');

  static JenisInput? dariKode(String? kode) => values.where((j) => j.kode == kode).firstOrNull;

  static const komponenBiaya = [biayaAdministrasi, biayaKomunikasi, biayaPerangkat, biayaCloud];
}
