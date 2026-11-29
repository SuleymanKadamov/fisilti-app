# en3 paketi için SQL üretir → content/en3/en3-kitaplar-N.sql
# Her kitabın content/en3/<kitap>/<dil>/NN.txt klasörlerindeki baskılarını (en; çeviriler hazır oldukça tr, uz) yükler.
# Çalıştır: python content/en3/prep.py  sonra  python content/en3/build.py
import json, os
here = os.path.dirname(os.path.abspath(__file__))
LIMIT = 900_000
B = [
  dict(id='wizard-of-oz', author='L. Frank Baum', cats=['klasik', 'fantastik'], color='#1E5A3A', ink='#EAF6EE',
       titles={'en': 'The Wonderful Wizard of Oz', 'tr': 'Oz Büyücüsü', 'uz': 'Oz sehrgari'},
       desc={'tr': "Kansaslı küçük Dorothy bir hortumla büyülü Oz ülkesine düşer. Eve dönebilmek için sarı tuğlalı yolda beyin isteyen Korkuluk, kalp isteyen Teneke Adam ve cesaret isteyen Korkak Aslan'la birlikte Zümrüt Şehir'deki büyücüye gider.",
             'en': 'A cyclone carries little Dorothy from Kansas to the magical Land of Oz. To get home she follows the yellow brick road to the Emerald City with the Scarecrow, the Tin Woodman and the Cowardly Lion.',
             'uz': 'Kanzaslik kichkina Doroti dovul bilan sehrli Oz mamlakatiga tushib qoladi. Uyiga qaytish uchun u sariq g‘ishtli yo‘ldan Qo‘rqinchoq, Temir odam va Qo‘rqoq Sher bilan Zumrad shahriga yo‘l oladi.'}),
  dict(id='looking-glass', author='Lewis Carroll', cats=['klasik', 'fantastik'], color='#3A2E6A', ink='#EEEAFA',
       titles={'en': 'Through the Looking-Glass, and What Alice Found There', 'tr': 'Aynanın İçinden', 'uz': 'Ko‘zgu ortida'},
       desc={'tr': "Alice Harikalar Diyarında'nın devamı: Alice salondaki aynadan geçip her şeyin tersine işlediği bir dünyaya girer. Dev bir satranç tahtasında piyon olarak yola çıkar; Tweedledum ile Tweedledee, Humpty Dumpty ve Kırmızı Kraliçe onu bekler.",
             'en': "The sequel to Alice's Adventures in Wonderland: Alice steps through the looking-glass into a world where everything runs backwards, and sets out as a pawn on a giant chessboard.",
             'uz': '«Alisa mo‘jizalar mamlakatida»ning davomi: Alisa ko‘zgudan o‘tib hamma narsa teskari ishlaydigan dunyoga kiradi va ulkan shaxmat taxtasida piyoda bo‘lib yo‘lga chiqadi.'}),
  dict(id='jungle-book', author='Rudyard Kipling', cats=['klasik', 'oyku'], color='#1A3A24', ink='#E8F4EA',
       titles={'en': 'The Jungle Book', 'tr': 'Orman Kitabı', 'uz': 'Changal kitobi'},
       desc={'tr': "Kurtların büyüttüğü insan yavrusu Mowgli'nin, bilge ayı Baloo'nun, kara panter Bagheera'nın ve kaplan Shere Khan'ın hikâyeleri; yanında Beyaz Fok, Rikki-Tikki-Tavi ve Fillerin Toomai'si. Yedi öykü ve şarkılarıyla tam metin.",
             'en': "The stories of Mowgli, the man-cub raised by wolves, with Baloo, Bagheera and Shere Khan — plus The White Seal, Rikki-Tikki-Tavi and Toomai of the Elephants. All seven stories with their songs.",
             'uz': 'Bo‘rilar boqib olgan odam bolasi Maugli, dono ayiq Balu, qora qoplon Bagira va yo‘lbars Sherxon haqidagi hikoyalar; shuningdek Oq tyulen, Rikki-Tikki-Tavi va Fillar Tumaysi. Yetti hikoya va qo‘shiqlari bilan to‘liq matn.'}),
  dict(id='pinocchio', author='Carlo Collodi', cats=['klasik', 'fantastik'], color='#6A3A1A', ink='#FAEEE2',
       titles={'en': 'The Adventures of Pinocchio', 'tr': 'Pinokyo', 'uz': 'Pinokkio sarguzashtlari'},
       desc={'tr': "Yaşlı marangoz Geppetto'nun bir kütükten oyduğu tahta kukla Pinokyo, yalan söyledikçe burnu uzayan, okula gitmek yerine maceradan maceraya koşan yaramaz bir çocuktur. Gerçek bir çocuk olabilecek mi? Otuz altı bölümün tamamı.",
             'en': 'Pinocchio, the wooden puppet carved by old Geppetto, runs from one adventure to the next instead of going to school — and his nose grows every time he lies. Will he ever become a real boy? All thirty-six chapters.',
             'uz': 'Keksa duradgor Jeppetto yog‘ochdan yasagan qo‘g‘irchoq Pinokkio maktab o‘rniga sarguzashtdan sarguzashtga yuguradi, har yolg‘on gapirganda burni o‘sadi. U haqiqiy bolaga aylana oladimi? O‘ttiz olti bobning hammasi.'}),
  dict(id='grimm-tales', author='Grimm Kardeşler', cats=['klasik', 'fantastik'], color='#22264A', ink='#ECEEFA',
       titles={'en': "Grimm's Fairy Tales: 35 Tales", 'tr': 'Grimm Masalları: 35 Masal', 'uz': 'Grimm ertaklari: 35 ertak'},
       desc={'tr': "Grimm Kardeşler'in en sevilen 35 masalı, her biri eksiksiz: Hansel ile Gretel, Kırmızı Başlıklı Kız, Külkedisi, Pamuk Prenses, Rapunzel, Uyuyan Güzel, Bremen Mızıkacıları, Kurbağa Prens ve daha niceleri.",
             'en': "Thirty-five of the best-loved tales of the Brothers Grimm, each complete: Hansel and Gretel, Little Red-Cap, Cinderella, Snow-White, Rapunzel, Briar-Rose, the Bremen Town-Musicians, the Frog-King and more.",
             'uz': 'Aka-uka Grimmlarning eng sevimli o‘ttiz besh ertagi, har biri to‘liq: Gansel va Gretel, Qizil qalpoqcha, Zolushka, Qorqiz, Rapuntsel, Uxlayotgan go‘zal, Bremen musiqachilari va boshqalar.'}),
]
def q(s):
    assert '$kitap$' not in s
    return '$kitap$' + s + '$kitap$'
