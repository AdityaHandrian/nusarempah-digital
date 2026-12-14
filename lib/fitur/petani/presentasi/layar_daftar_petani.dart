import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/penyedia.dart';
import '../../../app/widget_umum.dart';
import '../../autentikasi/domain/pengguna.dart';
import '../domain/petani.dart';
import 'layar_detail_petani.dart';
import 'layar_form_petani.dart';

final _cariPetaniProvider = StateProvider.autoDispose<String>((ref) => '');
final _daftarPetaniProvider = StreamProvider.autoDispose<List<Petani>>(
    (ref) => ref.watch(repoPetaniProvider).tonton(cari: ref.watch(_cariPetaniProvider)));

/// Daftar petani. Jika [pilih] true, mengetuk petani mengembalikan petani
/// itu (dipakai saat mencatat pembelian).
///
/// Use case: UC-02 (Rancangan Sistem Bab 6).
class LayarDaftarPetani extends ConsumerWidget {
  const LayarDaftarPetani({super.key, this.pilih = false});
  final bool pilih;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daftar = ref.watch(_daftarPetaniProvider);
    final peran = ref.watch(sesiProvider)!.pengguna.peran;
    final bolehTambah = HakAkses.kelolaPetani(peran);
    return Scaffold(
      appBar: AppBar(title: Text(pilih ? 'Pilih Petani' : 'Petani')),
      floatingActionButton: bolehTambah
          ? FloatingActionButton.extended(
              key: const Key('tambah-petani'),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Petani baru'),
              onPressed: () async {
                final baru = await Navigator.of(context).push<Petani>(MaterialPageRoute(builder: (_) => const LayarFormPetani()));
                if (baru != null && pilih && context.mounted) Navigator.of(context).pop(baru);
              },
            )
          : null,
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: TextField(
            key: const Key('cari-petani'),
            autofocus: pilih,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cari nama, kode, atau desa'),
            onChanged: (v) => ref.read(_cariPetaniProvider.notifier).state = v,
          ),
        ),
        Expanded(
          child: daftar.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Kosong(pesanGalat(e)),
            data: (l) => l.isEmpty
                ? const Kosong('Belum ada petani.\nTekan "Petani baru" untuk mendaftarkan.', ikon: Icons.people_outline)
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: l.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final p = l[i];
                      return ListTile(
                        leading: CircleAvatar(child: Text(p.nama.characters.first.toUpperCase())),
                        title: Text(p.nama, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text('${p.kode} · ${p.desa}${p.kelompokTani == null ? '' : ' · ${p.kelompokTani}'}'),
                        trailing: p.seqServer == null ? const Tooltip(message: 'Belum terkirim', child: Icon(Icons.cloud_upload_outlined)) : null,
                        onTap: () => pilih
                            ? Navigator.of(context).pop(p)
                            : Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => LayarDetailPetani(petaniId: p.id))),
                      );
                    },
                  ),
          ),
        ),
      ]),
    );
  }
}
