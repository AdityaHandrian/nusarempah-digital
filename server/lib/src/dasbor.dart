import 'package:nusarempah_protokol/protokol.dart';

import 'penyimpanan.dart';

/// Dasbor tujuh indikator MOV (F14, Soal 1c) dan ekspor data terbuka (N10).
///
/// Setiap angka dihitung langsung dari catatan yang menjadi bukti
/// rekonsiliasinya (berita acara opname, mutasi bank, laporan penerimaan
/// pembeli, hasil uji telusur), dan pembilang serta penyebutnya ikut
/// ditampilkan supaya bisa dicocokkan ulang (AC iterasi 3).
class Dasbor {
  Dasbor(this._simpan);
  final Penyimpanan _simpan;

  /// Bulan dihitung menurut WITA (UTC+8), zona kantor koperasi.
  static const zona = Duration(hours: 8);

  /// Perkiraan biaya cloud skala pilot paling tinggi Rp5 juta per bulan (ADR 4).
  /// Di atas angka ini dasbor memberi peringatan (N11).
  static const batasBiayaCloud = 5000000;

  /// Jumlah batch yang diuji telusur setiap bulan menurut Soal 1c.
  static const sampelTelusur = 30;

  static ({DateTime awal, DateTime akhir}) rentang(String bulan) {
    final t = int.parse(bulan.substring(0, 4)), b = int.parse(bulan.substring(5, 7));
    return (awal: DateTime.utc(t, b).subtract(zona), akhir: DateTime.utc(t, b + 1).subtract(zona));
  }

  static String bulanDari(DateTime w) {
    final l = w.toUtc().add(zona);
    return '${l.year}-${l.month.toString().padLeft(2, '0')}';
  }

  Future<Map<String, Object?>> hitung(String bulan) async {
    final rg = rentang(bulan);
    bool dalam(DateTime? w) => w != null && !w.isBefore(rg.awal) && w.isBefore(rg.akhir);

    final input = {for (final r in await _simpan.semua(Entitas.inputIndikator)) r.id: r};
    num? angka(String bln, JenisInput j) => input['$bln:${j.kode}']?.data['nilai'] as num?;

    // Pembelian sah bulan ini (tidak dibatalkan): dasar cakupan dan biaya.
    final batal = {for (final r in await _simpan.semua(Entitas.pembatalan)) r.id};
    final beliBulan = (await _simpan.semua(Entitas.pembelian)).where((r) => dalam(r.diubahPada) && !batal.contains(r.id)).length;

    final hasil = <Map<String, Object?>>[
      await _selisihStok(dalam),
      await _waktuBayar(dalam),
      await _penolakan(dalam),
      _cakupan(beliBulan, angka(bulan, JenisInput.totalTransaksiPilot)),
      await _telusur(dalam),
      _transparansi(bulan, input),
      await _biaya(bulan, beliBulan, angka, dalam),
    ];
    return {
      'bulan': bulan,
      'zona_waktu': 'WITA (UTC+8)',
      'indikator': hasil,
      'bulan_tersedia': await _bulanTersedia(),
    };
  }

  Map<String, Object?> _indikator(IndikatorMov m, num? nilai, Map<String, Object?> rincian, {String? catatan, num? target3}) {
    final t3 = target3 ?? m.target3;
    final String status;
    if (nilai == null) {
      status = 'belum_ada_data';
    } else if (m.memenuhi(nilai, m.target6)) {
      status = 'target_6_bulan';
    } else if (t3 != null && m.memenuhi(nilai, t3)) {
      status = 'target_3_bulan';
    } else {
      status = 'belum_tercapai';
    }
    return {
      'kode': m.kode,
      'nama': m.nama,
      'satuan': m.satuan,
      'nilai': nilai == null ? null : _bulat(nilai),
      'baseline': m.baseline,
      'target_3_bulan': t3,
      'target_6_bulan': m.target6,
      'arah': m.arah == ArahTarget.paling ? 'paling_banyak' : 'minimal',
      'status': status,
      'penanggung_jawab': m.penanggungJawab,
      'rincian': rincian,
      'catatan': ?catatan,
    };
  }

