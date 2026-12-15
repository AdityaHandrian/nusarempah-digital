import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:nusarempah_protokol/protokol.dart';
import 'package:path_provider/path_provider.dart';

import '../core/alamat_server.dart';
import '../core/galat.dart';
import '../core/keamanan/penyandi.dart';
import '../core/keamanan/penyimpanan_rahasia.dart';
import '../core/konfigurasi.dart';
import '../data/jarak_jauh/klien_api.dart';
import '../data/lokal/basis_data.dart';
import '../data/lokal/pencatat_perubahan.dart';
import '../data/sinkron/mesin_sinkron.dart';
import '../data/sinkron/pemeta_sinkron.dart';
import '../fitur/dasbor/layanan_dasbor.dart';
import '../fitur/ketertelusuran/data/repositori_ketertelusuran_impl.dart';
import '../fitur/ketertelusuran/domain/ketertelusuran.dart';
import '../fitur/autentikasi/data/repositori_autentikasi_impl.dart';
import '../fitur/akun/layanan_akun.dart';
import '../fitur/autentikasi/domain/pengguna.dart';
import '../fitur/foto/layanan_foto.dart';
import '../fitur/laporan/layanan_laporan.dart';
import '../fitur/mutu/data/repositori_mutu_impl.dart';
import '../fitur/mutu/domain/mutu.dart';
import '../fitur/pembayaran/layanan_pembayaran.dart';
import '../fitur/pembelian/data/repositori_pembelian_impl.dart';
import '../fitur/pembelian/domain/pembelian.dart';
import '../fitur/petani/data/repositori_petani_impl.dart';
import '../fitur/petani/domain/petani.dart';
import '../fitur/stok/data/repositori_stok_impl.dart';
import '../fitur/stok/domain/stok.dart';

/// Membuka basis data aplikasi. Dibagi antar-isolate supaya sinkronisasi
/// latar belakang (WorkManager) dan aplikasi tidak saling mengunci.
BasisData bukaBasisData() => BasisData(driftDatabase(name: 'nusarempah', native: const DriftNativeOptions(shareAcrossIsolates: true)));

// --- Infrastruktur (di-override di main dan di test) -----------------------

final basisDataProvider = Provider<BasisData>((ref) => throw UnimplementedError('basisDataProvider belum diisi'));
final penyimpananRahasiaProvider = Provider<PenyimpananRahasia>((ref) => PenyimpananRahasiaAman());
final penyandiProvider = Provider<PenyandiData>((ref) => throw UnimplementedError('penyandiProvider belum diisi'));
final httpProvider = Provider<http.Client>((ref) => http.Client());
final jamProvider = Provider<DateTime Function()>((ref) => () => DateTime.now().toUtc());

/// Alamat server saat aplikasi dibuka (tersimpan atau bawaan build).
/// Di main diisi dari [AlamatServer.muat]; di test diisi alamat tiruan.
final urlServerAwalProvider = Provider<String>((ref) => Konfigurasi.urlServer);

/// Alamat server yang sedang dipakai. Bisa diganti dari layar masuk.
class PengaturServer extends Notifier<String> {
  @override
  String build() => ref.watch(urlServerAwalProvider);

  /// Memeriksa alamat calon server tanpa menyimpannya.
  Future<void> uji(String isian) async {
    final galat = AlamatServer.validasi(isian);
    if (galat != null) throw GalatValidasi(galat, kolom: 'server');
    final api = KlienApi(urlDasar: AlamatServer.normalkan(isian), http: ref.read(httpProvider), token: () async => null);
    await api.sehat();
  }

  Future<void> ganti(String isian) async {
    if (ref.read(sesiProvider) != null) throw const GalatPengguna('Keluar dulu sebelum mengganti server.');
    state = await AlamatServer.ganti(
      isian: isian,
      sekarang: state,
      db: ref.read(basisDataProvider),
      rahasia: ref.read(penyimpananRahasiaProvider),
      kunciToken: RepositoriAutentikasiImpl.kunciToken,
    );
  }
}

final urlServerProvider = NotifierProvider<PengaturServer, String>(PengaturServer.new);

/// Folder berkas aplikasi (foto). Di test diganti folder sementara.
final folderAplikasiProvider = Provider<Future<Directory> Function()>((ref) => getApplicationDocumentsDirectory);

