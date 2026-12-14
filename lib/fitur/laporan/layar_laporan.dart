import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/penyedia.dart';
import '../../app/widget_umum.dart';
import '../../core/format.dart';

final _totalPilotProvider = StateProvider.autoDispose<int?>((ref) => null);
final _lap1Provider = FutureProvider.autoDispose((ref) => ref.watch(layananLaporanProvider).iterasi1());
final _lap2Provider = FutureProvider.autoDispose((ref) => ref.watch(layananLaporanProvider).iterasi2(totalPilot: ref.watch(_totalPilotProvider)));

/// Indikator acceptance criteria iterasi 1 dan 2 (Soal 4c, Soal 5e),
/// dihitung server dari data semua perangkat.
///
/// Use case: UC-15 (Rancangan Sistem Bab 6).
class LayarLaporan extends ConsumerWidget {
  const LayarLaporan({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l1 = ref.watch(_lap1Provider);
    final l2 = ref.watch(_lap2Provider);
    return Scaffold(
      appBar: AppBar(title: const Text('Indikator Uji'), actions: [
        IconButton(
          tooltip: 'Muat ulang',
          onPressed: () {
            ref.invalidate(_lap1Provider);
            ref.invalidate(_lap2Provider);
          },
          icon: const Icon(Icons.refresh),
        ),
      ]),
      body: (l1.isLoading || l2.isLoading)
          ? const Center(child: CircularProgressIndicator())
          : (l1.hasError || l2.hasError)
              ? Kosong('${pesanGalat(l1.error ?? l2.error!)}\nLaporan butuh sinyal.', ikon: Icons.cloud_off)
              : ListView(padding: const EdgeInsets.all(12), children: [
                  _judul(context, 'Iterasi 2 · mutu, harga, pembayaran'),
                  ..._iterasi2(context, ref, l2.value!),
                  const SizedBox(height: 12),
                  _judul(context, 'Iterasi 1 · pencatatan'),
                  ..._iterasi1(l1.value!),
                ]),
    );
  }

  Widget _judul(BuildContext context, String t) =>
      Padding(padding: const EdgeInsets.fromLTRB(4, 8, 4, 4), child: Text(t, style: Theme.of(context).textTheme.titleMedium));

  static Map<String, Object?> _m(Object? o) => Map<String, Object?>.from((o as Map?) ?? const {});
  static String _p(Object? v) => v == null ? '-' : Format.persen(v as num);

  List<Widget> _iterasi2(BuildContext context, WidgetRef ref, Map<String, Object?> j) {
    final g = _m(j['kesesuaian_grading']), s = _m(j['slip_terkirim']), b = _m(j['waktu_bayar_hari']), t = _m(j['transaksi_tercatat']);
    final gg = _m(j['grade_agen_vs_gudang']);
    return [
      KartuIndikator(
        kunci: const Key('ind-grading'),
        judul: 'Kesesuaian grading petugas–pembeli',
        nilai: _p(g['persen']),
        target: '≥ 90%',
        terpenuhi: g['terpenuhi'] as bool?,
        rincian: '${g['sama']} dari ${g['sampel']} sampel sama',
      ),
      KartuIndikator(
        kunci: const Key('ind-slip'),
        judul: 'Slip terkirim ke petani',
        nilai: _p(s['persen']),
        target: '≥ 95%',
        terpenuhi: s['terpenuhi'] as bool?,
        rincian: '${s['terkirim']} dari ${s['pembelian']} pembelian',
      ),
      KartuIndikator(
        kunci: const Key('ind-bayar'),
        judul: 'Waktu bayar rata-rata (diterima → dana masuk)',
        nilai: b['rata_rata'] == null ? '-' : '${b['rata_rata']} hari',
        target: '≤ 8 hari (MOV ≤ 5)',
        terpenuhi: b['terpenuhi'] as bool?,
        rincian: '${b['dibayar']} dibayar · maks ${b['maks'] ?? '-'} hari · ${_p(b['persen_maks_5_hari'])} ≤ 5 hari · ${b['belum_dibayar']} belum',
      ),
      KartuIndikator(
        kunci: const Key('ind-tercatat'),
        judul: 'Transaksi pilot tercatat',
        nilai: t['persen'] == null ? '${t['tercatat']} transaksi' : _p(t['persen']),
        target: '≥ 50%',
        terpenuhi: t['terpenuhi'] as bool?,
        rincian: t['total_pilot'] == null ? 'Isi perkiraan total transaksi pilot untuk menghitung persen.' : '${t['tercatat']} dari ${t['total_pilot']}',
        aksi: TextButton(
          onPressed: () async {
            final c = TextEditingController(text: '${t['total_pilot'] ?? ''}');
            final n = await showDialog<int>(
              context: context,
              builder: (d) => AlertDialog(
                title: const Text('Perkiraan total transaksi pilot'),
                content: IsianAngka(controller: c, label: 'Jumlah transaksi (data koperasi)', desimal: false),
                actions: [FilledButton(onPressed: () => Navigator.pop(d, Format.bacaAngka(c.text)?.round()), child: const Text('Hitung'))],
              ),
            );
            if (n != null && n > 0) ref.read(_totalPilotProvider.notifier).state = n;
          },
          child: const Text('Isi total'),
        ),
      ),
      KartuIndikator(
        judul: 'Grade agen berbeda dengan cek gudang',
        nilai: _p(gg['persen_berbeda']),
        target: 'waspada > 10% (R5)',
        terpenuhi: gg['persen_berbeda'] == null ? null : (gg['persen_berbeda']! as num) <= 10,
        rincian: '${gg['berbeda']} dari ${gg['dicek']} dicek',
      ),
    ];
  }

  List<Widget> _iterasi1(Map<String, Object?> j) {
    final s = _m(j['sinkron_24_jam']), d = _m(j['durasi_catat_detik']);
    return [
      KartuIndikator(
        judul: 'Tersinkron ≤ 24 jam',
        nilai: _p(s['persen']),
        target: '≥ 95%',
        terpenuhi: s['terpenuhi'] as bool?,
        rincian: '${s['jumlah']} dari ${j['jumlah_pembelian']} pembelian',
      ),
      KartuIndikator(
        judul: 'Waktu pencatatan per transaksi',
        nilai: d['median'] == null ? '-' : '${d['median']} detik (median)',
        target: '≤ 180 detik',
        terpenuhi: d['persen_maks_3_menit'] == null ? null : (d['persen_maks_3_menit']! as num) >= 90,
        rincian: '${_p(d['persen_maks_3_menit'])} transaksi ≤ 3 menit',
      ),
    ];
  }
}

class KartuIndikator extends StatelessWidget {
  const KartuIndikator({super.key, required this.judul, required this.nilai, required this.target, this.terpenuhi, this.rincian, this.aksi, this.kunci});
  final String judul;
  final String nilai;
  final String target;
  final bool? terpenuhi;
  final String? rincian;
  final Widget? aksi;
  final Key? kunci;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Card(
      key: kunci,
      color: terpenuhi == null ? null : (terpenuhi! ? const Color(0xFFDDF2DD) : s.errorContainer),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Icon(terpenuhi == null ? Icons.help_outline : (terpenuhi! ? Icons.check_circle : Icons.warning_amber), size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(judul, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(nilai, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text('Target $target'),
              if (rincian != null) Text(rincian!, style: TextStyle(color: s.onSurfaceVariant)),
            ]),
          ),
          ?aksi,
        ]),
      ),
    );
  }
}
