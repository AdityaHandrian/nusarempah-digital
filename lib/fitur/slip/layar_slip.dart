import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/penyedia.dart';
import '../../app/token.dart';
import '../../app/widget_umum.dart';
import '../../core/format.dart';
import 'slip.dart';

final repoSlipProvider = Provider((ref) => RepositoriSlip(ref.watch(basisDataProvider)));
final _filterSlipProvider = StateProvider.autoDispose<String?>((ref) => null);
final _slipProvider = StreamProvider.autoDispose((ref) => ref.watch(repoSlipProvider).tonton(status: ref.watch(_filterSlipProvider)));
final _ringkasanProvider = StreamProvider.autoDispose((ref) => ref.watch(repoSlipProvider).tontonRingkasan());

/// Pemantauan slip ke petani (F10). Slip gagal atau tanpa nomor HP perlu
/// ditindaklanjuti (lengkapi nomor HP petani) supaya target ≥ 95% tercapai.
///
/// Use case: UC-13 (Rancangan Sistem Bab 6).
class LayarSlip extends ConsumerWidget {
  const LayarSlip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(_ringkasanProvider).valueOrNull;
    final filter = ref.watch(_filterSlipProvider);
    final persen = r == null || r.total == 0 ? null : r.terkirim * 100 / r.total;
    return Scaffold(
      appBar: AppBar(title: const Text('Slip ke Petani')),
      body: Column(children: [
        Card(
          margin: const EdgeInsets.all(12),
          color: persen == null ? null : (persen >= targetSlipTerkirimPersen ? Warna.suksesLembut : Theme.of(context).colorScheme.errorContainer),
          child: ListTile(
            key: const Key('ringkasan-slip'),
            leading: const Icon(Icons.sms_outlined, size: 32),
            title: Text(persen == null ? 'Belum ada slip' : 'Slip pembelian terkirim ${Format.persen(persen)}', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${r?.terkirim ?? 0} dari ${r?.total ?? 0}, target ≥ ${targetSlipTerkirimPersen.round()}%. Mode simulasi: pesan tidak benar-benar dikirim.'),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [
            for (final (k, l) in [(null, 'Semua'), ('terkirim', 'Terkirim'), ('tanpa_nomor', 'Tanpa nomor HP'), ('gagal', 'Gagal')])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(label: Text(l), selected: filter == k, onSelected: (_) => ref.read(_filterSlipProvider.notifier).state = k),
              ),
          ]),
        ),
        Expanded(
          child: ref.watch(_slipProvider).when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Kosong(pesanGalat(e)),
                data: (l) => l.isEmpty
                    ? const Kosong('Belum ada slip.', ikon: Icons.sms_outlined)
                    : ListView.separated(
                        itemCount: l.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final s = l[i];
                          return ListTile(
                            leading: Icon(s.terkirim ? Icons.mark_chat_read_outlined : Icons.sms_failed_outlined,
                                color: s.terkirim ? Warna.sukses : Theme.of(context).colorScheme.error),
                            title: Text(s.petaniNama ?? '-'),
                            subtitle: Text('${s.jenis}, ${Format.tanggal(s.pada)}${s.tujuan == null ? ', tanpa nomor' : ''}'),
                            onTap: () => showDialog<void>(
                              context: context,
                              builder: (d) => AlertDialog(
                                title: Text('Slip ${s.jenis}'),
                                content: SingleChildScrollView(
                                    child: Text('${s.isi}\n\nStatus: ${s.status}${s.keterangan == null ? '' : ' (${s.keterangan})'}\nKanal: ${s.kanal}\nNota: ${s.noNota ?? s.refId}\nTujuan: ${s.tujuan ?? 'tanpa nomor'}')),
                                actions: [TextButton(onPressed: () => Navigator.pop(d), child: const Text('Tutup'))],
                              ),
                            ),
                          );
                        },
                      ),
              ),
        ),
      ]),
    );
  }
}
