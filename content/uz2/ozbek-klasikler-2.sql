-- 7 Özbekçe klasik (kaynak: Wikisource, kamu malı). Tekrar çalıştırılabilir.
-- Dosya 2/2: yegor-bulichov
begin;
-- yegor-bulichov (4 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('yegor-bulichov', $kitap$Maksim Gorkiy$kitap$, array['tiyatro', 'klasik']::text[], '#4A3B2E', '#F2E8DC', null, $kitap${"tr": "Gorki'nin, 1917 devrimi arifesinde ölümcül hastalığa yakalanan zengin tüccar Yegor Bulichov'u anlatan oyunu ve İlgaklar öyküsü, Çolpan'ın Özbekçe çevirisiyle.", "en": "Gorky's play about the rich merchant Yegor Bulychov, mortally ill on the eve of the 1917 revolution, with the story Ilgaklar, in Cho‘lpon's Uzbek translation.", "uz": "Gorkiyning 1917-yil inqilobi arafasida og‘ir kasalga chalingan boy savdogar Yegor Bulichov haqidagi dramasi va «Ilgaklar» hikoyasi Cho‘lpon tarjimasida."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('yegor-bulichov', 'uz', $kitap$Yegor Bulichov va boshqalar$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'yegor-bulichov' and lang = 'uz' and idx >= 4;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yegor-bulichov', 'uz', 0, $kitap$Birinchi parda$kitap$, $kitap$Uch pardali ko‘rinishlar

ARALASHUVCHILAR:
Egor Bulichov.
Ksyeniya — uning xotini.
Varvara — uning Kseniyadan bo‘lgan qizi.
Alyeksandra (Shura) — Bulichovning nikohsiz tug‘ilgan qizi.
Myelaniya — so‘fiy xotinlar boshlig‘i, Bulichovning qaynsinglisi (yo qaynegachisi).
Zvontsov — Varvaraning eri.
Tyatin — uning o‘gay ukasi (yo akasi).
Mokyey Bashkin.
Vasiliy Dostigayev.
Elizavyeta — uning xotini.
Antonina —
Alyeksyey — } birinchi xotinidan bo‘lgan bolalari.
Pavlin — pop.
Doktor.
Karnaychi.
Zobunova — emchi ayol.
Propotyey — devona odam (avliyo).
Glafira — oqsoch ayol.
Taisya — Melaniyaning xizmatchisi.
Mokrousov — mirshab.
Yakov Laptyev — Bulichovning kryostnigi (ota-bola tutushgani).
Donat — o‘rmonchi.

* * *

Boy bir “kupets”ning hovlisida yemak uyi. Og‘ir va katta-katta jihoz (mebel)lar. Teri qoplangan katta divan, uning yonida boloxona zinasi. O‘ng burchakda o‘roq: boqchaga chiqiladigan eshikni ko‘rsatadi. Ochiq havoli qish kunlaridan biri. Ksyeniya o‘tirib, stol ustidagi idishlarni yuvmoqda. Glafira “fonar” (mehrob singari joy)da gullar bilan ovora. Kecha chopon kiygan Alyeksandra (Shura) kirib keladi, yalang oyog‘iga tufli kiygan, sochlari taralmagan, sochlari Bulichovniki singari malla.

Ksyeniya. Oh, Shurka, ko‘p uxlaysan-da…
Shura. Vaysamang, foydasi yo‘q. Glasha, kofe! Gazet qani?
Glafira. Boloxonada, Varvara Yegorovnaga olib chiqib berdim.
Shura. Olib tush. Shunday katta xonadonga bittagina gazet yozdirishadi, peslar!
Ksyeniya. Kimni aytayotirsan — “peslar”, deb?
Shura. Otam uydami?
Ksyeniya. Yaradorlarning yoniga ketdi. “Peslar”, deb Zvontsovlarni aytasanmi?
Shura. Ha, o‘shalarni. (Telefonni oladi.) 17-63.
Ksyeniya. Nimalar deb so‘kkaningni Zvontsovlarga bir aytay!
Shura. Tonyani chaqirib qo‘ying!
Ksyeniya. Bu ketishda nima bo‘lar ekansan, bilmadim?
Shura. Hey, Antoninamisan? Muz tiyg‘onishamizmi? Yo‘q? Nega? Teatrga boraman? Bormay qo‘yaqol! Eh, to‘yidan burun tul qolgan bechora!.. Xo‘p, yaxshi qol.
Ksyeniya. Bu nimasi — qiz narsani “tul” deysan?
Shura. Kuyovi o‘lganmi, axir, yo‘qmi?
Ksyeniya. Har nima bo‘lganda ham qiz narsa.
Shura. Siz ko‘rib qo‘yibsizmi?
Ksyeniya. Voy besharm, behayo!
Glafira (kofe beradi). Gazetni Varvara Yegorovna o‘zi keltirib beradi.
Ksyeniya. Halitdan muncha mahmadana bo‘libsan. Bilib qo‘y: kamroq bilsang — tinchroq uxlaysan. Senday vaqtimda men hech narsa bilmas edim…
Shura. Siz hali ham…
Ksyeniya. Ilohim tiling uzilsin!
Shura. Ana, olifta qadam qo‘yib, singling kelayotir. Bonjur, madam! Komman sa va?1
Varvara. Soat o‘n bir bo‘lib qoldi, sen hali ham yuvinib-taranmagansan.
Shura. Boshlandi yana.
Varvara. Otam erkalatadi, deb undan keyin… uning kasalligini bilib, borgan sari haddingdan oshayotirsan…
Shura. Tamom bo‘lay dedimi?
Ksyeniya. Otasi kasal bo‘lsa, parvo qiladimi bu?
Varvara. Sening bu kirdikorlaringni bir-bir aytib beraman otamga…
Shura. Hozirdan rahmat aytib qo‘yaman. Bo‘ldimi endi?
Varvara. Senda es yo‘q o‘zi!
Shura. Ishongim kelmaydi! Esi yo‘q boshqalar bo‘lsa kerak.
Varvara. Tariqcha esing yo‘q!
Shura. Varvara Yegorovna, siz behuda zo‘r berasiz.
Ksyeniya. Munga nasihat kor qilsa ekan!
Shura. Undan keyin qoningiz buziladi.
Varvara. Xo‘p… xo‘p, jonim! Oyi, yuring, oshxonaga chiqib kelaylik — oshpaz injiqlik qilayotir…
Ksyeniya. Oshpazning aqli joyida emas shu topda: sho‘rlikning o‘g‘lini o‘ldiriptilar.
Varvara. Yo‘q, bu narsa injiqlikka bahona bo‘lolmaydi. Hozir shunday qirayotirlarki…

Chiqadilar.

Shura. O‘zining chiroylik Andryushasini o‘ldirsalar edi, ko‘rardingiz qiyomatni!
Glafira. Ularning g‘ashiga tegib nima qilasiz? Kofeingizni iching tezroq, shu uyni yig‘ishtirish kerak menga. (Samovarni ko‘tarib chiqib ketadi.)

Shura kursining ketiga o‘zini tashlab, ko‘zlarini yumgan, qo‘llarini malla va paxmoq sochli boshining orqasiga qo‘ygani holda o‘tiradi.

Zvontsov (tufli kiygan, zinadan sharpasizgina tushib kelib, Shuraning orqasidan quchoqlab oladi). Nima xayollardasan, malla qo‘zichog‘im?
Shura (ko‘zini ochmay, qimirlamay). Tegmang menga.
Zvontsov. Nega? O‘zingga xush yoqadi-ku? Shunday emasmi? Xush yoqadi, degin!
Shura. Yo‘q.
Zvontsov. Nega?
Shura. Qo‘ying. Aldaysiz. Siz meni yoqtirmaysiz.
Zvontsov. Yoqtirishimni xohlaysan-a, shundaymi?

Zinada Varvara ko‘rinadi.

Shura. Varvara bilib qolguday bo‘lsa…
Zvontsov. Jim… (Orqaroq chekilib, nasihat boshlaydi.) Ha. Albatta… O‘zingizni qo‘lga olishingiz kerak… O‘qishingiz kerak…
Varvara. Bu, Antoninaga beadab so‘zlarni aytib, u bilan sovun ko‘pigi singari, bo‘sh gaplarni gaplashib yurishni yaxshi ko‘radi…
Shura. Ha, aytganlaring rost, men shunaqa sovun ko‘pigi singari gaplarni yaxshi ko‘raman. Senga nima, sovunni qizg‘anasanmi yo?
Varvara. Seni qizg‘anaman men. Bilmadim: sen qanday qilib kun ko‘rar ekansan? Gimnaziyada senga: “Marhamat qilib yo‘qoling”, deptilar…
Shura. Bekor gap.
Varvara. Sening u o‘rtog‘ing — jinni narsa.
Zvontsov. Muzika ilmini o‘qimoqchi.
Varvara. Kim?
Zvontsov. Mana bu — Shura.
Shura. Bekor gap. Men muzika ilmini xohlamayman.
Varvara (Zvontsovga). Sen qayerdan bilding muni?
Zvontsov. Shura, sen o‘zing aytmadingmi — muzikaga o‘qimoqchiman, deb.
Shura (chiqib borarkan). Sira unday deganim yo‘q.
Zvontsov. Hm… Qiziq. Men ichimdan chiqarib aytayotganim yo‘q-ku! Sen, Vara, unga juda qattiq muomala qilasan.
Varvara. Sen ortiqcha yumshoq muomala qilasan.
Zvontsov. “Ortiqcha” deganing nimasi? Sen, axir, mening niyatimni bilasan-ku…
Varvara. Niyat o‘z yo‘lida, ammo-lekin sen gumonsiraydigan darajada yumshoq muomala qilasan.
Zvontsov. Miyang aynib qolipti sening…
Varvara. Shundaymi? Miyam-a?
Zvontsov. O‘zing o‘ylab ko‘r: shunday qaltis bir zamonda rashk g‘alvalari yarashadimi?
Varvara. Sen o‘zing nega tushding bu yerga?
Zvontsov. Menmi? Bu yerga… gazetda bir eʼlon bor ekan. Undan keyin o‘rmonchi Donat kelgan ekan, “Qishloqda odamlar bir ayiqni qamab olishdi”, deydi…
Varvara. Donat oshxonada o‘tiripti. Gazetdagi nima eʼlon ekan?
Zvontsov. Jonini chiqarasan odamning! Shunaqa gaplashasanmi men bilan? Nima, yosh bolamanmi men? Azbaroyi xudo, bu…
Varvara. Qizim-a! Otam keldi, shekilli. Sen bo‘lsang bu ahvoldasan.

Zvontsov shoshilib boloxonaga chiqib ketadi. Varvara otasini qarshi oladi. Ustida ko‘k issiq kofta, boshiga ko‘k qalpoq kiygan Shura telefonga tomon yugurib boradi, Bulichov uni yo‘lda tutib olib, indamasdan bag‘riga bosadi, Bulichov ketidan binafsha rido kiygan Pavlin kiradi.

Bulichov (Shuraning belidan quchoqlagani holda stol ketiga o‘tiradi; Shura esa, uning oq tushgan malla sochlarini silaydi). Odamlarni buzib, shu darajada odamlikdan chiqarganlarki, qaragali qo‘rqasan kishi…
Pavlin. Gullab yotibsizmi, Shuraxon? Kechiringiz, salom ham bermapman…
Shura. Yo‘q, men salom berishim kerak edi, taqsir, otam qo‘ymadi — xuddi ayiqday yopishib…
Bulichov. Shoshma! Tek tur, Shurka! Qayerga ketayotir yana muncha xalq? Foydasi yo‘q odamlar urushdan burun ham ko‘p edi bizda. Bekor aralashdik shu urushga…
Pavlin (og‘ir nafas olib). Oliy hokimiyatning bir mulohazasi bordir…
Bulichov. Yapon urushi vaqtida ham behuda mulohazalarga borib, butun dunyoga sharmanda bo‘lgan edik.
Pavlin. Va lekin urush degan narsa faqat vayron va xarob qilmasdan, balki katta foyda ham beradi. Chunonchi, uning orqasida katta tajribalar hosil bo‘ladi va shu miqdorda…
Bulichov. Baʼzilar urushadi, baʼzilar hamyonga urishadi.
Pavlin. Va boz ustiga, dunyoda hech bir narsa Ollohning irodasidan xorij bo‘lmaydi, bas, bu nolishlarga nima hojat bor?
Bulichov. Sen, Pavlin Savelev, amri-maʼrufingni qo‘y… Shurajon, sen muz tiyg‘onishga bormoqchimisan?
Shura. Ha, Antoninani kutib o‘tiribman.
Bulichov. Xo‘p… bo‘pti! Ketib qolmasang, biror besh minutdan keyin o‘zim chaqirtiraman.

Shura yugurib chiqib ketadi.

Pavlin. Bo‘yiga yetgan qizlarday qaddi-qomati toza joyiga kelipti.
Bulichov. Gavdasi yaxshi, yengilgina-yu — yuzi o‘xshamaydi. Onasi chiroylik emasdi. O‘zi juda eslik xotin edi-yu, chiroy xususida kamchiligi bor edi.
Pavlin. Bu Aleksandra Yegorovnaning yuzi allaqanday boshqacha o‘zi… Jozibadan ham mahrum emas. Onasi qayerlik edi?
Bulichov. Sibirlik. Sen — oliy hokimiyat… xudodan… kazo va kazo, deysan; xo‘sh, “Duma” nima, Duma, u qayerdan bo‘ladi?
Pavlin. Duma, chunonchi, masalan, hokimiyatning qadrini ketkazish uchun o‘sha hokimiyatning o‘zi tomonidan yo‘l qo‘yilgan bir narsa. Ko‘plar uni hokimiyatning shumlik bir xatosi, deb biladilar; lekin, muqaddas bir muassasa bo‘lgan ibodatxona ahliga bu xil so‘zlar xususida muhokama yurgizish durust emas. Buning ustiga bu nozik zamonda ruhoniylar toifasining zimmasiga odamlarning ruhlarini ko‘tarmak va ularda toju taxt va vatan muhabbatini olovlantirmak vazifasi yuklatilgan…
Bulichov. Yaxshi olovlantirdingiz, yaʼni bechora xalqni olovda yondirdingiz…
Pavlin. O‘zingizga maʼlum bo‘lsa kerakki, men o‘z ibodatxonamizning mutavallisini qiroatchilar to‘dasini ko‘paytirishiga unatdim va yana yangi solinayotgan ibodatxonaning jomi uchun muqaddas zotlarimiz nomlariga iona va hadya tariqasida mis so‘rab, general Betling bilan gaplashdim…
Bulichov. Ibodatxona jomi uchun mis bergali unamadimi?
Pavlin. Unamadi va hatto xunuk bir hazil ham qildi. Askariy muzikaning karnaylaridagi misni ko‘rgali ham toqatim yo‘q, deydi. Mana, siz, xasta va notob bo‘lganingiz vajidan, ibodatxona jomiga bir narsa iona bersangiz yaxshi bo‘lardi.
Bulichov (o‘rnidan turib). Jom ovozi bilan dardni tuzatib bo‘lmaydi.
Pavlin. Qaydan bilasiz? Fan dardning sababidan bexabar. Baʼzi bir ajnabiy xastaxonalarda dardni muzika bilan davolar ekanlar, eshitib edim. Bizda ham bir o‘t o‘chiruvchi bor, karnayi bilan ish ko‘radi…
Bulichov (kulib). Qanaqa karnay?
Pavlin. Mis karnay. Juda katta, deydilar.
Bulichov. Katta karnay bo‘lsa, tuzatar ekanmi?
Pavlin. Obdon tuzatadi, deydi! Mumkin, hurmatli Yegor Vasilevich, mumkin! Har narsaning bo‘lishi mumkin. Sirru asror ichida, kashf etilmagan behisob sirlar ichida yashaymiz. Bizning ko‘zimizga bir yorug‘lik, bir ravshanlik ko‘rinadi va shu yorug‘lik bizning aqlimizdan keladi, holbuki, u yorug‘lik bizning jismoniy ko‘zimizdagi yorug‘likdir, ruhimiz esa, ehtimol aql tufaylidan badtar xiralashadi va hatto o‘chib qoladi.
Bulichov (og‘ir nafas olib). Obbo, muncha gaping ko‘p ekan sening…
Pavlin (borgan sari avj olib). Chunonchi, masalan, Prokopiy azizlarni oling, avom tomonidan devona deb yuritilgan u zot qanday bir saodat ichida yashaydilar…
Bulichov. Sen yana amri-maʼrufga tushding-ku! Xayr endi, charchadim men.
Pavlin. Chin ko‘ngildan salomatligingizni tilayman. Kamina duogo‘yingiz… (Chiqib ketadi.)
Bulichov (o‘ng biqinini uqalay-uqalay divanning yoniga keladi va o‘zicha g‘udurlanadi). To‘ng‘iz, ibodatxonaning muqaddas mayllarini va kulchalarini yeb, toza bo‘kipti, Glafira!.. Hey…
Varvara. Nima deysiz?
Bulichov. Hech. Glafirani chaqirib edim. Oh-ho, toza yasanibsan! Qayerga bormoqchisan?
Varvara. Tuzalgan yaradorlar spektakliga…
Bulichov. Burningga oynak ham qo‘ndirding? Ko‘zning talabi, deb bekor aytasan, modaning talabi bu…
Varvara. Siz, otajon, Aleksandrani tergab qo‘ysangiz bo‘lardi, uning muomalasi jonga tegayotir, hech toqat qilib bo‘lmaydi.
Bulichov. Hammang ham yaxshisan. Bor! (G‘udurlanadi.) Chidab bo‘lmaydi. Shoshma… men bir tuzalib olay, hammangga ko‘rsataman!
Glafira. Chaqirdingizmi?
Bulichov. Ha, chaqirdim. Eh, Glaxa, muncha yaxshisan! Baquvvat, pishiq! Mening Varvaram — bir cho‘p!
Glafira (zinaga qarab olib). Baxti bor uning. Agar chiroylik bo‘lsa, siz uni ham karavotingizga tortardingiz…
Bulichov. O‘z qizimni-ya? Bilib gapir, tentak! Nima deb yotirsan?
Glafira. Bilaman nima deganimni! Shurani, xuddi yot qizday… sollot singari tortasiz…
Bulichov (hayron). Sen, Glafira, jinni bo‘lib qolibsan. Bu nima qilganing: o‘z qizimga kunlaysanmi? Sen Shura xususida unday xayollarga bora ko‘rma. Sollot singari… Xuddi qizday! Ha, sen sollotning qo‘liga tushgan ekansan-da! Xo‘sh?
Glafira. Hech tegishligi yo‘q… Joyi emas munaqa gaplarning. Nega chaqirdingiz?
Bulichov. Donatni chaqir. Shoshma! Qo‘lingni ber! Yaxshi ko‘rasanmi ishqilib? Kasal bo‘lsam ham?
Glafira (uning yoniga tiz cho‘kib). Oh, sho‘rlik boshim… Yo‘q, sen og‘rimagin. Og‘rimagin… (Qo‘lidan chiqib qochadi.)

Bulichov tundlik bilan kuladi, lablarini yalaydi. Boshini chayqaydi. Yotadi.

Donat. Omonmisiz, Yegor Vasilevich!
Bulichov. Shukur! Qani, nima topib kelding?
Donat. Yaxshi xabar topib keldim: ayiqni qamadik.
Bulichov (og‘ir nafas olib). E, bu xursandlik keltiradigan xabar emas, rashk keltiradigan xabar. Endi ayiq bilan mening ko‘nglim ochilmaydi. Daraxt kesilayotirmi?
Donat. Oz-moz. Odam yo‘q.

Ksyeniya kiradi. Yasangan. Qo‘llarida uzuklar.

Bulichov. Sen nima deysan?
Ksyeniya. Hech. Sen, Yegoriy, ayiqqa qiziqmasang bo‘lardi, sen ov qiladigan holdamiding?
Bulichov. Sen jim tur, odam yo‘q, dedingmi?
Donat. Qari chollar bilan yosh bolalargina qolishdi. Knyazga asirlardan ellik kishini yuboriptilar, lekin ular o‘rmonda ishlayolmas ekan.
Bulichov. Bo‘lmasa ular xotin-xalaj bilan ishlayolsa kerak.
Donat. Ha, bu bo‘layotir.
Bulichov. Ha, albatta… Xotin-xalaj shu topda och.
Ksyeniya. Demak, qishloqda yomon buzuqchilik boshlanayapti-da…
Donat. Nega buzuqchilik bo‘lsin, Aksinya Yakovlevna? Erkaklar hammasi qirilib ketdi, bola tug‘ish — kerak narsa. Endi bundan chiqadiki, o‘sha erkaklarni qirgan endi kelib bola yasashi kerak…
Bulichov. Shunaqa, shekilli…
Ksyeniya. Ana xolos, asirdan qanday bola tug‘ilardi. Unday desam, bardam erkak bo‘lsa… albatta…
Bulichov. Bizning xotin-xalajning esi past, shu uchun undan farzandlik bo‘lishni asir xohlamaydi ham.
Ksyeniya. Yo‘q, bizning xotinlar — eslik. Bardam erkaklarning hammasini urushga haydab ketdilar, uyda faqat… zakunchilargina qoldi…
Bulichov. Ko‘p odamni ishdan chiqardilar.
Ksyeniya. Endi qolganlar to‘qroq yashaydilar.
Bulichov. Topding!
Donat. Podsholarning qorni fuqaroga hech to‘ymaydi.
Bulichov. Nima deding?
Donat. Podsholarning qorni fuqaroga hech to‘ymaydi, deyman. O‘zimiznikilarni boqolmaymiz-u yana ikki ko‘zimiz birovlarning yerida.
Bulichov. Rost, bu rost!
Donat. Bundan boshqa nima desa bo‘ladi: nima uchun urushayotirmiz bo‘lmasa? Shunday qilib, ochko‘zligimizdan kaltak yeb yotamiz.
Bulichov. Rost aytasan, Donat! Mening “krepostnigim” Yakov ham shunday deydi; hamma baloning boshi ochko‘zlik, deydi. U o‘zi qalay?
Donat. Umi? U yomon emas. Eslik narsa.
Ksyeniya. Xo‘b topibsan esi borni! Eslik odam emas, juda qo‘rs odam.
Donat. Qo‘rsligi esi borligidan keladi, Aksinya Yakovlevna! U u yerda, Yegoriy Vasilevich, o‘ntacha askarlikdan qochgan yigitlarni to‘plab ishga soldi, balodek ishlab yotirlar. Bo‘lmasa hammasi o‘g‘irlik qilardi.
Bulichov. Yo‘q, bo‘lmaydi… Muni Mokrousov bilib qolsa — to‘palang qiladi.
Donat. Mokrousov biladi. U hatto xursand. Unga oson bo‘ldi.
Bulichov.Ehtiyot bo‘l, lekin…

Yuqoridan Zvontsov tushadi.

Donat. Shunday qilib ayiqni…
Bulichov. Ayiq — sening baxting.
Zvontsov. Ruxsat etsangiz, ayiqni Botlingga tutsak. Bilasizmi, u bizga katta yordam…
Bulichov. Bilaman, bilaman! Mayli, unga tut. Bo‘lmasa arxiyereyga tut.
Ksyeniya (kulib). Arxiyereyning ayiqqa qarab o‘q otishini tomosha qilish kerak edi!
Bulichov. Xo‘sh, men charchadim. Xayr endi, Donat! Ishlarning mazasi yo‘g‘-a? Men notoblanishim bilan ishlar ham buzila boshladi…

Donat indamasdan taʼzim qilib chiqadi.

Bulichov. Aksinya, Shurkani aytib yuborgin. Sen nimaga esankirab turasan, Andrey? Gapiraver!
Zvontsov. Men Laptev to‘g‘risida gapirmakchi edim…
Bulichov. Xo‘sh?
Zvontsov. Men eshitdimki, u ishonib bo‘lmaydigan kishilar bilan aloqa qilib, Koposov yarmarkasidagi qishloq odamlariga hukumatga qarshi gaplarni gapirgan emish…
Bulichov. Gapirma! Shu zamonda yarmarka bor emishmi? Qanday qishloq odamlari ekan? Nega hammangiz Yakovdan noliysiz?
Zvontsov. U, axir, har nima bo‘lganda ham, oilamizning bir aʼzosi emasmi?..
Yugurib Shura kiradi.

Bulichov. Har nima bo‘lganda ham… Siz uni ko‘p ham o‘zingizniki, deb bilmaysiz-ku… Mana, yakshanba kunlari ovqat qilgali ham kelmay qo‘ydi… Bor endi, Andrey… Keyin gapirib berarsan…
Shura. Yakovni yomonladimi?
Bulichov. Sening ishing emas. Qani, o‘tir. Sendan hamma dod deb yotir.
Shura. Kim u, hamma?
Bulichov. Aksinya, Varvara…
Shura. Bu hali hamma emas.
Bulichov. Men jiddiy aytaman, Shurajon.
Shura. Jiddiy gapirsang, bunday bo‘lmaydi.
Bulichov. Hamma bilan muomalang qo‘rs, hech narsa qilmaysan…
Shura. Hech narsa qilmasam, qayerdan qo‘rs bo‘laman.
Bulichov. Hech kimning gapiga kirmaysan.
Shura. Hammaning gapiga kiraman, hammaning gapiga kiraverib bezor bo‘ldim, mallavoy!
Bulichov. O‘zing mallasan, mendan badtar. Mana, men bilan ham to‘g‘ri gaplashmaysan! Seni so‘kish kerak edi-ku, ko‘ngil unamaydi.
Shura. Ko‘ngil unamasa, demak, so‘kish kerak emas.
Bulichov. Ha, muni qara! Ko‘ngil unamasa — qilma emish. Unda juda oson bo‘lar edi-ku-ya, lekin mumkin emas!
Shura. Mumkin emas, deysiz, kim mone bo‘layotir?
Bulichov. Hamma… Hamma mone bo‘layotir. Sen buni anglamaysan.
Shura. Sen o‘rgatgin, men o‘rganay, menga mone bo‘lmasinlar…
Bulichov. E, buni o‘rgatib bo‘lmaydi! Sen nima deysan, Aksinya? Nima bu, hech tinmaysan? Nima izlaysan?
Ksyeniya. Doktor keldi, undan keyin Bashkin kutib o‘tiripti. Aleksandra, ko‘ylagingni tuzat, bu qanaqa o‘tirish?
Bulichov (o‘rnidan turib). Qani, chaqir doktorni. Yotish menga zarar qiladi, yotaversam og‘irlashaman. Eh, uch endi, Shurajon! Oyog‘ing chiqmasin, ehtiyot bo‘l!
Doktor. Salom! Xo‘sh, ahvollar qalay?
Bulichov. Maza yo‘qroq. Uncha yaxshi qaramaysan, deyman, Nifont Grigorevich.
Doktor. Qani, bo‘lmasa, u uyga o‘taylik-chi…
Bulichov (uning yonida ketarkan). Sen menga eng o‘tkir, eng qimmat dorilarni ber: men do‘stim, bir ish qilib tuzalmasam bo‘lmaydi! Tuzatib yuborsang — kasalxona solib beraman, uning kattasi bo‘lsang, undan keyin bilganingni qilib yotasan…

Chiqadilar. Ksyeniya, Bashkin.

Ksyeniya. Doktor nima deydi?
Bashkin. Rak kasali, deydi, buyrakda rak bor, deydi…
Ksyeniya. Voy, xudoyim-ey! Nima balolar deydi bular!
Bashkin. Bu dard — og‘ir dard, deydi.
Ksyeniya. Ha, albatta! Har kim o‘z ishini hammadan qiyin, deb biladi.
Bashkin. Bevaqt og‘ridi! Hammayoqdan, teshilgan xaltadan yoqqanday, pul yog‘adi, gadoylar ham ming so‘mlik bo‘lishdi, bu bo‘lsa…
Ksyeniya. Hi, hi! Odamlar shunday boy bo‘lishayotirki, nimasini aytasan!
Bashkin. Dostigayev shunday semiriptiki, tugmasini solmay yuradigan bo‘pti, gapirsa faqat mingdan gapiradi. Yegor Vasilevichning bo‘lsa, shu tobda, miyasini bir pardaga o‘xshagan narsa bosayotir. Tunov kun — men, deydi, asl ishning ko‘chasiga ham kirganim yo‘q, deydi. Bu nima degani?
Ksyeniya. Voy, men ham sezayotirman: allaqanday xunuk gaplarni qiladi.
Bashkin. U, axir, sen bilan opangning puliga kattalik qiladi-ku. Ko‘paytirishi kerak emasmidi?
Ksyeniya. Adashganman men, Mokey, allaqachonlar bildimki, adashganman. Prikazchikka erga tegdim-u, bilib tegmadim. Senga tekkan bo‘lsam, yaxshi kun kechirar edim! U bo‘lsa… e, xudoyim-ey! Juda aynigan odam! Uning qo‘lida nima kunlarni ko‘rmadim. O‘ynashdan qiz topib, yana uni mening yelkamga mindirib qo‘ydi. Yaramas, past odamni kuyov qildi… Qo‘rqaman men, Mokey Petrovich. Bu kuyov bilan Varvara meni davlatdan quruq qoldirib, bor-yo‘g‘imni shilib, gadoylik ko‘yiga solishadi…
Bashkin. Har narsa mumkin. Urush vaqti! Urushda na sharm-hayo bo‘ladi, na rahm-shafqat!
Ksyeniya. Sen bizning eski xizmatchimizsan, seni odam qilgan mening otam, sen mening to‘g‘rimda o‘ylagin…
Bashkin. O‘ylab yotirman… (Zvontsov kirib kela boshlaydi.)
Zvontsov. Xo‘sh, doktor keldimi?
Ksyeniya. Yo‘q, u uyda.
Zvontsov. Mokey Petrovich, movut nima bo‘ldi?
Bashkin. Betling olgali unamaydi.
Zvontsov. Unga qancha berish kerak o‘zi?
Bashkin. Eng kami biror besh ming…
Ksyeniya. A, o‘g‘ri-ey! O‘zi tag‘in keksa chol-a!
Zvontsov. Janna orqalimi?
Bashkin. Ha, o‘sha belgilangan tartib bilan.
Ksyeniya. Besh ming! Nimaga bu? A?
Zvontsov. Hozir pulning qadri yo‘q.
Ksyeniya. Birovning cho‘ntagida bo‘lsa-da…
Zvontsov. Qaynota rozimi?
Bashkin. Men mana shuni bilgani keldim-da…
Doktor (chiqib kelib, Zvontso vning qo‘lidan ushlaydi). Xo‘sh, gap shuki…
Ksyeniya. Voy, bizni bir sevintirsangiz-chi…
Doktor. Kasalning mumkin qadar ko‘p yotishi kerak. Har qanday ish, besaranjomliklar, xafa bo‘lishlar — unga juda yomon, zararlik. Ishqilib, tinchlik, xotirjamlik! Undan keyin… (Zvontso vning qulog‘iga shivirlaydi.)
Ksyeniya. Nega menga aytmaysiz? Men xotiniman-ku?
Doktor. Baʼzi bir xususlarda xonimlar bilan gaplashuv yaramaydi. (Yana pichirlab gapiradi.) Bugun kechqurun qilamiz.
Ksyeniya. Nima qilmoqchisiz?
Doktor. Konsilium, yaʼni doktorlar kengashi.
Ksyeniya. Voy, sho‘rim…
Doktor. Uning qo‘rqinchli joyi yo‘q. Xo‘p, xayr bo‘lmasa! (Chiqib ketadi.)
Ksyeniya. Muncha qo‘rs bu odam… Uni o‘chsin! Besh minutda besh so‘lkavoy oladi. Bir soatda 60 so‘m… Buni qarang!
Zvontsov. Operatsiya qilish kerak, deydi.
Ksyeniya. Yorishmi? Yo‘q, bu bo‘lmaydi! Yorishga men yo‘l qo‘ymayman…
Zvontsov. Menga qarang, bu nodonlik bo‘ladi! Xirurgiya, yaʼni jarrohlik — bu bir ilm…
Ksyeniya. Ilming boshingdan qolsin! Tuzukmi! Sen ham menga dag‘al gapiradigan bo‘lding…
Zvontsov. Men sizga nazokat qoidalarini o‘rgatayotganim yo‘q, sizning nodonligingizni aytayotirman…
Ksyeniya. Sen o‘zing ham juda alloma bo‘lib ketganing yo‘q!

Zvontsov qo‘l siltab yiroqlashadi. Glafira yugurib o‘tadi.

Ksyeniya. Qayerga?
Glafira. U uydan chaqirdilar…

Ksyeniyau bilan birga eri yoniga kirib ketadi.

Zvontsov. Qaynota bevaqt kasal bo‘ldi.
Bashkin. Rost, yaxshi bo‘lmadi. Shunday zamon keldiki, esli odamlar, xuddi nayrangboz singari, havodan pul topayotirlar…
Zvontsov. Ha, albatta, undan keyin inqilob bo‘lishi aniq.
Bashkin. U menga maʼqul emas. Beshinchi yilda bir bo‘ldi. Hech narsa chiqmaydi.
Zvontsov. Beshinchi yilda inqilob emas, bir to‘palang bo‘ldi. U vaqtda dehqonlar bilan ishchilar uylarida edilar. Endi ular urush maydonida. Endigi inqilob to‘ralar, gubirlar, vazirlarga qarshi bo‘ladi.
Bashkin. Unday bo‘lsa — bersin xudo! To‘ralar fuqaroning badaniga, xuddi kanaday yopishgan, uzib olib bo‘lmaydi…
Zvontsov. Oq podshoning ishga yaramasligi kunday ravshan bo‘lib qoldi.
Bashkin. Kupetslar orasida ham shu gap bor. Allaqanday bir qishloqi podshoning xotini tasarruf qiladi, deydi.

Varvara zinada quloq solmoqda.

Zvontsov. Rost. Grigoriy Rasputin degan odam.
Bashkin. Jodugarlik bu! Ishongim kelmaydi.
Zvontsov. O‘ynash bo‘lsa-chi? Unga nima deysiz?
Bashkin. Bu ham cho‘pchakka o‘xshaydi. Podshoning xotiniga generallar qahatmidi?
Varvara. Yo‘q yerdagi gaplarni gapirayotirsiz?
Bashkin. Hamma shuni gapiradi, Varvara Yegorovna, har qalay, mening fikrimcha, podsho bo‘lmasa bo‘lmaydi.
Zvontsov. Petrogradda o‘tirgan podsho emas, fuqaroning miyasiga kirib o‘tirgan podsho. Spektakl tamom bo‘ldimi?
Varvara. Boshqa kunga qoldirildi, allaqanday tergovchi kelib: “Kechqurun yaradorlar keladi”, dedi. Ularga joy yo‘q emish.
Glafira. Mokey Petrovich, sizni chaqirayotirlar.

Bashkin stol ustida issiq kartuzini qoldirib, ketadi.

Varvara. Nega sen bu bilan sir otishasan? O‘zing bilasanki, bu odam bizdan gap olib, oyimga yetkizadi! Shu kartuzni o‘n yildan beri kiyadi. Bu — mumsik! Yag‘iri chiqib ketipti. Hayronman, nega sen bu o‘g‘ri bilan…
Zvontsov. E, qo‘ysang-chi! Men mundan Betlingga pora berish uchun qarz so‘ramoqchiman…
Varvara. Men, axir, senga aytmoqchimanki, u ishlarning hammasini Janna orqali, Liza Dostigayev eplaydi, deb! Unda arzon ham tushadi…
Zvontsov. Yelizavetta seni yomon tushiradi…
Ksyeniya (erining uyidan turib). Bir ish qilib unating muni: tek yotsin! Hadeb yuradi, zo‘r berib Mokeyni so‘kadi… Ey, xudoyim!..
Zvontsov. Borsang-chi sen, Varya…
Bulichov (uzun chopon kiygan, oyog‘ida kigizli tufli.) Xo‘sh, qani: yana nima deysan? Urush yomonmi?
Bashkin (uning ketidan kelarkan). Kim bir narsa deydi?
Bulichov. Kim uchun yomon?
Bashkin. Biz uchun.
Bulichov. “Biz” deganing kim? Sen o‘zing aytasanki, urush orqasida odamlar million-million pul topishayotir. Xo‘sh?
Bashkin. Demak… xalq uchun yomon…
Bulichov. Xalq deganing — qishloq odami, unga baribir: xoh yashasin, xoh o‘lsin, mana sen aytgan haqiqat.
Ksyeniya. Jahling chiqmasin, deyman! Senga zarar qiladi…
Bashkin. Nega unday deysiz? Shu haqiqat bo‘ldimi?
Bulichov. Asl haqiqat, deysanmi? Mana shu — asl haqiqat. Men rostini aytaveraman: mening ishim — pul topish, qishloq odamining ishi — g‘alla yetkazib berish, mol sotib olish. Bundan boshqa haqiqat bormi?
Bashkin. Bu-ku, albatta, shunda-ya, lekin shunda ham…
Bulichov. Xo‘sh, gapir: “Shunda ham” deganing nima endi? Mening davlatimni o‘g‘irlagan vaqtingda nima o‘ylaysan o‘zing?
Bashkin. Nega meni xo‘rlaysiz?
Ksyeniya. Hoy, Varya, nimaga qarab turasan, axir? Tinchitsang-chi otangni. Tinch yotmasa bo‘lmaydi.
Bulichov. Sen hali xalqni o‘ylaysanmi?
Bashkin. Yana tag‘in ko‘pchilik oldida xo‘rlaysiz! O‘g‘irlagan emish! Buni isbot qilish kerak!
Bulichov. Isbot qilib o‘tirish kerak emas. Hamma biladiki, o‘g‘rilik — qonunga sig‘adigan ish. Seni xo‘rlash ham darkor emas. Xo‘rlash bilan sen tuzalmaysan, balki badtar bo‘lasan. O‘g‘rilik qilgan ham sen emassan, pul o‘zi o‘g‘rilik qiladi. U o‘zi kattakon o‘g‘ri.
Bashkin. Munaqa gaplarni faqat Yakov Laptev gapirardi.
Bulichov. Hali ham o‘sha gapirayotir. Bo‘pti, chiq endi, Betlingga pora bermanglar. Hali ham juda ko‘p oldi; kafaniga ham, tovutiga ham yetadi — beimon cholning. Siz nega yig‘ildingiz bu yerga — nima ishingiz bor?
Varvara. Hech bir ishimiz yo‘q.
Bulichov. Hech gap ham yo‘q. Unday bo‘lsa, o‘z ishingizga boringiz. O‘z ishingiz bordir-ku? Aksinya, buyurgin, mening uyimni jindak shamollatishsin. Juda havosi buzildi, achchiq dorilarning hidi bosib ketgan. Ha, undan keyin Glafiraga aytgin, klyukva kvasidan olib kelsin.
Ksyeniya. Senga kvas yoqmaydi-ku?
Bulichov. Bor, bor! Nima yoqadi, nima yoqmaydi — o‘zim bilaman.
Ksyeniya (chiqarkan). Bilsang edi…

Hamma chiqadi.

Bulichov (qo‘li bilan stolga tayangani holda uning tegrasini aylanadi. Oynaga qarab turib, tovushini to‘la — deyarlik chiqarib so‘zlanadi). Ishing yomon, Yegor, afting ham o‘zi, birodar… sira o‘zingnikiga o‘xshamaydi!
Glafira (patnisda bir stakan suv bilan). Mana, sut.
Bulichov. Mushukka ber uni. Menga kvas ber. Klyukva kvasidan.
Glafira. Sizga kvas berishga ruxsat etmaydilar.
Bulichov. Ular ruxsat etmaydi, lekin sen olib kelaver. Shoshma! Sen nechuk o‘ylaysan: men o‘lamanmi?
Glafira. Bekor gap, o‘lmaysiz.
Bulichov. Nega?
Glafira. Ishonmayman.
Bulichov. Ishonmaysan? Yo‘q, azizim, mening ishim yomon! O‘zim bilaman: juda yomon!
Glafira. Men ishonmayman.
Bulichov. Qaysarsan, qani, kvasdan ber! Araq tomizib ichaman… U foydalik narsa. (Bufetga tomon boradi.) Berkitib qo‘yipti, laʼnatilar. Cho‘chqa bolalari! Saqlaganlari-da. Xuddi bandiga o‘xshayman. Qamalgan hisobida…

Parda.$kitap$, 1374) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yegor-bulichov', 'uz', 1, $kitap$Ikkinchi parda$kitap$, $kitap$Bulichovning mehmonxonasi. Burchakda, kichkinagina dumaloq stol tegrasida Zvontsov bilan Tyatin o‘tiradilar. Stolda may shishasi.

Zvontsov (papiros tutashtirib). Uqdingmi?
Tyatin. Insof yuzasidan aytganda, Andrey, u menga yoqmaydi.
Zvontsov. Puli-chi, puli yoqadimi?
Tyatin. Afsuski, puli yoqadi.
Zvontsov. Kimni ayaysan bo‘lmasa?
Tyatin. O‘zimni, albatta…
Zvontsov. Xo‘p odamni ayar ekansan!
Tyatin. Harholda, birodar, o‘zimning birdan-bir do‘stim — yana o‘zim bo‘laman.
Zvontsov. Sen faylasuflik qilmasdan o‘ylasang bo‘lardi.
Tyatin. O‘ylab yotibman. U erka o‘sgan qiz, u bilan umr qilish qiyin bo‘ladi.
Zvontsov. Unda ajralasan-ketasan.
Tyatin. Pul yana o‘ziga qoladi-da…
Zvontsov. Biz shunday qilamizki, pul senda qoladi. Shurkani men o‘zim yo‘lga solaman.
Tyatin. Insof bilan aytganda…
Zvontsov. Shunday qilib, uni erga berishga oshiqadilar-u qalinini ko‘paytiradilar.
Tyatin. Toza topibsan-da, lekin! Qalini qancha bo‘ladi?
Zvontsov. Ellik ming…
Tyatin. So‘mmi?
Zvontsov. Tugma.
Tyatin. Rostmi?
Zvontsov. Ammo sen menga o‘ntalik veksel berasan.
Tyatin. O‘n minglikmi?
Zvontsov. Yo‘q, o‘n so‘mlik. Esi past!
Tyatin. Ko‘p bu…
Zvontsov. Unday bo‘lsa, bu suhbatni to‘xtatamiz.
Tyatin. Bu gaplaring… hazil emasmi?
Zvontsov. Pul ustida ahmoq odamlargina hazillashadi…
Tyatin. Ammo-lekin… ajoyib maslahat topibsan.

Dostigayev kiradi.

Zvontsov. Men shunga xursandmanki, sen o‘zing ham uncha-muncha tushunib qolding. Sen proletardan chiqqan bir ziyolisan, bu og‘ir kunlarda senga…
Tyatin. Ha, ha, albatta! Men endi sudga jo‘nayin.
Dostigayev. Stepasha, nega taʼbing xira?
Zvontsov. Biz Rasputindan gapirib o‘tirgan edik.
Dostigayev. Toleini aytaman-a? Sibirdan kelgan oddiy bir qishloqi katta ruhoniylar, vazirlar bilan hamtovoq bo‘lishsa! Yuz minglab pullarni o‘ynatsa! O‘n mingdan kam porani olmasa! Juda ishonchli joydan eshitdim: o‘n mingdan kam bo‘lsa, olmas ekan! Nima ichayotirsiz? Burgon mayimi? Bu o‘tkir narsa, ovqatdan keyin ichish kerak edi, e, madaniyatsiz xalq!
Zvontsov. Xo‘sh, qaynotangizni topdingizmi?
Dostigayev. Uni topish nega kerak? U hech yerga qochgani yo‘q. Sen, Stepasha, menga ham bitta stakan keltirsang bo‘lar edi.

Tyatin shoshilmasdan chiqib ketadi.

Dostigayev. Bulichov to‘g‘risiga kelsak, gapning rosti, uning ko‘rinishi yomon. Og‘ir holda shu tobda…
Zvontsov. Mening fikrimcha ham, u endi…
Dostigayev. Ha, ha! Shunaqa. Undan keyin o‘zi ham o‘limdan juda qo‘rqadi, shu uchun o‘lmay qolmaydi. Sen ham shu jihatdan boxabar bo‘lib tur. Bu zamonda og‘izni ochib o‘tirish bo‘lmaydi, ikki qo‘lni belga qo‘yib turish yaramaydi. Davlat binosini, har tomondan cho‘chqalar kelib, ag‘darish harakatida, inqilob bo‘lishini gubernatorning o‘zi ham biladi…
Tyatin. Yegor Vasilevich ovqat uyiga chiqdi.
Dostigayev (stakanni olib). Rahmat, Stepasha! Ovqat uyiga chiqdi, dedingmi? Biz ham o‘sha yerga o‘taylik.
Zvontsov. Sanoatchilar, aftidan, o‘z rollarini yaxshi tushunadilar…

Varvara bilan Yelizavyeta kirib kelishadi.

Dostigayev. Maskov sanoatchilarimi? Ular tushunmasa, kim tushunadi!
Elizavyeta. Bular bu yerda bemalol ichishib, kayf qilib o‘tiripti, u yerda bo‘lsa, Bulichov shunday so‘kinayotirki, gap eshitib bo‘lmaydi!
Dostigayev. Nega Amerika hadeb gullaydi? Sababi shuki, u yerda hukumat tepasida xo‘jayinlarning o‘zlari o‘tiradi…
Varvara. Janna Betlingova Amerikada oqsoch xotinlarning avtomobilda bozorga qatnashlariga astoydil ishonadi.
Dostigayev. Albatta, mumkin. Faqat, ehtimolki… yolg‘on bo‘lsa. Xo‘sh, Varvara, sen hali ham askariy odamlar bilan o‘ralashasanmi? Podpolkovnik bo‘lging keladimi?1
Varvara. Yeyilib ketgan gaplar! Xo‘sh, Tyatin, siz nima to‘g‘risida o‘ylanayotirsiz?
Tyatin. Shunday… o‘zimcha… bekor…
Elizavyeta (oyna oldida). Kecha Janna menga bir ajoyib latifa aytib berdiki, xuddi pand bergan gulday!
Dostigayev. Qani, qani, eshitaylik-chi?
Elizavyeta. Erkaklar oldida aytib bo‘lmaydi!
Dostigayev. Yaxshi gul ekan!

Varvara Yelizaveta qulog‘iga bir narsa deydi.

Elizavyeta. Hoy, er! Shishaning quyqumini yalagancha o‘tirasanmi bu yerda?
Dostigayev. Kimga xalaqit berayotirman?
Elizavyeta (Tyatinga). Siz, Styopochka, muqaddas kitobning mana bu oyatini bilasizmi: “Ollohning rahmatiga bo‘lur ul erkim, fosiqlar suhbatiga yurmasa va gunoh ko‘chalariga kirmasa”?
Tyatin. Ha, shunday bir narsani xotirlayman…
Elizavyeta (uning qo‘lidan oladi). Mana bular hammasi o‘sha gunohkor fosiqlar-u, siz oy, sevgi va boshqa shu singari narsalarni axtaruvchi mo‘mingina bir yigitsiz — shunday emasmi? (Olib chiqib ketadi.)
Dostigayev. Ha, laqma!
Varvara. Vasiliy Yefimovich, onam bilan Bashkin Melaniya xolamni chaqirdilar.
Dostigayev. So‘fiy xolangnimi? U hadik qilsa bo‘ladigan darrandalardan! U Dostigayev va Zvontsovlar shirkatiga qarshi, u muni xohlamaydi! U Kseniya Bulichova va Dostigayev shirkati bo‘lsin, deydi…
Zvontsov. U dastmoya qilib bergan pullarini ham qaytarib so‘rashi mumkin.
Dostigayev. Melaniyaning qancha puli bor o‘zi? Yetmish mingmi?
Zvontsov. To‘qson ming.
Dostigayev. Harholda oz mablag‘ emas! O‘z pulimi yo monastirnikimi?
Zvontsov. Muni qaydan bilaman?
Dostigayev. Bilish mumkin. Hamma narsani bilish mumkin! Mana, nemislarni ol: ular urush maydonidagi askarlarimizning adadinigina emas, ularning har birida nechta bit borligini ham biladilar.
Varvara. Siz jiddiyroq bir narsa desangiz bo‘lardi.
Dostigayev. Sevimli Varyusha, karmoningdagi pulning hisobini bilmasang, na oldi-sotti qilib bo‘ladi, na urush. Melaniyaning pulini mana bu yo‘l bilan bilish mumkin. Sekleteya Poluboyarinova degan bir xonim bor. U Nikandr hazratning tungi bedorliklariga sherik; hazrat bo‘lsalar pul degan narsani, kimniki bo‘lsa bo‘lsin, yaxshi ko‘radilar. Undan tashqari, yeparxiya idorasida bir odam bor, lekin uni zapasga saqlaymiz. Sen, Varyusha, o‘sha Boluboyarinova bilan gaplashuvni bo‘yningga ol, agarda pul monastirniki bo‘lib chiqsa bormi, undan narisini o‘zing bilasan! Shoshma, hali mening go‘zalim qayerga yo‘qoldi?
Glafira. Ovqat uyiga chiqasizlar ekan.
Dostigayev. Hozir. Xo‘sh, qani, ketdikmi?
Varvara (go‘yoki etagi kursiga ilashib qolganday). Andrey, chiqarishib yuborsang-chi! Sen unga ishonasanmi?
Zvontsov. Ahmoq bormidi?
Varvara. Qanday muttaham narsa ekan bu! Xolam to‘g‘risida topgan maslahatim chakki emas. Tyatinni qanday qilamiz?
Zvontsov. Uni o‘zim yo‘lga solaman.
Varvara. Tezroq bo‘lish kerak…
Zvontsov. Nega?
Varvara. Ko‘mgandan keyin, axir, ko‘p kutishga to‘g‘ri kelmaydimi? Otamning yuragi ham sust… Undan keyin, men bilgan boshqa sabablar ham bor.

Chiqadilar. Qarshilaridan Glafira kirib keladi. Ularga xitlik bilan qarab qoladi, so‘ngra stoldan idishlarni yig‘adi. Laptyev kiradi.

Glafira. Kecha seni qamalgan, deb eshitgan edim.
Laptyev. Yo‘g‘-e? Ehtimol, noto‘g‘ri gapdir.
Glafira. Hali ham hazilni qo‘ymaysan.
Laptyev. Yegani hech narsa yo‘q, ko‘ngil o‘lgur toza shod!
Glafira. Hazil-hazil bilan boshing ketmasin.
Laptyev. Yaxshi hazil bo‘lsa — urmaydilar, balki maqtaydilar. Demak, men yaxshi hazilga go‘sht oshayman, yomon hazilga musht oshayman…
Glafira. Ha, sayra, maynam, sayra! U yerda, Shuraning yonida Tonka Dostigayev o‘tiripti.
Laptyev. E, qo‘y: uning keragi yo‘q!
Glafira. Shuraning o‘zini shu yerga chaqiraman shekilli?
Laptyev. Topding! Bulichov qalay?
Glafira (achchiqlanib). Nega uni Bulichov deysan? Sening otaxo-ning-ku!
Laptyev. Qo‘ying, Glasha xola, achchiqlanmang!
Glafira. Uning ahvoli og‘ir.
Laptyev. Og‘ir! Shoshma, shoshma! Mening eng yaqin o‘rtoqlarim och o‘tirishipti, Glasha xola, ikki pudgina, iloji bo‘lsa, biror qop un topib berolmaysanmi?
Glafira. Nima qilay: senga deb xo‘jayinlarimnikidan o‘g‘irlab beraymi?
Laptyev. Axir, bir bo‘layotgan ish emas-ku! Baribir, ilgari ham qilgansan bu gunohni, gunohi mening bo‘ynimda! Bechora bolalarning qorni o‘lguday och! Bu dargohda qilgan xizmatlaring uchun senga tegadigan haq xo‘jayinlarga tegadiganidan ortiq bo‘lishi kerak.
Glafira. Munaqa afsonalaringni ko‘p eshitganman! Ertaga erta bilan Donatga un jo‘natadilar, bir qop o‘shandan olarsan. (Chiqadi.)
Laptyev. Ha, rahmat! (Divanga o‘tirib, juda qattiq — ko‘zidan yosh chiqquncha esnaydi, so‘ngra ko‘zini artib, u yoq-bu yoqqa qaraydi.)
Ksyeniya (so‘zlanib kiradi). Ajina isiriqdan qochganday qochishadi…
Laptyev. Omonmisiz?
Ksyeniya. Voy, o‘lay! Hoy, bu yerda nima qilib o‘tiribsan?
Laptyev. O‘tirmasdan yursam bo‘larmidi?
Ksyeniya. Izlaganda hech qaydan topilmaysan, izlamaganda shunaqa birvarakaysiga oyoq ostidan chiqib qolasan! Xuddi bekinmachoq o‘ynaganday. Otaxoning og‘rib yotipti, sen bo‘lsang hech parvo qilmaysan…
Laptyev. Men ham kasal bo‘laymi yo‘qasa?
Ksyeniya. Siz hammangiz jinni bo‘libsiz, boshqalarni ham jinni qilasiz. Hech narsa tushunib bo‘lmaydi! Mana endi oq podshoni ham, Pugachev singari, qafasga qamamoqchi emishlar. Xo‘sh, dono yigit, yolg‘onmi bu gaplar?
Laptyev. Mumkin, har narsaning bo‘lishi mumkin!
Glafira. Aksinya Yakovlevna, bir nafasga.
Ksyeniya. Yana nima deysiz? Bir nafas tinim yo‘q… E, xudo… (Chiqadi.)
Shura (yugurib kiradi). Omonmisan?
Laptyev. Ha, Shurochka! Men Maskovga ketayotirman, pulim yo‘q, bir ilojini qilgin!
Shura. Mening o‘ttiz so‘m pulim bor, xolos.
Laptyev. Ellik so‘m bo‘lsaydi-a?
Shura. Topaman.
Laptyev. Kechqurun, poyezd vaqtigacha? Bo‘ladimi?
Shura. Ha. Menga qara, inqilob bo‘ladimi?
Laptyev. Ha, boshlanib ketdi-ku! Nima balo, gazet o‘qimaysanmi?
Shura. Gazetga tushunmayman men.
Laptyev. Tushunmasang, Tyatindan so‘ra.
Shura. Yakov, insof bilan ayt, Tyatin qanaqa odam?
Laptyev. Ana, xolos! Sen, axir, yarim yildan beri har kun ko‘rishib turasan-ku.
Shura. Nomuslik odammi?
Laptyev. Ha… durust, nomuslik.
Shura. Nega chuchmallanib aytasan?
Laptyev. Bo‘shang narsa. Taʼbi tirriqroq. Bir narsadan ozurdami, deyman.
Shura. Nimadan?
Laptyev. Dorilfununning ikkinchi sinfidan haydaptilar. O‘z akasiga mirzalik qiladi, akasi bo‘lsa…
Shura. Nima, Zvontsov yaramas odammi?
Laptyev. Liberal ham kadet, ular umuman yaramas odamlar bo‘ladi. Pulni sen Glafiraga topshirgin, u menga yetkazadi.
Shura. Glafira bilan Tyatin senga yordam qilishadimi?
Laptyev. Nima xususda?
Shura. Go‘llikni qo‘y, Yashka! O‘zing bilasan. Men ham yordam qilmoqchiman, bildingmi?
Laptyev (hayron bo‘lib). Nima bo‘ldi senga, qizgina? Endi uyqudan uyg‘ondingmi?
Shura (achchiqlanib). Meni xo‘rlay ko‘rma! Ahmoqsan sen!
Laptyev. Ehtimol, ahmoqdirman, lekin harholda men seni anglamoq istar edimki…
Shura. Varvara kelayotir.
Laptyev. Men uni ko‘rgim yo‘q.
Shura. Ketdik bo‘lmasa… Tez.
Laptyev (qo‘lini uning yelkasiga tashlab). Chinakam, senga nima bo‘ldi?

Chiqib, eshikni berkitadilar.

Varvara (eshik qulfining sharaqlaganini eshitadi, eshikka yaqin keladi, qabzasini aylantirib ko‘radi). Hi, Glafiramisan? (Pauza.) Birov bormi u yoqda? Qiziq… (Tezgina chiqib ketadi.)

Shura Dona tni yetaklab kiradi.

Donat. Hoy, Shurajon, qayerga sudraysan meni?..
Shura. To‘xta! Aytib ber menga: otamni shaharda izzat qiladilarmi?
Donat. Boy odamni har qayda izzat qiladilar. Sho‘xliging qolmaydi sira…
Shura. Izzat qiladilarmi yo qo‘rqadilarmi?
Donat. Qo‘rqishmasa, izzat qilisharmidi?
Shura. Nimaga yaxshi ko‘radilar?
Donat. Yaxshi ko‘radilar? Unisini bilmayman.
Shura. Yaxshi ko‘rganlarni bilasanmi?
Donat. Unimi? Qaydam? Izvoshchilar uni yaxshi ko‘rishadirganga o‘xshaydi, nega desang, u izvoshga baholashmasdan tushar ekan-da, so‘raganlarini berar ekan. Izvoshchi xalqi shunaqa: biri-biriga aytadi-yu shu bilan…
Shura (er tepinib). Masxara qilayotirsanmi?
Donat. Nega? Men haq gapni aytayotirman.
Shura. Sening feʼling aynipti. Sen butun boshqa odam bo‘lib qolibsan!
Donat. E, bizga boshqa odam bo‘lish qayoqda? Vaqtim o‘tgan mening.
Shura. Otamni maqtagan o‘zing eding.
Donat. Uni yomonlaganim ham yo‘q. Har kim o‘z qadricha…
Shura. Hammangiz yolg‘onchisiz!
Donat (boshini quyi egib, qattiq nafas olib). Achchig‘ing kelmasin, achchiq bilan hech narsa uqtirolmaysan.
Shura. Bor, yo‘qol! Menga qara, Glafira… Birov kelayotganga o‘xshaydi… (Eshik pardasiga berkinadi.)

Alyeksyey Dostigayev kiradi; olifta, bo‘qoq, shim, isves (shved) kurtkasi; hammayog‘i qayish bilan karmon.

Alyeksyey. Borgan sari ochilayotirsizmi, deyman, Glasha?
Glafira (qovog‘i soliq). Xush yoqadigan gaplar…
Alyeksyey. Ammo menga xush yoqmaydi. (Glafiraning yo‘lini to‘sadi.) O‘zimniki bo‘lmasa, har qanday yaxshi narsani ham yoqtirmayman.
Glafira. Yo‘l bering, yaxshi yigit…
Alyeksyey. Marhamat qiling. (Bir esnab olib, soatiga qaraydi.)

Antonina kiradi, bir oz keyin — Tyatin.

Shura. Sen, aftidan, oqsoch xotinlarga ham xushomad qila berasan?
Antonina. Munga baribir: baliqlarga ham xushomad qila beradi.
Alyeksyey. Oqsoch xotinlarning kiyimlarini yechib qo‘ysang, tannoz oyimlardan qolishadigan joyi yo‘q.
Antonina. Eshitayotirsanmi? Bu endi, qachon ko‘rsang, shunday gaplarni gapiradigan bo‘liptiki, eshitgan odam buni urush maydoniga borgan, demaydi, buzuqxonada yashagan, deydi…
Shura. Bu ilgari ham shunaqa erinchoq narsa edi-ku, lekin so‘zga muncha dadil emas edi.
Alyeksyey. Men ishga ham dadilman.
Antonina. Voy, muning yolg‘on aytishini-ey! Bu, qo‘rqoq, juda yomon qo‘rqoq. Birorta o‘gay ona yo‘ldan urmasin, deb shunaqa qo‘rqadiki!
Alyeksyey. Buncha to‘qiysan! Esi past qiz!
Antonina. Undan keyin, o‘lgudek ochko‘z! Bilasanmi, xunuk gap gapirmaydigan, birorta kuningga deb unga bir so‘mu yigirma tiyin bersam, shuni oladi.
Alyeksyey. Tyatin! Antonina sizga yoqadimi?
Tyatin. Ha, juda.
Shura. Men-chi?
Tyatin. Gapning rostini aytsammi..
Shura. Ha, albatta, rostini!
Tyatin. Siz uncha yoqmaysiz.
Shura. Shundaymi? Rostmi?
Tyatin. Ha.
Antonina. Ishonma! U xuddi oriyat haqida gapirganday qilib aytdi.
Alyeksyey. Siz, Tyatin, Antoninaga uylansangiz bo‘lar edi. U mening jonimga tekkan…
Antonina. Uning o‘chkur! Tur, yo‘qol! Bo‘g‘oz bo‘lgan kirchi xotinga o‘xshaysan.
Alyeksyey (uning belidan quchoqlab). Oh, qanday begoyim! Dimog‘ingizni munchalar minora aylamaygaysiz, taqsirim.
Antonina. Yo‘qol, deyman!
Alyeksyey. Jonim bilan. (U bilan o‘yinga tushadi.)
Shura. Men, balki, sizga sira yoqmasman, Tyatin?
Tyatin. Nega siz meni bilmakchi bo‘lasiz?
Shura. Kerak. Qiziqaman.
Alyeksyey. Sen nega imillaysan? U o‘zi senga tegaman, deb olib ketayotir. Shu topda hamma qizlar urush qahramonlariga tegib, tul qolishni orzu qiladilar. Nega desang: payogi, shuhrati, nafaqasi bor.
Antonina. U o‘zi shu gapi bilan qoyil qildim, deb o‘ylaydi!
Alyeksyey. Ketdim endi. O‘z yo‘limga, Tanya, eshik oldigacha uzatib qo‘y meni.
Antonina. Xohlamayman!
Alyeksyey. Keraging bor menga. Jiddiy aytaman, yur!
Antonina. Bo‘lsa-mo‘lsa bir bemaʼni gapdir.
Shura. Tyatin, siz haqqoniy odammisiz?
Tyatin. Yo‘q.
Shura. Nega?
Tyatin. Zararlik.
Shura. Modomiki, shunday deysiz, demak, haqqoniy odam ekansiz. Xo‘sh, endi darhol javobini bering: menga uylaning, deb sizga kengash beruvchilar bo‘ldimi?
Tyatin (papirosini cheka-cheka, tixir qilibroq). Bo‘ldi.
Shura. Bu maslahatning yaramasligini o‘zingiz bilasizmi?
Tyatin. Bilaman.
Shura. Ha, siz… Kutmagan edim, lekin! Men o‘ylagan edimki, siz…
Tyatin. “Yomon odam”, deb o‘ylagan bo‘lsangiz kerak?
Shura. Yo‘q, siz… juda yaxshi ekansiz! Balki, biz ayyordirmiz, shundaydir? O‘zingizni haqqoniy ko‘rsatadigandirsiz? Mening boshimni aylantirish uchun.
Tyatin. Bu narsa mening qo‘limdan kelmaydi. Siz — eslik, uziqora, sho‘x qizsiz; xuddi otangizga o‘xshaysiz. Gapning rosti, men sizdan qo‘rqaman ham. Yegor Vasilevichga o‘xshab sariqsiz. O‘t o‘chiruvchilarning mashʼali singari.
Shura. Sizga, Tyatin, yo ofarin o‘qish kerak, yo bo‘lmasa muncha ayyorligingizga tan berish kerak…
Tyatin. Sizning yuzingiz ham allanechuk — hech kimda ko‘rilmaydigan yuz…
Shura. Yuz to‘g‘risidagi bu so‘zlar, haligi kaltak zarbasini yumshatish uchun bo‘lsa kerak. Yo‘q, siz ayyor odamsiz!
Tyatin. Xohlaganingizni o‘ylang. Meningcha, siz, albatta, bir yomon ish qilib qo‘yasiz! Men bo‘lsam, bir xil aybdor kuchuklarga o‘xshab, oyog‘imni yuqori ko‘tarib yotishga o‘rganganman, bilsangiz…
Shura. Aybdor, deysiz, ayblari nima?
Tyatin. Bilmayman, ayblari shuki, o‘zlari kuchuk bola, undan keyin tishlari yo‘q, birovni tishlay olmaydilar.
Antonina (kirib keladi). Anovi tentak Alyosha qulog‘imni shunday yomon buradiki, xuddi o‘t chiqib ketdi, dedim. Kisovurga o‘xshab bor pulimni shilib oldi! Bu bola ichkilikka berilib rasvo bo‘ladi, bu turgan gap! U bilan siz shunaqa — hech narsaga yaramaydigan “kupets” bolalarimiz. Sen kuladigandirsan?
Shura. Tonya, muni yomonlab men senga nima degan bo‘lsam, hammasini unut!
Antonina. Tyatin to‘g‘risidami? Nimalar deb eding? Esimda yo‘q mening.
Shura. Uning menga uylanmakchi bo‘lib yurganini.
Antonina. Muning nimasi yomon?
Shura. Pul uchun.
Antonina. Ha, durust! Bu, lekin, hayvonlikdan boshqa narsa emas, Tyatin!
Shura. Essizki, sen men bergan savollarga muning qanday javoblar berganini eshitmading.
Antonina. Varumniki singari so‘zlardir. Shubertning “Varum”i esingda bormi?
Tyatin. Rostdan Shubertnikimi?
Antonina. Varum marabu degan qushga juda o‘xshaydi, u qush juda tund narsa bo‘ladi, o‘zi… Afrikada yashaydi.
Shura. Nimalarni to‘qib yotirsan?
Antonina. Mening vahimalik narsalarga borgan sari havasim ortadi. Vahimalikki bo‘ldi, zerikmaysan kishi. Qorong‘i-zimistonda o‘tirib, kattakon bir ilonning vishillab kirib kelishini kutib o‘tirishdan zavq olardim..
Tyatin (kulib). Behishtga kirgan ilonningmi?
Antonina. Yo‘q, qo‘rqinchrog‘ining.
Shura. Sen antiqa narsasan. Hammavaqt yangi-yangi narsalarni topib gapirasan. Boshqalar bo‘lsa hadeb bir narsani qaytara berishadi. Urush, Rasputin, oq podshoning xotini, nemislar, urush, inqilob…
Antonina. Sen yo aktrisa bo‘lasan, yo so‘fiy xotin.
Shura. So‘fiy xotin? Behuda narsa!
Antonina. So‘fiy xotin bo‘lish juda qiyin, doim bir rolni o‘ynash kerak bo‘ladi.
Shura. Men Zolyaning Nanasi singari satang bo‘lsam, deyman.
Tyatin. Hali sizdan chiqadigan gap shumi? Bo‘lgan ekan!
Shura. Men odamlarni yo‘ldan ursam, suzsam, o‘ch olsam, deyman.
Tyatin. Nima uchun?
Shura. Men sariq tug‘ilib qolganim uchun, otam kasal bo‘lgani uchun… Hammasi uchun! Inqilob boshlangandan keyin men qanot yoyaman! Ko‘rasan!
Antonina. Inqilob bo‘lishiga ishonasanmi sen?
Shura. Ha! Ha!
Tyatin. Inqilob bo‘ladi!
Glafira. Shura, Melaniya, ana, keldilar. Yegor Vasilevich uni shu yerda qabul qilmoqchi.
Shura. Voy, xolam kelipti. Qochingiz, bolalar, mening yonimga! Tyatin, siz akangizni juda yaxshi ko‘rasizmi?
Tyatin. U mening o‘gay akam.
Shura. Bu javob emas.
Tyatin. Umuman, hamma qarindoshlar ham bir-birlarini uncha yaxshi ko‘rmasalar kerak.
Shura. Siz juda g‘alati odamsiz, Tyatin!
Tyatin. Qandoq qilay?
Shura. Kiyim kiyishlaringiz ham g‘alati.

Chiqadilar. Glafira parda ketida ko‘rinmay turgan eshikni ochadi. Yoshlar chiqqan eshikda Bulichov ko‘rinadi. So‘fiy xotinlar boshlig‘i Myelaniya, qo‘lida hassasi, asta-sekin va sipolarcha qadam qo‘yib kirib keladi. Glafira boshini quyi egib, pardani ushlagan holda turadi.

Myelaniya. Sen, hali ham shu yerda surkanib yuribsanmi? Seni haydab yubormadilarmi? Xayr, yaqinda haydaydilar.
Bulichov. Unda sen meni so‘fiylikka olgin, puli bor.
Myelaniya. Ha, sen shu yerdamisan? Voy, Yegor, odamlik tusing qolmapti sening! Yo parvardigor-a!
Bulichov. Glaxa, eshikni yop, undan keyin bu yerga hech kimni kirgizma. O‘tir… eshonoyim! Qanday ishlar xususida gaplashamiz?
Myelaniya. Doktorlaring foyda bermadimi? Ha! Ko‘rasanmi, xudovandi karim kun chidaydi, oy chidaydi, yil chidaydi…
Bulichov. Xudovandi karim to‘g‘risida — keyin, kel, ilgari ish to‘g‘risida gaplashaylik. Men bilaman: puling to‘g‘risida gaplashgali kelgansan.
Myelaniya. Pul meniki emas, monastirniki.
Bulichov. Baribir emasmi: monastirniki, yaʼni xonaqoniki, xonaqoniki — talaganniki. Nega pulning tashvishini qilasan? Men o‘lsam, kuyib ketadi, deb qo‘rqasanmi?
Myelaniya. Ular kuyib ketmaydi-ku-ya, birovlarning qo‘liga tushmasin, deyman.
Bulichov. Bo‘lmasa, ishlab turgan joyidan tortib olaman, deysanmi. Menga baribir, olaver. Lekin, bilib qo‘y: boy berasan! So‘m degan narsa shu tarzda sollotning bitiday biri ming bo‘layotir. Men bo‘lsam, unaqa o‘ladigan kasal emasman…
Myelaniya. O‘limning vaqti-soati bandasiga maʼlum emas. Din amriga muvofiq vasiyatingni yozdingmi?
Bulichov. Yo‘q!
Myelaniya. Vaqti keldi. Yozish kerak! Birdan xudovandi karim chaqirib qolsa…
Bulichov. Nima keragim bor unga?
Myelaniya. “Astag‘furullo”, de! Unaqa kufur xatoni eshitgani tobim yo‘q, undan keyin mening mana bu ruhoniylik rutbam ham ko‘tarmaydi…
Bulichov.E, bas qil munaqa gaplarni, Melaniya! Biz bir-birimizni ko‘rib bilamiz, sinab ham bilamiz. Pul kerak bo‘lsa, olaver, Bulichovda pul deganing ko‘p!
Myelaniya. Dastmoya solib ishlab turgan pulni olmoqchi emasman, ammo veksellarni Aksinya nomiga yozdirib qo‘ymoqchiman. Mana shu seni ogohlantirganim bo‘ladi.
Bulichov. Shunday, degin. Hay, mayli: bu ish — sening ishing! Ammo-lekin, men o‘lganimdan keyin Zvontsov Aksinyani tushiradi. Varvara bu to‘g‘rida Zvontsovga yordam beradi…
Myelaniya. Ha, tiling boshqacha aylanib qoldimi?
Bulichov. Mening boshqa narsaga jahlim chiqadi. Qani, kel, endi xudo to‘g‘risida, ruh to‘g‘risida gaplashaylik.

Yigitlik, yoshlik chog‘imda ko‘p jurmu xato bo‘ldi,
Qarilik vazmini cho‘kkach, kerakdir tavbalar qilmoq.

Myelaniya. Xo‘sh, qani… gapir!
Bulichov. Mana sen kecha-kunduz xudoning qulligini qilasan, chunonchi, masalan, Glafira mening qulligimni qilganday.
Myelaniya. Kufurga ketma! Esingni yedingmi? Glafira kechalari senga qanaqa qullik qiladi?
Bulichov. Aytib beraymi?
Myelaniya. Kufurga ketma, deyman! Esing kirsin!
Bulichov. O‘shqirma! Men sodda qilib gapirayotirman: sertakalluf duolar tili bilan emas, odamzod tili bilan. Sen Glafiraga: “Yaqinda seni haydaydilar”, deding. Demak, tezda o‘lib ketishimga ishonar ekansan-da? Bu nega kerak? Ana, Vovka Dostigayev, mendan to‘qqiz yosh katta, muttahamlikda meni qochiradi, ammo o‘zi soppa-sog‘, hali ko‘p umr ko‘radi. Xotini bo‘lsa — uchchiga chiqqanlardan! Albatta, men gunohkor bir bandaman, odamlarga ozor berganman, ishqilib… Har to‘g‘rida… gunohkorman. Unday desak, ozor bermagan kim bor? Boshqa iloji ham yo‘q, dunyo shu o‘zi.
Myelaniya. Sen mening oldimda, odam bolalari oldida tavba qilmasdan, xudoning oldida tavba qil. Bandasi kechirolmaydi, xudo bo‘lsa — yorlaqovchi. O‘zing bilasan: burun zamonlarda o‘g‘rilar gunohni qilib-qilib xudoga bir tavba-tazarru qilishar ekan-da, shu bilan gunohlaridan poklanishib ketar ekan!
Bulichov. Ha, albatta, o‘g‘irlab-o‘g‘irlab o‘sha o‘g‘irlik pul bilan ibodatxonaga sham yoqib qo‘ysang — sendan yaxshi kim bo‘ladi?
Myelaniya. Yego-or! Yomon ayniding, quloq solmayman! Sen esi yo‘q odam emassan, tushunishing kerakki, xudoning izni bo‘lmasa, shayton yo‘ldan urolmaydi.
Bulichov. Ha, barakalla, rahmat, rahmat!
Myelaniya. Bu nima tag‘in?
Bulichov. Tinchitib qo‘yding. Mundan chiqadiki, shayton odamlarni yo‘ldan uraman, desa, xudo bemalol yo‘l qo‘yar ekan, demak, haligi gunoh ishlarda shayton bilan menga sherik ekan-da?..
Myelaniya (o‘rnidan turib). Bu gaplaring… Sening bu gaplaring shunday gaplarki, ruhoniy ulug‘imiz Nikandrga yetguday bo‘lsa…
Bulichov. Mening xatom qayda?
Myelaniya. Zindiqsan sen! O‘zing o‘yla: Aynigan miyangga nimalar kelib ketmayapti? O‘zing tushunasan-ku: shaytonning seni yo‘ldan ozdirishiga xudo izn bergan bo‘lsa, demakki, u sendan yuz o‘giripti.
Bulichov. Yuz o‘giripti? Nima uchun? Pulni yaxshi ko‘rganim uchun, xotinlarni yaxshi ko‘rganim uchun, sening esi past singlingga — puliga qiziqib uylanganim uchun, sen bilan o‘ynashib yurganim uchun — mana shular uchun yuz o‘girdimi? E, sen o‘zing bir go‘ng qarg‘aga o‘xshaysan, hadeb g‘ag‘illaysan, maʼni degan narsa yo‘q!
Myelaniya (o‘zini yo‘qotar darajada). Senga nima bo‘ldi, Yegor? Jinni-minni bo‘ldingmi? Yo Olloh…
Bulichov. Jom ostida kechasi-yu kunduzi ibodat qilasan. Kimga ibodat qilganingni o‘zing bilmaysan.
Myelaniya. Yegor! Halokatga uchrayotirsan! Do‘zax qaʼriga… Shunday nozik zamonda… Dunyo buzilayotir, qancha podsholardan qolgan taxtni yomonlar tebratib yotir. Dajjoli laʼin zamoni… Ehtimol, qiyomat-qoyim yaqindir…
Bulichov. Esingga tushdi hammasi! Oxir zamona… Qiyomat-qoyim… Hammasi! Eh, qarg‘a! Allaqaydan uchib kelib, toza g‘ag‘illading! Bor endi, o‘z chiltonxonangga borib, o‘sha so‘fiy qizlaring, taqvodor kampirlaring bilan o‘pishib yot! Pul o‘rniga mendan mana buni olasan, ma! (“Kukish” ko‘rsatadi).
Myelaniya (hayron, kresloga xuddi yiqilganday bo‘lib o‘tiradi). Voy, muttaham — o‘g‘ri!..
Bulichov. Glafira — zoniyami? Sen o‘zing-chi? O‘zing nimasan?
Myelaniya. Yolg‘on… yolg‘on… (O‘rnidan irg‘ib turib ketadi.) Muttaham! Yaqinda juvonmarg bo‘lasan! Hashorat!
Bulichov. Yo‘qol! Yo‘qol shu yerdan! Bekorga…
Myelaniya. Ilon… iblis…
Bulichov (o‘zi yolg‘iz, baqiradi, o‘ng biqinini silaydi, qichqiradi). Glafira! Hoy!
Ksyeniya. Nima deysan? Melaniya qani?
Bulichov. Uchib ketdi!
Ksyeniya. Obbo, yana urishdingizmi?
Bulichov. Sen qachongacha o‘tirasan shu yerda?
Ksyeniya. Bir og‘iz gapimga quloq sol, axir, Yegor! Men bilan hali ham sira gaplashmay qo‘yding, joni yo‘q maymunmanmi men! Bu qanday muomila, axir?
Bulichov. Bo‘l, bo‘l, gapingni gapir!
Ksyeniya. Nima balolar boshlandi biznikida? Yo qiyomat-qoyim bo‘ldimi? Kuyovimiz yuqorida o‘z uyida ishratxona ochipti, ertadan-kechgacha odamlar yig‘ilib majlis qilishar ekan. Kecha yetti shisha qizildan ichiptilar, yana qancha araq… Darvozabonimiz Izmoil kelib “dod” dedi: mirshablar kelaverib joniga tegipti, hadeb biznikiga kimlar kelganini so‘rarmish. Ular bo‘lsa u yerda hadeb oq podsho to‘g‘risida, vaziru vuzarolar to‘g‘risida gapirisharmish. Har kun shu ishrat, deydi. Nega boshingni quyi solib olding?
Bulichov. Bo‘l, bo‘l, gapingni tugat! Yoshligimda men ham shunaqa cholg‘u bilan ishrat qilishni yaxshi ko‘rardim.
Ksyeniya. Malasha nega kelgan ekan?
Bulichov. Sen, Aksinya yolg‘onni eplayolmaysan! Munga ahmoqlik qilib qolasan.
Ksyeniya. Qachon men yolg‘on aytibman, qayerda?
Bulichov. Shu yerda. Melaniya sen bilan gapni bir joyga qo‘yib, pul to‘g‘risida gaplashgali kelgan.
Ksyeniya. Men qachon u bilan gapni bir joyga qo‘yibman; shu ham gapmi?
Bulichov. Ha, bo‘pti. Og‘zingni yum…

Dostigayev, Zvontsovva Pavlin lar jonlangan bir holda keladilar.

Dostigayev. Yegor, gapga quloq sol: Pavlin domla Maskovdan g‘alati gaplar topib kelipti…
Ksyeniya. Sen yotib orom olsang bo‘lardi, Yegor!
Bulichov. Xo‘p, qulog‘im… domlada!
Pavlin. Gapiradigan yaxshi gapim juda oz, undan keyin, mening fikrimcha, shu zamonning yaxshi narsasi ham — yomon, charoki urushdan burungi maishat endi bir xayol bo‘lib qoldi…
Dostigayev. Yo‘q, men munga noroziman! Yo‘-o‘q!
Zvontsov qaynonasi bilan pichirlashadi.

Ksyeniya. Yig‘layaptimi?
Dostigayev. Kim yig‘laydi?
Ksyeniya. So‘fiy kampirimiz.
Dostigayev. Nima bo‘lipti unga?
Bulichov. Qani, chiqib xabar olinglar-chi, nimadan qo‘rqdi ekan? Qani, domla, o‘tiring. Gapni eshitaylik.
Dostigayev. Qiziq, bu Melaniya nimasini qizg‘onib yig‘lar ekan?
Pavlin. Maskovda katta hayajon bor. Hatto aqli hushi jihatidan solih sanalgan odamlar ham — “Oq podsho mamlakat idorasini eplolmayapti, uni tushirish kerak!” deydilar.
Bulichov. Yigirma yildan beri eplab kelgan edi.
Pavlin. Umrning o‘tishi bilan odamning quvvati kamayadi.
Bulichov. O‘n uchinchi yilda Romanovlar xonadoni uch yuz yillik bayramini o‘tkazgan vaqtda, Nikolayning o‘zi kelib, mening qo‘limni siqqan edi. Hamma xalq, butun Kostroma xursandlik qilgan edi.
Pavlin. Bu rost. Chinakam, xalq xursandlik qilgan edi.
Bulichov. Endi nima bo‘lipti? Mana, Dumamiz ham bor… Yo‘q, gap podshoda emas… Gap tub negizda…
Pavlin. O‘sha tub negiz — podsho idorasida.
Bulichov. Hamma narsa bir kuchga… o‘z kuchiga tayanib turadi… Xo‘sh, qani endi o‘sha kuch? Urush maydonida biz uni ko‘rmadik…
Pavlin. Duma kuchlarning to‘zishiga sabab bo‘ldi.
Elizavyeta (ostonada turib). Domla, taqsir, siz vaʼz-nasihat bilan mashg‘ulmisiz?
Pavlin. Xo‘sh, nima gapinglar bor edi?
Elizavyeta. Mening erim qani?
Pavlin. Shu yerda edi!
Elizavyeta. Bukun muncha zaptiga olibsiz, domla taqsir? (Ko‘zdan yo‘q bo‘ladi.)
Bulichov. Taqsir…
Pavlin. Nima deysiz?
Bulichov. Biz hammani “ota” deymiz. Bizda: xudo — ota, oq podsho — ota, siz — ota, men — ota. Ammo-lekin, kuchimiz yo‘q. Hammamiz o‘lim uchun yashaymiz. Men o‘zimni aytayotganim yo‘q, men urush to‘g‘risida, u ulgurji o‘lim to‘g‘risida gapirayotirman. Xuddi ot o‘yinidagi singari, katakda yotgan yirtqich arslonni odamlar ustiga qo‘yib yuborganlar.
Pavlin. Siz tinchlaning, Yegor Vasilevich…
Bulichov. Nechik? Kim meni tinchitadi? Nima bilan? Xo‘p, tinchiting meni siz… domla! Tinchitadigan kuchni ko‘rsating!
Pavlin. Kitobi muqaddasni o‘qing, chunonchi, masalan, Iso Navinning Tavrotini xotirlash yaxshi bo‘ladi… Urush — kitobda bor…
Bulichov. Gapirma! Qanday kitob u? Kitob emas, afsona. Oftobni to‘xtatib bo‘lmaydi. Yolg‘on!
Pavlin. Norozi bo‘lish, nolish — zo‘r gunoh. O‘zimizning gunohlar bilan to‘lib-toshgan bu hayotimiz uchun yuborilgan ilohiy jazoni muloyim bir ko‘ngil bilan bo‘yin egib qarshi olishimiz kerak.
Bulichov. Oqsoqolimiz Aleksey Gubin sizga ozor yetkizganda siz o‘zingiz bo‘yningizni egib berdingizmi? Siz uni sudga berib, Zvontsovni zakonchilikka yollamadingizmi? Sizni bosh ruhoniy yoqlab chiqmadimi? Xo‘sh, qani: mana bu dardim ustidan kimga ariza beraman? Vaqtidan burun o‘lib ketishim to‘g‘risida kimga “dod” deyman? Siz o‘zingiz indamasdan o‘lib ketasizmi? Muloyim ko‘ngil bilan? Yo‘q, bir o‘kirasiz, bir “dod-voy” qilasizki!
Pavlin. Mening ruhoniy mansabim menga munaqa gaplarni eshitishga yo‘l qo‘ymaydi. Charoki, bular shunday so‘zlarki…
Bulichov. Qo‘ying, taqsir! Siz ham odamsiz. Bu rido — bir parda, xolos, u bo‘lmasa siz menga o‘xshagan oddiy bir odamsiz. Doktor bo‘lsa, yuraging yomon, yog‘ bosgan, deydi…
Pavlin. Bunday gaplardan nima chiqadi? O‘zingiz o‘ylang-u vahm qiling! Necha ming yillardan beri qaror topib qolganki…
Bulichov. Qaror topipti-yu, lekin mustahkam bo‘lmapti.
Pavlin. Lev Tolstoy zindiq odam edi, beimonligi vajidan dindan mardud bo‘layozgan edi; ammo o‘limdan, xuddi darranda singari, o‘rmonlarga qochdi.
Ksyeniya. Yegor Vasilevich, Mokey kelipti. Yakovni kechasi jandarmalar qamoqqa olib ketishipti, shunga so‘raydiki…
Bulichov. Xo‘p, qulluq sizga, domla Pavlin… nasihatlaringiz uchun! Sizga yana… zahmat berarman! Bashkinni chaqir, Aksinya! Glafiraga ayt: shirbirinchini olib kelsin. Anavi dorini ham.
Ksyeniya. Araq senga yoqmaydi…
Bulichov. Hamma narsa yoqadi! Bor! (Kulimsirab, u yoq-bu yoqqa qaraydi, g‘uduranadi.) Domla Pavlin… lain… Sen, Yegor, papiros cheksang bo‘lardi. Tutun bo‘lsa yaxshi, ko‘p narsani berkitadi… Xo‘sh, Mokey, nima gap?
Bashkin. Qalaysiz. Yegor Vasilevich?
Bulichov. Tuzalib kelayotirman. Yakovni qamoqqa oldilarmi?
Bashkin. Ha, bugun kechasi. Yomon bo‘ldi!
Bulichov. O‘shaning o‘zinimi?
Bashkin. Aytishlaridan allaqaysi bir soatsozni, undan keyin qizingiz Aleksandrani o‘qitgan Kalmikova degan muallimani, mashhur to‘polonchilardan kochegar Yerixovni. O‘ntacha bor emish.
Bulichov. Hammasi o‘sha: “Oq podsho yo‘q bo‘lsin!” deganlardanmikin?
Bashkin. Ular bu to‘g‘rida… har xilga bo‘linarmish: baʼzilari: “Oq podsho yo‘q bo‘lsin!” dermish, baʼzilari bo‘lsa — “Hamma boylar ham yo‘q bo‘lsin, yurtni ishchilar o‘zi so‘rasin”, deydimish…
Bulichov. Behuda gap!
Bashkin. Albatta.
Bulichov. Butun mamlakatni ichib bitiradilar.
Bashkin. Boshqa nima bo‘lardi!
Bulichov. Ha… Bordi-yu ichib bitirishmadimi?
Bashkin. Ular, axir, xo‘jayinsiz nima qila olardilar?
Bulichov. Rost. Sen bo‘lmasang, Vasiliy Dostigayev bo‘lmasa, yashab bo‘ladimi?..
Bashkin. Siz o‘zingiz ham xo‘jayinsiz-ku…
Bulichov. Bo‘lmasam-chi? Men ham. Nima deb ashula aytar emish?
Bashkin. “Eski dunyolarni tashlaymiz biz…”
Bulichov. Xo‘sh?
Bashkin. “Changini qo‘ymayin artamiz…”
Bulichov. So‘zlari ibodatga o‘xshaydi.
Bashkin. Ibodatga o‘xshash qayoqda? “Podshoni… o‘rdani yomon ko‘ramiz” emish…
Bulichov. Shundaymi! Xoh-ho… A, shaytonlar-ey!.. (O‘ylanib.) Xo‘sh, sen nima deysan?

Glafira shirbirinch bilan araq keltiradi.

Bashkin. Menmi? Hech nima?
Bulichov. Nega kirding bo‘lmasa?
Bashkin. Yakovning o‘rniga kimni qo‘yamiz? Shuni so‘ramoqchi edim.
Bulichov. Potapovni, Sergeyni.
Bashkin. U ham shu yo‘ldagi odamlardan: na xudoga unaydi, na podshoga…
Bulichov. U ham-a?
Bashkin. Ruxsat bersangiz: Mokrousovni qo‘ysak. Biznikiga kirishga juda talabgor. O‘zi savodlik, abjir odam.
Glafira. Osh soviydi.
Bulichov. Mirshabni aytasanmi? Anavi o‘g‘rini-ya? Xo‘sh, u nima deydi?
Bashkin. Shu tobda mirshab bo‘lib xizmat qilish xavflik, ko‘plar chiqishib ketayotir.
Bulichov. Xo‘p. Xavflik emishmi? Eh, quyonlar… Yaxshi, Potapovni yubor. Ertaga erta bilan… Bor Glaxa, karnaychi keldimi?
Glafira, ovqatni yeb bo‘lganimdan keyin olib kir uni. Nima balo: uy jimjit bo‘lib qoldi?
Glafira. Hamma yuqorida.
Bulichov. Ha, bo‘pti. Xo‘sh… Nega qovog‘ing soliq?
Glafira. Ichma, o‘zingga-o‘zing qilma, kasalingni orttirma, axir! Tashla bularni, ket bu yerdan. Bular, zuluk singari so‘rib qo‘yishadi seni… Tiriklay so‘rib qo‘yishadi! Ketaylik… Sibirga…
Bulichov. Qo‘yvor, og‘rib ketdi…
Glafira. Sibirga ketaylik, men ishlayman… Xo‘sh, nima qilasan sen bu yerda, nima keraging bor? Hech kim seni sevmaydi, hamma o‘lishingni kutadi…
Bulichov. Bas qil, Glaxa… Ko‘nglimni buzma. Men hammasini ko‘rib bilib turaman! Sening menga qancha jonkuyar ekaningni ham bilaman… Senu Shurka, bor-yo‘g‘i ikkovingni orttirdim, xolos… Boshqalar meni boshidan oshirib tashlagan… Balki, hali tuzalib ketarman… Karnaychini chaqir-chi, qani…
Glafira. Ovqatni yesang-chi.
Bulichov. Olib bor ovqatingni, ovqating qursin! Shurkani chaqir. (O‘zi yolg‘iz qolgach, qadahni birin-ketin ko‘taradi.)

Karnaychi kiradi. U — arvoh, ayanch va kulgi bir odam; yelkasida qayish bilan osilgan qop, ichida karnayi.

Karnaychi. Sizga baland darajalikda salomatlik tilayman.
Bulichov (hayron). Muni qarang! O‘tir. Glaxa, eshikni berkit. Ha, karnaychi sen ekansan-da…
Karnaychi. Shunday.
Bulichov. E-e, xashaki bir odam! Qani, gapir: qanaqa qilib davolaysan?
Karnaychi. Mening davolash yo‘lim sodda, ey baland darajalik; lekin odamlar aptik dorisi bilan davolanishga o‘rganib qolganlaridan menga ishonmaydilar, shu uchun pulni oldin berib qo‘yishingizni so‘rayman.
Bulichov. Mana bu usulni yaxshi topibsan, lekin! Faqat shunisi bor: tuzata olasanmi, yo‘qmi?
Karnaychi. Yuzlarcha odamni tuzatdim.
Bulichov. Ammo boy bo‘lolmapsan.
Karnaychi. Halol ish qilib boy bo‘lish mumkin emas.
Bulichov. Xoh-ho, shunaqamisan sen hali? Qanday kasallarni davolaysan?
Karnaychi. Hamma dardlar odamning qornida yomon havo to‘planib qolganidan paydo bo‘ladi, shu sababdan men har qanday kasalni davolayman…
Bulichov (kulib). Barakalla, botir! Qani, karnayingni ko‘rsat-chi…
Karnaychi. Bir so‘m bera olasizmi?
Bulichov. Bir so‘m. Bo‘ladi. Glaxa, senda bormi? Ana, ol. Arzon ekan.
Karnaychi. Bu hali boshlang‘ichi. (Xaltani ochib, yo‘g‘on ovozli karnayni oladi.)

Shura yugurib kiradi.

Bulichov. Katta bir samovar-a… Shurajon, qalay bu em-chi? Qani, pufla-chi!

Karnaychi yo‘taladi, ko‘p ham qattiq puflamasdan chaladi, yana yo‘taladi.

Bulichov. Shu xolosmi?
Karnaychi. Har kuni to‘rt marta besh minutdan puflasangiz — bas!
Bulichov. Ovozi bo‘g‘ilib o‘ladi-qoladi, degin?
Karnaychi. Aslo! Yuzlarcha odamni tuzatganman!
Bulichov. Xo‘p. Xo‘sh, endi rostini ayt-chi: sen o‘zing nimasan — devonami — odam aldovchimi?
Karnaychi (uh tortib). Mana, xolos: siz ham boshqalarga o‘xshab ishonmaysiz.
Bulichov (kulimsirab). Karnayingni yig‘ishtirib tur hali! Rostini ayt: devonamisan, aldamchimisan? Pul beraman!
Shura. Ota, bechorani xafa qilmang!
Bulichov. Xafa qilayotganim yo‘q, Shurajon! Oting nima, eshoni hakim?
Karnaychi. Isrofil Uvekov1 …
Bulichov. Isrofil? (Kuladi.) Obbo… xudo urdi… Chinakam Isrofilmi?
Karnaychi. To‘g‘ri bir ot… Hech kuladigan joyi yo‘q!
Bulichov. Xo‘sh, sen kim bo‘lding endi: tentakmi yo yolg‘onchimi?
Karnaychi. O‘n olti so‘m berasizmi?
Bulichov. Glaxa, olib kel! Narigi uyda… Nega o‘n olti so‘m, deysan, Isrofil?
Karnaychi. Adashibman! Ko‘prak so‘rasam bo‘lardi.
Bulichov. Demak, tentak ekansan-da?
Karnaychi. Yo‘q-e, men telba emasman…
Bulichov. Unday bo‘lsa, odam aldovchi ekansan-da?
Karnaychi. Odam aldovchi ham emasman… O‘zingiz bilasiz, aldamasang kun ko‘rolmaysan kishi.
Bulichov. Mana bu gaping rost! Bu — yaxshi emas-ku, lekin haq gap!
Shura. Aldash ayb emasmi?
Karnaychi. Hamma ishongandan keyin nega ayb bo‘lsin?
Bulichov (ruhlanib). Bu ham rost! Angladingmi, Shura? Bu haq gap! Pavlin domla bu gapni aytmaydi! U aytolmaydi!
Karnaychi. Haq gapni aytganim uchun oshirib berishingiz kerak. Men sizga qarg‘anib aytamanki, bu karnayning baʼzilarga foydasi tegadi.
Bulichov. Yo‘q, qulluq! Eh, Isrofil, Isrofil! (Kuladi.) Hoy… Menga qara… bir ko‘rsat, qani, muningni. Qani, pufla! Qattiqroq, deyman!

Karnaychi zo‘r berib, dunyoni buzib chaladi.

Glafira Bulichovga tashvish bilan qaraydi. Shura qulog‘ini berkitib kulib turadi.

Bulichov. Ha, pufla, joning boricha!

Er-xotin Dostigayev, Zvontsov lar, Bashkin, Ksyeniya yugurib kirishadi.

Varvara. Nima bo‘ldi sizga, otajon?
Ksyeniya. Yegor, bu nima qilganing tag‘in?
Zvontsov (karnaychiga). Nima balo: mastmisan?
Bulichov. Tegma unga! Tega ko‘rma! Bostirib yubor, Isrofil, bularning ovozini! Bu — Isrofil alayhissalom bo‘ladi, qiyomat surini chalayotir! Zamona oxir bo‘ldi!..
Ksyeniya. Voy, o‘la qolay, jinni bo‘lib qolipti…
Bashkin (Zvontsovga). Ko‘rdingizmi endi?
Shura. Ota, bularning gapini eshitsang-chi! Seni jinniga chiqarib o‘tirishipti! Chiqib keting, hoy, karnaychi, chiqib keting!
Bulichov. Yo‘q, ketma! Hamma ovozlarni bostir, Isrofil! Qiyomat-qoyim! Dunyo — tamom… Chal karnayingni…

Parda.$kitap$, 1904) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yegor-bulichov', 'uz', 2, $kitap$Uchinchi parda$kitap$, $kitap$Ovqat uyi. Hamma narsa o‘rnidan jilganday. Stol ustida yig‘ishtirilmagan idish-tovoq, samovar, magazindan kelgan narsalarning xaltachalari, shishalar. Burchakda chemodanlar, ularning birini monastir xodimalaridan Taisya degan qiz yig‘ishtirib turadi; u uchlik kuloh kiygan. Uning yonida, qo‘lida padnosi bilan, Glafira turadi. Stol ustida chiroq yonib turadi.

Glafira. Melaniya onamiz ko‘p turarmikin bu uyda?
Taisya. Men bilmayman.
Glafira. Nega o‘z qo‘shxonalariga tushmapti?
Taisya. Bilmayman.
Glafira. Yoshing nechada?
Taisya. O‘n to‘qqizda.

Zinada Zvontsov ko‘rinadi.

Glafira. Hech narsa bilmas ekansan! Nima balo, Dashti sahrodan kelganmisan?
Taisya. Bizni dunyo odamlari bilan gaplashgali qo‘ymaydilar.
Zvontsov. So‘fiy ona choy ichdimi?
Glafira. Yo‘q.
Zvontsov. Samovarni olib chiqib, yana qo‘y bo‘lmasa, balki choy kerak bo‘lar.

Glafira samovarni olib chiqadi.

Nima qildi sizga u yerda: sollotlar qo‘rqitdimi?
Taisya. Ha, sollotlar qo‘rqitdi.
Zvontsov. Qanaqa qilib qo‘rqitdi?
Taisya. Sigirimizni so‘yib yeyishdi, monastirga o‘t qo‘ymoqchi bo‘lishdi. Kechiringiz. (Bir to‘da yuvilgan kirni olib chiqadi.)
Varvara (dahlizdan). Voy, bu loygarchilik-ey! Ha, sen bu yerda so‘fiy qiz bilan gurunglashib o‘tiribsanmi?
Zvontsov. So‘fiy onaning biznikiga kelib qolishi yaxshi emas, bilasanmi?
Varvara. Bu uy hali bizniki bo‘lganicha yo‘q… Xo‘sh, Tyatin unadimi?
Zvontsov. Tyatin degan narsa yo eshak, yo bo‘lmasa o‘zini nomusli ko‘rsatmakchi bo‘ladi.
Varvara. Shoshma, ota yana qichqirib yotganga o‘xshaydi… (Eshik oldiga borib, narigi uyga quloq beradi.)
Zvontsov. Doktorlar aqli joyida, deb aytishsa ham, haligi karnaychi bilan bo‘lgan jinnilikdan keyin…
Varvara. E, u undan ham g‘alati jinniliklarni ko‘p qilgan. Shura bilan Tyatin ikkalasi bir-biri bilan qalinlashganga o‘xshaydimi?
Zvontsov. Ha, lekin, meningcha, mundan hech qanday xayriyat chiqmaydi. Sening u singling shayton narsa, undan… ancha xunuk ishlarni kutish mumkin.
Varvara. Afsuski, u senga qosh-ko‘zini suzib gapirgan vaqtlarda buni o‘ylamagan eding. Unday desam, u narsalar senga xush yoqardi-da!
Zvontsov. U menga qosh-ko‘zini suzgan bo‘lsa, sening g‘ashingni keltirmak uchun qilgan.
Varvara. Shunga xafamisan? Hoy, Pavlin kelayotir. Topib oldi toza!
Zvontsov. Ruhoniy toifasi o‘zi achib ketdi bizda.

O‘zaro gap talashib, Yelizavyeta bilan Pavlin, so‘ngroq Mokyey kirishadi.

Pavlin. Gazetlar shunaqa. Aksari yolg‘on yozishadi! Tun oydin!
Elizavyeta. Men sizga deymanki, bu bekor gap!
Pavlin. G‘oyat ravshan maʼlum bo‘lganki, oq podsho o‘z ixtiyori bilan taxtdan kechgan emas, balki Petrogradga keta turib yo‘lda kadet partiyasining aʼzolari qo‘liga tushganda zo‘rlik bilan bu ishga majbur qilingan… Shunday!
Zvontsov. Bundan nima chiqadi endi?
Elizavyeta. Pavlin domla inqilobga qarshi-yu, urushga tarafdor, men bo‘lsam — urushga qarshiman! Men Parijni sog‘inganman… Bas, endi urush! Sen ham qo‘shilasan-a, Varya? Hanri Katrning mana bu so‘zi esingdami: “Urushdan Parij yaxshi”. Bilaman: u xuddi shunday deb aytmaganku-ya, faqat u xato qilgan.
Pavlin. Men hech narsa ustida qattiq turib oladigan kishi emasman, charoki hech narsa ustuvor emas.
Varvara. Yarashuv kerak, domla Pavlin, yarashuv! Bu qora xalqning avzoyini ko‘rayotirsizmi?
Pavlin. Evoh, ko‘rayotirsan! Xo‘sh, bemorimiz qalay? Bu jihatdan ahvol qanday? (Qansharini barmog‘i bilan bosadi.)
Zvontsov. Doktorlar unda miya aynish alomatini topmaganlar.
Pavlin. Munisi yaxshi! Faqat bu doktorlarning adashmay topadigan birgina narsasi bor, u ham bo‘lsa: o‘zlari oladigan haq.
Elizavyeta. Muncha zahar tilingiz! Varya, Janna bizni kechki ovqatga taklif qilayotir.
Bashkin. Qamoqdagilarni qo‘yib yuborishipti, mirshablar bo‘lsa baloga qoldi.
Pavlin. Ha, ha… Ajoyib zamon! Xo‘sh, Andrey Petrovich, butun bu hodisalardan siz qanday xayriyat kutasiz?
Zvontsov. Ijtimoiy quvvatlar qonuniy yo‘l bilan tashkil topadilar va tez fursatda o‘z so‘zlarini aytadilar. Mening ijtimoiy quvvatlar demakdan maqsadim shunday odamlarki, ular ijtimoiy jihatdan mahkam negizga ega…
Varvara. Menga qara, Janna bizni taklif qilayotir… (Erini bir chekkaga olib chiqib, shivirlab gapira boshlaydi.)
Zvontsov. Bilasanmi, bu narsa meni ancha o‘ng‘aysiz holga tushirib qo‘ydi! Bir tomon — so‘fiy xotin bo‘lsa, yana bir tomon — bir satang…
Varvara. Sekin gapirsang-chi!
Bashkin. Andrey Petrovich! Mokrousov kelipti, bilarsiz: pristavning muovini bor-ku?
Zvontsov. Ha, nima deydi?
Bashkin. Mana bu zamondan xavf olib, xizmatidan chiqayotir; bizning o‘rmonga — daraxt kesishga kirsam, deydi.
Zvontsov. Qanday bo‘lar ekan?
Varvara. Shoshmay tur, Andrey…
Bashkin. Qanday bo‘lardi: juda yaxshi bo‘ladi. Endi Laptev dumini qimtib ishdan bo‘yin tovlaydi. Donat bo‘lsa, o‘zingiz bilasiz, qobil odam emas, boz ustiga, u haqiqat axtaradiganlardan, uzun kun haqiqat deb so‘zlanib yuradi… O‘zingiz ko‘rib turibsiz, shu zamonda haqiqat nima qilsin!
Zvontsov. Bu behuda gap! Biz bor-yo‘g‘i, o‘sha haq-haqiqat…
Varvara. Shoshmasang-chi, hoy, Andrey.
Zvontsov. Va ham adolat hukmron bo‘ladigan bir davrning boshlanishida turibmiz-da…
Varvara. Siz o‘zingiz nima deysiz, Mokey?
Bashkin. Men Mokrousovni olaylik, deyman. Yegor Vasilevichga aytib edim.
Varvara. U nima dedi?

Zvontsov qovog‘ini solib bir chetga chekiladi.

Bashkin. Aniq bir narsa degani yo‘q.
Varvara. Mokrousovni oling.
Bashkin. O‘zini bir ko‘rsangizmikin?
Varvara. Nima keragi bor?
Bashkin. Tanishmoq uchun. O‘zi shu yerda.
Varvara. Hay, mayli…
Bashkin dahlizga chiqib ketadi. Varvara qayd daftarchasiga allanimalar yozadi. Bashkin Mokrousovni boshlab kiradi. U — dumaloq yuzli, qoshlari taajjub bilan kerilgan, yuzi kulimsiragan bir odam, faqat, aftidan, qattiq bir so‘kinmakchi bo‘lib turganday ko‘rinadi. Mirshab kiyimida, yonida to‘pponchasi, oyog‘ini juftlashtirib, askariy taʼzim qiladi.

Mokrousov. Hurmatlarimni arz qilaman. Sizga xizmat qilish sharafini baxsh etsangiz, benihoya minnatdor bo‘laman.
Varvara. Juda xursandman. Yana formangiz ham ustingizda; mening eshitishimcha, mirshablarning yaroq-aslahalarini olayotgan emishlar.
Mokrousov. Juda to‘g‘ri aytdilar: o‘zimizga xos kiyimimiz bilan biz ko‘chaga chiqib yurolmaymiz; shu uchun, men, garchi yonimda yarog‘im bo‘lsa ham, rosmana palto kiyib oldim. Ammo, hozir asossiz baʼzi bir umidlar paydo bo‘lganligidan, qora xalq bir ozroq bosilib turipti, shu sababdan… shopimni taqmadim…
Varvara. Bizning xizmatimizga qachon boshlamoqchisiz?
Mokrousov. O‘z o‘yimda men allaqachondan beri sizning kamtarin xizmatchingizman. O‘rmonga, ertaga desalar ham, jo‘nashga tayyorman, negaki, men o‘zim yolg‘iz odamman va ham…
Varvara. Siz qanday o‘ylaysiz? Bu narsa — shu to‘palang ko‘pga ketarmikin?
Mokrousov. Mening chamamda, butun yoz ichi cho‘zilar. Undan keyin yomg‘irlar, sovuqlar boshlanib qolib, ko‘cha aylanish og‘irlashsa kerak.
Varvara (kulimsirab). Faqat bir yozginami? Qaydam, inqilob ob-havoga qararmikan?
Mokrousov. Albatta-da! Bo‘lmasam-chi? Qish — sovutadigan narsa.
Varvara (kulimsirab). Siz optimist ekansiz.
Mokrousov. Politsiya — umuman optimist.
Varvara. Shundaymi?
Mokrousov. Albatta. Bu — o‘z kuchiga ishonganidan keladi.
Varvara. Siz qo‘shinda xizmat qilganmisiz?
Mokrousov. Xuddi aytganlari. Buzovliq1 rezerv batalonidanman, darajam “podporuchik”.
Varvara (qo‘l uzatib). Xo‘p, har to‘g‘rida yaxshi tilaklar tilab qolaman.
Mokrousov. Chin ko‘ngildan minnatdorman. (Oyoq depsanib, orqamachasiga yurib, chiqib ketadi.)
Varvara (Bashkinga). Shu — ahmoq odamga o‘xshaydi-ku…
Bashkin. Zarari yo‘q. Esliklarni ham ko‘rayotirmiz-ku… Ularga erk berib qo‘ysang, butun yer yuzini ag‘dar-to‘ntar qilib tashlashadi… Xuddi bir xaltaday…
Pavlin (Bashkinva Yelizavyet aga). Ruhoniy toifasiga, albatta, ochiq amri-maʼruf qilish huquqini berish kerak, bo‘lmasa, hech narsa chiqmaydi!

Glafira bilan Shura Bulichovni qo‘ltiqlab olib chiqadilar. Hamma unga tikilib, jim qoladi, u qovog‘ini soladi.

Bulichov. Xo‘sh? Nega jim bo‘ldinglar? Shuncha vaqt chuvullashding, chuvullashding-da…
Pavlin. Shoshib qoldik… Tuppa-tuzuk odamni birdaniga bu xilda…
Bulichov. Xo‘sh?
Pavlin. Qo‘ltiqlashib chiqqanlariga…
Bulichov. Qo‘ltiqlashib chiqqanlariga! Odamning oyog‘i jonsiz bo‘lib qolgandan keyin qo‘ltiqlashadi-da! Qo‘ltiqlashib chiqqanlariga emish… Mokey, Yashutkani bo‘shatdilarmi?
Bashkin. Ha, hamma bandilarni bo‘shatdilar.
Zvontsov. Siyosiy bandilarni.
Bulichov. Yakov Laptevni ozod qiliptilar-u, oq podshoni qamoqqa oliptilar! Shunaqa gaplar, domla Pavlin! Nima deysiz bunga, xo‘sh?
Pavlin. Bu xususda omil emasman… Lekin mening aqli qosirimcha, shu odamlar nimalar deydi va nimalar qilmoqchi bo‘ladi — eng avval shuni bir bilish kerak edi…
Bulichov. Bir podsho saylash kerak. Podsho bo‘lmasa, hamma bir-birining go‘shtini yeb qo‘yadi…
Pavlin. Bugun yuzlaringizda bir jonlanish ko‘ruladi, dardni yengayotganga o‘xshaysizmi?
Bulichov. Ha, ha… Yengayotirman! Siz, eru xotinlar, undan keyin sen ham, Mokey, Pavlin domla bilan ikkovimizni yolg‘iz qoldiring. Sen, Shurajon, chiqib ketma.

Bashkin dahlizga chiqib ketadi, Zvontsov lar bilan Dostigayev lar yuqoriga chiqib ketadilar. Ikki minutcha o‘tgach, Varvara yuqoridan zinaning yarmigacha tushadi.

Shura. Yotsang-chi!
Bulichov. Yotgim kelmaydi. Xo‘sh, domla Pavlin, jom to‘g‘risida keldingizmi?
Pavlin. Yo‘q, sizni ancha sermalgan bir holda ko‘rarman, degan umid bilan kirib edim, xato qilmagan ekanman. Albatta, ikkinchi tomondan, sizning shahrimiz va ibodatxonamiz uchun ko‘rsatgan himmatlaringiz va qilgan xayru saxovatingizni o‘ylab…
Bulichov. Siz mening haqimda astoydil xayri duo qilmaysiz shekilli, dardim kundan-kun kuchayib borayotir. Endi xudoning yo‘liga bir narsa bergim ham kelmaydi. Nima uchun beraman? Hali ham juda ko‘p berdim, hech bir foydasi yo‘q.
Pavlin. Sizning sadaqalaringiz…
Bulichov. Shoshmang, domla! Bir savolim bor: xudo uyalmaydimi? Nega menga o‘lim yuboradi?
Shura. O‘limdan gapirma, ota, qo‘y.
Bulichov. Sen jim tur. Sen quloq sol. Men o‘z to‘g‘rimda gapirayotganim yo‘q.
Pavlin. Siz bunday fikrlar bilan o‘zingizga behuda tashvish berasiz. Ruh abadiy hayotga ega bo‘lgandan keyin o‘limning nima ahamiyati bor?
Bulichov. Nega, axir, o‘sha ruh iflos va tor jasadga qamab qo‘yiladi?
Pavlin. Bu masalaga, deyin, hazilakam bir masala, deb qaralmaydi, balki…

Varvara zinada, og‘ziga ro‘molchasini to‘sib kuladi.

Bulichov. U “balki”laringizni qo‘ying! To‘g‘ri gapira bering. Shura, karnaychi esingda bormi-a?
Pavlin. Aleksandra Yegorovnaning huzurlarida…
Bulichov. U gapingizni qo‘ying! Bu — yashaydi ham, biladi ham! Men bo‘lsam, mana, shuncha yil yashadim, endi sizdan so‘rayman: siz nega yashaysiz?
Pavlin. Ibodatxonada xudoga qulluq qilaman…
Bulichov. Bilaman men qulluq qilganingizni, bilaman! Bir kun borib siz ham o‘lasiz-da. Bu nima, axir? Bizga keladigan o‘lim qanday narsa o‘zi, domla Pavlin?
Pavlin. Hadeb so‘raysiz… Bari mantiqsiz va foydasiz savollar! Kechiringiz: siz endi narigi dunyoni ko‘prak o‘ylasangiz bo‘lardi…
Shura. Unaqa demang!
Bulichov. Men bu dunyoning odamiman! Men tamom shu dunyo kishisiman!
Pavlin (o‘rnidan turib). Bu dunyo yer yuzidan iborat, yer yuzi esa, bir tuproq, xolos…
Bulichov. Tuproq? Unday bo‘lsa, siz, imm… Unday bo‘lsa, siz yerning tuproqligini o‘zingiz o‘ylashingiz kerak! Tuproq deysiz-u, ustingizdagi rido — zarbofdan! Tuproq deysiz-u, zunnoringizga tilla suvi yuritilgan! Tuproq deysiz-u, ko‘zingiz to‘yishni bilmaydi…
Pavlin. Bolig‘a bir qiz oldida behuda va yaramas gaplarni gapirasiz…
Bulichov. Bolig‘a, asaliga…

Varvara shoshilib yuqoriga chiqib ketadi.

Biz, ahmoqlarni, itni quyonga alkishlab o‘rgatganday, o‘rgatadilar… Bir gadoy singari bo‘lgan Isoni dolvoy qilib, toza boyidingiz…
Pavlin. Dard sizning jahlingizni qo‘zg‘otadi, siz jahlingizga chidolmasdan, darrandalardek bo‘kirasiz…
Bulichov. Yo‘qolayotirsizmi? Xob-barakalla…
Shura. Bekor tashvish qilasan, otajon; muning senga zarari bor. Juda besaranjom odamsan, lekin…
Bulichov. Mayli! Kuyadigan joyim yo‘q! Yomon ko‘raman bu popni! Sen diqqat qil, quloq ber, men ataylab senga ko‘rsatayotirman…
Shura. O‘zim hammasini ko‘rib turibman… Yosh bola emasman… Esim bor — bilaman!

Zinada Zvontsov.

Bulichov. Ular haligi karnaychi voqeasidan keyin meni jinniga chiqarib qo‘ydilar; shu doktorlar bo‘lsa — bekor deydi! Sen doktorlarga ishonasan-ku, Shura? Doktorlarga?
Shura. Men senga ishonaman… Senga…
Bulichov. Xob-barakalla! Yo‘q, mening esim joyida! Doktorlar bilishadi. Darhaqiqat, men nozik masalani qo‘zg‘ab qo‘ydim. Axir, o‘lim nima degan masalaga hamma qiziqmaydimi? Yo bo‘lmasa, hayot nima degan masalaga? Tushunasanmi?
Shura. Sening qattiq kasal bo‘lganingga ishonmayman men. Sening bu uydan ketishing kerak. Glafira rost aytadi! Astoydil davolanishi kerak. Sen hech kimning gapiga kirmaysan.
Bulichov. Hammaning gapiga kiraman! Endi, mana, kampirni chaqirib ko‘ramiz. Balki, foydasi tegardi? Uning keladigan vaqti bo‘ldi. Bu og‘riq yeb bitiradi meni… Ko‘p og‘ir!
Shura. Qo‘y, otajon! Unday dema, jonim! Yotib orom ol…
Bulichov. Yotsam bo‘lmaydi. Yotsam, dardga unab berganim bo‘ladi. Mushtlashganda past kelganday gap. Mening gapirgim keladi. Baʼzi narsalarni senga aytib berishim kerak. Bilasanmi, nima gap? Gap shuki, men o‘z ko‘chamda emasman! Men o‘zimdan yotlashib ketdim, o‘ttiz yildan beri doim yot odamlar orasida yashab kelaman. Men senga muni aslo ravo ko‘rmayman! Mening otam umri sol oqizib o‘tgan edi. Men bo‘lsam, mana… Muni senga aytib ham berolmayman.
Shura. Shoshmasdan, tinchgina, sekingina gapirgin… Burunlari qanday cho‘pchaklar aytib berarding… O‘shanaqa qilib gapir…
Bulichov. Men senga cho‘pchak emas, hammavaqt haqiqatni aytganman. Bilasanmi… Bu poplar, podsholar, vazirlar… Nima keragi bor ularning menga? Xudoga ishonmayman. Xudo qayerda o‘zi? O‘zing ko‘rib turibsan… Yaxshi odam ham yo‘q. Yaxshi odamlar, qalbaki pul singari, noyob! Odamlarning nimaligini ko‘rib turibsan-ku! Mana endi ular hammasi bir-birining bo‘g‘ziga yopishib, bir-birini qochirib… rasvo bo‘ldilar! Ammo mening nima ishim bor ular bilan? Menga, Yegor Bulichovga, ularning nima keragi bor? Senga ham… Faqat sen qanday yashaysan ular orasida?
Shura. Sen mening tashvishimni qilma…
Ksyeniya (kirarkan). Aleksandra, Tonya akasi bilan birga seni yo‘qlab kelipti, undan keyin akasi…
Shura. O‘ltirib turishar.
Ksyeniya. Sen chiqqin-a! Otang bilan picha gaplashmakchi edim…
Bulichov. Men xohlaymanmi?
Shura. Siz gapni ko‘p cho‘zmang…
Ksyeniya. O‘rgat-a, o‘rgat menga! Yegor Vasilevich, Zobunova keldi…
Bulichov. Shurajon. Sen keyin yana kirarsan. Yoshlarni ichkariga olib kir… Hoy, chaqir Zobunovani!
Ksyeniya. Hozir. Men shuni aytmakchi edimki, bu Aleksandra anavi yaramas bola bilan, Andreyning o‘gay ukasi bilan qalinlashipti. O‘zing bilasan: u munga teng emas. Bitta gadoyga choy berib edik, endi yelkamizga minib oldi.
Bulichov. Sen, Aksinya, gapning rosti: yomon tushga o‘xshaysan!
Ksyeniya. Mayli, xo‘rlay ber: xudodan ko‘rdim! Sen qizingga “Tyatin bilan o‘ynashuvni bas qil!” desang bo‘lardi.
Bulichov. Yana nima deysan?
Ksyeniya. Melaniya keldi…
Bulichov. Nega?
Ksyeniya. Boshiga yomon ishlar tushipti. Qochqin sollotlar monastirga bosqin qilishib, bir sigirni so‘yishipti, ikki bolta, bir kurak, bir bog‘lam kanopni o‘g‘irlab ketishipti; mana shunaqa hodisalar! O‘rmonchimiz Donat bo‘lsa, yomon odamlarni yoniga to‘plab: daraxt kesilayotgan yerda o‘shalar bilan allanimalarni qilib yotipti.
Bulichov. Maʼlum o‘zi: menga maʼqul bo‘lgan odam boshqa hech bir kimsaga maʼqul bo‘lmaydi.
Ksyeniya. Anavi bilan yarashib olsang, yaxshi bo‘lardi…
Bulichov. Melaniya bilanmi? Nima uchun?
Ksyeniya. Nima uchun bo‘lardi? Darding og‘ir…
Bulichov. Bo‘pti. Yarashay… Men unga: “Qarzimizni o‘z zimmamizda qoldirgin”, deyman.
Ksyeniya. Yumshoqroq gapirgin. (Chiqib ketadi.)
Bulichov (so‘zlanadi). “Qarzimizni zimmamizda qoldir!”.. “Biz o‘zimiz ham qoldirgan singari1 ”… Hammasi yolg‘on… Oh, laʼnatilar….
Varvara. Otajon! Oyimning Stepan Tyatin to‘g‘risida gapirib turganini eshitib qoldim…
Bulichov. Ha, qizim… Sening eshitmaganing ham yo‘q, bilmaganing ham yo‘q…
Varvara. Tyatin — qanoatlikkina bir odam, Aleksandra uchun ancha ko‘p qalin ham so‘ramaydi, undan keyin Aleksandraning xuddi o‘z tengi.
Bulichov. Juda g‘amxo‘rsan, qizim…
Varvara. Men Tyatinni xo‘p ko‘rib bildim…
Bulichov. Sen o‘zing kimning g‘amini yeb yotirsan? Eh, bu… shayton bolalari!

Myelaniyava Ksyeniya kirishadi; xizmatchi xotin Taisiya eshik oldida to‘xtaydi.

Bulichov. Xo‘sh, Melaniya? Yarashadigan bo‘ldikmi?
Myelaniya. Shunaqa. Polvon! Bekordan-bekorga, hech narsadan-hech narsa yo‘q… hammaning dilini og‘ritasan…
Bulichov. “O‘z qarzimizni o‘z bo‘ynimizda qoldir”, Melasha!
Myelaniya. Gap qarzda emas. Sho‘xligingni qo‘y! Qanaqa ishlar bo‘lib ketayotir… Ollohning bir soyasi bo‘lgan podshohni taxtdan tushirdilar. Bu, axir, qanday gap? Xudovandi karim o‘z bandalarining boshiga tog‘day fitna-fasodlarni sochib yubordi, hamma jinni bo‘ldi, hamma o‘ziga-o‘zi handaq kovlayotir. Qora xalq bosh ko‘tara boshladi. Koposovdagi qishloq ayollari mening yuzimga: “Biz xalq bo‘lamiz!” deb o‘shqirishadi. “Bizning erlarimiz — sollotlar ham xalq!” deb baqirishadi. Buni ko‘rdingmi! O‘zing o‘ylab ko‘r: sollot qachon odam qatoriga qo‘shilipti ekan?
Ksyeniya. Bularning hammasini Yakov Laptev gapirib, o‘sha maʼqullaydi…
Myelaniya. Gubirni ishdan tushirib, uning o‘rniga Osmolovskiy degan bir notariusni o‘tqazib qo‘yishti…
Bulichov. U ham semiz qorinlardan…
Myelaniya. Kecha Nikandr hazrat munday dedilar: juda katta hodisalar arafasidamiz; aya, fuqarodan hukumat tuzib bo‘ladimi? To o‘sha Tavrot zamonlaridan beri xalqlarni qilich va xoch ushlagan bir qo‘l idora qilib keladi…
Varvara. Tavrot zamonlarida xochga topinish yo‘q edi.
Myelaniya. Sen, mahmadona, jim o‘tir. Injil bilan Tavrot bir muqova qilingan-ku. Xoch demak — qilich demak. Baribir, qay zamonda nimaga topinganlarini hazrat sendan yaxshiroq biladi-ku! Siz, nafs degan bandalar, taxtning ag‘darilganiga xursandsiz. Bu xursandligingiz achchiq ko‘zyoshiga aylanib qolmasin. Yegor, men sen bilan yuzma-yuz o‘tirib gaplashmakchi edim…
Bulichov. Shunday qilib, yana bir so‘kishaylik, deysanmi? Mayli, gaplashsak — gaplashaylik, lekin, hozir emas! Hozir emchi xotin keladi. Bir sog‘ayib olay, deyman men, Malasha!
Myelaniya. Bu Zobunova kampir juda dongdor emchi. Doktorlarga qayerda, deysan, munga yetishi! Undan keyin sen Prokopiy avliyo bilan ham gaplashsang bo‘lardi…
Bulichov. Bolalar Propotey deb ataydigan avliyomi? Muttaham narsa, deydilarmi?
Myelaniya. Gapirma-ey, gapirma! Shu ham gapmi? Sen uni chaqirtir-gin-a…
Bulichov. Uni ham chaqiraylik, bukun, negadir ahvolim yaxshi… Faqat mana shu oyoqlarim… Ko‘nglim ochilganday. Negadir, hadeb… har narsadan kulgim keladi! Chaqir, Aksinya, emchi xotinni.

Ksyeniya chiqib ketadi.

Myelaniya. E, Yegor, senda hali… to‘lib yotipti!
Bulichov. Shuni aytaman-da: to‘lib yotipti, to‘lib…
Ksyeniya. U — hamma chiqib tursin, deydi…
Myelaniya. Xo‘p, mayli, chiqaylik…

Hamma chiqib ketadi. Bulichov kulib, biqini va ko‘kragini uqalaydi. Zobunova kiradi, lekin, bildiradigan qilib — og‘zini qiyshaytirgani holda o‘ng tomoniga qarab dam soladi, o‘ng qo‘li ko‘kragiga qadalgan; chap kaftini, baliq dumi singari, silkitib “elpinadi”. To‘xtab, o‘ng qo‘li bilan yuzini silaydi.

Bulichov. Ha, nima balo: jinga cho‘qinayotirsanmi?
Zobunova (kuylab). E, dardlar, og‘riqlar; tandagi, jondagi illatlar, hordiqlar! Chiqinglar, ketinglar; xudoning bandasi, bunga rahm etinglar! Bu kunda, shu damda, shu topda haydayman; sizlarni shu yerda bir nafas qo‘ymayman! Assalom, assalom, aylanay, o‘rgulay; qalaysiz, bormisiz, tinchmisiz, Yegorboy!..
Bulichov. Omonmisan, xola! Ha, ajinalarni haydadingmi?
Zobunova. Yo‘q, bolam, ular bilan bordi-keldi qilib bo‘ladimi?
Bulichov. Kerak bo‘lsa qilasan-da! Xudoga poplar sig‘inadi, sen pop emassan, ajinalarga sig‘inishing kerak.
Zobunova. Voy, o‘lay, nega munaqa qo‘rqinch gaplarni qilasan? Meni ajinalar bilan bordi-keldi qiladi, deb esi past odamlar gapirishadi.
Bulichov. Unday bo‘lsa, xola, sendan hech narsa chiqmaydi! Poplar men uchun xudoga ko‘p yolvordilar, xudo qabul qilmadi, menga hech bir yordam qilmayotir!
Zobunova. Sen, yaxshi bolam, o‘ynashayotirsan, shu ishonmaganingdan keladi.
Bulichov. Sen agar ajinalardan muvakkil bo‘lib kelgan bo‘lsang, men ishonardim. Sen o‘zing bilsang kerak, eshitgansan, albatta — men buzuq odamman, yo‘ldan ozganman; odamlarga yomon muomala qilaman; pulni, dunyoni o‘lgudek yaxshi ko‘raman…
Zobunova. Eshitganman-u, ammo, xudo yo‘lida menga jindak bir narsani qizg‘anarsan, deb o‘ylamayman.
Bulichov. Men, xola, juda yomon, yo‘ldan ozgan kishiman, xudoning men bilan aslo ishi yo‘q. Xudo Yegor Bulichovdan yuz o‘girgan. Shunday bo‘lgandan keyin, sen ajinalar bilan ulfat bo‘lmasang — bor, yosh qizlarning muhlati yetmagan bolalarini tushur. Sening kasbing shu emasmi-a?
Zobunova. Voy, sho‘rim! Seni yuzi qora, o‘jar odam, der edilar, rost ekan-da!
Bulichov. Nima? Nega yolg‘on gapirasan? Yo‘qol!
Zobunova. Yolg‘on aytishni bilmayman. Sen menga aytib bergin: qayering og‘riydi, qani?
Bulichov. Qornim. Juda yomon og‘riydi. Mana shu yeri.
Zobunova. Menga qara… Ammo-lekin, hech kimga ayta ko‘rma. Yo‘q, yo‘q, yo‘q!..
Bulichov. Qo‘rqma. Aytmayman.
Zobunova. Sariq dard bor, qora dard bor. Sariq dardni doktor ham tuzata oladi, ammo qora dardni pop ham tuzata olmaydi, undan kattasi ham. Qora dard insu jinsdan bo‘ladi, uning faqat birgina iloji bor…
Bulichov. Ishqilib, darrov bir yoqlik bo‘ladimi? A?
Zobunova. Bu iloj, lekin juda qimmat!
Bulichov. Albatta, tushunaman.
Zobunova. Munda, albatta, insu jins bilan to‘qnashmasa bo‘lmaydi.
Bulichov. Shaytonning xuddi o‘zi bilan-a?
Zobunova. O‘zi bilan bo‘lmasa ham ishqilib…
Bulichov. Qo‘lingdan keladimi?
Zobunova. Ammo-lekin, sen hech kimga og‘iz ochmaysan…
Bulichov. Yo‘qol ko‘zimdan, kampir!
Zobunova. Shoshma…
Bulichov. Yo‘qol, deyman, bo‘lmasa, tayoq yeysan…
Zobunova. Menga qarasang-chi…
Glafira (dahlizdan). Senga aytayotir, yo‘qol!
Zobunova. Nima balo bo‘ldi sizlarga…
Bulichov. Hayda buni, hayda, deyman!
Glafira. Munisi ham bor ekan! Ajinaga o‘xshaydi!
Zobunova. O‘zing o‘xshaysan! Afting qursin, ilohim… Odam bo‘lmay o‘linglar… Ilohim, rohat yuzini, baxt yuzini ko‘rmanglar! (Chiqib ketadi.)
Bulichov (qayrilib qaraydi). F-fu…

Myelaniya bilan Ksyeniya kirishadi.

Myelaniya. Ha, Zobunova yoqmadimi, maʼqul bo‘lmadimi?

Bulichov unga tikilgan, jim.

Ksyeniya. Zobunova ham qo‘rs narsa. Maqtaldim deb yomon haydalib ketipti.
Myelaniya. Nima deb so‘kadi?
Taisya. O‘g‘ri, muttahamlar, deydi.
Myelaniya. Nega so‘kadi, axir?
Taisya. Tuppa-tuzuk odamni jinni qilmoqchisiz, deydi…
Myelaniya. Senga shundoq dedimi?
Taisya. Yo‘q, Propotey avliyoga aytdi.
Myelaniya. U nima dedi?
Taisya. U bo‘lsa hadeb almoyi-aljoyi gaplarni gapiradi…
Myelaniya. Almoyi-aljoyi gaplarni? E, nodon! U odam — avliyo, arvohlar bilan gaplashgan u, tentak! Dahlizda o‘tirib tur, hech qayerga jilma… Oshxonada yana kimlar bor edi?
Taisya. Mokey…
Myelaniya. Ha, bor. (Bulichov xonasining oldiga borib taqillatadi.) Yegor, avliyo keldi.
Ksyeniyava Bashkin bilan birga Propotyey kirib keladi; oyog‘ida chipta kovush, ustida — to‘puqqacha tushadigan uzun, dag‘al bo‘z ko‘ylak; ko‘kragida juda ko‘p butlar va muqaddas suratlar. Qo‘rqinch basharali; qalin paxmoq sochlar; uzun va siyrak soqol, harakatlari keskin va tutqaloq asari borday.

Propotyey. Uh, dunyoning popirosi shu yerda chekilipti! Jon bo‘g‘ilayotir…
Ksyeniya. Bu yerda, taqsir, popiros chekadigan odam yo‘q.

Propotey izg‘iringa taqlid qilib ovoz chiqaradi.

Myelaniya. Shoshmay tur, kasal chiqsin avval…
Bulichov (Glafira qo‘ltiqlagani holda chiqadi). Obbo… Qanday narsa bo‘ldi, bu!
Propotyey. Qo‘rqma. Vahima qilma! (U yana o‘sha ovozni chiqaradi.) Hamma narsa foniy: o‘tadi-yu ketadi! Bir Grisha bor edi, kattalarga yor edi, ko‘plar unga zor edi, qoqildi-yu yiqildi, jahannamga tiqildi!..
Bulichov. Rasputinni aytasanmi?
Propotyey. Ana, tushdi oq podsho, feʼlimizga yarasha; bola keldi osmondan; mulku davlat puch bo‘ldi, dunyo fasodga to‘ldi! Fisqu fasod avj oldi, odam ne kunga qoldi! (Yana o‘sha ovozni chiqaradi.) Xotin, deysan o‘yingda, shayton mingan bo‘yningga; turmasin bu joyda, tez hayda-yu tez hayda!
Bulichov. Haydab ko‘r, qani! Har qancha valaqlasang ham haddingni bil. Melaniya sen o‘rgatdingmi bu gaplarni?
Myelaniya. Bekor gapni gapirma! Jinni odamga gap o‘rgatib bo‘ladimi?
Bulichov. Bo‘ladiganga o‘xshaydi… Xo‘sh, Melasha, nima deysan: xudoning qorni og‘rirmikin?
Myelaniya. Aynima…
Bulichov. Mosihniki og‘rigan bo‘lsa kerak. Uning ovqati baliq edi…
Myelaniya. Bas qil, Yegor, nega mening g‘ashimga tegasan?
Glafira. Kampir qilgan xizmatiga pul so‘rab yotir.
Bulichov. Ber, Aksinya! Malasha, sen meni kechirgin: men charchadim, o‘z uyimga kiraman. Ahmoqlar bilan ish ko‘rganda odam yomon charchaydi, lekin. Qani, Glasha, yo‘lashib yubor-chi.

Glafira uni olib chiqib ketadi. Ksyeniya qaytib kelib, singlisiga — savol so‘raganday qarab turadi.

Myelaniya. O‘zini jo‘rttaga jinnilikka soladi! Jo‘rttaga…
Ksyeniya. Yo‘g‘-ey! Unaqa qilgunday holi bormi!..
Myelaniya. Unisi hech gap emas! Mayli, o‘ynay bersin. Agar vasiyatnoma masalasi sudga tushadigan bo‘lsa, bu o‘yinlari o‘z zarariga ishlaydi. Taisiya o‘tadi guvohlikka; Zobunova, Pavlin domla, anavi karnaychi, hoh-ho, gunohi oz, deysanmi? Vasiyat qiluvchining aqli joyida bo‘lmaganini sobit qilib yuboramiz.
Ksyeniya. Voy, bu ishni qanday qilishga hayronman…
Myelaniya. Shu uchun senga o‘rgatayotirman-da! Ha-a sen, lip etib tega qolding! Men senga aytib edim. Bashkinga tekkin, deb.
Ksyeniya. A-a… Qachonlar bo‘lgan gap-u! Bu o‘zi ham burgutday emasmidi?.. O‘zing ham kunilab o‘lgansan…
Myelaniya. Men-a? Nima balo: jinni bo‘ldingmi?
Ksyeniya. Eslatib o‘tirish nega kerak…
Myelaniya. Yo Olloh! Kunilagan emishman! Men-a?
Ksyeniya. Prokofini nima qilamiz? Uning keragi yo‘qdir endi?
Myelaniya. Nega keragi bo‘lmasin? Chaqirdik, gapni bir joyga qo‘ydik — endi kerak emas emish! Sen menga xalaqit berma! Bor, uni tayyorlab olib kir. Taisya!

Taisya dahlizdan chiqib keladi.

Taisya. Hech narsa bilolmadim.
Ksyeniya chiqib ketadi.

Myelaniya. Nimaga?
Taisya. Hech narsa gapirmaydi u kampir.
Myelaniya. Nega gapirmasin? O‘zing yaxshilab, gapirtira olmagandirsan?
Taisya. Yo‘q, men gapirtirishga xo‘p urindim, u bo‘lsa, xuddi mushukka o‘xshab, hadeb fiqir-fiqir kuladi. Hammani so‘kadi.

Zinadan yugurib Shura tusha boshlaydi, uning ketidan Antonina, Tyatin. Sekin-sekin yuqoridan Zvontsov lar va Dostigayev lar tushib kelishadi. Propotyey indamasdan tayoq bilan ko‘kka va yerga chiziqlar tortadi. So‘ngra boshini quyi solib, o‘ychan to‘xtaydi.

Shura (otasi unga yugurib kelib). Bu nimasi tag‘in? Bu qanday tomosha?
Myelaniya. Sen jim tur!
Propotyey (qiynalganday). Xudodan tongan odam rohat qilmaydi bir dam! Uning ko‘ngli g‘ash, siqiq; soat bo‘lsa — tiq, tiq, tiq!.. Agar qudratim bo‘lsa, har ish qo‘limdan kelsa! Oh,oh, oh, ozod bo‘lardi dargoh! Undan o‘zga demasdan, men… Menmi? Men… yomon odam emasman! Kimga kelipti balo? Bilamiz, inshollo! O‘yna, shayton, xo‘p o‘yna, erking bor, toshib qayna! Yarim kechalar o‘tdi, sahar vaqti ham yetdi! Xo‘rozlar chaqirishdi, o‘liklar baqirishdi! Chaqiriqqa quloq solsin, xudodan qaytgan borsin! Yerning qornini yorsin, do‘zaxdan o‘rin olsin!..
Bulichov. Yaxshi o‘rgatiptilar seni…
Myelaniya. Xalaqit berma, Yegor, xalaqit berma!..
Propotyey. Endi nima qilamiz? Nimaga qoqilamiz?
Antonina (afsuslanib). Muning hech bir qo‘rqquligi yo‘q!
Propotyey. Falon-pistonlar o‘ldi, janozasi o‘qildi! Yig‘lab ko‘zni yoshlaymi yo bir o‘yin boshlaymi? Qani endi o‘ynaylik, o‘ynab-o‘ynab to‘ymaylik! (Ilgari depsinib turib, asta-asta ashula boshlaydi, keyin ashulani borgan sari avj oldirib, oxirida o‘ynab ketadi.) Yo Xalil, yo Zalil, yo Jalil, yo Dalil! Yo yomon, yo somon, yo quloq, yo suloq! Yo u kun, yo bu kun, hoy!.. Chor-chor, shahriyor, toshga ur, boshni yor! Do‘st qani — yo‘qlansa, hidlari qo‘lansa! Jing, jing, jing. Bir ko‘ring! Jim, jim, jim, o‘zi kim? Xudodan ayrilgan, qanoti qayrilgan; go‘rlarda daydigan, miyasi aynigan; shaytonga ergashgan, haq yo‘ldan adashgan; ming qarich poshnasi, alvasti — oshnasi; zaharlar — oshida, Azroil — boshida; voy-voy, hoy-hoy, shumi, bu Yegorboy…
Shura (qichqirib). Haydang buni!
Bulichov. Bu nimasi… Itlar… Siz meni qo‘rqitmoqchi bo‘lasizmi?
Zvontsov. Bu sharmandalikni bas qilish kerak.

Glafira Propotyey ning yoniga yugurib boradi, u o‘ynashdan to‘xtamay, Glafiraga tayoq o‘qtaladi.

Propotyey. Tin, tin, zin, zin; yomon jin, yomon jin…

Uning qo‘lidagi tayog‘ini tortib oladi.

Myelaniya. Sen kimsan? Kim bo‘lding sen?
Shura. Otajon, haydab yubor hammasini… Nega indamaysan?
Bulichov (qo‘lini to‘lg‘aydi). Shoshma… shoshma…

Propotey yerga o‘tirib, yana haligi ovozini chiqaradi, hushtak chaladi.

Myelaniya. Unga tegib bo‘lmaydi. Uning shu tobda jazavasi tutib qoldi! Uning kayfi baland!
Dostigayev. Munaqa kayf qilganlarni, onajon, tutib olib uradilar.
Zvontsov. Tur o‘rningdan… Yo‘qol darrov!
Propotyey. Qayerga? (Yana o‘sha ovozni chiqaradi.)
Kseniya yig‘laydi.

Elizavyeta. Muning ustaligini qarang… Ikki xil ovoz chiqaradi!
Bulichov. Yo‘qol hammang… Shuncha ko‘rganing yetar…
Shura (avliyoga qarab yer depsinib). Yo‘qol, afting qursin! Styopa, haydasang-chi muni!
Tyatin (Propotye yni yoqasidan oladi). Qani, turing, avliyo… Ketdik!
Taisya. U bugun uncha qo‘rqinch bo‘lgani yo‘q… Mundan ham qo‘rqunchroq bo‘lishga yaraydi bu… Agar araq ichirib qo‘ysak bormi?..
Myelaniya. Sen nega javrab yotirsan? (Betiga uradi.)
Zvontsov. Uyat emasmi?
Myelaniya. Kimdan uyalaman? Sendanmi?
Varvara. Tinchlaning, xola…
Ksyeniya. E, xudoyim… Bu qanday ahvol bo‘ldi?

Shura bilan Glafira Bulichovni divanga yotqizadilar, Dostigayev diqqat bilan uni qaraydi. Zvontsov lar Ksyeniya bilan Myelaniyani olib chiqib ketadilar.

Dostigayev (xotiniga). Yur, Liza, uyga qaytaylik! Bulichovning ahvoli yomon! Juda yomon… Undan keyin namoyish ketayotir… Qo‘shilmoq lozim.
Elizavyeta. G‘alati ovoz chiqarishini aytaman-da! Odamning aqliga ham kelmaydigan ovoz…
Bulichov (Sh u r aga). Shu hammasi — so‘fiy xotinning ishi…
Shura. Ahvoling og‘irlashdimi?
Bulichov. Bu… o‘lmagan odamning janozasini o‘qiganga o‘xshaydi.
Shura. Sen aytgin: ahvoling og‘irmi? Doktorga odam yuboraylikmi?
Bulichov. Kerak emas. Podsho bilan podsholik to‘g‘risidagi gapni u devona o‘zidan qo‘shdi… “Agar qudratim bo‘lsa, har ish qo‘limdan kelsa!” deydi. Eshitdingmi? Qo‘lidan kelmaydi!
Shura. U gaplarni unutish kerak…
Bulichov. Unutamiz! Sen boxabar bo‘lib tur. Ular tag‘in u yoqda Glafiraga ozor berib yurishmasin… Ko‘chada qanday ashula?
Shura. Sen o‘rningdan turma!
Bulichov. Darhaqiqat, fisqu fasod uyasi bo‘lgan bu mulku davlat mahv bo‘ladi. Hech narsa ko‘rolmayman… (O‘rnidan turib, stolga tayangani holda ko‘zlarini uqalaydi.) Sening mulku davlating emish… Mulku davlat bo‘ldimi shu? Yirtqichlar! Mulku davlat… Poku parvardigor emish… Yo‘q, bo‘lmaydi! Meni bemahal o‘limga hukm qilib qo‘yibsan, parvarish qiladigan parvardigor bo‘lasanmi? Nima uchun o‘limga hukm qilding? Hamma o‘ladi? Nega, axir? Hamma o‘lsa o‘laversin! Men nega o‘laman? (Tebranib oladi.) Xo‘sh, Yegor nega o‘ladi? (Hirqiroq ovoz bilan qichqiradi.) Shura… Glaxa! Doktorni chaqir! Hoy… Kim bor? Malʼunlar! Yegor Bulichov… Yegor!..

Shura, Glafira, Tyatin, Taisya kirishadi; Bulichov ularning oyog‘iga deyarlik yiqiladi. Deraza tashida qalin ashula ovozi. Glafira bilan Tyatin Bulichovni turgizishadi. Shura derazani ochadi, tashqaridan ashula oqini gurullab kiradi.

Bulichov. Nima gap bu? Janoza takbiri… Yana janoza! Shura! Kimlar ular?
Shura. Beri kel, beriroq… Ana, ko‘r!
Bulichov. Eh, Shura…

Parda.$kitap$, 1620) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yegor-bulichov', 'uz', 3, $kitap$Ilgaklar (hikoya)$kitap$, $kitap$….Biz o‘zimiz uch orqadosh edik: Syomka Kargoza, men va Mishka. Bu “Mishka” deganimiz, doim har narsaga muloyim kulib qaragan va doim mastlikdan qavarib turgan zor-zor ko‘k ko‘zli, sersoqol yolg‘on bir kishi edi. Biz o‘zimiz shahardan tashqarida, dalada: negadir “Oynak zavodi” atalmoqda bo‘lg‘an eski va yarim xaroba bir binoda turar edik; uning bunday atalmog‘i terazalarida bitta ham oynak yo‘qlig‘idan kelgandir, balki… Biz har qanday yumush bo‘lsa ham qilaverar edik: hovlilarning sahnlarini tozalardiq; ariqlar, yerto‘lalar, axlat chuqurlari kovlardik; eski bino va devollarni buzib berardik va bir dafʼa, hatto, tovuq katagi solmoqqa ham urunib ko‘rdik. Lekin, bu ishni biz bajara olmadiq: o‘z gardaniga olgan va vazifalariga doim astoydillik bilan qarab o‘rgangan Syomka bizning tovuq katagi solish hunariga oshno bo‘luvimizdan shubhalandi va bir kun xuddi tush vaqtida dam olib turgan chog‘imiz ediki, tovuq katagi yasamoq uchun qo‘limizga berilgan mixlar, ikkita yangi taxta va bitta oyboltani qovoqchiga berib keldi. Shu xususda bizni ishdan haydadilar; lekin to‘latib olmoq uchun bizda hech narsa bo‘lmag‘anliqdan daʼvo-maʼvo qilib o‘lturmadilar. Biz “quruq non bilan quruq suvg‘a” qanoat qilib qoldik va uchovimiz ham taqdirimizdan noroziliq belgilari ko‘rsata boshladiq, ki bunday vaqtlarda u holat juda tabiiy va qonuniy bo‘ladir.

