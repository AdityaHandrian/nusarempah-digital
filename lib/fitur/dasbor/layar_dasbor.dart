import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../../app/penyedia.dart';
import '../../app/token.dart';
import '../../app/widget_umum.dart';
import '../../core/format.dart';
import 'layanan_dasbor.dart';
import 'layar_ekspor.dart';

final _bulanProvider = StateProvider.autoDispose<String?>((ref) => null);
final _dasborProvider = FutureProvider.autoDispose<DataDasbor>((ref) => ref.watch(layananDasborProvider).ambil(ref.watch(_bulanProvider)));

/// Dasbor MOV (F14): tujuh indikator dari Soal 1, dihitung server dari data
/// transaksi, dengan target 3 dan 6 bulan. Butuh sinyal.
///
/// Use case: UC-21 (Rancangan Sistem Bab 6).
class LayarDasbor extends ConsumerWidget {
  const LayarDasbor({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(_dasborProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Dasbor MOV'), actions: [
        IconButton(
          key: const Key('dasbor-ekspor'),
          tooltip: 'Ekspor CSV',
          icon: const Icon(Icons.download_outlined),
          onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarEkspor(bulan: d.value?.bulan))),
        ),
      ]),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(_dasborProvider.future),
        child: d.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ListView(children: [Kosong('${pesanGalat(e)}\nDasbor butuh sinyal. Tarik ke bawah untuk mencoba lagi.')]),
          data: (d) => ListView(padding: const EdgeInsets.all(16), children: [
            _Ringkas(d),
            Row(children: [
              const Text('Bulan'),
              const SizedBox(width: 12),
              DropdownButton<String>(
                key: const Key('pilih-bulan'),
                value: d.bulan,
                style: Theme.of(context).textTheme.titleMedium,
                items: [
                  for (final b in {...d.bulanTersedia, d.bulan}.toList()..sort((a, b) => b.compareTo(a)))
                    DropdownMenuItem(value: b, child: Text(_namaBulan(b))),
                ],
                onChanged: (b) => ref.read(_bulanProvider.notifier).state = b,
              ),
            ]),
            const SizedBox(height: 8),
            const Divider(height: 1),
            for (final n in d.indikator) _KartuIndikator(n),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              key: const Key('isi-angka'),
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              onPressed: () async {
                final ubah = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => LayarIsiAngka(data: d)));
                if (ubah ?? false) ref.invalidate(_dasborProvider);
              },
              icon: const Icon(Icons.edit_note),
              label: const Text('Isi angka bulanan'),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Ringkas extends StatelessWidget {
  const _Ringkas(this.d);
  final DataDasbor d;
  @override
  Widget build(BuildContext context) {
    final capai = d.indikator.where((i) => i.status == 'target_6_bulan').length;
    final t = Theme.of(context).textTheme;
    return Column(key: const Key('ringkas-target'), crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('$capai dari ${d.indikator.length}', style: t.displaySmall!.copyWith(fontWeight: FontWeight.w700, color: Warna.cokelat, height: 1.1)),
      Text('indikator capai target 6 bulan', style: t.bodyLarge),
    ]);
  }
}

/// "2027-03" menjadi "Maret 2027".
String _namaBulan(String b) {
  final t = DateTime.tryParse('$b-01');
  return t == null ? b : DateFormat('MMMM yyyy', 'id_ID').format(t);
}

String _nilai(IndikatorMov m, num? v) {
  if (v == null) return '–';
  final s = v is int || v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1).replaceAll('.', ',');
  return m.satuan == '%' ? '$s%' : (m.satuan.isEmpty ? s : '$s ${m.satuan}');
}

class _KartuIndikator extends StatelessWidget {
  const _KartuIndikator(this.n);
  final NilaiIndikator n;

