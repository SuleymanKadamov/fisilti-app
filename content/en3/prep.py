# en3: Toplu çeviri paketinin İngilizce asılları (hepsi kamu malı, tam metin)
#  - The Wonderful Wizard of Oz (L. Frank Baum, ö. 1919)          ← Standard Ebooks
#  - Through the Looking-Glass (Lewis Carroll, ö. 1898)           ← Vikikaynak (en)
#  - The Jungle Book (Rudyard Kipling, ö. 1936)                   ← Standard Ebooks (şarkılar dahil)
#  - The Adventures of Pinocchio (Collodi, ö. 1890; çev. W. S. Cramp, 1904) ← Vikikaynak (en)
#  - Grimm's Household Tales'ten 35 masal (çev. Margaret Hunt, ö. 1912)    ← Vikikaynak (en); her masal eksiksiz
# Girdi: kitaplar-en-3.json (Vikikaynak), kitaplar-en-3-se.json (Standard Ebooks) — tarayıcıda toplandı
# Çalıştır: python content/en3/prep.py → content/en3/<kitap>/en/NN.txt
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
WS = json.load(open(os.path.join(here, 'kitaplar-en-3.json'), encoding='utf-8'))
SE = json.load(open(os.path.join(here, 'kitaplar-en-3-se.json'), encoding='utf-8'))
# Aynanın İçinden: ilk indirmede paragraf kayıpları vardı; sayfa sayfa yeniden toplanan tam metin (kitaplar-en-3-lg.json) kullanılır
WS['lg'] = json.load(open(os.path.join(here, 'kitaplar-en-3-lg.json'), encoding='utf-8'))['lg']

# Vikikaynak sayfa geçişlerinde kaybolan birkaç satır (sayfanın kendisinden tamamlandı)
FIX = {
  ('pin', 1): [('scream like', ' a baby? I cannot believe it. This is an ordinary piece of wood for the fireplace, like all other pieces with which we boil a pot of beans. What next? What if there may be some one hidden inside? If there is, so much the worse for him. I will settle him.” And saying this, he seized with both hands that poor piece of wood and knocked it around without pity against the stone wall of the room.')],
  ('pin', 17): [('What do you want with', ' me?” cried Pinocchio, straightening himself up in his bed.')],
  ('pin', 18): [('the Fox and the Cat, that', ' is, the two companions with whom he supped at the inn called the Red Lobster.')],
  ('pin', 23): [('finally with the', ' cap on his head. It appeared that Geppetto, although very far away from the shore, recognized him, because he raised his cap also and made it clearly understood that he would come to shore were it not that he was prevented by the heavy seas.')],
  ('pin', 28): [('He looked him all over', ' again and then said: “I understand. He belongs to the crawfish family.”')],
  ('pin', 32): [('honor to the good Fairy; but', ' Lamp Wick said to me, ‘In the Country of Playthings no one studies, and we can play from morning till night.’”')],
  ('gr', 12): [('no longer so smooth; so he stood and said,', '\n\n"Flounder, flounder in the sea,\nCome, I pray thee, here to me;\nFor my wife, good Ilsabil,\nWills not as I\'d have her will."'),
               ('but it was still quiet. And he stood there and said—', '\n\n"Flounder, flounder in the sea,\nCome, I pray thee, here to me;\nFor my wife, good Ilsabil,\nWills not as I\'d have her will."')],
  ('gr', 16): [('kept order in the', ' little house, and put beautifully white clean coverings on the little beds, and the brothers were always contented and lived in great harmony with her.')],
}
for (b, i), subs in FIX.items():
    t = WS[b][i]['text']
    for anchor, add in subs:
        assert t.count(anchor) == 1, (b, i, anchor)
        t = t.replace(anchor, anchor + add)
    WS[b][i]['text'] = t

def tidy(t):
    t = t.replace('\xa0', ' ').replace('﻿', '')
    t = re.sub(r'(?m)^\s*Layout \d\s*$', '', t)
    t = re.sub(r'[ \t]+', ' ', t); t = re.sub(r' *\n *', '\n', t); t = re.sub(r'\n{3,}', '\n\n', t).strip()
    # sayfa sonunda bölünmüş paragrafları birleştir
    ps = t.split('\n\n'); out = []
    for p in ps:
        if out and re.search(r'[a-z,;]$', out[-1]) and re.match(r'[a-z]', p): out[-1] += ' ' + p
        else: out.append(p)
    return '\n\n'.join(out)

