# uz3: Abdulla Qodiriy — Mehrobdan chayon (1929). Kaynak: taranmış PDF (Kirill, 1994 baskısı),
# tesseract (uzb_cyrl) ile yazıya çevrildi → mehrobdan-chayon.ocr.txt (sayfalar \f ile ayrılmış değil, sırayla birleşik).
# Burada: sayfa başlığı ve dipnotlar (editör açıklamaları) atılır, OCR'ın "!"→"1", "?"→"2" hataları düzeltilir,
# bölümlere ayrılır ve uygulamadaki diğer Özbekçe kitaplar gibi LATİN harfe çevrilir.
# Çalıştır: python content/uz3/prep.py
import os, re, glob
here = os.path.dirname(os.path.abspath(__file__))
PAGES = sorted(glob.glob('/tmp/mc/p-*.png.out.txt'))  # sayfa sayfa OCR (yoksa birleşik dosya kullanılır)

HEADER = 'Меҳробдан чаён (роман). Абдулла Қодирий'
DEF = re.compile(r'^\S{1,3}\s+[А-ЯЁЎҚҒҲ“"]|^[А-ЯЁЎҚҒҲ][а-яёўқғҳъ\- ]{1,30}\s*[–—-]\s|^\d')

def clean_page(t):
    t = t.replace('\f', '')
    lines = t.split('\n')
    if lines and lines[0].strip().startswith(HEADER[:12]): lines = lines[1:]
    blocks = re.split(r'\n\s*\n', '\n'.join(lines).strip())
    # sayfa sonundaki dipnot blokları
    while blocks:
        b = blocks[-1].strip(); ls = [l for l in b.split('\n') if l.strip()]
        if not ls: blocks.pop(); continue
        if re.fullmatch(r'\d{1,3}', b): blocks.pop(); continue                    # sayfa numarası
        if ls[0].startswith('—') or ls[0].startswith('–'): break                   # diyalog
        if re.match(r'^(\d{1,2}|б)[.,]\s+[А-ЯЁЎҚҒҲЪ"“(]{2}', ls[-1].strip()) and ls[-1].strip().upper() == ls[-1].strip(): break  # sayfa sonundaki bölüm başlığı
        hits = sum(1 for l in ls if DEF.match(l.strip()) or len(l.strip()) < 8)
        if len(b) < 500 and hits * 2 >= len(ls): blocks.pop(); continue
        break
    return '\n\n'.join(blocks)

if PAGES:
    raw = '\n\n'.join(clean_page(open(p, encoding='utf-8').read()) for p in PAGES)
else:
    raw = open(os.path.join(here, 'mehrobdan-chayon.ocr.txt'), encoding='utf-8').read()

t = raw
# başlık satırı önceki/sonraki satıra yapışıksa ayır
t = re.sub(r'(?m)^((?:\d{1,2}|б)[.,]\s+[А-ЯЁЎҚҒҲЪ"“(][А-ЯЁЎҚҒҲЪ0-9 ,.;:!?"“”()—–-]{2,80})$', r'\n\1\n', t)
# OCR: harf yerine rakam ("0ч-чи" → "оч-чи", "вақт 03" → "вақт оз")
t = re.sub(r'(?<![\d])0(?=[а-яёўқғҳ])', 'о', t)
t = re.sub(r'(?<![\d\w])03(?![\d])', 'оз', t)
# OCR: "!" → "1", "?" → "2" (kelimeye yapışık); dipnot işaretleri (yapışık rakam) silinir
t = re.sub(r'(?<=[а-яёўқғҳъ])1(?=\s*(?:$|[—–"“”»)]|\n|\s+[А-ЯЁЎҚҒҲ—–]))', '!', t, flags=re.M)
t = re.sub(r'(?<=[А-ЯЁЎҚҒҲа-яёўқғҳъ])2(?=\s*(?:$|[—–"“”»)]|\n|\s+[А-ЯЁЎҚҒҲ—–]))', '?', t, flags=re.M)
t = re.sub(r'(?<=[А-ЯЁЎҚҒҲа-яёўқғҳъ.,!?"”])\d{1,2}(?=[\s.,;:!?"”»)])', '', t)
t = re.sub(r'(?<=[а-яёўқғҳъ])\)(?=\s+[–—])', '!', t)                                # "Раъно) – деди"
t = re.sub(r'(?<=[а-яёўқғҳъ])-\n(?=[а-яёўқғҳ])', '', t)                             # tireleme
paras = []
for b in re.split(r'\n\s*\n', t):
    s = re.sub(r'\s*\n\s*', ' ', b).strip()
    if s: paras.append(s)
# sayfa sonunda bölünmüş paragrafları birleştir
merged = []
for p in paras:
    if merged and not re.search(r'[.!?…:»"”)]$', merged[-1]) and re.match(r'^[а-яёўқғҳ]', p):
        merged[-1] += ' ' + p
    else:
        merged.append(p)

