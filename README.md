# NusaRempah Digital

Aplikasi Android (Flutter) untuk Koperasi NusaRempah. Agen di desa mencatat pembelian rempah tanpa sinyal, gudang menerima barang dan menghitung stok, lalu data tersinkron ke server pusat saat ada jaringan. Sumber kebenaran untuk kode ini adalah dokumen **Rancangan Sistem** (`Varian_H_NusaRempah_RancanganSistem.pdf`, diserahkan bersama repositori ini). Dokumen itu menurunkan sistem dengan rantai problem → pemetaan interest → kebutuhan informasi (KI) → fungsi (F/N) → use case (UC-01–UC-22) → node WBS, dan memuat prompt yang dipakai untuk membangun setiap node. Jadwal, biaya, dan iterasi ada di dokumen Perencanaan Proyek (`Varian_H_NusaRempah.pdf`).

Ketertelusuran di kode:

- Setiap layar (`lib/fitur/**/layar_*.dart`) dan setiap endpoint server (`server/lib/src/api.dart`) mencantumkan kode use case-nya dalam komentar.
- Matriks hak akses per peran (Rancangan Sistem Bab 8.4) diuji di `test/unit/matriks_hak_akses_test.dart`.

Status:

- **Iterasi 1** selesai: F1–F4, N1–N5, N7, N9.
- **Iterasi 2** selesai: F5, F6, F7, F9, F10, F13, ditambah uji silang grading untuk acceptance criteria kesesuaian grading.
- **Iterasi 3** selesai: F8 (dipindah dari iterasi 2), F11, F12, F14, ditambah uji telusur 30 batch, ekspor CSV (N10), dan uji beban server.

## Isi repositori

| Folder | Isi |
|---|---|
| `lib/` | Aplikasi Flutter (Android). |
| `packages/protokol/` | Kontrak bersama aplikasi dan server dalam Dart murni: peran, entitas dan izinnya, format rekaman sinkron, aturan konflik R1. |
| `server/` | Server pusat (Dart `shelf`) dengan PostgreSQL, ditambah penyimpanan memori untuk pengembangan. |
| `test/` | Test aplikasi: `unit/`, `widget/`, dan `integrasi/`. Test integrasi memakai server asli di dalam proses. |
| `docs/` | Panduan demo dan deploy. |

## Kebutuhan

- Flutter 3.41 (Dart 3.11) dan Android SDK. Target minimal Android 7.0 (API 24).
- Docker (opsional), untuk menguji server dengan PostgreSQL di komputer sendiri.

## Menjalankan server lokal

```bash
cd server
dart pub get
# Rahasia diberikan lewat variabel lingkungan dan tidak pernah ditulis di kode.
export NR_TOKEN_SECRET="$(openssl rand -hex 32)"
export NR_DEMO_PIN=<PIN 6 angka pilihan Anda>    # mengisi data demo (fiktif)
dart run bin/server.dart                          # http://localhost:8080
```

Tanpa `DATABASE_URL`, server memakai penyimpanan memori, jadi data hilang setiap server dimatikan. Variabel lingkungan yang tersedia:

| Variabel | Wajib | Fungsi |
|---|---|---|
| `NR_TOKEN_SECRET` | ya | Rahasia untuk menandatangani token, minimal 32 karakter. |
| `DATABASE_URL` | tidak | Koneksi PostgreSQL, misalnya `postgres://user:sandi@host/db`. |
| `NR_DB_SSL` | tidak | Isi `0` untuk PostgreSQL lokal tanpa SSL. |
| `NR_DEMO_PIN` | tidak | Jika diisi, data contoh demo dibuat dengan PIN ini, hanya jika data demo belum ada. |
| `NR_ACUAN`, `NR_PIN_AWAL` | tidak | Data acuan (gudang, komoditas, akun awal) dari berkas JSON, contohnya `server/acuan.contoh.json`. |
| `PORT` | tidak | Port server, bawaan 8080. |

## Menjalankan aplikasi di HP Android

