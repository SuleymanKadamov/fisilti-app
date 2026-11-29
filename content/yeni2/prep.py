# yeni2: 7 İngilizce + 1 İspanyolca kitap (Project Gutenberg, kamu malı) → <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/yeni2/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-yeni-2.json'), encoding='utf-8'))
ROMAN = r'(?:[IVXLC]+)'
SMALL = {'a', 'an', 'and', 'at', 'by', 'for', 'in', 'of', 'on', 'or', 'the', 'to', 'with'}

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
        if all(l.startswith('  ') for l in lines) and len(lines) > 1:   # şiir / girintili satırlar
            paras.append('\n'.join(l.strip() for l in lines))
        else:
            paras.append(re.sub(r'\s+', ' ', ' '.join(l.strip() for l in lines)))
    paras = [p for p in paras if p.strip('* ')]
    return '\n\n'.join(paras).strip()

def tcase(x):
    w = x.strip().rstrip('.').lower().split(' ')
    return ' '.join(v if (i and v in SMALL) else v[:1].upper() + v[1:] for i, v in enumerate(w))

def split_at(text, pattern, title_fn, start_at=0):
    ms = [m for m in re.finditer(pattern, text, flags=re.M) if m.start() >= start_at]
    return [(title_fn(m), reflow(text[m.end():(ms[i + 1].start() if i + 1 < len(ms) else len(text))])) for i, m in enumerate(ms)]

def chunk(title, text, size=30000):
    """Uzun bir bölümü paragraf sınırında ~size karakterlik parçalara böler."""
    if len(text) <= size * 1.4: return [(title, text)]
    out, cur = [], []
    for p in text.split('\n\n'):
        cur.append(p)
        if sum(len(x) for x in cur) > size: out.append('\n\n'.join(cur)); cur = []
    if cur:
        if out and sum(len(x) for x in cur) < size / 3: out[-1] += '\n\n' + '\n\n'.join(cur)
        else: out.append('\n\n'.join(cur))
    return [(f'{title} ({i + 1})', x) for i, x in enumerate(out)]

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 200 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        assert 'Gutenberg' not in b, (book, ti)
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:28} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)/1000:.1f}K, en uzun {max(len(b) for _, b in chs)//1000}K')

# Dr Jekyll and Mr Hyde — 10 bölüm, büyük harfli başlıklar ("HASTIE LANYON." mektup imzası, başlık değil)
b = body('jekyll-hyde'); st = b.rfind('\nSTORY OF THE DOOR\n')
write('jekyll-hyde', split_at(b, r'^(STORY OF THE DOOR|SEARCH FOR MR\. HYDE|DR\. JEKYLL WAS QUITE AT EASE|THE CAREW MURDER CASE|INCIDENT OF THE LETTER|INCIDENT OF DR\. LANYON|INCIDENT AT THE WINDOW|THE LAST NIGHT|DR\. LANYON’S NARRATIVE|HENRY JEKYLL’S FULL STATEMENT OF THE CASE)\s*$',
                              lambda m: tcase(m.group(1)).replace('Mr.', 'Mr').replace('Dr.', 'Dr').replace('Mr. hyde', 'Mr Hyde').replace('Dr jekyll', 'Dr Jekyll').replace('Dr lanyon', 'Dr Lanyon').replace('Henry jekyll', 'Henry Jekyll').replace('Carew', 'Carew').replace('Mr hyde', 'Mr Hyde'), st))

# The Call of the Wild — 7 bölüm
b = body('call-of-the-wild'); st = b.rfind('\nChapter I. ')
write('call-of-the-wild', split_at(b, rf'^Chapter ({ROMAN})\. (.+)$', lambda m: f'{m.group(1)}. {m.group(2).strip()}', st))

# Tom Sawyer — 35 bölüm + sonsöz; içindekilerdeki "CHAPTER I. ..." satırları atlanır
b = body('tom-sawyer'); st = b.find('\nCHAPTER I\n')
b = b.replace('\nCONCLUSION\n', '\nCHAPTER CONCLUSION\n')
write('tom-sawyer', split_at(b, rf'^CHAPTER ({ROMAN}|CONCLUSION)\s*$', lambda m: 'Conclusion' if m.group(1) == 'CONCLUSION' else f'Chapter {m.group(1)}', st))

# Heart of Darkness — 3 bölüm
b = body('heart-of-darkness'); st = b.find('\nI\n\n', 60)
write('heart-of-darkness', [c for t, x in split_at(b, r'^(I|II|III)\s*$', lambda m: f'Part {m.group(1)}', st) for c in chunk(t, x, 26000)])

# Anne of Green Gables — 38 bölüm
b = body('anne-green-gables'); st = b.find('CHAPTER I. Mrs')
write('anne-green-gables', split_at(b, rf'^CHAPTER ({ROMAN})\.? +(.+)$', lambda m: f'{m.group(1)}. {m.group(2).strip()}', st))

# The Secret Garden — 27 bölüm ("CHAPTER I.\nTHERE IS NO ONE LEFT")
b = body('secret-garden'); st = b.find('CHAPTER I.\nTHERE IS')
write('secret-garden', split_at(b, rf'^CHAPTER ({ROMAN})\.?\n(.+)$', lambda m: f'{m.group(1)}. {tcase(m.group(2).replace('“', '').replace('”', ''))}', st))

# The Importance of Being Earnest — 3 perde
b = body('importance-of-being-earnest'); st = b.find('\nFIRST ACT')
write('importance-of-being-earnest', split_at(b, r'^(FIRST|SECOND|THIRD) ACT\s*$', lambda m: f'{m.group(1).title()} Act', st))

# Pepita Jiménez — üç kısım: mektuplar, Paralipómenos, Epílogo; uzun kısımlar ~30K'lık parçalara bölünür
b = body('pepita-jimenez'); b = b[b.find('El señor deán'):]
intro_end = b.find('\n-I-\n')
chs = [('Prólogo', reflow(b[:intro_end]))]
parts = re.split(r'^-(I|II|III)-\s*$', b[intro_end:], flags=re.M)
for i in range(1, len(parts), 2):
    rest = parts[i + 1].strip('\n')
    name, _, txt = rest.partition('\n')
    chs += chunk(f'{parts[i]}. {name.strip().strip("_")}', reflow(txt))
write('pepita-jimenez', chs)