Baʼzan u holat o‘tkir bir shakl kasb etar, butun muhitimizga qarshi bizda bir dushmanliq tuyg‘uvsi uyg‘otar va bizni “jinoiy qonunlar” maʼsuliyatiga qoldira turg‘an ancha serjanjal qahramonliqlarg‘a zavq etardi; Lekin umuman biz o‘zimiz “melanxolik” (savdoyi)larcha anqov bo‘lib, ovqat qayg‘usidan bo‘shamas va tirikchilikga foydasi tegmay turg‘an bir xil turmush taassurotidan juda oz mutaassib bo‘lardiq.

Biz uchovimiz ham, men uni qiziq deb bilib sizga aytib bermak istaganim voqeadan ikki hafta burun, “g‘ariblar qo‘shxonasi”da uchrashgan edik.

Ikki-uch kundan so‘ng biz uchovimiz do‘stlashib oldiq, qaerga bo‘lsa birga borardiq, biri-birimizning maqsad va tilaklarimizni inonib so‘zlashardik, qaysi birimizning qo‘limizga bir narsa kirsa hammamiz baham ko‘rishardik; umuman aytganda bizga juda yomon dushmanliq mamlasi*qilib kelgan hayotga biz ham o‘zaro va jimgina tadafiʼi va tajovuzi ittifoq bog‘lagan edik. Biz butun kun bo‘yi buziladigan, arralana turgan, kavlana turgan yoxud tashilaturgan bir ish axtarar, va agar shu xil ish topila qolsa, boshda juda zo‘r havaslar bilan kirishardik. Lekin ikki soat o‘tar-o‘tmas u ish bizning ko‘nglimizga urib qolardi, buning sababi shul bo‘lsa kerakkim, bizning har birimiz, o‘zini, masalan, axlat zovuri kavlash yoxud axlat zovurini tozalash singari ishlardan ko‘ra (bilmaganlar bilib qo‘ysinlarkim, keyingisi avvalgidan yomonroq) durustrak va yuqoriroq vazifalarni bajarishga belgilangan deb bilardi.

