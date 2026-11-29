# Yeni kitaplar için yazısız kapak illüstrasyonları (mevcut kapaklarla aynı tarz: gökyüzü degradesi, yumuşak ışık,
# koyu siluet, alt kısımda yazı için koyu zemin, hafif kâğıt dokusu). Çıktı: assets/covers/<id>.jpg (600x870)
# Çalıştır: python scripts/covers.py
import math, os, random
from PIL import Image, ImageDraw, ImageFilter, ImageChops
W, H = 1200, 1740  # 2x çizip küçültülür (yumuşak kenarlar)
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'assets', 'covers')

def hexc(h, a=255):
    h = h.lstrip('#'); return tuple(int(h[i:i + 2], 16) for i in (0, 2, 4)) + (a,)

def mix(a, b, t): return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))

def sky(top, bottom, horizon=0.7):
    a, b = hexc(top), hexc(bottom)
    im = Image.new('RGBA', (W, H))
    d = ImageDraw.Draw(im)
    for y in range(H):
        t = min(1, y / (H * horizon))
        d.line([(0, y), (W, y)], fill=mix(a, b, t ** 1.2) + (255,))
    return im

def layer(): return Image.new('RGBA', (W, H), (0, 0, 0, 0))

def paste(base, lay, blur=0):
    if blur: lay = lay.filter(ImageFilter.GaussianBlur(blur))
    return Image.alpha_composite(base, lay)

def glow(base, x, y, r, color, alpha=150):
    l = layer(); d = ImageDraw.Draw(l)
    for k in range(12, 0, -1):
        rr = r * k / 12
        d.ellipse([x - rr, y - rr, x + rr, y + rr], fill=hexc(color, int(alpha * (1 - k / 13) ** 2)))
    return paste(base, l, r * 0.25)

def disc(base, x, y, r, color, blur=2):
    l = layer(); ImageDraw.Draw(l).ellipse([x - r, y - r, x + r, y + r], fill=hexc(color)); return paste(base, l, blur)

def clouds(base, specs, color, alpha=140):
    l = layer(); d = ImageDraw.Draw(l)
    for (cx, cy, w) in specs:
        for dx, dy, s in [(-0.35, 0.05, 0.42), (0, -0.08, 0.5), (0.32, 0.04, 0.4), (0.05, 0.1, 0.62)]:
            rw, rh = w * s, w * s * 0.42
            d.ellipse([cx + dx * w - rw, cy + dy * w - rh, cx + dx * w + rw, cy + dy * w + rh], fill=hexc(color, alpha))
    return paste(base, l, 10)

def stars(base, n, color='#FFF4D8', ymax=0.55, seed=1):
    rnd = random.Random(seed); l = layer(); d = ImageDraw.Draw(l)
    for _ in range(n):
        x, y, r = rnd.random() * W, rnd.random() * H * ymax, rnd.choice([1.5, 2, 2.5, 3.5])
        d.ellipse([x - r, y - r, x + r, y + r], fill=hexc(color, rnd.randint(120, 230)))
    return paste(base, l, 0.6)

def poly(base, pts, color, blur=1.2, alpha=255):
    l = layer(); ImageDraw.Draw(l).polygon([(x * W, y * H) for x, y in pts], fill=hexc(color, alpha)); return paste(base, l, blur)

def hills(base, y0, amp, color, seed=0, freq=2.0, blur=1.5):
    rnd = random.Random(seed); ph = rnd.random() * 6
    pts = [(0, 1)] + [(x / 100, y0 + amp * math.sin(x / 100 * math.pi * freq + ph) + amp * 0.4 * math.sin(x / 100 * 7 + ph * 2)) for x in range(101)] + [(1, 1)]
    return poly(base, pts, color, blur)

def ground(base, y0, color):
    return poly(base, [(0, y0 + 0.004), (0.3, y0 - 0.006), (0.7, y0 + 0.005), (1, y0 - 0.003), (1, 1), (0, 1)], color)

def rect(base, x0, y0, x1, y1, color, blur=1, alpha=255):
    l = layer(); ImageDraw.Draw(l).rectangle([x0 * W, y0 * H, x1 * W, y1 * H], fill=hexc(color, alpha)); return paste(base, l, blur)

def ell(base, x0, y0, x1, y1, color, blur=1, width=0, alpha=255):
    l = layer(); d = ImageDraw.Draw(l)
    if width: d.ellipse([x0 * W, y0 * H, x1 * W, y1 * H], outline=hexc(color, alpha), width=width)
    else: d.ellipse([x0 * W, y0 * H, x1 * W, y1 * H], fill=hexc(color, alpha))
    return paste(base, l, blur)

def line(base, pts, color, width, blur=1, alpha=255):
    l = layer(); ImageDraw.Draw(l).line([(x * W, y * H) for x, y in pts], fill=hexc(color, alpha), width=width, joint='curve'); return paste(base, l, blur)

def tree(base, x, y, s, color):  # yuvarlak taçlı ağaç
    base = rect(base, x - 0.006 * s, y - 0.05 * s, x + 0.006 * s, y, color)
    return ell(base, x - 0.045 * s, y - 0.12 * s, x + 0.045 * s, y - 0.035 * s, color, 1.5)

