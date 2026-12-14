import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../mutu/presentasi/widget_mutu.dart';
import '../domain/pembelian.dart';
import 'layar_catat_pembelian.dart';

/// Label status slip yang dimengerti pengguna.
String labelSlip(String? s) => switch (s) {
      'terkirim' => 'Terkirim ke HP petani',
      'gagal' => 'Gagal dikirim',
      'tanpa_nomor' => 'Tidak dikirim: nomor HP petani belum ada',
      _ => 'Dikirim server setelah sinkron',
    };

final _pembelianProvider = StreamProvider.autoDispose.family<Pembelian?, String>((ref, id) async* {
  // Ikuti perubahan status (diterima gudang, dibatalkan, tersinkron).
  final repo = ref.watch(repoPembelianProvider);
  await for (final _ in repo.tonton(batas: 1)) {
    yield await repo.ambil(id);
  }
});

/// Nota pembelian beserta grade, foto sampel, status slip ke petani (F10),
/// dan status pembayaran (F5).
///
/// Use case: UC-03, UC-04 (Rancangan Sistem Bab 6).
class LayarNota extends ConsumerWidget {
  const LayarNota({super.key, required this.pembelianId, this.baru = false});
  final String pembelianId;
  final bool baru;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = ref.watch(_pembelianProvider(pembelianId));
    final pengguna = ref.watch(sesiProvider)!.pengguna;
    return Scaffold(
      appBar: AppBar(title: Text(baru ? 'Pembelian Tersimpan' : 'Nota Pembelian')),
      body: b.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong(pesanGalat(e)),
        data: (b) {
          if (b == null) return const Kosong('Pembelian tidak ditemukan');
          final bolehBatal = b.status == StatusPembelian.menungguGudang &&
              HakAkses.catatPembelian(pengguna.peran) &&
              (pengguna.peran.name != 'agen' || b.dicatatOleh == pengguna.id);
          return ListView(padding: const EdgeInsets.all(16), children: [
            if (baru)
              const Card(
                color: Color(0xFFDDF2DD),
                child: ListTile(leading: Icon(Icons.check_circle, color: Colors.green, size: 36), title: Text('Tersimpan di ponsel. Akan terkirim otomatis saat ada sinyal.')),
              ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('NOTA ${b.noNota}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const Divider(),
                  BarisInfo('Tanggal', Format.tanggalJam(b.dicatatPada)),
                  BarisInfo('Petani', '${b.petaniNama} (${b.petaniKode})'),
                  BarisInfo('Desa', b.desa),
                  BarisInfo('Komoditas', b.komoditas),
                  if (b.grade != null) BarisInfo('Grade', 'Mutu ${b.grade}', kunci: const Key('nota-grade')),
                  BarisInfo('Berat timbangan', Format.kg(b.beratKotorKg)),
                  BarisInfo('Potongan', Format.kg(b.potonganKg)),
                  BarisInfo('Berat bersih', Format.kg(b.beratBersihKg)),
                  BarisInfo('Harga per kg', '${Format.rupiah(b.hargaPerKg)}${b.hargaId != null ? ' (tabel harga)' : ''}'),
                  BarisInfo('Total', Format.rupiah(b.totalRp), tebal: true),
                  if (b.noNotaKertas != null) BarisInfo('Nota kertas', b.noNotaKertas!),
                  BarisInfo('Dicatat oleh', b.dicatatOlehKode),
                  const Divider(),
                  BarisInfo('Status', b.status.label, tebal: true),
                  if (b.beratTerimaKg != null) BarisInfo('Berat di gudang', Format.kg(b.beratTerimaKg!)),
                  if (b.gradeGudang != null)
                    BarisInfo('Grade cek gudang', b.gradeBerbeda ? 'Mutu ${b.gradeGudang} (BERBEDA dari agen)' : 'Mutu ${b.gradeGudang} (sama)'),
                  if (b.alasanBatal != null) BarisInfo('Alasan batal', b.alasanBatal!),
                  BarisInfo('Terkirim ke server', b.tersinkron ? 'Ya' : 'Belum'),
                  BarisInfo('Slip ke petani', labelSlip(b.statusSlip), kunci: const Key('nota-slip')),
                  BarisInfo('Pembayaran', b.statusBayar.label, tebal: true, kunci: const Key('nota-bayar')),
                  if (b.tanggalDibayar != null) BarisInfo('Dana masuk', Format.tanggal(b.tanggalDibayar!)),
                  if (b.fotoSampelId != null) ...[
                    const SizedBox(height: 8),
                    const Text('Foto sampel'),
                    const SizedBox(height: 4),
                    FotoNR(b.fotoSampelId, ukuran: 140),
                  ],
                ]),
              ),
            ),
            const SizedBox(height: 12),
            if (baru)
              FilledButton.icon(
                key: const Key('tombol-catat-lagi'),
                onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => const LayarCatatPembelian())),
                icon: const Icon(Icons.add),
                label: const Text('Catat pembelian lagi'),
              ),
            if (bolehBatal) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const Key('tombol-batal'),
                style: OutlinedButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
                onPressed: () => _batalkan(context, ref, b),
                icon: const Icon(Icons.cancel_outlined),
                label: const Text('Batalkan pembelian'),
              ),
            ],
          ]);
        },
      ),
    );
  }

  Future<void> _batalkan(BuildContext context, WidgetRef ref, Pembelian b) async {
    final alasan = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Batalkan pembelian?'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Pembatalan tercatat dan tidak bisa dihapus. Jika ada kesalahan, catat ulang pembelian yang benar.'),
          const SizedBox(height: 12),
          TextField(key: const Key('isian-alasan'), controller: alasan, decoration: const InputDecoration(labelText: 'Alasan pembatalan')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Tidak')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Batalkan')),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(repoPembelianProvider).batalkan(b.id, alasan.text);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (context.mounted) tampilkanPesan(context, 'Pembelian dibatalkan.');
    } catch (e) {
      if (context.mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }
}
