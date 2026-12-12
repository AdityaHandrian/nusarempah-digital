import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/format.dart';
import '../core/galat.dart';
import '../core/konfigurasi.dart';
import 'penyedia.dart';

/// Pesan kesalahan yang dimengerti pengguna (N7). Kesalahan tak terduga
/// tidak menampilkan detail teknis.
String pesanGalat(Object e) => e is GalatPengguna ? e.pesan : 'Terjadi kesalahan. Coba lagi.';

void tampilkanPesan(BuildContext context, String pesan, {bool galat = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(pesan, style: const TextStyle(fontSize: 16)),
      backgroundColor: galat ? Theme.of(context).colorScheme.error : null,
      behavior: SnackBarBehavior.floating,
    ));
}

/// Tombol menu besar dengan ikon dan label (N7).
class TombolMenu extends StatelessWidget {
  const TombolMenu({super.key, required this.ikon, required this.label, required this.onTap, this.warna});
  final IconData ikon;
  final String label;
  final VoidCallback onTap;
  final Color? warna;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Material(
      color: warna ?? s.primaryContainer,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(ikon, size: 40, color: s.onPrimaryContainer),
            const SizedBox(height: 6),
            Flexible(
              child: Text(label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: s.onPrimaryContainer, height: 1.15)),
            ),
          ]),
        ),
      ),
    );
  }
}

class Kosong extends StatelessWidget {
  const Kosong(this.pesan, {super.key, this.ikon = Icons.inbox_outlined});
  final String pesan;
  final IconData ikon;
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(ikon, size: 56, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 12),
            Text(pesan, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
          ]),
        ),
      );
}

/// Baris label–nilai untuk layar detail dan nota.
class BarisInfo extends StatelessWidget {
  const BarisInfo(this.label, this.nilai, {super.key, this.tebal = false, this.kunci});
  final String label;
  final String nilai;
  final bool tebal;
  final Key? kunci;
  @override
  Widget build(BuildContext context) => Padding(
        key: kunci,
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 140, child: Text(label, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant))),
          Expanded(child: Text(nilai, style: TextStyle(fontWeight: tebal ? FontWeight.bold : FontWeight.w500, fontSize: tebal ? 18 : null))),
        ]),
      );
}

/// Ringkasan status sinkron yang selalu terlihat (N2).
class KartuStatusSinkron extends ConsumerWidget {
  const KartuStatusSinkron({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(statusAntreanProvider).valueOrNull;
    final keadaan = ref.watch(pengendaliSinkronProvider);
    final s = Theme.of(context).colorScheme;
    final sekarang = ref.watch(jamProvider)();
    final terlambat = status?.terlambat(sekarang, Konfigurasi.batasTertunda) ?? false;
    final String judul;
    final IconData ikon;
    Color warna;
    if (keadaan.berjalan) {
      judul = 'Sedang sinkron...';
      ikon = Icons.sync;
      warna = s.secondaryContainer;
    } else if (status == null || status.menunggu == 0) {
      judul = 'Semua data sudah terkirim';
      ikon = Icons.cloud_done_outlined;
      warna = const Color(0xFFDDF2DD);
    } else {
      judul = '${status.menunggu} data belum terkirim';
      ikon = Icons.cloud_upload_outlined;
      warna = terlambat ? s.errorContainer : const Color(0xFFFFF1CC);
    }
    // Token ditolak server (mis. kedaluwarsa): data tetap di antrean, cukup masuk lagi.
    final sesiBerakhir = !keadaan.berjalan && keadaan.hasilTerakhir?.galat is GalatOtorisasi;
    if (sesiBerakhir) {
      return Card(
        key: const Key('kartu-sesi-berakhir'),
        color: s.errorContainer,
        child: ListTile(
          leading: const Icon(Icons.lock_clock_outlined, size: 32),
          title: const Text('Sesi berakhir', style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text([
            if ((status?.menunggu ?? 0) > 0) '${status!.menunggu} data menunggu, tetap aman di ponsel.',
            'Ketuk untuk masuk lagi, lalu sinkron.',
          ].join('\n')),
          trailing: const Icon(Icons.login),
          onTap: () => ref.read(sesiProvider.notifier).keluar(),
        ),
      );
    }
    final terakhir = status?.terakhirBerhasil;
    final sub = <String>[
      terakhir == null ? 'Belum pernah sinkron' : 'Sinkron terakhir: ${Format.tanggalJam(terakhir)}',
      if (terlambat) 'Lebih dari 24 jam belum terkirim. Cari sinyal lalu tekan Sinkron.',
      if ((status?.ditolak ?? 0) > 0) '${status!.ditolak} data ditolak server, lihat detail.',
      if (keadaan.hasilTerakhir?.galat != null && !keadaan.berjalan) keadaan.hasilTerakhir!.galat!.pesan,
    ];
    return Card(
      color: warna,
      child: ListTile(
        leading: keadaan.berjalan ? const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 3)) : Icon(ikon, size: 32),
        title: Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub.join('\n')),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

/// Bidang isian angka dengan papan angka (sedikit ketikan, N7).
class IsianAngka extends StatelessWidget {
  const IsianAngka({super.key, required this.controller, required this.label, this.akhiran, this.desimal = true, this.galat, this.onChanged, this.besar = false, this.kunci});
  final TextEditingController controller;
  final String label;
  final String? akhiran;
  final bool desimal;
  final String? galat;
  final ValueChanged<String>? onChanged;
  final bool besar;
  final Key? kunci;

  @override
  Widget build(BuildContext context) => TextField(
        key: kunci,
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(decimal: desimal),
        style: TextStyle(fontSize: besar ? 26 : 18, fontWeight: besar ? FontWeight.bold : null),
        decoration: InputDecoration(labelText: label, suffixText: akhiran, errorText: galat),
        onChanged: onChanged,
      );
}
