import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/ketertelusuran.dart';
import 'layar_batch.dart';
import 'surat_jalan.dart';

final _pengirimanProvider = StreamProvider.autoDispose<List<Pengiriman>>((ref) => ref.watch(repoKetertelusuranProvider).tontonPengiriman());
final _siapKirimProvider =
    StreamProvider.autoDispose<List<Batch>>((ref) => ref.watch(repoKetertelusuranProvider).tontonBatch(sudahDikirim: false));
final _detailProvider = FutureProvider.autoDispose.family<Pengiriman?, String>((ref, id) {
  ref.watch(_pengirimanProvider); // segarkan saat data pengiriman berubah
  return ref.watch(repoKetertelusuranProvider).pengiriman(id);
});

/// Pengiriman ke pembeli (F12) dan hasil penerimaan pembeli (F8).
///
/// Use case: UC-18, UC-19 (Rancangan Sistem Bab 6).
class LayarPengiriman extends ConsumerWidget {
  const LayarPengiriman({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    return Scaffold(
      appBar: AppBar(title: const Text('Pengiriman ke Pembeli')),
      floatingActionButton: HakAkses.kirimBatch(peran)
          ? FloatingActionButton.extended(
              key: const Key('kirim-baru'),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LayarFormPengiriman())),
              icon: const Icon(Icons.local_shipping_outlined),
              label: const Text('Kirim batch'),
            )
          : null,
      body: ref.watch(_pengirimanProvider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Kosong(pesanGalat(e)),
            data: (ps) => ps.isEmpty
                ? const Kosong('Belum ada pengiriman.')
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: ps.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final k = ps[i];
                      final tolak = k.persenTolak;
                      return ListTile(
                        key: Key('kirim-${k.noSuratJalan}'),
                        title: Text('${k.noSuratJalan} · ${k.pembeli}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${Format.tanggal(k.dikirimPada)} · ${k.batch.length} batch · ${Format.kg(k.beratKg)} · ${k.kecamatan}'),
                        trailing: tolak == null
                            ? const Chip(label: Text('Menunggu hasil'))
                            : Chip(
                                label: Text('Tolak ${Format.persen(tolak)}'),
                                backgroundColor: tolak > IndikatorMov.penolakanMutu.target6 ? Theme.of(context).colorScheme.errorContainer : null,
                              ),
                        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarDetailPengiriman(id: k.id))),
                      );
                    },
                  ),
          ),
    );
  }
}

/// Use case: UC-18 (Rancangan Sistem Bab 6).
class LayarFormPengiriman extends ConsumerStatefulWidget {
  const LayarFormPengiriman({super.key});
  @override
  ConsumerState<LayarFormPengiriman> createState() => _LayarFormPengirimanState();
}

class _LayarFormPengirimanState extends ConsumerState<LayarFormPengiriman> {
  final _pembeli = TextEditingController();
  final _tujuan = TextEditingController();
  final _pilih = <String>{};
  bool _sibuk = false;

  @override
  void dispose() {
    _pembeli.dispose();
    _tujuan.dispose();
    super.dispose();
  }

