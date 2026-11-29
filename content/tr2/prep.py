# Türkçe kitaplar: Vikikaynak (şiir, fıkra, Antigone) + İçimizdeki Şeytan (archive.org, önsöz ve sözlük çıkarılmış)
# Çalıştır: python content/tr2/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-tr-2.json'), encoding='utf-8'))

def tidy(t):
    t = re.split(r'\n\s*(?:Kaynak:|Telif durumu:|Bu eser, kültürel öneminden)', t)[0]
    t = t.replace('\r', '').replace('\xa0', ' ').replace('\t', ' ').replace('`', '’')
    lines = [re.sub(r'[ ]+', ' ', l).strip() for l in t.split('\n')]
    out, cur = [], []
    for l in lines:
        if l: cur.append(l)
        elif cur: out.append('\n'.join(cur)); cur = []
    if cur: out.append('\n'.join(cur))
    return '\n\n'.join(out).strip()

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 100 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:18} {len(chs):3} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)//1000}K, en uzun {max(len(b) for _, b in chs)//1000}K')

def anthology(items, target=14000):
    """[(başlık, metin)] -> bölümler; her bölüm birkaç şiir/fıkra, başlığı ilk ve son eserin adı"""
    chs, cur, n = [], [], 0
    def flush():
        if not cur: return
        title = cur[0][0] if len(cur) == 1 else f'{cur[0][0]} — {cur[-1][0]}'
        chs.append((title[:120], '\n\n* * *\n\n'.join(f"{t.replace('i', 'İ').upper()}\n\n{x}" for t, x in cur)))
    for t, x in items:
        cur.append((t, x)); n += len(x)
        if n >= target: flush(); cur, n = [], 0
    flush()
    return chs

def items(book, fix=lambda t, x: x):
    out = []
    for p in D[book]:
        title = p['title'].split('/')[-1].replace(' (Orhan Veli)', '').strip()
        x = tidy(fix(title, p['text']))
        if len(x) < 40: continue
        out.append((title, x))
    return out

tr_key = lambda s: s.lower().replace('â', 'a').replace('ç', 'c~').replace('ğ', 'g~').replace('ı', 'h~').replace('i', 'i').replace('ö', 'o~').replace('ş', 's~').replace('ü', 'u~')

# Orhan Veli — imza satırlarını ve aralıklı başlıkları at
def ov(t, x):
    x = re.sub(r'(?m)^\s*Orhan (VEL[İI]|Veli)\s*$', '', x)
    x = re.sub(r'(?m)^(?:\S ){3,}\S\s*$', '', x)  # "A H M E T L E R"
    return x
ovs = sorted([(t if t != '?' else 'Neden?', x) for t, x in items('orhan-veli', ov)], key=lambda a: tr_key(a[0]))
write('orhan-veli', anthology(ovs, 12000))

# Nasreddin Hoca
write('nasreddin-hoca', anthology(sorted(items('nasreddin-hoca'), key=lambda a: tr_key(a[0])), 12000))

# Yunus Emre — Vikikaynak uyarısı ve gönüllü sözlükleri çıkar (sadece tırnak içindeki şiir)
def ye(t, x):
    x = re.sub(r'Bu çalışmanın düzen ve biçim.*?bakabilirsiniz\.', '', x, flags=re.S)
    m = re.search(r'“\s*(.*?)\s*”\s*(\n|$)', x, flags=re.S)
    if m and len(m.group(1)) > 80: x = m.group(1)
    x = re.split(r'\n\s*\n(?=[^\n]{1,30} ?: )', x)[0]  # "Cehd : Gayret" türü sözlük
    return x
write('yunus-emre', anthology(sorted(items('yunus-emre', ye), key=lambda a: tr_key(a[0])), 11000))

# Mehmet Âkif
write('mehmet-akif', anthology(sorted(items('mehmet-akif'), key=lambda a: tr_key(a[0])), 14000))

