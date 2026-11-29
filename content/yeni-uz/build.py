# yeni-uz kitapları için SQL üretir → content/yeni-uz/yeni-uz-kitaplar-N.sql
# Metinler: content/tr4, content/uz4, content/en2 (önce oradaki prep.py'ler çalıştırılmış olmalı)
# Hepsi kamu malı: yazarlar 1955'ten önce öldü (Türkiye'de ölümden 70 yıl sonra serbest).
# Çalıştır: python content/yeni15/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(here)
B = [
  dict(dir='yeni-uz', id='hamza-sherlari', lang='uz', title='She’rlar va maqolalar', author='Hamza Hakimzoda Niyoziy', cats=['siir', 'klasik'], color='#4A3A22', ink='#F6EEDC',
       desc={'uz': "Hamza Hakimzoda Niyoziyning she’rlari va maqolalari: «Ona», «Kitob», «Maktab», «Ilm ista» kabi ma’rifat she’rlari, oshiqona g‘azallar, vatan haqidagi she’rlar hamda shoirning o‘z qalami bilan yozgan «Tarjimai hol»i.",
             'tr': "Hamza Hakimzade Niyazi'nin şiirleri ve yazıları: Ana, Kitap, Mektep gibi aydınlanma şiirleri, aşk gazelleri, vatan şiirleri ve şairin kendi kaleminden hayat hikâyesi.",
             'en': "Poems and essays by Hamza Hakimzoda Niyoziy: enlightenment verses such as \"Mother\", \"The Book\" and \"School\", love ghazals, poems of the homeland and the poet's own autobiography."}),
  dict(dir='yeni-uz', id='padarkush', lang='uz', title='Padarkush', author='Mahmudxo‘ja Behbudiy', cats=['tiyatro', 'klasik'], color='#3A2626', ink='#F4E6E2',
       desc={'uz': "O‘zbek adabiyotidagi birinchi drama (1911): o‘qimagan boy o‘g‘li Toshmurodning yomon yo‘lga kirib, o‘z otasini o‘ldirishi haqidagi ibratli fojia. Jadidchilikning mashhur asari.",
             'tr': "Özbek edebiyatının ilk tiyatro eseri (1911): okumamış zengin oğlu Taşmurat'ın kötü yola düşüp babasını öldürmesini anlatan ibretlik trajedi. Cedit hareketinin ünlü eseri: Babakatil.",
             'en': "The first Uzbek play (1911): the cautionary tragedy of Toshmurod, an uneducated rich man's son who falls in with bad company and kills his own father. A landmark of the Jadid movement."}),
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
    name = f'yeni-uz-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Yeni kitaplar: Hamza she’rlari, Padarkush (hepsi kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
