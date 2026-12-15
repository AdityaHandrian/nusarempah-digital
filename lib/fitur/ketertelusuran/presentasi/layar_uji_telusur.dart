import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/token.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../domain/ketertelusuran.dart';
import 'layar_batch.dart';
import 'layar_jejak_batch.dart';

final _ujiProvider = StreamProvider.autoDispose<List<UjiTelusur>>((ref) => ref.watch(repoKetertelusuranProvider).tontonUjiTelusur());

/// Uji telusur bulanan (indikator ketertelusuran ≥ 90%): ambil sampel acak
/// batch yang belum diuji bulan ini, buka jejaknya, catat terlacak atau tidak.
///
/// Use case: UC-20 (Rancangan Sistem Bab 6).
class LayarUjiTelusur extends ConsumerStatefulWidget {
  const LayarUjiTelusur({super.key});
  static const ukuranSampel = 30;
  @override
  ConsumerState<LayarUjiTelusur> createState() => _LayarUjiTelusurState();
}

class _LayarUjiTelusurState extends ConsumerState<LayarUjiTelusur> {
  List<Batch>? _sampel;

  Future<void> _ambilSampel() async {
    try {
      final s = await ref.read(repoKetertelusuranProvider).sampelUjiTelusur(LayarUjiTelusur.ukuranSampel);
      setState(() => _sampel = s);
      if (s.isEmpty && mounted) tampilkanPesan(context, 'Semua batch sudah diuji bulan ini.');
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uji = ref.watch(_ujiProvider);
    final kini = ref.watch(jamProvider)().toLocal();
    final bulanIni = (uji.value ?? const <UjiTelusur>[]).where((u) => u.pada.toLocal().year == kini.year && u.pada.toLocal().month == kini.month).toList();
    final ok = bulanIni.where((u) => u.terlacak).length;
    final diuji = {for (final u in bulanIni) u.batchId};
    return Scaffold(
      appBar: AppBar(title: const Text('Uji Telusur')),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        Card(
          key: const Key('ringkas-uji'),
          child: ListTile(
            leading: const Icon(Icons.fact_check_outlined, size: 32),
            title: Text(bulanIni.isEmpty ? 'Belum ada uji bulan ini' : '$ok dari ${bulanIni.length} batch terlacak (${Format.persen(ok * 100 / bulanIni.length)})'),
            subtitle: const Text('Target: ≥ 90% batch bisa ditelusuri ke petani dan lahan.'),
          ),
        ),
        FilledButton.icon(
          key: const Key('ambil-sampel'),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: _ambilSampel,
          icon: const Icon(Icons.shuffle),
          label: const Text('Ambil sampel acak ${LayarUjiTelusur.ukuranSampel} batch'),
        ),
        if (_sampel != null) ...[
          const SizedBox(height: 8),
          Text('Sampel (${_sampel!.length}). Buka tiap batch lalu catat hasilnya.', style: Theme.of(context).textTheme.titleSmall),
          for (final b in _sampel!)
            KartuBatch(b, trailing: diuji.contains(b.id) ? const Icon(Icons.check_circle, color: Warna.sukses) : const Icon(Icons.chevron_right)),
        ],
        const SizedBox(height: 12),
        Text('Riwayat uji', style: Theme.of(context).textTheme.titleMedium),
        ...uji.when(
          loading: () => [const Center(child: CircularProgressIndicator())],
          error: (e, _) => [Kosong(pesanGalat(e))],
          data: (us) => us.isEmpty
              ? [const Kosong('Belum ada uji telusur.')]
              : [
                  for (final u in us.take(100))
                    ListTile(
                      leading: Icon(u.terlacak ? Icons.check_circle_outline : Icons.cancel_outlined),
                      title: Text(u.kodeBatch),
                      subtitle: Text([Format.tanggal(u.pada), ?u.catatan].join(', ')),
                      onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarJejakBatch(batchId: u.batchId))),
                    ),
                ],
        ),
      ]),
    );
  }
}