Shundan so‘ng Syomka u ishning tirikchilik uchun zarur bo‘lganiga ham ishonmay boshlardi.

Xo‘p, zovur kovlar ekanmiz… nima keragi bor buning? Yuvundi to‘kmoq uchun emish. Yuvundini sahnning o‘ziga to‘ka berilsa bo‘lmaydimi? Bo‘lmas emish, sasib ketar emish. Gapni qarang! Bekorchi bo‘lgandan so‘ng gapira berar ekan-da. Chunonchi masalan tuzlangan bodringni tashlading, u o‘zi kichkina narsa bo‘lgandan keyin nimasi sasir edi uning? Bir kun yotsa o‘zidan-o‘zi chirib… yo‘q bo‘lib ketadir. Bordi-yu chunonchi o‘lgan odamni olib chiqib oftobga tashlading, unda albatta, biroz sasiydi, nimaga desang, odam – juda ham azamat narsa.

Syomkaning mana shu xil fikrlari bizning ishga bo‘lgan hafsalalarimizni ancha sovutib qo‘yar edi… Agar ishni kundalik baholashib olgan bo‘lsaq, bu xil hafsala sovushlari bizga ko‘p foyda berardi, yo‘q, agar ishning hammasini birdan baholab olgan bo‘lsaq, ish bitmasdan ilgari pulni olib yeb qo‘yar edik. Shundan keyin xo‘jayinning oldig‘a borib qo‘shimcha haq so‘rardik, u bo‘lsa ko‘p vaqt bizni haydab solar va “bir dafʼa haqqini to‘laganimdan keyin politsiya yordami bilan bo‘lsa ham ishni bitkazdirib olaman” deb bizga do‘q urardi. Biz esa “och holda qanday ishlaymiz?” deb eʼtiroz qilar va ozmi-ko‘pmi qiziqqan bo‘lib qo‘shimcha haq ustida mahkam turib olardik va natijada aksari yutib ham chiqardik.