# ---------- Kirill → Latin (1995 imlosi, uygulamadaki diğer kitaplar gibi o‘ g‘ ’) ----------
V = set('аеёиоуэюяўАЕЁИОУЭЮЯЎ')
M = {'а':'a','б':'b','в':'v','г':'g','д':'d','ж':'j','з':'z','и':'i','й':'y','к':'k','л':'l','м':'m','н':'n','о':'o','п':'p',
     'р':'r','с':'s','т':'t','у':'u','ф':'f','х':'x','ч':'ch','ш':'sh','щ':'sh','ъ':'’','ь':'','ы':'i','э':'e','ю':'yu','я':'ya',
     'ё':'yo','ў':'o‘','қ':'q','ғ':'g‘','ҳ':'h'}
def lat(s):
    out = []
    for i, ch in enumerate(s):
        lo = ch.lower(); up = ch != lo
        prev = s[i-1] if i else ' '
        if lo == 'е':
            r = 'ye' if (not prev.isalpha() or prev in V or prev in 'ъьЪЬ') else 'e'
        elif lo == 'ц':
            r = 's' if not prev.isalpha() else 'ts'
        elif lo in M:
            r = M[lo]
        else:
            out.append(ch); continue
        if up and r:
            nxt = s[i+1] if i + 1 < len(s) else ' '
            r = r.upper() if (nxt.isalpha() and nxt.isupper()) or (prev.isalpha() and prev.isupper() and not nxt.isalpha()) else r[0].upper() + r[1:]
            r = r.replace('O‘'.upper(), 'O‘').replace('G‘'.upper(), 'G‘')
        out.append(r)
    return ''.join(out)

# başlıklar büyük harfli: cümle düzenine çevir, metinde hep büyük harfle geçen kelimeleri (özel isimler) koru
_body = lat(' '.join(merged))
_caps = {}
for w in re.findall(r"[A-Za-z‘’]+", _body):
    k = w.lower(); _caps.setdefault(k, [0, 0]); _caps[k][0 if w[0].isupper() else 1] += 1
def nice(s):
    out = []
    for i, w in enumerate(s.lower().split(' ')):
        core = re.sub(r"[^a-z‘’]", '', w)
        cap = i == 0 or (core in _caps and _caps[core][0] > 2 and _caps[core][0] > 3 * _caps[core][1])
        out.append(w[:1].upper() + w[1:] if cap and w else w)
    return ' '.join(out)

# ---------- bölümler ----------
HEAD = re.compile(r'^(\d{1,2}|б)[.,]\s+([А-ЯЁЎҚҒҲЪ"“(].{1,80})$')
chapters, cur, title = [], [], 'Muallifdan'
started = False
for p in merged:
    m = HEAD.match(p)
    if m and m.group(2).upper() == m.group(2):
        if cur: chapters.append((title, cur))
        n = 6 if m.group(1) == 'б' else int(m.group(1))
        name = m.group(2).rstrip('.,:;').replace('ЖАЖЖИ ҚИЗНИ?', 'ЖАЖЖИ ҚИЗНИ?')
        tt = nice(lat(name))
        for x, y in (('Amir umarxonning', 'Amir Umarxonning'), ('ra’noz', 'Ra’no?'), ('Mahxdumning', 'Maxdumning'), ('"fotiha', '"Fotiha'), ('mahbasi"', 'mahbasi')):
            tt = tt.replace(x, y)
        title, cur = f'{n}. {tt}', []
        started = True; continue
    if p.strip() == 'МИРЗО АНВАРНИНГ КЕЙИНГИ ҲАЁТИ ТЎҒРИСИДА':
        if cur: chapters.append((title, cur))
        title, cur = 'Mirzo Anvarning keyingi hayoti to‘g‘risida', []; continue
    if not started:
        # kapak sayfası (yayınevi bilgisi) atılır; yazarın önsözü kalır
        if p.startswith('Рўмоннинг мавзуъи'): cur = []; continue
        if any(k in p for k in ('Тошкент', 'нашриёти', '1994', 'МЕҲРОБДАН ЧАЁН', 'Худоёрхон ва муншийлари', 'Абдулла Қодирий')) and len(p) < 120 and not cur:
            continue
    cur.append(p)
if cur: chapters.append((title, cur))

d = os.path.join(here, 'mehrobdan-chayon'); os.makedirs(d, exist_ok=True)
for f in os.listdir(d): os.remove(os.path.join(d, f))
for i, (ti, ps) in enumerate(chapters):
    body = '\n\n'.join(lat(p) for p in ps)
    assert 100 < len(body) < 200000, (ti, len(body))
    open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti + '\n\n' + body + '\n')
print(len(chapters), 'bölüm', sum(len('\n\n'.join(ps)) for _, ps in chapters) // 1000, 'K')
print([t for t, _ in chapters])
