import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/stok.dart';

final _saldoProvider = StreamProvider.autoDispose<List<SaldoStok>>((ref) => ref.watch(repoStokProvider).tontonSaldo());
final _mutasiProvider = StreamProvider.autoDispose<List<MutasiStok>>((ref) => ref.watch(repoStokProvider).tontonMutasi());

/// F3: stok gudang per komoditas, dihitung dari catatan masuk dan keluar.
///
/// Use case: UC-06 (Rancangan Sistem Bab 6).
class LayarStok extends ConsumerWidget {
  const LayarStok({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saldo = ref.watch(_saldoProvider);
    final mutasi = ref.watch(_mutasiProvider).valueOrNull ?? const [];
    final gudang = HakAkses.kelolaGudang(ref.watch(sesiProvider)!.pengguna.peran);
    return Scaffold(
      appBar: AppBar(title: const Text('Stok Gudang')),
      body: saldo.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong(pesanGalat(e)),
        data: (l) => ListView(padding: const EdgeInsets.all(16), children: [
          if (l.isEmpty) const Kosong('Data komoditas belum ada. Sinkronkan dulu.'),
          for (final s in l)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(s.namaKomoditas, style: Theme.of(context).textTheme.titleLarge)),
                    Text(Format.kg(s.stokKg), key: Key('stok-${s.komoditasId}'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  ]),
                  Text('Dalam perjalanan dari agen: ${Format.kg(s.dalamPerjalananKg)}'),
                  if (gudang && s.stokKg > 0)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(onPressed: () => _keluar(context, ref, s), icon: const Icon(Icons.outbox_outlined), label: const Text('Catat keluar')),
                    ),
                ]),
              ),
            ),
          const SizedBox(height: 12),
          Text('Mutasi terakhir', style: Theme.of(context).textTheme.titleMedium),
          if (mutasi.isEmpty) const Padding(padding: EdgeInsets.all(8), child: Text('Belum ada mutasi selain penerimaan.')),
          for (final m in mutasi.take(30))
            ListTile(
              dense: true,
              leading: Icon(m.beratKg < 0 ? Icons.remove_circle_outline : Icons.add_circle_outline),
              title: Text('${m.komoditasId} · ${m.jenis} · ${Format.kg(m.beratKg)}'),
              subtitle: Text('${Format.tanggalJam(m.pada)} · ${m.catatan}'),
            ),
        ]),
      ),
    );
  }

  Future<void> _keluar(BuildContext context, WidgetRef ref, SaldoStok s) async {
    final berat = TextEditingController();
    final catatan = TextEditingController();
    String? galat;
    await showDialog<void>(
      context: context,
      builder: (d) => StatefulBuilder(
        builder: (d, setState) => AlertDialog(
          title: Text('Stok keluar: ${s.namaKomoditas}'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('Stok sistem ${Format.kg(s.stokKg)}. Pengiriman ke pembeli dicatat di modul pengiriman (iterasi 3).'),
            const SizedBox(height: 12),
            IsianAngka(controller: berat, label: 'Berat keluar', akhiran: 'kg'),
            const SizedBox(height: 12),
            TextField(controller: catatan, decoration: const InputDecoration(labelText: 'Keterangan (mis. sampel uji, rusak)')),
            if (galat != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(galat!, style: TextStyle(color: Theme.of(d).colorScheme.error))),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(d), child: const Text('Batal')),
            FilledButton(
              onPressed: () async {
                try {
                  await ref.read(repoStokProvider).catatKeluar(s.komoditasId, Format.bacaAngka(berat.text) ?? -1, catatan.text);
                  ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
                  if (d.mounted) Navigator.pop(d);
                } on GalatPengguna catch (e) {
                  setState(() => galat = e.pesan);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
