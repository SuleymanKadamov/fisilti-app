# Vikimanba (wikisource.org, O‘zbek) metinlerini temizler ve bölümlere ayırır -> <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/uz2/prep.py   (kitaplar-uz-2.json bu klasörde olmalı)
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-uz-2.json'), encoding='utf-8'))

LICENSE = re.compile(r'(\s*This is a translation|\s*Original:\s|\s*This work (is first|was published|is in the public))', re.S)

def norm(t):
    t = t.replace('\r', '').replace('\xa0', ' ').replace('\xad', '').replace('\t', ' ')
    m = LICENSE.search(t)
    if m: t = t[:m.start()]
    # tutuq / o‘ g‘ işaretleri: tek tip yap
    t = t.replace('ʻ', '‘').replace('`', '‘')
    t = re.sub(r'([oOgG])[’\'](?=\w|\s|$)', r'\1‘', t)
    t = re.sub(r'(?<=\w)[’\'](?=\w)', 'ʼ', t)
    # "CHo’lpon", "SHarofat", "ARALAShUVChILAR", "YoSH" gibi büyük harf kalıntıları
    t = re.sub(r'\b(CH|SH)(?=[a-zа-я‘ʼ])', lambda m: m.group(1)[0] + m.group(1)[1].lower(), t)
    for _ in range(2):
        t = re.sub(r'(?<=[A-Z‘])(Ch|Sh|Yo|Ya|Yu|Ye)(?=[A-Z‘])', lambda m: m.group(1).upper(), t)
        t = re.sub(r'\b(Ch|Sh|Yo|Ya|Yu|Ye)(?=[A-Z‘]{2})', lambda m: m.group(1).upper(), t)
        t = re.sub(r'(?<=[A-Z‘]{2})(Ch|Sh)\b', lambda m: m.group(1).upper(), t)
    # aralıklı yazılmış isimler: "E g o r B u l i ch o v." -> "Egor Bulichov."
    def unspace(m):
        w = m.group(0).replace(' ', '')
        return re.sub(r'(?<=[a-z‘ʼ])(?=[A-Z])', ' ', w)
    t = re.sub(r'(?<![\w‘ʼ])(?:[\w‘ʼ]{1,2} ){3,}[\w‘ʼ]{1,2}(?![\w‘ʼ])', unspace, t)
    t = re.sub(r'(?<=\w)— ', ' — ', t)
    lines = [re.sub(r'[ ]+', ' ', l).strip() for l in t.split('\n')]
    # boş satırlarla ayrılmış blokları paragraf yap; blok içindeki satırlar (şiir) korunur
    out, cur = [], []
    for l in lines:
        if l: cur.append(l)
        elif cur: out.append('\n'.join(cur)); cur = []
    if cur: out.append('\n'.join(cur))
    out = [p for p in out if p not in ('***', '* * *')]
    return '\n\n'.join(out).strip()

def drop_heading(body, title):
    first, _, rest = body.partition('\n\n')
    return rest if first.strip().upper().rstrip('.') == title.upper() else body

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert len(b) < 200000, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:24} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)//1000}K')

def page(book, i): return norm(D[book][i]['text'])

PARDA = ['Birinchi parda', 'Ikkinchi parda', 'Uchinchi parda', 'To‘rtinchi parda', 'Beshinchi parda', 'Oltinchi parda']

# 1) Yorqin oy — giriş sayfası (ithaf) 1. perdenin başına
intro = page('yorqin-oy', 0).split('\n\nBirinchi parda')[0]
intro = intro.replace('Yorqin oy\n\n', '', 1)
chs = []
for k in range(1, 7):
    b = drop_heading(page('yorqin-oy', k), PARDA[k-1])
    if k == 1: b = intro + '\n\n* * *\n\n' + b
    chs.append((PARDA[k-1], b))
write('yorqin-oy', chs)

# 2) Zamona xotini — "Shunigina deyman" önsözü ayrı bölüm değil, 1. perdenin başına
pre = page('zamona-xotini', 0).split('\n\nAralashuvchilar (fixrasi)')[0].replace('Zamona xotini\n\nFojia\n\n', '', 1)
chs = []
for k in range(1, 5):
    b = drop_heading(page('zamona-xotini', k), PARDA[k-1])
    if k == 1: b = pre + '\n\n* * *\n\n' + b
    chs.append((PARDA[k-1], b))
write('zamona-xotini', chs)

# 3) Chexov hikoyalari — her hikâye bir bölüm
write('chexov-hikoyalari', [(p['title'], page('chexov-hikoyalari', i)) for i, p in enumerate(D['chexov-hikoyalari'])])

# 4) Uloqda va boshqa asarlar
names = {'Uloqda': 'Uloqda (Abdulla Qodiriy)', 'Baxtsiz kuyov': 'Baxtsiz kuyov (Abdulla Qodiriy)', 'Padarkush': 'Padarkush (Mahmudxo‘ja Behbudiy)', 'Do‘xtur Muhammaddiyor': 'Do‘xtur Muhammaddiyor (Cho‘lpon)'}
write('uloqda-va-boshqalar', [(names[p['title']], page('uloqda-va-boshqalar', i)) for i, p in enumerate(D['uloqda-va-boshqalar'])])

# 5) Bog‘chasaroy fontani + Demon (iki bölümü ayrı)
demon = page('bogchasaroy-fontani', 1)
d1, _, d2 = demon.partition('\n\nIkkinchi bo‘lim\n\n')
d1 = d1.replace('Birinchi bo‘lim\n\n', '', 1)
write('bogchasaroy-fontani', [('Bog‘chasaroy fontani (Pushkin)', page('bogchasaroy-fontani', 0)), ('Demon — birinchi bo‘lim (Lermontov)', d1), ('Demon — ikkinchi bo‘lim (Lermontov)', d2)])

# 6) Uch doston
names = {'Tohir va Zuhra': 'Tohir va Zuhra (Sayyodiy)', 'Vomiq va Uzro': 'Vomiq va Uzro (Tabibiy)', 'Qissai Sayfulmuluk': 'Qissai Sayfulmuluk (Majlisiy)'}
write('uch-doston', [(names[p['title']], page('uch-doston', i)) for i, p in enumerate(D['uch-doston'])])

# 7) Yegor Bulichov — perdelere böl + Ilgaklar hikâyesi
yb = page('yegor-bulichov', 0)
parts = re.split(r'\n\n(BIRINCHI PARDA|IKKINCHI PARDA|UCHINCHI PARDA)\n\n', yb)
cast = parts[0]
chs = []
for j in range(1, len(parts), 2):
    title = parts[j].capitalize()
    b = parts[j+1]
    if j == 1: b = cast + '\n\n* * *\n\n' + b
    chs.append((title, b))
chs.append(('Ilgaklar (hikoya)', page('yegor-bulichov', 1)))
write('yegor-bulichov', chs)
