import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nusarempah_protokol/protokol.dart';
import 'package:path/path.dart' as p;
import 'package:share_plus/share_plus.dart';

import '../../app/penyedia.dart';
import '../../app/widget_umum.dart';
import '../../core/format.dart';
import '../pembelian/domain/pembelian.dart';
import '../pembelian/presentasi/layar_nota.dart';
import 'layanan_pembayaran.dart';

final _daftarProvider = StreamProvider.autoDispose.family<List<Pembelian>, StatusBayar>(
    (ref, s) => ref.watch(repoPembelianProvider).tonton(statusBayar: s, batas: 500));

/// Pembayaran ke petani oleh bagian keuangan (F5, F6):
/// menunggu → disetujui → berkas transfer bank → impor mutasi → dibayar.
///
/// Use case: UC-14 (Rancangan Sistem Bab 6).
class LayarPembayaran extends ConsumerWidget {
  const LayarPembayaran({super.key});

  static const tab = [StatusBayar.menunggu, StatusBayar.disetujui, StatusBayar.diekspor, StatusBayar.dibayar, StatusBayar.gagal];

  @override
  Widget build(BuildContext context, WidgetRef ref) => DefaultTabController(
        length: tab.length,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Pembayaran Petani'),
            bottom: TabBar(isScrollable: true, tabAlignment: TabAlignment.start, tabs: [
              for (final s in tab) Tab(key: Key('tab-${s.kode}'), text: _judulTab(s)),
            ]),
          ),
          body: TabBarView(children: [for (final s in tab) _DaftarBayar(status: s)]),
        ),
      );

  static String _judulTab(StatusBayar s) => switch (s) {
        StatusBayar.menunggu => 'Menunggu',
        StatusBayar.disetujui => 'Disetujui',
        StatusBayar.diekspor => 'Di bank',
        StatusBayar.dibayar => 'Dibayar',
        StatusBayar.gagal => 'Gagal',
        _ => s.label,
      };
}

class _DaftarBayar extends ConsumerStatefulWidget {
  const _DaftarBayar({required this.status});
  final StatusBayar status;
  @override
  ConsumerState<_DaftarBayar> createState() => _DaftarBayarState();
}

class _DaftarBayarState extends ConsumerState<_DaftarBayar> {
  final _pilih = <String>{};
  bool _proses = false;

