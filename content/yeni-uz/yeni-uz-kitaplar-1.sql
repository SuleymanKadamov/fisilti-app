-- Yeni kitaplar: Hamza she’rlari, Padarkush (hepsi kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/1 — dosyaları SIRAYLA çalıştır. Bu dosyada: hamza-sherlari, padarkush
begin;
-- hamza-sherlari (22 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('hamza-sherlari', $kitap$Hamza Hakimzoda Niyoziy$kitap$, array['siir', 'klasik']::text[], '#4A3A22', '#F6EEDC', null, $kitap${"uz": "Hamza Hakimzoda Niyoziyning she’rlari va maqolalari: «Ona», «Kitob», «Maktab», «Ilm ista» kabi ma’rifat she’rlari, oshiqona g‘azallar, vatan haqidagi she’rlar hamda shoirning o‘z qalami bilan yozgan «Tarjimai hol»i.", "tr": "Hamza Hakimzade Niyazi'nin şiirleri ve yazıları: Ana, Kitap, Mektep gibi aydınlanma şiirleri, aşk gazelleri, vatan şiirleri ve şairin kendi kaleminden hayat hikâyesi.", "en": "Poems and essays by Hamza Hakimzoda Niyoziy: enlightenment verses such as \"Mother\", \"The Book\" and \"School\", love ghazals, poems of the homeland and the poet's own autobiography."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('hamza-sherlari', 'uz', $kitap$She’rlar va maqolalar$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'hamza-sherlari' and lang = 'uz' and idx >= 22;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 0, $kitap$Ona$kitap$, $kitap$Parcha go‘sht erdik tug‘ulgan vaqtimizda,
Onamizning bag‘ri o‘ldi taxtimizda.

Tutdi emchak shirin uyqudan so‘chib,
Kechalar sovuq beshiklarni quchib.

Ikki-uch yil bag‘ri uzra ko‘tarib,
Katta qildi o‘zi mehnatda horib.

Jonu dilda asradi bizni suyub,
Dedi bizni, boshqa orzuni qo‘yub.

Og‘risa bir joyimiz yig‘lab yurib,
Har eshikni kezdi doru axtarib.

Ya’ni, yo‘q bizga anodek mehribon,
Sinagi qalqon, bosh uzra soyabon.

Bizga ham lozim ani shod aylasak,
Bizga qilgan xizmatin yod aylasak.

1914 yil.$kitap$, 44) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 1, $kitap$To‘g‘ri so‘zla$kitap$, $kitap$To‘g‘ri so‘zla, ey o‘g‘ul,
Til burmag‘il yolg‘ong‘a hech.
Bir masal bor: to‘g‘ri so‘zlar
Boshini kesmas qilich.

1914 yil.$kitap$, 20) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 2, $kitap$O‘qi$kitap$, $kitap$Ko‘zimizga ko‘rinib turgan hama asboblar
Hech biri bo‘lmas edi, gar bo‘lmasa, zinhor uquv.

Yer ichida ko‘milib yotgan hama oltin, kumush
Yuzaga chiqdi bari bois anga axbor, o‘quv...

Gar dilingda o‘ylagan orzuga yetmoq istasang,
Qimmat umring qilmagil behudaga bekor, o‘qi!

Qo‘y o‘yin, sayru tamoshoni, g‘animat yoshliging.
Shum fe’llardan o‘zingii aylagil bezor, o‘qi!

Ey o‘g‘il, dunyoda bo‘lmoq istasang olijanob,
O‘qig‘il maktab kelib, zinhor o‘qi, ming bor o‘qi!

1914 yil.$kitap$, 42) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 3, $kitap$Kitob$kitap$, $kitap$Har ko‘ngilning orzusi shul erur obihayot
Qadrini bilgan kishiga, shubhasiz, jondir kitob.

Har murodning boshidir, har muddaoning gavhari,
Har marazlarning shifosi ya’ni luqmondir kitob.

Ko‘zni nuri, dil huzuri, dillaring darmonidir,
Har qorong‘u dilga go‘yo mohitobondir kitob.

Har balodan asrag‘uchi eng muhim qimmat yarog‘.
Tiri vahshat, xanjari zillatga qalqondir kitob.

Har kishi yoshlikda qilsa ozgina g‘ayrat agar,
Tez zamonda oshno bo‘lmog‘i osondir kitob.

1914 yil.$kitap$, 42) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 4, $kitap$Ilm ista$kitap$, $kitap$Kim bilurdi odamu olam nadir, hayvon nechik?
Bo‘lmasa erdi agar insonda bu osori ilm.

Qaysi bir mavjuda boqsang bilmoqa kayfiyatin
Lozim o‘lgay topmaqa avval o‘qib axbor ilm...

Olamning xurshidi kundir, odamning xurshidi ilm,
Olamning zulmoti tundir, odamning nodori ilm.

Har murodu maqsadingga yetmoq istarsan murod,
Ko‘z ochib bedor bo‘l, darkor ilm, darkor ilm!

Ul haqiqat oyiniga sayqal istarsan Nihon
Ilm ista, ilm ista, istag‘il zinhor ilm!

1914 yil.$kitap$, 40) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 5, $kitap$Maktab$kitap$, $kitap$Erur ilmu adab, fazlu hunar osori maktabdan,
Yetar har rutbai oliy esa takror maktabdan.

Hama gulshan uza yomg‘ur yog‘ub chun sabzazor etsa,
Taraqqiy gulshani obod o‘lur anhori maktabdan.

Hama izzu, sharofat ham saodat konidur maktab,
Yetar iki jahonda matlabing zinhor maktabdan.

Qayu millatda maktab o‘lmasa beshak xarob o‘lgay,
Hama millatda shul-chun guftugo‘ bisyor maktabdan.

Hama ilmu maorif ganjini devoridir maktab,
Hama hikmat chiqar bu mahzani asrori maktabdan.

Chiqib turmakda har kun yuz tuman asbob-ashyolar,
Tamoman asli beshak mevai ashjor maktabdan.

Qo‘shar iisop qatoriga qilub insonlarni inson;
O‘qub ilmu adab bo‘lgay kerak hushyor maktabdan.

1914 yil.$kitap$, 59) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 6, $kitap$Ey ko‘ngil$kitap$, $kitap$Ey ko‘ngil istar esang zulmat qulubingga chirog‘,
Ahli donish suhbatidan bo‘lmagil hargiz yirog‘.

Quvvati bozu bila behuda urma na’ralar,
Mardi maydon gar esang nafsingni o‘ldur beyarog‘.

Asli toat shul: o‘zingdan o‘zgapi xushnud qil,
Muttaqimai deb kishilar bagriga solma tarog‘.

Matlabiig rahmat esl xulqu adabda qoin ul,
To iki dunyoda topgil davlati fazlu farog‘.

Yo‘q jahonda hech kas ozor alamdan chekmagan,
Bu Nihon, yorab, petar mahsharda bo‘lganda so‘rog‘.

1913 yil.$kitap$, 42) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 7, $kitap$Toshbaqa va chiyon$kitap$, $kitap$Toshbaqa birla bo‘lib o‘rtoq chiyon,
Ahd etishib do‘st bo‘lishib jonajon.

Bir kuni qilmoqchi bo‘lishdi safar,
Bog‘lashubon chiqdi ikovi kamar.

Yo‘lda chiyon toshbaqaga lof urub,
Dediki: «Boqsam agar o‘ylab turib,

Mancha sanga suyguli yo‘q mehribon,
Sen tanu go‘yo anga men misli jon».

Bul aroda yo‘l tushib anhorga,
Qoldi chiyon hayrati dushvorga.

Toshbaqa boqib dedi: «Ey oshno?
Nega ko‘rindi yuzingda jofa?»

Dedi chiyon «Suzmoqa yo‘q odatim,
Qolmoqa ajrab yana yo‘q toqatim.

Toshbaqa dedi: «Yema g‘am, min meni,
To ko‘tarib suvdan o‘tarman seni».

Toshbaqani mindi chiyon yotqizib,
Toshbaqa ketdi suv ichiga suzib.

Yo‘lda chiyon toshbaqadek do‘stiga
Urdi bir-ikki nishini po‘stiga…

Toshbaqa bildi, dedi: «Fe’li yomon,
Ne harakatlar qilasan bu zamon?»

Dedi chiyon: «Zahar soluv odatim,
Odatimi tarkiga yo‘q toqatim.

Garchi turubsan menga xizmat etib,
Men solaman zahrimi fursat topib.

Toshbaqa dedi: «Bu na fosid xayol
Qayt bu ishingdan, bali, nishingni ol.

Do‘st debon, dushmanning qilma ishin!
O‘yla senam, oqibating kelmishin!

Dedi chiyon: «Bo‘lmasa o‘z xohishim,
Boshqa nasihatga meni yo‘q ishim.»

Toshbaqa ham bildiki, bo‘lmas boqib,
Sho‘mg‘idi bir, ketdi chiyon ham oqib.

Hissa: kimi g‘ayrni ulfat etar.
O‘z-o‘zicha boshiga kulfat yetar.

1914 yil.$kitap$, 111) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 8, $kitap$Ayrilmasun$kitap$, $kitap$Hech kim mendek ilohi, yoridan ayrilmasun,
Munisi g‘amxor o‘shal dildoridan ayrilmasun.

Orzusiga yetolmay, topmasin umri xazon,
Misli bulbul vaqt o‘tub, gulzoridan ayrilmasun.

Mehr qo‘yganda kimarsa bo‘lmasun hech benasib,
Tovusi bog‘i chaman raftoridan ayrilmasun.

Chug‘z yanglig‘ xonavayron o‘lmasun mandek kishi,
Chok o‘lub bag‘ri sadafdek boridan ayrilmasun.

Tiri sayyodi ajaldan siynasi majruh o‘lub,
Ohuyi mushki Xo‘tan totoridan ayrilmasun.

Ayrilub tan rohati ko‘z uyqusida ham yana,
Dilbari joni shirin guftoridan ayrilmasun.

Dod derman termulub, ko‘kka boqub, yo‘qdur iloj,
Dushmaning ham bir guli ruxsoridan ayrilmasun.

Bormu bir mardi xudo siynamga ursa xanjari,
To Nihon ul rahmati asroridan ayrilmasun.

1911 yil.$kitap$, 64) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 9, $kitap$Arzimni aytay$kitap$, $kitap$Arzimni aytay bodi saboga,
Yetkur salomim gulgun qaboga.

