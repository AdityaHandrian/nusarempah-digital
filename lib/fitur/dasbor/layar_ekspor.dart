import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:share_plus/share_plus.dart';

import '../../app/penyedia.dart';
import '../../app/widget_umum.dart';
import 'layanan_dasbor.dart';

/// Ekspor data format terbuka CSV (N10) supaya koperasi tidak terkunci pada
/// satu vendor. Daftar berkas mengikuti hak peran (N4).
///
/// Use case: UC-22 (Rancangan Sistem Bab 6).
class LayarEkspor extends ConsumerStatefulWidget {
  const LayarEkspor({super.key, this.bulan});
  final String? bulan;
  @override
  ConsumerState<LayarEkspor> createState() => _LayarEksporState();
}

class _LayarEksporState extends ConsumerState<LayarEkspor> {
  JenisEkspor? _sibuk;

  Future<void> _unduh(JenisEkspor j) async {
    setState(() => _sibuk = j);
    try {
      final isi = await ref.read(layananDasborProvider).ekspor(j, bulan: widget.bulan);
      final dir = await ref.read(folderAplikasiProvider)();
      final f = File(p.join(dir.path, j.berkas));
      await f.writeAsString(isi);
      await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'text/csv')], subject: j.label));
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    final jenis = JenisEkspor.values.where((j) => j.boleh(peran)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Ekspor Data (CSV)')),
      body: jenis.isEmpty
          ? const Kosong('Peran Anda tidak mengekspor data.')
          : ListView(children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Berkas CSV bisa dibuka di Excel atau Google Sheets. NIK, nomor HP, dan rekening tidak ikut diekspor.'),
              ),
              for (final j in jenis)
                ListTile(
                  key: Key('ekspor-${j.name}'),
                  leading: const Icon(Icons.table_view_outlined, size: 32),
                  title: Text(j.label),
                  subtitle: Text(j.berkas),
                  trailing: _sibuk == j ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator()) : const Icon(Icons.share_outlined),
                  onTap: _sibuk == null ? () => _unduh(j) : null,
                ),
            ]),
    );
  }
}