  @override
  Widget build(BuildContext context) {
    final m = n.indikator;
    final w = Theme.of(context).colorScheme;
    final (nada, label) = switch (n.status) {
      'target_6_bulan' => (NadaStatus.baik, 'Capai target 6 bulan'),
      'target_3_bulan' => (NadaStatus.waspada, 'Capai target 3 bulan'),
      'belum_tercapai' => (NadaStatus.buruk, 'Belum capai target'),
      _ => (NadaStatus.netral, 'Belum ada data'),
    };
    final arah = m.arah == ArahTarget.paling ? '≤' : '≥';
    final r = n.rincian;
    return DecoratedBox(
      key: Key('indikator-${m.kode}'),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Warna.garis))),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(vertical: 2),
        title: Row(children: [
          Icon(nada.ikon, color: nada.warna, size: 24, semanticLabel: label),
          const SizedBox(width: 12),
          Expanded(child: Text(m.nama, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
          const SizedBox(width: 12),
          Text(_nilai(m, n.nilai),
              key: Key('nilai-${m.kode}'),
              style: const TextStyle(fontSize: 22, height: 1.2, fontWeight: FontWeight.w700, fontFeatures: angkaTabel)),
        ]),
        subtitle: nada == NadaStatus.baik
            ? null
            : Padding(padding: const EdgeInsets.only(left: 36), child: Text(label, style: TextStyle(color: nada.warna))),
        childrenPadding: const EdgeInsets.only(bottom: 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BarisInfo('Target 6 bulan', '$arah ${_nilai(m, n.target6)}'),
          if (n.target3 != null) BarisInfo('Target 3 bulan', '$arah ${_nilai(m, n.target3)}'),
          if (m.baseline != null) BarisInfo('Kondisi awal', _nilai(m, m.baseline)),
          BarisInfo('Penanggung jawab', m.penanggungJawab),
          if (n.catatan != null) Padding(padding: const EdgeInsets.only(top: 4), child: Text(n.catatan!)),
          for (final e in r.entries)
            if (e.value is! List && e.value is! Map && e.value != null) BarisInfo(_label(e.key), _teks(e.key, e.value)),
          if (r['pareto'] case final List<Object?> p when p.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Text('Penyebab penolakan (Pareto):', style: TextStyle(fontWeight: FontWeight.bold)),
            for (final a in p.cast<Map<String, Object?>>())
              BarisInfo('${a['label']} (${a['kejadian']}×)', '${Format.kg(a['kg']! as num)}, kumulatif ${Format.persen(a['persen_kumulatif']! as num)}'),
          ],
          if (r['biaya_cloud_melebihi_batas'] == true)
            Card(
              key: const Key('peringatan-cloud'),
              color: w.errorContainer,
              child: const ListTile(leading: Icon(Icons.cloud_off), title: Text('Biaya cloud melewati batas anggaran operasional (N11).')),
            ),
        ],
      ),
    );
  }

  static const _labelRincian = {
    'opname': 'Opname dihitung',
    'stok_sistem_kg': 'Stok sistem',
    'selisih_kg': 'Selisih',
    'dibayar': 'Transaksi dibayar',
    'terlama_hari': 'Terlama (hari)',
    'laporan_pembeli': 'Laporan pembeli',
    'dikirim_kg': 'Dikirim',
    'ditolak_kg': 'Ditolak',
    'turun_kelas_kg': 'Turun kelas',
    'tercatat_di_sistem': 'Tercatat di sistem',
    'total_transaksi_pilot': 'Total transaksi pilot',
    'batch_diuji': 'Batch diuji',
    'terlacak': 'Terlacak',
    'sampel_bulanan': 'Sampel per bulan',
    'bulan_survei': 'Bulan survei',
    'survei_awal_persen': 'Survei awal',
    'total_rp': 'Total biaya',
    'transaksi': 'Transaksi',
    'biaya_per_transaksi_rp': 'Biaya per transaksi',
    'biaya_dasar_per_transaksi_rp': 'Biaya awal per transaksi',
    'pesan_slip_terkirim': 'Slip terkirim',
    'batas_biaya_cloud_rp': 'Batas biaya cloud',
  };

  static String _label(String k) => _labelRincian[k] ?? k.replaceAll('_', ' ');

  static String _teks(String k, Object? v) {
    if (v is bool) return v ? 'ya' : 'tidak';
    if (v is num && k.endsWith('_rp')) return Format.rupiah(v);
    if (v is num && k.endsWith('_kg')) return Format.kg(v);
    if (v is num && k.endsWith('_persen')) return Format.persen(v);
    return '$v';
  }
}

/// Angka bulanan yang tidak berasal dari transaksi: jumlah transaksi pilot
/// dan survei (pengurus), komponen biaya (keuangan). Hak isi per peran (N4).
class LayarIsiAngka extends ConsumerStatefulWidget {
  const LayarIsiAngka({super.key, required this.data});
  final DataDasbor data;
  @override
  ConsumerState<LayarIsiAngka> createState() => _LayarIsiAngkaState();
}

class _LayarIsiAngkaState extends ConsumerState<LayarIsiAngka> {
  late final List<JenisInput> _jenis;
  late final Map<JenisInput, TextEditingController> _isian;
  bool _sibuk = false;
  bool _ubah = false;

  @override
  void initState() {
    super.initState();
    final peran = ref.read(sesiProvider)!.pengguna.peran;
    _jenis = JenisInput.values.where((j) => j.pengisi == peran).toList();
    _isian = {
      for (final j in _jenis)
        j: TextEditingController(text: switch (widget.data.isian[j.kode]) { final num v => Format.angkaIsian(v), null => '' }),
    };
  }

  @override
  void dispose() {
    for (final c in _isian.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
    setState(() => _sibuk = true);
    final layanan = ref.read(layananDasborProvider);
    var jumlah = 0;
    try {
      for (final j in _jenis) {
        final v = Format.bacaAngka(_isian[j]!.text);
        final lama = widget.data.isian[j.kode];
        if (v == null || v == lama) continue;
        final bulan = j == JenisInput.biayaDasarPerTransaksi ? JenisInput.bulanDasar : widget.data.bulan;
        await layanan.isi(bulan, j, v);
        jumlah++;
      }
      _ubah = _ubah || jumlah > 0;
      if (!mounted) return;
      tampilkanPesan(context, jumlah == 0 ? 'Tidak ada angka yang berubah.' : '$jumlah angka disimpan.');
      Navigator.pop(context, _ubah);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text('Angka bulan ${widget.data.bulan}')),
        body: _jenis.isEmpty
            ? const Kosong('Peran Anda tidak mengisi angka bulanan.')
            : ListView(padding: const EdgeInsets.all(16), children: [
                for (final j in _jenis) ...[
                  IsianAngka(
                    kunci: Key('isian-${j.kode}'),
                    controller: _isian[j]!,
                    label: j == JenisInput.biayaDasarPerTransaksi ? '${j.label} (berlaku semua bulan)' : j.label,
                    akhiran: j.satuan,
                    desimal: j.satuan == '%',
                  ),
                  const SizedBox(height: 12),
                ],
              ]),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: FilledButton(
              key: const Key('simpan-angka'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              onPressed: _sibuk || _jenis.isEmpty ? null : _simpan,
              child: const Text('Simpan'),
            ),
          ),
        ),
      );
}
