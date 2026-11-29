# Project Gutenberg metinlerini temizler ve bölümlere ayırır -> <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/en1/prep.py   (kitaplar-en-1.json bu klasörde olmalı)
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-en-1.json'), encoding='utf-8'))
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

# The Great Gatsby — ortalanmış I..IX
b = body('gatsby')
write('gatsby', split_at(b, rf'^\s{{10,}}({ROMAN})\s*$', roman_title('Chapter'), b.find('Thomas Parke')))

# Dorian Gray — önsöz 1. bölümün başına
b = body('dorian-gray')
occ = [m.start() for m in re.finditer(r'^THE PREFACE\s*$', b, flags=re.M)]
ps = occ[-1]
c1 = [m.start() for m in re.finditer(r'^CHAPTER I\.\s*$', b, flags=re.M) if m.start() > ps][0]
pre = reflow(b[ps + len('THE PREFACE'):c1])
chs = split_at(b, rf'^CHAPTER ({ROMAN})\.\s*$', roman_title('Chapter'), c1)
chs[0] = (chs[0][0], 'THE PREFACE\n\n' + pre + '\n\n* * *\n\n' + chs[0][1])
write('dorian-gray', chs)

# Dracula
b = body('dracula'); st = b.find('\nCHAPTER I\n')
write('dracula', split_at(b, rf'^CHAPTER ({ROMAN})\s*$', roman_title('Chapter'), st))

# Jane Eyre
b = body('jane-eyre'); st = b.find('\nCHAPTER I\n')
write('jane-eyre', split_at(b, rf'^CHAPTER ({ROMAN})(?:—CONCLUSION)?\s*$', roman_title('Chapter'), st))

# Treasure Island — "I\nThe Old Sea-dog at the Admiral Benbow"
b = body('treasure-island'); st = b.find('PART ONE--The Old Buccaneer')
b2 = re.sub(r'^PART [A-Z]+—?-?-?[^\n]*$', '', b[st:], flags=re.M)
write('treasure-island', split_at(b2, rf'^({ROMAN})\n([^\n]+)\n', lambda m: f'{m.group(1)}. {m.group(2).strip()}'))

# A Christmas Carol — 5 Stave
b = body('christmas-carol'); st = b.find("STAVE I:", b.find('CONTENTS'))
st = b.find("STAVE I:", st + 10)
write('christmas-carol', split_at(b, r"^(STAVE [IV]+):\s+([^\n]+)$", lambda m: f'Stave {m.group(1).split()[1]}: {tcase(m.group(2))}', st))

# Çehov — her öykü bir bölüm (büyük harfli başlıklar; I, II gibi alt numaralar metinde kalır)
b = body('lady-with-dog'); st = b.find('THE LADY WITH THE DOG', b.find('CONTENTS') + 20)
titles = ['THE LADY WITH THE DOG', "A DOCTOR'S VISIT", 'AN UPHEAVAL', 'IONITCH', 'THE HEAD OF THE FAMILY', 'THE BLACK MONK', 'VOLODYA', 'AN ANONYMOUS STORY', 'THE HUSBAND']
pat = r'^(' + '|'.join(re.escape(x) for x in titles) + r')\s*$'
write('lady-with-dog', split_at(b, pat, lambda m: tcase(m.group(1)), st))

# Tolstoy — dört öykü, sondaki notlar hariç
b = body('tolstoy-tales'); st = b.find('WHAT MEN LIVE BY', b.find('WHAT MEN LIVE BY AND OTHER TALES') + 40)
b = b[:b.rfind('Notes:')] if 'Notes:' in b else b
titles = ['WHAT MEN LIVE BY', 'THREE QUESTIONS', 'THE COFFEE-HOUSE OF SURAT', 'HOW MUCH LAND DOES A MAN NEED?']
pat = r'^(' + '|'.join(re.escape(x) for x in titles) + r')\s*$'
write('tolstoy-tales', split_at(b, pat, lambda m: tcase(m.group(1)), st))
