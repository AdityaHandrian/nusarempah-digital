# Server untuk demo

Ada dua cara. Cara A tidak butuh akun apa pun; laptop menjadi server. Cara B menaruh server di internet (Render + Neon) dan butuh dua akun.

# A. Demo tanpa akun: laptop sebagai server

Server berjalan di laptop dengan penyimpanan memori dan data demo. HP menjangkau laptop lewat salah satu jalur berikut. Alamat server diisi langsung di aplikasi, jadi APK tidak perlu dibangun ulang saat alamat berubah.

| Jalur | Butuh internet | Catatan |
|---|---|---|
| **Hotspot HP** (disarankan) | tidak | Laptop tersambung ke hotspot HP. Tidak terpengaruh Wi-Fi kampus yang memblokir koneksi antarperangkat. |
| Wi-Fi yang sama | tidak | Sering diblokir di Wi-Fi kampus atau publik. |
| Cloudflare quick tunnel (`-Tunnel`) | ya | Tanpa akun. HP boleh memakai data seluler. Alamat `https://<acak>.trycloudflare.com` berubah setiap kali dijalankan; layanan ini untuk uji coba, tanpa jaminan ketersediaan. |
| Kabel USB | tidak | `adb reverse tcp:8080 tcp:8080`, alamat `http://127.0.0.1:8080`. |

## Sekali saja: izinkan port 8080 di firewall Windows

Buka PowerShell dengan **Run as administrator**, lalu jalankan:

```powershell
New-NetFirewallRule -DisplayName 'NusaRempah 8080' -Direction Inbound -Protocol TCP -LocalPort 8080 -Action Allow -Profile Private,Public
```

## Setiap demo

1. Nyalakan hotspot di HP, lalu sambungkan laptop ke hotspot itu.
2. Di folder proyek, jalankan:
   ```powershell
   $env:NR_DEMO_PIN = '<PIN 6 angka>'
   .\tool\demo_laptop.ps1            # tambahkan -Tunnel untuk alamat internet
   ```
   Skrip menyalakan server, lalu menampilkan alamat laptop di setiap jaringan, misalnya `http://192.168.x.x:8080`. Kalau PowerShell menolak menjalankan skrip, jalankan dulu `Set-ExecutionPolicy -Scope Process Bypass` di jendela itu.
3. Di HP, buka aplikasi. Di layar masuk ketuk **Server: ...**, isi alamat dari skrip, ketuk **Uji** sampai muncul "Server tersambung.", lalu **Simpan**.
4. Masuk dengan akun demo.

Catatan:
- Laptop harus tetap menyala selama demo. Ctrl+C mematikan server.
- Data ada di memori. Saat server dinyalakan lagi, data demo dibuat ulang. Setelah itu ganti alamat server di HP, atau hapus data aplikasi, supaya HP tidak memakai posisi sinkron lama.
- Mengganti server menghapus data di HP yang berasal dari server lama. Penggantian ditolak kalau masih ada data yang belum terkirim.

# B. Server di internet (Render + Neon, gratis, butuh akun)

Bagian ini menyimpang dari dokumen, khusus untuk keperluan demo. ADR 4 dan Soal 8 mengarahkan server produksi ke penyedia cloud di Indonesia. Untuk demo EAS dipakai paket gratis Render, region Singapura, dengan PostgreSQL di Neon, region Singapura. Kodenya tidak bergantung pada penyedia tertentu, sehingga server yang sama bisa dipindah ke penyedia lokal cukup dengan mengganti `DATABASE_URL`.

Semua akun dibuat atas nama Anda sendiri. Tidak ada kredensial yang ditulis di repositori.

## B1. Basis data di Neon

1. Daftar di neon.tech, lalu buat project baru dengan region **AWS Asia Pacific (Singapore)**.
2. Salin *connection string*, misalnya `postgresql://user:...@ep-xxx.ap-southeast-1.aws.neon.tech/neondb?sslmode=require`.
3. Server membuat tabelnya sendiri saat pertama kali menyala.

## B2. Server di Render

1. Unggah repositori ini ke GitHub, boleh sebagai repositori privat.
2. Di render.com pilih **New → Blueprint**, lalu pilih repositori ini. Render akan membaca `render.yaml`.
3. Isi variabel rahasia di dasbor:
   - `DATABASE_URL`: connection string dari Neon. Bagian `?sslmode=...` boleh dibiarkan.
   - `NR_DEMO_PIN`: PIN 6 angka untuk semua akun demo.
   - `NR_TOKEN_SECRET`: dibuat otomatis oleh Render.
4. Tunggu proses build selesai, kemudian buka `https://<nama-layanan>.onrender.com/v1/sehat`. Jawabannya harus `{"status":"ok"}`.

## B3. APK untuk HP

```bash
flutter build apk --debug --dart-define=NR_SERVER_URL=https://<nama-layanan>.onrender.com
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

Alamat ini hanya bawaan; tetap bisa diganti dari layar masuk.

## Catatan paket gratis

- Server Render tertidur setelah sekitar 15 menit tanpa akses, dan butuh sekitar 1 menit untuk bangun. Aplikasi tetap bisa dipakai offline selama menunggu, lalu sinkron otomatis setelah server bangun.
- Neon paket gratis cukup untuk data demo, yang ukurannya hanya beberapa MB.
