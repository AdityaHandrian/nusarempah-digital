import 'rekaman.dart';

/// Hasil penyelesaian konflik data master.
enum Pemenang { tersimpan, masuk }

/// Aturan konflik sederhana untuk data master (Soal 8, respons R1:
/// "aturan konflik sederhana (data gudang menang)").
///
/// Konflik terjadi bila klien mengubah data berdasarkan versi lama
/// (`seqDasar` lebih kecil dari `seq` yang tersimpan di server).
///
/// 1. Peran dengan peringkat lebih tinggi menang (pengurus > gudang > agen).
/// 2. Jika peringkat sama, perubahan dengan waktu perangkat lebih akhir menang.
/// 3. Jika masih sama, data yang sudah tersimpan dipertahankan.
///
/// Versi yang kalah tidak dibuang: server mencatatnya di log konflik (N3).
Pemenang pilihPemenang(Rekaman tersimpan, Rekaman masuk) {
  final a = tersimpan.peran.peringkatKonflik;
  final b = masuk.peran.peringkatKonflik;
  if (a != b) return b > a ? Pemenang.masuk : Pemenang.tersimpan;
  return masuk.diubahPada.isAfter(tersimpan.diubahPada) ? Pemenang.masuk : Pemenang.tersimpan;
}

/// Apakah rekaman masuk berbasis versi yang sudah usang.
bool berbasisVersiLama(Rekaman tersimpan, Rekaman masuk) {
  final dasar = masuk.seqDasar;
  if (dasar == null) return true; // klien mengira data baru, padahal sudah ada
  return (tersimpan.seq ?? 0) > dasar;
}
