import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../../../app/penyedia.dart';
import '../../../app/token.dart';
import '../../../app/widget_umum.dart';
import '../../../core/galat.dart';

/// Use case: UC-01 (Rancangan Sistem Bab 6).
class LayarMasuk extends ConsumerStatefulWidget {
  const LayarMasuk({super.key});
  @override
  ConsumerState<LayarMasuk> createState() => _LayarMasukState();
}

class _LayarMasukState extends ConsumerState<LayarMasuk> {
  final _kode = TextEditingController();
  final _pin = TextEditingController();
  bool _proses = false;
  String? _galat;

  @override
  void dispose() {
    _kode.dispose();
    _pin.dispose();
    super.dispose();
  }

  Future<void> _masuk() => _masukDengan(_kode.text, _pin.text);

  Future<void> _masukDengan(String kode, String pin) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _proses = true;
      _galat = null;
    });
    try {
      await ref.read(sesiProvider.notifier).masuk(kode, pin);
      // Tarik data acuan dan data kecamatan segera setelah masuk.
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
    } on GalatPengguna catch (e) {
      setState(() => _galat = e.pesan);
    } catch (e) {
      setState(() => _galat = pesanGalat(e));
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final demo = ref.watch(akunDemoProvider).valueOrNull ?? const [];
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            // Latar logo sama dengan warna ini, jadi gambarnya menyatu.
            Container(
              color: Warna.cokelat,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Transform.translate(
                      offset: const Offset(-48, 0),
                      child: Image.asset('assets/logo/logo.png', key: const Key('logo'), width: 190, height: 190, semanticLabel: 'Logo NusaRempah'),
                    ),
                    const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('NusaRempah', style: TextStyle(fontSize: 42, height: 1.1, fontWeight: FontWeight.w700, color: Warna.krem)),
                    ),
                    const SizedBox(height: 4),
                    const Text('Koperasi NusaRempah', style: TextStyle(fontSize: 18, color: Warna.krem)),
                  ]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (demo.isNotEmpty) ...[
                  Text('Masuk cepat (demo)', style: t.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  for (var i = 0; i < demo.length; i += 2) ...[
                    if (i > 0) const SizedBox(height: 10),
                    Row(children: [
                      for (final (n, a) in demo.skip(i).take(2).indexed) ...[
                        if (n > 0) const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            key: Key('demo-${a.peran.kode}'),
                            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14)),
                            onPressed: _proses ? null : () => _masukDengan(a.kode, a.pin),
                            icon: Icon(_ikonPeran(a.peran)),
                            label: FittedBox(fit: BoxFit.scaleDown, child: Text(_namaPeran(a.peran))),
                          ),
                        ),
                      ],
                    ]),
                  ],
                  const SizedBox(height: 28),
                  Text('Masuk dengan akun', style: t.textTheme.titleMedium),
                  const SizedBox(height: 14),
                ],
                TextField(
                  key: const Key('isian-kode'),
                  controller: _kode,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(labelText: 'Kode pengguna', prefixIcon: Icon(Icons.badge_outlined)),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),
                TextField(
                  key: const Key('isian-pin'),
                  controller: _pin,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(labelText: 'PIN (6 angka)', counterText: '', prefixIcon: Icon(Icons.lock_outline)),
                  onSubmitted: (_) => _masuk(),
                ),
                const SizedBox(height: 16),
                if (_galat != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_galat!, key: const Key('pesan-galat'), style: TextStyle(color: t.colorScheme.error, fontSize: 16)),
                  ),
                FilledButton.icon(
                  key: const Key('tombol-masuk'),
                  onPressed: _proses ? null : _masuk,
                  icon: _proses ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.login),
                  label: const Text('Masuk'),
                ),
                const SizedBox(height: 16),
                Text(
                  'Tanpa sinyal tetap bisa masuk jika ponsel ini pernah dipakai masuk dengan sinyal dalam 14 hari terakhir.',
                  style: t.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  key: const Key('atur-server'),
                  onPressed: _proses ? null : () => showDialog<void>(context: context, builder: (_) => const DialogServer()),
                  icon: const Icon(Icons.dns_outlined, size: 18),
                  label: Text(
                    ref.watch(urlServerProvider).isEmpty ? 'Server: belum diatur' : 'Server: ${ref.watch(urlServerProvider)}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

String _namaPeran(Peran p) => switch (p) {
      Peran.agen => 'Agen',
      Peran.gudang => 'Gudang',
      Peran.keuangan => 'Keuangan',
      Peran.pengurus => 'Pengurus',
    };

IconData _ikonPeran(Peran p) => switch (p) {
      Peran.agen => Icons.add_shopping_cart,
      Peran.gudang => Icons.warehouse_outlined,
      Peran.keuangan => Icons.payments_outlined,
      Peran.pengurus => Icons.dashboard_outlined,
    };

/// Mengatur alamat server (demo dengan laptop lewat hotspot atau tunnel).
class DialogServer extends ConsumerStatefulWidget {
  const DialogServer({super.key});
  @override
  ConsumerState<DialogServer> createState() => _DialogServerState();
}

class _DialogServerState extends ConsumerState<DialogServer> {
  late final _isian = TextEditingController(text: ref.read(urlServerProvider));
  bool _proses = false;
  String? _status;
  bool _berhasil = false;

  @override
  void dispose() {
    _isian.dispose();
    super.dispose();
  }

  Future<void> _jalankan(Future<void> Function() aksi, String pesanBerhasil, {bool tutup = false}) async {
    setState(() {
      _proses = true;
      _status = null;
    });
    try {
      await aksi();
      if (tutup && mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesanBerhasil)));
        return;
      }
      setState(() {
        _berhasil = true;
        _status = pesanBerhasil;
      });
    } catch (e) {
      setState(() {
        _berhasil = false;
        _status = e is GalatJaringan ? 'Server tidak dapat dihubungi. Periksa alamat dan jaringan.' : pesanGalat(e);
      });
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final n = ref.read(urlServerProvider.notifier);
    return AlertDialog(
      title: const Text('Alamat server'),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TextField(
          key: const Key('isian-server'),
          controller: _isian,
          keyboardType: TextInputType.url,
          autocorrect: false,
          decoration: const InputDecoration(labelText: 'Alamat', hintText: 'http://192.168.43.10:8080'),
        ),
        const SizedBox(height: 8),
        Text('Mengganti server menghapus data di ponsel ini yang berasal dari server lama. '
            'Data yang belum terkirim harus disinkronkan dulu.', style: t.textTheme.bodySmall),
        if (_status != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(_status!,
                key: const Key('status-server'),
                style: TextStyle(color: _berhasil ? Warna.sukses : t.colorScheme.error)),
          ),
      ]),
      actions: [
        TextButton(onPressed: _proses ? null : () => Navigator.of(context).pop(), child: const Text('Batal')),
        OutlinedButton(
          key: const Key('uji-server'),
          onPressed: _proses ? null : () => _jalankan(() => n.uji(_isian.text), 'Server tersambung.'),
          child: const Text('Uji'),
        ),
        FilledButton(
          key: const Key('simpan-server'),
          onPressed: _proses ? null : () => _jalankan(() => n.ganti(_isian.text), 'Alamat server disimpan.', tutup: true),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
