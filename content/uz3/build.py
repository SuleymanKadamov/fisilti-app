# tr3: 2 Türkçe kitap için SQL üretir → content/tr3/ozbek-klasikler-3-N.sql
# Çalıştır: python content/tr3/build.py
import json, os
B = [
  dict(id='mehrobdan-chayon', title='Mehrobdan chayon', author='Abdulla Qodiriy', cats=['roman', 'klasik', 'tarih'], color='#4A2A3A', ink='#F6E8E0',
       desc={'tr': "Hokand Hanlığı'nın son günlerinde, zalim Hudayar Han'ın sarayında kâtip olan dürüst Anvar ile Ra'no'nun aşkı ve ikiyüzlü din adamlarına karşı mücadelesi. Abdulla Kadiri'nin ikinci büyük romanı (1929).",
             'en': "In the last days of the Kokand Khanate, honest scribe Anvar at the court of the cruel Khudoyar Khan, his love for Ra'no and his struggle against hypocritical clerics. Abdulla Qodiriy's second great novel (1929).",
             'uz': "Qo‘qon xonligining so‘nggi kunlarida zolim Xudoyorxon saroyidagi halol munshiy Anvar va Ra’noning muhabbati, ikkiyuzlamachi ulamolarga qarshi kurashi. Abdulla Qodiriyning ikkinchi buyuk romani (1929)."}),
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
            f"insert into public.editions (book_id, lang, title) values ('{ID}', 'uz', {q(b['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{ID}' and lang = 'uz' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', 'uz', {k}, {q(t)}, {q(x)}, {max(20, round(len(x.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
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
    name = f'ozbek-klasikler-3-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Mehrobdan chayon (Abdulla Qodiriy, 1929; taranmış 1994 baskısından, kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