/// Kamera. Di test diganti pengambil foto tiruan.
final pengambilFotoProvider = Provider<PengambilFoto>((ref) => PengambilFotoKamera());

/// Perubahan konektivitas. Di test diganti dengan stream kosong.
final konektivitasProvider = Provider<Stream<List<ConnectivityResult>>>((ref) => Connectivity().onConnectivityChanged);

final klienApiProvider = Provider<KlienApi>((ref) {
  final rahasia = ref.watch(penyimpananRahasiaProvider);
  return KlienApi(
    urlDasar: ref.watch(urlServerProvider),
    http: ref.watch(httpProvider),
    token: () => rahasia.baca(RepositoriAutentikasiImpl.kunciToken),
  );
});

final repoAutentikasiProvider = Provider<RepositoriAutentikasi>((ref) =>
    RepositoriAutentikasiImpl(api: ref.watch(klienApiProvider), rahasia: ref.watch(penyimpananRahasiaProvider), jam: ref.watch(jamProvider)));

// --- Sesi ------------------------------------------------------------------

class SesiNotifier extends Notifier<KonteksPengguna?> {
  SesiNotifier([this._awal]);
  final KonteksPengguna? _awal;

  @override
  KonteksPengguna? build() => _awal;

  Future<void> masuk(String kode, String pin) async {
    final repo = ref.read(repoAutentikasiProvider);
    final p = await repo.masuk(kode, pin);
    state = KonteksPengguna(pengguna: p, perangkatId: await repo.perangkatId());
  }

  Future<void> keluar() async {
    await ref.read(repoAutentikasiProvider).keluar();
    state = null;
  }
}

final sesiProvider = NotifierProvider<SesiNotifier, KonteksPengguna?>(SesiNotifier.new);

KonteksPengguna _wajibSesi(Ref ref) {
  final k = ref.watch(sesiProvider);
  if (k == null) throw StateError('Belum masuk');
  return k;
}

// --- Repositori ------------------------------------------------------------

final pencatatProvider = Provider<PencatatPerubahan>(
    (ref) => PencatatPerubahan(ref.watch(basisDataProvider), _wajibSesi(ref), jam: ref.watch(jamProvider)));

final repoPetaniProvider = Provider<RepositoriPetani>(
    (ref) => RepositoriPetaniImpl(ref.watch(basisDataProvider), ref.watch(pencatatProvider), ref.watch(penyandiProvider)));

final layananFotoProvider = Provider<LayananFoto>(
    (ref) => LayananFoto(ref.watch(basisDataProvider), ref.watch(klienApiProvider), ref.watch(folderAplikasiProvider)));

final repoMutuProvider = Provider<RepositoriMutu>(
    (ref) => RepositoriMutuImpl(ref.watch(basisDataProvider), ref.watch(pencatatProvider), ref.watch(layananFotoProvider)));

final repoPembelianProvider = Provider<RepositoriPembelian>((ref) => RepositoriPembelianImpl(
    ref.watch(basisDataProvider), ref.watch(pencatatProvider), ref.watch(repoMutuProvider), ref.watch(layananFotoProvider)));

final layananPembayaranProvider = Provider<LayananPembayaran>((ref) => LayananPembayaran(ref.watch(klienApiProvider)));
final layananAkunProvider = Provider<LayananAkun>((ref) => LayananAkun(ref.watch(klienApiProvider)));
final layananLaporanProvider = Provider<LayananLaporan>((ref) => LayananLaporan(ref.watch(klienApiProvider)));

/// Akun contoh satu per peran dari server demo, untuk tombol "Masuk cepat".
/// Kosong di server biasa. Dicoba lagi selama server belum terjangkau.
final akunDemoProvider = FutureProvider.autoDispose<List<({String kode, String pin, Peran peran})>>((ref) async {
  final api = ref.watch(klienApiProvider);
  var dibuang = false;
  Timer? ulang;
  ref.onDispose(() {
    dibuang = true;
    ulang?.cancel();
  });
  if (ref.watch(urlServerProvider).isEmpty) return const [];
  try {
    final j = await api.akunDemo();
    return [
      for (final a in (j['akun']! as List).cast<Map<String, Object?>>())
        (kode: a['kode']! as String, pin: j['pin']! as String, peran: Peran.dariKode(a['peran']! as String)),
    ];
  } on GalatJaringan {
    if (!dibuang) ulang = Timer(const Duration(seconds: 5), ref.invalidateSelf);
    return const [];
  } on Object {
    return const [];
  }
});

