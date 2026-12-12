// Uji beban server (deliverable 6.2, iterasi 3).
//
// Mensimulasikan banyak ponsel lapangan yang kembali bersinyal bersamaan dan
// mengirim antrean offline (skenario terberat untuk N2), terhadap server HTTP
// sungguhan (lokal atau hasil deploy). Setiap perangkat:
//   1. masuk dengan akun agen demo,
//   2. menarik data awal (petani, harga, dst.),
//   3. mengirim antrean pembelian dalam paket 50 rekaman,
//   4. mengirim ulang paket pertama (sinyal putus: harus idempoten),
//   5. menarik lagi perubahan terbaru.
//
// Jumlah default 40 perangkat mengikuti kebutuhan perangkat proyek (±40 ponsel
// agen dan petugas). Dokumen tidak memberi angka waktu respons; batas lulus di
// bawah adalah asumsi yang dicatat di laporan iterasi 3.
//
// Pemakaian:
//   NR_DEMO_PIN=xxxxxx dart run tool/uji_beban.dart --url http://127.0.0.1:8080
//   [--perangkat 40] [--transaksi 35]
//
// Data yang dikirim ditandai catatan "UJI BEBAN" dan memakai server demo:
// jangan dijalankan ke server produksi.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:nusarempah_protokol/protokol.dart';

const _batasP95Ms = 5000;
const _batasGagalPersen = 0.0;

