# 6 Arapça klasik (kaynak: ar.wikisource.org, kamu malı). Tekrar çalıştırılabilir.
# Çalıştır: python content/ar1/build.py
import json, os
B = [
  dict(id='ajniha', title='الأجنحة المتكسرة', author='Halil Cibran', cats=['roman', 'klasik'], color='#3A2A4A', ink='#F2EAF6',
       desc={'tr': "Cibran'ın Beyrut'ta geçen, genç bir adamla zorla başkasıyla evlendirilen Selma Kerame arasındaki imkânsız aşkı anlatan romanı (1912). Arapça aslıyla.",
             'en': "Gibran's novel of Beirut: the impossible love between a young man and Selma Karamy, who is forced to marry another (1912). In the Arabic original.",
             'uz': "Jubronning Bayrutda kechgan, yosh yigit bilan majburan boshqaga uzatilgan Salmo Karama o‘rtasidagi imkonsiz muhabbat haqidagi romani (1912)."}),
  dict(id='kelile', title='كليلة ودمنة', author='İbnü’l-Mukaffa', cats=['oyku', 'klasik', 'felsefe'], color='#2E5A5A', ink='#E3F3F1',
       desc={'tr': "Hükümdarlara akıl öğreten hayvan masalları: çakallar Kelile ile Dimne'nin, aslanın ve öküzün hikâyeleri. İbnü'l-Mukaffa'nın Arapça klasik metni.",
             'en': "Animal fables of wisdom for rulers: the jackals Kalila and Dimna, the lion and the bull. Ibn al-Muqaffa's classical Arabic text.",
             'uz': "Hukmdorlarga aql o‘rgatuvchi hayvonlar haqidagi masallar: chiyabo‘rilar Kalila va Dimna, sher va ho‘kiz. Ibn al-Muqaffaning arabcha mumtoz matni."}),
  dict(id='hayy', title='حي بن يقظان', author='İbn Tufeyl', cats=['roman', 'felsefe', 'klasik'], color='#4A5A2A', ink='#F2F6E2',
       desc={'tr': "Issız bir adada bir ceylanın büyüttüğü Hay'ın, kimseden öğrenmeden doğayı, aklı ve Tanrı'yı keşfetmesi. İlk felsefi romanlardan (12. yüzyıl).",
             'en': "Hayy, raised by a gazelle on a desert island, discovers nature, reason and God entirely on his own. One of the first philosophical novels (12th century).",
             'uz': "Kimsasiz orolda ohu boqib katta qilgan Hayyning hech kimdan o‘rganmay tabiat, aql va Xudoni kashf etishi. Ilk falsafiy romanlardan (XII asr)."}),
  dict(id='bukhala', title='البخلاء', author='Câhiz', cats=['oyku', 'klasik'], color='#7A5A1E', ink='#FFF3D6',
       desc={'tr': "Câhiz'in Basra'dan Horasan'a cimrilerin komik hikâyeleri: misafire yemek vermemek için uydurulan bahaneler ve tutumluluk felsefeleri. Arap mizahının klasiği (9. yüzyıl).",
             'en': "Al-Jahiz's comic portraits of misers from Basra to Khorasan, their excuses and philosophies of thrift. A classic of Arabic humour (9th century).",
             'uz': "Johizning Basradan Xurosongacha xasislar haqidagi kulgili hikoyalari. Arab hajviyotining mumtoz asari (IX asr)."}),
  dict(id='tawq', title='طوق الحمامة', author='İbn Hazm', cats=['felsefe', 'klasik'], color='#6A2E3E', ink='#FBE6EC',
       desc={'tr': "Endülüslü İbn Hazm'ın aşkın doğası, işaretleri ve halleri üzerine yazdığı risale: ilk bakışta aşk, rüyada aşk, ayrılık, vefa (1022).",
             'en': "Ibn Hazm of al-Andalus on the nature, signs and states of love: love at first sight, love in dreams, separation and fidelity (1022).",
             'uz': "Andaluslik Ibn Hazmning ishqning mohiyati, belgilari va holatlari haqidagi risolasi (1022)."}),
  dict(id='alf-layla', title='ألف ليلة وليلة', author='Anonim', cats=['oyku', 'fantastik', 'klasik'], color='#3A1E4A', ink='#F6E6FB',
       desc={'tr': "Şehrazat'ın her gece anlattığı masallarla ölümü erteleyişi: cinler, sihirli lambalar, Bağdat sokakları ve Denizci Sinbad. Arapça aslıyla.",
             'en': "Scheherazade postpones her death night after night with her tales: jinn, magic lamps, the streets of Baghdad and Sinbad the Sailor. In the Arabic original.",
             'uz': "Shahrizodaning har kecha aytgan ertaklari bilan o‘limni kechiktirishi: jinlar, sehrli chiroqlar, Bag‘dod ko‘chalari va dengizchi Sindbod."}),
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
            f"insert into public.editions (book_id, lang, title) values ('{ID}', 'ar', {q(b['title'])}) on conflict (book_id, lang) do update set title = excluded.title;",
            f"delete from public.chapters where book_id = '{ID}' and lang = 'ar' and idx >= {len(chs)};"]
    rows += [f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', 'ar', {k}, {q(t)}, {q(x)}, {max(20, round(len(x.split())/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;" for k, (t, x) in enumerate(chs)]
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
    name = f'arapca-klasikler-{i+1}.sql'
    ids = [x[3:].split(' (')[0] for x in f if x.startswith('-- ')]
    head = ['-- 6 Arapça klasik (kaynak: ar.wikisource.org, kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)} — dosyaları SIRAYLA çalıştır. ' + ('Bu dosyada: ' + ', '.join(ids) if ids else 'Önceki kitabın devamı.')]
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + f + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB', ids)