Bu ishimiz, albatta, yaxshi emas edi. Lekin insof qilganda, nihoyatda foydali edi; zotan hayotning o‘zi shunday o‘ng‘aysiz tuzilibdir, kim yaxshi bo‘lsa hamma vaqt foydali ishning ziddiga yaraydir, shunday bo‘lgandan keyin bizda ham ayb yo‘q.

Xo‘jayinlar bilan aytishuv vazifasini Syomka o‘z uhdasiga olar, o‘zining haqligini so‘zlarkan kuni bilan ezilgan va uning og‘irlig‘i ostida entikkan kishiday gapirib, o‘z vazifasini xuddi artistlar kabi juda yaxshi bajarardi…

Mishka bo‘lsa indamasdangina qarab turar, o‘zining ko‘m-ko‘k ko‘zlarini o‘ynatar, xuddi allanarsa aytmoqchi bo‘lib botinolmaganday, o‘zining yuvosh va marhamatli jilmayishlaridan to‘xtamasdi. U o‘zi zotan kamgap bo‘lib, yolg‘iz esrik vaqtlaridagina “nutq”qa o‘xshagan bir narsa aytib yuborardi. Shunday vaqtlarda ul:

– Hay o‘zimning birodarlarim! – deb so‘z boshlardi; xuddi shu vaqtda uning lablari allaqanday bo‘lib qaltirar, bo‘g‘uziga ham yo‘tal kelib qisilar va so‘zini boshlab qo‘ygandan keyin, qo‘li bilan tomog‘ini qisib turib bir yo‘talib oladir…

