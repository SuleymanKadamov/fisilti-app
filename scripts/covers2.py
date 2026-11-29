# Kasım 2026'da eklenen kitapların yazısız kapakları (covers.py ile aynı tarz ve yardımcılar).
# Çalıştır: python scripts/covers2.py   → assets/covers/<id>.jpg
import math, os, random
_src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'covers.py'), encoding='utf-8').read()
exec(_src[:_src.rindex('\nfor f in [')])   # yardımcı fonksiyonlar (sky, glow, poly, ... finish), eski kapakları yeniden çizmeden

# Wuthering Heights — rüzgârlı bozkırda tek ev, eğilmiş ağaç, fırtınalı gök
def wuthering():
    b = sky('#1E2430', '#7A8494'); b = clouds(b, [(0.2 * W, 0.18 * H, 460), (0.7 * W, 0.28 * H, 520), (0.45 * W, 0.1 * H, 380)], '#AEB6C2', 110)
    b = hills(b, 0.56, 0.05, '#3A4034', 11, 1.3); b = hills(b, 0.62, 0.03, '#262A22', 12, 2.0)
    C = '#14160F'
    b = poly(b, [(0.52, 0.6), (0.52, 0.5), (0.6, 0.45), (0.68, 0.5), (0.68, 0.6)], C); b = rect(b, 0.63, 0.43, 0.65, 0.48, C)
    b = rect(b, 0.56, 0.53, 0.585, 0.56, '#F2C87A', 1)
    b = line(b, [(0.3, 0.63), (0.31, 0.52), (0.26, 0.44), (0.18, 0.4)], C, 16); b = line(b, [(0.305, 0.53), (0.22, 0.5)], C, 8)
    b = ground(b, 0.66, '#1E2018'); b = ground(b, BOTTOM, '#0E100C')
    finish(b, 'wuthering-heights')

# Hamza — kitob, qalam va maktab ustida ko‘tarilayotgan quyosh
def hamza():
    b = sky('#3A2414', '#E0A050'); b = glow(b, 0.5 * W, 0.56 * H, 300, '#FFE0A0', 200); b = disc(b, 0.5 * W, 0.56 * H, 90, '#FFF0C8', 3)
    C = '#2A180C'
    b = poly(b, [(0.22, 0.66), (0.22, 0.52), (0.3, 0.46), (0.38, 0.52), (0.38, 0.66)], C)
    b = poly(b, [(0.62, 0.66), (0.62, 0.5), (0.7, 0.42), (0.78, 0.5), (0.78, 0.66)], C); b = ell(b, 0.67, 0.36, 0.73, 0.44, C)
    b = poly(b, [(0.36, 0.7), (0.5, 0.66), (0.64, 0.7), (0.64, 0.72), (0.5, 0.69), (0.36, 0.72)], '#F4E2C0', 1)  # ochiq kitob
    b = line(b, [(0.5, 0.66), (0.5, 0.69)], C, 4)
    b = ground(b, 0.71, '#2A180C'); b = ground(b, BOTTOM, '#160C06')
    finish(b, 'hamza-sherlari')

# Padarkush — qorong‘u hovli, sham, yerda pichoq soyasi
def padarkush():
    b = sky('#120C10', '#3A2028'); b = glow(b, 0.5 * W, 0.5 * H, 200, '#F0A060', 140)
    C = '#0A0608'
    b = rect(b, 0.18, 0.3, 0.82, 0.66, '#24141A', 2); b = poly(b, [(0.38, 0.66), (0.38, 0.4), (0.5, 0.33), (0.62, 0.4), (0.62, 0.66)], C)  # eshik ravog‘i
    b = rect(b, 0.48, 0.5, 0.52, 0.56, '#F2D2A0', 1); b = line(b, [(0.5, 0.5), (0.5, 0.47)], '#FFE8B0', 3); b = glow(b, 0.5 * W, 0.47 * H, 60, '#FFD890', 200)
    b = poly(b, [(0.3, 0.69), (0.46, 0.68), (0.47, 0.69), (0.31, 0.7)], '#7A3A30', 1)  # pichoq soyasi
    b = ground(b, 0.66, '#140A0E'); b = ground(b, BOTTOM, '#08040A')
    finish(b, 'padarkush')