Alamat server bawaan ditanamkan saat build lewat `--dart-define`, bukan ditulis di kode. Alamat ini bisa diganti dari layar masuk (**Server: ...** → Uji → Simpan), misalnya untuk demo dengan laptop sebagai server lewat hotspot HP atau Cloudflare quick tunnel tanpa akun: jalankan `tool/demo_laptop.ps1`, lihat [docs/deploy.md](docs/deploy.md).

```bash
flutter pub get
# HP lewat kabel USB dengan server di laptop:
adb reverse tcp:8080 tcp:8080
flutter run --dart-define=NR_SERVER_URL=http://127.0.0.1:8080
# Server yang sudah di-deploy:
flutter build apk --debug --dart-define=NR_SERVER_URL=https://<nama-layanan>.onrender.com
```

APK debug ada di `build/app/outputs/flutter-apk/app-debug.apk`.

Akun demo: `AGN01` dan `AGN02` (agen Maluku), `GDG01` (gudang Maluku), `AGN11`/`GDG11` (Sulawesi Utara), `AGN21`/`GDG21` (NTT), `KEU01` (keuangan), dan `PGR01` (pengurus). Pengurus bisa menambah akun baru dari menu **Akun** (F9). Semuanya memakai PIN dari `NR_DEMO_PIN`. Skenario demo ada di [docs/demo.md](docs/demo.md).

## Test

```bash
flutter analyze && flutter test                 # aplikasi: unit, widget, integrasi
(cd server && dart analyze && dart test)        # server
(cd packages/protokol && dart analyze && dart test)
# Uji beban: 40 ponsel sinkron bersamaan ke server demo (lokal atau deploy).
(cd server && NR_DEMO_PIN=<pin> dart run tool/uji_beban.dart --url http://127.0.0.1:8080)
# Uji kontrak penyimpanan pada PostgreSQL sungguhan:
docker run -d --rm --name nr-pg -e POSTGRES_PASSWORD=<sandi> -p 55432:5432 postgres:16-alpine
(cd server && NR_TEST_DATABASE_URL=postgres://postgres:<sandi>@localhost:55432/postgres dart test)
```

## Deploy (demo EAS)

Server dijalankan di Render (paket gratis, Docker) dengan PostgreSQL di Neon (paket gratis, region Singapura). Langkahnya ada di [docs/deploy.md](docs/deploy.md), dan blueprint-nya di `render.yaml`.

## Catatan arsitektur

Dasar keputusan ada di Rancangan Sistem Bab 8.2 (ADR), yang sama dengan ADR Soal 5c dokumen Perencanaan Proyek.

- **Offline-first (ADR 2, N1).** Semua pencatatan ditulis lebih dulu ke SQLite di ponsel (drift), sehingga aplikasi tetap bisa dipakai tanpa sinyal.
- **Antrean kirim (outbox) dan sinkron periodik (ADR 6, N2).**
  - Setiap perubahan masuk antrean. Sinkron berjalan saat aplikasi dibuka, saat sinyal kembali, setiap 15 menit selama aplikasi terbuka, setiap sekitar 1 jam di latar belakang (WorkManager), dan lewat tombol manual.
  - Pengiriman dibagi dalam paket kecil agar tahan sinyal lemah.
  - Kirim ulang tidak menggandakan data, karena ID dibuat di perangkat (UUID) dan server bersifat idempoten.
- **Data terpusat (ADR 1).** Server menjadi sumber kebenaran dan menyimpan setiap versi rekaman. Penarikan data memakai kursor `seq`, dan setiap pengguna hanya menerima data kecamatannya, kecuali keuangan dan pengurus.
- **Catatan transaksi tidak diubah (N3).** Pembelian, penerimaan, mutasi, dan opname hanya ditambah. Koreksi dilakukan lewat pembatalan beralasan, dan setiap perubahan tercatat di audit log.
- **Konflik data master (R1, "data gudang menang").** Pemenangnya ditentukan oleh peringkat peran (pengurus > gudang > agen = keuangan). Jika peringkatnya sama, perubahan terbaru yang menang. Versi yang kalah disimpan di tabel konflik.
- **Hak akses per peran (N4).** Menu aplikasi menyesuaikan peran, dan server memeriksa ulang izin setiap kiriman. Identitas pengirim diambil dari token, bukan dari isi kiriman.
- **Keamanan data (N9).**
  - PIN di-hash dengan PBKDF2.
  - Token disimpan di Android Keystore (flutter_secure_storage).
  - NIK, nomor HP, dan nomor rekening petani dienkripsi AES-GCM di ponsel, dengan indeks HMAC untuk mendeteksi NIK ganda.
  - Cadangan otomatis Android dimatikan, dan koneksi ke server memakai HTTPS.
