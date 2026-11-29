# Vikikaynak metinlerini bölümlere ayırır -> <kitap>/NN.txt (ilk satır başlık)
import json, re, os, sys
D=sys.argv[1]
tr=json.load(open(D+'kitaplar-tr.json')); uz=json.load(open(D+'kitaplar-uz.json'))
CUT=['Kaynak:', 'Telif durumu', 'Bu eser, kültürel', 'Kaynakça', 'This work is', 'Bu eser ']
def clean(t):
    t=t.replace('\xad','').replace(' ',' ').replace('\xa0',' ').replace('\r','')
    for c in CUT:
        i=t.find(c)
        if i>0 and i>len(t)*0.5: t=t[:i]
    t=re.sub(r'\s*\(-[^()]{0,25}fiil\s*\)','',t)
    lines=[re.sub(r'[ \t]+',' ',l).strip() for l in t.split('\n')]
    lines=[l for l in lines if l not in ('±','*','* * *') or l=='*']
    lines=[l for l in lines if l and not l.startswith('↑')]
    for j,l in enumerate(lines):
        if l.startswith(('Kaynak:','Telif durumu','Kaynakça')): lines=lines[:j]; break
    lines=[l for l in lines if 'Vikikaynak' not in l and 'Wikisource' not in l and not l.startswith('Eğer yardım etmek isterseniz')]
    return '\n\n'.join(lines)
def write(book, chs):
    os.makedirs(book, exist_ok=True)
    for f in os.listdir(book): os.remove(os.path.join(book,f))
    for i,(ti,b) in enumerate(chs):
        open(f'{book}/{i:02d}.txt','w').write(ti.strip()+'\n\n'+b.strip()+'\n')
    print(book, len(chs), sum(len(b) for _,b in chs), min(len(b) for _,b in chs), max(len(b) for _,b in chs))
def split(body, target, label):
    paras=body.split('\n\n'); out=[]; cur=[]
    n=0
    for p in paras:
        cur.append(p); n+=len(p)
        if n>=target and (p.endswith(('.', '!', '?', '…', '..."', '"', '”'))):
            out.append('\n\n'.join(cur)); cur=[]; n=0
    if cur:
        if out and n<target*0.35: out[-1]+= '\n\n'+'\n\n'.join(cur)
        else: out.append('\n\n'.join(cur))
    return [(label(i+1),b) for i,b in enumerate(out)]
# Kürk Mantolu Madonna
k=clean(tr['kmm']); i=k.find('Simdiye kadar'); k='Şimdiye kadar'+k[i+len('Simdiye kadar'):]
write('kurk-mantolu-madonna', split(k, 20000, lambda n: f'{n}. Bölüm'))
# Ömer Seyfettin 2. kitap: hikâyeler alfabetik yerine okunurluk için uzunluk karışık; Bomba başta
os_=tr['__os']; order=['Bomba']+[t for t in sorted(os_, key=lambda s: s.lower().replace('ç','c~').replace('ı','i~').replace('ö','o~').replace('ş','s~').replace('ü','u~').replace('i̇','i')) if t!='Bomba']
chs=[]
for t in order:
    if 'kaynak belgesi bilinmemektedir' in os_[t] or 'telif bilgisi belirsiz' in os_[t]: print('ATLANDI', t); continue
    b=clean(os_[t]); title=re.sub(r'\s*\((hikâye)\)$','',t)
    first=b.split('\n\n')[0]
    nz=lambda x: x.strip().replace('İ','I').replace('ı','i').upper()
    if nz(first)==nz(title): b=b[len(first):].strip()
    chs.append((title,b))
write('bomba-ve-diger-hikayeler', chs)
# O'tkan kunlar
T=["Otabek Yusufbek Hoji o‘g‘li","Xon qizig‘a loyiq bir yigit","Bek oshiq","Marg‘ilon havosi yoqmadi","Kiroyi kuyaving shundog‘ bo‘lsa","Toshkand ustida qonliq bulutlar","Majburiyat","Qutlug‘ bo‘lsin","Qarshilash","To‘y, qizlar majlisi","Kutilmagan baxt","Chaqimchiliq","Qamoq","Najot istab Toshkandga","Toshkand qamalda","Azizbek","Yusufbek hoji","Jar","Hukmnoma","Istiqlol dardi","Inqilob","Bir g‘aribi beshora","Musulmonqul","Ota-ona orzusi","Unutmaysizmi?..","Qovoq devonaning belbog‘i","Jodugar hindi","Xiyonat","Isitma orasida","Quvlanish","Baxt va baxtsizlik","Unutolmasa nima qilsin","Bizda kim ko‘p yig‘laydir","«Navo» kuyi","Jonso‘z bir xabar va qo‘rqunch bir kecha","Kelib qaramag‘an baxt","Raqib izidan","Dushanba kun kechasi","O‘zni tanitish","Xayrixon qotil","Musulmonqul istibdodiga xotima","Qorong‘i kunlar","Qipchoqqa qirg‘in","Oy etak bilan yopilmas","Maktub","O‘zbek oyim — og‘ma Zaynabning dardi","Qudalarni kutib olish","Zimnan adovat","Hoji etak silkkan","Hasanalining hiylasi","Kumushning so‘z o‘yuni","Kundash — kundashdir","Eson bo‘saq ko‘risharmiz","Xushro‘ybibi va Zaynab","Esini kirgizdi","Oy-kuni yaqin edi","Xotima"]
ok=uz['ok']; chs=[]
b=clean(ok["O'tkan kunlar/Yozg'uchidan"]); b=re.sub(r'^Yozg‘uchidan\s*','',b); chs.append(("Yozg‘uchidan",b))
for i,t in enumerate(T):
    chs.append((f"{i+1}. {t}", clean(ok[f"O'tkan kunlar/{i+1:02d}"])))
write('otkan-kunlar', chs)
kk=uz['kk']; write('kecha-va-kunduz', [(f"{i}-bob", clean(kk[f"Kecha va kunduz/{i:02d}"])) for i in range(1,21)])
