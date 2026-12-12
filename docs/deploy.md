# Deploy server untuk demo (Render + Neon, gratis)

Bagian ini menyimpang dari dokumen, khusus untuk keperluan demo. ADR 4 dan Soal 8 mengarahkan server produksi ke penyedia cloud di Indonesia. Untuk demo EAS dipakai paket gratis Render, region Singapura, dengan PostgreSQL di Neon, region Singapura. Kodenya tidak bergantung pada penyedia tertentu, sehingga server yang sama bisa dipindah ke penyedia lokal cukup dengan mengganti `DATABASE_URL`.

Semua akun dibuat atas nama Anda sendiri. Tidak ada kredensial yang ditulis di repositori.

## 1. Basis data di Neon

1. Daftar di neon.tech, lalu buat project baru dengan region **AWS Asia Pacific (Singapore)**.
2. Salin *connection string*, misalnya `postgresql://user:...@ep-xxx.ap-southeast-1.aws.neon.tech/neondb?sslmode=require`.
3. Server membuat tabelnya sendiri saat pertama kali menyala.

## 2. Server di Render

1. Unggah repositori ini ke GitHub, boleh sebagai repositori privat.
2. Di render.com pilih **New → Blueprint**, lalu pilih repositori ini. Render akan membaca `render.yaml`.
3. Isi variabel rahasia di dasbor:
   - `DATABASE_URL`: connection string dari Neon. Bagian `?sslmode=...` boleh dibiarkan.
   - `NR_DEMO_PIN`: PIN 6 angka untuk semua akun demo.
   - `NR_TOKEN_SECRET`: dibuat otomatis oleh Render.
4. Tunggu proses build selesai, kemudian buka `https://<nama-layanan>.onrender.com/v1/sehat`. Jawabannya harus `{"status":"ok"}`.

## 3. APK untuk HP

```bash
flutter build apk --debug --dart-define=NR_SERVER_URL=https://<nama-layanan>.onrender.com
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

## Catatan paket gratis

- Server Render tertidur setelah sekitar 15 menit tanpa akses, dan butuh sekitar 1 menit untuk bangun. Aplikasi tetap bisa dipakai offline selama menunggu, lalu sinkron otomatis setelah server bangun.
- Neon paket gratis cukup untuk data demo, yang ukurannya hanya beberapa MB.