Ko‘rdum yuzingni ketdim o‘zimdin,
Tushdim o‘shal dam domi qazoga.

Ohim eshutub toqat tutolmay,
Tushti malaklar raqsi samoga.

Hajrida yig‘lab bag‘rim ezildi,
Boqmaydi bir yo‘l man benavoga.

Avvalda o‘tdi shumluq o‘zimdin,
Dedim asiring qoldim baloga.

Bir ko‘igli qattiq zolim ekansan,
Parvosi yo‘qdur ohu navoga.

Ushshoq elini qonini to‘kmoq,
Odat bo‘lubdur ul bevafoga.

Kirgay raqibni so‘ziga doim,
Solgay jafolar man mubtaloga.

Bechoralarga qilmas tarahhum,
Bazmi muyassar nooshinoga.

Bilmam na qilsa, kechsa bu jondan,
Yetsa bo‘lurmu qoshi qaroga.

Qilding Nihoniy ko‘p ahdu paymon,
Har kim yomondur soldik xudoga.

1911 yil.$kitap$, 60) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 10, $kitap$Bir kelub ketsun$kitap$, $kitap$Sabo arzimni yetkur, mohitobon bir kelub ketsun,
Tamomi husn elining shohi-sulton, bir kelub ketsun.

Tutarga bir dami suhbat asiru notovon birlan,
Darig‘ tutmay nigorim bo‘lsa imkon, bir kelub ketsun.

Necha kundan beri ko‘rsatmayin vaslin sog‘inturdi,
Tarahhum aylasun ul sho‘xi jonon, bir kelub ketsun...

Qafas ichra vsiram andalibdek dog‘i hajridan,
Agar bir marhamat qilsa guliston, bir kelub ketsun.

Va yo qilmoq esa qurbon bu zulmu kori boridan,
Olib qo‘liga xanjar mardi maydon, bir kelub ketsun.

Firoqi firqatidan yetdi boshim bistari g‘amga,
Ko‘rarga ul hakimi kobiliston bir kelub ketsun.

Ketub tandan madorim, gul yuzim chun za’faron o‘ldi,
Dilimni quvvati, dardimga darmon, bir kelub ketsun.

Agarchi mandan o‘tgan bo‘lsa har sahvu xato dildor,
Kechursin, tovba qildim, yuz pushaymon bir kelub ketsun.

Nihoniyga necha ahdu vafolar bog‘lagan erdi,
Degil ko‘p qilmasun ahdini yolg‘on bir kelub ketsun.

1908 yil.$kitap$, 81) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 11, $kitap$Sog‘inub$kitap$, $kitap$Ey dilbaro, ishqing bila devona bo‘ldum sog‘inub,
Bulbul kabi tun kechalar giryona bo‘ldum sog‘inub.

Bir necha kunlardan beri ko‘rmay visoling, ey pari,
Turlik balo ming g‘am bila hamxona bo‘ldum sog‘inub.

Hech kim maningdek kuymagan hajring o‘tiga, ey sanam,
Tanho tutashdim man o‘zim so‘zona bo‘ldum sog‘inub.

Tushdi sani deb boshima jabru sitam, hadsiz azob,
Aqlu hushimdan oqibat begona bo‘ldum sog‘inub.

Kelgay eding, ey mahliqo har damda ahvolim so‘rab,
Bir necha kundur kelmading, hayrona bo‘ldum sog‘inub.

Kim desa jononing kelur bu haftaning oxirlari,
Atrofidan ming aylanub, parvona bo‘ldum sog‘inub.

Tashlab g‘arib devonani muncha uzog‘ etding safar,
To kelg‘ucha qoplar yutub, biryona bo‘ldum sog‘inub.

Izlab sani har ko‘chada sandan xabar bersa kimi,
El ichra ko‘p sharmanda ham afsona bo‘ldum sog‘inub.

Ming shukrkim kelding bu kun sihhat salomat, shodmen,
Aylay Nihoniy jon fido, qurbona bo‘ldum sog‘inub.

1912 yil.$kitap$, 82) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 12, $kitap$O‘rgulsin quling$kitap$, $kitap$Qay kuni ko‘rdimki man diydor, o‘rgulsin quling,
Ul zamon o‘ldum asir afgor o‘rgulsun quling.

Oh urib ketdim o‘zimdan qolmadi sabru qaror,
Ashki selobim erur anhor, o‘rgulsun quling.

Muncha ham zolim ekansan, qayrilub bir boqmading,
Termulib qoldim yo‘lingda zor, o‘rgulsun quling.

Men o‘zimcha bo‘lmadim, jono giriftoring sani,
Bor ekan xilqatda bu asror, o‘lgulsun quling.

Rahm qil, insof qil, andak xudodan sharm qil,
Berma ko‘p bechoraga ozor, o‘rgulsun quling,

Barchaga bu ishq savdosi barobar mug‘bacha,
Qilmagil bechoralardan or, o‘rgulsun quling...

Naylasun yozmay Nihon darding, o‘zing bir ko‘rmasa,
Lylasa arzi dilii izhor, o‘rgulsun quling.

1911 yil.$kitap$, 58) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 13, $kitap$Bu falak$kitap$, $kitap$Bu falak charxini osti bir qiziq bozor ekan,
Har kasing sarmoyai g‘am qo‘lida tayyor ekan.

Lek arzondir mashaqqat, rohatin naqdi baland,
Shunchalik aybi hukmdori ajal makkor ekan.

Begimiz o‘lsin tavoze’ pesha bo‘lsa kofidir,
Har eshik ochiq anga davlat eli dildor ekan,

Chashmi xo‘p, boshi nigun har bir haqiqat oshiqi,
Ko‘hna po‘sh o‘lsa ayoq ostida xasdan xor ekan.

Jismi sidqim havzi haqlik ichra botmoz bilmadim,
Jomi havzu suvdamu qaysida bir sir bor ekan.

Tushsa har shayga muhabbat garchi o‘lsun nopisand,
Tolibini nazdida gavharcha qadri bor ekan.

Dardi sirring loaqal qilma vujudingga ayon,
O‘z vujudingdan chiqon dushman ishi dushvor ekan.

Har xirad ahlini so‘zi bir muammo go‘yyo,
Donish ahlin pandini rad aylamoq bekor ekan...

1911 yil.$kitap$, 66) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 14, $kitap$Ramazon$kitap$, $kitap$Keldi ayyom muborak barcha jon dilshoddir,
Ruhlari ham har azobu qahrdan ozoddir.

Ro‘zai mohi sharifing hurmatindan bexilof,
Osiy, g‘ayri osiyga haq rahmati bunyoddir.

Vu saodat kunda yo‘qdir bizda ehson sunnati,
Ummatidan Ahmading ruhn bukun noshoddir.

Ag‘niyolar ag‘niyo ahbobiga bergay zakot,
Amri haq ahkomi shar’a o‘zlari ustoddir.

Kambag‘allar qichqirursa, dema ovozi zakot,
Bari boy xizmatchisin zarbindan doddir.

Darbadarlik, bevatanlik zarbi yetmasmi anga!
Boz anga dashnomu ta’na xanjari muzdoddir.

Oh, qilding ey jaholat, ilmsizni oqibat
Parcha nonga boshini xam, nomusi barboddir.

Iyd kuni barcha yasangay turfa alvonlar kiyib,
Osmon, go‘yo, oyoq ostida baraftoddir.

Kambag‘allar titrashib yurgay yalang‘och izg‘ishib,
Oh,— bu faqirlik, asorat onlari sayyoddir.

Dil shikasta, bag‘ri xun ko‘zida yoshi shash qator,
Otasiz, baxtsiz yetimlar holiga faryoddir.

Ey musulmon, senga vermish, anga yo‘qmi qudrati!
Lek andin azmoyish, sendin istibdoddir.

O‘ylama, o‘lguncha har kim bu razolatda ketar,
Shohlar bir kun gado, bir kun gado shahzoddir.

Bir yetimga teva bo‘lmoq shoh Ahmadga nadir,
Bir yetim dilshoddir, dargohi akbar shoddir.

Haq quli bo‘lsang haqiqat rishtasin tutg‘il mudom,
Zohiru botin haqiqat nahridin oboddir.

Ey Nihon, bo‘yla musulmonlik ila sharmandasen,
Zohiring taqlid-ummat, botining ifsoddir.

1914 yil, 10 avgust.$kitap$, 118) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 15, $kitap$Dardiga darmon istamas$kitap$, $kitap$Bizni Turkiston eli dardiga darmon istamas,
Zulmat ichra kechsa umri mohi tobon istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

Ko‘nglidur oshuftai lahv-u tarab, nafs-u havo,
Tilsa zillat xanjari bag‘rini Luqmon istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

Qo‘lida domi tama’, ko‘zidadur kayf-u xumor,
Soch oqorub qaddi xam bo‘lsa pushaymon istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

Ilmsizlikdan hama kelgon baloni anglayur,
Ittifoq-u g‘ayrat aylab lek irfon istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

Keldi davri, dushdi osmondan Masihoyi ilm,
Bu nechuk badmurdalik, jismiga bir jon istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

O‘zga millat uchsalar hikmat topub suyi samo,
Bizni ellar loaqal yer uzra davron istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

O‘zgalar etmakda har kun bing sanoi’ ixtiro,
Biz aholi topmoqa beranj bir non istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.

Bu na vahshat, na jaholat er, qiz-u pir-u javon,
Domi g‘aflatdin xalos o‘lmoqqa imkon istamas,
Ey Nihon, bing hayf et insoniyat, islomiyat,
Millati xor o‘lmag‘in hech nomusulmon istamas,
Uxlama o‘zbek eli asri taraqqiy vaqtida.$kitap$, 100) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 16, $kitap$Jonlarni jononi Vatan$kitap$, $kitap$Vatan, vatan der edilar, na der erdim bilmay ani,
Endi bilsam Vatan erkon bu tanlar(n)ing shirin joni,
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!

Sensan ekan bizlara chin tug‘mish bir munglig‘ ano,
Boqg‘ung tirik bo‘lsak, agar o‘lsok quchog‘ingda yano.
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!

Ko‘zlarmi ko‘r bo‘lgan uchun hech tanimas bo‘lduk sani,
Og‘rindi ko‘nglung, yuzaga og‘lo siring chiqsin qani!
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!

