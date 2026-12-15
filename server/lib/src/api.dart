import 'dart:convert';
import 'dart:isolate';

import 'package:nusarempah_protokol/protokol.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'aturan_iterasi3.dart';
import 'dasbor.dart';
import 'demo.dart';
import 'keamanan.dart';
import 'laporan.dart';
import 'layanan_bayar.dart';
import 'layanan_sinkron.dart';
import 'penyimpanan.dart';
import 'slip.dart';

/// HTTP API server pusat. Ringkasan kontrak ada di `docs/api.md`; pemetaan
/// endpoint ke use case mengikuti Rancangan Sistem Bab 10.
class ApiServer {
  ApiServer({
    required this.simpan,
    required this.token,
    LayananSinkron? sinkron,
    PembuatSlip? slip,
    DateTime Function()? jam,
    this.demo = false,
    this.pinMasukCepat,
  })  : _jam = jam ?? (() => DateTime.now().toUtc()),
        slip = slip ?? PembuatSlip(PengirimSlipSimulasi(), jam: jam),
        laporan = Laporan(simpan),
        dasbor = Dasbor(simpan) {
    this.sinkron = sinkron ?? LayananSinkron(simpan, jam: jam, slip: this.slip);
    bayar = LayananBayar(simpan, slip: this.slip, jam: jam);
  }

  /// Mode demo: data contoh dan simulasi bank boleh dipakai.
  final bool demo;

  /// PIN akun demo untuk tombol "Masuk cepat" di aplikasi. Null berarti
  /// fitur ini mati. Hanya untuk server demo di laptop: siapa pun yang bisa
  /// membuka server ini bisa masuk ke akun demonya.
  final String? pinMasukCepat;
  final PembuatSlip slip;
  late final LayananBayar bayar;

  final Penyimpanan simpan;
  final PenerbitToken token;
  late final LayananSinkron sinkron;
  final Laporan laporan;
  final Dasbor dasbor;
  final DateTime Function() _jam;

  /// Batas percobaan masuk sebelum akun dikunci sementara (N9).
  static const maksGagal = 5;
  static const lamaKunci = Duration(minutes: 15);
  static const ukuranMaksBadan = 5 * 1024 * 1024;
  static const ukuranMaksFoto = 1536 * 1024;
  static final _polaIdFoto = RegExp(r'^[A-Za-z0-9-]{8,64}$');
  static final _polaPin = RegExp(r'^\d{6}$');
  static final _polaKode = RegExp(r'^[A-Z]{3}\d{2,3}$');

  Handler get handler {
    final r = Router()
      ..get('/v1/sehat', (Request _) => _json({'status': 'ok', 'demo': demo}))
      // UC-01
      ..post('/v1/masuk', _masuk)
      ..get('/v1/demo/akun', _akunDemo)
      // UC-08 (dan semua UC pencatatan)
      ..post('/v1/sinkron/kirim', _dgnKlaim(_kirim))
      // UC-08
      ..get('/v1/sinkron/tarik', _dgnKlaim(_tarik))
      // UC-15
      ..get('/v1/laporan/iterasi1', _dgnKlaim(_laporanIterasi1))
      // UC-15
      ..get('/v1/laporan/pembelian.csv', _dgnKlaim(_csvPembelian))
      // UC-15
      ..get('/v1/laporan/iterasi2', _dgnKlaim(_laporanIterasi2))
      // UC-03, UC-11
      ..put('/v1/foto/<id>', (Request r, String id) => _dgnKlaim((r, k) => _unggahFoto(r, k, id))(r))
      ..get('/v1/foto/<id>', (Request r, String id) => _dgnKlaim((r, k) => _ambilFoto(r, k, id))(r))
      // UC-14
      ..get('/v1/bayar', _dgnKlaim(_daftarBayar))
      // UC-14
      ..post('/v1/bayar/setujui', _dgnKlaim(_setujui))
      // UC-14
      ..post('/v1/bayar/ekspor', _dgnKlaim(_ekspor))
      // UC-14
      ..post('/v1/bayar/impor-mutasi', _dgnKlaim(_imporMutasi))
      // UC-14 (mode demo)
      ..post('/v1/bayar/simulasi-bank', _dgnKlaim(_simulasiBank))
      // UC-21
      ..get('/v1/dasbor', _dgnKlaim(_dasbor))
      // UC-21
      ..post('/v1/dasbor/input', _dgnKlaim(_inputDasbor))
      // UC-22
      ..get('/v1/ekspor/<jenis>', (Request r, String jenis) => _dgnKlaim((r, k) => _ekspor3(r, k, jenis))(r))
      // UC-09
      ..get('/v1/akun', _dgnKlaim(_daftarAkun))
      // UC-09
      ..post('/v1/akun', _dgnKlaim(_buatAkun))
      // UC-09
      ..post('/v1/akun/<kode>/pin', (Request r, String kode) => _dgnKlaim((r, k) => _gantiPin(r, k, kode))(r))
      ..post('/v1/akun/<kode>/aktif', (Request r, String kode) => _dgnKlaim((r, k) => _ubahAktif(r, k, kode))(r));
    return const Pipeline().addMiddleware(_batasiUkuran()).addHandler(r.call);
  }

