import 'package:nusarempah_protokol/protokol.dart';

import '../../../core/galat.dart';

/// Komoditas rempah beserta batas validasi isian (data acuan server).
class Komoditas {
  const Komoditas({required this.id, required this.nama, this.beratMinKg = 0.1, this.beratMaksKg = 5000, this.hargaMin = 0, this.hargaMaks = 10000000});
  final String id;
  final String nama;
  final double beratMinKg;
  final double beratMaksKg;
  final int hargaMin;
  final int hargaMaks;
}

class Gudang {
  const Gudang({required this.id, required this.nama, required this.kecamatan});
  final String id;
  final String nama;
  final String kecamatan;
}

enum StatusPembelian {
  /// Sudah dibeli, belum diterima gudang (stok dalam perjalanan).
  menungguGudang('Menunggu gudang'),
  diterimaGudang('Diterima gudang'),
  dibatalkan('Dibatalkan');

  const StatusPembelian(this.label);
  final String label;
}

/// Transaksi pembelian dari petani (F2). Tidak bisa diubah setelah dicatat;
/// koreksi lewat pembatalan beralasan lalu pencatatan baru (N3).
class Pembelian {
  const Pembelian({
    required this.id,
    required this.noNota,
    required this.petaniId,
    required this.petaniKode,
    required this.petaniNama,
    required this.desa,
    required this.kecamatan,
    required this.komoditas,
    required this.gudangId,
    required this.beratKotorKg,
    required this.potonganKg,
    required this.beratBersihKg,
    required this.hargaPerKg,
    required this.totalRp,
    required this.durasiCatatDetik,
    required this.dicatatPada,
    required this.dicatatOleh,
    required this.dicatatOlehKode,
    required this.status,
    this.noNotaKertas,
    this.lahanId,
    this.alasanBatal,
    this.beratTerimaKg,
    this.tersinkron = false,
    this.grade,
    this.hargaId,
    this.fotoSampelId,
    this.gradeGudang,
    this.statusBayar = StatusBayar.belumDiterima,
    this.statusSlip,
    this.tanggalDibayar,
  });

  final String id;
  final String noNota;
  final String? noNotaKertas;
  final String petaniId;
  final String petaniKode;
  final String petaniNama;
  final String? lahanId;
  final String desa;
  final String kecamatan;
  final String komoditas;
  final String gudangId;
  final double beratKotorKg;
  final double potonganKg;
  final double beratBersihKg;
  final int hargaPerKg;
  final int totalRp;
  final int durasiCatatDetik;
  final DateTime dicatatPada;
  final String dicatatOleh;
  final String dicatatOlehKode;
  final StatusPembelian status;
  final String? alasanBatal;
  final double? beratTerimaKg;

  /// Sudah sampai di server.
  final bool tersinkron;

  /// Grade agen dan grade cek ulang gudang (F7).
  final String? grade;
  final String? gradeGudang;

  /// Baris tabel harga yang dirujuk (F13).
  final String? hargaId;
  final String? fotoSampelId;

  /// Status pembayaran (F5) dan slip ke petani (F10), dari server.
  final StatusBayar statusBayar;
  final String? statusSlip;
  final DateTime? tanggalDibayar;

  /// Grade gudang berbeda dari grade agen (sinyal R5).
  bool get gradeBerbeda => grade != null && gradeGudang != null && grade != gradeGudang;
}

/// Isian formulir pencatatan pembelian.
class DraftPembelian {
  const DraftPembelian({
    required this.petaniId,
    required this.komoditasId,
    required this.beratKotorKg,
    required this.potonganKg,
    required this.hargaPerKg,
    required this.durasiCatat,
    this.lahanId,
    this.noNotaKertas,
    this.grade,
    this.hargaId,
    this.fotoSampel,
  });

  final String? petaniId;
  final String? komoditasId;
  final String? lahanId;
  final double? beratKotorKg;
  final double potonganKg;
  final int? hargaPerKg;
  final String? noNotaKertas;

  /// Grade yang dipilih agen sesuai standar grading (F7).
  final String? grade;

  /// Baris tabel harga yang berlaku untuk grade itu (F13). Harga tidak
  /// diketik agen, melainkan terisi dari tabel harga.
  final String? hargaId;

  /// Foto sampel (wajib, mitigasi R5).
  final List<int>? fotoSampel;

  /// Lama pengisian formulir (N5).
  final Duration durasiCatat;

  double get beratBersihKg => _bulat((beratKotorKg ?? 0) - potonganKg);
  int get totalRp => (beratBersihKg * (hargaPerKg ?? 0)).round();

  static double _bulat(double v) => (v * 1000).round() / 1000;

  /// Validasi saat input: rentang berat dan harga per komoditas (Quality plan
  /// Soal 8d). Rentang diambil dari data acuan server.
  void validasi(Komoditas? k) {
    if (petaniId == null) throw const GalatValidasi('Pilih petani.', kolom: 'petani');
    if (k == null) throw const GalatValidasi('Pilih komoditas.', kolom: 'komoditas');
    if (grade == null) throw const GalatValidasi('Pilih grade sesuai panduan.', kolom: 'grade');
    final kotor = beratKotorKg;
    if (kotor == null || kotor <= 0) throw const GalatValidasi('Isi berat timbangan.', kolom: 'berat');
    if (potonganKg < 0) throw const GalatValidasi('Potongan tidak boleh negatif.', kolom: 'potongan');
    if (potonganKg >= kotor) throw const GalatValidasi('Potongan harus lebih kecil dari berat timbangan.', kolom: 'potongan');
    final bersih = beratBersihKg;
    if (bersih < k.beratMinKg || bersih > k.beratMaksKg) {
      throw GalatValidasi('Berat bersih ${k.nama} harus antara ${k.beratMinKg} dan ${k.beratMaksKg} kg. Periksa timbangan.',
          kolom: 'berat');
    }
    final h = hargaPerKg;
    if (h == null || hargaId == null) {
      throw const GalatValidasi('Harga grade ini belum ada di tabel harga. Sinkronkan dulu atau hubungi pengurus.', kolom: 'harga');
    }
    if (h < k.hargaMin || h > k.hargaMaks) {
      throw GalatValidasi('Harga ${k.nama} di luar batas wajar (${k.hargaMin}–${k.hargaMaks} per kg).', kolom: 'harga');
    }
    if (fotoSampel == null || fotoSampel!.isEmpty) throw const GalatValidasi('Ambil foto sampel rempah.', kolom: 'foto');
  }
}

/// Pembelian yang mirip dan baru saja dicatat (cegah pencatatan ganda).
class PeringatanGanda {
  const PeringatanGanda(this.pembelian);
  final Pembelian pembelian;
}

abstract interface class RepositoriPembelian {
  Future<List<Komoditas>> daftarKomoditas();
  Future<Gudang?> gudangKecamatan();


  /// Pembelian serupa (petani, komoditas, dan berat sama) dalam 15 menit terakhir.
  Future<PeringatanGanda?> cekGanda(DraftPembelian draft);
  Future<Pembelian> catat(DraftPembelian draft);
  Future<void> batalkan(String pembelianId, String alasan);
  Future<Pembelian?> ambil(String id);
  Stream<List<Pembelian>> tonton({String? petaniId, StatusPembelian? status, StatusBayar? statusBayar, int batas = 200});
}
