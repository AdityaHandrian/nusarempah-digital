import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/galat.dart';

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
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
