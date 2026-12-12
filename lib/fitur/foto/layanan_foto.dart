import 'dart:io';

import 'package:drift/drift.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../core/galat.dart';
import '../../data/jarak_jauh/klien_api.dart';
import '../../data/lokal/basis_data.dart';

/// Sumber foto (kamera). Dibuat antarmuka supaya bisa diganti di pengujian.
abstract interface class PengambilFoto {
  /// Mengambil foto dari kamera. Null jika pengguna membatalkan.
  Future<List<int>?> ambil();
}

/// Kamera ponsel. Foto dikecilkan supaya ringan dikirim lewat sinyal lemah
/// (ADR 2) dan tidak membebani ponsel RAM 2 GB (N6).
class PengambilFotoKamera implements PengambilFoto {
  final _picker = ImagePicker();

  @override
  Future<List<int>?> ambil() async {
    final f = await _picker.pickImage(source: ImageSource.camera, maxWidth: 1024, maxHeight: 1024, imageQuality: 55);
    return f?.readAsBytes();
  }
}

/// Menyimpan foto sampel dan panduan di ponsel, mengunggahnya saat ada sinyal,
/// dan mengunduh foto dari server saat dibutuhkan (F7, mitigasi R5).
class LayananFoto {
  LayananFoto(this._db, this._api, this._folder);

  final BasisData _db;
  final KlienApi _api;
  final Future<Directory> Function() _folder;
  static const _uuid = Uuid();
  static const ukuranMaks = 1536 * 1024;

  Future<File> _berkasUntuk(String id) async {
    final d = Directory(p.join((await _folder()).path, 'foto'));
    if (!await d.exists()) await d.create(recursive: true);
    return File(p.join(d.path, '$id.jpg'));
  }

  /// Menyimpan foto baru di ponsel (belum diunggah). Harus dipanggil di
  /// dalam transaksi yang sama dengan data yang merujuknya.
  Future<BarisFoto> simpanBaru(List<int> isi,
      {required String jenis, required String kecamatan, required String oleh, required DateTime pada}) async {
    if (isi.length > ukuranMaks) throw const GalatPengguna('Foto terlalu besar. Ambil ulang foto.');
    final id = _uuid.v4();
    final f = await _berkasUntuk(id);
    await f.writeAsBytes(isi, flush: true);
    final b = BarisFoto(id: id, jenis: jenis, jalurLokal: f.path, terunggah: false, kecamatan: kecamatan, diubahPada: pada, diubahOleh: oleh);
    await _db.into(_db.tabelFoto).insert(b);
    return b;
  }

  /// Berkas foto di ponsel; diunduh dari server jika belum ada. Null jika
  /// tidak bisa didapat (mis. belum ada sinyal).
  Future<File?> berkas(String id) async {
    final b = await (_db.select(_db.tabelFoto)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (b?.jalurLokal != null && await File(b!.jalurLokal!).exists()) return File(b.jalurLokal!);
    try {
      final isi = await _api.ambilFoto(id);
      final f = await _berkasUntuk(id);
      await f.writeAsBytes(isi, flush: true);
      await (_db.update(_db.tabelFoto)..where((t) => t.id.equals(id))).write(TabelFotoCompanion(jalurLokal: Value(f.path)));
      return f;
    } on GalatPengguna {
      return null;
    }
  }

  /// Mengunggah foto yang belum terkirim. Dipanggil sebelum mengirim data,
  /// supaya foto sudah ada di server saat data yang merujuknya diperiksa.
  Future<int> unggahTertunda() async {
    final antre = await (_db.select(_db.tabelFoto)..where((t) => t.terunggah.equals(false) & t.jalurLokal.isNotNull())).get();
    var n = 0;
    for (final b in antre) {
      final f = File(b.jalurLokal!);
      if (!await f.exists()) continue;
      await _api.unggahFoto(b.id, await f.readAsBytes());
      await (_db.update(_db.tabelFoto)..where((t) => t.id.equals(b.id))).write(const TabelFotoCompanion(terunggah: Value(true)));
      n++;
    }
    return n;
  }
}