  /// Selisih stok = |stok sistem − stok fisik| / stok sistem, dari opname
  /// terakhir per gudang dan komoditas di bulan ini.
  Future<Map<String, Object?>> _selisihStok(bool Function(DateTime?) dalam) async {
    final akhir = <String, Rekaman>{};
    for (final r in await _simpan.semua(Entitas.opname)) {
      if (!dalam(r.diubahPada)) continue;
      final k = '${r.kecamatan}|${r.data['komoditas']}';
      if (akhir[k] == null || r.diubahPada.isAfter(akhir[k]!.diubahPada)) akhir[k] = r;
    }
    var sistem = 0.0, selisih = 0.0;
    for (final r in akhir.values) {
      sistem += (r.data['berat_sistem_kg'] as num).toDouble();
      selisih += ((r.data['berat_sistem_kg'] as num) - (r.data['berat_fisik_kg'] as num)).abs().toDouble();
    }
    return _indikator(IndikatorMov.selisihStok, sistem == 0 ? null : selisih * 100 / sistem, {
      'opname': akhir.length,
      'stok_sistem_kg': _bulat(sistem),
      'selisih_kg': _bulat(selisih),
      'per_gudang': [
        for (final r in akhir.values)
          {'kecamatan': r.kecamatan, 'komoditas': r.data['komoditas'], 'sistem_kg': r.data['berat_sistem_kg'], 'fisik_kg': r.data['berat_fisik_kg']},
      ],
    });
  }

  /// Hari sejak barang diterima gudang sampai dana masuk menurut mutasi bank.
  Future<Map<String, Object?>> _waktuBayar(bool Function(DateTime?) dalam) async {
    final terima = {for (final r in await _simpan.semua(Entitas.penerimaan)) r.id: r};
    final hari = <double>[];
    for (final ev in await _simpan.semua(Entitas.statusBayar)) {
      if (ev.data['status'] != StatusBayar.dibayar.kode) continue;
      final bank = DateTime.tryParse(ev.data['tanggal_bank'] as String? ?? '');
      final t = terima[ev.data['pembelian_id']];
      if (!dalam(bank) || t == null) continue;
      hari.add(bank!.difference(t.diubahPada).inMinutes / (60 * 24));
    }
    hari.sort();
    return _indikator(IndikatorMov.waktuBayar, hari.isEmpty ? null : hari.reduce((a, b) => a + b) / hari.length, {
      'dibayar': hari.length,
      'terlama_hari': hari.isEmpty ? null : _bulat(hari.last),
      'persen_maks_5_hari': hari.isEmpty ? null : _bulat(hari.where((h) => h <= 5).length * 100 / hari.length),
    });
  }

  /// Penolakan mutu = (volume ditolak + turun kelas) / volume dikirim, dari
  /// laporan penerimaan pembeli (F8). Alasan dirangkum untuk analisis Pareto.
  Future<Map<String, Object?>> _penolakan(bool Function(DateTime?) dalam) async {
    final batch = {for (final r in await _simpan.semua(Entitas.batch)) r.id: r};
    var dikirim = 0.0, ditolak = 0.0, turun = 0.0;
    var laporan = 0;
    final pareto = {for (final a in AlasanTolak.values) a.kode: (jumlah: 0, kg: 0.0)};
    for (final r in await _simpan.semua(Entitas.hasilPembeli)) {
      if (!dalam(DateTime.tryParse(r.data['tanggal_terima'] as String? ?? ''))) continue;
      laporan++;
      for (final i in (r.data['item'] as List).cast<Map<String, Object?>>()) {
        final b = batch[i['batch_id']];
        if (b == null) continue;
        dikirim += (b.data['berat_kg'] as num).toDouble();
        final tolak = (i['berat_ditolak_kg'] as num).toDouble(), tr = (i['berat_turun_kelas_kg'] as num).toDouble();
        ditolak += tolak;
        turun += tr;
        final alasan = (i['alasan'] as List? ?? const []).cast<String>();
        for (final a in alasan) {
          final p = pareto[a]!;
          pareto[a] = (jumlah: p.jumlah + 1, kg: p.kg + (tolak + tr) / alasan.length);
        }
      }
    }
    final urut = pareto.entries.where((e) => e.value.jumlah > 0).toList()..sort((a, b) => b.value.kg.compareTo(a.value.kg));
    final totalKg = urut.fold(0.0, (t, e) => t + e.value.kg);
    var kumulatif = 0.0;
    return _indikator(IndikatorMov.penolakanMutu, dikirim == 0 ? null : (ditolak + turun) * 100 / dikirim, {
      'laporan_pembeli': laporan,
      'dikirim_kg': _bulat(dikirim),
      'ditolak_kg': _bulat(ditolak),
      'turun_kelas_kg': _bulat(turun),
      'pareto': [
        for (final e in urut)
          {
            'alasan': e.key,
            'label': AlasanTolak.dariKode(e.key)!.label,
            'kejadian': e.value.jumlah,
            'kg': _bulat(e.value.kg),
            'persen_kumulatif': _bulat((kumulatif += e.value.kg) * 100 / totalKg),
          },
      ],
    });
  }