– X-xo‘sh? – deb bardoshsizliq bilan gap tashlab tomog‘ini qisib turib bir yo‘talib oladir…

– Hay o‘zimning birodarlarim! Bizlar, xuddi bir itday yashaymiz… hatto u bilan ham tenglasha olmaymiz… nima uchun bunday? Maʼlum emas. Ammo lekin aytmoq mumkin, ki, taqdir shuni xohlagandir. Hamma ish uning xohlaganicha bo‘ladir-ku… shunday emasmi, a, birodarlar? Mana shunday… Demak, biz o‘zimiz yomon odamlar bo‘lganimiz uchun it qatori kun ko‘rishga munosib ekanmiz. Biz yomon odamlarmiz, a? Mana shunday… shu uchun mana men hozir aytaman, kim biz itlarga kelishgani ham shu. Gapim rostmi? Demakki, bu qilmishimizga ko‘ra ekan. Demak, taqdirimizga tan bermagimiz lozim ekan-da…a? To‘g‘rimi?

O‘z o‘rtog‘ining bu vahimali va sinovchi savollariga qarshi Syomka:

– Ey ahmoq, – deya parvosiz javob qaytarardi.

Mishka esa xuddi gunohkorday siqilar, bir turli tortinchoqliq bilan jilmayar va mastlikdan yumulayozgan ko‘zlarini pilpillatib jim bo‘ladi.

