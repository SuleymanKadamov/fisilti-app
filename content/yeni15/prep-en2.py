# Project Gutenberg metinlerini temizler ve bölümlere ayırır -> <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/en2/prep.py   (kitaplar-en-2.json bu klasörde olmalı)
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-en-2.json'), encoding='utf-8'))
ROMAN = r'(?:[IVXLC]+)'

def body(k):
    t = D[k]['text'].replace('\r', '').replace('﻿', '')
    s = t.find('*** START'); e = t.find('*** END')
    return t[t.find('\n', s) + 1:e]

def reflow(text):
    text = re.sub(r'\[Illustration[^\]]*\]', '', text, flags=re.S)
    text = re.sub(r'(?<![\w*])_([^_\n][^_]*?)_(?![\w*])', r'\1', text)  # _italik_ işaretleri
    text = text.replace('--', '—')
    paras = []
    for block in re.split(r'\n\s*\n', text):
        lines = [l.rstrip() for l in block.split('\n') if l.strip()]
        if not lines: continue
        if all(l.startswith('  ') for l in lines) and len(lines) > 1:  # şiir / girintili alıntı
            paras.append('\n'.join(l.strip() for l in lines))
        else:
            paras.append(re.sub(r'\s+', ' ', ' '.join(l.strip() for l in lines)))
    paras = [p for p in paras if p not in ('*', '* * *', '*       *       *       *       *')]
    return '\n\n'.join(paras).strip()

def split_at(text, pattern, title_fn, start_at=0):
    ms = [m for m in re.finditer(pattern, text, flags=re.M) if m.start() >= start_at]
def split_at(text, pattern, title_fn, start_at=0):
    ms = [m for m in re.finditer(pattern, text, flags=re.M) if m.start() >= start_at]
    out = []
    for i, m in enumerate(ms):
        end = ms[i + 1].start() if i + 1 < len(ms) else len(text)
        out.append((title_fn(m), reflow(text[m.end():end])))
    return out

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 200 < len(b) < 200000, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:18} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)//1000}K, en uzun {max(len(b) for _, b in chs)//1000}K')

SMALL = {'a','an','and','at','by','for','in','of','on','or','the','to','with'}
def tcase(x):
    w = x.lower().split(' ')
    return ' '.join(v if (i and v in SMALL) else v[:1].upper() + v[1:] for i, v in enumerate(w))

def roman_title(word):
    return lambda m: f'{word} {m.group(1)}'

# Pride and Prejudice — önsöz ve resim listesi atlanır; "Chapter I." bir resim altyazısının içinde
b = body('pride-prejudice')
b = b.replace('[Illustration: ·PRIDE AND PREJUDICE·\n\n\n\n\nChapter I.]', '\nCHAPTER I.\n')
b = re.sub(r'\[Illustration:[^\[\]]*(?:\[[^\]]*\][^\[\]]*)*\]', '', b)  # iç içe köşeli parantezli resim altyazıları
b = b[:b.rfind('CHISWICK PRESS')]
st = b.find('\nCHAPTER I.\n')
write('pride-prejudice', split_at(b, rf'^(?:CHAPTER|Chapter) ({ROMAN})\.?\]?\s*$', roman_title('Chapter'), st))

# Frankenstein — 4 mektup + 24 bölüm
b = body('frankenstein'); st = b.find('\nLetter 1\n', b.find('Chapter 24') + 20)
write('frankenstein', split_at(b, r'^(Letter|Chapter) (\d+)\s*$', lambda m: f'{m.group(1)} {m.group(2)}', st))

# Sherlock Holmes — 12 öykü, her biri bir bölüm (I., II. alt bölüm numaraları metinde kalır)
b = body('sherlock-holmes'); st = b.find('I. A SCANDAL IN BOHEMIA')
write('sherlock-holmes', split_at(b, rf'^({ROMAN})\. ([A-Z][A-Z’\'\- ]+)\s*$', lambda m: tcase(m.group(2)), st))

# Metamorphosis — 3 bölüm
b = body('metamorphosis')
write('metamorphosis', split_at(b, r'^(I|II|III)\s*$', lambda m: f'Part {m.group(1)}'))

# Peter Pan — "Chapter I.\nPETER BREAKS THROUGH"
b = body('peter-pan'); st = b.find('\nChapter I.\n', b.find('WHEN WENDY GREW UP') + 20)
write('peter-pan', split_at(b, rf'^Chapter ({ROMAN})\.\n([^\n]+)\n', lambda m: f'{m.group(1)}. {tcase(m.group(2).strip())}', st))
