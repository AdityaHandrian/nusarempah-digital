/// Isi slip SMS/WhatsApp untuk petani (F10, F13). Kalimatnya pendek dan
/// sederhana (N7), mencantumkan grade dan harga per kg dari tabel harga
/// supaya petani bisa memeriksa transaksi agen (kontrol R6).
abstract final class IsiSlip {
  static String rupiah(num n) {
    final s = n.round().abs().toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
      b.write(s[i]);
    }
    return '${n < 0 ? '-' : ''}Rp$b';
  }

  static String kg(num n) {
    final t = (n * 10).round() / 10;
    final s = t == t.roundToDouble() ? t.toInt().toString() : t.toStringAsFixed(1).replaceAll('.', ',');
    return '$s kg';
  }

  static String tanggal(DateTime t) {
    final w = t.toUtc().add(const Duration(hours: 8)); // WITA, zona kecamatan pilot terbanyak
    String d2(int x) => x.toString().padLeft(2, '0');
    return '${d2(w.day)}/${d2(w.month)}/${w.year} ${d2(w.hour)}:${d2(w.minute)}';
  }

  static String pembelian({
    required String noNota,
    required String namaPetani,
    required DateTime pada,
    required String komoditas,
    required String? grade,
    required num beratKg,
    required num hargaPerKg,
    required num totalRp,
    required String agen,
  }) =>
      'NusaRempah: Yth. $namaPetani, pembelian $noNota tgl ${tanggal(pada)} oleh agen $agen. '
      '$komoditas${grade == null ? '' : ' mutu $grade'} ${kg(beratKg)} x ${rupiah(hargaPerKg)}/kg = ${rupiah(totalRp)}. '
      'Harga sesuai tabel harga koperasi. Target pembayaran ke rekening Anda paling lama 5 hari setelah barang diterima gudang. '
      'Jika tidak sesuai, hubungi pendamping koperasi.';

  static String pembatalan({required String noNota, required String namaPetani, required String alasan}) =>
      'NusaRempah: Yth. $namaPetani, pembelian $noNota DIBATALKAN. Alasan: $alasan. '
      'Jika Anda tidak setuju, hubungi pendamping koperasi.';

  static String pembayaran({required String noNota, required String namaPetani, required num totalRp, required DateTime tanggalBank}) =>
      'NusaRempah: Yth. $namaPetani, pembayaran ${rupiah(totalRp)} untuk pembelian $noNota '
      'sudah ditransfer ke rekening Anda pada ${tanggal(tanggalBank).substring(0, 10)}. Terima kasih.';

  /// Nomor tujuan disamarkan di catatan slip (N9); nomor lengkap hanya
  /// dipakai saat mengirim.
  static String samarkanNomor(String nomor) {
    final d = nomor.replaceAll(RegExp(r'\D'), '');
    if (d.length < 7) return '***';
    return '${d.substring(0, 4)}****${d.substring(d.length - 3)}';
  }

  /// Nomor HP Indonesia yang dapat menerima SMS/WA: 08xx / 628xx, 10–15 digit.
  static bool nomorValid(String? nomor) {
    if (nomor == null) return false;
    final d = nomor.replaceAll(RegExp(r'[\s\-+]'), '');
    return RegExp(r'^(08|628)\d{8,12}$').hasMatch(d);
  }
}
