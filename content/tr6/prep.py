# tr6: Vikikaynak'tan kamu malı Türkçe eserler
#  - Nutuk (Mustafa Kemal Atatürk, 1927; yazar 1938'de öldü → kamu malı). 19 bölümün tamamı, Gençliğe Hitabe dahil.
#    Ekteki "Vesikalar" (resmî belgeler) okunacak metin olmadığı için alınmadı; metindeki "(Vesika: N)" atıfları özgün metnin parçası olarak durur.
#  - Ömer Seyfettin (1920'de öldü): uygulamada olmayan 4 tam öykü → Bomba ve Diğer Hikâyeler'in sonuna eklenir.
#    ("Cimnastiğe Dair - 2" yalnız ikinci kısım, "Hektor ile Akhilleüs" İlyada'dan bir parça olduğu için alınmadı: yarım eser yok.)
# Girdi: content/tr6/kitaplar-tr-6.json (tarayıcıda Vikikaynak API'sinden toplandı)
# Çalıştır: python content/tr6/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-tr-6.json'), encoding='utf-8'))

def tidy(t):
    t = t.replace('\xa0', ' ').replace('﻿', '')
    t = re.sub(r'\n\s*Dipnotlar\s*\n[\s\S]*$', '', t)
    t = re.sub(r'\n\s*(Sayfa başı|Kaynakça)\s*$', '', t)
    t = re.sub(r'[ \t]+', ' ', t); t = re.sub(r' *\n *', '\n', t); t = re.sub(r'\n{3,}', '\n\n', t)
    return t.strip()

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 150 < len(b) < 200000 and 0 < len(ti) <= 200, (book, ti, len(b))
        assert 'Vikikaynak' not in b and 'Wikisource' not in b, (book, ti)
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    ls = [len(b) for _, b in chs]
    print(f'{book:20} {len(chs):3} bölüm, {sum(ls)//1000:4}K, en kısa {min(ls)}, en uzun {max(ls)}')

ROMAN = 'I II III IV V VI VII VIII IX X XI XII XIII XIV XV XVI XVII XVIII XIX'.split()
TARGET, MAXLEN = 24000, 48000   # bir okuma bölümü ≈ 10 sayfa; çok uzun kısımlar paragraftan bölünür

def split_long(text):
    out, cur = [], ''
    for para in text.split('\n\n'):
        if cur and len(cur) + len(para) > MAXLEN * 0.6: out.append(cur); cur = ''
        cur = (cur + '\n\n' + para) if cur else para
    if cur: out.append(cur)
    return out

chs = []
for b in D['NUTUK']:
    roman = ROMAN[b['i'] - 1]
    secs = [(p['title'].strip() or b['title'], tidy(p['text'])) for p in b['parts']]
    secs = [(t, x) for t, x in secs if x]
    groups, cur = [], []
    for t, x in secs:
        pieces = split_long(x) if len(x) > MAXLEN else [x]
        for k, piece in enumerate(pieces):
            title = t if k == 0 else f'{t} (devam)'
            size = sum(len(y) for _, y in cur)
            if cur and size + len(piece) > TARGET and size > TARGET * 0.4: groups.append(cur); cur = []
            cur.append((title, piece))
    if cur: groups.append(cur)
    for gi, g in enumerate(groups):
        head = g[0][0]
        body = []
        for j, (t, x) in enumerate(g):
            if j > 0 and not t.endswith('(devam)'): body.append(t)   # kısım başlığı metnin içinde
            body.append(x)
        title = f'{roman}. Bölüm — {b["title"]}' if gi == 0 and len(groups) == 1 else head
        if gi == 0 and len(groups) > 1: title = f'{roman}. {head}'
        chs.append((title[:200], '\n\n'.join(body)))
assert any('Ey Türk gençliği' in x for _, x in chs[-2:]), 'Gençliğe Hitabe yok'
assert chs[0][1].startswith('1335 senesi'), chs[0][1][:40]
write('nutuk', chs)

OS = [(k, tidy(v)) for k, v in D['OS'].items()]
write('omer-seyfettin-ek', OS)
