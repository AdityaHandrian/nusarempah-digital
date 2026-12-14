import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../../app/penyedia.dart';
import '../../app/widget_umum.dart';
import '../../core/galat.dart';
import 'layanan_akun.dart';

final _akunProvider = FutureProvider.autoDispose((ref) => ref.watch(layananAkunProvider).daftar());

/// Akun agen dan petugas (F9). Pengurus membuat akun, mengatur ulang PIN,
/// dan menonaktifkan akun (mis. agen berhenti atau ponsel hilang, R15).
///
/// Use case: UC-09 (Rancangan Sistem Bab 6).
class LayarAkun extends ConsumerWidget {
  const LayarAkun({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final akun = ref.watch(_akunProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Akun Agen dan Petugas'), actions: [
        IconButton(tooltip: 'Muat ulang', onPressed: () => ref.invalidate(_akunProvider), icon: const Icon(Icons.refresh)),
      ]),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('tombol-akun-baru'),
        onPressed: () async {
          final ok = await showDialog<bool>(context: context, builder: (_) => const DialogAkunBaru());
          if (ok == true) ref.invalidate(_akunProvider);
        },
        icon: const Icon(Icons.person_add_alt),
        label: const Text('Akun baru'),
      ),
      body: akun.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Kosong('${pesanGalat(e)}\nPengelolaan akun butuh sinyal.', ikon: Icons.cloud_off),
        data: (l) => ListView.separated(
          padding: const EdgeInsets.only(bottom: 88),
          itemCount: l.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final a = l[i];
            return ListTile(
              key: Key('akun-${a.kode}'),
              leading: CircleAvatar(child: Text(a.kode.substring(0, 1))),
              title: Text('${a.kode} · ${a.nama}', style: TextStyle(decoration: a.aktif ? null : TextDecoration.lineThrough)),
              subtitle: Text('${a.peran.label} · ${a.kecamatan}${a.aktif ? '' : ' · NONAKTIF'}${a.terkunci ? ' · terkunci' : ''}'),
              trailing: PopupMenuButton<String>(
                key: Key('menu-akun-${a.kode}'),
                onSelected: (v) => _aksi(context, ref, a, v),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'pin', child: Text('Atur ulang PIN')),
                  if (a.peran != Peran.pengurus) PopupMenuItem(value: 'aktif', child: Text(a.aktif ? 'Nonaktifkan' : 'Aktifkan')),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _aksi(BuildContext context, WidgetRef ref, Akun a, String v) async {
    final layanan = ref.read(layananAkunProvider);
    try {
      if (v == 'pin') {
        final pin = await _mintaPin(context, 'PIN baru untuk ${a.kode}');
        if (pin == null) return;
        await layanan.gantiPin(a.kode, pin);
        if (context.mounted) tampilkanPesan(context, 'PIN ${a.kode} diganti. Sampaikan langsung kepada pemilik akun.');
      } else {
        await layanan.ubahAktif(a.kode, !a.aktif);
        if (context.mounted) tampilkanPesan(context, a.aktif ? '${a.kode} dinonaktifkan.' : '${a.kode} diaktifkan.');
      }
      ref.invalidate(_akunProvider);
    } catch (e) {
      if (context.mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    }
  }

  Future<String?> _mintaPin(BuildContext context, String judul) {
    final c = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(judul),
        content: TextField(
          controller: c,
          keyboardType: TextInputType.number,
          maxLength: 6,
          obscureText: true,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(labelText: 'PIN 6 angka'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(d, c.text), child: const Text('Simpan')),
        ],
      ),
    );
  }
}

class DialogAkunBaru extends ConsumerStatefulWidget {
  const DialogAkunBaru({super.key});
  @override
  ConsumerState<DialogAkunBaru> createState() => _DialogAkunBaruState();
}

class _DialogAkunBaruState extends ConsumerState<DialogAkunBaru> {
  final _kode = TextEditingController();
  final _nama = TextEditingController();
  final _pin = TextEditingController();
  Peran _peran = Peran.agen;
  String? _kecamatan;
  GalatPengguna? _galat;
  bool _proses = false;

  @override
  void dispose() {
    for (final c in [_kode, _nama, _pin]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
    if (_kecamatan == null) {
      setState(() => _galat = const GalatValidasi('Pilih kecamatan.', kolom: 'kecamatan'));
      return;
    }
    setState(() => _proses = true);
    try {
      await ref.read(layananAkunProvider).buat(kode: _kode.text, nama: _nama.text, peran: _peran, kecamatan: _kecamatan!, pin: _pin.text);
      if (mounted) Navigator.pop(context, true);
    } on GalatPengguna catch (e) {
      setState(() => _galat = e);
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final kecamatan = ref.watch(daftarKecamatanProvider).valueOrNull ?? const <String>[];
    String? g(String k) => _galat is GalatValidasi && (_galat! as GalatValidasi).kolom == k ? _galat!.pesan : null;
    return AlertDialog(
      title: const Text('Akun baru'),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(spacing: 8, children: [
            for (final p in [Peran.agen, Peran.gudang, Peran.keuangan])
              ChoiceChip(label: Text(p.label), selected: _peran == p, onSelected: (_) => setState(() => _peran = p)),
          ]),
          TextField(
              key: const Key('isian-kode-akun'),
              controller: _kode,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(labelText: 'Kode akun (misalnya AGN05)', errorText: g('kode'))),
          TextField(key: const Key('isian-nama-akun'), controller: _nama, textCapitalization: TextCapitalization.words, decoration: InputDecoration(labelText: 'Nama', errorText: g('nama'))),
          DropdownButtonFormField<String>(
            key: const Key('pilih-kecamatan'),
            initialValue: _kecamatan,
            decoration: InputDecoration(labelText: 'Kecamatan', errorText: g('kecamatan')),
            items: [for (final k in kecamatan) DropdownMenuItem(value: k, child: Text(k))],
            onChanged: (v) => setState(() => _kecamatan = v),
          ),
          TextField(
            key: const Key('isian-pin-akun'),
            controller: _pin,
            keyboardType: TextInputType.number,
            maxLength: 6,
            obscureText: true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: 'PIN awal 6 angka', errorText: g('pin')),
          ),
          if (_galat != null && _galat is! GalatValidasi) Text(_galat!.pesan, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
        FilledButton(key: const Key('tombol-simpan-akun'), onPressed: _proses ? null : _simpan, child: const Text('Buat')),
      ],
    );
  }
}
