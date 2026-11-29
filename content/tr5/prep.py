# tr5: Vikikaynak'tan kamu malı Türkçe eserler
#  - Dede Korkut Kitabı (Dresden nüshası, özgün dil; Vikikaynak sayfası eserin kamu malı olduğunu belirtir)
#  - Türk Sazı, Mehmet Emin Yurdakul (1914; şair 1944'te öldü)
#  - Tanzimat'tan Meşrutiyet'e şiirler: Namık Kemal, Abdülhak Hâmit, Ziya Gökalp, Rıza Tevfik, Mehmet Emin (hepsi 1955'ten önce öldü)
# Çalıştır: python content/tr5/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-tr-5.json'), encoding='utf-8'))

def tidy(t):
    t = t.replace('\xa0', ' ')
    t = re.sub(r'Sayfa:[^\n]*\.pdf/\d+', '', t)
    t = re.sub(r'\n\s*Dipnotlar\s*\n[\s\S]*$', '', t)          # dipnotlar
    t = re.sub(r'[ \t]+', ' ', t); t = re.sub(r' *\n *', '\n', t); t = re.sub(r'\n{3,}', '\n\n', t)
    return t.strip()

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 150 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        assert 'Vikikaynak' not in b and 'Wikisource' not in b, (book, ti)
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:20} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000:3}K, en kısa {min(len(b) for _, b in chs)}')

# ---- Dede Korkut: giriş + 12 boy. Her sayfanın sonuna bir sonraki boyun başlığı taşmış, o satır silinir.
TITLES = [('Giriş', 'Giriş'),
          ('Dirse hân oglı bogac hân boyını beyân ider', 'Dirse Han Oğlu Boğaç Han'),
          ('Salur Kazanuñ evi yagmalandugı boyı beyan eder', 'Salur Kazan’ın Evinin Yağmalanması'),
          ('Bay bora beg oglı bamsı beyrek boyını beyân eder', 'Bay Büre Bey Oğlu Bamsı Beyrek'),
          ('Kazan Beg oğlı Uruz Begüñ tutsak oldugı beyân eder', 'Kazan Bey Oğlu Uruz Bey’in Tutsak Olması'),
          ('Duha Koca oglı deli domrdul boyını beyân eder', 'Duha Koca Oğlu Deli Dumrul'),
          ('Kañlı oglı kanturalı boyını beyân eder', 'Kanglı Koca Oğlu Kan Turalı'),
          ('Kadılık koca oglı yegenek boyını beyân eder', 'Kazılık Koca Oğlu Yegenek'),
          ('Basat depe gözi öldürdiği toyı beyân eder', 'Basat’ın Tepegöz’ü Öldürmesi'),
          ('Begik oglı emrenüñ boyını beyân eder', 'Begil Oğlu Emren'),
          ('Öşün koca oglı şegrek boyını beyân eder', 'Uşun Koca Oğlu Segrek'),
          ('Salur kazan tutsak olup oglı uruz çıkardugı boyı beyân eder', 'Salur Kazan’ın Tutsak Olup Oğlu Uruz’un Çıkarması'),
          ('İç oguza taş oguz asî olup beyrek öldügi boyını beyân eder', 'İç Oğuz’a Dış Oğuz’un Asi Olup Beyrek’in Ölmesi')]
def norm(x): return x.lower().replace('â', 'a').replace('î', 'i').replace('û', 'u').replace('ı', 'i').replace('i̇', 'i')
chs = []
for n, (key, title) in enumerate(TITLES):
    t = tidy(D['DK'][key])
    first, _, rest = t.partition('\n')
    if 'beyan' in norm(first) and len(first) < 120: t = rest.strip()           # sayfanın kendi başlık satırı
    if n + 1 < len(TITLES):                                                      # sona taşmış bir sonraki boy
        nxt = norm(TITLES[n + 1][0])[:22]
        i = norm(t).rfind(nxt)
        if i > len(t) * 0.5: t = t[:i].rstrip()
    t = re.sub(r'\s*temmet\s*$', '', t)
    chs.append((title, t))
chs[0] = ('Giriş', chs[0][1])
write('dede-korkut', chs)

# ---- Türk Sazı: büyük harfli şiir başlıklarına göre bölünür (bölüm başlığı + şiir başlığı tekrarları birleşir)
t = D['PO']['Türk Sazı']
t = t[t.find('BENİM ŞİİRLERİM'):]
t = tidy(t)
ms = list(re.finditer(r'^([A-ZÇĞİÖŞÜÂÎÛ][A-ZÇĞİÖŞÜÂÎÛ\'’ ,.!?—-]{2,})$', t, flags=re.M))
poems = []
for i, m in enumerate(ms):
    body = t[m.end():(ms[i + 1].start() if i + 1 < len(ms) else len(t))].strip()
    name = m.group(1).strip()
    if poems and poems[-1][0] == name and not poems[-1][1]: poems[-1] = (name, body); continue
    if not body: poems.append((name, '')); continue
    poems.append((name, body))
poems = [(n, b) for n, b in poems if b]
def tup(c): return {'i': 'İ', 'ı': 'I'}.get(c, c.upper())
def tcase(s):
    s = s.lower().replace('i̇', 'i')
    return ' '.join(tup(w[:1]) + w[1:] if w not in ('ve', 'ile', 'ki', 'mi', 'ya') or j == 0 else w for j, w in enumerate(s.split(' ')))
TR_UP = str.maketrans({'I': 'ı', 'İ': 'i'})
poems = [(tcase(n.translate(TR_UP)), b) for n, b in poems]
# kısa şiirleri bir önceki/sonraki ile birleştirmeden, her şiir ayrı bölüm
write('turk-sazi', poems)

# ---- Şiir seçkisi
SEL = [('Namık Kemal', ['Hürriyet Kasidesi', 'Vatan Şarkısı', 'Vaveyla', "Kıt'alar", 'Murabba (Namık Kemal)', 'Beyitler', 'Yoktur']),
       ('Abdülhak Hâmit', ['Makber', 'Sinema Şairi', 'Belde', 'Bir Sefilenin Hasbihalinden', 'Sahra']),
       ('Ziya Gökalp', ['Vatan', 'Turan', 'Asker Duası', 'Medeniyyet']),
       ('Rıza Tevfik', ['Şu Yüce Dağları Duman Kaplamış', 'Uçun Kuşlar Uçun']),
       ('Mehmet Emin Yurdakul', ['10 Temmuz'])]
chs = []
for author, items in SEL:
    for it in items:
        b = tidy(D['PO'][it])
        if len(b) < 150: continue
        name = it.replace(' (Namık Kemal)', '').replace("Kıt'alar", 'Kıt’alar')
        chs.append((f'{author}: {name}', b))
write('tanzimat-siirleri', chs)
