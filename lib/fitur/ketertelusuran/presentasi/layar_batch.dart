import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/ketertelusuran.dart';
import 'layar_jejak_batch.dart';

final _siapProvider = StreamProvider.autoDispose<List<KelompokSiapBatch>>((ref) => ref.watch(repoKetertelusuranProvider).tontonSiapBatch());
final _batchProvider =
    StreamProvider.autoDispose.family<List<Batch>, bool>((ref, dikirim) => ref.watch(repoKetertelusuranProvider).tontonBatch(sudahDikirim: dikirim));

/// Batch gudang (F11): bentuk batch dari pembelian yang sudah diterima,
/// lalu cetak label QR untuk karungnya.
///
/// Use case: UC-16 (Rancangan Sistem Bab 6).
class LayarBatch extends ConsumerWidget {
  const LayarBatch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bolehBentuk = HakAkses.kelolaBatch(ref.watch(sesiProvider)!.pengguna.peran);
    return DefaultTabController(
      length: bolehBentuk ? 3 : 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Batch & Label QR'),
          bottom: TabBar(tabs: [
            if (bolehBentuk) const Tab(key: Key('tab-siap'), text: 'Siap dibatch'),
            const Tab(key: Key('tab-gudang'), text: 'Di gudang'),
            const Tab(key: Key('tab-terkirim'), text: 'Terkirim'),
          ]),
        ),
        body: TabBarView(children: [
          if (bolehBentuk) const _SiapBatch(),
          const _DaftarBatch(dikirim: false),
          const _DaftarBatch(dikirim: true),
        ]),
      ),
    );
  }
}

class _SiapBatch extends ConsumerWidget {
  const _SiapBatch();

  @override
  Widget build(BuildContext context, WidgetRef ref) => ref.watch(_siapProvider).when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong(pesanGalat(e)),
        data: (kel) => kel.isEmpty
            ? const Kosong('Belum ada barang diterima yang menunggu dibatch.\nTerima barang dari agen dulu di menu Terima Barang.')
            : ListView(padding: const EdgeInsets.all(12), children: [
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text('Satu batch = satu komoditas dan satu grade. Pilih transaksi yang dimasukkan ke karung yang sama.'),
                ),
                for (final k in kel) _KartuKelompok(k),
              ]),
      );
}

class _KartuKelompok extends ConsumerStatefulWidget {
  const _KartuKelompok(this.k);
  final KelompokSiapBatch k;
  @override
  ConsumerState<_KartuKelompok> createState() => _KartuKelompokState();
}

class _KartuKelompokState extends ConsumerState<_KartuKelompok> {
  late final Set<String> _pilih = {for (final i in widget.k.item) i.pembelianId};
  bool _sibuk = false;

  @override
  void didUpdateWidget(covariant _KartuKelompok old) {
    super.didUpdateWidget(old);
    final ada = {for (final i in widget.k.item) i.pembelianId};
    _pilih.removeWhere((id) => !ada.contains(id));
  }

  Future<void> _bentuk() async {
    setState(() => _sibuk = true);
    try {
      final b = await ref.read(repoKetertelusuranProvider).bentukBatch(widget.k.komoditas, widget.k.grade, _pilih.toList());
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (!mounted) return;
      tampilkanPesan(context, 'Batch ${b.kode} dibentuk. Cetak labelnya untuk karung.');
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarJejakBatch(batchId: b.id)));
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.k;
    final berat = k.item.where((i) => _pilih.contains(i.pembelianId)).fold<double>(0, (t, i) => t + i.beratKg);
    final kunci = '${k.komoditas}-${k.grade}';
    return Card(
      key: Key('kelompok-$kunci'),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text('${k.namaKomoditas} · Grade ${k.grade}', style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${k.item.length} transaksi · ${Format.kg(k.beratKg)}'),
        children: [
          for (final i in k.item)
            CheckboxListTile(
              key: Key('calon-${i.pembelianId}'),
              value: _pilih.contains(i.pembelianId),
              onChanged: (v) => setState(() => v! ? _pilih.add(i.pembelianId) : _pilih.remove(i.pembelianId)),
              title: Text('${i.petaniNama} · ${Format.kg(i.beratKg)}'),
              subtitle: Text('Nota ${i.noNota} · diterima ${Format.tanggal(i.diterimaPada)}'),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: FilledButton.icon(
              key: Key('bentuk-$kunci'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _pilih.isEmpty || _sibuk ? null : _bentuk,
              icon: const Icon(Icons.inventory_2_outlined),
              label: Text('Bentuk batch (${_pilih.length} · ${Format.kg(berat)})'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DaftarBatch extends ConsumerWidget {
  const _DaftarBatch({required this.dikirim});
  final bool dikirim;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ref.watch(_batchProvider(dikirim)).when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong(pesanGalat(e)),
        data: (bs) => bs.isEmpty
            ? Kosong(dikirim ? 'Belum ada batch yang dikirim.' : 'Tidak ada batch di gudang.')
            : ListView.separated(
                itemCount: bs.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (_, i) => KartuBatch(bs[i]),
              ),
      );
}

class KartuBatch extends StatelessWidget {
  const KartuBatch(this.b, {super.key, this.trailing});
  final Batch b;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => ListTile(
        key: Key('batch-${b.kode}'),
        leading: Icon(b.sudahDikirim ? Icons.local_shipping_outlined : Icons.qr_code_2, size: 32),
        title: Text(b.kode, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text([
          '${b.namaKomoditas} · Grade ${b.grade} · ${Format.kg(b.beratKg)} · ${b.jumlahTransaksi} transaksi',
          if (b.noSuratJalan != null) 'Dikirim ${b.noSuratJalan}' else 'Dibentuk ${Format.tanggal(b.dibentukPada)} · ${b.kecamatan}',
          if (!b.terkirimKeServer) 'Belum tersinkron',
        ].join('\n')),
        isThreeLine: true,
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarJejakBatch(batchId: b.id))),
      );
}
