# 8 İngilizce klasik için SQL üretir → content/en1/ingilizce-klasikler-N.sql
# Çalıştır: python content/en1/build.py
import json, os
B = [
  dict(id='gatsby', title='The Great Gatsby', author='F. Scott Fitzgerald', cats=['roman', 'klasik'], color='#1E3A4A', ink='#F3E6C8',
       desc={'tr': "Caz Çağı'nda Long Island: gizemli milyoner Jay Gatsby'nin, kaybettiği aşkı Daisy'ye ulaşmak için kurduğu ışıltılı dünya ve Amerikan rüyasının karanlık yüzü.",
             'en': "Long Island in the Jazz Age: the mysterious millionaire Jay Gatsby, the glittering world he builds to win back Daisy, and the dark side of the American dream.",
             'uz': "Jaz davridagi Long-Aylend: sirli millioner Jey Getsbining yo‘qotgan muhabbati Deyzini qaytarish uchun qurgan yaltiroq dunyosi va Amerika orzusining qorong‘i yuzi."}),
  dict(id='dorian-gray', title='The Picture of Dorian Gray', author='Oscar Wilde', cats=['roman', 'klasik', 'fantastik'], color='#3E2A4A', ink='#F1E4F2',
       desc={'tr': "Genç ve yakışıklı Dorian Gray'in portresi yaşlanır, kendisi hiç yaşlanmaz. Wilde'ın güzellik, ahlak ve ruhun bedeli üzerine tek romanı.",
             'en': "Young, beautiful Dorian Gray stays unchanged while his portrait ages in his place. Wilde's only novel, on beauty, morality and the price of a soul.",
             'uz': "Yosh va go‘zal Dorian Greyning o‘rniga uning portreti qariydi. Uayldning go‘zallik, axloq va ruh bahosi haqidagi yagona romani."}),
  dict(id='dracula', title='Dracula', author='Bram Stoker', cats=['fantastik', 'klasik'], color='#4A1418', ink='#F6E0DC',
       desc={'tr': "Transilvanya'daki şatosundan Londra'ya gelen Kont Drakula ve onu durdurmaya çalışanlar. Mektuplar ve günlüklerle anlatılan, korku edebiyatının en ünlü romanı.",
             'en': "Count Dracula travels from his Transylvanian castle to London, and a small band sets out to stop him. The most famous horror novel, told in letters and diaries.",
             'uz': "Transilvaniyadagi qasridan Londonga kelgan graf Drakula va uni to‘xtatishga uringanlar. Maktublar va kundaliklar orqali hikoya qilingan eng mashhur dahshat romani."}),
  dict(id='jane-eyre', title='Jane Eyre', author='Charlotte Brontë', cats=['roman', 'klasik'], color='#4A3A2A', ink='#F6EADB',
       desc={'tr': "Yetim Jane Eyre'in zor çocukluğundan Thornfield Malikânesi'ndeki mürebbiyeliğine ve gizemli Bay Rochester'a duyduğu aşka uzanan güçlü hikâyesi.",
             'en': "Orphaned Jane Eyre's journey from a harsh childhood to life as a governess at Thornfield Hall, and her love for the mysterious Mr Rochester.",
             'uz': "Yetim Jeyn Eyrning og‘ir bolaligidan Tornfild qasrida tarbiyachilikka va sirli janob Rochesterga bo‘lgan muhabbatigacha bo‘lgan kuchli hikoyasi."}),
  dict(id='treasure-island', title='Treasure Island', author='Robert Louis Stevenson', cats=['roman', 'klasik'], color='#1F4A4A', ink='#F4ECD6',
       desc={'tr': "Genç Jim Hawkins, bir korsan haritasıyla gömülü hazinenin peşine düşer; ama gemide tek bacaklı Long John Silver da vardır. Macera edebiyatının klasiği.",
             'en': "Young Jim Hawkins sets sail with a pirate's map in search of buried treasure, with one-legged Long John Silver aboard. The classic adventure story.",
             'uz': "Yosh Jim Xokins qaroqchi xaritasi bilan ko‘milgan xazina izidan suzadi, kemada esa bir oyoqli Long Jon Silver ham bor. Sarguzasht adabiyotining mumtoz asari."}),
  dict(id='christmas-carol', title='A Christmas Carol', author='Charles Dickens', cats=['oyku', 'klasik'], color='#2A4A30', ink='#F6EEDC',
       desc={'tr': "Cimri Ebenezer Scrooge'u Noel gecesi üç hayalet ziyaret eder: geçmiş, şimdi ve gelecek. Dickens'ın iyilik ve değişim üzerine kısa romanı.",
             'en': "On Christmas Eve the miser Ebenezer Scrooge is visited by three spirits: Past, Present and Yet to Come. Dickens's short novel of kindness and change.",
             'uz': "Rojdestvo kechasi xasis Ebenezer Skrujni uch ruh ziyorat qiladi: o‘tmish, hozir va kelajak. Dikkensning mehr va o‘zgarish haqidagi qissasi."}),
  dict(id='lady-with-dog', title='The Lady with the Dog and Other Stories', author='Anton Chekhov', cats=['oyku', 'klasik'], color='#2E3E52', ink='#ECF0F6',
       desc={'tr': "Çehov'un en sevilen öykülerinden dokuzu, Constance Garnett'in İngilizce çevirisiyle: Köpekli Kadın, Kara Rahip, İonıç ve daha fazlası.",
             'en': "Nine of Chekhov's best-loved stories in Constance Garnett's translation, including The Lady with the Dog, The Black Monk and Ionitch.",
             'uz': "Chexovning eng sevimli to‘qqiz hikoyasi Konstans Garnett tarjimasida: «Itli xonim», «Qora rohib», «Ionich» va boshqalar."}),
  dict(id='tolstoy-tales', title='What Men Live By and Other Tales', author='Leo Tolstoy', cats=['oyku', 'klasik', 'felsefe'], color='#5A4A2A', ink='#F8EED8',
       desc={'tr': "Tolstoy'un dört bilge öyküsü, Louise ve Aylmer Maude çevirisiyle: İnsan Ne ile Yaşar, Üç Soru, Surat Kahvehanesi ve Bir İnsana Ne Kadar Toprak Gerekir?",
             'en': "Four wise tales by Tolstoy in the Maudes' translation: What Men Live By, Three Questions, The Coffee-House of Surat and How Much Land Does a Man Need?",
             'uz': "Tolstoyning to‘rt hikmatli hikoyasi Mod tarjimasida: «Odam nima bilan tirik», «Uch savol», «Surat qahvaxonasi» va «Odamga qancha yer kerak?»."}),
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
            f"insert into public.editions (book_id, lang, title) values ('{ID}', 'en', {q(b['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{ID}' and lang = 'en' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', 'en', {k}, {q(t)}, {q(x)}, {max(20, round(len(x.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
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
    name = f'ingilizce-klasikler-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- 8 İngilizce klasik (kaynak: Project Gutenberg, kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
