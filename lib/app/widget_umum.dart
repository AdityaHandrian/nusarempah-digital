import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/format.dart';
import '../core/galat.dart';
import '../core/konfigurasi.dart';
import 'penyedia.dart';
import 'token.dart';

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

/// Baris menu: ikon, nama, dan panah. Seluruh baris bisa diketuk (N7).
class TombolMenu extends StatelessWidget {
  const TombolMenu({super.key, required this.ikon, required this.label, required this.onTap});
  final IconData ikon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 54),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(children: [
              Icon(ikon, size: 26, color: Warna.cokelat),
              const SizedBox(width: 16),
              Expanded(child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, height: 1.2))),
              const Icon(Icons.chevron_right, color: Warna.garisIsian),
            ]),
          ),
        ),
      );
}

/// Tugas utama peran, satu per beranda: paling besar dan paling atas.
class TombolUtama extends StatelessWidget {
  const TombolUtama({super.key, required this.ikon, required this.label, required this.onTap});
  final IconData ikon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Warna.krem,
        borderRadius: BorderRadius.circular(Sudut.besar),
        child: InkWell(
          borderRadius: BorderRadius.circular(Sudut.besar),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Row(children: [
              Icon(ikon, size: 40, color: Warna.cokelat),
              const SizedBox(width: 16),
              Expanded(
                child: Text(label, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, height: 1.15, color: Warna.cokelatTua)),
              ),
              const Icon(Icons.arrow_forward, size: 28, color: Warna.cokelat),
            ]),
          ),
        ),
      );
}

enum NadaStatus {
  baik(Warna.sukses, Warna.suksesLembut, Icons.check_circle),
  waspada(Warna.peringatan, Warna.peringatanLembut, Icons.trending_up),
  buruk(Warna.bahaya, Warna.bahayaLembut, Icons.warning_amber),
  netral(Warna.tintaRedup, Warna.panel, Icons.help_outline);

  const NadaStatus(this.warna, this.latar, this.ikon);
  final Color warna;
  final Color latar;
  final IconData ikon;
}

/// Status selalu ikon dan kata, tidak pernah warna saja (N7).
class LabelStatus extends StatelessWidget {
  const LabelStatus(this.label, this.nada, {super.key});
  final String label;
  final NadaStatus nada;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(8, 4, 10, 4),
        decoration: BoxDecoration(color: nada.latar, borderRadius: BorderRadius.circular(Sudut.kecil)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(nada.ikon, size: 18, color: nada.warna),
          const SizedBox(width: 6),
          Flexible(child: Text(label, style: TextStyle(fontSize: 15, height: 1.2, fontWeight: FontWeight.w600, color: nada.warna))),
        ]),
      );
}

/// Nota timbang: berat x harga = total. Dipakai saat mencatat (angkanya
/// berubah selagi diketik) dan di nota, jadi agen dan petani melihat hitungan
/// yang sama.
class NotaTimbang extends StatelessWidget {
  const NotaTimbang({super.key, this.kepala, required this.baris, required this.labelTotal, required this.total, this.kaki});
  final Widget? kepala;
  final List<Widget> baris;
  final String labelTotal;
  final String total;
  final Widget? kaki;

  @override
  Widget build(BuildContext context) => ClipPath(
        clipper: const _TepiSobek(),
        child: Container(
          color: Warna.krem,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (kepala != null) ...[kepala!, const Divider(color: Warna.garisIsian)],
            ...baris,
            const Divider(color: Warna.garisIsian),
            Text(labelTotal, style: const TextStyle(fontSize: 16, color: Warna.tintaRedup)),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(total,
                  style: const TextStyle(fontSize: 40, height: 1.15, fontWeight: FontWeight.w700, color: Warna.cokelatTua, fontFeatures: angkaTabel)),
            ),
            if (kaki != null) ...[const SizedBox(height: 8), kaki!],
          ]),
        ),
      );
}

/// Tepi bawah bergerigi seperti kertas nota yang disobek.
class _TepiSobek extends CustomClipper<Path> {
  const _TepiSobek();
  @override
  Path getClip(Size size) {
    const tinggi = 8.0;
    final n = (size.width / 14).round().clamp(1, 1000);
    final l = size.width / n;
    final p = Path()
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - tinggi);
    for (var i = n; i > 0; i--) {
      p
        ..lineTo(l * (i - 0.5), size.height)
        ..lineTo(l * (i - 1), size.height - tinggi);
    }
    return p..close();
  }

  @override
  bool shouldReclip(_TepiSobek oldClipper) => false;
}

/// Baris nota: label di kiri, angka rata kanan.
class BarisNota extends StatelessWidget {
  const BarisNota(this.label, this.nilai, {super.key});
  final String label;
  final String nilai;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 16, color: Warna.tintaRedup)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(nilai, textAlign: TextAlign.end, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, fontFeatures: angkaTabel)),
          ),
        ]),
      );
}

/// Rincian yang tidak dibutuhkan setiap kali; terbuka bila diketuk.
class Rincian extends StatelessWidget {
  const Rincian(this.judul, this.isi, {super.key});
  final String judul;
  final List<Widget> isi;
  @override
  Widget build(BuildContext context) => ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(top: 4, bottom: 12),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        title: Text(judul, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Warna.cokelat)),
        children: isi,
      );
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
          Expanded(child: Text(nilai, style: TextStyle(fontWeight: tebal ? FontWeight.bold : FontWeight.w500, fontSize: tebal ? 18 : null, fontFeatures: angkaTabel))),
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
      warna = Warna.suksesLembut;
    } else {
      judul = '${status.menunggu} data belum terkirim';
      ikon = Icons.cloud_upload_outlined;
      warna = terlambat ? s.errorContainer : Warna.peringatanLembut;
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
    // Semua aman: cukup satu baris tenang. Kartu besar hanya bila perlu tindakan.
    if (!keadaan.berjalan && status != null && status.menunggu == 0 && terakhir != null && sub.length == 1) {
      return InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(children: [
            const SizedBox(width: 4),
            const Icon(Icons.cloud_done_outlined, color: Warna.sukses, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text('Semua terkirim, ${Format.tanggalJam(terakhir)}', style: const TextStyle(fontSize: 16, color: Warna.tintaRedup)),
            ),
          ]),
        ),
      );
    }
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
        style: TextStyle(fontFeatures: angkaTabel, fontSize: besar ? 30 : 18, fontWeight: besar ? FontWeight.bold : null),
        decoration: InputDecoration(labelText: label, suffixText: akhiran, errorText: galat),
        onChanged: onChanged,
      );
}
