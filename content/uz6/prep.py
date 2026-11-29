# uz6: ziyouz.uz'dan Jadid yazarlarının kamu malı eserleri (Cho‘lpon, Fitrat, Qodiriy, Behbudiy, Munavvarqori, Botu; hepsi 1938'den önce öldü)
# Site metni kendi Latin yazısıyla veriyor (ö ş ç ğ); standart Özbek Latin'e çevrilir: o‘ sh ch g‘.
# Çalıştır: python content/uz6/prep.py   (kitaplar-uz-7.json bu klasörde olmalı)
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-uz-7.json'), encoding='utf-8'))
OQ = '‘'  # o‘ g‘ işareti

def latin(t):
    t = t.replace('\xad', '').replace('¬', '').replace('\xa0', ' ')
    t = re.sub(r'Ş(?=[A-ZÇŞÖĞ])', 'SH', t); t = re.sub(r'Ç(?=[A-ZÇŞÖĞ])', 'CH', t)
    for a, b in (('ş', 'sh'), ('Ş', 'Sh'), ('ç', 'ch'), ('Ç', 'Ch'), ('ö', 'o' + OQ), ('Ö', 'O' + OQ), ('ğ', 'g' + OQ), ('Ğ', 'G' + OQ)):
        t = t.replace(a, b)
    t = re.sub(r'(?<=[a-zA-Z])\'(?=[a-zA-Z])', '’', t)          # düz kesme işareti → tutuq belgisi
    t = re.sub(r'^_{3,}$', '', t, flags=re.M)
    t = re.sub(r'^.*audioversiyasini saqlab oling\.?$', '', t, flags=re.M)
    t = re.sub(r'[ \t]+', ' ', t); t = re.sub(r' *\n *', '\n', t); t = re.sub(r'\n{3,}', '\n\n', t)
    return t.strip()

def get(group, key):
    for x in D[group]:
        if key in x['slug']: return latin(x['text'])
    raise KeyError(key)

def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 300 < len(b) < 200000 and 'saqlab oling' not in b, (book, ti, len(b))
        assert not re.search(r'[şçöğŞÇÖĞЀ-ӿ]', b + ti), (book, ti)
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:22} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000:3}K')

# 1) Cho‘lpon — hikoyalar
Q = 'O' + OQ
write('cholpon-hikoyalari', [
    (f'Qor qo{OQ}ynida lola', get('cholpon', 'qor-qoynida')),
    ('Novvoy qiz', get('cholpon', 'novvoy-qiz')),
    (f'Do{OQ}xtur Muhammadiyor', get('cholpon', 'doxtur')),
    (f'Oqposhshoning in’omi', get('cholpon', 'oqposhshoning')),
    (f'Cho{OQ}pon va paranji', get('cholpon', 'chopon-va-paranji')),
    ('Kleopatra', get('cholpon', 'kileopatra')),
    ('Nonushta', get('cholpon', 'nonushta')),
    ('Oydin kechalarda', get('cholpon', 'oydin-kechalarda')),
    (f'Seni ko{OQ}p ko{OQ}rmasun', get('cholpon', 'seni-kob')),
    ('Taraqqiy', get('cholpon', 'taraqqiy')),
    ('Qurboni jaholat', get('cholpon', 'qurboni-jaholat')),
])

# 2) Fitrat'ın 'Hind sayyohining qissasi' sitede sadece bir parça olarak var (tamamı indirme dosyasında) — eklenmedi.

# 3) Qodiriy — Baxtsiz kuyov (4 pardalik fojia) + Quyosh bilan ham kurashaman
bk = get('qodiriy', 'bahtsiz-kuyov')
pr = re.split(r'\n(?=(?:BIRINCHI|IKKINCHI|UCHINCHI|UCHUNCHI|TO' + OQ + r'RTINCHI) PARDA\n)', bk)
chs = [('Baxtsiz kuyov: ' + p.split('\n', 1)[0].lower().replace('uchunchi', 'uchinchi'), (pr[0] + '\n\n' if i == 0 else '') + p.split('\n', 1)[1]) for i, p in enumerate(pr[1:])]
chs.append(('Quyosh bilan ham kurashaman', get('qodiriy', 'quyosh-bilan')))
write('baxtsiz-kuyov', chs)

# 4) Jadid hikoyalari — Behbudiy, Munavvarqori, Botu
write('jadid-hikoyalari', [
    ('Mahmudxo' + OQ + 'ja Behbudiy. Bir vafolik zaifa xususida hikoya', get('jadid', 'bir-vafolik')),
    ('Mahmudxo' + OQ + 'ja Behbudiy. Oq yelpig' + OQ + 'ichli chinli xotun', get('jadid', 'oq-yelpogichli')),
    ('Mahmudxo' + OQ + 'ja Behbudiy. Bir a’mo bolaning hasrati', get('jadid', 'bir-amo')),
    ('Munavvarqori. Bizda hamiyat', get('jadid', 'bizda-hamiyat')),
    ('Munavvarqori. Tug' + OQ + 'ishganlik sevgisi', get('jadid', 'tugishganlik')),
    ('Munavvarqori. Qanday qullik tushdi?', get('jadid', 'qanday-qullik')),
    ('Munavvarqori. Devpechak', get('jadid', 'devpechak')),
    ('Abdurauf Fitrat. Musulmon sevgisi', get('fitrat', 'musulmon-sevgisi')),
    ('Botu. Yangi qishloq', get('botu', 'yangi-qishloq')),
    ('Botu. Hoshimjon', get('botu', 'hoshimjon')),
])
