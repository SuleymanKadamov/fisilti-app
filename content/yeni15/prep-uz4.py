# Vikimanba (wikisource.org, O‘zbek) metinlerini temizler ve bölümlere ayırır -> <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/uz4/prep.py   (kitaplar-uz-4.json bu klasörde olmalı)
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-uz-4.json'), encoding='utf-8'))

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

def clean_title(t):
    return re.sub(r'\s*\((?:Abdulla Qodiriy|Ogahiy|Abdulla Avloniy)\)$', '', t).replace("'", '‘').replace('’', '‘')

def poems(book, idx):
    out = []
    for i in idx:
        p = D[book][i]; ti = clean_title(p['title']).rstrip('.').rstrip('…')
        out.append((ti, drop_heading(page(book, i), ti)))
    return out

def group(items, size=6000, label=''):
    """Kısa şiirleri ~size karakterlik bölümlere toplar; her şiirin adı bölüm içinde başlık olarak kalır."""
    chs, cur, n = [], [], 0
    for ti, b in items:
        cur.append(f'{ti}\n\n{b}'); n += len(b)
        if n >= size: chs.append(cur); cur, n = [], 0
    if cur:
        if n < size / 3 and chs: chs[-1] += cur
        else: chs.append(cur)
    return [(f'{label}{k + 1}-qism' if label else f'{k + 1}-qism', '\n\n* * *\n\n'.join(c)) for k, c in enumerate(chs)]

# 1) Alisher Navoiy — g‘azallar
write('navoiy-gazallari', group(poems('navoiy-gazallari', range(len(D['navoiy-gazallari']))), 5000, 'G‘azallar, '))

# 2) Furqat, Muqimiy, Ogahiy
f = D['furqat-muqimiy-ogahiy']
chs = []
chs += group(poems('furqat-muqimiy-ogahiy', range(0, 11)), 5000, 'Furqat, ')
chs += group(poems('furqat-muqimiy-ogahiy', range(11, 18)), 5000, 'Muqimiy, ')
chs += group(poems('furqat-muqimiy-ogahiy', range(18, len(f))), 5000, 'Ogahiy, ')
write('furqat-muqimiy-ogahiy', chs)

# 3) Fitrat — kısa şiirler bir arada, uzun nesirler ayrı bölüm
items = poems('fitrat-sherlari', range(len(D['fitrat-sherlari'])))
short = [x for x in items if len(x[1]) < 4000]
long_ = [x for x in items if len(x[1]) >= 4000]
write('fitrat-sherlari', group(short, 7000, 'She’rlar, ') + long_)

# 4) Avloniy — Turkiy Guliston: büyük harfli başlıklardan bölümler (kısa olanlar birleştirilir)
t = page('turkiy-guliston', 0)
parts = re.split(r'\n\n([A-Z‘’ʼ, ]{3,40})\n\n', '\n\n' + t)
lead = parts[0].strip()
secs = [(parts[i].strip().capitalize(), parts[i + 1]) for i in range(1, len(parts), 2)]
chs, cur_t, cur = [], None, []
for ti, b in secs:
    if cur_t is None: cur_t = ti
    cur.append(b if not cur else f'{ti}\n\n{b}')
    if sum(len(x) for x in cur) > 3500:
        chs.append((cur_t, '\n\n'.join(cur))); cur_t, cur = None, []
if cur: chs.append((cur_t, '\n\n'.join(cur)))
chs[0] = (chs[0][0], lead + '\n\n* * *\n\n' + chs[0][1])
write('turkiy-guliston', chs)

# 5) Abdulla Qodiriy — Jinlar bazmi va boshqa hikoyalar
write('jinlar-bazmi', poems('jinlar-bazmi', range(len(D['jinlar-bazmi']))))
