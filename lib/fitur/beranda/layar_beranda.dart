import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../../app/penyedia.dart';
import '../../app/token.dart';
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
class LayarBeranda extends ConsumerStatefulWidget {
  const LayarBeranda({super.key});
  @override
  ConsumerState<LayarBeranda> createState() => _LayarBerandaState();
}

class _LayarBerandaState extends ConsumerState<LayarBeranda> {
  bool _semua = false;

  void _buka(BuildContext context, Widget layar) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => layar));

  @override
  Widget build(BuildContext context) {
    final k = ref.watch(sesiProvider)!;
    final p = k.pengguna;
    final grup = <(String, List<_Menu>)>[
      ('Pembelian', [
        _Menu('menu-catat', Icons.add_shopping_cart, 'Catat Pembelian', const LayarCatatPembelian(), boleh: HakAkses.catatPembelian(p.peran)),
        _Menu('menu-petani', Icons.people_alt_outlined, 'Petani', const LayarDaftarPetani(), boleh: true),
        _Menu('menu-riwayat', Icons.receipt_long_outlined, 'Riwayat Pembelian', const LayarRiwayatPembelian(), boleh: true),
      ]),
      ('Gudang', [
        _Menu('menu-terima', Icons.move_to_inbox, 'Terima Barang', const LayarPenerimaan(), boleh: HakAkses.kelolaGudang(p.peran)),
        _Menu('menu-stok', Icons.warehouse_outlined, 'Stok Gudang', const LayarStok(), boleh: HakAkses.lihatStok(p.peran)),
        _Menu('menu-opname', Icons.fact_check_outlined, 'Stock Opname', const LayarOpname(), boleh: HakAkses.kelolaGudang(p.peran)),
        _Menu('menu-batch', Icons.qr_code_2, 'Batch & Label QR', const LayarBatch(), boleh: HakAkses.telusuriBatch(p.peran)),
        _Menu('menu-telusur', Icons.qr_code_scanner, 'Telusuri Batch', const LayarTelusur(), boleh: HakAkses.telusuriBatch(p.peran)),
        _Menu('menu-kirim', Icons.local_shipping_outlined, 'Pengiriman', const LayarPengiriman(), boleh: HakAkses.lihatPengiriman(p.peran)),
      ]),
      ('Mutu dan harga', [
        _Menu('menu-harga', Icons.price_change_outlined, 'Tabel Harga', const LayarTabelHarga(), boleh: true),
        _Menu('menu-grade', Icons.menu_book_outlined, 'Panduan Grading', const LayarStandarGrade(), boleh: true),
        _Menu('menu-uji', Icons.rule, 'Uji Silang', const LayarUjiSilang(), boleh: HakAkses.lihatUjiSilang(p.peran)),
        _Menu('menu-uji-telusur', Icons.fact_check, 'Uji Telusur', const LayarUjiTelusur(), boleh: HakAkses.catatUjiTelusur(p.peran)),
      ]),
      ('Pembayaran dan laporan', [
        _Menu('menu-bayar', Icons.payments_outlined, 'Pembayaran', const LayarPembayaran(), boleh: HakAkses.prosesPembayaran(p.peran)),
        _Menu('menu-slip', Icons.sms_outlined, 'Slip ke Petani', const LayarSlip(), boleh: HakAkses.lihatSlip(p.peran)),
        _Menu('menu-dasbor', Icons.dashboard_outlined, 'Dasbor MOV', const LayarDasbor(), boleh: HakAkses.lihatDasbor(p.peran)),
        _Menu('menu-laporan', Icons.insights_outlined, 'Indikator Uji', const LayarLaporan(), boleh: HakAkses.lihatLaporan(p.peran)),
        _Menu('menu-ekspor', Icons.download_outlined, 'Ekspor CSV', const LayarEkspor(), boleh: HakAkses.ekspor(p.peran)),
      ]),
      ('Ponsel dan akun', [
        _Menu('menu-sinkron', Icons.sync, 'Sinkron', const LayarSinkron(), boleh: true),
        _Menu('menu-akun', Icons.manage_accounts_outlined, 'Akun', const LayarAkun(), boleh: HakAkses.kelolaAkun(p.peran)),
      ]),
    ];
    // Tugas utama tiap peran, lalu tiga yang paling sering menyertainya.
    // Menu lain tetap ada di "Semua menu".
    final pilihan = switch (p.peran) {
      Peran.agen => ['menu-catat', 'menu-petani', 'menu-riwayat', 'menu-harga'],
      Peran.gudang => ['menu-terima', 'menu-stok', 'menu-batch', 'menu-kirim'],
      Peran.keuangan => ['menu-bayar', 'menu-riwayat', 'menu-slip', 'menu-dasbor'],
      Peran.pengurus => ['menu-dasbor', 'menu-harga', 'menu-laporan', 'menu-akun'],
    };
    final semua = {for (final g in grup) for (final m in g.$2) m.kunci: m};
    final utama = semua[pilihan.first]!;
    final pintasan = [for (final kunci in pilihan.skip(1)) semua[kunci]!];
    List<Widget> baris(List<_Menu> l) => [
          for (final (i, m) in l.indexed) ...[
            if (i > 0) const Divider(height: 1, indent: 62),
            TombolMenu(key: Key(m.kunci), ikon: m.ikon, label: m.label, onTap: () => _buka(context, m.layar)),
          ],
        ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Warna.cokelat,
        foregroundColor: Warna.krem,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        shape: const Border(),
        toolbarHeight: 80,
        titleSpacing: 20,
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(p.nama, style: const TextStyle(fontSize: 21, height: 1.25, fontWeight: FontWeight.w700, color: Warna.krem)),
          Text('${p.peran.label}, ${p.kecamatan}',
              style: const TextStyle(fontSize: 16, height: 1.3, fontWeight: FontWeight.w400, color: Warna.krem)),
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
        child: ListView(padding: EdgeInsets.zero, children: [
          Container(
            color: Warna.cokelat,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: TombolUtama(key: Key(utama.kunci), ikon: utama.ikon, label: utama.label, onTap: () => _buka(context, utama.layar)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: KartuStatusSinkron(onTap: () => _buka(context, const LayarSinkron())),
          ),
          ...baris(pintasan),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton.icon(
              key: const Key('menu-semua'),
              onPressed: () => setState(() => _semua = !_semua),
              icon: Icon(_semua ? Icons.expand_less : Icons.expand_more),
              label: Text(_semua ? 'Tutup menu lain' : 'Semua menu'),
            ),
          ),
          if (_semua)
            for (final (judul, isi) in grup)
              if (isi.where((m) => m.boleh && !pilihan.contains(m.kunci)).toList() case final l when l.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 2),
                  child: Text(judul, style: const TextStyle(fontSize: 16, color: Warna.tintaRedup)),
                ),
                ...baris(l),
              ],
          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}

class _Menu {
  const _Menu(this.kunci, this.ikon, this.label, this.layar, {required this.boleh});
  final String kunci;
  final IconData ikon;
  final String label;
  final Widget layar;
  final bool boleh;
}
