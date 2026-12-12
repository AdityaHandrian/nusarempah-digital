import 'package:nusarempah_protokol/protokol.dart';

import 'keamanan.dart';
import 'penyimpanan.dart';

/// Memuat data acuan (gudang, komoditas) dan akun awal dari berkas JSON.
///
/// Data acuan hanya dikelola server: klien tidak berhak mengirimnya (N4).
/// PIN tidak pernah disimpan di berkas: PIN diberikan terpisah lewat argumen
/// atau variabel lingkungan dan hanya hash-nya yang disimpan (N9).
Future<void> isiAcuan(Penyimpanan simpan, Map<String, Object?> isi, {String? pinAwal}) async {
  final sekarang = DateTime.now().toUtc();
  await simpan.transaksi((s) async {
    for (final e in [Entitas.gudang, Entitas.komoditas]) {
      for (final raw in (isi[e] as List? ?? const [])) {
        final m = Map<String, Object?>.from(raw as Map);
        final id = m['id']! as String;
        final ada = await s.ambil(e, id);
        if (ada != null && ada.data.toString() == m.toString()) continue;
        await s.simpan(Rekaman(
          entitas: e,
          id: id,
          data: m,
          kecamatan: (m['kecamatan'] as String?) ?? kecamatanSemua,
          diubahPada: sekarang,
          diubahOleh: 'server',
          peran: Peran.pengurus,
        ));
      }
    }
  });
  if (pinAwal == null) return;
  for (final raw in (isi['pengguna'] as List? ?? const [])) {
    final m = Map<String, Object?>.from(raw as Map);
    final kode = (m['kode']! as String).toUpperCase();
    if (await simpan.penggunaDariKode(kode) != null) continue;
    await simpan.simpanPengguna(Pengguna(
      id: (m['id'] as String?) ?? 'u-$kode',
      kode: kode,
      nama: m['nama']! as String,
      peran: Peran.dariKode(m['peran']! as String),
      kecamatan: m['kecamatan']! as String,
      hashSandi: hashSandi(pinAwal),
    ));
  }
}
