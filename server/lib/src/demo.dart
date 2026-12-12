import 'dart:io' show ZLibEncoder;
import 'dart:math';

import 'package:nusarempah_protokol/protokol.dart';

import 'acuan.dart';
import 'keamanan.dart';
import 'penyimpanan.dart';
import 'slip.dart';

/// Data contoh untuk demo EAS. SEMUA nama orang, desa, dan angka di sini
/// fiktif; ditandai `demo: true` agar tidak tercampur dengan data koperasi.
///
/// Isinya meniru kondisi di dokumen supaya demo memperlihatkan masalah dan
/// jawabannya:
/// - 3 kecamatan pilot, ±40 petani per kecamatan dengan lahan,
/// - cengkeh/pala/fuli dengan harga sekitar Rp100 ribu/kg (Soal 2c),
/// - riwayat pembelian 8 minggu; sebagian kecil terlambat sinkron (> 24 jam, N2),
/// - pembatalan beralasan, timbang ulang gudang dengan selisih > 2% (R6),
/// - stock opname dengan selisih ±4% (indikator MOV ≤ 5%),
/// - pembelian 2 hari terakhir belum diterima gudang (stok dalam perjalanan).
///
/// Tambahan iterasi 2:
/// - standar grade A/B/C per komoditas (kriteria CONTOH, menunggu deliverable
///   petugas mutu) dan tabel harga per grade yang naik 3 minggu lalu (F7, F13),
/// - setiap pembelian punya grade, harga dari tabel, foto sampel, dan slip (F10),
/// - cek ulang grade di gudang dan uji silang dengan pembeli (±92% sama),
/// - alur bayar: disetujui → diekspor → dibayar menurut mutasi bank; waktu bayar
///   makin cepat dari ±9 hari ke ±4 hari (F5, F6); beberapa transfer gagal dan
///   beberapa petani belum punya rekening.
abstract final class DataDemo {
  static const kecamatan = ['Pilot Maluku', 'Pilot Sulawesi Utara', 'Pilot NTT'];

  /// Akun demo per peran dan kecamatan. PIN tidak ada di kode.
  static const akun = [
    ('AGN01', 'Agen Demo Maluku 1', Peran.agen, 'Pilot Maluku'),
    ('AGN02', 'Agen Demo Maluku 2', Peran.agen, 'Pilot Maluku'),
    ('GDG01', 'Gudang Demo Maluku', Peran.gudang, 'Pilot Maluku'),
    ('AGN11', 'Agen Demo Sulawesi Utara', Peran.agen, 'Pilot Sulawesi Utara'),
    ('GDG11', 'Gudang Demo Sulawesi Utara', Peran.gudang, 'Pilot Sulawesi Utara'),
    ('AGN21', 'Agen Demo NTT', Peran.agen, 'Pilot NTT'),
    ('GDG21', 'Gudang Demo NTT', Peran.gudang, 'Pilot NTT'),
    ('KEU01', 'Keuangan Demo', Peran.keuangan, 'Pilot Maluku'),
    ('PGR01', 'Pengurus Demo', Peran.pengurus, 'Pilot Maluku'),
  ];

  static const _gudang = {'Pilot Maluku': 'gd-mlk', 'Pilot Sulawesi Utara': 'gd-sulut', 'Pilot NTT': 'gd-ntt'};

  static const _desa = {
    'Pilot Maluku': ['Desa Air Manis', 'Desa Batu Lima', 'Desa Tanjung Pala', 'Desa Waimeteng'],
    'Pilot Sulawesi Utara': ['Desa Tumaluntung', 'Desa Kalasey Dua', 'Desa Watulaney', 'Desa Pinaras'],
    'Pilot NTT': ['Desa Oenaek', 'Desa Fatuleu Baru', 'Desa Naibonat Dua', 'Desa Lelogama'],
  };

