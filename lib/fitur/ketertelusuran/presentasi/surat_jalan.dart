import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../../../core/format.dart';
import '../domain/ketertelusuran.dart';

/// Surat jalan pengiriman ke pembeli (UC-18, F12). Dokumen ini ikut bersama
/// kiriman dan diterima pembeli. Isinya daftar batch beserta kode label QR
/// dan beratnya, supaya laporan penerimaan pembeli (UC-19) bisa dicocokkan
/// per batch. Surat jalan tidak memuat nama petani atau data pribadi (N9);
/// asal setiap batch ditelusuri lewat aplikasi (UC-17).
Future<Uint8List> buatSuratJalan(Pengiriman k) {
  final doc = pw.Document(title: 'Surat jalan ${k.noSuratJalan}', creator: 'NusaRempah Digital');
  const kecil = pw.TextStyle(fontSize: 9);
  final tebal = pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold);
  pw.Widget baris(String label, String isi) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 2),
        child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.SizedBox(width: 80, child: pw.Text(label, style: kecil)),
          pw.Expanded(child: pw.Text(isi, style: tebal)),
        ]),
      );
  pw.Widget tandaTangan(String peran) => pw.Expanded(
        child: pw.Column(children: [
          pw.Text(peran, style: kecil),
          pw.SizedBox(height: 36),
          pw.Container(height: 0.5, color: PdfColors.black),
          pw.Text('nama dan tanda tangan', style: const pw.TextStyle(fontSize: 7)),
        ]),
      );
  doc.addPage(pw.Page(
    pageFormat: PdfPageFormat.a5,
    margin: const pw.EdgeInsets.all(24),
    build: (_) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.Text('Koperasi NusaRempah', style: const pw.TextStyle(fontSize: 10)),
      pw.Text('SURAT JALAN', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 8),
      baris('Nomor', k.noSuratJalan),
      baris('Tanggal kirim', Format.tanggalJam(k.dikirimPada)),
      baris('Dari gudang', k.kecamatan),
      baris('Pembeli', k.pembeli),
      if (k.tujuan != null) baris('Tujuan', k.tujuan!),
      pw.SizedBox(height: 10),
      pw.TableHelper.fromTextArray(
        headers: const ['No', 'Kode batch (label QR)', 'Komoditas', 'Grade', 'Berat'],
        data: [
          for (final (i, b) in k.batch.indexed) ['${i + 1}', b.kode, b.namaKomoditas, b.grade, Format.kg(b.beratKg)],
        ],
        headerStyle: tebal,
        cellStyle: kecil,
        cellAlignments: const {0: pw.Alignment.centerRight, 4: pw.Alignment.centerRight},
        headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      ),
      pw.SizedBox(height: 6),
      pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text('Total ${k.batch.length} batch · ${Format.kg(k.beratKg)}', style: tebal),
      ),
      pw.SizedBox(height: 8),
      pw.Text(
        'Pembeli mohon mencatat berat diterima, ditolak, dan turun kelas per batch beserta alasannya, '
        'lalu mengirimkannya kembali ke koperasi.',
        style: const pw.TextStyle(fontSize: 8),
      ),
      pw.Spacer(),
      pw.Row(children: [tandaTangan('Petugas gudang'), pw.SizedBox(width: 12), tandaTangan('Pengangkut'), pw.SizedBox(width: 12), tandaTangan('Penerima')]),
    ]),
  ));
  return doc.save();
}

/// Menyimpan surat jalan ke [folder] lalu membuka lembar bagi Android,
/// misalnya untuk dicetak atau dikirim ke pembeli.
Future<void> bagikanSuratJalan(Pengiriman k, Directory folder) async {
  final aman = k.noSuratJalan.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
  final f = File(p.join(folder.path, 'surat-jalan-$aman.pdf'));
  await f.writeAsBytes(await buatSuratJalan(k));
  await SharePlus.instance.share(ShareParams(files: [XFile(f.path, mimeType: 'application/pdf')], subject: 'Surat jalan ${k.noSuratJalan}'));
}
