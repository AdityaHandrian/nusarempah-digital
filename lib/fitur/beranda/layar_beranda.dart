import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/penyedia.dart';
import '../../app/widget_umum.dart';
import '../akun/layar_akun.dart';
import '../autentikasi/domain/pengguna.dart';
import '../dasbor/layar_dasbor.dart';
import '../dasbor/layar_ekspor.dart';
import '../ketertelusuran/presentasi/layar_batch.dart';
import '../ketertelusuran/presentasi/layar_pengiriman.dart';
import '../ketertelusuran/presentasi/layar_telusur.dart';
import '../ketertelusuran/presentasi/layar_uji_telusur.dart';
import '../laporan/layar_laporan.dart';
import '../mutu/presentasi/layar_standar_grade.dart';
import '../mutu/presentasi/layar_tabel_harga.dart';
import '../mutu/presentasi/layar_uji_silang.dart';
import '../pembayaran/layar_pembayaran.dart';
import '../slip/layar_slip.dart';
import '../pembelian/presentasi/layar_catat_pembelian.dart';
import '../pembelian/presentasi/layar_riwayat_pembelian.dart';
import '../petani/presentasi/layar_daftar_petani.dart';
import '../sinkron/layar_sinkron.dart';
import '../stok/presentasi/layar_opname.dart';
import '../stok/presentasi/layar_penerimaan.dart';
import '../stok/presentasi/layar_stok.dart';

/// Beranda: menu sesuai peran (N4), status sinkron selalu terlihat (N2).
class LayarBeranda extends ConsumerWidget {
  const LayarBeranda({super.key});

  void _buka(BuildContext context, Widget layar) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => layar));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = ref.watch(sesiProvider)!;
    final p = k.pengguna;
    final menu = <Widget>[
      if (HakAkses.catatPembelian(p.peran))
        TombolMenu(
            key: const Key('menu-catat'),
            ikon: Icons.add_shopping_cart,
            label: 'Catat Pembelian',
            warna: Theme.of(context).colorScheme.tertiaryContainer,
            onTap: () => _buka(context, const LayarCatatPembelian())),
      if (HakAkses.prosesPembayaran(p.peran))
        TombolMenu(
            key: const Key('menu-bayar'),
            ikon: Icons.payments_outlined,
            label: 'Pembayaran',
            warna: Theme.of(context).colorScheme.tertiaryContainer,
            onTap: () => _buka(context, const LayarPembayaran())),
      if (HakAkses.kelolaGudang(p.peran))
        TombolMenu(key: const Key('menu-terima'), ikon: Icons.move_to_inbox, label: 'Terima Barang', onTap: () => _buka(context, const LayarPenerimaan())),
      if (HakAkses.lihatStok(p.peran))
        TombolMenu(key: const Key('menu-stok'), ikon: Icons.warehouse_outlined, label: 'Stok Gudang', onTap: () => _buka(context, const LayarStok())),
      if (HakAkses.kelolaGudang(p.peran))
        TombolMenu(key: const Key('menu-opname'), ikon: Icons.fact_check_outlined, label: 'Stock Opname', onTap: () => _buka(context, const LayarOpname())),
      if (HakAkses.lihatDasbor(p.peran))
        TombolMenu(
            key: const Key('menu-dasbor'),
            ikon: Icons.dashboard_outlined,
            label: 'Dasbor MOV',
            warna: Theme.of(context).colorScheme.tertiaryContainer,
            onTap: () => _buka(context, const LayarDasbor())),
      if (HakAkses.telusuriBatch(p.peran))
        TombolMenu(key: const Key('menu-batch'), ikon: Icons.qr_code_2, label: 'Batch & Label QR', onTap: () => _buka(context, const LayarBatch())),
      if (HakAkses.telusuriBatch(p.peran))
        TombolMenu(key: const Key('menu-telusur'), ikon: Icons.qr_code_scanner, label: 'Telusuri Batch', onTap: () => _buka(context, const LayarTelusur())),
      if (HakAkses.lihatPengiriman(p.peran))
        TombolMenu(key: const Key('menu-kirim'), ikon: Icons.local_shipping_outlined, label: 'Pengiriman', onTap: () => _buka(context, const LayarPengiriman())),
      if (HakAkses.catatUjiTelusur(p.peran))
        TombolMenu(key: const Key('menu-uji-telusur'), ikon: Icons.fact_check, label: 'Uji Telusur', onTap: () => _buka(context, const LayarUjiTelusur())),
      if (HakAkses.lihatUjiSilang(p.peran))
        TombolMenu(key: const Key('menu-uji'), ikon: Icons.rule, label: 'Uji Silang', onTap: () => _buka(context, const LayarUjiSilang())),
      TombolMenu(key: const Key('menu-harga'), ikon: Icons.price_change_outlined, label: 'Tabel Harga', onTap: () => _buka(context, const LayarTabelHarga())),
      TombolMenu(key: const Key('menu-grade'), ikon: Icons.menu_book_outlined, label: 'Panduan Grading', onTap: () => _buka(context, const LayarStandarGrade())),
      if (HakAkses.lihatSlip(p.peran))
        TombolMenu(key: const Key('menu-slip'), ikon: Icons.sms_outlined, label: 'Slip ke Petani', onTap: () => _buka(context, const LayarSlip())),
      if (HakAkses.lihatLaporan(p.peran))
        TombolMenu(key: const Key('menu-laporan'), ikon: Icons.insights_outlined, label: 'Indikator Uji', onTap: () => _buka(context, const LayarLaporan())),
      if (HakAkses.ekspor(p.peran))
        TombolMenu(key: const Key('menu-ekspor'), ikon: Icons.download_outlined, label: 'Ekspor CSV', onTap: () => _buka(context, const LayarEkspor())),
      if (HakAkses.kelolaAkun(p.peran))
        TombolMenu(key: const Key('menu-akun'), ikon: Icons.manage_accounts_outlined, label: 'Akun', onTap: () => _buka(context, const LayarAkun())),
      TombolMenu(key: const Key('menu-petani'), ikon: Icons.people_alt_outlined, label: 'Petani', onTap: () => _buka(context, const LayarDaftarPetani())),
      TombolMenu(
          key: const Key('menu-riwayat'), ikon: Icons.receipt_long_outlined, label: 'Riwayat Pembelian', onTap: () => _buka(context, const LayarRiwayatPembelian())),
      TombolMenu(key: const Key('menu-sinkron'), ikon: Icons.sync, label: 'Sinkron', onTap: () => _buka(context, const LayarSinkron())),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(p.nama, style: const TextStyle(fontSize: 18)),
          Text('${p.peran.label} · ${p.kecamatan}', style: const TextStyle(fontSize: 13)),
        ]),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final ya = await showDialog<bool>(
                context: context,
                builder: (c) => AlertDialog(
                  title: const Text('Keluar?'),
                  content: const Text('Data yang belum terkirim tetap tersimpan di ponsel ini.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
                    FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Keluar')),
                  ],
                ),
              );
              if (ya == true) await ref.read(sesiProvider.notifier).keluar();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.read(pengendaliSinkronProvider.notifier).sinkronkan(),
        child: ListView(padding: const EdgeInsets.all(16), children: [
          KartuStatusSinkron(onTap: () => _buka(context, const LayarSinkron())),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.15,
            children: menu,
          ),
        ]),
      ),
    );
  }
}
