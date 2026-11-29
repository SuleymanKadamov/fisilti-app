# Kasım 2026 (tr6) kapakları — covers.py ile aynı tarz ve yardımcılar.
# Çalıştır: python scripts/covers3.py   → assets/covers/<id>.jpg (nutuk + çeviri paketi)
import math, os, random
_src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'covers.py'), encoding='utf-8').read()
exec(_src[:_src.rindex('\nfor f in [')])

# Nutuk — şafakta Karadeniz kıyısı: doğan güneş, kıyıya yanaşan küçük vapur, Anadolu tepeleri
def nutuk():
    b = sky('#2A0E10', '#E8804A'); b = glow(b, 0.5 * W, 0.5 * H, 420, '#FFC070', 170); b = disc(b, 0.5 * W, 0.53 * H, 120, '#FFE6B0', 3)
    b = hills(b, 0.5, 0.035, '#5A2420', 3, 1.4); b = hills(b, 0.555, 0.02, '#3A1614', 4, 2.2)
    b = rect(b, 0, 0.58, 1, 0.68, '#7A3424', 2)                       # deniz
    for k in range(9): b = rect(b, 0.5 - 0.02 * (9 - k), 0.585 + k * 0.01, 0.5 + 0.02 * (9 - k), 0.588 + k * 0.01, '#FFD08A', 1, 150)  # güneş yansıması
    C = '#1A0A0A'
    b = poly(b, [(0.2, 0.6), (0.42, 0.6), (0.4, 0.625), (0.23, 0.625)], C)  # gövde
    b = rect(b, 0.27, 0.578, 0.36, 0.6, C); b = rect(b, 0.31, 0.545, 0.33, 0.58, C)  # köşk ve baca
    b = clouds(b, [(0.33 * W, 0.5 * H, 90)], '#3A2020', 90)               # duman
    b = line(b, [(0.24, 0.6), (0.24, 0.53)], C, 4); b = line(b, [(0.39, 0.6), (0.39, 0.54)], C, 4)
    b = poly(b, [(0.39, 0.54), (0.45, 0.548), (0.39, 0.556)], '#C8202A', 1)   # bayrak
    b = ground(b, 0.68, '#2A100E'); b = ground(b, BOTTOM, '#120606')
    finish(b, 'nutuk')

nutuk()

# Oz Büyücüsü — sarı tuğlalı yol ufuktaki yeşil şehre uzanır, gökte hortum izi
def wizard_oz():
    b = sky('#0E2A22', '#9AD0A0'); b = glow(b, 0.5 * W, 0.42 * H, 260, '#C8FFD0', 170)
    for k, (x, h) in enumerate([(0.38, 0.12), (0.43, 0.2), (0.47, 0.26), (0.5, 0.3), (0.53, 0.24), (0.57, 0.18), (0.61, 0.11)]):
        b = poly(b, [(x - 0.022, 0.5), (x - 0.022, 0.5 - h + 0.03), (x, 0.5 - h), (x + 0.022, 0.5 - h + 0.03), (x + 0.022, 0.5)], '#2E8A54', 1)
    b = hills(b, 0.5, 0.02, '#1E5A3A', 6, 1.6)
    b = poly(b, [(0.47, 0.5), (0.53, 0.5), (0.8, BOTTOM), (0.2, BOTTOM)], '#E8C040', 1)  # sarı tuğla yol
    for k in range(10):
        y = 0.5 + (BOTTOM - 0.5) * (k / 10) ** 1.4
        b = line(b, [(0.5 - 0.03 - 0.3 * (y - 0.5) / (BOTTOM - 0.5), y), (0.5 + 0.03 + 0.3 * (y - 0.5) / (BOTTOM - 0.5), y)], '#B08A20', 2)
    b = line(b, [(0.12, 0.08), (0.16, 0.2), (0.13, 0.3), (0.17, 0.42)], '#0A1A14', 18, 6, 120)  # uzaktaki hortum
    b = ground(b, BOTTOM, '#0A1E16')
    finish(b, 'wizard-of-oz')

# Aynanın İçinden — oymalı ayna, içinde dama tahtası ve uzaklaşan bir satranç piyonu
def looking_glass():
    b = sky('#1A1430', '#6A5A9A'); b = glow(b, 0.5 * W, 0.4 * H, 300, '#E8DCFF', 130)
    b = ell(b, 0.24, 0.12, 0.76, 0.66, '#3A2A10'); b = ell(b, 0.27, 0.15, 0.73, 0.63, '#D8D0F0')
    l = layer(); d = ImageDraw.Draw(l)                       # dama tahtası, aynanın içine kırpılır
    for i in range(10):
        for j in range(5):
            if (i + j) % 2: d.rectangle([(0.21 + i * 0.058) * W, (0.45 + j * 0.045) * H, (0.21 + (i + 1) * 0.058) * W, (0.45 + (j + 1) * 0.045) * H], fill=hexc('#2A2440', 200))
    m = Image.new('L', (W, H), 0); ImageDraw.Draw(m).ellipse([0.27 * W, 0.15 * H, 0.73 * W, 0.63 * H], fill=255)
    l.putalpha(ImageChops.multiply(l.getchannel('A'), m)); b = paste(b, l, 1)
    b = ell(b, 0.27, 0.15, 0.73, 0.45, '#C8C0E8', 2, 0, 120)
    C = '#1A1428'
    b = poly(b, [(0.47, 0.44), (0.48, 0.38), (0.5, 0.36), (0.52, 0.38), (0.53, 0.44)], C); b = disc(b, 0.5 * W, 0.34 * H, 22, C)
    b = poly(b, [(0.2, 0.66), (0.8, 0.66), (0.86, 0.7), (0.14, 0.7)], '#2A1E0C')
    b = ground(b, 0.7, '#14101E'); b = ground(b, BOTTOM, '#0A0812')
    finish(b, 'looking-glass')

