# Skenario demo (iterasi 1–3)

Lama demo sekitar 20 menit dengan satu HP Android: babak 1–4 untuk iterasi 1, babak 5–8 untuk iterasi 2. Demo ini memperlihatkan bagaimana aplikasi menjawab masalah di dokumen: pencatatan manual yang lambat, data terlambat sampai ke pusat, dan selisih stok yang tidak terlacak.

## Persiapan

1. Jalankan server dengan data demo, pilih salah satu:
   - **Server di laptop tanpa akun** (disarankan): laptop tersambung ke hotspot HP, lalu jalankan `.\tool\demo_laptop.ps1`. Langkah lengkapnya di [deploy.md](deploy.md), bagian A.
   - **Server di Render**, lihat [deploy.md](deploy.md), bagian B.
2. Pasang APK, lalu di layar masuk ketuk **Server: ...** dan isi alamat server yang ditampilkan skrip (Uji, lalu Simpan).
3. Data demo bersifat fiktif dan dibuat otomatis:
   - 3 kecamatan pilot, 120 petani, dan sekitar 590 pembelian selama 8 minggu,
   - sebagian pembelian terlambat sinkron,
   - beberapa pembatalan,
   - penerimaan gudang dengan selisih timbang lebih dari 2%,
   - stock opname dengan selisih sekitar 4%.

Semua akun memakai PIN dari `NR_DEMO_PIN`. Bila server dijalankan dengan `demo_laptop.ps1` (tanpa `-Tunnel`), layar masuk juga menampilkan **Masuk cepat (demo)**: satu tombol untuk tiap peran, tanpa mengetik PIN. Sumber foto panduan mutu ada di [kredit-foto.md](kredit-foto.md).

Beranda hanya menampilkan empat menu utama tiap peran. Menu lain ada di balik tombol **Semua menu**.

## Babak 1: Agen mencatat tanpa sinyal (F1, F2, N1, N5)

Masalah di dokumen: agen di desa sering tidak mendapat sinyal, sehingga pembelian dicatat di nota kertas dan baru direkap berhari-hari kemudian.

1. Masuk sebagai **AGN01**. Ketuk **Semua menu** dan tunjukkan bahwa agen tidak punya menu gudang, pembayaran, atau dasbor (N4).
2. **Aktifkan mode pesawat.**
3. Buka **Petani → +**, lalu daftarkan petani baru. Tunjukkan bahwa penyimpanan ditolak sebelum kotak persetujuan kebijakan data dicentang (F1, N9).
4. Buka **Catat Pembelian**:
   - pilih petani dan komoditas Cengkeh; lahan asal terpilih sendiri bila hanya satu yang cocok (F11),
   - tekan **Panduan** untuk melihat kriteria dan foto contoh tiap grade, lalu pilih grade,
   - harga per kg terisi sendiri dari tabel harga (F13), jadi agen tidak mengetik harga,
   - tekan **Ambil foto sampel** dan foto cengkeh yang ada (R5),
   - isi berat (misalnya 52,5), tekan **Simpan**, lalu nota tampil.

   Total dihitung otomatis. Alurnya sekitar 7 langkah (N5). Coba juga menyimpan tanpa foto: aplikasi menolak.
5. Kembali ke beranda. Kartu status menunjukkan **"N data belum terkirim"**. Data aman di ponsel.
6. **Matikan mode pesawat.** Sinkron berjalan sendiri, atau tekan **Sinkron sekarang**. Kartu berubah menjadi "Semua data sudah terkirim" (N2).
7. Buka **Sinkron** untuk melihat riwayat percobaan sinkron, termasuk yang gagal saat tanpa sinyal.

## Babak 2: Gudang menerima dan menimbang ulang (F3, R6)

Masalah di dokumen: berat yang tercatat di agen dan di gudang bisa berbeda tanpa ada yang menyadarinya.

1. Keluar (ikon di kanan atas), lalu masuk sebagai **GDG01**. Menu gudang berbeda dari menu agen (N4).
2. Buka **Terima Barang**. Daftarnya berisi pembelian yang belum diterima, termasuk transaksi dari babak 1.
3. Ketuk transaksi babak 1, lalu isi berat timbang ulang yang lebih kecil 3% dari berat nota. Aplikasi memberi **peringatan selisih lebih dari 2%** agar diperiksa.
4. Buka **Stok Gudang**. Stok bertambah, dan bagian "dalam perjalanan" menunjukkan pembelian yang belum diterima.

