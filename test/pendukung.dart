import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nusarempah_digital/fitur/ketertelusuran/data/repositori_ketertelusuran_impl.dart';
import 'package:nusarempah_digital/core/keamanan/penyandi.dart';
import 'package:nusarempah_digital/core/keamanan/penyimpanan_rahasia.dart';
import 'package:nusarempah_digital/data/jarak_jauh/klien_api.dart';
import 'package:nusarempah_digital/data/lokal/basis_data.dart';
import 'package:nusarempah_digital/data/lokal/pencatat_perubahan.dart';
import 'package:nusarempah_digital/data/sinkron/mesin_sinkron.dart';
import 'package:nusarempah_digital/data/sinkron/pemeta_sinkron.dart';
import 'package:nusarempah_digital/fitur/autentikasi/data/repositori_autentikasi_impl.dart';
import 'package:nusarempah_digital/fitur/autentikasi/domain/pengguna.dart';
import 'package:nusarempah_digital/fitur/foto/layanan_foto.dart';
import 'package:nusarempah_digital/fitur/mutu/data/repositori_mutu_impl.dart';
import 'package:nusarempah_digital/fitur/pembelian/data/repositori_pembelian_impl.dart';
import 'package:nusarempah_digital/fitur/pembelian/domain/pembelian.dart';
import 'package:nusarempah_digital/fitur/petani/data/repositori_petani_impl.dart';
import 'package:nusarempah_digital/fitur/stok/data/repositori_stok_impl.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:nusarempah_server/server.dart' as srv;
import 'package:nusarempah_server/server.dart' hide Pengguna;
import 'package:shelf/shelf.dart' as shelf;

const rahasiaUji = 'rahasia-uji-yang-panjangnya-minimal-32-karakter';
const pinUji = '123456';

/// Foto sampel tiruan (awal berkas JPEG).
const fotoUji = [0xFF, 0xD8, 0xFF, 0xE0, 0, 16, 74, 70, 73, 70];

/// Kamera tiruan untuk widget test.
class PengambilFotoUji implements PengambilFoto {
  int dipanggil = 0;
  @override
  Future<List<int>?> ambil() async {
    dipanggil++;
    return fotoUji;
  }
}

/// Folder sementara untuk berkas foto di pengujian.
Future<Directory> Function() folderUji() {
  final d = Directory.systemTemp.createTempSync('nr_uji_');
  return () async => d;
}

/// Jam yang bisa diatur, dipakai bersama server dan perangkat.
class JamUji {
  DateTime sekarang = DateTime.utc(2027, 3, 1, 1);
  DateTime call() => sekarang;
  void maju(Duration d) => sekarang = sekarang.add(d);
}

/// Server pusat asli (logika, izin, aturan konflik) dengan penyimpanan memori.
/// Dihubungkan ke klien HTTP tanpa jaringan sungguhan, dan bisa
/// disimulasikan putus sinyal.
class ServerUji {
  ServerUji(this.jam, {bool masukCepat = false}) {
    simpan = PenyimpananMemori(jam: jam.call);
    api = ApiServer(simpan: simpan, token: PenerbitToken(rahasiaUji), jam: jam.call, demo: masukCepat, pinMasukCepat: masukCepat ? pinUji : null);
  }

  final JamUji jam;
  late final PenyimpananMemori simpan;
  late final ApiServer api;

  /// Tidak ada sinyal: semua permintaan gagal.
  bool putus = false;

  /// Server memproses kiriman, tetapi jawabannya hilang (sinyal putus di
  /// tengah). Berlaku sekali.
  bool hilangkanJawabanBerikut = false;

  int jumlahPermintaan = 0;