  Future<void> _kirim() async {
    setState(() => _sibuk = true);
    try {
      final k = await ref.read(repoKetertelusuranProvider).kirim(
            pembeli: _pembeli.text.trim(),
            tujuan: _tujuan.text.trim().isEmpty ? null : _tujuan.text.trim(),
            batchIds: _pilih.toList(),
          );
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (!mounted) return;
      tampilkanPesan(context, 'Surat jalan ${k.noSuratJalan} dibuat. Stok gudang berkurang ${Format.kg(k.beratKg)}.');
      Navigator.pop(context);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final batch = ref.watch(_siapKirimProvider);
    final semua = batch.value ?? const <Batch>[];
    final berat = semua.where((b) => _pilih.contains(b.id)).fold<double>(0, (t, b) => t + b.beratKg);
    return Scaffold(
      appBar: AppBar(title: const Text('Kirim Batch')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(
          key: const Key('isian-pembeli'),
          controller: _pembeli,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Pembeli', border: OutlineInputBorder()),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 12),
        TextField(
          key: const Key('isian-tujuan'),
          controller: _tujuan,
          decoration: const InputDecoration(labelText: 'Tujuan (boleh kosong)', border: OutlineInputBorder()),
        ),
        const SizedBox(height: 16),
        Text('Pilih batch yang dimuat', style: Theme.of(context).textTheme.titleMedium),
        ...batch.when(
          loading: () => [const Center(child: CircularProgressIndicator())],
          error: (e, _) => [Kosong(pesanGalat(e))],
          data: (bs) => bs.isEmpty
              ? [const Kosong('Tidak ada batch di gudang. Bentuk batch dulu.')]
              : [
                  for (final b in bs)
                    CheckboxListTile(
                      key: Key('pilih-${b.kode}'),
                      value: _pilih.contains(b.id),
                      onChanged: (v) => setState(() => v! ? _pilih.add(b.id) : _pilih.remove(b.id)),
                      title: Text(b.kode),
                      subtitle: Text('${b.namaKomoditas} · Grade ${b.grade} · ${Format.kg(b.beratKg)}'),
                    ),
                ],
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            key: const Key('simpan-pengiriman'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            onPressed: _sibuk || _pilih.isEmpty || _pembeli.text.trim().isEmpty ? null : _kirim,
            icon: const Icon(Icons.local_shipping),
            label: Text('Buat surat jalan (${_pilih.length} batch · ${Format.kg(berat)})'),
          ),
        ),
      ),
    );
  }
}

/// Use case: UC-18 (surat jalan), UC-19 (Rancangan Sistem Bab 6).
class LayarDetailPengiriman extends ConsumerWidget {
  const LayarDetailPengiriman({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pengiriman')),
      body: ref.watch(_detailProvider(id)).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Kosong(pesanGalat(e)),
            data: (k) {
              if (k == null) return const Kosong('Pengiriman tidak ditemukan.');
              final h = k.hasil;
              return ListView(padding: const EdgeInsets.all(16), children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(children: [
                      BarisInfo('Surat jalan', k.noSuratJalan, tebal: true),
                      BarisInfo('Pembeli', k.pembeli),
                      if (k.tujuan != null) BarisInfo('Tujuan', k.tujuan!),
                      BarisInfo('Dikirim', Format.tanggalJam(k.dikirimPada)),
                      BarisInfo('Berat', Format.kg(k.beratKg)),
                      if (h != null) ...[
                        BarisInfo('Diterima pembeli', Format.tanggal(h.tanggalTerima)),
                        BarisInfo('Ditolak + turun kelas', '${Format.kg(h.ditolakKg)} (${Format.persen(k.persenTolak!)})', tebal: true, kunci: const Key('persen-tolak')),
                      ],
                    ]),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const Key('bagikan-surat-jalan'),
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                  onPressed: () async {
                    try {
                      await bagikanSuratJalan(k, await ref.read(folderAplikasiProvider)());
                    } catch (e) {
                      if (context.mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
                    }
                  },
                  icon: const Icon(Icons.print_outlined),
                  label: const Text('Cetak / bagikan surat jalan (PDF)'),
                ),
                const SizedBox(height: 8),
                for (final b in k.batch) ...[
                  KartuBatch(b),
                  if (h != null) _RingkasHasil(h.item.firstWhere((i) => i.batchId == b.id, orElse: () => ItemHasil(batchId: b.id, diterimaKg: 0, ditolakKg: 0, turunKelasKg: 0))),
                ],
                const SizedBox(height: 16),
                if (h == null && HakAkses.catatHasilPembeli(peran))
                  FilledButton.icon(
                    key: const Key('catat-hasil'),
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarHasilPembeli(kirim: k))),
                    icon: const Icon(Icons.assignment_turned_in_outlined),
                    label: const Text('Catat hasil penerimaan pembeli'),
                  ),
              ]);
            },
          ),
    );
  }
}

class _RingkasHasil extends StatelessWidget {
  const _RingkasHasil(this.i);
  final ItemHasil i;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(72, 0, 16, 8),
        child: Text([
          'Diterima ${Format.kg(i.diterimaKg)}',
          if (i.ditolakKg > 0) 'ditolak ${Format.kg(i.ditolakKg)}',
          if (i.turunKelasKg > 0) 'turun kelas ${Format.kg(i.turunKelasKg)}',
          if (i.alasan.isNotEmpty) 'alasan: ${i.alasan.map((a) => a.label).join(', ')}',
          if (i.keterangan != null) i.keterangan!,
        ].join(' · ')),
      );
}

/// Form hasil penerimaan pembeli per batch (F8): berat diterima, ditolak,
/// turun kelas, dan alasannya. Dipakai untuk indikator penolakan mutu.
class LayarHasilPembeli extends ConsumerStatefulWidget {
  const LayarHasilPembeli({super.key, required this.kirim});
  final Pengiriman kirim;
  @override
  ConsumerState<LayarHasilPembeli> createState() => _LayarHasilPembeliState();
}

class _IsianBatch {
  _IsianBatch(Batch b)
      : beratKirim = b.beratKg,
        terima = TextEditingController(text: Format.angkaIsian(b.beratKg));
  final double beratKirim;
  final TextEditingController terima;

  /// Selama "Diterima" belum diketik sendiri, nilainya mengikuti
  /// berat kirim dikurangi ditolak dan turun kelas (lebih sedikit ketikan, N5).
  bool terimaDiubah = false;
  final tolak = TextEditingController();
  final turun = TextEditingController();
  final keterangan = TextEditingController();
  final alasan = <AlasanTolak>{};
  void dispose() {
    for (final c in [terima, tolak, turun, keterangan]) {
      c.dispose();
    }
  }
}