Bir kun ishimiz o‘ngidan keldi.

Biz uchovimiz xaridor axtarib bozor aylanarkan jiddiy va burushqoq yuzli kichkina, qotma bir kampirga yo‘liqdiq. Kampirning boshi birishta* qaltiramoqda va shuning uchun vazmin kumush sopli katta ko‘zoynagi ham uchlik burni ustida doim o‘ynab turadir. Nursiz porlagan kichkinagina ko‘zlarini yiltiratib u tez-tez oynagini o‘nglardi.

Biz uchalamiz baravar ishtiyoq bilan unga tikilgan edik, u so‘radi:

– Bekormisiz? Ish izlaysizmi?

Bu savoliga Syomkadan hurmat bilan birlikda tasdiq javobi qaytgach, kampir: – Yaxshi, – dedi, – men uyimdagi eskirgan kichkina hammomchani buzdirib o‘rtasidagi zovurni tozalatdirmoqchi edim… Shunga qancha olasiz?

Bunga qarshi bizning Syomka muloyim va to‘g‘ri javob berdi:

– Endi xonim, bizga o‘sha nimaning chunonchi hammomingizning katta-kichikligini ko‘rishga to‘g‘ri keladi. Undan keyin o‘sha zovurning o‘zini ham… uning har xili bo‘ladir. Baʼzisi juda ham chuqur bo‘ladir…

