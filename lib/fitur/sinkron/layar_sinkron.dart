import 'dart:convert';

import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/penyedia.dart';
import '../../app/token.dart';
import '../../app/widget_umum.dart';
import '../../core/format.dart';
import '../../data/lokal/basis_data.dart';

final _logProvider = StreamProvider.autoDispose<List<BarisLogSinkron>>((ref) {
  final db = ref.watch(basisDataProvider);
  return (db.select(db.tabelLogSinkron)
        ..orderBy([(t) => OrderingTerm.desc(t.mulai)])
        ..limit(30))
      .watch();
});

final _ditolakProvider = StreamProvider.autoDispose<List<BarisOutbox>>((ref) {
  final db = ref.watch(basisDataProvider);
  return (db.select(db.tabelOutbox)..where((o) => o.status.equals('ditolak'))).watch();
});

/// Status sinkronisasi (N2), data yang ditolak server, dan riwayat percobaan
/// (pembelajaran iterasi 1: mencatat kegagalan sinkronisasi).
///
/// Use case: UC-08 (Rancangan Sistem Bab 6).
class LayarSinkron extends ConsumerWidget {
  const LayarSinkron({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final log = ref.watch(_logProvider).valueOrNull ?? const [];
    final ditolak = ref.watch(_ditolakProvider).valueOrNull ?? const [];
    final berjalan = ref.watch(pengendaliSinkronProvider).berjalan;
    return Scaffold(
      appBar: AppBar(title: const Text('Sinkron')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const KartuStatusSinkron(),
        const SizedBox(height: 8),
        FilledButton.icon(
          key: const Key('tombol-sinkron'),
          onPressed: berjalan
              ? null
              : () async {
                  final h = await ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
                  if (h != null && context.mounted) {
                    tampilkanPesan(
                      context,
                      h.berhasil ? 'Berhasil: ${h.terkirim} terkirim, ${h.ditarik} diterima.' : h.galat!.pesan,
                      galat: !h.berhasil,
                    );
                  }
                },
          icon: const Icon(Icons.sync),
          label: const Text('Sinkron sekarang'),
        ),
        if (ditolak.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Ditolak server (${ditolak.length})', style: Theme.of(context).textTheme.titleMedium),
          const Text('Data ini tidak dikirim ulang. Laporkan ke admin koperasi bila perlu.'),
          for (final o in ditolak)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: ListTile(
                title: Text('${o.entitas}, ${_ringkas(o.muatan)}'),
                subtitle: Text('${o.alasanTolak ?? '-'}\n${Format.tanggalJam(o.dibuatPada)}'),
                isThreeLine: true,
              ),
            ),
        ],
        const SizedBox(height: 16),
        Text('Riwayat sinkron', style: Theme.of(context).textTheme.titleMedium),
        if (log.isEmpty) const Padding(padding: EdgeInsets.all(8), child: Text('Belum pernah sinkron.')),
        for (final l in log)
          ListTile(
            leading: Icon(l.berhasil ? Icons.check_circle_outline : Icons.error_outline, color: l.berhasil ? Warna.sukses : Theme.of(context).colorScheme.error),
            title: Text(Format.tanggalJam(l.mulai)),
            subtitle: Text(l.berhasil ? '${l.terkirim} terkirim, ${l.ditarik} diterima, ${l.ditolak} ditolak' : (l.galat ?? 'Gagal')),
          ),
      ]),
    );
  }

  static String _ringkas(String muatan) {
    final d = (jsonDecode(muatan) as Map)['data'] as Map;
    return (d['no_nota'] ?? d['nama'] ?? d['pembelian_id'] ?? '').toString();
  }
}