class _LayarHasilPembeliState extends ConsumerState<LayarHasilPembeli> {
  late final _isian = {for (final b in widget.kirim.batch) b.id: _IsianBatch(b)};
  late DateTime _tanggal = ref.read(jamProvider)();
  String? _galatKolom;
  bool _sibuk = false;

  @override
  void dispose() {
    for (final i in _isian.values) {
      i.dispose();
    }
    super.dispose();
  }

  double _angka(TextEditingController c) => Format.bacaAngka(c.text) ?? 0;

  Future<void> _simpan() async {
    final item = [
      for (final b in widget.kirim.batch)
        ItemHasil(
          batchId: b.id,
          diterimaKg: _angka(_isian[b.id]!.terima),
          ditolakKg: _angka(_isian[b.id]!.tolak),
          turunKelasKg: _angka(_isian[b.id]!.turun),
          alasan: _isian[b.id]!.alasan.toList(),
          keterangan: _isian[b.id]!.keterangan.text.trim().isEmpty ? null : _isian[b.id]!.keterangan.text.trim(),
        ),
    ];
    setState(() {
      _sibuk = true;
      _galatKolom = null;
    });
    try {
      await ref.read(repoKetertelusuranProvider).catatHasilPembeli(widget.kirim.id, _tanggal, item);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (!mounted) return;
      tampilkanPesan(context, 'Hasil pembeli untuk ${widget.kirim.noSuratJalan} disimpan.');
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      if (e is GalatValidasi) setState(() => _galatKolom = e.kolom);
      tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text('Hasil ${widget.kirim.noSuratJalan}')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          ListTile(
            key: const Key('tanggal-terima'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: Text('Diterima pembeli: ${Format.tanggal(_tanggal)}'),
            trailing: const Icon(Icons.edit_calendar),
            onTap: () async {
              final t = await showDatePicker(
                context: context,
                initialDate: _tanggal.toLocal(),
                firstDate: widget.kirim.dikirimPada.toLocal().subtract(const Duration(days: 1)),
                lastDate: ref.read(jamProvider)().toLocal(),
              );
              if (t != null) setState(() => _tanggal = DateTime(t.year, t.month, t.day, 12).toUtc());
            },
          ),
          for (final b in widget.kirim.batch) _kartu(b),
        ]),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: FilledButton(
              key: const Key('simpan-hasil'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              onPressed: _sibuk ? null : _simpan,
              child: const Text('Simpan hasil pembeli'),
            ),
          ),
        ),
      );

  void _sesuaikan(_IsianBatch i) => setState(() {
        if (i.terimaDiubah) return;
        final sisa = i.beratKirim - _angka(i.tolak) - _angka(i.turun);
        i.terima.text = Format.angkaIsian(sisa < 0 ? 0 : sisa);
      });

  Widget _kartu(Batch b) {
    final i = _isian[b.id]!;
    final adaTolak = _angka(i.tolak) + _angka(i.turun) > 0;
    return Card(
      key: Key('hasil-${b.kode}'),
      shape: _galatKolom == b.id ? RoundedRectangleBorder(side: BorderSide(color: Theme.of(context).colorScheme.error, width: 2), borderRadius: BorderRadius.circular(12)) : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${b.kode} · ${b.namaKomoditas} ${b.grade} · dikirim ${Format.kg(b.beratKg)}', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          IsianAngka(
              kunci: Key('terima-${b.kode}'),
              controller: i.terima,
              label: 'Diterima',
              akhiran: 'kg',
              onChanged: (_) => setState(() => i.terimaDiubah = true)),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: IsianAngka(kunci: Key('tolak-${b.kode}'), controller: i.tolak, label: 'Ditolak', akhiran: 'kg', onChanged: (_) => _sesuaikan(i))),
            const SizedBox(width: 8),
            Expanded(child: IsianAngka(kunci: Key('turun-${b.kode}'), controller: i.turun, label: 'Turun kelas', akhiran: 'kg', onChanged: (_) => _sesuaikan(i))),
          ]),
          if (adaTolak) ...[
            const SizedBox(height: 8),
            const Text('Alasan penolakan:'),
            Wrap(spacing: 8, children: [
              for (final a in AlasanTolak.values)
                FilterChip(
                  key: Key('alasan-${b.kode}-${a.kode}'),
                  label: Text(a.label),
                  selected: i.alasan.contains(a),
                  onSelected: (v) => setState(() => v ? i.alasan.add(a) : i.alasan.remove(a)),
                ),
            ]),
            if (i.alasan.contains(AlasanTolak.lainnya))
              TextField(
                key: Key('keterangan-${b.kode}'),
                controller: i.keterangan,
                decoration: const InputDecoration(labelText: 'Keterangan alasan lainnya'),
              ),
          ],
        ]),
      ),
    );
  }
}