# Jekyll and Hyde — gaz lambası, sisli sokak, ikiye bölünmüş gölge
def jekyll():
    b = sky('#141A1E', '#4A5A5E'); b = clouds(b, [(0.5 * W, 0.5 * H, 600)], '#8A9A9A', 70)
    C = '#0C1012'
    for x, h in [(0, 0.3), (0.14, 0.36), (0.66, 0.34), (0.82, 0.4)]: b = rect(b, x, 0.66 - h, x + 0.16, 0.66, C)
    b = line(b, [(0.5, 0.66), (0.5, 0.34)], C, 10); b = rect(b, 0.475, 0.31, 0.525, 0.35, '#F2D48A', 1); b = glow(b, 0.5 * W, 0.33 * H, 140, '#F2D48A', 170)
    b = poly(b, [(0.36, 0.66), (0.37, 0.52), (0.4, 0.49), (0.43, 0.52), (0.44, 0.66)], C); b = disc(b, 0.4 * W, 0.465 * H, 26, C)
    b = poly(b, [(0.56, 0.66), (0.57, 0.54), (0.6, 0.5), (0.64, 0.53), (0.66, 0.66)], '#2A0E10'); b = disc(b, 0.605 * W, 0.475 * H, 28, '#2A0E10')
    b = ground(b, 0.66, '#121618'); b = ground(b, BOTTOM, '#080A0C')
    finish(b, 'jekyll-hyde')

# The Call of the Wild — karlı dağlar, ay, uluyan kurt köpeği
def call_wild():
    b = sky('#0E1A2E', '#4A6A8E'); b = stars(b, 80, seed=5); b = disc(b, 0.7 * W, 0.22 * H, 80, '#F0F4FA', 2); b = glow(b, 0.7 * W, 0.22 * H, 200, '#D0E0F0', 100)
    b = poly(b, [(0, 0.6), (0.2, 0.36), (0.36, 0.52), (0.55, 0.32), (0.78, 0.5), (1, 0.4), (1, 0.66), (0, 0.66)], '#2A3E56', 2)
    b = poly(b, [(0.2, 0.36), (0.25, 0.42), (0.16, 0.41)], '#E8F0F8', 1); b = poly(b, [(0.55, 0.32), (0.6, 0.38), (0.5, 0.38)], '#E8F0F8', 1)
    C = '#0A121C'
    b = poly(b, [(0.3, 0.66), (0.33, 0.6), (0.44, 0.59), (0.5, 0.56), (0.53, 0.5), (0.55, 0.51), (0.54, 0.56), (0.5, 0.62), (0.5, 0.66)], C)  # uluyan köpek
    b = poly(b, [(0.53, 0.5), (0.55, 0.47), (0.555, 0.505)], C)
    b = ground(b, 0.66, '#DDE6EE'); b = ground(b, BOTTOM, '#0A121C')
    finish(b, 'call-of-the-wild')

