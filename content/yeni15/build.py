# 15 yeni kitap (5 Türkçe, 5 Özbekçe, 5 İngilizce) için SQL üretir → content/yeni15/yeni-kitaplar-N.sql
# Metinler: content/tr4, content/uz4, content/en2 (önce oradaki prep.py'ler çalıştırılmış olmalı)
# Hepsi kamu malı: yazarlar 1955'ten önce öldü (Türkiye'de ölümden 70 yıl sonra serbest).
# Çalıştır: python content/yeni15/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(here)
B = [
  # ---------------- Türkçe ----------------
  dict(dir='tr4', id='degirmen', lang='tr', title='Değirmen', author='Sabahattin Ali', cats=['oyku', 'klasik'], color='#4A3424', ink='#F4E8D6',
       desc={'tr': "Sabahattin Ali'nin ilk öykü kitabı (1935): bir Çingenenin aşkını anlatan Değirmen'den Kanal'a, Candarma Bekir'den Komikişehir'e Anadolu'nun yoksul insanları.",
             'en': "Sabahattin Ali's first story collection (1935): from \"The Mill\", a Roma man's tale of love, to \"The Canal\" and \"Gendarme Bekir\", the poor people of Anatolia.",
             'uz': "Sabahattin Alining birinchi hikoyalar toʻplami (1935): lo‘lining muhabbati haqidagi «Tegirmon»dan «Kanal» va «Jandarm Bekir»gacha — Anadoluning kambag‘al odamlari."}),
  dict(dir='tr4', id='kagni', lang='tr', title='Kağnı', author='Sabahattin Ali', cats=['oyku', 'klasik'], color='#5A4428', ink='#F6EBD6',
       desc={'tr': "Oğlunun katilini kağnısıyla kasabaya götüren yaşlı bir ananın sessiz intikamı ve Sabahattin Ali'nin 1936 tarihli kitabındaki diğer öyküler: Kamyon, Arap Hayri, Duvar, Bir Skandal.",
             'en': "An old mother's silent revenge as she carries her son's killer to town on her ox-cart, and the other stories of Sabahattin Ali's 1936 collection.",
             'uz': "O‘g‘lining qotilini aravasida shaharga olib borayotgan keksa onaning jimjit qasosi va Sabahattin Alining 1936-yilgi toʻplamidagi boshqa hikoyalar."}),
  dict(dir='tr4', id='yeni-dunya', lang='tr', title='Yeni Dünya', author='Sabahattin Ali', cats=['oyku', 'klasik'], color='#2E4A3E', ink='#ECF3EC',
       desc={'tr': "Bir köy öğretmeninin notlarından Asfalt Yol, Hanende Melek, Ayran, Sulfata ve Hasanboğuldu: Sabahattin Ali'nin 1943'te yayımlanan öyküleri.",
             'en': "\"The Asphalt Road\", from a village teacher's notes, \"Melek the Singer\", \"Ayran\" and more: Sabahattin Ali's stories published in 1943.",
             'uz': "Qishloq o‘qituvchisining qaydlaridan «Asfalt yo‘l», «Xonanda Malak», «Ayron» va boshqalar: Sabahattin Alining 1943-yilda chop etilgan hikoyalari."}),
  dict(dir='tr4', id='sirca-kosk', lang='tr', title='Sırça Köşk', author='Sabahattin Ali', cats=['oyku', 'klasik'], color='#3A3050', ink='#EFEAF6',
       desc={'tr': "Sabahattin Ali'nin son kitabı (1947): toplatılan masalı Sırça Köşk ile Portakal, Böbrek, Çirkince, Kurtla Kuzu ve diğer öyküler, masallar.",
             'en': "Sabahattin Ali's last book (1947): the banned fable \"The Glass Palace\" alongside \"Orange\", \"Kidney\", \"The Wolf and the Lamb\" and other stories.",
             'uz': "Sabahattin Alining so‘nggi kitobi (1947): taqiqlangan «Billur ko‘shk» ertagi hamda «Apelsin», «Bo‘yrak», «Bo‘ri va qo‘zi» kabi hikoyalar."}),
  dict(dir='tr4', id='semaver', lang='tr', title='Semaver ve Diğer Hikâyeler', author='Sait Faik Abasıyanık', cats=['oyku', 'klasik'], color='#1F4A5A', ink='#E8F2F6',
       desc={'tr': "Sait Faik'in Semaver, Sarnıç, Şahmerdan, Lüzumsuz Adam, Mahalle Kahvesi ve Alemdağ'da Var Bir Yılan kitaplarından 34 hikâye: İstanbul'un, adaların ve balıkçıların şairi.",
             'en': "34 stories from Sait Faik's books, including \"The Samovar\" and \"A Useless Man\": the poet of Istanbul, its islands and its fishermen.",
             'uz': "Sait Fayiqning «Samovar», «Keraksiz odam», «Mahalla choyxonasi» kabi kitoblaridan 34 hikoya: Istanbul, orollar va baliqchilar shoiri."}),
  # ---------------- Özbekçe ----------------
  dict(dir='uz4', id='jinlar-bazmi', lang='uz', title='Jinlar bazmi va boshqa hikoyalar', author='Abdulla Qodiriy', cats=['oyku', 'klasik'], color='#4A2E2A', ink='#F6E8E2',
       desc={'uz': "Abdulla Qodiriyning hikoya va hajviyalari: «Jinlar bazmi», «Tinch ish», «Buqalamun», «Toshkand boylari», «Eshonlarimiz» va yozuvchining o‘z qalami bilan yozgan «Tarjimai holim».",
             'tr': "Abdulla Kadiri'nin öyküleri ve mizahi yazıları: Cinlerin Eğlencesi, Bukalemun, Taşkent Zenginleri ve yazarın kendi kaleminden hayat hikâyesi.",
             'en': "Stories and satires by Abdulla Qodiriy, including \"The Feast of the Jinns\" and \"Chameleon\", plus the author's own autobiography."}),
  dict(dir='uz4', id='navoiy-gazallari', lang='uz', title='G‘azallar', author='Alisher Navoiy', cats=['siir', 'klasik'], color='#2A3A5A', ink='#EAEFF8',
       desc={'uz': "Turkiy adabiyotning buyuk shoiri Alisher Navoiyning ellikdan ortiq g‘azali: ishq, hijron, may va hikmat haqida.",
             'tr': "Türk edebiyatının büyük şairi Ali Şir Nevâi'nin elliyi aşkın gazeli: aşk, ayrılık ve hikmet üzerine.",
             'en': "More than fifty ghazals by Alisher Navoi, the great poet of Turkic literature, on love, separation and wisdom."}),
  dict(dir='uz4', id='furqat-muqimiy-ogahiy', lang='uz', title='Mumtoz g‘azallar: Furqat, Muqimiy, Ogahiy', author='Furqat, Muqimiy, Ogahiy', cats=['siir', 'klasik'], color='#3A4A2A', ink='#EEF4E4',
       desc={'uz': "XIX asr o‘zbek mumtoz she’riyatidan: Furqatning g‘urbat g‘azallari, Muqimiyning hajviy «Tanobchilar»i va Ogahiyning oshiqona g‘azallari.",
             'tr': "19. yüzyıl Özbek klasik şiirinden: Furkat'ın gurbet gazelleri, Mukimi'nin hicivleri ve Agehi'nin aşk gazelleri.",
             'en': "Classical Uzbek poetry of the 19th century: Furqat's ghazals of exile, Muqimiy's satires and Ogahiy's love poems."}),
  dict(dir='uz4', id='fitrat-sherlari', lang='uz', title='Yurt qayg‘usi', author='Abdurauf Fitrat', cats=['siir', 'klasik'], color='#4A2A3A', ink='#F6E6EE',
       desc={'uz': "Jadid adabiyotining yetakchisi Abdurauf Fitratning she’rlari va nasriy parchalari: «Mening kecham», «Qor», «Mirrix yulduziga», «Yurt qayg‘usi».",
             'tr': "Cedit edebiyatının önderi Abdurauf Fıtrat'ın şiirleri ve düzyazı parçaları: Benim Gecem, Kar, Mirrih Yıldızına, Yurt Kaygısı.",
             'en': "Poems and prose pieces by Abdurauf Fitrat, leader of the Jadid movement: \"My Night\", \"Snow\", \"To the Planet Mars\", \"Grief for the Homeland\"."}),
  dict(dir='uz4', id='turkiy-guliston', lang='uz', title='Turkiy Guliston yoxud axloq', author='Abdulla Avloniy', cats=['felsefe', 'klasik'], color='#2A4A4A', ink='#E6F4F2',
       desc={'uz': "Abdulla Avloniyning mashhur axloq kitobi (1913): tarbiya, yaxshi va yomon xulqlar, ilm, sabr, vatanni sevmak haqida she’r va hikmatlar bilan.",
             'tr': "Abdullah Avloni'nin ünlü ahlak kitabı (1913): terbiye, iyi ve kötü huylar, ilim, sabır ve vatan sevgisi üzerine.",
             'en': "Abdulla Avloniy's famous book on ethics (1913): upbringing, good and bad character, knowledge, patience and love of homeland."}),
  # ---------------- İngilizce ----------------
  dict(dir='en2', id='pride-prejudice', lang='en', title='Pride and Prejudice', author='Jane Austen', cats=['roman', 'klasik'], color='#4A2E3A', ink='#F6EAF0',
       desc={'en': "Elizabeth Bennet and the proud Mr Darcy: Jane Austen's sharp, funny novel of first impressions, family and marriage.",
             'tr': "Elizabeth Bennet ile kibirli Bay Darcy: Jane Austen'ın ilk izlenimler, aile ve evlilik üzerine zekice ve esprili romanı.",
             'uz': "Elizabet Bennet va mag‘rur janob Darsi: Jeyn Ostenning ilk taassurot, oila va nikoh haqidagi o‘tkir va kulgili romani."}),
  dict(dir='en2', id='frankenstein', lang='en', title='Frankenstein', author='Mary Shelley', cats=['roman', 'klasik', 'fantastik'], color='#22303A', ink='#E8EEF2',
       desc={'en': "Young Victor Frankenstein gives life to a creature, then abandons it. Mary Shelley's novel of ambition, loneliness and responsibility.",
             'tr': "Genç Victor Frankenstein bir yaratığa can verir, sonra onu terk eder. Mary Shelley'nin hırs, yalnızlık ve sorumluluk üzerine romanı.",
             'uz': "Yosh Viktor Frankenshteyn bir maxluqqa jon ato etadi, so‘ng uni tashlab ketadi. Meri Shellining shuhratparastlik, yolg‘izlik va mas’uliyat haqidagi romani."}),
  dict(dir='en2', id='sherlock-holmes', lang='en', title='The Adventures of Sherlock Holmes', author='Arthur Conan Doyle', cats=['oyku', 'klasik'], color='#2E2A22', ink='#F2ECDE',
       desc={'en': "Twelve cases for the great detective and Dr Watson, from \"A Scandal in Bohemia\" to \"The Speckled Band\".",
             'tr': "Büyük dedektif ve Dr. Watson'ın on iki vakası: Bohemya'da Skandal'dan Benekli Bant'a.",
             'uz': "Buyuk detektiv va doktor Uotsonning o‘n ikki ishi: «Bogemiyadagi janjal»dan «Ola tasma»gacha."}),
  dict(dir='en2', id='metamorphosis', lang='en', title='The Metamorphosis', author='Franz Kafka', cats=['oyku', 'klasik', 'felsefe'], color='#3A3A2A', ink='#F2F2E6',
       desc={'en': "Gregor Samsa wakes one morning transformed into a giant insect. Kafka's unsettling story in David Wyllie's English translation.",
             'tr': "Gregor Samsa bir sabah dev bir böceğe dönüşmüş olarak uyanır. Kafka'nın tedirgin edici öyküsü, David Wyllie'nin İngilizce çevirisiyle.",
             'uz': "Gregor Zamza bir kuni ertalab ulkan hasharotga aylanib uyg‘onadi. Kafkaning bezovta qiluvchi qissasi, Devid Uayli tarjimasida."}),
  dict(dir='en2', id='peter-pan', lang='en', title='Peter Pan', author='J. M. Barrie', cats=['roman', 'klasik', 'fantastik'], color='#1E4A3A', ink='#E6F6EE',
       desc={'en': "Wendy and her brothers fly with Peter Pan to Neverland, home of the Lost Boys, mermaids and Captain Hook.",
             'tr': "Wendy ve kardeşleri, Peter Pan ile birlikte Kayıp Çocuklar'ın, deniz kızlarının ve Kaptan Kanca'nın yurdu Varolmayan Ülke'ye uçar.",
             'uz': "Vendi va uning ukalari Piter Pen bilan birga Yo‘qolgan bolalar, suv parilari va kapitan Ilmoqning yurti — Hech qachon yurtiga uchib ketishadi."}),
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
    name = f'yeni-kitaplar-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- 15 yeni kitap (5 Türkçe, 5 Özbekçe, 5 İngilizce; hepsi kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
