import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/token.dart';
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
                color: Warna.suksesLembut,
                child: ListTile(
                  leading: Icon(Icons.check_circle, color: Warna.sukses, size: 32),
                  title: Text('Tersimpan di ponsel. Akan terkirim otomatis saat ada sinyal.'),
                ),
              ),
            if (baru) const SizedBox(height: 8),
            NotaTimbang(
              kepala: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(b.petaniNama, style: Theme.of(context).textTheme.headlineSmall),
                Text(Format.tanggalJam(b.dicatatPada), style: const TextStyle(color: Warna.tintaRedup)),
              ]),
              baris: [
                BarisNota('Barang', '${b.komoditas}${b.grade == null ? '' : ', mutu ${b.grade}'}', key: const Key('nota-grade')),
                if (b.potonganKg > 0) ...[
                  BarisNota('Berat timbangan', Format.kg(b.beratKotorKg)),
                  BarisNota('Potongan', Format.kg(b.potonganKg)),
                ],
                BarisNota('Berat bersih', Format.kg(b.beratBersihKg)),
                BarisNota('Harga per kg', Format.rupiah(b.hargaPerKg)),
              ],
              labelTotal: 'Total',
              total: Format.rupiah(b.totalRp),
            ),
            const SizedBox(height: 16),
            BarisInfo('Status', b.status.label, tebal: true),
            BarisInfo('Pembayaran', b.statusBayar.label, tebal: true, kunci: const Key('nota-bayar')),
            if (b.alasanBatal != null) BarisInfo('Alasan batal', b.alasanBatal!),
            if (b.gradeGudang != null && b.gradeBerbeda) BarisInfo('Grade cek gudang', 'Mutu ${b.gradeGudang} (berbeda dari agen)', tebal: true),
            const SizedBox(height: 4),
            Rincian('Rincian nota', [
              BarisInfo('Nomor nota', b.noNota),
              BarisInfo('Petani', '${b.petaniKode}, ${b.desa}'),
              BarisInfo('Dicatat oleh', b.dicatatOlehKode),
              if (b.noNotaKertas != null) BarisInfo('Nota kertas', b.noNotaKertas!),
              if (b.hargaId != null) const BarisInfo('Sumber harga', 'Tabel harga'),
              if (b.beratTerimaKg != null) BarisInfo('Berat di gudang', Format.kg(b.beratTerimaKg!)),
              if (b.gradeGudang != null && !b.gradeBerbeda) BarisInfo('Grade cek gudang', 'Mutu ${b.gradeGudang} (sama)'),
              if (b.tanggalDibayar != null) BarisInfo('Dana masuk', Format.tanggal(b.tanggalDibayar!)),
              BarisInfo('Terkirim ke server', b.tersinkron ? 'Ya' : 'Belum'),
              BarisInfo('Slip ke petani', labelSlip(b.statusSlip), kunci: const Key('nota-slip')),
              if (b.fotoSampelId != null) ...[
                const SizedBox(height: 8),
                const Text('Foto sampel', style: TextStyle(color: Warna.tintaRedup)),
                const SizedBox(height: 6),
                Align(alignment: Alignment.centerLeft, child: FotoNR(b.fotoSampelId, ukuran: 140)),
              ],
            ]),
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
