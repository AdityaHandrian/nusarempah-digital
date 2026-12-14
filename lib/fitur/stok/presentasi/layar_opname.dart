import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../pembelian/domain/pembelian.dart';
import '../domain/stok.dart';

final _riwayatOpnameProvider = StreamProvider.autoDispose<List<Opname>>((ref) => ref.watch(repoStokProvider).tontonRiwayatOpname());

/// F4 stock opname dan rekonsiliasi: stok fisik dibandingkan stok sistem.
/// Selisih (%) adalah indikator MOV "selisih stok ≤ 5%" (Soal 1c).
///
/// Use case: UC-07 (Rancangan Sistem Bab 6).
class LayarOpname extends ConsumerStatefulWidget {
  const LayarOpname({super.key});
  @override
  ConsumerState<LayarOpname> createState() => _LayarOpnameState();
}

class _LayarOpnameState extends ConsumerState<LayarOpname> {
  Komoditas? _komoditas;
  double? _sistem;
  final _fisik = TextEditingController();
  final _catatan = TextEditingController();
  bool _sesuaikan = true;
  GalatValidasi? _galat;

  Future<void> _pilih(Komoditas k) async {
    final s = await ref.read(repoStokProvider).stokSistem(k.id);
    setState(() {
      _komoditas = k;
      _sistem = s;
    });
  }

  Future<void> _simpan() async {
    if (_komoditas == null) return;
    setState(() => _galat = null);
    try {
      final h = await ref.read(repoStokProvider).opname(_komoditas!.id, Format.bacaAngka(_fisik.text) ?? -1, sesuaikan: _sesuaikan, catatan: _catatan.text);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Hasil stock opname'),
          content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            BarisInfo('Stok sistem', Format.kg(h.beratSistemKg)),
            BarisInfo('Stok fisik', Format.kg(h.beratFisikKg)),
            BarisInfo('Selisih', '${Format.kg(h.selisihKg)} (${Format.persen(h.selisihPersen)})', tebal: true),
            const SizedBox(height: 8),
            Text(h.memenuhiTargetMov ? 'Selisih ≤ 5%: sesuai target koperasi.' : 'Selisih > 5%: di atas target. Telusuri penyebabnya (penimbangan, susut, pencatatan).',
                style: TextStyle(color: h.memenuhiTargetMov ? Colors.green.shade800 : Theme.of(c).colorScheme.error, fontWeight: FontWeight.w600)),
          ]),
          actions: [FilledButton(onPressed: () => Navigator.pop(c), child: const Text('Tutup'))],
        ),
      );
      _fisik.clear();
      _catatan.clear();
      await _pilih(_komoditas!);
    } on GalatValidasi catch (e) {
      setState(() => _galat = e);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final komoditas = ref.watch(daftarKomoditasProvider).valueOrNull ?? const [];
    final riwayat = ref.watch(_riwayatOpnameProvider).valueOrNull ?? const [];
    String? g(String k) => _galat?.kolom == k ? _galat!.pesan : null;
    final fisik = Format.bacaAngka(_fisik.text);
    final pratinjau = (_sistem != null && fisik != null) ? HasilOpname(beratSistemKg: _sistem!, beratFisikKg: fisik) : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Stock Opname')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Wrap(spacing: 10, children: [
          for (final k in komoditas) ChoiceChip(label: Text(k.nama), selected: _komoditas?.id == k.id, onSelected: (_) => _pilih(k)),
        ]),
        if (_komoditas != null) ...[
          const SizedBox(height: 16),
          BarisInfo('Stok sistem', Format.kg(_sistem ?? 0), tebal: true),
          const SizedBox(height: 8),
          IsianAngka(controller: _fisik, label: 'Hasil timbang fisik', akhiran: 'kg', besar: true, galat: g('berat'), onChanged: (_) => setState(() {})),
          if (pratinjau != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('Selisih ${Format.kg(pratinjau.selisihKg)} (${Format.persen(pratinjau.selisihPersen)})',
                  style: TextStyle(fontWeight: FontWeight.bold, color: pratinjau.memenuhiTargetMov ? null : Theme.of(context).colorScheme.error)),
            ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _sesuaikan,
            onChanged: (v) => setState(() => _sesuaikan = v),
            title: const Text('Samakan stok sistem dengan hasil fisik'),
            subtitle: const Text('Dicatat sebagai mutasi penyesuaian beralasan'),
          ),
          TextField(controller: _catatan, decoration: InputDecoration(labelText: 'Catatan / alasan selisih', errorText: g('catatan'))),
          const SizedBox(height: 16),
          FilledButton.icon(onPressed: _simpan, icon: const Icon(Icons.fact_check), label: const Text('Simpan hasil opname')),
        ],
        const Divider(height: 32),
        Text('Riwayat opname', style: Theme.of(context).textTheme.titleMedium),
        if (riwayat.isEmpty) const Padding(padding: EdgeInsets.all(8), child: Text('Belum ada stock opname.')),
        for (final o in riwayat)
          ListTile(
            leading: Icon(o.selisihPersen <= 5 ? Icons.check_circle_outline : Icons.warning_amber, color: o.selisihPersen <= 5 ? Colors.green : Colors.orange),
            title: Text('${o.komoditasId}: selisih ${Format.persen(o.selisihPersen)} (${Format.kg(o.selisihKg)})'),
            subtitle: Text('${Format.tanggalJam(o.pada)} · sistem ${Format.kg(o.beratSistemKg)}, fisik ${Format.kg(o.beratFisikKg)}${o.disesuaikan ? ' · disesuaikan' : ''}'),
          ),
      ]),
    );
  }
}