  Map<String, Object?> _cakupan(int tercatat, num? totalPilot) => _indikator(
        IndikatorMov.cakupanTransaksi,
        totalPilot == null || totalPilot == 0 ? null : tercatat * 100 / totalPilot,
        {'tercatat_di_sistem': tercatat, 'total_transaksi_pilot': totalPilot},
        catatan: totalPilot == null ? 'Isi jumlah transaksi pilot bulan ini dari pencocokan nota dan bukti bayar.' : null,
      );

  Future<Map<String, Object?>> _telusur(bool Function(DateTime?) dalam) async {
    final uji = (await _simpan.semua(Entitas.ujiTelusur)).where((r) => dalam(r.diubahPada)).toList();
    final ok = uji.where((r) => r.data['terlacak'] == true).length;
    return _indikator(
      IndikatorMov.ketertelusuran,
      uji.isEmpty ? null : ok * 100 / uji.length,
      {'batch_diuji': uji.length, 'terlacak': ok, 'sampel_bulanan': sampelTelusur},
      catatan: uji.isNotEmpty && uji.length < sampelTelusur ? 'Baru ${uji.length} dari $sampelTelusur batch yang diuji bulan ini.' : null,
    );
  }

  /// Survei dilakukan pihak luar. Jika bulan ini belum ada, dipakai survei
  /// terakhir sebelumnya. Target 3 bulan = survei pertama + 20 poin.
  Map<String, Object?> _transparansi(String bulan, Map<String, Rekaman> input) {
    final survei = input.values.where((r) => r.data['jenis'] == JenisInput.surveiTransparansi.kode && (r.data['bulan'] as String).compareTo(bulan) <= 0).toList()
      ..sort((a, b) => (a.data['bulan'] as String).compareTo(b.data['bulan'] as String));
    final terakhir = survei.lastOrNull;
    final awal = survei.firstOrNull?.data['nilai'] as num?;
    return _indikator(
      IndikatorMov.transparansiHarga,
      terakhir?.data['nilai'] as num?,
      {'bulan_survei': terakhir?.data['bulan'], 'survei_awal_persen': awal},
      target3: awal == null ? null : awal + 20,
      catatan: terakhir == null ? 'Belum ada hasil survei petani.' : null,
    );
  }