# Tom Sawyer — Mississippi, sal, olta, yaz akşamı
def tom_sawyer():
    b = sky('#3A2A1A', '#F0B868'); b = glow(b, 0.28 * W, 0.5 * H, 260, '#FFE0A0', 180); b = disc(b, 0.28 * W, 0.5 * H, 70, '#FFF0C8', 3)
    b = hills(b, 0.56, 0.02, '#4A5A2A', 3, 1.5); C = '#1E1A0E'
    for x in (0.08, 0.16, 0.84, 0.93): b = tree(b, x, 0.58, 1.1, '#2A3418')
    b = rect(b, 0, 0.58, 1, 0.68, '#C88A4A', 3); b = rect(b, 0.4, 0.62, 0.66, 0.64, C)  # nehir, sal
    b = line(b, [(0.5, 0.62), (0.5, 0.52)], C, 6); b = poly(b, [(0.5, 0.52), (0.6, 0.57), (0.5, 0.58)], '#E8D8B8', 1)
    b = line(b, [(0.44, 0.61), (0.36, 0.53)], C, 4); b = disc(b, 0.45 * W, 0.6 * H, 16, C)
    b = ground(b, 0.68, '#2A2010'); b = ground(b, BOTTOM, '#140E06')
    finish(b, 'tom-sawyer')

# Heart of Darkness — ormanla kaplı nehir, buharlı gemi, kızıl sis
def heart_darkness():
    b = sky('#100E08', '#5A4020'); b = glow(b, 0.5 * W, 0.52 * H, 280, '#C07030', 110)
    C = '#080806'
    for k in range(14): b = tree(b, 0.04 + k * 0.075, 0.6 - (k % 3) * 0.015, 1.3 + (k % 2) * 0.4, '#141A0C')
    b = rect(b, 0, 0.6, 1, 0.69, '#3A2814', 3)
    b = poly(b, [(0.36, 0.64), (0.64, 0.64), (0.6, 0.67), (0.4, 0.67)], C); b = rect(b, 0.44, 0.59, 0.56, 0.64, C); b = rect(b, 0.5, 0.53, 0.52, 0.59, C)
    b = clouds(b, [(0.51 * W, 0.5 * H, 80)], '#5A4A3A', 120); b = rect(b, 0.46, 0.605, 0.48, 0.62, '#E8A060', 1)
    b = ground(b, 0.69, '#100C06'); b = ground(b, BOTTOM, '#060402')
    finish(b, 'heart-of-darkness')

# Anne of Green Gables — yeşil çatılı çiftlik evi, çiçek açmış elma ağaçları
def anne():
    b = sky('#3A6A8A', '#E8F0D8'); b = clouds(b, [(0.25 * W, 0.2 * H, 300), (0.75 * W, 0.15 * H, 260)], '#FFFFFF', 140)
    b = hills(b, 0.58, 0.03, '#6A9A4A', 8, 1.4)
    b = rect(b, 0.42, 0.48, 0.7, 0.64, '#F4EEE0', 1); b = poly(b, [(0.4, 0.49), (0.56, 0.38), (0.72, 0.49)], '#2E6A3A'); b = rect(b, 0.62, 0.38, 0.65, 0.45, '#5A3A2A')
    for x in (0.47, 0.6): b = rect(b, x, 0.52, x + 0.04, 0.56, '#3A5A6A', 1)
    for x, y in [(0.18, 0.6), (0.28, 0.62), (0.84, 0.61)]: b = tree(b, x, y, 1.1, '#5A7A3A'); b = stars(b, 0, seed=1)
    for k in range(40): rr = random.Random(k); b = disc(b, (0.1 + rr.random() * 0.8) * W, (0.5 + rr.random() * 0.1) * H, 5, '#F8D8E0', 1) if k % 2 == 0 else b
    b = ground(b, 0.65, '#4A7A32'); b = ground(b, BOTTOM, '#1A2A12')
    finish(b, 'anne-green-gables')

