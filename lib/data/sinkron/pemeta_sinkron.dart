import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:nusarempah_protokol/protokol.dart';

import '../../core/keamanan/penyandi.dart';
import '../lokal/basis_data.dart';

/// Pemetaan dua arah antara baris tabel lokal dan `Rekaman.data`.
/// Nama kunci di sini adalah kontrak data dengan server (lihat `docs/api.md`).
class PemetaSinkron {
  PemetaSinkron(this._db, this._penyandi);

  final BasisData _db;
  final PenyandiData _penyandi;

  // ---------------------------------------------------------------- keluar

  static Map<String, Object?> dataPetani(BarisPetani b, {String? nik, String? telepon, String? rekening}) => {
        'kode': b.kode,
        'nama': b.nama,
        'nik': nik,
        'telepon': telepon,
        'bank': b.bank,
        'no_rekening': rekening,
        'nama_rekening': b.namaRekening,
        'desa': b.desa,
        'kecamatan': b.kecamatan,
        'kelompok_tani': b.kelompokTani,
        'persetujuan_data': b.persetujuanData,
        'persetujuan_pada': b.persetujuanPada?.toUtc().toIso8601String(),
        'aktif': b.aktif,
      };

  static Map<String, Object?> dataLahan(BarisLahan b) => {
        'petani_id': b.petaniId,
        'nama': b.nama,
        'desa': b.desa,
        'luas_ha': b.luasHa,
        'komoditas': b.komoditas,
        'jumlah_pohon': b.jumlahPohon,
        'aktif': b.aktif,
      };

  static Map<String, Object?> dataPembelian(BarisPembelian b) => {
        'no_nota': b.noNota,
        'no_nota_kertas': b.noNotaKertas,
        'petani_id': b.petaniId,
        'petani_kode': b.petaniKode,
        'petani_nama': b.petaniNama,
        'lahan_id': b.lahanId,
        'desa': b.desa,
        'komoditas': b.komoditas,
        'gudang_id': b.gudangId,
        'berat_kotor_kg': b.beratKotorKg,
        'potongan_kg': b.potonganKg,
        'berat_bersih_kg': b.beratBersihKg,
        'grade': b.grade,
        'harga_id': b.hargaId,
        'harga_per_kg': b.hargaPerKg,
        'total_rp': b.totalRp,
        'foto_sampel_id': b.fotoSampelId,
        'durasi_catat_detik': b.durasiCatatDetik,
        'dicatat_oleh_kode': b.dicatatOlehKode,
      };

  static Map<String, Object?> dataPembatalan(BarisPembatalan b) => {'pembelian_id': b.id, 'alasan': b.alasan};

  static Map<String, Object?> dataPenerimaan(BarisPenerimaan b) => {
        'pembelian_id': b.id,
        'gudang_id': b.gudangId,
        'komoditas': b.komoditas,
        'berat_terima_kg': b.beratTerimaKg,
        'selisih_persen': b.selisihPersen,
        'grade_gudang': b.gradeGudang,
      };