  static const _depan = {
    'Pilot Maluku': ['Yance', 'Sarah', 'Abdul', 'Marthen', 'Nurhayati', 'Jopie', 'Siti', 'Hasan', 'Febe', 'Ruben', 'Halima', 'Dominggus'],
    'Pilot Sulawesi Utara': ['Jefry', 'Meiske', 'Royke', 'Deisy', 'Stenly', 'Novita', 'Frangky', 'Lenny', 'Hendrik', 'Sientje', 'Arnold', 'Vonny'],
    'Pilot NTT': ['Yohanes', 'Maria', 'Fransiskus', 'Agustina', 'Petrus', 'Yuliana', 'Kornelis', 'Theresia', 'Benediktus', 'Margareta', 'Aloysius', 'Elisabeth'],
  };

  static const _belakang = {
    'Pilot Maluku': ['Tuasikal', 'Latumahina', 'Wattimena', 'Sahetapy', 'Tupamahu', 'Pelupessy', 'Ohorella', 'Rumalatu'],
    'Pilot Sulawesi Utara': ['Mandagi', 'Rumengan', 'Lumempouw', 'Wenas', 'Kalangi', 'Sumampouw', 'Tumbelaka', 'Pangemanan'],
    'Pilot NTT': ['Bria', 'Nahak', 'Seran', 'Manek', 'Tefa', 'Neno', 'Kolo', 'Taek'],
  };

  /// Komoditas: (id, porsi transaksi, harga dasar per kg, berat tipikal maks).
  static const _komoditas = [('cengkeh', 0.5, 100000, 120.0), ('pala', 0.35, 90000, 100.0), ('fuli', 0.15, 220000, 25.0)];

  static const _alasanBatal = ['Salah input berat, dicatat ulang', 'Petani membatalkan penjualan', 'Komoditas salah pilih'];

  /// Standar grade CONTOH (placeholder) sampai petugas mutu menyerahkan
  /// standar resmi (deliverable K). Rasio harga terhadap grade A.
  static const grade = [
    ('A', 'Mutu A', 1.0, 'CONTOH: kadar air ≤ 12%, benda asing ≤ 0,5%, warna merata, utuh'),
    ('B', 'Mutu B', 0.9, 'CONTOH: kadar air ≤ 14%, benda asing ≤ 1%, sedikit pecah'),
    ('C', 'Mutu C', 0.78, 'CONTOH: kadar air ≤ 16%, benda asing ≤ 3%, banyak pecah atau warna kusam'),
  ];

  /// Warna dasar foto contoh per komoditas (RGB).
  static const _warna = {'cengkeh': (92, 52, 30), 'pala': (150, 105, 60), 'fuli': (190, 60, 40)};

  static const _bank = ['BRI', 'BNI', 'Mandiri', 'BPD Demo'];

  static String idHarga(String kom, String grade, int versi) => 'harga-$kom-$grade-$versi';
  static String idFotoContoh(String kom, String grade) => 'foto-demo-$kom-$grade';
}

/// Foto contoh sederhana (PNG bertekstur) agar demo tidak butuh berkas gambar.
List<int> fotoContohPng(int r, int g, int b, {int ukuran = 96, int benih = 1}) {
  final acak = Random(benih);
  final mentah = <int>[];
  for (var y = 0; y < ukuran; y++) {
    mentah.add(0);
    for (var x = 0; x < ukuran; x++) {
      final t = acak.nextInt(50) - 25 + (((x ~/ 6) + (y ~/ 6)).isEven ? 12 : -12);
      mentah..add((r + t).clamp(0, 255))..add((g + t).clamp(0, 255))..add((b + t).clamp(0, 255));
    }
  }
  List<int> potong(String jenis, List<int> isi) {
    final tipe = jenis.codeUnits;
    final panjang = [isi.length >> 24 & 255, isi.length >> 16 & 255, isi.length >> 8 & 255, isi.length & 255];
    final c = _crc32([...tipe, ...isi]);
    return [...panjang, ...tipe, ...isi, c >> 24 & 255, c >> 16 & 255, c >> 8 & 255, c & 255];
  }
  final ihdr = [0, 0, 0, ukuran, 0, 0, 0, ukuran, 8, 2, 0, 0, 0];
  return [
    0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
    ...potong('IHDR', ihdr),
    ...potong('IDAT', ZLibEncoder().convert(mentah)),
    ...potong('IEND', const []),
  ];
}

