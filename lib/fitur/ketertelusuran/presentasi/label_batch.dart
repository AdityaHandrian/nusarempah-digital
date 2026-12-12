import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../../../core/format.dart';
import '../domain/ketertelusuran.dart';

/// Label karung batch (F11): QR besar dengan koreksi galat tinggi supaya
/// tetap terbaca walau karung kotor atau terlipat, dan kode batch dicetak
/// besar sebagai cadangan bila QR rusak. Label tidak memuat nama petani
/// atau data pribadi (N9); jejak lengkap hanya bisa dibuka lewat aplikasi.
Future<Uint8List> buatLabelBatch(Batch b) {
  final doc = pw.Document(title: 'Label ${b.kode}', creator: 'NusaRempah Digital');
  doc.addPage(pw.Page(
    pageFormat: PdfPageFormat.a6,
    margin: const pw.EdgeInsets.all(16),
    build: (_) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
      pw.Text('NusaRempah · Koperasi', style: const pw.TextStyle(fontSize: 10)),
      pw.SizedBox(height: 6),
      pw.BarcodeWidget(
        barcode: pw.Barcode.qrCode(errorCorrectLevel: pw.BarcodeQRCorrectionLevel.high),
        data: b.isiQr,
        width: 190,
        height: 190,
      ),
      pw.SizedBox(height: 8),
      pw.Text(b.kode, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 6),
      pw.Text('${b.namaKomoditas} · Grade ${b.grade} · ${Format.kg(b.beratKg)}', style: const pw.TextStyle(fontSize: 11)),
      pw.Text('${b.jumlahTransaksi} transaksi · ${b.kecamatan} · ${Format.tanggal(b.dibentukPada)}', style: const pw.TextStyle(fontSize: 9)),
    ]),
  ));
  return doc.save();
}

Future<void> bagikanLabel(Batch b, Directory folder) async {
  final f = File(p.join(folder.path, 'label-${b.kode}.pdf'));
  await f.writeAsBytes(await buatLabelBatch(b));
  await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'application/pdf')], subject: 'Label ${b.kode}'));
}
