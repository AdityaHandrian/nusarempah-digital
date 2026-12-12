import 'package:flutter/material.dart';

/// Tema N7: huruf besar, kontras jelas, tombol besar untuk pengguna dengan
/// literasi digital beragam dan dipakai di luar ruangan.
ThemeData buatTema() {
  final skema = ColorScheme.fromSeed(seedColor: const Color(0xFF7A4A21), secondary: const Color(0xFF2E7D32));
  final dasar = ThemeData(colorScheme: skema, useMaterial3: true);
  // textTheme bawaan hanya berisi warna; ukuran diambil dari englishLike lalu
  // diperbesar 8% untuk keterbacaan.
  final teks = dasar.typography.englishLike.merge(dasar.textTheme).apply(fontSizeFactor: 1.08);
  return dasar.copyWith(
    textTheme: teks,
    inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder(), contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 16)),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 56), textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: const Size(64, 52))),
    listTileTheme: const ListTileThemeData(minVerticalPadding: 12),
    chipTheme: dasar.chipTheme.copyWith(labelStyle: teks.labelLarge!.copyWith(fontSize: 17, color: skema.onSurface), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10)),
  );
}