  Middleware _batasiUkuran() => (inner) => (req) {
        final len = req.contentLength;
        if (len != null && len > ukuranMaksBadan) return _json({'galat': 'Kiriman terlalu besar'}, status: 413);
        return inner(req);
      };

  Handler _dgnKlaim(Future<Response> Function(Request, Klaim) f) => (req) async {
        final h = req.headers['authorization'] ?? '';
        if (!h.startsWith('Bearer ')) return _json({'galat': 'Belum masuk'}, status: 401);
        final k = token.periksa(h.substring(7), sekarang: _jam());
        if (k == null) return _json({'galat': 'Token tidak berlaku'}, status: 401);
        final p = await simpan.penggunaDariKode(k.kode);
        if (p == null || !p.aktif) return _json({'galat': 'Akun tidak aktif'}, status: 403);
        return f(req, k);
      };

  /// Satu akun contoh tiap peran untuk "Masuk cepat". Hanya di mode demo.
  Response _akunDemo(Request _) {
    final pin = pinMasukCepat;
    if (!demo || pin == null) return _json({'galat': 'Tidak tersedia'}, status: 404);
    return _json({
      'pin': pin,
      'akun': [
        for (final p in Peran.values) {'kode': DataDemo.akun.firstWhere((a) => a.$3 == p).$1, 'peran': p.kode},
      ],
    });
  }

  Future<Response> _masuk(Request req) async {
    final Map<String, Object?> j;
    try {
      j = Map<String, Object?>.from(jsonDecode(await req.readAsString()) as Map);
    } on Object {
      return _json({'galat': 'Format permintaan salah'}, status: 400);
    }
    final kode = (j['kode'] as String?)?.trim().toUpperCase() ?? '';
    final sandi = j['sandi'] as String? ?? '';
    final p = await simpan.penggunaDariKode(kode);
    const salah = 'Kode atau PIN salah';
    if (p == null || !p.aktif) return _json({'galat': salah}, status: 401);
    final sekarang = _jam();
    if (p.terkunciSampai != null && sekarang.isBefore(p.terkunciSampai!)) {
      return _json({'galat': 'Terlalu banyak percobaan. Coba lagi nanti.'}, status: 429);
    }
    // PBKDF2 sengaja berat; dijalankan di isolate lain supaya banyak ponsel
    // yang masuk bersamaan (pagi hari, setelah sinyal kembali) memakai semua
    // inti CPU dan tidak menahan permintaan sinkron lain.
    final hash = p.hashSandi;
    if (!await Isolate.run(() => cocokSandi(sandi, hash))) {
      final gagal = p.gagalBeruntun + 1;
      await simpan.simpanPengguna(gagal >= maksGagal
          ? p.salin(gagalBeruntun: 0, terkunciSampai: sekarang.add(lamaKunci))
          : p.salin(gagalBeruntun: gagal));
      return _json({'galat': salah}, status: 401);
    }
    await simpan.simpanPengguna(p.salin(gagalBeruntun: 0, hapusKunci: true));
    final t = token.terbitkan(penggunaId: p.id, kode: p.kode, peran: p.peran, kecamatan: p.kecamatan, sekarang: sekarang);
    return _json({
      'token': t,
      'pengguna': p.profil(),
      'berlaku_sampai': sekarang.add(token.masaBerlaku).toIso8601String(),
    });
  }