/// Server dalam mode demo (menampilkan tombol simulasi bank).
final modeDemoProvider = FutureProvider<bool>((ref) => ref.watch(layananLaporanProvider).modeDemo());

final repoKetertelusuranProvider = Provider<RepositoriKetertelusuran>((ref) => RepositoriKetertelusuranImpl(
    ref.watch(basisDataProvider), ref.watch(pencatatProvider), PemetaSinkron(ref.watch(basisDataProvider), ref.watch(penyandiProvider))));
final layananDasborProvider = Provider<LayananDasbor>((ref) => LayananDasbor(ref.watch(klienApiProvider)));

final repoStokProvider = Provider<RepositoriStok>((ref) => RepositoriStokImpl(ref.watch(basisDataProvider), ref.watch(pencatatProvider)));

final mesinSinkronProvider = Provider<MesinSinkron>((ref) => MesinSinkron(
      db: ref.watch(basisDataProvider),
      api: ref.watch(klienApiProvider),
      pemeta: PemetaSinkron(ref.watch(basisDataProvider), ref.watch(penyandiProvider)),
      konteks: _wajibSesi(ref),
      jam: ref.watch(jamProvider),
      unggahFoto: ref.watch(layananFotoProvider).unggahTertunda,
    ));

final statusAntreanProvider = StreamProvider<StatusAntrean>((ref) => tontonStatusAntrean(ref.watch(basisDataProvider)));

// --- Pengendali sinkronisasi di latar depan --------------------------------

class KeadaanSinkron {
  const KeadaanSinkron({this.berjalan = false, this.hasilTerakhir});
  final bool berjalan;
  final HasilSinkron? hasilTerakhir;
}

/// Memicu sinkronisasi: setelah masuk, saat sinyal kembali, berkala selama
/// aplikasi terbuka, setelah menyimpan data, dan saat tombol ditekan (N2).
class PengendaliSinkron extends Notifier<KeadaanSinkron> {
  Timer? _berkala;
  StreamSubscription<List<ConnectivityResult>>? _sinyal;

  @override
  KeadaanSinkron build() {
    final sesi = ref.watch(sesiProvider);
    ref.onDispose(() {
      _berkala?.cancel();
      _sinyal?.cancel();
    });
    if (sesi != null) {
      _berkala = Timer.periodic(const Duration(minutes: 15), (_) => sinkronkan());
      _sinyal = ref.watch(konektivitasProvider).listen((r) {
        if (r.any((x) => x != ConnectivityResult.none)) sinkronkan();
      });
    }
    return const KeadaanSinkron();
  }

  Future<HasilSinkron?> sinkronkan() async {
    if (ref.read(sesiProvider) == null || state.berjalan) return null;
    state = KeadaanSinkron(berjalan: true, hasilTerakhir: state.hasilTerakhir);
    final h = await ref.read(mesinSinkronProvider).jalankan();
    state = KeadaanSinkron(hasilTerakhir: h);
    return h;
  }
}

final pengendaliSinkronProvider = NotifierProvider<PengendaliSinkron, KeadaanSinkron>(PengendaliSinkron.new);

// --- Data untuk layar ------------------------------------------------------

final daftarKomoditasProvider = FutureProvider<List<Komoditas>>((ref) {
  // Muat ulang setelah sinkronisasi selesai (data acuan bisa berubah).
  ref.watch(pengendaliSinkronProvider.select((s) => s.hasilTerakhir));
  return ref.watch(repoPembelianProvider).daftarKomoditas();
});

/// Kecamatan yang dikenal (dari data gudang).
final daftarKecamatanProvider = FutureProvider<List<String>>((ref) async {
  ref.watch(pengendaliSinkronProvider.select((s) => s.hasilTerakhir));
  final db = ref.watch(basisDataProvider);
  final l = await db.select(db.tabelGudang).get();
  return ({for (final g in l) g.kecamatan}.toList()..sort());
});
