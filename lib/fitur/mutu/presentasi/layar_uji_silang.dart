import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../pembelian/domain/pembelian.dart';
import '../domain/mutu.dart';
import 'widget_mutu.dart';

final _ujiProvider = StreamProvider.autoDispose((ref) => ref.watch(repoMutuProvider).tontonUjiSilang());

/// Uji silang grading (AC iterasi 2: kesesuaian grade petugas dan pembeli
/// ≥ 90% pada sampel). Gudang mencatat grade pembeli untuk sampel yang dikirim.
///
/// Use case: UC-12 (Rancangan Sistem Bab 6).
class LayarUjiSilang extends ConsumerWidget {
  const LayarUjiSilang({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    return Scaffold(
      appBar: AppBar(title: const Text('Uji Silang Grading')),
      floatingActionButton: HakAkses.catatUjiSilang(peran)
          ? FloatingActionButton.extended(
              key: const Key('tombol-uji-baru'),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LayarCatatUjiSilang())),
              icon: const Icon(Icons.add),
              label: const Text('Catat sampel'),
            )
          : null,
      body: ref.watch(_ujiProvider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Kosong(pesanGalat(e)),
            data: (l) {
              final persen = kesesuaianGrading(l);
              final lulus = persen != null && persen >= targetKesesuaianGradingPersen;
              return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
                Card(
                  color: persen == null ? null : (lulus ? const Color(0xFFDDF2DD) : Theme.of(context).colorScheme.errorContainer),
                  child: ListTile(
                    key: const Key('ringkasan-uji'),
                    leading: Icon(lulus ? Icons.verified_outlined : Icons.rule, size: 36),
                    title: Text(persen == null ? 'Belum ada sampel' : 'Kesesuaian ${Format.persen(persen)}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    subtitle: Text('${l.where((u) => u.sama).length} dari ${l.length} sampel sama · target ≥ ${targetKesesuaianGradingPersen.round()}%'),
                  ),
                ),
                for (final u in l)
                  ListTile(
                    leading: Icon(u.sama ? Icons.check_circle : Icons.cancel, color: u.sama ? Colors.green : Theme.of(context).colorScheme.error),
                    title: Text('${u.noNota ?? u.pembelianId} · ${u.komoditas ?? ''}'),
                    subtitle: Text('Petugas ${u.gradePetugas} · ${u.pembeli} ${u.gradePembeli} · ${Format.tanggal(u.pada)}'),
                  ),
              ]);
            },
          ),
    );
  }
}

final _diterimaProvider = StreamProvider.autoDispose(
    (ref) => ref.watch(repoPembelianProvider).tonton(status: StatusPembelian.diterimaGudang, batas: 60));

/// Use case: UC-12 (Rancangan Sistem Bab 6).
class LayarCatatUjiSilang extends ConsumerStatefulWidget {
  const LayarCatatUjiSilang({super.key});
  @override
  ConsumerState<LayarCatatUjiSilang> createState() => _LayarCatatUjiSilangState();
}

class _LayarCatatUjiSilangState extends ConsumerState<LayarCatatUjiSilang> {
  Pembelian? _beli;
  List<StandarGrade> _grade = const [];
  String? _petugas;
  String? _pembeli;
  final _namaPembeli = TextEditingController();
  GalatPengguna? _galat;

  @override
  void dispose() {
    _namaPembeli.dispose();
    super.dispose();
  }

  Future<void> _pilih(Pembelian b) async {
    final g = await ref.read(repoMutuProvider).gradeKomoditas(b.komoditas);
    setState(() {
      _beli = b;
      _grade = g;
      _petugas = b.gradeGudang ?? b.grade;
      _pembeli = null;
    });
  }

  Future<void> _simpan() async {
    if (_beli == null || _petugas == null || _pembeli == null) {
      setState(() => _galat = const GalatValidasi('Pilih sampel, grade petugas, dan grade pembeli.'));
      return;
    }
    try {
      await ref.read(repoMutuProvider).catatUjiSilang(
          pembelianId: _beli!.id, gradePetugas: _petugas!, gradePembeli: _pembeli!, pembeli: _namaPembeli.text);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (mounted) Navigator.pop(context);
    } on GalatPengguna catch (e) {
      setState(() => _galat = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final daftar = ref.watch(_diterimaProvider).valueOrNull ?? const <Pembelian>[];
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Catat Uji Silang')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('1. Sampel (barang sudah diterima gudang)', style: t.textTheme.titleMedium),
        DropdownButtonFormField<String>(
          key: const Key('pilih-sampel'),
          isExpanded: true,
          initialValue: _beli?.id,
          items: [
            for (final b in daftar.where((b) => b.grade != null))
              DropdownMenuItem(value: b.id, child: Text('${b.noNota} · ${b.komoditas} · mutu ${b.gradeGudang ?? b.grade}', overflow: TextOverflow.ellipsis)),
          ],
          onChanged: (id) {
            final b = daftar.where((x) => x.id == id).firstOrNull;
            if (b != null) _pilih(b);
          },
        ),
        if (_beli != null) ...[
          const SizedBox(height: 16),
          Text('2. Grade petugas', style: t.textTheme.titleMedium),
          PemilihGrade(grade: _grade, terpilih: _petugas, awalanKunci: 'uji-petugas', onPilih: (g) => setState(() => _petugas = g)),
          const SizedBox(height: 16),
          Text('3. Grade menurut pembeli', style: t.textTheme.titleMedium),
          PemilihGrade(grade: _grade, terpilih: _pembeli, awalanKunci: 'uji-pembeli', onPilih: (g) => setState(() => _pembeli = g)),
          const SizedBox(height: 12),
          TextField(key: const Key('isian-pembeli'), controller: _namaPembeli, decoration: const InputDecoration(labelText: 'Nama pembeli')),
        ],
        if (_galat != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(_galat!.pesan, style: TextStyle(color: t.colorScheme.error))),
        const SizedBox(height: 20),
        FilledButton.icon(key: const Key('tombol-simpan-uji'), onPressed: _simpan, icon: const Icon(Icons.check), label: const Text('Simpan')),
      ]),
    );
  }
}
