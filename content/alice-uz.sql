-- Alice Harikalar Diyarında — UZ çevirisi (12 bölüm). Tekrar çalıştırılabilir.
-- Önce İngilizce Alice kitabını yönetim panelinden EPUB ile eklemiş olmalısın.
do $do$
declare b text;
begin
  select e.book_id into b from public.editions e
   where e.lang = 'en' and e.title in ('Alice’s Adventures in Wonderland', 'Alice''s Adventures in Wonderland')
   order by (e.title = 'Alice’s Adventures in Wonderland') desc limit 1;
  if b is null then
    raise exception 'İngilizce Alice kitabı bulunamadı. Önce yönetim panelinden EPUB ile ekle.';
  end if;
  insert into public.editions (book_id, lang, title) values (b, 'uz', $kitap$Alisa Mo'jizalar mamlakatida$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
  delete from public.chapters where book_id = b and lang = 'uz' and idx >= 12;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 0, $kitap$I: Quyon iniga tushib$kitap$, $kitap$Alisa qirg'oqda opasining yonida o'tirishdan va qiladigan hech ishi yo'qligidan juda zerika boshlagan edi: bir-ikki marta opasi o'qiyotgan kitobga mo'ralab qaragan edi, ammo unda na rasm bor edi, na suhbat. “Rasmsiz, suhbatsiz kitobning nima keragi bor?” deb o'yladi Alisa.

Shunday qilib, u ichida (qo'lidan kelgancha, chunki issiq kun uni juda uyqusiragan va g'o'r qilib qo'ygan edi) moychechakdan marjon to'qishning zavqi o'rnidan turib moychechak terish mashaqqatiga arziydimi-yo'qmi deb o'ylab o'tirgan edi, birdan pushti ko'zli bir Oq Quyon yonginasidan yugurib o'tdi.

Bunda unchalik ajablanarli narsa yo'q edi; Alisa Quyonning o'ziga o'zi “Voy-voy! Voy-voy! Kechikib qolaman!” deganini eshitishni ham juda g'alati deb bilmadi (keyinroq bu haqda o'ylaganida, bunga hayron qolishi kerak edi, degan fikr xayoliga keldi, ammo o'shanda hammasi juda tabiiy tuyulgan edi); lekin Quyon haqiqatan ham nimchasining cho'ntagidan soat chiqarib, unga qaradi-da, shoshib yo'lida davom etganida, Alisa sakrab o'rnidan turdi, chunki u ilgari na nimcha cho'ntagi bor, na o'sha cho'ntakdan chiqaradigan soati bor quyonni ko'rmaganligi birdan xayolidan yalt etib o'tdi; qiziqishdan yonib, dala bo'ylab uning ortidan yugurdi va baxtiga, Quyonning to'siq ostidagi katta quyon iniga sho'ng'iganini ko'rishga ulgurdi.

Bir zumdan so'ng Alisa ham uning ortidan pastga tushib ketdi, u yerdan qanday chiqishini bir marta ham o'ylab ko'rmay.

Quyon ini bir muncha joygacha tunneldek to'g'ri ketar, keyin birdan pastga sho'ng'ir edi; shunchalik birdanki, Alisa to'xtash haqida o'ylashga ham ulgurmay, o'zini juda chuqur quduqdan pastga qulab tushayotganini ko'rdi.

Yo quduq juda chuqur edi, yo u juda sekin tushayotgan edi, chunki pastga tushar ekan, atrofga qarashga va bundan keyin nima bo'lishini o'ylashga vaqti mo'l edi. Avval u pastga qarab, qayerga borayotganini bilishga urindi, ammo hech narsani ko'rib bo'lmaydigan darajada qorong'i edi; keyin quduqning devorlariga qaradi va ular javonlar va kitob tokchalari bilan to'la ekanini payqadi; u yer-bu yerda qoziqlarga osilgan xaritalar va rasmlarni ko'rdi. U o'tib ketayotib tokchalardan biridan bir banka oldi; unda “Apelsin murabbosi” deb yozilgan edi, ammo uning bo'sh ekanini ko'rib qattiq hafsalasi pir bo'ldi: birovni o'ldirib qo'yishdan qo'rqib, bankani pastga tashlagisi kelmadi, shuning uchun yonidan o'tib ketayotib uni javonlardan biriga qo'yishga ulgurdi.

“Ana xolos!” deb o'yladi Alisa o'ziga o'zi, “shunday yiqilishdan keyin zinadan dumalab tushish menga hech gap emas! Uydagilar meni qanchalik jasur deb o'ylashadi! Hatto uyning tomidan yiqilsam ham, bu haqda churq etmayman!” (Bu, ehtimol, rost edi.)

Pastga, pastga, pastga. Bu yiqilishning oxiri bo'lmaydimi? “Qiziq, shu paytgacha necha mil yiqildim ekan?” dedi u ovoz chiqarib. “Yerning markaziga yaqinlashib qolgan bo'lsam kerak. Qani, ko'raylik: bu to'rt ming mil pastda degani, menimcha⁠—” (chunki Alisa maktabdagi darslarda shunga o'xshash bir nechta narsalarni o'rgangan edi, garchi tinglaydigan hech kim yo'qligi uchun bilimini ko'rsatish uchun bu unchalik yaxshi fursat bo'lmasa ham, uni takrorlash baribir yaxshi mashq edi) “⁠—ha, masofa taxminan shunday⁠—ammo qiziq, qaysi Kenglik yoki Uzunlikka yetib keldim ekan?” (Alisa Kenglik nima ekanini ham, Uzunlik nima ekanini ham bilmasdi, ammo ularni aytish uchun chiroyli, salobatli so'zlar deb o'ylardi.)

Bir ozdan keyin u yana boshladi. “Qiziq, yerni teshib o'tib ketarmikanman! Boshi bilan pastga qarab yuradigan odamlar orasiga chiqish qanchalik kulgili bo'ladi! Antipatiyalar, menimcha⁠—” (bu safar tinglaydigan hech kim yo'qligidan ancha xursand bo'ldi, chunki bu so'z unga sira to'g'ri eshitilmadi) “⁠—ammo ulardan bu mamlakatning nomini so'rashim kerak bo'ladi, albatta. Kechirasiz, xonim, bu Yangi Zelandiyami yoki Avstraliyami?” (va shu gapni aytayotib ta'zim qilishga urindi⁠—havoda qulab tushayotib ta'zim qilayotganingizni bir tasavvur qiling! Sizningcha, uddalay olarmidingiz?) “Bunday savol berganim uchun u meni qanchalik nodon qizcha deb o'ylaydi! Yo'q, so'rash aslo yaramaydi: balki biror joyda yozilganini ko'rarman.”

Pastga, pastga, pastga. Qiladigan boshqa hech ish yo'q edi, shuning uchun Alisa tez orada yana gapira boshladi. “Dina bu kecha meni juda sog'insa kerak!” (Dina mushuk edi.) “Choy vaqtida uning sut likopchasini unutishmasa edi. Dinajonim! Qani endi bu yerda men bilan bo'lsang! Havoda sichqon yo'q, afsuski, ammo ko'rshapalak tutishing mumkin, u ham sichqonga juda o'xshaydi, bilasan-ku. Ammo mushuklar ko'rshapalak yermikan?” Shu yerda Alisaning uyqusi kela boshladi va tush ko'rayotgandek o'ziga o'zi takrorlab turdi: “Mushuklar ko'rshapalak yeydimi? Mushuklar ko'rshapalak yeydimi?”, ba'zan esa “Ko'rshapalaklar mushuk yeydimi?”, chunki ikkala savolga ham javob bera olmagani uchun qaysi birini so'rashining unchalik farqi yo'q edi. U mudray boshlaganini his qildi va endigina tushida Dina bilan qo'l ushlashib yurganini, unga juda jiddiy ohangda “Qani, Dina, rostini ayt: hech ko'rshapalak yeganmisan?” deyayotganini ko'ra boshlagan edi, birdan, gup! gup! bir uyum xashak va quruq barglar ustiga tushdi va yiqilish tugadi.

Alisaning hech yeri lat yemagan edi va u bir zumda sakrab o'rnidan turdi: yuqoriga qaradi, ammo tepasi zim-ziyo edi; oldida yana bir uzun yo'lak bor edi va Oq Quyon hali ham ko'rinib turar, shoshib yo'lak bo'ylab ketayotgan edi. Bir lahza ham boy berib bo'lmasdi: Alisa shamoldek yugurdi va Quyonning burilishda “Oh, quloqlarim va mo'ylovlarim, qanchalik kech bo'lib ketyapti!” deganini eshitishga ulgurdi. U burilishga yetganda Quyonning ortidan yaqin edi, ammo Quyon endi ko'rinmasdi: u o'zini shiftdan osilib turgan bir qator chiroqlar bilan yoritilgan uzun, pastak zalda ko'rdi.

Zalning har tomonida eshiklar bor edi, ammo hammasi qulf edi; Alisa bir tomondan pastga, ikkinchi tomondan yuqoriga borib, har bir eshikni sinab ko'rgach, bu yerdan qanday chiqib ketishini o'ylab, g'amgin holda zalning o'rtasidan yurdi.

Birdan u butunlay qalin shishadan yasalgan kichkina, uch oyoqli bir stolga duch keldi; uning ustida jitdakkina oltin kalitdan boshqa hech narsa yo'q edi va Alisaning birinchi o'ylagani, bu kalit zaldagi eshiklardan biriniki bo'lsa kerak, degan fikr bo'ldi; ammo, afsus! yo qulflar juda katta edi, yo kalit juda kichkina edi, nima bo'lganda ham, u hech birini ochmadi. Biroq ikkinchi marta aylanib chiqqanida, u avval payqamagan pastak bir pardaga duch keldi va uning ortida balandligi o'ttiz santimetrcha bo'lgan kichkina eshik bor edi: u kichkina oltin kalitni qulfga solib ko'rdi va katta quvonch bilan kalit to'g'ri kelganini ko'rdi!

Alisa eshikni ochdi va u kalamush inidan unchalik katta bo'lmagan tor bir yo'lakka ochilishini ko'rdi: u tiz cho'kdi va yo'lak orqali siz umringizda ko'rgan eng go'zal bog'ga qaradi. U o'sha qorong'i zaldan chiqib, o'sha rang-barang gulzorlar va salqin favvoralar orasida aylanib yurishni qanchalik istardi, ammo eshikdan hatto boshini ham o'tkaza olmasdi; “Boshim o'tganda ham,” deb o'yladi bechora Alisa, “yelkalarimsiz uning unchalik foydasi yo'q. Oh, qani endi durbindek yig'ilib qola olsam! Menimcha, uddalay olardim, faqat qanday boshlashni bilsam bas.” Chunki, bilasizmi, so'nggi paytlarda shunchalik g'aroyib narsalar yuz bergan ediki, Alisa haqiqatan ham imkonsiz narsalar juda kam, deb o'ylay boshlagan edi.

Kichkina eshik yonida kutib turishning ma'nosi yo'qdek edi, shuning uchun u stolga qaytdi, ustida yana bir kalit, yoki hech bo'lmasa odamlarni durbindek yig'ish qoidalari yozilgan kitob topishga yarim-yorti umid qilib: bu safar uning ustida kichkina shisha topdi (“bu, shubhasiz, ilgari bu yerda yo'q edi,” dedi Alisa) va shishaning bo'ynida katta harflar bilan chiroyli qilib “Meni ich” deb yozilgan qog'oz yorliq bor edi.

“Meni ich” deyish oson edi, ammo dono kichkina Alisa buni shoshib qiladigan emas edi. “Yo'q, avval qarab ko'raman,” dedi u, “ustida ‘zahar’ deb yozilganmi yoki yo'qmi”; chunki u do'stlari o'rgatgan oddiy qoidalarni eslamaganlari uchun kuyib qolgan, yovvoyi hayvonlarga yem bo'lgan va boshqa noxush ko'rgiliklarga duch kelgan bolalar haqida bir nechta yoqimli kichik hikoyalar o'qigan edi: masalan, qip-qizil cho'g'dek qizdirilgan temir kosovni uzoq ushlab tursangiz, qo'lingizni kuydiradi; barmog'ingizni pichoq bilan juda chuqur kesib olsangiz, odatda qon oqadi; va u hech qachon unutmagan ediki, ustiga “zahar” deb yozilgan shishadan ko'p ichsangiz, ertami-kechmi u sizga yoqmasligi deyarli aniq.

Biroq bu shisha ustiga “zahar” deb yozilmagan edi, shuning uchun Alisa tatib ko'rishga jur'at qildi va uni juda mazali deb topib (aslida, uning olchali pirog, quymoq, ananas, qovurilgan kurka go'shti, iris va sariyog' surtilgan issiq qovurilgan non aralashgan qandaydir ta'mi bor edi), uni tezda ichib tugatdi.

“Qanday g'alati tuyg'u!” dedi Alisa. “Men durbindek yig'ilayotgan bo'lsam kerak.”

Haqiqatan ham shunday edi: endi uning bo'yi atigi yigirma besh santimetr edi va o'sha go'zal bog'ga olib boradigan kichkina eshikdan o'tish uchun endi aynan to'g'ri o'lchamda ekanini o'ylab, yuzi yorishib ketdi. Ammo avval yana kichrayib ketadimi-yo'qmi, buni ko'rish uchun bir necha daqiqa kutdi: bu haqda biroz xavotirda edi; “Chunki bu, bilasanmi,” dedi Alisa o'ziga o'zi, “men shamdek butunlay o'chib qolishim bilan tugashi mumkin. Unda men nimaga o'xshardim ekan?” Va u sham o'chirilgandan keyin sham alangasi nimaga o'xshashini tasavvur qilishga urindi, chunki bunday narsani hech qachon ko'rganini eslay olmadi.

Bir ozdan keyin boshqa hech narsa bo'lmayotganini ko'rib, u darhol bog'ga kirishga qaror qildi; ammo, afsus, bechora Alisa! Eshikka yetganda kichkina oltin kalitni unutib qoldirganini payqadi va uni olish uchun stolga qaytganida, unga sira qo'li yetmasligini ko'rdi: u kalitni shisha orqali yaqqol ko'rib turardi va stol oyoqlaridan biriga tirmashib chiqish uchun bor kuchini sarfladi, ammo oyoq juda silliq edi; urinaverib holdan toygach, bechora jajji qiz o'tirib oldi-da, yig'lab yubordi.

“Bas qil, bunday yig'lashning foydasi yo'q!” dedi Alisa o'ziga ancha qattiq ohangda; “Senga maslahatim, shu daqiqada to'xta!” U odatda o'ziga juda yaxshi maslahatlar berardi (garchi ularga juda kam amal qilsa ham), ba'zan esa o'zini shunchalik qattiq koyirdiki, ko'zlariga yosh kelardi; bir marta esa o'ziga qarshi o'ynayotgan kroket o'yinida o'zini aldagani uchun o'z qulog'ini cho'zishga uringanini eslardi, chunki bu g'alati bola o'zini ikki kishidek ko'rsatishni juda yaxshi ko'rardi. “Ammo hozir ikki kishi bo'lib ko'rsatishning foydasi yo'q!” deb o'yladi bechora Alisa. “Axir mendan bitta obro'li odam bo'ladigan miqdor ham deyarli qolmadi-ku!”

Tez orada uning ko'zi stol ostida yotgan kichkina shisha qutiga tushdi: u qutini ochdi va ichida ustiga mayiz bilan chiroyli qilib “Meni ye” deb yozilgan juda kichkina pirojnoe topdi. “Mayli, yeyman,” dedi Alisa, “agar meni kattalashtirsa, kalitga qo'lim yetadi, agar kichraytirsa, eshik tagidan emaklab o'taman; shunday qilib, har ikki holda ham bog'ga kiraman, qaysi biri bo'lishi menga baribir!”

U bir oz tishladi va qaysi tomonga o'sayotganini bilish uchun qo'lini boshining tepasiga qo'yib, xavotir bilan o'ziga o'zi “Qaysi tomonga? Qaysi tomonga?” dedi va o'sha o'lchamda qolganini ko'rib, ancha hayron bo'ldi: albatta, odam pirojnoe yeganda odatda shunday bo'ladi, ammo Alisa g'aroyib narsalardan boshqa hech narsa kutmaslikka shunchalik o'rganib qolgan ediki, hayotning odatdagidek davom etishi unga juda zerikarli va bema'ni tuyuldi.

Shunday qilib, u ishga kirishdi va tez orada pirojnoeni yeb tugatdi.$kitap$, 639) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 1, $kitap$II: Ko'z yoshlar hovuzi$kitap$, $kitap$“Borgan sari g'alati-yu g'alatiroq!” deb qichqirdi Alisa (u shunchalik hayron bo'lgan ediki, bir lahzaga to'g'ri gapirishni ham butunlay unutib qo'ydi); “endi esa dunyodagi eng katta durbindek cho'zilib ochilyapman! Xayr, oyoqlarim!” (chunki u pastga, oyoqlariga qaraganida, ular shunchalik uzoqlashib ketgan ediki, deyarli ko'zdan g'oyib bo'layozgandek edi). “Oh, bechora jajji oyoqlarim, endi sizlarga poyabzal va paypoqlaringizni kim kiygizib qo'yarkan, jonginalarim? Men qila olmasligimga aminman! Siz bilan ovora bo'lish uchun men juda uzoqda bo'laman: o'zlaringiz qo'lingizdan kelgancha uddalanglar;⁠—ammo ularga yaxshi muomala qilishim kerak,” deb o'yladi Alisa, “bo'lmasa, balki men borishni istagan tomonga yurishmas! Qani, o'ylab ko'ray: har Yangi yilda ularga bir juft yangi etik sovg'a qilaman.”

Va u buni qanday uddalashini o'zicha rejalashtirishda davom etdi. “Ularni pochta orqali yuborish kerak bo'ladi,” deb o'yladi u; “odamning o'z oyoqlariga sovg'a yuborishi qanchalik kulgili bo'ladi! Manzil ham qanchalik g'alati ko'rinadi!

Hurmatli Alisaning O'ng Oyog'iga,
Kamin oldidagi gilam,
Kamin panjarasi yonida,
(Alisadan mehr bilan).

Voy, qanaqa bema'ni gaplarni gapiryapman!”

Aynan shu payt uning boshi zalning shiftiga urildi: aslida endi uning bo'yi ikki yarim metrdan oshib ketgan edi; u darhol kichkina oltin kalitni oldi-da, shoshib bog' eshigi tomon yugurdi.

Bechora Alisa! Yonboshlab yotib, bir ko'zi bilan bog'ga qarashning o'zi ham amallab bo'layotgan edi; ichkariga o'tish esa har qachongidan ham umidsizroq edi: u o'tirdi-da, yana yig'lay boshladi.

“Uyalsang-chi,” dedi Alisa, “sendek katta qiz” (buni aytishga haqli edi), “bunday yig'layverishi! Hoziroq bas qil, deyapman senga!” Ammo baribir yig'lashda davom etdi, chelak-chelak ko'z yosh to'kdi, oxiri atrofida o'n santimetrcha chuqurlikdagi, zalning yarmigacha cho'zilgan katta hovuz paydo bo'ldi.

Bir ozdan keyin u uzoqdan kichkina oyoqlarning duk-duk tovushini eshitdi va kim kelayotganini ko'rish uchun shoshib ko'z yoshlarini artdi. Bu qaytib kelayotgan Oq Quyon edi, juda ham olifta kiyingan, bir qo'lida bir juft oq teri qo'lqop, ikkinchisida katta yelpig'ich bor edi: u katta shoshqaloqlik bilan lo'killab kelar, kelayotib o'ziga o'zi g'o'ldirardi: “Oh! Gersoginya, Gersoginya! Oh! Uni kuttirib qo'ysam, rosa quturib ketmaydimi!” Alisa shunchalik ilojsiz qolgan ediki, kimdan bo'lsa ham yordam so'rashga tayyor edi; shuning uchun Quyon yaqinlashganda, u past, tortinchoq ovoz bilan gap boshladi: “Kechirasiz, janob⁠—” Quyon qattiq cho'chib tushdi, oq teri qo'lqoplar va yelpig'ichni tushirib yubordi-da, bor kuchi bilan qorong'ilikka qarab qochib ketdi.

Alisa yelpig'ich va qo'lqoplarni oldi va zal juda issiq bo'lgani uchun gapirishda davom etar ekan, butun vaqt davomida yelpinib turdi: “Voy-voy! Bugun hamma narsa qanchalik g'alati! Kecha esa hammasi odatdagidek edi. Qiziq, kechasi o'zgarib qoldimmikan? O'ylab ko'ray-chi: bugun ertalab turganimda o'sha-o'sha edimmi? Biroz boshqacha his qilganimni eslayotgandekman. Ammo agar o'sha-o'sha bo'lmasam, unda keyingi savol: Men o'zi kimman? Oh, mana shu katta jumboq!” Va ulardan biri bilan almashtirib qo'yilmadimmikan, deb, o'zi tengi tanish bolalarning hammasini birma-bir o'ylay boshladi.

“Men Ada emasligimga aminman,” dedi u, “chunki uning sochlari uzun-uzun jingalak, meniki esa umuman jingalak emas; Meybl ham bo'lolmayman, aminman, chunki men har xil narsalarni bilaman, u esa, oh! u juda kam narsa biladi! Qolaversa, u — u, men esa — menman, va⁠—voy, hammasi qanchalik chalkash! Ilgari bilgan narsalarimning hammasini hali ham bilamanmi, sinab ko'ray. Qani: to'rt karra besh — o'n ikki, to'rt karra olti — o'n uch, to'rt karra yetti esa⁠—voy-voy! Bunday ketaversa, yigirmaga hech qachon yetib bormayman! Mayli, Karra jadvalining ahamiyati yo'q: Geografiyani sinab ko'raylik. London — Parijning poytaxti, Parij — Rimning poytaxti, Rim esa⁠—yo'q, hammasi noto'g'ri, aminman! Meni Meybl bilan almashtirib qo'yishgan bo'lsa kerak! ‘Jajji ari qanday qilib⁠—’ she'rini aytib ko'ray,” dedi-da, dars aytayotgandek qo'llarini tizzasiga qovushtirib, uni takrorlay boshladi, ammo ovozi xirillab, g'alati chiqar, so'zlar ham avvalgidek kelmasdi:⁠—

“Jajji timsoh qanday qilib
Yaltiratar dumini,
Nil suvini quyar u
Har oltin tangasiga!

“Qanday shodon iljayar u,
Panjasini yozib chiroyli,
Kichik baliqlarni chorlar
Jilmaygan jag'lariga!”

“Bular to'g'ri so'zlar emasligiga aminman,” dedi bechora Alisa va davom etar ekan, ko'zlari yana yoshga to'ldi: “Demak, baribir Meyblman, men o'sha tor kichkina uyda yashashim kerak bo'ladi, o'ynashga deyarli hech o'yinchog'im bo'lmaydi, oh! yana qancha-qancha dars o'rganish kerak! Yo'q, men qarorimni qildim; agar Meybl bo'lsam, shu yerda, pastda qolaman! Ularning boshlarini egib ‘Qani, yuqoriga chiq, jonim!’ deyishlarining foydasi bo'lmaydi. Men faqat yuqoriga qarab, ‘Unda men kimman? Avval shuni aytinglar, keyin o'sha odam bo'lish menga yoqsa, yuqoriga chiqaman; yoqmasa, boshqa birov bo'lgunimcha shu yerda qolaman’ deyman⁠—ammo, voy!” deb qichqirdi Alisa birdan yig'lab yuborib, “qani endi ular boshlarini egib qarashsa! Bu yerda yolg'iz qolishdan juda charchadim!”

Shu gapni aytayotib, u qo'llariga qaradi va gapirayotgan paytida Quyonning kichkina oq teri qo'lqoplaridan birini kiyib olganini ko'rib hayron qoldi. “Buni qanday qila oldim?” deb o'yladi u. “Yana kichrayayotgan bo'lsam kerak.” U o'rnidan turdi va o'zini o'lchash uchun stol yoniga bordi va taxminiga ko'ra, endi bo'yi oltmish santimetrcha ekanini va tez kichrayishda davom etayotganini ko'rdi: tez orada buning sababi qo'lidagi yelpig'ich ekanini tushundi va butunlay kichrayib yo'q bo'lib ketishdan qutulishga ulgurib, uni shoshib tashlab yubordi.

“Bir balodan arang qutildim!” dedi Alisa; bu to'satdan o'zgarishdan u ancha qo'rqib ketgan edi, ammo o'zining hali ham borligini ko'rib juda xursand bo'ldi; “endi esa bog'ga!” va u bor tezligi bilan kichkina eshik tomon yugurdi: ammo, afsus! kichkina eshik yana yopilib qolgan edi, kichkina oltin kalit esa avvalgidek shisha stol ustida yotardi. “Ahvol har qachongidan ham yomon,” deb o'yladi bechora bola, “chunki men ilgari hech qachon bunchalik kichkina bo'lmaganman, hech qachon! Rostini aytsam, bu juda yomon, ha, shunday!”

Shu so'zlarni aytayotganda oyog'i toyib ketdi va bir lahzadan so'ng, shalop! u iyagigacha sho'r suvga botib qoldi. Uning birinchi fikri qandaydir yo'l bilan dengizga tushib qoldim, degan fikr bo'ldi, “unda poyezdda qaytib ketishim mumkin,” dedi u o'ziga o'zi. (Alisa umrida bir marta dengiz bo'yiga borgan va Angliya qirg'oqlarining qayeriga bormang, dengizda bir nechta g'ildirakli yechinish kabinalarini, yog'och kurakchalar bilan qum kovlayotgan bir nechta bolalarni, keyin bir qator mehmonxonalarni va ularning orqasida temir yo'l bekatini ko'rasiz, degan umumiy xulosaga kelgan edi.) Biroq tez orada u o'zining ikki yarim metr bo'yli paytida to'kkan ko'z yoshlaridan hosil bo'lgan hovuzda ekanini tushundi.

“Qani endi bunchalik ko'p yig'lamagan bo'lsam!” dedi Alisa, chiqish yo'lini topishga urinib suzib yurar ekan. “Endi buning uchun o'z ko'z yoshlarimga cho'kib jazolanaman, shekilli! Bu, albatta, g'alati narsa bo'ladi! Ammo bugun hamma narsa g'alati.”

Aynan shu payt u bir oz narida hovuzda nimadir shalop-shalop qilayotganini eshitdi va nima ekanini bilish uchun suzib yaqinroq bordi: avval u buni morj yoki begemot bo'lsa kerak, deb o'yladi, ammo keyin hozir o'zi qanchalik kichkina ekanini esladi va tez orada bu ham xuddi o'zidek suvga toyib tushgan sichqon ekanini tushundi.

“Hozir bu sichqon bilan gaplashishning biror foydasi bo'larmikan?” deb o'yladi Alisa. “Bu yerda, pastda hamma narsa shunchalik g'ayrioddiyki, u gapira olsa ajab emas: nima bo'lganda ham, urinib ko'rishning zarari yo'q.” Shunday qilib, u gap boshladi: “Ey Sichqon, bu hovuzdan chiqish yo'lini bilasanmi? Bu yerda suzib yurishdan juda charchadim, ey Sichqon!” (Alisa sichqonga mana shunday murojaat qilish kerak bo'lsa kerak, deb o'yladi: u ilgari hech qachon bunday qilmagan edi, ammo akasining Lotin tili grammatikasi kitobida “Sichqon⁠—sichqonning⁠—sichqonga⁠—sichqonni⁠—ey sichqon!” degan yozuvni ko'rganini eslardi.) Sichqon unga ancha qiziqsinib qaradi va kichkina ko'zlaridan birini qisgandek bo'ldi, ammo hech narsa demadi.

“Balki inglizchani tushunmas,” deb o'yladi Alisa; “Bosqinchi Vilgelm bilan kelgan fransuz sichqoni bo'lsa kerak.” (Chunki, bor tarix bilimiga qaramay, Alisa biror narsa qancha vaqt oldin bo'lgani haqida unchalik aniq tasavvurga ega emas edi.) Shuning uchun u yana boshladi: “Où est ma chatte?” — bu uning fransuz tili darsligidagi birinchi jumla bo'lib, “Mushugim qayerda?” degani edi. Sichqon to'satdan suvdan sakrab chiqdi va qo'rquvdan butun vujudi titrayotgandek bo'ldi. “Oh, kechirasan!” deb qichqirdi Alisa shoshib, bechora jonivorning ko'nglini og'ritib qo'ydimmi, deb qo'rqib. “Mushuklarni yoqtirmasligingni butunlay unutibman.”

“Mushuklarni yoqtirmaslik!” deb qichqirdi Sichqon chinqiroq, jahldor ovoz bilan. “Sen mening o'rnimda bo'lsang, mushuklarni yoqtirarmiding?”

“Ha, balki yoqtirmasdim,” dedi Alisa yupatuvchi ohangda; “bunga jahling chiqmasin. Shunga qaramay, senga mushugimiz Dinani ko'rsata olsam qaniydi: uni bir ko'rsang, mushuklarni yaxshi ko'rib qolarding, deb o'ylayman. U shunday yoqimtoy, shunday jimgina jonivorki,” deb davom etdi Alisa, yarim o'ziga o'zi, hovuzda erinchoqlik bilan suzib yurar ekan, “olov yonida shunday chiroyli xurillab o'tiradi, panjalarini yalaydi, yuzini yuvadi⁠—quchoqqa olishga ham shunday yumshoqqinaki⁠—sichqon tutishda ham tengi yo'q⁠—oh, kechirasan!” deb qichqirdi Alisa yana, chunki bu safar Sichqonning butun tuklari hurpayib ketgan edi va u haqiqatan ham xafa bo'lganiga amin edi. “Istamasang, endi u haqda gapirmaymiz.”

“Gapirmaymizmish!” deb qichqirdi dumining uchigacha titrayotgan Sichqon. “Go'yo men shunday mavzuda gaplashadigandek! Bizning oilamiz doim mushuklardan nafratlangan: jirkanch, past, qo'pol maxluqlar! Bu nomni boshqa eshitmay!”

“Eshitmaysan, so'z beraman!” dedi Alisa, suhbat mavzusini o'zgartirishga juda shoshib. “Sen⁠—sen yaxshi ko'rasanmi⁠—haligi⁠—itlarni?” Sichqon javob bermadi, shuning uchun Alisa ishtiyoq bilan davom etdi: “Uyimiz yaqinida senga ko'rsatgim keladigan shunday yoqimli kuchukcha bor! Ko'zlari chaqnab turadigan kichkina terer, bilasanmi, oh, shunday uzun, jingalak jigarrang juni bor! Biror narsa otsang, olib keladi, ovqati uchun orqa oyoqlarida o'tirib yalinadi, yana har xil narsalar⁠—yarmini eslay olmayman⁠—u bir fermernikiga tegishli, bilasanmi, fermer uni juda foydali, yuz funt sterling turadi, deydi! U hamma kalamushlarni o'ldiradi, deydi va⁠—voy-voy!” deb qichqirdi Alisa qayg'uli ovozda, “uni yana xafa qilib qo'ydim, shekilli!” Chunki Sichqon bor kuchi bilan undan uzoqlashib suzib ketar, ketayotib hovuzni rosa chayqatardi.

Shunda Alisa uning ortidan muloyim ovozda chaqirdi: “Sichqonjon! Iltimos, qaytib kel, agar yoqtirmasang, na mushuklar, na itlar haqida gapiramiz!” Sichqon buni eshitgach, ortiga burildi-da, sekin suzib uning yoniga qaytdi: yuzi oqarib ketgan edi (jahldan, deb o'yladi Alisa) va u past, titroq ovoz bilan dedi: “Keling, qirg'oqqa chiqaylik, keyin senga o'z tariximni aytib beraman, shunda mushuklar va itlardan nega nafratlanishimni tushunasan.”

Ketish vaqti bo'lgan edi, chunki hovuz unga tushib qolgan qushlar va hayvonlar bilan ancha gavjum bo'lib qolgan edi: u yerda O'rdak va Dodo, Lori to'tiqushi va Burgutcha va yana bir nechta g'alati maxluqlar bor edi. Alisa oldinda bordi va butun guruh qirg'oqqa qarab suzdi.$kitap$, 617) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 2, $kitap$III: Saylov poygasi va uzun hikoya$kitap$, $kitap$Qirg'oqqa yig'ilganlar haqiqatan ham g'alati ko'rinishdagi to'da edi⁠—patlari shalabbo bo'lib osilgan qushlar, junlari badaniga yopishib qolgan hayvonlar; hammasi jiqqa ho'l, jahldor va noqulay ahvolda edi.

Birinchi savol, albatta, qanday qurish edi: ular bu haqda maslahatlashdilar va bir necha daqiqadan keyin Alisa o'zini ular bilan, go'yo butun umr tanigandek, bemalol gaplashayotganini ko'rib, buni juda tabiiy deb bildi. Hatto Lori to'tiqushi bilan ancha uzoq bahslashdi; oxiri to'tiqush arazlab qoldi va faqat “Men sendan kattaman, demak yaxshiroq bilaman” deyish bilan cheklandi; Alisa esa uning yoshini bilmay turib buni tan olmadi va Lori yoshini aytishdan qat'iyan bosh tortgach, boshqa gapirishga hojat qolmadi.

Nihoyat, ular orasida obro'li shaxsdek ko'ringan Sichqon baqirdi: “Hammangiz o'tiringlar va meni tinglanglar! Sizlarni tezda quritib qo'yaman!” Hammasi darhol o'rtada Sichqon bo'lgan katta davra qurib o'tirishdi. Alisa ko'zlarini xavotir bilan unga tikib turardi, chunki tezda qurimasa, qattiq shamollab qolishiga amin edi.

“Ehem!” dedi Sichqon salobat bilan, “hammangiz tayyormisizlar? Bu men biladigan eng quruq narsa. Hamma jim bo'lsin, marhamat! ‘Ishi Papa tomonidan qo'llab-quvvatlangan Bosqinchi Vilgelmga yo'lboshchilarga muhtoj bo'lgan va so'nggi paytlarda bosqin va istilolarga ancha o'rganib qolgan inglizlar tez orada bo'ysundilar. Mersiya va Nortumbriya graflari Edvin va Morkar⁠—’ ”

“Brr!” dedi Lori titrab.

“Kechirasiz!” dedi Sichqon qovog'ini solib, ammo juda xushmuomalalik bilan: “Biror narsa dedingizmi?”

“Menmi? Yo'q!” dedi Lori shoshib.

“Nimadir dedingiz, deb o'yladim,” dedi Sichqon. “⁠—Davom etaman. ‘Mersiya va Nortumbriya graflari Edvin va Morkar uni qo'llab-quvvatlashlarini e'lon qildilar; hatto vatanparvar Kenterberi arxiyepiskopi Stigand ham buni ma'qul topdi⁠—’ ”

“Nimani topdi?” dedi O'rdak.

“Buni topdi,” deb javob berdi Sichqon ancha jahl bilan: “‘bu’ nima degani ekanini albatta bilasan-ku.”

“Men biror narsa topganimda ‘bu’ nima degani ekanini juda yaxshi bilaman,” dedi O'rdak: “odatda u qurbaqa yoki chuvalchang bo'ladi. Savol shundaki, arxiyepiskop nimani topdi?”

Sichqon bu savolni eshitmaganga oldi va shoshib davom etdi: “ ‘⁠—Edgar Eteling bilan birga Vilgelmni kutib olishga borib, unga tojni taklif qilishni ma'qul topdi. Vilgelmning xatti-harakati avvaliga mo''tadil edi. Ammo uning normanlarining surbetligi⁠—’ Endi qalaysan, azizam?” deb davom etdi u, gapirayotib Alisaga o'girilib.

“Avvalgidek ho'l,” dedi Alisa ma'yus ohangda: “bu meni sira quritmayotganga o'xshaydi.”

“Bunday holda,” dedi Dodo tantanali ravishda o'rnidan turib, “yanada samaraliroq choralarni zudlik bilan qabul qilish uchun majlisni to'xtatishni taklif qilaman⁠—”

“Tushunarli gapir!” dedi Burgutcha. “Men o'sha uzun so'zlarning yarmining ma'nosini bilmayman, buning ustiga, sen ham bilishingga ishonmayman!” Va Burgutcha tabassumini yashirish uchun boshini egdi: boshqa qushlardan ba'zilari eshitiladigan qilib pixillab kulishdi.

“Men aytmoqchi bo'lgan narsa,” dedi Dodo xafa bo'lgan ohangda, “bizni quritishning eng yaxshi yo'li Saylov poygasi bo'lardi, degan gap edi.”

“Saylov poygasi nima?” dedi Alisa; buni bilishni unchalik istaganidan emas, ammo Dodo kimdir gapirishi kerak, deb o'ylagandek to'xtab qolgan edi va boshqa hech kim biror narsa deyishga moyil emasdek edi.

“Nima desam ekan,” dedi Dodo, “buni tushuntirishning eng yaxshi yo'li — uni qilib ko'rsatish.” (Balki biror qish kuni siz ham buni sinab ko'rmoqchi bo'larsiz, shuning uchun Dodo buni qanday uddalaganini aytib beraman.)

Avval u davraga o'xshash bir poyga yo'lagini chizdi (“aniq shaklining ahamiyati yo'q,” dedi u), keyin butun to'da yo'lak bo'ylab, u yer-bu yerga joylashtirildi. “Bir, ikki, uch, start!” deyilmadi, ammo ular xohlagan paytlarida yugura boshladilar va xohlagan paytlarida to'xtadilar, shuning uchun poyga qachon tugaganini bilish oson emas edi. Biroq yarim soatcha yugurib, butunlay qurib qolishgach, Dodo birdan “Poyga tugadi!” deb qichqirdi va hammasi hansirab uning atrofiga to'planib: “Ammo kim yutdi?” deb so'rashdi.

Dodo bu savolga uzoq o'ylamay javob bera olmadi va bir barmog'ini peshonasiga tirab (Shekspirni rasmlarida odatda shu holatda ko'rasiz), uzoq vaqt o'tirdi, qolganlar esa jim kutishdi. Nihoyat Dodo: “Hamma yutdi va hamma sovrin olishi kerak,” dedi.

“Ammo sovrinlarni kim beradi?” deb so'rashdi ko'plab ovozlar baravariga.

“Albatta, u,” dedi Dodo bir barmog'i bilan Alisani ko'rsatib; butun to'da darhol uning atrofiga yopirilib, tartibsiz ravishda “Sovrinlar! Sovrinlar!” deb qichqira boshladi.

Alisa nima qilishni bilmasdi va noiloj qolib, qo'lini cho'ntagiga soldi-da, bir quti qandolat chiqardi (baxtiga, sho'r suv uning ichiga kirmagan edi) va sovrin sifatida hammaga ulashdi. Har biriga roppa-rosa bittadan yetdi.

“Ammo uning o'zi ham sovrin olishi kerak, bilasizlar-ku,” dedi Sichqon.

“Albatta,” deb javob berdi Dodo juda jiddiy ohangda. “Cho'ntagingda yana nima bor?” deb davom etdi u Alisaga o'girilib.

“Faqat angishvona,” dedi Alisa g'amgin holda.

“Uni bu yoqqa ber,” dedi Dodo.

Keyin hammasi yana bir bor uning atrofiga to'planishdi va Dodo angishvonani tantanali ravishda topshirib: “Ushbu nafis angishvonani qabul qilishingizni so'raymiz,” dedi; bu qisqa nutqini tugatgach, hammasi qarsak chalishdi.

Alisa bularning hammasini juda bema'ni deb o'yladi, ammo hammasi shunchalik jiddiy ko'rinardiki, kulishga jur'at qilolmadi; aytadigan biror gap topolmagani uchun shunchaki ta'zim qildi va iloji boricha jiddiy qiyofada angishvonani oldi.

Keyingi ish qandolatlarni yeyish edi: bu biroz shovqin va chalkashlikka sabab bo'ldi, chunki katta qushlar o'z qandolatining ta'mini sezmayotganidan shikoyat qilishdi, kichiklari esa tomog'iga tiqilib, orqasiga urib qo'yishga to'g'ri keldi. Biroq nihoyat bu ham tugadi va ular yana davra qurib o'tirishdi va Sichqondan yana biror narsa aytib berishini iltimos qilishdi.

“Menga o'z tarixingni aytib berishga va'da bergan eding, bilasanmi,” dedi Alisa, “nega⁠—M va Ilardan nafratlanishingni ham,” deb qo'shib qo'ydi u pichirlab, yana xafa bo'lib qolmasin, deb yarim qo'rqib.

“Mening hikoyam uzun dumli hikoya, juda qayg'uli!” dedi Sichqon Alisaga o'girilib va xo'rsinib.

“Dumi uzunligi aniq,” dedi Alisa hayrat bilan Sichqonning dumiga qarab; “ammo nega uni qayg'uli deyapsan?” Va Sichqon gapirayotgan paytda u bu haqda bosh qotirishda davom etdi, natijada hikoya uning xayolida taxminan mana bunday shaklga kirdi:⁠—

“It G'azab
uyda duch kelgan
sichqonga
dedi:
‘Kel,
ikkalamiz
sudga
boraylik:
men seni
da'vo
qilaman⁠—
Qani, yo'q deyish
mumkin emas;
sud
bo'lishi
kerak:
Chunki
rostdan
bugun
ertalab
qiladigan
hech ishim
yo'q.’
Sichqon
itga dedi:
‘Bunday
sud,
hurmatli janob,
hakamlarsiz,
sudyasiz,
nafasni
bekorga
sarflash
bo'ladi.’
‘Sudya
men bo'laman,
hakam
men bo'laman,’
dedi
ayyor
qari
G'azab:
‘Butun
ishni
men
ko'raman
va
seni
o'limga
hukm
qilaman.’ ”

“Sen tinglamayapsan!” dedi Sichqon Alisaga qattiq ohangda. “Nimani o'ylayapsan?”

“Kechirasan,” dedi Alisa juda kamtarlik bilan: “sen beshinchi burilishga yetgan eding, shekilli?”

“Yo'q! Men hali tugunga ham yetmadim!” deb qichqirdi Sichqon keskin va juda jahl bilan.

“Tugun!” dedi doim foydali bo'lishga tayyor turadigan Alisa, xavotir bilan atrofga qarab. “Oh, uni yechishga yordam berishga ruxsat ber!”

“Men hech narsa qilmayman,” dedi Sichqon o'rnidan turib, uzoqlashib ketar ekan. “Shunday bema'ni gaplarni gapirib, meni haqorat qilyapsan!”

“Men unday demoqchi emas edim!” deb yalindi bechora Alisa. “Ammo sen ham juda tez xafa bo'lasan-da!”

Sichqon javoban faqat g'ingshidi.

“Iltimos, qaytib kel va hikoyangni tugat!” deb chaqirdi Alisa uning ortidan; boshqalar ham baravariga “Ha, iltimos!” deb qo'shilishdi, ammo Sichqon faqat sabrsizlik bilan boshini chayqadi va biroz tezroq yurdi.

“Qanday afsus, qolmadi!” deb xo'rsindi Lori, Sichqon ko'zdan g'oyib bo'lishi bilanoq; keksa bir Qisqichbaqa esa fursatdan foydalanib, qiziga: “Oh, qizim! Bu senga hech qachon jahlingga erk bermaslik uchun saboq bo'lsin!” dedi. “Tilingni tiy, oyi!” dedi yosh Qisqichbaqa biroz qo'pollik bilan. “Sen hatto istiridyaning ham sabr kosasini to'ldirasan!”

“Qani endi bizning Dina shu yerda bo'lsa, oh, qaniydi!” dedi Alisa ovoz chiqarib, hech kimga alohida murojaat qilmay. “U uni tezda qaytarib olib kelardi!”

“Bu Dina kim ekan, so'rashga jur'at etsam?” dedi Lori.

Alisa ishtiyoq bilan javob berdi, chunki u o'z erkatoyi haqida gapirishga doim tayyor edi: “Dina bizning mushugimiz. U sichqon tutishda shunday ustaki, tasavvur ham qilolmaysiz! Oh, qani endi uni qushlar ortidan quvayotganida ko'rsangiz! Kichkina qushni ko'rishi bilanoq yeb qo'yadi!”

Bu gap to'dada katta vahima uyg'otdi. Qushlardan ba'zilari darhol shoshib jo'nab qolishdi: keksa bir Zag'izg'on juda ehtiyotkorlik bilan o'ralib-chirmala boshladi va “Haqiqatan ham uyga borishim kerak; kechki havo tomog'imga yoqmaydi!” dedi; bir Kanareyka esa titroq ovoz bilan bolalariga: “Qani, ketdik, jonlarim! Hammangizning uxlash vaqtingiz allaqachon keldi!” deb chaqirdi. Har xil bahonalar bilan hammasi uzoqlashdi va Alisa tez orada yolg'iz qoldi.

“Qani endi Dinani tilga olmagan bo'lsam!” dedi u o'ziga o'zi ma'yus ohangda. “Bu yerda, pastda hech kim uni yoqtirmaydiganga o'xshaydi, holbuki u dunyodagi eng yaxshi mushuk ekaniga aminman! Oh, azizim Dina! Seni yana qachondir ko'rarmikanman?” Va shu yerda bechora Alisa yana yig'lay boshladi, chunki u o'zini juda yolg'iz va tushkun his qilardi. Biroq bir ozdan keyin u yana uzoqdan kichkina oyoq tovushlarining duk-dukini eshitdi va Sichqon fikridan qaytib, hikoyasini tugatish uchun qaytib kelayotgandir, deb yarim umid bilan ishtiyoq bilan boshini ko'tardi.$kitap$, 522) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 3, $kitap$IV: Quyon kichkina Billni yuboradi$kitap$, $kitap$Bu Oq Quyon edi; u sekin lo'killab qaytib kelar va go'yo nimanidir yo'qotgandek, borayotib xavotir bilan atrofga alangladi; Alisa uning o'ziga o'zi shunday g'o'ldirayotganini eshitdi: “Gersoginya! Gersoginya! Oh, azizim panjalarim! Oh, junim va mo'ylovlarim! Suvsarlar suvsar ekani qanchalik aniq bo'lsa, u meni qatl ettirishi ham shunchalik aniq! Qiziq, ularni qayerda tushirib qoldirdim ekan?” Alisa uning yelpig'ich va bir juft oq teri qo'lqopni qidirayotganini bir zumda payqadi va xushmuomalalik bilan ularni qidira boshladi, ammo ular hech qayerda ko'rinmasdi⁠—hovuzda suzganidan beri hamma narsa o'zgarib ketganga o'xshardi; shisha stolli, kichkina eshikli o'sha katta zal butunlay g'oyib bo'lgan edi.

Tez orada Quyon atrofda qidirib yurgan Alisani payqab qoldi va unga jahl bilan baqirdi: “Hoy, Meri Enn, bu yerda nima qilyapsan? Hoziroq uyga yugur va menga bir juft qo'lqop va yelpig'ich olib kel! Tezroq!” Alisa shunchalik qo'rqib ketdiki, Quyonning xatosini tushuntirishga urinmay, darhol u ko'rsatgan tomonga yugurib ketdi.

“U meni xizmatkori deb o'yladi,” dedi u yugurayotib o'ziga o'zi. “Kimligimni bilganda qanchalik hayron bo'larkan! Ammo yaxshisi, unga yelpig'ichi va qo'lqoplarini olib borayin⁠—albatta, topa olsam.” Buni aytayotib, u ozoda kichkina bir uyga duch keldi; uning eshigida “O. Quyon” degan ism o'yib yozilgan yaltiroq mis taxtacha bor edi. U eshikni taqillatmay ichkariga kirdi va yelpig'ich bilan qo'lqoplarni topmay turib haqiqiy Meri Ennga duch kelib, uydan haydalishdan juda qo'rqib, shoshib yuqoriga chiqdi.

“Qanchalik g'alati,” dedi Alisa o'ziga o'zi, “quyonning yumushlarini bajarish! Keyingi safar Dina ham meni yumushga yuboradi, shekilli!” Va u nimalar bo'lishini tasavvur qila boshladi: “ ‘Alisa xonim! Darhol bu yoqqa keling va sayrga tayyorlaning!’ ‘Bir daqiqada kelaman, enaga! Ammo sichqonning chiqib ketmasligiga qarab turishim kerak.’ Faqat menimcha,” deb davom etdi Alisa, “Dina odamlarga shunday buyruq bera boshlasa, uni uyda qoldirishmasa kerak!”

Bu orada u derazasi oldida stol turgan ozoda kichkina xonaga kirib qolgan edi; stol ustida esa (u umid qilganidek) yelpig'ich va ikki-uch juft jitdakkina oq teri qo'lqop bor edi: u yelpig'ich va bir juft qo'lqopni oldi va endigina xonadan chiqmoqchi edi, ko'zi oyna yonida turgan kichkina shishaga tushdi. Bu safar unda “Meni ich” degan yorliq yo'q edi, ammo shunga qaramay u tiqinini ochib, shishani lablariga tutdi. “Bilaman, har safar biror narsa yesam yoki ichsam, albatta qiziq bir narsa yuz beradi,” dedi u o'ziga o'zi; “ko'raylik-chi, bu shisha nima qilarkan. Qani endi meni yana kattalashtirsa, chunki rostdan ham bunchalik jitdakkina bo'lishdan juda charchadim!”

Haqiqatan ham shunday bo'ldi, u kutganidan ham ancha tezroq: shishaning yarmini ichmasdan boshi shiftga tirab qolganini ko'rdi va bo'yni sinib ketmasligi uchun engashishga majbur bo'ldi. U shoshib shishani qo'ydi va o'ziga o'zi: “Shunisi yetarli⁠—qani endi boshqa o'smasam⁠—hozirning o'zida eshikdan chiqa olmayman⁠—qani endi bunchalik ko'p ichmagan bo'lsam!” dedi.

Afsus! Buni tilash uchun endi juda kech edi! U o'sishda, o'sishda davom etdi va tez orada polga tiz cho'kishga majbur bo'ldi: yana bir daqiqadan keyin bunga ham joy qolmadi va u bir tirsagini eshikka tirab, ikkinchi qo'lini boshi atrofiga bukib yotib ko'rdi. Baribir o'sishda davom etdi va oxirgi chora sifatida bir qo'lini derazadan tashqariga, bir oyog'ini esa mo'ri ichiga tiqdi va o'ziga o'zi: “Endi nima bo'lsa ham, bundan ortiq hech narsa qila olmayman. Mening holim nima bo'ladi?” dedi.

Alisaning baxtiga, kichkina sehrli shisha endi o'z ta'sirini to'liq ko'rsatib bo'lgan edi va u boshqa kattalashmadi: shunday bo'lsa ham, bu juda noqulay edi va xonadan qachondir chiqib ketish imkoni umuman yo'qdek tuyulgani uchun uning baxtsiz his qilishi ajablanarli emas edi.

“Uyda ancha yoqimliroq edi,” deb o'yladi bechora Alisa, “odam doim kattalashib, kichrayib turmas, sichqonlar va quyonlar buyruq bermas edi. Deyarli o'sha quyon iniga tushmaganimni tilayman⁠—ammo baribir⁠—baribir⁠—bunday hayot ancha qiziq-da, bilasizmi! Qiziq, menga nima bo'ldi ekan? Ilgari ertak o'qiganimda, bunday narsalar hech qachon bo'lmaydi, deb o'ylardim, endi esa mana, o'zim bir ertakning qoq o'rtasidaman! Men haqimda kitob yozilishi kerak, ha, kerak! Katta bo'lganimda o'zim yozaman⁠—ammo men allaqachon katta bo'ldim-ku,” deb qo'shib qo'ydi u g'amgin ohangda; “hech bo'lmasa bu yerda o'sishga boshqa joy qolmadi.”

“Ammo unda,” deb o'yladi Alisa, “hozirgidan hech qachon yoshim ulg'aymaydimi? Bir jihatdan bu tasalli bo'lardi⁠—hech qachon kampir bo'lmaslik⁠—ammo unda⁠—doim o'rganiladigan darslarim bo'ladi! Oh, bu menga yoqmasdi!”

“Oh, sen ahmoq Alisa!” deb javob berdi u o'ziga. “Bu yerda qanday qilib dars o'rgana olasan? Qara, o'zingga ham deyarli joy yo'q, darsliklar uchun esa umuman joy yo'q!”

Va u shunday davom etdi, goh bir tomonni, goh ikkinchi tomonni olib, o'z-o'zi bilan katta suhbat qurdi; ammo bir necha daqiqadan keyin tashqaridan ovoz eshitdi va tinglash uchun to'xtadi.

“Meri Enn! Meri Enn!” dedi ovoz. “Qo'lqoplarimni hoziroq olib kel!” Keyin zinada kichkina oyoqlarning duk-duki eshitildi. Alisa bu uni qidirib kelayotgan Quyon ekanini bilardi va endi o'zi Quyondan taxminan ming baravar katta ekanini va undan qo'rqishga hech qanday sabab yo'qligini butunlay unutib, shunchalik titradiki, uy zirillab ketdi.

Ko'p o'tmay Quyon eshik oldiga keldi va uni ochishga urindi; ammo eshik ichkariga qarab ochilgani va Alisaning tirsagi unga qattiq tiralgani uchun bu urinish muvaffaqiyatsiz chiqdi. Alisa uning o'ziga o'zi “Unda aylanib o'tib, derazadan kiraman,” deganini eshitdi.

“Buni qila olmaysan!” deb o'yladi Alisa va Quyon aynan deraza tagida ekanini eshitgandek bo'lguncha kutib turgach, birdan qo'lini yoyib, havoda nimanidir changallashga urindi. U hech narsani ushlay olmadi, ammo kichkina chinqiriq, yiqilish tovushi va sinayotgan shishaning jaranglashini eshitdi va bundan u bodring issiqxonasiga yoki shunga o'xshash biror narsaga tushib ketgan bo'lishi mumkin, degan xulosaga keldi.

Keyin jahldor ovoz keldi⁠—Quyonning ovozi⁠—“Pet! Pet! Qayerdasan?” Keyin esa Alisa ilgari hech qachon eshitmagan ovoz: “Vallo, shu yerdaman, janoblari! Olma kovlayapman!”

“Olma kovlayapmish!” dedi Quyon jahl bilan. “Bu yoqqa kel! Kelib, bu yerdan chiqishimga yordam ber!” (Yana shisha sinayotgan tovushlar.)

“Qani ayt-chi, Pet, derazada nima u?”

“Vallo, bu qo'l, janoblari!” (U “qo'l” so'zini “qo'yl” deb talaffuz qilardi.)

“Qo'l emish, sen go'l! Kim bunday kattalikdagi qo'lni ko'rgan? Qara, u butun derazani to'ldirib turibdi!”

“Vallo, to'ldiryapti, janoblari: ammo baribir bu qo'l.”

“Xo'sh, nima bo'lganda ham, uning u yerda ishi yo'q: bor, uni olib tashla!”

Shundan keyin uzoq jimlik cho'kdi va Alisa faqat ora-sira shivirlarni eshitardi, masalan: “Vallo, bu menga sira yoqmayapti, janoblari, sira-sira!” “Aytganimni qil, qo'rqoq!” Nihoyat u yana qo'lini yoyib, havoda yana bir marta changallashga urindi. Bu safar ikkita kichkina chinqiriq va yana shisha sinayotgan tovushlar eshitildi. “Qancha ko'p bodring issiqxonasi bor ekan!” deb o'yladi Alisa. “Qiziq, endi nima qilisharkan? Meni derazadan tortib chiqarishga kelsak, qani endi qila olishsa! Bu yerda bundan ortiq qolishni istamasligim aniq!”

U ancha vaqt boshqa hech narsa eshitmay kutib turdi: nihoyat kichkina arava g'ildiraklarining g'ijirlashi va baravariga gapirayotgan ko'plab ovozlarning g'ovuri keldi: u quyidagi so'zlarni ajratib oldi: “Ikkinchi narvon qani?⁠—Faqat bittasini olib kelishim kerak edi; ikkinchisi Billda⁠—Bill! Uni bu yoqqa olib kel, yigitcha!⁠—Mana, shu burchakka qo'yinglar⁠—Yo'q, avval ularni bir-biriga bog'langlar⁠—hali yarim balandlikka ham yetmayapti⁠—Oh! Yetadi, injiqlik qilma⁠—Bu yoqqa, Bill! Mana bu arqonni ushla⁠—Tom ko'tararmikan?⁠—Anavi bo'shagan shiferga ehtiyot bo'l⁠—Oh, tushyapti! Pastdagilar, boshlaringizni ehtiyot qilinglar!” (qattiq gumburlash)⁠—“Buni kim qildi?⁠—Bill edi, shekilli⁠—Mo'ridan kim tushadi?⁠—Yo'q, men tushmayman! O'zing tush!⁠—Unda men ham tushmayman!⁠—Bill tushadi⁠—Bu yoqqa, Bill! Xo'jayin seni mo'ridan tushasan, deyapti!”

“Oh! Demak, Bill mo'ridan tushishi kerak ekan-da?” dedi Alisa o'ziga o'zi. “Voy-bo', hamma narsani Billning bo'yniga ag'darishayotganga o'xshaydi! Hech narsa evaziga Billning o'rnida bo'lishni istamasdim: bu o'choq tor, albatta; ammo menimcha, ozgina tepa olaman!”

U oyog'ini mo'ri ichiga iloji boricha pastroq tortdi va kichkina bir jonivor (qanday jonivor ekanini taxmin qila olmadi) mo'ri ichida, aynan uning tepasida timdalab, tirmashib yurganini eshitguncha kutdi: keyin o'ziga o'zi “Bu Bill” deb, qattiq bir tepdi va keyin nima bo'lishini ko'rish uchun kutdi.

Birinchi eshitgani baravariga aytilgan “Ana Bill uchib ketdi!” degan ovozlar bo'ldi; keyin yolg'iz Quyonning ovozi⁠—“Ushlanglar uni, to'siq yonidagilar!” keyin jimlik, keyin yana aralash-quralash ovozlar⁠—“Boshini ko'taringlar⁠—Endi ozgina konyak⁠—Bo'g'ib qo'ymanglar⁠—Qalay bo'ldi, qariya? Senga nima bo'ldi? Hammasini aytib ber!”

Eng oxirida kichkina, zaif, chiyillagan ovoz keldi (“Bu Bill,” deb o'yladi Alisa): “Xo'sh, deyarli bilmayman⁠—Boshqa kerak emas, rahmat; endi yaxshiman⁠—ammo aytib berishga juda esankirab qoldim⁠—bilganim shuki, qutidan otilib chiqadigan qo'g'irchoqdek nimadir menga tashlandi va men mushakdek osmonga uchib ketdim!”

“Rostdan ham uchding, qariya!” dedi boshqalar.

“Uyni yoqib yuborishimiz kerak!” dedi Quyonning ovozi; Alisa esa bor ovozi bilan qichqirdi: “Agar shunday qilsangiz, Dinani ustingizga qo'yib yuboraman!”

Darhol o'lik jimlik cho'kdi va Alisa o'ziga o'zi o'yladi: “Qiziq, endi nima qilisharkan? Ozgina aqllari bo'lsa, tomni olib tashlashardi.” Bir-ikki daqiqadan keyin ular yana harakatga kelishdi va Alisa Quyonning “Boshlanishiga bir zambil yetadi,” deganini eshitdi.

“Bir zambil nima?” deb o'yladi Alisa; ammo uzoq ikkilanishiga to'g'ri kelmadi, chunki keyingi lahzada derazadan taraqlab kichkina shag'al toshlar yomg'iri yog'ildi va ulardan ba'zilari uning yuziga tegdi. “Bunga chek qo'yaman,” dedi u o'ziga o'zi va baqirdi: “Yaxshisi, buni boshqa qilmanglar!” Bu yana o'lik jimlikka sabab bo'ldi.

Alisa biroz hayrat bilan shag'al toshlar polda yotgan holda kichkina pirojnoelarga aylanayotganini payqadi va xayoliga ajoyib fikr keldi. “Agar bu pirojnoelardan birini yesam,” deb o'yladi u, “bo'yimda albatta biror o'zgarish bo'ladi; meni bundan ortiq kattalashtirishi mumkin emasligi uchun, kichraytirishi kerak, shekilli.”

Shunday qilib, u pirojnoelardan birini yutdi va darhol kichraya boshlaganini ko'rib, juda xursand bo'ldi. Eshikdan o'ta oladigan darajada kichrayishi bilanoq, uydan tashqariga yugurib chiqdi va tashqarida kutib turgan ko'plab kichkina hayvonlar va qushlarni ko'rdi. Bechora kichkina Kaltakesak Bill o'rtada edi, uni ikkita dengiz cho'chqachasi ushlab turar va unga shishadan nimadir ichirishardi. Alisa ko'rinishi bilanoq hammasi unga tashlanishdi; ammo u bor kuchi bilan qochdi va tez orada o'zini qalin o'rmonda xavfsiz holda ko'rdi.

“Qilishim kerak bo'lgan birinchi ish,” dedi Alisa o'ziga o'zi o'rmonda kezib yurar ekan, “yana o'z bo'yimga qaytish; ikkinchisi esa o'sha go'zal bog'ga yo'l topish. Menimcha, bu eng yaxshi reja bo'ladi.”

Bu, shubhasiz, ajoyib reja bo'lib tuyulardi, juda ozoda va sodda tuzilgan edi; yagona qiyinchilik shunda ediki, uni qanday boshlash haqida zarracha ham tasavvuri yo'q edi; va u daraxtlar orasida xavotir bilan alanglab yurganida, aynan tepasidan eshitilgan kichkina, keskin akillash uni shoshib yuqoriga qarashga majbur qildi.

Ulkan bir kuchukcha katta, yumaloq ko'zlari bilan unga tepadan qarab turar va unga tegishga urinib, bir panjasini zaif cho'zardi. “Bechora jonivor!” dedi Alisa erkalovchi ohangda va unga hushtak chalishga ko'p urindi; ammo u och bo'lishi mumkin, degan fikrdan butun vaqt davomida dahshatli qo'rqardi, chunki unday bo'lsa, uning barcha erkalashlariga qaramay, uni yeb qo'yishi ehtimoli juda katta edi.

Nima qilayotganini deyarli bilmay, u kichkina tayoqcha olib, kuchukchaga uzatdi; shunda kuchukcha xursandlikdan vangillab, to'rt oyog'i baravar yerdan uzilib havoga sakradi va tayoqchaga tashlanib, uni g'ajiyotgandek qildi; keyin Alisa bosib ketilmaslik uchun katta bir qushqo'nmas ortiga yashirindi; u ikkinchi tomonda ko'rinishi bilanoq kuchukcha yana tayoqchaga tashlandi va uni ushlashga shoshib, ag'anab ketdi; keyin Alisa bu arava oti bilan o'ynashga juda o'xshaydi, deb o'ylab va har lahzada uning oyoqlari ostida qolishni kutib, yana qushqo'nmas atrofida yugurdi; keyin kuchukcha tayoqchaga qisqa-qisqa hujumlar qila boshladi, har safar biroz oldinga va ancha orqaga yugurar va butun vaqt davomida xirillab akillardi; nihoyat ancha narida o'tirib oldi, hansirab, tili og'zidan osilib, katta ko'zlari yarim yumuq holda.

Bu Alisaga qochish uchun yaxshi fursat bo'lib tuyuldi; shuning uchun u darhol yo'lga tushdi va butunlay charchab, nafasi qaytguncha, kuchukchaning akillashi uzoqda juda zaif eshitilguncha yugurdi.

“Shunga qaramay, qanday yoqimtoy kuchukcha edi!” dedi Alisa dam olish uchun bir sariqchoyga suyanib va uning barglaridan biri bilan yelpinar ekan: “Unga turli o'yinlarni o'rgatishni juda istardim, agar⁠—agar buning uchun to'g'ri o'lchamda bo'lsam edi! Voy-voy! Yana o'sishim kerakligini deyarli unutib qo'yibman! Qani, ko'raylik⁠—buni qanday uddalasam ekan? Menimcha, biror narsa yeyishim yoki ichishim kerak; ammo katta savol shundaki: nima?”

Katta savol, albatta, shu edi: nima? Alisa atrofidagi gullar va o't barglariga qaradi, ammo bunday sharoitda yeyish yoki ichish uchun to'g'ri keladigan biror narsani ko'rmadi. Uning yonida bo'yi taxminan o'zinikidek katta qo'ziqorin o'sib turardi; u qo'ziqorinning tagiga, ikki yoniga va orqasiga qaragach, ustida nima borligini ham qarab ko'rsa bo'lardi, degan fikr xayoliga keldi.

U oyoq uchida cho'zildi va qo'ziqorin chetidan mo'raladi; uning ko'zlari darhol tepada qo'llarini qovushtirib o'tirgan, uzun qalyonni jimgina chekayotgan va na unga, na boshqa biror narsaga zarracha ham e'tibor bermayotgan katta, ko'k qurtning ko'zlari bilan to'qnashdi.$kitap$, 757) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 4, $kitap$V: Qurtning maslahati$kitap$, $kitap$Qurt bilan Alisa bir muddat jimgina bir-biriga qarab turishdi: nihoyat Qurt qalyonni og'zidan oldi va sust, uyquli ovoz bilan unga murojaat qildi.

“Sen kimsan?” dedi Qurt.

Bu suhbat uchun unchalik ruhlantiruvchi boshlanish emas edi. Alisa ancha tortinib javob berdi: “Men⁠—men hozircha deyarli bilmayman, janob⁠—hech bo'lmasa bugun ertalab turganimda kim ekanimni bilaman, ammo o'shandan beri bir necha marta o'zgargan bo'lsam kerak.”

“Bu bilan nima demoqchisan?” dedi Qurt qattiq ohangda. “O'zingni tushuntir!”

“Afsuski, o'zimni tushuntira olmayman, janob,” dedi Alisa, “chunki men o'zim emasman, tushunyapsizmi?”

“Tushunmayapman,” dedi Qurt.

“Afsuski, buni aniqroq aytolmayman,” deb javob berdi Alisa juda xushmuomalalik bilan, “chunki avvalo o'zim ham tushunmayman; bir kunda shuncha har xil o'lchamda bo'lish esa odamni juda chalg'itadi.”

“Chalg'itmaydi,” dedi Qurt.

“Balki siz hali bunday deb bilmagandirsiz,” dedi Alisa; “ammo g'umbakka aylanishingizga to'g'ri kelganda⁠—bilasizmi, bir kun aylanasiz⁠—keyin esa kapalakka, menimcha, buni biroz g'alati his qilasiz, shunday emasmi?”

“Zarracha ham,” dedi Qurt.

“Balki sizning tuyg'ularingiz boshqachadir,” dedi Alisa; “men bilganim shuki, bu menga juda g'alati tuyulardi.”

“Senga!” dedi Qurt mensimay. “Sen kimsan?”

Bu ularni yana suhbatning boshiga qaytardi. Qurtning bunday qisqa-qisqa gaplaridan Alisaning biroz jahli chiqdi va u qaddini rostlab, juda jiddiy ohangda: “Menimcha, avval siz menga kimligingizni aytishingiz kerak,” dedi.

“Nega?” dedi Qurt.

Mana yana chalkash savol; Alisa yaxshi bir sabab o'ylab topa olmagani va Qurt juda yoqimsiz kayfiyatda ko'ringani uchun burilib ketdi.

“Qaytib kel!” deb chaqirdi Qurt uning ortidan. “Aytadigan muhim gapim bor!”

Bu, albatta, umidli eshitildi: Alisa burilib, qaytib keldi.

“Jahlingni bos,” dedi Qurt.

“Shumi?” dedi Alisa jahlini iloji boricha yutib.

“Yo'q,” dedi Qurt.

Alisa qiladigan boshqa ishi yo'qligi uchun kutib tursa ham bo'ladi, deb o'yladi, balki oxir-oqibat u eshitishga arziydigan biror narsa aytar. Bir necha daqiqa davomida Qurt gapirmay pufillab chekib turdi, ammo nihoyat qo'llarini yozdi, qalyonni yana og'zidan oldi va: “Demak, o'zgarib qoldim, deb o'ylaysan, shundaymi?” dedi.

“Afsuski, shunday, janob,” dedi Alisa; “narsalarni avvalgidek eslay olmayman⁠—o'n daqiqa ketma-ket bir xil o'lchamda ham turolmayman!”

“Nimalarni eslay olmaysan?” dedi Qurt.

“Xo'sh, men ‘Jajji mehnatkash ari qanday qilib’ she'rini aytib ko'rdim, ammo hammasi boshqacha chiqdi!” deb javob berdi Alisa juda ma'yus ovozda.

“‘Qarib qolding, Vilyam ota’ she'rini ayt,” dedi Qurt.

Alisa qo'llarini qovushtirdi va boshladi:⁠—

“Qarib qolding, Vilyam ota,” dedi yigit,
“Sochlaring ham oppoq bo'lib qoldi;
Shunda ham tinmay boshing bilan turasan⁠—
Bu yoshda shu to'g'rimi, deb o'ylaysanmi?”

“Yoshligimda,” deb javob berdi Vilyam ota o'g'liga,
“Miyamga zarar yetar, deb qo'rqardim;
Ammo endi miyam yo'qligiga to'liq aminman,
Shuning uchun qayta-qayta qilaman.”

“Qarib qolding,” dedi yigit, “avval aytganimdek,
Juda ham g'ayrioddiy semirib ketding;
Shunda ham eshikdan orqaga umbaloq oshib kirding⁠—
Ayt-chi, buning sababi nima?”

“Yoshligimda,” dedi donishmand kulrang sochlarini silkitib,
“Barcha a'zolarimni juda egiluvchan saqladim
Mana shu malham bilan⁠—qutisi bir shilling⁠—
Senga ikkitasini sotishga ruxsat ber?”

“Qarib qolding,” dedi yigit, “jag'laring ham zaif,
Charvidan qattiqroq narsani chaynayolmaydi;
Shunda ham g'ozni suyagi va tumshug'i bilan yeb bitirding⁠—
Ayt-chi, buni qanday uddalading?”

“Yoshligimda,” dedi otasi, “huquqqa qiziqib qoldim,
Har bir ishni xotinim bilan bahslashardim;
Bu esa jag'imga shunday mushak kuchi berdiki,
U butun umrim davomida saqlanib qoldi.”

“Qarib qolding,” dedi yigit, “hech kim o'ylamasdi
Ko'zing hali ham avvalgidek o'tkir ekanini;
Shunda ham burning uchida ilonbaliqni muvozanatda tutding⁠—
Seni bunchalik dahshatli epchil qilgan nima?”

“Uchta savolga javob berdim, shuning o'zi yetarli,”
Dedi otasi; “Ko'p o'zingni katta tutma!
Kun bo'yi bunday bema'nilikni tinglayman, deb o'ylaysanmi?
Yo'qol, bo'lmasa seni zinadan tepib tushiraman!”

“Bu to'g'ri aytilmadi,” dedi Qurt.

“Afsuski, unchalik to'g'ri emas,” dedi Alisa tortinib; “ba'zi so'zlar o'zgarib qolibdi.”

“Boshidan oxirigacha noto'g'ri,” dedi Qurt qat'iy ohangda va bir necha daqiqa jimlik cho'kdi.

Birinchi bo'lib Qurt gapirdi.

“Qanday o'lchamda bo'lishni istaysan?” deb so'radi u.

“Oh, men o'lcham borasida unchalik tanlovchi emasman,” deb shoshib javob berdi Alisa; “faqat odam bunchalik tez-tez o'zgarishni yoqtirmaydi, bilasizmi.”

“Bilmayman,” dedi Qurt.

Alisa hech narsa demadi: u umrida hech qachon bunchalik ko'p e'tirozga duch kelmagan edi va sabri tugab borayotganini his qilardi.

“Endi qanoatlandingmi?” dedi Qurt.

“Xo'sh, agar qarshi bo'lmasangiz, biroz kattaroq bo'lishni istardim, janob,” dedi Alisa: “yetti yarim santimetr bo'lish juda ham ayanchli bo'y.”

“Bu juda ham yaxshi bo'y!” dedi Qurt jahl bilan, gapirayotib tik qad rostlab (uning bo'yi roppa-rosa yetti yarim santimetr edi).

“Ammo men bunga o'rganmaganman!” deb ayanchli ohangda yalindi bechora Alisa. Va o'ziga o'zi o'yladi: “Qani endi bu maxluqlar bunchalik tez xafa bo'lishmasa!”

“Vaqt o'tib o'rganib qolasan,” dedi Qurt; va qalyonni og'ziga solib, yana cheka boshladi.

Bu safar Alisa u yana gapirishni xohlaguncha sabr bilan kutdi. Bir-ikki daqiqadan keyin Qurt qalyonni og'zidan oldi, bir-ikki marta esnadi va silkinib qo'ydi. Keyin qo'ziqorindan tushdi va o't orasida o'rmalab ketdi, ketayotib faqat shuni aytdi: “Bir tomoni seni uzunroq qiladi, ikkinchi tomoni esa kaltaroq qiladi.”

“Nimaning bir tomoni? Nimaning ikkinchi tomoni?” deb o'yladi Alisa o'ziga o'zi.

“Qo'ziqorinning,” dedi Qurt, go'yo Alisa ovoz chiqarib so'ragandek; va bir lahzadan keyin ko'zdan g'oyib bo'ldi.

Alisa uning ikki tomoni qaysi ekanini aniqlashga urinib, bir daqiqa o'ychan holda qo'ziqoringa qarab turdi; u butunlay yumaloq bo'lgani uchun bu savolni juda qiyin deb topdi. Biroq nihoyat qo'llarini iloji boricha uzoqqa cho'zib qo'ziqorinni quchoqladi va har ikki qo'li bilan uning chetidan bir bo'lakdan sindirib oldi.

“Endi qaysi biri qaysi?” dedi u o'ziga o'zi va ta'sirini sinash uchun o'ng qo'lidagi bo'lakdan ozgina kemirdi. Keyingi lahzada u iyagi ostiga qattiq zarba tekkanini his qildi: iyagi oyog'iga urilgan edi!

U bu juda to'satdan o'zgarishdan ancha qo'rqib ketdi, ammo tez kichrayayotgani uchun boy beriladigan vaqt yo'qligini his qildi; shuning uchun darhol ikkinchi bo'lakdan yeyishga kirishdi. Iyagi oyog'iga shunchalik qattiq tiralib qolgan ediki, og'zini ochishga deyarli joy yo'q edi; ammo nihoyat u buni uddaladi va chap qo'lidagi bo'lakdan bir tishlam yutishga muvaffaq bo'ldi.

“Qani, nihoyat boshim bo'shadi!” dedi Alisa xursand ohangda, ammo bu quvonch bir lahzadan keyin, yelkalari hech qayerda ko'rinmayotganini payqaganida, xavotirga aylandi: u pastga qaraganida ko'ra olgani faqat juda pastda yoyilib yotgan yashil barglar dengizidan poyadek ko'tarilib turgan cheksiz uzun bo'yin edi.

“Bu yashil narsalarning hammasi nima ekan?” dedi Alisa. “Yelkalarim qayerga ketdi? Oh, bechora qo'llarim, nega sizni ko'ra olmayapman?” U gapirayotib qo'llarini qimirlatardi, ammo uzoqdagi yashil barglar orasida biroz shitirlashdan boshqa hech qanday natija chiqmayotgandek edi.

Qo'llarini boshiga ko'tarish imkoni yo'qdek bo'lgani uchun, u boshini ularga tushirishga urindi va bo'yni ilondek har tomonga oson egilishini ko'rib, juda xursand bo'ldi. U endigina bo'ynini chiroyli ilonizi qilib pastga egishga muvaffaq bo'lgan va o'zi kezib yurgan daraxtlarning uchlaridan boshqa narsa emasligini bilgan barglar orasiga sho'ng'imoqchi bo'lib turgan edi, birdan keskin bir vishillash uni shoshib orqaga tortilishga majbur qildi: katta bir kaptar uning yuziga uchib kelib, qanotlari bilan uni qattiq urayotgan edi.

“Ilon!” deb chinqirdi Kaptar.

“Men ilon emasman!” dedi Alisa g'azab bilan. “Meni tinch qo'y!”

“Ilon, deyapman yana!” deb takrorladi Kaptar, ammo pastroq ohangda va qandaydir o'ksib qo'shib qo'ydi: “Hamma yo'lni sinab ko'rdim, ammo hech biri ularga to'g'ri kelmayapti!”

“Nima haqida gapirayotganingni zarracha ham tushunmayapman,” dedi Alisa.

“Daraxt ildizlarini sinab ko'rdim, qirg'oqlarni sinab ko'rdim, to'siqlarni sinab ko'rdim,” deb davom etdi Kaptar unga quloq solmay; “ammo o'sha ilonlar! Ularni rozi qilib bo'lmaydi!”

Alisa tobora battarroq hayron bo'lardi, ammo Kaptar gapini tugatmaguncha biror narsa deyishning foydasi yo'q, deb o'yladi.

“Go'yo tuxum bosishning o'zi yetarli tashvish emasdek,” dedi Kaptar, “yana kechayu kunduz ilonlardan ehtiyot bo'lib turishim kerak! Qara, uch haftadan beri mijja qoqmadim!”

“Senga tashvish berishganidan juda afsusdaman,” dedi uning nima demoqchi ekanini tushuna boshlagan Alisa.

“Endigina o'rmondagi eng baland daraxtni egallagan edim,” deb davom etdi Kaptar ovozini chinqiriqqa aylantirib, “endigina ulardan nihoyat qutuldim, deb o'ylayotgan edim, ular albatta osmondan buralib tushishi kerak ekan! Uf, Ilon!”

“Ammo senga aytyapman-ku, men ilon emasman!” dedi Alisa. “Men⁠—men⁠—”

“Xo'sh! Sen nimasan?” dedi Kaptar. “Nimanidir to'qib chiqarishga urinayotganingni ko'rib turibman!”

“Men⁠—men kichkina qizman,” dedi Alisa, o'sha kuni boshidan kechirgan o'zgarishlar sonini eslab, ancha ikkilanib.

“Ishonarli gap!” dedi Kaptar eng chuqur nafrat ohangida. “Men umrimda ko'p kichkina qizlarni ko'rganman, ammo hech birida bunday bo'yin yo'q edi! Yo'q, yo'q! Sen ilonsan; inkor qilishning foydasi yo'q. Endi menga hech qachon tuxum tatib ko'rmaganingni aytasan, shekilli!”

“Tuxum tatib ko'rganman, albatta,” dedi juda rostgo'y bola bo'lgan Alisa; “ammo kichkina qizlar ham ilonlar kabi tuxum yeyishadi, bilasanmi.”

“Ishonmayman,” dedi Kaptar; “ammo agar yeyishsa, unda ular ham ilonning bir turi, aytadiganim shu.”

Bu Alisa uchun shunchalik yangi fikr ediki, u bir-ikki daqiqa butunlay jim qoldi, bu esa Kaptarga shuni qo'shib qo'yish imkonini berdi: “Sen tuxum qidiryapsan, buni juda yaxshi bilaman; sening kichkina qiz yoki ilon ekaningdan menga nima farqi bor?”

“Men uchun buning farqi katta,” dedi Alisa shoshib; “ammo gap shundaki, men tuxum qidirmayapman; qidirganimda ham, seniki menga kerak emas edi: men xom tuxumni yoqtirmayman.”

“Unda yo'qol!” dedi Kaptar arazlagan ohangda, yana iniga joylashar ekan. Alisa daraxtlar orasida iloji boricha cho'kkalab oldi, chunki bo'yni doim shoxlarga chirmashib qolar va ora-sira to'xtab, uni yechishiga to'g'ri kelardi. Bir ozdan keyin u qo'lida hali ham qo'ziqorin bo'laklari borligini esladi va juda ehtiyotkorlik bilan ishga kirishdi, goh biridan, goh ikkinchisidan kemirib, goh uzunroq, goh kaltaroq bo'lib, nihoyat o'zining odatdagi bo'yiga tushishga muvaffaq bo'ldi.

To'g'ri o'lchamga yaqin bo'lmaganiga shunchalik ko'p vaqt bo'lgan ediki, avvaliga bu juda g'alati tuyuldi; ammo bir necha daqiqada o'rganib qoldi va odatdagidek o'ziga o'zi gapira boshladi. “Qani, rejamning yarmi bajarildi! Bu o'zgarishlarning hammasi qanchalik chalkash! Bir daqiqadan keyingisiga nima bo'lishimni hech qachon aniq bilmayman! Biroq, o'z bo'yimga qaytdim: keyingi ish o'sha go'zal bog'ga kirish⁠—qiziq, buni qanday qilish mumkin?” Buni aytayotib, u birdan ochiq bir joyga chiqib qoldi; u yerda balandligi bir metr yigirma santimetrcha keladigan kichkina uy bor edi. “U yerda kim yashasa ham,” deb o'yladi Alisa, “ularning oldiga bu o'lchamda chiqish aslo yaramaydi: axir ularni qo'rqitib, esdan chiqarib yuboraman!” Shuning uchun u yana o'ng qo'lidagi bo'lakni kemira boshladi va bo'yini yigirma uch santimetrgacha tushirmaguncha uyga yaqinlashishga jur'at qilmadi.$kitap$, 620) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 5, $kitap$VI: Cho'chqa va qalampir$kitap$, $kitap$U bir-ikki daqiqa uyga qarab, endi nima qilsam ekan, deb o'ylab turdi; shu payt birdan o'rmondan liboslik bir xizmatkor yugurib chiqdi⁠—(u libos kiygani uchun uni xizmatkor deb hisobladi: aks holda, faqat yuziga qarab, uni baliq degan bo'lardi)⁠—va barmoqlarining bo'g'imlari bilan eshikni qattiq taqillatdi. Eshikni yumaloq yuzli, qurbaqanikidek katta ko'zli boshqa bir liboslik xizmatkor ochdi; Alisa ikkala xizmatkorning ham boshlarining hamma yog'ida jingalak bo'lib turgan upalangan sochlari borligini payqadi. Bularning hammasi nima ekanini bilishga juda qiziqdi va tinglash uchun o'rmondan biroz chetga sekin chiqdi.

Baliq-Xizmatkor ishni qo'ltig'i ostidan deyarli o'zidek katta ulkan maktub chiqarishdan boshladi va uni ikkinchisiga topshirar ekan, tantanali ohangda dedi: “Gersoginyaga. Qirolichadan kroket o'ynashga taklif.” Qurbaqa-Xizmatkor xuddi shu tantanali ohangda, faqat so'zlarning tartibini biroz o'zgartirib takrorladi: “Qirolichadan. Gersoginyaga kroket o'ynashga taklif.”

Keyin ikkalasi ham yergacha egilib ta'zim qilishdi va jingalaklari bir-biriga chirmashib qoldi.

Alisa bunga shunchalik kuldiki, ular eshitib qolishidan qo'rqib, yana o'rmonga qochishga majbur bo'ldi; keyingi safar mo'ralaganida Baliq-Xizmatkor ketib bo'lgan, ikkinchisi esa eshik yonida yerda o'tirib, osmonga ahmoqona tikilib turardi.

Alisa tortinib eshik oldiga bordi va taqillatdi.

“Taqillatishning hech qanday foydasi yo'q,” dedi Xizmatkor, “buning ikki sababi bor. Birinchidan, men ham eshikning sen turgan tomonidaman; ikkinchidan, ichkarida shunday shovqin qilishyaptiki, hech kim seni eshita olmaydi.” Haqiqatan ham ichkarida juda g'ayrioddiy shovqin bo'layotgan edi⁠—tinimsiz uvillash va aksirish, ora-sira esa go'yo likopcha yoki choynak chil-chil sinib ketgandek qattiq taraqlash.

“Unda, iltimos,” dedi Alisa, “men ichkariga qanday kiraman?”

“Taqillatishingda biror ma'no bo'lishi mumkin edi,” deb davom etdi Xizmatkor unga quloq solmay, “agar eshik oramizda bo'lsa. Masalan, agar sen ichkarida bo'lsang, taqillatarding va men seni tashqariga chiqarishim mumkin edi, bilasanmi.” U gapirayotgan butun vaqt davomida osmonga qarab turardi va Alisa buni qat'iyan odobsizlik deb bildi. “Ammo balki u buni qilmasligi mumkin emasdir,” dedi u o'ziga o'zi; “ko'zlari deyarli boshining tepasida-ku. Ammo baribir savollarga javob bera oladi.⁠—Men ichkariga qanday kiraman?” deb takrorladi u ovoz chiqarib.

“Men shu yerda o'tiraman,” dedi Xizmatkor, “ertagacha⁠—”

Aynan shu payt uyning eshigi ochildi va katta bir likopcha to'ppa-to'g'ri Xizmatkorning boshiga qarab uchib chiqdi: u burnini zo'rg'a tegib o'tdi va uning orqasidagi daraxtlardan biriga urilib, chil-chil sindi.

“⁠—yoki balki indingacha,” deb davom etdi Xizmatkor o'sha ohangda, xuddi hech narsa bo'lmagandek.

“Men ichkariga qanday kiraman?” deb so'radi Alisa yana, balandroq ovozda.

“Umuman ichkariga kirishing kerakmi o'zi?” dedi Xizmatkor. “Birinchi savol shu-ku, bilasanmi.”

Shubhasiz, shunday edi: faqat Alisaga bu gapni aytishlari yoqmadi. “Haqiqatan ham dahshat,” deb g'o'ldiradi u o'ziga o'zi, “bu maxluqlarning hammasi qanday bahslashishadi. Odamni aqldan ozdirishga yetadi!”

Xizmatkor buni o'z gapini biroz o'zgartirib takrorlash uchun yaxshi fursat deb bilganga o'xshardi. “Men shu yerda o'tiraman,” dedi u, “goh-goh, kunlab, kunlab.”

“Ammo men nima qilaman?” dedi Alisa.

“Nima xohlasang,” dedi Xizmatkor va hushtak chala boshladi.

“Oh, u bilan gaplashishning foydasi yo'q,” dedi Alisa umidsizlik bilan: “u butunlay ahmoq!” Va eshikni ochib, ichkariga kirdi.

Eshik to'g'ridan-to'g'ri bir chetidan ikkinchi chetigacha tutunga to'la katta oshxonaga olib kirardi: Gersoginya o'rtada uch oyoqli kursichada o'tirib, chaqaloqni emizayotgan edi; oshpaz esa olov ustiga engashib, sho'rva to'la ko'rinadigan katta qozonni aralashtirardi.

“O'sha sho'rvada qalampir, albatta, juda ko'p!” dedi Alisa o'ziga o'zi, aksirishdan gapira olgancha.

Havoda ham, albatta, juda ko'p edi. Hatto Gersoginya ham ora-sira aksirardi; chaqaloqqa kelsak, u bir lahza ham to'xtamay goh aksirar, goh uvillardi. Oshxonada aksirmaydigan yagona narsalar oshpaz va o'choq oldida o'tirib, og'zi qulog'igacha iljayib turgan katta mushuk edi.

“Iltimos, aytib bera olasizmi,” dedi Alisa biroz tortinib, chunki birinchi bo'lib gapirishi odobga to'g'ri keladimi-yo'qmi, unchalik ishonchi komil emas edi, “mushugingiz nega bunday iljayadi?”

“U Cheshir mushugi,” dedi Gersoginya, “sababi shu. Cho'chqa!”

U oxirgi so'zni shunday to'satdan qattiqlik bilan aytdiki, Alisa sakrab tushdi; ammo bir lahzadan keyin bu so'z unga emas, chaqaloqqa aytilganini ko'rdi va dadillanib, yana davom etdi:⁠—

“Men Cheshir mushuklari doim iljayishini bilmasdim; aslida mushuklar iljaya olishini ham bilmasdim.”

“Hammasi iljaya oladi,” dedi Gersoginya; “ko'pchiligi iljayadi ham.”

“Men iljayadigan birorta mushukni bilmayman,” dedi Alisa juda xushmuomalalik bilan, suhbatga kirishganidan ancha mamnun bo'lib.

“Sen ko'p narsani bilmaysan,” dedi Gersoginya; “gap shunda.”

Alisaga bu gapning ohangi sira yoqmadi va boshqa biror suhbat mavzusini boshlasa yaxshi bo'ladi, deb o'yladi. U biror mavzu tanlashga urinayotganda oshpaz sho'rva qozonini olovdan oldi va darhol qo'li yetgan hamma narsani Gersoginya va chaqaloqqa ota boshladi⁠—avval o'choq anjomlari uchdi; keyin qozonlar, likopchalar va idishlar yomg'iri boshlandi. Gersoginya ular unga tekkanida ham e'tibor bermadi; chaqaloq esa allaqachon shunchalik uvillayotgan ediki, zarbalar uning jonini og'ritayaptimi-yo'qmi, aytish butunlay imkonsiz edi.

“Oh, iltimos, nima qilayotganingizga ehtiyot bo'ling!” deb qichqirdi Alisa dahshatdan joyida sakrab-sakrab. “Oh, ana uning qimmatbaho burni ketdi!” chunki g'ayrioddiy katta bir qozon uning burni yonidan uchib o'tib, uni deyarli olib ketay dedi.

“Agar hamma o'z ishi bilan shug'ullansa,” dedi Gersoginya xirillagan ovoz bilan, “dunyo hozirgidan ancha tezroq aylanardi.”

“Bu esa foydali bo'lmasdi,” dedi o'z bilimidan ozgina ko'rsatish imkoniyati paydo bo'lganidan juda xursand bo'lgan Alisa. “Bir o'ylab ko'ring, kecha va kunduz bilan nima ishlar bo'lardi! Bilasizmi, yer o'z o'qi atrofida yigirma to'rt soatda aylanadi⁠—”

“O'q demishkan,” dedi Gersoginya, “uni otib tashlanglar! Yo'q, boshini kesinglar!”

Alisa ishorani tushunarmikan, deb oshpazga ancha xavotir bilan qaradi; ammo oshpaz sho'rvani zo'r berib aralashtirar va tinglamayotganga o'xshardi, shuning uchun u yana davom etdi: “Yigirma to'rt soat, menimcha; yoki o'n ikkimi? Men⁠—”

“Oh, meni bezovta qilma,” dedi Gersoginya; “men raqamlarga hech qachon chiday olmaganman!” Va shu bilan u yana bolasini emizishga kirishdi, buni qilar ekan, unga qandaydir alla aytar va har bir satrning oxirida uni qattiq silkitardi:

“Kichik o'g'lingga qo'pol gapir,
Aksirsa, ur uni:
U faqat jig'ingni chiqarish uchun
Qiladi, biladi-ku buni.”

Naqarot (unga oshpaz va chaqaloq ham qo'shildi):⁠—

“Vov! vov! vov!”

Gersoginya qo'shiqning ikkinchi bandini aytar ekan, chaqaloqni tinmay qattiq yuqoriga otib, ilib olardi va bechora jonivor shunchalik uvillardiki, Alisa so'zlarni zo'rg'a eshitardi:⁠—

“O'g'limga qattiq gapiraman,
Aksirsa, uraman;
Chunki u xohlagan paytda
Qalampirdan rosa zavqlanadi!”

Naqarot.

“Vov! vov! vov!”

“Ma! Xohlasang, biroz sen ham qarab tur!” dedi Gersoginya Alisaga, gapirayotib chaqaloqni unga otib. “Men borib, Qirolicha bilan kroket o'ynashga tayyorlanishim kerak,” va shoshib xonadan chiqib ketdi. Oshpaz uning ortidan chiqib ketayotganda tova otdi, ammo tova unga tegmadi.

Alisa chaqaloqni biroz qiyinchilik bilan ilib oldi, chunki u g'alati shakldagi kichkina maxluq bo'lib, qo'l-oyoqlarini har tomonga cho'zib turardi, “xuddi dengiz yulduzidek,” deb o'yladi Alisa. Bechora jonivor Alisa uni ushlaganida bug' mashinasidek pishqirar va tinmay ikki bukilib, keyin yana tikkayib olardi, shunday qilib, birinchi bir-ikki daqiqada uni ushlab turishning o'zi Alisaning qo'lidan kelgan eng ko'p ish edi.

Uni ko'tarishning to'g'ri usulini aniqlashi bilanoq (bu uni qandaydir tugun qilib burab, keyin o'zini yechib olmasligi uchun o'ng qulog'i va chap oyog'idan qattiq ushlab turish edi), uni ochiq havoga olib chiqdi. “Agar bu bolani o'zim bilan olib ketmasam,” deb o'yladi Alisa, “ular uni bir-ikki kun ichida albatta o'ldirishadi: uni qoldirib ketish qotillik bo'lmaydimi?” U oxirgi so'zlarni ovoz chiqarib aytdi va jonivor javoban xurilladi (u endi aksirishni to'xtatgan edi). “Xurillama,” dedi Alisa; “bu o'zingni ifoda etishning sira to'g'ri yo'li emas.”

Chaqaloq yana xurilladi va Alisa unga nima bo'lganini bilish uchun juda xavotir bilan yuziga qaradi. Uning burni juda tepaga qayrilgani shubhasiz edi, haqiqiy burundan ko'ra ko'proq tumshuqqa o'xshardi; ko'zlari ham chaqaloq uchun haddan tashqari kichrayib borardi: umuman olganda, Alisaga bu narsaning ko'rinishi sira yoqmadi. “Ammo balki u shunchaki o'ksiyotgandir,” deb o'yladi u va yosh bormikan, deb yana uning ko'zlariga qaradi.

Yo'q, hech qanday ko'z yosh yo'q edi. “Agar cho'chqaga aylanmoqchi bo'lsang, azizim,” dedi Alisa jiddiy ohangda, “sen bilan boshqa ishim bo'lmaydi. Bilib qo'y!” Bechora jonivor yana o'ksidi (yoki xurilladi, qaysi biri ekanini aytish imkonsiz edi) va ular bir muddat jimgina yo'lda davom etishdi.

Alisa endigina o'ziga o'zi “Xo'sh, bu maxluqni uyga olib borganimda u bilan nima qilaman?” deb o'ylay boshlagan edi, u yana shunchalik qattiq xurilladiki, Alisa biroz cho'chib uning yuziga qaradi. Bu safar xato bo'lishi mumkin emas edi: bu na ko'p, na kam, oddiy cho'chqa edi va Alisa uni bundan ortiq ko'tarib yurish butunlay bema'ni bo'lishini his qildi.

Shunday qilib, u jonivorni yerga qo'ydi va uning jimgina lo'killab o'rmonga ketganini ko'rib, ancha yengil tortdi. “Agar u katta bo'lganida,” dedi u o'ziga o'zi, “dahshatli xunuk bola bo'lardi: ammo menimcha, ancha chiroyli cho'chqa bo'libdi.” Va u tanigan, cho'chqa bo'lsa juda yaxshi bo'ladigan boshqa bolalarni o'ylay boshladi va endigina o'ziga o'zi “qani endi ularni o'zgartirishning to'g'ri yo'lini bilsa edi⁠—” deyayotgan edi, bir necha qadam narida daraxt shoxida o'tirgan Cheshir Mushugini ko'rib, biroz cho'chib tushdi.

Mushuk Alisani ko'rganda faqat iljaydi. U xushfe'l ko'rinardi, deb o'yladi Alisa: shunday bo'lsa ham, uning juda uzun tirnoqlari va juda ko'p tishlari bor edi, shuning uchun unga hurmat bilan munosabatda bo'lish kerak, deb his qildi.

“Cheshir Pishaginasi,” deb boshladi u ancha tortinib, chunki bu nom unga yoqarmikan, sira bilmasdi: ammo Mushuk faqat biroz kengroq iljaydi. “Qani, hozircha mamnun,” deb o'yladi Alisa va davom etdi. “Iltimos, aytib bera olasizmi, bu yerdan qaysi yo'ldan borishim kerak?”

“Bu ko'p jihatdan qayerga yetib borishni xohlashingga bog'liq,” dedi Mushuk.

“Qayerga ekani menga unchalik farqi yo'q⁠—” dedi Alisa.

“Unda qaysi yo'ldan borishingning ham farqi yo'q,” dedi Mushuk.

“⁠—faqat qayergadir yetib borsam bas,” deb qo'shib qo'ydi Alisa tushuntirish sifatida.

“Oh, bunga albatta yetasan,” dedi Mushuk, “faqat yetarlicha uzoq yursang bas.”

Alisa buni inkor etib bo'lmasligini his qildi, shuning uchun boshqa savol berib ko'rdi. “Bu atrofda qanday odamlar yashaydi?”

“Ana u tomonda,” dedi Mushuk o'ng panjasini aylantirib, “Shlyapachi yashaydi: ana u tomonda esa,” ikkinchi panjasini silkitib, “Mart Quyoni yashaydi. Xohlaganingnikiga bor: ikkalasi ham telba.”

“Ammo men telbalar orasiga borishni istamayman,” dedi Alisa.

“Oh, bunga hech narsa qila olmaysan,” dedi Mushuk: “bu yerda hammamiz telbamiz. Men telbaman. Sen telbasan.”

“Mening telba ekanimni qayerdan bilasan?” dedi Alisa.

“Telba bo'lsang kerak,” dedi Mushuk, “bo'lmasa bu yerga kelmas eding.”

Alisa bu hech narsani isbotlamaydi, deb o'yladi; shunday bo'lsa ham, davom etdi: “Sen o'zingning telba ekaningni qayerdan bilasan?”

“Avvalo,” dedi Mushuk, “it telba emas. Buni tan olasanmi?”

“Shunday bo'lsa kerak,” dedi Alisa.

“Xo'sh, unda,” deb davom etdi Mushuk, “ko'rib turibsan, it jahli chiqqanda irillaydi, xursand bo'lganda dumini likillatadi. Men esa xursand bo'lganimda irillayman, jahlim chiqqanda dumimni likillataman. Demak, men telbaman.”

“Men buni irillash emas, xurillash deyman,” dedi Alisa.

“Nima desang de,” dedi Mushuk. “Bugun Qirolicha bilan kroket o'ynaysanmi?”

“Juda istardim,” dedi Alisa, “ammo hali taklif qilinmaganman.”

“Meni o'sha yerda ko'rasan,” dedi Mushuk va g'oyib bo'ldi.

Alisa bunga unchalik hayron bo'lmadi, u g'alati narsalar yuz berishiga shunchalik o'rganib qolayotgan edi. U Mushuk turgan joyga qarab turganida, Mushuk birdan yana paydo bo'ldi.

“Aytgancha, chaqaloq nima bo'ldi?” dedi Mushuk. “So'rashni deyarli unutib qo'yibman.”

“U cho'chqaga aylandi,” dedi Alisa xotirjam ohangda, xuddi Mushuk tabiiy yo'l bilan qaytib kelgandek.

“Shunday bo'ladi, deb o'ylagan edim,” dedi Mushuk va yana g'oyib bo'ldi.

Alisa yarim uni yana ko'rishni kutib, biroz kutib turdi, ammo Mushuk ko'rinmadi va bir-ikki daqiqadan keyin u Mart Quyoni yashaydi, deyilgan tomonga qarab yurdi. “Men shlyapachilarni ilgari ham ko'rganman,” dedi u o'ziga o'zi; “Mart Quyoni ancha qiziqroq bo'ladi, balki hozir may bo'lgani uchun u quturgan telba emasdir⁠—hech bo'lmasa martdagidek telba emasdir.” Buni aytayotib, u yuqoriga qaradi va mana, Mushuk yana daraxt shoxida o'tirgan edi.

“Cho'chqa dedingmi yoki cho'tka?” dedi Mushuk.

“Cho'chqa dedim,” deb javob berdi Alisa; “qani endi bunday to'satdan paydo bo'lib, g'oyib bo'lavermasang: odamning boshini aylantirib yuborasan.”

“Mayli,” dedi Mushuk; va bu safar u juda sekin g'oyib bo'ldi; dumining uchidan boshlab, iljayishi bilan tugadi; iljayish qolgan hamma narsa g'oyib bo'lgandan keyin ham bir muddat o'sha yerda qoldi.

“Ana xolos! Men iljaymaydigan mushukni ko'p ko'rganman,” deb o'yladi Alisa; “ammo mushuksiz iljayish! Bu umrimda ko'rgan eng g'alati narsa!”

U unchalik uzoq yurmay, Mart Quyonining uyi ko'rindi: u buni to'g'ri uy bo'lsa kerak, deb o'yladi, chunki mo'rilari quloq shaklida edi va tomi jun bilan yopilgan edi. Bu shunchalik katta uy ediki, qo'ziqorinning chap qo'ldagi bo'lagidan yana biroz kemirib, bo'yini oltmish santimetrcha ko'tarmaguncha yaqinlashishni istamadi: shunda ham uyga qarab ancha tortinib yurdi va o'ziga o'zi: “Agar u baribir quturgan telba bo'lsa-chi! Qani endi buning o'rniga Shlyapachini ko'rgani borgan bo'lsam!” dedi.$kitap$, 762) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 6, $kitap$VII: Telbalarning choy ziyofati$kitap$, $kitap$Uyning oldida daraxt tagiga stol qo'yilgan edi va Mart Quyoni bilan Shlyapachi uning atrofida choy ichishardi: ularning o'rtasida bir Sonya sichqon qattiq uxlab o'tirar, qolgan ikkovi esa undan yostiq sifatida foydalanib, tirsaklarini uning ustiga tirab, boshi ustidan gaplashishardi. “Sonya uchun juda noqulay,” deb o'yladi Alisa; “faqat u uxlab yotgani uchun, menimcha, qarshi emas.”

Stol katta edi, ammo uchalasi ham uning bir burchagiga tiqilib o'tirishardi: Alisa kelayotganini ko'rib, “Joy yo'q! Joy yo'q!” deb qichqirishdi. “Joy bemalol bor!” dedi Alisa g'azab bilan va stolning bir chetidagi katta kresloga o'tirdi.

“Ozgina vino ich,” dedi Mart Quyoni ruhlantiruvchi ohangda.

Alisa stolning hamma yog'iga qaradi, ammo uning ustida choydan boshqa hech narsa yo'q edi. “Men hech qanday vino ko'rmayapman,” dedi u.

“Yo'q-da,” dedi Mart Quyoni.

“Unda taklif qilishingiz unchalik odobdan emas edi,” dedi Alisa jahl bilan.

“Taklifsiz o'tirishing ham unchalik odobdan emas edi,” dedi Mart Quyoni.

“Bu sizning stolingiz ekanini bilmasdim,” dedi Alisa; “u uch kishidan ancha ko'p odam uchun tuzalgan.”

“Sochingni olish kerak,” dedi Shlyapachi. U ancha vaqtdan beri katta qiziqish bilan Alisaga qarab turgan edi va bu uning birinchi gapi edi.

“Shaxsiy gaplar qilmaslikni o'rganishingiz kerak,” dedi Alisa biroz qattiqqo'llik bilan; “bu juda qo'pollik.”

Shlyapachi buni eshitib, ko'zlarini katta-katta ochdi; ammo faqat shuni dedi: “Qarg'a nima uchun yozuv stoliga o'xshaydi?”

“Qani, endi biroz maza qilamiz!” deb o'yladi Alisa. “Topishmoq aytishni boshlaganlaridan xursandman⁠—menimcha, buni topa olaman,” deb qo'shib qo'ydi u ovoz chiqarib.

“Ya'ni javobini topa olaman, deb o'ylayapsanmi?” dedi Mart Quyoni.

“Xuddi shunday,” dedi Alisa.

“Unda nima demoqchi bo'lsang, shuni aytishing kerak,” deb davom etdi Mart Quyoni.

“Aytyapman-ku,” deb shoshib javob berdi Alisa; “hech bo'lmasa⁠—hech bo'lmasa nima desam, shuni nazarda tutaman⁠—bu bir xil narsa, bilasizmi.”

“Sira bir xil narsa emas!” dedi Shlyapachi. “Unda ‘Yeganimni ko'raman’ bilan ‘Ko'rganimni yeyman’ ham bir xil narsa, deyishing mumkin!”

“Unda,” deb qo'shib qo'ydi Mart Quyoni, “‘Olganimni yoqtiraman’ bilan ‘Yoqtirganimni olaman’ ham bir xil narsa, deyishing mumkin!”

“Unda,” deb qo'shib qo'ydi uyqusida gapirayotganga o'xshagan Sonya, “‘Uxlaganimda nafas olaman’ bilan ‘Nafas olganimda uxlayman’ ham bir xil narsa, deyishing mumkin!”

“Sen uchun bu bir xil narsa,” dedi Shlyapachi va shu yerda suhbat uzilib qoldi; davra bir daqiqa jim o'tirdi, bu orada Alisa qarg'alar va yozuv stollari haqida eslay olgan hamma narsani o'yladi, bu esa unchalik ko'p emas edi.

Jimlikni birinchi bo'lib Shlyapachi buzdi. “Bugun oyning nechanchi kuni?” dedi u Alisaga o'girilib: u cho'ntagidan soatini chiqarib, unga bezovtalik bilan qarar, ora-sira silkitib, qulog'iga tutardi.

Alisa biroz o'ylab, keyin: “To'rtinchi,” dedi.

“Ikki kun orqada!” deb xo'rsindi Shlyapachi. “Senga sariyog' mexanizmga to'g'ri kelmaydi, demaganmidim!” deb qo'shib qo'ydi u Mart Quyoniga jahl bilan qarab.

“Bu eng yaxshi sariyog' edi,” deb yuvoshlik bilan javob berdi Mart Quyoni.

“Ha, ammo ichiga biroz non ushoqlari ham kirib qolgan bo'lsa kerak,” deb g'o'ldiradi Shlyapachi: “uni non pichog'i bilan solmasliging kerak edi.”

Mart Quyoni soatni oldi va unga g'amgin qaradi: keyin uni choy piyolasiga botirdi va yana qaradi: ammo o'zining birinchi gapidan yaxshiroq hech narsa o'ylab topa olmadi: “Bu eng yaxshi sariyog' edi, bilasanmi.”

Alisa biroz qiziqish bilan uning yelkasi ustidan qarab turgan edi. “Qanday kulgili soat!” dedi u. “Oyning nechanchi kuni ekanini ko'rsatadi-yu, soat necha ekanini ko'rsatmaydi!”

“Nega ko'rsatishi kerak?” deb g'o'ldiradi Shlyapachi. “Sening soating qaysi yil ekanini ko'rsatadimi?”

“Albatta yo'q,” deb darhol javob berdi Alisa: “ammo bu bir yil juda uzoq vaqt o'zgarmay turgani uchun.”

“Meniki ham xuddi shunday,” dedi Shlyapachi.

Alisa dahshatli darajada boshi qotdi. Shlyapachining gapida hech qanday ma'no yo'qdek tuyulardi, ammo u, shubhasiz, o'zbekcha edi. “Sizni unchalik tushunmadim,” dedi u iloji boricha xushmuomalalik bilan.

“Sonya yana uxlab qoldi,” dedi Shlyapachi va uning burniga ozgina issiq choy quydi.

Sonya sabrsizlik bilan boshini chayqadi va ko'zlarini ochmay dedi: “Albatta, albatta; men ham aynan shuni aytmoqchi edim.”

“Topishmoqni topdingmi?” dedi Shlyapachi yana Alisaga o'girilib.

“Yo'q, taslim bo'ldim,” deb javob berdi Alisa: “javobi nima?”

“Zarracha ham tasavvurim yo'q,” dedi Shlyapachi.

“Meniki ham,” dedi Mart Quyoni.

Alisa charchab xo'rsindi. “Menimcha, vaqtni javobi yo'q topishmoqlar aytib behuda o'tkazishdan ko'ra yaxshiroq ish qilsangiz bo'lardi,” dedi u.

“Agar sen Vaqtni men kabi yaxshi bilganingda,” dedi Shlyapachi, “uni behuda o'tkazish haqida gapirmas eding. U narsa emas, u — kimdir.”

“Nima demoqchi ekaningizni tushunmayapman,” dedi Alisa.

“Albatta tushunmaysan!” dedi Shlyapachi mensimay boshini silkitib. “Menimcha, sen hatto Vaqt bilan hech qachon gaplashmagansan ham!”

“Balki gaplashmaganman,” deb ehtiyotkorlik bilan javob berdi Alisa: “ammo musiqa o'rganayotganda vaqtni urib sanashim kerakligini bilaman.”

“Oh! Gap shunda ekan,” dedi Shlyapachi. “U kaltak yeyishga chidamaydi. Agar u bilan yaxshi munosabatda bo'lsang edi, u soat bilan xohlagan deyarli hamma narsangni qilardi. Masalan, ertalab soat to'qqiz bo'ldi, deylik, aynan darslar boshlanadigan vaqt: Vaqtga bir shivirlab ishora qilishing kifoya, soat ko'z ochib yumguncha aylanib ketadi! Bir yarim, tushlik vaqti!”

(“Qani endi shunday bo'lsa,” dedi Mart Quyoni o'ziga o'zi pichirlab.)

“Bu, albatta, ajoyib bo'lardi,” dedi Alisa o'ychan holda: “ammo unda⁠—men hali och bo'lmagan bo'lardim-ku, bilasizmi.”

“Avvaliga, balki, bo'lmasding,” dedi Shlyapachi: “ammo soatni xohlagancha bir yarimda ushlab tura olarding.”

“Siz shunday qilasizmi?” deb so'radi Alisa.

Shlyapachi g'amgin holda boshini chayqadi. “Menmi? Yo'q!” deb javob berdi u. “Biz o'tgan martda janjallashib qoldik⁠—aynan u telba bo'lishidan oldin, bilasanmi⁠—” (choy qoshig'i bilan Mart Quyonini ko'rsatib) “⁠—bu Chirva Qirolichasi bergan katta konsertda edi va men mana buni kuylashim kerak edi:

‘Miltilla, miltilla, ko'rshapalak!
Nima qilarkansan, qiziq, ha!’

Balki bu qo'shiqni bilarsan?”

“Shunga o'xshash narsani eshitganman,” dedi Alisa.

“U shunday davom etadi, bilasanmi,” deb davom etdi Shlyapachi:⁠—

‘Dunyo uzra uchasan,
Osmonda choy patnisidek.
Miltilla, miltilla⁠—’ ”

Shu yerda Sonya silkinib qo'ydi va uyqusida kuylay boshladi: “Miltilla, miltilla, miltilla, miltilla⁠—” va shunchalik uzoq davom etdiki, uni to'xtatish uchun chimchilashga majbur bo'lishdi.

“Xo'sh, men birinchi bandni endigina tugatgan edim,” dedi Shlyapachi, “Qirolicha sakrab turib, bor ovozi bilan baqirdi: ‘U vaqtni o'ldiryapti! Boshini kesinglar!’ ”

“Qanday dahshatli vahshiylik!” deb xitob qildi Alisa.

“Va o'shandan beri,” deb davom etdi Shlyapachi g'amgin ohangda, “u men so'ragan hech narsani qilmaydi! Endi soat doim olti.”

Alisaning xayoliga ajoyib fikr keldi. “Bu yerga shuncha ko'p choy idishlari qo'yilganining sababi shumi?” deb so'radi u.

“Ha, shu,” dedi Shlyapachi xo'rsinib: “doim choy vaqti va oraliqda idishlarni yuvishga vaqtimiz yo'q.”

“Unda, menimcha, stol atrofida o'rin almashib turasizlar?” dedi Alisa.

“Xuddi shunday,” dedi Shlyapachi: “idishlar ishlatilgan sari.”

“Ammo yana boshiga qaytib kelganingizda nima bo'ladi?” deb so'rashga jur'at qildi Alisa.

“Mavzuni o'zgartirsak,” deb gapni bo'ldi Mart Quyoni esnab. “Bundan zerika boshladim. Yosh xonim bizga biror hikoya aytib bersin, deb taklif qilaman.”

“Afsuski, men hech qanday hikoya bilmayman,” dedi Alisa bu taklifdan ancha cho'chib.

“Unda Sonya aytib beradi!” deb qichqirishdi ikkalasi baravar. “Uyg'on, Sonya!” Va uni bir vaqtda ikki tomonidan chimchilashdi.

Sonya sekin ko'zlarini ochdi. “Men uxlamayotgan edim,” dedi u xirillagan, zaif ovozda: “sizlar aytgan har bir so'zni eshitdim.”

“Bizga hikoya aytib ber!” dedi Mart Quyoni.

“Ha, iltimos, aytib ber!” deb yalindi Alisa.

“Tezroq ham bo'l,” deb qo'shib qo'ydi Shlyapachi, “bo'lmasa tugatmay turib yana uxlab qolasan.”

“Bir bor ekan, bir yo'q ekan, uchta kichkina opa-singil bor ekan,” deb shoshib boshladi Sonya; “ularning ismlari Elsi, Leysi va Tilli ekan; ular bir quduqning tubida yashashar ekan⁠—”

“Ular nima bilan kun ko'rishar ekan?” dedi yeyish-ichish masalalariga doim katta qiziqish bildiradigan Alisa.

“Ular shinni bilan kun ko'rishar ekan,” dedi Sonya bir-ikki daqiqa o'ylagandan keyin.

“Ular bunday qila olmasdi, bilasanmi,” dedi Alisa muloyimlik bilan; “ular kasal bo'lib qolardi.”

“Bo'lishdi ham,” dedi Sonya; “juda kasal.”

Alisa bunday g'ayrioddiy turmush tarzi qanday bo'lishini tasavvur qilishga urindi, ammo bu uning boshini juda qotirdi, shuning uchun u davom etdi: “Ammo ular nega quduq tubida yashashar ekan?”

“Yana ozgina choy ich,” dedi Mart Quyoni Alisaga juda samimiy ohangda.

“Men hali hech narsa ichmadim,” deb xafa ohangda javob berdi Alisa, “shuning uchun ko'proq icholmayman.”

“Kamroq icholmayman, demoqchisan,” dedi Shlyapachi: “hech narsadan ko'proq ichish juda oson.”

“Sizning fikringizni hech kim so'ramadi,” dedi Alisa.

“Endi kim shaxsiy gaplar qilyapti?” deb so'radi Shlyapachi g'olibona.

Alisa bunga nima deyishni unchalik bilmadi: shuning uchun o'ziga ozgina choy va sariyog'li non oldi, keyin Sonyaga o'girilib, savolini takrorladi. “Ular nega quduq tubida yashashar ekan?”

Sonya yana bir-ikki daqiqa bu haqda o'yladi, keyin: “Bu shinni qudug'i ekan,” dedi.

“Bunday narsa bo'lmaydi!” deb juda jahl bilan boshlayotgan edi Alisa, ammo Shlyapachi bilan Mart Quyoni “Tss! Tss!” deyishdi va Sonya arazlab: “Agar odob saqlay olmasang, yaxshisi hikoyani o'zing tugat,” dedi.

“Yo'q, iltimos, davom et!” dedi Alisa juda kamtarlik bilan; “boshqa gapingni bo'lmayman. Balki bitta shunday quduq bordir.”

“Bitta emish!” dedi Sonya g'azab bilan. Shunga qaramay, u davom etishga rozi bo'ldi. “Va shunday qilib, bu uchta kichkina opa-singil⁠—ular tortishni o'rganishar ekan, bilasanmi⁠—”

“Nimani tortishar ekan?” dedi Alisa, bergan va'dasini butunlay unutib.

“Shinni,” dedi Sonya, bu safar umuman o'ylamay.

“Menga toza piyola kerak,” deb gapni bo'ldi Shlyapachi: “hammamiz bir o'rin surilaylik.”

U gapirayotib surildi va Sonya uning ortidan bordi: Mart Quyoni Sonyaning o'rniga o'tdi va Alisa ancha istamaygina Mart Quyonining o'rnini egalladi. Bu o'zgarishdan foyda ko'rgan yagona odam Shlyapachi edi: Alisaning ahvoli esa avvalgidan ancha yomonlashdi, chunki Mart Quyoni endigina sut ko'zachasini likopchasiga ag'darib yuborgan edi.

Alisa Sonyani yana xafa qilishni istamadi, shuning uchun juda ehtiyotkorlik bilan boshladi: “Ammo tushunmayapman. Ular shinnini qayerdan tortishar ekan?”

“Suv qudug'idan suv tortish mumkin,” dedi Shlyapachi; “demak, shinni qudug'idan shinni tortish ham mumkin, deb o'ylayman⁠—shunday emasmi, ahmoq?”

“Ammo ular quduqning ichida edi-ku,” dedi Alisa Sonyaga, bu oxirgi gapga e'tibor bermaslikni afzal ko'rib.

“Albatta ichida edi,” dedi Sonya; “⁠—rosa ichida.”

Bu javob bechora Alisani shunchalik chalkashtirib yubordiki, u Sonyaga bir muddat gapini bo'lmay davom etishiga yo'l qo'ydi.

“Ular tortishni o'rganishar ekan,” deb davom etdi Sonya esnab, ko'zlarini ishqalab, chunki uning uyqusi juda kelayotgan edi; “va ular har xil narsalarning rasmini tortishar ekan⁠—M harfi bilan boshlanadigan hamma narsani⁠—”

“Nega M bilan?” dedi Alisa.

“Nega bo'lmasin?” dedi Mart Quyoni.

Alisa jim qoldi.

Sonya bu paytda ko'zlarini yumib, mudray boshlagan edi; ammo Shlyapachi uni chimchilaganda, kichkina chinqiriq bilan yana uyg'ondi va davom etdi: “⁠—M bilan boshlanadigan, masalan, mixlar, mehtob, mulohaza va mo'llik⁠—bilasan, odamlar ‘mo'l-ko'l’ deyishadi⁠—sen hech mo'llikning rasmini ko'rganmisan?”

“Rostdan, endi siz so'raganingizda,” dedi Alisa juda chalkashib, “menimcha, yo'q⁠—”

“Unda gapirmasliging kerak,” dedi Shlyapachi.

Bu qo'pollik Alisa chiday oladiganidan ortiq edi: u katta nafrat bilan o'rnidan turdi va ketib qoldi; Sonya darhol uxlab qoldi va qolgan ikkalasi uning ketishiga zarracha ham e'tibor berishmadi, holbuki Alisa ular ortidan chaqirisharmikan, deb yarim umid qilib, bir-ikki marta ortiga qaradi: ularni oxirgi marta ko'rganida, ular Sonyani choynakka tiqishga urinishayotgan edi.

“Nima bo'lganda ham, u yerga boshqa hech qachon bormayman!” dedi Alisa o'rmonda yo'l topib borar ekan. “Bu umrimda qatnashgan eng ahmoqona choy ziyofati!”

Aynan buni aytayotganda, u daraxtlardan birining to'g'ri ichiga olib kiradigan eshigi borligini payqadi. “Bu juda qiziq!” deb o'yladi u. “Ammo bugun hamma narsa qiziq. Menimcha, darhol kirsam ham bo'ladi.” Va u ichkariga kirdi.

U yana bir bor o'zini o'sha uzun zalda, kichkina shisha stolning yonida ko'rdi. “Bu safar yaxshiroq uddalayman,” dedi u o'ziga o'zi va ishni kichkina oltin kalitni olib, bog'ga olib boradigan eshikni ochishdan boshladi. Keyin bo'yi o'ttiz santimetrcha bo'lguncha qo'ziqorinni kemira boshladi (uning bir bo'lagini cho'ntagida saqlab qo'ygan edi): keyin kichkina yo'lakdan yurdi: va keyin⁠—nihoyat o'zini o'sha go'zal bog'da, rang-barang gulzorlar va salqin favvoralar orasida ko'rdi.$kitap$, 712) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 7, $kitap$VIII: Qirolichaning kroket maydoni$kitap$, $kitap$Bog'ning kirish qismi yaqinida katta bir atirgul butasi turardi: unda o'sayotgan atirgullar oq edi, ammo uning yonida uchta bog'bon bor edi va ular zo'r berib atirgullarni qizilga bo'yashardi. Alisa buni juda g'alati narsa deb bildi va ularni tomosha qilish uchun yaqinroq bordi; endigina ularning oldiga yetganda, ulardan birining shunday deganini eshitdi: “Ehtiyot bo'l, Beshlik! Ustimga bunday bo'yoq sachratma!”

“Men ataylab qilmadim,” dedi Beshlik arazlagan ohangda; “Yettilik tirsagimga turtib yubordi.”

Bunga javoban Yettilik boshini ko'tarib: “Barakalla, Beshlik! Aybni doim boshqalarga ag'dar!” dedi.

“Sen gapirmay qo'yaqol!” dedi Beshlik. “Kechagina Qirolichaning seni boshi kesilishga loyiq, deganini eshitdim!”

“Nima uchun?” dedi birinchi gapirgan.

“Bu seni qiziqtirmasin, Ikkilik!” dedi Yettilik.

“Qiziqtiradi, albatta!” dedi Beshlik, “men unga aytaman⁠—u oshpazga piyoz o'rniga lola piyozlarini olib borgani uchun.”

Yettilik cho'tkasini yerga otib yubordi va endigina “Shunday adolatsizlikning ham⁠—” deb boshlagan edi, ko'zi tasodifan ularni tomosha qilib turgan Alisaga tushdi va u birdan o'zini tutib qoldi: boshqalar ham atrofga qarashdi va hammasi yergacha egilib ta'zim qilishdi.

“Aytib bera olasizlarmi,” dedi Alisa biroz tortinib, “nega o'sha atirgullarni bo'yayapsizlar?”

Beshlik bilan Yettilik hech narsa demadi, Ikkilikka qarashdi. Ikkilik past ovozda boshladi: “Gap shundaki, ko'rib turibsizmi, xonimcha, bu yerda qizil atirgul butasi bo'lishi kerak edi, biz esa xato qilib oq butani o'tqazib qo'yibmiz; agar Qirolicha buni bilib qolsa, hammamizning boshimizni kesib tashlashadi, bilasiz. Shuning uchun, ko'rib turibsiz, xonimcha, u kelguncha qo'limizdan kelganini qilyapmiz⁠—” Shu payt bog'ning narigi tomoniga xavotir bilan qarab turgan Beshlik “Qirolicha! Qirolicha!” deb qichqirdi va uchala bog'bon darhol yuztuban yerga yotib olishdi. Ko'plab oyoq tovushlari eshitildi va Alisa Qirolichani ko'rishga intilib, atrofga qaradi.

Avval qo'llarida chillak naqshli to'qmoqlar ko'targan o'nta askar keldi; ularning hammasi xuddi uchta bog'bon kabi cho'zinchoq va yassi edi, qo'l-oyoqlari burchaklarida edi: keyin o'nta saroy a'yoni keldi; ular boshdan-oyoq g'ishtlar bilan bezatilgan edi va askarlar kabi juft-juft bo'lib yurishardi. Ulardan keyin qirollik bolalari keldi; ular o'nta edi va bu jajji yoqimtoylar qo'l ushlashib, juft-juft bo'lib, quvnoq sakrab kelishardi: hammasi chirvalar bilan bezatilgan edi. Keyin mehmonlar keldi, ko'pchiligi Qirollar va Qirolichalar edi va ular orasida Alisa Oq Quyonni tanidi: u shoshqaloq, asabiy tarzda gapirar, aytilgan har bir gapga jilmayar va Alisani payqamay o'tib ketdi. Keyin to'q qizil baxmal yostiqchada Qirolning tojini ko'tarib, Chirva Valeti keldi; va bu ulug'vor yurishning eng oxirida Chirva Qiroli va Chirva Qirolichasi kelishdi.

Alisa uchta bog'bon kabi yuztuban yotishi kerakmi-yo'qmi, unchalik ishonchi yo'q edi, ammo yurishlarda bunday qoida borligini hech eshitganini eslay olmadi; “qolaversa,” deb o'yladi u, “agar hamma yuztuban yotishi kerak bo'lsa va uni ko'ra olmasa, yurishning nima keragi bor?” Shuning uchun u turgan joyida qimirlamay kutib turdi.

Yurish Alisaning ro'parasiga kelganda, hammasi to'xtab, unga qarashdi va Qirolicha qattiq ohangda: “Bu kim?” dedi. U buni Chirva Valetiga aytgan edi, valet esa javoban faqat ta'zim qilib, jilmaydi.

“Ahmoq!” dedi Qirolicha sabrsizlik bilan boshini silkitib; va Alisaga o'girilib, davom etdi: “Isming nima, bola?”

“Mening ismim Alisa, oliy hazratlari,” dedi Alisa juda xushmuomalalik bilan; ammo o'ziga o'zi qo'shib qo'ydi: “Axir ular bor-yo'g'i bir dasta qartadan boshqa narsa emas. Ulardan qo'rqishimga hojat yo'q!”

“Bular kim?” dedi Qirolicha atirgul butasi atrofida yotgan uchta bog'bonni ko'rsatib; chunki, ko'rib turibsizki, ular yuztuban yotgani va orqalaridagi naqsh dastaning qolgan qismidagi bilan bir xil bo'lgani uchun, u ularning bog'bonmi, askarmi, saroy a'yonimi yoki o'z bolalaridan uchtasimi, ajrata olmasdi.

“Men qayerdan bilay?” dedi Alisa o'z jasoratidan hayron bo'lib. “Bu mening ishim emas.”

Qirolicha g'azabdan qip-qizil bo'lib ketdi va bir lahza unga yovvoyi hayvondek tikilib turgach, chinqirdi: “Boshini kesinglar! Kesinglar⁠—”

“Bema'nilik!” dedi Alisa juda baland va qat'iy ovozda va Qirolicha jim bo'lib qoldi.

Qirol qo'lini uning bilagiga qo'ydi va tortinib dedi: “O'ylab ko'r, azizim: u hali bola-ku!”

Qirolicha undan jahl bilan yuz o'girdi va Valetga: “Ularni ag'dar!” dedi.

Valet buni bir oyog'i bilan, juda ehtiyotkorlik bilan qildi.

“Turinglar!” dedi Qirolicha chinqiroq, baland ovozda va uchala bog'bon darhol sakrab o'rnidan turib, Qirolga, Qirolichaga, qirollik bolalariga va boshqa hammaga ta'zim qila boshlashdi.

“Bas qilinglar!” deb chinqirdi Qirolicha. “Boshimni aylantirib yuboryapsizlar.” Keyin atirgul butasiga o'girilib, davom etdi: “Bu yerda nima qilayotgan edinglar?”

“Oliy hazratlari ruxsat bersalar,” dedi Ikkilik juda kamtarona ohangda, gapirayotib bir tizzasiga cho'kib, “biz harakat qilayotgan edik⁠—”

“Tushundim!” dedi bu orada atirgullarni ko'zdan kechirib chiqqan Qirolicha. “Ularning boshini kesinglar!” va yurish davom etdi; baxtsiz bog'bonlarni qatl qilish uchun askarlardan uchtasi orqada qoldi, bog'bonlar esa himoya izlab Alisaning oldiga yugurishdi.

“Sizlarning boshingizni kesishmaydi!” dedi Alisa va ularni yaqin atrofda turgan katta gul tuvagiga solib qo'ydi. Uchta askar ularni qidirib, bir-ikki daqiqa atrofda aylanib yurishdi, keyin jimgina boshqalarning ortidan qadam tashlab ketishdi.

“Ularning boshi kesildimi?” deb baqirdi Qirolicha.

“Ularning boshi ketdi, oliy hazratlari!” deb javoban baqirishdi askarlar.

“Barakalla!” deb baqirdi Qirolicha. “Kroket o'ynashni bilasanmi?”

Askarlar jim qolishdi va Alisaga qarashdi, chunki savol aniq unga qaratilgan edi.

“Ha!” deb baqirdi Alisa.

“Unda kel!” deb na'ra tortdi Qirolicha va Alisa keyin nima bo'larkan, deb juda qiziqqan holda yurishga qo'shildi.

“Bu⁠—bu juda ajoyib kun!” dedi uning yonida tortinchoq bir ovoz. U yuziga xavotir bilan mo'ralab turgan Oq Quyonning yonida ketayotgan edi.

“Juda,” dedi Alisa: “⁠—Gersoginya qani?”

“Tss! Tss!” dedi Quyon past, shoshqaloq ohangda. U gapirayotib xavotir bilan yelkasi osha orqaga qaradi, keyin oyoq uchida ko'tarilib, og'zini Alisaning qulog'iga yaqinlashtirdi va pichirladi: “U qatlga hukm qilingan.”

“Nima uchun?” dedi Alisa.

“‘Qanday achinarli!’ dedingmi?” deb so'radi Quyon.

“Yo'q, demadim,” dedi Alisa: “bu sira achinarli deb o'ylamayman. ‘Nima uchun?’ dedim.”

“U Qirolichaning yuziga shapaloq urdi⁠—” deb boshladi Quyon. Alisa kichkina kulgi chinqirig'ini chiqardi. “Oh, jim!” deb pichirladi Quyon qo'rqqan ohangda. “Qirolicha eshitib qoladi! Bilasanmi, u biroz kech keldi va Qirolicha dedi⁠—”

“Joylaringizni egallanglar!” deb momaqaldiroqdek ovoz bilan baqirdi Qirolicha va odamlar bir-biriga urilib, har tomonga yugura boshlashdi; biroq bir-ikki daqiqada joylashib olishdi va o'yin boshlandi. Alisa umrida bunday g'alati kroket maydonini ko'rmagan, deb o'yladi; hamma yeri do'ngliklar va ariqlar edi; to'plar tirik tipratikanlar, to'qmoqlar tirik flamingolar edi va darvozachalarni hosil qilish uchun askarlar ikki bukilib, qo'l-oyoqlarida turishlari kerak edi.

Alisaning avvaliga duch kelgan asosiy qiyinchiligi flamingosini boshqarish edi: u uning gavdasini oyoqlari osilib turadigan qilib qo'ltig'i ostiga ancha qulay qisib olishga muvaffaq bo'ldi, ammo odatda endigina uning bo'ynini chiroyli qilib to'g'rilab, boshi bilan tipratikanga zarba bermoqchi bo'lganida, flamingo buralib, uning yuziga shunday hayron qiyofada qarardiki, Alisa qah-qah otib kulib yubormay ilojsiz qolardi: uning boshini pastga tushirib, yana boshlamoqchi bo'lganida esa, tipratikan yozilib, o'rmalab ketayotganini ko'rish juda jig'ga tegardi: bularning ustiga, u tipratikanni qayerga yubormoqchi bo'lsa, odatda yo'lda biror do'nglik yoki ariq bo'lardi va ikki bukilgan askarlar doim o'rnidan turib, maydonning boshqa joylariga ketib qolishgani uchun, Alisa tez orada bu haqiqatan ham juda qiyin o'yin, degan xulosaga keldi.

O'yinchilar navbat kutmay hammasi bir vaqtda o'ynashar, butun vaqt davomida janjallashib, tipratikanlar uchun urishishardi; juda qisqa vaqt ichida Qirolicha g'azabdan quturib, oyoqlarini yerga urib yurar va taxminan har daqiqada bir marta “Uning boshini kesinglar!” deb baqirardi.

Alisa o'zini juda bezovta his qila boshladi: albatta, uning hali Qirolicha bilan hech qanday kelishmovchiligi bo'lmagan edi, ammo bu har daqiqada yuz berishi mumkinligini bilardi; “va unda,” deb o'yladi u, “mening holim nima bo'ladi? Bu yerda odamlarning boshini kesishni dahshatli yaxshi ko'rishadi; eng katta mo'jiza shuki, hali ham tirik qolgan kimdir bor!”

U qochish yo'lini qidirib, ko'rinmasdan ketib qola olarmikanman, deb o'ylayotgan edi, havoda g'alati bir ko'rinishni payqab qoldi: avvaliga bu uning boshini juda qotirdi, ammo bir-ikki daqiqa kuzatgach, bu iljayish ekanini tushundi va o'ziga o'zi: “Bu Cheshir Mushugi: endi gaplashadigan kimim bo'ladi,” dedi.

“Ishlaring qalay?” dedi Mushuk, gapirish uchun yetarli og'zi paydo bo'lishi bilanoq.

Alisa ko'zlar paydo bo'lguncha kutdi, keyin bosh irg'adi. “U bilan gaplashishning foydasi yo'q,” deb o'yladi u, “quloqlari, hech bo'lmasa bittasi kelmaguncha.” Yana bir daqiqadan keyin butun boshi paydo bo'ldi, shunda Alisa flamingosini yerga qo'ydi va uni tinglaydigan kimdir borligidan juda xursand bo'lib, o'yin haqida gapira boshladi. Mushuk endi o'zidan yetarlicha ko'rinib turibdi, deb o'ylaganga o'xshardi va boshqa qismi paydo bo'lmadi.

“Ular sira halol o'ynashmayapti, deb o'ylayman,” deb boshladi Alisa ancha shikoyatli ohangda, “va hammasi shunchalik dahshatli janjallashadiki, odam o'z ovozini eshitmaydi⁠—va ularning aniq bir qoidalari yo'qqa o'xshaydi; hech bo'lmasa, bo'lsa ham, hech kim ularga amal qilmaydi⁠—va hamma narsa tirik ekanligi qanchalik chalkash ekanini tasavvur ham qilolmaysan; masalan, men keyingi o'tishim kerak bo'lgan darvozacha maydonning narigi chetida yurib yuribdi⁠—va men hozirgina Qirolichaning tipratikaniga zarba berardim, ammo u menikining kelayotganini ko'rib qochib ketdi!”

“Qirolicha senga qanday tuyuladi?” dedi Mushuk past ovozda.

“Sira yoqmaydi,” dedi Alisa: “u shunchalik juda⁠—” Shu payt u Qirolichaning aynan orqasida turib, tinglayotganini payqadi: shuning uchun davom etdi: “⁠—yutishga yaqinki, o'yinni tugatishga ham arzimaydi.”

Qirolicha jilmaydi va o'tib ketdi.

“Kim bilan gaplashyapsan?” dedi Qirol Alisaning yoniga kelib va Mushukning boshiga katta qiziqish bilan qarab.

“Bu mening do'stim⁠—Cheshir Mushugi,” dedi Alisa: “tanishtirishga ruxsat bering.”

“Uning ko'rinishi menga sira yoqmaydi,” dedi Qirol: “biroq, xohlasa, qo'limni o'pishi mumkin.”

“O'pmaganim ma'qul,” dedi Mushuk.

“Surbetlik qilma,” dedi Qirol, “va menga bunday qarama!” U gapirayotib Alisaning orqasiga o'tdi.

“Mushuk ham qirolga qarashi mumkin,” dedi Alisa. “Buni qaysidir kitobda o'qiganman, ammo qayerda ekanini eslay olmayman.”

“Xo'sh, uni olib tashlash kerak,” dedi Qirol juda qat'iy ohangda va o'sha paytda o'tib ketayotgan Qirolichani chaqirdi: “Azizim! Mana bu mushukni olib tashlatsang edi!”

Qirolichaning katta-kichik barcha qiyinchiliklarni hal qilishning faqat bitta yo'li bor edi. “Uning boshini kesinglar!” dedi u hatto ortiga qaramay.

“Jallodni o'zim olib kelaman,” dedi Qirol ishtiyoq bilan va shoshib ketdi.

Alisa uzoqdan Qirolichaning g'azab bilan chinqirayotgan ovozini eshitib, qaytib borib, o'yin qanday ketayotganini ko'rsam yaxshi bo'ladi, deb o'yladi. U Qirolichaning navbatini o'tkazib yuborgani uchun o'yinchilardan uchtasini qatlga hukm qilganini allaqachon eshitgan edi va ahvol unga sira yoqmasdi, chunki o'yin shunchalik chalkash ediki, navbat unikimi yoki yo'qmi, hech qachon bilmasdi. Shuning uchun u tipratikanini qidirib ketdi.

Uning tipratikani boshqa bir tipratikan bilan urishayotgan edi, bu Alisaga ulardan birini ikkinchisi bilan urib yuborish uchun ajoyib fursat bo'lib tuyuldi: yagona qiyinchilik shunda ediki, uning flamingosi bog'ning narigi tomoniga ketib qolgan edi va Alisa uning u yerda ojizlarcha daraxtga uchib chiqishga urinayotganini ko'rib turardi.

U flamingoni ushlab, qaytib olib kelganida, urush tugagan va ikkala tipratikan ham ko'zdan g'oyib bo'lgan edi: “ammo buning unchalik ahamiyati yo'q,” deb o'yladi Alisa, “chunki maydonning bu tomonidagi hamma darvozachalar ketib qolgan.” Shuning uchun u flamingoni yana qochib ketmasligi uchun qo'ltig'i ostiga qisdi va do'sti bilan yana biroz suhbatlashish uchun qaytib bordi.

U Cheshir Mushugining oldiga qaytganida, uning atrofida ancha katta olomon to'planganini ko'rib hayron qoldi: jallod, Qirol va Qirolicha o'rtasida bahs ketayotgan edi, uchalasi ham bir vaqtda gapirishar, qolganlarning hammasi esa butunlay jim bo'lib, juda bezovta ko'rinishardi.

Alisa paydo bo'lishi bilanoq, uchalasi ham masalani hal qilib berishini so'rab unga murojaat qilishdi va o'z dalillarini unga takrorlashdi, ammo uchalasi bir vaqtda gapirgani uchun ular aynan nima deyayotganini tushunish haqiqatan ham juda qiyin edi.

Jallodning dalili shunday edi: agar boshni kesib oladigan gavda bo'lmasa, boshni kesib bo'lmaydi; u ilgari hech qachon bunday ish qilishga majbur bo'lmagan va bu yoshida boshlamoqchi ham emas.

Qirolning dalili shunday edi: boshi bor har qanday narsaning boshini kesish mumkin va bema'ni gaplarni gapirmaslik kerak.

Qirolichaning dalili shunday edi: agar ko'z ochib yumguncha bu borada biror narsa qilinmasa, u hammani, istisnosiz hammani qatl ettiradi. (Butun to'dani bunchalik jiddiy va xavotirli qilib qo'ygan aynan shu oxirgi gap edi.)

Alisaning xayoliga “Mushuk Gersoginyaniki: yaxshisi, bu haqda undan so'rang,” deyishdan boshqa hech narsa kelmadi.

“U qamoqda,” dedi Qirolicha jallodga: “uni bu yerga olib kel.” Va jallod o'qdek otilib ketdi.

U ketishi bilanoq Mushukning boshi xiralasha boshladi va u Gersoginya bilan qaytib kelganida, butunlay g'oyib bo'lgan edi; shuning uchun Qirol bilan jallod uni qidirib, telbalardek u yoqdan-bu yoqqa yugurishdi, qolganlar esa o'yinga qaytishdi.$kitap$, 740) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 8, $kitap$IX: Soxta Toshbaqaning hikoyasi$kitap$, $kitap$“Seni yana ko'rganimdan qanchalik xursand ekanimni tasavvur ham qilolmaysan, azizim!” dedi Gersoginya qo'lini mehr bilan Alisaning qo'ltig'iga tiqar ekan; va ular birga yurib ketishdi.

Alisa uni bunday yoqimli kayfiyatda ko'rganidan juda xursand bo'ldi va oshxonada uchrashganlarida uni bunchalik vahshiy qilgan, ehtimol, faqat qalampir bo'lgandir, deb o'yladi.

“Men Gersoginya bo'lganimda,” dedi u o'ziga o'zi (ammo unchalik umidvor ohangda emas), “oshxonamda umuman qalampir bo'lmaydi. Sho'rva usiz ham juda yaxshi bo'ladi⁠—Balki odamlarni doim qalampir jizzaki qilar,” deb davom etdi u yangi bir qoida kashf etganidan juda mamnun bo'lib, “sirka esa nordon qiyofali⁠—moychechak choyi esa achchiq tilli⁠—va⁠—va arpa qandi kabi narsalar esa bolalarni shirin xulqli qiladi. Qani endi odamlar buni bilishsa: unda shirinlik borasida bunchalik xasis bo'lishmasdi, bilasizmi⁠—”

Bu paytga kelib u Gersoginyani butunlay unutib qo'ygan edi va uning ovozini qulog'i tagida eshitib, biroz cho'chib tushdi. “Nimanidir o'ylayapsan, azizim, bu esa gapirishni unuttiryapti. Buning ibrati nima ekanini hozir aytolmayman, ammo bir ozdan keyin eslayman.”

“Balki uning ibrati yo'qdir,” deb aytishga jur'at qildi Alisa.

“Bo'ldi, bo'ldi, bola!” dedi Gersoginya. “Hamma narsaning ibrati bor, faqat uni topa bilsang bas.” Va u gapirayotib Alisaning yoniga yanada yaqinroq siqilib oldi.

Alisaga unga bunchalik yaqin turish unchalik yoqmadi: birinchidan, Gersoginya juda xunuk edi; ikkinchidan, uning bo'yi iyagini Alisaning yelkasiga tirash uchun aynan to'g'ri edi va iyagi noqulay darajada o'tkir edi. Biroq u qo'pollik qilishni istamadi, shuning uchun iloji boricha chidadi.

“O'yin endi ancha yaxshi ketyapti,” dedi u suhbatni biroz davom ettirish uchun.

“Shunday,” dedi Gersoginya: “va buning ibrati shuki⁠—‘Oh, muhabbat, muhabbat dunyoni aylantiradi!’ ”

“Kimdir,” deb pichirladi Alisa, “buni hamma o'z ishi bilan shug'ullanishi qiladi, degan edi!”

“Oh, mayli! Bu deyarli bir xil ma'noni anglatadi,” dedi Gersoginya o'tkir kichkina iyagini Alisaning yelkasiga botirib va qo'shib qo'ydi: “va buning ibrati shuki⁠—‘Ma'noga qara, tovushlar o'z holiga o'zi qaraydi.’ ”

“Narsalardan ibrat topishni qanchalik yaxshi ko'radi!” deb o'yladi Alisa o'ziga o'zi.

“Nega qo'limni belingdan quchmayapti, deb hayron bo'layotgandirsan,” dedi Gersoginya bir oz jimlikdan keyin: “sababi shuki, flamingoningning fe'liga ishonchim yo'q. Sinab ko'raymi?”

“U tishlab olishi mumkin,” deb ehtiyotkorlik bilan javob berdi Alisa, sinov o'tkazilishini sira istamay.

“Juda to'g'ri,” dedi Gersoginya: “flamingolar ham, xantal ham tishlaydi. Va buning ibrati shuki⁠—‘Tengi tengi bilan, tezagi qopi bilan.’ ”

“Faqat xantal qush emas-ku,” dedi Alisa.

“Har doimgidek haqsan,” dedi Gersoginya: “narsalarni qanchalik aniq aytasan!”

“Menimcha, u ma'dan,” dedi Alisa.

“Albatta shunday,” dedi Alisa aytgan hamma narsaga rozi bo'lishga tayyor ko'ringan Gersoginya; “bu yaqin atrofda katta xantal koni bor. Va buning ibrati shuki⁠—‘Meniki qancha ko'p bo'lsa, seniki shuncha kam bo'ladi.’ ”

“Oh, bildim!” deb xitob qildi bu oxirgi gapga e'tibor bermagan Alisa, “u sabzavot. Sabzavotga o'xshamaydi, ammo sabzavot.”

“Senga to'liq qo'shilaman,” dedi Gersoginya; “va buning ibrati shuki⁠—‘Qanday ko'rinsang, shunday bo'l’⁠—yoki soddaroq aytishimni xohlasang⁠—‘Boshqalarga bo'lganing yoki bo'lishing mumkin bo'lgan narsa bo'lganingdan boshqacha emasligi ularga boshqacha ko'rinishi mumkinligidan boshqacha emas ekanini hech qachon tasavvur qilma.’ ”

“Menimcha, buni yozilgan holda ko'rsam, yaxshiroq tushunardim,” dedi Alisa juda xushmuomalalik bilan: “ammo siz aytayotganingizda unchalik ergasha olmayapman.”

“Agar xohlasam aytishim mumkin bo'lgan narsalar oldida bu hech narsa emas,” deb mamnun ohangda javob berdi Gersoginya.

“Iltimos, buni bundan uzunroq aytish uchun ovora bo'lmang,” dedi Alisa.

“Oh, ovoragarchilik haqida gapirma!” dedi Gersoginya. “Hozirgacha aytgan hamma gaplarimni senga sovg'a qilaman.”

“Arzon sovg'a!” deb o'yladi Alisa. “Yaxshiyamki, tug'ilgan kun sovg'alarini bunday berishmaydi!” Ammo buni ovoz chiqarib aytishga jur'at qilmadi.

“Yana o'ylayapsanmi?” deb so'radi Gersoginya o'tkir kichkina iyagini yana bir bor botirib.

“O'ylashga haqqim bor,” dedi Alisa keskin ohangda, chunki u biroz xavotirlana boshlagan edi.

“Taxminan,” dedi Gersoginya, “cho'chqalarning uchishga haqqi qancha bo'lsa, shuncha; va buning ib⁠—”

Ammo shu yerda, Alisaning katta hayratiga, Gersoginyaning ovozi hatto o'zining eng sevimli “ibrat” so'zining qoq o'rtasida o'chib qoldi va Alisaning qo'liga ilashgan qo'li titray boshladi. Alisa boshini ko'tardi va mana, ularning ro'parasida qo'llarini qovushtirib, momaqaldiroqdek qovog'ini solgan Qirolicha turardi.

“Ajoyib kun, oliy hazratlari!” deb past, zaif ovoz bilan boshladi Gersoginya.

“Endi seni adolatli ogohlantiraman,” deb baqirdi Qirolicha gapirayotib oyog'ini yerga urib; “yo sen, yo boshing ketishi kerak, yana yarim ko'z ochib yumguncha! Tanlab ol!”

Gersoginya tanlovini qildi va bir lahzada g'oyib bo'ldi.

“O'yinni davom ettiraylik,” dedi Qirolicha Alisaga; Alisa bir og'iz so'z aytishga ham juda qo'rqib ketgan edi, sekin uning ortidan kroket maydoniga qaytdi.

Boshqa mehmonlar Qirolichaning yo'qligidan foydalanib, soyada dam olishayotgan edi: ammo uni ko'rishlari bilanoq, shoshib o'yinga qaytishdi; Qirolicha esa faqat bir lahzalik kechikish ularga jonlariga tushishini aytib qo'ydi.

Ular o'ynayotgan butun vaqt davomida Qirolicha boshqa o'yinchilar bilan janjallashishni va “Uning boshini kesinglar!” deb baqirishni to'xtatmadi. U hukm qilganlarni askarlar hibsga olishardi, askarlar esa, albatta, buning uchun darvozacha bo'lishni to'xtatishlari kerak edi, shunday qilib, yarim soatcha o'tgach, birorta ham darvozacha qolmadi va Qirol, Qirolicha va Alisadan boshqa barcha o'yinchilar hibsda va qatlga hukm qilingan edi.

Keyin Qirolicha butunlay hansirab to'xtadi va Alisaga: “Soxta Toshbaqani ko'rdingmi?” dedi.

“Yo'q,” dedi Alisa. “Men hatto Soxta Toshbaqa nima ekanini ham bilmayman.”

“Undan Soxta Toshbaqa sho'rvasi tayyorlanadi,” dedi Qirolicha.

“Men uni hech qachon ko'rmaganman, eshitmaganman ham,” dedi Alisa.

“Unda kel,” dedi Qirolicha, “u senga o'z tarixini aytib beradi.”

Ular birga ketayotganlarida, Alisa Qirolning past ovozda umuman to'plangan barchaga “Hammangiz kechirildingiz,” deganini eshitdi. “Qani, bu yaxshi gap!” dedi u o'ziga o'zi, chunki Qirolicha buyurgan qatllarning soni uni ancha xafa qilgan edi.

Tez orada ular quyoshda qattiq uxlab yotgan Grifonga duch kelishdi. (Agar Grifon nimaligini bilmasangiz, rasmga qarang.) “Tur, dangasa!” dedi Qirolicha, “va bu yosh xonimni Soxta Toshbaqani ko'rishga va uning tarixini eshitishga olib bor. Men qaytib borib, buyurgan ba'zi qatllarimga qarashim kerak”; va Alisani Grifon bilan yolg'iz qoldirib, ketib qoldi. Alisaga maxluqning ko'rinishi unchalik yoqmadi, ammo umuman olganda, u bilan qolish o'sha vahshiy Qirolichaning ortidan borishdek xavfsiz bo'ladi, deb o'yladi: shuning uchun kutib turdi.

Grifon o'tirib, ko'zlarini ishqaladi: keyin Qirolicha ko'zdan g'oyib bo'lguncha uni kuzatib turdi: keyin pixillab kuldi. “Qanday kulgili!” dedi Grifon yarim o'ziga o'zi, yarim Alisaga.

“Nima kulgili?” dedi Alisa.

“Nima bo'lardi, u-da,” dedi Grifon. “Bularning hammasi uning xayoli: ular hech kimni qatl qilishgani yo'q, bilasan-ku. Qani, yur!”

“Bu yerda hamma ‘qani, yur!’ deydi,” deb o'yladi Alisa uning ortidan sekin borar ekan: “umrimda hech qachon menga bunchalik ko'p buyruq berishmagan, hech qachon!”

Ular uzoq yurmay, uzoqda kichkina qoya bo'rtig'ida g'amgin va yolg'iz o'tirgan Soxta Toshbaqani ko'rishdi va yaqinlashganlarida Alisa uning yuragi yorilib ketadigandek xo'rsinayotganini eshitdi. U unga chin dildan achindi. “Uning qayg'usi nima?” deb so'radi u Grifondan va Grifon deyarli avvalgi so'zlari bilan javob berdi: “Bularning hammasi uning xayoli: hech qanday qayg'usi yo'q, bilasan-ku. Qani, yur!”

Shunday qilib, ular Soxta Toshbaqaning oldiga borishdi, u esa ularga ko'z yoshlarga to'la katta ko'zlari bilan qaradi, ammo hech narsa demadi.

“Mana bu yosh xonim,” dedi Grifon, “sening tarixingni bilmoqchi, bilmoqchi-da.”

“Men unga aytib beraman,” dedi Soxta Toshbaqa chuqur, bo'g'iq ovozda: “ikkalangiz ham o'tiringlar va men tugatmagunimcha bir og'iz ham gapirmanglar.”

Shunday qilib, ular o'tirishdi va bir necha daqiqa hech kim gapirmadi. Alisa o'ziga o'zi o'yladi: “Agar boshlamasa, qanday qilib tugatishini tushunmayapman.” Ammo sabr bilan kutdi.

“Bir vaqtlar,” dedi nihoyat Soxta Toshbaqa chuqur xo'rsinib, “men haqiqiy Toshbaqa edim.”

Bu so'zlardan keyin juda uzoq jimlik cho'kdi, uni faqat Grifonning ora-sira chiqaradigan “Xjkrrh!” degan xitobi va Soxta Toshbaqaning tinimsiz og'ir o'ksishi buzardi. Alisa deyarli o'rnidan turib, “Qiziqarli hikoyangiz uchun rahmat, janob,” deyay degan edi, ammo davomi bo'lishi kerak, deb o'ylamay iloji yo'q edi, shuning uchun qimirlamay o'tirdi va hech narsa demadi.

“Biz kichkinaligimizda,” deb davom etdi nihoyat Soxta Toshbaqa xotirjamroq, ammo hali ham ora-sira biroz o'ksib, “dengizdagi maktabga borardik. Muallimimiz keksa bir Toshbaqa edi⁠—biz uni Toshdil derdik⁠—”

“Agar u toshdil bo'lmasa, nega uni Toshdil derdingiz?” deb so'radi Alisa.

“Biz uni Toshdil derdik, chunki u bizga darsni toshdek qattiq qilib o'rgatardi,” dedi Soxta Toshbaqa jahl bilan: “rostdan ham juda kalta fahmsan!”

“Bunday oddiy savol berganing uchun uyalsang-chi,” deb qo'shib qo'ydi Grifon; keyin ikkalasi ham jim o'tirib, yer yorilsa, yerga kirib ketishga tayyor bo'lgan bechora Alisaga qarashdi. Nihoyat Grifon Soxta Toshbaqaga: “Davom et, qariya! Butun kunni bunga sarflama!” dedi va u shunday so'zlar bilan davom etdi:

“Ha, biz dengizdagi maktabga borardik, ishonmasang ham⁠—”

“Men ishonmayman, demadim-ku!” deb gapni bo'ldi Alisa.

“Deding,” dedi Soxta Toshbaqa.

“Tilingni tiy!” deb qo'shib qo'ydi Grifon, Alisa yana gapirishga ulgurmasdan. Soxta Toshbaqa davom etdi.

“Biz eng yaxshi ta'lim oldik⁠—aslida har kuni maktabga borardik⁠—”

“Men ham kunduzgi maktabga borganman,” dedi Alisa; “bunchalik maqtanishing shart emas.”

“Qo'shimcha darslar bilanmi?” deb so'radi Soxta Toshbaqa biroz xavotir bilan.

“Ha,” dedi Alisa, “biz fransuz tili va musiqa o'rgandik.”

“Kir yuvish-chi?” dedi Soxta Toshbaqa.

“Albatta yo'q!” dedi Alisa g'azab bilan.

“Oh! Unda seniki haqiqatan ham yaxshi maktab emas ekan,” dedi Soxta Toshbaqa katta yengillik bilan. “Bizda esa hisob varag'ining oxirida shunday yozilgan edi: ‘Fransuz tili, musiqa va kir yuvish⁠—qo'shimcha.’ ”

“Dengiz tubida yashab, senga bu unchalik kerak bo'lmagandir,” dedi Alisa.

“Uni o'rganishga pulim yetmadi,” dedi Soxta Toshbaqa xo'rsinib. “Men faqat oddiy kursni o'qidim.”

“U nima edi?” deb so'radi Alisa.

“Avvalo, albatta, So'qish va Qozish,” deb javob berdi Soxta Toshbaqa; “keyin esa Arifmetikaning turli bo'limlari⁠—Qoshish, Aynish, Ko'rimsizlashtirish va Bo'kirish.”

“Men ‘Ko'rimsizlashtirish’ haqida hech eshitmaganman,” deb aytishga jur'at qildi Alisa. “U nima?”

Grifon hayratdan ikkala panjasini ham ko'tardi. “Nima! Ko'rimsizlashtirishni hech eshitmagan!” deb xitob qildi u. “Ko'rkamlashtirish nimaligini bilasan, shekilli?”

“Ha,” dedi Alisa ikkilanib: “bu⁠—biror⁠—narsani⁠—chiroyliroq⁠—qilish degani.”

“Xo'sh, unda,” deb davom etdi Grifon, “agar ko'rimsizlashtirish nimaligini bilmasang, sen go'lsan.”

Alisa bu haqda boshqa savol berishga jur'at qilmadi, shuning uchun Soxta Toshbaqaga o'girilib: “Yana nimalarni o'rganishingiz kerak edi?” dedi.

“Xo'sh, Tirix bor edi,” deb javob berdi Soxta Toshbaqa fanlarni suzgichlari bilan sanab, “⁠—Tirix, qadimgi va hozirgi, Dengizgrafiya bilan birga: keyin Cho'zish⁠—Cho'zish muallimi keksa bir dengiz iloni edi, haftada bir marta kelardi: u bizga Cho'zish, Kerishish va Moyli Hushdan Ketishni o'rgatardi.”

“Bu qanday edi?” dedi Alisa.

“Xo'sh, buni senga o'zim ko'rsata olmayman,” dedi Soxta Toshbaqa: “men juda qotib qolganman. Grifon esa buni hech qachon o'rganmagan.”

“Vaqtim bo'lmagan,” dedi Grifon: “ammo men Klassik tillar muallimiga borganman. U keksa bir qisqichbaqa edi, ha, shunday edi.”

“Men unga hech qachon bormaganman,” dedi Soxta Toshbaqa xo'rsinib: “u Kulotin va Yig'unon tillarini o'rgatardi, shunday deyishardi.”

“O'rgatardi, o'rgatardi,” dedi Grifon, bu safar o'zi xo'rsinib; va ikkala maxluq ham yuzlarini panjalariga yashirishdi.

“Kuniga necha soat dars qilardingiz?” dedi Alisa mavzuni o'zgartirishga shoshib.

“Birinchi kuni o'n soat,” dedi Soxta Toshbaqa: “keyingisi to'qqiz, va hokazo.”

“Qanday g'alati reja!” deb xitob qildi Alisa.

“Shuning uchun ular ‘kamdars’ deyiladi,” dedi Grifon: “chunki kundan-kunga kamayib boradi.”

Bu Alisa uchun butunlay yangi fikr edi va u keyingi gapini aytishdan oldin bu haqda biroz o'yladi. “Unda o'n birinchi kun dam olish kuni bo'lgan bo'lsa kerak?”

“Albatta shunday edi,” dedi Soxta Toshbaqa.

“O'n ikkinchi kuni nima qilardingiz?” deb ishtiyoq bilan davom etdi Alisa.

“Darslar haqida shuning o'zi yetarli,” deb juda qat'iy ohangda gapni bo'ldi Grifon: “endi unga o'yinlar haqida biror narsa aytib ber.”$kitap$, 688) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 9, $kitap$X: Omar kadrili$kitap$, $kitap$Soxta Toshbaqa chuqur xo'rsindi va suzgichlaridan birining orqasini ko'zlari ustidan o'tkazdi. U Alisaga qaradi va gapirmoqchi bo'ldi, ammo bir-ikki daqiqa o'ksik ovozini bo'g'ib qo'ydi. “Xuddi tomog'ida suyak tiqilgandek,” dedi Grifon: va uni silkitib, orqasiga musht ura boshladi. Nihoyat Soxta Toshbaqaning ovozi qaytdi va yonoqlaridan yosh oqib, u yana davom etdi:⁠—

“Sen dengiz ostida unchalik ko'p yashamagan bo'lsang kerak⁠—” (“Yashamaganman,” dedi Alisa)⁠—“va balki hech qachon omar bilan tanishtirilmagansan ham⁠—” (Alisa “Bir marta tatib ko'r⁠—” deya boshladi, ammo shoshib o'zini tutib qoldi va “Yo'q, hech qachon,” dedi) “⁠—shuning uchun Omar kadrili qanchalik ajoyib narsa ekanini tasavvur ham qilolmaysan!”

“Rostdan ham qilolmayman,” dedi Alisa. “Bu qanday raqs?”

“Xo'sh,” dedi Grifon, “avval dengiz qirg'og'i bo'ylab bir qator bo'lib turasizlar⁠—”

“Ikki qator!” deb qichqirdi Soxta Toshbaqa. “Tyulenlar, toshbaqalar, losos baliqlari va hokazo; keyin barcha meduzalarni yo'ldan tozalab bo'lgach⁠—”

“Bu odatda ancha vaqt oladi,” deb gapni bo'ldi Grifon.

“⁠—ikki marta oldinga chiqasizlar⁠—”

“Har biringizning sherigingiz omar bo'lib!” deb qichqirdi Grifon.

“Albatta,” dedi Soxta Toshbaqa: “ikki marta oldinga chiqasan, sheriging bilan yuzma-yuz raqs tushasan⁠—”

“⁠—omarlarni almashtirasan va o'sha tartibda orqaga qaytasan,” deb davom etdi Grifon.

“Keyin, bilasanmi,” deb davom etdi Soxta Toshbaqa, “haligilarni otasan⁠—”

“Omarlarni!” deb baqirdi Grifon havoga sakrab.

“⁠—dengizga iloji boricha uzoqroqqa⁠—”

“Ularning ortidan suzasan!” deb chinqirdi Grifon.

“Dengizda umbaloq oshasan!” deb qichqirdi Soxta Toshbaqa telbalarcha sakrab-o'ynab.

“Omarlarni yana almashtirasan!” deb bor ovozi bilan qichqirdi Grifon.

“Yana quruqlikka qaytasan, birinchi figura shu bilan tamom,” dedi Soxta Toshbaqa birdan ovozini pasaytirib; va butun vaqt davomida telbalardek sakrab yurgan ikki maxluq yana juda g'amgin va jim o'tirib, Alisaga qarashdi.

“Bu juda chiroyli raqs bo'lsa kerak,” dedi Alisa tortinib.

“Ozgina ko'rishni xohlaysanmi?” dedi Soxta Toshbaqa.

“Juda ham,” dedi Alisa.

“Qani, birinchi figurani sinab ko'raylik!” dedi Soxta Toshbaqa Grifonga. “Omarlarsiz ham qila olamiz, bilasan-ku. Qaysi birimiz kuylaymiz?”

“Oh, sen kuyla,” dedi Grifon. “Men so'zlarini unutib qo'yganman.”

Shunday qilib, ular tantanali ravishda Alisaning atrofida aylanib raqs tusha boshladilar, ora-sira juda yaqindan o'tganlarida uning oyoq barmoqlarini bosib olishar va vaqtni sanash uchun old panjalarini silkitishardi, bu orada Soxta Toshbaqa juda sekin va g'amgin ohangda shuni kuyladi:⁠—

“ ‘Biroz tezroq yurmaysanmi?’ dedi oq baliq shilliqqurtga.
‘Orqamizda delfin bor, dumimni bosib kelyapti.

Qara, omarlar va toshbaqalar qanday ishtiyoq bilan oldinga borishyapti!
Ular shag'al ustida kutishyapti⁠—kelib raqsga qo'shilasanmi?

Qo'shilasanmi, qo'shilmaysanmi, qo'shilasanmi, raqsga qo'shilasanmi?
Qo'shilasanmi, qo'shilmaysanmi, qo'shilmaysanmi, raqsga qo'shilmaysanmi?

Bu qanchalik ajoyib bo'lishini tasavvur ham qilolmaysan,
Bizni ko'tarib, omarlar bilan birga dengizga otishganda!’
Ammo shilliqqurt ‘Juda uzoq, juda uzoq!’ deb qiya qaradi⁠—
Oq baliqqa samimiy rahmat aytdi, ammo raqsga qo'shilmasligini aytdi.

Qo'shilmasdi, qo'shila olmasdi, qo'shilmasdi, qo'shila olmasdi, raqsga qo'shilmasdi.
Qo'shilmasdi, qo'shila olmasdi, qo'shilmasdi, qo'shila olmasdi, raqsga qo'shila olmasdi.

‘Qanchalik uzoqqa borishimizning nima farqi bor?’ dedi uning tangachali do'sti.
‘Narigi tomonda boshqa qirg'oq bor, bilasan-ku.
Angliyadan qancha uzoqlashsang, Fransiyaga shuncha yaqinlashasan⁠—
Shuning uchun rangingni oqartirma, aziz shilliqqurt, kel, raqsga qo'shil.

Qo'shilasanmi, qo'shilmaysanmi, qo'shilasanmi, raqsga qo'shilasanmi?
Qo'shilasanmi, qo'shilmaysanmi, qo'shilmaysanmi, raqsga qo'shilmaysanmi?’ ”

“Rahmat, bu tomosha qilish uchun juda qiziqarli raqs,” dedi Alisa nihoyat tugaganidan juda xursand bo'lib: “oq baliq haqidagi o'sha g'alati qo'shiq ham menga juda yoqdi!”

“Oh, oq baliqlarga kelsak,” dedi Soxta Toshbaqa, “ular⁠—ularni ko'rgansan, albatta?”

“Ha,” dedi Alisa, “kechki ovqatd⁠—da tez-tez ko'rganman⁠—” u shoshib o'zini tutib qoldi.

“Kechkiovqatd qayerda ekanini bilmayman,” dedi Soxta Toshbaqa, “ammo ularni bunchalik tez-tez ko'rgan bo'lsang, ular qanday ko'rinishini albatta bilasan.”

“Shunday deb o'ylayman,” deb o'ychan holda javob berdi Alisa. “Ularning dumlari og'zida⁠—va hamma yog'i non ushoqlari bilan qoplangan.”

“Ushoqlar haqida xato qilyapsan,” dedi Soxta Toshbaqa: “ushoqlar dengizda yuvilib ketardi. Ammo ularning dumlari og'zida; buning sababi esa⁠—” shu yerda Soxta Toshbaqa esnadi va ko'zlarini yumdi.⁠—“Unga sababini va boshqalarni aytib ber,” dedi u Grifonga.

“Sababi shuki,” dedi Grifon, “ular omarlar bilan raqsga borishni istashdi. Shuning uchun dengizga otib yuborilishdi. Shuning uchun uzoq yo'l qulab tushishlariga to'g'ri keldi. Shuning uchun dumlari og'izlariga mahkam tiqilib qoldi. Shuning uchun ularni qaytib chiqara olishmadi. Hammasi shu.”

“Rahmat,” dedi Alisa, “bu juda qiziq. Men ilgari oq baliq haqida bunchalik ko'p narsa bilmasdim.”

“Xohlasang, senga bundan ham ko'prog'ini aytib bera olaman,” dedi Grifon. “Uni nega oq baliq deyishlarini bilasanmi?”

“Bu haqda hech o'ylamaganman,” dedi Alisa. “Nega?”

“U etik va tuflilarni qiladi,” deb juda jiddiy ohangda javob berdi Grifon.

Alisaning boshi butunlay qotib qoldi. “Etik va tuflilarni qiladi!” deb takrorladi u hayron ohangda.

“Xo'sh, sening tuflilaring nima bilan qilinadi?” dedi Grifon. “Ya'ni ularni nima bunchalik yaltiratadi?”

Alisa ularga qaradi va javob berishdan oldin biroz o'yladi. “Ular poyabzal moyi bilan qilinadi, menimcha.”

“Dengiz ostida etik va tuflilar,” deb davom etdi Grifon chuqur ovozda, “oq baliq bilan oqartiriladi. Endi bilding.”

“Ular nimadan tayyorlanadi?” deb so'radi Alisa katta qiziqish bilan.

“Tagcharm-baliq va ilonbaliqdan, albatta,” deb ancha sabrsizlik bilan javob berdi Grifon: “buni senga istalgan krevetka ham aytib berardi.”

“Agar men oq baliq bo'lganimda,” dedi fikrlari hali ham qo'shiq atrofida aylanayotgan Alisa, “delfinga ‘Iltimos, orqada tur: seni yonimizda istamaymiz!’ derdim.”

“Ular uni o'zlari bilan olib yurishga majbur edi,” dedi Soxta Toshbaqa: “hech bir aqlli baliq delfinsiz hech qayerga bormaydi.”

“Rostdanmi?” dedi Alisa katta hayrat bilan.

“Albatta,” dedi Soxta Toshbaqa: “axir, agar bir baliq kelib, menga safarga ketayotganini aytsa, men unga ‘Qaysi delfin bilan?’ derdim.”

“‘Qaysi maqsad bilan’ demoqchimisan?” dedi Alisa.

“Men nima desam, shuni nazarda tutaman,” deb xafa ohangda javob berdi Soxta Toshbaqa. Grifon esa qo'shib qo'ydi: “Qani, endi sening sarguzashtlaringdan biroz eshitaylik.”

“Men sizlarga sarguzashtlarimni aytib bera olaman⁠—bugun ertalabdan boshlab,” dedi Alisa biroz tortinib: “ammo kechagi kunga qaytishning foydasi yo'q, chunki o'shanda men boshqa odam edim.”

“Bularning hammasini tushuntir,” dedi Soxta Toshbaqa.

“Yo'q, yo'q! Avval sarguzashtlar,” dedi Grifon sabrsiz ohangda: “tushuntirishlar dahshatli ko'p vaqt oladi.”

Shunday qilib, Alisa ularga Oq Quyonni birinchi marta ko'rgan paytdan boshlab sarguzashtlarini aytib bera boshladi. Avvaliga u biroz hayajonlandi, chunki ikki maxluq uning ikki yonidan shunchalik yaqin kelib, ko'zlari va og'izlarini shunchalik katta ochishdiki; ammo gapirgan sari dadillandi. Uning tinglovchilari u Qurtga “Qarib qolding, Vilyam ota”ni aytgani va so'zlarning hammasi boshqacha chiqqani haqidagi qismga yetguncha butunlay jim o'tirishdi; shunda Soxta Toshbaqa uzoq nafas oldi va: “Bu juda qiziq,” dedi.

“Hammasi bo'lishi mumkin qadar qiziq,” dedi Grifon.

“Hammasi boshqacha chiqibdi!” deb o'ychan holda takrorladi Soxta Toshbaqa. “Hozir uning biror narsani aytib ko'rishini eshitishni istardim. Boshlashini ayt.” U Grifonga, go'yo uning Alisa ustidan qandaydir hokimiyati bordek qaradi.

“O'rningdan tur va ‘Bu dangasaning ovozi’ni ayt,” dedi Grifon.

“Bu maxluqlar odamga qanday buyruq berishadi va dars aytdirishadi!” deb o'yladi Alisa; “darhol maktabga borganim ma'qul.” Shunga qaramay, u o'rnidan turdi va aytishni boshladi, ammo boshi Omar kadrili bilan shunchalik to'la ediki, nima deyayotganini deyarli bilmasdi va so'zlar haqiqatan ham juda g'alati chiqdi:⁠—

“Bu Omarning ovozi; uning e'lon qilganini eshitdim:
‘Meni juda qizartirib pishiribsizlar, sochimga shakar sepishim kerak.’
O'rdak qovoqlari bilan qanday qilsa, u ham burni bilan
Kamari va tugmalarini to'g'rilaydi, oyoq uchlarini tashqariga buradi.”

Qumlar qurib qolganda, u to'rg'ayday shod bo'ladi,
Akula haqida mensimay gapiradi,
Ammo suv ko'tarilib, akulalar atrofda aylansa,
Uning ovozi tortinchoq va titroq bo'lib qoladi.

“Bu men bolaligimda aytganimdan boshqacha,” dedi Grifon.

“Xo'sh, men buni ilgari hech eshitmaganman,” dedi Soxta Toshbaqa; “ammo bu g'ayrioddiy bema'nilikka o'xshaydi.”

Alisa hech narsa demadi; u yuzini qo'llariga qo'yib o'tirib, qachondir yana biror narsa tabiiy yo'l bilan yuz berarmikan, deb o'ylardi.

“Buning tushuntirilishini istardim,” dedi Soxta Toshbaqa.

“U tushuntira olmaydi,” dedi Grifon shoshib. “Keyingi bandni ayt.”

“Ammo oyoq uchlari-chi?” deb qattiq turib oldi Soxta Toshbaqa. “Ularni burni bilan qanday qilib tashqariga bura oladi, bilasanmi?”

“Bu raqsdagi birinchi holat,” dedi Alisa; ammo bu narsalarning hammasidan boshi dahshatli qotib qolgan edi va mavzuni o'zgartirishni juda istardi.

“Keyingi bandni ayt,” deb sabrsizlik bilan takrorladi Grifon: “u ‘Bog'i yonidan o'tdim’ deb boshlanadi.”

Alisa hammasi noto'g'ri chiqishiga amin bo'lsa ham, bo'ysunmaslikka jur'at qilmadi va titroq ovozda davom etdi:⁠—

“Bog'i yonidan o'tdim va bir ko'z bilan ko'rdim,
Boyqush bilan Pantera pirogni qanday bo'lishayotganini⁠—
Pantera oldi pirog po'stini, qaylasini va go'shtini,
Boyqushga esa bu ziyofatdan ulushiga likopcha tegdi.
Pirog tugagach, Boyqushga iltifot sifatida,
Qoshiqni cho'ntagiga solishga mehribonlik bilan ruxsat berildi:
Pantera esa pichoq va sanchqini irillab oldi
Va ziyofatni tugatdi⁠—”

“Aytayotib tushuntirmasang, bu narsalarning hammasini takrorlashdan nima foyda?” deb gapni bo'ldi Soxta Toshbaqa. “Bu men eshitgan eng chalkash narsa!”

“Ha, menimcha, to'xtaganing ma'qul,” dedi Grifon: va Alisa buni juda mamnuniyat bilan qildi.

“Omar kadrilining boshqa figurasini sinab ko'raylikmi?” deb davom etdi Grifon. “Yoki Soxta Toshbaqa senga qo'shiq kuylab berishini xohlaysanmi?”

“Oh, iltimos, qo'shiq, agar Soxta Toshbaqa shunchalik mehribon bo'lsa,” deb shunchalik ishtiyoq bilan javob berdi Alisaki, Grifon ancha xafa ohangda dedi: “Hm! Did har xil! Unga ‘Toshbaqa sho'rvasi’ni kuylab berasanmi, qariya?”

Soxta Toshbaqa chuqur xo'rsindi va ora-sira o'ksikdan bo'g'ilgan ovozda shuni kuylay boshladi:⁠—

“Go'zal Sho'rva, quyuq, yam-yashil,
Issiq kosada kutib turar!
Bunday noz-ne'matga kim egilmaydi?
Kechki sho'rva, go'zal Sho'rva!
Kechki sho'rva, go'zal Sho'rva!
Go'-o'zal Sho'-o'rva!
Go'-o'zal Sho'-o'rva!
Ke⁠—chki sho'-o'-o'rva,
Go'zal, go'zal Sho'rva!

“Go'zal Sho'rva! Kimga kerak baliq,
Ov go'shti yoki boshqa taom?
Kim hamma narsasini bermaydi
Faqat ikki tiyinlik go'zal Sho'rva uchun?
Faqat ikki tiyinlik go'zal Sho'rva uchun?
Go'-o'zal Sho'-o'rva!
Go'-o'zal Sho'-o'rva!
Ke⁠—chki sho'-o'-o'rva,
Go'zal, go'-zal sho'rva!”

“Naqarotni yana!” deb qichqirdi Grifon va Soxta Toshbaqa endigina uni takrorlay boshlagan edi, uzoqdan “Sud boshlanyapti!” degan qichqiriq eshitildi.

“Qani, yur!” deb qichqirdi Grifon va Alisani qo'lidan ushlab, qo'shiqning oxirini kutmay shoshib yugurdi.

“Bu qanday sud?” deb hansirab so'radi Alisa yugurayotib; ammo Grifon faqat “Qani, yur!” deb javob berdi va yanada tezroq yugurdi, bu orada ularning ortidan esayotgan shabada olib kelayotgan o'sha g'amgin so'zlar tobora zaifroq eshitilardi:⁠—

“Ke-chki sho'-o'-o'rva,
Go'zal, go'zal Sho'rva!”$kitap$, 603) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 10, $kitap$XI: Piroglarni kim o'g'irladi?$kitap$, $kitap$Ular yetib kelganlarida, Chirva Qiroli va Chirva Qirolichasi o'z taxtlarida o'tirishardi, atroflarida katta olomon to'plangan edi⁠—har xil kichkina qushlar va hayvonlar, shuningdek, butun qarta dastasi: Valet ularning qarshisida zanjirband holda turar, uni qo'riqlash uchun ikki yonida bittadan askar bor edi; Qirolning yonida esa bir qo'lida karnay, ikkinchisida o'ralgan pergament tutgan Oq Quyon turardi. Sudning qoq o'rtasida stol bor edi, uning ustida katta likopchada piroglar turardi: ular shunchalik mazali ko'rinardiki, ularga qarashning o'ziyoq Alisaning qornini ochirib yubordi⁠—“Qani endi sudni tezroq tugatib, ziyofatni tarqatishsa!” deb o'yladi u. Ammo buning hech qanday imkoni yo'qdek edi, shuning uchun vaqt o'tkazish uchun atrofidagi hamma narsaga qaray boshladi.

Alisa ilgari hech qachon sudda bo'lmagan edi, ammo kitoblarda sudlar haqida o'qigan va u yerdagi deyarli hamma narsaning nomini bilishini ko'rib ancha mamnun bo'ldi. “Ana u sudya,” dedi u o'ziga o'zi, “katta parigidan bilinib turibdi.”

Aytgancha, sudya Qirol edi; u tojini parik ustidan kiygani uchun (buni qanday qilganini ko'rmoqchi bo'lsangiz, kitob boshidagi rasmga qarang) sira qulay ko'rinmasdi va bu, albatta, unga yarashmagan edi.

“Ana u esa hakamlar o'rindig'i,” deb o'yladi Alisa, “ana u o'n ikkita maxluq esa,” (u “maxluq” deyishga majbur edi, chunki ulardan ba'zilari hayvon, ba'zilari qush edi) “menimcha, ular prisyajniylar.” U bu oxirgi so'zni o'ziga o'zi ikki-uch marta takrorladi, undan ancha faxrlanardi: chunki o'z yoshidagi juda kam qizchalar uning ma'nosini bilishadi, deb o'ylardi va bunda haq edi. Biroq “hakamlar” desa ham bo'laverardi.

O'n ikki hakamning hammasi tosh taxtachalarga zo'r berib nimadir yozishardi. “Ular nima qilishyapti?” deb pichirladi Alisa Grifonga. “Sud boshlanmasdan ularning yozadigan hech narsasi bo'lishi mumkin emas-ku.”

“Ular o'z ismlarini yozishyapti,” deb pichirlab javob berdi Grifon, “sud oxirigacha unutib qo'yishdan qo'rqishyapti.”

“Ahmoq maxluqlar!” deb baland, g'azabli ovozda boshladi Alisa, ammo shoshib to'xtadi, chunki Oq Quyon “Sudda jimlik!” deb qichqirdi va Qirol ko'zoynagini taqib, kim gapirayotganini aniqlash uchun xavotir bilan atrofga qaradi.

Alisa, go'yo ularning yelkasi osha qarab turgandek, barcha hakamlar taxtachalariga “ahmoq maxluqlar!” deb yozayotganini ko'rib turardi va hatto ulardan biri “ahmoq” so'zini qanday yozishni bilmay, qo'shnisidan so'rashga majbur bo'lganini ham ajratib olardi. “Sud tugaguncha ularning taxtachalari qanday chalkashib ketadi!” deb o'yladi Alisa.

Hakamlardan birining g'ichirlaydigan qalami bor edi. Alisa bunga, albatta, chiday olmadi va sud zalini aylanib o'tib, uning orqasiga bordi va tez orada qalamni olib qo'yish imkoniyatini topdi. U buni shunchalik tez qildiki, bechora kichkina hakam (bu Kaltakesak Bill edi) qalamiga nima bo'lganini sira tushuna olmadi; uni hamma yoqdan qidirgach, kunning qolgan qismida bir barmog'i bilan yozishga majbur bo'ldi; bu esa unchalik foyda bermadi, chunki taxtachada hech qanday iz qoldirmasdi.

“Jarchi, ayblovni o'qi!” dedi Qirol.

Shunda Oq Quyon karnayni uch marta chaldi, keyin pergament o'ramini yoyib, quyidagilarni o'qidi:⁠—

“Chirva Qirolichasi piroglar pishirdi,
Bir yozgi kun edi:
Chirva Valeti piroglarni o'g'irladi,
Va olib qochib ketdi!”

“Hukmingizni o'ylab ko'ring,” dedi Qirol hakamlarga.

“Hali emas, hali emas!” deb shoshib gapni bo'ldi Quyon. “Undan oldin hali ko'p narsa bor!”

“Birinchi guvohni chaqiringlar,” dedi Qirol; va Oq Quyon karnayni uch marta chalib: “Birinchi guvoh!” deb chaqirdi.

Birinchi guvoh Shlyapachi edi. U bir qo'lida choy piyolasi, ikkinchisida bir bo'lak sariyog'li non bilan kirib keldi. “Kechirasiz, oliy hazratlari,” deb boshladi u, “bularni olib kirganim uchun: ammo meni chaqirishganda choyimni hali tugatmagan edim.”

“Tugatishing kerak edi,” dedi Qirol. “Qachon boshlagan eding?”

Shlyapachi uning ortidan Sonya bilan qo'ltiqlashib sudga kirib kelgan Mart Quyoniga qaradi. “O'n to'rtinchi mart edi, shekilli,” dedi u.

“O'n beshinchi,” dedi Mart Quyoni.

“O'n oltinchi,” deb qo'shib qo'ydi Sonya.

“Buni yozib qo'yinglar,” dedi Qirol hakamlarga va hakamlar ishtiyoq bilan uchala sanani ham taxtachalariga yozishdi, keyin ularni qo'shishdi va javobni shilling va pensga aylantirishdi.

“Shlyapangni yech,” dedi Qirol Shlyapachiga.

“U meniki emas,” dedi Shlyapachi.

“O'g'irlangan!” deb xitob qildi Qirol hakamlarga o'girilib, hakamlar esa darhol bu faktni qayd etib qo'yishdi.

“Men ularni sotish uchun saqlayman,” deb tushuntirish sifatida qo'shib qo'ydi Shlyapachi; “o'zimning birorta ham shlyapam yo'q. Men shlyapachiman.”

Shu yerda Qirolicha ko'zoynagini taqdi va Shlyapachiga tikilib qaray boshladi, u esa rangi oqarib, betoqat bo'ldi.

“Ko'rsatmangni ber,” dedi Qirol; “va asabiylashma, bo'lmasa seni shu yerning o'zida qatl ettiraman.”

Bu guvohni sira ruhlantirmaganga o'xshardi: u tinmay bir oyog'idan ikkinchisiga og'irlik tashlar, Qirolichaga bezovtalik bilan qarar va sarosimada sariyog'li non o'rniga choy piyolasidan katta bir bo'lak tishlab oldi.

Aynan shu payt Alisa juda g'alati bir tuyg'uni his qildi, bu nima ekanini tushunmaguncha uning boshini ancha qotirdi: u yana kattalasha boshlagan edi va avvaliga o'rnidan turib, suddan chiqib ketmoqchi bo'ldi; ammo keyin o'ylab, joy bor ekan, turgan joyida qolishga qaror qildi.

“Qani endi meni bunchalik siqmasang,” dedi uning yonida o'tirgan Sonya. “Nafas ham ololmayapman.”

“Men buni qilmay ilojim yo'q,” dedi Alisa juda yuvoshlik bilan: “men o'syapman.”

“Bu yerda o'sishga haqqing yo'q,” dedi Sonya.

“Bema'ni gapirma,” dedi Alisa dadilroq: “bilasan-ku, sen ham o'syapsan.”

“Ha, ammo men aqlga sig'adigan tezlikda o'saman,” dedi Sonya: “anavi kulgili tarzda emas.” Va u juda arazlab o'rnidan turdi va sudning narigi tomoniga o'tib ketdi.

Bu butun vaqt davomida Qirolicha Shlyapachiga tikilib qarashni hech to'xtatmagan edi va aynan Sonya sud zalining narigi tomoniga o'tayotganda, u sud xizmatchilaridan biriga: “Menga oxirgi konsertdagi qo'shiqchilar ro'yxatini olib kel!” dedi; shunda bechora Shlyapachi shunchalik titradiki, ikkala tuflisi ham oyog'idan tushib ketdi.

“Ko'rsatmangni ber,” deb jahl bilan takrorladi Qirol, “bo'lmasa asabiylashsang ham, asabiylashmasang ham, seni qatl ettiraman.”

“Men bechora odamman, oliy hazratlari,” deb titroq ovozda boshladi Shlyapachi, “⁠—va men choyimni hali boshlamagan edim⁠—bir haftacha bo'lgandir⁠—sariyog'li non ham shunchalik yupqalashib ketdiki⁠—choyning chaqnashi ham⁠—”

“Nimaning chaqnashi?” dedi Qirol.

“Bu choydan boshlandi,” deb javob berdi Shlyapachi.

“Chaqnash, albatta, Ch bilan boshlanadi!” dedi Qirol keskin ohangda. “Meni ahmoq deb o'ylaysanmi? Davom et!”

“Men bechora odamman,” deb davom etdi Shlyapachi, “va shundan keyin ko'p narsa chaqnab ketdi⁠—faqat Mart Quyoni dedi⁠—”

“Men demadim!” deb katta shoshqaloqlik bilan gapni bo'ldi Mart Quyoni.

“Deding!” dedi Shlyapachi.

“Men inkor qilaman!” dedi Mart Quyoni.

“U inkor qilyapti,” dedi Qirol: “o'sha qismni chiqarib tashlanglar.”

“Xo'sh, nima bo'lganda ham, Sonya dedi⁠—” deb davom etdi Shlyapachi u ham inkor qilarmikan, deb xavotir bilan atrofga qarab: ammo Sonya qattiq uxlab yotgani uchun hech narsani inkor qilmadi.

“Shundan keyin,” deb davom etdi Shlyapachi, “yana biroz sariyog'li non kesdim⁠—”

“Ammo Sonya nima dedi?” deb so'radi hakamlardan biri.

“Buni eslay olmayman,” dedi Shlyapachi.

“Eslashing kerak,” dedi Qirol, “bo'lmasa seni qatl ettiraman.”

Baxtsiz Shlyapachi choy piyolasi va sariyog'li nonini tushirib yubordi va bir tizzasiga cho'kdi. “Men bechora odamman, oliy hazratlari,” deb boshladi u.

“Sen juda bechora notiqsan,” dedi Qirol.

Shu yerda dengiz cho'chqachalaridan biri olqishladi va sud xizmatchilari tomonidan darhol bostirildi. (Bu ancha qiyin so'z bo'lgani uchun, buni qanday qilishganini sizga tushuntirib beraman. Ularning og'zi iplar bilan bog'lanadigan katta brezent qopi bor edi: dengiz cho'chqachasini boshi bilan shu qopga solib, keyin ustiga o'tirib olishdi.)

“Buni qanday qilishlarini ko'rganimdan xursandman,” deb o'yladi Alisa. “Gazetalarda sud oxirida ‘Olqishlashga urinishlar bo'ldi, ular sud xizmatchilari tomonidan darhol bostirildi’ degan gaplarni juda ko'p o'qiganman va hozirgacha buning nima ma'noni bildirishini hech tushunmagan edim.”

“Agar bu haqda bilganing shu bo'lsa, tushishing mumkin,” deb davom etdi Qirol.

“Bundan pastga tusha olmayman,” dedi Shlyapachi: “men shundoq ham poldaman.”

“Unda o'tirishing mumkin,” deb javob berdi Qirol.

Shu yerda ikkinchi dengiz cho'chqachasi olqishladi va bostirildi.

“Qani, dengiz cho'chqachalari tugadi!” deb o'yladi Alisa. “Endi ishlar yaxshiroq ketadi.”

“Choyimni tugatganim ma'qul edi,” dedi Shlyapachi qo'shiqchilar ro'yxatini o'qiyotgan Qirolichaga xavotirli nigoh tashlab.

“Ketishing mumkin,” dedi Qirol va Shlyapachi hatto tuflisini kiyishni ham kutmay, shoshib suddan chiqib ketdi.

“⁠—va tashqarida boshini kesib qo'yinglar,” deb qo'shib qo'ydi Qirolicha xizmatchilardan biriga: ammo xizmatchi eshikka yetguncha Shlyapachi ko'zdan g'oyib bo'lgan edi.

“Keyingi guvohni chaqiringlar!” dedi Qirol.

Keyingi guvoh Gersoginyaning oshpazi edi. U qo'lida qalampirdon ko'tarib kelardi va Alisa u sud zaliga kirmasidanoq, eshik yonidagi odamlarning birdaniga aksira boshlaganidan uning kimligini taxmin qildi.

“Ko'rsatmangni ber,” dedi Qirol.

“Bermayman,” dedi oshpaz.

Qirol xavotir bilan Oq Quyonga qaradi, u esa past ovozda: “Oliy hazratlari bu guvohni qarshi so'roq qilishlari kerak,” dedi.

“Xo'sh, kerak bo'lsa, kerak-da,” dedi Qirol g'amgin qiyofada va qo'llarini qovushtirib, ko'zlari deyarli ko'rinmay qolguncha oshpazga qovog'ini solib qarab turgach, chuqur ovozda: “Piroglar nimadan tayyorlanadi?” dedi.

“Asosan qalampirdan,” dedi oshpaz.

“Shinnidan,” dedi uning orqasidan uyquli bir ovoz.

“Ushlanglar o'sha Sonyani,” deb chinqirdi Qirolicha. “Boshini kesinglar o'sha Sonyaning! Haydanglar o'sha Sonyani suddan! Bostiringlar uni! Chimchilanglar uni! Mo'ylovlarini kesinglar!”

Bir necha daqiqa davomida butun sud Sonyani haydab chiqarish bilan ovora bo'lib, alg'ov-dalg'ov bo'ldi va hamma yana joyiga joylashguncha, oshpaz g'oyib bo'lgan edi.

“Mayli, qo'yaveringlar!” dedi Qirol katta yengillik bilan. “Keyingi guvohni chaqiringlar.” Va Qirolichaga past ovozda qo'shib qo'ydi: “Rostdan, azizim, keyingi guvohni sen qarshi so'roq qilishing kerak. Bu mening peshonamni rosa og'ritib yuboryapti!”

Alisa keyingi guvoh qanday bo'larkan, deb juda qiziqib, ro'yxatni titkilayotgan Oq Quyonni kuzatib turdi, “⁠—chunki ularda hali unchalik ko'p dalil yo'q,” dedi u o'ziga o'zi. Oq Quyon chiyillagan kichkina ovozining bor kuchi bilan “Alisa!” degan ismni o'qiganda, u qanchalik hayron bo'lganini tasavvur qiling!$kitap$, 564) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'uz', 11, $kitap$XII: Alisaning guvohligi$kitap$, $kitap$“Shu yerdaman!” deb qichqirdi Alisa; o'sha lahzaning sarosimasida so'nggi bir necha daqiqada qanchalik kattalashib ketganini butunlay unutib, shunday shoshib sakrab turdiki, etagining cheti bilan hakamlar o'rindig'ini ag'darib yubordi, barcha hakamlarni pastdagi olomonning boshiga qulatdi; ular o'sha yerda yoyilib yotib qolishdi; bu esa unga bir hafta oldin tasodifan ag'darib yuborgan oltin baliqli akvariumni juda eslatdi.

“Oh, kechirasizlar!” deb xitob qildi u katta sarosima bilan va ularni iloji boricha tezroq yig'ishtira boshladi, chunki oltin baliqlar voqeasi boshida aylanib turardi va ularni darhol yig'ib, hakamlar o'rindig'iga qaytarib qo'ymasa, o'lib qolishadi, degan noaniq fikr bor edi.

“Sud davom eta olmaydi,” dedi Qirol juda jiddiy ovozda, “barcha hakamlar o'z joylariga qaytmagunicha⁠—hammasi,” deb takrorladi u katta urg'u bilan, buni aytayotib Alisaga qattiq tikilib.

Alisa hakamlar o'rindig'iga qaradi va shoshqaloqlikda Kaltakesakni boshi bilan pastga qo'yib qo'yganini ko'rdi; bechora jonivor umuman qimirlay olmagani uchun g'amgin tarzda dumini silkitib yotardi. Alisa uni tezda chiqarib, to'g'rilab qo'ydi; “buning unchalik ahamiyati bo'lmasa ham,” dedi u o'ziga o'zi; “menimcha, sudda u boshi tepada ham, pastda ham bir xil foyda keltiradi.”

Hakamlar ag'darilish zarbasidan biroz o'zlariga kelishlari bilanoq va ularning taxtachalari va qalamlari topilib, o'zlariga qaytarib berilishi bilanoq, ular baxtsiz hodisaning tarixini yozish uchun juda tirishqoqlik bilan ishga kirishishdi; faqat Kaltakesakdan tashqari, u og'zini ochib o'tirib, sud zalining shiftiga tikilib qarashdan boshqa hech narsa qila olmaydigan darajada esankirab qolganga o'xshardi.

“Bu ish haqida nima bilasan?” dedi Qirol Alisaga.

“Hech narsa,” dedi Alisa.

“Mutlaqo hech narsami?” deb qattiq turib oldi Qirol.

“Mutlaqo hech narsa,” dedi Alisa.

“Bu juda muhim,” dedi Qirol hakamlarga o'girilib. Ular endigina buni taxtachalariga yoza boshlagan edilar, Oq Quyon gapni bo'ldi: “Oliy hazratlari, albatta, ahamiyatsiz demoqchilar,” dedi u juda hurmat bilan, ammo gapirayotib unga qovog'ini solib, imo-ishoralar qilardi.

“Ahamiyatsiz, albatta, shuni demoqchi edim,” dedi Qirol shoshib va o'ziga o'zi past ovozda davom etdi: “muhim⁠—ahamiyatsiz⁠—ahamiyatsiz⁠—muhim⁠—” go'yo qaysi so'z yaxshiroq eshitilishini sinab ko'rayotgandek.

Hakamlardan ba'zilari “muhim”, ba'zilari “ahamiyatsiz” deb yozishdi. Alisa buni ko'rib turardi, chunki u ularning taxtachalariga qaray oladigan darajada yaqin edi; “ammo buning zarracha ham ahamiyati yo'q,” deb o'yladi u o'ziga o'zi.

Aynan shu payt bir muddatdan beri daftariga zo'r berib nimadir yozayotgan Qirol “Jimlik!” deb qag'illadi va daftaridan o'qidi: “Qirq ikkinchi qoida. Bo'yi bir kilometrdan baland bo'lgan barcha shaxslar suddan chiqib ketsin.”

Hamma Alisaga qaradi.

“Mening bo'yim bir kilometr emas,” dedi Alisa.

“Shunday,” dedi Qirol.

“Deyarli uch kilometr,” deb qo'shib qo'ydi Qirolicha.

“Xo'sh, nima bo'lganda ham, men ketmayman,” dedi Alisa: “qolaversa, bu haqiqiy qoida emas: siz uni hozirgina o'ylab topdingiz.”

“Bu kitobdagi eng qadimiy qoida,” dedi Qirol.

“Unda u Birinchi raqamli bo'lishi kerak edi,” dedi Alisa.

Qirolning rangi oqarib ketdi va shoshib daftarini yopdi. “Hukmingizni o'ylab ko'ring,” dedi u hakamlarga past, titroq ovozda.

“Hali yana dalillar bor, oliy hazratlari,” dedi Oq Quyon katta shoshqaloqlik bilan sakrab turib; “bu qog'oz hozirgina topildi.”

“Unda nima bor?” dedi Qirolicha.

“Men uni hali ochmadim,” dedi Oq Quyon, “ammo bu mahbusning kimgadir⁠—kimgadir yozgan maktubiga o'xshaydi.”

“Shunday bo'lsa kerak,” dedi Qirol, “agar u hech kimga yozilmagan bo'lmasa, bu esa odatiy hol emas, bilasan-ku.”

“U kimga yo'llangan?” dedi hakamlardan biri.

“U hech kimga yo'llanmagan,” dedi Oq Quyon; “aslida tashqarisida hech narsa yozilmagan.” U gapirayotib qog'ozni ochdi va qo'shib qo'ydi: “Bu baribir maktub emas ekan: bu she'rlar.”

“Ular mahbusning qo'lyozmasidami?” deb so'radi hakamlardan yana biri.

“Yo'q, unday emas,” dedi Oq Quyon, “bu ishning eng g'alati tomoni ham shunda.” (Hakamlarning hammasi hayron ko'rinardi.)

“U boshqa birovning qo'lyozmasiga taqlid qilgan bo'lsa kerak,” dedi Qirol. (Hakamlarning hammasining yuzi yana yorishdi.)

“Oliy hazratlari ruxsat bersalar,” dedi Valet, “men uni yozmaganman va men yozganimni isbotlay olishmaydi: oxirida hech qanday imzo yo'q.”

“Agar sen uni imzolamagan bo'lsang,” dedi Qirol, “bu faqat ishni yanada yomonlashtiradi. Sen albatta biror yomonlikni nazarda tutgansan, aks holda halol odam kabi ismingni imzolagan bo'larding.”

Bunga javoban umumiy qarsak yangradi: bu Qirolning o'sha kuni aytgan birinchi haqiqatan ham aqlli gapi edi.

“Bu uning aybini isbotlaydi,” dedi Qirolicha.

“Bu hech narsani isbotlamaydi!” dedi Alisa. “Axir ular nima haqida ekanini ham bilmaysiz-ku!”

“Ularni o'qi,” dedi Qirol.

Oq Quyon ko'zoynagini taqdi. “Qayerdan boshlay, oliy hazratlari?” deb so'radi u.

“Boshidan boshla,” dedi Qirol jiddiy ohangda, “va oxiriga yetguncha davom et: keyin to'xta.”

Oq Quyon o'qigan she'rlar mana bular edi:⁠—

“Menga aytishdi, sen uning oldiga borgansan,
Va unga men haqimda gapirgansan:
U men haqimda yaxshi gaplar aytgan,
Ammo suza olmasligimni qo'shgan.

U ularga men bormaganim haqida xabar yubordi
(Biz buning rost ekanini bilamiz):
Agar u ishni yanada davom ettirsa,
Sening holing nima bo'ladi, bilmaymiz?

Men unga bitta berdim, ular unga ikkita,
Sen bizga uchta yoki undan ko'p berding;
Ularning hammasi undan senga qaytdi,
Garchi ilgari meniki bo'lsa ham, bilding.

Agar men yoki u tasodifan
Bu ishga aralashib qolsak,
U ularni ozod qilishingga senga ishonadi,
Xuddi biz qanday bo'lsak.

Mening fikrim shu ediki, sen
(Uning tutqanog'i tutmasdan oldin)
O'rtaga tushgan to'siq bo'lgansan:
U bilan, biz bilan va o'sha narsa orasida.

Unga ularni u eng ko'p yoqtirganini bildirma,
Chunki bu doimo qolishi kerak
Boshqa hammadan yashirin sir bo'lib,
Sen bilan men o'rtamizda, albatta.”

“Bu biz hozirgacha eshitgan eng muhim dalil,” dedi Qirol qo'llarini ishqalab; “shunday ekan, endi hakamlar⁠—”

“Agar ulardan birortasi buni tushuntirib bera olsa,” dedi Alisa (u so'nggi bir necha daqiqada shunchalik kattalashib ketgan ediki, Qirolning gapini bo'lishdan sira qo'rqmasdi), “men unga olti pens beraman. Menimcha, bunda zarracha ham ma'no yo'q.”

Hakamlarning hammasi taxtachalariga “Unga ko'ra, bunda zarracha ham ma'no yo'q” deb yozishdi, ammo hech biri qog'ozni tushuntirishga urinmadi.

“Agar bunda hech qanday ma'no bo'lmasa,” dedi Qirol, “bu bizni olam-olam tashvishdan qutqaradi, bilasan-ku, chunki biror ma'no topishga urinishimizga hojat qolmaydi. Shunga qaramay, bilmadim,” deb davom etdi u she'rlarni tizzasiga yoyib, ularga bir ko'zi bilan qarab; “baribir ularda qandaydir ma'no ko'rayotgandekman. ‘—Ammo suza olmasligimni qo'shgan⁠—’ sen suza olmaysan, shunday emasmi?” deb qo'shib qo'ydi u Valetga o'girilib.

Valet g'amgin holda boshini chayqadi. “Men suza oladiganga o'xshaymanmi?” dedi u. (U, albatta, unday ko'rinmasdi, chunki butunlay kartondan yasalgan edi.)

“Hozircha hammasi joyida,” dedi Qirol va she'rlarni o'ziga o'zi g'o'ldirashda davom etdi: “ ‘Biz buning rost ekanini bilamiz⁠—’ bu hakamlar, albatta⁠—‘Men unga bitta berdim, ular unga ikkita⁠—’ qara, u piroglar bilan shunday qilgan bo'lsa kerak, bilasan-ku⁠—”

“Ammo davomida ‘Ularning hammasi undan senga qaytdi’ deyilgan,” dedi Alisa.

“Mana, ular shu yerda!” dedi Qirol g'olibona, stol ustidagi piroglarni ko'rsatib. “Bundan aniqroq narsa bo'lishi mumkin emas. Keyin yana⁠—‘Uning tutqanog'i tutmasdan oldin⁠—’ seni hech tutqanoq tutmagan, shunday emasmi, azizim?” dedi u Qirolichaga.

“Hech qachon!” dedi Qirolicha g'azab bilan, gapirayotib Kaltakesakka siyohdon otib. (Baxtsiz kichkina Bill taxtachasiga bir barmog'i bilan yozishni to'xtatgan edi, chunki u hech qanday iz qoldirmasligini ko'rgan edi; ammo endi yuzidan oqib tushayotgan siyohdan, u tugaguncha foydalanib, shoshib yana yoza boshladi.)

“Unda bu so'zlar seni tutmaydi,” dedi Qirol jilmayib sud zali bo'ylab qarab. O'lik jimlik cho'kdi.

“Bu so'z o'yini!” deb qo'shib qo'ydi Qirol xafa ohangda va hamma kulib yubordi. “Hakamlar hukmlarini o'ylab ko'rishsin,” dedi Qirol o'sha kuni taxminan yigirmanchi marta.

“Yo'q, yo'q!” dedi Qirolicha. “Avval jazo⁠—hukm keyin.”

“Bema'nilik!” dedi Alisa baland ovozda. “Avval jazo berish degan gap ham bo'ladimi!”

“Tilingni tiy!” dedi Qirolicha ko'karib ketib.

“Tiymayman!” dedi Alisa.

“Uning boshini kesinglar!” deb bor ovozi bilan baqirdi Qirolicha. Hech kim qimirlamadi.

“Kimga keraksizlar?” dedi Alisa (u bu paytga kelib o'zining to'liq bo'yiga yetgan edi). “Sizlar bir dasta qartadan boshqa narsa emassizlar!”

Shunda butun dasta havoga ko'tarildi va uning ustiga uchib tushdi: Alisa yarim qo'rquv, yarim g'azab bilan kichkina chinqiriq chiqardi va ularni haydashga urindi va o'zini qirg'oqda, boshi opasining tizzasida yotgan holda ko'rdi; opasi daraxtlardan uning yuziga uchib tushgan bir nechta quruq barglarni muloyimlik bilan olib tashlayotgan edi.

“Uyg'on, azizim Alisa!” dedi opasi; “Qancha uzoq uxlading-a!”

“Oh, shunday g'alati tush ko'rdimki!” dedi Alisa va opasiga eslay olgancha, siz hozirgina o'qigan o'zining barcha g'aroyib Sarguzashtlarini aytib berdi; u tugatgach, opasi uni o'pdi va dedi: “Bu, albatta, g'alati tush ekan, azizim: ammo endi yugur, choyingga bor; kech bo'lib qolyapti.” Shunday qilib, Alisa o'rnidan turdi va yugurib ketdi, yugurayotib esa, haqli ravishda, bu qanday ajoyib tush bo'lganini o'yladi.

Ammo opasi Alisa qoldirib ketgan holatda qimirlamay o'tirdi, boshini qo'liga tirab, botayotgan quyoshni tomosha qilib, kichkina Alisa va uning barcha ajoyib Sarguzashtlari haqida o'ylab o'tirdi; oxiri u ham o'ziga xos tarzda tush ko'ra boshladi va uning tushi mana bu edi:⁠—

Avval u tushida kichkina Alisaning o'zini ko'rdi; jitdakkina qo'llar yana uning tizzasida qovushtirilgan, chaqnab turgan, ishtiyoqli ko'zlar uning ko'zlariga qarab turardi⁠—u hatto uning ovozining ohangini eshitar, doim ko'zlariga tushadigan sochlarini orqaga tashlash uchun boshini o'sha g'alati kichkina harakat bilan silkitishini ko'rardi⁠—va u tinglagan sari yoki tinglayotgandek bo'lgan sari, atrofidagi butun joy singlisining tushidagi g'alati maxluqlar bilan jonlandi.

Oq Quyon shoshib o'tib ketar ekan, uzun o'tlar uning oyoqlari ostida shitirladi⁠—qo'rqqan Sichqon yaqindagi hovuzda shalop-shalop qilib yo'l ochdi⁠—u Mart Quyoni va uning do'stlari hech tugamaydigan ovqatlarini baham ko'rayotganda choy piyolalarining jaranglashini va baxtsiz mehmonlarini qatlga yuborayotgan Qirolichaning chinqiroq ovozini eshitardi⁠—yana cho'chqa-chaqaloq Gersoginyaning tizzasida aksirar, atrofida likopchalar va idishlar taraqlab sinardi⁠—yana Grifonning chinqirig'i, Kaltakesakning tosh qalamining g'ichirlashi va bostirilgan dengiz cho'chqachalarining bo'g'ilishi havoni to'ldirib, uzoqdan kelayotgan baxtsiz Soxta Toshbaqaning o'ksiklariga qorishib ketardi.

Shunday qilib, u ko'zlarini yumib o'tirishda davom etdi va o'zini yarim-yorti Mo'jizalar mamlakatida deb ishondi, holbuki ularni yana ochishi kifoya, hamma narsa zerikarli haqiqatga aylanishini bilardi⁠—o'tlar faqat shamolda shitirlaydi, hovuz esa qamishlarning chayqalishidan jimirlaydi⁠—jaranglayotgan choy piyolalari qo'ylarning jiringlayotgan qo'ng'iroqchalariga, Qirolichaning chinqiroq qichqiriqlari esa cho'pon bolaning ovoziga aylanadi⁠—chaqaloqning aksirishi, Grifonning chinqirig'i va boshqa barcha g'alati tovushlar esa (u buni bilardi) gavjum ferma hovlisining aralash-quralash shovqiniga aylanadi⁠—uzoqdagi sigirlarning mo'rashi esa Soxta Toshbaqaning og'ir o'ksiklari o'rnini egallaydi.

Va nihoyat, u bu kichkina singlisi keyinchalik o'zi qanday qilib katta ayol bo'lishini tasavvur qildi; u yetuk yillari davomida bolaligining sodda va mehribon qalbini qanday saqlab qolishini: atrofiga boshqa kichkina bolalarni qanday to'plab, ko'plab g'aroyib ertaklar bilan, balki hatto qadimgi Mo'jizalar mamlakati tushi bilan ularning ko'zlarini qanday chaqnab, ishtiyoqli qilishini: o'z bolaligini va baxtli yoz kunlarini eslab, ularning barcha sodda qayg'ularini qanday baham ko'rishini va barcha sodda quvonchlaridan qanday zavq olishini tasavvur qildi.$kitap$, 638) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
end
$do$;