  /// Biaya per transaksi = (administrasi + komunikasi + perangkat + cloud) /
  /// transaksi bulan ini, dibanding biaya per transaksi awal (indeks 100).
  Future<Map<String, Object?>> _biaya(
      String bulan, int transaksi, num? Function(String, JenisInput) angka, bool Function(DateTime?) dalam) async {
    final komponen = {for (final j in JenisInput.komponenBiaya) j.kode: angka(bulan, j)};
    final lengkap = komponen.values.every((v) => v != null);
    final total = komponen.values.fold<num>(0, (t, v) => t + (v ?? 0));
    final dasar = angka(JenisInput.bulanDasar, JenisInput.biayaDasarPerTransaksi);
    final perTransaksi = lengkap && transaksi > 0 ? total / transaksi : null;
    final cloud = komponen[JenisInput.biayaCloud.kode];
    final pesan = (await _simpan.semua(Entitas.slip)).where((r) => r.data['status'] == 'terkirim' && dalam(r.diubahPada)).length;
    return _indikator(
      IndikatorMov.biayaPerTransaksi,
      perTransaksi == null || dasar == null ? null : perTransaksi * 100 / dasar,
      {
        'komponen_rp': komponen,
        'total_rp': lengkap ? total : null,
        'transaksi': transaksi,
        'biaya_per_transaksi_rp': perTransaksi?.round(),
        'biaya_dasar_per_transaksi_rp': dasar,
        'pesan_slip_terkirim': pesan,
        'batas_biaya_cloud_rp': batasBiayaCloud,
        'biaya_cloud_melebihi_batas': cloud == null ? null : cloud > batasBiayaCloud,
      },
      catatan: !lengkap
          ? 'Lengkapi komponen biaya bulan ini (keuangan).'
          : dasar == null
              ? 'Isi biaya per transaksi awal (baseline) untuk menghitung indeks.'
              : null,
    );
  }

  Future<List<String>> _bulanTersedia() async {
    final s = <String>{};
    for (final r in await _simpan.semua(Entitas.pembelian)) {
      s.add(bulanDari(r.diubahPada));
    }
    return s.toList()..sort((a, b) => b.compareTo(a));
  }

  // ------------------------------------------------------------ ekspor (N10)

  Future<String> csvDasbor(String bulan) async {
    final h = await hitung(bulan);
    final rows = <List<Object?>>[
      ['bulan', 'kode', 'indikator', 'nilai', 'satuan', 'baseline', 'target_3_bulan', 'target_6_bulan', 'status', 'catatan'],
      for (final i in (h['indikator']! as List).cast<Map<String, Object?>>())
        [bulan, i['kode'], i['nama'], i['nilai'], i['satuan'], i['baseline'], i['target_3_bulan'], i['target_6_bulan'], i['status'], i['catatan']],
    ];
    return csv(rows);
  }

  /// Data petani tanpa NIK, telepon, dan rekening (N9).
  Future<String> csvPetani({String? kecamatan}) async {
    final lahan = <String, int>{};
    for (final l in await _simpan.semua(Entitas.lahan, kecamatan: kecamatan)) {
      lahan[l.data['petani_id'] as String] = (lahan[l.data['petani_id']] ?? 0) + 1;
    }
    return csv([
      ['id', 'kode', 'nama', 'desa', 'kecamatan', 'kelompok_tani', 'aktif', 'jumlah_lahan', 'persetujuan_data'],
      for (final p in await _simpan.semua(Entitas.petani, kecamatan: kecamatan))
        [p.id, p.data['kode'], p.data['nama'], p.data['desa'], p.kecamatan, p.data['kelompok_tani'], p.data['aktif'], lahan[p.id] ?? 0, p.data['persetujuan_data']],
    ]);
  }

  /// Satu baris per transaksi di dalam batch: batch → nota → petani (F11).
  Future<String> csvBatch({String? kecamatan}) async {
    final beli = {for (final r in await _simpan.semua(Entitas.pembelian, kecamatan: kecamatan)) r.id: r};
    final terima = {for (final r in await _simpan.semua(Entitas.penerimaan, kecamatan: kecamatan)) r.id: r};
    final kirim = <String, Rekaman>{};
    for (final p in await _simpan.semua(Entitas.pengiriman, kecamatan: kecamatan)) {
      for (final b in (p.data['batch_ids'] as List).cast<String>()) {
        kirim[b] = p;
      }
    }
    return csv([
      ['kode_batch', 'dibentuk', 'kecamatan', 'komoditas', 'grade', 'berat_batch_kg', 'no_surat_jalan', 'no_nota', 'tanggal_beli', 'petani_kode', 'petani_nama', 'desa', 'berat_terima_kg'],
      for (final b in await _simpan.semua(Entitas.batch, kecamatan: kecamatan))
        for (final id in (b.data['pembelian_ids'] as List).cast<String>())
          [
            b.data['kode'], b.diubahPada.toIso8601String(), b.kecamatan, b.data['komoditas'], b.data['grade'], b.data['berat_kg'],
            kirim[b.id]?.data['no_surat_jalan'], beli[id]?.data['no_nota'], beli[id]?.diubahPada.toIso8601String(),
            beli[id]?.data['petani_kode'], beli[id]?.data['petani_nama'], beli[id]?.data['desa'], terima[id]?.data['berat_terima_kg'],
          ],
    ]);
  }

