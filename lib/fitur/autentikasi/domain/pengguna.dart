import 'package:nusarempah_protokol/protokol.dart';

/// Pengguna yang sedang masuk.
class Pengguna {
  const Pengguna({required this.id, required this.kode, required this.nama, required this.peran, required this.kecamatan});

  final String id;
  final String kode;
  final String nama;
  final Peran peran;
  final String kecamatan;

  Map<String, Object?> toJson() => {'id': id, 'kode': kode, 'nama': nama, 'peran': peran.kode, 'kecamatan': kecamatan};

  factory Pengguna.fromJson(Map<String, Object?> j) => Pengguna(
        id: j['id']! as String,
        kode: j['kode']! as String,
        nama: j['nama']! as String,
        peran: Peran.dariKode(j['peran']! as String),
        kecamatan: j['kecamatan']! as String,
      );
}

/// Pengguna aktif beserta identitas perangkat, dipakai untuk jejak audit (N3).
class KonteksPengguna {
  const KonteksPengguna({required this.pengguna, required this.perangkatId});
  final Pengguna pengguna;
  final String perangkatId;
}

/// Hak akses per fitur di aplikasi (N4). Server memeriksa ulang setiap
/// kiriman, jadi daftar ini mengatur tampilan, bukan satu-satunya pengaman.
abstract final class HakAkses {
  static bool catatPembelian(Peran p) => Entitas.cari(Entitas.pembelian)!.izinkan(p);
  static bool kelolaPetani(Peran p) => Entitas.cari(Entitas.petani)!.izinkan(p);
  static bool kelolaGudang(Peran p) => Entitas.cari(Entitas.penerimaan)!.izinkan(p);
  static bool lihatRiwayatPembelian(Peran p) => true;
  static bool lihatStok(Peran p) => p != Peran.agen;

  // Iterasi 2
  static bool kelolaHarga(Peran p) => Entitas.cari(Entitas.harga)!.izinkan(p);
  static bool kelolaStandarGrade(Peran p) => Entitas.cari(Entitas.standarGrade)!.izinkan(p);
  static bool catatUjiSilang(Peran p) => Entitas.cari(Entitas.ujiSilang)!.izinkan(p);
  static bool lihatUjiSilang(Peran p) => p != Peran.agen;
  static bool prosesPembayaran(Peran p) => p == Peran.keuangan;
  static bool kelolaAkun(Peran p) => p == Peran.pengurus;
  static bool lihatSlip(Peran p) => p == Peran.pengurus || p == Peran.keuangan;
  static bool lihatLaporan(Peran p) => p != Peran.agen;

  // Iterasi 3 (F8, F11, F12, F14, N4).
  static bool kelolaBatch(Peran p) => Entitas.cari(Entitas.batch)!.izinkan(p);
  static bool kirimBatch(Peran p) => Entitas.cari(Entitas.pengiriman)!.izinkan(p);
  static bool catatHasilPembeli(Peran p) => Entitas.cari(Entitas.hasilPembeli)!.izinkan(p);
  static bool catatUjiTelusur(Peran p) => Entitas.cari(Entitas.ujiTelusur)!.izinkan(p);
  static bool telusuriBatch(Peran p) => p != Peran.agen;
  static bool lihatPengiriman(Peran p) => p != Peran.agen;
  static bool lihatDasbor(Peran p) => p == Peran.pengurus || p == Peran.keuangan;
  static bool ekspor(Peran p) => p != Peran.agen;
}

abstract interface class RepositoriAutentikasi {
  /// Masuk online; jika tidak ada sinyal, masuk offline dengan PIN yang
  /// pernah terverifikasi online (N1).
  Future<Pengguna> masuk(String kode, String pin);
  Future<Pengguna?> sesiTersimpan();
  Future<void> keluar();
  Future<String> perangkatId();
}