  static Map<String, Object?> dataHarga(BarisHarga b) => {
        'komoditas': b.komoditas,
        'grade': b.grade,
        'harga_per_kg': b.hargaPerKg,
        'berlaku_mulai': b.berlakuMulai.toUtc().toIso8601String(),
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataStandarGrade(BarisStandarGrade b) => {
        'komoditas': b.komoditas,
        'grade': b.grade,
        'nama': b.nama,
        'kriteria': b.kriteria,
        'foto_panduan_id': b.fotoPanduanId,
        'urutan': b.urutan,
        'aktif': b.aktif,
      };

  static Map<String, Object?> dataFoto(BarisFoto b, {String? pembelianId, String? komoditas, String? grade}) => {
        'jenis': b.jenis,
        'pembelian_id': pembelianId,
        'komoditas': komoditas,
        'grade': grade,
      };

  static Map<String, Object?> dataUjiSilang(BarisUjiSilang b) => {
        'pembelian_id': b.pembelianId,
        'grade_petugas': b.gradePetugas,
        'grade_pembeli': b.gradePembeli,
        'pembeli': b.pembeli,
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataMutasi(BarisMutasiStok b) => {
        'gudang_id': b.gudangId,
        'komoditas': b.komoditas,
        'jenis': b.jenis,
        'berat_kg': b.beratKg,
        'ref_id': b.refId,
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataOpname(BarisOpname b) => {
        'gudang_id': b.gudangId,
        'komoditas': b.komoditas,
        'berat_sistem_kg': b.beratSistemKg,
        'berat_fisik_kg': b.beratFisikKg,
        'selisih_kg': b.selisihKg,
        'selisih_persen': b.selisihPersen,
        'disesuaikan': b.disesuaikan,
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataBatch(BarisBatch b) => {
        'kode': b.kode,
        'gudang_id': b.gudangId,
        'komoditas': b.komoditas,
        'grade': b.grade,
        'pembelian_ids': jsonDecode(b.pembelianIds),
        'berat_kg': b.beratKg,
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataPengiriman(BarisPengiriman b) => {
        'no_surat_jalan': b.noSuratJalan,
        'gudang_id': b.gudangId,
        'pembeli': b.pembeli,
        'tujuan': b.tujuan,
        'batch_ids': jsonDecode(b.batchIds),
        'berat_kg': b.beratKg,
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataHasilPembeli(BarisHasilPembeli b) => {
        'pengiriman_id': b.id,
        'tanggal_terima': b.tanggalTerima.toUtc().toIso8601String(),
        'item': jsonDecode(b.item),
        'catatan': b.catatan,
      };

  static Map<String, Object?> dataUjiTelusur(BarisUjiTelusur b) => {'batch_id': b.batchId, 'terlacak': b.terlacak, 'catatan': b.catatan};

  /// Menyimpan batch beserta daftar anggotanya.
  Future<void> simpanBatch(BarisBatch b) async {
    await _db.into(_db.tabelBatch).insertOnConflictUpdate(b);
    for (final id in (jsonDecode(b.pembelianIds) as List).cast<String>()) {
      await _db.into(_db.tabelAnggotaBatch).insert(BarisAnggotaBatch(batchId: b.id, pembelianId: id), mode: InsertMode.insertOrIgnore);
    }
  }

  Future<void> simpanPengiriman(BarisPengiriman b) async {
    await _db.into(_db.tabelPengiriman).insertOnConflictUpdate(b);
    for (final id in (jsonDecode(b.batchIds) as List).cast<String>()) {
      await _db.into(_db.tabelKirimBatch).insert(BarisKirimBatch(pengirimanId: b.id, batchId: id), mode: InsertMode.insertOrIgnore);
    }
  }

  // ---------------------------------------------------------------- masuk

  static double _d(Object? v) => (v as num?)?.toDouble() ?? 0;
  static int _i(Object? v) => (v as num?)?.toInt() ?? 0;
  static String _s(Object? v) => (v as String?) ?? '';

  /// Menerapkan rekaman dari server ke basis data lokal (upsert).
  /// Entitas yang tidak dikenal versi aplikasi ini diabaikan, supaya server
  /// yang lebih baru tidak membuat aplikasi lama gagal.
  Future<void> terapkan(Rekaman r) async {
    final d = r.data;
    switch (r.entitas) {
      case Entitas.gudang:
        await _db.into(_db.tabelGudang).insertOnConflictUpdate(BarisGudang(id: r.id, nama: _s(d['nama']), kecamatan: r.kecamatan));
      case Entitas.komoditas:
        await _db.into(_db.tabelKomoditas).insertOnConflictUpdate(TabelKomoditasCompanion.insert(
              id: r.id,
              nama: _s(d['nama']),
              beratMinKg: Value(_d(d['berat_min_kg'] ?? 0.1)),
              beratMaksKg: Value(_d(d['berat_maks_kg'] ?? 5000)),
              hargaMin: Value(_i(d['harga_min'] ?? 0)),
              hargaMaks: Value(_i(d['harga_maks'] ?? 10000000)),
            ));
      case Entitas.petani:
        final nik = d['nik'] as String?;
        await _db.into(_db.tabelPetani).insertOnConflictUpdate(BarisPetani(
              id: r.id,
              kode: _s(d['kode']),
              nama: _s(d['nama']),
              nikSandi: await _penyandi.sandikan(nik),
              nikIndeks: await _penyandi.indeks(nik),
              teleponSandi: await _penyandi.sandikan(d['telepon'] as String?),
              bank: d['bank'] as String?,
              rekeningSandi: await _penyandi.sandikan(d['no_rekening'] as String?),
              namaRekening: d['nama_rekening'] as String?,
              desa: _s(d['desa']),
              kelompokTani: d['kelompok_tani'] as String?,
              persetujuanData: d['persetujuan_data'] == true,
              persetujuanPada: d['persetujuan_pada'] == null ? null : DateTime.parse(d['persetujuan_pada']! as String),
              aktif: d['aktif'] != false,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.lahan:
        await _db.into(_db.tabelLahan).insertOnConflictUpdate(BarisLahan(
              id: r.id,
              petaniId: _s(d['petani_id']),
              nama: _s(d['nama']),
              desa: _s(d['desa']),
              luasHa: _d(d['luas_ha']),
              komoditas: _s(d['komoditas']),
              jumlahPohon: (d['jumlah_pohon'] as num?)?.toInt(),
              aktif: d['aktif'] != false,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.pembelian:
        await _db.into(_db.tabelPembelian).insertOnConflictUpdate(BarisPembelian(
              id: r.id,
              noNota: _s(d['no_nota']),
              noNotaKertas: d['no_nota_kertas'] as String?,
              petaniId: _s(d['petani_id']),
              petaniKode: _s(d['petani_kode']),
              petaniNama: _s(d['petani_nama']),
              lahanId: d['lahan_id'] as String?,
              desa: _s(d['desa']),
              komoditas: _s(d['komoditas']),
              gudangId: _s(d['gudang_id']),
              beratKotorKg: _d(d['berat_kotor_kg']),
              potonganKg: _d(d['potongan_kg']),
              beratBersihKg: _d(d['berat_bersih_kg']),
              hargaPerKg: _i(d['harga_per_kg']),
              totalRp: _i(d['total_rp']),
              grade: d['grade'] as String?,
              hargaId: d['harga_id'] as String?,
              fotoSampelId: d['foto_sampel_id'] as String?,
              durasiCatatDetik: _i(d['durasi_catat_detik']),
              dicatatOlehKode: _s(d['dicatat_oleh_kode']),
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.pembatalan:
        await _db.into(_db.tabelPembatalan).insertOnConflictUpdate(BarisPembatalan(
            id: r.id, alasan: _s(d['alasan']), kecamatan: r.kecamatan, diubahPada: r.diubahPada, diubahOleh: r.diubahOleh, seqServer: r.seq));
      case Entitas.penerimaan:
        await _db.into(_db.tabelPenerimaan).insertOnConflictUpdate(BarisPenerimaan(
              id: r.id,
              gudangId: _s(d['gudang_id']),
              komoditas: _s(d['komoditas']),
              beratTerimaKg: _d(d['berat_terima_kg']),
              selisihPersen: _d(d['selisih_persen']),
              gradeGudang: d['grade_gudang'] as String?,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.mutasiStok:
        await _db.into(_db.tabelMutasiStok).insertOnConflictUpdate(BarisMutasiStok(
              id: r.id,
              gudangId: _s(d['gudang_id']),
              komoditas: _s(d['komoditas']),
              jenis: _s(d['jenis']),
              beratKg: _d(d['berat_kg']),
              refId: d['ref_id'] as String?,
              catatan: _s(d['catatan']),
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.opname:
        await _db.into(_db.tabelOpname).insertOnConflictUpdate(BarisOpname(
              id: r.id,
              gudangId: _s(d['gudang_id']),
              komoditas: _s(d['komoditas']),
              beratSistemKg: _d(d['berat_sistem_kg']),
              beratFisikKg: _d(d['berat_fisik_kg']),
              selisihKg: _d(d['selisih_kg']),
              selisihPersen: _d(d['selisih_persen']),
              disesuaikan: d['disesuaikan'] == true,
              catatan: _s(d['catatan']),
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.harga:
        await _db.into(_db.tabelHarga).insertOnConflictUpdate(BarisHarga(
              id: r.id,
              komoditas: _s(d['komoditas']),
              grade: _s(d['grade']),
              hargaPerKg: _i(d['harga_per_kg']),
              berlakuMulai: DateTime.parse(_s(d['berlaku_mulai'])),
              catatan: d['catatan'] as String?,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.standarGrade:
        await _db.into(_db.tabelStandarGrade).insertOnConflictUpdate(BarisStandarGrade(
              id: r.id,
              komoditas: _s(d['komoditas']),
              grade: _s(d['grade']),
              nama: (d['nama'] as String?) ?? 'Mutu ${_s(d['grade'])}',
              kriteria: _s(d['kriteria']),
              fotoPanduanId: d['foto_panduan_id'] as String?,
              urutan: _i(d['urutan']),
              aktif: d['aktif'] != false,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.foto:
        // Isi foto diunduh saat dibutuhkan; baris lokal yang sudah punya
        // berkas tidak ditimpa.
        await _db.into(_db.tabelFoto).insert(
              BarisFoto(
                  id: r.id, jenis: _s(d['jenis']), terunggah: true, kecamatan: r.kecamatan, diubahPada: r.diubahPada, diubahOleh: r.diubahOleh, seqServer: r.seq),
              mode: InsertMode.insertOrIgnore,
            );
      case Entitas.ujiSilang:
        await _db.into(_db.tabelUjiSilang).insertOnConflictUpdate(BarisUjiSilang(
              id: r.id,
              pembelianId: _s(d['pembelian_id']),
              gradePetugas: _s(d['grade_petugas']),
              gradePembeli: _s(d['grade_pembeli']),
              pembeli: _s(d['pembeli']),
              catatan: d['catatan'] as String?,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.slip:
        await _db.into(_db.tabelSlip).insertOnConflictUpdate(BarisSlip(
              id: r.id,
              jenis: _s(d['jenis']),
              refId: _s(d['ref_id']),
              noNota: d['no_nota'] as String?,
              petaniNama: d['petani_nama'] as String?,
              tujuan: d['tujuan'] as String?,
              kanal: _s(d['kanal']),
              status: _s(d['status']),
              keterangan: d['keterangan'] as String?,
              isi: _s(d['isi']),
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.statusBayar:
        final bank = d['tanggal_bank'] as String?;
        await _db.into(_db.tabelStatusBayar).insertOnConflictUpdate(BarisStatusBayar(
              id: r.id,
              pembelianId: _s(d['pembelian_id']),
              status: _s(d['status']),
              urutan: _i(d['urutan']),
              batch: d['batch'] as String?,
              tanggalBank: bank == null ? null : DateTime.parse(bank),
              keterangan: d['keterangan'] as String?,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.batch:
        await simpanBatch(BarisBatch(
          id: r.id,
          kode: _s(d['kode']),
          gudangId: _s(d['gudang_id']),
          komoditas: _s(d['komoditas']),
          grade: _s(d['grade']),
          pembelianIds: jsonEncode(d['pembelian_ids'] ?? const []),
          beratKg: _d(d['berat_kg']),
          catatan: d['catatan'] as String?,
          kecamatan: r.kecamatan,
          diubahPada: r.diubahPada,
          diubahOleh: r.diubahOleh,
          seqServer: r.seq,
        ));
      case Entitas.pengiriman:
        await simpanPengiriman(BarisPengiriman(
          id: r.id,
          noSuratJalan: _s(d['no_surat_jalan']),
          gudangId: _s(d['gudang_id']),
          pembeli: _s(d['pembeli']),
          tujuan: d['tujuan'] as String?,
          batchIds: jsonEncode(d['batch_ids'] ?? const []),
          beratKg: _d(d['berat_kg']),
          catatan: d['catatan'] as String?,
          kecamatan: r.kecamatan,
          diubahPada: r.diubahPada,
          diubahOleh: r.diubahOleh,
          seqServer: r.seq,
        ));
      case Entitas.hasilPembeli:
        await _db.into(_db.tabelHasilPembeli).insertOnConflictUpdate(BarisHasilPembeli(
              id: r.id,
              tanggalTerima: DateTime.parse(_s(d['tanggal_terima'])),
              item: jsonEncode(d['item'] ?? const []),
              catatan: d['catatan'] as String?,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      case Entitas.ujiTelusur:
        await _db.into(_db.tabelUjiTelusur).insertOnConflictUpdate(BarisUjiTelusur(
              id: r.id,
              batchId: _s(d['batch_id']),
              terlacak: d['terlacak'] == true,
              catatan: d['catatan'] as String?,
              kecamatan: r.kecamatan,
              diubahPada: r.diubahPada,
              diubahOleh: r.diubahOleh,
              seqServer: r.seq,
            ));
      default:
        break;
    }
  }

  /// Memperbarui `seqServer` setelah kiriman data master diterima server.
  Future<void> tandaiSeq(String entitas, String id, int seq) async {
    switch (entitas) {
      case Entitas.petani:
        await (_db.update(_db.tabelPetani)..where((t) => t.id.equals(id))).write(TabelPetaniCompanion(seqServer: Value(seq)));
      case Entitas.lahan:
        await (_db.update(_db.tabelLahan)..where((t) => t.id.equals(id))).write(TabelLahanCompanion(seqServer: Value(seq)));
      case Entitas.pembelian:
        await (_db.update(_db.tabelPembelian)..where((t) => t.id.equals(id))).write(TabelPembelianCompanion(seqServer: Value(seq)));
      case Entitas.standarGrade:
        await (_db.update(_db.tabelStandarGrade)..where((t) => t.id.equals(id))).write(TabelStandarGradeCompanion(seqServer: Value(seq)));
      default:
        break;
    }
  }

  /// Kompensasi saat server menolak catatan yang bertabrakan dengan data
  /// perangkat lain (mis. pembatalan dan penerimaan atas pembelian yang sama).
  /// Catatan lokal yang ditolak dihapus supaya stok dan status kembali sesuai
  /// server; penolakannya tetap terlihat di layar Sinkron.
  Future<void> hapusYangDitolak(String entitas, String id) async {
    switch (entitas) {
      case Entitas.pembatalan:
        await (_db.delete(_db.tabelPembatalan)..where((t) => t.id.equals(id))).go();
      case Entitas.penerimaan:
        await (_db.delete(_db.tabelPenerimaan)..where((t) => t.id.equals(id))).go();
      case Entitas.harga:
        await (_db.delete(_db.tabelHarga)..where((t) => t.id.equals(id))).go();
      case Entitas.ujiSilang:
        await (_db.delete(_db.tabelUjiSilang)..where((t) => t.id.equals(id))).go();
      case Entitas.batch:
        await (_db.delete(_db.tabelAnggotaBatch)..where((t) => t.batchId.equals(id))).go();
        await (_db.delete(_db.tabelBatch)..where((t) => t.id.equals(id))).go();
      case Entitas.pengiriman:
        // Stok keluar milik pengiriman ini ikut ditolak server (rujukannya
        // tidak ada), jadi dihapus juga supaya stok kembali.
        await (_db.delete(_db.tabelMutasiStok)..where((t) => t.refId.equals(id) & t.jenis.equals('kirim'))).go();
        await (_db.delete(_db.tabelKirimBatch)..where((t) => t.pengirimanId.equals(id))).go();
        await (_db.delete(_db.tabelPengiriman)..where((t) => t.id.equals(id))).go();
      case Entitas.hasilPembeli:
        await (_db.delete(_db.tabelHasilPembeli)..where((t) => t.id.equals(id))).go();
      case Entitas.ujiTelusur:
        await (_db.delete(_db.tabelUjiTelusur)..where((t) => t.id.equals(id))).go();
      default:
        break;
    }
  }
}
