import 'package:nusarempah_protokol/protokol.dart';

import 'penyimpanan.dart';

/// Laporan pengukuran acceptance criteria. Angka ini dihitung dari data yang
/// sudah sampai di server, sehingga dapat diperiksa pihak di luar tim.
class Laporan {
  Laporan(this._simpan);
  final Penyimpanan _simpan;

  /// AC iterasi 1:
  /// - ≥ 95% transaksi uji tersinkron dalam 24 jam (N2),
  /// - waktu pencatatan ≤ 3 menit per transaksi (N5).
  ///
  /// "Tersinkron dalam 24 jam" = waktu terima server dikurangi waktu
  /// pencatatan di perangkat ≤ 24 jam. Transaksi yang belum sampai ke server
  /// belum terhitung; transaksi itu akan tercatat terlambat saat tiba.
  Future<Map<String, Object?>> iterasi1({String? kecamatan, DateTime? dari, DateTime? sampai}) async {
    final semua = (await _simpan.semua(Entitas.pembelian, kecamatan: kecamatan)).where((r) {
      if (dari != null && r.diubahPada.isBefore(dari)) return false;
      if (sampai != null && !r.diubahPada.isBefore(sampai)) return false;
      return true;
    }).toList();

    var dalam24 = 0;
    final durasi = <num>[];
    for (final r in semua) {
      if (r.diterimaServer!.difference(r.diubahPada) <= const Duration(hours: 24)) dalam24++;
      final d = r.data['durasi_catat_detik'] as num?;
      if (d != null) durasi.add(d);
    }
    durasi.sort();
    final n = semua.length;
    final maks3 = durasi.where((d) => d <= 180).length;
    return {
      'jumlah_pembelian': n,
      'sinkron_24_jam': {
        'jumlah': dalam24,
        'persen': n == 0 ? null : _bulat(dalam24 * 100 / n),
        'target_persen': 95,
        'terpenuhi': n == 0 ? null : dalam24 * 100 / n >= 95,
      },
      'durasi_catat_detik': {
        'jumlah_terukur': durasi.length,
        'rata_rata': durasi.isEmpty ? null : _bulat(durasi.reduce((a, b) => a + b) / durasi.length),
        'median': durasi.isEmpty ? null : durasi[durasi.length ~/ 2],
        'persen_maks_3_menit': durasi.isEmpty ? null : _bulat(maks3 * 100 / durasi.length),
        'target_detik': 180,
      },
    };
  }