# Halk şiiri: önce Karacaoğlan, sonra Pir Sultan Abdal
kara = sorted([(p['title'], tidy(p['text'])) for p in D['halk-siiri'] if p['from'].startswith('Karacaoğlan') and len(p['text']) > 40], key=lambda a: tr_key(a[0]))
pir = sorted([(p['title'], tidy(p['text'])) for p in D['halk-siiri'] if p['from'].startswith('Pir Sultan') and len(p['text']) > 40], key=lambda a: tr_key(a[0]))
chs = [(f'Karacaoğlan: {t}', b) for t, b in anthology(kara, 12000)] + [(f'Pir Sultan Abdal: {t}', b) for t, b in anthology(pir, 12000)]
write('halk-siiri', chs)

# Ahmet Haşim
write('ahmet-hasim', anthology(sorted(items('ahmet-hasim'), key=lambda a: tr_key(a[0])), 10000))

# Antigone (Sophokles, çeviri: Sabahattin Ali) — önsöz + oyun, sahnelere göre bölünür
ant = tidy(D['__single'][0]['text'])
pre, _, play = ant.partition('\n\nKİŞİLER') if '\n\nKİŞİLER' in ant else ant.partition('\n\nŞAHISLAR')
paras = (('KİŞİLER' + play) if play else ant).split('\n\n')
parts, cur, n = [], [], 0
for p in paras:
    cur.append(p); n += len(p)
    if n > 22000 and re.match(r'^[A-ZÇĞİÖŞÜ]{3,}', p):
        parts.append('\n\n'.join(cur)); cur, n = [], 0
if cur: parts.append('\n\n'.join(cur))
chs = ([('Önsöz (Sabahattin Ali)', pre)] if play else []) + [(f'Antigone — {i+1}. kısım', x) for i, x in enumerate(parts)]
write('antigone', chs)

# İçimizdeki Şeytan
t = json.load(open(os.path.join(here, 'icimizdeki-seytan.json'), encoding='utf-8'))['text']
end = t.find('“Fakat beklemek lazım... Uzun zaman!”')
t = t[:end + len('“Fakat beklemek lazım... Uzun zaman!”')]  # sondaki kelime sözlüğü (yayınevi notu) atılır
t = t.replace('İÇİMİZDEKİ ŞEYTAN', '', 1)
ROM = r'(?:H|[IVXİi]{1,6}|XX[IVXİi]{0,4})'
SEP = r'(?:\*|\||I)\s*[>»”]+'
# bölüm başlıkları ve süs ayraçları
t = re.sub(rf'\n\s*\n\s*{SEP}\s*\n', '\n\n§SEP§\n\n', t)
t = re.sub(rf'\n\s*\n\s*(?:Kk )?{ROM}\s*(?:>?»)?\s*\n', '\n\n§CH§\n\n', t)
t = re.sub(r'(?<=[a-zçğıöşüâîû])-\s*\n\s*(?=[a-zçğıöşü])', '', t)  # satır sonu tirelemesi
t = re.sub(r'(?<=[a-zçğıöşüâîû])\d{1,3}(?=[\s.,;:!?…”)]|$)', '', t)  # dipnot numaraları
# OCR: cümle ortasında yanlışlıkla büyük harf olmuş kelimeler (metinde küçük hali de geçiyorsa düzelt)
low = {}
for w in re.findall(r'\b[a-zçğıöşüâîû]\w+', t): low[w] = low.get(w, 0) + 1
def lowfix(m):
    w = m.group(2); lw = ('i' if w[0] == 'İ' else 'ı' if w[0] == 'I' else w[0].lower()) + w[1:]
    return m.group(1) + (lw if low.get(lw, 0) >= 2 and len(w) > 2 else w)
t = re.sub(r'(?<=[a-zçğıöşüâîû,;])(\s+)([A-ZÇĞİÖŞÜ][a-zçğıöşüâîû]+)', lowfix, t)
paras = [re.sub(r'\s+', ' ', p).strip() for p in re.split(r'\n\s*\n', t)]
paras = ['* * *' if p == '§SEP§' else p for p in paras if p]
chapters, cur = [], []
for p in paras:
    if p == '§CH§':
        if cur: chapters.append(cur); cur = []
    else: cur.append(p)
if cur: chapters.append(cur)
chapters = [c for c in chapters if sum(len(x) for x in c) > 500]
write('icimizdeki-seytan', [(f'{i+1}. Bölüm', '\n\n'.join(c).replace('\n\n* * *\n\n* * *', '\n\n* * *')) for i, c in enumerate(chapters)])