# Orman Kitabı — ay ışığında orman, kayalıkta oturan kurt ve küçük bir çocuk silueti
def jungle_book():
    b = sky('#081A14', '#2A5A3A'); b = disc(b, 0.7 * W, 0.2 * H, 70, '#F2F0D0', 2); b = glow(b, 0.7 * W, 0.2 * H, 180, '#E0F0C0', 110)
    C = '#04100A'
    for x, s in [(0.05, 1.1), (0.18, 0.9), (0.85, 1.2), (0.95, 0.8)]: b = tree(b, x, 0.66, s, '#0A2416')
    b = poly(b, [(0.3, 0.66), (0.36, 0.54), (0.56, 0.52), (0.66, 0.66)], '#0E2A1A', 2)  # kaya
    b = poly(b, [(0.4, 0.54), (0.41, 0.47), (0.44, 0.44), (0.45, 0.4), (0.47, 0.43), (0.48, 0.47), (0.5, 0.54)], C)  # oturan kurt
    b = poly(b, [(0.445, 0.4), (0.45, 0.37), (0.458, 0.405)], C)
    b = poly(b, [(0.53, 0.54), (0.535, 0.48), (0.545, 0.475), (0.555, 0.48), (0.56, 0.54)], C); b = disc(b, 0.545 * W, 0.462 * H, 13, C)
    for k in range(40): rr = random.Random(k + 300); b = disc(b, rr.random() * W, (0.45 + rr.random() * 0.2) * H, 3, '#C8F070', 1)  # ateşböcekleri
    b = ground(b, 0.66, '#06140C'); b = ground(b, BOTTOM, '#030A06')
    finish(b, 'jungle-book')

# Pinokyo — marangoz atölyesinin penceresi, iplere bağlı tahta kukla silueti
def pinocchio():
    b = sky('#2A1A0E', '#C88A4A'); b = glow(b, 0.5 * W, 0.36 * H, 280, '#FFD8A0', 150)
    b = rect(b, 0.18, 0.14, 0.82, 0.62, '#3A2414', 2); b = rect(b, 0.22, 0.18, 0.78, 0.58, '#F0C890', 2)
    b = line(b, [(0.5, 0.18), (0.5, 0.58)], '#3A2414', 6); b = line(b, [(0.22, 0.38), (0.78, 0.38)], '#3A2414', 6)
    C = '#1A0E06'
    b = rect(b, 0.36, 0.2, 0.64, 0.215, C)                       # kukla tahtası
    for x, y in [(0.38, 0.47), (0.62, 0.47), (0.44, 0.56), (0.56, 0.56), (0.5, 0.33)]: b = line(b, [(x if x != 0.5 else 0.5, 0.215), (x, y)], C, 2)
    b = disc(b, 0.5 * W, 0.335 * H, 26, C); b = line(b, [(0.52, 0.335), (0.58, 0.33)], C, 5)   # baş ve uzun burun
    b = poly(b, [(0.46, 0.36), (0.54, 0.36), (0.53, 0.46), (0.47, 0.46)], C)
    b = line(b, [(0.46, 0.37), (0.38, 0.47)], C, 7); b = line(b, [(0.54, 0.37), (0.62, 0.47)], C, 7)
    b = line(b, [(0.48, 0.46), (0.44, 0.56)], C, 8); b = line(b, [(0.52, 0.46), (0.56, 0.56)], C, 8)
    b = ground(b, 0.66, '#24160C'); b = ground(b, BOTTOM, '#120A06')
    finish(b, 'pinocchio')

# Grimm Masalları — sık ormanda kıvrılan patika, ışıklı küçük kulübe ve uzakta kule
def grimm():
    b = sky('#10142A', '#4A4A7A'); b = stars(b, 70, seed=12); b = disc(b, 0.26 * W, 0.16 * H, 50, '#F4F0DA', 2)
    b = poly(b, [(0.72, 0.5), (0.72, 0.26), (0.7, 0.26), (0.74, 0.2), (0.78, 0.26), (0.76, 0.26), (0.76, 0.5)], '#1A1C34')  # kule
    b = rect(b, 0.735, 0.3, 0.745, 0.32, '#F2D890', 1)
    b = hills(b, 0.5, 0.025, '#141A2A', 8, 1.8)
    C = '#080A14'
    for x, s in [(0.04, 1.3), (0.14, 1.0), (0.24, 0.8), (0.8, 0.9), (0.92, 1.3)]: b = cypress(b, x, 0.66, s, C)
    b = poly(b, [(0.4, 0.62), (0.4, 0.54), (0.47, 0.49), (0.54, 0.54), (0.54, 0.62)], C)  # kulübe
    b = rect(b, 0.43, 0.555, 0.46, 0.58, '#F6C870', 1); b = glow(b, 0.445 * W, 0.567 * H, 50, '#F6C870', 160)
    b = poly(b, [(0.47, 0.62), (0.5, 0.62), (0.62, 0.74), (0.4, 0.74)], '#3A3A5A', 2)   # patika
    b = ground(b, 0.66, '#0C0E1A'); b = ground(b, BOTTOM, '#06070E')
    finish(b, 'grimm-tales')

for f in [wizard_oz, looking_glass, jungle_book, pinocchio, grimm]: f()
