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

final _hargaProvider = StreamProvider.autoDispose((ref) => ref.watch(repoMutuProvider).tontonHarga());
final _standarProvider = StreamProvider.autoDispose((ref) => ref.watch(repoMutuProvider).tontonStandar());

/// Tabel harga per grade (F13). Semua peran bisa melihat harga yang
/// berlaku; hanya pengurus yang mengumumkan harga baru. Harga lama tidak
/// diubah, sehingga riwayat perubahan harga terlihat (transparansi).
///
/// Use case: UC-10 (Rancangan Sistem Bab 6).
class LayarTabelHarga extends ConsumerWidget {
  const LayarTabelHarga({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    final harga = ref.watch(_hargaProvider);
    final komoditas = ref.watch(daftarKomoditasProvider).valueOrNull ?? const <Komoditas>[];
    final standar = ref.watch(_standarProvider).valueOrNull ?? const <StandarGrade>[];
    final sekarang = ref.watch(jamProvider)();
    return Scaffold(
      appBar: AppBar(title: const Text('Tabel Harga')),
      floatingActionButton: HakAkses.kelolaHarga(peran)
          ? FloatingActionButton.extended(
              key: const Key('tombol-harga-baru'),
              onPressed: () => showDialog<void>(context: context, builder: (_) => DialogHargaBaru(komoditas: komoditas, standar: standar)),
              icon: const Icon(Icons.add),
              label: const Text('Harga baru'),
            )
          : null,
      body: harga.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong(pesanGalat(e)),
        data: (l) {
          if (l.isEmpty) return const Kosong('Tabel harga belum ada. Sinkronkan dulu saat ada sinyal.', ikon: Icons.price_change_outlined);
          final nama = {for (final k in komoditas) k.id: k.nama};
          final perKomoditas = <String, List<HargaGrade>>{};
          for (final h in l) {
            (perKomoditas[h.komoditas] ??= []).add(h);
          }
          return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 88), children: [
            for (final MapEntry(key: kom, value: daftar) in perKomoditas.entries)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(nama[kom] ?? kom, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 6),
                    for (final g in ({for (final h in daftar) h.grade}.toList()..sort()))
                      _BarisGrade(
                        grade: g,
                        riwayat: daftar.where((h) => h.grade == g).toList(),
                        sekarang: sekarang,
                      ),
                  ]),
                ),
              ),
          ]);
        },
      ),
    );
  }
}

class _BarisGrade extends StatelessWidget {
  const _BarisGrade({required this.grade, required this.riwayat, required this.sekarang});
  final String grade;
  final List<HargaGrade> riwayat;
  final DateTime sekarang;

  @override
  Widget build(BuildContext context) {
    final berlaku = riwayat.where((h) => !h.berlakuMulai.isAfter(sekarang)).firstOrNull;
    final akan = riwayat.where((h) => h.berlakuMulai.isAfter(sekarang)).toList();
    return ExpansionTile(
      key: Key('harga-${riwayat.first.komoditas}-$grade'),
      tilePadding: EdgeInsets.zero,
      title: Text('Mutu $grade', style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(berlaku == null ? 'Belum berlaku' : 'Sejak ${Format.tanggal(berlaku.berlakuMulai)}'),
      trailing: Text(berlaku == null ? '-' : '${Format.rupiah(berlaku.hargaPerKg)}/kg',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      children: [
        for (final h in akan)
          ListTile(dense: true, title: Text('Mulai ${Format.tanggal(h.berlakuMulai)}'), trailing: Text(Format.rupiah(h.hargaPerKg)), subtitle: const Text('Akan berlaku')),
        for (final h in riwayat.where((h) => !h.berlakuMulai.isAfter(sekarang)))
          ListTile(
            dense: true,
            title: Text('${Format.tanggal(h.berlakuMulai)}${h == berlaku ? ' (berlaku)' : ''}'),
            subtitle: h.catatan == null ? null : Text(h.catatan!),
            trailing: Text(Format.rupiah(h.hargaPerKg)),
          ),
      ],
    );
  }
}

/// Pengurus mengumumkan harga baru untuk satu grade.
class DialogHargaBaru extends ConsumerStatefulWidget {
  const DialogHargaBaru({super.key, required this.komoditas, required this.standar});
  final List<Komoditas> komoditas;
  final List<StandarGrade> standar;
  @override
  ConsumerState<DialogHargaBaru> createState() => _DialogHargaBaruState();
}

class _DialogHargaBaruState extends ConsumerState<DialogHargaBaru> {
  String? _kom;
  String? _grade;
  final _harga = TextEditingController();
  final _catatan = TextEditingController();
  late DateTime _mulai = ref.read(jamProvider)();
  GalatValidasi? _galat;

  @override
  void dispose() {
    _harga.dispose();
    _catatan.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (_kom == null || _grade == null) {
      setState(() => _galat = const GalatValidasi('Pilih komoditas dan grade.', kolom: 'grade'));
      return;
    }
    try {
      await ref.read(repoMutuProvider).tetapkanHarga(
            komoditas: _kom!,
            grade: _grade!,
            hargaPerKg: Format.bacaAngka(_harga.text)?.round(),
            berlakuMulai: _mulai,
            catatan: _catatan.text,
          );
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (mounted) {
        Navigator.pop(context);
        tampilkanPesan(context, 'Harga baru tersimpan dan akan dikirim ke semua agen.');
      }
    } on GalatValidasi catch (e) {
      setState(() => _galat = e);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final grade = widget.standar.where((s) => s.komoditas == _kom).toList();
    return AlertDialog(
      title: const Text('Harga baru'),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(spacing: 8, children: [
            for (final k in widget.komoditas)
              ChoiceChip(
                  key: Key('harga-kom-${k.id}'),
                  label: Text(k.nama),
                  selected: _kom == k.id,
                  onSelected: (_) => setState(() {
                        _kom = k.id;
                        _grade = null;
                      })),
          ]),
          const SizedBox(height: 8),
          if (_kom != null) PemilihGrade(grade: grade, terpilih: _grade, awalanKunci: 'harga-grade', onPilih: (g) => setState(() => _grade = g)),
          if (_galat?.kolom == 'grade') Text(_galat!.pesan, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          const SizedBox(height: 8),
          IsianAngka(
              kunci: const Key('isian-harga-baru'),
              controller: _harga,
              label: 'Harga per kg',
              akhiran: 'Rp',
              desimal: false,
              galat: _galat?.kolom == 'harga' ? _galat!.pesan : null),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: Text('Berlaku mulai ${Format.tanggal(_mulai)}'),
            onTap: () async {
              final t = await showDatePicker(
                  context: context, initialDate: _mulai, firstDate: ref.read(jamProvider)().subtract(const Duration(days: 1)), lastDate: ref.read(jamProvider)().add(const Duration(days: 60)));
              // Hari ini berarti berlaku sekarang, bukan sejak tengah malam
              // (agar tidak menggeser transaksi yang sudah tercatat hari ini).
              if (t == null || !mounted) return;
              final kini = ref.read(jamProvider)();
              setState(() => _mulai = DateUtils.isSameDay(t, kini.toLocal()) ? kini : t);
            },
          ),
          TextField(controller: _catatan, decoration: const InputDecoration(labelText: 'Catatan (misalnya alasan perubahan)')),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
        FilledButton(key: const Key('tombol-simpan-harga'), onPressed: _simpan, child: const Text('Umumkan')),
      ],
    );
  }
}