Essiz, essiz tug‘gonlaring, ko‘z yumub o‘q otub sani,
Bog‘lab qo‘ling boyonlara ne oldilar sotub sani,
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!

San onai zor ekanda, achingoning bor ekanda,
O‘lmay laxta qonlar to‘kub xor bo‘lub yurar ekanda.
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!

Biluvchilar qo‘l tutmadi, bizga sani tonutmadi,
Bilmam nelarga aldanub tangri buyruqin tutmadi.
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!

Bilimsizlar anglashmadi, oh-u voying tinglashmadi,
Bilguvchilar burchi ekan o‘ng‘aylamoq, o‘nglashmadi.
Bir jon emas, ey suyguli, tomirlaring qoni
Vatan, Sensan, bale, bilganlara jonlarni jononi Vatan!

Nihon yig‘lab qon yutunur, kechmog‘lig‘ingni o‘tunur,
Mundin buyon o‘g‘lonlaring chandon tonurga tutunur,
Bir jon emas, ey suyguli, tomirlaring qoni Vatan,
Sensan, bale, bilganlara jonlarni jononi Vatan!$kitap$, 141) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 17, $kitap$Turkiston muxtoriyatina$kitap$, $kitap$To‘rt yuz yillik Romanov bitgach davlati,
Ko‘tarildi asorat, xo‘rlik zillati,
Nasib o‘ldi millata qaytib shavkati,
Qutlug‘ bo‘lsin Turkiston muxtoriyati!

Xor uchun:
Yashasun endi birlashib islom millati,
Bugun qaysi bir ko‘ngil dilshod o‘lmasun,
Bugun qaysi bir mironsholar obod o‘lmasun,
G‘ofil qolmang, bul fursat barbod o‘lmasun,
Qutlug‘ bo‘lsun Turkiston muxtoriyati!

Yashasun endi birlashub, islom millati!
Bugun (Chingiz, Temurdek) shohlar arvohi,
Dunyo yuzin titratgan askar silohi
Qichqirub der: Turk o‘g‘li! O‘lmang siz sohi!
Qutlug‘ bo‘lsin Turkiston muxtoriyati!

Yashasun endi birlashub, islom millati!
Qichqirub der: (qurbonlar) Ulug‘ Turkiston!
Unutmangiz qonmamiz, boqing qabriston,
Birlashingiz, arab, turk… Kobil, Hindiston,
Qutlug‘ bo‘lsin Turkiston muxtoriyati!

Yashasun endi birlashub islom millati!
(Ahmad) ruhi qichqirub der: hoy ummatim!
Bukunda ham xo‘r qolsa, din, millatim,
Haq shohiddir, kerakmas sizdek ummatim,
Qutlug‘ bo‘lsin Turkiston muxtoriyati!

Yashasun endi birlashub, islom millati!
G‘oyibdan kelsa nidolar, Iso muslimin,
Mahrum qolmang, rahmati tangridir yaqin,
Tordur bundan so‘ng siza bu ro‘yi zamin,
Kutlug‘ bo‘lsin Turkiston muxtoriyati!

Yashasun endi birlashub islom millati!
Keling endi birlashing, islom millati,
Ketsin sunniy, shialik, nifoq illati,
Bir sanjoqqa to‘plansin islom davlati,
Kutlug‘ bo‘lsin Turkiston muxtoriyati!

Yashasun emdi birlashub, islom millati!
Keldi muborak bizga yangi bir zamon,
Yangi davr kechurmak endi filamon,
Yod etmakka ismimiz tarixi jahon,
Qutlug‘ bo‘lsin Turkiston muxtoriyati!

Yashasun endi birlashub islom millati!
Kutlug‘ bo‘lsin ey yoshlar to‘kub qoningiz,
Bergan qurboningizga olgan shoningiz,
Mangu qoldi dunyoda xush unvoningiz,
Kutlug‘ bo‘lsin Turkiston muxtoriyati!
Yashasun endi birlashib islom millati!
Yashasun bu turk o‘g‘liniig mangu davlati!

