import 'package:nusarempah_protokol/protokol.dart';

import 'layanan_sinkron.dart';

/// Aturan bisnis iterasi 2: grading terstandar (F7), harga dari tabel harga
/// yang diumumkan (F13), foto sampel wajib (mitigasi R5), uji silang grading.
final Map<String, Pemeriksa> pemeriksaIterasi2 = {
  Entitas.standarGrade: (s, r, k) async {
    final d = r.data;
    if (await s.ambil(Entitas.komoditas, d['komoditas'] as String? ?? '') == null) throw Penolakan('Komoditas tidak dikenal');
    if ((d['grade'] as String? ?? '').trim().isEmpty) throw Penolakan('Kode grade wajib diisi');
    if ((d['kriteria'] as String? ?? '').trim().isEmpty) throw Penolakan('Kriteria grade wajib diisi');
    if (r.id != idStandarGrade(d['komoditas'] as String, d['grade'] as String)) throw Penolakan('ID standar grade tidak sesuai');
  },
  Entitas.harga: (s, r, k) async {
    final d = r.data;
    final kom = d['komoditas'] as String? ?? '';
    final grade = d['grade'] as String? ?? '';
    if (await s.ambil(Entitas.standarGrade, idStandarGrade(kom, grade)) == null) {
      throw Penolakan('Grade $grade untuk $kom belum ada di standar grading');
    }
    final harga = d['harga_per_kg'] as num?;
    if (harga == null || harga <= 0) throw Penolakan('Harga per kg harus lebih dari 0');
    final acuan = await s.ambil(Entitas.komoditas, kom);
    final min = acuan?.data['harga_min'] as num?, maks = acuan?.data['harga_maks'] as num?;
    if ((min != null && harga < min) || (maks != null && harga > maks)) {
      throw Penolakan('Harga di luar rentang wajar komoditas');
    }
    if (DateTime.tryParse(d['berlaku_mulai'] as String? ?? '') == null) throw Penolakan('Tanggal berlaku tidak valid');
  },
  Entitas.foto: (s, r, k) async {
    if (!{'sampel', 'panduan'}.contains(r.data['jenis'])) throw Penolakan('Jenis foto tidak dikenal');
    if (r.data['jenis'] == 'panduan' && k.peran != Peran.pengurus) throw Penolakan('Hanya pengurus yang mengubah panduan grading');
  },
  Entitas.pembelian: (s, r, k) async {
    final d = r.data;
    // Perangkat versi iterasi 1 belum mengirim grade; tetap diterima agar
    // data lapangan lama tidak hilang. Perangkat iterasi 2 selalu mengirimnya.
    if (!d.containsKey('grade')) return;
    final kom = d['komoditas'] as String? ?? '';
    final grade = d['grade'] as String?;
    if (grade == null || await s.ambil(Entitas.standarGrade, idStandarGrade(kom, grade)) == null) {
      throw Penolakan('Grade tidak sesuai standar grading');
    }
    if ((d['foto_sampel_id'] as String? ?? '').isEmpty) throw Penolakan('Foto sampel wajib untuk setiap pembelian');
    // Harga harus berasal dari tabel harga yang diumumkan untuk komoditas dan
    // grade ini (kebijakan data: harga hanya dari grade dan harga acuan).
    final hargaId = d['harga_id'] as String?;
    final h = hargaId == null ? null : await s.ambil(Entitas.harga, hargaId);
    if (h == null) throw Penolakan('Harga tidak merujuk ke tabel harga');
    if (h.data['komoditas'] != kom || h.data['grade'] != grade) throw Penolakan('Harga bukan untuk komoditas dan grade ini');
    if ((h.data['harga_per_kg'] as num) != (d['harga_per_kg'] as num?)) throw Penolakan('Harga per kg tidak sama dengan tabel harga');
    final berlaku = DateTime.parse(h.data['berlaku_mulai'] as String);
    if (r.diubahPada.isBefore(berlaku)) throw Penolakan('Harga belum berlaku pada tanggal pembelian');
  },
  Entitas.penerimaan: (s, r, k) async {
    final grade = r.data['grade_gudang'] as String?;
    if (grade == null) return;
    final beli = await s.ambil(Entitas.pembelian, r.id);
    if (await s.ambil(Entitas.standarGrade, idStandarGrade(beli?.data['komoditas'] as String? ?? '', grade)) == null) {
      throw Penolakan('Grade gudang tidak sesuai standar grading');
    }
  },
  Entitas.ujiSilang: (s, r, k) async {
    final beli = await s.ambil(Entitas.pembelian, r.data['pembelian_id'] as String? ?? '');
    if (beli == null) throw Penolakan('Pembelian sampel tidak ditemukan');
    final kom = beli.data['komoditas'] as String? ?? '';
    for (final kunci in ['grade_petugas', 'grade_pembeli']) {
      if (await s.ambil(Entitas.standarGrade, idStandarGrade(kom, r.data[kunci] as String? ?? '')) == null) {
        throw Penolakan('Grade uji silang tidak sesuai standar grading');
      }
    }
    if ((r.data['pembeli'] as String? ?? '').trim().isEmpty) throw Penolakan('Nama pembeli wajib diisi');
  },
};

String idStandarGrade(String komoditas, String grade) => '$komoditas-$grade';
