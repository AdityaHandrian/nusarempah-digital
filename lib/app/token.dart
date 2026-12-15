/* Hallmark · redesign: full · shape: app screen · theme: brand (logo NusaRempah)
 * signature: nota timbang (berat x harga = total) · v2.0.0 */
import 'package:flutter/material.dart';

/// Satu-satunya tempat warna aplikasi ditulis. Cokelat, krem, dan hijau daun
/// berasal dari logo; latar putih supaya kontras tetap tinggi di bawah
/// matahari (N7).
abstract final class Warna {
  static const cokelat = Color(0xFF7A4A21);
  static const cokelatTua = Color(0xFF4F2E12);
  static const krem = Color(0xFFFBF4E6);

  static const kertas = Color(0xFFFFFFFF);
  static const panel = Color(0xFFF4F1EC);
  static const kremTua = Color(0xFFEFE1CC);
  static const garis = Color(0xFFDAD3C9);
  static const garisIsian = Color(0xFF85786B);

  static const tinta = Color(0xFF21180F);
  static const tintaRedup = Color(0xFF5B4F43);

  static const sukses = Color(0xFF2F6B22);
  static const suksesLembut = Color(0xFFE4F1DC);
  static const peringatan = Color(0xFF7A5200);
  static const peringatanLembut = Color(0xFFFCEFC7);
  static const bahaya = Color(0xFFA8231B);
  static const bahayaLembut = Color(0xFFFBE4E1);
}

abstract final class Sudut {
  static const kecil = 8.0;
  static const besar = 12.0;
}

/// Angka selebar sama supaya kolom berat dan rupiah lurus.
const angkaTabel = [FontFeature.tabularFigures()];

const hurufAplikasi = 'Atkinson';
