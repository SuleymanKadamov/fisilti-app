-- Yeni kitaplar: 3 Türkçe + 3 Özbekçe kitap (hepsi kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/1 — dosyaları SIRAYLA çalıştır. Bu dosyada: dede-korkut, turk-sazi, tanzimat-siirleri, cholpon-hikoyalari, baxtsiz-kuyov, jadid-hikoyalari
begin;
-- dede-korkut (13 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('dede-korkut', $kitap$Anonim (Dede Korkut)$kitap$, array['klasik', 'tarih']::text[], '#4A3A1E', '#F6EEDC', null, $kitap${"tr": "Oğuzların destansı hikâyeleri: Dirse Han Oğlu Boğaç Han, Bamsı Beyrek, Deli Dumrul, Tepegöz ve diğerleri. Giriş ve on iki boy, Dresden nüshasının özgün dilinden; 'Hanım hey' diye başlayan ozan anlatısıyla.", "en": "The epic tales of the Oghuz Turks: Bamsı Beyrek, Deli Dumrul, Basat and the Cyclops Tepegöz and more. The prologue and twelve tales in the original language of the Dresden manuscript.", "uz": "O‘g‘uzlarning dostonlari: Bamsi Bayrak, Deli Do‘mrul, Tepako‘z va boshqalar. Kirish va o‘n ikki hikoya, Drezden qo‘lyozmasining asl tilida."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('dede-korkut', 'tr', $kitap$Dede Korkut Kitabı$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'dede-korkut' and lang = 'tr' and idx >= 13;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 0, $kitap$Giriş$kitap$, $kitap$Bismillâhi'r-rahmani'r-rahîm ve bihi nesta'in
Resul aleyhisselam zamanına yakın bayat boyından korkut ata
dirler bir er kopdı oguzun ol kişi tamam bilincisiydi ne der ise
olur ıdı. gâyibden dürlü haber söyler idi hak teala anun gönline
ilham eder idi korkut ata ayıtdı ahır zamanda hanlık gerü
kayıya dege kimsene ellerinden almaya. ahır zaman olup kıyamet
kopınca bu dedügi osman neslidür. işde sürilip gedeyorır
ve dahi neçe buna benzer söz söyledi. korkut ata oguz kavmınun
müşkilini hallederdi. her ne iş olsa korkut ataya
tanışmayınca işlemezler idi her ne ki buyursa kabul ederler idi
sözin tutup tamam ederler idi dede korkut söylemiş.
allah allah demeyince işler onmaz kadir tañrı vermeyince er bayımaz.
ezelden yazılmasa. kul başına kaza gelmez. ecel va'de ermeyince

kimsene ölmez. ölen adam dirilmez çıhan can gerü gelmez bir yigidün
kara tag yumrusınca malı olsa yıgar direr. taleb eyler nasibinden
artugın yiyebilmez. Öleşüben sular taşsa deñiz tolmaz. Tekebbürlik
eyleyeni Tañrı sevmez. göñlin yüce tutan erde devlet olmaz.
Yâd oglın saklamagla ogul olmaz. böyüyene salur geder
gördüm dimez. Kül depecük olamaz kara eşek başına uyan
ursan katır olmaz. karavaşa ton giyürsen kadın olmaz.
yapa yapa karlar karlar yagsa yaza kalmaz.
yapagulu gökçe çemen güz
kalmaz eski panbuk bez olmaz. karı düşman dost olmaz.
kazaguca binmeyince yol alınmaz. kara pûlâd üz kılıcı çalmayınca
karîm dönmez. er malına kıymayınca. adı çıkmaz kız anadan görmeyince
ögüt almaz. ogul atadan görmeyince sofra çekmez. ogul
atanıñ sirridür iki gözünü­ñ biridir. Devletlü ogul

kopsa ocağınuñ gözidür ogul dahı neylesün baba ölüp
mal kalmasa baba malından ne fâyide başda devlet olmasa devlet
süz şerrinden allah saklasun hanum sizi dede korkut bir dahı soylamış:
Sarp yörir-iken kazılık ata
nâmerd yiğit yine bilmez
Binince binmese yeg
Çalup keser üz kılıcı
muhannatlar çalınca çalsa yeg
Konugı gelmeyen kara evler yıkısa yeg
At yemeyen acı otlar
bitmese yeg
'âdem içmez acı sular
sızınca sızmasa yeg
ata adını yöritmeyen hoyrad ogul
ata belinden enince enmese yeg
ana rahmine düşince togmasa yeg
ata adın yöridende devletlü ogul yeg
yalan söz bu dünyede
olunca olmasa yeg
gerçeklerüñ üç otuz on yaşını toldursa yeg
on otuz on yaşuñuz tolsun
hak size yaman getürmesün
devletüñüz

pâyende olsun hânum hey dede korkut bir dahı soylamış hânum ne soylamış
getdükde yerüñ otlakların geyik bilür.
geñez yerler çemenlerin kulan bilür.
ayru ayru yollar izin deve bilür.
Yedi dere kohuların dilkü bilür.
Dünle kedvân göçdügin torgay bilür.
Ogul kimden oldugın ana bilür.
Erüñ agızın yeynisin at bilür.
Agır yükler zahmın katır bilür.
Ne yerde sırılar varısa çeken bilür.
Gafil başuñ agrısın beyni bilür.
Kolça kopuz götürüp elden ele begden bege ozan gezer.
Er cömerdin er nâkesin ozan bilür.
İleyüñüzde çalup eyden ozan olsun.
Azup gelen kazayı tañrı savsun.
Hânum hey
dede korkut gene soylamış: görelüm hânum ne soylamış
Agız açup öger olsam
üstünüzde tañrı görkli.
Tañrı dostı dîn serveri.
Muhammed görkli.
Muhammedüñ sag yanında namâz kılan.
Ebû bekr-i sıddık görkli

agız açup olsam
âhır sıpara başıdur amme görkli
hecesinleyin düz okınsa yâsîn görkli.
Kılıc çaldı dîn açdı
şâh-ı merdân 'âli görkli.
'Âlinüñ ogulları peygamber nevâleleri
kerbelâ yazısında yezîdîler elinde şehîd oldı
hasanıla hüseyin iki kardaş bile görkli
yazılup düzilüp gökden endi
tañrı 'ilmi kur'ân görkli.
Ol kur'ânı yazdı düzdi
'ulemâlar ögrenince güydi bahdı
'âlimler serveri 'affân oglı 'osman görkli
alçak yerde yapılupdur
tañrı evi mekke görkli
ol mekkeye sag varsa esen gelse
sıdkı bütün hâcî görkli.
Sagış güninde ayne görkli
ayne güni okuyanda kutbe görkli.
Kulak urup diñleyende ümmet görkli.
Minârede bañlayandan fakı görkli
dizin başup oturanda helâl görkli
dulumından agarsa baba görkli
ag südin toya emzürse ana görkli.
Yanaşup

yola girende kara bugur görkli
sevgili kardaş görkli
yañal ala ev yanında dikilse gerdek görkli
uzunca tenefî görkli
ogul görkli
kamusına beñzemedi
cümle 'âlemleri yaradan allaâh tañrı görkli
ol ögdügüm yüce tañrı
dost oluban meded ersün
hânum hey
ozan eydür karılar dört dürlüdür
birisi solduran sopdur
birisi tolduran topdur
birisi evüñ tayagıdur
birisi nece söyleriseñ bayagıdur
ozan evüñ tayagı
oldur ki yazıdan yabandan eve bir konuk gelse er âdam evde olsa ol anı yedürür içürür agırlar 'âzizler gönderür ol 'âyişe fâtıma soyıdur hânum anuñ bebekleri bitsün ocaguña buncılayın 'avrat gelsün
Geldük ol kim solduran sopdur sabadanca yerinden örü turur elin yüzin yumadın tokuz bazlamaç ilen bir güvlek yogurd gözler toyuınca tıka basa yer elin bögrine

urur. Eydür bu evi harâb olası ere varaldan berü dahı karnum toymadı. Yüzüm gülmedi ayagum pasmak yüzüm yaşmak görmedi der ah n'olayıdı bu öleyidi birine dahı varayıdum umarumdan yahşı uyar olayıdı der. Anuñ gibi nüñ hânum bebekleri bitmesün ocagına buncılayın 'avrat gelmesün
geldük. Ol kim tolduran topdur depdeninçe yerinden örtü turdı elin yüzin yumadın obanuñ ol ucından bu ucına ol ucına çapışturdı. Kov kovladı diñ diñledi. Öyledence gezdi öyleden soñra evine geldi. Kim ogrı köpek yige tana evini birbirine katmış. Tavuk kümesine sıgır tamına dönmiş konşılarına çagırır ki kız zeliha zübeyde. Ürüveyde cân kız cân. Paşa ayna melik kutlu melik ölmege yitmege getmemiş idüm yatacak yerüm gene. Bu harâb

olasıyıdı. N'olayıdı benüm evüme bir lahza bakayıduñuz koñşı hakkı tañrı hakkı deyü söyler. Bunun gibinüñ hânum bebekleri bitmesün ocaguña bunuñ gibi 'avrat gelmesün.

Geldük ol kim nece söyleriseñ bayagıdur evüne yazıdan yabanddan bir udlu konuk gelse er âdam evde olsa aña dese ki tur etmek getür yeyelüm bu da yesün dese bişmiş etmegüñ bakası olmaz. Yemek gerekdür 'avrat eydür n'eyleyeyim. Bu yıkılacak evde un yok. Elek yok eve degirmeninden gelmedi. Der ne gelür ise benüm sagrıma gelsün. Deyü elin götine urur yönin añaru sagrısın erine dönderür böñ söyleriseñ birisini koymaz. Erüñ sözini kulagına koymaz ol nûh peygâmberin eşegi aslıdur. Andan dahı sizi hânum allâh saklasun. Ocaguñuza buncılayın 'avrat gelmesün.$kitap$, 521) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 1, $kitap$Dirse Han Oğlu Boğaç Han$kitap$, $kitap$hânım hey
Bir gün Kamgan oglı cân bayındır yerinden turmuş ıdı. Şâmî günlügi yeryüzine dikdürmiş idi. Ala sayvanı gökyüzine eşenmiş idi biñ yerde. İpek hâlîçası döşenmiş idi
Hânlar hânı hân bayındır. Yılda bir kerre toy edüp oguz beglerin konuklarıdı gene toy edüp atdan aygırdan. Deveden bugra koyundan koç kırdurmış ıdı bir yere ag otag bir yere kızıl otag bir yere kara otag kurdurmış ıdı kimüñ ki oglı kızı yok kara otaga konduruñ kara keçe altına döşeñ kara koyun yahnısından öñine getürüñ. Yerse yesün yemez ise tursun getsün demiş idi. Oglı olanı ag otaga kızı. Olanı kızıl otaga konduruñ oglı kızı olmayanı allâh ta'âlâ kargayupdur. Biz dahı kargaruz bellü bilsin demiş idi.
Oguz begleri birin gelüp. Yıgnak

olmaga başladı. Meger dirse hân derler idi bir begüñ oglı kızı yog idi. soylamış: görelim hânum ne soylamış

salkum salkum tañ yelleri esdüginde
sakallu bozaç torgay sayr adukda
sakalı uzun tât eri bañladukda
bedevî atlar issini görüp 'okradukda
aklı karalı seçen çagda
gögsi güzel kaba taglara gün degende
beg yigitler cılasunlar. Birbirine kuyulan çagda

alar sabâh dirse hân kalkubanı yerinden örü turup kırk yigidin boyına alup bayındır hânuñ sohbetine gelür idi bayındır hânuñ yigitleri dirse hânı karşuladılar getürüp kara otaga kondurdular kara keçe altına döşediler kara koyun yahnısından öniñe getürdiler bayındır hândan buyruk böyledür hânum dediler derüse han eydür bayındır hân benüm ne egsükligüm gördi kılıcumdanmı gördi soframdanmı gördi benden alçak kişileri ag otaga kızıl otaga kondurdı benüm suçum ne oldı kim kara otaga kondurdı dedi eyitdiler hânum bugün bayındır hândan bulruk şöyledür kim oglı kızı olmayanı tañrı ta'âla kargayupdur biz dahı kargaruz demişdür dediler dirse hân yerinden örü turdı eydür kalkubanı yigitlerüm yerüñüzden örü turuñ bu karâyıp baña yâ bendendür yâ hâtunndandur dedi

dirse hân evine geldi çagırup hâtunına soylar görelim hânum ne soylar soylama eydür

berü gelgil başum bahtı evüm tahtı
evden çıkup yöriyende selvi boylum
topugında sarmasanda kara saçlum
kurlu yaya beñzer çatma kaşlum
koşa bâdem sıgmayan tar agızlum
güz almasına beñzer al yañaklum
kadınum diregüm dölegüm

görürmisin neler oldı kalkubanı hân bayındır yerinden turmış bir yere ag otağ bir yere kızıl otag bir yere kara otag dikdürmiş ogulları ag otaga kızluyı kızıl otaga oglı kızı olmayanı kara otaga konduruñ kara keçe altına döşeñ kara koyun yahnısından öñine getürüñ yer ise yesün yemez ise tursun getsün anın kim oglı kızı olmaya tañrı ta'âlâ anı kargayupdur biz dahı kangaruz demiş gelübeni karşuladılar kara otaga kondurdılar kara keçe altuma döşediler kara koyun yahnısından öñüme getürdiler 'oglı kızı olmayanı tañrı ta'âlâ kargayupdur biz dahı kar'azar bellü bilgil dediler sendenmi dür bendenmidür tañrı ta'âlâ bize bir yatman ogul vermez nedendür dedi soyladı soylama eydür

hân kızı yerümden turayınmı
yakañıla bogazuñdan tutubanı
kaba ökçem altına salayınmı
kara pulat üz kılıcum elüme alayınmı
öz gevdeñden başuñı keseyinmi
cân tatlusın saña bildüreyinmi
alca kanuñ yeryüzine dökeyinmi
hân

kızı sebebini nedür degil maña
katı kazab ederem şimdi saña

dedi dirse hânun hâtûnı soylamış görelüm ne soylamış eydür

hây dirse hân baña kazab etme
incinüp acı sözler söyleme
yerüñden örü turgıl
ala çadıruñ yeryüzine dikdürgil
atdan aygırdan deveden bugra koyundan koç öldürgil
iç oguzuñ taş oguzuñ beglerin üstüñe yıgnak etgil
aç görsen toyurgıl
yalıncak görseñ tonatgıl
borcluyı borcından kurtargıl
depe gibi et yıg
göl gibi kımız sagdur
ulı toy eyle hâcet dile
Ola kim bir agzı du'âlınuñ alkışıyıla tañrı bize bir yatman 'ayâl vere

dedi dirse hân dişi ehlinüñ söziyile ulu toy eyledi hâcet diledi atdan aygırdan deveden bugra koyundan koç kırdurdı iç oguz taş oguz beglerin üstine yıgnak etdi aç görse toyurdı yalıñ görse tonatdı borcluyı borcından kurtardı depe gibi et yıgdı göl gibi kımız sagdurdı el götürdiler hâcet dilediler bir agzı du'âlınuñ alkışıyıla allâh ta'âlâ bir 'ayâl verdi hâtûnı hâmile oldı bir neçe müddetden soñra bir oglan togurdı oglancugını dâyelere verdi saklatdı

at ayagı külüg ozan dili çevük olur eyegülü ulalur kapurgalı böyür oglan on beş yaşına girdi oglanuñ babası bayındır hânuñ ordusına karışdı meger hânum bayındır hânuñ bir bogası var ıdı bir dâhı bugrası var ıdı ol boga katı taşa boynuz ursa un gibi ögidür idi bir yazın bir güzin bogayıla bugrayı savaşdururlar ıdı bayındır hân kalın oguz begleriyile temâşâya bakar ıdı teferrüc eder idi meger sultânum gene yazın bogayı sarâydan çıkardılar üç kişi sag yanından üç kişi sol yanından demür zencîr ile bogayı tutmışları dı gelüp meydân ortasında koyu verdiler

Meger sultânum dirse hânuñ oglancugı üç dahı ordı uşagı meydânda aşuk oynarlar ıdı bogayı koyu verdiler oglancuklara kaç dediler ol üç oglan kaçdı dirse hânuñ oglancugı kaçmadı ag meydânıñ ortasında bakdı turdı boga dahı oglana sürdi geldi diledi ki oglanı helâk kılayıdı oglan yumugıyıla boganuñ alnına kıya tutup çaldı boga götin götin getdi boga oglana sürdi gerü geldi oglan yene boganuñ alnına yumrugıyıla katı urdı oglan bu katla boganuñ alnına yumrugını tayadı sürdi meydânuñ başına çıkardı bogayıla oglan bir hamle çigişdiler iki talusınuñ üstine boganuñ turdı ne oglan yeñer ne boga yeñer oglan fikr eyledi, eydür bir tama direk ururlar ol tama tayak olur ben bunuñ alnına neye tayak olurın tururın dedi oglan boganuñ alnından yumrugın gederdi yolından savıldı boga ayag üstine turamadı düşdi depesinüñ üstine yıklıdı oglan bıçagına el urdı boganuñ başını kesdi

oguz begleri gelüp oglan üstine yıgnak oldılar tahsîn dediler dedem korkut gelsün bu oglana ad kosun böylesince alup babasına varsun babasından oglana beglik istesün taht alversin dediler çagırdılar dedem korkut gelür oldı oglanı alup babasına vardı dede korkut oglanuñ babasına soylamış görelüm hânum ne soylamış eydür

hey dirse hân oglana beglik vergil
taht vergil erdemlidür
boynı uzun bedevî at vergil
biner olsun

hünerlidür
agayıldan tümen koyun vergil bu oglana
şişlik olsun erdemlidür
kaytabandan kızıl deve vergil bu oglana
yüklet olsun hünerlidür
altun başlu ban ev vergil bu oglana
gölge olsun erdemlidür
çigin kuşlı cübbe ton vergil bu oglana
geyer olsun hünerlidür

Bayındır Hânuñ ag meydânında bu oglan ceng etmişdür bir boga öldürmiş senüñ ogluñ adı bogaç olsun adını ben verdüm yaşını allah versün dedi

Dirse hân oglana beglik verdi taht verdi oglan tahta çıkdı babasınuñ kırk yigidin añmaz oldı ol kırk yigit hased eylediler birbirine söylediler gelüñ oglanı babasına kovlayalum ola kim öldüre gene bizüm 'izzetümüz hürmetümüz aluñ babası yanında hoş ola artuk ola dediler vardı bu kırk yigidüñ yigirmisi bir yaña yigirmisi dahı bir yaña oldı evvel yigirmisi vardı dirse hâna bu haberi getürdi eydür görürmisin dirse hân neler oldı yarımasun yarçımasun senüñ ogluñ kür kopdı erçel kopdı kırk yigidin boyına aldı kalın oguzuñ üstine yöriyiş etdi ne yerde güzel kopdıyısa çeküp aldı ag sakallu kocanuñ ağzın sögdi ag bürçeklü karınuñ südin tartdı akan turı sulardan haber geçe arkurı yatan ala tagdan haber aşa hânlar hânı bayındır haber vara dirse hânuñ oglı bölye bid'at işlemiş deyeler gezdügüñden öldügüñ yeg ola bayındır hân seni çagıra saña katı kazâb eyleye böyle ogul senüñ neñe gerek böyle ogul olmakdan olmamak yegdür öldürseñe dediler

Dirse hân varuñ getürüñ öldüreyim dedi böyle degeç hânum ol nâmerdlerüñ yigirmisi dahı çıka geldi ve bir kov anlar dahı getürdiler eydür kalkubanı dirse hân senüñ ogluñ yerinden örü turdı gögsi güzel kaba taga ava çıkdı sen var iken av avladı kuş kuşladı anasınuñ yanına alup geldi al şarâbuñ itisinden aldı indi anasıyıla sohbet eyledi atasına kasd eyledi senüñ ogluñ kür kopdı ercel kopdı arkurı yatan ala tagdan haber vara dirse hânuñ oglı böyle bid'at eylemiş deyeler seni çagırdılar bayındır hânuñ katında saña kazab ola böyle ogul neñe gerek öldürseñe dediler

dirse hân eydür varuñ getürüñ öldüreyim böyle ogul maña gerekmez dedi dirse hânuñ nökerleri eydür biz senüñ ogluñı nece getürelüm senüñ ogluñ bizüm sörümüz almaz bizüm sözümüz ile gelmez kalkubanı yerüñden örü turgıl yigitlerüñ uhşagıl boyuna algıl ogluña ugragıl yanuña alup ava çıkgıl kuş uçurup av avlayup ogluñı ohlayup öldüre görgil eger böyle öldürmez iseñ bir dürlü dahı öldürimezsin bellü bilgil dediler soylama

salkum salku tañ yelleri esdüginde
sakallu bozaç torgay sayradukda
bedevî atlar issin görüp 'okradukda
sakalı uzun tât eri bañladukda
aklı karalı seçilin çagda
kalın oguzuñ teglini kızı bezenen çagda
gögsi güzel kaba taglarda gün degende
beg yigitler cılasunlar birbirine kuyulan çagda

alar sabâh dirse hân yerinden örü turdı oglancugın yanına alup kırk yigidin boyına saldı ava çıkdı av aladılar kuş kuşladılar ol kırk nâmerdüñ birkaçı oglanuñ yanına geldi eydür babañ dedi geyikleri kovsun getürsün benüm öñümde depelesün oglumuñ at segirdişin kılıç salışın ok atışın göreyim sevüneyim kıvanayım güveneyim dedi dediler oglandur he bilsün geyigi kovar ıdı getür idi babasınuñ öñinde siñirler idi babam at segirdiyüme baksun kıvansun oh atışuma baksun güvensin kılıç çalışuma baksun sevünsün ol kırk nâmerdler eydürler se hân görürmisin oglanı yazıda yabanda geyigi kovar senüñ öñüñe getürür geyige atar iken okıla seni urur öldürür ogluñ seni öldürmedin sen ogluñı öldüri gözüñle dediler oglan geyigi kovar iken babasınuñ öñinden gelüp geder idi dirse hân korkut siñirli katı yayın eline aldı üzengüye kalkup katı çekdi uz attı çıkdı oglanı iki talusınuñ arasında urup çıkdı yıkdı oc tokındı alca kanı şorladı koynı toldı bedevî atınuñ koynun kucakladı yere düşdi dirse hân istedi kim oglancugınuñ üstine gürleyüb düşeyidi ol kırk nâmerd komadı atınuñ cılavısın dönderdi ordusuna gelür oldı

dirse hânuñ hâtunı oglancugumun ilk avıdır deyü atdan aygırdan deveden bugra koyundan koç kırdurdı kanlu oguz beglerin komılıyayım dedi yumurlanup yerinden örü turdı kırk ince kızı boyına aldı dirse hâna karşu vardı kapak kaldurdı dirse hânuñ yüzine bakdı sagılan solına göz gözdürdi oglancugını görmedi kara bagrı sarsıldı dom yüregi oynadı kara kıyma gözeri kan yaş toldı çagırup dirse hâna soylar görelüm hânum ne soylar

berü

<poem>

gelgil başum bahtı evüm tahtı hân babamuñ güyegüsi kadın anamuñ sevgüsi atam anam verdügi göz açuban gördügüm göñül verüp sevdügüm a dirse hân kalkubanı yerinden örü turduñ yelisi kara kazılık atuñ butun bindüñ gögsi güzel kaba taga

ava çıkduñ

iki varduñ bir gelürsin yavrım kanı karañu dünde buldugum ogul kanı çıksun benim göz gözüm a dirse hân yaman segrür kesilsün oglan emen süd tamarum yaman sızlar saru yılan sokmadın agca tenüm kalkup şişer yalıñuzca ogul görinmez bagrum yanar kur kuru çaylara sucu saldım kara tonlı derveşlere nezirler verdüm aç görsem toyurdum yalıncak görsem tonatdum depe gibi et yıgdum göl gibi kımız sagurdum dilek ile bir ogul gücile buldum

yalñuz

ogul haberin a dirse hân
degil maña
karşu yatan al tagdan bir ogul uçurdıñ ısa
degil maña
kamın akan yügrük sudan bir ogul akıtdun ısa
degil maña
aslan ıla kaplana bir ogul yedürdüñ ise
degil maña
kara tonlu azgın dînlü kafirlere bir ogul aldurduñ ısa
degil maña
hân babamuñ katına ben varayım
agız hazîne bol leşker alayın
azgun dînlü kâfire ben varayım
yaralanup kazılık atumdan enmeyince
yeñüm ile alca kanum silmeyince
kol bud olup yer üstine düşmeyince
yalıñuz ogul yollarından dönmeyeyim
yalıñuz ogul haberin a dirse hân degil maña
kara başına kurbân olsun bugün saña

dedi zârılık eyledi agladı böyle degeç dirse hân hâtûnına cevab vermedi ol kırk nâmerd karşu geli eydür ogluñ sagdur esendür avdadur bugün yarın kanda ise gelür korkma kayurma beg sarhoşdur cevâb veremez dediler dirse hânuñ hâtûnuñ kayıtdı gerü döndi

katlanmadı kırk ince kızı boyına aldı bedevî ata binüp oglancugın isteyü getdi kışda yazda karı buzı erimeyen kazılık tagına geldi çıkdı alçakdan yüce yerlere çapup çıkdı baksa görse bir derenüñ içine karga kuzgun ener çıkar konar kalkar bedevî atın ökçeledi ol tarafa yöridi

meger sultânum oglan ol arada yıkılmış ıdı karga kuzgun kan görüp oglanuñ üstine konmak ister idi oglanuñ iki kelbcügezi var ıdı kargayı kuzgunı kovar ıdı kondurmaz ıdı oglan anda yıkıldukda boz atlu hızır oglana hâzır oldı üç katla yarasın eliyile sıgadı saña bu yaradan korhma oglan ölüm yokdur tag çiçegi anañ südiyile senüñ yaraña melhemdür dedi gayib oldı

oglanuñ anası oglanuñ üstine çapup çıka geldi baksa görse oglancugı alca kana bulaşmış yatur çagırduban oglancugına soylar görelüm hânum ne soylar eydür

kara kıyma gözlerüñ uyhu almış
açgıl ahı
on ikince süñücügüñ uzun olmış
yagşur ahı
tañrı veren tatlu cânuñ seyrânda imiş
endi dahı
öz gözüñde cânuñ var ısa ogul der
haber maña
kara başum kurbân olsun
ogul saña
nagazlık tagı akar senün sularıñ
akar gibi akmaz olsun
biter senüñ geyiklerüñ kazılık tagı
kaçar iken kaçmaz olsun taşa dönsün
ne bileyin ogul
arslandanmı oldı yoh ise kaplandanmı oldı
bu kazâlar saña nereden geldi
ol gevdeñde cânuñ var ısa ogul
haber maña
kara başum kurbân olsun
ogul saña
agız

dilden birkaç kelime
haber maña

dedi böyle degç oglanuñ kulagına ses tokındı başın kaldurdı yalabıdak gözin açdı anasınuñ yüzine bakdı soylamış görelüm hânum ne soylamış eydür

berü gelgil ag südin emdügim kadınım ana
ag bürçeklü 'izzetlü cânum ana
akarıda kargamagıl
kazılık tagınuñ günâhı yokdur
biterlide otlarına kargamagıl
kazılık tagınuñ suçı yokdur
kaçar geyiklerine kargamagıl
kazılık tagınuñ günâhı yokdur
arslan ıla kaplanına kargamagıl
kazılık tagınuñ suçı yokdur

kargar ısañ babama karga bu suç bu günâh babamdandur dedi oglan yene eydür ana aglamagıl maña bu yaradan ölüm yokdur korhmagıl boz atlu hızır maña geldi üç kerre yaramı sıgadı bu yaradan saña ölüm yokdur tag çiçegi anañ südi saña merhemdür dedi böyle degeç kırk ince kız yayıldılar tag çiçegi devşirdiler oglanuñ anası emcegin bir sıkdı südi gelmedi iki sıkdı südi gelmedi üçüncide gendüye darb eyledi kanı toldı sıkdı süd ile kan karışuk geldi tag çiçegiyile südi oglanuñ yarasına urdılar oglanı ata bindürdiler alubanı ordusına getdiler oglanı hekimlere ısmarlayup dirse hândan sakladılar

at ayagı külüg ozan dili çevük olur hânum oglanuñ kırk günde yarası oñaldı sapasag oldı oglan ata biner kılıç kuşanur oldı av avlar kuş kuşlar oldı dirse hânuñ haberi yok oglancugın öldi bilür

ol kırk nâmerdler bunı tuydılar ne eyleyelüm deyü tanışdılar dirse hân eger oglancugın görür ise arturmaz bizi hep kırar dediler gelüñ dirse hânı tutalım ag ellerin ardına bağlayalum kıl sicim ag boynına takalum alubanı kâfir ellerine yönelelüm deyü dirse hân tutdılar ag ellerin ardına bagladılar kıl sicim boynına takdılar ag etinden kan çıkınca dögdiler dirse hân yaban bunlar atlu yöridiler alubanı kalın kâfir ellerine yöneldiler dirse hân tutsak oldı geder

dirse hânuñ tutsak oldugından oguz beglerinüñ haberi yok meger sultânum dirse hânuñ hâtûnı bunı tuymış oglancugına karşu varup soylamış görelim hânum ne soylamış eydür

görürmisin ay ogul neler oldı
sarp kayalar oynanmadı yer obrıldı
elde yagı yok iken senüñ babanuñ üstine yagı geldi
ol kırk nâmerd babanuñ yoldaşları babañı tutdılar
ag ellerin ardına bagladılar
kıl sicim ag boynına takdılar
gendüler atlu babañı yabak yöritdiler
alubanı kalın kâfir ellerine yöneldiler hânum ogul kalkubanı yerüñden örtü turgıl
kırk yigidüñ boyuña algıl
babañı ol kırk nâmerdden kurtargıl

yöri ogul babañ saña kıydıyısa sen babaña kıymagıl

dedi oglan anasınuñ sözin sımadı bogaç beg yerinden örü turdı kara pulat üz kılıcın beline kuşandı ag tozluca katı yayını eline aldı altun cıdasın eline aldı bedevî atını tutdurdı butun bindi kırk yigidin boşına aldı babasınuñ ardınca yortup getdi ol nâmerdler dahı bir yerde konmışlarıdı al şarâbuñ itisinden içerleridi bogaç hân çapup yetdi ol kırk nâmerd dahı bunı gördiler eyitdiler gelüñ varalum şol yigidi tutup getürelüm ikisini bir yerde kâfire yetürelüm dediler

Dirse Hân eydür kırk yoldaşum amân tañrının birligine yokdur gûmân menüm elümi şeşûñ kolça kopuzum elüme verüñ ol yigidi döndereyim gerek beni öldürüñ gerek dirgürüñ koyu verüñ dedi elimi şeşdiler kolça kopuzın eline verdiler dirse hân oglancugı idügin bilmedi karşu geldi soylar görelüm hânum ne soylar eydür

boynı uzun bedevî atlar
geder ise menüm geder
senüñ de içinde binidüñ varısa yigit
degil maña
savaşmadın urışmadın alı vereyim
döngil gerü
agayıldan tümen koyun
gederise menüm geder
senüñ de içinde şişliüñ varısa
degil maña
savaşmadın urışmadın alı vereyim
döngil gerü
kaytabandan kızıl deve
geder ise menüm geder
senüñ de içinde yükletüñ varısa
degil maña
savaşmadın urışmadın alı vereyim
döngil gerü
altun başlu ban evler
gederise benüm geder
senüñ de içinde odañ varısa yigit
degil maña
savaşmadın urışmadın alı vereyim
döngil gerü
ag yüzlü ala gözlü gelinler
geder ise menüm geder
senüñ de içinde nişânluñ varısa

yigit
degil maña
savaşmadın urışmadın alı vereyim
döngil gerü
ag sakallu kocalar
gederise menüm geder
senüñ de içinde ag sakallu bañ varısa
degil manã
savaşmadın urışmadın kurtarayım
döngil gerü
menüm içün geldüñ ise
oglancugum öldürmişem
yigit saña yazugı yok
döngil gerü

dedi oglan burada babasına soylamış görelüm hânum ne soylamış

boynı uzun bedevî atlar
gederise senüñ geder
menüm de içinde binidüm var
komagım yok kırk nâmerde
kaytabanda kızıl deve
senüñ geder
menüm de içinde yükletim var
yok kırk nâmerde
ag yüzlü ala gözlü gelin
senüñ gederise
menüm dahı içinde nişânlum var
komagım yok kırk nâmerde
altun başlu ban evler
senüñ gederise
menüm de içimde odam var
komagım yok

kırk nâmerde
ag sakallu kocalar
senüñ gederise
menüm dahı içinde
bir aklı şaşmış biligi yitmiş koca babam var
komagım yok kırk nâmerde

dedi kırk yigidine dülbend saldı el eyledi kırk yiğit bedevî atın oynatdı oglanuñ üzerine yıgnak oldı oglan kırk yigidin boyına aldı at depde ceng ü savaş etdi kiminüñ boynın urdı kimini tutsak eyledi babasını kurtardı kayıtdı gerü döndi dirse hân burada oglancugı sag idügin yene bildi

hânlar hânı oglana beglik verdi taht verdi dedem korkut boyu boyladı soy soyladı bu oguznâmeyi düzdi koşdı böyle dedi

anlar dahı bu dünyâya geldi geçdi
kervân gibi kondu göçdi
anları dahı ecel aldı yer gizledi
fânî dünyâ ye kaldı
kara ölüm geldüginde

geçit versün
saglıgıla sagıçın devletüñ hak artursın
ol ögdügüm yüce tañrı dost olubanı meded ersün

yom vereyin hânum

yerlü kara taglaruñ yıkılmasun
gölgelice kaba agacuñ kesilmesün
kamın akan görkli suyuñ kurımasun
kanadlaruñ uçları kırılmasun
çapariken ag boz atuñ büdremesün
çalışanda kara pulat üz kılıcuñ gedilmesün
dürtişüriken ala gönderüñ ufanmasun
ag bürçekli atañ yeri behişt olsun
ag sakallı babañ yeri uçmag olsun
hak yanduran çırâguñ yana tursun
kâdir tañrı seni nâmerde muhtac eylemesün
hânum hey$kitap$, 1609) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 2, $kitap$Salur Kazan’ın Evinin Yağmalanması$kitap$, $kitap$bir gün ulaş oglı tülü kuşuñ yavrısı beze miskîn umudı amıt suyınuñ aslanı karacuguñ kaplanı koñur atuñ eyesi hân uruzuñ agası bayındır hânuñ güyegesi kalın oguzuñ devleti kalmış yigit arhası

salur kazan yerinden turmuş ıdı toksan başlu ban evlerin kara yerüñ üzerine dikdürmiş idi toksan yerde ala ipek kâlî döşemiş idi seksen yerde bâdyalar kurılmış ıdı altun ayak surâhîler dizilmiş idi tokuz kara gözlü hûb yüzlü saçı ardına örilü gögsi kızıl dügmeli elleri bileginden kınalı barmakları nigârlı mahbûb kâfir kızları kalın oguz beglerine sagrak sürüp içerler idi

içüp içüp ulaş oglı salur kazanuñ alnına şarâbuñ itisi çıkdı kaba diri üzerine çökdi eyitdi ünüm añlañ begler sözüm diñleñ begler yata yata yanumuz agrıdı tura tura belümüz kurıdı yöriyelüm a begler av avlayalum kuş kuşlayalum sıgın geyik yıkalum kaydalum otagumuza düşelim yeyelüm içelüm hoş geçelüm kıyan selcük oglı deli tundar eydür belî hân kazan maslahatdur kara göne oglı kara budag eydür agam kazan maslahatdur anlar eyle degec at agızlı urur koca iki diznüñ üstine çökdi eydür agam kazan sası dînlü gürcistân agzında oturursın orduñ üstine kimi korsın kazan eydür üç yüz yigidilen oglum urur menüm evüm üstine tursun dedi koñur atın çekdürdi butun bindi tepel kaşga aygırına tundar bindi gök bedevîsin tartdurdı kazan begüñ karındaşı kara göne bindi ag bedevîsin çekdürdi bayırndır hânuñ yagısın basan şer şemşe'd-dîn bindi barasaruñ yabyurd hisârından parlayup beyrek boz aygırına bindi koñuz atlu karana keşîş deyen beg yegenek torı aygırına bindi saya varsam dükense olmaz kalın oguz begleri bindi ala taga ala leşker ava çıkdı Kâfirüñ câsûsı câsûsladı vardı kâfirler argunı şökli melike haber verdi yedi biñ kaftanınuñ ardı yırtucutlu yarımından kara saçlu sası dînlü dîn düşmeni alaca atlu kâfir bindi yılgadı dün buçugında kazan begüñ ordusına geldi altun ban evlerin kafirler çapdılar kara beñrez kızı gelini çıgrışdurdılar tavla tavla şehbâz atlarını bindiler katâr katâr kızıl develerini yetdiler agır hazînesini bol akçasını yagmaladılar kırk ince bellü kızıla boy uzun borla hâtun yesîr getdi kazan begüñ karıcuk olmış anası kara deve boynında aşılu getdi eylik koca oglı sarı kulmaş kazan begüñ evi üzerine şehîd oldı

kazunuñ bu işlerden haberi yok kâfir eydür begler kazanuñ tavla tavla şehbâz atlarını binmüşüz altun akçasını yagmalamışuz kırk yigidilen oglı uruzı tutsak etmişüz katâr katâr develerini yetmişüz kırk ince bellü kızılan kazanuñ helâlını tutmışuz bu hayfları biz kazana etmişüz dedi

kâfirin biri eydür kazan begde bir hayfumuz kaldı

sökli melik eydür mere aznavur ne hayfumuz kaldı

kafir eydür kazanuñ kapuum dervendde on biñ koyunı vardur şol koyunları dahı götürsek kazana ulu hayf eder idük dedi

şökli melik eydür altı yüz kâfir varsun koyunı getürsin dedi altı yüz kâfir atlandı koyunuñ üzerine ılgar vardı

gece yatur iken karacuk çoban kara kaygulu vâkı'a gördi vâkı'asından semürdi örü turdı kıyan güci demür güci bi iki kardaşı yanına aldı agıluñ kapusını berkitdi üç yerde depe gibi taş yıgdı ala kollı sapanını eline aldı negâhından karaçuk çobanuñ üzerine altı yüz kâfir kuyıldı kâfir eydür

karanku ahşam olanda kaygulu çoban
karıla yagmur yağanda çakmaklu çoban
südi penîri bol kaymaklu çoban
kazan eydür begüñ dünlügi altun ban evlerini biz yıkmışuz
tavla tavla şehbâz atlarını biz binmişüz
katâr katâr kızıl devesini biz yemişüz
karıçuk anasını biz getirmişüz
agır hazîne bol akçasını biz yagmalamışuz
kaza beñzer kızı gelini biz yesîn etmişüz
kırk yigiddiler kazanuñ oglını biz getürmişiz
kırk ince belli kızıla kazanuñ helâlını biz getürmişüz
bre çoban ıragından yakınından berü gelgil
baş endürüp bagır başgıl
biz kâfire selâm vergil
öldürmeyelüm şökli melike seni eltelüm
saña beglik alı verelüm

çoban eydür

ılakır söyleme mere itüm kâfir
itümile bir yalakda yundum içen

azgun kâfir
altuñdagı alaca atuñ ne ögersin
ala başlu keçümçe gelmez maña
başuñdagı tugılgañı ne ögersin mere kâfir
başumdagı börkümce gelmez maña
altmış tutam gönderüñi ne ögersin murdâr kâfir
kızılcuk degnegümce gelmez maña
kılıcuñı ne ögersin mere kâfir
egri başlu çevgenümce gelmez maña
bilügüñde toksan okuñ ne ögersin mere kâfir
ala kollı sapanumca gelmez maña
ıraguñdan yakınuñdan berü gelgil
yigitlerüñ darbını görgil andan ötgil

dedi bîtekellüf kâfirler at depdiler oh sepdiler erenler evreni karaçuk çoban sapanınuñ ayasına taş kodı atdı birin atanda ikisin üçin yıkdı ikisini atanda üçin dördin yıkdı kâfirlerin gözine korhu düşdi karaçuk çoban kâfirüñ üç yüzini sapan taşıyıla yere bırakdı iki kardaşı oha düşdi şehîd oldı çobanuñ taşı dükendi koyun demez keçi demez sapanınuñ ayasına kor atar kâfiri yıkar kâfirüñ gözi korkdı dünyâ 'âlem kâfirüñ başına karañu oldı eydür yarımasun yarçımasun bu çoban bizüm hepümüz kırar olamı dediler dahı turmayup kaçdılar

çoban şehîd olan kardaşların hakkına kodı kâfirler leşinden bir böyük depe yıgdı çakmak çakup od yakdı dapı kepeneginden korumsı edüp yarasına basdı yoluñ kıyısın alup oturdı agladı sıkladı eydür salur kazan beg kazan ölümisin dirimisin bu işlerden haberüñ yokmıdur dedi

meger hânum ol gece kalın oguzuñ devleti bayındır hânuñ güyegüsi ulaş oglı salur kazan kara kaygulu vâkı'a gördi sermürdi örü turdı eydür bilürmisin karındaşum kara göne düşümde ne görindi kara kaygulu vâ'kıa gördüm yumrugumda talbınan şâhîn menüm kuşumı alur gördüm gökden ıldırım agban evüm üzerine şakır gördüm düm kara pusarık ordumuñ üzerine tökilü gördüm kuduz kurtlar evümi dalar gördüm kara deve eñsemdür karvar gördüm karvar gibi kara saçum uzanur gördüm uzanuban gözümi örter gördüm bilegümden on parmagumı kanda gördüm neçe kim bu düşi gördüm şundan berü 'aklum ussum dere bilmen hânum kardaş menüm bu düşümi yorgıl maña dedi kara göne eydür kara bulut dedügüñ senüñ devletüñdür kar ile yagmur dedügün leşkerüñdür sabaç kaygudur kana karadur kalanısın yora bilmez allâh yorsun dedi böyle degeç kazan eydür

menüm avumı bozma leşkerümi tagıtma ben bugün koñur ata kakaram üç günlik yolı bir günde aluram öyle olmadın yurdum üstine varuram eger sagdur esendür ahşam olmadın gene ben saña gelürem ordum sag esen degül ise başuñuza çâre edüñ men dahı getdüm dedi koñur atın mahmûzladı kazan beg mahmûzladı yola getdi

geli geli yurdınuñ üzerine geldi gördi kim uçarda kuzgun tâzî tolışmış yurında kalmış kazan beg burada yurdılan haberleşmiş görelüm hânum ne haberleşmiş kazan eydür

kavum kamla benüm koma yurdum
kulanıla sıgın geyige koñşı yurdum
seni yagı nereden darımış güzel yurdum
ag ban evüm dikilende yurdı kalmış
karıçuk anam oturdanda yeri kalmış
oglum urur oh atanda puta kalmış
oguz begleri at çapanda meydân kalmış
kara mudbak dikilende ocak kalmış

bu hâlları gördüginde kazanuñ kıyma gözleri kan yaş toldı kan tamarları kaynadı karabagrı sarsıldı koñur atını ökçeledi kâfir geçdügi yola düşdi getdi kazanuñ öñine bir su geldi kazan eydür su hak dîdârın görmişdür ben bu suyıla haberleşeyim dedi görelüm hânum neçe 'haberleşdi mazan eydür

çagnam çagnam kayalardan çıkan şu
agaç gemileri oynadan su
hasanıla hüseyinüñ hasreti su
sâg u bostânuñ zîneti su
'âyişe ile fâtımanuñ nikâhı su
şehbâz atlar içdügi su
kızıl develer gelüp geçdügi su
ag koyunlar gelüp çevresinde yatdugı su
ordumuñ haberin bilürmisin degil maña
kara başum kurbân olsun suyum saña

dedi su kaçan haber verse gerek sudan geçdi bu kez bir kurda tuş oldı kurt yüzi mübârekdür kurdılan bir haberleşeyim dedi görelüm hânum ne haberleşdikazan eydür

karahku ahşam olanda güni togan
kar ile yugmur yaganda er gibi turan
kara koç atları kişneşdüren
kızıl deve gördiginde bozlaşduran

agca koyun gördüginde kuyruk çarpup kamçılayan
arkasını urup berk agıluñ ardın söken
karmayu geç semüzin alup tutan
kanlu kuyruk üzüp çap çap yudan
âvâzı kaba köpeklere gavgâ salan
çakmakluca çobanları dünle yügürden
ordumuñ haberin bilürmisin degil maña
kara başum kurbân olsun kurdum saña
</poem

dedi kurd kaçan haber verse gerek kurtdan dahı geçti karaca çobanuñ kara köpegi kazana karşu geldi kazan kara köpeg ilem haberleşdi görelüm hânum ne haberleşdi eydür
<poem>
karanku ahşam olanda vaf vaf üren
acı ayran tökilende çap çap içen
gelen hırsuzları korkudan
korkuduban şamâtasıyıla ürkiden
ordumuñ haberin bilürmisin degil baña
kara başum saglıgında eyilükler edem köpek saña

dedi köpek kaçan haber verse gerek köpek kazanuñ atınuñ ayagına çap çap düşer siñ siñ siñler kazan bir tomar ile köpegi urdı köpek çekildi geldügi yola getdi

kazan köpegi kovalayı karaca çobanuñ üzerine geldi çobanı gördüginde haberleşdi görelüm hânum ne haberleşdi kazan eydür

karanku ahşam olanda kaygulu çoban
karıla yagmur yaganda çakmaklu çoban
ünüm añla sözüm diñle
ag ban evüm şundan geçmiş gördüñmi degil maña
kara başum kurbân olsun çoban saña

dedi çoban eydür

ölmişmiyidüñ yitmişmiyidüñ a kazan
kanda gezeridüñ neredeyidüñ a kazan
dün yok öteki gün evüñ bundan geçdi
karıçuk anañ kara deve boynında aşılu geçdi
kırk ince bellü kızıyıla helâlüñ
boyı uzun borla hâtun
aglayuban şundan geçdi
kırk yiğidilen ogluñ uruz
başı açuk yalın ayak
kâfirlerüñ yanınca tutsak

getdi
tavla tavla şehbâz atlaruñ kâfir binmiş
katâr katâr kızıl develerüñ kâfir binmiş
altun akça bol hazîneñi kâfir almış

çoban böyle degeç kazan ah etdi 'aklı başından getdi dünyâ 'âlem gözine karañu oldı eydür

agzuñ kurısun çoban
çürisün çoban
kâdir senüñ alnuña kada yazsun çoban

dedi kazan beg böyle degeç çoban eydür

ne kakırsın baña agam kazan
yohısa gögsüñde yokmıdur imân

altı yüz kâfir dahı menüm üzerüme geldi iki kardaşum şehîd oldı üç şüz kâfir öldürüm gazâ etdüm semüz koyun aruk toklı senüñ koyunuñdan kâfirlere vermedüm üç yerde yaralandum kara başum buñaldı yalıñuz kaldum suçum bumıdur dedi

çoban eydür

koñur atuñ
vergil maña
altmış tutam gönderüñi
vergil maña
at alaca kalkanuñı
vergil maña

kara pulat üz kılıcuñ
vergil maña
sadagında seksen okuñ
vergil maña
ag tozluca katı yayuñ
vergil maña
kâfire men varayın
yeñiden togayın öldüreyin
yeñüm ile alnum kanın ben sileyim
ölür isem senüñ ugruña ben öleyim
allâh ta'âlâ kor ısa evüñi ben kurtarayın

dedi çoban böyle degeç kazan kahır geldi aldı yöriyü verdi çoban dahı kazanuñ ardından yetdi kazan döndi bakdı ogul çoban kanda gedersin dedi çoban eydür agam kazan sen evüñ almaga geder isen men dahı karındaşum kanın almaga gederem dedi

böyle degeç kazan eydür ogul çoban karnum açdur heç nesneñ varmıdur yemege dedi çoban eydür belî agam kazan geceden bir kuzı bişürüp duraram gel bu agaç dibinde enelüm yeyelüm dedi endiler çoban tagarcugı çıkardı yediler kazan fikr eyledi eydür eger çobanıla varacak olurısam kalın oguz begleri benüm başuma kakınç kaharlar çoban bile olsa kazan kâfiri alımaz ıdı derler dedi kazana gayret geldi çobanı bir agaca sara sara muhkem bagladı aylandı yöriyü verdi

çobana eydür mere çoban karnuñ acıkmamış iken gözüñe kararmamış iken bu agacı koparı gör yoh ısa seni bunda kurtlar kuşlar yer dedi karaca çoban darb eyledi kaba agacı yeriyile yurdıyıla kopardı arkasına aldı kazanuñ ardına düşdi kazan bakdı gördi çoban agacı arkasına almış gelür kazan eydür mere çoban bu agac ne agacdur çoban eydür agam kazan bu agac ol agacdur kim sen kâfiri basarsın karnuñ acıgur men saña bu agacıla yemek pişürürin dedi kazana bu söz hoş geldi atından endi çobanuñ ellerin çözdi alnında yer öpdi eydür allâh menüm edümi kurtaracak olurısa seni emîr-âhûr eyleyeyin dedi

ikisi bile yola girdi bu yaña şökli melik kâfirler ile şen şâdmân yeyüp içüp oturur ıdı eydür begler bilürmisiz kazana nece hayf eylemek gerek boyu uzun borla hâtûnını getürüp sagrak sürdürmek gerek dedi boyı uzun borla bunu eşitdi yüregiyile cânına odlar düşdi kırk ince bellü kızuñ içine girdi ögüt verdi eydür kankıñuza yapuşurlarısa kazan hâtûnı kankıñuzdur deyü kırk yerden âvâz veresüz dedi şökli melikden âdam geldi kazan begüñ hâtûnı kankıñuzdur dedi kırk yerden âvâz geldi kankısıdur bilmediler kâfire haber verdiler birine yapışduk kırk yerden âvâz geldi bilmedük kankısıdur dedi kâfir eydür mere varuñ kazanuñ oglı uruzı tartuñ çengele asuñ kıyma kıyma ag etinden çeküñ kara kavurma pişürüp kırk peg kızına iletüñ her kim yedi ol degül her kim yemedi oldur aluñ gelüñ sagrak sürsün dedi boyı uzun borla hâtûn oglınuñ yamacına geldi çagırup oglına soylar görelüm hânum ne soylar eydür

ogul ogul ay ogul
bilürmisin neler oldı
söyleşdiler fışıl fışıl
kâfirüñ fi'lin tuydum
dünlügi altun ban evümüñ kabzası ogul
kaza beñzer kızumuñ gelinümüñ çiçegi ogul
ogul ogul ay ogul
tokuz ay tar karnumda götürdigüm ogul
on ay deyende dünyâya getürdügüm ogul
tolaması beşikde beledügüm ogul

kâfirler ters tanışmışlar kazan oglı uruzı habsdan çıkaruñ bğazından urganıla asuñ iki talusından çengele sancun kıyma kıyma ag etinden çeküñ kara kavurma edüp kırk beg kızına iletüñ her kim yedi ol degül her kim yemedi ol kazan hâtunıdur çeküñ döşegümüze getürelüm sagrak sürdürelüm demişler senüñ etüñden ogul a yeyeyinmi yohısa sası dînlü kâfirün döşegine gireyinmi agañ kazanuñ nâmûsını sındurayınmı nec'edeyin ogul hey dedi urus eydür

agzuñ kurısun ana dilüñ çürisüñ ana
ana hakkı tañrı hakkı degülmisseyidi
kalkubanı yerümden turayıdum
yakañıla bogazuñdan tutayıdum
kaba ökçem altına salayıdum
ag yüzüñi kara yere depeyidüm
agzuñla burnuñdan kan şorladayıdum
cân tatlusın saña göstereyidüm
bu ne sözdür
sakın kadın ana menüm üzerüme gelmeyesin
menüm için aglamayasın
ko beni kadın ana çengâle ursunlar
ko etümden çeksünler kara kavurma etsünler
kırk beg kızınuñ öñine iletsünler

anlar bir yedüginde sen iki yegil
seni kâfirler bilmesünler tuymasunlar
tâ kim sası dînlü kâfirüñ döşegine varmayasın
sagragın sürmeyesin
atam kazan nâmûsını sımayasın sakın

dedi oglan böyle degeç büldür büldür gözinüñ yaşı revân oldı boyı uzun borla hâtûn boynıyıla kulagın aldı düşdi güz alması gibi al yañagın tartdı yırtdı kargu gibi kara saçını yoldı ogul ogul deyüben zarîlık kıldı agladı uruz eydür

kadın ana karşum alup ne bögürürsin
ne bozlarsın ne aglarsın
bagrumıla yüreğüm ne taglarsın
geçmiş menüm günümi ne añdurursın?
hey ana 'arabî atlar olan yerde
bir köşegi olmazmı olur
agca koyunlar olan yerde
bir kuzıcagı olmazmı olur
sen sag ol kadın

ana babam sag olsun
bir menüm gibi ogul bulınmazmı olur

dedi böyle degeç anasınuñ karârı kalmadı yöriyü verdi kırk ince bellü kuzuñ içine girdi kâfirler uruzı alup kanâra dibine getürdiler uruz eydür mere kâfir amân tañrının birligine yokdur gûmân koñ beni bu agacıla söyleşeyim dedi çagırup agaca soylamış görelüm hânum ne soylamış

agac agac der isem saña arlanma agaç
mekke ile medînenüñ kapusı agaç
mûsâ kelîmüñ 'asâsı agaç
böyük böyük sularuñ köprüsi agac
kara kara deñizlerüñ gemisi agac
şâh-ı merdân 'alînüñ düldülinüñ eyeri agaç
zû'l-fekâruñ kınıyıla kabzası agaç
şâh hasan ıla hüseyinüñ beşigi agaç
eger erdür eger 'avrutdur korhusı agaç
başuñ ala bakar olsam

başsuz agaç
dibüñ ala bakar olsam dipsüz ağaç
meni saña asarlar götürmegil agaç
götürecek olurısan yigitligüm seni tutsun ağaç
bizüm elde gerek idüñ agaç
kara hindû kullaruma buyurayıdum
seni pâre pâre tograyalar ııd ağaç

andan eyitdi

tavla tavla bağlananda atuma yazuh
kartaş sıklayanda yoldaşuma yazuh
yumrugında talbınanda şâhin kuşuma yazuh
yıtar ile tutanda yazuh
beglige toymadın özüme yazuh

dedi yumru yumru agladı yanuk cigercügini tagladı

bu mahalda sultânum salur kazanıla karaca çoban çapar yetdi çobanuñ üç yaşar tana derisinden sapanınuñ ayasıyıdı üç keçi tüyinden sapanınuñ kollarıyıdı bir keçi tüyinden çatlaguçıyıdı her atanda on iki batman taş atarıdı atdugı taş yere düşmez idi yere dahı düşse toz gibi savrılur ıdı uçuk gibi obrılır ıdı üç yıladaki taşı düşdügi yerüñ otı bitmez idi semüz koyun aruk toklı bayırda kalsa kurt gelüp yemez idi sapanuñ korkusından eyle olsa sultânum karaca çoban sapan çatlatdı dünyâ 'âlem kâfirüñ gözine karañu oldı kazan eydür karaçuk çoban anamı kâfirden dileyeyim at ayagı altında kalmasun dedi

at ayagı külüg ozan dili çevük olur kazan kâfire çagırup soylamış görelüm hânum ne soylamış eydür

mere şökli melik
dünlügi altun ban evlerümi götürüpdurursın
saña gölge olsun
agır hazînem bol akçam götürüpdurursın
saña yesîr olsun
kırk yigidilen oglum ururı götürüpdurursın
kuluñ

olsun
tavla tavla şehbâz atlarum götürüpdurursın
saña binit olsun
katâr katâr develerüm götürüpdurursın
saña yüklet olsun
karıcuk anam götürüpdurursın
mere kâfir anamı vergil maña
savaşmadnı uruşmadın kaydayım
gerü döneyim gedeyim bellü bilgili

dedi kâfir eydür

mere kazan
dünlügi altun ban evüñi
getürmişüz bizümdür
kırk ince bellü kızıla boyı uzun borlu hâtûnı
götürüpdurur bizimdür
kırk yigidilen ogluñ uruzı
getirmüş bizümdür
tavla tavla şehbâz atlarum
katâr katâr develerüm
getürmişüz bizümdür
saña vermezüz
yayhân keşîş oglına verürüz
yayhân keşîş oglından oglı togar
biz anı saña garîm koruz

dediler böyle degeç karaçuk çobanuñ açıgı tutdı tudakları tepserdi çoban eydür

mere dîni yok 'akılsuz kâfir
usı yok derneksüz kâfir
karsu yatan karlı kara taglar
karıyupdur otı bitmez
kanlu kanlu ırmaklar
karıydur deye suyı gelmez
şehbâz şehbâz atlar
karıyupdur kulun vermez
kızıl kızıl develer
karıyupdur köşek vermez
mere kâfir kazanuñ anası
karıyupdur ogul vermez

dölin almakdan safân var ısa şökli melik kara gözlü kızuñ var ısa getür kazana ver mere kâfir senüñ kızuñdan oglı togsun siz anı kazan bege kadîm koyasız dedi bu mahalde kalın oguz begleri yetdi hânum görelüm kimler yetdi

kara dere agzında
kara boga derisinden beşiginüñ yapugı olan
açıgı tutanda kara taşı kül eyleyen
bıyıgın eñsesinde yedi yerde dügen
ereler evreni kazan begüñ kartaşı kara göne çapar yetdi
çal kılıcuñ kardaş kazan

yetdüm dedi

bunuñ ardınca görelüm kimler yetdi

demür kapu dervendendeki
demür kapuyı depüp alan
altmış tutam ala gönderinüñ uçında er bögürden
kıyan selcük oglı delü dunda
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi

bunuñ ardınca hânum görelüm kimler yetdi

hamîdilen mardîn kal'esin depüp yıkan
demür yaylı kapçak melike kan kusduran
gelüben kazanuñ kızın erligile alan
oguzuñ ak sakallı kocaları görende
ol yigidi tahsînleyen
al mahmûzî şalvârlı
atı bahrî hotazlı
kara göne oglı kara budak
çarpar yetdi
çal kılıcuñ agam kazan yetdüm dedi
bunuñ ardınca görelim hânum kimler yetdi
destûrsuzca bayındır hânuñ yagısın basan
altmış biñ kâfire kan kusduran
ag boz atınuñ

yelisi üzerinde kar turduran
gaflet koca oglı şer şemse'd-dîn
çar yetdi
çal kılıcuñ agam kazan yetdüm dedi

bunun ardınca görelüm hânum kimler yetdi

parasarun bayburd hisârından
parladup uçan
apalaca gerdegine karşu gelen
yedi kızuñ umudı
kalın oguz imrencesi
kazan begüñ ınagı boz aygurlu beyrek
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi

bunuñ ardınca hânum görelüm kimler yetdi

çaya çalımlu
çalkara kuş erdemlü
kur kurma kuşaklu
kulagı altun küpeli
kalın oguz beglerini bir bir atından yıkıcı
kazılık koca oglı beg yegenek
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi

bunun ardınca görelüm hânum kimler yetdi

altmış ögeç derisinden kürk eylese topuklarını örtmeyen altı ögeç derisinden külâh etse kulaklarını örtmeyen

kolı budı heranca
uzun baldırları ince
kazan begüñ tayısı at agızlu uruz koca
çapar yetdi
çal kılıcuñ begüm kazan yetdüm dedi

bunun ardınca görelüm kimler yetdi

vaban peygamberüñ yüzini gören
gelübeni oguzda sahâbesi olan
acıgı tutanda bıyıklarından kan çıkan
bıyıgı kanlu bügdüz emen
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi

bunuñ ardınca görelüm kimler yetdi

kâfirleri it ardına bıragup horlayan
elden çıkup aygır gözlü suyından at yüzdüren
elli yedi kal'enüñ kilîdin alan
ag melik çeşme kızına nikâh eden
sofî sandal melike kan kusduran
kırk cübbeye bürinüp
otuz yeri kal'e beginüñ mahbûb kızlarını çalup
bir bir boynın kucan yüzinde tudagında öpen
eylik koca oglı alp eren
çapar yetdi
çal kılıcuñ agam

kazan yetdüm dedi

sayılmagıla oguz begleri tükense olmaz hep yetdiler arı sudan âbdest aldılar ag alınların yere kodılar iki rek'at namâz kıldılar adı görkli muhammede salavât getürdiler getürdiler bîtekellüf kâfire at saldılar kılıç çaldılar gümbür gümbür nakâralar dögilidi burması altun tuç borılar çalındı on gün cigerinde olan er yigitler belürdi ol gün muhânnatlar sapa yer gözetdi ol gün bir kıyâmet savâş oldı meydân tolu baş oldı başlar kesildi top gibi şehbâz şehbâz atlar yügürdi nalı düşdi ala ala gönderler süsildi kara pulat üz kılıçlar çalındı yalmanı düşdi üç yelekli kayın oklar atıldı demreni düşdi kıyâmetüñ bir güni ol gün oldı beg nökerinden nöker beginden ayrıldı taş ogur begleriyile deli tundan sagdan depdi cılasun yigitlerile kara göne oglı deli budak soldan depdi iç oguz begleriyile kazan düpe depdi şökli melike havâle oldı şökli meliki bögür dübeni atdan yere saldı gafillüce kara başın alup kesdi kahşaduban alca kanın yeryüzine dökdi sag tarafda kara tüken melike kıyan selcük oglı deli tundan karşu geldi sag yanını kılıçladı yere saldı sol tarafda bogaçuk melike kara göne oglı deli budak karşu geldi altı berli güz ile tepesine katı tuta urdı dünyâ 'âlem gözine karañu oldı at boynın kucakladı yere düşdi kazan begüñ kartaşı kâfirüñ tugıyıla sancagı kılıçladı yere saldı derelerde depelerde kâfire kırgun girdi leşine kuzgun üşdi on iki biñ kâfir kılıçdan geçdi beş yüz oguz yigitleri şehîd oldı kaçanını kazan begi kovmadı amân deyeni öldürmedi

kalın oguz begleri toyum oldı kazan beg ordusını oglanını uşagını hazînesini aldı gerü döndü altun tahtında. Yene evini dikdi karacuk çobanı imrahur eyledi yedi gün yedi gece yeme içme oldı kırk baş kul kırk kırnak oglı uruz başına azâd eyledi cılasun koç yigitlere kalaba ölge verdi şalvâr cübbe çuka verdi

dedem korkud gelüben bunı boyladı soy soyladı bu oguznâmeyi düzdi koşdı böyle dedi

kız dedügüm beg erenler
dünyâ menüm deyenler
ecel aldı yer gizledi
fânî dünyâ kie kaldı
keñimü gideyler dünyâ
âhır soñ ucı ölümlü dünyâ

yom vereyim hânum

karlı

kara taglaruñ yıkılmasun
gölgelice kaba agacuñ kesilmesün
kamın akan görklü suyuñ kurımasın
kâdir tañrı seni nâmerde muhtâc etmesün
çapariken ag boz atuñ dremesün
çalışanda kara pulat üz kılıcuñ gedilmesün
dürtişir iken ala gönderüñ uvanmasun
ag sakallu babañ yeri uçmak olsun
ag bürçekli anañ yeri behişt olsun
âhır soñı arı îmândan ayırmasun
âmîn deyenler dîdâr görsin
ag alnuñda beş kelime du'â kılduk kabûl olsun
allâh veren umuduñ üzilmesün
yıgışdursun dürişdürsün
günâhlarunı adı görklü muhammed mustafa yüzi suyına bagışlasın
hânum hey$kitap$, 1922) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 3, $kitap$Bay Büre Bey Oğlu Bamsı Beyrek$kitap$, $kitap$hânum hey

kamgan oglı hân bayındır yerinden turmış ıdı kara yerüñ üstine agban evin

dikdürmiş idi ala sayvân gökyüzine esenmiş idi biñ yerde ipek hâlîçası döşenmiş idi iç oguz taş oguz begleri bayındır hânuñ sohbetine derilmiş idi bay bora neg dahı bayındır hânuñ sohbetine gelmiş idi bayındır hânuñ karşusında oglı kara budak yay tayanup turmış ıdı sag yanında kazan oglı uruz turmuş ıdı sol yanında kazılık koca oglı beg yegenek turmış ıdı bay bora neg bunları gördüginde ah eyledi başından 'aklı getdi destimâlın eline aldı bögürü bögür agladı

böyle dicek kalın oguz arkası bayındır hânuñ güyegüsi salur kazan kaba dizinüñ üzerine çökdi kıya tiküben bay bora begüñ yüzine bakdı eydür

bay bora neg ne aglayup bozlarsın bora beg eydür

hân kazan nece aglamayayın nece bozlamayayın ogulda ortacum yok kartaşda kaderüm yok allân ta'âlâ meni kargayupdur begler tâcum tahtum içün aglaram bir gün ola düşem ölem yerümde yurdumda kimse kalmaya dedi kazan eydür maksûduñ bumıdur bay bora eydür

belî budur menüm dahı oglum olsa hân bayındıruñ karşusın alsa tursa kullık eylese men dahı baksam sevinsem kazansam güvesem dedi

böyle degeç kalın oguz begleri yüz göye tutdılar el kaldurup du'â eylediler allah ta'âlâ saña bir ogul versün dedi ol zamânda beglerüñ alkış alkış karkışı karkış idi du'âları müstecâb olur ıdı bay bîcân beg dahı yerinden örü turdı eydür

begler menüm dahı hakkuma bir du'â eyleñ allâh ta'âlâ maña da bir kız vere dedi kalın oguz begleri el kaldurdılar du'â eylediler

allâh ta'âlâ saña da bir kız vere dediler bay bîcân eydür

begler allâh ta'âlâ maña bir kız verecek olurısa siz tanık oluñ menüm kızum bay bora beg oglına beşik kertme yavuklı olsun dedi

buñun üzerine birkaç zamân geçdi allân ta'âlâ bora bege bir ogul bay bîcân bege bir kız verdi kalın oguz begleri bunı eşitdiler şâd olup sevindiler bay bora beg bâzirgânlarını yanına ohıdı buyruk etdi

mere bâzirgânlar a allâh ta'âlâ saña bir ogul verdi varuñ rûm eline menüm oglum için yahşı armaganlar getürüñ menüm oglum böyüyince dedi

bâzirgânlar dahı gece gündüz yola girdiler istanbola geldiler dan danşuh yahşı armaganlar aldılar bay boranuñ oglıyiçün bir deñiz kulunı boz aygır aldılar bir ag tozlu katı yay aldılar bir dahı altı perli gürz aldılar yol yaragın gördiler

bay boranuñ oglı beş yaşına girdi beş yaşından on yaşına girdi on yaşından on beş yaşına girdi çaya baksa çalımlu çalkara kuş erdemlü bir yahşı yigit oldı ol zamânda bir oglan baş kesmese kan dökmese ad komazlaırı bay bora begüñ oglı atlandı ava çıkdı av avlariken babasınuñ tavlası üzerine geldi imrahur başı karşuladı endürdi konukladı yeyüp içüp otururlarıdı

bu yañadan dahı bâzirgânlar gelübeni kara dervend agzına konmışlarıdı yarımasun yarçımasun evnüg kal'esinüñ kâfirleri bunları câsûsladı bâzirgânlar yatur iken gâfil ile beşyüz kâfir kuyıldılar çapdılar yagmaladılar bâzirgânuñ ulusı dutuldı kiçisi kaçarak oguza geldi bakdı gördi oguzuñ uçında bir ala sayvan dikilmiş bir imirza hûb yigit kırk yigid ilen sagında ve solında otururlar oguzuñ bir yahşı yigidi ancak yöriyeyim meded deyeyim dedi bâzirgân eydür

yigit yigit beg yigit sen benüm ünüm añla sözüm diñle on altı yıldur kim oguz içinden getmiş idük dah danşuh kâfir mâlın oguz beglerine getürür idik pâsinüg kara dervend agzına düş vermiş idük evnüg kal'âsınuñ beşyüz kâfiri üzerümüze kuyıldı kardaşum tutsak oldı mâlumuzı rızkumuzı yagmaladılar geri döndiler kara başum götürdüm saña geldüm kara yaşuñ sadakası yigit meded maña dedi

bu kez oglan şarâb içer iken içmez oldı altun ayagı elinden yere çaldı eydür ne dedügümi yetürüñ geyünmilen menüm şehbâz atumı getürüñ hey meni seven yigitler binsünler dedi

bâzirgân dahı öñlerine düşdi kulaguz oldı kâfir dahı düşüben bir yerde akça üleşmekdeyidi bu mahalda erenlerüñ meydânı arslanı pehlevânlaruñ kaplanı boz oglan yedi bir iki demedi kâfirlere kılıç urdı baş kalduran kâfirleri öldürdi gazâ eyledi bâzirgânlaruñ mâlını kurtardı bâzirgânlar eydür

beg yiğit bize sen erlik işledüñ gel imdi begendügüñ mâldan al dediler yigidüñ gözi bir deñiz kulunı boz aygırı tutdı bir de altı perli güzi bir de ag tozlu yayı tutdı bu üçini begendi eydür

mere bâzirgânlar bu aygırı ve dahı bu yayı ve bu gürzi maña verüñ dedi böyle degeç bâzirgânlar saht oldı yigit eydür mere bâzirgânlar çokmı istedüm dedi bâzirgânlar eyitdiler

ne çog olsun ammâ bizüm bir begümüz oglı vardur bu üç nesneyi aña armagan aparsavuz gerek idi dediler oglan eydür

mere begüñüz oglı kimdür eyitdiler bay boranuñ oglı vardur adına bamsı derler dediler bay boranuñ oglı olıdugın bilemediler

yigit parmagın ısırdı eydür

bunda minnetile almakdanısa anda babam yanında minnetsüz almak yegdür dedi atın kamçıladı yola girdi bâzirgânlar ardından baka kaldı va'llâhi yahşı yigit mürüvvetli yigit dediler

boz oglan babasınuñ evine geldi bâzirgânlar geldi deyü babası sevindi çetir otag ala sayvân dikdürdi ipek hâlîçalar saldı geçdi oturdı oglını sag yanına aldı oglan bâzirgânlar husûsından kız söz söylemedi kâfirleri kırdugın añmadı negâhî bâzirgânlar geldiler baş endürüp selâm verdiler gördiler kim ol yigit kim baş kesüpdür kan döküpdür bay bora begüñ sagında oturur bâzirgânlar yöridiler yigidüñ elin öpdiler bunlar böyle edicek pay bora begüñ acıgı tutdı bâzirgânlara eydür

mere kavat oglı kavatlar ata turur iken ogul elinmi öperler eyitdiler

hânum bu yigit senüñ ogluñmıdur

belî menüm oglumdur dedi eyitdiler

emdi incinme hânum evvel anuñ elin öpdügümüze eger senüñ ogluñ olmasayıdı bizüm mâlumuz gürcistânda getmiş idi hepümüz tutsak olmıs ıdı dediler bay bora beg eydür

mere benüm oglum başmı kesdi kanmı dökdi

belî baş kesdi kan dökdi âdam ahtardı dediler mere bu oglana ad koyasınca varmıdur dedi

belî sultânum artukdur dediler

kalın oguz beglerini çagırdı konukladı dedem korkut geldi oglana ad kodı eydür

sözüm diñle bay bora beg
allâh ta'âlâ saña bir ogul vermiş tuta versün
agır sancak götürende müslümânlar arhası olsun
karşu yatan kara karlı taglardan aşar olsa
allâh ta'âlâ senüñ ogluña aşut versün
kanlu kanlu sulardan geçer olsa geçüt versün
kalabalık kâfire girende
allâh ta'âlâ senüñ ogluña fırsat versün
sen ogluñı basam deyü uhşarsın
bunuñ adı boz aygırlık bamsı beyrek olsun
adını ben dedüm yaşını allâh versün

dedi kalın oguz begleri ele götürdiler du'â kıldılar

bu ad bi yigide kutlu olsun dediler begler hep ava bindi boz aygırın çekdürdi beyrek bindi

negâhından oguzuñ üzerine bir sürdi geyik geldi bamsı beyrek birini kova getdi kovakak bir yere geldi ne gördi

sultânum gördi gerek çayıruñ üzerine bir kırmızı otag dikilmiş yâ zub bu otag kimüñ ola dedi haberi yok ki alacagı ala gözli kızuñ otagı olsa gerek bu otaguñ üzerine varmaga edeblendi eyitdi ne olurısa olsun hele men avımı alayın dedi otaguñ öniñde erişi geldi geyigi siñirledi bakdı gördi

bu otag banı çiçek otagıyımış ki beyregüñ beşik kertme nişânlusı adahlusıyıdı banı çiçek otahdan bakarıdı mere dâyeler bu kavât oglı kavât mize erlikmi gösterür dedi varuñ bundan pây dileñ görüñ ne der dedi kısırca yenge derler bir hâtûn varıdı ilerü vardı pây diledi hey beg yigit bize dahı bu geyikden pây ver dedi beyrek eydür

mere dâdî men avcı degülem beg oglı begem hep size dedi ammâ sormak 'ayb olmasun bu otak kimüñdür dedi kısırca yenge eydür beg yiğidüm bu otag pay bîcân beg kızı banı çiçegüñdür dedi eyle olsa hânum beyregüñ kanı kaynadı edebile yap yap gevü döndi kızlar geyigi götürdiler güzeller şâhı banı çiçegüñ öñine getürdiler bakdı gördi ki bir sultañ semüz sıgın geyikdür banı çiçek eydür

mere kızar bu yigit ne yigitdür kızlar eydür

va'llâhi sultânum bu yigit yüzi nikâblu yahşı yigitdür beg oglı beg imiş dediler banu çiçek eydür hey hey dâyeler maña ben seni yüzi nikâblu beyrege vermişem deridi olmaya kim bu ola mere çagıruñ haberleşeyim dedi

çagırdılar beyrek geldi banı çiçek yaşmaklandı haber sordı eydür

yigit gelişüñ kandan beyrek eydür

iç oguzdan

iç oguzda kimüñ nesisin dedi

bay bora beg oglı bamsı beyrek dedükleri menem dedi kız eydür

yâ ne maslahata geldüñ yigit dedi beyrek eydür

pay bîcân begüñ bir kızı varımış anı görmege geldüm dedi kız eydür

ol öyle âdam degüldür kim saña görine ammâ men banı çiçegüñ dâdisıyam gel imdi senüñ ile ava çıkalum eger seniñ atuñ menüm atumı geçerise onuñ atını dahı geçersin hem senüñile oh atalum meni geçeriseñ anı dahı geçersin ve hem senüñ ile güreşelüm meni başarısañ anı dahı başarsın dedi berek eydür

hoş emdi atlanuñ

ikisi atlandılar meydâna çıkdılar at depdiler bayrek atı kızuñ atını geçdi oh atdılar bayrek kızuñ okın yardı kız eydür mere yigit menüm atumı kimse geçdügi yok ohumı kimse yardugı yok emdi gel senüñile güreş tutalum dedi hemân beyrek atdan endi karvaşdılar iki pehlevân olup birbirine sarmaşdılar beyrek götürür kızı yere urmak ister kız götürür beyregi yere urmak ister beyrek buñaldı eydür

bu kıza basılacak olurısam kalın oguz içinde başuma kahınç yürmiye tohunç ederler dedi gayrete geldi karvadı kızuñ bagdamasın aldı emceginden tutdı kız koçındı bu kez beyrek kızuñ ince beline girdi bagdadı arhası üzerine yere urdı kız eydür

yigit pay bîçânuñ kızı banu çiçek menem dedi beyrek üç öpdi bir dişledi dügün kanlu olsun hânı kızı deyü parmagından altun yüzigi çıkardı kızuñ parmagına geçürdi ortamuzda bu nişân olsun hân kızı dedi kız eydür

çün böyle oldı hemân emdi ilerü turmak gerek bey oglı dedi beyrek dahı n'ola hânum baş üzerine dedi beyrek kızdan ırılup evlerine geldi

ag sakallu babası karşu geldi eydür

ogul dan dansuh bugün oguzda ne gördüñ eydür

ne göreyim oglı olan everimiş kızı olan göçürmiş babsı eydür

ogul yâ seni evermehmi gerek

belî pes ag sakallu 'azîz baba evermeh gerek dedi babası eydür

oguzda kimüñ kızın alıvereyin dedi beyrek eydür

baba maña bir kız alı ver kim men yerümden turmadın ol turgeç gerek men kara koç atuma binmedin ol binmeh gerek men karîmüme varmadın ol maña baş getürmek gerek bunuñ gibi kız alı ver baba maña dedi

babası bay bora hân eydür

ogul sen kız dilemezsin gendüñe hâmpâ ister imişim ogul meger sen istedügüñ kız pay bîcân beg kızı banı çiçek ola dedi beyrek eydür

belî pes evet ag sakallu 'azîz baba menüm dahı istedügüm oldur dedi babası eydür

ay ogul baı çicegüñ bir deli kardaşı vardur adına delü kaçar derler kız dileyeni öldürür beyrek eydür

yâ pes n'edelüm bay bora neg eydür

ogul kalın oguz beglerini odamuza ohıyalum nece maslahat görürlerise aña göre iş edelüm dedi kalın oguz beglerini hep ohıdılar odalarına getürdiler agır konuklık eylediler kalın oguz begleri eyitdiler

bu kızı istemege kim varabilür maslahat gördiler ki dede korkut varsun dediler dede korkut eydür

yârenler çünki meni gönderürsiz bilürsiz kim delü karçar kız kardaşını dileyeni öldürür bârî bayındır hânuñ tavlasından iki şehbâz yügrük at getürüñ biz keçi yaşlu kiçer aygırı bir toklı başlu ton aygırı nâgâh kaçma kovma olurısa birisine binem birisini yedem dedi

dede korkuduñ sözi makbûl geldi vardılar bayındır hânuñ tavlasından ol iki atı getürdiler dede korkut birin bindi birin yetdi yârenler sizi hakka ısmarladum dedi getdi

meger sultânum delü karçar dahı ag ban evini ag otagını kara yerüñ üzerine kurdurmış idi yoldaşlar ilel buta atup oturır ıdı dedem korkud öteden beri geldi baş endürdi bagır başdı agız dilden görkli selâm verdi delü karçar agzın köpüklendürdi dede korkuduñ yüzine bakdı eydür

aleyke's-selâm ey 'amel azmış fi'li dönmiş kâdir allâh ag altına kada yazmış ayaklılar buraya geldügi yok agızlılar bu suyumdan içdügi yok sana n'oldı amelüñmi azdı fi'lüñmi azdı ecelüñmi geldi bu aralarda n'eylersin dedi dede korkut eydür

karşu batan kara taguñı aşmaga gelmişem
akındılı görklü suyuñı geçmege gelmişem
tañrının buyurugıyıla peygamberüñ kavlıyıla
aydan arı günden görkli kız kardaşuñ banı çiçegi
bamsı beyrege dilemege gelmişim

dedi dede korkut böyle degeç delü karçar eydür mere ne dedügüm yetürüñ kara aygırı yaragıla getürüñ dedi kara aygırı yaragıla getürdiler delü karçarı bindürdiler dede korkut köstegi üzdi turmadı kaçdı delü karçar ardına düşdi toklı başlu torı aygır yorıldı dede korkud keçi başlu keçer aygıra sıçradı bindi dedeyi kova kova deli karçar on beleñ yer aşurdı dede korkuduñ ardından deli karçar erdi dedenüñ ensi entdi tañrıya sıgındı ism-i a'zam okıdı deli karçar kılıcın eline aldı yokarusundan öyke ile hamle kıldı deli beg diledi ki dedeyi depere çala dede korkut eyitdi

çalarısañ elüñ kurısun dedi hak ta'âlânuñ emriyile deli karçaruñ eli yokaruda asılu kaldı zîrâ dede korkut velâyet issi idi dilegi kabûl oldı delü karçar eydür meded amân el amân tañrınuñ birligine yokdur gümân sen menüm elümi sagaldı göz tañrınuñ buyrugıyla peygamberüñ kavlıyıla kız karındaşı binrege vereyin dedi üç kerre agzından ikrâr eyledi günâhına tevbe eyledi

dede korkut du'â eyledi delinüñ eli hak emriyile sapasag oldı döndi eydür

dede kız karındaşumuñ yolına ben ne isterisem verürmisin dede eydür

verelüm dedigörelüm ne istersin delü karçar eydür biñ bugra getürüñ kim mâye görmemiş ola biñ dahı aygır getürüñ kim heç kısraga aşmamış ola biñ dahı koyun görmemiş koç getürüñ biñ de kuyruksuz kulaksuz köpek getürüñ biñ dahı deve getürüñ maña dedi eger bu dedügüm nesneleri getürüriseñüz hoş verdüm ammâ getürmeyecek olurısañ bu katla öldürmedüm ol vaktın öldürürin dedi dede döndi bay bora evlerine geldi bay bora beg eydür

dede oglanmısın kızmısın dede oglanam dedi yâ pes nece kurtılduñ deli korçaruñ elinden dedi dede eydür

allâhuñ 'inâyeti erenlerüñ himmeti oldı kızı aldum dedi beyrege ve anasına ve kız kardaşlarına muştucı geldi sevindiler şâd oldılar bay bora neg eydür

delü ne kadar mâl istedi dede eydür yarımasun yarçımasun delü karçar eyle mâl istedi ki heç bitmesün dedi bay bora neg eydür

hele ne diledi dede eydür

biñ aygır dileyüpdür kim kısraga aşmamış ola biñ dahı bugra diledi kim mâye görmemiş ola biñ de koç dileyüpdür koyuna girmemiş ola biñ de kuyruksuz kulaksız köpek diledi biñ dahı huraca kıraca büreceler diledi bu nesneleri getürecek olurısañuz kız karındaşumı verürem gelürmeyecek olurısañ gözüme görinmeyesin yohısa seni öldürürem dedi pay bora beg eydür

dede men üçini bulurısa ikisini sen bulurmısın dedi dede korkud belî hânum bulayım dedi bay bora beg eyitdi

emdi dede köpegile püreyi sen bul dedi dahı gendüsi tavla tavla atlarına vardı biñ aygır seçdi develerine vardı biñ bugra ner seçdi koyunlarına vardı biñ koç seçdi dede korkud dahı biñ kuyruksuz kulaksuz köpegile biñ dahı büre buldı alup bunları delü karçara getdi eşitdi karşu geldi göreyim dedügümi getürdilermi dedi aygırları göricek begendi develeri gördüginde begendi koçları begendi köpekleri göricek kas kas güldi eydür

dede yâ kanı menüm bürelerüm dede korkud hây ogul karçar âdama üş bögelek gibi buñludur ol bir yavuz cânvardur hep bir yerde derüp dururam gel gedelüm semüzin al arugın ko dedi aldı karçarı bir püreli yere getürdi deli karçarı yalıncak eyledi agıla koydı püreler delü karçara üşdiler gördi teceri bilmez eydür

meded dede kerem eyle allâh 'ışkıra kapuyı aç çıkayım dedi ded korkud ogul karçar ne kargaşa edersin götür a bu ısmarladuguñ nesnedür n'olduñ böyle buñalduñ semüzin al arugın ko dedi delü karçar çıkdı dede gördü kim delünüñ cânına geçmiş başı kapusı olmış gevdesi püreden görinmez yüzi gözi belürmez dedenüñ ayagına düşdi allâh 'ışkına beni kurtar dedi dede korkut var ogul gendüñi suya ur dedi delü karçar segirderek vardı suya düşdi büredür suya akdı getdi geldi geyesisin getdi agır dügün yaragın gördi

oguz zamânında bir yigit ki evlense oh atar ıdı ohı yerde düşse anda gerdek dikeridi bayrek hân dahı ohın atdı dibine gerdegin dikdi adaklusından ergenlik bir kırmızı kaftan geldi bayrek getdi yoldaşlarına bu iş hoş gelmedi saht oldılar beyrek eydür

neye saht olduñuz dedi eyitdiler

nece saht olmayalum sen kızıl kaftan geyersin biz ag kaftan geyerüz dediler beyrek eydür

bu kadar nesneden ötüri neye saht olursız bugün ben geyldüm yarın nâyibüm geysün kırk güne degin sıra var di geyüñüz andan soñra bir derveşe verelüm dedi

kırk yigid ilen yeyüp içüp otururlarıdı yarımasun yarçımasun kâfirüñ câsûsı bunları câsûsladı varup bayburd hisârı begine hâber verdi eydür

ne oturursız sultânum pay bîcâr beg ol saña verecegi kızı beyrege verdi bu gece gerdege girür dedi yarımasun yarçımasun ol mel'ûn yedi yüz kâfirile yılgadı beyrek ap alaca gerdegi içinde yeyüp içüp bîhâber oturır ıdı dün uyhusunda kâfir otaga kuyuldı nâyibi kılıcın sıyırdı eline aldı menüm başum beyregüñ başına kurbân olsun dedi nâyib pârelendi şehîd oldı derin olsa batudur kalabalık korhudur at işler er öginür yayan erüñ umûrı olmaz otuz tokuz yigidilen bayrek tutsak getdi

tañ utdı gün togdı bayregüñ atası anası bakdı gördi kim gerdek görinmez olmuş âh etdiler 'akılları başlarından getdi gördiler kim uçarda kuzgun kalmış tâzî tolışmış yüzinde kalmış gerdek pârelenmiş nâyib şehîd olmuş beyregüñ babası kaba sadık götürüp yere çaldı tartdı yakasın yırtdı ogul ogul deyüben bögürdi zârîlık kıldı ag bürçeklü anası büldür büldür ağladı gözinüñ yaşın dökdi acı tırnak ag yüzine aldı çaldı al yañagın tartdı kargu gibi kara saçını yoldı a'layubanı sıklayubanı evine geldi bay bora begüñ dünlügi altun ban evine girdi kızı gelini mas mas gülmez oldı kızıl kına ag eline yakmaz oldı yedi kız kardaşı ag çıkardılar kara tonlar geydiler vây begüm kartaş murâdına maksûdına ermeyen yalıñuz kardaş deyüp aglaşdılar bögrüşdiler

beyregüñ yavuklısına haber oldı banı çiçek karalar geydi ag kaftanını çıkardı güz alması gibi al yañagı tartdı yırtdı

vây al dudagum eyesi
vây ölüm başum umûdı
vây şâh yigidüm
toyınça yüzine bakmadugum hânum yigit
kanda getdüñ beni yalıñuz koyup cânum yigit
göz açuban gördügüm
göñül ile sevdügüm
bir yasdukda baş kodugum
yolında öldügüm kurbân oldugum
vây kazan begüñ ınagı
vây kalın oguzuñ imrencesi beyrek

deyüp zârî zârî agladı bunı eşidüp kıyan selçuk oglı delü dundaz ag çıkardı kara geydi beyregüñ yâr ü yoldaşları agı çıkarup karalar geydiler kalın oguz begleri beyrek içün 'azâm yas tutdılar umud üzdiler

bunun üzerinden on altı yıl geçdi beyregüñ ölüsin dirisin bilmediler bir gün kızuñ kardaşı deli karçar bayındır hânuñ dîvânına geldi dizin çökdi eydür

devletlü hânuñ ömri uzun olsun beyrek diri olsa on altı yıldan berü gelür idi bir yigit olsa dirisi haberin getürse çargab altun akça verür idüm ölüsi haberin getürene kız kardaşum verür idüm dedi

böyle degeç yarımasun yarçımasun yalancı oglı yartacuk eydür

sultânum ben varayın ölüsi dirisi haberin getüreyin dedi meger beyrek buña bir gömlek bagışlamış idi geymez idi saklarıdı vardı göñlegi kana kona yaturdı bayındır hânuñ öñine getürüp bırakdı bayındır hân eydür

mere bu ne gömlekdür

beyregi kara dervendede öldürmişler üşde nişânı sultânum dedi

gömlegi göricek begler üñür üñür aglaşdılar zârîlık gördiler bayındır hân eydür mere neye aglarsız biz bunı tanımazuz adaklusına aparuñ görsün ol yahşı bilür zîrâ ol dikipdür yene ol tanır dedi vardılar gömlegi yanı çiçege itletdiler gördi tanıdı oldur dedi tartdı yakasın yırtdı acı tırnak ag yüzine aldı çaldı güz alması gibi al yañagın yırtdı

vây göz açup gördügüm
göñül verüp sevdügüm
vây al duvagum eyesi
vây alnum başum umudı hân beyrek

deyü agladı babasına anasına haber oldı apalaca ordusuna şîven girdi a çıkardılar kara geydiler kalın oguz begleri beyrekden umud üzdiler yalancı yaltacuk kiçi dügünin eyledi ul dügünine va'de kodı

beyregüñ babası bay bora beg dahı bâzirgânları kıgırdı yanına getürdi eydür

mere bâzirgânlar varuñ iklîm arañ beyregüñ ölüsi haberin getüreydüñüz olamı der bâzirgânlar yarak gördiler gece gündüz demeyüp yöridiler nâgâh parasaruñ bayburd hisârına geldiler meger ol gün kâfirlerüñ agır günleriyidi her biri yemekde içmekde idi beyregi dahı getürüp kopuz çaldırırlarıdı beyrek yüce çârtakdan bakdı bâzirgânları gördi bunları gördiginde haberleşdi görelüm hânum ne haberleşdi eydür

alañ alçak havâ yerden gelen argış
beg babamuñ kadın anamuñ savgatı argış
ayagı uzun şehbâz ata binen argış
ünüm ñla sözüm diñle argış
kalın oguz içinde ulaş oglı salur kazanı
sodar olsam sagmı argış
kıyan selcük oglı delü tundar
sorar olsam sagmış azgış
ag sakallu babamı ag bürçeklü anamı
sorar olsam sagmı arguş
göz açuban gördügüm göñülile sevdügüm
pay bîcân kızı banı çiçek
evdemi argış yohısa gördemi argış
degil maña
kara başum

kurbân olsun argış saña

dedi bâzirgânlar eydür

sagmısın esenmisin cânum bamsı
kıyan selcük oglı delü tundarı
sorarısañ sagdur bamsı
kara göne oglı budagı
sorar olsañ sagdur bamsı
ag çıkarup kara geydiler
senüñiçün bamsı
yedi kız kardaşuñ
yedi yol ayırdında
ağlar gördüm bamsı
güz alması gibi al yañakların
yırtar görürdüm bamsı
vardı gelmez kardaş deyü
zârîlık eder gördüm bamsı
göz açuban gördügüñ
göñül verüp sevdügüñ
pay bîcân kızı banı çiçek
kiçi dügünin eyledi
ulu dügünine va'de kodı
yalancı oglı yartacuga
varur gördüm hân beyrek
parasaruñ bayburt hisârından
uça görgil
at alaca gerdegüñe

gele görgil
gelmez olsañ bay bîcân kızı banı çiçegi
aldurduñ
bellü bilgil

dedi beyrek kalkdı aglayu aglayu kırk yigidüñ yanına geli kaba saruk götürdi yere çaldı eydür

hey menüm kırk yoldaşum bilürmisiz neler oldı yalancı oglı yalnacuk menüm ölüm hâberin iletmiş dünlügi altun ban evnie babamuñ şîven girmiş kaza beñzer kızı gelini ag çıkarmış kara geymiş göz açuban gördügüm göñül verüp sevdügüm banı çiçek yalancı oglı yaltacuga varur olmış böyle degeç kırk yigidi kaba sarukların götürdiler yere çaldılar bögürü bögürü aglaşdılar zârîlık kıldılar

meger kâfir beginüñ bir bikr kızı var ıdı her gün beyregi görmege gelüridi ol gün gerü görmege geldi bakdı gördi beyrek saht olmış kız eydür

neçün sahtsın hânum yigit geldügümce seni şen görüridim güleridüñ oynarıduñ şimdi n'olduñ dedi beyrek eydür

neçe saht olmayayım on altı yıldur kim babañuñ tutsakıyam ataya anaya kâvma kardaşa hasretem ve hem bir kara gözlü yavuklum varıdı yalancı oglı yaltacuk derler bir kişi varıdı varmış yalan söylemiş beni öldi demiş aña varur olmuş dedi böyle degeç kız beyregi 'âşıklamışıdı eydür

eger seni hisârdan aşaga urganıla salınduracak olurısam babaña anaña saglıgıla varacak olurısan beni bunda gelüp helâllıga lurmısın dedi beyrek and içdi kılıcuma togranayım ohuma sancılayın yer gibi kertileyin toprak gibi savrılayın saglıgıla varacak olurısam oguza gelüp seni helâllıga almazısam dedi kız dahı urgan getürüp beyregi hisârdan aşaga salındurdı beyrek aşaga bakdı gend'özin yeryüzinde allâha şükr eyledi yola düşdi gederek kâfirüñ ılkısına geldi bir at bulurısam tutayım bineyim dedi bakdı gördi gendünüñ deñiz kulunı boz aygır bunda otlanup turur boz aygır dahı bayregi görüp tanıdı iki ayagınuñ üzerine turdı kişnedi beyrek dahı bunı ögmiş görelüm hânum nece ögmiş eydür

açuk açuk meydâna beñzer
senün alınçuguñ
iki şebçiraga beñzer
senüñ gözcügezüñ
ebrişüme beñder
senüñ yelicügüñ
iki koşa kartaşa beñzer
senüñ kulacuguñ
eri murâdına yetürür
senüñ arhacuguñ
at demezem saña
kartaş derem kartaşumdan yeg
başuma iş geldi
yoldaş derem yoldaşumdan yeg

dedi at başını yokaru tutdı bir kulagın kaldurdı yetrege karşu geldi beyrek at gögsin kucakladı iki gözin öpdi sıçradı bindi hisâruñ kapusına geldi otuz tokuz yoldaşın ısmarladı görelüm hânum nece ısmarladı beyrek eydür

mere şası dînlü kâfir
menüm agzuma sögüpdurursın döyemedüm
kara toñuz etinden yahnı yedürdüñ döyemedüm
tañrı maña yol verdi geder oldum mere kâfir
otuz tokuz yigidüm emâneti mere kâfir
birin egsük yerine on öldüreyim
onın egsük bulsam yerine yüzin öldüreyim mere kâfir
otuz tokuz yigidüm emâneti mere kâfir

dedi dahı aldı yörüyü verdi kırk nefer kâfirler atlandılar ardına düşdiler kova getdiler yetmediler döndiler

beyrek oguza geldi bakdı gördi bir ozan geder eydür mere ozan nereye gedersin ozan eydür

beg yigit dügüne gederem beyrek eydür

dügün kimün

yalancı oglı yaltacuguñ dedi

mere kimüñ nesin alur dedi ozan eydür

hân beyregüñ adahlusın alur dedi beyrek eydür

mere ozan kopuzuñı maña vergil atumı saña vereyim sakla gelem bahâsın getürem alam dedi ozan eydür

Âvâzum gedilmedirn ünüm bogulmadın bir atdur elüme girdi eleteyim saklayayım dedi ozan kopuzı beyrege verdi beyrek kopuzı aldı babasınuñ ordusına geldi bakdı gördi birkaç çobanlar yoluñ kıyısın almışlar aglarlar benüm turmayıp taş yıgarlar beyrek eydür

mere çobanlar bir kişi yolda taş bulsa yabana atar biz bu yolda bu taşı neçün yıgarsız çobanlar eydür

mere sen seni bilürsin bizüm hâlumuzdan haberüñ yok dediler mere ne hâluñuz vardur çobanlar eydür

begümüzüñ bir oglı varıdı on altı yıldur kim ölüsi dirisi haberin kimse bilmez yalancı oglı yaltacuk derler ölüsi haberin getürdi adahlusın aña verür oldılar gelür bundan geçer uralım anı aña varmasun teñine tuşına varsun dediler beyrek eydür

mere yüzüñüz ag olsun agañuzuñ etmegi size helâl olsun dedi

andan babasınuñ ordusıña geldi meger evleri öñinde bir böyük agaç varıdı dibinde bir yahşı bıñar var ıdı beyrek bakdı gördi kim kiçi kız karındaşı bıñardan su almaga gelür kardaş beyrek deyü aglar bozlar toyuñ dügünüñ kara oldı deyü aglar beyrege katı firâk geldi katlanımadı büldür büldür gözinüñ yaşı revân oldı çağrubanı burada soylar görelüm hânum ne soylar beyrek eydür

mere kız ne aglarsın
bozlarsın aga deyü
yandı bagrum göyindi içüm
meger senüñ agañ yok olupdur
yüregüñe kaynar yaglar kuyılupdur
kara bagruñ sarsılupdur
aga deyü ne aglarsın ne bozlarsın
yandı bagrum göyindi içüm
karşu yatan kara tagı
sorar olsam yaylak kimüñ
sovuk sularını
sorar

olsam içit kimüñ
tavla tavla şehbâz atları
sorar olsam binit kimüñ
katar katar develerini
sorar olsam yüklet kimüñ
agayılda agca koyun
sorar olsam şölen kimüñ
karalu göklü otagı
sorar olsam gölge kimüñ
agız dilden kız kişi
hâber maña
kara başum kurbân olsam
bugnü saña

dedi kız eydür

çalla ozan eytme ozan
karluca men kızuñ nesine gerek ozan
karşu tagı yatan
sorar olsañ agam beyregüñ yaylasıyıdı
agam beyrek gedeli yaylarum yok
sovuk sovuk suları
sorar olsañ agam beyregüñ içidiyidi
agam beyrek gedeli içerüm yok
tavla tavla şehbâz atlarumı
sorar olsañ agam beyregüñ binidiyidi
agam beyrek gedeli binerüm yok
katâr katâr develeri
sorar olsañ agam beyregüñ yüklediyidi
agam beyregüñ gedeli yükledüm yok

agayılda agca koyunı
sorar olsañ agam beyregüñ şöliydi
agam beyrek gedeli şölenüm yok
karalu göklü otagı
sorar olsañ agam beyregüñdür
agam beyrek gedeli göçerüm yok

yene kız eydür

mere ozan karşu yatan kara tagdan aşup
geldügüñde geçdügüñde
beyrek adlu bir yigide bulışmaduñmı
taşkun taşkun suları aşup
geldügüñde geçtügüñde
beyrek adlu bir yigide bulışduñmı
agır adlu şehirlerden
geldügüñde
beyrek adlu bir yigide bulışmaduñmı
mere ozan gördünise degil maña
kara başum kurbân olsun ozan saña

dedi kız gene eydür

karşu yatan kara tagum yıkılupdur
ozan senüñ haberüñ yok
gölgelice kaba agacum kesilüpdür
ozan senüñ haberüñ yok
dünyelikde bir kardaşum alınupdur
ozan senüñ haberüñ yok
çamla ozan eytme ozan
karaluca

men kızuñ nesine gerek ozan
ileyüñde dügün var dügüne varup ötgil

dedi beyrek bundan geçdi ulu kız karındaşları yanına geldi bakdı gördi kız kardaşları karalu göklü otururlar çagırup beyrek soylar görelüm hânum ne soylar eydür

alan sabâh yerinden turan kızlar
ag otagı koyuban kara otaga giren kızlar
ag çıkarup kara geyen kızlar
bugurki ögünüñüzde yogurtdan ne var
kara sakç altında gömeçden ne var
kendürükde etmekden ne var
üç gündür yoldan geldüm
toyuruñ meni
üç güne varmasun
allâh sevindürsin sizi

dedi kızlar vardılar yemek getürdiler beyregüñ karnın toyurdılar beyrek eydür

aganuzuñ başı ve gözi sadakası köhne kaftanuñuz var ise geyeyin dügüne varayın dügünde elüme kaftan verür gerü kaftanuñuz vereyim dedi vardılar beyregüñ kaftanı varımış buña verdiler aldı geydi boyı boyına beli beline kolı kolına yakışdı ulu kız kardaşı bunı beyrege beñzetdi kara kıyma gözleri kan yaş toldı soylamış görelüm hânum ne soylamış

kara kıyma gözlerüñ çöngelmeseyidi
agam beyrek deyeyidüm ozan saña
yüzüñi kara saç örtmeseyidi
agam beyrek deyeyidüm ozan saña
kunt kunt bileklerün sovulmasayıdı
agam beyrek deyeydüm ozan saña
apul apul yözişüñden
aslan gibi turışıñdan
kañrıluban bakışuñdan
agam beyrega beñzedürem ozan seni
sevindürüñ yerindürme ozan meni

dedi kız bir dahı soylamış eydür

bir zamân eytme ozan
agam beyrek gedeli ben ozan geldügi yok
egnümüzden kaftanumuz aldugı yok

başumuzdan keçelgenümüz aldugı yok
boynuzı burma koçlarımuz aldugı yok

dedi beyrek eydür

gördüñmi kızlar bu kaftanıla meni tanıdılar kalın oguz begleri dahı tanırlar dedi göreyim oguzda menüm dostum düşmenüm kimdür dedi kantanı sıyırdı götürdi kızlaruñ üstine atı verdi ne sen ne beyrek kalsun bir eski kaftan verüñüz benüm başum beynüm alduñuz deyüp vardı bir eski deve çuvalı buldı deldi boynına geçürdi gendüyi delülige bırakdı

sürdi dügüne geldi gördi dügünde güyegü oh atar kara göne oglı budak kazan beg oglı uruz begler başı yegenek gaflet koca oglı şer şemse'd-dîn kızuñ kardaşı deli karçar bile oh atarlar ıdı kaçan kim budag atsa beyrük elüñ var olsun dedi Uruz atsa elüñ var olsun der-idi yegenek atsa elüñ var olsun der idi şer Şemse'd-din atsa elüñ var olsun der idi güyegü atsa elün kurısun parmaklaruñ çürisün hey tonuz oglı toñuz der idi güyegülere kurbân ol der idi yalancı oglı yaltacuguñ acıgı tutdı eydür mere kavat oglı deli kavat saña düşermi maña bunun gibi söz söylemek gel mere kavat menüm yayumı çek yoh ısa şimdi boynuñ ururam dedi böyle degeç beyrek yayı aldı çekdi. kabzasından yay iki pâre oldı götüri öñine bırakdı daz yerde torgay atmaga yahşı dedi yalancı oglı yaltacuk yay ufandıgına katı kakıdı eydür

mere beyregüñ yayı vardur getürüñ dedi vardılar getürdiler beyrek yayı gördüginde yoldaşların añdı agladı eydür

tul tulada girdigüm tula dârî
duhar libi kodugum yagı yurdı
elümde kıl kişlüm
aygır mâlı aygır verüp aldugum
tozlu katı yayum
boga verüp aldugum
bogma kirişüm
buñlu yerde kodum geldüm
otuz tokuz yoldaşum iki argışum

dedi andan beyrük eydür

begler sizüñ 'ışkuñuza çekeyim yayı atayım ohı dedi meger güyeginüñ yüzügine nişân atarlar ıdı beyrek okıla yüzügi urdı pâreledi oguz begleri bunı göricek el ele çaldılar gülişdiler mazan beg bakup temâşâ eder idi âdem gönderdi beyregi kıgırdı delü ozan geldi baş endürdi bagır basdı selâm verdi beyrek eydür

alar sabâh sapa yerde dikilende ag ban evli
atlasıla yapılanda gök sayvânlu
tavla

tavla çekilende şehbâz atlu
çagıruban dâd verende yol çavuşlu
yaykandugında yag dögilende bol ni'metlü
kalmış yigit arhası
beze miskîn umudı
bayındır hânuñ güyegüsi
tülü kuşuñ yavrısı
türkistânuñ diregi
amıt suyınuñ aslanı
karaçaguñ kaplanı
koñur atuñ eyesi
hân uruzuñ babası
hânum kazan
ünüm añla sözüm diñle
alan sabâh turmışsın
ag ormana girmişsin
ag kavaguñ budagından
yırgayuban geçmişsin
cân bacugın egmişsin
okcugazın kurmışsın
adın gerdek komışsın
sagda oturan sag begler
sol kolda oturan sol begler
eşikdeki ınaklar
dibinde oturan hâs begler
kutlu olsun devletüñüz

dedi böyle degeç kazan beg eydür

mere delü ozan menden ne dilersin çetirli otakmı dilersin kul karavaşmı dilersin altun akçamı dilersin vereyim dedi beyrek eydür

sultânum meni kosañ da şölen yemegi üñ yanına varsam karnum açdur toyursañ dedi kazan eydür

delü ozan devletin depdi begler bugünki begligüm bunuñ olsun koñ nereye gederise getsün n'eylerisen eylesün dedi beyrek şölen yemeginüñ üzerine geldi karnın toyurdukdan soñra kazanları depdi dökdi çevürdi yahnınuñ kimini sagına kimini solına atar

sagdan gedeni sag alur soldan gedeni sol alur hakluya hakkı dege haksuza yüzi karalıgı dege

kazan bege haber oldı sultânum delü ozan hep yemegi dökdi dediler şimdi kızlar yanına varmak ister kazan eydür

mere koñ a kızlar yanına da varsun dedi beyrek kalkdı kızlar yanına vardı surnâcıları kovdı nakâracıları kovdı kimini dögdi kiminüñ başın yardı kızlar oturan otaga geldi eşigin aldı oturdı bunı gördi kazan begüñ hâtûnı boynı uzun borla kakıdı eydür

mere kavat oglı delü kavat saña düşermi bîtekellüf benüm üzerüme gelesin dedi beyrek eydür

hânum kazan begden maña buyruk oldı maña kimse tolaşmaz dedi borla hâtûn eydür

mere çünkim kazan begden buyruk olupdur koñ otursun dedi yene döndi beyrege eydür

mere delü ozan yâ maksûduñ nedir eydür

hânum maksûdum oldur ki ere varan kız kalka oynaya men kopuz çalam dedi

kısırça yenge derler bir hâtûn varıdı aña eyitdiler

mere kısırca yenge tur sen oyna ne bilür deli ozan dediler kısırca yenge turdı eydür

mere deli ozan ere varan kız menem dedi oynamaga başladı beyrek kopuz çaldı soyladı görelüm hânum ne soyladı eydür

and içmişem kısır kısraga bindügim yok
karavata vardugum yok
evüñüz ardında sarvanlar saña bakar anlar
büldür büldür gözlerinüñ yaşı akar
sen anlaruñ yanına vargıl
murâduñı anlar verür bellü bilgil
senüñile menüm işüm yok
ere varan kız kalka
kol saluban oynaya
men kopuz çalam

dedi kısırca yenge bul bu zevâl gelecek delü beni görmiş gibi söyler dedi vardı yerinde oturdı bu'uz boguzca fâtima derler bir hâtûn varıdı kalk sen oyna dediler kızuñ kaftanını geydi çal mere delü ozan ere varan kız menem oynayayım dedi delü ozan eydür

and içeyim bu kez bogaz kısraga bindügüm yok
karavata vardugım

yok
evüñüz adı derecük degülmiydi
itüñüz adı barak degülmiydi
senüñ aduñ kırk oynaşlı bogazca fâtima degülmiydi
dahı 'aybuñ açaram bellü bilgil

dedi senüñile menüm oyunum yok var yerüñe oturgıl ere varan yerinden tura ben kopuz çalam kol saluban oynaya dedi böyle degeç bogazca fâtima eydür

buy deli bogma çıkaracak olanca 'aybumuzı kakdı tur kız oynarısañ oynamazısañ cehennemde oyna beyrekden soñra başuña bu hâl gelecegin bilüridüñ dedi borla hâtûn eydür kız kalk oyna elüñden ne gelür dedi banı çiçek kırmızı kaftanın geydi ellerin yeñie çekdi gözükmesün deyü oyuna girdi eyitdi

mere delü ozan çaldı eydür

men bu yerden gedeli
delü olmışsın
delim agca karlar yagmış dize yetmiş
hân kızınuñ evinde

kul halâyık dükenmiş
laşraba almış suya varmış
bileginden on parmagını sovuk almış
kızıl altun getürüñ hân kızına tırnak yunuñ
'aybluca hân kızı ere varmak 'ayb oldı

bunı eşidicek banı çiçek kakıdı

mere delü ozan men 'ayblumıyam kim maña 'ayb koşarsın dedi gümüş gibi ag bilegin açdı elin çıkardı beyregüñ geçürdigi yüzük görindi beyrek yüzügi tanıdı burada soylamış görelüm hânum ne soylamış eydür

beyrek gedeli bam bam depe başına çıkduñmı kız
karmalatıp dört yanuña bakduñmı kız
kargu gibi kara saçuñ yolduñmı kız
kara gözden acı yaş dökdüñmi kız
güz alması gibi al yanaguñ yırtduñmı kız
sen ere varursın altun yüzük menümdür ver maña kız

dedi kız eydür

beyrek gedeli bam bam depe başına çıkdugum çok
kargu gibi kara saçum buldugum çok

güz alması gibi al yanagum yırtdugım çok
gelenile gedenden sordugum çok
vardı gelmez beg yigidüm hân yigidüm beyrek deyü
agladugum çok
sevişdügüm bamsı beyrek sen degülsin
altun yüzle senüñ degüldür
altın yüzükde çok nişân vardur
altun yüzügi isteriseñ nişânın söyle

dedi beyrek eydür

alan sabâh hân kızı yerümden turmadunmı
boz aygıruñ beline binmedümmi
senüñ evüñ üzerine sıgın geyik yıkmadummı
sen meni yanuña kıgırmaduñmı
senüñile meydânda at çapmadukmı
senüñ atuñı menüm atum geçmedimi
oh atanda men señün ohuñı yarmadummı
güreşde men seni basmadummı
üç öpüp bir dişleyüp
altun yüzügi bagmaguña geçürmedümmi
sevişdügüñ bamsı beyrek men degülmiyem

dedi böyle degeç kız tanıdı bildi kim byerekdür cübbesiyile çupasıyıla beyregüñ ayagına düşdi beyrege dâyeler kaftan geyürüp tonatdılar hemân kız sıçradı ata bindi beyregüñ atasına anasına muştulıga çapar getdi kız eydür

argap argap kara taguñ yıhılmışıdı
yüceldi âhır
kanlu kanlu sularuñ sogulmışıdı
çagladı âhır
kaba agacuñ kurımışıdı
yaşardı âhır
şehbâz atuñ karımışıdı
kulun verdi âhır
kızıl develerüñ karımışıdı
köşek verdi âhır
ag koyunuñ karımışıdı
kuzı verdi âhır
on altı yıllık hasretüñ oguluñ beyrek geldi âhır
kayın ata kayın ana muştulık maña ne verürsiz

dedi beyregüñ atası anası eydür

dilüñ içün öleyin gelincügüm
yoluña kurbân olayın gelincügüm
yalanısa bu sözlerüñ
gerçek ola gelincügüm
sag esen çıkup gelse
karşu yatan kara taglar
saña

yaylag olsun
sovuk sovuk suları
saña içit olsun
kulum halâyıgum
sana kırnak olsun
şehbâz atlarum
saña binit olsun
katâr katâr develerüm
saña yüklet olsun
agayılda agca koyunum
saña şölen olsun
altun akçam
saña harclık olsun
dünlügi altun ban evüm
saña gölge olsun
kara başum kurbân olsun saña gelincügüm

dedi bu mahalda begler beyregi getürdiler kazan beg eydür

muştulık bay bora beg ogluñ geldi dedi bora beg eydür

oglum ne idügin andan bileyim sırça parmagını kanatsun kanını destimâla dürtsün gözüme süreyin açılacak olurısa oglum beyrekdür dedi zîra aglamakdan gözleri görmez olmış idi destimâlı gözine silicek allân ta'âlânuñ kudretiyile gözi açıldı atası anası güvlediler beyregüñ ayagına düşdiler eydür

ogul dünlügi altun ban evümüñ kabzası ogul
kaza beñzer kızumuñ gelinümüñ çiçegi ogul
görür gözüm aydını ogul
tutar belüm kuvveti ogul
kalın oguz imrencesi cânum ogul

deyüben çok agladı allâhına şükürler eyledi

yalancı ogl yaltacuk bunı eşitdi beyregüñ korkusından kaçdı özini tana sazına saldı beyrek ardına düşdi kova kova saza düşürdi beyrek eydür

mere od getürüñ getürdiler sazı oda urdılar yaltacuk gördi kim yanar sazdan çıkdı beyregüñ ayagına düşdi kılıcı altından geçdi beyrek dahı suçından geçdi kazan beg eydür

gel murâduña yetiş beyrek eydür yoldaşlarumı çıkarmayınca hisârı almayınca murâda ermezem dedi kazan beg uguzına beni seven binsün dedi kalın oguz begleri anlandılar bayburd hisârına çapar yetdiler kâfirler dahı bunları karşuladılar kalın oguz begleri arı sudan âbdest aldılar ag alınların yere kodılar iki rekât namâz kıldılar adı görklü muhammedi yâd getürdiler gümbür gümbür nakâralar dögildi bir kıyâmet savaş oldı meydân tolu baş oldı şökli meliki bögürdübeni kazan beg atdan yere saldı kara teküri deli tundar kılıçladı yere saldı kar aslan meliki kara budak yere saldı derelerde kâfire kırgun girdi yedi kâfir begi kılıçdan geçdi beyrek yegenek kazan beg kara budak deli tundar kazan oglı uruz beg hisâra yöriyiş etdiler beyrek otuk tokuz yigidünüñ üzerine geldi anları sag ve esen gördi allâha şükr eyledi kâfirüñ kelîsâsın yıkdılar yerine mescid yapdılar keşîşlerden öldürdiler bañ bañlatdılar 'azîz tañrı adına kutbe okıtdılar

kuşuñ alakanını kumaşuñ arusını kızuñ gökçegini tokuzlama çargab çuha hânlar hânı bayındıra çıkardılar

bay bora begüñ oglancugı beyrek bay bîcân meliküñ kızın aldı ağ ban evine ag otagına gerü döndi dügüne başladı bu kırk yigidüñ birkaçına hân kazan birkaçına bayındır hân kızlar verdiler beyrek dahı yedi kız karındaşını yedi yigide verdi kırk yerde otak dikdi otuz tokuz kız tali'lü tâli'ine birer oh atdı otuz tokuz yigit yigit ohınuñ ardınca getdi kırk gün kırk gece toy dügün eylediler beyrek yigitleriyile murâd verdi murâd aldı

dedem korkud geldi sâdılık çaldı boy boyladı soy soyladı gâzî erenler başına ne geldügin söyledi bu oguzname beyregüñ olsun dedi yom vereyim hânum

kara taglaruñ yıkılmasun
gölgelice kaba agacuñ kesilmesün
ag sakallu babañ yeri uçmak olsun
ag bürçeklü añan yeri behişt olsun
ogulıla karındaşdan ayırmasun
âhır vaktda arı îmândan ayırmasun
amîn amîn deyenler dîdâr görsün
yıgışdursun dürişdürsin
günâhuñuzı adı görkli muhammed mustafa yüze suyına bagışlasun
hânum hey$kitap$, 3369) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 4, $kitap$Kazan Bey Oğlu Uruz Bey’in Tutsak Olması$kitap$, $kitap$bur gün ulaş oglı kazan beg yerinden turmış ıdı kara yerüñ üzerine otahların tikdürmiş idi biñ yerde ipek hâlîçası döşenmiş idi ala sayvân gökyüzine esenmiş idi toksan tümen genç oguz sohbetine deriliş idi agzı böyük humreler ortalıge salınmış ıdı tokuz yerde bâdiyeler kurılmış ıdı altun ayak surâhîler dizilmiş idi tokuz kara gözli örme saçlı elleri bileginden kınalı parmakları nigârlı bogazları birer karış kâfir kızları al şarâbı altun ayagıla kalın oguz beglerine gezdürürleridi her birinden ulaş oglı salur kazan içmiş idi çargab çargab çadır otak bagışlar ıdı katâr katâr develer bagışlar ıdı

oglı uruz karşusında yay söykenüp turur ıdı sag yanında kardaşı kara göne oturmuş ıdı sol yanında tayısı uruz oturmış ıdı kazan sagına bakdı kas kas güldi solına bakdı çok sevindi karşusına bakdı oglancugını urzuyı gördi elin eline çaldı agladı oglı uruza bu iş hoş gelmedi ilerü geldi diz çökdi babsına çagırup soylar görelüm hânum ne soylar eydür

ünüm añla menüm sözüm diñle agam kazan
saguña bakduñ kas kas güldüñ
solına bakduñ çok sevindüñ
karşuña bakduñ beni gördüñ agladuñ
sebeb nedür degil maña
kara başum kurbân olsun babam saña

dedi

demez olurısan kalkubanı yerümden men tururam
kara gözli yigitlerümi boynuma aluram
kan abkaza eline men gederem
altun haça men elümi başaram
pilon geyen keşîşüñ elin öpdüm
kara gözlü kâfir kızın men aluram
dahı senüñ yüzüñe men gelmezem
agladuguña sebeb ne degil maña
kara başum kurbân olsun agam saña

dedi kazan beg alaldı oglanuñ yüzine bakdı çagırup soylar görelüm hânum ne soylar kazan eydür

berü gelgil kulunum ogul
sagum ala bakdugumda kartaşum kara göneyi gördüm
baş kesüpdür kan döküpdür çündi alupdur

ad kazanupdur
solum ala bakdugumda tayum aruzı gördüm
baş kesüpdür kan döküpdür çüldi alupdur ad kazanupdur
karşum ala bakdugumda seni gördüm
on alt yaş yaşalduñ
bir gün ola düşem ölem sen kalasın
yay çekmenüñ oh atmadun baş kesmedüñ kan dökmedüñ
kanlu oguz içinde cüldi almaduñ
yarınki gün zamân dönüp ben ölüp sen kalıcak a
tâcum tahtum saña vermeyeler deyü
soñumı añdum agladum ogul

dedi uruz burada soylamış görelüm hânum ne soylamış eydür

a beg baba devece böyümişsin
köşekçe 'akluñ yok
depece böyümişsin
tarıca beynüñ yok
hüneri ogul atadanmı görürü ögrenür e
yohısa atalar oguldanmı ögrenür

kaçan sen beni alup kâfir serhaddına çıkarduñ kılıç çalup baş kesdüñ men senden ne gördüm ne ögrenem dedi kazan beg elin eline çaldı kas kas güldi eydür eydür a begler uruz hûb soyladı sekizidi begler siz yegünüz içüñüz sohbetüñüz tagıtmañuz men bu oglanı alayın ava gedeyin yedi günlik azugıla çıkayın oh atdugum yerleri kılıç çalup baş kesdügüm yerleri göstereyim kâfir serhaddına cızıglara aglagana gökçe taga aluban çıkayın soñra oglana gerek olun a begler dedi koñuz atın çekdürdi butun bindi üç yüz murassa' tonlu yigit soyladı boyına aldı kırk ala gözlü yigidün uruz boyına aldı kazan oglıın alup kara taglar üzerine ava çıkdı av avladı kuş kuşladı sıgın geyik yıkdı gök alañ görklü çemene çadır tikdi birkaç gün begeler ile yedi içdi meger başı açuk tatyan kal'esinden aksaka kal'esinden kâfirüñ câsûsı varıdı bunları görüp teküre geldi eydür

hay ne oturursın itüñi ulıtmayan çetügüñi mavlatmayan alpanlar başı kazan oglancuk ile sarhoş olup yatururlar dedi on altı biñ kara tonlu kâfir ata bindi kazunuñ üzerine ılgar yetdi bakdılar gördiler altı bölük toz endi kimi eydür geyik tozıdur kimi eydür yagı tozıdur kazan eydür

geyik olsa bir yâ iki bölük olurıdı bu gelen bilmiş oluñ yagıdur dedi toz yarıldı gün gibi şıladı deñiz gibi yaykandı meşe gibi karardı on altı biñ it üzemgili keçe börkli azgun dînli kızgun dilli kâfir çıka geldi kazan koñuz atın çekdürdi butun bindi oglı uruz cılavısını çekdürdi bedevî atın oynatdı karşu geldi eydür

berü gelgil agam kazan
deñiz gibi kararup gelen nedür
od gibi şılayup ılduz gibi parlayup gelen nedür
agız dilden beş kelime haber maña
kara başum kurbân olsun babam saña

dedi kazan eydür

berü gelgil arslanum ogul
kara deñiz gibi yaykanup gelen kâfirüñ leşkeridür
gün gibi şılayup gelen kâfirüñ başında ışıgıdır
ılduz gibi parlayup gelen kâfirüñ cıdasudur
azgun dînlü yagı kâfirdür ogul

dedi oglan eydür

ogul anuñiçün yagı derler ki biz anlara yetsevüz öldürürüz anlar bize yetse öldürür dedi uruz eydür

baba içinde beg yigitler öldürseler kan sorları da'vîlerlermi kazan eydür

ogul biñ kâfir öldürseñ kimse senden kan da'vîlerlermi kazan eydür

ogul biñ kâfir öldürseñ kimse senden kam da'vîlemez ammâ azgun dînlü kâfirdir hûb yerde tuş oldı velî maña sen yaman yerde duşak olduñ ogul dedi uruz burada soylamış görelüm hânum ne soylamış uruz eydür

berü gelgil agam kazan
kalkubanı yerümden bedevî atum
saklarıdum bugün içün
güni geldi
ag meydânda segirdüben senüñ içün
ala evzân sür cıdamı
saklarıdum bugün içün
güni geldi
kaba kadın geñ gögsinde oynadam senüñiçün
kara pulat üz kılıcum
saklarıdum bugün içün
güni geldi
sası dînlü kâfir başın kesdüreyim senüñiçün
egini bek demür tonum
saklarıdum bugüniçün
güni geldi
yeñ yakalar dikdüreyim senüñ içün
başumda kunt ışuklar
saklarıdum senüñiçün
güni geldi
kaba çomak altında yoguradım senüñ içün
kırk yigidüm
saklarıdum bugün içün
güni geldi
kâfir başın kesdüreyim senüñ içün

aslan adum
saklarıdum senüñ içün
yaka tutup kâfirile ugraşayım senüñiçün
agız dilden birkaç kelime hâber maña
kara başum kurbân olsun agam saña

kazan burada soylamış görelüm hânum ne soylamış kazan eydür

ogul ogul ay ogul
menüm ünüm añla sözüm diñle
ol kâfirüñ üçin atup birin yarmaz okçısı olur
hey demedin başlar kesen cellâdı olur
âdem etin yahnı kolan aşbâzı olur
sen varası kâfir degül
kalkubanı yerümden men turayım
koñuz atuñ beline men bineyim
gelen kâfir menümdür men varayım
kara pulat üz kılıcum çalayın
azgun dînlü kâfirdür başların keseyin
döne döne savaşayın
döne döne çigişeyin
kılç çalup baş kesdügüm görgil ögrengil
kara başuña düşende gereklüdür

dedi uruz

burada soylamış görelüm hânum ne soylamış eydür

a beg baba eşidürem
ammâ 'arafânda erkek kuzı kurbân içün
baba ogul kazanur ad içün
ogul da kılıç kuşanur baba gayretiyiçün
menüm de başum kurban olsun senüñiçün

dedi kazan burada soylamış görelüm hânum ne soylamış kazan eydür

ogul ogul ay ogul
yagıya girüp baş kesmedüñ
âdam öldürüp kan dökmedüñ
ala gözlü kırk yigidi boyuña algıl
gögsi güzel kaba taglar başına çıkgıl
menüm savaşdugum menüm dögişdügüm
menüm çigişdügüm menüm kılıçlaşdugum
görgil ögrengil ve hem bize pusu olgıl ogul

dedi uruz babasınuñ sözin sımadı kaydup gerü döndi yerden yüce taglar başına yoldaşların alup çıkdı ol zamânda ogul ata sözin iki eylemezidi iki eylese ol oglını kabûl eylemezleridi uruz geñ yaklandı süñüsin sançdı turdı

kazan beg gördi ki kâfir katı yaklandı atından endi ari âbdest aldı ag alnın yere kodı iki rek'at namâz kıldı adı görklü muhammedi yâd getürdi kara dînlü kâfire göz karartdı haykırdı at saldı karşu vardu kılıç urdı gümbür gümbür tavullar çalındı burması altun tuç borılar çalındı ol gün cılasun yeg erenler döne döne savaşdı ol gün kara pulat üz kılıçlar çalındı ol gün kargu dillü kayım ohlar atıldı ala evren sür cıdalar süsildi ol gün nâmerdler muhânnatlar sapa yer gözetdi ol gün baka baka kazan oglı uruzuñ 'ışkı geldi eydür

berü gelüñ kırk yoldaşum
size kurbân

olsun menüm başum

görürmisiz agam kazan baş kesdi kan dökdi oglan uşak yemek yemekçe gelmez dedi babam bu kâkirleri esirgemiş gibi meni seven yigitlerüm ne turursız kâfirüñ bir ucına depelüm dedi kara koçın oynaddı uruz kâfirüñ sagına at depdi sağlı sollı kâfiri hûb tagıtdı sanasın kim tar yolda tolu düşdi yâ kara kazuñ içine şâhin girdi kâfirüñ uçını basdı tagıtdı azgun dînlü kâfir buñaldı oha girdi kovulan kimse oglanuñ bedevî atın ohlatu lar at yıhıldı kâfirler uruzuñ üzerine çöhdi uruzuñ kırk yigidi atdan endi ala kalkan bagını kısa dügdiler kılıç sıyırdılar uruzuñ üzerine çok savaşdılar kalaba korhudur derin olsa baturur babnuñ umûdı olmaz sagın solın uruzuñ çevürdiler kırk yigidin şehîd etdiler oglanuñ üzerine düşdiler tutdılar karusından ag ellerin bagladılar kıl urgan ag boynına takdılar yüzi üzerine saluban süridiler ag etinden kan çıkınca oögdiler baba deyü aglatdılar ana deyü bozlatdılar eli baglu boynı baglu yüzi üzerine salup aldılar yöriyü verdiler uruz tutsak oldı

kazanuñ haberi yok eyle sandı kim yagı yaşıldı at cılavısın dönderdi gerü döndi geldi oglını kodugı yerde bulımadı a begler oglan kancaru getdi ola dedi begler eydür

oglan kuş yürekli olur kaçup anasına getmişdür dediler kazan karardı dutdı eydür

begler bize bir kür ogıl vermiş varayın anı anası yanından alayın kılıcıla pâreleyeyin altı bölük edeyin altı yoluñ ayırdında bıragayın bir dahı kimse yazı yerde yoldaş koyup kaçmaya dedi dahı koñur atın ökçeledi yola girdi evine geldi hân kızı boyı uzun borla hâtuñ kazanuñ geldügin eşitdi atdan aygırdan deveden bugra koyundan koç kırdurdı oglancugumuñ ilk avıdur kanlu oguz beglerin toylayayım dedi hân kızı gördi kim kazan gelür yumurlanup yerinden örü turdı samur cübbesin egnine aldı kazana karşu geldi kapak kaldurdı kazanuñ yüzine togrı bakdı sagılan solına göz gerdürdi oglancugını uruz görmedi kara bagrı sarsıldı dom yüregi oynadı kara kıyma gözleri kan yaş toldı kazana soylamış görelüm hânum ne soylamış eydür

berü gelgil salur begi salur gözki

başum

bahtı evüm tahtı
hân babamuñ güyegüsi
kadın anamuñ sevgüsi
atam anam verdügi
göz açuban gördügüm
göñül verüp sevdügüm
beg yigidüm kazan
kalkubanı yerüñden örü turduñ
ogluñıla yelisi kara kazılık atuñ butun bindüñ
boynı uzun bedevî geyigin alup yıkduñ
semüz etüñ yükletdüñ gerü döndüñ
iki varduñ bir gelürsin yavrum kanı
karañu dünde buldugum oglum kanı
bir bebegüm görinmez bagrum yanar
asılan asılan kayalardan
kazan oglan uçurduñmı
talı sazuñ aslanına yedürdüñmi
ag ellerin karusından baglatdunmı
kâfir öñince yöritdüñmi
dili damagı kurıyup dört yanına bakdurduñmı
kara gözden acı yaşın dökdürdüñmi
kadın ana beg baba deyü bolatduñmı

dedi gene soylamış eydür

ogul ogul

ay ogul ortacum ogul
karşu yatan kara tagum yüksegi ogul
karañulıca gözlerüm aydını ogul
sâm yelleri esmedin kazan kulagum çıñlar
sarımsak otın yemedin kazan içün göyner
sarı yılan sokmadın agca tenüm kalkar şişer
kurımışça gögsümde südüm oynar
yalıñuzca ogul görinmez bagrum yanar
yalıñuz ogul haberin kazan değil maña
demez olurısañ yana göyine kargaram kazan saña

dedi anası bir soy dahı soyladı eydür
<poem>
kargu cıda oynadanlar
vardı geldi
altun cıda oynadana
yâ rab n'oldı
kara koç ata binenler
vardı geldi
bedevî atlu bir ogula
ya râb n'oldı
töker geldi nâyib geldi
yalıñuz bir ogula
yâ rab n'oldı
yalıñuz ogul haberin kazan deil maña
demez olsañ yan yana kargaram

a kazan saña

dedi bir dahı soylamış

kuru kuru çaylara su saldum
kara tonlı derveşlere nezir verdüm
yanuma al bakdugumda konşuma eyü bakdum
umanına usanına aş yedürdüm
aç görsem toyurdum yalıncak görsem tonatdum
dilek ile bir oglı gücile buldum
yalıñuz ogul haberin a kazan değil maña
demez olsañ yana göyine kargaram kazan saña

dedi bir dahı soylamış

karşu yatan kara tagdan bir ogul uçurduñısa
degil maña
külüngile yıkdurayım
kanın akan yügrük sudan bir ogul uçurduñısa
degil maña
tamarların sogıldayım
azgun dînlü kâfirlere bir ogul tutdurduñısa
degil maña
hân babamuñ yanına men varayın
agır leşker bol hazîne alayın
pârelenüp kazılık atumdan enmeyince
yeñümile alca kanum silmeyince
kol

but olup yeryüzine düşmeyince
yalıñuz ogul haberin almayınca
kâfir yollarında dönmeyeyim

dedi

yohısa a kazan ayagumdan sermûze atayınmı
kara tırnak ag yüzüme çalayınmı
güz alması gibi al yañaklarum yırtayınmı
çenberüme alca kanum dökeyinmi
agır şîven senüñ orduña komayınmı
ogul ogul deyübeni bozlayayınmı
kaytabanda kızıl deve bundan gençdi
torumları bundan bozlayup bile geçdi
torumcugum aldurmışam bozlayayınmı
kara koçda kazılık at bundan geçdi
kuluncugum aldurmışam kişneyeyimmi
agayılda agca koyun bundan geçdi
kuzucagı meñrişüp bile geçdi
kuzıcagum aldurmışam meñriyeyinmi
ogul deyü bozlayayınmı

dedi bir bir dahı soylamış

kalkubanı yerümden turam deridüm
yelisi kara kazılık atuma biner deridüm
kalın oguz içine girem deridüm

ala gözlü gelin alam deridüm
kara yerde ag otaglı dikem deridüm
yöriyübeni ogulı o uludege geçürem deridüm
murâdıla maksûda ergürem deridüm
murâda yetürmedüñ meni
kara başum karışı tutsun kazan seni
bir nebegüm görinmez bagrum yanar
n'eyledüñ degil maña
demez olsañ yana göyne kargaram kazan saña

dedi anası oglanuñ böyle degeç kazanuñ 'aklı başından getdi kara bagrı sarsıldı dom yüregi oynadı karañulı gözleri kan yaş toldı eydür

görklüm ogul gelse sendenmi sorarıdum korhma kayurma avdadur avda kalan ogul içün kayurmagıl yedi gün ben kazana mühlet vergil yerde ise ogulı çıkırayın gökde ise endüreyim bulurısam buldum bulmazısam tañrı verdi tañrı aldı n'eyleyeyin kara şîven senüñile bile eyleyeyin dedi hân kızı eydür

kazan oglan avda idügin andan bileyin kim yorgun atuñıla gedilmiş cıdañıla ardına düşesin dedi

kazan gerü döndi geldügi yolı öline alup yortdı dün katdı atası tuymadın el altından buyurdı toksan tümen genç oguz ardınca gelsün oglan tutsakdur begler bilsün dedi ol geldi ki yagı basılmışıdı gördi oglınuñ ala gözlü kırk yigidi kırılmış bedevî atın oglınuñ ala gözlü kırk yigidi kırılmış bedevî atın oglanuñ ohlanmış yatur leş arasında oglançugı leşin bulmadı altunluca kamçısın buldı yakîn bildi kim oglı kâfire tutsakdur agladı

kara tagum yüksegi ogul
kanlu suyum taşkunı ogul
kocalıgum vaktı aldurdugum yalıñuz ogul

dedi bozladı kâfirüñ izin izledi

katlu kara dervendde kâfir dahı konmış idi oglana kara kepenek geydürmişleridi kapu eşigi üzerinde arkurı bırakmışlarıdı giren basar çıkan basarıdı karı düşmen tatr oglı elümüze düşmen tatar oglı elümüze girmişiken cezâyıla öldürelüm kapu eşigi üzerinde arkurı komışlarıdı bu mahalda hân kazan yetdi

koñuz atın oynatdı kâfir kazanuñ geldügin gördi ürkdi kim atın biner kim cevşen geyer oglan başını kaldurdı eydür

mere kâfir ne hâldur kâfir eydür

babañ geldi tutalum derüz oglan eydür

amân mere kâfir amân

tañrınuñ birligine yokdur gümân

kâfirler oglana amân verdiler elin çözdiler gözin açdılar babasına oglan karşu geldi soyla görelüm hânum ne soylamış uruz eydür

berü gelgil a beg baba
nerede bildüñ menüm tutsak oldugum
ag ellerüm arduma baglandugın
kıl sicim ağ

boynuma takıldugın
kara gözlü yigitlerüm kırıldugın
sen gelmedin baba kâfirler tanışdılar
koñuz atlu kazanı tutuñ
karusından ag ellerini baglañ
gâfillüce görklü başın kesüñ
alca kanın yeryüzine döküñ
oglıyıla ikisini bir yerden öldürüñ
ocagını söyindürüñ deyü söyleşdiler
hânum baba korharam
segirdüriken koñuz atuñ sürçdüresin
savaşdügin vaktın gendüñi tutdurasın
gâfillüce güzel başuñ kesdüresin
ag bürçeklü anam ogul deriken
başum bahtı kazan deyü agladasın
kayduban baba gerü döngil
altun ban evüñe sürüp vargıl
karıcuk olmış anamı sızlatmagıl
ogul içün ata ölmek 'ayb olur
yaradan hakkıyiçün baba kayda döngil
eve vargıl
karıcuk anam saña

karşu gelse meni saña sorsa
baba togrı haber vergil
gördüm senüñ oglun tutsak degil
karusından ag elleri baglu degil
kara kıldan sicim boynına takılu degil
kara toñuz tamında yatur degil
kıl kepenek boyuncıgın sürer degil
agız lukagu topuçagın döger degil
yanmış arpa etmegi acı sogan öyüni degil
menüm anam menüm içün kayurmasun
bir ay baksun
bir ayda varmazısam iki ay baksun
üç ayda varmazısam öldügümi ol vakt bilsün
aygır atum bogazlayup aşum versün
yad kızı helâluma destûr versün
baña tutan gerdege ayruk girsün
anam menüm içün gök geyüp kara sarınsun
kalın oguz elinde yasum tutsun
menüm başum senüñ yoluña kurbân olsun
gerü dön baba

dedi

oglan bir dahı soylamış görelüm hânum ne soylamış

karşu yatan kara daglar ister olsa
el bayılur
kanlu kanlu sular esen olsa
kanın düşer
kara koç atlar esen olsa
kulun togar
kaytabanda kızıl deve esen olsa
torun verür
agayılda agça koyun esen olsa
kuzı verür
beg erenler esen olsa
oglı togar
sen esen ol anam esen olsun
menden yegrek kâdir size ogul vere
ag südini anam maña helâl eylesün
savaşmagıl kayda döngil baba gerü

dedi hân kazan burada soylamış görelüm hânum ne soylamış eydür

ogul ogul ay ogul
karşu yatan kara tagum yüksegi ogul
güçlü belüm kuvveti cânum ogul
karañulu gözlerüm aydını ogul
alar tañıla yerümden turdugum senüñiçün
koñur atum yorıltmışam senüñ içün

ag tutma kir ekletdi senüñiçün
menüm başum kurbân olsun
cânum ogul senüñiçün
sen gedeli aglamagum
gökde iken yere endi
gümbür gümbür tavullar dögilmedi
agır ulu dîvânum sürilmedi
seni bilen beg ogulları
ag çıkardı kara geydi
kaza beñzer kızum gelinüm
ag çıkardı kara geydi
karıçuk anañ kan yaş dökdi
ag sakallu babñ buñlu oldı
kayduban buradan ogul eve varsam
agca yüzlü anañ karşu gelüp ogul dese
ag elleri ardına baglu deyeyinmi
ag boynında kıl urgan takılu deyeyinmi
kâfir yanınca yabak yörir deyeyinmi
menüm nâmûsum kanda vara ogul

dedi

kıl kepenek boyunçugın şürer deyeyinmi
agı bukagu topuçagın döger deyeyinmi
arpa etmegi acı soganöyüncügi deyeyinmi

kazan gene eydür

karşu

yatan kara taglar karısa
otı bitmez el yapılmaz
akındılı görkli sular karısa
kara taşmaz
kaytabanlar karısa
körüm demez
kara koçlar karısa
kulun vermez
er yigitler karısa
oglı togmaz
babañ karı ananñ karı
senden yegrek kâdir bize ogul vermez
dahı senüñ yerüñ tutabilmez
âsûmanlu gökde kara bulut oluban
kâfirüñ üzerine güzleyeyim
ag yıldırım olup şakıyayım
kâfiri kamış gibi od oluban yandurayım
tokuzını birbirine saydurayım
urışmadın dögişmedin 'alemi toldurayım
yaradan allâhdan meded

dedi koñuz atından yere endi akup geden sudan âbdest aldı ag alnını yere kodı namâz kıldı agladı kadir tañrıdan hâcet diledi yüzin yere sürdi muhammede salavât getürdi deve gibi kükredi arslan gibi añradı na'ra urup haykırdı yapa yalıñuz kâfire at depdi kılıç urdı döne döne bir zamân yahşı savaş eyledi kâfiri alam dedi alamadı bir sa'atda kâfire üç kerre at depdi nâgâh gözi kapagına kılıç tokındı kara kanı şorladı gözine endi özin sarp yerlere saldı görelüm emdi yaradan n'eyler

meger hânum bonı uzun borla hâtun oglancugını añdı karârı kalamdı kırk ince bellü kız oglanıyıla kara aygırını tartdurdı butun bindi kara kılıcın kuşandı başum tâcı kazan gelmedi deyü izin izledi getdi gelü gelü kazana yakın geldi kazan helâlını tanımadı hân kızı kazanuñ üzerine geldi eydür

kara aygıruñ cılavısını maña tartgıl yigit
tike tutup yüzüme bakgıl yigit
altuñdagı kara aygırı maña vergil yigit
elüñdeki sür cıdañı

yanuñdagı gök pûlâduñı maña vergil yigit
bu gönümde umud olgıl maña
kala ölge vereyim saña

dedi hâtûn eydür

karşum ala yigit meni ne mañlarsın
geçmiş menüm günümi ne añdurursın
kalkubanı yerinden turan kazan
kara göz anuñ beline binen kazan
ılgayuban kara tagum yıkan kazan
gölgesince kaba agacum kesen kazan
bıçak alup kanadlarum kıran kazan
yalıñuzca oglum uruza kıyan kazan
at üstinde eglenmeyüp yortan kazan
senüñ bilüñ ölmiş
üzengüye dirmeyen dizüñ ölmiş
hân kızı helâlüñi tanımayan gözüñ ölmiş
buñalmışsan saña n'olmış
çal kılıcuñ yetdüm kazan

dedi bu mahalda oguz erenleri bir bir yetdi görelüm hânum kimler yetdi

kara dere agzında kadir veren
kara boga derisinden beşigünüñ yapugı olan
acıgı tutanda kara taşı kül eyleyen
kara

bıyıgın yedi yerde eñsesinde dügen
kazan kartaşı kara göne
çapar yetdi
çal kılıcuñ kardaş kazan yetdüm dedi

anuñ ardınca görelüm hânum kimler yetdi

demür kapu dervendeki
demür kapuyı kapup alan
altmış tutam ala götderinüñ uçında er bögürden
kazan gibi pehlevânı bir savaşda üç kerre atdan yıkan
kıyan selcük oglı delü tundar
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi

anuñ ardınca görelüm kimler yetdi

varuban destürsuzca bayındır hânuñ yagısın basan
altmış biñ kâfire kan kusduran
gaflet koca oglı şer şemse'd-dîn
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi

Anuñ ardınca görelüm kimler yetdi

parasaruñ ardınca görelüm kimler yetdi
parlayup uçan
at alaca

gerdegine karşu gelen
kalın oguz imrencesi
kazan begüñ yıtagı
boz aygırlu beyrek
çapar yetdi
çal kılıcuñ hânum kazan yetdüm dedi

anuñ ardınca görelüm kimler yetdi

çayak baksa çalımlu
kara kuş erdenlü
kur kurma kuşaklı
kulagı altun küpeli
kalın oguz yeglerini bir bir atdan yıkan
kazılık koca oglı beg yegenek
çapar yetdi
çal kılıcuñ agam kazan yetdüm dedi
anuñ ardınca görelüm kimler yetdi
yigirmi dört boyın uhşayan deli tundaz yetdi
anuñ ardınca biñ kavum başları döger yetdi
anuñ ardınca biñ bügdüz başları emen yetdi
anuñ ardınca tokuz koca başları aruz yetdi

saydukumça oguz begleri dükense olmaz kazanuñ begleri hep yetdi üzerine yıgnak oldı arı sudan âbdest aldılar iki rek'at namâz kıldılar adı görklü muhammede salavât getürdiler bîtekellüf kâfire at saldılar kılıç urdılar ol gün cigerinde olan er yigitler belürdi on gün nâmerdler sapa yer gözetdi bir kıyâmet savaş oldı meydân tolıu baş oldı kıyâmetüñ bir güni oldı beg nökerden nöker begden ayrıldı oguz begler ile tundar saga depdi çılasun yigitlerile kara budak sola depdi kazan gendü düpe depdi tekür ile sökli melike hâvale oldı bögürdübeni atdan yere saldı alca kanın yer üzerine dökdi sag tarafda kara tüken melike tundar karşu geldi kılıçladı yere saldı sol tarafda bogacuk melike kara budak karşu geldi sançubanı yere çaldı depretmedin başın kesdi boyı uzun borla hâtun kara tugın kara tugın kâfirüñ kılıçladı yere saldı tekür alındı kâfir kaçdı derelerde kâfire kırgun girdi on beş biñ kâfir kimi kırıldı kimi tutıldı

kazan oglı üzerine geldi endi elin çözdi kuca kuca ata ile ogul görişdi üç yüz yigit oguzdan şehîd oldı kazan oglancugın kartardı gerü döndi gaza mübârek oldı oguz begleri toyum oldı agcakala sürmelüye gelüp kazan kırk otak dikdürdi yedi gün yedi gece yeme içme oldı kırk evli kulıla kırk câriye glı başına çevürdi azâd eyledi cılasun erenlere kara ölge verdi cübbe çuka verdi

dedem korkut gelüben sadılık çaldı bu oguznameyi düzdi koşdı böyle dedi

emdi kanı dedügüm beg erenler
dünyâ menüm deyenler
ecel aldı yer gizledi
Kânî dünyâ kime kaldı gelimli gedimli dünyâ
âhıret soñ ucı ölümli dünyâ
yom vereyim hânum
yerlü kara taguñ yıkılmasun
gölgelice kaba agacuñ kesilmesün
kamın akan görklü suyuñ kkurımasun
kanadlaruñ ucı kırılmasun
kâdir seni nâmerde muhtac etmesün
çapariken ag boz atuñ büdremesün
çalışanda kara pulat üz kılıcuñ gedilmesün
allâh veren ümedüñ üzilmesün
âhır soñı arı îmândan ayırmasun
ag altuñda beş kele du'â kılduk kabûl olsun
yıgışdursun dürişdürsün
günâhuñuzı adı görklü muhammede bağışlasuñ
cânum hey$kitap$, 1921) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 5, $kitap$Duha Koca Oğlu Deli Dumrul$kitap$, $kitap$meger hânum oguzda duha koca oglı deli domrul derleridi bir er var idi bir kur çayuñ üzerine bir köpri yapdurmışıdı geçenden otuz üç akça alurıdı geçmeyeninden döge döge kırk akça alurıdı bunı neçün böyle ederidi anuñ içün ki menden deli menden güçli er varmıdur ki çıka menüm ile savaşa der idi menüm erligüm bahâdurligüm cılasunligüm yigitligüm rûma şâma gede çavlana deridi meger bir gün köprisinüñ yamacında bir bölük oba konmışıdı ol obada bir yahşı hûb yigit sayru düşmişidi allâh emriyile ol yigit öldi kimi ogul deyü kimi kartaş deyü agladı ol yigit üzerine muhkem kara şîven oldı negâhından deli domrul çapar yetdi eydür mere kavatlar ne aglarsız menüm köprüm yanında bu gavgâ nedür neye şîven edersiz dedi eyitdiler

hânum bir yahşı yigidümüz öldi aña aglaruz dediler deli domrul eydür

mere yigidüñüzi kim öldürdi eyitdiler

va'llâhi beg yigit allâh ta'âlâdan buyruk oldı al kanatlu 'azrâ'îl ol yigidüñ cânın aldı deli domrul eydür

mere 'azrâ'îl dedügüñüz ne kişidür kim âdamuñ cânın alur yâ kâdir allâh birligüñ varlığuñ hakkıyiçün 'azrâ'îli menüm gözüme göstergil savaşayım çigişeyim dürişeyim yahşı yigidüñ cânın kurtarayım bir dahı yahşı yigidüñ cânın almaya dedi kayıtdı döndi deli domrul evine geldi

hak ta'âlâya domruluñ sözi hoş gelmedi bak bak mere deli kavat menüm birligüm bilmez birligüme şükür kılmaz menüm ulu dergâhumda geze menlik eyleye dedi 'azrâ'île buyuruk eyledi kim yâ 'azrâ'îl var ol dahı deli kavatuñ gözine görüngil beñzini sarartgıl dedi cânını hırtlatgıl algıl dedi deli domrul kırk yigidilen yeyüp içüp otururiken negâhından 'azrâ'îl çıka geldi 'azrâ'îli ne çavuş gördi ne kapucı deli domruluñ görür gözi görmez oldı tutar elleri tutmaz oldı dünyâ 'âlem deli domruluñ gözine karañ oldı çagırup deli domrul soylar görelüm hânum ne soylar eydür

çâre ne heybetlü kocasın
kapucılar seni görmedi
çavuşlar seni tuymadı
menüm görür gözlerüm görmez oldı
tutar menüm ellerüm tutmaz oldı
ditredi menüm cânum cûşa geldi
altun ayagum elümden yere düşdi
agzum içi buz gibi
süñüklerüm tuz gbi oldı
mere sakalcugı agca koca
gözcügezi

çönge koca
mere ne heybetlü kocasın degil maña
kadam belâm tokınur bugün saña

dedi böyle degeç 'azrâ'îlüñ acıgı tutdı eydür

mere deli kavat
gözüm çönge idügin ne begenmezsin
gözi gökçek kızlaruñ gelinlerüñ
cânın çog almışam
sakalum agardugın ne begenmezsin
ag sakallu kara sakallu yigitlerüñ
cânın çog almışam
sakâlum agardugınıñ ma'nâsı budur

dedi mere deli kavat ögitüridüñ der idüñ al kanatlu 'azrâ'îl menüm elüme girse öldürteydüm yahşı yigidüñ cânın anuñ elinden kurtaraydum deridüñ emdi mere deli geldüm ki senüñ cânuñ alam verürmisin yohısa menümile ceng edermisin dedi deli domrul eydür

mere al kanatlu 'azrâ'îl senmisin dedi evet menem dedi bu yahşı yigitlerüñ cânını senmi alursın dedi evet men alurum dedi deli domrul eydür

mere kapucılar kapuyı kapañ dedi mere 'azrâ'îl men seni geñ yerde isteridüm tar yerde eyü elüme girdiñ olamı dedi men seni öldüreyim yahşı yigidüñ cânın kurtarayım dedi kara kılıcın sıyırdı eline aldı 'azrâ'îli çalmaga hamle kaldı 'azrâ'îl bir gögercin oldı pencereden uçdı getdi âdemîler evreni deli domrul elin eline çaldı kas kas güldi eydür

yigitlerüm 'azrâ'îlüñ gözini eyle korhutdum ki geñ kapuyı kodı tar bacadan kaçdı çünki menüm elümden gögercin gibi kuş oldı uçdı mere men anı kormıyam togana aldurmayınca dedi turdı atına bindi şâhinin eline aldı ardına düşdi bir iki gögercin öldürdi döndi evine geli yoruriken 'azrâ'îl atınuñ gözine görindi at ürkdi deli domrulı götürdi yere urdı kara başı buñaldı buñlu kaldı ag gögsinüñ üzerine 'azrâ'îl basup kondı bayayırlarıdı şimdi hırlamaga başladı eydür

tañrınuñ birligine yokdur gümân
men seni böyle bilmez idüm
ogurlayın cân alduguñ tuymaz idüm
dögmesi böyük bizüm taglarumuz olur
ol taglarumuzda bâglarumuz olur
ol bâglaruñ kara salkumları üzümi olur
ol üzümi sıkarmar al şarâbı olur
ol şarâbdan içen esrük olur
şarâbluyıdum tuymadum
ne söyledüm bilmedüm
bilige usanmadum
yigitlige toymadum
cânum alma 'azrâ'îl meded

dedi 'azrâ'îl eydür

mere deli kavat maña ne yalvarursın allâh ta'âlâya yalvar menüm de elümde ne var men dahı yumış oglanıyam dedi deli domrul eydür

yâ pes cân veren cân alan allâh ta'âlâmıdur belî odur dedi döndi 'azrâ'île yâ pes sen ne eylemeklü kadâ sen aradan çıkgıl men allâh ta'âlâyıla haberleşeyim dedi deli domrul burada soylamış görelüm hânum ne soylamış eydür

yücelerden yücesin
kimse bilmez necesin
görklü tañrı
nece cahiller seni gökde arar yerde ister
sen hod mü'minler göñlindesin
dâyim turan cebbâr tañrı
bâkî kalan settâr tañrı
menüm cânumı alur olsañ sen algıl
'azrâ'île almaga komagıl

dedi allâh ta'âlâya deli domruluñ burada sözi hoş geldi 'azrâ'île nidâ eyledi kim çün deli kavat menüm birligüm bildi birligüme şükür kıldı yâ 'azrâ'îl deli domrul a cân yerine cân bulsun anuñ cânı azâd olsun dedi 'azrâ'îl eydür

mere deli domrul allâh ta'âlânuñ emri böyle oldı kim deli domrul câni yerine cân bulsun anuñ cânı azâd olsun ve dedi deli domrul eydür

men nece cân bulayım meger bir koca babam bir karı anam var gel gedelüm ikisinden biri bolay ki cânın vere algıl menüm cânumı kogıl dedi

deli domrul sürdi babası yanına geldi babasınuñ elin öpüp soylamış görelüm hânum ne soylamış eydür

ag sakallu 'azîz 'izzetlü cânum baba
bilürmisin neler oldı
küfür söz söyledüm
hak ta'âlâya hoş gelmedi
gök üzerinde al kanatlu 'azrâ'île emr eyledi
uçup geldi agca menüm gögsümi basup kondı

hırıldadup tatlu cânum alur oldı
bab senden cân dilerem verürmisin
yohısa ogul deli domrul deyü aglarmısın

babası eydür

ogul ogul ay ogul
cânum pâresi ogul
togdugunda tokuz bugra öldürdügüm aslan ogul
dünlügi altun ban evümüñ kabzası ogul
kaza beñzer kızumuñ gelinümüñ çicegi ogul
karşu yatan kara tagum geregise
söyle gelsün 'azrâ'îlüñ yaylası olsun
sovuk sovuk bıñarlarum geregise
aña içit olsun
tavla tavla şehb3az atlarum geregise
aña binit olsun
katâr katâr develerüm geregise
aña yüklet olsun
agayılda agca koyunum geregise
kara mudbak altında anuñ şöleni olsun
altun gümüş pûl geregise
aña

harclık olsun
dünya şîrîn cân'âzîz
cânumı kıyabilmen bellü bilgil
senden 'azîz senden sevgilü anañdur
ogul anaña var

dedi deli domrul babasından yüz bulmayup sürdi atasına geldi eydür

ana bilürmisin neler oldı
gökyüzinden al kanatlu 'azrâ'îl uçup geldi
agça menüm gögsümi basup kondı
hırladup cânum alur oldı
babamdan cân diledüm ama vermedi
senden cân dilerem ama cânuñ maña verürmisin
yohısa 'ogul deli domrul deyü aglarmısın
acı tırnak ag yüzüñe çalarmısın

dedi anası burada soylamış görelüm hânum ne soylamış anası eydür

ogul ogul ay ogul tokuz ay tar

karnumda götürdügüm ogul
tolama beşiklerde beledügüm ogul
on ay deyende dünyâ yüzine getürdügüm ogul
tolap tolap ag südümi emzürdügüm ogul
agca burclu hisârlarda tutılayıduñ ogul
sası dînlü kâfir elinde tutsak olayıduñ ogul
altun akça gücine salubanı seni kurtarayıdum ogul
yaman yere varmışsın vara bilmen
dünyâ şîrîn Cân 'âzîz
cânumı kıyabilmen bellü bilgil

dedi anası dahı cânın vermedi böyle degeç 'azrâ'îl geldi deli domruluñ cânın almaga deli domrul eydür

mere 'azrâ'îl amân

tañrınuñ birligine yokdur gümân 'azrâ'îl eydür

mere deli kavat dahı ne amân dilersin ag sakallu babañ yanına varduñ can vermedi ag bürçeklü anañ yanına varduñ cân vermedi dahı kim verse gerek dedi deli domrul eydür

hasretüm vardur bulışayım dedi 'azrâ'îl eydür

mere deli hasretüñ kimdür eydür

yad kızı helâlum var andan menüm iki oglancugım var emânetüm var ısmarlaram anlara andan soñra menüm cânum alasın dedi sürdi helâlı yanına geldi eydür

bilürmisin neler oldı
gökyüzinden al kanatlu 'azrâ'îl uçup geldi
agça menüm gögsümi basup kondı
tatlı menüm cânumı alur oldı
babama ver dedüm cân vermedi
anama vardum cân vermedi
dünyâ şîrîn cân tatlu dediler
emdi yüksek yüksek kara taglarum
saña yaylak olsun
sovuk sovuk sularum
saña içit olsun
tavla tavla şehbâz atlarum
saña binit olsun
dünlügi altun ban evüm
saña

gölge olsun
katâr kâtar develerüm
saña yüklet olsun
agayılda agca koyunum
saña şölen olsun
gözüñ kimi tutarısa
göñlüñ kimi severise
sen aña vargıl
iki oglancugı ögsüz komagıl

dedi avrat burada soylamış hânum ne soylamış eydür

ne dersin ne soylarsın
göz açup gördügüm
göñül verüp sevdügüm
koç yigidüm şâh yigidüm
tatlu damag verüp sorışdugum
bir yasdukda baş koyup emişdügüm
karşu yatan kara tagları
senden soñra men n'eylerem
yaylar olsam
menüm görüm olsun
sovuk sovuk sularuñ içer olsam
menüm kanum olsun
altun akçañ harcayur olsam
menüm kefetüm olsun
tavla tavla şehbâz atuñ biner olsam
menüm tâbûtum olsun
senden soñra bir

yigidi
sevüp varsam bile yatsam
ala yılan olup meni soksun
senüñ ol muhannat atañ babañ
bir cânda ne var ki saña kıyamamışlar
'arş tanug olsun kürsî tanug olsun
kâdir tañrı tanug olsun
menüm cânum senüñ cânuña kurbân olsun

dedi râzî oldı 'azrâ'îl hâtûnun cânın almaga geldi âdemîler evreni yoldaşına kıyamadı allâh ta'âlâya burada yalvarmış görelüm nece yalvarmış eydür

yücelerden yücesin
kimse bilmez necesin
görklü tañrı
çok câhiller seni gökde arar yerde ister
sen hod mü'minlerüñ göñlindesin
dâyim turan cebbâr tañrı
ulu yollar üzerine 'imâretler yapayım senüñ içün
aç görsem toyurayım

senüñ içün
yalınçak görsem tonadayım senüñ içün
alurısañ ikimüzüñ cânın bile algıl
korısañ ikimüzüñ cânın bile kogıl
keremi çok kâdir tañrı

dedi hak ta'âlâya deli domruluñ sözi hoş geldi 'azrâ'île emr eyledi deli domruluñ atasınuñ anasınuñ cânın al ol iki helâla yüz kırk yıl ömür verdüm dedi 'azrâ'îl dahı babasınuñ anasınuñ defî cânın aldı deli domrul yüz kırk yıl dahı yoldaşıyıla yaş yaşadı

dedem korkut gelüben boy boyladı soy soyladı

bu boy deli domruluñ olsun
menden soñra alp ozanlar söylesün
alnı açuk cömerd erenler diñlesün dedi

yom vereyim hânum

yerlü kara taglaruñ yıkılmasun
gölgelice kaba agacuñ kesilmesüñ
kamın

akan görklü suyuñ kurımasun
kâdir tañrı seni nâmerde muhtac etmesün
ag altutda beş kelime du'â kılduk kabûl olsun
yıgışdursun dürişdürsün
günâhuñuzı adı görkli muhammede bagışlasun
hânum hey$kitap$, 860) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 6, $kitap$Kanglı Koca Oğlu Kan Turalı$kitap$, $kitap$hânum hey hey

oguz zamânında kanlı koca derleridi bir gürbüz er varıdı yetişmiş bir cılasun oglı varıdı adına kanturalı derleridi kañlı koca eydür

yârenler atam öldi men kaldum yerin yurdın tutdum yarınki gün men ölem oglum kala bundan yegregi yohdur ki gözüm görüriken ogul gel seni evereyim dedi oglan eydür

bab çün meni evereyim dersin maña lâyık kız nece olur kanturalı eydür

baba men yerümden turmadın ol turmış ola men kara koç atuma binmedin ol binmiş ola men kanlu kâfir eline varmadın ol varmış maña baş getürmiş ola dedi kanlı koca eydür

ogul sen kız istemezimişsin bir cılasun bahâdur istemezimişsin anuñ arkasında yeyesin içesin hoş geçesin eydür

belî cânum baba eyle isterem pes varasın bir cici bici türkman kızın alasın negâhından tayınam üzerine düşem karnı yırtıla dedi kañlı koca eydür

ogul kız görmek senden mâl rızk vermek benden dedi

böyle degeç erenler evreni kanturalı yerinden turdı kırk yigidin yanına aldı iç oguzı gördi kız bulımadı kayıtdı gerü döndi evlerine geldi babası eydür

ogul kız bulduñmı kanturalı eydür

yıkılsun oguz elleri maña yarar kız bulımadum baba dedi babası eydür

hey ogul kız dileyü varan böyle varmaz kanturalı eydür

yâ nece varur baba dedi

kañlı koca eydür

ogul sabâh varup öylen gelmek olmaz öylen varup ahşam gelmek olmaz ogul sen mâla becid ol yıg men saña kız arayı gedeyim dedi

kañlı koca sevini kıvanı öri turdı ag sakallu pîr kocalar yanına bırakdı iç oguza girdi kız bulımadı tolandı taş oguza girdi bulımadı tolandı tırabuzana geldi meger tırabuzan tekürinüñ bir 'âzim görklü mahbûb kızı varıdı sagına solına iki koşa yay çekeridi atdugı oh yere düşmezidi ol kızuñ üç cânvar kalıñlıgı kaftanlıgı varıdı her kim ol üç cânvarı başsa yeñse öldürse kızumı aña verürem deyü va'de eylemişidi basamasa başın keseridi böyleligile otuz iki kâfir beginüñ oglınuñ başı burc bedeninde kesilüp asılmış idi ol üç cânvaruñ biri kagan aslanıdı biri kara bogayıdı biri dahı kara bugra idi bularuñ her birisi bir ejderhâyıdı bu otuz iki baş kim burcda asılmış idi kagan aslanıla kara buganuñ yüzin görmemişleridi ancak boga boynuzında helâk olmuşlarıdı kañlıkoca bu başları ve bu cânvarları gördi başında olan bis ayagına derildi eydür

varayım ogluma togrı haber vereyim hüneri varısa gelsün alsun yohısa evdeki kıza râzî olsun dedi at ayagı külüg ozan dilü çevük olur kañlı koca gederek geldi oguza çıkdı kañturalıya haber oldı babañ geldi dediler kırk yigidile babasına karşu vardı elin öpdi eydür hânum baba maña yarar kız bulduñmı eydür

buldum ogul hünerin var ise dedi kanturalı eydür

altun akçamı ister kâtar beserekmi ister baba eydür

ogul hüner gerek hüner dedi kanturalı eydür

baba yelisi kara kazılık atuma eyer salayım a kanlu kâfir eline akın çapayım baş keseyim kan dökeyim kâfire kan kusdurayım kul karavaş getüreyim hüner göstereyim kañlı koca eydür

hây cânum ogul hüner dedigim ol degül ol kız içün üç cânvar saklamışlar her kim ol üç cânvarı basa ol kızı aña verürler basup öldürmese anuñ başını keserler burca asarlar kanturañı eydür

baba bu sözi sen maña dememek gerek idün çünki dedüñ elbetde varsam gerek başuma kahınç yüzüme tohınç olmasın kadın ata beg baba esen kaluñ dedi kañlı koca eydür

gördüñmi men maña n'etdüm oglana korhınç haberler vereyim ola kim getmeye döne dedi kañlı koca bu arada soylamış görelüm hânum ne soylamış eydür

ogul sen varacak yerüñ
tolamaç tolamaç yolları olur
atlu batup çıkamaz
anuñ balçıgı olur
ala yılan sökemez
anuñ ormanı olur
gögile pehlû uran
anuñ kal'esi olur
göz kakuban göñül alan
görklüsi olur

hây demedin baş götüren
cellâdı olur
yagrınında kalkan oynar
yayası olur
yavuz yerlere yeltendüñ kayda döngil
ag sakallu babñı karıcuk olmuş anañı bozlatmagıl

dedi kanturalı kakıdı eydür

ne söylersin ne eydürsin cânum baba
bu kadar işde korhan yigitmi olur
alp ere korhu vermek 'ayb olur
dolamaç yollarını
kâdir korısa dünle yortam
atlu batup anuñ balçıgına
kunlar döşeyem
ala yılan sökmez ormanını
çakmak çakup oda uram
gög ile pehlû uran kal'elerin
kâdir korısa yapam yıkam
göz kaçuban göñül alan görklüsinüñ
boynın öpem
yagırında kalkan oynar yayasınuñ
kâdir korısa başın keseyim
yâ varmayam yâ gelem yâ gelmeyem
yâ kara bugranuñ gögsi altında kalam
veyâ boganuñ boynuzında ilişem

yâ kagan aslanuñ kıynagında didilem
yâ varam yâ varmayam yâ gelem yâ gelmeyem
yene görince beg baba hâtûn ana sen kalduñ

dedi gördiler ki nâmus içün beklemez eyitdiler

ogul uguruñ açuk olsun sag esen varup gelesin dediler atasınuñ anasınuñ ellerin öpdi kırk yigidin yanına bırakdı yedi gün yedi gece yortdılar kâfirüñ serhadına erdiler çadır dikdiler yügrük atın yügürdüp kanturalı gürzin göge atar enüp yere düşmedin karva tutar

hey kırk eşüm kırk yoldaşum
yügrük olsa yarışam
güçlü olsa güreşsem
hak ta'âlâ 'inâyet eylese
üç cânvarı öldürsem
güzeller serveri sarı tonlı selcan hâtûnı alsam
atam anam evine dönsem
hey kırk eşüm kırk yoldaşum

kırkuñuza kurbân olsun menüm başum

deyü söyleridi bunlar bu sözde iken meger hânum teküre haber vardı oguzdan kanturalı derler bir yigit var imiş kızuñ dileyü geli yorır dediler kâfirler yedi agaç yer karşu geldiler neye geldiñüz yigit yeñil dediler verişmege alışmaga geldük dediler 'izzet hürmet eylediler ak cadır dikdiler ala kâlî döşediler agca koyun kırdılar yedi yıllık al şarâb içürdiler aluban bunları teküre getürdiler

tekün tapt üzerinde oturmışıdı yüz kâfir eyçin geyinmişidi yedi kat meydânı tolandı geldi meger kız meydânda bir köşk yapdurmış idi cemî' yanında olar kızlar al geymişleridi gendü sarı geymiş idi yokarıdan temâşâ ederidi kanturalı geldi kara şapkalu teküre selâm verdi tekür 'aleyk aldı ala kâlî döşediler oturdı tekür eydür

yigit ne yerden gelürsin kanturalı yerinden turı geldi apul apul yöridi ag alnını açdı ag bileklerini sıgadı eyitdi kim

karşu yatan kara taguñı aşmaga gelmişem
akındılı suyuñı geçmege gelmişem
tar eteüñe gen koltuguña sıgınu gelmişem
tañrı buyurugıyıla peygâmber kavlıyıla
kızuñı almaga gelmişem

dedi tekür eydür

bu yigidüñ sözi yügrük eger elinde hüneri var ise dedi tekür eydür

bu yigidi atadan togma soyuñ soydılar kanturalı altunlu ince kettân bezini beline sardı kanturalı alup meydâna getürdiler

kanturalı cemâl ü kemâl eyesi yigit idi oguzda dört yigit nikâb ile gezeridi biri kanturalı biri kara çekür ve oglı kırk kınuk ve boz aygırlu beyrek kanturalı nikâbın serpdi kız köşkden bakarıdı taraklıgı boşaldı kedisi mavladı avsıl olmış tana gibi agzınuñ suyı akdı yanındagı kızlara eydür

hak ta'âlâ atamuñ göñline rahmet eylese kâbin kesüp meni ol yigide verse bunuñ gibi yigit hayf ola ki cânvarlar elinde helâk ola dedi

bu mahalda demür zencîrile bogayı getürdiler boga dizin çökdi boynuzıyıla bir mermer taşı yogurdı penîr gibi ditdi kâfirler eydür

şimdi yigidi atar yıkar serer perter yıkılsun oguz elleri kırk yigit bir beg oglıyıla bir kızdan ötüri ölmek n'olur dediler bunı eşidecek kırk yigit aglaşdılar kanturalı sagına bakdı kırk yoldaşum reye aglarsız korulça kopuzum getürüñ ögüñ meni dedi burada kırk yyigit kanturalıyı ögmişler görelüm hânum neçe ögmişler eydür

sultânum kanturalı
kalkubanı yerüñden turmaduñmı
arku meli ala tagı avlayuban kuşlayuban
babañuñ ag ban eşiginde karavaşlar inek sagar görmedüñmi
boga boga dedükleri kara inek buzagusı degilmidür
alp erenler karîminden kayururdı oluz
sarı tonlu selcan hâtûn köşkden bakar
kime baksa 'ışkıla oda yakar
kanturalı sorı tonlı kız 'ışkına bir bir hû

dedi mere bogañuzı koyu verüñ gelsün dedi boganuñ zencîrin aldılar salı verdiler boynuzı elmâs cıda gibi kanturalınuñ üzerine sürdi kanturalı adı görklü muhammede salavât getürdi boganuñ altına bir yumruk eyle urdı kim bogayı göti üzerine çökerdi alnına yumrugın tayadı sürdi meydânuñ başına çıkardı çok çalıştılar ne boga yeñer ne kanturalı yeñer küt küt boga solumaga başladı agzı köpüklendi kanturalı eydür

bu dünyâyı erenler 'aklıla bulmışlardur bunuñ öñinden sıçrayayım ne hünerim varısa ardından göstereyim dedi adı görklü muhammede salâvat getürdi boganuñ öñinden savıldı boga boynuzı üzerine diñeldi kuyrugından üç kere götürüp yere saldı süñükleri hurd oldı basdı bogazladı pıçak çıkarup derisini yüzdi etin meydânda koyup derisini tekürüñ öñine getürüp eydür

tañla kızuñı maña veresin dedi tekür eydür

mere kızı verüñ şehirden sürüñ çıksun getsün dedi tekürüñ kardaşı oglı varıdı eydür

cânvarlar serveri aslandur anuñıla dahı oyun göstersün kızı andan soñra verelüm dedi vardılar aslanı çıkardılar meydâna getürdiler aslan haykırdı meydânda ne kadar at varısa kan kaşandı yigitleri eydür

bogadan kurtıldı aslandan neçe kurtıla dediler aglaşdılar kanturalı yigitlerin aglar gördi eydür

mere elçe kapuzum ele aluñ meni ögüñ

sarı tonlu kız 'ışkına bir aslanrdan döneyimmi dedi yoldaşları burada soylamış görilüm hânum ne soylamış eydür

sultânum

kanturalı
agca sazlar içinde sarı gönler görüben
taylar basañ öñ tamarın dilüben kanın soran
kara pûlâd üz kılıçdan kayıtmayan
ağça tozlu katı yaydan darsınmayan
ag yeleklü ötkün ohdan kayıkmayan
cânvarlar serveri kagan aslan kıran
ala köpek itine gend'özin taladurmı
alp yigitler savaş güni karînimden kayururmı

dediler

sarı tonlu selcan hâtûn köşkden bakar
kime baksa 'ışkıla oda yakar
sarı tonlu kız 'ışkına bir hû

dedi kanturalı mere kâfir aslanuñı koyu ver gelsün dedi kara pûlad üz kılıcum yok kim karvaşdugı dem iki biçeyidüm saña sıgındum cömerdler cömerdi ganî tañrı meded dedi aslanı koyu verdiler sürdi geldi kanturalı bir kepenegi kıynagına toladı aslanuñ pençesine sunı verdi adı görklü muhammede salavât getürdi aslanuñ alnın gözedüp bir yumruk eyle urdı kim yumruk çeñesine tokındı uvatdı süksüninden tutdı belini üzdi andan götürüp yere urdı hurd oldı tekür öñine geldi eyitdi

yarın kızuñı maña vergil dedi tekür eydür

kızı getürüñ verüñ bu yigidi gözüm gördi göñlüm sevdi gerek tursun gerek getsün dedi yene kartaşı oglı eydür

cânvarlar serhengi devedür anuñıla dahı oyunın oynasun dedi andan soñra kızı verevüz dedi çün 'inâyet tañrıdan oldı begüñ paşanuñ himmeti kantarulıya oldı tekür devenüñ agzın yedi yerde baglañ dedi hasûd kâfirler baglamadılar yuların sıyırup salı verdiler kanturalı kızlar devenüñ koltugından girür fırlar çıkar sarhoş yigit hem iki cânvarıla savaşmışıdı tayındı düşdi altı cellâd eñsesine geldiler yalıñ kılıç tutdılar burada yoldaşları soylamış görelüm hânum ne soylamış

kalkubanı kanturalı yerüñden turı geldüñ
yelisi kara kazılık atuñ butun bindüñ
ala gözlü yigitlerüñ yanuña alduñ
arhu beli ala tagı dünin aşduñ
akındılı suyın dünin geçdüñ
kanlu kâfir eline dünin girdüñ
kara boga geldüginde hurdhâş eyledüñ
kagan aslan geldüginde belini bükdüñ
kara bugra geldüginde ne geçdüñ
kara kara taglardan haber aşa
kanlu kanlu sulardan haber geçe
kalın oguz eline haber vara
kañlı koca oglı kanturalı

n'etmiş deyeler
kara boga geldüginde kalçatmamış
kagan aslan geldüginde belin bükmiş
kara bugra geldigünde ne gecikmiş deyeler
ulu kiçi kalmaya söz edine
karı koca kalmaya kov edine
ag sakallu babañ buñlu ola
karıcuk olmuş anañ kan yaş döke
hânum kalkubanı yerüñden turmaz olsañ
altı cellâd eñseñde yalıñ kılıç tutar
gafillüce görklü başuñ keser
aşagadan yokarı bakmazmısın
karşuña ala kaz geldi şâhîniñ atmazmısın
sarı tonlı selcân hâtûn işâret eder görmezmisin seni
deve burnından zebûn olur dediler bilmezmisin
sarı tonlu selcan hâtûn köşkden bakar
kimse bakar 'ışkıla oda yakar
sarı tonlu kız 'ışkına bir hû

dedi kanturalı örü turdı eydür

mere men bu devenüñ burnınayapışacak 'ol kız söziyile yapışdı derler yarın oguz eline haber vara deve elinde kalmışıdı kız kurtardı deyeler mere kolca kopuzum çaluñ ögüñ meni yaradan kâdir tañrıya sıgındum bir bugradan döneyinmi in'şâ'llâh bunuñ dahı başını keseyim dedi yigitleri kanturalı ögüp soylamış görelüm hânum ne soylamış

kap kayalar başında yuva tutan
kâdur ulu tañrıya yakın uçan
mancılıgı agır taşdan gızıldayup katı enen
arı gölüñ ördügin şakıyup alan
kaba ivike dıp yöririken tartup üzen
karuncugı aç olsa kalkup uçan
cümle kuşlar sultânı çalkara kuş
kanadıyıla saksagana gend'özin şakıdurmı
alp yigitler kırış güni karînimden

kayururmı dediler

sarı tonlı selcan hâtûn köşkden bakar
kime baksa 'ışkıla oda yakar
sarı tonlı kız 'ışkına bir hû

dedi kanturalı ada görkli muhammede salavât getürdi deveye bir depme urdı deve bagırdı bir dahı urdı deve ayagı üzerine turımadı yıkıldı basup iki yerden bogazladı arkasından iki kayış çıkardı tekürüñ öñine bırakdı eydür

akızcılaruñ terkişi bagı üzengüsi kayışı üziler dikmege gerek olur dedi tekür eydür

va'llâhi bu yigidi gözüm gördi göñlim sevdi dedi kırk yerde otak dikdürdi kırk yerde kızıl ala gerdek dikdürdi kanturalıyıla kızı getürüp gerdege koydılar ozan geldi yelteme çaldı oguz yigidinüñ öykeni kapardı kılıcın çıkardı yeri çaldı kertdi eyitdi kim

yer gibi kertileyin toprak gibi savrılayın kılıcuma togranayım ohuma sancılayın oglum togmasun togarısa on güne varmasun beg babamuñ kadın anamuñ yüzin görmedin bu gerdege girürisem dedi evini çözdi kaytaban bozlatdı kara koçın kişnetdi dün katdı göçdi yedi gün yedi gece yortdı oguzuñ serhadına çıkdı çadır dikdi kanturalı eydür

hey kırk eşüm kırk yoldaşum
kurbân olsun size menüm başum

hak ta'âlâ yol verdi vardum ol üç cânvarı öldürdüm sarı tonlı selcan hâtûnı aldum geldüm haber eyleñ babam maña karşu gelsün dedi kanturalı bakdı gördi bu kondugı yerde kugı kuşları turnalar turaçlar keklikler uçarlar sovuk sovuk sular çayırlar çemenler selcan hâtûn bu yeri görklü gördi begendi düşdiler 'işrete meşûl oldılar yediler içdiler

ol zamanda oguz yigitlerine ne kazâ gelse uyhudan gelüridi kanturalınuñ uyhusı geldi uyudı uyuriken kız eydür

menüm muhiblerüm çokdur nâgâh ılgarıla gelmesün tutuban yigüdüm öldürmesünler agca yüzli men gelini tutup atam anam evine eletmesünler dedi kanturalınuñ atını ebçin tutdı geydürdi gendü dahı ebçin toandı geyindi süñüsin eline aldı bir yüksek yere çıkdı gözledi

meger hânum tekür peşîmân oldı üç cânvar öldürdügiyiçün bir kızcugazumı aldı getdi dedi ebçin kara tonlı gök demürli altı yüz kâfir seçdi gece gündüz yortdılar negâhından yediler kız hâzır idi bakdı gördi ılgar yetdi atın oynatdı kanturalınuñ üzerine geldi soylamış görelüm hânum ne soylamış eydür

gafil olma kara başuñ kaldur yigit
ala kıyma görklü gözüñ açgıl yigit
karularuñdan ag ellerüñ baglanmadın
ag alnun kara yere depilmedin
gafilile görklü başuñ kesilmedin
alca kanuñ yeryüzine dökilmedin
yagı yetdi düşmen erdi
ne yatursın kalkgıl
kap kayalar oynamadın yer obrıldı
kari begler ölmedin el boşaldı
karcaşuban ugraşuban tagdan endi
yasanuban üzerüñe yegı yetdi
yatacak yermi bulduñ yurtmı bulduñ n'oldı saña

deyü çagırdı kanturalı sermürdi oyandı örü turdı eydür

ne söylersin görklüm dedi eydür

yigidüm üzerüñe yagı geldi oyarmak benden savaşuban hüner göstermek senden dedi kanturalı gözin açdı kapakların kaldurdı gördi gelin at üzerinde geyinmiş süñüsi elinde yer öpdi eydür

âmennâ ve saddakn3a maksûdumuuz hak ta'âlâ dergâhında hâsıl oldı deyüp arı sudan âbdest aldı ag alnını yere kodı iki rek'at namaz kıldı atına bindi adı görklü muhammede salavât getürdi kara tonlu kâfire at saldı karşu vardı selcan hâtûn at oynatdı kanturalınuñ öñine geçdi kanturalı eydür

görklüm kanda gedersin dedi eydür

beg yigit baş esen olsa börk bulınmazmı olur bu gelen kâfir çok kâfirdür savaşalum dögişelüm ölenümüz ölsün diri kalanumuz odaya gelsün dedi bu arada selcan hâtûn at saldı karîmin basdı kaçanın kovmadı amân deyeni öldürmedi eyle sandı kim yagı basıldı kılıcınuñ balçagı kan odaya geldi kanturalıyı bulımadı

ol mahalda kanturalınuñ babası anası çıka geldi gördiler kim bu gelen kişinüñ kılıcınuñ balçagı kanlı oglı görinmez haber sordılar görelüm nece sordılar anası eydür

anam kişi kızum kişi
ala tañla yerüñden turı geldüñ
oglı tutdurduñmı gafilile görklü başın kesdürdüñmi
kadın ana beg baba deyü bozlatduñmı
sen gelürsin bir bebegüm görinmez bagrum yanar
agız dilden birkaç kelime haber maña
kara başum kurbân olsun gelin saña

kız bildi kim kayın anası kayın atasıdur kamçıyıla işâret kılup odaya düşüñ ne yerde ener karışur toz varısa ve ne yerde karga kuzgun oynarısa anda isteyelüm dedi atına mahmûz urdı bir yüksek yere çıkdı gözledi gördi kim bir derenüñ içinde toz gâh derilür gâh tagılur üzerine geldi gördi kim kanturalınuñ atını ohlamışlar gözinüñ kapagın ohşamışlar yüzini kan bürimiş turmaz kanın siler kâfirler üşer kılıcın yalın eyler kâfiri öñine katup kovar selcan hâtûn bunı böyle gördi içine od düşdi bir bölük kara şâhîn girmiş gibi kâfire at saldı bir ucından kırup kâfiri ol bir ucına çıkdı kanturalı bakdı gördi kim bir kimsene yagıyı öñine katmış kovar selcan idügin bilmedi kakıdı bu arada soylamış görelüm hânum ne soylamış eydür

kalkubanı yerinden turan yigit
ne yigitsin
yelisi kara kazılık atına binen yigit
ne yigitsin
gâfillüce başlar kesen
destûrsuzca menüm yaguma giren yigit
ne yigitsin
destûrsuzca yagıya girmek bizüm elde 'ayb olur
mere yöri togan kuş oluban uçayınmı
sakaluñıla bogazuñdan tutayınmı
gafillüce senüñ başuñ men keseyinmi
alca kanuñ yeryüzine tökeyimmi
kara başuñ terkiye asayınmı
mere kazâsı yetmiş yigit
ne yigitsin
kayda döngil

dedi selcan hâtûn burada soylamış göelüm hânum ne soylamış eydür

hey yigidüm bey yigidüm
kaytabanlar torumından dönermi olur
kar koçda kazılık atlar kulcugın depermi olur
agayılda agca koyun kuzıcagın

süsermi olur
alp yigitler beg yigitler görklüsine kıyarmı olur

yigidüm beg yigidüm bu yagınuñ bir ucın maã bir ucın saña dedi kanturalı bildi kim bu yagı basup tagıdan selcan hâtûndur bir tarafına dahı gendü girdi kılıç tutup yöridi kâfir başın kesdi yagı basıldı düşmen sındı selcan hâtûn kanturalıyı at ardına aldı çıkdı gederek kan turalınuñ fikrine bu geldi kim

kalkubanı selcan hâtûn turduguñda
yelisi kara kazılık atuñ bindügünde
babamuñ ag ban eşigine düşdügüñde
oguzuñ ala gözli kızı gelini boyladukda
her kişi sözin söyledükde
sen orada turasın ögiyesin
kanturalı zebûn oldı at ardına aldum çıkdum deyesin
gözüm döndi göñlüm getdi

öldürürem seni

dedi selcan hâtûn hâl ney'dügin bilüp soylamış görelüm hânum ne soylamış eydür

beg yigit öginürise er öginsün aslandur öginmeklik 'avratlara bühtândur öginmegile 'avrat er olmaz ala yorgan içinde senüñile tolaşmadum tatlu damag tatubanı sorışmadum al duvagum altından söyleşmedüm tez sevdüñ tez usanduñ kavat oglı kavat kâdir allâh bilür men saña münisem yâram kıyma maña</poem> dedi kanturalı eydür

yok elbetde öldürsem gerekdür dedi kız kakıdı eydür

mere kavat oglı kavat men asaga kulpa yapışuram sen yokarı kulpa yapışursın mere kavat oglı ohuñılamı kılıcuñılamı gel berü söyleşelüm dedi atın depdi bir yüksek yere çıkdı sadakından toksan ohın yere dökdi iki ohuñ demrenin çıkardı birin gezledi birin eline aldı demrenlü ohıla atmaga kıyamadı eydür

yigit at ohuñı kanturalı eydür

kızlaruñ yolı evveldür evvel sen at dedi kız bir ohıla kanturalıyı atdı şöyle kim başında olan bit ayagına endi ilerü gelüp selcan hâtûnı kucaklayup barışmışlar sorışmışlar kanturalı soylamış görelüm hânum ne soylamış eydür

yalap yalap yalabıyan önce tonlum
yer basmayup yöziyen
kar üzerine kan tammış gibi kızıl yañaklum
koşa bâdem dar agızlum
kalemciler çaldugı kara kaşlum
kıvrımsı kırk tutam kara saçlum
aslan urugı sultân kızı
öldürmege men seni kıyarmıdum
öz cânuma kıyam men saña kıymayam
men seni sınarıdum

dedi selcan hâtûn dahı bu arada soylamış görelüm hânum ne soylamış eydür

kalkubanı yerümden turur idüm
yelisi kara kazılık atuma bineridüm
babamuñ ag ban evinden çıkarıdum
arku beli ala tagı avlarıdum
ala geyik sıgın geyik kovar idüm
taryanda bir ohıla namlarıdum
demrensüz ohıla yigit seni sınar idüm
öldürmege yigüdüm men seni kıyarmıdum

dedi ıragından yakınından gelişdiler gizlü yaka tutban yiyleşdiler tatlu damag verüben sorışdılar ag boz atlu birüben yortışdılar beg babası yanına erişdiler babası oglancugın gördi allâha şükürler eyledi oglıyıla geliniyle kanlı koca oguza girde gök ala görklü çemene çadır dikdi atdan aygırdan deveden bugra koyundan koç kızdurdı dügün etdi kalın oguz beglerin agırladı altunluca günligin diküp kanturalı gerdegine girüp murâdına maksûdına erişdi

dedem korkut gelüp şâdılık çaldı boy boyladı soyı soyladı gâzî erenler başına ne geldügin söyledi

emdi kanı dedügüm yeg erenler
dünyâ menüm deyenler
ecel aldı yer gizledi
fânî dünyâ kime kaldı
gelimli gedimli dünyâ
soñ ucı ölimli dünyâ
ecel geldüginde arı îmândan ayırmasun
kâdir seni nâmerde muhtâc etmesün
allâh veren ümedüñ üzilmesün
ag alnuñda beş kelime du'â kılduk kabûl olsun
âmîn deyenler dîdâr görsün
yıgışdursun dürişdürsin
günâhuñuzı adı görklü muhammed mustafaya bagışlasun
hânum hey$kitap$, 1773) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 7, $kitap$Kazılık Koca Oğlu Yegenek$kitap$, $kitap$Hânum hey

kamgan oglı hân bayındır yerinden turmışıdı kara yerüñ üzerine ag ban evin dikmişidi ala sayvân gökyüzine esenmişidi biñ yerde ipek hâlîçası döşenmişidi iç oguz begleri sohbete derilmişidi yeme içme idi

kadılık koca derleridi bir kişi varıdı bayındır hânuñ vez3iri idi şarâbuñ itisi başına çıkdı kaba dizüñ üzerine çökdi bayandır hânda akın diledi bayındır hân destûr verdi nereye dileriseñ var dedi

kazılık koca iş görmiş iş yarar âdam idi yarar kocaların yanına cem' eyledi yad yagı yaragıyıla yola girdi çok taglar dere depe geçdi günlerde bir gün dözmurd kal'esine geldi kara deñiz kenârında idi aña erüben kondılar

ol kal'enün bir teküri var idi adına arşun oglı dirsek tekür derleridi ol kâfirüñ altmış arşun kâmeti varıdı altmış batman gürz salarıdı katı muhkem yay çekeridi kadılık koca kal'eye yetdüginleyin cenge başladı pes ol tekür kal'eden taşra çıkdı meydâna girdi er diledi kadılık koca anı gördüginleyin yel gibi yelim gibi yapışdı kâfirüñ eñsesine bir kılıç urdı zerre kadar kesdüremedi nevbet kâfire degdi ol altmış batman gürzile kadılık kocaya depere tutup çaldı yalan dünyâ başına tar oldı düden gibi kan şorladı kadılık kocayı karmalayup tutup kal'eye koydılar yigitleri turmayup kaçdılar kadılık koca tamâm on altı yıl hisârad tutsak oldı sıñra emen derleridi bir kişi altı kerre varup hisârı alımadı

meger hânum kadılık koca tutsak oldıgı vakt bir oglancugı varıdı bir yaşındayıdı on beş yaşına girdi yigit oldı babasın öldi bilüridi yasag eylemişleridi tutsak oldugın oglandan saklarlarıdı ol oglanuñ adına yegenek derleridi günlerden bir gün yegenek oturup begler ile sohbet ederiken kara göne oglı budagıla uz düşmedi birbirine söz atışdılar budak eydür

bunda lâf urup n'edersin çünki er dilersin varup babañı kurtarsaña ne on altı yıldur tutsakdur dedi

yegenek bu haberi eşidicek yüregi oynadı kara bagrı sarsıldı kalkdı bayındır hânuñ nazarına vardı yüz yere kodı eydür

alan sabâh sapa yerde dikilende ag ban evli
atlasıla yapılanda gök sayvânlı
tavla tavla çekilende şehbâz atlı

çagıruban dâd verende yola çavuşlı
yag tögilende bol ni'metlü
kalmış yigit arhası
beze miskîn umudı
türkistânuñ diregi
tülü kuşuñ yavrısı
amıt suyunıñ aslanı
karacuguñ kaplanı
devletlü hân meded

maña leşker ver meni babam tutsak oldugı kal'eye gönder dedi bayındır hân buyurdı yigirmi dört sancak begi gelsün dedi evvel demür dervendinde beg olan kargu süñü ucında er bögürden garîme yetdüginde kimsin deyü sormayan kıyan selcük oglı deli tundar senüñile bile varsun dedi aygır gzler yüzdüren elli yedi kal'enüñ kilîdin alan eylik koca oglı dölek evren bile varsun dedi koşa burcdan kayın okı eglenmeyen yagrıncı oglı el almış senüñile bile varsun dedi üç kerre yagı görmese kan aglayan togsun oglı düstem bile varsun dedi ejdehâlar agzından âdam alan delü evren bile varsun yerüñ bir ucından bir ucına yetem deyen sogan sarı bile varsun

sayılmagıla oguz erenleri dükense olmaz bayındır hân yigirmi dört bahâdur sancak begini yigitile yoldaşlıga bile koşdı begler cem' olup yarakların gördiler meger ol gece yegenek düş gördi düşin yoldaşlarına soyladı görelüm hânum ne söyledi eydür

begler gafillüce kara başum
gözüm uyhuda iken düş gördi
ala gözüm açuban dünyâ gördüm
ag boz atlar çapdurur alpanlar gördüm
ag ışıklı alpları yanuma saldum
ag sakallu dede korkutdan ögüt aldum
ala yatan kara tagları aşdum
ilerü yatan kara deñize girdüm
gemi yapup gömlegüm çıkardum yelken kurdum
ilerü

yatan deñizi dildüm geçdüm
öteki kara taguñ bir yanında
altı başı balkır bir er gördüm
kalkubanı yerümden örü turdum
kargu dilli üz süñümi katdum
karşılayu ol ere vardum
karşusından ol eri sançatum vakt deñedüm
göz ucıyıla ol ere bakdum
dayım emen imiş anı bildüm
döndüm ol ere selâm verdüm
oguz ellerinde kimsin ddeüm
kapakların kaldurup yüzüme bakdı
ogul yegenek kanda gedersin dedi söyledi

men eyitdüm

dozmurd kal'esine gederem babam anda tutsak imiş dedüm burada tayum maña soyladı eydür

yetügümde yel yetmezidi yedi urgunum
yeñi bayıruñ kurdına beñzeridi yigitlerim
yedi kişiyile kurulurıdı menüm yayum
kayın talı bilügümden
som altunlu menüm ohum
ye esdi yagmur yagdı yüki kopdı
yedi katla vardum
ol kal'eyi alımadum gerü döndüm

menden dahı er kopmayasın
pegenlegüm dön

dedi yegenek düşinde tayısına soylamış eydür

kalkubanı yerüñden turdguñda
ala gözlü beg yigitleri yanuña salmaduñ
adı bellü beglerile sen yortmaduñ
beş akçalu 'ulûfeciler yoldaş etdüñ
anuñiçün ol kal'eyi sen alımaduñ

demiş yegerek gene eydür

kese kese yemege yahnı yahşı
keserdügünde serçeşme yügrük yahşı
dâyim geldüginde tursa devlet yahşı
bildügin unıtmasa 'akıl yahşı
karîminden dönmese kaçmasa erlik yahşı

dedi bu düşi yegenek yoldaşlarına hikâyet eyledi meger tayısı emen ol arada yakın idi cümle beglerile yoldaş olup getdiler tâ ki dozmurd kal'esine yetdiler çün alup getdiler kondılar çün ki kâfirler bunları gördiler arşun oglı direk teküre haber verdiler ol mel'ûn dahı kal'eden taşı gelüp bunlara mukâbil oldı er diledi kıyan selcük oglı deli tundaz yerinden turı geldi altmış tutam sür cıdasın koltuk kısup ol kâfiri karşusından süsem dedi süsimedi kâfir tekür karmalayup darb etdi süñüsin çekdi elinden aldı ol altmış batmân gürz ile tundarı depere tutup çaldı geñ dünyâ başına tar oldı kazılık atın dönderdi kayda döndi bilmez dölek evren altı perlü çomagıla at depüp yokarıdan aşaga kâfiri katı urdı almadı tekür karmalayup elinden çomagı aldı anı dahı gürz ile urdı ol dahı kazılık atın dönderdi kayda döhdi hânum yigirmi dört sancak begi tekür elinde zebûn oldı pes kazılık koca oglı yegnek tâze yigitçük yaradan allâha sıgında bîzevâl ma'bûdı ögdi eydür

yücelerden yücesin
kimse bilmez necesin
aziz tañrı

anadan togmaduñ
sen atadan olmaduñ
kimse rızkın yemedüñ
kimseye geç etmedüñ
kamu yerde ahadsın
allâhu samedsin
âdeme sen tâc urduñ
şeytâna la'net kılduñ
bir suçdan ötüri dergâhdan sürdüñ
nemrûd göge oh atdı
karnı yaruk balıgı karşu tutduñ
ululıguña hadduñ
senüñ boyuñ kadduñ yok
yâ cismile ceddüñ yok
urdugın uyıtmayan ulu tañrı
basdugın belürtmeyen bellü tañrı
götürdigin göge yetüren görklü tañrı
kakıdugın kahr eden kahhâr tañrı
birligüñe sıgındum çalabum kâdir tañrı
meded senden
kara tonlu kâfire at deperem
işümi sen oñar

dedi hemân dem at saldı yel gibi yetdi yelim gibi yapışdı kâfirüñ çignine bir kılıç urdı geyimini keçimini togradı altı parmak deriñligi zahm erişdürdi kara kanı şormadı kara sagrı sokmanı tolu kan oldı kara başı buñaldı buñlu oldı hemân döndi kal'eye kaçdı yegenek ardından yetdi hisâr kapusına girmişiken kara pulat üz kılıca eñsesine eyle çaldı kim başı top gibi yere düşdi andan yegenek atın dönderdi leşkere geldi tutsak olan kadılık kocayı salı vermişler çıkup geldi

hây beg yigitler kâfiri kim öldürdi deyü soylamış görelüm hânum ne soylamış eydür

kaytabanuñ mâyesini yüklü kodum
nermidür mâyemidür anı bilsem
kazayılum koyunını yüklü kodum
koçmıdur koyunmıdır anı bilsem
ala gözlü görklü helâlum yüklü kodum
erkekmidür kızmıdur anı bilsem
mere beg yigitler haber maña
yaradanuñ 'ışkına

dedi yegelnek burada soylamış görelüm hânum ne soylamış eydür

kaytabanuñ mâyesini yüklü

koduñ
ner oldı
kara ayıllu koyunuñı yükli koduñ
koç oldı
ala gözlü görklü helâluñ yüklü koduñ
aslan oldı

dedi yegenek babasıyıla görişdi aldan kalın begler görişdi pes bir ugurdan begler hisâra yöriyiş etdiler yagmaladılar babasıyıla yegenek gizlü yaka tutuban yiyleşdiler iki habret birbirine bulışdılar issüz yerüñ kurdı gibi ulışdılar tañrıya şükürler kıldılar kal'enüñ kelîsâsın yıkup yerine mescid yapdılar aziz tañrı adına kudne okutdılar kuşuñ alakanını kumaşuñ arusını kızuñ gökçegini tokuzlama çargab çuka bayındır hâna pençik çıkardılar bâkîsin gâzîlere bahş etdiler döndiler evlerine geldiler dedem korkud gelüben boy boyladı soy soyladı bu oguzname yegenegüñ olsun dedi yom vereyim hânum

yerlü kara taglaruñ yıkılmasun

gölgelice kaba agacuñ

kesilmesün
ag sakallu babañ yeri uçmak olsun
ag bürçeklü anañ yeri behişt olsun
Âhır soñra arı îmândan ayırmasun
ag alnuñda beş kelime du'â kılduñ kabûl olsun
günâhuñuzı adı görklü muhammed mustafa
yüzi suyına bagışlasun
hânum hey$kitap$, 698) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 8, $kitap$Basat’ın Tepegöz’ü Öldürmesi$kitap$, $kitap$hânum hey

meger hânum bir gün oguz otururiken üstine yagı geldi dün içinde ürkdi göçdi kaçup gederiken aruz kocanuñ oglancugı düşmiş bir aslan bulup götürmiş beslemiş oguz gene eyyâmıla gelüp yurdına kondı bayındır hânuñ ılkıcısı gelüp haber getürdi eydür

hânum sazdan bir aslan çıkar at urur apul apul yöriyişi âdam gibi at basuban kan sömürür aruz eydür hânum ürkdügümüz vaktın düşen menüm oglancugumdur belki dedi begler bindiler aslan yatagı üzerine geldiler aslanı kaldurup oglanı tutdılar aruz oglanı evine getürdi şadîlık etdiler yele içme oldı ammâ oglanı ne kadar getürdilerise turmadı gerü aslan yatagına vardı gerü tutup getürdiler dedem korkud geldi eydür

oglanum sen insânsın hayvânıla musâhib olmagıl gel yahşı at bin yahşı yigitlerile eş yort dedi ulu kardaşuñ adı kıyan selcükdür senüñ aduñ basat olsun aduñı men verdüm yaşuñı allâh versün dedi

oguz bir gün yaylaya göçdi aruzuñ bir çobanı varıdı adına koñur koca sarı çoban derleridi oguzuñ öñince bundan evvel kimse göçmezidi uzun bıñar demegile meşhûr bir bıñar varıdı ol bıñara perrîler konmışıdı negâhından koyun ürkdi çoban ögece kakıdı ilerü vardı gördi kim perrî kızları kanat kanada baglamışlar uçarlar çoban kepenegini üzerlerine atdı perri kızınuñ birini tutdı tama' edüp derhâl cimâ eyledi koyun ürkmege başladı çoban koyunuñ öñine segirtdi perrî kızı kanat urup uçdı eydür

çoban yıl tamâm olıcak mende emânetüñ var gel al dedi amm3a oguzuñ başına zevâl getürdüñ dedi çobanuñ içine korhu düşdi ammâ kızuñ derdinden beñzi sarardı

zamânıla oguz gene yaylaya göçdi çoban gene bu bıñara geldi gene koyun ürkdi çoban ilerü vardı gördi kim bir baganak yatur yaldır yaldır yaldurur perrî kızı geldi eydür

çoban emânetüñ gel al ammâ oguzuñ başına zevâl getürdüñ dedi çoban bu bagabagı göricek 'ibret aldı gerü döndi sapan taşına tutdı urdukça böyadi çoban baganagı kodı kaçdı koyun ardına düşdi meger oldem bayındır hân beglerile seyrâna yetmişleridi bu bıñaruñ üzerine geldiler gördiler kim bir 'ibret nesne yatur başı göti belürsiz çevre aldılar endi bir yigit bunı depdi depdükçe böyidi birkaç yigit dahı ebitdiler depdiler depriklerince böyüdi aruz koca dahı enüp depleri mahmûzı tokındı bu baganak yarıldı içinden bir oglan çıkdı gevdesi âdam depesinde bir gözi var aruz aldı bu oglanı etegine sardı eydür

hânum munı maña verüñ oglum yasatıla beşleyeyin dedi bayındır hân senüñ olsun dedi aruz depegözi aldı evine getürdi buyurdı bir dâye geldi emcegini agzına verdi bir sordı olanca südin aldı iki sordı kanın aldı üç sordı cânın aldı birkaç dâye getürdiler helâk etdi gördiler olamaz süd ile besleyelüm dediler günde bir kazan süd yetmezidi beslediler böyidi gezer oldı oglancuklarıla oynar oldı oglancuklaruñ kiminüñ burnın kiminüñ kulagın yemeye başladı elhâsılı ordı bunuñ ucından katı encindiler 'âciz kaldılar aruza şikâyet edüp aglaşdılar aruz depegözi dögdi sögdi yasak eyledi eslemedi âhır evinden kovdı depegözüñ perî anası gelüp oglınuñ parmagına bir yüzük geçürdi ogul saña oh batmasun tenüñi kılıç kesmesün dedi depegöz oguzdan çıkdı bir yüce taga vardı yol kesdi âdam aldı böyük harâmî oldı üzerine birkaç âdam görderdiler oh atdılar batmadı kılıç urdılar kesmedi süñüyile sançdılar ilmedi çoban çoluk kalmadı hep yedi oguzdan dahı âdam yemege başladı oguz yıgılup üzerine vardı depegöz görüp kakıdı bir agacı yerinden kopardı atup elli altmış âdam helâk eyledi ayplar başı kazana darb urdı dünyâ başına tar oldı kazanuñ kardaşı kara göne depegöz elinde zebûn oldı dozân oglı alp rüsdem şehîd oldı öşün koca oglı gibi pehlevân elinde şehîd oldı aruk cândan iki karındaşı depegöz elinde helâk oldı demür tonlı mamak elinde helâk oldı bıyıgı kanlu bügdüz emen elinde zebûn oldı ağ sakallu aruz kocaya kan kusdurdı oglı kıyan selcüküñ ödi yarıldı oguz depegöze kâr kılmadı ürkdi kaçdı depegöz çevüzüp öñin aldı oguz salı vermedi gerü yerine kondurdı elhasıl oguz yedi kerre ürkdi depegöz öñin alup yedi kerre yerine getürdi oguz depegöz elinde tamâm zebûn oldı vardılar dede korkutı çagırdılar anuñıla tanışdılar gelüñ kesim keselüm dediler dedm korkudı depegöze gönderdiler geldi selâm verdi eydür

oguz depegöz oguz elüñde zebûn oldı buñaldı ayaguñ topragına meni saldılar saña kesim verelüm derler dedi depegöz eydür

günde altmış âdam verüñ yemege dedi ded korkud eydür

bu vechile sen âdam komaz dükedürsin dedi ammâ günde iki âdam ile beşyüz koyun verelüm dediler dede korkud böyle degeç depegöz eydür

hoş öyle olsun evet menüm maña iki âdam verüñ yemegüm benüm pişürsün men yeyeyim dedi dede korkud döndi oguza geldi eydür

yüñlü koca ile yapagulu kocayı depegöze verüñ aşın pişürsin dedi ve hem günde ik âdam ile beş yüz koyun istedi dedi bunlar dahı râzı oldı dört oglı birin verdi üçi kaldı üç olan birin verüp iki kaldı iki olan birin verdi biri kaldı kapak han derler bir kişi var idi iki oglı var idi bir oglın verüp biri kalmış idi gerü nevbet tolanup aña gelmişidi anası feryâd edüp agladı zârılık eyledi mege hânum aruz oglı basat gazâya getmişidi ol mahalda geldi karıcuk eydür basat şimdi akından geldi varayın bolay ki maña bir esîr vereyidi oglancugum kurtarayıdım dedi basat altunlu günlügin tiküp oturur iken gördiler ki bir hâtun kişi gelür geldi içerü basat girdi selâm verdi agladı eydür

avcına sıgmayan uluñlu ohlı
ardıl teke boynızından katı yaylı
iç oguzda taş ogzuda adı bellü
aruz oglı hânum basat maña meded

dedi basat eydür

ne dilersin karıcuk eydür

yalancı dünye yüzinde bir er kopdı yaylımında oguz elin kondurmadı kara pûlad üz kılçlar kesen kılını kesdüremedi kargucıda oynadanlar ildüremedi kayın ohı atanlar kâr kılmadı alplar başı kazana bir darb urdı kardaşı kara göne elinde zebûn oldı bıyıgıkanlu bügdüz emen elinde zebûn oldı ag sakallu babañ aruza kan kusdurdı meydân yüzinde kardaşuñ kıyan selcük ödi şındı cân verdi kalın oguz beglerin dahı kimini zebûn edüp kimini şehîd eyledi yedi katla oguzı yerinden sürdi kesim dedi kesdi günde iki âdam beşyüz koyun istedi yüñlü koca ile yapagulu kocayı aña hizmetkâr verdiler dört oglı olan birin verdi üç olan birin verdi iki olan birin verdi iki oglancugum varıdı birin verelüm biri kaldı çevrüldi nevbet gerü maña geldi anı dahı isterler hânum maña meded dedi basatuñ karañgulu gözleri yaşıla toldı karındaşiçün soylamış görelüm hânum ne soylamış eydür

kırk yerde tikilmiş otahlaruñ
o zâlim yıkdurdı ol kardaş
yügrük

olan atlaruñ tavlasından
o zâlim seçdürdi ola kardaş
beserek beserek develerüñ katarından
o zâlim ayırdı ola kardaş
şölenüñde kırduguñ koyunuñ
o zâlim kırdı ola kardaş
güvencümile getürdügüñ gelincügüñ
o zâlim senden ayırdı ola kardaş
ag sakallu babamı
ogul deyi aglatduñ ola kardaş
agcam yüzlü anamı
sızlatduñ ola kardaş
karşu yatan kara tagum yüksegi kartaş
akındılı görklü suyumuñ taşkunı kardaş
güçli belüm kuvveti
karuñu gözlerümñ aydın kardaş
kardaşumdan ayrıldum

deyü çok agladı zârılık kıldı ol hâtûn kişiye bir esîr verdi var ogluñı kurtar dedi hâtûn aldı geldi oglı yerine verdi hem hem ogluñ geldi deyü aruza muştuladı aruz sevündi kalın oguz begler ile basata karşu geldi basat babasınuñ elin öpdi aglaşdılar bozlaşdılar anasınuñ evine geldi anası karşu geldi oglancugını kuçdı basat anasınuñ elin öpdi görişdiler bozlaşdılar oguz begleri derildi yemeler içmeler oldı basat eydür

begler kardaş ugrına depegöz ile bulışuram ne buyurursız dedi kazan beg burada soylamış görelüm hânum nece soylamış eydür

kara evren kopdı depegöz
arş yüzinde çevürdüm alımadum basat
kara kaplan kopdı depegöz
kara kara taglarda çevürdüm alımadum basat
kagan aslan kopdı depegöz
kalıñ sazlarda çevürdüm alımadum basat
er olsañ yeg olsañ mere men kazanca olmayasın basat

dedi

ag sakallu babañı aglatmagıl
ag bürçeklü atañı bozlatmagıl

basat eydür

elbetde varuram kazan eydür

sen bilürsin babası agladı eydür

ogul ocagum issüz koma kerem eyle varma dedi basat eydür

yog ag sakallu 'azîz baba varuram dedi eslemedi bilüginden bir tutam oh çıkardı beline sokdı kılıcın hamâyil kuşandı yayın karusıña bırakdı eteklerin kıvırdı babasınuñ anasınuñ elini öpdi helâlleşdı hoş kaluñ dedi

depegöz oldufgı salahâne kayasına geldi gördi depegöz güne karşu arhasın vermiş yalıñuz çekdi belüinden bir oh çıkardı depegözüñ yagırına bir oh urdı oh geçmedi pârelendi bir dahı atdı ol dahı pâre pâre oldı depegöz kocalara eyitdi

bu yerüñ siñegi bizi üşendürdi dedi basat bir dahı

atdı ol dahı pârelendi bir pâresi depegözüñ öñine düşdi depegöz sıçradı bakdı basat gördi elin elien çaldı kas kas güldi kocalara eydür

oguzdan yene bize bir turfanda kurı geldi dedi basatı öñine katdı tutdı bogazdan salındurdı yatagına getürdi erügini koncına sokdı eydür

mere kocalar ekindü vaktı munı maña çeviresiz yeyem dedi yene uyudı

basatuñ hanceri varıdı erügini yardı içinden çıkdı eydür

mere kocalar munuñ ölümi nedendür eyitdiler

bilmezüz ammâ gözinden gayrı yerde et yokdur dediler basat depegözüñ yaşını ucına geldi kapak kaldurdı bakdı gördi kim gözi etdür eydür

mere kocalar süglügi ocaga koñ kızsun dedi süglügi ocaga bırakdılar kızdı basat eline aldı adı görklü muhammede salavât getürdi süglügi depegözüñ gözine eyle basdı kim depegözüñ gözi helâk oldı şöyle na'ra urdu haykırdı kim tag u taş yatgulandı basat sıçradı koyun içine magaraya düşdi

depegöz bildi kim basat magaradadur magaranuñ kapusın alup bir ayagın kapununñ bir yanına birin dahı bir yanına kodı eydür

mere koyuñ başları erkeç bir bir gel geç dedi bir bir gelüp geçdi her birinüñ başların sıgadı toklıcaklar devletüm sakar koç gel geç dedi bir koç yerinden kalkdı gerinüp sündi def'î basat koçı basup bogazladı derisini yüzdi kuyrugıyıla başını deriden ayırmadı içine girdi bata depegözüñ öñine geldi depegöz de bildi kim basat deri içindedür eydür

ay sakar koç menüm nereden helâk olacagum bildüñ şöyle çalayım seni magara dîvârına kim kuyruguñ magarayı yaglasun dedi basat koçuñ başını depegözüñ eline sundı depegöz boynuzından berk tutdı kaldırıcak boynuz deriyile elinde kaldı basat depegözüñ budı arasından sıçrayup çıkdı depegöz boynuzı götürüp yere çaldı eydür

oglan kurtılduñmı basat eydür

depegöz boynuzı götürüp yere çaldı eydür

oglan kurtılduñmı basat eydür

tañrım kurtardı depegöz eydür

mere oglan ay şol barmagındaki yüzügi parmaguña tak sana oh ve kılıç kâr eylemesün basat aldı yüzügi parmagına geçürdi depegöz eydür

oglan yüzügi alup takınduñmı basat eydür

takındum depegöz basatuñ üzerine kodı hançerile çaldı kesdi sıçradı geñ yerde turdı gördi kim yüzük gene depegözüñ ayagı altında yatur depegöz eydür

kurtılduñmı basat eydür

tañrım kurkardı

depegöz eydür

oglan şol günbedi gördüñmi eydür

gördüm depegöz eydür

menüm hazînem var ol kocalar almasunlar var mühürlerdi basat günbed içine girdi gördi kim altun akça yıgılmış bakarak gend'özin unıtdı depegöz günbedüñ kapusın aldı eydür

günbede girdüñmi basat eydür

girdüm depegöz eydür

şöyle kılıç çalayım ki günbedile tartagan olasın dedi basatuñ diline bu geldi kim lâ ilâhe illâ'llâh muhammedün resûlu'llâh dedi hemândem günbed yarıldı yedi yerden kapu açıldı birinden taşra geldi depegöz günbede elin sokdı eyle kaçadı kim günbed zîr ü zeber oldı depegöz eydür

oglan kurtılduñmı basat eydür

tañrım kurtardı dedi

depegöz eydür

saña ölüm yogımış şol magarayı gördüñmi basat eydür

gördüm eydür

anda iki kılıç var biri kınlu biri kınsuz ol kınsuz keser menüm başumı var getür menüm başumı kes dedi basat magara kapusına vardı gördi bir kınsuz kılıç turmaz ener çıkar basat eydür

men muña bîtekellüf yapışmayam deyüp gendü kılıcın çıhardı tutdı iki pâre böldi vardı bir agaç getürdi kılıca tutdı anı dahı iki pâre eyledi pes yayını eline aldı ohıla ol kılıç asılan zencîri urdı kılıç yere düşdi gömildi gendü kılıcın kınına sokdı balçagından ol kılıcı berk tutdı geldi eydür

mere depegöz neçesin dedi depegöz eydür

mere oglan dahı ölmedüñmi basat eydür

tañrım kurtardı depegöz eydür

saña ölüm yogımış dedi çagırup depegöz soylamış görelüm ne soylamış eydür

gözüm gözüm yalıñuz gözüm
sen yalıñuz gözile men oguzı sındurmışıdum
ala gözden ırduñ yigit meni
tatlu cândan ayırsun kâdir seni
eyle kim men çekerem göz buñunı
heç yigide vermesün kadir tañrı göz buñunı

dedi depegöz gene eydür

kalurda koparda yigit yerüñ ne yerdür
karañu dün içinde yol azsañ umuñ nedür
kaba 'alem götüren hânuñuz kim
kırış güni öñdin
ag sakallı babañ adı nedür
alp eren adın yaşurmak 'ayb olur
aduñ nedür yiğit degil maña

dedi basat depegöze soylamış görelüm hânum ne soylamış

kalurda koparda yerüm gün ortaç
karañu dün içre yol azsam umum allâh
kaba 'âlem götüren hânumuz bayındır hân
kırış güni öñdin depen salur

oglı kazan
atam adını sorar olsañ kaba agaç
anam adın deriseñ kagan asalna
menüm adum sorarısañ aruz oglı basatdur

dedi depegöz eydür

emdi kardaşlar kıyma maña dedi basat eydür

mere kavat ag sakallu babamı aglatmışsın
karıcuk ag bürceklü anamı bozlatmışsın
karındaşum kıyanı öldürmişsin
agca yüzlü yengemi tul eylemişsin
ala gözlü bebeklerin ögsüz komışsın
kormıyam seni kara pûlad ür kılıcum tartmayınca
kafalu börklü başuñ kesmeyince
alca kanuñ yeryüzine tökmeyince
kardaşum kıyanuñ kanın almayınca
komazam

dedi depegöz dahı burada soylamış eydür

kalkubanı yerümden turam deridüm
kalın oguz beglerinden 'ahdum bozam deridüm
yeñiden toganın kıram deridüm
bir kez âdam etine toyam deridüm
kalın oguz begleri üzerüme yıgılup gele

deridüm
kaçubanı salahâne kayasına girem deridüm
agır mancımık taşıla atam deridüm
enüp baş başuma düşüben ölem deridüm
ala gözden ırduñ yigit meni
tatlu cândan ayırsun kâdir seni

dedi depegöz bir dahı soylamış eydür

ag sakallu kocaları çok aglatmışam
ag sakallı karışı tutdı ola gözüm seni
ag bürçeklü karucukları çok aglatmışam
gözi yaşı tutdı ola gözüm seni
elcügezi kınalı kırcugazları çok yemişem
karışçuları tutdı ola gözüm seni
eyle kim çekerem men göz buñunı
heç yigide vermesün kâdir tañrı göz buñını
gözüm gözüm ay gözüm yalıñuz gözüm

dedi basat kakıyup yerinden turı geldi bugra gibi depegözi dizi üzerine üzerine çökerdi depegözüñ gendü kılıcıyıla boynını urdı dildi yaya kirîşin takdı süriyi magara kapusına geldi yüñli koca ile yapagulu kocayı oguza muştucı gönderdi ag boz atlar binüben yörişdiler kalın oguz ellerine haber geldi at agızlu aruz koca evine çapar geldi atasına basatuñ sevinç verdi

muştulık ogluñ depegözi depeledi dedi kalın oguz begleri yetdiler salahâne kayasına geldiler depegözüñ başını ortaya getürdiler dedem korkud gelüben şadılık çaldı gâzî erenler başına ne geldigin eydi verdi hem basata alkış verdi

kara taga yetdügüñde işit versün

kanlu kanlu sulardan geçit versün

dedi

erligile kardaşun kanın alduñ

kalın oguz beglerini buñdan kurtarduñ

kâdir allâh yüzüñ ag etsün basat dedi

ölüm vaktı geldügünde arı îmândan ayırmasun

günâhuñuzı adı görklü muhammed mustafâya bagışlasun

hânum hey$kitap$, 1272) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 9, $kitap$Begil Oğlu Emren$kitap$, $kitap$kamgan oglı hân bayındır yerinden turmışıdı ag ban evini kara yerüñ üzerine dikdürmişidi ala sayvân gökyüzine esenmişidi biñ yerde ipek hâliçâsı döşenmişidi iç oguz taş oguz begleri yıgnak olmışıdı tokuz tümen gürcistânuñ harâcı geldi bir at bir kılıç bir çomak getürdiler bayındır hân katı saht oldı dedem korkud geldi şâdılık çaldı hânum neye saht olursın dedi eydür

neçe saht olmayam her yıl altun akça gelüridi yigide yeñile verüridük hâtırları hoş olurıdı şimdi bunı kime verür kim hâtırı hoş ola dedi dede korkud eydür

hânum bunuñ üçini dahı bir yigide verelüm dedi oguz eline karavul olsun dedi hân bayındır kime verelüm dedi sagına solına bakdı kimse râzî olmadı begik derleridi bir yigit varıdı aña bakdı eydür

sen ne dersin begil râzî oldı kalkdı yer öpdi dedem korkud himmet kılıcın beline bagladı çomagı omuzına bırakdı yayı karusına geçürdi şehbâz aygırlı çekdürli berde bindi hısmını kavmını ayırdı evini çözdi oguzdan göç eyledi berdeye genceye varup vatan tutdı tokuz tümen gürcistân agzına varup kondı karavallık eyledi yad kâfir gelse başın oguza armagan gönderdi yılda bir kerre bayındır hân dîvânına varurıdı yene bayındır hândan âdam geldi tez gelsin deyü pes begil geldi peşkeşin çekdi bayındır hânuñ elin öpdi hân dahı begili konukladı yahşı at yahşı kaftan vâfir harclık verdi üç gün tamâm agırladı üç gün dahı begili av şikâr etiyile konuklayalum begler dedi av çagırtdılar çün av yaragı oldı kim atın öger kim kılıcın kim çeküp oh atmagın öger salur kazan ne atın ögdi ne gendin ögdi ammâ beglerüñ hünerin söyledi üç yüz altmış altı alp ava binse kanlu geyik üzerine yöriyiş olsa begil ne vay kurarıdı ne oh atarıdı hemân yayı bilüginden çıkarurıdı boganuñ sıgınuñ boynına atarıdı çeküp turgururıdı aruk olsa kulagın dileridi avda bellü olsun deyü ammâ semüz olsa bogazlarıdı arık olsa bogazlarıdı eger begler geyik alsa kulagı dilüm olsa begil sevincidür deyü begile gönderürleridi kazan beg eydür

bu hüner atuñmıdur erüñmidür

hânum erüñdür dediler hân eydür

yok at işlemese er öginmez hüner atuñdur dedi bu söz begile hoş gelmedi begil eydür

alplar içinde biri kuskunumuzdan balçga baturduñ dedi bayındır hânuñ yahşısın öñine dökdi hâna küsdi dîvândan çıkdı atın çekdiler ala gözlü a yigitlerin alup evine geldi oglancukları karşu geldi uhşamadı ag yüzlü hâtûnına söylemedi hâtûn burada soylamış görelüm hânum ne soylamış eydür

altun tahtum eyesi begüm yiğit

göz açuban gördügüm

göñül verüp sevdügüm

kalkubanı yerüñden turı geldüñ

ala gözlü yigitlerüñ yanuña salduñ

arku beli ala tagdan dünin aşduñ

akındılı görklü sudan dünin geçdüñ

ag alınlu bayındır hânuñ dîvânına dünin varduñ

begelerile yedüñ içdüñ

kavumlu kavmıyıla kekişdimi

garîb başuñ gavgada kaldımı

kanı hânum altuñda yahşı atuñ yok

alnuñda altun ışık cübbesi yok

ala gözlü beyeklerüñ uhşamazsın

agca yüzlü görklüñ ile söyleşmezsin

nedür hâluñ

dedi begil soylamış görelüm hânum ne soylamış eydür

kalkubanı yerümden turı geldüm

yelisi kara kazılık atın butun bindüm

arku beli ala tagdan dünin aşdum

akındılı görkli suyı dilüp dünin geçdüm

ag alınlu bayındıruñ dîvânına çapar vardum

ala gözlü begler ile yedüm içdüm

kavımlı kavmıyıla görklü gördüm

hânumuzuñ nazarı bizden dönmiş gördüm

eli güni göçürüñ

tokuz tümen gürcistâna gedelüm

oguza 'âşî oldum bellü bilüñ

dedi hâtûn eydür

yigidüm beg yigidüm pâdişâhlar tañrınuñ gölgesidür pâdişâhına 'âşî olanuñ işi râst gelmez arı göñülde pas olsa şarâb açar sen gedeli hânum arkurı yatan ala taglaruñ avlanmamışdur ava bingil göñlüñ açılsun dedi begil gördi hâtûn kişinüñ 'aklı kelecisi eyüdür kazılık atın çekdürüp butun bindi ata getdi av avlayu gezeriken öñinden bir pârelü geyik çıkdı begil buña at saldı boganuñ ardından erdi yay kirişin boynına atdı boga bile uçdı sag uylugı kayaya tokındı sındı begil örü turdı agladı eydür

ulu oglum ulu kardaşum yok hemân bilüinden gez çıkarup atınuñ terkilerini tartdı ürdi kaftanı altından ayagın berk sardı at var kuvvetile atınuñ yelisine düşdi avcılardan ayru dülbendi bogazına geçdi ordusını ucına geldi oglancugı emren bahâdur babasına karşu geldi gördi beñzi sararmış dülbendi bogazına geçmiş yoldaşlarını sorup oglan burada soylamışgörelüm hânum ne soylamış

kalkubanı yerüñden turı geldüñ
yelisi kara kazılık atuñ butun bindüñ
arkurı yatan ala taglar etegine ava varduñ
kara tonlu kâfirlere ugraduñmı
ala gözlü yigitlerüñ kırdurduñmı
agır dilden birkaç kelime haber maña
kara başum kurbân olsun agam saña

dedi begil oglına soylamış görelüm hânum ne soylamış eydür

ogul ogul ay ogul

kalkubanı yerümden turı geldüm

kara taglar öñine ava bindüm

kara tonlu kâfirlere ugramadum

ala gözül yigitlerüm kırdırmadum

sagdur esendür yigitlerüm

ogul kayurma üç gündür koşlıgum yoh ogul at üzerinden meni kap döşegime çıkar dedi aslan enügi yene aslandur atası at üzerinden karvadı tutdı döşegine çıkardı cübbesin üzerine büridi kapusın örtdi bu yaña yigit yeñil gördiler kim av bozılmış her biri evlü evine geldi baña beş gün oldı dîvâna çıkmadı ayagınuñ sındugını kimseye demedi bir gece döşeginde katı katı iñledi ah etdi hâtûnı eyitdi

beg yigidüm kalabalık yagı gelse kayıtmaz idüñ butuña ala oh tohınsa iñlemez idüñ kişi koynında yatan helâlına sirrin demzmi olur nedür hâlun dedi begil eydür

görklüm atdan düşdüm ayagım sındı dedi avrat elin eline çaldı karavaşa söyledi karavaş çıkup kapucıya söyledi otuz iki dişden çıkan bütün orduya yayıldı begil atdan düşmiş ayagı sınmış deyü meger kâfirüñ câsûsı varıdı bu haberi eşidüp vardı teküre haber verdi tekür eydür

kalkubanı yerüñüzden örü turuñ
yatur yerde beg begili tutuñ
ag ellerin karusından baglañ
gafillüce görklü başın kesüñ
alca kanın yeryüzine döküñ
elin güniñ çapuñ
kızın gelinin yesîr edüñ

dedi meger begilüñ de anda câsûsı hâzırıdı begile haber gönderdi eydür

baş yaragın eyleñ üzeriñüze yagı gelür dedi begil yokaru bakdı gök ırak yer katı dedi oglancugın yanına getürüp soylamış görelüm hânum ne soylamış eydür

ogul ogul ay ogul

karañulıca gözlerüm aydını ogul

güçlü belüm kuvveti ogul

gör âhır neler oldı

neler kopdı menüm başuma

dedi

kalkubanı ogul yerümden turı geldüm

boynı sınsun al aygırı butun bindüm

av avlayup kuş kuşlayup gezeriken

buñaldı sürçdi meni yere çaldı

sag uylugum sındı

menüm kara başıma neler geldi

kara kara taglardan haber aşmış

kanlu kanlu sulardan haber geçmiş

demür kapu dervendinden haber varmış

alaca atlu şökli melik katı puşmuş

pusdugından kara taglara tuman düşmiş

yatdugı yerde beg begili tutuñ demiş

karusından ag ellerin baglañ demiş

kan alaca ordusını çapuñ demiş

agca yüzlü kızını gelinini yesîr eyleñ demiş

kalkubanı ogul yerüñden turı gelgil

yelisi kara kazılık atuñ butun bingil

arkurı yatan ala tagı dünin aşgıl

ag alınlu bayundur hânuñ dîvânına dünin vargıl

agır dilden bayındıra selâm vergil

beglerbegi olan kazanuñ elin öpgil

ag sakallu babam buñlu degil

elbetde ve elbetde kazan beg maña yetişsün dedi degil

kızum gelinüm esîr getdi bellü bilgil

dedi bu arada oglan babasına soylamış görelüm hânum ne soylamış

baba ne söylersin ne eydürsin

bagrumıla yüregim ne taglarsın

kalkubanı yerümden turmagum çok

yelisi kara kazılık atuma binmegüm çok

arku beli ala tagı avlayuban aşmagum yok

ag alıtlu kazılık bayındıruñ dîvânına varmagum yok

kazan kimdür men anuñ elin öpmegüm yok

altuñdagı al aygırı maña vergil

kan derledi çapdurayım senüñ içün

egini bek demür tonuñ maña vergil

beñi yaka dikdüreyim senüñ içün

kara pûlâd üz kılıcuñ maña vergil

gafillüce başlar keseyim senüñ içün

kargu talı süñüñi maña vergil

gögsinden er sancayım senüñ içün

ag yeleklü ötkün ohuñ maña vergil

erden ere geçüreyim senüñ içün

ala gözlü üç yüz yigüdüñ maña vergil

yoldaşlıge dîn-i muhammed yolına dürişeyim senüñiçün

dedi begil eydür öleyim agzuñ içün ogul ola kim menüm geçmiş günümi añdurtmayasın dedi

mere geyimüm getürüñ oglum geysün al aygırum getürüñ oglum binsün el ürkmedin oglum meydâna varsun girsün dedi oglanı tonatdılar atasıyıla anasıyıla geldi görişdi ellerin öpdi üç yüz yigidi yanına bırakdı meydâna vardı al aygır kaçan kim yagı kohusın alsa ayagın yere dögeridi tozı göge çıkardı kâfirler eydür

bu at begilüñdür bir kaçaruz tekür eydür

mere oñat görüñ bu gelen begilise sizden öñdin men kaçaram dedi gözci gözledi gördi kim at begilüñ begil üzerinde degül ammâ bir kuş deñlü oglandur gelüp teküre haber verdi eydür

at yarak ve ışık begilüñ begil içinde degül dedi tekün eydür

yüz âdam seçilüñ tarâka çatladuñ oglanı korkuduñ oglan kuş yüreklü olur meydânı kor kaçar dedi yüz kâfir seçilüp oglanuñ üzerine gelmiş oglana kâfir soylamış görelüm ne soylamış eydür

oglan oglan ay oglan

harâmzâde oglan

altında al aygırı aruk oglan

kara pûlâd üz kılıcı gedük oglan

elindeki süñüsi sınık oglan

ag tozlu yayı gede oglan

bilüginde tokşan okı seyrek oglan

yanındagı yoldaşları çıplak oglan

karañuluca gözleri çönge oglan

şökli melik saña katı pusdı

meydândaki şol oglanı tutuñ

karusından ag ellerin baglañ

gafillüce görklü başın kesüñ

alca kanın yüzine töküñ dedi

ag sakallu babañ varısa aglatmagıl

ag bürçeklü anañ varısa bozlatmagıl

yalıñuz yigit alp olmaz

yavşan dibi berk olmaz

kadası yetliş kavat oglı kavat

kayda dön buradan

dedi oglan dahı soylamış görelüm ne soylamış eydür

herze merze söyleme mere itüm kâfir

altumda al aygırum ne begenmezsin

seni gördi oynar

egnümdeki demür tonum çignüm kısar

kara pûlâd üz kılıcum kının tograr

kargı talı şüñüm ne begenmezsin

gögsin delüp göge parlar

agca tozlu katı yayum zârî zârî iñler

sandukda ohum keşin deler

yanumda yigitlerüm savaş diler

ayp ere korku vermek 'ayb olur

berü gelgil mere kâfir durışalum

dedi kâfir eydür oguzuñ arsuzı türkmanuñ delüsiñe beñzer baga şuña dedi tekür eydür

varuñ soruñ oglan begilüñ nesidür dedi kâfir gelüp oglana soylamış görelüm nece soylamış eydür

altuñdagı al aygırı bilürüz
begilüñdür begil kanı
kara pûlâd üz kılıcuñ
begilüñdür begil kanı
yanuñdagı yigitler
begilüñdür begil kanı
eger begil bunda imişse
geceye degin ceng edeyidük
agca yozlu katı yaylar tartışayıduk
ag yeleklü ötkün ohlar atışayıduk
sen begilüñ nesisin oglan degil mize

dedi begil oglı burada soylamış görelüm hânum ne soylamış eydür

mere kâfir sen meni bilmezmisin

ağ alıtlu bayındır hânuñ beglerbegisi

salur kazan kartaşı kara göne çapar yetdi

dönebilmez dölek evren dodan oglı alp rüstem boz atlu beyrek beg begilüñ evinde içerleridi

senden câsûs geldi
altındagı al aygıra begil meni bindürdi
kara pûlâd üz kılıcın kuvvet verdi
kargu talı süñüsin himmet verdi
yanındagı üçyüz yigidin maña yoldaşlıga koşdı
men begilüñ oglıyam
mere kâfir berü gel dögişelüm

dedi kâfir tekür eydür

katlan mere kavat oglı men saña varayım dedi altı perli gürzini ele aldı oglanuñ üzerine sürdi oglan kalkanını gürze karşu tutdı yokurudan aşaga kâfir oglanı katı urdı kalkanın uvatdı tugulgasını yogurdı kapakların sıyırdı oglanı alımadı gürzile dögişdiler kara pûlâd üz kılıcıla tartışdılar serpe serpe meydânda kılıçlaşdılar çigiyleri tograndı kılıçları uvandı birbirin alımadı kargu talı süñüler ile kırışdılar meydânda boga gibi süsişdiler gögüsleri dilindi süñüleri sındı birbirin alımadılar at üzerinden ikisi karvaşdılar tartışdılar kâfirüñ güci ziyâde oglan zebûn oldı allâh ta'âlâya yalvarup soylamış görelüm nece soylamış eydür

yücelerden yücesin yüce tañrı
kimse bilmez necesin görklü tañrı
sen âdeme tâc urduñ
şeytâna la'net kılduñ
bir suçdan ötüri dergâhdan sürdüñ
ibrâhîmi tutdurduñ
hânum göne çalgaduñ
götürüp oda atdurduñ
odı bostân kılduñ
birligüñe sıgındum
'azîz allâh hocam maña meded

dedi kâfir eydür

oglan alınduñısa tañrıñamı yalvarursın senüñ bir tañrın varısa menüm yetmiş iki puthânem var dedi oglan eydür

yâ âşî mel'ûn sen putlaruña yalvarurısañ men 'âlemleri yokdan var eden allâhuma sıgındım dedi hak ta'âlâ cebrâîle buyurdu kim yâ cebrâîl var şol kuluma kırk erce kuvvet verddüm dedi oglan kâfiri götürdi yere urdı burnından kanı düdeñ gibi şorladı sıçrayup şahîn gibi kâfirüñ bogazın ele aldı kâfir eydür

yigit aman sizüñ dîne ne derler dînüñe girdüm dedi parmak götürüp şehâdet getürüp müsülmân oldı kalan kâfirler bilüp meydânı salup kaçdı akıncılar kâfirüñ elin götin urup kızın gelinin esîr etdiler oglan babasına muştucı gönderdi karîmüm aldum dedi ag sakallu babası karşu geldi oglanuñ boynını kuçdı dönüp evlerine geldiler

karşu yatan kara tagdan oglana yaylak verdi
kara koçı yügrük atdan tavla verdi
agca yüzlü oglına
agca koyun şölen verdi
ala gözlü oglına

al duvahlu gelin aldı
ag alınlu bayındır hâna pençik çıkardı

oglan aldı bayındır hânuñ dîvânına vardı el öpdi padişâh kazan oglı uruzuñ sag yanına aña yer gösterdi cübbe çufa çargab geyürdi

dedem korkud gelüben şadîlık çaldı bu oguznâmeyi düzdi koşdı begil oglı emrenüñ olsun dedi gâzîler başına ne geldügin söyledi yom vereyim hânum

yerlü kara taglaruñ yıkılmasun
gölgelice kaba agacuñ kesilmesün
allâh veren ümedüñ üzilmesün
günâhuñuzı adı görklü muhammede bagışlasun
hânum hey$kitap$, 1117) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 10, $kitap$Uşun Koca Oğlu Segrek$kitap$, $kitap$oguz zamanında öşün koca derler bir kişi varıdı 'ömrinde iki oglı varıdı ulu oglınuñ adı egrek idi bahâdur delü yahşı yigit idi bayındır hânuñ dîvânına kaçan isterise varur gelüridi beglerbegi olan kazan dîvânında buña heç kapu baca yogıdı begleri basup kazan öñinde otururıdı kimseye iltifât eylemezidi meger hânum gene bir gün begleri basup oturıcak ters uzamış derler idi oguzda bir yigit varıdı eydür

mere öşün koca oglı bu oturan begler her biri oturdıgı yeri kılıcıyıla etmegiyile alupdur mere sen başmı kesdüñ kanmı tökdüñ açmı toyurduñ yalıncagmı tonatduñ dedi egrek eydür

mere ters uzamış baş kesüp kan dökmek hünermidür dedi eydür

belî hünerdür yâ ters uzamışuñ sözi egrege kâr eyledi turdı kazan begden akın diledi akın verdi çagırtdı akıncı derildi üç yüz say cıdalu yigit bunuñ yanına cem oldı meyhânede beş gün yeme içme oldı andan şerügüz ucından gökçe deñize degin el çarpdı galaba toyum oldı yolı alınca kal'esine ugramışıdı kara tekür orada bir korı yapdurmışıdı uçardan kaz tavuk yörirden geyik tavşan bu havlıya toldurup oguz yigitleriñe bunı dâm etmişidi öşün koca oglınuñ bu korıya ugradı korınuñ kapusın uvatdılar sıgın geyik kaz tavuk kırdılar yediler içdiler atlarınuñ eyerlerin aldılar geyimlerin çıkardılar meger kara tekürüñ câsûsı varıdı bunları gördi gelüp eydür

mere oguzdan bir bölük atlı geldi korunuñ kapusın uvatdılar atlarınuñ eyerin alup geyimlerin çıkardılar mere ne turursız dedi altı yüz kara tonlu kâfir bunlaruñ üzerine kuyuldular yigitleri kırdılar egregi tutdılar alınca kal'esine zindâna bırakdılar kara kara taglardan haber aşdı kanlu kanlu sulardan haber geçdi kalın oguz ellerine haber vardı öşün kocanıñ ag ban evi öñinde şîven kopdı kaza beñzer kızı gelini ag çıkarup kara geydi öşün koca ogul ogul deyü agca yüzlü atasıyıla aglaşdılar bozlaşdılar

eyegülü ulalur kaburkalu böyüz meger hânum öşün kocanuñ kiçi ugradı kondılar yemek içmek etdiler segrek mest oldı taşra ayak yolına çıkdı gördi kim ögsüz oglan bir kızanı çegişür mere n'olduñuz deyü bir şapla birine bir şapla birine urdı eski totuñ biti ögsüz oglanuñ dili acı olur biri eydür

mize mizüm ögsüzligümüz yetmezmi bizi neye urursın hünerüñ var ise kartaşuñ alınca kal'esinde esîrdür var anı kurtar dedi segrek eyitdi mere kardaşumuñ adı nedür eyitdi egrekdür eyitdi

emdi egrege seyrek yaraşur
kardaşum sagımış kayurmazam
kardaşsuz oguzda turmazam
karañulu gözüm aydını kardaş

deyü agladı içerü sohbete girdi destûr diledi beglere hoş kaluñ dedi atın çekdiler bindi çapdı atasunuñ evine geldi atından endi anasınuñ dilin aradı segrek burada soylamış' eydür

kalkabuanı ata yerümden turdı
yelisi kara kazılık atuma butun bindüm
arkurı yatan ala tag etegine vardum
kanlu oguz ellerinde dernek varımış anda vardum
yemek içmek arasında ag boz atlu bir çapar geldi
çok zamanımış egrek derler bir yigit tutsagımış
kâdir tañrı yol vermiş çıkup gelmiş
ulu kiçi kalmadı

ol yigide karşu getdi
ata men de varayınmı ne dersin

dedi anası burada soylamış' görelüm hânum ne soylamış eydür

agzun içün öleyim ogul
dilüñ içün öleyim ogul
karşu yatan kara taguñ yıkılmış idi
yüceldi âhır
kaba agaçda tal budaguñ kurımışıdı
çagladı âhır
kalın oguz begleri izine varsa sen vargıl
ol yigide yetdügüñde ag boz atuñ üzerinden yere engil
el kavşurup ol yigide selâm vergil
elin öpüp boynın kuçgıl
kara tagum yüksegi kartaş değil
ne turursın ogul yortgıl

dedi ogul atasına soylamış görelüm ne soylamış eydür

ata agzuñ kurısun
ana dilüñ çürisün
menüm hod kardaşum varımış kayursam olmaz kardaşsuz

oguzda tursam olmaz
ata hakkı tañrı hakkı olmasayıdı
kara pûlâd üz kılıcum tutaydum
gâfillüce görklü başuñ keseyidüm
alca kanuñ yeryüzine tökeyidüm
ata zâlim ata

dedi babası eydür

yañlış haberdir ogul kaçan geden senüñ agañ degül erdür ag sakallu men babañı aglatmagıl karıcuk olmış anañı bozlatmagıl dedi oglan burada soylamış' eydür

üçyüzaltmışalt alp ava binse
kanlu geyik üzerine gavga kopsa
kardaşlu yigitler kalkar kopar olur
kardaşsuz miskîn yiğit eñsesine yumruk tokınsa
aglayuban dört yanına bakar olur
ala gözden acı yaşın döker olur
ala gözlü ogluñuzı görince
beg baba hâtûn ana esen kaluñ

dedi ata ana yañlış haberdür getme ogl dediler oglan eydür

meni yolumdan ırmañ agam tutılan kal'eye varmayınca agamuñ ölüsin dirisin bilmeyince öldiyise kanım almayınca kalın oguz eline gelgüm yoh dedi

ata ana aglaşup kazana âdam saldılar oglan kardaşın añdı geder bize ne ögüt verürsin dediler kazan eydür

ayagına at tuşagın uruñ dedi yavuklusı varıdı tez dügün dernek etdiler atdan aygırdan deveden bugra koyundan koç kırdurdılar oglanı gerdege koydılar kızıla ikisi bir döşege çıkdılar oglan kılıcın çıkardı kızıla gendü arasıña bırakdı kız eydür

kılıcuñ geder yiğit murâd ver muzâd al sarılalum dedi oglan eydür

mere kavat kızı men kılıcuma togranayım ohuma sancılayım oglum togmasun togarısa on yaşına varmasun agamuñ yüzin görmeyince ölmiş ise kanın almayınca bu gerdege girürisem dedi örü tur tavladan bir şehbâz at çıhardı eyerledi geyinim geydi dizcek karukcak baglandı eydür

kız sen maña bir yıl bakgıl bir yılda gelmezisem iki yıl bakgıl iki yılda gelmezisem üç yıl bakgıl gelmezisem ol vakt menüm öldügümi bilesin aygır atum bogazlayup aşum vergil gözüñ kim tutarısa göñlün kimi severise aña vargıl dedi kız burada soylamış görelüm hânım ne soylamış eydür

yigidüm men saña bir yıl bakam
bir yıldı gelmeziseñ iki yıl bakam
iki yılda gelmeziseñ üç dört yıl bakam
dört yılda gelmeziseñ beş altı yıl bakam
altı yol ayırdına çadır dikem
gelen gedenden haber soram
hayır haber getürene at ton verem
kaftanlar geydürem
şer haber getürenüñ başın kesem
erkek siñegi üzüme kondurmayam
murâd ver muzâd al andan get yigidüm

dedi oglan eydür

mere kavat kızı agam başına and içmişem dönmegüm yoh dedi kız eydür

kademi kutsuz gelin deyince udsuz gelin desünler kayın atama kayın anama eydeyim dedi soylamış kız eydür

anamdan yegrek kız ata
atamdan yegrek kayın ana
kaytananuñ bugrası ürkdi geder
sarvarnlar öñin aldı dönderimez
kara koç aygıruñ irldi geder
ılkıcılar öñin aldı dönderimez
agayıluñ koçları ürkdi geder
çoban öñin aldı dönderimez
ala gözlü ogluñ kardaşını añdı geder
agca yüzlü geliüñ dönderimez
size ma'lûm olsun

ddei ata ana âh etdiler yerlerinden kalkdılar ogul getme deyü gördiler çâre olmadı elbetde ol agam tutılan kal'eye varmayınca olmazam dedi atası anası yort ogul uguruñ açuk olsun sag esen varup gelesin geleçegüñ varısa ddeiler atasınuñ anasınuñ elin öpdi kara koç atına sıçrayup bindi dün katdı yort eyledi oh gün dünli günli yortdı dere şâm uçından geçdi ol kardaşı tutılan korıya geldi gördi kim ılkıcı kâfirler yond güderler kılıç çeküp altını kâfir depeledi tavlunbaz urup yondları ürkütdi getürüp ol korıya koydı dün katmış oh gün dünli yortmış yigit karañulı gözlerini uyhu almış yiğit atınunñ çılbırını bilegine bagladı yatdı uyudı meger kâfirüñ câsûsı varıdı gelüp teküre eydür

oguzdan bir delü yigit geldi ılkıcıları öldürdi yondları ürkütdi getürüp korıya koydı tekür eydür

yaraklu altmış âdam seçüñ varsunlar tutup getürsünler dedi altmış yaraklu adam seçdiler vardılar negâhından altmış demür tonlu kâfir oglanuñ üzeriñe geldiler geyim kılcadısından at çagırmasından meger yiğit aygır bineridi hânum at kulagı sak olur çekübeni oglanı oyardı oglan gördi kim bir alay atlu gelür sıçradı adı görklü muhammede salavât getürdi atına bindi kara tonlu kâfire kılıç urdı basdı kal'eye kuydı yene uyhusın yeñmeyüp yerine varup yatdı uyudı gene atınuñ çılbırın bilegine geçürdi kâfirler sag olanları kaçarak teküre geldiler tekür eydür

tü yüz kerre altmış kişi bir oglanı tutamadıñuz dedi bu kerre yüz kâir oglanuñ üzerine geldiler aygır yene oglanı oyardı gördi kâfirler alay baglamış gelürler oglan turdı atına bindi adı görklü muhammede salavât getürdi kâfire kılıç kuydı basdı kal'eye tıkdı atını dönderdi gene menziline geldi uyhusın yeñimedi gerü yatdı uyudı atınuñ çılbırın yene bilegine geçürdi bu kerre at oglanuñ bileginden boşandı kaçdı kâfirler yene teküre geldiler tekür eydür

bu katla üç yüz varuñ dedi kâfirler eydür

varmazuz kökümüz keser hepümüz kırar dediler tekür eydür

yâ nece eylemek gerek varuñ ol tutsak yigidi çıkaruñ getürüñ depegen götini süsegen yırtar at verüñ ton verüñ dedi geldiler egrege eyitdiler

yigit saña tekür himmet eyledi şunda bir delü yigit yolcınuñ yolakçunuñ çobanuñ çoluguñ etmegin alur tut ol delüyi öldür seni koyu verelüm var get dediler hoş ola dedi egregi zindândan çıkardılar saçı sakalını yülidiler bir at bir kılıç verdiler üçyüz kâfir aña yoldaşlıga verdiler oglanuñ üzerine geldiler üç yüz kâfir geñ yerde turdılar egrek eydür

kanı ol delü yigit ırakdan gösterdiler egrek eydür

gelüñ varalum dedi tutalum kâfirler eydür

tekürden buyruk saña oldı sen var dediler egrek eydür

üşde uyur gelüñ varalum dedi kâfirler eydür

hây ne uyumak koltugı altından bakar kalkar bize geñ yazuyı tar gösterür dediler eydür

emdi men varayım elin ayagın baglayayım andan siz gelesiz dedi sıçradı kâfirler arasından çıkdı at sürüp bu yigüdüñ üzerine geldi atından endi çılbırını bir tala ilişdürdi bakdı gördi kim ayuñ ondördiñe beñzer bir mahbûb ala gözlü genç yigit burçak burçak derlemiş uyur gelenden gedenden haberi yok tolandı başı ucına geldi gördi kim belinde kopuzı var çıkarup eline aldı soylamış görelüm hânum ne soylamış' eydür

kalkubanı yerinden turan yigit
yelisi kara kazılık atın butun binen
arku beli ala tagdan dünin aşan
akındılı görkli suyı dilüp geçen
karıplıga gelen yaturmı olur
bencileyin karusından ag ellerin bagladuban
toñuz tamında yaturmı olur
ag sakallu babasını ag bürçeklü anasını
agladuban bozladurmı olur
neye yatursın yigit
gâfil olma görkül başuñ kaldur yigit
ala gözün açgıl yigit
kâdir veren tatlu cânun uyhu almış yigit
karusından kollaruñı baglatmagıl
ag sakallu babañı karıcuk anañı aglatmagıl
ne yigitsin kalın oguz elinden gelen yigit
yaradan hakkıyiçün turı gelgil
dört yanuñı kâfir bagladı bellü bilgil

dedi oglan sermürdi örü turdı kılıcınuñ balçagına yapışdı kim bunı çarpa grdi kim elinde kopuz var eydür

mere kâfir dedm korkud kopuzı hürmetine çalmadum dedi eger elüñde kopuz olmasyıdı agam başıyiçün seni iki pâre kılurıdum dedi çekdi kopuzı elinden aldı oglan burada soylamış görelüm hânum ne soylamış'

alan sabah yerümden turdugum kartaş içüñ
ag boz atlar yorıltmışam kartaş içün
kal'eñüzde tutsak varmıdır kâfir degil maña
kara başum kurbân olsun kâfir saña

dedi ulu kardaşı egrek burada soylamış görelüm hânum ne soylamış'

agzuñ içün öleyim kardaş
dilüñ içün öleyim kardaş
kalurda koparda yerüñ sorar olsam ne yerdür
karañu dün içinde yol arsañ umuñ nedür
kaba 'âlem götüren hânlar kim
gavga güni öñdin depen alpuñuz kim
yigit señ babañ kim
alp er erden adın yaşurmak 'ayb olur
aduñ nedür yigit

dedi bir dahı soylamış eydür

kaytabanum güdende sarvanummısın
kara köçüm güdende ılkıçımmısın
agayılum güdende çobanummısın
kulagumda sır şir nâyibümmisin
beşülükde koyup getdügüm kardaşçugummısın
yigit degil maña
kara başum kurbân olsun bugün saña

dedi segrek burada ulu kardaşına soyladı eydür

karañu dün içinde yol azsam umum allâh
kaba 'alem götüren hânumuz bayındır hân
kırış güni öñdin deper alpumuz salur kazan
babam adın sorarısañ öşün koca
menüm adum sorar olsañ segrek
kardaşum varımış adı egrek

dedi bir dahı soyladı eydür

kaytabanda güdende sarvanuñam
kara koçuñ güdende ılkıcıñam
beşükde koyup getdügüñ kardaşuñam

dedi ulu kardaşı egrek burada soylamış görelüm hânum nece soylamış' eydür

agzuñiçün öleyim kardaş
dilüñ içün öleyim kardaş
ermi olduñ yigitmi olduñ kardaş
karîblıga kardaşuñ

isteyü senmi geldüñ kardaş

kalkubanı iki kardaş kuca kuca görişdiler egrek kiçi kardaşuñ boynın öpdi segrek dahı agasınuñ elin öpdi karşu yakadan kâfirler bakışurlar eydürler

güreşdiler olamı bolay ki bizümki yeñe dediler gördiler kim kucışdılar görişdiler kazılık atlar binişdiler kara tonlu kâfire at saldılar kılıç yöritdiler kâfiri basdılar kırdılar kal'eye dügdiler gelüp yene ol korıya girdiler yondları öñlerine bırakdılar dede şâm suyını deyüb geçdiler dün katdılar oguzuñ serhaddına yetdiler kanlu kâfir elinden kartaşçugın tartup aldı ag sakallu babasına muştucı gönderdi babam maña karşu gelsün dedi öşün kocaya çapar geldi muştulık gözüñ adın ogullaruñ ikisi bile sag esen geldi dediler koca eşidüp şâd oldı gümbür gümbür davullar çalındı altun koç borılar agrıldı ol gün ala bârgâh otaklar dikildi atdan aygırdan deveden bugra koyundan koç kırıldı koca beg ogullarına karşu geldi atdan endi ogullarıyıla kuca kuca görişdi hoşmısız esenmisiz ogullar dedi günlügi altunluca odasına geldiler şâdılık yemek içmek oldı ulu oglına dahı görklü gelin getürdi iki kardaş birbirine sagdıç oldılar gerdeklerine çapup düşdiler murâda maksuda erişdiler dedem korkud gelüben boy boyladı soy soyladı

evvel âhır uzun yaşuñ ucı ölüm
ölüm vaktı geldüginde arı îmândan ayırmasun
günâhuñuzı muhammed mustafâ yüzi suyına bagışlasun
âmîn deyenler dîdâr görsün
hânum hey$kitap$, 1114) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 11, $kitap$Salur Kazan’ın Tutsak Olup Oğlu Uruz’un Çıkarması$kitap$, $kitap$meger hânum tırabuzan teküri beglerbegi olan hân kazana bir şahîn göndermişidi bir gece yeyüp otururiken şahînci başına eydür

mere sabah şahinleri al halvetçe ava binelüm dedi erken bindiler av yerine vardılar gördiler bir sürri kaz oturur kazan şahini saldı alımadı şahîn pervâza agdı gözlediler şahîn tomanın kal'esine endi kazan gayet saht oldı şahinüñ ardına düşdi dere depe şadı kâfir eline geldi gederiken kazanuñ karañulu gözini uyhu aldı begler eyitdiler

hânum dönelüm kazan eydür

biraz dahı ilerü varalum dedi bakdı bir kal'e ördi eydür

begler gelüñ yatalum dedi kazanı küçücek ölüm tutdı uyudı meger hânum oguz begleri yedi gün uyurıdı anuñ içün küçücek ölüm derleridi meger ol gün tomanın kal'esinüñ teküri ava binmişidi câsûs geldi eydür

bir bölük atlu geldi içinde begleri yatupdı uyudı tekür âdam saldı kim idügin bilüñ dedi gelenler bildi kimi bunlar oguz erenlerindendür gelüp teküre hâber verdiler tekür dahı hemân çerisini derdi bunlaruñ üzerine geldi kazanuñ begleri bakdılar gördiler kim yagı gelür eyitdiler

kazanı bıraguz gederisevüz evinde bizi kıvarlar yegregi budur ki bunda kırılavuz dediler kâfiri karşuladılar ceng etdiler kazanuñ üzerine yigirmi beş begini şehîd etdiler kazanuñ üzerine düşdiler uyudugı yerde tutdılar elin ayagın berk bagladılar bir arabaya yükletdiler arabaya muhkem urganıla sardılar arabayı çekdiler yörüyi verdiler gederiken 'araba kıcırdısından kazan oynatdı gerindi bu elindeki urganları hep kırdı arabanuñ üzeriñe oturdı elin eline çaldı kas kas güldi kâfirler eydür

ke gülersin kazan eydür

mere kâfirler bu arabayı peşigüm sandum sizi yamrı yumrı tadım dâyem sandum dedi hele kazanı getürdiler tomanın kal'esinde bur kuyuya bırakdılar kuyunuñ agzına bir degirmen taşı kodılar yemegini suyunı degirmen taşı delüginden verürleridi bir gün tekürüñ avratı eydür

varayın kazanı göreyin ne hâllu kişidür bunca âdamlara darb ururımış dedi hâtun gelüp zindâncıya kapuyı açdurdı çagırdı eydür

kazan han nedür haluñ dirligüñ yer altındamı hoşdur yohsa yeryüzindemi hoşdur hem şimdi ne yersin ne içersin ve neye binersin dedi kazan eydür

ölülerüñe aş verdigüñ vakt ellerinden aluram hem ölülevüñüzüñ yorgasına binerem kâhillerin yederem dedi tekür avradı eydür

dînüñ içün kazan beg yedi yaşında bir kızcagazum ölmişdür kerem eyle aña binme dedi kazan eydür

ölülerüñüzde atdan yorga yokdur hep aña binerem dedi avrat eydür

vây senüñ elüñden ne yeryüzinde dirimüz ve ne yer altında ölümüz kurtılurımış dedi geldi teküre eydür

kerem eyle ol tatarı kuyudan çıkar kızcugazuñ belini üzer yer altında kızcugazuma binerimiş kalan ölülerimizi cem ederimiş hem ölülerümüz içün verdügümüz aşı ellerinden çeküp alup yerimiş anuñ elinden ne ölümüz ne dirimüz kurtılurımış dînüñ 'ışkına ol eri kuyudan çıkar dedi tekür beglerini cem eyledi eydür

gelüñ kazanı kuyudan çıkaruñ bizi ögsüz oguzı sındursın andan soñra şart eylesün bizüm elümüze yagılıga gelmeye dedi vardılar kazanı kuyudan çıkarup getürdiler eyitdiler

and iç kim bizüm elümüze yagılıga gelmeyesin hem bizi ög oguzı sundurgıl seni koyu verelüm var get dediler kazan eydür

vallâhi billâhi togrı yolı görür iken egri yoldan gelmeyeyim dedi eyitdiler

vallâhi kazan eyü and incdi dediler emdi kazan beg di bizi ög dediler kazan eydür

men yeryüzinde âdam ögmezin bir âdam getürüñ bineyim sizi ögeyim dedi vardılar dirâr kâfir getürdiler bir eyer bir uyan dedi getürdiler kâfirüñ arhasına eyer saldı agzına uyan urdı kolañını cekdi sıçradı arkasına bindi ökçesin ökçesine kakdı kapurgasın karnına kavşurdı uyanın çekdi agzın ayırdı kâfiri öldürdi çökdi üzerine oturdı eydür

mere kâfirlir kopuzum getürüñ sizi ögeyin dedi vardılar kopuzı getürdiler eline alup burada soylamşı görelüm hânum ne soylamış eydür

biñ biñ erden yagı gördümise
oyunum dedüm
yigirmi biñ er yagı gördümise
yelemedüm
otuz biñ er yagı gördümise
ota saydum
kırk biñ er yagı gördümise
kıya bakdum
elli biñ er gördümise
el vermedüm
altmış biñ er gördümise
atışmadum
toksan biñ yagı gördümise
tonatmadum
yüz biñ er gördümise
yüz dönmedüm
yüzi dönmez kılıcum ele aldum
muhammedüñ dîni 'ışkına kılıç urdum
ag meydânda yumrı başı topça kesdüm
anda dahı erem begem deyü öginmedüm
ögünen erenleri hoş görmedüm
elüñe girmiş iker kere kâfir öldür meni
kara kılıcuñ sal boynuma kes başum kılıcuñdan saparum yok
gendü aslum gendü köküm sımagum yok

dedi bir soy dahı soylamış eydür

yüksek yüksek kara tagdan taş yuvalansa
kaba ökçem uylugum karşu tutan kazan eridüm

fir'avn şişler yükleyüp yerden çıksa
kaba ökçemile perçîn kılan kazan eridüm
kaba kaba begler oglı gavga kılsa
kamçı salup tiñdüren kazan eridüm
yüce tagları tuman tursa
kara pusarık deli kopsa
kara koçumuñ kulagı görinmez olsa
kayrı eren kulaguzsız yol yañılsa
kulaguzsız yol başaran kazan eridüm
yedi başlı ejderhâya yetüp vardum
heybetinden sol gözüm yaşardı
hey gözüm nâmerd gözüm muhannat gözüm
bir yılandan ne var ki korhduñ dedüm
anda dahı erem begem deyü öginmedüm
ögünen erleri hoş görmedüm
elüñe girmişiken mere kâfir öldür meni yitür meni
sal kılıcuñ kes başum kılıcuñdan saparum yok
gendü aslum gendü köküm sımagum yok
oguz erenleri tururiken seni ögmegüm yok

dedi kazan burada bir dahı soylamış

arkıç ırda yaykanur

ummân deñizinde
sarp yerlerde yapılmış kâfir şehri
saga sola çırpındı urur yüzgeçleri
su dibinde döner bahrîleri
tañrı menem deyü çagrışur 'âşîleri
onıñ koyup tersin okur kızı gelini
altun aşuk oynar sancıdanuñ begleri
altı katla oguz vardı alımadı ol kal'eyi
altı baş erile men kazan vardum
altı güne komadum anı aldum
kelîsâsın yıkup yerine mescid yapdum bañ bañlatdum
kızını gelinini ag gögsümde oynatdum
beglerin kul etdüm
anda daı erem begem deyü öginmedüm
ögünen erenleri hoş görmedüm
elüñe girmişiken mere kâfir ölür meni yitür meni
kılıcuñdan saparum yok
gendü aslum gendü köküm sıgum yok

dedi kazan gene soylamış eydür

arkıç kızda dönderdügüm mere kâfir senüñ babañ
şakkına imrendügim senüñ kızuñ gelinüñ
agcakala sürmelüde

at oynatdum
atıla kârûn eline çapkun tdüm
ak hisâr kal'esinüñ burcın yıkdum
ag akça getürdiler pûldur dedüm
kızıl altun getürdiler bakırdır dedüm
ala gözlü kızın gelinin getürdiler aldanmadum
kelîsâsını yıkdum mescid yapdum
altunı gümişi yagmalatdum
anda dahı erem begem deyü öginmedüm
ögünenleri hoş görmedüm
elüñe girmişiken mere kâfir öldür meni yitür meni
gendü aslum köküm sımagum yok
seni ögmegüm yok

dedi kazan beg burada bir dahı soylamış eydür

ak kayanuñ kaplanınuñ erkeginde bir köküm var
ortaç kırda sizüñ geyiklerüñüz tozgurmaya
ak sazuñ aslanında bir köküm var kaz
alaca yurduñı turgurmaya
azu ay kurd etügi erkeginde bir köküm var
agca yañal tümen koyunuñ gezdürmeye
ag sunkur kuşı erkeginde bir köküm var
ala ördek kara kazuñ uçurmaya
kalın oguz

elinde bir oglum var uruz adlu
bir kartaşum var kara göne adlu
yeñiden toganuñı dirgürmeyeler
elüñe girmişiken mere kâfir öldür meni yitür meni
kılıcuñdan saparum yoh
gendü aslum sımagum yoh

dedi bir dahı soylamış eydür

it gibi kev kev eden çerkez hırslı
küçücek toñuz şölenli
bir torba saman döşekli
yarım kerpiç yasduklı
yonma agaç tañrılı
köpegüm kâfir
oguzı görüriken seni ögmegüm yok
andan öldürüriseñ mere kâfir öldür meni
öldürmeziseñ kâdir korısa öldüreyim kâfir seni

dedi kâfirler eydür

bu bizi ögmedi gelüñ bunı öldürelüm dediler kâfir begleri derildiler geldiler yene eyitdiler

nunuñ oglı var kardaşı var bunı öldürmek olmaz dediler getürdiler toñuz tamına habsa saldılar at ayagı külüg ozan dili çüvek olur kazanuñ ölüsini dirisini kimse bilmedi meger hânum kazanuñ bir oglancugı varıdı böyüdi yigitçük oldı bir gün ata binüp dîvâna gelüriken bir kişi eydür

meger sen hân kazanuñ oglı degülsin dedi uruz kakıdı eydür

meger sen hân kazanuñ oglı degülsin dedi uruz kakıdı eydür

mere kavat menüm babam bayındır hân degülmidür eyitdi

yok ol ananuñ babasıdur senüñ dedeñdür urzu

mere yâ benüm babam ölümidür dirimidür dedi eyitdi

diridür tomanın kal'esinde tutsakdur dedi böyle degeç oglan agladı melûl oldı atını kayıtdı gerü döndi atasına geldi burada atasına soylamış görelüm hânum ne soylamış eydür

mere ata men hân oglı degülmişem
hân kazan oglı imişem
mere kavat kızı munı maña neçün demezidüñ
ana hakkı tañrı hakkı degülmişse
kara pûlâd üz kılıcum tartayıdum
gâfillüce görklü başuñ keseyidüm
alca kanuñ

yeryüzine dökeyidüm

dedi anası agladı eydür

ogul babañ sagdur amma söyleme korhudımum kâfire varasın gend'özüñi urasın helâk olasın anuñiçün saña demezidüm cânum ogul ddei amma emmüñe adam sal gelsün görelüm ne der dedi adam saldı emmisini ohıdı geldi uruz eydür

men babam tutsak oldugı kal'eye gederem ittifâkıla tanuşuk kıldılar cemi beglere haber oldı uruz babasına geder yaragıla gelüñ dediler leşker derildi geldi alp uruz çadırların açdurdı cebehânesin yükletdi kara göne çeri başı oldı borı agırdup göçdiler yola girdiler yol üzerinde kâfirüñ ayasofyası öarıdı keşîşler bekleridi gayet sarp kelîsâyıdı atdan enüp tâcir tonın geydiler bâzirgân suretinde katır deve çekdiler geldiler kâfirler gördiler gelenler tâcire beñzemez kaçdılar kal'eye girdiler kapuların yapdılar burca çıkup kimlersiz ddeiler bunlar eyitdi

bâzirgânlaruz dediler kâfirler yalan söylersiz deyü taşa tutdılar uruz atdan endi eydür

hay atamuñ altun kadehinden şarâb içen meni seven atdan ensün bunuñ kapusına birer gürz uralum dedi on altı yigit sıçrayup atdan endiler kalkan yapındılar gürzlerin omuzlarına urdılar kapuya geldiler birer gürz urup kapuyı uvatdılar içerü girdiler buldukları kâfiri kırdılar dil çıkartmadılar malını yagmaladılar çeri üzerine geldiler kondılar meger bir sıgırtmaçları varıdı gördi kim kal'eyi aldılar kaçdı teküre vardı ayasofya alındugın haber verdi ne oturursız üzerüñüze yagı geldi başuñuz yaragın görüñ dedi tekür beglerin cem eyledi bunlarıla ne müdârâ kılalum dedi begler eyitdiler bunuñ müdârâsı oldur kim kazanı çıkaravuz anlara berâber edevüz bu sözi maslahat gördiler vardılar kazanı çıkarup tekür öñine getürdiler tekür eydür

kazan beg üzerümüze yagı geldi bu yagıyı üzerümüzden ırarısañ seni koyu verelüm dediler hem harâca mutî olalum sen dahı and iç kim bu bizüm ele yagılıga gelmeyesin dedi kazan eydür

vallâhi billâhi togrı yolı görüriken egri yoldan gelmeyelüm dedi kâfirler kazan eyü and içdi deyü sevnidiler tekür çerisin devşirüp meydâna geldi çadır tikdürdi kâfir leşkeri kazanuñ üzerine yıgıldı kazana geyim getürdiler kılıç ve süñü ve çomak ve sâyir ceng aletin geydürüp tonatdılar bu mahalda oguz erenleri alay alay geldi güpür güpür tavullar nakaralar çalındı kazan gördi kim leşker öñince bir ag boz atlu ag alemlü bek demür tonlu oguzuñ öñince geldi çadırın dökdürdi alay bagladı turdı anuñ ardınca kara göne geldi alay bagladı turdı hemân burada kazan at meydâna sürdi karîm diledi boz atlu beyrek at depdi meydâna girid kazan burada soylamış görelüm hânum ne soylamış eydür

kalkubanı yerinden turan yigit
ne yigitsin
egini bek demür tonın geyen yigit
ne yigitsin
aduñ nedür yigit degil maña

dedi beyrek burada soylamış eydür

mere kâfir sen meni bilmezmisin
barañsaruñ bayburd hisârından parlayup uçan
adahlusın ayruklar aluriken tutup alan
bay bora hân oglı bamsı beyrek maña derler
gel berü mere kâfir dögişelüm

dedi kazan burada bir dahı soylamış eydür

mere yigit öñince bu çerinüñ
bir ak sancaklu ala
çıkdı çadırın elden öñdin dikdi
ag boz ata

binen ol yigit
ne yigitdür kimüñ nesidür
yigit başuñiçün degil maña

beyrek eydür

mere kâfir kimüñ nesi olsa gerek begümüz kazanuñ oglıdur dedi kazan göñlinden eydür

elhamdülillâh menüm oglancugum böyük er olmış dedi beyrek mere kâfir nece bir onı bunı sorarsın maña dedi kazanuñ üzerine at saldı perlü gürzini eline alup kazanı çaldı kazan gendüyi bildürmedi karvadı beyregi bileginden tutdı tartdı çomagını elinden aldı beyregüñ eñsesine bir çomag urdı beyrek at boynın kucakladı kayda döndi kazan eydür

bayrek var begüñe eyit gelsün dedi bunu gördi eylik koca oglı dönebilmez dölek evren meydâna girdi kazan burada soylamış eydür

alar tañla yerinden turan yigit
ne yigitsin
sedevî atın oynadı

gelen yigit
ne yigitsin
er erden adun yaşurmak ayb olur
aduñ nedür yigit degil maña

hdedi dölek evren eydür

mere kâfir menüm adum bilmezmisin
horlayan elden çıkan elli yedi kal'enüñ kilidini alan
eylik koca ogmı dönebilmez dölek evren maña derler

dedi süñüsin eline alup at saldı kazanı sançam dedi sançımadı öte geçdi kazan at depdi süñüsin çeküp elinden aldı depesine urdı pâre pâre oldı uvandı eydür

mere kavat oglı kavat begüñe de gelsün dedi ol dahı kayda döndi kazan yene er diledi dozan oglı oglı alp rüstem at depdi meydâna girdi kazan burada gene soyladı eydür

kalkubanı yerinden turı gelen
kazılık atın butun binen
ne yigitsin aduñ nedir degil maña

dedi alp rüstem eydür

kalkubanı yerinden

turı gelen
iki kardaş bebegin öldürüp zelîl gezen
dozan oglı alp rüstem maña derler

dedi ol dahı kazana at saldı alam dedi alımadı kazan beg buña dahı bir darb urdı eydür

mere kavat var begüñe de gelsün dedi ol dahı döhdi kazan gerü er diledi uruzuñ cılavasın emmisi kara göne tutmışıdı çekdi añsuzın elinden aldı kılıcını tartdı babasınuñ üzerine at saldı tarvandurmadı çignine kılıç endürdi geyimini kesdi omzına dört parmak deñlü rahm urdı alca kanı şorladı koynına endi uruz gene döndi ki bir dahı çala kazan burada çagırup oglına soylar görelüm hânum ne soylar eydür

kara tagum yüksegi ogul
karañulu gözlürüm aydını ogul
alpum uruz aslanum uruz
ag sakallu

babaña kıyma ogul

dedi uruzuñ şefkat tamarları kaynadı kara kıyma gözleri kan yaş todı atdan yere endi atasınuñ elin öpdi kazan dahı ahtarıldı yere endi oglınuñ boynın öpdi begler kazanıla oglınuñ üzerine at saldılar çevre aldılar çemîsi atdan enüp kazanunuñ elin öpdiler yöriyüben kâfire at saldılar kılıç urdılar derelerde depelerde kâfire kırgun girdi kal'eyi aldılar kelîsâsın yıkup mescid yapdılar kanlu kâfir elinden babasını tartup aldı kalın oguz eline gelüp çıkdı agca yüzlü atasına muştucı saldı kaza beñzer kızı gelini kazana karşu gelüp elin öpdiler ayagına düşdiler kazan görklü çemene çadır otak dikdürdi yedi gün yedi gece toy dügün edüp yeme içme oldı dedem korkud geldi kopuz çaldı gâzî erenler başına ne geldügin söylediler

kanı ögdügümüz yeg erenler
dünyâ menüm deyenler
ecel aldı yer gizledi
fânî dünyâ kime kaldı
gelimlü gedimlü dünyâ
ölüm vaktı geldüginde arı imândan ayırmasun
kâdir seni nâmerde muhtac etmesün
beş kelime du'a kılduk kabul olsun
amîn amîn oeyenler dîdâr görsün
günâhuñuzı adı görklü muhammed mustafa hürmetine bagışlasun hânum hey$kitap$, 1247) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dede-korkut', 'tr', 12, $kitap$İç Oğuz’a Dış Oğuz’un Asi Olup Beyrek’in Ölmesi$kitap$, $kitap$uç uk boz uk yıgnak olsa kazan evin yagmaladurıdı kazan gerü evin yagmalatdı amma taş oguz bile bulınmadı hemin iç oguz yagmaladı kaçan kazan evin yagmalatsa helâlınuñ elin alur taşra çıkarıdı aldan yagma ederidi taş oguz beglerinden aruz emen ve kalan begler bunu eşitdiler eyitdiler ki

bak bak şimdiye degin kazanuñ evin bile yagma ederidük şimdi neçün bile olmayavuz dediler ittifâkî cemî taş oguz begleri kazana gelmediler adâvet eylediler kılbaş derler bir kişi varıdı kazan eydür mere kılbaş bu taş oguz begleri hânım bile gelürleridi şimdi neçün gelmediler dedi kılbaş eydür

hânum men varayın anlaruñ dostlıgın düşmenligin bilin dedi kazan eydür

sen bilürsin var dedi kılbaş birkaç âdam ile binüz kazanuñ tayısı aruzuñ evine geldi aruz dahı altun günlügin dikmişidi oglanlarıyıla oturmışıdı kılbaş gelüp aruza selâm verdi eydür

kazañ buñlu oldı elbetde tayum aruz maña gelsün dedi kara başm buñaldı üzerüme yagı geldi develerüm bozlatdılar kara koçda kazılık atlarum kişnetdiler kazan beñzer kızumuz gelinümüz buñlu oldı menüm kara başuma gör neler geldi tayum aruz gelsün dedi aruz eydür

mere kılbaş ol vakt kim uç soz uk yıgınak olsa ol vakt kazan evin yagma ederidi suçumuz neyidi ki yagmada bile olmaduk dedi hemîşe kazanuñ başına buñlu gelsün tayısı aruzı dâyim aña tursun biz kazana düşmenüz bellü bilsün dedi kılbaş burada soylamış görelüm hânum ne soylamış eydür

mere kavat
kalkubanı kazan hân yerinden turı geldi
ala taga çadırın otagın dikdi
üç yüz atmış altı alp erenler yanına yıgnak oldı
yemek içmek arasında begler seni añdı
üstümüzeyagı nesne gelmedi

men senüñ dostlıguñ duşmanlıguñ sınayu geldüm
kazana düşmen imişsin bildüm

dedi kalkup hoş kal deyüp getdi

aruz gayet saht oldı taş oguz beglerine âdam saldı emen gelsün alp rüstem gelsün dönebilmez dölek evren gelsün gerü kalan begeler hep gelsün dedi taş oguz begleri hep yıgnak oldı ala bârgâh otakların düze dikdi atdan aygırdan deveden bugra koyundan koç kırdurdı taş oguz beglerine agırlık edüp toyladı eydür

begler men sizi neye kıgırdum bilürmisiz eyitdiler

bilmezüz aruz eydür

kazan bize kılbaşı göndermiş elüm günüm çapıldı kara başum buñlu oldı tayum aruz maña gelsün demiş kılbaşa eyitdüm ki kaçan ki kazan evin yagmaladurıdı taş oguz begleri bile yagmalarıdı begler gelüp kazanı selâmlar gederidi emen eydür

yâ sen ne cevâb verdüñ aruz eydür ki

mere kavat biz kazan düşmenüz dedüm emen eydür

eyü demişsiz aruz eydür

begler yâ siz ne dersiz begler eydür ne deyelüm çûn kazana düşmen olduñ biz de düşmenüz dediler aruz araya mushaf fetürdi hep begler el urup and içdiler senüñ dostuña dost ve düşmenüñe düşmenüz dediler aruz cümle begleri hil'atladı döndi eydür

begler beyrek bizden kız almışdur güyegümüzdür ammâ kazanuñ ıtagıdur gelsün bizi kazanıla barışdursın deyelüm getürelüm bize mûtî olurısa hoş olmaz ise ben sakalını tutayın siz kılıç üşürüñ pâreleñ aradan beyregi götürelüm andan sonra kazanıla işümüz hayrola dedi

begrege kâgır gönderdiler beyrek odasında yigitlerile yeyüp içeridi aruzdan âdam geldi selâm verdi beyrek 'aleyk aldı eyitdi

hânum aruz size selâm eder kerem etsün beyrek gelsün kazanıla bizi barışdursun der beyrek hoş ola dedi atın çekdiler bindi kırk yigitile aruzuñ evine geldi taş oguz begleri otururiken girüp selâm verdi beyrege aruza eydür

bilürmisin seni neye kıgırduk beyrek eydür

neye kıgırduñuz aruz eydür

hep şol oturan begler kazana âsî olduk and içdük mushaf getürdiler sen dahı and iç dediler kazana men âsî olmazam deyü and içdi soyladı eydür

men kazanuñ nimetini çok yemişem
bilmezisem gözüme tursun
kara koçda kazılık atına çok bilmişem
bilmezisem maña tabût olsun
yahşı kaftanların çok geymişem
bilmezisem kefenüm olsun
ala bârgâh otagına çok girmişem
bilmezisem maña zindân olsun
men kazandan dönmezem bellü bilgil

dedi aruz beyregüñ sakalını tutdı begler beyrege kıyamadı beyrek aruz kakıdugın burada bildi soylamış eydür

aruz maña bu işi edecegüñ bilseyidüm
kara koçda kazılık atuma bineridüm
egini berk demür tonum geyeridüm
alın başa kunt ışıgum ururıdum
kargu talı altmış tutam şüñümi elüme alurıdum
ala gözlü begleri yanuma salarıdum

kavat men bu işi tuysam saña böyle gelürmidüm aldayuban er tutmak avrat işidür avratuñdanmı ögrendüñ sen bu işi kavat dedi uruz eydür

mere herze merze söyleme oguzına başum komışam kazandan dönmezem geregise yüz pâre eyle dedi aruz gene kakıdı beyregüñ sakalını berk tutdı beglere bakdı gördi kimse gelmez aruz kara pûlâd üz kılıcı tartup beyregüñ sag uylugın çaldı kara kana bulaşdı beyregüñ başı buñlu oldı begler hep tagıldı her kişi atlu atına bindi beyregi dahı bindürdiler ardına âdam bindürüp kucakladılar kaçdılar beyregi odasına yetürdiler cübbesin üzerine örtdiler beyrek burada soyladı eydür

yigitlerüm yerüñüzden örü turuñ
ag boz atumuñ kuyrugını kesüñ
arku beli ala tagdan dünin aşuñ
akındılı görkli suyı dilüp geçüñ
kazanuñ dîvânına çapup varuñ
ag çıkarup kara geyüñ
sen sag ol beyrek öldi deñ

eydüñüz

nâmerd aruz tayıñdan âdam geldi beyregi istemiş ol dahı varmış hep taş oguz begleriyıgnak olmış bilmedük yeme içme arasında mushaf getürdiler kazan bir âsî olduk and içdük gel sen dahı and iç dedier içmedi men kazandan dönmezem dedi nâmerd tayıñ kakıdı beyregi kılıçladı kara kana bulaşdı buñlu oldı yarın kıyâmet güninde menüm elüm kazan hânuñ yakasında olsun menüm kanum aruza korısa dedi bir dahı soylamış eydür

yigitlerüm aruz oglı basat gelmedin
elüm günüm çapılmadın
kaytabanda develerüm bozlatmadın
kara koçda kazılık atum kişnetmedin
agca koyunlarum meñrişmedin
agca yüzlü kızum gelinüm iñşeşmedin
agca yüzli görklümi aruz oglı basat gelüp almadın
elüm günüm çapmadın
kazan maña yetişsün
menüm kanum aruza komasın
agca yüzlü görklümi oglına alı versün
âhıret hakkını helâl etsün
beyrek pâdişâhlar pâdişâhı hakka vasıl oldı bellü bilsün

dedi beyregüñ babasına atasına haber oldı ag ban evi eşiginde şîven kopdı kazan beñzer kızı gelini ag çıkardı kara geydi ag boz atınuñ kuyrugını kesdiler kırk elli yigit kara geyüp gök sarıtdılar kazan bege geldiler sarıkların yere urdılar beyrek deyü çok agladılar kazanuñ elin öpdiler sen sag ol beyrek öldi dediler nâmerd tayıñ al eylemiş okıyuban bizi aldalar varduk taş oguz begleri size âsî olmışlar bilmedük mushaf getürdiler biz kazana âsî olduk sen dahı bize mutî ol dediler anr içdiler beyrek etmegüñ basmadı anlara mutî olmadı tayıñ nâmerd aruz kakıdı beyregi oturdugı yerde kılıçadı bir uylugın düşürdi sen sag ol hânum beyrek hakka vâsıl oldı menüm kanum aruza komasun dedi dediler kazan bu haberi eşitdi destimâlın eline alup üñür üñür agladı dîvânda zârılık kıldı hep anda olan begler aglaşdılar kazan vardı odasına girdi yedi gün dîvâna çıkmadı agladı oturdı begler yıgıldı dîvâna geldi kazanuñ kardaşı kara göne eydür

kılbaş var eyit agam kazan gelsün çıksun bir yigid r senüñ ucuñdan aramızdan egsildi hem vasiyyet eylemiş menüm kanum komayasın alasun demiş varalum düşmeni haklayalum di dedi kılbaş eydür

sen karındaşısın sen var dedi elhâsıl ikisi bile vardılar kazanuñ odasına girdiler selâm verdiler sen sag ol hânum dediler bir yigid aramuzdan egsildi senüñ yoluñda baş verdi derem kanın alalum hem size ısmarlamış benüm kanum alsun demiş aglamagıla nesne mi olur turı gel yokarı dediler kazan eydür

maslahatdur tez cebehâneyi yükletsünler hep begler hep binsünler dedi cemî begler bindi kazanuñ koñur atın çekdiler bindi yorı çalındı kös urıldı gece gündüz demediler yortma oldı aruza ve cemî taş oguz beglerine haber oldı üşde kazan geldi dediler anlar dahı çeri devüp borı agırdun kazana karşu geldiler uç uk boz uk karşulaşdılar aruz eydür

menüm iç oguzda karîmüm kazan olsun emen eydür

menüm karîmüm ters uzamış olsun alp rüstem eydür

menüm kavîmüm eñse koca oglı okçı olsun dedi her biri karîm gözetdi alaylar baglandı koşunlar düzildi borılar çalındı tavullar dögildi aruz koca meydâna at depdi kazana çagırup mere kavat sen benüm karîmümsin sen gel berü dedi kazan kalkan yapındı süñüsin eline aldı başı üzerine çevürdi eydür

mere kavat muhaatlıgıla er öldürmek nece olur men saña göstereyim dedi aruz kazanuñ üzerine at saldı kazanı kılıçladı zerre kadar kesdürmedi öte geçdi nevbet kazana degdi altmış tutam ala gönderin koltuk kısdı aruza bir gönder urdı gögsinden yalabıdak öte geçdi at üzerinden yere saldı karındaşı kara göneye işâret etdi başın kes dedi kara göne atdan endi aruzuñ başın kesdi taş oguz begleri bunı görüp hep atdan endiler kazanuñ ayagına düşdiler suçların dilediler elin öpdiler kazan suçların bagışladı beyregüñ kanın tayısından aldı aruzuñ evini çapdurdı elini günini yagmalatdı yigit yeñil toyum oldı kazan gök alañ çemene çadır dikdürdi otagın kurdı dedem korkud gelüben şadılık çaldı gâzî erenler başına geldügin eydi verdi

kanı dedügüm beg erenler
dünyâ menüm deyenler
ecel aldı yer gizledi
fâni dünyâ kime kaldı
gelimli gedimli dünyâ
soñ ucı ölümli dünyâ
el âkibet uzun yaşuñ ucı ölüm âhırı ayrulık

yom vereyüm hânum

ölüm vaktı geldüginde arı îmândan ayırmasun
ag sakallu babañ yeri uçmag olsun
ag bürçeklü

anañ yeri behişt olsun kâdir seni nâmerde

muhtâc etmesünag alnuñda

beş kelime du'â kılduk

kabûl olsun âmîn

âmîn deyenler didâr görsün

yıgışdursun dürişdürsün

günâhuñuzı muhammed mustaya

bagışlasun hânum hey$kitap$, 796) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- turk-sazi (71 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('turk-sazi', $kitap$Mehmet Emin Yurdakul$kitap$, array['siir', 'klasik']::text[], '#3A2E4A', '#EEEAF6', null, $kitap${"tr": "'Milli şair' Mehmet Emin Yurdakul'un 1914'te yayımlanan Türk Sazı'ndan 70'i aşkın şiir: Anadolu'nun yoksul insanlarına, vatana, çalışmaya ve bilgiye adanmış sade Türkçe dizeler.", "en": "Over seventy poems from Türk Sazı (1914) by Mehmet Emin Yurdakul, the 'national poet': plain Turkish verses on Anatolia's poor, the homeland, labour and knowledge.", "uz": "«Milliy shoir» Mehmet Emin Yurdakulning 1914-yilda chop etilgan «Turk sozi» kitobidan yetmishdan ortiq she’r: Anado‘lining kambag‘al odamlari, vatan, mehnat va ilm haqida sodda turkcha misralar."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('turk-sazi', 'tr', $kitap$Türk Sazı$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'turk-sazi' and lang = 'tr' and idx >= 71;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 0, $kitap$Benim Şiirlerim$kitap$, $kitap$— Sen kalpsizsin; hani senin gençliğinin hayatı?
— Aşklarım mı? Bir nefesle solabilen bu şeyler,
Bir yanardağ ateşi le kömür gibi karardı;
Şimdi ise yerlerinde bir sıtmalı yel eser.

Evet, benim her şi'rimde yılan dişli diken var;
Sizler gidin, bal verecek yeni açmış gül bulun.
Belki benim acı sesim kulakları tırmalar;
Sizler gidin, genç kızların türküsüyle şen olun.

Varın sizler, onlar ile korularda el ele.
Gezin, gülün, bir çift bülbül aşkı ile yaşayın;
Yalnız kendi, yalnız kendi ruhunuzu okşayın.

Zavallı ben, elimdeki şu üç telli saz ile
Milletimin felâketli hayatını söyleyim;
Dertlilerin göz yaşını çevrem ile sileyim!...$kitap$, 55) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 1, $kitap$Zavallılar$kitap$, $kitap$Köy muhtarı, beş yıl evvel kur’a çeken oğluyçün
Üç dört köyü üst üstüne aratarak birkaç gün
Yetim, yoksul, yosma, güzel bir kızcağız bulmuştu.
O yetimcik, kocasını kurtararak askerden
Bu ocağa «evim» diye sevinerek girmişken
Biraz sonra bir ortağın beslemesi olmuştu.

Bir yıl var ki dirlik yüzü görmemekte zavallı,
Bir yıl var ki bir dul gibi yürek yanık, göz yaşlı;
Bir yıl var ki ishak gibi ah etmede her gece,
Bir yıl var ki ırgat gibi bayırların sırtında.
Bir yıl var ki hayvan gibi yumruk, sopa altında.
Şimdi ise kovulmaklık isteniyor bu evcel...

Kaynana ile Damat

— Bu ne iştir?...
— Ne olmuş ki...
— Hiç bir şey yok, öyle ya,
Hep işlerin oldu bitti, şimdi asker değilsin.
Artık onu ne yapmalı?... Yakalardan atmalı,
Bir kahpenin kucağına yaslanarak yatmalı;
Beride de o yetimcik varsın ölsün, gebersin.
— Bir suç muymuş, dörde kadar hakkım yok mu almaya?
— Hakkın vardır; fakat bir yol mollalardan sor, öğren,
Bak, bir molla sana der mi: «Bir karını hoş kullan;
Ötekini ağlat, inlet, her dakika ağula.»
Ona günah değil mi ki göz yaşında boğula?
Öküz gibi...
— Edepsizlik edip durma oradan.
— Söyle, söyle, sövmek değil, öldürürsün istersen.
Çünkü benim hiç kimsem yok, yardımcım yok, yalnızım.
Ben yoksulum; senin baban köyün zengin muhtarı.
Ben zayıfım; senin kolun benimkinden kuvvetli.
Sen uslusun, akıllısın; ben bir ahmak, bir deli.
Sen her şeysin; ben zavallı, eksik etek bir karı.
Lâkin ben de bir anayım!...
— Yıkıl şurdan!...
— Ya kızım?
Ya her gece yastığına yaşlar saçan o yavrum,
O, n'olacak?...
— O da gitsin cehenneme yolu var!
— Ey Allah'ın zalimleri! onu niçin aldınız,
Sonra böyle soldurarak çamurlara çaldınız?
Bir gün olur sizleri de öç alıcı Hak çalar.

— Haydi carlan, gel gidelim, gel gidelim, gel kuzum.
Sus ağlama, benim ahu gözlü, yosma meleğim.
Artık bitti acı sözler, artık bitti dayaklar;
Onun olsun o bahçeler, o altınlar, inciler,
Onun olsun o tarlalar, o inekler, keçiler,
Onun olsun o dört gözlü, ak sıvalı konaklar!...
Sana yeter benim damım, kara kuru ekmeğim!...
**
Bahtsız gelin, eski bir car altında,
Gözü artta, ağlayarak gidiyor...
Nineciği, bu zavallı kadın da:
«Anan sana kurban olsun, sus!» diyor.

Yürüyorlar: sanki yaslı her bir yer;
Yürüyorlar: diken olmuş hep güller;
Yürüyorlar: kan ağlıyor her ırmak;
Yürüyorlar: bir taşlıkta yalnayak!...

Köyün büyük meydanına gelince,
İçlerinden dediler ki: «Ah bu yer!...
Burda neler yapılmıştı kaç gece?
Hep yalanmış o dernekler, şenlikler!»

Biraz daha sağa, sola yüründü;
Artık viran kulübecik göründü.
İkisinin yüzünde de renk soldu.
Kan çanağı gözlerine yaş doldu.
**

Zavallıcık eve girdi, yere döşek yayıldı;
İçersine cansız imiş gibi düştü, bayıldı.
Ateş, alev içersinde dalıp dalıp gidişler
Ninesini çılgın gibi sokaklara uğrattı.
Ona köy köy, hekim, hoca, ilâç, şifa arattı;
Kadıncağız bırakmadı baş vurmadık hiç bir yer!

**

Bugün tamam onuncu gün. Hâlâ iyi olmadı;
Ne hekimden, ne hocadan hiç bir şifa bulmadı;
Hak’tan başka hiç bir yerden artık ümit kalmadı.
Biçare kız pek bozulmuş, kadit olmuş her yeri;
Yanakları deri kalmış, sönmüş güzel gözleri...
O ipince boğazında bir boğucu hırıltı!...

Ana ile Kızı

- Ne istersin?

- Bilmem ki!

- Biraz ayran içer misin? Şifalıdır.

- Ha. peki.

- Vay başıma!... Her tarafı ateş gibi yanıyor!...

Yine daldı: bak bak. yine o çapkını anıyor.
Keşke o gün gelmeseydi; lâkin o, gitsin dedi;
Kendisi de, orda iken, gelmesini istedi.

İşte yine sayıklıyor:
«O nasılsa ben de öyle bir canım;
Niçin beni dövüyorsun?... Bak, çürüdü her yanım...»

Ah evlâdım uğurunda ben kendimi kul ettim;
Genç ömrümü yüz bir mihnet içersinde tükettim.
Seni baban bir yaşında yetim koydu kucakta;
Ne çul vardı altta üstte, ne od vardı ocakta;
Ben seninçün tarlalarda kan terlere batardım;
Pazarlara yalın ayak koşar, odun satardım.
Bir kerecik gülmen için bir soytarı olurdum,
Bir damlacık göz yaşında ne ağular bulurdum;
Ah ben sen,i çiçek gibi, esen yelden korurken
Taş yürekli bir canavar pençesine düştün sen!...

Sayıklama pek sıklaştı:
«Bu gece de koynunda!...
Bak, sağ kolu işte yine, yine onnu boynunda».

«Merhametsiz!... Evlâdımın eksiği ne, suçu ne?...
O, yüzünün akı ile girmedi mi evine?
Bunca yıldır bir aybını söyledi mi bir insan?
Ocağına canla. başla olmadı mı kul, kurban?
Ah, sen onu tepe tepe kullanarak yıllarla,
Sonra bunca emeğini yaratmadın bir pula!...

Benim yavrum şu iki yüz evli köyde bir idi,
Bu yerlerde onun yoktu güzellikte menendi...
O açılmış gül yanağı, süt köpüğü gerdanı,
On beş örgü sırma saçı bayıltırdı insanı;
İşte hâlâ baygın, lâkin yine ahu o gözler!...

Ah, o vakti vermeliydim isstiyorken o rençper!...
Kandırdılar, bana «Kadın, ver kızını, zengin yer;
Sakın dönme, bırak, yetim rahat etsin.» dediler.

Ben biçare, bu sözlere budalaca inandım;
İnsan yüzlü şeytanların düzenine aldandım.
Sanmıştım ki: nerde altın varsa dirlik ordadır;
Bir insana zenginlikler saadetler yaratır.

Ne o kızım? O tarafa bakma yavrum, bak bana;
Gözlerini bana çevir, çevir kızım bu yana!...

«Geliyorum!»
Gözler döndü. Ah, uçuyor yuvadan!...
Ey kurumuş sarı ota can verici Yaradan!
Sen yavrumu ıssız kalan ocağıma bağışla;
Yetimimin mezarında yaş saçtırma bu dula.

«Çabuk olun; nerde benim telli pullu duvağım?..
O boşamış, artık orda değil imiş ortağım;
Düğün, düğün!»

Ah, gözleri yukarıya dikildi,
Ne oluyor? Niçin öyle birdenbire irkildi?...
Deli karı, hiç kimseyi görmedin mi ölürken?

Can veriyor!...

Gitti, gitti, gitti, gitti elimden;
Gitti, gitti, uçtu kuşum, ıssız kaldı yuvası;
Gitti, gitti, soldu gülüm, yas bağladı burası...
Ah, ben artık şimden sonra nerelere gideyim?...

Yavrum, yavrum! artık sensiz bu dünyada nideyim?
Şendin garip gönlün eşi, viran evin çerağı;
Şendin ömrün tek ümidi, zayıf elin dayağı!
Bundan sonra benim için bütün dünya mezardır;
Dağlar, taşlar... her şey bana seni söyler, ağlatır!...

Yavrum, yavrum! bu dünyada bir murada ermeden
Kara toprak içersine gireceksin yarın sen.
Dilerim ki sana eden hainler de bulsunlar.
Bir gün dirlik görmesinler, canlarından olsunlar!...

Ey Allah'ım! artık beni yaşatmakla kayırma,
Sen yavrumun vücudundan vücudumu ayırma.
Divanında evlâdımın davasını görürken
Bu davada beni dahi hazır eyle o gün sen!...$kitap$, 534) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 2, $kitap$Ahretlik$kitap$, $kitap$— Buyurunuz kahvenizi.
Baktım: bir kız, köy kızı!...
Yanağının çıkıklığı, minimini ağızı,
Her bir hali: «Anadolu koncasıyım!» demekte.

İç çekişi, titrek sesi, o kızarmış gözleri,
Melül melül bakışları, bükük boynu, her yeri
Birçok şeyler okutuyor bu acıklı çiçekte!...

— Kızım, senin anan, baban, kimin, kimsen var mı?
— Var.
— Neredeler?
— Onlar, bacım, hepsi köyde kaldılar.
— Nerelisin?
— Boluluyum.
— Niçin geldin?
— Bunaldık;

Tarlamızı süremedik; yiyeceksiz, aç kaldık.
— Peki, senin İstanbul’a gelmen ile n’olacak?
— Benim birkaç yıllığımla babam öküz alacak!...

Ne acıklı bir haldir bu?... Baba evlât satıyor,
Bir masumun gözlerine her gün yaşlar doluyor,
Bir el onun bal ömrüne her gün ağu katıyor,
Bir çift öküz uğurunda bir kız kurban oluyor.

Bari sizler dokunmayın, şu yuvasız kuşçuğa;
Dokunmayın, memleketin şu bereli gülüne;
Dokunmayın, annesizdir; dokunmayın çocuğa;
Dokunmayın, şimdi ağlar; dokunmayın gönlüne!...$kitap$, 81) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 3, $kitap$Anadolu$kitap$, $kitap$Gençliğe

Yürüyordum: Ağlıyordu ırmaklar,
Yürüyordum: Düşüyordu yapraklar,
Yürüyordum: Sararmıştı yaylalar,
Yürüyordum: Ekilmişti tarlalar.
Bir ses duydum, dönüp baktım, bir kadın:
Gözler dönük, kaşlar çatık, yüz azgın;
Derileri çatlak, bağrı kapkara;
Sağ elinin nasırında bir yara;
Başında bir eski püskü peştemal.
Koltuğunda bir yamalı boş çuval!..

**

— Ne o bacı?
— Ot yiyoruz, n'olacak!...
— Tarlan yok mu?
— Ne öküz var, ne toprak.
Bugüne dek ırgat gibi didindim;
Çifte gittim, ekin biçtim, geçindim.
Bundan sonra...
— Kocan nerde?
— Ben dulum;
Kocam şehit, bir ninem var, bir oğlum.

— Soyun, sopun?
— Onlar dahi hep yoksul!
Ah efendi, bize karşı İstanbul
Neden böyle bir sert, yalçın taş gibi?
Taşraların hayvanlık mı nasibi?

☆

Hayır hayır, bu nasibi almak için doğmadın.
Onun için doğdun ki sen, kadınlığın hakkıyle
Ocağının karşısında saadete eresin;
Göğüsünü kabarttıran anneliğin aşkıyla
Evlâdına sütün gibi pak duygular veresin.
Sen bir aziz yoldaşsın:
Senin sesin hayat için dövüşmeye koşturur,
Senin sevgin vatan için fedakârlık öğretir.
Senin yüzün insan için bir merhamet duyurur;
Senin ile insanoğlu yeryüzünü şenletir.

Lâkin bizler bu hakları unuttuk.
Kadınlığı hayvanlıkla bir tuttuk.
Ninen gibi sana dahi hor baktık;
Seni dahi garip, yoksul bıraktık!...

Evet, seni genç kocandan uzun yıllar ayırdık;
Sen zavallı, duvağına doymadığın bir günde
Bir ihtiyar kadın gibi haykırarak saç yoldun;
Birçok parlak dileklerle dolu olan gönlünde
Bir muradın ülkelerini göremeden dul oldun.
Günden güne bir kırık
Ağaç gibi içlenerek, yaprak gibi solarak
Tırtıl üşmüş dallar gibi kurumaya yüz tuttun;
Kadınlığın duygusunu genç bağrında uyuttun
Ve dedin ki: «Artık bana ne bir bahar, ne şafak!»

Bugün sende en yaralı bir rençperin derdi var;
Ağaların hasadını biçen paslı orağın
Sana yalnız ot ve diken demetleri söktürür;
Aç yavrunun çırılçıplak uyuduğu ocağın
Sana gece yarıları acı yaşlar döktürür.
Her şey seni hırpalar:
Memleketin ağır yükü senin zayıf sırtında.
Bu yük senin kemik kalmış vücudunu ezip yer.
Senin ömrün, kara bahtın demir eli altında.
Bu el senin kocan gibi oğlunu da sürükler.

Kinler için karalar bağlayan,
Zevkler için zelil, sefil ağlayan.
Acı gören, cefa çeken, ezilen.
Irzdan başka her şeyini veren sen!

Sen, şu güzel vatanında cehennemde gibisin;
Güz yaşınla ıslattığın kanlı toprak üstünde
Sana her yer bir çöl gibi cıvıltısız, çiçeksiz;
«Ekmek!» diye ağladığın sağır bir halk önünde
Sana herkes bir kurt gibi merhametsiz, yüreksiz...
Senin her bir ümidin
Ayrılıksız, yoksulluksuz bir dünyaya kalmıştır.
Oraya ki, masum çiftler hıçkırıksız yaşarlar;
O melekçe sevgilerle birbirini okşarlar
Ve burada Allah bütün dilekleri yaratır!

Ey mübarek Anadolu toprağı!
Hanı senin bahtiyarlık hukukun.
Hür düşüncen, millî duygun, kanunun?
Hani senin yeni ruhlu çocuğun.
Sevgin, neşen, çalgın, türkün, oyunun?

Ey dertliler yatağı!
Ne vakte dek, gençliğine hakaret,
Bu ayrılık, bu göz yaşı, bu ölüm?
Ne vakte dek, kızlarına esaret,
Bu sert demir, bu ağır yük, bu zulüm?

Yazık, sana ağlamayan şiire;
Yazık, sana titremeyen vicdana;
Yazık, sana uzanmayan ellere;
Yazık, seni kurtarmayan insana!..

Ey vatanın bağrı yanık bucağı!
Hani senin bereketli hasadın,
Yeşil yurdun, mesut çatın, şen çiftçin?
Hani senin medeniyet hayatın,
Yolun, köprün, kazman, iğnen, çekicin?
Ey Türklüğün otağı!
Ne vakte dek, bu acıklı sefalet,
Bu viranlık, bu inilti, bu kaygu?
Ne vakte dek, bu uğursuz cehalet,
Bu taassup, bu görenek, bu uyku?

Yazık, sana ağlamayan şiire;
Yazık, sana titremeyen vicdana;
Yazık, sana uzanmayan ellere;.
Yazık, seni kurtarmayan insana!...$kitap$, 311) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 4, $kitap$Sürücü$kitap$, $kitap$Gidiyorduk: Kar üstünde bir incecik çığırdan;
Gidiyorduk: İri buzlar sarkıtmıştı her saçak;
Gidiyorduk: Ben hayvanın üzerinde, o yayan;
Gidiyorduk: Ben giyimli, o zavallı yalnayak.

Sefilciğin yırtık pırtık bir uruba sırtında;
Görünüyor gibi idi vücudunun her yeri.
O çatlamış, mosmor olmuş dudakları altında
Birbirine vuruyordu beyaz, güzel dişleri.

— Oğlum, her bir seferinde sen kaç para alırsın?
— Bir metelik.
— Evin nerde? Kimin kimsen var mıdır?...
— Ne evim var, ne kimsem var...
— Gece nerde kalırsın?
— Ahırdaki gübrelikte... Sıcak olur, ısıtır.

Ey kimsesiz, sefil çocuk! ben seksen yıl yaşasam
Bu acıklı sözlerini hiç bir vakit unutmam...
Kim bilir ki bu akşam da böyle bir kış gününde,
Sana karşı duvar olan hangi ahır önünde
Aç ve çıplak bir dilenci gibi titrer durursun?
Ellerini: «Açın!» diye hangi taşa vurursun?...

Ah, bu acı hallerini düşündükçe senin ben,
Soğuk bir şey duyar gibi oluyorum içimden.
Ateşleri beyaz küllü mangalımın başında
Vücuduma kar yağıyor gibi bir şey olmada;
İşte ben de senin gibi titremeye başladım.
Donuyorum, çekiliyor her yerimden hayatım!...$kitap$, 95) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 5, $kitap$Kibritçi Kız$kitap$, $kitap$— Efendiler, kibrit, kibrit!... Üç kutusu on para!...

Merhametli beyefendi! Annem hasta, ekmeksiz;
Alın bunu, kuzum bana on paracık verin siz.

Yavrucuğun o lepiska, gür saçları dağınık,
Gözlerinin altı çürük, yüzü kirli ve yanık,
Üstü eski, ayağında koca bir çift kundura.

Şu talihsiz kızcağız da bir lokma ekmek için
Sokak sokak: «Kibrit!» diye dolaşıyor bütün gün
Nice çirkin, firengili yüzlere:
«Benim güzel beyim!» diyor, belki günde yüz kere.

— Kızım, senin baban kimdir? Senin evin nerede?
Bak, kırk para vereceğim, sorduğumu söyle de.
Baban yok mu, bilmez misin onu sen?
— Benim babam yoktur, evet, bilmiyorum onu ben!...

Biçare kız, her bir yerde gariptir;
Herkes onu: «Piç!» diyerek incitir.
Onun zayıf vücudunun üstüne
Bir kimsecik kanat gerip durmuyor;
Onun için hiç bir yürek vurmuyor.
Bugüne dek bilmemiş ki baba ne?...

Masumcuğu alçak görmek... Bu neden?
Bu çocuk da anasından doğarken
Minimini bir kanatsız kuş gibi
Yaratılmak kanununa baş eğmiş;
Öyle ise, suçsuz yere inciniş
Zavallının niçin olsun nasibi?...

Çalışıyor... Çalışmasın, ne yapsın?
Çalışmaktan başka yol yok ki sapsın.
Kendisiyçin çabalayan kimi var?
Kimi var ki bir ekmeği: «Al, ye!...» der;
Bir şey veren, ondan da bir şey ister...
Ah yoksulluk, ah babasız çocuklar!...$kitap$, 109) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 6, $kitap$On Para Ver$kitap$, $kitap$— Beyefendi, çoluğunun, çocuğunun başıyçin
On paracık sadaka ver; ihtiyarı sevindir.
— Öf, usandık bu dilenci sürüsünden, bütün gün.
Allah versin!
— Elim tutmaz, gözüm görmez, alildir!
— Allah versin...

Allah versin, yalan değil, pek gerçek.
Evet, Allah bu âlemde büyük, küçük herkese
İstediği şeyleri hep, çalışırsa verecek;
Lâkin onun eli tutmaz, yahut gözü görmezse,
O bir çuval kemik gibi sürüklenir durursa,
Süprüntülü kaldırımlar, keskin taşlar, duvarlar
Her gün onu düşürürse, ona yumruk vurursa...
Sorarım ki bu sakatçık ne iş görür, ne yapar?...

Toprak ondan nesi varsa esirger:
«Sen değilsin benim için ter döken;
Açlığından her ne olsan, gebersen,
İşte her şey, fakat sana vermem.» der.

İnsan onu iter, kakar, azarlar;
Hiç demez ki: «Bu mahluk da insandır,
Bu kalbi de acı sözler sızlatır,
Bunda dahi her ruh gibi bir ruh var.»

On para ver, bir düşmüşe el uzat;
Sağlamlara: «Yardım!» diyor bir sakat;
Zenginlikten hak istiyor yoksulluk.

On para ver, her gün gibi bugün de,
Çörden çöpten bir kulübe önünde
Ah, kim bilir, bekleşiyor kaç çocuk?...$kitap$, 92) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 7, $kitap$Kesildi mi Ellerin?$kitap$, $kitap$— Anne, anne, hişt, hişt!...
— O kim?
— Benim. Kalk, kalk, para ver.
— Ooh senmişsin, ödüm koptu...
— Yeri nerde? Kalk, göster!
— Çıldırdın mı, çocuk, bende para nerden olacak?
Benim gibi bir dul kadın kimden para alacak?
— Miras yedin...
— Onu baban sağlığında bitirdi;
Vur patlasın, çal oynasın, şurda burda yedirdi.
Param olsa el dikişi diker miyim? Böyle ben
Bir kör mumun...
— O masalı başkasına anlat sen;
Kalk, para ver!..
— Sarsma oğlum, Hak'tan korkun yok mudur?
Bir anaya kalkan eli...
— Sus, dırlanma...
— Vurma, dur;
Beni dinle, hangi ana para vermez oğluna?
Vallahi yok, olmuş olsa feda olsun yoluna.
— Kalk diyorum. «Para, para!» Şimdi seni vururum..
— Billâhi yok...
Ah, vuruldum. Aman, aman omuzum.
Oğul, oğul, beni vuran elin yere döşene!..
Hain evlât, beğendin mi? Bak ananın haline.
Ah, ben senden son vaktimde evlâtlıklar beklerken
Beni böyle al kanların içersine koydun sen!..

Ben seninçün doğmuş idim, ben seninçün yaşardım;
Sendin benim her düşüncem, sendin benim her derdim!
Bir parçacık benzin uçsa, bir kerecik: «Of!» desen,
Ne cehennem azapları çeker idim o gün ben.

İşte artık senin için çarpan yürek duruyor,
Ağlayan göz kapanıyor, gülen dudak kuruyor,
Çalışan el uyuşuyor; rahat olsun her yerin!..

Kim derdi ki, o koynumda büyüttüğüm ellerin
Benim şu ak, şu kınalı saçlarımdan tutarak
Acımadan, titremeden bana bıçak vuracak?..
Bu ne yürek? Para için insanlıktan geçiyor;
Bu ne alçak susayış ki ana kanı içiyor!
Seni böyle kimler etti, kanlı cellât, canavar?..

Hayır hayır, onlarda da senden pek çok duygu var:
Senin elin, bir cellâdın bıçağından duygusuz;
Senin elin, bir kaplanın tırnağından duygusuz;
Senin elin, kan kökücü her bir şeyden haindir.
Ah, bir cellât senin gibi kanlıları gebertir;
Bir kaplan da anasından başkasını pençeler.

Haram olsun, o uykusuz bıraktığın geceler;
Bugüne dek emeklerim dursun iki gözüne;
Kan yerine irin olsun emdiklerin!...
O kan ne?..
O damlayan kimin kanı, avucunun içinden?..
Yoksa beni vurur iken, bana bıçak saplarken
Kesildi mi ellerin?..
Of, sızlıyor omuz başım, yaralarım pek derin!

Kaç buradan, seni şimdi gelip burda tutarlar;
Zincir vurup o karanlık zindanlara atarlar;
Kaç buradan kuş gibi!
Ben kanımı helâl ettim, sen de affet ya Rabbi!...$kitap$, 193) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 8, $kitap$Zavallı Kayıkçı$kitap$, $kitap$Şu kayıkçı, kötü yerde yakalanmış boraya;
O, şu sığın önlerinde, epey vakitten beri
Dalgalarla dövüşüyor, gelemiyor ileri.

Yazık, yazık, kendisini atamazsa karaya.
Bu geceden başlayarak bir ev halkı bunalır;
Kuru toprak üzerinde beş altı can aç kalır.

Batı yeli, su yüzünü altüst eden bu çılgın,
Yılan gibi ıslıklarla ağu gibi esiyor.
Koca koca vapurların yollarını kesiyor.
O kayığın atıldığı bir yosunlu taşlığın
Açığında dalgacıklar büyüyor,
Şahlanarak gökyüzünden uçan kuşu kapıyor,
Uğrağına ne gelirse dövüyor,
Uğuldaya uğuldaya kıyılara çarpıyor.

Babacığım, Tufan olsa şu şimdiki fırtına,
Sen Nuh gibi gönül bağla, merhametli Tanrı'na.
Ancak, sen de biraz daha kuvvetini al ele;
İşte, işte, uzak değil; yüz adım yok iskele.

Biçarede renk kalmamış, ak pak olmuş bet beniz,
Can çekilmiş, kuvvet bitmiş, buz kesilmiş el, ayak.
Vah zavallı! kürekleri tutamıyor, atacak.

Ah, bütün gün insanları çekip yutan şu deniz
Buna dahi ne bir baba, ne de zayıf diyecek;
Sefilciği haykırttıra haykırttıra yiyecek!

Hain deniz, o büsbütün azgınlaşan canavar,
Bu kayığın üstüne de birkaç dalga atıyor;
Artık kayık çalkanmıyor, suya doğru batıyor.
İçindeki bahtsız insan, o altmışlık ihtiyar
Kürekleri bırakarak elinden
Kıyılara: «Can kurtarın!» diyer feryat ediyor.
Sular onun vücudunu çekerken
Boğuk boğuk haykırıyor, dibe doğru gidiyor!...

Kanlı mahluk, senin her gün kemirdiğin topraklar
İçersinde birçok insan kemiğiyle eti var.
Sen mideni bunlar ile doyururken, beslerken
Ne çıkacak şuncağızın vücudunu yemekten?...

— Ey kardeşler! borç değil mi herkese,
Kulak vermek, yardım etmek şu sese?...

— Hava çok sert, ağu gibi esiyor;
Vapurların yollarını kesiyor!...

Karanlıklarda$kitap$, 146) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 9, $kitap$Çiçekçiğim$kitap$, $kitap$Demiştim ki: «Oh bu yerde kendisiyçin yok korku.
Artık onu ne hayvan yer, ne de böcek yaralar.»
Bugün baktım: Beniz soluk, sarımtırak yapraklar...
Uçup gitmiş o güzellik, o pembelik, o koku.

Evet, evet, dün sabahtı, çiçekliğin içinden
Baygın baygın bakınırdı, ölgün ölgün gülerdi.
Ah ben onda bir berecik görmemeyi isterken
Zavallıya ben vermişim öldürücü bir derdi.

Şu çiçekler, genç kızların başlarına takılsa,
Öksüz gibi okşanılsa, alil gibi bakılsa
Onlar yine içleniyor; böyle çabuk soluyor.

Sakın sizler, ayırmayın; bir çiçeği bir toprak,
Tetiştiği aziz bir yer üzerinden ayırmak
İşte böyle azap veren zalim bir iş oluyor!...$kitap$, 55) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 10, $kitap$Bırak Şu Kuşçağızı$kitap$, $kitap$Bırak konsun, şu koskoca ormanlığın içinden
Biçareye bir dikenli kara çalı çok mudur?
O da tıpkı sizin gibi bir kanunla yaşarken
Yeryüzünde onun da bir küçük hakkı yok mudur?

Bırak ötsün, madameki hep yuvalar bir yerde
Bu sevimli ruh da sizin hemşeriniz sayılır.
Madameki dökülecek bir derdi var içerde,
Bu acıklı ses de sizin bir şi'riniz sayılır.

Bırak uçsun ufuklara...
O ne? Düştü, yaralı!...
Aman tırnak değmesin, çırpınmasın zavallı;
Yarasını kanatmak hayatını bitirir.

Bırak, bir gün senin de pencerende cıvıldar;
Üzerine doğacak bir şafağı selâmlar;
Sana pembe baharın müjdesini getirir!...$kitap$, 52) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 11, $kitap$Bıçaksız Katiller$kitap$, $kitap$Diyorlar ki: «Bak, şu katil, insan değil, canavar;
Bir masumu kaplan gibi parçaladı o alçak.
Madameki kan dökene ceza veren kanun var;
Bu hain de elbet bir gün ettiğini bulacak!...»

Lâkin neden zindan, zincir, satır, her şey bunlara?
İçimizde katil olan bunlar mıdır yalınız?...
Her ölenin gövdesinde bulunur mu bir yara?
İnsanoğlu, cinayetler yapmıyor mu bıçaksız?...

İşte size bir çocuk ki, sürünüyor sokakta;
İşte size bir kadın ki, inildiyor yatakta;
Bakın, bunlar bıçaklarla ölenlerden daha çok!...

Zavallılar, şu hayattan bir küçük tat almadan
Ağlayarak, inleyerek gidiyorlar dünyadan...
Ya ne için bu bıçaksız katillere bir şey yok?...$kitap$, 56) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 12, $kitap$Issız Ev$kitap$, $kitap$Acep şu ev neden böyle ıssız, sönük, karanlık?...
Bak içinde ne bir mum var, ne bir çocuk sesi var.
Kapısında bir aç toprak, bacasında viranlık;
Nerde ise temeline tüneyecek baykuşlar!...

Eğer bura bir ölüye mezar dahi olsaydı,
Yine onun eşiğinde ayak izi olurdu.
Zira ana kucağında bıraktığı evlâdı
Bir gün baba mezarını arayarak bulurdu.

Ah, ne olur şimdi şurdan biri çıksa, ses verse,
Bana büyük, görülmemiş bir keramet gösterse...
Ben bu şeye şu dik başlı felsefemle inansam.

Evet, ruhum hayat sesi, insan sesi dinlese,
Hatta o ses feryat olsa, acı acı inlese...
Ben bu hale şu yaralı yüreğimle katlansam!...$kitap$, 53) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 13, $kitap$Çekiç Altında$kitap$, $kitap$Ey toprağın işkenceye dayanıklı madeni!
Senin külçen şu gıranit taşlarından sert iken
Niçin hafif bir vuruşla inliyorsun böyle sen?

Bak, şu altın, senin gibi çıkarmıyor sesini;
Onun sesi bir dertli ses, bir inilti değildir;
Ah, halbuki örsünüz bir, sizi döven çekiç bir.

— Benim sesim ağlar, inler, yürekleri titretir.
Zira beni döven çekiç benim kendi cinsimden;
Altın için bir yabancı, başka cinsten bir maden.

Çekiç bana bir unulmaz yara açan bir eldir;
Bilmez misin yâr eliyle incitilen gönüller
Çok zamanlar sızlayıcı yaralarla ah eyler!..

Çocuklarınla$kitap$, 49) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 14, $kitap$Beşiğin Önünde$kitap$, $kitap$Hürriyet Kahramanlarından

Enver Beye

— Ağlamıyor...
— Merak etme, uzun sürmez, çok ağlar;
Vakt olur ki ağlamaktan ömrü, günü kararır;
Elâ gözler içe kaçar, gül yanaklar sararır.
Şakaklardan kemik fırlar, tombul eller zayıflar.
Sen dersin ki: «İnsan neden göz yaşları dökecek?
Bak, tabiat her bucaktan gülmededir yüzlere;
Bak, ne parlak güzellikler serpilmiştir her yere;
Bak, her bir şey sevimli, hoş; oh, her yerde nur, çiçek.

Böyle güzel bir âlemde ağlamak mı?...
Ağlamak!...
Zira bizim hayatımız, baharına ermedi.
Hürriyetin hiç bir dalı bize yemiş vermedi.
Bilmez misin, zincir sesi işitilen bir toprak
Cennet olsa, bizim için bir karanlık zindandır;
Bizim için, pembe şafak bir kırmızı kefendir;
Bizim için, bir sadberk gül bir yabani dikendir;
Bizim için, bir güvercin bir ağulu yılandır.

Gençlik bize, aşkın ballı Kadehini sunmadı.
Yirmi yaşın sevincini, ümidini tatmadık;
Hiç bir gece saadetin kucağında yatmadık.
O talihsiz kullarız ki, bir yük olan hayatı
Eski Mısr’ın esirleri gibi çekip sürürüz
Onlar gibi, her bir şeye gözümüzü yumarız;
Onlar gibi, yalnız, yalnız gökten yardım umarız;
Onlar gibi, ağlayarak kabre doğru yürürüz.
Gerçektir ki kıtlık, birçok vahşilikler ettirir;
Bir zelzele, yüz binlerce ocakları söndürür;
Bir hastalık, memleketi mezarlığa döndürür.
Zulüm ise bu şeylerden merhametli değildir:
Vatanını yıkıp yakan fenalıklar onundur;
O bildiğin yaslı yerler, viraneler onundur;

Şu duyduğun iniltiler, hıçkırıklar onundur.
Ben zavallı, yoksul oldum: «Açım, ekmek ver!...» dedim;
Mazlum oldum, adaletin eşiğinde haykırdım;
Esir oldum, hürriyetin kürsüsünde bağırdım;
Her şey oldum.. Kurtarıcı kahramanlar istedim
Pek yazık ki bugüne dek böyle yiğit çıkmadı
Beşikleri tabut yapan, yangınlarla ısınan,
Midesinin açlığını vicdan bilen bir insan...
İşte sana yaşadığın alçak devrin evlâdı!...$kitap$, 158) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 15, $kitap$İlk Yara$kitap$, $kitap$Gülüyordu: Mavi göğe, bulutlara, göllere;
Gülüyordu: Minareye, kiliseye, her yere;
Gülüyordu: Akan suya, uçan kuşa, çiçeğe:
Gülüyordu: Yangınlara, hançerlere, her şeye.

Hekim geldi, ona dahi gül dudaklar açıldı;
Tombul eller uzanarak: «Hıh, hıh!» diye atıldı;
Çok geçmedi, ev içine yayıldı bir yaygara;
Minimini bir pazıdan kan damlattı bir yara.

Şimdi her kim kendisini kucaklamak isterse,
En sevdiği oyuncağı göstererek: «Gel!» derse
Artık öyle atılmıyor, elleriyle itiyor

Sonra o gül dudağını kıvırarak ağlıyor;
Ninesinin kucağında kendisini saklıyor
Ve başını kaldırarak: «Anne, de de yap!» diyor.$kitap$, 53) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 16, $kitap$Ya Ölürsem Ne Yaparlar ?$kitap$, $kitap$Diyordu ki: «Sen çıkınca bilir misin ne olur?
Ardın sıra: «Baba, baba!» diye seni çağırır;
Yüzükoyun yere düşer, acı acı haykırır.
Her gün böyle hıçkırıklar içersinde boğulur.»

Ya ölürsem ne yaparlar?... Ah yine mi bu baykuş?...
Çık beynimden ey Azrail kıyafetli düşünce!
Pençe atma, yüreğinde ümit dolu bir gence;
Bırak beni, bak, her yavrum bir kanatsız küçük kuş!...

Ey Allah’ım, dizlerime, kollanma kuvvet ver;
Yürüyeyim, beni tutan şu sokaktan kaçayım;
Bir kırlangıç kuşu gibi kanatlanıp uçayım.

Şu bugünkü dövüşte de düşmeyerek yaşayım;
Bu akşam da, alnımda ter, evciğime koşayım;
Ta ki benim o sevgili çocuklarım gülsünler!...$kitap$, 55) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 17, $kitap$Yavrumun Mezarında$kitap$, $kitap$Bir sert rüzgâr esse idi, ovaların yüzünde.
Sanırdım ki benim körpe fidanımı sökecek;
Elmas yaşlar parlasaydı, o gök elâ gözünde.
Sanırdım ki yanağının güllerini dökecek.

Ömrün uzun yıllarını ona pek az bulurken
Kanadından yaralanmış bir kuş gibi yıkıldı;
Üzerine sıkı sıkı bastırdığım göğsümden
Ayrılarak şu dar, soğuk kabr içine tıkıldı.

Zalim ölüm, ummadığım bir saatta benim de
Hayatımın sevincini, ümidini hep aldı;
Birçok acı düşünceler... İşte bana bu kaldı!...

Bir örülmüş mezar gibi ıssız kalan evimde
Benim dahi üzerimde onu örten şu mermer;
Beni dahi kemirmede onu yiyen şu aç yer!...

sargılar

Müjdeciler$kitap$, 54) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 18, $kitap$Gütenberg$kitap$, $kitap$İbrahim Müteferrika'ya

Millî diller, o vakitler bütün Garp bunu tahkir ederdi;
Dudaklarda Aristo'nun Latince tefsirleri gezerdi;
Şakirt, ilmi papazların ağzından öğrenmeye giderdi;
Fikirleri, zincirleri çözülmez muammalar ezerdi.

Bu asırda sen dualar, resimler basmak için çalıştın:
O amele gömleğinin altında çok geceler aç yattın;
Asaletli ellerini dilenci zilletiyle uzattın;
Fakat bir gün bu acıklı perdeyi kapatmaya çalıştın.

Birdenbire geniş, erkek alnını gurur ile kaldırdın;
Sanatların esrar dolu ufkuna gözlerini daldırdın;
Bir icadı, mıknatıslı dehana bir çöp gibi ram ettin.

Avrupa’ya maarifi, millî dil enkazıyle kurdurttun;
Milletleri yeni hayat önünde hülya ile durdurttun;
Ancak yine sen, o perde altında, bir ekmeğe hasrettin.$kitap$, 65) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 19, $kitap$Martin Luther$kitap$, $kitap$Musa Carullah Efendiye

Evet, o gün, sen Roma’nın o korkunç esrarını anladın;
Bir cehennem görmüş gibi bu fesat ocağına bağırdın;
Bir koncayı ısıtmayan aşkların talihine ağladın;
Vicdanları, mezhepteki hikmetin etrafına çağırdın.

İncil'ini uzatarak dedin ki: «Ey İsa’nın ümmeti,
İşte size, iyilikle cenneti kazandıran bir kitap;
Adil Allah, aklı yalnız Papa’nın kafasına vermedi;
İnsan olan bunu anlar; bakınız, nasıl sade bir hitap!...»

Bu yıldırım, başlardaki o paslı zembereğe dokundu;
Fikirleri uyandırdı, mantığın meydanına çıkıldı;
Vatikan'ın yalanlan bir çürük duvar gibi yıkıldı.

Ondan sonra insanlığın kaderi yavaş yavaş okundu;
İnsanların bahtiyarlık hakkıyle doğduktan bilindi;
Ve ruhlardan şu dünyayı hor görmek itikadı silindi.$kitap$, 65) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 20, $kitap$Kristof Kolomb$kitap$, $kitap$«Kızıl Elma»» şairine

Sen o zaman, bu dünyanın yuvarlak olduğunu sezmiştin:
Zekân ile garbı şarkta bulmaklık ümidine kanmıştın.
Zengin Hind’e beslediğin bir aşkın ateşiyle yanmıştın
Bu uğurda, b ir serseri ömrüyle ülke ülke gezmiştin

Fakat bir gün sevinçlerle Palos’tan pupa yelken ayrıldın:
Birkaç aylar enginlerde boğucu dalgalarla uğraştın;
Bulutlardan haber sordun, kuşların kanadına sarıldın;
Meltemlerle okşanılan çiçekli bir kumsala yanaştın.

O alçakça nankörlükler, senin de vicdanım dişledi;
Bu, dehanın nasibidir; acıya katlanmayan kaybeyler;
Talih, ruhun feryadını susturan kahramana gülümser.

Amerika!... Senin ırkın bu altın madeninde işledi;
O, yoksulu zengin etti, cahile yeni bir şey öğretti;
Bundan doğan yeni fikir, herkese yeni hukuk istetti.

Bırak Beni Haykırayım$kitap$, 69) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 21, $kitap$Bırak Beni Haykırayım$kitap$, $kitap$Ben en hakir bir insanı kardeş duyan bir ruhum;
Bende esir yaratmayan bir Tanrı'ya iman var;
Paçavralar altındaki yoksul beni yaralar;

Mazlumların intikamı olmak için doğmuşum.
Volkan söner, lâkin benim alevlerim eksilmez;
Bora geçer, lâkin benim köpüklerim kesilmez.

Bırak beni haykırayım, susarsam sen matem et!
Unutma ki şairleri haykırmayan bir millet
Sevenleri toprak olmuş öksüz çocuk gibidir;

Zaman ona kan damlayan dişlerini gösterir.
Bu zavallı sürü için ne merhamet, ne hukuk;
Yalnız bir sert bakışlı göz, yalnız ağır bir yumruk!...

Hürriyet Yolunda$kitap$, 49) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 22, $kitap$Biliniz ki Ey Gaddarlar$kitap$, $kitap$Hürriyet kahramanlarından

Halil Beye

Evet sîzler, varın bize asla şiir yazdırtmaym;
Şu millete can verecek hiç bir kitap bastırtmayın;
Vahşet tamam olmak için her mektebi kapattırın;
Buhari-i Şerif gibi Kur’anı da toplattırın.

Eğer bundan ümidiniz fikirleri körletmekse.
Karanlıklar içersinde korkusuzca zulmetmekse
Şunu iyi biliniz ki ey gaddarlar,

Bugün sizin karşınızda feryat eden bir millet var!
O millet ki kuru toprak üzerinde zelil, sefil;
Ettiğiniz zulümlerden bir dakika rahat değil.
Arkasında bir ağır yük, yakasında demir pençe;
Zavallıya ömür demek en acıklı bir işkence.

Soranm ki hangi millet bu hayata katlanmıştır?
Köleliği kendisiyçin bir mukaddes hak sanmıştır?
Zulme karşı kahramanca durmamıştır?
Onun kaplan kafasına yumruğunu vurmamıştır?...

Bu âlemde insanları hür yaratan Cenabı Hak
Her millete zincirini kırdırtmıştır, kırdırtacak;
Haksızlıklar en beyinsiz cahillere fikir verir;
Zalimlerin kendileri mazlumlara yol gösterir.

İşte sizin zulmünüzün kudurduğu şu toprakta
Bu millet de bir inkılâp tarihini okumakta...
Her bucakta yanık yanık inildeyen mazlum sesi
Onun için en ateşli bir ihtilâl manzumesi!...$kitap$, 99) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 23, $kitap$Vatan Tehlikede$kitap$, $kitap$Şu istibdat hükümeti. Türkiye’ye tehlike!...
Bakın, mesut etmek için her şey olan bir ülke.
Her kuvvet; maksadına ram eyleyen bir ümmet.
Üç kıtada cihangirce hüküm süren bir devlet...
Şu saatta bir karanlık uçurumun* üstünde;
Tüy ürperten bir ölümün önünde!...
Zira mülkte adalet yok, hürriyet yok, hukuk yok;
Hükümette haksızlık çok, ahaliye zulüm çok.
Her bucakta: demir elli istibdat;
Her bucakta: kaplan dişli cehalet;
Her bucakta: ölüm yüzlü sefalet;
Her bucakta: bin inilti, bin feryat!...

İşte size İstanbul ki, tamamıyle eski Bizans, o Babil!
Sarayları kasaphane, mektepleri birer fesat ocağı;
Kışlaları mahpushane, meclisleri birer casus yatağı;
İş başında olanları hep zelil.

Abdülhamit istiyor ki: «Hukuk!» diye haykıracak üdeba.
Zalimleri şeriatın kılıcıyle devirecek ulema...
Otuz yıldır işlenilen zulümleri hep adalet bilsinler.
Tarihini kirlettiği toprağın,
Bir paçavra eylediği bayrağın,
Nahak yere döktürdüğü kanların,
Yaktırdığı canların...
Sorulacak hesabını zihinlerden silsinler.

Vükelâsı kendisine Tanrı gibi tapsınlar,
Emredince Peygamberin merkadini satsınlar,
Beytullah’a mancınıkla ağır taşlar atsınlar;
Her bir zulmü, fenalığı irkilmeden yapsınlar!...

Şu zavallı millet için Meşrutiyet cinayet...
Adaleti düşünen baş ezilir.
Müsavatı söyleyen dil kesilir;
Hürriyetle çırpınan kalp haindir.
Edebiyat, ilim, sanat, tarih, hukuk hep yasak;
Memlekete yeni talih verecekler kör, çolak...
Onun için hamiyet,
Vatan aşkı, millet sözü, bir makale, bir şiir
Bağışlanmaz suçlardır ki, bu uğurda her gence
Vahşileri utandıran türlü türlü işkence:
Zindanlarda bu mazluma zincirler.
Biçareye kızdırılmış demirler.
Biçareye soğuk sular, tomruklar.
Murdar sözler, yumruklar;
Biçareye Marmara’da kanlı kanlı ölümler;
Biçareye hiç bir yerde yapılmayan zulümler!...

İşte size taşralar ki, her bucağı bir harabe, bir mezar!
Köylerinde iniltili kulübeler, örümcekli boş hanlar.
Dağlarında dönmez olmuş değirmenler; soygun vermiş kervanlar;
Her yerinde yangın, yağma, zulüm var.

Abdülhamit istiyor ki: Vatan için silâhlanan askerler.
Herkes gibi rahat ömür sürmek için doğmuş olan rençperler...
Kendisinin hayvanlaşmış birer miskin esirleri olsunlar.
Duvarlarda paslı kalan oraklar,
Alevleri gür parlayan ocaklar,
İşsiz, güçsüz, çırılçıplak bir millet,
Şu harabe memleket...
Birçok doymaz tamahlara milyonları bulsunlar.

Valileri Beytülmal'den avuç avuç çalsınlar,
«Para» diye yetimlerin evlerini yıksınlar,
Asker ırzı gelinleri zindanlara tıksınlar,
Hastaların altlarından döşekleri alsınlar.

Şu biçare millet için bahtiyarlık bir rüya,
Talih demek bir acıklı felâket.
Hayat demek bir sürekli esaret,
Hakkaniyet bir kuru laf, bir yalan,
Her mahkeme, zayıflara zulmeyleyen bir kuvvet;
Her bir kanun, fakirleri mahkûm eden bir alet.
Onun için bu dünya,
Bir yalancı cennet gibi güzel olan şu vatan
Bir cehennem sayılır ki burda bahtsız hemşeri,
Memurların, ağaların mazlum, âciz esiri...
Bütün yükler bu sefilin sırtında,
Zavallıcık her gün kırbaç altında;
Zavallıcık evsiz, barksız, ocaksız,
Tohumluksuz, topraksız;
Zavallının sapan süren kancığı ekmeksiz;
Zavallının körpe kuzu yavruları gömleksiz!...

Vatandaşlar, hür ve mesut ömür sürmek bir hakken.
Esir olmak, mazlum olmak, sefil olmak bu neden?...
Bu milletin çektiği ne?... Bu istibdat ne demek?...
Bir hamiyet göstermezsen vatan elden gidecek.
Kanlarımız kurudu mu? Kollarımız çolak mı?
Vazifemiz hayvan gibi durmak mı?...
Hayır, hayır... Fedailik gömleğini giyerek.
Yüksek sesle: «Meşrutiyet, yahut ölüm !» diyerek
Hürriyetin bayrağını açalım,
Zalimlerin önlerine çıkalım.
İstibdadı temelinden yıkalım.
Bu uğurda kanımızı saçalım!...$kitap$, 313) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 24, $kitap$İşte O Gün$kitap$, $kitap$Orhun ve Ganj'ın evlâtlarına

Bu âlemde bir iş yok ki sıkıntısız yapılsın.
Bizi yeşil dallarında imrendiren her yemiş.
Zahmet çeken insanların elleriyle yetişmiş;
Benim dahi çiçeklerim varsın, öyle açılsın.

Eğer lâzım gelir ise kanım dahi dökülsün.
Tutan olsun, dalgalarım gururlan devirsin;
Yangın olsun, alevlerim zulümleri kemirsin;
Bulut olsun, güneş olsun, bahar olsun ve gülsün!

Ah o zaman, zincirlerin kırıldığı bu günde,
O mukaddes hürriyetin al şafağı önünde:

İnsan güler, toprak güler, deniz güler, gök güler;
Ve her kardeş: «Ben dünyayı, ben hayatı severim;
İsterim ki benim ümit, sevinç dolu günlerim
İşte böyle parlasın, işte böyle aksın!» der.

Haklarını alanların şi’ri olan bu saf ses
Her yuvadan bülbüllerin demi gibi yükselir,
Kulaklara serbest akan sular gibi hoş gelir;
Bunun ruha verdiğini bir musiki veremez.

Bu saatta ben de derin bir uykuya dalarım;
Artık benden ne bir volkan ve ne de bir yıldırım!...$kitap$, 81) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 25, $kitap$Ya Bir Mezar, ya Zindan$kitap$, $kitap$Bu millette zalime dinsizden çok kinler var;
Bir taht âdil değilse, mihrap olsa parçalar.
Sen bu kinden kork, sakın;
Elindeki kuvvetle kalbin gurur duymasın.

Zira senin yedi kat surlu büyük sarayın.
Dört yanını kuşatan hafiyeler alayın,
O ateşin, demirin,
O zindanın, sürgünün, cehennemin, her şeyin...

Bir milletin önünde bir örümcek ağıdır;
O, bir saat içinde bu kuvveti dağıtır;
Anlatır ki: Adalet, her bir şeyden yücedir;

Mazlumların kolları birer pulat pençedir.
Hak girmeyen sarayın akıbeti: Kül, duman;
Müstebidin nasibi: Ya bir mezar, ya zindan!...

10 TEMMUZ

İttihat ve Terakki Cemiyetine

Şu dağların, ovaların seslerine kulak verin;
Bakın, her yer sanki coşkun deniz gibi bağırıyor.
Evler, köyler zincirleri parçalayan beldelerin:
«Ya hürriyet, yahut ölüm!» türküsünü çağırıyor.

Hani nerde ağızları kilitleyen o pençeler.
Ahalinin kuvvetini hiçe sayan o yiğitler?
Hani nerde, hür başlara mezar kazan o geceler.
Bir intikam saatından çekinmeyen müstebitler?...

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın !» dedi:
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi

Titreyiniz, zira sizler bize karşı cellâttınız;
Bağrımıza vurduğunuz demir gibi kalpsizdiniz...
Yüz binlerce anaları, oğulları ağlattınız;
Düne kadar evler yıkan, canlar yakan hep sizdinız.

Aklınıza gelmezdi ki, hiç bir vakit zincir, zindan
Kalplerinde vatan aşkı çarpanları titretemez.
Hürriyetin o mukaddes rüyaları alev saçan
Alınlardan en sönük bir kıvılcımı körletemez.

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın !» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Bugün eski bir dünyanın yıkıntısı üzerine
93’ün meşrutiyet saltanatı yükseliyor;
Orhan’ların, Selim lerin o sevgili illerine
Bir Kanun-ı Esasî’yle yeni baştan can geliyor.

Bundan sonra her Osmanlı, şu Türkiye toprağında
Mabediyle, mektebiyle, her şeyiyle hür olacak;
Bir ak mermer saray kadar emin olan ocağında
Bir padişah gibi ömür sürmek için hak bulacak.

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Evet, artık hiç kimseye zulüm pençe salmayacak;
Bir kuvvetli tarafından zayıf malı yenmeyecek;
Yurdun hiç bir bucağında hâkim, mahkûm kalmayacak;
«Bu efendi, bunlar dahi kölelerdir!» denmeyecek.

Hakir köylü diyecek ki: «Bugün ben de bir ağayım;
Adaletin huzurunda zenginlerle müsaviyim;
Hür ve mesut bir vatandaş olduğumu duymadayım;
Ağılımın, çiftliğimin, her hakkımın sahibiyim.»

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Ey Dicle’nin, Sakarya'nın ve Fırat’ın çocukları!
Vatanımız talihini bugün bize terk ediyor.
Doğduğumuz bu yerlerin kara yaslı ufukları
Kadın, erkek, her bir asil evlâdından iş istiyor.

Zalim devrin bize miras bıraktığı harabeler
Bizim kardeş zekâmızın nurlarıyle uyanacak;
Şu zavallı ıssız köyler, şu karanlık kulübeler
Bizim kardeş kalbimizin ateşiyle canlanacak.

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Biz istersek, hürriyetin kanadının gölgesinde
Asırları övündüren dehamızı parlatırız
Büyük ırklar yurdu olan şu zengin Şark ülkesinde
Yarın yine bir şerefli medeniyet yaratırız.

Dünya dahi öğrenir ki bizim gibi bir milletin
Her cehennem ateşini söndürmeye gücü yeter;
Şu demirden yumruğumuz, zulüm gibi sefaletin,
Taassubun, cehlin dahi baslarını kum ezer!..

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Yaşamak Kavgası$kitap$, 309) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 26, $kitap$Yaşamak Kavgası$kitap$, $kitap$Yusuf Akçura Beye

Her bir mahluk, her gün gibi, bugün dek
Yuvasından dışanya uğruyor;
Dağ başında, şehr içinde, her yerde
Öldürecek, yiyecek şey arıyor.

Şu saf, mavi gök altında âlem böyle kurulmuş;
Her bir vücut başkasının kanı ile yoğrulmuş.
Bir çiçeğin ruhu gibi nazik güzel görünen,
Bir yetimin gönlü gibi dokunmaya gelmeyen
Kelebekler bile birer kan içici canavar;
Onlarda da gizli gizli öldürücü şeyler var.

Yemek, yenmek!.. İşte budur yaşamanın kanunu!
Seni yerler, yemez isen sen onu.
Böyle doğar, böyle ölür mahlukat;
Burda her ses: Bir yaralı iniltisi, bir feryat!..

Terakki Yolunda$kitap$, 52) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 27, $kitap$Bize Diyorlar ki$kitap$, $kitap$Evet tarih, bize büyük kahramanlık devirleri gösterir:
Türk mileti, cihangirler esir etmiş, kurallardan taç almış;
Şarka, garba hükmeylemiş, vahşî çöller içersine ün salmış;
Öyle cenkler kazanmış ki her birisi bir devlete şan verir.

Lâkin bize diyorlar ki: «Artık bugün kılıç devri geçmiştir.
Bu zamanın fütuhatı, çalışmağa boyun eğen erlerin;
En kuvvetli fikir ve iş, orduları yetiştiren yerlerin;
Altınların kırallan olanlara: Ne hakaret, ne demir!..

Sizler dahi kavga edin, fakat artık kan yerine ter saçın;
Zahmet çekin, fakat artık terakkiye götürecek yol açın;
Fetheyleyin, fakat artık medeniyet ganimeti getirin.

Süleyman’ın milletine bu asrın da cihangiri dedirtin.
İşte o gün her bir devlet, yine Türkün bayrağını selâmlar.
Ve bu bayrak, Viyana’nın önündeki şereflerle parıldar.»$kitap$, 69) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 28, $kitap$İlim$kitap$, $kitap$Kuvvet akla geçtiğinden beridir ki, her davaya bakıldı:
İnsan nedir? Anlaşıldı, adaletin meşalesi yakıldı;
Hakikatler ele geçti, sefaletin girdabına inildi;
Talih adı değişerek arzu oldu, sırra ilim denildi.

İlim, İlim !... Bu ses nerden yükselmişse ora mesut olmuştur;
Mazlum arzın hayatını düşünücü alınlarla dolmuştur;
Burda sefil tabiattan, insanlıktan hukukunu almıştır;
İnsan için yalnız bir şey: İstikbali fetheylemek kalmıştır!

Her şey ilmin değil midir? Şu Japonya acep kimin eseri?
Elli yılda, ona böyle bir hayatı veren kimin elleri?...
Besbelli ki bu şey büyük Arşimed’in aradığı noktadır.

Bizim dahi vatanımız bu noktadan ileriye gidecek.
Dehasının saçacağı mahsullerle Garbı hayran edecek;
Gördüğümüz o rüyalar, o ümitler yalnız, yalnız bundadır!..$kitap$, 67) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 29, $kitap$Para$kitap$, $kitap$Diyorlar ki: «Altın sarı bir yılandır, vicdanları ısınr.»
Güzel bir laf!.. Lâkin hayat kavgasıyçin bu silâhı isteriz;
Bu oldukça, her ejderha, hatta talih üzerine gideriz;
Öyle işler görürüz ki, zaman bize: «Alkış!» diye haykırır.

Yoksulluklar: memlekete tehlikedir, hamiyeti ağlatır;
Zira bu hal asil eli bir canavar pençesine döndürür;
Yapacağı yangınlarla mabetlerin çerağını söndürür
Ve o melun yarasını yabancılar bayrağıyle bağlatır.

Evet aziz vatandaşlar, bu hakikat sizce dahi bilinsin!
Artık buna kin bağlamak itikadı gönlünüzden silinsin;
Ta ki bize her yerden çok lâzım olan bu madenle mülk dolsun.

Şu kadar ki, elinizi uzatırken, yalnız şundan sakının:
Bu gözleri kamaştıran parlak şeyde kan bulaşık olmasın;
Bir hak gibi parıldasın, bir lekesiz alın gibi saf olsun!...$kitap$, 68) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 30, $kitap$Zanaat$kitap$, $kitap$Büyük asır, ahaliyi bahtsız eden meseleyi halletti;
İsli, viran çatıların önlerinde dolaşmaya başladı;
Unutulan milyonları yeni yeni hünerlerle aşladı;
Nasır bağlı ellerin de asaleti olduğunu öğretti.

İşte şimdi bizim dahi elimizde alet görmek istiyor
Ve herkese: «Sen şeninsin, firavunlar zamanında değilsin!
Ne istersen, o olacak; ister misin talih sana eğilsin?
öyle ise yanıma gel, al, şu işçi gömleğini giy...» diyor.

Madameki biz de bugün şu Avrupa toprağının oğluyuz,
Medeniyet hayatına bizim dahi kucağımız 'açılmış;
En küçük bir köyümüze binler ile ihtiyaçlar saçılmış.

Artık bize eski Asya âleminin geçinişi tat vermez,
Hür ve mesut olmak için bozkırların çobanlığı elvermez;
Bu saatta değişmeğe, iş erleri olmaklığa borçluyuz.$kitap$, 64) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 31, $kitap$Hakkaniyet$kitap$, $kitap$Demişler ki: «Kahramanlık diker, fakat hakkaniyet yaşatır.»
Hakkaniyet: Evet buna, yüreklerde her şeyden çok aşk vardır.
İnsanoğlu istiyor ki, kendisinin bu öz hakkı verilsin;
Doğduğu gün hayatına adanılan saadete erilsin.

İşte size bir son harta!... Bakın bunda yeni yeni şeyler var;
Bu bir asır evvelkine benzemiyor, başkalaşmış boyalar.
Dersiniz ki, bu şeyleri yapan nedir?
Hakkaniyet, bu parmak!...
Bu odur ki, her ülkenin talihine bir renk vurmuş, vuracak.

Ey hâkimler, haksız hüküm mülke.bir top güllesinden yamandır;
Bir yüreği kaybeylemek bir tabyadan daha büyük ziyandır;
Sizin her bir hükmünüzle devlet âdil, yahut zalim olacak.

Her ne vakit: «Mahkemeler vardır!» diye herkes hakkı tanırsa,
Zayıf köylü ıssız, izbe çatısını bir istihkâm sanırsa...
O saatta haris düşman, kadın gibi saçlarını yolacak.

Çiftçi$kitap$, 71) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 32, $kitap$Çiftçilik$kitap$, $kitap$— Altın, altın...
— Hayır kardeş, sen bu fikri değiştir;
Altın devri çoktan geçti, şimdi demir devridir.
Divanedir o tembel ki, demirlere hor bakar;
Ondan sonra gece, gündüz altın diye sayıklar.

Şu gördüğün hakir şeyler: Tohum, öküz, bel, orak...
Senin asıl unmaklığın bunlar ile olacak.
Bunlar saçmış, bunlar saçar, her ocağa bereket;
Sen bunları şu dünyada her şeyden çok takdis et.

Eğer biri elindeki sabanını isterse:
«Ağırınca işte altın! Onu bırak, at!...» derse...
Buna asla tamah etme, el uzatma sakın sen.

Çiftçi olmak büyük şeydir, ekin yurdu şenletir;
Saban aziz bir alettir, alın teri bir zevktir;
Sen bu zevki bulamazsın, başka yolda gidişten!...$kitap$, 58) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 33, $kitap$Ey Genç Çiftçi$kitap$, $kitap$Sabanının demirini yaratan
İstemiş ki, yeryüzünde eşsiz olan şu vatan.
Şu çiftçilik memleketi şenlene;
Onun için kuvvet vermiş senin dahi pençene.
Bak! Ne güzel, ne bulunmaz ovalar...
Toprakları altın olan bu yerdir.
Bu yerdir ki, her yanından su çağlar;
Bu yerdir ki, bir kileye yüz verir!... .

Haydi yürü, sen herkesten geç kaldın;
Çarığı çek, öküzleri sür yola.
Baş ucunda altın topu evlâdın
Bak, nereyi gösteriyor parmakla!...

Biz Türklere: «Çiftçi millet» diyorlar.
Evet, Oğuz Han gününden elimizde saban var:
Bizim için en aziz şey topraktır.
En iyi hal alında ter, elde nasır olmaktır.

O şendeki aslan gövde üstünde,
Demir gibi sağlam olan o kollar
Kerpiç gibi bir tarlayı dört günde,
Değirmenin unu gibi ufalar!..

Kalk, oturma, artık yeter dinlenme;
Gün aşıyor, şimdi akşam olacak.
Çiftini sür, bugün biraz emek çek;
Boş ambarlar yarın buğday dolacak!..$kitap$, 75) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 34, $kitap$Kur’an-ı Kerim$kitap$, $kitap$Bu kitaptır: Her insana için, dışın öğreten;
Gökte, yerde, tende, canda bir Yaradan sezdiren.
Bu çobandır; Kavalını koy unlara dinleten;
Sürüleri akarsular kıyısında gezdiren!

Bu kitaptır: Her kişiye benlik veren, yol açan;
İnsanlığın sergisine armağanlar astırtan.
Bu çerağdır: Obalara, saraylara nur saçan;
Bir köylünün işlerini tarihlere bastırtan!

Bu kitaptır: Yürekleri iyilikle besleyen.
«El bağına girme!...» diyen, dost yarasın bağlatan.
Bu anadır: Her öksüze «Yavrum !» diye seslenen;
Nice canlar kardeş eden, birbiriyçin ağlatan!...

Bu kitaptır: Akıllara her bir şeyi sordurtan;
«Düşün, sonra inan» diyen, doğru yollar gösteren.
Bu bilgidir Ululuğun yapıların kurdurtan;
Çıplak dağlar yeşilleten. viran köyler şenleten!..

Ey kardeşler, şu küçücük armağanım atmayın!
Bir koncadır, Muhammed’in gül bağından derildi.
Sakın, bunu yapma çiçek demetine katmayın;
Bu şey size özünüzü açmak için verildi!...$kitap$, 79) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 35, $kitap$Sakın Kesme$kitap$, $kitap$Ey hemşeri! Sakın kesme, yaş ağaca balta vuran el unmaz.
Na, kütükler!.. Nice yıldır, hiç birine kervan gelmez, kuş konmaz;
Bunları kes, o baltanla bu çürümüş ağaçlan yere ser.

Bak, sizin köy şu yemyeşil koruluğun gölgesinde ne güzel!...
Gönülleri açmadadır, yaprakların arasından esen yel.
Yazık, günah olmaz mı ki, çıplak kalsın bu zümrüt yurt, şirin yer?

Hem dünyada en birinci borç değil mi her kula
Bir tohumu fidan yapmak, fidanı da bir orman?...
Eğer böyle olmasaydı, ne kalırdı oğula:
«Mirasımı artır!» diye öğüt veren atadan?...

Sakın kesme, her dalından bir güzel kuş ses versin;
Sakın kesme, gölgesinde yorgun çiftçi dinlensin;
Sakın kesme, şu sevimli köye kanat, kol gersin;
Sakın kesme, aziz vatan günden güne şenlensin!...$kitap$, 64) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 36, $kitap$Yolcu$kitap$, $kitap$— Fırtına var...
— Varsın olsun, kıyametler koparsın;
Sen yolunda bir büyük dev adımıyle ilerle.
Durma, yürü; ayakların yürümekten kabarsın;
ölümlerden kurtulunur ileriye gitmekle!...

Ziyanı yok, sendele, düş; şu geçitten uzaklaş!
Atacağın her adımla menziline koş. yaklaş;
Yürü, yürü, yan yolda kalma, haydi ileri!...

— Ooh, çığ uçmuş...
— Görüyorum, lâkin bundan ne çıkar?
Sen yolunda bir büyük dev adımıyle ilerle.
Durma, yürü; insanoğlu ister ise dağ yıkar;
Kayalıklar bir yol olur, bir parçacık emekle!...

Bak, şu sarp, dik dağ başına; işte ayak izleri!
Bunlar bütün senden önce geçenleri gösterir;
Yürü, yürü; artık yeter korkaklığın elverir!...$kitap$, 57) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 37, $kitap$Yavrumuzu Çoğaltalım$kitap$, $kitap$Bu dünyaya her bir doğan öyle uzun yaşamaz;
Çocukluğun hatta şu dar sınırını aşamaz.
Eğer böyle olmasaydı, şu mezarlar olmazdı;
Kara toprak o küçücük kemiklerle dolmazdı.

Evet, hayat bir incecik, körpe fidan gibidir;
Onu sıcak, soğuk, rüzgâr... yakar, kırar, devirir.
Ah, ne mutlu onlara ki, ulu ağaç olurlar;
Yemiş veren dallarında birçok kuşlar cıvıldar.

Madameki her insana uzun ömür sürmek yok,
Madameki hayat için her bucakta düşman çok;
Ne yapalım, buna karşı nasıl bir iş tutalım?

Çiçeklerden, böceklerden birer örnek alalım.
Yavrumuzu çoğaltalım, her yere kök salalım;
Böylelikle bir ziyana karşı iki artalım!...$kitap$, 54) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 38, $kitap$Sebep Ne ki Doğurmasın?$kitap$, $kitap$— Doğurmasın...
— Sebep ne ki doğurmasın, bir kadın?
Ya sen her yıl ağaçlardan yemişleri isterken.
Bir ineğin yavrusuna hizmetçilik ederken
Niçin senden türeyecek insanlara düşmansın?...

— Aç kalırlar...
— Sus, söyleme! Bu, nankörlük demektir!
Bak, her yerde bize Hakk’ın nimetleri parıldar;
Solucanlar için bile bu toprakta rızık var.
Bilmez misin, diş yaratan, ekini de yeşertir?..

Hayır kardeş! «Doğurmasın», deme sakın, var üre!
Çocukların, torunların sığmasınlar bu yere;
Çıplak dağlar hep onların elleriyle şen olsun.

Hâzineye en çok senin harmanların baç versin.
Herkes senin ocağını gariplere göstersin;
Konuk dolu sofralarla yüreğine zevk dolsun!...

Demirci$kitap$, 58) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 39, $kitap$Demir$kitap$, $kitap$Senetkâran Cemiyetine

Şu karanlık, dar mağara mezar gibi b ir yerdir;
İçersinde ne güneş var, ne de sağlam hava var;
Üzerinden sızan sular, sarkan keskin kayalar
Kapısından bakanların tüylerini ürpertir.

Burda nasıl çalışıyor, şu sıtmalı amele?
Zavallıda vücut zayıf, beniz kansız, sırt kambur.
Ayak çıplak, o sırsıklam olmuş olan üst çamur...
Acep nedir çıkardığı bunun, bunca emekle?...

— Ey hemşeri, çıkardığın o kara taş ne?
— Demir!...
Alkış sana, ey herkesin hor gördüğü amele!
Medeniyet yapısını sen kurdurdun bu nesle.

Demir, evet bu madendir: Sanatların hayatı;
Bunun ile bütün dünya çöl halinde kalmadı;
Bunun ile bugün insan bahtiyardır, serbesttir!...$kitap$, 58) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 40, $kitap$Demirci$kitap$, $kitap$Ben bir küçük çocukken bir zavallı sefildim,
Ömrün ağır yumruğu beni dahi inletti.
Kopardığım feryadı yine bana dinletti;
Çok vakitler hiç kimse sormadı ki: Ben kimim?...

Lâkin bir gün dedim ki: «Benim gibi en sağlam,
En kuvvetli kollara sahip olan bir adam
Kendi gibi bir kuldan
Bir merhamet umarak ekmeğini dilenmez.

Yeryüzünde kendine av bulacak bir aslan.
Başkasma güvenmez.
Her bahtiyar alında bir kavganın teri var;
Eğer kişi isterse talihini kucaklar!...»

Gençliğimin en tatlı, en ateşli yaşında,
Şu örsümün önünde, ocağımın başında
Çekicimle çalışmak sanatını buldum ben;
Memleketin namuslu demircisi oldum ben.

Demircilik!... Evet bu, sıkıntılı bir iştir;
Bunun için göğüste kalbim gibi kalp gerek...
Öyle erkek bir kalp ki, Allah ona ürkmemek.
Zahmet çekmek, katlanmak kuvvetini vermiştir!.

Ancak, benim zahmetim karşılıksız değildir;
Örs üstünde dövdüğüm bir biçimsiz, sert demir
Çekicimin altından
Alet olup çıkınca, bana bir zevk aldırtır;
Benim terli alnımı asaletli bir insan
Vakarıyle kaldırtır.
Bu saatta duyduğum yorgunluklar hep gider;
Bir ses bana içimden: «Çalış, çalış, çalış!» der.

Yan ocağım, bir güneş aleviyle yan, parla;
Gözlerimi bir mihrap nuru gibi yaldızla.
Yan ocağım, altından kıvılcım saç, can göster;
Bir ananın mübarek bağrı gibi sesler ver.$kitap$, 112) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 41, $kitap$Örs Başında$kitap$, $kitap$— Kalk gidelim!
— Hayır oğlum, şimdi benim iş vaktim;
Bak, ben daha ocaktaki demirleri dövmedim.
Mavimtırak alev saçan ocağımın önünde
Şu ak kızıl demirleri dövmek gerek bugün de.

Yalan değil, bu dünyada cennet gibi yerler var;
Lâkin ekmek kazananlar bundan bir tat duyarlar.
Yoksullara bir cehennem gibi gelir her bucak;
Onun için, benden sana öğüt olsun: Çalışmak!...

Evet yavrum, bu dünyada sefa sürmek istersen
Sen de örsün hakkını ver, kolda kuvvet var iken:
İşbaşında biri sana: «Kalk gidelim !» diyince,

Ona de ki: «Bırak beni, şimdi benim iş vaktim;
Ocağımdan başka yerde benim yoktur ümidim
önce çekiç, alın teri; ondan sonra: Eğlence!...»$kitap$, 57) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 42, $kitap$Bırak, Yapma$kitap$, $kitap$— Ne olacak şu dövdüğün ucu sivri demirden?
— Bundan hançer yapacağım...
— Bırak, yapma onu sen!
Elvermez mi akreplerin, zakkumların zehiri?
Elvermez mi kaplanların, sırtlanların dişleri?
Elvermez mi ellerdeki bunca kanlı aletler
Ki her biri cana kıyar, yara açar, kan döker.

Bak, şu ıssız, viran kalan örümcekli ocağa;
Bak, şu boynu bükük duran benzi soluk çocuğa;
Bak, şu taze, öksürüklü, zavallı, dul geline;
Bak, şu zincir altlarında inleyerek ölene;
Bak, şu yaşlı kadıncığa!... Bunlar her gün ah ile:
«Lânet! Lanet!...» demedeler, onu yapan bir ele!...

O şeyler ki insanlığa ziyandır;
Sen onlardan ellerini sakındır.
Sen her vakit iyileri sev, acı;
Kötülere olma sakın, yardımcı!...

Elindeki o demirden orak yap;
Şunlardan da: Sapan, keser, nacak yap;
Kazma, kürek, her şey... dövsün çekicin;
Yalnız bunu, yalnız bunu dövmesin!...

Ne Zaman?$kitap$, 74) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 43, $kitap$Ne Zaman?$kitap$, $kitap$İlim, keskin silâhıyle her şeye baş eğdirdi;
Hukuk, alnın incisini kibre karşı parlattı;
Sanat, büyük dehasıyle sefil arzı giydirdi;
Medeniyet, her bir ırka kollarını uzattı.

Lâkin asrın o mübarek rüyaları bunlar mı?
Hep zincirler kırıldı mı, hep yangınlar söndü mü?
Fenalıklar, bütün bütün iyiliğe döndü mü?
Ümitlerle beklenilen: Şu kan selli bahar mı?...

— Biraz daha bekleyiniz!
— Peki, peki, ne zaman?
Tamah yine eski tamah, vicdan yine o vicdan;
Asrın yine felsefesi birbirini yemektir!...

İşte çekiç örs üstünde: Gene hizmet ediyor;
Kürsülerin nutukları: «Kuvvetindir hak!» diyor;
Hâlâ Sezar tarihini okuyoruz demektir!...

Asker$kitap$, 55) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 44, $kitap$Yurdumuzun İniltisi$kitap$, $kitap$Milletime

Bir vakitler yedi iklim, dört bucak
Benim keskin kılıcımdan titrerken...
Bugün böyle hayvan gibi horlanmak,
Zincirlere hazırlanmak. Bu neden?

Neden, neden kölem olan milletler
Bana demir vursunlar?
Hazineme haraç veren devletler
Harabeme saltanatlar kursunlar!..

Reva mı ki toprağım
Devletimden alınsın?
Başta gezen bayrağım
Çamurlara çalınsın?..

Şu göğsümde ağlayan
Beşiklere merhamet!
Kara yaslar bağlayan
Türbelere riayet!..

Ben hiç bir gün bu zillete düşmedim.
Hani benim o Orhan’ım, Halil'im?
Hani benim o Turgut’um, Zembilli’m?
Hani benim o Köprülü’m, Reşit'im?..

Ah, ne oldu, bozuldu mu eski İran?
Uyuştu mu yürekler?
Kalmadı mı aslan pençe bilekler?
Yok mu beni kurtaracak kahraman?...

Reva mı ki toprağım
Devletimden alınsın?
Başta gezen bayrağım
Çamurlara çalınsın?..

Şu göğsümde ağlayan
Beşiklere merhamet!
Kara yaslar bağlayan
Türbelere riayet!..$kitap$, 76) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 45, $kitap$Ya Gazi Ol, ya Şehit$kitap$, $kitap$Yurdumun dişi aslanlarına

Haydi yavrum! Ben seni bugün için doğurdum,
Hamurunu yiğitlik duygusuyle yoğurdum;
Türk evlâdı o dur ki, yurdu olan toprağı
Ana ırzı bilerek yad ayağı bastırtmaz;
Bir yabancı bayrağı
Ezan sesi duyulan hiç bir yere astırtmaz.

Git evlâdım, yıllarca ben oğulsuz kalayım;
Şu yaralı bağnma kara taşlar çalayım!..
Haydi oğlum, haydi git;
Ya gazi ol, ya şehit!..

Haydi yavrum! Köyüne, nişanlına veda et;
Sabanını, tarlanı, her şeyini feda et;
O silâha sarıl ki, böyle günde bir erkek
Bu dualı demirden başka b ir şey kullanmaz;
Bunu tutan bir bilek
Köleliğin uğursuz zincirine uzanmaz.

Git evlâdım, yıllarca ben oğulsuz kalayım;
Şu yaralı bağrıma kara taşlar çalayım!
Haydi oğlum, haydi git;
Ya gazi ol, ya şehit!...

Haydi yavrum! kendine sen de: «Yiğit er!» dedir;
Büyüdüğün gaziler ocağına can getir.
O cenkleri kazan ki, senin büyük Türk adın
Yedi iklim, dört bucak içersine ün salsın.
Beş yüz yıllık ecdadın
Kabirlerde titreyen kemikleri öç alsm.

Git evlâdım, yıllarca ben oğulsuz kalayım;
Şu yaralı bağrıma kara taşlar çalayım!
Haydi oğlum, haydi git;
Ya gazi ol, ya şehit!...

Haydi yavrum! bugün de dertli ninen ağlasın;
Ayrılığın oduyle yüreğini dağlasın.
O yaşları saçsın ki, senin aslan göğsünde
Benim kanlı göz yaşım düşman için kin olsun;
Kara yerin yüzünde
Ayağının bastığı dağlar, beller leş dolsun.

Git evlâdım, yıllarca ben oğulsuz kalayım;
Şu yaralı bağnma kara taşlar çalayım!
Haydi oğlum, haydi git;
Ya gazi ol, ya şehit!...$kitap$, 128) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 46, $kitap$Cenge Giderken$kitap$, $kitap$Yurdumun koç yiğitlerine

Ben bir Türküm; dinim, cinsim uludur;
Sinem, özüm ateş ile doludur;
İnsan olan vatanının kuludur.
Türk evlâdı evde durmaz, giderim.

Muhammed’in kitabını kaldırtmam,
Osmancığın bayrağını aldırtmam,
Düşmanımı vatanıma saldırtmam.
Tanrı evi viran olmaz, giderim.

Bu topraklar ecdadımın ocağı;
Evim, köyüm hep bu yerin bucağı;
İşte vatan, işte Tanrı kucağı.
Ata yurdun evlât bulmaz, giderim.

Tanrım şahit, duracağım sözümde;
Milletimin sevgileri özümde;
Vatanımdan başka şey yok gözümde.
Yâr yatağın düşman almaz, giderim.

Ak gömlekle göz yaşımı silerim,
Kara taşla,bıçağımı bilerim,
Vatanımçin yücelikler dilerim.
Bu dünyada kimse kalmaz, giderim.$kitap$, 59) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 47, $kitap$Kur'a Neferi$kitap$, $kitap$Fuat Raif Beye

— Yazık, yazık, ömrümüzü geçirmişiz boş yere;
Nasıl böyle kara yüzle varacağız mahşere?
Bu yollarda ölenler de şehittirler, değil mi?
— Şehittirler...
— Toprakçığım demek burdan alınmış;
Ne yapalım, dertli başa böyle kalem çalınmış;
Evvel Allah, sonra size ısmarlanın ninemi.
— Merak etme...
— Bayrağımı mezarıma dikiniz;
Bir de bana hakkınızı helâl edin, hepiniz!
— Helâl olsun...
— Aman fenâ oluyorum: Ah, ah, ah!...
— Hafiflersin, açılırsın; biraz oku, tövbe et;
Gel beraber getirelim kelime-i şahadet;
Haydi kardeş...
— Eşhedü en lâ ilahe illallah.
**

Evet odur... Taze, yalnız ve gölgesiz bir mezar;
Garip kabri olduğu bak, toprağından besbelli.
Ta kendisi, o tifodan ölmüş olan bayraktar;
İşte, işte, baş ucunda bayrakçığı dikili.
Ah, bu öksüz mezarcığa kim göz yaşı saçacak?
Herkes kendi ölüsüne ağlamaya koşmada.
Ah, bu garip yiğit için kim var ki el açacak?
Biçarenin kimivarsa yüce dağlar ardında!...

Bir Yolcuya:

Ey hemşeri, bana bak, hişt!... Kaçıyor ha, zavallı!
Kaçma kuzum, bu dünyanın her bucağı mezardır;
Her nereye basmış olsan, orda yüz bin can yatır;
Kara mezar, deniz mezar... Hangi yere kaçmalı?
Kaçmak kimden? Şu bir yığın kemikten mi? Hay korkak
Tamahları size kalan ölü size ne yapar?
Azgınlıklar, mezarlardan uzaklarda can yakar;
Eğer kaçmak gerek ise dirilerden kaç uzak!...

**

Ey kardeşler, bu yiğit de Türk gayreti güderdi;
Tüfeğe de en sevdiği saban gibi gülerdi.
Onun, sağken çalıştığı aziz yerdi: Şu toprak!
ölünce de bıraktığı şu şey oldu: Bir bayrak!
Bunlardır ki, çok işleri canla, başla görürler;
Memleketin büyükleri: «Öl! » diyince ölürler;
Bu uğurda ne bir para, ne de bir ad isterler;
Vazifeyi «Vazifedir!..» diye yapıp giderler.
Ruhlarına okuyalım Fatiha;
Ötesini bırakalım Allah’a!..$kitap$, 152) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 48, $kitap$Ordudan Bir Ses$kitap$, $kitap$Harbiye Mektebi talebesine

Varsın, bütün yırtıcılar bir olsun;
Varsın, haçlar intikama çağırsın;
Varsın, bütün yüreklere kin dolsun;
Varsın, çanlar «Ölüm!» diye bağırsın!...

Lâkin bizler yaşıyoruz, ölmedik.
Kanlarımız o saf kan.
Silâh tutan kollarımız o çelik;
Bugün dahi her birimiz bir aslan!...

Bil ki senin toprağın
Her zaman hür kalacak,
Ay yıldızlı bayrağın
Bize gölge salacak.

Sen, ninniyi duyduğumuz bir yersin;
Hür yaşamak hukukunu verensin,
Nice günler gördüğümüz illersin;
Varlığımız, dirliğimiz hep sensin.

Senin bize hilâfetin, Kur'anın,
Tacın, tahtın emanet;
Devletini kuran Gazi Osman'ın
Ayağının izlerine bin hürmet!..

Bil ki senin toprağın
Her zaman hür kalacak,
Ay yıldızlı bayrağın
Bize gölge salacak.

Mümkün mü ki senin bir öz evlâdın
Fatih’leri, Yavuz'ları çiğnetsin?
O yabancı şarkıları, ecdadın
Ocakları içersinde dinletsin?

Yurdu için boyna kefen takmayan
Neslimizden değildir;
Alçak olan, kahpe olan bir insan
Hür alnını düşmanlara eğiltir.

Bil ki senin toprağın
Her zaman hür kalacak,
Ay yıldızlı bayrağın
Bize gölge salacak.

Biz, hepimiz tatlı cana hor baktık,
Ninelerden son veda’la ayrıldık,
Çocukları beşiklerde bıraktık.
Senin için silâhlara sarıldık.

Ant içtik ki her fırkada son sancak,
Her bölükte son fişek,
Her neferde son keskin diş, son tırnak.
Son damla kan sana hizmet edecek.

Bil ki senin toprağın
Her zaman hür kalacak,
Ay yıldızlı bayrağın
Bize gölge salacak$kitap$, 123) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 49, $kitap$Sen Feryada Başlayınca$kitap$, $kitap$Yurdumun kurbanlarına

Ey Türkeli, senin adın bu dünyada en hoş sestir;
Senin fikrin, akla gelen her manadan mukaddestir;
Senin duygun yüreklerin en mübarek sevdasıdır.
Senin derdin beyinlerin en ateşli hummasıdır.

Sen feryada başlayınca: Tamah, garez hepsi susar;
Muhabbetler senin aziz hukukuna yer hazırlar,
Yanaklara acı veda göz yaşları ağu döker;
Beşiklere, mabetlere, her bucağa yaslar çöker.

Bu saatta alim, cahil, masum, cani bütün millet:
Nutuklarla, şiirlerle, dualarla, bayraklarla,
Altınlarla, demirlerle, yumruklarla, tırnaklarla....

Senin asil hayatına kahramanca hizmet eder
Ve her oğlun can verirken: «ölüm güzel talihtir!..» der;
Benden senin her fedakâr evlâdına yüz bin hürmet!..

Ömür Yolunda$kitap$, 62) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 50, $kitap$Bir Genç Kıza$kitap$, $kitap$«Beyaz Gölgeler» şairine

Evet yavrum, musiki fikre kanat verdirir;
Ruhu, aşkın sedefli kumsalında gezdirir;
Gönle yüz bin hülyanın rüzgârını estirir,
Öksüz kalan hayata teselliler getirir.

Şu kadar ki, sizlere bundan elzem şeyler var.
Bir gün gelir, gençliğin rüyaları hep biter;
Kıskanç sevgi, yerini şefkat için hazırlar,
Bir beşiğin içinden bir bülbül ses: «Anne!..» der.

Eğer ki sen annelik sanatını bilmezsen
Yavrucuğun, hayatın kavgasında düşecek;
Etrafına en zalim yoksulluklar üşecek.

Ah, o vakit zavallı, acı acı inlerken.
Kulağına her makam bir hıçkırık gelecek;
Her perdesi kalbini kurşun gibi delecek.

Bir Delikanlıya

Raif Necdet Beye

Evet gençsin, sen de eski cihanları yıkarsın;
Her gün coşkun bir denizden bir kumsala çıkarsın;
Hatta senin o karanlık gecelerin parıldar,
Sana kışlar zambak açar, seni her şey alkışlar.

Evet gençsin, sen de yeni dünyalarda yaşarsın;
Her gün nice doğmayacak çocukları okşarsın...
Belki senin gönlün için hep güzeller çirkindir;
Sana melek kucak açar, seni göğe yükseltir.

Lâkin sen bir uçuruma düşmeyeyim der isen
Biraz alçal o yükselmek istediğin göklerden;
O ruhunu bulutlarn kucağında uyutma.
Tabiatı büyük tanı; fakat yere: «Dar» deme;
Sevgin için bir yuva yap; fakat melek isteme;
Sen toprağın evlâdısın, bunu asla unutma!. .$kitap$, 112) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 51, $kitap$Çocuklar$kitap$, $kitap$«Çocuk Şiirleri» şairine

Diyorlar ki: «Bak, ne güzel dem çekiyor şu bülbül;
Bak, bir yerde yetişir mi böyle bir has, sadberk gül?
İkisinden birini seç, hangisi çok güzeldir?
Sana gül mü, şu bülbül mü kendisini sevdirtir?...»

Ey çocuklar, ben sizleri onlardan çok severim;
Yüzünüze her gün baksam yine doymaz gözlerim.
Şu dünyada sizler kadar sevecek şey bulamam;
Ah, sizlerden aldığımı hiç bir şeyden alamam.

Onlar ne ki?... Bu toprağın bir çiçeği, hayvanı!
Sızler ise onun büyük bir mahluku, insanı!
Onun viran yerlerini şenletecek evlâdı!

Sizlersiniz, onun ağlar gözlerini silecek;
Sizlersiniz, onun için candan geçip ölecek;
Sizlersiniz, onun aşkı, ümitleri, hayatı!...$kitap$, 59) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 52, $kitap$İmtihan$kitap$, $kitap$Cavit Beye

Bana hocam derdi ki: «Ey sevgili çocuğum.
Sana gülen bu hayat sade oyun değildir;
Zaman, tembel alını bir gün yere eğiltir!...

Şu dünyada her şeyi sen kendinden bekle, um.
Çalışırsan istikbal sana nurlar serpecek.
Mağrur talih gelerek ayağını öpecek!...»

İşte o gün...
Evet bugün, bizim büyük imtihan...
Bugün, benim altın olan emeğime mihenktir;
Bin zahmetle ektiğimi biçme vakti demektir.

Ben bugünün rüyasıyle, ümidiyle yaşadım;
Sıkıntılı geceleri bunlar ile okşadım.
Kırlangıçlı baharların türküsüne dalmadım,
Şu sevimli mektebimden bir gün geri kalmadım.

İşte o gün...
Evet bugün, bizim büyük imtihan...
Bugün, benim bildiğim şey bir hak gibi istenir;
Aileme olan borcum bir parçacık ödenir.

Ya sorulan suallere cevap vermez, kalırsam...
Ev halkına hangi yüzle bakarım ben bu akşam?...
Bir insanı hayatından memnun eden hayâdır;
Alın yerde gezmektense yaşamamak evlâdır.

Bildiğimi demekten korkmak niçin?.. Cesaret!
Cevaplarım su gibi gürül gürül akmalı;
Mümeyyizler bir bülbül dinler gibi bakmalı!...

— Evet, evet efendim, edebiyat, fen, hikmet...
Epey şeyler öğrendim, her taraftan sorunuz;
Cevaplarım hazırdır, hatta beni yorunuz!...$kitap$, 101) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 53, $kitap$Çömlekçi$kitap$, $kitap$Sanayi Mektebi talebesine

Köyde idik, bir sabah, hava almak istedim;
Çocuğuma: «Seni de götüreyim, gel!» dedim.
Baba oğul kırlarda, bayırlarda dolaştık;
Elmas gibi parlayan bir pınara yaklaştık.
Söğütlerin o zümrüt gölgesinde oturduk.
Bu sırada, arkadan bir ses duyduk: Bir çocuk.
Sol elinde bir bakraç, sağ elinde bir testi;
Su başında bunları doldurmaya getirdi.
Ben, testiyi gösterip şöyle dedim:
— Oğlum, bak!
Bilir misin, hamuru bunun nedir? Şu toprak!...
Toprak diyip hor bakma; o bir aziz sinedir,
Çocukları üstüne titreyen bir ninedir.
Ondan bir şey isteyen hiç bir vakit boş kalmaz,
Yoksulluğun karanlık zindanında bunalmaz.
Şu kadar ki o, terli alınları alkışlar.
Nasır bağlı ellere zenginlikler bağışlar .
Her gördüğün şen yuva, mesut insan onundur;
Bu dünyada çalışmak herkes için kanundur.

Çömlekçi de başını bu kanuna eğerek
İçersinden demiş ki: «Bana dahi iş gerek;
Bir insanın elinden bir şey yapmak gelirken
Zengin yerin üstünde yoksul kalmak. Bu, neden?
Eğer kişi sefilse, bu kendinin suçudur;
O isterse saadet sarayında oturur.
Çömlekçilik, hayır ben, hiç bir işten utanmam;
Canım tende oldukça çalışmaktan usanmam.
Benim kirli önlüğüm bana büyük şan verir.
Bir zanaat adamı olduğumu gösterir.
Yüzde isler, çamurlar... Bunlar leke değildir;
Irz ve namus karası alnı yere eğiltir;
Yiyeceğim ekmeği terim ile kazanmak
Benim için mukaddes bir vazife olacak!...»

Bu erkekçe düşünce onu işe saldırtmış,
Çömlekçinin çamurlu teknesine daldırtmış.
Pek az vaktin içinde zanaatı öğrenmiş.
Yeni biçim testiler yapmaklığa özenmiş.
Bu uğurda yorulmuş; gece, gündüz didinmiş;

Lâkin sonra ün almış, birçok para edinmiş!
Bak evlâdım, zanaat, ne mübarek bir iştir;
Şu çiğnenen toprağa nasıl şeref vermiştir.
B ir ustanın elinde her şey değer buluyor;
Hakir çamur yığını halis altın oluyor!..$kitap$, 156) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 54, $kitap$Günahkâr$kitap$, $kitap$Ben, bir zindan içindeki mahpuslara benzerim;
Benim dahi ayağımda ağır, paslı demirler...
Benim dahi vücudumu mermer taşlar zehirler;
Benim dahi karanlıkta ışık arar gözlerim.

Nerde bulsam?... Nerdesin sen, ey mübarek teselli!
Artık yeter, bu hayali yok et benim önümden;
Artık yeter, bu azabı çıkar benim gönlümden...
Ah, kaldırın üzerimden beni döven şu eli!...

Ey masumlar! Şu gök, şu yer, hep kâinat sizindir;
Gülme, sevme, alkış, türkü, ümit, hayat sizindir;
Yalnız bir dar mezar gerek bir günahkâr insana!...

— Hayır, yaşa ve kendini yeni doğmuş biri bil;
Her gün küçük bir hayır yap, yanaklardan yaşlar sil;
Ta ki, senin ruhun dahi bir teselli kazana!...$kitap$, 58) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 55, $kitap$Bahtiyarlık$kitap$, $kitap$Sefil mahluk, kaygun nedir? O yaşlar ne, gözünde?
Neden öyle benzin soluk, kan kalmamış yüzünde?
Bu dünyaya elbet sen de bunlar için doğmadın;
Başka türlü bir nasibi olmalıdır hayatın!..

— Bahtiyarlık!
— Evet budur, işte bunu ara bul;
O olanca kuvvetinle bunun için gez, yorul,
Toprakların altına gir, denizlerde çalkalan,
Durma, çalış, terle, tırman, dövüş, boğuş, yaralan!..

Kazancınla bir yuva yap, içersine gir, yaşa;
Orda bütün ruhun ile gülüp oyna, sev, okşa;
Bahtiyarlık türküleri söyle, her gün, her gece.
Senin bugün şu döktüğün göz yaşına gelince:
Bunları da acıklılar, zavallılar için saç!
Ve onlara bir kardeş ol, yardım eyle, kucak aç!..$kitap$, 57) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 56, $kitap$Gemici$kitap$, $kitap$Evet, bora başlayınca, soluğanlı bir deniz
Kuduz gibi köpük saçar, çılgın gibi haykırır;
Sert rüzgârla iki yana bocalayan gemimiz
Beşik gibi ırgalanır, çocuk gibi bağırır

Böyle kara saatlarda bir uğursuz kuruntu
Bana bütün ufuklarda kasırgalar sezdirtir;
Yüreğimi çırpındıran ölüm yüzlü bir korku
Hayalimin karşısında cenazeler gezdirtir.

Ben o zaman şöyle derim: «İşte sana iki yol.
Birisinin üzerinde: Dalga, köpük, taş, duman;
öbürünün arkasında: Körfez, kara, ev, vatan!

Sen bir ateş önündeki asker gibi erkek ol.
Nice kanlı günler gören bayrakları hatırla
Ve kendini ilkin cenge, sonra fethe hazırla!...»$kitap$, 53) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 57, $kitap$Fener$kitap$, $kitap$Sen her gece o yalçın kayalığın üstünden
Dumanlara kırmızı alevini saçarsın.
O canavar ağızlı girdapların önünden
Gemilere selâmet yollarını açarsın!...'

Demezsin ki: «Bunların içlerinde kimler var?»
Felâkete düşenler, senin için hep insan;
Tehlikeler önünde: «Yardım !» diye haykıran
Herkes senin o büyük yüreğini yaralar.

Senin asil bir aşktan doğmuş olan alevin
Vicdan kadar güzeldir.
Garip kalan ruhlara uzanıcı bir eldir;
Sen bu elle hayatlar kurtarmaklık istersin.

Demir zırhlı üstünde, alnı yanık bir asker.
Dalgalardan rızkını isteyen bir balıkçı.
Kürekleri kırılmış bir ihtiyar kayıkçı...
Hepsi senin o aziz yıldızınla gülümser;
Dudaklarda necatın ümidini titretir.
Birçok yaslı ufuklar.
Birçok zayıf kadınlar, birçok sefil çocuklar,
Göz yaşları, rüyalar ve dualar senindir.

Sen her gece, o yalçın kayalığın üstünden
Dumanlara kırmızı alevini saçarsın,
O canavar ağızlı girdapların önünden
Gemilere selâmet yollarını açarsın!...$kitap$, 82) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 58, $kitap$Balıkçı$kitap$, $kitap$Babamın aziz hatırasına

— Babacığım, terlemişsin, gel, terini sileyim!.
— Sil bakayım, benim güzel, merhametli meleğim.
— Nerde kaldın?
— Denizdeydim, bugün sular azgındı.
O her zaman küreğime boyun eğen akıntı
Çılgın akan bir sel gibi öfkesini artırdı;
Beni epey uğraştırdı, ter içine batırdı.
— Yarın dinlen...
— Ya sizlere kimler ekmek getirir?
Hangi komşu bir küçük tas sıcak çorba yedirir?
Olmaz yavrum, her gün gibi yarın dahi giderim;
Çalışarak Yaradan’dan size rızık isterim.

Demek bana yüreciğin acıyor ha?... Hey çocuk!
Biz küçükten mayamızı terler ile yoğurduk.
Bugüne dek ne boralar içersinde çalıştık;
Sen üzülme yavrucuğum, biz zahmete alıştık.

Biz sefiller, çok vakitler bir parasız kalırız;
O kadar ki yorgan, döşek satıp ekmek alırız.
Lâkin Allah yine bizi esirgemiş, kayırmış;
Biz kullara sizler gibi teselliler ayırmış.
Evet bana tesellisin, zira ki ben her gece
Kulübemin eşiğinden içeriye girince:
Senin bana bir gülüşün her derdimi uyutur;
Ah seninle yorgun gönlüm çektiğini unutur!...

Ölü Kafası$kitap$, 89) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 59, $kitap$Ölü Kafası$kitap$, $kitap$Filozof Rıza Tevfik Beye

Bir tarlada geziyordum; ayağıma katı bir şey takıldı;
Baktım: Kemik; dikkat ettim: Bir insanın kafasının gemiği.
Lâkin aç yer, şu parçası kalan başı öyle yiyip emmiş ki,
Bilinmiyor kimin başı, bilinmiyor hangi asrın evlâdı?

Kara toprak içersine düşen her şey bir yığın kül oluyor;
Gûya ki bir kasırga var; bunu ona, onu buna katıyor.
Bir el var ki çürük kefen parçasını çiçek yapıp atıyor;
Evet hayat bir taraftan boşalıyor, bir taraftan doluyor.

Kim bilir ki, şu faninin vücudundan bugün bizde neler var?
Belki onun kemikleri şimdi senin gözlerinde parıldar,
Belki benim şu sıtmalı dudağımın ateşleri onundur.
Her şey böyle, hatta bizim dünyamız da bu baş gibi olacak;
Bir gün hayat tükenecek, yalnız cansız gıranitler kalacak,
Her zerresi bir âleme dağılacak; zira bu bir kanundur!...

Bulutlar$kitap$, 72) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 60, $kitap$Nifak$kitap$, $kitap$Ey vatanın ufkunda ıslık çalan baykuş ses!

Lânet sana, sus, boğul; kahkahanı artık kes!..

Evet sanin fırtınan her boradan zalimdir,
Senin alçak hırsların girdaplardan derindir,
Senin kanlı kinlerin kayalardan keskindir.
Senin melun rüzgârın dünyaları titretir;

Bir devleti öyle bir felâkete düşürür.
Tehlikeye atar ki, burda büyük bir millet,
Şeref, namus, hürriyet...
Bir geminin enkazı gibi batar ve çürür.

Ey tarihin feneri! Sen bizlere ışık ver.
Kurtarıcı nurunu şimşek gibi parıldat,
Gözümüzü kör eden karanlığı aydınlat;
Neredeyiz? Nereye gideceğiz? Yol göster!

Ve göster ki: Zamanın kumlarında kaç mezar,
Şu uğursuz nifaka kurban olmuş kaç vatan,
Kaç zavallı Hindistan,
Kaç zavallı Buhara, kaç zavallı Kırım var?..$kitap$, 63) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 61, $kitap$Felâketler Karşısında$kitap$, $kitap$««Türkün Duası» şairine

Bir rüyamış!... Zira yine, ben zavallı şen değilim;
Baltazar'a alev saçan zalim harfler önündeyim.
Bana öyle geliyor ki mezarımın üstündeyim,
Eski Babil evlâdının talihinde bir sefilim.

Bak, bugün de ben ruhumda cehennemler taşıyorum:
O başım ki tufanı var, bir karanlık gecedeyim;
O kalbim ki cellâdı var, bir demirden pençedeyim;
O dilim ki şekvası var, viranede bir baykuşum.

Ey Türklüğün dertli sazı! Bugün de mi acı figan?.
Bugün de mi senin sesin bir hıçkırık olacaktı?
Sara tutan tellerine göz yaşlarım dolacaktı?

Eğer mesut yurdun altın destanını çalamazsan
Benim bahtsız parmaklarım birer kuru dala dönsün;
Seni dahi kurtlar yesin, senin dahi ömrün sönsün!...

Benim Rüyam$kitap$, 62) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 62, $kitap$Benim Rüyam$kitap$, $kitap$Türklüğün ateşli hatibi

Hamdullah Suphi Beye

Varsın, vahşî tabiatın zelzelesi, tufanı
En şerefli sarayları, mimberleri devirsin;
Varsın zalim kayserlerin demirleri, zindanı
En kuvvetli bilekleri, gövdeleri kemirsin.

Ben doğacak dünyaları bir sert kaya üstünden
Amerika kâşifinin gözleriyle görürüm;
«Milletleri gömdük!» diyen asırların önünden
Girdapları tahkir eden yıldız gibi yürürüm.

Benim rüyam bir küçücük yaprağını soldurmaz;
O, başlara çelenk olan yeşil defne dalıdır;
Karlar, buzlar içersinde zümrüdünü parlatır.

Ben oyum ki, tellerini haykırttığım millî saz
Beş bin yıllık mermerlere, kemiklere can verir
Ve bir fatih kılıcından büyük zafer gösterir.

Türklük$kitap$, 59) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 63, $kitap$Irkımın Türküsü$kitap$, $kitap$Türk Ocağı'na

Biz Oğuzlar soyu olan Türkleriz;
İlk ateşi parlatan,
İlk sabanla sert toprağa toh’m atan,
İlk ocağa temel koyan hep biziz.

Her bucakta vahşî yeller eserken
Isığgöl’de çadır kuran biz vardık;
Ural’larda boz ayılar gezerken
İlk kervanı biz Uygurlar çıkardık.

Bakın, bizim öz Türkçemiz ne hoş dil;
Onun her bir nağmesi,
Gökten gelen hitap gibi saf sesi
Ne bülbüle, ne duduya eş değil.

Bu dil alageyiklerin içtiği
Yakut renkli çaylar gibi şarıldar; .
Orhun ile Kızılırmak gibi ki
Sularında ruhlarımız pırıldar.

Eğiliniz ey şerefler, ey şanlar.
Ey ırklara altın destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...

Biz Türklerde büyük, küçük tanılır;
Bizim için kan saçan,
Bize necat vermek için yol açan
Azizlerin sırasında anılır.

Beyaz saçlı insanlarla aliller
Bizde saygı, bizde acı bulurlar;
Solgun yüzlü yetimlerle sefiller
Bize evlât, bize kardeş olurlar.

Bizde her kalp Şark ruhunu titretir;
Şu ihtiyar dünyanın,
Peygamberler yurdu olan Asya’nın
Bozulmayan pak ahlâkı bizdedir.

Bizdedir ki bir erkeğin sözleri
Hiç bir dostu ve düşmanı aldatmaz;
Genç kızların cana değen gözleri
Doğruluktan başka bir şey parlatmaz.

Eğiliniz ey şerefler, ey şanlar,
Ey ırklara altın destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...

Biz girdaplar, uçurumlar aşanız;
Elimizde mızraklar,
Önümüzde gök ve kızıl bayraklar
Dünyaların uçlarına koşanız.

Milletimiz her bir yalçın kayaya.
Her sahile tuğlarını dikendir;
Goluva'ya ve cihangir Roma’ya
Haraç salan fatih Hunlar bizdendir.

Bağrımızda şu çırpınan kalp kadar
Bir kuvvete eğilmez.
Elmas gibi parçalanır, ezilmez
Hangi ırkta kahramanlar kalbi var?

Bu kalptir ki alnı yüce kaldırtır.
Zafer için göğse iman getirir,
En büyüğe ve en güçe saldırtır.
Sarp yollarda: «İleriye !» dedirir.

Eğiliniz ey şerefler, ey şanlar,
Ey ırklara altın destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...

Biz «Dünyanın Güzeli»ne âşıkız;
Baht yoluna çıkarak,
Tılısımlı kapılan yıkarak
Rüyamızı kucaklayan bir ırkız.

Biz o vakur Acem ile Arab’ın
Medeniyet tahtlarını parlattık;
Muhammcd’in getirdiği kitabın
Beklediği bir cihanı yarattık.

Türklüğümüz her ufukta parıldar;
Kubbeleri haykıran,
Tezgâhları iş türküsü çağıran
Yüz memleket hâlâ bizi selâmlar.

Biz oyuz ki, uzun saçlı çobanlar
Ruhumuzun öz şi'rini çalarlar;
Bingöl’lerde bu sesleri duyanlar
En mübarek hulyalara dalarlar.

Eğiliniz ey şerefler, ey şanlar,
Ey ırklara altın destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...

Bizi tamam elli asır dinledi;
Karakurum çölleri,
Kaf dağları buzlu Baykal gölleri
Hür ve yüksek sesimizle inledi.

Bizim, mağrur kayserlere diz çöken
Hiç bir alçak askerimiz doğmadı;
Dârâ'lara sakıyelik eyleyen
Her esir kız başka millet evlâdı.

Tarihimiz Altay gibi uludur;
Onun her bir yaprağı,
Duman tüten yirmi milyon ocağı
Övündüren şereflerle doludur.

O şeyleri haykırır ki her biri
Altın sazla çalınacak destandır;
Her milletin kahramanlık şairi
Bu beyitsiz Şehname’ye hayrandır.

Eğiliniz ey şerefler, ey şanlar,
Ey ırklara altın destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...

Biz atalar töresince gideriz
Tanrı ile hakana,
Bize hayat, hukuk veren vatana
Tatlı canlar kurban etmek isteriz.

Yurdumuzun en küçücük bir taşı
Bize Seylan incisinden üstündür;
Onun hafif gölgeli bir su başı
Bize yeşil cennet gibi görünür.

Türk sesleri gelen her yer bizimdir;
Üç dünyanın üstünde.
Gök sedeften yedi deniz önünde
Parıldayan memleketler bizimdir.

O Turan ki, onun her bir bucağı
Bize nice hikâyeler nakleder;
Bin bir hakan sayan aziz toprağı:
«Hint’ten, Çin’den önce doğan benim!» der.

Eğiliniz ey şerefler, ey şanlar.
Ey ırklara altın destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...

Bize herkes saygısını takınsın;
Bize tamah besleyen,
Bir Afrika aslanının dişinden
Kurtulmayan avcı gibi sakınsın!

Yeryüzünde her kim Türk’e düşmansa
Onun kanı bizim için kevserdir;
Bu kanlarla hatta Kabe boyansa
Ora bize şafak doğmuş bir yerdir.

Hiç bir zalim kuvvet bizi sarsamaz;
Yerler, gökler durdukça.
Göğüslerde kalplerimiz vurdukça
Bu Türklüğe kimse mezar kazamaz.

Bilinsin ki, en son nisan bu ilin
Son tahtına güllerini serpecek.
En son doğan baygın güneş, bu neslin
Hür alnını nurlarıyle öpecek.

Eğiliniz ey şerefler, ey şanlar,
Ey ırklara ahin destan yazanlar!
Biz devlerin, fillerin
Diz çöktüğü kuvvetiz;
Eski, yeni dillerin
Anlattığı milletiz!...$kitap$, 401) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 64, $kitap$Selâm Sana$kitap$, $kitap$Türk Müverrihi Ahmet Refik Beye

Ey muhterem Ertugrul’un gözbebeği,
Ey sevgili Gazi Osman,
Ey gün yüzlü, altın kalpli erkek aslan.
Ey Kayahan oymağının asil beyil .

Senindi ki doğduğun gün derin gökler
Talihini yeryüzüne müjdeledi;
O mukaddes Söğüt’üne Şarkta her yer:
«Mazlum arzın ümidini büyüt!» dedi.

Zira Dicle, Bağdat için ağlıyordu;
Endülüs’ün hükümeti,
Mısır’daki Abbasîler hilâfeti
İslâmların kalplerini dağlıyordu.
Anadolu toprağının üzerinde
Herkes kanlı zulümlerle ezilmişti;
Şarki Roma ülkesinin her yerinde
Artık iğrenç nifaklardan bezilmişti.

Şarkın İslâm, Hıristiyan her evlâdı
Esirlere merhameti,
Mazlumlara, zayıflara adaleti
Tattıracak bir dâhiyi sormaktaydı.

Şüphe yok ki, bu göz yaşı yurtlarının
Sen, çoktandır aradığı demir eldin;
O sahipsiz milletlere Gök Tanrı’nın
Gönderdiği bir mucize gibi geldin.

Senin dahi hür alnında bir nur vardı;
Turan’ların güneşleri,
Kabe’lerin o mukaddes ateşleri
Rüya gören bu alında yılbırdardı.

Sen Roma’dan daha büyük bir devlete
Vücut vermek için zihin yoruyordun;
Dört bucağı, peygamberin Muhammed’e
Vatan yapmak hülyasını kuruyordun.

Diyordun ki: «Şu dağları sarsan yeller,
Şu köpüklü Sakarya'lar,
Şu Keşiş’ler üstündeki dik kayalar
Hepsi beni güçlerine meftun eder;

Lâkin benim yiğit ırkım bu sulardan,
Bu taşlardan daha yüce bir kuvvettir;
O, göğsünde denizleri çağıldatan
Dünyalan ram edici bir kuvvettir.»*
**

Ey hakanım! Sen gençliğin en ateşli zamanında
Erliğinle tanıtmıştın;
Konya Selçuk Devletinin sana gelen fermanında
O bahadır baban gibi: «Emir» diye anılmıştın.
Bahtı kör mum gibi yanan bu devletin her ümidi
Senin, sönük kıvılcımı güneş yapan elindeydi.

Senin oğlun, büyük ruhlu Gazi Orhan
Dağı, taşı titretici bir rüzgârdı;
Turgut Alp’in, Karateke'n, Akçakoca'n
Bir sert deniz üstündeki dalgalardı.

Sen, dünyada hiç bir şeyden gözü yılmaz oymağınla
Düşmanları o sararmış otlar gibi biçtin, kestin;
Hiç bir vakit gökten yere alçalmayan sancağınla
Burçtan burca bir kırmızı bulut gibi koştun, gezdin.
Sana karşı hendek, kaya, kılıç, kalkan, kale, pusu,
Açlık, soğuk, ölüm, mezar... hepsi boştu.

Sen o zaman diyordun ki:
«Ben Oğuz Han neslindenim;
Bana yurdun üstündeki
Herkes Tanrı emaneti...
Ben burada her bir ferdi
Mesut etmek isteyenim.
Onun için her bucağa mahkemeler kurmaktayım;
Âdil Dursun Fakih'lerle zulme karşı durmaktayım.
Gelin ey siz, kayserlerin mazlumları!
Gelin ey siz, tekfurların kurbanları!
Gelin ey siz, kara bahtın mahkûmları!
Gelin ey siz, Şarkın yetim kalanları!
.

Gelin ey siz, ben sizlere bir çobanım;
Sizi candan koruyanım.

Gelin, size Sakarya’nın ırmağından

Daha soğuk bir pınardan su vereyim;

Gelin, size babanızın kucağından

Daha sıcak bağrımda yer göstereyim !...»

**

Ey hakanım! Kuvvet ve hak., bunlar, sen Türk fatihine
Bir büyük er dedirtmişti;
Ecdadının şeref dolu eski Turan tarihine
Yine altın bir destanla yeniden şan getirtmişti.
Artık senin başın da bir elmaslı taç istiyordu;
Tanrı, seni hazırlanan tahta davet ediyordu.

Konya Selçuk padişahı Alâeddin
Öldüğü gün hep sancaklar ayrılmıştı;
Her bey kendi toprağında istiklâlin
Bir dalgalı bayrağına sarılmıştı.

Bugün, sen de kurultayda hanlığını selâmlattın:
Oğuz Han’ın töresince Kayahanlı aşireti
Otağında toplanarak huzurunda dize geldi;
Ağzı dönmez kılıcının hakkı olan saltanatın
Aksakallar derneğince kımızlarla kutlulandı.
Gülbanklarla, hutbelerle mutlulandı.

Bugün Keşiş dağlarından
Bir Türkeli doğuyordu;
Garp ufkunda parıldayan
Baht yıldızı sönüyordu;
Dünya Şarka dönüyordu;
Gün, geceyi boğuyordu.
Bu kuvvete yüksek Alpler başlarını eğecekti;
Her bir kayser titreyerek: «Efendimsin!» diyecekti.

Selâm sana ey sevgili Gazi Osman,
Ey gözleri Altay’lan nakleylen!
Selâm sana, ey devletli, ulu sultan.
Ey bağrında Orhun'ları sürükleyen!

Günler, aylar parladıkça al bayrağın
Nurlar saçsın, kararmasın.

Bizden senin bıraktığın bu devlete
Bir Osmanlı vicdaniyle yüz bin minnet;
Bizden senin bıraktığın şu millete
Bir asil Türk yüreğiyle candan hürmet!

**

Ey imanın, ey meramın kahramanı,
Ey sevgili Gazi Osman,
Ey burçlara, ey kalplere hâkim olan,
Ey Osmanlı Devletinin ilk hakanı!

Senin aziz Mal Hatun’un otağında
O gördüğün güzel rüya boş çıkmadı;
İsa ile Muhammed’in toprağında
Saltanatın Tûba gibi parıldadı

İstanbul’u zapteyleyen Fatih’lerin
O maksadı güttüler ki:
Osmanlılık her vicdanı, her yüreği
Kayahanlı gönlü gibi benimsesin.

Şu kurduğun saltanatın şanlı tahtı
Ahalinin sevgisinden kuvvet alsın;
Onun Bizans surlarından doğan bahtı
Yedi iklim, dört bucağa şeref salsın.

Senin ülken medeniyet yurdu oldu;
Onun mamur illerine.
Yüz kapılı Teb’ler gibi kırk şehrine
Her bucaktan, sarık sarmış başlar doldu.

Fuzulî’ler gibi şiir yazanların
Göğüsleri aşklarıyle ısıttılar;
Güranî’ler gibi âlim insanların
Fikirlere yeni ruhlar akıttılar.

Hilâfeti alan Yavuz Selim'lerin
O rüyayı gördüler ki:
Hint’te, Çin’de, Nijer’deki
Üç yüz milyon dindaşları birleştirsin.

Bu birliğin karşısında bütün dünya
Bir müminin hukukuna el sunmasın;
Taassupla silâhlanan şu Avrupa
Bir mescidin mihrabına dokunmasın.

Senin ırkın her bir ufka at koşturdu;
O dalkılıç orduların
Kaleleri göğe değen yüz diyarın
Ehl-i Salip askerine karşı durdu.

Barbaros'la Turgut, Piri Reislerin
Kuş uçmayan sahillerde dolaştılar;
Beyaz, Siyah ve Kırm ızı denizlerin
Burulganlı sularında savaştılar.

**

Ey hakanım! İki asrın içersinde Kafkasya’dan
Fas’a kadar her bir bucak:
Şarkî Roma, Macaristan, Makedonya, Yunanistan,
Eflak, Boğdan, Mısır, Tunus, Kırım , Yemen, Hicaz, Irak
Senin ulu bayrağının gölgesinde dirlik buldu;
Yüz milyon halk dilleriyle, dinleriyle korunuldu.

Hiç bir vakit senin Yeni Turan’ında
Neron’lann zulümleri can yakmadı;
Hürriyetin bu mübarek vatanında
Gladyatör vahşetiyle kan akmadı.

Senin güzel İstanbul’un yedi tepe üzerinden
Romulus’un beldesine yüksek sesle emreyledi;
Onun, mağrur Olimp’leri, ehramları baş eğdirten,
Kaftan Kaf'a hüküm süren cihangirce siyaseti
Arzı tutan temel gibi devletini pekiştirdi;
İslâm Şarkın çehresini değiştirdi.

O idi ki Avrupa'ya
Asya için bir yol açtı;
Muteassıp Ispanya’ya,
Venedik'e, Lehistan’a,
Viyana'ya, her bir yana
Ateş, alev ve nur saçtı.

Gol ırkını Şarlken’in zincirinden o kurtardı,
Fıransa’ya o bağ sardı.
Ramses'lerin debdebeli sarayları
Buradaki şanlı ömrü süremedi;
Sezarların büyük zafer alayları
Buradaki şenlikleri göremedi.

O çölleri, kutuplan inildetti;
Ona her yer secde etti;

Ve dünyanın uçlarına sesi giden
Türk ırkına taşıttığı yeni adı
Mağrur Latin, vahşî İslav, yiğit Cermen
Hayretlerle, hürmetlerle alkışladı.

**

Ey hakanım! Altı asrın yaşattığı hatıralar.
Ünler, haklar bütün senin;
Şu saraylar, şu hisarlar, şu sikkeler, şu tuğralar.
Bu şehirler, bu denizler, bu topraklar bütün senin;
Şu camiler, medreseler, imaretler bütün senin;
Bu tarihler, bu kanunlar, hilâfetler bütün senin!..

Biz de bugün şu Osmanlı ülkesinde
Armağanın olan adı taşıyoruz;
Şu Osmanlı bayrağının gölgesinde
Bir hür millet hukukuyle yaşıyoruz.

Şi'irimiz var, bülbül diller bize sizi anlatıyor;
Ezgimiz var, gümüş sazlar aşkımızı titretiyor;
Türkümüz var, milli barlar bayramları şenletiyor;
Töremiz var, pulat kollar silâhları parlatıyor.
Her birimiz, hiç bir şeyle tadılmaz bir meserretle,
Hür kalplerin duyduğu bir saadetle
Ataların ocağında
Bir saf ömür sürmekteyiz;
Bir mabedin saçağında
Yuva yapan kırlangıçlar.
Cıvıldaşan kuşlar kadar
Bahtiyarız ve serbestiz.
Bizim vakur alnımıza şeref veren bu hayata
Yeryüzünün altınlan, incileri, hepsi feda!....

Selâm sana, ey sevgili Gazi Osman,
Ey gözleri Altay’lan nakleyen!
Selâm sana, ey devletli, ulu sultan,
Ey bağrında Orhun'ları sürükleyen!

Günler, aylar parladıkça al bayrağın
Kararmasın, nurlar saçsın.

Bizden senin bıraktığın bu vatana
Bir Osmanlı vicdaniyle yüz bin minnet;
Bizden senin bıraktığın hanedana
Bir asil Türk yüreğiyle candan hürmet!.$kitap$, 673) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 65, $kitap$Barbaros$kitap$, $kitap$O vakitler demiştin ki: «Ey Hayreddin, ey Hızır!
Müslümanlık kardeşliktir, Garbı Şarklı yapmaktır;
Haydi, sedef kumsallara yelkenlerin açılsın;
Ay yıldızlı bayrakların gölgeleri saçılsın.»

Çünkü bizler, serencamı destan olmuş erlerdik;
Talihlerle dövüşmeyi oyun etmiş askerdik;
Ülkelere yeni doğmuş fikir gibi yürürdük,
İstikbali iki kutbun arasında görürdük.

Sen bizlere hayran oldun, gururuna tükürdün;
Ve dedin ki «Her şey orda: İman, ümit, adalet!
Git, bu güzel memleketi Kabe gibi tavaf et!»

Evet, geldin!... Padişahın ayağına yüz sürdün;
Hilâfete hayatını vakfeyledin, taç verdin;
Bir bey iken bir kalyoncu itaati gösterdin!...$kitap$, 55) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 66, $kitap$Kanımı Taşıyana$kitap$, $kitap$«Türk Âlemi» muharririne

Hayır, asla istemem ki ben seni.
Hatta bir bal arısının dikeni
İğne ucu zehiriyle incitsin.

Bizler ayrı gövdelerde bir canız;
Acımızı bir yürekle duyanız;
Senin kinin benim için aynı kin!

Sen, ne vakit yaralansan, ah etsen
Ben güllerden, meltemlerden, her şeyden
Kandan başka hiç bir koku alamam.

O saatta zalim, vahşî olurum;
Deniz gibi köpürürüm, solurum
Ve içimden bir ses gelir: İntikam!...$kitap$, 37) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 67, $kitap$Ona Ölüm!$kitap$, $kitap$Türk Gücü'ne

Bir yabancı çehre var ki, kendisinden hiç hoşlanmam;
Her ne vakit onu görsem, gözlerine bakmış olsam
Bana karşı iki yılan gözü gibi alev saçar;
Benim m illî gururuma bir.zehirli yara açar...

Bilmiyorum, bu gök gözler bana neden böyle hain?
Onun kaplan ciğerini kabarttıran vahşî bir kin
Sanki beni bir vatansız esir gibi tahkir eder;
Göz açtığım bu topraktan kıskanarak sürmek ister.

Ey atamın huzurunda dize gelen alçak nesil!
O alnında taşıdığın ejder başlı tunç tolganla
Çocuk gibi ağladığın devirleri bir hatırla.

Bil ki, benim damarımda kaynayan da irin değil;
Bir cehennem olmuş olsan seni kanla söndürürüm;
Her kim benim Türk ruhuma dokunursa: Ona ölüm!..

İki Mezar Önünde$kitap$, 61) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 68, $kitap$Üstat Ekrem'e$kitap$, $kitap$Sen, şu sefil dünyada hiç bir zaman gülmedin;
Felâketle, ölümle bahar ömrün yas doldu.
Fakat sende, bu zehrin akıttığı vahşî kin
Azizlere yakışan faziletle aşk oldu.

Sen bu aşkla gençliğe kollarını uzattın:
Baba oldun, o yetim ruhlar için hıçkırdın;
Üstat oldun, o solgun alınları parlattın;
Şair oldun, yaralı bir kuş gibi haykırdın.

Gerçektir ki, senin de kemiklerin fanidir;
Bizim seni bağrına gömdüğümüz aç toprak
Vücudunu bir avuç kül haline koyacak.

Lâkin büyük ecdada hürmet eden her devir,
En sonuncu bir kalbin çarpacağı güne dek:
Senin asil adını yadeyleyip övecek.$kitap$, 50) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 69, $kitap$İsmail Gasprinski'ye$kitap$, $kitap$Merhumun kaynı mmuhterem

Akçuraoğlu'ya

Ey ulu Türk! Sen Kırım'ın kanlar ile yoğrulmuş.
Vahşîlere esir olmuş, zalim tahtlar kurulmuş.
Şerefleri unutulmuş bir toprağı üstünde...

Onun seni kan ağlatan kara bahtı önünde
Felâketli milletine: «Uyan!» diye haykırdın;
Bu ilâhî feryadınla onu nura çağırdın.

İstedin ki, medeniyet güneşi
Zekâlara çeliğini akıtsın;
Milliyetin diriltici ateşi
Vicdanları aleviyle ısıtsın.

Ta ki, fatih Cengiz’lerin evlâdı
İslavlığın pençesinden kurtulsun;
Onun mazlum, sefil olan hayatı
Hür ve mesut bir talihle can bulsun.

Sen bu aziz, büyük işe tek başına kalkıştın;
Buna asil Zühre'n ile gece, gündüz çalıştın.

Yıllar geçti... Türk azmine ne Sibir’in dehşeti.
Ne de ömrün azgın yüzü bir zayıflık vermedi;
Sen arzunu kervan geçmez bozkırlara götürdün.

Bu uğurda katlandığın zahmetleri Türklüğün
Ümit dolu ufuklan nurlanyle okşadı;
Resullerin rüyaları sende dahi yaşadı.

Sen kabrinde rahat uyu! Yakında
Bu sonuncu felâket de bitecek;
Yarın, senin hür bakışlı ırkın da
Altın devri terennümler edecek.

Zira, senin bıraktığın izlerde
Kadın, erkek bir genç neslin yürüyor,
İman ile aşk sunduğun her yerde
İnkılâbın fikri hüküm sürüyor.

Bizden senin pak ruhuna Fatiha’lar, rahmetler.
Unutulmaz hatırana kalp dolusu hürmetler!...

Bana İtiraz Edenlere$kitap$, 111) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('turk-sazi', 'tr', 70, $kitap$Şair$kitap$, $kitap$«Öç» şairine

Tarih nankör değildir, bir hizmeti unutmaz;

İstikbalin vicdanı aşk istemez, kin tutmaz

Bana yirmi yaşımda ateş saçan bir sevda,
İlk şi’rime altından kanat veren o hülya
Ak saçlarım altında yine alev saçacak.

Milletinin ruhuyle feryat eden bu dudak,
O şeyleri söyler ki, çağlattığı gümüş ses
Asırların önünde nağmesini dindirmez.

Hiddet, tahkir hepsi boş!...'Her cefaya katlanan
Yine şair kalbinden başka bir kalp değildir;
Bu zayıf kalp, en mağrur alınlan eğiltir.

Şu dünyada bir büyük rüya gören kahraman
O kartala benzer ki, en yangınlı şimşekler
Onun sisli ve korkunç yollarına nur serper.$kitap$, 53) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- tanzimat-siirleri (19 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('tanzimat-siirleri', $kitap$Namık Kemal, Abdülhak Hâmit, Ziya Gökalp ve diğerleri$kitap$, array['siir', 'klasik']::text[], '#4A2424', '#F6E6E6', null, $kitap${"tr": "Tanzimat'tan Meşrutiyet'e Türk şiirinden bir seçki: Namık Kemal'in Hürriyet Kasidesi ve Vatan Şarkısı, Abdülhak Hâmit'in Makber'i, Ziya Gökalp'in Vatan'ı, Rıza Tevfik'in Uçun Kuşlar'ı.", "en": "A selection of Turkish poetry from the Tanzimat to the Constitutional era: Namık Kemal's Ode to Freedom, Abdülhak Hâmit's Makber, Ziya Gökalp's Homeland and more.", "uz": "Tanzimotdan Mashrutiyatgacha turk she’riyatidan saralanganlar: Namiq Kamolning «Hurriyat qasidasi», Abdulhaq Homidning «Maqbar»i, Ziyo Ko‘kalpning «Vatan»i va boshqalar."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('tanzimat-siirleri', 'tr', $kitap$Hürriyet ve Vatan Şiirleri$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'tanzimat-siirleri' and lang = 'tr' and idx >= 19;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 0, $kitap$Namık Kemal: Hürriyet Kasidesi$kitap$, $kitap$Görüp ahkâm-ı asrı münharif sıdk u selametten

Çekildik izzet ü ikbal ile bab-ı hükûmetten

Usanmaz kendini insan bilenler halka hizmetten

Mürüvvet-mend olan mazluma el çekmez ianetten

Hakir olduysa millet şanına noksan gelir sanma

Yere düşmekle cevher sakıt olmaz kadr ü kıymetten

Vücudun kim hamir-i mâyesi hâk-i vatandandır

Ne gam rah-ı vatanda hak olursa cevr ü mihnetten

Muini zalimin dünyada erbab-ı denaettir

Köpektir zevk alan sayyad-ı bi-insafa hizmetten

Hemen bir feyz-i baki terk eder bir zevk-i faniye

Hayatın kadrini âli bilenler hüsn-i şöhretten

Nedendir halkta tul-i hayata bunca rağbetler

Nedir insana bilmem menfaat hıfz-ı emanetten

Cihanda kendini her ferdden alçak görür ol kim

Utanmaz kendi nefsinden de ar eyler melametten

Felekten intikam almak demektir ehl-i idrake

Edip tezyid-i gayret müstefid olmak nedametten

Durup ahkam-ı nusret ittihad-ı kalb-i millette

Çıkar asar-ı rahmet ihtilaf-ı rey-i ümmetten

Eder tedvir-i alem bir mekînin kuvve-i azmi

Cihan titrer sebat-ı pay-ı erbab-ı metanetten

Kaza her feyzini her lutfunu bir vakt için saklar

Fütur etme sakın milletteki za'f u betaetten

Değildir şîr-i der-zencire töhmet acz-i akdamı

Felekte baht utansın bi-nasib- erbab-ı himmetten

Ziya dûr ise evc-i rif'atinden iztırâridir

hicâb etsin tabiat yerde kalmış kabiliyetten

Biz ol nesl-i kerîm-i dûde-i Osmaniyânız kim

Muhammerdir serâpâ mâyemiz hûn-ı hamiyetten

Biz ol âlî-himem-i erbâb-ı cidd ü ictihâdız kim

Cihangirâne bir devlet çıkardık bir aşiretten

Biz ol ulvi-nihâdânız ki meydân-ı hamiyette

Bize hâk-i mezar ehven gelir hâk-i mezelletten

Ne gam pür âteş-i hevl olsa da gavgâ-yı hürriyet

Kaçar mı merd olan bir can için meydân-ı gayretten

Kemend-i can-güdâz-ı ejder-i kahr olsa cellâdın

Müreccahtır yine bin kerre zencîr-i esâretten

Felek her türlü esbâb-ı cefasın toplasın gelsin

Dönersem kahbeyim millet yolunda bir azîmetten

Anılsın mesleğimde çektiğim cevr ü meşakkatler

Ki ednâ zevki aladır vezâretten sadâretten

Vatan bir bî-vefâ nâzende-i tannâza dönmüş kim

Ayırmaz sâdıkân-ı aşkını âlâm-ı gurbetten

Müberrâyım recâ vü havfden indimde âlidir

Vazifem menfaatten hakkım agrâz-ı hükümetten

Civânmerdân-ı milletle hazer gavgâdan ye bidâd

Erir şemşîr-i zulmün âteş-i hûn-i hamiyetten

Ne mümkün zulm ile bidâd ile imhâ-yı hürriyet

Çalış idrâki kaldır muktedirsen âdemiyetten

Gönülde cevher-i elmâsa benzer cevher-i gayret

Ezilmez şiddet-i tazyikten te'sir-i sıkletten

Ne efsunkâr imişsin ah ey didâr-ı hürriyet

Esîr-i aşkın olduk gerçi kurtulduk esâretten

Senindir şimdi cezb-i kalbe kudret setr-i hüsn etme

Cemâlin ta ebed dûr olmasın enzâr-ı ümmetten

Ne yâr-ı cân imişsin ah ey ümmid-i istikbâl

Cihanı sensin azad eyleyen bin ye's ü mihnetten

Senindir devr-i devlet hükmünü dünyaya infâz et

Hüdâ ikbâlini hıfzeylesin hür türlü âfetten

Kilâb-ı zulme kaldı gezdiğin nâzende sahrâlar

Uyan ey yâreli şîr-i jeyân bu hâb-ı gafletten$kitap$, 254) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 1, $kitap$Namık Kemal: Vatan Şarkısı$kitap$, $kitap$Âmâlimiz efkârımız ikbâl-i vatandır
Serhadimize kal’a bizim hâk-i bedendir
Osmanlılarız ziynetimiz kanlı kefendir
Gavgâda şehâdetle bütün kâm alırız biz
Osmanlılarız, cân veririz, nâm alırız biz.

Kan ile kılıçdır görünen bayrağımızda
Cân korkusu gezmez ovamızda, dağımızda
Her gûşede bir şîr yatar toprağımızda
Gavgâda şehâdetle bütün kâm alırız biz
Osmanlılarız, cân veririz, nâm alırız biz.

Osmanlı adı her duyana lerze-resândır;
Ecdâdımızın heybeti ma'rûf-ı cihândır
Fıtrat değişir sanma! Bu kan yine o kandır
Gavgâda şehâdetle bütün kâm alırız biz
Osmanlılarız, cân veririz, nâm alırız biz.

Top patlasın, âteşleri etrâfa saçılsın
Cennet kapısı cân veren ihvâna açılsın
Dünyâda ne bulduk ki ölümden de kaçılsın
Gavgâda şehâdetle bütün kâm alırız biz
Osmanlılarız, cân veririz, nâm alırız biz.$kitap$, 69) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 2, $kitap$Namık Kemal: Vaveyla$kitap$, $kitap$I

Feminin rengi aksedip tenine

Yeni açmış güle misal olmuş

İn'itafiyle bak! ne al olmuş!

Serv-i simin safalı gerdenine

Bu letafetle ol nihal-i revan

Giriyor göz yumunca rü'yama

Benziyor aynı, kendi hülyama

Bu tasavvur dokundu sevdama

Ah böyle gezer mi hiç canan?

Gül değil arkasında kanlı kefen

Sen misin sen misin ey garib vatan!

II

Bu güzellikte hiç bu çağında

Yakışır mıydı boynuna o kefen?

Cisminin her mesamı yare iken

Tuttun evladını kucağında

Sen gider isen bizi kalır sanma

Şühedan oldu mevt ile handan

Sağ kalanlar durur mu hiç giryan?

Tende yaştan ziyadedir al kan

Söyleyen söylesin sen aldanma!

Sen gidersen bütün helak oluruz

Koynuna can atar da hak oluruz

III

Git vatan! Kabe'de siyaha bürün

Bir kolun Ravza-i Nebi'ye uzat

Birini Kerbela'da Meşhed'e at

Kainatta o hey'etinle görün!

Bu temaşaya Hak da aşık olur

Göze bir alem eyliyor izhar

Ki cihanda büyük letafeti var

O letafet olunsa ger inkar

Mezhebimce demek muvafık olur

Aç vatan göğsünü İlah'ına aç!

Şühedanı çıkar da ortaya saç!

IV

De ki Yâ Râb bu Hüseyn'indir

Şu mubârek Habîb-i zî-şânın

Şu kefensiz yatan şehîdânın

Kimi Bedr-in kimi Hüneyn'indir

Tazelensin mi kanlı yâreleri?

Mey dökülsün mü kabr-i eshâba?

Yakışır mı sanem bu mihrâba?

Haç mı konsun bedel şu mîzâba?

Dininin kalmasın mı bir eseri?

Adem evlâdı bir takım cânî

Senden alsın mı sâr-ı şeytânî?$kitap$, 119) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 3, $kitap$Namık Kemal: Kıt’alar$kitap$, $kitap$I

Eylemem ölsem de kızbi ihtiyar,

Doğruyu söyler gezer bir şairim.

Bir güzel mazmun bulunca, Eşrafa,

Kendimi hicveylemezsem kafirim!

II

Kabrimi kimse ziyaret etmesin Allah için,

Gelmesin reddeylerim billahi öz kardaşımı.

Gözlerim ebna-yi ademden o rütbe yıldı kim,

İstemem ben fatiha, tek çalmasınlar taşımı

III

Vakt-i, istibdatta söz söylemek memnu idi;

Ağlatırdı ağzını açsan hükümet ananı!

Devr-i hürriyetdeyiz şimdi, değişti kaide.

Söyletirler evvela, sonra s..ler ananı!

IV

Çekdiğim çevr ü cefanın sebebinden sorma

Deme kim: -Badıhave menkabe dellalı budur!

Habs ile, nefy ile, işkence ile ömür geçer,

İşte Türkiyye'de şair olanın hali budur!

V

Vükela kabrine heykel dikelim şöyle yazıp

Ki: 'Bunun hal_i hayatına yeri münhal idi

Sanmayın yavm_i vefatında bilindi kadri

Sağlığında yine bu böylece bir heykel idi'

VI

Padişahım, bir dirahta döndü kim guya vatan,

Daima birbaltadan bir şahıhali kalmıyor:

Gam değil amma bu mülkün böyle elden gitmesi,

Gitgide zulmetmeğe elde ahali kalıyor$kitap$, 89) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 4, $kitap$Namık Kemal: Murabba$kitap$, $kitap$Sıdk ile terk edelim her emeli her hevesi,
Kıralım hâil ise azmimize ten kafesi;
İnledikçe eleminden vatanın her nefesi,
Gelin imdada diyor, bak budur Allah sesi!

Bize gayret yakışır merhamet Allah'ındır;
Hükm-i âtî ne fakîrin ne şehinşâhındır;
Dinle feryadını kim terceme-i âhındır
İnledikçe bak ne diyor vatanın her nefesi...

Mahv eder kendini bülbül bile hürriyet içün;
Çekilir mi bu belâ âlem-i pür mihnet içün?
Dîn içün, devlet içün, can çekişen millet içün,
Azme hâil mi olurmuş bu çürük ten kafesi?

Memleket bitti, yine bitmedi hâlâ sen, ben,
Bize bu hâl ile bizden büyük olmaz düşmen;
Dest-i a'dâdayız Allah içün ey ehl-i vatan;
Yetişir terk edelim gayrı hevâ vü hevesi!$kitap$, 59) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 5, $kitap$Namık Kemal: Beyitler$kitap$, $kitap$Sana senden gelir bir işte 'dâd' lâzımsa

Zaferden ümidin kes gayriden imdad lâzımsa.

Yüksel ki yerin bu yer değildir;

Dünyaya gelmek hüner değildir.

Bize gayret yaraşır, merhamet Allah'ındır.

Hükmü ati ne fakirin, ne de şeyhin şahındır

Ne efsunkâr imişsin ah, ey didar-ı hürriyet

Esir-i aşkın olduk, gerçi kurtulduk esaretten!

Vatanın bağrına düşman dayamış hançerini

Yok mudur kurtaracak baht-ı kara maderini?$kitap$, 36) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 6, $kitap$Namık Kemal: Yoktur$kitap$, $kitap$Gül ruhluların misali yoktur

Hurşidin o rengi âli yoktur

Ağyar ile ülfet etmek ister

Ben ölmeden ihtimali yoktur

Cevretme değil fedayı aşka

Öldürse dahi vebali yoktur

Allah'adır istinadım ancak

Nevi beşerin kemali yoktur$kitap$, 20) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 7, $kitap$Abdülhak Hâmit: Makber$kitap$, $kitap$Eyvah! Ne yer, ne yâr kaldı,

Gönlüm dolu ah-u zâr kaldı.

Şimdi buradaydı, gitti elden,

Gitti ebede gelip ezelden.

Ben gittim, o haksar kaldı,

Bir köşede tarumar kaldı,

Baki o enis-i dilden, eyvah,

Beyrut'ta bir mezar kaldı.

Bildir bana nerde, nerde Yarab,

Kim attı beni bu derde Yarab?

Nerde arayayım o dil rübayı,

Kimden sorayım bi-nevayı?

Derler ki unut o aşnayı,

Gitti tutarak reh-i bekâyı,

Sığsın mı hayale bu hakikat?

Görsün mü gözüm bu macerayı?

Sür'atle nasıl da değişti halim,

Almaz bunu havsalam, hayalim.

Çık Fatıma! Lahdden kıyam et,

Yadımdaki haline devam et.

Ketmetme bu razı, söyle bir söz,

Ben isterim, ah, öyle bir söz.

Güller gibi meyl-i ibtisam et,

Dağ-ı dile çare bul, meram et.

Bir tatlı bakışla, bir gülüşle,

Eyyamı hayatımı temam et,

Makber mi nedir şu gördüğüm yer?

Ya böyle reva mı ey cay-ı dilber?

Bir tecrübedir bu, hiledir bu..

Yok, mahvıma bir vesiledir bu..

Bak bak, ne değişmiş ol semenber!..

Gül çehresi, bak, ne yolda mugber...

Nefrin, bu siyah bahta nefrin,

Feryâd bu hale tâ-be-mahşer..

Yarab, bana bir melek ıyân et,

Bir de beni öyle imtihan et:

Doğsun göreyim o mâh yerden,

Nûrun çıka ey İlâh yerden.

Maksûd-ı hayatı dermiyân et,

Ferdâ-yı beşer nedir, beyân et!.

Ya fikrimi rûhuna kıl isâl

Ya rûhumu hâkine revân et.

Derdoldu mukim, çâre gitti,

Guyâ vatanım kenâre gitti;

Ben gurbet-i dâimide kaldım,

Bir türbe-i bi-ümide kaldım.

Ufkumdan o mâhpâre gitti,

Bir matla'-ı şeb-nisâre gitti...

Gördüm yüzünü misâl-i zulmet,

Matla' ona bir sitâre gitti...

Gördüm yüzünü türâb içinde,

Geldim, aradım kitab içinde.

Bir hâb gelir o, dideden dûr,

Gitti diyemem mezara ol nûr.

Bu sıfr nedir hisâb içinde?.

Erkam ona inkılâb içinde.

Bir hiçi-i zi-vücûd, yahut,

Bir kabrdir ıztırâb içinde.

(...)$kitap$, 154) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 8, $kitap$Abdülhak Hâmit: Sinema Şairi$kitap$, $kitap$Rüzgâr, rüzgâr, bir havaî zelzele

Üsküdar.

İskele,

herkeste tehâcüm, acele...

Yeri var...

İşte vapur haykırıyor hiddetle...

Son düdük

velvele.

lâkin karayelmiş bu ne berbat rüzgâr!

Bu, evet, zelzele!

Bir sıska toprak hergele

çekmekte çürük,

bir araba!

Geliyor. Durdu, bu kimdir acaba?

Canlı bir âbide-i kıymetdâr

çıktı bir manzara-i rikkat-res...

Bir takım kirli çocuklarla mhât.

Bir hazin-ü mütefekkir bîkes

yâdigar!

Almalı ancak bunu herkes

yâda.

Vaz'ı hâmuşu müheyya gibi bir feryada!

İhtiyar

Hayli de pejmürde ıyafet... Ancak

küberâ-yı fukaradan olacak:

Revişinden kılınan istinbat.

Hem kibar

hem de veli çehreli bir hatıra âl-i aba!

Galiba

Çamlıca'da sâkin,

o bir ehl-i tarik

Bakıyor her yana bir hayret-i pür-haclet ile.

Hele, çok geçmedi lâkin

arası:

Âşikâr

oldu hep esrârı, ne lâzım ta'mik?

Arabayla vapura vermek için

yok parası!

Bu demek ehl-i maaş!...

Toprağın altına da girmek için

para lazım! Karayelmiş ne denir böyle yele?

Çok şükür, rastgele.

Bir ehl-i ata

ediyor bir lira itâ

rüzgâr,

mesele,

altın... ve çocuklarda telâş!

Karayel oldu sarı!

Altını bo<du. Ufaklık yapıyor...

Ve çocuklar kapıyor.

Hoşuna gitti bu yağma

gayet.

Şen ü şâd oldu keder manzarası.

İşte son merhale,

son mevîd ü mikat:

Vapura girdi nihayet,

heyhat!

O çocuk belki çıkarken dışarı!

Acaba kim bu mübarek simâ?

Dediler: İşte bu bir yüz karası!

Ne demektir bu muammâ?

Hedemâta sademât!

O gün a'yân-ı kirâmdan bir zât

feleğin olmuş idi maskarası!

Bense nazmen ediyorum tekrar:

Rüzgâr, rüzgâr,

Bir hayaî zelzele!$kitap$, 136) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 9, $kitap$Abdülhak Hâmit: Belde$kitap$, $kitap$I

Üç fiakr üzre kenar-ı Sende

Bir gece hep Otöy'e gitmiş idik

Seyr-i mehtâba dalıp gülşende,

Ne safâlarla saâh etmiş idik.

O Otöy bülbülünün feryâdı,

Çıkmadı gitti gönülden yâdı!

II

Evi vermez idi sâhib-hâne,

Bilse kim gitmiş idik biz Mabil'e.

Hele ben beyt okuyup mestâne,

Ne kadar vesvese verdim Kamil'e

O Otöy bülbülünün feryâdı,

Çıkmadı gitti gönülden yâdı!

III

O gece sürdüğümüz âlemden,

Bulamam bahse münâsib elfâz.

Ne acep hâb-ı girân-ı gamdan,

Beni bir kuşcağız etti ikâz!

O Otöy bülbülünün feryâdı,

Çıkmadı gitti gönülden yâdı!$kitap$, 48) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 10, $kitap$Abdülhak Hâmit: Bir Sefilenin Hasbihalinden$kitap$, $kitap$Ne idim ben, ne tabii bir kız

Belki sahrada rebii bir kız

En büyük zevkim, ümidim, neşem

Kırda seyran idi, her gün, her dem

Düşünürken o büyük sahrada

Beni halk eyleyeni tenhada

Duruyorken hareketsiz, sessiz

Yere inmiş göğe benzerdi deniz

Aksi tekbir ile dolmuş dereler

Secde eylerdi bütün mescereler

Şebi mehtap doğar aynı şafak

Her taraf nura olur müstağrak

Akıyormuş gibi her suda hayat

Yüzüyormuş gibi hep mahlukat

Uçacakmış gibi eflake zemin

Halden, mazi ile atiden emin

Mutmain şevk ile soldan, sağdan

Bir sataretle inerdim dağdan.

Abdülhak Hamit Tarhan$kitap$, 50) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 11, $kitap$Abdülhak Hâmit: Sahra$kitap$, $kitap$Nağme: 1

Bir zamanlar karâr-gâhım idi,

Bedevîler gibi beyâbanlar.

Buna mûcib de iştibâhım idi:

Nasıl imrar-ı vakt eder anlar.

Belde halkında görmedim hayfâ,

Gördüğüm ünsü ehl-i vahşette!

Bedevîler sük'ün u rahatte,

Sürdüğü dâimâ ganemle safâ.

Beledî muttasıl esîr-i cefâ,

İntiâş âleminde zulmette!

Biri endişeden aman bulmaz;

Biri endişeye zaman bulmaz.$kitap$, 32) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 12, $kitap$Ziya Gökalp: Vatan$kitap$, $kitap$Bir ülke ki camiinde Türkçe ezan okunur,
Köylü anlar mânasını namazdaki duanın...
Bir ülke ki mektebinde Türkçe Kuran okunur
Küçük büyük herkes bilir buyruğunu Huda'nın...
Ey Türkoğlu, işte senin orasıdır vatanın!

Bir ülke ki toprağında başka ilin gözü yok,
Her ferdinde mefkûre bir, lisan, adet, din birdir...
Mebusânı temiz, orda Boşo'ların sözü yok,
Hududunda evlâtları seve seve can verir,
Ey Türkoğlu, işte senin orasıdır vatanın!

Bir ülke ki çarşısında dönen bütün sermâye
Sanatında yol gösteren ilimle fen Türkündür
Hirfetleri birbirini dâim eder himâye
Tersâneler, fabrikalar, vapur, tren Türkündür
Ey Türkoğlu işte senin orasıdır vatanın!$kitap$, 56) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 13, $kitap$Ziya Gökalp: Turan$kitap$, $kitap$Nabızlarımda vuran duygular ki tarihin
Birer derin sesidir, ben sahifelerde değil
Güzide, şanlı, necip ırkımın uzak ve yakın
Bütün zaferlerini kalbimin tanininde
Nabızlarımda okur, anlar, eylerim tebcil.

Sahifelerde değil, çünkü Atilla, Cengiz
Zaferle ırkımı tetviç eden bu nasiyeler,
O tozlu çerçevelerde, o iftira-âmiz
Muhit içinde görünmekte kirli, şermende;
Fakat şerefle numayan Sezar ve İskender!

Nabızlarımda evet, çünkü ilm için müphem
Kalan Oğuz Han'ı kalbim tanır tamamiyle
Damarlarımda yaşar şan-ü ihtişamiyle
Oğuz Han, işte budur gönlümü eden mülhem:

Vatan ne Türkiye'dir Türkler'e, ne Türkistan;
Vatan, büyük ve müebbet bir ülkedir: Turan...$kitap$, 57) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 14, $kitap$Ziya Gökalp: Asker Duası$kitap$, $kitap$Elimde tüfek, gönlümde iman,
Dileğim iki: Din ile vatan...
Ocağım ordu, büyüğüm Sultan,
Sultan’a imdad eyle Yarabbi!
Ömrünü müzdad eyle Yarabbi!

Yolumuz gaza, sonu şehadet,
Dinimiz ister sıdk ile hizmet,
Anamız vatan, babamız millet,
Vatanı mamur eyle Yarabbi!
Milleti mesrur eyle Yarabbi!

Sancağın tevhid, bayrağım hilal,
Birisi yeşil, ötekisi al,
İslam’a acı, düşmandan öc al,
İslam’ı abad eyle Yarabbi!
Düşmanı berbad eyle Yarabbi!

Cenk meydanında nice koç yiğid
Din ile yurt için oldular şehid
Ocağı tütsün, sönmesin ümid
Şehidi mahzun etme Yarabbi!
Soyunu zebun etme Yarabbi!

Kumandan, zabit babalarımız.
Çavuş, onbaşı, ağalarımız,
Sıra ve saygı, yasalarımız.
Orduyu düzgün eyle Yarabbi!
Sancağı üstün eyle Yarabbi!$kitap$, 63) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 15, $kitap$Ziya Gökalp: Medeniyyet$kitap$, $kitap$Avrupa bir akademi âzaları milletler;
Her biri bir nurlu deha, çünkü ayrı harsı var.
Avrupa bir darülfünun, hocaları milletler;
Her birinin ihtisası, bir örneksiz dersi var.

Bu nurlardan biri sönse medeniyyet loş kalır;
Derslerinden biri durur, bir kürsüsü boş kalır.
Medeniyyet, beynelmilel yazılacak bir kitap;
Her faslını bir milletin harsı teşkil edecek.

Medeniyyet bir konser ki birçok çalgı, saz rübap
Birleşmekle bir ahengi ancak tekmil edecek.
Bu kitabın bir mebhası eksik olsa okunmaz;
Bir âleti yoksa, ahenk gönüllere dokunmaz.$kitap$, 47) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 16, $kitap$Rıza Tevfik: Şu Yüce Dağları Duman Kaplamış$kitap$, $kitap$Şu yüce dağları duman kaplamış
Yine mi gurbette kara haber var
Seher vakti bu yerde kimler ağlamış
Çimenler üstünde gözyaşları var

Gamdan izler gördüm kara toprakta
Bulutlar nem almış yeşil yapraktan
Bir kız ağlar sesi gelir uzaktan
Yine mi gurbette kara haber var

Gönlümüz gamlanır böyle günlerde
Önüme çektiler bir siyah perde
Yar senin aşkınla tutuldum derde
Yine mi gurbette kara haber var

Şu yüce dağları duman kaplamış
Yine mi gurbette kara haber var
Seher vakti burda kimler ağlamış
Çimenler üstünde gözyaşları var

Gamdan izler gördüm yeşil yapraktan
Bulutlar nem alır nemli topraktan
Bir kız ağlar sesi gelir uzaktan
Ahu gözlerinde kanlı yaşlar var

Gönlümü gam alır böyle günlerde
Çekilir önüme bir siyah perde
Kız senin aşkınla tutuldum derde
Yine mi gurbette kara haber var

Yüce Balkanları duman bağlamış
Gene mi gurbetten kara haber var
Saher vakti burda kimler ağlamış
Çemenzar üstünde taze çiğler var

Ufukta iz gördüm kızıl bayraktan
Dumanlar ağıyor nemli topraktan
Tekbir sadaları gelir uzaktan
Hudut boylarında sanki mahşer var

Gönlümü gam alır böyle günlerde
Servistana benzer o siyah perde
Neşeli güneşin doğduğu yerde
Yaslı bir dul kadın ağlar görünür

Kaynakça

↑ http://dogankaya.com/fotograf/turkulerdeki_yanlisliklar.pdf$kitap$, 109) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 17, $kitap$Rıza Tevfik: Uçun Kuşlar Uçun$kitap$, $kitap$Uçun kuşlar uçun, doğduğum yere
Şimdi dağlarında mor sümbül vardır
Ormanlar koynunda bir serin dere
Dikenler içinde sarı gül vardır

O çay ağır akar, yorgun mu bilmem
Mehtabı hasta mı, solgun mu bilmem
Yaslı gelin gibi mahzun mu bilmem
Yüce dağ başında siyah tül vardır

Orda geçti benim güzel günlerim
O demleri anıp bugün inlerim
Destan-ı ömrümü okur dinlerim
İçimde oralı bir bülbül vardır

Uçun kuşlar uçun, burda vefa yok
Öyle akarsular, öyle hava yok
Feryadıma karşı aks-i sada yok
Bu yangın yerinde soğuk kül vardır

Hey Rıza kederin başından aşkın
Bitip tükenmiyor elem-i aşkın
Sende derya gibi daima taşkın
Daima çalkanır bir gönül vardır

Kaynakça

↑ https://dergipark.org.tr/en/download/article-file/845478

↑ https://www.milliyet.com.tr/siirler/ucun-kuslar-siiri-riza-tevfik-bolukbasi-6393252$kitap$, 70) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tanzimat-siirleri', 'tr', 18, $kitap$Mehmet Emin Yurdakul: 10 Temmuz$kitap$, $kitap$10 TEMMUZ

İttihat ve Terakki Cemiyetine

Şu dağların, ovaların seslerine kulak verin;
Bakın, her yer sanki coşkun deniz gibi bağırıyor.
Evler, köyler zincirleri parçalayan beldelerin:
«Ya hürriyet, yahut ölüm!» türküsünü çağırıyor.

Hani nerde ağızları kilitleyen o pençeler.
Ahalinin kuvvetini hiçe sayan o yiğitler?
Hani nerde, hür başlara mezar kazan o geceler.
Bir intikam saatından çekinmeyen müstebitler?...

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın !» dedi:
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi

Titreyiniz, zira sizler bize karşı cellâttınız;
Bağrımıza vurduğunuz demir gibi kalpsizdiniz...
Yüz binlerce anaları, oğulları ağlattınız;
Düne kadar evler yıkan, canlar yakan hep sizdinız.

Aklınıza gelmezdi ki, hiç bir vakit zincir, zindan
Kalplerinde vatan aşkı çarpanları titretemez.
Hürriyetin o mukaddes rüyaları alev saçan
Alınlardan en sönük bir kıvılcımı körletemez.

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın !» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Bugün eski bir dünyanın yıkıntısı üzerine
93’ün meşrutiyet saltanatı yükseliyor;
Orhan’ların, Selim lerin o sevgili illerine
Bir Kanun-ı Esasî’yle yeni baştan can geliyor.

Bundan sonra her Osmanlı, şu Türkiye toprağında
Mabediyle, mektebiyle, her şeyiyle hür olacak;
Bir ak mermer saray kadar emin olan ocağında
Bir padişah gibi ömür sürmek için hak bulacak.

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Evet, artık hiç kimseye zulüm pençe salmayacak;
Bir kuvvetli tarafından zayıf malı yenmeyecek;
Yurdun hiç bir bucağında hâkim, mahkûm kalmayacak;
«Bu efendi, bunlar dahi kölelerdir!» denmeyecek.

Hakir köylü diyecek ki: «Bugün ben de bir ağayım;
Adaletin huzurunda zenginlerle müsaviyim;
Hür ve mesut bir vatandaş olduğumu duymadayım;
Ağılımın, çiftliğimin, her hakkımın sahibiyim.»

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Ey Dicle’nin, Sakarya'nın ve Fırat’ın çocukları!
Vatanımız talihini bugün bize terk ediyor.
Doğduğumuz bu yerlerin kara yaslı ufukları
Kadın, erkek, her bir asil evlâdından iş istiyor.

Zalim devrin bize miras bıraktığı harabeler
Bizim kardeş zekâmızın nurlarıyle uyanacak;
Şu zavallı ıssız köyler, şu karanlık kulübeler
Bizim kardeş kalbimizin ateşiyle canlanacak.

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.

Biz istersek, hürriyetin kanadının gölgesinde
Asırları övündüren dehamızı parlatırız
Büyük ırklar yurdu olan şu zengin Şark ülkesinde
Yarın yine bir şerefli medeniyet yaratırız.

Dünya dahi öğrenir ki bizim gibi bir milletin
Her cehennem ateşini söndürmeye gücü yeter;
Şu demirden yumruğumuz, zulüm gibi sefaletin,
Taassubun, cehlin dahi baslarını kum ezer!..

Esir millet yaratmayan âdil Allah
Bize dahi: «Kalkın!» dedi;
Elimizde parıldayan keskin silâh
Bugün zulmü kahreyledi.$kitap$, 259) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- cholpon-hikoyalari (11 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('cholpon-hikoyalari', $kitap$Abdulhamid Cho‘lpon$kitap$, array['oyku', 'klasik']::text[], '#2A3A4A', '#E8EEF6', null, $kitap${"uz": "Cho‘lponning hikoyalari: «Qor qo‘ynida lola», «Novvoy qiz», «Do‘xtur Muhammadiyor», «Oqposhshoning in’omi», «Kleopatra», «Oydin kechalarda» va boshqalar — o‘n bir hikoya.", "tr": "Çolpan'ın öyküleri: Kar Koynunda Lale, Ekmekçi Kız, Doktor Muhammediyar, Kleopatra, Mehtaplı Gecelerde ve diğerleri — on bir öykü.", "en": "Eleven stories by Abdulhamid Cho‘lpon, including \"A Tulip in the Snow\", \"The Baker Girl\", \"Doctor Muhammadiyor\" and \"Cleopatra\"."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('cholpon-hikoyalari', 'uz', $kitap$Qor qo‘ynida lola va boshqa hikoyalar$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'cholpon-hikoyalari' and lang = 'uz' and idx >= 11;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 0, $kitap$Qor qo‘ynida lola$kitap$, $kitap$I

Bir, ikki, uch, to‘rt… besh; besh… olti! Yetti, sakkiz, to‘qqiz, o‘n….
Kichkina, qizil ipdan bezalgan to‘p (kaptov) aljib qochib ketib, yerto‘la og‘ilning devoriga yondoshib o‘skan yosh qantak o‘rikka borib tegdi-da, sakrab hovuzg‘a «sho‘p» etib tushib ham ketdi…
Qizlar barchasi birdan:
— Voy, o‘laqolay, hovuzg‘a tushib ketdi!—deb qich-qirishib yubordilar. To‘pni tutish uchun quvalab borayotg‘on Sharofatxon ham hovuz yonida qotib qoldi…
To‘p suvga sho‘ng‘ib ketib hovuzning o‘rtasidan chiqdi va qizlarning havasli, o‘ynoqi ko‘zlari oldida gerdayib, sekingina suza boshladi.
Barcha qizlar suv yuzida erkalanib suzib yurgan to‘pga biroz qarashib turdilar-da, bu orada bir-birlariga boqishib yumshoqqina kulishib ham oldilar.
Toji qassobning kichik qizi Turg‘unbush yugurib bo-rib og‘ilning tomig‘a chiqdi-da, bir chekkaga bosib qo‘yilg‘on tut o‘tinidan bitta uzun butoqni sindirib olib, hovuz bo‘yiga keldi va haligi butoq bilan suvni o‘z tomonig‘a torta boshladi; qizlar uning tegrasiga duv yig‘ilib, to‘pning suvdan chiqishini kuta boshladilar.
Suv yasama oqish bilan qizlar tomong‘a oqa boshlag‘ondan so‘ng, yarim belidan suvga ko‘milgan to‘p dam botib, dam chiqib sekingina qirg‘oqqa keldi. Qizlar qiychuv bilan ushlab ham oldilar.
Suv bilan shalabbo bo‘lg‘on to‘pni Sharofatxon oldi-da, «Hu, qochmay o‘lgin, tutulding-ku!» deb yerga urdi. Uning bu ishiga Abdulla jallobning qizi To‘tixonning achchig‘i keldi, darrov borib yerdan to‘pni oldi va:
— Hoy, bunda nima yoziq? Buning joni bo‘lmasa… o‘zingiz tushirib, bu boyaqishni tag‘in qarg‘aysizmi?— deb to‘pni suvda chayqab olg‘ondan so‘ng, labini tishlab, bor kuchi bilan siqmoqqa boshladi.
—Sharofatxon qizlarga qarab:
— Baribir, qancha siqib quritmoqchi bo‘lsak-da, ho‘l to‘p chiqmaydur, endi boshqa kimning to‘pi bor?
— Voy, o‘la qolay, hech qaysinglarniki yo‘qmi? Saltanat, seniki bor edi-yu?
— Meniki bor edi-yu, tunov kun Gulnor o‘lgur, yo‘qotib kelibdir…
— Bo‘lmasa, o‘yin tugabdir-da?
— Yo‘q, boshqa o‘yin qilamiz!
— Hu, o‘laqolsun, to‘p o‘yinidan ham yaxshisi bormi?
— Hay, Sharofatxon, siz o‘zingiz kira qolingiz, o‘rus to‘pingizni olib chiqasiz!
— O‘rusto‘pim yorilib edi-ku…
— Voy, essizgina, qachon?
— Qachonlari-yu…
Shu vaqtda bog‘ning kichkina eshikchasidan. hovruqqancha yugurib bir kichkina qiz kela boshladi.
Turg‘unbush birdan:
— Ha, ana mening singlim chiqib qoldi, uyga to‘pga yuboraman!—dedi. Barcha qizlar:
— Ha, ha, Fazilatni yuboramiz!—dedilar.
Kichkina qiz— Fazilat yugurib kelib opasining bo‘ynig‘a osildi.
— Bir chekkaga chiqing, opa, sizga qiziq gapim bor.
Barcha qizlar birdan:
— Qizig‘i o‘lsin, qizig‘i, aytaber barchamizg‘a!
— Yo‘q, opamning o‘ziga aytaman.
— Bo‘lmasa, opang bizga aytib beradir…
Egachi-singil hovuz bo‘yig‘a ketdilar… Eshmat qorovulning mamadana, qiziq gaplarni bilaturg‘on qizi Tillaxon turib:
— Qiziq gapi nima bo‘lar edi, aytmasa ham bilaman.
— Aytchi, bilsang?
— Nima bo‘lar edi, Turg‘unbushga kuyov kelgandir!— Barchalari kulishdilar. Turg‘unbush qaytib keldi-da:
— O‘la qolsun, Tilla, menga kuyov emas, Sharofatxonga sovchi kelibdir!—dedi. Qizlar bir-birlariga qarashib oldilar. Sharofatxon qip-qizil qizarib, turg‘on yerida qotib qolg‘on edi.

II

Sharofatxonning otasi Samandar aka ilgaridan ot chiqarg‘on bir savdogar edi. Shuncha og‘irchilik yillar-da, qiymat, kasod vaqtlarida ishini taraqlatib kelib, oxiri o‘zg‘on yili erta bahorda sing‘on. Bor-yo‘g‘ini qarzig‘a sotib berganidan so‘ng, juda so‘fi bo‘lib eshonlarnikida chuvalashib qolg‘on edi.
Erta bilan saharlab eshonnikiga ketar, zikr bo‘lsa-bo‘lmasa eshonning ishini qilib, kechqurun shomlatib uyiga kelar edi. Uyga kelgandan so‘ng ham bir qoshiq quyuq-suyug‘i bo‘lsa totinib, malla joynamozning ustiga chiqib o‘lturib, qahrabo tasbehni necha davr aylan-tirib «vazifa»larini o‘qur, so‘ngra to yarim kecha-sahargacha ho‘ngur-ho‘ngur yig‘lar edi…
Bir kun eshonnikida katta va qizg‘in bir zikr bo‘ldi. Zikrga boshqa shaharlardan ham o‘tli-nafas bilan o‘qiyturg‘on hofizlar keldilar. Xonaqohning ichi zich to‘ldi. Erta bilan bamdoddan so‘ng boshlang‘on «zikr» xuftong‘a yaqin zo‘rg‘a tugadi. Bir necha kishi o‘zidan ketib u yer-bu yerda yumalanib qoldilar yong‘on so‘filardan bir-ikkitasi «jazava»ning ortig‘lig‘idan borib o‘zlarini hovuzg‘a tashladilar. Qisqasi, bu kun qiyomat bo‘ldi.
Ertasi kuni erta bilan xonaqohning mehrobi oldi-da hazrat eshon o‘lturganlar, ikki yonlarida uchtadan olti hofiz, bir o‘n besh chamasi muridlar…
Eshon qutlug‘ boshlarini quyi solib «sukut»ga ketkanlar.
Tashqarida to‘polon, shovqin, biri qo‘y yetaklagan» biri non ko‘targan, biri kiyim sarpo…
Samandar aka xonaqohdan chiqdi, haligi nazrlarning barchasini ko‘rdi, ko‘zdan o‘tkazdi.
— Ha balli, barakalla, Sulton Orifning jamollarini ko‘ring!— deb javrab, hazrat eshonning quchog‘-quchog‘ duolarini xonaqohdan chiqarib berib turg‘on so‘fi kulib, o‘ynab Samandar akaga qaradi-da:
— Ha, boy aka, nazrdan darak bormi?—dedi, Samandar aka darvozadan chiqar ekan:
— Bo‘lib qolar, so‘fi!— dedi.
Samandar aka uyga kelguncha ko‘nglidagi tuyg‘ular bilan tortishib keldi. O‘zining piri va ustoziga tuzukkina, kattagina, iloji bo‘lsa boshqa muridlar bera olmag‘on bir narsa bermakchi edi. Biroq, uyda arzigudek bir narsa yo‘q. Arziyturg‘on narsalari bo‘lsa, barchasi qarzg‘a ketkan… Ko‘p o‘yladi, biroq hech bir narsaga ko‘ngli qaror topmadi.
— Agar ilgarigi vaqtim bo‘lsa, ola qashqani tutar edim…
Ko‘ngli og‘ridi, bir zamong‘i boyliqlari, davlatlari esiga tushdi: ola qashqasi, to‘ruq yo‘rg‘asi, bo‘yi tevadek Maskov zovud oti… uch fayto‘n, yer-suvi…

Uncha-munchani berishni o‘ziga ep bilmadi. Boshqa nazrlarni bosib ketgundek bir narsa berishga o‘ylar edi.
Birdan Yo‘ldosh boyvachcha esiga tushib ketdi.
— Yo‘ldosh boyvachcha o‘n botmon guruch, bitta yaxshi uloqchi ot, bosh-oyoq kiyim berdi…
Shunday xayollar bilan havlisiga yetib, ichkari uyga kirmakchi bo‘lg‘on edi, xotini to‘xtatdi:
— Ichkarida xotinlar bor, siz tashqari uyga kirib turing, qo‘noqlarga osh-suv qilg‘on edim, men sizga osh olib chiqay!
Samandar aka kichkina tovoqdag‘i oshni yolg‘iz ultirib yemakka tutindi. Oshni yarimlatg‘on ham edi, oldiga xotini chiqib qarshisiga o‘ltirdi:
— Yaxshi ham kelib qoldingiz, otasi, qizingizga sovchilar kelib, men nima deyishni bilmay turib edim!
— Kim ekan ular, qayerdan ekan?
— Anovi Aziza otin bilan Rustam akaning xotini… o‘zingizning eshoningiznikidan sovchi bo‘lib kelishibdirlar… Endi eshonning o‘zlari ham «qarib quyilmag‘on, achib suyilmag‘on»lar, deya ikkita xotinlari ustiga tag‘in bu…
Bu so‘zni eshitishi bilanoq Samandar akaning ko‘zlari chaqchayib ketdi:
— To‘g‘rimi, eshonnikidanmi, to‘g‘rimi? Eshon nega o‘zimga mazmun qilmadilar ekan?
— Endi katta odam, men sovchilarga hali qizim yosh, endi 17 ga chiqdi, dedim. Shunday deb javob bera qolaymi?
Bu vaqt kimdir, tashqaridan bir xotin tovushi eshitildi:—Qumribush, qo‘noqlar turishdilar!—Qumribush o‘rnidan turdi, eriga bir nima degandek qaradi.
Samandarboy bir yosh qizini, bir eshonni, boyagi nazr-niyoz masalasini, eng so‘ng kimsan hazrat eshonning kuyovliklarini o‘ylab turdi-da:
— «Bitta qizimiz bo‘lsa, hazrat eshonimizg‘a tutdik, sadag‘alari ketsun!» degil!— dedi.
Qumribush kutilmagan bu gapdan oqardi, ko‘kardi, suvratdek qotib devorga suyalib qoldi…

III

Sharofatxon Samandar akaning bitta-yu bitta qizi edi. Bu qiz shu tegraning ko‘rklilikda, chevarlikda, sho‘xlik va o‘ynoqilikda bitta-yu bittasi edi. Mahalla-ko‘yning o‘spurunlaridan ikkita-uchtasi bir yerga yig‘il-salar, topg‘on-tutg‘onlari shul Sharofatxon masalasi bo‘lur. «Bu qiz qaysi xudo yarlaqag‘onniki bo‘lur ekan? Kimning uyini obod qilar ekan?» deb bosh og‘ritarlar edi.
Sharofatxonning eshonga berilish xabari chiqqondan so‘ng, butun mahalla-ko‘y yana bir necha kun shuning dovrig‘ini qilishdilar.
Ko‘chada qator-qator aravalar chopishib, bir-birlaridan o‘zishadirlar.
O‘n-o‘n besh aravaga to‘lg‘on xotinlarning tartibsiz «yor-yor»lari dunyoni buzib, ko‘kni ko‘tarib borar edi.
Sandiq, ko‘rpa, gilam, tugun va boshqa narsalar yuklagan va yuklar ustiga yana bitta-ikkita kampir o‘tqizgan aravakashlar ilgarigilardek bir-birlari bilan basma-baslashib chopishar edilar.
Shu guldir-sholdir, shovqin-suron, qiy-chuv bilan ketayotqon ko‘ch eng so‘ng eshonning eshigiga yaqinlashdi. Ko‘chaning o‘rtasig‘a gurullatib yoqilg‘on, alangasi osmong‘a chiqqon o‘tning tegrasiga to‘plang‘on bir to‘p erkaklar tovushlarining boricha «yor-yor»ni cho‘zg‘on; ularning berigi biqinida boshiga paranji yoping‘on, chopon tashlag‘on, ro‘mol tutg‘on xotinlar, kelinlar, qizchalar… o‘z oldilarig‘a katta to‘p bo‘lib, ular ham «yor-yor»ni qo‘yib yuborg‘on edilar.

Taxta-taxta ko‘puruk taxting bo‘lsin, yor-yor,
Payg‘ambarning qizidek baxting bo‘lsin, yor-yor!
Uzun-uzun arg‘amchi halunchakka yor-yor,
Chakan ko‘nglak yarashar kelinchakka yor-yor.

O‘tning tegrasiga to‘plang‘on er-xotin barchasi birdan: «Kelin keldi, kelin keldi!» deb yuborishdilar. Bir necha yigit quchoq-quchoq g‘o‘zapoya olib chiqib, o‘tning o‘rtasig‘a tashladilar, o‘t yana kuchaydi, yana alanga berdi.
Har kim pitirlab qimirlab qoldi. Bolalar qiz kelayotg‘on tomong‘a qarab chopishib ketdilar.
Shovqin, to‘polon orasida aravalar yetdilar. Xalq orasida:
— Ana kelin, ana qiz tushgan arava!—degan gaplar boshlandi.
Aravakash kelinli aravani «namoyishkorona» bir suratda o‘tning o‘rtasidan otni qamchilag‘oncha olib o‘tib, eshikka yaqin bir yerda to‘xtadi.
— Kuyov pochcha, kuyov pochcha! Taqsirim qanilar? Qoch, qoch,— degan tovushlar ko‘tarildi.
Bir vaqt oppoq soqolli, qari, bo‘shashg‘on bir chol (kuyov to‘ra) ustiga zarbob to‘n kiyib, katta o‘rama bel-boq bog‘lag‘oni holda birmuncha oqsoqol muridlari o‘rtasida sekingina sudralib aravaga yaqinlashdi. Yana xalq o‘rtasida:
— Ko‘taring-a, kuyov pochcha, ko‘taring-a!
— O‘zingizni tetik tuting, taqsir!
— Ha, taqsir, ko‘taring!
Chol titrak qo‘llarini aravaga uzatib, qizni ko‘tardi va bir-ikki odum bosg‘ondan so‘ng yerga qo‘ydi.
Yana xalq chuvirlashib ketdi:
— Barakalla, taqsir, barakalla!
— Bo‘sh kelmadilar taqsirim!
— Hali bellari baquvvat ekan taqsirimning!
Bu shovqin, qiy-chuv, to‘polon yarim kechaga borib to‘xtadi. Haligi tomosha o‘rni bo‘lg‘on ko‘chada kishilar arib, qop-qorong‘i, jimjit bir go‘ristonga aylandi.

IV

Bu vaqt eshonning eshigidan ikki yosh yigit chiqdilar.
— Ho‘x-ho‘, ko‘cha juda qorong‘i-ku!
— Shuni aytgil-a, osmonda dorig‘a ham bitta yulduz topilmaydur!
— Yuraber. Bu kecha xuddi eshonbobongning ko‘nglidek bo‘libdir.
— To‘g‘ri-ya, men qizg‘a achinaman, boyaqish kelib-kelib kimniki bo‘ldi-ya!..
— Nimasini aytasan, otasining uyi kuysun, odam emas ekan!
— Soqolini oppoq tutadek hilib, nevarasidek bir qizni aravadan olishini qara, kishi chidamas ekan. Shuni bir narsaga o‘xshatg‘um keldi-yu, o‘xshata olmadim-da!
Shu choq bir burchakda ko‘cha poylab yotg‘on Mamat qorovul yig‘lag‘onday qilib hushtagini chalib oldi-da:
— Nimasini aytasiz, yigitlar, dunyo o‘zi shunday teskari dunyo ekan… Lolaning ustiga qor yog‘di!..— dedi.
Yigitlar javob bermadilar va qorong‘iliq quchog‘ig‘a kirib yo‘q bo‘ldilar…$kitap$, 950) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 1, $kitap$Novvoy qiz$kitap$, $kitap$I

Qilg‘ilik qilinib, bechora qizning qizligi olinib, bo‘lar ish bo‘lib bitgandan keyin, ikkalasi jimjit bo‘lib ikki tomonga cho‘zilishdilar. Uyning ichi, tashqari hovli, ko‘cha-ko‘y xuddi tong otishidan sal burung‘i vaqtlarday — chuqur, vazmin va tinch bir jimlikka botqon edi. Ba’zi-ba’zidagina pastak piromondan bir juft er-xotin musichalarning kukulashlari, qo‘shni hovlidan yosh bolalarning o‘yin ustidagi shovqunlari, ko‘cha tomondan yakka-yarim yigitlarning kuchsiz va g‘amli qo‘shiqlari eshitilib qo‘yardi. Darvoza eshikning tor bir yorig‘idan uy ichiga jindakkina yorug‘lik tushar va u ham yolg‘iz qizning so‘lg‘in yuzini yoritardi.
So‘fining shomg‘a aytgan azoni O‘lmasboyni qo‘zg‘otib yubordi. U sekingina turib, usti-boshini tuzatdi-da: «Qiz uxlagan bo‘lsa, uyg‘otib qo‘yayin!» deb uning boshiga keldi.
Qiz ko‘zi ochiq, ezilgan, behol… cho‘zilib, xayollanib yotardi. Oppoq oqargan yuzlarini sekingina O‘lmasboyga burdi. Xoin erkakning marhamatsiz ko‘zlari bilan aldangan qizning so‘nik ko‘zlari bir-biriga yo‘liqishdi. Erkak mag‘rur. Zaharli va sovuq bir kulish bilan kuldi. Qiz juda og‘ir bir jirkanish bilan yuzlarini burdi. Yana jim bo‘ldilar.
O‘lmasboy qizning yuzlariga mag‘rurlik nazari bilan yana bir oz qarab turg‘ach, sharpasiz qadam qo‘yib eshikli terazaga yaqinlashdi va uning bir qanotini sekingina ochdi. Uy ichi birdan yaraqlab ketdi. Qiz tezgina ochiq-sochiq yotgan yerlarini ko‘rpa bilan berkitdi-da, turib o‘tirdi. Shu choq eshikni ochqali borayotgan O‘lmasboy bilan qizning ko‘zlari yana uchrashgan edilar. Qizga orqasi bilan turg‘on O‘lmasboy yolg‘iz kallasinigina burib, haligi mag‘rur kulish bilan unga qaradi: qiz bu safar iztirob va qiynoq aralash bir yuz bilan to‘ppa-to‘g‘ri erkakning ko‘zlariga tikildi-da, bo‘shang bir ovoz bilan:
— Nima qilib qo‘ydingiz? — dedi.
Zaharli va mag‘rur kulishni yana bir oz kuchaytira turib O‘lmasboy ham bezbetlarcha javob qaytardi:
— Maza bo‘ldi, qo‘ya bering…
Qiz bu so‘zdan keyin juda chuqur jirkanish bilan yuzini burdi va titragan lablari orasidan mana shu ikki og‘iz so‘zni zo‘rg‘a chiqara oldi:
— Maza bo‘lmay o‘lsin, ilohim!
O‘lmasboy qizning bu so‘zini bir noz va qizlarga xos istig‘no deb anglagan edi. Shuning uchun xursand bo‘lib bir kuldi-da, eshikka qarab yurdi. Holbuki, eshikning bir qanoti ochilgan vaqtda qizning ko‘zlaridan yirik donali ko‘z yoshlari qatorlashib tusha boshlag‘an edilar…
O‘lmasboy eshikning yonida turib, orqasiga ham qaramasdan:
— Turing, darrov usti-boshlarishizni tuzating. Xotinlar qovun saylidan kelishib qoladi. Mana men eshikka chiqib turaman! — dedi. Shu gapni aytib bo‘ldi-yu, oyog‘ini ostonaga qo‘ydi va tashqaridan turib eshikni ham yopdi.
Qiz kuyikib-kuyikib bir oz yig‘lagach, irg‘ib o‘rnidan turdi. Naridan-beri usti-boshlarini to‘g‘riladi. Asli o‘zi ham usti-boshlarini yechmagan, och bo‘rining changaliga ko‘chadan kslgan bo‘yicha tushib qolgan edi… Butun borlig‘ida to‘lib-toshgan iztirob va g‘azab, horg‘inlik va darmonsizlikni sezdirmas edi. Biri tokchada va biri yerda yotqon paranji-chimmatni tezgina qo‘lga oldi. Uydan yugurganicha chiqib ketmakchi bo‘lib o‘zini eshikka urdi. Eshik qulflanmag‘an edi. Darrov ochildi. Ochishi bilan eshikda O‘lmasboy ko‘rindi. Shu qadar tezlik va shoshilishliq bilan uydan otilib chiqayotgan qiz qandaydir bir kuchning ta’siri bilan yetgan joyida to‘xtadi va ko‘z ochib yumguncha paranjisini irg‘itib uyga kirib keldi. Uning ketidan dumma-dum O‘lmasboy ham kirgan edi. Ko‘zlari burung‘iday g‘ururli emas, mardlik aralash bir iztirob bilan juda «mo‘min va so‘fi» bo‘lib ko‘rinar edi.
— Ha, oyim qiz, yo‘l bo‘lsin? Jo‘nab yotibsizmi?
Qiz «oyim qiz» degan ikki og‘iz so‘zning bittadan ikkita nayza bo‘lib tanga botganini sezdi. U titradi, lablari yelga yo‘liqqan yaroqlarday dir-dir qaltiray boshladi. Ko‘ksi qisildi, dami og‘irlashdi, hansiradi. Shu holda bir oz bezgaklanib turgach, birdan baqirdi:
— Imonsiz!..
O‘lmasboy bemalol kulib turib dedi:
— Oyim, sizga nima bo‘ldi? Musulmon, kalimago‘y odamni imonsiz deysizmi? Nima gunoh qildik?
Qiz qaltirab turib tokchadan bir piyola oldi va titragan qo‘li bilan O‘lmasboyga qarab irg‘itdi. O‘lmasboy salgina bir tomonga sing‘ayish bilan piyolani yonidan o‘tkardi-da, bu safar baland g‘urur bilan bir qah-qaha otdi.
Dengiz shu qadar buyukligi bilan hamma vaqt qirg‘oqlardan yengiladi. Achchig‘i kelganda, g‘azabi qaynaganda zo‘r-zo‘r to‘lqinlar kichik-kichik mavjlarni qirg‘oqning tosh-metin gavdasiga qarab otadi. Qirg‘oq, yuqorilarga ko‘tarilib ketgan marmar qirg‘oq, koshki pinagini buzsa! Bechora to‘lqinlar, mavjlar sinib mayda-mayda bo‘lib, yana dengizning ko‘ksiga tushdi. Dengiz ularni yana silab-sipab boshini bir yerga qovushtirib, to‘plab, yana qirg‘oqqa otadi. Yana bo‘linish, yana parchalanish… Tuganmas olishish!
Qiz — dengiz O‘lmasboy — qirg‘oqning po‘lat taniga kichkina bir piyolani yolg‘iz bir daf’agina otdi. Shunda ham bu jonli qirg‘oq chap berdi-da, mo‘riga tegib parchalangan bechora piyola bo‘ldi. Shundan so‘ng qiz — dengiz o‘z ojizligini bildi va butun qahri va g‘azabini o‘z taniga singdirib olib, paranjisini boshiga tashladi-da, g‘izillab eshikka chiqdi.
Oh! Zindonga kirganlarning osonlikcha chiqishlari mumkinmi? Bo‘rining changaliga «omon» so‘zi aslida yozilganmi? Sher qo‘liga tushganni qo‘yib yuborish uchun yaratilganmi? Ajdar agar bor bo‘lsa, butun shuhratini marhamat orqasida chiqarganmi? Chuqur jarlar, yuksak qoyalar, vahimali uchurimlar… Odam bolasini yulib, ko‘tarib, yuksaklarga olib chiqmoq vazifasini ko‘radilarmi? Qilich o‘pish beradimi? Xanjar peshonangizdan silaydimi? Chayon nashtarga o‘xshash ignasi bilan chokingizni tikadimi? Yo‘q!..
Qiz uydan ikki-uch qadam jilgan edi… Orqadan o‘sha burung‘i kuchli hirs bilan kelib yopishdi. Omonsiz bilaklar shu qadar «yaxshi» ishlar edikim, qiz bechoraga na baqirish, na chaqirish, na qimirlash va na silkinish uchun ozgina bir imkon qolmagan edi.
Boyagi uyda, boyagi joyda, boyagi erkak boyagiday bosdi….
Qovun saylidan keladiganlar — kelmas bo‘lganlar, tan va tan bo‘laklari kuchli erkakning istaklariga tugal bo‘yin egib ketgan edilar…
Bu safar qiz tez qo‘zg‘aldi. Darrov turdi, ust-boshini tuzatdi, paranjini qo‘lga oldi va shamol tezligi bilan uydan chiqdi.
Orqasidan O‘lmasboy g‘urur aralash qah-qaha bilan gapirib qoldi:
— Oyimtilla! Bekor ketayotirsiz! Bu kun xotinlar qovun saylidan kelmaydigan bo‘libdirlar. Qolsangiz tong otguncha bazm qilar edik. Maza bo‘lar edi…
Qiz ko‘cha eshikka yetganda ichkaridan O‘lmasboyning baqirg‘oni eshitildi:
— Novvoy qiz! Non to‘la savating qolibdir!

II

Yarim so‘mga yetar-etmas pul bilan qiz bechora uyiga kelgan vaqtida onasi — kampir o‘lim to‘shagida yotgan edi. Oftobda qatiq ichishgan qarindoshlaridan bir kampir uch-to‘rt kundan beri kasalga qaraydi. Kasal bu kun xo‘rdasini ham ichmagan, uni qizga qoldirgandir. Bo‘lmasa, qiz balki issiqsiz qolardi…
O‘lim oldidagi onaning bosh tomonida o‘tirib, quruq suvdan qaynatilgan bemaza xo‘rdani ichayotgan, shu kampirdan boshqa bu dunyoda hech kimsasi bo‘lmagan bechora qiz o‘ylaydi:
«O… bechora onam! O‘lim oldida ham o‘z nasibasini menga beradi. Oh! Mundan keyin kimning nasibasi bilan to‘yaman!..»
O‘y mundan nari o‘tgach, oysiz tunlarday borgan sari qorayadi. Ko‘chalarda sudralib, har bir yo‘liqqanga sotilib, «sevgan»dan o‘pish, «sevmagan»dan qo‘pol bir turtki yeb yashash ko‘z oldig‘a keladi.
So‘fi odamlarni «falloh» (qutulish)ga chaqirgan vaqtida kampir ham… uzildi. Endi qiz bechora hali qanotini rostlamay turib onasini va uyasini yo‘qotib qo‘ygan qushday bo‘lgan edi…
Ona o‘ldi.
Hech kim bilmasdan, sezmasdan ko‘mildi…
Kampirning hech kimi yo‘q edi. Lekin kampirning «har kimi» bo‘lganda ham uning ko‘nini ham bilmagan edi. U onasini o‘zining alamli ko‘nglida allaqachon… allaqachon ko‘mgan edi.
Keng yurt…
Ko‘p xalq…
Kampirning o‘lgani, ko‘milgani bir mahallaga ham bilinmagani bilan, qizning «allakim» bilan o‘ynashib yurgani hammaga bilingan, butun shaharga dovruq bo‘lgan edi.
Axir, qiz hech kim bilan o‘ynashgani yo‘q-ku! Uni: «Uyimda xatmi hojam bor, noningni tugal olaman, yur mening bilan birga», deb olib ketib, kuch bilan bosgan O‘lmasboy edi-ku! Qiz besh-olti yil uyida non yopib sotib, birgina onasini boqqani holda, hech kimga qiyshanglab gapirmagan edi-ku! Qizda qilcha ham gunoh yo‘q-ku!.. Lekin bu haqiqatni O‘lmasboyning uyidagi devor va terazalar bilan o‘sha yerda qolgan non savatidan boshqa kim biladi? Kim? Hech kim! U jonsiz narsalardan un chiqmasa, ovoz eshitilmasa, tovush kelmasa, nima qilaylik? Nima?..
Oradan rosa ikki yil o‘tmadi — bechora qiz ikki erga tegib chiqdi. Burunroq uning yoshlig‘i, husni, tozalig‘i, bir oz umidi bor edi, endi u narsalardan hech biri qolmadi. So‘nggi eridan chiqqan vaqtida ustida bir qator eski kiyimi, boshida «xudo urgan» bir paranji-chimmati qolib edi. Undan ikki-uch oy o‘tgach, paranji-chimmat ham tashlandi. Endi eski, yirtiq bir qator kiyim, ezilgan yurak, charchagan gavda, gangigan esgina qoldi…

III

Sud.
Ibratli sud.
Kichkina masjidning keng sahni odam bilan liq to‘lgan. Bizning kichkina «tarzan»larimiz — yosh bolalar, tegrasidag‘i daraxtlarning shoxlariga chug‘irchiqday yopishib olg‘onlar. Minglarcha xalq to‘plangan yerda — pastda shovqin kam, yuzcha «o‘zbek tarzanlari» to‘plangan joyda — yuqorida daraxt shoxlarida katta shovqin:
— Ahmad, qayerdasan?
— O… Yo‘lchi! Yo‘lchi hov! Yo‘lchi!!! Bormisan?
— Ergash! Bu yoqqa kel! Men bu yoqdaman!
— To‘xta, tush deyman! Tush! Bo‘lmasa, tepib yuboraman. Ayblanuvchi qassob O‘lmasboy Abduqodir o‘g‘li, qishloqdan non olib kelgan bir qizning nomusini buzish bilan ayblanadi.
Sud tinch o‘tayotibdir.
So‘roqlar tugadi.
Shohidlar ham bir-bir o‘tdilar.
Ayblanuvchilar gapirdilar…
Oqlanuvchilar vaysadilar…
Allakimlar isbot qildi…
Allakimlar tondilar…
Aybdor so‘z oldi. Tondi, gapirdi, gapirdi, o‘zini okladi…
Uning so‘zi tugayozganda paranjisiz «papka» ko‘targan yosh bir xotin to‘g‘ri sud hay’ati yoniga keldi. U bezgakday titrardi.
Sud kishilari, oqlag‘uvchi, qoralag‘uvchi, shohid, tomoshachi… hamma, hamma unga tikildi. U bir oz hushsiz qarab turg‘ach:
— Menga so‘z!.. — deb baqirdi. Xalq qoralag‘uvchisi uqtirdi:
— Bu kishi xotinlar sho‘basining raisasi! Masala bir xotinning nomusi ustida bo‘lgani uchun munga so‘z berilsin!
U gapini tugatmasdan turib xotin baqirdi:
— So‘z!.. So‘z!..
Berdilar.
Yaqinga keldi. Hamma jim qoldi. Masjidning keng sahni to‘ldi, balki ko‘mildi…
Vaqt o‘tadi…
Hamma kutadi.
Xotin jim…
Hammani iztirob bosadi.
Bechora xotin qaltiraydi. «To‘xta parpirak»ning shoxidagi pachgiday qaltiraydi…
Boshladi. Birdan qattiq boshladi.
— Men novvoy qiz edim… Besh yildan beri non yopib, o‘zim sotib qari onamni boqar edim… Bir kun… Bir kun…
U yog‘ini ayta olmadi. Nafasi og‘ziga tiqildi, bo‘g‘ildi, badtar qaltiradi. So‘ngra birdan yovvoyi bir «dod» chiqarib yiqildi.
Pastdan ham bir xunuk «dod» chiqdi. Unda aybdor ham yiqildi. Ikkovini suyab olib ketdilar. Sud buzildi.
Yana sud bo‘lganda…
Dengiz — qiz qullarday jim turib so‘zladi.
Qirg‘oq — O‘lmas tog‘larday tinch turib tingladi.
Qirg‘oq ag‘darildi.
Tog‘ yiqildi.
Dengiz mavjlari va to‘lqinlari quchog‘iga olib, ularni qirg‘oqlardan saqlash: qo‘riqlash qayg‘isiga botdi.$kitap$, 962) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 2, $kitap$Do‘xtur Muhammadiyor$kitap$, $kitap$Turkistonning qorong‘u bir go‘shasida… nomlik bir uyezdni shaharda Hoji Ahmad ismli 60 yashar bir kambag‘algina sartarosh hoji bor edi. Aning xotuni chaxo‘tka (sil) kasaliga mubtalo bo‘lub, to‘quz oy qadar xastalik to‘shagida yotgandan so‘ngra vafot bo‘lg‘on edi. Ul xotundan Muhammadiyor isminda bir o‘g‘il tug‘ilgan edi. Hoji Ahmad o‘z shahrida «Hoji sartarosh» deb mashhur edi. Aning hojilig‘ining bosh sababi 15 yashar ekan vaqtida otasi ila hajga borgan edi. Otasi hajda vafot topkandan so‘ngra «yolg‘uz o‘zi Misr, Istambul, Fas-Marokash, Bulujiston, Bag‘dod, Eron va Afg‘oniston taraflarni va ichki Rusiyani o‘n yil qadar sayohat qilub qaytkan edi. Sayohatdan qilg‘on foydasi forscha, arabcha, ruscha va inglizcha tillarda suylamakg‘a qodir bo‘ldi. Ammo o‘zining nodonligi sabab bo‘lub sayohatda ko‘b mashaqqatlar ko‘rganligidan o‘g‘li Muhammadiyor o‘quv yoshiga yetar-etmas butun kuch va quvvati ila ani o‘quturg‘a harakat qildi. Muhammadiyor o‘n yoshiga yetkanda ichkari Rusiyadan Ufa madrasai Oliyasini biturgan bi
r muallim kelub qoldi. Bu shaharda bir-ikki hafta turgach, xalq og‘zidan gazet o‘qiydirgan va «etmish ikki tilni biladirgan» hoji sartaroshning shuhratini eshitub, ko‘rushmoq uchun Hoji Ahmadning sartaroshlik do‘koniga keldi. Muhammadiyor ham shunda o‘turgan edi. Otasining ishorati ila o‘rnidan turub kamoli ta’zim ila ko‘rushdi. Hoji Ahmad ila muallim afandi uzoq so‘ylashub o‘turdilar. So‘z orasida muallim afandiga Hoji Ahmad:
— Menim bisotimda shul birgina o‘g‘lim bor. Buni zamona iqtizosincha* o‘qutmoqni xohlayman. Agar qabul qilsangiz shunda, bizim havlimizda turub shunga yaxshigina milliy tarbiya bersangiz, so‘ngra hukumat maktablarida o‘qutsam, — deydi.
Muallim biroz fikr qilub turgach, o‘qutmakni qabul qildi. Hoji Ahmad do‘konini yopub, muallimni havlisiga olub keldi. Muallimda yosh Muhammadiyor kamoli shavq-zavq ila o‘qumakda edi va bo‘sh vaqtlarini ham — o‘qumagan bolalar kabi choyxona, bazm va fahshxonalarda yurmay — bir rus ofitserining taxti «rayosati»da tarbiyai badani o‘yinlari ijro qilmakda va foydali kitoblar mutolaasi ila o‘tkarmakda edi. Bu tariqada bir yil g‘ayrat ila o‘qudi. Bu muddatda butun ahkomi islom, tarix va jug‘rofiyolarni mukammal bildi. Bir yildan so‘ng Hoji Ahmad sevikli o‘g‘lini hukumat maktablariga bermakchi bo‘ldi. Oh… faqat pul yo‘q edi! Shu pulsizliki juda ezmakda va bechora bolani allaqancha fazl va kamolot, ilm va urfondan quruq va mahrum qo‘ymoqda edi!
Nochor muallim afandisi ila barobar yordam qilmaklarini o‘tunmak uchun shahar mo‘tabaroni huzurlariga bordilar. Ba’zi boylar muallimning qiyofasini ko‘rgan hamon eshigidan kirg‘uzmasdan haydamakda va ba’zilari qabul qilmakda edi, ba’zi birlari esa, Muhammadiyorning chiroylikligiga qiziqub birmuncha oylik ila o‘ziga mirzalik va mahramlikg‘a so‘ramakda edi. Faqat bizim Hoji Ahmad bularning qiladirgan kirdikorlaridan xabardor bo‘lgani uchun sevikli o‘g‘lini bermas edi. Bechora Hoji Ahmad boylardan yordam umid qilmakni tashlab, boshqa yo‘llar izlamakda edi. Bu vaqtda shaharda katta to‘ylar bo‘lmakda, qimorbozlar, mastlar bir-birlarin pichoqlashub, inson qonlari «jaholat!! jaholat!!!» deb oqmakda edi!.. Birdan-bir bo‘lgan shogirdlarga yordam jamiyati aqchasizlikdan to‘qtagan edi!
Bu orada muallim afandi ketmoqchi bo‘lub hozirlandi. Kech soat 9 larda Hoji Ahmad o‘g‘li ila birgalashub muallim afandini kuzatmak uchun vagzalga chiqdilar. Kuzatub qaytub yotkanda bir joyda qimorbozlar pul talashub mushlashmakda ekan. Hoji Ahmad kelub nasihat qilub ayira boshlagandan so‘ng, birisi kelub Hoji Ahmadni bo‘g‘ub o‘ldurdi va Muhammadiyorni yarador qildi. Hoji Ahmad o‘lur vaqtida Muhammadiyorga qarab:
— O‘g‘lim!.. Meros sen… ga… o‘lturgan… joy… Vasiyatim… o‘qu… o‘… qu… o‘qu… o‘qu… Men… r-r-r… zomen, — deb jon taslim qildi.
Muhammadiyor o‘lduruvchilarning bir-ikkisin tanub, har nima qilub bo‘lsa ham o‘ch olmoqni qasd qilub ko‘rdi. Lekin otasini o‘lduruvchilar bular bo‘lmay, balki jaholat ekanligini o‘ylab tinchgina otasini ko‘mdi. Va o‘zi jaholat ila chindan olishmoqga qaror qildi. Jaholat ila olishmoqning quroli, asbobini esa otasi aytub ketkan edi. Ya’ni, jaholatga qarshu to‘p, miltiq, toponcha, xanjar, o‘q-doru yolg‘uz — o‘quv, o‘quv, o‘quv edi!!!
Bir tarafdan otasining vahshiyona bir suratda o‘ldirilg‘onligini va bir tarafdan ilm va ma’rifat ila dunyoga nom chiqarg‘on vatani Turkistonning jaholat daryosida sevina-sevina suzganini ko‘rgan Muhammadiyor xafachilikdan sil(chaxo‘tka) kasaliga yo‘luqdi. Tamom sil bo‘lub yetmasa ham, sillik asari yuzinda zohir bo‘la boshladi. Bu orada shaharda bir katta o‘t chiqub, musulmon mahallalarindan 6-7 mahalla kuyub, musulmonlar sohiblari ko‘chalarda och-yalang‘och qoldilar. O‘rtada bir armani mag‘azini kuygan bo‘lsa ham, armani mag‘azinini istraxavayt* etdirilganlikdan zarar oz edi. Oh… bizning musulmonlar-chi? Bizning musulmonlar istraxavaytning nimaligin bilmaydurlar edi. Bilganlari harom, deb qildirmagan edilar… Bu hollarni ko‘rganda odam qandog‘ chidab turolsun? Qaysi vijdon bunga tahmil* qilsun? Bechora Muhammadiyor bu hollarni ko‘rub kasali yana ziyodalanmakka boshladi. Shaharning yangi shahar qismida «Ibrat» nomli teatruda «Ichkulik va aning vahim natijalari» nom ibratli bir kartina* ko‘rsatilur edi. Har
qancha holini bilsa ham chiday olmadi. Bu badbaxt ichkulik natijasini ko‘rmak uchun oshiqub kechni kutdi…
Nihoyat, oqshom namozidan so‘ngra piyoda «Ibrat» teatriga qarab yurdi. Teatr ichkarisinda «Ichkilik va aning vahim natijalari»ni ko‘rsatub yarmiga yetkanda, teatru bog‘ida bir toponcha ovozi chiqdi… Kartina to‘qtalib, hamma xalq tashqariga yugurdi. Bechora holsiz Muhammadiyor ham xalq orasida tashqariga chiqmoqda edi. Chiqdi. Qaysi ko‘z bilan ko‘rsun!.. Shaharning musulmon boylarindan ikkisining o‘g‘li teatru bog‘chasida mast holda qarta o‘ynab o‘lturub ozgina pulni talashub turub birisi toponchasin chiqarub birisiga otub yuborgan. Otuvchini ushlab, majruhni xastaxonaga yuborsalar ham, majruh yo‘lda jon bergan. Otuvchi ham teatru bog‘chasida bu holga hayron bo‘lub o‘z-o‘zin otgan…
Ikki musulmon jaholat sababli yosh-yosh bu dunyoga vido qildilar.
«Ichkilikning vahim natijalari» haqiqat bo‘lub ko‘rildi…
Bu hollarni ko‘rgan Muhammadiyor ham hushsizlikdan yiqildi. Muhammadiyorni politsa shahar xastaxonasiga olub bordi… Muhammadiyorning otasi yo‘q, onasi yo‘q, qavm-qarindoshi yo‘q… kim kelub holidan xabar olar?! Oh, yolg‘uzlik… oh, yetimlik…
Oh, bunlarga sabab bo‘lg‘on jaholat… Ket! Yo‘qol!.. O‘l!..
Bir oy qadar shahar xastaxonasida davolangandan so‘ngra Muhammadiyor yaxshi bo‘lgan erdi. Xastaxonadan chiqqan vaqtda do‘xturlar davolanmoq uchun Qofqoziyag‘acha borarg‘a ham shul taraflarda turub o‘qurg‘a tavsiya qildilar.
Muhammadiyor puli yo‘qligini kuch hol bilan do‘xturlarg‘a bayon qildi… Do‘xturlar biroz mushovaradan* so‘ng Muhammadiyorga bir xat berdilarki, bu xat bilan butun Qofqoziya xastaxonalarinda borub davolanub yotsa ham bir tiyin haq olinmas edi… Muhammadiyor xastaxonadan chiqub havlisiga keldi… Havlisida hech kim yo‘q: na ota bor, na ona bor… ne qo‘rqinch manzara!.. Havlini 6 oyga bir rusga 225 so‘mg‘a ijaraga qo‘yub, kech soat 7 da istansag‘a qarab yuruvdi, kelsa, po‘ezd ketgan…
Erta bilan soat 9 dagi po‘ezdga qoldi… Mahzun holda yana uyg‘a qaytub, o‘z xonasidagi rusda bir kechalik mehmon bo‘ldi…
Erta bilan soat 8 da istansag‘a chiqub, po‘ezdni kutub turdi. Nihoyat, XX asr madaniyati keldi ajdar kabi pishillab, har tarafga suv chochub… Muhammadiyorni vatanidan ayirmoqchi edi. Istansada bir g‘arib manzara ediki, Muhammadiyorning ko‘nglini buzmoqqa boshladi: bir musulmon xurjun yo‘qotgan! Biri boraturg‘on istansasin nomini bilmay, boshqa istansag‘a bilet olub qo‘yg‘on… va shunga o‘xshash dahshatli manzaralar oldida Muhammadiyor qotub qoldi. Nihoyat, ikkinchi zuvano‘k urilganda, chiqub uchinchi klasdan* joy topub o‘lturdi. Haligi qo‘rqinch manzaralar bunda andin ham ziyoda hukm surmoqda edi: bir musulmon birisi bilan urushub burni qonag‘on, bir musulmonni po‘ezd ma’murlari tutub olub uradirlar… Muhammadiyor chidayolmadi. Po‘ezdning tashqarisig‘a chiqub tikka turub istansani tomosha qila boshladi. Bir armani Qofqozning qorong‘u go‘shalarindan kelub, istansada do‘kon ochub, boy bo‘lub ikki o‘g‘lini hukumat maktablarida tarbiya qilmakda… Va yerli musulmonlar esa topkan pullarin to‘yg‘a, janozag‘a sa
rf qilub faqirlikda, xorlikda qolmoqda edilar. Yana ko‘ngli buzuldi, yana diqqatlik, oh… O‘yg‘a botdi. Bir vaqt uchunchi zuvano‘k ham uruldi. XX asrning otsiz arobasi yuraman deb bir qichqirub, ilgariga qarab harakat qila boshladi… Ya’ni Muhammadiyor muqaddas vatanidan ajrab yot ellarg‘a borub, yot bir maishatg‘a* qarab yurar edi. Uchinchi (klas — red.) po‘ezdning ichiga kirub biroz ul taraf-bul tarafg‘a aylanub yurdi. Boshi tamom Turkiston haqinda fikrlar, o‘ylar ila to‘lgan edi… Birozdan bir ovoz keldi:
— Muxamed’-yar’!
Qaradi. O‘ziga tarbiyai badaniya ta’lim bergan rus ofitseri Pyotr edi. Muhammadiyor borub ko‘rushdi va ofitserga:
— Qayg‘a borasiz? — dedi.
Ofitser:
— Men bir askariy ish bilan ikkinchi istansag‘a tushaman. Siz qayda borasiz? — deb savol qildi. Muhammadiyor biroz o‘ylab turgandan so‘ng:
— G‘urbatga!
— Nima uchun?
— O‘qumak… o‘qumak… o‘qumak uchun, — dedi.
Muhammadiyorga «Otangiz salomatmi?» deb ofitser bir savol berishig‘a qarshu, u ko‘zlaridan yosh oqizub:
— O‘ldi… — deb javob berdi.
Bu so‘zni eshitgach ofitser ham ko‘zlaridan marhamatli yoshlarini oquzdi. Muhammadiyor ofitserdan bir durbin so‘rab olub balqo‘ng‘a* chiqdi. Vatanning tuprog‘i ustina suvlarin chochub, atroflarda o‘turgan yerli musulmonlarning diqqatin jalb qilub yurmakda edi. Muhammadiyor durbin ila uzoqdagi tog‘larga qarab turub, ko‘z yoshlarini oquzub tog‘larga va o‘zining orqasida qolg‘on vataniga xitob qilub:
— Ey, Chingiz va Temur askarlarini ko‘rgan qop-qora tog‘lar! Ey, vatanim Turkistonning eski davrini ko‘rgan tog‘ bobolar!
Chin ayting! Bu yigirmanchi asr madaniyatini ham ko‘rub turubsiz! O‘n kunlik yo‘lni o‘n soat qilg‘on bu yigirmanchi asr madaniyatining ayg‘irini ko‘rub vatandoshlarim nimaga og‘izlarin ochub qoladilar? Nimaga bu madaniyatga kirmakka o‘zlari harakat qilmaydilar? Qachongacha ikki g‘ildirakli, ko‘chalarda sig‘maydirgan arobalar?
Ey, vatandoshlarim! Qachong‘acha bu g‘aflat? Nimaga buncha xushyoqmassizlar? Axir sizlar ham odam-ku! Odamlardek harakat qilingizlar! Ko‘z oldingizga kelub turg‘on ilm va ma’rifat mevasidan foydalanmasdan nimaga og‘izlaringizni ochub qarab turasizlar? Nimaga bu ishlarga kirishmaysizlar? Uyqudan ko‘z ochinglar! Uyqudan ko‘z ochinglar! Urinunglar! Ilm, ma’rifat va hunar izlanglar! Vaqt yetdi, balki o‘tdi! — der edi.
Kech soat 7 da ofitser ila Muhammadiyor vidolashdi va o‘zining joyiga kirub uyquga ketdi.
Bir necha kundan so‘ngra Muhammadiyor o‘zini Bokuning katta istansasida ko‘rdi. Qo‘lida tugun va boshqa narsalari bo‘lmaganligidan tezlik ila po‘ezddan tushub, bir arobag‘a o‘lturub shahar ichiga qarab yurdi. Musulmon milio‘nerlari, musulmon boylari, necha turli jamiyatlari, boylarning xayriyat yo‘liga milio‘nlab ionalari ila mashhur Boku shahri Muhammadiyorg‘a ajib tuyulur edi. Bokuning birinchi gazitalaridan bo‘lg‘on va butun islom shaharlariga ketadirgan kundalik (o‘n sahifa) «Qofqoz» nomli gazita idorasiga kirdi. Mudiri ila ko‘rishdi. Mudirga hamma ahvolni ochiq tushundirdi, u chorasiga kirishurman, deb javob berdi. Muhammadiyor shaharni kezmak uchun idoradan chiqdi. Kech bir milio‘ner tarafidan sharq usuli me’moriysida bino qiling‘on «Bahri Hazar» nomli no‘mirda qo‘ndi. Erta birlan mashhur bir kitobxonadan bir no‘mir «Qofqoz» gazitasin oldi. Bosh tarafida shul e’lonni ko‘rdi:
E’LON

Jamiyati xayriya islomiya tarafidan qo‘shnimiz bo‘lg‘on Turkistondan ilm izlab kelguchi 14 yoshlik Muhammadiyor ismli bir dindoshimizni hukumat maktablariga berib, jamiyati xayriya hisobiga o‘qutmoqchimiz. Shul to‘g‘rida bu kun kech soat yetti yarimda «Jamiyati xayriya»da majlis bo‘ladur. Muhtaram a’zolarning mazkur vaqtda kech qolmasdan hozir bo‘lmaklari kerakdir. Muhammadiyor afandi ham hozir bo‘lsunlar!
Ehtirom ila jamiyat mudiri…
Kech soat yetti yarimda biroz a’zolar maslahat qilg‘onlaridan keyin Muhammadiyorni oliy tahsiligacha jamiyat o‘z hisobiga o‘qutmoqg‘a qaror berdi. O‘qushni tamom qilg‘ondan keyin ikki yilg‘acha Boku va atrof qishloqlarda lektsiya o‘qumak shart qilindi. Emdi Muhammadiyor baxtiyor o‘lmish va baxt qushini qo‘liga qo‘ndirmish edi.
Buncha tortkan mashaqqatlarining mevasin bundan keyin yeyajak edi.
Vatan va millatina moli va joni ila xizmat qilajak edi…
O‘z vatanidan va o‘z vatandoshlaridan yordam ko‘rmagan Muhammadiyor Boku yoshlarining himmatlari ila umidiga yetushdi. Ya’ni, shahar maktabiga doxil o‘ldi. Demak, eng muqaddas amaliga yetdi. Endi oz bo‘lsa ham o‘zini xor qilg‘on vatan va vatandoshlarig‘a xizmat qilajak edi. Muhammadiyor qayda bo‘lsa ham o‘z vatanini, o‘z yurtini va o‘z joyini tushunar va yig‘lar edi. Bir kun kech, asr vaqtida shahar bog‘chasiga kirub, iskamiyada o‘lturub gazita ko‘rar edi… bir yeriga ko‘zi tushdi. Ko‘rdiki:
«TURKISTONDA BIRINCHI MARTABA TEATR»

O‘qub bitirdi-da, shodlig‘idan qayda o‘turganini unutub sakrarga boshladi… Shul vaqtda yoniga Boku yosh muharrirlarindan* bir do‘sti kelub o‘ltirdi. Muhammadiyorning sakraganini ko‘rub hayron bo‘ldi, etagindan tortub iskamiyaga o‘lturg‘uzub:
— Muhammadiyor afandi! Nima bor bu qadar sevinch? — dedi.
Muhammadiyor yolg‘uz:
— Turkistonda birinchi m…m…m…m…artaba tia…t…t…t…tr, — dedi-da, fikrg‘a toldi. Bokuli muharrir biroz o‘turub, turub ketdi. Muhammadiyor bir vaqtda turub qarasa, kech soat 12 bo‘lubdur. Bog‘chada hech kim qolmog‘on. Muhammadiyor turub bog‘chadan chiqdi. Imtihon vaqti yaqin bo‘ldig‘idan Muhammadiyor kecha va kunduz harakat bilan chalishmakda edi. Nihoyat, imtihon bo‘lub o‘tdi. Muhammadiyor birinchi bo‘lub o‘tdi. Muhammadiyor birinchi bo‘lub imtihon berub chiqdi. Muhammadiyor kecha-kunduz tinmay harakat qilg‘onlikdan yengil bir xastalik arz bo‘la boshladi. Tabiblar tavsiyasi ila Borjo‘m suvlariga borub bir oy qadar davolanub, tuzalub qaytdi. Yana shul Boku jamiyati xayriyasining yordami ila Muhammadiyor Boku gimnaziyasiga kirdi. Muhammadiyor gimnaziyag‘a kirgandan keyin gimnaziya darslarig‘a shul qadar muhabbat qo‘ydiki, bayram kunlarida ham chiqmas edi. Soat o‘tdi, kun o‘tdi, yil o‘tdi… Muhammadiyorning gimnaziyadan ham chiqar vaqti yetdi. Nihoyat, imtihon ham bo‘lub o‘tdi. Gimnaziya imtihonida
ham Muhammadiyor birinchi chiqub oltun medal oldi. Yana Jamiyati xayriya yordami va Boku boylarining himmatlari ila Petro‘g‘rad dorilfununining tib sho‘basiga kirdi. Muhammadiyor dorilfunung‘a kirgandan so‘ng ikkinchi yili vatani Turkistonning madrasa shogirdlari hayotindan olub «Umrlik shogirdlar»1 nomli bir ro‘mon yozdi. Ro‘moni 12 juz’* bo‘lub, Turkistonda hanuz mundog‘ milliy maishatdan olingan katta ro‘mon chiqmag‘on edi. Hattoki bu ro‘mon Petro‘g‘radda muntashir* rus jurnallaridan birisida ruscha tarjima etulub bosildi. Bu ro‘mon shunday mohirona yozilg‘on ediki, madrasada qirq-ellik yil turganda ham mundog‘ yaxshi va shogirdlarning madrasada o‘qumay samovarlarda davr surg‘onliklarini yozmoq mumkin emas edi. Dorilfununni tamom qilub chiqishig‘a bir yil qolg‘onda poytaxt, chunonchi, Maskav va Petro‘g‘raddag‘i turkistonli maskavchi boylar hayotidan olub «Poytaxt mehmonlari» nomli bir teatru kitobi yozdi. Bu kitobda ilmsiz boylarning poytaxt no‘mirlarinda til bilmay, ilm bilmay va ajnabiylar tarafindan o‘
zlarig‘a qiling‘on haqoratlar g‘oyat mohirona suratda ko‘rsatilmish edi. Bu kitobni ham Muhammadiyor o‘zi ruscha tarjima qilub nashr qildi. Petro‘g‘rad teatrularindan birisida ba’zi bir istudent rafiqlari ila o‘zining maishatini ta’min qilmoq uchun sahnaga qo‘yub, kitobda eng birinchi bo‘lg‘on xo‘jayin ro‘lini Muhammadiyor o‘zi olub, ko‘b olqishlarg‘a muzohir bo‘ldi. Bir teatrdan rasxo‘ddan tashqari o‘z maishatig‘a sof foyda bo‘lub 3000 so‘m qadar qoldi… Nihoyat, imtihon vaqti yetub, Petro‘g‘rad dorilfununining tib shu’basidan birinchi bo‘lub imtihon berub, do‘qturlikka shahodatnoma oldi… Yana vatanig‘a qaytmadi. Bokudagi himmatli boy va o‘zining teatrdan oldig‘i pullari ila bu turkistonli shogird Shveytsariya (Isveychara) dorilfununlarig‘a tajriba uchun yugurdi. Petro‘g‘rad vag‘zalinda kechki po‘ezddan butun maktab orqadoshlari Muhammadiyorni uzatmaqdalar edi. Bir turkistonli kambag‘al bola harakat va g‘ayrat orqasinda Rusiya ulug‘ maktablarin bitirub Ovruponing eng olg‘a ketgan mamlakatlaridan Isveycha
rag‘a o‘qumoqqa ketadur…
Mana g‘ayrat samarasi, mana g‘ayrat mevasi, mana harakat gullari… ibrat… ibrat… ibrat… Mana «Jamiyati xayriya» foydasi, mana ittifoqlik samarasi, mana birlik mevasi…
Bizning Turkiston bolasi nihoyat «madaniyat yo‘rg‘asi» ila Isveycharaning poytaxtig‘a borub dorilfununning tib sho‘basina some’ yozildi. Bechora shogird 7 sana Isveycharada ochlik va to‘qlik bilan sabr va sabot ila turdi. Nihoyat, Isveycharadan ham qaytarg‘a yo‘lg‘a chiqub Italiyo — Turkiya — Rumoniyo— Bulg‘oriyo tuproqlari ila aylanub Odesga, Odesdan to‘g‘ri Toshkand va Toshkanddan Bokug‘a keldi. Boku vag‘zalinda butun Boku yosh ziyolilari Muhammadiyorni qarshi olub o‘zining ma’naviy otasinikig‘a olub tushushub, Muhammadiyorning sharafina 50-60 kishilik bir ziyofat berishdilar. Muhammadiyor Bokuda ochilg‘on Islom tib qursinda 3 yil muallimlik qilub, o‘z vatani Turkistonga qaytmoqchi bo‘ldi. U andagi ma’naviy otasindan ruxsat olub, jaholat daryosinda sevina-sevina suzmakda bo‘lgan vatani Turkistonga qaytub, qo‘ldan kelgan qadar xizmat qilmoqqa maslahat so‘radi. Ma’naviy ota ruxsat berub, kechki paraxo‘d iskalasida* Boku yosh ziyolilari uzatmoqdalar edi. Ma’naviy ota ustig‘a «Boku yodgori» yozilg‘on bir oltun
soatni Muhammadiyorga berub, andag‘i ziyolilarg‘a qarab bir qisqa nutq o‘qushini Muhammadiyordan tiladi. Muhammadiyor paraxo‘d ustidan turub ziyoli yoshlarg‘a xitob qilub, qisqacha bir nutq o‘qudi. Hozirdan Muhammadiyorni chuchuk ovozlari ila olqishlab, chechaklar irg‘itmoqqa boshladilar. Nihoyat, paraxo‘d hushtak berub, dengiz suvlarini to‘lg‘alandirub Turkistong‘a qarab yurdi…
Muhammadiyorning paraxo‘d ustida ziyolilarg‘a xitoban o‘qugan nutqi:
— Ey, ma’naviy akalarim! Ey, ma’naviy otalarim!..
Men bir faqir shogird edim, keng Turkistonning eng qorong‘u go‘shasindan ilm va ma’rifat istab shahringizg‘a keldim. Siz himmatlularning himmati millatparvaronalaringiz ila tahsilimni Rusiya dorilfununlaridan o‘tub, Ovrupo dorilfununlarig‘a qadar yetkuzdim. Ishta bu hammasi «Jamiyati xayriya» va «Nashri maorif» jamiyatlarining samarasidur. Men ham vatanimga bordigim ila qo‘llarimni shumorub jaholatda qolgan qardoshlaringizni uyg‘otmoq va turg‘uzmoqqa g‘ayrat qilamen. Ma’naviy shahrim bo‘lgan Boku va ma’naviy aka va otalarim bo‘lgan sizlarg‘a samimiy tashakkurlarimni arz edub, u jaholat daryosining ajdar va baliqlari bo‘lgan biz turkistonlilarning uyg‘onmoqimiz va yo‘l topmoqimizg‘a yordamlashmagingizni hammalaringizdan rijo etaman. — So‘zi shul yerga kelganda, paraxo‘d sekin-sekin qo‘zg‘almoqda edi. — Xayr yashangiz, sog‘ o‘lungiz otalarim, akalarim va suyuklu og‘alarim! — deb nutqini bitirdi.
«Madaniyat balig‘i» suvni o‘rtasindan yorub bir dohiyni va bir xodimni vatanig‘a sudrab olub ketar edi. Nihoyat, latif havoli bahor faslida daraxtlar chiqarg‘on barglar kabi ko‘m-ko‘k, millat dardida yo birorta nozanining ishqida va yo birorta xonimning changalida ezilub yuraklari qizil gul kabi to‘lganlarga eng birinchi tasalli beradirgan va onlarg‘a buyuk ruh va umid beradirgan to‘lqunli dengizdan vahshiy (yovvoyi) odam degan bir narsa yashagan yer yuzig‘a chiqdi. «Madaniyat yo‘rg‘asi»g‘a mindi. Qani haligi yumshoq latif havoli dengizlar va suvlar? Qani haligi dengiz suvlarin to‘lqunlatub yuradurg‘on shamollar? Qani 3 — 4 yil avval Isveycharada, Frantsiyada, Italiyoda, xususan, Alp tog‘larida ko‘rilgan latifliklar? Qani Alp tog‘lari ustida ishlab topgan pulig‘a va dunyosiga to‘y qilmay, uloq chopdirmay, bachcha o‘ynatmay, eshon-mullalarg‘a va qorni yo‘g‘onlarg‘a yaltiragan to‘nlar kiyguzmay suyuklu o‘g‘lini o‘qutgan va tarbiya qilgan Isveychara qishloqilari? Qani 7-8 qabatlik ziynatlik tog‘lar qadar xonalar?
Hozir onlar yo‘q! Oni o‘rnig‘a pastgina xashak va loydan yasalgan binolar va onlarda safil bir holda yashagan musulmonlar! Topganin bachcha, uloq va ichkulukka ham domla-eshon va boylarga shaldiratub to‘n va zarboblar bergan, boylar qo‘linda qul hukmida bo‘lub yurgan o‘zbeklar, qozoqlar, turkmanlar va hammasi musulmonlar…
Oh… Oh!.. Bu razolat va bu safolatni o‘z millatida, o‘z xalqida ko‘rub, taraqqiy va tamaddunlarni ko‘rmak, ko‘bni bilgan, ko‘bni ko‘rgan va hamma narsadan xabardor Muhammadiyorg‘a g‘oyat og‘ir tuyulur edi… Ba’zi vaqtlarda ko‘zindan yoshlar oqar edi. Oning ustiga vag‘o‘n ichinda pish-pish uxlagan va bilet yo‘qotub kando‘kturlardan tayoq yegan betartib yana musulmonlar edi. Ortuq Muhammadiyor sabr qilub tura olmadi. Po‘ezdning balqo‘nig‘a chiqub uzoqlarda ko‘rungan haybatlik qop-qora va ustlariga ko‘m-ko‘k maysalar o‘sub chiqqon tarixiy tog‘lar, ota-bobolarining davrlarinda onlarga buyuk-buyuk qal’alik hukmini olgan tog‘lar, tepaliklar, balandliklar, suvlar, o‘rmonlar, daraxtzorlar va qumzorlarni yaltiragan ko‘zlari ila tomosha qila boshladi. Chiroylik manzaralari — uzoq-uzoq, buyuk-buyuk, yashil-yashil va baland-baland tog‘lari Isveycharadan kam emas edi. Nahr-nahr oqub turg‘on suvlari va nima eksa shuni olsa bo‘ladurg‘on mahsuldor tuproqlari ila Amriqodan hech kamligi yo‘q edi. Ilmsiz boylari, johil oliml
ari, yolg‘on eshonlari va isrofning koni bo‘luvi ila hech bir narsag‘a o‘xshamas edi… Xitoylar ham bu daraja yalqov(xushyoqmas) emas edilar!..
«Xalq o‘z foydasin anglasa, milliy maktab va madrasalar ochsa, Ovrupo dorilfununlarig‘a bolalarin yuborsa, do‘qtur, advokat, muharrir va hunarmand, savdogarlar va muhandis (injener)lar chiqsa, bunlarning har biri o‘z vazifalarinda turub ishlarin tartibi ila yurguzsalar va xalqimizning foydasini kuzatsalar, naqadar oliy va naqadar go‘zal bo‘lur edi!» degan xayollar ko‘ngliga kelur edi. Faqat bunlarni bo‘lishig‘a ko‘zi yetmas edi. Chunki borgan sari orqaga qarab ketmakdamiz… taraqqiy asari hech ko‘rulmasdan bir taraqqiyg‘a ming tadanniy* tayyor turadir.
Yo‘q, yo‘q! Faqat Muhammadiyorga o‘xshagan ziyolilardan har shaharda bir-ikki chiqa boshlasa, vujudga chiqar edi, deyarga ham bo‘lur edi… Muhammadiyorning o‘z shahrig‘a kelguncha xo‘b shu fikrlar ila boshi aylandi…
O‘z shahrining istansasi ko‘runa boshladi. Nihoyat, istansag‘a ham kelub tushdi. Yurub-yurub yana o‘z vatani va o‘z joyiga keldi. Muhammadiyor ketgandan beri o‘z shahridan ham 5-10 ziyoli yoshlar yetushgan edilar. Muhammadiyorni onlar kutub oldilar. Arobag‘a o‘lturg‘uzub eski shaharga to‘g‘ri yura boshladilar. Shaharning ruslar turadirgan qisminda ajib darajada o‘zgarishlar: yangi-yangi no‘mirlar, bog‘lar, bog‘chalar, magazinlar, tiatrular, maktablar, «Metro‘po‘l», «Rosi», «Rusiya», «Maskva» no‘mirlari, yo‘llar tosh, ko‘chalar keng, elektrik fonarlar Isveycharaga o‘xshar edi!.. Faqat shaharning musulmonlar turadurgan qismi avval qanday bo‘lsa, yana shunday erdi! Yana xafalik. Muhammadiyor o‘z havlisining oldiga kelub tushdi. Hovlisining imoratlarini Ovrupo usulida solingan ko‘rdi. Ul imoratlarni soluvchi u* 125 so‘mg‘a 4 oyg‘a Muhammadiyordan ijaraga oluvchi rus ekan. Kirub Muhammadiyor rusga o‘zin tanitdi. Rus Muhammadiyorg‘a qarab:
— Sizdan men muni ijaraga 4 oyg‘a oldim. Olti oy o‘tdi — hech kim chiqmadi, bir yil o‘tdi — hech kim chiqmadi. Uchinchi yilda men ushbu imoratni soldim. 5-10 ming so‘m ketdi. Faqat bundan uch yil avval sarf qilgan pulimni imoratingizdan chiqarub oldim. Uch yildan berli uch ming so‘mdan 9 ming so‘m foyda qildum. Joyingizni tezlik ila bo‘shatub beraman, ham qo‘lingizg‘a 5 ming so‘m pul beraman, qolganini afu etasiz, — dedi.
Muhammadiyor:
— Agarda joyingiz bo‘lmasa o‘turub turung. Menga yolg‘uz shul joydan ikki adad xona bersangiz bo‘lur, — desa ham, rus:
— Menim boshqa yaxshi katta joyim bor, shunga ko‘chaman. Men sizga 9 ming so‘m qilgan foydamni bersam ham bo‘lur edi, ammo 4 ming so‘m orada ba’zi islohlariga ketdi, — dedi.
Muhammadiyor suyuna-suyuna rizo bo‘ldi. Ertasi kuni rus hovlisini bo‘shatub, 5 ming so‘m berub ketdi. Muhammadiyor keng joyda rohat-rohat tura boshladi. Ostidagi magazinlarni yana ijaraga qo‘yub, hukumatning ruxsati ila yuqori xonada bir xususiy shifoxona ochdi. Boylardan olub, hech narsasi yo‘q faqirlarni pulsiz davolay boshladi. Har kuni 40-50 so‘m do‘qturlikdan husuli* bor edi.
Qishloqning bir yeridan ikki tanob keladirgan bir bog‘cha olgan edi. Muhammadiyorning g‘ayrati ham xudo bergan baxti ila neft (yoqiladirgan yog‘) koni chiqdi. Hozir Muhammadiyorg‘a milio‘nlar ila ish ko‘rurga to‘g‘ri kelur edi. Bir tarafdan o‘z ishlarini yo‘lg‘a qo‘yub, ikkinchi tarafdan yonig‘a 5 — 10 miqdori ziyolilardan olub ruxsatli «Jamiyati xayriya» ochdi. «Jamiyati xayriya»ga o‘zi ko‘b oqcha berdi. Shaharda bir musulmon qirotxonasi ochildi. Uchinchi yili Muhammadiyor haftalik «Vatan» ismli bir rasmli jurnal ila «Xabar» ismli kundalik bir gazita nashr etarga boshladi. Muhammadiyor bir hunar maktabi ocharg‘a tashabbuslar qilsa ham, ko‘b monelar chiqub oni o‘rnig‘a yozlik muallimlar qursi ochilub, yoz vaqtida muallimlarga har xil ta’lim yo‘llari, tarbiya usullari haqinda o‘qutmoqlar va lektsiyalar boshlandi. Shundog‘ qilub kichkina bir shaharda maorifxonalari ko‘paymoqda va boshqa shaharlarga o‘rnak bo‘lmakda edi. Butun turk-totor jaridalarinda Muhammadiyorni ismi «do‘qtur xodimi millat Muhammadiyor» atalmakda edi…
1914$kitap$, 2206) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 3, $kitap$Oqposhshoning in’omi$kitap$, $kitap$(Kulgi hikoya)

Kech qolgan bozorchilardan bir to‘dasi otlariga sho‘x-sho‘x qamchi berib ko‘chadan o‘tgach, kamqatnov ko‘chaning ko‘pda uvalib yetmagan yirik changlari har tomonni bulutdek bosdi. Shundan keyingina masjid jilovxonasida* o‘lturganlar ko‘zlarini yumdilar. «Turkiston viloyati gazeti»ni* ularga o‘qib berayotgan Mulla Shamsiddin ham ko‘zini yumub gazet bilan betini to‘sdi.
– Ha, ivirsimay o‘lsin, qishloqi, – dedi u. – Nomozshom bo‘lganda bozordan qaytayotir…
– Kech qolgandan otga shoshilib qamchi berishini ko‘ring, – dedi yana bitta chol.
– Bitta-bitta yursa ham bir navi edi, hammasi baloday to‘dalashib yuradi tag‘in.
So‘fining shu so‘zlaridan keyin chang bir oz tarqala tushib, yana mirzaning gazet o‘qug‘an ovozi chiqdi.
Gazetning eng qiziq xabari Maskavdagi vistavka to‘g‘risida edi: u vistavkaga Sankt-Peterburg shahridan oqposhshoning o‘zlari kelar emish, vistavkada o‘z hunarini ko‘rsatgan har bir fuqarosiga shohona in’omlar berar emish.
Duradgor usta To‘xtash garanish* (pristuf) mahkamasining mirzasi bo‘lgan Mulla Shamsiddinga yuzlanib vistavkaga aralashuv to‘g‘risida maslahat so‘radi. Piyanista Shamsiddin negadir otaxonlar muomalasini qilib usta To‘xtashning vistavkaga atab tayyorlayturg‘an muyumini o‘z qo‘li bilan po‘chtaga topshirishga va’da qildi. Shomga azon aytilgach, ermakli qarashlar ostida machitga kirayotgan usta To‘xtashniig yuzlarida qunt qilgan odam halitdanoq o‘yunda yutib chiqqan qimorvozning nash’asini ko‘rardi…
Bir hafta o‘tmasdan ichiga kattakon bir yog‘och kavush solingan posilka po‘chta orqali Maskavga jo‘nab ketdi. Yog‘och kavushni asliga qaraganda ikki-uch baravar zo‘r qilib tayyorlagan va bir poyining bir yog‘ini yelim bilan naridan-beri yopishtirib qo‘ygan ustaning o‘z didlari va cho‘tlari*, shunga yarasha umidlari bor edi.
«Oqposhsho ko‘radi, – deb o‘ylagan edi u. – Bu mamlakatdagi fuqarolarning munchalar yo‘g‘on oyoqli bo‘lishidan qotib-qotib kuladi. Ehtimol, kiyib ko‘rgisi keladi. Kiyib ko‘radi. Bir-ikki qadam bosar-bosmas «tap» etib yiqiladi. Bir kulgi beradi… Shundan keyin in’om kavushning o‘zidan ham katta bo‘ladi».
Usta To‘xtashning qora baxtiga, oqposhshoning o‘zi kelmadi. O‘z o‘rniga allaqanday bir a’yon (senator)ni yuboradi. A’yon yonida Maskav gubernato‘ri va boshqalar bo‘lgani holda vistavkani qararkan, Turkiston bo‘limida usta To‘xtashning yog‘och kavshiga ham diqqat qildi:
– Nima bu? Kalo‘shmi?
– Shunday, taqsir, – dedi bo‘lim boshlig‘i.
– A’lo hazratning Turkiston o‘lkasidagi qaysi fuqarolari muncha zo‘r kavush kiyar ekanlar?
– Sartlar bo‘lsa kerak, taqsir…
A’yon kuldi.
– Sartlarning oyoqlari muncha yo‘g‘on bo‘lsa, o‘zlari qanday kelar ekan? – dedi.
Kavushni olib ko‘rdi: ancha og‘ir edi. Yana so‘radi:
– Buning sanoatda ahamiyati qanday? Bizning «pravo‘dnik» kalo‘shlari bilan raqobat qiloladimi?
Bo‘lim boshlig‘i javob berdi:
– Turkistonda bizning kalo‘shlarni tub joy xalq sira kiymaydi. Qishda ham mana shuni kiyadi…
– Unday bo‘lsa, ichki Rusiyadagi sanoat shaharlaridan birida shu kalo‘shga atab katta bir zavo‘d ochish masalasini ko‘taringiz. Vatandosh sanoat rivojlansin.
– Juda yaxshi bo‘ladi, – dedi Maskav gubernato‘ri, – o‘rmonga boyroq shaharlarimizning birida ochaylik…
A’yon kavushni hali ham qo‘lida aylantirgani holda:
– Buni kiyib ko‘rsataturg‘an bironta odam yo‘qmi? – deb so‘rab qoldi. Bu savol chaqmoq tezligi bilan bir necha og‘izda takror qilingach, burun Turkistonda ishlagan askariy to‘ralardan biri oldinga chiqdi:
– Men bilaman, taqsir…
Katta a’yonlarning maroqli nazari oldida bu kichkina to‘ra haddan tashqari zo‘r va qo‘pol kavushni kiyib bir-ikki qadam bosar-bosmas shop-shaloplari bilan guldirab yerga yiqildi va hammaning tortinchoq kulishi ostida zaldan chiqib ketdi.
Shunda qari a’yon Maskav gubernato‘rining qulog‘iga usta To‘xtashga tegishli in’omni eshitdirgan edi.
Shohona in’omni Maskav gubernato‘ri Turkiston gubernato‘riga, u viloyat harbiy gubernato‘riga, u, o‘z navbatida, uyezd hokimiga, u esa yarim kechaga yaqin telefo‘n bilan ikkinchi daha pristaviga eshitdirdi. Bemahal uyqudan uyg‘otilib usta To‘xtashning uyiga yuborilgan Jalol mirshab ustaning eshigini sindirguday bo‘lib taqillatdi. Ustadan burun qo‘ni-qo‘shnilar uyg‘onib chiqdilar.
Usta To‘xtash kecha yarmida mirshabni ko‘rgach qo‘rqib ketdi.
– Sevinchini katta bering, usta, – dedi Jalol mirshab. – Oqposhshoning in’omini keltirdim!
Shundan keyin usta To‘xtash vahimasi bosilib, yuzida hayrat aralash bir sevinch hosil bo‘ldi. Lekin boshi hali ham garang edi. Ustaning yonidan bor pulini (olti tangani!) qoqib olgandan keyin Jalol mirshab uning qulog‘iga egilib dedi:
– Xizmatingiz oqposhshoga juda ma’qul bo‘lib, sizga «ispasiba» aytib yuboribdilar!
Usta To‘xtash mirshabni jo‘natib tashqarining eshigini zanjirlab ichkariga kirayotgan vaqtda ko‘ziga butun dunyo qorong‘i edi. Buning ustiga, ichkarida to‘polon boshlandi. Oqposhshoning in’omi kelganini eshitgan xotinlar (ustaning onasi va xotini) talashib nari-beri gapga borib qoldilar. Usta soqov singari tilini so‘zsiz qaldiratgani holda ikki ayolni musht do‘layib zo‘rg‘a tinchitdi.
Erta bilan guzardan yo‘lkiraga loyiq pul topib viloyat markaziga kelgan usta To‘xtash viloyat gubernato‘rining muovini tomonidan qabul qilindi. Ustaning tilini undan yaxshiroq bilaturg‘an bu odamga To‘xtash arzini qisqa qildi:
– Taqsir, Oqposhshoning bu katta in’omlari mendak faqir odamga og‘irlik qilib qoldi… Shu uchun sizga olib keldim…
Usta amaldor bu nozik pichingni angladi va ta’sirlanib kulgani holda «ikki yuz so‘m berilsin» degan mazmunda bir farmoyish qog‘ozchasini usta To‘xtashning qo‘liga uzatdi.
Katta in’omni katta amaldorga qoldirib ikki yuz so‘m pul bilan yumshoq vago‘nda o‘z shahriga qaytayotgan usta To‘xtash shu topda tovuq katagi bo‘lib turgan yopiqni daranglagan bir uyga aylantirishga qat’iy qarorini bergan, faqat kimning qiziga sovchi qo‘yishini bilmay hayron edi…

1934$kitap$, 508) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 4, $kitap$Cho‘pon va paranji$kitap$, $kitap$Shaharning dilrabo, chiroyliq bog‘larig‘a kirar edim.
Kirar edim men bir vaqtlar shaharning dilrabo bog‘lariga.
Kalta, ixcham pichimlik kiyimlar kiygan ozoda yigitlar, kelishgan, ko‘klam tuslik va tortqich ranglik ko‘ylak kiygan qizlar…
Kelishgan qizlar, ozoda yigitlar u yoqdan-bu yoqg‘a asta-asta bosishib o‘talar, o‘talar edi qo‘ltiqlashib…
Ixcham kiyimlik, katta-katta kelishgan tugmalik yigitlar va hirs qo‘zg‘atquchi ko‘ylak kiygan qizlar orasida uzun choponlik, ola-bula belbog‘liq yakka-yakka yigitlar ham uchrab qolurlar edi…
Uchrab qolurlar edi shunda uzun-uzun, ola-bula choponlar…
Bir vaqtlar bo‘ldikim, choponlarni ul bog‘larg‘a qo‘ymas bo‘ldilar.
Bir vaqtlar bo‘ldi kim, shaharning dilrabo boqchasi ola-bula choponni ko‘rushdan mahrum qoldi…
Choponni, choponliklarni kursilarga o‘lturg‘uzmay, bog‘larg‘a kirg‘uzmay qo‘ydilar…
Choponni shaharning dilrabo bog‘idan haydadilar, quvdilar…
Choponni mahkamalarga, «oliy ostona»larga kirg‘izmadilar, qo‘ymadilar…
Siz bizning poytaxtimizg‘a boring. Taassub xazinasi deb ayblang‘on soddadillardan boshqada chopon qolmadi…
Qolmadi chopon ozoda zamona yigitlarimizda… Qator tugmalar, ixcham bellar, chaqkon, kalta kiyimlar bechora choponni «engib» keladar… Hay-hay!
Ey, besh yillik ko‘z yoshlari bilan cho‘mulg‘on Far-g‘ona!
Ey, Turkistonning jannat burchagi bo‘lg‘on sodda vodiy!
Sening bog‘laringda choponning katta hurmati bor.
Chopondan qochqon yigitlarni sen yumshoq, erkalaguchi bag‘ringg‘a qabul qilmading.
Sof, boy, ko‘m-ko‘k bag‘ringda chopong‘a issiq joy berding.
Mahkamalaringda chopon yot emas.
Ixcham tugmalar chopong‘a xo‘mraymaylar…
Qurultoylarda bo‘ldim: qishloq dehqonlari eski choponlarini tashlamag‘onlar. Sening bag‘ringg‘a hayot istab kelganlarga qalin chopon kiyub yurub tuyg‘azg‘uchi oziq, tot berguchi meva-cheva tayyorlayturg‘on chorikor hali ham chopon orasida…
Chopon orasidadur qishloq dehqonlari…
Chopon bilandur qishloq soddadillari…
Qishloqi dehqon ustidadur alarning hayot berguchi tuproqlarini o‘pgan choponlar…
Hali chopon senda tashlanmag‘on.
Hatto bir vaqtlar choponni tashlab yuborg‘on «mamadana» o‘g‘illar ham yana qaytib chopon olg‘onlar… Chopon «vatandoshliq» qozong‘on!
Dilrabo bog‘chalarg‘a kirdim men.
Yuqori osmonlarda yurdim men…
Ola-bula choponlar, uzun-uzun belbog‘lar…
U bilan bog‘chalar ham bulg‘anmag‘on, ostonalar ham kir bo‘lmag‘on, madaniyat ham qochib ketmag‘on.
Chopon, eldan quvlanmoqchi bo‘lg‘on mazlum, bechora chopon!
Paranjini ham tort yoningg‘a, paranjini ham!..$kitap$, 215) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 5, $kitap$Kleopatra$kitap$, $kitap$Ey Misrning tangrisi, Nilning malikasi Kileo‘patra!
Oydin kechalarda, sirli Nilning bo‘ylarida uzun etaklaringni maysalar, gullar ustidan sudrab yurub yangi ochilg‘on vafo hidli nilufar chechagi uzubsan. O‘zingni yelpib turg‘uchi qulg‘a chechakning fazilatlaridan gapirganingni eshitdim: «Bu gul suvda o‘sib, suvda yetishib, yana suvda bitadir», — deding. Bilaman, tengsiz qiz, bilaman. Nil suvi bilan o‘sgan nilufarni qancha maqtasang ham ozdir.
Mening bag‘rimda-da sevgi hidli bir nilufar o‘smakdadir. Uni suvlab o‘sdirgan, yetishdirib turg‘on narsa menim «niliy» ko‘zlarimning yoshidir. Ne achchig‘, ne zahar, ne totlig‘ — to‘yub bo‘lmas toti bordir uning!
Yuzlaringni eng oddiy bir bozor qizining yuzlariday ko‘rksiz qilmoq uchun alam hidini socha boshlag‘on choqda sergak bo‘l-da, menga yaqinlashma! Yuzlari qayg‘idan — sen uzub tashlag‘on Nil gullaridek — so‘lg‘on oshiqlaringga ayt, kelsinlar uning sevgi hidi sochqon choqlaridakim, yuzlari burung‘i asliga qaytsun!
Go‘zal Kileo‘patra! Otang fir’avnning zaharlari qadar achchig‘ zaharlarni uning ko‘k yaproqlaridan — istaganing qadar — ola bilasan. O‘zingning yuzlaringdek yumshoqlik va malohatni yana uning qizil yaproqlaridan ema bilasan.
Balki, esingda yo‘qdir.
Bir kun otang bilan chiqqan ovdan charchab, o‘zing yolg‘iz qaytib kelding. Charchag‘on bo‘lsang-da qaramasdan yugurib Nil bo‘yig‘a tushding. O‘tgan tongda bir hindistonli oshiqni timsohning og‘ziga tashlab bergan joyingdan bir to‘plam nilufar chechagi yig‘ding. Haram uyingning ayvonidag‘i supachaga joy soldirib yotding-da, haligi gul to‘plamini qizil ipak bilan boshingg‘a osdirib qo‘yding. O‘ychan, qayg‘ili ko‘zlaringni Nilning ustida kabi ko‘rungan oyg‘a tikib olib, to‘ymaslik bilan gulni hidlab-hidlab va shunga aldanib uyqug‘a ketding.
Tongga hali yiroq edi.
Oy yog‘dusini butun to‘laligi bilan sepib, yer yuzini sutdek yorug‘ig‘a ko‘mub tashlashg‘a tilar edi. Misr — u sirlar va yashirinliklar uyasi bo‘lg‘on Misr o‘zining butun go‘zalliklari bilan birga uxlar edi. Qator-qator falloh qishloqlari, qator-qator ehromlari, qator-qator abulhavllari, xavfdan titrab turg‘on bani Isroilg‘a maxsus ma’budlari bilan birga uxlar edi. Nil — oppoq oqarib, tala o‘rtasida ilondek buralib yotqon Nil ham kechaning shu sharpasiz quchog‘ida jimgina uxlar edi. Otangning hashamatli saroylari, xurmozorlar birga-birga, bir to‘plam halokat, bir qora g‘ujum bo‘lub uxlaylar edi. Seni yelpib turg‘on qulcha yelpig‘ichi bilan, soqiyang kosasi, cholg‘ichi qizing cholg‘isi, kecha tog‘lardan oldirg‘on podaching nayi bilan uxlar edi.
Sengina, sen — fir’avn qizi, dahshatli fir’avnning yumshoq qizi — uyg‘onding. Seni erkalatib uxlatg‘on nilufar gullaring so‘lg‘on edi: nozik qo‘l bilan nozik ipini bir tortding — uzuldi. Gulni — hech qizg‘onmasdan — g‘ujumlading-da, bosh tomoningga irg‘itding… tushdi — ketdi! Sen gulni g‘ujumlagan tinda bosh tomoningdan, boqchadan «oh» tortqon bir tovush keldi; u baqirg‘on sening oshiqlaringdan, ertaga Nilning timsohlar to‘lug‘ quchog‘iga kiraturg‘on bir shahzoda edi. Sen tovushingni chiqarmading, balki, eshitmagandirsan?!
Gulning so‘lg‘onig‘a joning chiqar darajada qizig‘on eding.
Turub borib yana bir to‘plam gul uzub kelmakchi, uning hidi bilan tong otdirmoqchi bo‘lur eding. Ammo buni qilmading, qila olmading, so‘ng ortuq tushunmakka, ko‘zingni bir nuqtag‘a tikib og‘ir-og‘ir o‘ylanmoqg‘a boshlading. Birdan turding, xizmatchilardan birini uyg‘otib gulga yubormoqchi bo‘lding shekillik, u yoq-bu yoqg‘a qaragach, yana yotding. Yana og‘ir-og‘ir tushunar eding.
Naq boshingda — ayvonning pastida — qarab turg‘on men sekingina boshingg‘a keldim.
Sezmading.
Sekingina bag‘rimdagi gulni olib boshingg‘a tashladim.
Bilmading.
Uning hidlari seni bo‘shashtira boshladi. Shul qadar bo‘shashgan edingkim, sen Kileo‘patra bo‘lub buncha yaxshi uxlamag‘on eding. Kun o‘zining o‘tkur tig‘larini yumshoq yuzlaringg‘a sanchg‘onda-da, uyg‘onmas eding.
Yon-beringdagilar uyg‘ondilar.
Ko‘rdilarkim, sen hech bir turmishingda ko‘rulmagancha to‘lub, toshib, qaynab, rohatlanib uxlaysan. Hech kim uyg‘otishqa jur’at qila olmadi. Otang fir’avndan seni so‘rab kelgan kishiga poyloqchi kampiring: «Ul ko‘b totli uyqudadir», — deb javob berdi.
Bosh tomoningda endigina bosh ko‘tarib kelayotqon yoppa-yolg‘iz xurmo og‘ochig‘a suyanganim holda men seni kuzatar edim. Men seni-da, yon-beringdagilarni-da erkin-erkin ko‘rganim holda, bilmadim nima uchundir, sening qullaring, joriyalaring, oqsoch va cho‘rilaring meni ko‘rmadilar yoki ko‘rsalar-da: «Bu-da bir bechora oshiqdir, bu-da erta-indin Nilning qurboni bo‘lur», deb o‘ylaylar edi.
Faqat unlar yanglishalar edi!
Men bosh tomoningda o‘lturub seni kuzatganim bilan-da, ko‘zim — ko‘ngil ko‘zim sira senda emas edi. Menim ko‘zim o‘zimizning mutakabbir, semiz, dahshatli Amuda edi…
Nihoyat ko‘zingni ochding. Boshingni qaldiratib turub esnash-hidlash, sezgining butun kuchi bilan gul isini esnading. Sening sevgisiz bag‘ringg‘a yumshoqlik sepib turg‘on gulim shul tinlarda butun borlig‘i bilan sening tegrangga sevgi hidi sochib turar edi.
Sevgisiz ko‘ngilga sevgi hidi, bilmadim, qanday xush keldi?
Faqat, yuzlaringning tag‘in-da yasharib ketganligini ochiq-oydin ko‘rdimkim, mana bu gulning ta’siri edi. Yoningdag‘ilar ham senga va sendagi o‘zgarishga tongg‘a qolalar, lablarini tishlaylar edi.
Ko‘zlaringda yana uyqu ko‘lankalari uchqoni ko‘rildi, yana uxlamoq istading. Faqat, hidi tegrangni qoplag‘on so‘lmas gulning qayda ekanini bilmak istagi uyqu istagidan ortig‘roq edi. Shuning uchun-da boshingni qaldiratib, ko‘zlaringni o‘ynatib, tinsizgina uni izlar eding. Nihoyat so‘rading:
— Bu xush is qaydan keladir?
Yoningdag‘ilar birdan javob bera olmadilar. Biri — ikkinchisiga, ikkinchisi uchinchisiga qaray boshladi. Fir’avn qizi emasmisan — darrov g‘azabing chiqdi:
— Shuni ham bilmaysizmi? Men sizni nima uchun boqib o‘lturaman?
Bir habash xotun dudulab-dudulab javob berdi:
— Boqchadan!
Kulub yubording.
— Xurmozordan!
Yana kulding.
— Nil bo‘yidan!
Bu yo‘li achchig‘ing keldi:
— Jim! Tentakmisan? — deding. Tindilar…
Bir qiziqchi kampiring bor ekan, maymun kabi qixixlab keldi-da:
— Narigi dunyodan! — dedi. Sharaqlab kulub yubording. Kampirning kayfi keldi:
— Narigi dunyodan deganim, ya’ni — go‘ristondan! — dedi.
Bu yo‘li kulmading. Biroz qovog‘ingni burushtirding-da:
— Ma’ni berish kerak emas. Bu xurmog‘a tuz sepgan kabi bo‘ldi, — deding. Shunda men sening aqlingni olqishlag‘on edim.
Birdan o‘rningdan turub, yuzingni boqcha tomonga qaratib tiz cho‘kding. Boshingdan bir bolishni olib tashlading, oradan gul kelib chiqdi, sevinib ketib «Mana tobdim!» deb darrov qo‘lingg‘a olding.
— O-o… Bu gul yot guldir. Misr guli emas!
Yoningdag‘ilar yana tindilar.
— Qaydan keldi bu? Kim keltirdi?
Yana javob bo‘lmadi. Qiziding:
— Nimaga indamaysiz? Tilingiz uzuldimi?
Unlar qaltirib, titrab bir-birlariga qaramoqg‘a boshladilar. Bildimkim, sening achchig‘ing yomon qo‘zg‘alsa, u zavollilar uchun yomon bo‘lar edi. Shuning uchun yugurib boshingga keldim. Ortiq takalluf qilmay, ortiq yerlarga egilmasdan boshim bilan hurmat salomi berdim-da:
— Gulni men keltirdim, u menim gulimdir, — dedim.
Sen darrov so‘rading:
— Sen kimsan?
Tinchgina javob berdim:
— Men bir adashib kelgan kishiman.
Ko‘zlaring og‘uli havaslar bilan menga qaray boshlag‘on edi. Birdan yuzingg‘a jiddiyat kirdi, shamol tezligi bilan yuzimga:
— Adashib kelgan bo‘lsang, yo‘l ko‘rsatsinlar, ket! — degan so‘zni tashlading.
— Gulimni olayin-da, ketayin, xo‘p! — deb gulga qo‘l uzatdim.
Amirlar tovushi bilan baqirding:
— Tegma, u gul munda qoladir!
To‘qtadim. O‘zing ko‘zingni uzmasdan menga qaray eding.
— Yigit, sen yomon tilak bilan kelmadingmi?
— Yo‘q, teskarisidir: eng yaxshi va to‘g‘ri tilaklar bilan keldim.
— Ayt, nima uchun kelding?
— Sevganimga Misr nilufaridan bir to‘plam olib kelmak uchun keldim.
Birdan uyg‘onding.
— Sevganingmi bor?
— Bordir.
Shoshilib-shoshilib so‘rading:
— Fir’avnning qizi emasmi?
— Yo‘q.
— Nil bo‘yida emasmi?
— Emas.
— Qaydadir?
— Amu nahri bo‘yida.
— Amu… Gul kimniki?
— Boya ham aytdim: meniki.
— Kim uchundir?
— U uchun.
— U kimdir?
— U… mening Kileo‘patramdir.
— Jim! Mendan boshqa Kileo‘patra yo‘qdir.
— Sen Misr, Nilbo‘yi Kileo‘patrasisan, u esa Hazarbo‘yi, Amu Kileo‘patrasidir.
— Jim!
— Sevgida jimlik bo‘lmas.
— Gul Amu suvindami o‘smishdir.
— Yo‘q… Ko‘zlarimning yoshida o‘smishdir.
— Oh!
Ko‘zlaringda tomchi-tomchi yoshlar ko‘rindi. Boshingni yostiqg‘a qo‘yding-da, o‘yga botding. Birozdan so‘ng o‘rningdan turding.
— Ol gulingni!
Oldim. O‘zing oldimg‘a tushding, menga «orqangdan yurmak uchun» ishorat qilding, yurdik. Etaklaring har-har yerlarni supurib borar edilar. Bir uyga kirdikkim, ziynati meni tongg‘a qoldirdi. Sen oltun oyoqli yumshoq supachaga o‘lturding; sening ishorating bilan men ham yoningg‘a o‘lturdim. So‘z boshlandi.
— Nega Nilbo‘yi nilufarlari tez so‘lalar?
— Unlar oddiy gul bo‘lg‘onlari uchun.
— Sening guling nega tez so‘lmaydir?
— U sira so‘lmas!
— Nima uchun?
— Menim ko‘z yoshimda bitib, menim ko‘z yoshimda o‘sgani uchun.
— Ko‘z yosh tubda achchiqdir, bu nimaga achchig‘ emas?
— Muning-da, achchig‘ hid sochqon choqlari bordir. Bu sevgi chechagidir, umidlik ko‘z yoshlarini ham ko‘b emgandir. Shuning uchun totlidir.
— Menga qoldirib ketmak istamaganing nima uchun?
— O‘zimniki bo‘lg‘on uchun!
Tinding. Faqat, ko‘zlaring egri havaslar bilan to‘lg‘oni holda menga qaraylar edi. Sening qarashlaringda xiyonat olovlarini ochiq seza boshlag‘on bo‘lsam-da, tindim.
— Men gulsiz qola bilmayman.
— Sening uchun mundog‘ gullar yo‘q emas, bor.
— Qayda?
— Istasang Nilning bo‘ylarida, istasang shahar ko‘chalarida.
— Yo‘q, ishonmayman — bo‘lmas, topilmas. Ham bu gulning egasi bo‘lg‘on go‘zal sira Misr Kileo‘patrasi kabi bo‘la olmas.
— Mening qarashimda undan ham ortig‘dir.
Bu javobimga achchig‘ing kelmadi, so‘zni burding:
— Men shunday gulni qanday qilib topaman?
— Nilga tashlang‘on, timsohlarga yem bo‘lg‘on oshiqlaringda shunday gullar bor edi.
Sen jiddiylashding:
— Yo‘q, — deding, — yaxshi ishongilkim, ular menga go‘zal bo‘lg‘onim uchun emas, fir’avn qizi Kileo‘patra bo‘lg‘onim uchun «oshiq» edilar. Birgina kishi bo‘lsun chin sevish bilan sevgani yo‘qdir. Agar senga o‘xshag‘on bo‘lsalar… Men ularni Nilda emas, ko‘zimning qoralari orasida saqlar edim… Men ularni bilaman: ular bir qo‘rquv oldida meni unutalar. Shuning uchun men ularni qo‘rqinch timsohlarga yem qildim. Senda bu yo‘q. Sen fir’avn qizi Kileo‘patra yonida turg‘oning holda…
— Amu bo‘yida turg‘on kabiman.
Jim bo‘ldik.
So‘zni men boshladim:
— Boqchangda bir oshiq bor, chin oshiqdir.
— So‘zlama! U meni emas, mening joriyalarimdan lublonli bir qizni sevadir. Shuning uchun men unga teginmadim.
— Shundaymi? — barmog‘imni tishladim.
Shul vaqtda ko‘zim ko‘zingga tushdi; yomon qo‘rqinch tus olg‘on, qizig‘on edi. Har ikkalasidan xiyonat to‘lub-toshar edi. Qo‘rqa boshladim. Lokin yana tindim…
Kichkina bir ishorang bilan uyda hech kim qolmadi; pardalar tushdi, narigi yoqda ingichka cholg‘i tovushi aralash qizlar qo‘shig‘i eshitila boshladi. Taningda bir hovliqqanlik sezdim. O‘zimda-da cholg‘ining ta’siri bilan bir to‘lqun boshlandi. Cholg‘i, sezdimki, ehtiros kuyini o‘ynar edi. Muni sening xoin, kulgan va quyuqlashg‘on ko‘zlaring o‘ynab-o‘ynab ko‘rsatar edi.
Cholg‘i bir darajaga yetdikim, men bo‘shashib sekingina yonboshladim. Bu choq sening taningning o‘tdek qizig‘oni holda menga yaqinlashqonini bildim.
Qaltirar, qo‘rqar, ko‘z oldimda o‘z Kileo‘patramning xayolini istar edim. Oh, xiyonat damlarida ul nechik kelsun!
Yana gul ko‘magimga yetdi.
Sen — meni o‘zingning ehtiros kuching bilan mast qilib — gulimni va yigitligimni tortib olmoq istagan eding. Ishni shul darajaga yetkazgan edingkim, menda qarshilik qilmoq uchun kuch qolmag‘on; men butun ehtirosim bilan xoin tanlaringga ilondek o‘ralib ketgan edim…
Birdan gul o‘limlik hidini sochdi.
Men uyg‘ondim, ehtiros tanimda o‘z-o‘zidan erib yo‘q bo‘ldi.
— Sen — yuzlaring so‘la boshlab — bo‘shashib yiqilding.
Men gulimni qo‘lga oldim-da, to‘g‘ri Nil bo‘yiga chiqdim. O‘zimning gulimni Nilning suvlariga, ko‘kat-maysalariga «ko‘st-ko‘st»lab yurub, o‘z Kileo‘patram uchun bir to‘plam nilufar yig‘dim-da, yo‘limg‘a ketdim…
Men Amu bo‘yig‘a yetganimda orqamdan bir kaptar uchub keldi va sening shu xatingni topshirdi:
«Yigit!
Men butun dunyog‘a mashhur fir’avnning qizi go‘zal Kileo‘patra bo‘lg‘onim holda chin va sof bir sevgi uchratmadim. Chin muhabbat egalarining ko‘z yoshlarida yetishaturg‘on uzoq umrli, vafo hidli nilufarni sening qo‘lingda ko‘rganimdan beri ko‘rmadim.
Oh, uning men uxlayolmay yotqon chog‘imda sochqon hidlari qanday edi? Sira anglayolmayman. Sen «sevgi hidi», deding shekillik. Oh, agar sevgining bir chechagidan chiqqon hidi shunday bo‘lsa, uning o‘zi qanday narsadir? Koshki seva bilsam, o‘zimning eng haqir ko‘rgan qulimni bo‘lsa-da seva bilsam!
Seni sevdim, deb o‘ylag‘on edim, o‘zing ketgach bildimki, u senga — sening yigitligingga bo‘lg‘on shohona bir muhabbatgina, bir havasgina ekan…
Oh, ul gulingga nima deyay ekan? Agar ul yomon hidini sochmasa, bir zumda paydo bo‘lg‘on tentak bir havasning qurboni bo‘lur edim. Sofligim ketar edi. Oh, u soflikning haqiqatda nima ahamiyati bor? Bo‘ldi nima, bo‘lmadi nima? Tubda soflikni-da saqlab qolaturg‘on muhabbat kerak emasmi?
Menda u yo‘q…
Shuning uchun soflikning ahamiyati ham yo‘q… Taxtning, saltanatning qayg‘idan boshqa yaxshiligi yo‘q… Go‘zal Nilning go‘zalligi yo‘q… Xurmo o‘rmonlari vahshiy… Nilufarlar vafosiz… umrlari besh-o‘n nafas…
Kel, menga sof muhabbatdan biroz so‘zlab ber!
Endi ehtirosga berilmayman, kel.
Men-da sof sevib, sevilmoq istayman…
Misr, Nilbo‘yi. Kileo‘patra».
Go‘zal Kileo‘patra!
Xatingni oldim. Amu ko‘purmishdir, toshmishdir. Amuning toshqini o‘zimning Kileo‘patramga-da, senga-da yo‘lni to‘sdi. Gulim ham hozir yetim qoldi…
1921

IZOHLAR:
falloh — Misr dehqoni; abu havl — arabchadan so‘zma-so‘z tarjimasi «qo‘rquvning otasi» degan ma’noni bildiradi. Qadimgi Misrda yasalgan boshi odam, tanasi sher shaklidagi haykallar(sfinks); qizg‘onmasdan — ayamasdan; tinda — bu yerda vaqt, lahza ma’nosida; qizig‘on — jahllangan, g‘azablangan; tushunmak — bu yerda o‘ylamoq ma’nosida; esnading — bu yerda hidlamoq ma’nosida; tinsizgina — jimgina; tubda — aslida.$kitap$, 1227) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 6, $kitap$Nonushta$kitap$, $kitap$(«Pilta savat hikoyasi»dan)

– Potishxon, qumg‘oningiz qaynadimi?
– Salaybush, yaqinlashib qoldi.
– Hali endi yoqalashib kelayotibdir deng.
– Endiyoq mushlashib ketadir shu deganingizga!
Egachisi Fotima o‘choq boshida qumg‘on qaynatib, singlisi Soliha so‘rida o‘runlarni yig‘ib turib bir-birlariga piching otishib hazil qilishar edilar.
Egachisi Fotima o‘tdan yirog‘roq turub qolg‘an qumg‘onni o‘tning o‘rtasig‘a jildirib qo‘ydi-da, Solihaga qarab:
– Huy Salayxon! Men choy damlab, dastarxon solib, buvimlarni14 o‘tquzg‘uncha g‘izillab havliga o‘tib qatiqning betini olib chiqmaysizmi? – dedi.
Soliha havliga o‘tkani erindi va shu eringanini bildirmaslik uchun:
– Bilmasdan gapirmang, kecha sut qaynatib qatiq uyutkanimiz yo‘q! – dedi. Fotima xoxolab bir kulgandan keyin:
– Voy, o‘la qolay, kecha buvim qatiq uyutamiz deganda Turg‘unbushlarnikidan oqliq tilab chiqqan o‘zingiz emasmidingiz? – dedi.
Soliha shoshdi, yuzlari qip-qizil anor bo‘ldi. Birpas nima deyishini bilmasdan tutulub turg‘andan keyin sust ovoz bilan aytdi:
– Turg‘unbushlarnikidan oqliq tilab chiqqanim esimda boruv, ilgari kunigi ish deb o‘ylabman.
– Yo‘q, kecha namozgarga yaqin emasmidi?
– Mayli, unday bo‘lsa, chiqay.
– Undaqa bahona qilmay chiqib kela qoling aylanay, kelin…
– O‘la qoling, o‘zingiz kelin! Men hali yoshman. Erta-indin «yor-yor» qilib sizni uzatamiz, to‘yingizda bir o‘yung‘a tushay, bir tushay… Hamma hayron qolsun!
– Mendan keyin sizga ham navbat kelib turubdir-da, otinbu.
– Menga navbat kelmaydi, men buvimning boshini boqib qolaman.
– Ha, buvingizning boshini boqarsiz, a?! Qaynanangizning boshini boqarsiz…
– O‘zingiz boqarsiz, o‘zingiz boqarsiz, o‘zingiz boqarsiz, o‘zingiz boqarsiz…
– Ha, alam qildimi? Chidamay ketdingizmi, oyim? Chidaganga chiqarg‘an muni… Hay, boring, tezroq qatiqning betini olib chiqing, qumg‘on qaynab qoldi!
Soliha chinakam xafa bo‘lub qolg‘an edi: xo‘rlig‘i kelib, yig‘lag‘unday bo‘lub turub, burni bilan gapirib so‘radi:
– Qatig‘ingiz qayerda?
– Qayerda bo‘lar edi, havlida.
– Bilaman havlidaligini, havlida qayerda deyman?
– Havlida qayerda bo‘lar edi, o‘sha hovuzning bo‘yidag‘i sepoyada*.
Soliha boshig‘a to‘nini tashlab sudrala-sudrala chiqib ketdi. Fotima varaqlab qaynab, toshib turg‘an qumg‘onni o‘choqning bir chekkasiga olib qo‘yub choynaklarga choy sola boshladi.
Fotima uch choynakka choy damlab o‘choqning oldig‘a qator chizdi-da, o‘zi nonushtaga joy tayyorlamoq uchun so‘rini supurushga kirishdi. Uzulub bir tutamg‘ina qolg‘an eski, kalta, yalanib ketgan oyim supurgi har bir ishqanishda yana bo‘lak-bo‘lak novda tashlar edi… Fotima har ishqanishda bir qarg‘ab, har to‘kulganda bir so‘kub yurub oxirda katta, olti-etti kishi qator yotaturg‘an so‘rini supurib bo‘ldi. Supurgini jahl bilan so‘rining tagiga irg‘itqandan keyin yuqorig‘a, o‘ng-so‘lga bittadan uchta to‘shak soldi. O‘rtaga malla dastarxonni yoyib qo‘yg‘andan keyin erina-erina bosib non-choy tashimoqqa boshladi.
Non sevatdan qotqan-qutqan, burda-burda ushatilg‘an nonlarni olib turub o‘z-o‘ziga so‘zlandi:
– Non ham uzulubdir. Hali xamir qilib, non yopish kerak ekan. Voy, o‘lsun, bu kun kunduzi anavi Ziynatnisalarnikiga chiqib shahardan kelgan eshonning qizlarini ko‘rub chiqayin deb edim. Eshonning o‘rtanchi qizi shunaqa dutor chalib ashulla qilar emishki, anavi O‘amza satang maqtay berib o‘ldi. Esizgina, ertaga… ketishib qolarmikin?
– Hali uch-to‘rt kun shu yerda turushar emish, shoshilmasak ham bo‘ladir, – deb yo‘tala-yo‘tala uzumxonaning yonidag‘i uydan qizlarning onalari Saodatbu chiqib keldi.
Qiz haligi gapirgan gaplarini onasi eshitib qolg‘ani uchun xiyli uyalib oldi. «Buvim gapni yana o‘sha to‘g‘rida boshlamasun», – degan xayol bilan shoshilib apil-tapil gap boshladi:
– Buvi, muncha kech chiqdingiz? Men nonushtani qachonlari tayyorlab qo‘yub edim. Uch choynak choy allaqachondan beri o‘choqda dam yeb turubdir.
Kampir, qizning baxtidan bo‘lub, haligi to‘g‘rida gap qo‘zg‘atmasdan, nonushta to‘g‘risida surushturub ketdi:
– Uch chaynak choyning nima keragi bor edi?
– Hay, nonushta qilib o‘lturub ichmaymizmi?
– Nonushtada uch choynak choyni kim ichadi? Bekor isrof bo‘lub qolib ketadir.
– Biror choynak ortib qolsa, sovutub qo‘yarmiz. Akam ba’zi vaqtda yaxna choy deb nax olamni buzub yuboradi.
– Nonushtani qayerg‘a tayyorlading?
– So‘riga.
– Ayvong‘a tayyorlasang bo‘lmasmidi? So‘riga endiyoq oftob tushub qoladi.
– Hah, hali oftob tushishiga… 20 sohat bor*. Chiqib o‘lturung, men hozir choyni olib boraman.
Saodatbu indamasdan so‘riga chiqib o‘lturdi. Dastarxong‘a allaqancha burda, ushoq nonlar bilan ikkita piyola qo‘yulg‘an edi. Fotima bir choynak choyni olib kelib onasining oldig‘a qo‘yg‘ach dedi:
– Qumg‘onni yana qaytib o‘tga qo‘yub kelay, hali akam kelib qolsa, nonushtasiga choy kerak bo‘ladir. Choyni siz o‘zingiz quyub ichabering.
Yugurib o‘choqning oldig‘a bordi. Katta, eski, qorayib ketkan mis ko‘zadan qumg‘ong‘a suv to‘ldirg‘ach labini tishlab turub katta qumg‘onni o‘choqning o‘rtasig‘a qo‘ydi. O‘choqqa katta bir tut tomirini tiqishtirg‘andan keyin alangasi tugagan o‘tni puvdab yondirdi-da, sekingina so‘riga kelib o‘lturdi.
Choyi bor piyolani aylantirib sovutib turg‘an Saodatbu choynakni choyi bilan qizig‘a uzatdi-da:
– Salaying qani? – deb so‘radi.
Kampirning bu so‘rog‘i Fotimaga juda bo‘lub berdi: shu so‘roqqa javob berish bahonasi bilan ko‘nglidagi achchig‘-chuchugini bir yo‘li bo‘shatib olmoqchi edi. Shu uchun birga o‘n qo‘shub gapira boshladi:
– Salayingiz to‘g‘risida, buvi, nima deyishimni bilmayman. Yotishda hammamizdan burun yotadir, turushda yana hammamizdan kech turadir. Tunov kun, anavi otinbularimiz kelishganda, savacho‘b bilan savab ham uyg‘ota olmadim. Bu qanday gap axir? Munday bo‘laturg‘an bo‘lsa, bu qiz hammamizni sharmanda qiladir! Axir birovg‘a – bir Xudo bandasiga berasiz-da shuni! Uziqararoq qaynananing qo‘lig‘a tushub qolsa nima bo‘ladir bu? Anavi Aziz shallaqig‘a o‘xshag‘an bir qaynag‘a yo‘luqsa bormi. Nax qadrimizni bir chaqa qiladir bu qizingiz!..
Saodat kampir munga juda ham yaxshi javob berdi:
– Qanday qilayin, qizim, hammang bir qaro go‘rsan! U yomon bo‘lg‘an bilan, sen yaxshimiding? Seni uyg‘otmoq uchun o‘zim ham ko‘b savacho‘plarni sindirg‘anman… U hali yosh, senday bo‘lg‘uncha o‘zini tuzatib olar. Sen bo‘lsang erta-indin ketasan. Hali sening ahvolingga qarab turub ona sutim og‘zimg‘a keladir!..
Fotima o‘ylamasdan kaltak ko‘tarib qo‘yub o‘sha kaltakning tagida o‘zi qolsa ham, yana bor kuchini ishlatib o‘zini oqqa chiqarmoqchi bo‘ldi. Shu uchun onasi gapdan to‘qtar-to‘qtamas gap boshladi:
– O‘sha qizingizdan yomon bo‘lsam bo‘lgan ekanman, buvi. Mening qilg‘anlarim sizga ko‘runmas ekan-da. U kenja qizingiz bo‘lg‘ani uchun sizga yaxshi ko‘runub ketar ekan-da… Bo‘lmasam, ro‘zgorning ishini kim qilib yotadir? Salayingiz nima ish qildi? Choy damladimi? Nonushtani tayyorladimi? Qatiqning betini olib chiqqani ketganiga allaqancha bo‘ldi, hali ham daragi yo‘q. O‘ynab qo‘shnidan-qo‘shnig‘a chopib yurgandir…
Saodatbu indamadi, qiz ham jim bo‘ldi. Jimgina choy ichishga kirishdilar.
Ichkari uy tarafdan taqur-tuqur tovush keldi, ikkalasi ham qaradilar. Chiqib kelayotqan kelinlari Parizod edi.
Saodatbu darrov og‘iz ochdi:
– Voy, kelin, sizni nonushtaga chaqirish ham esimizdan chiqibdir. Manavi Potish o‘lgur ham chaqirmag‘an ekan-da. Bularning eslari qursun, bularning!
Fotima onasining gapini og‘zidan uzub olib o‘zini oqlash uchun yana bir vaj aytdi:
– Bir qarasam, joyini yig‘ib turg‘an ekan, u vaqtda qumg‘onni endigina qo‘yub edim, shuning uchun chaqirmadim. Anavi Salayingiz chiqsa, nonushtani tayyor qilib qo‘yub, inaykin chaqirmoqchi edim.
Oq ko‘ngillik, eslik Parizodxon bu kerak emas janjallarga kaltagina javob berdi:
– Nonushtaga ham chaqirtirib o‘lturub, nima, men mehmonmidim? Nonushtani o‘zim chiqib tayyorlamag‘animg‘a xijolat bo‘lub o‘lub ketayotibman-u…
Shu gapni aytkandan keyin betlarini yarim yopib turg‘an ikkita kokilchasini sekingina yon sochlari orasig‘a qistirib turub «Qizim, senga aytaman, kelinim, sen eshit!» degan maqolni o‘yladi. So‘ngra ko‘ksini juda kengaytirib havo to‘ldirib og‘ir-og‘ir bir dam oldi-da, Saodat kampirning so‘lg‘an va burushqan yuzlariga tikildi. Kampirning betiga bir kichkina cho‘p yopishib turg‘an ekan, qo‘l uzatub olib tashladi.
– Voy, nima balo ekan? – dedi Saodatbu.
– Bir xashak, yopishib turg‘an ekan, – dedi kelin.
Fotima kelinga choy uzatdi. Kelin uning xiyliydan beri taralmag‘an sochlarig‘a qarab turub choyni oldi-da, astoydil va chinakam kulub turub:
– Patmaxon, bugun sochingizni yuving, chiroyliq qilib o‘rub qo‘yaman! – dedi.
Fotima ham kuldi. Yana jim bo‘lub choy ichishga kirishdilar.
Ming‘illag‘an tovush keldi. Qaradilar: bir kosada qatiq beti ko‘targan Soliha edi. Onasi darrov g‘adablashga og‘iz ochdi:
– Juvon o‘lgur qizim, ilohi, yashshamag‘ur qizim! Bitta qatiqning betini olib chiqish uchun shuncha hayalmi? Seni hech odam qilolmadim-da!
Soliha qatiqni sekingina onasining oldig‘a qo‘ydi, o‘zi so‘riga o‘lturmay turub uzr aytishga boshladi:
– Anovi… bug‘doy ekilgan yerning berigi chekasidagi bir tup qora gilos pishib tugayozibdir, shu choqqacha bitta ham yeganim yo‘q edi. Sizlar ham yeganingiz yo‘q, o‘zimizning og‘zimiz tegmasdan turib tugashga yaqinlashibdir. Hammasini birovlar yeb ketishibdir. Qatiqning betiga deb chiqsam, bir-ikkita bola devorg‘a chiqib olib hadeb mo‘tab yotqan ekan, borib urushdim. Menga qarab kesak otib-otib o‘zlari qochishib ketdi… Inaykin qarasam, gilos oz qolibdir, og‘zim tegib qolsun deb jindak terib edim…
Solihaning bu «bahona»siga kelinbusi bilan opasi kuldilar. Onasi qovog‘ini solib turub:
– Folbin lo‘liga o‘xshab javramay o‘la qol, ilohim, qilgan gunohingdan ham mana bu bahonalaring yomon… Havlida boshqa meva qurub ketkan ekanmi? Kunduzi bekorchilikda chiqsang nima bo‘lar edi? Vidiramay o‘l… O‘tur, nonushtangni qil! – dedi.
Soliha chiqib o‘lturdi. Yana indamasdan choy icha boshlag‘an edilar. Shu choqda kelinchak hiqqillab kulub yubordi. Uning kulushiga qarab boshqalar ham kula boshladilar. Sababi bilinmasa ham, shunday qilib hammalari bir qur kulishib oldilar. Burushqan yuzlarini yana ko‘prak burushturub kulgan kampir o‘zini to‘qtatqandan keyin so‘radi:
– Kelin, aynalay, nimaga kuldingiz?
– Hech… shunday… o‘zimcha kuldim…
– Voy, kishi bekordan-bekorga ham kulaberar emishmi?
So‘zga qaqajon Soliha aralashdi:
– Kelinbum mening gaplarimga kulayotqandir…
Kelinchak yana kuldi. Bu Solihaga toza bo‘lub berdi.
– Ana, rost, rost, mening gaplarimga kulayotqan ekan! – dedi Soliha.
Shundan keyin kelinchak kulishini bir oz pasaytirdi-da, yana ochiq yuz va kulgan ko‘zlari bilan Solihaga qarab turub:
– Yo‘q, Solihaxon, men sizning gapingizga kulganim yo‘q. Boyag‘i opa-singil ikovlaring gapirgan gaplarga kuldim, – dedi.
Shundan keyin kampir so‘radi:
– Bular nimalarni gapirishti, kelin?
– Qizlaringiz ikalasi ham erga tegish to‘g‘risida gapirishib to‘yning rejasini chizishdilar. Yo‘q, unga ham kulmayman, haligi – qumg‘onni yoqalashtirib, mushlashtirib o‘ynag‘onlarig‘a kulaman.
Kelinchak bu so‘zlarni zo‘rg‘a-zo‘rg‘a aytib yana kulishga boshladi. Uni ko‘rub qolg‘anlar ham kula boshladilar: yana kulish, qizarish boshlandi.
Pastki kirpiklariga yopishqan uch-to‘rt tomchi kulgi yoshlarini lokisining uchi bilan artib turib kampir so‘radi:
– Qumg‘onni yoqalashtirg‘ani nimasi? Qani, aytib ber-chi, Potish!
Potish onasining bu taklifidan uyalib:
– Yo‘q… Salayingiz aytib bersun! – dedi.
Salay ham o‘z qatorida:
– Yo‘q… Potishingiz aytib bersun! – dedi.
Birmuncha qiyin-qistovdan keyin ikalasi ham hali-boya qilg‘an qiliqlarini yana qilib bermakchi bo‘ldilar. Fotima kula-kula o‘choqning oldig‘a keldi, Soliha so‘rida qolib boyag‘iday so‘z boshladilar:
– Potishxon, qumg‘oningiz qaynadimi?
– Salaybush, yaqinlashib qoldi.
– Hali endi yoqalashib kelayotibdir deng.
– Endiyoq mushlashib ketadir shu deganingizga!
Yana kulish boshlandi…

1924$kitap$, 1023) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 7, $kitap$Oydin kechalarda$kitap$, $kitap$Zaynab kampir bir narsadan cho‘chub uyg‘ondi. Oppoq oydin, oy kampir yotqan so‘richaning qoq o‘rtasidan unda-munda, bitta-yarimta uchragan oq bulutlarni yorub shoshub o‘tub borar edi.
Kampir u yoq-bu yog‘ig‘a yaxshilab qarab oydinda hech bir qora-mora uchratmagandan keyin yana bolishg‘a boshini qo‘ydi.
Uyqusi o‘chub ketganlikdan endi ko‘ziga uyqu kelmay o‘z yoshig‘a, o‘z davriga munosib bo‘lg‘an xayollar ichiga ko‘muldi. Ul pilta savat, ko‘rpa qavuq ipdan tortub bu yil pilladan chiqaturg‘an ipakkacha – «dunyoning barcha g‘amini» o‘ylab oldi.
Endi bir oz uyqusi ham kela boshlab, ko‘zlari sekin-sekin suzula, qo‘llar bo‘shashub-bo‘shashub cho‘zula ketdilar. Tuni bo‘yi chopishub, hurushib, yugurishub chiqg‘an itlar tovushi sekin-sekin yo‘qola boshladi. Eshonchaning hovuz bo‘yidag‘i tollaridan turub hasrat va qayg‘ularini har kecha o‘qiyturg‘an bulbul bu kun juda erta to‘xtadi.
Go‘riston va mozorlardag‘ina bo‘laturg‘an chuqur bir jimjitlik…
Kampir yumulub borg‘an ko‘zlarini birdan ochdi: yaqin bir yerdan hasratlik, ko‘ngul buzaturg‘an bir yig‘i tovushi eshitilar edi.
Bu kim? Kechalari uxlamasdan yig‘lab chiqg‘uchi kim? Hamma tinch va rohat uyqug‘a tolg‘an bir zamonda qalbini yaralab yig‘lag‘uchi qanday baxtsizdir?
Kampir yig‘lag‘uchining kim ekanin bilolmas edi.
Qo‘shnilardan qaysi birisining kelini va yo qizi ekan?
Xadicha otinning kelini desa, bugun uning o‘rtoqlari kelub ikki xuftongacha o‘yun-kulgi qilishdilar. Salomatxonning qizi desa, qishloqg‘a chiqub ketgan edi, hali kelguncha yo‘q. O‘z kelinining bo‘lsa yig‘layturg‘an joyi yo‘q…
Kim ekan bu?
Yo havli tomong‘a parilar kelishdimikin? Parilar o‘z qizlarining sochlarini bog‘-rog‘larda oydin kechalarda tarar emishlar va qizlari: «Ko‘b silliq qilsangiz, kuyov olib ketib qoladir», – deb yig‘lar emishlar.
Yo‘q… Ajina qizi, pari qizi mundog‘ yig‘lamas emish. Yig‘lasa, juda g‘alati bo‘lur emish…
Yana diqqat bilanrak quloq soldi. Tovushi tanish bir xotunning tovushi kabi edi…
Qo‘shnining kelinidir deb o‘yladi.
Oh, bechora, qandog‘ g‘amlari bordir?
Mana, kampirning o‘z kelini: uy-joyi, kiyim-kechagi – hamma narsalari tayyor… Novdadek kuyov yonida… Yana hech uy-ro‘zg‘or ishini qilmaydi. Mundog‘ yomon qiz bo‘ladimi?
Olmay Qodirjon o‘lsun.
Bermay otasi.
O‘sdirmay onasi!..
Shuning uchun bu kun xo‘b adabini berdi, xo‘b yig‘latdi…
Yig‘i to‘xtalmag‘andan so‘ng sekingina o‘rnidan turdi: chuvalashib ketib ko‘rpalar orasida ko‘mulub yotqan lokiini olib to‘g‘rig‘ina boshig‘a soldi-da, so‘ridan tushdi… Yig‘i kelgan tomong‘a bir oz quloq bergandan so‘ng sharpasizgina, yalangg‘oyoq yurdi. So‘rining chab biqinidag‘i kichkina darichaning teshigidan qarag‘an edi, kelinining uyida chirog‘ o‘chmagan…
Hayron bo‘ldi:
– Voy, bu nimasi? Kelinchak shu choqg‘acha yotmag‘an ekanmi?
Yig‘i bir oz yana qizg‘onchlanib, bir oz yana o‘ksiklanib davom etar, xotunning tovushi kesilib-kesilib, hiqqi tutqan kabi chiqar edi. Yana diqqat bilanrak tingladi: bu yig‘i kelinchakning uyidan eshitilgan kabi bo‘lar edi…
Yuragi o‘ynadi.
Darrov darchani ochib u havliga kirdi, oyog‘ining uchi bilan bosib kelib sekingina kelinining uyiga yaqinlashdi.
Yig‘i uydan eshitilar edi.
Yana quloq berdi.
Tovush kelinining tovushi edi.
Shundan keyin kampir hech o‘ylab turmasdan to‘g‘ri eshikni itardi: eshik ochuq edi, kirdi.
Ichkaridan:
– Voy! Kim? Kim u? – deb bir horig‘an tovush chiqdi-da, tindi…
Yarim ovrupovori yig‘ishtirilg‘an bir uyda ikki kishilik katta sim karavotka yaxshi, qalin joy soling‘an. Pastgina bir javon ustida 20 nchi chirog‘ yonib turar edi.
Qizil shohi ko‘ylak kiygan, qop-qora sochlari yerlarda sudralgan yosh kelin karavot yonida yig‘lab-yig‘lab qabarg‘an ko‘zlarini yengi bilan artib turar edi.
– Kelin, kim u yig‘lag‘an?
– …
– Kelin, siz yig‘ladingizmi?
– …
– Nimaga indamaysiz? Qodirjon qani?
Kelin javob bermasdan, indamay o‘rnidan turdi.
– Aylanay, kelin, nimaga yig‘ladingiz? Ayting, jon bolam!
Kelin to‘lg‘an, toshqan holda, kuchlik va qo‘rqinch bir tovush bilan: «Onajon!» – deb baqirdi va qayin onasi – kampirning quchog‘ig‘a otildi.
Kampirning quchog‘ig‘a boshini tiqib olib yana xo‘rsinib, yana to‘lub-toshib xiyla yig‘ladi.
– Onajon, men kechalari uy poylash uchun kelin bo‘lub keldimmi?
– Yo‘q, aylanay, bolam, Qodirjon qani?
– Qodirjonni so‘ramang, onajon. Mana, kelin bo‘lub kelganimga bir yarim oydan oshqan bo‘lsa, shu bir yarim oyning ichida ikki kechagina birga bo‘ldik… Boshqa kunlarda har kecha kuta-kuta tong otdirib yuboraman. Shuncha kun chidab kelib-kelib mana bu kun o‘z qadrimga o‘zim yig‘lab yubordim. Qandoq qilay? Men odam emasmi?..
Kampirning qarig‘an, qurug‘an ko‘zlariga yiroq-yiroq yerlardan ikki tomchi yosh keldi. Butun tanini, butun a’zolarini bosib, ezib, sidirib kelgan u ikki tomchi yoshni yengi bilan artkandan keyin:
– Otasi ham shundoq, qizim… – dedi.
Shu so‘zdan so‘ng ikkalasi ham uzoq vaqt jimjit bo‘lub qoldilar.
Kampirning ko‘z yoshi kabi zaharlik yuzlari uzulub tashlang‘an guldek so‘lg‘an, toshdek qattig‘ bag‘ri ortiq darajada yumshag‘an, ko‘nglida kuchli marhamat hissi uyg‘ong‘an edi.
Kelinning qizarg‘an, charchag‘an, og‘ir qayg‘ig‘a tilmoch bo‘lub turg‘an ko‘zlariga tikilib qarab turg‘andan so‘ng onalar muhabbati bilan ko‘zidan o‘pdi:
– Endi sen menim o‘z qizim bo‘lding, endi senga sira ozor bermayman. Endi sen ham kunduzgi ishlarni esingdan chiqarib yubor! – dedi.
Kelin ko‘zlarida bir oydinliq, bir sevinch ko‘lankalari o‘ynag‘ani holda boshini ko‘tardi, ikki qo‘lini kampirning yelkasiga tashlab turub:
– Onajon, men unga xafa bo‘lmayman. Menim yosh umrim, guldek yoshlig‘im kechalari sarg‘ayib o‘tmasa edi!.. – dedi.
Xuddi shul choqda ochiq turg‘an eshikdan o‘lgudek mast, tentiraklanib Qodirjon kelib kirdi. Uni ko‘rishlari bilan ikki alamzada birdan:
– Ana, keldi! – deb yubordilar.
Ularning bu jonli qarshi olishlarig‘a javob o‘rnida Qodirjon:
– Gde, gde moya Anna, gde moya Annushka? (Qani Anna, qani menim Annaxonim, a?) – dedi va «gup» etib obrezga yiqildi…

1922$kitap$, 513) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 8, $kitap$Seni ko‘p ko‘rmasun$kitap$, $kitap$(Farg‘ona hayotidan)

– Hah, Tangrimga shukur-ah, uxlab ketdi! – dedi va eski to‘shaklar orasida to‘lub-toshib uxlab yotqan bolasig‘a ona muhabbati bilan uzoq-uzoq tikilib qarag‘andan keyin: – Jindak mizg‘ib olay! – dedi va boshini sekingina bolishg‘a qo‘ydi.
Bu kattagina bir qishloqda o‘tub yotqan bir ro‘zgor, u bolasini uxlatqan Xadichaxon degan yosh bir juvon. Uxlab yotqan bola bo‘lsa uning kichik o‘g‘li Ishoqjon edi.
Ishoqjonning otasi Roziqjon o‘sha qishloqliq bir dehqon yigit bo‘lub, to‘rt-besh tanob yerga o‘zi ishlab besh-olti yildan beri shu ro‘zgorni aylantirib kelar edi.
Ro‘zgor katta emas: bir xotuni, bir onasi, ikki bolasi va bir o‘zidan iborat kichkinagina bir yig‘in edi.
Inqilobdan bir-ikki yil burun, yangi uylangan vaqtlarida, ro‘zgorlari yaxshi, tinch, bir xilgina o‘tub turub edi.
Inqilob bo‘lub, mana bu ichki urushlar boshlanib, yurt urush maydonig‘a aylangandan keyin tolag‘a chiqub dehqonchiliq qilish qiyinlashib, ro‘zgorni kaldiratib olib borish ham juda og‘ir bo‘lub qoldi.
Shunday bo‘lsa hamki, yosh, g‘ayratlik, lokin yoshlig‘idan beri tinchliqni sevib katta bo‘lg‘an Roziqjon kuch va quvvatini, g‘ayrat va harakatini birga o‘n oshirib bir qarich tuproq ustida ishladi. So‘ng choqlarg‘acha ro‘zgorni tebratib keldi.
Ro‘zgorning ichki hojatlari uchun ikkita sog‘im sigir, bitta qo‘shchi ot ortdirdi.
Shunday qilib, bu turmush o‘tkan yili shu choqlarg‘acha bir xilda davom etib keldi.
Bultur shu vaqtlarda Roziqjon o‘… xuftongacha toladan qaytmasdan kechikib qoldi. Xadichaxon zamonaning tinchsiz vaqtlarida erining kech qolishidan qo‘rqsa ham, «Bugun o‘roqni bo‘lsa, narigi jugari tomong‘a suv bog‘lamoqchi edi», – deb shu bilan o‘zini yupatdi.
Yarim kecha – sahar bo‘ldi. Roziqjondan xabar bo‘lmadi. Xadichaxon bilan qari kampir og‘ir bir iztirob ostig‘a tushkan edilar.
Eshikni qoqdilar.
Eshik ochmoq uchun chiqib ketkan kampir «voy, bolam»lab yig‘lab kirdi. Ko‘ngli buzulg‘an Xadichaxon irg‘ib tashqarig‘a chiqishi bilan uch erkakning qo‘llari ustida qora qong‘a bo‘yalib yotqan Roziqjonni ko‘rdi.
Bir nafas to‘qtadi, na yig‘i keldi, na boshqa, boshi qotdi. Keyin o‘likni bo‘yraning ustiga qo‘yib ketayotqan kishilardan:
– Voy, bu nima gap? – deb so‘radi. Qishloq kishilari shoshilmasdan, hovliqmasdan, vazminlik bilan:
– Kelinbu, toladan kelayotib yo‘lda beklar otib ketibdur… – deb javob berdilar…
Munga bir yil bo‘lub o‘tdi.
Roziqjon esdan chiqayozib qoldi. Xadichaxon bolasi Ishoqni uxlatib bo‘lub o‘zi bolishqa boshini qo‘yg‘an vaqtida Roziqjon xayolig‘a tushdi. Undan keyin uxlay olmay uzoq-uzoq o‘ylanib yotdi.
Kun chiqqan, tig‘lari panjara orqali cho‘zulub uy ichiga kirganlar edi. Uxlay olmadi, turdi. Bolasig‘a yana bir tikilib olg‘ach boshiga kalta kamzulini yopinib to‘ppa-to‘g‘ri ko‘chaga chiqdi. Besh qadam yurub chap qo‘ldag‘i tor ko‘cha bilan tolag‘a chiqdi. Tolada ishlab yotqan dehqonlarg‘a qarab Roziqjonni tugalgina eska solmoqchi edi.
Bu yil birmuncha yerga paxta ekilgan, ana u Turdiali o‘z yerida paxta chopib turadur. Tutning tagiga o‘t yoqib kichkina chovgunchani qaynatib qo‘yg‘an, to‘nini tutqa ilgan…
Oh, agar shu Roziqjon bo‘lsa edi, choydishni qo‘yub choy damlab, zog‘ora non bilan olib chiqar edi…
Ko‘ngli to‘ldi. Ko‘ziga xohlar-xohlamas bir necha tomchi yosh keldi. Ko‘z yoshlarini kir-mog‘or yengi bilan sekingina artib yana uyga qaytdi.
Ko‘cha tarafdagi eshikni ochib ichkariga kirishi bilan kampir yo‘luqub:
– Sobirjonni ikki xurmacha qatiq berib shaharga yubordim, «Darrov sotib bir qadoq-yarim qadoq go‘sht olib kel!» – dedim, bolam bechora ketdi, – dedi.
Kelinning aqli tolada, bir vaqtlar tolani yashnatqan Roziqjonda edi. Anglar-anglamas bir aft bilan, bo‘shangg‘ina, eshitilar-eshitilmas qilib:
– Yaxshi qilubsiz, – dedi.
Shu bilan indamasdan uyga kirib ketdi.
Peshin bo‘ldi, kech kirdi, Sobirjondan darak bo‘lmadi. Kampir bilan kelin talvasag‘a tushdilar. Darhol qo‘ni-qo‘shnig‘a xabar berib qo‘shnining katta o‘g‘li Xolmatni otqa mindirib shaharga yubordilar.
Xolmat u kecha qaytmadi.
U kechani kampir bilan kelin bir do‘zax azobida o‘tkazdilar, choy ham ichmadilar, ovqat ham yemadilar.
Ertasi kuni erta bilan Sobirjonning o‘ligini ko‘tarib Xolmat keldi.
Yig‘i-sig‘i orasida so‘rag‘anlarg‘a Xolmat yigit sira pinagini buzmasdan:
– Shaharda otish bo‘lg‘an ekan, daydi o‘q tekgandur yo armanilar otib-otib ketkandur, – deb javob berdi.
Xadichaxon yigirma uchga qadam bosqan.
Lokin hech kim uni yigirma uchda demaydur, bilmagan kishilar uni qari juvon, o‘ttiz beshlarga kirgan bir xotun deydurlar.
Uning aqlu hushi ham joyida emas, qishloq bolalari «Xadi jinni» deb ot qo‘yg‘onlar. Muning ahvolini yaxshi bilgan kishilarning hamma vaqt unga rahmlari keladur, «bechora juvon» deydurlar.
Bechora juvonning kichik o‘g‘li Ishoqjon ham kasal. Munday zamonada tabib, doru-darmon ham topilmaydur.
Bechora juvon bezgak changalida qaltirab yotqan bolasini zaharlik ko‘z yoshlari to‘kub turub qurub-qotib ketkan bag‘rig‘a bosadur-da:
– Bittayu bittam, yolg‘uz qo‘zichog‘im, Xudoyim senigina ko‘b ko‘rmasun!.. – deydur. Va tiqilg‘an, bo‘g‘ulg‘an nafasi bilan uzulub-uzulub yig‘laydur…

1924$kitap$, 440) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 9, $kitap$Taraqqiy$kitap$, $kitap$Shuning bilan taraqqiy qilib bo‘lurmi?
Hali kun butkul yotib ko‘runmay ketgani yo‘q edi. Hali biz turg‘an to‘rt yog‘i baland devollik qal’a kabi havliga xiyla qorong‘i tushub qolg‘an bo‘lsa-da, yonimizdag‘i masjidning qari, quloch yetmas qayrag‘ochining uchida kunning bir quchoq qadar shu’lasi o‘char-o‘chmas bo‘lub turar edi.
Ilhom bir marta soatiga, yana bir marta masjid qayrag‘ochining uchiga qarag‘andan so‘ng:
– O‘rtoqlar, uje vremya, – dedi.
Men o‘zim bilib turub yana nimagadir so‘radim:
– Xo‘sh, qayerg‘a boramiz?
– Kartinaga!
Men Ilhomning odatini yaxshi bilar edim, shuning uchun uning so‘zi bilan kartinaga chiqmoqni istamas edim. Lekin Ilhomga indamasdan Salohiddinga qarab:
– Saloh, kartinaga chiqishg‘a sira tobim yo‘q, boshqa bir yerga boraylik, – dedim.
Saloh so‘radi:
– Mayli, bo‘lmasa, qayerg‘a boraylik?
– Boramiz biror yerg‘a.
– Sirkga borayliqmi?
– Unda nima bor?
– Tansa…
– Kartinadan qochqan kishi «tansa» uchun sirkg‘a boradimi?
Bizning so‘zimizni diqqat bilan ta’qib qilib turg‘an Ilhom birdan o‘rnidan turub:
– Nu, o‘rtoqlar, voprosni men reshil! – dedi.
Biz so‘radik:
– Xo‘sh, qandog‘?
– Samiy yaxshi maslahat: shul yerg‘a boramiz – gorodskoy sadga, ov qilamiz, ov!
Saloh menga qarab xohlar-xohlamas:
– Yo‘q-ey, yaxshi emas, – dedi.
Ish bu darajaga yetib, har kimning fikri bilingandan keyin men ham tilagimni ochib aytdim:
– So‘fi boboning oldig‘a kiramiz. «O‘rus keldi»da* bo‘lg‘an gaplardan, o‘shal vaqtdag‘i xonlarning, beklarning qilg‘an ishlaridan gapirib beradi, eshitib chiqamiz. So‘fi bobo Qo‘qon xonlari bilan Buxoro amirlari orasidag‘i behuda g‘alvalarni juda yaxshi biladi, bir eshitar edik, – dedim.
Saloh birdan e’tiroz qildi:
– Shu ham gapmi? Eski, miyasi churugan boboylarni laqillatishdan nima foyda?
– Foyda, asli, shunda. So‘fi bobo jonlik bir tarix, – dedim.
Bu so‘zimga ikkalasi ham barobar e’tiroz qildilar:
– Shuning bilan taraqqiy qilib bo‘ladimi?
Kartinaga chiqdiq.
Lokin kartina qolib ketdi, boqchada ov qilib yurubmiz.
Men ko‘b bo‘shang, Xudo urg‘an ekanmankim, shu «hunar»ni hech o‘rgana olmadim.
O‘rtoqlarim har bir o‘tgan «etaglik»ning* orqasidan seldek «shirin so‘zlar» (kampiliment) yog‘dirg‘anda, men uyalib, qizarib yerga qarayman.
Munga Ilhomning achchig‘i keldi:
– Shu ham qiliqmi? Bir oz ochilsang-chi. Qizarg‘anini…
Menim uzurim katta:
– Qanday qilay? O‘rganmaganman.
Bunga ham barobar e’tiroz:
– Shuning bilan taraqqiy qilib bo‘lurmi?
* * *
Saloh bilan biz iskamiyada o‘lturamiz.
Birdan uchtasini yetaklab Ilhom keldi. Og‘zidan mazalik va mazasiz gaplar seldek yog‘adir.
Bittasini darrov Saloh qo‘ltuqladi. Bittasi Ilhom bilan qoldi, qora ko‘ylakligi menga yaqinlashdi.
Men qizarib turibman.
Ilhomning achchig‘i keldi:
– Turishini… turishini! Nu, ushlashing! Nimaga qarab turasiz? Nu, vozmite, nu…
Titradim, sekingina borib qo‘ltiqladim.
Ketib boramiz.
Ular ikkalasi og‘izlariga nima kelsa so‘zlaylar, gapiralar, qizlarning kulgisi dunyoni bosdi.
Men gapirmak istasam ham hech bir kishiga munosibroq gap topolmayman.
– Nu, molodoy chelovek.
– …
– Chto novogo?
– …
Qora ko‘ylaklik Salohga qarab:
– Slushayte, pochemu on nichego ne govorit? – dedi.
Saloh menga:
– Hoy, gapirsang-chi, pes! Nima bo‘ldi senga? – dedi.
– Nima gapiray?
– Kartushka, sabzi, piyoz, oshqoboq… nima bo‘lsa ham.
– Shularni gap qilib gapiradimi?
Bu so‘zimga Ilhomning juda achchig‘i keldi:
– Shu pesni nimaga olib chiqdik? O‘o‘daymay o‘lsun. Shu ham insonmi?!
– Ha, insonlik qandaqa bo‘lar ekan, bo‘lmasa? Insonlik etagbozlik, har soatda bir gul iskash ekanmi?
Bu so‘zim Ilhomga boshqacha ta’sir etgan ekankim:
– Ha, o‘lmang, shunday shirin so‘zlarni bilar ekansiz, shu so‘zlarni yoningizdagig‘a aytmaysizmi? Muncha uyatchanlik, bu nima?
Bunga Saloh qo‘shdi:
– Shuning bilan taraqqiy qilib bo‘lar ekanmi?

1924$kitap$, 326) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('cholpon-hikoyalari', 'uz', 10, $kitap$Qurboni jaholat$kitap$, $kitap$Eshmurod o‘z uyida o‘turub ediki, birov eshik qoqdi. Eshmurod eshik oldiga kelub:
— Kimdir?
— Men.
— Sen kimsan?
— Men Mo‘minjon.
— Voy, Mo‘minjon ekan-ku,— deb eshikni ochub, Mo‘minjonni mehmonxonaga olub kirdi. Xizmatchini chaqirub, choy-non olub kelishga buyurub yubordi. Mo‘minjon yoshligidan o‘g‘irliqg‘a odat qilub kelg‘anidan mehmonxonaning qozug‘iga osilgan soatga tikildi. Ul soatni mundan bir-ikki hafta muqaddam Eshmurodning otasiga bir yaqin do‘sti hadya qilgan edi. Eshmurod oni yaxshi ko‘rub otasidan so‘rab olgan edi.
— Xizmatchi:
— Havlida non yo‘q ekan, emdi nima qilaman?
Eshmurod:
— Bo‘lmasa men oqcha beray, ko‘chadan olib kel!— deb yonini axtardi, oqcha yo‘q. Mehmonxonaning yonidagi uydan oqcha olub chiqmoqchi bo‘lub o‘rnidan turdi. Shul holda ko‘zi soatga tushub, oni berkitub qo‘ymak uchun qozuqdan olub, uyga olib kira boshladi.
Mo‘minjon:
— Soatni qayerga olub borasiz?
Eshmurod:
— Bu yerda tursa bolalar buzub qo‘ymasun, deb sonduqg‘a solub qo‘ymoqchidirman.
Mo‘minjon:
— Xo‘b yaxshi, ehtiyot qilmak kerak.
Eshmurod uyga kirub, soatni sondiqg‘a solub, oqcha olay deb turub ediki, Mo‘minjon «Sizni birov chaqirdi», deb ovoz qildi. Eshmurod uydan chiqub:
— Kim chaqirdi, qayerda chaqirdi?
Mo‘minjon:
— Bilmadim, ichkari havlidan volidangiz chaqirganga o‘xshaydir.
Eshmurod kirib qaramak uchun uyga kirub ketdi. Mo‘minjon tezlik ila uyga kirdi. Sonduqning og‘zi ochiq qolg‘on edi, soatni olub qo‘ynig‘a urdi. Yana chiqub, bilmas kishi bo‘lub o‘z joyiga o‘lturdi.
Eshmurod:
— Hech kim chaqirmagan ekan, xayr, ko‘chadagi tovushlardir,— deb uyga kirub, oqchani olub xizmatchiga berdi. Sonduqni yopub chiqdi va soat o‘g‘irlanganidan ham xabari bo‘lmadi. Shul holda xizmatchi ham choy-non olub keldi. So‘ngra ikki do‘st o‘rtalarida suhbat boshlandi. Eshmurod:
— Og‘ayni, men shu holda yashayversam hayvondan farqim bo‘lmas. Endi otamdan bir ish qilub ruxsat olub, Rusiya maktablarining biriga kirub o‘qumoqchidirman. Siz nima deysiz?
Mo‘minjon:
— Ey, o‘rtoq, o‘rus maktabida o‘qub nima foyda qilasiz? Mana, otangiz xotun olub beradilar. O‘zingiz rohat qilub madrasada o‘qub yotasiz.
Eshmurod:
— Ey.. Hozirgi madrasalarimizning ahvoli o‘zingizga ma’lum-ku, men o‘qub nima foyda topardim?
Mo‘minjon:
— Men o‘qishini aytmayman, rohatlarini aytaman. Xohlasangiz o‘qiysiz, xohlagan vaqtda rohat qilasiz. Sizga nima?! O‘rus maktabida o‘qub zakunchi bo‘larmidingiz yo duxtur bo‘larmidingiz yo yer o‘lchaydirgan zemlemer bo‘larmidingiz?
Eshmurod:
— Menga undoq so‘zlarni so‘ylamasdan durust bir maslahat bering. Har kim istiqbolni o‘ylamog‘i kerak.
Mo‘minjon:
— Mana, mana, o‘rus maktabida o‘qusangiz shundoq istiqbol-mistiqbol degan o‘ruscha so‘zlarni o‘rganasiz, yana tovoq-qoshuqlarni o‘qiysiz. Bo‘lmasa nima bo‘lar edingiz?
Shul holda eshik qoqildi. Eshmurod chiqub eshikni ochub ko‘rsa, biri o‘zining otasi, yana biri otasining do‘sti Nazarali so‘fi edilar. Eshmurodning otasi Nazarali so‘fini mehmonxonaga olub keldi. Eshmurod yanadan choy-non oldirub kelub qo‘ydi. Hammalari biroz undan-mundan so‘ylashub o‘turdilar. Osh suzilub keldi.. Eshmurod uyga kirub yangi kelgan gazitani o‘qumak ila mashg‘ul edi. Osh yegani ham kelmadi. Alar oshni yeb bo‘lgandan keyin Mo‘minjon zarur ishi bo‘lgani uchun alardan ham Eshmuroddan ruxsat olub havlisiga ketdi. Eshmurod ani jo‘natib yana uyga kirub gazita o‘qub o‘turgan ediki, otasi chaqirub:
— Uyda nima qilasan, buyoqg‘a chiq! Ishim bor.
— Gazet o‘qub o‘lturubman.
— Ey, axmoq! Gazitchilarning ishi hammavaqt aqcha topmoq. Gazitning so‘zini to‘g‘risi bo‘lmaydir, hamma yolg‘on narsalar. Bor uydan «Jangnomai Ahmad Zamji»ni olub chiqub bizga o‘qub ber!
Bechora Eshmurod otasining so‘zini qaytarolmasdan noiloj oni olub chiqub ikki-uch varaq o‘qub berdi. Aning savobini Ahmad Zamjining arvohiga bag‘ishlab kitobni yopdilar.
Nazarali so‘fi Eshmurodning otasiga qarab:
— Kechagi soat qani?
— Qaydam… Kecha Eshmurodga berub edim. Hoy, Eshmurod, soating qani?
— Ertalab sizdan keyin uyga olub kirub sonduqg‘a solub qo‘ygan edim.
Nazarali so‘fi:
— Barakallo! Barakallo! Otasidan ham bolasi pishiq, oh.
Eshmurod uyga kirub sonduqni qaradi. Soat yo‘q. Nihoyatda xafa bo‘lganidan yuzida qoni qolmadi. Tashqari chiqub sekin tovush ila:
— Ertalab sonduqg‘a qo‘ygan edim. Yo‘q…
Nazarali so‘fi:
— Kim olardi?.. Tag‘in boyagi bola olgan bo‘lmasun!..
Eshmurodning otasi:
— Ey, jinni bo‘ldingizmi? Eshon domlaning o‘g‘li bo‘lub turub birovning narsasini olarmidi?!
Nazarali so‘fi fotiha o‘qub:
— Xayr, endi hech boki yo‘q, topilub qolar. Men ketaman,— deb o‘rnidan qo‘zg‘alub chiqub ketdi.
Eshmurodning otasi Eshmurodni qulog‘idan burab uyga olub kirub sonduqni qaradilar. Eshmurod bechora- ning so‘ylamakg‘a ham tili tutulub qolgan edi. Otasining nihoyatda achchig‘i chiqub Eshmurodni urub tashladi.
Eshmurod avvalda bir kaltak yemagan edi. Bu ishga nihoyatda xafalanub uyiga kirub yotdi. Shundan og‘rub qolub bir oy butun betob bo‘lub yotub oldi.
Eshmurod bir oydan so‘ngra biroz sihatlandi. Lekin kecha-kunduz o‘ylar ediki, shul jaholat va nodonlikning uyasi bo‘lgan havlisidan qochub, boshqa bir shaharga borub o‘qusun. Nodon otasining rayiga qarab ilmdan bebahra holda hayvon bo‘lub qolmakning yomonligini bilsa ham, ilojsizlikdan sabr qildi va ko‘nglidagi xafaliklarin tarqatmak uchun qo‘liga gazitani ushlab qo‘shnisi mingboshining boqchasiga chiqdi. Mingboshining boqchasi o‘z shahridagi bog‘chalarning eng birinchisi bo‘lub, har kimga kirmakg‘a izni om berilgan edi. Eshmurod shunda iskamiyaga o‘turub gazitani o‘qiy boshladi. Gazitaning qay yeriga qarasa turkistonli bechoralarning ilmsiz va hunarsiz holda maishat qilganlariga taassuf qilub yozadir. Yana diqqat… Yana xafalik…
Bu bizning Turkistonimiz g‘aflatdan uyg‘onurmi? Yo‘qmi? Biz bunday holda bo‘lsak bitamiz… inqiroz topamiz…
O‘quganlarimizni kofirga hukm qilamiz. Ammo o‘z bolalarimizning odati vahshiyonalariga deyar so‘zimiz yo‘qdir. Biz bu holda bo‘lsak kishi qatoriga sanamaylar. Yevrupolilardan odati qabihalarin kasb qilurmiz. Ammo madaniyat, funun va sanoi’lariga ko‘z yumub tururmiz. Biz odam bo‘lmaymiz… bitamiz… inqiroz bo‘lamiz… Oh, jaholat!!! Bitduk, bitduk… O‘lduk, ti rilmaymiz…
Shul holda birdan qulog‘iga birov chaqirgan dovush keldi. Atrofiga qarasa, yonida mingboshining o‘zi turubdir. Eshmurodga qarab:
— Nima ish qilub turursiz?
— Taqsir… bugun kelgan gazitni o‘qub o‘turubman.
— Gazitda saylov to‘g‘risida hech nima demaganmi?
— Taqsir… degan, degan.
— Bo‘lmasa qani o‘qub bering!
Eshmurod mehmonxonaga borub o‘qub berub o‘turgan edi. Qo‘shnisining bir besoqol bolasi Eshmurodni chaqirgani keldi. Mingboshi besoqolni ko‘rib gazit va saylovlarni yodidan chiqardi. O‘run ko‘rsatub o‘tquzub, choy olub chiqmoq uchun uyga kirub ketdi. Boyagi besoqol mingboshining qozuqda osilinub turgan oltun soatini o‘g‘irlab qo‘yniga urdi. Eshmurod gazitaga mashg‘ul bo‘lub turganidan ko‘rmay qoldi. Mingboshi uydan chiqg‘on edi,, Eshmurod choyga ham qaramasdan ruxsat olub o‘z uyiga chiqub ketdi. Oradan bir-ikki kun o‘tdi. Uyda ota-onasi ham yo‘q ediki, Eshmurodning uyiga qorovil-mirshablar bosub kirub, Eshmurodni soat o‘g‘risi deb ayblab qamamoqchi bo‘ldilar.
Eshmurod ko‘b xafalandi, aqldan ozub, o‘z-o‘zini o‘ldurmakka qaror berdi. Bir toponcha tobdi. Devorga xat yozub qoldirub ko‘kragiga ikki martaba otdi. Shul vaqt jon taslim qildi. Pristo‘flar kelub ko‘rub do‘ktur chaqirub boqdilar. Na foydaki, bechora Eshmurod o‘ldi… Jaholatga qurbon bo‘ldi…
Bir-ikki oydan keyin soat o‘g‘irlagan besoqol bolaning uyiga o‘g‘rilar kirub ushlandilar. O‘g‘irlangan mollar ichida besoqolning mingboshidan o‘g‘urlagan soati ham bor edi. Emdi haqiqati bilindiki, mingboshining soatini o‘g‘urlagan Eshmurod bo‘lmay, Eshmurodning qo‘shnisining besoqol bolasi ekan. Bechora Eshmurod esa jaholatga qurbon bo‘lgan ekan.$kitap$, 672) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- baxtsiz-kuyov (5 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('baxtsiz-kuyov', $kitap$Abdulla Qodiriy$kitap$, array['tiyatro', 'klasik']::text[], '#3A2A22', '#F4EAE2', null, $kitap${"uz": "Abdulla Qodiriyning to‘rt pardalik fojiasi (1915): qarzga botib to‘y qilgan yigit Solihning ayanchli taqdiri. Qo‘shimcha: «Quyosh bilan ham kurashaman» hikoyasi.", "tr": "Abdullah Kadiri'nin dört perdelik trajedisi (1915): düğün için borca giren genç Salih'in acı sonu. Ek olarak 'Güneşle Bile Savaşırım' öyküsü. Bahtsız Damat.", "en": "Abdulla Qodiriy's four-act tragedy (1915): young Solih drowns in debt to pay for his wedding. Also includes the story \"I Will Fight Even the Sun\"."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('baxtsiz-kuyov', 'uz', $kitap$Baxtsiz kuyov$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'baxtsiz-kuyov' and lang = 'uz' and idx >= 5;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('baxtsiz-kuyov', 'uz', 0, $kitap$Baxtsiz kuyov: birinchi parda$kitap$, $kitap$Teyotr risolasi

Turkiston maishatidin olingan to‘rt pardalik foji’a

O‘YNOVCHILAR:
Solih — 25 yashar, kuyov bo‘ladurg‘an yigit.
Abdurahim — 45 yashar, Solihning amakisi.
Fayziboy — 50 yashar, Solihning qaynotasi.
Domla-imom — 50 yashar.
Ellikboshi — 35 yashar, yangi fikr.
Boy — 45 yashar, Solihga pul beruchi, ijaraxo‘r.
Rahima — 16 yashar, Solih oladurg‘an qiz.
Pristuf va mirshab



Mehmonxona, o‘ngda kiradurgan eshik, so‘lda bir teraza, qozuqlarda chopon, salla, belbog‘ va shunga o‘xshash nimarsalar, mehmonxonaning ostiga namat solingan, Solih kichikroq ko‘rpacha ustida oldiga dasturxonda non, bir choynak choy qo‘yub, nondan yeb, choydan ichib o‘lturar, bir ozdan so‘ng Abdurahim kirar.
ABDURAHIM — (kirar yo‘talub)
SOLIH — (Abdurahimga qarab, sakrab o‘rnidan turub) Assalomu alaykum, keling, amaki (Abdurahimni muloqotiga uch-to‘rt qadam yurar).
ABDURAHIM — Vaaleykum assalom (qo‘l olishub, esonmi, omonmi so‘zlari bilan hol-ahvol so‘rashurlar).
SOLIH — Qani, amaki, ko‘rpachag‘a o‘lturing! (qo‘li bilan iiyurat qilur).
ABDURAHIM — Xo‘b, xo‘b, choying ham bor ekanmi? O‘zing ham o‘ltur (o‘lturarlar), omin, Alloh ishingg‘a rivoj bersun, Allohu akbar (fotiha o‘qurlar).
SOLIH—Xush kelubsiz, amaki nechuk xudo yarlaqadi, kelin oyim, ukalarim, eson-omon yurubdilarmi? Qani, nong‘a marhamat qiling (choy quyar).
ABDURAHIM — Xushvaqt bo‘l, Xudog‘a shukr, hammalari salomat, yangang senga ko‘b salom deb yubordi, bu kun seni to‘g‘ringg‘a bir gap chiqib qoldi. Senga ma’lum qilay. yana o‘zingni ko‘b vaqtdan buyon ko‘rganim yo‘q edi, ko‘rib ham kelay, deb keldum (non tanovul qilur).
SOLIH — (choy berub) Juda yaxshi, men ham sizni sog‘ingan edim.
ABDURAHIM — (piyola qo‘lida) Uyingg‘a borub kelsang bo‘lmaydimi? Necha zarur gaplar bo‘ladir, borasan deb ko‘z tutaman, bormaysan, har kuni bormasang ham besh-olti kunda bir borub tursang, ishing qoladurmi?
SOLIH — Aytkaningizdek necha bora bu kun borayin deb o‘ylayman, o‘zingizg‘a ma’lum, birovning xizmatkori bo‘lgandan keyin qiyin bo‘lur ekan, boraman degan kunim xo‘jayin ish buyurub qo‘yadir, borolmay qolaman. Kecha-kechasi, hovlig‘a borub yotib kelsam bo‘ladur-ku, hovlida yolg‘uz o‘zim yotkani zerikaman, yana orasi uzoq yo‘l, bul yerda birga ishlaydurg‘an og‘a-inilar bor, har kechasi birga gaplashib yotib, birov-birovimizg‘a o‘rganishib qolganmiz, ulardan ajragim ham kelmaydur.
ABDURAHIM — Xayr, undoq bo‘lsa, sendan so‘raydurgan gapim bor, agar xo‘b desang aytaman (piyolani bo‘shatub, Solihga berub). Menga choy berma, uyda juda ko‘b ichib keldum.
SOLIH — Xayr, qani nima gap ekan, so‘ylang eshitay?
ABDURAHIM — So‘zim shulki, ota-onangning o‘lganlarig‘a to‘rt yil bo‘lub qoldi, shundan buyon shu xo‘jayiningda xizmatda yurubsan, qancha oqcha yig‘ding?
SOLIH — Oqcha yig‘olganim yo‘q, topkan pulim o‘z harajatimga ketub turibdur.
ABDURAHIM — Solih bolam, aytaber, o‘ylamaki amakim mendan so‘rab olur deb, oqchang o‘zingg‘a buyursin, ko‘rqma!
SOLIH — (Erga qarab, ozroq o‘ylab) Uch yuz so‘mg‘a yaqin oqcha yig‘dim.
ABDU RAHIM — Balli-balli, barakalla o‘g‘lum, shul zamonda xo‘b yig‘ibsan-da (bir oz so‘zdan to‘xtab). Men seni sirtingdan necha vaqtdan buyon, otangning oshnasi Fayziboy bilan qizini senga olub bermakchi bo‘lub so‘ylashub yurar edim. Bugun erta bilan mening uyimg‘a Fayziboy kelib, agar Solihga qizimni olub beradurgan bo‘lsangiz, vaqtliroq harakat qiling, bo‘lmasa bir boshqa sovchi kelub turubdir, qizimni Solihga olub bermasangizlar, kelub turgan sovchig‘a quda bo‘lub qolsam ham ehtimol, dedi. Men unga bo‘lsa, Solihdan so‘rab, kechqurun javob beray, deb munda keldim, men sendan qancha oqchang bor, deb so‘raganimning sababi shul edi, mana, alhamdulilloh muncha oqchag‘a molik bo‘lubsan. Uylanib, uyingda ota-onangning chiroqlarini yoqsang, alarni arvohlari mendan ham ko‘broq sendan xushnud bo‘lur edi, yana o‘zing hovlida yolg‘uz yotolmayman deysan, xotun olgandan so‘ng zerikmay, hovlida yotadurgan bo‘lasan. Fayziboyni o‘zing yaxshi bilasan, dasturxonlik, obro‘lik, ham qizig‘a ko‘b mol qiladurg‘an odamdur. Endi menga, xo‘b, bo‘ladi, deb javob bersang, ertaga mahalladan ellikboshi va domla-imomni olub, Fayziboynikig‘a borub, fotiha ham, olug‘-solug‘larni gaplashib, birato‘lasiga to‘y bo‘ladurg‘an qilub kelaman, qani, nima javob berasan.
SOLIH — (Erga qarab, sukut qilur).
ABDURAHIM — Uyalma, bu so‘zim shari’atda bor gap.
SOLIH — (Abdurahimga qarab) Yo‘q, amaki, uyalganim yo‘q, hozirda xotin olaman, degan o‘y ko‘kragimda yo‘q, hozir vaqti emas.
ABDURAHIM — Nega undoq deysan, xotun olmoq farz va sunnat emasmi, xotun olmoqni vaqti-bevaqti bo‘ladurmi? Har kimg‘a vaqti bo‘lmasa ham sendek yigitg‘a zarurdur, xususan senga ham farz, ham qarzdir. Chunki uyingda hech kiming yo‘q, yana ikki-uch yil yursang, uyingni tom-devorini shikast-rextlarig‘a qaramasang, vayron bo‘lmog‘i muqarrardir. Uylangan vaqtingda uylaringg‘a qarab turarsan, mundan ham foydang bor.
SOLIH — Xo‘b, tuzuk, so‘zingiz to‘g‘ri. Bu so‘zlaringizg‘a juda ishonaman, lekin zamonamizda yomon bid’at, isroflar taraqqiy topkan, uncha-muncha oqchag‘a bu vaqtda uylanmak qiyin, meni oqcham boyagi aytkanim. Sizg‘a xo‘b, xotun olaman, uylanaman desam, Fayziboy mendan zamonag‘a muvofiq oqcha olsa, ul vaqtda men qarzdor-abgor bo‘lub qolsam, ish qanday bo‘lur, hozir avf etasiz, amaki?
ABDURAHIM — Voy, qo‘rqoq ekansan-ku, hozirgi zamonda qaysi bir yigit qarzdor bo‘lmay uylanyapti, ozroq qarzdor bo‘lsang, boshing omon bo‘lsa, sahalda qarzingni uzub qo‘yasan, yana Fayziboy ko‘b katta to‘y qilmayman, deydur, zamonani to‘yidek sendan ko‘b oqcha ketmasa kerak, bu senga xo‘b qulaydur, xo‘b deyaver.
SOLIH — (oz o‘ylab turub) Xayr, qarzdor bo‘lub qolamanda, o‘zingiz bilasiz amaki, sazangiz o‘lmasun? Otam o‘rnig‘a otamsiz, nima qilsangiz ixtiyor o‘zingizda.
ABDURAHIM — Ana endi o‘zingg‘a kelding, barakalla, balli, men bukun Fayziboyg‘a xabar beraman, ertaga ellikboshi, domlaimom bilan fotihag‘a ham olug‘-solug‘ga kelamiz deb. U l ham mahallasini kattalarig‘a xabar berub, taraddud qilib turar, Allohu akbar (o‘rnidan turub). Menga javob, vaqtlikroq Fayziboyg‘a xabar bermasam bo‘lmaydur.
SOLIH— (o‘rnidan turub) Ketasizmi amaki?
ABDURAHIM — Shundoq, endi omon bo‘l, mendan xo‘jayiningg‘a salom degin, xayr (chiqib ketar).
SOLIH — (bir-ikki qadam yurub) Xayr, bo‘lmasa mendan uydagilarg‘a salom ayting (xomushlik bilan o‘rniga kelub o‘lturar, xalqga qarab). Qanday gap bo‘ldi, shul zamonda kambag‘al kishini to‘yig‘a bir yarim ming so‘m ketub turgan ish, boshimda otam-onam yo‘qki, meni g‘amimni yesalar va men uchun harakat qilsalar. Oh yaratkan xudoyim, o‘zing ishimni to‘g‘rilamasang, men yetim bandangning kori og‘irdur (deb ko‘z yoshi qilub cho‘ntagidan dastro‘ymolini olub, ko‘zini artar).

Parda tushar$kitap$, 580) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('baxtsiz-kuyov', 'uz', 1, $kitap$Baxtsiz kuyov: ikkinchi parda$kitap$, $kitap$Fayziboyning mehmonxonasi, so‘lda kiradurgan eshik, o‘ngda ikki daricha, mehmonxona ostiga namat, sahnani uch tarafida rasmiy ko‘rpacha, bir qozuqda qo‘l sochuq, bir tokchada bir padnus non, yana bir padnusda tarelkalarda shirinlik mevalar, ustiga dasturxon yopilgan, yana bir tokchada to‘rt dona to‘n to‘yda beriladurgan, bir ozdan so‘ng mahallasining domla-imomi bilan Fayziboy kirar.
DOMLA-IMOM — Ha-ha, ish katta-ku, nima gap, men ham aytdim, bir gap bor-ku, Fayziboynikida, deb (tokchadagi to‘nlarga qarab), to‘y bo‘ladurg‘ang‘a o‘xshaydi, tokchada to‘nlar.
FAYZIBOY — Qani yuqorig‘a o‘lturing, taqsir, gaplashurmiz (to‘rga o‘lturarlar).
DOMLA-IMOM — Omin, Alloh ziyoda qilsun, Allohu akbar (fotiha o‘qurlar). Qani, gapiring?
FAYZIBOY— Ojizag‘a Abdurahimboy ellikboshi bilan fotihag‘a kelmakchi. yana olug‘-solug‘ qilinsa ham ixtimol, shu sababdan sizni chaqirub keldimki, yurt ko‘rgansiz, yurtdagi olug‘-solug‘larg‘a tushunub qolgansiz, meni tarafimdan gaplashsangiz deb.
DOMLA-IMOM — Ha, ha, ha, juda yaxshi bo‘lubdur, xudo ziyoda qilsun, Abdurahimning o‘g‘lini kuyov qildingizmi?
FAYZIBOY — Yo‘q, o‘lub ketkan akasining o‘g‘lini.
DOMLA-IMOM — Tuzuk, tuzuk Sobirboyning o‘g‘li Solihnimi?
FAYZIBOY — Shundoq, taqsir.
DOMLA-IMOM — Yaxshi qilubsiz. Mehnatkash, yetimlikda qattig‘chilikni ko‘b ko‘rgan yigit (shul vaqtda eshikdan Abdurahim ila ellikboshi kirurlar, salom berishub, domla-imom, Fayziboy o‘rinlaridan turub, kelganlar bilan ko‘rishurlar, Fayziboy mehmonlarga to‘rdan joy ko‘rsatub o‘tkuzar).
ABDURAHIM — (domla-imomga) Taqsir, bir fotiha o‘qub qo‘ying.
DOMLA-IMOM — (qo‘lini ko‘tarub) Omin, to‘y ustig‘a to‘ylar bo‘lsun, Allohu akbar (hammalari fotiha o‘qurlar).
FAYZIBOY — (o‘rnidan turub) Xush kelubsiz, mehmonlar.
HAMM ALARI — Xushvaqt bo‘ling, balli, rahmat.
FAYZIBOY — (mehmonlar oldiga dasturxon solib, tokchadagi padnuslarni kelturub qo‘yar, yana samovor padnusni, piyolalarni kelturub qo‘yub, samovor keltirmoqga chiqib ketar).
DOMLA-IMOM — (nonlarni sindirib qo‘yub) Qani, mehmonlar, nong‘a marhamat qilinglar (hammalari non tanovul qilurlar).
DOMLA-IMOM — (Abdurahimga qarab) Juda yaxshi g‘ayrat qilubsiz, eshitib, ziyoda xursand bo‘ldum.
ABDURAHIM — Shundoq bo‘ldi taqsir, men g‘ayrat qilmasam, Solihning hech kimi yo‘q, bir yoqda hovlisi buzulub ketmoqda, xotun olub bersam, uyig‘a qarab, hovlisini buzmasdan o‘lturar, deb o‘yladum.
DOMLA-IMOM — Shundoq, ko‘p savobg‘a dahldor bo‘lubsiz (Fayziboy samovor olib kirub quyub, choy quymoqqa boshlar, pardaning oxirigacha, o‘lturganlarga oz-ozdan choy quyub berib turar).
DOMLA-IMOM — Ellikboshi, bir fotiha qilub qo‘ysak, yaxshi bo‘lur edi (Fayziboyga qarab), siz nima deysiz?
ELLIKBOSHI — Juda yaxshi bo‘ladi.
FAYZIBOY — O‘zlaringiz bilasiz.
DOMLA-IMOM — Qani bo‘lmasa, qo‘lingizlarni ko‘taringlar (hamma.pari qo‘llarini fotihaga ochurlar) Omin, Alloh har ikkisining umrini uzoq qilib, qo‘shaqarutsun, serfarzand, serdavlat qilsun, Allohu akbar.
ELLIKBOSHI — (Fayziboyga qarab) Fayziboy aka, sizg‘a bir-ikki kalima so‘z aytaman, agar xo‘b desangiz?
FAYZIBOY — Xo‘b, qani, eshitay, so‘ylang (hammalari tinglarlar).
ELLIKBOSHI — So‘zim shulki, sovchigarchilik olug‘-solug‘i so‘ylashilmasa, chunki kuyov bo‘lmish yigit o‘zingizg‘a ma’lum, yetim, ham kambag‘al. Yana olug‘-solug‘ shari’atda yo‘q gap. Olug‘-solug‘ qilinsa, kuyovdan ko‘b oqcha olinsa, qarzdor bo‘lub qolsa, yaxshi emas, deyman. Keraklik narsalarg‘a ozroqqina oqcha olub, nikohlab bersangiz, shari’atdagi ish bo‘lur edi.
FAYZIBOY — Olug‘-solug‘ bo‘lmasa to‘y-to‘y bo‘ladimi? Mening ham boshimda bir qizim bor, orzu-havaslik dunyo, yaxshilab orzu-havas qilsam, degan niyatimda bor. (Domlaga qarab) Taqsir, bu kishining so‘zlari durustmi?
DOMLA-IMOM — Bu kishining aytkanlaridek qilsangiz xalqqa kulgi bo‘lasiz. Olug‘-solug‘ qilinmasa bo‘lmaydur. (Ellikboshiga qarab) Olug‘-solug‘ yurtning rasmi, buni qilmang demoqingiz ayb gap!
ELLIKBOSHI — Men shari’ati mustafo bo‘yincha ish tutilsa deb edim, gunoh o‘tkan bo‘lsa, afv etasizlar. Olug‘-solug‘ so‘ylashilsa, so‘ylashilsin. (Abdurahimga) Abdurahim aka, siz nima deysiz?
ABDURAHIM —O‘zlaringizdan gap qoladimi? Solihg‘a juda ham og‘ir bo‘ladurg‘an bo‘lmasun.
FAYZIBOY — (domlaga) Taqsir, qani, olug‘-solug‘ni yurtda xo‘b ko‘rgansiz, ham eshitgansiz, so‘ylang?
DOMLA-IMOM — Bo‘lmasa sovchigarchilik birla katta to‘yni bir qilub so‘ylaymizda, chunki yengilroq bo‘ladur.
FAYZIBOY — Yo‘q, boshqa-boshqa so‘ylansun.
DOMLA-IMOM — Hammasini bir qilaveramiz, osonroq bo‘ladur. (Abdurahim va ellikboshiga qarab) Men so‘ylay, sizlar yaxshilab tinglab turinglar, har ikki to‘yda besh yuz so‘m pul, o‘n besh qo‘y, bir ot, to‘rt botmon bug‘doy, to‘rt botmon brinch, kajavada mayiz, turshak, o‘n yashuk har xil qand va shirinlik, yigirma quyum holva, uch ming dona katta non, qozonda nisholda, qizlarig‘a o‘n bosh-oyoq kiyim, kimxob, duxoba, shohi, atlas, movut, chidagan, chit va boshqalar; har biridan ko‘ylak, kamzul va mazkurlarg‘a loyiq qimmatbaho ro‘mollar, yana uch dona paranji shohi, duxoba, adras, uch dona kavush-masxi, qavm-qarindoshlarig‘a, o‘zlarig‘a, zaifalarig‘a bosh-oyoq kiyim.
ELLIKBOSHI — Yo‘q, domla, juda oshirub gapurdingiz, yigitning holi o‘zingizg‘a ma’lum, jabr bo‘ladurgan bo‘lmasun.
FAYZIBOY — (domlaga qarab) Juda kam aytdingiz, men munga rozi emasman. Yurt urfi qayda, ha, ha, yana necha narsalarni qoldurdingiz. (Ellikboshiga) Yana sizning oshirub yubordingiz, degan so‘zingizg‘a hayronman.
DOMLA-IMOM — (Elshkboishga) O‘zingizning xabaringiz bor, Ahmadboy o‘g‘ullarig‘a qanday to‘y qilub, xotun olub berdilar. Bu ul odamning to‘yini uchqunidek ham emasku!!!
ELLIKBOSHI —Undoq isrofchi boylarni qo‘yabersangizchi, taqsir, hollari o‘zingizg‘a ma’lum, har kimdan qarzdor bo‘lub turub, qo‘llaridagi birovning oqchasini to‘y tomoshag‘a isrof qilib, puldorni pulini topib berolmay, sinib, mulk-ashyodan ajralub yotkanlarini ko‘rmadingizmi? Ularning to‘yshi to‘y demang, oxiri aza-ku, taqsir.
ABDURAHIM — (Fayziboyga) Kamayturing. Solihni bilasiz, hech nimasi yo‘q, yetim, mundaqanggi oshuqcha olaman demang!
FAYZIBOY — Hali men munga ko‘nmayman, domla juda kam aytub qo‘ydilar.
DOMLA-IMOM — (Fayziboyga) Mayli, kam bo‘lsa ham, chunki kuyovingiz yetim yigit, shuning uchun ortuqcha aytmadum, (Abdurahimga) Sizlardan bu pul va boshqa narsalarni olgani bilan o‘zig‘a sarf qiladur, hamyong‘a soladur, deb o‘ylamang?
FAYZIBOY — Men sizlarg‘a nom-banom tushunduray, so‘ragan g‘allalar to‘yni olishg‘a, ham nonig‘a ketadur. Qo‘y va otlar so‘yilub, yog‘-go‘shti oshga ketadur, buning ichida charlar, yuz ko‘rsatarlari ham bor. Pulg‘a mis asbob, ikki dona palak, ikki dona gulko‘rpa, sakkiz dona dorpo‘sh, qizimg‘a bo‘yuntumor, qo‘ltuqtumor, tillaqosh ziraklar, mundan boshqa mayda-chuyda narsalar bilan tamomlanadur. Nonlar bo‘lsa, to‘yg‘a kelganlarg‘a tarqatiladur, holva, boshqa narsalar ham. Endi tushundingizlarmi, menga mundan nima qoladur.
ELLIKBOSHI — Men sizdan so‘rayin, mis asboblar keraklik narsalar, munga ko‘b ketkandan bir yuz so‘m ketadur, palak, gul-ko‘rpa, dorpo‘sh, bo‘yuntumor, qo‘ltuqtumor, tillaqoshlardan nima foyda chiqadur, ular nimaga kerak?
FAYZIBOY — Palak, gulko‘rpa, dorpo‘shlar to‘yda uyni ziynati, tumor, tillaqoshlarni qizimiz taqadur.
ELLIKBOSHI — Uyg‘a bulardan boshqa ziynat qurib qolibdurmu? Qizingizg‘a shang‘ir-shung‘ir qilub tuya misollik tumor taqqandan nima foyda, men bularning hammasini bilaman, besh-olti kundin so‘ng sanduqda yotadur, alarni sanduq huzurini ko‘radur, tiying‘a arzimaydurg‘an narsalarga kuyov bechoradin ko‘b oqcha olub ko‘chadagilarg‘a osh, non berub isrof qilsangiz, yana keragi yo‘q, palak-xalak, tumor-pumorlarg‘a pul isrof qilsangiz, kuyovingiz bechora qarzdor bo‘lub qolsa, g‘am-anduhini qizingiz birga tortadur, shari’atg‘a muvofiq to‘y qilsangiz, kuyovingiz beqarz bo‘lsa, qizingiz bahuzur, beg‘am umrguzaronlik qiladi.
FAYZIBOY — Hali ham men, patirushatar, sovchigarchilik so‘raganim yo‘q, mundan ortuq shari’atdagi to‘y qandoq bo‘ladi?
ELLIKBOSHI — Shari’ati mustafoda shundoqki, kuyov tarafidin qizg‘a mahr ta’inlamoq, so‘ngra bir kosa suv bilan nikohlamoq. Muhammad alayhissalom yigitdan pul olg‘il, palak, gulko‘rpa, dorpo‘sh, tumor, qo‘ltuqgumor qilg‘il, yigit qarzdor bo‘lub qolsa ham mayli, deydilarmu? Hozirda biz turkistonliklardin boshqa jumla musulmonlar, xususan Makka, Madina, Istambullilar yuqoridagi aytkanimdek qilib qizni erga beradurlar, kuyovdan oqcha so‘ramoqni nomusulmonlik deb biladurlar va bizlardek isrof qilmaydilar. (Domlaga qarab) Taqsir, siz ham tolibi ulumsiz, Xudo va rasulimizning buyruqlari shundoq emasmi? Va bu kishining so‘raganlari shari’atdan tashqari emasmi?
DOMLA-IMOM — Har joyni musulmonlarining bir rasmi bo‘ladi, bizlarg‘a ham shundoq qilmoq rasmdur.
ELLIKBOSHI — Har joyning musulmonlarini emas. Boshqa viloyat musulmonlari shari’atka muvofiq rasm bilan qiladurlar. Ammo bizlar shari’atka teskari johiliyat zamonidan qolgan bid’at ila qilamiz.
FAYZIBOY — Agarda bizlar shari’atka muvofiq qizimizni erga bersak, xalq bizni ayb qilub kuladilar, munga nima deysiz, bizni xalqg‘a kulgi bo‘lganimiz yaxshimi?
ELLIKBOSHI — Xalq shari’atni masxara qiladilarmi? Siz meni aytkanimni qilabering, xalq sizdan kulsa, shari’at buyrug‘ini qildim desangiz, hech kim nima deyolmaydur, agar ayb qilsa, gunohkor bo‘ladur.
FAYZIBOY — Mundoq so‘zni uzub, ulaydurgan ekansiz, juda meni garang qildingiz, endi bo‘ldi, bo‘ldi. Domla-imomning aytkanlarini bersalaringiz mana, bo‘lmasa o‘zlaringiz bilasiz, men yurtning rasmini tashlab, qizimni erga berolmayman, endi gapni ko‘b cho‘zmang, ming gapurganingizda zarracha menga ta’sir qilmaydur.
ELLIKBOSHI — Xayr, xayr, mendan o‘tkan bo‘lsa afv etursiz, men sizg‘a kuyovingizga qarindosh emasman, shunchaki, shundoq bid’atlar bo‘lmasa edi, deb so‘zni uzaytirdim. Jabr qilsangiz kuyovingizg‘a qilursiz, gunohi bo‘yningizg‘a, menga nima foyda, nima zarar (erga qarab sukut qilur).
DOMLA-IMOM — (Abdurahimga qarab) Siz xo‘b deyabering, bundaqangi yahman deb o‘lturmang, to‘yg‘a ketkan oqchani Xudo o‘zi yetkuzadur, qarzdor bo‘lsa bo‘lar. Qarz uzilar, xotun yonga qolar, degan so‘z bor. Ellikboshi qayog‘dagi bo‘lmagan so‘zlarni gapurib, sizni sustlanturib qo‘ydilar, ul kishining so‘zini qo‘yabering.
ABDURAHIM — Xayr, bo‘lmasa bilganlaringizni qilinglar.
DOMLA-IMOM — Qo‘linglarni ko‘taringlar! (Hammalari fotihaga ochurlar, domla ichida uzoq duo qilur) Omin, Allohu akbar, barakallo! (Abdurahim va Fayziboyga qarab) Endi muborak bo‘lsun!
ABDURAHIM va FAYZIBOY — Qulluq, qulluq.
FAYZIBOY — (Abdurahimga qarab) To‘yni ushbu ta’yin bo‘lgandan kam yuborsangiz, hech ko‘nmayman, so‘ylashkanni batamom yuborursiz!
ABDURAHIM — Xotirjam bo‘ling, bir nima qilurmiz.
ELLIKBOSHI — (o‘rnidan turub) Endi menga javob, ketaman (Eshikga qarab yurar).
FAYZIBOY — O‘ltiraturing, osh tayyor!
ELLIKBOSHI — Balli rahmat, yegandek bo‘ldum (hammalari o‘rinlaridan turarlar).
FAYZIBOY — Sizlar o‘lturibsizlar-da.
DOMLA-IMOM — Yo‘q, bizlar ham ketamiz.
FAYZIBOY — To‘xtanglar bo‘lmasa (chakmon turgan tokchadan chakmonlarni olub, domlaga, Abdurahimga kiyguzarlar, ellikboshiga navbat kelganda kiymas).
FAYZIBOY — Sabab, kiymaysiz? Boyagi gapimg‘a xafa bo‘ldingizmi?
ELLIKBOSHI — Yo‘q, to‘n kiymayman, deb ahd qilg‘anman.
FAYZIBOY—To‘ynikini kiyganingizda yaxshi bo‘lur edi, chunki to‘yniki tabarruk edi. (Abdurahimga qarab) Ertaga xotunlar bilan bamaslahat to‘yning xabarini berarman.
ABDURAHIM — Xo‘b, xo‘b (hammalari chiqub ketarlar, Fayziboy sahnada xayr, xayr deb qolur).

Parda tushar$kitap$, 991) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('baxtsiz-kuyov', 'uz', 2, $kitap$Baxtsiz kuyov: uchinchi parda$kitap$, $kitap$Solihning uyi, so‘ldan kiradurgan eshik yonida daricha, sahna ostiga oq, eski namat solingan, to‘rdauzun, eski ko‘rpacha solugluq, tokchalarda niyola, eski choynak, qoraqumg‘on va boshqalar, parda ko‘tarilgan vaqtda Solih sahnani supurub yurar.
ABDURAHIM — (kirar) Ey bolam, shundamuding, seni xo‘jayiningnikida deb borgan edim. Yo‘q ekansan, juda ovora bo‘lub qaytdim, uyingg‘a kelgan ekansan, men keldim deb, menga xabar bersang bo‘lmasmudi, men ovora bo‘lub xo‘jayiningnikig‘a bormas edim (to‘rga chiqib ko‘rpachaga o‘lturar).
SOLIH — (Supurgusin bir chekkaga tashlab) Keling amaki, uydan bir xabar olay, deb bu kun shunda kelgan edim, sizg‘a xabar bermaganimning vajhi uyingizda bormusiz, yo‘qmusiz deb o‘yladim. (Abdurahimning yoniga o‘lturar).
ABDURAHIM — Yaxshi kelubsan, meni senga biroz gaplarim bor edi, juda terlab-pishib ketdum (boshidan sallasini olub, yoniga qo‘yub, dastro‘ymoli bilan o‘zini biroz yelipur).
SOLIH — Amaki, choy-non olub kelaymu?
ABDURAHIM — Yo‘q, choy-nonning vaqti bor. Kecha seni javobing bilan mahalladan Mulla Karim ellikboshini olub Fayziboynikig‘a fotiha, ham olug‘-solug‘ga borduk, bilmayman nima balo bo‘ddi, Fayziboy qadimg‘i va’dalaridan qaytdimu? Yurtdagi rasmni olaman, deb kichkina to‘yg‘a ko‘nmadi. Ellikboshi bechora shari’atdan undoq-mundoq deb ko‘b gapurgan edi, bechorani ko‘b beobro‘ qildi, Fayziboyning mahallasining domla-imomi yomon odam ekan, yurt urfi tark bo‘lmasun deb, Fayziboyni quturtirdi, men noiloj bo‘lub, oshiq bo‘lsa ham xo‘b bo‘ladi, deb ko‘nub, chopon kiyib keldum, uyda cho‘tlab boqsam, to‘yg‘a taxminan bir ming besh yuz so‘m ketar ekan.
SOLIH — Bundaqangi og‘ir narsalar so‘ragan bo‘lsa, bo‘lmaydi, deb quda bo‘lmay kelganingiz yaxshi edi, qancha oqcha va qanchadan g‘alla olar emish?
ABDURAHIM — Besh yuz so‘m pul, to‘rt botmondan g‘alla, shunga o‘xshash mayda-chuydalar.
SOLIH— (ko‘zlari olayib) Voy bayov, bu qandaqangi gap, mayda-chuydasini o‘zig‘a ham yetti-sakkiz yuz so‘m ketadur, meni o‘zingiz bilasiz, undoq oqcha va g‘allalar berub xotun olmoqg‘a quvvatim yetmaydur. Qarzdor bo‘lmog‘im oniq ko‘runub turgan ish, hali ham buncha narsa berub xotun ololmaydur, deb javobini bering.
ABDURAHIM — Endi bo‘lar ish bo‘ldi. Besh-olti yuz so‘m qarzdor bo‘lsang-bo‘lubsan, quvvatim yetmaydur, demoq yigit kishig‘a ayb gap, endi tishingni-tishingg‘a qo‘y, undaqangi gapingni qilma!
SOLIH — Yo‘q, javobini bering, hozir qarzdor bo‘lub xotun olmayman. Qarzdor bo‘lsam qarzimni kim beradur (yuzini teskari qilur).
ABDURAHIM — Ey, ahmoq ekansan-ku, yaramas gaplarni gapurma. Fotiha Xudoning muhri, debdurlar, fotixadan qaytsang kishini fotiha uradur, «Keyingi pushmon jonga dushman» degandek, bir kasalg‘a yo‘luqub, keyin pushaymon bo‘lub yurma. Yana mening fe’limni aynatma (zarda va achchiqlar bilan gapurar). Qarzdor bo‘lsang bir gap bo‘lub ketar, o‘rtada turganni uyalturub qo‘yadurgan ish qilma.
SOLIH — Xayr, men ko‘ndum, endi kimdan qarz so‘rayman, men hech kimni tanimasam!
ABDURAHIM — Sen munga tashvish qilma, men kecha Qosimboy bilan so‘ylashkan edim, senga oqcha qarz bermoqchi edi. Men Qosimboyning oldig‘a borub, munda olub kelurman. Qancha ijara olaman desa, xo‘b deyaber (Sallasini kiyib, o‘rnidan turub, chiqib ketar).
SOLIH — (Abdurahimning ketidan gapurmoqchi bo‘lub, gapurolmay qolur, xalqga qarab) Menga xotun olmoq bir baloyi azim bo‘ldi, olmayin desam, amakimning achchig‘i boyagi, olaman desam, bir talay qarzdor bo‘lub qolsam. Endi qandoq qilaman? Ey Xudo, o‘zing oson qil. Bu nima degan gapki, xotun olmoqg‘a bir yarim ming so‘m pul ketsa?! Rahmatli dadamdan eshitar edimki, onangni dadasi menga bir tiyin chiqimsiz qizini nikohlab bergan edi deb. Yana bobom rahmatli madrasag‘a mudarris edilar, ul kishi shari’atg‘a muvofiq ish qilganlarmi yoki muvofiq emas? Albatta, muvofiq bo‘lsa kerak, chunki bobom Turkistonda birinchi ulamolardan edilar. Endi — bu zamonda olug‘-solug‘, g‘alla, yana nima balolar chiqib ketdi, xotun olgan yigit qarzdor bo‘lmasdan uylana olmaydur. Qanchalari yer-joylaridan ajramoqdalar. Mana men ham o‘shalarning jumlasidan bo‘ladurg‘ang‘a o‘xshayman. Ey Alloh, bul bid’atlarni o‘zingdan boshqa chorasini topolmaydi, o‘zing oson qil. (Mundan so‘ng qovohini solub, xafa bo‘lub o‘lturar, bir ozdan keyin Abdurahim kirar).
ABDURAHIM — (kirar) Tur, Solih, o‘lturma, boy keldi, pul so‘rasam yo‘q demagil, agar yo‘q desang, juda xafa qilaman, salom berub boy bilan ko‘rush!
SOLIH — (sakrab o‘rnidan turar, Abdurahimga) Shundami boy?
ABDURAHIM — Ha, shunda (egiikga qarab) Kirabering boy aka.
BOY — (kirar).
SOLIH — (salom berub ko‘rishar, boyni yuqoriga chiqarub o‘lturarlar).
BOY — Omin, qadam yetdi, balo yetmasun, Allohu akbar (hammalari fotiha o‘qurlar).
ABDURAHIM — (o‘rnidan turub) Xush ko‘rduk, boy aka.
BOY — Xushvaqt bo‘ling, rahmat. (Solihga qarab) — Bolam, sizg‘a oqcha kerakmi?
SOLIH — Shundoq boy aka!
BOY — Qancha oqcha kerak, bir-ikki yuz so‘m bo‘lsa bo‘ladimi?
SOLIH — Amakim biladilar.
BOY — (Abdurahimga qarab) Keragini ayting (erga qarab o‘lturar).
ABDURAHIM — To‘qquz yuz so‘m bo‘lsa bo‘ladi.
BOY — Juda yaxshi, necha oyda berasizlar?
ABDURAHIM — Xudo Solihga quvvat bersa, bir yilda beradi.
BOY — (Solihga) Men shu shartlar birlan oqcha beramanki, avval to‘qquz yuz so‘mg‘a bir yuz so‘m ijara qo‘shub berib, bir ming so‘mg‘a xam veksil berasiz ham hovli va hovlidagi hamma narsalarni natariusdan garov (zalo‘k) qilub berasiz: «Sro‘gida bersam xo‘b, bo‘lmasa hamma hovli va hovlidagi hamma narsalarim shul boyniki» deb, ikkinchi, olti oydan bir kun o‘tquzmasdan pulimni batamom berasiz ham hujjatingizni olasiz, agar shul shartlarg‘a xo‘b desalaringiz, oqcha beraman, bo‘lmasa yo‘q.
ABDURAHIM —Ijarasini kamroq qiling va sro‘gini bir yil qiling, toki to‘lamoqg‘a oson bo‘lsun, yana Solih veksilni o‘zini bersa bo‘ladi, chunki hamma boylarg‘a odat shul, garovni qo‘ying!
BOY — O‘zingiz bilasiz, zamon yomon bo‘lub ketkan, bu vaqtda birovning haqida hech kim qo‘rqmaydur, shunchaki ishonishka garov qilub olaman, ham o‘zimning odatim hamisha shundoq, ijarasini kamayturolmayman, sro‘gi ham shundoq.
ABDURAHIM — Har nima bo‘lsa ham sahal jo‘nroq qiling, Solihga jabr bo‘lmasun.
BOY — Men bir gapuraman, aylanturub o‘lturushg‘a tobim yo‘q, bo‘lsa xo‘b deng, bo‘lmasa menga javob bering.
ABDURAHIM — Xayr, nima desangiz shul, men nima ham dedim (erga qarab o‘lturar).
BOY — (Solihga qarab) Veksilg‘a qo‘l qo‘yishni bilasizmi?
SOLIH — Ha, boy aka, bilaman.
BOY — (Solihdan) Juda yaxshi, hovlining necha sarjinligi ma’lummi?
SOLIH — Ha, ma’lum, ilgari kuni o‘lchatkan edim, jam’i to‘qson sakkiz sarjin keldi.
BOY — (cho‘ntagidan qogoz-qalam olub, Solihga) Hovlini g‘arb tarafi kimg‘a muttasil? Sharqi kimg‘a muttasil? Janubi kimg‘a muttasil? Shimoli kimg‘a muttasil?
SOLIH— (qo‘li bilan to‘rt tarafga ishorat qilub) Buyoq Eshmuhammad akag‘a, buyoq Tursun akag‘a, buyoq Karimboy akag‘a, buyoq Abdurahim amakimg‘a.
BOY — (yozub olub) Barakallo, endi bo‘ldi, turinglar, natariusg‘a boramiz, vaqti o‘tmasun, pulni ham o‘shal joyda beraman.
ABDURAHIM — Avval choy ichib olayluk, sizg‘a choy keltursun?
BOY — Balli, rahmat, natariusni vaqti o‘tmasun, Xudo xohlasa, boshqa vaqtda ichamiz.
ABDURAHIM — (Solihga) Tur, vaqtliroq borayluk.
SOLIH — Xo‘b (hammalari chiquishb ketar)

Parda tushar$kitap$, 627) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('baxtsiz-kuyov', 'uz', 3, $kitap$Baxtsiz kuyov: to‘rtinchi parda$kitap$, $kitap$Uchunchi pardadagi sahnaning ayni, faqat kelinlarining uyidek dorpo‘shlar osilinur va taxtmonning ustidan kirpo‘sh osilinur, tokchalarga har xil asboblar qo‘yilur, to‘rga ko‘rpacha solingan, ustida Rahima xalqga qarab do‘ppi tikub o‘lturar. Birozdan keyin Solih kirar, povestka ko‘tarub.
SOLIH — (qo‘lida povestkani ko‘tarib, xafalik qiyofatda qovog‘ini solub) Oh, nima balolarg‘a giriftor bo‘ldum, qandoq mushkul ishlarg‘a qoldum, oh, esiz boshim (sahnaning to‘riga — Rahimaning yoniga o‘lturar).
RAHIMA — (Solihning basharasiga qarab) Nega xafag‘a o‘xshaysiz, kim chaqirg‘an ekan?
SOLIH — (erga qarab o‘lturub Rahimaga javob bermas).
RAHIMA — Nega gapurmaysiz, qo‘lingizdagi qandaqa qog‘oz?
SOLIH — Ey-y, so‘rab nima qilasan, sho‘rim quridi-ku? To‘ydagi qarzimni va’dasidan uch oy o‘tkan edi. Bu kun soat 12 g‘acha pul topub bersam xo‘b, bo‘lmasa boy ila sudya, pristuf tushib hovlimni, mollarimni o‘zig‘a o‘tkuzar emish, oh, sho‘rim qursin, oh (tizzasiga urar, ho‘ngrab yig‘lar), oh, sen bilan mening holimiz xarob. Bizlar, bizlarni ko‘chag‘a haydar emish, oh, qaydan men dunyog‘a kelgan ekanman (cho‘ntagidan dastro‘ymolini olub ko‘zini artur).
RAHIMA — Bo‘lmasa, soat 12 g‘acha to‘layolmaysizmi?
SOLIH — Nimani to‘layman! Hol-ahvolimo‘zingga ma’lumku yana mendan to‘layolmaysizmi, deb so‘ragani uyalmaysanmi? Menda soat 12 g‘acha naqd bir ming so‘m qayda bo‘ladur?
RAHIMA — (erga qarab yig‘lar va Solihga) Amakingizdan oqcha so‘ramadingizmi?
SOLIH — So‘radim, pulim yo‘q dedi, u bechoradan ham ellik so‘m olub, yana to‘xtarmukin, deb boyg‘a pulining ijarasig‘a berganman (er-xotun yig‘lashurlar, shul vaqtda Fayziboy kirar).
FAYZIBOY — Ha, nima gap, nega yig‘lashib o‘lturubsizlar? (Solihning oldiga kelub o‘lturar).
SOLIH — (yoshini artub) O‘zingizning xabaringiz bor, to‘yda bir ming so‘m qarzdor bo‘lub, hovli, ashyoni puldorg‘a garov qilub bergan edim, va’dasidan uch oy o‘tdi, to‘layolmadum, bukun soat 12 da boy bilan sudya, pristuf tushub, hovli va ashyolarni o‘zig‘a o‘tkuzub, bizni haydab, butun chiqarar emish, xonavayron bo‘lganimizg‘a yig‘lashamiz (ho‘ngrab yana yig‘lar). Endi umidimiz sizdan, bir iloj qilub yordam qilmasangiz, sizdan boshqa tayanadurganimiz yo‘q (povestkani berar).
FAYZIBOY — (povestkani olub, biroz o‘ylab turub) Men qandoq qilaman, bir tiyin oqcham yo‘q, uyog‘ini so‘rasangiz, shu kecha-kunduzda ovqatg‘a ham pul yo‘q. Abdurahim amakingizdan so‘ramadingizmi? Bir iloj qilsa bo‘lmasmu edi?
SOLIH — So‘radim, uni ham oqchasi yo‘q ekan.
FAYZIBOY — (Povestkani yerga qo‘yub, o‘rnidan turub, qiziga) Qizim, men seni ko‘rgani kelgan edim, yig‘lama endi, omon bo‘l, zeriksang hovlig‘a borub kel! (Chiqib ketar).
RAHIMA — (yuzini o‘rab, otasiga qaramasdan yig‘lab qolur. Fayziboy chiqib ketkandan so‘ng ketidan) Har ishni siz qildingiz, kuyovingizdan ko‘b oqcha olmay va isrof qilmaganingizda, kuyovingiz qarzdor bo‘lmas edi va mundoq tashvishka qolmas eduk (yana yiglar).
SOLIH— (o‘rnidan turub, eishkni mahkamlab kelub, tokchadan bir pichoq olib Rahimaga) Endi mendan rozi bo‘l, sharmanda bo‘lganimdan o‘zimni-o‘zim o‘ldurganim yaxshi.
RAHIMA — (sakrab o‘rnidan turub) Sizg‘a nima bo‘ldi, voy o‘lay (Solihning pichoqlik qo‘lini ushlar).
SOLIH — Hovli, ashyodan ajralub, ko‘chada qandoq, yura olaman, undan ko‘ra o‘lganim yaxshiroq, qo‘y qo‘lumni, mendan rozi bo‘l, men ham roziman (qo‘lini siltar, Rahima qo‘ymas).
RAHIMA — (qattig‘ ovoz birla yig‘lar va yalinur).
SOLIH — Ushlama, o‘zingni-o‘zing xafa qilma, o‘zimni o‘ldurmasam iloji yo‘q.
RAHIMA — Bo‘lmasa men sizdan ajralib dunyoda turolmayman, avval menga pichoq urub o‘lduring. Sizni o‘ligingizni ko‘rmoqg‘a toqatim yo‘q, ko‘rmay ham kuymay! (Ko‘kragini tutubberib, yiglab turar).
SOLIH — Qo‘y, yosh joningg‘a jabr qilma, seni o‘ldurushg‘a qo‘lim bormaydi (elkasiga qo‘li bilan qoqar, ikkalasi yig‘lashurlar).
RAHIMA — O‘zingizni o‘ldurar bo‘lsangiz, avval meni o‘lduring, sizdan ajralib turolmayman bu dunyoda.
SOLIQ — Seni o‘ldurishka aslo qo‘lim bormaydi, sen bu dunyoda tur, meni o‘lganim yaxshiroq (o‘z-o‘ziga pichoq urmoqchi bo‘lar).
RAHIMA — (sakrab Solihdan pichoqni olib, o‘z biqiniga urar, chalqanchasiga yiqilur, qo‘lidan pichoq bir tarafga tushar, tipirlar va ohlar tortar, jon berar).
SOLIH — (Yig‘lay-yig‘lay qoziqdan joynamoz olub kelib Rahimaning ustiga yopar va yuzidan o‘pub, Rahimaga qarab) Ey vafodor yorim, meni deb shirin joningdan kechding, mahshar kuni Xudo va rasul alayhissalom oldida meni erim jabr bilan o‘ldurdi demagil, ajalingga men sabab bo‘lmadim, balki o‘zingning otang sabab bo‘ldi. Mendan shari’atdan tashqari oqcha olib qarzdor qildi va yosh umrimizni xazon qildi. Seni va meni bevaqt o‘lumimizg‘a isrof sabab bo‘ldi. Xudo xohlasa, mahshar kunida otang Fayziboy javobgar bo‘lsa kerak. Oh, esiz yosh jonim, ey xudovandim! Bizlarni o‘limimizg‘a sabab bo‘lgan o‘zingg‘a ma’lum (Rahimaning bosh tarafiga o‘tub o‘ziga birdan pichoq urub, yiqilib, xirillab-xirillab jon berar. Birozdan so‘ng boy, pristuf kirarlar).
BOY VA PRISTUF — (o‘lub yotganlarni ko‘rub cho‘chub, bir chetda mo‘ralab, qarab turar, pristuf huitak chalur, o‘zi o‘luklarni ko‘kragiga quloq solub).
PRISTUF — (boyga) Dusha net, kajetsya sebya ubivali.
BOY — Neznayu (shul vaqtda mirshab, Abdurahim, ellikboshi, Fayziboy, domla-imom yugurushub kirarlar).
FAYZIBOY — (yugurub borub, qizini o‘luk ko‘rib, ho‘ngrab yig‘lamoqg‘a boshlar) Voy bolam, voy bolam!
ABDURAHIM — (Solihning ustiga o‘zini tashlab) Yetimginam bolam, voh bolam, oh bolam!..
(Abdurahim, Fayziboy sekin-sekin yig‘lab, o‘luklarning oldida o‘lturar, boshqalari qator turarlar).
ELLIKBOSHI — (boyga) Boy aka, nima voqea bo‘ldi, bularni kim o‘ldurdi?
BOY — Bizlarning xabarimiz yo‘q, meni Solihda bir ming so‘m pulim bor edi, va’dasidan uch oy utkan edi. Bukun povestka yuborgan edimki, soat 12 gacha bersang xo‘b, bo‘lmasa uyingni o‘zumga o‘tkuzub olaman deb. Povestka bergang‘a aytkan ekanki, «Bu kun pristuf tushadurgan bo‘lsa, men bunday sharmandalikg‘a chidolmayman, o‘zumni o‘zum o‘lduraman» deb. Biz pristuf bilan kelub, shul voqeani ko‘rduk, mundan boshqa gapdan xabarimiz yo‘q. (Pristufga) Shundoqmi to‘ra?
PRISTUF — Shundak, shundak, bizniki shuni ko‘rdi.
ELLIKBOSHI — Xo‘p, tushundim, hovlisidan ajralganig‘a chidolmay, o‘zini o‘lduribdur, xotini ham erining o‘luvig‘a chidolmay, ul ham o‘lgang‘a o‘xshaydur (Fayziboy va Abdurahimga) yig‘idan to‘xtanglar, yig‘ining foydasi yo‘q (to‘xtarlar).
ELLIKBOSHI — Fayziboy aka! Kuyovingiz birla qizingizning o‘limig‘a nima sabab bo‘ldi, bilasizmi?
FAYZIBOY — Yo‘q, sababini bilmayman.
ELLIKBOSHI — Men sizg‘a sababini aytsam, sizni bekor shari’atdan tashqari to‘y qilub, kuyovingizdan ko‘b oqcha olub, qarzdor qilganingiz sabab bo‘ldi. O‘shal vaqtda men sizg‘a aytdim, bekor isrof qilmang, kuyovingizdan ko‘b oqcha so‘ramang, yurtka obro‘ qilaman deb, osh-non berub, Xudo va rasulning buyrug‘laridan chiqmang, dedim. Siz meni so‘zimni quloqg‘a olmadingiz va shari’atg‘a bo‘yunsunmadingiz va meni beobro‘ qildingiz, mana kuyovingiz qarzdor bo‘lgan ekan, mulk-ashyodan va shirin jondan ajrabdir. Siz ham joningizdin, shirin qizingizdin ajraldingiz. Bu dunyoda ko‘rgan g‘am sizg‘a g‘am emas, mahshar kuni Xudovandi karim oldida itobg‘a qolmog‘ingiz emdi uyog‘da turubdir. (Xalqga qarab) Sizlar ham shundoq isrof qilmoqdasiz. Isrofning ziyonini ko‘rdingizlar, Fayziboydan ibrat olinglar, ko‘rdingizlarmi, isrof qilub, oxiri holi nima bo‘ldi? Shari’ati mustafog‘a bo‘yunsuninglar, endi ko‘zlaringizni ochinglar. Bid’atto‘yg‘a isrof bo‘ladurgan oqchag‘a o‘g‘lingizlarni o‘qutinglar, yoki jamiyati xayriyag‘a iona qilinglar. O‘g‘ul o‘qutmoq yaxshi ham farzdur, to‘yg‘a isrof qilmoq bid’atdur. Yana qiz erga bermoqni og‘irlashdurganlaringizni bir katta ziyoni shulki, ba’zi yigitlarimiz o‘ttuz-qirq yoshg‘acha uylanmay yurarlar. Sababi esa xotun olmoq og‘irlashgani, unga bir ming so‘m, bir yarim ming oqcha kerak bo‘ladur. Bul oqchani topolmay, noiloj bo‘lub… qanday noma’qulchiliklar qilub nomimizni yomonlikg‘a chiqarub, butun islom olamini bulg‘atadurlar. Munga kimlar sabab bo‘ldi? Albatta, qizlik otalar. Muni gunohisi kimga? Albatta, qizlik otalarg‘a, chunki shari’atda yo‘q narsalarni olaman, deylar va yigitlarimizni mundoq narsalar beruvg‘a quvvatlari yetmaydur-da, shunday badkorlikni ixtiyor qiladilar. Yana qizlik otalarg‘a aytamanki, qadimg‘i odatimizni tashlasak, xalqg‘a kulgi bo‘lamiz, deb o‘ylamasunlar. Kulgan kishilar, gunohlari azm bo‘lib, shari’atg‘a bo‘yunsunmagan bo‘ladurlar.
(Fayziboyga) — Endi sizg‘a Xudo sabr bersun. Yig‘ining foydasi yo‘q. Har narsa qildingiz, o‘zingizg‘a qildingiz, o‘z oyog‘ingizg‘a bolta urdingiz. (Boyga) — Bir-ikki kun to‘xtang, o‘luk ko‘milgandan so‘ig xovlini sotdirub olursiz.
BOY — Xo‘b, bo‘lmasa, o‘zingiz mollarni saxlab berasiz.
ELLIKBOSHI — Juda yaxshi (boy, pristuf chiqib ketar, xalqqa) Har mahallaning domla-imomig‘a zarurdurki, o‘zining qavmig‘a mundoq ishlarning ziyonini bildurub, man’ qilmog‘i va shari’atda yo‘qligini bildirmog‘i. (Domla-imomga qarab) — Taqsir, siz ham shunga sabab bo‘ldingiz. Agarda siz mening yonimg‘a qo‘shulub, Fayziboyni qaytarganingizda mundoq isrof qilmas edi.
DOMLA-IMOM — Men bilmadim, peshonasida bor ekan.
MIRSHAB — Endi hammalaringiz chiqingizlar. Men uyni quluplab olaman, hozir do‘xtur kelsa kerak (hammalari chiqarlar, mirshab ham eshikni berkitub chiqib ketar).

Parda tushar

1915 yil$kitap$, 807) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('baxtsiz-kuyov', 'uz', 4, $kitap$Quyosh bilan ham kurashaman$kitap$, $kitap$13 iyulning tong salqini bu kungi quyoshning tug‘ushi oldida uzoqqa chidab bora olmadi. Yoqimli salqin va ingichka esaturg‘on tong yeli oq tutun ichida barq urub chiqqon quyosh harorati bilan nafas olish uchun yoqimsiz ilig‘ bug‘g‘a aylandi. Erta bilan biror soat ting‘on suv kabi shaffof holda turadurg‘on havo ham bug‘g‘a tutulg‘on oynadek xira tuska kirdi. Suvi ko‘llash orqasida sizot-izza holig‘a kelgan, tevaragini bardi, salomatlik o‘tlari bosqon va poyonsiz g‘o‘zapoyalar orasidan aylanib oqqon ariq ustlaridagi chibinlar toqatsizlang‘ondek g‘ivirlasha boshladilar. Yong‘oq ostig‘a o‘choq qazib o‘n ketmon tuproq tortish bilan manglayi terchigan Yunus ota ketmoniga suyanib nos otar ekan, o‘z-o‘ziga:
– Bu kun kabob pishirsak ham bo‘ladir, – deb qo‘ydi.
Aravadan chiqarilg‘on burul ayg‘ir g‘o‘za uvatig‘a ekilgan ekin barglarini iskab qaramoqda edi. Avaz bug‘chamalang‘on ko‘rpa, yostiq va oziq-ovqatlarni arava oldidan tushurib, yong‘oq qatoridag‘i o‘ruk ostig‘a taxlamoqda edi.
– Odamdanmi, – dedi bir bug‘chamani aravadan ko‘tarib ola-ola, – chopiqchilar bu kun enasini ko‘radi desangiz-chi.
Yunus ota javob bermadi, yarim ochilg‘on o‘choqqa tushub, o‘choq tevaragini tesha bilan chopa berdi.
Avaz aravadan tushurilgan so‘kni ko‘tarib o‘choq yaqinig‘a keltirib qo‘ydi. Arava ustidagi yuk tugalib olding‘i tomonda bir xurjun non va orqada xashakka o‘rab tang‘ilg‘on qozondan boshqa narsa qolmadi. Oldindag‘i xurjunni ko‘tarmakchi bo‘lg‘on edi, qozon og‘irliq qilib arava “laylak” bo‘layozdi. Avaz xurjunini qaytarib qo‘yishg‘a majbur bo‘ldi.
– Ota, qozonni tushuraylik-chi.
Yunus ota o‘choqdan tuproq chiqarmoqda edi. Ishdan to‘xtab biroz aravaga qarab turdi-da, og‘zidag‘i nosni tuflab tashladi.
– Xurjunni ol!
– Xurjunni olsam, qozon ag‘naydir.
– Ko‘tarmadagi go‘shtli chelakni oldingmi?
Ko‘tarmadagi chelak Avazning yodidan ko‘tarilgan edi: aravaning ostig‘a kirib chelakni yeshib ola boshladi. Yunus ota labidagi nos ushoqlarini yaxtagining yengiga arta-arta arava yonig‘a kelib yalang oyog‘i bilan shotini bosdi.
– Nonni ol!
Avaz xurjundagi nonni olib qo‘ydi. Yunus ota asta-sekin shotini ling holg‘a kelguncha qoring‘a bostirdi. Avaz arava orqasidan chiqib o‘ralg‘on xashaklarni oldi.
– Tag‘in ozroq jo‘nating!
Yunus ota shotini biroz o‘z holig‘a qo‘ydi. Qozon Avazning oldig‘a siljidi.
– Hozir bo‘lib ko‘tar, yerga qo‘yma, o‘choqning yonig‘a olib bor!
Avaz ihrab-sihrab qozonni boshig‘a kiygansumon o‘choq yonig‘a keltirib qo‘ymoqchi bo‘lg‘on edi, qo‘li toliqib qozonning bir qulog‘i Avazning burnig‘a tegib ketdi.
– Burni(ng) qora bo‘ldi, huvari! – deb ota iljaygan edi, og‘zidag‘i onda-sonda qolg‘on nosvoy bilan ko‘kargan chugur tishlar ko‘rinib ketdi. – Bir put qozonni eplolmaysanmi, bolasi tushkur.
Avaz burnini qo‘li bilan ishqab tozaladi:
– Bir put? Bu qozon bahazur bir put o‘ttiz qadoq keladir.
Yunus ota ketmonini qo‘lig‘a olib o‘choqdag‘i tuproqlarni chiqarishg‘a tutundi.
– Mayli, ikki put desang ham haqing ketmaydir. Otingni olib bog‘la, g‘o‘zani novit qiladir; chelaklarni olib suvg‘a bor, qaytishingda ariqdan suv ochib kel!
Avaz otini chetroqdag‘i tutka bog‘lab, qo‘lig‘a chelaklarni olg‘on paytda yerning etagidan yelkasiga ketmon qo‘yg‘on bir to‘da yigitlar ko‘rindilar, yigitlarning orqasida ot oldig‘a kattakon bir samovarni o‘ngargan yana bir otliq ham ko‘rinar edi.
Yunus ota o‘choqni tozalab, qozonni o‘choqqa qo‘ndirg‘on paytda yigitlar yong‘oq tagiga yetib keldilar, tars-turs qildirib yelkalaridagi ketmonlarini yerga tashladilar. Ularning uch-to‘rtlarini istisno qilg‘onda, ko‘plari deyarlik oldi ochiq qalami yaxtak, qalami ishton, oyoqlarida ko‘n etik, boshlarig‘a har turli do‘ppi kiyib, bellarini bir metr chamasi qilib kesilgan, yaxshig‘ina kirlab sarg‘ayg‘on xom surf bilan bog‘lag‘on edilar. Ko‘bchilik yigirma bilan qirq orasidag‘i yigitlar bo‘lib, orada uch-to‘rt nafar qirq besh-ellik yoshliqlari ham yo‘q emas edi. Ular ketmonni yerga qo‘yg‘och, so‘z qo‘yishg‘ondek belbog‘larini yeshib manglaylarini tangg‘a boshladilar.
Oradag‘i ikki-uchta yalang oyoq yoshlarning birisi bo‘lg‘on yigirma ikki-yigirma uch yoshlar chamaliq, suyagi yo‘g‘on qaddi qisqa – ya’ni bo‘ydan olib eniga urulg‘on beo‘xshoq katta boshliq, kishiga qarag‘on paytda, ayniqsa, yosh bolalarni qo‘rqutarliq darajada g‘ilay ko‘zlik, filniki kabi yo‘g‘on va to‘mtoq oyoqliq, qizilmag‘izdan kelgan bir yigit ko‘bchilik ichidan chiqib keldi-da, yangi qazilib qozonni o‘rnashtirilg‘on o‘choqqa engashib mo‘raladi:
– O‘choqni qotiribsiz, ota, chopiqni bitirgan kunimiz o‘xshatib bir norin qilib ikkita “mo‘ysafid”dan ham chaqira turg‘on bo‘libmiz-a, – dedi.
Qozon tevaragini tuproq bilan ko‘mayotqon Yunus ota uning so‘ziga iljaydi.
– Agar bu kun qizil sallani olsang, albatta…
Yigit o‘choq yonidan qo‘zg‘alib, g‘ilay ko‘zini “dahshatli” tuska kirgizdi.
– Olaman, albatta, olaman, – dedi va tevaragiga alang‘lab, o‘zidan olti qadam narida ikki metr chamasi qizil satinni boshig‘a chulg‘ab yotqon, chuvakkina va aftidan ulug‘simonlig‘i ko‘rinib turg‘on bir yigitga qaradi, – qizil sallani berasan, olaman!
Boshig‘a qizil chulg‘ovchi yigit iljayib qo‘ydi.
– Olasan, – deb piching otdi Yunus ota, – qizil sallani deb yetti yigit yiqildi, sen sakkizinchi qurbon bo‘lmasang yaxshi edi…
– Samovarni ol, kallaxom, – dedi otda kelib to‘xtag‘on brigadir Islom novcha.
G‘ilay yigit nima ham demakchi edi, so‘zi brigadir tomonidan bo‘lindi, samovarni olib chetka eltib qo‘ydi.
G‘ilay yigit, ya’ni brigadirning ta’biricha, “kallaxom”ning asli ismi Roziq bo‘lib, favqulodda yaratilg‘onlig‘idan bo‘lsa kerak, uning shaxsig‘a anchagina laqab to‘qug‘on edilar. Siylag‘on kishi uni o‘z ismi bo‘lg‘on “Roziq” bilan atab chaqirar edi, birovlar “kallaxom” deb undar edi. Uchunchilar “po‘log‘o‘r” va to‘rtinchilar, hazilmandlar esa, to‘g‘rudan-to‘g‘ru “ko‘r” deb qo‘yaqolar edilar. Lekin “g‘ilay” deb hech kim atamas, ehtimolki, Roziqqa nisbatan “g‘ilay” so‘zini “hayf” yoki “essiz” hisoblar edilar. Bu laqablarni Roziqning o‘z tomonidan qarshilanish masalasiga kelganda, u bunday laqablardan chumoli chaqqancha ham ranjimas, bil’aks, tabiatiga “qo‘shimcha” tariqasida bag‘ishlang‘on “qiziqliq”laridan ozg‘ina ishlatib qo‘yishg‘a ruxsat berilganligini sezar, Roziqqa taqilg‘on laqablardan “Po‘lag‘ur” so‘zi, uning yaratilish sifatini yaxshi gavdalantirganlikdan biz ham bundan so‘ng Roziqning asil ismini atamay “Po‘lag‘ur” deb yurutamiz.
Po‘lag‘ur samovarni olib qo‘yg‘ondan so‘ng belidagi ro‘molini silliq taxlab manglayini bog‘ladi. Oldi ochiq yaxtagining ko‘krak to‘g‘rusig‘a taqilg‘on bog‘ichlarini bir-biriga keltirib tugdi, so‘ngra qisqa semiz bilagini ochib, yaxtak yengini tirsagigacha chiqarib shimardi-da, ketmonini ikki qo‘llab ushlagancha qizil sallali yigitning oldig‘a keldi.
– Imoningni o‘guravur, Badal, – dedi Po‘lag‘ur ketmonini yerga qo‘yib va sopining ustiga yum-yumaloq mushti bilan gurs etib urub qo‘ydi, – yo bo‘lmasa oyog‘imni o‘p, sallani ber!
Po‘lag‘urning bu so‘zidan yosh-yalanglar xo-xolashib kulib, keksalar iljayishdilar.
Brigadir Islom novcha ketmonini qo‘lig‘a olib hammadan yarim gaz yuqori turg‘on qaddi bilan g‘o‘zaning ustiga yurib keldi, uning orqasidan boshqalar ham ergashdilar. Keyingi sug‘orish bilan anchagina ko‘tarilib qolg‘on g‘o‘zaning hozirg‘i ko‘laga joylari bir qadar loy, besh-olti odimgacha serxato va qisqa bo‘yli edilar. Qolmish g‘o‘zalar esa, ko‘z ilg‘amay soyg‘a tushib ketkancha elli santimetr chamasi durkun o‘skan va aksar tuplarining quyi bo‘g‘umlarida sarg‘ish-pushti kapalak qo‘ng‘on kabi gullar ko‘rinar edi.
Islom brigadir egatdan birini chopib sinab ko‘rdi.
– Bu yerlar loyroq, ketmonga yopishadir! – dedi va besh-olti qadam g‘o‘zadan tashlab ichkariladi va yana chopib ko‘rdi. – Shundan boshlayiq, bu yoqni kechki payt boplaymiz.
Brigadir uvat yonidag‘i chet qatorg‘a o‘tib, yon qatorig‘a Po‘lag‘urni chaqirdi:
– Qani, kallakdor polvon, menim yonimdag‘i egatka, siz, Badal qahramon, kallakdorning yonidag‘i qatorg‘a, siz, o‘rtoqlar, o‘z qatorlaringizg‘a joylasha beringizlar.
Po‘lag‘ur brigadirning yonig‘a kelib, uning qatorig‘a Badal kelib tushdi. Boshqa qatorlar ham kolxozchilar bilan to‘lib, yigirma besh metr qadar joyg‘a yerlashdilar.
Brigadir ularni sanab chiqdi:
– Bir, ikki… yigirma uch, men bilan yigirma to‘rt, to‘g‘ru, qani, og‘alar, boshladiq! Kallaxom, seplamaga yo‘l yo‘q, Badalboy, sizga ham! Kesaklar ushalsin, o‘tlar o‘lsun, bo‘g‘uzlar to‘lsun! Ketmonni ildizdan qochirib yuritasiz; basharti bir qatordan zararlangan g‘o‘za uch tupg‘a yetsa, osh bir kosa, non yarimta!
Po‘lag‘ur qo‘lig‘a tuplar ekan, ko‘zini ola-kula ochib, qatorning boshig‘a qarab oldi va “sharmanda qilma”, dedi-da ketmon tashladi, boshqalar ham chopiqqa kirdilar.
Ketmonlar oldin-ketin ko‘tarilib tusha boshladilar. “Tirs-turs”, “chaq-chuq” etkan tovushlar chiqib, yuqori ko‘tarilgan ketmonlarning yaltiroq sirtig‘a tutulg‘on quyosh nuri yalt-yult chaqnab turdi. Pushtadagi quruq tuproqlardan ozroq chang ko‘tarilib ketmonlar bilan o‘ynasha va atrofg‘a tarqala boshladilar. Chopiqdan chiqqon joylar silliq manzara ola bordilar.
Po‘lag‘ur biroz shoshinqirag‘on holda tars-turs ketmon solmoqda edi. Badalning ketmoni u qadar shoshib tushmasa ham, lekin har bir ketmoni kerakli joyg‘a tushib, bir tupni ikki ketmon bilan sarishtalab bormoqda edi. Har ikkisining chopig‘ig‘a ko‘z qirini tashlab borg‘on brigadir bir vaqt ketmoniga suyanib to‘xtadi.
– Sen, kallaxom, chopiqda biroz chala ekansan, kuching bekorga sarf bo‘lmoqda! – dedi. – Ketmonni mo‘ljallab tashla, birinchi ketmonda o‘t o‘lsin, kesak ushalsin, ildiz bo‘shalsin va shu tuproq bilan narigi g‘o‘zaning bir yoq bo‘g‘ozi ham to‘lsun, ikkinchi ketmonda berigi bo‘g‘ozi to‘lib, uchinchidan chala qolg‘on o‘runlar qumlansin; onda-sonda uchragan katta kesaklarni ketmonning muhrasi bilan bir ur-da, keta ber. Hozir Badal bilan baravar borayotg‘on bo‘lsang ham, biroq uzoqqa chidamaysan, negaki birining o‘rnig‘a ikki kuch sarf qilmoqdasan.
Po‘lag‘ur so‘z tinglash uchun ishdan to‘xtamadi, chunki “dushman” hazil emas edi. Ishlar ekan brigadirning so‘zini tingladi.
– To‘g‘ri, – dedi Po‘lag‘ur, – ishimning po‘lqilig‘ini o‘zim ham payqab qoldim.
Chopiqchilar kulib yuboradirlar.
– Bali, – dedi brigadir, – senda Badalning ikki kuchi bor, biroq hadis yo‘q. Ketmonni hamma vaqt baland ko‘tarib bir xil qo‘nuqda tushurma; kesak ko‘chiraturg‘on bo‘lsang baland ko‘tar-da, o‘rta damini ishlat, qumlashda miyona ko‘tarib o‘ng daminigina ishlat, kerak bo‘l(ma)g‘onda so‘l damini ishlata ko‘rma! Ana, ana, tamom!
– Obbov, – dedi ishdan to‘xtab Badal, – ta’limingizning hammasi bu kunga yig‘ilib qolg‘on ekan-da.
Brigadir iljayib oldi:
– Maqsad si(z)larning musobaqalaring ustuda emas, – dedi, – kolxoz uchun usta chopiqchilar kerak, men buni hamma vaqt aytib kelaman, to‘g‘rusini aytg‘anda, Roziq bu turg‘onlarimizning hammasidan ham zo‘r, biroq chopiqqa kelganda malakasi oz. Agar shu kallaxom chopiqqa rosa usta bo‘lsa, bir kunda ikki odamning ishini qilaberadir. Bu nima degan so‘z? Agar chopiqqa omilkor bo‘lg‘on Roziq biz bilan yigirma kun ish qilsa, o‘zi to‘rt gektar yerni ortiq ishlab, mana shu turg‘onlarni bir kun ishdan qutqorg‘on bo‘lishi ustuga, chopiqni ham o‘z vaqtida bajarishka imkoniyat bergan bo‘ladi.
Yigitlardan “to‘g‘ri-to‘g‘ri” degan tasdiqlar eshitildi.
– O‘zaro musobaqa kerak, – dedi davom etib brigadir. – Shu bilan birga bilgan hunarlarimizni bir-birlarimizdan yashirishimiz yaxshi emas, to‘g‘ri kelgan sayin bir-birimizga tajribalarimizni o‘rgatishimiz zarur.
– Qoyil(cha)man, ulug‘im! – dedi Po‘lag‘ur ketmon(n)i tarsillatib. – G‘alamisqa adab bering, g‘alamisqa.
Chopiq davom qilar edi. Musobaqachilar ko‘bchilikni besh-olti odim orqada qoldirib ilgariladilar. Quyosh betini yangicha oq bulut qoplag‘andek bo‘lib yorug‘liq loyqadi va tiq etkan shamol yurmay nafas olish ancha qiyinlashdi, chopiqchilarning manglaylaridag‘i ro‘mollari ter bilan ho‘llansa ham, hali siqib tashlayturg‘on darajaga yetmagan edi. Sergo‘sht yigitlarning yaxtak yelkalarida birmuncha ter nishonlari ko‘rindi.
Islom brigadir manglayig‘a terilib qolg‘on terni barmog‘i bilan sidirib tashlag‘ach, oldi ochiq yaxtagining bir bari bilan o‘zini yelpidi, ikkinchi qo‘li bilan ketmonga suyanib orqasig‘a – yong‘oq tomong‘a qaradi:
– Avaz, ha-ay!!
– Hovv!
– Otlarni pastka tushurib, o‘t bosqon bedaga bog‘la, qaytishingda o‘sha joydag‘i qo‘rg‘onlardan kosa yig‘ib kel. Hozir samovaring qaynag‘on bo‘lsa, bir qumg‘on choy damlab keltir!
– Xo‘b.
– Bormisiz, ulug‘! – dedi Po‘lag‘ur harakatdan to‘xtamag‘on holatda. – Halqumlar quridi-ku.
Musobaqachilar boshqalarni o‘nlab odim orqada qoldirdilar. Har ikkisi ham baravar bormoqda, ora-sira Po‘lag‘ur bir-ikki odim oldinlasa ham, Badal buni sezdi deguncha bir chiranib yetishmakda edi.
Po‘lag‘ur kutmaganda Badal ishdan to‘xtab, manglayidag‘i ro‘molini yeshib bet va gardan terlarini artib yelpindi va lippasidan nosqovog‘ini chiqarar ekan:
– To‘xta, kallaxom, nos otib olamiz! – dedi.
Vaqtni g‘animat bilgan Po‘lag‘ur to‘xtamadi.
– Nosing nimasi, men nosni tashladim… ko‘zing tindimi! – dedi.
– Qo‘yma, ko‘r! – dedi orqadan allakim.
– Qo‘ymayman, bu kun Badalingni(ng) iyig‘ini chiqaraman!
Vaziyatning yomong‘a aylanishini bilgan Badal qo‘lig‘a olg‘on nosqovoqdan nari-beri og‘zig‘a to‘kdi-da, ketmoniga yopishdi. Badalning shoshib qolg‘onlig‘ini orqadan ko‘rib turg‘on yigitlar qiyqiriq urdilar.
– Badalni shoshtirdi! Badalni esankiratdi!
– Bo‘sh kelma, Badal! Savalay ber, Roziq.
– Qiynab o‘ldiraman, qiynab! – dedi Po‘lag‘ur.
Nima bo‘lsa ham haligi to‘xtalishda Po‘lag‘ur to‘rt odim oldinlab qoldi, Badal esa yetib olish uchun hamma hunarini sarf qila boshladi. Hozir har ikkisi ham buhronli minutlarni kechirar edilar. Bularning jon achchig‘ida qilayotg‘on harakatlarini va chopiq sifatlarini ko‘zdan kechirib turg‘on Islom brigadir orqadan qichqirdi.
– Seplama(ga) aylanmangiz, yigitlar! Sen, kallaxom, boyag‘i ta’limni esingdan chiqarma!
Po‘lag‘ur orqasig‘a qaramay javob berdi:
– Ta’limingiz toshqa bitilgan.
Qumg‘onda choy kelishi bilan og‘zidag‘i tupugi qurig‘on chopiqchilar chug‘urchuqdek qumg‘ong‘a yopishdilar. Har kim piyolani ilgari to‘ldirishg‘a shoshildi, biroq musobaqachilar joylaridan qo‘zg‘olmadilar.
– Sizlar ham choy ichib oling, yigitlar, – dedi Islom brigadir.
Ulardan javob bo‘lmadi.
– Ular hali yosh, – dedi keksa bir kolxozchi, – ularg‘a choydan ham yuz suvi kerak.
– Bu kun Badal qizil salladan ajraladi-yov.
– Ajralmaydi, – dedi kechagi kun Badaldan yengilgan Sohibtoy, – Badal chapdast.
– Qancha chapdast bo‘lsa ham, bir haftadan beri kurashib charchag‘on, – dedi keksa kolxozchi, – besh qadam o‘zidan o‘tqazdimi, bu endi bo‘lmaydi, degan gap bo‘ladir.
– Badal cho‘zilib qopti, kechagi dabdabasi yo‘q.
– Ko‘ring, bizlardan xili quvroq ekan, Jalil, – dedi o‘tkan kun Badaldan yengilgan Rahimberdi, – bu itdan tuqqon ko‘r Badalning mazasi ketkan kunni chog‘lab bellashdi-da!
– Men so‘zlaringga qo‘shilolmayman, – dedi orqaroqda choy ichib o‘ltirg‘on xondiq yigit, – humsongning iligi to‘la.
Bir piyoladan choy ichib surnayni ho‘llagach, ular chopiqqa tushdilar.
Badal Po‘lag‘urni quvlab ketmakda, Po‘lag‘ur o‘ziga yetkazish o‘rnig‘a, bil’aks, undan asta-sekin uzoqlashib bormoqda edi. Bu kichkina muvaffaqiyat Po‘lag‘urg‘a qanchaliq ruh va kuch bag‘ishlasa, Badalni o‘shanchaliq bo‘shashtirib, ruhsizlantirmoqda edi. Har ikkisi ham obdon terlab oldilar. Ayniqsa, Po‘lag‘urning yaxtagi suvg‘a solib olg‘ondek shalabbo bo‘ldi. Shalop-shulip qilib xalaqit bera boshladi.
– Yeshsam qutulamanmi! – deb hayqirdi bir vaqt Po‘lag‘ur va yaxtagini yeshib chopilg‘on pushtaga itqitdi. Ishtonini lippa urib yana ketmonga yopishdi. Orqadag‘ilar kulushdilar.
– Oftob uradi, kallaxom! – dedi orqadan brigadir.
– Ey, men bu kun oftob bilan ham gaplashaman.
– Birozdan keyin enangni ko‘rsatadir, – dedi allakim.
– Ikkoving kelib choy ich! – dedi brigadir.
Biroz javobsiz chopiqni davom etdirib bordilar. Po‘lag‘ur chopib borg‘on holda orqasidag‘idan so‘radi:
– Ichamizmi, sherik?
– Ichsang, ichamiz.
Ikkisi ketmonni baravar tashlab pushtadagi qumg‘on yonig‘a keldi. Po‘lag‘ur bir piyolani Badalga quyub, ikkinchisini o‘ziga solar ekan, “dushmang‘a” manglay ostidan mo‘raladi.
– Tobing qalay, sherik?
– Yaxshi.
– Sallani urintirmay topshirsang deyman!
– Hali topshirishimg‘a vaqt bor.
– Anovi ketmonlarning bir-biridan turush farqig‘a ham qarab qo‘y.
– Besh qadam nari-beri bilan bir yerga bora olmaysan.
– Xo‘b, nosingni ol bo‘lmasa.
Choyli piyolalarini g‘o‘za ko‘lagasiga qo‘yib nos chekishdilar. Po‘lag‘urning quyoshda kuyib qorayg‘on yelka va bo‘yinlaridan to‘xtovsiz ter quyub turar edi, bo‘yun tomiri tez-tez tashqarini turtib, burun kataklari nafas olib chiqorg‘onda siqilib, kerilar edi. Badalning chekka tomirlari o‘qlog‘idek tashqarini turtub, ko‘zi qon quyg‘on kabi qizarg‘on edi.
Po‘lag‘ur nosni tuflab, qo‘lig‘a choyni olib og‘zini chayqadi.
– Sen, Badal, inim, boya bir yanglishding.
– Nega yanglishdim?
– Ish paytida nos chakib yanglishding, zantaloq nosni chakkaningdan keyin cho‘llatadi, bir narsa ichmasang, kishini abgor qiladir. Sen nos chakib olg‘on keyin, men arvohingg‘a fotiha o‘qib qo‘ydim. Darhaqiqat, har qancha urunsang ham menga yetib kelmading, qaytag‘a borg‘on sayin sudralding… Agar men choy ichishka ko‘nmasam, pushtada o‘lib qolg‘on bo‘lar eding… So‘kma-so‘kma, da’yus, senga o‘xshag‘on odam tarashlari ko‘r Roziqni ahmoqqa hisoblasalar ham, lekin men senga o‘xshash xom da’yusg‘a qirq yil dars beraman.
Ikkovi ikki piyoladan choy ichib olg‘uncha ermak uchun “shirin-shirin” so‘kushib oldilar-da, yana ketmon bilan olishib ketdilar.
Paxtaning boshi bir yuz elli metr chamasi bo‘lib, yanoqqa kelib bitar va yanoqdan e’tiboran soyg‘a tushkuncha ko‘ndalang egatli alohida taxta boshlanar edi. Egatning boshi yaqinlashqon sayin Badalning ko‘zi Po‘lag‘urning qatorig‘a tusha boshladi. Chunki Po‘lag‘ur Badaldan to‘qquz odim chamasi ilgarilagan edi.
Oradan yana besh daqiqa chamasi fursat o‘tib, Po‘lag‘ur Badalni o‘n odim chamasi orqada qoldirib o‘z hissasini bitirdi va hech narsaga qaramay yalang‘och yelkasiga ketmonni qo‘yib, chopiqlarning eng chetdagi qatorig‘a yurdi. Yoqimsiz qilib: “Savlatingga – g‘ayratingga qoyilman”, degan yallani aytib qo‘ydi, go‘yo bu bilan o‘zining muvaffaqiyatig‘a jar solg‘on edi. Kolxozchilar iljayishib oldilar.
– Kallaxom bajo! – dedi keksa kolxozchi.
– Bajolig‘in aytishg‘a hali vaqt erta, – dedi brigadir.
Brigadirning bu so‘zi maxtov kutib turg‘on Po‘lag‘urg‘a uncha yoqmadi
– Yetti yarim gazlik soyangiz bu yoqqa oqqanda-a? – dedi-da yangi qatordan chopiqni boshlay berdi. Bu so‘z bilan birdan hamma xoxolab yubordi. Chunki Po‘lag‘ur “etti yarim gazlik soya” deb brigadirning uzun bo‘yidan kinoya qilg‘on edi.
– Obbo to‘ymag‘ur, ulug‘ni oldi!
– Aslo ham yomon tishladi!
Bir necha vaqt kulgu orqasi uzulmay turdi. Islom brigadir ham qotib kular edi.

* * *

Po‘lag‘ur yangi qatorni Badaldan o‘ttuz odim ilgari bitirib, Yunus otaning oldig‘a keldi. Manglayini tangg‘ig‘on ro‘molini yeshib, ustudan chelakdagi suvdan quydi, siqib tashlag‘ach manglayini yangidan tang‘ib oldi. Qozonidag‘i asta-sekin qaynab turg‘on oshqa uzoqdan mo‘ralab, “menikini serqatiqroq qilasiz!” dedi va Badal kelayotqon qatorning yonig‘a, o‘zining bu kungi uchunchi qatorig‘a tushdi.
Negadir hozir chopiq(chi)lar orasidag‘i boya davom etib turg‘on choq-choq va bordi-keldi gaplar bitib, o‘rtani bir jimlik qoplab bormoqda edi. Musobaqachilardan boshqalarning ketmonlari ham suvi ozayg‘on objuvozning poyko‘pidek salang‘lab-salang‘lab yerga tusha boshladi. Ular ikkinchi qatorni bitirayozg‘on paytda bu salang‘lanish yana boshqacha tus olib, ba’zan yuqori ko‘tarilgan ketmonlar aljib bir-birlariga taraq-turuq to‘qunib ham ketdilar. Ketmonlar tuqushg‘ondan keyin o‘zaro ola-g‘ovurlar kulgu va gap boshlandi.
– Mastmisan? – dedi ketmoni to‘qunishqonning biri ikkinchisiga.
– Mast emasman, do‘lda hech gap qolmadi.
Brigadir bularning so‘zidan iljaydi va o‘z yaqinida yurgan Yunus otag‘a hayqirdi:
– Bularning janjalini eshitasizmi?!
– Eshitib turibman, – dedi ota tishsiz og‘zini iljaytirib. – Oshning o‘tini boya o‘churganman, biroz sovisa, qatiqlayman.
Islom brigadir chopiqchilarg‘a o‘zlarini ozg‘ina tetik tutushka tavsiya qilib, “suv bo‘yig‘acha” sal qolg‘onlig‘ini aytib o‘tdi.
O‘z qatorini bitirganlar birin-sirin ishdan chiqib, Yunus ota suv sepib kiyiz to‘shagan joyg‘a – o‘ruk tegiga kelib o‘ltira boshladilar. Avaz ularg‘a bir piyoladan ko‘k choy berib turdi.
Brigadir ham o‘z qatorini bitirib ketmonini pushtaga yumalatdi. Yelpina-elpina qozon ustuga keldi.
– Kechlik kulchatoyning go‘shtini ko‘tarib qo‘yg‘onmisiz? – deb so‘radi otadan.
– Ha, chelakka solib o‘rukka osib qo‘ydim.
– Ko‘pchilikka yetar?
– Bemalol yetadir, yigirma besh qadoq go‘sht yetmasinmi?
Brigadir qozon boshidan musobaqachilar qatorig‘a bordi. Po‘lag‘ur yangi qatorning yarmidan ham o‘tkan, Badal esa undan yigirma metr chamasi orqada borar edi.
– Bas endi, oshqa chiqinglar.
Brigadir chopiqchilar yonida qo‘lini yuvar ekan, Po‘lag‘urning boyag‘i payravi esiga tushib ketdi.
– Kallaxomning mendan achchig‘lang‘oni ham to‘g‘ri, bu kun Badalning mazasi yo‘q.
– Mazasi qochdi, deb aytdim- ku.
– Endi ham mazasi qochmasinmi, yetti kundan buyon jon otib keladir, – dedi yonboshlab yotg‘on keksa kolxozchi.
Musobaqachilar ham ishdan chiqdilar. Badal qizil sallani boshidan olib o‘zini yelpib kelar edi, orqada Po‘lag‘ur manglay ro‘moli bilan yalang‘och badanini artib terini qurg‘atar edi.
– Ha, Badal, maza jo‘qpa? – dedi Sohibtoy.
– Maza qochdi, – dedi Badal boshini chayqab.
“Dushman”ning o‘z og‘zidan chiqqan “maza qochdi” so‘zi bilan Po‘lag‘ur diringlab yuqori sakradi va ayg‘ircha kishnab yubordi. Kolxozchilar qiyqirib kuldilar.
– Obbo, harom qotqir-ay! – dedi Rahimberdi. – Badalni yengdingmi?
– Bu hali hisob emas, – dedi brigadir, – loaqal yuz odim oldinlamasa, men hisobg‘a olmayman.
– Xo‘b, xo‘jayin, xo‘b, – dedi Po‘lag‘ur, – kechki payt kolxozning novcha muftisi (kulgu) mendan ikki yuz odimni hisoblab olsin, faqat hozir menim nonimni ikkita, oshimni uch taboq qilishg‘a fatvo bersangiz, bas.
Avaz kolxozchilarg‘a bittadan non ulashib chiqib brigadirga ham bitta non berib o‘tdi. Navbat Po‘lag‘urg‘a yetkanda Avaz brigadirga qarab to‘xtadi.
– To‘ymag‘urg‘a ikkita non ber, Badalga ham ikkita, – dedi brigadir.
Chopiqchilarg‘a bir toboqdan osh berildi, to‘rt kishiga tovoq yetishmagan edi, ikki piyolasi bir tovoq hisobidan ular ham tinchitildilar. Birinchi navbat osh ichilib, ikkinchi qayta osh suzildi. Lekin bunisi birinchi tovoq kabi tez bo‘shamadi, chopiqchilar manglay va bo‘yinlaridag‘i terlarini artib turushg‘a ko‘brak ovora bo‘ldilar.
Po‘lag‘ur ikkinchi tovoqni bo‘shatib nonni ham yeb bitirgan edi.
– Faqirniki uch tovoqmi, ulug‘? – deb brigadirdan so‘radi.
Brigadirdan “ha” javobini olg‘ondan so‘ng tovog‘ini Avazga uzatdi:
– Juda ham to‘ldirma, bunisi o‘zi itlik!
Gurr etgan kulgu ko‘tarildi.
– Shoshma, Avaz o‘g‘lon, – dedi Po‘lag‘ur, – jazni sal ortig‘roq tashla, domla Roziq oxung‘a desang, o‘zi biladi.
Chopiqchilarg‘a yana yarim tovoqdan osh tegdi. Oshdan keyin bir piyoladan choy ichib, og‘izni tozaladilar, ariqcha ichida o‘ltirmay chopiqqa tushdilar. Chunki yana bir soat chamasi ishlangandan so‘ng quyosh tik ko‘tarilib kun obdon qizg‘onda hammalari ishdan chiqib, bir yarim-ikki soat chamasi uxlab olar edilar. Shunda ular tilagancha choy ichar edilar.
Kechki osh to‘g‘risida Yunus ota bilan Avazga ba’zi ta’limotlarni bergandan so‘ng brigadir ham chopiqqa keldi.
Quyosh qizig‘ondan qizib boradir, ko‘kdagi qushlar uchushdan to‘xtadilar, g‘o‘za ustuda uchub yurgan oq-sariq kapalaklar g‘o‘za bag‘rig‘a kirib yashirindilar, chumoli va chigirtkalar ham kesak va o‘t ostig‘a kirib yotadirlar. Atrof og‘ir bir sukutga ketadir, ammo bu jimlikni kolxozchilarning kesakka to‘qung‘on ketmon tovushlari buzib turdi. Quyosh tig‘i badanga yasmoq oynadan o‘tkan kabi jozillab to‘qunadir, shamol yo‘q, ketmonning ko‘tarilib-tushush sur’atidan hosil bo‘lg‘on shamol ham, issig‘ bo‘g‘ bo‘lib dimoqqa uradir. Ayniqsa, hozir ko‘brak burqiy boshlag‘on chang, tong‘loyni qaqratib, chopiqchilarni o‘qchitadir. Yigitlar dam-badam to‘xtalib yelpinadilar, manglaylaridan favqulodda quyib turg‘on terni artib ro‘mollarni siqib tashladilar. Etiklilariga unchalik sezilmasa ham, yalang oyoqlarig‘a qizg‘in kesakda uzoq bosib turush mumkin bo‘lmay qoladi: tez-tez bir o‘rundan ikkinchi o‘rung‘a sakray boshladilar.
Musobaqachilardan Po‘lag‘ur o‘zining uchinchi qatorini bitirib to‘rtinchini ham yarimlatadir. Ammo Badal uchinchi qatorni bitirish oldida turadir. Boshqalar uchun uchunchini bitirishga hali anchagina bor.
Hamma hozir mo‘ljalli chopiqni ham bitirib olishdan boshqani o‘ylamaydir. Gapirishga ham toqat yo‘q, chunki og‘iz yelimlanib tupuklar qurig‘on, to‘g‘risini aytkanda, gap eshitish ham ko‘ngilni behuzur qiladi. Mana shunday buhronli nozik bir vaqtda, hech kim kutmagan va o‘ylamag‘on bir paytda Po‘lag‘ur ashula qilib yubormasinmi?
Shunday hammani chor-nochor kuldirib “mattaso‘f” Po‘lag‘ur hamma tovshini qo‘yib og‘zig‘a to‘g‘ru kelgan “terma” baytlardan “o‘nlar” edi.
Qoplog‘oning somonmi, xonim,
Chopiqchilar omonmi, begim.
Uzoq qir ham Po‘lag‘urni javobsiz qoldirmaydi:
Chopiqchilar omonmi, begim…
Chopiqchilar Po‘lag‘urning namoyishkorona ashulalariga iljayib olsalar ham bu haqda yonlaridag‘i o‘rtoqlari bilan fikr olishib turmadilar. Chunki quyosh hozir zolimona to‘n kiyib kolxoz bolalarini majburiy sukutka yuborg‘on edi.
O‘z qatorlarini bitirgan chopiqchilar so‘zsizgina ketmonlarini yelkalariga qo‘yib shilqillag‘on holda yong‘oqning salqinig‘a jo‘nay boshladilar. Kelib ketmonlarini chetka tashlag‘oncha samovar tevaragidagi piyolalarga sovutilib qo‘yilg‘on ko‘k choyni ichib uzun nafas olg‘och, yangi piyolani to‘ldirib Yunus ota tomonidan yozilib qo‘yilg‘on bo‘z ko‘rpacha va yostiqlari ustiga yaslana berdilar.
Musobaqachilardan boshqalar ishdan chiqib bir-ikki piyoladan choy ichib olg‘onlaridan so‘ng nafaslar rostlanib, og‘izlar suvlandi. Badanga jon kirgandek bo‘ldi. Orada bir-yarim so‘z ham eshitilib qoldi.
– Senlar ham ishni to‘xtat! – deb baqirdi musobaqachilarga brigadir.
Shuni kutib turg‘ondek Badal ketmonni egatka yumalatib yong‘oq ostig‘a qarab yurdi. Ammo Po‘lag‘ur hanuz o‘zining “makki-chakki” ashulasini aytib, borib yetishka o‘n odimcha qolg‘on qatorni bitirish uchun intilmakda edi. Badal boshidag‘i qizil sallani olib Po‘lag‘urning yo‘li ustiga tashladi.
Islom brigadir yo‘l ustuda Badalni bir piyola yarim sovitilg‘on ko‘k choy bilan kutib turmakda edi. Ko‘k choyni Badalga uzatar ekan: “Balli, yigit, yetti kunga chidading-a, ich choyni”, deb qarshiladi. Yaslanib yotqon kolxozchilar ham Badalning yetti kun ichida ko‘rsatkan qahramonlig‘ini taqdir etdilar.
– Yana uch kun chidayman, degan edim, – dedi Badal terini qotirish uchun o‘zini yelpinar ekan.
– Odam fo‘lod emas, holbuki, fo‘lod ham yeyiladi, – dedi keksa kolxozchi.
Birozdan keyin qizil sallani boshig‘a o‘rab, yalang‘och Po‘lag‘ur ham chiqib keldi. Yalang‘och badani misdek kuyib, yomg‘ur kabi oqayotqon teri ishtonig‘a oqib tushmakda, ishton esa suvg‘a solg‘ondek terga bo‘kkan edi. Buning hozirg‘i ko‘rinishi hindilarning o‘luk yoqaturg‘on go‘rgovlari(ni) xotirlatmoqda edi.
Islom brigadir Po‘lag‘urni ham Badal kabi yo‘l ustida yarim sovuq ko‘k choy bilan qarshiladi. Ammo qo‘lidag‘i ko‘k choy bu gal ikki piyolada edi. Bulardan birini Po‘lag‘urg‘a tutdi.
– Bu kun Badalni yengdik, balli, yigit! – dedi. – Biroq u yetti kishini yenggandan so‘ng yengildi, chunki Badal charchag‘on, yengilishga majbur edi. Shuning uchun biz uni sendan yengildi deb aytolmaymiz. Basharti sen ham yetti kishini yengsang, Badal bilan tenglashkan bo‘lasan, sakkizini yengsang-chi, Badalni yenggan bo‘lasan… A, shunday emasmi, o‘rtoqlar?
Yaslanib yotqonlar bir og‘izdan:
– To‘g‘ri, shunday… – deb javob berdilar.
– Xo‘b, – dedi Islom brigadir va Po‘lag‘urni choyni ichishka buyurub, o‘zi qo‘lidag‘i bir piyola choy bilan bir-ikki qadam olding‘a yurdi. – Og‘aynilar! – dedi yaslang‘on kolxozchilarg‘a xitoban. – Biz hozirg‘i singari va boshqacha musobaqalar bilan kolxozimizning boshqa brigadalariga qarag‘onda ancha ilgarida boramiz; boshqalar ikkinchi chopiqni bajarib turg‘onda biz uchunchi chopiqni bitirish arafasida turamiz. Bu nimadan? Bu albatta shuning singari musobaqalarimizning hamisha davom etkanligidandir. Hozir bizning ko‘b bo‘lsa o‘n kunlik chopig‘imiz qoldi, shu chopiqni bir kun ilgarida bitirsak, avval bizning, so‘ngra mamlakatimizning foydasidir. Mana shu loaqal bir kun ilgarrak bitirishimizning birinchi shartlaridan bo‘lg‘on oramizdag‘i musobaqani davom ettirishni tilagan o‘rtoq o‘rnidan turib kelsin-da, menim qo‘limdag‘i ko‘kchoyni ichsin; bu kunmas erta uchun o‘rtoq “kallakdor ro‘yinatan” bilan (kulgu) qo‘l olishsin.
Brigadirning Firdavsiy ta’biricha ketkan “kallakdor ro‘yinatan”i boshida qizil sallasi, yalang‘och tani, ho‘l ishtoni bilan so‘l qo‘lini chap biqinig‘a tirab, o‘ng qo‘li bilan bo‘sh piyolani g‘oz ushlab, g‘ilay ko‘zini ko‘kka qaratg‘on holda olding‘a tomon besh-olti qadam bosdi, kolxozchilar o‘z rolini joyida ado qilg‘on Po‘lag‘urning bu harakatidan kulib qotdilar. Kulgu orasi anov kun Badaldan yengilgan Nosir o‘rnidan turib kelib brigadirning qo‘lidag‘i sovuq choyni sumurib ichdi va shu holda ustiga “kallakdor ro‘yinatan” yetib kelib, qaddini yuqori cho‘zib go‘yo sher kabi qurqirag‘on tovush chiqardi:
– Ertaga men bilan panjalashaturg‘on senmi?
Nosir ham qurqurab javob qaytardi:
– Men! Nomim Nosir sayyor Toshkentiy!
Yana kulgu ko‘tarilib, serkulgularning ko‘zlariga yoshlar chiqdi.
Ikki soatg‘ina vaqtg‘a kolxoz bolalarini ishdan qochirg‘on quyosh o‘t to‘nini kiyib yer yuziga olov pufladi. G‘o‘za ustlari oq tutunli ko‘rinishga kirib barglari ham tozi itning qulog‘idek shalpayadir. Uzoq-uzoqda boya ko‘karib ko‘ringan g‘o‘zalar, hozir oq tumanga burkanib ko‘z ilg‘amay turg‘on holg‘a keladirlar. Oq tumanning ustroqlari quyidan o‘t yoqqondek yallug‘ beradirlar. Negadir yong‘oq daraxtining tanasida, atroflab suv sizib tusha boshladi. Tartibsiz holda cho‘zilib uxlag‘on kolxozchilarning ham chakkalaridan suv sizadir… Atrof jimjit. O‘ttiz-qirq qadam naridagi kichkina chakalak ichida yigitlarning uyqusig‘a xalal bermaslikka tirishg‘on Yunus ota shitirlatmasdang‘ina cho‘pchak terib yuriydi.

Bitdi.
Abdulla Qodiriy.
Toshkent. 20 iyul 1932 y.

(“O‘zbek sho‘ro adabiyoti”, 1932 yil, 3-son. 27–34-betlar)

*************

Bir hikoya qismati

To‘g‘risi, Abdulla Qodiriy ijodi bo‘yicha shu kunga qadar qayta nashr qilingan asarlar adib ijodiy laboratoriyasi tugal manzarasini namoyon qiladigandek taassurot qoldirar edi. Adibning xayolda pishitib, rejaga olgan romanlarining, afsuski, nomlari ma’lum, yozib-yozilmagani aniq emas; qo‘lyozmalaridan esa haligacha darak yo‘q. Shuningdek, Abdulla Qodiriyning o‘z davri matbuotida va kitob holida bosilgan badiiy asarlarining barcha nusxalari ham maxsus qiyosiy o‘rganilib, hozirgacha tugal tadqiq va tabdil qilinmadi.
Abdulla Qodiriy adabiy merosiga oid muhim va yangi bir gap shuki, “O‘zbekiston sho‘ro adabiyoti” jurnalining 1932 yili chiqqan 3-sonida adibning “Quyosh bilan ham kurashaman” nomli hikoyasi bosiladi. Biroq bu hikoya adib to‘plamlarida qayta nashr bo‘lmagan; hatto nomi asarlari ro‘yxatiga ham kiritilgan emas. Buning ma’lum sababi bor, albatta…
Hikoyaning umumpafosida “Obid ketmon”ga yaqinlik seziladi. Zotan, qissani yozuvchi 1932–34 yillar oralig‘ida, Habibulla Qodiriy ta’biri bilan aytganda, “…elkasida ryukzak, qishloqma-qishloq, yalangoyoq yurib, dalalarni kezib, qo‘lida ketmon, paxta chopiqlarida qatnashib, bobodehqonlar bilan suhbatlashib yozgan”. “Quyosh bilan ham kurashaman” hikoyasi ham xuddi shunday ijodiy safar, sayohat, mehnat-mashaqqatlar hosilasi ekaniga shubha yo‘q.
“Ey, men bu kun oftob bilan ham gaplashaman” – bu shaxdu shijoat hikoyaning bosh qahramoni Po‘lag‘urga tegishli. Hikoyada XX asrning 30-yillaridagi o‘zbeklar hayoti, xususan, g‘o‘za parvarishi, paxtachilik bilan bog‘liq turmush tarzi tasvirlanadi. Unda bo‘rtib, ko‘zga yaqqol ko‘rinib turgan to‘laqonli obraz bor: Po‘lag‘ur. Barcha voqelik, dalada kechayotgan musobaqa shu – tashqi ko‘rinishi ham, tabiati ham boshqalardan ancha farq qiladigan, Badal bilan bahslashib, chopiqda uni yengib chiqadigan Po‘lag‘ur – Roziq ko‘r tegrasida kechadi. Boshqa intrigalar, tasvir, tavsiya va suhbatlar shu qahramon tabiatini ochishga xizmat qiladi.
Chopiqchilar o‘rtasidagi bo‘lib o‘tgan o‘zaro turli qitmir gaplar, hazillar, beg‘araz piching va kinoyalar hikoyaning samimiyatini ta’minlaydi.
Bizningcha, ushbu hikoya “Obid ketmon” qissasini yozish arafasidagi jiddiy bir tajriba sanaladi. Zero, Obid ketmon va Po‘lag‘ur-Roziq qaysidir darajada, deylik, mardligi, mehnatkashligi, kuch-quvvatga to‘lgani, individual xarakteri bilan o‘zaro yaqin obrazlardir.
Hikoyada Abdulla Qodiriyning insonni tasvirlash san’atiga xos badiiy mahorat ko‘zga tashlanadi: “G‘ilay yigit, ya’ni brigadirning ta’biricha “kallaxom”ning asli ismi Roziq bo‘lib, favqulodda yaratilg‘onlig‘idan bo‘lsa kerak, uning shaxsig‘a anchagina laqab to‘qig‘on edilar. Siylag‘on kishi uni, o‘z ismi bo‘lg‘on “Roziq” bilan atab chaqirar edi, birovlar “kallaxom” deb undar edi. Uchinchilar “po‘lag‘ur” va to‘rtinchilar, hazilmandlar esa, to‘g‘ridan-to‘g‘ri “ko‘r” deb qo‘yaqolar edilar. Lekin “g‘ilay” deb hech kim atamas, ehtimolki, Roziqqa nisbatan “g‘ilay” so‘zini “hayf” yoki “essiz” hisoblar edilar. Bu laqablarni Roziqning o‘zi tomonidan qarshilanish masalasiga kelganda, u bunday laqablardan chumoli chaqqancha ham ranjimas, bil’aks, tabiatiga “qo‘shimcha” tariqasida bag‘ishlang‘on “qiziqliq”laridan ozg‘ina ishlatib qo‘yishg‘a ruxsat berilganligini sezar, Roziqqa taqilg‘on laqablardan “Po‘lag‘ur” so‘zi, uning yaratilish sifatini yaxshi gavdalantirganlikdan biz ham bundan so‘ng Roziqning asil ismini atamay, “Po‘lag‘ur” deb yuritamiz”.
Ma’lumki, adib boshqa asarlarida ham o‘z qahramonlarini shunga yaqin uslubda, ularning xarakteri-tabiatiga xos xususiyatlarni bir nuqtaga jamlab tavsiflaydi; ismlari ma’no tashiydi.
Hikoyada yoz manzarasi, peyzaj, quyosh tafti, dimiqqan havo, chopiqchilar yuzidan oqayotgan terlar harorati aniq his etiladi; tilida dehqonchilikka oid ko‘plab atama-so‘zlar uchraydi. Bu esa yozuvchining dehqon tilini maxsus o‘rganganidan dalolat beradi… Shijoat bilan dalada ishlayotgan Po‘lag‘urni yonidagi sheriklari: “Boshingga oftob uradi”, deya ogohlantirganida u: “Ey, men bu kun oftob bilan ham gaplashaman!” deb yuboradi. Hikoya sarlavhasi shu dialogdagi gapdan o‘zgartirib tanlangan.
Eng qizig‘i shundaki, bu hikoyasini yozuvchi keyinchalik “Obid ketmon” qissasi ichiga, aynan shu nom ostida bir fasl qilib kiritadi.
“Obid ketmon” qissasida juda ko‘p obrazlar bor. Batafsil o‘tmishi, tarixi berilgan Mulla Obid, Berdi tatar, Rafiqov va boshqalar asarda boshdan-oxir qatnashadi. Ikkinchi darajali qahramonlar son-sanog‘i ham ko‘pchilikni tashkil etadi; ularning ayrimlari gapdon, serharakat. Biroq “Quyosh bilan ham kurashaman” faslidagi obrazlar boshqalardek juda faol emas. Hikoyadagi Po‘lag‘ur, Badal, Yunus ota, Islom brigadir, Avaz kabi obrazlar qissaning ikkinchi bo‘limi yettinchi faslida, ya’ni asarning to‘rtdan uch qismi bayonidan keyin sahnaga chiqadilar. Shungacha yozilgan sahifalarda, biror epizodda ular umuman qatnashmaydi. Hikoya biroz moslab, adabiy matni to‘qimasiga singdirilgandan keyingi sahifalarda ham Islom bo‘ltakboshi, Po‘lag‘ur, Badal obrazlari bir-ikki marta tilga olinadi, xolos: Islom bo‘ltakboshi bir yig‘inda ikki og‘iz gapiradi; paxta terimi kunlari beshinchi bo‘ltakda “hanuz Po‘lag‘ur bilan Badalboylar orasida musobaqa” davom etayotgani eslanadi.
Bunday alohidalik hikoyaning mustaqil asar sifatida o‘ziga xos poetik strukturasi bilan maydonga kelganidan darak beradi.
Adib “Quyosh bilan ham kurashaman” hikoyasini “Obid ketmon” tarkibiga hech qiynalmasdan joylashtiradi. Birinchidan har ikki asar mavzusi bir xil: dehqon xo‘jaligining ahvoli. Ikkinchidan, qissaga kiritilgan mahalida Islom bo‘ltakboshi rahbarlik qilayotgan bo‘lim Obid ketmon rais bo‘lgan “Chetan” kolxozining tarkibida zikr etiladi. Hikoya voqeligi o‘quvchi xayolida jamoa xo‘jaligining biridagi ish jarayonida kechayotgandek taassurot qoldiradi. Jurnal nusxasida “Chetan” degan xo‘jalik nomi umuman tilga olinmaydi. Uchinchidan, hikoya qissa ichiga olib kirilar ekan, asar boshidan ishtirok etib kelayotgan obrazlardan birining nomini Po‘lag‘ur: “Xatib domlaning ola sigiri ham shuniki, deng”, deya hazillashib esga oladi. Bu usul ham hikoyaning qissa tarkibiga tabiiy singib ketishiga yordam beradi.
Alohida ta’kidlash kerakki, hikoya matni “Obid ketmon” tarkibida kelgan matndan ma’lum darajada farq qiladi. Hikoyadagi ayrim so‘z va so‘z birikmalari tahrir etilgan; zaruratga ko‘ra qisqartirilgan hamda poetik nutq qissaning umumpafosiga, ritmiga moslash uchun ba’zi o‘zgartirishlar kiritilgan. Hikoyada tanlangan bayon usulini qissa ohangiga moslashda barcha gaplarning kesim qismida bir-ikki tovush o‘zgarishi bor. Hikoyadagi barcha gaplarning kesimlari “bug‘ga aylandi“ “chopiqqa tushdilar”, “tarqala boshladi”, “otag‘a hayqirdi”, “dedi Po‘lag‘ur”, “ko‘zlariga yoshlar chiqdi” shaklida aniq o‘tgan zamon fe’li ifodalanadi. Bularning barchasi qissa boshidan beri davom etib kelayotgan bayon manerasiga, matn ritmi va pafosiga moslanib, bir-ikki tovush qo‘shiladi. Deylik, unda gapning kesimi “bug‘ga aylanadi”, “chopiqqa tushadilar”, “tarqala boshlaydi”, “otag‘a hayqiradi”, “deydi Po‘lag‘ur”, “ko‘zlariga yoshlar chiqadi” tarzida hozirgi zamon fe’llari ko‘rinishini oladi. Ammo bu ifodadan ham voqelik bo‘lib o‘tgani aniq o‘z aksini topgan, albatta. Shuningdek, hikoya qissa tarkibiga kiritilganda “brigadir – bo‘ltakboshi”, “ingichka – nafis”, “egat – pushta”, “g‘ilay – beo‘xshoq”, “sergo‘sht – etliroq”, “surnay – halqum”, “chog‘lab – juplab”, “ro‘mol – xom surp”, “oq tuman – oq tutun”, “atrof jimjit – tevarak tinch”, “Oshning o‘tini boya o‘chirganman – Oshning o‘tini yaqinda to‘xtatdim”, “Nomim Nosir sayyor Toshkandiy – Nomim Nosir sayyori Samarqandiy” kabi tahrirlar amalga oshiriladi. Albatta, bunday o‘zgarishlarning qaysilari o‘rinli yoki o‘rinsiz ekanini badiiy matndan tashqarida, uzib olingan bunday so‘z, so‘z birikmasi va sodda gaplardan ilg‘ab olish hamda ularga baho berish qiyin.
Hikoyada Po‘lag‘urning g‘oliblik nashidasini adib: “Buning hozirg‘i ko‘rinishi hindilarning o‘luk yoqaturg‘on go‘rkovlarini xotirlatmoqda edi”, degan o‘xshatish bilan tasvirlaydi. Bu tasviriy gap qissa nusxasida yo‘q. Ehtimol, hind go‘rkovini o‘zbek o‘quvchisi tasavvur qilishi qiyinligini o‘ylab, yozuvchi uni qisqartirgandir. Ba’zan hikoya tarkibida kelgan: “Islom brigadir Po‘lag‘urni ham Badal kabi yo‘l ustida yarim sovuq ko‘k choy bilan qarshiladi. Ammo qo‘lidag‘i ko‘k choy bu gal ikki piyolada edi. Bulardan birini Po‘lag‘urg‘a tutdi” jumlasi qissada “Islomboy uni ham ko‘k choy bilan qarshilaydi” ko‘rinishida ixchamlashgani, shuningdek, hikoyadagi ba’zi dialoglar, sifatlash va o‘xshatishlar ham tahrirga uchragani kuzatildi.
Aslida adib jurnalda bosilgan bu asarini “Obid ketmon” qissasining bir parchasi o‘rnida emas, balki alohida syujet va kompozitsiyaga ega hikoya sifatida e’lon qildi. Sarlavhadan keyin qavs ichida “hikoya” deb janrini aniq yozdi. Ikkinchidan, hikoya oxirida adibning barcha tugal asarlariga xos butunlikni anglatadigan “Bitdi. Abdulla Qodiriy. Toshkent. 20 iyul, 1932 y.” aniqligi ham bor.
Taxminimizcha, yozuvchi zamonaviy qishloq hayoti, dehqonlarning turmush tarzi to‘g‘risidagi nisbatan ulkan hajmli “Obid ketmon” qissasidan oldin shu hikoyasini yozib, qalamini sinab, bir charxlab olgan ko‘rinadi.
Umuman olganda, bir sarlavha ostida berilgan ikkita adabiy matnga alohida hodisa, ya’ni qissaning bir parchasi va alohida hikoya sifatida qarash o‘rinlidir. Shu bois adibning “Quyosh bilan ham kurashaman” hikoyasi boshqa kichik asarlari qatoridan o‘rin olishi maqsadga muvofiqdir. Bu ham Abdulla Qodiriy badiiy mahoratining bir qirrasini anglashga yordam beradi.
Shu qismati munosabati bilan aytmoqchimizki, Abdulla Qodiriy qo‘llagan bu usul va tajriba dunyo adabiyotida, hatto bugungi adabiy jarayondagi o‘zimizning adiblarimiz ijodida ham uchraydi. Bu muammo boshqa maqolaning mavzusi.
Hikoyani nashrga tayyorlash jarayonida o‘sha davr jurnal tahririyati tomonidan yo‘l qo‘yilgan ayrim texnik nuqsonlar, imloviy xatolar “Obid ketmon”ning 1935 yilgi nashriga qiyosan o‘zgartirildi, juz’iy o‘rinlarda hikoya tili bugungi adabiy tilga moslashtirildi, ayni paytda muallif imlosi saqlab qolindi.

Bahodir KARIMOV,
filologiya fanlari doktori

«Jahon adabiyoti» jurnali, 2016 yil, 4-son$kitap$, 3505) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- jadid-hikoyalari (10 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('jadid-hikoyalari', $kitap$Behbudiy, Munavvarqori, Fitrat, Botu$kitap$, array['oyku', 'klasik']::text[], '#2A4A3A', '#E6F4EE', null, $kitap${"uz": "Jadid ma’rifatparvarlarining hikoyalari: Mahmudxo‘ja Behbudiy, Munavvarqori Abdurashidxonov, Abdurauf Fitrat va Botu qalamiga mansub o‘nta hikoya.", "tr": "Ceditçi aydınların öyküleri: Mahmudhoca Behbudi, Münevver Kari, Abdurrauf Fıtrat ve Botu'nun kaleminden on öykü.", "en": "Ten stories by the Jadid reformers Mahmudxo‘ja Behbudiy, Munavvarqori Abdurashidxonov, Abdurauf Fitrat and Botu."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('jadid-hikoyalari', 'uz', $kitap$Jadid hikoyalari$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'jadid-hikoyalari' and lang = 'uz' and idx >= 10;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 0, $kitap$Mahmudxo‘ja Behbudiy. Bir vafolik zaifa xususida hikoya$kitap$, $kitap$Ushbu vaqtdin 1500 yil muqaddam Shom viloyatida dengiz labida Iskalun va yoki Jura nomliq bir katta shahar bor ekan. Mazkur shaharda bir katta savdogar va aning xotuni bor ekan va o‘shal savdogarning yoshi 35 yoshda va xotuni 24 yoshda ekan. Mazkur xotunni eri kemaga o‘lturub olis shaharlarg‘a sayyohlik va savdogarlik qilar ekan va ul savdogar nihoyatda yuraklik va daler ekan va aning xotuni nihoyatda chiroylik va muloyim xulqlik bo‘lub, aning eri birlan oshno bo‘lgan odamlar hech bir vaqt andin yomon ish ko‘rmay va yomon so‘z eshitmabdurlar va tamomi shahar fuqarolari mazkur er-xotunni do‘stlik tutub, alarni e’zoz qilib, xususan, mazkur xotun xususida aytar ekanlarkim, bul tariqa chiroylik va muloyim ko‘ngullik xotunning eri albatta saodatmand va sarafroz bo‘lsa kerak deb. Mazkur xotunning otasi ulamo bo‘lub, o‘z qiziga har xil ilmlarni o‘rgatkon ekan va yana ul xotun uy ro‘zgorig‘a saranjomlik bo‘lub, o‘z ishlarini qilmoqqa yaxshi sa’y va taraddud aylar ekan va mundin boshqa ul xotun xushovoz va farosatlik bo‘lub, bir nag‘ma ilan yaxshi navo qilmoqqa o‘z tab’idin tab’i nazm qilubdur. Har kim mazkur savdogarg‘a mehmon bo‘lgan vaqtda aning xotunining muomalasini ko‘rub, taajjubga qolib, har xil istehsonni aytar edilar.
Ul er-xotun bir-birlari birlan do‘stlik va yaxshi robitada bo‘lib turar ekan. Erining ota-bobolaridin bir katta hovli meros qolib va har xil meva va daraxtlik yaxshi bog‘ ham bor ekan. O‘shal bog‘ni ichidag‘i daraxtlarning soyasida ishlardin forug‘ bo‘lgandin keyin er-xotun o‘lturub istirohat qilar edilar va alardin bir o‘g‘ul va bir qiz farzand bo‘lub va alar birlan erining onasi beva xotun ham istiqomat aylab, mazkur ikki farzandi o‘ynagan vaqtda kampir alarni parvarish qilib turar ekan va uy ichida har xil qiymatbaholik va munaqqashlik asboblar bo‘lub, xususan, xotunning harakati ilan tamomi imorat nihoyatda toza va pokiza va chiroylik holda turgan ekan.
Savdo uchun o‘shal boyning 15 adad katta kemasi bor edi va mazkur kemalari birlan o‘shal boy sandal va kofur va javzi hindiy va bo‘lak qimmatbaho nimarsalarni olib, har xil katta shaharlarga borib sotib, yaxshi foyda ko‘rar ekan va ham o‘z boylig‘ini baland darajag‘a ko‘tarmakka sa’y qilar ekan va xotuni bir necha martaba xafalik ilan o‘z erig‘a aytar ekankim: «Xudoga shukr, bizning molimiz ko‘pdur, har xil hojatga kifoya qiladur va nima sababdin ul molni ko‘paytirmoqni xohlaysan va qanoat qilmaysan?» – deb. Lekin eri achchig‘lanib javob berar ekankim: «Man bo‘lak boylardin kattaroq boy bo‘lmoqni xohlayman va tamomi boylardin kattaroq boy bo‘lub, o‘shal vaqtda bechora odamlarg‘a xayr va ehson qilaman», – deb. Xotuni o‘z ko‘nglida xafa bo‘lub hech nima demabdur va aning eri o‘ttuz adad kema tayyorlab va bo‘lak savdogarlardin nasiyag‘a har xil mol va ajnos olib dengizg‘a tushub jo‘nadi, bir kunda dengizda katta shamol va to‘lqun bo‘lub, yigirma-o‘ttuz kemasi g‘arq bo‘ldi va qolg‘on bir kemasi buzulub qolsa ham olis joyg‘a bormoqqa yaramay qolib, bul vajhdin mazkur boy noiloj o‘z vatanig‘a qaytganda o‘shal shaharning yaqinida bir qishloqda yamon qaroqchi odamlar bo‘lub, kemalarda yurgan odamlarg‘a qorong‘u vaqtda fonusni yorug‘i ilan katta tosh tarafig‘a yo‘l ko‘rsatar edi. O‘shal boy ham mazkur yorug‘lik fonusni ko‘rub to‘g‘ri ul fonusni yorug‘i tarafig‘a borganda kemasi toshga urulub kema g‘arq bo‘lub, aning ichidagi mollar kemadin darboni ustig‘a qolg‘on vaqtda mazkur qishloqdag‘i yomon qaroqchilar kichkina qayiqlarg‘a o‘lturub daryog‘a ketgan mollarni olib ketdilar. Mazkur boy va aning odamlari suvg‘a g‘arq bo‘ldi. Lekin boy suvg‘a g‘arq bo‘lsa ham o‘lmay, bir taxtani ushlab daryodin xalos bo‘lsa ham o‘lgan odamdek bo‘lub o‘z hovlisig‘a xotunining oldig‘a borubdur.
Mazkur xotun o‘z erini shul tariqa ahvolotda ko‘rub nihoyatda xafa bo‘lub, hech bir yomon so‘z aytmay, o‘z bechora erig‘a ko‘ngul berib, salomat qolmog‘iga sa’y va taraddud qilibdur. Va eri o‘z xotunini ko‘rub yig‘lab xafalik ilan aytibdur: «San manga durust va rost maslahat aytgan eding va lekin man o‘shal maslahatni qabulg‘a olmay ko‘b mol tobmoqni xohlab, emdi barcha molimdin ayrilib bechora bo‘lub qoldim, alhosil, biz gadoy holatda qolib bo‘lak kambag‘allarga yordam berolmay va o‘zimizga darkorlik avqotni toparmizmukin?» – deb.
Va xotun yumshoqlik ilan javob berdi: «Xafa bo‘lmang va yo‘qolg‘on mollarni yodga olmang, bizning qo‘l, ko‘z, oyoq bor va salomatdur, Xudo xohlasa, o‘zimizga va bolalarimizga keraklik avqot va libosni toparmiz. Bizlardin boshqa qancha bo‘lak kambag‘al odam bordur», – deb.
Erining ko‘ngli ko‘tarilib ayttikim: «San durust aytting va lekin dengizga ketgon mollarni ichida bo‘lak boylarning mollari ko‘b edi, ul boylarg‘a aning pulini qanday qilib to‘layman, albatta, alar manga pullarini kechmaslar», – deb. Darhaqiqat, ul boy tamom sihat bo‘lmasdin ilgari puldorlar anga kelib mol va pullarini talab qildilar va, xususan, ul boyni haqorat qilib aytibdurlarkim: «San durust odam emassan va bizlarni mollarimizni sotib pulni yoshurub va berkitib bizlarga yo‘q so‘zlarni aytasan», – deb va lekin o‘shal boy har qancha o‘z tozaligini aytsa ham, alar qabul qilmay aytibdurlar: «Biz saning uyingda qolgan har xil uy ro‘zgoringni sotib olurmiz», – deb va bechora boy aytti: «Man sizlarning ixtiyoringizda, xohlaganingizni bajo keltursangiz, hech nima aytmayman», – deb. Ul vaqtda mazkur puldorlar o‘z xizmatkor va qullarini chaqirib mazkur bechorani uyidag‘i ro‘zgorini bozorg‘a olib boribdur va ul bechorani xotun, bola-chaqalarini uydin chiqarib, darvozag‘a qulf solub, kalidini pul undurg‘uvchig‘a beribdurlar.
Va mazkur pul undurg‘uvchi ul hovlini bir o‘yinchig‘a sotib pulni puldorlarg‘a taqsim qilib beribdur va lekin o‘shal hovlini puli tamom qarzga yetmabdur. Pul vajhidin pul undurg‘uvchi puldorlarg‘a aytibdur: «Sizlar manga ruxsat bersangiz, man o‘shal boyni zindonga solib, qiynab albatta yoshurun pullarini topshuraman», – deb, puldorlar xursand bo‘lub ruxsat berdilar. Ul vaqtda pul undurg‘uvchi hokimga borib, ijozat olib, mazkur bechorani zindonga soldi va mazkur zindon ichida har xil yomon hashorot ko‘b edi va har xil gunohkor va qaroqchilar ham bor edi. O‘shal zindonga yaqin fursatda mazkur katta boy tushub to‘shak o‘rnig‘a chirigan qamishni ustida yotgan va aning xotuni ko‘b yig‘lab, sabr qilib, o‘z bolalarig‘a ketibdur.

Mahmudxo‘ja Behbudiy
TVG. 1903 yil 15 oktyabr. №40

O‘shal Iskalun shahridag‘i zindon xud shahr o‘rtasida katta bozor ichida yerdin kovlangan chuqur edi va aning ust tarafig‘a tosh qo‘yub va toshni ustig‘a tufroq solib yerdan andak balandroq tepadek qilib berkitgan edi va mazkur zindonni ustida o‘shal shahardag‘i fuqarolar har kun bozor qilib yurar edi. Va o‘shal joyda qarz to‘lamagon odamlarga ho‘kuz terisidin qiling‘on qayish ilan qiynab katta jazo berar edilar. Va o‘shal joyda non va sabzi, baliq va bo‘lak mayda avqot sotadurgon odamlar har kuni eshitar edilarkim, falon-falon qarzdor odamni falon puldor odamlarg‘a shuncha miqdor pul to‘layolmagan(i) uchun mahbus qiling‘on deb va o‘shal bechoralarning ahvoloti xususida xoh durust va xoh behuda har xil so‘zlarni so‘zlashur edilar.
Mazkur zindon o‘zi katta bo‘lsa ham, yorug‘i nihoyatda kam, zeroki, yerni ustida ikki adadg‘ina kichkina teshuk bo‘lub, o‘shal teshukga temir panjara qilingon edi, bul vajhdan o‘shal zindon ichi nihoyatda zax va sovuq va qorong‘u va ham yamon badbo‘ylik edi. Nechukkim oftob shu’lasi o‘shal ikki teshuk ichig‘a ozroqg‘ina kirib ul badbo‘yligini tozalamas edi. Shundoq bo‘lub o‘shal zindonda har xil odam, chunonchi, o‘g‘ri va qaroqchi va odam o‘ldurganlarni kishan ilan band qilingan edi. Ba’zilarining oyoqlarig‘a katta kunda solib o‘shal odam hech qimirlab harakat qilolmay o‘lturar ekan va ba’zining a’zolarig‘a og‘ir zanjir solib va ul odam harakat qilg‘on vaqtda bo‘lak odamning ko‘nglig‘a xafalik asorati tushar edi va odam o‘ldurgan katta gunohkorning oyog‘i va qo‘l va bo‘ynig‘a uch zanjir birlan band qilib zindon ichida alohida g‘ordek kavlangan joyg‘a solib va ham ustunga bog‘lab qo‘yilg‘on edi va o‘shal g‘orni ichi qorong‘uliq edi.
Bul tariqa odamlar zindonda o‘lturgan vaqtda zindonda ichib-eb va ham qazoi hojat qilar edilar va ba’zilarini xotunlari kelib avqot berib, o‘zi erlari birlan yotib, andin homa bo‘lib o‘z vaqtida vaz’i haml qilar edilar. Katta gunohkorlar birlan ul zindonga mazkur bechora qarzdorlarni ham soldilar va biz bayon qiladurgan bechora singan boyni mazkur zindonga solib, aning ahvoloti tilga olib bo‘lmaydurgan qiyin bo‘ldi. Nechukkim ul o‘zi katta boy bo‘lub, yaxshi imoratda va har xil qimmatbaho asboblarni ilan yaxshi va toza xo‘rak va pushak qilib va yaxshi odamlar birlan suhbatlashub, emdi katta gunohkorlar, hattoki odamni nohaq qatl qilg‘uvchilar birlan birgalashib turub na to‘shak va na asbob avqot topmay va yaxshi suhbatni o‘rnig‘a har xil ranj tortgan odamlarni ovozini va yoki yomon va badxulq odamlarni og‘zidin chiqqan haqorat so‘zlarni eshitib uxlamoqqa ham toqati bo‘lmay qoldi. Xususan, o‘shal zindonning past qabatida bir katta qaroqchi va odam o‘ldurg‘uvchi odam bor edi. Ul odamdin hukumatdorlar ham doim qo‘rqub va ham qilgan edilarkim, aning sheriklari zindon ostidin kovlab o‘z boshluqlarini zindondin xalos qilmaslik uchun besh adad zanjir ilan, ya’ni ikki qo‘l va ikki oyoq va bo‘ynig‘a zanjir solib band qilg‘on edilar va aning yonida yana bir g‘orni ichida bir moxov, jinni odamni band qilib va o‘shal g‘orning devorig‘a hech kim qo‘l yetkuzmoqqa hazar qilar edi.
Zindonda o‘lturgan gunohkorlarga avqot uchun ba’zi xayrxoh odamlar sadaqa berib va agar biror mahbusning qarindoshi bo‘lsa, anga inonib zindon boshlug‘i o‘shal bechoralarga sadaqadin ham bermas edi.
Va munga o‘xshash pul to‘lamagan qarzdorga ham ul zindon boshlug‘i avqot bermay aytar ekankim: «Sizlarni zindonga solgan odamlar avqot bersunlar», – deb va lekin puldorning vakili bilkulli qattig‘ko‘ngul bo‘lub javob berardikim: «Ul yomon odam bo‘lak boylarni pulini yoshurub, «man singan» deb yolg‘on aytadur va yana aning yosh va chiroylik xotuni bor, ul xotun o‘zi erig‘a keraklik avqotni topib bersun», – deb.
Bul tariqa qattig‘ javobni ul singan boyni bechora xotuni eshitib, o‘z erini avqoti uchun zindonga kirib, erini ko‘rub va ul bechorag‘a tasalli bermoqqa xursand bo‘lsa ham, xud avqotni qaydin topamiz deb o‘ylab ko‘b xafa bo‘ldi. Nechukkim eridin boshqa ikki yosh farzandi va kampir qaynonasi bor edi. Shundoq bo‘lsa ham, Xudodin umid qilib sabr qilmoqqa jazm qildi. Albatta, ul bechora eri boy vaqtida hech bir qiyin ish qilmay va har xil cho‘ri va xizmatkorlari ham keraklik ishni qilib va balki ul xotun to‘shakdin turgan vaqtda yuz yuvmoqqa suvni va boshqa o‘z azimatlarini tayyorlab bermoqqa hozir turar edilar. Va uxlagan vaqtda o‘shal cho‘rilari hech bir qattig‘ ovoz qilmay, ohistalik ilan oyog‘ini tobonini silab uyg‘otar edi. Emdi oning ahvoloti nihoyati boshqa va qiyinlikda bo‘ldi. Nechukkim, ul bechora xotun har xil yaxshi hunarni bilib ham ul hunarni kim uchun qiladur. Zeroki, har qayu bo‘lak boy xotun ul hunar uchun o‘z xizmatkorlari bo‘ladur va lekin qiyin ish ishlamakka ul bechoraning quvvati yo‘q edi. Bul tariqa fahmlab va xafa bo‘lub ul bechora xotun, avvalo, shaharni tashqarisig‘a borib, anda hech kimga darkor emas tashlandi eski chodirni topib, kampir birlan ikki bolani qo‘yub, o‘zi erig‘a taalluq hovlig‘a borib ko‘rdikim, o‘shal bog‘da bir o‘yunchi choyxona qilib, choy ichmoqqa kelgan odamlar, xususan, kech vaqtda nihoyatda ko‘b bo‘lub, alarning orasida boyonlar ham bo‘lar edilar. Ul bechora choyxonaning egasini ko‘rub o‘z ahvolotini aytgan vaqtda mazkur o‘yunchi nasihat berdi: «San o‘zing chiroylik xotunsen va nag‘mani yaxshi bilasan va, agar xohlasang, bul joyg‘a kech bo‘lganda kelib nag‘ma qilsang, man o‘zum va istirohat oladurgan boyonlar ham sanga in’om berodur, andin san avqot topasan», – deyadur. Bechora xotun avvalg‘i ahvolotini yodga olib fikr ayladi: «Kim o‘tgan vaqtda manum xursandlig‘im uchun nag‘magar cho‘rilar har xil nag‘ma chalar edilar va emdi man bechora noma’lum va begona choyxonada o‘lturgan odamlarni xursand qilmoq uchun nechuk nag‘ma qilaman?» – deb; shundoq fahmlab va hech bir bo‘lak iloj topmay ul bechora xotun o‘z erig‘a va kichik yosh bolalarig‘a va ham kampirg‘a tarahhum qilib, o‘zini ayamay ul choyxona egasining maslahatini qabul qildi.
Ul maslahatni qabul qilib bechora xotun kechqurun o‘z eri birlan turgan hovlig‘a borub va anda mevalik va xushbo‘y daraxtlarning soyasida har xil begona odamlarni ko‘rub va uyalib bir olisroq joyda o‘lturub yaxshi ovoz birlan va ba’zi ma’nolik abyotni o‘qub nag‘ma chaldi. O‘shal odamlarning orasida ba’zi yaxshi va ba’zi yomon odamlar bor ekan va lekin mazkur bechora xotun nag‘masini va ovozini eshitib yomon erkaklar ham hech bir yomon harakat qilmabdur va bechora xotun qilg‘on xonish uchun pul yig‘ib, tong otquncha nag‘ma chalib, oftob yorug‘i birlan bog‘din chiqib, bozorga borub, o‘z bolalarig‘a va erig‘a baliqni sotib olib, sho‘rpani pishirub, avvalan farzandlarini va kampirni to‘yg‘uzib, andin zindong‘a erig‘a borib anga taom berib va quchog‘lashib tasalli va ko‘ngul beribdur. O‘shal avqot non va arzon baliqg‘ina bo‘lsa ham yaxshi ko‘ngul va ishtaha birlan xo‘rak qilib mazkur bechorani xursand qilubdur.

TVG. 1903 yil 20 oktyabr. №41

Bechora xotun har kechasi ilgarigi o‘zini uyig‘a borib, andag‘i bazmning bir tarafida xafalik ilan o‘lturub o‘z ko‘nglidin chiqargan abyotlarni xonish qilib, samtur degan nag‘ma asbobni chalib, o‘shal joyg‘a rohat uchun kelgan odamlar, xususan, g‘ayr viloyatdin kemalar birlan kelgan savdogarlar o‘lturub eshitib va xursand bo‘lub ul bechora xotunga o‘z hol-qudratincha pul beribdurlar va mazkura xotun pul olgan vaqtda o‘z ko‘nglida ko‘p malomat ilan fikr qilardikim: «Man o‘zum toza va insoflik xotun, emdi bekor va ishsiz va mast odamlar uchun xonish qilaman», – deb va ba’zi vaqtda ul xotun ko‘proq xafalik fikr aylaydurkim: «Mast va bekor odamlar, albatta, mani yomon xotun qatorida hisoblaydurlar». Va agar biror odam anga yomon niyat etsa, ul tinchlik va ohistalik ila javob berubdurkim: «Ay xayrxoh odam, o‘zum aytadurgan abyotni va nag‘ma cholmoqnig‘ina sizga sotaman va bul ikki ishdin boshqa hech bo‘lak muhabbatlik ishni qilmaslikdin abyot o‘qub nag‘ma cholaman va mango o‘zum, o‘zumning ikki farzandim va bechora erimni to‘yg‘uzmoq lozim va farzdur, siz ham manga rahm va shafqat aylab, manum ko‘b yaxshi abyotlarimni eshitib, sihat va salomat bo‘lg‘aysiz va Xudovandi karim sizlarni va sizning o‘z vataningiz-la qolgan yaqin qarindoshlaringizdin har xil ofat va balosidin saqlasun va sizning zavja va bolalaringizga manga o‘xshash xafalik tushmasun», – deb.
Bul tariqa muloyimlik javobni eshitib mazkur har xil odamlar agarchi mast bo‘lsalar ham uyalib, ul bechora xotunga hech bir yomon niyat va xayolni etmaydurlar va lekin mazkur bog‘dag‘i o‘yunxonaning egasi ko‘b yomon xulqlik odam bo‘lub, mazkur javobga rozi bo‘lmay aytibdur: «San ko‘b chiroylik xotun bo‘lsang ham, aqling kam, o‘z foydangni bilmaysan, chunonchi, bul vaqtdag‘i kechalar qarong‘u emasmu va bul katta daraxtlar hech so‘zlamaydir. Agar biror erkak chaqirsa, nima uchun aning birlan bog‘din chiqib dengiz labida iroy joyg‘a bormaysan, ul joyda ikovg‘ina suhbat qilishib, san o‘z xafaligingdan bo‘lak xursandlik ashulani qilmaysan va andin keyin ul erkak sanga mayda pul o‘rnig‘a albatta tillo bersa kerak, san munday qilmasang o‘zing pulsiz qolasan va manga zarar etmaysan». «Nachukkim o‘shal odamlar bergan mayda puldin man roziman va ko‘proq pul manga darkor emas. Zeroki, manum farzandim va erimni avqotig‘a pullar ham yetadur», – deb tezlik ilan o‘shal yomon nasihatni o‘z ko‘nglidin chiqarmoqqa sa’y qilub ketti va lekin o‘shal o‘yunchi norozi bo‘lub fikr aylabdurkim: «Agar bul beaql xotunning o‘rnig‘a bo‘lak xonishlik xotun bo‘lsa, kema birlan kelgan har xil boy odamlar ko‘proq edi va manga ko‘proq foyda bo‘lar edi», – deb. O‘shal mehmonlarning ba’zilari o‘shal o‘yunchiga aytar ekan: «Bul joyda xonish qiladurgan xotun chiroylik bo‘lsa ham, o‘zi ko‘b xursand emas va bo‘lak dengiz labidag‘i shaharlarda qanday xotunlar bor, hech erkakdin uyalmas va nima xohlasang ul xotun tayyordur», – deb, o‘shal yomon o‘yunchi mazkur yomon so‘zni o‘shal bechora xotunga aytib aning ko‘nglig‘a ko‘proq ishni solar edi. Shundoq bo‘lsa (ham) bechora xotun Xudog‘a tavakkal qilib sabr qilar edi.
Ul bechora xotun har kunda bul tariqa ilan o‘z vaqtini o‘tkaribdur, chunonchi, bog‘din qaytib bozordin sotib olgan avqotni pishirub bolalarini to‘yg‘uzub va alarning liboslarini bir yirtig‘ini tikib va tozalab, o‘zi qaynonasig‘a keraklik yordamni berib, qiyom vaqtida zindonga borib taom berib va tasalli aytib kechg‘acha aning birlan o‘lturubdur. Kech vaqtda zindonning qarovuli zindon ichig‘a kirib va qattig‘ ovoz ilan tamomi bo‘sh odamlarni toshqarig‘a chiqorub, zindonda daraxt soyasida o‘lturub, kun chiqg‘uncha xonish qilib, mehmonlardin yig‘ilgan mayda pulni olib, hamyonig‘a solib, ul chodirig‘a bolalarini oldig‘a qaytibdur.

TVG. 1903 yil 12 noyabr. №44

Bayon bo‘lg‘on tariqada turub bir necha oy mazkur bechora xotunning quvvatlari ketib va aning yuzining husni so‘lib boshladi. Zeroki, aning xafaligi ko‘b ziyoda bo‘lub mazkur bog‘ ichinda yorib tamomi kechalarda har xil aqllik va aqlsiz, insoflik va insofsiz erkaklarning ko‘ngillarini olmoq uchun nag‘ma cholsa ham, ul ishni o‘zi xohish ilan yaxshi ko‘rub qilmaydur va, bil’aks, erkaklarning talablari ko‘payib, aning qabul qilmaganidan alarning achchig‘i kelib, ul bog‘ning egasiga ko‘proq iltimos qilar ekanlarkim: «Bul bog‘din ushbu xotunni haydab yuborib, aning o‘rnig‘a boshqa xotun keltursangiz ekan», – deb.
O‘shal vaqtda mazkur zindonda bir yangi taajjub voqea bo‘lubdur. Chunonchi, ul zindonda yotgan katta qaroqchi xususida tahqiq va hukm qilmoq uchun Damashq shahridin bir katta to‘ra o‘shal shaharg‘a keldi. Mazkur to‘rag‘a podshoh buyruq qilibdurkim, siz Isqulon shahrig‘a borib ul qaroqchi xususida tahqiq va hukmg‘ina emas va balki Isqulon shahrini boshlug‘ug‘a topshurulgan ishlarni qanday qaraydurganin ko‘rub va fahmlab manga xabar berasiz deb. Bul vajhdin mazkur to‘ra zindonga borib, anda yotgan har xil gunohkorlarni ko‘rub, zindon boshlug‘i chirog‘ ilan mazkur qaroqchi yuzini ko‘rsatgan vaqtda ul to‘ra ko‘p taajjub qilubdur. Nechukkim ul qaroqchining yuzi va ko‘zi yovvoyi darrandaga o‘xshash ekan va to‘ra ko‘rub beixtiyor baland ovoz bilan aytgan ekankim: «Bul odamni yuzini ko‘rmakka qanday tabiat xohlaydur?» – deb. «Vallohi, man umid qilamankim, bul tariqa qattig‘ko‘ngul odamni man hech ko‘rganim yo‘q, xususan, aning ko‘zi g‘ilay va qoshi uzun va qabog‘i solig‘dur. Man umid qilamankim, bul tariqa qattig‘ko‘ngul odamni yo‘q qilib va oyog‘ini yerga bosturmay qoldurub va aning yomon jasadini yer yutmoqqa kutub va shoshib turadur va lekin man o‘zim bul katta ishni tezlik ilan joyig‘a kelturmakka taraddud qilaman», – debdur.
Bul so‘zni mazkur qaroqchi eshitib ko‘p achchig‘lanib, besh adad zanjir ilan boylangan joyda sakrab va o‘shal zanjirni shildiratib baland ovoz ilan to‘raga qarab aytti: «San mani badbashara deb aytasan va manum yuzimni ko‘rmoqni xohlamaysan va lekin manum gumonim borki, san mandin yomon emasmukin? San, ey yomon odam, manga masxara qilmoq saning ishing emas, ilgariroq va bo‘lak joyda sani ko‘rmaganimga ko‘b xafa bo‘ldim. Zeroki, san ul joyda o‘z ixtiyoringda turubsan va man besh zanjir bilan bog‘lanub turub, qo‘l ilan harakat qilmoqqa qodir emasman. Munday bo‘lganda man ko‘rar edimki, saning qoning qizilmu va yoki qoningga libosing qizil rangroq bo‘lur edimu va emdi la’nat», – deb qichqirub o‘z zanjiri birlan devorga shul tariqa urunubdurkim, tamomi bo‘lak gunohkorlar ko‘b qo‘rqub, joylarida biqinib turdilar va zindonning qorovuli mazkur to‘raning yigitlari o‘z qo‘llarida mash’ala tutub, tezlik ilan ul to‘rani atrofida turub ul qaroqchi badbasharani ko‘rmasun deb alarni o‘rtasig‘a turub xayl bo‘ldilar. Ul yigitlar qo‘rqub titraganidin qo‘lidag‘i mash’alaning yorug‘i yuqorida zikr bo‘lingan singan boyning yuzig‘a tushti va, xususan, bechora xotun o‘z erini quchog‘lab berkitib turgan ahvolni to‘ra ko‘rub daf’atan nihoyat darajada hayron bo‘ldi. Zeroki, ul to‘ra chiroylik xotunni yaxshi ko‘rub va ko‘nglida yomon niyat qilib, o‘z xizmatkorig‘a ohista aytti: «Saning qo‘lingdagi hamyonni ochib ul bechora xotunga sadaqa bergil», – deb. Ul xizmatkor hamyonni ochib tayyor bo‘lganda to‘ra mazkur xotunga ruju aylab, shirin so‘z ilan ohista aytti: «Ey bechora chirog‘im, manga yaqinroq kelib tezlik ilan manga javob berasan. San nima uchun zindonga tushding, manum umidim borkim, sanda hech bir gunoh bo‘lmasa kerak va saning bul zindonga tushurgan odam o‘zi ham bul joyg‘a tushmoqqa mustahiqdur», – deb. Ul bechora xotun aytti: «Ey taqsir, xato o‘ylaysiz, manum gunohim yo‘q, man o‘z bechora erimni ko‘nglini olmoq uchun munda keldim», – dedi. Ul vaqtda to‘ra aytti: «Shundoq bo‘lsa ham, man sanga sadaqa bermayman», – deb va bechora xotun aytti: «Nega sadaqa bermaysiz va agar manga bermasangiz, bul manum bechora erimga va shahar atrofidag‘i chodirda yotgan ikki och bola va och kampir uchun sadaqa bermaysizmu?» – deb. Ul to‘ra mazkur xotun yuzig‘a yana qarab o‘z ko‘nglig‘a tushgan ta’sirni bilib aytti: «O‘zing munda kelib hamyondin o‘z qo‘ling ilan har qayu bola va boshqalari uchun yirikroq pul olasan», – deb va bechora xotun aytti: «Taqsir, o‘z qo‘lum ilan hamyondin pul olmog‘im yaramaydur va siz o‘zingiz saxovat ilan xizmatkoringizga buyurasiz», – deb. Ul vaqtda to‘ra o‘z xizmatkorig‘a buyurib besh adad kumush aqcha oldirub xotunga berdi va yana so‘radi: «San nechuk yomon ish qilding?» Va bechora xotun aytti: «Durust aytaman, hech bir zakong‘a muxolif ish qilmadim». To‘ra aytti: «Shundoq bo‘lsa, nima sababdin san beixtiyor bo‘lub, bul yomon va xavflik zindonda turasan?» «Yo‘q, taqsir, man bandi emasman va o‘z ixtiyorim birlan munda kelib ketaman va agar siz mani zindon ichida ko‘rdingiz, sabab shulki, manim erim katta boy edi, emdi sindi va qarzlarni to‘lay olmoqqa iloj bo‘lmadi va man o‘z erimni parvarish qilib, aning ko‘nglini ko‘tarmak uchun har kun kelib kechag‘acha aning birlan zindonda turaman». To‘ra yana so‘radi: «Qayu vaqtda eringni ozod qilmoqni xohlaysan?» Bechora xotun aytti: «Ul marg‘ub ahvolotga manim hech umidim yo‘q, zeroki, man aning avqoti uchung‘ina ba’zi ishni qilib, har kuni kelib, Xudodin umid tutmoqqa va sabr qilmoqqa sa’y qilaman», – dedi va to‘ra aytti: «San o‘zing uchun biroz foydalikroq ishni qilmoqqa qodirsan», – deb. «Ey taqsir, marhamat qilib mani erimni ozod qilmoq uchun nima ish kerak manga, maslahat berasiz. Siz bergan maslahatni bajo kelturmakka manum xohishim va toqatim bitubdur». Ul to‘ra aytti: «Sening ixtiyoringdadur». Xotun aytti: «Manga azob bermay tezlik ilan ayting, agar manum erim va bolalarimni xursand qilmoq uchun jonimni bermak kerak bo‘lsa, ayamayman», – dedi. To‘ra aytti: «Yo‘q, bul emas». Xotun aytti: «Nima kerak, mani azobga qo‘ymang, daf’atan ayting». To‘ra so‘radi: «Saning eringni qarzlari ko‘bmu?» – deb. Bechora xotunga ko‘zi birlan shirin muomala qildi. Xotun aytti: «Manum erimning qarzi ko‘bdur», – deb.
Mazkur to‘ra ziqna va xasis ekan, bul vajhdin katta boy bo‘lsa ham ul xotunga qarab aytti: «Afsus bo‘lamankim, saning eringning qarzi nihoyatda ko‘p ekan», – deb. Ul xotundin ajralib zindon eshigiga borganda bechora xotun avvalg‘idek xafalik holda qoldi.

TVG. 1903 yil 18 noyabr. №45

Ul bechora singan boyning puldorlarini vakili o‘zi ko‘b ayyor bo‘lub, ul bechoradin pul undurmoq uchun har xil yomon xayol va andishalarni qilar ekan. Mazkura xotun zindonga borganini bilib ul vakil to‘g‘ri zindonga borganda mazkur to‘ra ul singan boyning xotuni ilan qilg‘on muomalasini ko‘rub, eshitib, o‘z ko‘nglida xursand bo‘lub, bir yomon xayolni o‘ylab o‘shal to‘rag‘a yaqin kelib va aning qulog‘iga ohista aytti: «Mazkur chiroylik xotunning eri ko‘b qarzdor bo‘lsa ham, lekin ul ishga man vakil bo‘lub, fahmlaymankim, ul qarzning nisfini kamaytursa bo‘ladur va ham siz taqsir nima xohlasangiz ul xohishingizg‘a yordam beraman», – deb. O‘shal to‘raning yuzig‘a qarab o‘z ko‘zi birlan biror hiylaning ishoratini qildi. Bul so‘zni eshitib mazkur to‘ra taajjub bo‘lib, to‘xtab so‘radi: «Yana nima aytasan?» – deb. «Ey taqsir, man sizga nima aytsam ham, ul so‘z durust va rost bo‘lsa kerak va ham sizning birlan so‘zlashgan bechora xotundin boshqa chiroylik va muloyim xotun yo‘qdur, albatta, muni ko‘rub fahmlaysiz», – debdur. Bul so‘zni eshitib, ul to‘ra baland martabalik bo‘lsa ham ul so‘zga norozi bo‘lmay va o‘shal vaqtda ul xotunning chiroylikin fahmlab va yodig‘a olib aning tarafig‘a qaytib qarab turubdur va hiylagar vakil ul holni ko‘rub, sharmsiz bo‘lub, yanadin ohistalik ilan ayttikim: «Siz, taqsir, nihoyatda chiroylik va oshno biror xotunning yodg‘a olib qiyos qilib fahmlamaysizmikim, bo‘lak bul tariqada chiroylik xotun yo‘qdir, siz yana mulohaza solib ko‘ring: aning yuzi qanday va tamom a’zosi qanday va tishlari va labi qandaydur va lekin ul bechora xafalik ahvolda turadur va agar ul xafalikdin xalos bo‘lsa ul vaqtda bundan ham yaxshiroq bo‘lsa kerak», – deb. Ul vaqtda to‘ra so‘radi: «Aning erining qarzidan necha hissani kechasan?» – deb. Vakil aytti: «Saning uchun uch hissadin bir hissani kechmoqqa ayamayman va agar xohlasangiz, man ul bechoraning puldorlaridin iltimos qilaman, alar sizning uchun yana bir hissani kechsalar kerak. O‘ylamang, vaqtni o‘tkarmang, mani aytgan va va’damni bajo kelturmakka amr qiling. O‘shal bechora xotun ham bilsunkim, aning erining xalosligi va aning xursandligi siz to‘radindur. Mundoq fahmlab ul bechora albatta sizdin ko‘b minnatdor bo‘lub, sizni xursand qilsa kerak», – debdur. To‘ra aytti: «Xo‘sh, saning maslahatingni qabulg‘a olaman, zeroki, aning xursandlig‘iga man ham xursand bo‘laman va lekin hech bir zulm va taaddini xohlamayman, bul vajhdan san bir tarafga borib ul chiroylik xotunni manga chaqirib bersang, man aning birlan bir necha kalima so‘zlashaman», – debdur.
Bechora xotun mazkur to‘raning taklifini xizmatkordin eshitib, o‘z joyidan turub, to‘rani oldig‘a borib turdi va to‘ra tabassum qilib va bir tillo berib aytti: «San nihoyati chiroylik xotun ekansan, saning chiroyingni har kim ko‘rub fahmlasa kerak va man sani ko‘rub ko‘nglimga ko‘b ta’sir tushdi. Agar san manum xohishimni qabul qilsang, man ko‘b katta ionat bermakka qodirman. Bul tariqa bo‘lub ko‘b, ko‘b iltimosim shuldurkim, ushbu kun kechqurun man yotaturgan uyga kelib ertag‘acha manim birlan yotsang, qancha pul so‘rasang ul pulni sanga beraman», – dedi. Bechora xotun bul yomon so‘zni eshitgan vaqtda uyatdin aning yuzi qizarib va ko‘b xafa bo‘lsa ham o‘z ahvolotini fahmlab ohistalik ilan aytti: «Manga hech nima kerak emas», – deb. To‘ra ul javobning ma’nosini fahmlamay aytti: «Besh yuz tillo beraman», – deb. Xotun aytti: «San manga tillo va’da qilsang ham, ul va’dani qabulg‘a olmayman». To‘ra aytti: «Ikki ming tillo beraman», – deb. Xotun aytti: «Baribir man saning uyingga bormayman». To‘ra anga qiziqib yanadin tezlik ilan: «Besh ming tillo beraman», – dedi. Xotun aytti: «O‘n ming tillo bersang ham, xohlamayman». To‘ra yana ko‘proq qiziqib aytti: «Yigirma ming tillo beraman», – deb. Ul vaqtda bechora xotun ko‘zlarini tuban qilib xafalik ila aytti: «Ey to‘ra, bul tariqa savdo ilan san mani ko‘b masxara va behuda ranjitasan, manum izzatlik erim yomon hodisaga tushgandin so‘ngra bul tariqa so‘zni ko‘b-ko‘b eshitib tinch bo‘lub turaman, zeroki, kambag‘al bechora odamlarni boy va qutlik odamlar kechurmakka lozimdur, lekin san boy va qutlik odam bo‘lsang ham, man ishqimni savdo qilmayman, manum ishqim yolg‘uz o‘z erimga taalluqlidur va bo‘lak har qanday odam bo‘lsun, ul ishqimni bermayman», – dedi. Va to‘ra: «Xo‘sh, o‘z eringga ishqingni mahkam tutasan va lekin manum ko‘nglumni qabulg‘a olib, andin so‘ngra kafforat va qurbonliq qilsang, sanga gunoh bo‘lmas, zeroki, san o‘z muhabbatlik eringni ozod qilmoq uchun shul tariqa ish qilasan», – deb. Va lekin xotun aytti: «To‘ra, san aytgan so‘zlarni ma’nisini yaxshi fahmlaysanmu, yo‘qmu, man o‘z zakovatim bilan manum erim zindonga tushgan vajhdin andin taloq xat olmoqqa qodirman. Agar xohlasam, man ani tashlayman va bo‘lak erkakka tegmoqqa manum ixtiyorim bor bo‘lsa ham, man o‘z erimni tashlamayman. Zeroki, ul erim birlan qancha yil yaxshi ahvolotda turub, emdi ul bechora sinib, zindong‘a tushganda nechuk man ani tashlasam va man yana qanday bo‘lak odam anga parvarish qiladur, ul ish yaxshi emas va man shundoq qilolmayman, shuning uchun san manga sadaqa bergan tilloni qaytib ol, manum bir necha mayda pulim bor, anga non va baliqni bozordin olib biror ovqat qilmoq uchun kifoya qiladur», – dedi.

TVG. 1903 yil 25 noyabr. №46

Va mazkur to‘ra bul tariqa aqllik va ohistalik javobga ko‘b rozi va taajjub bo‘lsa ham, aning yomon nafsi g‘olib bo‘lub va qiziqib aytti: «Bul tilloni manga qaytarib berma va bir tillo olib mandin qarzdor bo‘ldim deb o‘ylama va lekin uyingg‘a borib, anda o‘ylab o‘z ahvolotingni bilib manga kelarsan degan umidim bor, san ma’qul qilsang, man tamom pulimni sanga beraman va san ul pulni olib eringni puldorlarig‘a berib, ani ozod qilasan, yana sanga maslahat beraman, yaxshi o‘ylab ko‘rub, andin keyin manga javob berasan», – dedi.
Bechora xotun aytti: «San, to‘ra, ko‘p saxovatpesha odam ekansan, maning chiroyligimni shul tariqa baland darajag‘a ko‘tardingkim, manim erimni ozod qilmoq uchun ul baho durustdur va lekin man sanga bir javob aytamankim, man saning so‘zlaringni o‘z erimga aytaman va erim nechuk javob bersa, man mundoq qilaman», – dedi.
Bul javobni to‘ra beaqllik javob qatorida ko‘rdi va lekin yuqorida zikr bo‘lg‘on hiylalik va yomon xulqlik vakil to‘rag‘a aytti: «Mayli va ixtiyori, erkaklarning aqli bor, albatta, o‘z chiroylik xotunig‘a sanga marg‘ub javobni bersa kerak va andin keyin xotun o‘z ixtiyori birlan sening uyingga keladur», – deb. To‘ra bul so‘zni eshitib xafalik ilan zindondin chiqib o‘z turadurgan joyig‘a bordi va mazkur hiylalik vakil ul bechora singan va chilbir ila boylangan odamg‘a ohistalik ilan kelub to‘raning va’dasini shirin so‘z ilan bayon qildi.
Bechora mahbus singan boy o‘z xotunig‘a mazkur to‘ra aytgan so‘zlarni eshitib, hech bir javob bermay ko‘b yig‘ladi va ertasi xotuni anga kelgan vaqtda quchoqlab, yig‘lab vafo qilg‘on uchun xotunig‘a ko‘b minnatdorlik aytti va xotun so‘radi: «Mazkur so‘z xususida san nachuk o‘ylaysan?» – deb. Eri: «Agar manga yana ko‘b yil bul yomon zindondin ortuq yomon joyda o‘lturmoqqa taqdir bo‘lsa va agar o‘shal joyda umrimni oxirig‘acha yotib, hech bir vaqt dengizni va oftobni va farzandlarimni ko‘rmasam ham, agar san vafolik bo‘lub, yomon va uyat yo‘lg‘a yurmasang, man tinchlikda turaman va lekin ixtiyor sandadur. Nachuk xohlasang o‘zingdadur, ammo man o‘zum bul chuqur zindonda umr o‘tkarib vafot tobsam ham, manum ozod qilmoq uchun o‘z tozalig‘ingni bulg‘otma. Zeroki, sani tozalig‘ing eng katta husn va latofatingdur va man ul tozalig‘ingdin xursand bo‘lub quvvat topaman», – deb aytti. Bul tariqa javobni eshitib bechora xotun ko‘b xursand bo‘lubdi. Zeroki, xotun ham fikr aylab va ham ko‘b rozi va minnatdorman deb. Yana aytti: «Maning sabrimni ziyoda qilding, emdi manum ko‘nglumdag‘i maxfiy xayolimni sanga aytaman. Chunonchi, agar san mazkur to‘raning taklifini qabul qilsang, bo‘lak yomon niyatlik odamlardin ko‘proq san mani ranjitib xafa qilar eding va man bul uyat ahvolotimni ko‘tarmakka qodir emas edim». Eri so‘radi: «Shundoq bo‘lsa, san nima ish qilar eding?» – deb. Xotun aytti: «Agar san mani mazkur to‘raning uyig‘a yuborg‘udek bo‘lsang, man borib, andin ko‘b pul olib, saning qarzlaringni to‘lab va sani xalos qilib, o‘zim saning yoningg‘a kelmay dengizg‘a borib o‘zumni suvga tashlar edim», – deb. «Albatta, man ham shundoq o‘yladim», – deb eri javob aytti va xotun yana aytti: «San manum ko‘nglum va jasadimni toza ahvolda saqlaganing uchun man ko‘b minnatdorman va emdi o‘z farzandlarimiz birlan turmoqqa qodirdurman», – dedi.
Bul tariqa so‘zlashib o‘lturib ul bechora er-xotun o‘z afsusliklarini faromush aylab, daf’atan yangi va qayta saodatmandlik bo‘lgan odamlarg‘a o‘xshabdurlar va alarning yaqinida yuqorida zikr bo‘lg‘on katta qaroqchi va bo‘lak o‘g‘rilar ul bechoralarning so‘zlarini eshitib, ba’zilari o‘zlarining yomon xulqig‘a qarag‘anda mazkur bechoralarni toza xulqlarig‘a kulub masxara qildilar va lekin katta qaroqchi hech so‘z aytmay o‘z fikrini ko‘nglida saqladi va qarz so‘raydurgan vakil bul ahvolotni bilib achchig‘i kelib, mazkur bechora xotung‘a har xil zulm va taaddi qila boshladi. Chunonchi, ul bechora kechqurun o‘yun qiladurgan boqqa borgan vaqtda ul vakil xotun oldig‘a borib ohistalik ilan aytti: «Ey beaql xotun, nega san to‘raning taklifig‘a yaxshi qaramaysan, zeroki, ul to‘ra ko‘b boy va ko‘b qudratlikdur». Va bechora xotun javob bermay boshi ishorati ilan man qildi va vakil uyalmay yana aytti: «San bilmaysanmi, ul to‘ra saning uchung‘ina bul shaharda to‘xtab turadur, saning birlan oshno bo‘lmoqqa xohlamasa, mazkur katta qaroqchini ishi xususida tezlik ilan hukm qilib o‘z shahrig‘a qaytar edi. Aning taklifini yaxshi fahmlamoq kerakkim, san aning birlan qisqa vaqt bir xonada bo‘lgandin so‘ngra ul ketadur va san joyingda turib qolub, mazkur to‘rani hech bir vaqt ko‘rolmaysan va hech kim saning ul to‘ra ilan qilg‘on oshnolig‘ing xususida hech so‘z aytmassan ham o‘z ering birlan oshiqlik qatorida turub, ul to‘ra to‘g‘risida hech nima aytmaysan va ering har kun sani o‘z uyida ko‘rub quchoqlab ko‘b xursand bo‘lub tursa kerak. San manga inongil, man bul ishni ko‘b ehtiyot ilan qilaman. Chunonchi, har kecha man ul to‘raga har xil ovqat yetkuraman va san ma’qul ko‘rsang, kechqurun baliqchi libosini kiyib baliq sotmoq bo‘lub aning uyig‘a borasan va andin o‘shal libos ilan o‘z joyingg‘a qaytasan va o‘z chodiring oldida yanadin o‘z libosingni kiyib uyingga kelasan va qaynona va farzandlaring ul maxfiy ish xususida hech bir xayol qilmas», – deb. Bechora xotun qattig‘ achchig‘lanib so‘z ilan aytti: «Emdi aslo manga bu so‘zni aytma», – deb va vakil ham achchig‘lanib aytti: «San ma’qul qilmasang, bilgilkim, man saning farzandlaringni ham nobud qilaman», – deb.
Shundoq qattig‘ va xavflik so‘zni eshitib bechora xotun ko‘ngli buzulmay sabr qilib, o‘z afsuslik ahvolotig‘a chidab, har kecha o‘yun bog‘ig‘a borib va pul topib, bozordin ovqat olib, kunduz kuni farzandlari birlan va bechora eri birlan vaqt o‘tkaribdur va mazkur yomon qattig‘ko‘ngul vakildin hech qo‘rqmay xursandlik ilan tanbur chalib, qiladurgan ishni qilib turdi va mazkur o‘yun bog‘ning egasi bechora xotunni vafolig‘i uchun ko‘b aqllik deb aytmasa ham anga rahm qilar edi va ul bog‘da o‘lturgan odamlarg‘a mazkur xotunga hech ranjish so‘z aytmas, pulni ko‘proq berar edilar, bul tariqa ilan ul bechora xotun kechalari uxlamay ayri farzandlari xususida xayol qilar edi va yomon vakil ham kechasi uxlamay mazkur bechora xotunga yangi zulm va yomonliq qilmoqni o‘ylar edi.

TVG. 1903 yil 1 dekabr. №47

Mazkur yomon ko‘ngullik vakilning maslahatini bechora xotun qabul qilmagan uchun ko‘b qahri kelib, shul tariqa yomon niyat qilibdurkim, «bir kechasi ul xotunni zo‘rliq ilan kema yelkaniga o‘rab o‘shal to‘rag‘a yetkuraman», – deb va lekin ul to‘ra zo‘rliq ilan kelturgon xotunni xohlamas ekan. Ul vaqtda vakil tamomi puldorlarg‘a borib aytibdurkim: «Ul xotunni erini ozod qilmoq uchun to‘ra tamomi pulni bermoqchi bo‘lub edi va lekin xotun o‘shal to‘rag‘a bir kecha bormoq xohlamadi va sizlar ham bul vajhdan pulsiz qoladurgan bo‘ldingiz», – deb. Puldorlar bul so‘zni eshitib, turmag‘a borib, o‘shal singan bechora boyg‘a har xil haqorat so‘zlar aytibdurlarkim: «San o‘zing va saning xotuningda hech insof yo‘qdur, zeroki, bizning mollarni nobud qilib, o‘zing ham munday yomon ahvolotga tushding, ham saning xotuning to‘rag‘a bormoqqa xohlamadi, bizni pulsiz qolduradursan, nechuk erdursankim, o‘z xotuningg‘a yaxshi maslahat bermaysan va san Ibrohim va Ishoq payg‘ambarlardek emassan, shuning uchun bir soat muddatda bul zindonning devorig‘a qarab yotsang, hech bir zarar ko‘rmaysan va o‘shal vaqtda saning xotuning to‘rag‘a borib, aning pullarini olib, bizni xursand qilib va o‘zing ham bul zindondan xalos bo‘lib, o‘z uyingg‘a qaytib farog‘atda bo‘lasan. Bul tariqa fahmlab tezlik ilan beaql xotuningni mazkur to‘rag‘a yuborasan», – dedilar.
Bechora: «Yo‘q! Bul tariqa yomon maslahatni xotunimga bermayman va sizlarning mollaringni qasd ilan nobud qilg‘onim yo‘q va o‘zimning xotunimni zino ishqa sa’y qilmayin, zeroki, munday yomon ish birlan man o‘zum xursand bo‘lolmayman va toza xotunimni najasga bulg‘amayman. Agar xohlasangiz, umrim boricha zindonda turub vafot qilsam ham, manum ko‘nglum tozalik ilan ketadir».
Ul vaqtda savdogarlar achchig‘lanib baland ovoz birlan ayttilar: «San noinsof va yomon odam ekanlig‘ingni emdi ravshan fahmladuk. Zeroki, san o‘zingni va xotuningni bilasan va bizlarga hech bir rahm-shafqat qilmaysan va bul vajhdan o‘shal vakil sanga qattig‘roq jazo beradur», – deb. Bechora aytti: «Sizlarning xohishingizcha bo‘lsun va lekin manga xotunumning tozalig‘idin hech bir bo‘lak qiymatbaho narsa yo‘qdur», – deb.
Andin so‘ngra yomon vakil zindonning qorovulig‘a buyrug‘ berdi: «San bul xotunni erig‘a yubormagil», – deb. Va mazkur o‘yunbog‘ning egasig‘a borib aytti: «San tezlik ilan Misrdan bir necha chiroylik fohishalarni yollab bul boqqa kelturib, o‘shal singan boyning xotunini haydab yuborasan», – deb. Bul tariqa bo‘lib, bechora xotun zindonga borgan vaqtda zindonni qorovuli ani erig‘a yubormay, har xil haqorat so‘zlar ilan aytibdur: «Saning afsuslik ishlaring o‘z fe’lingdindur, nima uchun san o‘z tozalig‘ingni mahkam tutasan va san o‘zing xususingdag‘ina fikr qilasan va eringni hech ayamaysan», – dedi. Xotun aytti: «San nodurust aytasan, man gunoh ilan erimni xursand qilmayman va umrimni oxirig‘a va o‘zumni betinch va xafa qilib o‘z bolalarimni ham uyatqa qoldurmayman», – dedi.
Mundan so‘ngra ul bechora xotunning ahvoloti yomonroq bo‘ldi. Zeroki, zindon qorovuli aning erig‘a ikki qabat zanjir bog‘lab va har kuni erta-kech vaqtlarda darraga o‘xshash quruq qayish ilan urub jazo berar edi. Aning bechora xotuni bul ahvolotni fahmlab ko‘p afsus bo‘ldi va mazkur o‘yinbog‘ning egasi o‘ttuz adad chiroylik fohisha yollab, yetkurub, mazkur xotunni bog‘din chiqarubdur. Ul vaqtda vakil zindon qorovulig‘a aytibdur: «San bul kunda ul xotunni erig‘a kirmakka ruxsat berib va xotun zindonga kirgan vaqtda qayu bandda yotgan bandilarg‘a yaxshilab non berib aytasan, bul sadaqani bizlarga Damashqdin kelgan to‘ra berdi, ul to‘ra o‘zi bir hodisadin betobroq bo‘lib xafalik ilan o‘z uyida yotadur», – deb. Bandilar ul nonni olib to‘raning haqqig‘a duo qilib so‘radilar: «Nima hodisadin betobroq bo‘ldi?» – deb, vakil aytti: «Ul shafqatlik to‘raning betoblig‘i bul xotundindur. Zeroki, bul o‘z erining ahvolig‘a qaramay, o‘zi xususidag‘ina o‘ylab, ul katta to‘rani xursand qilmoqqa xohlamabdur», – deb. Bul so‘zni eshitib tamomi bandilarg‘a ovoz birlan qichqirishubdurkim: «Shafqatlik to‘ra salomat bo‘lsun va bul beaql xotun har xil balog‘a duchor bo‘lsun», – dedilar. Mundin so‘ngra zindonda yotgan tamomi bandilar ul bechora xotunni ko‘b yomon ko‘rubdurlar va shahar ichidag‘i fuqarolar, xususan, mol yo‘qotgan odamlar zindonga kelib singan boyni ko‘rub bir ovozdek anga ayttilar: «Ey singan boy, beaql bo‘lma, betobroq bo‘lgan katta to‘rag‘a o‘z xotuningni yuborib, o‘zingni xalos qilib, bizlarni ham xursand qilasan», – dedilar va lekin ul bechora xotunni eri bul tariqa so‘zlardin ko‘proq afsuslik bo‘ldi, chunki anga xotuni kelgan vaqtda tamomi bandilar alarg‘a qarab har xil haqorat so‘zlarni aytar edilar, hattoki o‘shal bechora o‘z xotunini zindong‘a kelmoqdin man qildi.
Muni bilib yomon vakil yanadin bir yomonroq niyat qildi, chunonchi, ul xotunning qaynonasi kampirga borib aytti: «San, kampir, ko‘b yoshga kirding, albatta, fahmlaysankim, biror xotun o‘z erini qo‘yub bo‘lak bir erga borsa, albatta, yomon gunoh bo‘ladur va agar o‘zi erining xalosligi uchun sanga va ham yosh bolalarg‘a ovqat topmoq uchun bo‘lak begona erkakka biror martaba borsa, ul vaqtda hech bir gunoh bo‘lmasa kerak va bul so‘zni yaxshi fahmlag‘ilkim, saning yolg‘uz o‘g‘ling zindonda yotib ko‘b azob ko‘radur va san nabiralaring birlan bul tariqa kambag‘allikda turasan va lekin saning kelining Damashq shahridin kelgan to‘rani biror xursand qilsa, ul shafqatlik to‘ra anga ko‘b pul berib, o‘g‘lungni ozod qilib va sizlarg‘a ilgarigi ul mollaringni qaytarib, sizlarni tamom farog‘atda qiladur», – deb. Bul so‘zni eshitib kampir ochlig‘i va kamaqlligidin so‘radi: «Durust va rost aytasanmu?» – deb aning ko‘zidin yosh chiqib, yana kampir so‘radi: «Manga batafsil o‘shal ishni bayon qil va nima qilmoq kerak, manga tushunturasan», – dedi. Vakil yuqorida zikr bo‘lgan hikoyalarni bayon qildi va kampir ko‘b taajjub aylab va afsuslikidin qarsak urub yig‘lab aytti: «Ey, nechuk bechoramiz, agar manum kelinim maxfiylik ilan ul to‘rag‘a borgan bo‘lsa edi, emdi manim o‘g‘lum va nabiralarim va ham o‘zum avvalg‘i uylarimizda tinchlik va osoyishtalikda turar eduk», – deb. Ul vaqtda yomon vakil aytti: «Mana aqllik kampirni ko‘raman, san umrning qadrini bilasan va muning uchun sandin iltimosim shulkim, keliningga yaxshi maslahat berasan. Agar vaqt o‘tkarib ul to‘ra Damashq shahrig‘a qaytib ketsa, ul vaqtda san va beaql yosh kelin afsus va befoydalik qolarsiz». Kampir biroz vaqt indamay turub yig‘lay boshladi. Ul vaqtda vakil aning qo‘lini ushlab aytti: «Sani yig‘lag‘oningni ko‘rmoq ko‘b qiyindur, albatta, san mazkur ishni ma’nisini yaxshi fahmlab keraklik harakatni qilasan», – deb. Kampir «oh» deb aytti: «Saning so‘zing ko‘b ravshandur va lekin manga ma’qul bo‘ldi va man o‘z kelinim birlan so‘zlashaman», – dedi. Vakil ham xursand bo‘lub o‘yinboqqa qarab jo‘nadi.

TVG. 1903 yil 11 dekabr. №48

…Qarzxohlarning vakili ul xotundin o‘zig‘a keraklik javobni ololmay, aning kampir qaynonasig‘a borib ul kampirni mazkur yomon ishg‘a yordamchi qilibdur. Va bechora xotun o‘z ahvolotida va niyatlarida mustahkam bo‘lub, avvalg‘i kunlaridek kechqurun ovqat uchun keraklik pul topmoqqa o‘yin bog‘ig‘a boribdur va mazkur yomon vakil ul bechora xotunga yangidin qiyinlik ahvolotni qilmoq uchun Misr atrofidin har xil chiroylik va yomon xulqlik bazm qiladurgan xotun-qizlarni yollab ul boqqa keltirubdur va bul yomon xulqlik xotunlar o‘shal boqqa kelganini eshitib Isqolon shahridag‘i boylar, xususan, o‘rta va ko‘broq yoshga kelgan odamlar mazkur boqqa borib o‘lturub, har xil qiymatbaho ichkuliklar ichib, o‘shal yomon xotun va qizlarg‘a qarab, alar birlan ishqibozlik qilishib va so‘zlashib qiymatbaho ichkulikka qalampirmunchoq qo‘shib, ul ichkulikni nihoyatda xushbo‘y qilib, bazmi jamshiddek suhbat qilubdur. Mazkur singan boyning bechora xotuni o‘shal bog‘din ketib nihoyati xafa bo‘lub va pulsiz qolib o‘z chodirig‘a qaytibdur. Aning onasi – kampir ul bechorani xafaliq ahvolotini ko‘rub, ahvolotni so‘ragan vaqtda bechora xotun hech so‘z aytolmay, kampirning tizzasig‘a boshini qo‘yub yig‘lab, afsuslik ila aytti: «O‘tgan kunlarda man o‘shal bog‘da yaxshi mazmunlik xonish qilib keraklik ovqat uchun pul topar edim va emdi mazkur bog‘da yomon xotun va qizlar hozir bo‘lubdur. Man o‘zum ham anda borib xonish qilmoqni xohlamayman va bog‘ egasi ham san emdi kerak emassan deb aytti. Bul ahvolotda nima qilamiz va nechuk ovqat toparmiz?» – dedi. Ul kampir so‘zni eshitib afsuslik bilan aytti: «Ovqatsiz odamzod turolmaydur va biz munday ahvolotga chidolmaymiz, shuning uchun man sandin aylanaman, o‘z eringg‘a va bolalaringg‘a va man – kampirg‘a rahm va shafqat aylab nechuk bo‘lsa ham pul topmoqqa sa’y va harakat qilasan», – dedi. Bechora xotun xafalik ilan so‘radi: «Ey ona, san mandin nima qilmoqqa xohlaysan?» – deb. Va kampir og‘zini bechora xotunni qulog‘ig‘a yaqin qilib ohistalik ilan aytti: «Mazkur ko‘p pullik to‘rag‘a bor», – deb.
O‘z erining onasidin bul tariqa so‘zni eshitib, mazkur bechora xotun daf’atan xavf ilan titrab so‘radi: «Sandek onamdin munday so‘zni eshitamanmu, san manum erimning onasisan va manum vafoliq va tozalig‘imni mahkam qilmasdin, boshqa o‘zung manum toza qo‘limg‘a pichoqni berib o‘zumni o‘ldurtmoqqa xohlaysan, albatta, mani mazkur to‘rag‘a yuborib tamom uyatimni va vafolig‘imni barham berib, yo‘q qilasan va man bul so‘zdin keyin saning birlan so‘zlashmay va sandin hech bir maslahatni olmayman», – dedi va kampir aytti: «San aytgan so‘zlar ko‘p yaxshidur va lekin bizning ahvolotimiz shul darajada ekankim, anga chidamoqqa iloj yo‘q. Agar bizning ahvolimiz ilgarigidek bo‘lsa, man sanga munday so‘z aytmas edim va lekin halokat darajasida turamiz va san bul halokatdin xalos qilmoqg‘a qodirsan», – deb tavoze’ ilan sajda qilib, bechora kelinni oyog‘ig‘a oq sochini o‘rab ushlab yig‘lab: «Ey kelin, bizni qattig‘ halokatdin qutqarg‘il», – deb yalinib turdi. Bechora xotun ko‘broq xafa bo‘lub aytti: «San shundoq aytasanmu va lekin man o‘z erimni ko‘b yaxshi ko‘raman va ango vafoliq ahvolda turmoqni xohlayman va umid qilamankim, ul manim vafolig‘imni bo‘lak ahvolotdin baland darajada fahmlab turadur». Kampir aytti: «O‘z eringni yaxshi ko‘rma deb man ham aytmayman va lekin o‘zingni kichik bolalaring uchun sango ayttim, zeroki, sanga to‘rag‘a bormoqg‘a qiyin emas va agar san shundoq qilmasang, bul bechora va begunoh kichik bolalaring gadoy qatorida turub bo‘lak odamlardin doim xorlik ko‘radurlar, muni fahmlab o‘zing xafa bo‘lmaysanmu?» – deganda aytti: «Ey onam, o‘shal ishni qiyin emas deb manga aytasan. Ey Xudo, nachuk so‘zni manim qulog‘im eshitadur?» – dedi. Kampir aytti: «Ey kelin, man ham shuning uchun bul tariqa ishni uyat ko‘rub va lekin kerak bo‘lg‘onda o‘z uyatini quvib ul ishni qilar edilar».
TVG. 1904 yil 21 yanvar. №3
Va yana ul kampir ohistalik ovoz ilan: «O‘shal xotunlar xususida eshitganman, uyalmaslik uchun bir alayhida aqlni yo‘q qiladurgon ichkulik ichib, andin keyin har nima qilgan ishlarini bilmay qolar edi. Ul ichkulik bir qo‘ziqoring‘a o‘xshash nimarsani suvg‘a solib va qaynatib ani ichgan holda ko‘knori odamdek xushxayol bo‘lub, xayol ilan har nima qilganni bilmay qoladur. San ham bul tariqa ichkulik tayyor qilib, ichib, to‘rag‘a borib, anda ertasig‘acha yotasan va subh vaqtida man o‘zum aning hovlisig‘a borganda sanga to‘ra bergan pulni manga berasan va man xursandlik ilan turmaxonag‘a yugurub borib, aning qarzini to‘lab mani o‘g‘lum – saning eringni ozod qilib, o‘z uyingg‘a birgalashib olib qaytaman va san o‘zung o‘shal vaqtda qorong‘uda hech bir odam yo‘q vaqtda dengiz labig‘a borib suvg‘a tushub g‘usl qilib pokiza va ozoda bo‘lub, o‘tgan kechadagi ishni unutub, ilgarigi hovlig‘a qaytib, anda o‘z eringni va bolalaringni ko‘rub nihoyati xursand bo‘lub va andin keyin ilgarigi ahvoldag‘idek betashvish umr o‘tkarasan», – deb. Bechora xotun ko‘b taajjub bo‘lub, qo‘rqunch ilan aytti: «Nima aytasan va san aytganingdek ish bo‘ladurmu?» – dedi. Kampir boshi ilan ishorat qilib: «Albatta bo‘ladur», – deb. «Mazkur ichkulikning shunday quvvati va xosiyati bordurkim, hech vaqtda qilg‘on gunohingdin xafa va pushaymon bo‘lmaysan va o‘z ering ilan chin ko‘nguldin toza do‘stlik ahvolda turasan, eringni ko‘nglida hech shubha va gumon bo‘lmaydur». Bechora xotun yana aytti: «Oh, man nechuk bechoraman, yomon nasihatlar mani nachuk ahvolotga soladur, manum aqlim boshimdin ketardek bo‘ldi, man hech nimani fahmlamayman. Va lekin uyatim ko‘nglimda bordur va manim erimg‘a taalluq ishqim mani jazb qilib tortadur». Kampir aytti: «O‘shal ichkulikni ichib uyatni unutasan». Va bechora xotun titrab aytti: «San aytgan nasihatni tezroq unutmoq uchun bilotavfiq mazkur ichkulikni manga bering». Kampir aytti: «Agar san o‘zingni yaxshi ko‘rub va ering va bolalaringni ahvolotini oson qilmoqqa xohishing va ixtiyoringcha turg‘il va lekin man sanga yanadin aytaman, og‘irlig‘ingni tashlab o‘shal ichkulikni ichkil», – dedi. Xotun aytti: «Man erimni ko‘b yaxshi ko‘raman va shuning uchun toza turmoqqa xohlayman va san, onam, o‘z o‘g‘lungni yaxshi ko‘rsang ham manga yomon nasihat berasan, man nima qilay, man fahmlamoqqa aqlim yetmaydur». Kampir aytti: «Har qayu odam sanga javob beradur zavjaning ishqi onaning ishqidin kamroq bo‘lsa kerak deb, muning birlan man o‘z o‘g‘lumni ahvolotini yengilroq qilmoq uchun sanga shundoq maslahat berdim», – dedi. Bechora xotun ul «kamroq» degan so‘zni eshitib ko‘b xafa bo‘lub va baland ovoz ilan aytti: «Yo‘q-yo‘q, durust aytmaysan». Xotun o‘z erig‘a nihoyatda ko‘b oshiq bo‘ladur deb o‘z sochini bo‘ynig‘a o‘rab, tortib, o‘z joyidin turub tanburini qo‘lig‘a olib ovqat qilmoqqa keraklik pul topmoq uchun yuqorida zikr bo‘lgan boqqa bordi va lekin mazkur bog‘da bechora xotung‘a yangidin xafalik ahvolot paydo bo‘ldi.

TVG. 1904 yil 21 yanvar. №3

Bechora yosh xotun o‘z chodiridin ketgandin so‘ngra aning kampir qaynonasig‘a o‘shal singan boyning qarzini talab qiladurgan vakil kelib so‘radi: «San kelinni mazkur to‘rag‘a bormoqqa ko‘ndirdingmu?» – deb va mazkur kampir aytti: «Yo‘q, manim kelinim hech bir vaqt bormayman deb javob berib ketti», – deb va lekin vakil bul xabarni eshitib xafa bo‘lmay va ozg‘ina tabassum qilib aytti: «Ey hurmatlik kampir, san unuttingmukim, ishqg‘a mubtalo bo‘lg‘on odamlar albatta beaql bo‘ladur va san munga qarama, o‘z fikringni dema, ko‘ngulda tutub turg‘il, albatta sanga bir tomchi suv o‘zi yengil bo‘lsa ham doimo tushub tursa toshni teshadur va qadimgi vaqtda bir donishmand odam bor ekan, bir martaba ul donishmand birlan bir nodon munozara qilib, ko‘nglida mulohaza qilmay, hech bir vaqt degan so‘zni aytar ekan va donishmand anga aytti: «Hech bir vaqt degan so‘z ne ma’no so‘zdur va man sanga maslahat berayinkim, «hech bir vaqt» degan so‘zni hech qachon aytma», – debdur. Va san, hurmatlik kampir, munga tafakkur aylab, o‘z niyatingni mahkam ushlasang maqsudingg‘a yetarsan», – dedi. Kampir aytti: «Manum umidim yo‘q, zeroki, manum kelinimning ko‘ngli toza va musaffodur». Vakil aytti: «Toza va musaffo tosh bo‘lsa va o‘shal toshga ko‘b uzoq vaqt ohistalik ilan urub tursa, ul vaqtda o‘shal tosh qaro rangda bo‘lmasmu, keyin sening kelining san aytadurgan so‘zni ham doim eshitib turadur va bul yaxshi dalildur, zeroki, har vaqt toza va musaffo tosh tadbir ilan, avvalo, ozroq qora rang bo‘lub va andin ko‘k va andin sorig‘ rang va oxiri qora rang ham bo‘lsa kerak. Va san mazkur donishmandni maslahatini unutma, ya’ni «hech bir vaqt» degan so‘zni hech qachon aytma va yana man sanga bir maslahat berayin, chunonchi, o‘shal to‘rag‘a ko‘b vaqt kutub turmoqqa toqati ketgundek bo‘lmaslik uchun tezlik ilan harakat qilmoq kerak va agar ul to‘raning toqati qolmasa, ul to‘ra qaroqchini ustig‘a hukm qilib Damashq shahrig‘a qaytib ketadur», – deb. Kampir o‘shal maslahatni qabul qilib aytti: «Xo‘sh, man o‘z niyatimni e’timomig‘a yetkuraman, so‘zumni durustlig‘i uchun o‘z umrim va o‘zumni ikki nabiramni umri birlan», – deb qasam ichdi. Mazkur vakil bul tariqa mahkam niyatni bilib va fahmlab xursand bo‘lub yuqorida zikr bo‘lg‘on Misrdan kelgan fohisha xotunlarning bazmini ko‘rmakka jo‘nab ketti va aning hamyonida tillolar va ko‘ngulni xursand qilmoq uchun xushbo‘y qalampirmunchoq bor edi.
Va bechora xotun ham yuqorida zikr bo‘lg‘on qaynonasining yomon so‘zlaridin ko‘b xafa bo‘lub va o‘z ko‘nglini jarohat bo‘lgandek fahmlab, tanburini olib, o‘shal boqqa borar edi. Tanbur og‘irliq qilib va ko‘ngli xafalik va a’zosi bequvvatlikdin ul bechorani qaddi egilib, xam bo‘lub va oyog‘i toyilib va ko‘zidin o‘t chiqib, o‘z boradurgan yo‘lini ko‘rolmay xafalik ilan fikr aylar edikim, «Bul tariqa xafa va bequvvat bo‘lub qanday xonish qilaman va manum ovozim qanday chiqadur», – deb yurar edi va lekin mazkur bazm boqqa kirganda ul bechora to‘g‘ri ko‘rdikim, o‘shal bog‘da nihoyatda ko‘b mo‘ysafid va yosh yigit va inobatlik odamlar jam bo‘lubdur. Alarning ba’zilari uyatsiz bazm joyig‘a yaqin turub va ba’zilari uyalib chetga borib daraxt shoxlarini arosidin qarab turar ekan. Bazm joyida bir necha chiroylik xotun va qiz atroflab o‘lturgan ekan va alarning eng o‘rtasida bir nihoyati chiroylik qiz turubdur, o‘shal qiz va xotunlarning qoshlari qayrilgan va ko‘zlarig‘a surma qo‘yub va kipriklarini ham qaro qilgan va ko‘kraklari ochuq va bo‘ynug‘a taqqan marjonlari qimirlab va sholdirab turgan va qo‘llarining kafi va oyog‘ tobonig‘a qizil rang qilg‘on o‘shal jamiyatga qaraganda fikr qilinadurkim, o‘shal qiz va xotunlarning atroflarida qarab, ko‘rub turgan odamning ko‘ngullarig‘a elektrichestvo shu’lasig‘a o‘xshash shu’la ta’sir qilg‘on, o‘shal qiz va xotun turgan yer ham qiziq va issiq ekan… Albatta, bul tariqa yomon jamiyatga o‘shal bechora toza ko‘ngillik xotun kerak emas va aning insoflik so‘zig‘a va xonishig‘a joy va o‘run yo‘q ekan va aning tanbur ovozig‘a hech kim quloq solmasa kerak va mazkur yerg‘a yotgan uyatsiz qiz va xotun ohista-ohista ovoz ilan xonish qilsa ham ma’nisi yo‘q ekan va lekin alarning ovozi ari ovozig‘a o‘xshash ekan va mazkur bazmning boshlag‘uvchi rubob ushlab ohista-ohista chaldi va o‘rtada turgan bir chiroylik qiz har tarafga qarab, usul qilib ari chaqmasun deb ehtiyot qilib, seskangan odamdek harakat qilur edi. O‘shal tariqa ohistalik xonish ovozlar daraja-bedaraja baland bo‘lub va o‘shal qiz bir joyda turib, qo‘lini har tarafga aylantirub, raqs urub o‘ynar ekan va ko‘rgan odam xayol qilar ekankim, arilar mazkur qizga yaqinroq kelib ba’zi yupqa libosig‘a yopishdimu deb va qiz qo‘rqqandek balandga sakrab, tamom a’zosi ilan harakat qilgan vaqtda o‘shal yerda yotgan tamomi bo‘lak xotun va qizlar ham tik turub, qayroqbozni toshidek qo‘llarig‘a tosh ushlab, qo‘llarini qimirlatib va toshni ham qimirlatar ekan. O‘shal qiz-xotunlar ari biridin-birig‘a uchub o‘tib, bizni chaqmasun degan xayol va harakat qilg‘ondek harakat ilan aylanib, o‘z liboslarini tezlik ilan tashlab tamomlari yalang‘och bo‘ldi va o‘shal vaqtda bog‘da yoqilgan fonuslar ham o‘churulib va bog‘da jam bo‘lg‘on mo‘ysafid va yosh yigitlarning uyatlari ketibdur. Nayrangboz boshlug‘i bechora xotunni ko‘rub qo‘l ilan orqasig‘a urub va «ket» deb itarib, aning tanburini qo‘lidin olib yerga urub sindirdi.
TVG. 1904 yil 28 yanvar. №4
Bechora xotunni o‘yin bog‘idin haydab chiqargandin so‘ngra o‘z erig‘a va ikki bolasig‘a va qaynonasig‘a keraklik vazifalarini topmoqqa iloj tobmay, bir kun o‘shal bechoralar ertadin to kechg‘acha taom yemay och qolubdurlar va ul kuni ham bechora xotun o‘z erig‘a rahmi kelib, quruq qo‘l ilan zindong‘a borib eri birlan ko‘b xafaliq ahvolotda o‘lturubdur va o‘shal vaqtda zindonda yotgan bandilar mazkur xotunga har xil haqorat so‘z aytibdur. Aning eri bul haqorat so‘zni eshitib xotunga aytti: «Man saning ahvolingni ko‘b yaxshi bilaman, Xudo xohlasa, o‘lmakka yetdim, emdi san o‘zingni ixtiyoringda turaman deb va man sanga bir maslahatni aytaman, bizning nurchashmlarimizni gadoydek qilib ko‘chaga yuboring, ul bechoralar xayrxoh odamlardin sadaqa so‘rasun, albatta, ul ikki kichkina yosh bolalar manum kampir onam ilan pul ustida o‘lturub xayr so‘ragan vaqtda har qayu odamlarni ko‘rub va ayab alarg‘a xoh g‘alla va xoh yomon baliq bersalar kerak», – deb va xotun aytti: «Yo‘q, man bolalarimni ko‘chag‘a yuborib edim va lekin bu kun hech kim hech nima bergan yo‘q. Zeroki, Damashqdin kelgan to‘radin qo‘rqub manum qizimg‘a masxara qilib aytubdurlar: «Onang sizlarga rahm qilmaydur, muning uchun sizlarning va bolalaringiz onangizni gardanig‘adur va kampir mani quruq qaytganimni ko‘rub manga har xil haqorat so‘z aytib, mazkur to‘rag‘a nima uchun bormaysan deb aytadur», – dedi. Ul vaqtda bechora singan boy ko‘b xafaliqdin o‘zining yirtiq va yomon qilingan libosini yirtib aytti: «Hech bir munga o‘xshash so‘zni eshitmoqqa qodir emasman, nima xohlasang ani qil», – dedi.
O‘shal vaqtda qarovul zindonni kelib qaradi, bechora xotun zindondin chiqmog‘ni fahmlab, oyog‘ uzasig‘a turub daf’atan qo‘rqub titradi. Zeroki, o‘shal vaqtda yuqorida zikr bo‘lg‘on katta qaroqchi tamomi besh zanjir ilan titrab, zanjirlarini shildiratib, bechora xotunni oyog‘iga bir narsani tashlabdur. Xotun enkayib qarasa, ikki kichkina nonni ko‘rub ko‘tarib olib ohistaliq ovoz ilan so‘radikim: «Bul tariqa rahmlik ishni qilg‘on odam kimdursan, albatta, o‘zing ko‘b bechorasan, ikki kun ichida sanga berilgan nonni o‘zing yemay, man bechora xotunga berasan, san qaysi dindasan, manga javob ayt, man saning Xudoyingni bilib, saning xususingda duo qilayin», – dedi. Ul qaroqchi aytti: «Ey xotun, manim ismimni va manim Xudoyimni so‘rama, san o‘z eringg‘a kelib, bechoralik ahvolotlaringni so‘zlashgan vaqtda tamomi so‘zlaringni eshitib sanga bo‘lg‘on katta avbolni fahmladim va saning xafaliq ahvoling manim qattig‘ ko‘nglimg‘a ko‘b ta’sir qildi, emdi bul ikki nonni olib ikki kichkina bolalaringg‘a bergin, ul bechoralar yig‘lamasunlar», – deb. Bechora xotun ul nonni olg‘on vaqtda aning eri ochliqidin bo‘ridek bo‘lub tishlarini shaqirlatib, ul ikki nonni olib tezlik ilan yovvoyi hayvondek yebdur. Bechora xotun muni ko‘rub yig‘lab, ko‘zini qo‘li ilan berkitib, tezlik ilan zindondin qochib chiqib o‘yladikim, manum erim bul tariqa qiyin ahvolot ilan manga to‘raga boring deb aytmasun dedi.
Kechqurun bechora xotun zindondin chiqib, zindon oldida to‘xtab fikr ayladi: «Emdi qayu yerg‘a boraman, agar bolalarimg‘a borsam, ul bolalar manim quruq qo‘l ko‘rub yanadin ko‘broq yig‘lasa kerak va agar kampir qaynonamni ko‘rsam, ul ham ko‘b haqorat so‘zlarni aytsa kerak». Bir marta ul kampir achig‘lig‘din aqli ketib shundoq degan edi: «Manim ilgarigi chiroyligim qayda, nima sababdin maningdek kampirni chiroyim yo‘q bo‘ldi, agar dengizda turadurgan ajdarho mani o‘z to‘shokig‘a chaqirgan bo‘lsa, o‘z o‘g‘limni va nabiralarimni ochliqdin xalos qilmoq uchun borar edim va manum kelinim shul tariqa yomon va qattig‘ko‘ngillig‘idin, albatta, la’natga mustahiqdur», – deb. Bul og‘ir xayolni o‘ylab bechora xotunni ko‘nglig‘a gumon tushdi. Agar manim kampir qaynonam shundoq deganda bo‘lak odamlar manga ishonmaydur, manim to‘rag‘a bormoqqa xohlamaslig‘im durustmu yo nodurustmu, emdi manim yosh bolalarim yalang‘och va och o‘lturub va kampir o‘lukka o‘xshash turadur, alar yotadurgan chodirg‘a bormoqqa toqatim yo‘q va kechasi sovuq va shahar ichida betinchlik, emdi nima qilaman deb o‘yladi.
Va ul betinchliqning sababi shul ekankim, o‘shal qaroqchining sheriklari har tarafdin kelib jam bo‘lub, mazkur shaharning ba’zi joylarida o‘g‘urliq qilib va odam o‘ldurub o‘z boshliqini ajratib ketmoq qasdida. Chunonchi, ul qaroqchilar rasmiy odamlarning libosini kiyib, kech vaqtda shahar ichig‘a zindon eshikini ochib olib ketmoqchi edi. Va zindon qarovuli ham bul xabarni uzun quloqdan eshitib qo‘rqar ekankim: «O‘g‘rilar bul kechasi kelmasmukin», – deb. Mazkur to‘ra ko‘b uzoq vaqt ul bechora xotunga umidvor bo‘lub turub, emdi oxiri pushaymon bo‘lib amr qildi, shahar ichida va zindon atrofida navbat-banavbat qarovul yurib, har qayu nodurust va bekor odamlarni ushlab mahbus qilsun deb va bechora xotun bul ahvolotni fahmlab fikr qildi: «Kim manga ikki xil tashvish bo‘ldi, chunonchi, shahar ichida yursam, qorovul ushlaydur va o‘z chodirimg‘a bormoqqa qodir emasman», – deb. Ul xotun tezlik ilan shahar darvozasidin chiqib, bir qabristong‘a borib, anda ochuq qabrlar va qalin daraxtlar orasida kechani o‘tkazmoqqa niyat qildi va mazkur qabristonda bir taajjublik qabr bor edikim, bir dafn bo‘lingan odamning boshi qabrning ichidin tashqarida qolib, ba’zi odamlar qilg‘on savollarig‘a javob berar ekan va mazkur xotunning ko‘nglig‘a bir qiyos tushdikim: «Bir chuqurda yig‘ilib turgan suv yaxshimu yoki chuqurdan har tarafga oqadurgan va har xil odamlarg‘a foyda kelturadurgon suv yaxshimu?» – deb. «Manga shul tariqa xayolni ko‘b odam ayttilar, ushbuni tezlik ilan qabristong‘a borib, mazkur taajjublik boshdin savol qilib, aning javobig‘a muvofiq ish qilaman», – deb qabriston tarafig‘a ravona bo‘ldi.

TVG. 1904 yil 3 fevral. №5

Usmonli turkchadan bayoniy tarjima.$kitap$, 5177) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 1, $kitap$Mahmudxo‘ja Behbudiy. Oq yelpig‘ichli chinli xotun$kitap$, $kitap$Sung‘iy mamlakati aholisidan Chung‘ichin nom zot bir adib bor edi. Bu olami fanog‘a inonmas va har zamon andin pirovoz va rihlat etmoqqa toliblik qo‘lidan kelmas edi. Oni uchun jonini ovuntirmoq uchun xayolilar fikr va befikrg‘a xotur etkuvchi ishlarg‘a ruju’ etmoqla o‘ziga tasalli berardi. Vafotidan so‘ngra dunyoni nekbaxt va mahsudlaridan hisoblandi.
Chung‘ichin Xitoy muzofotlaridan birinda nomi Havo tog‘ining etaklarinda kezar ekan, birdan o‘zini bir mozoristonda ko‘rdi. Oh, mozoriston — ming-ming nomuntazam tepachalar sado va nidodin xoli maxsus zamini ma’volar (boshpana, makon). U tepalar ostinda chor va nochor inson yotarlar edi. Ufqi jadid sari tamoman mushtag‘il (band) qabrlarni ko‘rar-ko‘rmaz sayyoh shu fikrg‘a botdi. Afsus, butun tiriklik hayot yo‘lini oxiri kelib yetgan joyi budur. Bu iqomatga mavt va manzilga xomushona bir karra kirildimi yana qaytmoq mumkin yo‘q. Boq xotimai hayot na o‘ldi? Chin ahli faqat bir tiriklik bilar. U hayotki shu’lai shams ila munavvar, havoi sof ila ihotadur. Chin faylasufi bu fikrlarg‘a sirona qabrg‘a-da yurar ekan, libosi motam kiymish yosh bir xotung‘a rost keldi. Bu xotun yangidan tepalangan bir qabr kanorinda o‘lturub qo‘linda yelpog‘ichi lukurni yelpiyur va ham doimiy yelpiyur.
Bu qadar ajib bir harakat sababini anglamoq shavqina tushub, sayyoh yosh bonug‘a odob-la salom berdi.
— Xonim, o, bu mozorg‘a yotgan kimdur, na uchun shu tufroqni muttasil yelpimak zahmatig‘a giriftorsiz, so‘ramog‘im mumkinmi?
Mani faylasufim har ish sababini bilmoqchi, ammo sizning bu amalingiz aslo ihota tafakkurimg‘a kirmaydur, dedi. Bechora xotun yelpog‘ichni yelinmoqda muttasil lo-yan qat’i davom etardi. Xotun qizardi, bo‘zardi, boshini oldingga engkdi. Faylasuf behuda yerg‘a savolini takror aytdi. Motamkash xotundan javob eshitmadi va aslo quloq bermay jonining bor quvvati-la yelpog‘ichni harakatga kelturub turar edi.
Chung‘ichin u mahaldin mutaassufona ayrildi. Xotunning illat va sabab harakatini bilmay orzusidin hamda shiddatlik orzusidin o‘zini saxlab bilmoq edi. Shabparrak qanoti kabi mutavalli harakatlanib turmish yelpog‘ichga har zamon do‘nub eng chuqur va mutahayyirona bir-fikr ila boqib bechora faylasuf aslo bir shay anglamayur edi. Asnoi tahayyurda muqobilinda bir ojiza chiqib faylasufni bir qabr kanorig‘a imlab, shu so‘zlarni so‘yladi: «Eshitdimki, xonumdin savol so‘rdingiz, ammo javob ololmadingiz. Man orzungizni daf’ etarman. Ammo muqobili umid aylarmanki, siz ham manga bir necha pul bersangizki, borib, umrumni uzun bo‘lishi uchun duoxonlardin bir tumori sehrangiz olayin». Chung‘ichin kissasidin oqcha chiqardi va a’juza xotun ham bu mojaroni so‘yladi:
«Qabr kanorinda ko‘rganingiz shu xotun Lu ismlik xonimdur. Uzun bir bemorlikdin o‘lmish To’u nominda bir adibni bevasi va u qabr o‘lgan erining qabridur. Er va xotun yaki digarini shiddatlik bir ishq va muhabbat ila sevarlardi. Hatto, oxirgi nafasinda To’u xotunidin ayrilmoq kulfatidin shikoyat etar, go‘zal bu xotinini hanuz bahor hayot va husnini sitoratlik zamonda tashlab ketmoq dardi fikrig‘a so‘zan urardi. Lekin na chora, muqtasi’ qadrga tobe’ bo‘ldi, boshqa iloj yo‘q.
Bemorlik holida Lu xonim xasta To’uning boshidin hech ayrilmas, eridin so‘ngra dunyoga tirik qolmaslikni va bolin hayotg‘a ishtirokidek qarorg‘a, mamotg‘a ham sherik bo‘lushini ahd ila bayon ayladi. Lekin To’u munga javoban: «Zinhor xonim buyla ahd va yamin aytmangiz», — der edi. Xotun: «Agarda sizdin so‘ngra sheriklik balosiga giriftor bo‘lib, ko‘zlaringiz yumulganidan so‘ngra shu ziyoi oftobni ko‘rmoqg‘a majbur bo‘lsam, yaxshi bilingki, boshqa birovning xotini bo‘lmoqg‘a aslo ro‘yi rizo ko‘rsatmayman», — deb javobini berdi.
To’u: «Xonim bonu, zinhor bu fikrdan voz keching,—derdi. To’u xonim: «Ey To’u, qo‘yingiz asror etmangiz, bori besh sanag‘acha uylanmaslikg‘a ahd etoying».
Lekin bu safar deya To’u: «Bonu, bunday ahd etmang, faqat mozorim ustidaki tufroq quriguncha qadar mani unutmaslikka ahd etsangiz kifoya…»
Lu xonim muni uchun mahkam ahd etdi. To’u ikkinchi ochmaslik uchun ko‘zini yumdi. Bonu kadaridin devona kabi bo‘ldi. Xumor va xitoyi ko‘zlaridin dumu’ (ko‘z yoshlari) otashin shashqator joriy, xumoi (isitma, kasallik) shadid (shiddatli) mahdumlari kabi o‘zini shash jihata etardi bedard-bedavo.
Dunyo odati uzra har shay kechar. Bu sil g‘amum va baroi hujumda kechdi-ketdi. Oh-nolalar kechmas, faqat kelmasun — To’uning vafotidin uch kun so‘ngra Lu xonimning ko‘zi bir ma’qul sifatg‘a kirdi. Shuylaki erini shogirdlaridin bir javon (yosh yigit) ta’ziyatga keldi. Qadrdon shogirdni oh va oh ila qabul etdi. Bu javon nihoyat muzayyan (bezangan) bir chehra sohibi edi. Asnoi mukolamada bir oz To’udin va ko‘broq bonudin bahs etdi. Bekaning latofat andomidin, go‘zalligidin va ziyodasi-la xushlaganidin bayon etdi. Xonim ham andin mamnun va rozi qoldi. Javon shogird yana kelishini va’da ila vido’ etdi.
Bir vido’i umidvoriy…
Sodiq ul-va’da Lu xonum u va’dalarg‘a intizoran, ko‘rganingiz, qabr ustig‘a keldi. Kunlarni yelpog‘ich shamoli-la eri qabrining tufrog‘ini qurutub ahd etmoqg‘a vaqf etar…» Kampir hikoyani bitirar-bitirmas faylasufingiz shu fikrg‘a botdi. Umr qisqa, yoshlik shirin, yosh xotun va erlarni zavq havolarg‘a uchirar. Har holda Lu xonim soliha bir xotun emishki, ahdini paymol etmak istamaz.

Intiho

Ey qori, hikoyaning hosili mundin iboratdur. Adabiyot jadidai mustaqbala (kelajak zamon) mizga raqamidin yodkori xayr iltifotig‘a yetsa, xo‘jandi shoir muhtaram Sayriy afandig‘a bir tuhfadur. Mutolaasig‘a tanzil buyursalar, shoyadki, rishtai nazma chekilsa, bizu sizdin bir xotirai mustaqbala qolurdi. Bu dahmi she’r bilmam qalbimdin chiqdi. Muqaddam shoir emas edim:

Bu olami hama hayhot behuda,
Naqshi zar ob paymuda (omonat)…*

1909 yil, dalvi devona, Samarqand, Mahmudxo‘ja ibn Behbudxo‘ja.

* Hikoya «Tasodif» deb nomlangan debocha bilan boshlanib, unda ushbu yozilish tarixi berilgan. Muallif 1909 yil qish (dalv —20 yanv.—19 fevr.) kunlarida goh o‘g‘li Mas’udxo‘ja bilan turli darsliklar mutolaa qilar, goh sihhat, mantiqqa oid kitoblarni, goh esa turli badiiy asarlarni ko‘zdan kechirar ekan, bir kuni nogoh mazkur hikoyaga duch kelib qoladi. U buni oldin ham ko‘rgan edi. Behbudiy asli xitoy adabiyotidan olingan ushbu hikoyani o‘z qalbi va qalami bilan o‘zbek o‘quvchisiga taqdim etmoqchi bo‘ladi. Hikoya «Turkiston viloyatining gazeti»da 1909 yilgi 12-sonida e’lop qilingan. 1995 yil «Vatan» gazetasining 28-sonida yosh tadqiqotchi Halim Sayid kichik so‘zboshi bilan qayta chop etdi. Hikoya H. Sayid nashri asosida tayyorlandi.$kitap$, 565) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 2, $kitap$Mahmudxo‘ja Behbudiy. Bir a’mo bolaning hasrati$kitap$, $kitap$Eshitarmanki, kun (oftob) ko‘b go‘zal… Nahr bo‘yinda, suvning ustida uzayib osilgan gullarning ko‘runishi ko‘b latif emish… Nozik-nozik sayragan qushlarning …havoyi qo‘sh qanotlarining uchushinda ko‘rulaturgon nimarsalardan emish!.. Eshitarmanki, kechalari ko‘k yuzinda yoshurungon yoruqlar ko‘runar emish… Mavj va girdoblaridek hazin bo‘lgan dengiz ichinda oq chotirlik kemalar oqub ketarlar emish!… Eshitarmanki, gullarning ranglari islarindan, suluvlikda yana ziyoda emish. Daralar… Tog‘lar… Maydonlar… Suvlar, beshalar, xususan, tong zamonlari u qadar latif… u qadar totli emishlarki, bu qadar buyuklik va ehtishomg‘a qarshi inson hayratindan sajdag‘a ketarmish. Lekin, man ana ul gulduragani eshitilaturgon dengizni… na u ranglik gullarni… na ko‘k yuzini… na kunni… na beshalarni… na u yaxshi mevalarni… na qushlarni… na oydinlikni… ko‘rolmasligimdan taassuf etmayman. Xayr, Ollohim! Xayr! Shu foniy olamning yaxshiligindan hech birini orzu etmayman, magar… Hayhot!… Onajonimni ko‘rsaydim!
Muharriri: frantsuz qizi Sorrun (?)
Mutarjimi: Rijoizoda marhum Mahmud Akram*.
Usmonlichadan tabdil etgoni: Mahmudxo‘ja.

«Oyna» j., 1914 y., 27-son, 505-bet.

* Rijoizoda Akram (1847—1914) — mashhur turk adibi.$kitap$, 105) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 3, $kitap$Munavvarqori. Bizda hamiyat$kitap$, $kitap$Havo qish o‘ldig‘indan g‘oyat sovuq edi.Ko‘chalar bilchirab bitg‘an, butun atrofni balchiqlar iflos qilib tashlag‘an edi. Shul balchiqlarning o‘rtasindan, balchiqlarg‘a botg‘an, kiyimlari yirtilg‘an, ikki ko‘zi nobajo bir yetim bola qo‘lida aso ushlab kelmoqda edi. Lekin bu yetim bolani ko‘rg‘an inson har qanday hamiyatsiz bo‘lsa ham rahmi kelur edi.
Meni yonimdag‘i ziyolilar «nazar-diqqatlarina jalb etdirdilar». U yetim bola bizlarg‘a yaqin keldi-da, shul yerda odamlar borlig‘ini bilmish kabi qaramakg‘a boshlab bizlarg‘a qarshi ma’yuslik birlan shunday dedi:
— Taqsirlar, meng‘a shafqat etib bir oz maovanat qiling‘izlar! — dedig‘i birlan man yonimdag‘i ziyolilarni bir narsa bermaklarini taklif etdim. Manim bu taklifim A. afandig‘a o‘xshamadig‘indan mang‘a tahqir nazari birlan bir qarab oldig‘indan so‘ng‘ra bu yetim bolag‘a qarab sho‘yla dedilar:
— Sen yoshsan. Kuch va quvvating bor, o‘qi, mardikor ishla, andin so‘ngra pul topilur, — deb qat’iy so‘zlamishdilar. Zavolli bola yig‘lab yoling‘on tovush birlan:
— O‘rgulay pochcha, o‘qiy desam ko‘zlarim ko‘r, mardikor ishlamak mumkin emas, balchikdardan yurolmayman, qornim och, taom yeg‘ani qudratim yetmaydi. … nima qilay? — dedig‘i asnoda A. afandi g‘oyatda shiddatli etib shunday dedilar:
— Ovrupoliklar ko‘r, quloqsiz kar va hokazo o‘qumog‘i mumkin bo‘lmag‘on insonlarg‘a maxsus etib maktablar ochg‘onlar va u maktablardan ko‘r, karlardan o‘qub chiqg‘on in-sonlarning had va hisobi yo‘q, san ham shundog‘ maktabda o‘qi.
Shundog‘ deb erdilar, ziyolilar qahqaha etib kulub yubordilar. Man ham shu so‘zlarni so‘zladim:
— Siz bu so‘zlaringizni qaysi yerda so‘zlarsiz? Berlindami va yo Lundundami, o‘zingizni zan etursiz… aqlingiz qaysi yerda? — deb erdimki, A. afandining chehralari burishib, achig‘lari birlan mang‘a qarab:
— San yoshsan, hali sang‘a gap tushg‘ani yo‘q, — deb erdilar, man javoban:
—Afandim? Bu vaqtda yoshg‘a qaramaydi, har bir kishi fikr, akd, zehn, xizmat, hamiyatg‘a qarab qolg‘ondir.
Ziyolilar ham A. afandining so‘zlarina g‘oyat daraja mukaddir bo‘ldilar. Vujudlari titramakg‘a boshladi. Mani ham hamiyatim qaynay boshladi va ziyolilarg‘a qarshi:
— Ajabo! Bizlar o‘n-o‘n besh kishi ittifoq etib, shu yetim bolani tarbiya qilsak bo‘lmaydimi? — dedigim vaqtda N. va Y. afandilar masrur bo‘lib qabul etg‘an kabi boshlarini qimildotdilar-da, so‘ngra shuni ilova etdilar:
— So‘zladig‘ing‘iz to‘g‘ri, ammo A. afandi kelsunlar, so‘ngra muzokara etamiz.
Bu so‘zlarina qarshi A. afandi g‘oyat vahshiyona bir nazar birlan:
— Sizlar o‘zing‘izni ziyoliman deysizlar, ammo … qilg‘on ishlaring‘iz hech biri ziyolilarning ishlarig‘a o‘xshamaydi?
Faqir A. afandining bu so‘zlarina g‘oyat daraja xafa bo‘lib, shundog‘ dedim:
— Demak, sizning zaning‘izcha, ziyoli bo‘lmak uchun hamiyat-siz, rahimsiz o‘lmak lozimdirmi?.. Agarda ziyoli bo‘lmak uchun shu shart lozim esa, balki, sizni ziyoli o‘lmoqing‘iz lozimdir. Bizning zanimizg‘a ziyoli o‘lmak g‘oyat mushkul bir narsadir. Ziyoli Millat, Vatan nima edig‘ini bilur va ziyoli millat uchun jonini, molini fido etar va mil-latning taraqqiysi uchun doimo harakat etar. Vaqti kelg‘anda, millat uchun o‘zini halokat vartasina tashlamakg‘a muhayyo bo‘lur. Sizning bilmag‘ing‘iz lozimdirki, bizning millatimizg‘a sado va so‘z birlan ziyoli nomini olg‘on insonlar lozim emas. Balki, xizmati, harakati, yordami va himmati birlan ziyoli nomini olg‘on insonlar lozimdir. Io‘q esa, «Millat», «Vatan», «Madaniyat» — shung‘a o‘xshash so‘zlarni bilmak bilan inson ziyoli bo‘lmaydir. Agarda shunlarning ma’nisini so‘rar esam, balki bilmasangiz deb erdim, A. afandi g‘oyatda xafa bo‘lib, bizdan ajraldilar. Biz ham buni ko‘rib, kulib qolduk. Birda qarasam zavolli bola bir devorg‘a suyanmish yotiyur.
— San hozircha borib tur. Erta va yo birisi kun kel. Ul vaqtda sani o‘z yonimizda tarbiya etamiz!
— Rahmat, rahmat, Xudo xayr bersun, — deb ketdi. Bizlar ham ittifoq birlan har birimiz har tarafg‘a,
A. afandini holig‘a taassuf etub tarqalduk.

Muharram
«Sadoyi Turkiston» №58, 1915 yil 6 fevral$kitap$, 347) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 4, $kitap$Munavvarqori. Tug‘ishganlik sevgisi$kitap$, $kitap$Tog‘ yaqinida kichik bir qishloq bor edi. Shu qishloqning buzuq bir binosida o‘n uch yoshlik Oyxon otlik bir qiz turar edi.
Oyxonning ota-onasi ocharchilik yilida — bundan to‘rt yil burun o‘lgan edilar. Boyaqish Oyxon besh yoshlik Turdiboy degan ukasi bilan qo‘sh yetim bo‘lgan edi. Turdiboyni onasi kabi boqar edi.
Qish chog‘i kelmish, besh haftadan beri qor butun yer yuzini qoplamish va tevarak oppoq qor bilan chulg‘anmish edi. Oyxon onasidan bir necha martaba: «Qish kunlarda bo‘rilar och qolsalar, qishloqqa keladilar-da, tomoq izlaydilar», deb eshitgan edi. Faqat bu ham tomoq topmoq uchun tashqariga chiqmoqqa majbur edi.
Bir kun ertalab Oyxon non olmoq uchun bozorga bordi. Non olib, uyiga yaqinlashgan chog‘da qo‘rqinchli tovushlar, ukasining baqirgan-chaqirgan ovozi eshitildi.
Oyxon chopib uyga kirdi. Ukasiga yugurmoqda bo‘lgan bo‘rini ko‘rdi. Bor kuchi bilan borib, ukasini quchoqlab olib, og‘zi ochiq turgan sandiqqa soldi, chap qo‘li bilan sandiqni bosib turdi.
Oyxon ukasini qutqarmoqdan boshqa bir narsa tushunmas, orqasidan kulib, sevinib kelayotgan beshta bo‘rini ko‘rmas edi.
Bo‘rilar birdan uy ichiga kirdilar-da, Oyxonga yugura boshladilar. Oyxon bor kuchi bilan haydamoq istar edi, lekin bo‘rilar har tomondan irillab, yugurushib, tishlab tortishar edilar.
Oyxon tanidan oqqan qon bilan sekin-sekin kuchdan ketib, yiqila boshlaganin anglar-anglamas sandiqdan uzoqlashdi, eshik oldigacha bordi.
Ortiq bo‘rilar xursand edilar. Bu g‘ayratli qiz eshik oldida kuchdan qolib yiqildi. Och bo‘rilar boyaqish qizni yeb bitirdilar.
Bir necha soatdan so‘ng uyiga kelgan qishloqliklar ko‘rdilarki, Turdiboy sandiqning ichida pish-pish uxlab yotibdir. Bechora Oyxon o‘z jonini sevikli ukasining o‘rniga qurbon qilmishdir.$kitap$, 151) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 5, $kitap$Munavvarqori. Qanday qullik tushdi?$kitap$, $kitap$Ko‘m-ko‘k maysalar, yaxshi sabzalar bilan o‘ralgan keng, go‘zal bir qirning ustida bir ayg‘ir ot yolg‘iz o‘zi o‘tlab yurar edi. Yangi chiqqan yam-yashil, ko‘m-ko‘k o‘tlarning eng yaxshisini tolalab-tolalab yer edi. Yeb, qorni to‘ygandan so‘ng u yoq-bu yoqqa o‘ynoqlab, kishnab yurar edi. Hech kimni yoniga yo‘latmas edi. Yollarini yiltillatib yurib, charchagandan keyin, dalaning har xil xush isli chechaklar ochgan tekis yerlariga borib ag‘anar edi.
Bir zamon bu yerga bir xo‘kiz kelib qoldi. Dalaning rohat-go‘zalligini ko‘rgach, shu yerda qolmoqchi bo‘ldi. «Dala — keng, tekis, o‘tlar qalin, suvlar tiniq, xuddi tog‘larning tepasidagi yaylovlarga o‘xshaydi, o‘ti menga ham yetar, otga ham yetar», deb o‘yladi. Ot buni ko‘rib achchig‘i keldi. Quvlab yubormoqchi bo‘lib kelgan edi, xo‘kiz suzib, yaqin keltirmadi. Shundan so‘ng otga juda alam qilib, odamning yoniga kelib: «O‘rtoq, shu ho‘kizni qirdan quvlab yuborishga ko‘mak qilsang-chi», — dedi. «Tuzuk, sening bu iltimosingni qabul qilib, ho‘kizni quvib yuboraman, ammo tez quvlash uchun sening orqangga egar, og‘zingga yugan solib, ustingga otlanishim kerak bo‘ladi. Shunga ko‘nasanmi?» — dedi.
Ot bu shartga unadi. Odam egarlab va yuganlab, otni minib olib, qirga chiqdi. Ho‘kiz buni ko‘rgandan keyin qirdan qochib ketdi. Ho‘kizdan qutulgach, ot kishiga: «Qani, o‘rtoq, ustimdan tush, egar-yuganingni ol, ho‘kizni haydaganingga rahmat!» — dedi. Kishi otdan tushdi, lekin otning og‘zidan yuganni olmadi. Buning ustiga oyoqlariga ham kishan soldi. Shu kundan boshlab bir yerga bormoqchi bo‘lsa, darrov otning ustiga egar solib, minib boradigan bo‘ldi. Ot esa odamga qul bo‘lib qoldi.$kitap$, 142) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 6, $kitap$Munavvarqori. Devpechak$kitap$, $kitap$Bir kun bir dehqon sakkiz yoshli o‘g‘lini yetaklab bog‘chasiga kirdi. Bog‘chada olma, nok, shaftoli, o‘rik, anor, anjir ham uzum kabi har turli yemish og‘ochlari yam-yashil bo‘lib ko‘kargan. Uriklarning dovuchchalari yosh bolalarni qiziqtiradigan bir tusda osilib turgan edi. Ota-bola bog‘chada keza-keza bir yosh o‘rik og‘ochining tagiga yetdilar. Bola qo‘l uzatib, haligi o‘rikdan ikki-uch dona uzib, og‘ziga soldi. O‘rik dumbul edi. Qars-qurs chaynagandan so‘ngra: «Otajon, bu o‘rik qanday chiroylik ham qanday totli!» — dedi. Ota-si: «O‘g‘lim! Bu o‘rik og‘ochini sen tug‘ilgan kunda senga atab ekkan edim. Hozirda bu ham senga o‘xshab, sakkiz yoshga kirdi. Ikkingiz tengsiz, bu kundan boshlab, og‘ochning egasi sen. Sen o‘zing boq, o‘zing sug‘or, yemishlarini istagancha ye, o‘rtoqlaringga ber, nima qilsang, qil!» — dedi.
Bola otasining bu so‘zlariga juda sevindi. Ogochga yaqinroq borib, diqqat bilan qaradi. Ostdan bir o‘t chiqib, og‘ochga chirmasha boshlaganin ko‘rdi.
— Otajon, bu qanday o‘t, nima uchun mening o‘rigimga chirmashadir?
— O‘g‘lim! Bu devpechak degan o‘tdir. Buni tezlik bilan yulib tozalamasa, bir necha kun ichida butun og‘ochni o‘rab olib, darrov quritadir. Bu o‘t uchun ildiz ham kerak emas, og‘ochning bir shoxida ozgina bir bo‘lagi qolsa ham o‘sib ketib, butun shoxlarni qoplaydir.
— Bo‘lmasa, ertaga kirib bu dushmanni butun ildizlarini yulib, o‘rigimni tozalab qo‘yaman.
— Balli, o‘g‘lim, shunday qil, unutma!
Ota-bola bu suhbatdan so‘ng qo‘l ushlashib, bog‘chadan chi-qib ketdilar.
Ertasiga bolaning esidan o‘rigi chiqib ketdi. Oradan o‘n besh kun o‘tdi. Bolaning esiga birdan bog‘chadagi o‘rigi va unga chirmashgan devpechak tushdi.Yugurgancha bog‘chaga kir-di, o‘rikning tagiga borib qarasa, allaqachon devpechak o‘rikni butun shoxlarigacha o‘rab olgan, yashil yaproqlarni sarg‘aytirgan, totli yemishlarini so‘ldirgan edi.$kitap$, 161) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 7, $kitap$Abdurauf Fitrat. Musulmon sevgisi$kitap$, $kitap$Payg‘ambarimiz Muhammad alayhissalomning qilgan g‘azotlaridan biri tugagach, bir musulmon xotin tushib qolgan yaradorlarni izlab topmoqchi bo‘ldi: o‘liklar orasiga kirdi. U yon-bu yonni izlar chog‘da “Oh… suv!..” degan bir tovush eshitdi. Bir yarador musulmonning suvdonini ko‘rdi.
Ozroq suv topib shu yaradorning oldiga keldi. Boshini astagina ko‘tarib, suvni ichtirmoqchi bo‘ldi. Yarador musulmon dudog‘ini suvga yetkuzar chog‘da boshqa yoqdan “Oh… suv!..” degan o‘zga bir tovush keldi. Yarador suv keltirgan xotinga dediki:
— Bu suvni mendan burun shu tovush egasiga eltib ber. Bir yo‘ldoshim yaralanib suvsab yotar ekan, men icholmayman.
Xotin suvni ikkinchi yaradorga olib bordi. U ham suvni ichayin deb turgan chog‘ida “Oh… suv!..” degan yana bir tovush eshitdi, xotinga dediki:
— Shu yo‘ldoshim suvsiz ekan, men icholmayman, ber suvingni shunga.
Xotin suvni uchinchi yaradorga yetkazdi. U suvni ichayotganda birinchi yaradorning “Oh… o‘oldim… suvsizlikdan” degan tovushi keldi. Bu ham xotinga:
— Suvingni mendan burun shu tovush egasiga ber! – dedi va o‘zi ichmadi.
Xotin yana qaytib birinchi yaradorning oldiga kelsa, bechoraning o‘lib yotganini ko‘rdi. Ikkinchi yaradorning oldiga bordi, u ham o‘lib yotgan ekan. Uchinchi yarador ham suvsizlikdan o‘lib qolmasin deya yugurib ketdi:
— Ey, voh!.. Bu ham o‘lib qolibdi! – deb suvni to‘kdi.
Musulmonlarning o‘lim chog‘ida ham bir-birlarini qanchalik sevishlarini o‘ylab ko‘z yosh qildi.

Abdurauf Fitrat
“O‘qi” kitobi, Boku, 1917 yil$kitap$, 129) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 8, $kitap$Botu. Yangi qishloq$kitap$, $kitap$Ko‘klam boshi. Hali yer qurigan emas. Tepalarda qor izlari bor. Ko‘klamning galgi kelishi Qurbonning ham yuragida to‘lqinlar qo‘zg‘otgan. Qurbon na kechasi va kunduzi tinchlana oladi. U havoga qaraydi. Yerga qaraydi va shodligidan kalta soqolini barmoqlari bilan tez-tez taraydi.
— Qurbon, sen ham bu yil belingni ko‘tarib olasan-da… Qodirning bu so‘zlari Qurbonga juda ham yoqadi. Uning dudoqlarining tanobi qochadi.
— Hah… zamon. Hukumat bizniki. Bizga o‘xshaganlarniki, deydi Qurbon. Och-yalang‘och yuraturgan o‘tib ketdi og‘ayni!
Qodir ham Qurbonning o‘ziga o‘xshagan kambag‘al dehqon. Yer islohati vaqtida Qodirga…. tanob yer, Qurbonga.. tanob yer berilgan. Lekin boyaqish Qurbon shu yilgacha olgan yeridan foydalana olmagan, bunga sabab Qurbonning ishyoqmasligi yoxud qo‘rqoqligi emas, boshqa… Qurbon hech narsadan qo‘rqmaydigan, hech ishdan qochmaydigan yigit. Buni qishloqning kattadan-kichigigacha yaxshi biladi. Bosmachilar Yangi qishloqdan uzoq bo‘lmagan tog‘larda ot qo‘yib, qishloqqa qo‘rqinch solib yurgan zamonlarda ham o‘z to‘g‘ri yo‘lidan qaytmagan Qurbon «mayda-chuydalardan tab tortmasligi»ni bir emas, ming martaba aytganini hamma eshitgan. Qurbonning so‘zlari qishloq boylarininggina kayflarini buzadi. Boylardan, ruhoniylardan boshqa hamma qishloqi Qurbonning suhbatiga juda zo‘r ishtiyoqli. Qurbon ham noz qilishni, takabbur bo‘lishni bilmaydi. Birov:
— Qurbon, falon voqea qanday bo‘lgan edi, — deb qo‘ysa so‘rog‘ini rad qilmay to‘la javob beradi.
Kichkina uyning shipi qop-qora. Uy eshiklari yopiq. Uyning bir chetida guvillab yonib turgan o‘tning shu’lasi kichik uyni ham sovuqlikdan, qorong‘ilikdan ham qutqarmoqchi bo‘ladi. O‘t tevaragida o‘tirganlar ichida bo‘lgan shaharlik uch yigit ko‘zlarini zo‘rg‘a-zo‘rg‘a ochib o‘ltirardilar. To‘lqinlanib uchmoqda bo‘lgan achchiq tutunlar bularning na ko‘zlariga va na ko‘ngillariga rohat beradi. Lekin sir boy bermasga tirishadilar. Qurbon voqillab turadi. Uydagi to‘qqiz qishloqi shahardan kelgan yigitlardan ko‘proq so‘z eshitishni istab tinch o‘tiradi. Bularning ko‘zlari ham yoshlanmaydi, ko‘ngillari ham huzursizlanmaydi. Uncha-muncha tutun bularga ta’sir qilmaydigan ko‘rinadi.
— Siz o‘rganmagansiz-da… Eshikni ochib qo‘yaymi?
Qurbon juda ziyrak yigit ekanini bu yerda ham ko‘rsatdi.
— Kecha uncha ham sovuq emas, — dedi Qodir, — ochib qo‘ya ber!
Eshik ochildi. Tashqaridan toza, yolqin havo yugurib ichkari kirdi. Nafas olish ancha yengillashdi.
Yonib turgan o‘tning ham boshi egildi. Uning shu’lasi eshikdan kirgan oy nurlari bilan quchoqlashdi. Tashqarining go‘zalligi hammaning qarashini o‘ziga jalb etdi. Qumg‘onga qarab o‘tirgan dehqon dedi:
— Bu yil yog‘in ham chakki emas. Havo jo‘nashib ketsa dehqonchilik yomon bo‘lmaydi.
Boshqa dehqonlar ham buning so‘zini tasdiq qildilar. Qotmagina dehqon etagi bilan o‘tni yelpib dedi: — Hukumat o‘zimizniki ekanini endi bildik, pulimiz yo‘q edi pulli bo‘ldik… Mana ekishga urug‘, yeyishga non berdi. Pul berdi.
— Hozir ichak uzildi vaqtida bug‘doydan ko‘proq berilsa yaxshi bo‘lar edi-da. Tizzasiga suyanib o‘tirgan cholning bu so‘ziga Qurbon darrov javob qaytardi. — Hukumat har narsa bersa kambag‘allarga beradi. Hukumat ko‘zida har qayerdagi kambag‘allar birdek. Bir qishloqdagi kambag‘alga ko‘p berib, boshqa bir yoqdagisini och qoldiomaydi. Har kimning holiga qarab beradi. Bizdan boshqa ham hukumatdan pul, bug‘doy oladiganlar ko‘p. Ko‘pchilikka bir qadaqdan berganda ham o‘h-huv… ming-ming qadaq bo‘lib ketadi. Hukumat tartibi bilan boriga qarab beradi-da. Yo‘q yerdan yo‘ndirib bo‘lmaydi-ku, axir.
— To‘g‘ri, — deb Qodir so‘zga kirishdi. Bizning Qurbon ham chakana emas, ko‘p narsa biladi. Hamma gap o‘zimizda. Biz yaxshi ishlasak, yaxshi unum olsak hamma kambag‘allarga foyda. Hukumat kambag‘allarning turmushi yaxshi bo‘lsin deydi. Hukumat o‘zimizniki bo‘lgandan keyin hukumat aytgancha ishlash o‘zimiz uchun foydali bo‘ladi. Shunday emasmi mullo aka?
— Shunday… Shahardan kelganlarning o‘rta bo‘yli, soqolsizi bu to‘g‘rida uzun so‘zladi. O‘tirgan dehqonlar hammasi tingladilar. Gap kelib-kelib firqa masalasiga taqaldi:
— …Shu kommunistlar firqasining to‘g‘ri yo‘lboshchiligi ostida mana shuncha katta ishlar qilindi.
— Biz firqani juda yaxshi ko‘ramiz, — dedi Qodir, mana shu kichik qishlog‘imizning hammasi kambag‘al dehqonlar bo‘lib, bularning yarmichasi firqalidir. Komsomol yacheykasining sarkotibi Tursun qo‘shib qo‘ydi:— Komsomollar firqalilardan ham ko‘p.
Qodir: — Komsomollar juda o‘tkur-da,— dedi. Tursun tishlarining oqini ko‘rsatib gapga kirdi:
Komsomollarimiz orasida yomon kishilar yo‘q. Bugun bittasi bir oz yomonlik qilib qolgan ekan toza bopladik… Bundan keyin sira yomonlik qilmaslikka so‘z berib zo‘rg‘a qutuldi. Bizning komsomollarning juda ko‘pi savodli. Yanagi yilga birgina savodsizni qo‘ymaymiz.
Shahardan kelganlarning kattasi dedi:
— Komsomol degan shunday bo‘ladi. Ishlash kerak.
Chol dehqon:
— Bular qip-qizil o‘t… o‘t…,— deb qo‘ydi.
— Bu sakkizinchi martda ham xo‘p ishlashdi-da, — dedi Zaynab xola, — shu qishloqda ochilmagan xotin-qiz qolmadi.. Bular ko‘p harakat bilan o‘yin qilishib berdilar.
Shaharli yigitlarning eng kichigi so‘radi:
— Sakkizichi mart qishlog‘ingizda qanday o‘tdi?
— Bolam, qanday o‘tardi. Bizning qishloqda yaxshi o‘tmay, ana u boylar ko‘p qishloqda yaxshi o‘tarmidi?!
Zaynab xolaning so‘zini Qurbon quvvatlaydi.
— Juda ham yaxshi o‘tdi. Mana shu hovliga yig‘ilgan xotin-qizlar uch yuzdan ortiq edi.
— Birgina xotin paranji yopinib kelgani yo‘q, aylanay bolalarim.
Shahardan kelgan chiroyli yigit so‘radi:
— Sakkizinchi martdan keyin xotin-qizlaringiz yana paranji yopinib olganlari yo‘qmi?
— Yo‘q. Bizning xotin-qizlarimiz boylarning xotin-qizlariga o‘xshamaydilar. Ular ham «Hujum»ga tushunib qolishgan.
Qotma dehqonning bu so‘zini hammalari tasdiqladilar.
Shahardan kelgan yigit:
— Xotin-qizlaringiz orasida qanday ish olib borasiz?
— Muallimimiz juda yaxshi yigit-da,— dedi Qurbon. Xotin-qizlar uchun ham kurs ochganmiz. Baraka topgur muallim ertalab bolalarimizni, kunduz kuni xotin-qizlarimizni, kechqurun firqalilarimizni o‘qitadi.
— Muallimdan juda rozimiz, — dedi Qodir. Bizga u juda ko‘p narsani o‘rgatdi. Bir narsa bilmay qolsak darrov so‘raymiz. Yo‘q demasdan javob beradi. Qurbon o‘rtog‘i Qodirning so‘ziga qo‘shimcha qildi:
— Firqalilar orasida xudo to‘g‘risida muallim u yaxshi gapirib yurib, oxir xudosizlar to‘garagi tuzdi. Hozir firqalilarning hech biri namoz o‘qimaydi, xudoni tanimaydi…
Yaqinda bir firqalimiz masjidga kirgan ekan, orqa yoqasidan tortib masjiddan chiqardik. Tavba qilib, bundan keyin bunday ishlarni qilmaslikka so‘z berib, firqa safida qoldi.
Kecha yarmiga yaqinlashib qolgan edi. Dehqonlar uylariga qaytishga harakat qilib qoldilar. Uydagilarnnng hammalari hovliga chiqdilar. Shahardan kelganlar bilan xayrlashib olti dehqon uylariga qaytdi. Qurbon, Qodir, Tursun mehmonlar bilan qoldilar. Oydin kecha juda chiroyli edi. Shu yerdan ikki yuz gazcha narida bo‘lgan ko‘lning suvi miltillab turardi. Uch tomonda buyuk qo‘rg‘on kabi qorayib turgan tog‘larning oq boshlari oy nurlarida jilvalanardilar.
Ko‘kda zarracha bulut yo‘q edi. Qurbon boshidan o‘tgan voqealardan birini aytib berdi. — Mana shu yaqin tog‘ning etagidagi qishloq eski… qo‘rboshi chiqqan qishloq. U qo‘rboshiga bu Yangi qishloqdan men, Qodir va olti yigit qarshi ishlaganmiz. Ularning daraklarini hukumatga yetkazib turganmiz. O‘sha vaqtda bir kun bu qishloqdan o‘n besh chaqirim uzoqdagi qishloqqa men, Qodir, To‘g‘on jo‘nadik. Xuddi besh chaqirim yurganimizdan keyin otliq kishilar ko‘rinib qoldi. Ular to‘ppa-to‘g‘ri bizga ot solishdi. Bizni o‘rab olib kimligimizni, qayerga borishimizni so‘radilar. To‘g‘onning tili tutilib qolibdi, hech narsa deyalmadi. Men javob berdim. «…qishlog‘iga boramiz, dehqonlarmiz». Ular do‘q qilib so‘kdilar. Keyin biri bizga ho‘mrayib qarab dedi: «Oq tuya ko‘rdingizmi?» Men yo‘q dedim. Qodir Qurbonning gapini bo‘ldi: — Qurbonni bosmachilar, boylar juda yomon ko‘radilar. Hali ham yomon ko‘radilar. Hozirgi qamalab yotgan bulturgi domlamiz ham… bosmachiga qarindosh edi. Shuning uchun muttaham boyaqish Qurbonning bo‘yniga bo‘lmag‘ur tuhmatlarni taqib, ancha vaqt sarson qildi. Oxiri haqiqat yuzaga chiqdi. Qurbon oqlandi, domlaning o‘zi qamalib ketdi. Mana endi bu yil yer islohotida olgan yerini Qurbon ham tinchgina ishlay oladi.

1928$kitap$, 719) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jadid-hikoyalari', 'uz', 9, $kitap$Botu. Hoshimjon$kitap$, $kitap$Hoshimjon bu kun juda qayg‘uli. Ichiga chiroq yoqsang yorimaydi. Har tovush uning achchig‘ini qitiqlaydi. Ayniqsa, ko‘chada g‘irillab yurgan avtomabillarning g‘ut-g‘utlari uning asablariga larza beradi.
Hukumat avtomabillarida yurguchilarga qarshi turli fikrlar bugun Hoshimjonning miyasini ezadilar, qiynaydilar.
— Ulardan qay yerim kam? — deb Hoshimjon tishlarini g‘ijirlatdi. Biroq uning so‘rog‘iga javob bera turgan, uning holidan xabar ola turgan kishi uyda yo‘q. Hoshimjonning yolg‘iz o‘zi to‘rt soatdan beri sim krovatda yaslanib yotadi. Qosh qorayganda bir soat ham uyda turmaydigan kishining shuncha vaqt uyda qolishiga oddiy nazar solish to‘g‘ri bo‘lmaydi. Zo‘r alam o‘tmagan bo‘lsa Hoshimjon bunday «go‘shanishin» bo‘lmasdi. «Jannat gullari»dan birini iskab kayfini chog‘ qila berardi. Lekin bugun boshiga tushgan kulfat uning bo‘g‘im-bo‘g‘imlarini bo‘shashtirib, eski ulfatlarni, o‘tgan rohatlarni esiga tushirib yubordi.
—Men bu mamlakatda qanday yaxshi ishlar qilmadim? Nega allakimlar ko‘tarilib keta beradi, ulardan qay yerim kam?
Mana bu so‘roqlar Hoshimjonning tushunchasiga tinchlik bermaydilar. Dunyoda 28 yil yashab, 28 tomchi yomonlik qilganini Hoshimjon bu gal ham eslab topolmadi. Ko‘ngliga dog‘ qo‘nmagan ma’sum yigit ekanini o‘zi yana tasdiqladi. Uning qadriga yeta turgan, tushunchalarini anglayturgan kishilar bu mamlakatda kamdan-kam bo‘lganligi ko‘nglini ezdi.
— Uf! Bu qanday zamon? Joningni ayamay ishlaysan, ishlaysan, bir kun ayblanib ishdan chiqarilasan… Mana mukofot…
Hoshimjonning bu so‘zlariga sim krovatigina javob berdi. Unga Hoshimjon e’tibor etmadi.

* * *

Hoshimjon ko‘p yerda, juda ko‘p ishda bo‘ldi. Biroq bir yerda ko‘p vaqt ishlab yaxshi nom chiqarish unga nasib bo‘lmadi. Uning to‘g‘risida gapirganda kishilar «gap desang qop-qop, ish desang tog‘-toshlardan top» deb qo‘l siltaydilar. Hoshimjon ham shunday kishilarning hammasidan norozi edi. Kishilarning Hoshimjonga yomon qarashlarining sababini uning o‘zi faylasuflarcha tahlil qilardi. Sirdosh o‘rtoqlaridan bo‘lgan Aminxo‘jaga bir kun shunday degan edi:
—Do‘stim, sababini yaxshi bilaman, agar bir gala tovuq orasiga chetdan bir xo‘roz kelib kirsa, u yerda kekkayib yura turgan xo‘roz chidab turolmaydi. Kelgan xo‘rozni haydashga tirishadi. Bizning mahkamalardagi kishilar ham mana shunga o‘xshaydilar. Ish bilaturgan kishi mahkamalarga kirib qolsa darrov haydashga tirishadilar. Shuning uchun menga o‘xshaganlar sarson bo‘lib yuradilar… O‘lma, gaping juda to‘g‘ri! Aminxo‘ja har vaqt Hoshimjonning ruhini ko‘tarib yurardi.
Hoshimjon juda ongsiz emas, u o‘z foydasini juda yaxshi biladi. O‘z sirdoshlariga aytadigan falsafalarini har kimning oldida ocha bermaydi, kim bilan gaplashsa shuning ko‘ngliga yoqaturgan so‘zlarni aytishga tirishadi. Lekin uning o‘z so‘zi bilan aytganda «tolesizlik qurg‘ur yomon ekan-da».

* * *

Hoshimjon millatchilar oldida o‘zini millatchi qilib ko‘rsatishga har vaqt tirishgan, birinchi va ikkinchi uchrashishda ularning yaxshi qarashini o‘ziga tortishga ham erishgan. Lekin uning og‘zi kattaligi, maslaksizligi ularni ham tez kunda qochirib yuborgan. Hoshimjon millatchilar bilan so‘zlashganda qo‘lini ko‘tarib yuqori tovush bilan aytadi:
— Men ruslar, juhidlar bilan ko‘p urishaman, sira chiqisha olmayman. Ular har yerda bizning o‘zbeklarning yo‘lini to‘sadilar. O‘zlari hamma yoqni egallab olmoqchi bo‘ladilar. Ularning hammasi millatchi. O‘rus va juhidlardan kommunist chiqishi mumkin emas.
Hoshimjon ruhoniylarga ham yaxshi ko‘rinishni istaydi. Ilgarilar din, Qur’on deb baqirib yurguchilar qatorida juda faol bo‘lgan. U 1920 va 1921 yillar — «Yangi imlo Qur’onni buzadi, yangi imlochilar dahriylar» deb gap tarqatib yurganlarning biri edi. Hoshimjonning o‘zi bir necha jumlani to‘g‘ri yozishni bilmasa ham, yangi imlo nima ekaniga tushunmasa ham qarshi chiqa bergandi. Ayniqsa, 1921 yilda arab harflarining o‘rniga lotin harflarini olish degan xabar chiqqanda Hoshimjon o‘zini yo‘qota turgan darajada achchiqlangan edi.

* * *

Hoshimjon inqilob bo‘lgan yildan boshlab to shu vaqtlargacha ancha narsa ko‘rdi. O‘zi ko‘p shaharning boylari taniyturgan uyda tug‘ilib o‘sgan bo‘lsa ham inqilobning boshlarida jadid o‘rtoqlarining ko‘magi bilan tuzuk-tuzuk ustallarga ega bo‘lib, baqirib yurdi.
Hoshimjon beliga nagan, to‘pponcha taqib yurgan vaqtida Qobilxon boyning chiroyli qizini xotinlikka olib, birinchi yosh xotiniga javob berib yubordi.
Qobilxonboy qizini Hoshimjonga berib ziyon qilmadi. Uning «soyayi davlati»da Qobilxonboyning uy-joy, pul-moli butun qoldi, boyligiga zarar kelmadi.
Hoshimjon bu kunlarning oxiri borligiga ishonmasdan ko‘krak kerib hammani ta’zim qildirib yurardi. Ishlar tuzala borgan sari Hoshimjonning holi buzila boshladi. Firqani tozalaganda temir supurgi Hoshimjonni ham tashqari irg‘itdi.

* * *

Hoshimjonning turmushi juda boshqalanib ketdi. Yangi iqtisodiy siyosatning ta’siri ham unga o‘z kuchini ko‘rsatdi. Eski vaqtda hukumat ishlarida birga bo‘lib «NEP bo‘lgach» qizil savdogarlar qatoriga kirgan o‘rtoqlari bilan birlikda savdo ishlariga ham qatnashib turdi. Lekin Hoshimjon bu ishni ochiqdan-ochiq qilishga jasorat etmadi. O‘zi hukumat ishlarida turib o‘rtoqlari orqali savdo ishlari bilan bog‘lanishni yaxshi topdi. Bunday ishga Hoshimjon juda iste’dodli edi. Shuning uchun hukumat mahkamalarida u hech narsa qilolmasdi. Hoshimjon uy hayotini ham o‘zgartdi. Ikki bola bilan xotinini tashlab «jannat gullari» bilan bo‘lishga erishdi.
— Nega xotiningiz bilan ajrashdingiz?
— Siz ham qiziq ekansiz… Men madaniy bir kishi, xotinim nodon, eski turmushni istaguchi bo‘lgandan keyin turmush qilish mumkinmi?
— Bizning o‘zbek xotinlari o‘qigan bilan bir narsa bo‘lmas ekan.

* * *

Hoshimjon bu kun juda qayg‘uli. Ichiga chiroq yoqsang yorimaydi. Uy ichi qorong‘i bo‘lsa ham u o‘rnidan turib chiroq yoqmaydi. Sim krovatda shipga qarab yota beradi.
— Mumkinmi? Uyda kishi bormi? Eshikni ochib turib ijozat so‘ragan kishini Hoshimjon tanidi.
— Kel… mendan boshqa hech kim yo‘q.
— Ha… nima bo‘ldi? Chirog‘ yoqmaysan. Bu kun ko‘rinmading?
Hoshimjon o‘rnidan turib chiroq yoqdi. Aminxo‘ja uning qayg‘uli yuziga qaradi:
— Juda qayg‘uli ko‘rinasan… Tobing yo‘qmi?
— O‘rtoq ish yomon. Kooperativ mudirlikdan ham haydadilar, bo‘yinga qarz ham tushib turibdi.
— Shunga ham xafa bo‘la berasanmi? Bu yilgi qilgan foydadan qarzga berasan, qutilasan. Ish bo‘lsa topilmay turgan narsa emas.
— O‘lib bo‘ldim…
—Hozir savdogarchilik yomon ish emas, qo‘y xafa bo‘lma! To‘g‘rilaymiz… Uni-buni qo‘y… Ovqat yedingmi?
— Yo‘q.
— Tur, kiyimlaringni tuzat! Men ikki «jannat guli» bilan va’dalashib keldim.
Aminxo‘ja Hoshimjon sochini taradi, galstugini tuzatdi, pudrani chapladi va atrni kiyimlariga sepdi.
Eshikni yopib turib Hoshimjon so‘radi:
—Qaysi «jannat gullari?»
Shahardan yaqinda kelgan Nina va Marusaxonlar…

1928$kitap$, 589) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
