-- 7 Özbekçe klasik (kaynak: Wikisource, kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/2: yorqin-oy, zamona-xotini, chexov-hikoyalari, uloqda-va-boshqalar, bogchasaroy-fontani, uch-doston
begin;
-- yorqin-oy (6 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('yorqin-oy', $kitap$Cho‘lpon$kitap$, array['tiyatro', 'klasik']::text[], '#2E2A55', '#F1E6D2', null, $kitap${"tr": "Çolpan'ın masalsı oyunu (1920): bahçıvan Po‘lat ile komutanın kızı Yorqin'in zalim beylere karşı aşkı ve özgürlük mücadelesi. Altı perde.", "en": "Cho‘lpon's fairy-tale play (1920): the gardener Po‘lat and the commander's daughter Yorqin, their love and their struggle against cruel lords. Six acts.", "uz": "Cho‘lponning afsonaviy tomoshasi (1920): bog‘bon Po‘lat bilan sarkarda qizi Yorqinning muhabbati va zolim beklarga qarshi kurashi. Olti parda."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('yorqin-oy', 'uz', $kitap$Yorqin oy$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'yorqin-oy' and lang = 'uz' and idx >= 6;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yorqin-oy', 'uz', 0, $kitap$Birinchi parda$kitap$, $kitap$6 pardali afsonaviy tomosha

Vodiyi vahdat haqiqatda maqomi ishqdir,

Kim mushaxxas o‘lmas ul vodiyda sultondin gado.

Fuzuliy

Totli va boy tili bilan ertak (cho‘pchak) aytib berib, shu asarning yozilishiga sabab bo‘lgan kampir onaga hurmat bilan bag‘ishlayman.

Cho‘lpon

* * *

Bu parda o‘n majlisdan iboratdir

ARALASHARLAR

Kirish tartibi bilan

Po‘lat-bog‘bon yigit, 30-35 larda.

Qumri-xizmatchi qiz, 17-18 larda.

Momo xotin-oqsoch, 50 larda.

Yorqin-sarkardaning qizi, 20 larda.

O‘lmas Botir-sarkarda, 50-55 larda

O‘lmas Botirning qo‘rg‘on boqchasida o‘rik daraxtlarining tagi. To‘rda-o‘rikzordan so‘ng olmazor, uning orqasida uzun-uzun so‘rtak (ishkom)lar. Ko‘klam boshlari: hamma daraxtlarning yaproqlari ko‘m-ko‘k, toza, gullar chaman-chaman bo‘lib ochilg‘onlar. Vaqt yarim kechaga yaqinlashgan, daraxtlarning orasidan oydinlik tushadir, yiroqlar sutdek oydin. Og‘ir va sirli bir jimlik.

Bir gilamcha, bir sher terisi-po‘stak bilan ikkita yastiq ko‘tarib Po‘lat chiqar, sodda-xizmatkorlarcha kiyingan. Belida yolg‘iz bog‘bon pichog‘i ochilgan.

BIRINCHI MAJLIS

Po‘lat yolg‘iz

Po‘lat (uyoq-buyoqqa jalanglab qarab olgandan keyin hayron bo‘lib ko‘targan narsalarini sekingina yerga qo‘yar). Shu, shu! Qantak o‘rikning tagi degani shudir. «Tagida bir tup beli singon qari o‘rik bor» degan edi. (qarab) ha, shu, ammo, men bilmadimkim, yarim kechada bu taraq-turuq nima uchun va kim uchun bo‘lsa? Yo birorta nozik mehmon kelarmi ekan? (O‘ylab.)Yo‘q, yo‘q, har qandoq nozik mehmon bo‘lsa ham hovuzning bo‘yiga joy qildirar edi. Yo Botirning o‘zi chiqarmi ekan? Uning uxlagali yotganiga qancha bo‘ldi-yu, Innaykin, Botir yarim kechalarda mundoq to‘polang qilib yurmaydi-da, (Qarab.) Ha, ana Qumri kelayotibdir. O‘shandan so‘rayman, bu kichikkina, jikkak, qaqajon qiz o‘lgur, hamma narsani biladi. (Po‘lat kelgan tomondan Qumri kelib chiqadir.)

IKKINCHI MAJLIS

Po‘lat, Qumri

Qumri. Po‘latxon, shu choqqacha joyni tayyor qilmadingizmi?

Po‘lat. Joyni hozir tayyor qilaman, mana narsalarni olib keldim. (Gilam, po‘staklarni yozaboshlab yana to‘xtar). Menga qara! «Xon»i nimaga kerak? To‘ppa-to‘g‘ri Po‘lat yo bog‘bon deyabersang bo‘lmaydirmi?

Qumri. Shuni ham ko‘p ko‘rdingizmi? Biz kambag‘al, xizmatkor qizmiz-da, a?

Po‘lat. Nima demoqchisan?

Qumri (yuzi birdan qayg‘ilanib, so‘lar; yerga qarab, sekingina). Nima demaqchi bo‘lg‘onimni o‘zingiz bilasizku, tag‘in nimaga so‘raysiz? Kuygan yuragimni yana battaroq kuydirmoqchi bo‘lasizmi?

Po‘lat (kulib). Ha, sizning yuragingiz nimaga kuyar ekan? Ha, birortaga oshiq, bo‘ldingizmi?

Qumri. Bas, Po‘lat, bas! Men endi chidayolmayman!

Po‘lat (yana qattiqroq kulib). Ha, nimaga chidolmaysiz? Issiqqami, sovuqqami?

Qumri. Po‘lat, bas endi, bas! (Qiziqibroq.) Siz har narsani masxaraga olasiz, siz mening har bir gapimdan, so‘zimdan kulasiz. Men bo‘lsam, shu dargohda yolg‘iz siz bor uchungina, sizni debgina yuribman. (Ko‘zidan tomgan yoshlarni artadir.)

Po‘lat (quromaslik bilan, jiddiy). Qumri! Sen nimaga meni deb yurasan? Senga boshda aytib bermadimmiki, «Sen mendan umidingni uz, yosh qizsan, o‘zingni qiynama!» deb? Shunda ham anglamadingmi?

Qumri (xayol bilan). Anglamadim… Angladim… Yo‘q, yo‘q, anglamadim…

Po‘lat. Senga ishning bo‘lgan-turganini anglatmak uchun «seni sevmayman, seva olmayman. Mening ko‘nglimda boshqa narsaning sevgisi bor» deb aytib berish kerakmi? O‘zing tag‘in dam angladim, dam anglamadim deysan.

Qumri. (alamli). Meni sevmaganingizni xo‘p yaxshi bilar edim. Ammo bu sevmasligingizni o‘z og‘zingizdan, o‘z tilingiz bilan aytdirib eshitmakchi edim.

Po‘lat (bo‘shashibroq). Men seni seva olmasam-da, ko‘z yoshlaringni ko‘rib rahmim keladir, Nimaga desang, u yoshlarni hozir men o‘zim sendan ham ko‘proq va achchig‘roq to‘kib turibman.

Qumri. Bilaman, bilaman, kimni sevganingizni ham bilaman, kim uchun ko‘z yoshi to‘kkaningizni ham bilaman. Siz sevgan go‘zalning siz uchun ko‘z yoshi to‘kib turganini ham bilaman? Sizni sevib, siz uchun yonganini ham bilaman. (Po‘lat besaranjon.) Siz sevgan go‘zalning o‘zingizga teng bo‘lmaganini, shu uchun unga yeta olmasligingizni, menga o‘xshagan noumid bo‘lganingizni ham bilaman. Mana shuni o‘ylab o‘zimni uncha-muncha yupatib yuraman. O‘z-o‘zimga: «Mening sevganimni mendan tortib olmoqchi bo‘lgan berahm, o‘zi ham menga o‘xshab sevganiga qovusholmaydirku» deb ko‘nglimni tinchlataman. Ko‘nglimdagi g‘azab oloviga suv sepaman… Ammo, ammo u yomon olov bir kun kelib kuydirmasa edi, deb qo‘rqaman.

Po‘lat (og‘ir). Qiz qiz, esingni yo‘qotma! (Injiqlanib.) Menga o‘xshab jinni bo‘lma, esingdan ajrama! Men, bir emas, ikki-uch dardning o‘rtasida qolib, esu hushimdan ajrashga yaqinlashdim. Sen unday bo‘lma! Mening sevgim to‘g‘risida og‘zingdan bir og‘iz so‘z chiqib, hech bir yerda, hech bir jonivorning qulog‘iga kirmasin. Agar kirguday bo‘lsa, bir ozroq eshitilguday bo‘lsa bormi, (g‘ijinib) «g‘irt!» bo‘g‘amanu… o‘ldiraman. Bilasanmi?

Qumri (sira qo‘rqmasdan). Hoy, siz-kishiga bilinishdan, oshiq nomi chiqarishdan, sharmanda bo‘lishdan shuncha qo‘rqasizmi? Shunaqami hali? E… Sadqayi oshiqlik ketsun sizdan… Sevgan kishida bir narsadan qo‘rqish bo‘lar emishmi? Oshiq-sharmanda degani emasmi? Oshiq-maʼshuq ertaklarini ham eshitgan emasmisiz?

Po‘lat. Yo‘q, men o‘z sharmandaligimni sira o‘ylamayman, lekin, uning sharmanda bo‘lishidan juda yomon qo‘rqaman. Unga tariqday bir gap tegsa xafa bo‘laman.

Qumri. Bas, bo‘ldi, bilaman.

Po‘lat (yana og‘ir). Bilsang bo‘ldi, bor, ishingga bor. Men joyni solib tayyorlay (joy sola boshlaydir).

Qumri (ezilgan, hayajonli). Bilmayman, bilmaymankim, buning oxiri qanday bo‘lib tugar ekan? (Sekingina, o‘ychan chiqib ketar.)

Po‘lat (joyni solib bo‘lgan, darhol Qumrining orqasidan). Qumri, Qumri!

Qumri (qaytib kelar). Ha, yana nima gap?

Po‘lat. Bu yerga yarim kechada kim chiqib o‘ltirar ekan? Botirmi?

Qumri. Botirning allaqachon uxlaganini o‘zingiz bilasiz-ku, hozir hovuz bo‘yidan bu yerga Yorqin poshsha keladilar.

Po‘lat (Birdan o‘zgarib). Yorqin poshsha… (Jim. Bir ozdan so‘ng injiq tez va shiddatli.) Bor, ket, ko‘zimga ko‘rinma! (Qiz indamay ketar.)

UCHINCHI MAJLIS

Po‘lat yolg‘iz

Po‘lat. (o‘zicha). Yorqin poshsha. Yorqin poshsha… Yorqin poshshadan shu kunlarda bir umr ajralmoq kerak! Bu-mening uchun ko‘p og‘ir bo‘lsa-da, men ko‘nglimni boshqa yoqlarga bura olaman. Mening boshimda yana boshqa dardlar ham bor; u dardlar meni mana bu yaxshi ko‘rish dardlaridan qutqazib ketadi-ya… Ammo, ammo Yorqin. poshshaga ko‘p qiyin bo‘ladir. (Tez qadam bosib Qumri kelar.)

TO‘RTINCHI MAJLIS

Po‘lat, Qumri

Qumri (kirib kelib). Po‘lat! Aytkancha oyim poshsha «Po‘lat akangga ayt, menga, mening chiqishimga gul terib qo‘ysin!» deb edilar. Hali aytaman deb esimdan chiqib qolibdir.

Po‘lat (injiqlanib). Bor, bor, ket, borib ayt, «Joy tayyor» degin! (O‘zicha.) Yorqin poshshaning sharmandabozligi hozirdanoq boshlanib qolibdir.

Qumri. Gul-chi? (Po‘lat eshitmaydir. Yana qattiqroq.) «Gul-chi?» deyman.

Po‘lat. Bor, ket, xo‘p dedi, degin.

Qumri. Gulni terib qo‘yasizmi?

Po‘lat (injiq). Ha, bir quchoq qilib terib qo‘yaman.

Qumri (tezgina Po‘latning yoniga kelib ko‘ksini tutadir). Po‘lat, Po‘lat, bir dona gulni o‘z qo‘ling bilan uzib olib, o‘z qo‘ling bilan ko‘ksimga taqib qo‘y, sendan umrlik yodgor bo‘lsun!

Po‘lat (yana injiq). Qiz, men senga dedimki, «seni seva olmayman».

Qumri (yalinib). Hech bo‘lmasa mening sevgimga yodgor bo‘lsin deb qil! Mening noumid va baxti qora sevgimga atab bitta sassiq ko‘kat bo‘lsa ham taqib qo‘y! (Ko‘ziga tikilib.) Bitta sassiq ko‘kat-a?!

Po‘lat (sekingina, xuddi suratdek yurib borib bir gul uzadir va sekingina taqib qo‘yadir). Bor endi, yo‘qol, ko‘zimdan nariga bor! (Qumri bir gulga va bir Po‘latga qarab keta boshlaydir.) To‘xta, Qumri! (Qiz to‘xtaydir.) Oyim poshsha nima uchun bemahal, yarim kechada hammani besaranjon qilib yuradir?

Qumri (Po‘latga butkul yaqinlashib, daʼvogar kabi). Nimaga mendan so‘raysan? Nimaga? Nimaga javobini o‘z ko‘nglingdan so‘ramaysan?

Po‘lat. Qiz, qizishma! Mening ko‘nglim hozir hech narsaga javob bera olmaydir.

Qumri. Sen, Po‘lat, nima uchun muncha xom xayolsan? Meni bilmaydi, sezmaydi deb o‘ylaysanmi? Oyim poshsha sening dardingda yongani uchundirki, na kunduz tinadir, na kecha! Shuni sen o‘zing ham juda yaxshi bilasan.

Po‘lat (yasama). Yo‘q, yo‘q… U meni sevmaydir.

Qumri (ermak qilib). Ha, chinakam, u seni sira sevmaydir.

Po‘lat (og‘ir). Sevsa-da, sevsa-da… U-osmonda, men-erda. U meni o‘ylaydir, men-tog‘u toshlarni…

Qumri (bir oz ochilib). Mana bu gaping to‘g‘ri! U-sendan juda yiroqda, mening umidim ham asli shunda… (Ko‘zi kelayotganlarga tushib.) Kelarlar! (Po‘lat shoshqin, injiq va pitillagan.) Ana, ko‘rdingmi? Qo‘lida qilich bilan qalqon! Hech qaerda u qiz shu ikki narsadan ajralmaydir, ayniqsa, so‘ng vaqtlarda qilichini yalang‘ochlab boshiga qo‘yib yotaturgan bo‘lib qoldi. Ilgari mixga osib qo‘yguchi edi.

Po‘lat (shoshilish). Bor, bor, tezroq ket. Bor, qarshi ol. Seni munda men bilan gaplashib turganingni sezsa, jini qo‘zib ketadir.

Qumri (qo‘rqmas). Qo‘zisa qo‘ziy bersin! Qo‘rqamanmi? Seni u qanday sevsa men ham shunday sevaman. Sevganimning yonida ko‘rsalar aybmi?

Po‘lat (sekin ovoz bilan g‘azab qilib). Jim! Og‘zingni yum!

Qumri (ginali, qaltirab turib). Mening sevganimni qo‘limdan tortib… (Po‘lat garang, shoshgan, yonida Momo xotin bilan birga Yorqin kiradi. Go‘zal tekis, kiborlarcha, faqat sodda kiyinmishdir, bir qo‘lida qilich, birida qalqon.)

BESHINCHI MAJLIS

Po‘lat, Qumri, Yorqin, Momo xotin

Yorqin (tez kirib, kulib turib Qumriga). Nimalar deding? «Sevganimni qo‘limdan tortib» dedingmi? Nima demoqchi bo‘lasan? Qani, aytib ber-chi!

Po‘lat (tezgina). Poshsham, bir ertak aytib turib edi…

Qumri (dadil). Yo‘q, yolg‘on! Ertak aytganim yo‘q! (Po‘lat besaranjom.) Men demakchi bo‘lamankim, «mening sevganimni qo‘limdan tortib olmoqchi bo‘lganlarni yerga qarataman, sharmanda qilaman!»

Yorqin (kulimsirab turib bemalol). Sevganing kim sening? (Sekin o‘ltiradir.)

Qumri (qaltirab). Uni o‘z qalbingizdan so‘rang!

Yorqin (rangi o‘chib, g‘azabli). Jim! Jim deyman! Yana tag‘in shundaqa narsalarni gapira boshlasang boshingni kesaman!

Qumri (dadil). Kesing, kesing, kesa qoling! So‘ngra Po‘lat butkul sizniki bo‘lsin!

Yorqin. Nima, nima? (Qilichini olib o‘rnidan turmoqchi bo‘lar.)

Po‘lat (to‘xtatib). Qizishmang, poshsham! Siz agar chinakam kesmak va shu bilan totlanmoq istasangiz mening boshimni kesing-da, siz ham tinchsiz. Qumri ham. (Qumriga). Yo‘qol, ko‘zimga ko‘rinma, tentak qiz! Bo‘lmagan narsalarga aralashib yurguncha ishingni qilsang-chi!

Qumri (ketaturib). Ketaman, ketaman! Siz qoling shu yerda, maqsadingizga yeting! (Yorqin o‘rnidan turmoqchi bo‘ladir, Momo uning yo‘lini to‘sadir, Qumri tez-tez chiqib ketadir.)

OLTINCHI MAJLIS

Po‘lat, Yorqin, Momo xotin

Yorqin. Bari bir, men bu qizni tirik qoldirmayman!

Po‘lat (sekingina boqcha tomonga keta boshlab). Ko‘p qizishmang, poshsham.

Yorqin (sekingina po‘stakka yonboshlab). Qaerga?

Po‘lat. Siz uchun gul tergali.

Yorqin (amirona). Bor (Po‘lat ketar.)

ETTINCHI MAJLIS

Yorqin, Momo xotin

Yorqin (Momoga). Xola, siz ham bora beringiz endi.

Momo. O‘zingni shunday vaqtda yolg‘iz qoldirib-a?

Yorqin. Nima bo‘lar edi? Bo‘ri yeb ketarmidi? (Qilichini ko‘rsatib.) Buni bilasiz-ku!

Momo. Bolam, Seni bo‘ri yemaydir-ku, endi…

Yorqin. Endisi nima, tag‘in?

Momo. Endi, bolam… Yosh, yetilgan qizsan, otang el-xalq orasida juda obro‘ylik odam, gap-so‘z bo‘lmasin deyman-da.

Yorqin. Mana shu to‘rt devorning orasidan chiqmayturgan bo‘lsam, yetilmay o‘layin! Obro‘ degan narsa odamni kishanga sola turgan bo‘lsa, u ham o‘lsun!

Momo. Voy bolam-e… Nafasingni sovuq qilmangil-e…

Yorqin. Menga ishonsangiz keting, ishonmasangiz poylab o‘ltira bering. («Arazlab»-teskari qarab yonboshlaydir.)

Momo (kelib boshlaridan siypab). Xafa bo‘lma qizim, ketay, ketay. Ishqilib o‘zingga ehtiyot bo‘lgil-da! (Yorqin jim. Momo keta boshlaydir.)

Yorqin (birdan burilib, o‘ychan). Xola, xolajon, beri keling. (Momlo qaytib kelar.)

Momo. Nima deysan qizim?

Yorqin. O‘ltiring, yonimga o‘ltiring. (Momo o‘ychan o‘ltirar.) Xola, xolajon, onam o‘lgandan keyin ona o‘rniga siz qoldingiz. Meni onamdan ko‘ra yaxshiroq erkalatib, silab-siypab o‘stirdingiz. Mening sizdan boshqa tayangan hech kimim yo‘q. Otam bo‘lsa achchig‘i yomon. Hech narsa ayta olmayman. Yo‘q, yo‘q… Otam meni juda yaxshi ko‘radir. Men nima desam xo‘p deydi…

Momo. Ha, barakalla qizim. O‘zing ham bilasan ekanku?! Otang, seni o‘gay ona qo‘lida qoldirmaslik uchun onangdan keyin uylanmay o‘tib ketdi. Bolam, otangday kishiga yolg‘izlik sira yarashmas edi. Bolam, seni deb yosh umrini yolg‘iz o‘tkazdi.

Yorqin. Bilaman, xolajon, bilaman, otamning menga qilgan otalig‘ini hammadan ortiq men bilaman. Men nima desam u «yo‘q» demaydir. Tilaganimni qilib beradir. Lekin… (Jim.) bu dardni unga aytib bo‘lmaydir. Bu dardga davo topsangiz, siz topasiz, meni bu keti yo‘q qayg‘idan qutqazsangiz, yana siz qutqazasiz, xolajon. Nima qilayin men, ayting-chi, nima qilay?

Momo (Yorqinning boshini siypab erkalatib). Qizim Yorqin, men sening yo‘lingda jonimni ham berishga hozirman. Nima desang qilaman, qo‘limdan nima kelsa shunga yopishib ko‘raman. Lekin qizim, men senga aytdimki, sen yurtning xondan keyin eng ulug‘ kishisining qizisan. Otang O‘lmas botir xonning birinchi botiri. Uning degani degan, aytgani aytgan. Sen shunday odamning qizisan. Po‘lat bo‘lsa o‘z gavdasidan boshqa hech narsasi yo‘q bir bog‘bon, bir yalangoyoq. Otang seni hech vaqt unga bermaydir. Agar otangning o‘rnida boshqa bir kishi bo‘lsa, u ham shunday qilar edi. Agar Po‘latni sevganingni el-yurt bilib qolgunday bo‘lsa, otang bir umr ko‘chaga chiqolmaydir.

Yorqin. Xolajon, men sizga «Po‘latni sevaman» deb aytganimga ikki-uch oy bo‘ldi, shundan beri, siz, hammavaqt shu gaplarni aytasiz: «Sen katta odamning qizisan. Po‘lat bir yalangoyoq…» Men bu xil gaplarni ko‘p eshitdim, otamning kimligini va o‘zimning nimaligimni xo‘p yaxshi bilaman. Endi, menga u ertaklarning keragi yo‘q. Hozir mening dardimga davo kerak, davo! Bilasizmi, davo?

Momo. Sening dardingga hech qanday davo ko‘ra olmasam nima qilay? Men, o‘sha sen aytgan kundan beri o‘ylayapman, tushunaman, axtaraman, izlayman-hech bir yo‘l ko‘rinmaydir.

Yorqin. Xolajon, men «dardimga davo» deb sizga allaqachon aytgan bo‘lsam-da, bu choqqacha o‘sha dardga chidab, bardosh qilib ham keldim. Nimaga desangiz.

Po‘lat hozirgacha shu yerda, ko‘zimning oldida edi. Men uni ko‘rar, shu bilan yupanar edim. Endi ish so‘ng haddiga yetdi, endi jon bo‘g‘izga kelib taqaldi, endi chidashga aslo imkon qolmadi…

Momo (andishali). Nima bo‘ldi, qizim, nima bo‘ldi? Yo biror sovuq xabar bormi?

Yorqin. Oh, men qanday qilib tilga olib aytayin? Yo‘q, yo‘q, bu dardning davosi, chinakam, yo‘qqa o‘xshaydi.

Momo. Nima bo‘ldi, qizim? Ayt axir, men bilayin. Ehtimolkim, biror yo‘lini toparmiz. Aytmasang men qanday bir ish qila olaman?

Yorqin (og‘ir). Po‘lat ketadir…

Momo (tinch). Qaerga?

Yorqin (eshitmaydir, og‘ir o‘y ostida). Po‘latdan bir umr ayrilamiz.

Momo. Qizim, men sendan so‘rab turibmankim, qaerga ketadir?

Yorqin. Bilmadim.

Momo. Muni senga kim aytdi?

Yorqin. Po‘latning o‘zi.

Momo. Qachon ko‘rding uni? Gaplashdingmi? Qaerda gaplashding? Nima dedi?

Yorqin. Men uni, xolajon, kecha kechasi ko‘rdim. Hovuz bo‘yida edim. Otam bilan ozroq gaplashib o‘ltirdik-da, keyin otamni chaqirib olib keldilar. Men o‘zim yolg‘iz qoldim. O‘shanda otamning bir xatimi, qog‘ozimi esidan chiqib qolgan ekan, bir ozdan keyin o‘sha qog‘ozni istab Po‘lat kelib qoldi. Ana dedikim: «Men ketaman, ehtimol, bir umr ko‘rishmasmiz». Men birdan og‘irlashib ketdim, ko‘z oldilarim qorong‘ilandi. Xuddi og‘ir bir yuk bosganday bo‘ldi. Bir oz vaqt hech narsa sezmadim. Keyin sekin-sekin o‘zimga kela boshlab ko‘zimni ochsam, Po‘lat yo‘q edi… U mening og‘irlashganimni sezmasdan qaytib ketgan bo‘lsa kerak, yo‘qsa, meni o‘sha holda yolg‘iz qoldirib ketmas edi. (Jim.) Shu bilan mening umidim uzildi…

Momo. Yo‘q qizim, hali uncha umidsiz bo‘lmay turatur. Biror yo‘l topilib qolar, deyman.

Yorqin (og‘ir va noumid). Koshki…

Momo. Kechadan beri qayg‘irib, allaqanday bo‘lib yurishing shu uchunmidi?

Yorqin. Hovuzning bo‘yida o‘ltira olmasdan bu yerga keldim. Ko‘nglim tinchlanarmikan, deyman, har qaerdan ko‘nglimga tinchlik axtaraman. Ammo, har qayda ham shu g‘am bosqini…

Momo. Men ham shoshib qoldim, bolam. Nima qilsak ekan? (Jim, o‘yga botadilar.) Qizim, sen o‘zingni uncha qayg‘uga solmay tur. Men Po‘latni ko‘ray, gaplashay, nima uchun ketishligini, qaerga borishligini so‘rab bilay. So‘ngra «ketma» deb bir nasihat qilib ko‘ray, ehtimol unata olurman. (Yorqin diqqat bilan tinglaydir.)

Yorqin. Yo‘q, momojon, endi haqiqatni achchig‘ bo‘lsa ham, ko‘z oldimga keltirmak kerak: Po‘lat ketmasa ham, shu yerda tura bersa ham meni bu uyga bir umr bog‘lab qo‘ymaganlar-ku. Otam menga necha marta «qizim, kap-katta tuyaday bo‘lib qolding. Sening ham qo‘paydimi?» deb tegishdi.

Momo. Yo‘q qizim, u to‘g‘rida sira qayg‘urma. Agar Po‘latni ko‘rib yurish bilan ko‘ngling tinchlanaturgan bo‘lsa, o‘zing qaerga, kimnikiga borsang, o‘sha joyga uni ham oldirsang bo‘ladir. Uning yo‘li topilaberadir, u keyin bo‘laturgan narsa. Faqat, buning uchun otang nima desa seni «xo‘p» deb turishing kerak. Qizim, sen xotirjam bo‘l, erta bilangacha men Po‘lat bilan so‘zlashib qo‘yib ertaga erta bilan javobini aytaman. Endi tinch bo‘l. Uyqung ham kelgandir, kir, yot, o‘zingni ko‘p urintirma!

Yorqin. Yo‘q, xolajon, siz agar astoydil meni desangiz, menga rahmingiz kelsa, bir ish qiling.

Momo. Jonim qizim, nima qilay? Nima istaysan?

Yorqin (uyalib, tortinib). Po‘latning o‘zini hozir menga chaqirib bering. Shu yerda men o‘zim gaplashay. Ehtimol, u qolgani unamas, ketar. Oxir choqda bir ko‘rishib qolay…

Momo. Voy qizim, ko‘rib-netib qolsalar nima bo‘ladir?

Yorqin. Hozir uyg‘oq kim bor, deysiz? Hamma uxlagan… Hozir tinch kishilar uchun uyquning eng shirin vaqti…

Momo. Qo‘y qizim, men o‘zim gaplashay.

Yorqin (yig‘lamsirab). Agar… siz… meni o‘lmasin, uch-to‘rt kun… umr… ko‘rsun desangiz… mening aytganimni qiling. Bo‘lmasa men… (Yig‘laydir) men… tugayman!

Momo (yalinib, erkalatib). Qizim, jonim qizim, bag‘rim, jigarim qizim, yig‘lama! Nimaga yig‘laysan? Qo‘y, mening ezilgan bag‘rimni battar ezma, sening ko‘zingdan tomgan har bir tomchi yosh, mening yaram uchun bir nishtar bo‘ladir. Qo‘y qizim, yig‘lama. Xayr, mayli, men Po‘latni chaqirib beraman. (Eslab.) Aytqancha, o‘zi ham kelsa kerak, gul uzgali buyurgan emasmiding? O‘shanga ketgandir.

Yorqin. O‘shanga ketganligi-ketgan-a, gul uzib kelarmikan?

Momo. Albatta, qizim, u sening aytganingni qilmay qo‘ymaydir.

Yorqin. Bo‘lmasa xolajon… bo‘lmasa…

Momo. Bo‘lmasa-nima demoqchisan, qizim? Ayt. Aytaber.

Yorqin. Bo‘lmasa… siz… siz… xolajon… siz…

Momo (kulib tezgina). Men ketaman, mayli, men ketaman. O‘zim ham bildim, o‘zim ham ketmakchi edim. (Sekingina o‘rnidan turadir.) Qizim, gaplash, ko‘rish, lekin, o‘zingga ehtiyot bo‘l, esingni yo‘qotma, shaytonning ig‘vosiga sira yo‘l berma. Otangni qarigan chog‘ida yerga qaratma. O‘zingni ham dunyoga masxara qildirma!

Yorqin (dadillanib). Momojon, men u to‘g‘rida mana bu qilichdan ham tezman. Men, yolg‘iz sevaman… Mening ko‘zimda o‘z akamday bir Po‘lat bor. Mening bag‘rimda nomusli bir sevinch bor. Tinch bo‘ling, ko‘nglingizni to‘q tuting… Bu to‘g‘rida men qancha ehtiyotli, qancha qattiq bo‘lsam, Po‘lat o‘zingiz bilasiz, mendan ham ortig‘roq. (Momo bo‘ynini egib sekin-sekin chiqib ketadir.)

SAKKIZINCHI MAJLIS

Yorqin yolg‘iz

Yorqin (yuzini bolishga qoplab jim bo‘ladir, bir ozdan so‘ng boshini ko‘tarib). Ko‘nglim allanima balolarni sezganday bo‘ladir. Onam bo‘lsaydi… tizzasiga bosh qo‘yib yig‘lar edim. (Yana bir oz jim.) Yo‘q, yo‘q… Hozir shunday bir dardga yo‘liqdimki, buning davosi hech kimda yo‘q.

Ko‘rmayin bosdim tikanni,

Tortadirmen dardini…

Yo‘q, yo‘q! Men bu tikanni ko‘rib turib bosdim! Yo‘q, yo‘q! U-tikan emas, gul edi, gul!.. (Yana yuzini bolishga qoplab tinadir. Bir ozdan so‘ng qo‘lida bir to‘plam gul bilan sekingina Po‘lat keladir.)

TO‘QQIZINCHI MAJLIS

Yorqin, Po‘lat

Po‘lat (bir oz tikilib turg‘och hadiksirab uyoq-buyoqqa qaraydir). Bu yerda oyim poshshadan boshqa hech kim yo‘q. Mening bu yerda turganimni ko‘rsalar, menga ham, oyim poshshaga ham yaxshi bo‘lmas, Oyim poshsha uxlab qolganga o‘xshaydir, gulni boshiga qo‘yayin-da, borib Momoga aytayin, kelib uyg‘otib olib ketsun (keta boshlaydir).

Yorqin (sekingina boshini ko‘tarib). Po‘lat, men uyg‘oq! Hozir mening uchun uyqusizlik kunlari kelganini bilmaysanmi?

Po‘lat (bir oz qovshab olib). Unday bo‘lsa ko‘p yaxshi. Mana-gul, marhamat qiling (uzatadir). Mening so‘ng sovg‘am!

Yorqin. Gapirma! (Gulni irg‘itadir.)

Po‘lat (yiroqdan turib, qaltiragan tovush bilan). Poshsham, bu gaplar ham so‘nggi gapimdir, shu uchun bir oz gapirib olmasam bo‘lmaydir. Innaykiyin gapiraturgan gaplarim sizdan ko‘ra o‘zim uchun achchiqroq, shunday bo‘lsa ham ko‘p emas, bir-ikki og‘iz. Hozir, mana shu joyda ham ko‘p qolishga ko‘nglim unamaydir, o‘z otimning bulg‘anishidan qo‘rqmasam ham, siz uchun sira ravo ko‘rmayman. Bilamankim, ikkovimizning bu yerda turganimizni ko‘rsalar albatta, bir gap chiqaradirlar.

Yorqin. Sen Po‘lat, agar ko‘ngling to‘g‘ri bo‘lsa, xotin kishi bilan to‘g‘ri muomala qilishni bilaturgan bir yigit bo‘lsang, hech bir gap-so‘zdan qo‘rqmas eding. Yolg‘iz, ko‘ngling to‘g‘ri bo‘lsa!

Po‘lat. U to‘g‘rida meni mendan ko‘ra siz o‘zingiz yaxshiroq bilasiz.

Yorqin. Bo‘lmasa, tinch bo‘l. Mayli, ko‘rabersinlar. (Shu choqda bir daraxtning orqasidan Qumrining yolg‘iz boshigina ko‘rinadir. U-xavfsirab, hovliqib va achchiqlanib bir oz bularga qarab turadir. So‘ngra o‘zicha pichillab «xap senimi?» degan ishoratni qiladir-da, darrov yo‘qoladir. Bular sezmay qoladilar.) Men ham sen bilan ko‘p so‘zlashmak istayman, bilamankim, ikkovimizning sevgimiz ham umidsiz sevgidir. Ammo, men seni ko‘z oldimda ko‘rib yursam ham tinchib yurar edim. Kecha, sen menga «ketaman» deding, bu kun «so‘ng sovg‘am» deb gul berding, mana shular nima uchun edi, menga tushuntirib ber!

Po‘lat. Tushuntirishning keragi yo‘q, o‘sha gaplarning o‘zi bildirib turadir: men ketaman. Shu hafta ichida bu dargohdan butkul ketaman.

Yorqin. Qaerga?

Po‘lat. Sizga ishonganim uchun buni aytish mumkin: tog‘u toshlarga.

Yorqin. Nima uchun?

Po‘lat. Unisini, lekin hozir aytolmayman. U-mening o‘z ishim, siz bilmasangiz ham bo‘ladir. Lekin, bir vaqt kelar, bilib ham qolarsiz.

Yorqin. Ehtimolkim, shu sevgi sabablidir?

Po‘lat. Yo‘q, aslo?

Yorqin. Men senga «qol» deb yalinmayman, bu-ortiqcha bo‘lur. Sendan yolg‘iz so‘raymangina: qolabilasanmi? Shuning iloji bormi?

Po‘lat. Sira yo‘q!

Yorqin. Mening qo‘limdan kelaturgan ishlar bilan iloji bo‘lsa-chi?

Po‘lat. Juda yaxshi bo‘lar edi. Lekin, uning iloji hech kimning qo‘lidan kelmaydir!

Yorqin. Bo‘lmasa, men ham borsam bo‘ladirmi?

Po‘lat. Yo‘q. Aslo!

Yorqin. Ketaturgan yo‘ling uchun qilich kerakmi?

Po‘lat. Qilichlar kerak?

Yorqin. Qilichni beray.

Po‘lat. Qulluq. Qilichlar topaman!

Yorqin. Unday bo‘lsa yo‘lingda o‘lim qo‘rqinchi bor ekan-da?

Po‘lat. O‘lim emas, o‘limlar qo‘rqinchi bor.

Yorqin. O‘lim qonlimidir?

Po‘lat. Uni… Uni… (Bir oz jim, so‘ngra birdan.) Uni, poshsham, el biladir! (Shu choqda orqadan Qumrining «Ana, ana» degan tovushi keladir, bular qo‘rqib qaraydilar. Oldida Qumri bo‘lgani holda qo‘lida qilich bilan Botir kiradir. Ungacha Yorqin qo‘liga qalqonini olib o‘rnidan turgandir.)

O‘NINCHI MAJLIS

Yorqin, Po‘lat, Qumri, O‘lmas botir

Botir (tashqaridan baqirib kelar). Hoy beorlar, benomuslar! (Tez kirib kelib bir to‘xtab oladir-da, so‘ng birdan Po‘latga hamla qilib.) Benomus, ko‘rnamak!

Yorqin (tezgina qalqon ushlab oraga kiradir). Ota, munda nomus masalasi yo‘q! Bu yerda nomus oq, pok, begunoh!

Botir (Bir oz bo‘shashib orqaga qaytadir, so‘ngra tinch va past ovoz bilan Yorqinga). Sen, qizim, bu yerda yarim kechada bog‘bon bilan yolg‘iz qolibsan-u, nomus masalasi bo‘lmaydirmi? Meni aldamoqchi bo‘lasan, benomus qiz! (Qiziqibroq.) Agar men seni qilich o‘yiniga o‘rgatib o‘zimdan usta qilmagan bo‘lsam, hozir chopib o‘ldirar edim! Yo‘q, seni jallodning qo‘liga topshirib «maydoni siyosat»da parchalantiraymi?!

Yorqin. Haq yo‘lda o‘ldirmak istasangiz, men, qalqonni yerga tashlab (tashlaydir.) bo‘yimni tutib beraman! (Bo‘ynini egib turadir.)

Botir. Otang nohaq yerga bir qatra qon to‘kkan emas. Mundan keyin ham to‘kmaydir! Ammo, (Po‘latni ko‘rsatib) mana bu ko‘rnamakning qoni to‘kilsa, aslo nohaqlik bo‘lmaydir! (Po‘lat hayajonli, lekin jim.) Ayt yaxshilik bilan, nima to‘g‘rida gaplashib turib edingiz?

Yorqin. Uni ayta olmayman, lekin, nomus masalasi emas.

Botir. Menga ayta olmaganingdan keyin qanday masala bo‘lar edi, behayo? Aytib ber yaxshilik bilan: nima to‘g‘rida gaplashib turib edingiz?

Yorqin. Nomusdan boshqa bir…

Botir. Sen jim tur! Ana u benomusning o‘zi gapirsin! Gapir, deyman, senga behayo!

Po‘lat (oldinroq kelib, dadil, lekin bemalol). Men kimman?

Botir (ko‘rmas). Kimligingni o‘zing bilasanmi?

Po‘lat. Siz bilmasangiz qaydan bilayin?

Botir. Tug‘ilganingdan beri mening xizmatimni qilib kelib, mening non-namagimni yeb kelib hali ham o‘zingni tanimadingmi?

Po‘lat. Sizning umrlik xizmatkoringizman: bog‘boningizman, deb tanisam, shu chinakam tanitganim bo‘ladirmi?

Botir (birdan g‘azablanib, baqirib). Benomus, bo‘lmasa «qizimning o‘ynashi» deb tanitaymi seni? (Yorqin besaranjom.)

Po‘lat (mardona). Qiz bilan o‘ynashish emas, to‘g‘ri o‘yin-kulishning o‘zi ham ko‘ngilga sig‘maydir. Botir, ayting, men kimman?

Botir. Sen non-namagiga tupurgan bir nonko‘rsan! Yana nima kerak?

Po‘lat (qaltirabroq). Botir, pardani ochish zamoni kelganga o‘xshaydir: (ko‘ziga qarab olib.) Mening otam kim?

Botir (bir kurshashib, rangi o‘chib qoladir, so‘ngra o‘zini to‘xtatib olib, bemalol). Otang bir qishloqi!

Po‘lat. Qani o‘sha qishloqi? Nimaga men sizning dargohingizda sizning non-tuzingizga qarab qolganman?

Botir. O‘zini boqolmagan bir qishloqi seni biti bilan boqsinmi? O‘zi boqolmagandan keyin menga berib ketgan-da! Otang, seni, «Botirning qizi bilan o‘ynashsin, Botirni el-xalq oldida yerga qaratsun!» deb qoldirgan edimi? (Qizib.) Qani, ayt, benomus, gapir!

Po‘lat. Botir, siz gapni boshqa yoqqa burmang, bari bir ish xunuk bo‘ladir. O‘sha otam qani? Nimaga menga ko‘rsatmaysiz?

Botir. Otangni men qaydan bilay? Yegali ovqat topolmay ochidan o‘lib ketgandir. Men senga kam otalik qildimmi? Nonko‘r? (Yana qizib.) Men senga «qizimga o‘ynash bo‘l!» deb otalik qildimmi? A?

Po‘lat (qaltirab, Botirning ko‘ziga qarab olib), Uyalmaysizmi? Uyalmaysizmi? Astaʼfurullo… (Bir-ikki qadam orqasiga qaytadir.)

Botir. Men kimning ona qo‘ynidagi qizi bilan o‘ynashibmankim, uyalsam?

Po‘lat (yugurib kelib). U… yong‘oqning tagidagi handaq kimning go‘ri? Ayting, kimning go‘ri? (Botir cho‘chib orqasiga jiladir, lekin, o‘zi jim, Po‘lat borgan sari unliqib.) Bir xandaqda necha kishining boshi bor? (Qo‘ynidan bir ro‘molchada mayda suyaklar olib tashlab.) Mana bu suyaklar kimniki? Nimaga bular yong‘oq tagidagi xandaqda chirib ketkan? (Yonidan bir qog‘oz olib.) mana bu ariza kimniki? (Baqirib.) Kimniki deyman? Ariza berganlar qani? (Erdan suyaklarni olib Yorqinning oldiga tashlaydir.) mana shular emasmi, ariza berganlar? Mening otam, akam, tog‘am yana boshqa qancha qovmu qarindoshlarim shu bir hovuch suyakning ichida emasmi? Gapiring! Gapiring! Nimaga damingiz chiqmay ketdi? (Botirning qilichi qo‘lidan tushib ketadir, rangi oppoq oqaradir, kasal odamday bo‘shashib, holsiz turib qoladir.)

Yorqin. (qaltirab). Ota! Ota deyman! Bu nima gap? Bu nima? Bu qanday gap? (Botir jim.) Po‘lat, sen aytib ber: bu nima gap? Men o‘laman, men chiday olmayman. Bu qanday sir?

Po‘lat (o‘zini bosib olib, bo‘shashibroq). Bu sirlarning tagini otangizdan so‘rang. Ota-ona, qavmu qarindoshlarini bir umr ko‘rmagan, ularning shirin gaplarini eshitmagan, o‘zlarini ko‘rish o‘rniga, bir xalta chirigan suyaklariga ega bo‘lgan kishi, o‘sha suyaklarni chiritgan dargohda tura olmaydir. Amakingizga qizini bermagani uchun xonavayron bo‘lgan bir qishloqi, o‘sha qishloqini «haq» degani uchun yer bilan yakson qilingan qishloq… Yana mendak baxti qora o‘g‘lini shu dargohga bir umrlik qul qilib beribdir! Men, shu to‘rt og‘iz gapni sizga aytib qo‘yib shu dargohdan butkul bosh olib ketmakchi edim. (Qumrini ko‘rsatib.) Ana u tentak, jinni qizning gapi bilan otangiz bizni gunohkor qildi. «Nonko‘r» dedi. «O‘ynash» dedi, «benomus, behayo» dedi, har narsa dedi. Agar bu sirni ochib yubormasam mening boshim ham shu suyaklarning bittasi bo‘lar edi. Oyposhsha menga «non-tuz» berdi deb otangizdan halollik so‘ramayman. Nimaga desangiz, har bir tishlagan nonim-ota-onalarimning bir burda eti, har bir qatra tatigan tuzim-ularning ko‘z yoshlari, balki, qonlari bo‘lgan ekan. Bu dargohda gunohi yo‘q, menga chinakam singil bo‘lib, balki, onamday shafqatli qaragan siz edingiz. Shu uchun sizdan so‘raymankim, o‘sha shafqat va marhamatlaringizni halol qilsangiz! (Hamma jim.)

Botir (og‘ir). Po‘lat, senga nima deyishni bilmayman… Menga muncha qattiq daʼvolaring bor ekan. O‘zimga xilvat qilib turib aytsang bo‘lmasmidi?

Po‘lat. Qizingiz bilan mendan gumoningiz bor ekan, shu tentak qizning gapi bilan bizga anvoyi haqoratlarni irg‘itmasdan, qizingiz bilan xilvatda gaplashib, gap olsangiz bo‘lmasmidi?

Botir. Bo‘lar ish bo‘ldi, endi bu sirni shu joyga ko‘maylik… «ketaman, chiqaman» degan gaplaringni tashla! Sen shu yerdan chiqding-sir yoyiladir va men sharmanda bo‘laman. Men bir sharmanda bo‘lganimdan keyin sening bilan boshqacha gaplashib qolamiz!..

Po‘lat. Butun bir qishloqni jindek bir narsa uchun yer bilan yakson qilgan kishi, «sir yoyilishi»dan qo‘rqadirmi? Shuncha ko‘mganlar yetmaganday, endi bu haqiqatni ham yerga ko‘maylikmi? Siz bilan qandaqasiga gaplashsam, gaplashaberaman. Men uchun endi hech bir qo‘rqish degan narsa qolmaydi! (Yorqinga.) Bu jallod otadan emas, siz shafqatli singildan halollik so‘rayman? Halollang, singlim!.. (Yugurib chiqadir, orqasidan Yorqin ham «Po‘lat, meni ham olib ket!» deb yuguradir, qolganlar toshday qotgan.)

Parda tushadir.$kitap$, 1582) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yorqin-oy', 'uz', 1, $kitap$Ikkinchi parda$kitap$, $kitap$Bu parda sakkiz majlisdan iboratdir

ARALASHARLAR

(kirish tartibi bilan)

Momo xotin-birinchi pardadagi kabi, o‘zgarmagan.

Yorqin-birinchi pardadagidan ancha o‘zgargan, urinib qolgan.

Kal-kuldurguchi, qiziq bir kishi. 50-55 larda. (Birinchi parda bilan ikkinchi parda orasida. 2-3 oy o‘tadir.)

XXX Kenggina supacha, uning yuqori-orqa tomonida hovuz. Hovuzning tegrasida qari-qari qir yog‘ochlari, ular orasida 3-4 tun majnuntol, shoxlari suvga tegadir. Hovuzning narigi yog‘i anorzor, uning orqasida yana qator-qator uzum so‘rtaklari, fasl-yozning boshlari, vaqt-xufton paytlari, oyning xira yorug‘i bilan anorzor va uzum so‘rtaklari bir butun-g‘ujum narsa bo‘lib ko‘rinadir. Supacha gilamlar bilan yasatilgan, zamonaning chiroqlaridan bir nechtasi, yorug‘idan ko‘ra ko‘proq tutun burqsitib yonib turdilar.

Supachaning berigi chekkasida qalin po‘staklar ustida parqularga suyanib, yonboshlab Yorqin yotadir. Uning oyoq tomonida-supacha qirg‘og‘ida Momo xotin o‘ltiradir. Yorqin jim o‘ylanadir, Momo tovushini chiqarmasdan kitob o‘qiydir.

BIRINCHI MAJLIS

Yorqin. Momo xotin

Yorqin. Xolajon, nima kitob o‘qib yotibsiz?

Momo (kitobdan bosh ko‘tarib). Bir qissa kitobi.

Yorqin (og‘ir, esi boshqa narsada). Qanday qissa?

Momo. Bir botirning qilgan ishlari.

Yorqin. Qanday ishlar qilgan ekan?

Momo. Bir yomon hokimning xonga chaqishi bilan o‘n yetti kishi begunoh zindonga tashlangan ekan-da, u botir qancha qiyinchiliklar bilan o‘sha bechoralarni zindondan qutqarib olgan ekan. Innaykin…

Yorqin (so‘zini bo‘lib). Innaykeyini ham bormi? Yaxshi qilibdir, begunoh bechoralarni qutqarib olibdir, barakalla, azamat ekan. Shu bilan murod-maqsadiga yetmabdimi?

Momo. O‘sha bilan murod-maqsadiga yetsa-ku, juda soz bo‘lar edi-yu, bo‘lmadi-da. Haligi hokimning odamlari bo‘lmagan tuhmatlar bilan botirning o‘zini ham zindonga solishib qo‘yishdilar-da. Hali uyog‘ini o‘qiganim yo‘q, hali zindonda yuribmiz…

Yorqin. Rost aytasiz, xola, biz ham hali zindonda yuribmiz. Mana shu kitobingiz, xolajon, fol bo‘lsun: o‘sha botir zindondan eson-omon qutilib ketsa, biz ham mana shu zindondan qutilib ketamiz! Durustmi?

Momo. Jinni bo‘ldingmi, qizim? O‘z uyi, o‘z joyi, o‘z hovlisi, o‘z bog‘ida malikalarday turgan qiz zindonda bo‘lar emishmi? Zindonni, ilohim dushmanlarimizga ham ko‘rsatmasun!

Yorqin. Bu zindon men uchun narigi zindondan yomonroq bo‘lsa, nima deysiz?

Momo. Qo‘y qizim, undaqa maza-bemaza gaplarni gapirma!

Yorqin. Yaxshi… Bo‘lmasa mazalik gaplardan gaplashaylik: hali «Botir» deganingizda esimga tushdi, bizning botirimizdan nima xabarlar bor, xolajon? (Sekin o‘rnidan turib o‘ltiradir.)

Momo (bilmaslikka solib). Sizning botiringiz kim ekan?

Yorqin. Bilib turib bilmaslikka solasiz.

Momo (yana yolg‘ondan ishontirib). Bilsam darrov aytar edim, qizim, bilmayman-da.

Yorqin (arazlaganday). Bilmasangiz men ham aytmayman…

Momo. Xayr… (Kitob o‘qiy boshlaydir.)

Yorqin. Xolajon, aytgancha: otamning qaerga ketganini menga hech aytmaysiz-a?

Momo (kitobini yopib yerga qo‘yadir). Qizim, «otang O‘rdada-xonimizning yonlarida» deb necha marta aytdimku!

Yorqin. Yolg‘on aytasiz! Nimaga bir haftadan beri uyga kelmaydir, bo‘lmasa?

Momo. Ishi bordir. Axir xonning eng birinchi katta botiri, yaqin mahrami, otaligi, albatta, bir ishi bordirkim, kelmaydir.

Yorqin. Hech ishonmayman! Siz, xolajon, meni aldaysiz. O‘zingiz «o‘z qizimday ko‘raman, falon, puston…» deysizu, mendan har narsani bekitasiz. O‘z otamning qaerga ketganini ham aytmaganingizdan keyin, nimaga meni «o‘z qizimday» deysiz?

Momo. O‘z qizimday ko‘rganimdan keyin «o‘z qizimday» deyman-da.

Yorqin. Unday bo‘lsa otamning qaerga ketganini ham to‘ppa-to‘g‘ri aytib beraqolsangiz bo‘lmaydimi?

Momo (bir oz hayron bo‘lib turgach). Qizim, otangning qaerga ketganini men bilaman-ku, lekin, «men qaytib kelgunimcha mening qaerga ketganimni Yorqin paqir bilmasin» deb tayinlab ketib edi… Men turib, xayr menku aytmayman, boshqa xizmatkorlarning birortasidan eshitib qolsa, yo ko‘cha-ko‘ydan eshitsa nima qilamiz, dedim. Keyin otang menga «xizmatkorlarimga o‘zim tayinlayman. Ko‘cha-ko‘y to‘g‘risida bo‘lsa, men kelguncha Yorqinni hech qaerga chiqarmaysiz, hovliga ham ko‘chadan xoh xotin, xoh erkak-hech kim kirgizilmaydir» deydi. Men innaykeyin «mana bu qiz o‘lgur Qumridan qo‘rqaman» deb edim. «Bu gapingiz rost» deb Qumrini-o‘zing bilasan –o‘sha kuniyoq jo‘natib yubordi.

Yorqin. Ho‘h-ho’! Ish katta ekang-da, bo‘lmasa… «Biz zindondamiz» desam, tag‘in, mendan xafa bo‘lasiz. Zindonda o‘ltirgan kishi, hech bo‘lmaganda, o‘zining zindonda ekanini bilib turadir… Xayr, munisi mayli, xolajon, siz menga bir narsani aytib bering: otam nimaga bunday qildi ekan? Men bilsam nima bo‘lar ekan, a?

Momo. Unisini men bilmadim, qizim.

Yorqin. Xayr, siz endi otam tayinladi deb, otamdan qo‘rqib menga aytmaysizmi?

Momo. Men otangdan emas, undan kattarog‘idan ham qo‘rqmayman. Men yosh xotin emasman, men yoshimni yashagan, oshimni oshagan xotinman, men nimadan qo‘rqay?

Yorqin. Qo‘rqmasangiz nimaga aytmaysiz?

Momo. Otangni gapiga rioya qilaman, qizim, uning hurmatini qilaman.

Yorqin (tez). Uni hurmat qilaman, deb menga zulm qilasizmi?

Momo. Qanday zulm?

Yorqin. Otam, o‘z otam bo‘lib turib ketgan yerini mendan berkitadir, bu menga zulm qilgani emasmi?

Momo. Xayr.

Yorqin. Otamning zulm qilganiga unab, ko‘nib turganingizdan keyin, siz ham o‘sha zulmga qo‘shilasizmi, yo‘qmi? Qo‘shilasiz! Siz ham zulm qilasiz! (Jim.) Yana tag‘in, men seni o‘z qizimday ko‘raman, falon deysiz… (Arazlab boshini quyi soladir.)

Momo. Qizim, jon qizim, o‘zingni xafa qilma! Aytsam ayta qolayin. Lekin, aytganimdan keyin «xafa ham bo‘lmayman, g‘azab ham qilmayman» deb ilgari so‘z berasan.

Yorqin (kulimsirab). Xayr, so‘z berdim.

Momo. Bo‘lmasa aytay: otang xon qo‘shinining oldiga tushib urushga ketdi.

Yorqin (hayron). Urushga? (Bir oz jim.) Qanday urushga? Kim bilan urushishga?

Momo. Unisini so‘rama, qizim.

Yorqin. Unisini aytmasangiz, bari bir, menga hech narsa aytmagan bo‘lasiz-da!

Momo. Nimaga qizim: Otangning qaerga-nima uchun ketganin aytdim-ku?

Yorqin. Uni siz aytmasangiz hams bilar edim.

Momo. Qanday bilar eding, oyim qizim?

Yorqin. Otam-o‘sha otam, xon-o‘sha xon bo‘lgandan keyin, albatta, odam o‘ldirgali ketadir-da! Qo‘ying, aytmay qo‘yaqoling, xolajon. (Bir oz jim.) Qanday otaning qizi bo‘libman, tangrim. Hunari-go‘rkovnikidan yomon!

Momo (qizning og‘zini to‘sib). Hoy qizim, nimalar deyapsan? O‘z otang to‘g‘risida-ya? Uyat emasmi? Voy sho‘rim qursun-e…

Yorqin. Qo‘ying xolajon, bir hovuch, bir to‘da «kattalar» deb har qadam, joyni go‘r kavlab yurish yaxshimi? Po‘latning o‘sha kechasi aytgan gaplari hali ham qulog‘imdan ketmaydir. O‘sha topda o‘likday qotib, dam chiqarolmay qolgan otam… Yana beva-bechorani qon-qora qaqshatqali ketibdir! Voy, voy… (Ko‘zdarini qo‘li bilan to‘sib.) Po‘latning qo‘lidagi suyaklar-e!.. Kechalari tushlarimda ham o‘shalarni ko‘rib chiqaram… Po‘lat bir ish qildi, bir gaplarni aytdiki, odam bo‘lsa chidab turolmaydir. Axir, otamning o‘zi ham o‘likday qotib qolgan deyman-a? Po‘lat o‘t bo‘lib yonib ketibdir, hadeb gapiradir, gapiradir, xolos…

Momo. O‘sha gapirgan gaplari, hovliqishi, betoqatligi mana bukun boshiga balo bo‘ldi.

Yorqin (besaranjom). Nima balo bo‘libdir? Qanday baloni aytasiz?

Momo. Qum, cho‘llardagi eng yomon, o‘z fuqaro o‘g‘rilariga bosh bo‘lib olib, yurtni besaranjom qilib yotgani yaxshimi?

Yorqin. Qandini yesun! O‘g‘rilarga o‘g‘ri bo‘lib bas kelmasa, qanday bas kelib bo‘ladir? Tangri bersa, yurt hammasi o‘shanga ergashib ketib, mana bu o‘rdadagi o‘g‘rixonani to‘zitsalar nima deysiz? Yomon bo‘ladirmi?

Momo. Jonim qizim, (kulib) sen «yaxshi bo‘ladir» degan ish sira yomon bo‘lmaydir. Lekin ish, o‘sha sen xohlaganday bo‘lmaydi-da…

Yorqin (qiziqib). Nimaga bo‘lmaydi deysiz? Qaerdan bildingiz?

Momo. Rost aytasan, qizim: mundan bir-ikki hafta burun hamma yurt, barcha qishloq Po‘latning yo‘liga kirib qolgan edi. Xonimiz, axir, uch marta qo‘shni yubordi, hammasi ham tumtaraqay bo‘lib, to‘zib ketdi.

Yorqin. Ming marta qo‘shin yuborsa ham yana tumtaraqay to‘zib kelsa nima deysiz?

Momo. Yo‘q qizim, bu safar xudo xohlasa xonning qo‘shini ularni tumtaraqay to‘zdirib keladir. Munga, ishonib tur, qizim. Innaykin: senga har qancha og‘ir bo‘lsa ham «xonning qo‘shini zo‘r kelsun» deb xudodan tilab tur.

Yorqin. Nimaga? Nimaga axir? Nohaq haqqa zo‘r kelsun deb tilaymi?

Momo. Yo‘q qizim, endi gapni ochib ayta qolayin: otang Po‘latga zo‘r kelsun, deb tilagil!

Yorqin (birdan o‘zgarib, tang qolib). Aytdim! Aytdim! (Jim.) Otam yana… yana o‘sha go‘rkovligiga boribdir-da! (Jim, birdan.) Xolajon, qo‘rqib ketayotibman! (Mahkam Momoni quchoqlar, jim qolurlar. Bir ozdan so‘ng.)

Momo. Qizim, kecha otangdan sevinchli bir xabar kelgan edi.

Yorqin (yana qiziqib). Nima gap ekan?

Momo. Senga og‘ir bo‘lsa ham, qizim, ota hurmati bolanikidan ortiqrog‘ bo‘lgani uchun sevinchli deb aytdim.

Yorqin (shoshgan). Ota hurmati deb meni o‘ldiraturganga o‘xshaysiz? Mayli endi, xabarni ayting.

Momo. Hech gap yo‘q, tegishib aytdim…

Yorqin (birdan baqirib). Xola!!!

Momo. Ha, nima gap, qizim? Muncha bebardoshlik? Unchalik vahimaga arziyturgan gap emas.

Yorqin. Nima gap axir?

Momo. Otang salomat ekan, senga duo debdir, «Xolasi debdir, peshonasidan, debdir, mening uchun bir o‘pib qo‘ysun» debdir…

Yorqin (yana baqirib). Xola!!!

Momo. Ha, qizim, bu nimasi? Menga qara, ranging o‘chib ketdi-ya. Nima bo‘ldi? (Silab siypaydir.)

Yorqin (bir oz jim, so‘ngra sekin). Bu bilan bo‘lmaydir… Bu aldash bilan meni battar qiynaysiz… Otam tomondan nima xabar bo‘lsa to‘g‘risini aytib berasiz… Po‘lat to‘g‘risida ham nima gap bo‘lsa, hech bir berkitmasdan aytib berasiz. Men munday aldashlarni sira ko‘tarolmayman… Qayta, o‘sha haqiqatni bilsam, og‘ir va qiyin bo‘lsa ham o‘sha durust… Meni aldamang, rost gapni aytib bering… (Yana baqirib.) Endi aldashlarga bardoshim qolmadi!

Momo. Aylanay qizim, men ham qanday qilay: ikki o‘tning o‘rtasida qoldim! Bir tomonda-otang, bir tomonda-sen… Otang 35-40 yildan beri menga tuz beradir, o‘shani halollash kerakmi, yo‘qmi?

Yorqin. O‘sha tuzning o‘zi haromdan kelgan bo‘lsa… Yana ham halollashmi? Shuncha yil qilgan xizmatingiz-chi? U-halollash emasmi?

Momo. E… qizim, otang bergan non-tuzning oldida mening xizmatlarim xizmatmi?

Yorqin. Endi halol-haromni surishtirib ketib, xabarni aytmaysizmi?

Momo. Aytdim-ku, bolam?

Yorqin (yana baqirib). Xola! Aytmasangiz bo‘lmaydir, bo‘lmaydir, bo‘lmaydir!

Momo. Uh-h… Bolam, bolam! Qaerdan ham men senga shu xabar o‘lgurni gapirib qo‘ydim… Endi aytmasam bo‘lmaydi, shekilli. Rostini ayt deysan, rostini aytsam, xabar juda qayg‘uli xabar…

Yorqin. Har qanday qayg‘uli bo‘lsa ham aldashday emasdir, ayta bering.

Momo (bir oz jim.) Otang borganidan beri Po‘latning ishi tanglikka tushib qolibdir…

Yorqin (achitib). Ajab bo‘libdir! Juda yaxshi! Innaykin?

Momo. Innaykin: hozir qishloqilar unga ko‘maklashgali kelmay qo‘yibdirlar…

Yorqin. Innaykin?

Momo. Innaykin: o‘zining yigitlari ham bo‘shashib qolgan emish… Innaykin: yaqin o‘rtada yarash bo‘lsa-yu, Po‘lat boshqa mamlakatga o‘tib ketsa kerak emish…

Yorqin. Shumi sevinchli xabar deganingiz?

Momo. Shu qizim, shu.

Yorqin (o‘ylanib ketar). Chinakam sevinchli xabarlar… Po‘latning yengilgani rost bo‘lsa… Boshqa mamlakatga o‘tib ketadirmi, qoladirmi, o‘ladirmi-bari bir! Nohaqlikka zo‘r kela olmaganidan keyin, albatta, o‘lgani yaxshiroq…

Momo (Yorqinga tikilgan, og‘ir). O‘lgani yaxshiroq… (Jim bo‘ladirlar. Momo yana kitob o‘qishga boshlar. Yorqin sekingina yonboshlab bir nuqtaga tikiladir. Bir ozdan so‘ng og‘ir xayol bilan boshini ko‘tarib qilichga tikilib qoladir. Birmuncha vaqtdan keyin uyqudan uyg‘onganday bo‘lib).

Yorqin. Xolajon, xiyla vaqtdan beri qilich o‘yini o‘ynab ko‘rganim yo‘q, hozir juda qilich o‘ynagim kelgan edi. O‘ynashaturgan odam yo‘q: Po‘lat ham ketdi, otam ham.

Momo (kitobdan ko‘zini ololmay). Qanday qilaylik, jon qizim, man qilich o‘yinini bilmasam?

Yorqin (yalinganday). Qorol bola-chi?

Momo. Qaysi qorol bola?

Yorqin. Oti nima edi? (Eslab.) Ha, Yo‘lchibek-chi, Yo‘lchibek.

Momo. Aygancha, u yigit qilichbozlikni biladir-a? (Ko‘zi kitobda).

Yorqin. Po‘latcha, otamcha bilmasa ham… Menimcha biladir.

Momo (kitobini yopib kulimsirab). Sencha bilsa, otangdan ham, Po‘latdan ham yaxshi bilar ekan-da?

Yorqin (kulimsirab, yasama taʼzim bilan). O‘sha yigitni chaqirishlikning iloji bormikan?

Momo. Kimni? Yo‘lchibeknimi? Endi sendan berkitaturgan gap qolmadi, chaqirsam bo‘lar. (O‘rnidan tura boshlab.) Qilich o‘ynaging keldimi?

Yorqin. Juda!

Momo. Xayr, bo‘lmasa men borib bir xabar olay-chi, qani… (keta boshlaydir.)

Yorqin. Agar bo‘lsa bir yo‘la qilichini ham olib kela bersun. Qilichi bo‘lmasa otamning qilichlaridan bittasini o‘zingiz ola chiqing. (Momo chiqadir. Orqasidan.) Shoshmang, xola! Aytgancha, otam qaysi qilichini taqib ketdi?

Momo. Otang sadaf soplikni taqib ketdi. Qalqonni bo‘lsa o‘sha yoqdan olib kelgan edi.

Yorqin. Feruzako‘z soplik qilichi shu yerdami?

Momo. Shu yerda bo‘lsa kerak.

Yorqin. Bo‘lmasa o‘shani olib chiqing, qalqonlar bo‘lsa hammasi shu yerda ekan, qaysi bittasini bo‘lsa ham ola bering.

Momo (chiqa boshlab). Aytgancha, qorolni bu yerga chaqirsam, darvozaga kimni qo‘yaman?

Yorqin. Bu nima deganingiz? O‘lmas Botirning xizmatkorlari bitta xolosmi? Tashqari to‘la odam-ku!

Momo. Xizmatkor mingtayu, poyloqchi-bitta: otang tashqarini Yo‘lchibekdan boshqaga ishonmaydir, bolam…

Yorqin. Poyloqchi bo‘lmasa ham turaberadi. Ozgina vaqtga jin uradimi? Bora bering? (Xola chiqadir.) O‘sha tikilgan balo, o‘sha kelaturgan qazo menga kela qolsun; men o‘zim gaplashaman!

IKKINCHI MAJLIS

Yorqin yolg‘iz

Yorqin (o‘zicha). Bu dargohda O‘lmas botir yo‘qkim, uni o‘ldirmak qasdida kelsalar. Innaykin: O‘lmas Botir bu yurtda xudodan boshqa hech kimdan qo‘rqmaydir. Agar O‘lmas Botirning davlati va boyligiga qiziqqanlar bo‘lsa, kelsinlar, olsinlar, men bu yerda bo‘lsam hech kim egri qarayolmas! (Qilichni qo‘liga olib.) Agar sen bo‘lmasang edi, agar men sening tilingni bilmasam edim… Bu xotin boshim bilan qanday xorliklarni ko‘rmas edim? Istagan kishilariga berarlar, tilagan ishlarini qilurlar, meni qo‘g‘irchoqday o‘ynatar edilar. Ammo, bu bor… bu bilan birga bo‘lsam agar, xotinlikdan kelgan bo‘shangligimni hech qayda va hech narsa oldida sezdirmayman. (Momo kiradir.)

UCHINCHI MAJLIS

Yorqin, Momo

Momo (kirib). Ish katta.

Yorqin. Xo‘sh, nima bo‘libdir?

Momo. Xizmatkorlarimizning bukun aziz bir mehmonlari bor ekan.

Yorqin. Mehmon? Kim ekan u?

Momo (kulib). Bir kal…

Yorqin. Kal? Unday bo‘lsa qiziq odamdir?

Momo. Shunday bo‘lgani uchun aziz mehmon dedim-da.

Yorqin. Xayr, nima qilib o‘ltiribdirlar?

Momo. Kal boboy «ha» deb qovuz chalib, qiziq baytlarni o‘qib yotibdir.

Yorqin. Kulgi, xashchaqchaqlik ekan-da?

Momo. Juda.

Yorqin. Xola, beriroq keling! (Momo keladir. Erkalab.) Juda siqilib, qayg‘uga ko‘milib o‘ltirgan edim. O‘sha kal mehmonni shu yerga chaqirsak, bir oz qovuz chalib, sayrab bersa… Nima deysiz?

Momo. Qizim, men sening ko‘nglingni xursand qilish uchun har nimaga ham ko‘naberaman-u… endi…

Yorqin (ko‘ziga qarab). Endi-mendisi yo‘q! Menga aytib bering. Momojon: o‘zi yosh yigitmi? Qari kishimi?

Momo. Yosh yigit qaerda! Boya aytdim-ku: 60 larga yaqinlashib qolgan bir boboy, o‘zi ko‘rimsiz, xunuk, badbashara bir odam.

Yorqin. Bo‘libdir, bo‘libdir! Boring! Chaqirib keling!

Momo. (Yorqinning sochlaridan silab). Qizim, qorol bolalardan birortasi mabodo otang kelganda aytib-netib qo‘ysa?

Yorqin. Aytsa ayta bersin: otam meni Po‘lat bilan yolg‘iz bir yerda ko‘rganda ham o‘ldirib qo‘ymadi-ku?

Momo. O‘ldirmasa ham undan berisini qildi. Innaykin: o‘zi ham qanday kunlarga tushmadi, bolam?

Yorqin. Xayr, endi chaqirib bermaysizmi?

Momo. Chaqirib beramanu, qizim, endi…

Yorqin (teskari burilib). Qo‘ying, qo‘ying chaqirmang, sira keragi yo‘q. Meni qizim ham demang… Sizning qizingiz ham yo‘q. Bo‘ldi, bas!

Momo. Bo‘ldi, Yorqin… qizim…

Yorqin. Bo‘ldi, bas! Kerak emas!

Momo (o‘rnidan turib). Qo‘y, qizim, xafa bo‘lma. Men hozir chaqirib kelaman. (Keta boshlaydilar).

Yorqin (bir oz burilib). Qo‘ying, qo‘ying xola. Kerak emas! (Momo kula-kula ketadir.)

TO‘RTINCHI MAJLIS

Yorqin yolg‘iz

Yorqin (o‘zicha). Juda qo‘rqoq xotin-da! Otam eshitsa nima bo‘lar edi? Yeb qo‘yarmidi? Qorol bolalar emish… Yo‘lchibekmi bittasi? Uning ishi o‘z qo‘limda!.. (Yiroqlarga jim tikilib qarab qoladir. So‘ngra og‘ir.) Tog‘lar… Boshlari ko‘kka tegaturgan qorli tog‘lar! Ularning salqin, ko‘m-ko‘k, yonbag‘irlarida Po‘latning chodirlari tikilgandir. Po‘lat, Po‘lat… Baland tog‘larda, qirrali toshlar ustida kiyikday sakrab, sapchib yurgandirsan. Bilmadimki, hozir nimalar o‘ylaysan? Yovlarni, urushlarni, qo‘shin va botirlarni o‘ylanaturgandirsan… Nayzalar, qilichlar, o‘ldirgan va o‘ldirilganlarni o‘ylayturgandirsan… Lekin, meni, o‘zingning qilich yo‘ldoshingni, yoshlikdan sen bilan qilich o‘ynashib o‘sgan qadrdon yo‘ldoshingiz o‘ylamayturgandirsan! Men, faqat mengina ko‘nglimda sendan boshqaning yodini uyg‘otolmayman! Men ham sen qadar usta qilich chopar bo‘lib turib… qaerlarda qolib ketdim, a? Qo‘li bog‘liq qul kabi devorlar orasida… (Momo kiradi.)

BESHINCHI MAJLIS

Yorqin, Momo, Kal

Momo (kirib, Yorqinning xayolga berilib o‘ltirganiga bir oz qurulib qaragandan so‘ng). Qizim, nima xayollar bilan o‘ltiribsan? Mehmoning keldi!

Yorqin. Qani? (Kal kiradir.)

Momo. Ana. (Kular).

Kal (juda kulgili qiyofada, ikki qo‘lini ko‘ksiga qo‘yib, egilib salom beradir). Omonmisiz, poshshoxon?

Yorqin. Xudoga shukur, ota. O‘zingiz qalaysiz?

Kal (qiziq qiyofat bilan yaqinlasha turib). Otday!

Yorqin (kulib). Otdaymi, itdaymi?

Momo (Yorqinga sekin). Hoy, qizim, hoy!

Kal. Bo‘lmasa, soyayi davlatingizda itday!

Yorqin. Qachon kelib edingiz?

Kal. Almisoqda!..

Yorqin. Shunchadan beri biz bilmagan ekanmiz-da?

Kal. Bilishni xohlasangiz bilar edingizu, lekin, bilishni xohlamadingiz, shekilli.

Yorqin. Kishi har narsani bila bersa… Innaykin hamma dunyoda luqmoni hakim bo‘lib ketmaydimi? (Momoga.) Xola, otamning kelganlariga 1-2 hafta bo‘lgan ekanda? Nima uchun menga xabar qilmaydirlar?

Momo. Yo‘q, kechagina kelgan ekanlar.

Yorqin. Bo‘lmasa «almisoq»ning nima dahli bor?

Momo. U… kalchilik-da, qizim… (Kalga.) shunday emasmi?

Kal. Rost aytasiz, yanga. Lekin, «kalchilik» deganingiz bir oz o‘zingizga kamchilik! «Gulchilik» desangiz edi, albatta bo‘lar edi sevinchlik! (Kuladirlar.)

Momo. Ha, boring, gulchilik, gulchilik… Mening qizim tushunmagan-da, yosh emasmi…

Kal. Ha, hali juda yosh emaslarmi? «Yosh» degan bebosh bo‘ladir. Ayniqsa, yosh qizlar ko‘proq bebosh bo‘ladirlar. Shu uchun yosh yigitlar hammavaqt «bag‘ri tosh»lardan dod derlar-da… (O‘zicha.) Hali mening bilan gap boshlaganda suvday shovlab, o‘tday lovullab, chumchuqday chirillab, shamolday pirillab ketgan edilar-a… Yosh emish, yosh… yosh emas-«bebosh» (sekin) eri yo‘q, o‘ynash… (eshitdirib.) Ammaxon, qizingiz yosh bo‘lgani bilan dallaning keliniga o‘xshab keladirlar. Dallani bilasizmi? O’… Bog‘doddagi Qo‘ziboy yamoqchining o‘rtancha qizi bor-ku… ana o‘shaning ammasiga xola, xolasiga egachi, egachisiga bola bo‘ladir… Bildingizmi? Ana mana bu o‘zi yosh, so‘zi tosh, ko‘zi bebosh, qoraqosh, esi chosh, vosh-vosh qizingiz aslda bog‘dodlik ekan, shu uchun boya men gap boshlagan vaqtda «o‘lpon»dan tushib «luqmon»dan chiqdi-da! Barakalla, necha xirmon esi bor bu bolaning, faqat yig‘ib olaturgan dehqon kerak, dehqon!..

Yorqin (uyalib). Kal bo‘lmay o‘lsun! Xola, aytsangizchi, bir qovuz chalib, o‘qib bersin.

Momo. Hoy, siz mening qizimga bir qovuz chalib, g‘azal o‘qib bering!

Kal. Xo‘p, tasaddug‘ing bo‘lay, xo‘p!

Yorqin (kalga). Qovuzingiz qani?

Kal (darrov orqamachasiga burilib). Biz qovuzimizni orqamizga osib olamiz-da, oyimposhsha, Po‘lat o‘g‘ri bo‘lsa, laʼnat tavqini bo‘yniga osib olibdir…

Yorqin (birdan rangi o‘zgarib). Po‘latni siz ham bilasizmi?

Kal. U o‘g‘rini bilmagan kim bor? Kattadan tortib kichikkacha. Itdan tortib mushukkacha hamma biladir uni!

Yorqin (xayol surib turib). Shunchami?

Momo (kalga). Gapni ko‘p cho‘zmasdan chalaqoling!

Kal (qovuzni olib sozlaydir). Nima chalib, nima o‘qib bersam ekan?

Momo (Yorqinga yaqinlashib). Qizim, nimaga nafasing o‘chib ketdi? Ayt, nima chalib bersin?

Yorqin. Menga hech narsa kerak emas, bo‘ldi!

Kal. Xola, nima balo bo‘ldi? Oyimposhshaning ko‘ngillarida g‘am shamoli yurib qolibdirmi? Bo‘lmasa, biz ham do‘konni yig‘ishtiraylik. Bu yerda bozor olmayturganga o‘xshaydir. Xayr, mayli, bu bozor bo‘lmasa narigi bozor-da! «Chor bozorchi»ga bunisi bo‘lmasa, u boshqasi… (Javob kutganday qarab turadir).

Momo. Ko‘p gapirmasdan birorta yangi g‘azaldan o‘qiy bering!

Kal! Chalaberamiz, o‘qiy beramiz, lekin… (Sekin.) Oyimposhsha shaytonlab qolmasinlar, deyman…

Momo. Gapni cho‘zmasdan boshlang, tezroq!

Kal. Xo‘p, amma, sadag‘ang ketay, quling bo‘lay! (Boshini qashib, o‘ylanib.) Yangi g‘azal dedingiz… Endi bitta yangi g‘azalim bor, kecha erta bilan pishib, band bergan o‘zi… O‘shani o‘qiyman, bo‘lmasa. (Boshlar.)

(Cholg‘i)

Bek bo‘lishga, xon bo‘lishga, shoh bo‘lishga intilasiz, Po‘latjon o‘g‘ri! Aslingiz kim? Naslingiz kim? Kim bo‘lasiz? Gapiring to‘g‘ri!..

(Cholg‘i)

Bakabumburbang… bakabumburbang…

Bang… bang…

Yorqin (zarda bilan). To‘xta, kal! Bas, bo‘ldi! (Momo hayron.)

Kal (qovuzni qattiq «g‘iyt» etdirib, o‘sha «g‘iyt» tovushiga «xo‘p» so‘zini to‘g‘rilab to‘xtaydir). Xayr, mana to‘xtadik! Po‘lat o‘g‘rining taʼrifini eshitkali qo‘rqdingiz, shekilli. Lekin, Oyposhsha, ikki og‘izgina eshitsangiz bo‘lar edi. Muni aytgan odam juda rost aytkan. Po‘lat o‘g‘rini siz tanimaysiz… Men taniyman, juda yaxshi taniyman; bir yarim oydan beri birga edim… (Momo yana o‘tirib kitob o‘g‘igali boshlaydir.)

Yorqin (ishonmayroq). Po‘lat bilanmi?

Kal. Ha, xuddi o‘zi bilan.

Yorqin. Bo‘lmasa o‘sha bemaʼni g‘azallaringni qo‘yib turib, uning qilgan ishlaridan gapirib bersang bo‘lmaydirmi?

Kal. Juda yaxshi, poshsham! Uni, menimcha, bilaturgan hech kim yo‘q! Gapni mendan so‘rang! (Boshini qashib o‘ylanib.) Lekin… poshshaxon, u gaplarning orasida qancha baland-pasti, birmuncha udir-budiri, ha, anchagina yaxshi-yomoni o‘tadir… Endi o‘shalarni qanday qilamiz!

Momo (kitobdan boshini ko‘tarib). Kal o‘lgur, hech bir durust gaping yo‘q ekan-da; hammasi tikanli, hammasi achchig’-zahar gaplar ekan-da? Qo‘ya qol bo‘lmasa!

Yorqin (qattiq). Yo‘q, yo‘q! Xolajon, siz aralashmang!

Kal. Xolajoningiz aralashmayturgan bo‘lsalar, bu yerdan shamday qotib turishlaridan nima foyda bor? Bu yerdan chiqib tursinlar-da, u… nariga borganlaridan keyin, aralashmaslik o‘shanda bo‘ladir… Ha, innaykin, gapni ham juda tasbeh qilib chizib, o‘sal topib ezib yuborsak bo‘ladir… Unda o‘zimiz ham, xonposhsha, ming poshsha… Andisha xarxashalarini olib tashlaymiz-u… tez pishar bo‘lib olib… o‘tday qizib, buloqday sizib, gap-so‘z ko‘chalarini yalangoyoq kezib beramiz!

Yorqin. Po‘lat to‘g‘risidami, axir?

Kal. Ha-da, shohim!

Yorqin (Momoga erkalanib). Xolajon… Xolajon… siz jindakkina… (Momo indamasdan o‘rnidan turib keta boshlaydir.)

Kal (o‘zicha). «Jindakkina chiqib turing! Ha, jindakkina…» Boshlandi-ku, boshlandi-ku erkalik, boshlandi-ku lo‘lilik! Xulq ham deyman o‘zi, shu qizga xatm bo‘lgan ekan-da! (Momo chiqib ketadir. Kal unga taqlid qiladir). Ana xolangiz ham mayda bosib, yo‘rg‘alab ketdilar… Ketishini qarang, yurishini ko‘ring, bedana uyatli, qarg‘a sharmanda, hakka armonda. (Taqlid qiladir.) Marhamat, Oyimposhsha, biz tayyor.

OLTINCHI MAJLIS

Yorqin. Kal

Yorqin. Qani, gapir endi, Po‘lat to‘g‘risida nima bilasan?

Kal (yaqin kelib, har xil kulkili harakatlar bilan boshlab). Po‘lat to‘g‘risida emas, Po‘lat bilan O‘lmas botirning qizi Yorqinoy to‘g‘risida birmuncha narsa bilaman!

Yorqin (seskanib). Nima? Nima deysan? (O‘zicha.) Xudoyim, men qanday bir baloga yo‘liqib qoldim? (Kalga.) Yorqinoy to‘g‘risida?

Kal. Ha, Yorqinoy to‘g‘risida.

Yorqin. Yorqinoy degan kim ekan?

Kal (piqillab kulib). Hho… Hhhe… Yorqinoy, axir… Yorqinoy… (Birdan.) Hozir men sizga uning kimligini aytsam o‘zi eshitib qoladir-da!

Yorqin. O‘zi yo‘q odam qaerdan eshitsun?

Kal. Ha, rost-a, bu yerda, darhaqiqat, men bilan Yorqinoydan boshqa hech kim yo‘q-a…

Yorqin (jiddiy). Voy o‘lgur Kal, sen ko‘p narsadan xabardor ko‘rinasan. Yorqin deganing men ekanman, shundaymi?

Kal. Xuddi o‘zlari!

Yorqin. Xo‘sh, gapning o‘ziga kel: Po‘lat bilan mening to‘g‘rimda nimalar bilasan?

Kal. Nimalar deysizmi? (Boshlab.) U… anorzorning yonida bir kun kechasi bo‘lib o‘tgan ishlarni… Qumri degan qizning chaqib qo‘yishini… otalarining qilich ko‘tarib chiqishlarini… oraga odam suyaklari bilan eski arizalarning kelib tushishini… Po‘latning o‘sha yerdan qochib ketishini… O‘sha yerda sizning emas, Yorqinoy degan qizning ko‘ngli ketib yiqilib qolishini-hammasini, hammasini bilaman.

Yorqin (o‘zicha). Tangrim, nimalar eshitaman? (Kalga.) Bu gaplarni qaerdan eshitding?»

Kal. Tog‘dan-toshdan…

Yorqin (bo‘g‘ilib). Tog‘dan-toshdan gap eshitilarmidi, Kal o‘lgur?

Kal, Ha, unday bo‘lsa, «kimdan eshitding» deng! Men ularni Po‘latbekdan eshitdim.

Yorqin. Po‘latbekdan?.. Qachon?

Kal. Boya aytdim-ku: bir yarim oydan beri birgamiz, bir yarim oydan beri eshitib kelaman.

Yorqin. Hozir o‘zi qaerda?

Kal. Shu yerda, poshsham!

Yorqin. Gapingga sira tushunib bo‘lmaydir. Hali tog’-toshda deding, endi shu yerda deysan…

Kal. Ha, rost aytaman: ilgari tog’-toshda edi, hozir shu yerda.

Yorqin. Yana anglamayman! Shu yeri-qay yer?

Kal. Anglamasangiz, anglamaysiz ekan-da! (Qo‘li bilan ko‘rsatib.) U… ana shu yerda.

Yorqin. Oh, xudoyim, sira-sira tushunmayman! Ipini muncha chuvaltirasan, Kal?

Kal. Poshshaxon, bo‘yiga yetgan qiz bo‘lsangiz ham, ip eshishni bilmaysiz ekan-da? Xayr, mayli, xafa bo‘lmang, hozir tushuntirib beraman: Po‘lat sizning dargohingizdan chiqib ketgandan keyin qum cho‘llaridagi o‘g‘rilarga borib qo‘shildi, shundan keyin bir qur «Po‘lat o‘g‘ri» deb nom chiqardi (Sekingina.) o‘g‘ri deganda ham endi o‘g‘riki, o‘g‘rilarning adabini beraturgan o‘g‘ri… Hozirda bo‘lsa sizning otangiz ko‘p qo‘shin bilan borib, o‘rab qoldi. Endi ahvol yomon… Hozir otangizning qo‘liga taslim bo‘lmoqchi. Shunga endi o‘zi bilan otangizning o‘rtasiga sizni vosita qilib qo‘ymoqchi…

Yorqin. Tushuntirmay o‘l. Yana tushunmadim. Meni qanday qilib vosita qilar ekan?

Kal. Ipning u chigali juda yomon, uni men ham esha olmayman… Uni, o‘z og‘zidan eshitasiz. Men bo‘lsam… (Sekin.) sizni olib ketkali keldim. U sizni (Ko‘rsatib.) ana u yoqda, bir o‘rtog‘ining bog‘ida kutib turadir.

Yorqin. Shunday degil, Kal. Endi tushundim. Demak, seni qovuzchi qilib, hiyla bilan yuborgan Po‘lat ekan-da?

Kal. Ha, barakalla, topdingiz; aqlingizdan aylanay, poshsham!

Yorqin. Po‘latdan birorta nishon yo alomat bo‘lmasa, men har bir kelginchi-ketginchining so‘ziga ishona berarmidim?

Kal. Poshsham, adashasiz: men kelginchi-ketginchi emasman. Men, sizni olib ketgali kelgan katta bir elchiman. Sizni olmasdan ketmayman. Po‘latbekning non-tuzini yeganman, halol qilmasam, tinchlana olmayman, sizni ishontiraturgan bir alomat, bir nishon bo‘lmasa men ovora bo‘lib kelmas edim. Nishon bor, poshsham!

Yorqin. Qanday nishon u?

Kal. Tilla uzuk! (Teskari burilib qo‘lidan oladir). Mana, xuddi o‘ziniki! (Yorqin olib ko‘radir.) O‘xshaydirmi? U… Qoshining o‘rtasidagi kichkina chiziqni ko‘ring… Qoshning bir chekkasidagi mayda xatni ko‘rdingizmi? (Sekin.) Xudo biladir, Yorqin poshshaning o‘zlari bergan uzukmi, deyman?

Yorqin (sevingan, ko‘zlari kula-kula xayolga berilgandir). Gapirma, kal!

Kal. Yo‘q… siz bergansiz deganim yo‘q… Yorqin poshsha bergandir deyman…

Yorqin (xayol bilan). Jim! (Iljayib o‘ylanadir.)

Kal (sekin). Nima bo‘ldi, poshsham? Uzuk siz aytgan nishonga to‘g‘ri keladirmi, yo‘qmi? Nima dedingiz?

Yorqin (o‘yda, bir ozdan so‘ng birdan). Xayr, xuddi o‘zi… bo‘ldi! Qanday qilib boramiz?

Kal (sekin). Bo‘ldi dedingiz-a? Unadingiz-a? O-o… barakalla, dadil ekansiz!

Yorqin. Tez bo‘l, ayt: endi qanday qilib boramiz?

Kal (sekin). Siz shu hovlidan ana u… orqa tomon ko‘chaga o‘ta olsangiz bo‘ldi, men bu tomondan borib otni hozirlab turaman. Lekin erkak kiyimida chiqing.

Yorqin. U nimasi tag‘in? Men erkak kiyimi kiyib o‘ltiramanmi?

Kal. Erkak kiyimi kiyish ham qiyin ish ekanmi? Boshingizga bir qalpoq ilib, ustingizga bir chakman tashladingiz, bo‘ldi-da?

Yorqin. Xayr… ehtiyot ham zarur, qilich-qalqon-chi?

Kal. Ularning keragi yo‘q. Mening o‘zimda bor, o‘sha bas. Po‘latbek juda sakson tosh yo‘lda emas. Mana shu yerdagina, bir pasda borib qolamiz. Innaykeyin: Po‘latbekning hozirgi ahvoli bitta-yarimta qilich bilan tuzalaturgan emas… (Yorqin o‘ylab ketadir.) Menga ruxsat berasizmi, ketsam? (Jim.) Xayr bo‘lmasa, oyimposhsha, men ketdim. (Ketaboshlaydir.)

Yorqin (o‘ziga kelib). Hoy bebosh kal, qaerga? Yorqin (o‘ziga kelib). Hoy bebosh kal, qaerga?

Kal. Ruxsat so‘rasam indamadingiz, xayolingiz, nima balo, tog’-toshlarga uchib ketkanmidi? Bekni o‘ylagan bo‘lsangiz, arziydir, bemalol o‘ylaybering, men ketdim, (Chiqadir.)

Yorqin (orqasidan). Hoy esi pas, Kal, qaysi vaqtda uchrashamiz? Aytmading-ku!

Kal (qaytib). Ha, aytgancha-ya: ertaga mana shu vaqtlarda. Esni qarang-a, oyimposhsha-ya… Sho‘r daryodan ham o‘tib ketib qolibdir-a…

Yorqin (orqasidan). Po‘latga borib ayt, ertaga albatta ko‘rishasiz, de.

Kal (yana qaytib, shoshilish va past ovoz bilan). Ertaga albatta, ko‘rishasiz, oyimposhsha! Ertaga, albatta, ko‘rishasiz, ertaga, albatta, qovushasiz, ertaga, albatta, murodingizga yetib, maqsadning naq beliga tepasiz! (Yugurib chiqadir. Yorqin orqasidan kesak otib qoladir.)

ETTINCHI MAJLIS

Yorqin yolg‘iz

Yorqin (og‘ir o‘yda). Ko‘z oldimda hozir ikki narsa barobar ko‘rinib turadir: biri benihoya chuqurlik, jar, yana biri gullar-chechaklar to‘lib toshgan bir boqcha… (Jim supaga kelib o‘ltiradir.) Menda hozir aql degan narsa yo‘q! Aql, es, andisha… Mundaqa narsalardan hech bittasi qolmadi! Mening qoshimda birgina Po‘lat bor, uning qilich yalang‘ochlab, qalqon tutib turgan gavdasi bor. Po‘lat! Po‘lat! Zolim Po‘lat! Jallod Po‘lat! (Sekingina bosib Momo kiradir. Yorqinning so‘zlab turganini eshitib indamasdan, bildirmasdan tinglaydir.)

SAKKIZINCHI MAJLIS

Yorqin, Momo

Yorqin (Momoning borligini bilmasdan o‘zicha so‘zxlanadir). Marhamatsiz Po‘lat, shafqatsiz, bag‘ritosh Po‘lat! Sening uchun men har bir maʼquldan yuz o‘girib, har bir nomaʼqulga «xo‘p» deyman… ko‘rdingmi, bildingmi, bir Kal… bir iflos Kal…

Momo. Qizim Kal nima bo‘ldi?

Yorqin(cho‘chib). Oh xola, sizmisiz? (Shoshib.) Kalmi? Kal…(Birdan.) siz qayerda edingiz?

Momo. Men ichkarida edim.

Yorqin. Ichkarida deysizmi? Ichkarida nima qildingiz?

Momo (og‘ir, ezilgan, qiynalish bilan). Nima qilar edim, «Kal bilan bemalol dardlashib olsin qizim» deb o‘sha yerlarda yo‘qolib turdim… Qani qizim, nimalarni dardlashding?

Yorqin (o‘zini o‘nglab olib). E… Kal o‘lsun, Po‘lat to‘g‘risida birorta yangi gap aytarmikan desam… og‘ziga kelgan behudalarni jovradiyu… Innaykeyin quvlab yubordim.

Momo (og‘ir dam olib). Oh, qizim, mening bittagina qizginam; sen kimsan, nimasan, o‘zing bilasanmi? O‘ylaysanmi?

Yorqin (qo‘ramas). Men, yurtning eng katta botiri, eng obro‘li sardorining qizi… Yorqinposhsha bo‘laman! Ha, nima bo‘libdir.

Momo. Bugina emas: xonimizning bo‘lg‘usi kelini, xonzodamiz Tovxonbekning kelgusidagi yo‘ldoshi!

Yorqin (qah-qah otib). Ha-ha-ha-ha! Xonzodaning xotini emish!.. Tushingizni suvga ayting! Men, unaqa shahzodalardan mingtasini qator qilib chizib qo‘yganda ot-qorovulliqqa ham olmayman! Xola, xonzodangiz osmondagi yorug‘ yulduzga tega olur, qo‘lidan kelar, lekin, menga aslo, sira tega olmas.

Momo. Qizim, sen hali nima xayollarda yuribsan?

Yorqin. Xola, siz hali nima xayollarda yuribsiz?

Momo. Menda xayol-mayol yo‘q. Sen Xonzodamizniki bo‘lasan, boshqa gap yo‘q!

Yorqin. Qanday? Qanday? Axir?

Momo. Qanday-mandayi yo‘q. Sen otangning qizisan, otang shaxzodaga vaʼda bergan, urushdan keldimi, tangri tilasa, to‘y.

Yorqin. Ha-ha-ha-ha!

Momo. Kulma, qizim, ko‘p kulma, bir kun yig‘lab qolmagil! Bilasanmi, otang seni Xonzodaga bermak uchun ko‘p yerdan sovchilarni qaytarib yubordi. Bilasanmi, ana u Nishobsoyning begi bor-ku? Bu mamlakatda otangdan keyin eng katta odam o‘sha. Uning gapini qipchoq xon ham qaytarmaydir. Undan hamma mamlakat qo‘rqadir, hatto xonimiz ham qo‘rqadir… «Hayt!» desa bormi, mamlakat to‘z-to‘polon-da!

Yorqin. Xo‘sh?

Momo. Ha… seni Xonzodaga beraman deb, otang undan kelgan sovchilarni ham qaytarib yubordi.

Yorqin. Qaytarmasin edi, bersin edi, Xonzodangizdan ko‘ra o‘sha yaxshi edi…

Momo. Hoy, hay qizim… Hali sendan kelgan gap shumi? Gavhar bilan toshni ajratkunday ham aqling qolmadimi? Xonzoda nimayu Nishobsoy begi nima? Orada yer bilan ko‘k qadar farq bor. Xonzoda yosh, innaykeyin, yer yuzida bitta-yu bitta chiroylik yigit, Nishobsoy begi bo‘lsa 40-50 ga borib qolgan, otang tenglik huquq, nechta xotini bor odam… Xunuklikda u ham dunyoda bitta, hay qizim, hay…

Yorqin. Xola, nima desangiz deng, menga xonzodadan ko‘ra o‘sha bek yaxshi, ming-ming martaba yaxshi. Xonzodaga beraturgan bo‘lsangiz, Nishobsoy begiga «jon» deb, yalinib-yolvorib yurib tegaman!

Momo. Muncha yaxshi ko‘rsang, bor, o‘sha Nishobsoy begiga tegib olaqol! (Burilib keta boshlaydir.)

Yorqin. Tegaman, tegaman, rost, tegaman! Sovchi yuboring! (o‘rnidan turib.) Hoy xola, qaerga ketayotibsiz? Sovchilikkami?

Momo (burilmasdan). Ha, sovchilikka! Nishobsoy begining yoniga sovchilikka!

Yorqin (qattiq kulib). Ha-ha-ha! Mendan salom ayting! Sepini yaxshi qilsun, to‘yini katta bersun, joyini qalin solsun! Ertaga kechasi-mana shu vaqtda haligi Kalni «vakilota» qilib –birga keladir, deng! Ha-ha-ha!.. (Xola ketadir, bu supaning qirg‘og‘ida qarab qoladir.)

Parda tushadir$kitap$, 1724) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yorqin-oy', 'uz', 2, $kitap$Uchinchi parda$kitap$, $kitap$Bu parda o‘n majlisdan iboratdir

ARALASHADIRLAR

(kirish tartibi bilan)

Yorqin-burungiday

Nishobsoy begi-xunuk, qo‘pol, to‘ng, mag‘rur.

Kal-Nishobsoy bog‘ining odami. Burungiday hirsli bir odam-50 larda.

Ikkinchi parda bilan uchinchi parda orasida bir hafta.

Nishobsoy begining boqchasi. To‘rida qalin, guldor, baland eski devor yiroqdan ko‘rinadir. Daraxtlarning orasida kichkinagina bir supacha. Ustida gilam, ko‘rpa-to‘shak, po‘stak va boshqalar.

Kunduz. Supachani quyoshning tig‘laridan qari, qalin daraxtlarning shoxlari va barglari saqlaydirlar. Ko‘lanka, vaqt kechga yaqin.

Hech kim yo‘q. Jimlik. Bir ozdan so‘ng Yorqin kelib chiqadir.

BIRINCHI MAJLIS

Yorqin yolg‘iz

Yorqin (xafa, parishon, ezilgan bir holda chiqib keladir-da, uyoq-buyoqni yaxshilab qarab olgandan so‘ng darmonsizgina supachaga o‘ltirib, og‘ir gapiradir). Po‘lat deganda har narsadan kechaturgan bo‘lib qolibman. Po‘lat uchun har bir halokatga yugurib boraturgan holga kelibman. Bir Kal, bir iflos Kal keldi-da, to‘rt og‘iz so‘z bilan avrab, olib chiqib ketdi. «Po‘latning yoniga olib boraman» deb aldab, mana bu qonxo‘rning qo‘liga keltirib berdi. Men o‘zim emas, hatto otam ham muning sovchilarini qaytarib yuborgan edi. Xonzodaga, shunday chiroylik yosh yigitga tekkali unamasdan bukun mana… kimning qo‘liga kelib tushdim? «Po‘latning yoniga boraman» degan xomxayol bilan xolamga nimalar dedim-a? «Nishobsoy begiga tegaman, borib ayting: joyni qalin solsin, ertaga kechasi o‘zim boraman!» dedim-bu gaplarim xolam bechoraning yuraklarini qopqora qon qilgandir. «Joyni qalin solsin» deb xolamga achchig‘ qilgan edim, «Xonzodangizdan o‘sha Nishobsoy begi ming martaba yaxshiroq» degan edim… Endi, uning panjasiga kelib tushganimdan keyin mundan ko‘ra Xonzoda yaxshi edi deb qoldim… (Jim.) Yo‘q, Yo‘q! Xonzoda ham qursin, bek ham! Po‘lat, Po‘lat… Yalangoyoq, o‘g‘riboshi Po‘lat kerak! (Jim.) Po‘lat deyman, Po‘lat uchun yonaman. Ammo, kimning panjasida turganimni o‘ylasam qo‘rqib ketaman! Rangini ko‘rgunday bo‘lsam yuzimda qon asari qolmaydir, yuzim oppoq paxtaday bo‘ladir. U jallod bo‘lsa sira parvo qilmasdan, menga, xuddi o‘z xotiniday muomala qiladir. Tortinmaydir, to‘ppa-to‘g‘ri ustimga bosib kelaberadir, «Oyimposhsha» deydir, kuladir… Kulmay o‘lsun, kulganda ham alvastilarday yovvoyi kuladir… (Jim.) Kelganimga mana bukun uch kun bo‘ladir; shu uch kunning orasida har yo‘l bilan meni unatishga harakat qilib ko‘rdi; ko‘z yoshi bilan, jinnilik bilan, unamay keldim. Endi bu berahim, albatta, kuchlash yo‘liga kiradir. Kuchlasa, har nima qilsa qo‘lidan keladir. Men, u bilan olisholmayman, yengilaman… Yolg‘iz men, kuchsiz men… (Xayolat bilan.) Agar… agar bitta qilich bilan qalqon bo‘lsa, men bu yerdan qutilar edim! Yigirma, o‘ttiz, yuz kishi kelsa ham so‘z bermas edim! Yo‘q… yo‘q… bir pichoq, bir temirtak ham yo‘q… (Jim.) Shu kecha muqarrar qilib qo‘ygan o‘ylarim yaxshi, o‘shanga qarab ish qilmoq lozim. Kalning o‘zginasini yo‘lga sololsam ham marra meniki. (O‘ylanib ketadir.) Yiroqdan odam tovushlari; birdan uyg‘onganday bo‘lib. (Kelarlar! Turib qarab.) Kimlar u? Ha… biri bekning o‘zi, biri… ha… Kal o‘lgur ekan. Bek hozir meni chaqirib, yana gapga solsa kerak. Agar ish o‘ngidan kelib qolsa, bir boshini yer edim-a, bu qonxo‘rning! (Jim.) Eng avval kalning boshini aylantirish kerak bo‘ladir. (Chiqib yo‘qolar. Tashqaridan tovush: «Xizmatni katta qilding, katta xizmat qilding, Kal! Bergan non-tuzimni halol qilding!» Shu so‘zlarni aytib Nishobsoy begi kiradir, yonida Kal. Tevarak-atrofga qaramasdan to‘g‘ri kelib supachaga o‘ltiradirlar).

IKKINCHI MAJLIS

Bek, Kal

Bek. Kal, katta ish qilding, juda katta ish qilding. Xonzodalarga loyiq bo‘lgan bir qizni keltirib berding.

Kal. Qush uyasidan uchdi, sizning qafasingizga kelib tushdi; yozga aylandi qishingiz, lekin… qafasdagi qushni salomat saqlashlik endi sizning ishingiz! Begim!

Bek (kulib). Ha, albatta.

Kal. Nishobsoy begi degan kishi juda katta. Aqlda, ishda, farosatda xonimizning qoshida sizning obro‘yingiz juda baland, lekin, O‘lmas botirniki-gapning rosti-siznikidan ham nechand… ha, agar bir kishi chiqib, sizning obro‘yingizga iliqib… bir og‘iz bir narsa, deb qo‘ysa bormi?.. Siz va bizga keng dunyo ham tormi… ehtiyot bo‘lish kerak, o‘zingiz ham juda ziyraksiz, begim!

Bek. Bu sirni sen-mendan boshqa yana kim biladir?

Kal. Sizdan-mendan boshqa, olaqashqalar yana bor, hammasi sizga qadrdon, bizga yor… biri-haligi terak dovon, yaʼni… novcha polvon, yana biri kampir bola, yaʼni… ichkaridagi oqsoch xola…

Bek. Yaxshi. Ularning ishini o‘zim tugataman!

Kal. Aylanay begim, xayr xachir kiyigim, qanaqasiga tugatasiz? Bizga ham jindak bayon etasiz.

Bek. Qanaqasiga bo‘lar edi? (Ishorat bilan bosh kesdirishni ko‘rsatib.) Mana munaqasiga!..

Kal (orqasiga tisarilib ketib). Bek!

Bek. Og‘zingni ochma! Bas! (So‘zni burib). Qani, gapirib ber endi. Qanday olib kelding? Kechagi gaping chala qolib edi.

Kal (duduqlanib). Ke… Ke… kecha nima deb edim. (Jim.) Ha, boqchada ko‘rishganlarimni aytib bergan edimmi?

Bek. Yuraging qursin… Kal, muncha qo‘rqasan? Ranging o‘chib ketdi-ya, uyat emasmi kap-katta odam? Xayr, gapingni boshla! Kecha uzuk bergan joyga kelib eding.

Kal (o‘zini to‘xtatib olib). Ha, Po‘latning uzugini berdim. Darrov ishona qoldi. Ertasi kuni kechasi orqa tomondagi darichadan chiqdi, ot tayyorlab turib edim, minib kelaberdi. Birmuncha yo‘l yurib tong yorisha boshlagach, «Kal o‘lg‘ur, aldading shekilli!» dedi. Men yana aldab-suldab olib keldim-da, yarim yo‘lga kelgandan keyin bir qishloqda-birovnikiga kirib qittak suv ichib chiqdim. O‘sha joydan bir bahona topdim: «Po‘lat nariga jilibdir, kelsalar orqamdan borsinlar deb tayinlabdir» dedim. Shu bilan aldab-suldab buyoqqa olib keldim… mana shu xolos!

Bek. Uzukni ko‘rgan hamon ishonib kelaberdi degin!

Kal. Ko‘rdiyu ishona qoldi.

Bek. Uzukning xizmati katta bo‘libdir-da?

Kal. Qo‘lga tushirish ham oson bo‘lgan emas, begim.

Bek. Unisini bilaman. (Jim.) Po‘lat o‘g‘rining ishqi ham deyman, qizning toza jigar-bag‘ridan urgan ekan-da, a?

Kal. Shuni aytaman, begim.

Bek. O‘lmas botirday odamning qizi shunday yengil, beandisha bo‘ladir deb kim o‘ylay oladir?

Kal. E… begim, qiz beandisha emas; qizda gap ko‘p. U ishlarning hammasi o‘sha ishq o‘lgurning kuchliligidan… O‘zingiz aytganday, jigaridan urgan bo‘lsa nima deysiz? (Bir oz o‘ylab.) Begim, bu buyum juda bebaho. Nodir buyum… Shunday bo‘lgandan keyin muni saqlash ham juda qiyin bo‘ladir. O‘lmas botir mardlar maydonida xonni deb o‘g‘rilar bilan solishib yotibdir. Agar qulog‘iga chalinguday bo‘lsami? Xudo saqlasun!

Bek (birdan sevinib ketib kibr bilan). E… Kal, sening hech narsadan xabaring yo‘q. U buyumni saqlash uchun men shunday tadbirlar qilganmankim, bir o‘zim bilaman-u, bir xudo biladir. Aytgancha Toshloqboy keldimi?

Kal (o‘ylab). Kelib edi, shekilli.

Bek (achchig‘lanib). «Shekilli»ni qo‘shmay gapir. Kelganmi, yo‘qmi?

Kal. Qaerga ketib edi o‘zi?

Bekt Astaʼfurulloh! Sening u bilan ishing bo‘lmasun: kelganmi, yo‘qmi?

Kal (o‘ylab). Ha, kelgan ekan, kelgan!

Bek. Aniq bilasanmi?

Kal. Aniq bilaman, endi esimga tushdi. Bukun tongga yaqin qorovul darvozani ochayotib «Toshloq, senmisan?» deb so‘ragan edi.

Bek (xursand). Ha, bo‘libdir, bo‘lmasa, endi O‘lmas botir qizi to‘g‘risida xotirjam bo‘lsak bo‘ladir. (Kal hayron.)

Kal. Endi boyagi (Qo‘li bilan ko‘rsatib), mana «munaqasi» bo‘lmaydimi?

Bek (yovvoyi kulib). U o‘z yo‘lida bo‘la beradir. Haligi ish «O‘lmas botir sirdan ogoh bo‘lmasun» deb qilingan tadbir; bu «munaqasi» sirdonlar sirni fosh qilib qo‘ymasun deb qiling‘usi tadbir… Hammasi o‘z yo‘lida, sen bu ishga aralashma! Sen katta xizmat qilding, halol xizmat qilding, barakalla senga!

Kal. Xizmatni-ku halol qildim-a… Lekin, haromi endi chiqaturganga o‘xshab qoldi-da! (O‘zicha.) Bormay o‘layin, shu ishni qilmay o‘layin!

Bek. Yana nimalar deb g‘udranasan, Kal?

Kal. Ikki kishining qoni behuda to‘kiladir-da…

Bek (jerkib). Jim! Jim! Bo‘lmasa sening bilan mening qonim to‘kilsinmi? Ha, ehtiyot bo‘l Kal, bu sirni sen ham bilasan, sening ham qoning to‘kilib qolmasin!

Kal (zo‘rg‘a, yasama botirlik bilan). Mayli… mening qonim to‘kilsa sadqai sariga… Boshqalarniki to‘kilmasa yaxshi bo‘lur edi.

Bek. Menga aql o‘rgatma, Kal! Men o‘z ishimni bilib qilaman. Kal, sen menga qiz to‘g‘risida gapir! Muni nima qilaman endi? Gapga sira unamaydir-ku? Ming xil yo‘l bilan aylantirib ko‘rdim, yig‘laydir, ko‘piradir, toshadir xolos! Nima qilay, endi kuch bilan yanchayinmi? Uch kungacha xo‘p yalindim, yolvordim, qo‘rqitib ham ko‘rdim, aldab ham ko‘rdim, bo‘lmadi. Endi sabrim tugadi, nikohga rozi bo‘lmasa, benikoh ham qo‘l uzataman!..

Kal. Begim, men sizning bir itingizman; eng kamtarin, eng pastarin bir itingizman… «Ma!» desangiz kelaman, «ket!» desangiz ketaman. Lekin, har nima bo‘lsa ham yoshim sizdan ulug‘roq, dunyoni sizdan ko‘ra ko‘proq ko‘rganman… Mening nasihatimni ham tinglang: qizga zo‘rlik qilmay turaturing, yaxshi gap bilan ham unutamiz. Siz hozir chaqirib olib yumshoqlik bilan bir aytib ko‘ring, ko‘nmasa men ham gapiraman. Ha, shunday qiling, begim! Kichkina odamning qizi emas, O‘lmas botir, axir, maʼlum. Shirinlik bilan, rozi-rizolik bilan bo‘lsa, keyincha O‘lmas botir ham inday olmay qoladir. Qiz o‘zi o‘z roziligi bilan sizning qo‘yningizga kirgandan keyin bir ota emas, ming ota ham jim qola beradir. O‘lmas botirday odam ham o‘shanday vaqtda damini chiqara olmay qoladir. Men bukun emas, ertani o‘ylayman, begim!

Bek (o‘ychan). Rost aytasan, kal! Gaplaring maʼqul, mayli yana bir oz bardosh qilaylik. Lekin qiz sira unamasmi ekan deyman?

Kal. Sizga unamay kimga unasin? Darrov uch kunning ichida unab qo‘ysa yaxshi bo‘ladirmi? Bir hafta, yarim hafta… bir oy, yarim oy…

Bek. Po‘lat o‘g‘riga nima uchun bir kechadayoq unab qo‘ydi?

Kal (kulib). E… begim, boya o‘zingiz aytganday «jigar-bag‘ridan ursa» nima qilsin?

Bek. Oh! Jigar-bag‘ri qursin! Bor, bor, tez topib kel! Yana bir nasihat qilib ko‘ray!

Kal. Ha, barakalla, shunday bo‘lsun begim. Men hozir topib kelaman! (Chiqadir.)

UCHINCHI MAJLIS

Bek yolg‘iz

Bek (jim, o‘ylanadir). Sir bilganlardan ikkitasining boshi ketar emish-da, bittasiniki qolar emish. Kal o‘zi, yaxshi kishi. Yaxshi, halol xizmatkor. Bergan non-tuzni hech harom qilmaydir. Yo‘q, Kal o‘z qilgan ishini o‘zi buzmas! (Jim.) Qani, qiz endi nima der ekan? Bu safar ham o‘zim yaxshilab aytib ko‘raman. Yumshasa, yumshadi, yumshamasa Kalning o‘zini ishga solaman. U bilan ham bo‘lmasa… Innaykin ayab o‘tirmayman. «Qizning nozi qachongacha?» derlar… Keyin noz qilolmay qolalar. (Jim.) Otasi katta odam, obro‘lik odam, undan hayiqish kerak edi. Lekin, men xiylani shunday joyiga qo‘ydimki, O‘lmas botir qizini ikki qo‘llab emas, to‘rt qo‘llab menga tutadir! Qiz ham mening to‘g‘rimda otasiga yaxshi gapdan boshqa hech narsa ayta olmaydir, aytsa ham otasi ishonmaydir. Bu tarafdan ham xiylani o‘rnatqanman. (Bir oz jim.) Ming yoqdan aylantirib kelganda ham qiz meniki! (Eslab.) Toshloqboy berib kelibdir. Ertaga endi ikkinchi xatni yozib yuborsam ham bo‘ladir. To bu xat borguncha Po‘lat o‘g‘rining ishi ham tugab qolar. Innaykin, xudo xohlasa, to‘y… (Tashqaridan Kalning tovushi: «Oyimposhsha, siz mening xudo bergan qizimsiz, ko‘ksimda kulgan yulduzimsiz, qo‘limga qo‘ngan qunduzimsiz, yayrab yurgan qo‘zimsiz, uchib o‘ynagan qo‘ng‘izimsiz, qarab turgan ko‘zimsiz, qizarib turgan yuzimsiz, to‘kilib turgan so‘zimsiz, mana bu bek o‘g‘liga sovg‘a qilib olib kelgan yuzimsiz…» shu so‘zlar bilan Yorqinni oldiga solib Kal kiradir.)

TO‘RTINCHI MAJLIS

Bek, Kal, Yorqin

Bek (Kalning gaplari nashʼa qilib o‘ltiribdir; Yorqinga joy ko‘rsatib).

Yorqin (o‘ychan ko‘rinadir). O‘ltira bersinlar, begim, men mana shunday turaman. (Bir chekada yerga qarab adabli turadir.)

Bek. O‘ltursangiz bo‘lar edi, Xonposhsha. Men siz bilan bukun xushchaqchaq qilib so‘zlashmoqchi edim.

Yorqin (bir oz dadil). Begim, xushchaqchaq qilib janoblari so‘zlashadirlarmi. (Kalni ko‘rsatib.) Yo bu kishimi?

Kal (qizga xo‘mrayib qarab, o‘zicha). Ha, qiz o‘lgur, ishni buzding. Meni shu suhbatdan mahrum qilding! (Pitillab qoladir.)

Bek (zavqlanib). Ha-ha-ha-ha-ha-ha!… Xo‘p, xo‘p Oyimposhsha, xo‘p. (Kalga ishora qiladir, Kal xohlamasdan-g‘udranib chiqib ketar.)

BESHINCHI MAJLIS

Bek, Yorqin

Bek (xursand). Ana Oyimposhsha, Kalni ham haydadim, aytganingiz bo‘ldi.

Yorqin (dadil). Kalingiz shunday narsaki, uni chaqirish ham qiyin. Haydash ham… (O‘zi borib qarab kelar.) Durust ketayotibdir, sizning buyrug‘ingizga yaxshi itoat qilar ekan.

Bek. Mening buyrug‘imga bo‘yin egmayturgan hech kim yo‘q, hamma bo‘yin egadir. Faqat, bir siznigina gapimizga unata olmadik.

Yorqin. Nima amrlari bor edi?

Bek (yana joy ko‘rsatib). O‘ltursangiz-chi, Xonposhsha!

Yorqin. Qulliq begim, o‘ltirabersinlar, O‘lmas botir bizga ozroqqina adab ham o‘rgatib edi. (Bir oz jim.) Menga yana bir martaba aytib bersalar: bizga nima amrlari bor edi?

Bek. Men sizni halol yo‘ldosh qilaman, degan edim.

Yorqin (birdan rangi o‘chib, dadillashib). Begim, orada bir mone’ bor.

Bek. Oyimposhsha, qanday monʼedir u? Har qanday mone’ bo‘lsa ham men uni oradan olib tashlayman.

Yorqin. Mone’ deganim bir andishadir. (Jim.) Begim, menda katta bir andisha, birovlarning andishasi bor.

Bek. Kim ekan u «birovlar» deganingiz? (Kulib.) Tog‘ kiyigi emasmikan?

Yorqin. Bog‘da bo‘lgan bir odam, albatta, tog‘ni o‘ylaydir demakchilarmi?

Bek (o‘zicha). Gapni qarang, gapni… (Yorqinga.) Sizdagi andisha tog‘ kiyigining andishasi bo‘lsa kerak, albatta?

Yorqin. Ovchining ro‘baro‘sida turgan kiyik o‘zidan boshqani o‘ylay oladirmi, begim?

Bek. Sizday kiyikni har qanday ovchidan saqlab qololsam, nima deysiz?

Yorqin (nozik). Agar beg‘araz bo‘lsa, qulluq deyman.

Bek (o‘zicha). Dod! «Agar beg‘araz bo‘lsa» emish… (Yorqinga.) Xonzodalarga «qulluq» qilib egilmagan bo‘y, bizday bir bechoraga egilsa… Shuni astoydil deya olamizmi?

Yorqin. Ixtiyor o‘zlarida… Kiyikni ovchining o‘qidan saqlaguchi agar xonzoda bo‘laturgan esa, kiyik ko‘ksini ovchining o‘qiga «jon» deb tutib beradir…

Bek (zavqlangan, o‘zicha). Aylanay o‘sha kiyikdan. (Yorqinga) Unday bo‘lsa, agar siz ularning andishasini qilaturgan bo‘lsangiz, ularni hozir chiqarib haydayman!

Yorqin. Yo‘q begim, ularga qilcha ham ozor bermasinlar. Men sizning haramingizga kirsam, ularga kundosh bo‘lib emas, cho‘ri bo‘lib kiraman… U to‘g‘rida sira… sira o‘ylamasinlar. Agar men ularning yonlarida bo‘lsam, o‘zlari ham meni o‘z bolalariday ko‘rarlar edi.

Bek (og‘ir nafas olib). Oyimposhsha, siz meni juda zo‘r bir xursandlikka yetkizay-etkizay deysiz-u… shu andisha oraga kirib qolayotibdir-da! Men sizning boyagi gaplaringizni eshitgandan keyin, gapning rostini aytsam, Oyimposhsha, mast bo‘lib qoldim. Keling, o‘sha andishani o‘rtadan olib tashlaylik, ayting: u qanday andisha? Kimning andishasi?

Yorqin (yaqinlashib, yashirin tovush bilan). Sirning andishasi, begim!

Bek (bir qadar hayajonli). Sirning? Qanday sir?

Yorqin. Mening bu yerda ekanimni birov bilmasligi kerak emasmi? Shu o‘zi katta bir sir emasmi? Ana o‘sha sirning saqlash andishasi meni qiynab turadir.

Bek. Andisha qilmang, poshsham, sir aslo ochilmaydir!

Yorqin (cho‘chib). Qanday ochilmaydi, deydilar? Uni bilar kishilar bor-ku, begim?

Bek (cho‘chib). Bilgan kishilar? Kimlar ekan ular?

Yorqin. Xola, haligi novcha polvonlari. So‘ngra Kal…

Bek (kulib). E… o‘shalarni aytasizmi? Ularning ishi juda oson: og‘izlariga bir siqim tuproq tashlab qo‘ysak bo‘ladir. Sira andisha qilmang, Xonposhsha, bir siqim tuproq bilan ish bitadir.

Yorqin. Begim, menga mazmun bilan gapirib yotibdilar. «Xotin kishi o‘limdan qo‘rqar» deb shunday gapiradilarmi? Men o‘limdan sira qo‘rqmayman, mening otam qassobdan battar edi. Xayr, xola bilan Polvonning boshlarini kesdirar ekanlar, Kal-chi?

Bek. Kal ham o‘shlarning bittasi-da!

Yorqin. Yo‘q, begim, Kalni o‘shalarning bittasi deb bo‘lmaydir. Kal juda qimmatbaho, topilmayturgan bosh. Shu uchun o‘shaning andishasini qilaman.

Bek. Katta qimmatbaho bo‘lsa ham, sizcha emas.

Yorqin. Meni sizga keltirib bergan o‘sha!!!

Bek. Keltirib bergandan keyin ikki o‘rtada «chaqir tikanak» bo‘lib turgan ham o‘sha… Shunday bo‘lgandan keyin uni ham yig‘ishtirib qo‘ya qolamiz! Xayr, ayting Poshshaxon, Kaldan xavf bormi?

Yorqin. Katta xavf Kaldan!

Bek. Qanday?

Yorqin. Qanday-shundayi yo‘q. Kal qiziq odam, qiziqchilik bilan og‘zidan har gap chiqaberadir. Bu ish juda nozik, sal sharpasi chiqdimi, tamom!

Bek (qatʼiy). Bo‘lmasa, uni ham tugatamiz! (Jim.) Rost aytasiz. Oyimposhsha, Kaldan har damda bir xavf bor. Uni bu kundan qoldirmay tugatmoq kerak.

Yorqin. Sabr qilsinlar, begim. Kalning o‘lmasdan burun qilaturgan ozgina xizmati bor: u xizmatni boshqa kishi bajara olmaydir. Uni menga uch-to‘rt kunga bersalar, mening ishim tugagandan keyin, albatta, bir yog‘lik qilish kerak. Qancha qimmatbaho odam bo‘lsa ham… (uyalgan bo‘lib.) Siz-bizdan qimmat emas!

Bek. Shunday deng-e, Oyimposhshae, boshim osmonga yetdi. (Jim.) Haligi buyurmoqchi bo‘lgan ishingiz qanday ish ekan, bilsak bo‘ladirmi?

Yorqin. Ishimni janoblariga aytsam yana ham yaxshi bo‘ladir! Men o‘z uyimizdan bir kechaning ichida yo‘q bo‘lib qoldim. Bu xabar qanday bo‘lsa ham shu uch-to‘rt kunning orasida otamning qulog‘iga yetadir. Otam tajang odam, urushni tashlab qaytib keladir. «Mening yo‘g‘imda uyimni buzib ketar ekanlar-da, shunga qarshi hech narsa qila olmagan xonga xizmat qildimmi?» deb butun saroyni buzib yuboradir. Shu uchun otamga bir xat yozib yuboraman; «uyda, men sog’-salomatman» deb yozsam, uning ko‘ngli tinch bo‘ladir. Bu…

Bek (g‘urur bilan kulib Yorqinning so‘zini bo‘ladir). E… Xotirjam bo‘ling, Oyimposhsha. Bu to‘g‘rida otangiz tomondan aslo xavf yo‘q. Men tegishlik tadbirlarni qilganman.

Yorqin. (so‘zini bo‘lib). Yaʼni O‘lmas botirdan qo‘rqmasliklarini aytmakchilarmi?

Bek. Yo‘q-e… O‘lmas botirdan qo‘rqmasak ham unga tig‘ tortarmi edik? Men boshqacha tadbir ko‘rganman; yaʼni, otangiz sizning voqeangiz to‘g‘risida hech narsa eshitmaydir, eshitsa ham ishonmaydir. U to‘g‘rida xotirjam bo‘ling! Men, hamma ishni to‘g‘rilaganman. (Bir oz jim. Yorqin o‘yga botadir.) Oyimposhsha, shunday bo‘lgandan keyin Kalning andishalik vujudini hozir o‘rtadan olib tashlaylik. Undan keyin, qani mening iltimosimga nima der ekansiz?

Yorqin (shoshilib). Begim, Kalga yana ham qo‘l tegizib bo‘lmaydir. Uning yana ham menga kerakligi bor. Uyga, xolamga xat yozib uni tinchlantirib qo‘yay. U bechora, mushtipar kampir, ham mening qayg‘imda, ham otamning bilib qolishi xavfida o‘lib bo‘ladir. Otam tomondan meni xotirjam qildilar. Endi men ham xolani xotirjam qilib qo‘yay.

Bek (og‘irroq). Xayr, mayli, Kalning bir necha kunlik ixtiyori sizda. Ishingiz bitkach, menga ayting, shu yomon andishani tezroq o‘rtadan ko‘taraylik! (O‘rnidan turib Yorqinga yaqinlashadir.)

Yorqin (orqasiga tisarilib). Qulluq begim.

Bek. Andisha oradan ko‘tarilgandan keyin nima bo‘ladir?

Yorqin (uyatchan). Nima bo‘lsun, begim?

Bek. Men sizni halol yo‘ldosh qila olamanmi?

Yorqin (uyatchan). Loyiq ko‘rsalar…

Bek (zavq bilan kulib). Ha-hah… Uyog‘ini so‘ramang! Bo‘ldi! (Yaqinlashmoqchi bo‘ladir. Yorqin orqaga tisariladir.)

Yorqin. Begim, sabr qilsinlar! Men, janoblarining amrlaridan chiqmayman. Siz hurmatli, ulug‘ kishisiz, sabringiz ham ulug‘ bo‘lishi kerak.

Bek. Oh, sabr, sabr! (Chiqadir.)

OLTINCHI MAJLIS

Yorqin yolg‘iz

Yorqin (orqasidan boribroq). Kal yo‘liqsa, aytib yuborsalar! (Uzoq jim.) Hoy ahmoq, hoy! Ishondi, darhol ishondi. Endi sen mening qo‘limga tushasan! Tuzoq yaxshi qurildi: Kalni ham o‘z tarafimga ag‘darib olishim endi oson gap! Uni oraga qo‘ysam, novcha polvonni ham yo‘ldan uradir. Biz uchovimiz birgalashsak, qo‘limga bir qilich bilan bir qalqon tegsa, ish tamom! (Bir oz jim.) Bu yerdan qutilgandan keyin uyga qaytish yo‘q. Mumkin emas, to‘g‘ri tog‘ kiyigining yoniga! Sening yoningga, e, Po‘lat! Bilsang, bilsang edi ko‘kragimda yongan olovlarni!.. (Jim o‘ychan.) Ammo bir sir mendan berkilib qoldi. Otamning bilmasligi, bilsa ham ishonmasligi uchun bu jallod qanday xiylalarni qildi ekan? O‘zi juda maqtanib gapirdi. (Jim, o‘ylanadir.) Tag‘in boshqa birovga to‘nkagan bo‘lmasun? Bu odam-har bir yomonlikka tayyor odam. (Bir oz jim.) Yo‘q… yo‘q! Sir mendan berkilib qoldi. U sirni bilmaguncha hech narsa deb bo‘lmaydir. Balki, meni xotirjam qilish uchun aytgandir. Men uydan yo‘q bo‘lsamu otam bu xabarni eshitib ishonmasa… Yo‘q, yo‘q, bu mumkin emas! Hozir men hech narsa qilolmayman. Bir ish qilib sirni bilish kerak, undan keyin o‘shanga qarab ish qilmoq mumkin, boshqa iloj yo‘q… Haligi muommolani qilib tursam, sirni ham bilib olarman.. Lekin, dunyoda eng yomon ko‘rgan odamiga kulib, o‘zini sotib gapirish… Voey, bu qanday yomon, og‘ir narsa!.. (Tashqaridan Kalning tovushi: «Po‘lat botir tog‘da yotur, ajali yetmay o‘lib ketur, guli ochilmay so‘lib ketur, yori bu yoqda qolib ketur!» Bu so‘zlarni aytib kula-kula kiradir.)

ETTINCHI MAJLIS

Yorqin, Kal

Yorqin. Nimalar deb yotibsan, Kal? (Kal kuladir.) Yana bir ayt, qani, Kal!

Kal. Kulayotibman, kula-kula o‘lib yotibman, Poshsham!

Yorqin. Kul, kul! Kulib qol, kulib olganing g‘animat!

Kal (yana kulib). Xo‘sh, yana nima balo bo‘libdir? Yana qanday qazo ustimizga yurish qilibdir? Yana safar-mafarga, xavfu xatarga, tilla kamarga, baland jarga, yomon ishlarga, ko‘r-karga, yo yana birorta sizga o‘xshagan qullarga yuboraturgan bo‘lib qolibdilarmi?

Yorqin. Safar. Safar ham gapmi? Bir yo‘lki, borsa-kelmas!

Kal. Yo‘l bo‘lsa «borsa-kelmas», Oyposhsha. (Ko‘kragiga urib.) Xon pochchangiz unday yo‘llarni ko‘zga ilmas, pisand qilmas, mushkal bilmas, bormay qo‘ymas! Hov!.. Yana birorta sizga o‘xshagan hilva-olifta, otaning qizi, yerning yuldazi chiqib qolgan bo‘lsa… Kal tog‘angiz, (ko‘ksiga urib) hunarmand og‘angiz… boraberadir, olaberadir, chopaberadir, topaberadir!.. Hov, hov!..

Yorqin (bemalol). Hali olib kelib berganingga xun to‘lasang ham! Yaxshiki… (Sekin, qulog‘iga yaqinlashib.) O‘lib qutilasan! Bo‘lmasa, xun to‘lolmay qiynalar eding… Yaxshiki, xunga-xun! Qonga-qon!..

Kal (jiddiylanib). Nima deysiz? Nima, nima?

Yorqin (uyoq-buyoqni qarab kelib). Ajaling yaqinlashgan, Kal! Mana bu kal boshing kesiladir, Kal!

Kal. Endi kulishni to‘xtatdim, endi chinakam gaplashaylik. Sizning gaplaringizda qiziq mazmunlar bor…

Yorqin (joy ko‘rsatib, o‘zi ham o‘ltiradir). Mazmun yo‘q, to‘ppa-to‘g‘ri gap…

Kal. Boyagi jinniliklar uchun kechiring. Oyimposhsha! Mening turgan-bitganim shu. Qanday qilay? Men shunday odamman… Menga haligi mazmunlarni ochiqroq aytib bera olmaysizmi? Qiziqchiliklarni, mana butun tashladim. Mana ko‘ring, siz bilan chinakam gaplashmakchi bo‘laman.

Yorqin. Mazmun degan narsa yo‘q. To‘ppa-to‘g‘ri gap, ochiq haqiqat. Mayli, men senga yana ham ochig‘roq qilib aytib berayin. Meni shu holga tushirgan sen bo‘lsang ham, men senga bir yaxshilik qilay. «Baliq bilmasa, xoliq bilur» derlar; sen bilmasang, xudo bilar. Menga bari bir, qanday qilsam ham o‘lim! Men endi o‘limga ko‘zimni (qo‘li bilan ochib ko‘rsatib.) mana shunday qilib qarayman!

Kal (yumshoq). Oyimposhsha, siz menga agar shu holda turib yaxshilik qilaturgan bo‘lsangiz, men ham sizga qo‘limdan kelgan yaxshilikni qilaman. Sizni bu holga men solgan bo‘lsam, sizni bu holdan yana o‘zim qutqarib olaman!

Yorqin. Qo‘y, qutqarib olishing ham kerak emas. Yolg‘iz, men oxir choqda sen bilan ochiq gaplashmoqchi bo‘laman. (Turib qarab kelib.) Bek meni kuch bilan bo‘lsa ham xotin qilmoqchi, innaykin, shu sirni bilaturganlardan uch kishini yo‘q qilmoqchi, yaʼni boshlarini kesdirmakchi!

Kal (cho‘chib). Bo‘ldi, bo‘ldi! Hammasini bildim, bildim! Boya ikki kishi edi, uchinchisi ham qo‘shilgan bo‘lsa… u, albatta, men bo‘laman! Oh, hayf unga qilgan xizmatlarim!

Yorqin. Sendan boshqa ham ikki bechora bor-ku, ularning kim ekanliklarini bilasanmi?

Kal. Bo‘ldi, bo‘ldi, bilaman! Haligi kampir xola bilan novcha polvon! Ular to‘g‘risida boya o‘zimga gapirib edi. Mening to‘g‘rimda nima dedi? Aytib bering, poshsham, nima dedi?

Yorqin. Sir bilaturganlardan sening ham boshing ketar emish. Buni menga bekning o‘zi aytdi. Endi gap bunday, Kal, men bekdan qancha jirkansam ham nikohiga rozi bo‘ldim. Qani, sen nima qilasan?

Kal. Nima qilar edim? Sizning ikkovingizni topishtirib qo‘ydim, endi o‘zim qurbon bo‘laman, shu!

Yorqin (yana qarab kelib). Kel, nimaga birgina bekning o‘zi to‘rt bechoraning boshini yeydir-da, uning boshini hech kim yemaydir.

Kal. Kim yesin? Shayton yesinmi?

Yorqin. Agar bir kishi, ozroq yordam qilsa, uning boshini men yer edim! Sen ham qutilar eding, polvon bilan xola ham…

Kal. Bechora yurt ham deng! Muning zulmidan dod degan yurtni aytsangiz-chi! Koshki edi… Lekin, men taqir miyamga sig‘dira olmayman.

Yorqin. Senda aql bo‘lsa bo‘ladir-da. Agar bir pichoq, bir kichkina temirtak bo‘lsa, men uning ishini, albatta, saranjom qilar edim. Agar bitta qilich bilan qalqon bo‘lsa shu dargohdan butkul qutilib chiqib ketar edim…

Kal (o‘ylab turib, birdan). Oyimposhsha! Agar shuncha qilgan xizmatlarim uchun menga beraturgani shu bo‘lsa, shunday kishini hech ayash kerak emas! (Bir oz jim.) Bu qonxo‘rni birov bir narsa qila oladir deb sira aqlim yetolmas edi. Lekin, siz qila olasiz, bunga aqlim yetadir. Bir xotin kishi bunday ishlarni ming erkakdan yaxshi bajara oladir, ayniqsa, hozir bekning sizga juda iliqib turgan vaqti… (Qarab kelib.) Pichoq bilan qilich-qalqonni men topib beraman, bo‘ldi!

Yorqin (sevinib). Agar topib bersang, uni darrov yo‘q qilib, o‘zimiz tog‘larga chiqib ketamiz!

Kal. Tog‘larga? Po‘latning yonigami? Sizning xayolingiz hali ham o‘shanda ekan-da?

Yorqin (uyalib, o‘ng‘aysizlanib). Po‘latning yoniga emas, o‘sha urush bo‘layotgan joyga! Men senga aytaman: qutulaylik shu yerdan, boraylik urush joyiga, qaraylik: kim zo‘r kelsa o‘shaning tomoniga o‘tamiz-da ketamiz! Yenggan taraf keyin sizga katta amallar beradir, men shu maqsadga yetsam bo‘ldi. Undan keyin dunyoning menga keragi yo‘q! Men bu dunyoda ko‘nglim xohlagan erni topa olmadim. Bundan keyin ham topilishiga aqlim yetmaydir. Shu uchun butun achchig‘imni qilich bilan qalqondan olaman! Siz menga ergashing: sizni baxtli qilaman! O‘zimni halol qilib bo‘lsa ham sizni baxtli qilaman!

Kal. Xayr, hali mana shu ishni tugataylik, qolganini keyin maslahat qilarmiz…

Yorqin. Sen, ehtimol, mening so‘zlarimga ishonmay turgandirsan. Bo‘lmasa, bekning o‘zidan mazmun qilib yana bir so‘rab ko‘r, qani nima der ekan, aqling bo‘lsa fahmlab olasan.

Kal. Sir bilganlarni o‘ldirish to‘g‘risida boya o‘zimga ham aytgan edi. Lekin, o‘z to‘g‘rimda… (Eslab.) Ha, menga ham jindek ishorat qilib edi.

Yorqin. Yana bir mazmun bilan so‘rab ko‘r, darrov sezdiradir. U mag‘rur, o‘ziga ishongan odam; darrov mazmun bilan sezdirib, qo‘yadir. Faqat, fahmlab olish uchun miya kerak.

Kal. Uni qo‘ying, buni qo‘ying, poshsham, mana shu og‘ir kunlarga sizni solib qo‘ygan men bo‘lsam, sizni qutqarib olaturgan ham o‘zim bo‘lay! Dunyoga kelib men ham bir yaxshi ish qilay.

Yorqin. Sen yordam qilsang, bo‘ldi. Qutqarish bo‘lsa seni, Polvonni, xolani-hammangizni men qutiltiraman! (Turib qarab.) Lekin, Kal, tezrak qimirlash kerak. Qancha kechiksa shuncha zarar, bilasanmi? (Qora ko‘rib. Ana birov kelayotibdir!

Kal. Kim? Kim u?

Yorqin (yaqinlashib, sekin). Jallod! (Kalning yelkasiga qo‘lini qo‘yib.) Ish boshlandi, tugatish kerak! Yana boshqa gaplar bor, ularni keyin gaplasharmiz! Sergak bo‘l, o‘limga hukm qilingan kishisan! (Yugurib chiqib ketadir. Kal boshqa tomondan chiqadir. Bir ozdan so‘ng mag‘rur kulish bilan kulib Bek kiradir, orqasidan Kal.)

SAKKIZINCHI MAJLIS

Bek, Kal

Bek (kelib o‘ltiradir). Ha-ha-ha! Men O‘lmas Botirning kuyovi bo‘ldim! Marra meniki!

Kal. Xo‘sh begim, unadimi? Rozi bo‘ldimi? (Bekning yoniga o‘ltiradir.)

Bek. Rozi bo‘lish ham gapmi? Juda olijanob qiz ekanku! Shu qadar odoblik, hiylagarki…

Kal. O‘zi o‘z og‘zi bilan «roziman» dedimi?

Bek. Ha-ha-ha! Uni aytasan-a? «Agar loyiq ko‘rsangiz» deydir…

Kal. Ha, barakalla, begim, shunday deng! Boya aytgan edim-ku, sizga unamasa kimga unaydir, axir? Xonzodaga tekkani unamagani, sizga o‘xshagan bilagi quvvatlikka tegmak uchun edi, begim. Qolgan-qutganini men ham xo‘p qulog‘iga quyib, tayyorlab qo‘ydim. Menga shahar bersangiz arzirdir, begim.

Bek. E… shahar deysan-a… Dunyo degin, dunyo! Butun boshliq bir dunyo berish kerak senga! Senga beraturgan dunyo yer yuzidan topilmasmi ekan, deyman.

Kal. E… beriroq bo‘lsa ham bo‘ladir, begim. Ilohim umr-davlatingiz ziyoda bo‘lsin! Boyagi gapni tegishib aytdim, siz salomat bo‘lsangiz, o‘sha bizga katta mukofot!

Bek. Yo‘q, Kal, senga albatta bir mukofot berish kerak. (Kulib.) Senga, xizmatingga yarasha g‘alati bir mukofot beraman. Seni qanot qoqdirib osmonga uchirtiramen! (Kuladir.) Seni katta bir elga xon qilib yuboraman. Hali, ana u Xonposhshaning senga ozgina ishi bor ekan, o‘shani qilib bergil, undan keyin mukofot naqd! (Eslab.) Ha, aytgancha-ya… (birdan). Bor, novcha polvon bilan xolaning mukofotini bersinlar! Bor, ayt! Boya o‘zingga aytib edim-ku! Bo‘ronboyning qulog‘iga qo‘ysang bo‘ladir, o‘zi ham biladir. Bor tez!

Kal (cho‘chib o‘zicha). Ana mazmun… Qizning gapi rost ekan. (Bekka.) Menga ham shunaqa mukofot bo‘laturgan bo‘lsa, begim…

Bek. (kulib). Bor, tez! Senga undan ham g‘alati, undan ham qiziq, juda katta mukofot beraman! Bor! Tez bor!.. (Kal chiqadir.) Bor! Tez bor! Mukofot vaqtida berilsun! (Buyoqdan otilib Yorqin chiqadir.)

TO‘QQIZINCHI MAJLIS

Bek, Yorqin

Yorqin (shoshilib chiqib). Begim, borsinlar, Kalni to‘xtatsinlar! Mukofot berishning vaqti yana jindak bor. Hammasini bir bermak kerak! Bo‘lmasa Kalni cho‘chitib qo‘yasiz, Kal cho‘chigandan keyin sir saqlalmay qoladir!

Bek. Bo‘lmasa ilgari uning ishini tugataylik!

Yorqin. Yo‘q… unda mening buyuraturgan ishim qolib ketadir. Boya o‘zlariga aytib edim-ku!

Bek. Aytgancha-ya… (Jim.) Nima qilamiz bo‘lmasa?

Yorqin. Borsinlar, mukofotni to‘xtatsinlar. Vaqtida o‘zim aytaman. Hozir o‘zim borib Kalni to‘xtatar, janoblarini ovora qilmas edim-u, lekin, mening bu ishdan xabardor bo‘lib ko‘rinishim yaxshi emas.

Bek. Jonim bilan, Xonposhsha! Nima desangiz men rozi. (Yaqin kelib.) Lekin, Xonposhsha, toqat qolmadi. Qachon shu andishalardan qutilib, (Kulib.) bir otamlashamiz? (Qarshisiga borib oladir.)

Yorqin (erga qarab, qizarib turib). Kal mening ishimni bajarib kelsun, undan keyin Kal bilan birga bir bazm qilib, Kalni toza ishga solamiz, hamma hunarlarini bir-bir ko‘rsatganidan keyin uni «borsa-kelmas» safarga uzatib… undan keyin…

Bek (entikib). Undan keyin? Undan keyin-chi?

Yorqin. Kamina qulingiz janoblarning ixtiyorlarida…

Bek (oh tortib). Dod! Kalni shu kechayoq ishingizga jo‘nating, bo‘lmasa. Ertaga kechkacha yetib kelsun!

Yorqin. Qulluq! (Taʼzim qilib egiladir, Bek «mast» bo‘lib chiqadir.)

Parda$kitap$, 1645) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yorqin-oy', 'uz', 3, $kitap$To‘rtinchi parda$kitap$, $kitap$Bu parda yigirma ikki majlisdan iboratdir

ARALASHADIRLAR

(kirish tartibi bilan)

Nishobsoy begi-burungiday.

Novcha polvon-novcha, yo‘g‘on, haybatlik, faqat chiroylik odam. 40 larda.

Kal-burungiday.

Xola-pakana, bujur, qotma, og‘ir bir kampir, 55 larda.

Bo‘ronboy-pakana, pishiq, g‘ayratli bir yigit, 30-35 larda.

Yorqin-burungiday.

Nishobsoy begining haram uylaridan biri, oq bo‘r bilan bo‘rlangan, keng, hashamli bir uy: «kelin tushdi»ga muvofiq yaxshilab ziynatlangan. To‘rida kichkinagina supacha, u ham yaxshi bezalgan: uning ikki yonida ikkita o‘yma mehrob, ikkala mehrobga bittadan qadim zamonning yog‘och va hashamlik sandiqlaridan o‘rnatilgan, ustlariga turli-tuman toza ko‘rpalar yoyilgan, ko‘rpalarning ustiga yaxshi, toza choyshablar yopilgan.

Uyda hech kim yo‘q, bir ozdan so‘ng mag‘rur, shod, lekin bir oz andisha alomati bo‘lgan holda Bek kiradir. Yaxshi yasangan, lekin belida na kamar va na qilich bor.

BIRINCHI MAJLIS

Bek yolg‘iz

Bek (uyning ziynatini va joylarini yaxshilab qaragandan so‘ng). Joyida, joyida, kelin kelaturgan uyga o‘xshaydir. Lekin, shunday uyga kelaturgan kelin to‘y-tomosha, voda-vang bilan kelsa bo‘lar edi. Attang… Attang… Men bilan kelindan boshqa uch kishi biladir, xolos. (Supachaga o‘ltiradir). Xayr, mol yaxshi narsa, uning qo‘lga kelgani o‘zi katta bir to‘y-tomosha, qiynab-qiynab bo‘lsa ham oxirda «gah!» deganda qo‘lga qo‘ngani yana undan katta to‘y-tomosha! (Eshikdan novcha Polvon kiradir).

IKKINCHI MAJLIS

Bek. Novcha polvon

Polvon. Assalomu alaykum!

Bek. Ha, Polvon, kel!

Polvon (ko‘zlari uyda). Joyida, joyida. Uy boplanibdir.

Bek. (mag‘rur qarashlar bilan polvonga qaraydir.) Bukun Kalni ham qatorimga o‘tquzdim, kel, sen ham o‘ltirib qol? (Yonidan joy ko‘rsatadir.)

Polvon. Qulluq begim! (Bir chekaga o‘ltiradir).

Bek. Qalay, uy boplanibdirmi?

Polvon. Juda joyida, begim. Kal boya maqtanib turib edi. «O‘g‘limning uyini juda g‘alati qilib yasatdim, kirib ko‘rib chiq» deb, sizning yo‘g‘ingizda kirgali qo‘rqdim… Kal o‘lgurda hunar ko‘p, Kal juda usta kal.

Bek (piching qilib). «O‘lgur» dema, «bor bo‘lgur» degin, birovning o‘limini tilash yaxshi emas.

Polvon. E begim, yaxshi ko‘rganimizdan aytamiz-da, bo‘lmasa Kal hammamizning otamiz emasmi?

Bek. Ha, shunday degin (Jim.) Lekin, Kalga yana boshqa bir ish topshirib edim. Yaxshi bajardimi ekan? Sen ham uyoq-buyoqqa sarasop solib yuribsanmi?

Polvon. Qaysi to‘g‘rini aytasiz, begim?

Bek. Sening, aytkancha, bu ishdan xabaring yo‘q. U sirni senu, xolayu kal-uchalang bilasan, xolos. Men sizga ishonaman. Shu uchun bu ishni ham aytib qo‘ya qolay.

Polvon. Ha, albatta, bizning jonimiz o‘zimizniki emas, sizniki, begim. Sizdan umidimiz ham shu-da.

Bek. Qiz o‘zi rozi bo‘ldi, birmuncha narsani shart qildi, men ham unadim, qilib berdim; boshqa yana shartlari bor, ularni ham qilib beraman. Qiz, juda xursandchlik bilan unab turibdir. Hozirgina imom-domla kelib, nikohni o‘qidi (eslab) ha, aytgancha, imom-domlaning ishini nima qildilar ekan? Sen bilasanmi?

Polvon. Yo‘q, men u ishni bilmas ekanman. Hali hozirgina Kal otalab yurgan edi.

Bek. Ha, durust, Kal to‘g‘rilagandir bo‘lmasa. U ham uchala sirdoshning bittasi-ku… (Darrov so‘zni burib.) Hali nima deb turib edim?

Polvon. Qiz xursandlik bilan unab turibdi, degan edingiz.

Bek. Ha, ha… qiz qafasga tushdi, qo‘lga ham vaqti chog‘lik bilan qo‘ndi. Lekin, shu qizga uncha ham ishonib yeta olmayman. Bu o‘zi o‘sha o‘zimiz bilgan O‘lmas botirning qizi emasmi? Munda gap ko‘p. Uning dostonini ko‘p eshitganman. O‘z rizoligi bilan o‘ynab-kulib qo‘shilib olguncha juda ehtiyot bo‘lish kerak. Qo‘shilib olgandan keyin, albatta, tinchib qolamiz.

Polvon. Nikoh bo‘lsa bo‘libdir, bu kecha o‘z rizoligi bilan qo‘yningizga kirar ekan, yana tag‘in nimasidan qo‘rqasiz?

Bek. Shunday bo‘lsa ham ehtiyotini qildim-da. Xotin kishining ko‘nglini xudodan boshqa hech kim bilmaydir. Og‘zida kulib gapirgani bilan dilida, xudo biladir, qanday shaytonlar bordir? Shuni o‘ylab qo‘limdan kelgancha ehtiyot qildim. Uyining ziynatini Kalga topshirganim ham shu sababdan edi. «Birorta xanjar-manjar, pichoq-michoq shu uydan chiqib qolmasun; temirtak chiqib qolsa ham sen javobgarsan!» dedim. (Polvon dandon soplik pichog‘ini orqaroqqa surib qo‘yadir.) Kal, albatta, u yog‘ini to‘g‘rilagandir.

Polvon. Ha, Kal deganingiz qo‘yadirmi?

Bek. Qizning yasan-tusanini bo‘lsa xolaga topshirdim. (Polvon seskanib ketadir.) Unga ham «yonidan bitta temirtak chiqsa, boshingiz bilan siz javobgarsiz!» dedim. (Polvon yana seskanadir.) U qo‘rqoq xotin, albatta, o‘z ishini bilib qiladir.

Polvon (zo‘rg‘a). Xola deganingiz kim, begim.

Bek. E… Xolani bilmaysanmi? Non yopaturgan pakana, bujur kampir bor-ku?

Polvon (seskanib, qaltiraganroq). Bilaman… Bilaman… Ha, qo‘rqitmasangiz ham sizning og‘zingizdan chiqqan gapga jonini bermaydirmi, begim!

Bek. O‘shandoq bo‘lsa ham qo‘rqitib qo‘ygan yaxshi. Xotin kishini siz bilmaysiz, men bilaman. (Bir oz jim.) Yaqinda xudo xohlasa, senga yaxshi bir xotin olib beraman. Durust, obro‘lik bir odamga o‘g‘il qilib qo‘yaman. Senga ham mana shunaqa uy yasatib beraman. (Sekin.) Innaykeyin, hali hech kimga aytmagil, Bo‘ronboyni yo‘q qilib seni Bo‘ronboyning o‘rniga-qo‘rboshi qilmoqchi bo‘laman. Shuni bilib qo‘y. Lekin-og‘zingdan chiqa ko‘rmasin. Ha!..

Polvon. Qulluq begim. Men duoi jonlarini qilib yura beray, Bo‘ronboy o‘zi yaxshi yigit.

Bek. Bo‘ronboy aytganingdek yaxshi yigit edi. Ammo,keyingi vaqtlarda ancha buzildi. Yigitlar yaxshi ko‘rgani uchun kibr paydo qilib qolibdi. Baʼzi bir behuda ishlarni qilib, bo‘lmag‘ur gaplarni gapiribdir. Men unday odamni bir nafasda ko‘chaga emas, narigi dunyoga haydab yuboraman… (Jim.) bor, qo‘lingga qilich-qalqoningni olib ertalabgacha shu eshikni poyla. Senga ishonaman-a, Bo‘ronboyning o‘rniga sen qolasan! Esingdan chiqarma! Men chaqirganimda kirasan, hech kimni yaqin yo‘latmaysan, Kaldan boshqa hech kimni yoni-veringga yaqinlashtirmaysan. Kaldan boshqa kim lozim bo‘lsa, o‘zim chaqiraman, o‘shanda tegmaysan. Bo‘lmasa chop! Kim bo‘lsa ham ayama, chop! Ichkaridan xotin-motinlardan chiqib qolsa ham ayama! Ertaga erta bilan rutbangni ulug‘ qilaman. Bir kechalik poyloqchisan-a, bilib qo‘y! O‘zimga mahram qilib olaman, juda chiroylik-16 yashar, qirchillama qizni olib beraman: maza qilib yotasan!

Polvon (o‘rnidan turib taʼzim qiladir). Qulluq begim, qulluq! Jonim o‘zimniki emas, sizniki, agar bir jonim ekan, ming jonim bo‘lsa ham sizniki. (Eshikdan Kal kiradi.)

UCHINCHI MAJLIS

Bek, Polvon, Kal

Bek. Ha, mana, Kal ham keldi. Kel, kel, ota, kel.

Kal (yaqin kelib). Imom-domlani jo‘natdim, salomat jo‘natib begimizga arz etdik.

Bek. Ha, barakalla, bor bo‘l, Kal! Ishqilib xursand qildingmi? Xafa bo‘lmay jo‘nadilarmi?

Kal (kulib). Xursand bo‘lishga ko‘ngillari to‘lmadi, xafa bo‘lishga vaqtlari bo‘lmadi. (Novcha polvon hayron.)

Bek. Xo‘p, mayli, Kal, balli, haligi ishni nima qilding?

Kal. «Haligi ish» qaysi ish? Qiyin bo‘ldi tushunish…

Bek. Darrov esingdan chiqib qoldimi? Xo‘p odamga ish buyurgan ekanman!

Kal (o‘ylanib ketadir, birdan uyning ziynatiga ko‘zi tushib). Ha, uyni yasash to‘g‘risi, bir temirtak to‘g‘risimi?

Bek (kulib). O… to‘qimay o‘lgur Kal-e… To‘g‘ri gapira bersang kalchilik bo‘lmay qoladir-a?. Ha, o‘sha uyning to‘g‘risi.

Kal. Aytgancha-ya, begim, o‘zimning qadimgi begim: uyingiz qalay bo‘libdir? Maʼqul bo‘ldimi? Ko‘nglingiz to‘ldimi?

Bek. Uyning yasalishi joyida, juda joyida. U taraf nima bo‘ldi deyman, haligi nozik tarafi?

Kal. Bitta temirtak, yo cho‘pu xalak, yo siniq tutak chiqib qolsa, men javobgar, begim!

Bek. Barakalla, barakalla, xola nima qildi ekan. Bor, aytib chiqchi!

Kal. Xolaning ham guli ochilgandir, hidi sochilgandir, turkiy qilib aytsak, kelinoyimni tayyor qilgandir. (Chiqadir.)

TO‘RTINCHI MAJLIS

Bek, Polvon

Bek. Polvon, Kalning yengilligini qara, gaplari og‘zidan quyilib tushayotibdir. Ichidagi gaplar toshiga qaynab, barq urib chiqayotibdir. Shu sir saqlay oladirmi? Sen urush ko‘rgansan, pishkansan, og‘ir sen, hovliqmaysan, sening og‘zingdan gap chiqmaydir. Lekin, Kaldan qo‘rqaman, o‘zim ko‘p tayinladim. Sen ham sirdoshlardansen. Tayinlab qo‘y: og‘zidan bir gap chiqqunday bo‘lsa, boshi ketadir-a!

Polvon. Albatta, albatta, men ham aytaman. Kal, sizning to‘g‘ringizda unday qilmaydir, begim.

Bek. Qilmaydir deb bo‘lmaydir. Uning og‘zi bo‘sh, har narsani qiziqchilikka olib gapira beradir. Bor endi, chiq, ishingga puxta bo‘l! (Kulib). Bir kechalik qo‘riqchisan, yaxshi qo‘ri. Bergan non-namagimni halol qil! (polvon qulluq qilib chiqmoqchi bo‘ladir). Ha, aytgancha: Bo‘ronboyni menga chaqirib yubor, ehtiyot bo‘l, u sirdan ogoh emas! Og‘zingdan bir og‘ir gap qochmasin, ha! (Polvon «xo‘p» deb chiqadir.)

BESHINCHI MAJLIS

Bek yolg‘iz

Bek (yolg‘iz, o‘zicha). Ishlar hammasi joyida, erta bilangacha hamma ish bartaraf bo‘ladir. Qizning o‘z rizoligi bilan qo‘shilib olsam, undan keyin O‘lmas botirning ham nafasi ichida qoladir. Tuzoq yaxshi qurildi. O‘tgan safar yuborgan xatim tekkandir, ertaga ikkinchi xatni xudo yuboraman. Uchinchi xatni xohlasa kelinchakning o‘zi yozar. (Eslab.) Hali, xatni qaerga qo‘ydim? (Qo‘yinlarini qaraydir.) Ha, mana ekan. (Olib ko‘rib kula-kula yana qo‘yniga soladir.) Qiz o‘zi unayturganga o‘xshaydir. May ichkali unab bersa, u yog‘i oson… O‘zim ichsam, o‘zim quyib bersam, yo‘q deya olmaydir, albatta. (Ichkariga salom berib Xola kiradir.)

OLTINCHI MAJLIS

Bek, Xola

Bek. Ha, xola, keling, qalay hamma ishlar joyidami?

Xola. Xudoga shukur, bolam, hamma ish joyida.

Bek. Qiz tayyormi?

Xola. Qaylig‘ingiz tayyor, bolam.

Bek. Haligi aytganlarimni qilib yon-berini qaradingizmi?

Xola. Aylanay bolam, yangi ust-boshlarini o‘zim kiygizdim? Bu yerga olib kirayotib yana qarayman.

Bek. Ha, barakalla, boring endi, nasihat qilib, qulog‘iga quyib o‘ltiring. Kerak vaqtida Kal xabar beradir. Sizdan minnatdorman, ertaga erta bilan inʼom-ehsonni katta olasiz. Lekin, og‘zingizga ehtiyot bo‘ling! (Kampir xola ichkari eshikdan chiqadir.)

ETTINCHI MAJLIS

Bek yolg‘iz

Bek (yolg‘iz, o‘zicha). Bo‘ldi, bu ish ham bo‘ldi. Bu kampirning ham bir kechalik umri qoldi. E… o‘zi ham yoshini yashagan, oshini oshagan, endi o‘labersa ham bo‘ladir… (bir oz jim.) Xayr, endi ishning eng kattasi qoldi. Uni ham to‘g‘rilasak, innaykin, ishimiz yolg‘iz qizga qarab qoladir. Qizga unamaslik uchun endi bahona ham qolgani yo‘q. (Bir oz jim.) Yo‘q, yo‘q… O‘lmas botirning shu qizi meniki bo‘lmasa aslo mumkin emas! (Bir oz jim.) Sirdonlarning ishini tugataylik, qizning ko‘ngli joyiga tushsin. Bo‘ronboy shu choqqacha kelmadingiz-ku? (Bo‘ronboy kiradir-da, yiroqda qo‘l qovushtirib turadi, ko‘zi uyning ziynatida.) Kel, Bo‘ronboy! Salom berishni ham bilmaysan.

Bo‘ronboy (yana ko‘zi uyda). Burungi mehmonxona emasmi shu, begim? Juda boshqacha qilib yuboribsiz-ku!

Bek. Ha, o‘sha mehmonxonaning o‘zi. Hali hozircha kichkina xotinimni shu yerga ko‘chirib chiqmoqchi bo‘laman.

Bo‘ronboy. Hali hozircha deb yotibsiz, yangi imorat solgunchami?

Bek. Yo‘q… seni uylantirguncha!

Bo‘ronboy (uyalib). Qulluq begim, umru davlatingiz ziyoda bo‘lsun!

Bek. Beriroq kel, gapni ochib aytay. (Yaqinlashadir.) O‘tir, mana bu yerga. (Sekin o‘tiradir.) Hech kimga aytma, damingni chiqarma: senga g‘alati, qirchillama qiz topib qo‘ydim!

Bo‘ronboy (uyalib). Qullug‘ begim… Men hali yoshman…

Bek. E… yosh emish? Biz 16 da uylanganmiz; yosh emish… Qo‘chqor pansotni bilasanmi?

Bo‘ronboy. Qaysi Qo‘chqor pansot?

Bek. U Ko‘tarmadagi qo‘rboshimiz bor-ku? Chiroylik. Bahaybat kishi?

Bo‘ronboy. E… u… birda qiyg‘ir ovi qilib berganmi?

Bek. Ha… xuddi o‘zi. Ana o‘shaning bitta juda qirchillama 16 yashar qizi bor ekan. O‘shani senga olib beray deb qo‘ydim. Mana bu uyni sizga bo‘shatib beraman. Xudo xohlasa?

Bo‘ronboy. Qulluq begim, qulluq, hali ham juda ko‘p non-tuzingizni yedik, o‘shalarni halollasak ham katta gap…

Bek. Senga bergan non-tuzim-ku halol bo‘ldi-ya. Lekin yigitlardan bir-ikkitasi bergan non-tuzimni harom qilishib qo‘yishdi. Neʼmatga nonko‘rlik qilishdi…

Bo‘ronboy. Xudo saqlasin, begim! Unday yigitlar bo‘lsa betlarini ko‘rmaylik, ilohim!

Bek. Seni chaqirtirganimning sababi ham shu edi, men senga bo‘lgan gapni ilgari aytib berayin: boshlab Kal, innaykin (sekin) mana bu eshikning oldida turgan novcha Polvon, ichkarida non yopaturgan bu «oqsoch» kampir bor, u… til birlashtiribdilar-da, katta bir ish boshlabdirlar.

Bo‘ronboy (tang qolib). Xudoya tavba! Shu o‘zimizning Kal bilan mana shu novcha Polvon-a?

Bek. Bularning boshlagan ishlari nima ekan, degin: sening yigitlaringdan birmunchasini yo‘ldan urib o‘shalar bilan birga bir kun bu yerdan qochmoq. Ko‘p yaroq-aslaha, iloji bo‘lsa, pul-mol olib ketib, to‘ppa-to‘g‘ri Po‘lat o‘g‘riga qo‘shilmoq ekan!

Bo‘ronboy. Po‘lat o‘g‘riga?

Bek. Ha, Po‘lat o‘g‘riga… Po‘lat o‘g‘ri bo‘lsa hozir joni bo‘g‘ziga yetib qoldi. Erta-indin hamma narsasidan, hatto jonidan ham judo bo‘ladir!

Bo‘ronboy. Ular shu ahvolni bilmas ekanlar-da?

Bek. Bilsalar ham xom xayolga boradilar, xom xayolga… Go‘yo bular Po‘lat o‘g‘riga borib qo‘shilsalar, u zo‘r kelar emish-da, keyin bularga katta amal tegar emish…

Bo‘ronboy. O‘g‘ridan amal olib nima bo‘lar edi? Shu ham gapmi, begim.

Bek. Shuni aytaman-da, Bo‘ronboy. Bu ham hali qaymog‘i, iloji bo‘lsa, meni ham o‘ldirmakchi emishlar…

Bo‘ronboy (seskanib). Yo pirim-e!..

Bek. Ichkarida kampir Xola, tashqarida Kal bilan Polvon qulay fursatni poylab yotgan emishlar… (Jim.) Yaxshiki, men bu ishlarning hammasini burunroq bilib qoldim.

Bo‘ronboy. Sizning to‘g‘ringizda yomon niyat qilgan bo‘lsalar o‘shalarning o‘zlarini yo‘q qilish kerak edi!

Bek (birdan, lekin sekin). Ha, balli, Bo‘ronboy! Seni shu uchun chaqirib edim. O‘zing bil, yigitlaringdan bittasi bilsin, Toshloqmi, Ergashmi-qaysi bittasi bo‘lsa ham eslirog‘i, boshqa hech kim bilmasin. Innaykin: erta bilangacha haligi uchalasini joylaymiz! Ertaga qolmasin! (Jim.) Lekin, bu kecha ataylab men o‘zim yolg‘iz shu uyda yotaman, teshikning yoniga ataylab novcha Povonni poyloqchi qilib qo‘yaman, Kalni ataylab bu kecha ishga solaman. Qani, ko‘rayin-chi, nima bo‘lar ekan. Mening to‘g‘rimda sira qo‘rqmanglar, men ehtiyot qilaman, innaykin: bulardaqalarning mingtasiga ham so‘z bermayman!

Bo‘ronboy (turar). Endi men chiqib taraddud qilay bo‘lmasa!

Bek. Taraddudning keragi yo‘q. Chiqib, bemalol yotaber. Azon vaqtida Kalni yotgan joyidan, Polvonni shu yerdan, xolani oshxonadan topasan, avval Kalni yig‘ishtir, keyin muni, undan keyin «bek chaqirdi» deb xolani uyg‘otib chiqasan-da, uni chakalakzorda to‘g‘rilaysan! Bor, chiq endi! (Bo‘ronboy yuradir.) Shoshma, menga qara! (Keladir, sekin.) O‘liklardan, qondan asar qolmasun, durustmi?

Bo‘ronboy. Xo‘p, albatta uyog‘ini to‘g‘rilaymiz!

Bek. Barakalla, puxta bo‘l! Shu to‘y, hamma ziynat, sep-asbob innaykin 16 yashar qirchillama qiz seniki… maza qilasan. (Bo‘ronboy o‘ylanib chiqib ketadir.)

SAKKIZINCHI MAJLIS

Bek yolg‘iz

Bek. Ertalabgacha Bo‘ronboy ham bu ishni bajaradir. Erta-indin Bo‘ronboy bilan sherigining ishini (asta) o‘zim bajaraman. Undan keyin sirdoshlardan bitta ham qolmaydir. Qizning o‘zi bo‘lsa ungacha o‘zimniki bo‘lib qoladir. (Tashqari yoqdan Kal kiradir.)

TO‘QQIZINCHI MAJLIS

Bek, Kal

Kal (kirib taʼzim bilan). Hamma yotdi, uxladi, bek qalaylar? Yor-yor, ichkarida qayliqlari bo‘ldi tayyor… Yor-yor.

Bek. Hamma yotdimi? Uxladimi?

Kal. Ha, qachonlar edi-ya. Yolg‘iz Bo‘ronboygina ivirsib yuribdir.

Bek. U ham uxlagali ketdi. Xotirjam bo‘l!

Kal. Siz bilan chinakam gaplashay, begim. Bo‘ronboyni siz o‘zingiz chaqirtirib edingizmi?

Bek. Bo‘lmasam-chi!

Kal. Oradagi sirni Bo‘ronboy ham bila bersa, boshqa ham eshita bersa, jazoni Polvon bilan xola tortsa-yu, men tortsam, yaxshimi?

Bek. E… laqillamay o‘l, Kal! Men Bo‘ronboyga sir aytib o‘ltiramanmi! Miyang bormi sening?

Kal. Nimaga bo‘lmasa bevaqt, mana shu nozik kechada, nozik joylarga kirib yuradir?

Bek. Mening boshqa ishim bor edi, chaqirtirdim. Sening nima ishing bor. Yo sen mening ustimga katta bo‘lib kelganmisan? Boshingni olib qo‘yaymi, hozir?

Kal (tezgina). Ishqilib sirdan ogoh qilganingiz yo‘qmi?

Bek (er tepinib). Bir martaba aytdim-ku, bas-da!

Kal (tez keta boshlab). Xo‘p, bo‘libdir! Bo‘lmasa, men kelinni olib ketdim!

Bek. Shoshma? (Kal orqasiga qaytadir.) Bor, kelinni chaqirib chiq. Xolaga aytsang o‘zi ichkari eshikdan olib chiqadir. Ichkarida xotinlardan ehtiyot bo‘l. Innaykin, (asta) maylarni olib kirib qo‘y! O‘zing eshikning oldida tur. Men chapak chalsam kirasan. Durustmi?

Kal. Jonim bilan!

Bek. Lekin eshikning yonida turganingda Polvon bilan bir og‘iz ham gaplashmaysan. Agar sharpangni eshitsam, boshingni olaman! Avval mana bu joylarni tuzat! Men eshikka chiqib kelaman. (Bek chiqa boshlaydir, Kal joylarni tuzatgali boradir.)

Kal (birdan burilib). Shoshmang, begim! (Bek to‘xtaydir.) Siz bilan yana astoydil gaplashay. Siz o‘zingiz ko‘p eslik odamsiz, baʼzida esingizni yeb qo‘yasizmi deyman.

Bek (achchig‘lanib). Yana nima demakchisan, Kal?

Kal. Bu kun ohingiz xudoga yetkan, boshingizga toji davlat bitkan. Ayshingiz Jamshidnikidan o‘tgan. E… unda ham necha tosh nariga ketgan kechayu, siz, siz menga azob qilasiz! Men nima gapirsam siz kulib, irjayib javob bering. Nima bu, po‘pisa?

Bek (kulib). Gapiraturgan gaping shumidi?

Kal. Yo‘q, gap boshqa: mana bu uyda bir temirtak qo‘yma dedingiz. Men sizdan qo‘rqib yog‘och qoziqlarni ham sug‘urib tashladim. (Tevarakka qarab.) Boringki, cho‘p jinsidan hech narsa qolmadi, ishqilib uchlik nima narsa bo‘lsa, hammasini yo‘q qildim.

Bek. Juda yaxshi qilibsan, barakalla, Kal, ish bunday bo‘libdir.

Kal. Gapim tugagani yo‘q, shoshmang.

Bek. Yana bormi hali?

Kal. Qaymog‘i endi keladir.

Bek. Bo‘l, tezroq!

Kal. Uyingiz hozir sipohning uyiga o‘xshaydirmi, yo‘qmi? (O‘zi qarab.) Yo‘q, yo‘q… aslo o‘xshamaydir, bu uy: qiz bolalar «kelin-kelin» qilib qo‘g‘irchoq o‘ynashaturgan uyga o‘xshaydir, unda ham bitta-yarimta chalabuzar yo temirtak bo‘ladir. Xayr, uy mayli, o‘zingizni qarang! Sizday sipoh odam hammavaqt tilla qilichini savlat qilib taqib yurmaydirmi? Kepatangizni qarang! Toshloq mahallaning so‘fisiga o‘xshaysiz!..

Bek. Shunday kechada qilich taqib yursam yaxshimi? Shunday nozik odamning oldida-ya?

Kal. E… Bu kevata bilan yursangiz, erta-indin u dalla qiz yelkangizga minib oladir. Bu-umr savdosi, begim. Siz uning oldida qilich taqsam yaxshi bo‘lmas deysizmi? Bekor-gap. Bu qizning yonida qilich yo‘q odam odam emas, kimning qizi, axir, bilasiz-ku? Qilich o‘yinida otasini shoshirgan narsa bu!.. E… bek, bek… Necha juft xotiningiz bor-ku, hali ham xotin kishining nima ekanligini bilmaysiz: xotin kishi kuchli erkakni yaxshi ko‘radir. Qishloq qizlari uloqchi yigitlarni tanlab tegadirlar… «Yuragida yoli bor yigit» degan gap qaerdan chiqqan? Xotinlardan!.. (Bir oz jim.) E… Bek… Bek… qiz, ming qilsa ham endi sizniki, sipohlikni qo‘ldan bermang. Sadafsoplik tilla qilichni yarqillatib taqib oling. «Bazm vaqtida belimda turmasun» desangiz, ro‘baro‘ingizga savlat qilib ilib qo‘ying! Iloji bo‘lsa (sekinroq) qayliq to‘raga buyuring, taʼzim bilan olib ilib qo‘ysun! Nima bu bo‘shanglik? Endi beklikni qo‘ldan berib qo‘yadichi, shu odam!

Bek (muloyim kulib). Gaping rost, Kal, xo‘sh, qilichimni taqib kirayin, bo‘lmasa.

Kal. Ha, barakalla, otangga rahmat sipohbachcha! (Bek chiqadir.)

O‘NINCHI MAJLIS

Kal yolg‘iz

Kal (sevinib, o‘ynab). Qoyil qildim, shayladim! Bu ho‘kiz shu gaplarga hovliqib qilich taqib kirsa bormi? Xudo berdi deng! Ish qizda. Qiz, otasining qizi, Po‘lat o‘g‘rining haligidaqasi bo‘lsa… eplab ketadir! (o‘ylab.) Xo‘sh… Endi men mana bu joylarni tuzatayin. (Tuzata boshlaydir.) Undan keyin chiqib kelinoyimni chaqirib kelayin. (Esiga tushib.) Innaykin, «bazmi jamshid»ni qizitmoq uchun may olib kirayin… (O‘ylab.) Innaykinchi? Innaykin… Innaykin… Kuyov pochchaning buyruqlari bilan qo‘yday bo‘g‘ozlatayin! Himmatingga balli, kuyov pochcha, himmatingga! Qilgan xizmatimizga xo‘p g‘alati mukofot bermakchisan, bilib yuribmiz. Dunyoda o‘zingdan boshqa eslik odam yo‘q deysan-a? Bo‘ronboyni bizga qayrab solmoqchi bo‘lasan, bilamiz! Bilib ishimizni qilamiz! (Tez chiqadir.)

O‘N BIRINCHI MAJLIS

Hech kim yo‘q (odamsiz sahna).

Uy ancha vaqt bo‘sh qoladir. Ichkari eshikni sekingina ochib Xola kiradir. Uyoq-buqqa qarab hech kimni ko‘rmagandan so‘ng indamasdan chiqib ketadir. Bir ozdan so‘ng tashqari eshikdan Polvon boshini tiqib qaraydir. Hech kim yo‘q-ku, men, kelinoyim bormikanlar deb edim, deydir, bir oz uq-buyoqqa qarab turgach, boshini olib eshikni yopadir. Bir ozdan so‘ng eshikdan Kal kiradir; qo‘lida feruza gulli, chiroylik tilla chavgincha bilan bitta katta va bitta kichkinagina qimmatbaho xitoy piyolasi.

O‘N IKKINCHI MAJLIS

Kal yolg‘iz

Kal (savgincha bilan piyolalarni so‘rining bir chekkasiga qo‘ygach, choyshabning orqasidan-tokchadan katta bir laʼl, yaʼni mis toboq oladir-da, so‘rining qirg‘og‘iga –o‘rta yerga joylashadir, so‘ngra haligi narsalarini o‘sha laʼlning ichiga olib qo‘yadir). Mana buning oti-«mayi nob»… Uzumning suvi… shu suvni ichkandan keyin, bizning marhamatli begimiz, beva bechoralarning ko‘z yoshlarini to‘kadirlar… Bizday beva-bechoralar begimiz uchun ko‘z yoshlarimiznigina emas, qonlarimizni ham to‘ka beramiz. Bizdaylardan mingtasini joni-bekning bir og‘iz amri-ya! Lekin, O‘lmas botirday odamning nozli qizi ham yosh to‘kib qoldi-ku! Ha, dunyo-shunaqa: birovning ko‘z yoshini birov qoldirmaydir. O‘lmas botir ham bir kun yig‘lab qolar, xudo biladir, hozir ham yig‘lab yotibdirmi?.. Bek kelguncha mana bu uzumning ko‘z yoshidan jindak ichib olayin! (Quyib ichadir.) Bu kecha «bazmi jamshid» kechasi: sal shirakayf bo‘lmasam bo‘lmaydir. (Ichkari eshikdan xola chiqadir-oldida Yorqin. Yorqin yasangan.)

O‘N UCHINCHI MAJLIS

Kal, Yorqin, Xola

Kal (o‘ynab-o‘ynab). Keling-e, kelinposhsha-e… ko‘zlarimiz to‘rt, quloqlarimiz o‘n to‘rt, intizorimiz bir yuz to‘rt, sabru toqatimiz mo‘lt-mo‘lt bo‘ldi… (Xolaga yaqinlashib). Oqargan sochlaringizga qurbon bo‘layin, ammajon! Xolajon! Kelinni xo‘b yasantirib, oro berib, xonlarning qiziday qilib olib kiribsizmi? (Xola kuladir. Yorqin juda xafa.) Kelinni qoldirib o‘zingiz sekin-sekin ichkariga qarab yo‘rg‘alasangiz ham bo‘ladir. (Yo‘rg‘alab ko‘rsatadir.) Hozir kuv to‘ra, bizning jo‘ra keladirlar!

Xola (Yorqinga nima qilay, deganday qilib qaraydir, Yorqin indamagach). Xayr, yaxshi qol bo‘lmasa, bolam! Kuyoving bilan shirin-shirin o‘ynashib, kulishib tong otdirg‘il! (Qizning peshonasidan o‘pib chiqadir.)

O‘N TO‘RTINCHI MAJLIS

Kal, Yorqin

Yorqin (juda ezilgan, umidsiz). Kal, beri kel. (Kal boradir.) Qani u?

Kal. Tashqariga chiqdi.

Yorqin. Bir-ikkita gapim bor edi, aytib olay deb edim, kirib qolarmi ekan?

Kal. Yo‘q, gapirabering. Tashqarida Polvon bor, u kirib kelayotganida yo‘taladir. Gapirabering.

Yorqin. Polvonga aytib qo‘yganmisan?

Kal. O‘zi biladir.

Yorqin. Chiq, aytib kel, bo‘lmasa ko‘nglim ishonmaydir. (Kal eshikdan boshini chiqarib aytadir.)

Kal. Gapiring, endi, qo‘rqmang!

Yorqin. Hali ham ko‘nglim tinchlana olmay yotibdi. Xayr, mayli, sekinroq gapiraman. (Og‘ir, qaltirab gapiradir.) Ish yomon. Xola hech narsamni qo‘ymadi, pichoqchamni ham olib qo‘ydi.

Kal (kulib). Men ham uyda hech narsa qoldirmadim, hamma narsani olib qo‘ydim.

Yorqin. Bu nima gap? Men endi bo‘g‘ib o‘ldiramanmi? Qanday qilaman. Uni bo‘g‘ishga kuchim yetmaydir…

Kal (kulib). Noz bilan o‘ldiring, noz bilan…

Yorqin (tajang, lekin og‘ir). Kal, sen meni aldab yurganga o‘xshaysan. Agar shu yo‘l bilan jon saqlamoqchi bo‘lsang, aldanasan. U vaqt men seni bir damda yo‘q qildirishga yarayman. Lekin, men senga yaxshilik qilayin deb edim.

Kal (kulib). Men ham sizga yaxshilik qilmoqchi bo‘laman. (Jiddiy.) Xotirjam bo‘ling, men sizni aldamayman, vaʼdamiz-vaʼda. Siz faqat, uyoq-buyoqqa ko‘z solib, hushyor bo‘lib tursangiz bo‘ldi. Innaykin, siz unga «Kal bu kecha tugaydir, oxirgi marta bir o‘yin qilib bersin!» deng. Shu-bas.

Yorqin. Bu nimaga? Foydasi bormi?

Kal. Oyimposhsha, Kal tog‘angiz foydasi yo‘q gapni gapirmaydir. (Jag‘idan silaydir.) Men o‘zim tashqarida-xuddi mana shu eshikning oldida bo‘laman. Lozim bo‘lsa chapak chalasiz. (Kulib.) Xotiringiz jam, ko‘nglingiz beg‘am, vazifangiz kam, ayshingiz «taralash» bo‘lsin!..

Yorqin. Qiziqchiligingni qo‘yatur, qilich-qalqon-chi?

Kal (sekin). Qilichni u o‘zi olib kiradir. Qalqon keyin kerak bo‘laturgan narsa, hozir qalqonsiz ham ish qilaberasiz. (Polvonning yo‘talgan tovushi.) Ana, endi kelayotibdir!

Yorqin (sekingina). Yigitlar tayyormi?

Kal. E… u keyin bo‘laturgan narsa. (Eshikdan Bek kiradir.)

O‘N BESHINCHI MAJLIS

Kal, Yorqin, Bek

Kal (Bekni sevinch bilan qarshi olib). Kelinchak tayyor. O‘g‘rilik mol bo‘lsa ham, lekin, juda joyida kelin, kuyov pochcha, keling. Qizginamiz muntazir sizga… (Bek yaqinlashadir, Yorqin bir chekaga chekinib turib, Bekka taʼzim bilan salom beradir.)

Bek. E qulluq, e, Oyimposhsha, qulluq! (Belidan qilichini yecha boshlaydir.)

Yorqin (darrov borib). Menga bersalar… (Olib supachaning bir chekkasiga qo‘yadir.)

Bek. Yo‘q, e, Oyimposhsha. U yerga qo‘ymang: bu-sipohning qilichi; basavlat qilib qoziqqa ilib qo‘yaylik! (Borib qilichni oladir. Yorqin besaranjon. Bek qoziq izlab uyni aylanadir.) Obbo kal o‘lgur-e, hunarini ko‘rsataman, deb uyda bitta ham qoziq qo‘ymabsan-da! Chiroylik bo‘lsun deganingdir-da endi. (Baland bir qoziq ko‘rib uzalib turib sopidan osadir.) Qalay Oyimposhsha, chiroylik bo‘ldimi?

Yorqin (zo‘rg‘a). Juda chiroylik bo‘ldi… (Yorqin bilan Kal bir-birlariga hayron bo‘lishib qarashadirlar.)

Bek. Shu kecha hamma narsa chiroylik bo‘lsun-da! Qani, o‘lturing!

Yorqin (Kalni ko‘rsatib ishorat qiladir.) Xo‘sh, o‘ltiramiz…

Bek (Kalga). Bor, chiq, chaqirganimda kirarsan. (kal taʼzim qilib chiqadir.)

O‘N OLTINCHI MAJLIS

Bek, Yorqin

Bek. Qani endi, Oyimposhsha, o‘lturing. (Yorqin sekingina, adab bilan yoniga o‘ltirar.) Qanday davlatga ega bo‘lganimni o‘zim ham bilmayman. O‘ngimmi bu, tushimmi?

Yorqin. O‘nglari, xudo xohlasa…

Bek. Xursandmisiz, oyim?

Yorqin (uyalib). Ming marta…

Bek. Ha-ha-ha! Shu choqqacha nimaga muncha tarang qildingiz?

Yorqin. Ilgariroq yetganlarida shoshilish bo‘lar edi-yu, ehtimol, oz muddat uchun bo‘lar edi. Endi sabr bilan, qanot bilan bo‘ldi, endi umrlik bo‘ldi…

Bek. Siz umrlik turishni xohlaysizmi?

Yorqin. Men otamning qiziman, shoxdan-shoxga qo‘nib o‘rganganim yo‘q edi…

Bek. Ha-ha-ha! Maʼqul, maʼqul! Po‘lat o‘g‘richi, u-shox emasmi?

Yorqin (qiynalib). U… oti bor, o‘zi yo‘q ekan… Uning otini eshitkanman, lekin, elining og‘zini to‘sib bo‘lmas ekan, yukini ham mening bo‘ynimga yukladilar… (Yig‘laganday bo‘ladir.)

Bek. (qo‘lini Yorqinning yelkasiga qo‘yib). Qo‘ying, yig‘lamang. Tegishib aytaman. Keling, yig‘ini qo‘ying, kulaylik, o‘ynaylik. (Yorqinga kichik, o‘ziga katta piyolaga may qo‘yadir.) Keling, mana, yig‘ingizni tarqatish uchun guldan yasalgan dori beraman.

Yorqin (oladir). Tikan suhbatida gul bo‘lmasa bo‘lmaydir, begim… (Ichadir.)

Bek. May o‘tkir bo‘libdirmi?

Yorqin. Mening uchun juda o‘tkir.

Bek. Men uchun o‘tkir emas-ku? (Yana quyadir.)

Yorqin (uyalib). O‘tkirga o‘tkir taʼsir qilarmidi?

Bek. Ha-ha-ha-ha! Maʼqul, maʼqul… Qani ichaylik!

Yorqin. Menga shu bittasi bas edi.

Bek. E, bu nima gap? Sizni «O‘lmas botirning qizi» deb kim aytadir? Ichabering!

Yorqin. O‘lmas botirning o‘g‘li emas, qizi deb hamma aytadir.

Bek. Ha-ha-ha! Maʼqul… Mayli shu bir piyolani iching!

Yorqin (oladir). Men bu kun janoblarining hamma buyruqlariga xo‘p deyman, lekin buyruqlarni tanlash ishini ham o‘zlariga havola qilaman. O‘ylaymanki, buyruqlar o‘zlariga munosib, shanlariga yarashar buyruqlar bo‘lur deb… (Bek ichadir, Yorqin Bekning ko‘zini g‘alat qilib turib mayni to‘kib tashlaydir.)

Bek. Bu gapingiz ham maʼqul… Buyruqni ham orqa-oldimizga qarabroq buyuraturganga o‘xshab qoldik. Mayli, mayli! Xo‘p!

Yorqin. Yo‘q, begim, buyura bersinlar.

Bek (o‘zi quyib ichib). Ishqilib buyruqlarni qaytarmaysizmi?

Yorqin. Yo‘q, aslo.

Bek. Ko‘p bo‘lsa ham-a?

Yorqin. Qancha bo‘lsa ham, qanday bo‘lsa ham… Lekin mening buyruq emas, kichkina bir iltimosim bor, agar qabul bo‘lsa…

Bek (o‘zi quyib ichib). Ha, balli-e, ayting, jon bilan. Ko‘z bilan…

Yorqin. Jonlari bilan ko‘zlariga arzimaydir. Faqat bir og‘iz so‘z bilangina…

Bek (yana o‘zi ichadir, boshi qizigan). Ayta bering, ayta bering!

Yorqin. Kalni oxirgi kunida bir o‘yinga solsak deb edim… Bazm qizisa…

Bek (mast). Kalni? Kalnimi? Xo‘p! Nima qilsa deysiz?

Yorqin. O‘yinga solsak.

Bek. O‘yinga solsak.

Bek O‘yinga? Xo‘p! Kalnimi? Xo‘p! (Chapak chaladir.) Kalni o‘yinga solsa! Xo‘p! Dunyoni o‘yinga solsak ham mayli! (Tikilib Yorqinga qarab turib birdan bo‘yniga qo‘lini tashlaydir.) Mana o‘yin… O‘yin… Yusuf-Zulayho o‘yini… (Yorqinni o‘pmak istaydir, Yorqin yuziga qo‘lining oldi tomonini qo‘yadir, Bek o‘padir. Eshikdan Kal kiradir.)

O‘N YETTINCHI MAJLIS

Bek, Yorqin, Kal

Kal (kirib, o‘zicha, birdan). Obbo, xudo urdi! (Kuladir.)

Yorqin (birdan qizarib). Ana, Kal kirdi!

Bek. A? Kal? Qani, Kal?

Kal. Mana men, begim! (O‘zicha.) Arshi aʼloga yetib qolibdir-ku, bu qari kuyov…

Bek. Bukun, bilasanmi, oxirgi kun!.. (Kelib.) A… Oxirgi kun deganimki… a… qizingning oxirgi qizlik kuni!.. Shu bukun bir o‘ynab berasan, Kal!..

Kal. Xo‘p, begim, xo‘p. Oxirgi kun bo‘laturgan bo‘lsa, mana men ham o‘ynayman, siz ham birgalashib o‘ynaysiz!

Bek. Men? Men ham o‘ynaymanmi?

Kal. Albatta, shu qizning to‘yida siz o‘ynamasangiz bo‘ladirmi?

Bek. Xo‘p, xo‘p! Boshla o‘yiningni!

Kal. O‘yinning avvalida biz ham jindak tomoqni ho‘llab, bek bo‘lib olaylik!

Bek. (baqirib). Nima bilan Kal?

Kal (Bekka o‘xshatib baqirib). Gul bilan…

Bek (kulib). Kal… Kal… Gul bilan… Gul bilan bek bo‘ladirmi? (Quyib berib.) Xayr, bo‘lsun! (Kal ichadir.) Qani, boshla endi! (Kal, turli hayvonlarning taqlidini qilib, oxirida ayiq bo‘lib o‘ynaydir.)

Bek. Ha-ha-ha! Balli, Kal, balli!

Kal (o‘yinni tugatgach taʼzim qilib). Qani, turing endi kuyovpochcha, bir eshikka chiqib kelaylik!

Bek. Nimaga?

Kal. Siz ham o‘ynamoqchi edingiz-ku!

Bek. Eshikka chiqmay… shu yerda.. shu yerda o‘ynasak bo‘lmaydimi.

Kal. Darrov chiqib kelamiz. Shunday eshikning tagiga… Men sizni yasantirib qo‘yaman, qizim kulaturgan bo‘lingda! (Bek «xo‘p» deb o‘rnidan turadir, Yorqin ham turib qo‘l qovushtiradir. Kal Bekni yetaklab olib chiqib ketadir.)

O‘N SAKKIZINCHI MAJLIS

Yorqin yolg‘iz

Yorqin. Bu nimaga ishorat? (Bir-ikki qadam bosib.) Kal o‘lgur nima uchun Bekni olib chiqib ketdi? (O‘ylaydir, ko‘zi birdan qilichga tushib.) Ha… yaxshi, Kal o‘lgur nayrangni boplabdir. (Qilichga yaqinlashadir.) Tuzoq yaxshi qurilgan. «Men Bekni olib chiqib ketdim. Qaytib kirguncha yarog‘li bo‘l!» degani ekan. (Cho‘ziladir, bo‘yi yetmaydir; irg‘ishlaydir, sapchiydir, yana yetmaydir.) Oh, bo‘lmadi! Bo‘lmadi! Ish buzildi… (O‘ylab.) To‘xta! (Yon-berisiga qaraydir.) Qo‘yib chiqqunday narsa yo‘qmi? (Devordagi choyshablarni ko‘tarib qaraydir.) Yo‘q! (May chavginchasini yerga qo‘yib-bir oyog‘i bilan ustiga chiqadir. Bo‘yi yetmaydir, qo‘li qaltirab yana tushadir.) Bo‘lmadi, bo‘lmadi! Eshikdan biror narsa topib kirayin, (Chavginchani joyiga qo‘yib ichkari eshikka boradir, eshik berk, ochilmaydir.) Eshikni ham berkitib qo‘yibdirlar… (Bo‘shashib.) Ish qo‘ldan ketdi, Bek Kalning xiylasini tushunib qolgan bo‘lsa kerakki, qilichini juda baland joyga ilibdir. Hoy Kal o‘lgur, ahmoq Kal, meni nobud qildi! Ilgarirak Kal o‘lgurni yo‘q qilib boshqa bir aqli borrog‘i bilan gaplashsam bo‘lar ekan. Kelib-kelib shu miyasi yo‘q Kalga ishonamanmi? (O‘ylab turib birdan supachaga chiqar, supachadan takchaga o‘tar, undan yana bir takchaga o‘tib qilichga cho‘zilar. Yetay-etay deganda Polvonning yo‘talgani.) Oh! (Irg‘ib yerga tushar.) Nobud bo‘ldim!.. Rasvo bo‘ldim! Tugadim!.. Endi qutilish yo‘q! (Eshikdan Bekni yetaklab Kal kiradi, Yorqin Bekni ko‘rgach, ixtiyorsiz kulib yuboradir.)

O‘N TO‘QQIZINCHI MAJLIS

Yorqin, Bek, Kal

Kal (Bekni Yorqinga ko‘rsatib). Mana bu kishi, sholipoyaning qorovuli bo‘ladir. Hozir sholipoyada o‘yinga tushganini ko‘rasiz. (Bek tentiraklanib yuradir.) Boshlasinmi?

Yorqin (zo‘rg‘a kuchanib). Mayli, xohlasalar boshlasinlar.

Bek (Yorqinga yaqinlashib). O‘ynasam… siz… siz o‘ynasam… xursand bo‘lasizmi?

Yorqin (og‘ir). Albatta, bukun xursandlik kuni-da, begim…

Bek. Siz nima bilan… ishqilib nima bilan… xursand bo‘lsangiz. (Raqs boshlamoqchi bo‘ladir.)

Kal. Shoshmang begim, qayliqto‘ra nay chalib bersinlar-da!

Yorqin. Men nay chalishni bilmayman.

Kal (qo‘ynidan kichkinagina bir nay olib berib). Bu kecha noz sig‘maydir, Oyimposhsha! Bek o‘ynaganda siz chalib berasiz. Siz o‘ynaganingizda Bek! Ha, boshlang! (Yorqin xohlamaganday olib o‘yin kuyini boshlaydir. Kal katta mistoboqni olib childirma qiladir.)

Kal. Ha, barakalla, o‘ynang shovvoz, o‘ynang!.. (Mistoboqni chalib dam uyog‘iga, dam buyog‘iga o‘tadir, aylanib yurib qizning yonida to‘xtab sekingina.) Qilichni oldingizmi?

Yorqin (sekin). Meni nobud qilding, Kal… Bo‘yim yetmadi.

Kal. Bo‘yim yetmadi? Yomon bo‘libdir-ku! (O‘ylab.) Xayr, xafa bo‘lmang, yo‘li topilib qolar. (Bekka.) Chaqqon, chaqqon o‘ynang shovvoz! Ha, mana men hozir havodor topib kelaman! Munday o‘yinchini xon ham ko‘rgan emas! (Mistoboqni chala-chala chiqadir. Bir ozdan so‘ng yana mistoboqni chalib kiradir. Yana o‘yin qiziydir. Bek, yaxshi o‘ynaydir; mast bo‘lsa ham berilib o‘ynagani uchun yaxshi chiqadir. Bekning o‘yinida qilich chopish, bosh olish, ot chopish, otni birdan to‘xtatish, qalqon ushlash harakatlari bor. Kal bir ozdan so‘ng Bekni to‘xtatadir.) To‘xtang, begim, ust-boshingizni tuzatib qo‘yay, jindak buzilib qolibdir. Orqangizni o‘guring! (Bek orqasini o‘giradir.) Qizim, kuyovning qamarlari qalay? Yaxshimi? Chiroylikmi? Kelishibdirmi? (Bekning kamariga orqa tomondan otashkurak, qalamdon, supurgi va boshqa turli-tuman narsalar ilingan. Kal, o‘shalarni tuzatmakchi bo‘lib turib qo‘ynidan pichoq oladir. Yorqinga ko‘rsatib turib Bekning orqa tomonidan kamariga osib qo‘yadir.) Mana, mana bu zarkokillarni, tumorchalarni ko‘rdingmi, qizim? (Pichoqni Yorqinga yana bir ko‘rsatib.) maza, qizim, maza? Munday kuyovni ikkala olamdan ham topa olmaysan!

Yorqin (xursand). Begim juda qiziq bo‘libdirlar. (Kuladir.)

Kal. Shuning yetti pushti o‘zi qiziq o‘tkan.

Bek. Ha-ha-ha!

Kal. Kulmang, begim. Hali o‘yinning uchdan birini ham o‘ynaganingiz yo‘q. Ha, boshlang shovvoz. (Yorqin juda sho‘x chaladir, Bek ortiqcha mast, yana berilib o‘ynaydir.)

Yorqin (chalishdan to‘xtab, yengil). Kal, bas endi, begimni charchatmaylik.

Kal (Bekka). Bas endi shovvoz, bo‘ldi. Keling, o‘lturing. (Olib kelib o‘lturg‘izadir.) Endi men chiqib ketay, qizim sizga o‘ynab bersin. (Sekin chiqadir.)

YIGIRMANCHI MAJLIS

Bek, Yorqin

Bek (ko‘zlari qizargan, hirslangan). Poshshoxon, endi siz ham o‘ynab berasizmi?

Yorqin (noz aralash). O‘yin bilmayman. Bilganimni loyiq ko‘rsalar jonim bilan… (Taʼzim qilib turadi.)

Bek. Qurbon bo‘layin, o‘ynang! (Orqasidagi osilgan narsalarni tortib uza boshlaydir. Yorqin ko‘rib qo‘rqib ketadir.)

Yorqin (tez borib, g‘alati qarash bilan qarab). Men o‘zim olib qo‘yay! (Pichoqdan boshqasini olib yerga tashlaydir, pichoqning o‘zi bilan bog‘langan ipini kesadirda, pichoqni belning kamariga-orqa tomondan qistirib qo‘yadir.) Bo‘ldi, begim. Kal o‘lgur kamarlariga ancha narsani ilib ko‘zidan ekan…

Bek. Dunyoning hammasini ilib qo‘ysa ham mayli, shu kecha… o‘ynang, qo‘ygan!

Yorqin (noz bilan nayni berib). Chalib bersinlar bo‘lmasa… (Bek nayni olayotib Yorqinning qo‘lidan tutib oladir. Ikkalasi bir oz jim qoladirlar. Bekning hirslangan ko‘zlari qizda, qiz kulib-qizarib yerga qaraydir.) O‘yindan keyin, begim. Chalsinlar!

Bek. Qaysi mashqni chalay, ko‘zidan?

Yorqin. Hohlaganlarini…

Bek (qo‘lini yana ham o‘ziga tortib.) Ayting, ko‘zidan!

Yorqin. Bo‘lmasa «Dilxiroj»ni chalsinlar! (Bek Yorqinnnig qo‘lini bo‘shatib yuborib «Dilxiroj»ni sekin-sekin boshlaydir. Yorqin sekin-sekin yerga qarab uyni aylanadir. Shavq kuchayib-tezlangandan so‘ng Yorqin o‘yinga boshlaydir.) Yorqin uzoq, chiroylik, hirs qo‘zg‘atuvchi qilib o‘ynaydi, tez-tez Bekning qarshisiga yo‘rg‘alab borib muqom qiladir. Bek juda qizib ketadir. Bek birdan nayni irg‘itib tashlab Yorqinga qarab yuguradir. U, o‘zini o‘nglaguncha mahkam quchoqlab olib supachaga yotqizadir, Yorqin pastda, Bek ustida; Yorqin Bekni quchoqlagan bo‘lib, turib belidan pchiqni oladi-da, to‘shakchaning tagiga joylaydir.

Yorqin (qaltirab, zo‘rg‘a.) Begim, tursinlar, qiynalib ketdim…

Bek (ovozi titroq, yuragi o‘ynoq). Bo‘lmaydir, ko‘zidan… Toqat qolmadi… Endi hech bir bahonaga unamayman… Meniki bo‘lasizmi, yo‘qmi? (Yorqin jim.) Bo‘lasizmi, yo‘qmi?

Yorqin (zo‘rg‘a). Shamning bittasini o‘chirib, bittasini tokchaga olib qo‘ysinlar!

Bek. Innaykin-chi?

Yorqin (zo‘rg‘a qaltirab). Innaykin… bilganlari!.. (Bek turib shamning bittasini o‘chiradir, bittasini tokchaga-bir burchakka olib qo‘yadir; supacha qorong‘ulikda qoladir. Bu orada Yorqin pichoqni olib yengiga joylaydir. Bek yana -qichqirib kela boshlagach, o‘rnidan irg‘ib turib qochadir. Bek quvlaydir. Uzoq quvlashadirlar. Bek qutirgan tuyaday bo‘kirib, quchog‘ini ochib, hirs bilan quvlaydir. Yorqin, bir burchakka borib qisiladir. Bek, berigi burchakdan quchog‘ini keng ochib, yugurib borayotganida Yorqin ham quchoq ochib yugurib keladir-da, pichoqni qattiq zarb bilan Bekning ko‘kragiga qadaydir… Bek bir-ikki martaba yovvoyi tovush chiqarganidan keyin «gurs» etib yiqiladir. Yorqin pichoqni sug‘urib tashlaydir, ranggi o‘chgan, oppoq oqargan. Bir oz qo‘rqib qarab turgandan keyin o‘likning qo‘ynida bir qog‘oz ko‘rib qoladir-da, darrov engashib oladir). Bu qanday qog‘oz. (Boshini o‘qib ko‘rib.) Otamga! (Yugurib borib ikkala shamni ham yoqadir. Hansirab turib o‘qiydir.) Bu nima? Bu qanday gap? Sira tushunmay qoldim? (O‘ylab ketadir.) Mana buning qilgan hiylalaridan biri bo‘lmasin? Otamni aldash, meni osongina xotin qilib olish uchun qurilgan tuzog‘i bo‘lmasin? (O‘ylab). Ha… o‘zi ham kecha maqtanib turib edi… Shu xil hiylalar Po‘latning boshiga yetarmi ekan? (O‘ylab turib birdan o‘rnidan turib ketadir.) Agar boshiga yetkan bo‘lsa-chi!.. Yo‘q! Yo‘q!.. Muning oldini… Gap yana Kalda. Kal chinakam odam bo‘lsa bu ishni eplaydir. (O‘ylab, birdan sevinib ketib.) Po‘latni ilintirish uchun qurilgan tuzoq bilan yovlarini ilintirsak-chi? (O‘zi kuladir. Birdan qarsak chaladir.) Kal, kal!.. (Eshikdan Kal kiradir.) Polvonni ham chaqir!.. (Kal Polvonni chaqiradir.)

YIGIRMA BIRINCHI MAJLIS

Yorqin, Kal, Polvon

Kal (kirib). Bu nimasi, Oyimposhsha! (Orqasiga tisariladir.)

Polvon (kirib). Ha, ish saranjom bo‘libdir-ku! (Sira qo‘rqmasdan o‘likni tomosha qiladir.) Shunday azamat kishi-ya… (Yorqin o‘ylanadir.) Kal, menga qara, haligi mendan olgan pichoq qani?

Kal (garang). Qaysi?

Polvon. E… haligina dandonsoplik pichog‘imni olmadingmi?

Yorqin (uyg‘onganday bo‘lib). Qanday pichoq? Dandonsoplik dedingmi? Bekning boshini yegan pichoqdir? Men irg‘itib yuborgan edim, qara!..

Polvon (qarab topib oladir). Qip-qizil qon bo‘lib yotadir. (Olib arta boshlaydir.)

Yorqin. Kal! (Kal jim). Hoy, imonsiz, qo‘rqoq Kal, menga qara! Bo‘ronboylar nima bo‘lgan?

Kal (zo‘rg‘a). Bo‘ronboylar tayyor…

Yorqin. Sirdan ogohmi?

Kal. Ogoh…

Yorqin. Bo‘lmasa, boshqalarini qo‘yib turib eng kattasini-Bo‘ronboyni chaqirib kel, bor1 (Kal indamasdan, sekin chiqadir.)

YIGIRMA IKKINCHI MAJLIS

Yorqin, Polvon

Yorqin (sekin yurib qilichning yoniga boradir. Ko‘zi qilichga tushgach to‘xtaydir). Polvon, beri kel! To‘nkak bo‘lib yot! Pastroq! (Ustiga chiqadir.) Sal ko‘taril! Tag‘in ham ozroq! Ha, bo‘ldi! (Qilichni olib irg‘ib tushadir.) Qulluq, senga Polvon! Xizmatlaringni aslo esimdan chiqarmayman. (Polvon Yorqinga yaqinlashadir. Ko‘zlari hirslanib-yonib ketadir. Yorqin sezib qolib g‘alati bir kulish bila kuladir, so‘zni burib.) Po‘lat botirni taniysanmi?

Polvon. Taniyman.

Yorqin (qilichni ko‘rsatib). Mana shunday toza qilichlar mana bu Bekka o‘xshagan noinsof zolimlarga emas, o‘sha Po‘lat botirga o‘xshagan insofli, haq yo‘lida tortishib yotgan azamatlarga kelishadir. Bu zolimlarga sening haligi pichog‘ing ham uvol, hayf!… Lekin sening u pichog‘ing tabarruk pichoq!.. U noinsof bir bekni o‘ldirdi-yu, lekin meni, Kalni, seni, hammadan kerakligi bechora. Xolani o‘limdan qutqazdi!

Polvon (birdan ranggi o‘chib). Xolani? Qaysi xolani?

Yorqin. U… ichkarida oshxonada yotib turaturgan bir mushtipar kampir bor-ku? (Polvon jim, qattig‘ oqargan, pichog‘i qo‘lidan tushadir. Yorqin unga qaraydir.) Yo… Yo… Bechora kampirni ham saranjom qildinglarmi? Nimaga ranging o‘chdi? Polvon!..

Polvon (zo‘rg‘a). U kampir… mening onam!!

Yorqin (larzaga kelib). Sening onang!! (Ikkalasi ham jim.)

Parda tushadir$kitap$, 2099) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yorqin-oy', 'uz', 4, $kitap$Beshinchi parda$kitap$, $kitap$Bu parda o‘n uch majlisdan iboratdir

ARALASHADILAR

(kirish tartibi bilan)

Chol-dilkash, nuroniy chehrali bir chol, 60 larda.

Qorovul yigit-qo‘shindagi yosh yigitlardan biri, 30 larda.

1 va 2 yigitlar-bular sham shunday.

Po‘lat-bir oz o‘zgargan, urush qiyofatida.

1 va 2 chopar yigitlar-yuqoridagilar kabi.

O‘lmas botir –juda oz o‘zgargan, faqat iztirob asari bor.

Kal-o‘sha Kal, bu joyda juda jiddiy.

Po‘latning qarorgohi Tog‘ yonbag‘riga tikilgan chodir, keng, uy kubi. Ziynat yo‘q. Yolg‘iz devorlariga qilichlar, qalqonlar ilingan. To‘rida toshdan bir kishilik supacha. Ustiga bitta po‘stak yopilgan. Uning yonlariga to‘ngaklardan supachalar qilingan, ularning ustlarida gilamlar.

Chol yolg‘iz, bir chekada o‘ltirib xayol suradir. Bir ozdan so‘ng o‘zicha so‘zlamakka boshlaydir.

BIRINCHI MAJLIS

Chol yolg‘iz

Chol (o‘zicha). Bu ishlarning oxiri nima bilan saranjom toparkan? Bu bog‘bondan chiqqan botirimiz hech bir kuchga bo‘yin egmak istamaydi. Bilmayman, uning ko‘nglida xonga qarshi tog’-tog‘ adovat bormi? (Jim.) Insof qilinmaydir; eng aqlli, donishmand odamlar ham insofini qo‘lidan berganlar. O‘lmas botirday donishmand, ziyrak odam bormi? U ham bo‘lmas xonning etagiga yopishib olib, bukun, butun el-yurt dod deb turgan xonni qutqazmoq uchun tortishib yotadir. Tavba, zamonamizning donishmandlari zolimlarning duogo‘yi bo‘ldilar. Afsus, afsus! (Jim.) Lekin, xonlik bizning bog‘bondan chiqqan Botirimizdan boshqaga kelishmaydir. Boshda 13-14 kishi bilan ish boshlab, mana 3 oyning haddida necha ming kishilik xon qo‘shini bilan savashaturgan bir kuchga ega bo‘ldi. Hamma qiliqlaridan ko‘rinadirkim, munda mahzi adolatdan boshqa narsa yo‘q. Shunday odamning qo‘li yuqori bo‘lmasdan, agar bir qonxo‘r, zolimning qo‘li yuqori bo‘lsa… falak tugil har kimdan qaytib ketaman! (Jim.) Bu kunlar ishni uzil-kesil qilaturgan kunlar. Hozir Po‘lat botir bilan O‘lmas botir o‘zlari maydonga tushkanlar. Bu kun yo erta bu kurash bartaraf bo‘ladir. (Jim.) Shu choqqacha maydondan birorta odam kelmadi, bilmadik, nima xol bo‘ldi ekan? Kech ham yaqinlashib keladir, bu kun ham bartaraf bo‘lmay, ertaga qolarmikan? Qani, yigitlar so‘ray-chi, nimalar eshitdi ekan. (Chaqiradir.) Hoy yigitlar! Yigit! («Hov!» degan tovush eshitiladir.) Buyoqqa kir! (Eshikdan Qorovul yigit kiradi.)

IKKINCHI MAJLIS

Chol. Qorovul yigit

Qorovul. Ha, ota zerikib qoldingizmi?

Chol. O‘g‘lim, maydondan hech bir xabar yo‘qmi?

Qorovul. Yo‘q, ota, hali-hozir hech bir xabar yo‘q. Hech kim kelmay yotibdir. Baʼzida qattiq-qattiq qiyqirgan tovushlar sal-pal eshitilib qoladir. Yov yigitlari balandga tirmashib qoldi, shekilli. (O‘ltiradir.)

Chol. Unday bo‘lsa bukun bartaraf bo‘lib ketarmikan, o‘g‘lim?

Qorovul. Na bilay. Kech yaqinlashib qoldi, bukun ham qolaturganga o‘xshaydir. Lekin ota, yov yigitlari o‘ngurga yetib qolgan emishlar. O‘ngurga chiqib olsalar, ishimiz yomon emasmi?

Chol. Yo‘q, bolam, o‘ngurga chiqish juda qiyin. Agar bu yoqdan biz urib berib tursak, yovni o‘ngurga yaqin yo‘latmaymiz! (Bir oz jim.) Oh, bizning Po‘lat botir yengib ketsaydi, o‘g‘lim, shu mamlakat ko‘z yoshi to‘kishdan bir oz to‘xtar edi.

Qorovul. Hamma yurt Po‘lat botirning tarafida-ku, shunday bo‘lsa ham O‘lmas botirning oshig‘i olchi kelayotibdir, deydilar. Bilmadik, haq ham shunday xor bo‘larmi ekan?

Chol. Haq-ku, hech vaqtda xor bo‘lmaydi-ya, bir kun yana yuzaga chiqadi-ya. Lekin, bolam, Po‘lat botirning uzugi yo‘qolganidan beri ko‘nglim qora, o‘sha yo‘qolishdan folibad qilaman.

Qorovul. Ha, aytgancha-ya: o‘sha uzukni kim oldi ekan?

Chol. Mendan ilgari botirimizning yonida xizmat qilib yurgan masxaraboz bir Kal bor edi-ku? O‘sha olib ketgan. Undan boshqa odam eplab ololmaydir.

Qorovul. Rosti ham, uzuk bilan birga o‘sha Kalning o‘zi ham yo‘qolib ketdi-a?

Chol. Ha, barakalla, bolam, Kalda gap ko‘p edi. (Jim.) Mana men o‘sha uzukning yo‘qolishini folibad qilaman, o‘g‘lim. U uzukda gap ko‘p edi, tabarruk uzuk edi, bilasanmi o‘g‘lim, u uzukni bizning Po‘lat botirimizga kim bergan?

Qorovul. Yo‘q, ota, bilmayman.

Chol (sekin jilmayib). U uzukni Po‘lat botirga O‘lmas botirning qizi bergan…

Qorovul. Ha, ha, o‘sha qiz bizning botirni yaxshi ko‘rar ekan, deb men ham eshitgan edim.

Chol. Ha, barakalla. Po‘lat botirimiz ilgari o‘sha O‘lmas botirning bog‘boni edi-da. Xonning zulmiga chidayolmay, innaykin o‘sha O‘lmas botirning yomonliklariga toqat qilolmay, allaqanday bir dardi qo‘zg‘alib, mana bukun tog‘larga chiqib o‘ltiribdir. Chiroylik, ozoda, so‘lim bog‘larni tashlab, mana, bu sart toshli tog‘larda yarim och, yarim to‘q yuribdir.

Qorovul. Rost ota, rost. Bor bo‘lsun, bizning botirimiz, lekin!

Chol. Bu kun «O‘lmas botir qo‘shin boshlab urushgali chiqar emish», degan ovoza bo‘lib qoldi unda biz pastda-soyning bo‘yida edik. O‘sha ovoza botirimizning qulog‘iga ham chalingan ekan, ilgari menga o‘sha ovozani aytib berdi, innaykin kulib turib «O‘lmas botirning eng tabarruk uzugi mening qo‘limda; agar zolimlarning tarafini olib menga qarshi tig‘ ko‘tarsa, boshini ham uzukka qo‘shib qo‘ya qolaman», dedi. Ana shuni o‘ylab turib uzukning yo‘qolganidan folibad qilaman. (Tashqarida sharpa, qorovul yugurib chiqadir.) Kim keldi ekan? Maydondan xabar keldi, shekilli. (Chol ham chiqadir. Tashqaridan gaplashgan tovushlar eshitiladir. Bir yo‘g‘on tovush: «E… ish bo‘lmay qoldi. Po‘lat botir uch joydan yarador bo‘lib yig‘ildi, hozir olib kelayotibdirlar» deydir. So‘zlasha-so‘zlasha Chol bilan yana ikkita yigit kiradilar.)

UCHINCHI MAJLIS

Chol. 1 va II ichi yigitlar

Chol. Po‘lat botir yarador bo‘lib qatordan chiqqan esa, endi nima bo‘ladir, bolam?

I yigit. O‘zi yarador bo‘lib yiqildi-yu, lekin, darrov Yo‘lchibekni chaqirib olib o‘rniga qo‘ydi: «Mahkam bo‘lasan, bo‘shashmaysan, bugun chidab bersang, ertaga yov bo‘shashadir» dedi.

Chol. Bilmadim. Bolam, foydasi bo‘larmikan?

II yigit. Yo‘lchibek ham Po‘lat botirdan qolishmaydir-ku, lekin, yigitlarning mazasi qolmadi. Ayniqsa, o‘ngurdagi yigitlar juda yomon charchadilar.

Chol. Bu gapni gapirma, bolam, agar bu gaping rost bo‘lsa yurtning yana sho‘ri quridi. (Tashqarida sharpa g‘ovur-g‘uvur, «yo‘l ber! Qoch! Sekin-sekin!» tovushlar.)

I yigit. Botirni olib keldilar, shekilli. (Yugurib chiqadir, orqasidan II yigit chiqadir, chol qolib Po‘latning joylarini tuzatadir. Po‘lat, ikki yigit, ularning bo‘yinlariga qo‘lini tashlagan. Kiradir. Sekingina joyiga o‘tqazib, bir necha bolishga yonboshlatib qo‘yadirlar. Uning yaralari bog‘langan, o‘zi garang-karaxtdir. Chodir yigitlar bilan to‘ladir.)

TO‘RTINCHI MAJLIS

Chol, Po‘lat, yigitlar

Po‘lat (bir ozdan so‘ng boshini ko‘tarib sekingina ko‘zini ochadir). Muncha kishi bu yerda nima qilib turibsizlar? Bir menga, jindek yaraga shuncha odammi? Boringlar, boringlar, maydonga kiringlar! Yovni yengmasdan kelsanglar, men sizdan rozi bo‘lmayman? (Hamma bir-bir chiqadir.)

BESHINCHI MAJLIS

Po‘lat, Chol

(Chol ham devordan bir qilich olib chiqa boshlaydir.)

Po‘lat. Ha, ota, siz qaerga ketayotibsiz?

Chol. Bolam, urush maydoniga. (Kulib.) Yovni, xudo xohlasa, mana men yengib kelaman!

Po‘lat. Himmatingizga balli, ota, lekin, mening yonimda qolganingiz yaxshi, siz bilan gaplashaturgan gaplarim bor. (Chol indamasdan qilich-qalqonni joyiga qo‘yadir.) O‘lturing!

Chol (yaqin kelib)! O‘g‘lim, yarangni o‘zim dori-darmon qilib, yaxshilab qayta boshdan bog‘lab qo‘yaymi?

Po‘lat. Yo‘q ota, o‘lturing. Yara degan narsa hech gap emas, tezdan tuzalib ketadir. Birdan uch yerimga qilich tegmaganda, qatordan chiqmas edim. (Chol yaqiniga o‘ltiradir.)

Chol. Bir qilich o‘ng qo‘lingga tegibdir, bolam. (Bir oz jim.) Chap qo‘ling bilan qilich chopa olmaysanmi?

Po‘lat. Yo‘q ota, bizning ponsotlarimiz orasida ham chap qo‘l bilan qilich chopaturganlari yo‘q. Yigitlarimiz orasida ham ikkitagina bor.

Chol. O‘lmas botir chap qo‘lida chopa olar ekanmikan?

Po‘lat. O‘lmas botir demang, O‘lmas deng: O‘lmas ham demang, qonxo‘r deng, qonxo‘r! (Bir oz jim.) U chap qo‘lida ham chopadir… Hatto… uning qizi ham chap qo‘lida chopar edi… (Yuzida uzoq bir xayol seziladir.)

Chol. Aytkan-cha, o‘sha qiz qaerda ekan hozir?

Po‘lat (uzoq jim, so‘ngra). Ota, bir sir bor edi, sizga aytmasam bo‘lmaydir, bir haftadan beri berkitib keldim, endi berkitishga imkon qolmadi.

Chol. O‘g‘lim, mendan hech qanday siringni berkitma. Men sening uchun kerak bo‘lsa, jonimni berishga tayyorman.

Po‘lat. Qulluq, ota, qulluq. (Og‘ir dam olib.) O‘sha qiz bilan mening o‘rtamdagi gaplarni eshitganmisiz?

Chol. Ha, bir oz eshitkanman, bilaman.

Po‘lat. O‘sha qizning otidan bir xat oldim.

Chol. Xat? Qiziq, qanday xat?

Po‘lat. Xatda: «Mening boshimga yomon kunlar tushdi, xudo xohlasa, tez fursatda qutilib sening yoningga boraman. Iloji bo‘lsa, yigitlaring qatorida bir yigit bo‘lib urushga kiraman» debdir.

Chol. O‘g‘lim, yomon odamlar yana tag‘in birorta sho‘rni sening boshingga ag‘darish uchun qilmaydilarmi ekan? Ehtiyot bo‘l, o‘g‘lim.

Po‘lat. Bilmadim, ota, bilmadim, men bu yerda, otasi ham bu yerda bo‘lgandan keyin u qiz qanday qilib mening yonimga kela olar ekan?

Chol. Uzuging yo‘qolganidan, o‘g‘lim, men folibad qilib qoldim. Ishqilib, ehtiyot bo‘l.

Po‘lat. Ota, xotin kishi aralashgan ishda folibadlar ko‘p vaqt to‘g‘ri keladir. Lekin, men xotin kishidan ko‘lankaga o‘xshab hammavaqt qochib yuraman-ku?

Chol. Xotin kishi qochganni battar quvalaydir, bolam. Sen ko‘lankaga o‘xshab qochsang, u oftobga o‘xshab quvlaydir. Ishqilib, seni tangri asrasin, bolam.

Po‘lat (og‘ir). Ota, folibadingiz to‘g‘ri. Yov yigitlari o‘ngurga yetib qoldilar. Bizning o‘ngurdagi yigitlarimiz juda yomon charchagan. Endi, biz yutqizamiz, shekilli… (Jim.) Yarash so‘rab O‘lmasga elchi yuborsakmi deyman? Hozir yarashsak, hech bo‘lmaganda, yigitlarimizning jonlarini saqlab qolish sharti bilan yarashib olar edik. Ular o‘ngurga chiqsalar biz tamom bo‘lamiz! (Uzoq jim. Tashqarida sharpa, g‘ovur-g‘ovur, bir ozdan so‘ng hansirab-hovliqib, bir yigit kiradir.)

OLTINCHI MAJLIS

Po‘lat, Chol, bir chopar yigit

I chopar (hansirab so‘zlaydir, qorovul yigit chodirning eshigi yoniga kelib tinglab turadir). Botirim, yov yigitlari o‘ngurga chiqishib qolishdi. Yo‘lchibek berigi tarafdagi yigitlardan birmunchasini o‘ngurga ko‘chirdi, hozir o‘ngurda juda yomon qattiq chopish bo‘layotirdir, Yo‘lchibekning o‘zi ham o‘ngurda.

Po‘lat (uzoq o‘ylagach). Katta-katta toshlarni ag‘darib soy bo‘yi yo‘lini butkul berkitib tashlanglar va u yerdagi yigitlarning hammasini o‘ngurga jildiringlar. Bir ish qilib yovni o‘ngurdan haydab tushirish kerak. Bir nechta kishi balandga chiqib o‘ngurga tosh yumalatsin, o‘zimizning yigitlar qo‘shilib nobud bo‘lsa ham mayli… Ishqilib yovni o‘ngurdan pastga haydash kerak. Shunday qilsak yovning ancha shashti qaytadir. Ungacha biz buyoqdan to‘g‘rilaymiz… Boshqa iloji yo‘q! Bor! Tez borib Yo‘lchibekka ayt! (/ijinib.) Agar qo‘lim yarador bo‘lmasa o‘zim borar edim! (Chopar chiqadir.)

ETTINCHI MAJLIS

Po‘lat, Chol

Po‘lat (og‘ir). Bo‘lmaydir, otajon, bo‘lmaydir. Har nima qilganimizda ham bo‘lmaydir. O‘ngurni saqlash yov pastda vaqtida mumkin edi, endi yov yigitlari o‘ngurga chiqib solishayotgan bo‘lsa, uni saqlab bo‘lmaydir. (O‘ylab ketib). Yana yuztagina yangi charchamagan yigitim bo‘lsaydi, yovni o‘ngurdan surib tushirib, yo‘llarga tosh yumalatdirib yuborar edim. Shunday qilsak yov charchaguncha o‘zimiz ham turish bera olar edik. Yovning charchashiga ham ko‘p qolmagan edi…

Chol. Noumid bo‘lma, bolam. Haligi aytganlaringni qilsalar ish yana jonlanib ketar.

Po‘lat (og‘ir). Yo‘q, ota, ish qo‘ldan ketgan. Kechgacha qatorimizning o‘zi ham buzilg‘usidir. Yigitlarimiz bitta-yarimta qocha boshladilar. Ular ham ishning xunuk borishini sezib qoldilar, shekilli. Yo‘lchibekka o‘xshagan eslik, botir, o‘lsa ham maydonda mard ketaturgan yigitlarimiz kam. O‘lmas tomonda bo‘lsa unday yigitlar bitta ham yo‘q… Hammasi O‘lmasning haybatidan qo‘rqib urushadir. Bo‘lmasa, u qonxo‘r o‘sha yigitlarning bittasiga bo‘lsun kulib muomala qilgan deysizmi? Yo‘q, yo‘q, hammavaqt g‘azabu qahr… Bizda, xudoga shukur, birmuncha mard yigitlar bor. Shunday bo‘lsa ham biz yutqizamiz… (Og‘ir dam olib.) Biz charchadik. Endi yigitlarimiz chiday olmaydirlar. Haligi qochishlari ham zerikkanlaridan. Men ishning xunukligini yarador bo‘lmasdan burun bilgan edim. Yo‘lchibekni ish boshiga qo‘yib, yigitlarni qiziqtirganimning sababi, shu yarash taklif qilingan vaqtda dushmanni baʼzi bir shartlarga ko‘ndirmak uchun edi. (Qatʼiy.) Endi, baʼzi bir shartlarni qo‘yib turib yarashmakdan boshqa chora yo‘q!

Chol (og‘ir dam olib.) Bolam, bu qanday gap? Men o‘zimga folibad qilib yurgan bo‘lsam-da, yengishdan sira umid uzmagan edim… Axir, biz haq edik.

Po‘lat (og‘ir, zaharli jilmayib). Shunday ekan-a, ota, haq ham joyi kelganda, shunaqa yengilib berar ekan… (Qatʼiy.) Hozir ikki tarafli bo‘lish mumkin emas, ishni qizig‘ida bir taraf qilish kerak.

Chol. Yana o‘zing bilasan, bolam. Men sendan ajralmayman. (Bir oz jim.) Xo‘sh, endi nima qilmoqchi bo‘lasan? (Po‘lat jim, Po‘latga qaraydir!)

Chol. Endi nima qilmoqchi bo‘lasan, dedim.

Po‘lat (o‘yda). Endimi? Men ham shuni o‘ylab turibman. (Uzoq jim. So‘ngra birdan.) Ota, men bir ish qilib maydonga borayin, uyoq-buqqa ot chopib yigitlarni qiziqtirib turayin. Siz yigitlardan ikkitasini olib elchilikka boring!

Chol. Voy, bolam-e.. kelib-kelib yovning yoniga omon tilashga boramanmi?..

Po‘lat (qatʼiy). Boshqa iloji yo‘q. Hozir borsangiz yengilgan bo‘lib bormaysiz, albatta, baʼzi bir shartlarni qo‘yamiz. Qabul qilib yarashsa-yarashdi, bo‘lmasa bitta qolgunimizcha urushib, mardlarcha o‘lamiz-da! Shartlarimizga unasa, yigitlarimizning jonlarini salomat saqlab qolar edik, hammadan ham ularning ota-ona, qavm-qarindoshlarini, bizning o‘z boshimiz mayli, keta bersin… shartlarimizni, inniykin, boshqa gapira turgan gaplarni yo‘lda aytib beraman. Mening otim shu yerdami?

Chol. Shu yerda bo‘lsa kerak. Xabar olaymi? (Chiqadir, tez qaytib kirib.) Shu yerda ekan.

Po‘lat. Turaylik bo‘lmasam. (O‘rnidan turadir, chol yo‘lamakchi bo‘ladir.0 Qo‘ying, ota, o‘zim baquvvatman. (Chiqa boshlaydirlar, tashqarida yigitning tovushi: «Oq bayroq! Kim u, g‘or tomondan oq bayroq ko‘tarib kelayotganlar?» Bular joylarida to‘xtab qoladirlar. Yigit so‘zlaydir: «u… buyoqdan bir yigit chopib kelayotibdir. Hoyov! Hoy!…» Bular bir-birlariga qaraydirlar.)

Po‘lat. Ota, nima gap? «Oq bo‘yroq» deydirmi? Nima balo. Biznikilar o‘zlaricha oq bayroq ko‘tarib yuborgan bo‘lsalar-a?

Chol. Yo‘q, bolam, biznikilar sening buyrug‘ingdan chiqmaydirlar. (Tashqarida yigitning tovushi: «Urush ham to‘xtaydimi, deyman? Shovqin-suron eshitilmay qoldi. Hoy yigit, Tez kel! Chop!!)

Po‘lat. Yigit kim ekan? Bir balo bo‘lganga o‘xshaydir…

Chol. Bolam, yigit kelguncha o‘ltirib tur. Bo‘lmasa toliqib qolasan. Yigit kelsin, ahvolni bilaylik, shunga qarab ish qilarsan. (Sekin borib joylariga o‘ltiradirlar.)

Po‘lat. Ko‘nglim allaqanday og‘ir voqealarni seza boshladi. (Birdan.) Yo‘q, ota, biz qo‘limizdan kelganni qildik. Agar yenga olmasak ham bizni hech kim ayblay olmaydir. Hali ham uch-to‘rt oydan beri savashamiz! Hech bo‘lmaganda nomimiz qoladir-ku! Bizdan keyingilar jabru zulmga qarshi mana shunday bosh ko‘tarib chiqishning mumkinligini bizdan o‘rganib qolsalar, shu ham biz uchun katta gap! (Tashqarida yigitning tovushi.) «Kimsan, hoy yigit? Chop! Tez bo‘l!» Yigit ham tezroq kela qolmadi… (Jim. Tashqarida ot yurgan tovushlar, oyoq tovushlari: boyagi yigitning tovushi «Choparmisan? Bor, kir! Orqangdagi oq bayroq ko‘targan otliqlar kim? Nimaga javaob bermaysan? Hoy!!! II chopar hansirab, hovliqib kiradi. Orqasidan dumma-dum qorovul yigit. U, eshik oldida to‘xtab tinglaydir.)

SAKKIZINCHI MAJLIS

Po‘lat, Chol, II chopar

II chopar (hansirab). Botir!

Po‘lat (og‘ir). Hovliqma! Nima gap!

II chopar (bo‘g‘iqroq hansirab). Yov yigitlari bilan o‘ngurda juda qattiq urush bo‘layotgan edi, yov tomon birdan har yerda oq bayroq ko‘tarib yubordi, ular, har joyda barobar urushdan to‘xtadilar. Biz ham to‘xtadik. Hozir har kim turgan joyida turib qoldi.

Po‘lat. Siz oq bayroq ko‘tarmadingizmi?

II chopar. Yo‘q. Biz ko‘targanimiz yo‘q. Yo‘lchibek aytdiki, «Yov urushdan to‘xtasa, biz ham to‘xtab dam olaylik. Lekin, bayroqni Botirdan beruxsat ko‘tarmaylik!» dedi.

Po‘lat. Barakalla, juda yaxshi qilibdir. Tez borib ayt: hali bayroq ko‘tarmay tursinlar. Kerak bo‘lsa, o‘zim buyuraman. (Cholga.) Yo‘lchibekning ancha esi bor. Lekin qo‘li yuqori bo‘lib turgan vaqtida.. (birdan II choparga) Nimaga qarab turibsan? Bor, tez!

II chopar (sekin). Boshqa gap-molingiz yo‘qmi ekan deb edim… (Chiqa boshlaydir.)

Po‘lat. To‘xta, menga qara! Sening orqangdan kelayotgan oq bayroqlilar kimlar?

II chopar. Men ko‘rmadim.

Po‘lat. Ko‘rmadim? (Chaqiradi.) Yigit! (Eshik oldida tinglab turgan qorovul yigit kiradir.) Boya nima deb turgan eding, oq bayroq ko‘targanlar dedingmi?

Qorovul. Ha, boya oq bayroq ko‘targan otliqlar yiroqda ko‘ringan edilar, endi hozir ular ham yaqinlashib qoldilar.

Po‘lat (II choparga). O‘shalarni sen ko‘rmadingmi?

II chopar. Yo‘q, men ko‘rmadim.

Qorovul. Botirim, bu bilmasa bilmayturgandir. Ular mana bu o‘ng tomondan-g‘orning tagidagi yo‘l bilan kelishib yotadirlar. Bu bo‘lsa mana buyoqdan, o‘zimizning katta yo‘ldan keldi.

Po‘lat (o‘yda). Ha… shunday degin. (Bir oz jim. Birdan.) Bor, ishingga bor! (II choparga.) Tez bo‘l, sen boyagi gaplarni Yo‘lchibekka yetkaz! (Ikkalasi chiqadirlar.)

TO‘QQIZINCHI MAJLIS

Po‘lat, Chol

Po‘lat (o‘yda). Ota, hali men nima deb turib edim? Gapim chala qoldi. (Chol jim, bir oz o‘ylagach.) Ha… men demakchi edimki, qo‘li yuqori kelib turgan vaqtida yovning birdan bu xilda oq bayroq ko‘tarishi nimaga alomat bo‘lar ekan?

Chol. Bir hiyla-nayrang bo‘lmasin deyman, bolam.

Po‘lat (kulimsirab). Qo‘li yuqori kelgan tomon hech vaqtda hiyla qilmaydir, balki, kuchiga ishonadir. Hozir, hiylani biz qilsak bo‘lar edi. Undan keyin: O‘lmas degan narsa aslo munday joyda xiyla ishlataturgan odam emas, u o‘z kuchiga juda ortiqcha ishongan kishidir.

Chol. Bo‘lmasa bu ish nimaga ishorat bo‘ldi?

Po‘lat. Men ham shunga hayronman. Har nima bo‘lsa ham bizga ancha foydasi bor: nimaga desangiz, bizning yigitlarimiz bir oz dam oladirlar. (O‘ylab ketadir, so‘ngra sekin.) Yo-biz tomonda, yo-ular tomonda bir gap bo‘ldi, shekilli.

Chol. Biz tomonda bo‘lsa, biz bilmas edikmi?

Po‘lat. Biz tomonda o‘zimiz bilmayturgan narsalar bo‘lsa ham mumkin. Lekin, biz bilmagan narsani, ehtimol, yovimiz bilaturgandir. (Bir oz jim.) Nima bo‘lsa hamki, agar shu ish bo‘lmasa, oq bayroqni yo biz ko‘tarar edik, yo yer bilan yakson bo‘lar edik. Hozir harna yengilmagan bo‘lib to‘xtadik. (jim. Uzoq jimlikdan so‘ng tashqarida yigitning tovushi.) Hoy otliqlar, kimsan? Shoshma! O‘rningdan qimirlama! O‘zim boraman! (Yiroqdan gaplashgan tovushlar eshitiladir. So‘ngra ot yurgan tovushlar, oyoq tovushlari, gap, bir ozdan so‘ng qorovul yigit shoshilib kiradir.)

O‘NINCHI MAJLIS

Po‘lat, Chol, qorovul

Qorovul (kirib). Siz bilan ko‘rishmakchi bo‘lib O‘lmas botir kelibdir.

Po‘lat (hayron). O‘lmas botir? O‘zimi? Bilib aytasanmi?

Qorovul. Orqasida bitta yigiti ham bor. U yigit oq bayroq ko‘tarib keldi. Bizning yigitlardan ikkitasi boshlab kelibdir.

Po‘lat (o‘ylab). O‘lmas o‘zining kuchini bir ko‘rsatib olib, innaykin yarashmakchi bo‘ldimi ekan? Haligi qattiq turish bilan bu oq bayroq ko‘tarish o‘rtasida bir aloqa bor. Lekin elchi yubormasdan o‘zi kelgani nima? (Bir oz jim.) Xayr, bor, «Marhamat qiling!» degil. Ota, joylarni tuzatibroq qo‘ying! (Yigit chiqar, chol joylarni o‘nglaydir.) O‘zingiz ham shu yerda-bir chekada o‘lturing. (Chol bir chekada o‘ltiradir. Eshikdan O‘lmas botir yolg‘iz kirib keladir. Po‘lat bir-ikki qadam bosib borib ko‘rishadir-da, o‘z joyiga uni o‘tqazib o‘zi yaqiniga o‘ltiradir. Jim.)

O‘N BIRINCHI MAJLIS

Po‘lat, Chol, O‘lmas botir

Po‘lat. Xush kelibdilar.

Botir (og‘ir). Xushvaqt bo‘l! (Yana jim.)

Po‘lat. Nima xizmatlari bo‘lsa?

Botir (og‘ir). Urush to‘xtadi: qo‘lim yuqori bo‘lsa ham oq bayroqni men avval ko‘tardim. Shuning sababi to‘g‘risida sen bilan gaplashmakchi bo‘laman.

Po‘lat. Marhamat qilsinlar, jon qulog‘i sizda!

Botir. Men, mahramimni ham olib kelib edim, uni tashqarida qoldirdim. Sen bilan yolg‘iz gaplashmakchi edim.

Po‘lat. Bu kishi mening juda yaqin mahramim, balki otam o‘rnidagi kishi. Agar bemalol bo‘lsa, sizning mahramingizni ham chaqirsak.

Botir. Po‘lat, hozir sen bilan bizga dunyoda hech bir mahram, do‘st, ota-ona demasdan, yolg‘iz gaplashaturgan vaqt kelib qoldi.

Po‘lat (darhol). Ota, siz chiqib turing! (Chol chiqa boshlaydir. Orqasidan.) tashqaridagilarni ham chodirdan narigaroq olib borib turing! (Chol chiqadir. Botirga.) Endi ikkiovimizdan boshqa hech kim yo‘q. Marhamat qilg‘aylar.

O‘N IKKINCHI MAJLIS

Po‘lat, O‘lmas botir

Botir. Men sening mardligingni bilganim uchun sen bilan maydonda uchrashganimga juda xursand edim. Shu uchun urushda bir martaba ham hiyla ishlatmadim, hammavaqt senga hurmat bilan urush qildim.

Po‘lat. Siz yurtga-elga qarshi xon tomonidan bir hovuch zolimlar tomonidan urushib yotganingiz uchun sizga juda qattiq g‘azabim bor. Innaykin: o‘sha xonning nohaqligini o‘zingiz bila turib, bizning haqligimizga tushunib turib bizga qarshi tig‘ ko‘tarasiz, bu yana badtar g‘azabni keltiradir. Shunday bo‘lsa ham, sizday ulug‘ Botir bilan mardlar maydonida sinashib qolishganim uchun men ham ko‘p xursand edim.

Botir. Lekin mard degan hammavaqt mard bo‘lishi kerak. Innaykin: har narsada mard bo‘lishi kerak. Sen, menga kuching yetmasligini bilganingdan keyin mardlarcha o‘lib ketmasdan, yo-tuzukroq bir shart qo‘yib yarashmasdan, nomardlik yo‘liga kirding.

Po‘lat. Nomardlik yo‘liga kirdim? Xo‘sh, qanday qilib?

Botir (juda jiddiy). Po‘lat, bilib turib bilmaslikka solishing bu yana katta nomardlik. Shu nomardlik bilan yutmoqchi bo‘lsang, xato qilasan: men yana urush boshlayman, lekin, bu safar seni juda yomon qilaman. Shundan keyin sen bilan nomardlarcha urushaman. U holda senga, yigitlaringga, ularning qavm-qarindosh, bola-chaqalariga, qishloq ellariga zarra marhamat yo‘q! Bildingmi? Shuncha behuda qon to‘kilib, qancha xonadonlarning yer bilan yakson bo‘lishiga sening birgina nomardliging sabab bo‘ladir.

Po‘lat (hayron). Nima demakchisiz, Botir?

Botir (bir oz yumsharib). Agarda shu nomardligingni hali hech kim bilmagan vaqtda bir ish qilib yuvib yuborsang, mening behaddu poyon g‘azablarimni bossang… O‘zingga, yigitlaringga-hammangga omon berib, mardlarcha bir yarash qilaman. Bo‘lmasa dunyo qonga botadir, qonga! Bildingmi? (Yumshoq.) Lekin, Po‘lat, men seni yaxshi bilaman: senga nomardlik qo‘l kelmaydir, yarashmaydir.

Po‘lat. Men hech bir nomardlik qilmadim. Qilmayman ham. Siz, qaysi bir ishimni nomardlik deysiz? Ayting, axir!

Botir (ko‘ziga qarab olib). Yorqin qaerda?

Po‘lat. Qizingiz Yorqinmi?

Botir. Ha, o‘sha baxtiqaro qizim Yorqin.

Po‘lat. Men qaydan bilayin uni?

Botir. U ishing bir nomardlik edi, mana bu tonishing ikkinchi nomardlik bo‘ldi. Po‘lat, chinakam shuncha nomardmisan?

Po‘lat. Nomard degan so‘zni eshitganimdan ko‘ra o‘lganim ming daraja ortiq. Mening ham g‘azabim qaynay boshladi. Ayting, Botir, men nima nomardlik qilibman?

Botir. Rost ayt, mardlarcha gapir. Yorqinni nima qilding?

Po‘lat. Hech narsa qilmadim va qilmoqchi ham emasman!

Botir. Agar qilgan ishingni guvoh bilan yuzingga chaplasam nima qilasan?

Po‘lat. Guvoh yo‘qki, chaplasangiz?

Botir (yonidan bir xat olib Po‘latga irg‘itadir). Mana guvoh, nomard bachcha, mana guvoh?

Po‘lat (xatni tezgina olib). Men xat o‘qishni bilmayman, ruxsat bering, mirzamni chaqiray. Yo-o‘zingiz o‘qib berasizmi?

Botir. Bu sirni sen-mendan boshqa hech kim bilmasligi kerak. Ishonsang men o‘qib beraman. Shuni bilgilkim, bu to‘g‘rida na senga va na menga qilcha hiyla ham to‘g‘ri kelmaydir: bu ish-mening baxtiqora qizimning nomusi to‘g‘risidagi ish-a? bilib qo‘y!

Po‘lat. Men sizga ishonaman. O‘qing, tezroq shu tuhmatdan qutqaring!

Botir (o‘qiydir). G‘alaba va muzaffariyat qo‘shinining sardori ulug‘ botirimiz O‘lmas botirga salomdan so‘ng andog‘ maʼlum bo‘lsunkim, g‘ismat xaramida parvarish topgan qizingiz Oyimposhshani o‘zlarining jang maydonida bo‘lganlarida fursat topib badkirdor dushmanlari va yalangoyoq-besarupolar sardori Po‘lat o‘g‘ri odam yuborib, bir kechada o‘g‘irlatib ketibdir. Albatta janoblarini jang maydonida azmlaridan qaytarmoq va o‘zining shaytoni nafsiga fido qilmoq uchun bo‘lsa kerak. Bu sirdan yolg‘iz men ogoh bo‘ldim va yolg‘iz janoblariga maʼlum qildim. Kamina qullari ham ismatpanoh hamshirani badnafs dushmanning qo‘lidan qutqazib olishga har yo‘l bilan kushish qilg‘umdir. Tangri madad bersa yaqin fursatda hamshiraning qutqarilganini sevinchilasam kerak, deb Nishobsoy bosqoqligining begi kamina qullari». (Xatni yana Po‘latga otib urib.) Bu nima, bu?

Po‘lat (yonidan bir xat olib O‘lmas Botirga qarab irg‘itadir.) Nima bu? (O‘lmas botir tez ochib ichida o‘qiy boshlaydir.) Ovozingizni chiqarib o‘qing, men ham eshitay. Ikkalamiz barobar guvoh bo‘laylik!

Botir (o‘qiydir). «Po‘lat! Boshimga yomon qiyin va og‘ir kunlar tushdi. O‘zimni qutqarish chorasiga kirdim. Yaqinda yoqamni shu halokatdan qutqara olarman, deb umid qilaman. Agar sihat va salomat qutilsam, uyga qaytmayman, to‘ppa-to‘g‘ri sening yoningga borib, bir yigit qatorida urushga kirmakchi bo‘laman. Dunyoda hech bir xotin kishi qilmagan ishni men qilay! Dunyoda hech bir erkak qilmagan ishni sen qilib turasan, dunyoda hech bir zolim qilmagan zulmni mening otam qilib turadir. Bo‘sh kelma, haqsan! Haq yo‘lda sening, mening nomusim ketsa… mayli!

Diydoringga mushtoq: Yorqin.

Po‘lat. Bu nima, bu?

Botir (hayron). Chinakam, bu nima?

Po‘lat. Mening xat-savodim yo‘q. Xatni o‘zingiz o‘qidingiz, nima gap bu? Qanday gap?

Botir. Yorqinni o‘g‘irlagan sen emasmisan?

Po‘lat. Men qiz o‘g‘risi emasman va bo‘lmayman ham! Men, toju taxt o‘g‘rilari bilan mardlarcha olishib turgan bir yigitman! Sizning qizingizni o‘ylashdan ham qo‘rqaman…

Botir. O‘ylashdan ham qo‘rqasan? Nimaga?

Po‘lat. Jang maydonida yolg‘iz jangni o‘ylash mumkin. Xayol yolg‘iz jangda bo‘lishi kerak. Xayolni boshqa narsalarga bo‘lingan kishilar, jang maydonida yutqizadirlar.

Botir (o‘zicha). Xayoli bo‘lingan kishilar jang maydonida yutqizadirlar… To‘g‘ri, rost! (Po‘latga.) Po‘lat, men qizimni qayda bo‘lsa ham topishga tegishman. Sen o‘g‘irlatdirmasang kim o‘g‘irlatdiradir uni? Uning sendan boshqa ilingani yo‘q…

Po‘lat. Botir, u-menga elingan bo‘lsa, elingandir, munga men aybli emasman, qizingizning o‘zi aybli… Men unga elinganim yo‘q… Ayniqsa, hozirgi vaqtda men sizni mardlarcha yengishdan boshqa narsaga elina olayman!

Botir (og‘ir). Shu uchun sen baxtlisan, Po‘lat! Jang maydonida ko‘ngli tinch bo‘lganlar yengadirlar. Mening ko‘nglim vayron bo‘ldi… (Jim.) Jang maydoni senga o‘xshagan-xotini, qizi, bola-chaqasi, ishqilib, boshqa ilinchagi bo‘lmaganlarning maydoni! Mening ham hech kimim yo‘q… Faqat birgina qizim borki, u –men uchun har narsa (qattiq) qizimning nomusi o‘rtaga tushsa mamlakati, yurti, xoni, xonbachchasi… har narsasidan kechib yuboraman! (bir oz jim.) Mening qizim-qiz emas, farzand emas, boshimga bitgan balo! Xatini eshitdingmi?» Dunyoda hech bir xotin kishi qilmagan ishni qilar emish…» «bu yo‘lda nomusidan ham kechib yuborar» emish… (Shovqin solib.) Oh, bolam, bolam! U nomus o‘ziniki emas, otasiniki ekanin bilmaydir!.. Men kimman, mening nomusim qanday nomus… Muni hech bir o‘ylamaydir! Men-mamlakatning nomusi, o‘rdaning nomusi, xon va xonbachchaning nomusi, deb jang maydonida qilichga ko‘ksimni berib yotsam-u, mening nomusim poymol bo‘lib ketabersa… Yo‘q, yo‘q, men munga aslo chiday olmayman!.. (Jim.)

Po‘lat. Xayr, endi nima qilmoqchi bo‘lasiz?

Botir. Po‘lat, sening yoningda-senday bir yomon dushmanimning oldida shu kunga qolganim uchun g‘azabimdan yorilgunday bo‘laman! Lekin, lekin… (asta) mening ko‘nglimdagi farzand muhabbati senda yo‘q, sen bilmaysan! Sen ham o‘z farzandingni menday sevsang, menday ko‘ngil qo‘ysang-hozir, shu onda nimalar qilmas eding! Nimalar!! Dunyoni buzar, jahonni taka-taka qilib yuborar eding.

Po‘lat. Qizingizni xonzoda o‘g‘irlatgan bo‘lsa nima deysiz?

Botir (bosinqi). Xonzoda o‘g‘irlatmaydir, xonzodaga o‘g‘irlattirish lozim emas, o‘zim bermakchi bo‘lganman. (Noumid.) Sening ishingni tugatib borgandan keyin to‘y bo‘lmoqchi edi…

Po‘lat. Qizingiz unarmidi?

Botir. Nega unamasin? Men uni senga o‘xshagan yalangoyoqqa berib yotibmanmi?

Po‘lat. Bo‘lmasa… bo‘lmasa qizingizning ko‘nglini bilmas ekansiz… Qizingizni aslo tanimas ekansiz… qizingizni bilmasdan-tanimasdan sevar ekansiz… U-sevgi emas!

Botir. Qizimni tanimasam-tanimasman, uning ko‘nglini bilmasam bilmasman… Lekin uni sevaman, u uchun har narsadan kechaman!

Po‘lat (bemalol). Qo‘limdan kelsa men ham izlashib berar edim… Lekin, yo‘limga o‘zingiz g‘ov bo‘lib turasiz.

Botir. Qo‘y, sening istashing, Nishobsoy begining istashi menga lozim emas! Men o‘zim istab topaman va kimning qo‘lida ko‘rsam, unga qo‘l uzatgan kishini topsam… kim bo‘lsa bo‘lsin, etlarini bir burdadan qilaman. Xotin, bola-chaqasi, avlod-ajdodi, qavm-qarindoshi… hech bittasini eson qo‘ymayman! O‘z qo‘lim bilan tilka-tilka qilaman!

Po‘lat. Qizingiz o‘zi yaxshi ko‘rsa-chi?

Botir (baqirib). Kimni?

Po‘lat. O‘sha qo‘l uzatgan odamni!

Botir. Unday bo‘lsa qizim o‘zi qochib borar edi, uni kechasi kelib o‘g‘irlatdirmaslar edi.

Po‘lat. Rost, bu gapingiz to‘g‘ri. O‘sha o‘g‘irlatdirgan odam sizdan ulug‘roq, sizdan kuchliroq, sizdan o‘tkurroq bo‘lsayu kuchingiz yetmasachi?

Botir. Bu mamlakatda mendan kuchli odam yo‘q! (Irg‘ib o‘rnidan turadir.) Men ketdim!

Po‘lat (turib). Xo‘sh, qaerga?

Botir. Qizim, baxti qora bolam qaerda bo‘lsa, o‘sh yerga!

Po‘lat. Siz bu yerga saroyni, xonni, toju taxtni saqlagali kelgansiz. Bu yo‘lda qancha begunoh bechoralarning qonini to‘kdingiz! Endi ishingizni chala qoldirib ketasizmi? Bu mardlikmi, Botir? Boyagi gaplaringiz mengagina xos gaplarmidi?

Botir (og‘ir, ko‘nglidan so‘zlaydir). Mardlik- nomus bilan bo‘ladir, mening nomusim poymol bo‘ldi… Men, mundan keyin mard botir emas, nomard bir jallod bo‘laman! Bildingmi?

Po‘lat. Toju taxtni saqlash…

Botir (baqirib). Mening nomusimni saqlay olmagan toju taxtnimi? A? (Ikkalasi ham jim bo‘ladirlar. Botir bo‘ynini bukib sekingina chiqa boshlaydir. Po‘lat ham indamasdan orqasidan yuradir. Bir-ikki qadam bosganlaridan so‘ng tashqarida sharpa; to‘xtaydirlar. Qorovulning tovushi: «Hozir Botirning yoniga kirgali bo‘lmaydir, u yerda O‘lmas botir bor!» Kalning tovushi: «Po‘lat botirga ishim yo‘q, o‘sha O‘lmas botirga ishim bor. Kirmasam bo‘lmaydir!» Boshqa bir yigitning tovushi: «Yo‘lchibek tayinlab yubordi, O‘lmas botirga zarur ishi bor ekan, qo‘yib yubor, kirsin!» Yana qorovulning tovushi: «Bo‘lmaydir, dedim, bo‘lmaydir!»)

Po‘lat (tashqariga ovoz qiladir). Qo‘yib yubor, kirsin, mayli kirsin! (tashqaridan qorovulning tovushi: «Ha, endi kiraber, Botir o‘zi chaqirdi!» eshikdan shoshilib Kal kiradir.)

O‘N UCHINCHI MAJLIS

Po‘lat, O‘lmas botir, Kal

Kal (kirib salom beradir). O‘lmas botir deganingiz kim?

Botir. Men! Nima ishing bor?

Kal (qo‘ynidan xat olib berib). Tezlik bila javobini bering! Ertaga qolsa ham kech bo‘ladir!

Botir (hayajon bilan ichida o‘qiydir). Yorqin! Yorqin qizim! Baxti qora qizim!.. Kimlarning qo‘liga tushibsan. (Po‘latga.) Boyagi xat qani? Yorqindan kelgan xat?

Po‘lat. O‘zingizda edi, boya o‘zingizga berib edim.

Botir (xayol bilan yonlarini qarab, xatni topadir. So‘ngra ikkalasini solishtirib ko‘rib). O‘zi! Xuddi o‘zi!.. (Kalga birdan.) Qani yur, boshla! (Chiqa boshlaydir.)

Po‘lat. Botir! (Jim.) Botir, nima gap?

Botir (Po‘latga qarab samimiy). Po‘lat, kechir meni! Sening bilan olishib bo‘ldim! Hozir Nishobsoyga jo‘nayman, qizni o‘zi o‘g‘irlatib senga to‘nkagan bekni bola-chaqa, avlodu ajdodi bilan tilka-tilka qilaman! Nomussiz saroy, hamiyatsiz saroy, toju taxt lozim bo‘lsa, o‘zi saqlab olsin. (Tez chiqadir.)

Po‘lat (garang, shoshgan. Kalning orqasidan baqiradi). Kal! Hoy Kal! Kal deyman! (Qattiq baqiradi.) Ushlang o‘sha Kalni!.. (tashqarida to‘polon. Po‘lat eshik yog‘ochiga suyanib qoladir.)

Parda tushadi$kitap$, 1668) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yorqin-oy', 'uz', 5, $kitap$Oltinchi parda$kitap$, $kitap$Bu parda sakkiz majlisdan iboratdir

ARALASHADIRLAR

(kirish tartibi bilan)

Xizmatkor-xon saroyidagi xizmatkorlardan, xunuk, jallod nusxa, 40 larda.

Xonzoda-chiroyli, oppoq, yosh yigit… 25 larda.

Po‘lat-boyagiday, faqar shohona libos, toj kiygan.

Chol-5 pardadagi kabi. Kiyimi bir oz tuzalgan.

Yorqin-burungiday, yasangan.

Xon saroyi

Xonning taxt uyi. Bir tomonda taxt, taxtga qarshi tomonda pastda bir eshik. Taxtning to‘ri tomon yonida yana bir eshik. Uyning to‘rt tomon devori o‘rnida odam bo‘yidan pastroq sharq usulida chiroylik panjara, orqasidan serdaraxt va keng bir bog‘cha ko‘rinadir. Tashqarida tiniq oydin, uyda oyo yorug‘i. Parda ochilganda uyda hech kim yo‘q, taxt bo‘sh. Bir ozdan so‘ng panjaraning orqasida ikki kishi ko‘rinib qoladir.

BIRINCHI MAJLIS

Xizmatkor, Xonzoda

Xizmatkor (Xonzodani yetaklab kirib). Siz Xonzoda bo‘lsangiz ham, bu o‘rdada o‘ssangiz ham, uning siru asrorlarini biz xizmatkorlarcha bilmaysiz. Beri keling, men sizga bir sirni ko‘rsatay. (Taxt yonidagi devorning teshigiga bir cho‘pni tiqib tortadir.) Mana, ko‘rdingizmi? (Tortkach devordan bir eshik ochiladir-da, bir kishi siqqunday joy ko‘rinadir.) Mana, bir kishi bemalol sig‘adir. Bu otangizning sir bilaturgan joyi edi.

Xonzoda. Sir bilaturgan?

Xizmatkor. Ha, sir bilaturgan. Vaziru vuzarolar, sarkardalar, yurtning oqsoqollari, ulug‘ botirlar baʼzida bir-birlari bilan shu joyda uchrashib gaplashar edilar. O‘shanaqa vaqtlarda otangiz shu joyga birorta ko‘ngli ishongan odamni kirgizib qo‘yib, haligilarning hamma gapirgan gaplarini bilib olar edi. Bir-ikki martaba o‘zi ham kirib turgan ekan…

Xonzoda. Bu joy ko‘p odamlarning boshini yegan desang-chi!

Xizmatkor. To‘g‘ri, biz qatori odamlar bo‘lsa ham deng! Bu joyda tilidan ilinib ketganlar hammasi ulug‘ odamlar… Sotqin Inoqni bilasizmi? (Xonzoda jim.) «Sotqin Inoq» deb eshitgan emasmisiz?

Xonzoda. Eshitgan edim, shekilli… Esimda qolmabdir.

Xizmatkor. O‘sha odam katta otangizning eng hushyor, ziyrak vaziri edi. Xitoydan, hindidan, avg‘ondan… qaerdan bir elchi kelsa o‘sha sotqin Inoq gaplashib-ish bitkazar edi. Katta otangizning eng ishongan odami edi. O‘zining aqliga, hushiga mag‘rur bo‘lib ketib, sarkardalarning bittasini xuddi shu joyda bir narsa deb qo‘ygan. Javonning ichidagi odam, oqizmay-tomizmay katta otangizga yetkazgan… O‘sha kechasiyoq o‘sha odam saranjom bo‘ldi! Xotinlari, bola-chaqa, qavm-qarindoshlari katta otangizning oldiga… Xuddi shu joyga yig‘lab keldilar. Katta oatngiz, rahmatli ko‘p mudabbir odam edi, haligilarning hammasiga katta inʼom-ehsonlar berib «sizdan ko‘ra menga yaqin odam edi, topmay qo‘ymayman!» deb aldab jo‘natdi…

Xonzoda. O‘zi yo‘q qilib-a?

Xizmatkor. Bo‘lmasa bo‘larmidi? Podshohlik qilish oson deysizmi? Innaykin: Xitoydan kelgan katta bir hakim ham shu yerda gapirgan gapi bilan saranjom bo‘ldi… U ham juda o‘tkir odam edi… Luqmoni hakimning shogirdi ekan… Bir avg‘on sarkarda bor edi, uni ham mana shu javon yegan. Dovulxon amakingizni, allanima degan tog‘angizni, Og‘ocha degan ammangizni… Mashshoqlardan Otaqushoqni… Hah-ha… juda ko‘p kattalarning boshini yegan bu jovon. Muning ichiga kirib olgan odam pashsha uchsa biladir, pashsha!

Xonzoda. Shuncha odam o‘ldirishga botirlik qilgan, shuncha siru asrordan xabardor odam axiyri kelib nima bo‘ldi? Bir yalangoyoqning sharpasini eshitar-eshitmas qochib ketdi!

Xizmatkor. Unaqa yalangoyoqlardan yuz minggi kelsa ham qochmas edi-ya, eng ishongan kishisi O‘lmas botir ishni buzib qo‘ydi-da…

Xonzoda (jerkib). Gapirma, o‘shani! Uning otini ham og‘zingga olma!

Xizmatkor. Gapning sirasini aytdim-da. (Jim.) Menga qarang, yaxshi yigit, Po‘latning bu kecha shu yerga chiqishi aniq. Men odam qo‘yib bildim. Bu kun qayin otasi ham…

Xonzoda. O‘lmasni aytasanmi?

Xizmatkor. Ha, o‘sha O‘lmas botir-da, qayin otasi! (Shahzoda ijirg‘inadir.) U ham bu kecha shu yerga qizini ko‘rgali, gaplashgali kelar emish. Po‘lat o‘g‘rining yolg‘iz o‘ltirayturgan vaqtlari ham ko‘p bo‘ladir. U, kechalari ko‘p vaqt o‘zi yoliz o‘ltirib chiqadir. Bir balolarni o‘yladir, shekilli… Mayli, bu kun… (Haligi joyni ko‘rsatib.) Shu yerga kirib bir poylang. Agar to‘g‘ri kelib qolsa-ish bitadir, bo‘lmasa erta bor, indin bor.

Xonzoda. Erta yo indinga qolaturgan bo‘lsa- bo‘lmaydir. Endi mening borligimni bilib qolsalar ham ehtimol.

Xizmatkor. Bular qiyomatda ham bila olmaydirlar, xotirjam bo‘ling. Na qorovul, na voqeanavis, na tilchi-hech narsalari yo‘q! Sizni ikki haftadan beri saqlab kelaman, yana ko‘p saqlashga yarayman. Siz ishingizni tugatib olsangiz edi, men ham tezroq qochar edim.

Xonzoda. Tillani-ku ko‘rding?

Xizmatkor. Ha, ko‘rdim.

Xonzoda. Shu-ishni bartaraf qilib olsam menga hech narsa kerak emas. Meni tutib olib o‘ldirsalar ham mayli. Tillani senga beraman. Ishqilib shu o‘rtada yurib tur, basharti lozim bo‘lib qolsa, tillaning qaydaligini senga aytib qolayin.

Xizmatkor. Albatta, men shu o‘rtada bo‘laman, lozim bo‘lganda o‘zim ham ko‘maklashib yuboraman.

Xonzoda. Yaxshi (Jim.) Aytgancha, xanjar qani?

Xizmatkor (tik qo‘njidan bir chiroylik xanjar olib). Mana, juda o‘tkir xanjar. «He!» deb bir tortsangiz… tamom! Bilasizmi, bu xanjar kimniki? Tanimadingiz-a?

Xonzoda. Taniganday bo‘layotibman.

Xizmatkor. Bu haligi «oq saroy»li xotinning xanjari. Amakingiz bir katta hovuzning bo‘yida o‘sha xotinni so‘yib qo‘ymadimi? Mana shu xanjar bilan so‘ygan…

Xonzoda. E… o‘sha xanjar shumi?

Xizmatkor. Xuddi o‘zginasi. (Jim.) Endi siz jovonning ichiga kira bersangiz bo‘ladir. (Eslab.) Aytkancha-ya, beri keling! Jovonnnig mana bu yerda ikkita yorug‘i bor, o‘shandan uyning hammayog‘ini ko‘rib tursangiz bo‘ladir. Yolg‘iz qolganida shaylaysiz! Qani, kiring, men berkitib qo‘yay.

Xonzoda. Yo‘q, men hozir kirmayman. Ular uzoqdan kelsalar, men u yerda qiynalib qolaman. Kelar vaqtlarida darhol kirib olarman, sen boraber! (Eslab.) E shoshma! Ichiga kirgandan keyin berkita olamanmi? (Qaraydir.)

Xizmatkor. Zanjiri bo‘lsa kerak. (Qaraydir.) Yo‘q, mana kichkinagina xalqachasi bor ekan, xayr bo‘ldi. Men shu o‘rtada turaman, kela boshlasalar sharpa qilaman, siz darhol jovonga joylanasiz.

Xonzoda. Kelsa qaysi tomondan keladir?

Xizmatkor. Mana shu panjara tomondan.

Xonzoda. Bu eshikdan-chi?

Xizmatkor. Bu yoqdan vazirlar, mahramlar, sarkardalar, innaykin fuqaro kiradir. (Yaqin kelib.) Mard bo‘ling, yigit!

Xonzoda (qatʼiy). O‘rgatma!..

Xizmatkor (mag‘rur). Bu ish-hazil emas, siz yoshsiz, o‘rgatmasak bo‘lmaydir. (Chiqadir.)

IKKINCHI MAJLIS

Xonzoda yolg‘iz

Xonzoda (taxtga yaqinlashadir). E egasiz qolgan bechora taxt! Sening bu kunga tushib qolishingni men bilar edim… (Jim, taxtning zinasiga o‘ltiradir.) Bu saroylar hammasi bo‘sh qoldi. Bu yerda tangridan ham qo‘rqmay davlat surgan otam Po‘lat o‘g‘rining shaharga yaqinlashganini eshitib, bir kechaning ichida bor-yo‘g‘ini yig‘ishtirib qochdi. Saroydagilarning hammasi, bitta qolmay qochdi. Faqat, qaerga qochadirlar? O‘limdan qochib bo‘lar emishmi? O‘limdan qo‘rqib qo‘rqoqlik ko‘chasiga kirish, ularning ahmoqligini ko‘rsatmaydirmi? Shu tabiatlari bilan yana el ustidan hukm qilib kelganlar. Sadqayi ketsun sizga! Saroyda qolib, kelgan yalangoyoqlar bilan urushib o‘lmaysizmi? Mardlik bilan o‘lishda, hech bo‘lmaganda, bir sharaf bor! (Jim.) Men qoldim. Men qosmadim, hali ham qochmayman. Saroy, shu yalangoyoqlarning qo‘liga o‘tgandan beri, mana shu (ishora qiladi) halol xizmatkornikida berkinib yurib jon saqladim. Shunday qilib yurib bir kun maqsadimga yetaman; o‘zimning past, xor, iflos raqibimni toju taxtdangina emas, dunyoda nafas olib yurishdan ham mahrum qilaman, (g‘ijinib) yanchaman, ezaman, yastayman!… Undan keyin g‘azabim qonadir, undan keyin o‘lsam ham, qolsam ham mayli, bari bir… bilaman, sezaman: mening so‘ng kunlarim yaqinlashib qoldi. Erta-indin men tugayman lekin, raqibni bo‘g‘masdan, yanchmasdan, ezmasdan o‘lib ketsam, dunyo-dunyo armon ko‘nglimda ketadir! (Jim.) Agar men bu yalangoyoqlar bilan chiqishsam, otamning o‘rniga shularning o‘zlari meni xon qilib saylashar edi. O‘zim otamdan norozi edim, shunday qilsam bo‘lar edi. Qilmadim, shu ishni qilmadim. Agar men shu ishni qilganimda, haqiqatda, hamma ixtiyor Po‘lat o‘g‘rida bo‘lar edi. Men shunga unab o‘ltiramanmi? Innaykeyin O‘lmasning qizi kimniki bo‘lar edi? U ham, albatta, o‘g‘ri Po‘latniki bo‘lar edi! (Yurakdan.) Oh!.. (Jim.) Esi yo‘q qiz. Kelib-kelib kimni sevding? Bir yalangoyoqni! Men, sening oyoqlaringga yiqilib yotmoq uchun butun saltanat, saroy, kayfu safoni qurbon qilay, deb turganimda, sen kimga ergashding, ey esi past qiz? (Jim.) Mayli, mana bukun sening ham yig‘lar kuningdir. Seni ham yig‘latmoq uchun haftadan beri fursat poylab yuraman. Bir necha fursatlar qo‘ldan chiqdi. Lekin, bu safar fursatni qo‘ldan bermayman. (Shu choqda xizmatkorning yo‘talgan tovushi keladir.) Kelayotir, shekilli. (Panjara orqali ehtiyot bilan qaraydir.) Ha, yalangoyoqlarning xoni kelayotibdir. Na boshida toj, na ustida shohona libos! Yana o‘sha yalangoyoq Bog‘ibiyobon, faqat belida qilichi bor. Qandini yesin, Qilichga u usta! Yonida xizmatkorlari ham yo‘q… Soddalikni qarang. Yalangoyoqda… (Jim.) Bukun Yorqinxonning to‘yi! (Kuladir.) Juda yaxshi! (Jovonning ichiga berkinadir. Jim. Bir ozdan so‘ng oyoq tovushlari, gaplar eshitilib, panjara yonidan Po‘lat bilan Chol o‘tadirlar. Ozgina vaqt o‘tkach ular aylanib kiradilar.)

UCHINCHI MAJLIS

Po‘lat, Chol

Po‘lat (chuqur o‘yda. Yarador qo‘li hali bog‘liq. To‘g‘ri borib sekingina taxtga chiqib o‘ltiradir.) Ota, taxt degan narsa mana shunday kechalarda, hech kim ko‘rmaganda o‘ltirib o‘ylash uchun yaxshi ekan. (Cholga joy ko‘rsatadir.) O‘lturing ota, bir oz gaplashaylik. (Chol o‘ltiradir.) Kunduz kunlari odam ko‘p kelganda, har xil beʼmani tazimlar bo‘lganda taxtdan juda to‘yib ketaman… Tashlasamu qochsam deyman! Mening bo‘ynimga juda og‘ir yukni yukladinglar, men o‘zim shunday bo‘lar deb aslo o‘ylamagan edim. Elning xohishi bilan bu ish bir bo‘ldi, ketdi. Endi, o‘sha elga qo‘ldan kelgancha bir narsa berish kerak. Har viloyatning begi, buringiday, o‘z boshicha xon bo‘lib olib, yurtni xohlaganicha so‘rib yotsa… Mancha qon to‘kishning nima keragi bor edi? Necha kundan beri shuni o‘ylayman. Nima qilsak ekan?

Chol. Yomon beklarning o‘rniga yaxshi odamlardan bek qo‘yish kerak, bolam.

Po‘lat. Bu osonlik bilan bo‘laturgan ish emas. Hammasini bitta-bitta ola boshlasak, ular mamlakatda yana katta ig‘vo qo‘zg‘atib yuboradirlar. Shu joyini xo‘p yaxshi o‘ylash kerak. Men, hali qaysi viloyatning begi nimalar qilgan, hech bilmayman. Shu kunlardar juda ko‘p ariza kela boshladi-ya? Hali u arizalarning ko‘piga javob bera olmadik. Vaqt bo‘lmadi. Innaykin, o‘sha arizalarga qarab bir narsa qilish ham qiyin. Nimaga desangiz, arizani yozgan odam kim, nima g‘araz bilan yozgan, nima uchun va kimdan dod deydir; buning haqiqatini biz bilmaymiz. Ehtimol, o‘zi bek bo‘lmoqchi bo‘lganlar yozarlar; ehtimol, bek bilan bo‘y o‘lchashmakchi bo‘lgan boy yozar; ehtimol, bekni o‘z yo‘liga sola olmagan oqsoqol yozar… Biz qaydan bilaylik! Lekin, arizani yozgan odam boymi, kambag‘almi-shuni yaxshi bilish kerak. Agar kambag‘al bo‘lsa, arizasi ko‘pincha to‘g‘ri bo‘ladi. Nimaga desangiz kambag‘al bek bilan bo‘y o‘lchashmaydir: bekni o‘z yo‘liga solish yetti uxlab bir marta tushiga ham kirmaydir. Kambag‘al, o‘lganning kunidan yozadir, hech bir iloji qolmagandan keyin ariza beradir. (Jim.) Har qalay ikkalamiz bir mamlakatni aylanib, joy-joyida ish qilmasak bo‘lmaydir. Bir bekning ustidan ko‘p ariza tushsa uni qamab turib yurtdan gap so‘raymiz. Shunda yurt hamma dardini aytadir… Lekin, ota, mamlakatning ishlarini qilmoqchi bo‘lgan odam O‘lmas botirning nozli qizi bilan turmasin ekan. Kecha kechasi «mana bularni menga o‘qib bergil!» deb besh-olti ariza bersam, arizani ko‘tarib urib… (sekin) sevgidan, o‘ynashishdan tushib keladir… (kuladir.) Unga qolsa, mamlakat ishini birovga topshirsam-da, u bilan o‘ynashib yotsam…

Chol. E… bolam, xotin kishi shundan boshqa hech narsa tilamaydir… Lekin, Yorqin poshsha, sening yo‘lingga necha o‘limlardan xatlab o‘tgan qiz. Senda uning haqqi ko‘p. Mamlakat ishini ham qil, uning ham ko‘ngliga qara!

Po‘lat. E… ota, «mamlakat ishlaridan bo‘shagan vaqtlarda gaplashaylik» desam, «mamlakatning ishlari qursin, odoq bo‘larmidi? Falonchiga buyur!» deydir. Yo‘q, yo‘q, ota, men uning ko‘ngliga qarab yurolmayman! (Jim.) Xayr boring, arizalarning hammasini lib keling. Bir ko‘raylik-chi, qaysi bekning ustidan shikoyat ko‘p ekan? (Chol tura boshlaydir.) Ota, lekin, mening bu yerda ekanimni qizingiz bilmasin… Basharti so‘rab qolsa «sarkardalar bilan bir zarur ish to‘g‘risida gaplashib o‘ltiribdir» deng. Kela ko‘rmasin! (Chol chiqaturib yana orqasiga qaytadir.) Ha, nima bo‘ldi?

Chol. O‘g‘lim, sening o‘zingni yolg‘iz qoldirib keta beramanmi?

Po‘lat. Har kun yolg‘iz qoldirib ketasiz, hech narsa bo‘lmaydir-ku. Borabering. Men hech kimga jabru zulm qilganim yo‘q! (Chol bo‘shashib chiqadir.)

TO‘RTINCHI MAJLIS

Po‘lat yolg‘iz

Po‘lat (o‘zicha). Bechora chol. Menga ota bo‘lib qoldi. (O‘rnidan turadir). Oppoq, sutday oydin bo‘ldi; bog’, tog‘lardagi to‘qaylarga o‘xshab ketdi. (Sekin tushib panjaraga suyanib o‘yga botadir. Bir ozdan so‘ng sekin-sekin so‘zlay boshladir.) Yorqin, Yorqin… Mening uchun dunyoda hech kim qilmagan ishlarni qildi bechora… Meni deb ro‘zg‘ordan kechdi, meni deb o‘limdan-o‘limga xatladi… Meni deb xonzodalardan kechdi, xonzodalardan!.. (Bir oz jim.) Uning ko‘ngliga ham bir oz qarash kerak. Mamlakatning ishlariga zarur bermayturgan darajada… Kechalar uzun, kunlar-undan ham uzun, hammasiga ham vaqt topiladir. (Jim.) Meni deb Xonzodadan kechgan odam, mening ko‘nglimga ham qarasin! Mening ko‘nglim – ko‘pning ko‘ngli; unga tegib bo‘lmaydir. Faqat, ko‘pning ko‘ngli bilan birga uning g‘amini ham mening ko‘nglimga solgan-o‘zi bo‘ldi… O‘zi ham shuni o‘ylamog‘i kerak. Meni, bir bechorani deb Xonzodadan kechgan qiz, munchalikka esin yugirtmasa, bo‘lmaydir. (Jim.) Xonzodani desa edi, meni demas edi, nima bo‘lar edi? Bukun Xonzoda bilan birga tuproqlarga bulangan bo‘lar edi… Durust, Xonzoda Yorqinga kecha-kunduz butun vaqtini berar edi, lekin, bir necha oy, yo bir necha kun… undan keyin yana boshqa bir Yorqinga burilar edi. Axir unda havasdan boshqa nima bor? U qondan yaratilgan! U-ko‘z yoshlari bilan o‘sgan! Unga zavq kerak, bir kunlik, ikki kunlik, bir necha kunlik zavq kerak! Oh, shu zavq bandalari! Yurtning hamma ko‘z yoshi o‘shalarning oyoq ostlariga qo‘yiladir. Bittasi… bittasi… (g‘ijinib) hech bo‘lmaganda bittasi qo‘limga tushmadi! Yanchar edim bir! Menda ham ularga qarshi tog’-tog’, dunyo-dunyo g‘azab bor edi!.. (Shu choqda Xonzoda birdan otilib chiqadir.)

BESHINCHI MAJLIS

Po‘lat. Xonzoda

Xonzoda (otilib chiqib). Sendagi g‘azab g‘azabmi? /azab bizda!.. (Xanjar bilan Po‘latga otiladilar. Po‘lat «a!» deydir, faqat qilichini olishga ulgira olmay qoladir. Lekin Xonzodaning xanjar ushlagan qo‘lini bilagidan sog‘ qo‘li bilan ushlab qoladir, orada yerga bulashib olishish boshlanadir. Po‘lat xanjarni yarador qo‘li bilan endi olaman deganda narigi yoqdan bo‘kirib xizmatkor kirib qoladir).

OLTINCHI MAJLIS

Po‘lat, Xonzoda, xizmatkor

Po‘lat, ularning ikkovi bilan ham olisha boshlaydir. Oxirda Xonzodaning qo‘li Po‘latning qo‘lidan chiqib ketadir, faqat Po‘latga xanjar urishga yana o‘ngli kelmaydir. Xonzodaning urgan xanjari bir necha marta Po‘latning yonlaridan, biqinlaridan o‘tib ketadir. Xizmatkor zo‘r berib Po‘latni tortgach, Xonzoda qo‘lini bir oz yana bo‘shatadir. Shu choqda panjaradan sekingina poylab kelayotgan Yorqinning boshi ko‘rinadir. U, ichkaridagi ahvolni ko‘rgach, «Oh, Po‘lat» deb baqirib yuboradi-da, so‘ngra panjaraning orqasidan yo‘qoladir. Bu orada xizmatkor o‘rnidan irg‘ib turib, taxt yonidagi eshikdan qochib chiqmoqchi bo‘ladir: u, eshikka yetganda qarshisidan Yorqin kirib qoladir. Po‘lat bu orada Xonzodaning qo‘lidan xanjarni tortib oladir. Xizmatkor Yorqinni ko‘rgach, qo‘rqib orqasiga tisariladir. Qo‘rqish holatida sekin-sekin devorning burchagiga qisiladir.

ETTINCHI MAJLIS

Po‘lat, Xonzoda xizmatkor

Yorqin

Yorqin (yugurib kirib keladir-da, xizmatkorga bir marta g‘azabli qaragandan keyin Po‘lat bilan Xonzodaning ustiga borib, endi Xonzodani urmoqchi bo‘lib turgan Po‘latning qo‘lidan xanjarni tortib olib tashlaydir. Bu orada xizmatkor chiqib qochadir).

SAKKIZINCHI MAJLIS

Po‘lat, Xonzoda, Yorqin

(Avval sekingina Po‘lat o‘rnidan turadir, so‘ngra Xonzoda, ikkalasining ham qonagan, tilingan joylari bor, Yorqin rangi o‘chgan, hayron, jim.

Po‘lat (hansirab turib, yechilib ketgan qo‘lini bir qo‘li va og‘zi bilan sekin bog‘laydir, Xonzodaga). Mardlik maydonidan qochib ketib xilvatda yiqitmoqchi bo‘lgan edingmi? Mardlar maydonida chiday bergan odam xilvatda ham bo‘sh kelmaydir.

Xonzoda (zo‘rg‘a). Mardlar maydonida saltanat, davlat, toju taxt talashadilar… (Bir oz jim.) Bu-ishq, sevgi maydoni, bu xilvatda, yolg‘iz-yarim joylarda-burchak-panalarda bo‘ladir…

Po‘lat (yovvoyi kulib). Sizda sevgi bormi? Sizda-ya? (Yana masxara qilib kuladir.)

Xonzoda. Sevgi sen uchun masxara… biz uchun har narsadan qimmat…

Po‘lat (yana battar kulib). Siz uchun sevgi har narsadan qimmat? Unday bo‘lsa shu choqqacha qayda edingiz? Sevganingiz bir umr meniki bo‘lgandan keyin keldingizmi?

Xonzoda. Mening sevganim-bir umr seniki bo‘lgani yo‘q! Sen uni qilich bilan, zo‘r bilan tortib olding. Vaholanki, sevgida zor bor, zo‘r yo‘q.

Po‘lat. Zo‘r yo‘q, zo‘r yo‘q? (Borib xanjarni oladir va Xonzodaga qarab irg‘itib.) Mana bu nima? Bu ham zo‘rmi?! (Qattiq kulib.) Mana bu qonli xanjar ham zo‘rmi?

Xonzoda. Har nima bo‘lganda ham saltanat toju taxt emas…

Po‘lat. Toju taxt bilan saltanat sevgining sovg‘asi bo‘lgani uchun shirin… (ikkalasi ham jim qoladirlar.)

Yorqin (Po‘latga). Bu nima gap, Po‘lat? Men sira anglayolmay qoldim…

Po‘lat (Xonzodani ko‘rsatib). O‘zlaridan so‘rang…

Yorqin. Xanjar kimniki? Bu nima hangoma? Aytib ber, Po‘lat!

Po‘lat (kuladir). Egalaridan so‘rang…

Yorqin. «Katta sarkardalar bilan mamlakatning zarur ishi to‘g‘risida kengashib o‘ltiradir» deydilar, panjaraning orqasidan turib bo‘lsa ham gapirganingni eshitayin, deb kelsam… bu ahvol. Qani sarkardalaring? Qani kengash? Nimaga meni har kim aldashga boshladi? O‘zimizning jonajon otamiz bo‘lgan chol shunday deb o‘ltirsa… Bo‘lmagan kengashni bo‘ldi qilib seni mendan qochirsa… Nima qildim men? (Bir oz qizishmoqqa boshlaydir.) Po‘lat, rosti ham senga saltanat, toju taxt kerak bo‘lsa…

Po‘lat (baqiradilar). Toju taxt xonzodalarga kerak? Sizga ham lozim bo‘lsa, olabering, Oyimposhsha!

Yorqin. Men baqirganimdan keyin sen nimaga baqirasan? Baqirishning nima keragi bor? Sekin gapirsang ham bo‘ladir-ku! Bu nima qo‘pollik?

Po‘lat (yana qizib). Men qo‘pol bo‘lsam, meni haydangda, qarshingizda chiroylik, yumshoq xonzodangiz turadir, o‘shanga…

Yorqin (baqirib). Jim, nonko‘r! (O‘zicha.) Xonzoda… Xonzoda shumi hali? Bu chiroylik yigit Xonzodami? (Erksiz-erksiz tikilib qaraydir.)

Po‘lat (endi sekin bo‘lib-bo‘lib). Toju taxt… Saltanat… sizning yuklab qo‘ygan yukingiz… Uni men har qancha og‘ir bo‘lsa ham ko‘tarib olib borishim kerak… Toju taxtning orqasida yurt bor, el bor, xalq bor… Uni o‘ylash kerak. Uning g‘amini yeyish kerak… Siz menga toju taxtni burungi xonlarday emib, so‘rib yotish uchun olib bergan bo‘lsangiz, o‘zingizga qaytarib beraman. Menga unday toju taxtning keragi yo‘q! Siz olib bergan toju taxt yurtning dardiga davo bo‘lmasa, yo‘q… Oyimposhsha, unday toju taxtdan men kechayin, unday toju taxt egasidan siz keching!

Yorqin (xo‘rsinib). Hali ham yurtni degan bo‘lib meni butkul tashlading… «Sarkardalar bilan bo‘laturgan zarur maslahatlar» deb mendan butun kechib yubording… Ikkovimizning halol yo‘ldosh bo‘lib qo‘shilganimizga mana uch hafta, yaqin bir oy bo‘ldi. Kechalari seni kuta-kuta tong ottiraman… «Yurtning xoni emas, xizmatkori bo‘lgan Po‘lat arizalarni ko‘rib, sarkardalar bilan gaplashib, oqsoqollar kelsa ularga nasihat qilib… innaykin mening yonimga kiraddir, meniki bo‘ladir» deb butun kecha-tong otkuncha ko‘zimni yummayman… Sen bo‘lsang, tongga yaqin charchab kelib uxlab ketasan… Men bo‘lsam sening charchab uxlaganingni tomosha qilib yana tongni kunduz qilaman… Ertaroq kirgan kunlaringda bir quchoq ariza bilan kirasan. «O‘qib ber» deysan, o‘qib beraverib yana tonglar ottiraman… Bir kun chidamasdan arizalaringni irg‘itib yubordim… O‘shanda mendan kechib yuborgunday bo‘lding! Bildim, bildim, hamma narsani bilib turdim!

Po‘lat. «Yaxshi ko‘raman, sevaman» deysiz, shuni chidash bilan ko‘rsating-da. Shuncha vaqt chidab kelgansiz, yana bir oz chidang-da.

Yorqin (bir oz o‘ylanib turgach, Xonzodani ko‘rsatib). Mana bu chiroylik yigitga o‘zimni ko‘rsatmak uchun o‘zimning oldida aytaman: har qancha chiroylik bo‘lsa ham men bu Xonzodalarni sevmayman! Seni, seni yalangoyoq, sen besarupo bog‘bonni hammadan ortiq sevaman! Shuncha vaqt chidadim, endi yana chidayman! (Bir oz jim.) Lekin, Po‘lat, chidashning ham haddi bo‘lishi kerak… Men yoshman… Mening havaslarim hech qaerga sig‘maydir… Innaykin, u havaslarni shu choqqacha juda zo‘r qiyinchiliklar bilan bo‘g‘ib keldim. U havaslarga yetkuncha o‘limlardan-o‘limga hatlab… Endi u havaslarni yana ham bo‘g‘ib yotish qo‘limdan kelmaydir! Sen-erkak, siz erkaklarning bag‘ringiz toshdan bo‘ladir, siz chiday berasiz… Lekin, biz xotinlar chiday olmaymiz. Yo‘q, yo‘q… men o‘zim chiday olmayman! Mundan keyin har kuni sensiz tong ottirish mumkin emas! Bildingmi, mumkin emas! Mumkin emas!..

Po‘lat (og‘ir dam oladir). Agar bir oz so‘ngroq kelsangiz, bir kechaga emas, bir umrga mendan ayrilardingiz…

Yorqin (cho‘chib birdan). Nima? Nima uchun?

Po‘lat (Borib xanjarni oladir). Man bu olijanob oshiqingiz siz uchun meni o‘ldirmoqchi bo‘lib kelgan ekan.

Yorqin (baqirib). Seni? Seni o‘ldirmak uchun! (/azab bilan bo‘g‘zidan yovvoyi tovush chiqaradir). Ha… (Yugurib borib Po‘latning qo‘lidan xanjarni oladir, qaltirab, titrab turib sekin Xonzodaga qarab yuradir.)

Po‘lat (qarshisiga borib to‘xtatadir). Qo‘ying, Oyimposhsha! Bu kishiga o‘zining xanjari ham xayf. Bu kishini shu bo‘yicha ko‘chaga haydash kerak… Xalqni, yurtni, elni bir ko‘rsin… Bir-birlarini tanisinlar… Xanjarni menga bering. (Qo‘lidan sekin oladir.) «Xonzoda Po‘latni o‘ldirmakchi bo‘lgan xanjar shu» deb qonlari bilan birga maydonga chiqarib osib qo‘yamiz. Xonzodaning xanjari bir necha kun yurtga tomosha bersin! (Yorqinga yaqinlashib.) Meni yurt uchun yana bir martaba o‘limdan qutqardingiz, keling, o‘sha yurtning ishini ham birgalashib qilaylik! Yurtning ishini birgalashib qilgandan keyin… (Quchog‘ini ochadir.)

Yorqin (erksiz baqiradir). Po‘lat!.. (Borib quchog‘iga kiradir, Xonzoda jim.)

Parda tushadir$kitap$, 1178) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- zamona-xotini (4 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('zamona-xotini', $kitap$Cho‘lpon$kitap$, array['tiyatro', 'klasik']::text[], '#5A2338', '#F6E4E0', null, $kitap${"tr": "Çolpan'ın trajedisi (1928): köy meclisine başkan olan genç Sharofat'ın eski düzenin insanlarına, ailesine ve çevresine karşı verdiği mücadele.", "en": "Cho‘lpon's tragedy (1928): young Sharofat, newly head of the village council, struggles against the old order, her family and her neighbours.", "uz": "Cho‘lponning fojiasi (1928): qishloq ijroqo‘mi raisi bo‘lgan yosh Sharofatning eski tuzum odamlari, oilasi va atrofidagilar bilan kurashi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('zamona-xotini', 'uz', $kitap$Zamona xotini$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'zamona-xotini' and lang = 'uz' and idx >= 4;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zamona-xotini', 'uz', 0, $kitap$Birinchi parda$kitap$, $kitap$SHUNIGINA DEYMAN…

(So‘zboshi o‘rnida)

Bu asar Moskvadagi vaqtimda “Bilim yurti” qoshidag‘i jamoat tashkilotlarining o‘tinishlari bo‘yicha, 8-mart xotin-qizlar kuni uchun ikki pardali qilib, “Zamoka xotini” nomi bilan yozilg‘on edi. Unda havaskorlar tomonnidan shoshiliqliq bilan juda tez, ahamiyatsiz tez o‘ynaldi…

So‘ngra men uni biroz kengaytirib muosir bir pьesa holida yozdim. U na kulgu, na fojia bo‘lmag‘onlig‘idan «peьsa» deyishga to‘g‘ri keldi. So‘ngra Markaziy Davlat truppasi muni qo‘ymoqchi bo‘lib, o‘rtoq Uyg‘urg‘a havola qildi. Uning topshirishi bo‘yicha, men uni ko‘prak kulgidan iborat bo‘lg‘on burung‘i holidan chiqarib fojiaga aylantirdim. Shuyday qilib, bu asar uch dafʼa yozilib chiqqan bo‘ldi. Emdi bas qildiq.

Mana qo‘likgizda muosir turmushidan bir fojia. To‘g‘risi, u yo‘lda bir va birinchi tajriba. Biz sahna, sanʼat olamida tajriba davrini kechiramiz. Bir aniqlab tutilgan bir usulimiz yo‘q. Sahnaning «moli» (materiali) bo‘lg‘on asar ham tajriba elagidan o‘tmay bo‘lmaydi. Tajribalar qanday natija bersa bersin, oxirida bir narsaga olib chiqadi-ku!

Ko‘z oldimizda rus teatru olami. Keng, «quloch yetmas» olam…

Muosir asar topolmasdan qiynalib yotdi. Muosir asar bor, muosir asar yo‘q! Bizda… bizda hali o‘rtoq S.Husayn aytganicha, «juda ko‘p kuch sarf qilmoq kerak». Mana bu yaxshiliq va tuzuklik daʼvosidan yiroq bo‘lg‘on asar o‘sha ko‘p kuchning bir zarrasi.

Zarra-oz.

Lekin sahnamizda u ham yo‘q. Hozirg‘a zarra ham kerak. Zarra, zarradan millionlar!.. «Toma-toma ko‘l bo‘lur»!

O‘zim uchun ikki oson yo‘lda, “ko‘rinish” yo‘lida yozdim. Naridan-beri pardalarga ham bo‘ldim. Uni qo‘yg‘uvchi qanday qilsa, yana qilaberadi. Meniig yolg‘iz ikkitagina tilagim bor:

Yaxshiroq rejisser qo‘ysin, kuchsiz to‘dalar qo‘yib ovora bo‘lmasinlar. So‘zga men ahamiyat berdim (ayniqsa, qiz majlislarida), qo‘yg‘uvchilar ham ahamiyat bersinlar.
Asarning ketida tiplar xususida fikrlarim bor. Shuni qarab o‘tsin.

Cho‘lpon.

1928 yil 14 may, Samarqand.

* * *

(Ikki ko‘rinish)

SHAROFAT – Jamoat ijroqo‘mi raisi, Rustam akaming qizi, 18 yoshlarda.

JO‘RA – Ijroqo‘m poyloqchisi, qoravuli, militsiyasi, har narsasi. Sodda, oq ko‘ngil, lekin seruyqi va qiziq, mashrab odam. 50 yoshlarda.

PARANJILI XOTIN (Jahonbu).

RAHIMA XOLA – Sharofatnimg onasi, tetik, sog‘lom, erkaknusxa xotin, 40 da.

. . . . . . . . . . . . . . . ..

ADHAMJON -10-11 larda.

MUALLIM (Abdullahad) – 25 larda.

JO‘RA.

QISHLOQ YIGITLARI.

SHAROFAT.

ARIZACHI XOTIN.

O‘LMAS AKA.

BIR BOLA.

JAHONBU (paranjilik xotim)

ABDIXALIL, uning o‘g‘li – 14-15 yoshlarda.

BIRINCHI PARDA

BIRINCHI KO‘RINISH

BECHORA XOLA ULIB-TOLADI

Jamoa ijroqo‘m raisi Rustamboynmng tomorqa bog‘ida. Chekka va salqin bir joy. To‘ri omon pastak duvol. Baьzan talada ishpab yurgan dehqonlarning munglanib aytgan qo‘shiqlari yiroq- yaqindan eshitilib qoladi. Bog‘chada Sharofatxon yolgiz o‘zi munglanib astagina qo‘shiq aytib, kashta tikib o‘tiradi. Nomozgar vaqtlari.

Majlis: 1

Sharofatxon yolg‘iz. Kashta tikib o‘tirib, «Bir-bir bosib astogina» kuyiga qo‘shiq aytadi. Ovoz yosh, so‘zlari ochiq anglashiladi. Avjlarigina biroz ko‘tarila tushadi.

SHAROFATXON Shaftoli pishdi-to‘kildi, tergali kelsang-chi yor,

Shamsi anbar kokilingni o‘rgali kelsang-chi yor.

Ul tumorni o‘qisam, Abdilahadjon nomi bor…

(O‘ng tomondan, daraxtlar orasidan qo‘pop, hunuk

bir ovoz eshitiladi. Sharofat cho‘chib ketadi).

OVOZ. Bevafodir og‘angiz, o‘zim bo‘lay og‘angiz… (Jim bo‘ladi).

SHAROFAT. (U yoq-bu yoqqa qarab). Voy, kim bo‘ldi bu? Ahadjonmikan? Yo‘q… Do- vushi unikiga o‘xshamaydi. (Biroz quloch bergach, yana kashga boshlab, qo‘shiq aytadi).

Toshg‘a yomg‘ir kor qilarmi, muttasil yoqqan bilan,

Davlatingiz kam bo‘lurmi, bir kiyo bokqan bilan?

Bir qiyo bokdim-ilindim to‘tining zanjiriga,

Hech iloj topolmadim o‘ynoq ko‘ngilning dardiga…

SHAROFAT. Voy bu yigit yana men bilan aytishgani turdiyov. Yo DEHQON yigitlardan bitta-yarimtasimikan? Mening qo‘shiq aytganimni eshitib javob qaytarib yotqondir. Shu topda ko‘ngilga sig‘sa ham go‘rga ekan… Ko‘ngildan qil ham o‘tmaydi… (Turib devol tomon- g‘a boradi; devolning pastrak joyiga osilib qarab turadi. Bu yoqdan sekingnna Jo‘raboy chiqib keladi).

Majlis: 2

Sharofat, Jo‘ra.

Jo‘ra oyoq uchi bilan sekingina bosib chiqadi-da, o‘tirib Sharofatning kashtasini tika boshlaydi. Bir-ikki igna sanchg‘och, Sharofatni do‘rab-taqlid qilib, ingichka tovush bilan qo‘shiq boshlaydi).

Men seni xo‘p bilaman, ko‘ngling manga moyil emas,

O‘ltirib zor yig‘lasam sendan murod hosil emas!

(Qo‘shiq tugaguncha hayron bo‘lib, kulib qarab turg‘och, irg‘ib tushadi).

SHAROFAT. Voy o‘laqolay? Kimsan?

JO‘RA. Men tog‘angiz, Jo‘raxon!

SHAROFAT. (Jiddiy, biroz ermak bilan). Ha… Jo‘ramisan! Qachondan beri “Jo’- raxon” bo‘lib qolding?

JO‘RA. Shamshi anbar kokilingiznig izii ko‘rib… xushtor bulg‘onimdon beri!

SHAROFAT. (Qayg‘ili, hafa. Jo‘raning qiziq so‘ziga muvofiq javoblar berib, kulib ko‘ngil ochmoqchi bo‘ladi, lekin musaffaq bo‘lolmaydi), Voy o‘laqol! Senga xushtorlik tushib qolibdirmi? Bu yoqqa ber kashtamni! (Olib o‘tiradi-da, uni tikaboshlaydi. Jo‘ra bir chekkaga (borib o‘tiradi. Shu orada gap o‘tadi).

JO‘RA. Ie, bu nima deganingiz! Hali bizda sezaturg‘on ko‘ngil yo‘q deysizmi? Ijroqo‘mda otangizning oldida mayda-chuyda xizmatlarni qilib turish bilan kishi odamlikdan chiqib qoladimi? Otangizg‘a nima uchun xizmat qilib yurganimdan hali xabaringiz yo‘q ekanda. Barakalla! Agar jinday xabar topsangiz, yuragingiz «jiz-z!» etib qoladi-ya…

SHAROFAT. (Ermak bilan), Ha… Shundaymi hali? Qani aytginchi, otamning oldida nimaga xizmat qilib yurasan?

JO‘RA. Ha… Barakalla! Munday deng! (Sekin). Men… otangizning oldida… sizni yaxshi ko‘rganligimni hurmat qilib yuribman..,

SHAROFAT. (Ermak bilan). Meni yaxshi ko‘rganingdan?

JO‘RA. Ha, sizni yaxshi ko‘rganligimdan…

SHAROFAT . Voy tavba!.. Hali sen meni yaxshi ko‘rasanmi?

JO‘RA. Ko‘rganda ham qanday deng! Endi men o‘zim ota-onasi yo‘q yetim, bechora bir yigit bo‘lsam ham… Ko‘ngil ekan-da! “Poshshoning ko‘ngli qurbadag‘a tushubdir” deyiladi- ku… Eshitmaganmisiz!

SHAROFAT, Ha… Hali men qurbaqa bo‘lib qoldimmi?

JO‘RA. Albatta! Yo‘q-ey, lavzi halol qurbaqa men… Siz – poshsho!

SHAROFAT. Bo‘lmasa mening ko‘nglim senga tushgan ekan-da?

JO‘RA. Yo‘q-ey… .Mening ko‘nglim… Ey qo‘ying, u yog‘ini o‘zingiz bilasiz!

SHAROFAT. Meni yaxshi ko‘rar ekansan, nimaga shu choqqacho aytmading?

JO‘RA. (Hovliqib ketadi). Nimaga aytmading? Aytsam bo‘larmidi? Voy men o‘lay ey… Nimaga shu choqqacha aytmadim ekan? (Birdan). Hoy, “Shamshi anbarxoi!” Agar burunroq aytsam, tegarmidingiz.

SHAROFAT. Ehtimol (Pauza). Azimjon qimorbozning devnusxa o‘g‘lig‘a tekkuncha senga tegsam durust-da!

JO‘RA. (Vahimali). Voy! . Aylanay oyim-ey… Azimjon qimorbozning haligi To‘xtasin boyvachchasini aytasizmi?.. Uni “To‘xtasin bordon» deydilar… (Qornini chiqarib yurib ko‘rsatadi). Mana shunaqa! Yo‘q, bo‘lmaydi, xuddi o‘zi bo‘lib beray (To‘nini yechadi, qornig‘a ikkita bolish qo‘yadi. So‘ngra to‘nini oldi tomondan kiyadi, belini bog‘laydi). Mana, mana! Xuddi o‘zi ijroqo‘mg‘a kirib kelishlari! (Sekin yurib kelib, eshikdan sig‘may kolg‘onini qilib ko‘rsatadi). Voy-ey!.. Ijroqo‘mning shunday katta eshigidan sira sig‘maydi-ya! Men etagidan tortdim, militsiya bola orqasidan tepdi. Shundan keyin zo‘rg‘a o‘tdi! O‘zi shuncha semizligiga yana o‘lgudak pakana! Mana bu yurishini qarang (Bo‘yini past egib, haligi qiyofat bilan yurib ko‘rsatadi).

SHAROFAT. Voy! Vuy! Qo‘y, ko‘zimga ko‘rsatma! Afti qursin! (Yuzini qo‘li bilan berkitadi).

JO‘RA. Men ung‘a qarag‘anda qanday “barno” yigitman-a!

SHAROFAT. Jo‘ra, qo‘y endi o‘sha gaplaringni! Ko‘nglim sira-sira ko‘tarmaydi. Boyadan beri har xil qizik gaplarni gapirib yotibsan, hech bir taʼsir qilmaydi. Gapla- ringga qo‘shilib kulib, biroz ko‘ngil o‘lgurni yozay desam bo‘lmadi. Shuncha kuchladim, o‘zimni ochiqroq tutay dedim, sira bo‘lmadi… G‘amu g‘ashlar shunday bosib qolibdir…

JO‘RA. Sizda bor g‘amu g‘ash boshqada yo‘qmi? Biz ham dunyosida o‘lganimiz kunidan yuribmiz…

SHAROFAT. Oh, shu erkaklarning nima g‘amlari bo‘lar edi. Nima qilsangiz ixtiyo- ringiz.

JO‘RA, Rost aytasiz, dunyoda o‘sha siz aytgan erkakpar ham ko‘p, undan keyin bizg‘a o‘xshag‘on supurindilar ham to‘lib yotibdi.

SHAROFAT. Ha. barakalla, burun ermak bilan hafa eding, endi men sho‘rlikka hasratlaringni to‘k! Juda ko‘taraturg‘on bo‘lib turibman o‘zim… (sekingina yoshlarini artib oladi).

JO‘RA. Kuldiray desam, unamasangiz. Hasratlaringizga qo‘shilay desam, yana unamasangiz. Nima qilay endi. Xayr (O‘rnidan turadi). Rahima xolamni so‘rab qo‘ying.

SHAROFAT. Kap-kata odam arazlab o‘tirsa juda qiziq ekan… (Xoholab kuladi). Turushingni qara (Juda ham kulib yuboradi). Kel endi aytib bera qol, nimaga kelib eding?

JO‘RA. (Xohlar-xohlamas keladi}. Nima deysiz?

SHAROFAT. (Ochilib kuladi). Nimaga kelib eding deymai?

JO‘RA. Bunday deng! Odamni juda yomon «kufur» qilib yubordingiz-ku? Men birinchi Rahima xopam bilan baʼzi bir to‘g‘rilarda gaplashgali kelgan edim. Ikkinchi… Aytib bo‘lmaydi!

SHAROFAT. Ko‘ngil o‘lgur zo‘rg‘a ochilg‘anda odamni yana hafa qilasan juda! Ayt: tag‘in nimaga kelib eding?

JO‘RA. Ikkinchi ish to‘g‘risida men o‘zim kelganim yo‘q, birov yubordi… SHAROFAT. (Cho‘chib tushadi). Kim u? Nimaga yubordi?

JO‘RA. Sizni hafa bo‘lib qolg‘ondir deb o‘ylab, ko‘nglingizni ochtirg‘ali yubordi…

SHAROFAT. (Anglag‘an, fakat «bilmasga» solib so‘raydi). Jo‘ra, umringni bersin! Kim ekan u!

JO‘RA. Kim bo‘lardi? Sizni kim hammadan ortiq sevsa, o‘sha!

SHAROFAT. (Jo‘rttaga). Azimjon qimorbozning o‘g‘limi?

JO‘RA. Sizni hammadan ortiq sevgan o‘shami hali? Unday bo‘lsa, o‘sha ekanda. Xayr, biz bilmay yurgan ekanmiz-da.

SHAROFAT. U o‘zi shunday der emish… (Darrov), Jo‘ra, qo‘y endi hazilni. Haligi o‘lgur nima qilayotibdir? Erta bo‘lmasa-indin Azimjon qimorbozga kelin bo‘lib ketsam, undan keyin harakat qilar-u, hech narsa chiqmay qolar.

JO‘RA. (Jo‘rttaga). Kimni aytayotirsiz?

SHAROFAT. O‘shada… Usha beparvo o‘lgurni…

JO‘RA. Nimaga uyapib o‘tirasiz, aytaberning-da: Abdulahadjon to‘ra…Muallim afandi… (Sharafat qizaradi, yuzini to‘sadi). U kishi qishloqni ontar-to‘ntar qilmoqchi… Hukumat ishlari, bilan ovora… Otangizdan alamzada bo‘lg‘onlar hammasi o‘shaning ketida… Menga qarang, bu gaplarni men sizga aytayotibman, u ham bo‘lsa, o‘sha Abdilahadjonni yaxshi ko‘rganingiz uchun! Hech kimga ayta ko‘rmang. Agar el og‘ziga tushsa, uning ishlari rasvo bo‘ladi…

SHAROFAT. Men jinninmidim birovga aytib? Unaqa gaplarning o‘zi bir qulog‘im- dan kirib, yana biridan chiqib ketadi… Hukumat bilan nima ishim bor? Menga shunisi alam qiladiki, meni yaxshi ko‘rgan odam otamg‘a kishi qo‘yib, so‘ratib harakat qilmaydi-mi? Azimjon bo‘lsa, ishlab yotibdir, Erta-indin to‘y kelganda ko‘zi ochiladi uning…

Majpms: 3

SHAROFAT, JO‘RA, PARANJILI XOGIN

Bular so‘zlashib o‘tirg‘an vaqtida paranjili bir xotin sekin-sekin bosib, to‘xtab- to‘xtab bularning so‘zlarini tinglab kela boshlaydi. Bular sezmaylar. Yaqin kelgach, tek to‘rib bir on tinglaydi. Yana bilmaylar. So‘ngra ko‘lidag‘i ro‘molchasini yerga yozib o‘tiradi).

JO‘RA. (Ko‘rib kolib). Turing, anovi xolamga xayr qilib keling. Qolg‘on gapii undan keyin gaplashamiz.

SHAROFAT. Ie! Bu xolam kim ekanlar? (O‘rnidan turadi). Xola, xudoyingiz bor- midi? Un uyda zdi, siz o‘tirib turing, men darrov olib chiqib beraman (Uyga qarab yuradi. Biroz naridan yana qaytadi). Xolamning qimligini bir bilay. (Yaqinlashib yuzlarini ochmoqchi bo‘ladi).

PARANJILI. (Mahkam o‘ranadi, so‘ngra jag‘li tovush bilan). Aylanay qizim, ber- sangiz, yuzimni ochmasdanoq beravering. Bu xudoyi narsa… Yuzimni ochaturg‘on bo‘lsangiz, bermay qo‘ya qoling. Uningizni olmayman. Bu xudoyi degan narsa nozik bo‘ladi… Men arvohlarga shart qilib qo‘yg‘onman.

SHAROFAT. Xafa bo‘lmang, xola, unday shartingiz bo‘lsa, yuzingizni ochmayman (Yura boshlab). Shoshmang, hozir xayr olib chiqaman (Yugurib keladi).

JO‘RA. Xola, nima qilasiz? “Bibisheshanba” qilasizmi?

PARANJILI XOTIN. Ha, aylanay, har yili bir marta shunaqa xudoyi qilish odatim bor edi.

JO‘RA. “Bibiseshanba” deganlari xotinlarning nimasi? Payg‘ambarimi yo avliyosimi?

PARANJILI XOTIN. Endi bolam chiltonlarning kattasi-da.

JO‘RA. O‘zi chiroyliqqinami?

PARANJILI XOTIN. Voy tovba-ey, u nima deganing, bolam?

JO‘RA, Yo‘q… munday bir didga kirgundaymi deyman…

PARANJILI XOTIN. Voy bolam-ey… Xudodan qo‘rqmaysanmi? Azizlarni shunaqa deysanmi?

JO‘RA. U aziz deganingiz xotin kishimu? Erkakmi?

PARANJILI. Xotin, bolam, xotin. Xotin bo‘lsa ham, chiltonlarning eshoni-da…

JO‘RA. Xotin kishidan avliyo tugul, payg‘ambar chiqsa ham ishonmayman! Xotin kishi so‘pi bo‘lib qayoqqa borar edi?

PARANJILI XOTIN. O‘zingning xotining-chi?

JO‘RA. Xudoga shukr, mening xotinim yo‘q.

PARANJILI XOTIN. U-chi? Haligi juvon-chi? U… o‘ynashingmi?

JO‘RA. Shunga yaqinlash… Yo‘q… Lavzi halol: boshqa birovning o‘ynashi…

PARANJILI XOTIN. Yaxshi, chiroyliq juvon ekan… Har kim olsa ham arziydi…

JO‘RA. Nimasini aytasiz! Dunyolarg‘a arziydi, dunyolarg‘a! (Sharofat kelib kiradi).

SHAROFAT. Kim u dunyolarg‘a arziyturg‘on?

JO‘RA. Siz! Yo‘q, yo‘q! Siz emas, haligi… Anovi… qo‘shnimizning mushugi!

SHAROFAT. Ha, yolg‘onchi! Rostini aytaber! (Unni paranjili xotinning ro‘molchasi- g‘a solib beradi).

JO‘RA. Ros! Ros! Sizga ros gapirib bo‘ladimi?

PARANJILI XOTIN. Xayr, omin! Xudo bitmas umr, ketmas davlat bersin, ollohu akbar! Endi chiqay. Juda yaxshi, hushchaqchaq, gapga usta, shoir qarindoshingiz bor ekan… Unga ham xudo ko‘ngildagi armonini bersin!

JO‘RA. Omin! Omin-ey! Ov… min!… (Paranjili xotin chiqa boshlaydi. Bular gap bilan bo‘lib sezmaylar. Paranjili xotin nariroqqa bnr narsa tashlab ketadi).

Majlis: 4

Sharofat, Jo‘ra

SHAROFAT. Senga toza bo‘lib bera qoldi. Ko‘nglingga yoqaturg‘on bir og‘iz gapga shuncha hovliqasanmi?

JO‘RA. Siz ham odam bo‘lib, dunyog‘a kelib bir og‘izg‘ina ko‘ngilga yoqaturg‘on gap qilsangiz. O‘sha kampir xotincha ham ixlosingiz yo‘q… Tegmasangiz ham «Yaxshi ko‘raman» deb qo‘ysangie nima bo‘lardi? Ey… Sizday Laylidan menday Majnun!..

SHAROFAT. Senga hushyoqsin deb yolg‘onni gapiraymi? Chinakam «Yaxshi ko‘raman» deyturg‘on ham chiqib qolar… Dunyoda nima ko‘p? Odam!

JO‘RA. Tegishaman-da, oyim poshsho! Bo‘lmasa bizga xotin qayoqda deysiz? Otangiz- ning ming xil ishini qilib, yana maʼqul bo‘lmay, so‘kish eshitib o‘tib ketamiz-da. Pesho- namizg‘a yozilg‘oni shu!

SHAROFAT. Bizning ham peshonamizga birovning quruq muhabbatiyu boshqa bi- rovning cho‘rilig‘i yozilg‘ong‘a o‘xshaydi…

JO‘RA. (Og‘ir bir “uf” tortib jim bo‘ladi, Sharofat sekingina o‘kiydi).

(«Galdir» kuyi)

SHAROFAT. Bu baland tog‘ ustiga

Chiqsa tusholmaydi kishi.

Na balosi bor ekan,

Ko‘ngul uzolmaydi kishi?

Shishani zargarga berdim,

Kimiyo bo‘lg‘aymi deb.

Chin ko‘ngilni yorg‘a berdim,

Oshno bo‘lg‘aymi deb…

JURA (Sekin va bo‘shang aytadi).

Gulni uzdim, xumg‘a soldim,

Kechalar tortdim aroq.

Bir qo‘limg‘a jom olibon,

Bir ko‘limg‘a sham chirog’.

Yonmog‘ini yaxshiroq.

Mundaqa yor bo‘lg‘onidan

Bo‘lmag‘oni yaxshiroq….

Yor o‘zi yonimdadir…

Bu orada qo‘lida kichkina bir tuguncha bilan Rahima xola kirib keladi. Bular sezmaylar. U qo‘shiqni tinglab kulib keladi. Uning boshida paranjisi bor. Ammo chimmati yo‘q. U Jo‘ra qo‘shig‘ining ikkichchi band boshida «Shamchirog‘ning yong‘onidan» degan joyida kirgan. Yolg‘iz bildirmay tikilg‘on bo‘ladi. Jo‘ra “Yor o‘zi yonimdadir” degach, xola gap boshlaydi.

Majlis: 5

SHAROFAT, JURA, RAHIMA XOLA

RAHIMA. Yoningdag‘i yoringning hech bir uni chiqmaydi-ku, Jo‘ra! (Ikkovi ham bir qur cho‘chib oladilar).

JO‘RA. Onasig‘a o‘xshag‘on indamas-da… Keling, xolajon!

RAHIMA. Keldim, o‘zing kel, bolam. Nimaga ashulangni to‘xtatib qo‘yding? Aytaber! Ezilgan yuraklarga bir hushyoqib yotibdirki…

JO‘RA. Bo‘ldim. O‘zim ham aytaberib ovozlarim bo‘g‘ilib qoldi.

SHAROFAT. Ros, erta bilandan beri hofizliq qiladi…

RAHIMA. (O‘tiradi) Uh! Juda yomon charchab ketdim, Sharofat qizim, bir piyolagina sovuq suv bergil.

SHAROFAT. Ariqdan bo‘lsa ham maylimi? Ariq suvi issiq-ku!

RAHIMA. Mayli… Ishqilib suv bo‘lsa bo‘ldi. O‘lib bo‘ldim bu kun… Ilohim, otang o‘lsin, bolam, otang!

SHAROFAT. (Suvdan berib) Tag‘in nima bo‘ldi?

RAHIMA. (Suvni ichib bo‘lib). Ie… Bu kun «Qo‘shchi»ning majlisida menga bo‘l- mag‘on to‘hmatlarni qildi.

JO‘RA. O‘zim aytgan! O‘zim aytgan! O‘sha to‘g‘risida yangi gaplar tashib kelgan edim. Shuni sizga aytaman deb qanchadan beri o‘tiraman. Siega shuncha ixlos qilsam ham, siz asti menga qaramaysiz.

RAHIMA. Ixlosingizni bilaman Men ham sizni yaxshi ko‘raman. Boshqa nima qilay, Hech narsa qo‘limdan kelmaydi.

JO‘RA. Ixlos qilg‘on odam yo qizini beradi…

SHAROFAT. (Sekin). Voy o‘la qolay…

JO‘RA. Yo bo‘lmasa… (Sekin xohlamasliq bilan). O‘zi tegadi… (Kuladilar)

RAHIMA. Qizimning ixtiyori, o‘zing ham bilasanki, o‘zida. Meni boshingga urar- miding, bolam? Men onang bilan teng xotinman. Qo‘y, xudo senga yoshrog‘ini bersin.

JO‘RA. Bersinu… Endi… Xayr, qo‘ying. «Qo‘shchi”dog‘i gaplardan gapiring.

RAHIMA. Avval sen gapir. Qani, sen nima gaplarni topib kelding ekan.

JO‘RA. (Boshini qashlab turadi). Gap hammasi o‘shaningiz Rustam aka ustida…

RAHIMA. Nima bo‘ldi? Gapirib ber axir.

JO‘RA. Siz «Qo‘shchi»g‘a noib saylanganingizdan beri bechora tinchlana olmay qoldi. «Ha» deb Sizning raisingizni chaqirtirib olib gaplashadi, visir-visir qilishadi. Kursining ustiga mushtlashadi…

RAHIMA. Hech bir gapni eshitmadingmi?

JO‘RA. Eshitdim, Sizning raisingizga aytib yotibdirki, majlislarga Rahimani chaqirmanglar, majlis bo‘lg‘onini bilmay qolsin, shaharga bir ish bilan odam yubora- turg‘on bo‘lsanglar, yana Rahima bilmasin, shaharda bo‘laturg‘on majlislarga odam chaqirsalar Rahima ishni buzib qo‘yadi, boshqa bir odamni yubor. Undan keyin… (O‘ylanib ketadi). Yana qiziq bir gap bor edi… (Boshini qashib o‘ylanadi). Nimaydi? Ha… Topdim. Aytadiki, dehqonlar baʼzi bir ishlar to‘g‘risida iltimos qilib ariza olib kelsalar, «bo‘lmaydi» deb javob yoz, agar dehqon sababini so‘rasa, «Men rozi bo‘lib edim, noyibim Rahima xola unamadi», de. Uning nomidan dehqonlarg‘a zararli ishlarni qila ber. Qishloqning uziqora yigitlarini «Qo‘shchi»g‘a aʼzo qilib olib, shularni ishga sol, Rahimadan «dod» deb shaharga borsinlar, chaqirib «pul berdi», deb gap o‘rgatadi… Ilgari kuni erta bilan «Qo‘shchi» aʼzosi bo‘lib olg‘on qimorbozlardan to‘rttasi ariza ko‘tarib, shaharga tushib ketishibdilar…

RAHIMA. Ana o‘sha arizani tekshirgali bukun shahardan odam chiqqan ekan. Erta bilandan beri «Qo‘shchi»da majlis qildiq. Ana janjal bo‘ldi, Rustam akang menga bo‘lmog‘on to‘hmatlarni qildi.

SHAROFAT. (Qizib ketib). Siz indamay turaberdingizmi? Siz ham yuragingiz- dagilarni aytib bermabsiz-da?

RAHIMA. (Kuladi). Men ham xo‘p gapirdim, qizim. Yig‘lab turib gapirdim. «Nimaga qo‘shchig‘a kirdik», deb turg‘onlarni aytib berdim. Hech narsa qolmadi…

JO‘RA. Ha, barakalla! Boplabsiz. Nima bo‘ldi oxirida?

RAHIMA. Nima bo‘lar edi: haligi arizani rustam asang yozdirg‘oni bilinib, o‘zi sharmanda bo‘ldi, shahardan kelgan vakil uzoq gapirib “Qo‘shchi” raisini, Rustam akangni toza, so‘kdi. “Sizlar o‘tirg‘on mansablaringizga noloyiq ekansizlar”, dedi….

JO‘RA. Ular nima deyishdi?

RAHIMA. Nima deyishardi, indamay o‘tiraberdilar…

JO‘RA. Hayriyat… Hayriyat, ertaga ijroqumda avzoyini ko‘ramiz ekan-da… Lunji toza tushib qolg‘ondir…

RAHIMA. (O‘ychan). Endi bu noinsof birda bo‘lmasa birda meni o‘ldirib qo‘ymasa go‘rga edi. Agar biror bahomn bilan qo‘lg‘a tushsam, qo‘ymaydi. Hatto odam buyurib o‘ldirtirishdan ham toymaydi…

SHAROFAT. (Onasining bo‘ynig‘a osilib). Qo‘ying, buvi, unday demang! Xudo saqlasin. Sizg‘a qasd qilg‘onlar o‘zlari juvonmarg‘ bo‘lsinlar.

JO‘RA, Ha, siz bir mushtipar kampirsiz. Sizgakim, choh qazisa, o‘zi tushadi… Xayr endi! Men boray, kech kirib qoldi. Jindak ishim ham bor.

RAHIMA. Hozir oshg‘a urinaman, osh yeb ketsang bo‘lmaydimi?

JO‘RA. Yo‘q -ey… Boray, bir-ikkita zarur ishlarim bor edi.

RAHIMA. Mahkamaning ishlarimi?

JO‘RA. Ha, mahkamaning ishlari. Ertaga bir-ikki odamni chaqiraturg‘onman.

RAHIMA. Xayr, unday bo‘lsa, bor.

JO‘RA. Xayr, omin! (Turib chiqadi).

RAHIMA. Kelib turgil, Jo‘raboy! Yangi gaplardan bilib kelib tur!

JO‘RA. (Ovozi). Xo‘p, xo‘p, albatta.

Majlis: 6

SHAROFAT, RAHIMA

RAHIMA. Qizim, ukang qani?

SHAROFAT. Adhamjonmi? Aytgancha, shu choqqacha kelmayotibdir,

RAHIMA. Domlasinikidamidi?

SHAROFAT. Ha, tushdan ilgari ketib edi. Nomozsham bo‘lib kelayotir, daragi yo‘q,

RAHIMA. Domlasinikida o‘tirib qoldimikan? Yo biror joyda o‘ynab o‘tirgan- dir. Yugurib o‘tib xabar olib kelsammikan? Juda charchab qoldim men… (O‘ylab). Aytgancha, Jo‘raga aytsang, xabar olib berar edi, ketib qoldimi ekan? Chaqirib ko‘r-chi! (Sharofat nari borib chakiradi, javob yo‘q). Ketib qolibdir.

SHAROFAT. O‘zi kelib qolar.

RAHIMA. O‘zi yolg‘iz yurishi yaxshi emas-da, yosh bola bo‘lsa…

SHAROFAT. Muallim afandisi olib kelib qo‘ymasmikan? Olib chelib qo‘yar. Esli odam.

RAHIMA. (Maʼnoli qarab). Qizim, sening Abdilahadjoning albatta eslik odam… O‘ning yonida bo‘lsa, o‘zi olib kelib qo‘yadi. Basharti o‘ynab-netib boshqa joyda yurgan bo‘lsa, yomon! (O‘ylab). Anovi havli bilan o‘tib, sen o‘zing xabar olib kelsang bo‘lmaydimi? Avval maktabdan, u yerda bo‘lmasa, machitdan xabar olg‘och kelasan.

SHAROFAT. (Og‘ir). Mayli…

RAHIMA. Boshingga chopon-mopon tashlab ol.

SHAROFAT. Qorang‘i tushib qoldi-yu?..

RAHIMA. Mayli, qorang‘i tushsa ham yopib ol, yosh qiz, yaxshi emas.

SHAROFAT. (Og‘ir). Xo‘p…

RAHIMA. S avzi-piyoz qaerda? Men archib turay.

SHAROFAT. (Kaytib). O‘yda, burchakdagi tokchada. Aytgancha, bir xotin xudoyig‘a deb un tilanib kirib edi, bir kosa un berib chiqardim.

RAHIMA. (Cho‘chib tushib). Qachon?

SHAROFAT. Sizdan jindak burun…

RAHIMA. Jo‘ra ham bormidi?

SHAROFAT. Ha, Jo‘ra ikkovimiz edik.

RAHIMA. Paranjisi qanaqa edi?

SHAROFAT. To‘g‘ri, oq, parpasha paranji, chimmatida ikkita yamog‘i bor, paranjisi ham yirtiq.

RAHIMA. Un solg‘on ro‘moli ham bormi?

SHAROFAT. Bor, oq, chit ro‘molcha, qora gullik.

RDHIMA. Voy aylanay, qizim-ey, bilmay qolibsan-ey…

SHAROFAT. (Yaqin keladi). Ha, nima bo‘ldi? Qo‘rqmang, nima gap ekan?

RAHIMA. Men uni ko‘chaning boshida ko‘rdim. O’… kundosh o‘lgurning onasi: Jahonbu! U seni poylab kelgan! Jo‘ra bilan o‘tirganiigni ko‘rgan bo‘lsa, butun qishloqni gap-so‘zga to‘lg‘azib yuboradi endi…

SHAROFAT. (Qo‘rqib onasig‘a sig‘inadi). Voy buvi-ey, endi nima qildig’-ey… Men o‘lay-ey… Nimaga tanib olmapman-ey… Jo‘ra o‘lgur ham garang bo‘lmasa, bilib olmaydi- mi. Qancha gaplashib turdi…

RAHIMA. Jo‘ra o‘lgur bir balolarni gapirib qo‘yg‘on bo‘lmasa degan! U galdir jovray beradi… Xayr mayli, bolam, sen borib ukangni xabar ol. Bemahalda yolg‘iz-yarim qolmasin. Shuncha vaqt hech narsa qilolmadi bu kundosh, mundan keyin ham hech narsa bo‘lmasin (Sharofat hafa, zo‘rg‘a-zo‘rg‘a chiqib ketadi. Rahima xola u yoq-bu yoqni yig‘ishtira boshlaydi). Har narsaning yomonig‘a chidasa bo‘lar ekan-u, erning yomonig‘a chidab bo‘lmas ekan-da. Voy bu er o‘lsin! Butun umrimni zahar bilan og‘uda tamom qildi… (Erda bir narsani ko‘rib qo‘rqib qo‘lig‘a oladi. Rangi o‘chgan, qo‘l oyog‘i qaltiraydi). Voy bolam Sharofat-ey, kundoshning qasdini bilmay qolibsan-ey! Kundosh o‘lgur yomon “irim” tashlab ketibdir-ey! (“Irim” qo‘lidan tushadi, o‘zi darmonsiz supaga o‘tirib qoladi).

(Parda tushadi).

BIRINCHI PARDA

IKKINCHI KO‘RINISH

Kurash va sevgi…

Maktab boqchasining bir cheti. Muallimning tegrasi chiy bilan to‘silgan yozliq, joyi. To‘ri burungi pardadagicha duvol. Muallimning asboblari: kursilar, ustol, kitob javoni, kitoblar. Bir chekada oq yog‘ochdan — bo‘yolmag‘on sodda bir «parta». U yer, bu yerda maorif rahbarlarining rasmlari: Lunacharskiy, o‘sha vaqtning (er isloxatidan biroz burung‘i) O‘zbekiston maorif kommissari va boshkalar…

Majlis: 1

MULLLIM, ADHAMJON

MUALLIM. (Yozib turib, baʼzan ovozini chiqarib o‘kiydi). «Modamiki ikki yoshning ko‘ngli bir-biriga tushibdir, har qanday qora quvvat ham ularni ajrata olmaydi…»

ADHAMJON. (Og‘zida to‘la meva bilan baqiradi). Afandim! Qaysi yosh ko‘ngil u?

MUALLIM. (Kuladi). Yosh ko‘ngil? Ie… Haligi… nima… Sen bilan O‘lmasjon…

ADHAM. Men bilan O‘lmasjon? Bekor aytasiz! O‘lmasjonni men juda yomon ko‘raman… Undan keyin O‘lmasjom yosh bo‘lmay o‘ladimi? 17 ga kirib qolibdi-ku…

MUALLIM. Unday bo‘lsa, sen bilan Ashur.

ADHAM. Boring-ey, Ashurning otasi kal!

MUALLIM. (Adhamning aytganini tez yozib qo‘yadi). “Ha… Ashurning otasi kal bo‘lg‘onlig‘idan…” (Eslab). Ie! Men nimalarni yozib qo‘ydim (Buzadi). Adhamjon! Gap aralashtirmay turgil, uka, men xatimni yozib olay.

ADHAM. Ie, bo‘ling, men, men zerikib ketdim.

MUALLIM. Shoshma, hozir bo‘laman.

ADHAM. Boring-ey… Qorang‘i tushib qoldi, o‘zim yolg‘iz ketgani qo‘rqaman.

MUALLIM. Qo‘rqma, o‘zim birga olib borib qo‘yaman.

ADHAM. Boring-ey… Zerikib ketdim.

MUALLIM. (O‘ylab). Shoshma bo‘lmasa (Borib javondan suratli kitob oladida, Adhamjonga beradi). Ma, mana bu kitobda juda g‘alati suratlar bor. Ko‘rib tur!) (Uzi yozuv ustoliga qaytadi).

ADHAM. (Ochmay turib). Afandim! Mundagi suratlarning ichida ajina, alvastilar ham bormi?

MUALLIM. (Xatga mashg‘ul), Ha… bor… Hammasi bor…

ADHAM. Ie, afandim! Tunov kun ajina, olvosti degan narsalar yo‘q gap demabmidingiz? Siz ham yolg‘on gapirasiz ekan-a?

MUALLIM. O‘zi yo‘g’-u, kitobda surati bor…

ADHAM. (Ochadi). Voy, qo‘rqaman-ey… Ie, poyizning surati chiqib qoldiyu… Mana kichkinagina g‘ildiraklari bor ekan. Mana bunisi zangbozning bachchasiga o‘xshaydi. Voy tavba (O‘zicha so‘zlanadi).

MUALLIM. (Bu ham o‘zicha so‘zlanib xat yozadi). «Otangizning o‘jarligidan qo‘rqmang! Sizni mendan boshqa hech kim ololmaydi… Hozir qizni kuchlab erga beraturg‘on zamon emas. Muni biz otangiz kabilarg‘a yaraymiz. Xotirjam bo‘ling! Hech bo‘lmag‘onda to‘y kuni bo‘lsa ham to‘yni buzib ikkovimiz shaharga qochamiz. U yerda sizni men qizlar maktabiga beraman… O‘qib menday muallim bo‘lasiz. Undan keyin sizni muallima deydilar, muallima!»

ADHAM. (O‘zicha sevinib ketadi). Mana munisi xuddi To‘xtasin akamning sigiriga o‘xshaydi… Mana, bizning malla bo‘zak ham chiqib qoldi! Qani!… Mana bu ilonni-ey… olachipor ilon ekan… Bir kun havlida Sharofat opamni quvlag‘on ekan, shu bo‘lmasin tag‘in?

MUALLIM. «Bilaman, Azimjon o‘g‘li sizni qulg‘a tushirmak uchun joni boricha harakat qilib yuribdir. Otangiz unga quyuq-quyuq vaʼdalarni berib ham qo‘ydi. U vaʼdalar balki sizni biroz qo‘rqitar. Lekin siz hamma vaqt esingizda tutingki, Azimjon qimorbozlarning zamoni o‘tib ketgan. Ularning qo‘llari kaltalik qiladi…»

ADHAM. Voy, afamdim-ey, ajinaning juda kattasi chiqib qoldi-ey! Burnig‘a, labiga “shaklda” taqib olibdir… Voy, chochlarini-ey. Jingalak-jingalak bo‘lib, Sharofat opamning taramoqchi bo‘lib yozg‘on vaktdagi chochlariga o‘xshab ketibdir…

MUALLIM. «…Taramoqchi bo‘lib yozg‘on vaqtingizdag‘i jingalak-jingalak sochlaringizdan o‘pib so‘zimni tamom kilaman…»

ADHAM. Voy, mana bu otni! Poyiz bilan teng chopishib ketaytibdir-a! Usgidagi kim ekan? Afandimga o‘xshab keladi. Afandim, siz emasmisiz?

MUALLIM. (Xatni konvertga solayotib xayol bilan). Ha, men… Men…

ADHAM. Juda g‘alagi shapka kiyib olg‘on ekansiz-a. Qani o‘sha shagjangiz? Sharofat opamlarga bir aytib beray!…

MUALLIM. (Xatni Adhamjonga olib kelib beradi). Adhamjon, mana bu xatni hech kimga ko‘rsatmasdan, buvingizga ham bildirmasdan sekin… opagingizga beribqo‘yasiz, durustmi?

ADHAM. (Ko‘zi kitobda). Afandim, mana bu nima, ajdahomi?

MUALLIM. Yo‘q… Bu timsox degan narsa…

ADHAM. “Qumsoq”?… Ha … Qumda bo‘ladimi? (Xatni ustol ustiga tashlab qo‘yib kitobni varaqlaydi).

MUALLIM. Ahmadjon! Kitobning qolg‘onini ertaga kelib ko‘ring. Hozir men sizni uyingizga olib borib qo‘yay! Mana bu xatni mahkam qo‘yningizga joylab oling (Beradi).

ADHAM. Shoshmang! Xatni ertaga olib ketay! Ie! Mana bu qo‘ylarni qarang, afandim! Xux-xu! Muncha ko‘p! Achinib-bijib yotibdir! Kimning qo‘li bu, afandim! Siznikimi?

MUALLIM. Ha, meniki. Ko‘zichog‘imni sizga beraman, turing ketaylik!

ADHAM. Qo‘zichog‘i nechta? Bittami?

MUALLIM. Kup… O‘nta… Yuzta…

ADHAM. Ie, Sharofat opamg‘a bermaysizmi?

MUALLIM. Beraman, unga ham beraman!

ADHAM. Nechtasini berasiz?

MUALLIM. Hammasini!

ADHAM. Boring-ey. Hammasini o‘zim olamam! Sharofat opamg‘a mana 6u bittasini, mana bu suv ichib turg‘onini bersangiz bo‘lardi. Unga o‘zining kuyovi olib beradi…

MUALLIM. Ha, kuyovi olib beradi. Xo‘p, turing endi, ketaylik, buvingiz kutib yotg‘ondir…

ADHAM. Shoshmang! Mana bu suratlarni ko‘rib olay!…

MUALLIM. (O‘ylab). Bo‘lmasa kitobning o‘zini olib keta qolaylik. Uyingizga borib, Sharofat opangiz bilan birga ko‘rasiz…

ADHAM. Ha! Ha! Bo‘libdir! Bo‘libdir! (Darrov yopib qo‘ynig‘a soladi).

MUALLIM. Qani yuring, bo‘lmasa (Borib chirog‘ning birini-yozuv ustolidagini o‘chiradi. Ish ustolidagi fonarni pastlaydi. Chiqib netayotqon vaqtlarida ko‘zi kelayotg‘on birovg‘a tushadi). Jindak shoshmay turing, Adhamjon! Birov kelayotibdir. Kim bo‘ldi? (Qattik). Kim u?

OVOZ. (Borib fonarni balandlatdi). Adhamjon! Keling, o‘tirib kitobni ko‘ra bering (Adhamjon sevinib borib kitobni ko‘rgali o‘tiradi) Indamasdan, gapirmasdan o‘tirib ko‘ring.

Majdis: 2

MUALLIM, ADHAMJON, JO‘RA

JO‘RA. (Kelib kiradi). Xo‘sh, qaerga ketayotib edingiz, afandim? Agar ishingiz zarur bo‘lsa, ketaman. Mening qam u yoq-bu yoqqa boraturg‘on ishim bor.

MUALLIM. O‘tir, uncha zarur ishim yo‘q. Bir-ikkita mehmon kelmoqchi edi, shularni kutib o‘tiribman. Adhamjonni uyiga qo‘yib kelay deb edim. O‘zi yolg‘iz qo‘rqadi, Men chiqib ketsam, mehmonlar kelishib qolishadimikan.

JO‘RA. Unday bo‘lsa, men qo‘yib kelaman.

MUALLIM – Agar bemalol bo‘lsa, shunday qilsang yaxshi. Bir-ikki og‘iz qiziq gapim bor edi, aytib qo‘yay, undan keyin…

ADHAM. (Kattiq gapira boshlaydi). Ie, mana bu nima? Toshbaqa-ku! Ilon bilan urishib yotibdir! Tavba!.. Ilon, yarim beligacha tikka bo‘lib olib, og‘zidan o‘t sochayotibdir… Hamayoqni changitib yuboribdir… (Ular ikkalasi ham biroz jim qoladilar).

MUALLIM. Bizdan ilgari ana bu chechak gapga tushdi. Endi muni to‘xtatish qiyin.

JURA. Bu shunday javrab tursa, gaplashib ham bo‘lmaydi. Nima qilsaq? Men borib qo‘yib kelsammi?

MUALLIM. Shunday qilmasang bo‘lmaydi shekilli…

JURA. Yaxshisi, qo‘yib kelay bo‘lmasa! Qani, turing, Adhamjon!.. (Yonig‘a boradi).

ADHAM. Boring-ey, men surat ko‘raman.

MUALLIM. Qolg‘onini uyingizga olib borib ko‘rasiz… O‘sha kitob sizniki. Turing!

ADHAM. Qaytib olmaysiz-a?

MUALLIM. Yo‘q, olmayman, bosh oyog‘i bilan sizniki…

ADHAM. (Kitobni yopib qo‘ltig‘iga soladi). Jo‘ra akamga ham bermayman.

MUALLIM. Ha, bermaysiz…

JO‘RA. (Chetga). Pishiqlikda opangni ham sharmanda qilasan shekilli. Sen tirrancha… (Unga), Qani yuring, boybachcha?

ADHAM. Ha! Men muallim afandi bilan birga boraman.

MUALLIM. Mening jindak ishim chiqib qoldi, Jo‘ra akangiz olib borib qo‘yadi.

ADHAM. – Boring-ey… Bo‘lmasa Sharofat opamg‘a bergan xatingizni bermayman!

MUALLIM. Bo‘lmasa men ham kitobni tortib olaman. Mundan keyin kitoblarni Ashurga beraman!

ADHAM. Yo‘q, afandim, unadim, unadim… Jo‘ra akam bilan ketaman…

MUALLIM. Xatni, ham opangizga topshirasiz

ADHAM. Xo‘p, undan keyin suratli kitoblarni Ashurga bermay menga berasiz-a?

MUALLIM. Albatta sizga beraman-da!

ADHAM. Bo‘libdir (Chiqadilar)

Majlis: 3

Muayalim yolg‘iz

MUALLIM. Zokirjon, Zokirjon! Tabiatdagi yomonlikka, pastlikka zo‘r kela olarmikan, yo‘qmi? Shu kunlarda avzoyi buzukroq… Biz bilan qololmayturg‘onga o‘xshaydi… Azimjon qimorboz bilan Rustam aka toza ishlatib yotibdi. Zokirjonni qo‘lg‘a olsalar, shu bilan dunyo guliston bo‘ladi, deb o‘ylaydilar… Albatta… Bu xato, Zokirjon iflos bo‘lsa, u ham qolmaydi, suriladi… (Gazetni ochadi, biroz jim). Xu-xuf! Xalitdan boshlanib qolibdir-ku! Mana «boshqarmag‘a xat, muxbirga javob». Imzo: Zokirjon Rahim o‘g‘li… Qani, qani… (O‘qiydi, baʼzida ovozini chiqarib qo‘yadi). “Muxbir xato qiladi. Uning jamoa ijroqo‘mig‘a shaxsan adovati bor..” Mening ijroko‘mg‘a qanday shaxsiy adovatim bo‘lmog‘i mumkin? Bu qip-qizil yolg‘on! “Azamatjon aka o‘rta dehtson! Yer-suvi oz, o‘ziga yetguli”. Mana munga kim ishonadi endi? Ox, Zokirjom, Zokirjon! O‘zining pas tinatligini ko‘rsatdi! (Biroz jim). Balki u majbur bo‘lib yozg‘ondir? Rustam aka qo‘ymag‘ondir? Xayr, o‘zi bilan bir gaplashaychi, qani, nima der ekan? (Sharpa ovoz). Birovlar kelayotibdir. (Turib nariroq boradi)O’?

AVAZ. Biz… Muallim afandi, bormisiz? (Kirib keladilar).

Majlis: 4

Muallim, so‘ngra Hasan, Egamberdi,

Xushnazar degan qishloq kishilari

MUALLIM. – Keling, Hasan aka! Men sizlarni kutib o‘tiribman, o‘tiringlar! (Ko‘rishib o‘tiradilar).

HASAN. Ertarak kelardik, mana bu Egamberdining ishlari bitmay qolib biroz kech qoldik. Xushnazar hali sal kechikib qeladi…

MUALLIM. Zarari yo‘q. Qani nima qildinglar? Borasizlarmi?

HASAN. (Sekin). Shu kecha chiqib ketmoqchi bo‘ldiq. Otlarimiz ham tayyor. Sizga uchraylik deb keldik.

MUALLIM. Bo‘lmasa mening hech bir gapim yo‘q, Mana bu xatlarni joy-joyig‘a topshirasiz. Hamma gapni o‘sha Aminov o‘rtoqqa uqdirasiz. Kerakli joylarg‘a sizni o‘zi olib borib ko‘rsattiradi. Shu bilan, albatta, bularning ishlari to‘g‘rilanadi. Zokirjon biroz ularga yon bera boshlabdir… Rustam aka bilan Azimjon o‘g‘rini maqtab gazetaga bir narsa yozibdir. Ular pulning kuchi bilan ish qilayotibdilar. Lekin qo‘rqish kerak emas, biz haqmiz, yutamiz! Bular viloyatdan, u – markazdan bir-ikkita tarafdor oshiribdilar. Bo‘lmasa ularni ko‘pdan saranjom qilg‘on bo‘lar edik… Hali ham qo‘ymaymiz! Mana, xatlarni olib jo‘nay bering! Hamma gapni tunov kun gaplashib ol- ganmiz-ku!

HASAN. Xo‘p, bo‘lmasa, biz ketaylik. To‘g‘ri, o‘sha Aminov degan o‘rtoqning uyiga bora beramizmi?

MUALLIM. Ha, to‘ppa-to‘g‘ri… (Ularni jo‘natadi).

HASAN. (Ovozi). Yanagi haftagacha yetib kelarmiz, xudo xohlesa!

Majlis: 5

Muallim yolg‘iz. So‘ngra Sharofat

MUALLIM. Man bu ish Rustam akaning naq beliga tepadi. Bular serharakat «Qo‘shchi» aʼzolari, o‘zlari ham juda kambag‘al odamlar… Shularga ishonmasalar, kimga ishonadilar? (Bu vaqtda orqa tomondan duvolning ustidan Sharofatning boshi ko‘rinadi. U pastga tikilib qarag‘ach, boshini yana darrov ketga berkitadi).

SHAROFAT. (O‘zi ko‘rinmasdi). Adhamjon! O, Adhamjon!

MUALLIM. (Irg‘ib o‘rnidan turadi. biroz hayajon bor.,.), Kim u?

SHAROFAT. Men, Adhamjonning opasi bo‘laman. Xabar olg‘ali kelib edim. Adhamjon shu yerdami?

MUALLIM. (Dadil). Adhamjon shu yerda edi, hozirgina Jo‘ra bilan jo‘natib yubordim,

SHAROFAT, Yaxshi bo‘libdir, men ham bora qolay.

MUALLIM. (Tezgina devor yoniga boradi, dadil gapirmoqchi bo‘ladi. Shunday bo‘lsa ham biroz qovshash bor…). Shoshmang, bir-ikki og‘iz gapim bor…

SHAROFAT, Nima gapingiz bor? Ayta qoling, men shoshib yotirman… (Unda ham hayajon bor…).

MUALLIM. Siz devorning ketida tursangiz, qanday gapira olaman? Hamma yoqqa eshittirib baqiraymi?

SHAROFAT. Yo‘k, sekin gapirabering.

MUALLIM. Siz eshitmay qolasizmi deb qo‘rqaman…

SHAROFAT. Yaxshi gap eshitila beradi…

MUALLIM. Eng yaxshi shirin gaplar quloqqa aytilg‘uchi edi-ku? (Shu choqda yosh bir yigitcha daraxtlar orasida yurib poylaydi gapga quloq soladi).

SHAROFAT. Hali ham mening qulog‘img‘a aytasiz-da,.. Sizning gapingizni mendan boshqa kim eshita oladi deysiz? Gapirabering!

MUALLIM. Mumkin bo‘lsa, bu yoqqa tushsangiz… Xotirjam gaplashsak!

SHAROFAT. (Boshini duvoldan biroz chiqarib, yuzini ro‘mol bilan jindak to‘sadi). Xotirjam gaplashaturg‘on gaplarni Azimjonboynikida aytarsiz… Hali vaqt bor-ku!

MUALLIM. (Kuladi). Siz toza qo‘rqib qolg‘onga o‘xshaysiz-a? Nega ko‘rqasiz?

SHAROFAT. Men siz bo‘lsam, albatta qo‘rqmas zdim…

MUALLIM. Azimjonboy emas, undan kattasi ham bu zamonda ikki sevishgan ko‘ngilni ajrata olmaydi…

SHAROFAT. Mana shu siz aytgan zamonda ham ko‘p sevishgan ko‘ngillarni qars- qars ajratishib yuborishmoqchi!.. (Sharpa ovozi, Sharofat duvol orqasig‘a berkinadi, muallim yugurib boradi).

MUALLIM. (Sharofatga). Shoshmay turing! Yana gaplashamiz! (U yoqqa). Kim u? (Paranjili bir xotii kirib keladi),

Majlis: 6

Muallim, Sharofat, bir xotim

XOTIN. Muallim afandim, sizmisiz, aylanay?

MUALLIM. Ha, menman, oyi. Nima ishingiz bor edi?..

XOTIN. Bir arzim bor edi sizga.

MUALLIM. Yaxshi, o‘zingiz kim bo‘lasiz? XOTIN. Keyin aytaman.

SHAROFAT. (O‘zicha). Bu muallim afandi shunaqa odammikan?..

MUALLIM. (Sharofatga tez qaraydi, qaqshag‘an). Xo‘sh, gapiring gapingizni.

XOTIN. Mening gaplarim o‘zingizdan boshqalarg‘a aytilmayturg‘on gaplar… Aytabersam, birov eshitib qolmaydimi? (Poylag‘on yigitcha yo‘qoladi).

MUALLIM. (Tamom qaqshag‘an, biroz jim qoladi. Sharofat hayron, tez-tez boshini chiqarib qaraydi). Aytabering hech kim eshitmaydi…

XOTIN. (O‘tiradi). Mening gaplarimga ishonmassiz deb qo‘rqaman… Ilgari mening o‘zimni bir ko‘rib olsangiz, undan keyin ishonardingiz… (Muallim jim, hayajonda, xotin yuzini ochadi). Xudo menga boshqa hech narsa bermasa ham biroz husn berib qo‘yibdir… (Yana berkitadi).

SHAROFAT. Shularni ko‘rgandan ko‘ra ko‘zlarim quyilib tushsa bo‘lmaydimi?

MUALLIM. (Qaltirag‘on). Nima demoqchisiz? Gapiring tezroq!

XOTIN. Nimaga qaltiraysiz? Shundaqa, afandim. Mening husnim ko‘plarni qaltiratib ko‘yib, boshimg‘a balo bo‘ldi…

MUALLIM. (Sekin o‘tiradi, oyoq og‘rig‘on), Gapiring…

XOTIN. Shu husnim o‘lgur boshimga balo bo‘ldi, aylanay, Yaqinda soy bo‘yida bir suv janjali bo‘lib, bir-ikki odamni urib yubordilar-ku, eshitgandirsiz?

MUALLIM. Xayr, eshitganman, Tezroq gapiring!

XOTIN. O‘sha to‘polondan bir hafta-o‘n kun keyin dehqonlarni urg‘on deb mening erimni qamadilar… (Yig‘laydi). Shundan beri bechora shaharda ovaqtada yotadi… Rustam aka, mirzasi, ishqilib hukumatning katta amaldorlari qog‘oz yozishib, uni qoralab, sudga beribdir… (Poylog‘on yigitcha onasini boshlab keladi, u paranjisiz boshig‘a ro‘mol tashlag‘on).

MUALLIM. Nima deysiz endi? Kaltaroq gapiring!

XOTIN. Erim nohaq qamalg‘on, ajratib olish to‘g‘risida maslahat bering, deb keldim…

MUALLIM. Eringiz ham janjallarg‘a aralashg‘anmi?

XOTIN- Ha, u ham kaltak yeb keldi…

MUALLIM. Bo‘lmasa uni qamag‘onlari to‘g‘ridir… Agar gunohi bo‘lmasa, sudda maʼlum bo‘ladi… (Sharofat diqqat bilan tinglay boshlaydi).

XOTIN. Shuncha odamdan hech bittasini qamamay yolg‘iz mening erimnigina qamag‘onlari to‘g‘ri bo‘ladimi? Qandam odamsiz?

MUALLIM. Bo‘lmasa nimaga qamashdi uni?

XOTIN. U janjalning ichida bo‘lsa xam birovg‘a bir kaltak solmag‘on, qayta ajratmakchi bo‘lib kaltak yegan; o‘sha kuniyoq menga aytib edi…

MUALLIM. Bo‘lmasa boshqa bir ayb bilan qamalg‘ondir?

XOTIN. Ie, aylanay… Azimjon qimorboz bilan ana u Rustam aka necha martadan menga odam qo‘yishdi… “Bazmga kelsin” deyishdi… “Eriga ko‘p yer beraman, navbatdan tashqari suv berdiramiz”, deb aytdirishdi men unamadim… Xadeb odam ustiga odam kelib bezor qilg‘och, erimga aytib qo‘ydim… u borib Azimjon qimorboz bilan so‘kishib keldi. Shundan bir oy o‘tar-o‘tmas qamab qo‘yishdi…

SHAROFAT. (O‘zicha). Voy yashshamagurlar-ey!…

MUALLIM. Ha, gap bunday deng! Shuchdan beri hech qaerg‘a uchrab, ariza berib ko‘rdingizmi?

XOTIN. Rustam akaning buzuq niyatlarini hech kimga aytganim yo‘q. Erimda gunoh yo‘q, chiqarib yuboradir deb ariza yozdirib, ana u mirza yigitga – Zokirjonga berib edim, “erta keling”, “indin keling” deb 5-6 kun ovora qilg‘ondan keyin bir kun “Bir kecha bir joyda xilvat qilib gaplashaylik, undan keyin zringizni bir kun ichida chiqartirib yuboraman», dedi yashshamagur… Shundan keyin uning yoniga bormadim…

MUALLIM. (O‘zicha). Ey, Zokirjon, Zokirjon! O‘zini halok qildi bu yigit…

SHAROFAT. (O‘zicha). Voy yashshamagurlar-ey!…

MUALLIM. (Biroz o‘ylang‘och). Xo‘p, oyi, siz endi borabering. Men biroz o‘ylab sizga yo‘l-yo‘riq, ko‘rsataman. Bu ishingizni shunday qilib to‘g‘rilaymizki, eringiz ham tezda chiqib qoladi, eringizni nohaq kamattirg‘onlar ham adabini yeydi…

XOTIN. Xudo yorlaqosin, uka! Yana qachon kelay?

MUALLIM. Endi kelmang, Bu kelganingizni ham hech kim bilmasin. Sizning uyingizga Jo‘raboy borib turadi.

XOTIN. Jo‘raboy kim?

MUALLIM. Rustam akaning qoravuli..,

XOTIN. Voy unga bilintirib bo‘ladimi, qalay?

MUALLIM. Ishingiz bo‘lmasin. Eringizni qutqarib bersak bo‘ldimi?

XOTIN. (Yig‘lamsirab). Xudo umringizni uzoq, kilsin, uka! Oyday qayliq bersin! Orzu-havasingizni ko‘ring!

SHAROFAT. (O‘zicha). Bechora…

MUALLIM. Uyingiz qaerda?

XOTIN. Soy bo‘yida, «Nishonboyniki» deb so‘rasangiz hamma biladi.

MUALLIM. (Yozadi). Soy bo‘yida, Nishonboy). Xo‘p, oyi, bo‘ldi (xotin chiqadi).

Majlis: 7

Muallim, Sharofat

MUALLIM. Ancha besaramjon bo‘lib oldingiz-a?

SHAROFAT. Boshida men hayron bo‘lib edim: bu muallim afandining shunaqa yomon odatlari bormikan deb…

MUALLIM. Yo‘k, biz u to‘g‘rida juda xotirjammiz. Siz bilan qo‘shilmoqchi bo‘lg‘on odam, shu choqqacha sizni eplab olalmayman-u! Hozir unaqa narsalar ko‘ngulga sig‘maydi. Hozir qishloqning og‘zi kattalari, mushtumzo‘rlari, yaramas amaldorlari bilan bel bog‘lab kurashga tushdik. Yo yiqilmay, yo yiqitmay turib tinish yo‘q!

SHAROFAT. Siz iiqitib-yiqilg‘uncha men Azimjon qimorbozning toratiga suv quyaturg‘on bo‘lib qolaman…

MUALLIM. Yo‘q, bunday emas! U narsalarni xayolingizga ham keltirmang! Ular o‘zlari o‘zlariga handaq qazib yotishibdilar… Haligi xotinning arzidan nimalar chiqadi, bilasizmi? Ha-xo‘v!.. (Yo‘tal ovozi). Obbo, tag‘in kim keldi? (Boradi).

Majlms: 8

Muallim, Sharofat, O‘lmas aka

O‘LMAS. Assalomu aleykum, afandim!

MUALLIM. Vaalaykum assalom. Ha, O‘lmas aka, keling. Qani o‘tiring! (Ustoldan joy ko‘rsatadi),

O‘LMAS. (Ustolga zo‘rg‘a o‘tirib, duo qiladi). Domla, bevaqt kelganimga xafa bo‘lmang. Bir kichkina ish bilan kelib edim.

MUALLIM. Xo‘sh, ayting.

O‘LMAS. Yaqinda bir nevaracha ko‘rib edik. Anchadan beri shunga ot quyolmaymiz. Kampir bilan shu to‘g‘rida urishib qoldik.

MUALLIM. Ha, nimaga?

O‘LMAS. Kampir «Ilg‘oy» quyaman, deydi. Ilg‘oyday pishiq bo‘ladi, deydi. Men «Ilyos qo‘yaman», deyman. Ilyos payg‘ambarday uzun umr ko‘rsin, deyman. U ham o‘zicha ot topdi, menga maʼqul emas, men ham o‘zimcha topdim, unga maʼqul emas. Oxirida mana hozir ishdan keyin kampir bilan yana urishib qolib, sizning yoningizga chiqib keldim.

MUALLIM. Men nima deyman endi? Men ham hayron bo‘lib qoldim… Men qo‘yg‘on ot sizlarga mavqul bo‘larmikan.

O‘LMAS. O‘zimiz topg‘on otlarni bir eshiting, undan keyin siz ham o‘zingiznikini ayting.

MUALLIM. (Ko‘zi Sharofat tomonda). Xayr…

O‘LMAS. Meniki: Ilyos, Hizir, Umar, Horun, Aziz, Luqmon, Sulaymon, Haybar, Muslim… Abumuslimning nomi bo‘ladi-da. Sayyor, “Nasri Sayyor”niki… Balki Kitob… Ravshan… Boboyi Ravshanniki…

MUALLIM. (Kuladi). Xayr…

O‘LMAS. Endi kampirniki bo‘lsa, juda bo‘lmog‘ur. Aytmasam ham bo‘ladi.

MUALLIM. Yo‘q, unikini ham ayting.

O‘LMAS. Xayr, aytsam, aytay, u ham o‘ksub qolmasin: Ilg‘oy, Tosh, Metin, Bo‘ron, Yo‘lchi, To‘pti, Qamchi, Tesha, Bolg‘a, O‘roq, Uzoq, It, Mushuk, Balo-battar .. Ey, qo‘ying-ey, bo‘ldi! Endi siz, mana bu bolshovoylarg‘a yoqaturg‘on bir nom qo‘yib bera qoling, zamonamizning nomlaridan…

MUALLIM. Sizning aytganingiz ham emas, kampirning aytgani ham emas, qishoqqa eng munosib ism —Dehqonboy. Shuni qo‘ying.

O‘LMAS- Xayr… Men-ku, unayman-a, kampir unarmikan?

MUALLIM. Meni aytdi, deng!

O‘LMAS. Ishonmaydi!

MUALLIM. Sizga ishonmaydimi?

O‘LMAS. Mening kampirim juda ayjoyib: xonlarning qizig‘a o‘xshab torang qiladi! Mening gapimga sira ishonmaydi, qarang! Bir enlik xatga bitib bersangiz, otincha kelinim bor, o‘qib bersa, undan keyin ishonadi, Shunday qila qoling!

MUALLIM. Xo‘p, yozsam, yozib beray (turib yozib beradi).

O‘LMAS. Endi yaxshi bo‘ldi, Iloxi eson bo‘ling! Xayr endi!

MUALLIM. Xayr! (Biroz uzatib boradi),

Majlis: 9

Muallim, Sharofat

SHAROFAT. (Duvoldan boshini chiqaradi). Kim bu odam? Juda ezma chol ekan?

MUALLIM. (Yaqin boradi). Shugina narsani so‘rag‘ali chiqibdir, bechora… Ilyos ota degan chol. Tegirmonchining otasi.

SHAROFAT. Yoningizg‘a har narsani so‘rab chiqaverar ekanlar-da! Sizni ishingizdan qo‘yishmaydimi bular?

MUALLIM. Qanday qilayliq? Biz bular uchun ham zakunchi, ham aʼlam, ham mufti, … (Yana yo‘tal ovozi, yoshroq bir bola kirib keladi).

MUALLIM. (Boradi). Yana bittasi keldi.

SHAROFAT. Men qo‘rqib qoldim.

Majlis: 10

Muallim, Sharofat, Bola

BOLA. (Kirib). Afandim! Bir kasalimiz bor edi, holi og‘irlashib qoldi, bir ko‘rib qo‘ysangiz! Shuni so‘rab kel deb yuborib edilar.

MUALLIM. Yo‘q, uka, men kasalni bilmayman. Borib aytgil, bir ish qilib, shaharga olib tushib doktorga ko‘rsatinglar. Podsho xalq doktori bekorga ko‘radi, yaxshi dorilar beradi. Bor, uka, shunday degin.

BOLA. (Sekin). Otamlar sizning o‘zimgizni olib kel, deb edilar…

MUALLIM. Men kasalni bilmayman, uka. Doktor yaxshi…

BOLA. Doktor yiroq-da .. (Ketadi).

Majlis: 11

Muallim, Sharofat

MUALLIM. Endi munisi menga doktorlikni yuklamoqchi.-.

SHAROFAT. Men juda qo‘rqib qoldim.

MUALLIM. Nimaga?

SHAROFAT. Siz 6ilmaysiz. Buvimning kundoshining onasi juda yomon xotin. Boya Jo‘ra jinni biznikiga kelib, buvim kelguncha bog‘da men bilan gaplashib o‘tirib edi… Bir paranjilik xotin un tilanib keldi. Xudoyig‘a otag‘andir deb olib chiqib berdim, chiqib ketdi. Keyin, buvim kelgandan keyin bilsam, o‘sha kundoshning onasi ekan… Meni poylab kelgan ekan…

MUALLIM. Tanib ushlab olmabsiz-da!

SHAROFAT. Men ham bilmay qopibman. Buvim kelib aytdi. Juda yomon afsus yedim. Bilsam, mahkam ushlab olardim… Endi butun qishloqqa bo‘lmag‘ur gapparni yoyadi…

MUALLIM. Yoysa yoyabersin, qo‘rqmang! Yaqinda ularning ham oyog‘i osmondan keladi.

SHAROFAT. Bilmayman, siz nimaga ishonib muncha beparvoliq qilasiz? Azimjon qimorboz hazil odammi? Otam yosh bolami?

MUALLIM. Men hech narsaga inonmayman. Men yolg‘iz zamonga ishonaman. Zamon bizning tomonda! Qo‘rqmang! Zamondan kuchli narsa bo‘lmaydi dunyoda! Zamonxohlag‘anini qiladi. Yaxshi ko‘rganini ko‘klarga chiqaradi, yomon ko‘rganini yetti qavat yerlarga kirgazadi! Azimjon qimorboz, O‘lmas O‘lmas akalaringiz zamon oldida, albatta hazil va go‘dak odamlar…Zamon to‘xtovsiz aytib turadiki, Sharofatoylar xohlag‘onlarig‘a tegsin. Ota-onasi qarshi turmasin, qarshi turg‘onlarni ag‘daraman!… (Yaqinlashib boradi).

SHAROFAT. Yo‘q, qo‘ying! Azimjon qimorbozdan beruxsat menga hech kim tega o lmaydi!

MUALLIM. Nima? Nima? Azimjon qimorbozdan beruxsat hech kim tega olmaydi? X,ech kim? Shoshmang, shoshmang, bo‘lmasa! (Bir irg‘ib ko‘lidan ushlaydi, osilib turib o‘pmakchi bo‘ladi. Endi o‘pay deganda naridan ovoz chiqadi. Jo‘ra orqadan kelib-poylab turgan xotin bilan yigigni yelkalaridan ushlab sudrab kiradi).

SHAROFAT. Voy, nima balo bo‘ldi? Bular kimlar? (Berkinadi).

Majlis: 12

Muallim, Sharofag, Jo‘ra, Abdijalil, Jahonbu

JO‘RA. Afandim, mana bular sizni boyadan beri poylab o‘tirg‘on edilar. Ko‘rmay qolibsiz.

MUALLIM. Kimlar bular?

JO‘RA. Bu kishi Rahima xolaning kundoshlari!

SHAROFAT. (Boshini ko‘taradi). Voy, Jahon! Jahon! Jahon g‘ar! Jahon lo‘li!

JAHONBU. Men hech kim bilan xilvatda o‘ynashganim yo‘q, qizim…

MUALLIM. Xola, og‘zingizga qarab gapiring. Ishongan tog‘ingiz Rustam akami? Undan qo‘rqaturg‘on kishi yo‘q! Qizim yurtning kattasida deb dunyoni kuydirasizmi? Nima ko‘rdingiz? Nima?

JAHONBU. Hech narsa ko‘rmadim, bolam… Hech narsa ko‘rmadik… To‘g‘ri ekansiz.,, Birovlar bilan yomon muomilada bo‘lmaysiz ekan…

MUALLIM. Kesatib gapirmang, xola. Bu pichinglaringizni ko‘taraturg‘on kishiga, Rustam akadan qo‘rqaturg‘on hezlarga qiling. Mening Sharofat bilan gaplashganimni taʼna qilasizmi? Unga sizning nima huquqingiz bor? U meni sevadi, men uni! O‘rtaga tushganlar bekor yanchilib qoladilar… U mening xotinim, bari bir uni mendan hech kim tortib ololmaydi…

JAHONBU. Xo‘p gapga usta ekansiz, yaxshi yigit… Birovning pardadagi qizi bilan siz o‘ynaysiz, isnodi otasig‘a tegadi…

SHAROFAT. Og‘zingga qarab gapir, dalli! Kim o‘ynashibdir? Gaplashish bo‘lsa, gaplashdim, undan tonmayman! O‘ynashqanim yo‘q!

JAHONBU. O‘ynashish bundan ortiq bo‘ladimi? Yarim kechada bir bo‘ydoq yigit bilan xilvat qilib gaplashsang, o‘pishsang… Seni qarab tur, otangg‘a aytib, nimalar qildirar ekanman!

MUALLIM. Shoshmayroq qildirasiz! Bu yoqdag‘ilar cho‘p emas, odam! O‘zingizga o‘zingiz qilasiz! (Yaqin kelib). Kechasi yarim kechada beruxsat birovlarning bog‘iga tushib, o‘g‘riday poylab yurganlaringizni qonun bo‘yicha nima qiladi, bilasizmi?

ABDIJALIL. Konunni siz bilasiz-da, afandim, biz qaydan bilaylik.

MULLIM. Bu ishingiz uchun sizni turmaga tiqadilar, bilsangiz?

JAHONBU. Bizga Rustam akadan boshqa hech kim tega olmaydi. Yurtning kattasi Rustam aka bo‘laturg‘on bo‘lsa, o‘shandan boshqa hech kim hech narsa qilolmaydi.

MUALLIM. Shoshmang bo‘lmasa! Jo‘ra, sen bularni hozir olib borib qamaysan. U tarafini erta bilan o‘zim borib to‘g‘rilayman.

JAHONBU. Qamoqqa buyurib, nima, siz amaldormidingiz?

JO‘RA. Men hayronman, afandim… Rustam akam…

MUALLIM. Rustam akang bu yerga sig‘maydi. Men ijroqo‘mning rayosat aʼzosiman. Qamaysanmi-yo‘qmi?

JO‘RA. Men endi…

MUALLIM. Hozir borib menga maktab bolalarimdan Rafiq, Shukur, G‘ani, Nematjonlarni so‘rab kel! Bor tez! Yo menga ham unamaysanmi?

JO‘RA. Mayli, xo‘p… (Keta boshlaydi).

MUALLIM. Shoshma! (Qo‘lig‘a toppanchasini oladi) Sharofat, siz ham bu yoqqa tushing. Jo‘ra sizni uyingizga qo‘yib, undan keyin u yoqqa 6oradi. Tushing. Borib bog‘dan o‘zingiz yolg‘iz qaytmaysiz. Jo‘ra, bor, ulashib qo‘y! (Jo‘ra borib, Sharofagni tushiradi. U indamasdyan bo‘ynini bukib, ro‘molini to‘sib sekin bosib o‘tadi. Jahonbuning qarshisig‘a kelgach, ikkalasi bir-birlariga g‘azabli qarashib oladilar).

JO‘RA. Biz ketdik, aytgancha, haligi gaplarim yana qoldimi? Qachon gaplashamiz!

MUALLIM. Bolalarni olib kel, mana bularni bir joyg‘a joylab qo‘yib erta bilangacha gaplashaberamiz.

JO‘RA. Xo‘p…

MUALLIM. O‘sha bolalarni olib kelguncha men shunday o‘tiraman! Bildingmi? Qamashqa sn yaramasang, ular yaraydi!… (Ularning ro‘parasida topponchasini ushalab o‘tiradi. Yigitchaning rangi oppoq oqarib, Jahonbu ham qo‘rqqan, indamasdan qatib o‘tiradi). Rustam aka qo‘li bilan o‘ziga choh qaziydi, siz ahmoqlar bo‘lsa, uni choh qazishdan to‘xtatish o‘rnig‘a yonig‘a kirib, birga qazishasiz! Tezroq chohqa tiqkuncha o‘lib bo‘lasiz! Shoshmang, chohqa ham tushur, ko‘nglingiz ham tinar!..

(Parda tushadi)$kitap$, 2560) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zamona-xotini', 'uz', 1, $kitap$Ikkinchi parda$kitap$, $kitap$(Ikki ko‘rinishda)

ARALASHUVCHILAR;

SHAROFAT.

QUMRI, Sharofatning o‘rtog‘i.

RUSTAM aka

JO‘RA.

JAHONBU – PARANJILI XOTIN. RAHIMA XOLA.

QUNI-QUSHNILAR ( xotinlar, qizlar, bolalar).

RUSTAM aka.

BIR YOSH IIGIT.

SHAROFAT.

ZOKIRJON.

JO‘RA.

QISHLOTS YIGITLARI: Rahmat, Tursunali, Sodiq, Yunus, O‘ktam, Bo‘ta, bir yosh, ikki va boshqalar.

IKKINCHI PARDA

BIRINCHI KURINISH

YANA BIR DUSHMAN ORTDI

Rustam akaning hovlisi. Chapda ayvon, ayvondan ichkariga bir eshik va bir teraza ochiladi. Ayvon oldida bir-ikki tup daraxt. O‘ngda supacha, o‘ra, duvol.

Majlis: 1

SHAROFAT, SO‘NGRA QUMRI

SHAROFAT. (Supada ayvong‘a qarab o‘tirg‘on, kashta tikadi. Kashtani qo‘yib orqasig‘a kayrilib gapiradi). Qumrixon! Hay, jonimni qoqay! Bu yoqqa tushing. Birpas gaplashib olayliq. Juda siqilib ketdim…

QUMRI. (Tovushi). Bir chiroylik qo‘shiq aytib, guldak kashta tikib o‘tirg‘oi kepinchak qiz ham siqilar emishmi? Siqilish – bizga chiqqan, aylanay: o‘gay ona o‘lgur bir nafas tinch qo‘ymaydi. Endi shu topda tez “Ko‘k terib o‘tasan, chuchvara qilamiz”, deydi. Shuning uchuy talag‘a o‘tayotirman.

SHAROFAT. Men ham sizga o‘sha to‘grilarda hasrat qilmoqchi edim-da.

QUMRI. (Tovushi). Qo‘ying, aylanay, hasratga sira tobim yo‘q.

SHAROFAT. Qumrixon! Gapimni yerga tashlamang, aylanay. Bir nafasgina o‘tirib chiqasiz. Talag‘a o‘tmakchi bo‘lsangiz, ana u darcha tarafdan o‘taberasiz, Tushing, bo‘yidan! Huv, aylanaqolay…

QUMRI. (Tovushi). Sharofatxon-ey, qo‘ymaysiz shekillik, Ana u o‘gay o‘lgurimga nima deyman endi.

SHAROFAT. Gunohizni o‘zim tilab olarman. Tushing, jon o‘rtoq!

QUMRI. Qanday tushaman, bu duvolingizdan, Biror yerim mayib bo‘lib qolmasin teg‘in: er olmay qo‘yadi…

SHAROFAT. Ie… Nariroqdan, tandurning ustidan tushing, aylanay. Bora qoling, ha… (O‘zicha). Odam hammasi bir jil bo‘labermas ekan-da. Bu qizning boshida ham tog’-tog‘ g‘am bor, hech parvo qilmaydi. Kupgani kulgan, o‘ynag‘ani o‘ynag‘an!..

QUMRI. (Ko‘lida qoshiqdon savat, ichida bir pichoq, qo‘shiq aytib chiqib ketadi).

Ko‘kkina kaptar bo‘lib

Uchsam qanotimni suzib.

Tog‘u toshlarda yo‘qolsam

Ro‘zg‘orimni buzib…

(So‘z). Ha, oyim qiz qalaysiz?

Yuragim choydishmidi,

Choyni solib qaynatdilar

Avji uyquda edim

G‘amni solib uyg‘otdilar

(So‘z), – deb o‘tiribsizmi? Aylanib ketay sizdan (O‘tiradi, biroz jim).

SHAROFAT. Xuddi mening ko‘nglimdagi gaplarni topib aytdingiz. Shunday kulfatlar tushayotibdirki, yurak-bag‘rim laxta-laxta qon bo‘lib ketgan edi.

QUMRI. Onangiz o‘gay emas-ku? Shukr qiling!

SHAROFAT. O‘gay ona har qancha yomonliq qilsa, bitta o‘zingizga qiladi. Yolgiz boshingiz bo‘lg‘ondan keyin tortib ketaberasiz. Kuchdoshning ishi qursin, kundoshning!

QUMRI. Erga tegmay turib nimaga kundoshdan gapirasiz?

SHAROFAT. Onamning kundoshini aytaman: bir kun tinch qo‘ymaydi, kavlab yotqon… qavlab yotqon… Onam ikkalamiz nax o‘lib bo‘ldik. Bir kun Jo‘ra jinni bilan o‘girganimda bo‘lg‘on gaplarni-ku eshitib edingiz, undan keyich Adhamjonni aytgali maktabxonag‘a o‘tsam, Jahonning katta o‘g‘li Abdijalil paylab turibdi. Muallim afandi bilan qolib, tutib oldi. O‘shandan beri otam “muallimni haydayman” deb yurgan emish. Shunday qilib, ham ona dardi, ham o‘z darding, ham birovlarning dardini tortasan kishi…

QUMRI. A… O‘sha muvollim afandingiz ham g‘alati kishi ekan… O‘sha yashshamag‘urlarni o‘chashtirib nima qiladi? Onangiz rozi bo‘lg‘ondan keyin sekin kishi bilmas bitishib, naroroq go‘rga borib nikoh o‘qitib olmaydimi? Kim aytadi uni “zakun” biladi, deb. Bo‘shashmay qolsin! U “zakun” topib bo‘lg‘uncha, ana u Azimjon qimorboz otangiz bilan bitishib, so‘zini olib ketadi…

SHAROFAT. Bu turg‘on gap. Men ham shuni yo‘lab kuyaman-da! Ota degan onadan kuchli emasmi? U muallim o‘lgur munday bir g‘am yesa-chi? Yo‘q, yo‘q, yo‘q! Bahuzur dehqonlarning arizalarini eshitib yuribdir… (Jim), Voy, Qumrixon, o‘sha beparvoga bermasa bermasin, mayli, Azimjon qimorbozning haligi katta to‘ng‘izig‘a ikki xotin ustiga beraman deganiga chiday olmayman…

QUMRI. U o‘lgur po‘rdok, ham ichki xotin ustiga tag‘in olmasa nima edi, Yer yutgur!

SHAROFAT. Ikki xotindan bola yo‘q emish…

QUMRI. Ikkitasidan bo‘lmag‘om bola, sizdan bo‘lar emishmi, aylanay? O‘zidan ko‘rsin, yashshamagur! Ayb o‘zida…

SHAROFAT. Unaqa deb bo‘ladimi, qalay? Hamma ayb xotinda!.. Ayb erkakda desangiz kim ishonadi, aylanay?

QUMRI. (Hazin, sekin), O‘zim…

SHAROFAT. (Xazin, sekin). Siz yolg‘izsiz…

QUMRI. (Hazin, sekin). Biz hammamiz yolg‘iz… (Biroz jim).

SHAROFAT. (Sekin ming‘iydi, kashta tika boshlaydi).

Bog‘boning o‘lmasin,

Boqg‘an maningdek bo‘lmasin,

Talada qo‘y haydagan

Cho‘pon manday bo‘lmasin…

QUMRI. (Hazin). Hali sizning hech gapdan xabaringiz yo‘q…

SHAROFAT. (Darrov kashtani tashlaydi, tusi jiddiylashadi).

QUMRI. Men ham kundosh ustiga ketib yotibman…

SHAROFAT. (Ko‘rqqan). Gapirmang?! (Tikiladi).

QUMRI. Sizniki hali, ehtimol… Sizning hali picha umidingiz bor… Meniki bo‘lib qoyag‘on…

SHAROFAT. (Yana o‘shanday). Qanday!? (Tikiladi).

QUMRI. (Xazin). O‘gay o‘zi aytdi… O‘shaning qarindoshi… Elliklarg‘a 6orib qolg‘on… Uning bitta xotini bor ekan, uch oydan beri kasal yotqon emish… Ko‘li uputi yo‘q, deydi…

SHAROFAT. Voy yer yutsin, dori-darmonni qilsa, bo‘lmas ekanmi? Xotin kasal bo‘lsa, er uylana bersin emishmi?

QUMRI. Dori-darmon qayoqda: uch oydan beri o‘zi bir martagina ahvolini so‘ramabdir. “Kasalga tobim yo‘q”, deydimish…

SHAROFAT. Voy o‘la kolsin!

KUMRI. O‘sha xotinning bir qarindoshi kelib qarab yotqon emish… O‘zi tag‘in uch marta haj qilg‘on emish… Shunga otam o‘lgur ham unab o‘tiribdir… O‘gay o‘lgur indamasdan bordi-keldisini qilayotibdi…

SHAROFAT. Men sizga hasrat aytmay o‘lay…

QUMRI. Men qiynalib yurib-yurib oxiri o‘zimni ko‘ndirdim. Mayli, peshonamg‘a yozilg‘onini ko‘raman. Hech qaerda umidim bo‘lmag‘ondan keyin kuyub nima qildim?.. Sizning oz bo‘lsa ham umidingiz bor… (Endi bir oz hazil aralash g‘ayrat bilan). O‘sha muvallim afandingizga to‘g‘ri borib ayting, sizni olib qochsin! Tezraq olib qochib,o‘g‘irliqcha nikoh qildirsin. Otangiz ham, Jahonbu ham, Azimjon go‘shna ham, To‘xtasin bo‘rdoq ham bormoqlarini tishlab qolishaberadi… Men ham hech nima demasdan o‘sha hoji o‘lgurga tegaman, to‘yg‘acha ana u bechora kundoshim ham o‘lib ketdi… U bechora bevafo erdanu yomon dunyodan qutilar, men bo‘lsam, kundoshdan qutilib qolarman…undan keyin, xudo bersa, nasibga yarasha, orzu-havasini ham ko‘rib qolurman. Tug‘masam, tez qarimasman, aylanay. Hoji o‘zi bezurriyot narsa ekan, xudoga shukr…

SHAROFAT. (Biroz yuzi ochiladi). To‘rt og‘iz gap bilan ko‘nglimni ancha ko‘tardingiz, aylanay… Qanaqa? narsasiz?.. (Kuchoqlab oladi, peshonasidan o‘ladi).

KUMRI. Ishqilib, siz fursatni o‘tkazmang… Muvallim afandingizni xilvat qilib xo‘p gapiring,

SHAROFAT. Tunov kuni Adhamjonni izlab borganimda juda qulay kelib edi, xo‘p gapirdim. Quloq solmasa qandoq qilay? Men bog‘dan kelsam, u tog‘dan tushadi, aylanay Bizni tuzuk-kuruq gaplashgali ham qo‘ymadilar: dam u keladi, dam bu keladi. Biri ariza desa, biri xat deydi, biri dori deydi, boshlarimni gangitib ketdi…

QUMRI. O‘zi amaldor emas-ku, muncha? Bizning qishloq odamlari ham bekorchini topsalar, uyalab oladilar…

SHAROFAT. Bitta chol “O‘g‘limg‘a ot ko‘yib berasan», deb kelibdir…

QUMRI. Yonidan yel o‘tmagan-da… Vaqti yo‘q deb qo‘yib bersangiz, qiyomatgacha keta beradi… Qattig‘roq ayting, “tezroq ilojini qilmasang, mayli, o‘sha Azimjon po‘rdoqqa tegaman”, deng. Qarab o‘tirasizmi? Qo‘ymang, aylanay, unating… Mahkam etagiga yopishing! “Zakunchi bo‘lmay o‘l” deng, “Meni deng, borib deng To‘xtasin bordonning qo‘ynidan ajratib kelasizmi?” deng. Uyatmang, bitta-yarimta o‘pish ham berib qo‘ying… Bo‘nak olib tursin… Mazasiga tushunadi…

SHAROFAT. (O‘ylab). O‘laqoling… O‘zingiz o‘ptiring!

QUMRI. Men sizning o‘rningizda bo‘lsam, allaqachonlar tegib olardim. Bo‘nak bersangiz, qarzdor qilsangiz… (Qattik cho‘zib). Aylanuy!.. (Quchoqlab o‘padi). O‘rguluy… (Eshikdan Rustam aka kirib keladi).

Majlis: 2

Sharofat, Qumrm, Rustam aka

RUSTAM AKA. (Qovog‘i soliq, “qoaog‘idan qor yog‘adi”, qo‘pol, to‘ng ovoz, kalta-kulta, uzuk, jumlalar, so‘zlar, yolg‘iz savoldan iborat). Sharofat!

QUMRI (Aylanib). Voy! Otangiz kelib qoldi, aylanay, men endi chiqay.

SHAROFAT. (Qo‘rquv aralash, lekin ochiq yuz bilan muloyim va tez harakat qilib). Keling, ota! (Qumriga). Shoshmay turing, o‘zim darchagacha birga olib chiqib qo‘yaman (Qumri daraxt orqasiga berkinadi).

RUSTAM AKA. 0nang qani, onang?

SHAROFAT. O‘tiring, ota!

RUSTAM AKA. Onang qani, deyman, senga?..

SHAROFAT. Erta bilan “ishga” deb ketgandan beri kelgani yo‘q. Bilmadim… O‘tiring, ota, choy-poy damlay (Yura boshlaydi).

RUSTAM AKA. U machag‘aringni erta bilandan beri istayman, yo‘q! Qaysi go‘rlarda vag‘za aytib yurar ekan?..

SHAROFAT. Ota… Jindak o‘tiring, choy damlay, kelib qolar…

RUSTAM AKA. Choying boshingni yesin!,. Sening menday otang yo‘q, mening senday qizim yo‘q! (Chiqa boshlaydi. Og‘ir, o‘ychan bir-ikki qadam bosqoch, qaytadi). Hoy, senga aytaman! Azimjon boyning o‘g‘liga tegmayman deya ko‘rma! Shular-bular degunday bo‘lsang, yerlarning tagiga kirgizib yuboraman! Zokirjon sendan so‘raydi – “Kimni xohlaysan?”, deydi, o‘shanda “Azimjon akaning o‘g‘li To‘xtasinni!” deysan! Eshitdingmi? Bo‘lmasa ko‘zingning oldida onangni so‘yib tashlayman! Undan keyin o‘zingni To‘xtasin boyvachchaga emas, Jo‘ra bangiga beraman! Allaqanday muvollimlar bilan duvol oshib gapdashaturg‘on qiz bangilarga yarashadi, bangilarga!.. Bildingmi?.. Ha!.. (Sharofat rangi o‘chib qotib qoladi. Rustam aka boyog‘iday bosib chiqadi. So‘ngra Sharofat sekin, bo‘shashib o‘tirib qoladi).

Majlis: 3

Sharofat, Qumri

QUMRI. (Chiqib kelib Sharofatni yo‘laydi). Sharofatxon, xoy Sharofatxon! Ko‘zingizni oching, aylanay! Xafa bo‘lmang, ota degan shunchalik qiladi, Sharofatxon! Sharofatxon! Sharofatxon, deyman! Voy o‘laqolay (Yugurib borib suv olib keladi). Sharofatxon, suv iching, aylanay! (Ichiradi). Ko‘zingizni oching (Sharofatxon suvdan biroz ichgach, ko‘zini ochadi). Odamni mnaqa qo‘rqitmang, jonim qoqay…

SHAROFAT. (Zaif). Onam kelmadimi? (U yoq-bu yoqqa qaraydi).

QUMRI. Yo‘q, endi kelib qolar. Turing, aylanay, boyog‘iday qo‘shig‘ingizni aytib, kashtangizni tikib o‘tirabering. Ota degan shunchalik qiladi-da. Siz “xo‘p, ota” deng-da, bilib ishingizni qiling. Bir ish qilib alvatta-alvatta tezlik bilan haligi “zakunchi”ni ko‘ring mahkam etagiga soling, tezlik bilan sizni olib ketsin.

SHAROFAT. Endi bu safar chinakamiga gaplasholshamu ishni bir yoqlik qilaman… Bo‘lmasa sho‘rim quriyturg‘ong‘a o‘xshaydi. Otam gapni tamom qilib qo‘ydi…

QUMRI. Shunday qiling. aylanay. Men endi ko‘k tergali chiqay. Tag‘in o‘gay o‘lgurim qo‘g‘irib qolmasin…

SHAROFAT. (O‘rnidan turadi). Yuring bo‘lmasa, darchagacha uzatib kelay.

QUMRI. (Keskin). Qo‘ying, Sharofatxon, ovora 6o‘lmang!

SHAROFAT. Yo‘q, darchani zanjirlagach kelaman (Chiqadilar. Orqadan Qumrining “Pishiq bo‘ling, puxta bo‘ling! Ana u bo‘shang muvollimingizni to‘g‘rilang!” degan ovozlori keladi. Sahna biroz bo‘sh qolg‘och, bo‘shashib Jo‘ra kirib keladi. Ko‘zi kir bir chorsi bilan bog‘lang‘on. Jo‘ra hafaliq bilan turadi. Baьzida bog‘long‘on ko‘zining tegrasini chimirib, baьzan ko‘li bilan ushlab, silab-siypab og‘rig‘onini bildirib turadi. Kelib indamasdan supag‘a o‘tiradi va boshini quyi soladi. U yoqdan hazin, ming‘illab, ko‘shiqsiz Sharofat keladi).

Majlis: 4

Sharofat, Jo‘ra

SHAROFAT. (Kulimsirab). Kel, Jo‘ra, senmisan? Hushxabarni eshitib darrov yetib kelibsan-da? (Jo‘ra mim), Nimaga indamaysan? Voy, ko‘zingni ham, bog‘lab olibsanmi? Nima bo‘ldi?

JO‘RA. (Hazin). Nima bo‘lardi? Otangiz…

SHAROFAT. Ha, otam o‘lsin! Tag‘in nima qildi?

JO‘RA. Bir joyda bazmda edik. Otangiz mastlik bilan betimga aroq to‘la piyolani irg‘itdi: ham piyola zaho qildi, ham “spirt” degan dori…

SHAROFAT. Voy, bazmlari boshini yesin otamning, yomon zarar qildimi?

JO‘RA. Ha, albatta, bir ko‘zdan ajraldim-da endi.

SHAROFAT. Shu topdag‘ina otam kirib onamni so‘radi. “Hozir kelib qolar, o‘tiring, choy iching” desam, menga ham bo‘lmag‘on gaplarni aytdi. Ranglarim oppoq paxtaday oqarib, yerga o‘tirib qolib edim, ana u Qumrixon degan qiz yo‘lab-netib zo‘rg‘a tikladi. Feʼli o‘chsin, ilohim!

JO‘RA. Ming qilsa ham sizning otangiz, sizga og‘ir kelar. Shunday bo‘lsa ham, gapning rostini aytganda, otangizni bir urib o‘ldirib qo‘yg‘ol kishi savobga qoladi…

SHAROFAT. U gaping ham ros. (Kulimsirab). Nimalar deydi degin? “Zokirjon kimga tegishni xohlaysan, deb so‘raydi. O‘shanda Azimjon akaning o‘g‘li To‘xtasin degin”, dedi. “Bo‘lmasa,—dedi, onangni o‘ldirib, o‘zingni Jo‘ra jinniga beraman”, dedi… Shuni senga suyunchilamoqchi edim.

JO‘RA. Hali ham berib yotirlar-ku! Mana, boshlab birinchi ko‘zimga tegdi… (Jim). O‘zingiz ham xafa bo‘lib o‘tirg‘on ekansiz, undan xabarim yo‘q, men ham sovuq xabar topib kelibman.

SHAROFAT. Voy, Jo‘ra aka-ey, tag‘in nima balo bo‘ldi? Onam ham shu vaqtgacha kelmaydi…

JO‘RA. Onaning tezroq kelsa, yaxshi bo‘lar edi, unga aytib qo‘yib ketar edim. Bir joyg‘a boraturg‘onman.

SHAROFAT. Tag‘in qanday qazo boshimga tikildi ekan? Menga aytmaysanmi?

JO‘RA. Nega aytmayin, aytaman (Biroz jim). Yana bitta dushman orttirdi. Lekin katta dushman…

SHAROFAT. Voy, men tug‘ilmay o‘lay, onam hukumat ishiga aralashmay o‘lsin! Nima balo hamma bizga dushman bo‘lib qoldi, munisi kim ekan tag‘in?

JO‘RA. Zokirjon.

SHAROFAT. Voy o‘lay! Zokirjon? Haligi otam aytgan Zokirjonmi? U o‘lgur muvallim afandi bilan jon-jon do‘st emasmidi?..

JO‘RA. (Biroz kulibroq), O‘zingizning muvollim afandingiz… Ha, uning bilan Jo‘ra qalin edi-yu, narigilar qo‘yishmadi-da, yo‘ldan urishdi…

SHAROFAT. Kimlar? Azimjon gushnalarmi?

JO‘RA. Ha, o‘shalar. Boshida otangiz. Yaqinda otangiz, Azimjon gushna, uning qamma itvachchalari – Zokirjonni olishib ovg‘a chiqishdi. Shundan beri Zokirjonning gaplari boshqacha bo‘lib qoldi. Azimjon akaga “Muallimni tezda haydataman, qizni albatta sizga kelin qilib olib beraman”, debdir. Hozir otangizga yo‘l-yo‘riq ko‘rsatib, ishga solib yotibdir. Oningizni “Qo‘shchi”dan haydatish to‘g‘risida ham allanima balolarni ko‘zib yuribdi.

SHAROFAT. Endi umidlar uzildi, desang-chi. Muvallim afandi yolg‘iz qolibdir-da?

JO‘RA. Zokirjon yomon dushman, burun necha yil mingboshiga mirzalik qilgan. U “yo‘l-yo‘riq”ni yaxshi biladi. Bir ishga kirishsa, qo‘ymaydi. Erta-indin muvollimni haydaydilar, qo‘ymaydilar (Ikkovi ham jim)

SHAROFAT. Jo‘ra aka! (Qo‘lini yelkasiga tashlaydi]. Jo‘ra aka… Nima deyman endi… Bir gapim bor edi… Yuq, qo‘ying… Bo‘lmayturg‘onga o‘xshaydi.

JO‘RA. Gapiring, gaperabering, meni bilasiz. Men siz uchun, onangiz uchun jonimni ham ayamayman. Undan keyin muvollim afandi “O‘zingni o‘tqa tashla” desa ham, tashlay beraman.

SHAROFAT. Qanday qilib aytaman… Nima deyman… (Biroz jim). Haligi, nima… Muvallim afandiga ayting, meni olib qochsin, shaharga tushib o‘g‘irliqcha nikoh o‘qitib olayliq. Ammo keyin bu gapni onam ham bilmasin…

JO‘RA. Onangiz ham g‘alati xotin, unga bu gapni aytib bo‘lmaydi.

SHAROFAT. U bilsza unamay qo‘yadi.

JO‘RA. Lekin muvallim afandiga bu maslahatni maʼqul qilib bo‘larmikan? U onangiz bilan bir yo‘lda. Ular ochiqdan-ochiq olishib borib, otangnzni hukumatdan yiqitmoqchi bo‘ladilar. Ikkalasi ham o‘lgudak o‘jar: lekin o‘zlari ham tek yotqonlari yo‘k… Ish bo‘layotibdir.

SHAROFAT. Ie, ular Azimjon go‘shna bilan o‘ynashadilarmi? Butun qishloq undan qo‘rqadi. Tag‘in ular tarafda hukumatning kattasi bo‘lg‘on otam o‘lgur bor. Qo‘ying, Jo‘ra aka, unday deb meni badtar ezmang. Siz gapirsangiz muvallimni ko‘ndira olasiz. Yana bir aytib ko‘ring, jon aka…

JO‘RA. Xo‘p, unga o‘zingizdan boshqa odam taʼsir qilolmaydi. Bu to‘g‘rida o‘zingiz gaplashsangiz, bir ish chiqadi. Dadil bo‘ling, qattiq gapiring.

SHAROFAT. (Biroz jim qolib o‘tirg‘och, og‘ir) Tevara-atrofim shundoqqina Jahonbuning oyoqlari bilan to‘la, qanday qilib ko‘rishamizu gaplashamiz.

JO‘RA (Kulib, tez). Uni yo‘lini men topqanman. Siz unasangiz bo‘ldi… Lekin qo‘rqmang… Mundan, albatta bir ish chiqadi. Bu maslahatga muvollimni ham ko‘ndiramiz.

SHAROFAT. (O‘ychan). Boshqa chorasi yo‘q bo‘lsa, na chora. Unga ham unayman-da. (Jo‘ra og‘ir). Ayting,

JO‘RA. Bitta qalpoq, bir juft yaxshi etik, bir qator forma-kiyim, bitta ko‘zoynak, bir quti “popirus” olib kelamai. Kiyimlarni kiyasiz, ko‘zoynakni taqasiz, popirusni tutatasiz-da, xuptondan keyin ijroqum oldig‘a chiqib, tong otguncha muvallim bilan gaplashasiz, hech kim tanimaydi, hech kim bilmaydi…

SHAROFAT. (Kuladi). Voy o‘laqolay! Bo‘larmidi?

JURA. Bo‘ladi. Dadil bo‘ling. Bo‘shashsangiz Azimjon akaga kelin bo‘lishga ko‘ngan bo‘lasiz. O‘ylab o‘tirmay xo‘p deng. Shu kechaning o‘zidayoq ishni to‘g‘rilaymiz. Men hozir usti-bosh keltirgali, undan keyin muvollim bilan gaplashgali ketaman! (Sharofat jim). Bo‘ling tezroq.

SHAROFAT. (O‘yda). Onamdan qanday so‘rayman?

JO‘RA. (Kuladi), Onasini aldayolmag‘on qiz qiz emas! Nima ko‘p, qo‘ni-qo‘shni ko‘p. Nima ko‘p, o‘rtoq ko‘p… Bo‘ling tezroq, kech kirdi.

SHAROFAT. (Jilmayadi). Xo‘p… (Yana birdan). Voy, qanday bo‘ladi?

JO‘RA. (Irg‘ib o‘rnidan turadi-da keta boshlaydi). Juda yaxshi bo‘ldi-da!!! Damingizni chiqarmang!.. (Ketadi. Sharofat yarim tiz cho‘kkan, kulimsirab, jilmayib bir nuqtaga tikilib qoladi. Birozdan so‘ng yana yugurib Jo‘ra kiradi).

SHAROFAT. (Cho‘chib ketib). Ha, yana nima?

JO‘RA. U… tunov kuni un tilagan xotin yana shu yoqqa qarab kelayotibdi. U onangizning kundoshi ekan-ku. O‘tgan safar ham yomon qasd bilan kelgan ekan-ku!

SHAROFAT. Ha, ha. Irim ko‘mgani kirgan ekan. Yana o‘shanga kelayotgandir. Voy, yashshamagur-ey1

JO‘RA. Bo‘lmasa o‘tgan safar qilolmay qolg‘on ekan. Shoshmang, bu safar tutamizu qiziq qilamiz. Darrov o‘zingiz ham berkining, men ham berkinaman. Tez boring, siz uyga kirib turing. Chaqirsa ovoz bermang. Men shu yerga berkinaman. Irim ko‘mayotganda chiqib tutasiz, chaqirasiz, men ham boraman (Sharofat turib uyga kiradi, bu supaning orqasiga berkinadi).

JAHONBU. (Xuddi o‘tgan safargi qiyofag bilan kiradi. To‘g‘ri ayvon oldig‘a kelib o‘tiradi. Uni bor ro‘molchasini yoyadi. Jim, indamay o‘tirib ancha kutadi. So‘ngra uyoq- buyoqka qaraydi. Jahlli tovushi bilan). Hech kim yo‘q? Hoy, uy egalari! Xayr tilab keldik: xudoyi oshig‘a un tilab keldik! (Jim). Hech kim bormi? (Qattiqroq). Hoy, yaxshilar! Aynalaylar! (Jim). Hech kim yo‘qqa o‘xshaydi. Ko‘ni-qo‘shninikiga iqib ketishdimi ekan? Ye uyda uxshalib yotibdilarmi? (Qattiq). Hoy, uy egalari bormi? (O‘rnidan turib uyoq-buyoqni qaraydi. Bynini cho‘zib uyga qaraydi). Yo‘q, hech kim yo‘q. Bu safar mehnatim bekor ketmayturg‘onga o‘xshaydi. Yo bemolol! (Yonidan pichoq olib yerni qavlay boshlaydi. Bir qo‘lida bir tumorcha). Ilohim, yostig‘i qurib ketsin bu kofirlarning!.. (Sharofat sekin poylab chiqadi-da birdan tashlanib mahkam tumorli qo‘lidan ushlaydi. Pichog‘i bir qo‘lidan tushib ketadi).

SHAROFAT. (Baqiradi). Tutdim! Tutdim! Dushmanni tutdim, dod, kelaberinglar!

JO‘RA. Ha, nima gap, nima gap? (Yugurib keladi. Jo‘ra pichoq bilan tumorni olg‘och, Sharofat xotinning paranjisini ko‘tarib yuboradi Jahonbu rangi o‘chgan, qaltiraydi. Hech narsa deyolmaydi. Shovqinni eshitib qo‘ni-qo‘shni chiqadi).

OVOZLAR. Voy, nima gap?

« – Nima bo‘ldi? « – Voy, Jahonbu-ku! « – Voy, nima qildinglar> JO‘RA. Bu xotin Jahonbu, Rustam akaning xotinlari. Kundoshnikiga yomon irim ko‘mgali kelgan ekan. Qo‘lga tushdi!

SHAROFAT. Ilohim, iriming o‘zingga qaytsin!

OVOZLAR. Voy tavba!

« – Uyat emasmi? « – O‘lgani yaxshi! OVOZLAR. Irim boshingni yesin!

« – Shuncha qilg‘onlari yetmag‘on ekanmi? « – Tavba! « – Qaltirashini! « – Rangi ham o‘chib ketibdi. « – Ajab bo‘lsin! JO‘RA. Bas endi, xolalar. Muni eson-omon uyiga jo‘nataylik!

OVOZLAR. Muni hukumatga tutib beringlar!

« – Muni qozixonaga olib boringlar! « – Rahima xola o‘zi beradi adabini! « – Bechora Rahima xola nimalarni ko‘rmadi! « – Hoy, sen o‘zing hukumatning «menisasi», qamab qo‘ysang bo‘lmaydimi? « – Yo‘q, amaldorning suygulik qaynonasini qamab bo‘ladimi, qalay? – « – Amaldor, fuqoro — hammasi bir! Bu hukumat unaqa qilib ajrat- maydi!

JO‘RA. Xolalar! Zakundan tashqari ish qilib bo‘lmaydi. Biz “menisa” bo‘lsak ham zakun bo‘yicha qamay olmaymiz. Muni qamayturg‘on Rustam akamning o‘zlari!

OVOZLAR. Voy sho‘rim qursin!

« – Ana bo‘lg‘on ekan! « – Qiyomatgacha qolmas ekan bo‘lmasa! JO‘RA. Siz shoshmang. Men zakunga to‘g‘rilay: chimmatini olib qolamiz! Qo‘lini orqasiga bog‘laymiz. Paranjisini yopintiramiz! Bo‘ynig‘a ro‘molchasini uni bilan osamiz! Tumorchani Rahima xolamg‘a deb saqlaymiz. (Sharofatga beradi). Pichoqni, yaxshi, toza pichoq ekan — omonat saqlaymiz. (Yoniga soladi). Shu kepata bilan uyiga haydaymiz (Shu ishlarning hammasini bitta-bitta qiladi. Bu orada Sharofat voqeani aytib berib turg‘on bo‘ladi). Mana, tayyor! Qani, haydang!.. (Itaradi. Jahonbu indamay yurib chiqa boshlaydi. Orqasida qiyqirg‘on olamon. Endi ko‘zdan yiroqlag‘onda boshini va bir qo‘lini ro‘mollar bilan bog‘lag‘on, rangi o‘chg‘on Rahima hola kirib keladi. Bog‘lang‘on ro‘mollar qip-qizil qon bilan ho‘llanmishdir. Ikkala kundosh bir-birini ko‘rgach, olamonning kuchli hayrat-lollig‘i ostida ortga chekinadilar-da, so‘ngra birdan Rahima xola Jo‘raning quchog‘iga yiqiladi. Hamma hayron, lol, jim. Jahonbu sekin chiqib ketadi, hech kim unga qaramaydi).

(Parda tushadi)

IKKINCHI KO‘RINISH

OYDIN KECHALARDA

Jamoat ijroqo‘mi oldida ko‘cha. To‘g‘ridagi duvolning tagiga “znak” kabi bir narsa qo‘yilg‘on. Ijroqo‘m binosiga duvolg‘a yoqilgon chirog‘dan xira yorug‘ tushadi. Lekin oploq oydinda uning ahamiyati ham qolmaydi. Xuftonda, undan keyingi vaqtlar. Bir to‘da qishloq yigitlari qator chizilishib so‘zlashib va qo‘shiq aytishib o‘tiradilar.

Majlis: 1

Yigitlar. (Rahmat, Turdali, Sodiq Yunis, O‘ktam, bir yosh yigit va boshqalar)

Bo‘ta. (Bir chekkada o‘zi yolg‘iz. mushayib o‘tirib sekin qo‘shiq aytadi).

(“Do‘st menga ishonma” kuyiga)

Uzun-uzun arg‘amchi

Erda qolsa maylimi

Qora ko‘zli yorimni-ey

Boshqa olsa maylimi? (ey do‘st)

Do‘st unga ishonmay, doda

O‘gay hafa bo‘ladi…

Ushlama bilagidan-ey, doda

Hojim hafa bo‘ladi…

Qator-qator tuyalar

Oshar davon ustidvn.

Kimga borib arz qilay (ey)

Puli ko‘pning dastidan? (Ey do‘st!)

Do‘stingga ishonma-ey, doda

Ugay hafa bo‘ladi

Ushlama bilagidan, ey doda, »

Boboy xafa bo‘ladi…

SODIQ. Hoy, Bo‘ta! Nima bo‘ldi senga? Shuncha gap bo‘layotibdir, aralashmasdan o‘zing yolg‘iz mushayib o‘tiribsan? Nima balo, boshingga g‘am tushdimi?

YUNIS. Ha, nima bo‘ldi, sen ham muallimga o‘xshab birorta “qo‘l yetmas”ga ilinib qoldingmi?

O‘KTAM. Hoy, gapirsang-chi! Yigitchilikda rasmi shunaqa gaplar bo‘ladi.

OVOZLAR. Ha, gapir!

« – G apiraber! « – Bizga gapirmay, kimga gapirar eding? TURDALI. Yigitni yigit qo‘llamasa kim qo‘llaydi? Ayt!

OVOZLAR. (Birdan).

« – Hay, ayt! (O‘ta jim). RAHMAT. Qo‘yinglar, bola bechorani ko‘p qiynamanglar. Aytgisi kelmagandan keyin aytib bo‘lmayturg‘on gapdir. Har kim, har kimga har narsani aytaberadimi?

O‘KTAM. (Ermak qilib). Ha, rosda. Qo‘yinglar, bir bechoraning o‘z ko‘lankasidan ham yashirib yurgan sirini dunyoga yoyasizlarmi? Yaxshi emas! Aytaber qo‘shig‘ingni, Bo‘tako‘z, ha! (Uni duray boshlaydi).

Hech bandaning boshig‘a

Munday dardni solmasin.

Ko‘nglimdagi dodimni

Ko‘zim bilib qolmasin…

(Kuladilar)

BO‘TA. Juda bo‘lmag‘ur ekansizlar-da. Sizlarning dastingizdan odam jiyadak qo‘shiq aytib ko‘nglini yozolmaydimi? Dardi bor odam qo‘shiq aytadi-yu, boshqa aytmaydimi?

O‘KTAM, (Yana boyagiday). Shuni aytgin-a, Bo‘tako‘z-a. Dardi bor kishi “ha” deb ashula qila berarmidi? Mana muvalim afandi. Shuncha katta dardi bor turib bir matta ashula aytadimi?

YUNIS. Ey, u kishi bayt yozadi, bayt…

TURDALI. Rahima xolaning sandiqlari xat bilan, bayt bilan to‘lib ketgan emish…

O‘KTAM. Bo‘tako‘z, sen ham bayt yoz. Samonxonasi to‘lsin… (Kuladilar).

BO‘TA. Sizlarning dastingizdan qishloq ko‘chalarida ham yurolmayturg‘on bo‘lamiz shekillik (O‘rnidan turadi). Ashulani uyimizda aytsak ham bo‘laveradi.

RAHMAT. Bo‘ta, bu nima qilganing, uka?. Sheriklaring bir tegildi-qo‘ydi-da, shunga ham shuncha zardami?

O‘KTAM. Sirkasi suv ko‘tarmay qolibdir.

OVOZLAR. Bolasi tushgur nozik bo‘lib qolibdi!

« – Yesh turib muncha tajanglikni kim qo‘ydi? «–Ha, bola bechora-ya! BO‘TA. (Naridan). Sizlarning bu sassiq gaplaring odamni qishloqda ham qo‘ymaydi shekillik. (Ketadi).

MAJLIS: 2

OVOZLAR. Obbo!

« – Qashqarg‘a ket! « – Qishloq tor bo‘lsa, shaharga tush. Tor ko‘chalarda yayraysan! « – Olibsotarlik qilasan! « – Aitambilga tushusan! O‘KTAM. O… Qurg‘urning zardasi-ey! Munga nima bo‘ldi, o‘rtoqlar!

SODIK. Bir balo bulg‘onga o‘xshaydi.

BIR YOSH YIGIT. Uning dardini men bilaman!

O‘KTAM. Nimaga bo‘lmasam, boyadan beri og‘zinggi loy choplab o‘tiribsan?

YOSH YIGIT. Uning oldida gdpirgani tortindim.

ObOZLAR Gapir endi!

OBOZLAR. (Hammaniki). Gapir!

YOSH YIGIT. Bu yigit Qumrini yaxshi ko‘radi.

SODIQ. Qaysi Qumrini?

YOSH YIGIT. Qumri jikkak bor-ku? To‘xfa buvining o‘gay qizi? Rustam cho‘loqning qizi?

OVOZLAR. Ha, ha! (bir nechtasi birdan).

« – Bo‘ldi, bo‘ldi. « – Qaqajon Kumri… « – Qizlarning shaytoni.,. « – Yaxshi ketgan ekan, xo‘sh? YOSH YIGIT. Endi bu sho‘rlik bir chorakar bola, qaysi davlati bilan qizni oladi? O‘zi bir umr birovning yerini ekib, bir umr yeri bordan qarzdor bo‘lib o‘tib ketsa?

RAHMAT. Unday deb o‘tira bergan bilan bo‘larmidi? Harakat qilib ko‘rsa bo‘lar edi-da. “Chorakarmiz, uylangali pulimiz yo‘q”, deb o‘tirabersak, bizning qaysi birimiz uylana olurdik? Ishqilib, uy-joyni sotib, qarzdor-afgor bo‘lsak ham uylanib oldik.

YOSH YIGIT. Harakat qilib nima qilar edingiz? Rustam cho‘loqqa ayttirgan ekan, “o‘z tengi, men yo‘q demayman. Gap ko‘prak onasida”, debdir.

O‘KTAM. Onasi o‘sha To‘hfa g‘armi? Bo‘lg‘on ekan toza!..

YOSH YIGIT. Ana endi o‘sha To‘hfa g‘ar unamay qo‘yibdir! U o‘zi qizni bitta xotin ustiga o‘zining amakisiga bermoqchi bo‘libdir.

SODIQ. Amakisi kim ekan?

YOSH YIGIT. Bo‘taning o‘z xo‘jayini…

OVOZLAR. Ie, ana u Hoji bobomi?

« –Bir oyog‘i yerda, bir oyog‘i go‘rda-ku? « – Esizgina qiz! « – Shunday sho‘x qiz-a? O‘KTAM. Avji o‘ynayturg‘on vaqtida shunday o‘ynoqi qiz bir bog‘ poxolg‘a tegar ekan- da. Attang, attang!..

YOSH YIGIT. Qiz bo‘lsa, avval yig‘lab-yig‘lab, endi unab qolibdir. ,

SODIQ. Unagani ham durust, Hoji bobo ko‘p yashamaydi.

O‘KTAM. Unday bo‘lsa, Bo‘ta ham xafa bo‘lmay kuta tursin (Hamma jim), Lekin, o‘rtoqlar, Sharofatxong‘a qiyin! To‘xtasin bo‘rdoq hali-beri o‘lmaydi ham, qarimaydi ham!

SODIQ. To‘xtasin bo‘rdoq otasining haromdan topgan davlatini katta-katta yeb kundan-kun yasharib ketayotibdi.

RAHMAT. To‘xtasin bordon hali Sharofatxonlardan nechtasini qaritadi, Sho‘rliq qiz!

SODIQ. Bu iqlimda bunday yaxshi qiz yo‘q…

YUNIS. Muaallim afandi hech narsa qilolmadi-da, a?

RAHMAT. Ie, ko‘y o‘sha muvallimni! U nima o‘zi, domlami, kuyovmi yo bepul zakunchi- mi? Aralashmagan ishi yo‘q, azbaroyi xudo)

SODIQ. U unday bo‘lganga yarasha Rahima xola durust bo‘lsaydi, degin. O‘zi amaldor bo‘lib turib ham eriga kuchi yetmaydi.

O‘KTAM. Ie, “Qo‘shchi” soyuziga noib bo‘lish ham amal bo‘libdimi? Dehqong‘a aytishdan boshqa hunari yo‘q.

YOSH YIGIT. Bo‘lg‘ong‘a yarasha mingboshi yo amin bo‘lsin-da!

YUNIS. Ijroqo‘m degin. Ijroqo‘m! Rustam aka ijroqo‘m bo‘lg‘ani uchun Rahima xolag‘a zo‘r keldi-da…

O‘KTAM. Ie, o‘sha ijroqo‘ming ham mening nazarimda bir pul. O‘zlari “qum” deb qo‘yibdir-ku, qumning ustiga oyoq qo‘yib bo‘larmishmi? Bo‘lg‘ong‘a yarasha Oxunboboev bo‘lish kerak! Ana unda qumlarni ham gullatib yuborasan!..

RAHMAT. Qo‘y, o‘rtoq. Oxunboboev bo‘lish ham qiyin. Shuncha katta yurtni eplash osonmi? Sizu biz qornimiz to‘ysa, shukr qilib, xursand bo‘lib yuraberamiz. U bechora Oxunboboev har qancha qorni to‘ysa ham, ko‘ngli tinchimaydi. Bir mahkumga amaldor bo‘lish qanday qiyin-u, necha mahkumni sarishta qilish hazilakammi?

YUNIS. U gaping-ku to‘g‘ri-ya. Lekin bizning ijroqumlarimiz ham chakki emas. Bu mahkumning ixtiyori o‘shalarning qo‘lida. Mana, bu kun Sharofatning to‘g‘risida urishib turib Rustam akam Rahima xolaning boshlarini yorib, qo‘llarini sindirib yuboribdi. Ko‘rarsan, unga hech narsa bo‘lmaydi. Bizday hashakilar shu ishni qilsak, bormi, to‘g‘ri Sibirga jo‘nab kolamiz.

RAHMAT. Yo‘q, o‘rtoq, bu hukumat o‘zining amaldorlarini ham hech ayamaydi. Qanchakattalarni o‘zi yubordi! Abdullajon minboshini bilasanmi, kim edi u? “Bu hukumatning xudosi menman”, der edi, bachchag‘ar! O‘shani ham “poq” etib otib yubordi.

TURDI. Ha, nimasi ko‘p-sylovi ko‘p hukumat ekan. Qo‘ymasa qo‘ymasin, albatta.

YUNIS. Sekinroq gapir, birov kelayotibdir (Qaraydi).

SODIQ. Kim bo‘ldi? Ikni kishi-ku!

YOSH YIGIT. (Turib qarab). bittasi muaallim afandi.

YUNIS. Indama. Jim tur hammang! O‘tib ketsin!

O‘KTAM. Bekor aytibsmz, gaplasha beramiz, U nimasi? Har kim o‘z ishida-da. (O‘ng ko‘lida Abdilahad bilan erkakcha kiyingan Sharofat chiqadilar),

Majlis: 3

ABDILAHAD. Esonmisizlar, birodarlar!

SODIQ. Shukr, afandi, Shukr, yo‘l bo‘lsin?

ABDILAHAD. (To‘qtalib). Shunday, shahardan mehmon kelgan edi, aylantirib yuribman.

YUNIS. Xizmatda bo‘layliq, bo‘lmasa!

OVOZLAR. Shunday bo‘lsin!

ABDILAHAD. (Gapida davom qiladi). Gaplaringiz maʼqul, yaxshi qiz. Lekin qo‘rqqanlaringiz bekor. Siz sabr qiling. Hamma ish to‘g‘rilanadi… (Chap tomonga chiqadilar).

Majlis: 4

Yigitlar o‘zlari

O‘KTAM. Afandimning mehmoni yoshqina, mayda qadamgina bolaga o‘xshaydi. Besaqolmi deyman?

SODIQ. Yo‘q, O‘ktam, undaqa gaplarni gapirma! Muvallim afandi bolaboz emas.

YUNIS. Ha, ros. Bolabozlarimizning odoblarini shunday berayotibdirki, nechtasini odam qilib qo‘ydi.

OVOZLAR. Ros, ros!

O‘KTAM. Mehmoni juda maydaqadam ekan. Shu uchun aytdim-da.

SODIQ. Ishqilib bu mehmon Rustam akamizning qo‘lig‘a tushmasin!

YUNIS. (Sekin). Zokirjonday bo‘ladi deng!

SODIQ. Yana birov kelayotibdir.

ESH IIGIT. Rustam akam bilan Jo‘ra.

SODIQ. Endi jim bo‘l, birodarlar (Hamma o‘rnidan turadi, o‘ng tomondan Rustam aka, Jo‘ra kiradi).

Majlis: 5

Yigitlar, Rustam aka, Jo‘ra

OVOZLAR. (Hamma birdan). Assalomu aleykum, xo‘jayin!

RUSTAM. Voalay… Bu nima gap?

O‘KTAM. Shunday, xo‘jayin, Bekorchilik… Laqillashib o‘tiribmiz… O‘zingizga yo‘l bo‘lsin, ho‘jayin? Jindak dam olib o‘tirmaysizmi?

RUSTAM. Qulluq… Zarur ishim bor (Jo‘rani chekkaga tortib) Qani yo‘q-ku?

JO‘RA. Hovliqmang, xo‘jayin! Bo‘lsa nima qilardingiz? Shu topda nima qilib bo‘lardi?

RUSTAM. Har narsa qilib bo‘lardi! Shu topda qo‘lg‘a tushsa, qaytib odam bo‘lmaydi, bilasanmi?

JO‘RA. Shoshmang bo‘lmasa, mana bulardan so‘rab ko‘raylik.

RUSTAM. So‘ra.

JO‘RA. Xo‘jayin, siz so‘rasangiz yaxshi bo‘ladi.

RUSTAM. Menga bo‘lmaydi… “So‘ra” dedim!

JO‘RA (Ularga) Nima… haligi… muvollim afandini ko‘rdilaringmi? (Yigitlar jim).

RUSTAM. (Ularga) Nimaga indamaysan hammang?

SODIQ. (Zo‘rg‘a) Indaganim – mana bu yoqqa o‘tib ketib edi…

RUSTAM. O‘zi yolg‘izmi?

SODIQ. Yo‘q… Yonida bir yosh yigitcha ham bor edi.

RUSTAM. Kim ekan u?

SODIQ. Bilolmadik, xo‘jayin…

RUSTAM. “Bilolmadik”… Nimaga bilolmading hammang? Oldingdan o‘tganni tanimaysanmi?

YUNIS. (Qo‘rqib) Yosh bir yigit… Boshida qalpog‘i bor…

RUSTAM. Yurishi-chi? (Yigitlar jim).

JO‘RA. Yurishi qanaqa?

YUNIS. Qanaqa bo‘lar edi, to‘g‘ri yurish-da…

RUSTAM. Gapirma! Uyingga o‘t ketsa, bilmaysan hammang! Xotining bilan birovlar o‘ynashib ketsa, bilmaysan hammang!

SODIQ. (Jiddiy biroz yurib keladi) Nima bo‘libdir xo‘jayin! Nima gap

RUSTAM. Onangning arvoyibo‘libdir! “Nima gap” emig! (Ko‘zingga ko‘lini bigiz qiladi). Oldingdan o‘tganda mana bu ko‘zlaring ko‘rdimi? A?!

SODIQ. (Orqaga qaytadi). Bilmabmiz, xo‘jayin… (Uning bu so‘zini yigitlar hammasi zo‘rg‘a takror qilalar).

RUSTAM. Jim o‘tir! “Bilmabmiz” emish!.. (Jo‘raga) Hamma ishni sen qilding, dayus! “Avval maktabni qarayliq” deding. Endi nima bo‘ldi? Endi qaysi go‘rdan topasan ularni? Ayt!!!

JO‘RA. (Bemalol) O‘zim topaman, xo‘jayin.

RUSTAM. Qaerdan topasan?

JO‘RA. Qaerda bo‘lsa ham topaman!

RUSTAM. Top! Hozir top! Bo‘lmasa ichak-chovog‘ingni og‘daraman…

JO‘RA. Topaman! Hozir topib kelaman. Hozir topib shu topda sizga ro‘pora qilmasam, onam xotinim bo‘lsin!..

RUSTAM. Bor!.. Men shu yerdaman! (Jo‘ra chiqib, chop tomonga ketadi).

Majlis: 6

Yigitlar, Rustam

(Biroz hamma jim. Rustam ko‘zlari o‘ynag‘on, hayajonli, besaramjon. Jo‘raning ketidan biroz qarab turg‘och, sekin yigitlarga tomon yura boshlaydi. Yigitlar darrov turib joy bo‘shatadilar).

RUSTAM. Bilma, bilma! Qizlaringni ko‘cha-ko‘ylarda qar kim-har kimlar “toppa- toppa” bosib ketsa ham bilma! Yurt!

SODIQ. Biz fuqaro odamlar, xo‘jayin… O‘tgan-ketgan bilan ko‘p ham ishimiz yo‘q…

RUSTAM. (Zaharli, lekin bo‘sh, sekin) Kim o‘tdi?

SODIQ. Muvallim afandim…

RUSTAM. Kimni yetalab o‘tdi?

SODIQ. Yosh bir yigitchani…

RUSTAM. (Shaytoni kuladi). Yosh bir yigitchani! Ha… ha… ha!.. Yosh yigitcha!.. (Birdan) Qaysi biringning xotining? Bilasanmi? Qaysi biringning!

Xotining?.. RUSTAM. Yo singling?

HAMMA. Nima, nima? Nima?

RUSTAM. Ha-ha-ha! Bola emas, yigit ham emas, qishlog‘ingning qizlaridan bittasi! (Qattiq) Bitta yangi jalab!.. Muvallimning kiyimlarini kiygan!

SODIQ. Yo‘q-ey…

RUSTAM. Yo‘q-ey… Senga yo‘q-ey… Men bilaman! Yetti qavat yer tagida ilon-chueol qimirlasa bilaman!

SODIQ. Endi siz, xo‘jayin…

RUSTAM. Siz-chi?!! Siz!!! Xezalaklar… Xotinlaringizni birovlar tasarruf qilib ketadi, bilmaysiz!

YUNIS. Bilsak qo‘ymaymiz!..

YIGITLAR. Ko‘ymaymiz!..

RUSTAM. Ko‘raman! Jo‘ra tolib keladi! O‘shanda ko‘raman!

RAHMAT. Tavba! Bu qanday zamon! Maktabdor domla-ya!

RUSTAM. Ha-ha-ha! Domla!.. Muvallim!.. (Sekin) Lekin, bu shoma! Huni yo‘q…

YUNIS. Xuni bo‘lsa ham qo‘ymaymiz!

RAHMAT. Avval bir bilaylik…

RUSTAM. (Baqiradi) Nimasini bilasan? Nimasini?!!

YUNIS. Xo‘jayin aytdi-bo‘ldi! Keldi yoqasig‘a yopishtiramiz!

OVOZ. Bo‘ldi!

HAMMA. Bo‘ldi!.. (Sharla).

O‘KTAM. (Irg‘ib turib qaraydi). Keldilar! (Hammalari turib boradilar. Rustam ana o‘tirib qoladi). Jo‘ra bilan muvallim!

RUSTAM. (Cho‘chib tushadi). Yonidag‘isi yo‘qmi?

HAMMA. Yo‘q!

RUSTAM. (Tizzasiga uradi). Oh!.. Yomon bo‘libdir!

YUNIS. Unisi ham bor, xo‘jayin!

RUSTAM. (O‘rnidan turib ketadi). Bormi? Qani?

OVOZLAR. Orqaroqda!

Majlis: 7

Yigitlar, Rustam, Jo‘ra, Abdilahad, so‘ngra Sharofat

ABDILAHAD. (Bir qo‘li cho‘ntak-da kiradi). Nima gap?

OVOZLAR. Xo‘jayin!.. (Rustam jim).

YUNIS. Sheriging qani?

OVOZLAR. Sheriging?

ABDILAHAD. (Tinch) Qaysi sherigim?

YUNIS. Yoningdag‘i! (O‘rab oladilar).

ABDILAHAD. (Kuladi). Mehmonni aytasizmi? Ana, orqada kelayotibdir…

YUNIS. Chop, bolalar, sudrab kel! (Yigitlar chopa boshlaydilar).

ABDILAHAD. (Yonidan toppancha chiqaradi). To‘xta! Qayt hammang! Bo‘lmasa otaman!.. (Bir-bir qaytadilar). Jo‘ra, meni Rustam akam chaqirdi, degan eding? Qani o‘zi?

RUSTAM. Mana, men!

AbDILAHAD. Ha, shu yerdamisiz? Nimaga indamay tomosha kilib o‘tirasiz? Bu nima gap? Nima to‘palang, bu? Siz tag‘in ijroqum raisisiz!..

RUSTAM. Yurtning g‘azabi kelgan. Men aralasholmayman. Bir narsa desak, meni ham urib yuboradilar.

ABDILAHAD. Urib yuboradilar? Kimni urmoqchilar?

YIGITLAR. Seni!..

ABDILAHAD. (Rustam akaga) Meni? (Kuladi). Men nima gunox, qilibman yurtga? Yurt meni Zokirjon deb o‘ylabdirmi?

YUNIS. Mehmon deganing kim u?

HAMMA. Bilamiz!

ABDILAHAD. Bilsangiz ko‘p yaxshi, nimaga tag‘in so‘raysiz?

YUNIS. Mehmoningizni ham, sizni ham shu bukun bir taraf qilamiz!

HAMMA. Qilamiz!

ABDILAHAD. Nima bu? Mehmon nima qildi sizga?

YUNIS. Mehmoningiz kim deyman sizga? Aytib ber darrov!

ABDILAHAD. Mehmonim shaharlik bir yigit…

OVOZLAR. (Masxara). Ha… yigit…

ABDILAHAD. Firqa aʼzosi…

RUSTAM. (Cho‘chiy boshlaydi) Firqa?

ABDILAHAD. Markaziy gazetaning sayyor muxbiri…

RUSTAM. Muxbir?

ABDILAHAD. Ha… Eng o‘tkir muxbir!

RUSTAM. Haligi Komil Ali degani emasmi?

ABDILAHAD. O‘shaning sherigi muxbir Azimov…

YUNIS. Yolg‘on! Ko‘ramiz hozir!

HAMMASI. yolg‘on! Yolg‘on! Yolg‘on! Aldaydi (Shovkin).

RUSTAM. (Tamom o‘y olib ketgan). Jim! (G‘ovur-g‘ovur bosiladi). Muvallim ros aytadi!

OVOZLAR. Ha, ros, ros!

RUSTAM. (Abdilahadga) Yurt shu-da, har gapga ishonib ketaberadi.

SODIQ. (Bir chetda, Yunisga) Bezbet qaytib ketdi-ku!

YUNIS. Ie, vuy… Shuning gapiga kirib, to‘polon qilg‘on biz ahmoq. Yur ketaylik!

SODIQ. Shoshma, tomoshani ko‘raylik. Abdilahadga muomila ham boshqa bo‘lib qoldi. Yur, bir tomosha ko‘raylik (Olomon ichiga aralashib ketadilar).

RUSTAM. U kishi nimaga kelibdilar?

A6DILAHAD. Aytdim-ku, gazetaning muxbiri, yurtning ahvoli bilan tanishib, balan-pasni surishtirib yuribdir…

RUSTAM. Gazetga yozadimi?

ABDILAHAD. Albatta, uning ishi shu-da,

RUSTAM. Bo‘lmasa, bu kecha hammamiz bizning bog‘da bo‘laylik. Yangi qimiz bor. Maza qilib yotadilar. Ertalab Zokirjonni chaqiramiz. Undan keyin birgalashib yurtning ahvolidan aytib beramiz, yozib oladilar…

AVDILAHAD. Ey, aytib berdim, yozib oldilar…

RUSTAM. (Cho‘chiydi). Siz? Siz aytib berdingizmi? ‘

ABDILAHAD (Kulib) Ha, men, men. Men bilmaymanmi? Juda yaxshi bilaman. Keragidan ortiq qilib aytib berdim…

RUSTAM (Tutiladi). Siz, albatta… Siz ham bilasiz-ku… Endi… Zokirjon hamma ishni o‘zi qilg‘on…

ABDILAHAD. (Kuladi). Kamini Rahima xola to‘lg‘ozdi…

RUSTAM. (Cho‘chiydi). Rahima xola? Uni ham ko‘rdimi? U notob edi-ku?..

ABDILAHAD. Notob deb edim, “ko‘rib ketay bo‘lmasa” deya kirdi…

RUSTAM. (Jim qoladi titraydi). Qani bo‘lmasa, bizning boqqa borayliq (O‘rnidan turadi).

ABDILAHAD. Unamaydi. Erta bilan ketaman dedi.

RUSTAM. Shehargami?

ABDILAHAD. Yo‘q, hali bu yoqlardag‘i qishloqlarg‘a o‘tar ekan. Bu kun sahar Chuvalachiga jo‘naydi…

RUSTAM. Men o‘zim borib bir iltimos qilay. Ehtimol, bir kun-yarim. chun qolarlar… Baliq ovi qilamiz (Yura boshlaydi).

ABDILAHAD. Rustam aka, shuncha yurib u odam bitta amaldor bilan ko‘rishmagan… Amaldordan qochadi… Siz bilan ko‘rishtiray deb men aytib edim, unamadi. “Basharti so‘rab qolsalar, mana bu mandatimni ko‘rsatib qo‘ying”, dedi (Olib beradi).

RUSTAM, (Ko‘radi). Xatim yo‘q… O‘qiy olmayman, xayr, mayli, nima qilayliq. Ertaga ertalab siznikiga ot egarlab yubormaymi?

ABDILAHAD. Otlari ham bor, ovora bo‘lmang…

RUSTAM. Bo‘lmasa qaytarda tushsinlar, ayting…

ABDILAHAD. Qaytarda tushadilar, albatta. O‘zlari aytdilar. Endi bizga ruxsat bersangizmi…

RUSTAM. Xo‘p, mayli… (Sekin o‘tirib qoladi. Abdilahad o‘tib ketadi. Yigitlar taʼzim bilan qoladilar. Rustam aka ularni ko‘rgan bilan o‘rnidan turib taʼzim qilib qoladi. O‘sha choqda muallim Sharofatga gapirib o‘tadi).

ABDILAHAD. Qo‘rqmang demadimmi? Otangizni shunday tuzatdimki sira qo‘ya qoling. Tuzladim, sho‘rliq. (Rustam aka jim o‘tirib qoladi. Yigitlar Abdilahadning orqasidan biroz qarab turg‘och, bitta-bitta Rustam aka yonig‘a keladi).

YUNIS. (Sekin) Endi nima bo‘ldi, xo‘jayin?

RUSTAM. (Og‘ir, g‘azabli). Onangning yetti pushti bo‘ldi!..

YUNIS. En di nima qilamiz, xo‘jayin?

RUSTAM. Nima qilar eding? Uy-uyingga ketasan! Bor! (Yigitlar bitta-bitta chiqadilar. Ayrim ovozlar).

OVOZLAR. Rasvo bo‘ldi!

— »– -. Sharmanda bo‘ldi!

— »– -. Bizni ham nohaq qildi!

— ,,– -. Uning ahvoli shu-da!

— ,,– -. “Ishtonsizning hadigi cho‘pdan”, deganday gazet dedimi-joni chiqadi…

Majlis: 8

Rustam, Jo‘ra

(Jo‘ra bir chekkada uyqisirab o‘tiradi).

RUSTAM. (Ancha o‘ylang‘ondan so‘ng, og‘ir) Jo‘ra, o, Jo‘ra!

JO‘RA. Labbay! (O‘rnidan turadi).

RUSTAM. Beri kel! (Keladi). Yaqinroq kel! Yaqinroq! Qara, hech kim yo‘qmi:

JO‘RA. (Joyidan) Yo‘q…

RUSTAM. Tur, qarab kel!

JO‘RA. Xo‘p. (Turib ketadi. U yoq-bu yoqni qarag‘och keladi). Hech kim yo‘q, xo‘jayin!

RUSTAM. (Biroz jim koladi, iztirob ko‘rsatadi. Tolvasa qiladi. Boshlarini chayqaydi. Peshonasini ushlaydi. Boshlarig‘a sekinroq uradi. So‘ngra birdan tez) Bir ish qilasan! Bir ish! Eplasang, ko‘p pul, amal… Eplay olmasang (o‘ldirish ishorasini qiladi). Ha!.. Bildingmi?

JO‘RA. Bildim. Siz nima ish buyursangiz, bajarishga yarayman.

RUSTAM. Yaramasang? yo… birovga aytib qo‘ysang?

JO‘RA. Xohlaganingizni qiling!

RUSTAM. (O‘yga botadi, birozdan so‘ng yonidan pul oladi). Ma! (Yana jim qoladi).

JO‘RA. Xo‘p oldim… (Rustam jim). Xo‘jayin…

RUSTAM. (Birdan) Oldingmi? Bo‘ldi! Boshla! Shu kecha boshla, erta bilan tamom bo‘lsin!

JO‘RA. Kim? Nima?

RUSTAM. Sen-da, esi yo‘q! Fahmladingmi? Kim bo‘lar edi?

JO‘RA. (Qo‘rqib) Abdilahadjonmi?

RUSTAM. Yo‘q! Unga hali bor. Mehmoni!

JO‘RA. Mehmoni? Qanday qilamiz? Qaerda? O‘zim yolg‘iz-a?

RUSTAM. Yo‘q-yo‘q! Sen bilan bo‘lmaydi! Miyang yo‘q? (G‘ijinib) Bas! (Tomog‘idan bo‘g‘adi).

JO‘RA. Yo‘q, xo‘jayin, qilaman, qilaman, qo‘ymayman. Jindak uchini chiqarsangiz bo‘ldi. Mendan boshqa kimga ishonasiz?

RUSTAM. (Bo‘sh, sekin). Ros aytasan. Boshqag‘a ishonmayman (Yana tez, qatʼiy) Bo‘ldi! Epla! Chuvama bo‘ldi! Adirda! Sahar, Bir –ikkita yigit olib! Shu kechadayoq, hoziroq! Pul kerak bo‘lsa, yana beraman!

JO‘RA. Qaysi yigitlarga ishonsam?

RUSTAM. Bir-ikkita bolalar bor: Umrzoq, Jalil, Qosim, Yaxshi bolalar… Bildingmi?

JO‘RA. Bildim… Azimjon akamizniig mahallasidan!

RUSTAM. Ha! Bo‘ldi! Bor! Bor!.. (Orqayoq bo‘ynidan tortib turg‘izib, itarib yuboradi). Bor! Qo‘yma, shu kecha… Ertaga qolsa bo‘lmaydi!.. Hoy!.. (Jo‘ra chiqa boshlaydi. Bu peshonasini ushlab o‘tirib qoladi).

JO‘RA. (Chetga) Pul tegdi. O‘ldiraturg‘on yigitlar bor. Lekin kimni o‘ldiramiz? U “muxbir” degani o‘zining qizi… Mayli, bir-ikkita yigitni tayyorlay, borsin, adirda kutib yotsin. U yigit o‘tmaydi. Yotib-yotib o‘zlari qaytishib keladi. Shu bilan xo‘jayinning ko‘ngillari orom oladi. Lekin bizning xo‘jayin har bir ishda menga ishonadi. Bechora bilmaydiki, men uning qo‘ynida yotib qo‘ltig‘iga zahar solaman!.. (Chiqadi)

Majlis: 9

Rustam, Zokirjon

(Zokirjonning mastlik sharpasi keladi. Rustam boshini ko‘tarib qaraydi, so‘ngra o‘rnidan turib boradi).

ZOKIRJON. (Kiradi, yomon mast). Hoy, deyman! Kimsan, o‘y, mening yo‘limda ko‘ndalang turg‘on! Onangning emchagidan osib… qo‘yaman…

RUSTAM. Zokirjon! Uka! Sizga nima bo‘ldi? Yarim kecha, saharda shunaqa qilib yurasizmi?

ZOKIRJON. Sahar? Kim aytadi?

RUSTAM. Men aytaman, men!

ZOKIRJON. Sen kimsan o‘zing?

RUS-TAM. Men… Men…

ZOKIRJON. Ha, sizmi… izdrast xo‘jayin! Selьsovet! Istarshi akalar!.. Men, sendek istarshiy aksakallarning ko‘pini ko‘rganman! Nima deysan?! Sharofatni kimga berasan? Muallimgami? Yo’….q! Azimjonovgami? Boybachchag‘a-ya! Yo‘q….q! Sharofat meniki! Sharofat! Milыj moy Sharofat! Simpagichnыy Sharofat! Dorogoy moy Sharofat! Lastochka moy Sharofat! (Rustam akani quchoklaydi. O‘pa boshlaydi. U hayron).

(Parda tushadi)$kitap$, 2172) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zamona-xotini', 'uz', 2, $kitap$Uchinchi parda$kitap$, $kitap$(2 ko‘rinishda)

Aralashuvchilar:

SHAROFAT.
KIZLAR: Qumri, Zuhro, Xadicha, Patti va boshqalar.
RAHIMAXON.
MUALLIM.
RUSTAM AKA.
JO‘RA.
RUSTAM AKA.
AZIMJON QIMORBOZ.
ABDILAHAD.
ZOKIRJON.
JO‘RA.
SODIQOV. Saylov komissiyasining boshlig‘i.
G‘ANI SOBIR o‘g‘li. Faol komsomol.
BO‘TA.
Ikkinchi parda ikkinchi ko‘rinishdagi qishloq yigitlarining hammasi (Sodiq, Yunus, O‘ktam, Rahmat, Turdiali va boshqalar).
Birinchi parda ikkinchi ko‘rinishdagi «Qo‘shchi»ning aʼzolari: Hasanboy, Egamberdi, Xushnazar.
QIZLARDAN: Kumri, Sharofat, Patti.
RAHIMA XOLA.
Saylov komissiyasining boshqa aʼzolari. Dehqonlar, batraklar, komsomollar, xotin-qizlar.

ZUHRO. Shuni aytamanda, Bo‘lmasa u muvollim afandidan boshqag‘a o‘lsam ham tegmayman der edi.

SHAROFAT. Hali ham o‘shandan boshqaga tegmayman.

ZUHRO. Qo‘ying, o‘rtoq, siz ham esipaslik qilmang… O‘sha muvollimning nimasiga qiziqasiz? Choch o‘stirib, popiris chekib, o‘risg‘a o‘xshab yurishidan boshqa nimasi bor? (Narigilarga maʼnoliq qilib). Otam aytadi, u yigit, deydi, to‘g‘ri do‘zaxga ketadi, deydi.

SHAROFAT. (achchig‘lanib). Otangiz aytaberadi. O‘zi behishtga tushar ekanmi? Sugxo‘rlik qilib pul topadi-yu…

ZUHRO. Sutxo‘rlik qilib pul topqanini siz qaerdan bilasiz? Mayli-da, ishqilib pul topib, ro‘zg‘orini boqibdir, bo‘libdir-da (yig‘lamsirab). Hali ham bechora bir burda nong‘a zor bo‘lib qoldi. Inqilobdan burun edi u pul topishlar. Endi 6u zamonda pulni sizning otangizg‘a o‘xshag‘on amaldorlar, kuyovingizg‘a o‘xshag‘on muvollimlar topadi…

SHAROFAT. Alam qildimi? Alammi? Otam amaldor bo‘lib, pul topsa, alammi? Muvollim ham kuyov bo‘lg‘oni yo‘q, taʼna qilmay qo‘yaqoling.

QUMRI. (Sharofatga). Qo‘ying, xafa bo‘lmang, bu avlod o‘zi shunaqa… Hammasi sassiq taka…

ZUHRO. (yig‘lab yuboradi). Oppoq bo‘lib sizlar yuraberinglar… Mayli… biz sassiq bo‘lsak… O‘zingizning otangiz ham bo‘qog‘u… Ajab bo‘lsin! Ajab bo‘lsin! (Yig‘lab chiqa boshlaydi).

QUMRI. Bo‘libdir! Bo‘libdir! Xudo qilg‘on! Xudo qilg‘on!.. (Patti turib Zuhrani qaytarmoqchi bo‘ladi, ikkovi tortishadilar) –.

SHAROFAT. Zuhraxon! Esingiz yo‘q ekan-a… Shunchalik gapni ko‘tarolmasdan yig‘lab chiqib ketayotibsiz. Shunchalik gap har kimdan ham o‘tadi-da. Kap-katta, erga tegaturg‘on qiz ham shunaqa bo‘ladimi? O‘tiring, aylanay, birga o‘yin qilishayliq (Xadicha kiradi). Ana Hadicha ham keldi!

QIZLAR. Ana, dutor ham keldi! (Zuhra ko‘z yoshli, sekin qaytadi va chekkaroq bir joyg‘a indamasdan borib o‘tiradi).

Majlis: 3

Burungilar, Xadicha

QUMRI. Xadcha! Muncha uzoq yo‘qolib ketding? Shunaqa yurasanmi?

HADICHA. Qahhorjon bog‘ida ekan, “o‘zi bo‘lmasa, bermayman” deb onasi sira unamadi, undan keyin bog‘dan aytib chiqdim.

PATTI (sekin). Olib berayotib nima dedi?

HADICHA (uyalib). Aytolmayman.

QUMRI. Aytaber, aytaber, bu yerda erkak kishi yo‘q…

HADICHA (uyalibroq). Kimga deb so‘radi, “Sharofat opamg‘a” dedim. “Ha… y! U kishiga bo‘lsa, o‘nta dutor ham qurbon!”, dedi.

SHAROFAT. Voy o‘la qolay! Qisiq qo‘z!

HADICHA. Chiqib kelayotganimda orqamdan “uf” tortib, “Oh! Biz ham mualim bo‘lmog‘on ekanmiz-da!”, deb qoldi.

SHAROFAT. Go‘rlarga kirsin! U muvollim bo‘lg‘onda ham men tegar ekanmanmi? Yerlar yutsin, ilohim!

QUMRI. Qahhorjonni yer yutsa, dunyoda erkak qoladimi, aylanay? O‘sha o‘lgurlar bo‘lmasa ham zerikib o‘lamiz biz… Qo‘yingki, bizning baxtimizga o‘lmay yursin o‘shalar! (Hammaga) Qani, endi o‘yin boshlaylik. Hali ham gapni juda ko‘p gapirdim. (Dutorni olib chaladi. Avval Patti, so‘ngra Hadichani o‘ynatidilar. Sharofatni qistaylar. U qancha qiyin-qistoqdan so‘ng yaxshi bir o‘yin qilib beradi. So‘ngra dutorni Patti chaladi. Qumrini o‘ynatalar, u ham yaxshi o‘ynaydi. O‘yin yarim bo‘lg‘onda tashqaridan “Uh! Voy!” tovushlari bo‘linib-bo‘linib kelib bularning o‘yinlarini baʼzan bo‘lib, baʼzan sustlatsada, bular parvo qilmasdan o‘ynay beralar. Nihoyat eshikda Rahima xola ko‘rinadi, uning voyvoylashi hammani joy-joyida to‘xtatib qo‘ydi. Sharofat o‘rta-da o‘tirib qoladi).

Majlis: 4

Burungi qizlar, Rahima

(Rahima xola avaylab kelib, eshikka suyalib qoladi: uning baʼzi joylari bog‘lang‘an, rangi o‘chgan, uning shu xilda ko‘rinishi qizlarni biroz shoshtirib qimirlatmay qo‘yadi).

RAHIMA (zo‘rg‘a so‘zlaydi). Aylanay, qizlarim, sizlarning o‘yin-kulgilaringizni to‘xtatib qo‘ydim men. O‘ynay beringlar, bemalol o‘ynay beringlar. Sharofatxon qizim, narigi uyga bitta ko‘rpa tashlab bersa bo‘lardi. (Bu choqda qizlar hammasi sekin-sekin turib, Rahima xolag‘a yaqinlashg‘on bo‘ladi. Sharofat borib onasini suyaydi). Sizlar o‘ynay beringlar. Agar sog‘ bo‘lsam qo‘yarmidim, o‘zim bosh bo‘lib o‘ynab bermasmidim? Ozib-yozib bir chiqqanlaringda sizlarni xursan qilolmadim.

SHAROFAT. Yuring bo‘lmasa, uyga kiraylik. Yaxshilab joy qilib beray.

QUMRI. Biz Hammamiz o‘may-jo‘may ko‘k tergani o‘tib ketayotib edik, Sharofatxonni ham olib o‘tamiz deb kirsak, o‘zi yolg‘iz ekan, o‘tiribqoldik. Endi ko‘kka o‘tayliq, Hali ham ko‘p o‘tirdiq.

PATTI. Ha, o‘yin ham toza bo‘ldi.

ZUHRO. Armonimiz kolmadi. Endi chikayliq (chiqa boshlamaydilar).

QIZLAR. Chiqayliq (chiqa boshlaydilar)

RAHIMA. O‘tira bersanglar bo‘lar edi. Men uyda yota berar edim.

SHAROFAT. Zuhraxon qiziq qildi-da. Nima ishi ham bor edi deysiz?

QUMRI. Gap Zuhrada emas. Juda ko‘p o‘tirdiq. Chiqib ko‘k terayliq… (Yaxshi qoling”, “tuzalib qoling”, “Sharofatxon, siz ham biz taraflarga chiqing”, degan ovozlar bilan qizlar ketadilar. Sharofat biroz uzatib keladi).

Majlis: 5

Sharofat, Raqima xola

RAHIMA XOLA. Kasal bor joyda, birov o‘ntab turg‘on uyda kimning o‘tirgisi keladi, bolam? Yosh qizlar avji o‘ynab kulaturg‘on paytda oh-voy eshitadirmi? Kel endi, joyimni qilib bera qol.

SHAROFAT. Uyda yotasiz-a?

RAHIMA. Qo‘y, o‘sha uyingni. Nafasim bo‘g‘iladi. Shu yerda yotaberaman.

SHAROFAT. Bu joy issiqroq-da, maylimi, uy salqin edi.

RAHIMA. Ko‘y, bolam. Issiq bo‘lsa ham shu yer yaxshi. Shu yerga solib ber. (Sharofat “xo‘l” deb joy soladi, so‘ngra yo‘lab kelib, ovaylag‘oncha Rahimani yotqizadi).

SHAROFAT. Hali ahvolingiz og‘ir, jilmay turing, dedim, quloq solmadingiz. Mana endi urinib qoldingiz.

RAHIMA. Qanday qilay, bolam? Shu topda qancha qiynalsam ham yurmay ilojim yo‘q. Bu otang o‘lgur nimalarni qilayotibdir, bilsang. Zokirjon qo‘shilg‘ondan beri ishimiz yana og‘irlashdi. U o‘lgur otangni har kuyga solib yotibdir, bolam.

SHAROFAT. Sizni bu kuylarg‘a solg‘ani-chi? Ana ular-chi? Ular nima qilayotibdilar? Ana u olifta yigit nima qilayotibdir? Hammadan o‘shang‘a g‘ashim keladi…

RAHIMA. U ham qandoq qilsin? Qo‘lidan kelganini qilayotibdir! Shahardagi o‘lgurlardan hech narsaning daragi yo‘q! Kecha kechasi o‘sha muvollimingga shahardan bir mehmon kelgan ekan, o‘sha bilan birga oydinda tomosha qilib yursa, otang o‘lgur uni qishloq qizlaridan biri deb gumon qilib… (Sharofat kulib yuboradi) qishloq yigitlarig‘a gap uqdirib, ular muvollimni urmoqchi bo‘lib… nimaga kulasan? Nima balo bo‘ldi senga? Voy, voy, aftini!

SHAROFAT (kuladi). O‘zi kulaturg‘on gap-da…

RAHIMA. Undan keyin mehmon bir muxbir chiqib qolib, otang sharmandalar bo‘lib… ilohim hovliqmay o‘lsin jinni! Nimaga muncha kulasan? Nimasi bor muning? Voy kepatasi-ey… Bas! Bas deyman!…

SHAROFAT. Otamning behuda gumonlarini aytaman…

RAHIMA. U muvollim o‘lgur koshki sendan boshqani desa, Muni otang bilmaydi, bolam. Muvollim seni olsa, qo‘ymaydi. Yetalab olib yuraturg‘on qiladi. Otang o‘lgur buyog‘idan bexabar qaerda bo‘lmog‘ur gumonlarg‘a tushadi (Sharpa, Sharofat irg‘ib turadir).

SHAROFAT. Birov chaqirib yotibdi.

RAHIMA. Bor, xabar ol. Zokirjon bo‘lsa, meni yo‘q, de (Sharofat chiqadi). Shu Zokirjonni ko‘rsam, aʼzoyi badanimni qaltiroq bosadi. Qo‘limda indamas miltig‘im bo‘lsa-yu, kishi bilmas otib qo‘ya qolsam… (Orqadan ovozlar).

SHAROFAT. Voy qanaqa kishisiz? Ayb emasmi? Ayvonda buvim yotibdir…

OVOZ. Shoshmang endi. Bir oz… Jindak.,.

SHAROFAT. Qo‘yib yuboring, deyman! Voy, ana u kishini? Bu nimasi, birov ko‘rib qoladi…

OVOZ. Bo‘ldi, bo‘ldi. Boring endi, buvingizga ayting, men keldim.

SHAROFAT. Siz ham odamni yaxshi ko‘rishni bilasiz ekan-a… Hukumatning ishidan ham boshqag‘a epingiz bor ekan-a…

OVOZ. Nima, nima?

SHAROFAT. Boring! Voy, anovi kishini! Bo‘ldi-da! (Qizorg‘on, okorg‘on, uyalib zo‘rg‘a onasining yonig‘a keladi). Birov kelibdir… Sizni ko‘raman, dedi.

RAHIMA. Bildim… Bildim.., bolam, bildim… Ayt kela bersin…

SHAROFAT. Men Qumri xolanikiga chiqib ketaman.

RAHIMA. Chiqmasang nima bo‘lardi? Non-pon qo‘yib, choy-poy damlamaysanmi?

SHAROFAT. Boring-ey… uyalaman.

RAHIMA. O‘laqoling! Bir mahallaga eshittirib noz qilg‘on odam, indamasdan yurib, non-choy qo‘yg‘ali uyalar ekanmi?

SHAROFAT. Qandrq qilay? O‘zi… osilib berdi hadeb… Burun chiqmasam ham endi chiqaman.

RAXIMA. O‘v… bor, bilganingni qil. Bor, chaqirib qo‘y, bechora kutib qoldi.

SHAROFAT. Huv, bechora bo‘lmay o‘la qolsin… (Ketadi. Birozdan so‘ng muvollim kirib keladi).

Majlis: 6

Rahima, Abdilahad

(Abdilahad tip-tik, jurʼatli bosib kiradi. Rahima xola zo‘rg‘a turib o‘tiradi, U bilan Rahima so‘zlashganda Sharofat dam u yog‘idan, dam bu yog‘idan kelib, poylab o‘tadi),

ABDILAHAD. Xo‘sh, ona, qalaysiz, endi? Yotibsizmi? Og‘riqlaringiz qalay? Darmonga kiray dedingizmi?

RAHIMA. Keling, qani, mana bu yoqqa o‘tiring. Og‘riqlarim ancha durust bo‘lib, biroz darmong‘a, ham kirib qolib edim. Hali chiday olmasdan o‘rnimdan turdim. Dadil-dadil bosib mahkamaga bordim. Bir-ikkita zarur ishlar bor edi – qildim. Shaharga yana bitta arzi hol yozdirib yuboray degan edim, bo‘lmadi. Darmonim tugab, yana og‘iriqlarim kuchayib qoldi. Undan keyin bitta bola yo‘lab-yo‘lab keltirib qo‘ydi. Hozirg‘ina kelib yotdim.

ABDILAHAD. Shaharga arzi hol yozishdan men ham zerikib ketdim. Xuddi bir yuzchasini yozib yuborg‘ondirman, hech bir darak yo‘q. Bilmayman, bularning hammasi ko‘ru karmi? Yo hammasi ham Rustam aka bilan Azimjon qimorbozg‘a sherikmi? Sira aqlim yetmaydi…

RAHIMA. Bular bo‘lsa, bu yerda borg‘on sari avj olishib yotibdilar. Biz tomon yigitlardan uch-to‘rttasini o‘z taraflarig‘a ag‘dirg‘ong‘a o‘xshaydilar. Eslik-eslik batraklardan bir-ikkitasi menga g‘alati-g‘alati masala qo‘ydilar, hayron bo‘ldim.

ABDILAHAD. Markazga ketganlardan sizga xabar yo‘qmi?

RAHIMA. Yo‘q. Men qo‘rqamanki, xat-mat kelgan bo‘lsa, doyim o‘zi ochib o‘qub, keyin Rustam akangizga berib ko‘ysa!..

ABDILAHAD. Shunga ehtiyot bo‘lish kerak. Bu juda nozik ish.

RAHIMA. Qoravul bolag‘a yaxshilab tayin qilg‘onman, qo‘lig‘a pul ham berganman. Xatlarni avval menga ko‘rsatadi. Xabarning o‘zi yo‘q…

ABDILAHAD. Bu laʼnatilar markazga ham ishlashib yubordilarmikan?

RAHIMA. Markazga-ya? Marqazga?

ABDILAHAD. Yo‘q, bu mumkin emas (jim). Endi siz u yoq-bu yoqqa yurmang, jilmang, Dam oling, kuch to‘plang. Balki ochiq savoshish kunlan ham yaqindir. Unda kuch lozim bo‘ladi. Aytgancha: sizni urg‘oni to‘g‘risida hech narsa qildingizmi?

RAHIMA. Nima qilardim? Ariza yozib guvohlarni qo‘l ko‘ydirib, bittasini shaharga, bittasini markazga jo‘natdim.

ABDILAHAD. Yaxshi. Lekin duxturdan ham bitta guvohnoma bo‘lsa, yana ham yaxshiroq bo‘lar edi. Duxtur shaharda, siz tusholmaysiz. Hozir men o‘zim bir ilojini qilib ko‘ray-chi

RAHIMA. Duxturdan ham guvohlantirib olsam, yaxshi bo‘lar edi.

ABDILAHAD. Men urinaman. Qo‘rqmayliq, umidsiz ham bo‘lmayliq. Bu kun-erta xabar bo‘lib qolar. Sizni urg‘oni to‘g‘risida gazetga ham yozg‘onman, shu hafta ichi bosilib chiqadi. Undan keyin prokuror o‘zi tekshiradi.

RAHIMA. Kaltakni bekorga yemagan bo‘lsam-a?

ABDILAHAD. Ha, albatta, bu kaltak foydali. Yana bir yesangizmikan?

RAHIMA. Unda o‘lib qolaman. Xudo ko‘rmatmasin!

ABDILAHAD. Hali o‘lmaysiz. Mingdan bir ishingizni tugatganingiz yo‘q. Hali yoshsiz, ishlaysiz. Men ketdim.

RAHIMA. Muncha tez? O‘tiring. Choy-poy qilayliq. Sharofat, Sharofat!

ABDILAHAD. Yo‘q, men borayin, haligi duxturning maslahatini qilmoq lozim.

RAHIMA. Sharofatxon!.. O Sharofatxon!..

ABDILAHAD. Ovora bo‘lmang, yo‘qqa o‘xshaydi. Men ketdim (chika boshlaydi).

RAHIMA. Sizdan qochqong‘a o‘xshaydi.

ABDILAHAD. Men shunaqa odam qo‘rqaturg‘on narsamanmi?

RAHIMA. Endi, yosh qiz-da. Ketdingizmi?

ABDILAHAD. Xayr endi (chiqadi).

RAHIMA. Kelib turing!

Majlis: 7

Rahima, Sharofat

SHAROFATXON (kirib keladi). Mening kelmaganlygimni bilib turib, muncha chaqirdingiz? Shunaqa qilib, o‘zingizni yana charchatib ko‘yasiz, Jim o‘tirsangiz bo‘lmaydimi?

RAHIMA. Kelgan mehmon dasturxonsiz ketadimi? O‘zing o‘yla!

SHAROFAT. Xoh, o‘sha ham mehmon bo‘lmay o‘ladimi? (Rahimaning orqasiga yaxshilab bolishlar qo‘yib o‘tkazadi).

RAHIMA. Hali kuyov bo‘lib kirguncha mehmon-da, qizim.

SHAROFAT. Xah, bering! Men uni aytganim yo‘q.

RAHIMA. Nimani nytding bo‘lmasa?

SHAROFAT Hadeb so‘ray berasizmi? Qo‘ying, o‘shaning to‘g‘risida, endi mundan nari sira gapirmang! Bo‘ldi!

RAHIMA. Men nimasi, qizim, o‘zing gapirib yotibsan.

SHAROFAT. Bekor aytibsiz… U nima, mening bir tug‘ishg‘on qarindoshimmidi? Nimaga gapirar ekanman? (Sharpa. Rustam aka bo‘yin egik, qovog‘i soliq kelib kiradi, Bular qaraylar-da, qotib qoladilar).

Majlis: 8

Rahima, Sharofat, Rustam

(Sharofat biroz orqag‘a chekinib to‘xtaydi-da, rangi o‘chib, qotib qoladi! Rahima xola yuzini o‘giradi. Rustam indamasdan kelib, kavshini yechib, duvolg‘a suyanib o‘tiradi).

RUSTAM (Rahimaga). Nimaga indamaysan?

RAHIMA. Nima ham deyman (Jim) Nimaga keldingiz?

RUSTAM. Kelmaymi? O‘zimning joyim, keldim.

RAHIMA. Joy sizniki bo‘lsa, bo‘shatib berayin. Ammo siz bilan mening oramda ko‘rishaturg‘on bir narsa qolmadi.

RUSTAM. Nimaga?

RAHIMA. Ko‘rib turibsiz-ku avholimni. Tag‘in “nimaga” deb so‘raysiz?

RUSTAM. Avholingga nima bo‘libdir? Tur o‘rningdan!

RAHIMA. Masxara qilmang! O‘lmadim, uning bu yog‘i bo‘ldim.

RUSTAM. Shu yomon bo‘ldi. O‘lib keta qolsang, dunyo tinchir edi…

RAHIMA. Oh!.. (Ko‘z yoshini artadi).

SHAROFAT [yig‘lab turadi). Buvi… Yig‘lamang…

RUSTAM (Sharofatga). Jim! Bor, havliga o‘tib tur!

RAHIMA. O‘tir, qizim, shu yerda.

RUSTAM. Nimaga selayib turibsan? Chiq dedim!

RAHIMA. O‘tir, qizim!

RUSTAM. Qo‘rma, onangni o‘ldirib qo‘ymayman. (Rahimaga) Seni o‘ldiraturg‘on bo‘lsam, qizingdan qo‘rqarmidim ablah?

RAHIMA. Men o‘limdan qo‘rqmayman. Bir marta o‘lib bo‘lg‘on kishiman. O‘tur, qizim, o‘tur! Otangning yuzig‘a qaramag‘animg‘a yarasha, sening sho‘rliq yuzingni ko‘rib o‘tiray… (Jim).

RUSTAM. Mening toqatim qolmadi! Sen bilan gaplashgali keldim. Men bilan olishishni to‘xtatasan!

RAHIMA. Gapiring!

RUSTAM. U daʼyus muallim bilan bordi-keldini uzasan!

RAHIMA. Gapiring!

RUSTAM. Qizingni o‘ynab-kulib To‘qtasin boybachchaga berasan!

RAHIMA. G apiring!

RUSTAM. Zokirjonga uzr-maʼzur qilasan!

RAHIMA. Gapiring! Yana bormi?

RUSTAM. “Qo‘shchi”dan o‘zing istipo berib ketasan!

RAHIMA. Yana bormi?

RUSTAM. Meni urdi deb hech qaerda hech kimga aytmaysan!

RAHIMA. Bo‘ldingizmi?

RUSTAM. Bo‘ldim. Gapir! Bilib ko‘y: men “xo‘p” degan javobni eshitgali keldim. Boshqa gap kerak emas!

RAHIMA. Bo‘lmasa indamayman! (Teskari qarab oladi).

RUSTAM. Astag‘furillo. Shuni-chi! Bir uraman, saranjom topadi. (Sharofatga qarab) Tur, chiq bu yerdan! Tur deyman (Sharofat yig‘laydi). Damingni chiqarma! (Turib og‘zini to‘sadi va o‘zini pasga itara boshlaydi).

RAHIMA. Qo‘ying, qo‘ying deyman! O‘zi chiqadi! Sharofat! Bor, qizim. Qumrinsalarnikiga chiqib tur! Bor, qizim!

SHAROFAT (yig‘i orasidan). Qo‘rqaman!..

RAHIMA Qo‘rqma, qizim, bor! Otang hech narsa qilmaydi (Sharofat chika boshlaydi). Qo‘shnilarg‘a gapirib o‘tirmag‘il! (Sharofat chikib ketadi).

Majlis: 9

Rahima, Rustam

(Rustam qo‘rqinch bir vaziyat bilan o‘rtada Sharofatning orqasidan qarab qoladi. Birozdan so‘ng beliga qaraydi. Pichoqni ko‘radi, biroz qarab turg‘on, birdan tezlik bilan oladi. Rahima muni ko‘rmaydi, lekin ko‘rpaga o‘ranmoq harakatida bo‘ladi).

RUSTAM. Gapir! Xo‘pmi? Yo… pichoqmi? (Rahima jim). Hoy, deyman! Gapir!

RAHIMA. (yig‘laydi). Men sizga nima gunoh qildim?

RUSTAM. Yig‘i kerak emas! Javob kerak! Gapir! Xo‘pmi, yo‘qmi! (Yana jim).Gapir deyman! (Rahima dir-dir qaltiraydi). Gapirasanmi-yo‘qmi? (Ko‘zi qizarib, qo‘lidag‘i pichoqni maqkam g‘ijimlab ko‘llari, tizzalari kaltiray boshlaydi. Rahima xolaning ranglari oppoq, juda qattiq qaltiraydi). Gapir deyman (Juda qattiq) Gapir!!! Gapirmaysanmi?!! (Tiz cho‘kadi, bo‘ynidan bo‘g‘adi, pichog‘ini do‘laydi). Ayt!!! (Rahima xola qimirlaydi, uning changalidan qutilmoqchi bo‘ladi, tillarini chiqaradi, bo‘g‘ilg‘onlig‘ini ko‘rsatadi. Qo‘llari bilan uning ko‘llarig‘a osiladi. Kuchi yetmaydi. So‘ngra o‘zining yoqalarini yirta boshlaydi. Rustamning pichoqli ko‘li balandda qaltiraydi). Rahima!!! Ayt!!! (Chopib Jo‘ra kirib qoladi).

Majlis: 10

Rahima, Rustam, Jo‘ra

JO‘RA. Xo‘jayin! (Rustamning qo‘lidag‘i pichoq tushib ketadi, o‘zi sapchib turadi).

RUSTAM (tutilib). Nima gap?

JO‘RA. Markazdan saylov komissiyalari kelishdi. Sizni yo‘qlashib yotibdi!..

RUSTAM. Markazdan saylov komissiyasimi? Oh!.. (Peshonasini ushlab, o‘rtada kotib koladi).

RAHIMA. Saylov komissiyasimi!.. (Asta-sekin kula boshlaydi. Jo‘ra hayron).

(Parda tushadi)

UCHINCHI PARDA

IKKINCHI KO‘RINISH

SAYLOV

Qishloq, masjidmning keng sahni. Uning masjidligini bildiraturg‘on yolg‘iz birgina narsa saqnada ko‘rinadi, u ham bo‘lsa, 4-5 zinalik pastgina mezana. Uning yonida supacha. Supa ustiga ustol qo‘yilg‘on edi. Usti uylarda bo‘laturg‘on qizil “choyshab” bilan yopilg‘on, ustida qalam, qog‘oz, ko‘ng‘iroq va hokazo. To‘rda uzun “eshak”, yonida “tabaratlar”. Bu ko‘rinish saylovni qo‘rsatgani uchun “nutq” va “maʼruza” yo‘sinida gaplar bilan tomoshachini zeriktirib qo‘ymaslik xususig‘a ayrim eʼtibor qilmoq lozim bo‘ladi. Shu uchun biz ham saylovning o‘ziga va ham asardagi voqeaga tegishli eng zarur joylarinigina ko‘rsatib o‘tish qasdida bu ko‘rinishni bir necha bo‘lakka bo‘ldik. O‘sha bo‘laklar kelgan vaqtida pardani tushirmasdan yolg‘iz fonarni bir-ikki daqiqa o‘chiriladi xolos. Bu bilan vaqtni ko‘p olmasdan saylovni tugal ko‘rsatmak mumkin bo‘ladi.

Bo‘lak: 1

“Guruhlar ishda”

Vaqt juda erta. Quyosh endi ko‘tarilib keladi. Masjid sahnida kimsa yo‘q. Orqadan g‘ovur-g‘uvur gap. Bir ondan so‘ng Rustam aka, Zokirjon, Azimjon qimorboz, ular- ning tarafkashlaridan bir necha kishi – orada Yunis, O‘ktam kirib keladilar. Hammasida besaramjon bir holat bor.

Majlis: 1

Rustam, Azimjon, Zokirjon va dehqonlar

ZOKIRJON. Rustam aka, menga qarang! (Chetga olib ketadi) Mana bularingizni biroz nariroq jildirib turing, o‘zaro bir gaplashib olayliq.

RUSTAM. Yiroqqa jildirib bo‘lmaydi. Shu yerda turishsin, men aytay. (Ularga) Sizlar sal nariroqda turinglar, Jilmanglaram… (Dehqonlar bir chetda so‘zlashib o‘tiradir, bir chetga bular – “amaldorlar” chiqadilar).

AMALDORLAR:

RUSTAM. Muallimni o‘ldirish kerak edi. Yo‘limni to‘sdingiz.

AZIMJON. Albatta o‘ldirish kerak edi, xom kallalar…

ZOKIRJON. O‘ldirish qiyin emas edi, xohlasak o‘ldirar edik. Lekin undan foyda emas, zarar bo‘ladir.

AZIMJON. Qanday zarar bo‘ladi, xom kalla?

ZOKIRJON. Qanday deysizmi? Rustam akam bu kun to‘g‘ridan-to‘g‘ri turmada o‘tirg‘on bo‘lar edi-yu, Rahima xolam yo bo‘lmasa shaharlikning bittasi bizga rais bo‘lar edi…

AZIMJON. Ie kundosh yomon bo‘lar edi, xom kallalar.

RUSTAM. Qo‘ying, gapirmang siz ham! Hali yaxshi bo‘ldimi? Hammangizning otangizning arvoyiga… (tura boshlaydi).

ZOKIRJON. (qattik) Rustam aka! (Etagidan mahkam tortib o‘tqizadi). Unaqa yengillik qilmang.

AZIMJON. Ros, xom kallalar, ros, Yengillik qilma, sen ham, Rustam.

RUSTAM. Nima kilay bo‘lmasa? Menga qolsa, hozir pichog‘lab tashlayman o‘shani!

ZOKIRJON. Shoshmang, hovliqmang! Hali umid yo‘q emas, bor. Bizning tarafimizga chiqaturg‘onlarni juda ko‘p tayyorlag‘anman, qo‘ya bering. Tadbir bilan ish qilsaq, kuymaymiz. Oldin eson-omon mana bu saylovni o‘tkazib olayliq. Undan keyin muallim o‘z-o‘zidan tamom bo‘ladi…

RUSTAM. Bu saylovni salomat o‘tkazib olsam, qo‘yamanmi muallimingni?

AZIMJON. To‘yni ham boshlab yuboramiz, xom kallalar! Shunday emasmi, Rustam!

ZOKIRJON. Sizning esingiz to‘yda. Uni qo‘ya turing. Gapning nozigi bu yoqda!..

AZIMJON. Tag‘in nimasi bor xom kalla?

RUSTAM. Tag‘in nimasi deysan?

ZOKIRJON. Majlis raisligiga mutloq o‘zimizdan o‘tkazish kerak. Agarda shahardan kelgan komissiyadan biri o‘tirib qolsa, ish yomon bo‘ladi,

AZIMJON. O‘zingni saylaymiz, xom kalla!

RUSTAM. Ammo-lekin shuni ham bilib qo‘yinglarki…

DEHQONLAR:

1-DEHKON. Kattalaringizning kengashlari qachon tugar ekan-a?

2-DEHTSON. Tugab qolar. Sizu bizning nimamiz ketadi, salqin joy ekan, o‘tira beramiz.

4-DEHQON. Qanday qilayliq, shularning qo‘lida qul ekanmiz! Nima buyursalar “xo‘p” deymiz-da.

1-DEHQON. Men shularning hama yomonliqlarini bilaman, yurtda bulardan yomon odam yo‘q. Bularning turishi-turmushlari yurtga zarar. O‘rinlarig‘a, boshqa kishilar o‘tsa jon deyman. Ammo-lekin… shu Rustam akadan jindakkina qarzim bor… Shuning tufayligidan munga boylanib o‘tiribman.

4-DEHQON. Qarzlarni kechib yubormoqchi bo‘ldimi?

1-DEHNON. “Agar, dedi, saylovda men taraf bo‘lsang – qarzlaringni kechib yuboraman”, dedi…

2-DEHNON. Menga ham Azimjon aka bir qo‘sh ho‘kiz bermoqchi bo‘ldi. Bo‘lmasa juda qiynalib ketdim.

YUNIS. Biz ham sizlarg‘a o‘xshag‘on, og‘aynilar. Soy bo‘yida, o‘zingiz billasiz, nahoyat ikki tanob yerimiz bor. Shuni ham Azimjonboy qarzig‘a ushlayman, dedi. O‘rtag‘a Zokirjon tushdiyu qarzini yengillashtiraturg‘on qilib meni ham saylovda Rustam aka tomong‘a o‘tkazib qo‘ydi. Bilmadim, nima foyda tegar ekan unga?

4-DEHQON. Uni o‘zlari bilishadi-da. (Bu choqda bularning yonig‘a sekin bosib Hasan qeladi. Narigilar – “amaldorlar” gap bilan bo‘lib ketib ko‘rmay qoladilar. Hasanboy kelgandan biroz so‘ng bir-ikkita bo‘lib xalq ham kela boshlaydi).

Majlis: 2

O‘shalar, Hasanboy, xalq

YUNIS. Kel, Hasanboy, saylovga keldingmi?

HASANBOY. Ha, sizlarning tomonlaringizni ko‘raylik, deb kelib edik…

4-DEHQON. U nima deganingiz, Hasan?

HASANBOY. Nima deganim bo‘lar edi? O‘zi muttaxham, yurtbuzuqi xo‘jayinlaringizg‘a qo‘l ko‘tarib, rasvo bo‘lishingizni tomosha qilamiz-da.

1-DEHQON. Ie, Hasan, Hasan, sen hech narsani bilmaysan.

YUNIS. Muning qarzi yo‘q, bilmaydi.

2-DEHQON. Bu ham bizday birovg‘a band bo‘lsa edi, o‘zining ketidangina emas, «bosh kesar»ning ketidan ham keta berar edi.

HASANBOY. Bilaman, bilaman. Sizlar qarzu qurzingizdan qutilmoqchi bo‘lib, bu yomon yo‘lg‘a yurayotibsiz. Lekin, shuni ham bilib qo‘yingki, ish boshida – hukumat tepasida yana shu kambag‘al dushmani o‘zlari qolsa, bir qarzini ming qilib oladi.

1-DEHQON. Shu ham to‘g‘ri.

2-DEHQON. Bu ham ikki emas.

HASANBOY. Shunday bo‘lg‘ondan keyin, sizlar mundaqa qilib yurmasdan…

AMALDORLAR:

(Hasanboyning gapirib yotg‘onini Azimjon aka ko‘rib qoladi).

AZIMJON. Hoy, xom kallalar! Ana ularning yonig‘a yot odam kelib qolibdir-ku!

RUSTAM. Qani?

ZOKIRJON. Kim u? Ie… u Hasanboy degan “Qo‘shchi” aʼzosi bir – yigit. Bu – yomon odam.

RUSTAM. Markazg‘a borg‘on ham shu emasmi?

ZOKIRJON. Ha markazga borib, arz qilib, komissiyani boshlab kelgan shu!

AZIMJON. Nima qildiq endi, xom kallalar?

RUSTAM. Borob qornig‘a bir tepaman – sop bo‘ladi (Tura boshlaydi).

ZOKIRJON ( qattiq). Rustam aka! (Tortib o‘tqazadi). Ishni rasvo qilasiz. Xovliqmang axir!

AZIMJON. Ko‘p mushingga zo‘r bermasang-chi, xom kapla!

RUSTAM. Nima qilay? Maslahating bitguncha dehqonlarni aynitib qo‘yadi.

AZIMJON. Ros, xom kalla, ros.

ZOKIRJON. Sekin borib o‘zimiznikilarni chaqirib oling, “ish bor” deng. Lekin sira bildirmang (Rustam ketadi).

HASANBOY. Uqdingizmi? Hali gap ko‘p. Yaxshi quloq bering, men aytib beray, siz uxlab yotibsiz!

RUSTAM (yakin kelib). Hoy Hasanboy! (Hasanboy shoshib qoladi) Qani u komissiyalaring?

HASANBOI. Bilmasam. Uni siz bilasiz…

RUSTAM. Biz bilamiz? Biz boshqa narsalarni bilamiz! Sen qarab tur! Hap?..

1-DEHQON. Xo‘jayin, biz nima qilamiz?

RUSTAM. Sizlarga ish bor. Hozir aytaman. Hasanboy, bo‘l tezroq, komissiyalaringni topib kel, xalq kutib qoldi (Hasanboy ketadi). Bu nima gap? Hammangizni yer bilan yakson qilish kerak! Muallimning ayg‘oqchisi bu! Nimaga gaplashdingiz? Nimalar dedi? (Jim).

YUNIS. (birozdan so‘ng). Gapning rosi, xo‘jayin, allanimalar deb jovradi, bittasini ham uqmadiq.

HAMMALARI. Sira uqmadiq, xo‘jayin! (Bu vaqtda Azimjon bilan Zokirjon kiradilar).

AZIMJON. Uqmadiq? O, xom kallalar-ey! Siz uqmadingiz?

ZOKIRJON» Sizlar u yoqqa yuringlar! (Hammasini yetalab olib chiqadi. Bu orada xalq to‘planib qolg‘on, ikkita-ikkita bo‘lib, gaplashib o‘tiradi, yuradi. Orada 2-parda 2-ko‘rinishdagi dehkon yigitlar, so‘ngra Hasan bilan birga birinchi parda ikkinchi ko‘rinishdagi ko‘ringan «Qo‘shchi» aʼzolari ham ko‘rinadilar. Bir ozdan so‘ng “papka” ko‘targan 2-3 kishi o‘tadilar. Bular saylov komissiyasi aʼzolari. Ularning yonlarida muallim bilan birga bir-ikkita komsomol yoshlari bor. Ular sahnadan o‘tib ketalar. Orqalaridan Rahima xola boradi. Uni juda qo‘ltig‘idan suyab olg‘on. Xalq orasida paran- jili qizlar ham ko‘rinadi).

Majlis: 3

Xalq, komissiyalar, Rahima xola, qizlar

SHAROFAT. Odamning ko‘pligi-ey!

QUMRI. Voy, bu paranji o‘lsin! Dimiqib o‘lib ketdim.

PATTI. Shu yerda hech kim yo‘q ekan, bir ochib olsaq bo‘lmaydimi?

KUMRI. Ros-a! Hech kim yo‘q! Ochamiz! (Ochadi) Uff! Hayriyat, ancha yengillashdim-a!..

PATTI. Havodan yuz ming aylanib-o‘lgursak ham oz!

KUMRI. Nimasini aytasiz, kelinchak!

PATTI. O‘zingiz kelinchak!

KUMRI. Ov… bolam, men kelinchakmidim? Men qirqdan oshib qoldim… To‘rtta – beshta bolam bor…

SHAROFAT. Hali erga tegmay turib-a? Voy tavba!

KUMRI. Qo‘ying, aylanay, erdan gapirmang! Bezgak tutib qoladi.

PATTI. Ana… u ana… Sharofat opamning kuyovlari…

KUMRI. Muallim afandi-ya… Voy tavba! Qani?

PATTI. U… Ana! Ana machitniyg oldida… Shaharliklar bilan gaplashib turibdi…

KUMRI. Ha, u ana umi? Qizil gullik Toshkan do‘ppi kiygan? Nimcha chiroylik ekan… (Bularga teskari bo‘lib turg‘on Sharofatga) Sharofatxon, aylanay, uyalib ketdingizmi? Qo‘ying, aylanay, uyalmang, kishi o‘zi yaxshi ko‘rgan kuyovidan ham uyaladimi? Menga qarang. Muvollim afandi juda ko‘hlik ekan, mening ham tegib olgim keldi shu topda…

SHAROFAT. Qari, sasig‘on-bijigan Hoji bobo bo‘lmasa, sizga ham birorta o‘shang‘a o‘xshag‘on ko‘hlik chiqib qoladi.

KUMRI. Qo‘ying, aylanay, o‘sha Hoji bobo o‘lgurni gapirmang, yuragim siqilib ketadi… (Naridan qo‘shiq ovozi borgan sari yaqinlashib kela boshlaydi).

PATTI. Ana, shaharliklar bilan muvallim pochcham shu yoqqa kelayotibdirlar. Orqaea Rahima xolam ham bor. Ana, Zokirjon bilan otangiz ham qo‘shildi,

KUMRI. Endi saylov boshlanadi shekillik, biz qochayliq (Yuzlarini berkitib qochadilar).

(1-2 daqiqa fonarlar o‘chadi. Supacha ustida rayosatustolida majlisrayosati o‘tirg‘on bo‘ladi. Orada xola, Muvallim, Xasanboy, Xushnazar, yana bir necha batrakdehqonlar, komsomollar, Rais, komissiya aʼzosi, “markazli” Sodiqov, pastda pastda boshqa Rustam aka, Zokirjon, Azimjon kimorboz, masjid so‘fisi, yana 1-2 kishi)

SODIQOV. (o‘rnidan turg‘on qo‘ng‘iroq chaladi. So‘ngra kulib turib so‘zlaydi). Batrak, qo‘shchi, dehqon o‘rtoqlar! Bu majlisni olib bormoq uchun saylag‘on rayosat hayʼatingiz o‘z joyig‘a o‘tirdi. Men sizni Markaz ismidan qattiq olqishlab turib deymanki, yashang, mehnatkash o‘rtoqlar, rayosat hayʼatiga asil kambag‘allarni va toza odamlarni bilib sayladingiz! (Kuchli olqish, burung‘i hayьat kuchsiz qo‘l urishar…) Bu hurmatli jamiyat, yaʼni rayosat hayʼati majlisning doimiy raisligiga meni sayladi va… (katta olkish) va… shu bilan o‘zining ishonchini bildirdi. O‘sha ishonchni joyig‘a qo‘ymoqqa sizning xuzuringizda so‘z beraman! O‘rtoqlar! Ro‘znomamizda yolg‘iz ikkita masala bor. Biri – eski ijroqo‘mning hisobi, ikkinchisi — saylov. Agar ruxsat bersangiz, 6u yozda, issiq kunda gapni va rasmiyatni ko‘p cho‘zmasdan to‘ppa-to‘g‘ri ishga o‘ta qolsag‘u saylovni tezroq o‘tkazib, hammamiz o‘z ishimizga tarqalsaq! Nima deysiz?

OVOZLAR. Maʼqul! Maʼqul!

SODIQOV. O‘rtoqlar! Hozir burung‘i ijroqo‘mning ishlari xususida hisob eshitamiz. Bu xususda birinchi so‘z ijroko‘m raisi Rustam akamizga beriladi (u yerdan-bu yerdan kuchsiz bir chapak).

RUSTAM. (so‘qurlarcha yurish bilan mezanaga chiqadi. Biroz xo‘mrayib qarab turadi. So‘ngra boshlaydi). Bu ish qiziq bo‘ldi. Birdan komissiya kelib qoldi. Birdan saylov! Nima bu azbaroyi xudo!.. (Rayosatdagilar kulishib o‘tirarlar). Hali boshqa yurtlarda saylov yo‘q. Nimaga bizga keldi? Ye bizning yurtimiz markazmi? Unday desa, Markazning saylovi hammadan keyin bo‘ladi (Sodiqovga) Ros! Hali sen hisob berdingmi?

SODIQOV. Ha, ijroqo‘mdagi qog‘oz ishlaringizga hisob berasiz.

AZIMJON. (joyida), Bu xom kalla nimalar deb o‘tiribdir, Zokirjon?

ZOKIRJON. Aytaturg‘on gaplarni shuncha tayinlab, gapirib, o‘rgatib chiqarsam ham yana o‘z bilganini qildi-ya! Voy hayvon-ey!.. (Asabiyat ko‘riladi).

AZIMJON. Bu o‘zi shundoq xom kalla-da!

RUSTAM. Hisob degan narsa juda ko‘p yuborildi. Rayonga, shaharga, marqazga! barmoq bosa berib, barmog‘i yeyilib ketdi. Nima, bu azbaroyi xudo? Endi o‘zimizni dehqonlarg‘a ham hisob berib o‘tiramanmi?. Ie, qo‘ying!..

SODIQOV. Dehqonlar sizni saylag‘on! Ular sizning xo‘jayiningiz!

JO‘RA. (bir burchakdan). Yo‘g’-ey, dehqonlar bu xo‘jayinni xo‘jayin deyishadir-ku!

AZIMJON. Ha, ros, xom kalla!

SODIQOV. Dehqonlar sizni saylag‘on! Ular sizning xo‘jayiningiz!

JO‘RA (bir burchakdan). yo‘g’-ey, dehqonlar bu xo‘jayinni xo‘jayin deyishadir-ku!

AZIMJON. Ha, ras, xom, kalla!

SODIQOV. Yo‘q, birodarlar! Saylang‘an xo‘jayin emas, saylag‘on xo‘jayin bo‘ladi!..

RUSTAM. Xo‘jayinliq bilan ishim yo‘q. Kim xo‘jayin bo‘lar ekan, hali ko‘ramiz! Bu ishlarni bir-ikkita ig‘vogar qilib yotibdi! Taniyman hammasini! Saylov o‘tsin hammasining yetti pushtini ko‘rsatib qo‘yay…

SODIQOV (qo‘ng‘iroq chaladi). Rustam aka, hisobdan gapiring!..

RUSTAM. Men hisob o‘qug‘on emasman! Bo‘libdir! Hisob darkor bo‘lsa — ana mirzam (chaqiradi). Zokirjon! Gapirib tashla, uka!.. (Tushib ketadi, hamma hayron).

SODIQOV. Rustam aka!

RUSTAM (buralib). Tag‘in nima deysanlar?

SODIQOV. Hisobni qilasizmi-yo‘qmi?.

RUSTAM. Ie, mirzam qiladi dedim-ku!.. «Ha» deb so‘rayverasanmi?

AZIMJON. Yemon gap yuqmas xom kalla ekan-da!

SODIQOV. Ijroko‘m hisobini tugatmak uchun o‘rtoq Zokirjonga so‘z beriladi (Rustam, Azimjon, yana bir-ikki kishi qarsak uradi).

ZOKIRJON (chiqadi, mo‘ylovini bir-ikki dafʼa buraydi, so‘ng boshlaydi). O‘rtoqlar! Mne prejde chem gapga kirishmasdan, bir nedorozumenieni anglatib o‘tay. Aslida selьsovetning otcheti bo‘yicha dokladchik men emas, a 6u o‘rtoqlarimiz namerenno, konechno so‘zni Rustam akamga berdilar. U odam podgotovitsya qilmag‘on – bir, gapirishni bilmaydi – ikki, bezgramotniy odam – uch, so‘qirlik xarakteri bor – to‘rt, juda yomon nervniy – besh! ь

MUALLIM. Ijroko‘m raisligiga juda bop kishi ekan-da bo‘lmasa! (Rais qo‘ng‘iroq chaladi).

ZOKIRJON. Siz tek o‘tiring! Vь1 molchite. Bidamiz, siz shunday poxodkalar bilan borib-borib Rustam akaning o‘rnig‘a o‘tirm^oqchi bo‘lasiz! Ko‘ramiz o‘rtoq!

SODIQOV. Hisobdan gapiring o‘rtoq!

ZOKIRJON. Maorifdan chiqqan geroylar doklad qildirg‘oni qo‘ymasa nima qilay? O‘rtoq rais, siz prejde vsego ularni poryadokga chaqiring!.. (jim). Ha, o‘rtoqlar, shunday! Asl dokladchik men edim, mana men endi dokladg‘a kirishaman… Vo pervыx o‘rtoqlar, qishloq, eto derevnya…

Bo‘lak: 3-“Muzokaralar”

(1-2 daqiqa fonar o‘chadi, yana yonadi. Mezanada muallim)

MUALLIM. Shundai, o‘rtoqlar! Bizda ijroqum degan, hukumat degan narsa yo‘q zdi. Bizda yolg‘iz qimorbozlar, boshkesaryaar, yeri ko‘p boylar, po‘rdoq boybachchalar, xotin-qiz dushmanlari, ozodlik yovlari bor edilar… Ular, bir to‘da bo‘lib uyushib…

SODIQOV. O‘rtoq Abdilahadjon! Vaqtingiz o‘tib ketdi. So‘zingizni to‘xtating, bo‘lmasa o‘zim to‘xtatishga majbur bo‘laman!

MUALLIM. Hozir tugataman! Hozir!

OVOZ (pastdan). Zokirjon uch soat gapirdi, muni yarim soat ham gapirtirmaysizmi?

ZOKIRJON. U dokladchi emas.

AZIMJON (ovozg‘a). Tek o‘tir sen, xom kalla!..

OVOZ. O‘zing xom kalla!..

SODIQOV O‘rtoqlar! Muallim o‘rtoqqa so‘zini tugatish uchun yana vaqt beramizmi?

OVOZLAR. Berilsin! Berilsin! Gapirsin! Hammasi haq gaplar. Ros aytadi 6u yigit!

SODIQOV. Gapiring, o‘rtoq Abdilahad!

MUALLIM. Men o‘zim ham gapirib bo‘ldim. Yolg‘iz shunigina demoqchimanki, oldimizda yer islohati kabi katta va og‘ir bir masala turibdir. Unday qiyin masalalarning holini qimorbozlarg‘a topshirib bo‘lmaydi. O‘rtoqlar! Men bo‘ldim! (Kuchli olqishlar).

AZIMJON.. Shoshmay tur, sen tirrancha. Biznikilarga navbat kelganda sen xom kallalarning adabini beradilar. Zokirjon! Bizdan kim gapiradi?

ZOKIRJON. Juma gapirsa kerak endi. Qani o‘zi?

AZIMJON (qarab). Ko‘rinmaydi (Zokirjonda iztirob)

S0DIQOV. So‘z o‘rtoq Juma Hoshim o‘g‘lig‘a!

OVOZ. Ana endi Juma o‘g‘ri gapirar ekan!

AZIMJON. Ana, Jumaga navbat keldi! (Juma mast, tentiraklab keladi).

ZOKIRJON. Fuv chyort! Bunisi ichib kelibdir!

RUSTAM. O‘shalar ichirishgan!

AZIMJON. O, xom kalla-ey! Mas bo‘lmasa qotirar edi…

ZOKIRJON. Muni gapirtirish yaramaydi (qattig’) Doloy!

RUSTAM. Bu gapirmasin (Rais ko‘ng‘irok chaladi).

AZIMJON. Muning gapini eshitmaymiz!

ZOKIRJON. Gapirmasin!

JUMA. (mezanaga chiqib, bularga xo‘mrayib qarab turadi). Hay, nima deysan sen? Gapirgali qo‘ymaysanmi meni? Dadangning arvoyiga… (To‘xtaydi), arvoyiga… “pata” o‘qib qo‘yaman, ha! Nima qildim men senlarga! (Xalqda kulgi, rayosat hayʼati hayron). O‘zing “yaxshi gapir, bizni maqta!” deb yer-suv, pul berib o‘tirasan-u, endi kelib o‘zingni maqtatqali ham ko‘ymaysanmi?

AZIMJON. Sen massan, xom kalla!

JO‘RA. Masman? Men-a? Bekor aytibsan! O‘zing massan! Shu kichkina qishloqqa ham bitta aroq do‘koni ochib qo‘yibman. Kimning puliga ochildi bu? Senlarning pulingga!.. Xoy, Azimjonboy, sen qancha pul berding, bilasanmi? Bir yarim ming so‘m, Rustam akam, xo‘jayin, ikki ming so‘m berdilar…, Yolg‘onmi? Yolg‘onmi? Yolg‘on de otangning arvoyiga?.. (Tushib Azimjonning yoqasig‘a osiladi. Uni ajratib olib chiqib ketadilar).

SODIQOV. O‘rtoqlar! Sho‘ro saylovini hurmat qilmasdan maslik bilan majlisga kelib, odobsizlik-bezoriliq qilg‘on odamlarg‘a togishli mahkamalar tegishli jazolarini berarlar. Biz bu voqeaga o‘z tomonimizdan taassuf bildirib qo‘yib ishimizni davom etaylik. Muzokorachilardan oxirg‘i so‘z Rahima xolamg‘a (olkishlar, ayniqsa xotin-qizlardan, “amaldorlar” orasida asabiyat, besaramjonlik).

RAHIMA (zo‘rg‘a yurib rayosat ustoli yonig‘a keladi). Meni, meni… balanga chiqib gapir demanglar. Shu yerga zo‘rg‘a keldim, shu yerda gapirsam.

OVOZLAR. Ros! Ros!

RAHIMA. Bu qishloqda bo‘lib o‘tgan hangomalarning hammasiga men juda odil guvohman, hammasi ko‘z oldimda bo‘ldi. Bu qishloqda yurish bechorag‘a qanday jabru jafo kelgan bo‘lsa, hammasidan xabarim bor. Nimaga desangiz yurtga yetgan jabru jafolarning hammasi mening erimdan yetdi. Erimdan!

RUSTAM. Bekor aytibsan! (Rais zang chaladi).

RAHIMA. Erim hamma ishni bir qimorbozg‘a, bir boshkesar o‘g‘rig‘a suyanib qildi. Anna o‘sha o‘g‘ri (Azimjonni ko‘rsatadi).

AZIMJON. O‘zing g‘arsan, xom kalla.

RAHIMA. O‘sha gaplarning hammasinibir-bir aytib berib hmmangizni bir yig‘latayin degan edim. Bo‘lmadi. Er o‘lgur menga yo‘l qo‘ymadi. Ezilgan yurtni, sho‘rlik dehqonni u yer – bu yerda yoqlab turar edim, erimdan o‘lgudek tayoq yedim, manashu holg‘a tushdim! Yolg‘on! Yolg‘on! Ishonmang dehqonlar! Erim sizga desaki, buni urg‘on qimorbozlar, deb, ishonmang! O‘zi qimorboz, do‘sti qimorboz! O‘zi urdi meni!.. Bas endi, men gapirmayman! Sizlardan birgina iltimosim bor: burunlari xotin kishini odam demas edingiz… Men o‘zim xam o‘zimni yarim odam deb yurgan edim… Oxirda, bu zamong‘a kelib “Qo‘shchi”g‘a saylandim. Foydasi ham bo‘ldi, natijasi ham ko‘rildi. Demak xotinlar xam odam ekanlar! Endi sizdan iltimosim shugina: xotin qam odam, uni qimorboz va o‘g‘ri amaldorlarning changalidan qutqaring! Qutqaring! Qutqar…ing… (kursiga o‘tirib qoladi).

Bo‘lak: 4-“Natija”

(1-2 daqiqa fonar o‘chib turadi. So‘ngra yana yonadi. Xalq o‘rnidan turg‘on, u yoq-bu yoqqa yurg‘on, g‘avur-g‘uvur gap). (Bir chekkada)

I-DEHQON. Bizning Rustam aka ro‘yxatga kirmay qoldi-a?

UNISI. Zokirjon-chi, Zokirjon! Zokirjonni aytgil!

I-DEHQON. Azimjon qimorboz ham saylanmadi.

I-DEHQON. Xo‘jay inlarning hamma tortg‘on rejalari unmadi endi.

IV-DEHQON. Reja qoldimi ularda!.. Rasvo bo‘lishdi.

II-DEHQON. Ishongan tog‘lari Jumamidi? Nima qildi?

I-DEHQON. Sharmandalar qildi lekin!

IV-DEHQON. Qani o‘zi!

I-DEHQON. Qamab qo‘ydilar!

IV-DEHQON. Juda yaxshi bo‘libdir!

I-DEHQON. Shunda-yu, qarzdan qutilolmadiq-da.

IV-DEHQON. Bilagimizda kuchimiz bor, uzib yuboramiz…

YUNIS. O‘zimizga yer-suv tegadi deding-ku!

I-DEHQON. Unday bo‘lsa… (Yana bir chekkada).

I-XOTIN. Yigit o‘lgur Jumani qarang! Shu yerda ham yomonliq qildi-a!

QUMRI. Voy, yerlar yutsin uni! Unga tekkandan o‘lgan yaxshi emasmi?

PATTI. Voy o‘zingizning Hoji bobongiz undan yaxshimi?

QUMRI. Voy aylanay, u o‘lgur aroq ichmaydi, og‘zi sassiq emas. Undan keyin erta-indin o‘lib ketadi… Boshqa bittaga tegib olaman!

SHAROFAT. Qo‘ying, gapirmang! Sizni olmasdan burun go‘rlarga kirsin, ilohim!

QUMRI. Aylanay sizdan, keling o‘sha shirin tilingizdan bir o‘pib olay! Abdilahadjon uchun…

SHAROFAT. Qo‘ying o‘shani, gapirmang!

QUMRI. Voy aylanay, uning gaplarini ko‘rdingizmi? Bir osh pishguncha gapirdi. Hamma jim bo‘lib, “churq” etmasdan eshitdi. Yurtning hama gaplarini bilib yurar ekan-da. Otanggizning o‘rnig‘a o‘shani saylamasmikan?

SHAROFAT. Boya majlisda aytsangiz bo‘lmasmidi?

QUMRI. Voy, bizlar aytsak ham bo‘la beradimi?

SHAROFAT. Buvim aytdi-ku…

QUMRI. Buvingiz boshqa-da. Biz bilan birmidi? U amaldor…

SHAROFAT. Bularning zakunida bo‘la berar ekan… Eri-xotin bir dedi…

QO‘MRI. Yaxshi zakun ekan bo‘lmasa…

PATTI. Ana kattalar kelishib yotibdirlar (Yuzlarini yopib chekinadilar).

(Rayosat joyig‘a Abdilahad, Sodiqov, Hasanboy, Egamberdi, Xushnazar, Bo‘ta, komsomol bolalar, bir necha qo‘shchi va batraklar, so‘ngra 2-3 xotin, Jo‘ra chiqadilar. Hammalari ustol tegrasida tek turadilar).

SODIQOV. (Rayosatning joyig‘a kelib zang chaladi. Yana boyog‘iday kelib turadi). O‘rtoqlar! Yaqin kelinglar! (Hamma siqishib keladi) Saylov tamom bo‘lib, Sho‘ro saylanib o‘tsa ham tarqalmasdan yangi Sho‘ro majlisining natijasini kutib turibsiz. Muning sababiga biz yaxshi tushunamiz. Albatta, siz hozirdan bilmak istaysizkim, sizning eʼtimod qilib topshirg‘on ishlaringizni bir prasan ham bajara olmag‘an Rustam akaning o‘rnig‘a kim saylandi deb sizning bu qiziqishingiz to‘g‘ri. Ijroqum raisi butun idora ishlari uchun javobgar bir odam. Shu uchun uni bilib saylamoq kerak. O‘tgan safar nima uchundir bilmasdan Rustam akaga o‘xshag‘on so‘qir, boyvacha, omi va johil boylarni, Zokirjong‘a o‘xshag‘on burung‘i mingboshilarning mirzolarini, Azimjon akaga o‘xshag‘on qimorboz, boy o‘g‘illarini saylag‘on bo‘lsangiz… Bu safar toza ko‘ngilli kambag‘allar, qo‘shchilar, batraklarni, yosh va g‘ayratli komsomollarni, jamoat ishlarini har narsadan ortiq ko‘raturg‘on sog‘lom fikrli muallimlarni, yangi turmushqa qadam qo‘yib kelayotg‘on ozod xotin-qizlarni, umr bo‘yi xizmatdan boshi chiqmagan qorollarni sayladingiz! Endi men yangi ijroqumni doim ish qilaturg‘on uch aʼzosini sizga tanitay, munga o‘zingiz ham juda intizor bo‘ldingiz. Mana: ijroqumning yangi raisi – O‘sha Rustam akaning xotini rahima xola (Olqish, rahima xolani taqdim qiladilar) Uning noibi sizning qadron do‘stingiz, qirq yilliq mehnat kahramoni Jo‘raboy Azim o‘g‘li (Olqish, taqdim) Sarkotib: yosh kuchlardan komsomol muallim G‘ani Sobir o‘g‘li! (Olkish, taqdim) Boshqalar aьzo! (Olqish, taqdim),

(Parda tushadi)$kitap$, 1980) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zamona-xotini', 'uz', 3, $kitap$To‘rtinchi parda$kitap$, $kitap$(Ikki ko‘rmnishda)

ARALASHUVCHILAR:

AZIMJON qimorboz.
TUXTASIN bo‘rdoq. Uning o‘g‘li.
ZOKIRJON.
RUSTAM aka.
I va II – xotinlar, shaharlik buzuqlar.
Xizmatkor bola.
Sodda dehqon. O‘rta yashar, arzga kelgan.
Yosh yigit. Deqqon bola, ish bilan kelgan.
MIRZA. G‘ani Sobir o‘g‘li.
RAHIMA xola.
MATXOLIK boy, novcha, aqmoq, buzuq odam.
RUSTAM aka.
Militsioner yigit.
ADHAMJON.

TO‘RTINCHI PARDA

BIRINCHI KO‘RINISH

“Alamzadalar”…

Azimjon akaning tashqarisi. Sahn. Katta supa. Yonida mo‘miqqa o‘tqizilgan chiroq, supa ustiga ko‘rpa-to‘shak solingan, bolishlar ko‘yilg‘on. Dasturxonda turli yemaklar… Kechasi xuptondan kechrak. Supada Azimjon bilan o‘g‘li To‘xtasin o‘tiradilar. Yosh bir yigit choy quyib o‘tiradi.

Majlis: 1

Azimjon, To‘xtasin, bola

TO‘XTASIN. Ayb o‘zingizda, ota, ayb o‘zingizda.

AZIMJON. Bekor aytibsan, xom kalla. Bekor…

TO‘XTASIN. Hammani “xom kalla” deysiz, aslida o‘zingiz xom kallasiz.

AZIMJON. Bay, bay, bay… Kishi o‘z otasig‘a ham shunaqa gap qiladimi, xom kalla?

TO‘XTASIN, Rustam akaning qizi endi qo‘ldan chiqdi. Munga kim sabab bo‘ldi?..

AZIMJON. Zamon sabab bo‘ldi, xom kalla, zamon! Zamonaning oxiri sabab bo‘ldi…

TO‘XTASIN. Bekor aytibsiz, o‘zingiz sabab bo‘ldingiz! O‘zingiz!..

AZIMJON (achchig‘lanib) Hay, xom kalla! Nimaga men sabab bo‘laman?..

TO‘XTASIN. Siz uxladingiz! Harakat qilmadingiz! Rustam akani ko‘rsatishlariga ishondingiz!.. Siz!..

AZIMJON. Astag‘firulloh!.. Bu nima do‘q, oh xom kalla?! Kimga do‘q?! (Tiz cho‘nib qarshisig‘z o‘tiradi).

TO‘XTASIN. Senga!.. Senga do‘q!! Senga!.. (Bu ham tiz cho‘kib qarshisig‘a o‘tiradi).

AZIMJON. Hay bola, menga o‘shqurmag‘il. Mening odatim yomon! Bir urib og‘darib qo‘yaman men!… Ha!

TO‘XTASIN. Kim ag‘daradi? Senmi? Menmi? Otam bo‘lsang ham sendan qo‘rqa- turg‘on odam yo‘q!..

AZIMJON. Astag‘firullox!… Hay, hay deyman! (Yoqasidan silkiydi) O‘sha buzuqni sen haromiga olib beraman, deb qo‘limdan kelganini qildim-ku! Yana nima deysan?

TO‘XTASIN. Uni menga olib beraman, deb sira harakat qilg‘oningiz yo‘q! Yurtning amaldori Rustamboyg‘a quda bo‘laman, deb harakat qildingiz! Bilaman! Mana, ol endi, katta amaldor bilan quda bo‘ldingiz! Erta-indin “islahat” degani kelar emish, qutqarib olsin o‘sha Rustam boying!.. Yerlaringni batraklarg‘a bo‘lib-bo‘lib bersa ko‘rarsan Rustam akangni! Ko‘rarsan Zokirjoningni! Mushtingga ishongansan, sen ahmoq!..

AZIMJON. Hay, menga qara! “Islohat” kelib yer bo‘lsa, mening yerimni bo‘ladimi? Sening yering yo‘qmi? Mening yerlarim seniki emasmi?.. Xom kalla!

TO‘XTASIN. Menga yer kerak emas, olaber yeringni!

AZIMJON. Ha, senga yer kerak emas! Senga ming kishidan qolg‘on sassiq bir buzuq xotin kerak! Muvollimning qo‘ynida yotaberib sasib jiyib ketgan Sharofatni olib bersam bo‘larmidi? Ey barakalla, xom kalla!… Bor, senday o‘g‘lim yo‘q! Endi yerlarimni bodroq oladimi. talqon yeladili-olabersin! G‘amim qolmadi! Sen xom kallaga yer kerak bo‘lmasa, menga ham kerak emas! Men qimordan cho‘tal olsam ham kunimni ko‘rib ketaman!

TO‘XTASIN. Men ham bir ish qilib kun ko‘rib ketarman!

AZIMJON. Sen hech qaerdan kun ko‘rolmaysan! Sen ochqa o‘lasan, xom kalla!

TO‘XTASIN. Nimaga? Nimaga ekan?

AZIMJON. Sen hech bir ishga yaramaysan! Mana shu supaga chiqishqa hansirab qolasan-u, ish qilish osonmi? (Sharpa) Tur o‘rningdan, Rustam akamlar kelishdi.

TO‘XTASIN. Ey, o‘sha Rustam aka deganingni ham vujudiga urib qo‘yay!.. (Turib hansirab chiqadi).

AZIMJON. O‘zingni urib qo‘yishmasin, xom kalla. Ehtiyot bo‘l! (Bolag‘a) Tur, joylarni tuzat (O‘zi tushib ketadi, bola tuzata boshlaydi).

BOLA. Shu ham ota-bola bo‘ldimi endi? Tavba… Ikovining og‘zidan ham it kirib, mushuk chiqadi-ya! U semizi arazlab ketdi, endi… Tavba! Ho‘kuzday gavdasi bilan xuddi yosh bolag‘a o‘xshaydi…

(Azimjon bilan Zokirjon gallashib kiradilar).

Majlis: 2

Azimjon, Zokirjon, bola

ZOKIRJON. Qo‘ying, Rustam akangizni so‘ramang, U yo bitta-yarimtani o‘ldiradi, yo jinni bo‘lib qoladi. Alamiga chiday olmasdan, kim ko‘rinsa, so‘kadi. Ilgari kuni bir-ikkita qishloq bolalarini so‘kkan ekan, ular toza tutib olib urishibdi…

AZIMJON. Tek yursa bo‘lmasmikan? Ko‘cha-ko‘yda “ayuxannos” tortib, so‘kib yurishda nima foyda bor? Qo‘lingdan kelsa, xilvatda tuzla! Xilvatta, ey xom kalla!..

ZOKIRJON. Endi xilvatning ham foydasi yo‘q. Tuzlasa bittani tuzlar, ikkinchisini tuzlar… Qolg‘onlari ishini qilib ketaveradi. Qaytag‘a odam o‘zingni nobud qilasan.

AZIMJON. Shoshma, Zokirjon! Aroq ichasanmi, bo‘zami yo toza qimiz bor, undan ichasanmi?

ZOKIRJON. Aroq, bo‘za degan narsalar odamni kayf qildiradi. Kayf bo‘lg‘onda bitta-yarimta nozanin bo‘lmasa bo‘lmaydi… Qimiz beravering… (Bola turib chiqadi).

AZIMJON. (o‘ylab). Nozaninning ham maslahati topilib qoladi, xom kalla.

ZOKIRJON (sirli). Bormi?

AZIMJON. Birovnikida bittasi bor, yotibdi. Sen bir enlik xat yozsang, bolani yuborib ko‘raman.

ZOKIRJON. Kimga?

AZIMJON. Yoz, ol qalamingni, Qurbonali hojiga yozasan, xom kalla. Unikida ikkita shaharlik tannoz uch kundan beri yotibdir…

ZOKIRJON (xursand), Qanday qilib? (Qalam, kog‘oz oladi).

AZIMJON. Shaharda ularni qisg‘ong‘a o‘xshaydi… Bu yerga chiqibdirlar… Qurbonali hojining ana bu Abdulhay degan xom kalla o‘g‘li, shaharlik, bir bazzoz bilan birga soyavon aravada olib chiqibdir…

ZOKIRJON. Shaharlik bazzoz bo‘lsa, Abdulhay o‘zi bo‘lsa… Qanday qilib yozamiz?

AZIMJ0N. Shaharlik bazzoz kecha qaytib ketdi, xom kalla. Abdulhay o‘zi chorbozarda, hojining o‘zi qari odam, xursan qilolmay yotibdir… Yozayotibsanmi? Shoshma! O‘z otingdan yozma, muvollimning otidan yoz (Yaxshi bo‘ladi, xom kala! Muvollim hozir amaldor, “jon” deb yuboradi.

ZOKIRJON. Bu yaxshi fikrku-ya, lekin muallimning xatig‘a o‘xshata olarmikanman? Shoshmang! (yonidan bir xat oladi) Shoshmang, shoshmang! Qani ko‘raylik (Yoza boshlaydi). “Hurmatli Qurbonali boyg‘a. Salom… Ijraqum rayosat aʼzosi muallim Abdilahad jondan yetib maʼlum bo‘lsinkim, havlingizdagi shaharlik mehmonlarni mana shu xatni olib borg‘an boladan jo‘natib yuborg‘aysiz. Aks holda javobgar bo‘lasiz, deb Abdilahad qo‘lim qo‘ydim”. Bo‘ldi, mang! Originalniy bo‘ldi! Muallimning xatig‘a ancha o‘xshadi. U chol muni bilmaydi.

AZIMJON. Ketidan g‘alati tomoshalar ham chiqadi, xom kalla! Bu xatni hojidan qaytarib olib, gazetga yuborasan! Oladimi?

ZOKIRJON. Oladimi-ya? Oldirish kerak. Shunaqa ishlardan 4-5 ta bo‘lsa, yana bir komissiya yana, bir saylov-da…

AZIMJON. (bolaga). .Ha, anavi katta havli bilan o‘tib Qurbonali hojig‘a mana bu xatni ber. Mehmonlarini senga qo‘shadi, yetalab kelasan, xom kalla! Tuzukmi? Havlidan olib o‘t! “Kimlar chaqirdi?” deb so‘rasa, “yurtning ulug‘lari” degin… Ishondingmi, xom kalla?

Majlis: 3

Azimjon, Zokirjon

AZIMJON. Ish sara bo‘ldi, xom kalla. Aroqni olib chiqa beraymi?

ZOKIRJON. Bo‘ladi. Shoshmang, bitta-yarimta qimiz ichib turay… Xo‘jayin kelsin. Haligilar ham kelishsin,

AZIMJON. U Rustam xom kallang keladimi? Yo‘qmi?

ZOKIRJON. Albatta keladi. U guzarda qolib edi.

AZIMJON. Shu Rustaming, xom kalla, o‘zini bekordan-bekorga urintiradi. Amaldan tushgan bo‘lsa, hali-hozir yerlarini ekdirib yeb yotibdimi? Xudoga shukr 1-2 yuz tanob yeri bor. Qo‘sh ho‘kizlari bor. Chorakorlari bor (Qimiz beradi).

ZOKIRJON. Unaqa behuda so‘kishlaring o‘rnig‘a shu kundan harakat qilib, o‘sha chorakorlarning ko‘nglini olmoq lozim edi. Yer o‘shalarga qolsa ham xo‘jayin to‘q yurardi. (Qimiz ichadi).

AZIMJON. Ha, albatta (Sharpa). Birov keldi (qarab) Rustamning o‘zi… (Turib chiqadi. Bir ozdan so‘ng Rustam bilan kiradi). Ha, Zokirjon ham shu yerda, seni kutib o‘tiribdir, xom kalla!

Majlis: 4

Azimjon, Rustam, Zokirjon

ZOKIRJON (o‘rnidan turib). Ha, xo‘jayin. Keldingizmi? (Rustam jim) Qani, bu yoqqa o‘tiring! (Rustam jim, bir chekkaga o‘tiradi) Xo‘jayin, bu yoqqa o‘tiring!

RUSTAM. O‘tiraber.

AZIMJON. Ko‘p g‘am torta berma, Rustam. O‘t bu yoqqa, to‘rga (Rustam jim) Bu nima qilganing, xom kalla!

ZOKIRJON. (Azimjonni imlab chaqiradi). Tez aroqni olib chiqing, ana ular kelguncha xo‘jayinni tayyor qilmasaq bo‘lmaydi. Shunday o‘tirib olsa, bazm buziladi (Azimjon tezda ketadi) Xo‘jayin! Yuqoriroq o‘tiring. O‘zingizni “ha” deb urintiraberishingizdan nima foyda chiqadi? Dunyoning ishi shu-da.

RUSTAM. Ey, dunyongizning yetib borg‘on joyig‘a!.. Dunyo emish! Olaber dunyo kerak bo‘lsa! (Azimjon indamasdan kirib, aroqni Zokirjonga beradi).

ZOKIRJON. Xo‘jayin, mana muni iching. Ko‘nglingiz ochiladi.

RUSTAM. (biroz olmay turadi-da, so‘ngra birdan oladi) Mayli, ber, hozir mundan boshqa do‘stim qolmadi… (Ichadi) Yana ber! Beraver endi (Bir-bir ketin 3-4 piyolani ichadi) Uf! … Yeydig‘on narsang bormi, hoy xunpar! (Azimjonga)

AZIMJON. Nima xohlaysan, Rustam?

RUSTAM. (Dasturxon yonig‘a cho‘ziladi). Olib kelaber topg‘aningni, Zokir! Ko‘zidan! Nima xohlag‘animni bilasanmi?

ZOKIRJON. Bilaman, ho‘jayin!

RUSTAM. Aroq topgan xunpar narigisini ham topadi-da (Birdan qattig’) Yo‘qmi?

ZOKIRJON. Unisini uy egasi biladi-da, xo‘jayin!

RUSTAM. O‘chir chirog‘ni! Eyg xunparlar, deyman!

AZIMJON. Chirog‘ yoqilg‘on emas, Rustam!

RUSTAM. Nimaga bo‘lmasa, o‘zing ichmaysan?

AZIMJON. Men ham ichayotibman, xom kalla!

RUSTAM. Zokir! Agar shu kechag‘a ov topg‘on kishi narigisini ham topmasa, o‘zining ichkarisidan bittasini sudrab chiqamiz!

AZIMJON. (bir olayib oladi) Ha, bo‘libdir! Rahimani olib kelamiz!

RUSTAM. (musht bilan Zokirjonni uradi kattig’). Gapirma uni!.. O‘ldirib tashlayman!… Uv!.. Ber oqidan! Oqidan ber!..

AZIMJON. (mast bo‘la boshlaydi). Endi so‘z… endi… so‘z…

ZOKIRJON. (mast). Endi so‘z… Ijroqum hisobini… hisobini tinglamoq uchun… dokladchik… starshiy aksakal… podumaeshь!… Rustamboy Dostonboy o‘g‘lig‘a… Doston tovarish, vinovat, vinovat t.e. Baev gapiroladi…, nu govori Rostanbaev… Hisob… Hisob…

RUSTAM. Hisobingning otasining arvoyiga…

(Ko‘shiq)

Quchog‘ingga kirmay dod deysan,

Do‘lanam, shoxim hoy-hoy!..

Hoy, hoy, hoy…

Quchog‘ingda… Sharofat… dod, voy!..

RUSTAM. (patnisga mushti bilan urib baqiradi, Qani Sharofat!.. Sharofat!.. Pichog‘imni ber!.. Ber pichog‘imni;.. (Yonidan pichog‘ini oladi) Sharofat!.. Sharofat!..

ZOKIRJOK. O… Sharofat! Muvollimning quchog‘ida… Sharofat, milыy moy Sharofat!..

RUSTAM. (pichoq bilan boshig‘a uradi). Mana Sharofat! Mana!.. Ol!.. (Bola bilan ikki paranjili xotin kirib keladi)

Majlis: 5

Burungilari, ikki xotin, bola

BOLA. (kirib). Mana, mehmonlar kelishdi! (Jim)

I –XOTIN. (kirib). Voy o‘la qolay!

II-XOTIN. (kirib). Voy, bu nimasi! Men bu yerda turolmaymai, ketaman!

I-XOTIN. Shoshma! Nimadan qo‘rqding? Mas odamlar! Nimasidan qo‘rqasan?.

II-XOTIN. Pichog‘ini qara! Bolishni teshib ketibdir.

I-XOTIN. Bo‘lsa bo‘lar. Unaqa ishlarni kam ko‘rganmizmi! Bolishg‘a botg‘on pichoq odamga botmaydi. Shoshma, u pichoqni olib berkitib qo‘yamiz! Hali, bola, bor pichog‘ni olib berkitib qo‘y! (Bola borib oladi).

AZIMJON. Kimsan?

BOLA. Men mehmonlarni olib keldim (pastga tushib pichog‘ni yerga tashlaydi).

AZIMJON. Mehmonlar? (Qaraydi) Kelinglar! (Rustamlarga) Tur, hoy, Rustam! Turing, Zokirjon! Tur, hoy xom kallalar! Mehmon keldi!

RUSTAM. (boshini ko‘tarib). Mehmon! Qani?

ZOKIRJON. (o‘rnidan turib indamasdan mehmonlarg‘a qarab boradi). Assalom aleykum! (Egilib salom qiladi. Xotinlar kuladilar. To ularning yonig‘a borguncha o‘ndan ko‘p-taʼzim bilan salom qiladi). Keling, oyimlar! Hush kelibsiz! Ko‘zingizdan akangiz, hammangizning!.. Qani yuring! (Etalab olib chiqib, 1-xotinni Rustam akaning yonig‘a o‘tqazadi). O‘tiring, ko‘zidan! Bu kishi bizning xo‘jayinimiz… Katta amaldor… (Ikkinchisini o‘z oldig‘a o‘tirg‘izadi). Siz, ko‘zlaridan… men bilan o‘tirasiz. Kayf qilamiz! Bazm qilamiz! Ishrat!.. Azimjon! Sen xizmat qil! Olib chiq kabobingni! Bo‘l! (Azimjon hayron, qotib turadi, bola chiqadi) Bor, dedim!.. (Sekin tusha boshlaydi) Tez bo‘l!..

AZIMJON. Bola, ho bola! Qaerdasan? Bola, bola!..

RUSTAM. Hoy, kim bor?.. Ko‘nglim o‘rtanadi!..

Quchog‘ingga kirmay turib dod deysan (ey yor-yorlarim)

Quchog‘imni ochib qo‘ydim, kelsang-chi (ey yor-yorlarim)

I-XOTIN. Voy, bu nimasi, darrovla-ya? Qo‘ying!.. Qo‘yib yuboring!

RUSTAM. Kimsan? (Qarab) Kim? Kim bu? Rahima?… yo‘q… Boshqa! (Mahkam quchoqlaydi).

I-XOTIN. Shoshmang! Shoshmang deyman! Tanishaylik… Biroz gaplashaylik… Nima bu birdaniga osilish?

RUSTAM. (o‘pib yuborib dastarxondan bir narsa oladi-da yendi… Yana bir narsa olib xoting‘a beradi) Mang… Men Rustam Dostonboev… Men selьispolkom. Bildingizmi? Mana, tanishdik… Siz kimsiz?

I-XOTIN. Men mehmonman.

RUSTAM, Qaerlik mehmon?

I-XOTIN. Shaharlik.

RUSTAM. Shaharlik? O!.. Aylanib ketay shaharlik bo‘lsangiz! Shaharlikka qurbon bo‘lsin qishloqi-ey… (Yor-yorlarim)

(Elkasiga qo‘lini tashlaydi) Ayting! Ayting! (Bu orada Zokirjon ikkinchi xotinga 1-2 piyola ichirgan bo‘ladi).

II -xotin (qo‘lidag‘i piyolani 1-ichiga uzatib). Ma, manavuni ich!

I-XOTIN. Sen o‘zing ichdingmi?

II-XOTIN. Men uchtani ichdim…

I-XOTIN (olib ichadi). Quy bo‘lmasa, menga ham! (Yana ikkitani ichadi) Quy, sendan qolsam jalab bo‘lay… (Yana birini ichadi.)

II-XOTIN (bir piyola mayni o‘rnidan turib kelib, Rustam akaga tutadi). Qani, taqsir, ichsinlar!

RUSTAM (unga qarab). Qaydan! Kimsiz o‘zingiz?

II-XOTIN. Mehmon!

RUSTAM. Mehmon! Buningiz ham mehmon! Siz ham mehmon! Shoshmang! (Dam unga, dam bunga qaraydi-da, mayni tez olib ichadi. So‘ngra piyolani yerga tashlab, ikkinchiga osiladi. Uni yorga yotqizadi. Zokirjon irg‘ib o‘rnidan turadi-da, Rustam akaga osiladi, kuchi yetmaydi, birinchi xotin bilan birga tortib turg‘izadi. So‘ngra ikkinchini o‘zi bilan bir cheknaga ketadi. Rustam o‘rnidan turib, tez boradi-da, Zokirjoini bir tepib, supadan ag‘daradi, so‘ngra o‘zi ikkinchi xoting‘a yopishadi. Zokirjon ungacha turib kelib, Rustam akaga yopishadi. Rustam uni mahkam kuchoqlab yerga yotqizadi, so‘ngra tizzalarini uning ko‘ksiga qo‘yib turib, Zokirjonni bug‘adi. Zokirjon “hiq-hiq” qilib tipirchilanib, titrab-qimirlab tek bo‘ladi. Xotinlar bir chekada qo‘rqib turadilar. Rustam ak o‘rnidan turadi-da, sekin xotinlarg‘a qarab yura boshlaydi. Xotinlar zinadan yugirib tushib qochadilar. Rustam aka quvalamoq uchun zinadan yugurib tushmakchi-da, “gurs” etib pastga yiqiladi. Sahna shu bo‘yicha biroz bo‘sh qoladi. Birozdan so‘ng ichkaridan “dod” ovozlari chiqadi. So‘kishlar, baqirg‘on tovushlar eshitiladi. So‘ngra oyoq sharpasi kelib, sahnaga yugurganicha Azimjon aka kelib chikadi, uning yaktaklari yirtilg‘on, baьzi joylari qon, Orkasidan ko‘lida pichoq, xalloslab To‘xtasin chikadi-da, zinaning yonida Azimjon akaga pichoq soladi. U ham gursippab yiqiladi. Bir chekkadan haligi II-xotinning boshi ko‘rinadi. To‘xtasin ularga qarab qo‘rqinch kepatada tikilib koladi).

(Parda tushadi).

TO‘RTINCHI PARDA

IKKINCHI KO‘RINISH

SO‘NGGI UCHRASHISH

Jamoa ijroqo‘mining binosi. Eski mehmonxona mahkamaga aylantirilgan. Duvolda rahbarlarning suratlari. Turli plakatlar, baʼzilari ko‘chib ketib osilib qolg‘on… Duvolg‘a suyalgan bir bayroq ham turibdi. Bir burchakda bir bog‘ “isiriq” ham bor… Bir ustol raisga, bir ustol mirzaga. Ikkalasi ham g‘oyat sodda ustollar. Ustollar orasida bittadan “tabarat”, bir yoqda kelganlar uchun ikkita uzun “yog‘och esha”.

Rais ustoli ustiga-duvolg‘a xunuk va qo‘pol xat bilan “jamoat ijroqum raisining joylaridur”, mirza ustoli ustiga esa “jamoat ijroqum sarkotib joylaridur” deb lavhalar osilg‘on… Bir necha har xil shiorlar ham bor. Uyda ikki erkak o‘turadi: biri o‘rta yoshlar bir dehqon, maxsichan, yana biri yosh bir yigit, arzga kelganlar.

Majlis: 1.

Arzga kelgan ikki dehqon.

DEHQON. Bolam, bu mahkamaniig mirzasi qaerg‘a ketdi?

YIGIT. Shu yerda, bir ish bilan guzar tomong‘a ketdi. “Siz o‘tirib turing. Hozir kelaman”, deb chiqib ketdi. Kelib qoladi.

DEHQON. Sen qachon kelib eding, bolam?

YIGIT. Men ham sizdan ozg‘ina burun kelganman.

DEHQON. Hali, 2-3 kun yotarmiz, bolam?

IIGIT. Nimaga?

DEHQON. Utgan yil bu mahkamaga bir ishim tushib edi. Uch kun kutib yotg‘onman…

YIGIT. R os, o‘tgan yil shunday edi, endi tuzalib qolg‘on bo‘lar. Yangilar uncha kuttir- maydilar.

DEHQON. Unday bo‘lsa, durust. Biz kambag‘al odam. Ekin-tikinimiz bor. Tez-tez xabar olib turmasak bo‘lmaydi. (Mirza kiradi. Yigit o‘tira beradi Dehqon o‘rnidan turib salom beradi).

Majlis: 2

Mirza, yigit

MIRZA (kulib). O‘tiring, tog‘a. Bu zamonda undaqa o‘rnidan turish yo‘q. Hamma baravar (Dehkon u yoq-bu yoqqa yilanlab qarab, bu nima degani? “Rostmi” deganday qilib yigitga qarab, so‘ngra yigitni o‘tirg‘anini ko‘rgach, sekin o‘tiradi). Xo‘sh, qaysi biringiz avval kelgansiz?

YIGIT. Men.

MIRZA. Ha, ros. Sen avval kelib eding. Yaqin kel bo‘lmasa (Yigitga biroz karab turg‘och) To‘xta, o‘rtoq. Sen-ku yoshsan. Avval mana bu tog‘amni jo‘natib yubormasam bo‘lmaydi.

YIGIT. (bo‘shang). Bo‘ladi.

MIRZA. Ha, shunday bo‘lsin, o‘rtoq. Qani, tog‘a, berirak keling.

YIGIT. Men chiqib, tashqarida suv-puv ichib tursam bo‘ladimi?

MIRZA. Albatta bo‘ladi. Men o‘zim chaqiraman (Sekin chiqadi).

Majlis: 3.

Mirza, dehqon.

MIRZA. Qani, tog‘a, bu yoqqa keling!

DEHQON. (sekin o‘rnidan turadi). Xo‘p, taqsir.

MIRZA. Taqsir demay gapirabering. Taqsir zamoni o‘tib ketdi.

DEHQON. Nima deyin bo‘lmasa, bolam!

MIRZA. Mirza deyavering, mirza.

DEHQON. Xo‘p, eshoni mirza, xo‘p.

MIRZA. Eshoni nimaga kerak, eshon? To‘g‘ri “mirza” deya bersangiz bo‘lmaydimi!

DEHQON. Xo‘p, mulla, xo‘p… Endi biz o‘rg‘onib qolg‘onmiz-da.

MIRZA Xo‘sh, nimaga keldingiz

DEHQON. Jindak arzim bor edi.

MIRZA. Xo‘sh, qani, nima to‘g‘risida?

DEHQON. Zaifam bilan jindak janjalimiz bor edi. Hayr siz bor ekansiz, bu eshoni aminning o‘zlarimikan, deb qo‘rqib kelib edim…

MIRZA. Nimaga u kishidan qo‘rqasiz?

DEHQON. Eshoni amindan…

MIRZA. To‘g‘ri “Rais” deb gapirsangiz-chi! Aminlar zamoni o‘tib ketdi…

DEHQON. Xo‘p, xo‘p eshoni raisdan qo‘rkqanimizning sababi shuki, endi u kishi ham qanday bo‘lg‘onda ham ayol emaslarmi, ayollarning tarafini tutib ketarlarmikan deyman-da.., O‘zimiz kambag‘al bebuzat odammiz. U kishini xursan ham qilolmaymiz. (Sekin). Ozg‘ina bir narsa topib kelib edim, u kishining o‘zlariga bersemmi, yo sizga bersam siz berib qo‘yasizmi? (U yoq-bu yoqka qarab yana ham sekin). Yo… o‘zingiz olib to‘g‘rilab bera qolasizmi?

MIRZA. (qah-qahlab kuladi, dehqon qo‘rqib ketadi). Voy bechora sodda odamlar-ey… Pora qonlaringizgacha singishib ketgan-da… Xayr, mayli, nima qilayliq, asta-sekin kurashib borib yo‘qatamiz-da, ayb sizda emas!

DEHQON. (avval hayron, qo‘rqib turg‘on edi, so‘ng so‘zda sevinadi), Ha, taqsir, bizda ayb yo‘q. Ayb xotinlarda!

MIRZA. Yo‘q, tog‘a, men uni aytganim yo‘q. Arzingiz xotin janjali bo‘lsa, uni raisning o‘ziga aytasiz. Birozdan keyin u ham kelib qoladi. O‘tirib turing…

DEHQON. O‘zingiz to‘g‘rilab bersangiz yaxshi bo‘lar edi, mening ko‘nglim asti ishonmaydi…

MIRZA. Nimaga ishonmaydi? Bizning rayisimiz shunday xotinki, erkak-xotin, yosh-qarini sira ajratmaydi, hammasini bir ko‘radi.

DEHQON. Endi, ishqilib, u ham ayol-da… (Sekin borib burung‘a joyig‘a o‘tiradi. Mirza borib tashqaridan yigitni chaqiradi). Qani, kel, o‘rtoq!

Majlis: 4.

Yigit, dehqon, Mirza

YIGIT. (to‘p-to‘g‘ri ustol yonig‘a borib to‘qtaydi, o‘zini dadil tutadi). Menga “nikoh pata” kerak.

MIRZA. O‘zinggami?

YIGIT. Ha, o‘zimga.

MIRZA (uni xo‘p qarab). Ha durust, o‘ylasak bo‘ladi. Qiz qaerda? Nega u kelmadi?

YIGIT. Necha marta keladi? U bu kun erta bilan kelib olib ketgan…

MIRZA. Bu kun erta bilan? Mening esimda yo‘q. Shoshma, oti nimaydi?

YIGIT. Otini kim biladi, deysiz!

MIRZA. Nimaga bilmaysan?

YIGIT. Onam biladi uni… Odat shu-da!

MIRZA. Bu gaping ham ros. Bizning xalq tug‘ilg‘on yilini ham bilmaydi. Shoshma, daftarni qaray.

YIGIT (shoshib qoladi, so‘ngra o‘zini o‘ylab). Menga qarang! Siz bu kun mahkamada yo‘q bo‘lib ham turdingizmi?

MIRZA. U nima deganingiz?

YIGIT. Ishni tashlab, boshqa biror joyg‘a, jildingizmi deyman?

MIRZA. Ha, erta bilan yo‘q edim. Raisning o‘zi bor edi.

YIGIT. Ha, balli. Qiz o‘shanda kelgan. Ruxsatni ham raisingizdan olib ketgan.

MIRZA (biroz o‘ylab). Xayr, kelganda o‘zi aytar. Otingiz nima?

YIGIT. Otim Matkarim hoji Madrayim o‘g‘li.

MIRZA. Hojimisan? Shunday yosh turib-a?

YIGIT (biroz qovshab oladi). Yo‘q… Yoshlig‘imda amakim bilan borg‘onman…

MIRZA. yoshing?

YIGIT. 22.

MIRZA. (yozib turib). Qo‘l qo‘yishni bilasanmi! YIGIT, Yo‘q.

MIRZA. Barmoq bosasan. Bir so‘m ber.

YIGIT. Mana! (Beradi) Qaerg‘a barmoq bosaman?

MIRZA. Mana bu yerga. (Bosadi), Mana, pattang. (Yigit chiqa boshlaydi). Xotiningga jabr qila ko‘rma! Sho‘ro hukumati unga yo‘l qo‘ymaydi!

YIGIT. (Juda sevingan, chiqa boshlandi). Albatta-albatta. (Qarshidan, Rahima xola kirib qoladi-da, yigitni to‘xtatadi).

Majlis: 5.

Ular, Rahima xola

RAHIMA. (kirib keldi). to‘xta. nima u ko‘lingdag‘i? (yigitning rangi o‘chib ketadi chetadi).

YIGIT. (zo‘rg‘a). Nikoh pattasi…

RAHIMA. Qani, ko‘ray-chi? (Zo‘rg‘a beradi). Nima? Matkarim hoji Madrayim o‘g‘li? 22 yashar? O’?

YIGIT. Men…

RAHIMA. Sen? Ha, o‘g‘ri, muttaham! O‘tur! (Yigit qaltiroq boskon, o‘tiradi. Mirzaga). Siz, yaxshi yigit, surishtirmay-netmay beraverasizmi?

MIRZA. Qizg‘a o‘zingiz beribsiz-ku?

RAHIMA. Qaysi qizg‘a?

MIRZA. Muning olaturg‘on qizig‘a.

RAHIMA. Kim ekan muning olaturg‘on qizi!

MIRZA. O‘zingiz bilasiz.

RAHIMA. Men qaydan bilay? Yozib olg‘on siz emasmisiz? Bu kun men hech kanday qizg‘a “Nikoh patta” berganim yo‘q. Bu – bir, undan keyin men sizning daftar ^ishingizga aralashmoqchi emasman, bu–ikki, uchinchi–bu muttaham, o‘g‘ri Matkarim hoji emas, bu–uch!

MIRZA. Nima deysiz? Bu kim bo‘ldi, bo‘lmasa?

RAHIMA. Bu–bir muttaham, o‘g‘ri! Sizni aldabdir. Ko‘zingizni kattarak oching. So‘rangchi qani mundan: olaturg‘on qizining ismini aytarmikan?

MIRZA. So‘radim, “Bilmayman, onam biladi”, dedi.

RAHIMA. Yolg‘on! Agar aytsa, “siz” “Nikoh patta” bermas edingiz.

MIRZA (hayron). Nega? Nima gap o‘zi bu?

RAHIMA. Qiz–o‘zimizning Qumri. Yaqinda bizning Bo‘tako‘z bilan to‘ylari bo‘laturg‘on…

MIRZA (bo‘ladi). Ha, ha, bilaman! Bilaman!

RAHIMA. Qizning o‘gay onasi uni o‘zining amakisiga–Matkarim hoji degan xasis, baxil, 80 yashar cholg‘a bermakchi edi. Shu niyatlariga yetmak uchun mana bu o‘g‘rini ishga solibdirlar. Shoshmang, men bu bolaning adabginasini beraman! Siz xotin-qizlarni tanimaysiz. Qizlarning ota-onalari boshqa qizni ham o‘z qizlari qilib keltiraberadilar. Shu uchun mundan keyin hech kimga mening ruxsatimdan tashqari “Nikoh patta” bermang! (Hamma hayron).

YIGIT (yig‘lamsirab). Rahima xola, menda ayb yo‘q. Otam boshliq mahallaning hamma kattalari menga osilishib, unamag‘animg‘a ham qo‘ymay yubordilar. Ellikboshi o‘zi “Rahima xolaning yo‘g‘ida kirib mirzasidan qildirib ol”, dedi.

RAHIMA. Bilamiz. Bilamiz. (Mirzaga). Siz ellikboshining, o‘sha mahalla kattalarining, bu muttahamning nomlarini yozib oling. O‘zim to‘g‘rilayman. Tur, borib hammasini aytib ber! (Yigit darrov mirza yonig‘a boradi, ular gallasha boshlaydi. Dehkong‘a). Qani, tog‘a, sizning nima ishingiz bor?

DEHQON. (qul qovushtirib, egilibran qarshisig‘a keladi). Mening arzim, taksir…

RAHIMA. O‘turib bemalol gapirabering. Undan keyin “taqsir”ni ham qo‘shmang.

DEHQON. (zo‘rga o‘tiradi, kursiga o‘rnasha olmaydi, Rahima xola gapirgan vaqtlari- da o‘rnidan biroz-biroz turib oladi. U kulib qo‘yadi). Taqsir…

RAHIMA. Yana “taqsir”mi?

DEHQON. Yo‘q, taqsir… (Kuladi).

RAHIMA. Xayr, gapirabering.

DEHQON (yig‘lag‘onday bo‘lib). Zaifam meni tashlab chiqib ketmakchi bo‘ldi.

RAHIMA. Nimaga? (Bu vaqtda yigit ishni bitnazib chiqib ketadi. Mirza bularning gapini tinglay boshlaydi).

Majlis: 6

Dehqon, Mirza, Raqima

DEHKON. Bilmasam… Xotin kishining ko‘nglini xudodan boshqa kim biladi, taqsir?

RAHIMA. Shunaqami? (Pauza). Ehtimol, urib-so‘kkan bo‘lsangiz, usti-boshig‘a, ovqatig‘a qaramagan bo‘lsangiz, qizi bo‘lsa, xohlamag‘on odamg‘a bermakchi bo‘lsangiz…

DEHQON (Mirzaga) Eshoni mirza, aytmadimmi axir: ayol kishi ayolning tarafini ola beradi. Mana, gaplarini qarang! Ayolimni menga daʼvo qildirmoqchi bo‘ladi… O‘zingiz to‘g‘rilab yuborganingizda yaxshi bo‘lar edi…

MIRZA. Rayisning aytgan ishlarini siz kilg‘onmisiz? Yo‘qmi?

DEHQON. O‘lay agar qilg‘on bo‘lsam…

MIRZA. Unday bo‘lsa, rayisdan koyimasdan bo‘lg‘on gapni aytib bering.

DEHQON. Qanday aytaman? Men aytolmayman… (Boshini yerga egadi).

MIRZA. Bu kishi aytadiki, men deydi, xotinimg‘a dedi, rayisning aytganlaridan hech bittasini qilg‘onim yo‘q, dedi. Qasam ichadi, qarg‘anadi.

RAHIMA. Shunaqami, tog‘a?

DEHQON. (zo‘rg‘a). Shunday, taqsir…

RAHIMA. Unday bo‘lsa, xotiningiz nimaga chiqaman, deydi? O‘zingiz nima deb o‘ylaysiz?

MIRZA. Gumonim bor-u, taqsir… Qiniy-da… Kambag‘alchilik… Islohatdan endi picha yer tegarmikan, deb turibman. Hali, juda kambag‘alman, taqsir… Yaxshi yeb, yaxshiichib, boy bo‘lg‘on… o‘shanda tegmakchi emish dedimi…

RAHIMA. Muni qaerdan bildingiz?

DEHKON. Endi. taqsir, qiyin-da… Xotin o‘lgurning jindak husni bor… Boyroq odamlar ko‘p xaridor bo‘lib, yo‘ldan ko‘p urishadi. Xotin kishi-da, taqsir… Erning qadrig‘a yetmasdan davlatga uchadi-ketadi.

RAHIMA. Bo‘ldi, bo‘ldi. Ellikboshingiz kim?

DEHQON. Mirzaga qaraydi. Aytaberaymi?

MIRZA. Qo‘rqmang, aytabering.

DEHQON. Ana u Madrayim oqsoqolning o‘g‘li Qo‘chqor… “Qo‘chqor go‘shna”, deyishadi…

RAHIMA. Ha… Go‘shnami? Bilaman, bilaman.

MIRZA. Men ham bilaman, uzuqora odam.

RAHIMA (keskin). Bo‘ldi! Borabering, yanagi shu bu kunga keling. Oqibatini aytaman. Xotiningizni chaqirtirib, o‘zim gaplashaman. Albatta, to‘g‘rilaymiz, xotirjam bo‘ling (Mirzaga). Siz bu kishining otini, joylarini yozib qoling. (O‘zicha). Bizning xotinlar zamonni- tushunmaydilar, ularga tushuntirish lozim. (Qog‘ozlarni axtarish bilan ovora. Mirza dehkondan baʼzi narsalarni so‘rab yozib oladi). Mana bu tunov kungi ariza… Yana qaytib kelibdir, egasiga bildirish kerak. (Yozadi)… Bildirish… (Dehqon chika boshlaydi). Ketdingizmi, tog‘a? Borabering, xotirjam. Agar xotiningiz sizni kambag‘al deb chiqmoqchi bo‘lsa, xato qiladi. Zamon–kambag‘alniki! (Dehkon chiqadi).

Majlis: 7

Mirza, Rahima, so‘ngra Matholikboy

RAHIMA. Bu odamning ishini o‘zim to‘g‘rilayman. Chinakam kambag‘al. Erni tashlab boyg‘a tegmakchi bo‘lg‘on ahmoq xotinlar ham bor… Ular bilan, mana biz, xotinlar o‘zimiz gaplashamiz!

MIRZA. Juda sodda odam ekan, bechora… Qarang, hech kimga ishonmaydi.

RAHIMA. Shuning uchun aytaman-da, muning gapida yolg‘oni yo‘q. (Eshikdan mo‘ralab, lekin salomni “kir” bilan berib, Matholiqboy kiradi. Vaqgi chog‘ ko‘rinadi).

RAHIMA. Keling, boy!

MATHOLIQ. Keldik. Qalaysiz, eshoni amin? (Eshakka o‘tiradi). Yurtni so‘rab yotibsiz? Bolshovoyning haqig‘a duoni quyuq qilib yotqondirsiz?

RAHIMA. Ha, ishimizni qilib yotibmiz. Bolshovoyni duo qilish, albatta, bizning ishimiz, sizning ishingiz emas. Siz qarg‘aysiz, biz olqaymiz. Birorta arzlaringiz, gap-mapingiz bormi? yo… burung‘i odatingizni qilib laqillashgani kirdingizmi?

MATHOLIQ. (o‘rnidan turib boradi-da, Rahimaning ro‘parasiga, yaqinig‘a o‘tiradi). Rahima, senga jindak gapim bor. (Sekin gapiradi. Mirza yozish bilan mashg‘ul). O‘zing ancha qarib qolsang ham ravnaqing joyida… (Rahima hayron, tinglaydi). Ancha yosh juvonlarni yarim yo‘lda qo‘yasan… Qalaysan? Zerikmay, xafa bo‘lmay yuribsanmi? Biz taraflarga munday birpasli asir qilib, yo… shomlashib borib ham qelmaysan… (Rahima endi angladi, biroz kula boshlaydi). Xursandlik qilishardiq… Sen, mana bunday mansablarga yetding… Muning qadrini bilgil-da… Uncha-muncha ayshu ishratni ham aralashtirib turg‘il-da… Ering yo‘q… Yolg‘izsan… Odamning rahmi keladi, axir… Bu Rustam noinsof seni ko‘p qiynadi… Sen agar meniki bo‘lsang bormi, he-he boshimg‘a ko‘tarar edim, boshimg‘a… >

RAHIMA. (kuladi) Ish ko‘p, Matholik aka… Vaqt yo‘q… Bo‘lmasa, ko‘ngul o‘lgur intiladi-ya…

MATHOLIQ (sevinib ketadi). Ha, albatta. Ko‘ngil shunaqa uynaqi narsa bo‘ladi… Uni “ha” deb siqib ushlashning ham maʼnisi yo‘q… Munday bir…

RAHIMA (Mirzaga birdan) Siz eshikka chiqib jindak aylanib turing. Men o‘zim chaqirib olaman! (Mirza kizik-qiziq qarab, sekingina “xo‘p” deb chiqadi).

Majlis: 8

Matholiq, Rahima

MATHOLIQ. (juda hovliqqan). Umur degan narsa besh kunlik… O‘tadi-ketadi. Ish deb o‘zingni siqib o‘ldirasanmi? (Yana yaqinlashadi).

RAHIMA. Shunda-yu… men ancha qarib qoldim… Erga tekkan qizim bor… Menga kim qarar edi, deysiz?

MATHOLIQ. Rahimaning bir qo‘lidan ushlaydi, uning yana bir qo‘lidan qamchi o‘ynaydi. (Ie.. qiziq ekansiz, shamollashib menikiga kel, o‘zim shunday xursand qilayki, sen hayron qol! Sen yoshsan, sen shunday bazm berasanki, o‘sha ko‘rnamak Rustam bilmaydi xolos). Tong otib, kun chiqquncha seni xursand qilib, yashartirib yuboraman…

RAHIMA. Shunday deng! Xo‘p bo‘libdir! Hali bu ataylab shuning uchun kelib edingizmi?

MATHOLIQ. Albatta… Bo‘lmasam-chi?

RAHIMA. Ataylab-a?

MATHOLIQ. Ha, ataylab!

RAHIMA. Mana, bo‘lmasa sizga! (Qamchi bilan savalay boshlaydi). Mana, mana!..

MATHOLIQ (bir necha kamchi yegach, irg‘ib turadi-da, orkag‘a chekiladi), Hay, hay! Rahima… Rahima! bu nima qilg‘aning? Rahima!..

RAHIMA (so‘ngra jiddiyrak olib, qamchini irg‘itadi). Fosiq! Shu yoshg‘a kirib ham to‘g‘ri odamlarni yo‘ldan urg‘oni uyalmaysiz! Tag‘in har kun besh vaqt nomozdan qolmaysiz! Nomoz o‘qimag‘onlarni ayhannos tortib so‘kasiz, yomonlaysiz! (Yaqin keladi, u qochadi). Atay shu niyat bilan kirib edingizmi? Agar ataylab shu ishga kelgan bo‘lsangiz, deylik, men er qilg‘im kelsa, o‘zim bilib qilaman, bildingizmi? O‘ynashmoqchi bo‘lsam ham o‘zim odamni topib o‘ynashaman! Sizdaylarga hojat yo‘q! Boring, yo‘qoling! Sho‘ro mahkamasi sizlarning vujudingizni ko‘rmasin!..

MATHOLIQ. Boshqa ishim ham bor edi… U gaplarni men shunday seni xursand qilay deb aytgan edim,.. Kechir, Rahima, kechir…

RAHIMA (borib joyig‘a o‘tiradi). Ishingiz nimaydi? Ayting!

MATHOLIQ. Sag‘irlarning 5-10 tanob yeri bor edi. Shuni komissiya chiqib xatlab yotibdir… U nima qilg‘oni? Shuni so‘rag‘ali kelgan edim. Odamlar har gap qilishib yotibdilar… “Boylarning yerlarini olamiz”, deydilar… Biz-ku boy emasmiz-a… Sag‘irlarning yerlariga osilarmikan, deb qo‘rqaman…

RAHIMA. “Boylarning yerlarini olamiz!” deb kim aytibdir?

MATHOLIQ. Bodroq bolalar… Qo‘shchi-mo‘shchilar… Korondalar… Chorakorlar…

RAHIMA. Ularning gaplari ros! Mamlakatning egalari o‘shalar, nima xohlasalar bo‘ladi.

MATHOLIQ. Ularga qolsa, bizni ham tiriklay go‘rga tiqishadi-ku!

RAHIMA. Yer kerak bo‘lsa–er olishadi. Kambag‘allarga yer kerak, otu mol, qo‘sh-xo‘kiz kerak, jon kerak emas, qo‘rqmang! Undan keyin hamma ish tartib bilan, qonun bilan bo‘ladi. Betartiblikka aslo yo‘l qo‘yilmaydi.

MATHOLIQ. Ha, shunday deng.

RAHIMA. Shunday. Boravering. Yurt ichiga ig‘vo solako‘rmang, bo‘lmasa adabingizni berib qo‘yamiz!

MATHOLIQ. Ie, yo‘q-ey… (Chika boshlaydi). A, aytgancha, ering qaerda? Rustam aka?

RAHIMA. Uni sizlar bilasizlar?

MATHOLIQ. Biz qaerdan bilaylik? Nimaga undaqa deysan?

RAHIMA. Zokirjonni o‘ldirgandan beri yo‘q, hech qaerdan topib bo‘lmaydi. Bilamiz, u har kim–har kimnikida qochib yuribdir…

MATHOLIQ. Qo‘y-ey, beti kursin! Qonxo‘r!..

RAHIMA. Bekor aytibsiz! Bilamiz xo‘p! Yaxshi bilamiz! Sizday oshnolarinikida berkinib, qochib yuribdir. Xotirjam bo‘ling, topmay qo‘ymaymiz. Sho‘ro mahkamasidan qochib kutilmaydi! Berkitib yurganlarni ham qora kursiga o‘turg‘izamiz! Bilib qo‘yinglar! Boring!

MATHOLIQ. Qo‘ying-ey, beti kursin! Xudo saqlasin, biz unaqa qora odamlarg‘a yaqin ham kelmaymiz!

RAHIMA. Borabering! Biz o‘zimiz yaxshi bilamiz! Sizlarning tilingiz qashqarlik oshpazning xamiriga o‘xshaydi, – burala beradi har tomong‘a! Ammo, ko‘nglingiz tosh, metin… Boring! (Matholik indamasdan baqrayib qarab-qarab chiqadi. Eshikdan mirza kiradi).

Majlis: 9

Rahima, Mirza

MIRZA. Nima bo‘ldi? Boyning lunji soliq…

RAHIMA. Nima bo‘lar edi: qamchi yedi! Bilasizmi, hozir, shu vaqtda menga bachchabozlik qilg‘ali kelibdir, Boshqa ishi yo‘q. Keyin qamchidan bir nechtasini yegandan keyin Rustam to‘g‘risida so‘raydi. Bular bahona. Bilaman. Xayr, qo‘ying endi uni. Ishga kelaylik. O‘turing, yozib oling! (Mirza o‘tirib yozadi). Bugun Abdulahadjon keladi. Balki yo‘ldadir. Men uni shu yerda kutib olaman. Siz hozir guzarga chiqing-da, birovg‘a tayinlang: Abdulahadjon kelsa, to‘g‘ri shu yerga yuborsin. U kelgandan darrov majlis qilib, islohat to‘g‘risida uning markazdan olib kelgan gaplarini eshitaylik. So‘ngra shunga qarab ish qilamiz. (O‘ylaydi). Yo‘q, qo‘ying. Bu kun dam olsin, charchab keladi. Ertaga erta bilan qilamiz

MIRZA. (yozadi). Xo‘p. Hammasi bo‘ladi. (Biroz jim). Rahima xola, shoshmang. To‘y qachon?

RAHIMA. Qaysi to‘y?

MIRZA. Nechta to‘y bor edi? Usha-bittada! Qizingiz bilan Abdilahadjonniki?

RAHIMA. Yanglishasiz–to‘y bitta emas, ikkita. Ammo birinchi to‘y Sharofat bilan Abdilahadjonniki shu hafta ichida bo‘ladi. To‘y deb endi dabdabadoronmidi? Bir shirin gurung… shu!

MIRZA. Yaxshi. Yana bir to‘y deganingiz qaysi?

RAHIMA (kuladi), Aytaberaymi?

MIRZA. Mumkin bo‘lsa, aytabering.

RAHIMA. Mumkin-ku, endi… Xayr, ajablanmang, lekin… u to‘y o‘zimizniki.

MIRZA. Sizniki?

RAHIMA. Ha, meniki!

MIRZA. Ajab! Kim bilan? Mumkinmi?

RAHIMA. Ajablanmang demadimmi?

MIRZA. Qanday qilay? Kutilmagan narsa…

RAHIMA. Shunday lekin ayb emas-ku?

ALBATTA. Xayr, kim bilan?

RAHIMA. Mun ga x,am ajablanmang: Jo‘ra bilan!

MIRZA. Jo‘ra bilan? Shu o‘zimizning Sho‘ro aʼzosi, sizning noibingiz, Rustam akaning burung‘i qorovuli—Jo‘rami?

RAHIMA. Ha, o‘rtoq Jo‘ra!..

MIRZA. (qarsak chaladi). Yashang! Yashang!.. Hayr, men guzarga ketdim.

RAHIMA. Men Ahadjonni shu yerda kutaman. Bildingizmi?

MIRZA. Aytaman! (Chiqa boshlaydi).

RAHIMA. Militsiya bolag‘a ayting, shu yerdan jilmasin. Kerak bo‘lib qoladi. (Mirza chiqadi).

Majlis:

10 Rahima yolg‘iz

RAHIMA. Rustam… Har nima bo‘lg‘onda ham er edi… Ko‘ngilning bir chekkasi achishadi… Qanday qilay? O‘ziga o‘zi qildi… Yo‘q, endi uni esdan chiqarish kerak! Esdan, emas, ko‘ngildan! Esda tursin, chunki uni topib mahkamaning qo‘lig‘a topshirish kerak! Qilmishig‘a yarasha jazo tortsin. Men vazifamga xiyonat qilmayman, albatta! Lekin ko‘ngildan chiqarish lozim. Hozir ko‘ngilga Jo‘rani joylash kerakdir. Jo‘ra… Qirq yoshlik xizmatkor… Qani, uning ko‘ngli qanday ekan? Hamma erkak birmi, yo‘qdir… (Eshikdan sekingina bosib, Rustam kiradi).

Majlis: 11

Rahima, Rustam

RAHIMA. (shu yerda tom maʼnosi bilan xotinlig‘ini bildiradi). Voy sho‘rim! (Urundan turib ketadi) Sizmisiz?

RUSTAM (avzoyi buzuv). Ha, men.

RAHIMA (qovshaydi, talvasada). Nimaga keldingiz? O‘z oyog‘ingiz bilan nimaga keldingiz?

RUSTAM. Qochishdan zerikdim. “Bor bo‘lay yo yo‘q bo‘lay”, deb keldim…

RAHIMA (o‘zini kuch bilan to‘xtatib). Chakki qilibsiz.

RUSTAM. Nimaga?

RAHIMA. Sizni tutib mahkamaga topshirishga majburman!

RUSTAM. Shundaymi? Hali-ya? Xo‘p… Men boshqa umid bilan kelib edim… Sen odam emassan!

RAHIMA. Qanday umid u?

RUSTAM. Ikkovimiz yarashamiz… Meni boqasan… Yer-suvlarimni mana bu kelayotqon balodan saqlab qolasan… Qizing bilan ishim yo‘q… Kundoshingni qo‘yib yuboraman… Mana shu edi umidlarim.

RAHIMA. Kundoshim–bolalik, uni haydatkali qo‘ymayman. Mayli, kun ko‘rsin. Lekin Zokirjonni nima qilg‘oningizni bilasizmi?

RUSTAM. Bilaman. Juda yaxshi bilaman.

RUSTAM. Uni nima qilardi u?

RAHIMA. Yopib ketarding…

RUSTAM. To‘xtasin bo‘rdoqqa ag‘darar eding…

RAHIMA. Mumkinmi: Siz qilg‘on ishni boshqag‘a ag‘darish?

RUSTAM. Mumkin!

RAHIMA. Qanday?

RUSTAM. Hukumat qo‘lingda-

RAHIMA. Ha… Shundaymi? Undaybo‘lsa, bilingki. hukumat chirog’: sizning qo‘lingizda o‘g‘irlikka ishlasa, mening qo‘limda to‘g‘rilikka ishlaydi!

RUSTAM. Gap shumi?

RAHIMA. Shu!

RUSTAM. Mayli bo‘lmasa, meni ushlab, kerakli joyg‘a topshir!

RAHIMA. Topshiraman! Vazifam shu!

RUSTAM. Gunohim bittagina. Ko‘prak gunoh bilan topshirgin bo‘lmasa.

RAHIMA. Nima demoqchisiz? Gunohingiz bitta emas, 5-6 ta! Bu, balki yettinchisidir.

RUSTAM. Unday bo‘lsa sakkizinchisidan keyin topshir!

RAHIMA. Bas! Unisiga yo‘l qo‘ymaymiz!

RUSTAM. Kim? (Pichog‘ini tayyorlay boshlaydi).

RAHIMA. Biz!

RUSTAM. Sen-a?

RAHIMA. Ha, men!

RUSTAM. Ol, bo‘lmasa! (Pichok bilan Rahimaga qarab tashlanadi).

RAHIMA. (ko‘lida tayyor turg‘on to‘pponchani birdan tutadi). Qayt! Otaman! Qayt!.. (Eshikdan to‘pponcha ko‘tarib, militsiya kiradi, u ham Rustamga o‘xtaladi. Rustam ikki to‘pponchaning karshisida kolib kaltiraydi, pichog‘i qo‘lidan tushadi).

Majlis: 12

Rahima, Rustam, militsiya

RAHIMA. Bog‘la, muning qo‘llarini! (Rustam indamay, yerga qarab turib beradi. Militsiya bog‘laydi). Sening qo‘ling nomard! Shu bilan uch marta menga intilding, eplay olmading! Mas, o‘zini bitgmagan Zokirjonni bo‘lsa, bo‘g‘izlashg‘a yarading!

RUSTAM. Taʼna qilma! Jo‘nataber jo‘natadirg‘on joyingg‘a! Ko‘p gap eshakka yuk!

RAHIMA. Jo‘nataman! Jo‘natmay ilojim yo‘q! Qancha qiynalsam ham jo‘nataman!

RUSTAM. Jo‘nat tezroq!

RAHIMA. Jo‘nataman! Lekin, xotirjam bo‘l! Kundoshimni, ayniqsa uning go‘daklarini och qo‘ymayman!

RUSTAM. Gapirma! Menga desa, endi bo‘rilar yeb ketsin! Ota bo‘lmag‘andan keyin…

RAHIMA (militsiyaga). Hozir qama! Ertalab shaharga jo‘nat! Olib bor! (Militsiya bilan Rustam chika boshlaydi. Shu chokda eshik ochilib Adhamjon kiradi).

Majlis: 13

Rahima, Rustam, militsiya, Adhamjon

ADHAMJON (tez kirib). Buvi… (Ko‘zi otasig‘a tushib). Ie! Ota!.. (Yugurib borib quchoqlaydi). Ota! Hozir uyimizga muallim pochcham kelibdilar! Sharofat opam osh pishirib yotibdilar! Buvimni aytgali kelib edim!.. Siz ham borasiz!.. Siz ham borasiz!.. (Rustam qarab turib, yig‘lab yuboradi, Rahima ham chiday olmay yig‘laydi, militsiya ham yig‘lab yuboradi). Ota!.. Ota!.. Nimaga indamaysiz? Kap-katta kishi nimaga yig‘laysiz? Ota!..

RAHIMA. (butun kuchini to‘plab, o‘zinchng stuliga o‘tirib qoladi. Militsiya olib chiqa boshlaydi).

ADHAMJON. Ota! Qaerg‘a? Yurmaysizmi? (Ergashib, etagiga osilib keta boshlaydi, Rahima o‘runidan turib chaqiradi).

RAHIMA. Adhamjon! Adhamjon! Adhamjon deyman! (Adhamjon tinglamaydi, “ota”, “ota”lab chiqib ketadi. Tashqaridan uning yig‘lag‘on tovushi keladi. Rahima ham ho‘ngrab yig‘lab yuboradi-da, ustolga yiqiladi).

(Parda tushadi)

Bitdi. Samarqand, 1928, 13 iyun.$kitap$, 1923) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- chexov-hikoyalari (5 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('chexov-hikoyalari', $kitap$Anton Chexov$kitap$, array['oyku', 'klasik']::text[], '#3A5248', '#EEF3EC', null, $kitap${"tr": "Çehov'un beş öyküsü, Çolpan'ın Özbekçe çevirisiyle: Boynuna Asılan Anna, Çirkin İş, Kadın, Eski Ev ve Keder.", "en": "Five Chekhov stories in Cho‘lpon's Uzbek translation: Anna on the Neck, A Nasty Business, The Wife, The Old House and Grief.", "uz": "Chexovning besh hikoyasi Cho‘lpon tarjimasida: Bo‘yinga osilgan Anna, Xunuk ish, Xotin, Eski qo‘ra va G‘am."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('chexov-hikoyalari', 'uz', $kitap$Chexov hikoyalari$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'chexov-hikoyalari' and lang = 'uz' and idx >= 5;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('chexov-hikoyalari', 'uz', 0, $kitap$Bo‘yinga osilgan Anna$kitap$, $kitap$Nikoh o‘qilg‘andan keyin yengiltakkina bir osh-suv ham bo‘lmadi; kuyov-qayliq bir qadahchadan “shampan” ichib kiyimlarini almashtirdilar-da, vokzalga jo‘nadilar. O‘yin-kulguli to‘y bazmi va ziyofatli cholg‘ular va raqslar o‘rnig‘a ikki yuz chaqirim yerdan mazarda tunab kelishi ko‘p odamlar maʼqul ko‘rardilar, ularning aytishlaricha: Modest Alekseevich muhimgina daraja (rutba)ga ega va ko‘p ham yosh emas bir odam bo‘lg‘anlig‘idan, uncha to‘s-to‘palon to‘y ham yarashmasidi; undan keyin, 52 yashar bir to‘ra endigina 18ga kirgan bir qizg‘a uylanib turg‘anda, cholg‘i eshitishning o‘zi ham odamg‘a malol keladi. Yana odamlarning aytishlaricha: Modest Alekseevich taqvodor bir odam bo‘lg‘anlig‘idan, nikoh ustida ham birinchi mavqini din va axloqqa berilganligini o‘zining yomon qayliqqa anglatish maqsadi bilan bu mazar ziyoratini ataylab qo‘zg‘atg‘an edi.

Kuyov-qayliqni uzatmoqda edilar. Xizmatdoshlari va qavm-qarindoshlaridan iborat bir to‘da, qo‘llarida qadahlari bilan, qichqirmoq uchun poezdning jo‘nashini kutib turardilar; shular o‘rtasida kelinning otasi Petr Leontich ham boshida “selendir”, ustida muallimlar “frag”i, o‘zi o‘lgudek mast va rangi oppoq oqarg‘an qo‘lidag‘i qadah bilan hadeb terazaga tomon intilar:

– Anyuta! Anya, Anica, bir og‘izg‘ina gapiray! – deb yolvorardi.

Anya terazadan turib unga tomon egildi, ul esa kechagi ichkan aroqlarining sassig‘i bilan qizining dimoqlarini yorib, qulog‘iga havo pudadi – chunki nima degani anglashilmasidi, – hamda u ko‘krak va qo‘llarig‘a barmoqlarini tekkizib cho‘quntirdi; bu vaqtda uning nafaslari qaltirar va ko‘zlarida yoshlari yiltirardi. Anyaning akalari bo‘lgan gimnaziya talabalari – Peta va Andryushalar otalarining orqasida turib uning fragidan tortar va qizarib-bo‘zarib:

– Otajon, bas… Otajon bo‘ldi… – deb pichirardilar.

Poezd yurgach Anya otasining tentiraglana-tentiraglana va arog‘ini chayqaltira-chayqaltira, vagon bilan birga biroz yugurib va qonini va shunda uning yuzlari na qadar ayanchli, pok va xira bo‘lg‘anini ko‘rdi.

– Ur-ra! – deb qichqiradi ota.

Kuyov-qayliq yolg‘iz qolishdi. Modest Alekseevich kupening uyoq-buyog‘iga qaradi, narsalarini tokchalariga joyladi va kulimsirab turib, yosh qaylig‘ining qarshisig‘a o‘turdi. Bu o‘rta bo‘yli, anchagina semiz, ishma, qorni qapqayg‘an, ayrisoqol va mo‘ylovsiz bir odam bo‘lib, uning qirma, dumaloq, keskin chiziqli jag‘i odamning tobonig‘a o‘xshardi. Uning yuzidagi eng qiziq alomati mo‘ylovining yo‘qlig‘i edikim, uning endigina qirdirilg‘an yalang joyida asta-sekin semiz, dumba singari kilkillab turg‘an yanoqlarig‘a ulanib ketardi. Ul o‘zini ulug‘sifat tutar, yurish-turushlari shoshilish emas, salmog‘ida, qiliqlari yumshoq edi.

– Shu topda bir voqeani esimga tushurmakdan o‘zimni men ushlolmayman, – dedi ul, kulimsirab turib. – Mundan besh yil burun Kosorotifg‘a ikkinchi darajali muqaddas Anna nishoni tekkach, tashakkur arz qilg‘ali general hazratlarining yonlarig‘a kirgan ekan, u kishi iltifot qilib debdilarki: “Demak, siz uch Annag‘a ega bo‘ldingiz: bittasi ko‘kragingizda, ikkitasi bo‘yningizda”. Bu yerda shuni aytib o‘tish lozimki, o‘sha vaqtlarda Kosorotofning uyiga uning Anna degan urushqoq va tentakchalish xotini endigina qaytib kelgan edi. Umid qilamanki, bir kun kelib menga ham Anna nishonining ikkinchi darajasi tekkanda, mening haqimda ham o‘sha so‘zlarni aytmoq uchungina general hazratlari hech bir bahona topolmayajaklar.

So‘ngra uning jindekkina ko‘zlari kulimsiradilar. Kelinchak ham kulimsiradi, lekin bu odamning har bir minutda munga yaqinlashib kelib o‘zining do‘rdoq va ho‘l lablari bilan uni o‘pmagi mumkin ekanini, bu narsaga qarshi kelmakka endi o‘zining haqi bo‘lmag‘anini o‘ylab kelinchak besaramjon bo‘lardi. Ishma vujudlik uning yumshoq qimirlashlari uni qo‘rqutar, unga ham qo‘rqinch, ham og‘ir kelardi. Er o‘rnidan turdi shoshmasdang‘ina bo‘ynidag‘i nishonini oldi, ustidagi fragi bilan jiletini yechib kechalik yaktagini kiydi.

Annaning yoniga kelib o‘lturarkan:

– Mana xolos, – dedi.

Kelinchak shu topda esladikim, nikoh marosimi juda og‘ir o‘tdi: pop ham, mehmonlar ham ishqilib ibodatxonada hozir bo‘lganlarning hammasi: shunday go‘zal, sevimli qiz nima uchun bu xunuk odamg‘a tegar ekan a, nima uchun? deganday qilib unga mungli-mungli tikilganday bo‘ldilar. Ishlarning munchalik yaxshi bitkanini o‘ylab bugun erta bilangina ichiga sig‘may sevingan narsa, nikoh vaqtig‘a kelib so‘ngra mana bu vagonda o‘zini gunohkor, aldangan va kulgu bo‘lganday seza boshladi. Mana, boy odamg‘a erga tegdi, shunday bo‘lsa ham qo‘lida puli bo‘lmadi, nikoh ko‘ylagi nasiyaga tiktirildi, hozir ham otasi bilan ukalari uni kuzatishga chiqqan vaqtlarida, bu ularning yana bir pulsiz bo‘lg‘anlarini o‘zlarining ko‘rinishlaridan payqadi. Bechoralar bugun kechqurun issig’-missig‘ qilishalarmikan? Ertaga-chi? Hamda unga negadir shunday tuyulardikim, otasi bilan akalari hozir uyda bu bo‘lmag‘ani uchun och turarlar va onalari o‘lgan kunning erta kechasi qanday siqilish bilan o‘tkazgan bo‘lsalar, hozir ham o‘shandaq siqilish kechirmakdalar.

“Oh, naqadar baxtsizman men! – deb o‘ylar ul. – Nega men bu qadar baxtsiz bo‘ldim ekan?”

Xotin bilan o‘ynashishdan xabarsiz ulug‘sifat odamlarda turg‘an kelishmas mamila bilan, Modest Alekseevich kelinchakning beliga qo‘l uzatib yelkasini qoqdi, kelin bo‘lsa bu vaqtda o‘z onasini va uning o‘lgan vaqtlarini o‘ylardi. Gimnaziyada uni xat va imlo muallimi bo‘lgan otasi – Petr Leontich, kelib onasi o‘lganidan keyin ichkilikka – mubtalo bo‘lib qolib shu orqali oila yo‘qchiliq torta boshladi; bolalarning oyoqlarida na etik, na kalish, otani sud mahkamasiga chaqirtirdilar, sudya pristav kelib ro‘zg‘or jihozlarini xatlab ketdi… Qanday sharmandalik, yo esrik otasig‘a qarashqa, ukalarining yirtiqlarini yamashqa, bozor-ucharni qilishqa majbur bo‘ldi; odamlar uning chiroyini, cho‘rilig‘ini va go‘zal qiliqlarini maqtag‘an vaqtda, uning o‘ziga butun dunyo uning arzimas shapkasini va siyoh bilan bo‘yalg‘an va yelkalaridagi yirtiqlarini ko‘rayotqanday tuyulardi. Kechalari esa to‘xtamas ko‘z yoshlari hamda yaqinda shu ichkilikka berilgani tufaylidan otani gimnaziyadan ham haydadilar, u munga chidolmas onamg‘a o‘xshash o‘lib qoladi”, – degan o‘jar tashvishlar. Mana vaqt, tanish-bilish xotinlar shoshilib-pishilib, Anya uchun yaxshi kuyov aqtara boshladilar. Ko‘p o‘tmay manna shu Modest Alekseevichni topdilarkim, bu odam yosh ham emas, chiroylik ham emasdi, lekin puli ko‘p edi. Uning bankada yuz ming so‘m puli bor, muning u ota- bobolaridan qolg‘an ko‘p yer-suvlari bo‘lib ularni ijaraga qo‘yardi. O‘zi taqvodor, general hazratlarining oldilarida obro‘si baland; odamlarning Anyaga tushuntirishlariga qarag‘anda gimnaziya direktorig‘a va hatto mutavallisiga Petr Leontievichni bekor qilmasin deb bir parcha qog‘oz olib berish unga hech gap emas…

Kelinchakning o‘ylari hali shu ikir-chikirlar ustida edikim, birdaniga odam ovozlari bilan birga derazadan urib kirgan musiqiy tovush eshitildi. Bu – poezdning yarim stantsiyada to‘xtashi edi. Platformaning u yog‘ida – odamlar orasida garmon bilan birga arzon chiyyilagich bir skripka chalinmoqda; baland-baland qayin daraxtlari va teraklar orqasidan oy nurlariga g‘arq bo‘lgan dacha aholisi raqs kechasi o‘tkazayotgan bo‘lsa kerak. Platformada dacha odamlari bilan birga yaxshi havoda yayrab ketmoq uchun kelgan shahar odamlari sayr qilishardi. Butun shu dachali yerlarning egasi bo‘lg‘an Arnaf degan boy ham shu sayirchilar ichida edi; ul novcha bo‘yli, qoraturuq kelgan bir odam bo‘lib turqi armaniga o‘xshaydi, ko‘zlari bo‘rtib chiqib turg‘an va o‘zi antiqa kiyim kiygan. Yaʼni: kalta ko‘ylagining yoqa tugmalari yechilgan, oyog‘ida ofitser nusxa shporli etik, yelkasiga, etaklari yerda sudralib yuradigan bir yag‘murliq chakmon tashlang‘an… Uning ketiga uzun tumshuqlarini quyi solib, ikkita olg‘ir ov iti elchigan edi.

Anyaning ko‘zlarida hali ham ko‘z yoshlari yiltirar, lekin ul endi mana, na pul va to‘yni eska olmasdan, o‘sha gimnazist va ofitserning qo‘llarini qisar, quvnab- quvnab kular va:

– Omonmisiz! Kayfingiz nechuk? – deb tez-tez ular bilan so‘rashardi.

Ul vagondan pastga tushdi va nihoyat darajada go‘zal ko‘ylagi va ishlyapasi bilan hammaning ko‘ziga darrov qoqiladig‘an bo‘lib oldinda to‘qtadi.

– Nimaga bu yerda to‘qtab qoldiq? – deb so‘radi ul.

– Bu yer to‘qnash keladigan joy, pochta poezdini kutib turibmiz, – deb javob qildilar.

Artinifning o‘ziga tikilganini bilgach, ul noz qilib ko‘zini suzdi, ovozini baland chiqarib frantsuzcha gapira boshladi: uning o‘z ovozi o‘ziga juda chiroylik eshitilganligidan, muning ustiga musiqa ovozi ham kelib va oyning aksi ham hovuzg‘a tushib turganlig‘idan, uning ustiga dong‘i chiqqan donjuan (xotinparast) va sho‘x mashhur Artinif unga tamakor va qiziquvchi bir ko‘z bilan tikilganidan, muning ustiga u yerda hammani kayfi choq bo‘lg‘anlig‘idan kelinchak birdaniga o‘zida bir xursandliq sezdi, so‘ngra poezd jo‘nab, boshqa yerdagi tanish ofitserlar qo‘llarini peshonalarga olib borib yana askariy salon began edilar, ul «polka» kuyiga ashula boshlab yubordi; uning ashulasiga jo‘r qilib allaqaylarda daraxt orqasida askariy orkestr ham o‘sha kuyni vangillamoqda edi; shunday qilib ul, shu yarim stantsiyadan; hech narsaga qaramasdan, albatta, bir kun baxtli va maʼsud bo‘lishig‘a ishong‘ani holda o‘z kupesiga qaytib kirdi.

Kuyov-qayliq mazarda ikki kun tunagach, shaharga qaytib keldilar. Ular poshsholiq kvartirada yashardilar. Modest Alekseevich xizmatig‘a ketkanda Anya royal chalar, yo bo‘lmasa zerikib siqilg‘anidan yig‘lar, yoxud yumshoq kursiga yonboshlab roman o‘qur, moda jurnallarini ko‘rardi. Ovqat vaqtida Modest Alekseevich taomni ko‘p yeyar, siyosat, mansablarga yangi tayin qilg‘anlar va boshqa mansablarga jildirilganlar va inʼomlar to‘g‘risida gapirar, mehnat qilish kerakligi, oila hayotining bir zavq-safodan iborat bo‘lmasdan, balki bir vazifa ekanini, so‘mning tiyindan hosil bo‘lg‘anini hamda o‘zining hammadan balandga din bilan axloq qo‘yganlig‘ini sezardi. Va qo‘lidag‘i pichog‘ini xuddi qilich singari ushlab turib:

– Har bir odamning o‘ziga yarasha vazifasi bo‘lmog‘i lozim, – derdi.

Anya uning gaplarini eshitib qo‘rqar, ovqatini yeyolmas, shuning uchun aksari dasturxondan och holda turib ketardi. Ovqatdan so‘ng eri uxlag‘ali yotib xurragini qo‘yar, Anya bo‘lsa otalarinikiga ketardi. Otasi bilan ukalari unga allanechuk qiziq bir qarash bilan qarashar, go‘yo bu kirib kelmasdan bu burunroq pul-mol deb sevmagan, sovuq va dim bir odamg‘a tekkani uchun uni so‘kib o‘tirg‘anday ko‘rinishardi, uning shildiram ko‘ylaklari, bilak uzuklari va umuman butun xon oyimlarcha ko‘rinishi ularg‘a malol kelar va haqoratday bo‘lib tushardi; bor vaqtda alar xijolat tortib va bu bilan nima to‘g‘rida gaplashmakni ham bilmasdilar; lekin har holda yana uni sevmakda davom etalar va usiz ovqat qilishqa ko‘nikilmas edilar. Anya ham ular bilan birga o‘turib karam sho‘rva ichar, shirbirinch va ham sham hidli qo‘y yog‘inda qo‘g‘urilg‘an kartoshka yer edi. Petr Leontich qaltiroq qo‘llari bilan shisha ichidagi aroqni stakanga quyg‘ach, katta ishtaha bilan, lekin jirkanib turib, tezgina ichib yuborar, undan keyin yana bir istakan, uning orqasidan yana bir… Petya bilan Andryusha, yirik-yirik ko‘zli arvaq rang zahil bolalar, istakanni olib qo‘yib o‘zlari ham gangiganli holda:

– Qo‘ying otajon… Bas endi, otajon… – deb yolvorardilar…

Anya ham bezovta bo‘lib otasig‘a «endi bundan buyog‘i ichmang» deb yalinar, otasi esa birdaniga qizib ketib ovqat stolini mushtlar:

– Mening ustimdan kuzatmakka hech bir kimsaga yo‘l qo‘ymayman! – deb qichqirardi. – Hoy bolalar! Hoy qiz! Hammangni ko‘chaga haydab chiqaraman!.

Lekin ovozida bir zaiflik va yuvoshliq asari bo‘lg‘onlig‘idan hech kim uning po‘pisasidan qo‘rqmasdi. Ovqatdan so‘ng uning yasanmoq odati bor edi: rangi oppoq, jag‘lari ustarada kesilgani holda ul ingichka bo‘ynini cho‘zib, yarim soat qadar oyna qarshisida o‘zini tuzatar; dam sochini tarar, dam o‘zining qora mo‘ylovlarini tarar, ustiga atir sochar, chiroylik yoqalar bog‘lar, so‘ngra tsilindr shapkasini kiyib xususiy darslarga ketardi. Agar dam olish kuni bo‘lsa uydan chiqmasdan har xil ranglar bilan yozuvlar yozar, yoki vishshillab va irrillab ovoz chiqaraturg‘an fesgarmoniyani chalardi, bu asbobdan ul tekis, ohangdor unlar chiqarishqa urunar, u ham quvulib xor qilar, yo bo‘lmasa bolalardan koyib ularg‘a:

– Juvonmarglar! Bo‘yning uzulgurlar! Asbobni buzib qo‘yibsiz! – deb baqirardi.

Kechqurunlari Anyaning eri o‘zi turg‘an hovlidagi yashovchi o‘z xizmatdoshlari bilan karta o‘ynag‘ani o‘turadi. Karta o‘yini vaqtida to‘ralarining xunuk, bemaza yasang‘an, xizmatchi xotinlar singari qo‘pol momilali xotinlari ham to‘planishar, shunda o‘sha xotinlarning o‘zlariga o‘xshagan xunuk va bemaza qiliqlarining bazmi qizirdi. Modest Alekseevichning Anya bilan birlikda teatrga borgan vaqtlari ham bo‘ladi. Tanafus chog‘larida ul o‘z xotinini bir qarich ham o‘zidan ajratmas, o‘zi qo‘ltiqlagani holda yo‘laklar foyelarini aylantirardi. Birov bilan salom- alik qilishsa, darhol Anyaning qulog‘iga «statskiy sovetnik» darajasidagilardan… general hazratlari qabul qilib turadi»… Yoki «davlati kata.. o‘z qo‘rg‘oni bor» deb pichiraydi. Bufet yonidan o‘tarkan Anyaning bir shirin narsa yegisi keldi; ul shokolad bilan olma somsani yaxshi ko‘rardi, lekin o‘zida pul yo‘q edi, eridan so‘rag‘ali uyaldi. Eri bitta noshvotini olib qo‘lida siqib ko‘rdi, so‘ngra botinolmasdan:

– Nechchi pul? – deb so‘radi.

– Yigirma besh tiyin, – dedilar.

– Joyida! – degach noshvotini yana joyig‘a qo‘ydi, lekin hech narsa olmasdan bufetni tashlab ketish bir oz o‘ng‘aysiz bo‘lg‘anlig‘idan bir shisha «siltir» suv olib hammasini o‘zi yolg‘iz ichib edi, ko‘zlaridan yoshlar chiqib ketdi va shunda Anya uni chindan ham yomon ko‘rib ketkan edi.

Yo bo‘lmasa, Modest Alekseevich, birdaniga qip-qizarib ketib Anyaga:

– Mana bu kampirga salom ber! – derdi.

Anya:

– Men tanish bo‘lmasam u bilan? – deb eʼtiroz qilsa ul:

– Baribir Davlat palatasi boshlig‘ining xotini bo‘ladi. Salom ber deyman men senga! – g‘uduranib beradi. – Boshing uzilib tushmasin.

Anya salom berar, darhaqiqat uning boshi joyida qolsa ham, lekin o‘zi juda qiynalardi. Eri nima desa shuni qilar, so‘ngra shunga munchalar aldandim men tentak! – deb o‘zidan xafa bo‘lardi. Anya bunga puli uchun tekkan emasmidi? Holbuki hozir uning, yaʼni erga tegmasdan burung‘i qadar ham puli yo‘q. Ilgari otasi 10 tiyin, yigirma tiyin bo‘lsa ham berib turardi, endi bir chaqa ham yo‘q, eridan o‘g‘irlab yo so‘rab olishg‘a botinolmasdi, chunki eridan qo‘rqar, uning yonida qaltirab turardi. Anyaga shunday tuyulardikim, uning shu odamdan qo‘rqushi burundan bor. Huu… Bolaliq vaqtlarida xuddi qora bulutqa yoki otxonag‘a o‘xshab odamning ustiga yurib keladigan eng haybatlik va qo‘rqinch narsa, uning nazarida hamma vaqt gimnaziya direktori bo‘lardi; oilada doim gapiriladigan, negadir hamma undan qo‘rqadigan yana bir narsa general hazratlari edi; ulardan boshqa yana o‘sha xil qo‘rqunch narsalarning daraklaridan yana o‘nlarchasi mavjud, ular orasida mo‘ylovi qirilgan, zabtlik va omonsiz gimnaziya muallimlari bor, endi mana, nihoyat, taqvodor Modest Alekseevichkelib qo‘shuldi, odamning hatto basharasi ham direktorg‘a o‘xshab ketadi. Anya xayolda bu narsalar hammasi birga qo‘shulib kattakon va qo‘rqunch bir ayiq suvratida, uning otasi singari zaif, ezilgan odamlarning ustiga shaldirib kelishardi; qiz bechora bir narsa deb gapirgali botinolmas, qo‘pol va dag‘al mamilalar bilan uni suygan va jonini olaturg‘an quchoqlashlar bilan uni «bulg‘agan» vaqtlarida o‘zini zavq olg‘anday qilib ko‘rsatadi.

Faqat birgina martaba Anyaning otasi uning eridan ellik so‘m pul so‘rab keldi, bu pul – tilanmasa hech bir bo‘lmayturg‘an bir qancha berilmakchi ekan, lekin qanday azoblar bilan olindi u pul!

Modest Alekseevich o‘ylab turg‘andan keyin:

– Yaxshi, bersam berayin sizga, – dedi, – lekin hozirdan tang qoldirib qo‘yayinkim, to shu ichishingizni tashlamas ekansiz, sizga mundan buyon hech qanday yordam bo‘lmaydi mening tarafimdan. Davlat xizmatida bo‘ling‘an bir kimsaga bu xil zaiflik ajabdir. Men sizga oy o‘rtasida maʼlum mashhur bo‘lg‘an bir kayfiyatni bayon qilmasdan olmayman, ul ham chunonchi shundan iboratkim, bu ibtilo chindan qobil kishilarni nobud qildi vaholanki, basharti kishilar shul balodan imtina qilg‘an bo‘lsalar, ehtimol, mazkur vaqt kelganda mansablarga sohib bo‘lg‘usi edilar…

Shundan keyin: «kamina bandalari duoda jonlarini»…. «soyai davlatlarida»… «ushbuning barobarida arz qilurmankim»… degandek sertakalluf jumlalar sizilib ketdi, bechora Petr Leontich bo‘lsa tahqir ostida ezilib shu topda o‘zida bir oz ichib kayf qilmoq uchun juda zo‘r ishtiyoq sezardi.

Aksari yirtiq etik va juldur shimlar kiyib opalarinikiga mehmon bo‘lib kelaturg‘an bolalar ham, shu xilda vaʼz-nasihat aytmoqqa majbur edilar.

Modest Alekseevich ularga ham:

– Har bir kimsaning o‘ziga yarasha vazifasi bo‘lmog‘i lozim! – derdi. Lekin pul bermasdi. Shu bilan birga, «bu narsalar qora kunda asqotadi» deb Anyaga uzuklar, bilaguzuklar va mayda tumorlar olib berardi. «Hamma narsa joyidamikan?» degan fikr bilan, tezda-tezda xotinning sandig‘ini ochib, taftish ham qilardi.

II

Bu orada qish keldi. Mavlud (rojdestvo) oyidan ancha burun mahalliy gazetada dekabr oyining 29 nchi kuni dvoryanlar klubida o‘yin kechasi «barpo qilinmog‘i» xususida eʼlon bosilib chiqdi. Odatda bu xil o‘yin kechalari qish faslida serob bo‘lardi. Modest Alekseevich har kecha karta o‘ynab bo‘lg‘andan keyin o‘zi mushavvash nazarlari-la qor-qor Anyag‘a qarab qo‘yib to‘ralarning xotinlari bilan pichirashar, so‘ngra, allanarsalarni o‘ylanib, kechgacha u burchak bilan bu bu burchak orasida yurinardi. Nihoyat bir kun kech tunda ul Anyaning yonig‘a kelib:

– Sen o‘zingga o‘yin kechasi uchun bir ko‘ylak tiktirishing kerak. Uqdingmi? Ammo lekin Mariya Grigorevna, Nataliya Kuzanovalar bilan kengashmasdan ish qilmag‘il, – dedi.

Va qo‘lig‘a yuz so‘m pul berdi. Anya pulini oldi; lekin o‘yin kechasi uchun ko‘ylak buyurarkan, hech kimdan maslahat so‘rag‘ani yo‘q, faqat o‘z otasi bilangina gaplashishni va o‘z onasining, agar ul bo‘lg‘anida, o‘yin kechasiga qanday kiyinib borishini esiga tushmakka tirishdi. Uning marhuma onasi o‘zi hamma vaqt so‘nggi moda bilan kiyinar, Anya uchun ham ko‘p harakat qilar, uni xuddi bir qo‘g‘irchoq kabi yasantirardi; unga frantsuz tilini va «mazurka» kuyiga o‘ynashni juda yaxshi taʼlim began edi hamda (chunki ul o‘zi erga tegmasdan burun besh yilcha murabbiya bo‘lib xizmat etkan edi). Anya ham onasig‘a o‘xshag‘an, eski ko‘ylakni buzib yangi qilish, qo‘lqoplarini benzinda yuvish, bir xil qimmatbaho ziynat asboblarini hayitg‘a olish, shu bilan birga, yana onasig‘a o‘xshab, ko‘z suzush, fransuz tiliga o‘xshatmoq uchun «r» harfini halqumdan chiqarib gapirish, chiroylik jilvalar qilish, kerak joyida juda xursand bo‘lib ko‘rinish mungli va sirli qarashlarni yaxshi bilardi. Qora soch bilan qora ko‘z, tejaglik hama doim pardoz tuzanishdan qolmasliq unga otasidan o‘tkan udum edi.

O‘yin kechasiga jo‘nashka yarim soat qolg‘anda, Modest Alekseevich, Anyag‘a qarab turub bo‘ynig‘a nishonini osmoq uchun kelib uning uyiga kirgan edi, u yerda o‘z xotinining chiroyini hamda yangi harir liboslarining porloqlig‘ini ko‘rib og‘zi ochilib qoldi; so‘ngra «o‘zida yo‘q» bo‘lib turub, ayri soqollarini silay-silay:

– Kuydurmajonsan, lekin xotin! Baloyijonsan! – dedi. So‘ngra birdaniga tantanalik bir ovozg‘a ko‘chib davom etdi: – Anyuta! Seni men baxtli qilg‘an edim, endi bugun meni sen baxtli qilmog‘ing mumkin. O‘tinaman sendan, general hazratlarining rafiqalarini ziyorat qil! Xudo haqqi, Anyuta! U kishi tufaylik xudoylik mansabi tegib qolsa ham ajab emas!

O‘yin kechasiga jo‘nadilar. Mana: dvoryanlar klubi, uning odam muntazir turadig‘an katta eshigi. Dahliz: kiyim iladigan qayiqlar, qalin po‘stinlar, yugurishib yurgan xizmatchilar, yarmi ochiq ko‘krakli ko‘ylak («dekolte») kiygan va shamollashdan qo‘rqib yuzlarini yelpig‘ich bilan to‘sqan xonimlar, chiroq gazlaridan sallotlardan chiqqan boy. Anya erining qo‘ltug‘ida, zinadan yuqori chiqarkan, musiqa ovozini eshitib, juda ko‘p chiroqlar orasida porlamoqda bo‘lg‘an vujudini kattakon tosh oynada ko‘rgach, ajib bir sevinch va hamda… bir kun oydin kechada yarim stansiyada kelib kechkan saodat sharpasini his etdi. U shu topda mag‘rur, o‘ziga ishong‘an, umrida birinchi martaba o‘zini qiz deb emas xonim deb sezgani holda, yurushlari va harakatlarida istar-istamas marhum onasiga taqlid qilib borardi. Umrida birinchi marta o‘zini boy, erkin deb sezardi. Hatto shu er bilan birga bo‘lishi ham uni xijolat qilmasdi, nega desangiz, klub bo‘sag‘asini xatlar- xatlamas, ul savqitabiiy quvvati bilan angladikim, bu qarri erning birga bo‘lishi shuni hech biri pastlatmaydi, balki aksincha unga erkaklarni qiziqtiradig‘an shirin bir sirlilik beradi. Katta zalda musiqa ovozi vang‘illab, o‘yin esa allaqachon boshlang‘an edi. Sovuq poshsholiq kvartiradan qutulib bu yerda yorug‘liq, turli-tumanlik, salqi shovqin-to‘palon taʼsiriga tushgach, Anya keng zalni bir qur ko‘zdan o‘tkazdi-da «oh qanday yaxshi!» deb o‘yladi va darhol ko‘pchilik orasidag‘i oshnalarig‘a; ilgarilari o‘yin kechalarida va sayillarda uchratqan odamlarig‘a; butun shu ofitser, muallim, advokat, mulkdor, to‘ra, general hazrat va Artiniflarg‘a; kambag‘allar foydasig‘a ul-bul sotmoq uchun hayrat bozorchasidag‘i ko‘shklar va shipanglarg‘a kirib o‘z mavqelarini egallagan, juda yasang‘an, «dekolte»ga zo‘r bergan chiroylik va xunuk… yuqori jamiyat xonimlarig‘a ko‘zi tushdi. Gimnaziyada o‘qug‘an vaqtlarda Starokifit ko‘chasida tanishqani va shu topda familiyasining unutqani bir odam yelkasida epolitlari bor haybatlik bir ofitser birdaniga allaqaydan kelib chiqib muni o‘ying‘a daʼvat qildi, bu ham erini tashlab u bilan birga maydong‘a otildi va shundayoq Anyag‘a o‘zi qattiq bo‘ronda yelkanlik qayiqchada suzub ketayotganday, eri bo‘lsa qirg‘oqlarda qolib ketkanday tuyuldi… Ul qo‘ldan-qo‘lga o‘tub, musiqadan va g‘avur-g‘uvurdan mast bo‘lib, rus tiliga frantsuz tilini aralashtirib, «r» harfini halqumidan chiqarib, kulib na erini, na boshqa birov va na boshqa bir narsani esiga olmay, «vals»ni, «polka»ni, «kadril»ni hammasini hirs qo‘yib, berilib o‘ynadi. Uning erlar qoshida muvaffaqiyat qozong‘ani aniq edi, zotan boshqacha bo‘lushi ham mumkin emasdi, ul talvasadan bo‘g‘ulg‘anday bo‘lar, qaltirab-qaltirab qo‘lidagi yelpig‘ichni mijiqlar va yomon chanqardi. Otasi Petr Leontich, eski, taklari buzulg‘an va benzin hidli fragi bilan kelib kichkinagina tarinkachada qizil marojna uzatdi.

So‘ngra katta zavq bilan qiziga qaragach:

– Bugun juda ham ochilibsan, – dedi. – Shoshilibroq er qilganing uchun hech qachon bugungiday afsus yeganim yo‘q edi.. Nega munday qilding? Sen bu ishni bizni deb qilding, bilaman, lekin.., – shu yerda qaltiroq qo‘llari bilan yonidan bir o‘ram pul olib dedi, – bugun darslarimning haqqini oldim, eringga qarzimni qaytarayin.

Qizi tarinkachani otasining qo‘lig‘a tutqazdi-da qo‘ltug‘idan olg‘an bir odam bilan birga, o‘yinga kirib ketdi va otasining «parket» ustidan siyg‘anib borib bir xonimni qo‘ltig‘iga olg‘anini va u bilan o‘yin maydonig‘a tushkanini o‘z jo‘rasining yelkasi ustidan zo‘rg‘a-zo‘rg‘a ko‘ra oldi.

– Ichmasa, qanday sevimli odam! – deb o‘yladi ul shu topda. Mazurkani yana o‘sha haybatlik ofitser bilan o‘ynadi. Ofitser xuddi askar chapani kiygan qo‘tos kibi, viqorli va og‘ir bosib yurar, ko‘kragi va yelkasi bilangina o‘ynar, zo‘rg‘a-zo‘rg‘a oyoq depsar sira o‘ynag‘usi kelmas, lekin Anyaning yong‘inasida qanot qoqib talpinar go‘zalligi va ochiq bo‘yinlari bilan uning qitig‘ini keltirardi; Anyaning ko‘zlari jangarilik bilan yonar, harakatlari uning hirsi g‘alaba qilg‘anini ko‘rsatardi; ofitser borgan sari loqaydlashar va qo‘llarini Anyaga tomon xuddi bir podsho kibi iltifot bilan uzatardi.

Ko‘pchilik orasida bularga:

– Ofarin-ofarin, – derdilar.

Bora-bora haybatlik ofitser ham chidolmadi: unga jon kirdi, unda bir hayajon boshlandi, endi Anyaning fusuniga uchib o‘ying‘a astoydil kirishdi va bo‘z yigitlarday yengil harakat eta boshladi; Anya bo‘lsa faqat yelkasi bilangina o‘ynar, firibgar qarashlar bilan boqar, go‘yo cho‘risini qul bilib, o‘zini malika hisoblardi va shu topda unga shunday tuyulardikim, go‘yo hammaning ko‘zi bularda, hammaning havasi kelgan, hamma kuyadi. Haybatlik ofitser munga endi qulluq qilib turgan ediki, birdaniga xalqning orasi ochilib, erkaklar qo‘llarini tashlag‘anlari holda allaqanday g‘alati bir vaziyatda to‘qtaldilar… Muning sababi, general hazratlarining, ikki yulduzliq frak kiygani holda, Anyaga tomon kelayotqan edi. Shubhasiz, general hazratlari Anyaning yoniqa borardilar, nega desangiz, ko‘zlarini to‘ppa-to‘g‘ri unga tikib, qant shimirgan odamday kelardilar, shu bilan birga, chiroylikkina xotinlarni ko‘rgan vaqtlardag‘i odatlarini qilib, lablarini kavshardilar.

– Juda xursandman, juda xursandman… – deb gap boshladi ul. – Shunday xazinani bizdan berkitibyotqani uchun eringizni qamoqqa buyuradiqan bo‘ldim endi men. – Ul Anyaga qo‘l berib turib davom etdi, – men sizga rafiqamning iltimosini eshitdirgali keldim: siz bizga yordam qilishingiz kerak… Shundak… Sizga husningiz uchun mukofot tayin qilmoq kerak… Amerikadagi singari.. Shundak… Amerikaliklar singari… mening rafiqam sizga muntazir.

Shunday qilib ul Anyani shiyponga olib keldi. U yerda yuzining pastki yarmi haddan ziyoda katta bo‘lganligidan og‘ziga kata bir tosh solib olganday ko‘rinadigan qari bir xonim o‘tirgan edi.

Ul kishi dushmanlari bilan pinqillab, qo‘yga o‘xshashroq qilib:

– Bizga yordam etangiz! – dedi. – Hamma chiroylik xotinlar hayrat bozorida ishlashayotirlar, faqat siz o‘zingizgina negadir qochib yuribsiz. Nega bizga yordam qilay demaysiz?

Shundan keyin u xonim ketib, uning o‘rniga piyolachalari qator chizilgan kumush samovarning yoniga Anya o‘tib o‘tirdi. O‘sha kundan boshlab savdo-sotiq ham avj oldi. Bir piyola choy uchun Anya kam deganda bir so‘m olardi, haligi haybatlik ofitserlarga esa uch piyola ichirdi. Yozda Anya ko‘rgan g‘alati kiyimda emas, el qatori frak kiyib qavargan ko‘zli va bo‘g‘ma kasalli Artinif keldi. Ko‘zlarini Anyadan uzmasdan bir qadah shampanni shimirgach, yuz so‘m chiqarib berdi, keyin bir piyola choy ichib yana yuz so‘mliqni uzatdi – shularning hammasini ul bo‘g‘ma kasal taʼsiri bilan indamasdan qilardi. O‘z tabassumlari va qarashlaridan bu odamlarga katta bir zavq va nashadan o‘zga narsa yetmaganiga xo‘b ishongan Anya yog‘lamatil bilan o‘tgan-ketganlarni chaqirib ularning pullarini olardi. O‘zining faqat shu g‘avur-g‘uvurli porloq, kulib turuvchi hamda chilgisi, o‘yin va xushtorlari bor hayot uchungina yaratilganini ul endi anglar, ustiga bosib kelib boqmoqchi bo‘lgan va shu bilan muni qo‘rqitib kelgan eski qo‘rquv, endi shu topda unga hazilakam bir narsa bo‘lib ko‘rinardi; ul endi hech kimdan qo‘rqmas, faqat onasining bo‘lmaganiga va o‘zi bilan birga bu kunlarni ko‘rib sevinmaganiga afsus yeyardi.

Rangi o‘chgan, lekin hali o‘zini tetik ushlagan Petr Leontich qizining yoniga kelib, bir qadah konyak so‘radi. Otasining yarashmagan bir so‘z aytib yuborishidan qo‘rqib, Anya qip-qizarib ketdi (shunday kambag‘al, shunday sodda otasi borligi uchun hali ham xijolat tortardi) lekin otasi, konyakni ichdi yonidagi bir to‘da pul orasidan bitta o‘n so‘mliqni olib tashlagach, hech narsa demasdan, sipoliq bilan u yerdan yiroqlashdi. Bir oz o‘tgach, Anya otasining o‘z jo‘ra xonimi bilan grand-rond degan o‘yinda yonidag‘ilar bilan qo‘l ushlashib aylanishganini ko‘rdi. Lekin bu safar ul, o‘zining jo‘ra xonimini qattiq hijolatqa solib, uyoq-buyoqqa tentiraklanar va allanarsalar deb shovqin solardi. Shunda Anya mundan uch yilcha burun otasining bir o‘yin kechasida shunaqa tentiraklanib shovqin solg‘anlarini esladikim, natijada uni o‘z uyiga mirshablar olib borib qo‘yg‘anlar. Ertasi kuni esa gimnaziya direktori muallimlikdan haydamakchi bo‘lgan edi. Bu esdalikning shu topda kelishi qiziq!

Ko‘shk va shiyponlardagi samovarlar o‘chib, xorib-charchagan xayriyachi xonimlar tushkan pulni og‘zida toshi bor keksa xonimga o‘tkazgach, Artinif Anyani qo‘ltuqlab, hayʼat bozorida ishtirok qilganlar uchun dasturxon yozilgan zalga olib o‘tdi. Dasturxonga ko‘p emas, faqat yigirma qadar odam o‘tirgan, lekin shovqin katta edi. General hazratlari qadah ko‘tarib munday dedilar: «Bu nozu neʼmatlar bilan to‘la dasturxon ustida bugungi bozorning barpo qilinmog‘ig‘a sabab bo‘lgan bechorahol dasturxonlarning rivoji uchun qadah ko‘tarmoq beshak bo‘lmasa kerak». Birdan general turib: «Qarshisida to‘plar ham ojiz qolaturg‘an bir kuch»ning (yaʼni xotin-qizlarning) sharafiga qadah taklif qilgach, hamma erkaklar cho‘qishtirmoq uchun qadahlarini xonimlar tomong‘a uzatdilar. Xursandchiliq, kayf-safo juda joyida edi.

Anyaning uyiga uzatqan vaqtlarida tong otqan va oqsoch xotinlar bozor qilishqa chiqqan edilar. Ul juda xursand, xursandligidan mast-behush, yangi taʼsirlarga g‘arq bo‘lgan, xorib tolgan bir holda uyiga kelib naridan-beri ust- boshini yechdi-da yotog‘iga o‘zini tashlab darhol uyquga ketdi…

Kunduz soat ikkiga yaqinlashganda oqsoch xotin kirib uni uyg‘otdi va Artinif janoblarining ziyorat uchun kelganlarini maʼlum qildi. Anya tezgina kiyimlarini kiyib mehmonxonaga chiqdi. Artinifdan keyin ko‘p o‘tmay hayrat bozorig‘a ishtirok etgani uchun qulluq qilg‘ali general hazratlarining o‘zlari keldi. General tillari bilan bokal tatib va lablarini kavshab turib Anyaga qaradi va uning qo‘lini o‘pdi, so‘ngra mundan so‘ng ham kelib turishqa ruxsat so‘ragach qaytib ketdi. Anya esa hayron bo‘lib xuddi afsunlangandek hayotidagi o‘zgarishning, ajib o‘zgarishning muncha tez bo‘lg‘anig‘a ishonolmay mehmonxonaning o‘rtasida turib qoldi; xuddi shu vaqtda eshikdan eri Modest Alekseevich kirib keldi… Endi ul odam muning oldida Anya o‘zi ko‘rib yurgan va kuchli odamlar bilan katta odamlar oldidag‘i qiladig‘an odatini qilib mulozamat, xushmuomalalik, qullar va xizmatkorlar taʼzimi bilan to‘qtagan edi; Anya bu ishi uchun o‘ziga hech narsa yetmasligiga ishong‘ani holda, xursandliq, achchiq va nafrat bilan har bir so‘zini dona-dona chiqarib turib dedi:

– Chiqing bu yerdan, hayvon!

Shundan keyin Anyaning hech bir bo‘sh kuni bo‘lg‘ani yo‘q, negakim ul bugun shahar tashqarisida bo‘ladigan tafarrujga ertaga ot yo arava sayohatlarig‘a, indinga teatru o‘ying‘a ishtirok qilardi. Har kun tongg‘a yaqin uyga kelar, eri bilan bir yotoqda yotmasdan joyini yerga solib mehmonxonada yotar, so‘ngra guldastalar ostida qanday uxlag‘anini taʼsirlik qilib hammaga aytib berardi. Unga ko‘p pul kerak bo‘lardi, lekin endi bu to‘g‘rida eridan sira qo‘rqmasdan uning pullarini o‘z puliday ishlatardi; pul kerak bo‘lsa eridan so‘rab yoki talab qilib o‘turmas, faqat xat yuborar yo bo‘lmasa «ushbuni topshirg‘uvchig‘a 200 so‘m berilsin» yoki «to‘qtovsiz 100 so‘m to‘lansin» deb bir parcha qog‘oz yozardi.

Pasxa bayramida Modest Alekseevichga ikkinchi darajalik Anna nishoni tegdi. Shu to‘g‘rida qulluq qilg‘ali generalning yoniga borg‘anida, general, o‘qib turg‘an gazitini bir chekkaga olib qo‘yib kursiga mahkamrak o‘rnashdi.

So‘ngra, o‘zining qizil tirnoqli oq qo‘llarig‘a qarab turib:

– Demak, endi sizning Annangiz uchta bo‘ldi: biri ko‘kragingizda, ikkisi bo‘yningizda, – dedi.

Modest Alekseevich qattiqroq kulib yubormayin deb ehtiyot yuzasidan ikki barmog‘ini lablariga qo‘yib turib:

– Endi kichkinagina bir «Vladimircha» dunyoga kelmaganini kutishka to‘g‘ri keladi. U holda o‘z tarbiyalariga olmoqlarini so‘rashga jurʼat qila olaman.

Ul bu so‘zlari bilan IV nchi darajalik Vladimir nishonini qasd qilgan edi va shu ondayoq – bu qadar hikmatlik va o‘tkur kinoya topqanini qanaqa qilib hammaga aytib berajagi to‘g‘risida o‘ylab ketdi, so‘ngra yana shunaqa hikmatlik biror narsa topib aytmakchi bo‘lg‘an edi, general hazratlari yana gazita o‘qushqa tushdilar va «bas» deganday qilib boshlarini tebratdilar.

Anya bo‘lsa hamma vaqt uch otli izvoshlarda kezar, Artinif bilan ovga chiqar, bir pardalik pesalarda o‘ynar, kechki ovqatni boshqa joylarda qilar, o‘zlarinikiga juda kam kelardi. Ovqatini ular o‘zlari qiladilar. Petr Leontich ichkilikka burung‘idan ko‘proq berilgan, pul degan narsa yo‘q va fisgarmoniya allaqachonlar qarzga sotilib ketkan edi. Bolalari yolg‘iz o‘zini ko‘cha-ko‘yga chiqarmaylar, yo‘qolib netmasin deb hammalari kuzatib yurardilar; bir kun Straokiev ko‘chasida izvosh chopishlari vaqtida ular Anyaga duch keldilar: Anya ikki ot qo‘shulgan, lekin chekkadagi ot yolg‘iz chopib borish uchungina bo‘sh qilinib bog‘langan va kucher kursisida Artinifning o‘zi o‘tirg‘an izvoshda edi. Petr Leontich boshidan «tsilindr» shapkasini oldi, so‘ngra ularga allanima deb qichqirmoqchi bo‘lgan edi, Petya bilan Antosha darhol uni qo‘tuqqa olib:

– Qo‘ying otajon… Bas, otajon… – deb yolvorishdi.$kitap$, 1735) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('chexov-hikoyalari', 'uz', 1, $kitap$Xunuk ish$kitap$, $kitap$35 yoshlarda, zaif mijozli va tajang, tib statistikasiga oid bir nechta kichik-kichik asarlari hamda “maishiy masalalar” deganimiz muammolarga qiziqib berilishi bilan o‘z o‘rtoqlari orasida nom chiqargan zemstvo doktori Grigoriy Ivanovich Ovsennikov, bir kun erta bilan o‘z xastaxonasini aylanib yurib kasal ko‘rmakda edi. Uning ketiga odat bo‘yincha uning o‘z feldsheri – semiz yuzli yotiq va uzun sochli hamda qulog‘ida sirg‘asi bor chol – Mixail Zaxarovich tushgan edi.

Doktor kasallarni ko‘rishka endigina boshlagan ediki, ikki chaqaga arzimayturg‘an bir narsa unga juda xunuk ko‘rindi, yaʼni feldsherning jiletkasi shundoqqina burushib qaytoqi bo‘lib yotar, bechora feldsher qancha – o‘nglab to‘g‘rilasa ham na burishig‘a va na qaytaqisi yozilmas edi. Uning ko‘ylagi ham xuddi jiletkasi singari burushib qayishib yotmoqda; uzun, qora syurtugi, shimi va hatto bo‘yinbaqbaqasining u yer-bu yerlarini shundoqqina mayda par bosqan edi. Aftidan, feldsher butun kechani kiyimi bilan uxlab o‘tkazgan va jiletkasini tortib bo‘yin oqisini o‘nglagan vaqtlardagi avzoiga qaraganda, ustidagi butun kiyimi shu tobda o‘ziga og‘irlik qilardi…

Doktor diqqat bilan bir qaragach, ishning nimadan iborat ekanini angladi. Feldsher tentiraklanmas savollarga to‘g‘ri javob berar, lekin o‘lgudek tund va beʼmani yuzlari, so‘nuk ko‘zlari, tomoqlarida va qo‘llarida ko‘rilgan qaltiroq, ust-boshidagi parishonlik hammadan muhimi: o‘zini tabiiy holda tutish uchun kun sara etishi va o‘zining haqiqiy holini yashirishga urinishi uning hozirgina yotoqdan turib chiqqanini, uyquga qonmaganini va kechadan beri o‘ziga kelmasdan qattiq mast bo‘lib yurganini ko‘rsatib turardi. Ul hozir o‘lgudek qiynalib, ichkilikning kayfi tarqalgandan so‘nggi «lanjligini» kechirmakda va o‘z ko‘ziga o‘zi xunuk ko‘rinmakda edi.

O‘ziga yarasha sabablar bilan feldsherni yoqtirmayturgan doktor shu yerda unga “ko‘rib turibmanki, o‘lgudek mastsiz!” demoq uchun o‘ziga kuchli bir tilak sezdi. Uning ko‘ziga jiletka, uzun syurtuk, sergash quloqdagi sirg‘a birdan juda xunuk ko‘rinib ketdi. Lekin o‘zidagi adovat hissini bosib turib hamma vaqt qilgani kibi yumshoqliq va muloyimliq bilan:

– Gerasimga sut ichirdingizmi? – deb so‘radi.

Mixail Zaxarovich ham yumshoqliq bilan:

– Hov, ichirdim… – deb javob berdi.

U – Gerasim degan kasal bilan gaplashib turub doktor harorat darajalari yozilaturg‘an qog‘ozga nazar soldi va jonidan tuqqanga kelgan adovat hissini bosmoq va bir narsa demakdan saqlanmoq uchun damini ichiga oldi, lekin yana chidolmasdan dag‘allik bilan va bo‘g‘ilib turib so‘radi:

– Nega harorat darajasi yozilmabdir?

Mixail Zaxarovich yumshoqlik bilan:

– Yo‘q, yozilgan! – dedi, lekin qog‘ozni ko‘rib harorat darajasining chinakam yozilmaganini bilgach, gangirab qoldi va hayronliq maqomida yelkasini qoqib dedi:

– Bilmadim, bu balki, Nadejda Osipovnaning…

Doktor davom qilib:

– Kecha kechqurungisi ham yozilmabdir! – dedi. – Mastlikdan boshqa ishingiz yo‘q sizning! Hozir ham o‘lgudek mastsiz! Qani qaerda Nadezda Osipovna?

Bu Nadejda Osipovna degan doya xotin har kun erta bilan yana bog‘lash chog‘ida hozir bo‘lmog‘i lozim esa-da, ul bugunlik tunda xastaxonada yo‘q edi. Doktor tegrasiga nazar soldi va shunday ko‘rindikim, bu xona (palata) supurib-siyrilmagan, hamma narsa sochilib yotadi, kerak ishlarning hech biri qilinmagan va hamma narsa feldsherning xunuk jiletiga o‘xshab buklanib ezilgan, mijiqlangan va mayda parlar bilan urtulgan; va shunda uning ustidagi oq yaktagini yechib tashlab, shovqin solib, hamma narsani qoldirib “tuuuf” deb chiqib ketkisi keldi. Lekin zo‘rg‘a o‘zini bosib olib yana xastaxonani aylanishda davom etdi.

Gerasimovdan so‘ng butun o‘ng qo‘lining go‘shtlar orasidagi kavakliklari shishgan operatsiya talab kasalllardan birisining navbati keldi. Muning qo‘lini yechib bog‘lash kerak edi. Doktor uning qarshisida taburetkaga o‘tirib og‘riq qo‘l bilan shug‘ullana boshladi.

Kasalning qo‘lini asta sekin yechib turub:

“Bu kishi (feldsherni aytadi) kechagi kunni butun nom qo‘yish to‘yida o‘ynab o‘tkazganlar” – deb o‘yladi. – Shoshmay turing, ko‘rsatib qo‘yaman men sizga nom to‘yini. Unday desam nima qila olar edim men muni? Hech narsa qilolmayman”.

Shishkan va qip-qizarib ketgan qo‘ldagi illatni ushlab ko‘rib dedi:

– Iskalpel!

O‘zining juda hushyorlig‘ini va har qanday ishga yarag‘anini ko‘rsatmak istagan Mixail Zaxarovich, bir nafas ichida iskalpelni olib do‘qturga uzatdi.

– Muni emas, yangisidan bering! – dedi doqtur. Feldsher yo‘rg‘alagancha yara bog‘lash asboblari to‘la yashik yonig‘a borib shoshib-pishib uni timiskilamakka boshladi. Ul kasal qarovchi xotinlardan birisi bilan allanimalar to‘g‘risida uzoq visrashdi, kursi ustidagi yashikni u yoq-bu yoqqa to‘lg‘ab sharaqlatdi allanimani bir-ikki martaba yerga tushurdi, do‘qtur bo‘lsa u yoqdan ko‘z tutib o‘turar va haligi visrashlar va sharaqlashlar uchun juda yomon g‘ashini keltirardi.

– Topay dedingizmi? – dedi ul. – Siz balki barcha narsalarni pastda qoldirib chiqqandursiz…

Feldsher chopib kelib do‘qturga ikkita skalpel uzatdi va o‘zini ehtiyot qilaolmasdan, nafas olaturub hovurini unga tomon sovurdi.

Doktor jahli chiqqanidan qaltirab turib:

– Bular emas! – dedi. – Men sizga o‘zingiz tushunaturg‘an qilib aytayotirman: yangilaridan bering! Yo‘q, qo‘ying, uyingizga borib uxlaganingiz yaxshi, og‘zingizdan xum-xum aroq isi kelayotibdi. O‘zingizga ega emassiz shu topda.

Achchig‘idan qaltirab turib:

– Yana qaysi pichoqni aytasiz? – deya so‘radi feldsher ham va hayron bo‘lib sekingina yelkasini qoqib qo‘ydi.

Hamma kasallar va kasal qarovchi xotinlarning ko‘zi o‘zida bo‘lganlig‘idan ul o‘z-o‘zidan xafa va xijolat edi va o‘zining xijolat bo‘lganidan ish qilolmayotganini ko‘rsatmak uchun salgina kulimsirab yana burung‘i gapini takror qildi:

– Yana qaysi pichoqni aytasiz?

Doktur o‘z ko‘zining yoshlanmoqda va barmoqlarining qaltiramoqda bo‘lg‘anini his qildi. Ul tishini tishiga qo‘yib turib titroq ovoz bilan dedi:

– Boring, uxlab chiqing! Men mast odam bilan gaplashib turishni xohlamayman…

– Siz mendan faqat ish ustidagina o‘pkalay olasiz, – deya so‘zida davom etdi feldsher, – basharti masalan, men ichkilik ichkan bo‘lsam hech kimning hech narsa demakka haqi yo‘q. Men xizmatdamanmi, axir? Yana nima kerak sizga! Xizmatdamanmi axir?

Doktor tez o‘rnidan turdi va nima qilg‘anlig‘ini o‘zi ham bilmamasdan kuchining boricha uqtalib turib, feldsherning yuziga tarsaki tortib yubordi. Ul nima uchun bu ishni qilayotqanini anglamas, lekin shapaloq zarbasi to‘g‘ri borib feldsherning yuziga tekkanini hamda tuppa-tuzuk, yaxshi, ahli ayol sohibi, taqvodor va o‘z qadrini o‘zi bilaturg‘an bir odamning sandirag‘lanib kelib, bir-ikki chapchig‘andan so‘ng xuddi to‘pqa (kaptavg‘a) o‘xshab, taburetkaga borib tushganini ko‘rgach, butun bir zavq his qildi. Yana bir marta urushni uning ko‘ngli juda istagan bo‘lsa-da, o‘ziga yomon ko‘ringan odamning yuzlari bilan bir qatorda kasal qarovchi xotinlarning oppoq oqargan, iztirobqa tushgan yuzlarini ko‘rganidan so‘ng uning haligi zavq tuyishi qolmadi, so‘ngra qo‘l siltab yugurganicha chiqib ketdi.

Tashqariga chiqqan ediki, unga Nadijda Osipovna degan qari qiz duch keldi; 27 yoshlarda bo‘lg‘an, sariq chehrali va parishon sochli bu qiz xastaxonaga kelayotir edi. Ustiga qizil chit ko‘ylagining etagi juda tor tikilganidan ul juda mayda va serqadam yurardi. Ul ko‘ylagini shildiratib bosqan qadamg‘a moslangan yelka qoqishlar bilan hamda o‘z-o‘zicha sho‘x bir qo‘shuq aytqanday boshini tebratib kelardi.

Xastaxonadag‘ilar bu qizni “suv qizi” deb atab shu bilan uning qoshiga tekkanlarini o‘ylab.

“Hey suv qizi” deb o‘yladi doktor va bu mayda qadam o‘z-o‘ziga xushtor satangchaning adabini berajagini o‘ylab sevinib ketardi.

Uning yoniga yetgach:

– Qaysi go‘rlarda daydib yuribsiz? – deb qichqirdi ul. – Nega xastaxonada yo‘qsiz? Harorat darajalari yozilmag‘an, hammayoq besaranjom, feldsher mast, siz 12 gacha uxlaysiz!… Boshqa joy qidiring o‘zingizga! Mundan so‘ng bu yerning xizmatchisi emassiz!

Uyiga qaytib kelgach ustidagi yaktak to‘n bilan belga bog‘langan sochiqni ustidan tortib olib jahl bilan ikkovini ham bir burchakka irg‘itdi so‘ngra o‘z kabinasiga kirdi.

– Bu qanday odamlar, yo rabbiy, qanday odamlar! – deya g‘udurandi ul – bular ishga muvonat qila turg‘an muovinlar emas, ish dushmanlari! Toqat yo‘q mundan nari bu xizmatqa! Bo‘lmaydi! Ketaman!

Yuragi mahkam tepar, butun aʼzoyi badani dir-dir qaltirar va yig‘lagisi kelardi, endi shu tuyg‘ulardan qutulmoq uchun o‘zini turli o‘ylar bilan yupatmoqqa boshladi, yaʼni o‘zining haqligini va feldsherni urmoq bilan yaxshi ish qilganini o‘yladi. Ishning eng yomon joyi shundaki, deb o‘yladi ul, bu feldsher bu xastaxonag‘a to‘g‘ri yo‘l bilan emas, zemstvo idorasi raisinikida xizmat qilaturg‘an xolasining himoyati bilan kirgan (bu obro‘li xola baʼzida o‘zini qaratmoq uchun xastaxonag‘a kelib qolsa xastaxonani xuddi o‘z uyidagi bilib ish qilg‘anini va o‘zining benavbat qabul qilinishini talab qilg‘anini ko‘rmak odamda hayrat qo‘zg‘atadi). Feldsher intizomga juda kam rioya qiladi, bilimi oz va bilgan qadarisini ham sira anglamaydi. Ul badmast, dag‘al, iflos kasallardan pora oladi va zemstvo dorilarini o‘g‘irlab sotadi. Yana hammaga maʼlumki, bu odam xususiy tabiblik bilan ham shug‘ullanadi, xususiy odamlarnikiga qatnab kasallarni yashirin qaraydi, ularga allaqanday dorilarni o‘zi tayyorlab beradi. Nima ko‘p, aldoqchi tabib ko‘p, shularning bittasi bo‘lsa ham mayli edi-ku-ya, lekin bu o‘z «jahli» ni «ilm» deb bilgan va haqiqiy ilmga ko‘nglida dushmanlik asraydigan aldoqchilardan. Kelgan kasallarga doktordan yashirincha «banka» qo‘yadi va ulardan qon oladi. Yuvuqsiz qo‘l bilan operatsiyalarga kiradi, yaralarni hamma vaqt zond (yara kaltakchasi) bilan ko‘radi; uning haqiqiy fanga va nihoyat darajada oliyjanobliqqa istinod etgan doktorlar tabobatidan na qadar chuqur va mardona nafrat etganini anglamoq uchun shuning o‘zi ham basdir.

Qo‘llaridagi qaltiroq bosilgandan so‘ng doktor yozuv ustoli ustiga o‘tib o‘tirib “Uprava” (shahar idorasi) raisiga xat yozdi: “Hurmatli Lev Trafimovich! Agarda shu xat tekkandan keyin Upravangiz feldsheri Smirnovskiyni xizmatdan bo‘shatib mening o‘zimga kerakli muovinlarni o‘z bilganimcha olmoq huquqini bermasangiz, u holda “mendan so‘ng meni ….. falon xastaxonaning doktori deb hisob qilmasligingizni va o‘rnimg‘a boshqa odam aqtarish harakatida bo‘lmog‘ingizni so‘ramoqqa o‘zimni majbur deb bilaman. Lyubov Fyodorovna bilan Iosifjonga hurmatlar. Ehtirom bilan G.Ovchinnikov». Xatni o‘qib chiqqanidan so‘ng doktor uni juda qisqa va istalgan qadar rasmiy emas deb topdi. Boz ustiga ish xususida, rasmiy ravishda yozilgan xatda Lyubov Fyodorovna bilan Iosifjonga (raisning kichik o‘g‘lini Iosif deb atardilar) hurmatlar arz qilinishi juda ham kelishmagan narsa edi.

“Iosifning nimaga keragi bor, padariga laʼnat!” deb o‘yladi doktor va xatni yirtib tashlab boshqasini o‘ylay boshladi.

Ochiq terazaning yonig‘a o‘tirgan va ko‘zi ko‘chadagi hangomalarda bo‘lgan doktor “marhamatlik afandim”… deb xatning sarlavhasini o‘yladi; bu vaqtda ko‘chadan qoqila-qoqila, lapanglab olib shoshilganlaricha o‘rdak va o‘rdakchalar o‘tib boradilar, ularning bu ketishlari hovuz tomonga bo‘lsa kerak; o‘rdaklardan bittasi yo‘ldan allaqanday bir ichak parchasi topib olib darrov yutib yuborib edi, tomog‘iga tiqilib qoldi, shekili “g‘a-g‘alab” dunyoni buzdi, boshqa bittasi yugurib kelib, ichak parchasini uning tomog‘idan tortib olib edi, uning ham tomog‘iga tiqildi. Olisda devor taglarida yosh arg‘uvon daraxtlaridan maysa yuziga tushgan ola ko‘lankada, oqsoch qiz Darya piyova sho‘rva uchun nordan ko‘kat yig‘ib yuradi… har xil ovoz eshitilar… Zot degan kucher qo‘lida tugunchasi bilan va xastaxona darvozaboni Manuel iflos partug‘i bilan ombor oldida to‘qtag‘anlar, kulib-kulib allanarsa to‘g‘risida so‘zlashardilar.

«Bular mening feldsherni urganim to‘g‘risida so‘zlaylar»… deb o‘yladi doktor. Bugunning o‘zidayoq butun uezd xalqi bu hangomani eshitdi… Xo‘p: Marhamatli afandim!.. Agarda upravangiz”…

Upravaning hech bir vaqt feldsher deb o‘zidan kechmayajagini Avsennikov kabi shunday yaxshi bir doktordan ajralgandan ko‘ra butun uezdni feldshersiz qoldirishni ortiq ko‘rajagini doktorning o‘zi yaxshi bilardi. Mana endi, xatni olar-olmas uch otli izvoshqa o‘tirib Lev Trafimovichning o‘zi yetib keladi-da, mana munday deb so‘z boshladi: “Nima qilganingiz bu, azizim? Nima bo‘ldi, azizim sizga, azbaroyi xudo! Nega axir! Nima uchun! Qani o‘zi? Chaqiring darov, bachchag‘arni! Haydash kerak! To‘qtovsiz haydash kerak! Ertaning o‘zidayoq, laʼnatining asari ham qolmasin bu yerda!» Undan keyin doktor bilan birga o‘tirib ovqat qiladi. Ovqatdan keyin anavi pushti qoplamali yumshoq kursiga chalqamchasiga cho‘zilib yotadi-da, betiga gazit qo‘yib, xurrak tortib uyquga ketadi; uyquga to‘ygandan keyin chanqog‘i qonguncha choy ichadi, so‘ngra doktorning yoniga olib o‘z uyiga ketadi. Doktor u kecha unikida yotib qoladi, shu bilan feldsher ham xastaxonada qolib, doktor ham ishdan ketmaydigan bo‘lib masala tugaydi.

Doktorning ko‘ngli masalaning boshqacha hal bo‘lishini istardi. Ul feldsher xolasi zo‘r kelsin, uprava muning sakkiz yillik yaxshi xizmati borligiga qaramasdan, hech bir eʼtirozsiz va hatto jon deb ketish to‘g‘risidagi arizasini qabul qilsin deb shuni istardi. Ul o‘zi o‘rganib qolgan xastaxonasidan ajralishlarini «Vrach» (doktor) gazetasiga xat yozishlarini, o‘z o‘rtoqlarining munga muhabbat va upravaga nafrat bildirib yozuvlar taqdim etishlarini tasavvur qiladi…

Ko‘chadan suv qizining kelayotgani ko‘rildi. Ul mayda bosib va kuylagini shildiratib terazaga yaqin keldi-da: «Grigoriy Ivanovich, kasallarni o‘zingiz borib ko‘rasizmi yo o‘zimiz ko‘rib qo‘ya qolamizmi?» – deb so‘radi.

Ko‘zlari esa bu vaqtda «sen bir qizib olib yana bosilding, endi o‘zing xijolat tortayotirsan, men oliyjanob odamman va munday narsalarni pisand qilmayman», deb turardi.

– Yaxshi. Hozir boraman, – dedi doktor.

Yana partug‘ini kiyib sochiqni beliga bog‘lab xastaxonaga tomon yo‘naldi.

“Uni urganimdan keyin qochganim yaxshi bo‘lmadi… – deb o‘yladi ul yo‘l bo‘yi. – Men xijolat bo‘lganday yo qo‘rqqanday ko‘rinib qoldim… Yosh bolaning ishini qildim… Xunuk ish bo‘ldi!”.

Unga shunday tuyilardikim, endi xastaxonaga kirsa, kasallar unga dadil qarag‘ali ham botinolmaydilar va o‘zi ham ulardan xijolat tortadi, lekin ul xastaxonaga borib kirganda kasallar bemalol yotaberdilar va unga ko‘z uchidagina jinday nazar tashlab qo‘ydilar. Sil kasal Gerasimning yuzlarida tamom loqaydlik alomatlari ko‘rinar va doktorga “u sening achchig‘ingga tegdi, sen unga jindak adab bergin… Shunday qilmasangham azizim, yaramaydi o‘zi” deganday bo‘lardi.

Doktor kasalning qip-qizarg‘an qo‘lidagi ikkita yarani ochib yana qaytadan bog‘ladi, undan keyin xotinlar bo‘limiga o‘tib, u yerda bir ayolning ko‘zini operatsiya qildi, butun shu ishlarni suv qizi orada hech narsa o‘tmagan va hech narsa o‘z joyida bo‘lganday bo‘lib yurib, unga yordam qilishdi. Yotgan kasallar ko‘rilib bo‘lgandan keyin ikkinchi kasallarni ko‘rish boshlandi. Doktorning kichkinagina qabulxonasining terazasi karrakday ochiq edi. Teraza supachasiga o‘tirib bir ozgina engashgan kishiga o‘zidan bir gazgina joydagi maysalarni ko‘rish hech gap emasdi. Kecha kechqurun chaqmog‘i bilan birga qattiqqina do‘l yog‘ib o‘tganligidan maysalar biroz shishayib va yiltirab ko‘rinardilar. Terazaning yonidan o‘tib handaq tomoniga ketadigan kichkina so‘qmoq yo‘l yuvingan kibi ko‘rinar, uning ikki tomoniga sochilg‘an va dorixonadan chiqqan siniq idishlari ham yuvinganday ko‘rinar va quyosh nurlari ostida o‘yinlar qilib ko‘z qamashdirarliq darajada porloq shuʼlalarini atrofga yoyardilar. Undan sal narida so‘qmoq yo‘lning u yog‘ida bashang va ko‘m-ko‘k kiyimlar kiygan yosh archalar bir-birlariga kirishibyotalar, ulardan narida qog‘oz singari oppoq badanlarini ko‘rsatib qayin daraxtlari cho‘zilishqanlar, qayinlarning yel bilan yumshoqqina qaltirovchi ko‘m-ko‘k yaproqlari orqali moviy va tagsiz osmon ko‘rinadi. Terazadan qarasaq, so‘qmoq yo‘lda irg‘ishlab yurgan chug‘urchuqlar o‘zlarining tentak tumshuqlarini teraza tomonga burib cho‘chisakmi, yo‘qmi, – degan masalani hal etishar va cho‘chishga qaror bergach, bir-bir ketin uchishni bilmaganday doktorni ermak qilganday quvnoq shovqinlar bilan qayinlarning uchlariga tomon ko‘tarilalar…

Yodoformning og‘ir hidi orqali bahor kunlarining sofligi va muattarligi his etilib turadi… Yengil havo!

– Anna Spridonovna! – deb chaqirdi doktor.

Qabulxonaga qizil ko‘ylakli yoshgina bir ayol kirib kelib burchaklardagi tasvirlarga qarab bir ibrat qilib oldi.

– Qaering og‘riydi? – dedi doktor.

Ayol o‘zi kirgan eshik va aptekaga chiqaturgan daricha tomonlarga gumon bilan ko‘z qirini tashlab bir qarab olgandan so‘ng doktorga yaqin kelib:

– Bolam yo‘q! – deb pichradi.

Aptekadan suv qizining baqirgani eshitildi:

– Yozilmagan kim bor? Kelib yozilinglar!

Doktor ayolni ko‘raturib o‘yladi: “..Uning hayvonligi shundaki, butun umrimda birinchi martaba meni birovga qarshi qo‘l ko‘tarishka majbur qildi. Men shu choqqa yetib birov bilan urushqan kishi emasdim”.

Anna Spridonovna chiqib ketdi. Undan keyin uyat kasali bor bir chol, so‘ngra uchta qo‘tir bolani ergashtirib bir ayol kirdi va ish degan qaynadi. Feldsher ko‘rinmadi. Darchaning u yog‘ida aptekada ko‘ylagini shildiratib va idish-oyoqni jaranglatib yurib suv qizi bidrardi; ul operatsiyaga qarashmoq yoki retsept olmoq uchun tez-tezda qabulxonaga ham kirib turar va o‘zining hali ham boyagi joy hamma ish joyida bo‘lganday olib yurardi.

Doktor doya xotinning ovozini tingsharkan, o‘ylardi:

“Feldsherni urganimga bu juda xursand. U axir feldsher bilan it- mushuk bo‘lib yashardi, shuning uchun feldsherni bo‘shatsalar u to‘y qiladi. Kasal qarovchi xotinlar ham quvonsalar kerak… Naqadar yomon!»

Qabulning eng qizg‘in chog‘ida doktorga shunday tuyuldikim, bu doya xotin ham, kasal qarovchilar ham, hatto manna bu kasallar ham hammasi o‘zlarini ataylab loqayd va xursand ko‘rsatmakka tirishalar. Ular uning xijolat bo‘lib o‘ng‘aysizliq sezganini anglagan kibilar, lekin odob saqlag‘on bo‘lib bilmamishka solinalar. Va ul o‘zining hech bir xijolat tortmag‘onini bildirmak bo‘lib achchiq bilan:

– Hoy, kim bor uyoqda? Eshikni yop! Shamol kirayotir! – deb qichqiradi.

Holbuki u o‘zi xijolat tortib qiynalmoqda edi. Qirq beshta kasalni qaragandan keyin ul shoshilmasdan xastaxonadan chiqdi. Bu orada uyga kirib yelkasiga och qizil ro‘mol tashlashga ulgurgan doya xotin og‘zida popiris va parishon sochlari orasida gullar bo‘lgani holda shoshilib sahndan o‘tib bormoqda edi, shu ketishda yo xususiy kasallarni ko‘rgali yo mehmondorchiliqqa borardi. Xastaxona ostonasida kasallar indamasdangina o‘zlarini oftobga solib o‘tirardilar. Chug‘urchuqlar o‘sha burung‘i shovqunlarini qo‘ymasdan kapalak ovlamoqda edilar. Doktor bir tevarak atrofga qaragach, butun shu tekis va tinch jonivorlar orasida yoyaninaning buzulgan pardalari o‘xshash, ikki maxluqning qalqonlarning hammanikidan ochiq ajrab turganini va ikki chaqaga arzimaganini o‘ylab ketdi; ularning biri o‘zi, yana biri feldsher edi. Feldsher hozir ehtimol, bir oz uxlab olay, debyotqandir, lekin aybning o‘zidan o‘tganini, tahqir etilganini va joydan quruq qolganini o‘ylab sira uxlolmay entikaturg‘andir. Uning ahvoli juda og‘ir. Burun hech kim odam bolasini urmagan doktor esa o‘zining o‘z maʼsumligini bir umrga yo‘qotgan kibi his etardi. Ul endi feldsherni ham ayblamas va o‘zini ham oqlamas, yolg‘iz hayron bo‘lardiki: umrimda hatto itni urmagan, shunday odobli odam qanaqa qilib birovni ura oldim? Uyiga qaytgach, kabinetidagi yumshoq kursiga cho‘zilib, yuzini kursining suyanchig‘iga burib bu xilda o‘ylay boshladi:

“U o‘zi yaramas, ishka zarar keltiradigan odam; shu bilan uch yildan beri ishlab toza toqatim toq bo‘ldi, shunday bo‘lsa ham qilgan ishimni hech bir narsa bilan oqlab bo‘lmaydi. Men o‘zimning yuqorilig‘imdan foydalandim. U o‘zi menga tabiiy, ham gunohkor va muning ustiga mastligi ham bor bir odam edi, men bo‘lsam ham uning kattasi, ham haqli va ham hushyor bir odam edim… Demak, men undan yuqori edim. Ikkinchidan, men uni shunday odamlar oldida urdimki, ular meni xastaxonaning obro‘yi deb bilardilar, demak men ularga juda xunuk namuna bo‘ldim”…

Doktorni kunduz ovqatga chaqirdilar… Ul bir necha qoshiq karam sho‘rva ichdi-da ustaldan turib ketib yana yumshoq kursiga cho‘zildi.

Yana o‘ylashda davom qildi:

“Endi nima qilayin? Mumkin qadar tezlik bilan uning ko‘nglini olish kerak… Lekin qaysi yo‘l bilan? Ul o‘zi sodda bir odam bo‘lganlig‘idan duelni ahmoqliq asari deb biladi yoki anglamaydi. Agar o‘sha xonaning o‘zida, kasallar va qarovchilar oldida undan kechirim so‘rasam, u holda bu narsa yolg‘iz meni qondira oladi, uni qondirmaydi, u o‘zi past odam, mening kechirim so‘rashim qo‘rqoqlik, nomardlik asari deb bilib ustimdan kattalarga arz qilishdan ham toymaydi. Muning ustiga men undan kechirim so‘rasam xastaxonada katta-kichikni rioya qilish degan narsa qolmaydi. Unga pul taklif qilsam-chi? Yo‘q, bu axloqsizlik bo‘ladi va pora berganga o‘xshaydi. Shu topda agar aytaylik, masalaning hali uchun o‘z ustimizda turgan kattalarga, yaʼni upravaga murojaat qilsaq-chi… U holda uprava yo menga “xayfsan” eʼlon qiladi, yo meni bekor qiladi… Yo‘q, bekor qilmaydi meni. Undan keyin xastaxonaning o‘z sirlik ishlariga upravaning aralashib yurishi ham yaxshi emas, shu bilan upravaning munga hech bir haqi ham yo‘q”…

Oradan uch soat o‘tgandan so‘ng doktor hovuz tomonga cho‘milgali keta turib o‘yladi:

“Men ham shunday hollarda boshqalar nima qilsa, shuni qilib qo‘ya qolsam bo‘lmaydimi? Yaʼni mayli, ul meni hukmga tortsin. Shubhasiz, ayb menda, men o‘zimni oqlab o‘tirmayman, Mirovoy sudya meni qamoqqa hukm qiladi. Shu bilan haqorat etilgan tomon qanoat hosil qiladi, meni xastaxonaning obro‘yi deb bilganlar esa mening haqsizlig‘imni anglaydilar”.

Bu fikr o‘ziga maʼqul bo‘ldi. Topgan fikridan xursand, masalaning yaxshi hal etilganini va mundan topqirroq bir qaror topish mumkin emasligini o‘yladi.

Suvga kirarkan va bir turkum mayda oltin rangli «karas» baliqchalari undan cho‘rchib qochganlarini tomosha qilarkan:

“Albatta, juda soz! – deb o‘yladi ul. – Mayli, hukmga tortsin… Bu uning o‘zi uchun juda o‘ng‘ay, chunki baribir u bilan mening oramiz juda yomon buzilgan va bu voqeadan so‘ng ikkovimizdan birimiz xastaxonadan ketmasak bo‘lmaydi”.

Kechqurun doktor askar boshlig‘i bilan qarta o‘ynab kelmakchi bo‘lib ikki g‘ildirakli izvoshchani qo‘shqali buyurdi. Shapkasi bilan paltosini kiygan va chiqib ketishga tayyor bo‘lgani holda o‘z kabinetining o‘rtasida turib qo‘lqoplarini kiymakda ediki, tashqaridag‘i eshik g‘iytillab ochildi-da, allakim sharpasizgina dahlizga kirdi.

– Kim u? – deb so‘radi doktor.

– Men edim… – deya bo‘g‘iq javob qildi kirgan kishi.

Birdaniga doktorning yuragi o‘ynab xijolatdan va allaqanday anglashilmagan qo‘rquvdan tanlari durkirab ketdi. Feldsher Mixail Zaxarovich (kirgan o‘sha edi) ohistagina yo‘talib betlayolmasdan kabinetiga kirib keldi. Bir oz jim turgach, ul gunohkor odam singari bo‘g‘iq ovoz bilan:

– Kechiringiz meni, Grigoriy Ivanovich! – dedi.

Doktor gangib, nima deyishini bilolmay qoldi. Feldsherning bu yerga bo‘yin egib kechirim so‘ragali kelgan bo‘lsa-da, “xristian muteligi” bilan va shu muteliq orqasida dilozorni xijolat qilmoq uchun kelmasdan “nafsimni bir ishqilib o‘ldiramanu kechirim so‘rayman, balki meni haydamas va burda nondan mahrum qilmaslar” degan soddacha xayol bilan kelganligini ul bilardi. Odam bolasining haysiyati uchun mundan ham og‘ir narsa bormi?

– Kechiringiz… – dedi takror feldsher.

Unga qaramasqa tirishib va hali ham nima deyishini bilmagan doktor:

– Menga qarang… – deb gap boshladi. – Mana qarang… men sizni tahqir qildim, shu uchun… shu uchun jazomni tortishqa, yaʼni sizni qondirishqa tegishman… Duelga siz unamassiz… Unday desam duelga o‘zim ham unamayman. Men sizni tahqir qildim, endi siz… mening ustimdan miravoy sudg‘a arz qilsangiz bo‘ladi, shu bilan men ham jazomni tortqan bo‘laman… Ammo ikkovimizning bir yerda turishimiz yaramaydi… Ikkovimizdan yo siz, yo men chiqib ketishimiz kerak bu yerdan! – Shu yerda doktorning joni chiqdi. – Yo rabbiy! Nima deyapman men! – dedi. – Naqadar ahmoqliq! Xullas, siz ariza bering! Ammo mundan so‘ng ikkovimiz birga xizmat qilmaymiz! Yo men, yo siz… Ertagayoq eltib bering!

Feldsher ko‘zini tepaga qayrib doktorga qaradi va uning bo‘zargan, xiralashgan ko‘zlarida juda yaqqol nafrat olovlari porladi. Ul doktorni shu choqqacha turmush odami emas, injiq bir bola deb bilardi, endilikda uning shu qaltirashlari, o‘zini yo‘qotib dovdirashlari uchun chindan ham yomon ko‘rib ketdi…

– Beramanam! – dedi ul jahli chiqib va tumtayib.

– Ha, bering-da!

– Nima deb o‘tiribsiz siz? Berolmaymanmi? Beraman…

Birovlar bilan mushtlashmakka haqqingiz yo‘q. Uyat bo‘ladi. Pyanista qishloqilar mushtlashadi, siz o‘qigan odamsiz…

Doktorning ko‘kragida birdaniga kutilmaganda uning butun adovat hislari jonlandilar va ul o‘ziniki bo‘lmagan bir ovoz bilan baqirdi:

– Yo‘qoling ko‘zimdan!

Feldsher tilar-tilamas qo‘zg‘alib (ul yana bir narsa aytmakchi edi shekilli) dahlizga chiqdi va unda o‘ylanib turub qoldi. O‘zi bir narsaga to‘qtalgandan so‘ng ul keskin qadam qo‘yib chiqib ketdi…

Ul chiqib ketgandan keyin:

– Qanday ahmoqliq, qanday ahmoqliq bu? – deb g‘udurandi doktor. – naqadar ahmoqliq va olchoqliq bu!

Ul shu tobda feldsherga qilgan muomalasining yosh bolaliqdan iborat bo‘lg‘anini payqagan edi va sud xususidagi hamma fikrlarining oqilona bo‘lmag‘anini, masalani hal etmasdan tobora chigallashtirganini endi o‘zi ham tushundi.

Ikki g‘ildirakli arava ketaturib va askar boshlig‘i bilan qarta o‘ynab turib ham:

– Naqadar ahmoqliq! – deb o‘yladi ul. – Yo men shu qadar ilmi kam, tajribasi kam odammanki, shu osongina masalani ham hal etolmayman? Xo‘sh, nima qilish kerak endi?

Ertasi kuni erta bilan doktor feldsher xotinining aravaga tushib bir joyga ketayotqanini ko‘rdi va: “He-e-e-e, xolasinikiga ketayotir bu. Mayli” deb o‘yladi.

Doktor xastaxonani feldshersiz aylanaturg‘an bo‘ldi. Upravaga ariza yozmoq lozim edi, lekin doktor haligacha ariza uchun bir nusxa o‘ylab topolmasdi. Endi ariza – “ayb unda emas, menda bo‘lsa ham feldsherni bo‘shatmog‘ingizni so‘rayman” degan mazmunda bo‘lmog‘i lozim edi. Ammo bu fikrni ahmoqlig‘iga ketmayturg‘an va yuz qizartmayturg‘an qilib jazo bilish o‘zini bilgan odam uchun mumkin emas kabi edi.

Ikki-uch kundan keyin doktorga feldsherning Lev Trafimovichga borib arz qilganini eshitdirdilar. Rais uni og‘iz ochqali ham qo‘ymasdan, oyoq depsanib, “bilaman men seni yo‘qol! Eshitmayman gapingni!” deb shovqin solib haydagan. Lev Trafimovichnikidan chiqqqandan keyin feldsher upravaga borib doktorning ustidan bir ariza bergan, ul arizada shapaloq masalasi gapirilmasdan va o‘zi ustida hech narsa so‘ralmasdan doktor tomonidan feldsherning huzurida uprava va uning raisi to‘g‘risida noloyiq so‘zlar aytilganligi doktorning lozim ko‘rilgancha ish qilmagani, kasallarni vaqti vaqtida kelib ko‘rmagani va hokazolar yozilgan. Bu xabarni eshitgandan keyin doktor kulibgina qo‘yib “voy ahmog‘ey” deb o‘yladi va feldsherning bu ahmoqliqlaridan xijolat bo‘ldi va unga achindi; bir odam o‘zini mudofaa qilaman deb qancha ahmoqliq qilsa, ul albatta, shuncha mudofaasiz qolib zaif tushadi.

O‘shanda tasvir qilingan sabohdan rosa bir hafta o‘tkandan keyin doktor miravoy sudyaning chaqiriq qog‘ozini oldi.

Qog‘ozga qo‘l qo‘yib olarkan:

“Bu endi juda uchiga chiqqan ahmoqliq, – deb o‘yladi ul. – Mundan ham bir narsani xayolga ham keltirib bo‘lmaydi”.

Aynigan, lekin sokin bir sabuhda miravoy sudyanikiga qarab ketarkan unda xijolat asari emas, g‘azab va nafrat alomatlari ko‘rinadi. Uning ham o‘ziga ham feldsherga, ham butun bu ishlarga achchig‘i kelardi…

Kamoli achchig‘i kelganidan ul o‘z-o‘ziga:

“Sudga boramanu hammangizning ham padaringizga laʼnat. Siz hammangiz eshaksiz va hech narsaga tushunmaysiz!” deyman, – dedi.

Mirovoy sudyaning mahkamasiga yetib kelgach, ul eshik oldida guvohliqqa chaqirilganlardan uchta kasal qarovchi xotin bilan suv qizini ko‘rdi. Haligi kasal qarovchilarni hamda kamoli betoqatlig‘idan tinchlanolmasdan birushta qilpillab turg‘an va bo‘lajak hangomaning bosh qahramonini ko‘rgandan so‘ng sevinchidan ichiga sig‘mag‘an suv qizini ko‘rganidan keyin jahli chiqqan doktorning ular ustiga burgutday jonsolg‘usi va birdaniga “Sizga kim ruxsat berdi xastaxonadan siljishga? Hozir jo‘nab qoling” deb o‘shqurib ularning jonlarini olg‘usi keldi; lekin yana o‘zini to‘qtatib olib va mumkin qadar tinch ko‘rinishka tirishib, to‘dalashkan qishloqilar orasidan o‘tib to‘ppa-to‘g‘ri mahkamaga kirib keldi. Mahkama bosh ev sudyaning zakon zanjiri yumshoq kursida sangillab turadi. Doktor kichik mirzoning xonasiga tomon ketdi. U yerda ul arvoq yuzli, arzon va pes matodan pinjak kiygan va cho‘ntaklari osilib turgan bir yosh yigit bilan feldsherga yo‘liqdi; ul yigit kichik mirza edi, feldsher esa ustalda o‘tirib, bekorchilikdan kesilib ketgan odamlarning ro‘yxatini varaqlardi. Doktor kirib kelgach kichik mirza o‘rnidan turdi, feldsher bir qavshab olib keyin u ham o‘rnidan turdi.

– Aleksandr Arxipovich hali ham kelganlari yo‘qmi? – deb xijolat tortib so‘radi doktor.

– Yo‘q hali. U kishi uydalar… – deb javob berdi kichik mirza.

Mahkama katta bir qo‘raning kichikrak bir bo‘lak imoratda bo‘lib sudyaning o‘zi uning ulkan binosida yashardi. Doktor mahkamadan chiqib asta-asta o‘sha uyga qarab yurdi. Bu Aleksandr Arxipovichni yemakxonasida samovar boshida uchratdi. Ul ustal yonida ustida na sutuk va na jilet, ko‘ylagining yoqa tugmalari qadaqsiz, ikkala qo‘l bilan baravar choynakni ushlab, stakanga xuddi qahva singari qop-qora choyni quymoqda edi; mehmonni ko‘rar-ko‘rmas darhol boshqa bir stakanni o‘z oldiga surib unga choy quydi va salom alik qilib o‘turmasdanoq so‘radi:

– Qantliq ichasizmi, qantsiz?

Bu sudya bir zamonlar ko‘p yillar bundan burun otliq qo‘shinda xizmat etkan edi; endi saylovli mansablarda uzoq yillar xizmat etkani uchun hozirda haqiqiy stat mushoviri darajasini olg‘on, shunday bo‘lsa ham hanuzgacha na o‘zining askariy formalarini va na askarlik odatlarini tashlamagan edi. Uning uzun, politsiya boshliqlariniki singari haybatli mo‘ylovlari; chak oralig‘ida rangdor matolar qo‘yilg‘an shimi bo‘lib, o‘zining butun yurush turush va gap so‘zlarida sipohlar ko‘rkamligi namoyondi. Gapirganida boshini bir oz orqaga tashlab, muloyim, lekin yo‘g‘on ovoz bilan g‘urunglab chiqqan so‘zlariga faqat generallar ishlatadigan va hech bmr maʼni bermaydigan “imnaa…aaa..a” degan harflar tizimini qo‘shib yelkalarini qoqib va ko‘zlarini o‘ynatib gapirardi; birov bilan ko‘rishganda yoki birovga papiros tutqanda bir oyoq depsab qolar va yurgan vaqtlarida shporlarini shu qadar ehtiyot bilan va muloyim jiringlatardiki, eshitkan odam “bu shporlari oyog‘iga juda yomon azob beradi shekilli” deb o‘ylardi. Doktorni o‘tqizib choyni uzatgach, ul ko‘ksi bilan qornini shunday bir siladi, so‘ngra og‘ir bir nafas olg‘ach:

– Xo’-xo’-sh-sh… balki imna-a… aroq ichib zakuska qilarsiz? Imna-a?

– Yo‘q, rahmat, qornim to‘q.

Ikkalasi ham xastaxonadagi janjal haqida so‘z ochilmasa bo‘lmasligini bilalar va shu uchun bir turli o‘ng‘asizliq sezishadi. Doktor jim edi. Sudya bo‘lsa dasti shariflarini bag‘oyat marg‘ubliq bilan junbushga keltirib, ko‘kragini chaqib turgan pashsha (sinak)ni tutdi va juda ehtiyot bilan har tarafini ko‘rgach qo‘yib yubordi, so‘ngra og‘ir bir “uh” tortib ko‘zlarini doktorga qarata ko‘targach maʼnodor qilib so‘radi:

– Mana qarang, nega uni yubora qolmaymiz?

Doktor uning ovozida bir pardagina ayash ohangi borligini payqadi: birdan o‘z-o‘ziga achinib ketib, shu so‘ng hafta orasida kechirgan iztiroblarining xorg‘inlig‘i va og‘irlig‘ini sezdi. Xuddi sabr kosasi to‘lib toshqanday o‘turgan joyidan turdi va tajanglik bilan qovog‘ini solib yelkasini qoqib turib dedi:

– Haydash emish! Qiziq gapirasiz hammangiz ham, azbaroyi xudo… Hayron qolaman sizlarning gaplaringga! Men uni qandaq qilib hayday olaman? Siz bu yerda o‘tirib o‘ylaysizki, xastaxonaning butun ixtiyori shunda-yu bilganini qiladi” deb! Hayron qolaman sizlarning gaplaringga! Uning xolasi Lev Trafimovichning bola boqari bo‘lsa, Lev Trafimovichga o‘sha Zaxarg‘a o‘xshag‘an chaqimchilar, laganbardorlar lozim bo‘lsa, men u feldsherni hayday olamanmi? Zemstvo bizni, biz doktorlarni, bir chaqachalik qadrlamasa, har bir qadamimizda kegayimizga cho‘p tiqsa, mening qo‘limdan nima kelardi? Ey, padarlariga laʼnat, xohlamayman men bu xizmatni – tamom vassalom! Xohlamayman!

– Yo’-yo’-yo‘q… siz azizim, siz bu masalaga ortiqcha zo‘r ahamiyat, chunonchi…

– Oqsoqol, butun kuchi bilan bizning dahriy va josus ekanimizni isbot qilishqa urinadi va bizga xuddi o‘z mirzasiday haqir muomala qiladi. Mening yo‘g‘imda xastaxonaga kirib boquvchi xotinlar bilan kasallardan gap so‘rab yurishka nima haqi bor uning? Bu axir tahqir emasmi? Ana, u sizning telbangiz Semyon Alekseevich bo‘lsa o‘zi tolstoychi (“jadid”) bo‘lib turib doktorlik faniga ishonmaydi, chunki o‘zi buqaday sog‘lom va semiz, ko‘pchilik oldida va o‘zimizga eshittirib bizni «tekinxo‘rlar» deb so‘kadi va yeganlari harom” deydi. Ey, padariga laʼnat! Men ertadan kechgacha tinmasdan ishlayman, dam olishni bilmayman, o‘sha axloqchi, iskavchi va hokazo masxarabozlaringizning hammasidan keragim ko‘prak meni, bu yerga! Ish deb yurib sog‘lig‘imdan ajraganman, bular bo‘lsa qulluq qilish o‘rnig‘a bir burda nonimning ham “harom” deyishadi! Ey, rahmat sizlarga! Yana tag‘in har kim o‘ziga tegish bo‘lmagan ishlarga burnini tiqib, taʼlim berib, taftish qilmoqqa o‘zini haqli deb biladi! Ana u uprava aʼzolaringizdan Kamchatskiy degan mahluq zemstva majlisida biz doktorlarga: “Sizlar yod kalisini ko‘p ishlatasiz” deb xayfsan eʼlon qilib, boz ustiga “kakain”ni ozroq ishlatishka kengash berib o‘turibdir. Men sizdan so‘rayman: nimani biladi ul o‘zi? Nima daxli bor uning! Nima uchun bizga sudyaliq ilmini o‘rgatmaydi?

– U axir azizim… bir maʼtuv, bir dirdov narsa… Uning gaplariga ahamiyat bermang siz…

– Maʼtuv, dirdov deysizuv yana o‘zingiz o‘sha ablahni aʼzoliqda saylab qo‘yib har ishka burnini tiqib yurishiga yo‘l qo‘yasiz! Sizga kulgi! Sizga bular hammasi mayda, behuda gaplar, lekin o‘zingiz o‘ylang, axir, o‘sha xil mayda-chuydalar shu qadar ko‘pki, mayda qumdan katta tepalar hosil bo‘lg‘anday, butun boshliq turmushham o‘sha mayda-chuydalardan hosil bo‘ladi! Endi bo‘lmaydi! Toqatim qolmadi, Aleksandr Arxipovich! Bir soatdan so‘ng men sizni ishontirib aytamanki, birovning betiga shapaloq tortishqina emas, odamlarg‘a qarab o‘q uzadigan bo‘laman! Insof qilingki, mening tanamdagi o‘q sim emas, asab. Men ham sizga o‘xshagan odamman…

Doktorning ko‘zlariga yosh to‘lib, ovozlari qaltirab qoldi; ul orqasini o‘girib teraza orqali tashqariga qaray boshladi. Jimlik cho‘kti.

– He-e, albatta, janobi hurmatlik…, – deb xayol ichida g‘udurandi sudya. –Digar tomondan agar bir tayyammul muhokama qilsangiz, u holda (shu yerda sudya bitta pashshani qo‘lga tushurib, ko‘zlarini qattiq chimirgani holda uni har tomondan yaxshilab qarag‘andan so‘ng o‘ldirib, chayqandi idishga tashladi)… u holda men sizga aytsam, uni haydamakdan ham bir xayr chiqmaydi. Uni haydaysiz, uning o‘rniga boshqa bitta o‘shaning o‘ziga o‘xshag‘ani, balki undan ham battari kelib o‘tiradi. Yuzta odamni keltirib qo‘ying, o‘sha joyga, bitta ham yaxshisini topolmaysiz… Hammasi bir rager (sudya shu yerda o‘z biqinini silab asta-sekin papiros yondira boshladi). Bu yomon halqa rozi bo‘lmoqdan o‘zga chora yo‘q. Men sizga shuni demakchimanki, shu zamonda ko‘ngil ishonsa bo‘laturg‘an nomusli va hushyor xizmat odamlarini faqat ziyolilar bilan qishloqilar orasidan, yaʼni shu ikki ifrat-tafrit orasidang‘ina topa olasiz. Siz, yaʼni masalan, nomusli bir doktor, go‘zal bir muallim, pok bir dehqon yoki temirchiga uchray olasiz, lekin avsat odamlar, yaʼni masalan agar taʼbir joiz esa, xalqdan yiroqlashib ziyoliliqqa yaqinlasholmag‘an odamlar, ishonchsiz bir unsurdan iborat. Mana shu sababdan nomusli va hushyor bir feldsher, bir mirzo, bir xizmatchi va hokazoni topmoq nihoyat darajada mushkul. Bag‘oyat mushkul! Chunonchi masalan men o‘zim hazrati Nuh zamonidan beri adliya ishida xizmat qilaman, shu orada behaddu hisob mirzo yangiladim, shulardan bitta ham nomusli va hushyorig‘a yo‘liqolmadim. Bu xalq chunonchi masalan asos va mabda xususlarini zikr etmaganimizda ham har qanday maʼnaviy intizom axloqi hasana neʼmatlaridan mahrum…

«Nega kerak ekan bu gaplar? – deb o‘yladi doktor. – Kerakli gaplar qolib ketdi buyoqda».

– Chunonchi masalan o‘tkan juma kunning xuddi o‘zida ana u Dojinskiy degan mirzam, ishonasizmi, yo‘qmi, mana munday hangoma ishlarni qilib qo‘yibdir: kechasi allaqanday piyanistalarni mehmonga aytibdir, ularning kimligini o‘zidan boshqa hech kim bilmaydi, ana o‘shalar bilan tun bo‘yi mahkamada piyanistalik bazmini o‘tkazibdir. Nima deysiz munga? Men ichkilikka qarshi emasman. Ichsang icha ber, padaringga qusur, lekin nega begona odamlarni mahkamaga kirgizasan? O‘zingiz o‘ylang, axir qog‘ozlarning ichidan hujjat mujjat, veksil meksilni olib ketish hech gap emas! Natija nima bo‘ldi deng! O‘sha bazmdan keyin hujjat mujjat yo‘qolmadimikan deb, ikki kungacha hamma qog‘ozlarni birin-birin ko‘rib chiqdim… Past odam bo‘lgandan keyin nima qilaolardingiz uni? Haydaysizmi? Ko‘p yaxshi… Uning o‘rniga keladigani undan yomon bo‘lmaydi deb kim ayta oladi sizga?

– Qanday qilib haydab bo‘ladi uni? – dedi doktor. – Bu odamni haydash og‘izda oson xolos… Uning bola-chaqaliq och bir odam ekanini bila turib, qanday qilib uni haydaymanu bir burda nondan mahrum qilaman?

«Ey, padariga laʼnat, nima debyotirman men!» – deb o‘yladi ul, o‘z shuurini qanday bo‘lsa ham birgina belgili fikr, belgili xil ustiga mustahkam o‘rnashtira olmayotqani uning o‘ziga ham qiziq tuyuldi. – Bu shundaki, men darin odam emasman va o‘ylashni bilmayman, – deb o‘yladi yana.

–Avsat odam, o‘zingiz aytganday ishonchsiz, – deya davom etdi ul – deya davom etdi ul. – Biz uni haydaymiz, uramiz, yuziga tarsaki tortamiz, lekin uning holig‘a rahm qilmoq kerak, axir. Ul ne qishloqi emas, na xo‘jayin emas, na baliq va na go‘sht emas; uning mazasi achchiq, holi jonidag‘i 25 so‘mg‘ina oylig‘i, och bola-chaqasi va o‘zining mutelig‘idan istiqboli esa yuz yil xizmat qilsa ham yana o‘sha 25 so‘m pul bilan birovlarg‘a bog‘liq vaziyatdan iborat. Uning na maʼlumoti bor, na xususiy mulki; mutlaq qilishqa va ibodatxonag‘a yurishka vaqti yo‘q, bizning suhbatimizdan mahrum, chunki biz uni o‘zimizga yaqin yo‘latmaymiz. Shunday qilib hayotning yaxshirishidan umidsiz, qorni to‘yar to‘ymas, podsholiq uydan qachon haydashar ekan degan vahima bilan yosh bolalarini qay yerga joylashqa hayron o‘lguncha shunday yashab o‘tadi. Qaani, ayting o‘zingiz, shunday odam ichkilik ichmasdan o‘g‘irliq qilmasdan qanday tura oladi? Asos, mabda degan narsalar nima qilsin bu yerda!

“Biz endi ijtimoiy masalalarning holiga o‘tib ketdik shekilli, – deb o‘yladi ul. – Naqadar aloqasiz, yo rabbiy! Nima keragi ham bor?”

Jingirak ovozi keldi. Allakim darvozadan ot arava bilan kirib mahkamaga tomon yugurdi, so‘ngra yana katta binoning ostonasiga keldi.

Sudiya derazaga qaragach

– Ana o‘zi keldi, – dedi. – Adabginangizni yeysiz endi!

Doktor yalindi:

– O‘tinib so‘rayman, siz menga tezroq ruxsat bersangiz. Agar mumkin bo‘lsa, meni ishimni tezroq ko‘rib bersangiz. Azbaroyi xudo, sira vaqtim yo‘q.

– Xo‘p, xo‘p… Ammo lekin men o‘zim ham bilmayman, jigarim bu ish mening hukmim ostig‘a kiradimi yo‘qmi. Feldsher bilan sizning orangizdagi aloqa, demak mumkinki, xizmatqa, mahkamaga taalluqli o‘la, boz ustiga siz uni mahkamada xizmat vaqtida kaltaklagansiz. Har holda bu masalani uncha yaxshi bilmayman. Men mana hozir Lev Trafimovichdan so‘raymiz.

Avval shoshilish tashlangan qadam sharpalari va hansirab dam olish unlari kelib, so‘ngroq ostonada raisning o‘zi Lef Trafimovich ko‘rindi, bu odam uzun, oppoq soqolli, qizil kirpikli, tepa sochi to‘kilgan edi.

Zo‘rg‘a nafas olib turib salom berdi:

– Salom… – dedi ul. – Uuvvf, yaxshilar ey! Qani sudya, odamlaringga ayt, bir stakan kvas berishsin. O‘laman men…

Ul o‘zini yumshoq kursiga tashladi, faqat yana darrov irg‘ib o‘rnidan turdi-da, yugurganicha doktorning yoniga borib, achchiq bilan unga ko‘z olaytirib qarab, chiyillama bir ovoz bilan gap boshladi:

– Sizdan Grigoriy Ivanovich juda favqulodda minnatdorman. Katta iltifot qildingiz, tashakkur aytaman. Bayyovmi mahshargacha inshaalloh, esimdan chiqarmayman. Qadrdon odamning qilaturg‘an ishi emas bu! Nima desangiz deng, ammo lekin sizning bu ishingiz insofdan emas! Nega menga xabar bermadingiz? Men nimaman sizga? Kimman? Yovmanmi, yo butun-butun begona odammanmi? Yovmanmi men sizga? Ayo biror martaba biror narsani sizga ravo ko‘rmagan joyim bormi? A?

Ko‘zlarini olaytirib va barmoqlarini o‘ynatib turib rais kvasni ichdi, so‘ngra darhol lablarini artib gapiga davom qildi:

– Juda va judda minnatdorman sizdan. Nega menga xabar qilmadingiz? Agarda ko‘nglingizda menga nisbatan bir ixlos degan narsa bo‘lsa to‘ppa-to‘g‘ri mening yonimga kelib do‘stliq yo‘li bilan: azizim, Lev Trafimovich anna kozayu manna koza. Shunaqa birovni «falon…» derdingiz. Men hamma ishingizni darhol to‘g‘rilab berardim, manna bu janjallarga ham luzum qolmas edi… U ablah bo‘lsa, kayfi taraq bangiday, butun uezd mahkamalarini aylanib arzihol qilib boz ustiga xotin-xalaj bilan g‘iybatga ovchi berib yurubdur, siz bo‘lsangiz, afsuski ham uyat, taʼbirimni maʼzur ko‘ring, qanday nomaʼqul savdolarga tushib, o‘sha ablahni sudqa ariza berishka majbur qilibsiz! Rasvoliq bu, borib turg‘an rasvoliq! Hamma mendan so‘raydi, nima gap, nima hodisa, deydi. Men bo‘lsam, rais bo‘lib turib u yerda nimalar kechkanini bilmayman. Sizga mening darkorim yo‘q! Juda va judda minnatdorman Grigoriy Ivanich!

Rais shu qadar quyi egilib taʼzim qildiki, hamma jag‘i qip-qizil cho‘g‘day bo‘lib ketdi, so‘ngra teraza yonig‘a borib qichqirdi:

– Hoy, Zigalov, Mixail Zaxarichni chaqir bu yoqqa! Deginki, to‘qtovsiz yetib kelsin! – So‘ngra terazadan yiroqlasharkan dedi: – Yaxshi emas bu! Hattoki, mening xotinim ham sizdan ozurda bo‘ldi, yo‘qsa uning sizga ixlosi katta edi. Siz janoblar o‘z aqllaringga juda ortiqcha bino qo‘yasizlar. Siz hammangiz aql bilan, sas va mabdalar bilan, yana har xil hikmatlar bilan ish qilmoqchi bo‘lasiz. Holbuki, sizdan chiqa turg‘an birgina narsa xolos, yaʼni faqat ishni chatoqlashtirasiz.

– Siz aql bilan ish qilmoqqa urunmaysiz, sizdan nima chiqayotir? – deb so‘radi doktor.

– Sizdan nima chiqayotir deysizmi? Bizdan chiqqani shuki, agar shu topda men bu yerga kelmasam, siz o‘zingizni ham rasvoyi jahon qilardingiz, bizni ham… Baxtingiz bor ekanki, men yetib keldim!

Feldsher kelib ostona oldida to‘qtadi. Rais unga qarshi yoni bilan to‘qtab, qo‘llarini cho‘ntagiga soldi-da, bir yo‘talib olib dedi:

– Hozir doktordan kechirim so‘ra!

Doktor qip-qizarib ketib yonidag‘i uyga qarab yugurdi.

– Ko‘rdingmi, ko‘rdingmi doktor sening kechirimingni ham qabul qilmaq istamaydi! – dedi rais. Ul sening so‘zda emas, amalda tavba qilib pushaymon bo‘lganini ko‘rmoq istaydi. Bugundan boshlab itoatli bo‘lishqa va hushyorliq bilan yashashqa so‘z berasanmi?

Feldsher tuntayib turib yo‘g‘on ovoz bilan:

– Beraman… – dedi.

– Bilib ish qil! Xudo saqlasin seni, lekin! Bir nafasda ishdan haydab yuboraman e! Yana biror narsa bo‘la qolsa, mendan marhamat kutmagin… Bor uyingga jo‘na…

Boshig‘a kelajak falokatlarga rozi bo‘lib qolg‘an feldsher uchun ishning bu yo‘lg‘a kirishi kutilmagan bir yangilik edi. Kamoli sevinganidan uning rangi ham oqarib ketdi. Ul bir narsa demakchi bo‘lib qo‘lini olding‘a uzatdi, lekin hech narsa aytmasdan dag‘al bir kuldi-da, chiqib ketdi.

– Mana xolos! – dedi rais. – Sudning ham keragi yo‘q.

Ul yengillaganday bo‘lib nafas oldi va hozirg‘ina juda katta yana muhim bir ishni bitirgan kishiday samovar bilan istakanlarni bir-bir qarab chiqib qo‘lini bir-biriga ishqagach dedi:

– Saloh ahlini – ahli rahmatdan, deganlar… Qani, Sasha qani bir stakan quyib yubor-chi. Aytkancha, undan burun, tanovul qilaturg‘an bir narsa buyurgin… Jindak araq ham desang de…

Doktor hali ham qip-qizargan kuyicha barmoqlarini qisirlatib yemak xonasiga kirarkan:

– Taqsirlar bu mumkin emas! – Bu… Masxaraliq bu! Razolat bu! Men ko‘nolmayman. Ishni bu holda oson o‘ylab hal qilg‘andan ko‘ra yuz marta sudlashgan yaxshiroq. Yo‘q. Men ko‘nolmayman munga!

Rais keskin javob berdi.

– Sizga nima kerak o‘zi? O‘shani haydash kerakmi? Ruxsat eting bo‘lmasa, haydayman…

– Yo‘q, haydash kerak emas… Nima istaganimni o‘zim ham bilmayman. Lekin taqsirlar, hayotqa bu xil qarash… Oh, yo rabbiy! G‘azab bu!

Doktor tajanglanganidan nima qilishini bilmasdan o‘ralashib qoldi, so‘ngra shapkasini qidirmoqqa boshlab uni topolmaganidan keyin ojiz bo‘lib o‘zini yumshoq kursiga tashladi.

– Razolat bu – deya takror qildi ul.

– Azizim, – deb pichiradi unga sudya – Qisman men ham ochiqman sizni anglashdan, chunonchi masalan… Siz axir bu hodisada gunohkor tomonsiz! O‘n to‘qqizinchi asrning oxirlarida birovning yuziga shapaloq tortmoq, bu bir qadar, nima desangiz deng, anaqa… U bir olchoq narsa. Le-e-ekin insof qilganingizda o‘zingiz ham qaltis ketgansiz…

– Albatta! – deb tasdiq qildi rais.

Aroq bilan zakuska keltirdilar. Ketar jafosi qilib doktor kichkina istakanchadagi araqni bir ko‘tarib yutdi-da orqasidan shalg‘amcha tatidi. U yerdan chiqib o‘z xastaxonasiga qaytarkan, uning fikrlari, kuzgi tonglarning ko‘kat va maysalari kibi, tumang‘a o‘ragan edilar.

– Ayo, – deb o‘yladi ul. – Shu bir haftaning orasida tortilgan alamlar, o‘ylangan o‘ylar va aytilgan so‘zlarning hammasi ishning bu xilda xunuk va razil bo‘lib bitishi uchunmidi naqadar ahmoqliq! Naqadar ahmoqliq!

O‘z shaxsiy masalasiga begona odamlarni aralashtirgani o‘sha odamlarga gapirgan gaplari, bemaʼni ichib, bemaʼni kechinmak odati tufaylidan ichkan arag‘i o‘zining tushunmovchi, sayoz aqli uchun uyalardi… Xastaxonaga qaytgach darhol uni aylanishka kirishdi. Feldsher mushukday muloyim bosib, savollarga ham muloyim javob aytib u bilan birga yurardi… Feldsher ham, suv qizi ham, qarovchi xotinlar ham hech narsa ro‘y bermaganday va har narsa joyida bo‘lganday ko‘rinishka tirishdilar. Doktorning o‘zi ham butun kuchini sarf qilib loqayd ko‘rinishga urinadi. Ul buyruqlar berar, achchiqlanar, kasallar bilan hazil qilishar, ammo miyasida hanuz o‘sha o‘y aylanardi:

– Ahmoqliq, ahmoqliq, ahmoqliq…$kitap$, 2506) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('chexov-hikoyalari', 'uz', 2, $kitap$Xotin$kitap$, $kitap$– Mening ustolimni siz yig‘ishtirmang deb necha martaba aytkanman, – dedi Nikolay Yevgrafovich. – Sizning qo‘lingiz tekkandan keyin undan hech narsani topib bo‘lmaydi. Bu yerdagi telegramma qani? Qaysi go‘rga tashladingiz? Topib bering endi, marhamat qilib! Kechagi kunda Qozondan berilgan edi.

Rangi zohir, o‘zi juda ingichka, basharasi beparvolig‘ini ko‘rsatib turg‘an oqsoch xotin, stolning ostidagi savatdan bir necha telegrammani topdi-da, g‘ing demasdan ularni doktorga uzatdi; biroq bular hammasi shahardagi o‘zidagi gumashta kasallardan edi. Undan keyin mehmonxona bilan Olga Dmitrievna o‘lturg‘an uyni ham qaradilar.

Yarim kechadan o‘tib soat bir bo‘lgan edi. Nikolay Yevgrafovich o‘z xotinining uyga hali beri kelmasligini, hech bo‘lmaganda sahar soat beshlarda kelishini bilardi. Xotinig‘a ishonmasdi, bugungi singari hali beri kela bermasa uxlayolmas, iztirob tortar; ikkinchi tomondan xotinining o‘zidan, uning kartidan, oynasidan, ipak sirtli chiroylik qutichalardan hamda allakim tomonidan har kuni unga atab yuborilaturg‘an zah uyning har tomonig‘a gulfurushning do‘koni singari ortiqcha shirin hid tarqataturg‘an manna bu marvarid va sunbul chechaklaridan jirkanib ketardi. Munday kechalarda doqtorning o‘zi bachkanalashib, injiqlanib, taʼbi nozik bo‘lib qolardi; shu uchun mazmunida bayramni qutlashdan boshqa hech narsa bo‘lmasa ham, ukasi tomonidan kecha berilgan boyag‘i telegramma shu topda unga juda zo‘r ko‘rinib qoldi.

Xotini turaturg‘an uyda kichkinagina bir yozuv ustoli bo‘lardi; o‘sha ustalcha ustidagi maktub qog‘ozlari turg‘an qog‘oz qutichaning tagidan ul allaqanday bir telegramma topib olib shunday bir ko‘zdan kechirdi. Monte-Karlo shaharidan qayinonasining adresiga yuborilgan bu telegrammada “Olga Dmitrievnaga berilsin”degan so‘zlar yozilg‘an va “Michil” (Mishel) deb ajnabiy tilda qo‘l qo‘yilgan edi… Doqtor uning mazmunini anglayolmadi, negakim allaqanday bir ajnabiy tilda aftidan ingliz tilida yozilgan edi.

– Kim bo‘ldi bu Mishel? Nega Monte-Karlodan keladi? Nega qayinonamning nomiga bo‘ladi?

Etti yil shu xotin bilan umr qilib ul gumonsirash, taxmin qilish va ham gumonsirashiga sabab bo‘lg‘an dalillarni tekshirishka o‘rgangan, shu uchun necha marta uning miyasiga “uyda olgan bu qadar tajribam bilan juda yaxshi josus bo‘lardim, lekin” degan xayollar kelgan edi. Kabinetiga qaytib kelib bir oz o‘ylang‘ach, darhol xatlarg‘a keldikim, mundan bir yarim yilcha burun xotini bilan Peterburgga borib unda shaharning mashhur restoranlaridan “Kuba” restoranida o‘zining maktab orqadoshlaridan temir yo‘l muhandisi bilan birga nonushta qilg‘an; o‘shanda o‘sha orqadoshi munga xotinini 22-23 yoshlarda yosh bir yigit bilan tanishtirgan, u yigitning nomi Mixail, otasining nomi Ivan bo‘lib familiyasi kaltagina, lekin qiziqroq, yaʼni Ris edi. Oradan ikki oy o‘tgach, doqtor o‘z xotinining albom daftarchasida o‘sha yosh yigitning suvratini va suvrat ostida frantsuzcha yozilg‘an “hozirg‘i kunlarning hamda kelajakdagi umidlarning xotirasi uchun” degan yozuvni ko‘rdi. Undan keyin o‘zi ham ul yigitni 2-3 marta qayinonasinikida uchratdi… Bu uchratishlar ham xuddi xotinining uyda tez-tez yo‘qolib ketib erta bilan soat 4 va 5 larda qaytib keladigan vaqtlarg‘a to‘g‘ri kelardi; o‘sha vaqtlarda xotini xorijiy pasport olib ber, deb yalinar, bu unga ko‘nmas, shu uchun bularning uylarida ertadan kechgacha shunday yoqalashlar bo‘lar ediki, oqsoch xotindan ham uyalib olardi kishi.

Mundan olti oylarcha burun o‘zining doqtor o‘rtoqlari unda sil kasali boshlang‘anini bilib unga hamma ishni tashlab Qrimg‘a ketmakka kengash berdilar. Muni bilganidan keyin Olga Dmitrievna o‘zini bu narsadan juda qo‘rqqanday qilib ko‘rsatdi; eriga yalaqaylanib kelib Qrimning havosi sovuq va odamni zeriktiraturg‘an bir joy ekaniga, Nitsiyga ketsa yaxshiroq bo‘lajag‘ig‘a o‘zi ham birga borib yaxshi parvarish qilib, qarab har jihatdan tinchitib qo‘yajagiga ishontirmoqqa urundi.

Doqtor xotinining Nitsiyga muncha intilganining sababiga endi tushundi: uning Misheli Monto-Karloda turar ekan.

Inglizcha-ruscha lug‘atni qo‘lig‘a oldi, telegrammadigi har bir so‘zni tarjima qilib va maʼnisini aqtarib yurib asta-sekin quyidag‘i jumlalarni tuza oldi: “Bebaho sevgilimning salomatligiga qadah ko‘taraman, kichkinagina oyoqlaridan minglarcha marta o‘paman. Kelishiga juda intizorman”. U xotinining gapiga kirib u bilan birga Nitsiyga ketsa qanday kulgi va ayanch bir rol o‘ynagan bo‘lishini tasavvur qildi, g‘ashi kelganligidan yig‘laganday bo‘ldi va kamoli hayajonining kuchliligidan uydan uyga yuruna boshladi. Uning g‘ururi quyi tabaqalarg‘a xos xazarchinligi tug‘yon qildi. Mushtini tugumlab va kamoli jirkanishidan qosh-qovog‘ini chimirib o‘z-o‘zidan o‘zining bir qishloq popining o‘g‘li, madrasa tarbiyasi ko‘rgan, to‘g‘ri va qo‘polroq odam bo‘lsang, kasbing jarroh, doqtorliq bo‘lsa nechuk, bu xil qulliqqa tushding, o‘zingni bu zaif arzimas, sotqin va pes bir mahluqqa sharmandalik darajasida bog‘lab berib qo‘yding? – deb o‘zidan o‘zi so‘rardi.

So‘ngra telegrammani qo‘llari orasida mijig‘lab turib o‘z-o‘zicha so‘zlanadi:

– Kichkinagina oyoqlar emish! Kichkinagina oyoqlar!

Uni yaxshi ko‘rib, unga uylanmakchi bo‘lib so‘ngra yetti yil birga umr qilg‘an vaqtlaridan shu topda uning xotirasida faqat uzun va muattar sochlar, behisob mayin torlar va kichkinagina, darhaqiqat juda kichkina va chiroylik oyoqlarg‘ina qolg‘an; burung‘i quchoqlashlardan esa uning qo‘llari va yuzlarida hali hozir ham ipaklar va to‘rlarning mayin tegishliklarigina saqlanib boshqa hech bir narsa qolmag‘an kibi edi. Shaytonlashlar, shallaqiliqlar, koyishlar, po‘pisa va yolg‘onlarni, sharmandalik va xiyonat darajasidagi yolg‘onlarni hisobg‘a olmag‘onda boshqa hech bir narsa qolmag‘an edi… Otasining qishloqdag‘i uyiga birdaniga tashqaridan bir qush uchib kirib o‘zini jon halpida oynag‘a urg‘anlari va uydagi muyumlarni ontar-to‘ntar qilg‘anlari esiga tushdi; shuning singari bu xotin ham tamom begona bir muhitdan muning hayot uyiga uchib kirib uni butun ontar-to‘ntar qilib tashladi. Umrining eng go‘zal yillari do‘zaxda o‘tganday o‘tdi, saodat umidlari parchalanib rasvo bo‘ldi. Sog‘lig‘ining mazasi yo‘q, uyi razil shaytonlar ishratxonasidan nishon beradi, har yil ishlab topadig‘an o‘n ming so‘mdan esa pop xotini bo‘lg‘an onasig‘a bir o‘nta so‘m yubora olmaydi va tag‘in har kimlarga o‘n besh ming so‘mliq veksil berib qo‘yg‘an, unga shunday tuyulardiki, agar muning uyida bir to‘da o‘g‘rilar turg‘an vaqtda ham uning hayoti shu xotin bilan turg‘andag‘i qadar umidsiz bo‘lib tuzalmaslik darajasida buzulmas edi.

Yo‘talib nafasi buzulmoqqa boshladi. Yotog‘iga kira qolsa bo‘lardi; lekin muni qilolmasdan hadeb bir uydan ikkinchi uyga yurib yo bo‘lmasa yozuv ustali yonig‘a kelib turib tajanglanib karandash qalam bilan qog‘oz yuzini qoralov va xuddi mashina singari ixtiyorsiz:

“Qalam uchini imtihon.. Kichkinagina oyoqlar”… deb yozardi.

Soat beshlar bo‘lg‘anda bo‘shashdi va ham aybni o‘zida ko‘ra boshladi, unga shunday tuyulardiki, agar Olga Dmitrievna o‘ziga yaxshi taʼsir ichra qilaturg‘an bir odamg‘a teksa, kim biladi, balki borib-borib yaxshi va nomusli xotin bo‘lib ketadi; holbuki, bu o‘zi ruh oshnoliq jihatidan zaif va xotin ko‘nglini bilmaydi, muning ustiga odam qiziqaturg‘an emasligi va dag‘allig‘i ham bor…

– Umrim ham ko‘p qolg‘ani yo‘q, – deb o‘ylandi ul. – Men bir o‘luk narsaman, tiriklarga xalaqit berishim kerak emas. Hozir allaqanday huquqlarim bor deb o‘sha huquqlarni talashib o‘turushim aslida o‘zi masxaraliq va tentaklik bo‘ladi. Men u bilan ajrashayin; mayli, sevgan kishisiga teksin… Hamma aybni o‘z bo‘ynimg‘a olib uning javobini berayin…

Nihoyat, Olga Dmitrievna keldi va kelgan bo‘yicha ustidagi yengsiz oq po‘stini, shapkasi va kalushlari bilan to‘ppa-to‘g‘ri kabinaga kirib yumshoq kursiga o‘zini tashladi.

Og‘ir nafas olib turib:

–Semiz, ko‘ngil ayniydigan bir bola, – dedi xonim va xo‘rsinib yig‘ladi. – Uyat bu, g‘ar bu! – So‘ngra yer tepindi. – Chidolmayman, chidolmayman, chidolmayman men!

Nikolay Yevgrafovich unga yaqinlashdi:

– Xo‘sh, nima gap o‘zi? – deb so‘radi.

–Meni hozir Azarbekov degan bir talaba uzatib kelgan edi, qo‘l cho‘ntagimni tushurib qo‘ydi, uning ichida o‘n besh so‘m pul bor edi. Oyimdan qarz olib edim.

–Xonim xuddi yosh bola singari juda astoydil yig‘lag‘an, shu uchun faqat ro‘molchalarig‘ina emas, qo‘lqoplari ham ko‘z yoshlari bilan ivigan edi.

Doqtor og‘ir nafas oldi:

– Nima qilardiq! Yo‘qolg‘an bo‘lsa yo‘qolibdi, sadaqayi saringga. Tinchlangin, sen bilan gaplashadigan gap bor.

– Men milyonchi emasman, hadeb pul sochib o‘ynag‘ani. U o‘zi beraman dedi-ku-ya, lekin men ishonmayman uning gapiga, u bir kambag‘al narsa…

Er undan tinchlanmagini va gapka quloq bermagini so‘rar, u bo‘lsa hadeb talabadan va yo‘qolg‘an o‘n besh so‘m pulidan gapirardi.

– Ertaga men senga yigirma besh so‘m berayin, xudo haqqi bas qil endi! – dedi doqtor jahli chiqib.

Xonim yig‘lab turib dedi:

– Usti-boshimni yangilashim kerak! Ustimda po‘stinim bilan qanaqa qilib tuzuk-quruq gaplasha olaman! Gapini qarang!

Er uning po‘stinini va kaloshini yechib olarkan oq vinoning hidini payqadi, bu vinoni “kish-kish baqa” degan narsa bilan qo‘shib ichishni xonim yaxshi ko‘rardi (bu kishi juda hilva nozik ko‘ringanlari bilan yeb-ichishga juda botir edilar!). So‘ngra xonim o‘z uyiga o‘tib, bir ozdan so‘ng boshqa kiyimlarini kiygan va upa-enliklar qo‘ygani holda yig‘lab qavargan ko‘zlari bilan yana qaytib kabinaga chiqdi-da, o‘zining uyda kiyadigan yengil va to‘rli yaktakchasiga burkanib, xuddi yo‘qday bo‘lib o‘turdi; va eri uning ustidagi yaktakchasining qizil tovushlari orasida uning tarqoq sochlarini va tuflidagi kichkinagina oyoqlarini ajrata olardi xolos.

Yumshoq kursida tebranib o‘turub:

– Nima to‘g‘rida gapirmakchi eding? – deb so‘radi xonim.

Doqtor:

–Nima bo‘ldi-yu, mana bu narsa qo‘limg‘a tegib qoldi, – deb haligi telegrammani uzatdi.

Xonim tebranishga zo‘r berib:

–Nima bo‘pti? – dedi. – Bu yangi yilni qutlab berilgan oddiy bir telegramma, boshqa gap yo‘q. Yashuraturg‘an yeri bormidi!

– Sen meni ingliz tilini bilmaydi, deb o‘ynatmoqchi bo‘lasan. Ori, rost. Men ingliz tilini bilmayman, lekin inglizcha lug‘atim bor-ku. Bu telegrammani yuborg‘an oshnang Ris, ul o‘z sevgilisining sog‘lig‘ig‘a qadah ko‘tarib minglarcha marta seni o‘par emish. – Doktor shoshib-shoshib gapida davom etdi. – Muni qo‘yayliq, bu qolsin… Men sendan koyimakchi yo bo‘lmasa sen bilan urushmoqchi emasman. Shuncha urushqanlarimiz, shuncha koyishlar ham yetar, bas qilish kerak endi ularni… Men senga faqat shunig‘ina demakchimanki, sening endi boshing ochiq, qanday xohlasang shunday tura ber.

Ikkovi ham jim bo‘ldilar. So‘ngroq xonim astagina yig‘lay boshladi.

Nikolay Yevgrafovich so‘zida davom qildi:

– Men seni menga yasama muomala qilish va aldashdan qutqarib qolmoqchiman. Sen o‘sha yosh yigitni sevgan bo‘lsang, sevaver uning yoniga xorijg‘a ketmakchi bo‘lsang keta ber. Sen yoshsan, sog‘lomsan, men bo‘lsam bir notavon narsaman, kunlarim ham sanoqli. Xullas… o‘zing tushunsang kerak.

Uning yuragi o‘ynag‘anlig‘idan gapini davom etdira olmadi. Olga Dmitrievna yig‘lab turib, odamlar o‘z-o‘zlariga rahmlari kelgan vaqtlarda nechuk gapirsalar o‘sha xilda ovoz bilan haligi Ris degan yigitni sevganligini, u bilan birga sayr qilib shahardan tashqarilarg‘a chiqqanlarini, uning nomerida bo‘lung‘anlarini va chinakam ham xorijg‘a ketmakga ishtiyoqi katta ekanligini iqror qilib aytib berdi.

So‘ngra bir oh tortqach, dedi:

– Mana, sendan hech narsani yashirmayman. Ko‘nglimni butun ochib berdim. Endi sendan tag‘in yolvorib so‘raymanki, yana o‘sha olijanoblig‘ingni qilib menga pasport olib bergin!

– O‘sha gap, sen ozodsan.

Xonim erining chehrasidagi maʼnini o‘qumoq uchun o‘rnidan jilib, unga yaqinroq o‘turdi. Ul eriga ishonmas, shu uchun endi uning yashirin fikrlarini anglamoqchi bo‘ladir. Zotan bu xonim hech qachon va hech kimga ishongan emasdi, odamlarning niyatlari naqadar xayrliq bo‘lmasin, ul kishi “ularda hamma vaqt mayda yoxud past illatlar va bo‘ladi” deb gumon qilardi. Shu uchun u kishi sinovchi nazarlar bilan erining yuziga tikilgan vaqtda eriga xotinining ko‘zlarida mushukniki singari bir ko‘k alangacha porlaganday tuyuldi.

Xonim asta bir ovoz bilan:

– Ha, xo‘sh, pasportni qachon olaman endi? – deb so‘radi.

Do‘qturda birdaniga “hech olmaysan” deb javob bermak fikri tug‘ilg‘on edi, lekin o‘zini bosib turib:

– Xohlag‘on vaqtingda! – dedi.

– Men faqat bir oyg‘a boraman.

– Yo‘q, sen Risning yonig‘a umrlikka borasan. Men senga taloq xati beraman, hamma aybni o‘z bo‘ynimg‘a olaman, toki Risning senga uylanmagi mumkin bo‘lsin.

Olga Dmirievna o‘zining harakatga tushganini yuzida ko‘rsatib turib va juda jonli qilib:

–Yo‘q, men hech bir ajralishmoqchi emasman! – dedi. – Sendan taloq xati so‘rabyotqonim yo‘q! Menga pasport olib bersa bo‘ldi.

Doktor tajanglasha boshlag‘an edi:

– Nega sen ajralishni istamaysan? – deb so‘radi. – Sen g‘alati xotin ekansan. Juda ajoyib narsa ekansan! Sen astoydil ko‘ngil qo‘yibsan unga, u ham seni sevar ekan, shu holda ikkovingiz uylanmakdan boshqa yo‘l bormi? Halol nikoh bilan harom o‘ynashning ikkovidan birini tanlash niyating bormi hali?

Eridan yiroqlasha turib:

– Tushundim niyatingizga, – dedi xonim va yuzida achchiq hamda o‘chakish alomatlari zohir bo‘ldi. – Niyatingizga juda yaxshi tushundim. Men ko‘nglingizga tegib qolibman, mendan qutulishni xohlaysiz, zo‘r bilan bo‘ynimga taloq xatini ilmakchi bo‘lasiz. Qulluq taqsir, men unaqa siz o‘ylag‘an tentaklardan emasman. Taloq xatingizni olmayman, uyingizdan chiqmayman, sira chiqmayman, taqir chiqmayman! – Gapirishimga xalaqit bermasinlar deganday qilib tez-tez gapira boshladi xonim. – Birinchidan el ko‘ziga xunuk ko‘rinishni istamayman, ikkinchidan, men 27 daman, Ris 23 da; bir yilning ichida ko‘ngliga tegib qolaman-da, qo‘yib yuboradi. Uchinchidan, agar bilaman desangiz bu havasimning uzoq davom etishiga o‘zim ham ishona olmayman… Gap shu! Chiqmayman men sizdan.

Nikolay Gravfovich yer tepinib qichqirdi:

–Unday desangiz haydab chiqaraman men seni! Tepib haydayman, sen iflos buzuqni!

Xonim munga qarshi:

– Ko‘ramiz! – dedi-da chiqib ketdi.

Allaqachonlar tong otqan bo‘lsa ham doqtor hamon u stol ketida o‘turub qarandash qalamini qog‘oz betida yurguzar va mashina singari ixtiyorsiz:

“Muhtaram afandim… kichikinagina oyoqlar” deb yozardi.

Yo bo‘lmasa u yoq-bu yoqqa bosib yurar va mehmonxonada – mundan yetti yil burun, to‘y o‘tar-o‘tmas oldirilgan suvratning qarshisida to‘qtab, tomosha qilardi. Butun oila aʼzolarig‘a oid bo‘lg‘an bu suratda qayinotasi, qayinonasi, u vaqtda yigirma yoshda bo‘lg‘an xotin Olga Dmitrievna hamda yosh va baxtli kuyov sifatida uning o‘zi bo‘linardi. Qayinotasi qirmamo‘y, po‘rdoq, sariqsuv kasaliga mubtalo va maxfiy mahram darajasiga ega bir odam bo‘lib mug‘ambir va pulg‘a o‘lgudak xaris; qayinonasi xez degan hayvonga o‘xshash bachkana va darranda tabiatli, qizini o‘lgudek sevadigan va har to‘g‘rida unga yordam beradigan semiz bir xotin edi; agarda qizi birovni o‘ldirib qo‘ysa shunda ham bu ona unga hech narsa demasdan tag‘in uni etagi bilan berkitishka harakat qilardi. Olga Dmitrievnaning yuzalomatlari ham onasiniqi singari bachkanalik va darrandalikni ko‘rsatib turardi, lekin munaqa onasiniqig‘a qarag‘anda achchig‘roq va dadilroq; bunisi xez degan hayvong‘a o‘xshag‘an maydalardan emas, yirikroq darrandalardan! Nikolay Yevfgrafovichning o‘zi bo‘lsa bu suvratda, sodda, oqko‘ngil bir kishi bir odamoxun bo‘lib ko‘rinadi; uning yuzlarida seminariyalarning halim kulimsirashlari jilavgar; va ul o‘zi bolalarcha ko‘ngli bilan ishonardikim: taqdirning nozi bilan tasodifan tushib qolg‘ani bu darrandalar to‘dasi unga ham sheʼriyat, ham baxt hamda “sevmaslik – yoshlikni o‘ldirish bo‘ladi” degan ashulani aytib talaba bo‘lib yurgan vaqtlarida o‘ylagan butun xayollarini beradi…

Yana tag‘in, hayron bo‘lib, o‘z-o‘zidan: o‘zining bir qishloq popining o‘g‘li, madrasa tarbiyasi ko‘rgan, sodda, qo‘pol va to‘g‘ri odam bo‘lib turib u arzimas, aldamchi, pes, bachkana, tabiat jihatidan butunlay begona bo‘lgan bir mahluqning qo‘liga nechuk bu qadar xorliq bilan o‘zingni topshirib qo‘yding? – deb so‘rardi.

Soat 11 bo‘lib ul xastaxonasiga jo‘namak uchun kiyimini kiyib turg‘an vaqtda eshikdan oqsoch xotin kirib keldi.

– Xo‘sh? – deb so‘radi ul.

–Xonim o‘runlaridan turdilar, kecha 25 so‘m beraman degan ekansiz, shuni so‘rabyotirlar…$kitap$, 876) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('chexov-hikoyalari', 'uz', 3, $kitap$Eski qo‘ra$kitap$, $kitap$(Qo‘rasi bor odamning o‘z og‘zidan)

Eski qo‘rani buzub o‘rniga yangisini solish kerak edi. Men meʼmorni bo‘sh qo‘ra ichida uydan uyga boshlab yurib, ish ustidagi gaplar orasida, har xil baland-past gaplardan ham gapirib berdim. Yirtilg‘an devol qog‘ozlari, chang qoplag‘an teraskalar, qurum bosqan pechka – bularning hammasi yaqin orada kechmish bir hayotning izlari bo‘lib xotiralarni qo‘zg‘atardilar. Mana bu zinadan, chunonchi bir to‘da mast odamlar bir o‘likni olib tushayotib qoqilib ketkanlar va tobut bilan birga quyig‘a yumalang‘an edilar; tiriklar alam o‘tarlik darajada zadalanganlar, o‘lik bo‘lsa, hech narsa bo‘lmag‘anday, sipohliqni qo‘ldan bermagan va yerdan ko‘tarib olib yana tobutqa solayotqan vaqtlarida unamag‘anday qilib bosh tebratkan edi. Mana, qatorasida uch eshik: mana munisida yarqirlag‘an uch juvon yashardi: uchalasining ham „mehmon izmoni“ bo‘lg‘anlig‘idan hammadan yaxshi yasanar va uy ijarasini ham vaqtida to‘lardilar. Yo‘lakning oxiridag‘i eshik-kirxonanig‘i, unda kunduzlari kir yuvilar, kechalari esa piva ichilib to‘polon balolar bo‘lardi. Mana bu uch xonaliq kvartirag‘a kelsak, uning hamma yog‘ini bakteriya va botsil kibi kasallik qurtlari bosqan. Yaramaydi bu joy. Bu yerda ko‘p odamlar bemahal o‘lib ketishdi, men sizni ishontirib ayta olamanki, bu kvartiraga bir zamon bir bechoraning qarg‘ishi tekgan, shu uchun muning ichida yashag‘an odam allaqanday nomaʼlum bir maxluq bilan hamma vaqt birga yashaydi. Ayniqsa, bir oilani sira esimdan chiqara olmayman. O‘zingiz tasavvur qilingiz; boshqalardan hech bir ortiqlig‘i yo‘q, oddiy bir odam; onasi, xotini, to‘rtta bolasi bor. Uning familiyasi Putoxin bo‘lib o‘zi natarisnikida oyig‘a 35 so‘m olib mirzalik qilardi. O‘zi ichkilik ichmayturg‘an dindor va jiddiy odam edi. Uy ijarasini to‘lamay mening yonimg‘a kirganida, hamma vaqt „tuzuk-quruq kiyinib kelolmadim“ deb uzr aytardi; „uy ijarasi besh kun kechikib ketdi“ deb ham uzr aytar, pulni olganlig‘imni tilxat yozib bersam oqko‘ngil bilan kulib turib „buning nima keragi bor! Yomon ko‘raman men tilxat degan narsani!“ dedi. O‘zi bechorahol bo‘lsa ham ozodagina yashardi. O‘rtadag‘i bir xonada to‘rtta bola bilan birga ularning katta onalari yashardi; ovqatlari ham shunda pishar, shunda yotib uxlar, shunda mehmon kuzatar va hatto shunda o‘yin-kulgi qilardilar. Mana bu xonada Putoxinning o‘zi yashardi uning bir yozuv ustoli bor bo‘lib baʼzi bir xil xususi buyurtmalarini rollar, maʼruzalar va hokazolar ko‘chirishni shunda o‘tirib bajarardi. Mana bu – o‘ng qo‘ldagi xonag‘a qo‘shni o‘tqizg‘an; Yegorich degan bir islisar bo‘lib, o‘zi tuzukkina, lekin ichkilikka mubtalo bir odam edi; u hamma vaqt issiqdan qiylanar, shu uchun doim ustida bitta kaltacha, yalangoyoq yurardi. Bu odam qulf, to‘pponcha, yoshbola tepki aravalarini tuzatar, arzon baho devol soatlarini tuzatishdan ham qochmas, tanga miri olib bolalarg‘a siyg‘ang‘ich qilib berardi, lekin bu ishni jini sevmas, ul o‘zini musiqa asboblari tuzatuvchi usta deb bilardi. Uning ustali ustida tashlandiq po‘lat va temir parchalar orasida, qopqog‘i ko‘chkan garnun yoki bukilgan egri karnaylar ko‘rilardi. O‘tirg‘an uyi uchun Putoxing‘a ikki yarim so‘m berar, hamma vaqt uyida – o‘z dastgohi boshida o‘tirar, uydan chiqsa faqat, tunuka lappaklarni pechkada qizitmoq uchungina chiqardi.

Men baʼzi-baʼzida kech fasllari shu kvartirag‘a kirib qolardim, shunda har kirganimda mana bunday bir ko‘rinishga duch kelardim. Putoxin o‘z ustalida o‘tirib alla narsalarni ko‘chirib yozmoqda, uning onasi bilan horg‘in chehrali purdoq xotini chiroq issig‘ida chak tikib o‘turalar; Yagoris egovni chiyqirtmoqda. Hali o‘chib ulgurmagan issiq pechka esa harorat va dam purkmakda; og‘ir havodan shchiy (karam sho‘rva) hidi kelmakda. Qari, yo‘qsul va tiqin bo‘lsa ham, har holda bu kvartiradag‘i ish baravar chehrali pechka oldig‘a yoyilg‘an yosh bola ishtonchalari, Yegorichning temir lappakchalaridan jimlik, yumshoqliq, mamnunlik bilan kelardi… Eshik ketida, shundakkina yo‘lakchada sochlari chiroylik qilib taralg‘an, quvnoq bolalar yugurishib o‘ynaylar, ularning chuqur eʼtiqodlaricha, bu yorug‘ dunyoning hamma ishlari juda-juda va shu bo‘yicha benihoya cho‘zilib keta beradi, muning ustig‘a yolg‘iz, erta bilan – uyqudan turg‘anda va kechqurun uyqug‘a yotganda yodlangan duolarni o‘qish kerak xolos.

Endi siz o‘zingiz mana shu uyning o‘rtasida, pechkadan ikki damgina berida, bir tobut turganini va uning Putoxinning xotini yotqanini tasavvur qilingiz! Albatta, xotini bir umr o‘lmay turg‘an erkak yo‘q dunyoda, lekin bu o‘lim – boshqacha bir o‘lim bo‘ldi. Janoza vaqtida men erining jiddiy yuzlari va zabtlik ko‘zlarini ko‘rgach:

„Yo, qudratingdan!“ deb o‘yladim.

Mana shunday tuyildikim, uning o‘zi bolalari, katta onasi, Yegorich – bularning o‘shalar bilan birga kvartirada yashayturg‘an nomaʼlum maxluqning qora daftariga allaqachon tirkalib qolg‘anlar. Men o‘zim xurofotchi odamman, bu balki, mening hovli joy egasi bo‘lib qirq yildan beri ijarachi qo‘shnilar bilan dod muomala qilg‘animdan kelgandir. Har qalay mening eʼtiqodim shuki, har qanday o‘yinda ham boshqa omadingiz kelmadimi, undan keyin taqiqlang‘uningizcha yutquza berasiz; agarda taqdir sizni va oilangizni shu yorug‘ dunyodan yo‘q qilishqa bel bog‘lag‘an bo‘lsa, doim sizning poyingizda tushub ketingizdan quvlaydi va boshingizg‘a kelgan birinchi falokat, rasmi, tugalmas falokatlar zanjirining boshi bo‘ladi… O‘z tabiatlari jihatidan falokatlar ham toshqa o‘xshaydilar. Baland qirg‘oqdagi toshlarning bittasi o‘rnidan ko‘chib pastga yumalag‘anidan keyin, boshqalari bir-bir ketin to‘sa beradilar. Xullasi kalom, Putoxinnikida janozani o‘qib chiqqanimdan keyin, unga va uning oilasig‘a bu beomon janjaldan qutulish yo‘q ekaniga ishonib qoldim…

Darhaqiqat, bir hafta o‘tar-o‘tmas, nataris Putoxinni xizmatdan bo‘shatib uning o‘rnig‘a allaqanday yosh bir qizni o‘tqizib qo‘ydi. Nima bo‘ldi deysiz? Putoxin joydan quruq qolg‘anig‘a uncha xafa bo‘lmadi, yo‘q! Uning g‘azabini keltirgan narsa o‘z o‘rnig‘a erkak kishini emas, yosh bir qizni keltirib o‘tquzg‘anlari bo‘ldi. Nega yosh qizni o‘tquzadilar? Bu narsa unga shu qadar qattiq tekkanki, uyiga qaytib kelganidan keyin, ul bolalarini tutib olib urg‘an, o‘z onasini so‘kkan va o‘lgudek ichib mast bo‘lgan. Jo‘rachilik hurmatiga Yegorich ham u bilan ichishgan.

Bir kuni Putoxin uy ijara to‘lagali mening yonimg‘a kirib turar edi, bu safar, muddatidan 18 kun o‘tib ketgan bo‘lsa ham uzr aytmadi, pulning tekkanligi xususida yozib bergan tilxatimni ola turib ham indamadi. Ikkinchi oyning ijarasini esa onasi olib kirib berdi; uning ham faqat yarmini berib qolg‘an yarmini bir haftadan keyinga vaʼda qildi. Uchinchi oy uchun bir pul ham olganim yo‘q, darvozabon ham mana kelib 23-kvartirada o‘tirganlarning „bemaʼni“ yurishlaridan gina qilaturg‘an bo‘ldi. Bu narsalar, albatta, yaxshilik alomati emasdi.

Siz mana munday bir ko‘rinishni tasavvur qilingiz, Piterburgning qovog‘i soliq ertalaridan biri shu xira oynaklarga tikilgan. Pechka oldida kampir bolalarga choy ichirib turadi. Nevaralaridan faqat bittasi – eng ulkanigina stakan bilan ichadi, qolg‘anlari choyni to‘ppa-to‘g‘ri talinkachada ichalar. Pechka oldida Yegorich qo‘nqayib o‘tirib tunuka lappakchalarni o‘tg‘a tovlaydi. Kechagi pyanistalik taʼsiri hali ham ketmagan: boshi og‘irlashib ko‘zi tinadi; ovozi bo‘g‘ilib chiqadi, o‘z titrab – qaltiraydi va yo‘taladi.

– Juda yomon yo‘ldan urdi meni bu laʼnati! – deb g‘uduranadi ul. – O‘zi ichgani yetmagan, boshqalarni ham yomon yo‘lg‘a boshlaydi.

Putoxin o‘z xonasida qachonlardan beri ko‘rpa, to‘shak kabi narsalardan qaqlanib qolg‘an karavati ustida o‘tiradi; tashvishning zo‘rlig‘idan barmoqlari sochlari orasig‘a kirib tashlab maʼnisiz ko‘zlarini yerdan ola olmaydi. Ust-boshi yirtilg‘an, sochlari to‘zg‘an, o‘zi notob…

Kampir Vasyani shoshiltiradi:

– Ich tezrak, ich deyman, maktabingdan qolasan yo‘qasa. Mening ham pol yuvg‘ani ketaturg‘an vaqtim bo‘lib qoldi… – dedi.

Butun shu uyda o‘zini tetik tutgan bitta shu kampir xolos. Ular eski zamonlarni yodig‘a solib, iflos, qora ishlar bilan shug‘ullana boshladi. Juma kunlari qarz kassasining polini yuvadi, shanba kunlar boylarnikiga borib kir yuvadi, yakshanba kunlari bo‘lsa, ertadan kechgacha ko‘chama-ko‘cha yurib xayru-saxovatli oyimlarni qidiradi. Ishqilib har kun bir ishi bor. Kir ham yuvadi, pol ham tozalaydi, doyaliqqa ham qatnaydi, sovchilik ham qiladi, gadoylikni ham qo‘ymaydi. Ori rost, g‘amu-hasratning ko‘pligidan u ham bir-ikki stakan ichadi. Lekin har qancha mast bo‘lganida ham o‘z ishini bilib qiladi. Bizning rus elida munaqa pishiq kampirlar ko‘p, o‘shalar tufaylidan yurtda munchalar baraka bor!

Choyini ichib bo‘lib, Vasya, kitob-daftarlarini xaltachaga soladi-da, pechkaning orqasig‘a o‘tadi; u yerda kampirning kiyimlari bilan bir qatorda uning paltosi bo‘lmog‘i kerak. Biror minutdan keyin ul qaytib chiqib:

– Meni paltom qaerda? – deb so‘raydi.

Kampir bilan boshqa bolalar – hammasi bir bo‘lib paltoni izlagali kirishadirlar, anchagacha izlaydilar, lekin palto suvg‘a singgan kesakday, bedarak bo‘lib ketgan. Qaerda qoldi? Kampir bilan Vasya vahimaga tushkanlar, ranglari o‘chkan. Yegorich ham hayron. Faqat Putoxin damini chiqarmasdan tek o‘turadi. Bir narsa salgina joyida bo‘lmasa dunyoni buza turg‘an narsa, bu safar hech narsa bilmagan va hech narsa eshitmagan bo‘lib o‘turadi. Munda bir gap bor.

– O‘sha sotib ichgan! – dedi Yegorich.

Putoxin indamaydi, demak rost. Vasyaning joni chiqadi. Uning marhum onasining movut ko‘ylagidan buzilib tikilgan, juda yoshi kalikor astarlik, shunday yaxshi paltosi aroqqa ketgan! Demak, palto bilan birga, yon cho‘ntagidagi ko‘k karandash qalam, oltin harflar bilan frantsuzcha qilinib „Nota bene“ („Sog‘inib esla!“) so‘zlari yozilgan qaydlar daftarchasi ham aroqqa ketkan! Daftarcha orasida yana bitta rezinkalik qalam, undan boshqa yana tag‘in alla qancha suratlik yelim qog‘ozlar bor edi.

Vasyaning xo‘p yig‘lag‘isi kelib edi-ku, lekin yig‘lab bo‘lmaydi. Shu tobda boshi og‘rib turg‘an otasi yig‘i tovushini eshitdi, shovqin solib yer debsanib beradi, balki tutib olib uradi, shu xumorliq vaqtida ursa ham hazilakam urmaydi lekin. Kampir Vasyag‘a bo‘lishadi, unda ota kampirni ham ayab o‘tirmasdan kaltaklay beradi; bu hangoma oxirda kelib Yagorisning mushtlashka aralashmog‘i, Putoxing‘a yapishmog‘i va ikkalasining gursillab yerga ag‘darilmoqlari bilan tamom bo‘ladi. Ikkalasi yerda surilishib, tipirchilanishib yurib, mastlar, hayvonlar singari vahshat bilan pishnashadilar, kampir bo‘lsa yig‘laydi, bolalar chiyillashadi, qo‘ni-qo‘shni besaranjom bo‘lib darvozabong‘a odam yuboradilar. Yo‘q yig‘lamag‘ani yaxshi.

Ovozini chiqarib yig‘layolmasdan va jahlini yuzaga chiqarolmasdan Vasya sigirday mug‘raydi, barmoqlarini egib sindirg‘unday bo‘ladi va yer tepinadi yoki o‘z yengini mahkam tishlab olib, tish o‘tmasroq narsaga yapishgan itday, zo‘r berib uyoq-buyoqg‘a jirkiydi. Ko‘zlari qinidan chiqqan, yuzi jahlining kuchidan qiyshayib ketkan unga qarab turib o‘z boshig‘a ro‘molini birdaniga tortib olib, damini chiqarmasdan, ikki ko‘zini bir nuqtag‘a tikkani holda qo‘l va oyoqlarini jinnilardek o‘ynata boshlaydi. Ana shunday vaqtda, men o‘ylaymanki, bola bilan kampirning miyasida „biz tugadik endi, bizga tiriklik yo‘q!“ degan ravshan bir xayoldan boshga narsa aylanmaydi…

Putoxin yig‘ilarni eshitmaydi, lekin ul o‘z uyida o‘lturib hamma narsani ko‘rib turadi. Oradan yarim soat o‘tgach, Vasya kampirning qalin ro‘molig‘a o‘ralib maktabiga jo‘nagandan keyin, ota, yuzi taʼrif va tavsif qilib bo‘lmayturg‘an bir holda, ko‘chaga chiqib o‘g‘lining ketiga tushadi. O‘g‘lini chaqirg‘isi, yupatg‘isi, marhum onasining arvohini shafeʼ keltirib turib undan kechirim so‘rag‘isi keladi, lekin ko‘kragidan so‘z o‘rniga yolg‘iz xo‘rsinishli yig‘i chiqadi. Kun erta, hali ham sovuq havo. Shahar maktabiga yetkanidan keyin, Vasya, o‘z o‘rtoqlaridan „kampirga o‘xshaysan“ degan ermakni eshitmaslik uchun, ustidagi qalin ro‘molni olib ustidagi yalangqavat, yengil kiyimi bilan maktabga kiradi. Putoxin bo‘lsa uyiga qaytgach, yana ho‘ngrak otib yig‘laydi, allaqanday bir-biriga yapishmag‘an so‘zlarni aytib g‘uduranadi, ham anaqa, ham Yegorichga, ham uning ish do‘koniga quyuq-quyuq taʼzimlar qiladi. So‘ngra bir oz o‘ziga kelganidan keyin, yugurganicha mening yonimga keladi va nafasi bo‘g‘ziga tiqilgan holda, xudo hurmatiga yalinib mendan birorta ishka joylab qo‘ymag‘imni so‘raydi. Men vaʼda berib ishontiraman, albatta.

– Endi ko‘zim ochildi, xayriyat?! – deydi ul. – Esim kira turg‘an vaqt ham bo‘ldi. Xov aynidim, bas endi!

Sevinadi, menga qulluqlar qiladi, men bo‘lsam, shu qo‘rag‘a ega bo‘lg‘animdan beri, shuncha zamonning ichida, bu hurmatli qo‘shnilarni juda yaxshi tanib olg‘anlig‘imdan, uning yuziga qarab turib, to‘ppa-to‘g‘ri o‘z betiga:

– Kech qolding, jigarim! Sen o‘lgan kishisan, – degim keladi.

Menikidan chiqib, Putoxin, to‘ppa-to‘g‘ri shahar maktabiga chopadi. U yerda uyoq-buyoqqa bosib yurib o‘g‘lining maktabdan chiqishini kutadi.

Nihoyat, Vasya chiqqanidan keyin, sevinib:

– Menga qara, Vasya! – dedi ul. – Menga hozir xizmat topib birga turg‘an boladir. Sen shoshma, men senga juda yaxshi po‘stin olib beraman… Men seni gimnaziya maktabiga berdiraman! Tushundingmi? Gimnaziya maktabiga! Men seni katta odam qilaman! Ichkilikni bundan nari og‘zimga olmayman. Azbaroyi xudo og‘zimga olmayman.

U porloq kelajagiga juda puxta ishonadi. Lekin yana kech kiradi. Kampir, ikkita bir miriligini ko‘tarib, xorigan, charchagan va ezilgan holda uyga keladi-da, bolalarning kiyimlarini yuvg‘ali o‘turadi. Vasya o‘turib hisob masalasini hal qiladi. Yegorich ishlolmadi. Ul, Putoxinning „sharofatida“ ichkilikka yomon o‘rganib qolib shu tobda ichkilikning qattiq xumori tutayotir. Uylar issiq, dam. Kampir kir yuvib turgan tunuka tog‘oradan buruqsab-buruqsab bug‘ chiqadi.

– Bir borib kelsakmi? – deb, tundlik bilan so‘raydi Yagoris.

Mening ijarachi qo‘shnim indamaydi. Shuncha ko‘ngil qoralig‘idan keyin ul aslo chidab bo‘lmayturg‘an darajada siqiladi. Xumor bilan, xafaliq bilan zo‘r berib olishadi… Albatta, xafaliq zo‘r keladi. Undan narisi maʼlum…

Qorong‘i tushkanidan keyin Yegorich bilan Putoxin chiqib ketishadi; erta bilan Vasya kampirning qalin ro‘molini ham topolmay qoladi.

Mana shunday gaplar o‘tkan bu kvartirada. Qalin ro‘molni sotib ichkach, Putoxin, shu bo‘yicha uyiga qaytib kelmadi. Qay yerlarda yo‘q bo‘lganini bilmayman. Ul bedarak yo‘q bo‘lg‘anidan keyin kampir ham ichkilikka berildi, so‘ngra og‘rib yotib qoldi. Uni xastaxonag‘a olib keladilar, yosh bolalarni allaqaysi qarindoshlari olib ketdi, Vasya bo‘lsa mana shu kirxonag‘a ishka kirdi. Kunduz kunlari dazmol qizitib berib, kechalari pivo ketidan chopardi. Kirxonada haydab chiqargan edilar, allaqanday bir yosh "juvonning xizmatig‘a kirib, allaqanday xizmatlar ketidan, kechalari chopaturg‘an bo‘ldi. Uning o‘zini ham „dallol bola“ qo‘ydilar. Undan keyin nima bo‘ldi ekan, xabarim yo‘q.

Mana bu xonada esa o‘n yil bo‘lib bir qashshoq gadoy cholg‘uchi yashadi. O‘lganidan keyin ko‘rpasining qavatidan yigirma ming so‘m pul topib oldilar.$kitap$, 793) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('chexov-hikoyalari', 'uz', 4, $kitap$G‘am$kitap$, $kitap$Butun Galchin bo‘lusida burundan beri juda hunarmand usta, shu bilan birga buzuq bir odam bo‘lib tonilg‘an qirmachi Grigoriy Petrov o‘zining kasal kampirini (xotinini) zemstvo xastaxonasig‘a olib borayotir: Xastaxonag‘a hali 30 chaqirim bor, holbuki yo‘l juda yomon, unda bu xushyoqmas usta Grigoriygina emas, podsholiqning xat tashiyturg‘on choparlari ham ojizliq qilishadi. Xuddi qarshidan odamning yuziga o‘tkur, sovuq bir shamol kelib kelib uradi. Ko‘kka, qay tomondan qarasang ham qor parchalaridan butun-butun bulutlar ko‘runadi, shu uchun qorning na ko‘kdan tushkani va na yerdan ko‘tarilganini bilib bo‘lmaydi. Qor tumanlari ketidan na telegraf momug‘lari va na o‘rmon ko‘rinadi; shamolning eng qattiq zarbalari kelib Grigoriyning yuziga tushkanda esa, hatto aravaning dog‘asini ham ko‘rib bo‘lmaydi. Arvad-qarmani yo‘q biya arang sudraladi. Uning butun kuchi bel bo‘yi qordan oyog‘ining tartib olish va boshini chayqashqa ketadi. Usta bo‘lsa shoshiladi. Ul egar kursi ustida betoqat bo‘lib chapchib birushta battarrak hayvonni qamchilaydi.

– Sen Matryona, yig‘lamag‘in… – deb so‘zladi ul. – Jindak bardosh qilg‘in. Xataxanag‘a lahzada yetib boramiz, xudo xohlasa; undan keyin bir nafasda seni haligi nimang… Pavel Ivanich senga tomizadig‘an dorisidan beradi, yo jindak qon olishga buyuradi, yo bo‘lmasa, tabiiy xohlab ketsa araq-maraq minan ishqalaydi, shu minan innaykin… Yonboshingdan illatni tortadi oladi. Pavel Ivanich bo‘sh kelmaydi… Bir o‘shqurib oladi, yer depsanib po‘pisa qiladi, ammo lekin bo‘sh kelmaydi… Juda yaxshi mamila qilishni biladigan odam, xudo ilohim umrini uzoq qilsin… Yetib borishimiz bilan, uyidan chopib chiqib, avval bir qur koyib, urushib ham oladi. “Bu nimasi? Bu qanday gap?” deb baqiradi, “Nega bemahal kelding? Gapir? Nima, men senlarning itlaringmanmishki, ertadan kechkacha sen laʼnatilar minan chuvalashayin? Nega erta minan kelmading? Yo‘qol! Arvoying ham qolmasin bu yerda, ertaga kel”. Men ham bo‘shamayman. “Hurmatlik doktor Pavel Ivanich janob taqsir!” Yurushib qol, ey yer tortqur, laʼnati! Chu!…

Usta hayvon bechorani qamchiladi va kampiriga qaramasdan o‘ziga-o‘zi g‘uduranib gapiradi:

– Janob taqsir! Xudoni shafe’ keltirib aytaman agar… har nima bo‘lay ishoning-ishonmang, tong otar-otmas chiqqanman. Vaqtida kelib yetib bo‘ladimi shunday-da, xudovandi karimning biz qullaridan qahri kelib munday qorli bo‘ronlarni yuborib tursa? O‘zingiz ko‘rib turubsiz mana… “Mana men” degan otlar ham shu topda bir qadam bosolmaydi, meniki bo‘lsa, o‘zingiz ko‘rib turubsiz, ot emas, bir sharmandalik! Innaykin Pavel Ivanich qovog‘ini solib qichqiradir: «Bilamiz sizni! Siz hamma vaqt gap topasiz! Ayniqsa sen, Grishka. Yaxshi bilaman men seni! Yo‘lda kelguncha 5-6 joyg‘a aroq ichkali kirgandirsan!» Yana men javob qilaman: «Janobi taqsir! Men nima u dunyodan umidi yo‘q, randayi dargohmanmi? Kampirim jon berib, o‘lib yotadi-yu ko‘nglimga araq sig‘adimi? Yo‘q ey, insof qiling-ey! Araqxonasi qurib ketsin!». Inaykin Pavel Ivanich seni xastaxonag‘a olib kirishka buyuradi. Men bo‘lsam o‘zimni uning oyog‘iga tashlayman… «Pavel Ivanich! Janobi taqsir! Sizga jon dilimdan qulluq qilaman. Biz ahmoqlarni, biz osiylarni kechiring, siz ayb qilmang, biz qishloq odamlarini! Bizni tepib haydash kerak-ku, ammo siz mashaqqat tortib, biz uchun, oyog‘ingizni sovuq qorg‘a tushurib o‘turibsiz! «Pavel Ivanich, mana munday qilib, urg‘unday bo‘lib bir qaraydi-yu deydi: «Sen ahmoq, o‘zingni yerlarga urg‘andan ko‘ra, araq ichishni tashlab kampiringga qarasang-chi! Kaltaklash kerak seni!» «Rost aytasiz, kaltaklash kerak Pavel Ivanich, azbaroyi xudo, kaltaklash kerak! Nega, axir oyoqlaringizg‘a o‘zimizni urmayliq siz bizning marhamatligimiz, otaxonimiz bo‘lsangiz? Janobi taqsir! Rost aytaman… Xudo guvoh mana… «Yolg‘on aytsam yuzimga tupuring. Mening, kampirim, ana u, o‘zini bir roslab, burung‘i asliga kelib olsa, janobingiz nima buyursangiz hammasini qilib beraman! Agar xohlasangiz Karilya qarag‘ayidan juda g‘alati papiros qutisi… Krakit degan o‘yiningizg‘a soqqachalar… Juda g‘alati, «zagaranichniy» kegillar yo‘nib beraman… Nima desangiz qilib beraman! Bir chaqa olmayman sizdan! Maskavdan olaman desangiz, o‘shanaqa papiros qutisini to‘rt so‘mdan kamiga ola olmaysiz, men bo‘lsam bir chaqa ham olmayman. «Doktor kuladi-yu deydi: «Him, bo‘pti, bo‘pti, ixlosingni bilaman! Faqat shunisi borki, piyanistasan… men, kampirjon, ulug‘lar bilan gaplashishni yaxshi bilaman. Men gapirsam yo‘lg‘a tushmaydigan ulug‘ yo‘q sira. Ishqilib xudo o‘zi saqlab yo‘ldan ozmasaq bo‘ldi. Bo‘ronni ko‘rgin! Ko‘zim ko‘r bo‘lay dedi.

Shunday qilib ustaning so‘zlanishi tugamaydi. O‘zidagi og‘ir hisni bosmoq uchun birushta tiliga zo‘r beradi. Tiliga kelib turg‘an gap ko‘p, lekin boshini to‘ldurg‘an oylar va savollar undan ham ko‘prak, bu g‘am ustani birdaniga, hech bir kutilmaganda kelib bosdi, shu uchun u hech bir ko‘zini ochib kelib o‘nglanolmayotir. Hali shu vaqtg‘acha na g‘am, na shodliqni bilmasdan yarim mastlik holida, parvosiz va tashvishsiz yashardi endi mana birdaniga ko‘nglida mudhish bir og‘riq his etdi. O‘lguday beparvo, erinchak va piyanista bo‘lg‘an bu maxluq, hech narsadan hech narsa yo‘q, birdaniga ishlik, sertashvish, shoshilg‘an va hatto tabiat bilan kurash boshlag‘an bir insong‘a aylandi.

Usta bu g‘amning kechagi kundan boshlanganini bilardi. Kecha kechqurun ul har kungiday shirakayf bo‘lib uyiga qaytqach, eski odatini qilib so‘kunmakka va musht do‘laymaqqa boshlag‘an edi, kampir o‘zining bu feʼli yoman eriga shunday bir qarash bilan qaradiki, ilgari sira bu xilda qarag‘ani yo‘q edi. Odatda uning qarilqan ko‘zlari alamzadalar qarashini ko‘rsatar, ovqatni kam, kaltakni ko‘p yeydigan itlarniki singari halim bo‘lardi, bu safar bo‘lsa ul muqaddas rasmlardagi azizlar yoki o‘lum oldidag‘i kishilar singari shiddatlik va jonsiz ko‘zlar qaradi. O‘sha ajib va yomon ko‘zlarni ko‘rishdan bashlandi bu g‘am. Esini yo‘qotqan usta qo‘shnisidan ot-arava so‘rab olib, endi mana Pavel Ivanichqa kap otadigan va surkaydigan dorilar berib «kampirimning burung‘i qarashini qaytaradi» degan umidlar bilan uni xastaxanag‘a olib ketayotir.

– Sen Matryona, anaqa… – deya so‘zlanadi ul. – Basharti Pavel Ivanich sendan ering urarmidi, yo‘qmidi deb so‘rab qolg‘unday bo‘lsa, “taqsir urmasidi”, degin! Endi mundan nari sira urmayman seni! Non ursun agar! Jahlimga chidolmasdan urubmanmi seni? Bekordan bekorga urg‘anman. Endi rahmim kelayotir senga. Boshqa odam bo‘lsa parvo ham qilmas edi. Men mana xastaxonag‘a olib ketayotirman… Harakatdaman ishqilib. Buradi aytkin, burardi! O‘zing podshohsan, egam! Ishqilib, xudo o‘zi saqlab yo‘ldan adashmasaq bo‘ldi… Qalay og‘ribyotirmi biqining? Matryona, nega indamaysan? Sendan surayotirman: biqining? Qalay?

Kampirning betiga tushgan qorlarning erimaganligi ustag‘a qizig‘raq tuyuladi, ajib: betning o‘zi ham alla nechuk cho‘zilib, oqimtil-ko‘kimtil ranglarga kirib, mumday xiralashib, zaptlik va jiddiy bir tus oldi.

– Esi pastsan-da, lekin o‘zing ham! – deya g‘udurandi usta. – Men mahsharda hisob berayotqanday, chin ko‘nguldan gapirayotirmanu, sen bo‘lsang munaqa… esi pastsan-da, lekin! Achchig‘im kelsa otning boshini buramanu Pavel Ivanichqa ko‘rsatishdan ham kechib yuboraman!

Usta tizginini tashlab qo‘yib o‘ylaydi. Burunib kampirga qarag‘ali botinalmaydi: Qo‘rqinch! Undan gap so‘rab javob ola olmasliliq undan battar qo‘rqinch. Nihoyat, bu chuchmallikni bir taraf qilmoq uchun, ul kampir tomong‘a burulmasdan, qo‘l uzatib uning sovuq qo‘lini ushlab ko‘radi. Yo‘qori ko‘tarilgan qo‘l gavron singgari yana pastka tushadi.

– O‘lib qolg‘ang‘a o‘xshaydi. Qiyomat!

Shunday qilib usta yig‘lay boshlaydi. Ul achinishdan ko‘ra ko‘prak kuyunadi. Ul «muncha bevafo bu dunyo» deb o‘ylaydi. Boshig‘a tushkan g‘am boshlanmasdan turib tugalayotir. Kampiri bilan yashab unga kunglidagi gaplarini aytib, unga rahmi kelib bitmasdan turib kampir sho‘rliq o‘ldi ketdi. U bilan birga qirq yil umr qildi, lekin bu qirq yilliq umr xuddi tumanday o‘tmadimi? – Mastlik, urush-talash va muhtojliqlar ichida umrning o‘tkani ham bilinmadi. Xuddi shu o‘chashkanday, kampir ham shunday bir vaqtda o‘ldiki, usta endigina uni ayamoqqa, usiz yashal olmaslig‘ini, uning oldida juda katta gunahkor ekanini anglamaqqa boshlag‘an edi.

– U sho‘rliq gadoylik qilishg‘acha yetmadimi? – deb o‘tkanlarni eslay boshladi usta. – Ko‘cha-ko‘ydan non tilab kelgali chiqarg‘an o‘zim emasmidim? Qiyomat! Bu esipast yana bir o‘n yil yashasa bo‘lmasmidi, mana endi, meni, chinakam bo‘lmag‘ur odam deb bilib armon bilan o‘tadi. Yo qudratingdan egam, qaysi go‘rga ketayotirman men? Endi muni xastaxonag‘a emas, go‘ristong‘a uzatish kerak. Qaytdim orqag‘a!

Usta aravani orqag‘a qaytarib bor kuchi bilan otini qamchilaydi. Yo‘l borg‘an sari og‘irlashib boradi. Endi do‘g‘ani ham hech bir ko‘rib bo‘lmaydi. Baʼzida archa daraxtining yosh bachkilari ustiga borib qoladi, allanimalar kelib uning qo‘llarini tintalaydi. «Lip» etib ko‘z oldidan o‘tib ketadi va ko‘z o‘ngida yana oq maydon yoyilib gir-gir aylana boshlaydi.

– Qayta boshdan bir yashasam edi… – deb o‘ylaydi ul.

Matryonaning mundan qirq yillar burun yosh, chiroyliq, quvnoq, boy xonadondan bo‘lg‘anini eslaydi. Muning hunariga qiziqib boylar yosh qizlarini munga berdilar. Chiroyliq umr o‘tkazish uchun nima kerak bo‘lsa hammasi bor edi, faqat essizki, to‘y tugalishida o‘lgudak mast bo‘lib pech ustida uchub qolg‘anidan beri endi mana o‘ziga kelganday bo‘ladi. To‘y esida bor, ammo to‘ydan keyin nimalar bo‘lg‘anini o‘ldursang ham bilmaydi, juda bilgan bo‘lsa ichgani, ag‘anag‘ani va mushlashkanini biladi. Qirq yil umr shu bilan o‘tdi. Qor singari oppoq bulutlar asta-asta qoraya boshladilar. Kech kirmakda. Birdan esiga tushadi:

– Qaerga ketayotirman men? – deb o‘ylaydi ul. – Muni go‘ristonga uzatish keragu, men xastaxonag‘a ketayotirman… Jinni bo‘lubman!

Usta otning boshini yana orqag‘a burib, yana orqag‘a burib, yana qamchilay boshladi, kichkina baytal bor kuchini to‘plab, pishnay-pishnay, mayda qadam tashlab yo‘rtadi. Usta u bechorani to‘qtovsiz qamchilab boradi… Orqadan allanimaning taqillag‘ani eshitiladi. Ul orqasig‘a qayrilib qarasa ham, marhumning boshi chanag‘a tegib qaqillag‘anini biladi. Havo borg‘an sari qorayib shamol borg‘an sari sovuqroq va achchiqroq kelib tegadi.

«Qayta boshdan bir yashasa edim…» – deb o‘ylaydi usta. – Yaʼni asbob-uskuna qilib, buyurtmalar olib… pullarni kampirga bersam… maza!»

Birdaniga tizgini qo‘lidan tushib ketadi. Axtaradi, yana qo‘lig‘a olmoqchi bo‘ladi, taqir ololmaydi, qo‘li ishlamaydi…

– Ey, mayli… – deb o‘ylaydi ul. – Ot o‘zi ketaberadi, yo‘lni biladi. Uxlab olsammi jindak… Hali janozasi o‘qulib ko‘mulguncha, jindak yotsam bo‘ladi».

Usta ko‘zini yumib-yumib uyqug‘a ketadi. Bir ozdan so‘ng ul, uning to‘qtag‘anini payqaydi. Usta ko‘zini ochib choldevor yo g‘aramg‘a o‘xshag‘an bir narsaning ko‘z oldida qarayib turg‘anini ko‘radi.

Chanadan tushib ahvolni bilishi kerak ediki, lekin butun aʼzoyi badanini shunday og‘ir bir erinchaklik qoplag‘anki, shu topda o‘rnidan qo‘zg‘alg‘anidan ko‘ra qotib qolg‘ani yaxshiroq… va shu bilan tong qotib uxlab ketadi.

Devollari bo‘yalg‘an katta bir uyda ko‘zini ochadi. Terazadan kunning yoruq shuʼlalari quyulmoqda! Qarshisida bir muncha kishilarni ko‘rib, hammadan burun, o‘zini ularg‘a maʼnilik va bilimdon odam qilib ko‘rsatmak istaydi.

– Kampirning janozasini o‘qub yuborsaq, yaxshilar! – dedi ul. – Domulla imomg‘a xabar qilsaq…

Allakimning ovozi uning so‘zlarini bo‘ladi:

– Ha xo‘p, xo‘p! Yotatur hali! – dedi u ovoz.

Qarishisida doqtorni ko‘rib hayron bo‘ladi usta!

– Yo qudratingdan! Pavel Ivanich! – dedi ul. – Janobi taqsir, saxovatpesham!

Ul o‘rnidan irg‘ib turib olijanob tabibning oyoqlarig‘a o‘zini tashlamoqchi bo‘ladi, lekin qo‘l-oyog‘i uning gapiga kirmaydilar.

– Janobi taqsir! Oyog‘im qani mening? Qo‘lim qaerda qoldi?

– Qo‘l-oyog‘ingdan umidingni uz… Muzlatib qo‘yibsan! Qo‘y, qo‘y… Yig‘lab nima qilasan? Yoshingni yashag‘ansan, xudog‘a shukr, oltmish yil yashag‘andirsan-ku, bas-da axir!..

– Sho‘rim qurdi!.. Janobi taqsir, sho‘rim qurdi! Kechiring meni, taqsirim! Yana bir besh-olti yilg‘ina….

– Nima darkori bar?

– Ot-arava birovniki, topshirish kerakmi… Kampirni ko‘mush kerakmi… Bu dunyoning vafosizlig‘ini ayting! Janobi taqsir! Pavel Ivanich! Karilya qarag‘ayidan eng yaxshi papiros qutisi qilib beraman. Kroket o‘ying‘a eng yaxshi…

Doqtor qo‘l siltab chiqib ketadi. Ustamiz – Amin allah akbar!$kitap$, 660) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- uloqda-va-boshqalar (4 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('uloqda-va-boshqalar', $kitap$Qodiriy, Behbudiy, Cho‘lpon$kitap$, array['oyku', 'tiyatro', 'klasik']::text[], '#7A4A22', '#FBEBD4', null, $kitap${"tr": "Özbek Cedit edebiyatının ilk örnekleri: Qodiriy'nin Uloqda öyküsü ve Baxtsiz kuyov oyunu, Behbudiy'nin ilk Özbek draması Padarkush ve Çolpan'ın Do‘xtur Muhammaddiyor öyküsü.", "en": "Early masterpieces of Uzbek Jadid literature: Qodiriy's story Uloqda and play Baxtsiz kuyov, Behbudiy's Padarkush, the first Uzbek drama, and Cho‘lpon's story Do‘xtur Muhammaddiyor.", "uz": "Jadid adabiyotining ilk durdonalari: Qodiriyning «Uloqda» hikoyasi va «Baxtsiz kuyov» dramasi, Behbudiyning ilk o‘zbek dramasi «Padarkush» hamda Cho‘lponning «Do‘xtur Muhammaddiyor» hikoyasi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('uloqda-va-boshqalar', 'uz', $kitap$Uloqda va boshqa asarlar$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'uloqda-va-boshqalar' and lang = 'uz' and idx >= 4;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uloqda-va-boshqalar', 'uz', 0, $kitap$Uloqda (Abdulla Qodiriy)$kitap$, $kitap$I

Kecha dadamdan so‘rab qo‘yganim uchun bugun akam ham «kerak emas, borma» degan jekirishini qilmadi. Choyni naridan-beri ichib, otxonaga yugurdim.

Dadam bilan oyim:

— Oyog‘ing olti, qo‘ling yetti bo‘lib qoldiyov! — deb kulishib qoldilar.

Qashlog‘ichni oldim-da, qora qashqqamni yalang‘ochlab uyoq-buyog‘ini qashlab chiqdim. Jonivor tipir-tipir qiladi, bosh chayqaydi, yer tepinadi, dum silkitadi... Shuning bilan mening ko‘nglimga: «Xudo xohlasa kelasi yilga bir uloqlar chopayki, hamma meni: «Turg‘un chavandoz», deb atasin degan orzular tushadi.

Ulug‘ hayitdagi hayitlikka oldirgan mo‘g‘ul egarcha bilan g‘alaticha qilib toychamni egarladim. Tog‘amga yalinib-yalpog‘lanib oldirgan o‘rus yuganni artib-surtib soldim-da, o‘zim chetroqdan turib kam-ko‘stini kuzatdim:

— Quyushqoni ham o‘rnida, egar ham yaxshi qo‘ngan, qorinbog‘i ham jips, yugan ham to‘ralarnikidek! Lekin umuldirig‘ining yo‘qligi biroz ko‘nglimni g‘ash qildi. Anchagina o‘ylab turganimdan keyin, akamning yugan uchun asrab qo‘ygan qayishi esimga tushib, sekingina yerto‘ladan haligi qayishni olib chiqib, umuldiriq yasadim.

Endi toycham juda ham gijinglab, xuddi to‘ralarnikidek bo‘lib ketdi. Uyoq-buyog‘ini supurgandan keyin ustunga qantarib qo‘ydim. Endi qoldi: oq jujuncha kamzulimni, o‘rischa shimni, amirkon etikni, baxmal to‘ppini kiyish... Ana shundan keyin otga minsak chin to‘racha bo‘lamiz-da!

Oyimning bir qiziq odati bor: har qachon yangiroq kiyim kiymoqchi bo‘lsam, ko‘zini ola-kula qilib: «Qaqshag‘ir, kir qilasan, to‘y-po‘yga borganda kiyarsan!» — deb qarg‘ay boshlaydi. Ozgina «shayton yig‘isi» qilmaguningcha ish o‘nglanmaydi. Bu gal ham o‘shandog‘ yig‘idan qilib olganimdan keyin, kiyimlarimni kiyib, shohi qiyiqchamni belimga bog‘lab oldim. Oyimga bildirmasdan sekingina uyga kirib, dadamning kumush chopqon qamchisini ichimga tiqib, tashqariga chiqdim.

Xizmatchi go‘sht keltirib turgan ekan. Otxonadagi qora qashqani ko‘chaga chiqarib turishga buyurib, go‘shtni oyimga kirgizib berdim-da, tashqariga qarab chopdim.

Oyim orqamdan:

— Kiyimlaringni kir qilma, toyingni qattiq choptirma, uloqchilar orasiga kirib, biror hodisaga yo‘liqma, o‘rtoqlaring bilan bir chetda turib tomosha qil! — deb javrab qoldi.

Xizmatchidan otni olib mindim. To‘nimning etaklarini yig‘ishtirib, qashqachamning choviga bir-ikki qamchi bergan edim, jonivor shataloq otib ketdi. Xizmatchining: «Ha, barakalla! Chavandoz!» degan tovushini eshitib, qattiqroq qamchilab edim, jonivor qashqacham ko‘tarib ketayozdi.

II

Chuqur ariqdan toyimni sug‘orib chiqayotganimda bir io‘da uloqchi-chavandozlar uchrab qoldilar. Ularning baʼzilari akamning o‘rtoqlari edilar, men bilan so‘rashdilar. Ulardan biri akamning qayerdaligini so‘ragan edi, men ertalab uloqqa ketganligini aytdim.

— Bizning Mahkamboy uloqqa juda ham ishqiboz-da! — dedi haligi yigit.

— Yo‘l bo‘lsin, boyvachcha? — deb so‘radi mendan yana beri. Men uyalinqiradim:

— Uloqqa! — dedim.

— Barakalla, chavandoz! Barakalla, Turg‘un chavandoz! — deyishdi ular. Ayniqsa meni «chavandoz» deb atashlari juda ham kayfimni keltirib, ichimdan: «Otangga rahmat», — deb qo‘ydim.

Biz bir durkum otliq boramiz. Jonivor toycham boshqa otlardan qolishmaydi va goho ularning otlaridan o‘tib ham ketadi. Toycham o‘ta qolsa: Otingiz juda ham yo‘rg‘a ekan-da, boyvachcha», — deb menga piching otishadilar.

Ha kim har narsadan bahs qiladi, orada menga ham so‘z qotib qo‘yadilar. Men uyalaman. So‘z urinib yana Mahkam akam ustida to‘xtaldi:

Shu choqqacha ko‘p uloqchi ko‘rdim, lekin Mahkamdek uloqqa serzavqini ko‘rmadim! — dedi bittasi.

— Mahkam boyvachchaning ota-bobosi uloqchi bo‘iib kelgan-da! — dedi Sobir tegirmonchining o‘g‘li.

— Axir, o‘n ikki yashar ukasini ko‘rmaysizmi, shu yoshidan uloq chopmoqchi!

Bu so‘zdan mening aʼzoyi badanim jimirlashib ketdi va oz qoldiki kulib yuborsam.

— Dadam Mahkamning bobosining uloq chopshini gapiraversa kishi hayron qoladi, — dedi yana bir mo‘ylovi shopdek yigit, — yuz, ikki yuz chavandoz ichidan yoppa-yolg‘iz uloqni ajratib chiqar ekan-da!

— U vaqtning odamini uloqning piri desang-chi! — dedi Sobir tegirmonchining o‘g‘li.

— Oting yaxshi va bilagingda kuch serob bo‘lsa, sen ham uloqning piri bo‘lasan! — dedi yana biri.

Men bobomning maqtovini eshitib, kekkayib bormoqdaman... Shu paytda orqamizdan ot shatalog‘i eshitilib, qayrilib qaragan edik, oldiga bir ola echkini o‘ngargan, ko‘kragi ochiq, yaktakchan, saman otliq bir yigitni ko‘rdik. U bizga yetib to‘xtadi va hamma bilan ot ustida turib so‘rashdi.

— Bu hafta yordamlashasiz-da, karvon! — dedi kulimsirab To‘g‘on aka.

— Ha, bo‘lmasam-chi, sizdek og‘aynilarga ko‘maklashmasam bo‘ladimi! — dedi haligi yigit va to‘zumsizlandi: — Qani, ildamroq yuringlar!

Yigit bilan birgalashib ketdik. Biroz borgach, bizning otimizning oyog‘i bilan chavandoz yigitning sabri tugadi shekilli, otiga birdan shartillatib qamchi berdi va qushdek uchib ketdi. Biz, faqat uning: «Men tezroq boray», — degan so‘zini eshitib qoldik. Endi so‘z haligi chavandozning oti to‘g‘risida boshlandi.

— Valadning oti juda ham chopqir-da, — dedi To‘g‘on aka, — uloqchi bo‘Iganingga yarasha shundaqangi oting bo‘lsa!

— Xuddi bodirafrafdek uchadi! — dedi mo‘ylovi shopdek yigit.

Shu vaqt nima uchundir hamma birdan sharaqlab kulib yubordi. Kulgi sababiga tushunmasam-da, men ham ularga qo‘shilib kulishdim.

— Bodirafrafmi, bodisarsar? — deb so‘radi undan allakim.

III

Biz, akamga «Do‘mburovot» guzarida uchradik. Akamlar samovarchiga palov damlab qo‘yish uchun o‘zaro pul yig‘ib berishgandan keyin, biz yana yo‘lga tushdik.

Dalaning ko‘chasi qishdan boshqa vaqtda suv ko‘rmagani uchun ikki gaz keladigan bilq-bilq guppon tuproq, yigirma-o‘ttiz uloqchi birdaniga yo‘l bosib, qaysi otini choptirib, qaysi Io‘killatib boradi.

Ko‘chani to‘zon qoplagan, kishi kishini tanimaslik holga kelgan. Men bo‘lsam uyga qaytib borganimda: «Kiyimlaringni pes qilibsan!» — deb oyimning qarg‘ishidan qo‘rqib boraman.

Talaygina yo‘l bosgandan keyin uloq chopiladigan joyga yetdik. O‘zi, to‘rt tarafi ko‘z ilg‘amaytirg‘on darajada katta va sayhon bir yer ekan. Bu joyga juda ko‘p xalq yig‘ilgan, bundagi uloqchi otliqlar bilan tomoshachi yayovlarning had-hisobi yo‘q. Katta sadaqayrag‘ochning tagida ikkita bordondek samovarga o‘tin qalab qaynatadilar. Undan nariroqda bir-ikki kishi uch-to‘rt qop bodringni bir-birisiga tirab qo‘yib: «Mirza qiron bodiring! Kasir-kusir bodiring!» deb maqtashadilar.

Akamlar sadaning ostiga — samovarchining palosiga otdan qo‘ndilar. Kun qizig‘ida turish qiyin bo‘lgani uchun, men ham toycham bilan sadaqayrag‘ochning bir bag‘riga borib turdim. Tevarakdagi kishilar bir menga va bir toychamga qaraydilar. Men uyalib toychamning yolini tarayman. Tevaragimdagi kishilar orasida vag‘ir-vug‘ur gap, to‘zumsizlanib uloqning boshlanishini kutadilar. Birisi: «Bugun uloq qizimaydi», — desa, ikkinchisi: «Bekor aytibsan, bugun uloq juda ham qiziydi, chunki Salim bilan Murod chavandozlar kelar emish», — deydi. Yana biri: «Ha, ha! Agar Salim kelsa, uloq juda ham qizir ekan!» — desa, allakim: «Salimning oti qozoqi ot, qamchi ko‘tarmaydi, hayt desa bas!» — deydi. Tag‘in birov: «Ular uch kishi edi, ikki yildan beri biri ko‘rinmay qoldi, ana o‘shanisiga chavandoz bolasi bas kelolmas edi!» — desa, yana allakim: «o‘lma, o‘lma! Men ham shuni ko‘pdan beri ko‘rmayman, girdig‘umdan kelgan, yerdan bichib olgandek yigit-a?» «BaIli, balli! Otangga rahmat, xuddi o‘sha yigit, qancha so‘rog‘lasam hech kimdan daragini bilolmadim!»

Shu yigitning ustida anchagina janjal bo‘lib oldi, biri: «o‘lib ketgan», — desa, ikkinchisi: «Tirik!» — deb qichqiradi. Ularga yana birisi qarshi turib: «Ot bosgan, doktorxonada o‘lgan!» — deydi, so‘firoq bir odam: «Birovga yomon nafas qilmanglar!» — degan edi, allaqaysi kishi: «o‘lsa o‘lgandir, bunga nima janjal!» — deb qo‘ydi, tag‘in birov: «Bekor ham o‘ltiribmiz-da!» — deb kuldi. Yana: «Sirasi-sirasi!» Tag‘in shovqin-suron, yana: «Ha, ha!» Tag‘in: «Yo‘q, yo‘q»...

Bir kishining: «Ana uloq keldi!» deb yuborishi bilan hamma tip-tinch bo‘lib, uloqqa qarab qoldi. Yana bir ozdan keyin: «Ulog‘i yosh ekan! Yaxshi chavandozga uchurvoq ham bo‘lmaydi!» «Shunisi tuzuk, shunisi!» — deganjanjal boshlagan ham edi, maydonga ikki chavandozning ot o‘ynatib kirishi hammaning tovushini o‘chirib qo‘ydi va sekin-sekin: «Salim chavandoz!» «Murod chavandoz!» degan shivirlashishlar eshitilib qoldi.

— Qorasi Salimmi, cho‘tiri?

— Salimning bilagi kuchlikka o‘xshaydi! Chavandozlaming birisi ko‘k chovkar va ikkinchisi ola otga mingan bahaybat chapani yigitlar edilar. Bular kelgandan keyin xalq chidamsizlanib qoldi:

— Ana endi chin uloq ko‘rasan! — deyishadilar.

— Bukun qiyomat ulog‘i bo‘lar ekan! — deb boshlarini chayqatib qo‘yadilar.

— Murodning otini ko‘r, xuddi qanoti borga o‘xshaydi.

— Ko‘k chovkarni aytasanmi, to‘ruqnimi?

— Har ikkalasiga ot yetmaydi, ikkovi ham yaxshi zot!

— Qulog‘i chimirilgan ot chopqir bo‘iadi!

— Quloqda gap yo‘q, gap zotda! — Yo‘q, yo‘q! Serkishnovda, o‘zim sinab ko‘rdim!

— Qora ot chopqir bo‘ladi, deganlar, qorasi yaxshi, qorasi!

— Dadam rahmatlik ot olganda tuyog‘iga diqqat qilar edi, gap tuyoqda.

Bahslashadilar, har kim o‘z yonidagi bilan talashadi. Men ham shu to‘g‘rida o‘ylab, ularning aytgan nishonlarini qora qashqamdan qidirib topsam suyunib, topmasam kuyunib turaman.

Mahallamizdagi o‘rtoqlarimdan Nurxon, Haydar soqov, Shokir mishiqilar ham otlarini lo‘killatib kelib qoldilar. Biz to‘rtovimiz otlarimizni qator qo‘yib, uyoq-buyoqdan gaplashib turdik. Nurxon dadasidan ola yo‘rg‘ani so‘raganda qilgan bahonasini aytib kuladi. Haydar soqov saman otining yo‘lda Shokir mishiqining baytaliga qarab kishnaganini aytib, Shokirni masxara qiladi. Kulishamiz. Shokir bo‘lsa burnini torta-torta: «Uyalib ketdim, bundan so‘g‘un biya minmayman», — deb qizarib-bo‘zardi. Otimning umuldirig‘iga ularning havaslari kelib, bahosini so‘rashdilar, men: «o‘n besh tanga», — deb, kumush qamchini ham ko‘rsinlar uchun o‘ynagansimon egarning qoshiga «taq-taq» urib qo‘yaman. Ular: «Qani, qani, kumushmi?» — deb qamchinni qo‘limdan olib ko‘radilar. Men sekingina boshimni qimirlatib, o‘zimda allanima sezinaman. Ularning otlariga, o‘zimnikiga, kiyimlariga, kiyimimga qarab, o‘zimni ulardan allaqancha yuqorida ko‘raman. Haydar soqov tutila-tutila... «Kelinglar, bir choptiraylik», — dedi. Nurxon ko‘nmasa ham tortib olib ketishdi. Ulaming orqasidan Shokir ham baytalini yugurtirdi. Chidab turib bo‘lmas ekan, ular orqasidan toychamga bir qamchi berib yuborgan edim, jonivor ikki yamlab bir yutub, o‘n odimda ularni yo‘lda qoldirib ketdi. Anchagina uzoqlashganimdan so‘ng orqamdagilarga qaragan edim, hammaning ko‘zida men ekanman. Yana qattiqroq haydadim. Qirning bir chekkasiga borib otimni to‘xtatdim, talay vaqtdan keyin ular otlarini lo‘killatishib yonimga yetdilar. Bu yerda otlarimizning chopqirligi to‘g‘risida so‘zlashdik. Nurxon, otining chopmasligiga akasining issiq holda suv berganini sabab qilib ko‘rsatdi. Haydar soqov bo‘lsa Eson ko‘knorining o‘g‘lini so‘ka-so‘ka:

— Bozorga un uchun borayotganimda bexos tom boshidan guvala tashlab yubordi. Shundan beri qamchi bilan yuz ming ursang ham jonivor qulog‘ini chimirib, hurkib tura beradi! — dedi.

Mening qashqacham to‘g‘risida, Haydar aytadi: «Sening, — deydi, — otingga hech ot bolasi yetmaydi!» — deydi. Nurxon aytadi: «Otdan sening baxting bor ekan, lekin, — deydi, — yem-hashakni o‘zing ber, xizmatkorga ishonsang otingni buzib qo‘yadi, o‘rtoq, men senga bir aytib qo‘ydim», — deydi.

Shu yerda uzoqqina so‘zlashib turgandan keyin yana otni keyinga qarab qo‘ydik. Tag‘in ulardan o‘zib ketdim. Xalqqa yaqinlashgandan keyin «meni ham tanib qo‘ysinlar» deb qashqachamni ust-ustiga qamchilashim bormi, shamol-da, shamol... endi xalq bir o‘zimga va bir qora qashqamga tikila boshladi. Men bo‘lsam, «meni endi taniysizlar!» deb toyimning yolini qamchi sopi bilan tarab tura berdim.

IV

Tomoshachilar orasida yana ola-g‘ovur qo‘pti: «Ana, uloqning solig‘ini yig‘ayotibdilar!», «Uloq hozir boshlanadi!», «Murod chavandoz ham turdi!», «Salim qalpog‘ini kiydi!», «Ro‘zi qassob» uloqni bo‘g‘izlamoqchi, pichog‘ini qayrayapti!», «Boyvachchalar ham qo‘zg‘alishdilar!», «Salim choponini yechmoqchiga o‘xshaydi!», «Hay barkalla, shovvozlar!»

O‘rtoqlarim bilan men ham uloqning tezroq boshlanishini kutmoqdamiz. Chavandozlarning qaysisi to‘nini yechmoqda, baʼzisi otining ayilini tortmoqda va qaysi birovlar uloqning solig‘ini bermoqda edilar. Akam ham shohi sallasi bilan beqasam to‘nini menga berib, o‘zi o‘rtaga ot o‘ynatib ketdi.

Uloqchilar birin-sirin o‘rtaga g‘uj bo‘la boshlagan bo‘lsalar ham, hanuz uloq o‘rtaga kirmagan edi. Hamma tomoshachilar sabrsizlanib: «Shu tobgacha tuya bo‘g‘izlasa ham bo‘lar edi, ulog‘i yaxlab qoldimi?» — deyishadilar.

Oradan talay vaqt o‘tgandan keyin, bo‘g‘izlangan ulog‘ini oldiga o‘ngarib Orif sarkor va uning orqasidan boyagi mashhur chavandozlar qalpoqni chakkaga qiya qo‘yib, egarga qiyshiq o‘ltirib o‘rtaga kirdilar. Tomoshachilar uloqni ko‘rganlari on: «Xoh, jonivor, bormisan! deyishdilar.

Oradan allakim: «Uloqning qoni yaxshi yuvildimi?» — deb so‘ragan edi, Orif sarkor: — Xotirjam! — dedi va uloqni shalq etib yerga tashladi, so‘ngra xalqqa yaqinroq kelib: «0g‘aynilar! Bola-chaqalarni chetga chiqaringlar, ot oyog‘ida qolgudek bo‘lmasin, o‘zlaring ham ehtiyotroq joyda turinglar, hayvon bilan bo‘lgan ish qiyin!» — deb aytdi.

Orif sarkor xalqdan fotiha olib, otini yugurtirib to‘daga ketdi. Tomoshachilar to‘dadagi o‘z yaqinlariga: «Bukun g‘ayratlaringni ko‘ramiz-da!» — deb baqirishdilar.

Uloq boshlandi...

Birisi oladi, ikkinchisi tortadi. Ikkinchisining yoniga uchinchisi va to‘rtinchisi qo‘shilib, birdan sakkiz tomonga tortqilashadilar, oraga chetdagi uloqchilar ham siqilishib kirib, yana uloqni buydalashadilar. Juda qiziq... har kim uloqni o‘z taqimiga bosish harakatida, lekin uloqning dumidan, oyog‘idan, yolidan tortuvchilar juda ham ko‘p. To‘dadan olib chiqish juda qiyin. Baʼzan uloqni to‘dadan olib chiquvchi ham ko‘rinib qoladi, biroq uning ketidan uloqchilar chug‘ur-chuqdek yopirilishib o‘n-o‘n besh qadamda tutib oladilar. Yana tortish boshlanadi.

Bu yoqdagi tomoshachilar: «Taqimga bos, taqimga!», «Otning boshini qo‘y, choviga qamchini shig‘ab ber!», «Bo‘sh kelma, mahkam tut!», «Yuganini bo‘shat, qamchingni tishlab ol, yoningga alahsima!», «01ding, olding!», «Berma, chapga burul, chapga!», «Tut, qo‘yma!», «Voy to‘ymagur, berib yubording-a, o‘z ko‘nglingda sen ham uloqchisan-da!», «Oting harom qotsin, otmi, eshakmi — bu harom o‘lguring?»... deb har xil tovushda baqirishadilar. Uloq yerga tushib ketib qolsa, tomoshabinlardan baʼzisi yugurib borib yerdan uloqni azod ko‘tarib oladi, ukasimi, oshnasimi — ishqilib birorta yaqin kishisiga tutqizmoqchi bo‘ladi. Lekin boshqa chavandozlar uloqni undan olmoqchi bo‘lib ustiga duv yig‘iladilar, u bermaslikka tirishadi, boshqalar o‘rtaga sanjob qilib siqadilar. Bechora anchadan keyin oqsoqlanib yoki qo‘lini silab o‘rtadan arang chiqib ketadi. Otasi bolasini, akasi ukasini tanimaydi, chang-to‘zon, terlangan, pishilgan, har kim uloqni taqimiga bosish qayg‘usida. Bosh yorilib, ko‘z chiqqan bilan, otdan yiqilib qo‘li singan bilan parvoyi-falak... Ishqilib, uloqni taqimga bosilsa bo‘ldi... Taqimga bosish o‘zi juda ham nashʼalik-da!

Lekin taqimga bosish har kimga ham muyassar bo‘lavermaydi, taqimga ko‘proq bosuvchilar boyagi chavandozlar; azoblanib, o‘layozib bo‘lsa ham uloqni taqimga bosgach, otga qamchi berib ellik-oltmish odim nariga qochib boradilar-da, yana orqadagilar tarafidan o‘ralib olinadilar. Yana tortish.

Uloq boshlanganidan biror soat vaqt o‘tgan edi. Birdan uloqchilar suv quygandek tinchib, tortish o‘rnida to‘planishib qoldilar. Biz, otliq-yayov tomoshabinlar ham hammamiz o‘rtaga yugurishdik. Men keyinroq borganim uchun otliq-yayov xalq o‘rtani sirib olgan edi. Men chekkada qoldim. Har qancha urinsam ham o‘rtaga kirishning epi bo‘lmaganidan keyin odamlarning og‘ziga qarab turdim. Lekin uloqchilar orasidagi hodisa hammaga ham nomaʼlum edi. Har kimning yuzida taajjub va bir-birisidan: «Nima gap?» — deb so‘rashar edi.

Bir necha daqiqadan keyin: «Qimirlatmang, qimirlatmang!» — degan tovush eshitilib, xalq yana taajjubga tushdi.

— Nari bo‘linglar, hovv! — deb o‘rtadan birov baqirdi. Xalq bir chetlik bo‘lib, yo‘l ochdi.

— Nima gap, nima gap?

— Hech narsa emas... Esonboyni ot bosipti!

— Qo‘rqinchli emasmi?

— Yo‘q, sag‘al.

Kishilar bir-biriga qarab: «Falokat-falokat», — deyishdilar. Nari tur-beri tur qilib, besh-olti kishi otga bosiriq bo‘lganni o‘rtadan olib chiqdilar. Kishilarning ko‘magi ostida keltirib, sadaning ostiga yotqizdilar.

Darrov bir kishi aravaga yuborildi, bittasi o‘ziga kelarmikan, deb o‘lgudek bo‘lib yotgan Esonboyning yuziga suv sepib ko‘rgan edi, qimir etmadi.

— Besh-olti otning tagida qoldi-da, bechora!

— o‘nta otning tagida qolsa ham hech gap emas-ku, biroq qaltisroq joyidan bosganga o‘xshaydi...

— Umri boqi bo‘lsa hech gap emas.

«Bechora bulturgi hayitda menga yarim so‘m hayitlik bergan edi. Ilohi yaxshi bo‘lsin», deb ko‘nglimdan o‘tkazdim. Arava keldi. Esonboy akani aravaga yotqizdilar. Akam uch-to‘rtta o‘rtoqlari bilan arava yonida Esonboyni kuzatib shaharga jo‘nab ketdi.

— Sho‘r paxta qilsin, kepak qizdirib bossin, — deb xalq chuvurlashib qoldi.

Ular jo‘nagandan keyin uloq yana boshlanib ketdi. Men uloq tugaguncha tomosha qilib turdim. Lekin yaxshiki endi hech kimni ot bosmadi.

Kecha meni ot qoqqan ekan, o‘rnimga kirishim bilan tirrakdek qotib uxlabman. Ertalab oyim: «Tur, tur tezroq, dadang kelsa nah o‘ldiradi!» — deb ustimdan ko‘rpamni tortib tishladi. Men uyquli ko‘zim bilan: «Dadam bozor ketmadimi?» — deb so‘ragan edim, oyim:

— Esonboyning janozasida! — deb javob berdi.

Mening uyqum o‘chdi.$kitap$, 920) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uloqda-va-boshqalar', 'uz', 1, $kitap$Baxtsiz kuyov (Abdulla Qodiriy)$kitap$, $kitap$Teyotr risolasi

Turkiston maishatidin olingan to‘rt pardalik fojiʼa

O‘YNOVCHILAR:
Solih — 25 yashar, kuyov bo‘ladurg‘an yigit.
Abdurahim — 45 yashar, Solihning amakisi.
Fayziboy — 50 yashar, Solihning qaynotasi.
Domla-imom — 50 yashar.
Ellikboshi — 35 yashar, yangi fikr.
Boy — 45 yashar, Solihga pul beruchi, ijaraxo‘r.
Rahima — 16 yashar, Solih oladurg‘an qiz.
Pristuf va mirshab

BIRINCHI PARDA

Mehmonxona, o‘ngda kiradurgan eshik, so‘lda bir teraza, qozuqlarda chopon, salla, belbog‘ va shunga o‘xshash nimarsalar, mehmonxonaning ostiga namat solingan, Solih kichikroq ko‘rpacha ustida oldiga dasturxonda non, bir choynak choy qo‘yub, nondan yeb, choydan ichib o‘lturar, bir ozdan so‘ng Abdurahim kirar.
ABDURAHIM — (kirar yo‘talub)
SOLIH — (Abdurahimga qarab, sakrab o‘rnidan turub) Assalomu alaykum, keling, amaki (Abdurahimni muloqotiga uch-to‘rt qadam yurar).
ABDURAHIM — Vaaleykum assalom (qo‘l olishub, esonmi, omonmi so‘zlari bilan hol-ahvol so‘rashurlar).
SOLIH — Qani, amaki, ko‘rpachag‘a o‘lturing! (qo‘li bilan iiyurat qilur).
ABDURAHIM — Xo‘b, xo‘b, choying ham bor ekanmi? O‘zing ham o‘ltur (o‘lturarlar), omin, Alloh ishingg‘a rivoj bersun, Allohu akbar (fotiha o‘qurlar).
SOLIH—Xush kelubsiz, amaki nechuk xudo yarlaqadi, kelin oyim, ukalarim, eson-omon yurubdilarmi? Qani, nong‘a marhamat qiling (choy quyar).
ABDURAHIM — Xushvaqt bo‘l, Xudog‘a shukr, hammalari salomat, yangang senga ko‘b salom deb yubordi, bu kun seni to‘g‘ringg‘a bir gap chiqib qoldi. Senga maʼlum qilay. yana o‘zingni ko‘b vaqtdan buyon ko‘rganim yo‘q edi, ko‘rib ham kelay, deb keldum (non tanovul qilur).
SOLIH — (choy berub) Juda yaxshi, men ham sizni sog‘ingan edim.
ABDURAHIM — (piyola qo‘lida) Uyingg‘a borub kelsang bo‘lmaydimi? Necha zarur gaplar bo‘ladir, borasan deb ko‘z tutaman, bormaysan, har kuni bormasang ham besh-olti kunda bir borub tursang, ishing qoladurmi?
SOLIH — Aytkaningizdek necha bora bu kun borayin deb o‘ylayman, o‘zingizg‘a maʼlum, birovning xizmatkori bo‘lgandan keyin qiyin bo‘lur ekan, boraman degan kunim xo‘jayin ish buyurub qo‘yadir, borolmay qolaman. Kecha-kechasi, hovlig‘a borub yotib kelsam bo‘ladur-ku, hovlida yolg‘uz o‘zim yotkani zerikaman, yana orasi uzoq yo‘l, bul yerda birga ishlaydurg‘an og‘a-inilar bor, har kechasi birga gaplashib yotib, birov-birovimizg‘a o‘rganishib qolganmiz, ulardan ajragim ham kelmaydur.
ABDURAHIM — Xayr, undoq bo‘lsa, sendan so‘raydurgan gapim bor, agar xo‘b desang aytaman (piyolani bo‘shatub, Solihga berub). Menga choy berma, uyda juda ko‘b ichib keldum.
SOLIH — Xayr, qani nima gap ekan, so‘ylang eshitay?
ABDURAHIM — So‘zim shulki, ota-onangning o‘lganlarig‘a to‘rt yil bo‘lub qoldi, shundan buyon shu xo‘jayiningda xizmatda yurubsan, qancha oqcha yig‘ding?
SOLIH — Oqcha yig‘olganim yo‘q, topkan pulim o‘z harajatimga ketub turibdur.
ABDURAHIM — Solih bolam, aytaber, o‘ylamaki amakim mendan so‘rab olur deb, oqchang o‘zingg‘a buyursin, ko‘rqma!
SOLIH — (Erga qarab, ozroq o‘ylab) Uch yuz so‘mg‘a yaqin oqcha yig‘dim.
ABDU RAHIM — Balli-balli, barakalla o‘g‘lum, shul zamonda xo‘b yig‘ibsan-da (bir oz so‘zdan to‘xtab). Men seni sirtingdan necha vaqtdan buyon, otangning oshnasi Fayziboy bilan qizini senga olub bermakchi bo‘lub so‘ylashub yurar edim. Bugun erta bilan mening uyimg‘a Fayziboy kelib, agar Solihga qizimni olub beradurgan bo‘lsangiz, vaqtliroq harakat qiling, bo‘lmasa bir boshqa sovchi kelub turubdir, qizimni Solihga olub bermasangizlar, kelub turgan sovchig‘a quda bo‘lub qolsam ham ehtimol, dedi. Men unga bo‘lsa, Solihdan so‘rab, kechqurun javob beray, deb munda keldim, men sendan qancha oqchang bor, deb so‘raganimning sababi shul edi, mana, alhamdulilloh muncha oqchag‘a molik bo‘lubsan. Uylanib, uyingda ota-onangning chiroqlarini yoqsang, alarni arvohlari mendan ham ko‘broq sendan xushnud bo‘lur edi, yana o‘zing hovlida yolg‘uz yotolmayman deysan, xotun olgandan so‘ng zerikmay, hovlida yotadurgan bo‘lasan. Fayziboyni o‘zing yaxshi bilasan, dasturxonlik, obro‘lik, ham qizig‘a ko‘b mol qiladurg‘an odamdur. Endi menga, xo‘b, bo‘ladi, deb javob bersang, ertaga mahalladan ellikboshi va domla-imomni olub, Fayziboynikig‘a borub, fotiha ham, olug‘-solug‘larni gaplashib, birato‘lasiga to‘y bo‘ladurg‘an qilub kelaman, qani, nima javob berasan.
SOLIH — (Erga qarab, sukut qilur).
ABDURAHIM — Uyalma, bu so‘zim shariʼatda bor gap.
SOLIH — (Abdurahimga qarab) Yo‘q, amaki, uyalganim yo‘q, hozirda xotin olaman, degan o‘y ko‘kragimda yo‘q, hozir vaqti emas.
ABDURAHIM — Nega undoq deysan, xotun olmoq farz va sunnat emasmi, xotun olmoqni vaqti-bevaqti bo‘ladurmi? Har kimg‘a vaqti bo‘lmasa ham sendek yigitg‘a zarurdur, xususan senga ham farz, ham qarzdir. Chunki uyingda hech kiming yo‘q, yana ikki-uch yil yursang, uyingni tom-devorini shikast-rextlarig‘a qaramasang, vayron bo‘lmog‘i muqarrardir. Uylangan vaqtingda uylaringg‘a qarab turarsan, mundan ham foydang bor.
SOLIH — Xo‘b, tuzuk, so‘zingiz to‘g‘ri. Bu so‘zlaringizg‘a juda ishonaman, lekin zamonamizda yomon bidʼat, isroflar taraqqiy topkan, uncha-muncha oqchag‘a bu vaqtda uylanmak qiyin, meni oqcham boyagi aytkanim. Sizg‘a xo‘b, xotun olaman, uylanaman desam, Fayziboy mendan zamonag‘a muvofiq oqcha olsa, ul vaqtda men qarzdor-abgor bo‘lub qolsam, ish qanday bo‘lur, hozir avf etasiz, amaki?
ABDURAHIM — Voy, qo‘rqoq ekansan-ku, hozirgi zamonda qaysi bir yigit qarzdor bo‘lmay uylanyapti, ozroq qarzdor bo‘lsang, boshing omon bo‘lsa, sahalda qarzingni uzub qo‘yasan, yana Fayziboy ko‘b katta to‘y qilmayman, deydur, zamonani to‘yidek sendan ko‘b oqcha ketmasa kerak, bu senga xo‘b qulaydur, xo‘b deyaver.
SOLIH — (oz o‘ylab turub) Xayr, qarzdor bo‘lub qolamanda, o‘zingiz bilasiz amaki, sazangiz o‘lmasun? Otam o‘rnig‘a otamsiz, nima qilsangiz ixtiyor o‘zingizda.
ABDURAHIM — Ana endi o‘zingg‘a kelding, barakalla, balli, men bukun Fayziboyg‘a xabar beraman, ertaga ellikboshi, domlaimom bilan fotihag‘a ham olug‘-solug‘ga kelamiz deb. U l ham mahallasini kattalarig‘a xabar berub, taraddud qilib turar, Allohu akbar (o‘rnidan turub). Menga javob, vaqtlikroq Fayziboyg‘a xabar bermasam bo‘lmaydur.
SOLIH — (o‘rnidan turub) Ketasizmi amaki?
ABDURAHIM — Shundoq, endi omon bo‘l, mendan xo‘jayiningg‘a salom degin, xayr (chiqib ketar).
SOLIH — (bir-ikki qadam yurub) Xayr, bo‘lmasa mendan uydagilarg‘a salom ayting (xomushlik bilan o‘rniga kelub o‘lturar, xalqga qarab). Qanday gap bo‘ldi, shul zamonda kambag‘al kishini to‘yig‘a bir yarim ming so‘m ketub turgan ish, boshimda otam-onam yo‘qki, meni g‘amimni yesalar va men uchun harakat qilsalar. Oh yaratkan xudoyim, o‘zing ishimni to‘g‘rilamasang, men yetim bandangning kori og‘irdur (deb ko‘z yoshi qilub cho‘ntagidan dastro‘ymolini olub, ko‘zini artar).

Parda tushar

IKKINCHI PARDA

Fayziboyning mehmonxonasi, so‘lda kiradurgan eshik, o‘ngda ikki daricha, mehmonxona ostiga namat, sahnani uch tarafida rasmiy ko‘rpacha, bir qozuqda qo‘l sochuq, bir tokchada bir padnus non, yana bir padnusda tarelkalarda shirinlik mevalar, ustiga dasturxon yopilgan, yana bir tokchada to‘rt dona to‘n to‘yda beriladurgan, bir ozdan so‘ng mahallasining domla-imomi bilan Fayziboy kirar.
DOMLA-IMOM — Ha-ha, ish katta-ku, nima gap, men ham aytdim, bir gap bor-ku, Fayziboynikida, deb (tokchadagi to‘nlarga qarab), to‘y bo‘ladurg‘ang‘a o‘xshaydi, tokchada to‘nlar.
FAYZIBOY — Qani yuqorig‘a o‘lturing, taqsir, gaplashurmiz (to‘rga o‘lturarlar).
DOMLA-IMOM — Omin, Alloh ziyoda qilsun, Allohu akbar (fotiha o‘qurlar). Qani, gapiring?
FAYZIBOY — Ojizag‘a Abdurahimboy ellikboshi bilan fotihag‘a kelmakchi. yana olug‘-solug‘ qilinsa ham ixtimol, shu sababdan sizni chaqirub keldimki, yurt ko‘rgansiz, yurtdagi olug‘-solug‘larg‘a tushunub qolgansiz, meni tarafimdan gaplashsangiz deb.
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
ELLIKBOSHI — So‘zim shulki, sovchigarchilik olug‘-solug‘i so‘ylashilmasa, chunki kuyov bo‘lmish yigit o‘zingizg‘a maʼlum, yetim, ham kambag‘al. Yana olug‘-solug‘ shariʼatda yo‘q gap. Olug‘-solug‘ qilinsa, kuyovdan ko‘b oqcha olinsa, qarzdor bo‘lub qolsa, yaxshi emas, deyman. Keraklik narsalarg‘a ozroqqina oqcha olub, nikohlab bersangiz, shariʼatdagi ish bo‘lur edi.
FAYZIBOY — Olug‘-solug‘ bo‘lmasa to‘y-to‘y bo‘ladimi? Mening ham boshimda bir qizim bor, orzu-havaslik dunyo, yaxshilab orzu-havas qilsam, degan niyatimda bor. (Domlaga qarab) Taqsir, bu kishining so‘zlari durustmi?
DOMLA-IMOM — Bu kishining aytkanlaridek qilsangiz xalqqa kulgi bo‘lasiz. Olug‘-solug‘ qilinmasa bo‘lmaydur. (Ellikboshiga qarab) Olug‘-solug‘ yurtning rasmi, buni qilmang demoqingiz ayb gap!
ELLIKBOSHI — Men shariʼati mustafo bo‘yincha ish tutilsa deb edim, gunoh o‘tkan bo‘lsa, afv etasizlar. Olug‘-solug‘ so‘ylashilsa, so‘ylashilsin. (Abdurahimga) Abdurahim aka, siz nima deysiz?
ABDURAHIM —O‘zlaringizdan gap qoladimi? Solihg‘a juda ham og‘ir bo‘ladurg‘an bo‘lmasun.
FAYZIBOY — (domlaga) Taqsir, qani, olug‘-solug‘ni yurtda xo‘b ko‘rgansiz, ham eshitgansiz, so‘ylang?
DOMLA-IMOM — Bo‘lmasa sovchigarchilik birla katta to‘yni bir qilub so‘ylaymizda, chunki yengilroq bo‘ladur.
FAYZIBOY — Yo‘q, boshqa-boshqa so‘ylansun.
DOMLA-IMOM — Hammasini bir qilaveramiz, osonroq bo‘ladur. (Abdurahim va ellikboshiga qarab) Men so‘ylay, sizlar yaxshilab tinglab turinglar, har ikki to‘yda besh yuz so‘m pul, o‘n besh qo‘y, bir ot, to‘rt botmon bug‘doy, to‘rt botmon brinch, kajavada mayiz, turshak, o‘n yashuk har xil qand va shirinlik, yigirma quyum holva, uch ming dona katta non, qozonda nisholda, qizlarig‘a o‘n bosh-oyoq kiyim, kimxob, duxoba, shohi, atlas, movut, chidagan, chit va boshqalar; har biridan ko‘ylak, kamzul va mazkurlarg‘a loyiq qimmatbaho ro‘mollar, yana uch dona paranji shohi, duxoba, adras, uch dona kavush-masxi, qavm-qarindoshlarig‘a, o‘zlarig‘a, zaifalarig‘a bosh-oyoq kiyim.
ELLIKBOSHI — Yo‘q, domla, juda oshirub gapurdingiz, yigitning holi o‘zingizg‘a maʼlum, jabr bo‘ladurgan bo‘lmasun.
FAYZIBOY — (domlaga qarab) Juda kam aytdingiz, men munga rozi emasman. Yurt urfi qayda, ha, ha, yana necha narsalarni qoldurdingiz. (Ellikboshiga) Yana sizning oshirub yubordingiz, degan so‘zingizg‘a hayronman.
DOMLA-IMOM — (Elshkboishga) O‘zingizning xabaringiz bor, Ahmadboy o‘g‘ullarig‘a qanday to‘y qilub, xotun olub berdilar. Bu ul odamning to‘yini uchqunidek ham emasku!!!
ELLIKBOSHI —Undoq isrofchi boylarni qo‘yabersangizchi, taqsir, hollari o‘zingizg‘a maʼlum, har kimdan qarzdor bo‘lub turub, qo‘llaridagi birovning oqchasini to‘y tomoshag‘a isrof qilib, puldorni pulini topib berolmay, sinib, mulk-ashyodan ajralub yotkanlarini ko‘rmadingizmi? Ularning to‘yshi to‘y demang, oxiri aza-ku, taqsir.
ABDURAHIM — (Fayziboyga) Kamayturing. Solihni bilasiz, hech nimasi yo‘q, yetim, mundaqanggi oshuqcha olaman demang!
FAYZIBOY — Hali men munga ko‘nmayman, domla juda kam aytub qo‘ydilar.
DOMLA-IMOM — (Fayziboyga) Mayli, kam bo‘lsa ham, chunki kuyovingiz yetim yigit, shuning uchun ortuqcha aytmadum, (Abdurahimga) Sizlardan bu pul va boshqa narsalarni olgani bilan o‘zig‘a sarf qiladur, hamyong‘a soladur, deb o‘ylamang?
FAYZIBOY — Men sizlarg‘a nom-banom tushunduray, so‘ragan g‘allalar to‘yni olishg‘a, ham nonig‘a ketadur. Qo‘y va otlar so‘yilub, yog‘-go‘shti oshga ketadur, buning ichida charlar, yuz ko‘rsatarlari ham bor. Pulg‘a mis asbob, ikki dona palak, ikki dona gulko‘rpa, sakkiz dona dorpo‘sh, qizimg‘a bo‘yuntumor, qo‘ltuqtumor, tillaqosh ziraklar, mundan boshqa mayda-chuyda narsalar bilan tamomlanadur. Nonlar bo‘lsa, to‘yg‘a kelganlarg‘a tarqatiladur, holva, boshqa narsalar ham. Endi tushundingizlarmi, menga mundan nima qoladur.
ELLIKBOSHI — Men sizdan so‘rayin, mis asboblar keraklik narsalar, munga ko‘b ketkandan bir yuz so‘m ketadur, palak, gul-ko‘rpa, dorpo‘sh, bo‘yuntumor, qo‘ltuqtumor, tillaqoshlardan nima foyda chiqadur, ular nimaga kerak?
FAYZIBOY — Palak, gulko‘rpa, dorpo‘shlar to‘yda uyni ziynati, tumor, tillaqoshlarni qizimiz taqadur.
ELLIKBOSHI — Uyg‘a bulardan boshqa ziynat qurib qolibdurmu? Qizingizg‘a shang‘ir-shung‘ir qilub tuya misollik tumor taqqandan nima foyda, men bularning hammasini bilaman, besh-olti kundin so‘ng sanduqda yotadur, alarni sanduq huzurini ko‘radur, tiying‘a arzimaydurg‘an narsalarga kuyov bechoradin ko‘b oqcha olub ko‘chadagilarg‘a osh, non berub isrof qilsangiz, yana keragi yo‘q, palak-xalak, tumor-pumorlarg‘a pul isrof qilsangiz, kuyovingiz bechora qarzdor bo‘lub qolsa, g‘am-anduhini qizingiz birga tortadur, shariʼatg‘a muvofiq to‘y qilsangiz, kuyovingiz beqarz bo‘lsa, qizingiz bahuzur, beg‘am umrguzaronlik qiladi.
FAYZIBOY — Hali ham men, patirushatar, sovchigarchilik so‘raganim yo‘q, mundan ortuq shariʼatdagi to‘y qandoq bo‘ladi?
ELLIKBOSHI — Shariʼati mustafoda shundoqki, kuyov tarafidin qizg‘a mahr taʼinlamoq, so‘ngra bir kosa suv bilan nikohlamoq. Muhammad alayhissalom yigitdan pul olg‘il, palak, gulko‘rpa, dorpo‘sh, tumor, qo‘ltuqgumor qilg‘il, yigit qarzdor bo‘lub qolsa ham mayli, deydilarmu? Hozirda biz turkistonliklardin boshqa jumla musulmonlar, xususan Makka, Madina, Istambullilar yuqoridagi aytkanimdek qilib qizni erga beradurlar, kuyovdan oqcha so‘ramoqni nomusulmonlik deb biladurlar va bizlardek isrof qilmaydilar. (Domlaga qarab) Taqsir, siz ham tolibi ulumsiz, Xudo va rasulimizning buyruqlari shundoq emasmi? Va bu kishining so‘raganlari shariʼatdan tashqari emasmi?
DOMLA-IMOM — Har joyni musulmonlarining bir rasmi bo‘ladi, bizlarg‘a ham shundoq qilmoq rasmdur.
ELLIKBOSHI — Har joyning musulmonlarini emas. Boshqa viloyat musulmonlari shariʼatka muvofiq rasm bilan qiladurlar. Ammo bizlar shariʼatka teskari johiliyat zamonidan qolgan bidʼat ila qilamiz.
FAYZIBOY — Agarda bizlar shariʼatka muvofiq qizimizni erga bersak, xalq bizni ayb qilub kuladilar, munga nima deysiz, bizni xalqg‘a kulgi bo‘lganimiz yaxshimi?
ELLIKBOSHI — Xalq shariʼatni masxara qiladilarmi? Siz meni aytkanimni qilabering, xalq sizdan kulsa, shariʼat buyrug‘ini qildim desangiz, hech kim nima deyolmaydur, agar ayb qilsa, gunohkor bo‘ladur.
FAYZIBOY — Mundoq so‘zni uzub, ulaydurgan ekansiz, juda meni garang qildingiz, endi bo‘ldi, bo‘ldi. Domla-imomning aytkanlarini bersalaringiz mana, bo‘lmasa o‘zlaringiz bilasiz, men yurtning rasmini tashlab, qizimni erga berolmayman, endi gapni ko‘b cho‘zmang, ming gapurganingizda zarracha menga taʼsir qilmaydur.
ELLIKBOSHI — Xayr, xayr, mendan o‘tkan bo‘lsa afv etursiz, men sizg‘a kuyovingizga qarindosh emasman, shunchaki, shundoq bidʼatlar bo‘lmasa edi, deb so‘zni uzaytirdim. Jabr qilsangiz kuyovingizg‘a qilursiz, gunohi bo‘yningizg‘a, menga nima foyda, nima zarar (erga qarab sukut qilur).
DOMLA-IMOM — (Abdurahimga qarab) Siz xo‘b deyabering, bundaqangi yahman deb o‘lturmang, to‘yg‘a ketkan oqchani Xudo o‘zi yetkuzadur, qarzdor bo‘lsa bo‘lar. Qarz uzilar, xotun yonga qolar, degan so‘z bor. Ellikboshi qayog‘dagi bo‘lmagan so‘zlarni gapurib, sizni sustlanturib qo‘ydilar, ul kishining so‘zini qo‘yabering.
ABDURAHIM — Xayr, bo‘lmasa bilganlaringizni qilinglar.
DOMLA-IMOM — Qo‘linglarni ko‘taringlar! (Hammalari fotihaga ochurlar, domla ichida uzoq duo qilur) Omin, Allohu akbar, barakallo! (Abdurahim va Fayziboyga qarab) Endi muborak bo‘lsun!
ABDURAHIM va FAYZIBOY — Qulluq, qulluq.
FAYZIBOY — (Abdurahimga qarab) To‘yni ushbu taʼyin bo‘lgandan kam yuborsangiz, hech ko‘nmayman, so‘ylashkanni batamom yuborursiz!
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

'Parda tushar

UCHUNCHI PARDA

Solihning uyi, so‘ldan kiradurgan eshik yonida daricha, sahna ostiga oq, eski namat solingan, to‘rdauzun, eski ko‘rpacha solugluq, tokchalarda niyola, eski choynak, qoraqumg‘on va boshqalar, parda ko‘tarilgan vaqtda Solih sahnani supurub yurar.
ABDURAHIM — (kirar) Ey bolam, shundamuding, seni xo‘jayiningnikida deb borgan edim. Yo‘q ekansan, juda ovora bo‘lub qaytdim, uyingg‘a kelgan ekansan, men keldim deb, menga xabar bersang bo‘lmasmudi, men ovora bo‘lub xo‘jayiningnikig‘a bormas edim (to‘rga chiqib ko‘rpachaga o‘lturar).
SOLIH — (Supurgusin bir chekkaga tashlab) Keling amaki, uydan bir xabar olay, deb bu kun shunda kelgan edim, sizg‘a xabar bermaganimning vajhi uyingizda bormusiz, yo‘qmusiz deb o‘yladim. (Abdurahimning yoniga o‘lturar).
ABDURAHIM — Yaxshi kelubsan, meni senga biroz gaplarim bor edi, juda terlab-pishib ketdum (boshidan sallasini olub, yoniga qo‘yub, dastro‘ymoli bilan o‘zini biroz yelipur).
SOLIH — Amaki, choy-non olub kelaymu?
ABDURAHIM — Yo‘q, choy-nonning vaqti bor. Kecha seni javobing bilan mahalladan Mulla Karim ellikboshini olub Fayziboynikig‘a fotiha, ham olug‘-solug‘ga borduk, bilmayman nima balo bo‘ddi, Fayziboy qadimg‘i vaʼdalaridan qaytdimu? Yurtdagi rasmni olaman, deb kichkina to‘yg‘a ko‘nmadi. Ellikboshi bechora shariʼatdan undoq-mundoq deb ko‘b gapurgan edi, bechorani ko‘b beobro‘ qildi, Fayziboyning mahallasining domla-imomi yomon odam ekan, yurt urfi tark bo‘lmasun deb, Fayziboyni quturtirdi, men noiloj bo‘lub, oshiq bo‘lsa ham xo‘b bo‘ladi, deb ko‘nub, chopon kiyib keldum, uyda cho‘tlab boqsam, to‘yg‘a taxminan bir ming besh yuz so‘m ketar ekan.
SOLIH — Bundaqangi og‘ir narsalar so‘ragan bo‘lsa, bo‘lmaydi, deb quda bo‘lmay kelganingiz yaxshi edi, qancha oqcha va qanchadan g‘alla olar emish?
ABDURAHIM — Besh yuz so‘m pul, to‘rt botmondan g‘alla, shunga o‘xshash mayda-chuydalar.
SOLIH — (ko‘zlari olayib) Voy bayov, bu qandaqangi gap, mayda-chuydasini o‘zig‘a ham yetti-sakkiz yuz so‘m ketadur, meni o‘zingiz bilasiz, undoq oqcha va g‘allalar berub xotun olmoqg‘a quvvatim yetmaydur. Qarzdor bo‘lmog‘im oniq ko‘runub turgan ish, hali ham buncha narsa berub xotun ololmaydur, deb javobini bering.
ABDURAHIM — Endi bo‘lar ish bo‘ldi. Besh-olti yuz so‘m qarzdor bo‘lsang-bo‘lubsan, quvvatim yetmaydur, demoq yigit kishig‘a ayb gap, endi tishingni-tishingg‘a qo‘y, undaqangi gapingni qilma!
SOLIH — Yo‘q, javobini bering, hozir qarzdor bo‘lub xotun olmayman. Qarzdor bo‘lsam qarzimni kim beradur (yuzini teskari qilur).
ABDURAHIM — Ey, ahmoq ekansan-ku, yaramas gaplarni gapurma. Fotiha Xudoning muhri, debdurlar, fotixadan qaytsang kishini fotiha uradur, «Keyingi pushmon jonga dushman» degandek, bir kasalg‘a yo‘luqub, keyin pushaymon bo‘lub yurma. Yana mening feʼlimni aynatma (zarda va achchiqlar bilan gapurar). Qarzdor bo‘lsang bir gap bo‘lub ketar, o‘rtada turganni uyalturub qo‘yadurgan ish qilma.
SOLIH — Xayr, men ko‘ndum, endi kimdan qarz so‘rayman, men hech kimni tanimasam!
ABDURAHIM — Sen munga tashvish qilma, men kecha Qosimboy bilan so‘ylashkan edim, senga oqcha qarz bermoqchi edi. Men Qosimboyning oldig‘a borub, munda olub kelurman. Qancha ijara olaman desa, xo‘b deyaber (Sallasini kiyib, o‘rnidan turub, chiqib ketar).
SOLIH — (Abdurahimning ketidan gapurmoqchi bo‘lub, gapurolmay qolur, xalqga qarab) Menga xotun olmoq bir baloyi azim bo‘ldi, olmayin desam, amakimning achchig‘i boyagi, olaman desam, bir talay qarzdor bo‘lub qolsam. Endi qandoq qilaman? Ey Xudo, o‘zing oson qil. Bu nima degan gapki, xotun olmoqg‘a bir yarim ming so‘m pul ketsa?! Rahmatli dadamdan eshitar edimki, onangni dadasi menga bir tiyin chiqimsiz qizini nikohlab bergan edi deb. Yana bobom rahmatli madrasag‘a mudarris edilar, ul kishi shariʼatg‘a muvofiq ish qilganlarmi yoki muvofiq emas? Albatta, muvofiq bo‘lsa kerak, chunki bobom Turkistonda birinchi ulamolardan edilar. Endi — bu zamonda olug‘-solug‘, g‘alla, yana nima balolar chiqib ketdi, xotun olgan yigit qarzdor bo‘lmasdan uylana olmaydur. Qanchalari yer-joylaridan ajramoqdalar. Mana men ham o‘shalarning jumlasidan bo‘ladurg‘ang‘a o‘xshayman. Ey Alloh, bul bidʼatlarni o‘zingdan boshqa chorasini topolmaydi, o‘zing oson qil. (Mundan so‘ng qovohini solub, xafa bo‘lub o‘lturar, bir ozdan keyin Abdurahim kirar).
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
BOY — (Solihdan) Juda yaxshi, hovlining necha sarjinligi maʼlummi?
SOLIH — Ha, maʼlum, ilgari kuni o‘lchatkan edim, jamʼi to‘qson sakkiz sarjin keldi.
BOY — (cho‘ntagidan qogoz-qalam olub, Solihga) Hovlini g‘arb tarafi kimg‘a muttasil? Sharqi kimg‘a muttasil? Janubi kimg‘a muttasil? Shimoli kimg‘a muttasil?
SOLIH — (qo‘li bilan to‘rt tarafga ishorat qilub) Buyoq Eshmuhammad akag‘a, buyoq Tursun akag‘a, buyoq Karimboy akag‘a, buyoq Abdurahim amakimg‘a.
BOY — (yozub olub) Barakallo, endi bo‘ldi, turinglar, natariusg‘a boramiz, vaqti o‘tmasun, pulni ham o‘shal joyda beraman.
ABDURAHIM — Avval choy ichib olayluk, sizg‘a choy keltursun?
BOY — Balli, rahmat, natariusni vaqti o‘tmasun, Xudo xohlasa, boshqa vaqtda ichamiz.
ABDURAHIM — (Solihga) Tur, vaqtliroq borayluk.
SOLIH — Xo‘b (hammalari chiquishb ketar)

'Parda tushar

TO‘RTINCHI PARDA

Uchunchi pardadagi sahnaning ayni, faqat kelinlarining uyidek dorpo‘shlar osilinur va taxtmonning ustidan kirpo‘sh osilinur, tokchalarga har xil asboblar qo‘yilur, to‘rga ko‘rpacha solingan, ustida Rahima xalqga qarab do‘ppi tikub o‘lturar. Birozdan keyin Solih kirar, povestka ko‘tarub.
SOLIH — (qo‘lida povestkani ko‘tarib, xafalik qiyofatda qovog‘ini solub) Oh, nima balolarg‘a giriftor bo‘ldum, qandoq mushkul ishlarg‘a qoldum, oh, esiz boshim (sahnaning to‘riga — Rahimaning yoniga o‘lturar).
RAHIMA — (Solihning basharasiga qarab) Nega xafag‘a o‘xshaysiz, kim chaqirg‘an ekan?
SOLIH — (erga qarab o‘lturub Rahimaga javob bermas).
RAHIMA — Nega gapurmaysiz, qo‘lingizdagi qandaqa qog‘oz?
SOLIH — Ey-y, so‘rab nima qilasan, sho‘rim quridi-ku? To‘ydagi qarzimni vaʼdasidan uch oy o‘tkan edi. Bu kun soat 12 g‘acha pul topub bersam xo‘b, bo‘lmasa boy ila sudya, pristuf tushib hovlimni, mollarimni o‘zig‘a o‘tkuzar emish, oh, sho‘rim qursin, oh (tizzasiga urar, ho‘ngrab yig‘lar), oh, sen bilan mening holimiz xarob. Bizlar, bizlarni ko‘chag‘a haydar emish, oh, qaydan men dunyog‘a kelgan ekanman (cho‘ntagidan dastro‘ymolini olub ko‘zini artur).
RAHIMA — Bo‘lmasa, soat 12 g‘acha to‘layolmaysizmi?
SOLIH — Nimani to‘layman! Hol-ahvolimo‘zingga maʼlumku yana mendan to‘layolmaysizmi, deb so‘ragani uyalmaysanmi? Menda soat 12 g‘acha naqd bir ming so‘m qayda bo‘ladur?
RAHIMA — (erga qarab yig‘lar va Solihga) Amakingizdan oqcha so‘ramadingizmi?
SOLIH — So‘radim, pulim yo‘q dedi, u bechoradan ham ellik so‘m olub, yana to‘xtarmukin, deb boyg‘a pulining ijarasig‘a berganman (er-xotun yig‘lashurlar, shul vaqtda Fayziboy kirar).
FAYZIBOY — Ha, nima gap, nega yig‘lashib o‘lturubsizlar? (Solihning oldiga kelub o‘lturar).
SOLIH — (yoshini artub) O‘zingizning xabaringiz bor, to‘yda bir ming so‘m qarzdor bo‘lub, hovli, ashyoni puldorg‘a garov qilub bergan edim, vaʼdasidan uch oy o‘tdi, to‘layolmadum, bukun soat 12 da boy bilan sudya, pristuf tushub, hovli va ashyolarni o‘zig‘a o‘tkuzub, bizni haydab, butun chiqarar emish, xonavayron bo‘lganimizg‘a yig‘lashamiz (ho‘ngrab yana yig‘lar). Endi umidimiz sizdan, bir iloj qilub yordam qilmasangiz, sizdan boshqa tayanadurganimiz yo‘q (povestkani berar).
FAYZIBOY — (povestkani olub, biroz o‘ylab turub) Men qandoq qilaman, bir tiyin oqcham yo‘q, uyog‘ini so‘rasangiz, shu kecha-kunduzda ovqatg‘a ham pul yo‘q. Abdurahim amakingizdan so‘ramadingizmi? Bir iloj qilsa bo‘lmasmu edi?
SOLIH — So‘radim, uni ham oqchasi yo‘q ekan.
FAYZIBOY — (Povestkani yerga qo‘yub, o‘rnidan turub, qiziga) Qizim, men seni ko‘rgani kelgan edim, yig‘lama endi, omon bo‘l, zeriksang hovlig‘a borub kel! (Chiqib ketar).
RAHIMA — (yuzini o‘rab, otasiga qaramasdan yig‘lab qolur. Fayziboy chiqib ketkandan so‘ng ketidan) Har ishni siz qildingiz, kuyovingizdan ko‘b oqcha olmay va isrof qilmaganingizda, kuyovingiz qarzdor bo‘lmas edi va mundoq tashvishka qolmas eduk (yana yiglar).
SOLIH — (o‘rnidan turub, eishkni mahkamlab kelub, tokchadan bir pichoq olib Rahimaga) Endi mendan rozi bo‘l, sharmanda bo‘lganimdan o‘zimni-o‘zim o‘ldurganim yaxshi.
RAHIMA — (sakrab o‘rnidan turub) Sizg‘a nima bo‘ldi, voy o‘lay (Solihning pichoqlik qo‘lini ushlar).
SOLIH — Hovli, ashyodan ajralub, ko‘chada qandoq, yura olaman, undan ko‘ra o‘lganim yaxshiroq, qo‘y qo‘lumni, mendan rozi bo‘l, men ham roziman (qo‘lini siltar, Rahima qo‘ymas).
RAHIMA — (qattig‘ ovoz birla yig‘lar va yalinur).
SOLIH — Ushlama, o‘zingni-o‘zing xafa qilma, o‘zimni o‘ldurmasam iloji yo‘q.
RAHIMA — Bo‘lmasa men sizdan ajralib dunyoda turolmayman, avval menga pichoq urub o‘lduring. Sizni o‘ligingizni ko‘rmoqg‘a toqatim yo‘q, ko‘rmay ham kuymay! (Ko‘kragini tutubberib, yiglab turar).
SOLIH — Qo‘y, yosh joningg‘a jabr qilma, seni o‘ldurushg‘a qo‘lim bormaydi (elkasiga qo‘li bilan qoqar, ikkalasi yig‘lashurlar).
RAHIMA — O‘zingizni o‘ldurar bo‘lsangiz, avval meni o‘lduring, sizdan ajralib turolmayman bu dunyoda.
SOLIQ — Seni o‘ldurishka aslo qo‘lim bormaydi, sen bu dunyoda tur, meni o‘lganim yaxshiroq (o‘z-o‘ziga pichoq urmoqchi bo‘lar).
RAHIMA — (sakrab Solihdan pichoqni olib, o‘z biqiniga urar, chalqanchasiga yiqilur, qo‘lidan pichoq bir tarafga tushar, tipirlar va ohlar tortar, jon berar).
SOLIH — (Yig‘lay-yig‘lay qoziqdan joynamoz olub kelib Rahimaning ustiga yopar va yuzidan o‘pub, Rahimaga qarab) Ey vafodor yorim, meni deb shirin joningdan kechding, mahshar kuni Xudo va rasul alayhissalom oldida meni erim jabr bilan o‘ldurdi demagil, ajalingga men sabab bo‘lmadim, balki o‘zingning otang sabab bo‘ldi. Mendan shariʼatdan tashqari oqcha olib qarzdor qildi va yosh umrimizni xazon qildi. Seni va meni bevaqt o‘lumimizg‘a isrof sabab bo‘ldi. Xudo xohlasa, mahshar kunida otang Fayziboy javobgar bo‘lsa kerak. Oh, esiz yosh jonim, ey xudovandim! Bizlarni o‘limimizg‘a sabab bo‘lgan o‘zingg‘a maʼlum (Rahimaning bosh tarafiga o‘tub o‘ziga birdan pichoq urub, yiqilib, xirillab-xirillab jon berar. Birozdan so‘ng boy, pristuf kirarlar).
BOY VA PRISTUF — (o‘lub yotganlarni ko‘rub cho‘chub, bir chetda mo‘ralab, qarab turar, pristuf huitak chalur, o‘zi o‘luklarni ko‘kragiga quloq solub).
PRISTUF — (boyga) Dusha net, kajetsya sebya ubivali.
BOY — Neznayu (shul vaqtda mirshab, Abdurahim, ellikboshi, Fayziboy, domla-imom yugurushub kirarlar).
FAYZIBOY — (yugurub borub, qizini o‘luk ko‘rib, ho‘ngrab yig‘lamoqg‘a boshlar) Voy bolam, voy bolam!
ABDURAHIM — (Solihning ustiga o‘zini tashlab) Yetimginam bolam, voh bolam, oh bolam!..
(Abdurahim, Fayziboy sekin-sekin yig‘lab, o‘luklarning oldida o‘lturar, boshqalari qator turarlar).
ELLIKBOSHI — (boyga) Boy aka, nima voqea bo‘ldi, bularni kim o‘ldurdi?
BOY — Bizlarning xabarimiz yo‘q, meni Solihda bir ming so‘m pulim bor edi, vaʼdasidan uch oy utkan edi. Bukun povestka yuborgan edimki, soat 12 gacha bersang xo‘b, bo‘lmasa uyingni o‘zumga o‘tkuzub olaman deb. Povestka bergang‘a aytkan ekanki, «Bu kun pristuf tushadurgan bo‘lsa, men bunday sharmandalikg‘a chidolmayman, o‘zumni o‘zum o‘lduraman» deb. Biz pristuf bilan kelub, shul voqeani ko‘rduk, mundan boshqa gapdan xabarimiz yo‘q. (Pristufga) Shundoqmi to‘ra?
PRISTUF — Shundak, shundak, bizniki shuni ko‘rdi.
ELLIKBOSHI — Xo‘p, tushundim, hovlisidan ajralganig‘a chidolmay, o‘zini o‘lduribdur, xotini ham erining o‘luvig‘a chidolmay, ul ham o‘lgang‘a o‘xshaydur (Fayziboy va Abdurahimga) yig‘idan to‘xtanglar, yig‘ining foydasi yo‘q (to‘xtarlar).
ELLIKBOSHI — Fayziboy aka! Kuyovingiz birla qizingizning o‘limig‘a nima sabab bo‘ldi, bilasizmi?
FAYZIBOY — Yo‘q, sababini bilmayman.
ELLIKBOSHI — Men sizg‘a sababini aytsam, sizni bekor shariʼatdan tashqari to‘y qilub, kuyovingizdan ko‘b oqcha olub, qarzdor qilganingiz sabab bo‘ldi. O‘shal vaqtda men sizg‘a aytdim, bekor isrof qilmang, kuyovingizdan ko‘b oqcha so‘ramang, yurtka obro‘ qilaman deb, osh-non berub, Xudo va rasulning buyrug‘laridan chiqmang, dedim. Siz meni so‘zimni quloqg‘a olmadingiz va shariʼatg‘a bo‘yunsunmadingiz va meni beobro‘ qildingiz, mana kuyovingiz qarzdor bo‘lgan ekan, mulk-ashyodan va shirin jondan ajrabdir. Siz ham joningizdin, shirin qizingizdin ajraldingiz. Bu dunyoda ko‘rgan g‘am sizg‘a g‘am emas, mahshar kuni Xudovandi karim oldida itobg‘a qolmog‘ingiz emdi uyog‘da turubdir. (Xalqga qarab) Sizlar ham shundoq isrof qilmoqdasiz. Isrofning ziyonini ko‘rdingizlar, Fayziboydan ibrat olinglar, ko‘rdingizlarmi, isrof qilub, oxiri holi nima bo‘ldi? Shariʼati mustafog‘a bo‘yunsuninglar, endi ko‘zlaringizni ochinglar. Bidʼatto‘yg‘a isrof bo‘ladurgan oqchag‘a o‘g‘lingizlarni o‘qutinglar, yoki jamiyati xayriyag‘a iona qilinglar. O‘g‘ul o‘qutmoq yaxshi ham farzdur, to‘yg‘a isrof qilmoq bidʼatdur. Yana qiz erga bermoqni og‘irlashdurganlaringizni bir katta ziyoni shulki, baʼzi yigitlarimiz o‘ttuz-qirq yoshg‘acha uylanmay yurarlar. Sababi esa xotun olmoq og‘irlashgani, unga bir ming so‘m, bir yarim ming oqcha kerak bo‘ladur. Bul oqchani topolmay, noiloj bo‘lub… qanday nomaʼqulchiliklar qilub nomimizni yomonlikg‘a chiqarub, butun islom olamini bulg‘atadurlar. Munga kimlar sabab bo‘ldi? Albatta, qizlik otalar. Muni gunohisi kimga? Albatta, qizlik otalarg‘a, chunki shariʼatda yo‘q narsalarni olaman, deylar va yigitlarimizni mundoq narsalar beruvg‘a quvvatlari yetmaydur-da, shunday badkorlikni ixtiyor qiladilar. Yana qizlik otalarg‘a aytamanki, qadimg‘i odatimizni tashlasak, xalqg‘a kulgi bo‘lamiz, deb o‘ylamasunlar. Kulgan kishilar, gunohlari azm bo‘lib, shariʼatg‘a bo‘yunsunmagan bo‘ladurlar.
(Fayziboyga) — Endi sizg‘a Xudo sabr bersun. Yig‘ining foydasi yo‘q. Har narsa qildingiz, o‘zingizg‘a qildingiz, o‘z oyog‘ingizg‘a bolta urdingiz. (Boyga) — Bir-ikki kun to‘xtang, o‘luk ko‘milgandan so‘ig xovlini sotdirub olursiz.
BOY — Xo‘b, bo‘lmasa, o‘zingiz mollarni saxlab berasiz.
ELLIKBOSHI — Juda yaxshi (boy, pristuf chiqib ketar, xalqqa) Har mahallaning domla-imomig‘a zarurdurki, o‘zining qavmig‘a mundoq ishlarning ziyonini bildurub, man’ qilmog‘i va shariʼatda yo‘qligini bildirmog‘i. (Domla-imomga qarab) — Taqsir, siz ham shunga sabab bo‘ldingiz. Agarda siz mening yonimg‘a qo‘shulub, Fayziboyni qaytarganingizda mundoq isrof qilmas edi.
DOMLA-IMOM — Men bilmadim, peshonasida bor ekan.
MIRSHAB — Endi hammalaringiz chiqingizlar. Men uyni quluplab olaman, hozir do‘xtur kelsa kerak (hammalari chiqarlar, mirshab ham eshikni berkitub chiqib ketar).

Parda tushar

1915 yil$kitap$, 1818) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uloqda-va-boshqalar', 'uz', 2, $kitap$Padarkush (Mahmudxo‘ja Behbudiy)$kitap$, $kitap$yoxud o‘qimagan bolaning holi

(Turkiston maishatidan olingan ibratnoma)

3 parda 4 manzarali, milliy birinchi fojia

QATNASHUVCHILAR

B o y — 50 yashar.
Toshmurod — boyning o‘g‘li, 15—17 yashar.
Domullo — yangi fikrlik bir mulla, 30—40 yashar.
Ziyoli — (ovro‘po libosida), o‘ruscha o‘qug‘on, millatchi musulmon.
Xayrullo — boyning mirza va mahrami, 18—20 yashar.
Tangriqul — boyning qotili.
Davlat ila N o r (bo‘z bolalar) — kissalariga 4 so‘m qadar mayda kerak.
Liza — rus xotini, qabiha shaklinda.
Artun — armani mayxonachi.
Pristuf — 2 politseyskiy, 2 qorovul, boyning 3 nafar erkak hamsoyasi.
Boybuchcha — boyning xotini, 35—40 yashar.

KERAK NIMARSALAR

Bir laʼli shiravor, non, dasturxon, choynak, piyola, chilim.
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
1 qo‘l kishani.

BIRINCHI PARDA

Boy mehmonxonada o‘tirar, Xayrullo ila domulla kirar:

— Assalomu alaykum.
BOY. Vaalaykum assalom, marhamat qilsinlar (turib muloqot qilub, domullaga joy ko‘rsatib, o‘ltirur).
DOMULLA. Boy davlatini Ollohi taolo mundan ham ziyoda qilg‘ay (fotiha qilur).
BOY. Nafas(lari)i muborak, inshoolloh, durlari qabuldir.
DOMULLA. Balli, jumʼa oqshomi duoni qabul vaqtidir.
BOY. Xush keldilar, taqsir.
DOMULLA. Salomat, salomat (qo‘lini ko‘ksiga qilib).
BOY. Xayrullo! Choy va laʼli keltur.
XAYRULLO. Xo‘sh! (Choy va laʼli keltirar, choy suzar, alar tanavvul aylar, Toshmurod kirar, salomsiz, beadabona).
TOSHMUROD. Ota, tomoshag‘a boraman, pul bering.
BOY. O‘g‘lim, kim ila borasan?
TOSHMUROD. Tursun akam ila.
BOY (kissasidan pul berib). Albatta, vaqtli kelinglar va yomon yerlarga bormanglar.
TOSHMUROD. Xayr, xayr, hov ko‘p gapura(r)siz-da (chiqib ketar. Domulla boy va Toshmurodg‘a badbinona boqib, boshini solar).
BOY. So‘zlashib o‘lturing, taqsir.
DOMULLA. Xo‘b, xo‘b, boyvachcha katta bo‘lubdur, Xudo umr bersin, usuli jadida maktabigami o‘qiydur, yoinki eski maktabga?
BOY. Ikkisiga ham bormaydur.
DOMULLA. O‘z hovlingizda o‘qutaturg‘onsiz?
BOY. Yo‘q, yo‘q. Men o‘g‘lumni o‘qutmoqg‘a o‘ylaganim yo‘q.
DOMULLA. Ajoyib, sabab nedurki, o‘qutmaysuz? Vaholanki, o‘qumoq qarz va ilm sababi izzati dunyo va sharofati oxiratdur.
BOY. Mani xayolimg‘a dunyoning sababi, izzati — boylik. Oxiratga bo‘lsa, Xudoning qilgan taqdiri bo‘lur. Chunonchi, biz ko‘ramizki, odamlar boyni mullodan ziyoda izzat qiladurlar. Xususan, mana, banklar ko‘paydi. Katta boylar chilen bo‘lub, har kim chilenlarni izzat qilur, hatto, ishi tushaturg‘onlar chilen molini qimmat olur, azbaski, chilen iltifotiga olmagan odamlarga banklar pul bermaydurki, so‘ngra muomiladorlar sinib, mayda-mayda bo‘lur, bildingizmi?
DOMULLA. Bu so‘zlaringiz hozirgi zamonaga maʼqul, lekin chilen va boylarni izzatlari vaqtincha va xalqni ko‘zi ochilgunchadir. Holbuki, alarni ishi tushganlar izzat qilur, mulloni bo‘lsa, barcha xalq izzat qilur, yaʼni mulloni ilmi izzat qilinadur.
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
BOY. Ay, domullo! Siz manga tahqiqchimi? O‘g‘ul maniki, davlat maniki, sizga nima? O‘quganni biri siz, yemoqg‘a noningiz yo‘q, bu holingiz ila manga nasihat qilursiz. Xayrullo! Mehmonxonani qulfla, uyqum keldi (Xayrullo laʼli va asboblarni jamlab, muntazir turar).
DOMULLA (odamlarga qarab). O‘qumoq va mulla bo‘lmoq uchun pul kerak, badavlatlarimizni holi bul, bas, bu ketish ila nauzambilloh, dunyo va oxiratga rasvo bo‘lurmiz, o‘qumoq barcha musulmonga, erkak va yo xotin bo‘lsun, farz edi. U qayda qoldi? Oh, voy bizni holimizga! (Boyga qarab). Boy, man sizga amri maʼruf etdim va menga shariat bo‘yicha lozim bo‘lgan ishni bo‘ynumdan soqit qildim. Inshoolloh, mo‘ylab chiqarib, alifni tayoq demayturgan o‘g‘lungiz holini ko‘rarmiz va o‘qutmaganingiz uchun gunohkor bo‘lursiz (domulla nos chekar).
BOY. Ay, domullo! Manga nasihatchi keragi yo‘q, bezor qildingiz, (odamlarga qarab) ishimdan, uyqumdan bu odam mani qoldirdi. Xayrullo, mehmonxonani qulfla (domulla arazlab chiqib ketar, boyni dimog‘i kuyib o‘lturar. Ziyoli musulmon kirar, palto va asosini mixga qo‘yar, boy ola-ola qarar, xushlamas).
ZIYOLI. Assalomu alaykum.
BOY (karaxtlik ila). Vaalaykum assalom, Xayrullo, kursi keltur. Bu kishi yerga o‘lturolmaydur (kelturar, ziyoli o‘lturub, papirus chekar).
ZIYOLI. Janob boy, sizni kayfsiz ko‘raman, mumkinmi sababini bilsam?
BOY. Bir mullo kelib edi, o‘g‘lingni o‘qutmaysan deb juda jonimni oldi, quvlagandek qilib zo‘rg‘a qutuldim, faqat mushtlashmadik.
ZIYOLI. Ah-ha, qiziq va interesniy hodisa emish (odamlarga qarab), bu shaharda boylarga amri maʼruf qilaturg‘on mulla bor ekan, Xudoga shukur. Ul janobi haqqoniy domullani topib, ziyorat qilmoq kerak. Boy afandi, sizga malol kelmasun, ushbu to‘g‘ridan men ham sizga qachonlardir bir necha so‘z aytmoqchi edim. Va ammo soati ushbu daqiqaga mavquf ekan, endi sizdan iltimos qilamanki, bir necha daqiqa menga quloq bersangizki, ilm nafi to‘g‘risida so‘zlayin.
BOY (ola-ola qarab). Endi bildim, siz ham o‘g‘lungni o‘qut deb mani qisar ekansiz (odamlarga qarab), bugun chap yonim ila turganman, o‘ylamagan ishlar oldimdan chiqar, mazmuni — qordan qutulib, yomg‘urga uchraymiz. Xayrullo! Chilim keltur! (Tarafayn sukut, chilim kelar. Boy chekar, yo‘talar).
BOY. Xayrullo!
XAYRULLO. Labbay, taqsir!
BOY. Joyimni tashla, uyqum keldi (homuza tortar), ertaga ish ko‘p, vaqtlik yotmoq kerak (yana homuza).
XAYRULLO. Xo‘sh, hozir.
ZIYOLI (jiddiyat ila). Boy afandi! Men sizga dedimki, millatga keraklik ilmlar to‘g‘risida so‘zlamoqchiman, ammo siz meni(ng) so‘zimii eshitmoqg‘a xohlamayturg‘ong‘a o‘xshaysiz. Ikkinchi dafʼa aytamanki, quloq bering va bu so‘zlar sizni(ng) va millatni(ng) nafʼidur.
BOY. So‘zingizni jabr va zo‘r ila eshittirasizmi? Va yo meni azob bermakkami keldingiz?
ZIYOLI. Yo‘q, men asli boshqa ish uchun kelib edim va lekin ilm bahsining ustidan chiqib qoldim. Ushbu sababli muddaoni tabdil qilib, ilm to‘g‘risidan sizga bayon qilmoqni qasd etdim. Shoyadki, janobingizdek boylar millat bolalarini o‘qutmoqg‘a saʼy qilsalar.
BOY (xalqqa qarab). Koshki, domullo hikoyalari yetmasa edi. Xo‘b, modomiki qo‘ymaysiz, ertaroq so‘ylab tamom qiling, uyqum kelgan (homuza tortadi), odamlar bolasini o‘qut, deydur-a.
ZIYOLI. Hozir yangi va boshqa bir zamondir. Bu zamonga ilm va hunarsiz xalqni boyligi, yeri va asbobi kundan-kun qo‘lidan qetgandek, axloq va obro‘yi ham qo‘ldan chiqar, hatto, dini ham zaif bo‘lur. Buning uchun biz musulmonlarni o‘qutmoqg‘a saʼy qilmog‘imiz lozimdur, vaholanki, dini sharifimiz har nav naflik ilm o‘qumoqni beshikdan mozorigacha bizlarga farz qilgandir. Bu hukm — hukmi shariatdir. Biz musulmonlarga, alalxusus, bu zamonda ikki sinf ulamo kerakdur: biri olimi diniy; digari olimi zamoniy. Olimi diniy: imom, xatib, mudarris, muallim, qozi, mufti bo‘lub, xaloyiqni diniy va axloqiy va ruhoniy ishlarini boshqarar, bu sinfga kiraturg‘on talabalar, avvalo, Turkistonda va Buxoroda ilmiy, diniy va arabiy va bir oz ruscha o‘qub, so‘ngra Makka, Madina, Misr va Istanbulga borib, ulumi diniyani xatm qilsalar kerak, yoki komil mullo bo‘lsunlar (boy mudraydur). Angladingizmi boy?
BOY (boshini ko‘tarib). Ha, ha, aytabering, qulog‘im sizga.
ZIYOLI. Olimi zamoniy bo‘lmoq uchun bolalarni, avvalo, musulmoniy xat va savodini chiqarub, zaruriyati diniya va o‘z millatimiz tilini bilaturg‘ondan so‘ngra hukumatimizni(ng) nizomli maktablariga bermoq kerakdur, yaʼni gimnaziya va shahar maktablarini o‘qub tamom qilg‘onlaridan so‘ng, Peterburg, Maskov dorilfununlariga yuborib, dokturlik, zakunchilik, injenerlik, sudyalik, ilmi sanʼat, ilmi iqtisod, ilmi hikmat, muallimlik va boshqa ilmlarni o‘qutmoq lozimdir. Rusiya vatanina va davlatina bilfeʼl sherik bo‘lmoq kerakdir va davlat mansablariga kirmoq lozim. Toki maishati ehtiyoji zamonamiz to‘g‘risida vatan va millati islomga xizmat qilinsa va ham davlati Rusiya podshohlik mansablariga kirib, musulmonlarga naf yetkurulsa va ham davlati Rusiyaga sherik bo‘lunsa, hattoki, shul tariqa o‘qugan musulmon bolalarini Farangiston, Amerika va Istanbul dorilfununlariga tarbiya uchun yubormoq kerakdur. Hazrat payg‘ambarimiz: ilm Xitoyga ham bo‘lsa, talab qilingiz, demadilarmi? (Boy uyquda). Bul ishlar bo‘lmas, magar pul ila, sizdek katta boylarni himmati ila, chunonchi, Qafkaz, Orenburg va Qozon musulmonlarini boy va ahli g‘ayrati ilm yo‘liga ko‘p pullar sarf etarlar va kambag‘al bolalarini o‘qutdirarlar (boyga qarab), albatta so‘zlarimga tushungansiz, janobi boy. Boy bova, hoy!
BOY (mudraydi, bosh ko‘tarib, esnab). Ha, ha…
ZIYOLI: Al-on biz Turkiston xalqiga bir yomon odat borki, bir kishi ruscha o‘qub, podshohlik ishiga kirib, rasmiy formasida yursa, masxara qiladurlar, agar izvoshchilik va yo qora mehnatkash bo‘lub, ovro‘palilarni eski libosini kiysa va yo o‘yinchilarning libosini kiysa, hech kim bir nima demaydirki, bu kamoli nodonlik va dunyodan xabarsizlikdir. Shunday emasmi, boy amaki.
BOY (o‘lturish yeridan bir tarafga og‘ib yotib). Xur, xur, xurra, xurra, xurra…
ZIYOLI. Ilohi xudoyo! Ummati islomiyaga, xususan, biz Turkistonliklarga rahming kelsun!.. (ro‘moli ila ko‘z yoshini artib, chiqib ketar ).

Parda inar

IKKINCHI PARDA

Pivaxona manzarasi: boyvachcha ila uch nafar o‘lturarlar.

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
TOSHMUROD. Mayli, odam yuboringlar, bazm qilsun.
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
NOR. (tamaʼgirlik ila). Ey, boyvachcha, bizlar-ku, kambag‘al. Sizga nima, kissangizdan pul chiqmaydur? Ana boybachchaning holi (qo‘li ila ko‘rsatur).
DAVLAT. Parvo qilma. Nor. Men bir nimarsa o‘yladim, agar boyvachcha ko‘nsa.
TANGRIQUL. Nima ekan? Nima?
DAVLAT. To‘xta, nima ekanligini bilarsan. Avval boyvachchani(ng) salomatligiga ichaylik (Tangriqul suzar, icharlar boyvachchaning salomatligiga).
DAVLAT. Boybachcha. Bu kechadek chahorshanba sayri oyda-yilda bir bo‘lur va (yo) yo‘q, bir kecha ming kecha bo‘lmas, agar qabul qilsangiz, Tangriqulni sizga qo‘sharman. Birga borib, otangizni sandug‘ini ko‘rsatursiz. Boshqa ishni Tangriqul bajaradur.
TOSHMUROD. Tangriqul aka, borasizmi?
TANGRIQUL. Ulfatlar buyursa, u dunyoga boraman. U-ku sizning hovlingiz.
DAVLAT. Sen nima dersan, Nor?
NOR. Men ham ko‘pni biri, bor desang, borarman.
DAVLAT. Yo‘q, ikkov bas. Ko‘rganlar badgumon bo‘lmasin. Bukunni ertasi bor.
NOR. Boybachcha! Otangiz sandig‘ini joyini bilasizmi?
TOSHMUROD. Otamning yotaturg‘on uyinda.
DAVLAT. Yotaturg‘on uyni necha eshigi bor?
TOSHMUROD. Uch.
DAVLAT. Qaysi eshikdan kirasizlar?
TOSHMUROD. Eshikning biri onamning uyindan ochilur, men kirib, hovli tarafidagi eshikni ocharman, so‘ngra Tangriqul akam kirar.
DAVLAT. Barakalla! Ilgari ham o‘g‘irlik qilganga o‘xshaysiz. Nor! To‘ldur, ichaylik! (Nor to‘ldurar, icharlar. Tangriqul va Toshmurodga qarab) Endi boradurgansizlar?
TANGRIQUL. Albatta. Bormay nima bo‘lubdur (Davlat to‘pponchasini boyvachchaga berar. Nor etik sog‘idan pichoqni olib, Tangriqulga berar. Alar ehtiyot qilib turarlar).
DAVLAT. (ikkisiga qarab). Yo‘l bo‘lsin, botirlar?
TANGRIQUL. Olgani (Davlat Tangriqulni bir chetga olib, ishorat va xufiya maʼlumot va amr berar).
NOR. Omin, olloh… (Hammasi) Ollohu akbar. (Davlat fotiha berar).

Parda inar

UCHINCHI PARDA

Odat bo‘yicha boy yotar karavot ustiga uyquda, uyni bir tarafiga sanduq. Toshmurod bir eshikdan ohistalik ila kirar, bu taraf, u tarafga qarab, boshqa bir eshikni ochar va bir chetga turar. Tangriqul kirar, qo‘lida kalid va temir asbob, beliga pichoq, sandiq tarafiga borib, kalid solar, sandiq ochilmas. Toshmurodga qaraydur. Ishorat ila maslahat so‘raydur. Toshmurod sanduqni temir asbob ila sindirmoqg‘a amr berar. Tangriqul temir asbob ila sanduqni sindirar. Sanduqni ovozi ila boy uyg‘onur. Boy cho‘chib turar, kaltakni olib, voy, voy deb Tangriqulga yugurar. Toshmurod kaltakni kelib ushlar. Tangriqul pichoq ila boyni qo‘ltig‘iga urar.

BOY (taraqlab yiqilar). Voh, jonim (jon uzar tipirlar, xirillar. Tangriqul sandiqdan tanga xaltasini ko‘tarar, pichoq va temir asbobni o‘ziga berkitar, tashqaridan bir necha odam tovushi eshitilur).
ODAMLAR. Nima gap, birov dod dedi? (Bir necha erkak ila boy xotuni kirarlar, Tangriqul ila Toshmurodni ko‘rarlar).
TANGRIQUL. Toshmurod, ot! (Toshmurod havoga to‘pponcha otar va hozir kishilarga siloh ko‘rsatib qocharlar).
BOYVUCHCHA. Voy, zolim dastidan! Bu qanday kun edi, voy dod! (Chapak chalar, boy ustiga o‘zini tashlar, yuz va sochini yular). He, juvonmarg Toshmurod! Qon qus! Qoshki chechakda ketsayding! Voy, padarkush! Toshmurod! Voy, dod-ey!
DOMULLA (kirar). Onajon, sizga sabrdan boshqa chora yo‘q. Bu badbaxtlik va musibatga sabab jaholat va nodonlikdir, bemaʼnilik va tarbiyasizlikdir. Uyingizni nodonlik buzdi. O‘g‘lingizni beilmlik Sibirga yuboradi. Joningizdan aziz farzandingizni tarbiyasizlik balosi sizdan umri ayritadur. Bolangizni otasi tarbiya etmadi, o‘qutmadi. Oxiri baloga uchradi, yomon rafiqlar yo‘ldan chiqardilarki, qurboni jaholat bo‘ldingiz.
BOYVUCHCHA (to‘lg‘onib). Oy, voy-voy bolam! Voy boyim, oh, voy u-u-u!
DOMULLA. Boyingiz-da nasihatga quloq solmadi va oxiri ushbu yomon hodisa paydo bo‘ldi. Endy sizga, ochig‘i, sabrdan boshqa iloj yo‘qdir, onajon. Olloh sizga sabr bersun.
BOYVUCHCHA (kamoli betoqatlik ilan oh-vovaylo etar). Dod, voy bolam! Voy boyim! Ikkisidan ham ayrildim, erimni mozorga, bolamni Sibirga yuborarlar! Voy, voy, voy u-u-u!..

TO‘RTINCHI MANZARA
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
Politsiya to‘rt nafarni ushlar, baʼzisi buyumlarini va har tarafni axtarur, qonlik pichoq va to‘pponchani topar. To‘pponchani pristufga topshirar. Iskab ko‘rar, o‘qini bo‘shatar.
Tangriqul va Toshmurod qochar. Qorovullar ushlar.
Toshmurod ho‘ngir-ho‘ngir yig‘lar, betoqat bo‘lur.
Pristuf ishorat qilur. Qo‘lkishanni keltirib, Tangriqul va Toshmurodga urarlar. Bashka ikkisining qo‘li bog‘lanur.
Pristuf gunohkor va qorovullarni saf qildirur.

ZIYOLI. (kirar, gunohkorlarga qarab afsus qilur. Odamlarga qarab). Ilm va tarbiyasiz bolalarni(ng) oqibati shuldir. Agarda bularni otasi o‘qutsa edi, bu jinoyat va padarkushlik alardan sodir bo‘lmas va bular ichkilikni bo‘yla ichmasdi, xun beg‘ayri haqqin qilmas edi. Umri boricha Sibir va bandg‘a va qiyomatg‘a jahannamg‘a qolmas edi. Agarda bular ichkilik ichmasa edi, dunyo va oxiratda ilalabad azob va mehnatda qolmas edi. Oh, haqiqatda boyni o‘ldirgan va bu yigitlarni azobi abadiyg‘a giriftor qilgan beilmlikdur. Bizlarni xonavayron, bachagiryon va bevatan va bandi qilg‘on tarbiyasizlik va jaholatdur: bevatanlik, darbadarlik, asorat, faqru zarurat va xorliklar hammasi ilmsizlik va betarbiyalikning mevasi va natijasidur. Dunyoga taraqqiy qilgan xalq ilm vositasi ila taraqqiy qiladi. Asir va zabun bo‘lganlar-da beilmlikdan. Modomiki, bizlar tarbiyasiz va bolalarimizni o‘qutmaymiz, bul tariqa yomon hodisalar va badbaxtliklar oramizda doimo hukm-farmo bo‘lsa kerak. Bu ishlarni yo‘q bo‘lmog‘iga o‘qumoq va o‘qutmoqdan boshqa iloj yo‘qdur. Ollohu taolo boshqalarga hamisha ibrat va sizlarga sabr bergay.
PRISTUF (amirona). Hayda, turma, marsh (yo‘naladur).

Parda inar$kitap$, 1056) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uloqda-va-boshqalar', 'uz', 3, $kitap$Do‘xtur Muhammaddiyor (Cho‘lpon)$kitap$, $kitap$Turkistonning qorong‘u bir go‘shasida... nomlik bir uezdni shaharda Hoji Ahmad ismli 60 yashar bir kambag‘algina sartarosh hoji bor edi. Aning xotuni chaxo‘tka (sil) kasaliga mubtalo bo‘lub, to‘quz oy qadar xastalik to‘shagida yotgandan so‘ngra vafot bo‘lg‘on edi. Ul xotundan Muhammadiyor isminda bir o‘g‘il tug‘ilgan edi. Hoji Ahmad o‘z shahrida «Hoji sartarosh» deb mashhur edi. Aning hojilig‘ining bosh sababi 15 yashar ekan vaqtida otasi ila hajga borgan edi. Otasi hajda vafot topkandan so‘ngra «yolg‘uz o‘zi Misr, Istambul, Fas-Marokash, Bulujiston, Bag‘dod, Eron va Afg‘oniston taraflarni va ichki Rusiyani o‘n yil qadar sayohat qilub qaytkan edi. Sayohatdan qilg‘on foydasi forscha, arabcha, ruscha va inglizcha tillarda suylamakg‘a qodir bo‘ldi. Ammo o‘zining nodonligi sabab bo‘lub sayohatda ko‘b mashaqqatlar ko‘rganligidan o‘g‘li Muhammadiyor o‘quv yoshiga yetar-etmas butun kuch va quvvati ila ani o‘quturg‘a harakat qildi. Muhammadiyor o‘n yoshiga yetkanda ichkari Rusiyadan Ufa madrasai Oliyasini biturgan bir muallim kelub qoldi. Bu shaharda bir-ikki hafta turgach, xalq og‘zidan gazet o‘qiydirgan va «etmish ikki tilni biladirgan» hoji sartaroshning shuhratini eshitub, ko‘rushmoq uchun Hoji Ahmadning sartaroshlik do‘koniga keldi. Muhammadiyor ham shunda o‘turgan edi. Otasining ishorati ila o‘rnidan turub kamoli taʼzim ila ko‘rushdi. Hoji Ahmad ila muallim afandi uzoq so‘ylashub o‘turdilar. So‘z orasida muallim afandiga Hoji Ahmad:
— Menim bisotimda shul birgina o‘g‘lim bor. Buni zamona iqtizosincha o‘qutmoqni xohlayman. Agar qabul qilsangiz shunda, bizim havlimizda turub shunga yaxshigina milliy tarbiya bersangiz, so‘ngra hukumat maktablarida o‘qutsam, — deydi.
Muallim biroz fikr qilub turgach, o‘qutmakni qabul qildi. Hoji Ahmad do‘konini yopub, muallimni havlisiga olub keldi. Muallimda yosh Muhammadiyor kamoli shavq-zavq ila o‘qumakda edi va bo‘sh vaqtlarini ham — o‘qumagan bolalar kabi choyxona, bazm va fahshxonalarda yurmay — bir rus ofitserining taxti «rayosati»da tarbiyai badani o‘yinlari ijro qilmakda va foydali kitoblar mutolaasi ila o‘tkarmakda edi. Bu tariqada bir yil g‘ayrat ila o‘qudi. Bu muddatda butun ahkomi islom, tarix va jug‘rofiyolarni mukammal bildi. Bir yildan so‘ng Hoji Ahmad sevikli o‘g‘lini hukumat maktablariga bermakchi bo‘ldi. Oh... faqat pul yo‘q edi! Shu pulsizliki juda ezmakda va bechora bolani allaqancha fazl va kamolot, ilm va urfondan quruq va mahrum qo‘ymoqda edi!
Nochor muallim afandisi ila barobar yordam qilmaklarini o‘tunmak uchun shahar mo‘’tabaroni huzurlariga bordilar. Baʼzi boylar muallimning qiyofasini ko‘rgan hamon eshigidan kirg‘uzmasdan haydamakda va baʼzilari qabul qilmakda edi, baʼzi birlari esa, Muhammadiyorning chiroylikligiga qiziqub birmuncha oylik ila o‘ziga mirzalik va mahramlikg‘a so‘ramakda edi. Faqat bizim Hoji Ahmad bularning qiladirgan kirdikorlaridan xabardor bo‘lgani uchun sevikli o‘g‘lini bermas edi. Bechora Hoji Ahmad boylardan yordam umid qilmakni tashlab, boshqa yo‘llar izlamakda edi. Bu vaqtda shaharda katta to‘ylar bo‘lmakda, qimorbozlar, mastlar bir-birlarin pichoqlashub, inson qonlari «jaholat!! jaholat!!!» deb oqmakda edi!.. Birdan-bir bo‘lgan shogirdlarga yordam jamiyati aqchasizlikdan to‘qtagan edi!
Bu orada muallim afandi ketmoqchi bo‘lub hozirlandi. Kech soat 9 larda Hoji Ahmad o‘g‘li ila birgalashub muallim afandini kuzatmak uchun vagzalga chiqdilar. Kuzatub qaytub yotkanda bir joyda qimorbozlar pul talashub mushlashmakda ekan. Hoji Ahmad kelub nasihat qilub ayira boshlagandan so‘ng, birisi kelub Hoji Ahmadni bo‘g‘ub o‘ldurdi va Muhammadiyorni yarador qildi. Hoji Ahmad o‘lur vaqtida Muhammadiyorga qarab:
— O‘g‘lim!.. Meros sen... ga... o‘lturgan... joy... Vasiyatim... o‘qu... o‘... qu... o‘qu... o‘qu... Men... r-r-r... zomen, — deb jon taslim qildi.
Muhammadiyor o‘lduruvchilarning bir-ikkisin tanub, har nima qilub bo‘lsa ham o‘ch olmoqni qasd qilub ko‘rdi. Lekin otasini o‘lduruvchilar bular bo‘lmay, balki jaholat ekanligini o‘ylab tinchgina otasini ko‘mdi. Va o‘zi jaholat ila chindan olishmoqga qaror qildi. Jaholat ila olishmoqning quroli, asbobini esa otasi aytub ketkan edi. Yaʼni, jaholatga qarshu to‘p, miltiq, toponcha, xanjar, o‘q-doru yolg‘uz — o‘quv, o‘quv, o‘quv edi!!!
Bir tarafdan otasining vahshiyona bir suratda o‘ldirilg‘onligini va bir tarafdan ilm va maʼrifat ila dunyoga nom chiqarg‘on vatani Turkistonning jaholat daryosida sevina-sevina suzganini ko‘rgan Muhammadiyor xafachilikdan sil(chaxo‘tka) kasaliga yo‘luqdi. Tamom sil bo‘lub yetmasa ham, sillik asari yuzinda zohir bo‘la boshladi. Bu orada shaharda bir katta o‘t chiqub, musulmon mahallalarindan 6-7 mahalla kuyub, musulmonlar sohiblari ko‘chalarda och-yalang‘och qoldilar. O‘rtada bir armani mag‘azini kuygan bo‘lsa ham, armani mag‘azinini istraxavayt etdirilganlikdan zarar oz edi. Oh... bizning musulmonlar-chi? Bizning musulmonlar istraxavaytning nimaligin bilmaydurlar edi. Bilganlari harom, deb qildirmagan edilar... Bu hollarni ko‘rganda odam qandog‘ chidab turolsun? Qaysi vijdon bunga tahmil qilsun? Bechora Muhammadiyor bu hollarni ko‘rub kasali yana ziyodalanmakka boshladi. Shaharning yangi shahar qismida «Ibrat» nomli teatruda «Ichkulik va aning vahim natijalari» nom ibratli bir kartina ko‘rsatilur edi. Har qancha holini bilsa ham chiday olmadi. Bu badbaxt ichkulik natijasini ko‘rmak uchun oshiqub kechni kutdi...
Nihoyat, oqshom namozidan so‘ngra piyoda «Ibrat» teatriga qarab yurdi. Teatr ichkarisinda «Ichkilik va aning vahim natijalari»ni ko‘rsatub yarmiga yetkanda, teatru bog‘ida bir toponcha ovozi chiqdi... Kartina to‘qtalib, hamma xalq tashqariga yugurdi. Bechora holsiz Muhammadiyor ham xalq orasida tashqariga chiqmoqda edi. Chiqdi. Qaysi ko‘z bilan ko‘rsun!.. Shaharning musulmon boylarindan ikkisining o‘g‘li teatru bog‘chasida mast holda qarta o‘ynab o‘lturub ozgina pulni talashub turub birisi toponchasin chiqarub birisiga otub yuborgan. Otuvchini ushlab, majruhni xastaxonaga yuborsalar ham, majruh yo‘lda jon bergan. Otuvchi ham teatru bog‘chasida bu holga hayron bo‘lub o‘z-o‘zin otgan...
Ikki musulmon jaholat sababli yosh-yosh bu dunyoga vido qildilar.
«Ichkilikning vahim natijalari» haqiqat bo‘lub ko‘rildi...
Bu hollarni ko‘rgan Muhammadiyor ham hushsizlikdan yiqildi. Muhammadiyorni politsa shahar xastaxonasiga olub bordi... Muhammadiyorning otasi yo‘q, onasi yo‘q, qavm-qarindoshi yo‘q... kim kelub holidan xabar olar?! Oh, yolg‘uzlik... oh, yetimlik...
Oh, bunlarga sabab bo‘lg‘on jaholat... Ket! Yo‘qol!.. O‘l!..
Bir oy qadar shahar xastaxonasida davolangandan so‘ngra Muhammadiyor yaxshi bo‘lgan erdi. Xastaxonadan chiqqan vaqtda do‘xturlar davolanmoq uchun Qofqoziyag‘acha borarg‘a ham shul taraflarda turub o‘qurg‘a tavsiya qildilar.
Muhammadiyor puli yo‘qligini kuch hol bilan do‘xturlarg‘a bayon qildi... Do‘xturlar biroz mushovaradan so‘ng Muhammadiyorga bir xat berdilarki, bu xat bilan butun Qofqoziya xastaxonalarinda borub davolanub yotsa ham bir tiyin haq olinmas edi... Muhammadiyor xastaxonadan chiqub havlisiga keldi... Havlisida hech kim yo‘q: na ota bor, na ona bor... ne qo‘rqinch manzara!.. Havlini 6 oyga bir rusga 225 so‘mg‘a ijaraga qo‘yub, kech soat 7 da istansag‘a qarab yuruvdi, kelsa, po‘ezd ketgan...
Erta bilan soat 9 dagi po‘ezdga qoldi... Mahzun holda yana uyg‘a qaytub, o‘z xonasidagi rusda bir kechalik mehmon bo‘ldi...
Erta bilan soat 8 da istansag‘a chiqub, po‘ezdni kutub turdi. Nihoyat, XX asr madaniyati keldi ajdar kabi pishillab, har tarafga suv chochub... Muhammadiyorni vatanidan ayirmoqchi edi. Istansada bir g‘arib manzara ediki, Muhammadiyorning ko‘nglini buzmoqqa boshladi: bir musulmon xurjun yo‘qotgan! Biri boraturg‘on istansasin nomini bilmay, boshqa istansag‘a bilet olub qo‘yg‘on... va shunga o‘xshash dahshatli manzaralar oldida Muhammadiyor qotub qoldi. Nihoyat, ikkinchi zuvano‘k urilganda, chiqub uchinchi klasdan joy topub o‘lturdi. Haligi qo‘rqinch manzaralar bunda andin ham ziyoda hukm surmoqda edi: bir musulmon birisi bilan urushub burni qonag‘on, bir musulmonni po‘ezd maʼmurlari tutub olub uradirlar... Muhammadiyor chidayolmadi. Po‘ezdning tashqarisig‘a chiqub tikka turub istansani tomosha qila boshladi. Bir armani Qofqozning qorong‘u go‘shalarindan kelub, istansada do‘kon ochub, boy bo‘lub ikki o‘g‘lini hukumat maktablarida tarbiya qilmakda... Va yerli musulmonlar esa topkan pullarin to‘yg‘a, janozag‘a sarf qilub faqirlikda, xorlikda qolmoqda edilar. Yana ko‘ngli buzuldi, yana diqqatlik, oh... O‘yg‘a botdi. Bir vaqt uchunchi zuvano‘k ham uruldi. XX asrning otsiz arobasi yuraman deb bir qichqirub, ilgariga qarab harakat qila boshladi... Yaʼni Muhammadiyor muqaddas vatanidan ajrab yot ellarg‘a borub, yot bir maishatg‘a qarab yurar edi. Uchinchi (klas — red.) po‘ezdning ichiga kirub biroz ul taraf-bul tarafg‘a aylanub yurdi. Boshi tamom Turkiston haqinda fikrlar, o‘ylar ila to‘lgan edi... Birozdan bir ovoz keldi:
— Muxamed’-yar’!
Qaradi. O‘ziga tarbiyai badaniya taʼlim bergan rus ofitseri Pyotr edi. Muhammadiyor borub ko‘rushdi va ofitserga:
— Qayg‘a borasiz? — dedi.
Ofitser:
— Men bir askariy ish bilan ikkinchi istansag‘a tushaman. Siz qayda borasiz? — deb savol qildi. Muhammadiyor biroz o‘ylab turgandan so‘ng:
— G‘urbatga!
— Nima uchun?
— O‘qumak... o‘qumak... o‘qumak uchun, — dedi.
Muhammadiyorga «Otangiz salomatmi?» deb ofitser bir savol berishig‘a qarshu, u ko‘zlaridan yosh oqizub:
— O‘ldi... — deb javob berdi.
Bu so‘zni eshitgach ofitser ham ko‘zlaridan marhamatli yoshlarini oquzdi. Muhammadiyor ofitserdan bir durbin so‘rab olub balqo‘ng‘a chiqdi. Vatanning tuprog‘i ustina suvlarin chochub, atroflarda o‘turgan yerli musulmonlarning diqqatin jalb qilub yurmakda edi. Muhammadiyor durbin ila uzoqdagi tog‘larga qarab turub, ko‘z yoshlarini oquzub tog‘larga va o‘zining orqasida qolg‘on vataniga xitob qilub:
— Ey, Chingiz va Temur askarlarini ko‘rgan qop-qora tog‘lar! Ey, vatanim Turkistonning eski davrini ko‘rgan tog‘ bobolar!
Chin ayting! Bu yigirmanchi asr madaniyatini ham ko‘rub turubsiz! O‘n kunlik yo‘lni o‘n soat qilg‘on bu yigirmanchi asr madaniyatining ayg‘irini ko‘rub vatandoshlarim nimaga og‘izlarin ochub qoladilar? Nimaga bu madaniyatga kirmakka o‘zlari harakat qilmaydilar? Qachongacha ikki g‘ildirakli, ko‘chalarda sig‘maydirgan arobalar?
Ey, vatandoshlarim! Qachong‘acha bu g‘aflat? Nimaga buncha xushyoqmassizlar? Axir sizlar ham odam-ku! Odamlardek harakat qilingizlar! Ko‘z oldingizga kelub turg‘on ilm va maʼrifat mevasidan foydalanmasdan nimaga og‘izlaringizni ochub qarab turasizlar? Nimaga bu ishlarga kirishmaysizlar? Uyqudan ko‘z ochinglar! Uyqudan ko‘z ochinglar! Urinunglar! Ilm, maʼrifat va hunar izlanglar! Vaqt yetdi, balki o‘tdi! — der edi.
Kech soat 7 da ofitser ila Muhammadiyor vidolashdi va o‘zining joyiga kirub uyquga ketdi.
Bir necha kundan so‘ngra Muhammadiyor o‘zini Bokuning katta istansasida ko‘rdi. Qo‘lida tugun va boshqa narsalari bo‘lmaganligidan tezlik ila po‘ezddan tushub, bir arobag‘a o‘lturub shahar ichiga qarab yurdi. Musulmon milio‘nerlari, musulmon boylari, necha turli jamiyatlari, boylarning xayriyat yo‘liga milio‘nlab ionalari ila mashhur Boku shahri Muhammadiyorg‘a ajib tuyulur edi. Bokuning birinchi gazitalaridan bo‘lg‘on va butun islom shaharlariga ketadirgan kundalik (o‘n sahifa) «Qofqoz» nomli gazita idorasiga kirdi. Mudiri ila ko‘rishdi. Mudirga hamma ahvolni ochiq tushundirdi, u chorasiga kirishurman, deb javob berdi. Muhammadiyor shaharni kezmak uchun idoradan chiqdi. Kech bir milio‘ner tarafidan sharq usuli meʼmoriysida bino qiling‘on «Bahri Hazar» nomli no‘mirda qo‘ndi. Erta birlan mashhur bir kitobxonadan bir no‘mir «Qofqoz» gazitasin oldi. Bosh tarafida shul eʼlonni ko‘rdi:

EʼLON

Jamiyati xayriya islomiya tarafidan qo‘shnimiz bo‘lg‘on Turkistondan ilm izlab kelguchi 14 yoshlik Muhammadiyor ismli bir dindoshimizni hukumat maktablariga berib, jamiyati xayriya hisobiga o‘qutmoqchimiz. Shul to‘g‘rida bu kun kech soat yetti yarimda «Jamiyati xayriya»da majlis bo‘ladur. Muhtaram aʼzolarning mazkur vaqtda kech qolmasdan hozir bo‘lmaklari kerakdir. Muhammadiyor afandi ham hozir bo‘lsunlar!

Ehtirom ila jamiyat mudiri...
Kech soat yetti yarimda biroz aʼzolar maslahat qilg‘onlaridan keyin Muhammadiyorni oliy tahsiligacha jamiyat o‘z hisobiga o‘qutmoqg‘a qaror berdi. O‘qushni tamom qilg‘ondan keyin ikki yilg‘acha Boku va atrof qishloqlarda leksiya o‘qumak shart qilindi. Emdi Muhammadiyor baxtiyor o‘lmish va baxt qushini qo‘liga qo‘ndirmish edi.
Buncha tortkan mashaqqatlarining mevasin bundan keyin yeyajak edi.

Vatan va millatina moli va joni ila xizmat qilajak edi...
O‘z vatanidan va o‘z vatandoshlaridan yordam ko‘rmagan Muhammadiyor Boku yoshlarining himmatlari ila umidiga yetushdi. Yaʼni, shahar maktabiga doxil o‘ldi. Demak, eng muqaddas amaliga yetdi. Endi oz bo‘lsa ham o‘zini xor qilg‘on vatan va vatandoshlarig‘a xizmat qilajak edi. Muhammadiyor qayda bo‘lsa ham o‘z vatanini, o‘z yurtini va o‘z joyini tushunar va yig‘lar edi. Bir kun kech, asr vaqtida shahar bog‘chasiga kirub, iskamiyada o‘lturub gazita ko‘rar edi... bir yeriga ko‘zi tushdi. Ko‘rdiki:

«TURKISTONDA BIRINCHI MARTABA TEATR»

O‘qub bitirdi-da, shodlig‘idan qayda o‘turganini unutub sakrarga boshladi... Shul vaqtda yoniga Boku yosh muharrirlarindan bir do‘sti kelub o‘ltirdi. Muhammadiyorning sakraganini ko‘rub hayron bo‘ldi, etagindan tortub iskamiyaga o‘lturg‘uzub:
— Muhammadiyor afandi! Nima bor bu qadar sevinch? — dedi.
Muhammadiyor yolg‘uz:
— Turkistonda birinchi m...m...m...m...artaba tia...t...t...t...tr, — dedi-da, fikrg‘a toldi. Bokuli muharrir biroz o‘turub, turub ketdi. Muhammadiyor bir vaqtda turub qarasa, kech soat 12 bo‘lubdur. Bog‘chada hech kim qolmog‘on. Muhammadiyor turub bog‘chadan chiqdi. Imtihon vaqti yaqin bo‘ldig‘idan Muhammadiyor kecha va kunduz harakat bilan chalishmakda edi. Nihoyat, imtihon bo‘lub o‘tdi. Muhammadiyor birinchi bo‘lub o‘tdi. Muhammadiyor birinchi bo‘lub imtihon berub chiqdi. Muhammadiyor kecha-kunduz tinmay harakat qilg‘onlikdan yengil bir xastalik arz bo‘la boshladi. Tabiblar tavsiyasi ila Borjo‘m suvlariga borub bir oy qadar davolanub, tuzalub qaytdi. Yana shul Boku jamiyati xayriyasining yordami ila Muhammadiyor Boku gimnaziyasiga kirdi. Muhammadiyor gimnaziyag‘a kirgandan keyin gimnaziya darslarig‘a shul qadar muhabbat qo‘ydiki, bayram kunlarida ham chiqmas edi. Soat o‘tdi, kun o‘tdi, yil o‘tdi... Muhammadiyorning gimnaziyadan ham chiqar vaqti yetdi. Nihoyat, imtihon ham bo‘lub o‘tdi. Gimnaziya imtihonida ham Muhammadiyor birinchi chiqub oltun medal oldi. Yana Jamiyati xayriya yordami va Boku boylarining himmatlari ila Petro‘g‘rad dorilfununining tib sho‘’basiga kirdi. Muhammadiyor dorilfunung‘a kirgandan so‘ng ikkinchi yili vatani Turkistonning madrasa shogirdlari hayotindan olub «Umrlik shogirdlar»1 nomli bir ro‘mon yozdi. Ro‘moni 12 juz’ bo‘lub, Turkistonda hanuz mundog‘ milliy maishatdan olingan katta ro‘mon chiqmag‘on edi. Hattoki bu ro‘mon Petro‘g‘radda muntashir rus jurnallaridan birisida ruscha tarjima etulub bosildi. Bu ro‘mon shunday mohirona yozilg‘on ediki, madrasada qirq-ellik yil turganda ham mundog‘ yaxshi va shogirdlarning madrasada o‘qumay samovarlarda davr surg‘onliklarini yozmoq mumkin emas edi. Dorilfununni tamom qilub chiqishig‘a bir yil qolg‘onda poytaxt, chunonchi, Maskav va Petro‘g‘raddag‘i turkistonli maskavchi boylar hayotidan olub «Poytaxt mehmonlari» nomli bir teatru kitobi yozdi. Bu kitobda ilmsiz boylarning poytaxt no‘mirlarinda til bilmay, ilm bilmay va ajnabiylar tarafindan o‘zlarig‘a qiling‘on haqoratlar g‘oyat mohirona suratda ko‘rsatilmish edi. Bu kitobni ham Muhammadiyor o‘zi ruscha tarjima qilub nashr qildi. Petro‘g‘rad teatrularindan birisida baʼzi bir istudent rafiqlari ila o‘zining maishatini taʼmin qilmoq uchun sahnaga qo‘yub, kitobda eng birinchi bo‘lg‘on xo‘jayin ro‘lini Muhammadiyor o‘zi olub, ko‘b olqishlarg‘a muzohir bo‘ldi. Bir teatrdan rasxo‘ddan tashqari o‘z maishatig‘a sof foyda bo‘lub 3000 so‘m qadar qoldi... Nihoyat, imtihon vaqti yetub, Petro‘g‘rad dorilfununining tib shuʼbasidan birinchi bo‘lub imtihon berub, do‘qturlikka shahodatnoma oldi... Yana vatanig‘a qaytmadi. Bokudagi himmatli boy va o‘zining teatrdan oldig‘i pullari ila bu turkistonli shogird Shveytsariya (Isveychara) dorilfununlarig‘a tajriba uchun yugurdi. Petro‘g‘rad vag‘zalinda kechki po‘ezddan butun maktab orqadoshlari Muhammadiyorni uzatmaqdalar edi. Bir turkistonli kambag‘al bola harakat va g‘ayrat orqasinda Rusiya ulug‘ maktablarin bitirub Ovruponing eng olg‘a ketgan mamlakatlaridan Isveycharag‘a o‘qumoqqa ketadur...
Mana g‘ayrat samarasi, mana g‘ayrat mevasi, mana harakat gullari... ibrat... ibrat... ibrat... Mana «Jamiyati xayriya» foydasi, mana ittifoqlik samarasi, mana birlik mevasi...
Bizning Turkiston bolasi nihoyat «madaniyat yo‘rg‘asi» ila Isveycharaning poytaxtig‘a borub dorilfununning tib sho‘’basina some’ yozildi. Bechora shogird 7 sana Isveycharada ochlik va to‘qlik bilan sabr va sabot ila turdi. Nihoyat, Isveycharadan ham qaytarg‘a yo‘lg‘a chiqub Italiyo — Turkiya — Rumoniyo — Bulg‘oriyo tuproqlari ila aylanub Odesga, Odesdan to‘g‘ri Toshkand va Toshkanddan Bokug‘a keldi. Boku vag‘zalinda butun Boku yosh ziyolilari Muhammadiyorni qarshi olub o‘zining maʼnaviy otasinikig‘a olub tushushub, Muhammadiyorning sharafina 50-60 kishilik bir ziyofat berishdilar. Muhammadiyor Bokuda ochilg‘on Islom tib qursinda 3 yil muallimlik qilub, o‘z vatani Turkistonga qaytmoqchi bo‘ldi. U andagi maʼnaviy otasindan ruxsat olub, jaholat daryosinda sevina-sevina suzmakda bo‘lgan vatani Turkistonga qaytub, qo‘ldan kelgan qadar xizmat qilmoqqa maslahat so‘radi. Maʼnaviy ota ruxsat berub, kechki paraxo‘d iskalasida Boku yosh ziyolilari uzatmoqdalar edi. Maʼnaviy ota ustig‘a «Boku yodgori» yozilg‘on bir oltun soatni Muhammadiyorga berub, andag‘i ziyolilarg‘a qarab bir qisqa nutq o‘qushini Muhammadiyordan tiladi. Muhammadiyor paraxo‘d ustidan turub ziyoli yoshlarg‘a xitob qilub, qisqacha bir nutq o‘qudi. Hozirdan Muhammadiyorni chuchuk ovozlari ila olqishlab, chechaklar irg‘itmoqqa boshladilar. Nihoyat, paraxo‘d hushtak berub, dengiz suvlarini to‘lg‘alandirub Turkistong‘a qarab yurdi...
Muhammadiyorning paraxo‘d ustida ziyolilarg‘a xitoban o‘qugan nutqi:
— Ey, maʼnaviy akalarim! Ey, maʼnaviy otalarim!..
Men bir faqir shogird edim, keng Turkistonning eng qorong‘u go‘shasindan ilm va maʼrifat istab shahringizg‘a keldim. Siz himmatlularning himmati millatparvaronalaringiz ila tahsilimni Rusiya dorilfununlaridan o‘tub, Ovrupo dorilfununlarig‘a qadar yetkuzdim. Ishta bu hammasi «Jamiyati xayriya» va «Nashri maorif» jamiyatlarining samarasidur. Men ham vatanimga bordigim ila qo‘llarimni shumorub jaholatda qolgan qardoshlaringizni uyg‘otmoq va turg‘uzmoqqa g‘ayrat qilamen. Maʼnaviy shahrim bo‘lgan Boku va maʼnaviy aka va otalarim bo‘lgan sizlarg‘a samimiy tashakkurlarimni arz edub, u jaholat daryosining ajdar va baliqlari bo‘lgan biz turkistonlilarning uyg‘onmoqimiz va yo‘l topmoqimizg‘a yordamlashmagingizni hammalaringizdan rijo etaman. — So‘zi shul yerga kelganda, paraxo‘d sekin-sekin qo‘zg‘almoqda edi. — Xayr yashangiz, sog‘ o‘lungiz otalarim, akalarim va suyuklu og‘alarim! — deb nutqini bitirdi.
«Madaniyat balig‘i» suvni o‘rtasindan yorub bir dohiyni va bir xodimni vatanig‘a sudrab olub ketar edi. Nihoyat, latif havoli bahor faslida daraxtlar chiqarg‘on barglar kabi ko‘m-ko‘k, millat dardida yo birorta nozanining ishqida va yo birorta xonimning changalida ezilub yuraklari qizil gul kabi to‘lganlarga eng birinchi tasalli beradirgan va onlarg‘a buyuk ruh va umid beradirgan to‘lqunli dengizdan vahshiy (yovvoyi) odam degan bir narsa yashagan yer yuzig‘a chiqdi. «Madaniyat yo‘rg‘asi»g‘a mindi. Qani haligi yumshoq latif havoli dengizlar va suvlar? Qani haligi dengiz suvlarin to‘lqunlatub yuradurg‘on shamollar? Qani 3 — 4 yil avval Isveycharada, Fransiyada, Italiyoda, xususan, Alp tog‘larida ko‘rilgan latifliklar? Qani Alp tog‘lari ustida ishlab topgan pulig‘a va dunyosiga to‘y qilmay, uloq chopdirmay, bachcha o‘ynatmay, eshon-mullalarg‘a va qorni yo‘g‘onlarg‘a yaltiragan to‘nlar kiyguzmay suyuklu o‘g‘lini o‘qutgan va tarbiya qilgan Isveychara qishloqilari? Qani 7-8 qabatlik ziynatlik tog‘lar qadar xonalar? Hozir onlar yo‘q! Oni o‘rnig‘a pastgina xashak va loydan yasalgan binolar va onlarda safil bir holda yashagan musulmonlar! Topganin bachcha, uloq va ichkulukka ham domla-eshon va boylarga shaldiratub to‘n va zarboblar bergan, boylar qo‘linda qul hukmida bo‘lub yurgan o‘zbeklar, qozoqlar, turkmanlar va hammasi musulmonlar...
Oh... Oh!.. Bu razolat va bu safolatni o‘z millatida, o‘z xalqida ko‘rub, taraqqiy va tamaddunlarni ko‘rmak, ko‘bni bilgan, ko‘bni ko‘rgan va hamma narsadan xabardor Muhammadiyorg‘a g‘oyat og‘ir tuyulur edi... Baʼzi vaqtlarda ko‘zindan yoshlar oqar edi. Oning ustiga vag‘o‘n ichinda pish-pish uxlagan va bilet yo‘qotub kando‘kturlardan tayoq yegan betartib yana musulmonlar edi. Ortuq Muhammadiyor sabr qilub tura olmadi. Po‘ezdning balqo‘nig‘a chiqub uzoqlarda ko‘rungan haybatlik qop-qora va ustlariga ko‘m-ko‘k maysalar o‘sub chiqqon tarixiy tog‘lar, ota-bobolarining davrlarinda onlarga buyuk-buyuk qalʼalik hukmini olgan tog‘lar, tepaliklar, balandliklar, suvlar, o‘rmonlar, daraxtzorlar va qumzorlarni yaltiragan ko‘zlari ila tomosha qila boshladi. Chiroylik manzaralari — uzoq-uzoq, buyuk-buyuk, yashil-yashil va baland-baland tog‘lari Isveycharadan kam emas edi. Nahr-nahr oqub turg‘on suvlari va nima eksa shuni olsa bo‘ladurg‘on mahsuldor tuproqlari ila Amriqodan hech kamligi yo‘q edi. Ilmsiz boylari, johil olimlari, yolg‘on eshonlari va isrofning koni bo‘luvi ila hech bir narsag‘a o‘xshamas edi... Xitoylar ham bu daraja yalqov(xushyoqmas) emas edilar!..
«Xalq o‘z foydasin anglasa, milliy maktab va madrasalar ochsa, Ovrupo dorilfununlarig‘a bolalarin yuborsa, do‘qtur, advokat, muharrir va hunarmand, savdogarlar va muhandis (injener)lar chiqsa, bunlarning har biri o‘z vazifalarinda turub ishlarin tartibi ila yurguzsalar va xalqimizning foydasini kuzatsalar, naqadar oliy va naqadar go‘zal bo‘lur edi!» degan xayollar ko‘ngliga kelur edi. Faqat bunlarni bo‘lishig‘a ko‘zi yetmas edi. Chunki borgan sari orqaga qarab ketmakdamiz... taraqqiy asari hech ko‘rulmasdan bir taraqqiyg‘a ming tadanniy tayyor turadir.
Yo‘q, yo‘q! Faqat Muhammadiyorga o‘xshagan ziyolilardan har shaharda bir-ikki chiqa boshlasa, vujudga chiqar edi, deyarga ham bo‘lur edi... Muhammadiyorning o‘z shahrig‘a kelguncha xo‘b shu fikrlar ila boshi aylandi...
O‘z shahrining istansasi ko‘runa boshladi. Nihoyat, istansag‘a ham kelub tushdi. Yurub-yurub yana o‘z vatani va o‘z joyiga keldi. Muhammadiyor ketgandan beri o‘z shahridan ham 5-10 ziyoli yoshlar yetushgan edilar. Muhammadiyorni onlar kutub oldilar. Arobag‘a o‘lturg‘uzub eski shaharga to‘g‘ri yura boshladilar. Shaharning ruslar turadirgan qisminda ajib darajada o‘zgarishlar: yangi-yangi no‘mirlar, bog‘lar, bog‘chalar, magazinlar, tiatrular, maktablar, «Metro‘po‘l», «Rosi», «Rusiya», «Maskva» no‘mirlari, yo‘llar tosh, ko‘chalar keng, elektrik fonarlar Isveycharaga o‘xshar edi!.. Faqat shaharning musulmonlar turadurgan qismi avval qanday bo‘lsa, yana shunday erdi! Yana xafalik. Muhammadiyor o‘z havlisining oldiga kelub tushdi. Hovlisining imoratlarini Ovrupo usulida solingan ko‘rdi. Ul imoratlarni soluvchi u 125 so‘mg‘a 4 oyg‘a Muhammadiyordan ijaraga oluvchi rus ekan. Kirub Muhammadiyor rusga o‘zin tanitdi. Rus Muhammadiyorg‘a qarab:
— Sizdan men muni ijaraga 4 oyg‘a oldim. Olti oy o‘tdi — hech kim chiqmadi, bir yil o‘tdi — hech kim chiqmadi. Uchinchi yilda men ushbu imoratni soldim. 5-10 ming so‘m ketdi. Faqat bundan uch yil avval sarf qilgan pulimni imoratingizdan chiqarub oldim. Uch yildan berli uch ming so‘mdan 9 ming so‘m foyda qildum. Joyingizni tezlik ila bo‘shatub beraman, ham qo‘lingizg‘a 5 ming so‘m pul beraman, qolganini afu etasiz, — dedi.
Muhammadiyor:
— Agarda joyingiz bo‘lmasa o‘turub turung. Menga yolg‘uz shul joydan ikki adad xona bersangiz bo‘lur, — desa ham, rus:
— Menim boshqa yaxshi katta joyim bor, shunga ko‘chaman. Men sizga 9 ming so‘m qilgan foydamni bersam ham bo‘lur edi, ammo 4 ming so‘m orada baʼzi islohlariga ketdi, — dedi.
Muhammadiyor suyuna-suyuna rizo bo‘ldi. Ertasi kuni rus hovlisini bo‘shatub, 5 ming so‘m berub ketdi. Muhammadiyor keng joyda rohat-rohat tura boshladi. Ostidagi magazinlarni yana ijaraga qo‘yub, hukumatning ruxsati ila yuqori xonada bir xususiy shifoxona ochdi. Boylardan olub, hech narsasi yo‘q faqirlarni pulsiz davolay boshladi. Har kuni 40-50 so‘m do‘qturlikdan husuli bor edi.
Qishloqning bir yeridan ikki tanob keladirgan bir bog‘cha olgan edi. Muhammadiyorning g‘ayrati ham xudo bergan baxti ila neft (yoqiladirgan yog‘) koni chiqdi. Hozir Muhammadiyorg‘a milio‘nlar ila ish ko‘rurga to‘g‘ri kelur edi. Bir tarafdan o‘z ishlarini yo‘lg‘a qo‘yub, ikkinchi tarafdan yonig‘a 5 — 10 miqdori ziyolilardan olub ruxsatli «Jamiyati xayriya» ochdi. «Jamiyati xayriya»ga o‘zi ko‘b oqcha berdi. Shaharda bir musulmon qirotxonasi ochildi. Uchinchi yili Muhammadiyor haftalik «Vatan» ismli bir rasmli jurnal ila «Xabar» ismli kundalik bir gazita nashr etarga boshladi. Muhammadiyor bir hunar maktabi ocharg‘a tashabbuslar qilsa ham, ko‘b monelar chiqub oni o‘rnig‘a yozlik muallimlar qursi ochilub, yoz vaqtida muallimlarga har xil taʼlim yo‘llari, tarbiya usullari haqinda o‘qutmoqlar va leksiyalar boshlandi. Shundog‘ qilub kichkina bir shaharda maorifxonalari ko‘paymoqda va boshqa shaharlarga o‘rnak bo‘lmakda edi. Butun turk-totor jaridalarinda Muhammadiyorni ismi «do‘qtur xodimi millat Muhammadiyor» atalmakda edi...

1914$kitap$, 1312) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- bogchasaroy-fontani (3 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('bogchasaroy-fontani', $kitap$Pushkin, Lermontov$kitap$, array['siir', 'klasik']::text[], '#22405E', '#E7F0F8', null, $kitap${"tr": "Puşkin'in Bahçesaray Çeşmesi ve Lermontov'un Demon'u: Rus şiirinin iki büyük destanı, Usmon Nosir'in Özbekçe şiir çevirisiyle.", "en": "Pushkin's The Fountain of Bakhchisaray and Lermontov's The Demon, two great Russian narrative poems in Usmon Nosir's Uzbek verse translation.", "uz": "Pushkinning «Bog‘chasaroy fontani» va Lermontovning «Demon» dostonlari Usmon Nosir tarjimasida."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('bogchasaroy-fontani', 'uz', $kitap$Bog‘chasaroy fontani va Demon$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'bogchasaroy-fontani' and lang = 'uz' and idx >= 3;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bogchasaroy-fontani', 'uz', 0, $kitap$Bog‘chasaroy fontani (Pushkin)$kitap$, $kitap$Men ham ko‘plar kabi ko‘rgandim bir chog‘,
Baʼzilar endi yo‘q, o‘zgalar yiroq…
Saʼdiy

Qovoq solib o‘tirar Garoy.
Lablarida kahrabo chilim.
Dahshatli xon atrofida jim
Bosh egib tek turardi saroy.
Jimjit edi butun koshona:
Hamma xonning xafa yuzidan,
G‘am va o‘yli g‘azab izidan
Payqar edi mubham nishona.

Ammo mag‘rur sohibi farmon.
Qo‘llarini bir siltab soldi:
Barcha sekin tarqaldi har yon.
Ko‘shklar aro bir o‘zi qoldi:
Erkin nafas oldi siynasi.
To‘lqinlanib buzmay sukutni
O‘ynab turgan ko‘rfaz oynasi
Aks etgandan qora bulutin
Uning jiddiy manglayi ayon
Dil to‘lqinin aylardi bayon.

U mag‘rur dil ne g‘am-la o‘lmish,
Qanday fikr bilan band bo‘lmish
Yana Rus-la jang qilmoqchimi,
Yo Polshani tang qilmoqchimi,
Nega xafa, ne u sindirar,
Va yo qonli o‘chmi yondirar.
Yoki qo‘shin aylamish isyon.
Yoki tog‘li xalq janglaridan,
Genuyaning‘ nayranglaridan
Tashvish tortib o‘ylanarmi xon?

Yo‘q, endi u charchab qolmishdir.
Zerikmishdir shuhrat, zafardan.
Berahm qo‘l ortiq tolmishdir.
Xayol uzoq qondi safardan.
Nahot, haram ichra xiyonat,
Nahot, yelga uchib diyonat,
Asira qiz jinoyat qilmish,
Kofirga dil inoyat qilmish?

Yo‘q, G‘aroyning‘ xotinlari hech
Bunday ishga jurat qilmaslar,
Mungli nola chekib erta-kech,
Yomonlikni asti bilmaslar.
Oyna uyda o‘sar gul kabi,
Oy yuzlari zindon ichra berk,
Zulm ostida go‘yo qul kabi
Ularda had yo‘kdir, yo‘qdir erk,
Oyu yillar navbatma-navbat
G‘amgin oqin bilan o‘tarlar.
Bildirmasdan yoshlik, muhabbat
Barchasini olib ketarlar.

Kunlar birday kechadir g‘amda,
Bitta-bitta imillar soat.
Yalqovlik amr etar haramda,
Kam ko‘rinar safo-farog‘at.
Yosh juvonlar qayg‘uga to‘lib,
Bir ish qilib ovunmoq bo‘lib,
Zeb berishib kiyim kiyishar,
Gaplashishar, o‘ynab yeyishar.
Yoki o‘ynoq suvlar sasida,
Toza, shaffof zamzamasida
To‘p-to‘p bo‘lib sayr etishadir
Chinorlarning‘ zich soyasida.
Ortlarida ularni poylab,
Yovuz og‘a yurar hay-haylab,
Undan qochish, berkinish bekor:
Hasadli ko‘z, ding qulog‘i bor.

U hiylakor, u laganbardor.
Har bir ishdan voqif, xabardor.
Unga ko‘ra o‘rnashmish mangu
Abadiy bir tartib saroyda,
Unga xonning izmi har joyda
Yagona bir qonundirki, u
Uni Qurʼon farzidek bilar;
Dilda saqlar va bajo qilar.
Uning ko‘ngli sevgi istamas,
U but kabi sezgidan mahrum,
U hissizlik domida mahkum,
Na ko‘z yoshi, na yumshoq nafas,
Na taʼnaga bermas eʼtibor;
Asiralar chekkan ohu zor
Unga asti qilmaydi taʼsir;
Pinagini buzmaydi taqir;
Yolvorishga quloq solmaydi;
Haqoratni qilmaydi pisand.
Hech na uni yumshatolmaydi,
Tosh qalbi-la mag‘rur va xursand.

Unga xotin odati maʼlum,
U ko‘p ko‘rmish, har yerda har zum.
Hurlikda ham, erksizlikda ham
Yumshoq nigoh, ko‘zlardagi nam
Ko‘ngliga hech hokim bo‘lolmas.
U ularga ortiq ishonmas.
Soch yozishib haram qizlari —
Asiralar cho‘milar ekan,
Sehr sochgan go‘zal yuzlari
Chashmalarda ko‘milar ekan.
Qip-yalang‘och qizlarga loqayd,
Beeʼtibor termilib, shu payt
U poyloqchi hozirdir yana,
Tutqunlarga nozirdir yana.

Kechalari barg ham mizg‘iru,
U uxlamas. Ohista bosib,
Har eshikka bir quloq osib,
Haram ichra tanho izg‘ir u;
Kim dam olar, kim tushda ingrar,
Kim oh tortar — hammasin tinglar
Uydan uyga bildirmay ko‘chib
Keng tashlaydi u makkor domni;
Birontasi sandirab, cho‘chib
Tilga olsa begona nomni,
Yo mabodo do‘stiga bir oz
Taqdiridan koyib, qilib roz
Dildagini aylasa izhor,
Balolarga bo‘lar giriftor!

Garoy nega tinmay chekar g‘am?
Chilim o‘chib qolmish qo‘lida.
Botinolmay dam olgani ham
Ostonada, xonning yo‘lida
Imo kutib turadir og‘a,
Ibo tutib turadir og‘a.
O‘yga botgan hukmdor turar:
Oldidag‘i darcha ochiq, u —
Ko‘ngli cheksiz qayg‘uga to‘lgan.
Indamasdan ohista yurar
Kechagina sevimli bo‘lgan
Xotinlarin qabriga to‘g‘ri.

Xonni kutib, ko‘rish ko‘yida,
O‘ynab turgan fontan bo‘yida
Ipak gilam uzra o‘ynashib,
Bir to‘da sho‘x qizlar osuda
O‘ltirishar edi yayrashib:
Bolalarday shodlanib, suvda
Marmar tubda ko‘ringan liqqa
Gir-gir yuzib yurgan baliqqa
Termilishar edi yayrashib.
Gohilari unga ataylab
Oltin sirg‘a tashlardi boylab.
Joriyalar atrofda xushbo‘y
Sharbat tashib yurardi. Nogoh,
Shirin qo‘shiq, jaranglagan kuy
Bor haramni ayladi ogoh:

Tatarqo‘shig‘i

I
Yig‘i, jafolarni boshdan ko‘tarib
Tangri o‘zi berar har kimga ehson:
Baxtiyordir, yillar so‘nggida qarib
Makka borib ziyorat qilgan inson.

II
Baxtiyordir Dunay sohillarini
Qoni bilan taqdis etgan bahodir.
Jannat qizi yozib kokillarini
Unga shirin kulgi bilan boqadir.

III
Ammo, Zarema, eshitgil tag‘in,
Dunyo va rohatga bermay eʼtibor.
Xuddi gulday seni o‘z quchog‘ida
Erkalatgan hammasidan baxtiyor.

Ular kuylar. Ammo qani u,
Muhabbatning yulduzi qani.
Haram ko‘rki — kunduzi qani.
Qayda qoldi Zarema bonu?

Hayhot, uning‘ gul rangi so‘lmish.
Hayhot dili qayg‘ug‘a to‘lmish,
Maqtovlarga solmaydi quloq,
Ko‘zlarida yosh buloq-buloq,
Yashin urgan xurmodek qaddi
Bukilmishdir, yo‘q endi haddi.
Hech na unga yoqmasdan qoldi,
Chunki, Garoy boqmasdan qoldi.
Vafosizlik qildi xon… Ammo,
Ey gurji qiz, sen-la chiroyda
Kim tenglashar? Hattoki oy-da
Daʼvo qilsa, bo‘lur muammo.

Chambar qilgan soching, ey pari,
Ilon kabi yurak yoradir.
Yarqiragan ko‘zing javhari
Kundan yorug‘, tundan qoradir.
Dil dardini kimlarning sasi
Sendan kuchli bayonlay bilar?
Kimning shirin-shakar bo‘sasi
Senikidan jonlilik qilar?
Senga bir yo‘l ko‘ngli tushgan er
Qanday qilib boshqa ko‘rkni der?

Lekin, loqayd, zolim Garoyxon
Haramiga Polsha qizini
Asir qilib olgandan buyon.
Sendan nari tutib o‘zini,
Xo‘rlab seni tashlab qo‘ydi-yu,
O‘zi g‘amgin, tunlar beuyqu
Tanholikni ayladi odat.
Qo‘llaringdan ketdi saodat!..

Yosh Mariya yaqindagina
O‘zga diyor ko‘kini ko‘rdi:
Gulday ko‘rki bilan qizgina
O‘z yurtida gullab yururdi.
Faxrlanar edi u bilan
Qarib qolgan otasi har on,
Lobarim,— deb, maqtanuv bilan
Erkalatar edi bearmon.
Uning bola erki chol uchun
Qonun edi, tinglardi butun…
Cholni qiynar edi bir tilak:
Istardiki, baxor kunidak
Ochiq bo‘lsin qizining‘ baxti,
Xushnud kechsin umrbod vaqti,
Zarragina qayg‘u ham uni
Ranjitmasin,— der edi u chol.
Hech bir narsa biron dam uni
Lanj etmasin,— der edi u chol.
Hatto erga chiqqanida ham
Xotirlasin,— derdi,— tush kabi
O‘tib ketgan, g‘unchaday sabiy
Betashvishu beozor, beg‘am
Yashnab yurgan qizlik chog‘ini,
Osmonday keng erk quchog‘ini.

Uning‘ yumshoq sevimli nozi,
Tabiati, laziz ovozi,
Yonib turgan moviy ko‘zlari,
Dona-dona shirin so‘zlari
Bir-biridan jozibadordi;
Hammasida ajib kuch bordi.
Ochiq qo‘lli, saxiy tabiat
Ayamagan edi borini;
Sanʼat bilan u najib xilqat
Bezar edi gul diydorini.
Sehr to‘la arfa bilan qiz
Uy bazmini jonlantirardi.
Amaldorlar, boylar izma-iz
Orqasidan izlab yurardi.

Yigit-yalang «Oh…» deb o‘yida,
Azob chekar edi ko‘yida.
Lekin, go‘dak bola edi u,
Ko‘ngli ishqni bilmasdi aslo.
Na kamu ko‘st, na g‘am, na qayg‘u,
Yuragini tilmasdi aslo.
Otasining qasrida ozod
O‘rtoqlari bilan o‘ynab shod,
Uchar qushday hur va xursanddi.
U ko‘pdanmi bu yerda bandi?

Bir vaqt tatar to‘plari mahkam
Daryo kabi Polshani bosdi;
Xirmonlarga tushgan yong‘in ham
Bu qadar tez yoyilolmasdi.
Kunpayakun bo‘lib urushda
Etim qoldi gullab yotgan yurt,
Bu berahm yovuz yurishda
Faryod soldi qonga botgan yurt.
Butun atrof qayg‘uga toldi:
U kulgilar, o‘yinlar bitib,
Erkalatgan qo‘yinlar bitib,
Hashamatli saroy bo‘sh qoldi.

Mariyaning uyi jimjit, bo‘sh…
Uy maʼbadi ichra bir to‘da
Mumiyalangan o‘liklar xomush
Rohat qilib, sovuq uyquda
Knyazlikka maxsus nishon-la,
Oltin toj-la, haybatli shon-la
Yotar ekan, u yerda yana
Paydo bo‘lmish yangi sag‘ana…

Ota go‘rda, asoratda qiz.
Koshonada baxil bir voris
Amri farmon berib yuradir,
Tavqi laʼnat ostida, beor
Xarob bo‘lgan yurtni aylab xor
Badnom etib, yerga uradir.
Hayhot! Saqlar qo‘ynida quldek
Bog‘chasaroy yosh knyaz qizin,
Erksizlikda yosh to‘kar, guldek
Sarg‘aytirib Mariya yuzin.
Ayaydi u baxtsizni xon:
Uning munggi, u chekkan fig‘on
Uyqusini bezovta qilib,
Garoyga hech bermaydi omon.
Bechoraga xon rahmi kelib,
Qatʼiy haram qonunlarini
Yumshoq tutar unga ataylab.

Tund poyloqchi na kun, na tuni
Qiz oldiga kirmaydi poylab;
Yotar paytda joyiga uni
Uning g‘amxo‘r, parvoli dasti
Olib chiqib yotqizmas asti;
Mariyaga nigoh tikmakka
Botinolmas uning kir ko‘zi;
Joriyasi bilan qiz yakka
Xilvat uyda cho‘milar o‘zi;
Asiraning g‘amgin oromin
Buzib qo‘ymay, bo‘lmay, deb zomin
Xon o‘zi ham qo‘rqar ichida:
Haramning bir yiroq burchida
Unga yashash ijozat etgan,
Go‘yo, unda samoviy bir jon
Yashiringan, uzlatga ketgan.

U yerda hech tinmasdan hamon
Aziz qizning‘ oldida butun
Chiroq yonib turar kunu tun.
U yerda qiz ko‘nglin yupatib
Masʼud kechgan o‘tgan zamon-la
O‘z yurtini dilga eslatib,
Umid yashar yuvosh imon-la.
U yerda yosh to‘kar tinmay qiz
Kundoshlardan narida, yolg‘iz.
Lekin atrof g‘arq bo‘lmish yaksar
Tentaklarcha bir ishrat ichra.
Mo‘jiza-la ajralgan hujra
Yosh sanamni berkitib asrar.
Ozg‘in o‘ylar qurboni u dil,
Buzuq kayflar orasida ham,
Bir garovni saqlaydi har dam
Bir ilohiy his-la muttasil…

Tun qoraydi, bosdi qorong‘u
Tavridaning gul bog‘larini;
Bor olamni mast qildi uyqu,
Gullar yig‘di yaproqlarini,
Uzoqlardan bulbul zorini
Eshitaman: oy diydorini —
Ko‘rsatadir yulduz ketidan;
Ko‘m-ko‘k, toza osmon betidan
Nur to‘kadir gulzor bog‘larga,
Vodiylarga, o‘rmon, tog‘larga.
Bog‘chasaroy ko‘chalarida
Kechki paytlar oq ro‘mol o‘rab,
Oppoq oydin kechalarida
Bir-biridan hol-ahvol so‘rab,
Gaplashishib o‘tirish uchun
Oddiy tatar xotinlari tek
Lipillashib yengil soyadek
Uydan uyga kezishar butun.

Saroy tingan, uxlagan haram
Tinch rohatga cho‘mib parvosiz:
Tun tinchligin biron narsa ham
Buzolmaydi. sodiq muhofiz
O‘zi kezib chiqib bor-yo‘qni,
Yotmish; ammo tinch qo‘ymas tashvish
Hatto unda uxlagan ruhni.
Xiyonatni kutib xavflanish
Orom bermas asti ham bunga:
Goh kimningdir shitirlagani,
Goh birovning pichirlagani,
Goh qichqiriq eshitilar unga.
Bekorlarga aldanib birdan
Sapchib turar, qaltiroq bosar;
Atrofiga tinch quloq osar…

Hamma sokin, sas yo‘q bir yerdan:
Marmar hovuz ichra o‘ynashar
Faqat bulbul dili poralar,
Faqat shirin kuy favvoralar
Sevimli gul uzra kuylashar…
Bular uni uzoq band etar,
Yana takror uyquga ketar.
Qanday xushdir bilguvchilarga
Sharq kechasin qora chiroyi!
Payg‘ambarni sevguvchilarga
Qanday shirin boqadir oyi!

Ularning‘ uy-o‘choqlarida,
Maftun etar gul bog‘larida,
Oy ostida sirlarga to‘lgan,
Tinchlik bilan hamsuhbat bo‘lgan,
Shahvat bilan dardu farog‘at
Tashib yotgan haramlarida,
Kechalarning tinch damlarida
Qanday ko‘rk bor, qandayin rohat!
Xonning hamma xotinlari tinch
Uxlar edi, bittasi notinch,
Uxlay olmay, o‘rnidan turib,
Eshigini ochdi-yu, asta,
Bitta-bitta ohista yurib
Tashqariga chiqdi birpasda…

Kushday mudrab, ko‘zi ilinib
Qari og‘a oldida yotar.
Agar bu ish unga bilinib
Qolsa, umri qayg‘uga botar…
Oh, u cholning‘ qattikdir qalbi.
Yalinganga bermas eʼtibor:
Uyqusi ham aldamchi, ayyor!
Yonboshidan sekin, ruh kabi
Sezdirmasdan o‘tib ketdi u.
Bir eshikka borib yetdi-yu,
Titrab sekin ochdi qulfini…

Ichkariga kirdi, ham uni
Sirli vahm bosdi shu zamon.
Ajablanib boqdi to‘rt tomon:
Shamdon yonar, to‘kar so‘nik nur,
Yaltiraydi burchakda bir but,
Qiz yotadir, yuzida sukut,
Ko‘ksida xoch porlab ko‘rinur.
Ey gurji qiz, bular hammasi
Eslatdilar senga moziyni,
Go‘yo o‘tgan kunlarning sasi
Aytgan kabi bo‘ldi rozini.
Ko‘z o‘ngida tinch rohat bilan
Uxlab yotar u knyaz qizi,
Qizlikka xos harorat bilan
Anor kabi qizarib yuzi.
Oshkor ekan sarin yosh izi,
Zaif kulgi ostida yonar:
Yomg‘ir yuvib, o‘chib ketgan rang
Oyning xira nurida arang.
Xuddi shunga o‘xshab tovlanar.

Go‘yo, jannat o‘g‘li osmondan
Uchib tushib, uxlab yotganday.
Asiraga achinib jondan
Uyqusida yig‘lab yotganday…
A, Zarema, ne bo‘ldi senga!
Chidolmadi, qalbi siqildi,
Beixtiyor yerga yiqildi.
Va yalinib: «Achingil menga.
Rad etmagin arzimni!» — dedi,
Uning so‘zi, u chekkan fig‘on
Uxloq qizni cho‘chitib shu on
Tinch uyqudan uyg‘otgan edi.
Knyaz qizi turib, oldida
Begona bir xotinni ko‘rdi;
Ko‘rqib, unga qarab oldi-da,
Hayajon-la qaltirab so‘rdi;
«Kimsen? Tunda, tanho nechun sen
Bu yerdasen?» — «Senga keldim men
Meni saqla; taqdirim uchun
Menga faqat qoldi bir chora…
Rahm aylasang, yo‘qolsa zora
Umrim ufqin qoplagan tutun.
Baxt qo‘ynida ko‘p huzur qildim,
Na qayg‘uni, na g‘amni bildim…
O‘tdi orom bergan u soya,
Tingla, halok bo‘lmayin zoye,
Men bu yerda tug‘ilganim yo‘q,
Mening yurtim yiroqdir, yiroq…
O‘tgan kunlar, u dardli firoq,
Yodimdadir hali ham to‘liq.
Yodimdadir gullagan bog‘lar,
Osmon bilan o‘pishgan tog‘lar,
Tog‘dan oqqan irmoqlar, soylar,
O‘tib bo‘lmas o‘rmon-to‘qaylar;
Yodimdadir kechgan saodat,
O‘zga qonun, o‘zga bir odat.

Ammo, qanday taqdir-la nechun
O‘z yurtimdan ayrilganimni,
Bu yoqlarga qayrilganimni
Bilmayman men; faqat, qora tun
Elkan uzra turgan odamu
Hamda dengiz esimda xolos…
Shu choqqacha qo‘rqinch va qayg‘u,
Alamlardan men edim xalos.
G‘avg‘odan chet tinchlikda xandon
Haram ichra gullab yurardim,
Itoatli ko‘ngil-la har on
Ishq darsini kutib turardim;
Bu yashirin orzularim tez
Ushaldilar. Konli urushdan
Charchab dahshat sochgan yurishdan
Qaytib keldi haramg‘a xunrez.
Taʼzim qilib, xonning‘ oldiga
Biz hammamiz chikdik. U menga
Diqqat bilan indamay, so‘zsiz
Ochiq, nurli nazarin soldi,
So‘ngra, meni chaqirib oldi…

Shundan beri biz kami ko‘stsiz
Tinim bilmay, rohatda masrur
Nafas oldik baxt bilan har dam;
Biron yo‘l ham na fitna, na dam;
Na tuhmatu na shubha, qusur,
Na azobli rashkning sitami.
Na xafalik va na alami
Bizga tashvish sololmagandi,
Vaqtimizni ololmagandi.
Mariya, sen duch kelding unga.
Bir ko‘rishda xush kelding unga…
Shundan berli ko‘ngli toraydi.
Jinoyatli o‘y-la qaraydi!

Xiyonat-la yetkazib ozor
Eshitmaydi hech xitobimni,
So‘ramaydi asti tobimni.
U noladan, fig‘ondan bezor;
U eskiday menga topinmas,
Menda endi eskiday boqmas,
Na shirin so‘z va na ko‘hna his,
Go‘yo bitgan, go‘yo topilmas.
Jinoyatga bedaxlsan sen,
Men bilaman, ayb senda emas…

Tingla meni: chiroyliman men.
Menga hech kim tenglasha olmas.
Bir sengina haramda butun
Raqib bo‘la olarding‘ menga:
Ammo, aytib qo‘yay men senga,
Tug‘ilganman ehtiros uchun,
Sen men kabi seva olmaysan;
Sovuq ko‘rking bilan sen nechun
U bir ojiz dilni qiynaysan?
Na haqing bor, na hadding sening,
Qo‘y Garoyni menga; u mening.

Bo‘salari yonar betimda,
Issig‘i bor hali etimda,
Menga qatʼiy qasamyod etgan.
Borlig‘im-la ko‘pdan armonin.
O‘y va xohish, butun farmonin
Birga qo‘shgan, ittihod etgan:
Xiyonati meni o‘ldirar,
Xazon etar, gulday so‘ldirar…
Men yig‘layman: ko‘rgin, tizzamni
Buqdim endi qarshingda, mana,
Sarg‘aytirma mening‘ yuzimni,
Yalinaman, qaytarib yana
Sevinchimni, oromimni ber.
Ul burungi Garoyimni ber…
Menga zarra etma eʼtiroz:
U meniki: senga asirdir,
Yo‘llaringda ko‘zi basirdir.
Xoh tahqir-la, xohi qilib roz,
Ne istasang, aylagil shuni,
Ammo, bezdir o‘zingdan uni.
Ont ich… (Garchi, men Qurʼonni deb,
Muhabbatni hamda xonni deb,
O‘z dinimni otgan bo‘lsam ham,
Ammo, mening onamning dini
Sening dining edi) kel, meni
Xalos ayla, yod etki qasam,
O‘sha dil-la ont ich Garoyni
Zaremaga qaytarmoq uchun…
Ammo tingla: esla xudoyni,
Gar, yo‘q desang, xanjarning‘ kuchin
Ko‘rsatmoqqa qodirman oz-moz,
Zero, mening vatanim Kavkaz».

Shu so‘zlarni aytdi-da, birdan
G‘oyib bo‘ldi darrov u yerdan,
Taʼqib etmoq uchun izma-iz
Botinolmay, dov qilmay dili,
Orqasidan chiqolmadi qiz,
U azobli ehtiros tili
Beayb qizga asti maʼlummas:
Ammo, uning ovozi, u sas
Sal anig‘u ajoyib edi,
Qo‘rqinch edi, g‘aroyib edi.
Qanday yoshlar, qandaydir faryod
Bu xo‘rlikdan aylaydi ozod?
Ne kutadir uni? Nahot, u
Qolgan achchiq yosh kunlarin, bu —
Asoratda o‘tkazadir xor?
Ey xudoyim, ey parvardigor!
Agar Garoy baxtsizni mangu
U mahbusday unutsa edi,
Yo, g‘amlardan xalos aylab u,
Tez o‘limga yuz tutsa edi,
Qanday shodlik bilan g‘am to‘lgan
Bu jahonni otar edi qiz!
Ko‘pdan o‘tgan hayotning laziz
Lahzalari, ko‘pdan yo‘q bo‘lgan!
Ne bor endi unga dunyoda!
Vaqti yetdi, kutarlar uni:
Katta ochib tinchlik qo‘ynini
Chaqirarlar uni samoda.

Kunlar o‘tdi, ketdi Mariya,
Tarki umr etdi Mariya.
Ko‘pdan orzu etgan olamni
Yangi malak kabi yoritdi.
Ammo, uni, go‘zal sanamni
Nelar siqdi? Nelar horitdi?
Nechun, nechun daf etdi tobut?
Nelar uni ayladi nobud?
Asoratmi, hasratmi, g‘ammi,
Erksizlikda tortgan sitammi,
Kasallikmi yo boshqa bir sir,
Kim biladi? O‘lmish bexabar…

Latofatli Mariya o‘lmish…
U yosh g‘uncha ochilmay so‘lmish!..
Bo‘shab qolmish tumraygan saroy;
Uni yana qoldirmish Garoy;
Yana o‘zga qirg‘oklar tomon,
Yovuz yurish boshlamish yomon,
Tag‘in to‘fon, bo‘ronlar aro
G‘amgin uchar qon qusar xunrez.
Ammo, uning yuragi qora,
Olovlanar unda boshqa his.
U ko‘p choqlar to‘qinishlarda
Qilichini tikka ushlar-da,
Yana birdan qotib qolardi,
Jinnilarcha nazar solardi
Atrofiga bo‘zarib, go‘yo
Vahimaga to‘lganday dili,
Allanelar g‘o‘ldirab tili
Yosh to‘kardi bamisli daryo,
Unutilgan u sodiq haram
Xon yuzini ko‘rmaydi bu dam;

Unda, azob qo‘ynida mahkum.
Sovuq muxsiy qo‘lida mazlum.
Qarimoqda xotinlar g‘amda.
Ko‘pdan ular ichra haramda
Gurji xotin ko‘rinmas; uni
Muhofizlar daryoga otgan,
Bechora suv ostiga botgan…
Knyaz qizi mahv o‘lgan tuni
Bajarilib bu qonli sazo
Ko‘zin yumgan Zarema… Evoh,
Qandaygina bo‘lmasin gunoh,
Ko‘p dahshatli bo‘lgan bu jazo!
Kavkaz oldi tuproqlarini,
Rusiyaning tinch qishloqlarini
Urush bilan qilib ming vayron
Tavridaga qaytib keldi xon.

Saroyning chet burchini saylab.
Mariyaga esdalik aylab
Marmarlardan yasatdi fontan.
Tepasiga xoch o‘rnatilmay,
Musulmonlar oyi osilmish.
(Bu albatta, bo‘lmag‘ur bir ish:
Nodonlikning‘ aybi butunlay).
Yovuzlar bor, kechib ko‘p yillar
Hali uchib ketmagan ular
Hali marmar hovuzdan suvlar
Qirg‘oqlardan toshib guvillar.
Tinim bilmay, to‘xtamay bir on
Dona-dona yosh to‘kar fontan:
O‘g‘li harbda jon bergan ona
Xuddi shunday yig‘laydi yana…
O‘tmishning bu rivoyatini
U yoqlarda qizlar bilishgan,
So‘ngra g‘amgin haykal otini
«Yosh fontani», bo‘lsin deyishgan.

Men shimolni tashlab nihoyat,
Bazmlarni ko‘pga unutib,
Bog‘chasaroy tomon yo‘l tutib,
Mudroq ko‘shkni qildim ziyorat;
Xalq ofati, jangari tatar
Ishrat qilib, bazmlar qurgan
Urushlardan so‘ngra bexatar
Bekami ko‘st farog‘at surgan
Tinch uylarda, bog‘larda sezdim —
Xamon rohat yashar kunu tun;
Suvlar o‘ynar, gul chechak otar,
Tok zanglari tovlanib yotar,
Devorlarda yarqirar oltin.
Men u yerda tinmay oh urib,
Yig‘lab, haqiq tasbeh o‘girib,
Bahorida yashnamay so‘lgan
Xotinlarning‘ makoni bo‘lgan
Panjarali darchalar ko‘rdim,
Kungurali parchalar ko‘rdim.

Ko‘rdim xonlar qabristonini;
Xo‘jalarning‘ so‘ng makonini.
Go‘rlardagi marmar ustunlar
Go‘yo taqdir haqida sekin
Hazin-hazin taratib unlar
So‘zlaganday tuyuldi… lekin,
Xonlar qani? Qayda u haram?
Butun atrof mukaddas va jim,
O‘zgarmishdir… ammoki, u dam
Bu bilan band emasdi dilim:
Oq gullarning‘ mayin nafasi,
Fontanlarning‘ kuylagan sasi
Jazb ayladi, qildi faromush,
Ixtiyorsiz, menda aqli hush
Nomuayyan to‘lqinga tushdi.
Shunda saroy ichida bir qiz
Soya kabi sirli va izsiz
Ko‘z oldimda lipillab uchdi!..

Do‘stlar, kimning soyasin ko‘rdim?
Ayting menga, men sizdan so‘rdim:
Kimning shakli meni o‘sha chog‘
Taʼqib etgan edi? Kim edi?
Hayhot! Butun atrof jim edi.
Mariyaning toza jonimi,
Yo, Zarema rashk bilan to‘lib
Bo‘sh haramda bir ko‘lka bo‘lib
Ko‘z oldimda o‘tgan onimi?

Esimdadir shunday bir chiroy,
Xuddi shunday sevimli nigoh…
Dil o‘shanga ketar butunlay,
Surgunda ham g‘ussasi, evoh,
Qalbimdadir, tillarimda — oh…
Ey aqlsiz! Bo‘ldi! Endi bas,
G‘ussa chekma, hech foyda bermas.
Bebaxt ishqning‘ notinch, noiloj
Oromiga bermishsan xiroj.
Hushingni yig‘, to‘siqlarni buz,
Tokaygacha sen ojiz mahbus
Kishanlarni o‘pib yotasan?
Tokaygacha yengil tor bilan,
Bu olamda ohu zor bilan
Jununingni oshkor etasan?

Men muzaning muxlisi, yori,
Men tinchlikning‘ murid, xushtori
Tezda butun shuhrat o‘ylari
Ham sevgini tamom unutib,
Yana sizga tomon yo‘l tutib
Ko‘raman, ey Solgir bo‘ylari!
Xotiralar asiri bo‘lib,
Men boraman o‘sha yoqlarga,
Dengiz bo‘yi baland tog‘larga.
Yana Tavrid suvlari to‘lib
Xursand etar haris ko‘zimni,
Hur sezarman yana o‘zimni.
Sehrli yurt, diyda yupanchli!
Yuragimning erka quvonchi!
U yerlarda harna jonlidir:
O‘rmon, vodiy, gulistonlik qir,
Uzumlarki, yoqut, kahrabo,
Teraklaru suvlar salqini;
Erta bilan quyosh yolqini
Taralganda, esganda sabo,
Ayiq tog‘ning‘ aylanasida
Zangor havo yarqirar ekan,
Tiniq, ko‘m-ko‘k suvning pastida
Qizil nurlar barq urar ekan,
Toklar oshib, qirg‘oq yo‘llardan
Uchar ekan yo‘lchining toyi,
Uning hissin o‘ngu so‘llardan
Jazb etadi bu yer chiroyi!..$kitap$, 1135) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bogchasaroy-fontani', 'uz', 1, $kitap$Demon — birinchi bo‘lim (Lermontov)$kitap$, $kitap$I

Quvg‘indi ruh, qayg‘uli Demon
Gunohkor yer uzra uchardi.
Masʼud kunlar xayoli shu on
Ko‘z oldidan bir-bir o‘tardi:
Malak edi toza va maʼsum,
Xandon edi arshi-aʼloda.

Hatto yulduz moviy samoda
Aylar edi unga tabassum.
Tashna boqar edi har zamon
Olov sayyoralar diyori,
Quyuq tumanlarning qo‘ynidan
Asta kechgan karvonlar sari.

U zamonlar, dargohi ulug‘
Xudovandni sevar, inonar
Edi. Na kin, na shubhasi bor
Bu baxtiyor va to‘ng‘nch maxluq!
Bekor, beburd kechgan asrlar
Vasvasaga solmagan, imon
Toza edi… Tag‘in nimalar…
Eslagani yo‘q edi imkon!

II

Jahon dashti ichra bevatan
Kezar sarson, quvilgan nabi.
Yillar o‘tar, yana yillarday
Navbat ketar, minutlar kabi.
Shod emas u, ki yerda xoqon
Fanoni der, istar farog‘at,
Shuning uchun har yerda, hamon
Zavq olmasdan, sochar sharorat.
Sanʼatining cheki yo‘q ko‘kday,
Xohishiga qarshilik ko‘rmay
Shuncha kezdi, shunchalik yurdi…
So‘ng nihoyat, ko‘ngliga urdi.

III

Go‘zal Kavkaz osmoni — shisha,
Qanot qoqar jannat matrudi.
Pastda Kazbek. Unda hamisha
Qor yarqirar — olmos xududi.
Chuqur jarda ilon inidek
Girdob o‘rab ko‘rinar Daryol.
Elkasida ko‘pik—baroq yol
Xuddi sherday sakraydi Terek.
Uynoqi suv qo‘ng‘iroq chalar…

Tog‘ tepada kezgan jonivor
Ko‘kda uchgan parrandaki bor
Hammasi ham hayratda qolar.
Elkan kabi osmonda yuzgan
Engil qanot, oltin bulutlar
Uni birga olis janubdan
Shimol yoqqa kuzatib borar…

Zumrad daryo oqar to‘xtamay;
Tepasida buyuk qoyalar
To‘lqinlardan ko‘ngil uzolmay
Bosh solishib mudrab qolarlar.
Salqin Kavkaz darvozasida
Dev qorovul kabi balanddan
Minoralar tog‘ yoqasida
Chiroy bilan ochilgan edi.

Ammo, mag‘rur Iblis ko‘ngilsiz
Xayollari sochilgan edi:
Nafrat yog‘ar har nigohidan,
Tillarida achchiq haqorat,
Rozi bo‘lmay o‘z ollohidan
G‘azablanar edi u, faqat.

IV

Ko‘z o‘ngida bordi bir diyor:
Jannat kabi go‘zal Gurjiston.
Maysa-gilam yozgan vodiylar
Go‘yo chaman-chaman guliston.
Kumush kabi buloqlar jo‘shqin
Jimirlaydi tubida toshi…
Shalolar sachratgan uchqun
Balki, gurji qizining yoshi.
Qora sochi bamisli sunbul
Suluv qizlar muhabbatini
Gul shoxida o‘qiydi bulbul;
Marmar kabi musaffo tuni.
Quyuq soya tashlagan chinor,
Barglarini shabboda o‘ynar…
Jin gul bosgan jarda gohilar
Qo‘rqib-pisib yotar ohular…

Bunda sevgi, bunda shan hayot,
Yaproqlarning so‘nmas shovqini.
Ammo, bular hammasi, hayhot!
Qo‘zg‘atolmas Iblis zavqini.
Bunda ming xil yam-yashil giyoh,
Nafas olar, g‘uborsiz havo.
Bunda tinchlik o‘zi bir navo,
Lekin, Iblis nafratli, evoh!
Oy nurida marvarid kabi
Gul bargida shabnam yaltirar.
Gurji qizning ko‘zlari kabi
Ochiq ko‘kda yulduzlar yonar.
Yana shunday go‘zal tabiat
Buni asti xursand qilmadi.
Quvg‘in shayton, badarg‘a xilqat
Bu borliqni pisand qilmadi.
Toshday qattiq ko‘ngli yumshamay,
Tuyolmadi na quvvat, na his.
Neki ko‘rdi, sira xushlamay
Unga nafrat yog‘dirdi Iblis!

V

Qari Gudal o‘ziga atab
Keng, muhtasham hovli soldirdi.
Har toshida ming xasta — betob
Qullar qonli ko‘z yosh qoldirdi.
Qo‘shni toqqa sahardan tortib,
Ko‘lka tashlar baland devori.
Qoyadagi zinadan o‘tib
Yo‘l boradi sho‘x daryo sari:
Bu yo‘llardan har kuni bir bor
Elkasiga qo‘yib ko‘zani,
Engil ko‘chib go‘yo suzgani,
Aragvaga chiqardi xumor,
Yosh Tamara — Gudal nadrasi
Hilpirardi shohi chodrasi…

VI

U zo‘r qalʼa tog‘ qirrasidan
Sukut bilan boqardi har choq.
Bukun bo‘lsa, surnay sasidan
To‘lib-toshgan har taraf, har yoq.
Qadahlarda toza musallas
Aks etadi qandili chiroq.
Jam bo‘lishgan yaqinu yiroq
Katta bazm: hamma mast-alast…
Bukun Gudal qizin to‘y etar,
Go‘zal Tamaraning nikohi.
To‘rda kelin, yashnab nigohi
Qizlar ichra oyni eslatar…
Uzoqdagi haybatli tog‘lar
Berkitdilar quyosh yarmini,
Chapak chalib, o‘ynab o‘rtoqlar
Ruhlantirar qizlar bazmini.
Avji o‘yin qizib turganda,
Childirmani oldi kelinchak—
O‘ynab ketdi… Har zarb urganda
G‘uncha yozar edi bir chechak.
Pirpiratib hilila yengin
Goh uchardi qushdan ham yengil.
Goh tinardi, suzuk boqardi,
Qoshlarini nozik qoqardi,
Goho asta bukpb tizzasin
Gilam uzra yo‘rg‘alab ketar.
Ilon kabi o‘ynab gavdasin
Har nigohni o‘zga band etar.
So‘ng, boladek kuladi o‘zi,—
Mashʼaladek yonadi ko‘zi.
Bilmadimki, baʼzan kumush oy
O‘ynagani xafif, yumshoq nur
Hayot kabi, yoshlik kabi boy
Bu kulgiga qanday tenglashur?..

VII

Ont ichaman, tundagi yulduz,
Kun botishu, sharqning hurmati
Bunday go‘zal, bu kabi kunduz
Fusunkorni olam ko‘rmadi,
Na Eronning buyuk sultoni,
Na jaqonning biron xoqoni
Bu xil qizni ko‘rolmagan hech,
Bu xil ko‘zni so‘rolmagan hech!
Haramlarning muzdek chashmasi
Inju kabi suvlari bilan
Oy baravar bir karashmasi
Go‘zallarni juda ko‘p ko‘rgan.
Ammo, biron marta bo‘lsa ham
Saratonda dim va issiq kech
Bunday qomat, bundayin sanam
U suvlarda hopitmagan hech.
Dona-dona marjondek suvlar
Uni ko‘rmay o‘tganlarini,
Armon bilan ketganlarini
Ehtimolki, asti bilmaylar.
Jahon ichra kimsa bir marta
Sutday oydin xilvat tunlarda
Bunday sochni silay olmagan,
Bu xil labga iz sololmagan.
Ont ichaman, bu yorug‘ jahon
Ayrilgandan beri behishtdan
Bunday chiroy ko‘rmay, hech qachon
Ozmagandi aqldan-hushdan.

VIII

So‘nggi safar o‘ynar erka qiz…
Tog‘lar! Gudal mashʼalasini,
Ozodlikning sho‘x bolasini
Balki, ko‘rolmassiz erta siz.
Tushirindi qilib ertaga
Olib ketar kuyov bir umr.
Hayhot! Qimga nozini qilur?
Qanday ko‘nar begona uyga?
U biladi. Ravshan diydasin
Nomuayyan shubha bosadi.
Ko‘tarolmay goho siynasin
Kalta-kalta nafas oladi.
Uning butun harakatlari
Ifodali, sodda-to‘pori
Xo‘p kelishgan edi o‘ziga.
Agar shu choq Iblis ko‘ziga
Tushib qolsa, mabodo, bu qiz
Tikilgancha qotib qolardi.
Eslab ketib o‘tmishni, yolg‘iz
Bir oh tortib, nafas olardi.

IX

Yohu! Iblis qizni payqadi,
O‘sha zamon sezdi hayajon:
Shirin bir kuy go‘yo biyobon —
Dashtday ko‘ngli ichra tarqadi.
U, yangidan muhabbat-sevgi
Chiroy sanamiga yo‘liqdi.
To‘ymay boqdi. Xayoli ezgu
Kechgan baxti bilan to‘liqdi.
Es kitobi varaq yozarkan,
Saodatli kunlari bir-bir
Yulduz kabi tizilib pir-pir
Zanjir kabi o‘tdi nazardan.
Bir gezli kuch bog‘lab chambarchars
Yangi g‘amga oshna bo‘ldi u.
Unda sezgi tilga kirdi, bas,
Qoplab oldi ufqni qayg‘u.
Tuydi sevgi halovatini:
Qayta yashash alomatimi?
Vasvasaga solgani qizni
Topolmadi aqlida mador.
Unutmoqmi? Yo‘q, Parvardigor
Bunday kuchni, bundayin hisni
Unga asli berganmas edi.
Berganda ham bu olmas edi.

X

Nikoh uchun oshiqar kuyov;
Qun botmasda yetib bormoqchi.
Sabri tugab ko‘nglida zo‘r dov,
Otga bosar ustma-ust qamchi.
Etib keldi bexavfu xatar
Aragvaning sohillariga.
Nortuyalar sohiblariga
Zanjir kabi ergashib qator,
Darmon ketgan kabi tizidan
Bitta-bitta ko‘char izidan.
Yuki og‘ir… Bu katta karvon
Olib kelar qayliqqa ehson.
Jangur-jungur o‘ynar qo‘ng‘iroq,
Hali manzil olis, ko‘p yiroq…
Senodalning hokimi o‘zi
Qelar karvonning bo‘lib ko‘zi.
Belda kamar, qilich va xanjar,
Jim-jim etar oftobning tig‘i,
Elkasida osig‘liq — ham zar,
Ham tilladan guldor miltig‘i.
Qimmat baho chakmon egnida.
Shamol o‘ynar barin qo‘ynida.
Shohilardan tuzalgan egar;
Guldor yugan toy bo‘ynin egar.
Tuxum kabi sag‘ri gupurgan,
Go‘yo, birov unga suv purkkan;
Tezob, abjir, tusi bebaho
Asl saman, go‘yoki tillo…

Qorabog‘ning sho‘x yugurdagi
Qulog‘ini chimirar hamon,
Vahimaga to‘lib yuragi
Ko‘z tashlaydi to‘lqinlar tomon:
Tor va xavfli ingichka bu yo‘l
O‘ng tomoni chuqur daryo, jar,
Qirra toshli buyuk qoya — so‘l,
Har minutda kutar bir xatar.
O‘zi ham kech. Qorli cho‘qqida
Shafaq o‘chay-o‘chay deb turar.
Tuman bosdi. Tog‘lar uyquda…
Karvon picha tezlab yo‘l yurar.

XI

Yo‘l ustida kichik bir daxma,
U daxmada ko‘hna bir mazor,
Dushman qo‘li bilan ming laxma
Bo‘lgan qandaydir knyaz yotar.
Uni endi avliyo deylar,
Haqiga yuz ming duo deylar.
U yo‘llardan bironta yo‘lchi
Yo hayit, yo jang ketar bo‘lsa,
O‘sha yerda dam olib pichi
Unga ibodat etar bo‘lsa,
Saqlanardi musulmonlardan:
Xanjaridan, to‘kar qonlardan.
Ammo, botir yurakli kuyov
Istamadi bu ibodatni,
Buzdi — go‘yo o‘chakishgan yov
Bobolari qilgan odatni.
Chunki, Iblis aldadi uni,
Xayolini aynitdi qo‘ymay:
U, o‘yida, go‘yo tinch tuni
Qaylig‘ini o‘pardi to‘ymay.
Yohuv! Kimning sharpasi bo‘ldi,
Ro‘baro‘dan, tog‘ oldi qirdan
Ikki soya ko‘rindi birdan,
O‘q chaqnadi. Vahima to‘ldi.
Jasur knyaz churq etmadi ham,
Uzangida tip-tikka turdi.
Papog‘ini bostirdi, shu dam
Uchar otga bir qamchi urdi.
Qo‘lida turk qilichi yondi,
Burgut kabi olg‘a tashlandi.
Yovvoyi dod, bo‘g‘iq bir fig‘on
Tutdi butun vodiyni shu choq.
Uzoq davom etmadi. Bu on
Gurji erlar qochdi tumtaroq.

XII

Yana tinchlik bosdi vodiyni.
Yolg‘iz, qonli murdalar yotar.
Yo‘lchilarning aylab yodini
Mo‘ltir-mo‘ltir tuyalar boqar.
Talon bo‘lgan katta boy karvon
Moldan asar qolmagan sira,
Xristianlar o‘ligi uzra
Qora qushlar uradi javlon.
Shaxid o‘lgan bechoralarni
Otalari yotgan mozori
Chorlamaydi. Bechoralarni
Qimga yetar fig‘onu zori?
Aza tutib, uzoqdan — ulib
Onalari kelmas boshiga.
Olam to‘lib qonli yoshiga,
Singillari turmas oh urib.
Qabrlari teppasida hech
Sham yoqilmas sahar, kunduz, kech.
Ammo, biron muruvvatparvar
Yodgor etib o‘tqizar bir but.
Osmonida yig‘lar oq bulut,
Atrofida gul o‘sar par-par.
So‘ngra bundan yurar yo‘lovchi
Befotiha o‘tib ketolmas.
Uzoq yo‘lda bo‘lmay iloji
Bu yerlarda dam olur birpas.

XIII

Bug‘u kabi tez uchar saman
Xuddi jangga oshiqqan kabi.
Ko‘zi soqqa kabi o‘ynagan,
Pishqiradi, titraydi labi.
Tog‘lar bo‘yi sakraydi goho,
Tuyog‘idan yeldirim chaqnar.
Shamol nedir tinglaydi.
Go‘yo guv-guvida vahm siri bor.
Eli chalkash bo‘lib pirpirar
Hushsiz, xuddi o‘qday yugurar.
Ot ustida chalqancha tushib,
Go‘yo, sovuq yeldan uvushib
Yo‘lchi yotar: oqargan rangi.
Oyog‘ida mahkam uzangi
Shilq etadi, otning yoliga
Bo‘yni tushar, boqmas yoniga.
Yugan tushgan uning qo‘lidan,
Jilov tortmas otning yo‘lidan.
Silon yopg‘ich shunday qizil qon,
O‘ng qon, so‘l qon, hatto ufq qon.
Ey chopong‘ich, abjir, qush qanot,
Kamon yoyi kabi uchgan ot,
Bahodirdek shart yorib jangni
Omon saqlay deding xo‘jangni,
Ammo qanday yozug‘ bo‘ldi bu,
Osetin o‘qiga uchdi u!

XIV

Gudal uyi botdi azaga
Yig‘i dodi chiqdi fazoga,
Eshigida odam yig‘ilgan.
Kuyib-pishib bunda yiqilgan
Kimning oti? Bu bechora kim?
Hatto, osmon javob bermas, jim!
Yuzlarida vahima-vahshat
Izlari bor, qo‘rqinch va dahshat!
Usti-boshi, yarog‘lari qon,
Boshi, ko‘zi, oyoqlari qon…
Ot yolini siqimlab qo‘li,
Behush qotib qolgan bir yo‘li.
— Sho‘r peshona, baxtsiz kelinchak
Maʼtal bo‘lib kutganing keldi,
Ko‘yida qon yutganing keldi.
Ammo senga qanday kulajak
Bir umrga yumilgan ko‘zlar?
Axir, taqdir senga ne ko‘zlar?

XVI

Bekami-ko‘st tinch oilani
Chaqmoq kabi bosdi bu kulfat.
Ko‘nglini yeb qayg‘u iloni
Musibatga bo‘ldi qiz ulfat:
Qonli yoshga aylanib qalbi
Tomchi-tomchi oqdi ko‘zidan.
Dami og‘ir… ketdi o‘zidan…
Go‘yo, boshi ustida kabi
Sochi to‘zib yotgan o‘rnida
Eshitilganday bo‘ldi bir nido:
«Qo‘y, yig‘lama! Bekor bu yaxlit
Koshki, ko‘zni yoshi sob bo‘lsa,
Koshki, hayot shabnami taxlit
Yoshing murda uzra to‘kilsa.
Yo‘q! U faqat ravshan ko‘zingni
Tuman kabi qoplab olajak.
Anor kabi shu qiz yuzingni
Misday qilib o‘tda yoqajak.
Yoring bo‘lsa uzoqda, bilmas
Sening chekkan ohu zoringni.
Endi samo nurlari tinmas
Va erkalar nomizodingii.
U jannatda qo‘shiqlar tinglar…
Bu — hayotning bachkana tushi,
Bir g‘aribning fig‘on, nolishi
Behisht mehmoniga ne denglar?
Yo‘q, bu qazo asli qismatdir,
Inon menga, dunyo malagi.
Arzimaydi, ko‘zingni art, tur,
Yig‘lamoqning yo‘qdir keragi.

«Samo xuddi bir dengiz,
Darg‘asi yo‘q, beelkan.
Uchar hisobsiz yulduz
Tumanlarning qo‘ynidan.
Cheksiz ko‘m-ko‘k vodiyda
Parcha-parcha bulutlar
Iz qoldirmay ortida
Erkin qanot qoqurlar.
Ularga hijron, visol
Na g‘am, na sevinch bermas.
Kelajagi orzusiz,
O‘tmish uchun achinmas.
Bebaxt bo‘lgan chog‘ingda
Ularni yodingga sol,
Benasib va qaydsiz
Yashashni o‘rganib ol!»

«Baxmal kabi yumshoq qora tun
Kavkaz cho‘qqisini olganda,
Shirin so‘zli fusunkor ochun
Jimib uyqusiga tolganda,
Sho‘x va yengil yel yurib tog‘da
Maysalarni o‘ynagan chog‘da,
Parrandalar bezovta bo‘lib,
Gur uchganda vahimga to‘lib,
Tok tagida gullar to‘yguncha
Shabnam shimib, ochganda g‘uncha,
Tog‘ ketidan oltin oy sekin
Ko‘zlaringga nur quysa tekin,
Uchib borar bo‘ldim oldingga
Sahargacha mehmon bo‘lgali,
Ipak kabi kipriklaringga
Jindakkina orom bergali…»

XVI

Borgan sari pasayib asta
Uzoqlarda tindi bu tovush.
Irg‘ib turdi nigohi xasta,
Atrofiga boqdi qiz xomush.
Ko‘kragidan bosdi iztirob,
Qayg‘u bilan qo‘rquv birlashdi.
Cho‘chidi-yu, birdan qaltirab
Tuyg‘ulari gupurdi, toshdi.
Qafasidan chiqdimi joni,
Vujudini yondirdi olov?
Unutolmay ajib nidoni,
Qiynaladi. Yo‘qmikan ayov?
Sahar payti charchagan ko‘zlar
Shiringina hey… uxlab ketdi.
Ammo, payg‘ambarona so‘zlar
Xayolini shart qulflab ketdi.
Chiroyining taʼrifi behad
Namuayyan, soqov kelgindi
Qiz oldida boshini egdi,
Yangi oydek bo‘lib sarvi qad.
Nigohida chunon ham vafo,
Chunon mehr, chunon muhabbat
Bilan xafa boqardi, go‘yo
Qizga achinganday u xilqat.
U na malak, na boshqa edi,
Na bu qizni qo‘riqchi pari
Boshi uzra yashnamas edi —
Qamon nurlaridan chambari.
U do‘zaxi ruh emas. Yonur.
Quvg‘in shayton emas edi — yo‘q!
Pok oqshomga o‘xshardi to‘liq,
Na kun, na tun, na zulmat, na nur!..$kitap$, 730) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bogchasaroy-fontani', 'uz', 2, $kitap$Demon — ikkinchi bo‘lim (Lermontov)$kitap$, $kitap$I

«Qo‘y, otajon, meni qo‘rqitma;
Tamarangni urishmagin, bas.
Men yig‘layman, ko‘rgin… unutma,
Qi, bu yoshlar birinchi emas.
Olislardan kuyovlar bizga
Oshiqadir behuda, bekor.
Bu el to‘lib yotibdi qizga!
Men hech kimga bo‘lolmayman yor!
O, so‘kmagin, so‘kma, otajon:
Qo‘rib turibsanki, kundan-kun
Quzgi bargdek yuzlarim so‘lg‘in;
Yovuz og‘u ayladi qurbon!
Qarshi turib bo‘lmaydigan vahm —
Bilan makkora ruh qiynaydi,
Meni halok etadi… qil fahm,
Achin! Nahot, ko‘zing qiymaydi?!
Aqli aynib qolgan qizingni.
Hasratimni to‘kay xudoga,
O‘zi saqlar bu yulduzingni.
Mening uchun bu dunyo ichra
Vaqtichog‘lik qolmadi sira.
Qo‘y, ertaroq bag‘riga olsin,
Tobut kabi u qora hujra…»

II

Uni xilvat bir monastirga
Eltib qo‘ydi qavmi-qarindosh,
Qo‘pol qildan bo‘lgan usti-bosh
Yosh ko‘krakni botirdi terga.
Baribir, naf bermadi biror
Rohibalik usti-boshi ham.
Yana o‘sha: xayoli — mubham,
Avvalgidek ko‘ngli beqaror.
Baribir, u hiylakor nido
Yo, sham yongan mehrob yonida,
Yo sajdaga qo‘yganida bet,
Eshitilar hamon ketma-ket…
Baʼzan qora gumbaz ustida
Beiz, tovush chiqarmay sira,
Ko‘rinardi u qiz qasdida
Engil tutun qo‘ynida xira.
Yulduz kabi nurlanar edi;
Aldab, qayga imlanar edi?

III

U monastir, ikki yog‘i tog‘
Salqin yerda o‘rnashgan edi.
Terak, chinor — g‘ujum ko‘k yaproq
Atrofida o‘ynashgan edi…
O‘shalarning qo‘ynida gohi,
Oralikka inganda kecha,
Ko‘rinardi to tong otguncha
Oynasidan tanho yotog‘in —
Jimillagan xasta nigohi
Yosh gunohkor qizning chirog‘in:
To‘rt atrofda, salqin soylarda
Tilsizlikdan qurigan sho‘ri,
Sag‘analar qorovuli but,
O‘lik kabi saqlab bir sukut
Qatorlashib yotgan joylarda
Boshlanardi qushlarning jo‘ri.
Toshdan toshga sakrab to‘ymagan,
Qo‘ng‘iroqlar chalib o‘ynagan,
Oploq to‘lqin urgan buloqlar,
Pastga tushib, go‘yo o‘rtoqlar
Hammasi bir bo‘lishib, gullar —
Orasidan oqib guvillar…

IV

Shimol yoqdan ko‘rinar tog‘lar,
Ertalabki shafaq nurida
Vodiylarning qo‘yni to‘rida
Ko‘kish tuman erigan choqlar,
Yuzin qibla tomon o‘girib
Chaqirganda muazzin azon,
Qo‘ng‘iroqning savti o‘kirib,
Manostirni uyg‘otgan zamon,
Yosh gurji qiz tikka tog‘lardan
Ko‘za olib suvga tushganda,
Gul g‘unchalar ochgan bog‘lardan
Parrandalar ko‘kka uchganda,
Kumush qorli yuksak cho‘qqilar
Aks etardi tiniq osmonda,
Kechga yaqin, quyosh botganda
Qizil nurga cho‘mardi ular.
Hammasidan baland va mag‘rur
Bulutlarni yorib, tepadan
Oq sallali, yo‘l-yo‘l to‘n bilan
Kavkaz shohi — Kazbek ko‘rinar.

V

Ammo, bunday toza masarrat
Kirmas edi qiynalib yotgan
Gunohkorlik o‘yiga botgan
Tamaraning ko‘ngliga albat,
Olam unga begona edi.
Undagi bor narsalar butun
Azob uchun bahona edi —
Ham oppoq tong, ham qorong‘u tun.
Er yuzini bosganda tinchlik,
Mizg‘imasdan kechalar bo‘yi,
But oldida yiqilgan ko‘yi,
Hushdan ketib yig‘lardi sho‘rlik.
Ho‘ngir-ho‘ngir yuksalgan yig‘i
Go‘yo daydi o‘g‘rining tig‘i
Qo‘rqitardi tungi yo‘lchini.
Vahim qilib, bilmay tinchini
«Bu — g‘orlarda bog‘liq alvasti
Chekkan fig‘on»! deb o‘ylardi u.
Qulog‘ini olmasdan asti
Horgan otnn tezlar edi: chu!

VI

G‘am-hasratga botgan Tamara
Derazaning tagida tanho,
Xayollarga cho‘milib goho,
O‘tiradi yig‘lab bechora.
Uzoqlarga tashlaydi nigoh,
Tun bo‘yi hech tinmay kutadi…
Kimdir unga deydi: keladi!
Chidolmasdan tortadi u oh.
Qayg‘ularga to‘lgan ko‘z bilan,
Ajib, shirin, yumshoq so‘z bilan,
Bekorlarga ko‘rinmagan u,
Bekor erka qilmagan uyqu.
Ko‘pdan beri orziqardi qiz.
Avliyolar uchun cho‘ksa tiz,
Ko‘ngli hamon unga ketganin,
O‘zi bilmay nega ekanin,
Charchab, tolib og‘ir kurashdan
Orom olay desa biron pas,
Bolish botar — bo‘lib otashdan
Kuydiradi, ololmay nafas.
Sachrab turib, qaltiraydi qiz
Go‘yo ishqi tundagi yulduz,
Ko‘ksi, butun tani yonadi,
Nafas qisar, ko‘zida tuman,
Tashna quchoq birdan qonadi,
Labda bo‘sa eriydi shu on…
. . . . . . .
. . . . . . . .

VII

Choyshab yozdi shom qorong‘usi
Gurjistonning tog‘u toshiga,
Keldi Iblis toshib tuyg‘usi
Monastirga — qizning qoshiga.
Lekin, unga xalal bergali
Botinolmay gangidi uzoq.
Tayyor edi u, go‘yo, shu choq
Yovuz niyatidan kechgali.
Ne qilishni bilmay, tentirab
Kezdi devor ostida sokin.
Havo tip-tinch. Shamol yo‘q. Lekin
Barglar undan qo‘rqdi dildirab…
Ko‘z tashladi tepaga asta;
Terazani lampa yoritar.
U angladi shunda birpasda:
Qiz kimgadir ko‘pdan ko‘z tutar!
Ana, chingar* jaranglab ketdi,
Eshitildi kuylagan ovoz.
O, u, qanday shirin, latif soz,
Zarbi ko‘ngil tubiga yetdi…
Xuddi ko‘z yoshidan birma-bir
To‘kildi u tovush, to‘kildi…
Muncha notinch yurak qurmag‘ur:
Bardosh tugab, choki so‘kildi.
U ashula shunday soz edi,
Shunday yumshoq dilnavoz edi,
Ki yer uchun atalib, go‘yo
Ko‘kda to‘qilgan ovoz edi.
Unutilgan do‘st bilan yana
Ko‘rishmakni ixtiyor etgan,
Tunni xilvat topganu, pana —
yo‘llar bilan bu yerga yetgan
Biron malak emasmikan bu?
Shunda Iblis eng birinchi bor
Muhabbatning dardini tuydi…
Nola chekib dili zoru zor,
Ishq o‘tida lovillab kuydi.
Qo‘rqib, jilmoq bo‘ldi bu yerdan…
Qanotini ko‘tarolmadi!
Ajab! Quruq ko‘zidan birdan
Yoshi oqdi… Hech chidolmadi…
O‘sha joyda haliga qadar
Odam yoshi emas, o‘sha yosh,
O‘sha o‘tdek yosh kuydirgan tosh,
Yakka, qora, kuygan tosh yotar…

VIII

Qizni sevar bo‘lib kirar u
Marhamatli dil bilan shu choq;
Vaqti yetdi, kutilgan orzu
Ushaldi deb o‘ylab, xush dimog‘,
Shu payt uning g‘ururli qalbi,
Birinchi bor uchrashar kabi,
Intizorlik qaltirog‘ini,
Lol va majqul sir qiynog‘ini
Angladi… Bu qo‘rqinch hol edi,
Yomon tasodifga fol edi.
To‘g‘ridan ham, kirsaki, unda
Nur kiyingan jannat elchisi,
Ul gunohkor qizning soqchisi
Malak yashnab turardi tunda.
Shu choq qizni aylab sarishta,
Qanotiga olib farishta,
Asradi u yovuz dushmandan.
Pok iloqiy nurlar shu ondan —
Kir nigohni ko‘r qildi butun;
Iblis ko‘zin qopladi tutun…
Shunda shirin salom o‘rniga
Og‘ir itob eshitildi unga:

IX

«Ey niyati buzuq ruh, tunda
Qim chaqirdi seni, ayt menga!
Senga muxlis kishi yo‘q bunda,
Ko‘p erkinlik berma qaddingga.
Haligacha bu yerda birpas
Yovuzlik hech olmamish nafas.
Mening ishqim, pok sanamimga
Sola ko‘rma qora izingni.
Qet! Uchirgim men yulduzingni,
Saqlanib qol!»
Va Iblis unga
Taqqir bilan jilmayib boqdi;
Nigohini rashk o‘ti yoqdi;
Qaytalabdan o‘tli dilidan
Eski nafrat zahari oqdi.
«U meniki!— dedi riyokor,—
Qiz meniki! Uni qoldir, bas!
Kech qolding sen ey, himoyakor
Men va unga sen hokim emas!
Qizning g‘urur to‘la ko‘ngliga
O‘z muhrimii bosib qo‘yganman:
Sen ket, bunda men o‘zim ega,
Men hukmron, uni sevganman!»
Shunda malak g‘amgin ko‘z bilan
U bechora qizga bir boqdi;
Qanotini ohista qoqdi,
So‘ngra g‘oyib bo‘ldi ko‘zlardan…

X

Tamara

O! Sen kimsan, so‘zlaring tubsiz,
Do‘zax yubordimi, yo jannat
Ne istaysan?

Dyemon

Sen go‘zalsan, qiz!

Tamara

Gapir, kimsan? Javob ber, anglat!

Dyemon

Men u menki, sen yarim tuni
Quloq solib tinglading uni.
Uning fikri oldi hushingni,
Uning dardin anglagan bo‘lding.
Uning o‘yi bilan liq to‘lding.
U band etdi o‘ngu tushingni.
Men u menki, e go‘zal pari,
Kimsa sevmas, achinmas uni.
Qullarimga men yerda ofat,
Ozodlik va idrok shohiman.
Men — malaklar, ko‘klarga dushman,
Tabiatga yovuz kasofat.
Lekin, mana, boq: dog‘ingda men,
Tuproq kabi oyog‘ingda men!
Mvn keltirdim egib boshimni
Ishqing mayin ibodati-la,
Eng birinchi yer azobi-la,
Eng birinchi to‘kkan yoshimni,
Qabul ayla, ol go‘zal, buni,
Yorit umrim saodatini.
Quloq solgil ohu zorimga:
Birgina so‘z bilan meni sen
Yana ko‘kka qaytarolasan,
Ey parizod, qizg‘an holimga;
Ishqing ezgu libosin kiyib,
Yovuzlikdan dilimni tiyib,
U dargohda porloq nur kabi,
Yangi malak, yosh bir hur kabi
Qayta yashar edim men u chog‘,
Rahming kelsin, ahvolimga boq,
Yalinaman, tinglagil meni,
Asiringman, sevaman seni!
Seni avval bir yo‘l ko‘rdimu,
Ajalsizlik, hokimligimga
O‘tli nafrat, qarshi bir tuyg‘u
Chaqmoq kabi tushdi dilimga.
Beixtiyor yerning yarmi g‘am-
Shodligiga hasad qildim men:
Senday yashash istadim men ham,
Sensiz uni fano bildim men.
Qonsiz qalbim jimirlab ketdi,
Umidli nur jonlandi unda.
Bir dard eski yara tubida
Ilon kabi qimirlab ketdi.
Sensiz nima bu abadiyat?
Sensiz nima menga mulk, niyat?
Quruq so‘zdir, tutmas asodir,
Xudosi yo‘q keng kalisodir.

Tamara

Ey makkor ruh, chekil ey beor,
Inonmayman dushmanga, yo‘qol!
Parvardigar… Hayhot! Bu ne hol!
Sig‘ingani yo‘q menda mador…
Halokatli og‘u boshimni
O‘rab olmish, to‘kar yoshimni!
Ey hiylakor, ne kerak senga?
Tingla, meni xarob etasan!
So‘zing otash, zahardir menga,
Gapir, nechun meni sevasan?

Dyemon

Ey go‘zal qiz, nechunmi? — Hayhot,
Bilmam!.. Yangi hayotga to‘lib,
Yangi ishqning asiri bo‘lib,
Senda ko‘rib baxtimga najot,
Jahannamning og‘ir toshini
Jinoyatli boshimdan otdim,
Hechga butun o‘tmishni sotdim.
Kel, dardimning qil ilojini.
Shu qop-qora ko‘zlaring malak
Ham do‘zaxim, ham jannatimdir.
Quvg‘undini etma ko‘p halak,
Olov tushgan qalbini tindir.
Tingla meni, ishon, rost bilan
Bu yerda yo‘q ehtiros bilan
Seni shunday sevamanki men,
Asti bunday sevolmaysan sen:
Barcha o‘yim, barcha niyatim,
Ochiq ko‘nglim va hamiyatim,
Shaʼnu shavkat, hukmdorligim,
Butun umrim, butun borligim —
Hayotim-la sevaman, go‘zal!
Yuragimga surating azal
O‘rnatilmish edi ilgari.
Ajralmasdan mendan hech qachon
Ko‘z oldimda yashnab u hamon
Birga yurgan edi, ey pari!
Bu shirin nom azal bor edi:
Ko‘pdan menga hayajon solib,
Kecha-kunduz hushimni olib,
Qulog‘imda jaranglar edi.
Masʼud kunlarimda jannatda
Sen bilan men edim furqatda.
Oh, agar sen bilsaydingki, qiz,
Butun umr — asrlar beiz,
Huzur qilish va azob chekish,
Yovuzlikka maqtov kutmaslik,
Yaxshilikka ehson ko‘rmaslik,
O‘zing uchun yashash, entikish,
Bu abadiy kurashda yana
Bekelishuv va betantana
Kun o‘tkazish — qanday og‘ir ish!
Ham achinish, ham achinmaslik,
Har narsani anglash va sezish,
Hech narsani ko‘zga ilmaslik,
Hammasidan tahqir-la bezish!..
Laʼnatini yog‘dirib xudo,
Dargohidan aylagach judo,
Tabiatning quchog‘i butun
Muzday sovub qoldi men uchun.
Ko‘z oldimda yastanib shunda
Moviylandi koinot; unda
Ko‘pdan menga tanish, ziynatdor
Sayyoralar to‘pini ko‘rdim.
Oltin toj-la uchardi ular;
Oh, ne xo‘rlik, baridan so‘rdim,
Hech bittasi nazar solmadi
Eski do‘stni taniy olmadi.
Shunda qahrim kelib ularni,—
O‘zim kabi quvg‘undilarni
Ro‘baro‘ chaqirdim. Biroq,
U yovuz yuz, yovuz ko‘zlarni,
Evoh! Taniy olmadim u choq.
Bu ahvoldan qiynaldim yomon;
Vahimaga to‘lib shu zamon,
Qanotimni silkib yo‘l oldim.
Qayga? Nechun? O‘zim bilmasdan,
Eski do‘stlar ko‘zga ilmasdan,
Unutdilar… Men yakka qoldim:
Shundan keyin jahon men uchun
Behisht kabi tor o‘ldi butun,
Oqimning hur istagi bilan
Borar joyin manzilin bilmay,
Besukunu hamda beelkan
Oqib ketayotgan kemaday;
Gohi paytlar saharda yolg‘iz
Ko‘k gumbazda qorayib yurgan,
To‘rt tarafga o‘zini urgan,
Xudo bilsin, qaydan, qay sari
Tinim bilmay bemaqsad, beiz
Uchgan bulut parcha singari
Men ham uchar edim beqaror
Hamdam izlab o‘zimga zor-zor!
Insonga ko‘p hokim bo‘lmadim,
O‘rgatmadim gunohlarga ko‘p.
Yaxshilikni tamom xo‘rladim.
Odillikni yerga urdim xo‘p,
Uzoq emas… Toza imonning
Alangasin o‘chirdim oson…
Mehnatimga arzirmi hech on
Ahmoq, munofiqi insonning?
Men qiynaldim, jahondan bezdim,
Tog‘lararo berkinib kezdim,
Xuddi ko‘kdan otilgan yulduz —
Tun qo‘ynida daydidim yolg‘iz.
Tanho yo‘lchi tunda yiroqdan
Makrim bilan bir o‘t ko‘rardi,
Otini tez unga burardi.
Borib-borib baland qirg‘oqdan
Jahannamga to‘ntarilardi,
O! Bekorga faryod qilardi,
Jar toshlari botardi qonga…
Parcha-parcha bo‘lgan insonga
Eʼtiborsiz kulib boqardim,
Shodlanardim, qanot qoqardim
Ammo tezdan g‘azabning qora
Bu o‘yini yoqmasdan qoldi,
Qon sayridan ko‘zlarim toldi!
Men isyonkor tabiat aro
Dil zorini bosmoqchi bo‘lib,
Buzuq o‘ydan qochmoqchi bo‘lib
Unutilmas narsalarni ham
Unutmoqqa ont ichib mahkam
Bor olamdan tamom jirkanib,
Kuchli bo‘ron bilan urushda
Chaqmoq, tuman ichra burkanib,
Quyunlarni o‘ynab burishda
Bulutlarning ustida uchdim,
Qeng fazoning qo‘ynini quchdim,
Kelib ketgan hamda kelgusi
Odamlarning barcha qayg‘usi,
Barcha mehnat, barcha kulfati,
Barcha chekkan g‘am, uqubati,
Hammasini jam qil o‘zingga;
So‘ngra mening hali so‘lmagan,
Olam unga iqror bo‘lmagan,
Tanilmagan zo‘r azobimdan
Bir lahzani keltir ko‘zingga…
Ular nima bunga nisbatan?
Odam nedir? Nedir ish, umri?
Kelib ketgan va kelib ketar…
Umid borki, hukmdor tangri
Hukm etsa ham, afv eta olar!
Mening qayg‘um bo‘lsa muttasil,
Shu yerdadir, hech qachon o‘lmas,
U men kabi abadiy, asl,
Mendek uning oxiri bo‘lmas!
U ajralmas, men bilan yashar,
Goh ilondek o‘ynar, to‘lg‘anar,
Goh olovdek kuydirib yonar,
Goh tosh kabi fikrimni bosar,—
O‘lgan umid, o‘lgan ehtiros
Qabridir u. Asti buzilmas!..

Tamara

Qayg‘ularing ne kerak menga?
Bas qil dedim, bas dedim senga,
Gunohkorsan…

Iblis

Sengami, hur hiz?

Tamara

Eshitarlar…

Iblis

Tanhomasmi biz?

Tamara

Xudoyim-chi?

Iblis

Bizni ko‘rmas u,
Ko‘k bilan band, yerni so‘rmas u.

Tamara

Jazolar-chi, do‘zax o‘ti-chi?

Iblis

Hech gap emas, tinglagin picha,
Sen sazomni urmasang yerga
Do‘zaxda ham bo‘larmiz birga.

Tamara

Ey tuyqusdan yo‘liqqan do‘stim,
Kim bo‘lsang bo‘l, baribir jo‘shdim,
Rohatimni mangu yo‘qotib,
Ajab majqul farrahga botib,
Ixtiyorsiz tinglayman seni.
Agar bordi aldasang meni,
So‘zing yolg‘on bo‘lsa mabodo…
Bu na sharaf! Rahm et ey xudo.
Mening ko‘nglim senga ne kerak?
Sen ko‘rmagan barcha qizlardan,
Chiroy shohi u yulduzlardan
Nahot, ko‘kka men qimmatliroq?
Ular, hayot! Hammadan go‘zal,
Taʼrifi yo‘q gul chiroylarin
Erdagidek qizlik joylarin
O‘lim qo‘li buzmagan azal.
Yo‘q! Sen menga qasamyod ayla,
O‘ylaringdan kech, barbod ayla,
Ko‘rasanmi g‘am chekaman men;
Xotin hissin ko‘rmoqdasan sen!
Yuragimda shubha bor senga…
Ammoki sen barchasin tuyding,
Hammasini bilasan, suyding,
Rahming kelar albatta menga!
Ont ich… yovuz bisotingdan kech,
Vaʼda bergin, inontir, uqdir.
Nahot, bo‘lak buzilmagan hech
Na bir qasam, na vaʼda yo‘qdir?

Iblis

Ont ichaman xilqatning boshi,
Hamda uning so‘ng nafasi-la,
Jinoyatning uyatli toshi,
Haqiqatning tantanasi-la!
Ont ichaman zafar orzusi,
Inqirozning qayg‘usi bilan,
Vasling bilan hamda bo‘lg‘usi
Dardli hijron qo‘rquvsi bilan;
Ont ichaman mute’ ruhlaru,
Do‘stlarimning taqdirlari-la,
Menga dushman malaklarning u
Qonsiragan shamshirlari-la;
Ont ichaman ko‘k-la, do‘zax-la;
Er sanami san-la, va haq-la,
Sening so‘nggi bir nigohingu,
Eng birinchi yoshing, ohingu,
Lablaringning gul damlari-la,
Ipak soching buramlari-la,
Ont ichaman aysh-la, kulfat-la,
Ont ichaman bor muhabbat-la,
Eski o‘chdan tamom voz kechdim,
Kechdim mag‘rur o‘ylar bahridan.
Bundan bu yoq makrim zahridan
yo‘ldan ozib qiynalmas hech kim!
Endi osmon bilan kelishmoq,
Sevmoq, sig‘inmoqni istayman,
Endi ezgulikka erishmoq,
Unga inonmoqni istayman,
Endi butun bu olamdagi
Kasofati ruhimni quvay:
Ko‘z yoshim-la peshonamdagi
Ko‘k otashin izlarin yuvay;
Qo‘y, bu dunyo tinch va voqifsiz
Chechaklansin, gullasin mensiz!
O! Ishongil; shu zamongacha
Visolingga yetishib, seni
Anglay olgan faqat mengina.
Oyog‘ingga — hokimligimni,
Erku, ishqu to imongacha
To‘kib solgan faqat mengina.
Ishqingni qiz, hadyadek bukun
Men kutaman; ayla hamiyat:
Bir marhamat, bir oning uchun
Qurbon senga bu abadiyat.
Yo‘llaringda ey toza sanam,
Ovoraman, qalbi kuyukman.
G‘arazdagi kabi ishqda ham
Vafodorman, inon, buyukman.
Falaklarning ozod o‘g‘liman,
Seni ko‘kka olib ketaman,
Bu jahonga xoqon etaman,
Eng birinchi yorim bo‘lursen.
O‘sha yerdan, ey go‘zal pari,
Go‘zalligi umrsiz bo‘lgan,
Jinoyatga, o‘limga to‘lgan,
Na sevgida va na nafratda
Betahlika yasholmaydigan
O‘z nafsidan osholmaydigan,
Mayda ehtiros-la g‘aflatda
Qolganlarning makoni — yerga;
Razolatu, g‘am koni — yerga
Qizg‘anmasdan nazar solarsan,
Nafrat bilan o‘yga to‘larsan.
Bilmaysanmi haliga dovur
Odamlarning ishqi neligin?
Qon mavjidir, bilmasang — bilgin,
Lekin, kunlar o‘tar, qon sovur.
Ey go‘zal yor, javob ber menga,
Ayrilliqqa, ko‘z yoshlaringga,
Yangi chiroy aldashlaringga,
Xayollarning xohish, zrkiga,
Horg‘inlikka, xafalikka, kim —
Jindek qarshi turalar? — Hech kim’
Yo‘q! Sen uchun, ey, sevimli yor,
Tor doira ichra lolu zor
Kundosh dag‘allikka qul bo‘lib,
Qayg‘u bilan hasratga to‘lib,
Yuraksiz va sovuq insonlar,
Mug‘ombir do‘st, yozuz dushmanlar,
Samarasiz tilak, qo‘rquvlar
Bo‘sh va og‘ir mehnat, qayg‘ular
Orasida gulday so‘lishni,
Bekorlarga xarob bo‘lishni
Taqdir azal yozmagan aslo,
Bunday lahad qazmagan aslo.
Baland devor ostida g‘amgin,
Odamlardan, xudodan nari
Ibodat-la axtarib taskin
Beehtiros so‘nmaysan pari.
Yo‘q! Yo‘q! Seni, ajoyib xilqat,
Boshqa olam, boshqa bir qismat -,
Boshqa azob, boshqa hayajon —
Kutmakdadir, sen menga inon,
Tashla eski orzularni sen:
Unut uning har narsasini,
Evaziga ochib beray men
Mag‘rur idrok darvozasini,
Menga tobʼi ruhlarni butun
Oyog‘ingga cho‘ktirayin tiz,
Sehr to‘la malaklardan qiz,
Joriyalar beray sen uchun,
Senga atab Sharq Yulduzidan
Oltin jig‘a uzib berayin,
Shabnam terib gullar yuzidan
U jig‘aga tizib berayin.
Kun botishning laʼli nuridan
Bo‘ylaringga bog‘ichlar o‘ray,
Atrofingda havolarni man
Xushbo‘y nafas bilan to‘ldiray.
Qulog‘ingni ajib kuy bilan
Sira tinmay erkalatay men,
Firuzadan, qahrabolardan
Koshonalar tayyorlatay men.
Dengizlarning tublarin quchay,
Bulutlardan balandga uchay,
Er neʼmatin senga tutay qiz,
Farmoningga yig‘lab cho‘kay tiz,
Sevgin meni!..

XI

Va u ohista
O‘tday yongan lablari bilan
Qizning xuddi xandoni pista
Lablariga yopishdi birdan.
Qiz yalindi. Yolg‘on so‘z bilan
Aldadi u, ishontirdi u;
Yonib turgan kuchli ko‘z bilan
Tikka boqdi va yondirdi u.
Xanjar kabi qop-qora tunda
Hech davosiz chaqnadi shunda.
Hayhot! Hayhot! Yovuz ruh yana
Yana bir yo‘l qurdi tantana!
Qiz ko‘ksiga uning bo‘sasi
Hayhot! O‘lim zaharin quydi.
Qizning dod deb chinqirgan sasi
Tun tinchligin tashvishga qo‘ydi.
U tovushda muhabbat, azob,
Yolvorishu, gina, iztirob,
Yosh umr-la, alvidolashish,
Olam bilan so‘ng judolashish —
O‘lim degan xabar bor edi,
Bu eng so‘nggi ohu zor edi.

XII

Shu vaqtda tun qorovuli
Taqillatib taqildog‘ini,
Har yon tutib ding qulog‘ini
Odat qilgan har kungi yo‘li —
Tikka devor aylanasida
Yolg‘iz kezib yurar edi tek.
Birdan cho‘chib, sharpa sezgandek
Qiz oynasin shunda pastida
Hayron bo‘lib to‘xtadi qoldi,
Atrofiga tinch quloq soldi.
Boqar ekan u jimjit tunga
Ikki labning cho‘lp-cho‘lp bo‘sasi,
Zaifona qiyqiriq sasi
Eshitilganday tuyuldi unga.
Chol cho‘chidi, dili uvishdi,
Yuragiga kir shubha tushdi.
Lekin, tindi hammasi shu choq
Faqat mayin shabada yiroq
Yaproqlarning zorin bu yoqqa
Keltirardi uzoq yerlardan.
Tog‘ daryosi qora qirg‘oqqa
So‘ylar edi o‘tmish sirlardan.
Vahim bosdi, u chol qo‘rqardi
Ichdan allanelar o‘qirdi.
Yovuz ruhni, qora arvohni
Xayollardan quvib tashlay deb,
O‘ylaridan yomon gunohni
Duolar-la yuvib tashlay deb,
Dir-dir titrab o‘ng qo‘li bilan
Cho‘qinib u iltijo etdi,
Indamasdan, o‘z yo‘li bilan
Shoshilgancha tez yurib ketdi.

XIII

Uxloq pari kabi beozor,
Tobutida yotar edi qiz,
Oppoq yuzi, u gulday uzor,
Kafandan ham oq edi… Esiz
Yumilmishdi kiprigi mangu…
Lekin kiprik ostidagi u
Mudrab yotgan ko‘zlar uyg‘oq deb
Yo o‘pish, yo kunga ilhaq deb
Kim o‘ylamas edi boqqanda
Jigari yosh bo‘lib oqqanda?
Ammoki, u ko‘zlarga quyosh
Oltin nurin quyardi bekor,
Yig‘lab o‘pib qavmi-qarindosh,
Ular uchun kuyardi bekor.
Yo‘q! Qattiqdir o‘limning dasti,
Uni hech kim buzolmas asti!

XIV

Tamarani xurram kunlari
Bayramda ham hech qachon bu xil
Yasan bilan ko‘rmaganda el.
O‘sgan yerin sarin gullari
Eski urf-odat bo‘yicha
Qiz ustinda hid sochishardi,
O‘lik qo‘lda qolgan ko‘yicha
Go‘yo yer-la xayrlashardi.
Ehtirosga to‘la yuzida
O‘limdan hech asar yo‘q edi.
Unga boqqan kishi o‘zida
U tirik deb ko‘ngli to‘q edi.
Unda marmar kabi ham sezgi,
Ham aqldan, hisdan begona,
O‘lim kabi sirli va ezgi
Bir chiroydan bordi nishona.
Lablarida ajab bir kulgi
Qotib qolmish edi beozor,
Diqqat bilan boqqan ko‘zga u
Talay g‘amdan berardi axbor:
U kulgida hayotdan judo
Bo‘layotgan dilning nafrati,
Eng so‘nggi o‘y, so‘nggi niyati
Hamda yerga sassiz alvido,
Degan kabi bir hol bor edi;
Qayg‘usiga olam tor edi.
U burungi hayot kulgisi
Behudaga qoldirmishdi iz,
Endi uni ne qilardi qiz,
Hokim ekan o‘lim uyqusi?
Bir kulgining bir o‘xshari bor.
Qech tushganda, quyosh botganda,
Dengizda zar erib o‘tganda,
Kazbek uzra kumush kabi qor
Birpas asrab shafaq nurini
Yiltillaydi uzoqdan qiyo.
Ammo yarim jonli bu ziyo
Yoritmaydi kimsa yo‘lini!..

XV

Qo‘ni-qo‘shni, qavm-qarindosh
G‘amli safar uchun yig‘ilgan.
Ko‘ksi qisib dami tiqilgan
Qari Gudal ko‘zlarida yosh,
Faryod qilib yig‘lab zoru zor,
Sochlarini yulib, so‘nggi bor
Oq otiga mindi, qo‘zg‘aldi —
Barcha mozor sari yo‘l oldi.
Yo‘l olisdir, tinmay birma-bir
Uch kecha-uch kunduz cho‘zilar:
Bobolarin yonida ular
Tamaraga qazmishlar qabr.
Qishloqlarni o‘t qo‘yib bosgan,
G‘ariblarni talagan, osgan
Gudalning bir o‘tmish avlodi
Ko‘kka chiqib fig‘oni-dodi
Kasal bo‘lib yotib qolganda,
Gunohlarga botib qolganda
Ayblarini yuvmoq qasdida
Faqat bo‘ron o‘ynagan, uchgan,
Qarchig‘aylar zirvasin quchgan
Qoya uzra, bulut pastida
Urug‘iga aylab nishona
Solmoq bo‘lgan edi butxona,
Tezda Kazbek qorlari aro
Bir kaliso yasaldi tanho
Suyaklari unda bo‘ldi jo.
O‘sha baland qoya sal o‘tmay
Go‘ristonga aylandi bazo‘r,
Ko‘kka qancha yaqin bo‘lsa go‘r,
Go‘yo bir oz issiq bo‘lganday?
Odamlardan narida har dam
Go‘yo so‘nggi uyqu buzilmas…
Bekor! O‘tgan sevinch, o‘tgan g‘am
O‘lganlarning tushiga kirmas…

XVI

Bir farishta moviy samodan
Oltin qanot qoqib o‘tardi;
Ul gunohkor jonni dunyodan
Quchog‘ida olib ketardi.
U yupatib gunoh qizini
Shubhalarin quvardi undan,
Gunoh bilan azob izini
Ko‘z yoshi-la yuvardi undan:
Jannat sasi olisroq yerdan
Eshitilarkan ularga, birdan
Ularning hur yo‘llarin kesib,
Xuddi kuchli shamoldek esib
Do‘zaxi ruh guvillab uchdi,
Quyun kabi samoni quchdi.
U dovuldek kuchli edi-yu,
Chaqmoq kabi yaltirar edi,
G‘ururlanib tentaklarcha u
«Qiz meniki! Yo‘qol sen!» dedi.
Tamaraning gunohkor joni,
Vahm bilan to‘lib har yoni
Farishtaga o‘zini urdi,
Duo o‘qib qaltirab turdi.
Kelajakning taqdiri shu choq
Hal bo‘lardi: chunki u tag‘in
G‘azab bilan solib qovog‘in
Qiz oldida yoymishdi quchoq.
Ammo uni, ey parvardigor,
Shu choqda kim taniy olurdi?
Qanday g‘azab bilan u g‘addor
Achchig‘lanib nazar solurdi,
To‘lmish edi butkul so‘nggi yo‘q —
Dushmanlikning o‘lim zahri-la
Yuzlaridan go‘rga xos sovuq
Yog‘ar edi yovuzlik, hiyla.
«Ket shubhalar qora ruhi, ket!»
Dedi osmon elchisi unga:
«Ket ey beor, chekil ey bezbet,
Endi sening hadding yo‘q bunga!
Etar shuncha tantana qurding,
Etar shuncha sen yo‘ldan urding;
Endi hukm soati yetdi,
Parvardigor qatʼiy amr etdi!
O‘tdi unga sinov kunlari,
O‘tdi unga azob tunlari,
Erning foniy kiyimi bilan
Zulm zanjiri yechildi undan.
Bilgil! Uni ko‘pdan kutardik,
Ko‘pdan unga biz ko‘z tutardik.
U shundayin ruhlardandi-ki,
Ular uchun hayot — bir damdir,
Betasalli, bir onli g‘amdir.
U shundayin ruhlardandi-ki,
Rab ularning jonli torini
Yaratmishdir sarflab borini.
Ular asli dunyo uchunmas,
Va dunyo ham ular uchunmas!
Qattiq baho bilan sermehnat
Shubhalarin yuvdi u butun.
U qiynaldi, sevdi. U uchun
Endi ishqqa ochildi jannat!»
Yovuz ruhga xo‘mrayib boqib,
Ul farishta keng nafas oldi,
Sevinch bilan qanotin qoqib,
Ko‘k dengizi ichra yo‘qoldi.
Mag‘lub bo‘lgan Iblis shu zamon
Tentakona tilaklarini,
Orzularu istaklarini
Hammasini qarg‘ab beomon
Yana mag‘rur, bir o‘zi yakka
Burungidek beishq, bepakka
Mulzam bo‘lib, qayg‘uga toldi.
Bu jahonda tentirab qoldi!
Haligacha tog‘ yon bag‘rida
Qoyishaur vodiysi uzra
Quyuq bulut, tuman bag‘rida
Uzoqlardan ko‘rinib xira
G‘amgin nazar tashlab to‘rt tomon
U xaroba turadir hamon.
O‘sha haqda bolalar uchun
Hikoyalar saqlamish kuchin…
Ro‘yo kabi u tilsiz haykal,
U sehrli kunlar guvohi,
Qop-qorayib ko‘rinar sal-pal
Daraxtlarning ichidan gohi.
Pastda ovul chechak otadir:
Er yam-yashil gullab yotadir;
Guvillagan tovushlar pastda
Tog‘dan toqqa urilar asta,
Pastda mayin shabada yelar,
Uzoqlardan karvonlar kelar,
Ko‘piklanib yarqirab irmoq
Quyi tushmay, sakraydi har yoq.
Beg‘am bola kabi tabiat
Hamisha yosh; sho‘x hayot bilan
Quyosh, bahor nabotot bilan
Ko‘ngil ochib o‘ynar har soat.
Bir zamonlar navbati bilan
O‘z davrini kechirgan saroy,
Xuddi do‘stu oilasidan
Judo bo‘lgan, ayrilgan gadoy
Rangi o‘chgan, g‘amgin boqadi,
Ko‘ngillarni o‘tda yoqadi.
Uning yangi yashovchilari
Oy chiqishin kutib turalar;
Bu ularning hur bayramlari,
Chirqillashib o‘ynab yuralar.
Yangi rohib — qari o‘rgumchak
Uya to‘qir sayrashib chik-chik.
Zangori, ko‘k kaltakesaklar
Mayda toshlar hamda kesaklar
Orasidan chiqishib shomda,
Giz-gizlashib o‘ynashar tomda.
Astagina inidan ilon
Zinapoya ustiga chiqar;
Goh kulajak bo‘lib bir zamon
Kallasini pinjiga tiqar;
Goh uzayib, o‘tgan zamonda
Katta urush payti maydonda
Esdan chiqib qolgan qilichdek
Qimirlamay yotib olar tek…
Bari vahshat; o‘tgan yillardan
Hech bir yerda iz yo‘qdir benom:
Asrlarning qo‘li bulardan
Sekin-sekin o‘chirmish tamom.
Tili yo‘qdir, so‘zlay olmaydi,
Hech narsani eslatolmaydi
Na shuhratli Gudal otidan,
Na sevimli qizi zotidan.
Ammo ular ko‘milgan mozor
Zirvadagi butxona omon,
Olloh panohida beozor,
Bulut ichra ko‘rinar hamon.
Eshigida qorovul bo‘lib,
Boshdan-oyoq qorga ko‘milib,
Temir sovut o‘rniga mangu
Muz kiyinib qotib turgan u
Saqlaguchi granit toshlar
Atrofiga sovuq ko‘z tashlar…
Ko‘chay degan ko‘chkilar mudrab
Sovuq urib, muzlashib, titrab
To‘rt atrofda shalolalardek
Osilishib turadilar tek!
Bo‘ron soqchi bo‘lib yuradi,
Devorlarning changin suradi.
Qo‘shiq aytib baqirar goho,
Soqchilarni chaqirar goho.
Bir ajoyib kaliso bor deb,
Kavkaz tog‘larida turar deb,
Oq bulutlar sharqdan yelishar:
Sajda qilmoq uchun kelishar.
Ammo, ko‘pdan bu go‘rlar uzra
Hech kim kelib yig‘lamas sira.
Tund Kazbekning baland qoyasi
U o‘ljani saqlar, ko‘z uzmas.
Odamlarning mangu nolasi
Ularning tinch uyqusin buzmas.$kitap$, 1431) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- uch-doston (3 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('uch-doston', $kitap$Sayyodiy, Tabibiy, Majlisiy$kitap$, array['siir', 'klasik']::text[], '#6B2E2A', '#FBE7D6', null, $kitap${"tr": "Özbek halk edebiyatından üç aşk destanı: Tohir va Zuhra, Vomiq va Uzro ve Qissai Sayfulmuluk.", "en": "Three classic love epics of Uzbek literature: Tohir and Zuhra, Vomiq and Uzro, and the Tale of Sayfulmuluk.", "uz": "Mumtoz adabiyotimizdan uch ishq dostoni: «Tohir va Zuhra», «Vomiq va Uzro» va «Qissai Sayfulmuluk»."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('uch-doston', 'uz', $kitap$Uch doston$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'uch-doston' and lang = 'uz' and idx >= 3;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uch-doston', 'uz', 0, $kitap$Tohir va Zuhra (Sayyodiy)$kitap$, $kitap$PODSHOHNING VAZIRI TUSH KURGANI

Bor erdi Boboxon otlig‘ shahanshoh,
Vaziri Bohir otlig‘ erdi nogoh.

Ikovi ham befarzand erdi,
Parishon xotiri dilband erdi.

Bor erdi ostonasi qoshinda,
Yaqin erdi — shaharning yo‘l boshinda.

Borib bosh qo‘ydilar ostonaga ham,
Murod beruvchi davlatxonag‘a ham.

Boshini qo‘ydi Bohir, ko‘rdi bir tush,
Azalda bor edi alarg‘a ulush.

Ko‘rar, sulton birla o‘lturubdur,
Tavofi ostona bitkaribdur.

Ulug‘ ostona erdi berdi dodin,
Berib ostona ham jumla murodin.

Bu tush birla ajab dilshod bo‘ldi,
Tamomi qayg‘udin ozod bo‘ldi…

Bu tushni ko‘rdiyu uyg‘ondi Bohir,
Borib sultonig‘a chun qildi zohir.

Dedikim: — Tush ko‘rubman podshohim,
Shukur, Ollog‘a maqbul bo‘ldi ohim. ..

So‘zini eshitib sultoni olam,
Xudog‘a (shukr) etibon bo‘ldi xurram.

O‘turg‘on yeridin ozod qo‘pdi,
Bu Bohirning yuzidin tutti o‘pti.

Dedi Sulton:—Xudo farzand bersa,
Aning birla ko‘ngul xursand bo‘lsa.

O‘g‘ul bo‘lsa, ikovi do‘st bo‘lsun,
Ikovi bir tanu, bir po‘st bo‘lsun.

Agar qiz bo‘lsalar bo‘lsun dugona,
Biri-birisiga xush mihribona.

O‘g‘ul, qiz bo‘lsa ham, do‘st bo‘lsun,
Bu so‘zdinkim tonar — nomard bo‘lsun.

Bu so‘zlarni dedi shah, jahd qildi.
Ikovi o‘rtada bir ahd qildi.

Dedi Bohir: — Ayo ey shohi olam,
Bu ahdi shart shahlarg‘a musallam.

Mening haddim chu yetmish ushbu so‘zga,
Ki bo‘lg‘ay, bo‘lmag‘ay bu so‘zlar o‘zga.

Bu so‘z ustida shah qildi qasam yod,
Aning uchun bu qissa bo‘ldi bunyod.

XUDOYI TAOLO BOBOXONG‘A FARZAND BERGANI

Kel e sulton bu dam xushvaqt o‘ltur,
Ki changu nay, dafu naqqora qoqtur.

Dedi Sayyod: — Inoyat qildi tangri,
Bu shahni yorlaqab, qiz berdi tangri.

Chu o‘tdi oyu yil, g‘uncha ochildi,
Bu shahning ustiga durlar sochildi.

Berib tangrim bu shohg‘a nozanin qiz,
Bu qizning taʼrifini aytali biz.

Yuzi guldek edi, chun og‘zi g‘uncha,
Ko‘ranlar jon berurdi so‘ylaguncha.

Labi laʼlu tishi durdona erdi,
Vale ko‘rgan kishilar yonar erdi.

Yuzining qizili jannat gulidek,
Uni misli Eramning bulbulidek.

Qalamtek qoshi, yuzi mohi anvar
Ko‘zining ravshani monandi gavhar.

Qiyo boqg‘ach, kishi jonin oladur,
Kishi ko‘rsa, o‘zin o‘tg‘a soladur.

Bu shoh qizig‘a berdi to‘y bisʼyor,
Taomi bor edi yuz oncha tayyor.

Ki yig‘dilar alar hayu hashamni,
Tutub izzat bu shohi muhtashamni.

Bu shoh kengoshini elga buyurdi,
Aning otin xaloyiq Zuhra qo‘ydi.

XUDOYI TAOLO BOHIRGA O‘G‘IL BERGANI

Dedi Sayyod: Bohir o‘g‘li bo‘ldi,
Aning taʼrifi ham olamg‘a to‘ldi.

Muning otini qo‘ydi Mirza Tohir,
Yuzida mustafoning nuri zohir.

Anosining otidur Shohixubon,
Bu ham husn ichida bir mohi tobon.

Anga xon doyani boshqa qilibdur,
Bu sirni shahr eli barcha bilibdur.

Necha yillar enagalar chekib jon,
Ki harbiri bo‘lubon huri g‘ilmon.

Ko‘rung Tohirni, besh yoshg‘a yetibdur,
Bu Bohir tangri amrin bitkaribdur.

Ki Bohirning vafotin bildi ul shoh,
Dedi: «O‘lmak erur taqdiri olloh».

O‘z-o‘zidin dedi: «Sulton erurman,
Bu totor eliga ham xon erurman.

Vazirim Bohir ul Qarocha o‘g‘li,
Ki bu Tohir turur ham, oning o‘g‘li,

Ravo ermas vaziri birla xoni,
Quda bo‘lsa, malomat tortsa joni.

Kelur boshimg‘a yuz turluk malomat,
Ki xoqon elidin tortkum ihonat.

Ki man Bohir bilan shart aylaganda,
Bu sirni kim bilibtur biz deganda.

Bu sirni kim bilibtur mandin o‘zga,
Dedikim, ilmadi Tohirni ko‘zga.

TOHIR BILAN ZUHRA BIR-BIRIGA INTIZOR BO‘LG‘ONI

Kel e Sayyod, bunyod et bu qissa,
Nachuk tushti bu Tohir bekka g‘ussa.

Dedi Sayyod, o‘shul kun Bohir o‘ldi,
Eshiting banda Tohirg‘a na bo‘ldi.

Alarni bandi maktab qildi Sulton,
Bular jon birla o‘qur erdi Qurʼon.

O‘qub tillarida ilmi majoziy,
Vale ko‘ngillarinda ishqibozi.

Bu maktabxona erdi bir bahona,
Kelurlar erdi ul ikki dugona.

Ki qo‘llarin solib bo‘yunlarig‘a,
Ani ko‘rgan boqar o‘yunlarig‘a.

Gahi qosh-ko‘z ikisi soz qildi,
Taqi ko‘ngil qushi parvoz qildi.

Ko‘ngilda ishqni bunʼyod qildi,
Ki Tohir bu g‘azalni yod qildi:

Ey shamsi anvar yuzlugum, ko‘rmagay erdim koshki,
Ko‘nglumni, gavhar ko‘zlugum, bermagay erdim koshki.

Ey gulshani Bog‘i Eram, ey mihribon, toza sanam,
Laʼling sharobin dam-badam so‘rmagay erdim koshki.

Ishqingda man, ey bexabar, yig‘lab yurub shomu sahar,
Hijron chekib, xuni jigar yurmagay erdim koshki.

Izlab visoling, ey guhar, bo‘ldum gadoyi dar-badar,
Himmat etogin belga bar urmagay erdim koshki.

Miskin Sayyodiy bokaram, bo‘ldum su illo lojaram,
Mardonavor ishqa qadam qo‘ymagay erdim koshki.

Eshitti Zuhra bu Tohir so‘zini,
Ki ishq o‘tig‘a soldi ham o‘zini.

Bu so‘zni eshitib devona bo‘ldn,
Aningchun xalq aro afsona bo‘ldi.

Chu ishqa hamdamu hamroh bo‘ldi,
Qizil guldek yuzi chun koh so‘ldi.

Hamisha maktaba hamroh borurdi,
Bu sirni shahr eli barcha bilurdi.

Iloji yo‘q edi chun g‘ayri maktab,
Bu maktabxona ham kafisha bar kaf.

Ikisi chirmashur hali pechakdak,
Birisi qarchig‘ay, birisi o‘rdak.

Vale ikkisiga aytmas edilar,
Ayon bo‘ldi ikisiga bu sirlar.

Ki bir kun ikkisi o‘ynab kelurdi,
Ki bir xotun kelib, oldinda turdi.

Dedi: —Shahzodalar, man bo‘z qo‘yubman,
Aning uchun kelib, munda turubman.

Manam bechorai bir beva zanman,
G‘aribu bevazan ham bevatanman.

G‘ariblarning duosini olinglar,
Bo‘zimdin ul tarafga yo‘l solinglar.

Bu so‘zlarga quloq solmadi Tohir,
U yerda beadablik bo‘ldi zohir.

Ki hazlon shavq etdi ul qarig‘a,
Ki bu oshiq borib tegdi qarig‘a.

Tegib oshiq qarig‘a, bo‘ldi xandon,
U yerda o‘zga so‘zlar bo‘ldi chakdon.

Dedi xotun: — Maninglan qilma bozi,
Qilako‘r Zuhra jonim birla bozi.

Agar sanda aql bo‘lsa, ey o‘g‘lon,
Qilako‘r Zuhra xonim birla javlon.

Dedi Tohir: — Manga aytg‘il, na sir bor?
Qilako‘r ushbu sirni manga izhor.

Dedi xotun: — Onangdin so‘z eshitkil,
Sabr qil, sabr ila maqsuda yetkil.

Bu so‘zni eshitibon Mirza Tohir
Borib onasig‘a so‘z qildi zohir.

Dedi onasig‘a:— Ey jonim ona,
Maning jonimg‘a mehribonim ona.

Ki bilman qaysi tog‘din qush uchubdur,
Bu qozu turna qay ko‘lga tushubdur.

Maning ko‘nglum tilar ul ko‘lga borsam,
Bukun man anda borib, ov ozlasam.

Ki maktabdin keladurman, o‘zum och,
Bu ko‘nglum orzu qildi qovurmoch.

Anosi chust chobuk qo‘pdi anda,
Buyurg‘och ham qovurmoch qildi anda.

Dedi onasig‘a: — Barhaqqi roziq,
Qo‘lung birla manga bergil muvofiq.

Qo‘lungdin osh yemak ko‘nglum tilabtur,
Sanga rozim demakka so‘z qolibtur.

Ki,— Xush,— deb, qo‘lig‘a oldi qovurmoch,
Ki mahkam tutti qo‘lin ul uzatg‘och.

Dedi Tohir: — Ona, tangri haqidin,
Muhammad mustafoning hurmatidin.

Dedi, — Ona, na so‘z bor eshitali,
Qo‘lumdin kelsa, maqsadg‘a yetali.

Qo‘li kuygach dedi: — Ey nuri diyda,
Eshitsang qissani, bo‘lg‘ung ramida.

Otang birla Boboxon qildi paymon,
Ajal yetti — otang topmadi darmon.

Unuttuq biz ani, siz ham unutung,
Na savdodur, bolam, ko‘ngil sovutung.

Alar xonim erur, xonlarg‘a loyiq,
Ko‘ngul berma alarg‘a, bo‘lma oshiq.

Agar ko‘ngul berursan, fitna ortar,
Tanimga o‘t tushar, olamni o‘rtar.

Eshitti ushbu so‘zni Tohiri mast,
Bu ishq o‘ti bilan ul bo‘ldi payvast.

Iki dona qovurmoch qo‘lg‘a oldi.
Kitobini olib, qo‘ynig‘a soldi…

Kel ey Sayyod, boshla emdi doston,
Zimistonda nachuk ochildi bo‘ston.

Guliston ko‘rmagay bodi xazoni,
Raqiba tangri yegkurgay zavoli…

Dedi Sayyod, — Tohir qildi angez
Ki xilvat yerda qilg‘aylar suxan rez.

Bor erdi shohning bir sayrgohi,
Chiqarlar erdi anda goh-gohi.

Otin ayturlar erdi Bog‘i maydon,
Qilurlar erdi anda xo‘b javlon. ..

Kirib bog‘ ichiga ikki dugona,
Biri bulbul, biri gul birla lola.

Ikisi qo‘shulub, xo‘b munglashurlar,
Ufushub, quchushub, ko‘p yig‘lashurlar.

Biri-biriga deb rozi dilini,
Ki harna ko‘nglidagi mushkilini.

Alar bu soza tuzdi ikki tori,
Qirib bog‘ ichida bu ishq yori.

Chu ishq ahlida bo‘lmas nangu nomus,
Ko‘ziga hech ko‘runmas dushmanu do‘st.

Haqiqat ishqdur bu ishq bozi,
Vagar na bo‘lmasun ishqi majoziy.

Dedi Tohirki: — Ey ruxsorai husn,
Qilib ishqing mani devonai husn.

Otang birla otamning ahdi, ey jon,
Yaratibdur bizi qudratli yazdon.

Der ermishkim, anga ko‘rmam ravo man,
Bu sirdin telba yanglig‘ mubtaloman.

Nachuk bo‘lg‘ay muning tadbiri, ey jon,
Qolibman ishq vodisinda hayron.

Ki sandin o‘zga manga yor bo‘lmas,
Bu ko‘nglum so‘rg‘uchi dildor bo‘lmas.

Firoqingda ajab g‘ussa yutubman,
Umid birla etagingni tutubman.

Duochingiz erurman kecha-kunduz,
Fido bo‘lsun bu jonim yakka-yolg‘uz.

Firoqing o‘tida bas yonadurman,
G‘aming birlan bukun hamxonadurman.

Yuzungdin parda olg‘il ey nigorim,
Ki shamʼing o‘tig‘a parvonadurman.

Saningdek yo‘q jahonda dilbari sho‘x,
Saning vasfing bilan afsonadurman.

Visoling dashtida lab tashna qoldim,
Labing sharbatin ichsam, qonadurman.

Qilib manzil bukun baytul hazanni,
Ki azmi sokini vayronadurman,

Sayyodiy ayladi bisyor zori,
Talabgar kosai paymonadurman.

Ki bu yuo‘zni eshitti Zuhra xonim,
Dedi:— Ey mehribonim, kuydi jonim

Ki Tohir bu g‘azalni qildi oxir,
Dedi Zuhra: — Otamdur turfa kofir.

Tiriklikda kishining ahdi bo‘lsa,
Yomondur ahdni bas kishi buzsa.

Otam tonsa tonur, man tonarim yo‘q,
Azaldindur bu qismat tonarim yo‘q.

Maning ham boshima tushti bu savdo,
Ki bo‘ldi ishq vodisinda shaydo.

Saningdek uchramasdur manga bir yor,
Ko‘ngul purg‘am, ko‘zo‘m uyquda bedor.

Mudom yo‘qtur meni sabru qarorim,
Yoruq dunyoda sandursan madorim,

Ki san Layli erursan yori majnun,
Ki man Majnun erurman chashmi purxun.

Vayo san Majnunu man sanga Layli,
Vale, bor Laylining Majnung‘a mayli.

Ikisi bog‘ ichida, zoru hayron,
Bo‘lub bu shahri Totor misli giryon.

O‘shul maydon ichida bog‘bone
Bo‘lubon ikisi bir korvone.

Bularning barcha ishlarin ko‘rubdur,
Boboxonga ani ham yetkurubdur…

Shaho ko‘rdum chaman ichra qo‘nubdur turfa shunqore,
Nazokatlar bo‘lur paydo takallum qilsa guftore.

Aning man vasfi avsofin qilay oldingda ey shohim,
Agar oqil esang o‘lturma oni, tingla miqdore.

Ajoyib oqilu dono, bilib bu foni dunyoni —
Qilibdur mosuvo o‘zni, angla bu sirri izhori.

Bo‘lub Sayfulmuluk soniy, Badeʼni istayib topib,
Qurub suhbat, ichib boda, quyub oldinda dildori.

Go‘zal sho‘rnda bulbuldek fig‘on aylar, shohim, Tohir,
Aziz jonin fido aylar ko‘rub bu Zuhra dildori.

Iki oshiq uchun hardam fig‘onu nolalar hardam,
Bu ishqning o‘tig‘a kuygan Sayyodiydur dilafgore.

Bu xabardan g‘azablangan Boboxon Tohirni bandi qilib o‘z qoshig‘a keltirtiradi va Zuhrani Tohirga teng va ep ko‘rmay ilgarigi ahdidan qaytganligini bildiradi. Tohirni sandiqqa solib, daryoga tashlashni buyuradi.

— Bu Zuhra podshoh, san bir gadosan,
Salom haqqi bilan san oshnosan.

Odam birla odamning farqi bisʼyor,
Tafovut, xalqlarga, etti jabbor.

Otang do‘stum edi, bilguvchi g‘affor,
Yo‘q ersa, lozim erdi sanga sangsor! ..

Dedi: — Tohirni bu sanduqg‘a solib,
Ki tashlanglar ani daryog‘a borib!

Olib bordilar ul daryo labina,
Bular o‘t soldilar Zuhra jonig‘a…

Yana ul yerda Tohirning anosi,
Na qilsun, ko‘zining oqu qarosi.

Kuyub ul nolalar bisʼyor qildi,
Necha so‘zlar o‘qub, abʼyot qildi.

Dedikim: — Ey bo‘tam, mardona bo‘lg‘il,
Kechib jondin yana jonona bo‘lg‘il.

Kishi mardonalardek yo‘lg‘a kirsa,
Ul ishdin tonmayon yo‘linda o‘lsa…

Podshohning eshiginda barcha xalq dod ettilar,
Ohu vovaylo debon chun haqg‘a faryod ettilar.

Tohiri bechoraning ko‘nglini ovlab muncha xalq,
Jonlarin aylab fido, Tohirni xo‘b shod ettilar.

Olib kelturdilar Tohirni anda,
Bu sanduq ichra solib misli banda.

Ko‘tarib soldilar Tohirni suvg‘a,
Tavajjuh bo‘ldi Tohir zikri «hu»g‘a.

Ulug‘ daryo edi poyoni bo‘lmas,
G‘arib o‘lsa, aning tovoni bo‘lmas.

G‘arib o‘ldi, ko‘rung, Tohir na bo‘ldi,
Bu sanduq ichra tushti, tirik o‘ldi.

Na yerda ko‘rsangizkim, bir g‘aribdur,
Ki rangi zaʼfaronday sarg‘aribdur.

G‘aribdur qul bu Sayyod benavongiz,
Bitibdur muncha so‘z muflis gadongiz.

Solib suvg‘a barisi bo‘ldi hayron,
Ulug‘-kichik barisi bo‘ldi girʼyon.

Na qilsun Zuhrajon, bechora bo‘ldi,
Kuyubon oh urub, parvona bo‘ldi.

Qizig‘a ko‘shk yasatib erdi sulton,
Necha ko‘rsang, baland erdi, parovon.

Bu Zuhra chiqdi ko‘shk ustita uldam,
Ki keldi jumla olamni tutub g‘am.

Qilur ko‘shk ustida Zuhra fig‘oni,
Go‘yoki chiqdi ul ruhi ravoni.

Bu ko‘shk oldinda girdob bor erdi,
Nakim tushsa, ani balig‘ yer erdi.

Ko‘rung sanduq bu girdob ichra tushti,
Oqib bordiyu ham ko‘shkka yetushdi.

Sazoye qildi Zuhra: —kuydi jonim,
Firoqing o‘tig‘a o‘rtandi jonim.

Qani bir dardi dil bo‘lg‘ay qarindosh,
Ki bo‘lg‘ay erdi yolg‘uzlikda yo‘ldosh.

Bu yolg‘uzlikda ey, holing na kechkay,
Bu daryo ichra ahvoling na kechkay.

Bu so‘zning ustida mavj urdi daryo,
Na qildi mavj urub, sanduqni ando.

Bu girdobdin chiqarib suv oquzdi,
Bu Zuhra yuragindin qon tomuzdi.

Bu sanduq turmadi, girdobdin o‘tdi,
Ki hechkim tutmadi, ul oqti, ketdi.

Qoshinda olti oylik ozuq erdi,
Vale suv jonibindin nozuk erdi.

Ki bu uch oy edi oqib kelurdi,
Ki hardam bahrai suvdin olurdi…

Suv ichra boradur, suvdin nasib yo‘q,
Bu dunyoda aningdek bir g‘arib yo‘q.

Kelur bo‘lsa, kelur Shomu Iroqdin,
Ketar bo‘lsa, ketar qoshu qaboqdin.

Bu so‘zlar ertadin qolg‘on masaldur,
Har ish avvalida saʼyu jadaldur…

Qilib band ichra Tohir sabr nochor,
Ki bir sang pora keldi, turdi nochor.

Ani daryo o‘kurub urdi toshg‘a,
Ki sanduq mixi bo‘ldi boshqa-boshqa.

Ki bu sanduq uza suv bo‘ldi paydo,
Yana sanduqini oquzdi daryo.

Yana birnecha muddat kecha-kunduz,
Ki bu sanduq ichinda yakka-yolg‘uz.

O‘shul manzilning oti shahri Bag‘dod,
Aningdek yo‘q edi hech shahr obod.

Bag‘dod shohining qizi Mohim tushida Tohirni ko‘rib, unga oshiq bo‘ladi. Mohim Bog‘i Eramdek bog‘da sayr etardi. Bog‘ qarshisidan daryo oqardi. Daryo yuzida sandiq ko‘rinadi.

Dedi Mohim: — Anga g‘avvos kirsun,
Ochib ko‘rmay, oni munda ketursun.

Yana bir qiz edi oti Jahongir,
Dedikim:—Man qilurman anga tadbir.

Aning sochi edi qirq gaz tamomi,
Ko‘rub hayron qoldurdi xos-omi:

Borib sochi bilan bog‘lab beliga,
Ki murg‘i ofarin kirdi qo‘lig‘a.

Ko‘rar tushinda ko‘rgan mohi paykar,
Yuzi bog‘ning guli, lablari shakkar.

Ko‘rub Moxim ani, bir oh urdi,
— Nega oh urdilar? — deb Shahri so‘rdi.

Dedi: — Shahriki, singlim, bexabarsan,
Maning ohimni san nega so‘rarsan.

Tushumda ko‘rganimni munda ko‘rdum,
Ki shaydo bo‘ldimu devona bo‘ldum.

Mohim va qizlar Tohirni hushiga keltirib, tanishadilar. Shoh o‘z qizi Mohimni Tohirga nikohlab beradi, lekin Tohir majburiy ravishda murosasozlik qilsa ham bu shoh qiziga ko‘ngul quymaydi. Zuhrani yodidan chiqarmaydi. Zuhra ham, ayriliq o‘tiga kuyub, har vaqt Tohirni eslaydi. Boboxon esa qizining ixtiyoriga qaramay, uni o‘z ukasining o‘g‘li Qora Bahodirga bermoqchi bo‘ladi.

Bu shohning bir emukdoshi bor erdi,
O‘shul qardoshining o‘g‘li bor erdi.

Der erdilar otin Qora Bahodur,
Urush bobida erdi xo‘b bahodur,

Ani charladiyu dedi so‘zini,
Bu shoh anga berur bo‘ldi qizini.

Ki shohning ko‘ngliga kelgan masalli,
Qizim ham shod bo‘lg‘ay deb, tasalli.

Xayol etdiki, Tohirni unutur,
Anga mashg‘ul bo‘lub, ko‘nglin suvutur.

O‘qudi fotiha domod qildi,
Bahodur ko‘nglini ham shod qildi,

Eshitti shum xabarni Zuhra xoni,
Badar qildi yig‘ilg‘an siymu zarni.

G‘ariblarg‘a berur sangporalarni,
Olur ko‘ngillarin bechoralarni.

Ki yaʼni bir necha dastgir bo‘lg‘ay,
Bu, Tohir jonig‘a tadbir bo‘lg‘ay.

Eshikdin qora cho‘mmoq ham kelibon,
Ketar erdi uzoqdin telmurubon.

Kelur erdi, anga boqmas edilar,
Agar so‘z so‘rsa, so‘z qotmas edilar.

Tutar erdi ko‘ngilda gina bisʼyor,
Bu, Tohirdin eshitsa zarra axbor.

Borib, tutub aning boshini kessa,
Bu qizlar ko‘zicha oldig‘a eltsa.

Vale qizlar ani bilmas edilar,
Ki zarra ko‘zga hech ilmas edilar.

Bularning fikrina ham kecha-kunduz —
Chiqarurlar barisi ohi dilso‘z.

Yana Zuhra qilib nolonu garʼyon,
Tilinda Tohiri, ko‘nglinda hayron.

Zuhra Tohirdan darak topish uchun ishonchli bir kishini uzoq safarga ketayotgan karvonga qo‘shib yuboradi va qayerga bormasin ishq savdosida kuygan oshiq sifatida kuylab yurishni, shu yo‘l bilan Tohirni topish mumkinligini uqtiradi.

Bu so‘zlarni eshitib ersa qosid,
Ravon bo‘lg‘ay yo‘l uzra yakka Vohid.

Yurubon har shaharda soz etardi,
Ki zodi ishq, deb og‘oz etardi.

Ki nogoh, uchradi bu shahri Bag‘dod,
Bo‘lur g‘amgin kishilar anda dilshod.

Saylgoh erdi, shahlar sayr etardi,
Ki bu yo‘l saylgoh ichra o‘tardi.

Turub shahzodalar birla bu Tohir,
Nishoni otar erdi, ko‘rdi zohir.

Turub qichqurdi qosid — zodi ishq — deb,
G‘arib aftoda bo‘lg‘an zodi ishq — deb.

Tushubdur ishqg‘a, sarvu sumanman,
Xarobu xasta dilu mehribonman.

Maningdek bormakan koshonai ishq,
Maningdek bo‘lsa bir jononai ishq.

Maningdek bir musofir hech shaharda —
Ki bo‘lg‘aymu asir ul bahru barda.

Bu ishq yodini qosid qildi oxir,
Bu so‘zlarning barin angladi Tohir.

Dedi Tohir: —Ayo shahzodalar, siz —
Turubsiz, bir bo‘lak ozodalar siz.

Bering ruxsat, borib, holin so‘rayin,
Na bo‘lubdurki, ahvolin bilayin.

Qayu shahzodaning farzandi ekan,
Qayu mahporaning dilbandi ekan.

Kelib so‘rdiki:—Ey mardi dil orom.
Qayu mayxona ishqidin ichib jom.

Bo‘lubsan be[navo], yo‘qtur qaroring,
Aql bobinda zarra ixtiyoring?

Vujuding taxtida kim to‘r qurubdur?
O‘shul to‘r ichida kim o‘lturubdur?..

Bo‘lubman bu shaharda ishq asiri,
Ki yo‘qtur mandin o‘zga bir g‘aribi.

Ki hech g‘amxor bormukan g‘ariba,
Qayu yerdin sani tortib nasiba?

Dedi Tohirki: — Shahrim shahri Totor,
Ki jumla korvonlar andin o‘tar.

Ki shoyad tushsa yo‘ling ul yeriga,
Salom et bizdin ul Mohim pariga.

Musofir bir yigit Bag‘dodda sizga,
Ki ko‘p qulluq-salom yibordi sizga.

Sabab birlan tushubdur ul musofir,
Tilay deb sizdin ulkim makru tadbir.

Dengiz albatta bu so‘zlarni anga,
Tarahhum aylagay shoyadki manga.

Dedi qosidki: — Ey ishq mubtalosi,
Tushub boshig‘a g‘ariblik havosi.

Man aning qosidiman, yaxshi bilgil,
Ketar bo‘lsang, ketar fikrini qilg‘il.

Bu so‘zlarni eshitib, ersa Tohir,
Chiqardi yuragindin oh zohir.

Quchoqlashib ikovi yig‘ladilar,
Bu turg‘anlar yuratin dog‘ladilar…

Dedi sultong‘a Tohir arz bisʼyor,
Bu ishning avvalidin qildi axbor.

Eshitti ersa ul arzini sulton,
Aning ko‘nglini ovlab, bo‘ldi xandon.

Dedi: — Na yerda san bo‘lsang tirik bo‘l,
Bo‘yun toblamag‘il, ketsang ana yo‘l.

Turarsan, diydamiz ustunda turg‘il,
Ketarsan, yana bir aylana kelgil.

Ki bo‘lsun jumla mushkuling kushodi,
Qilako‘r bizni ham, albatta, yode.

Bu so‘zlarni dediyu berdi bir xat,
Kelibdur emdi Tohirg‘a bu davlat.

Bag‘dodda Vohid Shahri nomli qizni sevib qoladi. Tohir boshliq to‘y-tamosho bilan Shahrini Vohidga beradilar. Vohid Bag‘dodda qoladi. Tohir xushlashib, uchqur ot bilan o‘z yurtiga qaytadi.

Keturub mindi Tohir yaxshi jonboz,
Uchar erdi yurusa misli shahboz.

Yurudi jahd ilan, haq dedi bisʼyor,
Ko‘zinda yoshiyu ko‘nglida diydor.

Bor edi yo‘lida bir necha rahzan,
Odamxo‘r qirq qaroqchi erdi rahzan.

Borur erdi yo‘l uzra mastu, mag‘rur,
Ko‘ngilda ishq o‘ti, qo‘linda tanbur.

Nigori yodi birlan soz etardi,
O‘zining sozig‘a ovoz etardi.

Bu Tohirg‘a alar uchradi nogoh,
Tutub, band etdilar Tohirni nogoh.

Dedi Tohir alarg‘a arzi holin,
O‘zini ham, yana Zuhra nigorin.

Bular ham bildilar oshiq ekandur,
Bu Tohir Zuhraga loyiq ekandur.

Dedilar oshiqona bir g‘azal yod,
Eshitibon sani aylali ozod.

Oshiqam, ey do‘stlar, jonimg‘a jonon istaram
Bu havo gullarni naylay, o‘zga bo‘ston istaram.

Lablari obihayotdir tashna lab bechorag‘a
Davlatingda man yana bir obi hayvon istaram.

Yorsiz jannatg‘a borsam, zulmati hijron o‘lur.
Nolau afg‘on etib, bir mohi tobon istaram.

Dardi bedarmong‘a qoldim, yo‘q tabibi hoziqim,
Maqdaminga bosh qo‘yub, dardimga darmon istaram.

Qul Sayyodiy oshiq ersang, istama ozodliq,
Man o‘zumni xok etib, dardimga darmon istaram.

Qaroqchilar Tohirga zarar yetkazmay qo‘yib yuboradilar. Tohir yo‘lda borar ekan qarshisidan bir to‘da «ota bezor, ona bezor» sipohi chiqib, yo‘lini to‘sadi. Tohir bularga ham sof vijdonli g‘arib oshiq ekanini aytib, zararsiz qutuladi. Tohir Zuhraning ishtiyoqida oshiqib borar ekan, qarshisidan buyuk bir tog‘ chiqib, o‘tkali yo‘l bermaydi.

Ki bu yo‘l tog‘ orasidin o‘tardi,
Nakim, karvon kelib, o‘tib ketardi.

Bu tohir keldi yo‘l boshig‘a o‘tkay,
Ki bu tog‘din o‘tub, manzilga yetkay.

Dedi Tohir: «Darig‘o, qismatim yo‘l,
Ki bu tog‘ ichra naylay, hasratim yo‘l.

Ko‘rung, tog‘ berkilib, bo‘ldi giriftor,
Yurur yo‘li yo‘q erdi, qoldi nochor.

Ki bu tog‘ ichra o‘lsam, bir g‘aribman,
Qizil gul bargi erdim, sarg‘aribman.

G‘arib o‘lsa, kishi bo‘lmas qoshinda,
G‘arib o‘lsa, g‘arib yig‘lar boshinda.

Bu Tohir tog‘ning shaʼniga abʼyot —
O‘qub, yig‘lar bu yolg‘uzlikda — Farhod.

Ki yig‘lab dedikim: —Ey sangi xoro,
Na qildim man sanga miskin gadoyo?!

G‘ariblarg‘a rahm qilmadi dog‘lar,
G‘ariblikda g‘arib yo‘lini bog‘lar.

Bu dunyoda na mushkuldur g‘ariblik,
Ajoyib turfa bedildur g‘ariblik.

Agarchi o‘z yerinda shoh bo‘lsa,
Musofir bo‘lsa, bir quldur g‘ariblik.

G‘arib[ni] ko‘rsangiz hech qilmang ozor,
Eram bog‘inda bulbuldur g‘ariblik.

G‘arib ko‘nglini sindurmoq yomondur,
Shikasta notavon quldur g‘ariblik.

Sayyodiy el orasinda g‘aribdur,
G‘aribi xoksor quldur g‘ariblik.

Tohir xudoga munojot aytadi. Tog‘ ayrilib, yo‘l beradi.

Yana yo‘lg‘a kirib andog‘ yurardi,
Tevani yo‘l bilan tez-tez surardi. ..

Qo‘rundi shahri Totorning qarosi,
Hayal etmakka yo‘qtur mojarosi.

Vale ham saqlamaydur ko‘zda yoshin,
Etib yo‘l ustida tevani boshin…

Borib ko‘shk ostida tevasi cho‘kti,
Tushub, teva yuzidin siypab o‘pti…

G‘AZALI MIRZO TOHIR

So‘zni bilib so‘zlaganlar xo‘b bilur so‘z qadrini,
Farqi yo‘q ko‘p so‘zlaganlar ne bilur o‘z qadrini.

Bog‘u bo‘ston qadrini bilsaki har zog‘u zag‘an,
Bulbuli shaydo bilur gulzoru gulrez qadrini.

Har kiming boshig‘a tushmay bilmas ul g‘am lazzatin,
Kim g‘aribdur, ul bilur bir ohi dilso‘z qadrini.

Yor ila yurding Sayyodiy, bilmading el qadrini,
Oqilu dono bilur ham yor, ham el qadrini.

Zuhra Tohirni o‘z haramida yashirin saqlaydi. Uni kunduzi sandiqqa yashirib, kechalarigina suhbatlashadi. Bir makkor kampir bundan voqif bo‘lib qoladi. Endi sirni saqlash mumkin bo‘lmay qolganini bilgan Zuhra, fursatni g‘animat bilib, Tohir bilan ochiqdan-ochiq suhbat va bazm uyushtiradi.

Bu so‘zning ustida enaga keldi,
Bu so‘zning maʼnisin angladi, bildi.

Dedi: — Ey piyra zol, qavli badkor,
Ko‘rub Tohirni ul bo‘lubdur ag‘’yor.

Nachuk bo‘lur bular tadbiri emdi,
Kelur bu piyra zan taqsiri emdi.

Dedi Zuhra enagagaki:— e yor,
Borib ham kelturing Tohirni tayyor.

Ki birdam o‘lturali yaxshi xilvat,
O‘tub ishrat, kelur bo‘lg‘ay maishat.

Enaga charladiyu keldi Tohir,
Bu o‘tkan mushkul ishni qildi zohir.

Ki oxir chorladi uy qizlarini,
Bari xizmatdaki qirqinlarini.

Barisi ko‘rdi Tohirning yuzini,
Bari bir yerda qo‘ydilar so‘zini.

O‘lum kelguncha bir ishrat qiloli,
Manga qismat bo‘lur, so‘ngra ko‘roli.

Dedi Zuhraki:—Avval ishratimdur,
Maning oldimda o‘lsa, davlatimdur.

Agar o‘lsak, ki mardona o‘loli,
Bir-ikki kunga mastona yuroli.

Ki charlatib bari sozandalarni,
G‘azal qichqurg‘uchi ozodalarni,

Urub ko‘shk ustida ming shodiyona,
Baland qoqturdilar ming shodiyona.

Bari sozanda turub soz qildi,
G‘azalxonlar anga og‘oz qildi.

Bularniig zavqini ul shoh eshitti
Alarning ishratig‘a shukr etti.

Dedi: — Tohirni savdosin unutti,
Qizim mihrin bu Tohirdin suvutdi.

O‘zi ham charlatibon o‘n kun to‘y,
Ki so‘ydurdi yuz otu yuz gala qo‘y.

Xaloyiqni ajoyib qildi maʼmur,
Naqora chaldurub surnoyu tanbur.

Xabari yo‘q alarning ham bularning
Bularning ham xabari yo‘q, alarning.

Bu sulton bilmadi qizini makrin,
Bu qizlar bilmadi sultonni dardin.

Bu makru hiyla birlan to‘y bo‘ldi,
Nikoh etmakka guftugo‘y bo‘ldi.

Bu xon etdi nikoh Qora otig‘a,
Shukur qildi: «Qo‘shuldi o‘z zotig‘a».

Bu qiz etdi nikoh Tohir otig‘a,
Quloq soling xudoning sanʼatig‘a.

Necha kun ushbu davron birla o‘tdi,
Xaloyiq bildiyu sulton eshitti.

Hukm qildiki sulton:— anglangizlar,
Agar bir tutsangizlar, bog‘langizlar.

Judo uchrasa, munda kelturunglar,
Vagar bo‘lsa, tutub ham o‘lturunglar…

Keturub oshiqi bechoralarni,
Tutub band etdilar ovoralarni.

Faqir Tohirni aylab bandi mazbut,
Bu Tohirdin ketibdur emdi behbud.

Ikisini tutubon, xonlarig‘a,
Olib bordilar ul sultonlarig‘a.

Boradurlar raqiblar shodu xurram,
Vale bu ikkisinda yuz tuman g‘am…

Buyurdi Tohiri jallodlarig‘a,
Ko‘lunda xanjari fo‘lodlarig‘a.

Olib chiqdilar ul maydon yuziga,
Jahon to‘ldi xaloyiqning ko‘ziga.

Dedi Tohirki: — Ey barcha xaloyiq,
Tavaqquf aylangiz barhaqqi roziq.

Qiloyin yorima birnecha guftor,
Ul erdi bu g‘arib jonimg‘a g‘amxor.

Qadimdin bor edi bir ahdu paymon,
Keturdi ul mani ahd ila qaydan.

Bu so‘z ustiga nogoh Zuhra keldi,
Bir ohi hajr ila bag‘rini tildi.

Dedi: — Bo‘lsun muborak ushbu maydon,
Ki man ham qilg‘um ahd ustiida javlon.

Bu maydon ichra kirding, shoshma jonim,
Sanga arzim budur ey mehribonim.

Ayo do‘stum, bukun mardona bo‘lg‘il,
So‘zungdin tonmag‘il, sherona bo‘lg‘il…

Dedi Tohir eshitib: — Ey vafodor,
Xush emdi mehribon, ey yori g‘amxor.

Manga o‘lguncha san g‘amxorlik qil,
Man o‘lsam, marduma g‘amxorlik qil.

Mani bir manzila dafni qilursan,
Ki so‘ngra maslahatingni bilursan.

Samandar kuymayon maqsudga yetmas,
Qalandar o‘lmayon mahbubg‘a yetmas.

Kuyarman ushbu kun parvonalardek,
O‘larman ham yana devonalardek.

G‘aribing ruhiga takbir qilg‘il,
G‘aribing qabrig‘a shabgir qilg‘il.

Raqiblar jabridin qildim vidoi,
Ki sandin o‘zga manga barcha yog‘i.

O‘qub maydonda qichqurub urar oh,
Aning holig‘a yig‘lar g‘ayri ul shoh.

— Ey Nigorim qolmadi bu tanda darmon, alvido’,
Bo‘ldi yori yordin qilmoqg‘a farmon alvido’.

Man bukun qildim safar shahri xomush ichrakim,
San qolib topqung hayoti jovidon jon, alvido’.

Man qachon ayrilg‘ay erdim, javri sulton bo‘lmasa,
To azal mundog‘ bo‘lubdur, javri sulton alvido’.

Qahr aylab zuljalol etdi ikimizni judo,
Emdi bo‘lmas dardimiz, dardimga darmon alvido’.

Bu maydon ichra tushdim yakka-yolg‘uz,
Muborakdur manga bu iydi navruz.

Ayo beglar bag‘ishladim jonimni,
Bu maydon ichra oquzung qonimni.

Bu so‘zdin o‘zga so‘zni ul demadi,
Ulardin o‘zga qayg‘u hech yemadi…

Dedi Zuhra: — Ayo ey, notavonim,
Tasadduq ayladim man tanda jonim.

Manga yo‘qtur bu jondin zarra qayg‘u,
Bo‘lub dunyo manga sansiz qorong‘u.

Ki sandin so‘ng na kun ko‘rgum, ey jon,
Saning yo‘lingda bu jonimdu qurbon.

Mazoring oldida tuzay mazore,
Qilay qonim bila man lolazore.

Saning qabring boshinda turbatimni,
Tuzayin barcha ko‘rsun ziynatimni.

Tirikligim qurutub, xok etarman,
Ki xanjar birla ko‘ksum chok etarman…

Qilib uch kunki duchor bir-biriga,
Ki ruxsat berdilar jallodlarig‘a.

Kesib ul yerda Tohirning boshini,
Bari xalq ko‘zidan to‘kdi yoshini.

Zuhra Tohirning jasadini qirqin qizlariga ko‘tartirib, motam bilan o‘z haramig‘a olib boradi. Janozaga qirq ming odam yig‘iladi. Hofizlar turluk ohanglarda o‘qib, maytni katta tantana bilan ko‘madilar. Zuhra egniga «qora kurta» kiyib, motam tutardi, ko‘z yoshlarini to‘kib, Tohirning qabrini ziyorat qilardi. Shu vaqt Qora Bahodir yana Zuhraning huzuriga kelib, Tohirni unutishni va o‘ziga tegishini yana taklif qiladi. Zuhra bu balodan qutulish uchun yolg‘ondan to‘yga rozilik bildiradi va Qora Bahodirni to‘y tadorikini ko‘rish uchun jo‘natib o‘zi Tohirning qabrig‘a qarab yuguradi.

Yugurib yetti ul qabrning boshig‘a,
Xabar bo‘lmadi yori-yo‘ldoshig‘a.

Ki bir xanjari bor erdi belig‘a,
Sug‘urdi xanjarin, oldi qo‘lig‘a.

Qo‘yub xanjarni ham ko‘ksiga uldam,
Ani tutg‘oni yo‘q qoshig‘a hamdam.

Ishorat qildi uldamda o‘ziga,
Ko‘runmay ota-onasi ko‘ziga.

Yurakin qabra qo‘ydi, urdi bir oh,
«Murodim bul edi, yetkurdi olloh»

Kalima aytdi Zuhra, bo‘ldi oxir,
Vale, o‘lmakdin o‘zga yo‘qtu tadbir.

Pichoq o‘ynab chiqibon bog‘irindin,
Bo‘yoldi kulli shay qizil qonidin,

Ki soni bo‘ldi bu qizlar xabardor,
Bari motamda bo‘ldi zori afgor.

Zuhrani Tohirning qabri yoniga dafn etadilar. Zuhraning vafotidan keyin Qora Bahodir ham o‘zini o‘zi o‘ldiradi. Buning ota-onasi o‘g‘lini Tohir bilan Zuhra kabrlarining oralig‘iga ko‘madi.

O‘ngunda Zuhrau so‘ngunda Tohir,
Ikov o‘rtasida Qora Bahodur.

Yana tushdi arog‘a anda ag‘’yor,
Yana bo‘ldi biri birisiga zor.

Biri gul bo‘ldi, biri navbahori,
Ikisi chirmashubdur, turfa holi.

Vale Qora Bahodur ham ko‘korib —
Chiqibdur, ikkisin orada yorib.

Ko‘koribdur ajib turfa tikoni,
Ki maʼlum bo‘ldi ul ag‘yor ekoni.$kitap$, 1576) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uch-doston', 'uz', 1, $kitap$Vomiq va Uzro (Tabibiy)$kitap$, $kitap$Shoh Vomiq bir kecha Azroni tushida ko‘rib tozadin oshiftalig‘da yagona bo‘lg‘oni va Azroning hama ahvolin so‘rub yuz shavqu zavq bila yo‘lg‘a ravona bo‘lg‘oni.

Xush ulkim baxtni bedor topg‘ay,
Agar uyquda vasli yor topg‘ay.

Hamul kim ishq ilmida mudarris,
Edi ham nuqta fannig‘a muhandis.

Bu yanglig‘ qildi bu yerda hikoyat,
Ki Vomiq uyquda qilg‘ach farog‘at.

Tushida ko‘rdikim mahbubi Azro.
Hamul kecha dog‘i chodirda, ammo—

O‘tirmish o‘zi birla suhbat aylab,
Takallum behadu beg‘oyat aylab.

Boqib chun ko‘rdi ul ishqi jahongir,
Erur Azro ayoqi uzra zanjir,

Balo zindonida mahbus bo‘lmish,
Ko‘zi ham qonlig‘ ashki birla to‘lmish.

Ko‘rub Azroni ul shohi vafokesh,
Oyoqda qayd ila g‘amgin dili resh.

Qilib hayratni bermas hechgah yod,
Ki topg‘ay band poyi sarv ozod.

Magar oshiq erur zanjiri avbosh,
Ki zulfidek oyoqig‘a qo‘yar bosh.

Qilib bu vajhdin zulfin parishon,
Ki o‘pgay soqini zanjiri pechon.

Ko‘rub Vomiq, bu yanglig‘ mojaroni,
Chekib afsus ila ohu navoni.

Dedi: «Key halqai zulfing girihgir,
Sani kim qildi mundoq poy zanjir?

Nedindur tavq bandi siym soqing,
Bu zindon ne uchun bo‘ldi visoqing?

Qafasda rasm erur band o‘lsa bulbul,
Kishi hargiz qafasda ko‘rmamish gul.

Bu dam ko‘rdum ajab rasmi digargun,
Ki Layli bastai zanjiri Majnun.

Sen o‘lmishsen chu zanjir ila basta,
Anga loyuq meni majnuni xasta.

Seni qilg‘uncha bu zanjir dilgir
Mening bo‘ynimg‘a tushgay erdi zanjir».

Dedi Azro bo‘lub xun ashk afshon:
«Ki, ey mehru vafo shahrida sulton.

Ham ul tunkim bo‘lub shavqim ziyoda
Qo‘lingg‘a bermisham bir jom boda.

Bo‘lub andin pari ranju anolig‘,
Topib ishqing g‘amig‘a mubtalolig‘.

Manga tushdi bu ikki band mushkil,
Oyoq zanjir toptiyu, girih dil.

Etushdi behadu son ishq dog‘i,
Balo bazmida ichdim davr ayog‘i.

Vale sen saltanatda shod bo‘lg‘il,
Xilofat taxtida obod bo‘lg‘il.

Buni bil lekkim g‘amxonai ishq,
Na g‘amxona, buyuk koshonai ishq.

Emas g‘ammozdin bir lahza xoli,
Gar oshiq dun erur, yo‘q ersa oliy.

Erur paydo jinu ins ichra hosid,
Qilurg‘a o‘rtada raddi maqosid,

Bu vajh ila manga ham bir jamoat,
Hasad aylab ayon behaddu g‘oyat.

Eturdilar qilib ko‘nglumni g‘amlig‘,
Otam nazdida asru kuttahamlig‘.

Bo‘l emdi voqif, ey shohi yagona,
Eshitsang bor uzun munda fasona.

Meni ishq ayladi bu nav’ pobast,
Balou, dardu, anduh ila hamdast.

Sening ishq ichra ahvoling nechukdur
De, o‘tgan moh ila soling nechukdur?

Mening hijronda dardu mehnatim ko‘p.
Mashaqqat birla dog‘u hasratim ko‘p.

Sening holing nechukdur dardu g‘amdin
Firoq ichra nihoyatsiz alamdin?

Meni qildi sipohi dard pomol,
Sanga hijron g‘amidin nedur ahvol?

Agarchi men erurman g‘amda poband,
Bo‘lub sen saltanat taxtida xursand.

Mayi ishratni doim aylagil no‘sh,
Meni ham qilma yodingdin faromush.

Rahmi mehri vafo tarkini tutma,
Meni bechorani dog‘i unutma».

Chu Vomiq dilbari holini bildi,
To‘kub ashkin base faryod qildi.

Debon behaddu son va hasratolar,
Huzun aylab, chekib ohu navolar.

Darig‘o, bu nechuk bordur alomat,
Alomat dema, bal ro‘zi qiyomat,

Ki andoq nozanini moh siymo,
Yuzi gul, qomati sarvi dil oro,

Meningdek bir gadoni shomatidin,
Judo bo‘lsa bu yanglig‘ rohatidin,

Alo ey dilbari yaktoi davron,
Jamoling nashʼa baxshi sog‘ari jon.

G‘ami ishqing erur dardim davosi,
Tanimg‘a jon berur ko‘ying havosi.

Rahi ishqingda zoru bekas erdim,
Firoqning otashi ichra xas erdim.

Seni ko‘rdum bu hol,at birla mahzun,.
G‘amu dardu malolim bo‘ldi afzun.

Bor erdim dardi hajringda fitoda,
Bu dardim barchadin bo‘ldi ziyoda.

Ne yanglig‘ aylagum bu ishga chora,
O‘lay yo xud qilay o‘zimni pora.

Fido bo‘lsun yo‘lingda jismu jonim,
Sanga bo‘lsun tasadduq xonumonim.

Erur ishqing manga o‘lguncha pesha,
Sening yodingda bo‘lg‘umdur hamisha.

Qilib lutfu muruvvatlar huvaydo,
Dedi Vomiqqa ushbu lahza Azro:

«Ki, ey mehru vafo shahrig‘a sulton,
Xilofat masnadi uzra Sulaymon.

Bani odam arosidin mani zor,
Seningdek ko‘rmadum yori vafodor.

Necha ko‘rsang dog‘i ranju mashaqqat,.
O‘zingg‘a aylamishsen sabr odat.

Vafo yo‘lidin o‘lmay inhirofing,
So‘zingda bo‘lmadi aslo xilofing.

Hamul kunkim muabbad sorig‘a san,
O‘qur erding borib ilm ila fan.

Ochib men ishq jangidin varaqlar,
Olur erdim vafodin ko‘p sabaqlar.

Edi mehringg‘a jo ko‘nglum harimi,
Bo‘lub jonim aro hajringni biymi.

Manga ul kunki ishq o‘ldi murabbiy,.
O‘qur erding sen ul kunda «alifbe».

Muabbad bir emastur ustoding,
Mening xattim bila chiqdi savoding.

Hamul vajh ila men o‘z suratimni.
Qilib tasvir shaklu hayʼatimni.

Sanga qilmish edim men oni irsol,
Seni to oshiq etgay deb bu timsol.

Yana o‘zni qilib bir dilkash ohu,
Chiqib ul dam sening qoshingg‘a o‘tru.

Judo sendin qilib lashkarlaringni,
Parishon aylabon askarlaringni,

Olib chiqdim seni men ul arodin,
Sanga bo‘lmay xabar bu mojarodin.

Seni ul tungi bazmimga chaqirdim,
O‘z ilgim birla bir sog‘arni berdim.

Hamul lahza manga qilding nazora,
G‘amim tig‘i yuraging qildi pora.

Bu minnat uzrini men to qiyomat,
Qila olmon ado, ey moh talʼat.

Bo‘lub ishqing bila men ham alamlig‘,
Otam yonida topdim muttahamlig‘.

Erur ko‘nglum g‘aming qaydi bilan band,
Bo‘lub dardingda jonim necha parkand.

Umidim emdi sendin bor erur bu.
Ki jahd et men sari kelmakka o‘tru.

Nechunkim kelmasang men sorig‘a gar,
Yetushgusi manga kulfat muqarrar».

Dedi Vomiq chekib afg‘onu faryod:
«Ki, ey shirin liqo yori parizod,

Sening ne nav’ yetgum xizmatingg‘a,
Musharraf ne nav’ o‘lg‘um suhbatingg‘a.

Bila olmon sening nomu nishoning,
Ne yerda erkanin joyu makoning.

Agar bilsam sening manzilgahingni,
Qilurman bosh bila xoki rohingni».

Dedi Azro anga: «Ey. mardi komil,
Maqomim topmoqingdur asru mushkil.

Agar mashriq sori bo‘lsang shitobon,
Bo‘lursen vosili xurshidi tobon».

Eshitgach ushbu so‘zni shoh Vomiq,
Bo‘lub qon ko‘ngli andoqkim shaqoyiq.

Hanuz etmay savol oning diyorin,
Dog‘i majmuʼi sirri koru borin.

Ko‘zi uyqudin aning bo‘ldi bedor,
Ko‘zidin sochib ashkini matar bor.

Qilib yuz nav’ tashvir oshkoro,
Dedi: «Yo layta mutut qabla hozo».

Minib otig‘a ul Shohi yagona,
Rahi mashriq sori bo‘ldi ravona.

Tong otg‘uncha yo‘l uzra azm qildi,
Mashomig‘a nasimi subh keldi.

Zamiri g‘arq o‘lub fayzu safog‘a,
Dedi diqqat bila bodi sabog‘a:

«Alo, yo ey nasimi subhi ravshan,
Shamimim atrbaxshi fayzi gulshan.

Bo‘lub shab zinda doru dasht paymo,
Sahar ishq ahlig‘a sen qilg‘ung iymo.

Bo‘lub har subhidam doim saharxez,
Erursen gulistonlar ichra gulrez.

Maqomingdur gahi og‘ushi g‘uncha,
Gahi gul uzra urg‘ung koj muncha.

Gahi qilg‘ung esib oroyishi gul,
Bo‘lub mashshotai gisuyi sunbul.

Urub gah bazmning shamʼini barham,
Urarsen gul yuzig‘a gohi shabnam.

Havodoring gulu sarvi guliston,
Sanoxoning bori nasrinu rayhon.

Erur sahni guliston sayrgohing,
Bo‘lub rayhonu nasrin farshi rohing

Shamiming atri birla tavʼamondur,
Bahori bog‘ aro hukming ravondur.

Eshit bu multamas men notavondin,
Baloyi ishq ila ozurda jondin.

Ki nogah sayr etib har dashtu vodiy,
Guzargoh aylasang mashriq savodi,

Kezib sayr aylagil mashriq diyorin,
Tamosho ayla bog‘u ko‘hsorin.

So‘rog‘ aylab, qilib har yon taku po‘,
Tajassus birla qilg‘il jahd asru.

Topib ul hur paykarning makonin,
Yetishgach mendin o‘pkil ostonin.

Adab birla topib ondin ijozat,
Bajo kelturgil odobi tahiyat.

Agar topsang huzurini bayakbor,
Duo birla salom et mendin izhor.

Degil: «Ey oftobi za~rraparvar,
Malohat gulshani ichra guli tar.

Bor erkandur sanga majnuni g‘amnok,
G‘ami ishqing bila aftodai xok.

Zabun o‘lmish yo‘lingda holizori,
Bo‘lub afsurda jismi xoksori.

Erur zikri tilida guftugo‘ying,
Jabini sajdagohi xoki ko‘ying,

Seni deb taxti tojidin kechibdur.
Sharobi shavq yodingda ichibdur.

Kelur po‘ya urub aftonu xezon,
Qayon borurni bilmay asru hayron.

Vale bilmas sening manzil-makoning,
Kishi topmas kito so‘rg‘ay nishoning.

Uzing gar qilmasang lutfu hidoyat,
Aning ahvoli qattig‘dur bag‘oyat».

Sabog‘a bu tariyqa shoh Vomiq,
Yurur erdi debon so‘z so‘yi mashriq.

Banogah o‘ldi mundog‘ amri voqe—
Ki, bo‘ldi sharqdin xurshid tole’.

Tushub kun partavig‘a shoh ko‘zi,
Bo‘lub zohir tilida ushbu so‘zi,

Dedi: «Key muhtasham sultoni xovar,
Falak maydonig‘a surgan takovar,

Sanga zebanda keldi qahramonlig‘,
Musallamdur sanga getistonlig‘.

Seningdek kim ko‘rubdur qahramonni,—
Ki, bir kun ichra olmishdur jahonni.

Kamina chokaring Bahromu Birjis,
Nadimi xilvating Isoyi o‘ris.

Jahon ochmoq uchun bo‘lsang suvora,
Sipohing bo‘lg‘usi mohu sitora.

Sen o‘lmay tarbiyat birla muovin,
Emas komil nabototu maodin.

Sening nuring bila ravshandur ofoq
Qilursen partavingdin oy yuzin oq.

Yorutmassen agar ko‘kni hisorin,
Qaro qilg‘ung jahonni ro‘zgorin.

Chu sen tarbiyat aylab oshkoro,
Bo‘lur tarbiyatingdin laʼl xoro.

Eshitgil, ey shahanshohi jahongir,
Sanga arz aylaram holimni bir-bir,

Mening ko‘nglumda bor ul boradin g‘am
Ki ishqidur manga bu dam musallam.

Yuzi gul, og‘zi guncha, qaddi shamshod,
Riyozi jannat ichra sarvi ozod.

Jamoli orazingdin olam afro‘z,
Furug‘i sendek aylar shomni ro‘z,

Sanga ul yuzdin o‘ldim mehrpayvand—
Ki, bor ruxsori ruxsoringg‘a monand.

Shoh Vomiqning beqarorlig‘ vajhidin Azrog‘a noma yozg‘oni

Alo, yo ey nasimi subhgohi,
Erursan subhi sodiqning guvohi.

Eturgung har sahar, ey fayzi dovar,
Payomi subh to xurshidi xovar.

Etur Azrog‘a ham payg‘omi Vomiq,
Ki ul xurshid erur men subhi sodiq.

Etur arzim qilib ko‘nglumni masrur,
Bo‘lay chun subhi sodiq matlai nur.

Degil, key Zuhra chehra, Mushtariy ro‘y,
Hilol abro‘, qamar talʼat, suman bo‘y,

Sanga payvasta ko‘nglum erdi mushtoq,
Firoqiig toqatimni ayladi toq.

Qilib mehri ruhing shavqing o‘tin tez,
Vujudim zarra yanglig‘ bo‘ldi nochiz.

Ko‘ngul abro‘yinga mushtoq doim,
Hiloli iyd uchun andoqki soyim.

Quyoshing tole’ et, ey mahjabinim,
Ki to yuz mehr bo‘lsun xo‘shachinim,

Bo‘lurmu muncha hijron shomi jovid,
Tulu’ etmasmu hargiz subhi ummid.

Qachong‘a tegru bo‘lg‘um zoru mahzun,
Qilib ishqing manga chun nasra afsun,

Manga jodu ko‘zungdur sehr payvand
Ki, solmay nasra sehri ul qadar band.

Meni afsuni zulfing qildi bad hol,
Agarchi nasra sehrin qildim ibtol.

Erur ko‘nglum g‘aming tig‘idin afkor.
Firoqing yetkurur jonimg‘a ozor.

G‘amingdin, ey nigori siym g‘abg‘ab,
Qachon farq aylagumdur ro‘z ila shab..

Chekib anduhi kulfat subh ila shom,
«Manga ne xobi rohatdur, ne orom.

Firoqing o‘t solib jonimg‘a asru,
Chekarman ul jihatdin haznu qayg‘u.

Chekarman har nafas faryodu afg‘on,
Bo‘lub bag‘rim g‘aming birla to‘la qon.

Ko‘ngulda dardu olomim fuzundur,
Ko‘zum ashki mudomo lolagundur.

Tilarman borho vaslingg‘a yetmak,
Mayi vaslingdin o‘zni mast etmak,

Qachonkim esgusi bodi sahargoh,
Chekarman tinmay asru nolau oh.

Qaro bo‘lmish jahon sensiz ko‘zimga,
Takallumlar qilurman o‘z-o‘zimga.

Ki, ey bargashta tole’, baxti vojun,
Bo‘lursen tobakay bu nav’ mahzun.

Qilib ishq ichra baxting rahnamolig‘,.
Qachon komingg‘a yetgusi ravolig‘.

Agarchi ishq aro sobit qadamsen,
Vale hijronda pobasti alamsen.

Agarchi o‘zni tutg‘ung mardi komil,
Vale yoring sanga yo‘q lahza moyil.

Nishoti ayshdin begonadursen,
Jahon ichra base afsonadursen.

Agar ko‘rsa nigoring bu maoshing,
Sarig‘ yuz uzra oqg‘on qonlu yoshing.

So‘rar erdy tarahhum birla holing,
Ko‘rub furqatda o‘tgan mohu soling.

Vale na sudkim ermas xabardor,
Sanga bir lahza ermas dilbaring yor.

G‘araz aylab bu yanglig‘ so‘z namoyon,
Chekarman har kecha faryodu afg‘on.

Sanga aylab bu lahza sharhi ahvol,
Salomu nomani qilg‘umdir irsol.

Salom, ey qoshi you kirpigi o‘q,
Sening hajringg‘a emdi toqatim yo‘q.

Salom, ey nozanini sho‘xi tannoz,
Bo‘lubdur mehnatim ko‘p, rohatim oz.

Salom, ey lablari koni halovat,
Manga yo‘q sensizin xobi farog‘at.

Salom, ey nozparvar nozipiyro,
Nechuk topg‘um visoling bazmin oyo.

Salom, ey ko‘zlari shahlou fatton,
Ani o‘pmakni istab chekkum afg‘on.

Salom, ey jabhasi xurshidi xovar.
Qachon shomimni qilg‘ungdur munavvar.

Salom, ey mahvashi sarvi gulandom,
Qachon ilgingdin ichkumdur to‘la jom.

Salom, ey insu jins ichra yagona,
Mening sori qachon bo‘lg‘ung ravona.

Salom, ey lutfi dardimning davosi,
Yorutg‘ay ko‘zlarim husnin ziyosi.

Salom, ey mehribonim, rozdorim,
Qachon ollingda bo‘lg‘usi qarorim.

Salom, ey hurvash, Iso sifotim,
Bo‘lur oyo qachon g‘amdin najotim.

Salom, ey vaslinga jonim fidodur,
G‘aming tig‘i bila ko‘ksum yarodur.

Salom, ey laʼl koni qandu shakkar,
Qachon bo‘lg‘umdur ondin bahra parvar.

Salom, ey noz fanni ichra mohir.
Visoling birla qil xushnud xotyr.

Salom, ey fikri oromi zamirim,
Qolibmen hajr aro bo‘l. dastgyrim.

Salom, ey talʼating tobanda xurshid,
Qilurman ko‘rmak oni doim ummid.

Salom, ey komi jonu rohati dil,
Manga lutf ila bo‘l bir lahza moyil.

Labingdin ayru ichsam bodai bob,
Topar ondin mazoqim taʼmi xunob.

Yuzing hijronida o‘tdur manga gul,
Soching fikridadur o‘t dudi sunbul.

Tuzar bazm ichra mutrib zer ila bam,
Quloqimg‘a kelur faryodi motam.

Agar partav solur ustimga mahtob,
Qaton yanglig‘ meni o‘rtar o‘shul tob.

Ko‘runur ko‘zuma gul shakli axgar,
Urar gul reshasi jonimg‘a nishtar.

Nasimi jonfizo yetsa mutayyab,
Samum oso yeturgay jonima tab.

Ko‘runsa ko‘zuma miynoyi gulrang,
Topar ul lahza ko‘nglum shishasi zang,

Etibdur jong‘a bas anduhi g‘amdin,
Yuzum kohi erur dardu alamdin.

Qilib lutfu karam, ey sho‘xi dilkash,
Meni chekkil o‘zingga kahrabovash,

Iloji vasl uchun aylab chu tadbir,
Manga qilding ishorat azmi tasxir,

Qilib lutfu inoyat hayyi yazdon,
Tamomi mushkil ishlar bo‘ldi oson.

Vale bordur bu mushkil uzra mushkil,
Ki ko‘rmasmen qilib ko‘yingda manzil.

Kecha-kunduz bo‘lib ko‘yungda zoyir,
Zamone bo‘lmadim husningg‘a nozir,

Qilurmen jon bila, ey g‘ayrati hur,
Yana bo‘lsam ne yanglig‘ ishga maʼmur,

Chu Vomiq nomasi Azrog‘a yetdi,
O‘qub sirridin o‘zni ogah etdi.

Olib ilgiga Azro ham qalamni,
Javobig‘a bu nav’ etti raqamni.

Azroning shoh Vomiq nomasig‘a javob yozib Bahrom bila Bejodaning ham siyosat bila qatlg‘a yetmagin iltimos qilg‘oni

Ne hush farxunda soatdur bu ayyom,
Ki yetdi yordin jonbaxsh payg‘om.

Saharkim aylabon iqbol taʼyid,
Yetushmay subhg‘a payg‘omi xurshid.

Hanuz ogoh bo‘lmay shohi xovar,
Ki vaqt o‘ldiki qo‘yg‘ay boshg‘a afsar.

Eturdi bas nasimi subhi sodiq,
Hazin Azro uchun payg‘omi Vomiq.

Bo‘lub bu baxti xob oluda bedor,
Manga nogah yetushdi vaʼdai yor.

Erur ul nomai dildori gulchehr,
Muhabbat bar muhabbat, mehr bar mehr.

Etib ul noma qildi xotirim shod,
Ki g‘am ilgidin erdi xatti ozod.

Oritdi xotirimdin gardi kulfat,
Hazin ko‘nglumga yetkurdi masarrat.

Ochib ko‘rgach savodin oshikora,
Nishoti ishratim bo‘ldi du bora.

Xatidin topdi afzoyish nishotim,
Rumuzi qildi afzun inbisotim.

Manga hosil bo‘lub baxtu saodat,
Jahon andar, jahon komi murodat.

Alo, ey xisravi xurshid afoar.
Sarafrozi salotin banda parvar.

Ko‘rub nomang‘ni bo‘ldi toza jonim,
Balolardin erur oxir zamonim.

Demishsankim g‘ami hijron qilur sho‘r
Balou dardi furqat kelturur zo‘r.

Nechuk men kelturay bu so‘zga toqat,
Ki menda yo‘qdur aslo omnu rohat.

Bahar surat sanga yetsun payomim,
Sabo birla yetushgan chog‘ salomim.

Salom, ey qomati sarvu sanubar,
Sanga bormen kanizi zoru kamtar.

Salom, ey husni mehri olam aro,
Aning hajrida shomim tiyra ammo.

Salom, ey mardlar farzona mardi,
Rahi ishq ichra ushshoq ahli fardi.

Salom, ey xotirim ichra nishotim,
Xayoling birla bordur inbisotim.

Salom, ey ishqning mulkida sulton,
Salom, ey zubdai oli Sulaymon.

Salom, ey zoyiri dargohi taqdis,
Kelib sen nisbati ahfodi Bilqis.

Salom, ey nisbati pokiza gavhar,
Qachon vasling manga bo‘lg‘ay muyassar.

Salom, ey ishq ahlin pokbozi,
Jamiyi poklarning sarfarozi.

Salom, ey qomati sarvi ravonim,
Zamirim quvvati, jism ichra jonim.

Salom, ey quvvati jismi nizorim,
Habibim, mehribonim, rozdorim.

Salom, ey fazlu hikmat ichra yakto,
Sanga yo‘qdur jinu insonda hamto.

Salom, ey mahjabini shahd guftor,
Eshitmakka kaloming bo‘lmisham zor.

Salom, ey ishq ichra sobit aqdom,
Visolingdin manga yo‘q o‘zga bir kom.

Salom, ey lutf pesha mehr bunyod,
Musallam der sanga ishq ichra Farhod.

Salom, ey sohibi mehru muhabbat,
Erur oshiqlig‘ing har kimga musbat.

Meni sendin fuzundur ishtiyoqim,
Tutashqon sarbasar o‘tdur visoqim.

Mening ilgimda bo‘lsa chorai kor,
Bo‘lur erdimmu muncha xastai zor.

Sening birla bo‘lub payvasta hambar,
Hamog‘ush o‘lmag‘ay erdimmu yaksar.

Qilur erdim bu ishda saʼy ila jahd,
Labim laʼlingdin o‘lg‘ay erdi pur shahd.

Qilib jon javharin har dam nisoring,
Ko‘zumga to‘tiyo aylab g‘uboring.

Qilib sarving bila sarvimni hamdo‘sh,
Niholing birla shamshodim ham og‘o‘sh.

Gulu bulbul kabi bo‘lsak, chamanda,
Masarratdin bo‘lub labriz handa.

Tarabgoh o‘lsa vuslat gulistoni,
Nishimin bo‘lsa vuslat oshiyoni.

Topib vaxdat mayidin kom payvast,
Gar o‘lsaq g‘aybati bazmida sarmast.

Visol o‘lsa aro yerda agar kom,
O‘zing saʼy aylasang topg‘ay saranjom.

Bu dam bo‘l vasl ishig‘a chora pardoz,
Visol ohangin emdi aylagil soz.

Bu dam elga sening hukming ravondur,
Buyurmoqlig‘ hamon butmak hamondur.

Sening farmoningga eldur musaxxar,
Nega vuslat ishin qo‘yg‘ung muaxxar.

Yana qilg‘um bir ish sendin tavaqqu’,
Xusulidin base qilg‘um tazarru’,

Ki ul Bejodau Bahromi nammom,
Ki qildilar meni ishqingda badnom.

Alardin chekmisham doim taallum,
Alam andog‘ yeturmas moru kajdum.

Base ochdilar abvobi xusumat,
Adovat nishidin yetkurdi zahmat.

Chekib tig‘i zabonu xanjari taʼn,
Havolat ayladilar dashnai laʼn.

Qilib bo‘hton, urub jonimg‘a yuz nish
Malomat birla ko‘nglum qildilar resh.

Aningdek qildilar shonimda bo‘hton,
Ki qatlimg‘a alardin bo‘ldi farmon.

Manga axtar olardin bo‘ldi manhus,
Ki men bo‘ldum balo sajnida mahbus.

Bu holatda meni gar ko‘rsa gardun,
Qotig‘ holim uchun yig‘lar edi xun.

Sen emdi qil manga lutfu inoyat,
Alarni qil sazovori siyosat.

Alar kirdorig‘a loyiq jazo ber,
Sazovor o‘lsa qaysi ish sazo ber.

Agar sen qilmasang bu ishni mafqud,
Visolimdin yetushmas bo‘yi behbud».

Chu noma shoh Vomiq sori yetti,
Bu holatg‘a base afsus etdi.

Taassuf aylabon behad ayon ul,
Bu yanglig‘ nuqtalar qildi bayon ul:

«Ki ul muddatki aylab no‘sh boda,
Maqomim erdi bog‘i dilkushoda.

Chun aylab bu xabar ko‘nglumni noshod,
Qasam bu ish uchun qilmish edim yod.

Ki gar topsam parilar mulkiga dast,
Alarni qilg‘amen tufroqg‘a payvast.

Olurman intiqomi yor alardin,
Ki ko‘rmish ranju g‘am bisyor alardin,

Niholi davlatimkim topdi bolish,
Kerak dushmang‘a bersam emdi molish».

Shoh Vomiqning malik Shahbolg‘a nasihat berib, Bahrom bila Bejodaning siyosat bila qatlg‘a yetkurgoni

Sen, ey nafsim sitamkeshi sitamkor,
Nechun muncha yeturgung elga ozor,

Ichirgung elga doim javr ila qon,
Bu ishdin bo‘lmag‘ung hargiz pushaymon.

Bu savdo hech sanga behbud qilmas,
Sanga aslo nasihat sud qilmas.

Oshiqma, bir kuni bo‘lg‘ung sazogir,
Nekim qilding kelur olingg‘a bir-bir.

Ko‘rursen harna bergan zahmatingni,
O‘zing ichkung ichurgan sharbatingni.

Kishi har yerda sochsa tuxmi xanzal,
Tama’ qilsa shakar, bil oni ajhal.

Bo‘lur, bas, ul nafas Vomiq g‘azabnok,
Turub o‘z manzilidin chustu cholok.

Shahi Shahbol sori bordi filhol,
Ko‘rub bu holin aning shoh Shahbol.

Dedi lutf ila: «Key farzona farzand,
Jabiningg‘a nedindur qahr payvand.

Aning gar boisin qilsang izhor,
Mening holingdin ar qilsang xabardor.

Nekim dafʼidurur qilg‘um tadorak,
So‘zini aylab o‘zga toji torak».

Dedi Vomiq: «Shaho, olam panoho,
Faridunfar. Skandar dastgoho,

Bu dargoh ichra ikki shum niyat—
Ki, durlar shohg‘a arkoni davlat.

Alar chun mardi davlatxoh emaslar,
Bilingkim loyiqi dargoh emaslar.

Alarni shah tutubdur garchi maʼfu,
Bu ish shahlarg‘a loyiq keldi asru,

Vale qilmoq ul ikkini siyosat,
Kelibdur sizga qonuni riyosat.

Bu ikki kim erurlar shahg‘a badxoh,
Alarni hushturur qatl aylasa shoh».

Malik Shahbol eshitdi chun bu so‘zni,
Qilib g‘arqi xijolat ul ham o‘zni,

Dedi Vomiqg‘a: «Bersang har nekim pand,
Barisidin bo‘lurmiz biz barumand,

Burundin ham manga bu ishda Tayfur
Nasihat birla taklif etti mavfur.

Bu ishda men va lekin aylab ehmol,
Xato birla o‘turgum moh ila sol»,

Debon bu so‘zni andoq qildi farmon,
Ki qatl ettilar ul ikkini ul on,

Bas ondin so‘ngra Vomiq birla Azro
Tashakkur sajdasini qildi barjo,

Ko‘ngulni aylabon shodonu xurram,
Sharobi aysh ichdilar damodam.

Shoh Vomiq o‘z mansublari birla Chin shahrida qolib malik Shahbolning Jobilso kishvarig‘a murojaat qilg‘oni

Chu topti to‘yning ayyomi itmom,
Dog‘i aysh ila o‘tdi necha ayyom.

Ki Vomiq oldi hoqondin ijozat,
Bilodi Chindin etmakka azimat.

Dedi Vomiqg‘a onda shoh Fag‘fur
Ki ey ko‘nglum visoling birla masrur!

Bilodi Chin ajab dilkash makondur,
Jahondin o‘zga bu ham bir jahondur.

Erur onda nihoyatsiz ajoyib,
Ajoyibdin dog‘i ko‘bdur g‘aroyib.

Nishoti aysh erur anda farovon,
Jahon sayri erur bir yon, bu bir yon.

Turub qil munda sayru ishrati bazm,
Chu bir yil o‘tkarib so‘ng aylagil azm.

Bo‘loli necha kun hamsuhbatu yor,
G‘animatdur bu dam bir-birga diydor».

Shahi Vomiq chu bu so‘zni eshitdi,
Qolurni shahri Chinda jazm etdi.

Nechunkim Chinni sayriyu, havosi,
Ko‘ngulda erdi doim muddaosi.

Vale Shahbol ila o‘zga necha shoh,
Hama qildilar o‘zni ozimi roh.

Malik Shahbol Jobilsog‘a ketdi,
Bori shah o‘z bilody sori yetdi.

Qolib Chin uzra Vomiq shodu xurram,.
Chekib bazm ichra tun-kun sog‘ari jam.

Taxayyul mujibatidin uzub qayd,
Tuzub gah bazmu gohi aylabon sayd.

Gahi Azro bila xilvatda erdi,
Gahi ahbob ila ishratda erdi.

Gahi sayr etdi bog‘i dilkushoda,
Tuzub bazm onda, oshom etdi boda.

G‘araz shohi Naimu, shoh Vomiq,
Ham Osafi soniy — uch yori muvofiq.

Haram ahli bila bir necha muddat,
Qilib Chin mulki sayrin ikki navbat.

Nekim anda esa asbobu ashyo,
Borisin qildilar yaksar tamosho.

Bu sayr ichra ajoyib ko‘rdilar ko‘b,
Tilsimotu g‘aroyib ko‘rdilar ko‘b.

Xudo turluk ajoyib qildi ijod,
Qoyu birni ko‘rubdur odamizod.

Base sayru tomosho ayladilar,
Topib nekim tamanno ayladilar.

Agar bersam olar borig‘a tafsil,
Yetar bu nusxag‘a itlolu tatvil.

Banogah bir kuni majlis edi garm,
Dedi Vomiqg‘a Osaf: «Bu sifat bazm,

Ki erdi mardi neku Saʼd tojir,
Yeturdi bizga turluk naf’ vofir.

Bu muddat ichrakim biz komronmiz,
Topib maqsudi xotir shodmonmiz.

Erur vojib angakim ushbu ayyom,
Muruvvat birla qilmoq lutfi inʼom».

Shahi Vomiq bu yanglig‘ qildi farmon,
Ki oni qildilar hozir ham ul on.

Anga aylab muhibbona muloqot,
Maqomin sadri majlis qildilar bot.

Bo‘lub ogoh mundin shoh Fag‘fur,
Anga lutfu karam ko‘rsatdi mavfur.

Ki yaʼni o‘z nadimi xosi etdi,
Vaziri sohibul ixlosi etdi,

Etib chun Saʼd bozirgong‘a davlat,
Musallam bo‘ldi manshuri vazorat.

Ne xush xislat erur axloqi neku,
Nekim qilding kelur ollingg‘a o‘tru.

Muruvvat pesha qilkim hayyi sone’,
Yeturgay, qilmayin ajringni zoye’.

Ketur, soqiy, sharobi behjat anjom,
Ki qilg‘umdur vatan sorig‘a quddom.

Minal imon emish chun hubbul avton,
Bas o‘lg‘umdur vatan sori shitobon.

Shoh Vomiq bila Azro va Osaf soniy bila Shakarduxtlarning shahri Sabog‘a azimat qilib, shoh Naim bila Havroning Tojkan shahriga ruju’ etkanlari

Bu hodisg‘a edi ulkim mubashshir,
Bo‘lub turluk vaqoyeʼg‘a muharrir.

Qilib izhor lutf ila fasohat,
Bu yerda bu sifat surdi hikoyat.

Ki chun Osaf bila sulton Vomiq,
Qilib bir yilg‘acha ishrat muvofiq.

Chun o‘tdi bo‘yla bir yil guftugo‘ei,
Ko‘ngulga tushdi manzil orzusi.

Xususan shoh Vomiq subh ila shom,
Anosin ko‘rmak etdi maqsadi kom.

Etushdi soniy Osaf ko‘ngliga ham, .
Otosini ko‘rarning shavqi mahkam.

Qilib xohish vatang‘a qilg‘ali azm,
Ketarni o‘zlariga qildilar jazm.

Muni fahm aylagach Saʼd ila Fag‘fur,
Chekib g‘am yig‘ladilar zoru ranjur.

Bo‘lub oxir falak javrig‘a qoyil,
Safar asbobig‘a ne bo‘lsa qobil.

Qumoshu ganju ajnosi xazoyin,
Nafois ham javohir ulcha mumkin.

Bularni tevalar ustiga olib,
Yana necha g‘ulomu cho‘ri olib.

Chu bu lahza yetushdi shoh Shahbol,
Olib yonida ko‘b asbobu amvol.

G‘araz, bo‘ldi xazoyin andoq afzun,
Ki go‘yo erdi yaksar ganji Qorun.

Vale shohi Naim asbobin avval,
Qilib ul yerda tayyoru mukammal.

Burun bo‘ldi hamadin ul yagona,
Bilodi Tojkan sori ravona.

Mahinbonu sanam ham ushbu muddat,
Olib Fag‘furdin ketdi ijozat.

Naimu shoh Vomiq lek ul on,
Bu yanglig‘ ayladilar ahdu paymon:

Ki bir xat bir sori qilg‘aylar irsol,
Qilurg‘a bir-birovdin koshifi hol.

Bas ondin so‘ngra Vomiq birla Azro,
Shakarduxt ila Osaf ruhafzo.

Vido‘ aylab olarg‘a shoh Shahbol,
Dog‘i Fag‘furu Saʼdi Farrux iqbol.

Necha farsax bo‘lub Vomiqg‘a hamroh,
Ruju’ ettilar ondin so‘ng chekib oh.

Ko‘tarib devlar asbob ila ganj,
Yo‘l aylab qatʼi bo‘ldilar qadam sanj.

Chekib gardun uza chatri zar andud,
Quyosh oso edilar roh paymud.

Xiromon bo‘ldi Azro mindi havdaj,.
Nafois kiydiyu bo‘ldi mutavvaj.

Shakarduxt ayladi manzil amori,
Qoshida necha mahvashlar tatori.

Yurib yo‘l surʼat ila devlar tez,
Nechukkim bodi sarsar qildilar xez.

Bo‘lub bori yurarda yo‘l sabuktoz,
Bori payki sabodek po‘ya pardoz.

Qilib surʼat olar andoqki gardun,
Chekib har biri yuz ming ganji Qorun

Amori dar amori ahli nomus,
Nechukkim shamʼi mahmil qildi fonus.

Chaman yanglig‘ bari g‘arqi tajammul,
Bo‘lub bori zarafshon o‘ylakim gul.

Maalqissa yurub yo‘l bir necha kun,
Yetushdilar Sabo nazdig‘a bir tun.

Tushub ul yerda maskan ayladilar,
Yotib oromni fan ayladilar.

Vale shahr ichra mujda aylab irsol,
Yubordilar birovni onda ul hol.

Eshitdi chun bu mujda Osafi pir,
Yigit bo‘ldi gar erdi piri dilgir.

Xabar yetgach bo‘lub xurram, nigorin
Topib, behjat zamiri topdi taskin.

Nigorin chun Zulayxoi quhansol,
Du bora zindagonlig‘ topdi filhol.

Tarabdin tuz bo‘lub sarvi xamida,
Guli pajmurda bo‘ldi navdamida.

Chu navmid erdi ondin masnadi oj,
Shaqoyiqdek shukufta boshida toj.

Dedi, xursand o‘lub: tamhidi dovar,
Bihamdullahki, bo‘ldi baxt yovar.

Sabo shahrig‘a bog‘lab toaa oyin,
Yeturdilar hama joyig‘a tazyin.

Bori mavzuʼni qildilar charog‘on,
Edilar muntazir majmui inson.

Bas ondin so‘ng Nigorini yagona,
Istiqbol etgali bo‘ldi ravona.

Vaziri Barxiyo barcha akobir,
Dog‘i shahr ahlidin tokim asog‘ir.

Hama aylab istiqbol, o‘ldi xursand,
Bo‘lub diydor fayzidin barumand.

Ko‘rub chun shoh Vomiq ham anosin,
O‘pub ixlos birla xoki posin.

Ko‘rub Osaf atosini ham ul on,
Quchub bo‘ldi base masruru shodon.

Maqom o‘ldi iki Yusufg‘a Kanʼon,
Yetib bemorlar dardig‘a darmon.

Bahor o‘ldi ketib fasli xazoni,
O‘luk tanlarni o‘ldi toza joni.

Vaziri qaddi ham, piri kuhansol,
Alif topdi qadin bor erdi chun dol.

Bas ondin so‘ng qilib taʼyini soat,
Yetushdi kechaning nisfig‘a muddat.

Pariyu odamiy barcha havodin,
Nuzul etdilar atrofu sabodin.

Namoyon aylabon behad tajammul,
Solib aflok uza ovozi g‘ulg‘ul.

Hamul tun xo‘b soat ichra Vomiq,
Xilofat masnadig‘a bo‘ldi loyiq.

Berib Osafg‘a ahkomi vazorat,
O‘zi maskan etib taxti jalolat.

Dog‘i ul dam Shakarduxt ila Azro,
Parido‘xtu malika ruh afzo.

Haram ichra kirib tutdilar orom,
Bo‘lub masrur hosil aylabon kom.

G‘araz borcha el o‘ldi shodu xurram,
Javohirlar qilib iysori maqdam.

Sipohi insu jin tortib tarona
Navozish ayladilar shodyona.

Maqom aylab maloyik xittai xok,
Bo‘lub shahri Sabo bir olami pok.

Nigorin aylabon jon birla parvo,
Ano yanglig‘ Shakarduxt ila Azro.

Qo‘yub xizmatda xizmatkor olarg‘a,
Qilib jon gavharin iysor olarg‘a,

Bo‘lub davlat yangi boshdin muyassar,
Alar vasli ko‘zin qildi munavvar.

Ketib ko‘nglidin anduhu g‘ami ranj,
Nisor etti alarg‘a yuz tuman ganj.

Xush ul soatki har mahjuri bedil,
Chekib g‘urbat qilur mulkida manzil^

Ketur, soqiy, sharobi rohat afzo,
Ki qilg‘umdur vatanda emdi maʼvo.

Kerak ko‘nglimga qilsam shodlig‘ni,
Baliyatdin topib ozodlig‘ni.

Adolat birla tutg‘il emdi boda,
Ki adling keldi mushtoqi ziyoda.

Shoh Vomiq sariri saltanati shahri Saboda qaror tutub dodu adl bunyod qilg‘oni

Chu mindi saltanat taxtig‘a Vomiq,
Aningdek ayladi adli muvofiq.

Ulusni ayladi adl ila masrur,
Jahon mulkida bo‘ldi o‘yla mashhur.

Ki ondin so‘ngragi xayli salotin,
Der erdilar anga anvoi tahsin.

Aning adlini yod aylar edilar,
Stehsonin ziyod aylar edilar.

Qilib Nushravon dog‘i oni yod,
Bilur erdi o‘ziga oni ustod.

Base ko‘rguzdi adli ichra zoye’,
Qilib izhor qonuni badoye’.

Eshitsa nogihondin ohi mazlum,
Berur erdi sazoi zolimi shum.

Libosini qilib har kecha tag‘yir,
Qilur erdi ulus holig‘a tadbir.

Chun ul bu nav’ bo‘ldi shohi odil,
Duosig‘a hama el erdi shog‘il.

Kelibdur xush shiori adl, ori,
Anga vorid bo‘lubdur amri bori.

Bil, ey sohib .sariri mulku davlat,
Madori saltanat keldi adolat.

Shahi bemaʼdalat zebo emastur,
Imorat beustun barpo emastur.

Agar yetmak tilarsen haqdin imdod,
Raiyatni karamdin aylagil shod.

Desangkim qasru davlat bo‘lsa barpoy,
Saxou adl ila bo‘lg‘il neku roy.

Eshitdim Kisri sultoni dovar,
Dedi Xurmuzg‘a, ey farxunda sarvar,

Raiyat beh erur sulton shajardur,
Shajar beh ila doim borvardur,

G‘arazkim, Barxiyo birla Nigorin,
Qilib shahlig‘ uchun Vomiqni taʼyin.

Va lekin o‘zlari tarki hukumat
Qilib tangriga etdilar ibodat.

Nigorin topshurub Vomiqg‘a avrang,
Ibodatxona sori qildi ohang.

Topib ham Barhiyoi piri ruxsat,
Qilurg‘a go‘shada holiqg‘a toat.

Etib o‘z mansabin soniyg‘a taslim,
Anga ilmu vazorat berdi taʼlim.

Tutub, soqiy, qadah, ko‘nglumni qil shod,
Ki holiqdin tilarman o‘zga avlod.

Erur haq lutfi tavlidu tanosul,
Zamoni qilmog‘il ondin tag‘oful…

Shoh Vomiq salbi va Azroning rahmidin shahzodalar tavallud topib jon ko‘ngli yana tozadin xurram bo‘lg‘oni

Xusho ulkim berib erdi xalafzod,
Ko‘zin ravshan qilur diydori avlod.

Erur maqsud avlod ila farzand,
Iki dunyoda qilg‘uchi barumand.

Ulug‘lardin bu so‘z bordur muqarrar,
Ki har odamda farzand o‘lmasa gar,

Aning bo‘lmas zamiri komi hosil,
Bo‘lur balkim savobi dog‘i zoil.

Qachon bo‘lg‘ay ul odam oti foni,
Ki qolg‘usi xalaf farzandi ohi.

Sadaf oti qolur olamda, ori,
Ki boqiy bo‘lsa durri shohvori.

Chu Vomiq masnad uzra joy tutdi,
Ki bir yil muddati Azrodin o‘tdi.

Xabar topg‘och shahi Vomiq ki Azro,
Ki bo‘lmishdur anga haml oshkoro.

Shukufta bo‘ldi ondin shoh Vomiq,
Nechukkim tong yelidin subhi sodiq.

Oni bu mujda qildi shodu xursand,
Ki asru bor edi mushtoqi farzand.

Chu Azro hamlidin o‘tdi necha moh,
Aningdek bir o‘g‘il tug‘di banogoh.

Ki erdi ul mahi avji najobat,
Yuzidin barqzan nuri saodat.

Nigorin aylabon ondin mubohot,
Onga deb Nosiri soniy qo‘yub ot.

Qilib Vomiq ko‘zin ul nur ravshan,
Guli vaslidin o‘ldi ko‘ngli gulshan.

Bas oni doyag‘a topshurdi ul on,
Ki qilg‘ay parvarish behaddu poyon.

Yana Vomiq yorutdi chashmi ummid,
Qilib Azro necha farzand tavlid.

O‘g‘ul erdi birisi, lekin oni,
Yuzi erdi chu mehri osmoni.

Bo‘lub diydoridin xursandu masrur,
Qo‘yub oning otin shahzoda Mansur.

Birisi oni duxtar edi, ammo —
Otini qo‘ydilar Bilqisi sug‘ro,

Shakarduxt ila Osafdin hamul on,
Bo‘lub farzand tavlidi farovon.

Alar birla jamii shahzoda,
Topib tarbiyat anvoin ziyoda.

O‘qub maktabda asru darsi taqdis
Ki soniy Nosiru Mansuru Bilqis.

Shahi Vomiq alarg‘a erdi ustod,
Berur erdi ulumu maʼrifat yod.

Alar taʼlimig‘a ko‘b ayladi jid,
Ki har bir bo‘ldi ustodi Mo‘bid.

Qilib kasbi kamolu fazlu donish,
Bo‘lub har bir charog‘i ahli binish.

Qilib, ey soqiy, altofi inoyat,
Tabibiyg‘a keturgil jomi behjat.

Ki qilg‘usi nasihatgo‘lik izhor,
Jahon ahvolini aylab namudor.

Shoh Vomiq o‘z o‘g‘li Nosir soniyg‘a nasihat bergonining bayoni

Hamulkim bor edi hikmat bayonlig‘,
Bu yanglig‘ qilg‘usidur nuktadonlig‘.

Ki chun shahzoda mayli maktab etdi,
Dog‘i o‘n besh yilg‘a yoshi yetdi.

Basi kasb etdi osori fazoyil,
Ulumu fannu irfonu xasoyil.

Mafavvaz zotig‘a bo‘ldi balog‘at,
Ato aylab anga tengri shijoat.

Shahi Vomiq oning ko‘rgach kamolin,
Ulumu fitratu johu jalolin.

Xayolig‘a bu bo‘ldi oshkoro, .
Ki kecha pand anga qilg‘usi insho.

Rusumi saltanatda toki komil,
Bo‘lub qilg‘ay talab neku xasoyil.

Erur albatta sultonlarg‘a lozim,
Ki avlodig‘a bersa pand doim.

Dog‘i loyiq xirad ogohlarg‘a,
Ki hikmat yod bergay shohlarg‘a.

Hamul vajh ila bir tun shoh Vomiq,
Nasihatg‘a bilib o‘g‘lini loyiq.

Bo‘lub xilvat aro osuda xotir,
Qoshig‘a ayladi Nosirni hozir.

Anga dediki: «Ey farzona farzand,
Quloq solg‘il sanga bergumdurur pand».

Dedi shahzoda: «Aylang amru farmon,
Qiling nekim nasihatdur namoyon.

Necha vaqt o‘ldikim sizdan tilab pand,
Erurman subh ila shom orzumand».

Dedi Vomiq: «Ki, ey ko‘nglum sururi
Eshit avval sanga budur zaruri.

Ki aylab fikr asli xilqatingni,
Ko‘zing ollig‘a keltur tiynatingni.

Ki bir qatra suvdin xalloqi jabbor,
Seni xalq etti, lek ul dog‘i murdor.

Takabbur qilma |oni yodinga sol,
Xudoning birligin bil doim ulhol.

Hamisha tengriga aylab ibodat,
Talab qil doimo ilmu fazilat.

Qachonkim tuzsang oyini hukumat,
Rioya tut anga rohi shariat.

Haris o‘lma jahon molig‘a aslo,
Karamni pesha qil o‘zga mudomo.

Sipah xaylig‘a qil inʼomu ehson,
Raoyoni etib lutf yla shodon.

Chu siz necha ini birla ag‘osiz,
Qayu biringki gar sohib sahosiz.

Qilib hosil mening ul lahza komim,
Bo‘lursiz taxt aro qoim maqomim.

Yana bo‘lg‘il hamisha sohib insof,
Zamoni qilmag‘il xarjingda isrof.

Chu oning haqqida bor nassi qote’,
Necha tadqiq ila burxoni sote’.

Yomonlar suhbatidin ijtinob et,
Nako‘lar ulfatiga irtikob et.

Ulum ahlig‘a qil doim muhabbat,
Jaholat ahlidin et asru nafrat.

Shitob etmakdin o‘lsun ehtirozing,
Bo‘lub sabru taammul chora sozing.

Meningdek bo‘lma hargiz moili ishq,
Ki dardi g‘ussa bo‘lg‘ay hosili ishq.

Tuzarda dog‘i oyini hukumat,
Sanga bo‘lsun tunu kun afv odat.

Ki bu sheva erur zebi salotin,
Muning haqqida ham ko‘bdur barohin.

Nizomi mamlakatda subh ila shom,
Siyosat aylamakni o‘zga qil kom.

Nechunkim bo‘lmasa rasmi siyosat,
Yomon el olmag‘usi hech ibrat.

Dog‘i dunyog‘a hartaz bo‘lma moyil,
Ki ondin bo‘lmag‘ay juz g‘ussa hosil.

Anga har nechakim qo‘ysang ko‘ngilni,
Sanga boshqarg‘usi hirmong‘a yo‘lni.

Sanga aylab jahon ahvolini izhor,
Bayon etgumdurur bir necha guftor.

Dahrnoma

Jahonkim bir ajoyib gulsitondur,
Nazarga ziynati behaddu sondur.

Ochilmish gulshanida yuz sifat gul,
Erur har bir bo‘yu rangidin mul.

Kelib rangi nazarlarg‘a tarabxez,
Bo‘lub jonlarg‘a bo‘yi behjatangez.

Erur har gulshani ishratg‘a maʼdan,
Oni qilg‘usidur aysh ahli maskan.

Farovon sahnida ashjori oning,
Bo‘lub lazzatrason asmori oning.

Qelib anhori har sori ravona,
Azubatda bo‘lub taʼmi yagona.

Qachonkim no‘sh qilg‘ay ondin inson,
Berur lazzat nechunkim sharbati jon.

Havosi ruhafzo borcha elga,
Dilorou tanoso barcha elga.

Bo‘lub ko‘zlarga zohir sabzazori,
Yeturmak nur bo‘lg‘usi shiori.

Chun o‘lg‘ay qushlarig‘a zohir alhon,
Eshitkanlarga bergay tozadin jon.

Erur sahni chamanda havz paydo,
Sui sofilig‘ ichra kavsar oso.

Kelib bazmi basy fayzu safolig‘,
Qilib xosiyat ichra jonfizolig‘,

Mayi hayvon sui yanglig‘ guvoro,
Bo‘lub jonu ko‘ngulga rohat afzo.

Tamomi jomii zarrin munaqqash,
Bo‘lub shakl ichra dog‘i asru dilkash.

Hama soqiylari mahbubu gulchehr,
Jabinidin ayondur shafqatu mehr.

Karam qilsa qayu odamg‘a boda,
Bo‘lur tokim abad ayshi ziyoda.

Mug‘annisi gar og‘oz etsa nag‘mot,
Eshitganga berib bir o‘zga holot.

Zamirin qilg‘usidur shodu xandon,
G‘amu anduhini daf’ aylab ul on.

Bori mahvashlari husn ichra ahsan,
Vale bordur necha nozu ado fan.

Ayon bo‘lsa agar nozu adosi,
Bo‘lur ko‘rgan kishi oning fidosi.

Birovkim bo‘lsa ishqining duchori,
Falakka chiqqusi afg‘oni zori.

Agar oshiqqa vasli bo‘lsa hosil,
Nishoti jovidon topg‘usi komil.

Vale hajrig‘a oshiq yetsa nogoh,
Aning holig‘a behad oh ila voh.

Qusuri bordurur chun qasri jannat,
Hama qasri makoni ahli ishrat.

Kelib rifʼat aro gardung‘a hamsar,
Bo‘lub ko‘ngullari pur zebu zevar.

Bori devori manqushi muqarnas,
Sutunu sahni ayvoni muassas.

Ochilg‘an har tarafdin bobi oliy,
Emasdur fayzdin bir bobi holi.

G‘araz ushbu gulistoni diloro,
Ki bor shohu gado xaylig‘a maʼvo.

Misoli yo‘q safou nuzhat ichra.
Nishoti fayzu hazzi behjat ichra.

Vale afg‘onki, ermat jovidoniy,
Bo‘lur oxir hama ashyoi foniy.

Bori gulzorida bo‘yi baqo yo‘q,
Gulida hargiz alvoni vafo yo‘q.

Qayu gulshanki holo keldi zohir,
Xazon oshubini topg‘usi oxir.

Tarab jomidin aylab no‘sh boda,
Necha qilsang farax hosil ziyoda.

Va lekin oqibat maxmur bo‘lg‘ung,
Xumori dardidin ranjur bo‘lg‘ung.

Surudig‘a kelibdur navha mudg‘am,
Sururi zimnida anduhu motam.

Hanuz o‘lmay visoli yordin xash,
Tushub hijronig‘a bo‘lg‘ung mushavvash.

Birovkim qilsa qasri ichra maskan,
Makoni bo‘lg‘ay oxir tiyra madfan.

Kishi yo‘qdurki onda ko‘rmamish nish,
Zamiri bo‘lmag‘an anduh ila rish.

Arusi dahrkim bordur sitamgar,
Gadou shahg‘a zulmidur barobar.

Hamaga javr qilmoq odatidur,
Hamaga shomil oning mehnatidur.

Nekim Odam Atodin toki bu dam,
O‘tubdur dahr aro farzandi odam,

Bori ko‘rmushdurur oning jafosin,
Chekib har lahza ozoru anosin.

Alar yolg‘uz demaykim, o‘zga ko‘b shoh,
Qilib bu dahrni o‘zga maqargoh.

Tunu kun zohir aylab adl ila dod,
Jahonni qildilar adl ila obod .

Bo‘lub ishrat bila sarshori shodob,
Yig‘ib boricha imkon turluk asbob.

Nekim xohishlari erdi jahonda,
Bo‘lur erdi muyassar bir zamonda.

Vale so‘ngra ajal jomin qilib no‘sh,
Borisi bo‘ldilar marg ila madhush.

Alardin qolmadi osor juz ot,
Bularniig holig‘a hayhot, hayhot.

Qani ul sohibi ilmu amallar,
Ki aylab bahs ilm ichra jadallar.

Jahonda qo‘ydilar tasnifu osor,
Alardin qoldi ko‘b atvori guftor…

Qani onlarki erdilar suxandon,
Kalom izhor etib boricha imkon.

Qilib bisyor nazmu nasr taʼlif,
Kutib anvoni, asru etdi tasnif.

Ulumi sheʼrda mohir edilar,
G‘azal demakda bas shoir edilar.

Alarning so‘zlari erur ravonbaxsh,
Maʼno birla someʼlarg‘a jon baxsh.

Dedilar nuktlar borcha shakarrez,
Eshitgan kimsalarga behjat omez.

Vale qildi ajal borini abkam,
Sukut ila etib oxirda mudg‘am.

G‘araz har kimki bu olamg‘a keldi,
Anga gardun bu yanglig‘ javr qildi.

Taammul ayla, ey farzona farzand.
Jahondin bo‘lmog‘ing doim barumand.

Senga ro‘zi bo‘lub gar baxti davlat,
Nasibing bo‘lsa tun kun ayshu ishrat,

Bo‘lub umring zamoni tuli ayyom,
Nechukkim Nuh tobsang umrdin kom,

Jalolu johing Afriduncha bo‘lsa,
Zaru moling dog‘i Qoruncha bo‘lsa,

Qilib gardun sening komingg‘a davron,
Hama mushkullaringni qilsa oson,

Ne matlabg‘a tamizing bo‘lsa moyil,
Hamuldam qilsa ne tashvish hosil,

Etushmay xotiringg‘a zangi kulfat,
Husuling bo‘lsa ayshu komu rohat.

Vale bilginki chun paymona to‘ldi,
Bo‘lur sendin hama begona bo‘ldi.

Bular borin qo‘yub oxir ketarsan,
Bas oni orzu aylab netarsan…

Sanga ushbu sifat aylab nasihat,
Bu mavzuda keturgum bir hikoyat.

Hikoyat bar sabili tamsil

Eshitdim Xisravi Parvezi xudkom,
Ki erdi hukmroni davri ayyom.

Maqom aylab o‘ziga masnadi oj,
Qo‘yub boshi uza yuz faxr ila toj.

Tajammul birla ul kishvar xudovand,
Kiyib xilʼat zarandudu zar ogand.

Bor erdi toji vazni to‘rt yuzman,
Quyosh toji kabi masquli ravshan.

Yuqoridin osib ul toj dilovez,
Qo‘yub masnad oning ostida parvez.

Bu toj ostida shohi mehr siymo,
Anga yetkurdi farqi farqadonso.

Buzurg Ummid ila yonida Manzur,
Anga dediki: ey farxunda dastur.

Bu toj uzra ne yozg‘um, ey hunarvar,
Ki mendin so‘ngra bo‘lg‘ay yod ovar.

Qolib mendin bu toji zevar obod,
Uqub ul lahza qilg‘aylar meni yod.

Ki qilmay hech bir sohibqironi,
Bu yanglig‘ ishki, men qilmishmen oni.

Erurmen men sazovori sitoish,
Ki Qisro nasli mundoq qilmadi ish.

Menul Xisravki gar razm aylasam kom,
Ki bo‘yimdin kirar go‘r ichra Bahrom.

Urub maydonda tiyg‘i tez ro‘in,
Zabun etdim tuni Bahromi cho‘bin.

Chu gulgun barshi novard yurdim,
Dilovarlar boshin yerga tushurdim.

Mango maydonda chun novard bo‘ldi,
Nasibam ganji bodovar bo‘ldi.

Chu shirin dilbari g‘oratgahi xush,
Bajuz men kimga bo‘lmishtur hamog‘ush,

Buzurg Ummid anga dediki, ey shoh,
Oanga bordur salotin xoki dargoh.

Yaqin bilgim erur, ey mohi nokost,
Bu maʼnilarki dersan, barchasi rost.

Olursan shohlardin toj ila boj,
Bu so‘z zinhor qilg‘il zevori toj.

Ki ey ulkim shahi oliy guhar sen,
Ki mendin so‘ngra bo‘lg‘ung tojvor sen.

Bu toj ila sen o‘lma mastu mag‘rur,
Ki oxir bosh yalang joh qilg‘asen go‘r.

Chu man erdim seningdek komroni,
Ki hukumimda edi xalqi jahoni.

Olib men mulki olam qof to qof,
Ko‘tardim ko‘kka charxi naxvatu lof.

Parivashlar bo‘lub yoru qarinim.
Salotin erdilar dargah nishinim.

Qo‘yub bazm ichra boshim uzra afsar,
Buxuri manqal erdi udu anbar.

Berib komimg‘a lazzat laʼli shirin,
Mudom erdi tarab bog‘ida gulchin.

Asosi hashmatim garduncha erdi,
Manolu davlatim Qoruncha erdi.

Qo‘yub borin bugun ovora bo‘ldim,
Qaro yer ostida bechora bo‘ldim.

Qani ul sho‘xi shirini shakar lab,
Qani ul mahluqoi siym g‘abg‘ab.

Qani ul taxti zarrinu kayoni,
Qani ul shavkati sohibqironi.

Qani ayshu nashoti bazmi Jamshid,.
Qani johu jalolu izzu tamjid.

Qani ul dastgohi taxti afsar,
Qani ul xashmatu xuddomu chokar.

Nazargohimdin o‘lmish barcha g‘oyib
Anisim go‘r aro dardi masoyib.

Chekarman tiyra go‘r ichra taallum,
Rafiqim kecha-kunduz moru kajdum.

Tanim sarto qadam kirm ila mashhun,
May gulgun mangodur biym ila xun

Bo‘lub maskan manga tiyra mag‘oki,
Erur afsar manga bir to‘da xoki.

Ne qilg‘um ganji bodovardini yod,
Ki bodovarda ham bo‘lg‘usi barbod.

Gahi qabrim uza bir dam guzar qil,
Mening bu turfa holimg‘a nazar qil.

Taammul qil, ko‘rub holi nizorim,
Bo‘lur ravshan maoli koru borim

Chu mendin qoldi bu toji zarandud,
Sanga ham toji zardin bo‘lmag‘ay sud.

Dog‘i Buzurg Ummid ul holat ichra,
Til ochib asru pandu hikmat ichra,

Skandardin nihon qildi padidor,
Ki ul pand Arastug‘a qildi izhor.

Bu ham dunyo uchun bordur madumat,
Ki qilg‘um oni bu yerda hikoyat.

Hikoyat bar sabili tamsil

Eshitdim Xisravi oliy Skandar,
Arastug‘a bu so‘z qildi muqarrar.

Ki chun bu dahrdin qilg‘um azimat,
Adam dashtig‘a surgumdur janibat.

Quburiston sari boshqar yo‘limni.
Chiqorg‘il naʼshdin ul dam qo‘limni.

Ki bilg‘ay zumrai mag‘rur sarmast,
Ki borg‘um dahrdin bu dam tihi dast.

Olib mag‘rib bila mashriqni yaksar,
Borurman bu nafas betoji afsar.

Eshitgach yig‘labon bu so‘zni Parvez,
Dedi, yozg‘il bu so‘zni toj uza tez.

Yana Nosirga boqib shohi Vomiq,
Dedi, qay pand eshitmaklikka loyiq.

Taammul aylakim, ahli xilofat,
Ne yanglig‘ qildilar, pandu nasihat.

Bu foniy dayrkim dunyodur oti,
Aning yo‘qdur qaror ila saboti.

Maoli koridur andishai xom,
Erur pasmoadai har xosu har om.

Emasdur davlati iqboli jovid,
Ko‘rubdur necha Bahrom ila Jamshid.

Dayotin anglag‘il, ey mardi soiy,
G‘ururi jahl naxvatning matoniy.

Barobardur o‘lum shohu gadog‘a,
Tafovut yo‘q gadou podshog‘a.

Ko‘ribmusanki, o‘lgach shohu darvesh,
Olib bormishdururlar juz kafan pesh.

Birov topmishdurur umri abadni,
Ki ul oromgoh etmay lahadni.

Borursen, qolg‘usi farzandi amloku
Maqom etgungdurur oxir tahi xok.

Ulumni yod etu fikri safar qil,
G‘ururi kibru naxvatdin hazar qil,

Qilurdin xobi g‘aflat munfarid bo‘l,
Ketar vaqtingni chog‘lab mustaid bo‘l»,

Shahi Vomiq chu pandin qildi ntmom,
Olib shahzoda Nosir panddin kom,

Ota birla o‘g‘il ul ikki mumtoz,
Bu asnoda qilib ko‘p girya og‘oz.

Dedi, key mushfiqim farzona farzand,
Sanga har neki dedim bu sifat pand,

Oni bir lahza ham qilma faromush,
Ki ersang olam ichra sohibi hush.

Bas ul pandiki, bo‘lmish erdi zohir,
Kitobat aylabon shahzoda Nosir.

Qilib jon bo‘ynig‘a taʼvid oni,
O‘qub har lahza paydou nihoni,

Amal mazmunig‘a qildi hamisha,
Ki to bo‘ldi jahonda nek pesha.

Karam qil, soqiyo, tutg‘il manga may,
Ki qilg‘umdur fano yo‘lin bu dam tay.

Fano yo‘lig‘a mastona etib azm,
Adam mayxonasida tarh etar bazm.$kitap$, 2489) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('uch-doston', 'uz', 2, $kitap$Qissai Sayfulmuluk (Majlisiy)$kitap$, $kitap$DEBOCHA

Kishiga ishq agar hamroh bo‘lsa
Gadodur ul agarchi shoh bo‘lsa

Ki bo‘lmas ishqqa ham kufru iymon
Na sabr anda na kofir na musulmon.

Suyuk suygan ko‘ngilni uzsa bo‘lmas
Oning to ko‘rmaguncha tuzsa bo‘lmas.

Vale oshiq kerakim bo‘lsa sodiq
Shaxanshohdek muhabbat birla oshiq.

Firoq og‘ushi anga shahdu sharbat
G‘ami qayg‘u anga aysh ila ishrat.

Erur chun ishq dunyoi muazzam
Kira olmas anga har qaysi odam.

Muhabbat sharbatin ichgan unutmas
Anga har kim nasihat qilsa tutmas.

Muhabbat bahri oshiqlar yeridur
Anga kirgan daxi erning eridur.

Shoirning so‘zga kirgoni.

Necha kunlar parishon erdi holim
Yo‘q erdi hech kimla qilu qolim,

Musofir erdimu dilgiru purg‘ash,
Musohiblar firoqida mushavvash.

Yo‘q erdi hamnishinim g‘ayri ohim.
Xudo bo‘lub edi dildoru shohim.

Xayolida aning shomu sahargoh,
Yurakdin qon ichib, yuz nolayu oh.

Firoqida ko‘zum yoshi qurumay
Yurur erdim kecha-kunduz uyumay.

Tushumda kavkabi toli’ tului,
Bo‘lub paydo manga bo‘ldi rujui,

Jahon bo‘ldi manga misli chirog‘dek,
Qorong‘u kecha bo‘ldi ham chirog‘dek.

Saodatg‘a chu mujda berdi folim,
Yana behbudlig‘a yuzlandi holim.

Uchub ketkan charog‘im g‘ayra yondi,
Ko‘ngul g‘aflatda erdi ham o‘yondi,

Ki nogoh bir kuni jonon yo‘luqti,
Bu miskin bandaga sulton yo‘luqti,

Ko‘rushti jon kelib bu jism birla,
Ki so‘rdi bandani bu ism birla.

Dedikim: «Majlisiy, holing nechukdur?
Firoq o‘tida ahvoling nechukdur?»

Yigitlik vaqti erdi so‘z manda,
Bor erdi bir «Gulu Navro‘z» manda.

Qilib qullug‘ tavozu’ yor sori,
Boqib turur edim dildor sori.

Tuta berdim ochib ko‘rdi ani yor,
O‘qudiyu ochildi bog‘u gulzor.

Chu ko‘rdi nazm poki turki til ul,
Mani devonag‘a ko‘rsatdi bu yo‘l.

Solib boshimg‘a yuz turluk bu savdo,
Tushub ko‘nglumga ming turluk bu g‘avg‘o.

Chiqardi qo‘ynidin bir dostone,
Ne doston bo‘lg‘ay ul bir bo‘stone.

Ichinda ming tuman gullar ochilgon,
Latofat bahridin gullar sochilg‘on.

G‘aroyiblar aning ichinda bisyor,
Eshitsangiz ajoyib so‘zlari bor.

Vale ul forsiyu nasr erdi,
Taqi bu dahrda ham qasr erdi.

Dedikim:—«Majlisiy, bekor turma,
Ki men shoirdu(r)man deb lof urma.

Agar bordur hunar ilgingda ko‘rsat,
Ki bu daftarni turki tilga tuzat»,

Buyurdikim «Gulu Navro‘z» nazmin
Anga mezon qilibon nazm qilg‘in.

Chu yorlig‘ ettiyu turdiyu ketti,
Ko‘ngulning bahrig‘a kirdiyu botti.

Tilab himmat muhabbat haydaridin,
Chu oldim pardani tabʼim ruhidin.

Bu so‘zning hurmatin barjoy qildim
Yuragim shavq tig‘i birla tildim.

Bag‘ir qonini ham yerga tomuzub,
Qalam chashmasidin suvlar oquzub,

Qurug‘ yerda guliston sabz qildim,
Ki oshiqlarg‘a bo‘ston sabz qildim,

Chu himmat birla yorim yor bo‘ldi,
Xayol etganlarim gulzor bo‘ldi.

Musohiblar ko‘rubon yod kilg‘ay,
Buzuq yerlarni ham obod qilg‘ay.

Ketur, soqiy, piyola, no‘sh etoli,
Taqi qaynar qozondek jo‘sh etoli.

Eshiting o‘quyun bir yaxshi qissa,
Ajoyib qisai pur dardu g‘ussa.

Asl dostonga qaytish.

Rivoyat qildi rovi asli so‘zni,
Ko‘rub Sulton Mahmud noxush o‘zni.

Necha kunlar ajoyib tiyra bo‘ldi,
Uzori oftobi xira bo‘ldi.

Bor erdi oldida ikki vaziri,
Latofat birla yo‘q erdi naziri.

Dedi Sulton: «Ajab oshuftadurman,
Bila olmon nega oluftadurman.

Magarkim g‘ussadin savdoyi bo‘ldum,
Bu savdo birla ham shaydoyi bo‘ldum.

Qiling bir qissa paydo ovunoyin
Uqub andin zamone sevunoyin,

Ki man zshitmagan bo‘lg‘ayman oni,
Yana ham ko‘rmagan bo‘lg‘ayman oni.

Chu qildilar anga yuz qissa paydo,
Qabul qilmodi birin shohi shaydo.

Vazirlarni tutub zindonga soldi,
G‘azab qildiyu havli jonga soldi.

Alarg‘a bo‘ldi zindon baytul-ihzon,
Necha kunlar yurakdin oquzub qon.

Chu paydo qildilar ushbu hikoyat,
Qabul qilg‘aymu deb qo‘rqub bag‘oyat.

Dedilar: «Bizni zindondin chiqarg‘il,
Falon iqlimga bizni yuborg‘il,

Rivoyat qildi munda bizga bir yor,
Ki har tansuq hikoyat anda bisyor».

Bu so‘z birla alarni shoh chiqordi,
Beribon hadʼyalar anda yubordi.

Borib anda, bitib ushbu hikoyat,
Qilur ishqu muhabbatdin rivoyat.

Keturdilar ani sulton qoshig‘a,
Latofatlik hikoyat xon qoshig‘a.

Uqub ko‘rdiyu sulton shod bo‘ldi,
Vazirlar ham taqi ozod bo‘ldi;

Chu berdi ham yana bisyor neʼmat,
Kilur sulton bu doston birla ishrat.

Qilib har biriga inʼom yuz o‘n,
Yana berdi alarg‘a ot ham to‘n.

Vale ul nusxa erdi forsi nasr,
Erurs oda hikoyat so‘zi ham qasr.

Qilibdur Majlisiy bu so‘zni pardoz,
Uqusangiz qilur jon qushi parvoz.

Og‘oz kardani hikoyat

Kel, ey soqiyki, o‘ltursun piyola,
Eshitgil qissai bu so‘zu nola.

Kel, ey shahbozn jon, parvoz kilg‘il,
Ki maʼnilik qanoting boz qilg‘il.

Ko‘ngul maydoniga javlon solg‘il,
Taqi bir bulbuli xushxon solg‘il.

Ko‘rung bulbul nechuk faryod qildi,
Qafasda ham nafas bunyod qildi.

Dedi ul bulbuli ustod axbor
Sulaymondin turur, tansuq bu guftor.

Kirib oldimg‘a arbobn rivoyat
Bayon qildiyu nazm etdi hikoyat.

Shoh Osimiyning taʼrifi

Bor erdi Misr elinda podshohi,
Eti iqlim uza oning sipohi.

Aning hukminda erdi to‘rt yuz shahr,
Aning adli edi mashhur dar dahr.

Otog‘on oti Osim ibni Safvon
Ul erdi yetti iqlim uzra sulton.

Berib erdi xudo jumla murodin
Eyib erdi jahong‘a adlu-dodin.

Ul erdi podshohi jumla nqlim,
Yo‘q erdi hech yonidin xavf ham biym.

Vale bo‘lmas edi farzand onda,
Base armonda erdi bu jahonda.

Bo‘lub umri ani to‘rt yuz yetmish,
Bu fursatda xayoliga bu yetmish:

Ki menda bir o‘g‘ul yo‘q yodgori,
Ne bo‘lg‘ay taxtu baxtim korbori?

Chu bu andishadin diltang bo‘ldi,
Tafakkur birla aqli tang bo‘ldi.

Qilib baytulhazan maʼvo o‘ziga,
Ko‘runmas ul ulug‘ beklar ko‘ziga.

Ki chiqmas bo‘ldi ul devon qoshig‘a,
Kira bilmas aning beklar qoshig‘a.

Tilak birla tilak ustinda sodiq,
Tilaki bir o‘g‘ulu ko‘nglinda xoliq,

Bu holat birla yig‘lab qirq kun shoh,
Kecha-kunduz duo birla chekib oh.

Beklar ittifoq qilishib shohga kengash bergonlari

Kengashti bir kuni beklar tamomi,
Yig‘ildilar kengashga xosu omi.

Necha ichkilari kirdi qoshig‘a,
Qilib qullug‘ tavozu’ hazratig‘a,

Chu ko‘rdilar ajab hol birla shahni.
Chekibon jon birla ohu-vahni.

Bo‘lubon gul yuzi chun kahrabodek,
Sochi tushub yuziga chun gadodek.

Qilib bag‘ryani g‘am tig‘i jarohat,
Ko‘torib ko‘nglidin ayshu farog‘at.

Ko‘rubon barcha beklar qoldi hayron.
Yuraklari bu g‘amdin bo‘ldi biryon.

Barisi yig‘lashib xon xazratig‘a.
Bari yuz qo‘ydilar sulton qatig‘a.

Dedilar: podshoho, hol nedur?
Eshitolik, desang ahvol nedur?

Agar sen chiqmasang, bil, fitna ortar,
Chiqar bir ajdaho olamni tortar.

Sening chiqmag‘oningdin qissa budur,
Ki nogoh tushmagay olamga bir sho‘r.

Shahanshoh qildi holini mukarrar,
Vazirlar bildilar so‘zni muqarrar.

Dedilar sen chiqib taxtingda o‘ltur,
Yig‘ib kulli munajjimlarni keltur.

Berarmu, yo‘q sanga o‘g‘ul xudovand,
O‘zungni qilmag‘il behuda darband.

Eshitti shoh maqbul ushbu so‘zni.
Chiqib taxt ustida ko‘rsatdi o‘zni.

Tayonib taxt uza o‘lturdi ul shoh,
Yig‘ildilar munajjimlgr bahargoh.

Qilib har qaysi o‘z ilmini takror,
Tafahhus qildilar chun sirrul-asror.

Bo‘lubon muttafiq barcha bir o‘zga,
Qo‘yubon barcha ahkomin bu so‘zga.

Yaman sultonining qizini bu shoh,
Agar olsa berar farzand olloh.

Eshitib shoh bu so‘zni shod bo‘ldi,
Ki bu andishadin ozod bo‘ldi…

Shoh Osimining farzandi bo‘lg‘oni

Saodat birla vaqgi saʼd bo‘ldi,
Ham ul soat vujudi haml bo‘ldi.

Tushub davlat saroyig‘a chu sulton,
Ulug‘ to‘y etti neʼmatlar farovon.

Ado qildi chu shah to‘y mahfilini
Ki voqif etti shoh o‘z mgjlisini,

Orig‘ neʼmatlaru shirau sharbat,
Qilurlar parvarish bonozu neʼmat.

Bo‘lub erdi ajoyib shohzoda,
Ani ko‘rsa bo‘lur shahlar piyoda.

Ko‘rub Osim shukur qildi o‘g‘ong‘a.
Xazina eshig‘in ochti tumang‘a.

Qo‘yub Sayfulmuluk otini oning,
Ko‘rub yaxshi bilib zotini oning.

Shoh Osimiyning vaziri bor erdi, oti Hamid erdi. Bir o‘g‘li bo‘ldi, otini Soid qo‘ydi va ani ko‘kaldosh qildilar

Bor erdi shoh Osimiyning vaziri,
Oti erdi Hamidi yo‘q naziri.

Hamidning ham taqi bir o‘g‘li bo‘ldi,
Aning husni taqi olamg‘a to‘ldi.

Otadilar aning otini Soid
Ki yo‘qtur Misr ichinda ulcha shohid.

Malikzodaga qildilar ko‘kaldosh,
Enagalarga aning onasi bosh.

Ikisini qilurlar parvarish ham,
Ki yo‘qtur mundin o‘zga yaxshi ish ham.

Ulug‘ bo‘lub, o‘qub ilmu hunarlar,
Solib kulliy hunarlarg‘a nazarlar.

Hamisha xurramu xushholu dilshod,
Yururlar chun niholi sarv ozod.

Yurur shahzoda o‘yun birla mashg‘ul,
Havas qildi atosi fikri maʼqul,

Qilayin chorbog‘i nav niholi
Ki teng yetgay muning birla kamoli.

Shoh Osim o‘g‘lig‘a chorbog‘ qildurg‘oni

Chu bunyod etti Osim bog‘i maydon
Ki Sayfulmuluk qilg‘ay onda javlon.

Ki bunyod ettilar joyi ajoyib,
Solib tarrohlar tarhi g‘aroyib.

Qilib angiz ham bir ko‘shk oliy,
Ki andin bo‘lmag‘ay ham aysh xoli.

Latofat birla chun bog‘i bihishtdur
Degaysen tuprog‘i anbar sirishtdur.

Ajoyib chorbog‘i xo‘b dilkash,
Daru devori xo‘b zebou zarkash.

Agar bo‘lsa kishining ko‘ngli noxush,
Anga kirsa bo‘lur filhol dilxush.

Magarkim ul erur chun bog‘i jannat,
Base xush bo‘y ediyu jong‘a rohat.

Tamom bo‘ldi bu maydon tozau tar,
Aning har mevasi monandi shakkar.

Bo‘lub nozuk hayvonlar xiromon.
O‘sub shahbargiyu nasrinu rayhon.

Osilib yuz tuman gullar nchinda,
Kilurlar nola bulbullar ichinda.

Suzuk suvlar oqib har sori sharshar,
To‘lubon havzlar monandi kavsar.

To‘lub maydon chu qushlar g‘ulg‘ulidin,
Xabar berur Iramning bulbulidin.

Sayfulmulukka solg‘on ko‘shkning vasfi bayoni

Eshitgil ko‘shkning avsofini ham,
Ki ey shoir qil oning lofini ham,

Bo‘lub tayyor ham bir ko‘shk oliy,
Ichinda bo‘lmag‘ay ham aysh xoli.

Ajab ko‘shki latifu xo‘b ajoyib,
Base ustodlar solg‘on g‘aroyib.

Qilibon xishti rangin zaʼfaroni,
Aning balchig‘idur, zaʼfar samoni.

Necha turluk latofatlar desang bor,
Malohat birla suratlar desang bor.

Ajoyib ham g‘aroyib ko‘p munaqqash,
Necha boqsang boqarsan xo‘b dilkash.

Ajab qasri balandu sof oltun.
Murassa’ laʼl, marjon, durri maknun;

Chu yoqutu aqiqu xisht parchin.
Bular birla imorat bo‘ldi rangin.

Ki parchin xishtdur chun nuqrai xom,
Qilib muncha takalluf birla itmom,

Ki qilg‘ay shohzoda anda ishrat:
Pari ruxsorlar birla maishat.

Shoh Osim o‘g‘lini chorlab, to‘n, yuzuk bergoni.

Falak nogah bir ish angiz qildi
Ki Osim mehrini ham tez qildi.

Falakni ko‘r alarg‘a ne solodur,
Ki yolg‘uz o‘zicha elga balodur.

Muningdek aysh etib yururda nogoh,
Ki chorladi ani nogah shahanshoh.

Atosig‘a g‘araz o‘g‘lini ko‘rgay,
Sevib anga yuzuk ham to‘nni bergay.

Tiladi o‘g‘lini kelsun ko‘ray deb,
Niholi sarvg‘a ziynat beray deb.

Eshitgach shohning so‘zin malikzod,
Ravon bo‘ldi turub chun sarvi ozod.

Pari yanglig‘ topuqchilar qatinda,
Tavozu’ qildilar shoh qopuqinda

Tilab edi o‘z o‘g‘lini qotig‘a,
Yaqindurkim ani suqsa joniga.

Kelib o‘lturdi Soid o‘trusinda,
Hamisha nozir erdi didasinda.

Alarni ko‘rdi shoh, xursand bo‘ldi
Dilu joni muhabbat birla to‘ldi.

Buyurdi xaznachig‘a xaznani och,
Falon sanduqni keltur, qulfini och.

Keturdilar anga oltun sanduq,
Ki bir to‘nu yuzuk, o‘zga nima yo‘q.

Chu to‘n birla yuzuk o‘g‘lig‘a berdi,
Kishi bilmas bu to‘nda ne bor erdi.

Miroxurg‘a buyurdikim falon ot,
Ne otdurkim degaysan bir parizot.

Keturdi otniyu Soidg‘a berdi,
Ki Soidni o‘g‘uldek sevar erdi.

Turub shahzoda ham Soid aviljab,
Tavozu’ qildilar xon ko‘nglin ovlab

Ijozat bo‘ldi, turdi shohzoda,
Parilar bo‘ldi oldinda piyoda.

Chu shoh inʼom qildi sevariga,
Vale o‘t soldi oning ko‘ylariga.

Etib inʼom agarchi qildi xurram,
Ne bilsun anda ermish yuz tuman g‘am.

Sayfulmuluk ul to‘nda bir surat ko‘rub, oshiq bo‘lg‘oni

Ajab qissa rivoyat qildi rovi,
Xabar bo‘ldi jahonga to‘ldi jovi.

Atosining qoshidin chiqti shahzod,
Xiromon tebradi chun sarvi ozod.

Kelib tushti o‘zining manziliga,
Qo‘shuldi ul parilar mahfiliga.

Yoqib mashʼal chu suratxonalarg‘a
Muhandislar kirib afsonalarg‘a.

Tamomi hujralarda sham’ ravshan,
Qilib ul ko‘shkni monandi gulshan.

Ichar boda har uydin uyga yurub,
Yurur farroshlar yo‘lin supurub.

Sevinib ushbu kecha ichtilar may,
Yiqildi har kishi o‘zini bilmay.

Vale shahzodaning ko‘nglida erdi,
Ochib ko‘rgay bu to‘nda ne bor erdi,

Eshib bo‘qchani, to‘nni oldi ko‘rdi,
Ki bir surat ko‘rubon oh urdi,

Tura keldi yana bir uyga bordi,
Yana ko‘rgach o‘zidin o‘zga bordi.

Tafarrujlar qilur ul to‘ng‘a bisyor,
Necha boqqon sari bo‘ldi giriftor.

Ne to‘ndur ulki jonining balosi,
Bo‘lub ko‘ngli bu to‘nning mubtalosi.

Bor erdi to‘nda bir surat munaqqash,
Bo‘yi boshdin ayog‘ raʼnou dilkash.

Yuziga boqsa ul go‘yo kuladur,
Ani ko‘rgan sayi joni kuyadur,

Erur rangi ruxi gulbargi tardek,
Labi laʼli aning shirin shakardek,

Degaysan og‘zidur chun g‘unchayi gul,
Yuzida to‘lg‘onib ul zulf sunbul.

Qoshi yodek qurlub o‘q otarg‘a,
Ani ko‘rganda sabri yo‘q etarg‘a.

Xadang kirpiklari monandi nishtar;
Magar suv berdi ustodi chu xanjar.

Bo‘yi gulning niholidek egilur,
Bo‘lub halqa sochi go‘yo chigilur.

Niholi sarvdekdur qaddi mavzun,
Labi laʼlu tishi chun durri maknun

Ko‘ziga boqsangiz — ko‘zi suzulur,
Bo‘yi nozik, magar beli uzulur.

Ko‘rub shahzoda mundog‘ surati xo‘b,
Yuziga yuz qo‘yar og‘zini o‘pub.

Na suratkim baloyi jon ekandur,
Baloyi jon, vale jonon ekandur.

Eqildi ishq o‘ti joniga shahning,
Qadaldi mehr o‘qi bag‘rig‘a shahning…

Sayfulmtslik yig‘lab, otasidin ijozat tilagoni

Dedi shahzoda yig‘lab: «Ey jahondor,
Mening uchun base bo‘ldung dilafgor,

Oyog‘ing to‘zi ko‘zum to‘tiyosi,
Unutilmas bu surat mojarosi,

Uyatni o‘rtada ishq o‘ti, ey shoh,
Uchurdi nomusim shamʼini bu oh.

Agar shamsu qamarni arz qilsang,
Borib huri bihisht olib ketursang.

Menga ondin o‘kun jonon kerakmas,
Menga onsiz bu tanda jon kerakmas.

Ijozat bersangiz o‘zum tiloyin,
Yurub, istab, oni o‘zum bo‘loyin».

Onosi oh urub, chiqti qoshidin,
Yaqosin suv qilib ko‘zin yoshidin.

Bo‘lub Sanfulmulukka g‘am musohib,
Qadim ichkilariii qildi g‘oyib.

Bo‘lub shahzoda bu surat gadosi,
Bo‘lub bo‘ston saro motam sarosi.

Atosi chiqdi, o‘g‘li qoldi yolg‘uz,
Ul angiz etti bir afg‘oni dilso‘z.

Sog‘inib hardam ul suratni shahzod,
Chiqardi jonidin yuz ohu faryod.

Xamin aytur seni qaydin tiloyin,
Eram bog‘i nishonin ne biloyin.

So‘rog‘ingni seni kimdin so‘royin,
Jamolingni sening qaydin ko‘royin.

Ne qilay, kimga aytay holu, dardim.
Senga tegura olmon ro‘yi zardim.

Kim eltur bu xabar bog‘i Eramg‘a
Kim aytur hol dardim ul sanamg‘a…

Yurak qonim sharobim, hamdamim oh,
Bag‘ir bo‘ldi kabobim, mashʼalim moh.

Sening ishqing o‘tida may urar jo‘sh,
Bo‘lur sarvi sihi fikringda behush.

Surohi hasratingda qon yig‘lar,
Kuyar shamʼi taqi hayron yig‘lar.

Mening oldimda chang bo‘ldi duto ham,
Qilur nolish mening holima yeb g‘am.

Fig‘on aylab rubobi yod qilur,
Urar ko‘ksigayu faryod qilur.

Uzotub bo‘ynini bechora tanbur,
Mening holimga yig‘lar nolishin ko‘r.

Kuyar ohpmg‘a udu ham musiqor,
Bo‘lub dardimg‘a qonun ko‘ksun yirtor

Tamomi sozlar bo‘lub havodor,
Bari yuzum ko‘rub holimg‘a yig‘lar…

Bo‘lub shahzodaning rangi xazondek,
Aqiqiy lablari chun zaʼfarondek.

Ketib aqlu qaroru sabr ondin,
Kechib bu taxtu baxtu bu jahondin.

Base ojiz bo‘lub oning atosi,
To‘kar, ko‘zdin yurak qonin anosi.

Kecha-kunduz bu g‘am birla giriftor,
Aning holig‘a ahli Misr yig‘lor,

Anga har kim nasihat qilsa tutmas,
Qatig‘dur ishq, o‘gut metindin o‘tmas.

Kishiga ishq agar hamroh bo‘lsa,
Gadodur ul agarchi shoh bo‘lsa,

Ki bo‘lmas ishqda ham kufr-imon,
Ne sabr anda, ne kofir, ne musulmon

Ko‘ngulga ishq agar kim zo‘r qilur,
Bas oqil ko‘zini ko‘r qilur.

Vale oshiq kerakkim bo‘lsa sodiq,
Shahanshohdek muhabbat birla oshiq.

Firoq og‘usi anga shaxdu sharbat.
G‘amu qayg‘usi anga ayshu ishrat.

Erur chun ishq daryoyi muazzam,
Kira olmas anga har qaysi odam.

Muhabbat bahri oshiqlar yeridur,
Anga kirgan taqi eriiig eridur.

Muhabbat sharbatin ichkan unutmas,
Anga har kim nasihat qilsa tutmas.

Kerak oshiq chiroyi zaʼfarondek,
Nigori fikrida bargi xazondek.

Shoh Osim beklari birla kengashib, o‘g‘lig‘a safar qilg‘oni

Chu ko‘rdi shoh o‘g‘lining mizojin,
Nasihat birla topmaydur ilojin.

Yuboray desa ko‘ngul uza bilmas,
Yuborsa o‘tig‘a ham tuza bilmas.

Ul oxir bog‘ladi bag‘rig‘a bir tosh.
Suzuk nargislariga to‘ldurub yosh.

Kengashdi beklari birla o‘turub,
Dedi betaar dalillar ham keturub,

Ki: «Shohi sen taqi mardona bo‘lg‘il,
Yuroking berkitib shohona bo‘lg‘il.

Muningdeklar jahonda erka tushar,
Eson bo‘lsa er o‘g‘lig‘a ne tgushar.

Ki barcha qo‘ydilar so‘zni bu yerga,
Ki mundoqlar tushar har qayda erga.

Qolin cherik taqi bermoq keraksiz,
Talab yo‘lig‘a yubor-moq keraksiz.

Safarning mehnati ham pand bo‘lur,
Agarchi topmasa xursand bo‘lur»,

Chu Osim ko‘rdi hech tadbir yo‘qtur,
Yubormoqdin o‘kun dastgir yo‘qtur.

Dedi sulton: «Qiling daryo yarog‘in,
Kerakkim suvda ham so‘rg‘ay so‘rog‘in».

Buyurdi to‘rt yuz kema chopinglar,
Ki har kemada yuz hujra yopinglar.

Keturdilar kema chopquchilarni,
Kemada hujralar yopquchilarni.

Hama ishni qilibon el farovon,
Ki yuz ming xalq tortib anda ko‘p jon.

Mukammal bo‘ldi kulli kema, hujra,
Ki berdilar kemachilarga ujra.

Yig‘ib kelturdilar daryo labina,
Muhit otlig‘ chu nopaydo olina.

Sayfulmuluk kema xalqi birla Chin viloyatig‘a yetishkoni

Ayo rovi, kel emdi, qil rivoyat,
Ne surat birla ul qildi hikoyat.

Dedi roviki andin tebradilar,
Kecha-kunduz kemalar tinmadilar.

Vale ishratlarining hech soni yo‘q,
Ki bu qaynar tengizdin hech g‘ami yo‘q.

Ki yuz ming jo‘sh urub bu bahr qaynar,
Malikzoda baliq ovini ovlar.

Kecha-kunduz icharlar lolagun may,
Kecha-kunduz nechuk o‘tkanni bilmay.

Kemadin kemaga yurub icharlar,
Gazakka baliq etidin osharlar.

Surub mallohlar kishtini turmay,
Kecha-kunduz yururlar hech uyumay…

Dedilar:—«Chinda xo‘b naqqoshlar bor,
Jahongashta hikoyat foshlar bor,

Eshitgan bo‘lg‘ay ul savdogar ahli,
Taqi ul suratin suratgar ahli»,

Bu so‘z birla Xitoyga qo‘ydilar yuz,
Xudo qildi inoyat yelini tuz.

Besh-olti oy o‘tub yettilar onda,
Ki hech tashvish ko‘rmay bu jahonda,

Yaqog‘a torttilar kulli kemani,
Chiqardilar suvdin bori nimani.

Muazzam chatr tikdi, yana xirgoh,
Chiqibon taxt uza, o‘lturdi ul shoh.

Xaloyiq tikdi chodir necha alvon,
yiroqdin ko‘rdi bu cherikni didbon.

Oshuqub yetti ul Fag‘furi Chinga,
Dedikim, «Yog‘i kirdi mulkingizga».

Bu so‘zdin shohi Chin bo‘ldi pur osho‘b,
Basi tushdi, xaloyiqqa taloto‘p.

Qilibon qalʼalarni rust mazbut,
Yasadi elchilar yuborgali zud…

Fag‘furi Chin shahrin tuzub, Sayfulmulukni mehmon qilg‘oni

Qilib Fag‘furi Chin majlis yarog‘in,
Yasatti shahrini ham ko‘shku bog‘in.

Chiqib keldi, o‘zi qildi ko‘runush,
Ani chorlab dedi: «Taxtim uza tush»,

Malikzoda qabul qildi bu so‘zni,
Yasadi jo‘ralarni ham chu o‘zni.

Asosi saltanat ko‘rguzdi sulton,
Otoliqlar bila ham bo‘ldi mehmon.

Berib suhbat bularg‘a shoh Fag‘fur,
Kelib bir hafta Chin mulkini maʼmur.

Qilib shahzoda ham sirrini izhor,
So‘rub kulli xaloyiqdin bu axbor,

Ki hech kim bilmadi bu so‘zning asling.
Dedilar kim bilur Shahbol naslin?

Vale bir pir bu shahning hazratina,
Dedi shahri erur otn Fatina.

Eshitibmanki xo‘b naqqoshlar bor,
Jahongashta hdkoyat foshlar bor.

Dedi shahzodakim necha yiroqdur?
Uluklar derki bir yillik yiroqdur.

Agar tuz- yel turub, malloh sursa,
Etar bir yidg‘a tuzluk yel bo‘lsa„,

Shahzoda Fatina shahriga yuzlanib, kemalari g‘arq bo‘lg‘oni

Kel, ey rovi, rivoyat qil bu qissa,
Nechuk tushti malikzodag‘a g‘ussa?

Dedi roviki ish bisyor bo‘ldi,
Basi mehnat bila afgor bo‘ldi.

Malikzoda qilibon kuch yarog‘in.
Fatina shahrina solg‘ay so‘rog‘in.

Kelib shahzodaknm kemaga tushdi,
Tamom asbobpii soldi bakishti.

Tamomi xalq kirdi kishtnlarga,
Bo‘lub tayyor beklar tuzdi charga.

Alar so‘ngicha mallohlar tushdi,
Surub kemani ilgari yurushti.

Chu qildilar kecha-kunduz farog‘at,
Ko‘ngul zavqi bila hech yo‘qtur ofat.

Malikzoda xayoli birla xurram,
Erur xandopu, yo‘q ko‘nglinda hech g‘am:

Bu ishrat birla olti op bordi,
Qorovullar hamisha yo‘l boqa,

Hasad eltib falak bu davlatig‘a,
Yomonliq birla mindi o‘z otig‘a.

Sekin tengiz buzuqliq qildi angez,
Beliga bog‘ladi shamshiri hunrez.

Hasad qilib taqi to‘fon qo‘pordi,
Ki hardam bir taraqqosin qo‘pordi.

Qilur hardam bir o‘zga sharfa angiz,
Bo‘lur har sharfada ming zahri hunrez.

Bulut gukrab yig‘ar to‘fon qilurg‘a,
Tengiz qaynab, toshar ul qon qilurg‘a.

Qorong‘u yel qo‘pub, dunyo bo‘lub chor.
Bo‘lub daryo yuzinda nola bisyor.

Bo‘lub kunduz kuni yaldo tunidek,
Na qattiq kun, qiyomatning kunidek.

Yana boqsang ko‘zinga el ko‘runmas,
Ilik solsang suvdin o‘zga urunmas.

Tubindin chayqalur pur sho‘r daryo,
Kemalarning qilur qaddini bir yo.

Kemalar bir-biriga bosh urarlar,
Quni cho‘kub, ular suvg‘ to‘larlar.

Qadog‘lari sinibon bo‘ldi pora,
Ki hech kim topmadi qochmoqqa chora,

Urunub bir-birisiga o‘tarlar,
Sinib-sinib suv tubig‘a botarlar.

Dedi rovi o‘shul to‘rt yuz kema,
Ushunda g‘arq bo‘ldi kulli nima.

Chu bo‘ldilar fano daryo tubunda,
Ko‘runmas hech nima daryo yuzunda,

Edi pokiza ul daryoyi xunxor,
Ki qolmadi alardin zarra osor…

Kemalar va kulli cheriki va asboblari g‘arq bo‘lgoni, shahzoda bir taxta birla girdobg‘a kirg‘oni

Vale shahzodani ul sun soni’,
Balodni saqladiyu qildi moni’,

Tengiz kim bir zamon pur jo‘sh erdi,
Aning havlinda shoh behush erdi.

Yo‘q erdi ul zamon oldida Soid,
Yonidin bo‘ldi g‘oyib shamʼi shohid.

Falakning gardishi qildi ishini,
Chu ko‘rmay bordi alar bir-birini.

Kishi bilmas kema qayda borodur,
Xudo mundoq balolarni solodur.

Chu shahzoda o‘ziga keldi nogoh,
Tafarruj qildi daryoga yuzin shoh,

Na el boru na kema bor, na Soid,
Na beklar bor, na sipohu na Obid…

Shahzoda girdobdin xalos bo‘lub, o‘n ikki jo‘ra birlan zangilarga tushgoni

Kel, ey rovi, hikoyat qil bu daston,
Parixonamidur yoxud deviston.

Dedi rovi qiloyin bir hikoyat,
Quloq solib eshitgil to nihoyat.

Borur erdi malikzoda yo‘lig‘a,
Qarar erdi taqi o‘ngu so‘lig‘a.

Ko‘rarkim bir kema to‘g‘ri kelodur,
Vale bilmasdurlar o‘g‘ri kelodur.

Bular aytur bizing eldin bo‘lg‘ay,
Va yo savdogar ahlidin bo‘lg‘ay.

Bular bu fikr birla shodu maʼmur,
Ki ish tushkan emaslar mast mag‘rur,

Yaqin keldilar ersa ko‘rdilar pok,
Yomon didorliq zangiyi bebok.

Dedi roviki yetmish tan edilar,
Ki odam yeb hamon to‘ymay edilar.

Chu ko‘rdilar bulardek nuqli maqbul,
Ki bo‘ldilar bular tutmoqqa mashg‘ul,

Bular ham belni bog‘ladi urushg‘a,
Yarog‘lanib bari o‘tru turushg‘a.

Urush bo‘ldi basi ko‘p to‘ktilar qon.
Ilik tebratkucha xud chektilar jon.

Bari zangi tufang andoz edilar,
Urush bobida otashboz edilar.

Ki otdi zangilar chun zarb zangin,
Qizil qon birla daryo bo‘ldi rangin,

Ki daryo bo‘ldi chun tutoshqon o‘tdek,
Tutun birla havo bo‘ldi bulutdek.

Ki bu bechoralar kuydilar aksar,
Kuyub kema bilan bo‘ldilar axgar.

Tutub shahni o‘n ikki jo‘ra birlan,
Olib durni bu jam’ mahpora birlan,

Ilik, oyoqlarini bog‘ladilar,
Alarni g‘am o‘tig‘a dog‘ladilar.

Olib tebradilar bog‘lab va chulg‘ab,
Tamom aʼzolarini qonga bulg‘ab,

Bor erdi bir jazira haq yaratgan,
Aning ichinda zangilar turatgan.

Bor erdi chun bularning podshohi,
G‘aroyib ko‘p edi zangi sipohi.

Bularni elttilar, chektilar anda,
Ko‘ngulga margni ektilar anda.

Kulubon qah-qah ul zangiyi xunxor,
Shukunmay odamidin Odamixor.

Buyurdikim uchovni saqlangizlar,
Ki qolg‘onin semurtub qoqlangizlar…

Tirik qolg‘onlarini kelturunglar,
Gazak qilsun, qizimga eltipgizlar.

Eshitib chun bular ul so‘zni shohdin,
Umid uzdilar oxir xasta jondin.

Turub bechoralar bo‘ldi jngar xun,
Vale shahzoda dedi bo‘ldi shum kun..,

Yubordi qiziga ul uch kishini,
Muhayyo qildilar zangi ishini,

Uchovlonki qizig‘a ul yubordi.
Alarning birisi shahzoda erdi.

Keturdilar chu zanginnig qiziga,
Ko‘zi tushti malikzoda yuzig‘a.

Ko‘rub shahzodani qiz bo‘ldi oshiq,
Parini ko‘rdi dez o‘ziga loyiq.

Zangi duxtar o‘zini orosta qilib, shahzodag‘a kelgoni

Ki bir kun qiz o‘zin orost qildi,
Taqi shahzodaga bexost keldi.

Surohida sharobu nuql bisyor,
Farog‘at qilg‘ayu bo‘lg‘ay xaridor.

Yuziga surtubon ul upa deb gach,
Qaro zulfin qaro yuzga qo‘yub kaj.

Kochon qarosidin qoshig‘a tortib,
Qalin gach birla yuzini oqartib,

Qaro arg‘amchidin solib chu sochbog‘
Solib nochog‘ buynig‘a ani chog‘.

Qilib bir-ikki qasqonni bilazuk,
Solib necha qizil sog‘urdin uzuk.

Chu filning tuynog‘idek tuynog‘ina
Qizil surtub bo‘yadi misli xina.

Yurur bo‘lsa yurur teva yurushin,
Kulur bo‘lsa kular aypq kulushin.

Yopilib fildek ikki qulog‘i,
Solinib tevadek ostin dudogi,

Quloqlarig‘a solibon solinjoq,
Isirg‘a o‘rnig‘a solur sarimsoq.

Kiyib egniga o‘rmakdin qaro shol,
Havas birla igurub ul mahu sol.

Bo‘yini ko‘rsangiz misli minori,
Agar og‘zig‘a boqsang misli g‘ori.

Aning har bir qo‘li shoxi chinori,
Taqi barmoqlaridur ko‘r mori.

Aning har bir tishi monandi sandon,
Necha qilsam sifat, bor oncha chandon.

Tili oning jahannam aqrabidek,
Yuziga boqsangiz yaldo tunidek,

Chu burnidur ato-bobosi go‘ri,
To‘shugidur magar bir eskn mo‘ri.

Aning har bir ko‘zi misli uzangu,
Quloqlari aning eski tebangu.

Bu surat birla qilur ne xayoli,
«Yuzum guldur, bo‘yum toza niholi,

Ki bu olamda bir mendek sanam yo‘q,
Parilar oshiqimdur, hech g‘am yo‘q.

Ko‘rung mendek sanam bormu jahonda,
Meni ko‘rgach bo‘lur shahzoda baada».

Bu talʼat birla keldi shoh qatig‘a,
Kirib devlar parilar suhbatig‘a.

Turub shahzoda ham taʼzim qildi,
Zaruratdin ani takrim qildi.

Olib zangi qizi shahni qoshig‘a,
Yoqindurkim ani suqsa jonig‘a.

Kelib shahzodag‘a chun bo‘yi noxush,
Yiqildi sustayib, ham bo‘ldi behush.

Dedi cho‘rilari: «Ko‘rub seni bil,
Bo‘lub oshiq o‘zidin bordi bilgil».

Boshini oldiyu tiziga qo‘ydi.
Bulut yuzini oy yuziga qo‘ydi.

Qo‘yub fildek labini shah labina,
Olib gul g‘unchasini xartumina.

So‘rar laʼli labini misli ajdar,
Quchar shohi parini devi haftasar.

Dimog‘ig‘a to‘lub bo‘yi xarobi,
Chu bo‘ldi mast shoh ichmay sharobi.

Xumor uyqusidin uyg‘otdi shahni,
Qaro bulut olib qo‘yniga mahni…

O‘pub dedikim: «Ey jonim nechuksan,
Ki mendin boshqa jononim nechuksan?

Mening dardim bila holing nechukdur,
Ki mensiz g‘amda ahvoling nechukdur?..»

Dedi shahzoda: «Sensiz men xush erdim,
Nigorim yodi birla sarxush erdim.

Sening didoringa men xira bo‘ldum.
Uzumdin bordimu ham tiyra bo‘ldum,

Qarong‘u yuzung uchun bosti qayg‘u,
Munavvar xotirim bo‘ldi qarong‘u.

Ola ko‘zung g‘ami yerga boquzdi,
Qaro ko‘zum suvun yerga oquzdi.

Qoshingni ko‘rdimu «yo» dek bukuldum,
Ko‘rubon g‘ordek og‘zingni kuldum.

Yilondek zulflaring afsun qilibdur,
Meni munda oyog‘imni ilibdur,

Yuzungni ko‘rubon hayron bo‘lubman.
Keta bilmay chu sargardon bo‘lubman.

Ko‘zungdin yuzu ko‘zni kunlayurman,
Menga ko‘p boqmag‘il, volloh, o‘lurman.

Bu qulning bo‘ynig‘a solma qo‘lungni;
O‘zingga teng etma bu qulungni…»

Eshitti zangi duxtar ushbu so‘zni,
G‘azab birla yuziga tikdi ko‘zni.

Kelib qahri, turub chiqti qatidin,
Vale ko‘ngli xarob ul hasratidin.

Dedikim: «Men sening ishing qiloyin,
Saboh, erta bilan boshing kesoyin».

Vale o‘lturgali hayfi keladur,
Yuzun ko‘rub yana rahmi keladur.

Necha kunlar buyurdi yorg‘uchoqqa,
Hiyal qilsa urarlar shaqqa-shaqqa.

Iliklari qaborib, yorma tortar,
Ko‘zidin bodai gulgunlar oqar.

Buyurdikim bu kez o‘tun tashisun,
Kecha tong otqucha otni qashisun.

Yangi oydek bukulub toshir o‘tun,
Labi laʼli qurub, bo‘ldi jigar xun.

Qilur shahzodag‘a mundog‘ jafoni,
Ki yaʼni to‘zmay ul qilg‘ay vafoni,

Kim ushbu mojaro birla necha yil,
Tashidilar o‘tun qulluq qilib bil.

Sayfulmuluk jo‘ralari birlan kengashib, krchib suvg‘a kirgoni

Kengashti bir kuni bu uch giriftor,
Ki munda bo‘lg‘usi yo‘q bizga g‘amxor,

Tirik erkanimizni kishi bilmas,
Kishi bizni tilarga munda kelmas.

Bularning ilgida o‘lmak kerakmas,
Bu mehnat o‘tida kuymak kerakmas.

Erur ushbu zamon fursat g‘animat
Taqi qochmoq uchun budam g‘animat.

Yig‘ib xoshok, solni bog‘ladilar,
Qochar yo‘lni kelibon chog‘ladilar.

Kecha birlan kelibon mindilar sol,
Xudo deb kirdilar daryog‘a filhol.

Tong otquncha uzadilar bu yerdin,
Qutuldilar chu zangi mehnatidin.

Necha kunlar kecha-kunduz yurubon,
Ki jahd aylab bular solin surubon,

Ko‘rundi bir jazira sabz, xurram,
Etishtilar yurub bechoralar ham.

Ajoyib ul jazira ser neʼmat,
Chekib erdi alar bisyor mehnat.

Shukurlar qildilar, turdilar anda,
Ajoyib nimalar ko‘rdilar anda,

Ki kun tug‘sa kumush, oltun tug‘odur,
Yana kun botsa oltunlar botodur.

Yana bisyor sandal,.ud, anbar,
Taqi turluk yemishlar ko‘p gavhar.

Qabul qildi alar ushbu jazira.
Ki qildilar chu bir yerni hazira.

Yig‘ib turluk yemishlarni batamom.
Qilib qishning yarog‘pni saranjom.

Chu bir qish ushbu yerda umr kechti,
Uchovlon shirayu sharbat ichishti…

Shahzoda maymunlar shahridin qochib, yana bir giriftor bo‘lgoni

Kel, ey rovi, rivoyat qil bu guftor,
Nechuk bo‘ldi malikzoda giriftor.

Turub oh urdiyu shah yo‘lg‘a kirdi.
Kelibon yolg‘iz ul daryog‘a kirdi.

O‘zi bilmas bu sol qayda borodur,
Kirib daryog‘a sargardon o‘lodur…

Chu turdi nogahon bir muhtalif yel.
Chu chayqab har sori solin surub bshk.

Nechuk bo‘lsa yasalg‘on xoru xoshok.
Eshildi bog‘lari, bo‘shodi xas pok.

Ilik yuvdi malikzoda jonidin.
Yuzin yuvdi ko‘zu yurak qonidin.

Bor erdi suv ichinda ud yog‘och,
Ko‘rub qo‘yulg‘onu oqu yalang‘och.

O‘kurub yel keturdi urdi anga.
Turub jon havlidin shah mindi anga.

Bo‘shodi soliyu bandi buzuldi,
Qamishlari oning bir-bir to‘zuldi,

Yog‘ochqa chiqib o‘lturdi shah onda,
Muningdek mubtalo bormu jahonda?

Gahi ostin boqadur, gohi ustun,
Magar bo‘ldi tutam xas ming oltun.

O‘zini berkitib bo‘ldi giriftor,
Yog‘och boshida qoldi shoh nochor.

Kecha yulduz bari suvda ko‘runur,
Bu ikki ko‘k arosinda ko‘runur.

Tushar ul bir balodin bir balog‘a,
Kim uchrar ko‘p balolar mubtalog‘a.

Tuganmas dunyada oshiq balosi,
Ki bo‘lmasun kishi ishq ibtilosi.

Ichar xunobalar har kunda yuz dam,
Aning to‘qlug‘idur hardamda yuz g‘am.

Jahonda nish ko‘rmay no‘sh bo‘lmas,
Murodin topmayin oshiq quvonmas…

Agar yuz ming balo kelsa ilakdin,
Yuz o‘gurman taqi ushbu tilakdin…

Sayfulmulukni daryo ichidan bir qush olib uchgoni

Malikzoda chu qoldi onda nochor,
Ki bo‘ldi uch kecha kunduz giriftor…

Qilur erdi malikzoda tazarru’,
Inoyat birla bir rahmi tavaqqu’.

Quloqig‘a sadoyi keldi nogoh,
Ko‘zin ochib yuqori boqti ul shoh.

Nazar qildi havog‘a shohi shaydo,
Ko‘rarkim bir ulug‘ qush bo‘ldi paydo.

Yozib changalini qush qasd qildi,
Yog‘ochning boshidin shah payt bo‘ldi.

Ola bilmay qo‘nub o‘lturdi onda,
Erur qasdi aning shohi jahonda.

Dedi shah necha xunoba yutarmen,
Na bo‘lsam bo‘layin qushni tutarmen.

Quyidin havli jon ikki oyog‘in,
Tutub dediki ichtim marg ayog‘in.

Qush urkub qo‘ptiyu oldiyu uchti,
Malikzoda bu manzildin ko‘chti.

Solinib, qush oyog‘ida malikzod,
Yuqori qush, quyi daryoyi bedod.

Yopushub tishiyu tirnog‘i birla,
Osinibdur to‘ni-uprog‘i birla.

Chu bir kun kecha kunduz uchti tohir,
Ki bo‘ldi nogahon bir tog‘ zohir.

Etishti tog‘ning tubiga ul qush,
Kelibon oshyonig‘a bo‘lub to‘sh.

Malikzoda aning ko‘rdi yarog‘in,
Tushar-tushmas qo‘ya berdi ayog‘in.

Yuqoridan kelib chun yerga tushti,
Kim ul yerga base qattiq yopushti.

Yashindi bir qoya tubinda mahkam,
G‘animni topmadi filhol ul dam.

Shahzoda bir ajdarni o‘lturub, xalos bo‘lgoni

Chu o‘tdi fursate nogah bir ajdar,
Bo‘lub paydo magar olamni tortar…

Bu ajdarga hamisha odat ermish,
Ki bu qushning bolosini yer ermish.

Ko‘rub chu qush yilonni hamla qildi,
Yilonning og‘zidin o‘tlar choqildi.

Bu qushning uyiga qasd etti ajdar,
Ko‘rub shahzoda der ollohu akbar.

Kelib ajdar yopushti qush qiroqdin,
Kela bilmay fig‘on aylar yiroqdin.

Malikzoda ko‘rub bu holni qushg‘a,
Belin bog‘ladi ajda.rg‘a urushg‘a.

Bor erdi bir tabar-tesha belinda,
Keturgan ul zangilarning elinda.

Yurub shahzodakim, urdi beliga,
Ki ahsan o‘qudi Mirrix alig‘a.

Kesildi o‘rtadin ajdar qalamvor,
Ki qushning dushmani bo‘ldi nigunoor.

Chu qush ko‘rdi yigitning zarb dastin,
Tarahhumdin ko‘tardi emdi qvsdin…

Shah ul qushni qotidin ketti botroq.
Taniga tegmddi osib tirnoq.

Shahzoda indin ketib, yo‘lbarsg‘a ichragoni

Shukrlar qilibon shoh toqqa tushti,
Magar ul bog‘ ila bo‘stong‘a tushti…

Ulug‘ tog‘lar bahaybat, bosiyosat.
Bo‘lur tog‘larda yuz ming turli afet.

Tutub yo‘lni tishu-tirnog‘i birla,
Yopushti toqg‘a o‘n barmog‘i birla.

Chiqib bo‘ldi tekanda tog‘ boshita,
Su bo‘lub toshlari ko‘zin yoshig‘a.

Qorovuldek qarar tog‘u tuzini,
Ko‘rar daryo tutubtur yer yuzinya.

Vale bir jonibidur dashtu sahro,
Ki bo‘lmas ondakim bir yor paydo.

Kelur har yondin arslonlar tovushi,
Yilonlar birla qoplonlar xurushi.

Dedikim suv temay cho‘lg‘a kiroyin,
Ne kim oldimg‘a kelganin ko‘royin,

Shavakkul qildiyu indi varog‘a,
Chiqar-chiqmasda uchradi balog‘a.

Ko‘rar olinda bir yo‘lbars nogoh,
Bulutdek gukradi, hozirdi ul shoh,

Bor erdi bir tabar-teshasi bori,
Alinda, zaigilarning yodgori.

Dedi qochqon bila qutulsa bo‘lmas,
Boqib turub xotundek o‘lsa bo‘lmas.

Er o‘g‘ulkim qadam qo‘ysa chu yo‘lg‘a,
Qadam yo‘lda kerakdur, boshi qo‘lda

Yurudi oldig‘a yo‘q biym zarra,
Ochib og‘zini sachrab urdi naʼra.

Tabar-tesha bila urdi engakka,
Kesib og‘zin, o‘tub bo‘yun so‘ngakka,

Yiqildi oldida hayvoni harbiy.
Tegib shahzodaning kim dast zarbi.

Ki Mirrih ofarin qildi ishiga,
Ne tig‘ urmoq ne qon to‘kmak kishiga,

Aning arqosidin bir tasma tildi.
O‘zining beliga bar basta qildi,

Yurudi chust chobuk chiqti tog‘din,
Ko‘tardi mevalarni misli bog‘din.

Yurudi necha kunlar dasht-cho‘lda,
Qush uchmas, qulo tuzlarda, na yo‘lda.

Yurur yumshoq oyoqlari o‘yulub,
Toqi nozik tovonlari so‘yulub.

Yangi oydek bulub ingichka bukulub,
Yurur yig‘lab ko‘zidin dur to‘kulub.

O‘lum holiga yetti shohzoda,
Kecha-kunduz yurur tinmay piyoda.

Shahzoda bir devning chorbog‘ig‘a yetgoni

Kel, ey soqi, keturgil bodai nor,
Rivoyat qildi rovi bir xush axbor.

Dedi rovi eshitgil bu xabarni,
Vale ko‘rsatmasun tengri zararni.

Qilib manzil-marohillar base tay,
Ne yerga tegurur ul sonii hay.

Ko‘rundi oldida bir dasht nogoh,
Yurub jon havlida yetti shahanshoh,

Ki chiqti dashtning ustiga ul dam,
Ko‘rar oldida bir maydon hurram.

Yaqin tushubturur daryo labinda,
Oqar qaynar tengiz aning tubinda.

Tafarruj qilsa jonvor uni kelmas,
Tafahhus qilsa qushlar uni kelmas.

Chu quvvat yo‘q edi bir zarra tanda,
Tinib pushta uza o‘lturdi anda.

Zamoni tindiyu turdiyu keldi,
Daru, devorini ko‘rdiyu bildi.

Dedi munda bashar ermas paridur,
Agar yo‘qtur pari, devning yeridur.

Aning eshikini ko‘rdi kushoda,
Xudo deb kirdi anda shohzoda.

Ko‘rung shahzodani maydong‘a kirdi,
Ki bosh o‘ynag‘ali mardona kirdi.

Ko‘rarkim chorbog‘i xo‘bu raʼno,
Ne turluk meva desang anda paydo.

Ochilib gullaru, nozik chechaklar,
Ki chulg‘onib nihol ila pechaklar,

Yurubon sayr qildi hech joni yo‘q.
Base raʼno chamankim dar jahon yo‘q.

Taqi o‘rtasida bir ko‘shki oliy,
Munaqqash hujralardur bori xoli.

Havas birla yasabtur anda bir ev,
Haram qilg‘an emish oni shahi dev.

Eshigiga solibtur qufli oltun,
Munungdek yerga keldi shoh majnun.

Kalidi yo‘q aning quflini ochqay,
Nedur uyning ichinda oni boqqay.

Sug‘urdi boltasin quflini urdi,
Eshikni ochibon ul uyga kirdi.

Latif uy ko‘rdi, laʼlu, javhar anga,
Nekim qiymatbaholiq gavhar anda.

Taqi o‘rtasida bir ko‘shk qo‘rg‘on,
Tubinda bir murassa’ taxt qurg‘on.

Shahzoda devning uyinda bir qiz ko‘rub, so‘zlashgoni va yoridin xabar topgoni

Ne ko‘rdi shoh ul uyda, eshitgil,
Quloq solib, farog‘at qilu ketgil.

Ki taxt uzra yotibdur bir nimarsa,
Chu shah ko‘rgan emas mundog‘ kimarsa.

Olib chodirshabini ochti yuzdin,
Ko‘rar bir nozanini joni shirin.

Yotibdur taxt uza bir mohpora,
Yuzin ko‘rgach yaqosin qildi pora.

Necha tebratti ul uyg‘onmadi hech,
Base turdi boshining ustida kech.

Agar o‘luk desa anda nafas bor,
Vale to‘tisi oldida, qafas bor,

Yilondek pech urub sofi yonida,
Ki jon boru harakat yo‘q tanida.

Boshining ustida bir lavhi oltun,
Base qilg‘on bu taxtag‘a jigar xun.

Dedikim turmog‘im hikmatdin ermas,
Bu taxta qolsa ham davlatdin ermas.

Turub bu taxtani ilkiga oldi,
Taqi bir ggora dur qo‘ynnga soldi.

Olib chiqti eshikka lahza turdi,
Bu qiz unning ichida atsa urdi:

Chu boqsa o‘lturubtur nozanine,
Yonib kirdi, sog‘indi uyqusini..

Yana taxta bo‘lubon bordi o‘zdin,
Ko‘zin yumdi, taqi qoldi so‘zdin.

Tafahhus qilsa bu lavh ichradur band,
Qilibdurlar aiing uyqusishg band;

Agar ul lavhani tashqori qo‘ysa,
Turubon o‘lturub uradur atsa.

Bu kez tashqori otti taxtani shoh,
Qo‘pub o‘lturdi taxt ustnnda ul moh.

Salom etti tavozu’ birla sulton,
Yuziga boqtiyu shoh bo‘ldi hayron

Dedi: «Yorab pari, yo odamidur,
Muningdek yerda! devning hamdamidur?»

Bo‘lub hayron bu qiz ham dedi ul dam,
Kela bilmas parixonaga odam.

Qiz aydi: «Ey yigit so‘zla na jonsan
Base maʼlum erur dilgir jonsan».

Shoh aytur:—«Ins, jinsan yo parisan,
Basharsan, hursan yo shah parisan».

Qiz aytur: «Havl qilma, odamiman,
Zaruratdin bu devga hamdamiman».

Turub yig‘lab ko‘rushti ikkalasi,
Vale qo‘rqar kelur debon egasi.

Dedi shahzoda: «Mendek zor emishsan,
Firoq ilgida ham afgor emishsan.

Nedur holing manga aytg‘il sarosar,
Ki bo‘lg‘aymu manga darding barobar?

Oting nedur qayu yerdin bo‘lursan,
Sabab nedur kelib munda turursan?»

Qiz ayturkim: «Sen avval so‘zla holing,
Eshitaykim na berur mujda foling»

Dedi shahzodakim: «Qissa uzundur,
Ki devning oldida odam zabundur».

Qiz aytur: «Dev yana uch kunda kelur,
Kelib yaxshi-yomon holimni bilur.

Kelur meʼyori yetti kunda kelur,
Turur uch kun taki ovora bo‘lur.

Meni ul band etibdur hech bilmon,
Eturman, eshiturman, so‘zlay olmon,

Bilurman ham aning kelur kunini,
Turarman eshitib aning unini.

Ki o‘n bir yil bo‘lubturman giriftor
Bu hol ila kecha-kunduz bo‘lub zor».

Shahzoda o‘z holini ul qizga aytgoni

Eshitti ersa qizning so‘zini shoh,
Ichi kuyub, yolindek urdi bir oh,

Dedi: «Emdi mening holim eshitgil,
G‘alat ermastur, ey jon chin tutgil,

Otamning oti Osim ibni Safvon,
Erur ul Misr iqlimida sulton.

Mening otim turur Sayfulmuluk bil,
Eshitib holimi yaxshi suluk qil.

Misr iqlimining shahzodasiman,
Qi bir surat ko‘rub dildodasiman,

Yonar o‘tg‘a solibon xonlig‘imni,
Quli bo‘ldim qo‘yub sultonligimni.

Aning oti Badiʼdur bint Shahbol,
Yori aning Eram bog‘i budur hol.

Ko‘kaldoshim bor erdi Soid otlig‘,
Oramizda yo‘q erdi hech yotlig‘.

Agar ko‘rmasam erdi bir zamoni,
Kuyar erdim yana ko‘rguncha oni.

O‘n ikki yil turur andin judoman,
Yurub yolg‘uz, g‘aminda mubtaloman,

Qo‘pub to‘fon, chaqilib raʼd ham barq,
Ki yuz ming cherikim anda bo‘lub g‘arq.

Qo‘yub erdi Badiim ko‘ksuma dog‘,
Yana Soid qo‘yub dog‘ ustina dog‘».

Hakim ko‘rganlarin dedi sarosar,
Eshitib yig‘ladi qiz ham barobar.

Ul qizning Badiuljamoldin xabar aytgoni

Badiʼning otinikim qiz eshitti,
Yaqosin chok etib faryod etti.

Dedi qizkim: «Ikovlonmiz emukdosh,
Erurmiz bir kecha tuqqan egizdosh.

Chu o‘n bir yil turur ayrilg‘aliman,
Bu ahvolga giriftor bo‘lg‘aliman,

Aning hajrida kuyar jismu jonim,
Qarong‘udur firoqida jahonim.

Necha yillar aning birla yurushtuk,
Ona sutin aning birla emushtuk,

Ki ul mandin xabar bilmay turur hech,
Meni qo‘ymaslar erdi munda hech kech.

Agar uchrasang erdi anda bizga,
Ki tegurgay edim maqsudingizga.

Netayin, naylayin bechoradurman,
Bu devning ilgida ovoradurman».

Hikoyat qildiyu yig‘lodi bisyor,
Aning birla taqi ul oshiqi zor…

Dedi Sayfulmuluk: «Bir fikr etoli,
Bu devni o‘lturub mundin ketoli».

Malika dedikim: «Ne fikr etarmiz.
Bu zolim ilgidin nechuk ketarmiz,

Ki har fikriki qilsang yordurman.
Sening joning uchun g‘amxordurman…»

Xalos etti shahanshoh xoharini,
Ki devning bandidin go‘yo parini.

Kelibon kirdilar tubsiz tengizga,
Surubon solni kechdin kunduzga…

Necha kunlar yurudilar yemay g‘am,
Ko‘rundi bir jazira sabz xurram.

Dedilar necha kun munda turoli,
Na kelur tengrining sunʼin ko‘roli.

Bu jazirag‘a korvonlar tushub o‘lturgonda, borib qo‘shilg‘oni

Kel, ey rovi, ketur o‘ying‘a qarqaf,
Mug‘annilar bila changu udu daf,

Dedi rovi rivoyatdur bu doston,
O‘tub qish vaqtiyu bo‘ldi guliston:

Gulistonda gul ochilib, sochilur,
Bu dostondin ko‘ngul doim ochilur,

Guliston vaqtidur bir necha kunlar,
Bu doston tozadur gar o‘tsa yillar.

Kelib ishrat yana mehnat tugandi,
Ketib mehnat yana davlat ulandi.

Qazodin tengri taqdiri bila rost,
Etib bir korvoni munda bexost.

Alar ham ko‘rdilar bu manzili xush,
Qilib tushtilar anda mahfili xush.

Eshitib unlarini shohzoda,
Yiroqdin turubon qildi nazora,

Malikzoda yurub ilg‘ori keldi,
Salom aytib, base taʼzim qildi.

Bular aytur: «Qaroqchi bo‘lmag‘ay deb,
Ki bizni chog‘lagoli kelmagay deb»,

Ki ko‘p tahqiq qildilar mudaqqiq,
Bular ham angladi muʼmin tahqiq.

Bu ham borib solindi harna borip,
Malika birla kelturdi na borin.

O‘turdilar qo‘shulub, ko‘ngil tinib,
Falakning jabr etardin bo‘yni sinib.

Bu el ko‘nglini ovlab so‘z qotarlar,
Taajjub birla yuziga boqarlar…

Chu so‘rdilar bular holin barobyar,
Bular ham hollarin dedi sarosar,

Eshitib korvonlar ugabu so‘zni,
Qilib taqrir, yod etti bu so‘zni…

Iki-uch kun turub bu korvoni,
Keturdilar yana kishti ravoni.

Olib shahzodalarni darmiyona,
Alar o‘z mulkina bo‘ldi ravona,

Surub mallohlar kunda bu kishti,
Chenagan manziliga ham yetishti,

Quruqluq sarhadiga yetti kema,
Chiqardi xalq raxti kulli nima…

Yarog‘lab korvon ikki ulug‘in,
Suxanparvard xo‘b sohib vuqufin.

Dedilar shahni borib ko‘ringizlar,
Qilib axbor, sevinchi olingizlar…

Bu xabarni malikaning otasi eshitib, o‘tru chiqqoni

Eshitti bu xabar shohi Sarandil,
Qilibon shahrni oaini qandil.

Sevinib o‘tru chiqti kulli o‘rda,
Tirildi deb o‘shul gulbargi murda.

Rabiulmulk keldi peshvozi,
Etushti deb yana ul sarv nozi.

Bularning holatidin qo‘pti afg‘on,
Sevinib xalq yig‘lar misli naysop.

Asosi saltanat birla keturdi,
Sarandil shahrining jonin keturdi.

Murassa’ qilg‘an oltundin taxtlar,
yozib turluk qumoshu xo‘b raxtlar,

Kelibon shoh Rabiulmulk singli,
Berubon to‘y, xurram bo‘ldi ko‘ngli.

O‘turdilar sevunub gaamsi xovar,
Sevub aytur anosin jon modar…

Qilib shukrona to‘yi shodiyona,
Olib Sayfulmulukni darmiyona.

O‘g‘ul o‘qudi ul shahzodani shoh,
Anga topshurdi mulkini shahanshoh…

Badiuljamol malikani eshitib, ko‘rgani kelgoni

Rivoyat qildi rovi bu guliston,
Dedi bo‘lur muattar emdi bo‘ston,

Emukdoshim kelubdur deb parizod,
Eshitib bu xabarni bo‘ldi dilshod.

Sevar edi ani bas joni birla,
Tufayl etti o‘zin turg‘oni birla.

Aning fikrida edi zor afgor,
Kecha-kunduz g‘ami birla giriftor.

Atosi ham anosi shod bo‘ldi,
Qizi g‘am ilgidin ozod bo‘ldi…

Malika taqrib birla shahzodaning holini aytgoni

Ki bo‘ldi ikki hamshira muoshir,
Malika qo‘ydi o‘z dardini oxir.

Badi’ aytur: «Qil emdi bir hikoyat,
Ki bo‘lg‘ay ul hikoyatda siroyat.

Ko‘ngul ochilg‘udek afsona ayg‘il,
Ki bir afsonai durdona ayg‘il».

Malika topdi taqribiy hikoyat,
Ki bunyod ettiyu qildi rivoyat.

Chigalgan zulfig‘a ul topdi shona,
Tugunin yeshgali bo‘ldi bahona,

Dalil etti shahanshohning so‘zini,
Ki ochti ul hikoyatning yuzini.

Dedi: «Bir nozanin shahzoda ko‘rdum,
G‘aribu bekasu holini so‘rdum.

Niholidur, vale holi parishon,
Erur lab tashna ishq o‘tida biryon,

Jahonda sayr etib chun oftobi,
Kuyub xunoba yig‘lar chun kabobi.

Oti Sayfulmuluk ul shohi olam,
Anga qul bo‘lsa bo‘lur jinu odam».

Qilib shahzodani bisyor taʼrif,
Pariyu hurdin orturdi tavsif.

Dedi oxirki: «Ey yori vafodor,
Sening ishqingda erur ul dilafgor».

Ne ko‘rgonin, ne qilg‘onin sarosar,
O‘n uch yil javr chekkonin barobar.

Aning ahvolini avvaldin oxir,
Badi’ oldida sharh ayladi zohir.

Badiuljamol bu so‘zni eshitib achchig‘langoni

Eshitti shohning dardini bir-bir,
Musharrah qildi baskim yaxshi taqrir.

Ki shahning holini qildi nuhufta,
Chiroyin ochti ammo dil shugufta.

Badi’ ayturki: «Ey joni jahonim,
Nalar dersan manga, ey mehribonim?

Sanga dedim menga afsona ayg‘il;
Qachon dedim manga jonona ayg‘il?

Bo‘lub oshiq pariga odamizod,
Bu ishni qaysi oqil qildi bunyod?

Bir ayding emdi bu so‘zni demagil,
Aning uchun g‘amu g‘ussa yemagil…»

Badiuljamol yashurun borib, shahzodani ko‘rub oshiq bo‘lgoni

Chu taʼrif o‘qi ko‘ksiia tikildi,
Muhabbat tuxmi ko‘ngliga ekildi,

Kim ul eldin uyalib noz qnldi,
Vale ko‘ngul qushi parvoz qildi.

Bu so‘z ustida ko‘p qildi dalolat,
Malika oqibat bo‘ldi xijolat.

Boshin qo‘ydi malika uyqu bosti,
Badi’ ko‘nglini ishq o‘tig‘a osti.

Shahanshoh ishqi oxir zo‘r qildi,
Parining ko‘nglini pursho‘r qildi.

Chu o‘tti tun yarimi uyqusi yo‘q,
G‘ami shahzoda, o‘zga qayg‘usi yo‘q.

Bo‘lub el ko‘zidin maxfiy ravona,
Uyuqlab qoldi onda ul dugona.

Qo‘pub keldi ko‘ray deb toza gulni,
Yuzini ko‘rdi, oldurdi ko‘ngulni.

Yoqib ishq o‘tini mahga shahanshoh,
Egib mehr o‘ti anga urdi bir oh.

O‘zidin bordiyu behush bo‘ldi,
Ki ichmay boda ul xomush bo‘ldi…

Shahzoda tashqari chiqib, Badiuljamolni topgoni

Shahanshoh majlisi ham mast bo‘ldi.
Surudu sozlar ham past bo‘ldi.

Bori uyqu yeriga qo‘ydilar bosh
Vale shahzoda ko‘zidin to‘kar yosh.

Eta bilmay turub tashqori chiqti,
Yurub uy tegrasidin kezdi boqti.

Ko‘rar bir nozaninni mast behush,
Yotur nozik badan, simin banogo‘sh..

Kelib ko‘rgach tanidi yori sodiq,
Ko‘tardi boshiii ul shohi oshiq.

Boshin tiziga oldi, urdi bir oh,
Ki uygonmadi uyqusidin ul moh.

Aning ohi dami ko‘ziga tegdi,
Ko‘zining yoshi ham yuziga tegdi.

Ki nogoh seskanib keldi o‘ziga,
Chu noz ila ilik tutti yuziga.

Dedi kimeen, bu ne gustoxliqdur,
Pari shohiga ne gustoxlyaqdur.

Agar ko‘rsa seni bi.r jin bayakbor,
Qilur ushbu zamon mayub., afgor.

Ki bo‘ldi, shoh chun jononasidur,,
Magarkim sham’ o‘ti parvonasidur».

Chu yig‘lab dedikim: «Shohoki zinhor,
Chu sen gamxorasen o‘zga na g‘am bor.

Murodim, maqsadim, ko‘rar ko‘zumsan,
O‘n uch yildin beri so‘zlar so‘zumsan.

O‘n uch yildur sening hajriigda afgor.
G‘aming birla g‘ariblikda giriftor.

Yuzumga boq mapnng ikki ko‘zumsan.
Shakar og‘zingni och, shirin so‘zumsan.

Eshitkan bo‘lgasen bu dardimizni,
Rahm qil, ko‘r bu ro‘yi zardimizni».

Suzulub boqtiyu qildi tabassum,
Qilibon g‘unchadek bir-bir takallum.

Dedikim: «Odam o‘g‘li bevafodur,
Haqiqat bo‘lmas anda purjafodur,

Pariga odam o‘g‘li bo‘lsa oshiq,
Ki tuproq o‘t bila bo‘lurmu loyiq?»

Malikzoda dedi: «O‘rtansa tuproq,
Qilur o‘tqa tahammul bo‘lsa tuproq».

Chu ko‘rdi shohning ishqi haqiqat,
Qilibon shart bog‘ladi muhabbat.

Muhabbat birla ichti sharbati ahd.
Biri-biriga so‘ndilar shakar-shahd.

Iliklarin solib bo‘yunlariga,
Falak etib hasad o‘yunlariga.

So‘rub dardiga darmon lablaridin,
Shifo topti, qo‘ngul og‘riqlaridin.

Nechukdin g‘ofil erdi ushbu gardun,
Murodig‘a yetishti ul jigar xun.

Agar maʼshuqdin bo‘lmas ishorat,
Ki oshiqqa yana bo‘lmas bashorat.

Agar maʼshuq mayli yo‘q, bilingiz,
Eta bilmas anga ushshoq hargiz…

Shahbol qizig‘a to‘y yarog‘in qilg‘oni

Ayo rovi, keturgil yaxshi doston,
Bu daftar oxirini qil guliston.

Dedi rovi: qish o‘tubon kelib yoz,
Ko‘ngulda g‘am xumori may ichib yoz,

Ko‘nguldin ko‘tarib Shahbol g‘amini,
Yasab, tuzab gulistoni Eramni.

Qilib angiz emdi to‘y yarog‘in,
Yasab erdi saroyu ko‘shk, bog‘in.

Kelib Badiʼjamolu ham malika,
Eram bog‘ig‘a ul ikki jonika.

Ki Soid ham kelibon shoh qoshig‘a,
Bo‘lubon munis ul yolg‘uz boshig‘a.

Chu Shahbolbonu o‘g‘lum dedi shahni,
Dedi men to‘y etarman mehru mahni.

Yarog‘in qildi guftu go‘y birla,
Keturdi to‘y hoyu hoy birla.

Tikibon borgohi xisravona,
Quloq eshitmagan bir shomiyona.

Utog‘, uy qilibon ul borgahni,
Murassa’ taxtga o‘lturg‘uzdi shahni…

Keturdilar sharobu boda rangin,
Gazak nuqli kabobu shahd shirin.

Yig‘ildilar parizodu gulandom,
Tutub soqi navo sozi dilorom,

Ki bor xushbo‘y anbar benihoyat,
Eram bog‘i bo‘lub hushbo‘ bag‘oyat.

Parilar nag‘malarni soz qildi,
Ko‘ngul bulbullari parvoz qildi.

Chalib sozandalar noz ila sozin,
Qilib nag‘maga soz ovozlarin.

Parilarning o‘yuni bu mazoqi,
Bo‘lub miskin basharlarning tuzoqi.

Bularning charxidin bu charxi gardon,
Kecha-kunduz qilur shavqila javlon.

Falak urdi bu to‘yda zavq charxi,
O‘yunchi charxlarning sindi charxi.

Yoqar har kecha to‘lun oy mashʼal,
Tong otquncha yonar bu uyda mashʼal,

Tikib oltun alam sultoni dovar.
Urar gulbong o‘shul xurshedi xovar.

Atorid naqsh bog‘lar soz ichinda,
Qilur naqqoshlik ovoz ichinda.

Bo‘lubon Mushtari Zuhrag‘a damsoz,
Karashma birla dast aidozu iurnoz.

Zuhal bog‘lab belin xizmatqa quldek,
Supurub eshikin har kunda guddek.

Musallah oldida Mirrixi xunrez,
Ki to‘kkay dushmanining qonini tez.

Maishat birla mashg‘ul jinn ham boz,
Tafarruj birla Zuqra najm hamsoz.

Eb-ichib necha kunlar shakkaru shahd,
Kishi aqli nikohi mehr ila ahd.

Ki oxir bo‘ldi to‘yu elga ruxsat,
Bo‘lub vaqti qo‘shulsa fathu nusrat.

Saodat birla davlat yor bo‘ldi,
G‘arib shahzoda barxo‘rdor bo‘ldi.

Tushubon shamsi xovar manziliga,
Ijozat bo‘ldi kulli mahfiliga.

Chu xilvat bo‘ldi shahzoda bir uyda,
Yig‘ildi xos mahramlar bir uyda.

Enaga birla uy qizlarina boq,
Parilar yuzlari gul, tuslari oq.

Ishilib keldilar gul bargin olib,
Shahanshohg‘a sarvi siminni olib.

Enaga kelturub topshurdi jonin,
Qabul etti chu shoh ruhi ravonin.

Murodig‘a yetishib ko‘ngli tindi,
Falak ko‘rub uyottin bo‘yni sindi.

Na xushdur emgak ichra topsa rohat,
Chu marhamdur, tutashsa gar jarohat,

Hasad birla zamona qoldi hayron,
Hasadxo‘rning yuroki bo‘ldi larzon,

Na xush kundurki g‘amgip shod bo‘ldi,
Buzuq ko‘ngul yana obod bo‘ldi…

Na hush kundur o‘shal kun g‘am tugona,
Jafokashlar vafo ko‘rub quvona,

Buyursun, ko‘zi, ko‘ksi dilbarining,
Bori ko‘rsun vafosin dilbarining.

Nechukkim shoh ko‘rdi yor vafosin,
Vale chekti ajoyib ko‘p jafosin.

Jafo chekmay kishiga rohat o‘lmas,
Agar kuymas o‘tung‘a jo‘sh bo‘lmas.

Chu dehqon chekmasa javru jafosin,
Emishlarning kishi ko‘rmas vafosin.

Jahonda javrlar oshiq uchundur,
Vale, bilgil, alar loyiq uchundur.

Saodatdur muvofiq yori sodiq,
Munosib bo‘lsa hushdur ikki oshiq.$kitap$, 2762) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
