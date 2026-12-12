import 'package:intl/intl.dart';

/// Format angka dan tanggal gaya Indonesia (N7).
abstract final class Format {
  static final _rp = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
  static final _kg = NumberFormat('#,##0.##', 'id_ID');
  static final _isian = NumberFormat('0.##', 'id_ID');
  static final _persen = NumberFormat('#,##0.#', 'id_ID');
  static final _tgl = DateFormat('d MMM yyyy', 'id_ID');
  static final _tglJam = DateFormat('d MMM yyyy HH:mm', 'id_ID');

  static String rupiah(num v) => _rp.format(v);
  static String kg(num v) => '${_kg.format(v)} kg';
  /// Angka untuk isian awal form: tanpa pemisah ribuan supaya [bacaAngka]
  /// membacanya kembali dengan benar ("1250,5").
  static String angkaIsian(num v) => _isian.format(v);
  static String persen(num v) => '${_persen.format(v)}%';
  static String tanggal(DateTime t) => _tgl.format(t.toLocal());
  static String tanggalJam(DateTime t) => _tglJam.format(t.toLocal());

  /// Membaca angka yang diketik pengguna, menerima koma atau titik desimal.
  static double? bacaAngka(String s) {
    final t = s.trim().replaceAll(' ', '');
    if (t.isEmpty) return null;
    // "1.250,5" (gaya Indonesia) atau "1250.5"
    final normal = t.contains(',') ? t.replaceAll('.', '').replaceAll(',', '.') : t;
    return double.tryParse(normal);
  }

  /// Menyamarkan NIK/telepon kecuali 4 digit terakhir (N9).
  static String samarkan(String? s) {
    if (s == null || s.isEmpty) return '-';
    if (s.length <= 4) return '****';
    return '${'•' * (s.length - 4)}${s.substring(s.length - 4)}';
  }
}