Future<void> main(List<String> args) async {
  String opsi(String nama, String bawaan) {
    final i = args.indexOf('--$nama');
    return i >= 0 && i + 1 < args.length ? args[i + 1] : bawaan;
  }

  final url = opsi('url', 'http://127.0.0.1:8080');
  final jumlahPerangkat = int.parse(opsi('perangkat', '40'));
  final transaksi = int.parse(opsi('transaksi', '35'));
  final pin = Platform.environment['NR_DEMO_PIN'];
  if (pin == null || pin.isEmpty) {
    stderr.writeln('Isi NR_DEMO_PIN dengan PIN akun demo.');
    exit(64);
  }
  const akun = ['AGN01', 'AGN02', 'AGN11', 'AGN21'];

  final waktu = <String, List<int>>{};
  var gagal = 0;
  var diterima = 0;
  var ditolak = 0;
  var duplikatAman = 0;
  final galat = <String>[];

  Future<http.Response> ukur(String jenis, Future<http.Response> Function() f) async {
    final sw = Stopwatch()..start();
    try {
      final r = await f().timeout(const Duration(seconds: 60));
      (waktu[jenis] ??= []).add(sw.elapsedMilliseconds);
      if (r.statusCode >= 400) {
        gagal++;
        if (galat.length < 10) galat.add('$jenis ${r.statusCode}: ${r.body.length > 200 ? r.body.substring(0, 200) : r.body}');
      }
      return r;
    } catch (e) {
      gagal++;
      (waktu[jenis] ??= []).add(sw.elapsedMilliseconds);
      if (galat.length < 10) galat.add('$jenis: $e');
      rethrow;
    }
  }

  Future<void> perangkat(int n) async {
    final klien = http.Client();
    final acak = Random(n);
    try {
      final kode = akun[n % akun.length];
      final masuk = await ukur('masuk', () => klien.post(Uri.parse('$url/v1/masuk'), body: jsonEncode({'kode': kode, 'sandi': pin})));
      if (masuk.statusCode != 200) return;
      final j = jsonDecode(masuk.body) as Map<String, Object?>;
      final token = j['token']! as String;
      final p = j['pengguna']! as Map<String, Object?>;
      final kepala = {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'};

      // Tarik data awal sampai habis.
      final contoh = <Map<String, Object?>>[];
      var sejak = 0;
      for (var lagi = true; lagi;) {
        final r = await ukur('tarik', () => klien.get(Uri.parse('$url/v1/sinkron/tarik?sejak=$sejak&batas=1000'), headers: kepala));
        if (r.statusCode != 200) return;
        final t = jsonDecode(r.body) as Map<String, Object?>;
        for (final x in (t['rekaman']! as List).cast<Map<String, Object?>>()) {
          if (x['entitas'] == Entitas.pembelian && contoh.length < 200) contoh.add(Map<String, Object?>.from(x['data']! as Map));
        }
        sejak = (t['seq_akhir']! as num).toInt();
        lagi = t['masih_ada'] == true;
      }
      if (contoh.isEmpty) throw StateError('Tidak ada pembelian contoh untuk $kode');

      // Antrean offline ±1 minggu: pembelian baru berbasis petani/harga nyata.
      final sekarang = DateTime.now().toUtc();
      final antrean = [
        for (var i = 0; i < transaksi; i++)
          () {
            final c = contoh[acak.nextInt(contoh.length)];
            final id = 'beban-${sekarang.millisecondsSinceEpoch}-$n-$i';
            return Rekaman(
              entitas: Entitas.pembelian,
              id: id,
              data: {
                ...c,
                'no_nota': 'BEBAN-$n-$i-${sekarang.millisecondsSinceEpoch % 100000}',
                'no_nota_kertas': null,
                'catatan': 'UJI BEBAN',
              },
              kecamatan: p['kecamatan']! as String,
              diubahPada: sekarang.subtract(Duration(minutes: acak.nextInt(7 * 24 * 60))),
              diubahOleh: p['id']! as String,
              peran: Peran.agen,
            );
          }(),
      ];
      for (var i = 0; i < antrean.length; i += 50) {
        final paket = antrean.sublist(i, min(i + 50, antrean.length));
        final r = await ukur('kirim', () => klien.post(Uri.parse('$url/v1/sinkron/kirim'), headers: kepala, body: jsonEncode({'rekaman': [for (final x in paket) x.toJson()]})));
        if (r.statusCode != 200) return;
        for (final h in ((jsonDecode(r.body) as Map)['hasil']! as List).cast<Map<String, Object?>>()) {
          HasilKirim.fromJson(h).status == StatusKirim.diterima ? diterima++ : ditolak++;
        }
      }
      // Kirim ulang paket pertama: tidak boleh menggandakan data.
      final ulang = antrean.take(min(50, antrean.length)).toList();
      final r = await ukur('kirim ulang', () => klien.post(Uri.parse('$url/v1/sinkron/kirim'), headers: kepala, body: jsonEncode({'rekaman': [for (final x in ulang) x.toJson()]})));
      if (r.statusCode == 200) {
        duplikatAman += ((jsonDecode(r.body) as Map)['hasil']! as List).cast<Map<String, Object?>>().where((h) => HasilKirim.fromJson(h).status == StatusKirim.diterima).length;
      }
      await ukur('tarik', () => klien.get(Uri.parse('$url/v1/sinkron/tarik?sejak=$sejak&batas=1000'), headers: kepala));
    } catch (_) {
      // sudah dicatat di ukur()
    } finally {
      klien.close();
    }
  }

  stdout.writeln('Uji beban: $jumlahPerangkat perangkat × $transaksi transaksi ke $url');
  final total = Stopwatch()..start();
  await Future.wait([for (var n = 0; n < jumlahPerangkat; n++) perangkat(n)]);
  total.stop();

  int persentil(List<int> xs, double q) {
    final s = [...xs]..sort();
    return s[min(s.length - 1, (q * s.length).ceil() - 1)];
  }

  final semua = [for (final v in waktu.values) ...v];
  final permintaan = semua.length;
  stdout.writeln('\nJenis          jumlah   p50 ms   p95 ms   maks ms');
  for (final e in waktu.entries) {
    stdout.writeln('${e.key.padRight(14)} ${e.value.length.toString().padLeft(6)} ${persentil(e.value, .5).toString().padLeft(8)} '
        '${persentil(e.value, .95).toString().padLeft(8)} ${e.value.reduce(max).toString().padLeft(9)}');
  }
  final p95 = semua.isEmpty ? 0 : persentil(semua, .95);
  final gagalPersen = permintaan == 0 ? 100.0 : gagal * 100 / permintaan;
  stdout.writeln('\nTotal waktu         : ${total.elapsedMilliseconds} ms');
  stdout.writeln('Permintaan          : $permintaan (gagal $gagal = ${gagalPersen.toStringAsFixed(2)}%)');
  stdout.writeln('Rekaman diterima    : $diterima, ditolak $ditolak (harapan: ${jumlahPerangkat * transaksi} diterima, 0 ditolak)');
  stdout.writeln('Kirim ulang aman    : $duplikatAman rekaman diakui tanpa duplikat');
  stdout.writeln('p95 semua permintaan: $p95 ms (batas $_batasP95Ms ms)');
  for (final g in galat) {
    stdout.writeln('  galat: $g');
  }
  final lulus = gagalPersen <= _batasGagalPersen && p95 <= _batasP95Ms && diterima == jumlahPerangkat * transaksi && ditolak == 0;
  stdout.writeln(lulus ? '\nLULUS' : '\nTIDAK LULUS');
  exit(lulus ? 0 : 1);
}
