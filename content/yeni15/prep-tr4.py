# tr4: Sabahattin Ali'nin dört öykü kitabı (İş Bankası Kültür Yayınları baskısının OCR'ı; özgün dil, uyarlama DEĞİL)
# + Sait Faik hikâyeleri (MEB 1990 baskısının OCR'ı). Yayınevi sayfaları, editör önsözü/notları, dipnotlar
# (kelime açıklamaları), sayfa başlıkları ve sayfa numaraları çıkarılır; sadece yazarın metni kalır.
# Çalıştır: python content/tr4/prep.py
import json, os, re, unicodedata
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-tr-4.json'), encoding='utf-8'))

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 300 < len(b) < 200000 and len(ti) <= 200, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:14} {len(chs):3} bölüm, {sum(len(b) for _, b in chs)//1000:4}K, en kısa {min(len(b) for _, b in chs)/1000:.1f}K, en uzun {max(len(b) for _, b in chs)//1000}K')

def key(s):
    s = s.replace('İ', 'i').replace('I', 'ı').lower()
    s = unicodedata.normalize('NFKD', s)
    s = ''.join(c for c in s if not unicodedata.combining(c))
    s = s.replace('ı', 'i')
    return re.sub(r'[^a-z]', '', s)

LOW = 'a-zçğıöşüâîû'
def is_footnote(s):
    if re.match(r'^[0-9Il]{1,2}\s+[A-ZÇĞİÖŞÜ(“"a-zçğıöşü]', s) and len(s) < 400 and not s.startswith(('“', '—')): return True
    if len(s) < 300 and re.match(r'^[0-9Ilısoqr¹²³]{1,2}( [0-9Ilısoqr]{1,2})? [A-ZÇĞİÖŞÜ][^“”"«»—]*$', s) and re.search(r'[.)]\s*$', s): return True
    return False

def clean_book(text, titles, headers, end_marker=None, start_after=0):
    t = text.replace('\r', '').replace('\xa0', ' ')
    if end_marker and end_marker in t: t = t[:t.index(end_marker)]
    blocks = [b.strip() for b in re.split(r'\n\s*\n', t[start_after:]) if b.strip()]
    tkeys = [key(x) for x in titles]
    hkeys = set(tkeys) | {key(h) for h in headers}
    stories, cur, nxt = [], None, 0
    for s in blocks:
        k = key(s)
        if nxt < len(titles) and len(s) < 60 and k == tkeys[nxt]:
            cur = []; stories.append((titles[nxt], cur)); nxt += 1; continue
        if cur is None: continue
        if len(s) < 70 and (k in hkeys or any(k.startswith(h) and len(k) - len(h) <= 4 for h in hkeys if len(h) > 6)): continue  # sayfa başlığı
        if re.fullmatch(r'[0-9IlRivxl]{1,4}\s*\.?', s): continue          # sayfa numarası
        if re.fullmatch(r'(?:[IVX]{1,5}|[ПШУ]|Vill|УШ|ХШ|xır|vı|Vil)', s):   # bölüm içi numara
            cur.append('* * *'); continue
        if is_footnote(s): continue
        if 'ə' in s or 'Ə' in s or re.search(r'[ЀЁЂ-ӿ]', s) and len(s) < 40: 
            if len(s) < 40: cur.append('* * *')
            continue
        if len(s) < 12 and not re.search(r'[A-Za-zÇĞİÖŞÜçğıöşü]{3}', s):   # "+", "ъъ", "% * *+": süs / ayraç
            cur.append('* * *'); continue
        if len(s) < 15 and not re.search(r'[.!?…:”"\-»]$', s) and not s.startswith(('“', '—')): continue
        cur.append(s)
    assert nxt == len(titles), f'bulunamayan başlık: {titles[nxt]}'
    out = []
    for title, ps in stories:
        x = '\n\n'.join(ps)
        x = re.sub(rf'(?<=[{LOW}A-ZÇĞİÖŞÜ])-\s*\n\s*(?=[{LOW}])', '', x)            # satır sonu tirelemesi
        x = re.sub(rf'(?<=[{LOW}])[1-9¹²³](?=[\s.,;:!?)”])', '', x)                   # dipnot işareti
        x = re.sub(r'(?<=[,.;:!?…])[1-9](?=[\s”])', '', x)
        x = re.sub(rf'(?<=[{LOW}])[!?](?= (?![dn])[{LOW}])', '', x)                  # "!" / "?" olarak okunmuş dipnot işareti
        x = re.sub(rf'(?<=[{LOW}A-ZÇĞİÖŞÜ])[”"](?=[{LOW}])', "'", x)                 # "Fâzıl”a" → "Fâzıl'a" (kesme işareti)
        x = x.replace('|', '')
        paras = [re.sub(r'\s+', ' ', p).strip() for p in x.split('\n\n')]
        merged = []
        for p in paras:
            if not p: continue
            if p == '* * *':
                if merged and merged[-1] != '* * *': merged.append(p)
                continue
            if merged and merged[-1] != '* * *' and merged[-1].endswith('-') and re.match(rf'^[{LOW}]', p):
                merged[-1] = merged[-1][:-1] + p; continue
            if merged and merged[-1] != '* * *' and not re.search(r'[.!?…:»”"]$', merged[-1]) and re.match(rf'^[{LOW}]', p):
                merged[-1] += ' ' + p; continue
            # sayfa sonunda bölünmüş ayraç: "* * *" ardından küçük harfle devam eden paragraf
            if merged and merged[-1] == '* * *' and len(merged) > 1 and re.match(rf'^[{LOW}]', p) and not re.search(r'[.!?…:»”"]$', merged[-2]):
                merged.pop(); merged[-1] += ' ' + p; continue
            merged.append(p)
        while merged and merged[0] == '* * *': merged.pop(0)
        while merged and merged[-1] == '* * *': merged.pop()
        out.append((title, '\n\n'.join(merged)))
    return out

SA = ['Sabahattin Ali', 'Sababattin Ali', 'Sabahattin Al', 'Sabahattın Ali']
END = 'TÜRK EDEBİYATI KLASİKLERİ DİZİSİ'
def after_toc(t): return t.index('İçindekiler') + 200

def tidy_title(x):
    return x

# ---- Değirmen (1935) ----
T = ['Değirmen', 'Kurtarılamayan Şaheser', 'Kırlangıçlar', 'Viyolonsel', 'Birdenbire Sönen Kandilin Hikâyesi',
     'Bir Delikanlının Hikâyesi', 'Bir Gemici Hikâyesi', 'Bir Orman Hikâyesi', 'Kazlar', 'Bir Firar', 'Kanal', 'Candarma Bekir',
     'Sarhoş', 'Bir Cinayetin Sebebi', 'Bir Siyah Fanila İçin', 'Komikişehir']
t = D['degirmen']['text']
write('degirmen', clean_book(t, T, SA + ['Komikişebir', 'Birinci Kısım', 'İkinci Kısım', 'Üçüncü Kısım'], END, t.index('Birinci Kısım', after_toc(t))))

# ---- Sırça Köşk (1947) ----
T = ['Portakal', 'Beyaz Bir Gemi', 'Katil Osman', 'Böbrek', 'Cigara', 'Millet Yutmuyor', 'Bahtiyar Köpek', 'Çilli', 'Dekolman',
     'Hakkımızı Yedirmeyiz', 'Cankurtaran', 'Çirkince', 'Kurtla Kuzu', 'Bir Aşk Masalı', 'Devlerin Ölümü', 'Koyun Masalı', 'Sırça Köşk']
t = D['sirca-kosk']['text']
write('sirca-kosk', clean_book(t, T, SA + ['Bobrek', 'Öyküler', 'Masallar'], END, t.index('OYKULER', after_toc(t))))

# ---- Kağnı (1936) ----
T = ['Kağnı', 'Kamyon', 'Kafakâğıdı', 'Gramofon Avrat', 'Arap Hayri', 'Bir Şaka', 'Duvar', 'Pazarcı', 'Apartman',
     'Arabalar Beş Kuruşa', 'Fikir Arkadaşı', 'Düşman', 'Bir Skandal']
t = D['kagni']['text']
write('kagni', clean_book(t, T, SA + ['Arab Hayri', 'Pazara', 'Abartman'], END, t.index('İçindekiler')))

# ---- Yeni Dünya (1943) ----
T = ['Asfalt Yol', 'Hanende Melek', 'Çaydanlık', 'Ayran', 'Isıtmak İçin', 'Uyku', 'Selam', 'Bir Mesleğin Başlangıcı',
     'Bir Konferans', 'Yeni Dünya', 'İki Kadın', 'Sulfata', 'Hasanboğuldu']
t = D['yeni-dunya']['text']
write('yeni-dunya', clean_book(t, T, SA, END, after_toc(t) + 300))

# ---- Sait Faik: Semaver ve Diğer Hikâyeler ----
T = ['Semaver', 'Bir Kıyının Dört Hikâyesi', 'İpekli Mendil', 'Orman ve Ev', 'Şehri Unutan Adam', 'Bir Vapur', 'Sarnıç',
     'Beyaz Altın', 'Bir Karpuz Sergisi', 'Şahmerdan', 'Projektörcü', 'Paşazade', 'Çöpçü Ahmet', 'Köye Gönderilen Eşek',
     'Köy Hocası ile Sığırtmaç', 'Lüzumsuz Adam', 'Ben Ne Yapayım', 'Bizim Köy Bir Balıkçı Köyüdür', 'Kameriyeli Mezar',
     'Mahalle Kahvesi', 'Baba - Oğul', 'Süt', "İzmir'e", 'Kış Akşamı, Maşa, Sandalye', 'Havuz Başı', 'Güğüm', 'Son Kuşlar',
     'Tüneldeki Çocuk', "Alemdağ'da Var Bir Yılan", 'Hişt Hişt', 'Dülger Balığının Ölümü', 'Yılan Uykusu', 'Az Şekerli', 'Haritada Bir Nokta']
t = D['sait-faik']['text']
t = re.sub(r"\S{0,3}\s?S\S{0,2}[İI]T\s?[FP]\S{0,2}[İI]K\s?A[BD]\S{0,10}'TAN\s?SE\S{0,5}\s?\S{0,4}", ' ', t)  # sayfa başlığı
t = t[:re.search(r'Dünya Edebiyatından\s+Seçmeler\s+78', t).start()]
write('semaver', clean_book(t, T, ['Sait Faik', 'Sait Faik Abasıyanık', 'Ev'], None, re.search(r'\nSEMAVER *\n', t).start()))
