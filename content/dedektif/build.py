# Dedektif klasikleri (7 kitap, İngilizce) için SQL üretir → content/dedektif/dedektif-kitaplar-N.sql
# Metinler: content/dedektif (önce prep.py çalıştırılmış olmalı)
# Hepsi kamu malı: yazarlar (ve Lupin çevirmeni A. Teixeira de Mattos) 1955'ten önce öldü.
# Çalıştır: python content/yeni15/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(here)
B = [
  dict(dir='dedektif', id='hound-baskervilles', lang='en', title='The Hound of the Baskervilles', author='Arthur Conan Doyle', cats=['polisiye', 'roman', 'klasik'], color='#2A3328', ink='#EEF2E6',
       desc={'en': "A family curse, a lonely moor and a giant hound: Sherlock Holmes and Dr Watson's most famous case.",
             'tr': "Bir aile laneti, ıssız bir bataklık ve dev bir köpek: Sherlock Holmes ile Dr. Watson'ın en ünlü vakası.",
             'uz': "Oilaviy la’nat, kimsasiz botqoqlik va ulkan it: Sherlok Xolms va doktor Uotsonning eng mashhur ishi."}),
  dict(dir='dedektif', id='study-in-scarlet', lang='en', title='A Study in Scarlet', author='Arthur Conan Doyle', cats=['polisiye', 'roman', 'klasik'], color='#4A1E1E', ink='#F6E6E2',
       desc={'en': "The novel where it all began: Dr Watson meets Sherlock Holmes, and a murder in Lauriston Gardens leads to a story of revenge.",
             'tr': "Her şeyin başladığı roman: Dr. Watson, Sherlock Holmes ile tanışır; Lauriston Gardens'taki cinayet eski bir intikam hikâyesine uzanır.",
             'uz': "Hammasi boshlangan roman: doktor Uotson Sherlok Xolms bilan tanishadi, Loriston-Gardensdagi qotillik eski qasos hikoyasiga olib boradi."}),
  dict(dir='dedektif', id='sign-of-four', lang='en', title='The Sign of the Four', author='Arthur Conan Doyle', cats=['polisiye', 'roman', 'klasik'], color='#3A2A18', ink='#F4ECDE',
       desc={'en': "A young woman receives a pearl every year from an unknown sender. Holmes follows the trail to a stolen treasure from India.",
             'tr': "Genç bir kadına her yıl kimden geldiği bilinmeyen bir inci gelir. Holmes izi Hindistan'dan çalınmış bir hazineye kadar sürer.",
             'uz': "Yosh ayolga har yili noma’lum kishidan bitta marvarid keladi. Xolms izni Hindistondan o‘g‘irlangan xazinagacha kuzatadi."}),
  dict(dir='dedektif', id='memoirs-sherlock', lang='en', title='The Memoirs of Sherlock Holmes', author='Arthur Conan Doyle', cats=['polisiye', 'oyku', 'klasik'], color='#22303A', ink='#E8EEF2',
       desc={'en': "Twelve more cases, from the vanished racehorse Silver Blaze to \"The Final Problem\" and Holmes's duel with Moriarty.",
             'tr': "On iki vaka daha: kaybolan yarış atı Silver Blaze'den Holmes ile Moriarty'nin düellosu Son Problem'e.",
             'uz': "Yana o‘n ikki ish: yo‘qolgan poyga oti Silver Bleyzdan Xolms va Moriartining olishuvi — «So‘nggi muammo»gacha."}),
  dict(dir='dedektif', id='father-brown', lang='en', title='The Innocence of Father Brown', author='G. K. Chesterton', cats=['polisiye', 'oyku', 'klasik'], color='#2E2A3A', ink='#ECEAF4',
       desc={'en': "A small, clumsy priest with an umbrella solves crimes that baffle the police, because he understands how people think.",
             'tr': "Şemsiyeli, sakar, ufak tefek bir rahip, polisi şaşırtan suçları çözer; çünkü insanların nasıl düşündüğünü bilir.",
             'uz': "Soyabonli, qo‘pol, kichkina ruhoniy politsiyani hayron qoldirgan jinoyatlarni ochadi — chunki u odamlar qanday o‘ylashini biladi."}),
  dict(dir='dedektif', id='arsene-lupin', lang='en', title='The Hollow Needle (Arsène Lupin)', author='Maurice Leblanc', cats=['polisiye', 'roman', 'klasik'], color='#1E2A3A', ink='#E6EEF6',
       desc={'en': "A schoolboy detective takes on Arsène Lupin, the gentleman thief, in a race to uncover the secret of the Hollow Needle.",
             'tr': "Lise öğrencisi bir dedektif, centilmen hırsız Arsène Lupin'e karşı: Oyuk İğne'nin sırrını kim önce çözecek?",
             'uz': "Maktab o‘quvchisi detektiv janob o‘g‘ri Arsen Lyupenga qarshi: «Kovak igna» sirini kim birinchi ochadi?"}),
  dict(dir='dedektif', id='poe-tales', lang='en', title='Tales of Detection', author='Edgar Allan Poe', cats=['polisiye', 'oyku', 'klasik'], color='#2A1E2A', ink='#F2E6F0',
       desc={'en': "The stories that invented the detective genre: The Murders in the Rue Morgue, The Mystery of Marie Rogêt, The Purloined Letter and The Gold-Bug.",
             'tr': "Dedektif türünü icat eden öyküler: Morg Sokağı Cinayetleri, Marie Rogêt'nin Esrarı, Çalınan Mektup ve Altın Böcek.",
             'uz': "Detektiv janrini yaratgan hikoyalar: «Morg ko‘chasidagi qotillik», «Mari Roje siri», «O‘g‘irlangan xat» va «Oltin qo‘ng‘iz»."}),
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
    name = f'dedektif-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Dedektif klasikleri (7 kitap; hepsi kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    extra = ["-- mevcut Sherlock Holmes kitabı da Polisiye kategorisine girsin", "update public.books set categories = array(select distinct unnest(categories || array['polisiye'])) where id = 'sherlock-holmes';"] if i == 0 else []
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + extra + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
