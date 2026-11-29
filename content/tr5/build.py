# tr5 + uz6 kitapları için SQL üretir → content/tr5/tr-uz-kitaplar-N.sql
# Metinler: content/tr4, content/uz4, content/en2 (önce oradaki prep.py'ler çalıştırılmış olmalı)
# Hepsi kamu malı: yazarlar 1955'ten önce öldü (Türkiye'de ölümden 70 yıl sonra serbest).
# Çalıştır: python content/yeni15/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(here)
B = [
  dict(dir='tr5', id='dede-korkut', lang='tr', title='Dede Korkut Kitabı', author='Anonim (Dede Korkut)', cats=['klasik', 'tarih'], color='#4A3A1E', ink='#F6EEDC',
       desc={'tr': "Oğuzların destansı hikâyeleri: Dirse Han Oğlu Boğaç Han, Bamsı Beyrek, Deli Dumrul, Tepegöz ve diğerleri. Giriş ve on iki boy, Dresden nüshasının özgün dilinden; 'Hanım hey' diye başlayan ozan anlatısıyla.", 'en': 'The epic tales of the Oghuz Turks: Bamsı Beyrek, Deli Dumrul, Basat and the Cyclops Tepegöz and more. The prologue and twelve tales in the original language of the Dresden manuscript.', 'uz': 'O‘g‘uzlarning dostonlari: Bamsi Bayrak, Deli Do‘mrul, Tepako‘z va boshqalar. Kirish va o‘n ikki hikoya, Drezden qo‘lyozmasining asl tilida.'}),
  dict(dir='tr5', id='turk-sazi', lang='tr', title='Türk Sazı', author='Mehmet Emin Yurdakul', cats=['siir', 'klasik'], color='#3A2E4A', ink='#EEEAF6',
       desc={'tr': "'Milli şair' Mehmet Emin Yurdakul'un 1914'te yayımlanan Türk Sazı'ndan 70'i aşkın şiir: Anadolu'nun yoksul insanlarına, vatana, çalışmaya ve bilgiye adanmış sade Türkçe dizeler.", 'en': "Over seventy poems from Türk Sazı (1914) by Mehmet Emin Yurdakul, the 'national poet': plain Turkish verses on Anatolia's poor, the homeland, labour and knowledge.", 'uz': '«Milliy shoir» Mehmet Emin Yurdakulning 1914-yilda chop etilgan «Turk sozi» kitobidan yetmishdan ortiq she’r: Anado‘lining kambag‘al odamlari, vatan, mehnat va ilm haqida sodda turkcha misralar.'}),
  dict(dir='tr5', id='tanzimat-siirleri', lang='tr', title='Hürriyet ve Vatan Şiirleri', author='Namık Kemal, Abdülhak Hâmit, Ziya Gökalp ve diğerleri', cats=['siir', 'klasik'], color='#4A2424', ink='#F6E6E6',
       desc={'tr': "Tanzimat'tan Meşrutiyet'e Türk şiirinden bir seçki: Namık Kemal'in Hürriyet Kasidesi ve Vatan Şarkısı, Abdülhak Hâmit'in Makber'i, Ziya Gökalp'in Vatan'ı, Rıza Tevfik'in Uçun Kuşlar'ı.", 'en': "A selection of Turkish poetry from the Tanzimat to the Constitutional era: Namık Kemal's Ode to Freedom, Abdülhak Hâmit's Makber, Ziya Gökalp's Homeland and more.", 'uz': 'Tanzimotdan Mashrutiyatgacha turk she’riyatidan saralanganlar: Namiq Kamolning «Hurriyat qasidasi», Abdulhaq Homidning «Maqbar»i, Ziyo Ko‘kalpning «Vatan»i va boshqalar.'}),
  dict(dir='uz6', id='cholpon-hikoyalari', lang='uz', title='Qor qo‘ynida lola va boshqa hikoyalar', author='Abdulhamid Cho‘lpon', cats=['oyku', 'klasik'], color='#2A3A4A', ink='#E8EEF6',
       desc={'uz': 'Cho‘lponning hikoyalari: «Qor qo‘ynida lola», «Novvoy qiz», «Do‘xtur Muhammadiyor», «Oqposhshoning in’omi», «Kleopatra», «Oydin kechalarda» va boshqalar — o‘n bir hikoya.', 'tr': "Çolpan'ın öyküleri: Kar Koynunda Lale, Ekmekçi Kız, Doktor Muhammediyar, Kleopatra, Mehtaplı Gecelerde ve diğerleri — on bir öykü.", 'en': 'Eleven stories by Abdulhamid Cho‘lpon, including "A Tulip in the Snow", "The Baker Girl", "Doctor Muhammadiyor" and "Cleopatra".'}),
  dict(dir='uz6', id='baxtsiz-kuyov', lang='uz', title='Baxtsiz kuyov', author='Abdulla Qodiriy', cats=['tiyatro', 'klasik'], color='#3A2A22', ink='#F4EAE2',
       desc={'uz': 'Abdulla Qodiriyning to‘rt pardalik fojiasi (1915): qarzga botib to‘y qilgan yigit Solihning ayanchli taqdiri. Qo‘shimcha: «Quyosh bilan ham kurashaman» hikoyasi.', 'tr': "Abdullah Kadiri'nin dört perdelik trajedisi (1915): düğün için borca giren genç Salih'in acı sonu. Ek olarak 'Güneşle Bile Savaşırım' öyküsü. Bahtsız Damat.", 'en': 'Abdulla Qodiriy\'s four-act tragedy (1915): young Solih drowns in debt to pay for his wedding. Also includes the story "I Will Fight Even the Sun".'}),
  dict(dir='uz6', id='jadid-hikoyalari', lang='uz', title='Jadid hikoyalari', author='Behbudiy, Munavvarqori, Fitrat, Botu', cats=['oyku', 'klasik'], color='#2A4A3A', ink='#E6F4EE',
       desc={'uz': 'Jadid ma’rifatparvarlarining hikoyalari: Mahmudxo‘ja Behbudiy, Munavvarqori Abdurashidxonov, Abdurauf Fitrat va Botu qalamiga mansub o‘nta hikoya.', 'tr': "Ceditçi aydınların öyküleri: Mahmudhoca Behbudi, Münevver Kari, Abdurrauf Fıtrat ve Botu'nun kaleminden on öykü.", 'en': 'Ten stories by the Jadid reformers Mahmudxo‘ja Behbudiy, Munavvarqori Abdurashidxonov, Abdurauf Fitrat and Botu.'}),
]
LIMIT = 900_000
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
blocks = []
for b in B:
    d = os.path.join(root, b['dir'], b['id']); chs = []; i = 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, body = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200 and len(body) <= 200000
        chs.append((t.strip(), body.strip())); i += 1
    assert chs, b['id']
    ID, L = b['id'], b['lang']
    rows = [f"insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('{ID}', {q(b['author'])}, array{b['cats']}::text[], '{b['color']}', '{b['ink']}', null, {q(json.dumps(b['desc'], ensure_ascii=False))}::jsonb, true, 0)"
            " on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;",
            f"insert into public.editions (book_id, lang, title) values ('{ID}', '{L}', {q(b['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{ID}' and lang = '{L}' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{L}', {k}, {q(t)}, {q(x)}, {max(20, round(len(x) / 11.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
    blocks.append((ID, rows, len(chs)))
files = [[]]; size = 0
for ID, rows, n in blocks:
    for j, r in enumerate(rows):
        s_ = len(r.encode())
        if files[-1] and size + s_ > LIMIT: files.append([]); size = 0
        if j == 0: files[-1].append(f'-- {ID} ({n} bölüm)')
        files[-1].append(r); size += s_
for f in os.listdir(here):
    if f.endswith('.sql'): os.remove(os.path.join(here, f))
for i, f in enumerate(files):
    name = f'tr-uz-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Yeni kitaplar: 3 Türkçe + 3 Özbekçe kitap (hepsi kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