  Future<Response> _kirim(Request req, Klaim k) async {
    final List<Rekaman> masuk;
    try {
      final j = jsonDecode(await req.readAsString()) as Map;
      masuk = (j['rekaman'] as List).map((e) => Rekaman.fromJson(Map<String, Object?>.from(e as Map))).toList();
    } on Object {
      return _json({'galat': 'Format rekaman salah'}, status: 400);
    }
    if (masuk.length > 500) return _json({'galat': 'Maksimal 500 rekaman per kiriman'}, status: 413);
    final hasil = await sinkron.kirim(k, masuk);
    return _json({'hasil': hasil.map((h) => h.toJson()).toList()});
  }

  Future<Response> _tarik(Request req, Klaim k) async {
    final sejak = int.tryParse(req.url.queryParameters['sejak'] ?? '0') ?? 0;
    final batas = (int.tryParse(req.url.queryParameters['batas'] ?? '500') ?? 500).clamp(1, 1000);
    final h = await sinkron.tarik(k, sejak: sejak, batas: batas);
    return _json({
      'rekaman': h.rekaman.map((r) => r.toJson()).toList(),
      'seq_akhir': h.seqAkhir,
      'masih_ada': h.masihAda,
    });
  }

  bool _bolehLaporan(Klaim k) => k.peran == Peran.pengurus || k.peran == Peran.keuangan || k.peran == Peran.gudang;

  Future<Response> _laporanIterasi1(Request req, Klaim k) async {
    if (!_bolehLaporan(k)) return _json({'galat': 'Tidak berhak'}, status: 403);
    final q = req.url.queryParameters;
    return _json(await laporan.iterasi1(
      kecamatan: k.peran.lintasKecamatan ? q['kecamatan'] : k.kecamatan,
      dari: q['dari'] == null ? null : DateTime.tryParse(q['dari']!),
      sampai: q['sampai'] == null ? null : DateTime.tryParse(q['sampai']!),
    ));
  }

  Future<Response> _csvPembelian(Request req, Klaim k) async {
    if (!_bolehLaporan(k)) return _json({'galat': 'Tidak berhak'}, status: 403);
    final csv = await laporan.csvPembelian(kecamatan: k.peran.lintasKecamatan ? req.url.queryParameters['kecamatan'] : k.kecamatan);
    return Response.ok(csv, headers: {'content-type': 'text/csv; charset=utf-8'});
  }

  Future<Response> _laporanIterasi2(Request req, Klaim k) async {
    if (!_bolehLaporan(k)) return _json({'galat': 'Tidak berhak'}, status: 403);
    final q = req.url.queryParameters;
    return _json(await laporan.iterasi2(
      kecamatan: k.peran.lintasKecamatan ? q['kecamatan'] : k.kecamatan,
      totalPilot: int.tryParse(q['total_pilot'] ?? ''),
    ));
  }

  // ---------- Foto sampel dan panduan grading (F7, mitigasi R5) ----------