Kampir bizni ko‘rsatgani olib ketdi va biz hammomni buzib o‘rtasidagi zovurni tozalab berishni besh so‘mga baholab olib, bir soatdan so‘ng ishga tushdik va abjirlik bilan “inistarapil”*larni qo‘zg‘ata boshladiq. Bu hammom eski va xarob bir bog‘ning burchagiga solingan edi. Undan biroz narida olucha daraxtlari orasida bir shiypon bor edi. Biz hammomchaning shipida turib ko‘rdik, kim shiypon ichida bir kursida uy egasi kampir o‘tirgan, tizzasiga zo‘r bir kitobni qo‘yib olib ixtimom bilan o‘qib o‘turadi… Baʼzan u biz tomonga diqqatli va chuqur bir nazar tashlaydir, shunda tizzasidagi kitob qimirlab uning zo‘r-zo‘r, qalaba kumushdan yasalgan ilgaklari quyoshda yaltirab ketadir…

Dunyoda buzishdan oson ish yo‘q.

Biz, qaqshagan va zaharli changlarning buruqsamalari orasida, har nafasda bir uchkurib*, bir yo‘talib, bir mishirib va ko‘zlarimizni arta-arta zo‘r berib ishlar edik. O‘z egasiga o‘xshagan qarri hammom ag‘darilib, yiqilib borardi…

Bizga Syomka qomanda* berardi:

– Qani, sur birodar, kuching boricha! – derdi u va to‘sunlar bir-bir ketin yerga qarab uchardi.

– Qanday kitob ekan u? Juda ulkan-a? – dedi Mishka xayol surib turib.

Bu vaqtda u o‘zi tayog‘ida tayangan, qo‘li bilan yuzidagi terlarini artar edi. Bir nafasda rangi o‘zgarib “mulat”ga aylandi; kaftiga tupurib ho‘llagach, qo‘liga tayog‘ini oldi-da, butun kuchi bilan ikki to‘sun orasidagi yoriqni mo‘ljallab turib urdi va mo‘ljallagan joyiga o‘rnatib qo‘ygach, yana boyagi o‘ychanlik bilan ilova qildi:

– “Injil” deyin desam, juda ham ulkan…

Syomkaning bilgisi keldi:

– Ha, senga nima? – deb so‘radi.

– Mengami? Hech…men o‘zim kitob eshituvni yaxshi ko‘raman… diniy kitob bo‘lsa agar… bizning qishloqda Afrikan degan bir sallat* bor edi, ana o‘sha, baʼzan Zabor* o‘qib qolardi… Xuddi nog‘ora chalganday qilib yaxshi o‘qurdi.

– Xo‘p, o‘qusa nima bo‘libdir? – deb, papirosni o‘rab turib yana so‘radi Syomka.

– Hech narsa… juda yaxshi edi deyman-da… So‘zini tushunmasam ham ishqilib juda taʼsirlik edi… Ko‘cha-ko‘yda sen uni sira eshitolmaysan… O‘zi anglashmaydir u, lekin ko‘ngilga aytilg‘anni sezib turasan kishi.

Syomka o‘z o‘rtog‘ining achchig‘iga tega boshladi:

– Gapingni uqib bo‘lmaydi sening… ishqilib sening daraxtzordagi to‘nkaday ahmoq ekaning maʼlum bo‘ladir…

– Maʼlum sening so‘kishingdan boshqa ishing yo‘q!.. – dedi Mishka va bir oh tortdi.

– Ahmoqlar bilan qanday gaplashadir kishi? Ularga gap uqdirib bo‘larmidi? Qani, sur-chi mana bu chirigan to‘sinni… ha, ha!

Tegrasi siniqlar bilan o‘ralg‘ani va o‘zi chang bulutlarig‘a ko‘milgani holda, hammomcha ham buzulib ketdi; yaqindagi daraxtlarning yaproqlari uning changlariga bo‘yaldilar. Iyul quyoshi bizning orqa va yelkalarimizni ayamay yondirar, terlarga botiradir…

Mishka yana gap boshladi:

– Kitobning muqovasida kumush ham bor.

Syomka boshini ko‘tardi va tikilganicha shiypon tomonga qaradi.

– Shundaqaga o‘xshaydir, – dedi u kaltagina qilib.

– Demak, Injil.

– Xo‘p, Injil bo‘ldi… nima chiqardi?

– Hech…

