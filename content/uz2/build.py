# 7 Özbekçe klasik için SQL üretir → content/uz2/ozbek-klasikler.sql (gerekirse parçalara böler)
# Çalıştır: python content/uz2/build.py
import json, os
B = [
  dict(id='yorqin-oy', title='Yorqin oy', author='Cho‘lpon', cats=['tiyatro', 'klasik'], color='#2E2A55', ink='#F1E6D2',
       desc={'tr': "Çolpan'ın masalsı oyunu (1920): bahçıvan Po‘lat ile komutanın kızı Yorqin'in zalim beylere karşı aşkı ve özgürlük mücadelesi. Altı perde.",
             'en': "Cho‘lpon's fairy-tale play (1920): the gardener Po‘lat and the commander's daughter Yorqin, their love and their struggle against cruel lords. Six acts.",
             'uz': "Cho‘lponning afsonaviy tomoshasi (1920): bog‘bon Po‘lat bilan sarkarda qizi Yorqinning muhabbati va zolim beklarga qarshi kurashi. Olti parda."}),
  dict(id='zamona-xotini', title='Zamona xotini', author='Cho‘lpon', cats=['tiyatro', 'klasik'], color='#5A2338', ink='#F6E4E0',
       desc={'tr': "Çolpan'ın trajedisi (1928): köy meclisine başkan olan genç Sharofat'ın eski düzenin insanlarına, ailesine ve çevresine karşı verdiği mücadele.",
             'en': "Cho‘lpon's tragedy (1928): young Sharofat, newly head of the village council, struggles against the old order, her family and her neighbours.",
             'uz': "Cho‘lponning fojiasi (1928): qishloq ijroqo‘mi raisi bo‘lgan yosh Sharofatning eski tuzum odamlari, oilasi va atrofidagilar bilan kurashi."}),
  dict(id='chexov-hikoyalari', title='Chexov hikoyalari', author='Anton Chexov', cats=['oyku', 'klasik'], color='#3A5248', ink='#EEF3EC',
       desc={'tr': "Çehov'un beş öyküsü, Çolpan'ın Özbekçe çevirisiyle: Boynuna Asılan Anna, Çirkin İş, Kadın, Eski Ev ve Keder.",
             'en': "Five Chekhov stories in Cho‘lpon's Uzbek translation: Anna on the Neck, A Nasty Business, The Wife, The Old House and Grief.",
             'uz': "Chexovning besh hikoyasi Cho‘lpon tarjimasida: Bo‘yinga osilgan Anna, Xunuk ish, Xotin, Eski qo‘ra va G‘am."}),
  dict(id='uloqda-va-boshqalar', title='Uloqda va boshqa asarlar', author='Qodiriy, Behbudiy, Cho‘lpon', cats=['oyku', 'tiyatro', 'klasik'], color='#7A4A22', ink='#FBEBD4',
       desc={'tr': "Özbek Cedit edebiyatının ilk örnekleri: Qodiriy'nin Uloqda öyküsü ve Baxtsiz kuyov oyunu, Behbudiy'nin ilk Özbek draması Padarkush ve Çolpan'ın Do‘xtur Muhammaddiyor öyküsü.",
             'en': "Early masterpieces of Uzbek Jadid literature: Qodiriy's story Uloqda and play Baxtsiz kuyov, Behbudiy's Padarkush, the first Uzbek drama, and Cho‘lpon's story Do‘xtur Muhammaddiyor.",
             'uz': "Jadid adabiyotining ilk durdonalari: Qodiriyning «Uloqda» hikoyasi va «Baxtsiz kuyov» dramasi, Behbudiyning ilk o‘zbek dramasi «Padarkush» hamda Cho‘lponning «Do‘xtur Muhammaddiyor» hikoyasi."}),
  dict(id='bogchasaroy-fontani', title='Bog‘chasaroy fontani va Demon', author='Pushkin, Lermontov', cats=['siir', 'klasik'], color='#22405E', ink='#E7F0F8',
       desc={'tr': "Puşkin'in Bahçesaray Çeşmesi ve Lermontov'un Demon'u: Rus şiirinin iki büyük destanı, Usmon Nosir'in Özbekçe şiir çevirisiyle.",
             'en': "Pushkin's The Fountain of Bakhchisaray and Lermontov's The Demon, two great Russian narrative poems in Usmon Nosir's Uzbek verse translation.",
             'uz': "Pushkinning «Bog‘chasaroy fontani» va Lermontovning «Demon» dostonlari Usmon Nosir tarjimasida."}),
  dict(id='uch-doston', title='Uch doston', author='Sayyodiy, Tabibiy, Majlisiy', cats=['siir', 'klasik'], color='#6B2E2A', ink='#FBE7D6',
       desc={'tr': "Özbek halk edebiyatından üç aşk destanı: Tohir va Zuhra, Vomiq va Uzro ve Qissai Sayfulmuluk.",
             'en': "Three classic love epics of Uzbek literature: Tohir and Zuhra, Vomiq and Uzro, and the Tale of Sayfulmuluk.",
             'uz': "Mumtoz adabiyotimizdan uch ishq dostoni: «Tohir va Zuhra», «Vomiq va Uzro» va «Qissai Sayfulmuluk»."}),
  dict(id='yegor-bulichov', title='Yegor Bulichov va boshqalar', author='Maksim Gorkiy', cats=['tiyatro', 'klasik'], color='#4A3B2E', ink='#F2E8DC',
       desc={'tr': "Gorki'nin, 1917 devrimi arifesinde ölümcül hastalığa yakalanan zengin tüccar Yegor Bulichov'u anlatan oyunu ve İlgaklar öyküsü, Çolpan'ın Özbekçe çevirisiyle.",
             'en': "Gorky's play about the rich merchant Yegor Bulychov, mortally ill on the eve of the 1917 revolution, with the story Ilgaklar, in Cho‘lpon's Uzbek translation.",
             'uz': "Gorkiyning 1917-yil inqilobi arafasida og‘ir kasalga chalingan boy savdogar Yegor Bulichov haqidagi dramasi va «Ilgaklar» hikoyasi Cho‘lpon tarjimasida."}),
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
# kitapları dosyalara sığdır (bir kitap iki dosyaya bölünmez)
files = [[]]; size = 0
for ID, rows, n in blocks:
    s = sum(len(r.encode()) for r in rows)
    if files[-1] and size + s > LIMIT: files.append([]); size = 0
    files[-1].append((ID, rows, n)); size += s
for i, f in enumerate(files):
    name = 'ozbek-klasikler.sql' if len(files) == 1 else f'ozbek-klasikler-{i+1}.sql'
    head = ['-- 7 Özbekçe klasik (kaynak: Wikisource, kamu malı). Tekrar çalıştırılabilir.',
            f'-- Dosya {i+1}/{len(files)}: ' + ', '.join(x[0] for x in f)]
    body = []
    for ID, rows, n in f: body += [f'-- {ID} ({n} bölüm)'] + rows
    open(os.path.join(here, name), 'w', encoding='utf-8').write('\n'.join(head + ['begin;'] + body + ['commit;']) + '\n')
    print(name, os.path.getsize(os.path.join(here, name)) // 1024, 'KB:', ', '.join(x[0] for x in f))
