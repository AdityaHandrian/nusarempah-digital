import 'peran.dart';

/// Sifat entitas terhadap sinkronisasi.
enum SifatEntitas {
  /// Data master yang boleh diubah (petani, lahan). Konflik diselesaikan
  /// dengan [pilihPemenang].
  master,

  /// Catatan transaksi yang tidak boleh diubah setelah dibuat (append-only).
  /// Koreksi dilakukan dengan catatan baru, misalnya pembatalan (N3, R6).
  catatan,

  /// Data acuan yang hanya dikelola server (gudang, komoditas).
  acuan,
}

/// Definisi satu jenis entitas yang disinkronkan.
class DefinisiEntitas {
  const DefinisiEntitas(this.nama, this.sifat, this.bolehKirim, {this.ditarikKlien = true});

  /// Nama entitas di API dan basis data.
  final String nama;
  final SifatEntitas sifat;

  /// Peran yang boleh mengirim (membuat/mengubah) entitas ini (N4).
  final Set<Peran> bolehKirim;

  /// False untuk catatan yang hanya perlu ada di server (jejak audit, log
  /// sinkron), supaya kuota perangkat tidak terbuang (N11).
  final bool ditarikKlien;

  bool izinkan(Peran p) => bolehKirim.contains(p);
}

/// Penanda kecamatan untuk data yang berlaku di semua kecamatan (data acuan).
const kecamatanSemua = '*';

/// Daftar entitas yang disinkronkan.
abstract final class Entitas {
  // --- Iterasi 1: pencatatan (F1–F4, N3) ---
  static const petani = 'petani';
  static const lahan = 'lahan';
  static const pembelian = 'pembelian';
  static const pembatalan = 'pembatalan';
  static const penerimaan = 'penerimaan';
  static const mutasiStok = 'mutasi_stok';
  static const opname = 'opname';
  static const auditLog = 'audit_log';
  static const logSinkron = 'log_sinkron';
  static const gudang = 'gudang';
  static const komoditas = 'komoditas';

  // --- Iterasi 2: mutu, harga, pembayaran (F5–F7, F9, F10, F13) ---
  /// Harga per grade yang diumumkan (F13). Tiap perubahan harga = catatan
  /// baru dengan tanggal berlaku, sehingga riwayat harga transparan.
  static const harga = 'harga';

  /// Standar grading per komoditas dengan kriteria dan foto panduan (F7).
  static const standarGrade = 'standar_grade';

  /// Metadata foto (sampel pembelian atau panduan grading). Isi foto dikirim
  /// lewat endpoint terpisah.
  static const foto = 'foto';

  /// Uji silang grading petugas vs pembeli pada sampel (AC iterasi 2).
  static const ujiSilang = 'uji_silang';

  /// Slip ke petani (F10). Dibuat dan dikirim oleh server, bukan perangkat
  /// agen, supaya menjadi kontrol silang (R6).
  static const slip = 'slip';

  /// Riwayat status pembayaran per pembelian (F5, F6). Dibuat server dari
  /// tindakan keuangan (setujui, ekspor ke bank, impor mutasi bank).
  static const statusBayar = 'status_bayar';

  // --- Iterasi 3: ketertelusuran, pengiriman, dasbor (F8, F11, F12, F14) ---
  /// Batch gudang berisi daftar pembelian asal, diberi label QR (F11, ADR 5).
  static const batch = 'batch';

  /// Pengiriman batch ke pembeli, sekaligus stok keluar (F12).
  static const pengiriman = 'pengiriman';

  /// Hasil penerimaan pembeli per pengiriman beserta alasan penolakan (F8).
  static const hasilPembeli = 'hasil_pembeli';

  /// Uji telusur batch sampai ke petani dan lahan (indikator ketertelusuran).
  static const ujiTelusur = 'uji_telusur';

  /// Angka bulanan yang tidak berasal dari transaksi (biaya, survei, jumlah
  /// nota pilot) untuk dasbor MOV (F14). Diisi lewat API, hanya di server.
  static const inputIndikator = 'input_indikator';

  /// Indeks keunikan di server (satu pembelian hanya di satu batch, satu
  /// batch hanya sekali dikirim). Tidak pernah dikirim ke perangkat.
  static const indeksUnik = 'indeks_unik';

  static const _pencatat = {Peran.agen, Peran.gudang};
  static const _semua = {Peran.agen, Peran.gudang, Peran.keuangan, Peran.pengurus};

  static const Map<String, DefinisiEntitas> semua = {
    petani: DefinisiEntitas(petani, SifatEntitas.master, {Peran.agen, Peran.gudang, Peran.pengurus}),
    lahan: DefinisiEntitas(lahan, SifatEntitas.master, {Peran.agen, Peran.gudang, Peran.pengurus}),
    pembelian: DefinisiEntitas(pembelian, SifatEntitas.catatan, _pencatat),
    pembatalan: DefinisiEntitas(pembatalan, SifatEntitas.catatan, _pencatat),
    penerimaan: DefinisiEntitas(penerimaan, SifatEntitas.catatan, {Peran.gudang}),
    mutasiStok: DefinisiEntitas(mutasiStok, SifatEntitas.catatan, {Peran.gudang}),
    opname: DefinisiEntitas(opname, SifatEntitas.catatan, {Peran.gudang}),
    auditLog: DefinisiEntitas(auditLog, SifatEntitas.catatan, _semua, ditarikKlien: false),
    logSinkron: DefinisiEntitas(logSinkron, SifatEntitas.catatan, _semua, ditarikKlien: false),
    gudang: DefinisiEntitas(gudang, SifatEntitas.acuan, {}),
    komoditas: DefinisiEntitas(komoditas, SifatEntitas.acuan, {}),
    harga: DefinisiEntitas(harga, SifatEntitas.catatan, {Peran.pengurus}),
    standarGrade: DefinisiEntitas(standarGrade, SifatEntitas.master, {Peran.pengurus}),
    foto: DefinisiEntitas(foto, SifatEntitas.catatan, _semua),
    ujiSilang: DefinisiEntitas(ujiSilang, SifatEntitas.catatan, {Peran.gudang, Peran.pengurus}),
    slip: DefinisiEntitas(slip, SifatEntitas.catatan, {}),
    statusBayar: DefinisiEntitas(statusBayar, SifatEntitas.catatan, {}),
    batch: DefinisiEntitas(batch, SifatEntitas.catatan, {Peran.gudang}),
    pengiriman: DefinisiEntitas(pengiriman, SifatEntitas.catatan, {Peran.gudang}),
    hasilPembeli: DefinisiEntitas(hasilPembeli, SifatEntitas.catatan, {Peran.gudang, Peran.pengurus}),
    ujiTelusur: DefinisiEntitas(ujiTelusur, SifatEntitas.catatan, {Peran.gudang, Peran.pengurus}),
    inputIndikator: DefinisiEntitas(inputIndikator, SifatEntitas.catatan, {}, ditarikKlien: false),
    indeksUnik: DefinisiEntitas(indeksUnik, SifatEntitas.catatan, {}, ditarikKlien: false),
  };

  static DefinisiEntitas? cari(String nama) => semua[nama];

  /// Entitas yang tidak dikirim balik ke perangkat saat penarikan.
  static Set<String> get tidakDitarik => {for (final d in semua.values) if (!d.ditarikKlien) d.nama};
}
