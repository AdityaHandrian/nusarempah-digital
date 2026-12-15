<#
.SYNOPSIS
  Menjalankan server demo NusaRempah di laptop tanpa akun hosting apa pun.

.DESCRIPTION
  - Menyalakan server (penyimpanan memori + data demo) di port 8080.
  - Menampilkan alamat laptop di setiap jaringan (misalnya hotspot HP) untuk
    diisi di aplikasi: layar masuk -> "Server: ..." -> isi alamat -> Uji -> Simpan.
  - Dengan -Tunnel: menjalankan Cloudflare quick tunnel (tanpa akun) sehingga
    HP bisa memakai data seluler. Alamat trycloudflare berubah setiap kali.

  PIN akun demo tidak ditulis di repo. Berikan lewat -Pin atau $env:NR_DEMO_PIN.

.EXAMPLE
  $env:NR_DEMO_PIN = '<6 angka>'; .\tool\demo_laptop.ps1
.EXAMPLE
  .\tool\demo_laptop.ps1 -Pin <6 angka> -Tunnel
#>
param(
  [string]$Pin = $env:NR_DEMO_PIN,
  [int]$Port = 8080,
  [switch]$Tunnel
)

$ErrorActionPreference = 'Stop'
$akar = Split-Path -Parent $PSScriptRoot
$folderServer = Join-Path $akar 'server'
$folderLog = Join-Path $env:TEMP 'nusarempah-demo'
New-Item -ItemType Directory -Force $folderLog | Out-Null

if ($Pin -notmatch '^\d{6}$') {
  throw 'PIN demo harus 6 angka. Berikan lewat -Pin atau $env:NR_DEMO_PIN.'
}

function Get-PemilikPort([int]$p) {
  Get-NetTCPConnection -LocalPort $p -State Listen -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique
}

function Stop-ServerDemo {
  foreach ($id in (Get-PemilikPort $Port)) {
    try { Stop-Process -Id $id -Force -ErrorAction Stop } catch {}
  }
}

if (Get-PemilikPort $Port) {
  throw "Port $Port sudah dipakai program lain. Matikan dulu, atau pakai -Port lain."
}

# Rahasia token dibuat acak setiap kali server dinyalakan (tidak disimpan).
$acak = New-Object byte[] 32
[System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($acak)
$env:NR_TOKEN_SECRET = -join ($acak | ForEach-Object { $_.ToString('x2') })
$env:NR_DEMO_PIN = $Pin
# Tombol pilih peran di layar masuk. Dimatikan saat server dibuka ke internet.
$env:NR_DEMO_MASUK_CEPAT = if ($Tunnel) { '0' } else { '1' }
$env:PORT = "$Port"
Remove-Item Env:DATABASE_URL -ErrorAction SilentlyContinue

$proses = @()
try {
  Write-Host 'Menyalakan server demo...'
  # dart di PATH Flutter adalah dart.bat; Start-Process dengan pengalihan log
  # butuh berkas .exe, jadi pakai dart.exe dari SDK di dalam Flutter.
  $dart = (Get-Command dart -ErrorAction Stop).Source
  $dartExe = Join-Path (Split-Path $dart) 'cache\dart-sdk\bin\dart.exe'
  if (-not (Test-Path $dartExe)) { $dartExe = $dart }
  $proses += Start-Process $dartExe -ArgumentList 'run', 'bin/server.dart' -WorkingDirectory $folderServer -PassThru -WindowStyle Hidden `
    -RedirectStandardOutput (Join-Path $folderLog 'server.log') -RedirectStandardError (Join-Path $folderLog 'server-galat.log')

  $siap = $false
  for ($i = 0; $i -lt 120 -and -not $siap; $i++) {
    Start-Sleep -Seconds 1
    try { $siap = (Invoke-RestMethod "http://127.0.0.1:$Port/v1/sehat" -TimeoutSec 2).status -eq 'ok' } catch {}
  }
  if (-not $siap) { throw "Server tidak menyala. Lihat log di $folderLog" }

  Write-Host ''
  Write-Host '=== Server NusaRempah siap ===' -ForegroundColor Green
  Write-Host 'Isi salah satu alamat ini di aplikasi (layar masuk -> "Server: ..."):'
  $ip = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
    Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.AddressState -eq 'Preferred' }
  foreach ($a in $ip) {
    Write-Host ("  http://{0}:{1}    ({2})" -f $a.IPAddress, $Port, $a.InterfaceAlias) -ForegroundColor Cyan
  }
  Write-Host "  http://127.0.0.1:$Port    (HP lewat kabel USB: adb reverse tcp:$Port tcp:$Port)"

  if (-not (Get-NetFirewallRule -DisplayName "NusaRempah $Port" -ErrorAction SilentlyContinue)) {
    Write-Host ''
    Write-Host "Firewall: aturan 'NusaRempah $Port' belum ada. HP lewat hotspot/Wi-Fi bisa terblokir." -ForegroundColor Yellow
    Write-Host 'Jalankan sekali di PowerShell "Run as administrator":'
    Write-Host "  New-NetFirewallRule -DisplayName 'NusaRempah $Port' -Direction Inbound -Protocol TCP -LocalPort $Port -Action Allow -Profile Private,Public"
  }

  if ($Tunnel) {
    $folderBin = Join-Path $PSScriptRoot 'bin'
    $cf = Join-Path $folderBin 'cloudflared.exe'
    if (-not (Test-Path $cf)) {
      New-Item -ItemType Directory -Force $folderBin | Out-Null
      Write-Host ''
      Write-Host 'Mengunduh cloudflared (rilis resmi Cloudflare di GitHub)...'
      [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
      Invoke-WebRequest 'https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe' -OutFile $cf -UseBasicParsing
    }
    $logCf = Join-Path $folderLog 'tunnel.log'
    Remove-Item $logCf -ErrorAction SilentlyContinue
    $proses += Start-Process $cf -ArgumentList 'tunnel', '--no-autoupdate', '--url', "http://localhost:$Port" -PassThru -WindowStyle Hidden `
      -RedirectStandardOutput (Join-Path $folderLog 'tunnel-out.log') -RedirectStandardError $logCf
    $url = $null
    for ($i = 0; $i -lt 60 -and -not $url; $i++) {
      Start-Sleep -Seconds 1
      if (Test-Path $logCf) {
        $m = Select-String -Path $logCf -Pattern 'https://[a-z0-9-]+\.trycloudflare\.com' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($m) { $url = $m.Matches[0].Value }
      }
    }
    if ($url) {
      Write-Host ''
      Write-Host 'Alamat internet (HP boleh pakai data seluler):' -ForegroundColor Green
      Write-Host "  $url" -ForegroundColor Cyan
    } else {
      Write-Host "Tunnel belum memberi alamat. Lihat $logCf" -ForegroundColor Yellow
    }
  }

  Write-Host ''
  Write-Host 'Data tersimpan di memori: hilang saat server dimatikan, dan data demo dibuat ulang saat dinyalakan lagi.'
  Write-Host 'Tekan Ctrl+C untuk mematikan server.'
  while ($true) {
    Start-Sleep -Seconds 2
    if (-not (Get-PemilikPort $Port)) { throw "Server berhenti. Lihat log di $folderLog" }
  }
}
finally {
  foreach ($p in $proses) { try { Stop-Process -Id $p.Id -Force -ErrorAction Stop } catch {} }
  Stop-ServerDemo
  Write-Host 'Server demo dimatikan.'
}
