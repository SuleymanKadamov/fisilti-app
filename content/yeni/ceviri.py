# Çevirilerden SQL üretir: python3 ceviri.py <kitap-id> <dil> "<başlık>"
import os, sys
ID, L, TITLE = sys.argv[1], sys.argv[2], sys.argv[3]
here = os.path.dirname(os.path.abspath(__file__))
d = os.path.join(here, ID, L)
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
chs = []; i = 0
while os.path.exists(f'{d}/{i:02d}.txt'):
    t, b = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
    assert 1 <= len(t) <= 200 and len(b) <= 200000
    chs.append((t.strip(), b.strip())); i += 1
out = [f'-- {TITLE} ({L}) — çeviri. Tekrar çalıştırılabilir. Önce kitabın asıl dosyası çalıştırılmış olmalı.', 'begin;',
  f"insert into public.editions (book_id, lang, title) values ('{ID}', '{L}', {q(TITLE)}) on conflict (book_id, lang) do update set title = excluded.title;",
  f"delete from public.chapters where book_id = '{ID}' and lang = '{L}' and idx >= {len(chs)};"]
for k, (t, b) in enumerate(chs):
    out.append(f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{L}', {k}, {q(t)}, {q(b)}, {max(20, round(len(b.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;")
out.append('commit;')
fn = os.path.join(here, f'{ID}-{L}.sql')
open(fn, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(fn, len(chs), 'bölüm', os.path.getsize(fn)//1024, 'KB')
