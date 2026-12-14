import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../petani/presentasi/layar_detail_petani.dart';
import '../domain/ketertelusuran.dart';
import 'label_batch.dart';

final jejakBatchProvider = FutureProvider.autoDispose.family<JejakBatch?, String>((ref, id) => ref.watch(repoKetertelusuranProvider).telusuriId(id));

/// Jejak satu batch (F11, ADR 5): batch → transaksi → petani → lahan.
/// Dipakai saat pembeli bertanya asal barang dan saat uji telusur.
///
/// Use case: UC-17 (Rancangan Sistem Bab 6).
class LayarJejakBatch extends ConsumerWidget {
  const LayarJejakBatch({super.key, required this.batchId});
  final String batchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        appBar: AppBar(title: const Text('Jejak Batch')),
        body: ref.watch(jejakBatchProvider(batchId)).when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Kosong(pesanGalat(e)),
              data: (j) => j == null ? const Kosong('Batch tidak ditemukan di perangkat ini.') : _Isi(j),
            ),
      );
}

class _Isi extends ConsumerWidget {
  const _Isi(this.j);
  final JejakBatch j;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = j.batch;
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    final warna = Theme.of(context).colorScheme;
    return ListView(padding: const EdgeInsets.all(16), children: [
      Center(
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(8),
          child: QrImageView(key: const Key('qr-batch'), data: b.isiQr, size: 200, errorCorrectionLevel: QrErrorCorrectLevel.H),
        ),
      ),
      const SizedBox(height: 8),
      Center(child: SelectableText(b.kode, key: const Key('kode-batch'), style: Theme.of(context).textTheme.headlineSmall)),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        key: const Key('cetak-label'),
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        onPressed: () async {
          try {
            await bagikanLabel(b, await ref.read(folderAplikasiProvider)());
          } catch (e) {
            if (context.mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
          }
        },
        icon: const Icon(Icons.print_outlined),
        label: const Text('Cetak / bagikan label (PDF)'),
      ),
      const SizedBox(height: 12),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            BarisInfo('Komoditas', '${b.namaKomoditas} · Grade ${b.grade}'),
            BarisInfo('Berat', Format.kg(b.beratKg), tebal: true),
            BarisInfo('Gudang', b.kecamatan),
            BarisInfo('Dibentuk', Format.tanggalJam(b.dibentukPada)),
            BarisInfo('Asal', '${j.transaksi.length} transaksi dari ${j.jumlahPetani} petani'),
            if (j.pengiriman != null) ...[
              BarisInfo('Dikirim', '${j.pengiriman!.noSuratJalan} · ${Format.tanggal(j.pengiriman!.dikirimPada)}'),
              BarisInfo('Pembeli', j.pengiriman!.pembeli),
            ],
          ]),
        ),
      ),
      Card(
        key: const Key('status-telusur'),
        color: j.lengkap ? warna.primaryContainer : warna.errorContainer,
        child: ListTile(
          leading: Icon(j.lengkap ? Icons.verified_outlined : Icons.report_problem_outlined, size: 32),
          title: Text(j.lengkap ? 'Bisa ditelusuri sampai petani dan lahan' : 'Jejak belum lengkap'),
          subtitle: j.lengkap ? null : Text(j.masalah.map((m) => '• $m').join('\n')),
        ),
      ),
      if (j.ujiTerakhir != null)
        ListTile(
          leading: Icon(j.ujiTerakhir!.terlacak ? Icons.check_circle_outline : Icons.cancel_outlined),
          title: Text('Uji telusur ${Format.tanggal(j.ujiTerakhir!.pada)}: ${j.ujiTerakhir!.terlacak ? 'terlacak' : 'tidak terlacak'}'),
          subtitle: j.ujiTerakhir!.catatan == null ? null : Text(j.ujiTerakhir!.catatan!),
        ),
      if (HakAkses.catatUjiTelusur(peran))
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: FilledButton.tonalIcon(
            key: const Key('uji-telusur'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            onPressed: () => _ujiTelusur(context, ref),
            icon: const Icon(Icons.fact_check_outlined),
            label: const Text('Catat hasil uji telusur'),
          ),
        ),
      const SizedBox(height: 8),
      Text('Transaksi asal', style: Theme.of(context).textTheme.titleMedium),
      for (final t in j.transaksi)
        Card(
          key: Key('jejak-${t.noNota}'),
          child: ListTile(
            title: Text('${t.petaniNama} (${t.petaniKode})'),
            subtitle: Text([
              'Nota ${t.noNota} · ${Format.tanggal(t.tanggal)} · ${Format.kg(t.beratTerimaKg)}${t.grade == null ? '' : ' · Grade ${t.grade}'}',
              t.desa.toLowerCase().startsWith('desa') ? t.desa : 'Desa ${t.desa}',
              if (t.lahanNama != null)
                'Lahan: ${t.lahanNama}${t.lahanLuasHa == null ? '' : ' (${Format.angkaIsian(t.lahanLuasHa!)} ha)'}'
              else
                'Lahan tidak tercatat',
            ].join('\n')),
            isThreeLine: true,
            trailing: t.petaniDitemukan ? const Icon(Icons.chevron_right) : const Icon(Icons.help_outline),
            onTap: t.petaniDitemukan
                ? () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarDetailPetani(petaniId: t.petaniId)))
                : null,
          ),
        ),
    ]);
  }

  Future<void> _ujiTelusur(BuildContext context, WidgetRef ref) async {
    final hasil = await showDialog<(bool, String?)>(context: context, builder: (_) => DialogUjiTelusur(kode: j.batch.kode, jejakLengkap: j.lengkap));
    if (hasil == null) return;
    try {
      await ref.read(repoKetertelusuranProvider).catatUjiTelusur(j.batch.id, terlacak: hasil.$1, catatan: hasil.$2);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      ref.invalidate(jejakBatchProvider(j.batch.id));
      if (context.mounted) tampilkanPesan(context, 'Hasil uji telusur ${j.batch.kode} disimpan.');
    } catch (e) {
      if (context.mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }
}

/// Uji telusur: petugas memastikan batch bisa dilacak ke petani dan lahan
/// (dokumen, nota, dan petani bisa dikonfirmasi). Indikator ketertelusuran
/// dihitung dari hasil ini.
class DialogUjiTelusur extends StatefulWidget {
  const DialogUjiTelusur({super.key, required this.kode, required this.jejakLengkap});
  final String kode;
  final bool jejakLengkap;
  @override
  State<DialogUjiTelusur> createState() => _DialogUjiTelusurState();
}

class _DialogUjiTelusurState extends State<DialogUjiTelusur> {
  late bool _terlacak = widget.jejakLengkap;
  final _catatan = TextEditingController();
  String? _galat;

  @override
  void dispose() {
    _catatan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text('Uji telusur ${widget.kode}'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Terlacak'), icon: Icon(Icons.check)),
                ButtonSegment(value: false, label: Text('Tidak'), icon: Icon(Icons.close)),
              ],
              selected: {_terlacak},
              onSelectionChanged: (s) => setState(() => _terlacak = s.single),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('catatan-uji'),
              controller: _catatan,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: _terlacak ? 'Catatan (boleh kosong)' : 'Mengapa tidak terlacak?',
                errorText: _galat,
                border: const OutlineInputBorder(),
              ),
            ),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          FilledButton(
            key: const Key('simpan-uji'),
            onPressed: () {
              final c = _catatan.text.trim();
              if (!_terlacak && c.length < 5) return setState(() => _galat = 'Tulis alasannya (minimal 5 huruf).');
              Navigator.pop(context, (_terlacak, c.isEmpty ? null : c));
            },
            child: const Text('Simpan'),
          ),
        ],
      );
}