  Future<Response> _unggahFoto(Request req, Klaim k, String id) async {
    if (!_polaIdFoto.hasMatch(id)) return _json({'galat': 'ID foto tidak valid'}, status: 400);
    final len = req.contentLength;
    if (len != null && len > ukuranMaksFoto) return _json({'galat': 'Foto terlalu besar'}, status: 413);
    final isi = <int>[];
    await for (final c in req.read()) {
      isi.addAll(c);
      if (isi.length > ukuranMaksFoto) return _json({'galat': 'Foto terlalu besar'}, status: 413);
    }
    final jpeg = isi.length > 3 && isi[0] == 0xFF && isi[1] == 0xD8 && isi[2] == 0xFF;
    final png = isi.length > 8 && isi[0] == 0x89 && isi[1] == 0x50 && isi[2] == 0x4E && isi[3] == 0x47;
    if (!jpeg && !png) return _json({'galat': 'Berkas harus berupa foto JPEG atau PNG'}, status: 415);
    // Foto tidak pernah ditimpa: unggah ulang dengan ID sama diabaikan.
    await simpan.simpanFoto(id, isi);
    return _json({'id': id, 'ukuran': isi.length});
  }

  Future<Response> _ambilFoto(Request req, Klaim k, String id) async {
    final meta = await simpan.transaksi((s) => s.ambil(Entitas.foto, id));
    if (meta != null &&
        meta.data['jenis'] != 'panduan' &&
        !k.peran.lintasKecamatan &&
        meta.kecamatan != k.kecamatan) {
      return _json({'galat': 'Tidak berhak'}, status: 403);
    }
    final isi = await simpan.ambilFoto(id);
    if (isi == null) return _json({'galat': 'Foto tidak ditemukan'}, status: 404);
    final png = isi.length > 1 && isi[0] == 0x89;
    return Response.ok(isi, headers: {'content-type': png ? 'image/png' : 'image/jpeg', 'cache-control': 'private, max-age=86400'});
  }

  // ---------- Pembayaran (F5, F6) ----------

  Future<Map<String, Object?>?> _badan(Request req) async {
    try {
      return Map<String, Object?>.from(jsonDecode(await req.readAsString()) as Map);
    } on Object {
      return null;
    }
  }

  Future<Response> _bayarAman(Future<Response> Function() f) async {
    try {
      return await f();
    } on GalatBayar catch (e) {
      return _json({'galat': e.pesan}, status: 403);
    }
  }

  Future<Response> _daftarBayar(Request req, Klaim k) async {
    if (k.peran != Peran.keuangan && k.peran != Peran.pengurus) return _json({'galat': 'Tidak berhak'}, status: 403);
    final st = req.url.queryParameters['status'];
    final l = await bayar.daftar(status: st == null ? null : StatusBayar.dariKode(st));
    return _json({'baris': l.map((b) => b.toJson()).toList()});
  }

  Future<Response> _setujui(Request req, Klaim k) => _bayarAman(() async {
        final j = await _badan(req);
        final ids = (j?['pembelian_id'] as List?)?.whereType<String>().toList();
        if (ids == null || ids.isEmpty) return _json({'galat': 'Pilih pembelian yang disetujui'}, status: 400);
        final h = await bayar.setujui(k, ids);
        return _json({'disetujui': h.disetujui, 'dilewati': h.dilewati});
      });

  Future<Response> _ekspor(Request req, Klaim k) => _bayarAman(() async {
        final h = await bayar.ekspor(k);
        return _json({'batch': h.batch, 'csv': h.csv, 'jumlah': h.jumlah, 'total_rp': h.totalRp, 'tanpa_rekening': h.tanpaRekening});
      });

  Future<Response> _imporMutasi(Request req, Klaim k) => _bayarAman(() async {
        final teks = await req.readAsString();
        if (teks.length > ukuranMaksBadan) return _json({'galat': 'Berkas terlalu besar'}, status: 413);
        try {
          return _json((await bayar.imporMutasi(k, teks)).toJson());
        } on GalatBayar catch (e) {
          return _json({'galat': e.pesan}, status: 400);
        }
      });

