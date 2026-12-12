// Mencetak ringkasan data demo dan angka dasbor bulan ini (alat bantu
// pengembangan; tidak dipakai server).
import 'dart:convert';

import 'package:nusarempah_server/server.dart';

Future<void> main() async {
  final simpan = PenyimpananMemori();
  final kini = DateTime.now().toUtc();
  print(await isiDataDemo(simpan, pin: '000000', sekarang: kini, iterasiPin: 1000));
  final d = Dasbor(simpan);
  for (final bulan in [Dasbor.bulanDari(kini.subtract(const Duration(days: 31))), Dasbor.bulanDari(kini)]) {
    final h = await d.hitung(bulan);
    print('== $bulan');
    for (final i in (h['indikator']! as List).cast<Map<String, Object?>>()) {
      print('${i['kode']}: ${i['nilai']} [${i['status']}] ${i['catatan'] ?? ''}');
      if (i['kode'] == 'penolakan_mutu' || i['kode'] == 'biaya_per_transaksi') print('   ${jsonEncode(i['rincian'])}');
    }
  }
}
