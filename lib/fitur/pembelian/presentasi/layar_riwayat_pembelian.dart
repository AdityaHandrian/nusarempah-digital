import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../domain/pembelian.dart';
import 'layar_nota.dart';

final _filterProvider = StateProvider.autoDispose<StatusPembelian?>((ref) => null);
final _riwayatProvider =
    StreamProvider.autoDispose<List<Pembelian>>((ref) => ref.watch(repoPembelianProvider).tonton(status: ref.watch(_filterProvider)));

/// Use case: UC-03, UC-04 (Rancangan Sistem Bab 6).
class LayarRiwayatPembelian extends ConsumerWidget {
  const LayarRiwayatPembelian({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(_filterProvider);
    final r = ref.watch(_riwayatProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pembelian')),
      body: Column(children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(children: [
            for (final s in [null, ...StatusPembelian.values])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(s?.label ?? 'Semua'),
                  selected: filter == s,
                  onSelected: (_) => ref.read(_filterProvider.notifier).state = s,
                ),
              ),
          ]),
        ),
        Expanded(
          child: r.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Kosong(pesanGalat(e)),
            data: (l) {
              if (l.isEmpty) return const Kosong('Belum ada pembelian.');
              final total = l.where((b) => b.status != StatusPembelian.dibatalkan).fold<double>(0, (a, b) => a + b.beratBersihKg);
              return Column(children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text('${l.length} transaksi · ${Format.kg(total)} (tanpa yang dibatalkan)'),
                ),
                Expanded(
                  child: ListView.separated(
                    itemCount: l.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final b = l[i];
                      final batal = b.status == StatusPembelian.dibatalkan;
                      return ListTile(
                        leading: Icon(
                          switch (b.status) {
                            StatusPembelian.menungguGudang => Icons.local_shipping_outlined,
                            StatusPembelian.diterimaGudang => Icons.warehouse,
                            StatusPembelian.dibatalkan => Icons.cancel_outlined,
                          },
                          color: batal ? Theme.of(context).colorScheme.error : null,
                        ),
                        title: Text('${b.petaniNama} · ${b.komoditas}',
                            style: TextStyle(decoration: batal ? TextDecoration.lineThrough : null, fontWeight: FontWeight.w600)),
                        subtitle: Text('${b.noNota} · ${Format.tanggalJam(b.dicatatPada)}${b.grade == null ? '' : ' · mutu ${b.grade}'}\n'
                            '${b.status.label}${b.tersinkron ? '' : ' · belum terkirim'}'
                            '${b.status == StatusPembelian.diterimaGudang ? ' · ${b.statusBayar.label}' : ''}'),
                        isThreeLine: true,
                        trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text(Format.kg(b.beratBersihKg), style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(Format.rupiah(b.totalRp)),
                        ]),
                        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarNota(pembelianId: b.id))),
                      );
                    },
                  ),
                ),
              ]);
            },
          ),
        ),
      ]),
    );
  }
}
