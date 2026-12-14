import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import 'layar_jejak_batch.dart';

/// Telusuri batch dengan memindai QR label karung, atau mengetik kode yang
/// tercetak di bawah QR bila label rusak atau kamera tidak tersedia.
///
/// Use case: UC-17 (Rancangan Sistem Bab 6).
class LayarTelusur extends ConsumerStatefulWidget {
  const LayarTelusur({super.key, this.pakaiKamera = true});

  /// Dimatikan di test widget (kamera tidak ada di lingkungan test).
  final bool pakaiKamera;
  @override
  ConsumerState<LayarTelusur> createState() => _LayarTelusurState();
}

class _LayarTelusurState extends ConsumerState<LayarTelusur> {
  final _kode = TextEditingController();
  bool _kamera = false;
  bool _sibuk = false;

  @override
  void dispose() {
    _kode.dispose();
    super.dispose();
  }

  Future<void> _cari(String teks) async {
    if (_sibuk) return;
    setState(() => _sibuk = true);
    try {
      final j = await ref.read(repoKetertelusuranProvider).telusuri(teks);
      if (!mounted) return;
      if (j == null) {
        tampilkanPesan(context, 'Batch tidak ditemukan. Sinkronkan dulu atau periksa kodenya.', galat: true);
      } else {
        setState(() => _kamera = false);
        await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarJejakBatch(batchId: j.batch.id)));
      }
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Telusuri Batch')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          if (_kamera)
            SizedBox(
              height: 300,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: MobileScanner(
                  onDetect: (c) {
                    final v = c.barcodes.map((b) => b.rawValue).nonNulls.firstOrNull;
                    if (v != null) _cari(v);
                  },
                  errorBuilder: (_, e) => Kosong('Kamera tidak bisa dibuka (${e.errorCode.name}). Ketik kodenya di bawah.'),
                ),
              ),
            )
          else if (widget.pakaiKamera)
            FilledButton.icon(
              key: const Key('buka-kamera'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(64)),
              onPressed: () => setState(() => _kamera = true),
              icon: const Icon(Icons.qr_code_scanner, size: 32),
              label: const Text('Pindai QR label karung', style: TextStyle(fontSize: 18)),
            ),
          const SizedBox(height: 24),
          const Text('Atau ketik kode di bawah QR:'),
          const SizedBox(height: 8),
          TextField(
            key: const Key('isian-kode-batch'),
            controller: _kode,
            textCapitalization: TextCapitalization.characters,
            style: const TextStyle(fontSize: 20),
            decoration: const InputDecoration(hintText: 'B-GDG01-261205-001', border: OutlineInputBorder()),
            onSubmitted: _cari,
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            key: const Key('cari-batch'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            onPressed: _sibuk ? null : () => _cari(_kode.text),
            child: const Text('Telusuri'),
          ),
        ]),
      );
}