  Future<Response> _simulasiBank(Request req, Klaim k) => _bayarAman(() async {
        if (!demo) return _json({'galat': 'Hanya tersedia di mode demo'}, status: 404);
        final csv = await bayar.simulasiMutasi(k);
        return Response.ok(csv, headers: {'content-type': 'text/csv; charset=utf-8'});
      });

  // ---------- Dasbor MOV dan ekspor data (F14, N3, N10, N11) ----------

  Future<Response> _dasbor(Request req, Klaim k) async {
    if (k.peran != Peran.pengurus && k.peran != Peran.keuangan) return _json({'galat': 'Tidak berhak'}, status: 403);
    final bulan = req.url.queryParameters['bulan'] ?? Dasbor.bulanDari(_jam());
    if (!JenisInput.polaBulan.hasMatch(bulan)) return _json({'galat': 'Bulan tidak valid'}, status: 400);
    final h = await dasbor.hitung(bulan);
    // Angka yang sudah diisi, supaya layar isian bisa menampilkannya.
    final isian = {
      for (final r in await simpan.semua(Entitas.inputIndikator))
        if (r.data['bulan'] == bulan || r.data['bulan'] == JenisInput.bulanDasar) r.data['jenis']: r.data['nilai'],
    };
    return _json({...h, 'isian': isian});
  }

  Future<Response> _inputDasbor(Request req, Klaim k) async {
    if (k.peran != Peran.pengurus && k.peran != Peran.keuangan) return _json({'galat': 'Tidak berhak'}, status: 403);
    final j = await _badan(req);
    if (j == null) return _json({'galat': 'Format permintaan salah'}, status: 400);
    try {
      final r = await simpanInputIndikator(simpan, k, j, _jam());
      return _json({'ok': true, 'id': r.id});
    } on GalatHak catch (e) {
      return _json({'galat': e.pesan}, status: 403);
    } on Penolakan catch (e) {
      return _json({'galat': e.alasan}, status: 400);
    }
  }

  Future<Response> _ekspor3(Request req, Klaim k, String jenis) async {
    if (!_bolehLaporan(k)) return _json({'galat': 'Tidak berhak'}, status: 403);
    final q = req.url.queryParameters;
    final kec = k.peran.lintasKecamatan ? q['kecamatan'] : k.kecamatan;
    final String csv;
    switch (jenis) {
      case 'petani.csv':
        csv = await dasbor.csvPetani(kecamatan: kec);
      case 'pembelian.csv':
        csv = await laporan.csvPembelian(kecamatan: kec);
      case 'batch.csv':
        csv = await dasbor.csvBatch(kecamatan: kec);
      case 'pengiriman.csv':
        csv = await dasbor.csvPengiriman(kecamatan: kec);
      case 'dasbor.csv':
        if (k.peran != Peran.pengurus && k.peran != Peran.keuangan) return _json({'galat': 'Tidak berhak'}, status: 403);
        final bulan = q['bulan'] ?? Dasbor.bulanDari(_jam());
        if (!JenisInput.polaBulan.hasMatch(bulan)) return _json({'galat': 'Bulan tidak valid'}, status: 400);
        csv = await dasbor.csvDasbor(bulan);
      case 'audit.csv':
        // Jejak audit lengkap hanya untuk pengurus (pengawas internal).
        if (k.peran != Peran.pengurus) return _json({'galat': 'Tidak berhak'}, status: 403);
        csv = await dasbor.csvAudit(
          dari: q['dari'] == null ? null : DateTime.tryParse(q['dari']!),
          sampai: q['sampai'] == null ? null : DateTime.tryParse(q['sampai']!),
        );
      default:
        return _json({'galat': 'Jenis ekspor tidak dikenal'}, status: 404);
    }
    return Response.ok(csv, headers: {'content-type': 'text/csv; charset=utf-8'});
  }

  // ---------- Akun agen (F9, N4, N9) ----------

