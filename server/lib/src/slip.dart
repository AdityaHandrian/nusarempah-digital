import 'package:nusarempah_protokol/protokol.dart';

import 'penyimpanan.dart';

/// Hasil mengirim satu slip.
class HasilKirimSlip {
  const HasilKirimSlip(this.status, {this.keterangan});

  /// `terkirim`, `gagal`, atau `tanpa_nomor`.
  final String status;
  final String? keterangan;
}

/// Saluran pengiriman slip SMS/WhatsApp (F10). Diganti dengan adaptor
/// penyedia sungguhan lewat konfigurasi, tanpa mengubah logika lain.
abstract interface class PengirimSlip {
  String get kanal;
  Future<HasilKirimSlip> kirim(String nomor, String isi);
}

/// Pengirim untuk demo dan pengujian: tidak mengirim pesan sungguhan,
/// hanya mencatat bahwa slip "terkirim". Isi slip tetap tersimpan sehingga
/// bisa diperlihatkan di aplikasi.
class PengirimSlipSimulasi implements PengirimSlip {
  final terkirim = <({String nomor, String isi})>[];

  @override
  String get kanal => 'simulasi';

  @override
  Future<HasilKirimSlip> kirim(String nomor, String isi) async {
    terkirim.add((nomor: nomor, isi: isi));
    return const HasilKirimSlip('terkirim');
  }
}

/// Membuat, mengirim, dan mencatat slip sebagai rekaman `slip` yang ikut
/// tersinkron ke perangkat di kecamatan yang sama.
class PembuatSlip {
  PembuatSlip(this.pengirim, {DateTime Function()? jam}) : _jam = jam ?? (() => DateTime.now().toUtc());
  final PengirimSlip pengirim;
  final DateTime Function() _jam;

  static String idSlip(String jenis, String refId) => 'slip-$jenis-$refId';

  Future<void> _catat(SesiPenyimpanan s, Rekaman acuan, String jenis, String? nomor, String isi, {String? namaPetani}) async {
    final id = idSlip(jenis, acuan.id);
    if (await s.ambil(Entitas.slip, id) != null) return; // sudah pernah dikirim
    final hasil = IsiSlip.nomorValid(nomor)
        ? await pengirim.kirim(nomor!, isi)
        : const HasilKirimSlip('tanpa_nomor', keterangan: 'Nomor HP petani belum ada atau tidak valid');
    await s.simpan(Rekaman(
      entitas: Entitas.slip,
      id: id,
      data: {
        'jenis': jenis,
        'ref_id': acuan.id,
        'no_nota': acuan.data['no_nota'],
        'petani_nama': namaPetani,
        'tujuan': nomor == null ? null : IsiSlip.samarkanNomor(nomor),
        'kanal': pengirim.kanal,
        'status': hasil.status,
        'keterangan': hasil.keterangan,
        'isi': isi,
      },
      kecamatan: acuan.kecamatan,
      diubahPada: _jam(),
      diubahOleh: 'server',
      peran: Peran.pengurus,
    ));
  }

  Future<({String? nomor, String nama})> _petani(SesiPenyimpanan s, String? petaniId, String cadangan) async {
    final p = petaniId == null ? null : await s.ambil(Entitas.petani, petaniId);
    return (nomor: p?.data['telepon'] as String?, nama: (p?.data['nama'] as String?) ?? cadangan);
  }

  Future<String> _namaKomoditas(SesiPenyimpanan s, String id) async =>
      ((await s.ambil(Entitas.komoditas, id))?.data['nama'] as String?) ?? id;

  Future<void> pembelian(SesiPenyimpanan s, Rekaman beli) async {
    final d = beli.data;
    final p = await _petani(s, d['petani_id'] as String?, (d['petani_nama'] as String?) ?? 'Bapak/Ibu');
    final isi = IsiSlip.pembelian(
      noNota: d['no_nota'] as String? ?? beli.id,
      namaPetani: p.nama,
      pada: beli.diubahPada,
      komoditas: await _namaKomoditas(s, d['komoditas'] as String? ?? ''),
      grade: d['grade'] as String?,
      beratKg: d['berat_bersih_kg'] as num? ?? 0,
      hargaPerKg: d['harga_per_kg'] as num? ?? 0,
      totalRp: d['total_rp'] as num? ?? 0,
      agen: d['dicatat_oleh_kode'] as String? ?? '-',
    );
    await _catat(s, beli, 'pembelian', p.nomor, isi, namaPetani: p.nama);
  }

  Future<void> pembatalan(SesiPenyimpanan s, Rekaman batal) async {
    final beli = await s.ambil(Entitas.pembelian, batal.id);
    if (beli == null) return;
    final p = await _petani(s, beli.data['petani_id'] as String?, (beli.data['petani_nama'] as String?) ?? 'Bapak/Ibu');
    final isi = IsiSlip.pembatalan(
        noNota: beli.data['no_nota'] as String? ?? beli.id, namaPetani: p.nama, alasan: batal.data['alasan'] as String? ?? '-');
    await _catat(s, beli, 'pembatalan', p.nomor, isi, namaPetani: p.nama);
  }

  Future<void> pembayaran(SesiPenyimpanan s, Rekaman beli, DateTime tanggalBank) async {
    final p = await _petani(s, beli.data['petani_id'] as String?, (beli.data['petani_nama'] as String?) ?? 'Bapak/Ibu');
    final isi = IsiSlip.pembayaran(
        noNota: beli.data['no_nota'] as String? ?? beli.id, namaPetani: p.nama, totalRp: beli.data['total_rp'] as num? ?? 0, tanggalBank: tanggalBank);
    await _catat(s, beli, 'pembayaran', p.nomor, isi, namaPetani: p.nama);
  }
}
