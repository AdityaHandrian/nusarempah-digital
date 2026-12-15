import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../../core/format.dart';
import '../../../core/galat.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../../pembelian/domain/pembelian.dart';
import '../domain/petani.dart';
import 'layar_form_petani.dart';

final _petaniProvider = FutureProvider.autoDispose.family<Petani?, String>((ref, id) => ref.watch(repoPetaniProvider).ambil(id));
/// Lahan aktif milik satu petani.
final lahanPetaniProvider = StreamProvider.autoDispose.family<List<Lahan>, String>((ref, id) => ref.watch(repoPetaniProvider).tontonLahan(id));
final _riwayatProvider =
    StreamProvider.autoDispose.family<List<Pembelian>, String>((ref, id) => ref.watch(repoPembelianProvider).tonton(petaniId: id, batas: 50));

/// Detail petani: data diri (NIK disamarkan, N9), lahan, dan riwayat
/// transaksi (kebijakan data: petani dapat melihat riwayatnya, Soal 3d).
///
/// Use case: UC-02 (Rancangan Sistem Bab 6).
class LayarDetailPetani extends ConsumerWidget {
  const LayarDetailPetani({super.key, required this.petaniId});
  final String petaniId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petani = ref.watch(_petaniProvider(petaniId));
    final boleh = HakAkses.kelolaPetani(ref.watch(sesiProvider)!.pengguna.peran);
    return petani.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Kosong(pesanGalat(e))),
      data: (p) {
        if (p == null) return const Scaffold(body: Kosong('Petani tidak ditemukan'));
        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
              title: Text(p.nama),
              actions: [
                if (boleh)
                  IconButton(
                    tooltip: 'Ubah',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () async {
                      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarFormPetani(petani: p)));
                      ref.invalidate(_petaniProvider(petaniId));
                    },
                  ),
              ],
              bottom: const TabBar(tabs: [Tab(text: 'Data & Lahan'), Tab(text: 'Riwayat Transaksi')]),
            ),
            body: TabBarView(children: [_tabData(context, ref, p, boleh), _tabRiwayat(ref)]),
          ),
        );
      },
    );
  }

  Widget _tabData(BuildContext context, WidgetRef ref, Petani p, bool boleh) {
    final lahan = ref.watch(lahanPetaniProvider(petaniId)).valueOrNull ?? const [];
    return ListView(padding: const EdgeInsets.all(16), children: [
      BarisInfo('Kode', p.kode),
      BarisInfo('Desa', p.desa),
      BarisInfo('Kecamatan', p.kecamatan),
      BarisInfo('Kelompok tani', p.kelompokTani ?? '-'),
      BarisInfo('Nomor HP', Format.samarkan(p.telepon)),
      BarisInfo('Rekening', p.punyaRekening ? '${p.bank} ${Format.samarkan(p.noRekening)}' : 'Belum ada (pembayaran tertahan)'),
      BarisInfo('NIK', Format.samarkan(p.nik)),
      BarisInfo('Persetujuan data', p.persetujuanData ? 'Setuju${p.persetujuanPada == null ? '' : ' (${Format.tanggal(p.persetujuanPada!)})'}' : 'Belum'),
      const Divider(height: 32),
      Row(children: [
        Expanded(child: Text('Lahan (${lahan.length})', style: Theme.of(context).textTheme.titleMedium)),
        if (boleh) TextButton.icon(onPressed: () => tampilkanFormLahan(context, ref, p), icon: const Icon(Icons.add), label: const Text('Tambah lahan')),
      ]),
      if (lahan.isEmpty) const Padding(padding: EdgeInsets.all(8), child: Text('Belum ada data lahan.')),
      for (final l in lahan)
        Card(
          child: ListTile(
            leading: const Icon(Icons.park_outlined),
            title: Text(l.nama),
            subtitle: Text('${l.desa}, ${Format.kg(l.luasHa).replaceAll('kg', 'ha')}, ${l.komoditas}${l.jumlahPohon == null ? '' : ', ${l.jumlahPohon} pohon'}'),
            onTap: boleh ? () => tampilkanFormLahan(context, ref, p, lahan: l) : null,
          ),
        ),
    ]);
  }

  Widget _tabRiwayat(WidgetRef ref) {
    final r = ref.watch(_riwayatProvider(petaniId));
    return r.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Kosong(pesanGalat(e)),
      data: (l) => l.isEmpty
          ? const Kosong('Belum ada transaksi.')
          : ListView(children: [
              for (final b in l)
                ListTile(
                  title: Text('${b.komoditas}, ${Format.kg(b.beratBersihKg)}, ${Format.rupiah(b.totalRp)}'),
                  subtitle: Text('${b.noNota}, ${Format.tanggalJam(b.dicatatPada)}, ${b.status.label}'),
                ),
            ]),
    );
  }
}

