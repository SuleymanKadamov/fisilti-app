# Yeni 4 klasik için SQL üretir (her kitap ayrı dosya; büyükse parçalara bölünür)
import os, json
BOOKS = [
  dict(id='kurk-mantolu-madonna', lang='tr', title='Kürk Mantolu Madonna', author='Sabahattin Ali',
       cats=['klasik','roman'], color='#3B4A5C', ink='#F1E6D8', sort=-2,
       desc={'tr':"Ankara'da sessiz bir memur olan Raif Efendi'nin defterinden, 1920'lerin Berlin'inde ressam Maria Puder'e duyduğu derin aşkın hikâyesi. Türk edebiyatının en çok okunan romanlarından.",
             'en':"From the notebook of Raif Efendi, a quiet clerk in Ankara, comes the story of his love for the painter Maria Puder in 1920s Berlin. One of the most widely read novels in Turkish literature.",
             'uz':"Anqaradagi kamtar xizmatchi Raif afandining daftaridan: 1920-yillar Berlinida rassom Mariya Puderga bo‘lgan chuqur muhabbat qissasi. Turk adabiyotining eng ko‘p o‘qiladigan romanlaridan biri."}),
  dict(id='bomba-ve-diger-hikayeler', lang='tr', title='Bomba ve Diğer Hikâyeler', author='Ömer Seyfettin',
       cats=['klasik','tarih'], color='#5C3A21', ink='#F4E4C8', sort=-1,
       desc={'tr':"Ömer Seyfettin'in elli altı hikâyesi: Balkanlar'dan İstanbul'a, mizahtan dramaya; Bomba, Bir Temiz Havlu Uğruna, Kızıl Elma Neresi?, Yüksek Ökçeler ve daha niceleri.",
             'en':"Fifty-six stories by Ömer Seyfettin, from the Balkans to Istanbul, from satire to drama: The Bomb, For a Clean Towel, Where Is the Red Apple?, High Heels and many more.",
             'uz':"Umar Sayfiddinning ellik olti hikoyasi: Bolqondan Istanbulgacha, hajvdan dramagacha — Bomba, Toza sochiq uchun, Qizil olma qayerda? va boshqalar."}),
  dict(id='otkan-kunlar', lang='uz', title='O‘tkan kunlar', author='Abdulla Qodiriy',
       cats=['klasik','roman','tarih'], color='#1F4D3A', ink='#F3E9D2', sort=-2,
       desc={'tr':"Özbek edebiyatının ilk romanı: 19. yüzyıl Taşkent ve Margilan'ında Otabek ile Kumuş'un aşkı, aile baskıları ve dönemin siyasi çalkantıları.",
             'en':"The first Uzbek novel: the love of Otabek and Kumush in 19th-century Tashkent and Margilan, torn by family pressures and the political turmoil of the age.",
             'uz':"O‘zbek adabiyotining ilk romani: XIX asr Toshkent va Marg‘ilonida Otabek bilan Kumushning muhabbati, oilaviy tazyiqlar va zamonaning siyosiy notinchliklari."}),
  dict(id='kecha-va-kunduz', lang='uz', title='Kecha va kunduz', author='Cho‘lpon',
       cats=['klasik','roman'], color='#2B2E4A', ink='#EFE3CF', sort=-1,
       desc={'tr':"Çolpan'ın ünlü romanı: Çarlık dönemi Türkistan'ında, zengin bir adamla zorla evlendirilen genç Zebi'nin trajik hikâyesi.",
             'en':"Cho‘lpon's celebrated novel: the tragic story of young Zebi, married off to a rich man in Tsarist-era Turkestan.",
             'uz':"Cho‘lponning mashhur romani: chor Turkistonida boy kishiga majburan uzatilgan yosh Zebining fojiali qissasi."}),
]
LIMIT = 900_000  # bir SQL dosyası en fazla ~900 KB (SQL Editor için)
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
here = os.path.dirname(os.path.abspath(__file__))
for B in BOOKS:
    d = os.path.join(here, B['id']); chs = []; i = 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, b = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200 and len(b) <= 200000, (B['id'], i)
        chs.append((t.strip(), b.strip())); i += 1
    ID, L = B['id'], B['lang']
    head = [f"-- {B['author']} — {B['title']}", '-- Kaynak: Vikikaynak (kamu malı metin). Tekrar çalıştırılabilir.']
    first = ['begin;',
      f"insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('{ID}', {q(B['author'])}, array{B['cats']}::text[], '{B['color']}', '{B['ink']}', null, {q(json.dumps(B['desc'], ensure_ascii=False))}::jsonb, true, {B['sort']})",
      "  on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;",
      f"insert into public.editions (book_id, lang, title) values ('{ID}', '{L}', {q(B['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
      f"delete from public.chapters where book_id = '{ID}' and lang = '{L}' and idx >= {len(chs)};"]
    rows = [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{L}', {k}, {q(t)}, {q(b)}, {max(20, round(len(b.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, b) in enumerate(chs)]
    parts = [[]]; size = 0
    for r in rows:
        n = len(r.encode())
        if parts[-1] and size + n > LIMIT: parts.append([]); size = 0
        parts[-1].append(r); size += n
    for p, pr in enumerate(parts):
        name = f'{ID}.sql' if len(parts) == 1 else f'{ID}-{p+1}.sql'
        h = head + ([f'-- Parça {p+1}/{len(parts)} — sırayla çalıştır.'] if len(parts) > 1 else [])
        body = (first if p == 0 else ['begin;']) + pr + ['commit;']
        open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(h + body) + '\n')
        print(name, len(pr), 'bölüm', os.path.getsize(os.path.join(here, name)) // 1024, 'KB')

# Ek dil sürümleri (çeviriler): klasör <id>-<dil>/
EXTRA = [('kurk-mantolu-madonna', 'uz', 'Mo‘yna paltoli Madonna')]
for ID, L, T in EXTRA:
    d = os.path.join(here, f'{ID}-{L}'); chs = []; i = 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, b = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200 and len(b) <= 200000, (ID, L, i)
        chs.append((t.strip(), b.strip())); i += 1
    out = [f'-- {ID}: {L} çevirisi. Önce {ID}.sql çalıştırılmış olmalı. Tekrar çalıştırılabilir.', 'begin;',
      f"insert into public.editions (book_id, lang, title) values ('{ID}', '{L}', {q(T)}) on conflict (book_id, lang) do update set title = excluded.title;",
      f"delete from public.chapters where book_id = '{ID}' and lang = '{L}' and idx >= {len(chs)};"]
    out += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{L}', {k}, {q(t)}, {q(b)}, {max(20, round(len(b.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, b) in enumerate(chs)]
    out.append('commit;')
    name = f'{ID}-{L}.sql'
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print(name, len(chs), 'bölüm', os.path.getsize(os.path.join(here, name)) // 1024, 'KB')
