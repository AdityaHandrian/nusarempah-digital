import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'token.dart';

/// Tema N7: huruf besar, kontras jelas, tombol besar untuk pengguna dengan
/// literasi digital beragam dan dipakai di luar ruangan.
ThemeData buatTema() {
  const skema = ColorScheme(
    brightness: Brightness.light,
    primary: Warna.cokelat,
    onPrimary: Warna.kertas,
    primaryContainer: Warna.panel,
    onPrimaryContainer: Warna.tinta,
    secondary: Warna.cokelatTua,
    onSecondary: Warna.kertas,
    secondaryContainer: Warna.kremTua,
    onSecondaryContainer: Warna.cokelatTua,
    tertiary: Warna.sukses,
    onTertiary: Warna.kertas,
    tertiaryContainer: Warna.suksesLembut,
    onTertiaryContainer: Warna.tinta,
    error: Warna.bahaya,
    onError: Warna.kertas,
    errorContainer: Warna.bahayaLembut,
    onErrorContainer: Warna.tinta,
    surface: Warna.kertas,
    onSurface: Warna.tinta,
    onSurfaceVariant: Warna.tintaRedup,
    surfaceContainerLowest: Warna.kertas,
    surfaceContainerLow: Warna.kertas,
    surfaceContainer: Warna.panel,
    surfaceContainerHigh: Warna.kertas,
    surfaceContainerHighest: Warna.panel,
    surfaceTint: Colors.transparent,
    outline: Warna.garisIsian,
    outlineVariant: Warna.garis,
    inverseSurface: Warna.tinta,
    onInverseSurface: Warna.kertas,
    inversePrimary: Warna.krem,
  );
  final dasar = ThemeData(colorScheme: skema, useMaterial3: true, fontFamily: hurufAplikasi);
  // textTheme bawaan hanya berisi warna; ukuran diambil dari englishLike lalu
  // diperbesar 8% untuk keterbacaan.
  final ukuran = dasar.typography.englishLike.merge(dasar.textTheme).apply(fontSizeFactor: 1.08, fontFamily: hurufAplikasi);
  TextStyle judul(TextStyle? s) => s!.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0);
  final teks = ukuran.copyWith(
    headlineMedium: judul(ukuran.headlineMedium),
    headlineSmall: judul(ukuran.headlineSmall),
    titleLarge: judul(ukuran.titleLarge),
    titleMedium: judul(ukuran.titleMedium).copyWith(fontSize: 18),
    bodyLarge: ukuran.bodyLarge!.copyWith(letterSpacing: 0),
    bodyMedium: ukuran.bodyMedium!.copyWith(fontSize: 16, letterSpacing: 0),
    bodySmall: ukuran.bodySmall!.copyWith(fontSize: 14.5, letterSpacing: 0, height: 1.4),
  );
  final bentuk = RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sudut.besar));
  final bingkai = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Sudut.kecil),
    borderSide: const BorderSide(color: Warna.garisIsian),
  );
  const teksTombol = TextStyle(fontFamily: hurufAplikasi, fontSize: 18, fontWeight: FontWeight.w600);

  return dasar.copyWith(
    textTheme: teks,
    scaffoldBackgroundColor: Warna.kertas,
    appBarTheme: AppBarTheme(
      backgroundColor: Warna.kertas,
      foregroundColor: Warna.tinta,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 4,
      centerTitle: false,
      titleTextStyle: teks.titleLarge,
      shape: const Border(bottom: BorderSide(color: Warna.garis)),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    cardTheme: CardThemeData(color: Warna.panel, elevation: 0, margin: const EdgeInsets.symmetric(vertical: 4), shape: bentuk),
    dividerTheme: const DividerThemeData(color: Warna.garis, thickness: 1, space: 24),
    inputDecorationTheme: InputDecorationTheme(
      border: bingkai,
      enabledBorder: bingkai,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 56), textStyle: teksTombol, shape: bentuk),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 56),
        textStyle: teksTombol,
        shape: bentuk,
        side: const BorderSide(color: Warna.garisIsian),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(minimumSize: const Size(48, 48), textStyle: teksTombol.copyWith(fontSize: 16), shape: bentuk),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Warna.cokelat,
      foregroundColor: Warna.kertas,
      elevation: 2,
      shape: bentuk,
      extendedTextStyle: teksTombol,
    ),
    listTileTheme: ListTileThemeData(
      minVerticalPadding: 12,
      iconColor: Warna.cokelat,
      titleTextStyle: teks.bodyLarge!.copyWith(fontWeight: FontWeight.w600),
      subtitleTextStyle: teks.bodyMedium!.copyWith(color: Warna.tintaRedup),
      leadingAndTrailingTextStyle: teks.bodyLarge!.copyWith(fontFeatures: angkaTabel),
    ),
    expansionTileTheme: const ExpansionTileThemeData(shape: Border(), collapsedShape: Border()),
    tabBarTheme: TabBarThemeData(
      labelStyle: teksTombol.copyWith(fontSize: 17),
      unselectedLabelStyle: teksTombol.copyWith(fontSize: 17),
      labelColor: Warna.cokelat,
      unselectedLabelColor: Warna.tintaRedup,
      dividerColor: Warna.garis,
      indicatorSize: TabBarIndicatorSize.tab,
    ),
    dialogTheme: DialogThemeData(backgroundColor: Warna.kertas, shape: bentuk, titleTextStyle: teks.titleLarge, contentTextStyle: teks.bodyLarge),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Warna.tinta,
      contentTextStyle: teks.bodyLarge!.copyWith(color: Warna.kertas),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sudut.kecil)),
    ),
    chipTheme: dasar.chipTheme.copyWith(
      // Terpilih harus terbaca sekilas di luar ruangan: penuh, bukan samar.
      labelStyle: teks.labelLarge!.copyWith(
        fontSize: 17,
        letterSpacing: 0,
        fontWeight: FontWeight.w600,
        color: WidgetStateColor.resolveWith((s) => s.contains(WidgetState.selected) ? Warna.kertas : Warna.tinta),
      ),
      backgroundColor: Warna.kertas,
      selectedColor: Warna.cokelat,
      checkmarkColor: Warna.kertas,
      side: const BorderSide(color: Warna.garisIsian),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Sudut.kecil)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    ),
  );
}
