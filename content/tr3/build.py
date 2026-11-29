# tr3: 2 Türkçe kitap için SQL üretir → content/tr3/turkce-klasikler-3-N.sql
# Çalıştır: python content/tr3/build.py
import json, os
B = [
  dict(id='kuyucakli-yusuf', title='Kuyucaklı Yusuf', author='Sabahattin Ali', cats=['roman', 'klasik'], color='#5A3A22', ink='#F6EAD8',
       desc={'tr': "Anne babası eşkıyalarca öldürülen Yusuf'un Edremit'te büyüyüşü, Muazzez'e olan aşkı ve kasabanın çürümüşlüğüne tek başına başkaldırışı. Sabahattin Ali'nin ilk ve en güçlü romanlarından (1937).",
             'en': "Orphaned when bandits kill his parents, Yusuf grows up in the small town of Edremit, falls in love with Muazzez and stands alone against the town's corruption. Sabahattin Ali's first novel (1937).",
             'uz': "Ota-onasini qaroqchilar oʻldirgan Yusufning Edremitda ulgʻayishi, Muazzezga muhabbati va kasabadagi chirkinlikka yolgʻiz qarshi chiqishi. Sabahattin Alining birinchi romani (1937)."}),
  dict(id='tevfik-fikret', title='Şiirler', author='Tevfik Fikret', cats=['siir', 'klasik'], color='#2E3A4E', ink='#EEF0F6',
       desc={'tr': "Servet-i Fünun'un büyük şairi Tevfik Fikret'ten Sis, Balıkçılar, Han-ı Yağma, Doksan Beşe Doğru, Tarih-i Kadim ve Rübab-ı Şikeste'den seçme şiirler.",
             'en': "Poems by Tevfik Fikret, the great poet of the Servet-i Fünun movement: \"Fog\", \"The Fishermen\", \"The Feast of Plunder\" and more.",
             'uz': "Servet-i Fünun oqimining buyuk shoiri Tavfiq Fikratning «Tuman», «Baliqchilar» va boshqa sheʼrlari."}),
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
    name = f'turkce-klasikler-3-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- 2 Türkçe kitap: Kuyucaklı Yusuf (archive.org taraması), Tevfik Fikret şiirleri (Vikikaynak). Kamu malı. Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
