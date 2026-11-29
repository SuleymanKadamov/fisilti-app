# Project Gutenberg metinlerini temizler ve bölümlere ayırır -> <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/dedektif/prep.py   (kitaplar-dedektif.json bu klasörde olmalı)
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-dedektif.json'), encoding='utf-8'))
ROMAN = r'(?:[IVXLC]+)'

def body(k):
    t = D[k].replace('\r', '').replace('﻿', '')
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

# ---------------------------------------------------------------- dedektif kitapları
def dedent(b): return re.sub(r'(?m)^ {4,8}(?=\S)', '', b)

# The Hound of the Baskervilles — "Chapter 1.\nMr. Sherlock Holmes"
b = dedent(body('hound-baskervilles')); st = b.find('\nChapter 1.\n')
write('hound-baskervilles', split_at(b, r'^Chapter (\d+)\.\n([^\n]+)\n', lambda m: f'{m.group(1)}. {m.group(2).strip()}', st))

# A Study in Scarlet — PART I/II, "CHAPTER I.\nMR. SHERLOCK HOLMES."
b = body('study-in-scarlet'); st = b.find('PART I.')
b2 = b[st:]
part = {'n': 0}
def sis_title(m):
    return tcase(m.group(2).strip().rstrip('.'))
chs = split_at(b2, rf'^CHAPTER ({ROMAN})\.\n+\s*([^\n]+)\n', sis_title)
# PART II başlığı bir önceki bölümün sonuna yapışmasın
chs = [(t.replace('M.d', 'M.D.'), re.sub(r'\n\nPART II\..*$', '', x, flags=re.S)) for t, x in chs]
write('study-in-scarlet', chs)

# The Sign of the Four — "Chapter I\nThe Science of Deduction"
b = body('sign-of-four'); st = b.find('\nChapter I\n')
write('sign-of-four', split_at(b, rf'^Chapter ({ROMAN})\n([^\n]+)\n', lambda m: m.group(2).strip(), st))

# The Memoirs of Sherlock Holmes — "I. Silver Blaze"
b = dedent(body('memoirs-sherlock')); st = b.find('\nI. Silver Blaze\n', b.find('XII. The Final Problem') + 10)
write('memoirs-sherlock', split_at(b, rf'^({ROMAN})\. ([^\n]+)\n', lambda m: m.group(2).strip(), st))

# The Innocence of Father Brown — 12 öykü, başlıklar düz satır
FB = ['The Blue Cross', 'The Secret Garden', 'The Queer Feet', 'The Flying Stars', 'The Invisible Man', 'The Honour of Israel Gow',
      'The Wrong Shape', 'The Sins of Prince Saradine', 'The Hammer of God', 'The Eye of Apollo', 'The Sign of the Broken Sword', 'The Three Tools of Death']
b = body('father-brown'); st = b.find('\nThe Blue Cross\n', b.find('The Three Tools of Death') + 10)
write('father-brown', split_at(b, r'^(' + '|'.join(re.escape(x) for x in FB) + r')\s*$', lambda m: m.group(1), st))

# Arsène Lupin: The Hollow Needle (çeviri: Alexander Teixeira de Mattos, ö. 1921)
b = body('arsene-lupin'); st = b.find('\nCHAPTER ONE\n')
b = b[:b.rfind('THE END')]
write('arsene-lupin', split_at(b, r'^CHAPTER (ONE|TWO|THREE|FOUR|FIVE|SIX|SEVEN|EIGHT|NINE|TEN)\n+([^\n]+)\n', lambda m: tcase(m.group(2).strip()), st))

# Edgar Allan Poe: dedektif öyküleri (Rue Morgue, Marie Rogêt, Purloined Letter, Gold-Bug)
def poe_story(k, title, nxt):
    b = body(k)
    i = b.find('\n' + title, b.find('\n' + title) + 10) if b.count('\n' + title) > 1 else b.find('\n' + title)
    j = b.find('\n' + nxt, i + 10)
    x = b[i + len(title) + 1:j]
    x = re.sub(r'\(\*\d*\)', '', x)               # dipnot işaretleri
    x = re.sub(r'(?m)^ +', '', x)                 # girintili düz yazı (şiir sanılmasın)
    x = re.split(r'\n\s*(?:NOTES|Notes)\b', x)[0]
    return reflow(x)
chs = [
    ('The Murders in the Rue Morgue', poe_story('poe-1', 'THE MURDERS IN THE RUE MORGUE', 'THE MYSTERY OF MARIE ROG')),
    ('The Mystery of Marie Rogêt', poe_story('poe-1', 'THE MYSTERY OF MARIE ROG', 'THE BALLOON-HOAX')),
    ('The Purloined Letter', poe_story('poe-2', 'THE PURLOINED LETTER', 'THE THOUSAND-AND-SECOND TALE')),
    ('The Gold-Bug', poe_story('poe-1', 'THE GOLD-BUG', 'FOUR BEASTS IN ONE')),
]
write('poe-tales', chs)
