import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fitur/autentikasi/presentasi/layar_masuk.dart';
import '../fitur/beranda/layar_beranda.dart';
import 'penyedia.dart';
import 'tema.dart';

/// Akar aplikasi: berbahasa Indonesia, menampilkan layar masuk atau beranda
/// sesuai sesi.
class AplikasiNusaRempah extends ConsumerWidget {
  const AplikasiNusaRempah({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sesi = ref.watch(sesiProvider);
    // Menyalakan pemicu sinkronisasi (timer dan perubahan sinyal) selama ada sesi.
    ref.watch(pengendaliSinkronProvider);
    return MaterialApp(
      title: 'NusaRempah',
      debugShowCheckedModeBanner: false,
      theme: buatTema(),
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: sesi == null ? const LayarMasuk() : const LayarBeranda(),
    );
  }
}