/// Formulir tambah atau ubah lahan, dipakai juga saat mencatat pembelian.
Future<void> tampilkanFormLahan(BuildContext context, WidgetRef ref, Petani p, {Lahan? lahan}) async {
  final komoditas = await ref.read(daftarKomoditasProvider.future);
  if (!context.mounted) return;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (c) => _FormLahan(petani: p, lahan: lahan, komoditas: komoditas),
  );
}

class _FormLahan extends ConsumerStatefulWidget {
  const _FormLahan({required this.petani, required this.komoditas, this.lahan});
  final Petani petani;
  final Lahan? lahan;
  final List<Komoditas> komoditas;
  @override
  ConsumerState<_FormLahan> createState() => _FormLahanState();
}

class _FormLahanState extends ConsumerState<_FormLahan> {
  late final _nama = TextEditingController(text: widget.lahan?.nama ?? 'Kebun ${widget.petani.desa}');
  late final _desa = TextEditingController(text: widget.lahan?.desa ?? widget.petani.desa);
  late final _luas = TextEditingController(text: widget.lahan?.luasHa.toString());
  late final _pohon = TextEditingController(text: widget.lahan?.jumlahPohon?.toString());
  late String? _komoditas = widget.lahan?.komoditas;
  GalatValidasi? _galat;

  @override
  Widget build(BuildContext context) {
    String? g(String k) => _galat?.kolom == k ? _galat!.pesan : null;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(widget.lahan == null ? 'Tambah Lahan' : 'Ubah Lahan', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          TextField(controller: _nama, decoration: InputDecoration(labelText: 'Nama/letak lahan', errorText: g('nama'))),
          const SizedBox(height: 12),
          TextField(controller: _desa, decoration: InputDecoration(labelText: 'Desa', errorText: g('desa'))),
          const SizedBox(height: 12),
          IsianAngka(controller: _luas, label: 'Luas', akhiran: 'ha', galat: g('luas')),
          const SizedBox(height: 12),
          IsianAngka(controller: _pohon, label: 'Jumlah pohon (opsional)', desimal: false, galat: g('pohon')),
          const SizedBox(height: 12),
          Wrap(spacing: 8, children: [
            for (final k in widget.komoditas)
              ChoiceChip(label: Text(k.nama), selected: _komoditas == k.id, onSelected: (_) => setState(() => _komoditas = k.id)),
          ]),
          if (g('komoditas') != null) Text(g('komoditas')!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () async {
              try {
                await ref.read(repoPetaniProvider).simpanLahan(DraftLahan(
                      id: widget.lahan?.id,
                      petaniId: widget.petani.id,
                      nama: _nama.text,
                      desa: _desa.text,
                      luasHa: Format.bacaAngka(_luas.text),
                      komoditas: _komoditas,
                      jumlahPohon: Format.bacaAngka(_pohon.text)?.round(),
                    ));
                if (context.mounted) Navigator.pop(context);
              } on GalatValidasi catch (e) {
                setState(() => _galat = e);
              } catch (e) {
                if (context.mounted) tampilkanPesan(context, pesanGalat(e), galat: true);
              }
            },
            child: const Text('Simpan lahan'),
          ),
        ]),
      ),
    );
  }
}