  Future<void> siapkan() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await isiAcuan(simpan, {
      'gudang': [
        {'id': 'gd-1', 'nama': 'Gudang K1', 'kecamatan': 'K1'},
        {'id': 'gd-2', 'nama': 'Gudang K2', 'kecamatan': 'K2'},
      ],
      'komoditas': [
        {'id': 'cengkeh', 'nama': 'Cengkeh', 'berat_min_kg': 0.5, 'berat_maks_kg': 2000, 'harga_min': 20000, 'harga_maks': 300000},
        {'id': 'pala', 'nama': 'Pala', 'berat_min_kg': 0.5, 'berat_maks_kg': 2000, 'harga_min': 20000, 'harga_maks': 300000},
      ],
    });
    for (final (kode, peran, kec) in [
      ('AGN01', Peran.agen, 'K1'),
      ('AGN02', Peran.agen, 'K1'),
      ('GDG01', Peran.gudang, 'K1'),
      ('KEU01', Peran.keuangan, 'K1'),
      ('PGR01', Peran.pengurus, 'K1'),
      ('AGN21', Peran.agen, 'K2'),
    ]) {
      await simpan.simpanPengguna(srv.Pengguna(
          id: 'u-$kode', kode: kode, nama: 'Nama $kode', peran: peran, kecamatan: kec, hashSandi: hashSandi(pinUji, iterasi: 1000)));
    }
    // Acuan iterasi 2: standar grade A/B dan tabel harga (dibuat pengurus).
    final mulai = DateTime.utc(2027, 2, 1);
    await simpan.transaksi((s) async {
      Future<void> tulis(String e, String id, Map<String, Object?> d) => s.simpan(Rekaman(
          entitas: e, id: id, data: d, kecamatan: kecamatanSemua, diubahPada: mulai, diubahOleh: 'u-PGR01', peran: Peran.pengurus));
      for (final (kom, dasar) in [('cengkeh', 100000), ('pala', 90000)]) {
        for (final (i, g) in ['A', 'B'].indexed) {
          await tulis(Entitas.standarGrade, '$kom-$g', {'komoditas': kom, 'grade': g, 'nama': 'Mutu $g', 'kriteria': 'CONTOH kriteria $g', 'urutan': i, 'aktif': true});
          await tulis(Entitas.harga, 'harga-$kom-$g', {
            'komoditas': kom,
            'grade': g,
            'harga_per_kg': dasar - i * 10000,
            'berlaku_mulai': mulai.toIso8601String(),
          });
        }
      }
    });
  }

  http.Client klien() => MockClient((req) async {
        jumlahPermintaan++;
        if (putus) throw http.ClientException('Tidak ada sinyal');
        final res = await api.handler(shelf.Request(req.method, req.url, body: req.bodyBytes, headers: req.headers));
        final body = await res.read().expand((c) => c).toList();
        if (hilangkanJawabanBerikut && req.url.path.endsWith('/kirim')) {
          hilangkanJawabanBerikut = false;
          throw http.ClientException('Sinyal putus sebelum jawaban diterima');
        }
        return http.Response.bytes(body, res.statusCode, headers: res.headers);
      });
}

/// Satu ponsel lapangan lengkap dengan basis data, repositori, dan mesin sinkron.
class PerangkatUji {
  PerangkatUji._(this.server, this.db, this.rahasia, this.auth);

  final ServerUji server;
  final BasisData db;
  final PenyimpananRahasiaMemori rahasia;
  final RepositoriAutentikasiImpl auth;
  late Pengguna pengguna;
  late PenyandiData penyandi;
  late PencatatPerubahan pencatat;
  late RepositoriPetaniImpl petani;
  late RepositoriPembelianImpl pembelian;
  late RepositoriMutuImpl mutu;
  late LayananFoto foto;
  late RepositoriStokImpl stok;
  late RepositoriKetertelusuranImpl telusur;
  late MesinSinkron mesin;
  late KlienApi api;

  static Future<PerangkatUji> masuk(ServerUji server, String kode, {int ukuranPaket = 50}) async {
    final rahasia = PenyimpananRahasiaMemori();
    final api = KlienApi(urlDasar: 'http://server.uji', http: server.klien(), token: () => rahasia.baca(RepositoriAutentikasiImpl.kunciToken));
    final auth = RepositoriAutentikasiImpl(api: api, rahasia: rahasia, jam: server.jam.call, iterasiPin: 1000);
    final d = PerangkatUji._(server, BasisData(NativeDatabase.memory()), rahasia, auth);
    d.api = api;
    d.pengguna = await auth.masuk(kode, pinUji);
    d.penyandi = await PenyandiData.muat(rahasia);
    final konteks = KonteksPengguna(pengguna: d.pengguna, perangkatId: await auth.perangkatId());
    d.pencatat = PencatatPerubahan(d.db, konteks, jam: server.jam.call);
    d.petani = RepositoriPetaniImpl(d.db, d.pencatat, d.penyandi);
    d.foto = LayananFoto(d.db, api, folderUji());
    d.mutu = RepositoriMutuImpl(d.db, d.pencatat, d.foto);
    d.pembelian = RepositoriPembelianImpl(d.db, d.pencatat, d.mutu, d.foto);
    d.stok = RepositoriStokImpl(d.db, d.pencatat);
    d.telusur = RepositoriKetertelusuranImpl(d.db, d.pencatat, PemetaSinkron(d.db, d.penyandi));
    d.mesin = MesinSinkron(
        db: d.db,
        api: api,
        pemeta: PemetaSinkron(d.db, d.penyandi),
        konteks: konteks,
        jam: server.jam.call,
        ukuranPaket: ukuranPaket,
        unggahFoto: d.foto.unggahTertunda);
    return d;
  }

  /// Draf pembelian lengkap: grade, harga dari tabel, dan foto sampel.
  /// Tabel harga harus sudah tersinkron ke perangkat ini.
  Future<DraftPembelian> draf(String petaniId, {double berat = 25, String komoditas = 'cengkeh', String grade = 'A', double potongan = 0, String? lahanId}) async {
    final h = await mutu.hargaBerlaku(komoditas, grade);
    return DraftPembelian(
      petaniId: petaniId,
      komoditasId: komoditas,
      beratKotorKg: berat,
      potonganKg: potongan,
      hargaPerKg: h?.hargaPerKg,
      hargaId: h?.id,
      grade: grade,
      lahanId: lahanId,
      fotoSampel: fotoUji,
      durasiCatat: const Duration(seconds: 70),
    );
  }

  Future<void> tutup() => db.close();
}