def poplar(base, x, y, s, color):
    return ell(base, x - 0.016 * s, y - 0.2 * s, x + 0.016 * s, y + 0.005, color, 1.5)

def cypress(base, x, y, s, color):
    return poly(base, [(x, y - 0.22 * s), (x + 0.022 * s, y - 0.08 * s), (x + 0.016 * s, y), (x - 0.016 * s, y), (x - 0.022 * s, y - 0.08 * s)], color, 1.5)

def finish(base, name, vignette=0.55):
    # kâğıt dokusu + kenar kararması
    rnd = random.Random(7)
    noise = Image.effect_noise((W // 4, H // 4), 40).resize((W, H), Image.BICUBIC).convert('L')
    tex = Image.merge('RGBA', [noise, noise, noise, Image.new('L', (W, H), 22)])
    base = Image.alpha_composite(base, tex)
    v = Image.new('L', (W, H), 0); dv = ImageDraw.Draw(v)
    for k in range(40):
        t = k / 40; dv.rectangle([W * t * 0.18, H * t * 0.12, W * (1 - t * 0.18), H * (1 - t * 0.12)], fill=int(255 * t))
    v = v.filter(ImageFilter.GaussianBlur(120))
    dark = Image.new('RGBA', (W, H), (12, 8, 6, 255))
    mask = ImageChops.invert(v).point(lambda p: int(p * vignette))
    base = Image.composite(dark, base, mask)
    base.convert('RGB').resize((600, 870), Image.LANCZOS).save(os.path.join(OUT, f'{name}.jpg'), quality=86)
    print('✔', name)

BOTTOM = 0.74  # bunun altı koyu zemin (kitap adı oraya yazılır)

# 1) Değirmen — su değirmeni, çark, dere; akşam
def degirmen():
    b = sky('#3A2014', '#D88A4A'); b = glow(b, 0.72 * W, 0.42 * H, 260, '#FFD49A', 170)
    b = clouds(b, [(0.3 * W, 0.2 * H, 420), (0.75 * W, 0.12 * H, 300)], '#F2B27A', 90)
    b = hills(b, 0.6, 0.02, '#5A3422', 3, 1.5)
    C = '#24160F'
    b = poly(b, [(0.18, 0.66), (0.18, 0.47), (0.36, 0.38), (0.54, 0.47), (0.54, 0.66)], C)  # ev
    b = rect(b, 0.27, 0.53, 0.31, 0.58, '#F7C57E', 2)  # ışıklı pencere
    b = ell(b, 0.47, 0.44, 0.75, 0.63, C, 1, 26)  # çark
    for k in range(12):
        a = k * math.pi / 6; cx, cy = 0.61, 0.535
        b = line(b, [(cx, cy), (cx + 0.13 * math.cos(a) * 1.0, cy + 0.09 * math.sin(a))], C, 12)
        b = rect(b, cx + 0.135 * math.cos(a) - 0.012, cy + 0.093 * math.sin(a) - 0.009, cx + 0.135 * math.cos(a) + 0.012, cy + 0.093 * math.sin(a) + 0.009, C)
    b = line(b, [(0.75, 0.42), (0.98, 0.4)], C, 22)  # oluk
    b = poplar(b, 0.1, 0.66, 1.2, C); b = poplar(b, 0.88, 0.66, 1.0, C)
    b = ground(b, 0.65, '#2A1A12')
    b = poly(b, [(0, 0.7), (0.4, 0.68), (1, 0.71), (1, 0.75), (0, 0.76)], '#C98A55', 3, 120)  # dere
    b = ground(b, BOTTOM, '#1A100B')
    finish(b, 'degirmen')

# 2) Kağnı — öküz arabası, yaşlı kadın, bozkır
def kagni():
    b = sky('#4A3018', '#E8B060'); b = glow(b, 0.3 * W, 0.5 * H, 230, '#FFE2A8', 190)
    b = disc(b, 0.3 * W, 0.5 * H, 70, '#FFE9C0', 3)
    b = hills(b, 0.6, 0.015, '#7A5430', 5, 1.2)
    C = '#2A1C10'
    b = ground(b, 0.66, '#3A2816')
    b = poly(b, [(0.38, 0.62), (0.78, 0.62), (0.8, 0.585), (0.36, 0.585)], C)  # araba kasası
    for x in (0.42, 0.74): b = line(b, [(x, 0.585), (x - 0.01, 0.53)], C, 9)
    b = ell(b, 0.47, 0.59, 0.61, 0.69, C, 1, 18); b = line(b, [(0.54, 0.64), (0.54, 0.64)], C, 30)
    for k in range(6):
        a = k * math.pi / 3; b = line(b, [(0.54, 0.64), (0.54 + 0.06 * math.cos(a), 0.64 + 0.045 * math.sin(a))], C, 8)
    b = line(b, [(0.38, 0.6), (0.24, 0.6)], C, 12)  # oku
    b = poly(b, [(0.06, 0.6), (0.24, 0.585), (0.27, 0.6), (0.26, 0.64), (0.07, 0.645)], C)  # öküz gövde
    b = poly(b, [(0.24, 0.585), (0.3, 0.59), (0.31, 0.615), (0.27, 0.62)], C)  # baş
    b = line(b, [(0.27, 0.59), (0.25, 0.57)], C, 6); b = line(b, [(0.29, 0.59), (0.31, 0.57)], C, 6)
    for x in (0.09, 0.13, 0.2, 0.24): b = rect(b, x, 0.635, x + 0.014, 0.68, C)
    b = poly(b, [(0.83, 0.68), (0.85, 0.6), (0.865, 0.585), (0.88, 0.6), (0.9, 0.68)], C)  # kadın
    b = disc(b, 0.866 * W, 0.575 * H, 22, C)
    b = ground(b, BOTTOM, '#1C130B')
    finish(b, 'kagni')

# 3) Yeni Dünya — köye giden asfalt yol, kavaklar, kerpiç evler; sabah
def yeni_dunya():
    b = sky('#24403A', '#CFE0B8'); b = glow(b, 0.5 * W, 0.56 * H, 300, '#FFF3C8', 170)
    b = clouds(b, [(0.25 * W, 0.18 * H, 380), (0.8 * W, 0.25 * H, 320)], '#E8F0D8', 80)
    b = hills(b, 0.58, 0.012, '#6E8A6A', 2, 1.4)
    C = '#1E2E28'
    for x, w, h in [(0.56, 0.08, 0.035), (0.65, 0.1, 0.03), (0.76, 0.07, 0.04)]: b = rect(b, x, 0.6 - h, x + w, 0.6, '#3E5248')
    for x in (0.6, 0.62, 0.86, 0.9): b = poplar(b, x, 0.6, 0.6, '#2E4238')
    b = ground(b, 0.6, '#34483E')
    b = poly(b, [(0.47, 0.6), (0.53, 0.6), (0.85, BOTTOM), (0.15, BOTTOM)], '#222A26', 1.5)  # yol
    for k in range(6):
        y0 = 0.61 + k * 0.022; w = 0.002 + k * 0.0015
        b = rect(b, 0.5 - w, y0, 0.5 + w, y0 + 0.008 + k * 0.002, '#D8D2A8', 1, 200)
    b = poplar(b, 0.12, 0.7, 1.4, C); b = poplar(b, 0.2, 0.68, 1.1, C); b = tree(b, 0.9, 0.7, 1.3, C)
    b = ground(b, BOTTOM, '#141C18')
    finish(b, 'yeni-dunya')

# 4) Sırça Köşk — tepedeki cam saray, gece
def sirca_kosk():
    b = sky('#140F28', '#5A4A8A'); b = stars(b, 160, seed=4)
    b = glow(b, 0.5 * W, 0.47 * H, 330, '#C8E0FF', 160)
    b = hills(b, 0.62, 0.03, '#2A2448', 6, 1.0)
    G = '#BFD8FF'
    b = ell(b, 0.32, 0.36, 0.68, 0.6, G, 2, 0, 90)  # cam kubbe
    b = rect(b, 0.3, 0.48, 0.7, 0.62, G, 2, 70)
    for x in [0.34, 0.42, 0.5, 0.58, 0.66]: b = line(b, [(x, 0.49), (x, 0.62)], '#EAF3FF', 5, 1, 170)
    b = ell(b, 0.32, 0.36, 0.68, 0.6, '#EAF3FF', 1, 6, 200)
    b = line(b, [(0.3, 0.48), (0.7, 0.48)], '#EAF3FF', 6, 1, 200)
    b = line(b, [(0.5, 0.36), (0.5, 0.31)], '#EAF3FF', 6, 1, 220)
    b = ground(b, 0.62, '#1C1834')
    C = '#0E0B1C'
    for x in (0.12, 0.2, 0.82, 0.9): b = poly(b, [(x - 0.03, 0.7), (x, 0.66), (x + 0.03, 0.7)], C)  # köy evleri
    b = ground(b, 0.69, C)
    b = ground(b, BOTTOM, '#0A0814')
    finish(b, 'sirca-kosk')

# 5) Semaver — semaver ve İstanbul silueti, deniz
def semaver():
    b = sky('#16323C', '#7FB0B4'); b = glow(b, 0.68 * W, 0.4 * H, 200, '#FFF0C8', 150)
    b = clouds(b, [(0.3 * W, 0.16 * H, 360)], '#D8EEEE', 80)
    S = '#2E4C54'
    b = poly(b, [(0, 0.56), (0.1, 0.55), (0.1, 0.53), (0.14, 0.53), (0.14, 0.555), (0.3, 0.55), (0.62, 0.555), (0.62, 0.53), (0.7, 0.53), (0.7, 0.555), (1, 0.56), (1, 0.6), (0, 0.6)], S)
    b = ell(b, 0.18, 0.47, 0.32, 0.57, S, 1.2); b = line(b, [(0.15, 0.56), (0.15, 0.46)], S, 8); b = line(b, [(0.35, 0.56), (0.35, 0.46)], S, 8)
    b = poly(b, [(0.79, 0.56), (0.79, 0.45), (0.8, 0.42), (0.82, 0.405), (0.84, 0.42), (0.85, 0.45), (0.85, 0.56)], S)  # Galata
    b = rect(b, 0, 0.58, 1, 0.66, '#4E8288', 2)  # deniz
    for k in range(6): b = line(b, [(0.55 + k * 0.03, 0.6 + k * 0.01), (0.62 + k * 0.03, 0.6 + k * 0.01)], '#FFF0C8', 4, 1, 120)
    C = '#14262C'
    b = poly(b, [(0.36, 0.72), (0.4, 0.66), (0.37, 0.58), (0.4, 0.52), (0.6, 0.52), (0.63, 0.58), (0.6, 0.66), (0.64, 0.72)], C)  # semaver gövdesi
    b = rect(b, 0.43, 0.48, 0.57, 0.52, C); b = poly(b, [(0.45, 0.48), (0.55, 0.48), (0.53, 0.44), (0.47, 0.44)], C)
    b = ell(b, 0.465, 0.41, 0.535, 0.45, C)  # demlik
    b = line(b, [(0.385, 0.55), (0.35, 0.545), (0.35, 0.575), (0.38, 0.58)], C, 10)
    b = line(b, [(0.615, 0.55), (0.65, 0.545), (0.65, 0.575), (0.62, 0.58)], C, 10)
    b = rect(b, 0.48, 0.63, 0.52, 0.65, C)
    b = poly(b, [(0.5, 0.405), (0.49, 0.37), (0.51, 0.33), (0.5, 0.29)], '#E8F4F2', 6, 60)  # buhar
    b = ground(b, BOTTOM, '#0E1A1E')
    finish(b, 'semaver')

# 6) Jinlar bazmi — gece, eski ev, ışıklı pencere, dans eden ışıklar
def jinlar_bazmi():
    b = sky('#160C0C', '#5A2A24'); b = stars(b, 90, seed=9)
    b = disc(b, 0.78 * W, 0.18 * H, 60, '#F6E2B8', 2); b = glow(b, 0.78 * W, 0.18 * H, 160, '#F6E2B8', 90)
    C = '#120909'
    b = hills(b, 0.6, 0.015, '#2A1412', 8, 1.3)
    b = poly(b, [(0.22, 0.66), (0.22, 0.5), (0.5, 0.42), (0.78, 0.5), (0.78, 0.66)], C)
    b = rect(b, 0.42, 0.53, 0.5, 0.6, '#FFB866', 2); b = glow(b, 0.46 * W, 0.565 * H, 120, '#FFB866', 100)
    rnd = random.Random(3)
    for _ in range(9):
        x, y = rnd.uniform(0.15, 0.85), rnd.uniform(0.3, 0.6)
        b = glow(b, x * W, y * H, rnd.uniform(25, 45), '#9FFFD8', 160); b = disc(b, x * W, y * H, 7, '#E8FFF4', 2)
    b = tree(b, 0.1, 0.68, 1.4, C); b = tree(b, 0.9, 0.68, 1.1, C)
    b = ground(b, 0.66, C)
    b = ground(b, BOTTOM, '#0C0606')
    finish(b, 'jinlar-bazmi')

# 7) Navoiy g‘azallari — mavi kubbeler, minare, hilal, gül
def navoiy():
    b = sky('#0E1A3A', '#4A6AA8'); b = stars(b, 120, seed=11)
    b = disc(b, 0.72 * W, 0.2 * H, 70, '#FFF0C0', 2); b = disc(b, 0.75 * W, 0.19 * H, 62, '#1A2A50', 2)  # hilal
    D = '#1A2850'
    b = ell(b, 0.3, 0.38, 0.62, 0.56, '#2E5AA0', 1.5); b = rect(b, 0.28, 0.47, 0.64, 0.66, D)
    for k in range(10): b = line(b, [(0.32 + k * 0.03, 0.4 + abs(4.5 - k) * 0.012), (0.32 + k * 0.03, 0.47)], '#4E80C8', 4, 1, 160)
    b = line(b, [(0.46, 0.38), (0.46, 0.34)], '#E8D8A0', 6)
    b = rect(b, 0.12, 0.34, 0.17, 0.66, D); b = rect(b, 0.11, 0.42, 0.18, 0.44, D); b = poly(b, [(0.115, 0.34), (0.145, 0.3), (0.175, 0.34)], D)
    b = rect(b, 0.4, 0.55, 0.52, 0.66, '#0E1630')  # kapı kemeri
    b = ell(b, 0.4, 0.52, 0.52, 0.58, '#0E1630')
    b = rect(b, 0.74, 0.5, 0.9, 0.66, D); b = ell(b, 0.74, 0.44, 0.9, 0.56, '#2E5AA0', 1.5)
    b = ground(b, 0.66, '#121C3A')
    b = line(b, [(0.5, BOTTOM - 0.005), (0.5, 0.68)], '#2A4A2A', 7)  # gül
    b = disc(b, 0.5 * W, 0.675 * H, 22, '#D84A5A', 2)
    b = ground(b, BOTTOM, '#0A1024')
    finish(b, 'navoiy-gazallari')

# 8) Furqat, Muqimiy, Ogahiy — bahçe, eyvan kemeri, selviler
def furqat():
    b = sky('#1E2A16', '#B8C88A'); b = glow(b, 0.5 * W, 0.42 * H, 260, '#FFF4C8', 150)
    C = '#1C2414'
    b = poly(b, [(0.2, 0.66), (0.2, 0.3), (0.8, 0.3), (0.8, 0.66), (0.66, 0.66), (0.66, 0.45), (0.6, 0.38), (0.5, 0.35), (0.4, 0.38), (0.34, 0.45), (0.34, 0.66)], C)
    for k in range(5): b = rect(b, 0.23 + k * 0.12, 0.315, 0.29 + k * 0.12, 0.33, '#4E6234', 1)
    b = cypress(b, 0.1, 0.68, 1.3, C); b = cypress(b, 0.9, 0.68, 1.3, C)
    b = cypress(b, 0.43, 0.66, 0.6, '#2E3A20'); b = cypress(b, 0.57, 0.66, 0.6, '#2E3A20')
    b = ell(b, 0.42, 0.67, 0.58, 0.71, '#8AA0A0', 2, 0, 180)  # havuz
    b = ground(b, 0.69, '#20281A')
    b = ground(b, BOTTOM, '#10160C')
    finish(b, 'furqat-muqimiy-ogahiy')

# 9) Yurt qayg‘usi (Fitrat) — kar yağışı, dağlar, yalnız adam
def fitrat():
    b = sky('#2A1E2E', '#A88AA0'); b = glow(b, 0.5 * W, 0.4 * H, 260, '#F0E0E8', 110)
    b = poly(b, [(0, 0.6), (0.18, 0.42), (0.3, 0.5), (0.46, 0.36), (0.62, 0.52), (0.78, 0.4), (1, 0.56), (1, 0.66), (0, 0.66)], '#5A4660')
    b = poly(b, [(0.4, 0.4), (0.46, 0.36), (0.52, 0.41), (0.48, 0.4), (0.45, 0.42)], '#E8DCE6', 1.5)
    b = poly(b, [(0.73, 0.44), (0.78, 0.4), (0.83, 0.44), (0.79, 0.43)], '#E8DCE6', 1.5)
    b = ground(b, 0.64, '#C8B8C8')  # karlı ova
    C = '#1E1622'
    b = poly(b, [(0.47, 0.68), (0.48, 0.6), (0.5, 0.585), (0.52, 0.6), (0.53, 0.68)], C); b = disc(b, 0.5 * W, 0.572 * H, 20, C)
    b = poplar(b, 0.15, 0.68, 0.9, C); b = poplar(b, 0.2, 0.67, 0.7, C)
    b = stars(b, 260, '#FFFFFF', 0.72, seed=13)  # kar
    b = ground(b, BOTTOM, '#140E16')
    finish(b, 'fitrat-sherlari')

# 10) Turkiy Guliston — açık kitap ve içinden çıkan çiçekler
def guliston():
    b = sky('#16302E', '#88B8AE'); b = glow(b, 0.5 * W, 0.45 * H, 300, '#FFF6D8', 160)
    b = hills(b, 0.62, 0.015, '#3A6058', 4, 1.3)
    b = ground(b, 0.66, '#24403A')
    P = '#F0E6CC'
    b = poly(b, [(0.2, 0.66), (0.5, 0.69), (0.8, 0.66), (0.8, 0.6), (0.5, 0.63), (0.2, 0.6)], P, 1.5)
    b = line(b, [(0.5, 0.63), (0.5, 0.69)], '#B8A880', 4)
    for k in range(4):
        b = line(b, [(0.25, 0.62 + k * 0.01), (0.45, 0.645 + k * 0.01)], '#C8BC98', 3, 1, 180)
        b = line(b, [(0.55, 0.645 + k * 0.01), (0.75, 0.62 + k * 0.01)], '#C8BC98', 3, 1, 180)
    G = '#2E5040'
    for x, top, c in [(0.42, 0.44, '#E86A6A'), (0.5, 0.38, '#F0C060'), (0.58, 0.46, '#E88AB0'), (0.46, 0.5, '#F4F0E0'), (0.55, 0.52, '#E86A6A')]:
        b = line(b, [(0.5, 0.62), ((0.5 + x) / 2, (0.62 + top) / 2 + 0.02), (x, top)], G, 6)
        b = disc(b, x * W, top * H, 26, c, 2)
    for x, y, a in [(0.46, 0.55, -1), (0.54, 0.5, 1), (0.48, 0.45, -1)]:
        b = ell(b, x - 0.03 * (a < 0), y - 0.01, x + 0.03 * (a > 0), y + 0.01, G, 1.5)
    b = ground(b, BOTTOM, '#0E1E1C')
    finish(b, 'turkiy-guliston')

# 11) The Metamorphosis — oda penceresi, duvarda dev böcek gölgesi
def metamorphosis():
    b = sky('#2A2A1E', '#7A7A5E', 1.0)
    b = rect(b, 0.56, 0.16, 0.84, 0.46, '#B8C0C8', 2)  # pencere (yağmurlu gri)
    for k in range(18):
        x = 0.58 + (k * 0.017) % 0.25; y = 0.18 + (k * 0.073) % 0.25
        b = line(b, [(x, y), (x - 0.006, y + 0.03)], '#E8EEF2', 3, 1, 140)
    b = rect(b, 0.695, 0.16, 0.705, 0.46, '#2E2E22'); b = rect(b, 0.56, 0.305, 0.84, 0.315, '#2E2E22')
    b = glow(b, 0.7 * W, 0.31 * H, 280, '#D8DCE0', 70)
    C = '#1C1C14'
    b = ell(b, 0.18, 0.4, 0.5, 0.66, C, 2)  # böcek gövdesi
    for k in range(5): b = line(b, [(0.2, 0.47 + k * 0.035), (0.48, 0.47 + k * 0.035)], '#3A3A2A', 4, 1, 200)
    b = ell(b, 0.27, 0.34, 0.41, 0.42, C, 2)
    for k in range(3):
        y = 0.46 + k * 0.06
        b = line(b, [(0.19, y), (0.1, y - 0.02), (0.07, y + 0.02)], C, 7)
        b = line(b, [(0.49, y), (0.58, y - 0.02), (0.61, y + 0.02)], C, 7)
    b = line(b, [(0.31, 0.35), (0.26, 0.29)], C, 5); b = line(b, [(0.37, 0.35), (0.42, 0.29)], C, 5)
    b = rect(b, 0.1, 0.66, 0.9, 0.7, '#3A3428')  # yatak
    b = rect(b, 0, 0.7, 1, 1, '#24221A', 1)
    b = ground(b, BOTTOM, '#12120C')
    finish(b, 'metamorphosis')

# 12) Peter Pan — dolunay, saat kulesi, uçan çocuk
def peter_pan():
    b = sky('#0E2420', '#3E6A5E'); b = stars(b, 180, seed=21)
    b = glow(b, 0.62 * W, 0.3 * H, 300, '#F4F0D0', 150); b = disc(b, 0.62 * W, 0.3 * H, 150, '#F2EED2', 3)
    C = '#0C1A16'
    b = poly(b, [(0, 0.66), (0, 0.58), (0.08, 0.58), (0.08, 0.55), (0.14, 0.55), (0.14, 0.6), (0.3, 0.6), (0.3, 0.57), (0.4, 0.57), (0.4, 0.62), (0.6, 0.62), (0.6, 0.59), (0.72, 0.59), (0.72, 0.62), (1, 0.62), (1, 0.66)], C)
    b = rect(b, 0.2, 0.36, 0.27, 0.66, C); b = poly(b, [(0.19, 0.36), (0.235, 0.28), (0.28, 0.36)], C)  # saat kulesi
    b = ell(b, 0.205, 0.38, 0.265, 0.42, '#E8D8A0', 1.5)
    # uçan çocuk (ayın önünde)
    b = poly(b, [(0.56, 0.31), (0.6, 0.29), (0.66, 0.285), (0.7, 0.3), (0.66, 0.305), (0.6, 0.315)], C)  # gövde/bacak
    b = disc(b, 0.545 * W, 0.305 * H, 20, C)
    b = line(b, [(0.58, 0.3), (0.55, 0.27), (0.52, 0.25)], C, 9); b = line(b, [(0.62, 0.31), (0.64, 0.335)], C, 9)
    b = poly(b, [(0.53, 0.295), (0.555, 0.28), (0.56, 0.29)], C)  # şapka
    b = disc(b, 0.47 * W, 0.24 * H, 8, '#FFF4A8', 1); b = glow(b, 0.47 * W, 0.24 * H, 40, '#FFF4A8', 180)  # peri ışığı
    b = ground(b, 0.65, C)
    b = ground(b, BOTTOM, '#08120F')
    finish(b, 'peter-pan')

# ---------------------------------------------------------------- dedektif klasikleri
# 13) Baskervillerin Köpeği — dolunay, bataklık, uluyan köpek
def hound():
    b = sky('#141E1A', '#5A7060'); b = stars(b, 80, seed=31)
    b = glow(b, 0.62 * W, 0.3 * H, 260, '#E8F0D8', 150); b = disc(b, 0.62 * W, 0.3 * H, 120, '#EEF2DC', 3)
    b = clouds(b, [(0.3 * W, 0.36 * H, 380), (0.8 * W, 0.44 * H, 300)], '#9AAE9A', 70)
    b = hills(b, 0.58, 0.02, '#2A3A30', 12, 1.2)
    C = '#0E1612'
    b = poly(b, [(0.66, 0.6), (0.7, 0.52), (0.72, 0.6)], C)  # tor kayası
    # köpek (başı göğe kalkık, uluyor)
    b = poly(b, [(0.22, 0.66), (0.24, 0.58), (0.3, 0.555), (0.44, 0.56), (0.5, 0.53), (0.53, 0.47), (0.56, 0.46), (0.55, 0.5), (0.53, 0.55), (0.5, 0.58), (0.49, 0.66), (0.46, 0.66), (0.45, 0.6), (0.3, 0.6), (0.28, 0.66), (0.25, 0.66), (0.25, 0.6), (0.2, 0.59), (0.14, 0.55), (0.2, 0.575)], C)
    b = poly(b, [(0.52, 0.465), (0.535, 0.43), (0.545, 0.465)], C)  # kulak
    b = disc(b, 0.535 * W, 0.49 * H, 6, '#F2C060', 1)  # parlayan göz
    b = glow(b, 0.535 * W, 0.49 * H, 28, '#F2C060', 160)
    b = ground(b, 0.65, '#16201A')
    b = ground(b, BOTTOM, '#0A100C')
    finish(b, 'hound-baskervilles')

# 14) Kızıl Dosya — gaz lambası, sisli Londra sokağı, kırmızı gökyüzü
def scarlet():
    b = sky('#2A0E0E', '#B04A3A'); b = glow(b, 0.55 * W, 0.5 * H, 300, '#FFB08A', 120)
    S = '#3A1414'
    for x, w, h in [(0, 0.16, 0.3), (0.16, 0.12, 0.24), (0.66, 0.14, 0.28), (0.8, 0.2, 0.34)]:
        b = rect(b, x, 0.66 - h, x + w, 0.66, S)
        for k in range(3): b = rect(b, x + 0.02 + k * w / 3.2, 0.66 - h + 0.04, x + 0.035 + k * w / 3.2, 0.66 - h + 0.07, '#E8A060', 1, 140)
    b = clouds(b, [(0.5 * W, 0.6 * H, 520)], '#C87060', 70)
    C = '#160606'
    b = rect(b, 0.47, 0.34, 0.49, 0.7, C); b = poly(b, [(0.44, 0.34), (0.52, 0.34), (0.5, 0.29), (0.46, 0.29)], C)
    b = glow(b, 0.48 * W, 0.315 * H, 90, '#FFD08A', 200); b = rect(b, 0.455, 0.295, 0.505, 0.335, '#FFE2A8', 1, 230)
    # şapkalı adam silueti
    b = poly(b, [(0.66, 0.72), (0.67, 0.6), (0.69, 0.575), (0.73, 0.575), (0.75, 0.6), (0.76, 0.72)], C)
    b = disc(b, 0.71 * W, 0.56 * H, 20, C); b = rect(b, 0.69, 0.53, 0.73, 0.545, C); b = rect(b, 0.68, 0.542, 0.74, 0.548, C)
    b = ground(b, 0.7, '#200A0A')
    b = ground(b, BOTTOM, '#140606')
    finish(b, 'study-in-scarlet')

# 15) Dörtlerin Yemini — gece Thames, fenerli kayık, köprü
def sign_four():
    b = sky('#18120A', '#6A5034'); b = stars(b, 70, seed=41)
    b = disc(b, 0.25 * W, 0.2 * H, 50, '#F4E2B0', 2)
    S = '#2A1E12'
    b = poly(b, [(0, 0.5), (0.1, 0.5), (0.15, 0.44), (0.25, 0.44), (0.3, 0.5), (0.4, 0.5), (0.45, 0.44), (0.55, 0.44), (0.6, 0.5), (0.7, 0.5), (0.75, 0.44), (0.85, 0.44), (0.9, 0.5), (1, 0.5), (1, 0.53), (0, 0.53)], S)  # köprü kemerleri
    b = rect(b, 0, 0.53, 1, 0.7, '#3A2C1C', 2)  # nehir
    for k in range(8): b = line(b, [(0.1 + k * 0.1, 0.58 + (k % 3) * 0.03), (0.16 + k * 0.1, 0.58 + (k % 3) * 0.03)], '#F0C878', 3, 1, 90)
    C = '#120C06'
    b = poly(b, [(0.3, 0.64), (0.72, 0.64), (0.66, 0.68), (0.36, 0.68)], C)  # kayık
    b = line(b, [(0.6, 0.64), (0.6, 0.57)], C, 6); b = glow(b, 0.6 * W, 0.565 * H, 60, '#FFD08A', 200); b = disc(b, 0.6 * W, 0.565 * H, 8, '#FFE8B0', 1)
    b = poly(b, [(0.42, 0.64), (0.43, 0.6), (0.45, 0.59), (0.47, 0.6), (0.48, 0.64)], C); b = disc(b, 0.45 * W, 0.58 * H, 14, C)
    b = ground(b, BOTTOM, '#0C0804')
    finish(b, 'sign-of-four')

# 16) Sherlock Holmes'un Anıları — Reichenbach şelalesi, uçurumda iki adam
def memoirs():
    b = sky('#1A2630', '#7A94A4'); b = glow(b, 0.5 * W, 0.3 * H, 280, '#E8F0F4', 110)
    C = '#101820'
    b = poly(b, [(0, 0.2), (0.3, 0.3), (0.36, 0.66), (0, 0.66)], '#2A3844')
    b = poly(b, [(1, 0.24), (0.66, 0.34), (0.62, 0.66), (1, 0.66)], '#2A3844')
    b = poly(b, [(0.36, 0.3), (0.64, 0.33), (0.62, 0.66), (0.38, 0.66)], '#C8D8E0', 3, 160)  # şelale
    for k in range(9): b = line(b, [(0.39 + k * 0.028, 0.32), (0.4 + k * 0.026, 0.66)], '#FFFFFF', 3, 2, 110)
    b = glow(b, 0.5 * W, 0.64 * H, 160, '#FFFFFF', 90)
    b = poly(b, [(0.18, 0.3), (0.185, 0.25), (0.195, 0.24), (0.205, 0.25), (0.21, 0.3)], C); b = disc(b, 0.195 * W, 0.233 * H, 10, C)
    b = poly(b, [(0.24, 0.31), (0.245, 0.255), (0.255, 0.245), (0.265, 0.255), (0.27, 0.31)], C); b = disc(b, 0.255 * W, 0.238 * H, 10, C)
    b = ground(b, 0.66, '#1A2630')
    b = ground(b, BOTTOM, '#0C1218')
    finish(b, 'memoirs-sherlock')

# 17) Peder Brown — şemsiyeli rahip, kilise kulesi, yağmur
def father_brown():
    b = sky('#16141E', '#5A5470'); b = glow(b, 0.7 * W, 0.34 * H, 200, '#E8E0F0', 90)
    S = '#2A2638'
    b = rect(b, 0.62, 0.3, 0.74, 0.66, S); b = poly(b, [(0.6, 0.3), (0.68, 0.16), (0.76, 0.3)], S)
    b = line(b, [(0.68, 0.16), (0.68, 0.12)], S, 6); b = line(b, [(0.665, 0.135), (0.695, 0.135)], S, 6)
    b = rect(b, 0.665, 0.4, 0.695, 0.46, '#F0D890', 1, 200)
    b = stars(b, 200, '#C8C4E0', 0.72, seed=51)  # yağmur noktaları
    C = '#0C0A12'
    b = ell(b, 0.2, 0.44, 0.48, 0.54, C, 1.5); b = rect(b, 0.2, 0.49, 0.48, 0.54, '#16141E', 0)  # şemsiye (yarım daire)
    b = line(b, [(0.34, 0.49), (0.34, 0.6)], C, 6)
    b = poly(b, [(0.27, 0.7), (0.29, 0.58), (0.32, 0.555), (0.36, 0.555), (0.39, 0.58), (0.41, 0.7)], C)  # cüppeli beden
    b = disc(b, 0.34 * W, 0.535 * H, 22, C); b = ell(b, 0.3, 0.515, 0.38, 0.53, C)  # yuvarlak şapka
    b = ground(b, 0.68, '#1A1824')
    b = ground(b, BOTTOM, '#0A0910')
    finish(b, 'father-brown')

# 18) Arsène Lupin: Oyuk İğne — Étretat kayalıkları ve denizden yükselen iğne kaya
def lupin():
    b = sky('#141E2E', '#6A88A8'); b = glow(b, 0.3 * W, 0.36 * H, 240, '#F4E8D0', 120)
    b = disc(b, 0.3 * W, 0.36 * H, 60, '#F6ECD4', 2)
    S = '#1A2434'
    b = poly(b, [(0.5, 0.66), (0.5, 0.4), (0.6, 0.36), (0.72, 0.38), (0.72, 0.5), (0.66, 0.5), (0.64, 0.58), (0.7, 0.66)], S)  # kemerli kayalık
    b = poly(b, [(0.72, 0.38), (1, 0.34), (1, 0.66), (0.78, 0.66), (0.78, 0.52), (0.72, 0.5)], S)
    b = poly(b, [(0.36, 0.66), (0.38, 0.5), (0.4, 0.42), (0.42, 0.5), (0.44, 0.66)], '#141C2A')  # iğne
    b = rect(b, 0, 0.6, 1, 0.7, '#2E4058', 2)
    for k in range(7): b = line(b, [(0.2 + k * 0.03, 0.62 + k * 0.008), (0.3 + k * 0.03, 0.62 + k * 0.008)], '#F4E8D0', 3, 1, 100)
    b = disc(b, 0.405 * W, 0.47 * H, 5, '#FFE0A0', 1); b = glow(b, 0.405 * W, 0.47 * H, 30, '#FFE0A0', 160)  # gizli ışık
    b = ground(b, BOTTOM, '#0A1018')
    finish(b, 'arsene-lupin')

# 19) Poe: Dedektif Öyküleri — kuzgun, dal, ay, Paris çatıları
def poe():
    b = sky('#160E16', '#5A3A5A'); b = stars(b, 90, seed=61)
    b = disc(b, 0.66 * W, 0.26 * H, 110, '#EEE2D0', 3); b = glow(b, 0.66 * W, 0.26 * H, 220, '#EEE2D0', 90)
    S = '#241626'
    for x, h in [(0, 0.12), (0.12, 0.16), (0.24, 0.1), (0.34, 0.18), (0.48, 0.12), (0.6, 0.15), (0.74, 0.11), (0.86, 0.17)]:
        b = poly(b, [(x, 0.66), (x, 0.66 - h), (x + 0.06, 0.66 - h - 0.04), (x + 0.12, 0.66 - h), (x + 0.12, 0.66)], S)
    b = rect(b, 0.38, 0.52, 0.41, 0.55, '#F0C878', 1, 210)
    C = '#0C060C'
    b = line(b, [(0.1, 0.36), (0.4, 0.38), (0.7, 0.33)], C, 14)  # dal
    b = line(b, [(0.4, 0.38), (0.48, 0.3)], C, 8)
    b = poly(b, [(0.52, 0.335), (0.56, 0.27), (0.6, 0.255), (0.63, 0.265), (0.62, 0.3), (0.6, 0.335), (0.57, 0.345)], C)  # kuzgun gövde
    b = disc(b, 0.62 * W, 0.255 * H, 18, C); b = poly(b, [(0.635, 0.25), (0.665, 0.258), (0.635, 0.262)], C)  # baş ve gaga
    b = poly(b, [(0.53, 0.335), (0.49, 0.36), (0.535, 0.345)], C)  # kuyruk
    b = ground(b, 0.65, '#1A0E1A')
    b = ground(b, BOTTOM, '#0C060C')
    finish(b, 'poe-tales')


for f in [degirmen, kagni, yeni_dunya, sirca_kosk, semaver, jinlar_bazmi, navoiy, furqat, fitrat, guliston, metamorphosis, peter_pan, hound, scarlet, sign_four, memoirs, father_brown, lupin, poe]: f()
