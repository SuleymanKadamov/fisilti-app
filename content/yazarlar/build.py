# src/data/authors.ts üretir: kendi yazdığımız biyografiler (bios.py) + Wikidata'dan doğum/ölüm yılı ve
# Wikimedia Commons fotoğrafı (sadece kamu malı / CC lisanslı; lisans ve kaynak sayfası da yazılır).
# Çalıştır: python content/yazarlar/build.py
import json, os, re
here = os.path.dirname(os.path.abspath(__file__))
from bios import A
W = json.load(open(os.path.join(here, 'yazarlar.json'), encoding='utf-8'))
W.update(json.load(open(os.path.join(here, 'yazarlar-ek.json'), encoding='utf-8')))
def year(t):
    if not t: return None
    m = re.match(r'([+-])0*(\d+)-', t); y = int(m.group(2))
    return f'MÖ {y}' if m.group(1) == '-' else str(y)
out = []
for id, x in A.items():
    w = W.get(id, {})
    years = x['years']
    if not years:
        b, d = year(w.get('born')), year(w.get('died'))
        years = f'{b}–{d}' if b and d else (b or '')
    photo = None
    lic = w.get('lic') or ''
    if w.get('thumb') and re.match(r'(Public domain|CC0|CC BY)', lic):
        photo = dict(uri=w['thumb'].split('?')[0], license=lic, credit=re.sub(r'(Unknown author)+', 'Unknown author', w.get('artist') or '').strip()[:80], page=w.get('page'))
    names = {'tr': x['names'].get('tr'), 'en': x['names'].get('en'), 'uz': x['names'].get('uz')}
    base = x['match'][0]
    out.append(dict(id=id, match=x['match'], name={k: v or base for k, v in names.items()}, years=years, bio=x['bio'], photo=photo))
ts = ['// OTOMATİK ÜRETİLDİ: content/yazarlar/build.py — elle düzenleme, oradaki bios.py\'yi değiştirip yeniden çalıştır.',
      '// Biyografiler bizim yazdığımız kısa metinler; fotoğraflar Wikimedia Commons\'tan (lisans ve kaynak sayfasıyla).',
      'export type Author = {',
      '  id: string;',
      '  /** kitapların "author" alanında bu yazarı gösteren yazımlar */',
      '  match: string[];',
      "  name: Record<'tr' | 'en' | 'uz', string>;",
      '  years: string;',
      "  bio: Record<'tr' | 'en' | 'uz', string>;",
      '  photo: { uri: string; license: string; credit: string; page?: string } | null;',
      '};',
      '',
      'export const AUTHORS: Author[] = ' + json.dumps(out, ensure_ascii=False, indent=1) + ';', '']
# fotoğraflar uygulamanın içinde (assets/authors/<id>.jpg, 240x240): internetsiz de görünür
adir = os.path.join(here, '..', '..', 'assets', 'authors')
have = sorted(f[:-4] for f in os.listdir(adir) if f.endswith('.jpg')) if os.path.isdir(adir) else []
ts[0:0] = ["import type { ImageSourcePropType } from 'react-native';", '']
ts += ['/** Uygulamayla gelen yazar fotoğrafları (assets/authors) */',
       'export const AUTHOR_PHOTOS: Record<string, ImageSourcePropType> = {']
ts += [f"  '{i}': require('../../assets/authors/{i}.jpg')," for i in have if any(o['id'] == i and o['photo'] for o in out)]
ts += ['};', '']
open(os.path.join(here, '..', '..', 'src', 'data', 'authorList.ts'), 'w', encoding='utf-8').write('\n'.join(ts))
print(len(out), 'yazar;', sum(1 for o in out if o['photo']), 'fotoğraflı')
print('fotoğrafsız:', [o['id'] for o in out if not o['photo']])
