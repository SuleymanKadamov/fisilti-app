# yeni-uz: Hamza Hakimzoda Niyoziy she'r va maqolalari + Mahmudxo'ja Behbudiy "Padarkush" (wikisource.org, kamu malı)
# Çalıştır: python content/yeni-uz/prep.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(here, 'kitaplar-yeni-uz.json'), encoding='utf-8'))
def clean(t):
    t = re.split(r'\n\s*\n\s*\n\s*\n\s*This work ', t)[0]
    t = re.sub(r'[ \t]+\n', '\n', t); t = re.sub(r'\n{3,}', '\n\n', t)
    return t.strip()
def write(book, chs):
    d = os.path.join(here, book); os.makedirs(d, exist_ok=True)
    for f in os.listdir(d): os.remove(os.path.join(d, f))
    for i, (ti, b) in enumerate(chs):
        assert 100 < len(b) < 200000 and 'public domain' not in b, (book, ti, len(b))
        open(f'{d}/{i:02d}.txt', 'w', encoding='utf-8').write(ti.strip() + '\n\n' + b.strip() + '\n')
    print(f'{book:16} {len(chs):2} bölüm, {sum(len(b) for _, b in chs)//1000}K')
poems = ['Ona (Hamza Hakimzoda Niyoziy)', 'To‘g‘ri so‘zla', 'O‘qi', 'Kitob', 'Ilm ista', 'Maktab', 'Ey ko‘ngil', 'Toshbaqa va chiyon',
         'Ayrilmasun', 'Arzimni aytay', 'Bir kelub ketsun', 'Sog‘inub', 'O‘rgulsin quling', 'Bu falak', 'Ramazon',
         'Dardiga darmon istamas', 'Jonlarni jononi Vatan', 'Turkiston muxtoriyatina']
prose = ['Marsiya', 'Yigitlar tovushi', 'Uch karnakka bir puf!', 'Tarjimai hol (Hamza Hakimzoda Niyoziy)']
title = lambda k: re.sub(r' \(Hamza Hakimzoda Niyoziy\)', '', k)
write('hamza-sherlari', [(title(k), clean(D[k])) for k in poems + prose])
p = clean(D['Padarkush'])
parts = re.split(r'\n(?=(?:BIRINChI|IKKINChI|UChINChI|TO‘RTINChI) PARDA)', p)
chs = []
for i, x in enumerate(parts):
    head, _, body = x.partition('\n')
    if i == 0: chs.append(('Muqaddima: qatnashuvchilar', x))
    else: chs.append((head.strip().capitalize().replace('chi parda', 'chi parda'), body))
write('padarkush', chs)