def read(d):
    chs, i = [], 0
    while os.path.exists(f'{d}/{i:02d}.txt'):
        t, body = open(f'{d}/{i:02d}.txt', encoding='utf-8').read().strip().split('\n\n', 1)
        assert 1 <= len(t) <= 200 and len(body) <= 200000
        chs.append((t.strip(), body.strip())); i += 1
    return chs
blocks = []
for b in B:
    ID = b['id']
    rows = [f"insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('{ID}', {q(b['author'])}, array{b['cats']}::text[], '{b['color']}', '{b['ink']}', null, {q(json.dumps(b['desc'], ensure_ascii=False))}::jsonb, true, 0)"
            " on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;"]
    langs = []
    for L in ('en', 'tr', 'uz'):
        chs = read(os.path.join(here, ID, L))
        if not chs: continue
        langs.append(L)
        rows += [f"insert into public.editions (book_id, lang, title) values ('{ID}', '{L}', {q(b['titles'][L])}) on conflict (book_id, lang) do update set title = excluded.title;",
                 f"delete from public.chapters where book_id = '{ID}' and lang = '{L}' and idx >= {len(chs)};"]
        rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{L}', {k}, {q(t)}, {q(x)}, {max(20, round(len(x) / 11.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
    blocks.append((f"{ID} [{', '.join(langs)}]", rows))
files = [[]]; size = 0
for name, rows in blocks:
    for j, r in enumerate(rows):
        s_ = len(r.encode())
        if files[-1] and size + s_ > LIMIT: files.append([]); size = 0
        if j == 0: files[-1].append(f'-- {name}')
        files[-1].append(r); size += s_
for f in os.listdir(here):
    if f.endswith('.sql'): os.remove(os.path.join(here, f))
for i, f in enumerate(files):
    fn = f'en3-kitaplar-{i+1}.sql'
    ids = [x[3:] for x in f if x.startswith('-- ')]
    head = ['-- Çeviri paketi: Oz Büyücüsü, Aynanın İçinden, Orman Kitabı, Pinokyo, Grimm Masalları (hepsi kamu malı, tam metin). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada başlayan: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, fn), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(fn, os.path.getsize(os.path.join(here, fn)) // 1024, 'KB', ids)