## Babak 3: Stock opname dan indikator MOV (F4, Soal 1)

Indikator MOV di dokumen adalah selisih stok fisik dibanding sistem tidak lebih dari 5%.

1. Buka **Stock Opname** lalu pilih Cengkeh. Tunjukkan riwayat opname demo dengan selisih sekitar 3–5%.
2. Isi hasil timbang fisik. Selisih (kg dan %) langsung terlihat, lengkap dengan tanda apakah masih memenuhi target 5%.
3. Simpan dengan pilihan **samakan stok sistem**. Penyesuaian tercatat sebagai mutasi beralasan dan tidak menimpa data lama (N3).

## Babak 4: Bukti untuk acceptance criteria (pengurus)

Ambil laporan iterasi 1 dari server. Akses ini hanya untuk peran pengurus, keuangan, atau gudang.

```bash
TOKEN=$(curl -s -X POST <server>/v1/masuk -d '{"kode":"PGR01","sandi":"<PIN>"}' | python -c "import sys,json;print(json.load(sys.stdin)['token'])")
curl -s -H "Authorization: Bearer $TOKEN" <server>/v1/laporan/iterasi1
curl -s -H "Authorization: Bearer $TOKEN" <server>/v1/laporan/pembelian.csv > pembelian.csv
```

- `sinkron_24_jam.persen` adalah persentase transaksi yang sampai ke server dalam 24 jam. Targetnya 95% dan pada data demo nilainya sekitar 96%.
- `durasi_catat_detik` adalah lama pencatatan per transaksi. Targetnya tidak lebih dari 3 menit.
- `pembelian.csv` dipakai untuk mencocokkan data aplikasi dengan nota kertas selama uji paralel. Targetnya minimal 98% cocok.

## Babak 5: Harga dan grade yang sama untuk semua (F7, F13)

Masalah di dokumen: harga dan penilaian mutu berbeda-beda antaragen, sehingga petani tidak percaya.

1. Masuk sebagai **PGR01**, lalu buka **Tabel Harga**. Harga per grade berlaku untuk semua agen, lengkap dengan riwayat perubahannya.
2. Tekan **Harga baru** dan umumkan harga baru, misalnya Pala grade B. Setelah sinkron, HP agen langsung memakai harga ini.
3. Buka **Standar Grade**. Pengurus bisa memperbarui kriteria dan memotret foto panduan dari aplikasi.
4. Buka **Uji Silang** dan catat grade dari pembeli untuk satu sampel. Kartu atas menunjukkan kesesuaian grading. Targetnya minimal 90%, dan data demo sekitar 92–95%.

## Babak 6: Slip langsung ke petani (F10, R6)

1. Masih sebagai PGR01, buka **Slip**. Setiap pembelian, pembatalan, dan pembayaran membuat slip dari server ke nomor HP petani.
2. Tunjukkan persentase slip terkirim (target minimal 95%) dan slip yang gagal karena petani tidak punya nomor HP.
3. Di HP agen (AGN01), buka nota dari babak 1, lalu ketuk **Rincian nota**. Bagian **Slip** menunjukkan bahwa slip sudah dikirim oleh server, jadi agen tidak bisa menahannya.

## Babak 7: Pembayaran lewat bank (F5, F6)

Masalah di dokumen: petani menunggu bayaran sekitar 8 hari. Target MOV adalah 5 hari.

1. Masuk sebagai **KEU01**, lalu buka **Pembayaran**. Tab **Siap disetujui** berisi pembelian yang sudah diterima gudang.
2. Centang beberapa transaksi, lalu tekan **Setujui**.
3. Di tab **Disetujui**, tekan **Ekspor ke bank**. Berkas transfer CSV dibuat dan bisa dibagikan (misalnya ke WhatsApp atau Drive) untuk diunggah ke internet banking.
4. Tekan **Simulasi bank** (hanya ada di server demo), atau **Impor mutasi** dengan berkas CSV mutasi bank. Transaksi yang cocok berubah menjadi **Dibayar**, dan petani menerima slip pembayaran.

## Babak 8: Indikator iterasi 2 dan akun (F9)