  /// Indikator acceptance criteria iterasi 2 (Soal 4c, Soal 5e).
  /// [totalPilot] adalah perkiraan jumlah transaksi pembelian di wilayah pilot
  /// pada periode yang sama (dari koperasi), untuk AC ≥ 50% tercatat.
  Future<Map<String, Object?>> iterasi2({String? kecamatan, int? totalPilot}) async {
    final beli = await _simpan.semua(Entitas.pembelian, kecamatan: kecamatan);
    final perId = {for (final r in beli) r.id: r};
    final batal = {for (final r in await _simpan.semua(Entitas.pembatalan, kecamatan: kecamatan)) r.id};
    final terima = {for (final r in await _simpan.semua(Entitas.penerimaan, kecamatan: kecamatan)) r.id: r};

    // Kesesuaian grading petugas vs pembeli pada sampel uji silang.
    final uji = await _simpan.semua(Entitas.ujiSilang, kecamatan: kecamatan);
    final ujiSama = uji.where((u) => u.data['grade_petugas'] == u.data['grade_pembeli']).length;

    // Grade agen vs cek ulang gudang (sinyal risiko R5 jika selisih > 10%).
    var dicekGudang = 0, bedaGudang = 0;
    for (final t in terima.values) {
      final g = t.data['grade_gudang'] as String?;
      final b = perId[t.id];
      if (g == null || b == null || b.data['grade'] == null) continue;
      dicekGudang++;
      if (g != b.data['grade']) bedaGudang++;
    }

    // Slip pembelian terkirim dibanding pembelian yang memerlukan slip.
    final slip = {
      for (final r in await _simpan.semua(Entitas.slip, kecamatan: kecamatan))
        if (r.data['jenis'] == 'pembelian') r.data['ref_id']: r,
    };
    final perluSlip = beli.length;
    final slipTerkirim = beli.where((b) => slip[b.id]?.data['status'] == 'terkirim').length;

    // Waktu bayar: dari barang diterima gudang sampai tanggal dana masuk
    // menurut mutasi bank (bukan tanggal klik di aplikasi).
    final hari = <double>[];
    for (final ev in await _simpan.semua(Entitas.statusBayar, kecamatan: kecamatan)) {
      if (ev.data['status'] != StatusBayar.dibayar.kode) continue;
      final t = terima[ev.data['pembelian_id']];
      final bank = DateTime.tryParse(ev.data['tanggal_bank'] as String? ?? '');
      if (t == null || bank == null) continue;
      hari.add(bank.difference(t.diubahPada).inMinutes / (60 * 24));
    }
    hari.sort();
    final rata = hari.isEmpty ? null : hari.reduce((a, b) => a + b) / hari.length;
    final menungguBayar = terima.keys.where((id) => !batal.contains(id)).length - hari.length;

    final tercatat = beli.where((b) => !batal.contains(b.id)).length;
    double? persen(int a, int b) => b == 0 ? null : _bulat(a * 100 / b);
    return {
      'kesesuaian_grading': {
        'sampel': uji.length,
        'sama': ujiSama,
        'persen': persen(ujiSama, uji.length),
        'target_persen': 90,
        'terpenuhi': uji.isEmpty ? null : ujiSama * 100 / uji.length >= 90,
      },
      'grade_agen_vs_gudang': {
        'dicek': dicekGudang,
        'berbeda': bedaGudang,
        'persen_berbeda': persen(bedaGudang, dicekGudang),
        'batas_risiko_persen': 10,
      },
      'slip_terkirim': {
        'pembelian': perluSlip,
        'terkirim': slipTerkirim,
        'persen': persen(slipTerkirim, perluSlip),
        'target_persen': 95,
        'terpenuhi': perluSlip == 0 ? null : slipTerkirim * 100 / perluSlip >= 95,
      },
      'waktu_bayar_hari': {
        'dibayar': hari.length,
        'belum_dibayar': menungguBayar,
        'rata_rata': rata == null ? null : _bulat(rata),
        'median': hari.isEmpty ? null : _bulat(hari[hari.length ~/ 2]),
        'maks': hari.isEmpty ? null : _bulat(hari.last),
        'persen_maks_5_hari': persen(hari.where((h) => h <= 5).length, hari.length),
        'target_rata_rata': 8,
        'target_mov': 5,
        'terpenuhi': rata == null ? null : rata <= 8,
      },
      'transaksi_tercatat': {
        'tercatat': tercatat,
        'total_pilot': totalPilot,
        'persen': totalPilot == null ? null : persen(tercatat, totalPilot),
        'target_persen': 50,
        'terpenuhi': totalPilot == null || totalPilot == 0 ? null : tercatat * 100 / totalPilot >= 50,
      },
    };
  }

  /// CSV pembelian untuk dicocokkan dengan nota kertas selama uji paralel
  /// (AC iterasi 1: ≥ 98% data cocok dengan nota kertas). Format terbuka (N10).
  Future<String> csvPembelian({String? kecamatan}) async {
    final beli = await _simpan.semua(Entitas.pembelian, kecamatan: kecamatan);
    final batal = {for (final r in await _simpan.semua(Entitas.pembatalan, kecamatan: kecamatan)) r.id: r};
    final terima = {for (final r in await _simpan.semua(Entitas.penerimaan, kecamatan: kecamatan)) r.id: r};
    final b = StringBuffer()
      ..writeln([
        'id', 'no_nota', 'no_nota_kertas', 'dicatat_pada', 'diterima_server', 'kecamatan', 'desa', 'petani_kode',
        'petani_nama', 'komoditas', 'berat_kotor_kg', 'potongan_kg', 'berat_bersih_kg', 'harga_per_kg', 'total_rp',
        'durasi_catat_detik', 'dibatalkan', 'alasan_batal', 'berat_terima_gudang_kg',
      ].join(','));
    for (final r in beli) {
      final d = r.data;
      b.writeln([
        r.id, d['no_nota'], d['no_nota_kertas'], r.diubahPada.toIso8601String(), r.diterimaServer?.toIso8601String(),
        r.kecamatan, d['desa'], d['petani_kode'], d['petani_nama'], d['komoditas'], d['berat_kotor_kg'], d['potongan_kg'],
        d['berat_bersih_kg'], d['harga_per_kg'], d['total_rp'], d['durasi_catat_detik'], batal.containsKey(r.id),
        batal[r.id]?.data['alasan'], terima[r.id]?.data['berat_terima_kg'],
      ].map(_selCsv).join(','));
    }
    return b.toString();
  }

  static String _selCsv(Object? v) {
    final s = v?.toString() ?? '';
    if (s.contains(RegExp(r'[",\n\r]'))) return '"${s.replaceAll('"', '""')}"';
    return s;
  }

  static double _bulat(num v) => (v * 10).round() / 10;
}
