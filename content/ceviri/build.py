# Kendi çevirilerimiz (kamu malı İngilizce asıllardan) için SQL üretir: kitap zaten var, yalnızca yeni dil baskısı eklenir.
# Metinler: content/dedektif-<dil>/<kitap>/NN.txt  (ilk satır bölüm başlığı, boş satır, metin)
# Çalıştır: python content/ceviri/build.py  → content/ceviri/ceviri-<kitap>-<dil>.sql
import os, sys
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.dirname(here)
JOBS = [
  ('hound-baskervilles', 'tr', 'Baskerville’lerin Köpeği'),
  ('hound-baskervilles', 'uz', 'Baskervillar iti'),
  ('poe-tales', 'tr', 'Polisiye Öyküler'),
  ('poe-tales', 'uz', 'Detektiv hikoyalar'),
]
AUTHOR = {'hound-baskervilles': 'A. Conan Doyle, ö. 1930', 'poe-tales': 'Edgar Allan Poe, ö. 1849'}
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
only = sys.argv[1:]
for bid, lang, title in JOBS:
    if only and bid not in only: continue
    d = os.path.join(root, f'dedektif-{lang}', bid)
    if not os.path.isdir(d): continue
    chs = []; i = 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, body = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200, (bid, lang, i)
        chs.append((t.strip(), body.strip())); i += 1
    if not chs: continue
    rows = ['begin;',
            f"insert into public.editions (book_id, lang, title) values ('{bid}', '{lang}', {q(title)}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{bid}' and lang = '{lang}' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{bid}', '{lang}', {k}, {q(t)}, {q(x)}, {max(20, round(len(x) / 11.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
    rows.append('commit;')
    out = os.path.join(here, f'ceviri-{bid}-{lang}.sql')
    open(out, 'w', encoding='utf-8').write(f'-- {title} ({lang}) — Fısıltı çevirisi, asıl metin kamu malı ({AUTHOR[bid]})\n' + '\n'.join(rows) + '\n')
    print(out, len(chs), 'bölüm', sum(len(x.split()) for _, x in chs), 'kelime', os.path.getsize(out) // 1024, 'KB')
