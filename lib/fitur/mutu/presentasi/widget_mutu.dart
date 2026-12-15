import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../domain/mutu.dart';

final _berkasFotoProvider = FutureProvider.autoDispose.family<File?, String>((ref, id) => ref.watch(layananFotoProvider).berkas(id));

/// Foto sampel atau panduan berdasarkan ID. Diambil dari ponsel, atau
/// diunduh dari server bila belum ada.
class FotoNR extends ConsumerWidget {
  const FotoNR(this.id, {super.key, this.ukuran = 96, this.isi});
  final String? id;
  final double ukuran;

  /// Foto yang baru diambil dan belum disimpan.
  final List<int>? isi;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = Theme.of(context).colorScheme;
    Widget kotak(Widget anak) => ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(width: ukuran, height: ukuran, color: s.surfaceContainerHighest, child: anak),
        );
    if (isi != null) return kotak(Image.memory(Uint8List.fromList(isi!), fit: BoxFit.cover, cacheWidth: (ukuran * 2).round()));
    if (id == null) return kotak(Icon(Icons.image_not_supported_outlined, color: s.outline));
    return ref.watch(_berkasFotoProvider(id!)).when(
          loading: () => kotak(const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))),
          error: (_, _) => kotak(Icon(Icons.broken_image_outlined, color: s.outline)),
          data: (f) => f == null
              ? kotak(Tooltip(message: 'Foto belum terunduh', child: Icon(Icons.cloud_download_outlined, color: s.outline)))
              : kotak(Image.file(f, fit: BoxFit.cover, cacheWidth: (ukuran * 2).round())),
        );
  }
}

/// Lembar panduan grading: kriteria dan foto contoh tiap grade (F7). Dibuka
/// dari formulir pembelian supaya agen menilai dengan acuan yang sama.
Future<void> tampilkanPanduanGrade(BuildContext context, List<StandarGrade> grade, String namaKomoditas) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (c) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (c, gulir) => ListView(controller: gulir, padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
          Text('Panduan grading $namaKomoditas', style: Theme.of(c).textTheme.titleLarge),
          const SizedBox(height: 4),
          const Text('Bandingkan sampel dengan foto dan kriteria di bawah.'),
          const SizedBox(height: 12),
          for (final g in grade)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  FotoNR(g.fotoPanduanId, ukuran: 110),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(labelGrade(g), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(g.kriteria),
                    ]),
                  ),
                ]),
              ),
            ),
        ]),
      ),
    );

/// "Mutu A" sudah menyebut gradenya; nama lain diberi awalan grade.
String labelGrade(StandarGrade g) => g.nama.split(' ').contains(g.grade) ? g.nama : '${g.grade}: ${g.nama}';

/// Pilihan grade dengan ketukan (N5, N7).
class PemilihGrade extends StatelessWidget {
  const PemilihGrade({super.key, required this.grade, required this.terpilih, required this.onPilih, this.awalanKunci = 'grade'});
  final List<StandarGrade> grade;
  final String? terpilih;
  final ValueChanged<String> onPilih;
  final String awalanKunci;

  @override
  Widget build(BuildContext context) => Wrap(spacing: 10, runSpacing: 8, children: [
        for (final g in grade)
          ChoiceChip(
            key: Key('$awalanKunci-${g.grade}'),
            label: Text(labelGrade(g)),
            selected: terpilih == g.grade,
            onSelected: (_) => onPilih(g.grade),
          ),
      ]);
}