Hamza Hakimzoda
«Ulug‘ Turkiston», 1918, 11 yanvar$kitap$, 165) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 18, $kitap$Marsiya$kitap$, $kitap$Haqingda nigorim va marsiyai dili zorimdir
Ey qoriin gazetadagi yozuvlarina tushgan ko‘zlarimdan jigar qonlarimi chekkan edan, oyo bizga mavt ba’d ul abasmi qo‘rqunchlari bila yuraklarim titralub, aql va fikrdan begona umid va xayollarimi parishon edan, necha milyun so‘mg‘a minutini topa olmaslik qadarlik shirin bir narsadan suyukli eng yigitlik umrni kunlarin, oylarin, yillarin kiprik sekrovicha qizg‘onmay, vahshiy yoboniy oxir oqibati boshinggaki, vaqtsiz shulay margi mufojotlari arz edan, jahhol qopqora bir millata ehson va qurbon edan. Milliyat fidoiysi, ey qahramon No‘shiravon, bale seni eng muhim va eng kerakli bir vaqtda tikilub turgan qonlu ko‘zlar qoshindan kutilmagan bir fojia va vahshat qora buluti ostinda sezulmay mahv o‘lub ketuving birgina men va hozirg‘ilarg‘a emas, istiqbolda islomiyat dunyosina allanimalar umidinda otuvlon va bobolarning bugungi xizmatlarin taqab, mutolaa uchun tavorix sahoyifina ko‘zlarin solan milyun-milyun «avlodi vatan uchundan qora bila bo‘lg‘on qurbon No‘shiravon!» unvonindag‘i debochai musibat sarlavhai shahodatlaring buyuk-buyuk taassuflari tiyran-tiyran o‘y va qayg‘ularimu sabab o‘lur-o‘lmay qolmasligin seni va seni kibk chin qahramon va chin fidoyi sodiq milliyatparastlarning bu xil qurbonlari va bu xil qahramonona fidokorliklari tarix sahifasini ko‘z yoshlarin tomuzub turgan zotlarni qalbina ilhomi tiybiy hislari intibohona himmat va g‘ayratli qahramonona shijoat va jasoratlarda ta’sir etarmi qolmas, alarg‘a bu shahodatning yodgor va boisi iftixordur. Xususan ul sahoyif ichina darj o‘linmish binglab millat va vatan xodimlarining vaqtida sen va sen kibk vatan. qahramonlarining unvoni poytaxtinda oshajak va sening kabilar bila ham asir o‘luvigina millatparastliqlarina shahodat vera olur, xizmatlarin nazarina taqdim eda olur, bale, «Jon vermasa jonona qayda?!» muqaddas so‘zlari bu borinda. Birgina Midxatningda viyrug‘i jong‘a kelmish jonona bu kun milyunlarcha jonlarni tarki falak arvojida quyosh bo‘lub kurrai hayotini yoqturta! Midxat! Qimni xayolidan bir nafas yiroqdur? Ismingni xayoloti o‘lgach-da so‘ngak tufroqlarindan unutilmas. Ilohi, bu qahramonlaring avzinasina va sen kabilarni mangu firdavsa mehmon edan janobi haq jalla va Ali hazratlari maqrunlaringga «hioran jamilan» firoqingda qolonlaring sodiqona tilaklarina isol! Sening kabilarni nafsina shu qasdni tangridan ko‘z yumub edanlara har payg‘ambaring qavmina vermas balolari ato aylasun.
Yashasun mangu firdavs va saning kibi millat va vatan qurbonlari!
1917$kitap$, 217) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 19, $kitap$Yigitlar tovushi$kitap$, $kitap$Ko‘p uzoq emas, 1908 yillarda ham madrasada o‘qub yurgan vaqtimizda gazet-jurnallarni birovlar nomiga yozdurub olub, qo‘ltig‘imizga yoshurub, shul madrasaning qozon qo‘yadigan qorong‘u hujralarinda eshikni ichidan beklab, o‘shanda ham qo‘rqub-qo‘rqub o‘qur edik. Shunda gazetalarda totor qizlarining muallima va shoira va muharrirlari tarafindan turmush haqindag‘i har xil shirin va quvonchli maqola, feleton va she’rlarni o‘qub bo‘lganda, shu qorong‘u hujraning devoriga suyanub, soatlarcha bu haqiqiy ilm-maorifdan mahrum qolg‘an Turkistonimizning xotin-qizlari haqinda o‘ylanub-o‘ylanub kechurgan fojiona o‘sha hollarimni ko‘rgan inson bolasi meni jonsiz, muzeylarga qotirub qo‘yg‘on quruq bir haykaldan ajrata olmas edi. Albatta, u holda fikrimdan kechgan nimarsalarni bayon qiluv u tarafda tursun, bu oz muddat ichida amaliy suratda nihoyat tez va yaxshi bir usul bila amalga qo‘yulub keta boshlag‘onlig‘ini ko‘z bila ko‘rila boshladi. Gazetalarda «Xotin-qiz tovushi» sarlavhasi bilan Turkiston qizlari-da o‘zlarining huquqi nisvon va hayotlarining achchiq va shirinlig‘i to‘g‘risinda har bir maqola va she’rlar ko‘rila boshladi. Albatta, xalq uchun qayg‘urub yurgan, bir kamchilikni o‘zi hayot vaqtinda ko‘zi ila ko‘rgan kishining naqadar shodliqni yozub bitira olmasligi har kimni ma’naviyidur. Shuning uchun so‘zni har biridan tutub ola-bula qilub yozsam ham maqsaddan debochani ko‘payib ketuvin nazardagina tutub, boshqa so‘zni keyinga qoldurub, muddaoni yozarg‘a tutildim.
45-numer «Ishtirokiyun» sahifasinda «Xotin-qiz tovushi» sarlavhasi bila Qunduzxonim tarafindan bir maqola jozibona ko‘rildiki, bu maqola naqadar sodda va qisqa ko‘rilsa ham ma’no jihatidan zo‘r fikr va uzoq tasvirlarni xayol manzaralarinda javlon ettiradur.
Qunduzxonim[ning] shu maqolalari yana madaniy bir hayot uchun Turkiston turklarining qiz-yigitlari orasiga o‘quv qayg‘usindan boshqa bir qancha yordam ko‘rsatadurgan alarni bir-bir izoh qiluv uchun necha bob va necha fasllardan iborat bo‘lgan bir zo‘r kitoblarni yozub anglaturga ehtiyoj voqe o‘lur. Shuning uchun men bu yerda bir-ikki qisqaroq amaliy foydalarindan yozib o‘tuvni lozim topaman.
Qunduzxonimning bu yozg‘on maqolasiga ergashib, albatta, boshqa xonimlar ham o‘zlarining biror jihat bila olar tarafindan majburiy yoki asossiz paranji-chimmat xosiyati bilan maslak va ideyol, ilm va xayollariga qarshu biror johilning to‘riga tushub qoluvidan mumkin qadar ehtiyotlanub, mana shunday gazeta sahifalari munosabati ila (vaqtincha bo‘lsa kerak) istaganlariga yozishub chiqishurlar-da hayotlari har qanday fojialardan muhofaza o‘lur.
Ikkinchi tarafdan, Qunduzxonim aytganlaridak, «o‘zimizda yo‘q!» deb biror rus orzu ila deylik serfudra (upa) muxorkalarin sovuqlarda teatrxona va burchaklarinda qorin och, dir-dir qoltirab, poylab o‘ltiruv o‘rniga bunday bo‘sh vaqtlarni tahsili ilm va qiroatga sarf qilib, ana shunday puchmoqlardan o‘z g‘ayrat va ijtihodlari bilan tayyorlanub chiqqan qahramon turk qizlari bila uylanuvg‘a sa’y qilurlar.
Qunduzxonim, sizning bu maqolangizi man vaqti bila tabrik etib, bo‘lim-bo‘lim izohlar beruvga va’dalar beruvim ila barobarinda yuragimdagi bir muddaoni yozib o‘taman. Ota-ona taassufi va hukumat istibdodi, faqirlik, bir tarafin ochib aytganda, dangasalik bo‘lib, u qadar yuqori maktablarni tamom qilmag‘on bo‘lsa hamki, sizga o‘xshash sa’y va hayratlanub alifbosi orqasinda chala-pula o‘quv, yozuvni tonuv barobarinda zamona vajohi va tarbiyasiga muvofiq uncha-muncha ermak kitobchalarni ham yozub yuborganman.
Mana shuning uchun man ham o‘sha sizga o‘xshash bir ozgina o‘qig‘an xalqi uchun dardlikkina qiz o‘zimizning sharqlik turk naslindan chiqub qolar umidida hozirgacha yurgan edim. Mana bu sizni maqolangiz o‘sha mani kechalari uzun-uzun, shirin-shirin o‘ylagan umidlarimga yetqizdi. Shuning uchun man ham shu maqolani yozuv munosabati bila shunday bir xonimani tonuv va oni birla shirin hayot qiluv umidida edim. Albatta, ilgari mahallamizning dasturxonchisi Poshshoxonim vositasi bila ba’zi xotin-qizlarning oralarinda odatga kirmish bir xil pes rasmlarni ko‘zim ila ko‘rub (u vaqtda o‘n besh yoshlarda edim, xotunlar ba’zi erlardan qochmas edilar) xayolimda qolg‘onlarin «Sadoi Turkiston» gazetalariga maqola va she’r vositasi bila xalqqa anglatub o‘tgan edim. Endi xotin-qiz oralariga kirish mumkin bo‘lmaganga mana shunday o‘qishli oilalar vositasi bila yana ba’zi yoshurun sirlardan xabardor bo‘lub, ikkovimiz birlashub, bu haqda teatr risolalari yozsak hamda ikkovimiz birlashub, xotin-qizlar uchun alohida kechalar yasasak va xotin-qizlardan truppa (artist uyushmasi) yasab, xotin-qizlarni turmushlarin zehnlaydurgan pesalarni yozib, xotin-qizlarga maxsus sahnalar bo‘lguncha erlar sahnalarinda maxsus xotin-qizlarg‘a teatrlar bersak, hokazo, hokazo.
Mana shunday ulug‘ umid va buyuk xizmatlar umidinda bir til, bir dillik bir xonimga erishuv umidinda yozgan shu pala-partish maqolami shoyad qoriinlarim aybga sanamaslar. Anqoni qo‘lga yetushdiradirgan humo himoyoti ostidan ko‘chiradurgan ulug‘ qurolsolar, insonning samimiy himmat, haqiqiy ahdi ila bog‘ludur. Mana shu fikrimga qo‘shiladurgan biror qahramon turk qizining tovushini kutub qolaman.
«Ishtirokiyun» gazetasi, 1920 yil, 16 mart$kitap$, 451) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 20, $kitap$Uch karnakka bir puf!$kitap$, $kitap$Yigirmanchi yilda, bilmayman, qanday bir kuchga tayangan, shu Q. degan go‘rkov menim «Farg‘ona fojialarim» uchun chuqurgina bir go‘r kavlaganini «Turkiston» gazetasini …-numerina yozg‘on edi. Bugungacha eplab ko‘molmagan Q. tuyamijoz yana 375-«Turkiston»da qaytarub bir chaynadi. Bilmadim, shu to‘rt yil orasida hazm qilolmadimi yo janozadan to‘n tegmadimi? Bu bir.
Endi asarlar-da chaynab-chaynab bo‘lgandan keyin o‘yunchilar to‘dasiga ham bir tish boturub ko‘rdi. Muzofot qulog‘iga: «Bu truppaga bir tiyin berish harom», deb bir fatvo azonini ham qichqurub qo‘ydi. «Guftam amak» degan tojikdi maqolidan, loaqal o‘zi bilmasaydim so‘ragoni odam topulmaganidak. Haqiqatda shu kungi o‘ynagan artistlar muzofot truppasimidi yoki havaskor truppasimidi, — muzofot markazida turub, shuni bilmapti. Umas-bumas, «Murod az xatmi xudoi osh xo‘rdan», degandek, ish muzofot truppasi bo‘lsun-bo‘lmasun Hamzani «Farg‘ona fojiasi» o‘ynalgan edi. Shuni o‘zi zo‘r dastmoya durur. Endi …-numer «Farg‘ona»da muzofot qulog‘ig‘a avvalg‘i azon takbirini tushirdi. Chini bilan janoza marosimini endi yozsa kerak.
Ko‘nglingga o‘turmagan bir odamni asarini yoki o‘zini ko‘zda tutub, yangigina oyoqqa bosib kelib turgan bir tashkilotni ruhini tushuruv va muzofot bilan truppa orasiga arra soluv o‘z vijdoning qoshinda qanday?
Ikkinchi, avvalam bor bugungacha O‘zbekistonda vijdonan taqlidga majburlanuvdan boshqa sanoyi nafisa qurslarini biror sinfini bo‘lsa ham bitirub qochgan artist topiladimi? Xayr, bu ham tursin.
6 sentyabrdan berli tashkilot ishiga kirishgan edim. U qadar muzofot aqchasig‘a iching yonar ekan. Bugunga qadar uzun quloqdan «Chorgoh» mashq qilib yurmay, truppa tashkilotchisi bilan musohabada bo‘lub, muzofot bilan tashkilotlar orasindag‘i ahvol bilan tanishdingmi?
Uchinchi, loaqal uzun quloqdan bo‘lsayam ne uchun truppag‘a savzifurush, choyfurush, tag‘in allanimafurushlari kirub qoluvindan tashkilotchi bilan musohabaga senga majburiyat ko‘rinmadimi?
To‘rtinchi. «Qo‘pol tarjimalar», deganing to‘g‘rimi? Chunki meni sanchalik o‘rta ma’lumotimni yo‘qlig‘ig‘a ko‘ra avomparast qoluvim orqasindag‘i g‘arblilar adabiyotiga tarjimon bo‘la olmay qoldim, ya’ni Toshsoy… yo‘lida o‘sgan dehqon uchun qulog‘i eshutmagan, dengiz to‘lquni bilan tag‘in allanarsaga ketdi. Garchi chiroylik she’rlar yozishdan ojiz bo‘lg‘onim 6 yildur, qalamimni sindirdim, ammo Ozarbayjon pesalari nima sababdan o‘ynaluvi haqinda shoyadki o‘zingg‘a ma’lumdur. Bugun sanga o‘xshagan qalam xo‘jalarini o‘z qalami o‘zbek turmushinda yozg‘on pesalari bilan o‘z truppasini yashatmoq va tashkilot ichinda muhim odamlarni bo‘luvi lozimlig‘i haqinda muzofot qulog‘ig‘a qichqirmoq buyuk vazifasi emasmidiki, oni o‘rnig‘a hayit karnay chalursan.
1924$kitap$, 236) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hamza-sherlari', 'uz', 21, $kitap$Tarjimai hol$kitap$, $kitap$Otam Niyoz o‘g‘li 1836 yilda tug‘ilib, 16 yoshinda dehqonlig‘in tashlab, Buxoroga borib, eskicha xalq do‘qtiri bo‘lub qaytg‘andur. Shu yili Avvalda mening onamga uylanib, Ho‘qand kelib turg‘un bo‘lgandur. Mana men shul oiladan 1889 yilda tug‘ulib, otam o‘qimishli bo‘lsin uchun 1898 yilda o‘zbekcha, forschaga tom savodli bo‘lib, 1899 yildan 1906 yilg‘acha madrasada eski usul bilan dars o‘qishda davom etdim.
1907 yili, otam haj ketishi munosabati ilan, birga Qashqarg‘acha uzatish munosabatila sayohatga borib, birinchi martaba «Vaqt», «Boqchasaroy» gazetalarini o‘qishga shundan o‘rganib qaytdim. Shundan boshlab kundan-kun eski xurofotlarni, madrasa o‘qishlarini, xalq tirikchiligidag‘i o‘zgarishlarni, madaniyat, iqtisod degan masalalarni tekshirishga kira boshladim.
Madrasani tashlab, biror tomong‘a ketib o‘qush havasi menda naqadar kuchli bo‘lsa, otam shu zamonning eng faqir kishilaridan bo‘lg‘an uchun iqtisod meni shu qadar kuchsiz qiladur edi. Lekin musiqaviy lahn (ashula tuyg‘usi), she’r yozishga dardlanish tag‘in eskiroqdur.
1897, 1898 yillardan oila ichinda masnaviy, Hofiz, Bedil, Yusuf Ahmad kabi she’riy risolalarni ota, onalarg‘a o‘qub berishda o‘rnashgandurki, 1905 yil yapon muhobirasi uchun lahn yozilg‘an bir she’rim, 1899—1900 yillarda yozilg‘an she’riy yozishmalarim saqlanib keladur.
Axiyri 1908 yilda Namangan borib, 7—8 oy tahsil etganimdan so‘ng hozirgi maorif (Namanganda) rahbari Abdulla To‘qmullin bilan tasodif etib, undan yaxshi rahbarliklar oldim. Ul menim qo‘limda o‘z qalamim bilan yuz sahifadin ortig‘roq eski usuldag‘i she’riy yozishmalarimi ko‘rub, tarbiyag‘a kirishdi. Menim tashabbusim bilan shunda 16 kishilik qurs ochib, Hodi Maqsudiyning arabiy lisonindagi hisoblariga o‘xshash asaridan 3 oy davomda o‘rtachaga yaqin arabchadan, uchinchi sinfga boshqa fanlardan hozirlana oldim. Shul vaqtda otamg‘a yozg‘an arabcha maktublarim butunisicha saqlanib keladur. 1905 yil rabochiy inqilobini ham men shunda o‘rgandim. Qo‘l matbaasi bilan mayda risolacha, e’lonlar chiqarib turuvchi bir tatar yigiti bo‘lub, men har haftada bir-ikki uning bilan suhbat qiladur edim. Ul meni xiyli dardlag‘an bo‘lsa kerak, shul kundan boshlab, eski podsholar turmushidan bir «Haqiqat kimda?» ismli havosiz operalik roman yozg‘an edim, o‘g‘urlatdim, bugunki, topilmaydir. Bundan buyong‘i she’rlarim milliy va inqilobiy tuslarin ola boshladi.
1909 yilda Buxorog‘a Ikromcha domlada arabchani tamomlash uchun bordim, lekin mumkin bo‘lmadi. Chunki buxoroliklar bilan shialar janjali bo‘lub, Kogon matbaasida qochib bir oy ishlab, Toshkand keldim. Shu kundan boshlab milliy anjumanlarg‘a qatnasha boshladim.
1910 yilda Qashqar darvoza mahallasida birinchi marta usul savtiya maktabi ochdim. Shu kundan muallimlikka kirishdim. 1911 yilda Ho‘qandda ochib, bir yil davom etgandan keyin, 50 so‘m aqcha to‘plab, Afg‘oniston, Hinduston, Makka, Madina, Shom, Beyrut bilan sayohat qilib, Stambulg‘a o‘qishg‘a kelgan bo‘lsam ham, o‘zim biletsiz qochib borg‘an uchun, otam hamda bir rus qizidin uylang‘an oilam yuborgan ochulik xatlaridan qo‘rqub, qaytdim.
1914 yillarning oxirlarinda hozirgi «Farg‘ona» gazetasining muharriri o‘rtoq Oxundiylarning g‘ayrati bilan Marg‘ilonda maktab ochdim. Sakkizinchi oyg‘acha bormay, Andreev ismindag‘i Skobel maorif rahbari tomonidan majburiy yopildi. Bunga sabab Marg‘ilonda avvaldin davom etib turgan maktab hamda tuzemniy — rus maktabi muallimi Qudratilla qorining Andreevga berib turgan axboridir. Undan yana Ho‘qand kelib, bir qancha o‘zimga yaqin kishilar to‘plab, ularning yordami bilan yo‘qsul bolalar uchun pulsiz o‘qutush maktabi ochdim. 20—30 keyin 15—16 kishi bir oygina yordam berdilar; o‘zim 4 oycha davom ettirgandan keyin, uyaz nachalnigi (Medinskiy) tomonidan tintuv bo‘lub, yopildi. Lekin hech bir qanday qog‘ozlarim qo‘liga tushmag‘an uchun qamalmay qutuldim. Hozirda ham shul iona varaqlar imzolar bilan saqlanadur. Undan so‘ng kechki qurs davom ettirub yurub, 1915 yilda yana majlis chaqirib, kitobxona, qiroatxona kabi masalalarni hal qilib, «G‘ayrat» isminda kitobxona ochdirdim. Bundin maqsad bugungacha yozilg‘an asarlarimi ba’zilarin o‘z sarmoyam bilan bosdirg‘an bo‘lsam ham, ular maydaroq bo‘lub, boshqalarin shul kitobxona ismindin bosdirish edi. Lekin kitobxonamiz ochilg‘andan so‘ng, 1910 yildan beri menim majlis va maktablarimg‘a butun kuchi bilan qarshi kelib turg‘an boyvachcha unsurlar kirib qolib, asarlarim uyonda tursin, o‘zimni ham surub chiqardilar. Hozirda materialim bilan birga biluvchi hayot kishilar hammalari deyarlik bordur.
1917 yilg‘acha asarlarimni bosdirish, asar yozish, gazetaga maqola yozish, loshmon voqealari haqida turli majlislar qilish bilan davom etdim.