1. Sebagai PGR01 atau KEU01, buka **Indikator**:
   - kesesuaian grading (target minimal 90%),
   - selisih grade agen vs gudang (batas 10%),
   - slip terkirim (target minimal 95%),
   - rata-rata waktu bayar (target 8 hari, MOV 5 hari),
   - persentase transaksi pilot yang tercatat di aplikasi (target 50%).
2. Sebagai PGR01, buka **Akun**. Buat akun agen baru, misalnya `AGN09` untuk kecamatan Maluku, lalu masuk dengan akun itu. Akun bisa dinonaktifkan dan PIN-nya bisa diganti.

## Babak 9: Dari karung ke petani (F11, ADR 5)

Masalah di dokumen: pembeli menanyakan asal barang, tetapi koperasi tidak bisa menunjukkan petani dan lahannya.

1. Masuk sebagai GDG01, buka **Batch & Label QR** → tab **Siap dibatch**. Barang yang sudah diterima dikelompokkan per komoditas dan grade.
2. Pilih transaksi, ketuk **Bentuk batch**. Layar langsung menampilkan QR dan kode batch. Ini juga bisa dilakukan dalam mode pesawat.
3. Ketuk **Cetak / bagikan label (PDF)**. Tunjukkan bahwa label tidak memuat nama petani.
4. Gulir ke **Transaksi asal**: setiap nota menunjukkan petani, desa, dan lahannya. Ketuk satu petani untuk membuka datanya.
5. Buka **Telusuri Batch** → **Pindai QR label karung** dan arahkan kamera ke label (bisa dari layar laptop). Kalau label rusak, ketik kode di bawah QR.

## Babak 10: Pengiriman dan penolakan pembeli (F12, F8)

1. Sebagai GDG01, buka **Pengiriman** → **Kirim batch**. Isi pembeli, pilih batch, lalu **Buat surat jalan**. Stok gudang berkurang otomatis.
2. Buka pengiriman itu → **Catat hasil penerimaan pembeli**. Isi berat ditolak; aplikasi meminta alasan (kadar air, benda asing, ukuran, lainnya) sebelum menyimpan.
3. Persen tolak pengiriman tampil di daftar dan di detail.

## Babak 11: Uji telusur (indikator ketertelusuran ≥ 90%)

1. Sebagai PGR01, buka **Uji Telusur** → **Ambil sampel acak 30 batch**.
2. Buka satu batch dari sampel, ketuk **Catat hasil uji telusur**, pilih *Terlacak* atau *Tidak* dengan alasannya.
3. Ringkasan di atas layar menunjukkan persentase batch terlacak bulan ini.

## Babak 12: Dasbor MOV (F14, Soal 1)

1. Sebagai PGR01 atau KEU01, buka **Dasbor MOV**. Tujuh indikator tampil dengan nilai, target 3 bulan, target 6 bulan, dan statusnya. Data demo bulan terakhir mencapai target 6 bulan untuk ketujuh indikator.
2. Ganti bulan ke bulan sebelumnya untuk menunjukkan perbaikan dari waktu ke waktu.
3. Buka kartu **Penolakan mutu** untuk melihat Pareto alasan penolakan, dan kartu **Biaya per transaksi** untuk rinciannya.
4. Ketuk **Isi angka bulanan**: pengurus hanya bisa mengisi jumlah transaksi pilot dan survei, keuangan hanya komponen biaya (N4).
5. Ketuk ikon unduh untuk **Ekspor CSV** (N10) dan buka berkasnya di Excel atau Google Sheets. Kolom NIK, telepon, dan rekening tidak ada.

## Catatan

- Data demo fiktif dan ditandai `demo: true`. Untuk mengulang dari awal, kosongkan basis data lalu nyalakan ulang server dengan `NR_DEMO_PIN`.
- Setelah data server diulang dari awal (atau server lokal tanpa `DATABASE_URL` dinyalakan ulang), hapus data aplikasi di setiap HP (**Setelan → Aplikasi → NusaRempah → Penyimpanan → Hapus data**) lalu masuk lagi. Kalau tidak, HP melanjutkan posisi sinkron lama dan sebagian data baru tidak tertarik.
- Pada paket gratis Render, server tertidur setelah sekitar 15 menit tanpa akses. Buka `<server>/v1/sehat` 1 menit sebelum demo supaya server sudah bangun.
