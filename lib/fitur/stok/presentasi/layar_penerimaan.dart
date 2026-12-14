import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../mutu/presentasi/widget_mutu.dart';
import '../domain/stok.dart';

final _menungguProvider = StreamProvider.autoDispose((ref) => ref.watch(repoStokProvider).tontonMenungguPenerimaan());

/// F3 stok masuk: gudang menerima barang dari pembelian dan menimbang ulang.
/// Selisih > 2% ditandai untuk diperiksa (R6). Grade dicek ulang dengan
/// panduan yang sama dengan agen (F7, mitigasi R5).
///
/// Use case: UC-05 (Rancangan Sistem Bab 6).
class LayarPenerimaan extends ConsumerWidget {
  const LayarPenerimaan({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(_menungguProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Terima Barang')),
      body: r.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong(pesanGalat(e)),
        data: (l) => l.isEmpty
            ? const Kosong('Tidak ada barang yang menunggu diterima.\nTarik ke bawah di beranda untuk sinkron.', ikon: Icons.inventory_2_outlined)
            : ListView.separated(
                itemCount: l.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final m = l[i];
                  return ListTile(
                    leading: const Icon(Icons.local_shipping_outlined),
                    title: Text('${m.petaniNama} · ${m.komoditas}${m.grade == null ? '' : ' · mutu ${m.grade}'}',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${m.noNota} · ${Format.tanggalJam(m.pada)}'),
                    trailing: Text(Format.kg(m.beratKg), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    onTap: () => _terima(context, ref, m),
                  );
                },
              ),
      ),
    );
  }

  Future<void> _terima(BuildContext context, WidgetRef ref, MenungguTerima m) async {
    final id = m.id, noNota = m.noNota, beratNota = m.beratKg;
    final c = TextEditingController(text: '$beratNota');
    final daftarGrade = await ref.read(repoMutuProvider).gradeKomoditas(m.komoditas);
    String? grade = m.grade;
    String? galat;
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (d) => StatefulBuilder(
        builder: (d, setState) => AlertDialog(
          title: Text('Terima $noNota'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Berat di nota: ${Format.kg(beratNota)}'),
              const SizedBox(height: 12),
              IsianAngka(kunci: const Key('isian-berat-terima'), controller: c, label: 'Berat timbang ulang', akhiran: 'kg', besar: true, galat: galat),
              if (daftarGrade.isNotEmpty) ...[
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: Text('Cek grade${m.grade == null ? '' : ' (agen: ${m.grade})'}')),
                  IconButton(
                    tooltip: 'Panduan',
                    icon: const Icon(Icons.menu_book_outlined),
                    onPressed: () => tampilkanPanduanGrade(context, daftarGrade, m.komoditas),
                  ),
                ]),
                PemilihGrade(grade: daftarGrade, terpilih: grade, awalanKunci: 'grade-gudang', onPilih: (g) => setState(() => grade = g)),
              ],
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(d), child: const Text('Batal')),
            FilledButton(
              key: const Key('tombol-terima'),
              onPressed: () async {
                try {
                  final h = await ref.read(repoStokProvider).terima(id, Format.bacaAngka(c.text) ?? -1, gradeGudang: grade);
                  ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
                  if (d.mounted) Navigator.pop(d);
                  if (context.mounted) {
                    tampilkanPesan(
                      context,
                      [
                        h.perluDiperiksa
                            ? 'Diterima. PERHATIAN: selisih ${Format.persen(h.selisihPersen)} dari nota (> 2%). Periksa timbangan atau laporkan.'
                            : 'Diterima. Selisih ${Format.persen(h.selisihPersen)}.',
                        if (m.grade != null && grade != null && grade != m.grade) 'Grade berbeda dari agen ($grade vs ${m.grade}).',
                      ].join(' '),
                      galat: h.perluDiperiksa || (m.grade != null && grade != null && grade != m.grade),
                    );
                  }
                } on GalatValidasi catch (e) {
                  setState(() => galat = e.pesan);
                } catch (e) {
                  setState(() => galat = pesanGalat(e));
                }
              },
              child: const Text('Terima'),
            ),
          ],
        ),
      ),
    );
  }
}
