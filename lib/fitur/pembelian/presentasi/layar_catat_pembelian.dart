import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../mutu/domain/mutu.dart';
import '../../mutu/presentasi/widget_mutu.dart';
import '../../petani/domain/petani.dart';
import '../../petani/presentasi/layar_daftar_petani.dart';
import '../../petani/presentasi/layar_detail_petani.dart';
import '../domain/pembelian.dart';
import 'layar_nota.dart';

/// Pencatatan pembelian (F2). Dirancang untuk ≤ 3 menit per transaksi (N5):
/// satu layar, pilihan dengan ketukan, papan angka, harga terisi otomatis
/// dari tabel harga per grade (F13) sehingga agen tidak menawar harga sendiri.
/// Grade dipilih dengan panduan foto, dan foto sampel wajib (F7, R5).
/// Lama pengisian diukur dan dikirim untuk pengukuran lapangan.
///
/// Use case: UC-03 (Rancangan Sistem Bab 6).
class LayarCatatPembelian extends ConsumerStatefulWidget {
  const LayarCatatPembelian({super.key, this.petaniAwal});
  final Petani? petaniAwal;
  @override
  ConsumerState<LayarCatatPembelian> createState() => _LayarCatatPembelianState();
}

class _LayarCatatPembelianState extends ConsumerState<LayarCatatPembelian> {
  final _stopwatch = Stopwatch()..start();
  late Petani? _petani = widget.petaniAwal;
  Komoditas? _komoditas;
  String? _lahanId;
  List<StandarGrade> _daftarGrade = const [];
  String? _grade;
  HargaGrade? _harga;
  List<int>? _foto;
  final _berat = TextEditingController();
  final _potongan = TextEditingController(text: '0');
  final _notaKertas = TextEditingController();
  GalatValidasi? _galat;
  bool _proses = false;

