# 8 İngilizce klasik için SQL üretir → content/en1/ingilizce-klasikler-N.sql
# Çalıştır: python content/en1/build.py
import json, os
B = [
  dict(id='icimizdeki-seytan', title='İçimizdeki Şeytan', author='Sabahattin Ali', cats=['roman', 'klasik'], color='#2A2A3A', ink='#F2ECE4',
       desc={'tr': "Ömer ile Macide'nin İstanbul'da başlayan aşkı ve kendi zaaflarını hep \"içimizdeki şeytan\"a yükleyen bir kuşağın hikâyesi. Türkiye'de en çok okunan romanlardan (1940).",
             'en': "The love of Ömer and Macide in Istanbul, and a generation that blames its own weaknesses on \"the devil within\". One of the most widely read novels in Turkey (1940).",
             'uz': "Umar va Mojidaning Istanbulda boshlangan muhabbati va oʻz zaifliklarini doim «ichimizdagi shayton»ga yuklagan avlod haqida (1940)."}),
  dict(id='antigone', title='Antigone', author='Sophokles · Türkçesi: Sabahattin Ali', cats=['tiyatro', 'klasik'], color='#4A3A2A', ink='#F6EEDC',
       desc={'tr': "Kral Kreon'un yasağına rağmen kardeşini gömmeye karar veren Antigone: vicdan ile devlet arasındaki çatışmanın ölümsüz tragedyası. Sabahattin Ali çevirisi ve önsözüyle.",
             'en': "Antigone defies King Creon to bury her brother: the timeless tragedy of conscience against the state, in Sabahattin Ali's Turkish translation.",
             'uz': "Qirol Kreonning taqiqiga qaramay akasini dafn etishga qaror qilgan Antigona: vijdon va davlat oʻrtasidagi abadiy fojia. Sabahattin Ali tarjimasida."}),
  dict(id='orhan-veli', title='Şiirler', author='Orhan Veli', cats=['siir', 'klasik'], color='#2E5A6E', ink='#EAF4F8',
       desc={'tr': "İstanbul'u Dinliyorum'dan Anlatamıyorum'a, Garip akımının kurucusu Orhan Veli'nin sade, esprili ve hüzünlü 140 şiiri.",
             'en': "From \"I Am Listening to Istanbul\" onwards: 140 simple, witty and wistful poems by Orhan Veli, founder of the Garip movement.",
             'uz': "«Istanbulni tinglayapman»dan boshlab: Garip oqimining asoschisi Oʻrhon Valining sodda, hazilomuz va mungli 140 sheʼri."}),
  dict(id='nasreddin-hoca', title='Nasreddin Hoca Fıkraları', author='Halk anlatısı', cats=['oyku', 'klasik'], color='#B4622A', ink='#FFF4E6',
       desc={'tr': "Göle maya çalan, eşeğine ters binen, kazanı doğuran Nasreddin Hoca'nın güldüren ve düşündüren 150'den fazla fıkrası.",
             'en': "More than 150 tales of Nasreddin Hodja, who rides his donkey backwards and argues that a cooking pot can give birth: funny, and wise.",
             'uz': "Eshagini teskari minadigan, qozon tugʻdi deydigan Nasriddin Afandining kuldiradigan va oʻylantiradigan 150 dan ortiq latifasi."}),
  dict(id='yunus-emre', title='Şiirler', author='Yunus Emre', cats=['siir', 'klasik', 'felsefe'], color='#3E5A3A', ink='#EEF5EB',
       desc={'tr': "\"Gelin tanış olalım\" diyen Yunus Emre'nin sevgi, ölüm ve hakikat üzerine 90'dan fazla şiiri ve ilahisi (13. yüzyıl).",
             'en': "More than 90 poems and hymns on love, death and truth by Yunus Emre, the 13th-century mystic poet of Anatolia.",
             'uz': "Yunus Emroning muhabbat, oʻlim va haqiqat haqidagi 90 dan ortiq sheʼr va ilohiylari (XIII asr)."}),
  dict(id='mehmet-akif', title='Şiirler', author='Mehmet Âkif Ersoy', cats=['siir', 'klasik'], color='#6E2A2A', ink='#F6E3D3',
       desc={'tr': "İstiklal Marşı'nın şairi Mehmet Âkif'in Safahat'tan şiirleri: Köse İmam, Seyfi Baba, Çanakkale Şehitlerine ve daha fazlası.",
             'en': "Poems from the Safahat by Mehmet Âkif Ersoy, author of the Turkish national anthem, including \"To the Martyrs of Çanakkale\".",
             'uz': "Turkiya madhiyasi muallifi Mehmet Okif Ersoyning «Safahat»dan sheʼrlari."}),
  dict(id='halk-siiri', title='Karacaoğlan ve Pir Sultan Abdal', author='Karacaoğlan · Pir Sultan Abdal', cats=['siir', 'klasik'], color='#5A3A1E', ink='#FBEBD4',
       desc={'tr': "Türk halk şiirinin iki büyük ozanından aşk, doğa, gurbet ve isyan türküleri: Karacaoğlan'ın koşmaları ve Pir Sultan Abdal'ın deyişleri.",
             'en': "Folk poems of love, nature, exile and defiance by two great Turkish minstrels, Karacaoğlan and Pir Sultan Abdal.",
             'uz': "Turk xalq sheʼriyatining ikki buyuk baxshisi Qorajaoʻgʻlon va Pir Sulton Abdolning ishq, tabiat, gʻurbat haqidagi qoʻshiqlari."}),
  dict(id='ahmet-hasim', title='Şiirler', author='Ahmet Haşim', cats=['siir', 'klasik'], color='#4A2A5A', ink='#F2E8F8',
       desc={'tr': "Akşamın, havuzun ve rüyanın şairi Ahmet Haşim'in Göl Saatleri ve Piyale'den şiirleri: Merdiven, O Belde, Bir Günün Sonunda Arzu.",
             'en': "Poems of dusk, pools and dreams by Ahmet Haşim, the Turkish symbolist, including \"The Stairs\" and \"That Land\".",
             'uz': "Shom, hovuz va tush shoiri Ahmet Hoshimning sheʼrlari."}),
]
LIMIT = 900_000
here = os.path.dirname(os.path.abspath(__file__))
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
blocks = []
for b in B:
    d = os.path.join(here, b['id']); chs = []; i = 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, body = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200 and len(body) <= 200000
        chs.append((t.strip(), body.strip())); i += 1
    ID = b['id']
    rows = [f"insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('{ID}', {q(b['author'])}, array{b['cats']}::text[], '{b['color']}', '{b['ink']}', null, {q(json.dumps(b['desc'], ensure_ascii=False))}::jsonb, true, 0)"
            " on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;",
            f"insert into public.editions (book_id, lang, title) values ('{ID}', 'tr', {q(b['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{ID}' and lang = 'tr' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', 'tr', {k}, {q(t)}, {q(x)}, {max(20, round(len(x.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
    blocks.append((ID, rows, len(chs)))
# satırları dosyalara sığdır (dosyalar sırayla çalıştırılmalı; büyük kitap iki dosyaya bölünebilir)
files = [[]]; size = 0
for ID, rows, n in blocks:
    for j, r in enumerate(rows):
        s_ = len(r.encode())
        if files[-1] and size + s_ > LIMIT: files.append([]); size = 0
        if j == 0: files[-1].append(f'-- {ID} ({n} bölüm)')
        files[-1].append(r); size += s_
for i, f in enumerate(files):
    name = f'turkce-klasikler-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- 8 Türkçe kitap (kaynak: Vikikaynak ve archive.org, kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