# The Secret Garden — sarmaşıklı taş duvar, gizli kapı, kızılgerdan
def secret_garden():
    b = sky('#2A4A3A', '#C8D8B0'); b = glow(b, 0.5 * W, 0.4 * H, 260, '#F8F0C8', 140)
    b = rect(b, 0, 0.36, 1, 0.66, '#5A5A4A', 2)
    for k in range(9):
        for j in range(5): b = rect(b, k * 0.12 + (j % 2) * 0.06 - 0.02, 0.38 + j * 0.055, k * 0.12 + (j % 2) * 0.06 + 0.08, 0.425 + j * 0.055, '#6A6A58', 1)
    b = poly(b, [(0.4, 0.66), (0.4, 0.48), (0.5, 0.42), (0.6, 0.48), (0.6, 0.66)], '#3A2A1A'); b = disc(b, 0.57 * W, 0.56 * H, 8, '#C8A050', 1)
    for k in range(30): rr = random.Random(k + 9); b = disc(b, rr.random() * W, (0.34 + rr.random() * 0.3) * H, 30 + rr.random() * 30, '#2E5A2A', 3)
    b = disc(b, 0.66 * W, 0.47 * H, 16, '#5A3A2A', 1); b = disc(b, 0.665 * W, 0.475 * H, 9, '#D8603A', 1)
    b = ground(b, 0.66, '#2A4A22'); b = ground(b, BOTTOM, '#12200E')
    finish(b, 'secret-garden')

# The Importance of Being Earnest — zarif bir salon: perde, çay masası, iki silindir şapka
def earnest():
    b = sky('#3A1E36', '#C890B8'); b = glow(b, 0.5 * W, 0.45 * H, 260, '#FFE8F0', 130)
    b = poly(b, [(0, 0.12), (0.22, 0.12), (0.14, 0.66), (0, 0.66)], '#6A1A3A', 2); b = poly(b, [(1, 0.12), (0.78, 0.12), (0.86, 0.66), (1, 0.66)], '#6A1A3A', 2)
    C = '#1E0E1C'
    b = ell(b, 0.36, 0.56, 0.64, 0.6, C); b = line(b, [(0.5, 0.58), (0.5, 0.66)], C, 10)
    for x in (0.4, 0.56): b = rect(b, x, 0.47, x + 0.05, 0.54, C); b = rect(b, x - 0.015, 0.535, x + 0.065, 0.55, C)
    b = ell(b, 0.47, 0.53, 0.53, 0.57, '#F4E8F0', 1)
    b = ground(b, 0.66, '#2A1428'); b = ground(b, BOTTOM, '#120810')
    finish(b, 'importance-of-being-earnest')

# Pepita Jiménez — Endülüs köyü, beyaz evler, çan kulesi, zeytinlikler
def pepita():
    b = sky('#2A3E6A', '#F0C090'); b = glow(b, 0.7 * W, 0.5 * H, 240, '#FFD8A0', 170)
    b = hills(b, 0.56, 0.04, '#8A7A4A', 21, 1.4)
    for x, h in [(0.2, 0.08), (0.3, 0.1), (0.42, 0.07), (0.58, 0.09), (0.7, 0.06)]: b = rect(b, x, 0.64 - h, x + 0.1, 0.64, '#F4EEE4', 1); b = poly(b, [(x - 0.01, 0.64 - h), (x + 0.05, 0.62 - h), (x + 0.11, 0.64 - h)], '#B8603A')
    b = rect(b, 0.5, 0.36, 0.56, 0.6, '#EAE0D0', 1); b = poly(b, [(0.49, 0.36), (0.53, 0.3), (0.57, 0.36)], '#B8603A'); b = rect(b, 0.515, 0.4, 0.545, 0.44, '#4A3A2A')
    for x in (0.08, 0.86, 0.94): b = tree(b, x, 0.66, 0.9, '#5A6A3A')
    b = ground(b, 0.65, '#6A5A32'); b = ground(b, BOTTOM, '#24180C')
    finish(b, 'pepita-jimenez')