def write(book, chs):
    d = os.path.join(here, book, 'en'); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 150 < len(b) < 200000 and 0 < len(ti) <= 200, (book, ti, len(b))
        assert 'Wikisource' not in b and 'Standard Ebooks' not in b, (book, ti)
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:14} {len(chs):3} bölüm, {sum(len(b.split()) for _, b in chs):6} kelime')

def roman_title(t):  # "I The Cyclone" → "I. The Cyclone"
    m = re.match(r'^([IVXLC]+)\s+(.*)$', t); return f'{m.group(1)}. {m.group(2)}' if m else t

write('wizard-of-oz', [(roman_title(x['title']), tidy(x['text'])) for x in SE['oz']])
write('jungle-book', [(x['title'].replace('“', '').replace('”', ''), tidy(x['text'])) for x in SE['jb']])

# Through the Looking-Glass: "CHAPTER I.\n\nLOOKING-GLASS HOUSE." başlıkları ayıklanır; çok kısa X (Shaking) ve XI (Waking) birleşir
lg = []
for x in WS['lg']:
    t = tidy(x['text']); name = x['t'].split('/')[-1]
    if name == 'Preface': lg.append(('Child of the pure unclouded brow', t)); continue
    if name == 'Chapter XI' and 'kitten' not in t: t += '\n\n—and it really was a kitten, after all.\n\n'
    t = t.replace('gimble in the wade;', 'gimble in the wabe;').replace('——', '—')
    m = re.match(r'CHAPTER ([IVX]+)\.\s*\n\n([^\n]+?)\.?\s*\n\n', t)
    assert m, name
    title = f"{m.group(1)}. {m.group(2).title().replace('’S', '’s').replace("'S", "'s")}"
    lg.append((title, t[m.end():]))
x, xi = lg[10], lg[11]
lg[10:12] = [(f'{x[0]} · {xi[0].split(". ", 1)[1]}', x[1] + '\n\n' + xi[0].split('. ', 1)[1].upper() + '\n\n' + xi[1].strip())]
write('looking-glass', lg)

# Pinocchio (Cramp 1904): 36 bölüm; çevirmen önsözü alınmaz
pin = [(f"Chapter {x['t'].split(' ')[-1]}", tidy(x['text'])) for x in WS['pin'] if 'Preface' not in x['t']]
write('pinocchio', pin)

# Grimm: "GRIMM’S GERMAN HOUSEHOLD TALES." ve "15.—HÄNSEL AND GRETHEL." satırları ayıklanır
gr = []
for x in WS['gr']:
    t = tidy(x['text'])
    t = re.sub(r'^GRIMM’S\s*\n\nGERMAN HOUSEHOLD TALES\.\s*\n\n', '', t)
    t = re.sub(r'^\d+\.\s*—\s*[^\n]+\n\n', '', t)
    gr.append((x['t'].split('/')[-1], t))
# Tavşan ile Kirpi: Vikikaynak'ta ilk paragraf ayrı sayfada kalmış (Hunt metniyle tamamlandı)
HARE = ('This story, my dear young folks, seems to be false, but it really is true, for my grandfather, from whom I have it, '
        'used always, when relating it, to say complacently, "It must be true, my son, or else no one could tell it to you." '
        'The story is as follows. One Sunday morning about harvest time, just as the buckwheat was in bloom, the sun was shining '
        'brightly in heaven, the east wind was blowing warmly over the stubble-fields, the larks were singing in the air, the bees '
        'buzzing among the buckwheat, the people in their Sunday clothes were all going to church, and all creatures were happy, '
        'and the hedgehog was happy too.')
assert gr[32][0] == 'The Hare and the Hedgehog' and gr[32][1].startswith('The hedgehog, however')
gr[32] = (gr[32][0], HARE + '\n\n' + gr[32][1])
write('grimm-tales', gr)
