import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/token.dart';
import '../../../app/widget_umum.dart';
import '../../../core/galat.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../pembelian/domain/pembelian.dart';
import '../domain/mutu.dart';
import 'widget_mutu.dart';

final _standarProvider = StreamProvider.autoDispose((ref) => ref.watch(repoMutuProvider).tontonStandar());

/// Standar grading dengan panduan foto (F7). Semua peran bisa membaca;
/// pengurus (bersama petugas mutu) menyusun dan mengubahnya.
///
/// Use case: UC-11 (Rancangan Sistem Bab 6).
class LayarStandarGrade extends ConsumerWidget {
  const LayarStandarGrade({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    final boleh = HakAkses.kelolaStandarGrade(peran);
    final komoditas = ref.watch(daftarKomoditasProvider).valueOrNull ?? const <Komoditas>[];
    final nama = {for (final k in komoditas) k.id: k.nama};
    return Scaffold(
      appBar: AppBar(title: const Text('Panduan Grading')),
      floatingActionButton: boleh
          ? FloatingActionButton.extended(
              key: const Key('tombol-grade-baru'),
              onPressed: () => showDialog<void>(context: context, builder: (_) => DialogStandarGrade(komoditas: komoditas)),
              icon: const Icon(Icons.add),
              label: const Text('Grade'),
            )
          : null,
      body: ref.watch(_standarProvider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Kosong(pesanGalat(e)),
            data: (l) {
              if (l.isEmpty) return const Kosong('Standar grading belum ada. Sinkronkan dulu saat ada sinyal.', ikon: Icons.menu_book_outlined);
              return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
                if (l.any((g) => g.kriteria.startsWith('CONTOH')))
                  const Card(
                    color: Warna.peringatanLembut,
                    child: ListTile(
                      leading: Icon(Icons.info_outline),
                      title: Text('Kriteria bertanda CONTOH menunggu standar resmi dari petugas mutu.'),
                    ),
                  ),
                for (final g in l)
                  Card(
                    child: InkWell(
                      key: Key('standar-${g.id}'),
                      onTap: boleh
                          ? () => showDialog<void>(context: context, builder: (_) => DialogStandarGrade(komoditas: komoditas, awal: g))
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          FotoNR(g.fotoPanduanId, ukuran: 96),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text('${nama[g.komoditas] ?? g.komoditas}, ${g.grade}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              Text(g.nama),
                              const SizedBox(height: 4),
                              Text(g.kriteria),
                            ]),
                          ),
                        ]),
                      ),
                    ),
                  ),
              ]);
            },
          ),
    );
  }
}

class DialogStandarGrade extends ConsumerStatefulWidget {
  const DialogStandarGrade({super.key, required this.komoditas, this.awal});
  final List<Komoditas> komoditas;
  final StandarGrade? awal;
  @override
  ConsumerState<DialogStandarGrade> createState() => _DialogStandarGradeState();
}

class _DialogStandarGradeState extends ConsumerState<DialogStandarGrade> {
  late String? _kom = widget.awal?.komoditas;
  late final _grade = TextEditingController(text: widget.awal?.grade);
  late final _nama = TextEditingController(text: widget.awal?.nama);
  late final _kriteria = TextEditingController(text: widget.awal?.kriteria);
  List<int>? _foto;
  GalatValidasi? _galat;

  @override
  void dispose() {
    for (final c in [_grade, _nama, _kriteria]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
    if (_kom == null) {
      setState(() => _galat = const GalatValidasi('Pilih komoditas.', kolom: 'grade'));
      return;
    }
    try {
      await ref.read(repoMutuProvider).simpanStandar(komoditas: _kom!, grade: _grade.text, nama: _nama.text, kriteria: _kriteria.text, fotoPanduan: _foto);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (mounted) Navigator.pop(context);
    } on GalatValidasi catch (e) {
      setState(() => _galat = e);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    String? g(String k) => _galat?.kolom == k ? _galat!.pesan : null;
    final ubah = widget.awal != null;
    return AlertDialog(
      title: Text(ubah ? 'Ubah grade' : 'Grade baru'),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (!ubah)
            Wrap(spacing: 8, children: [
              for (final k in widget.komoditas) ChoiceChip(label: Text(k.nama), selected: _kom == k.id, onSelected: (_) => setState(() => _kom = k.id)),
            ]),
          TextField(controller: _grade, enabled: !ubah, textCapitalization: TextCapitalization.characters, decoration: InputDecoration(labelText: 'Kode grade (A, B, C)', errorText: g('grade'))),
          TextField(controller: _nama, decoration: const InputDecoration(labelText: 'Nama (misalnya Mutu A)')),
          TextField(
              key: const Key('isian-kriteria'),
              controller: _kriteria,
              maxLines: 3,
              decoration: InputDecoration(labelText: 'Kriteria (kadar air, benda asing, warna)', errorText: g('kriteria'))),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: FotoNR(widget.awal?.fotoPanduanId, isi: _foto, ukuran: 56),
            title: const Text('Foto panduan'),
            subtitle: const Text('Ketuk untuk mengambil foto contoh'),
            onTap: () async {
              final f = await ref.read(pengambilFotoProvider).ambil();
              if (f != null) setState(() => _foto = f);
            },
          ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
        FilledButton(key: const Key('tombol-simpan-grade'), onPressed: _simpan, child: const Text('Simpan')),
      ],
    );
  }
}
