# yeni2 kitapları için SQL üretir → content/yeni2/yeni2-kitaplar-N.sql
# Metinler: content/tr4, content/uz4, content/en2 (önce oradaki prep.py'ler çalıştırılmış olmalı)
# Hepsi kamu malı: yazarlar 1955'ten önce öldü (Türkiye'de ölümden 70 yıl sonra serbest).
# Çalıştır: python content/yeni15/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(here)
B = [
  dict(dir='yeni2', id='jekyll-hyde', lang='en', title='Strange Case of Dr Jekyll and Mr Hyde', author='Robert Louis Stevenson', cats=['oyku', 'klasik', 'fantastik'], color='#2A2228', ink='#F0E6EC',
       desc={'en': "The lawyer Utterson investigates the sinister Mr Hyde and his strange bond with the respected Dr Jekyll. Stevenson's classic tale of the double self.", 'tr': "Avukat Utterson, uğursuz Bay Hyde ile saygın Dr. Jekyll arasındaki tuhaf bağın peşine düşer. Stevenson'ın insanın ikili doğası üzerine klasik öyküsü.", 'uz': 'Advokat Atterson dahshatli janob Xayd va hurmatli doktor Jekill o‘rtasidagi g‘alati bog‘liqlikni tekshiradi. Stivensonning inson ikki yuzi haqidagi mashhur qissasi.'}),
  dict(dir='yeni2', id='call-of-the-wild', lang='en', title='The Call of the Wild', author='Jack London', cats=['roman', 'klasik'], color='#3A4A5A', ink='#EEF2F6',
       desc={'en': 'Buck, a pampered house dog, is stolen and sold as a sled dog in the Klondike gold rush, where he hears the call of his wild ancestors.', 'tr': 'Şımartılmış bir ev köpeği olan Buck çalınıp Klondike altın akınında kızak köpeği olarak satılır ve orada vahşi atalarının çağrısını duyar. Vahşetin Çağrısı.', 'uz': 'Erka uy iti Bak o‘g‘irlanib, Klondaykdagi oltin izlovchilarga chana iti sifatida sotiladi va u yerda yovvoyi ajdodlarining chaqirig‘ini eshitadi.'}),
  dict(dir='yeni2', id='tom-sawyer', lang='en', title='The Adventures of Tom Sawyer', author='Mark Twain', cats=['roman', 'klasik'], color='#5A4A2A', ink='#F6F0E2',
       desc={'en': "Whitewashed fences, a buried treasure and a murder in a midnight graveyard: Tom Sawyer's boyhood adventures on the Mississippi.", 'tr': "Badanalanan çitler, gömülü bir hazine ve gece yarısı mezarlıkta işlenen bir cinayet: Tom Sawyer'ın Mississippi kıyısındaki çocukluk maceraları.", 'uz': 'Oqlangan devor, ko‘milgan xazina va yarim tunda qabristondagi qotillik: Tom Soyerning Missisipi bo‘yidagi bolalik sarguzashtlari.'}),
  dict(dir='yeni2', id='heart-of-darkness', lang='en', title='Heart of Darkness', author='Joseph Conrad', cats=['roman', 'klasik'], color='#22261E', ink='#ECEEE6',
       desc={'en': "Marlow sails up the Congo River in search of Kurtz, an ivory trader who has gone beyond all limits. Conrad's dark journey into colonialism and the human soul.", 'tr': "Marlow, tüm sınırları aşmış fildişi tüccarı Kurtz'u bulmak için Kongo Nehri'nde yukarı doğru yol alır. Conrad'ın sömürgecilik ve insan ruhunun karanlığına yolculuğu: Karanlığın Yüreği.", 'uz': 'Marlou barcha chegaralardan o‘tib ketgan fil suyagi savdogari Kurtsni izlab Kongo daryosi bo‘ylab suzadi. Konradning mustamlakachilik va inson qalbining zulmatiga sayohati.'}),
  dict(dir='yeni2', id='anne-green-gables', lang='en', title='Anne of Green Gables', author='L. M. Montgomery', cats=['roman', 'klasik'], color='#4A5A2A', ink='#F2F6E6',
       desc={'en': 'The Cuthberts wanted a boy to help on the farm; instead they get Anne Shirley, a red-haired orphan with a wild imagination and a gift for trouble.', 'tr': 'Cuthbert kardeşler çiftlikte yardım edecek bir oğlan beklerken, hayal gücü sınır tanımayan kızıl saçlı yetim Anne Shirley gelir. Yeşil Evli Anne.', 'uz': 'Katbertlar fermaga yordam beradigan o‘g‘il bola kutishgandi, ammo ularning uyiga cheksiz xayolparast, sariq-qizil sochli yetim qiz Enn Shirli keladi.'}),
  dict(dir='yeni2', id='secret-garden', lang='en', title='The Secret Garden', author='Frances Hodgson Burnett', cats=['roman', 'klasik'], color='#2E4A2E', ink='#EAF4E8',
       desc={'en': "Lonely Mary Lennox, sent to her uncle's vast Yorkshire manor, discovers a locked garden and brings it, and two children, back to life.", 'tr': "Yalnız kız Mary Lennox, amcasının Yorkshire'daki büyük malikânesinde kilitli bir bahçe bulur ve hem bahçeyi hem de iki çocuğu yeniden hayata döndürür. Gizli Bahçe.", 'uz': 'Yolg‘iz qiz Meri Lennoks amakisining Yorkshirdagi katta qasrida qulflangan bog‘ni topadi va bog‘ni ham, ikki bolani ham hayotga qaytaradi.'}),
  dict(dir='yeni2', id='importance-of-being-earnest', lang='en', title='The Importance of Being Earnest', author='Oscar Wilde', cats=['tiyatro', 'klasik'], color='#4A2A44', ink='#F6E8F2',
       desc={'en': "Two young gentlemen invent alter egos named Ernest to escape their obligations. Oscar Wilde's sparkling comedy of manners and mistaken identity.", 'tr': "İki genç beyefendi, sorumluluklarından kaçmak için Ernest adında hayali kişilikler uydurur. Oscar Wilde'ın kimlik karışıklığı üzerine ışıltılı komedisi.", 'uz': 'Ikki yosh janob majburiyatlaridan qochish uchun Ernest ismli soxta shaxslar o‘ylab topishadi. Oskar Uayldning chalkash shaxslar haqidagi yorqin komediyasi.'}),
  dict(dir='yeni2', id='pepita-jimenez', lang='es', title='Pepita Jiménez', author='Juan Valera', cats=['roman', 'klasik'], color='#5A3A2A', ink='#F8EEE6',
       desc={'es': 'Don Luis de Vargas, un joven seminarista a punto de ordenarse sacerdote, vuelve a su pueblo andaluz y se enamora de la joven viuda Pepita Jiménez, prometida de su padre. La gran novela de Juan Valera (1874).', 'tr': "Rahip olmak üzere olan genç ilahiyat öğrencisi Don Luis, Endülüs'teki kasabasına döner ve babasıyla evlenecek olan genç dul Pepita Jiménez'e âşık olur. Juan Valera'nın mektup romanı (1874).", 'en': "Don Luis, a young seminarian about to be ordained, returns to his Andalusian town and falls in love with the young widow Pepita Jiménez, who is engaged to his father. Juan Valera's novel in letters (1874).", 'uz': 'Ruhoniy bo‘lishga tayyorlanayotgan yosh Don Luis Andalusiyadagi shaharchasiga qaytadi va otasiga unashtirilgan yosh beva Pepita Ximenesga oshiq bo‘ladi. Xuan Valeraning maktublar shaklidagi romani (1874).'}),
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
    name = f'yeni2-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- Yeni kitaplar: 8 kitap (7 İngilizce, 1 İspanyolca) (hepsi kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
