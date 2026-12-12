import 'dart:io' show ZLibEncoder;
import 'dart:math';

import 'package:nusarempah_protokol/protokol.dart';

import 'acuan.dart';
import 'aturan_iterasi3.dart';
import 'dasbor.dart';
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

  static const _pembeli = ['PT Rempah Nusantara Ekspor (demo)', 'CV Cengkeh Timur (demo)', 'PT Pala Banda Lestari (demo)'];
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
  int batch = 0, pengiriman = 0, hasilPembeli = 0, ujiTelusur = 0;
  @override
  String toString() => 'petani $petani, lahan $lahan, pembelian $pembelian (terlambat sinkron $terlambat), '
      'pembatalan $pembatalan, penerimaan $penerimaan (selisih > 2%: $selisihTimbangBesar), opname $opname, '
      'slip $slip, dibayar $dibayar, uji silang $ujiSilang, batch $batch, pengiriman $pengiriman, '
      'hasil pembeli $hasilPembeli, uji telusur $ujiTelusur';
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

    final semuaBatch = <({String id, String kec, DateTime pada, String gudangKode})>[];
    for (final kec in DataDemo.kecamatan) {
      final lahanPetani = <String, List<(String, String)>>{};
      final agen = [for (final a in DataDemo.akun) if (a.$4 == kec && a.$3 == Peran.agen) a.$1];
      final gudangKode = DataDemo.akun.firstWhere((a) => a.$4 == kec && a.$3 == Peran.gudang).$1;
      final gudangId = DataDemo._gudang[kec]!;
      final desa = DataDemo._desa[kec]!;

      // Opname memakai stok sistem yang sebenarnya, lalu disesuaikan ke fisik.
      Future<void> opname(Map<String, double> stok, DateTime pada, double min, double rentang) async {
        for (final kom in ['cengkeh', 'pala']) {
          final sistem = bulat(stok[kom] ?? 0, 2);
          if (sistem <= 0) continue;
          final fisik = bulat(sistem * (1 - (min + acak.nextDouble() * rentang)), 2);
          final selisihKg = bulat(fisik - sistem, 2);
          await tulis(Entitas.opname, id('opname'), {
            'gudang_id': gudangId,
            'komoditas': kom,
            'berat_sistem_kg': sistem,
            'berat_fisik_kg': fisik,
            'selisih_kg': selisihKg,
            'selisih_persen': bulat(selisihKg.abs() / sistem * 100, 2),
            'disesuaikan': true,
            'catatan': 'Opname bulanan (demo): susut pengeringan dan karung',
          }, kec, pada, 'u-$gudangKode', Peran.gudang);
          await tulis(Entitas.mutasiStok, id('mutasi'), {
            'gudang_id': gudangId,
            'komoditas': kom,
            'jenis': 'penyesuaian',
            'berat_kg': selisihKg,
            'ref_id': null,
            'catatan': 'Penyesuaian hasil opname',
          }, kec, pada.add(const Duration(minutes: 1)), 'u-$gudangKode', Peran.gudang);
          stok[kom] = fisik;
          r.opname++;
        }
      }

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
          final idLahan = id('lahan');
          lahanPetani.putIfAbsent(p.id, () => []).add((idLahan, kom));
          await tulis(Entitas.lahan, idLahan, {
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
      // Stok sistem per komoditas (penerimaan − pengiriman ± penyesuaian),
      // pembelian diterima yang belum dibatch, dan batch yang menunggu dikirim.
      final stok = <String, double>{};
      final antre = <String, List<({String id, double berat, DateTime pada})>>{};
      final siapKirim = <({String id, String kode, String kom, double berat})>[];
      var urutBatch = 0, urutKirim = 0;
      String tglKode(DateTime w) => '${(w.year % 100).toString().padLeft(2, '0')}${w.month.toString().padLeft(2, '0')}${w.day.toString().padLeft(2, '0')}';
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
            'lahan_id': (lahanPetani[p.id]!.where((l) => l.$2 == kom.$1).firstOrNull ?? lahanPetani[p.id]!.first).$1,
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
          stok[kom.$1] = (stok[kom.$1] ?? 0) + terima;
          antre.putIfAbsent('${kom.$1}|$gradeGudang', () => []).add((id: idBeli, berat: terima, pada: padaTerima));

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
        }

        // Tiap Senin (F11, F12): batch minggu lalu dikirim ke pembeli, lalu
        // pembelian yang sudah diterima dibentuk menjadi batch baru per
        // komoditas dan grade. Pembeli melapor hasilnya 4–6 hari kemudian (F8).
        final tglHari = DateTime.utc(kini.year, kini.month, kini.day).subtract(Duration(days: hari));
        if (tglHari.weekday == DateTime.monday && hari > 0) {
          final padaKirim = tglHari.add(const Duration(hours: 1));
          if (siapKirim.isNotEmpty && padaKirim.isBefore(kini)) {
            final idKirim = id('kirim');
            final total = bulat(siapKirim.fold(0.0, (t, b) => t + b.berat), 2);
            final kirim = await tulis(Entitas.pengiriman, idKirim, {
              'no_surat_jalan': 'SJ-$gudangKode-${tglKode(tglHari)}-${(++urutKirim).toString().padLeft(3, '0')}',
              'gudang_id': gudangId,
              'pembeli': DataDemo._pembeli[acak.nextInt(DataDemo._pembeli.length)],
              'tujuan': 'Pelabuhan ${kec.replaceFirst('Pilot ', '')}',
              'batch_ids': [for (final b in siapKirim) b.id],
              'berat_kg': total,
              'catatan': null,
            }, kec, padaKirim, 'u-$gudangKode', Peran.gudang);
            await pascaIterasi3[Entitas.pengiriman]!(s, kirim);
            r.pengiriman++;
            final perKom = <String, double>{};
            for (final b in siapKirim) {
              perKom[b.kom] = (perKom[b.kom] ?? 0) + b.berat;
            }
            for (final e in perKom.entries) {
              stok[e.key] = (stok[e.key] ?? 0) - e.value;
              await tulis(Entitas.mutasiStok, id('mutasi'), {
                'gudang_id': gudangId,
                'komoditas': e.key,
                'jenis': 'kirim',
                'berat_kg': -bulat(e.value, 2),
                'ref_id': idKirim,
                'catatan': 'Pengiriman ${kirim.data['no_surat_jalan']}',
              }, kec, padaKirim.add(const Duration(minutes: 1)), 'u-$gudangKode', Peran.gudang);
            }
            // Penolakan mutu membaik selama pilot: ±12% di awal, ±7% di akhir.
            final padaHasil = padaKirim.add(Duration(days: 4 + acak.nextInt(3)));
            if (padaHasil.isBefore(kini)) {
              final peluang = 0.45 - 0.2 * (1 - hari / 56);
              await tulis(Entitas.hasilPembeli, idKirim, {
                'pengiriman_id': idKirim,
                'tanggal_terima': padaHasil.toIso8601String(),
                'item': [
                  for (final b in siapKirim)
                    () {
                      final masalah = acak.nextDouble() < peluang;
                      final porsi = masalah ? 0.1 + acak.nextDouble() * 0.25 : 0.0;
                      final tolak = bulat(b.berat * porsi * 0.4, 2), turun = bulat(b.berat * porsi * 0.6, 2);
                      final susut = bulat(b.berat * acak.nextDouble() * 0.008, 2);
                      final x = acak.nextDouble();
                      final alasan = !masalah
                          ? <String>[]
                          : [x < 0.5 ? 'kadar_air' : x < 0.8 ? 'benda_asing' : x < 0.95 ? 'ukuran' : 'lainnya'];
                      return {
                        'batch_id': b.id,
                        'berat_diterima_kg': bulat(b.berat - tolak - turun - susut, 2),
                        'berat_ditolak_kg': tolak,
                        'berat_turun_kelas_kg': turun,
                        'alasan': alasan,
                        'keterangan': alasan.contains('lainnya') ? 'Sebagian biji berjamur (demo)' : null,
                      };
                    }(),
                ],
                'catatan': 'Laporan penerimaan pembeli (demo)',
              }, kec, padaHasil, 'u-$gudangKode', Peran.gudang);
              r.hasilPembeli++;
            }
            siapKirim.clear();
          }
          for (final e in antre.entries.toList()..sort((a, b) => a.key.compareTo(b.key))) {
            if (e.value.isEmpty) continue;
            final [kom, grade] = e.key.split('|');
            final padaBatch = tglHari.add(Duration(minutes: 5 + urutBatch));
            if (!padaBatch.isBefore(kini)) continue;
            final idBatch = id('batch');
            final kode = 'B-$gudangKode-${tglKode(tglHari)}-${(++urutBatch).toString().padLeft(3, '0')}';
            final berat = bulat(e.value.fold(0.0, (t, b) => t + b.berat), 2);
            final b = await tulis(Entitas.batch, idBatch, {
              'kode': kode,
              'gudang_id': gudangId,
              'komoditas': kom,
              'grade': grade,
              'pembelian_ids': [for (final x in e.value) x.id],
              'berat_kg': berat,
              'catatan': null,
            }, kec, padaBatch, 'u-$gudangKode', Peran.gudang);
            await pascaIterasi3[Entitas.batch]!(s, b);
            siapKirim.add((id: idBatch, kode: kode, kom: kom, berat: berat));
            semuaBatch.add((id: idBatch, kec: kec, pada: padaBatch, gudangKode: gudangKode));
            r.batch++;
            e.value.clear();
          }
        }

        // Stock opname akhir bulan (F4): selisih ±5–7% di bulan pertama pilot.
        if (hari > 0 && tglHari.add(const Duration(days: 1)).month != tglHari.month) {
          await opname(stok, tglHari.add(const Duration(hours: 10)), 0.05, 0.02);
        }
      }

      // --- Stock opname terakhir (F4): selisih ±3–5%, lalu disesuaikan.
      await opname(stok, kini.subtract(const Duration(hours: 1)), 0.03, 0.02);
    }

    // --- Uji telusur acak 30 batch per bulan (indikator ketertelusuran):
    // ±80% terlacak bulan lalu, ±90% bulan ini.
    final awalIni = Dasbor.rentang(Dasbor.bulanDari(kini)).awal;
    final awalLalu = Dasbor.rentang(Dasbor.bulanDari(awalIni.subtract(const Duration(days: 1)))).awal;
    const masalah = ['Label QR rusak terkena air, kode tidak terbaca', 'Isi karung tercampur dengan batch lain', 'Nota asal tidak ditemukan di gudang'];
    for (final (awal, akhir, gagal) in [(awalLalu, awalIni, 6), (awalIni, kini, 3)]) {
      final calon = semuaBatch.where((b) => b.pada.isBefore(akhir)).toList()..shuffle(acak);
      final sampel = calon.take(Dasbor.sampelTelusur).toList();
      for (final (i, b) in sampel.indexed) {
        final rentang = akhir.difference(awal).inMinutes;
        var pada = awal.add(Duration(minutes: (rentang * (i + 0.5) / sampel.length).round()));
        if (pada.isBefore(b.pada)) pada = b.pada.add(const Duration(hours: 2));
        if (!pada.isBefore(kini)) continue;
        final ok = i >= gagal;
        await tulis(Entitas.ujiTelusur, id('telusur'), {
          'batch_id': b.id,
          'terlacak': ok,
          'catatan': ok ? 'QR terbaca, semua nota dan petani asal cocok (demo)' : masalah[i % masalah.length],
        }, b.kec, pada, 'u-$pgr', Peran.pengurus);
        r.ujiTelusur++;
      }
    }
  });

  // --- Angka bulanan dasbor (F14): jumlah nota pilot, survei, dan biaya.
  final bulanIni = Dasbor.bulanDari(kini);
  final bulanLalu = Dasbor.bulanDari(Dasbor.rentang(bulanIni).awal.subtract(const Duration(days: 1)));
  final bulanAwal = Dasbor.bulanDari(Dasbor.rentang(bulanLalu).awal.subtract(const Duration(days: 1)));
  final batal = {for (final b in await simpan.semua(Entitas.pembatalan)) b.id};
  final perBulan = <String, int>{};
  for (final b in await simpan.semua(Entitas.pembelian)) {
    if (!batal.contains(b.id)) perBulan.update(Dasbor.bulanDari(b.diubahPada), (n) => n + 1, ifAbsent: () => 1);
  }
  await simpan.transaksi((s) async {
    Future<void> isi(String bulan, JenisInput j, num nilai, String oleh, Peran peran, {String? catatan}) => s.simpan(Rekaman(
          entitas: Entitas.inputIndikator,
          id: '$bulan:${j.kode}',
          data: {'bulan': bulan, 'jenis': j.kode, 'nilai': nilai, 'catatan': catatan ?? 'Data demo', 'demo': true},
          kecamatan: kecamatanSemua,
          diubahPada: kini,
          diubahOleh: 'u-${peran == Peran.pengurus ? pgr : keu}',
          peran: peran,
        ));
    // Cakupan naik dari ±72% ke ±86% (target 3 bulan 60%, 6 bulan 80%).
    for (final (bulan, porsi) in [(bulanLalu, 0.72), (bulanIni, 0.86)]) {
      final n = perBulan[bulan] ?? 0;
      if (n > 0) await isi(bulan, JenisInput.totalTransaksiPilot, (n / porsi).round(), pgr, Peran.pengurus, catatan: 'Pencocokan nota dan bukti bayar (demo)');
    }
    await isi(bulanAwal, JenisInput.surveiTransparansi, 52, pgr, Peran.pengurus, catatan: 'Survei awal oleh pendamping Pemda (demo)');
    await isi(bulanIni, JenisInput.surveiTransparansi, 78, pgr, Peran.pengurus, catatan: 'Survei lanjutan oleh pendamping Pemda (demo)');
    // Biaya: bulan lalu ±Rp76 ribu per transaksi (indeks ±106), bulan ini
    // ±Rp67 ribu (indeks ±93) karena slip dan rekap manual berkurang.
    await isi(JenisInput.bulanDasar, JenisInput.biayaDasarPerTransaksi, 72000, keu, Peran.keuangan, catatan: 'Dari laporan keuangan sebelum pilot (demo)');
    const porsiKomponen = {
      JenisInput.biayaAdministrasi: 0.44,
      JenisInput.biayaKomunikasi: 0.10,
      JenisInput.biayaPerangkat: 0.28,
      JenisInput.biayaCloud: 0.18,
    };
    for (final (bulan, perTransaksi) in [(bulanLalu, 76000), (bulanIni, 67000)]) {
      final total = (perBulan[bulan] ?? 0) * perTransaksi;
      if (total == 0) continue;
      for (final e in porsiKomponen.entries) {
        await isi(bulan, e.key, (total * e.value / 1000).round() * 1000, keu, Peran.keuangan,
            catatan: bulan == bulanIni ? 'Biaya berjalan sampai hari ini (demo)' : null);
      }
    }
  });
  return r;
}

/// Berita transfer untuk data demo, sama dengan format berkas bank.
abstract final class LayananBayarDemo {
  static String berita(Rekaman beli) => 'NR-${beli.data['no_nota'] ?? beli.id}';
}
