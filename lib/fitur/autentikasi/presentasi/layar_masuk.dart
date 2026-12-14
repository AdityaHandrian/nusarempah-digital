import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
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

  Future<void> _masuk() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _proses = true;
      _galat = null;
    });
    try {
      await ref.read(sesiProvider.notifier).masuk(_kode.text, _pin.text);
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
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Center(child: Image.asset('assets/logo/logo.png', key: const Key('logo'), width: 96, height: 96, semanticLabel: 'Logo NusaRempah')),
                const SizedBox(height: 8),
                Text('NusaRempah', textAlign: TextAlign.center, style: t.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                Text('Koperasi NusaRempah', textAlign: TextAlign.center, style: t.textTheme.titleMedium),
                const SizedBox(height: 32),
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
                  decoration: const InputDecoration(labelText: 'PIN (6 angka)', prefixIcon: Icon(Icons.lock_outline)),
                  onSubmitted: (_) => _masuk(),
                ),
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
                  textAlign: TextAlign.center,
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
          ),
        ),
      ),
    );
  }
}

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
                style: TextStyle(color: _berhasil ? t.colorScheme.primary : t.colorScheme.error)),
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