  Future<void> _jalankan(Future<String> Function() kerja) async {
    setState(() => _proses = true);
    try {
      final pesan = await kerja();
      await ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (mounted) tampilkanPesan(context, pesan);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  LayananPembayaran get _bayar => ref.read(layananPembayaranProvider);

  Future<String> _setujui() async {
    final h = await _bayar.setujui(_pilih.toList());
    _pilih.clear();
    return '${h.disetujui} pembayaran disetujui.${h.dilewati.isEmpty ? '' : ' ${h.dilewati.length} dilewati.'}';
  }

  Future<String> _ekspor() async {
    final h = await _bayar.ekspor();
    if (h.jumlah > 0) {
      final dir = await ref.read(folderAplikasiProvider)();
      final f = File(p.join(dir.path, '${h.batch}.csv'));
      await f.writeAsString(h.csv);
      await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'text/csv')], subject: 'Berkas transfer ${h.batch}'));
    }
    return [
      '${h.jumlah} transfer (${Format.rupiah(h.totalRp)}) masuk berkas ${h.batch}.',
      if (h.tanpaRekening.isNotEmpty) '${h.tanpaRekening.length} dilewati karena petani belum punya rekening.',
    ].join(' ');
  }

  String _ringkasImpor(HasilImporMutasi h) => [
        '${h.dibayar} dibayar',
        if (h.gagal > 0) '${h.gagal} gagal',
        if (h.sudahTercatat > 0) '${h.sudahTercatat} sudah tercatat',
        if (h.tidakCocok.isNotEmpty) '${h.tidakCocok.length} baris tidak cocok',
      ].join(', ');

  Future<String> _imporBerkas() async {
    final f = await FilePicker.pickFile(dialogTitle: 'Pilih berkas mutasi bank (CSV)');
    final jalur = f?.path;
    if (jalur == null) return 'Tidak ada berkas dipilih.';
    final isi = await File(jalur).readAsBytes();
    return 'Mutasi diimpor: ${_ringkasImpor(await _bayar.imporMutasi(utf8.decode(isi, allowMalformed: true)))}.';
  }

  Future<String> _simulasiBank() async {
    final csv = await _bayar.simulasiMutasiBank();
    return 'Simulasi bank: ${_ringkasImpor(await _bayar.imporMutasi(csv))}.';
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.status;
    final demo = ref.watch(modeDemoProvider).valueOrNull ?? false;
    return ref.watch(_daftarProvider(s)).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Kosong(pesanGalat(e)),
          data: (l) {
            final total = l.fold<int>(0, (a, b) => a + b.totalRp);
            final aksi = <Widget>[
              if (s == StatusBayar.menunggu || s == StatusBayar.gagal) ...[
                OutlinedButton(
                    onPressed: () => setState(() => _pilih.length == l.length ? _pilih.clear() : _pilih.addAll(l.map((b) => b.id))),
                    child: Text(_pilih.length == l.length && l.isNotEmpty ? 'Batal pilih' : 'Pilih semua')),
                FilledButton.icon(
                  key: const Key('tombol-setujui'),
                  onPressed: _proses || _pilih.isEmpty ? null : () => _jalankan(_setujui),
                  icon: const Icon(Icons.verified_outlined),
                  label: Text('Setujui (${_pilih.length})'),
                ),
              ],
              if (s == StatusBayar.disetujui)
                FilledButton.icon(
                  key: const Key('tombol-ekspor'),
                  onPressed: _proses || l.isEmpty ? null : () => _jalankan(_ekspor),
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Buat berkas transfer bank'),
                ),
              if (s == StatusBayar.diekspor) ...[
                FilledButton.icon(
                  key: const Key('tombol-impor'),
                  onPressed: _proses ? null : () => _jalankan(_imporBerkas),
                  icon: const Icon(Icons.download),
                  label: const Text('Impor mutasi bank'),
                ),
                if (demo)
                  OutlinedButton.icon(
                    key: const Key('tombol-simulasi-bank'),
                    onPressed: _proses || l.isEmpty ? null : () => _jalankan(_simulasiBank),
                    icon: const Icon(Icons.science_outlined),
                    label: const Text('Simulasi bank (demo)'),
                  ),
              ],
            ];
            return Column(children: [
              Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('${l.length} transaksi · ${Format.rupiah(total)}', key: Key('ringkasan-${s.kode}'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    if (s == StatusBayar.disetujui && l.isNotEmpty) const Text('Petani tanpa rekening tidak masuk berkas transfer.'),
                    if (aksi.isNotEmpty) ...[const SizedBox(height: 8), Wrap(spacing: 8, runSpacing: 8, children: aksi)],
                    if (_proses) const Padding(padding: EdgeInsets.only(top: 8), child: LinearProgressIndicator()),
                  ]),
                ),
              ),
              Expanded(
                child: l.isEmpty
                    ? const Kosong('Tidak ada transaksi di sini.', ikon: Icons.payments_outlined)
                    : ListView.separated(
                        itemCount: l.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final b = l[i];
                          final bisaPilih = s == StatusBayar.menunggu || s == StatusBayar.gagal;
                          return ListTile(
                            key: Key('bayar-${b.id}'),
                            leading: bisaPilih
                                ? Checkbox(
                                    value: _pilih.contains(b.id),
                                    onChanged: (v) => setState(() => v == true ? _pilih.add(b.id) : _pilih.remove(b.id)))
                                : null,
                            title: Text('${b.petaniNama} · ${b.komoditas}${b.grade == null ? '' : ' ${b.grade}'}'),
                            subtitle: Text('${b.noNota} · beli ${Format.tanggal(b.dicatatPada)}'
                                '${b.tanggalDibayar == null ? '' : ' · dana masuk ${Format.tanggal(b.tanggalDibayar!)}'}'),
                            trailing: Text(Format.rupiah(b.totalRp), style: const TextStyle(fontWeight: FontWeight.bold)),
                            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarNota(pembelianId: b.id))),
                          );
                        },
                      ),
              ),
            ]);
          },
        );
  }
}
