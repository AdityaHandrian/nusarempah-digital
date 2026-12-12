import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workmanager/workmanager.dart';

import '../core/alamat_server.dart';
import '../core/keamanan/penyandi.dart';
import '../core/keamanan/penyimpanan_rahasia.dart';
import '../core/konfigurasi.dart';
import '../fitur/autentikasi/domain/pengguna.dart';
import 'penyedia.dart';

const _namaTugas = 'nusarempah.sinkron';

/// Sinkronisasi latar belakang (N2): dijalankan WorkManager kira-kira tiap jam
/// selama ada jaringan, juga ketika aplikasi tertutup. Ini pelengkap; sinkron
/// utama tetap terjadi saat aplikasi dibuka, sinyal kembali, dan tombol manual.
Future<void> daftarkanSinkronLatar() async {
  await Workmanager().initialize(titikMasukLatar);
  await Workmanager().registerPeriodicTask(
    _namaTugas,
    _namaTugas,
    frequency: Konfigurasi.jedaSinkronLatar,
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
}

Future<void> batalkanSinkronLatar() => Workmanager().cancelByUniqueName(_namaTugas);

@pragma('vm:entry-point')
void titikMasukLatar() {
  Workmanager().executeTask((tugas, _) async {
    WidgetsFlutterBinding.ensureInitialized();
    final rahasia = PenyimpananRahasiaAman();
    final urlServer = await AlamatServer.muat(rahasia);
    final awal = ProviderContainer(overrides: [
      penyimpananRahasiaProvider.overrideWithValue(rahasia),
      urlServerAwalProvider.overrideWithValue(urlServer),
    ]);
    final repo = awal.read(repoAutentikasiProvider);
    final pengguna = await repo.sesiTersimpan();
    final perangkat = await repo.perangkatId();
    awal.dispose();
    if (pengguna == null) return true; // belum masuk: tidak ada yang dikirim
    final penyandi = await PenyandiData.muat(rahasia);
    final db = bukaBasisData();
    final c = ProviderContainer(overrides: [
      basisDataProvider.overrideWithValue(db),
      penyimpananRahasiaProvider.overrideWithValue(rahasia),
      penyandiProvider.overrideWithValue(penyandi),
      urlServerAwalProvider.overrideWithValue(urlServer),
      sesiProvider.overrideWith(() => SesiNotifier(KonteksPengguna(pengguna: pengguna, perangkatId: perangkat))),
    ]);
    try {
      final h = await c.read(mesinSinkronProvider).jalankan();
      return h.berhasil;
    } finally {
      c.dispose();
      await db.close();
    }
  });
}