# Dede Korkut — bozkırda kopuz çalan ozan, otağ, atlılar
def dede_korkut():
    b = sky('#2A1A0E', '#E0904A'); b = glow(b, 0.5 * W, 0.6 * H, 300, '#FFC880', 170)
    b = hills(b, 0.58, 0.02, '#6A4424', 31, 1.2); C = '#1E1008'
    b = poly(b, [(0.62, 0.64), (0.64, 0.54), (0.72, 0.49), (0.8, 0.54), (0.82, 0.64)], C)  # otağ
    b = poly(b, [(0.28, 0.66), (0.3, 0.55), (0.34, 0.52), (0.38, 0.55), (0.4, 0.66)], C); b = disc(b, 0.34 * W, 0.495 * H, 22, C)  # ozan
    b = line(b, [(0.36, 0.62), (0.47, 0.5)], C, 8); b = ell(b, 0.33, 0.58, 0.41, 0.66, C)  # kopuz
    for x in (0.08, 0.16): b = poly(b, [(x, 0.6), (x + 0.06, 0.59), (x + 0.07, 0.56), (x + 0.075, 0.6), (x + 0.07, 0.63), (x, 0.63)], C); b = disc(b, (x + 0.035) * W, 0.565 * H, 10, C)
    b = ground(b, 0.65, '#2A180C'); b = ground(b, BOTTOM, '#120804')
    finish(b, 'dede-korkut')

# Türk Sazı — üç telli saz, Anadolu köyü, akşam
def turk_sazi():
    b = sky('#24183A', '#D08A6A'); b = glow(b, 0.5 * W, 0.56 * H, 240, '#FFD0A0', 140)
    b = hills(b, 0.58, 0.03, '#4A3048', 41, 1.4)
    for x in (0.12, 0.22, 0.76, 0.86): b = rect(b, x, 0.58, x + 0.08, 0.64, '#2A1A2A'); b = rect(b, x + 0.03, 0.6, x + 0.045, 0.62, '#F2C080', 1)
    C = '#140C14'
    b = ell(b, 0.4, 0.46, 0.6, 0.66, C); b = line(b, [(0.5, 0.47), (0.5, 0.14)], C, 14); b = rect(b, 0.485, 0.12, 0.515, 0.16, C)
    for dx in (-0.01, 0, 0.01): b = line(b, [(0.5 + dx, 0.15), (0.5 + dx * 2, 0.6)], '#E8D0A0', 2, 1, 160)
    b = ground(b, 0.66, '#1E1420'); b = ground(b, BOTTOM, '#0E0810')
    finish(b, 'turk-sazi')

# Hürriyet ve Vatan Şiirleri — şafakta dalgalanan bayrak, kale burcu
def tanzimat():
    b = sky('#1A1A2E', '#E08A6A'); b = glow(b, 0.5 * W, 0.62 * H, 300, '#FFC8A0', 170)
    C = '#120E16'
    b = poly(b, [(0.14, 0.66), (0.14, 0.42), (0.2, 0.42), (0.2, 0.39), (0.24, 0.39), (0.24, 0.42), (0.3, 0.42), (0.3, 0.39), (0.34, 0.39), (0.34, 0.66)], C)
    b = line(b, [(0.26, 0.39), (0.26, 0.16)], C, 6)
    b = poly(b, [(0.265, 0.17), (0.38, 0.15), (0.5, 0.19), (0.62, 0.17), (0.6, 0.27), (0.48, 0.29), (0.37, 0.26), (0.265, 0.28)], '#B8282A', 2)
    b = disc(b, 0.42 * W, 0.22 * H, 22, '#F4E8E0', 1); b = disc(b, 0.428 * W, 0.22 * H, 18, '#B8282A', 1)
    b = hills(b, 0.6, 0.02, '#2A1E2A', 51, 1.5); b = ground(b, 0.66, '#18121C'); b = ground(b, BOTTOM, '#0C0810')
    finish(b, 'tanzimat-siirleri')

