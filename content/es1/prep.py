# Project Gutenberg İspanyolca metinleri → <kitap>/NN.txt (ilk satır başlık)
# Çalıştır: python content/es1/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-es-1.json'), encoding='utf-8'))
ROMAN = r'(?:[IVXLC]+)'

def body(k):
    t = D[k]['text'].replace('\r', '').replace('﻿', '')
    s = t.find('*** START'); e = t.find('*** END')
    return t[t.find('\n', s) + 1:e]

def reflow(text, verse=False):
    text = re.sub(r'\[(Illustration|Ilustración)[^\]]*\]', '', text, flags=re.S)
    text = re.sub(r'(?<![\w*])_([^_\n][^_]*?)_(?![\w*])', r'\1', text)
    text = re.sub(r'#([^#\n]+)#', r'\1', text)
    text = text.replace('--', '—')
    paras = []
    for block in re.split(r'\n\s*\n', text):
        lines = [l.rstrip() for l in block.split('\n') if l.strip()]
        if not lines: continue
        poem = verse or (len(lines) > 1 and max(len(l.strip()) for l in lines) < 56) or all(l.startswith('  ') for l in lines[1:]) and len(lines) > 2
        paras.append('\n'.join(l.strip() for l in lines) if poem else re.sub(r'\s+', ' ', ' '.join(l.strip() for l in lines)))
    paras = [p for p in paras if not re.fullmatch(r'[*\s]+', p)]
    return '\n\n'.join(paras).strip()

def cut(text, starts, verse=False):
    """starts: [(pos, title)] sıralı; her başlıktan bir sonrakine kadar bölüm"""
    out = []
    for i, (pos, title, skip) in enumerate(starts):
        end = starts[i + 1][0] if i + 1 < len(starts) else len(text)
        out.append((title, reflow(text[pos + skip:end], verse)))
    return out

def split_big(chs, limit=60000):
    out = []
    for t, b in chs:
        if len(b) <= limit: out.append((t, b)); continue
        paras = b.split('\n\n'); cur = []; n = 0; part = 1
        for p in paras:
            cur.append(p); n += len(p)
            if n >= limit * 0.6:
                out.append((f'{t} ({part})', '\n\n'.join(cur))); cur = []; n = 0; part += 1
        if cur:
            if n < limit * 0.2 and part > 1: out[-1] = (out[-1][0], out[-1][1] + '\n\n' + '\n\n'.join(cur))
            else: out.append((f'{t} ({part})', '\n\n'.join(cur)))
    return out

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 150 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:16} {len(chs):3} bölüm, {sum(len(b) for _, b in chs)//1000:5}K, en kısa {min(len(b) for _, b in chs)//1000}K, en uzun {max(len(b) for _, b in chs)//1000}K')

def heads(text, pat, start=0, title=lambda m: m.group(0).strip()):
    return [(m.start(), title(m), len(m.group(0))) for m in re.finditer(pat, text, flags=re.M) if m.start() >= start]

# Don Quijote — her "Capítulo" bir bölüm; ikinci kısım "II ·" ile
b = body('don-quijote')
st = b.find('Capítulo primero. Que trata de la condición', b.find('AL DUQUE DE BÉJAR'))
p2 = b.find('Segunda parte del ingenioso caballero', st)
hs = heads(b, r'^Capítulo [^\n]+(?:\n[^\n]+)*?(?=\n\n)', st)
def qtitle(pos, t):
    t = re.sub(r'\s+', ' ', t)
    t = re.sub(r'^Capítulo ([^.]+)\.\s*', lambda m: ('II · ' if p2 > 0 and pos > p2 else 'I · ') + 'Capítulo ' + m.group(1) + '. ', t)
    return t[:150]
write('don-quijote', split_big(cut(b, [(p, qtitle(p, t), s) for p, t, s in hs])))

# Lazarillo
b = body('lazarillo')
hs = heads(b, r'^(Prólogo|Tratado \w+)\s*$', b.find('\nPrólogo'))
write('lazarillo', cut(b, hs))

# Niebla — prólogos ilk bölüm
b = body('niebla')
pro = b.find('\nPRÓLOGO'); n1 = b.find('\nNIEBLA', pro)
chs = [('Prólogo y post-prólogo', reflow(b[pro + 9:n1]))]
idx = b.rfind('ÍNDICE')
hs = heads(b[:idx], rf'^({ROMAN}|ORACIÓN FÚNEBRE)\s*$', n1, lambda m: 'Capítulo ' + m.group(1) if m.group(1) != 'ORACIÓN FÚNEBRE' else 'Oración fúnebre por modo de epílogo')
chs += cut(b[:idx], hs)
write('niebla', chs)

# Quiroga — #BAŞLIK# olan öyküler (mevsim alt başlıkları hariç)
b = body('cuentos-quiroga')
b = b[:b.rfind('\nFIN')] if '\nFIN' in b else b
hs = heads(b, r'^#([A-ZÁÉÍÓÚÑÜ ,.]{3,})#\s*$', b.find('#UNA ESTACION DE AMOR#'), lambda m: m.group(1).strip().capitalize())
hs = [h for h in hs if h[1] != 'Indice']
write('cuentos-quiroga', cut(b, hs))

# Azul — büyük harfli başlıklar, küçük parçalar birleştirilir
b = body('azul')
st = b.find('\nEL REY BURGUÉS')
hs = heads(b, r'^([A-ZÁÉÍÓÚÑÜ][A-ZÁÉÍÓÚÑÜ .,¡!]{3,})\s*$', st, lambda m: m.group(1).strip().capitalize())
pieces = cut(b, hs)
chs, cur, n = [], [], 0
for t, x in pieces:
    cur.append((t, x)); n += len(x)
    if n >= 14000:
        chs.append((cur[0][0] if len(cur) == 1 else f'{cur[0][0]} y otros', '\n\n'.join((f'{tt.upper()}\n\n{xx}' if k else xx) for k, (tt, xx) in enumerate(cur)))); cur, n = [], 0
if cur: chs.append((cur[0][0] if len(cur) == 1 else f'{cur[0][0]} y otros', '\n\n'.join((f'{tt.upper()}\n\n{xx}' if k else xx) for k, (tt, xx) in enumerate(cur))))
write('azul', chs)

# Marianela
b = body('marianela')
hs = heads(b, rf'^-({ROMAN})-\s*$', 0, lambda m: 'Capítulo ' + m.group(1))
write('marianela', cut(b, hs))

# Fuente Ovejuna — üç perde, dizeler korunur; kişiler listesi başa
b = body('fuente-ovejuna')
pers = b.find('Hablan en ella las personas siguientes:')
acts = [m.start() for m in re.finditer(r'^ACTO (PRIMERO|SEGUNDO|TERCERO)[^\n]*$', b, flags=re.M) if m.start() > pers]
names = ['Acto primero', 'Acto segundo', 'Acto tercero']
chs = cut(b, [(a, names[i], len(b[a:].split('\n', 1)[0])) for i, a in enumerate(acts[:3])], verse=True)
chs[0] = (chs[0][0], reflow(re.sub(r'(?m)^\s+ACTO[^\n]*$', '', b[pers:acts[0]]), verse=True) + '\n\n* * *\n\n' + chs[0][1])
write('fuente-ovejuna', chs)