***
1917 yil fevral inqilobi kirgandan keyin turli tashkilotlarda xizmat qilib yurib kelganman. «Kengash» isminda jurnal chiqardim. «Kengash»ning 2-nomerig‘a yoziladurgan ba’zi maqolalarimning boylar, ulamolar shaxsiga doir bo‘lg‘ang‘a boyvachcha unsurlar qarshi turub, meni chiqardilar. Undan so‘ng o‘zim alohida tashkilot ochib, «Hurriyat» jurnali chiqardim. Bu ham shunday qarshulik orqasinda 5-nomeridayoq mendan oldilar. Undan so‘ng, potrebitel ochdik. Undan ham maqsad kambag‘allarni to‘plash edi. U ham qo‘ldan ko‘chdi. Undan Sho‘roi islomning ozuqa sho‘basiga kirib olib, Ittihod ta’min jamiyati tashkil etdik.
Bir yoqda 1917 yilning 28 mayida Qalandarxonada 400 ga yaqin rabochiylarni to‘plab, zo‘r namoyish qilib, rabochiy, mehnatkashlar jamiyati tashkil qildik. Axiyri bunga ham boyvachcha unsurlar kirib, buni ham bulg‘ashtirdilar. Bugungacha davom etmoqda bo‘lg‘an «to‘rtinchi»lik unvonining bosh muassislari shul tashkilotdir. Hozirda menda da’vatnomalari saqlanadur. Undan so‘ng, maqsadim bo‘lmag‘ach, Turkiston ketdim.
Turkistonda Qalmikov degan bir zavod rabochiysi bilan o‘zimi ovundirib, soat kutadur edim. Oz o‘tmay, Oktyabr inqilobi boshlandi.
1918 yil Ho‘qandda muallimlikda davom etdim. Undan Skobelga yuborildim. Skobelda nahori maktabda davom etdim …lekin undan chiqib, Skobeldagi madaniy-maorif tashkilotig‘a kirib, muzika to‘dasining yonida teatr to‘dasi tuzdim. Shu kundan boshlab Sayyoriy truppa ishig‘a aylanib, bir tomonda, rejissorlik, artistlik, suflyorlik, ikkinchi tomondan, muallimlik, tashviqotchilik, muharrirlik bilan Qizil arvot frontig‘acha borib, 1920 yilg‘acha harbiy tashviqot-targ‘ibot bo‘limlari qaramog‘inda xizmatlar etib keldim.
1920 yilda yana Ho‘qand kelib, firqaga kirib, yana maorif qaramog‘inda internat mudirligi, muallimlik, rejissorlik bilan davom etib, Farg‘ona frontlarida xizmat etdim.
1921 yilda bosmachilar haqlarida yozilg‘an asarlarim, havolarim, she’r, maqolalarim haqinda chidamay ochiq hujumga tiklanganlarin bilib, Farg‘ona obkomi (orqali) Buxoro va Xorazmga sanoyi nafisa materiallari to‘plamoq uchun komandirovka qilindim.
Buxoroda maorif, harbiy agitprop qo‘lida truppa tashkil qilib, Buxoro mahkamalarida 1921 yil oxirig‘acha xizmat qildim. Sentyabrda tif bilan og‘rib, Toshkand kelib, noyabrda Xorazm ketdim.
Xorazmda profsoyuzning madaniy-maorif sho‘basida 1922 yilg‘acha xizmat qilib, undan maorifg‘a olinib, teatr ishlariga, agitpropga o‘tib, xizmat qildim. Undan o‘z xohishimcha o‘zbek adabiyotidan foydalanish uchun Xo‘jayli viloyatig‘a komandirovka bo‘ldim.
Xo‘jaylida 1924 yilning iyul oylarig‘acha qozoq internatida davom etib, 1924 yil iyulda Farg‘ona obkomi ham oblispolkomi tomonidan yuborilg‘an telegram va kishilar bilan Farg‘ona obkom ham oblispolkom ixtiyoriga qaytdim.
1924 yil sentyabridan Farg‘ona maorif qo‘mitasi qaramog‘indagi ong-bilim sho‘ba muovini tayin bo‘lub, bir tomondan, Farg‘ona sayyor truppasi tashkil etdim.
1925 yil sentyabriga qadar otpuska olg‘an so‘ng (1912 yildan 1925 yilgacha olgan istirohatim shul), markaz maorif vakolatiga borib, ishdan charchag‘anim hamda tabiatimdagi kompozitorlikni o‘sdirish hamda bugunga qadar yig‘ilg‘an materiallarni yo‘qolg‘andan qolg‘anlarin radlash hamda o‘zimning asarlarimni to‘plash xususinda arizalar berib, o‘zimni bo‘shatdim.
1925 yil 10 avgust oyinda bo‘shalgandan beri Farg‘ona tumanining Avval qishlog‘ida mahallaga rahbarlik, qizil choyxona, ko‘pruk, mana shunga o‘xshash qishloq xo‘jaligi ro‘zg‘ori, madaniy, siyosiy onglarig‘a taallug‘i bo‘lgan xizmatda davom etib kelmoqdaman.
Qishloqda turushdan maqsadim: qishloq ro‘zg‘ori, tabiat boyligi bilan tanishuv bilan birlikda qishloq turmushidan sahnalarga pesa hozirlamoqdir.
Mana, menim hozirgi qisqa mufassal tarjimai holim. Kengroq tarjimai holim haqinda ba’zi jurnallardan maktub orqali so‘ramoqdadurlar. Ba’zilarin jurnaldan ko‘rish mumkin bo‘lg‘andek, yaqinlarda o‘rtachagina bu haqda o‘zim bir roman yozmoq o‘yindadurman.
1926$kitap$, 747) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- padarkush (4 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('padarkush', $kitap$Mahmudxo‘ja Behbudiy$kitap$, array['tiyatro', 'klasik']::text[], '#3A2626', '#F4E6E2', null, $kitap${"uz": "O‘zbek adabiyotidagi birinchi drama (1911): o‘qimagan boy o‘g‘li Toshmurodning yomon yo‘lga kirib, o‘z otasini o‘ldirishi haqidagi ibratli fojia. Jadidchilikning mashhur asari.", "tr": "Özbek edebiyatının ilk tiyatro eseri (1911): okumamış zengin oğlu Taşmurat'ın kötü yola düşüp babasını öldürmesini anlatan ibretlik trajedi. Cedit hareketinin ünlü eseri: Babakatil.", "en": "The first Uzbek play (1911): the cautionary tragedy of Toshmurod, an uneducated rich man's son who falls in with bad company and kills his own father. A landmark of the Jadid movement."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('padarkush', 'uz', $kitap$Padarkush$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'padarkush' and lang = 'uz' and idx >= 4;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('padarkush', 'uz', 0, $kitap$Muqaddima: qatnashuvchilar$kitap$, $kitap$yoxud o‘qimagan bolaning holi

(Turkiston maishatidan olingan ibratnoma)

3 parda 4 manzarali, milliy birinchi fojia

QATNAShUVChILAR

B o y — 50 yashar.
T o sh m u r o d — boyning o‘g‘li, 15—17 yashar.
D o m u l l o — yangi fikrlik bir mulla, 30—40 yashar.
Z i yo l i — (ovro‘po libosida), o‘ruscha o‘qug‘on, millatchi musulmon.
X a y r u l l o — boyning mirza va mahrami, 18—20 yashar.
T a n g r i q u l — boyning qotili.
D a v l a t ila N o r (bo‘z bolalar) — kissalariga 4 so‘m qadar mayda kerak.
L i z a — rus xotini, qabiha shaklinda.
A r t u n — armani mayxonachi.
P r i s t u f — 2 politseyskiy, 2 qorovul, boyning 3 nafar erkak hamsoyasi.
B o y b u ch ch a — boyning xotini, 35—40 yashar.

KERAK NIMARSALAR

Bir la’li shiravor, non, dasturxon, choynak, piyola, chilim.
Mehmonxonaga keraklik gilam, ko‘rpa, yostiq.
Boyni(ng) yotoq asbobi va karavot.
Bir kaltak.
O‘n shisha suv va kivas.
Besh-olti istakon.
Bir sanduq.
Bir hamyon ichida pulg‘a o‘xshag‘an nimarsa.
Bir katta pichoq.
Bir tapponcha.
Sanduqni ochaturg‘on temur asbob.
Mukammal pristuf libosi.
2 politseyskiy mukammal libosi.
2 qorovul kaltagi.
1 hushtak.
1 shohsaqa.
1 kanob.
1 qo‘l kishani.$kitap$, 101) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('padarkush', 'uz', 1, $kitap$Birinchi parda$kitap$, $kitap$Boy mehmonxonada o‘tirar, Xayrullo ila domulla kirar:

— Assalomu alaykum.
BOY. Vaalaykum assalom, marhamat qilsinlar (turib muloqot qilub, domullaga joy ko‘rsatib, o‘ltirur).
DOMULLA. Boy davlatini Ollohi taolo mundan ham ziyoda qilg‘ay (fotiha qilur).
BOY. Nafas(lari)i muborak, inshoolloh, durlari qabuldir.
DOMULLA. Balli, jum’a oqshomi duoni qabul vaqtidir.
BOY. Xush keldilar, taqsir.
DOMULLA. Salomat, salomat (qo‘lini ko‘ksiga qilib).
BOY. Xayrullo! Choy va la’li keltur.
XAYRULLO. Xo‘sh! (Choy va la’li keltirar, choy suzar, alar tanavvul aylar, Toshmurod kirar, salomsiz, beadabona).
TOShMUROD. Ota, tomoshag‘a boraman, pul bering.
BOY. O‘g‘lim, kim ila borasan?
TOShMUROD. Tursun akam ila.
BOY (kissasidan pul berib). Albatta, vaqtli kelinglar va yomon yerlarga bormanglar.
TOShMUROD. Xayr, xayr, hov ko‘p gapura(r)siz-da (chiqib ketar. Domulla boy va Toshmurodg‘a badbinona boqib, boshini solar).
BOY. So‘zlashib o‘lturing, taqsir.
DOMULLA. Xo‘b, xo‘b, boyvachcha katta bo‘lubdur, Xudo umr bersin, usuli jadida maktabigami o‘qiydur, yoinki eski maktabga?
BOY. Ikkisiga ham bormaydur.
DOMULLA. O‘z hovlingizda o‘qutaturg‘onsiz?
BOY. Yo‘q, yo‘q. Men o‘g‘lumni o‘qutmoqg‘a o‘ylaganim yo‘q.
DOMULLA. Ajoyib, sabab nedurki, o‘qutmaysuz? Vaholanki, o‘qumoq qarz va ilm sababi izzati dunyo va sharofati oxiratdur.
BOY. Mani xayolimg‘a dunyoning sababi, izzati — boylik. Oxiratga bo‘lsa, Xudoning qilgan taqdiri bo‘lur. Chunonchi, biz ko‘ramizki, odamlar boyni mullodan ziyoda izzat qiladurlar. Xususan, mana, banklar ko‘paydi. Katta boylar chilen bo‘lub, har kim chilenlarni izzat qilur, hatto, ishi tushaturg‘onlar chilen molini qimmat olur, azbaski, chilen iltifotiga olmagan odamlarga banklar pul bermaydurki, so‘ngra muomiladorlar sinib, mayda-mayda bo‘lur, bildingizmi?
DOMULLA. Bu so‘zlaringiz hozirgi zamonaga ma’qul, lekin chilen va boylarni izzatlari vaqtincha va xalqni ko‘zi ochilgunchadir. Holbuki, alarni ishi tushganlar izzat qilur, mulloni bo‘lsa, barcha xalq izzat qilur, ya’ni mulloni ilmi izzat qilinadur.
BOY. Bizni ham boyligimiz izzat qilinadur, hatto, musulmonlar nari tursun, o‘rus va armanlar-da izzat qilur.
DOMULLA. Izzatni nari qo‘yduk, agarda o‘g‘lingizni o‘qutsangiz, daftaringizni yozar, namozingizni va musulmonchiligini yaxshi bilur va ham sizga savob bo‘lur.
BOY. Mirzalik oson, mana, Xayrulloga oyinda yetti so‘m beraman, kunduzlari mirzalik va oqshomlari mehmonxona ishini qilar va hatto, uyqum kelguncha xodimlik qilar, kitob ham o‘qub berar.
DOMULLA. Shariat ilmi va zaruriyati diniyani bilmoq uchun boyvachchani o‘qutmoq, albatta, sizg‘a lozimdir.
BOY. Shariat ilmini o‘qitmoqni lozim bilmayman, chunki ani mufti yo imom va muazzin qilmoqchi emasman, azbaski davlatim anga yetar.
DOMULLA. Zarurati diniyaga ne dersiz?
BOY. Men o‘zim besh vaqt namozni keraklik duolari ila bilurman. O‘zim o‘rgaturman.
DOMULLA. Xat va savodga ne dersiz? Holbuki, savodi yo‘q odam hech nimaga yaramaydur.
BOY. Bu fikringiz g‘alat, chunki mani savodim yo‘q, bovujud, bu shahrimizning katta boylaridandurman va har ishni bilurman.
DOMULLA. Siz ilgari zamonda bir navi ila boy bo‘lubsiz, ammo endi boy bo‘lmoq nari tursun, faqat ro‘zg‘or o‘tkarmoq uchun (ham) ilm kerak. Ko‘ramizki, yigirma-o‘ttiz yildan beri barcha savdo ishlari armani, yahudiy va boshqa ajnabiylar qo‘lig‘a o‘tdi, muni sababi bizlarning o‘qumag‘onimizdur. O‘qumagan boyvachchalarni ko‘ramizki, ota molini barbod etar va oxiri xor va zor bo‘lur, binobarin, o‘g‘lungizni o‘qutmoqni sizga taklif qilurman.
BOY. Ay, domullo! Siz manga tahqiqchimi? O‘g‘ul maniki, davlat maniki, sizga nima? O‘quganni biri siz, yemoqg‘a noningiz yo‘q, bu holingiz ila manga nasihat qilursiz. Xayrullo! Mehmonxonani qulfla, uyqum keldi (Xayrullo la’li va asboblarni jamlab, muntazir turar).
DOMULLA (odamlarga qarab). O‘qumoq va mulla bo‘lmoq uchun pul kerak, badavlatlarimizni holi bul, bas, bu ketish ila nauzambilloh, dunyo va oxiratga rasvo bo‘lurmiz, o‘qumoq barcha musulmonga, erkak va yo xotin bo‘lsun, farz edi. U qayda qoldi? Oh, voy bizni holimizga! (Boyga qarab). Boy, man sizga amri ma’ruf etdim va menga shariat bo‘yicha lozim bo‘lgan ishni bo‘ynumdan soqit qildim. Inshoolloh, mo‘ylab chiqarib, alifni tayoq demayturgan o‘g‘lungiz holini ko‘rarmiz va o‘qutmaganingiz uchun gunohkor bo‘lursiz (domulla nos chekar).
BOY. Ay, domullo! Manga nasihatchi keragi yo‘q, bezor qildingiz, (odamlarga qarab) ishimdan, uyqumdan bu odam mani qoldirdi. Xayrullo, mehmonxonani qulfla (domulla arazlab chiqib ketar, boyni dimog‘i kuyib o‘lturar. Ziyoli musulmon kirar, palto va asosini mixga qo‘yar, boy ola-ola qarar, xushlamas).
ZIYoLI. Assalomu alaykum.
BOY (karaxtlik ila). Vaalaykum assalom, Xayrullo, kursi keltur. Bu kishi yerga o‘lturolmaydur (kelturar, ziyoli o‘lturub, papirus chekar).
ZIYoLI. Janob boy, sizni kayfsiz ko‘raman, mumkinmi sababini bilsam?
BOY. Bir mullo kelib edi, o‘g‘lingni o‘qutmaysan deb juda jonimni oldi, quvlagandek qilib zo‘rg‘a qutuldim, faqat mushtlashmadik.
ZIYoLI. Ah-ha, qiziq va interesniy hodisa emish (odamlarga qarab), bu shaharda boylarga amri ma’ruf qilaturg‘on mulla bor ekan, Xudoga shukur. Ul janobi haqqoniy domullani topib, ziyorat qilmoq kerak. Boy afandi, sizga malol kelmasun, ushbu to‘g‘ridan men ham sizga qachonlardir bir necha so‘z aytmoqchi edim. Va ammo soati ushbu daqiqaga mavquf ekan, endi sizdan iltimos qilamanki, bir necha daqiqa menga quloq bersangizki, ilm nafi to‘g‘risida so‘zlayin.
BOY (ola-ola qarab). Endi bildim, siz ham o‘g‘lungni o‘qut deb mani qisar ekansiz (odamlarga qarab), bugun chap yonim ila turganman, o‘ylamagan ishlar oldimdan chiqar, mazmuni — qordan qutulib, yomg‘urga uchraymiz. Xayrullo! Chilim keltur! (Tarafayn sukut, chilim kelar. Boy chekar, yo‘talar).
BOY. Xayrullo!
XAYRULLO. Labbay, taqsir!
BOY. Joyimni tashla, uyqum keldi (homuza tortar), ertaga ish ko‘p, vaqtlik yotmoq kerak (yana homuza).
XAYRULLO. Xo‘sh, hozir.
ZIYoLI (jiddiyat ila). Boy afandi! Men sizga dedimki, millatga keraklik ilmlar to‘g‘risida so‘zlamoqchiman, ammo siz meni(ng) so‘zimii eshitmoqg‘a xohlamayturg‘ong‘a o‘xshaysiz. Ikkinchi daf’a aytamanki, quloq bering va bu so‘zlar sizni(ng) va millatni(ng) naf’idur.
BOY. So‘zingizni jabr va zo‘r ila eshittirasizmi? Va yo meni azob bermakkami keldingiz?
ZIYoLI. Yo‘q, men asli boshqa ish uchun kelib edim va lekin ilm bahsining ustidan chiqib qoldim. Ushbu sababli muddaoni tabdil qilib, ilm to‘g‘risidan sizga bayon qilmoqni qasd etdim. Shoyadki, janobingizdek boylar millat bolalarini o‘qutmoqg‘a sa’y qilsalar.
BOY (xalqqa qarab). Koshki, domullo hikoyalari yetmasa edi. Xo‘b, modomiki qo‘ymaysiz, ertaroq so‘ylab tamom qiling, uyqum kelgan (homuza tortadi), odamlar bolasini o‘qut, deydur-a.
ZIYoLI. Hozir yangi va boshqa bir zamondir. Bu zamonga ilm va hunarsiz xalqni boyligi, yeri va asbobi kundan-kun qo‘lidan qetgandek, axloq va obro‘yi ham qo‘ldan chiqar, hatto, dini ham zaif bo‘lur. Buning uchun biz musulmonlarni o‘qutmoqg‘a sa’y qilmog‘imiz lozimdur, vaholanki, dini sharifimiz har nav naflik ilm o‘qumoqni beshikdan mozorigacha bizlarga farz qilgandir. Bu hukm — hukmi shariatdir. Biz musulmonlarga, alalxusus, bu zamonda ikki sinf ulamo kerakdur: biri olimi diniy; digari olimi zamoniy. Olimi diniy: imom, xatib, mudarris, muallim, qozi, mufti bo‘lub, xaloyiqni diniy va axloqiy va ruhoniy ishlarini boshqarar, bu sinfga kiraturg‘on talabalar, avvalo, Turkistonda va Buxoroda ilmiy, diniy va arabiy va bir oz ruscha o‘qub, so‘ngra Makka, Madina, Misr va Istanbulga borib, ulumi diniyani xatm qilsalar kerak, yoki komil mullo bo‘lsunlar (boy mudraydur). Angladingizmi boy?
BOY (boshini ko‘tarib). Ha, ha, aytabering, qulog‘im sizga.
ZIYoLI. Olimi zamoniy bo‘lmoq uchun bolalarni, avvalo, musulmoniy xat va savodini chiqarub, zaruriyati diniya va o‘z millatimiz tilini bilaturg‘ondan so‘ngra hukumatimizni(ng) nizomli maktablariga bermoq kerakdur, ya’ni gimnaziya va shahar maktablarini o‘qub tamom qilg‘onlaridan so‘ng, Peterburg, Maskov dorilfununlariga yuborib, dokturlik, zakunchilik, injenerlik, sudyalik, ilmi san’at, ilmi iqtisod, ilmi hikmat, muallimlik va boshqa ilmlarni o‘qutmoq lozimdir. Rusiya vatanina va davlatina bilfe’l sherik bo‘lmoq kerakdir va davlat mansablariga kirmoq lozim. Toki maishati ehtiyoji zamonamiz to‘g‘risida vatan va millati islomga xizmat qilinsa va ham davlati Rusiya podshohlik mansablariga kirib, musulmonlarga naf yetkurulsa va ham davlati Rusiyaga sherik bo‘lunsa, hattoki, shul tariqa o‘qugan musulmon bolalarini Farangiston, Amerika va Istanbul dorilfununlariga tarbiya uchun yubormoq kerakdur. Hazrat payg‘ambarimiz: ilm Xitoyga ham bo‘lsa, talab qilingiz, demadilarmi? (Boy uyquda). Bul ishlar bo‘lmas, magar pul ila, sizdek katta boylarni himmati ila, chunonchi, Qafkaz, Orenburg va Qozon musulmonlarini boy va ahli g‘ayrati ilm yo‘liga ko‘p pullar sarf etarlar va kambag‘al bolalarini o‘qutdirarlar (boyga qarab), albatta so‘zlarimga tushungansiz, janobi boy. Boy bova, hoy!
BOY (mudraydi, bosh ko‘tarib, esnab). Ha, ha…
ZIYoLI: Al-on biz Turkiston xalqiga bir yomon odat borki, bir kishi ruscha o‘qub, podshohlik ishiga kirib, rasmiy formasida yursa, masxara qiladurlar, agar izvoshchilik va yo qora mehnatkash bo‘lub, ovro‘palilarni eski libosini kiysa va yo o‘yinchilarning libosini kiysa, hech kim bir nima demaydirki, bu kamoli nodonlik va dunyodan xabarsizlikdir. Shunday emasmi, boy amaki.
BOY (o‘lturish yeridan bir tarafga og‘ib yotib). Xur, xur, xurra, xurra, xurra…
ZIYoLI. Ilohi xudoyo! Ummati islomiyaga, xususan, biz Turkistonliklarga rahming kelsun!.. (ro‘moli ila ko‘z yoshini artib, chiqib ketar ).

Parda inar$kitap$, 832) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('padarkush', 'uz', 2, $kitap$Ikkinchi parda$kitap$, $kitap$Pivaxona manzarasi: boyvachcha ila uch nafar o‘lturarlar.

TANGRIQUL. Bu oqshom, bilmayman, nima uchun ichkilik meni tishlamaydur: Namozi digardan beri bir dyujina shishani bo‘shatdim. Dayusni pivosi qulog‘imni qizitmadi. To‘ldir, ichaylik (Nor qadahlarni to‘ldirar).
HAMMASI. Toshmurod boyvachchani salomatligiga ura! Ura! Ura! (icharlar).
DAVLAT. Jo‘ralar. Manuvni ichdim, endi yodimga Lizajon tushdi. O, Lizajon!
HAMMASI. Oh, Lizajon, voh, Lizajon, qaydasan?
NOR. Zolim falak firoqig‘a kuydirdi mani; billohki, kelmasa, bo‘miydi.
DAVLAT. Bu dodu bedod ila hech nima bo‘lmas. Xo‘jayinni chaqirarmiz, otam o‘ldi bazmi qilarmiz.
NOR. Qo‘lingni ber, ey, nomard, topding (qo‘lini siqar). Bo‘ldi.
DAVLAT. Ey, to‘taburut Tangriqul. Daming chiqmaydur. Shuncha odam so‘zini o‘g‘irlab o‘lturasan. Erga navbat, sherga navbat. Gap berib o‘ltur. Yo bu odamlarni pisand qilmaysanmi? Bizlarni ham yonimizga besh tangalik aqchamiz bor. Jo‘ra! Bu mastlik rostlikdir. Qovog‘ingni ochib o‘ltur.
TANGRIQUL. Jo‘ralar. Sizlardan yashiraturg‘on so‘zimiz yo‘q. To‘g‘risini desam, manuni ichdim, qulog‘im qizig‘an, sen Liza deding, endi o‘zim shunda bo‘lsam-da, hushim Lizaga, to Lizani kelturmasang, mani gapirturolmaysan. Ammo gap kelturganingga, Davlat zo‘r!
DAVLAT. G‘am yema, muddaong Liza bo‘lsa, shul zamon yoningga ko‘rarsan, kelmasami? Boshini olarman.
NOR. Boyvachcha! Barishnaga tobingiz bormi?
TOShMUROD. Mayli, odam yuboringlar, bazm qilsun.
TANGRIQUL. Gap, gap ila vaqtni o‘tkararsizlar, buyuraturg‘on bo‘lsanglar, buyuringlar, ertaroq kelsun, kayf qilayluk (Davlat qo‘ng‘iroq chalar. Artun armani mayxonachi kirar).
ARTUN. Nima deysan?
DAVLAT. Lizaga birovni yubor, kelsun.
ARTUN. Bunda?
DAVLAT. Ha, munda kelturmasdan mozorgami keturarding?
ARTUN. Izvinit surushdim-da.
DAVLAT. Bo‘l. Bo‘l. Birovni yubor.
ARTUN. Bah, ne vor, bilursin, Liza banga demishki, o‘n besh manatsiz banga kishi ko‘ndarma. Ha, o‘n besh manat-da va faytun pulini-da ver, geyin Nikolayi ko‘ndarayum. Liza o‘lmasa, boshqasini getirsin, kayfing nechik?
DAVLAT. Avval kelturub, so‘ngra pulni olsang bo‘lmasmi?
ARTUN. Davlat zo‘r! Ban sana demishimki, Liza aqcha olmayincha gelmaz, bana ne? Sen o‘zing bilirsanki, u gavur qizi, banim degil.
TANGRIQUL. Artun. Bir oz to‘xta, pul beramiz.
ARTUN. Bosh ustina, hoziram (chiqar. Jo‘ralari kayflari uchub, sukut etarlar).
DAVLAT. Suz, ichaylik! (Nor suzib quyar.)
TANGRIQUL. Pulni peshaki talab qilgani ishni belini sindurdi.
DAVLAT. Ish aksiga olsa, shunday bo‘lur. Pullaring bormi? Hammalaring chiqaring (hammasi chiqaradi, Davlat sanar, besh so‘m yetmas). Bu minan hech nima bo‘lmas. Bir ilojini topmoq kerak.
NOR. (tama’girlik ila). Ey, boyvachcha, bizlar-ku, kambag‘al. Sizga nima, kissangizdan pul chiqmaydur? Ana boybachchaning holi (qo‘li ila ko‘rsatur).
DAVLAT. Parvo qilma. Nor. Men bir nimarsa o‘yladim, agar boyvachcha ko‘nsa.
TANGRIQUL. Nima ekan? Nima?
DAVLAT. To‘xta, nima ekanligini bilarsan. Avval boyvachchani(ng) salomatligiga ichaylik (Tangriqul suzar, icharlar boyvachchaning salomatligiga).
DAVLAT. Boybachcha. Bu kechadek chahorshanba sayri oyda-yilda bir bo‘lur va (yo) yo‘q, bir kecha ming kecha bo‘lmas, agar qabul qilsangiz, Tangriqulni sizga qo‘sharman. Birga borib, otangizni sandug‘ini ko‘rsatursiz. Boshqa ishni Tangriqul bajaradur.
TOShMUROD. Tangriqul aka, borasizmi?
TANGRIQUL. Ulfatlar buyursa, u dunyoga boraman. U-ku sizning hovlingiz.
DAVLAT. Sen nima dersan, Nor?
NOR. Men ham ko‘pni biri, bor desang, borarman.
DAVLAT. Yo‘q, ikkov bas. Ko‘rganlar badgumon bo‘lmasin. Bukunni ertasi bor.
NOR. Boybachcha! Otangiz sandig‘ini joyini bilasizmi?
TOShMUROD. Otamning yotaturg‘on uyinda.
DAVLAT. Yotaturg‘on uyni necha eshigi bor?
TOShMUROD. Uch.
DAVLAT. Qaysi eshikdan kirasizlar?
TOShMUROD. Eshikning biri onamning uyindan ochilur, men kirib, hovli tarafidagi eshikni ocharman, so‘ngra Tangriqul akam kirar.
DAVLAT. Barakalla! Ilgari ham o‘g‘irlik qilganga o‘xshaysiz. Nor! To‘ldur, ichaylik! (Nor to‘ldurar, icharlar. Tangriqul va Toshmurodga qarab) Endi boradurgansizlar?
TANGRIQUL. Albatta. Bormay nima bo‘lubdur (Davlat to‘pponchasini boyvachchaga berar. Nor etik sog‘idan pichoqni olib, Tangriqulga berar. Alar ehtiyot qilib turarlar).
DAVLAT. (ikkisiga qarab). Yo‘l bo‘lsin, botirlar?
TANGRIQUL. Olgani (Davlat Tangriqulni bir chetga olib, ishorat va xufiya ma’lumot va amr berar).
NOR. Omin, olloh… (Hammasi) Ollohu akbar. (Davlat fotiha berar).

Parda inar$kitap$, 383) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('padarkush', 'uz', 3, $kitap$Uchinchi parda$kitap$, $kitap$Odat bo‘yicha boy yotar karavot ustiga uyquda, uyni bir tarafiga sanduq. Toshmurod bir eshikdan ohistalik ila kirar, bu taraf, u tarafga qarab, boshqa bir eshikni ochar va bir chetga turar. Tangriqul kirar, qo‘lida kalid va temir asbob, beliga pichoq, sandiq tarafiga borib, kalid solar, sandiq ochilmas. Toshmurodga qaraydur. Ishorat ila maslahat so‘raydur. Toshmurod sanduqni temir asbob ila sindirmoqg‘a amr berar. Tangriqul temir asbob ila sanduqni sindirar. Sanduqni ovozi ila boy uyg‘onur. Boy cho‘chib turar, kaltakni olib, voy, voy deb Tangriqulga yugurar. Toshmurod kaltakni kelib ushlar. Tangriqul pichoq ila boyni qo‘ltig‘iga urar.

BOY (taraqlab yiqilar). Voh, jonim (jon uzar tipirlar, xirillar. Tangriqul sandiqdan tanga xaltasini ko‘tarar, pichoq va temir asbobni o‘ziga berkitar, tashqaridan bir necha odam tovushi eshitilur).
ODAMLAR. Nima gap, birov dod dedi? (Bir necha erkak ila boy xotuni kirarlar, Tangriqul ila Toshmurodni ko‘rarlar).
TANGRIQUL. Toshmurod, ot! (Toshmurod havoga to‘pponcha otar va hozir kishilarga siloh ko‘rsatib qocharlar).
BOYVUChChA. Voy, zolim dastidan! Bu qanday kun edi, voy dod! (Chapak chalar, boy ustiga o‘zini tashlar, yuz va sochini yular). He, juvonmarg Toshmurod! Qon qus! Qoshki chechakda ketsayding! Voy, padarkush! Toshmurod! Voy, dod-ey!
DOMULLA (kirar). Onajon, sizga sabrdan boshqa chora yo‘q. Bu badbaxtlik va musibatga sabab jaholat va nodonlikdir, bema’nilik va tarbiyasizlikdir. Uyingizni nodonlik buzdi. O‘g‘lingizni beilmlik Sibirga yuboradi. Joningizdan aziz farzandingizni tarbiyasizlik balosi sizdan umri ayritadur. Bolangizni otasi tarbiya etmadi, o‘qutmadi. Oxiri baloga uchradi, yomon rafiqlar yo‘ldan chiqardilarki, qurboni jaholat bo‘ldingiz.
BOYVUChChA (to‘lg‘onib). Oy, voy-voy bolam! Voy boyim, oh, voy u-u-u!
DOMULLA. Boyingiz-da nasihatga quloq solmadi va oxiri ushbu yomon hodisa paydo bo‘ldi. Endy sizga, ochig‘i, sabrdan boshqa iloj yo‘qdir, onajon. Olloh sizga sabr bersun.
BOYVUChChA (kamoli betoqatlik ilan oh-vovaylo etar). Dod, voy bolam! Voy boyim! Ikkisidan ham ayrildim, erimni mozorga, bolamni Sibirga yuborarlar! Voy, voy, voy u-u-u!..

TO‘RTINChI MANZARA
(Ikkinchining ayni, mayxona)

Nor, Davlat ichib, ashula aytib o‘lturar. Tangriqul va Toshmurod pisib borib kirar, to‘pponcha va qonlik pichoqni bir chetga yashirar, hamyonni chiqarib, stol ustiga otar; o‘lturarlar.

TANGRIQUL. Chilim keltur-ey!

Artun chilim kelturur, chekarlar. Artun ketar. Tangriqul Davlatni bir tarafga olib, xufiya bo‘lgan ishlarii so‘ylar, ishoratlar qilar. Davlat «bechora» deb xufiya so‘ylab, ishorat ila xotirjam qiladir.

TANGRIQUL (hamyonni ochib ko‘rib, suyunar, Tangriqul va Toshmurodni yelkasiga qoqar). Barakalla, barakalla (Davlat zang chalar, Artun kirar).
ARTUN. Na buyurarsiz?
DAVLAT. Ma, pulni ol, tezlik ilan Lizann keltur!
ARTUN. Bosh ustina. Hozir kelur (pulni olar, icharlar. Liza kirar).
LIZA. Dobriy vechrim! (hammasi-la ko‘rishar).
DAVLAT. Isprizdim, ispasibo, ispasibo, prixal…
LIZA. Mersi (o‘lturar).
DAVLAT. Suz, Lizaning salomatligiga.
NOR (suzar, cho‘qishtirib). Lizaning salomatligiga ura, ura (icharlar).

Nor ashula o‘qur, tashqaridan hushtak sadosi kelar, oyoq tovushlari eshitilar. Majlisdagilar sarosima, hayron bo‘lar. Silohlik politseyskilar, pristuf, qorovullar bostirib kirarlar. Liza ochar.
Politsiya to‘rt nafarni ushlar, ba’zisi buyumlarini va har tarafni axtarur, qonlik pichoq va to‘pponchani topar. To‘pponchani pristufga topshirar. Iskab ko‘rar, o‘qini bo‘shatar.
Tangriqul va Toshmurod qochar. Qorovullar ushlar.
Toshmurod ho‘ngir-ho‘ngir yig‘lar, betoqat bo‘lur.
Pristuf ishorat qilur. Qo‘lkishanni keltirib, Tangriqul va Toshmurodga urarlar. Bashka ikkisining qo‘li bog‘lanur.
Pristuf gunohkor va qorovullarni saf qildirur.

ZIYoLI. (kirar, gunohkorlarga qarab afsus qilur. Odamlarga qarab). Ilm va tarbiyasiz bolalarni(ng) oqibati shuldir. Agarda bularni otasi o‘qutsa edi, bu jinoyat va padarkushlik alardan sodir bo‘lmas va bular ichkilikni bo‘yla ichmasdi, xun beg‘ayri haqqin qilmas edi. Umri boricha Sibir va bandg‘a va qiyomatg‘a jahannamg‘a qolmas edi. Agarda bular ichkilik ichmasa edi, dunyo va oxiratda ilalabad azob va mehnatda qolmas edi. Oh, haqiqatda boyni o‘ldirgan va bu yigitlarni azobi abadiyg‘a giriftor qilgan beilmlikdur. Bizlarni xonavayron, bachagiryon va bevatan va bandi qilg‘on tarbiyasizlik va jaholatdur: bevatanlik, darbadarlik, asorat, faqru zarurat va xorliklar hammasi ilmsizlik va betarbiyalikning mevasi va natijasidur. Dunyoga taraqqiy qilgan xalq ilm vositasi ila taraqqiy qiladi. Asir va zabun bo‘lganlar-da beilmlikdan. Modomiki, bizlar tarbiyasiz va bolalarimizni o‘qutmaymiz, bul tariqa yomon hodisalar va badbaxtliklar oramizda doimo hukm-farmo bo‘lsa kerak. Bu ishlarni yo‘q bo‘lmog‘iga o‘qumoq va o‘qutmoqdan boshqa iloj yo‘qdur. Ollohu taolo boshqalarga hamisha ibrat va sizlarga sabr bergay.
PRISTUF (amirona). Hayda, turma, marsh (yo‘naladur).

Parda inar$kitap$, 428) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