int _crc32(List<int> data) {
  var c = 0xFFFFFFFF;
  for (final b in data) {
    c ^= b;
    for (var k = 0; k < 8; k++) {
      c = (c & 1) != 0 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
    }
  }
  return c ^ 0xFFFFFFFF;
}

/// Hasil pengisian, untuk dicetak di konsol.
class RingkasanDemo {
  int petani = 0, lahan = 0, pembelian = 0, pembatalan = 0, penerimaan = 0, selisihTimbangBesar = 0, terlambat = 0, opname = 0;
  int slip = 0, dibayar = 0, ujiSilang = 0;
  @override
  String toString() => 'petani $petani, lahan $lahan, pembelian $pembelian (terlambat sinkron $terlambat), '
      'pembatalan $pembatalan, penerimaan $penerimaan (selisih > 2%: $selisihTimbangBesar), opname $opname, '
      'slip $slip, dibayar $dibayar, uji silang $ujiSilang';
}

/// Mengisi data demo. Tidak melakukan apa pun jika data demo sudah ada,
/// sehingga aman dipanggil setiap server menyala.
Future<RingkasanDemo?> isiDataDemo(
  Penyimpanan simpan, {
  required String pin,
  DateTime? sekarang,
  int benih = 2027,
  int iterasiPin = 60000,
}) async {
  final kini = (sekarang ?? DateTime.now().toUtc()).toUtc();
  if (await simpan.penggunaDariKode('AGN01') case final p? when p.nama.startsWith('Agen Demo')) {
    if ((await simpan.semua(Entitas.petani)).isNotEmpty) return null;
  }

  await isiAcuan(simpan, {
    'gudang': [
      for (final k in DataDemo.kecamatan) {'id': DataDemo._gudang[k], 'nama': 'Gudang ${k.replaceFirst('Pilot ', '')} (demo)', 'kecamatan': k},
    ],
    'komoditas': [
      {'id': 'cengkeh', 'kode': 'cengkeh', 'nama': 'Cengkeh', 'berat_min_kg': 0.5, 'berat_maks_kg': 2000, 'harga_min': 20000, 'harga_maks': 300000},
      {'id': 'pala', 'kode': 'pala', 'nama': 'Pala', 'berat_min_kg': 0.5, 'berat_maks_kg': 2000, 'harga_min': 20000, 'harga_maks': 300000},
      {'id': 'fuli', 'kode': 'fuli', 'nama': 'Fuli', 'berat_min_kg': 0.1, 'berat_maks_kg': 500, 'harga_min': 50000, 'harga_maks': 600000},
    ],
  });

  final hash = hashSandi(pin, iterasi: iterasiPin);
  for (final (kode, nama, peran, kec) in DataDemo.akun) {
    final ada = await simpan.penggunaDariKode(kode);
    await simpan.simpanPengguna(Pengguna(id: ada?.id ?? 'u-$kode', kode: kode, nama: nama, peran: peran, kecamatan: kec, hashSandi: hash));
  }

  final acak = Random(benih);
  final r = RingkasanDemo();
  var nomor = 0;
  String id(String awalan) => '$awalan-demo-${(++nomor).toString().padLeft(6, '0')}';
  double bulat(double v, [int digit = 1]) => double.parse(v.toStringAsFixed(digit));

  var jamSlip = kini;
  final slip = PembuatSlip(PengirimSlipSimulasi(), jam: () => jamSlip);
  final pgr = DataDemo.akun.firstWhere((a) => a.$3 == Peran.pengurus).$1;
  final keu = DataDemo.akun.firstWhere((a) => a.$3 == Peran.keuangan).$1;

  // Foto contoh (sampel dan panduan) dibagi semua transaksi demo.
  for (final kom in DataDemo._warna.keys) {
    for (final (i, g) in DataDemo.grade.indexed) {
      final (r0, g0, b0) = DataDemo._warna[kom]!;
      final redup = 1 - i * 0.15;
      await simpan.simpanFoto(DataDemo.idFotoContoh(kom, g.$1),
          fotoContohPng((r0 * redup).round(), (g0 * redup).round(), (b0 * redup).round(), benih: kom.length * 10 + i));
    }
  }

  await simpan.transaksi((s) async {
    Future<Rekaman> tulis(String entitas, String idRek, Map<String, Object?> data, String kec, DateTime pada, String oleh, Peran peran,
        {Duration tunda = const Duration(minutes: 20)}) async {
      final terima = pada.add(tunda);
      return s.simpan(
        Rekaman(entitas: entitas, id: idRek, data: {...data, 'demo': true}, kecamatan: kec, diubahPada: pada, diubahOleh: oleh, peran: peran),
        diterimaPada: terima.isAfter(kini) ? kini : terima,
      );
    }

    // --- Standar grading (F7) dan tabel harga per grade (F13).
    final mulaiHarga = [kini.subtract(const Duration(days: 70)), kini.subtract(const Duration(days: 21))];
    for (final kom in DataDemo._komoditas) {
      for (final g in DataDemo.grade) {
        await tulis(Entitas.foto, DataDemo.idFotoContoh(kom.$1, g.$1), {'jenis': 'panduan', 'komoditas': kom.$1, 'grade': g.$1},
            kecamatanSemua, mulaiHarga[0], 'u-$pgr', Peran.pengurus);
        await tulis(Entitas.standarGrade, '${kom.$1}-${g.$1}', {
          'komoditas': kom.$1,
          'grade': g.$1,
          'nama': g.$2,
          'kriteria': g.$4,
          'foto_panduan_id': DataDemo.idFotoContoh(kom.$1, g.$1),
          'urutan': DataDemo.grade.indexOf(g),
          'aktif': true,
        }, kecamatanSemua, mulaiHarga[0], 'u-$pgr', Peran.pengurus);
        for (final (v, mulai) in mulaiHarga.indexed) {
          await tulis(Entitas.harga, DataDemo.idHarga(kom.$1, g.$1, v + 1), {
            'komoditas': kom.$1,
            'grade': g.$1,
            'harga_per_kg': ((kom.$3 * g.$3 * (v == 0 ? 1.0 : 1.05)) / 500).round() * 500,
            'berlaku_mulai': mulai.toIso8601String(),
            'catatan': v == 0 ? 'Harga awal musim (demo)' : 'Penyesuaian harga pasar (demo)',
          }, kecamatanSemua, mulai, 'u-$pgr', Peran.pengurus);
        }
      }
    }
    Future<Rekaman> hargaPada(String kom, String grade, DateTime pada) async =>
        (await s.ambil(Entitas.harga, DataDemo.idHarga(kom, grade, pada.isBefore(mulaiHarga[1]) ? 1 : 2)))!;

    for (final kec in DataDemo.kecamatan) {
      final agen = [for (final a in DataDemo.akun) if (a.$4 == kec && a.$3 == Peran.agen) a.$1];
      final gudangKode = DataDemo.akun.firstWhere((a) => a.$4 == kec && a.$3 == Peran.gudang).$1;
      final gudangId = DataDemo._gudang[kec]!;
      final desa = DataDemo._desa[kec]!;

      // --- Petani dan lahan (F1), didaftarkan 9–8 minggu lalu.
      final petani = <({String id, String kode, String nama, String desa, String agen})>[];
      final urutPerAgen = <String, int>{};
      for (var i = 0; i < 40; i++) {
        final a = agen[i % agen.length];
        final u = urutPerAgen[a] = (urutPerAgen[a] ?? 0) + 1;
        final nama = '${DataDemo._depan[kec]![acak.nextInt(12)]} ${DataDemo._belakang[kec]![acak.nextInt(8)]}';
        final p = (id: id('petani'), kode: 'P-$a-${u.toString().padLeft(4, '0')}', nama: nama, desa: desa[acak.nextInt(desa.length)], agen: a);
        petani.add(p);
        final pada = kini.subtract(Duration(days: 63 - acak.nextInt(7), hours: acak.nextInt(8)));
        await tulis(Entitas.petani, p.id, {
          'kode': p.kode,
          'nama': p.nama,
          'nik': null,
          'telepon': acak.nextDouble() < 0.97 ? '08${['12', '13', '21', '52', '53'][acak.nextInt(5)]}${(10000000 + acak.nextInt(89999999))}' : null,
          ...(acak.nextDouble() < 0.9
              ? {
                  'bank': DataDemo._bank[acak.nextInt(DataDemo._bank.length)],
                  'no_rekening': '${1000000000 + acak.nextInt(899999999)}',
                  'nama_rekening': p.nama,
                }
              : <String, Object?>{}),
          'desa': p.desa,
          'kecamatan': kec,
          'kelompok_tani': 'Poktan ${p.desa.replaceFirst('Desa ', '')} ${1 + acak.nextInt(3)}',
          'persetujuan_data': true,
          'persetujuan_pada': pada.toIso8601String(),
          'aktif': true,
        }, kec, pada, 'u-$a', Peran.agen);
        r.petani++;
        for (var j = 0; j < 1 + acak.nextInt(2); j++) {
          final kom = j == 0 ? 'cengkeh' : (acak.nextBool() ? 'pala' : 'cengkeh');
          await tulis(Entitas.lahan, id('lahan'), {
            'petani_id': p.id,
            'nama': 'Kebun ${['Atas', 'Bawah', 'Dusun', 'Pantai'][acak.nextInt(4)]}',
            'desa': p.desa,
            'luas_ha': bulat(0.3 + acak.nextDouble() * 2.2, 2),
            'komoditas': kom,
            'jumlah_pohon': 40 + acak.nextInt(260),
            'aktif': true,
          }, kec, pada.add(const Duration(minutes: 5)), 'u-$a', Peran.agen);
          r.lahan++;
        }
      }

      // --- Pembelian 8 minggu (F2), penerimaan gudang (F3), pembatalan.
      final stokMasuk = <String, double>{};
      for (var hari = 56; hari >= 0; hari--) {
        final jumlah = 2 + acak.nextInt(4); // 2–5 transaksi per hari per kecamatan
        for (var n = 0; n < jumlah; n++) {
          final p = petani[acak.nextInt(petani.length)];
          final x = acak.nextDouble();
          final kom = x < DataDemo._komoditas[0].$2
              ? DataDemo._komoditas[0]
              : x < DataDemo._komoditas[0].$2 + DataDemo._komoditas[1].$2
                  ? DataDemo._komoditas[1]
                  : DataDemo._komoditas[2];
          final pada = DateTime.utc(kini.year, kini.month, kini.day).subtract(Duration(days: hari)).add(Duration(hours: 0 + acak.nextInt(9), minutes: acak.nextInt(60)));
          if (pada.isAfter(kini)) continue;
          final kotor = bulat(3 + acak.nextDouble() * kom.$4);
          final potongan = bulat(kotor * (0.005 + acak.nextDouble() * 0.015));
          final bersih = bulat(kotor - potongan);
          final y = acak.nextDouble();
          final grade = y < 0.5 ? 'A' : (y < 0.85 ? 'B' : 'C');
          final h = await hargaPada(kom.$1, grade, pada);
          final harga = h.data['harga_per_kg']! as int;
          final tgl = '${(pada.year % 100).toString().padLeft(2, '0')}${pada.month.toString().padLeft(2, '0')}${pada.day.toString().padLeft(2, '0')}';
          final idBeli = id('beli');
          // Penundaan sinkron: umumnya < 6 jam, sebagian 6–24 jam, ±4% > 24 jam (agen di luar sinyal).
          final q = acak.nextDouble();
          final tunda = q < 0.85
              ? Duration(minutes: 5 + acak.nextInt(360))
              : q < 0.96
                  ? Duration(hours: 6 + acak.nextInt(18))
                  : Duration(hours: 26 + acak.nextInt(48));
          if (tunda > const Duration(hours: 24)) r.terlambat++;
          final beli = await tulis(Entitas.pembelian, idBeli, {
            'no_nota': '${p.agen}-$tgl-${(n + 1).toString().padLeft(3, '0')}',
            'no_nota_kertas': null,
            'petani_id': p.id,
            'petani_kode': p.kode,
            'petani_nama': p.nama,
            'lahan_id': null,
            'desa': p.desa,
            'komoditas': kom.$1,
            'gudang_id': gudangId,
            'berat_kotor_kg': kotor,
            'potongan_kg': potongan,
            'berat_bersih_kg': bersih,
            'grade': grade,
            'harga_id': h.id,
            'harga_per_kg': harga,
            'total_rp': (bersih * harga).round(),
            'foto_sampel_id': DataDemo.idFotoContoh(kom.$1, grade),
            'durasi_catat_detik': 70 + acak.nextInt(150),
            'dicatat_oleh_kode': p.agen,
          }, kec, pada, 'u-${p.agen}', Peran.agen, tunda: tunda);
          r.pembelian++;
          jamSlip = beli.diterimaServer ?? pada.add(tunda);
          await slip.pembelian(s, beli);
          r.slip++;

          if (acak.nextDouble() < 0.02) {
            await tulis(Entitas.pembatalan, idBeli, {'pembelian_id': idBeli, 'alasan': DataDemo._alasanBatal[acak.nextInt(3)]}, kec,
                pada.add(Duration(minutes: 10 + acak.nextInt(50))), 'u-${p.agen}', Peran.agen);
            jamSlip = pada.add(const Duration(hours: 1));
            await slip.pembatalan(s, (await s.ambil(Entitas.pembatalan, idBeli))!);
            r.pembatalan++;
            continue;
          }
          if (hari < 2) continue; // masih dalam perjalanan ke gudang
          final besar = acak.nextDouble() < 0.04;
          final susut = besar ? 0.022 + acak.nextDouble() * 0.03 : acak.nextDouble() * 0.012;
          final terima = bulat(bersih * (1 - susut));
          final selisih = bulat((bersih - terima) / bersih * 100, 2);
          if (selisih > 2) r.selisihTimbangBesar++;
          // Cek ulang grade di gudang: ±93% sama dengan grade agen.
          final urutGrade = 'ABC'.indexOf(grade);
          final gradeGudang = acak.nextDouble() < 0.93 ? grade : 'ABC'[urutGrade == 2 ? 1 : urutGrade + 1];
          final padaTerima = pada.add(Duration(days: 1, hours: 2 + acak.nextInt(6)));
          await tulis(Entitas.penerimaan, idBeli, {
            'pembelian_id': idBeli,
            'gudang_id': gudangId,
            'komoditas': kom.$1,
            'berat_terima_kg': terima,
            'selisih_persen': selisih,
            'grade_gudang': gradeGudang,
          }, kec, padaTerima, 'u-$gudangKode', Peran.gudang);
          r.penerimaan++;

          // Uji silang dengan pembeli pada ±1 dari 6 penerimaan.
          if (acak.nextDouble() < 0.17) {
            await tulis(Entitas.ujiSilang, id('uji'), {
              'pembelian_id': idBeli,
              'grade_petugas': gradeGudang,
              'grade_pembeli': acak.nextDouble() < 0.92 ? gradeGudang : 'ABC'['ABC'.indexOf(gradeGudang) == 2 ? 1 : 'ABC'.indexOf(gradeGudang) + 1],
              'pembeli': 'Pembeli Rempah Demo',
              'catatan': 'Sampel acak (demo)',
            }, kec, padaTerima.add(const Duration(days: 4)), 'u-$gudangKode', Peran.gudang);
            r.ujiSilang++;
          }

          // Alur bayar: disetujui → diekspor → dibayar (tanggal dari mutasi bank).
          // Waktu bayar membaik selama pilot: ±9 hari di awal, ±4 hari di akhir.
          final kemajuan = 1 - hari / 56;
          final lamaBayar = Duration(hours: ((8.5 - 4.5 * kemajuan + (acak.nextDouble() * 2 - 1)) * 24).round());
          final padaSetuju = padaTerima.add(Duration(hours: (lamaBayar.inHours * 0.45).round()));
          final padaEkspor = padaSetuju.add(const Duration(hours: 3));
          final padaBank = padaTerima.add(lamaBayar);
          final rekening = (await s.ambil(Entitas.petani, p.id))!.data['no_rekening'] != null;
          var urutan = 0;
          Future<void> status(StatusBayar st, DateTime pd, {DateTime? bank, String? ket}) async {
            urutan++;
            await tulis(Entitas.statusBayar, 'sb-$idBeli-$urutan', {
              'pembelian_id': idBeli,
              'status': st.kode,
              'urutan': urutan,
              'batch': st == StatusBayar.diekspor ? 'TRF-DEMO-${pd.toIso8601String().substring(0, 10)}' : null,
              'tanggal_bank': bank?.toIso8601String(),
              'keterangan': ket,
              'oleh_kode': keu,
            }, kec, pd, 'u-$keu', Peran.keuangan);
          }

          if (padaSetuju.isAfter(kini)) continue;
          await status(StatusBayar.disetujui, padaSetuju);
          if (!rekening || padaEkspor.isAfter(kini)) continue;
          await status(StatusBayar.diekspor, padaEkspor);
          if (padaBank.isAfter(kini)) continue;
          if (acak.nextDouble() < 0.02) {
            await status(StatusBayar.gagal, padaBank, bank: padaBank, ket: 'RETUR rekening tidak sesuai (demo)');
            continue;
          }
          await status(StatusBayar.dibayar, padaBank.add(const Duration(hours: 2)), bank: padaBank, ket: 'TRF ${LayananBayarDemo.berita(beli)}');
          jamSlip = padaBank.add(const Duration(hours: 2));
          await slip.pembayaran(s, beli, padaBank);
          r.dibayar++;
          stokMasuk[kom.$1] = (stokMasuk[kom.$1] ?? 0) + terima;
        }

        // Pengiriman ke pembeli tiap Senin (stok keluar), supaya stok realistis.
        final tglHari = DateTime.utc(kini.year, kini.month, kini.day).subtract(Duration(days: hari));
        if (tglHari.weekday == DateTime.monday && hari > 3) {
          for (final kom in stokMasuk.keys.toList()) {
            final keluar = bulat(stokMasuk[kom]! * 0.7);
            if (keluar <= 0) continue;
            stokMasuk[kom] = stokMasuk[kom]! - keluar;
            await tulis(Entitas.mutasiStok, id('mutasi'), {
              'gudang_id': gudangId,
              'komoditas': kom,
              'jenis': 'keluar',
              'berat_kg': -keluar,
              'ref_id': null,
              'catatan': 'Dikirim ke pembeli (demo)',
            }, kec, tglHari.add(const Duration(hours: 3)), 'u-$gudangKode', Peran.gudang);
          }
        }
      }

      // --- Stock opname terakhir (F4): selisih ±3–5%, lalu disesuaikan.
      final padaOpname = kini.subtract(const Duration(hours: 1));
      for (final kom in ['cengkeh', 'pala']) {
        final sistem = bulat(stokMasuk[kom] ?? 0);
        if (sistem <= 0) continue;
        final fisik = bulat(sistem * (1 - (0.03 + acak.nextDouble() * 0.02)));
        final selisihKg = bulat(fisik - sistem);
        await tulis(Entitas.opname, id('opname'), {
          'gudang_id': gudangId,
          'komoditas': kom,
          'berat_sistem_kg': sistem,
          'berat_fisik_kg': fisik,
          'selisih_kg': selisihKg,
          'selisih_persen': bulat(selisihKg.abs() / sistem * 100, 2),
          'disesuaikan': true,
          'catatan': 'Opname bulanan (demo): susut pengeringan dan karung',
        }, kec, padaOpname, 'u-$gudangKode', Peran.gudang);
        await tulis(Entitas.mutasiStok, id('mutasi'), {
          'gudang_id': gudangId,
          'komoditas': kom,
          'jenis': 'penyesuaian',
          'berat_kg': selisihKg,
          'ref_id': null,
          'catatan': 'Penyesuaian hasil opname',
        }, kec, padaOpname.add(const Duration(minutes: 1)), 'u-$gudangKode', Peran.gudang);
        r.opname++;
      }
    }
  });
  return r;
}

/// Berita transfer untuk data demo, sama dengan format berkas bank.
abstract final class LayananBayarDemo {
  static String berita(Rekaman beli) => 'NR-${beli.data['no_nota'] ?? beli.id}';
}