  /// Satu baris per batch di setiap pengiriman, dengan hasil pembeli (F8, F12).
  Future<String> csvPengiriman({String? kecamatan}) async {
    final batch = {for (final r in await _simpan.semua(Entitas.batch, kecamatan: kecamatan)) r.id: r};
    final hasil = {for (final r in await _simpan.semua(Entitas.hasilPembeli, kecamatan: kecamatan)) r.id: r};
    final rows = <List<Object?>>[
      ['no_surat_jalan', 'tanggal_kirim', 'kecamatan', 'pembeli', 'kode_batch', 'komoditas', 'grade', 'dikirim_kg', 'tanggal_terima_pembeli', 'diterima_kg', 'ditolak_kg', 'turun_kelas_kg', 'alasan', 'keterangan'],
    ];
    for (final p in await _simpan.semua(Entitas.pengiriman, kecamatan: kecamatan)) {
      final items = {
        for (final i in ((hasil[p.id]?.data['item'] as List?) ?? const []).cast<Map<String, Object?>>()) i['batch_id']: i,
      };
      for (final id in (p.data['batch_ids'] as List).cast<String>()) {
        final b = batch[id], i = items[id];
        rows.add([
          p.data['no_surat_jalan'], p.diubahPada.toIso8601String(), p.kecamatan, p.data['pembeli'], b?.data['kode'], b?.data['komoditas'],
          b?.data['grade'], b?.data['berat_kg'], hasil[p.id]?.data['tanggal_terima'], i?['berat_diterima_kg'], i?['berat_ditolak_kg'],
          i?['berat_turun_kelas_kg'], (i?['alasan'] as List?)?.join(' '), i?['keterangan'],
        ]);
      }
    }
    return csv(rows);
  }

  /// Laporan audit (N3): siapa mengubah apa, kapan, dari perangkat mana.
  /// Isian data pribadi disamarkan (N9).
  Future<String> csvAudit({DateTime? dari, DateTime? sampai}) async {
    final l = (await _simpan.semua(Entitas.auditLog)).where((r) {
      final w = DateTime.tryParse(r.data['pada'] as String? ?? '') ?? r.diubahPada;
      return (dari == null || !w.isBefore(dari)) && (sampai == null || w.isBefore(sampai));
    }).toList()
      ..sort((a, b) => a.diubahPada.compareTo(b.diubahPada));
    return csv([
      ['pada', 'diterima_server', 'kecamatan', 'entitas', 'entitas_id', 'aksi', 'oleh', 'peran', 'perangkat', 'sebelum', 'sesudah'],
      for (final r in l)
        [
          r.data['pada'] ?? r.diubahPada.toIso8601String(), r.diterimaServer?.toIso8601String(), r.kecamatan, r.data['entitas'],
          r.data['entitas_id'], r.data['aksi'], r.diubahOleh, r.peran.kode, r.data['perangkat_id'],
          _samarkan(r.data['sebelum']), _samarkan(r.data['sesudah']),
        ],
    ]);
  }

  static const _pribadi = {'nik', 'telepon', 'no_rekening'};

  static String? _samarkan(Object? v) {
    if (v is! Map) return v?.toString();
    final m = {for (final e in v.entries) e.key as String: _pribadi.contains(e.key) && e.value != null ? '***' : e.value};
    return m.entries.map((e) => '${e.key}=${e.value}').join('; ');
  }

  static String csv(List<List<Object?>> rows) {
    final b = StringBuffer();
    for (final r in rows) {
      b.writeln(r.map(_sel).join(','));
    }
    return b.toString();
  }

  static String _sel(Object? v) {
    final s = v?.toString() ?? '';
    if (s.contains(RegExp(r'[",\n\r]'))) return '"${s.replaceAll('"', '""')}"';
    return s;
  }

  static double _bulat(num v) => (v * 10).round() / 10;
}
