"""Logo NusaRempah: kuncup cengkeh (komoditas utama koperasi) dengan daun,\ndi atas latar coklat rempah yang sama dengan warna tema aplikasi.\n\nMembutuhkan Pillow. Jalankan dari akar proyek: python tool/logo/buat_logo.py\n"""
import math
import sys
from PIL import Image, ImageDraw

COKLAT = (122, 74, 33)
COKLAT_TUA = (84, 48, 18)
KREM = (251, 243, 228)
KREM_GELAP = (232, 214, 186)
HIJAU = (150, 190, 110)

def bez(p0, p1, p2, n=40):
    return [((1-t)**2*p0[0]+2*(1-t)*t*p1[0]+t*t*p2[0], (1-t)**2*p0[1]+2*(1-t)*t*p1[1]+t*t*p2[1]) for t in (i/n for i in range(n+1))]

def bentuk():
    """Daftar (poligon, warna_isi, warna_garis) dalam koordinat 1024, sebelum diputar."""
    out = []
    # daun: lensa melengkung di kanan bawah tangkai
    a, b = (540, 820), (790, 600)
    daun = bez(a, (620, 590), b) + bez(b, (760, 790), a)[1:]
    out.append((daun, 'daun', None))
    out.append((bez(a, (680, 700), (760, 625)), None, 'urat'))
    # tangkai meruncing
    kiri = bez((458, 470), (480, 700), (498, 880))
    kanan = bez((526, 880), (546, 700), (566, 470))
    kiri = [(462, 470)] + kiri[1:]
    ujung = [(512 + 14*math.cos(t), 880 + 14*math.sin(t)) for t in (math.pi*i/12 for i in range(13))]
    out.append((kiri + ujung[::-1] + kanan, 'krem', None))
    # kelopak belakang kiri-kanan (mekar keluar seperti mahkota)
    kiri = bez((470, 500), (400, 470), (360, 330)) + bez((360, 330), (440, 380), (500, 440))[1:]
    kanan = [(1024 - x, y) for x, y in kiri]
    out.append((kiri, 'sepal', 'garis'))
    out.append((kanan, 'sepal', 'garis'))
    # kuncup bulat duduk di antara kelopak
    kuncup = [(512 + 92*math.cos(t), 345 + 92*math.sin(t)) for t in (2*math.pi*i/90 for i in range(90))]
    out.append((kuncup, 'krem', 'garis'))
    sorot = [(478 + 24*math.cos(t), 312 + 17*math.sin(t)) for t in (2*math.pi*i/40 for i in range(40))]
    out.append((sorot, 'putih', None))
    # kelopak depan kiri-kanan
    dk = bez((452, 505), (418, 450), (430, 375)) + bez((430, 375), (480, 420), (512, 490))[1:]
    dn = [(1024 - x, y) for x, y in dk]
    out.append((dk, 'sepal', 'garis'))
    out.append((dn, 'sepal', 'garis'))
    return out

def motif(ukuran, skala=1.0, satu_warna=None, sudut=-18):
    S = 4 * ukuran
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    k = S / 1024 * skala
    c, s = math.cos(math.radians(sudut)), math.sin(math.radians(sudut))
    def P(x, y):
        x, y = x - 512, y - 560  # pusat putar di tengah motif
        xr, yr = x*c - y*s, x*s + y*c
        return (S/2 + xr*k, S/2 + (yr + 48)*k)
    warna = {'sepal': KREM_GELAP, 'krem': KREM, 'daun': HIJAU, 'putih': (255, 255, 255), 'garis': COKLAT_TUA, 'urat': COKLAT_TUA}
    for poli, isi, garis in bentuk():
        pts = [P(x, y) for x, y in poli]
        if satu_warna is not None:
            if isi in ('krem', 'daun', 'sepal'):
                d.polygon(pts, fill=satu_warna)
            elif garis:
                d.line(pts, fill=(0, 0, 0, 0), width=int(9*k), joint='curve')
            continue
        if isi:
            d.polygon(pts, fill=warna[isi])
        if garis:
            d.line(pts + ([pts[0]] if isi else []), fill=warna[garis], width=int(9*k), joint='curve')
    return im.resize((ukuran, ukuran), Image.LANCZOS)

def latar(ukuran, bentuk='bulat'):
    S = 4 * ukuran
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    if bentuk == 'bulat':
        d.rounded_rectangle([0, 0, S-1, S-1], radius=int(S*0.22), fill=COKLAT)
    elif bentuk == 'lingkaran':
        d.ellipse([0, 0, S-1, S-1], fill=COKLAT)
    else:
        d.rectangle([0, 0, S, S], fill=COKLAT)
    return im.resize((ukuran, ukuran), Image.LANCZOS)

def ikon(ukuran, bentuk='bulat', skala=0.8):
    im = latar(ukuran, bentuk)
    im.alpha_composite(motif(ukuran, skala=skala))
    return im

def tulis_semua(akar):
    """Menulis ikon Android (biasa, adaptif, monokrom) dan aset logo aplikasi."""
    import os
    res = os.path.join(akar, 'android', 'app', 'src', 'main', 'res')
    kerapatan = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}
    for nama, f in kerapatan.items():
        folder = os.path.join(res, f'mipmap-{nama}')
        os.makedirs(folder, exist_ok=True)
        ikon(int(48 * f), skala=0.9).save(os.path.join(folder, 'ic_launcher.png'))
        ikon(int(48 * f), bentuk='lingkaran', skala=0.85).save(os.path.join(folder, 'ic_launcher_round.png'))
        ukuran = int(108 * f)  # lapisan ikon adaptif 108 dp, zona aman 66 dp
        motif(ukuran, skala=0.82).save(os.path.join(folder, 'ic_launcher_foreground.png'))
        motif(ukuran, skala=0.82, satu_warna=(255, 255, 255, 255)).save(os.path.join(folder, 'ic_launcher_monochrome.png'))
    os.makedirs(os.path.join(res, 'mipmap-anydpi-v26'), exist_ok=True)
    adaptif = ('<?xml version="1.0" encoding="utf-8"?>\n'
               '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
               '    <background android:drawable="@color/ic_launcher_background"/>\n'
               '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
               '    <monochrome android:drawable="@mipmap/ic_launcher_monochrome"/>\n'
               '</adaptive-icon>\n')
    for nama in ('ic_launcher', 'ic_launcher_round'):
        open(os.path.join(res, 'mipmap-anydpi-v26', f'{nama}.xml'), 'w', encoding='utf-8').write(adaptif)
    open(os.path.join(res, 'values', 'ic_launcher_background.xml'), 'w', encoding='utf-8').write(
        '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
        '    <color name="ic_launcher_background">#%02X%02X%02X</color>\n</resources>\n' % COKLAT)
    aset = os.path.join(akar, 'assets', 'logo')
    os.makedirs(aset, exist_ok=True)
    ikon(512, skala=0.9).save(os.path.join(aset, 'logo.png'))


if __name__ == "__main__":
    # Jalankan dari akar proyek: python tool/logo/buat_logo.py
    tulis_semua(sys.argv[1] if len(sys.argv) > 1 else '.')
