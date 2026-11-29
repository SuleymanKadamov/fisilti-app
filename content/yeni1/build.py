# yeni1 kitapları için SQL üretir → content/yeni1/yeni1-kitaplar-N.sql
# Metinler: content/tr4, content/uz4, content/en2 (önce oradaki prep.py'ler çalıştırılmış olmalı)
# Hepsi kamu malı: yazarlar 1955'ten önce öldü (Türkiye'de ölümden 70 yıl sonra serbest).
# Çalıştır: python content/yeni15/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(here)
B = [
  dict(dir='yeni1', id='wuthering-heights', lang='en', title='Wuthering Heights', author='Emily Brontë', cats=['roman', 'klasik'], color='#2E3440', ink='#ECEFF4',
       desc={'en': "On the wild Yorkshire moors, the foundling Heathcliff and Catherine Earnshaw share a love that turns to revenge across two generations. Emily Brontë's only novel.",
             'tr': "Yorkshire'ın ıssız bozkırlarında, kimsesiz Heathcliff ile Catherine Earnshaw'ın aşkı iki kuşak boyunca intikama dönüşür. Emily Brontë'nin tek romanı: Uğultulu Tepeler.",
             'uz': "Yorkshirning yovvoyi dashtlarida yetim Xitklif va Ketrin Ernshoning muhabbati ikki avlod davomida qasosga aylanadi. Emili Brontening yagona romani."}),
  dict(dir='yeni1', id='time-machine', lang='en', title='The Time Machine', author='H. G. Wells', cats=['roman', 'klasik', 'fantastik'], color='#1E2A3A', ink='#E6EEF8',
       desc={'en': "A Victorian inventor travels to the year 802,701 and finds humanity split into the gentle Eloi and the dark Morlocks. H. G. Wells's founding work of science fiction.",
             'tr': "Viktorya dönemi bir mucit 802.701 yılına yolculuk eder ve insanlığı uysal Eloiler ile karanlık Morloklar olarak ikiye bölünmüş bulur. Bilimkurgunun kurucu eseri: Zaman Makinesi.",
             'uz': "Viktoriya davri ixtirochisi 802 701-yilga sayohat qiladi va insoniyatni yuvosh Eloylar va qorong‘u Morloklarga bo‘lingan holda topadi. Ilmiy fantastikaning asos asari: «Vaqt mashinasi»."}),
  dict(dir='yeni1', id='dona-perfecta', lang='es', title='Doña Perfecta', author='Benito Pérez Galdós', cats=['roman', 'klasik'], color='#4A2A2A', ink='#F6E8E4',
       desc={'es': "El joven ingeniero Pepe Rey llega a Orbajosa para casarse con su prima Rosario, pero choca con la intolerancia de su tía, doña Perfecta. La gran novela de Galdós (1876).",
             'tr': "Genç mühendis Pepe Rey, kuzeni Rosario ile evlenmek için Orbajosa kasabasına gelir ama teyzesi Doña Perfecta'nın bağnazlığıyla çarpışır. Galdós'un büyük romanı (1876).",
             'en': "Young engineer Pepe Rey arrives in Orbajosa to marry his cousin Rosario, but clashes with the bigotry of his aunt, Doña Perfecta. Galdós's great novel of 1876.",
             'uz': "Yosh muhandis Pepe Rey amakivachchasi Rosarioga uylanish uchun Orbaxosaga keladi, ammo xolasi Donya Perfektaning mutaassibligiga duch keladi. Galdosning mashhur romani (1876)."}),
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
    name = f'yeni1-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Yeni kitaplar: Wuthering Heights, The Time Machine, Doña Perfecta (hepsi kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
