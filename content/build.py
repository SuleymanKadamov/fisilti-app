# Çevirilerden SQL üretir: her dil için baştan itibaren çevrilmiş bölümler eklenir
import os, json
ID='kasagi-ve-diger-hikayeler'
TITLES={'en':'The Curry Comb and Other Stories','uz':'Qashov va boshqa hikoyalar','ar':'المِحَسّة وقصص أخرى','es':'La almohaza y otros cuentos'}
def q(s):
    assert '$kitap$' not in s
    return '$kitap$'+s+'$kitap$'
out=['-- Ömer Seyfettin — Kaşağı ve Diğer Hikâyeler: İngilizce, Özbekçe, Arapça, İspanyolca çeviriler','-- Tekrar çalıştırılabilir. Önce Türkçe dosyası (kasagi-ve-diger-hikayeler.sql) çalıştırılmış olmalı.','begin;']
summary=[]
per={}
for l,t in TITLES.items():
    start=len(out)
    chs=[]
    i=0
    while os.path.exists(f'{l}/{i:02d}.txt'):
        raw=open(f'{l}/{i:02d}.txt').read().strip()
        title,body=raw.split('\n\n',1)
        chs.append((title.strip(),body.strip())); i+=1
    if not chs: continue
    out.append(f"insert into public.editions (book_id, lang, title) values ('{ID}', '{l}', {q(t)}) on conflict (book_id, lang) do update set title = excluded.title;")
    out.append(f"delete from public.chapters where book_id = '{ID}' and lang = '{l}' and idx >= {len(chs)};")
    for idx,(ti,b) in enumerate(chs):
        w=len(b.split())
        out.append(f"insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('{ID}', '{l}', {idx}, {q(ti)}, {q(b)}, {max(20,round(w/2.5))}) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;")
    summary.append(f'{l}:{len(chs)}')
    per[l]=out[start:]
out.append('commit;')
open('kasagi-ceviriler.sql','w').write('\n'.join(out)+'\n')
for l,lines in per.items():
    open(f'kasagi-{l}.sql','w').write('\n'.join(out[:2]+['begin;']+lines+['commit;'])+'\n')
print(' '.join(summary), os.path.getsize('kasagi-ceviriler.sql'))