  @override
  void dispose() {
    for (final c in [_berat, _potongan, _notaKertas]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Lahan yang mungkin menjadi asal barang (F11): yang ditanami komoditas
  /// ini, atau semua lahan petani bila tidak ada (misalnya fuli dari kebun pala).
  List<Lahan> get _calonLahan {
    if (_petani == null || _komoditas == null) return const [];
    final semua = ref.read(lahanPetaniProvider(_petani!.id)).valueOrNull ?? const <Lahan>[];
    final cocok = semua.where((l) => l.komoditas == _komoditas!.id).toList();
    return cocok.isEmpty ? semua : cocok;
  }

  /// Terpilih sendiri bila hanya ada satu kemungkinan.
  String? get _lahanTerpilih {
    final calon = _calonLahan;
    return calon.length == 1 ? calon.single.id : calon.where((l) => l.id == _lahanId).firstOrNull?.id;
  }

  DraftPembelian _draft() => DraftPembelian(
        petaniId: _petani?.id,
        lahanId: _lahanTerpilih,
        komoditasId: _komoditas?.id,
        beratKotorKg: Format.bacaAngka(_berat.text),
        potonganKg: Format.bacaAngka(_potongan.text) ?? 0,
        hargaPerKg: _harga?.hargaPerKg,
        hargaId: _harga?.id,
        grade: _grade,
        fotoSampel: _foto,
        noNotaKertas: _notaKertas.text,
        durasiCatat: _stopwatch.elapsed,
      );

  Future<void> _pilihKomoditas(Komoditas k) async {
    final grade = await ref.read(repoMutuProvider).gradeKomoditas(k.id);
    if (!mounted) return;
    setState(() {
      _komoditas = k;
      _lahanId = null;
      _daftarGrade = grade;
      _grade = null;
      _harga = null;
    });
  }

  Future<void> _pilihGrade(String g) async {
    setState(() => _grade = g);
    final h = await ref.read(repoMutuProvider).hargaBerlaku(_komoditas!.id, g);
    if (mounted && _grade == g) setState(() => _harga = h);
  }

  Future<void> _ambilFoto() async {
    try {
      final f = await ref.read(pengambilFotoProvider).ambil();
      if (f != null && mounted) setState(() => _foto = f);
    } catch (e) {
      if (mounted) tampilkanPesan(context, 'Kamera tidak bisa dibuka. Periksa izin kamera.', galat: true);
    }
  }

  Future<void> _pilihPetani() async {
    final p = await Navigator.of(context).push<Petani>(MaterialPageRoute(builder: (_) => const LayarDaftarPetani(pilih: true)));
    if (p != null) {
      setState(() {
        _petani = p;
        _lahanId = null;
      });
    }
  }

  Future<void> _simpan() async {
    final draft = _draft();
    setState(() => _galat = null);
    try {
      draft.validasi(_komoditas);
      if (draft.lahanId == null && _calonLahan.isNotEmpty) throw const GalatValidasi('Pilih lahan asal barang.', kolom: 'lahan');
    } on GalatValidasi catch (e) {
      setState(() => _galat = e);
      // Pilihan lahan ada di atas layar, jadi pesannya bisa tidak terlihat.
      if (e.kolom == 'lahan') tampilkanPesan(context, e.pesan, galat: true);
      return;
    }
    final repo = ref.read(repoPembelianProvider);
    setState(() => _proses = true);
    try {
      final ganda = await repo.cekGanda(draft);
      if (ganda != null && mounted) {
        final lanjut = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: const Text('Mungkin tercatat dua kali'),
            content: Text('Pembelian ${ganda.pembelian.noNota} dengan petani, komoditas, dan berat yang sama baru saja dicatat. Tetap simpan?'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Jangan simpan')),
              FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Tetap simpan')),
            ],
          ),
        );
        if (lanjut != true) return;
      }
      final b = await repo.catat(draft);
      ref.read(pengendaliSinkronProvider.notifier).sinkronkan();
      if (mounted) Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => LayarNota(pembelianId: b.id, baru: true)));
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
    final komoditas = ref.watch(daftarKomoditasProvider);
    final lahan = _petani == null ? null : ref.watch(lahanPetaniProvider(_petani!.id)).valueOrNull;
    final t = Theme.of(context);
    String? g(String k) => _galat?.kolom == k ? _galat!.pesan : null;
    final d = _draft();
    return Scaffold(
      appBar: AppBar(title: const Text('Catat Pembelian')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('1. Petani', style: t.textTheme.titleMedium),
        const SizedBox(height: 6),
        Card(
          color: g('petani') != null ? t.colorScheme.errorContainer : null,
          child: ListTile(
            key: const Key('pilih-petani'),
            leading: const Icon(Icons.person_search, size: 32),
            title: Text(_petani?.nama ?? 'Ketuk untuk memilih petani', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            subtitle: Text(_petani == null ? (g('petani') ?? 'Cari nama atau daftarkan petani baru') : '${_petani!.kode}, ${_petani!.desa}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _pilihPetani,
          ),
        ),
        const SizedBox(height: 16),
        Text('2. Komoditas', style: t.textTheme.titleMedium),
        const SizedBox(height: 6),
        komoditas.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(pesanGalat(e)),
          data: (l) => l.isEmpty
              ? const Text('Data komoditas belum ada. Sinkronkan dulu saat ada sinyal.')
              : Wrap(spacing: 10, runSpacing: 8, children: [
                  for (final k in l)
                    ChoiceChip(key: Key('komoditas-${k.id}'), label: Text(k.nama), selected: _komoditas?.id == k.id, onSelected: (_) => _pilihKomoditas(k)),
                ]),
        ),
        if (g('komoditas') != null) Text(g('komoditas')!, style: TextStyle(color: t.colorScheme.error)),
        if (_komoditas != null && lahan != null) ...[
          const SizedBox(height: 12),
          if (lahan.isEmpty)
            Row(children: [
              const Expanded(child: Text('Lahan petani ini belum dicatat.')),
              TextButton(key: const Key('tambah-lahan'), onPressed: () => tampilkanFormLahan(context, ref, _petani!), child: const Text('Tambah lahan')),
            ])
          else ...[
            const Text('Lahan asal'),
            const SizedBox(height: 6),
            Wrap(spacing: 10, runSpacing: 8, children: [
              for (final l in _calonLahan)
                ChoiceChip(
                  key: Key('lahan-${l.id}'),
                  label: Text('${l.nama}, ${Format.angkaIsian(l.luasHa)} ha'),
                  selected: _lahanTerpilih == l.id,
                  onSelected: (_) => setState(() => _lahanId = l.id),
                ),
            ]),
            if (g('lahan') != null) Text(g('lahan')!, style: TextStyle(color: t.colorScheme.error)),
          ],
        ],
        if (_komoditas != null) ...[
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: Text('3. Grade dan foto sampel', style: t.textTheme.titleMedium)),
            TextButton.icon(
              key: const Key('tombol-panduan'),
              onPressed: _daftarGrade.isEmpty ? null : () => tampilkanPanduanGrade(context, _daftarGrade, _komoditas!.nama),
              icon: const Icon(Icons.menu_book_outlined),
              label: const Text('Panduan'),
            ),
          ]),
          const SizedBox(height: 6),
          if (_daftarGrade.isEmpty)
            const Text('Standar grading belum ada di ponsel. Sinkronkan dulu saat ada sinyal.')
          else
            PemilihGrade(grade: _daftarGrade, terpilih: _grade, onPilih: _pilihGrade),
          if (g('grade') != null) Text(g('grade')!, style: TextStyle(color: t.colorScheme.error)),
          if (_grade != null) const SizedBox(height: 10),
          if (_grade != null) Card(
            color: g('foto') != null ? t.colorScheme.errorContainer : null,
            child: ListTile(
              key: const Key('tombol-foto-sampel'),
              contentPadding: const EdgeInsets.all(8),
              leading: _foto == null ? const Icon(Icons.photo_camera_outlined, size: 40) : FotoNR(null, isi: _foto, ukuran: 56),
              title: Text(_foto == null ? 'Ambil foto sampel' : 'Foto sampel tersimpan', style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(g('foto') ?? (_foto == null ? 'Wajib: foto segenggam rempah dari karung' : 'Ketuk untuk mengambil ulang')),
              onTap: _ambilFoto,
            ),
          ),
        ],
        // Timbangan dan nota baru muncul setelah grade dipilih.
        if (_grade != null) ...[
        const SizedBox(height: 16),
        Text('4. Timbangan', style: t.textTheme.titleMedium),
        const SizedBox(height: 8),
        IsianAngka(kunci: const Key('isian-berat'), controller: _berat, label: 'Berat timbangan', akhiran: 'kg', besar: true, galat: g('berat'), onChanged: (_) => setState(() {})),
        const SizedBox(height: 12),
        IsianAngka(
            kunci: const Key('isian-potongan'), controller: _potongan, label: 'Potongan (karung, air)', akhiran: 'kg', galat: g('potongan'), onChanged: (_) => setState(() {})),
        const SizedBox(height: 12),
        NotaTimbang(
          baris: [
            BarisNota('Berat bersih', Format.kg(d.beratBersihKg)),
            BarisNota(
              'Harga per kg',
              _harga != null
                  ? Format.rupiah(_harga!.hargaPerKg)
                  : _grade == null
                      ? 'Pilih grade dulu'
                      : 'Belum ada di tabel harga',
              key: const Key('harga-tabel'),
            ),
            if (g('harga') != null) Text(g('harga')!, style: TextStyle(color: t.colorScheme.error)),
          ],
          labelTotal: 'Total dibayar',
          total: Format.rupiah(d.totalRp),
        ),
        const SizedBox(height: 12),
        Rincian('Tambah nomor nota kertas', [
          TextField(controller: _notaKertas, decoration: const InputDecoration(labelText: 'No. nota kertas (opsional)')),
        ]),
        const SizedBox(height: 8),
        FilledButton.icon(
          key: const Key('tombol-simpan-pembelian'),
          onPressed: _proses ? null : _simpan,
          icon: const Icon(Icons.check),
          label: const Text('Simpan Pembelian'),
        ),
        ],
      ]),
    );
  }
}
