import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app/aplikasi.dart';
import 'app/penyedia.dart';
import 'app/sinkron_latar.dart';
import 'core/alamat_server.dart';
import 'core/keamanan/penyandi.dart';
import 'core/keamanan/penyimpanan_rahasia.dart';
import 'fitur/autentikasi/domain/pengguna.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = 'id_ID';
  await initializeDateFormatting('id_ID');

  final rahasia = PenyimpananRahasiaAman();
  final penyandi = await PenyandiData.muat(rahasia);
  final db = bukaBasisData();
  final urlServer = await AlamatServer.muat(rahasia);

  // Pulihkan sesi terakhir supaya agen bisa langsung bekerja tanpa sinyal.
  final awal = ProviderContainer(overrides: [
    penyimpananRahasiaProvider.overrideWithValue(rahasia),
    urlServerAwalProvider.overrideWithValue(urlServer),
  ]);
  final repo = awal.read(repoAutentikasiProvider);
  final pengguna = await repo.sesiTersimpan();
  final sesi = pengguna == null ? null : KonteksPengguna(pengguna: pengguna, perangkatId: await repo.perangkatId());
  awal.dispose();

  try {
    await daftarkanSinkronLatar();
  } catch (e) {
    debugPrint('Sinkron latar tidak dapat didaftarkan: $e');
  }

  runApp(ProviderScope(
    overrides: [
      basisDataProvider.overrideWithValue(db),
      penyimpananRahasiaProvider.overrideWithValue(rahasia),
      penyandiProvider.overrideWithValue(penyandi),
      urlServerAwalProvider.overrideWithValue(urlServer),
      sesiProvider.overrideWith(() => SesiNotifier(sesi)),
    ],
    child: const AplikasiNusaRempah(),
  ));
}
