import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/galat.dart';
import '../domain/petani.dart';

/// Ringkasan kebijakan data yang dibacakan kepada petani sebelum registrasi
/// (Soal 3d). Teks resmi ditetapkan project board (deliverable L).
const ringkasanKebijakanData =
    'Data petani hanya dipakai koperasi untuk pencatatan pembelian, pembayaran, dan ketertelusuran. '
    'Data produksi tidak dipakai untuk menentukan harga perorangan; harga hanya berdasarkan grade dan harga acuan yang diumumkan. '
    'Data pribadi tidak dibagikan ke pembeli. Petani dapat meminta melihat data dan riwayat transaksinya.';

/// Use case: UC-02 (Rancangan Sistem Bab 6).
class LayarFormPetani extends ConsumerStatefulWidget {
  const LayarFormPetani({super.key, this.petani});
  final Petani? petani;
  @override
  ConsumerState<LayarFormPetani> createState() => _LayarFormPetaniState();
}

class _LayarFormPetaniState extends ConsumerState<LayarFormPetani> {
  late final _nama = TextEditingController(text: widget.petani?.nama);
  late final _desa = TextEditingController(text: widget.petani?.desa);
  late final _kelompok = TextEditingController(text: widget.petani?.kelompokTani);
  late final _nik = TextEditingController(text: widget.petani?.nik);
  late final _telp = TextEditingController(text: widget.petani?.telepon);
  late final _rekening = TextEditingController(text: widget.petani?.noRekening);
  late final _namaRekening = TextEditingController(text: widget.petani?.namaRekening);
  late String? _bank = widget.petani?.bank;

  /// Pilihan bank umum di wilayah pilot; "Lainnya" untuk bank lain.
  static const daftarBank = ['BRI', 'BNI', 'Mandiri', 'BPD', 'BSI', 'Lainnya'];
  late bool _setuju = widget.petani?.persetujuanData ?? false;
  GalatValidasi? _galat;
  bool _proses = false;

  @override
  void dispose() {
    for (final c in [_nama, _desa, _kelompok, _nik, _telp, _rekening, _namaRekening]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _g(String kolom) => _galat?.kolom == kolom ? _galat!.pesan : null;

  Future<void> _simpan() async {
    final draft = DraftPetani(
      id: widget.petani?.id,
      nama: _nama.text,
      desa: _desa.text,
      kelompokTani: _kelompok.text,
      nik: _nik.text,
      telepon: _telp.text,
      bank: _bank,
      noRekening: _rekening.text,
      namaRekening: _namaRekening.text,
      persetujuanData: _setuju,
    );
    setState(() => _galat = null);
    try {
      draft.validasi();
    } on GalatValidasi catch (e) {
      setState(() => _galat = e);
      return;
    }
    final repo = ref.read(repoPetaniProvider);
    setState(() => _proses = true);
    try {
      final ganda = await repo.cariGanda(draft);
      if (ganda.isNotEmpty && mounted) {
        final lanjut = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: const Text('Mungkin sudah terdaftar'),
            content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Petani berikut mirip:'),
              const SizedBox(height: 8),
              for (final g in ganda) Text('• ${g.petani.nama} (${g.petani.kode}, ${g.petani.desa}): ${g.alasan}'),
              const SizedBox(height: 8),
              const Text('Tetap simpan sebagai petani berbeda?'),
            ]),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Periksa lagi')),
              FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Tetap simpan')),
            ],
          ),
        );
        if (lanjut != true) return;
      }
      final p = await repo.simpan(draft);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (mounted) {
        tampilkanPesan(context, 'Petani ${p.nama} tersimpan (${p.kode}).');
        Navigator.of(context).pop(p);
      }
    } on GalatValidasi catch (e) {
      setState(() => _galat = e);
    } catch (e) {
      if (mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const jarak = SizedBox(height: 14);
    return Scaffold(
      appBar: AppBar(title: Text(widget.petani == null ? 'Daftarkan Petani' : 'Ubah Data Petani')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(
            key: const Key('isian-nama'),
            controller: _nama,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: 'Nama petani *', errorText: _g('nama'))),
        jarak,
        TextField(
            key: const Key('isian-desa'),
            controller: _desa,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: 'Desa *', errorText: _g('desa'))),
        jarak,
        TextField(controller: _kelompok, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Kelompok tani')),
        jarak,
        TextField(
          controller: _telp,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(labelText: 'Nomor HP (untuk slip transaksi)', errorText: _g('telepon')),
        ),
        jarak,
        Text('Rekening untuk pembayaran (boleh menyusul)', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          key: const Key('pilih-bank'),
          initialValue: daftarBank.contains(_bank) ? _bank : null,
          decoration: InputDecoration(labelText: 'Bank', errorText: _g('bank')),
          items: [for (final b in daftarBank) DropdownMenuItem(value: b, child: Text(b))],
          onChanged: (v) => setState(() => _bank = v),
        ),
        jarak,
        TextField(
          key: const Key('isian-rekening'),
          controller: _rekening,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(labelText: 'Nomor rekening', errorText: _g('rekening')),
        ),
        jarak,
        TextField(
          controller: _namaRekening,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Nama pemilik rekening (jika beda dengan nama petani)'),
        ),
        jarak,
        TextField(
          controller: _nik,
          keyboardType: TextInputType.number,
          maxLength: 16,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(labelText: 'NIK (boleh dikosongkan)', errorText: _g('nik')),
        ),
        Card(
          color: _g('persetujuan') != null ? Theme.of(context).colorScheme.errorContainer : null,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Kebijakan data petani', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 6),
              const Text(ringkasanKebijakanData),
              CheckboxListTile(
                key: const Key('isian-setuju'),
                contentPadding: EdgeInsets.zero,
                value: _setuju,
                onChanged: (v) => setState(() => _setuju = v ?? false),
                title: const Text('Sudah dijelaskan kepada petani dan petani setuju'),
                subtitle: _g('persetujuan') == null ? null : Text(_g('persetujuan')!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          key: const Key('tombol-simpan-petani'),
          onPressed: _proses ? null : _simpan,
          icon: const Icon(Icons.save_outlined),
          label: const Text('Simpan'),
        ),
      ]),
    );
  }
}