– Kumush desang cho‘ntagimda to‘lib yotibdir. Yo‘q, agar diniy kitob eshitging kelgan bo‘lsa, to‘ppa-to‘g‘ri kampirning oldiga borg‘il-da, “jindek o‘qib bering, ona”, degil. Biz, degil munday narsalardan mahrummiz, degil… ust-bosh, kiyim-kechagimizning mazasi yo‘qligidan kaliso*ga kirolmaymiz degil… dinimiz bo‘lsa, bizniki ham… toza… degil. Qani, bor!

– Chinakam… boraymi?

– Ha,bor…

Mishka qo‘lidagi tayoqni tashladi, ko‘ylagini o‘ngladi va uning yengi bilan betidagi changlarni artdi-da, hammomchadan irg‘ib pastga tushdi.

Syomka bir tomondan ishonchsiz jilmaygani va ikkinchi tomondan yovvoyi ko‘katlar orasidan shiyponga tomon ketib turgan o‘rtog‘ining qorasini juda qiziqish bilan kuzatgani holda:

– Haydab soladi seni, sen mardikorni… – deb g‘udurandi.

Mishka bo‘lsa novcha bo‘yi va shimarilgan iflos qo‘llari bilan, engisha-engisha, og‘ir-og‘ir tebranib, butalarga tega-tega vazmingina qadam bosar va tortinchoqlik bilan kalta-kalta kulib boradir, kampir o‘ziga tomon kelayotgan yalangoyoqqa boshini ko‘tarib qaradi va tinchgina turib ko‘zlari bilan uni “o‘lchab” oldi.

Uning ko‘zoynagining oynaklarida va kumush soplarida quyoshning shuʼlalari yiltillab o‘ynadilar.

Syomkaning taxminlariga xilof o‘laroq, kampir Mishkani haydab solmadi. Yaproqlarning shitirashlari orqasida biz Mishka bilan kampirning nima gaplashganlarini eshita olmas edik, lekin biz ko‘rib turamiz, kim Mishka sekingina kampirning oyog‘i oldig‘a o‘turayotir va endi uning burni kitobga tegay-tegay deb turadir. Uning yuzi ulug‘sifat va tinch, biz ko‘rib turamiz, kim u soqolidag‘i changlarni yo‘qotmoq uchun soqolini puflamakda, hadeb qimirlaydir va nihoyat bo‘ynini olding‘a cho‘zgan va kampirning qo‘llarig‘a intizorliq bilan tikilgani holda o‘xshovsiz bir vaziyatda o‘turib oldi. Kampir esa o‘zining qotma va kichkina qo‘llari bilan astagina kitob varaqlabyotir.

– A, ko‘ppak bolasi!… Dam olishning yo‘lini topdi-ya… Qani, yurmaysanmi biz ham bormaymizmi? Qarab o‘turamizmi? Ul u yerda maza qilib dam olsin-u, biz bu yerda u uchun ish qilayliqmi? Yure!

2-3 minutdan so‘ng biz ham, Syomka ikkovimiz o‘rtog‘imizning ikki yoniga bittadan joylandiq.

Kampir bizni indamasdan qarshi oldi, u yolg‘iz bizga bir tikilib qarab oldi-da, yana bir narsani aqtarib, kitobni varaqlay boshladi. Biz o‘zimiz toza va xushbo‘y yaproqlarning muhtasham, ko‘m-ko‘k chambaragi orasida o‘turardiq va boshimizdag‘i dilbar va muloyim, bulutsiz bir osmon yoyilg‘an edi. Baʼzan yengil bir shabada esib o‘tar, shunda daraxt yaproqlari allaqanday sirli bir un bilan shitirlashardilar; u un shunday unkim, hamma vaqt ko‘ngilni yumshatadir, unda allaqanday sokin va mushfiq hislar tug‘diradir va kishini, o‘zi aniq bo‘lmasa ham odamning o‘ziga yaqin bo‘lgan allanarsalar to‘g‘risida o‘ylashg‘a majbur qiladir; odamni ichki kirlardan tozalaydir, yoxud hech bo‘lmaganda u kirlar to‘g‘risida o‘ylashni vaqtincha tashlab turib yengil va toza nafas oluvga majbur qiladir…

Bir vaqt kampirning ovozi eshitildi:

– Iso Masihning ojiz bandasi Pavel…

Bu ovoz qarilarcha qaltirab va uzilib-uzilib chiqsa ham lekin o‘zi allaqanday taqvodorliq hamda jiddiy bir ulug‘sifatlik bilan to‘la edi. Uning ovozi chiqqan hamon Mishka ixlos bilan cho‘qinmoqqa, Syomka esa mumkin qadar qulay bir vaziyat olmoq uchun yerda pitirlamakga boshladi. Kampir o‘qishni to‘xtatmasdan Syomkaga bir ko‘z tashlab oldi.

“Men juda istaymankim, sizni bir ko‘rsam sizga o‘z saodatingiz uchun lozim bo‘lgan bir tuhfayi ruhonniy bersam, yaʼni siz bilan bir dinda bo‘lganimg‘a sizning va mening dinim bir bo‘lganig‘a shukurlar qilsam”.

Syomka haqiqiy bir maʼjusiy sifati bilan ovoz bilan bir esnadi, uning o‘rtog‘i esa ko‘m-ko‘k ko‘zlarini ko‘tarib taʼnali bir nazar tashladi va o‘zining butun chang bosibyotqan paxmoq boshini quyi soldi…

Kampir ham o‘qishni to‘xtatmasdan olayib Syomkaga qaradi va bu qarash Syomkani uyaltirdi. U burnini chimirdi, ko‘zlarini qisdi va esnashdan hosil bo‘lgan taassurotini yozmoq uchun bo‘lsa kerak, taqvodorlarcha chuqur bir oh tortdi.

Bir necha minut tinch o‘tdi. Bir xil ovozda, lekin sarahat bilan qilingan qiroat, tinchlandiruvchi bir taʼsir ichra qoldi.

– “Negakim, yerdagi har bir baxtsizliqqa ko‘kdan Allohning azob qapusi ochiladi va…..”

Birdan kampir Syomkaga qarab baqirdi:

– Nima kerak senga? – dedi.

U yumshoqliq bilan javob qaytardi:

– Mengami… hech! O‘qishingizda davom qilingiz, qulog‘im sizda.

Kampir achchiqlandi.

– Nega sen iflos qo‘llaring bilan ilgaklarni ushlab o‘turubsan?

– Qiziqib ketdim… negakim, ishi juda nozik ish, men o‘zim bilaman – bu ishdan menim ham xabarim bor…shu uchun ushlab ko‘rib edim.

Kampir quruq bir amr berdi:

– Menga qara! – dedi, – Aytib bergil menga, nima to‘g‘rida o‘qudim men?

– Marhamat qilingiz, marhamat men anglayman…

– Xo‘sh gapir.

– Vaʼz… Masalanki, yaʼni din xususida bir nasihat bo‘lsa kerak… juda oson va!… Juda haq gaplar to‘ppa-to‘g‘ri ko‘ngilni qo‘zg‘atadi!

Kampir xafa bo‘lib boshini chayqadi va hammamizni taʼnalik bir qarash bilan qarab chiqdi.

– Halok bo‘lgansiz siz… qotgan toshsiz siz… boring ishingizga!

Mishka hijilliq bilan uyalib turub dedi:

– Kampirning achchig‘i kelib qoldi shekilli.

Syomka esa boshini qashladi… esnadi, so‘ngra bog‘chaning tor yo‘lagidan orqasiga qayrilmay ketayotgan kampirga bir qaradi-da o‘ychan turib dedi:

– Kitobni ilgagi kumushdan, lekin …

So‘ngra allanarsani o‘ylab suyunganday og‘zini keng ochib bir kuldi.

U kun biz hammomchani tamom buzib bitirgan edik. O‘sha kechani hammom xarobasi yonida yotib o‘tkazdik, ertasi kuni suvlarga pishilib va botqoqlarga bulanib yurib, tushga qadar zovurni ham tozalab bitirdik-da, tashqarida uy oldida o‘ltirib bir-birimiz bilan gapirishib yaqinda to‘yib-to‘yib ovqat qilajagimizni tasvir qilishib xizmat haqi olmoq uchun uy egasini kuta boshladiq, o‘sha shirin tasvirlardan nariga o‘tmakga hech birimizda havas yo‘q edi…

Syomka, betoqatlik bilan, lekin yarim pichrab turub, jahl qilib gapirdi:

– Bu yalmog‘iz kampir, nima balo bo‘ldi, shu vaqtgacha chiqmaydir, – dedi – yo o‘lib-netib qolmadimi?

Mishka taʼna bilan boshini chayqadi:

– So‘kishini qarang muning, nimaga so‘kar ekan bu? Qari, sofiy bir kampir bo‘lsa, hadeb so‘kadi. Tabiati shu ekan-da, bu odamning…

– Tergadilar… – deya kuldi o‘rtog‘i, – tala qo‘ruqchisi.

Do‘stlarning bu shirin suhbati uy egasi kampirning kelishi bilan to‘xtaldi. U bizning yonimizga keldi va bizga pul uzatib turib, jirkanish bilan dedi:

– Mang… oling va yo‘qoling. Men hammomchadan chiqqan yog‘ochlarni sarjin qildirmoqchi edim, o‘shani ham sizga topshiray deb edim, lekin siz unga ham arzimayturgan odamlar ekansiz.

Hammomchaning yog‘ochlarini sarjin qilishga ham arzimagan bizlar (zotan hozir unga ehtiyojimiz ham yo‘q edi), indamasdan pulni oldiq-da jo‘nab qoldiq.

Darvozadan chiqar-chiqmas Syomka gap boshladi:

– Uni qarang-a, qari alvastini qarang-e, arzimas emishmiz, arvoq baqa! O‘quyber endi kitobingni…

So‘ngra, u qo‘lini cho‘ntagiga soldi-da, maʼdandan qilingan ikkita porloq narsa oldi va ko‘z-ko‘z qilib bizga ko‘rsata boshladi.

Mishka to‘xtadi va u narsani ko‘rishga qiziqib bo‘ynini oldinga va Syomkaning baland ko‘tarilgan qo‘liga tomon cho‘zdi.

– Ilgaklarni uzib oldingmi? – deb, ajabsinib so‘radi u Syomkadan.

– Xuddi o‘zlari… kumushdan… kim olmaydi deysan bir so‘mga?

– A, padariy! Qachon olib eding? Berkit, ayb bo‘ladi…

– Berkitaman…

So‘ngra uchovimiz ham indamasdan keta boshladiq.

Mishka o‘ychan-o‘ychan o‘ziga gapirib borardi:

– Boplabdir… shart etibdir-da, uzib olibdir. Qarang e… Lekin o‘zi yaxshi kitob edi… kampir… endi bizdan xafa bo‘ladi-da…

Syomka piching ota boshladi:

– Yo‘q, ey… unday dema! Kampir o‘zi sizni yana qaytib chaqiradi-da, bizga choy-chaqa beradi….

– Xo‘sh, qanchaga sotasan o‘shaningni?

– Bo‘ladigani to‘rt yarim tanga, bir pul ham kamaytirmayman… o‘zimga qimmat tushgan… ko‘rdingmi, tirnog‘i qayrildi!

Tortinibroq so‘radi Mishka:

– Menga sotaqol…

– Senga? Nima qilmoqchisan ilgak taqmoqchimisan… Ol, juda kelishadi bu ilgak… sening shu kepatangga!

So‘ngra Mishka ovozini pastlatib, yalinibroq so‘radi:

– Yo‘q rost aytaman, sotg‘il.

– Ol deb yotirman-ku… necha pul berasan?

– So‘rayber… ish haqidan qancha tegadi menga?

– Olti tanga…

– Munga qancha berayin?

– Bir so‘m…

– Do‘stingga… arzonroq qil-da.

– Ey ahmoq, senga nima keragi bor?

– Sen sotaber.

Oxirida savdo bo‘ldi va ilgaklar to‘qson tiyin baravariga Syomkadan Mishkaga o‘tdi.

Mishka to‘xtadi-da, paxmoq boshini quyi solib, qoshini chimirib va u ikki bo‘lak kumushga tikilib qaray-qaray ularni ikki qo‘lida o‘ynata boshladi.

Syomka unga yo‘l ko‘rsatdi:

– Burningga o‘tkazib olg‘il, burningga…

Mishka jiddiy eʼtiroz qildi:

– Nega? Hech unday qilmayman. Men ularni kampirning o‘ziga eltib beraman. “Biz, deyman, onajon, bilmasdan olib ketibmiz, mana bu narsangni deyman, endi yana, deyman, o‘z joyiga joylab qo‘yg‘il, yaʼni o‘sha kitobning o‘ziga”, deyman. Lekin sen buni tagi bilan qo‘shib yulgan ekansan… muni qandaq qildiq endi?

– Hoy, laʼnati, sen hali chinakam eltib bermakchimisan? – dedi hayron bo‘lib, og‘zini ochib qolgan Syomka.

– Bo‘lmasam-chi? Ko‘rib turibsanki, o‘zi shunaqa kitob butun bo‘lib turmasa bo‘lmaydir… uni burdalab o‘ynash yaramaydi…

– Kampir ham xafa bo‘ladi, u o‘lim oldidagi narsa…..birodarlarim. Shu yerda tura turinglar, men chopib borib kelaman.

Biz uni to‘xtatib qolguncha bo‘lmay, u kata-katta qadam bosib, muyilishdan u yoqda yo‘qoldi.

Bu ishning tagiga va undan chiqajak natijalarga tushungan Syomkaning joni chiqdi:

– Juda bo‘lmag‘ur narsa ekan muning! – dedi.

Ikki so‘zning birida yomon-yomon so‘kinib, u meni ko‘ndirishga urunib qoldi:

– Yur tezrak, yo‘qsa bizni ham rasvo qiladir. Uning qo‘li orqasiga bog‘langan o‘tirgandir o‘zi ham… Alvasti kampir bo‘lsa, mirshabga odam yuborgandir! Yur endi. Sen ham bo‘lmasa o‘sha kasofatga ergashib, hay, bekordan bekorga avaxtaga soldirib qo‘yadir seni ham! Yo‘q, odam emas uning!.. Qanday qing‘ir ko‘ngil o‘z o‘rtog‘iga shunday yomonliqni ravo ko‘radi, a?! Ey, qudratingdan xudo! Odamlar ham lekin g‘alati bo‘lg‘an-da, yur, hay laʼnati, nimaga qotib qolding? Kutasanmi? Kutaver padaringga laʼnat sen o‘g‘rilarning! Tuf yuzingga, laʼnatilar, yurmaysanmi? Qolaber bo‘lmasa…

Men Mishkaning o‘sha kampir bilan nimalar qilishini “totdirgach” Syomka, biqinimg‘a qarab musht bilan kuchlik bir zarb tushirdi-da, bir zumda ko‘z oldimdan yo‘q bo‘ldi.

Men Mishkaning o‘sha kampir bilan nimalar qilishini bilmak istar edim, shu uchun sekingina kampirning uyiga qarab yurdim. Birorta tahlika yoxud o‘ng‘aysizliqqa uchrarman degan ehtimol menda yo‘q edi.

Va men yanglishmagan ekanman.

Kampirning uyiga kelib devorning yorug‘idan qarab edim, yolg‘iz mana bu holni ko‘rib mana bu ovozlarni eshita oldim: kampir, qo‘lida Injilning ilgaklari bo‘lgani holda zinaning pog‘onasida o‘turadi va ko‘zoynagi orqali sinovchi va o‘tkur qarashlar bilan menga orqasini qilib turgan Mishkaga qaraydir!

Kampirning itdek ko‘zlaridagi porlash harchand keskin va quruq bo‘lsa hamki lablarining ikki chekkasidagi terilarining yumshoq bir qatlam hosil o‘tganliklari ko‘rildi, bundan kampirning o‘z mushfiq tabbasumini, yaʼni kechirim tabbasumini berkitmak istagani anglashilardir.

Kampirning orqasidan yana uchta basharaning qarab turgani ko‘rindi: ularning ikkitasi xotin kishilar bo‘lib, biri qizil yuzli va sergul ro‘molli, yana biri yalangbosh ikkinchi xotinning yelkasidan esa bir erkakning basharasi ko‘rildi.

U erkak Mishkaga qarab ko‘zlari bilan g‘alati himolar qilar va unga go‘yo: “Tezroq qochib qol!” demakchi bo‘lardi.

Mishka bo‘lsa, anglatmoq qasdida imillab-imillab so‘zlardi:

– O‘zi tansiq bir kitob ekan, bizni so‘kadi, siz hayvonsiz, itsiz, ko‘ppaksiz, deydi. O‘zim ham o‘ylab ko‘rdim, rost, dedim. Asl haq gap, dedim… Biz, dedim, hammamiz chinakam yaramas… bo‘lmag‘ur odamlarmiz dedim! Shunday bo‘lsa ham yana o‘yladim: uy egasi bir kampir, dedim, uning bor-yo‘g‘i, butun quvonchi, balki shu birgina kitobdir, dedim. Endi ilgakka kelsak… “qanchaga olar edi o‘zini birov?” dedim. Agarda kitob bilan birga bo‘lsa unda qimmati bor! Shundan keyin o‘yladim: “Kel dedim, shu narsani kampirning o‘ziga olib borib berayin-da, qari narsani bir suyuntirayin dedim. O‘zimiz ham hozir rizqimizga yarasha bir narsa ishlab ham olganmiz, dedim, yaxshi qolinglar. Men ketdim.

Kampir uni to‘xtatdi:

– To‘xta! – dedi u. – Sen mening kecha o‘qub berganlarimga tushunganmisan?

– Menmi? Men tushuna olarmidim? Eshitishga bo‘lsa eshitamanu… O‘shanda ham qanday eshitasan deng. Bizning quloqlarimizga xudoning gapi kirarmidi? Biz uni tushuna olmaymiz… Xayr endi …

– Xo-o-ov, – deb bir cho‘zib qo‘ydi kampir, – yo‘q, sen soshilmay tur hali…

Mishka butun hovliga eshittirib, qattiq bir oh tortdi va turgan joyidan xuddi ayiq kabi debsanmakga boshladi.

Aftidan o‘zining haligi gaplari o‘ziga og‘ir tuyula boshladi.

– Yana o‘qib bersam eshitasanmi?

– Imm… o‘rtoqlarim kutib qolishdi.

– Tashla u o‘rtoqlaringni… O‘zing yaxshi yigitsan, tashla ularni.

– Mishka tinchgina rozilik berdi:

– Xov, – dedi u sekingina.

– Tashlaysanmi? A?

– Tashlayman.

– Hay barakalla… Esing bor… O‘zing hali yosh bolasan…Soqoling bo‘lsa shu qadarki… belingga tushadi. Xotining bormi?

– Yo‘q o‘lib ketgan…

– Nega ichkilik ichasan? Sen o‘zing piyonistamisan-a?

Mishka mahzun javob berdi:

– Ha piyonistaman, ichaman. Nega deysizmi? Esim yo‘qligidan ahmoqman, shu uchun ichaman. Albatta, odamda es degan narsa bo‘lsa… u odam axir o‘z-o‘zini halok qilib o‘tiradimi?

– Fikring to‘g‘ri… unday bo‘lsa esingni top… sen esingni topib ol-da, haq yo‘lga kir… Kalisoga yur… Allohning so‘zlarini eshit. Hamma hikmat o‘shanda.

Mishka xuddi anglaganday bo‘lib gapirdi:

– Ha, albatta…

– Men senga yana o‘qub beraman, eshitasanmi?…

– Buyuringiz…

Kampir o‘tirgan yerida allaqaerdan Injilni topdi-da, varaqlay boshladi va birozdan so‘ng butub hovli yuziga uning qaltiroq ovozi yoyildi:

– “Shunday qilib, ey birovning hukmini qiluvchi inson, ogoh bo‘lgilkim, birovga chiqargan hukming bilan haqiqatda o‘zingni mahkum qilgan bo‘larsan, choraki boshqani hukm qilmoq bilan ayni o‘shani qalgan bo‘larsan!”

Mishka boshini bir tarz chayqatib va chap yelkasini qashib qo‘ydi.

“Ayo sen, ey inson, hukmi ilohdan qochib qutulaman deb o‘ylaysanmi?”

Mishka yig‘lamsirab boshladi:

– Xonim, ruxsat bering, menga xudo haqqi… ikkinchi bor kelarman-uv, yaxshilab tinglayman… shu topda juda yomon qornim ochib ketdi…Kecha oqshomdan beri hech narsa yeganimiz yo‘q… Kampir achchiq qilib kitobni yopdi.

Hovli yuziga: – Boraqol! – degan uzuk va keskin bir ovoz yoyildi…

– Qulluq sizga aztahidil, – dedi Mishka va shu bilan yugurar darajada tezlik bilan darvoza tomonga yurdi…

U chiqqach hovli bo‘ylab:

– Gunohkor qullar… dillari qora bularning! – degan bir shivirlash taqib etdi uni…

Yarim soatdan so‘ng biz u bilan birga bir mayxonada choy-non ichgali o‘tirgan edik.

Mishka yoqimli ko‘zlari bilan jilmayib turub boshdan o‘tganlarni menga ayta boshladi:

– Xuddi parma bilan teshib tashladi meni u kampir! Turaman-da o‘ylayman… Ey xudo! Nega bordim men o‘shaning oldiga! Qiynalgani borgan ekanman!…Qo‘limdan ilgakni olib o‘zimni qo‘yib yubora qolsa-ku bo‘ladi-ya, muning o‘rniga u meni hadeb gapga tutadi. Juda g‘alati xalq-da! Sen bularga insof bilan muomala qilay desang ular o‘z bilganlarini qiladilar… Men oppoq va toza ko‘ngil bilan borib “mang, onajon, ilgagingizni; mendan o‘pkalamang” desam… U aytadiki, “yo‘q, to‘xta, nega olib kelding muni? Shuni aytib ber!” ezdi-ey shunday qilib, ichak-chavog‘imni… uning gaplarini eshitaverib terlarga botib ketdim… Rost, azbaroyi xudo. Va u o‘zining nihoyasiz, yumshoq jilmayishini sira uzmadi…

Achchiqlangan va qovog‘i soliq Syomka unga jiddiy qilib dedi:

– O‘lganing yaxshi, po‘k to‘ngak! Yo‘qsa, bu ishlaring bilan sen erta-indin yo chivin yo burgaga yem bo‘lib ketasan…

– Bo‘ldi! Sendan kela turgani shu, qo‘y, endi ishning saranjom topqanig‘a… Bir istakandan urub tashlayliq. Chinakam bu qiziq ishning saranjom topqani sharafiga uchovimiz birgalikda bir istakandan ko‘tardik.$kitap$, 1423) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
