# tr3: Kuyucaklı Yusuf (Sabahattin Ali, 1937) + Tevfik Fikret şiirleri (Vikikaynak)
# Kuyucaklı Yusuf: taranmış kitabın yazıya çevrilmiş hali (OCR). Yayınevinin sayfaları, editör notu,
# dipnotlar (kelime açıklamaları) ve sayfa numaraları çıkarılır; sadece Sabahattin Ali'nin metni kalır.
# Çalıştır: python content/tr3/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 100 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:18} {len(chs):3} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)//1000}K, en uzun {max(len(b) for _, b in chs)//1000}K')

# ---------------- Kuyucaklı Yusuf ----------------
t = json.load(open(os.path.join(here, 'kitaplar-tr3-kuyucakli.json'), encoding='utf-8'))['text']
t = t.replace('\r', '').replace('\xa0', ' ')
start = t.index('\nBirinci Bölüm')
END = 'yeni bir hayata doğru yürüyecekti.'
t = t[start:t.index(END) + len(END)]
blocks = re.split(r'\n\s*\n', t)
out = []
for b in blocks:
    s = b.strip()
    if not s: continue
    if re.fullmatch(r'[0-9IlR]{1,3}\s*\.?', s): continue                  # sayfa / kısım numarası
    if re.match(r'^[0-9Il]{1,2}\s+[A-ZÇĞİÖŞÜ(“"a-zçğıöşü]', s) and len(s) < 600:
        continue                                                           # dipnot: "1 Kalın yünden dokunmuş yağmurluk."
    # OCR'da rakamı bozulmuş dipnotlar: "ı o Küçümseme.", "s Karşılık, karşılama."
    if len(s) < 500 and re.match(r'^[0-9Ilısoqr¹²³]{1,2}( [0-9Ilısoqr]{1,2})? [A-ZÇĞİÖŞÜ][^“”"«»—]*$', s) and re.search(r'[.)]\s*$', s):
        continue
    if 'ə' in s or 'Ə' in s or (len(s) < 15 and not re.search(r'[.!?…:”"-]$', s) and not s.endswith('Bölüm')):
        continue                                                           # resimlerden çıkan OCR çöpü
    out.append(s)
t = '\n\n'.join(out)
t = re.sub(r'(?<=[a-zçğıöşüâîûA-ZÇĞİÖŞÜ])-\s*\n\s*(?=[a-zçğıöşüâîû])', '', t)   # satır sonu tirelemesi
t = re.sub(r'(?<=[a-zçğıöşüâîû])[1-9¹²³](?=[\s.,;:!?)”])', '', t)           # dipnot işareti (rakam)
t = re.sub(r'(?<=[a-zçğıöşüâîû][,.;:])[1-9](?=\s)', '', t)                      # "kıraatiydi.2" → "kıraatiydi."
t = re.sub(r'(?<=[,.;:])[1-9](?=\s)', '', t)
# OCR'da "!" ya da "?" olarak okunan dipnot işaretleri: cümle ortasında, küçük harfle devam ediyorsa
t = re.sub(r'(?<=[a-zçğıöşüâîû])[!?](?= (?![dn])[a-zçğıöşü])', '', t)
t = t.replace('|', '')
paras = [re.sub(r'\s+', ' ', p).strip() for p in t.split('\n\n')]
# sayfa sonunda bölünen paragrafları birleştir (küçük harfle devam ediyorsa)
merged = []
for p in paras:
    if not p: continue
    if merged and merged[-1].endswith('-') and re.match(r'^[a-zçğıöşüâîû]', p):
        merged[-1] = merged[-1][:-1] + p          # sayfa sonunda tirelenmiş kelime
        continue
    if merged and not re.search(r'[.!?…:»”"]$', merged[-1]) and re.match(r'^[a-zçğıöşüâîû]', p) and not re.fullmatch(r'(Birinci|İkinci|Üçüncü) Bölüm', merged[-1]):
        merged[-1] += ' ' + p
    else:
        merged.append(p)
parts, cur, name = [], [], None
for p in merged:
    m = re.fullmatch(r'(Birinci|İkinci|Üçüncü) Bölüm', p)
    if m:
        if cur: parts.append((name, cur))
        name, cur = p, []
    else: cur.append(p)
parts.append((name, cur))
assert [n for n, _ in parts] == ['Birinci Bölüm', 'İkinci Bölüm', 'Üçüncü Bölüm'], [n for n, _ in parts]
chs = []
for name, ps in parts:
    k, buf, n = 1, [], 0
    for p in ps:
        buf.append(p); n += len(p)
        if n > 24000:
            chs.append((f'{name} — {k}', '\n\n'.join(buf))); buf, n, k = [], 0, k + 1
    if buf:
        if n < 6000 and chs: chs[-1] = (chs[-1][0], chs[-1][1] + '\n\n' + '\n\n'.join(buf))
        else: chs.append((f'{name} — {k}', '\n\n'.join(buf)))
write('kuyucakli-yusuf', chs)

# ---------------- Tevfik Fikret ----------------
D = json.load(open(os.path.join(here, 'kitaplar-tr3-fikret.json'), encoding='utf-8'))['tevfik-fikret']
def tidy(x):
    x = re.split(r'\n\s*(?:Kaynak:|Telif durumu:|Bu eser, kültürel öneminden|Bu eser, yazarının)', x)[0]
    lines = [re.sub(r'[ \t]+', ' ', l).strip() for l in x.replace('\xa0', ' ').split('\n')]
    out, cur = [], []
    for l in lines:
        if l: cur.append(l)
        elif cur: out.append('\n'.join(cur)); cur = []
    if cur: out.append('\n'.join(cur))
    return '\n\n'.join(out).strip()
seen, items = set(), []
for p in D:
    title = p['title'].split('/')[-1].strip()
    if title in ('Rübâb-ı Şikeste', 'Tevfik Fikrete', 'Derd-i Nîhân'): continue   # içindekiler / başkasının şiiri / boş kopya
    x = tidy(p['text'])
    if len(x) < 150 or title in seen: continue
    seen.add(title); items.append((title, x))
order = ['Sis', 'Balıkçılar', 'Han-ı Yağma', 'Doksan Beşe Doğru', 'Millet Şarkısı', 'Târîh-i Kadîm', "Târîh-i Kadîm'e Zeyl", "Halûk'un Bayramı", "Halûk'un İnancı", 'Promete']
items.sort(key=lambda a: (order.index(a[0]) if a[0] in order else 99, a[0]))
chs, cur, n = [], [], 0
for t2, x in items:
    cur.append((t2, x)); n += len(x)
    if n >= 9000:
        chs.append((f'{cur[0][0]} — {cur[-1][0]}' if len(cur) > 1 else cur[0][0], '\n\n* * *\n\n'.join(f"{a.replace('i', 'İ').upper()}\n\n{b}" for a, b in cur))); cur, n = [], 0
if cur:
    last = '\n\n* * *\n\n'.join(f"{a.replace('i', 'İ').upper()}\n\n{b}" for a, b in cur)
    if n < 4000 and chs: chs[-1] = (chs[-1][0].split(' — ')[0] + ' — ' + cur[-1][0], chs[-1][1] + '\n\n* * *\n\n' + last)
    else: chs.append((f'{cur[0][0]} — {cur[-1][0]}' if len(cur) > 1 else cur[0][0], last))
write('tevfik-fikret', chs)
