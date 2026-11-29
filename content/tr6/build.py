# tr6 için SQL üretir → content/tr6/tr6-kitaplar-N.sql (önce: python content/tr6/prep.py)
#  - nutuk: yeni kitap (Mustafa Kemal Atatürk, kamu malı)
#  - bomba-ve-diger-hikayeler: sonuna 4 Ömer Seyfettin öyküsü eklenir (56 → 60), açıklama güncellenir
# Çalıştır: python content/tr6/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
LIMIT = 900_000
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
def read(d):
    chs, i = [], 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, body = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200 and len(body) <= 200000
        chs.append((t.strip(), body.strip())); i += 1
    assert chs, d
    return chs
def chapter(ID, L, k, t, x):
    return (f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{L}', {k}, {q(t)}, {q(x)}, {max(20, round(len(x) / 11.5))})"
            " on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;")

blocks = []
# ---- Nutuk
ID, L = 'nutuk', 'tr'
desc = {'tr': "Mustafa Kemal Atatürk'ün 1927'de altı gün boyunca okuduğu büyük söylev: 19 Mayıs 1919'da Samsun'a çıkışından Cumhuriyet'in kuruluşuna, Kurtuluş Savaşı'nın ve yeni devletin hikâyesi kendi ağzından. Gençliğe Hitabe ile biter. Özgün 1927 metni.",
        'en': "The great speech Mustafa Kemal Atatürk delivered over six days in 1927: from his landing at Samsun on 19 May 1919 to the founding of the Republic, the story of the War of Independence in his own words. Ends with his Address to the Youth. Original 1927 Turkish text.",
        'uz': "Mustafo Kamol Otaturkning 1927-yilda olti kun davomida o‘qigan buyuk nutqi: 1919-yil 19-mayda Samsunga chiqishidan Respublika tashkil topishigacha — Istiqlol urushi tarixi o‘z tilidan. «Yoshlarga murojaat» bilan tugaydi. Asl 1927-yil turkcha matni."}
chs = read(os.path.join(here, 'nutuk'))
rows = [f"insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('{ID}', {q('Mustafa Kemal Atatürk')}, array['tarih', 'klasik']::text[], '#5A1E1E', '#F6E8DC', null, {q(json.dumps(desc, ensure_ascii=False))}::jsonb, true, 0)"
        " on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;",
        f"insert into public.editions (book_id, lang, title) values ('{ID}', '{L}', {q('Nutuk')}) on conflict (book_id, lang) do update set title = excluded.title;",
        f"delete from public.chapters where book_id = '{ID}' and lang = '{L}' and idx >= {len(chs)};"]
rows += [chapter(ID, L, k, t, x) for k, (t, x) in enumerate(chs)]
blocks.append((ID, rows, len(chs)))

# ---- Bomba ve Diğer Hikâyeler: 56. bölümden sonra 4 öykü
ID = 'bomba-ve-diger-hikayeler'
desc = {'tr': "Ömer Seyfettin'in altmış hikâyesi: Balkanlar'dan İstanbul'a, mizahtan dramaya; Bomba, Bir Temiz Havlu Uğruna, Kızıl Elma Neresi?, Yüksek Ökçeler, Zeytin Ekmek ve daha niceleri.",
        'en': "Sixty stories by Ömer Seyfettin, from the Balkans to Istanbul, from satire to drama: The Bomb, For a Clean Towel, Where Is the Red Apple?, High Heels, Olives and Bread and many more.",
        'uz': "Umar Sayfiddinning oltmish hikoyasi: Bolqondan Istanbulgacha, hajvdan dramagacha — Bomba, Toza sochiq uchun, Qizil olma qayerda?, Zaytun va non va boshqalar."}
extra = read(os.path.join(here, 'omer-seyfettin-ek'))
rows = [f"update public.books set description = {q(json.dumps(desc, ensure_ascii=False))}::jsonb where id = '{ID}';"]
rows += [chapter(ID, 'tr', 56 + k, t, x) for k, (t, x) in enumerate(extra)]
blocks.append((ID, rows, len(extra)))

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
    name = f'tr6-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Yeni: Nutuk (tamamı) + Bomba ve Diğer Hikâyeler\'e 4 öykü. Hepsi kamu malı. Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
