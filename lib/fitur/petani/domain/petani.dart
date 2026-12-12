import '../../../core/galat.dart';

/// Petani anggota koperasi (F1).
class Petani {
  const Petani({
    required this.id,
    required this.kode,
    required this.nama,
    required this.desa,
    required this.kecamatan,
    required this.persetujuanData,
    this.nik,
    this.telepon,
    this.kelompokTani,
    this.persetujuanPada,
    this.aktif = true,
    this.seqServer,
    this.bank,
    this.noRekening,
    this.namaRekening,
  });

  final String id;
  final String kode;
  final String nama;
  final String? nik;
  final String? telepon;

  /// Rekening tujuan transfer pembayaran (F5, F6).
  final String? bank;
  final String? noRekening;
  final String? namaRekening;
  bool get punyaRekening => (noRekening ?? '').isNotEmpty && (bank ?? '').isNotEmpty;
  final String desa;
  final String kecamatan;
  final String? kelompokTani;

  /// Petani sudah dijelaskan kebijakan data dan menyetujuinya (Soal 3d, N9).
  final bool persetujuanData;
  final DateTime? persetujuanPada;
  final bool aktif;
  final int? seqServer;
}

/// Lahan milik petani (F1).
class Lahan {
  const Lahan({
    required this.id,
    required this.petaniId,
    required this.nama,
    required this.desa,
    required this.luasHa,
    required this.komoditas,
    this.jumlahPohon,
    this.aktif = true,
    this.seqServer,
  });

  final String id;
  final String petaniId;
  final String nama;
  final String desa;
  final double luasHa;
  final String komoditas;
  final int? jumlahPohon;
  final bool aktif;
  final int? seqServer;
}

/// Isian formulir registrasi atau ubah petani.
class DraftPetani {
  const DraftPetani({
    this.id,
    required this.nama,
    required this.desa,
    required this.persetujuanData,
    this.nik,
    this.telepon,
    this.kelompokTani,
    this.bank,
    this.noRekening,
    this.namaRekening,
  });

  /// Null berarti petani baru.
  final String? id;
  final String nama;
  final String desa;
  final String? nik;
  final String? telepon;
  final String? kelompokTani;
  final bool persetujuanData;
  final String? bank;
  final String? noRekening;
  final String? namaRekening;

  /// Validasi saat input (Quality plan Soal 8d: kelengkapan dan akurasi data).
  void validasi() {
    if (nama.trim().length < 2) throw const GalatValidasi('Nama petani wajib diisi.', kolom: 'nama');
    if (desa.trim().isEmpty) throw const GalatValidasi('Desa wajib diisi.', kolom: 'desa');
    final n = nik?.trim() ?? '';
    if (n.isNotEmpty && !RegExp(r'^\d{16}$').hasMatch(n)) {
      throw const GalatValidasi('NIK harus 16 angka, atau dikosongkan.', kolom: 'nik');
    }
    final t = telepon?.trim() ?? '';
    if (t.isNotEmpty && !RegExp(r'^(\+62|62|0)8\d{7,11}$').hasMatch(t.replaceAll(RegExp(r'[\s-]'), ''))) {
      throw const GalatValidasi('Nomor HP tidak valid. Contoh: 081234567890.', kolom: 'telepon');
    }
    final rek = noRekening?.replaceAll(RegExp(r'[\s-]'), '') ?? '';
    if (rek.isNotEmpty) {
      if (!RegExp(r'^\d{6,20}$').hasMatch(rek)) throw const GalatValidasi('Nomor rekening hanya angka (6–20 digit).', kolom: 'rekening');
      if ((bank?.trim() ?? '').isEmpty) throw const GalatValidasi('Pilih bank untuk nomor rekening ini.', kolom: 'bank');
    }
    if (!persetujuanData) {
      throw const GalatValidasi('Petani harus menyetujui kebijakan data sebelum didaftarkan.', kolom: 'persetujuan');
    }
  }
}

class DraftLahan {
  const DraftLahan({this.id, required this.petaniId, required this.nama, required this.desa, required this.luasHa, required this.komoditas, this.jumlahPohon});

  final String? id;
  final String petaniId;
  final String nama;
  final String desa;
  final double? luasHa;
  final String? komoditas;
  final int? jumlahPohon;

  void validasi() {
    if (nama.trim().isEmpty) throw const GalatValidasi('Nama atau letak lahan wajib diisi.', kolom: 'nama');
    if (desa.trim().isEmpty) throw const GalatValidasi('Desa wajib diisi.', kolom: 'desa');
    if (luasHa == null || luasHa! <= 0 || luasHa! > 100) {
      throw const GalatValidasi('Luas lahan harus antara 0 dan 100 ha.', kolom: 'luas');
    }
    if (komoditas == null) throw const GalatValidasi('Pilih komoditas.', kolom: 'komoditas');
    if (jumlahPohon != null && jumlahPohon! < 0) throw const GalatValidasi('Jumlah pohon tidak valid.', kolom: 'pohon');
  }
}

/// Kemungkinan petani ganda (Quality plan: duplikat < 1%).
class KemungkinanGanda {
  const KemungkinanGanda(this.petani, this.alasan);
  final Petani petani;
  final String alasan;
}

abstract interface class RepositoriPetani {
  Stream<List<Petani>> tonton({String cari = ''});
  Future<Petani?> ambil(String id);

  /// Petani yang mungkin sama dengan [draft] (NIK sama, atau nama dan desa sama).
  Future<List<KemungkinanGanda>> cariGanda(DraftPetani draft);
  Future<Petani> simpan(DraftPetani draft);
  Stream<List<Lahan>> tontonLahan(String petaniId);
  Future<Lahan> simpanLahan(DraftLahan draft);
}
