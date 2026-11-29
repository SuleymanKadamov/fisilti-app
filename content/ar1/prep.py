# Arapça Vikikaynak (ar.wikisource.org) metinleri → <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/ar1/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-ar-1.json'), encoding='utf-8'))
AR_NUM = '٠١٢٣٤٥٦٧٨٩'
num = lambda n: ''.join(AR_NUM[int(c)] for c in str(n))

def norm(t):
    t = t.replace('\r', '').replace('\xa0', ' ').replace('‏', '').replace('‎', '')
    t = re.sub(r'\[\d+\]|\(\d+\)(?=\s|$)', '', t)  # dipnot işaretleri
    lines = [re.sub(r'[ \t]+', ' ', l).strip() for l in t.split('\n')]
    out, cur = [], []
    for l in lines:
        if l: cur.append(l)
        elif cur: out.append('\n'.join(cur)); cur = []
    if cur: out.append('\n'.join(cur))
    return '\n\n'.join(p for p in out if not re.fullmatch(r'[\*\s]+', p)).strip()

def split_big(chs, limit=45000):
    out = []
    for t, b in chs:
        if len(b) <= limit: out.append((t, b)); continue
        paras = re.split(r'\n\n|(?<=[.!؟:])\n', b); cur = []; n = 0; part = 1
        for p in paras:
            cur.append(p); n += len(p)
            if n >= limit * 0.65: out.append((f'{t} — {num(part)}', '\n\n'.join(cur))); cur = []; n = 0; part += 1
        if cur:
            if n < limit * 0.2 and part > 1: out[-1] = (out[-1][0], out[-1][1] + '\n\n' + '\n\n'.join(cur))
            else: out.append((f'{t} — {num(part)}', '\n\n'.join(cur)))
    return out

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 150 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:10} {len(chs):3} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)//1000}K, en uzun {max(len(b) for _, b in chs)//1000}K')

def pages(book): return {c['title']: norm(c['text']) for c in D[book]['chapters']}

def ordered(book, order):
    P = pages(book)
    missing = [k for k in P if k not in order and k != D[book]['title']]
    assert not missing, (book, missing)
    return [(k, P[k]) for k in order if k in P and len(P[k]) > 150]

# 1) الأجنحة المتكسرة — kitaptaki sıra
write('ajniha', ordered('ajniha', ['توطئة', 'الكآبة الخرساء', 'يد القضاء', 'في باب الهيكل', 'الشعلة البيضاء', 'العاصفة', 'بحيرة النار', 'أمام عرش الموت', 'بين عشتروت والمسيح', 'التضحية', 'المنقذ']))

# 2) كليلة ودمنة — ana sayfadaki içindekiler sırası
P = pages('kelile')
toc = [l.strip() for l in P['كليلة ودمنة'].split('\n') if l.strip() in P and l.strip() != 'كليلة ودمنة']
write('kelile', ordered('kelile', toc))

# 3) حي بن يقظان — tek sayfa, bölünür
write('hayy', split_big([('حي بن يقظان', pages('hayy')['حي بن يقظان'])], 30000))

# 4) البخلاء — baştaki fihriste göre bölümlere ayır, küçükleri birleştir
b = pages('bukhala')['البخلاء']
toc_block, _, rest = b.partition('\n\nمقدمة\n\n') if '\n\nمقدمة\n\n' in b else (b[:3000], '', b)
titles = [l.strip() for l in b[:b.find('\n\n', 50) if b.startswith('فهرس') else 0].split('\n')[1:] if l.strip()]
text = b[b.find('\n\n', 50):] if b.startswith('فهرس') else b
pos = []
k = 0
for t in titles:
    m = re.search(r'(?m)^' + re.escape(t) + r'\s*$', text[k:])
    if m: pos.append((k + m.start(), t, len(m.group(0)))); k = k + m.end()
secs = [(t, norm(text[p + s:(pos[i + 1][0] if i + 1 < len(pos) else len(text))])) for i, (p, t, s) in enumerate(pos)]
if pos and pos[0][0] > 500: secs.insert(0, ('مقدمة', norm(text[:pos[0][0]])))
merged, cur, n = [], [], 0
for t, x in secs:
    cur.append((t, x)); n += len(x)
    if n >= 18000:
        merged.append((cur[0][0], '\n\n'.join((f'{tt}\n\n{xx}' if j else xx) for j, (tt, xx) in enumerate(cur)))); cur, n = [], 0
if cur: merged.append((cur[0][0], '\n\n'.join((f'{tt}\n\n{xx}' if j else xx) for j, (tt, xx) in enumerate(cur))))
write('bukhala', split_big(merged))

# 5) طوق الحمامة — risaledeki bab sırası (ana sayfadaki liste), küçük babları birleştir
P = pages('tawq')
toc = [l.strip() for l in P['طوق الحمامة'].split('\n') if l.strip() in P] or [k for k in P if k != 'طوق الحمامة']
items = ordered('tawq', toc + [k for k in P if k not in toc and k != 'طوق الحمامة'])
merged, cur, n = [], [], 0
for t, x in items:
    cur.append((t, x)); n += len(x)
    if n >= 12000:
        merged.append((' · '.join(tt for tt, _ in cur)[:120], '\n\n'.join((f'{tt}\n\n{xx}' if j else xx) for j, (tt, xx) in enumerate(cur)))); cur, n = [], 0
if cur: merged.append((' · '.join(tt for tt, _ in cur)[:120], '\n\n'.join((f'{tt}\n\n{xx}' if j else xx) for j, (tt, xx) in enumerate(cur))))
write('tawq', merged)

# 6) ألف ليلة وليلة — ciltler sırayla, büyükler bölünür; giriş 1. cildin başına
P = pages('alf-layla')
chs = [(k, P[k]) for k in ['الجزء الأول', 'الجزء الثاني', 'الجزء الثالث', 'الجزء الرابع', 'السندباد البحري'] if k in P]
chs[0] = (chs[0][0], P['ألف ليلة وليلة'] + '\n\n* * *\n\n' + chs[0][1])
write('alf-layla', split_big(chs))