# Qor qo‘ynida lola — qor ostidan chiqqan qizil lola, tog‘lar
def cholpon():
    b = sky('#2A3A5A', '#C8D4E8'); b = glow(b, 0.5 * W, 0.4 * H, 260, '#F4F8FF', 120)
    b = poly(b, [(0, 0.56), (0.24, 0.34), (0.42, 0.5), (0.62, 0.3), (0.84, 0.48), (1, 0.38), (1, 0.62), (0, 0.62)], '#7A8AA8', 2)
    b = ground(b, 0.6, '#EEF2F8')
    b = line(b, [(0.5, 0.68), (0.5, 0.56)], '#2E5A2A', 8); b = poly(b, [(0.5, 0.64), (0.44, 0.58), (0.5, 0.61)], '#2E5A2A')
    b = poly(b, [(0.46, 0.5), (0.47, 0.56), (0.5, 0.575), (0.53, 0.56), (0.54, 0.5), (0.52, 0.53), (0.5, 0.49), (0.48, 0.53)], '#C8202A', 1)
    for k in range(60): rr = random.Random(k + 70); b = disc(b, rr.random() * W, rr.random() * 0.7 * H, 4, '#FFFFFF', 1)
    b = ground(b, BOTTOM, '#1A2234')
    finish(b, 'cholpon-hikoyalari')

# Baxtsiz kuyov — to‘y oqshomi: chiroqlar, karnay, qarz daftari soyasi
def baxtsiz_kuyov():
    b = sky('#1E1018', '#8A4A3A'); b = glow(b, 0.5 * W, 0.5 * H, 260, '#F8B870', 150)
    C = '#120A0E'
    b = poly(b, [(0.1, 0.66), (0.1, 0.42), (0.9, 0.42), (0.9, 0.66)], '#2A1A1E', 2); b = poly(b, [(0.06, 0.43), (0.5, 0.3), (0.94, 0.43)], C)
    for k in range(8): b = disc(b, (0.16 + k * 0.1) * W, 0.45 * H, 10, '#FFD890', 1); b = glow(b, (0.16 + k * 0.1) * W, 0.45 * H, 30, '#FFD890', 140)
    b = poly(b, [(0.3, 0.66), (0.32, 0.55), (0.35, 0.52), (0.38, 0.55), (0.4, 0.66)], C); b = disc(b, 0.35 * W, 0.5 * H, 20, C)
    b = line(b, [(0.62, 0.62), (0.72, 0.4)], C, 10); b = poly(b, [(0.7, 0.42), (0.76, 0.34), (0.74, 0.44)], C)  # karnay
    b = ground(b, 0.66, '#1A0E12'); b = ground(b, BOTTOM, '#0A0608')
    finish(b, 'baxtsiz-kuyov')

# Jadid hikoyalari — madrasa gumbazi, yangi usul maktab derazasi, gazeta
def jadid():
    b = sky('#1E3A3A', '#D8C890'); b = glow(b, 0.5 * W, 0.5 * H, 260, '#FFF0C0', 140)
    C = '#10201E'
    b = rect(b, 0.14, 0.44, 0.86, 0.66, C); b = ell(b, 0.36, 0.28, 0.64, 0.5, C); b = rect(b, 0.47, 0.22, 0.53, 0.3, C)
    b = poly(b, [(0.42, 0.66), (0.42, 0.52), (0.5, 0.46), (0.58, 0.52), (0.58, 0.66)], '#E8D8A0', 1)
    for x in (0.2, 0.7): b = rect(b, x, 0.5, x + 0.08, 0.58, '#F2D890', 1)
    b = rect(b, 0.08, 0.2, 0.12, 0.66, C); b = rect(b, 0.88, 0.2, 0.92, 0.66, C)
    b = ground(b, 0.66, '#14281E'); b = ground(b, BOTTOM, '#08140E')
    finish(b, 'jadid-hikoyalari')

for f in [wuthering, hamza, padarkush, jekyll, call_wild, tom_sawyer, heart_darkness, anne, secret_garden, earnest, pepita,
          dede_korkut, turk_sazi, tanzimat, cholpon, baxtsiz_kuyov, jadid]: f()