  Future<Response> _daftarAkun(Request req, Klaim k) async {
    if (k.peran != Peran.pengurus) return _json({'galat': 'Tidak berhak'}, status: 403);
    final l = await simpan.semuaPengguna();
    l.sort((a, b) => a.kode.compareTo(b.kode));
    return _json({
      'akun': [for (final p in l) {...p.profil(), 'aktif': p.aktif, 'terkunci': p.terkunciSampai?.isAfter(_jam()) ?? false}],
    });
  }

  Future<Response> _buatAkun(Request req, Klaim k) async {
    if (k.peran != Peran.pengurus) return _json({'galat': 'Tidak berhak'}, status: 403);
    final j = await _badan(req);
    if (j == null) return _json({'galat': 'Format permintaan salah'}, status: 400);
    final kode = (j['kode'] as String? ?? '').trim().toUpperCase();
    final nama = (j['nama'] as String? ?? '').trim();
    final kec = (j['kecamatan'] as String? ?? '').trim();
    final pin = j['pin'] as String? ?? '';
    final Peran peran;
    try {
      peran = Peran.dariKode(j['peran'] as String? ?? '');
    } on Object {
      return _json({'galat': 'Peran tidak dikenal'}, status: 400);
    }
    if (peran == Peran.pengurus) return _json({'galat': 'Akun pengurus dibuat oleh admin sistem'}, status: 400);
    if (!_polaKode.hasMatch(kode)) return _json({'galat': 'Kode akun harus 3 huruf dan 2–3 angka, misalnya AGN05'}, status: 400);
    if (nama.length < 3) return _json({'galat': 'Nama minimal 3 huruf'}, status: 400);
    if (!_polaPin.hasMatch(pin)) return _json({'galat': 'PIN harus 6 angka'}, status: 400);
    if (!(await simpan.semua(Entitas.gudang)).any((g) => g.kecamatan == kec)) {
      return _json({'galat': 'Kecamatan tidak dikenal'}, status: 400);
    }
    if (await simpan.penggunaDariKode(kode) != null) return _json({'galat': 'Kode akun sudah dipakai'}, status: 409);
    final p = Pengguna(id: 'u-$kode', kode: kode, nama: nama, peran: peran, kecamatan: kec, hashSandi: hashSandi(pin));
    await simpan.simpanPengguna(p);
    return _json({'akun': {...p.profil(), 'aktif': true}}, status: 201);
  }

  Future<Response> _gantiPin(Request req, Klaim k, String kode) async {
    if (k.peran != Peran.pengurus) return _json({'galat': 'Tidak berhak'}, status: 403);
    final p = await simpan.penggunaDariKode(kode.toUpperCase());
    if (p == null) return _json({'galat': 'Akun tidak ditemukan'}, status: 404);
    final pin = (await _badan(req))?['pin'] as String? ?? '';
    if (!_polaPin.hasMatch(pin)) return _json({'galat': 'PIN harus 6 angka'}, status: 400);
    await simpan.simpanPengguna(p.salin(hashSandi: hashSandi(pin), gagalBeruntun: 0, hapusKunci: true));
    return _json({'ok': true});
  }

  Future<Response> _ubahAktif(Request req, Klaim k, String kode) async {
    if (k.peran != Peran.pengurus) return _json({'galat': 'Tidak berhak'}, status: 403);
    final p = await simpan.penggunaDariKode(kode.toUpperCase());
    if (p == null) return _json({'galat': 'Akun tidak ditemukan'}, status: 404);
    final aktif = (await _badan(req))?['aktif'];
    if (aktif is! bool) return _json({'galat': 'Nilai aktif harus true atau false'}, status: 400);
    if (p.id == k.penggunaId && !aktif) return _json({'galat': 'Tidak bisa menonaktifkan akun sendiri'}, status: 400);
    await simpan.simpanPengguna(p.salin(aktif: aktif));
    return _json({'ok': true});
  }

  static Response _json(Object isi, {int status = 200}) =>
      Response(status, body: jsonEncode(isi), headers: {'content-type': 'application/json; charset=utf-8'});
}
