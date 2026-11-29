# yeni1: Wuthering Heights, The Time Machine (Gutenberg, İngilizce) + Doña Perfecta (Gutenberg 15725, İspanyolca;
# ders kitabı baskısı: önsöz, notlar, sözlük ve satır numaraları çıkarılır, sadece Galdós'un metni kalır)
# Çalıştır: python content/yeni1/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-yeni-1.json'), encoding='utf-8'))
ROMAN = r'(?:[IVXLC]+)'

def body(k):
    t = D[k]['text'].replace('\r', '').replace('﻿', '')
    s = t.find('*** START'); e = t.find('*** END')
    return t[t.find('\n', s) + 1:e]

def reflow(text):
    text = re.sub(r'\[Illustration[^\]]*\]', '', text, flags=re.S)
    text = re.sub(r'(?<![\w*])_([^_\n][^_]*?)_(?![\w*])', r'\1', text)
    text = text.replace('--', '—')
    paras = []
    for block in re.split(r'\n\s*\n', text):
        lines = [l.rstrip() for l in block.split('\n') if l.strip()]
        if not lines: continue
        paras.append(re.sub(r'\s+', ' ', ' '.join(l.strip() for l in lines)))
    paras = [p for p in paras if p.strip('* ') ]
    return '\n\n'.join(paras).strip()

def split_at(text, pattern, title_fn, start_at=0, clean=reflow):
    ms = [m for m in re.finditer(pattern, text, flags=re.M) if m.start() >= start_at]
    return [(title_fn(m), clean(text[m.end():(ms[i + 1].start() if i + 1 < len(ms) else len(text))])) for i, m in enumerate(ms)]

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 200 < len(b) < 200000, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:18} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)//1000}K, en uzun {max(len(b) for _, b in chs)//1000}K')

# Wuthering Heights — 34 bölüm
b = body('wuthering-heights'); st = b.find('\nCHAPTER I\n')
write('wuthering-heights', split_at(b, rf'^CHAPTER ({ROMAN})\s*$', lambda m: f'Chapter {m.group(1)}', st))

# The Time Machine — 16 bölüm (" I." gibi girintili başlıklar), sonundaki "EPILOGUE" son bölüme dahil
b = body('time-machine'); st = 0
tm = split_at(b, rf'^\s*({ROMAN})\.\s*$', lambda m: m.group(1), st)
tm = [(f'{r}. {x.split(chr(10))[0]}', x.partition('\n\n')[2]) if len(x.split(chr(10))[0]) < 40 else (f'Chapter {r}', x) for r, x in tm]
write('time-machine', tm)

# Doña Perfecta — 33 bölüm; her bölümün ikinci satırı =başlık=
b = body('dona-perfecta')
b = b[:b.find('\n                                   NOTES\n')]
b = re.sub(r'^\[\d+\]', '', b, flags=re.M)          # kenar satır numaraları
b = re.sub(r'=([^=]{1,200})=', r'\1', b)               # =vurgu= işaretleri
st = b.find('\n                                    I\n') - 1
def dp_clean(t):
    t = t.strip('\n')
    m = re.match(r'\s*([^\n]+)\n', t)               # bölüm başlığı satırı (varsa)
    return reflow(t)
def dp_split():
    ms = [m for m in re.finditer(rf'^ {{20,}}({ROMAN})\.?[ \t]*$', b, flags=re.M) if m.start() >= st]
    out = []
    for i, m in enumerate(ms):
        seg = b[m.end():(ms[i + 1].start() if i + 1 < len(ms) else len(b))].strip('\n')
        first, _, rest = seg.partition('\n\n')
        title = re.sub(r'\s+', ' ', first).strip().replace('--', '—').replace('_', '')
        if len(title) < 120 and all(l.startswith(' ' * 10) for l in first.split('\n') if l.strip()):
            out.append((f'{m.group(1)}. {title}', reflow(rest)))
        else:
            out.append((m.group(1), reflow(seg)))
    if len(out[-1][1]) < 200:  # XXXIII iki satırlık kapanış: XXXII'nin sonuna eklenir
        t, x = out.pop(); out[-1] = (out[-1][0], out[-1][1] + '\n\n' + t + '\n\n' + x)
    return out
write('dona-perfecta', dp_split())
