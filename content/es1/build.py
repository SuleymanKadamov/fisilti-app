# 7 İspanyolca klasik (kaynak: Project Gutenberg, kamu malı). Tekrar çalıştırılabilir.
# Çalıştır: python content/es1/build.py
import json, os
B = [
  dict(id='don-quijote', title='Don Quijote de la Mancha', author='Miguel de Cervantes', cats=['roman', 'klasik'], color='#8A6A2A', ink='#FBF2DE',
       desc={'tr': "Şövalye romanlarını okuya okuya aklını yitiren Don Kişot ile sadık silahtarı Sancho Panza'nın yel değirmenlerine savaş açtığı maceralar. İspanyolca aslıyla, iki cilt tam metin.",
             'en': "Don Quixote, who loses his wits reading tales of chivalry, sets out with his faithful squire Sancho Panza to tilt at windmills. The complete Spanish original, both parts.",
             'uz': "Ritsarlik romanlarini o‘qib aqldan ozgan Don Kixot va uning sodiq qurolbardori Sancho Pansaning shamol tegirmonlariga qarshi sarguzashtlari. Ispancha asl matn, ikki qism."}),
  dict(id='lazarillo', title='Lazarillo de Tormes', author='Anónimo', cats=['roman', 'klasik'], color='#7A4A2A', ink='#FBEBD8',
       desc={'tr': "Yoksul Lázaro'nun kör bir dilenciden cimri bir papaza kadar birbirinden tuhaf efendilere hizmet ederken hayatta kalma mücadelesi. Pikaresk romanın ilk örneği (1554).",
             'en': "Poor Lázaro survives by serving a string of masters, from a blind beggar to a miserly priest. The first picaresque novel (1554).",
             'uz': "Kambag‘al Lasaroning ko‘r tilanchidan xasis ruhoniygacha turli xo‘jayinlarga xizmat qilib omon qolish kurashi. Pikaresk romanning ilk namunasi (1554)."}),
  dict(id='niebla', title='Niebla', author='Miguel de Unamuno', cats=['roman', 'klasik', 'felsefe'], color='#4A5560', ink='#EEF2F4',
       desc={'tr': "Aşka düşen Augusto Pérez, sonunda kendi yazarı Unamuno'nun karşısına çıkıp hayatının hesabını sorar. Gerçek ile kurgu arasındaki sisli sınır üzerine bir «nivola» (1914).",
             'en': "Lovesick Augusto Pérez ends up confronting his own author, Unamuno, about his fate. A «nivola» on the foggy border between fiction and reality (1914).",
             'uz': "Sevib qolgan Augusto Peres oxir-oqibat o‘z muallifi Unamuno bilan yuzma-yuz kelib, taqdirini so‘raydi. Haqiqat va to‘qima orasidagi tumanli chegara haqida (1914)."}),
  dict(id='cuentos-quiroga', title='Cuentos de amor, de locura y de muerte', author='Horacio Quiroga', cats=['oyku', 'klasik'], color='#2E4A2E', ink='#EEF6EA',
       desc={'tr': "Latin Amerika öykücülüğünün ustası Quiroga'nın orman, aşk ve ölüm üzerine on sekiz öyküsü; Tüy Yastık, Kesik Boğazlı Tavuk ve Akıntıda bunlardan bazıları (1917).",
             'en': "Eighteen stories of jungle, love and death by Latin America's master of the short story, including The Feather Pillow, The Decapitated Chicken and Drifting (1917).",
             'uz': "Lotin Amerikasi hikoyachiligining ustasi Kirogadan o‘rmon, muhabbat va o‘lim haqida o‘n sakkiz hikoya (1917)."}),
  dict(id='azul', title='Azul...', author='Rubén Darío', cats=['siir', 'oyku', 'klasik'], color='#1E4A7A', ink='#EAF2FB',
       desc={'tr': "Modernizm akımını başlatan kitap: Rubén Darío'nun düzyazı öyküleri ve şiirleri (1888). Burjuva Kral, Kraliçe Mab'ın Peçesi ve Lirik Yıl.",
             'en': "The book that launched Modernismo: Rubén Darío's prose tales and poems (1888), including The Bourgeois King, Queen Mab's Veil and The Lyric Year.",
             'uz': "Modernizm oqimini boshlab bergan kitob: Ruben Darioning nasriy hikoyalari va she’rlari (1888)."}),
  dict(id='marianela', title='Marianela', author='Benito Pérez Galdós', cats=['roman', 'klasik'], color='#5A3A4A', ink='#F6E8EE',
       desc={'tr': "Kör Pablo'ya rehberlik eden çirkin ama iyi kalpli Nela'nın, Pablo'nun gözleri açılınca yaşadığı dram. Galdós'un en dokunaklı romanı (1878).",
             'en': "Nela, plain but kind-hearted, guides the blind Pablo, until an operation restores his sight. Galdós's most moving novel (1878).",
             'uz': "Ko‘r Pabloga yo‘l ko‘rsatgan xunuk, ammo mehribon Nelaning Pablo ko‘zi ochilgach boshidan kechirgan fojiasi (1878)."}),
  dict(id='fuente-ovejuna', title='Fuente Ovejuna', author='Lope de Vega', cats=['tiyatro', 'klasik'], color='#6A2A20', ink='#FBE6DC',
       desc={'tr': "Zalim Komutan'a karşı ayaklanan bir köy halkı ve yargıç «Kim öldürdü?» diye sorduğunda tek bir cevap: «Fuente Ovejuna!» İspanyol tiyatrosunun başyapıtı.",
             'en': "A village rises against its tyrannical Commander, and when the judge asks who killed him, all answer as one: «Fuente Ovejuna!» A masterpiece of Spanish theatre.",
             'uz': "Zolim komandorga qarshi qo‘zg‘algan qishloq aholisi: sudya «Kim o‘ldirdi?» deb so‘raganda hammaning javobi bitta — «Fuente Ovekhuna!»"}),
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
            f"insert into public.editions (book_id, lang, title) values ('{ID}', 'es', {q(b['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{ID}' and lang = 'es' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', 'es', {k}, {q(t)}, {q(x)}, {max(20, round(len(x.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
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
    name = f'ispanyolca-klasikler-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- 7 İspanyolca klasik (kaynak: Project Gutenberg, kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