- **Mutu dan harga (F7, F13, R5).**
  - Grade, harga, dan foto sampel wajib ada di setiap pembelian.
  - Harga diambil dari tabel harga yang diumumkan pengurus, bukan diketik agen.
  - Server menolak pembelian yang harganya tidak sama dengan tabel yang berlaku saat transaksi.
  - Foto dikompres di ponsel (sisi terpanjang 1024 px) dan diunggah saat sinkron, sebelum rekamannya dikirim.
  - Kriteria grade A/B/C di data demo masih **CONTOH**, sampai standar resmi dari petugas mutu tersedia.
- **Slip ke petani (F10, R6).** Slip dibuat oleh server, bukan oleh HP agen, supaya agen tidak bisa mengubah atau menahannya. Saat ini pengiriman SMS/WhatsApp masih **disimulasikan**: server mencatat isi dan status kirim slip. Penyedia SMS/WA sungguhan bisa dipasang kemudian.
- **Pembayaran (F5, F6).**
  - Alurnya: diterima gudang → disetujui keuangan → diekspor ke berkas transfer bank (CSV) → dibayar, setelah mutasi bank diimpor dan dicocokkan lewat berita `NR-<no nota>` dan jumlahnya.
  - Setiap status disimpan sebagai peristiwa yang tidak diubah (N3).
  - Waktu bayar diukur dari penerimaan gudang sampai tanggal dana masuk di bank.
  - Fitur keuangan dan kelola akun butuh sinyal, karena langsung memanggil server.
- **Ketertelusuran (ADR 5, F11, F12, F8).**
  - Gudang membentuk batch dari pembelian yang sudah diterima. Satu batch hanya satu komoditas dan satu grade, dan satu pembelian hanya bisa masuk satu batch. Batch bisa dibentuk tanpa sinyal.
  - Label karung berisi QR (koreksi galat tinggi) dan kode batch tercetak besar sebagai cadangan. Label tidak memuat nama petani (N9); jejak batch → transaksi → petani → lahan hanya bisa dibuka lewat aplikasi.
  - Pengiriman ke pembeli membuat surat jalan dan mencatat stok keluar otomatis. Hasil penerimaan pembeli (diterima, ditolak, turun kelas, alasan) dicatat per batch dan menjadi dasar indikator penolakan mutu.
  - Uji telusur bulanan mengambil sampel acak 30 batch.
- **Dasbor MOV (F14).** Tujuh indikator Soal 1 dihitung server dari data transaksi, lengkap dengan target 3 dan 6 bulan, rincian, dan Pareto alasan penolakan. Angka yang tidak berasal dari transaksi (jumlah transaksi pilot menurut nota, survei transparansi, komponen biaya) diisi bulanan oleh peran yang berhak. Biaya cloud di atas batas memunculkan peringatan (N11). Dasbor butuh sinyal.
- **Ekspor terbuka (N10).** Petani, pembelian, batch, pengiriman, dan indikator bisa diekspor ke CSV. Ekspor tidak memuat NIK, telepon, dan rekening; laporan audit hanya untuk pengurus, dengan data pribadi disamarkan.
- **Lapisan kode.** Setiap fitur di `lib/fitur/<fitur>/` punya lapisan `domain` (entitas dan aturan, tanpa Flutter), `data` (repositori drift), dan `presentasi` (layar). Infrastruktur bersama ada di `lib/core` dan `lib/data`, dan injeksi dependensi memakai Riverpod di `lib/app/penyedia.dart`.
