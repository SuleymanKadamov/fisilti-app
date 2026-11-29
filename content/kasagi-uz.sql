-- Ömer Seyfettin — Kaşağı ve Diğer Hikâyeler: İngilizce, Özbekçe, Arapça, İspanyolca çeviriler
-- Tekrar çalıştırılabilir. Önce Türkçe dosyası (kasagi-ve-diger-hikayeler.sql) çalıştırılmış olmalı.
begin;
insert into public.editions (book_id, lang, title) values ('kasagi-ve-diger-hikayeler', 'uz', $kitap$Qashov va boshqa hikoyalar$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'kasagi-ve-diger-hikayeler' and lang = 'uz' and idx >= 16;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 0, $kitap$Qashov$kitap$, $kitap$Otxona hovlisida o'ynar ekanmiz, pastda, kumushrang tollar ostida ko'rinmay oqayotgan soyning g'amgin shildirashini eshitardik. Uyimiz ichki devor yonidagi katta kashtan daraxtlari ortida yo'qolib qolgandek edi. Onam Istanbulga ketgani uchun mendan bir yosh kichik ukam Hasan bilan endi Dadaruhning yonidan sira ajralmasdik. U otamning mehtari, keksa bir odam edi. Ertalab erta otxonaga yugurardik. Eng yaxshi ko'rganimiz otlar edi. Dadaruh bilan ularni sug'orishga olib borish, yalang'och yag'rinlariga minish — qanday to'ymas bir zavq edi! Hasan qo'rqardi, yolg'iz mina olmasdi. Dadaruh uni o'z oldiga o'tqazardi. Xaltalarga arpa solish, oxurlarga xashak to'ldirish, go'ngni tozalash biz uchun qiziqarli o'yindan ham yoqimliroq edi. Ayniqsa, ot qashlash... Bu eng zavqli ish edi. Dadaruh qo'liga qashovni olib ishga kirishdimi, xuddi... chiq... chiq... chiq... xuddi soatdek... joyimda turolmasdim:

— Men ham qilaman! deb turib olardim.

O'shanda Dadaruh meni To'sunning yag'riniga o'tqazar, qo'limga qashovni tutqazar,

— Qani, qil-chi! derdi.

Bu temir asbobni hayvonning ustiga ishqalardim, ammo u ohangdor chiqillashni chiqarolmasdim.

— Dumini silkityaptimi?

— Silkityapti.

— Qani, ko'ray-chi?..

Engashardim, cho'zilardim. Lekin otning sag'risidan dumi ko'rinmasdi.

Har kuni ertalab otxonaga kirishim bilan,

— Dadaruh, otni men qashlayman, derdim.

— Qilolmaysan.

— Nega?

— Hali kichkinasan-da, shuning uchun...

— Qilaman.

— Avval katta bo'l.

— Qachon?

— Bo'ying otdek bo'lganda.

— .....

Ot va otxona ishlari ichida faqat qashlashni eplay olmasdim. Bo'yim otning qorniga ham yetmasdi. Holbuki, eng maroqli, eng qiziqarli ish shu edi. Go'yo qashovning bir maromdagi chiqillashi To'sunga yoqar, quloqlarini qisar, dumini katta popukdek silkitardi. Qashlash tugay deganda u injiqlik qilar, shunda Dadaruh "Hoyt.." deb sag'risiga bir shapaloq urar, so'ng boshqa otlarni qashlashga kirishardi. Bir kuni yolg'iz qoldim. Hasan bilan Dadaruh soy bo'yiga tushib ketgan edi. Ichimda ot qashlash ishtiyoqi uyg'ondi. Qashovni qidirdim, topolmadim. Otxona burchagida Dadaruhning derazasiz kichkina xonasi bor edi. Shu yerga kirdim. Tokchalarni qidirdim. Egarlar orasiga qaradim. Yo'q, yo'q! Karavot ostida yashil taxtadan bir sandiq turardi. Uni ochdim. Quvonchimdan qichqirib yuborishimga sal qoldi. Onam bir hafta oldin Istanbuldan yuborgan sovg'alar ichidan chiqqan oq misdan yasalgan qashov yarqirab turardi. Darhol ilib oldim. To'sunning yoniga yugurdim. Qorniga ishqalamoqchi bo'ldim. Tinch turmasdi.

— Og'ritayotgan bo'lsa kerak? dedim.

Kumushdek yaltiragan bu chiroyli qashovning tishlariga qaradim. Juda o'tkir, juda uchli edi. Sal o'tmaslashtirish uchun devor toshlariga ishqalay boshladim. Tishlari buzilgach, yana sinab ko'rdim. Baribir otlarning birortasi ham tinch turmasdi. Jahlim chiqdi. G'azabimni go'yo qashovdan olmoqchi bo'ldim. O'n qadam naridagi buloqqa yugurdim. Qashovni tarnov toshiga qo'ydim. Yerdan ko'tara oladigan eng og'ir toshni topib, ustiga tez-tez ura boshladim. Istanbuldan kelgan, ehtimol Dadaruh ishlatishga ham ko'zi qiymagan bu chiroyli qashovni ezdim, parcha-parcha qildim. Keyin tarnovning ichiga tashladim.
Otam har kuni ertalab tashqariga chiqayotib, bir marta otxonaga kirar, u yoq-bu yoqqa qarardi. O'sha kuni ham otxonada yolg'iz edim. Hasan uyda xizmatkorimiz Parvin bilan qolgan edi. Otam buloqqa qarar ekan, tarnov ichidagi singan qashovni ko'rdi; Dadaruhga baqirdi:

— Bu yoqqa kel!

Nafasim to'xtab qolay derdi, bilmayman nega, juda qo'rqib ketgan edim. Dadaruh hayron bo'lib qoldi, singan qashov o'rtaga chiqqach, otam buni kim qilganini so'radi. Dadaruh:

— Bilmayman, dedi.

Otamning ko'zlari menga burildi, hali hech narsa so'ramasdanoq:

— Hasan, dedim.

— Hasanmi?

— Ha, kecha Dadaruh uxlab yotganda xonaga kirdi. Sandiqdan oldi. Keyin tarnov toshida ezdi.

— Nega Dadaruhga aytmading?

— U uxlayotgan edi.

— Chaqir-chi uni.

— .....

Devor eshigidan o'tdim. Soyali yo'ldan uyga qarab yugurdim. Hasanni chaqirdim. Bechoraning hech narsadan xabari yo'q edi. Yugurib ortimdan keldi. Otam juda qattiqqo'l edi. Bir qarashidanoq yuragimiz yorilardi. Hasanga dedi:
— Agar yolg'on gapirsang, seni uraman!
— Gapirmayman.
— Xo'p, bu qashovni nega sindirding?
Hasan Dadaruhning qo'lidagi asbobga hayron-hayron qaradi! Keyin sariq sochli boshini silkitib:
— Men sindirmadim, dedi.
— Yolg'on gapirma, deyapman.
— Men sindirmadim.
Otam yana:
— Rostini ayt, achchiqlanmayman. Yolg'on juda yomon narsa, dedi.
Hasan inkorida qattiq turib oldi. Otamning g'azabi qaynadi. Unga qarab yurdi, "Uyatsiz yolg'onchi" deb yuziga bir shapaloq tushirdi.
— Olib ket buni uyga; bundan keyin buni bu yerga sira qo'yma. Doim Parvin bilan o'tirsin! deb baqirdi.
Dadaruh yig'layotgan ukamni quchog'iga oldi. Devor eshigi tomon yurdi. Endi otxonada doim yolg'iz o'ynardim. Hasan uyda mahbus edi. Onam qaytib kelgandan keyin ham kechirilmadi. Fursat bo'ldi deguncha otam "U yolg'onchi" derdi. Hasan yegan shapalog'i esiga tushgan sari yig'lay boshlar, zo'rg'a jim bo'lardi. Bechora onajonim men tuhmat qilishim mumkinligini xayoliga ham keltirmasdi. "Ahmoq Dadaruh, otlarga bostirib qo'ymadimikan?" derdi.

Keyingi yili yozda onam yana Istanbulga ketdi. Biz yolg'iz qoldik. Hasanga otxona hamon taqiqlangan edi. Kechalari to'shakda mendan otlar nima qilayotganini, toychoqlar o'sdimi-yo'qmi, so'rardi. Bir kuni u birdan kasal bo'lib qoldi. Qasabaga ot yuborildi. Doktor keldi. "Bo'g'ma" dedi. Ferma qishloqidagi ayollar uyga yopirilib kelishdi. Allaqanday qushlarni olib kelib, so'yib, ukamning bo'yniga o'rashardi. Otam to'shak boshidan sira jilmasdi.
Dadaruh juda g'amgin edi. Parvin ho'ng-ho'ng yig'lardi.

— Nega yig'layapsan? deb so'radim.

— Ukang kasal.

— Tuzalib ketadi.

— Tuzalmaydi.

— Unda nima bo'ladi?

— Ukang o'ladi! dedi.

— O'ladimi?

Men ham yig'lay boshladim. U kasal bo'lgandan beri Parvinning yonida yotardim. O'sha kecha sira uxlay olmadim. Ko'zim ilinishi bilan Hasanning xayoli ko'z oldimga kelar, ro'paramda "Tuhmatchi! Tuhmatchi!" deb yig'lardi.
Parvinni uyg'otdim.

— Men Hasanning yoniga boraman, dedim.

— Nega?

— Otamga bir narsa aytaman.

— Nima aytasan?

— Qashovni men sindirgandim, shuni aytaman.

— Qaysi qashovni?

— O'tgan yilgisini. Esingdami, otam Hasandan xafa bo'lgandi...

Gapimni tugatolmadim. Chuqur o'ksik ichida bo'g'ilardim. Yig'lay-yig'lay Parvinga aytib berdim. Hozir otamga aytsam, Hasan ham eshitadi, balki meni kechirardi.

— Ertaga aytasan, dedi.

— Yo'q, hozir boraman.

— Hozir otang uxlayapti, ertaga ertalab aytasan. Hasan ham uxlayapti. Uni o'pasan, yig'laysan, u seni kechiradi.

— Xo'p!

— Qani endi uxla!

— .....

Tonggacha yana ko'z yumolmadim. Tong endigina otayotganda Parvinni uyg'otdim. Turdim. Ichimdagi zahar — vijdon azobini to'kib tashlashga shoshardim. Afsuski, bechora begunoh ukam o'sha kecha olamdan o'tgan edi. Ayvonda ferma imomi bilan Dadaruhning yig'layotganini ko'rdik. Ular otamning tashqariga chiqishini kutishardi.$kitap$, 372) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 1, $kitap$Pushti marvaridli kaftan$kitap$, $kitap$Katta gumbazli salqin Devon bugun yanada osuda, yanada soyali edi. Derazalardan sizib kirayotgan moviy, binafsha, kulrang bahor nurlari koshinlarning yashil teranliklarida to'planib, quyuqlashardi. Baland ipak ko'rpachalarga tiz cho'kkan charchoq vazirlar oldilaridagi gilamning rang-barang naqshlariga tikilishar, uzun oq soqolini ozg'in qo'li bilan ushlab o'tirgan keksa sadrazamning so'nik ko'zlari esa go'yo juda olis, juda qorong'i narsalarni o'ylayotgandek, mavjud bo'lmagan nuqtalarga cho'mardi.

— Jasur bir odam kerak, poshsholar... dedi. Biz uning tilla iplarga, oltinlarga, olmoslarga burkab yuborgan elchisiga podshohimizning qo'lini o'pdirmadik; faqat tizzasini o'pishga ruxsat berdik. Shubhasiz, u ham javob qaytarishga urinadi.

— Shubhasiz.

— Hech shubhasiz.

— Albatta...

Gumbaz ostidagi vazirlarning butunlay o'z fikrida ekanini anglagan sadrazam o'ylaganini yanada ochiqroq aytdi:

— Unday bo'lsa, bizdan elchi bo'lib boradigan odam juda jasur bo'lishi lozim! Shunday odamki, o'limdan qo'rqmasin. Davlatning sha'niga tegadigan harakatlarga qarshi tursin. O'lim qo'rquvidan duch keladigan haqoratlarga bo'yin egmasin...

— Ha!

— Xo'p, xo'p.

— Juda to'g'ri...

Sadrazam soqolidan tortgan qo'lini tizzasiga tiradi. Qaddini rostladi. Boshini ko'tardi. Yaltiroq patlari titrayotgan vazirlarga birma-bir qaradi:

— Qani bo'lmasa... Bir jasur odam topinglar, dedi. Kotiblardan, Enderundan, Devondan mening xayolimga bunday yuraklik odam kelmayapti. Sizlar ham o'ylab ko'ringlar-chi.

— ..... Qolib ketdim...

— .....

— .....

— .....

Taqvodor, tinchliksevar, osoyishta podshohning ulkan davlatining jimgina kichik bir miyasi bo'lgan Devon o'ylay boshladi.

Bu elchi yetti yildan keyin taqdirning "Yovuz" nomli dahshatli shapalog'i bilan har bir g'ururining, har bir jinoyatining jazosini bir lahzada ko'radigan Ismoil Safaviyga yuborilishi kerak edi! Shahzodalik yillarini otga minish, chavgon o'ynash, qurol ishlatishdan ko'ra kitob bilan o'tkazgan Boyazid Valiyning tabiati nihoyatda yumshoq edi. U faqat she'rni, hikmatni, tasavvufni sevar, urushdan, nizodan nafratlanardi. Vazirlar sevimli podshohlarining osoyishtaligini buzmaslikni eng katta burchlari deb bilishardi. Shunga qaramay chegaralarda janjal-jang tinmasdi. Bosniya, Valaxiya, Qoraman, Belgrad, Transilvaniya, Xorvatiya, Venetsiya yurishlari birin-ketin davom etar; Modon, Koron, Zonkiyo, Santamavro fath etilardi. Go'yo Istanbul fotihining azmi va dahosi — taxtga chiqishi bilanoq otasining haykalini "soyasi yerga tushyapti" deb sindirtirib, savob topmoqchi bo'lgan — zohid vorisi davrida ham so'nmas, so'nmas bir alanga, azaliy bir ruh kabi yashardi. Tinchlik istalgan sari tashvish ustiga tashvish chiqardi. Ayniqsa Sharq... Qon ichida, olov va zulm ichida to'lg'anardi. Qulagan, so'ngan Oqqo'yunlu sulolasining xarobalari ustida Shoh Ismoil daydi bir saltanat qurgan edi. O'tgan joylarida tik turgan daraxt qoldirmaydigan, otasi va bobosi Junaydning qasosini olgani uchun telbalarcha g'ururga berilgan bu quturgan Shoh aqlga sig'mas vahshiyliklar bilan o'ngu so'lga tashlanardi. O'ziga panoh izlab kelganlarni ham chaqirgan ziyofatida, go'yo taom kabi, qaynatilgan katta qozonlarga tashlab qovurdoq qiladigan, yenggan o'zbek podshohining bosh suyagidan sharob ichadigan bu berahm Shoh dunyoda haqiqatan ham misli ko'rilmagan bir zolim edi. Boyazid Devonining odobli, osoyishta, xushxulq, dindor vazirlari uning vahshiyliklarini eslashga ham toqat qilolmasdilar. Bu zolim bir kun albatta bizning chegaramizga ham tajovuz qiladi, sharqiy viloyatlarni bosib olishga urinadi. Buni hamma bilardi. O'tgan yili u Zulqadriya hokimi Aloud-davladan nikoh bilan qizini so'ragan edi. Aloud-davla qizini bermadi. Ismoil bu rad haqoratidan g'azablandi; qasos uchun podshohning yeridan o'tdi. Himoyasiz Zulqadriya yerlariga kirdi, Diyorbakr, Xarput qal'alarini oldi. Sarp bir tog'ga qochgan Aloud-davlaning o'g'li va ikki nabirasi uning qo'liga asir tushdi. Shoh Ismoil bu bechoralarni olovda qizartirib kabob qildirdi. Go'shtlarini qo'zichoqdek yedi. Bunday vahshiylik Sharqda ham yangi eshitilayotgan edi. Urushni istamagan podshoh Anqaraga Yahyo poshsho qo'mondonligida bir qo'shin yuborishdan boshqa hech narsa qilmadi. Bu shoh qanchalik zolim bo'lsa, shunchalik ayyor ham edi. Usmonli yeriga o'tgani uchun uzr so'rar, ketma-ket elchilar yuborardi. O'shanda Trabzon voliysi bo'lgan Shahzoda Yovuz otasidek sabr qilolmagan, Tabriz chegarasidan o'tib, Bayburt, Arzinjongacha hamma yoqni talagan, hatto Shohning ukasi Ibrohimni asir olgan edi. Ismoilning elchisi endi bu tajovuzdan ham shikoyat qilar, Usmonli yeriga so'nggi bosqinlari podshohning davlatiga qarshi emas, faqat Aloud-davlaga qarshi bo'lganini takrorlardi. Mana, Devonda bu ayyor, bu zolim, berahm, bir kunda paydo bo'lgan kimsaga yuboriladigan munosib elchi topilmayotgan edi; chunki o'zini Usmonli xoqoni bilan teng sanaydigan, hatto butun Sharqda jahongirlik qurgan bu daydi, qarshisida davlatni namoyon qiladigan odamga shubhasiz ko'p nomaqbulliklar qiladi; nomaqbulliklariga javob qaytarganni ehtimol qoziqqa o'tqazadi, terisini shiladi, aqlga kelmaydigan qo'pol vahshiylik bilan o'ldiradi. Sadrazamning o'ng tomonida shu paytgacha qabr toshidek qimirlamay turgan qizil patli salla joyidan qo'zg'aldi. Sekin-asta chapga burildi:

— Men bu elchilikka aynan munosib bir odamni bilaman, dedi. Otasi mening safdoshim edi, ammo u davlat xizmatini qabul qilmaydi.

— Kim?

— Muhsin Chalabiy.

Sadrazam bu odamni tanimasdi. So'radi:

— Shu yerda yashaydimi?

— Ha.

— Nima ish qiladi?

— Sal boyroq. Vaqtini kitob o'qish bilan o'tkazadi. Tanimaysiz, janob. Kattalar bilan sira ulfatchilik qilmaydi. Martaba istamaydi.

— Nega?

— Bilmadim, balki "zavoli bor" deb.

— G'alati...

— Lekin juda jasur. To'g'rilikdan ayrilmaydi. O'limdan cho'chimaydi. Ko'p marta g'azotga chiqqan. Yuzida qilich yaralari bor.

— Bizga elchi bo'lmaydimi?

— Bilmadim.

— Bir marta o'zini ko'rsak...

— Bilmadim, chaqirsangiz huzuringizga keladimi?

— Qanday qilib kelmaydi?

— Kelmaydi-da... Dunyoga minnati yo'q. Uning nazarida shoh bilan gado bir.

— Davlatini sevmaydimi?

— Sevadi, deb o'ylayman.

— Unday bo'lsa, biz ham o'zimiz uchun emas, davlatiga xizmat uchun chaqiramiz.

— Sinab ko'ring, janob.

Sadrazam o'sha oqshom kethudosini Muhsin Chalabiyning Uskudardagi uyiga yubordi. Davlat va millatga oid bir masala bo'yicha u bilan gaplashmoqchi ekanini, ertaga ikkilanmay albatta kelishini yozgan edi.

Bomdod namozidan keyin saroyining mehmonxonasida, Hind matosidan og'ir pardali kichkina, nimqorong'i xonada kotibi qoldirgan qog'ozlarni o'qiyotganida, sadrazamga Muhsin Chalabiy kelganini xabar qilishdi.

— Bu yerga olib kelinglar, dedi.

Ikki daqiqa o'tmay xonaning sadaf qadalgan yong'oq eshigidan katta mo'ylovli, baquvvat, kelishgan, quvnoq bir odam kirdi. Ingichka qora qoshlari ostida katta ko'zlari yaltirardi. Belidagi qurol kamari bo'sh edi. Barcha qullarining ta'zimiga, sajdasiga o'rgangan sadrazam bir lahza etagiga yiqilishini kutdi. O'tirgan binafsha movut qoplangan so'risining doim o'piladigan og'ir zarrin chachog'idagi popuk xuddi oltindan, ichi bo'sh kichik bir boshdek hayron osilib turardi. Sadrazam aytishga gap topolmadi. Bunday ko'kragi oldinga bo'rtgan, boshi yuqori ko'tarilgan odamni umrida birinchi marta ko'rayotgan edi. Gumbaz vazirlari ham uning huzurida ikki bukilib turishardi. Muhsin Chalabiy juda tabiiy ovoz bilan so'radi:

— Meni chaqirtiribsiz, nima demoqchisiz, janob?

— Haligi...

— Marhamat, janob.

— Marhamat o'g'lim, mana bu yerga bir o'tir-chi...

Muhsin Chalabiy tortinmay, xijolat chekmay, ezilib-bukilmay, juda tabiiy harakat bilan o'ziga ko'rsatilgan ko'rpachaga o'tirdi. Sadrazam hamon qo'lida ushlab turgan buklangan qog'ozlarga qarab, ichida: "Bu qanday odam? Telbamikan?" derdi. Holbuki... Yo'q. Bu chalabiy juda aqlli inson edi! Mardga ham, nomardga ham muhtoj bo'lmaydigan darajada boyligi bor edi. Chamlija o'rmoni ortidagi katta sut fermasini va katta dalasini yuritar, halol yashar, hech kimga bosh egmasdi. Kambag'allarga, zaiflarga, g'ariblarga qarar; dasturxonida mehmon arimasdi. Dindor edi. Ammo mutaassib emas edi. Din, millat, podshoh ishqini qalbida his qiladiganlardan edi. Davlatining buyukligini, muqaddasligini anglardi. Yagona orzusi: "Allohdan boshqa hech kimga sajda qilmaslik, qulga qul bo'lmaslik" edi... Ilmi, kamoli hammaga ma'lum edi. Ibn Kamol u haqda gapirganda: "U menga dars beradi!" derdi. Shoir edi. Lekin umrida hali birorta qasida yozmagan edi. Hatto bunday maqtovlarni o'qimasdi ham... Yoshi qirqdan oshgan edi. Oldida ochilgan martaba yo'llarining hali birortasiga burilmagan edi. Bu oltin toshli, mino gulli, jannatni eslatuvchi nurli yo'llarning oxirida doimo "iflos bir etak mehrobi" turishini bilardi. Insoniyat uning nazarida juda yuksak, juda buyuk edi. Inson yer yuzida Allohning xalifasi edi. Alloh insonga o'z axloqini bermoqchi bo'lgan edi. Inson har bir mavjudotdan ustun edi. Dumini likillatib xo'jayinining kavushini yalaydigan itga xushomad juda yarashardi; ammo insonga... Muhsin Chalabiy har xil xorlikni hazm qilib, martaba cho'qqilariga ikki bukilib tirmashadigan masxaraboz hirsparastlardan, izzat-nafssiz qullardan, sudralib yuruvchilardek yerda sudraladigan iflos asirlardan nafratlanardi. Hatto ularni ko'rmaslik uchun odamovi bo'lib qolgan edi. Faqat urush paytlarida G'ariblar bo'linmalariga qo'mondonlik qilish uchun maydonga chiqardi. Uning huzurdagi erkin, tabiiy o'tirishi sadrazamni juda hayron qoldirdi. Lekin g'azabini qo'zg'amadi:

— Tabrizga bir elchi yubormoqchimiz. Bizning nomimizdan sen borasanmi, o'g'lim?

— Menmi?

— Ha.

— Bu qanday gap?

— Izlaganimizdek odam topolmayapmiz-da...

— Men shu paytgacha davlat mansabiga kirmaganman.

— Nega kirmading?

Muhsin Chalabiy biroz to'xtadi. Yutindi. Jilmaydi:

— Chunki men bo'yin egmayman, qo'l-etak o'pmayman, dedi; holbuki zamonaning amaldorlari mansablariga doim bo'yin egib, qo'l-etak, hatto oyoq o'pib, ming xil xushomad, riyo, ta'zim bilan chiqqanlari uchun atroflariga hamisha o'zlarining bu xor o'tmishlaridagi xunuk qiliqlarni takrorlaydiganlarni to'playdilar. Erkatoylari, nadimlari, himoya qilganlari — hammasi past riyokorlar, axloqsiz laganbardorlar, nomussiz masxarabozlar, sha'nsiz xushomadgo'ylardir. Mard, to'g'ri, izzat-nafsli, erkin, vijdonining ovoziga quloq soladigan bir odamni ko'rishdimi, darhol unga adovat qilib, uni yo'q qilishga urinadilar. Gedik Ahmad poshsho nega xanjarlandi, poshshom?

— ....

Sadrazam sekin tishlarini qisdi. Ko'zlarini qisdi. Ushlab turgan qog'ozni g'ijimladi. G'azablana olmasdi. Ammo g'azablangan paytlaridagidek yonoqlariga titroq keldi. Vazir bo'lganida emas, hatto hali beylarbeyi bo'lganida ham tengdoshlaridan hech kim uning yuziga bunchalik to'g'ridan-to'g'ri gap aytolmagan edi. Yana "Telbamikan?" deb o'yladi. Telba bo'lmasa... Bu qanday surbetlik! Bu darajadagi surbetlik "olam nizomi"ga zid emasmidi? Ko'zlarini battar qisdi. Ichida: "Shuning boshini kestirsam..." dedi. Eshikbonlarga baqirish uchun og'zini ochmoqchi edi. Birdan vijdonining — qayerda ekani noma'lum bir joyidan kelgan — chuqur ovozini eshitdi: "Mana, sen ham xushomad, riyo, ta'zim yo'llari bilan ko'tarilganlar kabi erkin, to'g'ri bir gapni ko'tara olmayapsan! Sen ham qarshingda mard bir insonni emas, oyoqlaringni yalaydigan bir itni, xorligi ostida ikki bukilgan bir masxarabozni, bir razilni istaysan!" Qisilgan ko'zlarini ochdi. Kaftida g'ijimlagan qog'ozni yoniga qo'ydi. Yana Muhsin Chalabiyga qaradi. O'rtasida keng qilich yarasining izi yaltirayotgan baland peshonasi... qizil yonoqlari... yangi qirilgan oppoq, yo'g'on bo'yni... sal kattaroq, qayrilgan burni... ingichka sallasi... xuddi "Shohnoma" sahifalarida ko'rilgan qadimgi qahramonlarning suratlariga o'xshardi. Ha, bu peshonasidagi yarasi ko'rinib turgan qilich yerga yiqitolmagan tirik bir qahramon edi. Insofli sadrazam vijdonining ruhiga aks etgan ovozini g'ururining qorong'iligi bilan bo'g'madi. "Mana, biz izlagan odamning o'zi..." dedi. Bunchalik betakalluf odam davlatiga, millatiga qilinadigan haqoratga ham chiday olmaydi, o'limdan qo'rqib, ko'radigan haqoratlariga "xo'p" deya olmaydi. Sallasini sekin silkitdi:

— Seni Tabrizga elchi qilib yuboramiz.

Muhsin Chalabiy so'radi:

— Huzuringizda shuncha nishonchilar, kotiblar, xo'jalar bor. Nega ulardan tanlamaysiz?

— Sen Shoh Ismoil degan bu xabisning kimligini bilasanmi?

— Bilaman.

— Davlatingni sevasanmi?

— Sevaman.

Hakim sadrazam qaddini rostladi. Orqasiga suyandi:

— Unday bo'lsa juda soz, dedi, bu xabis "elchiga o'lim yo'q" qoidasini tan olmaydi. Biz bilan raqobat da'vosida. Jang maydonida bizga qilolmaganlarini biz yuboradigan elchiga qilmoqchi. Ehtimol qiynoq bilan qatl qiladi. Chunki Allohdan qo'rqmaydi. Holbuki elchimizga qilinadigan haqorat davlatimizga qilingan bo'ladi. Bizga shunday odam kerakki, haqoratni ko'rganda boshidan qo'rqmasin... Bu haqoratni aynan o'sha xabisga qaytarsin... Davlatingni sevsang, bu fidoyilikni qabul qilasan!

Muhsin Chalabiy sira o'ylab o'tirmadi:

— Qabul qildim, janob, ammo bir shart bilan, dedi.

— Qanday?

— Modomiki bu fidoyilik ekan, fidoyilik haq evaziga bo'lmaydi. Beg'araz bo'ladi. Davlat uchun haq evaziga qilinadigan fidoyilik, nima bo'lishidan qat'i nazar, haqiqatda shaxsiy foydadan boshqa narsa emas. Men maosh, mansab, haq-pul so'ramayman. Bu xizmatni faxriy ravishda bajaraman. Shartim shu!

— Lekin o'g'lim, bu qanday bo'ladi? Uning elchisi juda hashamatli kiyingan edi. Otlari, xizmatkorlari a'lo edi. Bizning elchimizning otlari, xizmatkorlari, libosi yanada muhtasham, yanada qimmatbaho bo'lishi kerak. Bular uchun albatta xazinadan senga bir necha ming oltin beramiz.

Muhsin Chalabiy o'girildi. Oldiga qaradi. Keyin boshini ko'tardi:

— Yo'q, dedi, xazinadan bir pul ham olmayman. Kerakli muhtasham jabduqli otlarni, bezakli xizmatkorlarni o'z pulim bilan tayyorlayman. Hatto...

— .....

Sadrazam ko'zlarini katta ochdi.

— ...Hatto egnimga Shoh Ismoil umrida ko'rmagan qimmatbaho bir narsa kiyaman.

— Nima kiyasan?

— Zardo'z To'ro'g'lining do'konidagi, diboji Hindistondan, jiyagi Venetsiyadan kelgan "Pushti marvaridli kaftan"ni sotib olaman.

— Nima... Shuncha pulni qayerdan topasan, o'g'lim?

Sadrazamning hayron bo'lishga haqqi bor edi. Bir oy oldin bitkazilgan, ustiga eng noyob pushti marvaridlar tikilgan bu kaftanning dong'ini Istanbulda eshitmagan odam qolmagan edi. Vazirlar, elchilar podshohga hadya qilish uchun To'ro'g'liga murojaat qilgan sari u narxini oshirardi. Muhsin Chalabiy bu mashhur kaftanni qanday sotib olishini tushuntirdi:

— Dalam, sut fermam, uyimni garovga qo'yaman; savdogarlardan o'n ming oltin qarz yig'aman. Ikki ming oltinni otlar va xizmatkorlarga sarflayman. Qolgan sakkiz ming oltinga esa shu kaftanni olaman.

Sadrazam bu ishni oqilona deb topmadi:

— Qaytib kelganingdan keyin bu kaftan senga kerak bo'lmaydi. U faqat dabdaba quroli. Mol-mulkingdan ajralasan. Kambag'al bo'lib qolasan.

— Yo'q. Sakkiz ming oltinga oladigan kaftanni olti oydan keyin To'ro'g'li mendan yetti ming oltinga qaytarib oladi. Yetti ming oltin bilan men dalamni garovdan qutqaraman. Qolgan qarzlarimni to'lay olmasam, mayli, otamdan yodgor qolgan sut fermam davlatga fido bo'lsin... Davlatdan doim olinavermaydi-ku... Ozgina berish ham kerak!

— ......

Muhsin Chalabiy bilan gaplashgan sari sadrazamning hayrati ortib borardi. Ko'ngli tinchidi. Mana, surbet, bir kunda paydo bo'lgan hukmdorga haddini bildirish uchun yuboriladigan aynan kerakli odam topilgan edi. Kulardi, og'ir sallasini silkitardi. Devonning nozik, qo'rqoq, hisob-kitobchi chalabiylari jonlarini ham, mollarini ham juda sevishardi. Ulardan biri elchi qilib yuborilsa, davlatining sha'nidan ko'ra oladigan in'omini o'ylab, o'ziga loyiq ko'rilgan har qanday haqoratni qabul qilardi. Sadrazam Muhsin Chalabiyni taomga ham olib qolmoqchi bo'ldi. Muvaffaq bo'lmadi, ketayotganida uni ayvongacha kuzatib qo'ydi.

......Olti oy ichida Muhsin Chalabiy katta dalasini, sut fermasini, uyini, do'konini, bog'ini, polizini garovga qo'ydi. Savdogarlardan pul yig'di. Otlarini, xizmatkorlarini tayyorladi. Bularning hammasi haqiqatan ham misli ko'rilmagan darajada muhtasham edi. Qaytishda yetti mingga qaytarish sharti bilan To'ro'g'lidan mashhur Pushti marvaridli kaftanni ham oldi. Yosh xotini va ikki kichkina bolasini qarindoshlaridan birining uyiga qoldirdi. Olti oylik nafaqalarini qo'llariga berdi. Keyin podshohning nomasini qo'yniga solib yo'lga tushdi. Manzilma-manzil ilgarilagan sari bu yangi elchining dabdabasi, hashamati, ayniqsa marvaridli kaftanining shuhrati butun Anadoludan o'tib, Shoh Ismoilning diyoriga toshib borardi. Bir kuni Muhsin Chalabiy Tabriz qal'asiga katta hashamat bilan kirib keldi. Bu kichkina poytaxtning bezakka, hashamatga, rangga, ziynatga mahliyo xalqi Istanbul elchisining kaftanini ko'rib hayratda qoldi. Shahar, saroy, barcha majlislar kaftan hikoyasiga to'ldi. Shoh Ismoil "Pushti marvarid"ni faqat ertaklarda eshitgan, hali qanday narsa ekanini ko'rmagan edi. O'zi hali ko'rmagan narsaga ega bo'lgan bu boy elchiga nisbatan nafsida chuqur adovat his qildi. Uni haqorat ostida ezishga qaror qildi. Huzuriga qabul qilishdan oldin taxtining orqasiga jallodlarini tayyorlatdi. Taxt oldidagi diboj ko'rpachalarni, ipak joynamozlarni olib qo'ydirdi. O'ng tomonida vazirlari, chap tomonida jangchilari turardi.

...Muhsin Chalabiy keng somaqi ravoqli ochiq eshikdan erkin qadamlar bilan kirdi. Yurdi. Boshi har doimgidek yuqorida, ko'kragi har doimgidek oldinda edi. Qo'ynidan chiqargan podshoh nomasini o'pdi. Boshiga qo'ydi. Keyin oltin taxt ustida — qizil, yashil, ko'k, binafsha ipak uyumlariga o'ralgan, zarrin iplar, patlar, bayroqlar bilan bog'langandek — g'alati bir yirtqich qush osoyishtaligi bilan qo'nib o'tirgan Shohga uzatdi. Oyog'i o'pilmagan Shoh g'azabdan sap-sariq bo'lib ketdi. Ko'zlarining oqi g'oyib bo'ldi. Nomani oldi. Muhsin Chalabiy taxt oldidan chekingach, atrofiga bir qaradi. O'tirishga hech narsa yo'q edi. Jilmaydi. Ichida: "Meni majburan oyoqda, hurmat holatida tutib turmoqchi shekilli..." dedi. Bir lahza o'yladi. Bu haqoratga qanday javob qaytarish kerak? Darhol egnidan Pushti marvaridli kaftanni yechdi. Taxtning oldiga, yerga to'shadi. Shoh Ismoil, vazirlari, qo'mondonlari anqayib qolishdi, hayrat bilan qarab turishardi. Keyin bu qimmatbaho kaftan ustiga chordana qurib o'tirdi. Ingichka devlar, ajdaho rasmlari naqshlangan uchli gumbazni, zarhal ravoqlarni jaranglatgan baland ovozi bilan:

— Nomasini topshirgan buyuk podshohim O'g'uz Qoraxon naslidandir! deb hayqirdi. Dunyo yaratilganidan beri uning ajdodlaridan hech kim qul bo'lmagan. Hammasi podshoh, hammasi xoqondir. Ajdodlari yaratilishdan buyon hukmdor bo'lgan podshohning elchisi hech bir begona podshoh qarshisida qo'l qovushtirib turmaydi. Chunki o'z podshohidek asil podshoh dunyoda yo'q.

Chunki...
Muhsin Chalabiy dag'al turkcha nutqini baqirgan sari forsiy bilmaydigan Shoh qizarar, sarg'ayar, ko'karar, qo'lidagi hayajondan ochib ololmagan noma qaltirardi. Taxtining orqasidagi jallodlar qilichlarini sug'urgan edilar. Muhsin Chalabiy baqirdi, hayqirdi. Muqarriblar, vazirlar, jallodlar, jangchilar hukmdorlarining sabriga, toqatiga hayron qolishardi. Hatto ulardan bir nechtasi g'o'ldiray boshladi. Muhsin Chalabiy so'zini tugatgach, ruxsat-puxsat so'ramadi, o'rnidan turdi. Eshik tomon yurdi. Shoh Ismoil qotib, toshga aylanib qolgan edi. Chaldironda sinadigan g'ururi bugun shu yolg'iz turkning olovli nigohlari ostida erib ketgan edi. Muhsin Chalabiy tashqariga chiqayotib, o'zidek hayratdan qotib qolgan nadimlarga:

— Mana buning kaftanini beringlar, dedi.

Jangchilardan biri yugurdi. Taxt oldida to'shalgan kaftanni yig'ishtirdi. Turk elchisiga yetib oldi:

— Marhamat. Kaftaningizni unutyapsiz.

Muhsin Chalabiy to'xtadi, kuldi. Chiqqan eshigi tomon o'girilib, Shoh eshitadigan baland ovoz bilan:

— Yo'q, unutmayapman. Uni sizlarga qoldiryapman. Saroyingizda buyuk podshoh elchisini o'tqazadigan joynamozingiz, ko'rpachangiz yo'q ekan... Qolaversa, turk yerga to'shagan narsasini qaytib egniga kiymaydi... Buni bilmaysizlarmi? dedi.

...Kelgan yo'llaridan kechayu kunduz chopib qaytdi. Uskudarga kirganida Muhsin Chalabiyning cho'ntagida bitta ham chaqa qolmagan edi. Bezakli xizmatkorlariga dedi:

— Bolalarim! Mingan otlaringizni, ularning yopinchiqlarini, jabduqlarini, ustingizdagi kiyimlarni, belingizdagi qimmatbaho xanjarlarni sizlarga hadya qilaman. Menga haqqingizni halol qilasizlarmi?

— Halol qilamiz.

— Halol qilamiz.

— Onamizning oq sutidek.

Javobini olgach, ularni jo'natib yubordi. Chuqur nafas oldi. Uyiga kirmay, dengiz bo'yiga yugurdi. Bir qayiqqa sakradi. Sadrazamning qasriga bordi. Nomani Shohga berganini, hech qanday haqoratga uchramaganini, Shohning ruxsatiga tushmay, bexabar turib Istanbulga qaytganini aytdi. Zotan sadrazam uning vazifasini munosib bajarishiga nihoyatda ishonar edi. Yo'llar, mahalliy beklar, qabilalar haqida ba'zi narsalarni so'radi. Chalabiy turib ketmoqchi bo'lganida:

— Men sotib olmoqchiman, o'g'lim, kaftaning shu yerdami? dedi.

— Yo'q, olib kelmadim.

— Ajamistonda sotdingmi?

— Yo'q, sotmadim.

— O'g'irlatdingmi?

— Yo'q.

— Unda nima qilding?

— Hech narsa!

Sadrazam turib oldi, qayta-qayta so'radi. Kaftan nima bo'lganini sira tushunolmadi. Muhsin Chalabiy qilgan ishi bilan maqtanadigan darajada kichik ruhli emas edi. O'sha oqshom Uskudarga qaytdi. Ertasi kuni yetti ming oltinga qaytarib olish uchun uni izlab kelgan zardo'z To'ro'g'liga ham kaftanni nima qilganini aytmadi. Qiziquvchan Istanbulda hech kim mashhur Pushti marvaridli kaftanning "qanday, qayerda, nima uchun" qoldirilganini bila olmadi. Tabriz saroyidagi sarguzasht tarixning qorong'iligiga qorishib, sir bo'lib qoldi. Ammo sobiq boy Muhsin Chalabiy bu kaftan uchun olgan qarzlarini to'lab, dalasini, sut fermasini, daromadlarini garovdan qutqara olmadi. Elchilikdan yodgor qolgan oti va qimmatbaho jabdug'ini sotib, Quzg'unchiqda kichkinagina bir bog' oldi. Uni ekib-o'rdi. Bola-chaqasining nonini chiqardi. O'lgunicha Uskudar bozorida sabzavotfurushlik qildi. Juda kambag'al, juda achchiq, juda mahrum bir hayot kechirdi. Ammo baribir na hech kimga bo'yin egdi, na butun boyligini bir lahzada yerga tashlab ko'rsatgan fidoyiligi haqida valdirab, behuda maqtov eshitdi!$kitap$, 1117) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 2, $kitap$Xun$kitap$, $kitap$Tor eshigidan boshqa yorug'lik kiradigan hech qanday joyi bo'lmagan do'konida yolg'iz o'zi kechayu kunduz uchqunlar sochib ishlaydigan Ko'ja Ali xuddi qafasga solingan o'rgatilgan sherni eslatardi. U uzun bo'yli, katta panjali, yo'g'on bilakli, keng yelkali bir pahlavon edi. O'n yildan beri bu qorong'i in ichida xom temirdan yasagan qilich tig'lari butun Anadoluda, butun Rumeliyada, chegara bo'ylarida katta shuhrat qozongan edi. Hatto Istanbulda ham yangicherilar sotib oladigan xanjarlari, pichoqlari, yatag'onlari ustida "Ali ustaning ishi" tamg'asini qidirishardi. U po'latga "qo'sh suv" berishni bilardi. Uzun qilichlar u yoqda tursin, yasagan kalta pichoqlari ham ikki buklansa-da, sinmasdi. "Qo'sh suv berish" uning hunarining faqat o'ziga xos siri edi. Yoniga shogird olmas, hech kim bilan ko'p gaplashmas, do'konidan tashqari chiqmas, tinmay ishlardi. Bo'ydoq edi. Qavm-qarindoshi yo'q edi. Shaharga begona edi. Qilichdan, temirdan, po'latdan, olovdan boshqa gap bilmas, savdolashmas, xaridorlar nima bersa olardi. Faqat urush paytlarida o'chog'ini o'chirar, do'konining eshigini qulflar, g'oyib bo'lar; urushdan keyin yana paydo bo'lardi. Shaharda u haqda ko'p hikoyalar aytilardi. Kimdir "jallod qo'lidan qochgan bir chalabiy", kimdir "sevgilisi o'lgani uchun bevaqt dunyoni tark etgan bir g'arib" derdi. Qora shohona ko'zlarining yuksak nigohidan, nozik muomalasidan, mag'rur sukunatidan, ravon so'zlaridan uning oddiy odam emasligi aniq edi... Ammo u kim edi? Qayerlik edi? Qayerdan kelgan edi? Buni biladigan odam yo'q edi. Xalq uni yaxshi ko'rardi. Shaharda shunday mashhur ustaning bo'lishi hamma uchun alohida faxr edi.

— Bizning Ali...

— Bizning katta usta...

— Dunyoda tengi yo'q...

— Zulfiqorning siri undadir!.. deyishardi.

Ko'ja Ali eng qalin, eng qattiq temirlarni makkajo'xori bargidek ingichka, qog'ozdek yumshoq qiladigan hunarini hech kimdan o'rganmagan, o'zi topgan edi. Hali o'n ikki yoshida qattiqqo'l beylarbeyi bo'lgan otasining boshi kesilib, yetim qolgan edi. Amakisi juda boy edi. Dabdabali bir vazir edi. Uni o'z yoniga oldi. O'qitmoqchi bo'ldi. Balki davlat dargohida tarbiyalab, katta mansablarga ko'tarardi. Biroq Alining tabiatida "boshqaga minnatdor bo'lib qolish" ehtimoli chuqur bir og'riq uyg'otardi. "Men hech kimga bosh egmayman", dedi. Bir kecha amakisining qasridan qochdi. Daydi bir otsiz kabi tog'lar, tepalar, soylardan oshdi. Nomini bilmagan yurtlarni kezdi. Nihoyat Erzurumda keksa bir temirchining yoniga ishga kirdi. O'ttiz yoshigacha Anadoluda u kirmagan shahar qolmadi. Hech kimga bo'yin egmadi. Minnatdor bo'lib qolmadi. Nonini toshdan chiqardi. Peshona teri bilan topdi. Ko'p ishladi. Misli yo'q ishlar yaratdi. Juda oz daromadga qanoat qildi. Qalbida "muqaddas olov"dan bir uchqun bo'lgan har bir ixtirochi kabi pul uchun emas, hunari uchun, hunarining zavqi uchun ishlardi. "Po'latga qo'sh suv berish" uning ishqi edi. Ko'ngilli bo'lib urushlarga borganida yangicherilar, sipohiylar, sekbonlar orasida "Ali usta" ishining maqtovini eshitgan sari so'z bilan ta'riflab bo'lmaydigan ma'naviy bir zavq his qilardi. O'lgunicha shunday tinmay ishlasa, yana bir necha ming g'oziyga sinmas qilichlar, qalqonlarni parchalaydigan po'lat yatag'onlar, sovutlarni kesadigan og'ir xanjarlar yasaydi. Buni o'ylagan sari jilmayar, yuragi shirin-shirin urar, ruhidan otilgan bir shiddat bilan sandon ustida millionlab uchqunlar chaqnatardi.

— Tak!

— Tak, tak!...

— Tak, tak!

Mana bugun ham bomdod namozidan beri tinmay o'n soat ishlagan edi. Yasagan egri tig'ni sandon yonidagi suv bochkasiga botirdi. O'chog'ining so'na boshlagan oloviga qaradi. Bolg'ani qo'yib yuborgan qo'li bilan terini artdi. Eshikka o'girildi. Ro'paradagi masjidda g'amgin-g'amgin shom azoni o'qilar; mo'risining tepasidagi uyada laylaklar tinimsiz taqillashardi. Asr tahorati hali bor edi. Faqat qo'llarini yuvdi. Artdi. Yenglarini tushirdi. Kamzulini yelkasiga tashladi. Tashqariga chiqdi. Eshigini mahkam tortdi. Qulflashga hojat ko'rmasdi. Uzun maydondan masjid tomon yurdi... Shahar chekkasidagi bu kamtarin ibodatxonaga doim kambag'allar kelardi. Minorasi ko'chaga qaragan kichik bir deraza edi. Muazzin shu yerdan boshini chiqarib azon aytardi.

Ko'ja Ali masjidga kirganida odatdagidan ko'proq olomonni ko'rdi. Doim uchta qandil yoqilsa, bu oqshom Ramazondagidek barcha qandillar yonib turardi. Hali namoz saflari tizilmagan edi. Eshik yoniga cho'kdi. Yonida past ovozda gaplashayotganlarning so'zlariga istar-istamas quloq soldi. Ko'niyadan ikki g'arib darvesh kelganini, xufton namozigacha "Masnaviy" o'qishlarini eshitdi.

Shom namozi o'qib bo'lingandan keyin jamoatning bir qismi chiqib ketdi.

Ko'ja Ali joyidan qimirlamadi. Zotan boshi sal og'rirdi. "Masnaviy tinglayman, yozilaman!" dedi. Katta ko'ngil xotirjamligi ichida ikki g'arib darveshning ruhni titratadigan nag'malaridan o'zini yo'qotdi. Har bir oshiq kabi uning qalbida ham cheksiz bir vajd, hayajon, jo'shqinlik iste'dodi bor edi. Eng kichik bir bahona bilan jo'sh urardi. Ma'nosini tushunmagan bu tilning ilohiy ohangi uning osoyishta qonini suv ostida yashiringan chuqur bir girdobdek qaynatdi. Butun vujudi sababsiz bir silkinish bilan titrar, bo'g'ziga yechilmas bir o'ksik tiqilgandek bo'lardi. Xufton namozini o'qib masjiddan chiqqach, to'g'ri do'koniga kira olmadi. Yurdi. Uyqusi yo'q edi. Iliq, yulduzli yoz kechasi edi. Somon yo'li sariq oltin changidan cheksiz bir bulutdek osmonning bir chetidan narigi chetiga cho'zilgan edi. Yurdi, yurdi. Shahardan sut fermalariga boradigan yo'l o'tadigan yog'och ko'prikda to'xtadi. Chetiga suyandi. Keng soyning tubiga aks etgan yulduzlar nurdan bo'lgan shag'al toshlardek yaltirar, shildirardi. Qirg'oqlardagi qorong'i sharsimon tollarda bulbullar sayrardi. Xayolga cho'mib ketdi. Soatlab qimirlamadi. Tinglagan nag'malarining ruhida qolgan ohanglarini eshitar, xuddi masjiddagidek o'zini yo'qotardi. Birdan orqasidan bir ovoz:

— Kim u?...

deb baqirdi.

— ....

Cho'mgan shirin olamidan uyg'ondi. O'girildi. Ko'prikning narigi tomonidan ikki-uchta qora soya ilgarilab kelardi. Beixtiyor javob berdi:

— Begona yo'q!

— Kimsan?

— Ali...

— Qaysi Ali?

— .....

Soyalar yaqinlashdi. Bir qadam qolganda uni kiyimidan tanishdi:

— Ko'ja Ali... Ko'ja Ali-ku, e!

— ....

— Senmisan, Ali usta?

— Menman!

— Bu vaqtda bu yerlarda nima qilib yuribsan?

— Hech...

— Qanday hech? Bolg'angni suvga tushirib yubordingmi yo!...

— !....

Bular shahar subashisining odamlari, qorovullar edi. Aylanib yurishardi. Nima javob berishini bilmay qoldi. Kechalari afyun yutadigan bu daydilar oriyatli odamlar nazarida o'g'rilardan, beboshlardan ham qo'rqinchliroq edi. O'zlaridan boshqa tashqarida yurgan birovni ushlab olishsa, kaltakdan jonini chiqarishardi. Ammo unga yomon muomala qilishmadi. Qorovulboshi:

— Ali usta, aqldan ozdingmi? dedi.

— Yo'q...

— Bunday yarim kechaga yaqin emas, hatto xuftondan keyin ko'chada, ayniqsa mana shunday shahar chekkasida hech kimning yurishiga og'amizning rozi emasligini bilmaysanmi?

— Bilaman.

— Xo'sh, bu yerlarda nima qidiryapsan?

— Hech...

— Qanday hech?..

— .....

Ko'ja Ali yana javob bermadi. Qorovullar uning halol odam ekanini bilishardi. Turtkilashmadi. Faqat:

— Qani, joyingga bor, aylanib yurma... deyishdi.

Kelgan yo'llaridan tez-tez qaytayotgan Ko'ja Ali ruhida hozirgina tinglagan ohangni takrorlardi.
Bulbullar o'tkir-o'tkir sayrar, uzoqdan sut fermalarining itlari hurardi. Ko'chada hech kimni uchratmadi. Do'konining oldiga kelganda to'xtadi. Mo'risi ustidagi laylak uxlamagan, kafanga o'ralgan bir arvohdek tik turardi. Eshigi qiya ochiq edi. Chiqayotganda mahkam yopganini esladi:

— G'alati, shamol ochgan bo'lsa kerak!...

dedi. Do'konida sandoni va bolg'asidan boshqa qimmatli narsasi yo'q edi. Ular ham o'g'irlashga arzimasdi. Hech kimga kerak emaski, o'g'ri olib ketish mashaqqatiga tushsa...

Ichkaridan eshikni tambaladi. Qorovullarning aralashuvi uning g'ashiga tekkan edi. Mana, shaharda yashash ham bir xil asirlik edi. Holbuki tog' boshida, qishloqda hunari o'tmasdi. Birdan og'ir bir charchoq his qildi. Chirog'ini yoqishga erindi. O'choqning chap tomonidagi past supaga paypaslab chiqdi. Katta ayiq po'stagidan iborat to'shakchasiga cho'zildi.

Sakrab uyg'ondi. Eshigi taqillatilayotgan edi. Uyqu karaxtligida:

— Kim u? deb baqirdi.

— Tez och.

Tong otgan edi. Eshik tirqishlaridan oppoq nur chiziqlari yaltirardi. U hech qachon bunday uxlab qolmas, quyosh chiqmasdan uyg'onardi. Turdi. Supadan sakradi. Oyoq kiyimini topmay yurdi. Shart tambani tortdi. Birdan ochilgan eshikning do'konni to'ldirgan yorug'ligi ichida katta mo'ylovli, baland sallali qorovulboshini ko'rdi. Orqasida kigiz qalpoqli, qo'sh xanjarli yosh yordamchilari ham turishardi. "Nima gap?" degandek yuzlariga qaradi. Qorovulboshi:

— Ali usta, do'konni tintuv qilamiz! dedi.

Ko'ja Ali hayron bo'lib so'radi:

— Nega?...

— Bu kecha Budoq beyning sut fermasida o'g'rilik bo'libdi.

— Xo'sh, menga nima?...

— Shuning uchun do'konni tintamiz-da.

— U o'g'rilikdan menga nima?

— O'g'rilar o'g'irlagan bir qo'zichoqni ko'prik ostida so'yibdilar. Charm hamyonlar ichidagi pullarni olib, bittasini o'sha yerda tashlab ketibdilar.

— Menga nima?...

— O'sha hamyonlardan bittasini bugun ertalab sening do'koning oldidan topdik. Keyin... Mana bu ostonaga qara. Qon dog'lari bor!

Ko'ja Ali ko'zlari qamashib, eshigining toza ostonasiga qaradi. Haqiqatan ham kaftdek qon dog'i surtilgan edi. U bu qizil dog'ga xayolchan tikilib turganida katta mo'ylovli qorovul:

— Yana bu kecha, kechqurun kech, men seni ko'prik ustida ko'rdim. U yerda nima qidirayotgan eding? dedi.

— ...

Ko'ja Ali yana beradigan javob topolmadi. Oldiga qaradi:

— Tintinglar...

deb orqaga chekindi. Qorovul va yordamchilari do'konga kirishdi. Sandon yonidan o'tayotgan yordamchilardan biri qichqirdi:

— Voy! Mana, mana...

— !..

Ko'ja Ali beixtiyor qorovul qarayotgan tomonga ko'zlarini burdi. Yangi shilingan bir teri ko'rdi. Hayron qoldi. Yordamchilar darhol terini yerdan ko'tarishdi. Yoyishdi. Hali ho'l edi. Bir og'alariga, bir aybdorning yuziga qarashardi. Qorovulboshi g'azablanib so'radi:

— O'g'irlagan pullaringni qayerga yashirding?

— Men pul o'g'irlamadim.

— Tonma, mana qo'zichoqning terisi do'koningdan chiqdi.

— Bu terini men bu yerga qo'ymadim.

— Unda kim qo'ydi?

— Bilmayman.

Ko'ja Ali zotan ko'p gap gapirolmasdi. Subashining huzuriga olib chiqilganda ham kechasi kech ko'prik ustida nima qidirganini tushuntira olmadi. Qorovullar topgan barcha dalillar uning zarariga chiqardi. Budoq beyning yangi sotgan besh yuz qo'yining puli ham fermadan o'g'irlangan edi. Ikki baquvvat o'g'ri qorovul cho'ponni mahkam bog'lab qo'ygan edi. Keyin jonini chiqargudek urib, hatto qiynash uchun bir qo'lini ham sindirgan edilar. Ertasi kuni qozi huzurida bu cho'pon o'g'rilardan birini Ko'ja Aliga o'xshatganini aytdi. Kechasi kechgacha do'koniga kelmagani, terining do'konda, pul hamyonlaridan birining eshigi oldida topilishi Ko'ja Alini ayblashga yetarli bo'ldi. Qanchalik tonmasin, o'g'rilikni boshqacha talqin qilib bo'lmasdi. Qolaversa, hukumat uchun uning qayerdan kelgani, qayerlik ekani ham noma'lum edi.

Chap qo'lini kesishga hukm qilindi.

Ko'ja Ali bu hukmni eshitib, umrida birinchi marta rangi oqardi. Lablarini tishladi. Hukmga rozi bo'lishdan boshqa chora yo'q edi... Gandiraklab o'rnidan turdi. Qoziga dadil ovoz bilan:

— Qo'limni qoldiring, boshimni kesing!

deb iltimos qildi. Bu uning umridagi birinchi iltimosi edi. Ammo keksa qozi juda adolatli edi:

— Yo'q, o'g'lim, dedi, sen odam o'ldirmading. Agar cho'ponni o'ldirganingda, o'shanda boshing ketardi. Jazo aybga yarasha bo'ladi. Sen faqat o'g'rilik qilding. Qo'ling kesiladi. Haq shuni talab qiladi. Shariat kesgan joy og'rimaydi...

— ...

Ko'ja Alining qo'li boshidan ancha qimmatli edi. Po'latga "qo'sh suv"ni shu ikki qo'li tufayli berar, shu ikki qo'li tufayli chegaralarda jang qilayotgan minglab g'oziylarga po'lat qalqonlarni sindiradigan, og'ir sovutlarni yirtadigan, temir dubulg'alarni ikkiga bo'ladigan patdek yengil qilichlar yasar, tekinga, pir ishqi uchun ishlardi.

Uni Og'a darvozasida qorovullar xonasining ostiga qamab qo'yishdi. Qasos kunini shu yerda kutar, sira ovozini chiqarmas, cho'loq qolgach, sandon boshida bolg'a urolmasligini o'ylab, ma'budi o'lgan bir mo'minning motamini his qilardi. Qo'lining xunini to'laydigan bir chaqasi ham yo'q edi... Shu paytgacha pul uchun ishlamagan edi.

...Butun shahar ahli Ko'ja Ali kabi mohir ustaning qo'li kesilishiga achindi. Shunchalik kelishgan, mard, mehnatkash, kuchli, chiroyli odamning o'lgunicha nogiron bo'lib sudralib yurishiga eng tosh yurakli vijdonlar ham chiday olmasdi.

Mana, hamma uni yaxshi ko'rardi.

Sipohiylar o'zlariga juda arzon qilich yasab beradigan bu odamni qutqarishga ahdlashdilar. Shaharning eng katta boyi Hoji Mehmedga murojaat qildilar; bu odam Qorundek mol-mulk egasi bo'la turib, nihoyatda xasis edi. Hamon shahar bozorida kichkina do'konda qassoblik qilardi. O'yladi, mulohaza qildi; noz qildi. Yuzini burishtirdi. Boshini chayqadi. Ammo sipohiylar bilan yaxshi munosabatda bo'lish kerak edi.

— Modomiki siz istayapsiz, dedi, men ham uning qo'li uchun xun to'layman. Ammo bir shart bilan...

— Qanday? deb so'rashdi.

— Borib unga aytinglar. Agar men o'lgunimcha menga tekinga xizmatkorlik, shogirdlik qilishga rozi bo'lsa...

— Xo'p, xo'p...

...Sipohiylar Og'a darvozasiga yugurishdi. Hoji qassobning taklifini Ko'ja Aliga aytishdi. U avval "qassoblikni bilmasligini" ro'kach qildi. Qabul qilishni istamasdi. Sipohiylar "Qo'ysang-chi! Qassoblik ham ishmi? Shuncha urush ko'rding. Qilich silkitding. Bog'langan qo'yni yerga yotqizib so'ya olmaysanmi?" deb turib olishdi. "Qulga qul bo'lish", foniy dunyoda "birovga minnatdor bo'lib qolish" azoblarning eng og'iri edi.

U hali juda yosh bo'lganida vazir amakisining marhamatini ham ko'tarolmagan, minnatdor bo'lib qolmaslik uchun oila o'chog'idan qochib, g'urbat yurtlariga otilgan edi. Endi ko'r taqdiri qara, uni kimga qul qilmoqchi edi?

Sipohiylar: "Hojining yoshi yetmishdan oshgan... Zotan yana qancha yashardi... U o'lgach, yana erkin qolasan, bizga qilich yasaysan. Qani, o'ylama usta, o'ylama!" deyishardi.

Hoji qassob kesilishi kerak bo'lgan qo'lning xunini qoziga sanab bergan kuni Ko'ja Alini orqasidan ergashtirdi. Do'koniga olib keldi. Bu odam juda injiq, juda fe'li yomon, juda bema'ni bir chol edi. Tinmay to'ng'illardi. Xasisligidan shu paytgacha birorta xizmatkor, birorta shogird tutolmagan edi. Ko'ja Alini qo'lga kiritishi bilanoq do'konining burchagiga bir supa o'rnatdi. Ustiga ko'rpacha qo'ydi. O'tib, o'sha yerga o'tirdi. Hamma ishni unga qildira boshladi. Ammo hamma ishni... Bomdod namozidan besh soat oldin shahardan ikki soatlik narida joylashgan sut fermasidan o'sha kuni sotiladigan qo'ylarni unga keltirtirar, unga so'ydirar, unga shiltirar, unga bo'laklatar, unga sottirardi... To shom namozigacha tinmay buyruq berardi. Bechoraga beradigani faqat bulg'ur sho'rva edi. Ba'zan o'z sarqitlarini itga bergandek oldiga tashlardi. Kechalari do'konni boshdan-oyoq yuvdirar, uxlatmasdan ertasi tong uchun qo'y olib kelish uchun fermasiga jo'natardi. O'tinini ham o'rmondan unga kestirar, suvini unga tashitar, har bir ishni, har bir yumushini unga qildirardi. Hatto uyining bog'idagi hojatxona chuqurini ham unga tozalatdi.

Ko'ja Ali quruq suvga bulg'ur sho'rva bilan bunday mashaqqatlarga yillab bardosh bera olardi. Ammo Hoji qassobning har zamonda:

— Hoy Ali!... Qo'lingning xunini men to'ladim. Bo'lmasa cho'loq qolarding!...

deb qilgan yaxshiligini takrorlashiga chiday olmasdi. Bir kun, ikki kun, uch kun tishini tishiga qo'ydi. Tinmay ishladi. Kechasi uxlamadi. Kunduzi yugurdi. Xo'jayinining qarshisida qo'l qovushtirib turdi. Yana:

— Qo'lingning xunini men to'ladim.

— ...

— Hozir cho'loq qolarding-a...

— ...

— Mening sharofatim bilan qo'ling bor.

— ...

Hoji qassob bu so'zlarni deyarli "barakalla" o'rnida tilida tumor qilib olgan edi. Har bir buyrug'i bajarilgach, oq-qora soqolli, xunuk, ozg'in yuzini burishtirib, ko'k chuqur ko'zlari bilan uni boshdan-oyoq kuzatar, "Esingda tut, sen mening asirimsan!" degandek to'lagan xunini eslatardi. Ko'ja Ali jim turar, yuragi yirtilayotganini, ko'kragiga issiq-issiq bir narsa yoyilayotganini, qisilgan jag'lari g'ichirlayotganini, chakkalari urayotganini his qilardi. Kechalari uxlay olmas, kunduzi ishlar ekan, fermaga borib-kelar ekan, so'yishxonada qo'ylarni shilar ekan, xaridorlarga go'sht kesar ekan, "Nima qilaman, nima qilaman?" deb o'ylar, hech narsaga qaror qila olmasdi. Dunyoda hech kimga bosh egmay, qanoat bilan, g'ururining baxti uchun yashamoqchi bo'lganida boshiga tushgan bu balo nima edi?

Qochishni nomusiga sig'dira olmasdi.

Unda chindan ham o'g'rilik qilgan bo'lardi.

Ammo bu odamning har zamonda bu qilganini yuziga solishiga toqat qilish... O'limdan ancha qiyin, o'limdan ancha achchiq, o'limdan ancha og'ir edi...

Hoji qassobga qul bo'lganiga roppa-rosa bir hafta bo'ldi. Kunlardan juma edi. Yana erta tongda fermaga borgan, qo'ylarni keltirgan, so'yishxonada shilgan, do'kondagi ilgaklarga osgan edi. Peshtaxtaning chap tomonidagi katta, yog'li qora toshda satrlarni charxlar, yana "Nima qilaman, nima qilaman?" deb o'ylar, lablarini tishlardi. Hali xo'jayini kelmagan edi. Satrlarni tugatgach, katta pichoqlarni charxlay boshladi. "Nima qilaman, nima qilaman?" xayoliga shunchalik cho'mgan ediki... Qassobning kelganini eshitmadi. Birdan o'sha la'natining bo'g'iq ovozi yuragini og'ziga keltirdi:

— Nima qilyapsan, e?...

O'girildi. Xo'jayin burchagida o'tirib, chubug'ini tutatardi:

— Pichoqlarni charxlayapman, dedi.

— Ey dangasa, miskin-ey!... Ertalabdan beri nima qilding?

Javob bermadi. Qovoqlari chirigan bu kichkina, bu xoin, bu ilon ko'zlarga ko'zini qirpmay qaradi, qaradi. Chol kutmagan bu achchiq nigohdan jahli chiqdi. So'radi:

— Nimaga qarayapsan?

— ...

Ko'ja Ali ovozini chiqarolmas, bir hafta ichida balki besh yillik xizmatni dam olmay bajargan bo'lsa ham, o'zini yana "dangasa, miskin" deb haqorat qilishdan uyalmagan bu yomon odamga ezuvchi nigoh bilan tikilardi. Yana yuragi yirtilayotgandek bo'lar, ko'kragiga issiq bir narsa yoyilar, jag'lari qisilar, chakkalari lo'qillardi. Bir lahzada bu titroq to'xtadi. Ko'ja Ali ko'zlarini ochdi. Bir hafta bunga qanday chidagan edi? Hayron bo'ldi. Hoji qassob chubug'ini yoniga qo'ydi. Xizmatkorining bu og'ir nigohidan qutulib qolgandek to'ng'illadi:

— Qo'lingning xunini men to'laganimni unutyapsan shekilli, dedi, men bo'lmaganimda hozir cho'loq qolarding...

Ko'ja Ali yana javob bermadi. Achchiq jilmaydi. Qizardi. Keyin birdan rangi oqardi. Tez o'girildi. Charxlagan satrlarining eng kattasini ilib oldi. Shimarilgan qo'lini baland qiyma to'nkasining ustiga qo'ydi. Ko'targan og'ir satrni shunday tushirdiki... O'sha zahoti uzilgan qo'lini ushladi. Ko'rgan narsasining dahshatidan ko'zlari kosasidan chiqqan Hoji qassobning oldiga:

— Ma, ol, xunini to'lagan narsangni! deb shart otdi. Keyin kiyimining qo'lsiz qolgan yengini mahkam tugun qildi. Do'kondan chiqib ketdi.

Uning bir vaqtlar kelgan joyi kabi endi ketgan joyini ham shaharda hech kim bila olmadi.$kitap$, 1000) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 3, $kitap$Falaqa$kitap$, $kitap$Bolalik xotiralaridan

Har kuni ertalab Bozor masjidining orqasidagi xaroba zaptiya otxonalari oldidan chumchuqlar galasidek chug'urlashib o'tardik. Maktab sal naridagi past devorli, ancha keng bir hovlining o'rtasida edi. Bir qavatli edi, atrofida ko'tarilgan katta kashtan daraxtlarining bir-biriga qorishgan quyuq soyalari butun tomini qoplardi. Biz hali hovli darvozasidan kirmasdanoq Xo'ja afandining bor-yo'qligini bir qarashda bilib olardik:

"Abdurahmon Chalabiy kelibdimi, e?"

"Kelibdi, kelibdi..."

Abdurahmon Chalabiy Xo'ja afandining keksa eshagi edi. Qora, fe'li yomon, o'jar bir hayvon... Har kuni ertalab biz kabi maktabga erta kelar, kechgacha qolar; uylarimizdan navbat bilan olib kelgan quchoq-quchoq o'tlarni yozda daraxtlar ostida, qishda chap tomondagi tahoratxona ayvoni ostida sekin-sekin yerdi. Unga suv berish, uni qashlash maktabda bir imtiyoz edi. Kim Xo'ja afandiga yoqsa, shu mukofotni qozonardi. Maktab eshigiga tor tosh zinapoyadan chiqilardi. Ichkariga kirganda ro'parada Xo'ja afandining lavhi turardi. Lavh oldida to'pning bolasidek, dahshatli, g'alati bir miltiqdek, qora tasmali og'ir falaqa osilib turardi. Hammamiz qirqta bola edik. Qizlarni bir necha oy oldin bizdan ajratib, boshqa joyga ko'chirgan edilar. Sinflarga bo'linish-po'linish yo'q edi. Alifboni, Ammani, hamma narsani bir og'izdan o'qir, raqamlarni bir og'izdan sanar, bir og'izdan ilohiy aytardik. Barcha darslarimiz ma'nolarini sira tushunmaydigan bir xil umumiy kuyning so'zlari edi.

Xo'ja afandi oq soqolli, uzun bo'yli, baqiroq bir chol edi. Yozin-qishin doim jubbasiz, tahoratga tayyorlangandek yenglari, pochalari shimarilgan holda joyida o'tirardi. Tushdan keyin Bozor masjidini supurishga ketib, qaytib kelmaydigan xalfa yoshroq edi. Muazzinlik ham qilardi. Bizga qand, qovurilgan no'xat, chirchiq, chilonjiyda, jiyda va hokazolar sotardi.

G'o'nandan kelgan kunimizdan beri shu maktabga qatnardim. Ammo dars-pars degan narsadan sira xabarim yo'q edi. Bir og'izdan o'qiy boshladikmi, nima bo'lsa ham, men ham qo'shilar, baqira boshlardim. Eng birinchi zavqim — falaqa ushlash!.. Ammo bir kuni Qozi afandi bilan sertuk shimli, yuzi kulmaydigan bir kishi keldi.

"Hokim bey! Hokim bey!" deyishdi.

Soqolsiz, qoramtir, uzun bo'yli, ters bir odam. Eshikdan kirishi bilan Xo'ja afandining ishorasi bilan hammamiz o'rnimizdan turdik. Kimnidir chaqirayotgandek qo'lini, boshini silkitib bizni o'tqazdi. Hammamizni birma-bir ko'zdan kechirdi. Bir nechtamizni o'qitmoqchi bo'ldi. Holbuki biz yakka, ohangsiz o'qiy olmasdik. Yuzini burishtirdi. Yerga qarab boshini chayqadi. Keyin ko'zlarini Xo'ja afandining tepasida osilib turgan falaqaga tikdi. Qaradi, qaradi... Umrida birinchi marta falaqa ko'rayotgandek diqqat bilan qaradi. O'girildi, salom bermay chiqib ketayotib:

"Bir oz tashqariga chiqasizmi, Xo'ja afandi?" dedi.

Xo'ja afandi titrab, divan oldida turgandek qo'llarini oldida qovushtirib yurdi. Qozi afandi bilan hokimning orqasidan bog'ga chiqdi. Tashqarida nima gaplashganlarini bilmasdik. Ammo falaqa ertasi kuni joyida yo'q edi.

"Falaqa taqiqlanibdi..." deyishardi. Go'yo hokim bey taqiqlagan emish!..

Kaltak qo'rquvi yo'qolgach, biz, qirqta bola, shunday quturdik, shunday bebosh bo'ldikki... Nima qilayotganimizni bilmas, endi Xo'jani sira tinglamas, yuziga no'xat otar, ko'rpachasiga igna qo'yar, kavushlarini yashirib, uni soatlab qidirtirar, yalintirardik. Kaltaksiz bizni o'qita olmasligini anglagan
Xo'ja afandi nihoyat bir kuni yana falaqani chiqardi. Ammo tepasiga osmadi, o'tirgan ko'rpachasining orqasiga yashirdi. Biroq endi kim ayb qilsa, avvalgidan ham battar urardi.

Yaxshi eslayman; qirqta bola, hammamiz ittifoqdosh edik. Oramizdan chaqimchi chiqmas, Xo'ja afandiga qarshi yagona vujuddek harakat qilardik. Bir kuni bog'da kelishib oldik. Ichkarida hammamiz birdan esnay boshladik. Xo'ja afandi ham esnay boshladi. Bechora chol uxlab qoldi. Shunda turdik, lavh ustidagi nos qutisini oldik, hammamiz tortdik. Butun maktab ichida aksirish boshlanib ketdi... Xo'ja afandi shovqindan uyg'onib, ishni tushundi. Nosini kim o'g'irlaganini so'radi. Bir og'izdan ohang bilan:

"Bilmaymiz, bilmaymiz!" dedik.

"Hammangizni falaqaga tortaman."

"Bilmaymiz, bilmaymiz!"

"Hech kim aytmaydimi?"

"Axir bilmaymiz-ku, bilmaymiz-ku..."

"Bilmaysizlarmi, juda soz! Najib, masjidga borib xalfani chaqir, tez."

Besh daqiqadan keyin xalfa keldi. Dahshatli bir manzara boshlandi. Tayoqni biri qo'yib, biri olardi. Navbatma-navbat falaqa ushlardik. Hammamizni navbat bilan kaltakka tortishdi. Shu kundan keyin Xo'ja afandi esnash bilan aksirishni eng katta ayb deb bilardi. Ayniqsa aksirishni... Tasodifan, o'z-o'zidan aksirganni "Men bilan masxara qilyapsizlarmi?" deb yerga yiqitar, hushidan ketgunicha urardi. Teskari kabi, mening tinmay esnagim, aksirgim kelardi. Bir necha marta shuning uchun kaltak yedim. Xo'ja afandi kaltakni tugatgach, butun kuchi bilan lavhiga urib:

"Kim aksirsa, talog'im bo'lsin, o'lgunicha uraman! deb hayqirardi.

"Talog'im bo'lsin, kim aksirsa..."

"Talog'im bo'lsin!" Bu qanday qasam edi? Uyda onamdan so'radim. Boshini chayqadi. Ko'zlarini katta ochdi:

"Juda katta qasam!" dedi.

"Bu qasamni yolg'on ichgan odamni urib ketadimi?"

"Yo'q."

"Unda nima bo'ladi?"

"Bundan ham yomoni."

"Qanday?"

"Xotini taloq tushadi."

Yaxshi tushunmadim. Ammo bu qasamning dahshatini maktabda bolalarga batafsil aytib berdim. Endi doim, uylangan erkaklar kabi, yolg'on-chin, biz ham "Talog'im bo'lsin!" deb qasam icha boshladik. "Vallohi, billohi!" unutildi. Xo'ja afandi ham har kuni ertalab lavhiga cho'kayotganda sira unutmay:
"Kim aksirsa, talog'im bo'lsin, o'ldiraman!" deb takrorlardi.

Bir kuni peshin tanaffusidan keyin ichkariga kirdik. Har doimgidek chuqur bir g'uvullash... Qarasam, Xo'ja afandi mudrab uxlayapti! Darhol o'rnimdan turdim. Bolalarga ko'rsatkich barmog'imni labimga olib borib, "Jim bo'linglar!" ishorasini berdim. Tovush tindi. Hammasi nima qilishimga qarab turardi. Ko'zim lavh ustida qopqog'i ochiq turgan, tamaki qutisidek katta nos qutisiga tushgan edi. Yurdim, oyoq uchida yaqinlashdim, qutini oldim. Ichidagi noslarni juzvim orasiga bo'shatdim. Qutini yana ochiq holda joyiga qo'ydim. Bolalar tortish uchun atrofimga to'planishdi.

"Yo'q, biz tortmaymiz", dedim. "Keyin aksiramiz. Uyg'onib qoladi."

"Unda sen nima qilasan?"

"Ko'rasizlar..."

"Nima qilasan, nima qilasan?"

"Aytmayman deyapman. Rosa kulamiz."

Shunday bir shaytonlik o'ylab topgan edimki, hali qilmasdan kulib, ichagim uzilardi. Bolalar ham menga qarab kulishardi. Kulgi shovqinidan Xo'ja afandi uyg'ondi. Darhol qutiga qaradi. Ichida nos yo'q... G'azablandi:

"Kim olgan bo'lsa aytsin, talog'im bo'lsin, o'ldiraman."

Hammamiz bir og'izdan, ohang bilan:

"Talog'imiz bo'lsin, xabarimiz yo'q!" dedik.

"Kim oldi? Aytinglar."

"Bilmaymiz, bilmaymiz!"

"Juda soz, men sizlarga ko'rsatib qo'yaman. Hozir aksirganda olgan odam ma'lum bo'ladi. Talog'im bo'lsin, uni falaqaga yotqizaman. O'lgunicha uraman."

Tasodifan aksirib qo'yamiz deb hammamizning yuragimiz yorilardi.

"Talog'im bo'lsin... Oh, bugun biringiz aksirsangiz... Talog'im bo'lsin, o'ldiraman..."

"Oh, talog'im bo'lsin, biringiz aksirsangiz..."

Xo'ja afandining g'azabi sira bosilmasdi. Men lavh ostida juzvimdan yirtib olgan ikki varaqni naycha qilib o'rab, ichiga noslarni to'ldirardim.

Kech yaqinlashdi. Xo'ja afandi yenglarini tushirdi. Paypog'ini, mahsisini kiydi. Jubbasini yelkasiga oldi. Hammamiz bir og'izdan karra jadvalini kuylagandan keyin ilohiyga boshladik. Oxiriga yaqin yonimdagi bolani turtib, o'rnimdan turdim. U ham turdi. Qo'llarimizni ko'tardik. Xo'ja afandi baqirdi:

"Nima gap?"

"Abdurahmon Chalabiyni tayyorlaylikmi?"

"Qani, xo'p, tez!"

Eshikdan chiqdik. Har kuni kechqurun Xo'ja afandi ruxsat bergan ikki bola oldinroq chiqib, eshakning nuxtasini, egarini urardi. Tosh zinapoyadan yugurib tushdik. Abdurahmon Chalabiy yeyolmagan o'tlarining ustiga cho'zilib yotardi. Tepib turg'izdik. Nuxtasini, egarini urdik. Endi ilohiy tovushlari tingan edi. Men jildimdan ichi nos to'la qog'oz naychalarni chiqardim. Sekin engashdim. Abdurahmon Chalabiy hali hech narsani tushunmasdi. Bu naychalardan birini butun kuchim bilan burniga puflab yubordim. Burniga to'pponcha otilgandek ikki oyoqlab ko'tarildi, ikkinchi naychani puflay olmadim. Nuxtasidan ushladim. Sakrata-sakrata tosh zinapoyaning oldiga olib bordim. Narigi bola yonimdan kelar, kulmaslik uchun qo'li bilan og'zini bekitardi. Xo'ja afandi jubbasini kiyib, viqor bilan sekin-asta zinadan tushib kelardi. Bolalarning hammasi turnalar qatoridek orqasidan tushishardi. Eshak ikki oyoqlab ko'tarilardi.

"Bu hayvonga nima bo'ldi?"

"Bilmadim, afandim, uxlayotgandi..."

"Yuganini noto'g'ri urgansizlar."

"Yo'q."

"Olib kelinglar-chi."

Hamma bolalar ham qarab turardi. Eshakni tosh pog'onaga yaqinlashtirdim. Aynan shu payt Abdurahmon Chalabiy tumov bo'lgan odamdek "Pishih, pishih..." deb boshini silkitdi, hamma bolalar kula boshladi.

Xo'ja afandi hayron qoldi. Nosning ta'sirini seza boshlagan Abdurahmon Chalabiy tinmay aksirardi. Men go'yo hech narsadan xabarim yo'qdek:

"Siz bilan masxara qilyapti, afandim", dedim.

"Hali shunaqami..."

Yanada surbet bo'ldim:

"Buni ham falaqaga yotqizishingiz kerak."

"U hayvon-ku, u..."

Qah-qah urib kulayotgan bolalar:

"Falaqa, falaqa..." deb baqirishardi. Men ulardan jasorat oldim. Dedim:

"Xo'ja afandi, bugun maktabda 'Kim aksirsa, talog'im bo'lsin, falaqaga yotqizaman', dedingiz. Agar Abdurahmon Chalabiyni kechirsangiz, xotiningiz taloq tushadi."

Bolalar dars kabi bir og'izdan va ohang bilan:

"Xotiningiz taloq tushadi! Xotiningiz taloq tushadi!.." deb hayqirishardi.

Xo'ja afandi bir lahza hayron qoldi. Minayotganda "Oh mening Abdurahmon Chalabiyim, oh mening Abdurahmon Chalabiyim!" deb mehr bilan silaydigan eshagiga dahshat bilan qaradi. Eshik yonidan bir bola ichkariga yugurib, falaqani, tayoqni olib chiqqan edi. Abdurahmon Chalabiyjon tartibsiz oraliqlarda aksirar, burnini yerga ishqamoqchi bo'lardi.

Falaqa, tayoq qo'ldan-qo'lga o'tib, Xo'ja afandining oldigacha yetib keldi. Bolalar kulgidan ichaklari uzilib,

"Xotiningiz taloq tushadi! Xotiningiz taloq tushadi!.." deb bir og'izdan takrorlashardi. Bolalarga mi, eshakka mi, nimaga jahli chiqqanini bilmagan Xo'ja afandi beixtiyor

"Yotqizinglar!" deb buyruq berdi.

Balki yigirmata bola Abdurahmon Chalabiyning boshiga yopirildi. Uzoq urinishdan keyin yerga yotqizdik. Orqa oyoqlarini falaqaga qistirdik. Xo'ja afandi tayoqni qo'liga oldi. Taqa qoqayotgandek "tak-tak" ura boshladi. Eshak tipirchilar, bolalar baqirar, kular, na'ra tortishardi. Dahshatli shovqin... Birdan orqadan bir bola

"Hokim bey!" deb baqirdi.

Hammamiz jim bo'ldik. Yuzimizni hovli darvozasiga burdik; qora sertuk shimli, qizil fesli, qovog'i soliq bir odam... O'ng va chap tomonida bittadan zaptiya qaqqayib turardi.

"Nima bo'lyapti, Xo'ja afandi?" deb so'radi.

Xo'ja afandi qattiq esankiradi. Oldiga qaradi. Tayoq qo'lidan tushib ketdi. Falaqani ushlab turganlar qo'yib yuborishdi. Qutulgan, cho'chigan eshak ikki oyoqlab tepa-tepa kashtan daraxtlari ostiga qochar, yana tovushi boricha hangrardi. Hokim hovliga kirdi. Sekin-asta yurdi. Maktabning oldiga yaqinlashdi. Qoshlari chimirilgan edi. G'azab bilan yana so'radi:

"Nima qilayotgan edingiz?"

"Haligi... Afandim..."

Xo'ja afandi duduqlanardi.

"Nima?"

"Taloq qasam ichgan edim."

"Bu nima degani?"

"Aksirgan uchun..."

"Qanaqa aksirgan?"

"Eshak aksirdi."

"Eshak aksirdimi?"

"! ! !"

Bolalar ham aksirar, ham kulishardi. Hokim viqoriga tekkan bu surbetlikdan g'azablandi. Tishlaydigandek tishlarini ko'rsatib:

"Yo'qolinglar u yerdan, odobsizlar!" dedi.

Biz qo'rqib, darhol jim bo'ldik. Keyin hayron, parishon, yerga qarab turgan Xo'ja afandiga o'girildi:

"Men bilan birga yuring."

Hokim oldinda, zaptiyalar bilan Xo'ja afandi orqada chiqib ketishdi.

Shundan keyin maktabda na falaqani ko'rdik, na... Xo'ja afandini!..

Endi kimning aksirganini ko'rsam, juda kichikligimda qilgan bu g'alati sho'xligimni eslayman. Jilmayaman. Yuragimda noaniq bir og'riq sizlaydi. Men sababli xo'jalikdan haydalgan, ehtimol och qolgan bu oq soqolli, kambag'al cholning bechora xayoli ro'paramda paydo bo'ladi. Vaqt o'tgan sari yengillashish o'rniga tobora og'irlashib borayotgan vijdon azobini his qilaman.

Ammo...

Ammo, xuddi shu kabi, hayotdagi har bir kulgili narsaning ostida ko'rinmas bir fojia yo'qmikan?$kitap$, 612) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 4, $kitap$Eshkakchi qul$kitap$, $kitap$O'rta yer dengizining afsonalar beshigi bo'lgan cheksiz ufqlariga qaragan kichkina tepalik jajji bir gul o'rmoniga o'xshardi. Ingichka uzun shoxli bodom daraxtlarining ola-bula soyalari sohilga tushadigan echki yo'liga tushar, bahorning shirin shamollaridan mast bo'lgan chag'alaylar telba qichqiriqlari bilan havoni jaranglatishardi. Bodom bog'ining yonida keng bir uzumzor bor edi. Oq toshlardan qurilgan past devorning narigi tomonidagi zaytunzor to vodiygacha tushib borardi. Uzumzor o'rtasidagi xaroba kulbaning eshiksiz kiraverishidan bir chol chiqdi. Sochi-soqoli oppoq edi. Bukrini to'g'rilamoqchi bo'lgandek kerishdi. Qo'l-oyoqlari titrardi. Osmondek bo'sh, osmondek osoyishta turgan dengizga qaradi, qaradi.

— Xayrli bo'lsin inshoolloh! dedi.

Devor tagidagi tosh uyumlariga cho'kdi. Boshini qo'llari orasiga oldi. Egnida yirtiq bir qop bor edi. Yalang oyoqlari tuproqdan qorilgandek ko'rinardi. Ozg'in qo'llari iflos bronza rangida edi. Yana boshini ko'tardi. Osmon bilan dengiz qo'shilgan tutunsimon chiziqqa diqqat bilan qaradi. Lekin ko'rinishda hech narsa yo'q edi.

Bu har kecha uyqusida o'zini qutqarish uchun ko'p kemalar to'liq yelkan bilan kelayotganini ko'radigan bechora, keksa bir turk eshkakchi quli edi. Asir tushganiga qirq yildan ko'proq bo'lgan edi. O'ttiz yoshida baquvvat, kelishgan, kuchli bir qahramon bo'lganida Malta qaroqchilarining qo'liga tushgan edi. Yigirma yil ularning kemalarida eshkak tortdi. Yigirma yil ikki oyog'idan ikki zanjir bilan zax kemaning tubiga bog'langan holda yashadi. Yigirma yilning yozlari, qishlari, shamollari, bo'ronlari, quyoshlari uning granit vujudini erita olmadi. Zanjirlari zanglandi, chiridi, sindi. Yigirma yil ichida bir necha marta halqalarini, mixlarini almashtirishdi. Ammo uning po'latdan ham qattiq muskulli oyoqlariga hech narsa qilmadi. Faqat tahorat ololmagani uchun g'am chekardi. Doim quyosh chiqadigan tomonni chap oldiga olib, ko'zlarini qiblaga burib, besh vaqt namozini yashirincha, ishora bilan o'qirdi. Ellik yoshga kirganida qaroqchilar uni "Endi yaxshi eshkak tortolmaydi!" deb chiqarib, bir orolda sotib yuborishgan edi. Xo'jayini dehqon edi. O'n yil quruq non bilan uning qo'lida ishladi. Allohga ko'p shukr qilardi. Chunki endi oyoqlaridan mixlanmagan edi. Tahorat ola olar, aynan qiblaga yuzlanar, unutmagan oyatlari bilan namoz o'qiy olar, duo qila olardi. Butun umidi vataniga, Edremitga yetishish edi. O'ttiz yil ichida bir lahza ham umidini uzmadi. "O'lgandan keyin tirilishimga qanday ishonsam, ellik yillik asirlikdan keyin vatanimga yetishishimga ham shunday ishonaman!" derdi. U eng shonli, eng mashhur turk dengizchilaridan edi. Hali yigirma yoshida Jabal-ut-Toriq bo'g'ozidan o'tgan, shimolga qarab haftalab, oylab qirg'oq-sohil ko'rmay suzgan, duch kelgan chekka orollardan jizya olgan, katta-kichik flotlarni yengil kemasi bilan yolg'iz o'zi tor-mor qilgan edi. O'sha paytlarda Turk elida dong'i doston edi. Hatto podshoh ham uni saroyga chaqirtirib, sarguzashtlarini tinglagan edi. Chunki u Hizr alayhissalom borgan diyorlarni kezgan edi. Shunday dengizlarga borgan ediki, ustida tog'lardan, orollardan katta muz parchalari suzib yurardi. U yerlar butunlay boshqa bir olam edi. Olti oy kunduz, olti oy kecha bo'lardi! Xotinini ham aynan shu, yili bitta katta kun va bitta katta kechadan iborat boshqa olamdan olgan edi. Kemasi oltin, kumush, marvarid, olmos, asirlar bilan to'la vatanga qaytayotganida, qirg'oqsiz dengiz o'rtasida uylangan, o'g'li Turg'ut Chanaqqal'adan o'tayotganlarida tug'ilgan edi. Hozir qirq besh yoshda bo'lishi kerak edi. Tirikmikan? Xayolini unutgan, qorlardan ham oppoq xotini hali ham tirikmikan? Qirq yildan beri faqat taxt shahri Istanbulning minoralar ufqi xayolidan sira o'chmagan edi. "Bir kemam bo'lsa, ko'zimni yumib Kabatash oldiga langar tashlayman", deb o'ylardi. Oltmish yoshdan oshgach, xo'jayini uni go'yo ozod qildi. Bu ozod qilish emas; ko'chaga, ochlikka, parishonlikka tashlash edi. Keksa asir shu tashlandiq uzumzor ichidagi xaroba kulbani topdi. Ichiga kirdi. Hech kim hech narsa demadi. Ba'zan qasabaga tushib, qariligiga achinganlar bergan non burdalarini yig'ib qaytardi. Yana o'n yil o'tdi. Endi sira kuchi qolmagan edi. Ustiga-ustak uzumzor egasi ham endi uni istamasdi. Qayerga borardi?

Lekin mana, qadimdan ko'radigan tushlarini yana ko'ra boshlagan edi. Qirq yillik bir tush... Turklarning, turk kemalarining kelishi...

Ko'zlarini suyagi chiqqan qo'llari bilan yaxshilab ishqaladi. Dengiz osmon bilan qo'shilgan joyga yana qaradi. Ha, ular albatta kelishadi. Bunga shunchalik ishonar ediki...

— Qirq yil ko'rilgan tush yolg'on bo'lishi mumkin emas!

derdi. Kulba devorining tagiga cho'zildi. Sekin-asta ko'zlarini yumdi. Bahor umid to'foni kabi har tomonni yarqiratardi. Chag'alaylarning:

— Kelishyapti, kelishyapti, seni qutqargani kelishyapti!

degandek eshitgan shirin ovozlarini tinglay-tinglay uyquga ketdi. Devor toshlari orasidan chiqqan kaltakesaklar ustida yurishar, qop kiyimi ichiga kirib ketishar, quyuq oq soqoli ustida o'ynashardi. Keksa asir tushida og'ir bir turk flotining limanga kirganini ko'rardi. Qasabaga boradigan yo'lga bir necha bo'linma askar tushirishgan edi. Qizil bayroqni uzoqdan tanidi. Yatag'onlar, qalqonlar quyosh aksida yaltirardi.

— Bizniklar! Bizniklar!

deb baqirib uyg'ondi. Qaddini rostladi. Ustidagi kaltakesaklar qochib ketishdi. Limanga qaradi. Haqiqatan ham qal'aning ro'parasiga bir flot kelgan edi. Kemalar, yelkanlar, eshkaklarning shakliga diqqat qildi. Rangi oqardi. Ko'zlarini katta ochdi. Yuragi tez ura boshladi. Qo'llarini ko'kragiga qo'ydi. Bular turk kemalari edi. Sohilga yaqinlashishardi. Ko'zlariga ishonolmadi. "Tushim davom etyaptimikan?" degan shubhaga tushdi. Lekin uyg'oq holda tush ko'riladimi? Ishonch hosil qilish uchun qo'lini tishladi. Yerdan uchli bir tosh parchasini oldi. Peshonasiga urdi. Ha, mana, sezyapti. Uyg'oq edi. Ko'rgani tush emas edi. U uxlayotganida flot burun ortidan to'satdan paydo bo'lgan bo'lsa kerak. Quvonchdan, hayratdan tizzalarining madori ketdi. Darhol cho'kdi. Qirg'oqqa tushgan bo'linmalar qo'llarida qizil bayroq bilan qal'a atrofiga qarab ilgarilashardi. Qirq yillik kutishning so'nggi azmi bilan harakatga keldi. Birdan suyaklari qirsilladi. Bodom daraxtlarining gulli soyalari bilan qoplangan yo'ldan yurdi. Sohil tomon yugurdi. Yugurdi. Yugurdi. Qirg'oqqa tushgan askarlar oq soqolli bir cholning o'zlariga qarab yugurib kelayotganini ko'rib:

— To'xta!

deb baqirishdi. Chol to'xtamadi, baqirdi:

— Men turkman, o'g'illarim, men turkman.

— ...

Askarlar uning yaqinlashishini kutishdi. Chol turklarning yoniga yetgach, oldiga kelgan birinchi odamni ushlab o'pa boshladi. Ko'zlaridan yosh oqardi. Uning holiga qaraganlarning hammasi ta'sirlandi. Hayajoni biroz bosilgach, undan so'rashdi:

— Necha yildan beri asirsan?

— Qirq!

— Qayerliksan?

— Edremitlik.

— Isming nima?

— Qora Memish.

— Kapitanmiding?

— Ha...

Cholning atrofidagi askarlar bir-biriga aralashib ketdi. Bir qiy-chuv ko'tarildi. "Beyga xabar beringlar!... Beyga xabar beringlar!" deb baqirishardi. Cholni qo'ltig'idan olishdi. Qushdek dengiz bo'yiga uchirib olib borishdi. Bir qayiqqa o'tqazishdi. Katta bir kemaga chiqarishdi. Askarlar ichida uning afsonalarini bilmaydigan, shuhratini eshitmagan odam yo'q edi. Bir oz palubada turdi. Quvonchdan, qirq yildan beri sog'ingan millatdoshlarini ko'rishdan hayron, garang bo'lib qolgan edi. Oyog'iga bir shalvar kiydirishdi. Yelkasiga bir kaftan tashlashdi. Boshiga bir salla qo'yishdi.

— Qani, Beyning yoniga!

deyishdi. Uni kemaga olib kelgan askarlar bilan birga katta kemaning orqa tomoniga qarab yurdi. Qora katta mo'ylovli, zarrin kiyimi ustidan temir, po'lat sovut kiygan bir baquvvat odamning qarshisida to'xtadi.

— Sen kapitan Qora Memishmisan?

— Ha! dedi.

— Hizr alayhissalom o'tgan joylardan o'tgan senmisan?

— Menman.

— Rost gapiryapsanmi?

— Nimaga yolg'on gapiray?

— Qani, o'ng qo'lingni och-chi!

Chol kaftan ostidan qo'lini chiqardi. Yengini shimardi. Beyga uzatdi. Bilagida xoch shaklidagi chuqur yara izi bor edi. Bu yarani kechasi olti oy davom etadigan oroldan xotinini olib qochayotganida olgan edi. Bey uning qo'llariga yopishdi. O'pa boshladi.

— Men sening o'g'lingman! dedi.

— Turg'utmisan?

— Ha.

— ...

Keksa asir quvonchidan hushidan ketgan edi. O'ziga kelgach, o'g'li unga:

— Men qirg'oqqa jangga chiqyapman. Sen kemada dam ol, dedi.

Eski qahramon qabul qilmadi:

— Yo'q. Men ham birga jangga chiqaman.

— Juda qarisiz, ota.

— Ammo yuragim kuchli.

— Dam oling! Bizni tomosha qiling!

— Qirq yildan beri jangni sog'indim.

O'g'li:

— Yarador bo'lasiz! Vatanni sog'inib ketasiz!

deb uni kemada qoldirmoqchi bo'ldi. Qora Memish o'shanda birdan yasharib ketgan yo'lbarsdek qaddini rostladi. Turolmasdi. Qalqon, qilich so'radi. Keyin kemaning orqasida hilpirab turgan bayroqni ko'rsatib:

— Shahid bo'lsam, ustimga shuni yopinglar! Vatan qizil bayroq hilpiragan joy emasmi? dedi.$kitap$, 466) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 5, $kitap$Boshini bermagan shahid$kitap$, $kitap$"...Haq shuki, o g'oziylar ichida
shunday g'oziylar bo'lmasa, Zigetvarga
bunchalik yaqin joyda, to'rt tomoni
kofir hisori ekan, to'xtab
orom olish, ayniqsa bunday jangga kirishish
qanday mumkin edi..."

Pechaviy, 355-bet

Ertaga hayit arafasi edi. Indingi bayram uchun tayyorlangan oq qurbonliklar kichkina Grijgal qo'rg'onining atrofida o'tlab yurardi. Ro'parada... Yarim mil narida To'yg'un poshshoning so'nggi qamalidan telba qishning g'azabi tufayli qutulib qolgan Zigetvar qal'asi so'ngan vulqondek qop-qora bo'lib turardi. Havo buzuq edi. Ufqni zanglagan temir rangidagi og'ir bulut uyumlari ezar... Gala-gala o'tayotgan qarg'alar xuddi qal'aning ustidan uchayotib, yashirin bir qora xabarni olib ketayotgandek achchiq-achchiq qag'illashardi. Qo'rg'on darvozasining o'ng tomonidagi qal'a devori panohida egasiz bir soyadek osoyishta turgan Quruq Qozi sekin qimirladi; asrdan beri zax shamol ostida o'ylanar, uzoqda, noaniq tumanlar ichida suzayotgan qo'rg'oshinrang minoralarga qarardi. Ularning hammasi turklarning qo'lida edi. Faqat mana shu Zigetvar...

Yiqilmas bir o'lim to'sig'i bo'lib "Qizil olma" yo'lini to'sib turardi. Go'yo bu shum qarg'alar hammasi uning shinaklaridan toshib chiqar, tushunarsiz bir tilning xunuk so'kinishlariga o'xshash ovozlari bilan har tomonni shovqinga g'arq qilishardi. Quruq Qozi xo'rsindi. Keyin "Oh..." dedi. Ingichka, asabiy bo'yni ustida tosh gurzidek turgan chiqiq peshonali katta boshini chayqadi. Yashil sallasini orqaga surdi. Ho'l ko'zlarini ishqaladi. Shu paytgacha askar bo'lmasa-da, har bir jangga kirgan edi. Bir necha ming yangicheri bilan to'rt-besh to'pi bo'lsa... Bir kechada mana shu qal'ani olib qo'yish hech gap emas edi! Endi, darhaqiqat, mustaqil edi. Nima istasa qila olardi. Qo'rg'onning qo'mondoni Ahmad bey boshqa chegara beklari bilan birga To'yg'un poshsho qo'shiniga qo'shilib, Kaposvar fathiga ketgan edi. Kaposvardan keyin Zigetvarni qamal qilgan qo'shin qishning shafqatsiz zo'ri bilan bosib olishni yozga qoldirib Budinga qaytganida, u ham askarlari bilan qo'rg'oniga qaytib kelmagan, To'yg'un poshshoning yonida qolgan edi. Bugun Grijgaldan olti mil uzoqda edi. Qo'rg'onga faqat Quruq Qozi qarardi; qoramtir, ozg'in yuzini burishtirdi: "Qo'rg'on, qo'rg'on... Ammo to'p-miltiqli necha kishi?" dedi. Barcha yosh jangchilarni Ahmad bey o'zi bilan olib ketgan edi. Hisordagilar zaiflar, qorovullar, kasallar, keksa sipohiylardan iborat edi. Hammasi bir yuz o'n uch kishi edi!!! Dushman, shekilli, boshqa qo'rg'onlardan cho'chirdi. Bo'lmasa bu yerni qo'ymas, albatta olishga urinardi. Biroz engashdi. Ingichka moxli, sovuq devorga tirsaklarini tiradi. Pastga qaradi. Ikki-uchta askar oq qo'ylar orasida aylanib yurardi. Bittasi ro'parasiga o'tgan katta bir qo'chqorni boshiga tegib jahlini chiqarar, suzishtirardi. Boshqalari qo'llari qurollarida bu o'yinni tomosha qilishardi. Baqirdi:

— O'ynamanglar u hayvon bilan...

Askarlar boshlarini tepalaridan kelgan ovoz tomon ko'tarishdi. Quruq Qozidan hammasi cho'chishardi. U juda qattiqqo'l, juda injiq, juda asabiy odam edi. Deyarli telbaga o'xshash bir narsa edi. Ertalabdan kechgacha namoz o'qir, zikr qilar, kechalari sira uxlamasdi. Hali uning yotib uxlaganini qal'ada ko'rgan odam yo'q edi. Voliy Ahmad bey uni "bizning ko'rshapalak" derdi. Bechoraning "bedorlik dardi" deb ataladigan kasalini karomatiga yo'yadiganlar ham bor edi. Yana baqirdi:

— Qani, endi qorong'i tushyapti, ichkariga olinglar ularni.

Askarlar qo'ylarni yig'a boshlashdi. Quruq Qozining tirsaklari og'ridi. Qaddini rostladi. Yana Zigetvarga qaradi. Uning tepasidagi ko'l iflos mis lavhadek yerni qoplagan edi. Qarg'alar havoga bo'shatilgan bir qop tirik ko'mirdek aralash-quralash o'tishar, sukunatni parchalaydigan o'tkir, ingichka ovozlari bilan qag'illashardi. Yuragida og'ir bir alam his qildi. "Xayrli bo'lsin inshoolloh..." dedi. Ko'ngli shunchalik g'ash ediki... Qo'llari orqasida, boshi egik, bosgan qora qoplama toshlariga ko'rmaydigan bir diqqat bilan qarab, sekin-sekin yurdi. Chuqur qorong'ilik qudug'ini eslatuvchi zinapoyaning tor pog'onalarida g'oyib bo'ldi.

... Arafa tongida hamma uxlayotganda u har doimgidek yana uyg'oq edi! Masjid xonasi oldidagi tosh tarnovda ikki bukilib tahoratini yangilardi. Ketayotgan kecha hali soyadan etaklarini yig'ib ulgurmagan edi. Bog'ga chiqadigan eshik ravog'ida osilgan qandil so'nik nuri bilan devorlarni titratardi.

— Hey, chavushboshi... Hey!...

Qo'lidagi obdastani qo'ydi. Quloq soldi. Bu minoradagi soqchining ovozi edi. Yenglari shimarilgan, oyoqlari yalang, boshida do'ppi, darhol yuqoriga yugurdi. Zinada chavushga duch keldi. Uni itardi. Yurdi. Soqchining yoniga otildi:

— Nima gap?

— Qal'adan dushman chiqyapti.

Binafsharang qorong'ilik ichida qora qoyadek turgan Zigetvarga qaradi. Bu qoyadan yana quyuqroq, uzun bir qora soya sizib chiqib, qo'rg'on tomon oqib kelardi.

— Bizga kelishyapti!..

dedi. Chavushga o'girildi:

— Qani, g'oziylarni uyg'ot. Qurbon hayitini bugundan qilamiz. Yugur. Menga ham tez to'pchini yubor.

Chavush bir qo'li bilan mis dubulg'asini ushlab yugurdi. Zinaga sho'ng'idi. Quruq Qozi uzoqda qora yer ustida yanada qoraroq bir dog'dek sekin-asta ilgarilayotgan dushman polkiga diqqat bilan qaradi. Ko'zlarini qisdi, katta ochdi. Oldilarida bir nechta to'p ham sudrab kelishardi. Mingdan ortiq edilar. Holbuki hisordagi g'oziylar? O'zi bilan birga bir yuz o'n to'rt kishi... "Ammo baribir haqlaridan kelamiz!" dedi. Uyg'onganlar yuqoriga yugurishardi. Hisor darvozasini mahkam bog'lashni buyurdi. Sallasini, jubbasini, qilichini, miltig'ini keltirtirdi. Keksa to'pchi kelgach, unga ham darhol "xabar to'plari"ni otishni aytdi. Bu bir odat edi. Hujumga uchragan qo'rg'on darhol "ishora to'pi" otib, atrofdagi minoralarni yordamga chaqirardi.

Biroz o'tib dushman hisor oldida jang tartibiga kirgan edi. To'plar boshsiz, quyuq ajdaho bolalaridek qora og'izlarini devorlarga burgan edi. Turkcha baqirishdi:

— Sizlarga taklifimiz bor. Elchimizni ichkariga kiritasizlarmi?

Quruq Qozi:

— Kiritamiz. Yuboringlar, kelsin!

deb javob berdi. Devorlar qalqonli, miltiqli, o'qli g'oziylarga to'lgan edi. Qo'rg'onning ruhi, quvonchi, kayfi bo'lgan ikki do'st bu payt g'alati-g'alati gaplar aytib, yana hammani kuldirardi. Ularning ikkalasini ham "telba" deyishardi:

Telba Mehmed, Telba Xusrav... Chegara janglarida xayolga sig'maydigan qahramonliklari bilan ertak qahramonlaridek aql bovar qilmas shuhrat qozongan bu ikki telba hech qanday tartibga, hech qanday qoidaga, hech qanday intizomga bo'ysunmaydigan, dunyo sharafiga ko'zi yo'q Anadolu darveshlaridan edi. Har bir g'alabadan keyin qo'mondonlari ularga unvon, xil'at, qimmatbaho qilich kabi narsalar bermoqchi bo'lishsa, kulishar: "Istamaymiz, foniy vujudga kafan kerak. Xil'at nodonlarni quvontiradi..." deyishar, haq yo'lidagi g'ayratlariga haq, mukofot, ofarin qabul qilmasdilar. Urush ularning bayrami edi. Miltiqlar, o'qlar otila boshlasa, to'plar guldirasa, qilichlar, qalqonlar sharaqlay boshlasa, darhol jo'sh urishar, o'zlarini yo'qotishar; na'ralar tortib dushman saflariga tashlanishar, alangali ko'zlar bilan kuzatib bo'lmaydigan tirik chaqmoqlarga aylanib yonishardi.

Quruq Qozi ularning hammani kuldiradigan tortishuvlarini, bema'ni gaplarini jilmayib tinglayotganida elchini yoniga olib kelishdi, ikki telba ham jim bo'ldi. Hamma quloq tutdi. Bir elchi turkcha bilardi. Surbetlarcha takliflarini aytdi.

Qo'rg'onni qamal qilgan Zigetvar qo'mondoni Qirachin edi. Yonida ikki mingga yaqin jangchisi bor edi. Grijgalning "omonlik" bilan topshirilishini istardi. Olovga, nurga, xochga, Injilga, Zaburga qasam ichar; chiqib ketayotganda qo'riqchilarga hech qanday ziyon yetmasligiga va'da berardi.
Quruq Qozi:

— Juda soz!... Qani ket. Biz o'zaro kelishamiz, qarorimizni sizlarga tushdan keyin bildiramiz!

deb elchini pastga jo'natib, darvozadan chiqartirib yubordi. Keyin atrofidagilarga o'girildi. Bir ko'z yugurtirib chiqdi. Yelkasining sal bukriligi ichkariga tortildi:

— Eshitdinglar-ku, g'oziylar! dedi. Qirachin xoini bizning bir yuz o'n to'rt kishidan iboratligimizni bilib qolibdi... Ustimizga ikki ming kishi bilan keldi. Taklif qilgan "omonlik"ni qabul qilmoqchi bo'lganlar bo'lsa, qo'llarini ko'tarsin!

— .......

Hech kimning qo'li ko'tarilmadi.

— Unday bo'lsa tayyor bo'laylik. Qani...

Bir shovqin ko'tarildi:

— Tayyormiz....

— Hammamiz, hammamiz...

— Hammamiz, hammamiz tayyormiz.

— Qilichlarimiz, qalqonlarimiz moylangan.

— O'qlarimiz bog'langan.

— Yatag'onlarimiz o'tkir...

— Bugun g'alaba bizniki.

— Omin, omin...

Quruq Qozi:

— Yo Rabbil olamin...

deb qo'llarini ko'tardi. Duo boshlamoqchi edi. Telba Mehmed yalang'och qilich bilan ro'parasida qaqqayib turdi. Katta mo'ylovli, ko'k ko'zli, keng oq chehrasi yangi tug'ilgan oydek porlardi:

— Duoni qo'y, afandi, dedi, g'azot duodan afzaldir. Kel... Marhamat qil. Bizga mana shu darvozani och. Qalbingdagi qo'rquvni tashla. Mana, hammamiz tayyormiz. Oyog'imizga kelgan mana shu g'azot fursatini qo'ldan chiqarmaylik.

Quruq Qozining qo'llari pastga tushdi. Telba Xusrav ham do'stining yoniga kelgan edi. Barcha g'oziylar bu ikki telbaning orqasiga to'planishdi. Go'yo hammasi bir lahzada telba bo'lib qolishdi... Hammasi bir og'izdan:

— Och bizga darvozani, och...

deb baqira boshlashdi. Quruq Qozining katta bo'rtiq ko'zlari yoshlandi. Yuzi sap-sariq bo'ldi. Uzun qora soqoli qimirladi. Ikki telbani ham titratgan, barcha g'oziylarning sochlarini tik turg'izgan ilohiy bir marsiya ohangidek ta'sirli ovozi bilan hayqirdi:

— Maydon erlari! Ey mardlar! Podshohimiz Sulaymon G'oziy ishqi uchun mana shu so'zimni tinglang. Mening murodim sizni g'azotdan to'xtatish emas. Bugun jon, bosh fido bo'lsin... Ayniqsa ertaga Qurbon hayiti... Ammo qarang, maqsadim nima? Bugun juma, yana arafa... Bugun hojilarimiz Arafotda, boshqa mo'minlar masjidlarda biz kabi g'oziylarning g'alabasi uchun duo qilishmoqda... Bunga shubhasi bo'lgan bormi?

— Yo'q.

— Yo'q, aslo...

— Yo'q.

— Unday bo'lsa munosibi shuki, biz ham namozlarimizni ado etaylik. Ko'zlarimiz yoshini to'kaylik. Duo qilaylik. Bir-birimiz bilan rozi-rizolik so'rashaylik. Keyin g'azotga kirishaylik. Qolganlarimiz g'oziy, o'lganlarimiz shahid bo'lsin! Dunyoda yaxshi nom bilan eslanaylik. Oxiratda Payg'ambarimizning bayrog'i ostida to'planaylik... Nima deysizlar?

— Xo'p, xo'p.

— Ma'qul...

— Juda soz!

G'oziylarning hammasi bunga rozi bo'ldi. Peshingacha turishdi. Tahorat olishdi, namoz o'qishdi, takbir aytishdi, rozi-rizolik so'rashdi. Qirachinning askarlari qamal qilgan qo'rg'onlaridan ko'tarilayotgan chuqur g'uvullashni hamon o'zlari taklif qilgan "omonlik" tortishuvining shovqini deb o'ylashardi.

Birdan uzoqdagi turk minoralaridan otilgan "ishora to'plari" eshitildi. Bu "Biz chopib kelyapmiz!" degani edi. Quruq Qozi o'z qo'li bilan hisor darvozasini ochdi. Grijgal g'oziylari "Alloh, Alloh" na'ralari bilan dahshatli cho'l bo'ronidek otilib chiqishdi. Ikki tomondan hujum qilinardi. Tomonlardan biriga Telba Xusrav, biriga Telba Mehmed bosh bo'lgan edi.

Dashtda Grijgalga keladigan yo'llardan chang-to'zon ko'tarilardi. Necha minglab otliq yordamga chopib kelayotgandek tuyulardi. Dushman bu holni ko'rib esankiradi. Ikki o't orasida qolganini angladi. Holbuki chang-to'zon ichida yaqinlashib kelayotganlar atigi besh-o'nta g'oziy edi.

... Tor-mor boshlandi.

Telba Mehmed bilan Telba Xusravning to'dalari dushmanni qochirmaslik uchun yaxshilab o'rab olishardi. Quruq Qozi jubbasini otib yuborgan edi. Qo'lida qilich, jasorat bergan g'oziylarining orqasidan yurardi. Telba Xusrav mast odamdek Qirachinning polkiga sho'ng'ib, kesar, kesar... Aql bovar qilmas tezlik bilan qochayotganlarga yetib olib, ikkiga bo'lardi.

Quruq Qozining ko'zlari Telba Mehmedni qidirdi.

Qaradi, qaradi.

Ko'rolmadi.

Yo o'shamikan? Yuragi og'ziga keldi. Dushman safiga aralashib qaynagan to'daning orqasida katta bir vujud yerga cho'zilib yotardi. Undan ellik-oltmish odam bo'yi uzoqda edi. Qora, baland otli bir ritsar uzun bir nayzani bu cho'zilgan vujudga sanchardi. To'xtamadi. Ilgariladi. Yugurayotganda oyog'i bir toshga ilindi. Yumalab ketayotgan edi. Qilichi oldinga uchib ketdi. Darhol o'zini yig'di. Turdi. Tushgan qilichini oldi. Qaddini rostladi. Yuguradigan tomoniga qaradi. Ritsar otidan tushib, nayza sanchgan shahidning boshini tanasidan judo qilgan edi. Bir lahzada kesgan boshi qo'lida, yana qora bir ifritdek ikki oyoqlab ko'tarilgan otiga sakradi. Qochmoqchi edi... Quruq Qozi butun kuchi bilan unga yetib olish uchun yugurar ekan, qarasaki, chap oldida Telba Xusrav qalqonini silkitib, ovozi boricha baqiryapti:

— Mehmed, Mehmed!.. Joningni berding!.. Boshingni berma, Mehmed!..

Bu na'ra shunchalik dahshatli, shunchalik ta'sirli, shunchalik o'ksik ediki... Quruq Qozi "Voy, Telba Mehmed ekan!" deb turgan joyida qotib qoldi. To'xtashi bilanoq, o'sha lahzada, qirq qadamcha yaqinlashgan boshi kesilgan shahidning yerdan otilib turganini ko'rdi. Nafasi to'xtadi. Hayron qoldi. Bu boshsiz vujud uchgandek yugurardi. O'z boshini olib ketayotgan sovutli ritsarga yetib oldi. Qo'li bilan shunday zarba urdiki... La'nati darhol baland otidan boshi bilan yumalab tushdi. Olib ketmoqchi bo'lgan bosh qo'lidan yerga tushdi. Telba Mehmedning boshsiz vujudi tirikdek engashdi. Yerdan o'zining kesilgan boshini oldi. Darhol o'sha joyning o'zida charchagan bir qahramondek cho'zilib yotdi. Buni Quruq Qozidan boshqa hech kim ko'rmagan edi! Hamma qochayotgan dushmanni quvardi. Faqat Telba Xusrav:

— Yuzing yorug' bo'lsin, ey bahodir! deb baqirdi. Keyin Quruq Qozi tomon yugurib kelib so'radi:

— Qalay, ko'rdingmi bu yigitni?

— .....

— Ko'rmadingmi?

— .....

Quruq Qozi ovozini chiqarolmadi. Ko'rgan mo'jizasi uni qotirib qo'ydi. Turgan joyida shunday qaqqayib qoldi. Go'yo o'lgandek edi. Telba Xusrav uni qattiq silkitdi.

— Nega turibsan, e, jonim! Senga nima bo'ldi, qani g'azotga... Dushman qochyapti. Telba Xusravning turtishi Quruq Qoziga qaytadan jon berdi. "Alloh, Alloh" deb oldinga otildi. Mujohidlarga qo'shildi.

Jang kechgacha davom etdi.

Jang maydonining qonli yuziga "tun qora sochlarini" yoyayotganda jarchining:

— G'oziylar, hisorga!...

degan sadosi eshitildi. Qaytayotgan g'oziylar ichida qilichidan qon tomayotgan Quruq Qozi bir nechta sipohiy bilan tashqarida qoldi. Yaradorlarni tashitdi. Shahid bo'lganlarni sanatdi. Bular roppa-rosa o'n to'qqiz qahramon edi... Dushman oltmish to'rtta jasad qoldirib, boshqa o'liklarining hammasini olib qochgan edi. Quruq Qozi ertalabdan beri ovqat yemagan, suv ichmagan, to'xtab dam olmagan edi... Yig'dirgan shahidlarni hisor oldidagi maydonga uydirdi. Shahid Telba Mehmedning jasadini o'zi topdi. Kesilgan boshi qo'ltig'ida, uxlayotgandek osoyishta yotardi. Turgan joyiga dafn ettirdi. Keyin yonidagilarni jo'natib yubordi. Bu yangi qabrning boshiga cho'kdi. Yoddan "Yosin" o'qiy boshladi. Tashqarida hech kim yo'q edi, faqat uzoqda qo'rg'on darvozasidagi soqchi aylanib yurardi. Quruq Qozi o'qiyotganda oldidagi qabrning birdan yashil nurlar bilan yonib ketganini ko'rdi. Ovozi bo'g'ildi. Lablarini qimirlata olmadi. Jag'lari qulflandi. Bu yashil nur ichida Telba Mehmedning qonli bo'yniga quchoq solgan oq qanotli bir farishta uni nurdan bo'lgan qo'llari bilan ham silar, ham ochiq peshonasidan o'pardi. Bu iliq, bu yashil nur kattalashdi. Toshdi. Butun olam shu nur ichida qoldi. Quruq Qozining ko'zlari qamashdi. Ruhi yondi. O'zidan ketdi.

Uni birinchi marta bunday chuqur uyquga cho'mgan holda ko'rgan safdoshlari zo'rlab turg'izishdi. Qo'ltig'idan olishdi:

— Qani, darvoza yopiladi, deyishdi; ichkariga kir.

Quruq Qozining tili tutilgan edi. Javob berolmadi. Mastdek chayqala-chayqala hisorga kirdi. Hamon titrardi. Qo'rg'on ichida Telba Xusravning manzilidan o'tayotib to'xtadi. Quloq soldi; yig'layaptimi, ingrayaptimi deb... Yo'q, Telba shaq-shuq otini qashlar, kayfi chog' bir qo'shiq aytardi. Ovoz berdi:

— Xusrav!..

— Labbay?

Eshik ochildi. Qo'lida qashov, yenglari, pochalari shimarilgan, boshi taqir Telba Xusrav... Hali Quruq Qozi biror narsa so'ramasdanoq:

— Ko'rdingmi Telba Mehmedning zavqini? dedi.

— Siz ham men kabi bu yerdan ko'rdingizmi?

— "Ko'zi borga yashirin narsa yo'q!"

Taraqlatib eshikni yopdi. Yana qo'shig'ini boshladi.

Quruq Qozi qo'rg'onda tongni zo'rg'a o'tkazdi. Quyosh chiqmasdan Telba Mehmedning qabriga yugurdi. Endi butun kunlarini shu qabr boshida o'tkazardi. Bu qabrning doimiy ziyoratchisi bo'ldi. Katta bir tosh yo'ndirdi. Yozdirdi. Boshiga tikdirdi. Besh vaqt namozlarini ham jamoatiga shu qabr boshida o'qitmoqchi bo'lardi. Endi qanday hojat so'rasa, nimani murod qilsa, unga erishardi.

Grijgalda, qo'shni qo'rg'onlarda Quruq Qozi haqida "telba bo'lib qolibdi" deyishardi. Har lahza "baqo" sharobini ichgan azaliy bir mast kabi cheksiz bir vajd, bepoyon bir shavq, tinmas bir hayajon ichida yashardi. Ammo "dengiz kosaga sig'maganidek", uning katta siri ham ruhiga sig'madi. Toshdi. Hujum kuni ko'rgan mo'jizasini hammaga aytib bera boshladi. Hatto undan ham nariga o'tdi, juda yaxshi o'qiydigan "Mavlidi Sharif" tili bilan o'sha kuni ko'rganini yozdi. Yuzlab baytlik bir doston tuzdi.

Ammo o'shanda eski shavqi birdan yo'qoldi. Ruhiga quyuq bir qorong'ilik to'ldi. Qalbiga achchiq bir og'irlik cho'kdi. Endi Telba Mehmedning yashil nurli qabri ichida surayotgan ilohiy zavqini ko'ra olmaydigan bo'ldi. Bu mahrumlik uni telba qildi. Yeyish-ichishdan qoldi. Bir kuni yana parishon holda dalalarda kezib yurganida Telba Xusravga duch keldi. U ham aylanib yurgan ekan. Qo'lidagi yoyi bilan sekin Quruq Qozining yelkasiga tegdi.

— Ahmoq, dedi, nega ko'rganingni xalqqa aytding? Odam ko'rganini so'zga solsa, erishgan holatini yo'qotadi. Agar jim tursang, ko'rgan karomatingga o'lgunicha guvoh bo'larding...

Quruq Qozi yerga tiz cho'kdi, yig'lay boshladi:

— Juda parishonman, deb ingradi, marhamat qil. Kel, meni g'aflat uyqusidan uyg'ot. Men ko'rgan u holatlar qanday hikmat? Ichida aqlimni yo'qotgan bu mahobat, bu haybat nima? Men bilan sendan boshqa uni ko'rgan bo'ldimi?

— Yana bir ko'rgan bor. U "jon" hammaga ko'rinmaydi.

— Kim u?

— Bilolmaysan...

— Boshqalar ko'rmay, biz ikkimiz nega ko'rdik?

— Bu shahidlik xushxabari! Ikkimiz ham albatta shahid bo'lamiz!..

Quruq Qozi borgan sari shunchalik daydi, shunchalik parishon, shunchalik ahvoli tang bo'ldiki... Uni shunchalik yaxshi ko'radigan Voliy Ahmad bey ham Budindan kelgach, uning holiga chiday olmadi. Nihoyat "Bu majzub bir odam. Qo'rg'onda xizmatidan foydalanib bo'lmaydi" deb orqaga qaytarishga majbur bo'ldi. Oradan ancha vaqt o'tdi. Chegarada emas, hatto Grijgal hisorida ham hamma Quruq Qozini unutdi. Faqat yozgan dostoni o'qilar, sira unutilmasdi.

O'n ikki yildan keyin...

Zigetvar fath etilgan oqshom yaradorlar yig'ilayotganda mashhur qahramon Telba Xusravning — bir to'p o'qi bilan parchalangan — jasadi yonida uzun bo'yli, oq sochli, oq soqolli, yashil jubbali bir shahidni topishdi. Qiblaga qarab yuzi bilan cho'zilib yotgan bu shahidning katta yashil sallasi hali buzilmagan edi. Ustida hech qanday qurol yo'q edi. Yarasi qayerdan ekani ma'lum emas edi. Kunlab davom etgan qamal paytida hech kim bunday odamni ko'rmagan edi. Sinchiklab tekshiruv o'tkazildi. Kimligi sira aniqlanmadi.
O'shanda ko'p g'oziylar "g'ayb qo'shinidan yordamga kelgan bir valiy" deb o'ylagan bu shahid, ehtimol, Grijgal hisorining o'sha qadimgi majzub qozisimidi?$kitap$, 993) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 6, $kitap$Gurz$kitap$, $kitap$Qoramonning qo'yi,
Keyin chiqar o'yini...
Maqol

Kichkina poytaxtning chalkash ko'chalari bugun juda gavjum edi. Xuddi bahordagi bir bayramdek... Barcha ayollar keng oq yengli, zarrin nimchali bozor kiyimlarini kiyib, oq ishtonli baquvvat erkaklar to'la ko'zalarda tutgan sharoblarni ichib jo'sh urishardi. Yosh, qari, ayol, bola... Cheksiz bir "Hurra" zanjiri baqirib, chayqalib olomon ichidan o'tar, tirik bir girdob to'lqini bo'lib aylana-aylana saroy maydoniga to'planardi. Cherkovlarning qo'ng'iroqlari g'uvullardi. Saroy darvozasi oldida jasur Boyar otliqlari saf-saf bo'lib kutib turishardi. Ertalabdan beri ichgan sharoblaridan boshi ancha aylangan mashhur qo'mondon dubulg'asining tumshug'ini orqaga surdi. Otining og'ir uzangilari ustida biroz ko'tarildi. Oldinga qaradi. Yonidagi birinchi zobitiga:

— Hali ko'rinishmayapti, dedi.

— Kechikishdi.

— Ha.

— Nega ekan?

— Qovoqbosh turklar-da... Tashrifotdan, marosimdan nimani tushunishadi?

— Yana "Vizantiyaga loyiqmiz" deyishadi.

— Qani o'sha nazokat?

— Qani?..

— .....

Oldilarida birdan kengaygan zich bir "hurra" halqasi ikkalasini ham jim qildi. Yuganlarini tortishdi. Otlarini biroz to'xtatishdi. Qo'mondon mustaqilligini qo'lga kiritgan xalqning bu telba, bu mast quvonchiga qarab zavqlanardi. Yarim behush qizlar sho'x yigitlarning quchog'ida volinkalar ohangiga oyoq moslashtirar, "Yashasin knyaz! Yashasin knyaz!" naqoratini hayqirib, yangi hukmdorlari sharafiga ko'zalarni ag'darishar, o'ynashar, sakrashardi... So'nggi Valaxiya tojini kiygan ruhoniyni Targovishteda tor-mor qilgan Mehmed bey bir yildan beri o'zini sanjoq beyi deb e'lon qilgan edi. Ammo valaxlar bu hokimga bo'yin egmagan, Zips grafi Zapolyadan yordam so'ragan edilar. Mana shu xavfli ittifoqdan cho'chigan Mehmed bey tez-tez ularning huquqlarini, imtiyozlarini, mustaqilliklarini bergan edi. Och ko'k, bulutsiz ufqda ko'tarilayotgan quyoshning yorug'i qahramon Boyar otliqlarining uzun nayzalarini zarhallardi. Qo'mondon sovutli ko'kragini ko'tartirgan shirin bir to'lqinlanish bilan goh xalqqa, goh askariga qarar; shporlari bilan tegib, otini ikki oyoqlatardi. Birinchi zobit u kabi baquvvat, kelishgan emas edi. Qop-qora, quruq bir narsa... Uzun sochlari oqargan edi. Soqolsiz yuzi ham ozg'in, ham burishgan edi. Quvnoq qo'mondon xora raqqoslari o'tgach, yana otini oldinga surdi.

— Qonsiz bir g'alaba qozondik!

dedi. Qora otining yolini silayotgan zobit:

— Qonsiz g'alaba bo'lmaydi!

deb boshini chayqadi.

— Nega bo'lmasin?

— Men turklarga ishonmayman...

— Shubhalanishga ham hojat yo'q! Biz hali rasman isyon ko'tarmasdanoq ular xabar yuborishdi: "Boringlar, bir rahbar tayinlanglar" deyishdi. Biz zotan knyazimizni taxtiga chiqarib bo'lgan edik. Endi mana, bizga yana bir "iltifot" ko'rsatishyapti.

— Yorliq, bayroq, nog'ora, gurz yuborish "iltifot"mi?

— Unda nima?

— Tobelik belgilari...

Jo'shqin qo'mondon ko'rinmas bir yuzga shapaloq tushiradigandek qo'lini yuqori ko'tardi. G'azabli bir shiddat bilan:

— Aslo! deb baqirdi. Biz endi mustaqilmiz! Yorliq mustaqilligimizni tasdiqlaydi. Bayroq, nog'ora, gurz esa podshohning knyazimizga sovg'alari...

— ......

Zobit javob bermadi. Qo'mondonchalik ichmagani uchun turklarning haqiqatini hali eslay olardi. Qo'lini soniga tiradi. Otining qora yoliga cho'mib ketdi. Cherkovlarning qo'ng'iroqlari miyasida jaranglardi. Xalqning shovqini toshib, to'fondek saroy peshtoqlariga urilar, qo'riqchi askarlarning baland otlarini bezovta qilib, depsintirardi. O'ynayotganlar orasidan zo'rg'a yo'l ochgan bir otliq qo'mondonga salom berdi:

— Elchi mulozimlari bilan qarorgohidan chiqdi, dedi.

— Juda soz... Mulozimlari necha kishi?

— Uch yuz otliq!

Qo'mondonning chap tomonidan askarning so'zini eshitgan zobit:

— Uch yuz otliqmi?

deb sap-sariq bo'lib ketdi.

— Ha...

Bugungi tashrifotga mas'ul qo'mondon kuldi:

— Ey turklar-ey... Siqilib qolganda qanday kichrayib qolishadi. Qani eski g'ururlari? Endi dunyo o'zgardi. Rumeliyada kuchlari yo'q. Mana, knyazimizga buyuk imperatordek muomala qilishyapti!

Birinchi zobit yanada battar sarg'ayib so'radi:

— Qayerdan bildingiz?

— Elchilarning darajasi mulozimlarining soniga mos bo'ladi. Mana qara, podshohning sovg'alarini, yorlig'ini uch yuz otliq bilan bir elchi olib kelyapti!

— Elchi bularni yolg'iz olib kelganda yaxshiroq bo'lardi.

— Nega?

— Shunchaki...

— Ammo biz qabul qilmasdik.

— Nega?

— Chunki shon-shuhratimizga munosib bo'lmasdi. Buyruq, marhamat, in'om kabi... Holbuki mulozimlarida uch yuz otliq bo'lgan bunday elchi... Nima degani? Bilasanmi?

— Nima degani?

— Podshoh bizning knyazga: "Sen men bilan tengsan!" demoqchi.

— Qani edi teng bo'lmasa-yu, bu uch yuz otliq Valaxiyaga kirmasa!

— Sen aljirab qolibsan, Dimko...

Birinchi zobit achchiq jilmaydi. Tuksiz yuzini burishtirdi. Otining yolidan ko'targan xayolchan, so'nik ko'zlari bilan qo'mondoniga qaradi:

— Men aljirab qolibmanmi?

dedi.

— Butun ulkan Valaxiya ichida uch yuz otliqdan shubhalanyapsan. Bular elchi mulozimlari... Naqshinkor nayzalariga, bezakli kiyimlariga, oltin yopinchiqlariga, zarrin egarlariga aldanma... Yaltiroqligi bilan ko'zni qamashtiradi, ammo qo'llaridan hech narsa kelmaydi.

— Bular turk emasmi?

— Turk... Nima bo'pti?

— Qilichlari qanchalik bezakli bo'lmasin, baribir kesadi...

— Sen qo'rqoqsan! Bir hovuch otliq, uch yuz kishi ulkan bir davlat ichida nima qila oladi?

— .......

Qo'mondon saroy oldidagi otliqlariga, ularning atrofida zich tartibda turgan yalang'och qilichli piyodalarga bir ko'z yugurtirdi. Keyin otini o'ynatib zobitga o'girildi:

— Faqat shu maydonda to'rt mingdan ortiq askarimiz bor! Turklar tashrifotda biror qo'pollik qilsa, hammasini tupurik bilan bo'g'amiz.

Volinkalar jim bo'ldi. Maydonning shovqini birdan to'xtadi. Xora zanjirlari tarqaldi. O'rtadan keng bir yo'l ochildi. Podshoh yuborgan turk oq ot ustida, baland sallasi bilan kelar, uzun kaftanining etaklari ikki yonida hilpirardi. Orqasidan yo'rg'alab kelayotgan zarrin jabduqli, qimmatbaho qilichli mulozimlari yangi ko'rgan bu xalqqa kulib qarashardi. Saroyga ellik-oltmish qadam qolganda qo'riqchilarning mashhur qo'mondoni qizil otini yana ikki oyoqlatib oldinga surdi. Elchining to'ppa-to'g'ri oldiga keldi. Salom berdi. Shunday turdi. Yoniga yugurib kelgan piyoda tarjimoniga aytdirdi:

— Shu yerda otdan tushasiz. Knyazimizning saroyiga piyoda borasiz.

Kamtarin turk:

— Juda soz..., dedi.

Otidan tushdi. Keng yelkali, o'rta bo'yli, osilgan mo'ylovli, qoramtir bir odam edi. Yaltiroq ipak kaftani ostidan ko'rinib turgan zarrin hoshiyali to'q yashil kiyimlarining, qimmatbaho kamarining hashamati uning yo'g'on gavdasiga uncha mos kelmasdi. Muomalasida nozik chalabiylik emas, osoyishta askarlik bor edi. Gavjum maydon uch yuz turk bilan liq to'lgandek edi. Tashrifotchi qo'mondon kerilib, tarjimon orqali yana bir taklif qildi:

— Mulozimlaringiz shu yerda qoladi. Huzurga yolg'iz kirasiz.

Turk tarjimondan so'radi:

— Podshohdan olib kelgan narsalarimni men qanday qilib yolg'iz ko'taraman?

Tarjimon qo'mondonga tushuntirdi. Olgan javobini turkcha takrorladi:

— Mulozimlaringdan uch askar olasan. Ular ham piyoda orqangdan huzurga sovg'alarni kiritishadi.

— Juda soz...

— Qani.

Qo'mondon otini ikki oyoqlatib, "Hurra, hurra!.." deb o'zini olqishlayotgan kayfi chog' xalqqa bosh egib kerilardi. Bu qanday g'alaba edi! Mana, katta bir turk elchisi orqasidan piyoda kelyapti. Saroy darvozasiga kelgach, otdan sakrab tushdi. Tarjimon orqali qanday qilib orqasidan huzurga kirishlarini, qanday salom berishlarini, qanday qo'l qovushtirib turishlarini elchiga va "charm g'ilofli bir nog'ora, qizil xaltaga solingan bir bayroq, og'ir bir gurz" ko'tarib turgan uch askarga tushuntirdi. Qilichini sug'urdi. Tosh pog'onalarni bir hamlada chiqdi. Katta dahlizdan o'tdi. Yangi saroy ahli turk elchisini ko'rish uchun eshiklarga yopirilishardi. Elchi katta sallasini chayqatib yurardi! Qadamlari ham siyrak, ham og'ir edi. Atrofida o'ziga qarayotganlarga jilmayar, salom berardi. Katta, qora ko'zlari juda quvnoq, juda yaltiroq edi. O'ng qoshi yuqoriga ko'tarilgan edi. Sallasining chetiga tegib turardi. Qo'mondon toj zaliga kelgach to'xtadi, o'girildi. Turklarning kiyimida tashrifotga zid biror narsa bormi degandek hammasini diqqat bilan ko'zdan kechirdi. Keyin qo'li bilan elchining juda oldinga egilgan sallasini to'g'riladi. Biroz orqaga surdi. Knyazning huzurida qanday ta'zim qilishlarini ishora bilan tushuntirdi. Keyin ikki tomonida yalang'och qilichli soqchilar turgan baland eshik pardasini ochdi. Oldin kirdi. Taxtda o'tirgan knyaz tomon ilgariladi. Yergacha egildi. Orqaga chekindi. Tashqariga chiqdi. Elchi bilan uch turk o'rtada qolishdi... Baland taxt atrofiga barcha Boyar boshliqlari, mashhur jangchilar, voyvodalar tizilgan edilar. Hammasi oyoqda turishardi. Ochiq derazalardan kirayotgan xom bir yorug'lik bu og'ir saroy sukunatiga aralashib, gavjum zalga xilvat bir ibodatxona tusini berardi. Elchi qo'ynidan chiqargan yorliqni o'pdi. Boshiga qo'ydi. Keyin yerga qarab ilgariladi. Taxtda qimmatbaho bir haykaldek qimirlamay o'tirgan knyazga uzatdi. Knyazning o'ng qo'lida oltin bir aso bor edi. Chap qo'li bilan olgan bu qog'ozga juda ahamiyatsiz bir narsadek qaradi. Keyin chap tomonidagi ko'k patli yosh mulozimiga berdi. Elchi yana ko'zlari yerda orqa-orqasiga yurdi. O'rtadagi askarning yelkasidan gurzni oldi. Bu juda og'ir, oltin suvi yugurtirilgan, sariq yaltiroq dastali bir asbob edi. Yerga qarab yurar, jilmayardi. Barcha ko'zlar uning harakatini kuzatardi. Taxtning oldiga keldi. Birdan... Ko'z ilg'amas tezlik bilan havoga ko'targan bu dahshatli gurzni knyazning olmosli tojiga shunday tushirdiki...

...Zal ichida hech kim qimirlay olmadi. Hammasi turgan joyida qotdi. Toshga aylandi. Shu zahoti kaftani ostidan katta bir qilich sug'urgan elchi valaxcha:

— Mana ko'rdingiz-ku... Mustaqillik sevdasiga tushgan isyonchi jazosini topdi!

deb hayqirdi. Ko'zlari alangalangan, bo'yi birdan devdek kattalashgan, sallasi uchlashgan, osilgan mo'ylovlari dikkaygan edi. Boyar boshliqlari, sovutli jangchilar, qahramon voyvodalar jonsizdek qimirlamas, taxtida boshi ezilgan o'lik hukmdorlariga qarab-qarab titrashardi. Elchi zal o'rtasidagi askarlariga o'girildi:

— Hasan, dedi, borib darvozada nog'ora chal. Mustafo! Sen ham valaxcha na'ra tort. Maydondagi askarlar darhol qurollarini tashlab taslim bo'lsin.

Keyin bayroqni ushlab turganga ham:

— Qani, tez yugur, maydonga bayroqni tik!

deb buyruq berdi.

— Bosh ustiga...

— Bosh ustiga...

deb uchalasi ham yugurib tashqariga chiqdi.

Saroy ahli qorong'i devorlarga chizilgan yaltiroq, muhtasham zarhal rasmlardek jim, osoyishta, jonsiz turishardi. Hali ham ulardan hech kim qimirlay olmasdi.

Mum rangli chehralarning hayron ko'zlari qarshisida bu yolg'iz turk kaftanining uzun etaklarini yelkasiga tashladi. Qilichini qiniga soldi. Cho'zilib, ezgan boshining ustida turgan qonli gurzni oldi. Yerga qo'ydi. Keyin taxtdagi o'likni pastga tortdi. Uning o'rniga o'tirdi.

Juda ravon valaxcha bilan:

— Qani, podshoh nomidan menga itoat qilinglar!

dedi...

Sababi noma'lum qo'rquvning esankiratuvchi hayajonidan tillari tutilgan bo'ri po'stinli boy Boyar boshliqlari, katta qilichli jasur jangchilar, po'lat sovutli voyvodalar ikki daqiqa oldingi hukmdorlarining hali sovimagan jasadini oyoq osti qilib, bir lahzada, bir zarba bilan butun Valaxiyani bosib olgan bu dahshatli turkning qo'lini o'pishar, yuziga qaray olmasdilar.

Saroy tashqarisidagi qo'riqchilar ham ichkaridagilar kabi esankirab qolishdi. Qo'rquvdan qimirlay olishmadi. Qurollarini yerga tashlab taslim bo'lishdi. Faqat ikki kishining... Nog'ora chalayotganga "Tashrifotni buzyapsizlar!" deb qilich ko'targan mast qo'mondonning va chopib qochmoqchi bo'lgan birinchi zobitning boshlari uchirildi! Mana shuncha...$kitap$, 596) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 7, $kitap$Kesilgan mo'ylov$kitap$, $kitap$Darvin degan odamning gapiga ishonish kerak. Ha. Odamlar albatta maymundan tarqalgan! Chunki mana, nimani ko'rsak, darhol taqlid qilamiz; o'tirishni, turishni, ichishni, yurishni, xullas, xullas, hamma narsani…

Qancha odamlar borki, hech hojat bo'lmasa ham biz "monokl" deydigan bir ko'zli ko'zoynakni taqib olishadi. Chunki tikuvchida tomosha qilgan moda albomlaridagi rasmlarda bir ko'zli ko'zoynak bor.

Xo'sh… Gapni cho'zmaylik. Men ham taqlidchilarning biriman. Har bir modaga ergashaman. Olti-yetti yil oldin ko'rdimki, hamma mo'ylovini amerikancha kestiryapti; tabiiyki, men ham darhol kestirganimni taxmin qilasiz. Oh, ha, men ham kestirdim; haqiqatan ham, Darvin istaganidek, ajdodlarimga o'xshab qoldim.

Ammo dastlabki paytlarda shunchalik uyaldimki, sizga ta'riflay olmayman. Ayniqsa birinchi kuni biror do'stimga duch kelmay deb orqa ko'chalardan uyga keldim. Eshikni ochgan asrandi qiz meni bu ahvolda ko'rib dahshatli bir qichqiriq ko'tardi. Bo'ri ko'rgan biyaning hayajoni bilan baqira-baqira qochib ketdi. Men eshikni itarib yuqoriga chiqdim. Shum qiz kim biladi onamga nimalar degan. Xonamga onam keldi. Men tishim og'riyotgandek og'zimni ushlab, mo'ylovimni ko'rsatmasdim.

– Oh xoin, past! Endi sen mening farzandim emassan! dedi.

Ho'ng-ho'ng yig'lardi. Bechoraning qonsiz qo'llari titrar, yuragining qattiq urishidan chuqur-chuqur hiqichoqlar ko'kragini, boshini silkitardi.

– Nega, onajon? dedim.

– Negami? deb ingradi, qani mo'ylovlaring?

– Mo'ylovimni kesganim uchun nega past, nega xoin bo'lay? Onam yanada battar yig'lay, battar hiqichoq tuta boshladi:

– Meni tushunmaydi deb o'ylaysanmi? dedi. Mo'ylovlarini farmasonlar kesar emish. Demak, sen ham farmason ekansan! Bergan sutim senga harom bo'lsin! Oh, demak sen ham farmason ekansan-u, bizning xabarimiz yo'q ekan!..

Men bu sharmandalikni faqat taqlidchilik tufayli, yana deyarli bexabar qilganimni qanchalik tushuntirmoqchi bo'lmayin, hech foyda bermadi. Onam yanada battar yig'ladi. So'zlarimga ishonmasdi. Tizzalariga urib:

– Seni tug'gandan ko'ra toshlarni tug'sam bo'lmasmidi!.. deb dod solardi.

Aynan shu payt otam kelib qolmaydimi?.. Asrandi qiz mo'ylovimning ahvolini unga ham yetkazibdi. Qiya ochiq qolgan eshikdan uning yo'g'on hassasi bilan yuqoriga chiqqanini ko'rib titradim. Qo'rqmadim desam, yolg'on gapirgan bo'laman. Tugaganimni angladim. Otam shiddat bilan ichkariga kirdi. Men hamon qo'llarim bilan mo'ylovimni berkitib turardim. Hassasini havoda silkitib:

– Och-chi qo'llaringni!..

deb baqirdi. Endi ish chigallashgan edi. Darhol bir yolg'on to'qidim:

– Otajon, bugun sigaretimni yoqayotib tasodifan mo'ylovimning bir tomonini kuydirib qo'ydim… Shuning uchun kestirdim. Ammo bizning cholni aldab bo'lmasdi:

– Sen menga qovun tushirolmaysan, dedi, demak, ko'chalarni to'ldirgan olifta yigitlarning hammasining mo'ylovi gugurtdan kuyganmi?

Jim bo'ldim. Javob bermadim.

Otam og'ziga kelganini qaytarmadi…

Otamning g'azabi qarshisida nima qilishimni bilmay, "Mo'ylovimni kesgandan ko'ra boshimni kesganim yaxshi edi!" deb ichimda xo'rsinardim. Otam so'nggi so'zini aytdi: meni farzandlikdan voz kechdi, uydan haydadi.

– Darhol chiq! Bundan keyin bu yerga sira kelaman dema… Chunki endi mo'ylovlaring chiqsa ham, nomusing joyiga kelmaydi…

Nima ham qilardim? Noiloj chiqdim. Boradigan joyim yo'q edi. Topqopidagi bir do'stim esimga tushdi. "Hech bo'lmasa borib unikida mehmon bo'lay" dedim.

Tramvay yo'li tomon yurdim. Muyulishda bizning sportchi do'stlarni ko'rdim. Menga ko'zlari tushishi bilan:

– Bonjur, bonjur! deb baqirishdi, mana endi odamga o'xshading… Nima edi u katta mo'ylovlar?.. Qabrdan turgan yangicheri og'asidek!..

Na javob, na salom berdim. Yurib ketdim. Onam, otam har biri o'zicha ma'no bergan falokatimni bu janoblar juda o'rinli, juda chiroyli deb topishardi.

Topqopi tramvayiga chiqdim. Ichi deyarli bo'sh edi. Aybdordek bir chekkaga o'tirdim. Yonimga yo'l-yo'l sallali, oq-qora soqolli bir xo'ja afandi kelib o'tirdi. Chiptamni oldim. Ba'zan tashqariga qarardim. Ko'zim xo'ja afandiga tushdi. Diqqat qildim. Menga tikilib qarab turibdi… Yuragim shuv etdi. "Tag'in bu ham mo'ylovim uchun kofirligimga hukm qilmasin" derdim. Borgan sari yuragimning urishi kuchaydi. Turib, tashqariga chiqmoqchi bo'ldim. Tayyorlanardim. Xo'ja afandi jilmaydi:

– Barakalla, o'g'lim! Alloh yor bo'lsin! dedi. Hayajonimga endi hayrat ham qo'shildi:

– Nega, taqsir? deb so'radim.

– Sizdek olifta yigitlarni sunnatga amal qilgan holda ko'rish biz uchun qanday katta faxr, dedi.

Xo'ja kuldi:

– Mana, mo'ylovlaringizni kestiribsiz-ku, o'g'lim, dedi, bu sunnati sharif emasmi?$kitap$, 237) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 8, $kitap$Taskin$kitap$, $kitap$G'arbdan keladigan katta to'g'ri yo'lning to boshidagi tosh qasr ziyoratchisiz maqbaradek jimjit edi. Yashil bo'yalgan temir darvozasining tirqishiga suyangan oq soqolli, g'arib, ma'yus bir kethudo yerga, chalkash daydi izlarga qarab o'ylanardi. Qopqoqlari yopiq huvillagan derazalar ortida go'yo chuqur, eshitilmas bir motam faryodi yashiringan edi. Besh hafta oldingi mag'lubiyatning shaharni to'ldirgan yaradorlari, quyushqonsiz otlar, och xachirlar, singan aravalar, oqsoqlanayotgan askarlar, qalqonsiz otliqlar, dubulg'asiz yangicherilar, nayzasiz sipohiylar baland, oq devorlarga o'tkinchi soya qo'rqinchli tushi kabi mahzun akslarini bir lahza sudrashar, keyin titrab o'chib ketishardi.

Bu maqbarada yotgan o'lik Erzurum qo'mondoni Iskandar poshsho edi. Haftalardan beri changli tobut ichidek qorong'i xonasida tizzalarini og'ritadigan joynamozga bukilib, yolg'iz o'tirardi. Mexanik bir xotirjamlik bilan "Salovotu salom" aytib kutayotgani kechikkan Azroil edi. Mana roppa-rosa o'ttiz kun... Doim qulog'iga bir oyoq tovushi eshitilgandek bo'lar, yosh kahyosini chaqirardi:

— Fozil!

— Labbay.

— Kimdir keldimi?

— Yo'q, janob.

— ....

Sadoqatli yigit qiya ochgan eshikni yopgach, yana birdan qorong'ilashgan tobut sukunati ichida Iskandar poshsho jo'shsiz ibodatini boshlardi. Endi dunyoga oid hech qanday umidi qolmagan edi. Istagani faqat iymon salomatligi edi. To'g'ri, u qo'rqoq odam emas edi. Ammo muqarrar o'limni har kun, har soat, har daqiqa, hatto har soniya kutish... Uning jasoratini sindirgan, asablarini zaiflashtirgan edi. Ha, yo boshi kesiladi, yo bo'g'iladi! O'ylagan sari ensasida sovuq satrning aniq tegishini his qilgandek bo'lardi. Bu aniq tegish o'chayotganda ro'parasiga o'zining bo'g'ilgan xayoli kelardi; ko'zlari yorilgan, sallasi bir tomonga yumalagan, bo'yni moylangan arqon bilan siqilgan, oyog'idan kavushlari chiqqan, ipak belbog'i yechilgan, qorong'i, ko'pikli og'zidan qora tili osilgan bir jasad... Iskandar poshshoning yerda sudralgan o'ligi!

Titrar, ko'zlarini ishqalar, yana salovotu salomlarini aytishga boshlardi. Yaqin oqibatining bu jismoniy xotirasi shunchalik ravshan, shunchalik kuchli ediki... Bolaligining sof xayolotini bezagan jannat bog'larini, hur, g'ilmon to'dalarini, To'bo daraxtini, Sirot ko'prigini endi o'ylay olmasdi ham... Aqli to'xtagan edi. Asablari, miyasi juda charchagan edi. Ovqat yeya olmasdi. Bo'g'ziga qo'rg'oshindan bir musht tiqilgan edi. Faqat ba'zan suv ichardi. Tahoratini yangilash uchun turganida tizzalari bo'shashar, ko'zlarida qorong'i, qizil dog'lar uchardi. Ba'zan so'riga cho'zilib mudrasa, dahshatli, masxaraomuz tushlar bilan uyg'onardi. O'limdan keyingisi aqliga sig'mas, yo'qlik tasavvuri kabi birdan qorong'ilashardi. Eng katta haqiqat mana shu, ko'z oldidan ketmaydigan o'zining bo'g'ilgan xayoli edi! Ha, hech qanday umid, hech qanday najot umidi yo'q edi. Aybi juda katta edi. Zamonaning Sulaymoni turk bayrog'ini Vena devorlari tomon hilpiratayotganda... Jang maydonlarida birga shon qozongan ko'p safdoshlari, baxtli beylarbeyilari eng asil dushmanlarni oyoqlari ostida tiz cho'ktirayotganda, u qadrsiz bir kimsaning pistirmasiga tushib, parishon bo'lgan edi; Shohning o'g'li Ismoil Mirzo hiyla bilan Erjishga kirib, qal'ani buzgan, qal'a qo'riqchisi, podshoh shunchalik sevgan jahon pahlavoni Ibrohimning boshini kestirgan, keyin Axlat ahlini ming hiyla bilan aldab, "omonlik" bilan shaharni tark etishga chaqirgan edi. Go'yo bechoralar erkin chekinib ketishar ekan. Holbuki xoin Ismoil Mirzo ular hali qal'a darvozalaridan chiqishi bilanoq hammasini — bola-chaqa, ayol, chol... Hammasini to'g'ragan, birorta jonga ham omon bermagan edi. Bu maxluq qotilni jazolash o'rniga u xom askar parishonligi bilan o'ziga qarshi qo'yilgan pistirmaga yumalab tushgan edi. Yonidagi eng mashhur qahramonlar — Trabzon, Malatya, Bo'zo'q, Qorahisor beklari shahid bo'lgan edi. Big'a sanjoq beyi Mahmud bey kabi nozik, qadrli, shoir odam bilan o'ng va chap qanot og'alari asir tushgan, ehtimol kesib tashlangan edilar... O'zi qandaydir qutulib qolgan edi! Bu mo'jiza edi. Ammo qani edi qutulmagan bo'lsa. Kutilmagan o'limdek ahamiyatsiz nima bo'lishi mumkin? Lekin bu o'lim kutilganda qanchalik dahshatli edi!

Iskandar poshsho yana oyoq tovushlarini eshitdi:

— Fozil!

— Labbay.

— Kimdir keldimi?

Kahyo eshik tirqishidan javob berdi:

— Bir necha zobit kelibdi, janob.

— Daftardorga yubor, u bilan gaplashsin.

— Bosh ustiga, janob.

Bir oydan beri hamma narsani daftardoriga topshirib, "Bizning endi dunyo tashvishi bilan shug'ullanadigan vaqtimiz qolmadi. Tavba vaqtimiz" degan edi. Holbuki buzuq qo'shinning oziq-ovqatini, tartibini, intizomini ta'minlay olmagan daftardor yana ba'zan zobitlarni qo'mondonga yuborishga majbur bo'lardi. Xo'jayinlarining oqibatini xuddi o'zi kabi aniq umidsizlik bilan kutayotgan dargoh ahli endi uni bezovta qilmasdi. Har kim o'z boshining chorasini ko'rishga tushgan edi. Ichida Azroil kutilayotgan bu bo'sh qasrning qabr havosini hech qanday tovush buzmasdi. Vaqti-vaqti bilan esadigan salqin, g'azabli bir shamol devorlarga urilib tomlardan sizib tushar, huvillagan ayvonlarda jinlar to'p o'ynardi.

Ammo Iskandar poshsho bir kuni joynamozi ustida ikki bukilib, suluk yo'liga kirgan darvesh tavakkuli bilan muqarrar o'limini unutmoqchi bo'ldi. O'sha lahza o'tmishini esladi. Juda yoshligida Xusrav poshsho yonidagi qurolbardorligi, keyin eshikbonboshiligi, undan keyin chavushligi xayolidan o'tdi. "O'rta daftardor" bo'lganida uylangan edi. Xotini, bolalari... Bolalari hali juda kichkina edi. Hozir qayerda ekan? Nima bo'lishadi! Bir vaqtlar Van qal'asining fathida ko'rsatgan qahramonliklari bilan qanday qilib podshohning nazariga tushgan edi! Bu xavfli qal'ada amirlardan hech kim qolishga jur'at etolmasdi. O'zi istab qolgan, necha marta dushmanni tor-mor qilgan edi. Keyin qo'mondon bo'lgan Erzurum atrofida ham nomi dushmanlarini titratmasmidi? Lekin mana qandaydir bir ehtiyotsizlik qilib qo'ygan edi. Podshoh bu chegaraga yuborgan yangicherilar bilan amirlar mulozimlariga "Qishda Erzurum qal'asida ko'p odam sig'maydi" deb ruxsat bergan edi. Mirzo Ismoilning paydo bo'lishini sira o'ylamagan edi. Qo'l ostidagi askar juda oz edi. Amirlar va dargoh ahlidan boshqa askar juda oz edi. Keyin, Mirzo bilan to'qnashishdan bir kecha oldin ko'rgan o'sha tushi... Mana eslayapti; o'zi qora ot ustida tor, butazor bir yo'ldan ketayotganda oldidan bir ilon chiqqan edi. Bu ilon ayri tilini unga chiqarib, butalar orasiga qochardi. Otidan sakrab tushar, yugurar, uni ushlardi. Ammo ushlashi bilanoq qo'llari qonga belanib qolgan edi. Endi ilon-pilon yo'q edi. Ertalab yoniga kelgan amirlar va ulamolarga buni aytib bergan, biri:

— Ilon ushlash zahar ushlashdir. G'am-g'ussaning suratidir.

degan, keksa bir xo'ja ham:

— Shohning o'g'li ustingizga kelyapti shekilli. Inshoolloh, uni ushlaysiz...

deb ta'bir qilgan edi.

Mana u shu xayrli ta'birga ishonib, Mirzo uni aldash uchun oldinga surgan ikki polkini ko'rgach, sabrini, qarorini, aqlini, mulohazasini yo'qotib ularning ustiga tashlangan edi. To'g'ri, keyin orqasini qal'aga berdi. Soatlab jang qildi. Ostida o'n ikki ot o'ldi. Jang maydonida kech tushguncha, yolg'iz qolguncha urushdi. Ammo urush faqat jasoratmi? Asli tadbir kerak edi. Tadbirli, buyuk podshoh chegaraga shuncha askar tayinlagan bo'lsa, u bu ishning hikmatini tushunmay, ko'pchiligiga ruxsat berib uylariga jo'natgan edi. Aybi katta edi!.. Kechirib bo'lmaydigan darajada katta edi! Bu aybni faqat o'lim yuvishi mumkin edi...

Yana o'limini o'ylay boshladi. Ha, endi Istanbuldan chiqqan jallod bilan xosakiylar ehtimol juda yaqinlashgan bo'lsa kerak. Qazoga rozi bo'lishdan boshqa qanday chora bor edi? Sekin-asta qaddini rostladi. Ko'zlari xonasining hech yoritilmagan qorong'iligiga o'rgangan edi. Keng so'rini, burchakda turgan tahorat lagani va obdastasini ko'rardi. Deraza qopqoqlari atrofida nurdan ingichka chiziqlar yaltirardi. Turdi. Va titrab, javon tokchasidagi kichkina ko'zachadan bir necha qultum suv ichdi... Keyin so'riga cho'zildi. Kahyosini chaqirdi:

— Fozil!

— Labbay.

— Ichkariga kir.

Uzun, tor jubbali, past qalpoqli yigit kirdi:

— Marhamat, janob?

— Farmonimizni keltirayotganlarning bu yerga juda yaqinlashgani menga ma'lum bo'ldi. Sen doim yo'lga qarab tur. Kut. Yo'lda otliqlarni ko'rishing bilan darhol kelib xabar ber. Agar uxlayotgan bo'lsam, uyg'ot, tahorat olay. Namozga turay. Men tahiyyotda o'tirganimda jallod olgan buyrug'ini bajarsin. Xosakiylarga ayt. Vasiyatim shu. Men ularning hech birini ko'rmay. Tushundingmi, o'g'lim?

— Tushundim, janob.

Yigit o'ksib yig'lardi. Iskandar poshsho ko'zlarini yumdi. Kahyo tashqariga chiqqach, xonaning eski tobut sukuti tongsiz bir balo kechasidek yana qorong'ilashdi.

Bir kuni kechga yaqin bu xira qorong'ilikda Iskandar poshsho tavba-istig'for qilayotganida kahyo eshikdan ichkariga kirdi. Og'zini ocholmadi:

— ......

— Nima gap, o'g'lim?

— ......

— Ayt-chi...

— ... Kelishyapti!

Kimlar kelayotganini so'rashga hojat yo'q edi. Bilardi.

— Juda soz, dedi, vasiyatimni aynan bajar... Tag'in namozimni ko'p buzishmasin. Qanday buyruq olgan bo'lsa, bajarishsin. Men Alloh bilan birgaman.

Yigit valine'matining qo'llarini ushladi. Yig'lab o'pa boshladi:

— Menga haqqingizni halol qiling, janob.

— Halol bo'lsin, o'g'lim, inshoolloh muradingga yetasan. Endi meni gapirtirma... Qani, endi mana bu derazalarning qopqoqlarini och.

Yig'layotgan kahyo haftalab yopiq turgan qopqoqlarni ochdi. Ichkariga xom yorug'lik yopirildi. Uzoqdan, ko'targan chang-to'zonlari oldida bir to'da otliq chopib kelardi. Poshshoning zotan tahorati bor edi. Qiblaga qarab yoyilgan joynamozida oyoqqa turdi. Boshini o'ngga burdi. Ochilgan derazalarga qaradi. Bu moviy osmonni, bu oq bulutlarni endi so'nggi marta ko'rayotgan edi. Ozg'in qo'llarini quloqlariga olib bordi; dunyoga, mosivoga oid aqlida nima bo'lsa unutish uchun yana bir bor o'zini majburladi. Ichida "Alloh bilan birga bo'lay!" dedi. Suralarni o'qir, ruku'ga, sajdaga borardi. Ikki rakat o'qigandan keyin yana namozga turdi. Ham o'qir, ham istamay taqa tovushlarini, qilich sharaqlashini eshitardi.

— ... Yuqoriga chiqishyapti!

Eng yengil bir tiqirlash ham miyasida shovqinli aks-sadolar bilan kattalashardi. Kahyosining shivirlagan ovozini bir na'radek eshitdi. Vasiyatini ularga aytayotgan edi:

— Tag'in namozini buzmanglar.

— Xo'p, xo'p.

— Qanday buyruq olgan bo'lsangiz, darhol bajaring.

— Xo'p, xo'p!

— Mana shu yerda! Kelinglar...

Orqasidagi eshik ochildi. Vujudini kuydirib, tomirlaridan tez tortilayotgan butun qonining tiqilib qolgan ko'kragiga to'planganini his qildi. Bo'g'ilib qolay derdi. Nafas ololmasdi. Tahiyyotda o'tirardi. "Ashhadu allo..." derkan, tizzasi ustida toshga aylangan o'ng qo'lining ko'rsatkich barmog'ini ko'tarmoqchi bo'ldi. Shuurining so'nggi kuchini sarfladi. Ko'tarolmadi. Kuchi yo'q edi. At-tahiyyotning qolganini o'qiy olmadi. Jag'lari qulflandi. Ko'zlari qorong'ilashardi. Yuragi to'xtadi. Hatto titray olmadi. Ammo... Qani? Yana ura boshlagan yuragi bilan zaharli bir olov butun vujudiga tarqaldi. Har tomoni yonardi. Yiqilay derdi. Yiqilmasdan, so'nggi bir kuch bilan salom berdi:

— Assalomu alaykum va rahmatulloh...

Chap tomoniga ham o'girildi. Keyin hech tomonga qaramasdan ko'zlarini yumdi:

— Nega turibsizlar, qani!

deb so'nggi nafasini chiqardi.

— . . . . . . . . .

— Sizga xatti sharif bilan podshohimizning in'omlari bor, poshsham!

— . . . . . . . .

Tanimagan bir ovoz!... Boshini orqaga burib, yalang'och qilich yoki qo'lida arqon bilan qop-qora bir ifritni ko'rish o'rniga, qizil kiyimli, shol belbog'li, zarrin qalpoqli to'rtta chavushni ko'rdi. Biri quchog'ida yo'rgakdek katta, zarrin bir tugunni ushlab turardi. Ikkinchisining qo'lida oltin bir qilich... Uchinchisiga ko'z tashladi, qimmatbaho bir gurz... To'rtinchi chavush yurdi. Yoniga yaqinlashdi. Tiz cho'kdi. Qo'lida ushlab turgan qizil xaltani o'pdi. Boshiga qo'ydi. Keyin unga uzatdi. Qilich bilan arqon ko'rmagan poshsho hayron bo'lib qolgan edi. O'ziga uzatilgan xaltani xayolchan bir shoshqaloqlik bilan ilib oldi. Tez o'pdi. Boshiga qo'ydi, muhrini uzdi, ochdi. Podshohining dastxatini tanidi:

"... Ikki dunyoda yuzing yorug' bo'lsin. Shohning o'g'li askari bilan sening tenging emas edi. Biroq o'zingni ko'rsatding. Va bahodirlikda kamchilik qilmading. G'alaba va mag'lubiyat Xudoning irodasiga bog'liqdir. Ko'nglingni xush tut..."

Ko'zlariga ishonolmadi. Quvonchidan o'lay derdi. Podshoh uning eski qahramonliklarini aytar, uchragan mag'lubiyat falokati uchun taskin berar, xafa bo'lmasin deb unga bir xil'at, bir oltin qilich, bir qimmatbaho gurz in'om qilganini yozardi. Bu ulug' taskinnomani, bu adolatli, bu buyuk, bu muqaddas xatti sharifni o'qib bo'lgach, Iskandar poshsho shunchalik yengillashdiki... Patdek oyoqqa turdi. Uzun bo'yi po'lat ustundek tik edi. Sarg'aygan yonoqlari darhol qizardi. Katta moviy ko'zlarida hayot alangasi yondi. Chavushda boshqa vazirlarning ham maktublari bor edi. Ularni ham oldi. Birma-bir ochdi. Ko'z yugurtirdi. Hammasi podshohning buyrug'i bilan unga taskin berishardi. Zarrin tugunni, oltin qilichni, qimmatbaho gurzni so'ri ustiga qo'ydirdi.

Kahyosiga:

— Fozil, og'alarni bir xonaga joylashtir. Dam olishsin, ertaga ular bilan gaplashamiz, dedi.

Yergacha egilib unga salom bergan bezakli chavushlarning orqasidan kahyosi ham tashqariga chiqdi. Ikki daqiqa oldingi jonsiz Iskandar poshsho birdan tirilgan edi. Yolg'iz qolgach jilmaydi. Kerishdi. Esnadi. Sekin-asta so'ri tomon yurdi. Tugunni ochdi. Tugmalari olmosdan, og'ir, zarrin, binafsharang bir xil'at... Cho'zilib, qilichni qo'liga oldi. Dastasi bilan qini sof oltindan edi. Sug'urdi, chap qo'lining bosh barmog'i bilan tig' temirini paypasladi. Keyin boshini yorug' derazaga burdi. Ufqda, yo'lning to oxirida yarim botgan quyosh xuddi yaqinlashgan jannat eshigidek turardi. Qaradi, qaradi: bu ulug' eshik ichida xatti sharif yurishi haqida so'zlagan katta qo'shinni ingichka nayzalari, bayroqlari bilan ko'rgandek bo'ldi. Bu qo'shin mard Turon o'rtasidagi erka Eronga adolat nurlarini sochadi. Butun tuklari tikka bo'ldi. Quvonchdan, hayajondan ko'zlari yoshlandi. Mana, ertaga, shubhasiz, o'zi ham... Ular bilan birga o'zi ham, hozir qo'lida ushlab turgan mana shu oltin dastali o'tkir qilichni haq yo'lida, haqiqat yo'lida silkitadi!$kitap$, 744) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 9, $kitap$Arvohli qasr$kitap$, $kitap$Sarmet bey o'girilib, orqasidagi qorovulga:

— Mana yana bir bo'sh qasr...

dedi.

Kichkina qarag'ayzor oldida oppoq, nafis bir bino. Marmardan qurilgandek ko'zni qamashtiradigan darajada yaltirardi. Gulzorlarini yovvoyi o'tlar bosib ketgan. Bog'ining temir darvozasida katta "Ijaraga beriladi" lavhasi osilib turardi. Qorovul boshini chayqadi:

— O'ting, janob, o'ting!... U yer sizga to'g'ri kelmaydi.

— Nega, birodar?

— Hozir ko'rsatgan uyimni oling. Kichkina, lekin juda omadli. Kim yashasa, o'g'il farzand ko'radi.

— O'n ikki kishi besh xonaga qanday sig'amiz! Mana bu yerni ko'raylik, mana bu yerni... Aynan bizga mos...

Qorovul yana qat'iy ishora bilan:

— Bu yerda yashay olmaysiz, janob...

dedi.

Sarmet bey qasrdan ko'zini uzolmasdi. Har tomonida keng ayvonlari bor edi. Poydevorlariga suyanib turgandek tuyulardi. Tuxum bosib yotgan oq avstriya tovug'idek yassi edi. Yigirma yildan beri, bola-chaqali bo'lgandan beri doim shunday bir in orzu qilardi. Asabiy bir shoshqaloqlik bilan:

— Nega yashay olmaymiz? deb so'radi.

— Janob, bu qasrda pari bor.

— Qanday pari?

— Oddiy pari! Kechasi chiqadi. Uydagilarga tinchlik bermaydi.

Sarmet bey ko'zi bilan ko'rganiga, qulog'i bilan eshitganiga ishonadiganlardan emas edi. Qo'li bilan mahkam ushlab his qilmaguncha biror narsaning borligiga hukm qilmasdi. Uningcha ko'z bilan quloq bittadan yolg'on kovagi edi. Yolg'on hamisha bizga shu to'rt eshikdan kirardi. Ammo qo'l... Ammo paypaslash hech qachon aldanmasdi. Barcha xurofotlar, botil e'tiqodlar miyamizga hujum qilish uchun ko'z bilan quloqqa yugurardi. Kuldi.

— Parining bizga zarari tegmaydi!

dedi. Qorovul kufr eshitgandek Sarmet beyning yuziga qaradi.

— Har kirgan avval shunday deydi, ammo bir oy turmaydi.

— Senga nima. Qani, bu yerni aylanib ko'raylik.

— Kaliti egasida.

— Egasi kim?

— Egasi Hoji Niyoziy afandi. Mana shu yondagi qasrda yashaydigan...

— Qani, kalitni olaylik.

— Xo'p, ammo...

O'girilishdi. Quyuq daraxtlar orasidan faqat yuqori qavatining tomi ko'rinib turgan qizil oxra bilan bo'yalgan eski bir uy tomon yurishdi.

Keksa qorovul yo'lda oq qasrning tarixini qisqacha aytib berdi. O'n yildan beri bu yerga kirganlar bir oydan ortiq yashay olmagan edi. Avval pari ko'rinar, keyin katta-katta toshlar otar, nihoyat kelib oynalarni sindirar, ichkaridagilarga kechalari sira tinchlik bermasdi. Ijarachilardan ikkitasining yuragi xuruj qilgan, uchtasining asrandi qizlarini jin urgan, birining xotini qo'rquvdan olti oylik bolasini tashlab yuborgan edi. Soyasida qo'ylar o'tlayotgan gullagan bodom daraxtlari ostidan o'tishdi. Qizil qasrning yashil eshigini taqillatishdi.

Hoji Niyoziy afandi sobiq vaqf amaldori edi. Hurriyatdan keyin nafaqa bilan idoradan chiqib, uy oldi-sotdisi bilan tirikchilik qila boshlagan edi. Ammo juda halol odam edi. Yiliga balki yuzta uy sotsa ham, o'zining arvohli qasrini tashqaridan kelgan, Xaniyadan Ko'niyadan xabari yo'q biror go'l xaridorga tiqishtirmas: "Allohdan qo'rqaman, menga nima!" derdi. Qasrining arvohli ekanini sira yashirmasdi. Eshikni o'zi ochdi. Qorovul Sarmet bey uyni ko'rmoqchi ekanini aytdi:

— Juda soz, marhamat! dedi.

Oldilariga tushdi. Bog'dan o'tishdi. Hoji Niyoziy afandi ko'chada sariq jun jubbasining cho'ntagidan mis kalit chiqardi. Bog' darvozasini ochdi. Sarmet beyga:

— Bu kalit qasrni ham ochadi.

dedi. Yurishdi, bog' haqiqatan ham biroz yovvoyi edi. Qarovsizlikdan oyoq bosilmagan bir jarlikka aylangan edi. Qasr orqasidagi kichkina qarag'ayzorda ham yovvoyi bir sukunat bor edi. Qorovul qasrga kirmadi. Eshikda qoldi. Sarmet bey uy egasi bilan aylandi. Bezaklarga hech gap yo'q edi. Pastki qavat butunlay marmar edi. Sardoba, hammom, quduq, tovuqxona, otxona... Hammasi joyida edi.

— Ijarasi qancha?

— Ko'p so'ramayman. Bir yuz sakson lira. Ammo uch yilligini oldindan olaman.

— Nega?

— Qarang, beyim, nega: Dushmanlarim qasr ijarachisiz qolsin deb pari gapini chiqarishgan. Birov kirdimi, hamma tekinga pari tashviqotini boshlaydi. Nihoyat ijarachilar eshitgan yolg'onlarini ko'rdik deb o'ylashadi. Masalan, qish o'rtasida qasrni boshimga tashlab jo'nab qolishadi. Undan ham yomoni, chiqib ketganlar ham tashviqotchilarga qo'shiladi. Yana ikki yil shunday ketsa, mol-mulkimni na sota olaman, na ijarachi topa olaman.

Sarmet bey so'radi:

— Qasringiz qancha vaqt bo'sh qoldi?

— To'g'ri, shu paytgacha deyarli sira... Ammo kirgan qo'shnilarning gapiga uchadi. Uzoq turmaydi. Cho'chiydi, qochadi.

— Men cho'chimayman.

— Inshoolloh.

— Ammo uch yillikni oldindan, bu biroz og'ir...

— Nima qilay, beyim. Jonim kuygan. Agar xohlasangiz...

Sarmet beyga qasr juda yoqqan edi. Ustiga-ustak ijarasi ham arzon edi. Hozir uch xonali kulbalarning yilligiga bir yuz ellik lira so'rashardi.

O'sha kuniyoq shartnoma tuzishdi. Uch yillik ijara bo'lgan besh yuz qirq lira oldindan to'lanadigan bo'ldi. Hoji Niyoziy afandining uyidan chiqqach, Sarmet bey qorovulni chiqarib, choychaqa deb yigirma besh qurushlik qog'oz pul berdi. Qorovul:

— Pulingizga achinaman, afandi, dedi, uch yil emas, uch oy ham turolmaysiz.

— Ko'rasan.

— Ko'ramiz. Hoji afandi har kirgandan shunday uch yilligini oldindan oladi, ammo ularning birortasi bir yoz ham qololmaydi. Bergan pullari ham kuyib ketadi.

Sarmet bey bir haftadan keyin ko'p sonli oilasi bilan qasrga ko'chib keldi. U chinakam zavq ahli edi. Har kecha soz-u navo, yeyish-ichish, kayf-safo avjida bo'lardi. Doim qarindoshlaridan ayol-erkak to'rt-beshta mehmoni bo'lardi. Sarmet bey turkiyalik edi. Ammo yevropaliklarning "Kunduzi jafo, kechasi safo" qoidasini qabul qilgan edi. Bolalari maktabga borishardi. Qizlarini katta savdo uylariga kotiba qilib joylashtirgan edi. Xotini qizlar maktablarida pianino darsi berardi. Uyda ishlamaydigan faqat yetmish besh yoshli onasi edi. U ham oshxonaga, xizmatkorlarga va hokazolarga qarardi. Kechki ovqatni yarim kechaga yaqin yeyishar, ovqatdan keyin sira o'tirmay, darhol yotishardi. Oradan o'n besh kun o'tmadi. Bir kecha pastki qavatdan qichqiriq ko'tarildi. Xizmatkor Artemisiya ovozi boricha baqirib yuqoriga yugurdi. Orqada, qarag'aylar orasida oq bir narsa aylanib yurganini xabar qildi.

— Ko'zingizga shunday ko'ringan!

dedi. Ko'rgan boshqa xizmatkorlarga ham ishonishmadi. Bola-chaqa hammasi orqa xonaning ayvoniga chiqishdi. Artemisiya barmog'i bilan ko'rsatgan oq arvohni ko'rishdi. Daraxtlar ostida turar, go'yo qasrga qarardi. Sarmet bey ko'zlarini ishqaladi:

— Voy onasini! dedi, ta'sirning kuchiga qara!

Xotini, qizlari, bolalari qo'rquvdan sap-sariq bo'lib ketishdi. Katta qizi:

— Qanaqa ta'sir, otajon! Mana ro'paramizda, ko'rmayapsizmi?

dedi.

— Ko'ryapman.

— Xo'sh, unday bo'lsa ta'sir nima degani?

— Bu yerga kirganimizdan beri pari ertagidan boshqa narsa eshitdikmi? Har kelgan bir narsa aytdi. Endi biz shu ta'sir bilan hammamiz birdan yo'q bir narsani ko'ryapmiz.

— Bu mumkin emas.

— Qanday qilib mumkin emas?

Sarmet bey ko'zbo'yamachi Kazanovaning butun bir teatr tomoshabinlariga cho'ntaklaridagi soatlarini qanday noto'g'ri ko'rsatgani va hokazolarni aytib berdi. "Ko'zimiz qulog'imizdan kirgan yolg'onlarni ko'radi, dedi, ammo qo'limizni bu ko'rgan narsamizga tekkizmaymiz. Darhol yo'qoladi". Keyin o'rnidan turdi. Xotinining man qilishi va hokazolarga quloq solmadi. Qo'lini ko'rinayotgan arvohga tekkizish uchun bog'ga otildi. Qarag'aylar tomon bordi. Ammo arvoh qochdi. G'oyib bo'ldi. O'sha kecha uyda Sarmet beydan boshqa hech kim uxlay olmadi.

... Endi har kecha bu arvohni ko'rishardi. Sarmet bey qo'lini tekkizishga chiqqanda arvoh qochardi. Biroz o'rgangandek bo'lishdi. Ammo bir kecha hammasi uxlayotganda dahshatli bir silkinish qasrni joyidan qo'zg'atdi. Ayvonlarga yugurishdi. Hech narsa ko'rishmadi. Ertalab ovqat xonasining tagida katta bir tosh topishdi. Sarmet beyga onasi: "Bizni bu qasrdan chiqarmasang, senga haqqimni halol qilmayman" deya boshladi. Besh yuz qirq liraga ikki oy yashash... Bu Sarmet beyga to'g'ri keladigan narsa emas edi. Ammo kun ora kechasi katta-katta toshlar uy ahliga uyqu bermas, hammasini hayajon ichida qoldirardi. Sarmet bey har safar arvohning ustiga borar, sira qo'lini tekkiza olmasdi. Toshlar boshlanganini eshitgan qo'shnilar: "Tezroq chiqmasangiz, oynalaringizni ham sindiradi" deyishardi. Sarmet bey shartnomadagi "Chiqib ketayotganda barcha ta'mir ijarachining zimmasida" degan bandni eslab, battar g'ashi kelar, bu oyna sindirish davri boshlanishidan oldin biror chora ko'rishni o'ylardi. Asta-sekin o'zining e'tiqodi ham buzila boshladi. Nihoyat chiqishga qaror qilishdi. Ammo boshqa uy topisholmasdi. Qasr haqida yana ming xil hikoyalar eshita boshlashdi. Go'yo bu yer qadimda qabriston bo'lgan emish. Oshxona turgan joyda besh yuz yillik bir avliyo yotgan emish... Sarmet bey otilgan toshlarga, singan oynalarga qaramay, hamon pariga ishonmasdi. Bu pari doim qarag'ayzor ichiga qochar, u yerda g'oyib bo'lardi. Sarmet bey bir kuni qarag'ayzor ichiga yashirinib, birdan parining qarshisiga chiqishni yoki orqasidan sekin borib qo'lini tekkizib qo'yishni o'yladi. Uydagilardan hech biri bunga rozi bo'lmadi: "Seni o'sha yerning o'zida jin uradi!" deyishardi. Ammo Sarmet bey xavotirlangan ko'ngliga qaramay, pariga, jinga va hokazolarga sira ishonmasdi. Ertasi oqshom bog'ga bordi. Katta bir qarag'ayning pastki shoxlaridan biriga chiqdi. Kutdi, kutdi. Yarim kecha bo'ldi. Qasrdagilar ham qiziqishdan uxlay olishmasdi. Bechoralarning ayvonlarda aylanib yurganini ko'rardi. Birdan yuragi shuv etdi. Arvoh paydo bo'lgan edi.

Qo'li bilan tekkizsa soyadek uchib o'chib ketishini aniq bilsa ham, baribir Sarmet beyning tizzalari titray boshladi. Ichida: "Men qo'rqmayapman, ammo vujudim qo'rqyapti!" dedi. Sekin pastga sakradi. Arvohning orqasidan yurdi. Shaklining chiziqlari juda aniq ko'rinardi. Yaqinlashganini arvoh sira eshitmadi. Sekin qo'lini uzatdi. Oq jismga tegdi. Arvoh birdan qattiq cho'chidi. Ammo g'oyib bo'lmadi. O'girildi, Sarmet beyni ko'rib, boricha qocha boshladi.

Sarmet bey tekkanda g'oyib bo'lmagani uchun bu arvohning pari-pari emasligini darhol tushungan edi. Izidan qolmadi. Quvladi. Qarag'ayzor oxiridagi past devorga suyab qo'yilgan bir taxtaga tirmashayotganida ushlab oldi. U juda kuchli edi. Arvoh qarshilik foydasiz ekanini tushunib, tipirchilashdan to'xtadi. Sarmet bey:

— Men senga el-yurtni masxara qilishni ko'rsatib qo'yaman!

deb bechora arvohni orqalab oldi. Qasr tomon sudradi. Baqirdi:

— Chiroq olib kelinglar, basharasini ko'raylik.

— ...

Qasr ahli bog' darvozasigacha tushib kelgan edi.

— Odam ekan, la'nati! Men dunyoda jin-pin yo'q demasmidim?

Arvoh oq choyshabni boshidan sira qo'yib yubormoqchi emasdi. Sarmet bey zo'rlab tortib oldi. Soqoli mo'yloviga aralashib ketgan Hoji Niyoziy afandini ko'rib hayron qolishdi. Bechora yuzini ko'rsatmaslik uchun qo'llari bilan berkitardi. Ichidagi Sham matosidan tikilgan tungi ko'ylagining orqasi yirtilgan edi.

Sarmet bey qah-qah urib kuldi.

Qizlar, bolalar, xizmatkorlar anqayib qolishdi.

Katta xonim

— Nega Muhammad ummatini qo'rqitib telba qilyapsiz, afandi?...

dedi. Sarmet bey:

— Uning sababini men bilaman!

deb javob berdi. Keyin katta qiziga siyohdon va qalam bilan yozuv stolidagi shartnoma qog'ozini tezda olib kelishni aytdi. Hoji Niyoziy afandi qotib qolgandek so'ralgan narsalarga sira javob bermas, doim yuzini qorong'ilikka burardi. Shartnoma qog'ozi bilan siyohdon-qalam kelgach, Sarmet bey:

— Qani, ol qo'lingga qalamni!... Yuragini xuruj qildirganlaring, bolasini tushirtirganlaring uchun jazo ko'rishni istamasang, aytganimni yoz, imzo qo'y!

dedi. Hoji Niyoziy afandi mexanik bir harakat bilan qalamni ilib oldi. Sarmet bey so'zma-so'z aytganlarini ikkilanmay yozdi:

"Ijarachim Sarmet beydan qasrning olti yillik ijarasi bo'lgan bir ming sakson lirani oldindan oldim".

— Ana shunday!

— ...

Imzosini qo'ydi. Oq choyshabiga bu safar yarim o'ralgan holda, har kecha g'oyib bo'ladigan tomoniga ketdi.

Sarmet beyning ikki yildan beri qasrda yashay olayotganiga hamma hayron qoldi. Qo'shnilari Hoji Niyoziy afandiga:

— Shekilli, sening uyingning jinlari boshqa uyga ko'chibdi. Yangi ijarachingning sira chiqadiganga o'xshamaydi! deyishgan sari, avval sarg'ayar, keyin qizarar, shu javobni to'ng'illardi:

— Na tahorat, na ro'za, na namoz, na niyoz... Xotin-erkak, bola-chaqa hammasi kechqurundan tonggacha mast! Ey, ularga jin u yoqda tursin, shayton ham ko'rina olmaydi!$kitap$, 657) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 10, $kitap$Bahor va kapalaklar$kitap$, $kitap$Kichkina mehmonxonaning fes rangidagi qalin va og'ir pardali derazasidan tashqari ajoyib, yorqin bir akvarel surati kabi ko'rinardi. Tiniq moviy osmon. Gullagan daraxtlar... Chug'urlayotgan qushlar... Uxlayotgandek jim turgan dengiz... Narigi sohilda binafsha, sezilar-sezilmas tumanlar ostidagi tog'lar, bog'lar, oq sohil qasrlari... Va bularning hammasi ustida afsonaviy bir tushning havoyi haqiqatidek uchayotgan chag'alay to'dalari! Deraza oldidagi semiz kresloda juda ozg'in, juda sarg'aygan, juda keksa bir ayol o'tirardi. Bahordan va hayotdan arazlagandek orqasini tashqariga o'girgan edi. So'ngan ko'zlari burchaklardagi soyalarga qorishib ketardi. Ro'parasida, shezlongga cho'zilgan qorachadan kelgan go'zal bir qiz qora marokenga o'ralgan kitob o'qir; derazadan gul, dala hidlarini, dengiz, to'lqin shivirlarini olib kelayotgan yoqimli aprel shamoli kirardi. Bir soatdan beri ikkalasi ham jim, shunday o'tirishardi. Bu keksa buvi rosa to'qson yetti yoshda edi. Burchaklarning xira qorong'iligidan ba'zan uyg'ongandek ajraladigan ko'zlarini goh-goh ro'parasida kitob o'qiyotgan yosh qizga, nevarasining bu nevarasiga qaratardi... Birdan, uchta tishi qolgan burushiq og'zini ochdi. Esnadi. Mumiyo a'zosidek sarg'aygan, qotib qolgan qo'lini boshiga ko'tardi. Qahva rangli ro'moli ostida yanada oqroq ko'ringan sochlariga tegdi. Bir lahza o'yladi. Yana esnadi. Shekilli, uyg'onmoqchi edi. Orqasidagi ochiq derazadan kirayotgan qo'zg'atuvchi shamol uni hayajonlantirar, qushlarning quyoshli chug'urlashlari, gul va maysa hidlari xayolida uzoq, azaliy bir tong, cheksiz, rang-barang bir sahar uyg'otardi. Sekin-asta bukrisini orqaga suyadi. Qo'llarini tizzalariga qo'ydi, boshini ko'tardi. Biroz qaddini rostladi. Nevarasining nevarasiga:

— Bolam, nega jimsan? dedi. Biroz gaplashaylik.

Yosh, qorachadan kelgan qiz yangi avlodning so'nggi turk ayollariga xos, hech qachon qondirib bo'lmaydigan abadiy hijron alami bilan bulutlangan qora ko'zlarini kitobidan uzmay:

— O'qiyapman, buvijonim.

dedi. Endigina o'n sakkizga to'lgan edi. Shezlongdagi beparvo cho'zilishi unga alohida bir latofat berar, yupqa ichki yubka ostida nafis bir aniqlik bilan chizilgan sonlari yanada to'laroq, kengroq, tizzalari yanada nozikroq, mutanosibroq, etaklarining pushti va oq soyalari ichida juda sho'x, juda bedor turgan oyoqlari yanada to'laroq, yoqimliroq, tovonlari yanada kichikroq ko'rinardi. Ushlab turgan qora mukova ustida oppoq bir nur bilan yaltirayotgan yorqin, nafis va ingichka qo'llari isyonkor bir shoshqaloqlik bilan ko'ksidan otilib chiqmoqchi bo'lgandek bo'rtgan ko'kraklariga tiralib, go'yo ularni ushlab turardi. Qalin, qora sochlari g'amgin va mahzun chehrasi atrofida baxt baxsh etuvchi, o'ylantiruvchi bir zavq berayotgandek edi. Katta buvi so'radi:

— Nima o'qiyapsan, qizim?

— Bir roman.

— Nima haqida?

— Hech narsa.

Katta buvi yana o'yga cho'mdi. Ro'parasidagi, yillar oldin qarib o'lgan nevarasining bu go'zal, bu navqiron nevarasiga qarardi. Bu vujud, mana, hayotning bahori edi. Orqasidagi, o'zi ko'rishni istamagan mana bu deraza tashqarisidagi shovqinli, xushbo'y bahorga nega shunchalik begona turardi? Uni hayajonlantirgan, unga qarshilik qilib bo'lmaydigan yoshlik orzusini bergan, o'n yetti yoshli oshiqning bo'sasidek totli va qo'zg'atuvchi bo'lgan bu aprel shamoli nega qizning noma'lum motamlarini yopmas, uning lablarida ozgina tabassum, ko'zlarida ozgina shu'la uyg'otmasdi? Yana so'radi:

— Ayt, bolam. U roman nima deydi?

Yosh qiz katta ko'zlarini ko'tardi. Kitobni tizzalariga tushirdi. Nozik bir ohang bilan:

— Buvijonim, oddiy fransuzcha bir roman-da...

dedi. Ammo katta buvining qiziqishi ortgan, albatta bilmoqchi edi:

— Nomi nima?

— Désenchantées...

— Nima degani?

— "Quvonch va baxtdan mahrum ayollar" degani.

— Ular kim ekan?

— Biz... Turk ayollari...

Katta buvi o'yladi. Chap qo'li bilan qora, yaltiroq sochlarini to'g'rilayotgan nevarasining nevarasiga endi juda alamli qarardi; bu qiz xuddi katta motamlarni boshidan kechirgan, falokatlar ko'rgan bir bechoraga o'xshardi.
Sira kulmas, doim mahzun turardi. Oh, mana shu kitoblar ularni zaharlar, ularni so'litardi. Ularni bahorga, baxtga begona qilib qo'yardi. Birdan yuragida bir og'riq sezdi. Bu yosh, bu go'zal qizga achinardi. Titrayotgan qoqsuyak qo'llarini kreslosining yonlariga tiradi. G'azablangandek biroz ko'tarildi:

— Quvonchdan, baxtdan mahrum ayollar, turk ayollarimi? dedi. Yo'q, yo'q! Turk ayollari hech qachon quvonchdan, baxtdan mahrum bo'lmaganlar. Quvonch va baxtdan mahrum bo'lganlar sizlarsiz. Hozirgi ayollar... Sizlar buzildingiz. Sizlar buvilaringizga o'xshamadingiz. Oh, biz!... Yoshligimizda qanchalik baxtiyor edik. Bahor, mana shu orqamdagi bahor bizni quvonchdan telba qilardi. Endi sizlar bularni ko'rmaysiz, sizlar bu zaharli kitoblar ustiga engashasiz, qorayasiz, so'lasiz, so'lasiz, injiq, bema'ni, chidab bo'lmaydigan bir maxluqqa aylanasiz.

Yosh qiz jilmaydi. Katta buvisining bunday g'azabli ta'nalarini har doim tinglar, ba'zan u bilan bahslashardi.

— Sizlar hech o'qimasmidingiz, katta buvijonim? deb so'radi.

— O'qirdik. Olijanob va boy afandilar qizlariga forsiy o'rgatar, Jomiydan dars berdirardilar. "Tuhfai Vahbiy"ni o'qitardilar. Fuzuliyning, Boqiyning g'azallarini yod olardik. Masnaviyni tushunardik. Mukammal saj'lar, qofiyalar tuzar, erlarimiz bilan mushoira qilar, xotiramizga, zakovatimizga, nuktalarimizga ularni hayron qoldirardik. O'shanda ayol uchun eng katta maqtov: "Fozila, adiba, shoira, oqila..." edi. Endi sizlar farang murabbiyalar qo'lida o'sasiz, o'z tilingizning go'zalliklarini bilmaysiz, boshqa yurtlarning boshqa narsalarini o'rganasiz. Ularga o'xshashni istagan sari o'z o'zligingizdan uzoqlashasiz, atrofingizdan nafratlanasiz, haqiqatan ham quvonch va baxtdan mahrum qolasiz. Oh... Ot qo'lingdan u kitobni!

Qorachadan kelgan go'zal qiz yana jilmaydi:

— Mayli, katta buvijonim, dedi, bu kitobni otay. O'qimay. Keyin biz uchun abadiy va buzilmas bir zindon bo'lgan bu zerikarli uy ichida, bu mahbuslik yolg'izligida aqldan ozaymi? O'qiyman, ovunaman, ozgina tasalli topaman.

— Yo'q, qizim, o'qiysan, ammo ovuna olmaysan. Ko'zlaringni ko'rsang... Bir bulut, bir tuman ichidagidek! Battar yomonlashyapsan. Bu kitoblar hammasi zahar, hammasi qayg'u...

— Mayli, ayting-chi, o'qimasam nima qilay?

Katta buvi o'ylay boshladi; ha, nima qilsin? Endi haqiqatan ham har tomon zindonga aylangan edi. Sakson yil avvalgi hayotini birdan esladi; o'shanda erkaklardan alohida bir ayollar olami bor ediki, endi butunlay tarqab ketgan edi. Bu olam juda keng edi. Minglab ayollar bir-biri bilan gaplashar, ko'rishar, xursandchilik qilishardi. O'zlariga xos o'yin-kulgilari, zavqlari bor edi. Moda yo'q edi. Onalarining kiyimlarini qizlar kiyar, katta buvilarining taqinchoqlarini nevaralar taqardi. Zarbof kovushlar, qizil farajilar... oh, ayniqsa qizil farajilar... Bahorning yashil maysalari ustida, sayilgohlarda ayollar xuddi lola kabi yaltirardilar. Ularning orasida sira xunugi, ya'ni ozg'ini, kasalmandi yo'q edi. Erkaklar faqat o'z ayollarini bilar, ishlaridan keyin barvaqt uylariga kelishardi. Xotinlariga to'yib bo'lmaydigan ishq va muhabbat sahnalarini yaratishardi. Qiroatxonalar, gazinolar, pivoxonalar, klublar, teatrlar, kafeshantanlar, bo'ydoqxonalar, bu turk erkaklarini juftlaridan ajratadigan, bechora turk ayollarini huvillagan uylarda unutilgan bir qorovul kabi qoldiradigan bu falokat maskanlarining hech biri yo'q edi. Ayollar erlari bilan qayg'usiz yashar, keyin o'sha paytdagi oxra bo'yalgan katta uylarning katta zallarida, hovuzli, shiyponli bog'larida, polizlarda, dengiz bo'ylarida, ulkan, noyob sohil qasrlarida yig'ilib, xursandchilik qilishar, baxtiyor bo'lishardi. Qanday o'yinlar, qanday odatlar, qanday zavqlar bor ediki, bugun hammasi butunlay unutilgan edi.

Bugun farangcha o'qish, tinimsiz kiyim almashtirish, modaga ergashish telbaliklari, sovuqliklari, quruq bir kibr, ma'nosiz va noo'rin bir ustunlik da'vosidan boshqa hech narsa yo'q edi. Farangparastlik vabodek ichimizga kirgan, yuzlarimizning qizilligini, lablarimizning tabassumini o'chirgan, farajilarimizni parchalagan, kovushlarimizni otgan, barmoqlarimizni nozik marjondek yaltiratib go'zallashtiradigan xinalarimizni ham yo'q qilgan edi. Buyumlarimizni, kiyimlarimizni o'zgartirar ekan, ruhlarimizni ham o'zgartirgan edi; hamma narsa yolg'on, hamma narsa soxta, hamma narsa taqlid bo'ldi. An'analarimiz o'ldi. Baxt uzoq bir xayolga, yetib bo'lmas bir orzuga aylandi. Odatlarimiz bilan birga quvonchlarimiz ham so'ndi. Endi esankiragan va azob chekayotgan bir avlod!... Hamma narsadan nafratlanadigan, hamma narsani yomon ko'radigan, qorong'i ko'radigan, bema'ni, kasal, davolab bo'lmaydigan bir avlod... Oh, hozirgi xasta va sil muhit...

Katta buvining ko'zlari yumilardi. Sakson yil avvalgi baxtlarning bugungi iztiroblari bilan tez va to'satdan qiyoslanishi zehnida qattiq bir charchoq paydo qilar, uni hali ham yashayotganidan afsuslantirardi. Yosh va qorachadan kelgan qiz yuz yoshga kirishiga bir necha qadam qolgan bu onasining onasining onasining onasiga, bu necha qavat katta buvisiga xayolchan qarab, uning zamonidagi ayollarning baxti nima bo'lishi mumkinligini tasavvur qilardi. Ammo buni topa olmasdi:

— Jim bo'lib qoldingiz, katta buvijonim... dedi.

Keksa ayol burushiq ko'zlarini ochdi:

— Oh!... Eski kunlarni, eski baxtlarni o'ylayapman.

— Eski zamonda, sizning zamoningizda bugundan ortiq nima bor edi, buvijonim?

— Ko'p... juda ko'p narsalar...

Katta buvi butunlay qaddini rostladi. Aytadiganlarini xayolida yig'ayotgandek bir lahza o'yladi. Keyin yana boshladi. Yosh qiz uning siniq tishli og'zi ichidagi chuqur, uchli qorong'ilikka qarar, u yerdan chiqayotgan so'zlarni go'yo yanada ko'proq tomosha qilardi.

— Ha, bolam, juda ko'p narsalar bor edi. Hamma narsa biz uchun zavq, xursandchilik edi. Hamma narsa! Bolalik, maktabga borish, farajiga kirish, erga tegish, tug'ish, hatto qarish ham... Bularning hammasining marosimlari bor edi. Har bir ayolning bu davrlari boshqa ko'p ayollar uchun bir zavq, bir xursandchilik vositasi bo'lardi. Butun hayotimiz xursandchilik ichida o'tardi. Bir hafta bo'lmasdiki, bir maktabga boshlash, bir sunnat to'yi, bir to'y, bir chilla yig'ini ko'rmasak. Kiyimlarimiz, xinalarimiz ham xursandchilikka bahona bo'lardi. Maniylarimiz, qo'shiqlarimiz bor edi. Yig'ilar, o'zaro mushoira qilar, qish kechalari devonlardan fol ochardik, fasllar ham bir bayram edi. Har faslning o'ziga xos odati, o'yin-kulgisi, an'anasi bor edi. Hali hech gullamagan bir yillik atirgul butalarining tagiga kechqurun oq ko'zalar qo'yib, ichiga uzuklarimizni, angishvonalarimizni tashlar, ertasi tongda quyosh chiqayotganda maniy aytib qayta olardik. Bir-biriga o'xshamaydigan ming maniy biladigan, butun qish hammaning gapiga, bir aytganini qayta takrorlamay minglab qofiya topadigan ayollar bor edi.

Katta buvi biroz aqli zaiflashgan qariyalarning faqat jag'lariga xos o'sha charchamas g'ayrat bilan davom etar, gapini cho'zardi. O'sha paytda bir to'da qush deraza yaqinidagi bir daraxtning shoxlariga qo'ngan edi. Qattiq chug'urlashar, o'tkir qichqiriqlarini keksaning zaif va titroq ovoziga qo'shardilar:

— Ha, bolam, biz sizlarga o'xshab: "Nima qilaylik?" deb o'ylamasdik. Bunga hojat yo'q edi. Zerikish nimaligini bilmasdik. Xullas, hamma narsa kulishga, xursandchilikka bahona edi. Masalan, bahor... Oh, sizlar xonalarda qamalib o'tirasiz. Bahor keldimi, biz hammamiz bog'larga to'kilardik. Bahorning o'ziga xos o'yin-kulgilari, an'analari bor edi.

— Masalan, qanday, katta buvijonim?

— Qanday bo'lardi, bahor ham har fasl kabi xursandchilik bahonasi edi. Biz bir yillik hayotimizni bahorda fol ochib bilardik, kulardik, xursand bo'lardik, o'ynardik. Oh, o'sha fol... Juda shoirona, juda latif, juda nozik edi. Doim to'g'ri chiqardi. Hammamiz ishonardik.

— Qanday qilib?

— Bahor kelib, daraxtlar gullay, barglar yashillana, maysalar bosh ko'tara boshladimi, ko'zlarimiz endi xonalarda turolmasdi. Bog'ga yugurar, bahorning o'rtasida sayr qilardik. Birinchi ko'radigan kapalagimiz bir yillik taqdirimiz edi. Uni izlar, uni kutardik. Birinchi kapalak oq yoki pushti bo'lsin deb maniylar aytar, shoxlar ustiga oq va pushti mato parchalarini otardik. Sariq yoki qora kapalak ko'ramiz deb qo'rqar, qanchalik hayajonlarni boshdan kechirardik!

— Nega?

— Chunki kapalaklarning har birining ma'nosi bor edi. Oh, sizlar bularni bilmaysiz, bularga ishonmaysiz. Oq kapalak: baxtga, omadga... Pushti kapalak: sog'liq va salomatlikka... Sariq kapalak: qayg'uga, kasallikka... Qora kapalak: falokatga, motam va o'limga dalolat qilardi. Oq kapalak ko'rsak, o'sha yili omadimiz ochiq ekaniga, baxtiyor bo'lishimizga ishonardik... Bahor gullari ostida oq kapalak sharafiga qo'shiqlar aytardik...

Katta buvi davom etar, birinchi marta to'da holida ko'rilgan kapalaklarning umumiy ma'nolarini ham aytib berar, oq kapalak to'dalari boylikka, pushti kapalak to'dalari mo'l-ko'lchilikka, sariq kapalak to'dalari qahatchilikka; qizil kapalaklardan iborat va juda kam ko'riladigan shum to'dalar albatta qonli bir urushga, qora kapalak to'dalari esa saltanat bo'shab qolishiga, podshohning o'limiga ishora ekanini so'zlar, cho'zar, buyuk voqealardan oldin hamisha bu to'dalarni o'sha davr ayollari kuzatib, erkaklariga xabar berganlarini hikoya qilardi. Yosh va qorachadan kelgan qiz endi tinglamas; katta, qora ko'zlarini katta buvisining orqasidagi derazadan ko'rinayotgan aprel osmonining moviy va oq yorug'ligiga tikib, xayol surardi. Haqiqatan ham sakson yil avval ayollar baxtiyor bo'lishlari kerak edi. O'zlari, yangi avlod o'qigan, tushungan, erkaklarga yaqinlashgan sari ibtidoiy ayolliklaridan, urg'ochilikdan uzoqlashar, ruhlarda bir isyon, bir inqilob alangalanar, eski ayollik zavqqa, baxtga vosita deb bilgan urg'ochilik kishanlari ularga o'tdan, temirdan bir zanjirdek tuyulardi. Xususiy bir ibodatxonadek jim, noma'lum turgan uylariga zindon nazari bilan qarar, qora chodrali qalin paranjalarni ezuvchi, so'lituvchi, vahshiy, shafqatsiz qullik pardalari deb bilardilar. Ammo ular haqsizmidi? Modomiki "taraqqiyot"dan qochib bo'lmasdi; taraqqiyot esa albatta o'zgartirish, albatta eskiga o'xshamaslik edi, unday bo'lsa asrlar oldingi turk ayolligi ham ibtidoiy, xom holida qolishi mumkin emas edi. Qo'g'irchoqlikdan, go'daklikdan, beg'uborlikdan, xullas, urg'ochilikdan chiqadi, haqiqiy ayolga aylanadi, erkaklardan ustun bo'lmasa ham teng bo'ladi, butun ma'nosi bilan inson, inson bo'ladi... Katta buvisining "muqaddas tarix" hikoyalaridek g'alati vahimalar ichida cho'zilayotgan so'zlarini endi eshitmasdi. Xayolidan bir yil oldingi shovqinlari, quvonchlari, nutqlari, teatrlari, konferensiyalari bilan Mashrutiyatning e'lon qilinishi o'tar, hali ham tugamas qarsaklarni, olqish dahshatlarini eshitayotgandek bo'lardi. O'sha kunlar ular uchun qanchalik baxtli edi. Bir lahza bu qora, tor qullikdan ozod bo'lishlariga, insonlik huquqiga erishishlariga umid qilgan edilar. Oh, bu umid qanchalik tez so'ngan, so'ndirilgan; bu xayol qanday, naqadar fojiali tarzda sinib ketgan edi... O'ylar, yig'lagisi kelar, titrardi. Ammo... Ammo kelajakdan biror narsa umid qila olmasmidilar? Turk ayolligi bir kun yuksak idroki bilan, olti asrlik tasodifiy, tabiiy saralanish tufayli mo'jizaga aylangan husni bilan, zakovati bilan bir yevropalik ayol kabi insoniyat sahnasiga chiqib, ehtiromlar, sajdalar oldida yuksala olmasmidi?... Bugungi taslimlik yana qancha davom eta olardi? Katta buvi cheksiz hikoyasini davom ettirar; yosh, qorachadan kelgan qiz xayol surar, zehnida mavhum xayollarga qorishgan qovog'i soliq savollarga javob bera olmasdi. Birdan jilmaydi. Kapalaklar bilan fol ochish... Bu juda qiziq bo'lardi. Eski turk ayolligining e'tiqodlari yangi turk ayolligining taqdiriga qanday hukm chiqarardi? Qiziqardi. Cho'zilib yotgan shezlongidan qaddini rostladi. O'rnidan turdi. Katta buvi jim bo'lib qolgan edi. Nevarasining bu to'satdan turishiga hayron bo'lib qarardi. So'radi:

— Nima bo'ldi, qizim, nega turding?

Go'zal, qorachadan kelgan qiz kulib:

— Men ham bu bahor hech kapalak ko'rmadim. O'zim uchun emas, menga o'xshaganlar uchun, turk qizlari uchun, barcha turk qizlarining taqdiri uchun qarayman.

dedi, derazaga yaqinlashdi. Katta buvi titrab kreslosidan turdi.

— Ko'zlarim unchalik ko'rmaydi-yu, derdi, men ham qaray sizlar uchun...

Ikkalasi ham derazaning chetida edilar. O'ngda yosh qiz ajoyib va kelishgan qomati bilan yuksalib turar, chapda jitdakkina va bukri katta buvi chirigan bir mum bo'lagidek jim va jonsiz turardi. Tashqariga qarashardi. Butun tabiat ko'zlarni qamashtiradigan yoqimli, iliq bir yorug'lik bilan yaltirardi. Dengizga quyosh aks etib, uni boshqa olamlarga oqib ketayotgan abadiy, cheksiz bir kumush daryoga o'xshatgan edi. Daraxtlarning kichkina, to'q yashil barglari huzurdan, hayotdan titrar, yo'llarga oq gullar to'kilardi. Narigi sohil och yashil tog'lari, binafsha bog'lari, oq sohil qasrlari bilan bir sarob yurtini, bir pari poytaxtini eslatardi. Jim, qarab turishardi. Hali birorta kapalak ko'rmagan edilar. Gulzorlar ustida kichkina pashsha to'dalari ko'rinar va birdan g'oyib bo'lardi. Bitta chag'alay yaqin bir xavfdan, noma'lum bir shumlikdan qochayotgandek tez o'tar, qichqirardi. Qayerdaligi ko'rinmaydigan qushlar tinimsiz sayrar, chug'urlashlari jonli va jaranglagan bir nur yomg'iridek osmondan yog'ayotgandek tuyulardi. Yosh qiz birdan qo'lini yuragiga qo'ydi, past ovoz bilan:

— Oh, mana...

dedi. Deraza yaqinida, daraxtning gullagan shoxlari ostida bir qora kapalak uchib yurardi. Ko'rsatdi. Katta buvi qo'rqinchli va skeletga o'xshash barmog'i bilan:

— Ammo men sendan oldin anavi oqni ko'rdim.

deb marmar hovuz ustida aylanib yurgan bir kapalakni ko'rsatdi. Yosh qiz so'nggi bir zo'r bilan unga ham qaradi:

— Oh, katta buvijonim, yaxshi ko'rolmayapsiz, dedi, u oq emas, sariq kapalak...

...To'satdan ruhiga noma'lum bir alam hujum qildi, ko'zlari qorong'ilashdi. Bu yorqin va navqiron tabiat endi unga mayus ko'rinar, marmar hovuz yosh, asir bir malikaning maqbarasiga, bog'ning gulzorlari sil bo'lgan va mahbus qizlarning tashlab ketilgan gulli qabrlariga o'xshardi. Orqaga chekindi. Yana shezlongga cho'zildi. Katta buvi ham unga o'limni eslatgan bu sariq, qora kapalakli bahordan cho'chib, yana orqasini o'girgan edi. Kreslosida yumaloq bo'lib o'tirar, bukrisini yaqqol chiqarardi. Yosh qiz qo'lidan qo'ymagan qora marokenga o'ralgan kitobini ochdi, bu kitob endi qora, ulkan, o'lik bir kapalakdek uning yuzini butunlay yopardi. O'qimas, irsiy, yuqumli bir vahima bilan kapalaklar yolg'on gapirmasligiga; bechora yangi avlodning, hozirgi turk ayolligining taqdiri faqat falokat, qayg'u, o'lim ekaniga, abadiy qora kafanini yirta olmasligiga, parda ostidan qutula olmasligiga, uylarning bo'sh va huvillagan devorlari orasida noma'lum gullar kabi ochilmay so'lishiga, tug'ilmay o'lishiga ishonch hosil qilayotgandek bo'lardi... O'tmish, botil e'tiqodlar shunchalik kuchli, dahshatli ediki, butun idrok, butun ilm, butun fan, butun haqiqat ustidan g'olib kelar, o'zgarish qonunining o'sha xayoliy nazariy kuchini tubidan sindirardi. O'ylardi; ammo bu botil e'tiqodlar, bu qo'pol, o'jar, qotil o'tmishning zo'ravon hukmronligi faqat turklarga, faqat Turkiyaga xos emas edi. Bir necha hafta oldin Parijda tahsil olayotgan akasi yashayotgan uyining umumiy dasturxonida ro'za munosabati bilan go'sht va moy yo'qligini, Parijdagi oilalar orasidagi katolik telbaligining, diniy mutaassiblikning o'xshashini Sudanda, cho'llarda, qumli, chegarasiz odamxo'rlar yurtida ham topib bo'lmasligini yozgan edi... Birdan o'ziga o'xshab boshqa ufqlarni, boshqa baxtlarni, boshqa hayotlarni orzu qiladigan mahrum ayollarning romannavisi, buyuk bir g'arb yozuvchisining shogirdiga har narsaning bir chegarasi borligi haqida gapirgandan keyin: "...Ammo insonlarning hayvoniyligiga chek yo'q!" deganini esladi.

Derazadan sevgilisiga yetishmay o'lgan yosh va sil oshiqning so'nggi vido bo'sasidek mahzun va nozik bir shamol kirar, yangi qabrlar ustiga qo'yilgan yangi gulchambar hidlarini olib kelar, xonaning soyalarida ko'rinmas, motamli xayollar to'lqinlanardi...

Katta buvining ko'zlari yumilardi. Bu shum folning keksa miyasida paydo qilgan charchoq unga uyqu dorisidek ta'sir qilgan edi. Yosh qiz... Yosh, qorachadan kelgan qiz ko'zlarini kitobga tikkan, o'qimas, kitobni ushlab turgan nilufar qo'llarini isyonkor, anarxist ko'ksiga bosib, ichidan lablariga ko'tarilayotgan yurak inqilobini, bu qattiq, sababsiz o'ksikni ushlab qolishga urinardi. Xonaning uxlatuvchi soyali sukunatida go'yo bu ikki vujud eski va yangi turk ayolligining mayus, tasalli qabul qilmas ikki timsoli edi. Biri, bir asr oldingi avlodning so'nggi namunasi, hayotdan ko'ra o'limga, unutilishga tegishli bir xotira... Ikkinchisi, bugunning bir asrlik majburiy va shum taraqqiyotining, o'zgarishining nozik va qondirib bo'lmas bir guli edi. Oxir-oqibat ikkalasining taqdiri ham bu yopiq, huvillagan xona, bu ajoyib, bezakli maqbara edi. Deraza yaqiniga kelgan qush to'dasi ba'zan qattiq bir chug'urlash, yorqin bir shovqin ko'tarar, keyin jim bo'lardi. Katta buvi uxlab qoldi. Endi zaif, kuchsiz bir jon talvasasi xirillashi bilan xurrak otardi. Nevarasining nevarasi, yosh qiz, go'zal qiz, qorachadan kelgan qiz hamon o'ksigini bosar, muzlab qolgandek shezlongiga cho'zilib yotardi. Keng derazadan notekis oraliqlar bilan kirayotgan xushbo'y va gulli bahor shamolining oqimi to'satdan haligina ko'rgan qora kapalaklarini olib keldi! Bu qora kapalak yorqin, ajoyib tabiatning, gulli, mehribon bahorning jannatida do'zaxning, zulmat va jaholat vakilining qora ruhini eslatardi. Endi bu qora ruh maysa, gul hidlari bilan kelib, mana shu keng deraza oldida pitirlardi. Ichkaridagi, mustabid muhit, xoin o'tmish, zolim e'tiqodlar tug'ilmasdanoq o'ldirgan bu tirik o'liklarni, ularning abadiy sukunatini tomosha qilib huzurlanar, lazzatlanar; qayerdaligi bilinmaydigan qushlar esa shafqatsiz va kuydiruvchi bir hujumga uchragandek to'satdan bor kuchlari bilan chug'urlay boshlar, butun tabiatni qamrab olgan qattiq, fojiali chug'urlashlar bilan achchiq-achchiq faryod qilardilar.$kitap$, 1116) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 11, $kitap$Birinchi namoz$kitap$, $kitap$Oh, bu tong qanchalik sovuq edi! To'shagimning issig'ini tark etganimda, telba bo'ronlar bilan bo'kirib, tahdidli shamollar bilan oynalarni urayotgan paytda, o'tgan kechaning butun sovuqligini shimib olgan sovuq shippaklarga yalang oyoqlarimni tiqqanimda, ichimda kechadan qolgan bir junjikish titrayotganini his qildim. Xizmatkorim, albatta, uxlardi; uni bu kuydiruvchi sovuqda issiq to'shagidan turg'izishga ko'nglim bo'lmadi. Xonamning eshigini ochdim. Tashqarida kesuvchi va parchalovchi qishning yirtqich sovuqlari yuzimga va qo'llarimga shapaloq urdi. Bu shafqatsiz shapaloqlar ostida yenglarimni shimardim. Tahorat oldim. Xonamga qaytgach, yolg'onchi bir issiqlik, bir tasalli nafasidek, sochiq ostidan bilaklarimga, yuzimga, ho'l sochlarimga tegardi. Hali subhi sodiq uyg'onmagan edi. Subhi kozibning xira, qizil sukunati kechaning sovuq zulmat chodirini yirtib, o'sar va kengayardi. Derazaga suyandim. Ro'paramda, oyog'im ostidagi barcha uylar abadiy bir uyquning uyg'onib bo'lmas qora bosishlarini nihoyasiga yetkazayotgandek qotgan va jonsiz turardilar. Dengiz cheksiz bir lojuvard qotishlik bilan uxlar va tongning so'nayotgan soyalari bilan titrayotgan uzoq va tumanli sohillarga oq to'lqinlari bilan cheksiz bir ajratuvchi chiziq tortardi.

Uylar orasida kambag'al va arzimas, ammo ma'naviy bir azamat bilan osmonga ko'tarilgan Eski masjidning kichkina va qari minorasi hali bo'sh edi. Keyin... Bu azaliy lahzada, kecha oxiridagi o'sha barcha kulrang zulmatlar moviy, qizg'ish bir shaffoflikdek tomchilab ketayotganda, minoraning ayvonida yosh muazzinning zaif soyasi qimirladi. Men to'nimga butunlay o'raldim. Sovuqdan bujmaygan va o'yga botgan holda, bu malul va qoramtir koinotga qarshi unutilmas bir ilohiy xitobning xotirasidek chuqurdan aks-sado beradigan va ruhimni qo'rquv bilan titratadigan azonni tinglar ekanman, o'n besh yildan beri tura olgan bu buyuk va ruhoniyatga to'la tonglarning birinchisini o'ylardim. Oh, o'n besh yil oldin...

Hozir tasallisi muhitidan qanchalik uzoqda bo'lgan onam, dunyoda eng sevganim, dunyoda yagona sajda qilganim bu muhtaram vujud, mana, eslayapman, o'n besh yil oldin meni birinchi bomdod namoziga turg'izgan edi. Shekilli, yana shunday bir qish edi. Uning xonasiga tutash kichkina xonamdagi kichkina karavotimda uxlab yotganimda, asir va issiq bir bo'sadek peshonamni silagan nozik qo'li bilan, nozik ingichka barmoqlari bilan sochlarimni tarab:

— Qani, Umarjonim, tur, degan edi, tur, qani, bolajonim.

Men ko'zlarimni ochgan edim. Burchakdagi kichkina yozuv stolim ustida yonib turgan kichkina tungi chiroq —oh, buni unutolmayman, u mushuk boshi edi— ikki derazali xonamning oq, mushamba pardalarining qoramtirligini yoritar va yashil shishadan ko'zlari bilan qarardi.

— Ammo onajon, degan edim, hali kecha-ku...

Har doim o'padigan joyidan, chap qoshimning uchidan yana o'pib:

— Yo'q, bolajonim, soat o'n ikki, keyin vaqt o'tib ketadi...

deb qo'ltiqlarimdan ushlab turg'izdi. Ichi flanelli kichkina shippaklarimni kiyib, ko'zlarimni mushtlarim bilan ishqalab, uning orqasidan ergashdim. Qorong'i dahlizdan bir lahzada o'tib, uning xonasiga kirdik. Chordana qurib o'tirgan bir qora tanliga o'xshagan qora va past pech guvillab yonardi.

— Voy... Parvin ham turibdi-ku...

Parvin —xizmatkorimiz edi— qo'lidagi sariq obdastani pech ustidan tushirardi. Uning turishini sira xayolimga keltirmasdim. Onam degan edi:

— Parvin har tong turadi.

Men sira turmasam ham, uning har tong turishiga hayron bo'ldim. To'nimni yechishdi, yenglarimni shimarishdi, tahorat tog'orasi yonida cho'nqayib o'tirdim. Onajonim:

— Unday charchab qolasan.

deb tagimga kichkina bir kursicha qo'ydi, unga o'tirdim:

— Qani, bismillo de!..

Parvin iliq suvni qo'llarimga quyadi, onam boshimda.

— Yuzingni... Bilaklaringni, yana uch marta...

deb shivirlaydi, unutganimda:

— Voy, boshingga mash qani?

kabi eslatmalar bilan xatolarimni menga qayta takrorlatardi. Tahorat tugagach, onam bilan birga sekin ovozda namoz duolarini o'qib, bilaklarimni va yuzimni artdik, Parvin ham oyoqlarimni artdi. Va paypoqlarimni kiygizdi. Isinish uchun pech oldiga borgan edim. Orqamga o'girilganimda onamning joynamozni yozayotganini ko'rdim... Keyin boshiga yashil ro'molini o'rab, meni chaqirgan edi:

— Kel...

Bordim. Jitdakkina men, u bilan bir joynamozda, bir go'dak samimiyati va baxti bilan o'sha aziz, nozik ona vujudining yonida turdim. Ikki og'iz so'z bilan menga qiladigan ishimni, oldindan o'rgatganlarini takrorladi:

— Ikki rakat sunnat... Kecha o'rganganlaringni qo'sh, unutmadingmi?

— Yo'q...

— Qani...

U iftitoh takbirini qo'llarini yelkalariga ko'tarib ayollardek qilayotganda, men ham beixtiyor unga taqlid qilgan edim. Sunnatni tugatgandan keyin menga ko'zlarining shirin va o'tkir tabassumi bilan kulib:

— Bolam, degan edi, sen ayolmisan? Ayollar shunday boshlaydi, sen erkaksan, qo'llaringni quloqlaringga ko'tarasan.

Va issiq qo'llari bilan mening kichkina qo'llarimni quloqlarimga ko'tarib:

— Mana shunday...

deb erkaklar iftitohini o'rgatdi. Men ham takbirni shunday olib, onamdan farqimni, nega erkak ekanimni, erkaklik nimaligini, erkak bo'lish faqat kichkina qizlarni urish va ularga hukmronlik qilishdan boshqa farqlari ham bo'lishi kerakligini o'ylab namozni tugatdim.

Duo qilayotganda so'radim:

— Qanday duo qilay, ona?

U duo qilar va lablari qimirlagan sari ro'moli ham titrayotgandek bo'lardi. Boshini qimirlatdi, duosini tugatgandan keyin, hali ham yodimda:

— Avvalo musulmon bo'lganim uchun, ey vujudi vojib bo'lgan Rabbim, senga hamd aytaman, de... Keyin vatanimizning dushmanlarini parishon qilishingni sendan iltijo qilaman, de... Keyin barcha azob chekayotgan, kasal bo'lgan, falokatga uchragan, kambag'al musulmonlarning salomatligi va sog'lig'ini sendan tilayman, de... O'zing uchun, o'zing yaxshi bo'lishing va shaytonning yolg'onlariga aldanmasliging uchun duo qil!

degan edi. Men bu oddiy va turkcha duoni, onamning javonida bir-birining ustida turgan va titkilashim "duo kitoblari, aslo tegma!" ogohlantirishi bilan doim man qilinadigan, titilib ketgan, arabcha, harakatli kitoblarni eslab, ichimda aytdim, fotiha...

Onam joynamozni yig'ishtirib, menga uxlaymanmi-yo'qmi deb so'radi; uyqum bormidi? Buni bilmasdim... Javob bermadim.

— Unday bo'lsa, qani, borib kitobingni olib kel, darsingni tinglaylik.

— Xo'p.

Endi qoramtir va tutundek bir yorug'lik bilan nurlangan dahlizdan tez o'tdim. Xonamning pardalari biroz oqargan, kichkina tungi chiroqning yashil ko'zlari so'nib, ikki qora nuqtadek qolgan edi; go'yo kechalari unga qarab uxlaydigan bu mushuk boshi o'lgan, hayotni tark etgan edi. Yozuv stolim ustida ochiq turgan kitobimni ilib oldim, onamning yoniga yugurdim, birorta ham xatom chiqmadi. Onam kechalari derdi:

— Yotishdan oldin darsingni uch marta o'qi, bolam, uxlayotganingda farishtalar senga uni o'rgatadi.

O'sha farishtalar bu kecha ham uyqumda menga darsimni o'rgatgan edilar. Onam mehribon ofarinlar bilan sochlarimni siladi. Va:

— Hali maktabga ko'p vaqt bor.

deb meni o'z to'shagiga yotqizdi. Uyqum yo'q edi, onamga qarardim. Boshida yashil ro'moli, bu nurli zulmat ichida bir xayoldek harakat qilib, Qur'onini oldi va deraza chetidagi keng supaga o'tirib, titroq va nozik ovozi bilan tilovat qila boshladi. Ruhimda she'riy bir ingrash aks-sadosini qoldirgan bu go'zal ovozni tinglab... Katta, yashil ro'mol ostida, xuddi o'lgan bir opamga o'xshagan go'zal va iffatli chehrasini ko'rib... Va sekin-sekin chayqalayotgan boshining munojotdagi yengil ohangini tomosha qilib, mudray boshladim. Pardalar ostidan ko'rinayotgan tutunli osmon tobora yorishar, kechikkan bir necha yulduz to'q lojuvard atlas ustiga tushgan moviy va noyob olmoslardek yaltirar, so'nggi moviy shu'lalarini taratib porlardilar. Onamni bir farishtaga o'xshatardim. Bu xayol bilan farishtalarni o'ylab... Qur'on o'qiyotgan onamning hozir atrofiga yig'ilishi kerak bo'lgan farishtalarni ko'rayotgandek bo'lib mudrardim. Yuzimning ustida, oxiratda atirgullar unib chiqadigan va do'zaxga kiradigan bo'lsam aslo kuymaydigan chap qoshimning uchida shirin bir junjikish sezar, keyin onamning nurli bir nilufar yorug'ligi bilan porlayotgan lablarining qimirlashiga qarab.... O'sha ko'rinmas farishta qanotlarining sochlarimga, onamning hozir Qur'on ushlab turgan ingichka barmoqlari bilan silagan sariq va qalin sochlarimga tegayotganini his qilgandek bo'lar va mudrardim.

Oh, o'n besh yil oldingi bolalik va hozirgi men... Ta'msiz, quvonchsiz, mehrsiz, ishqsiz va hayajonsiz, hamma narsasiz, bo'sh bir hechdan ham bo'shroq o'tayotgan charchoqqa to'la bu dunyo hayoti... Endi iflos orzular bilan, hirslar bilan, aslida qadrsiz bo'lgan yetib bo'lmas istaklar bilan, xullas, bularning hammasining hayratomuz bir xulosasi bo'lgan o'sha sababsiz va chidab bo'lmas beqarorliklar bilan yaralangan ruhim, yaralangan qalbim va ma'naviyatim... Endi, xuddi shu kecha ko'rilgandek, o'n besh soniya oldin ko'rilgan ruhoniy va qimmatbaho bir tushdek baxtlari unutilmaydigan, o'zi ham g'avg'oli va ziyonli bir tush bo'lgan bu foniy umr ichida yolg'iz qora bosish bo'lmagan bolalik va uning xotiralari... Endi o'ylaymanki, hayotda bu bezovta va shafqatsiz o'tmishlarning yo'qlikka o'tib ketishidan paydo bo'lgan naqadar g'alati bir hechlik, naqadar zavolparast va xayolga to'la bir behudalik, naqadar mavhum, naqadar sirli bir tezlik bor!...$kitap$, 483) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 12, $kitap$Qurbaqa duosi$kitap$, $kitap$Viloyat olami... Ya'ni Istanbuldan tashqaridagi hayot, qanchalik yoqimli! Buni faqat yashagan biladi. Bir tomonda ashroflar, ulamolar va hokazo! Boshqa tomonda amaldorlar, zobitlar, muallimlar... Keyin qasabaning yer-mulk egasi bo'lgan mahalliy aholisi... Har bir tabaqaning, har bir guruhning alohida qahvaxonasi, alohida ermagi, alohida zavqi bor. "Tabaqalararo" deyish mumkin bo'lgan yagona odam tumanning shahar shifokoridir. U doim hamma bilan gaplashadi, hamma bilan birga bo'ladi. Muallimlar, amaldorlar, zobitlar o'tiradigan qahvaxonalarga kiradi. Dorixona esa ashroflarning klubidir. Katta martabali amaldorlar ham u yerga kirib o'tishadi. Advokat idoralari ham ma'lum darajada dorixonaga o'xshaydi.

Xullas, viloyat o'z-o'zicha juda yoqimli bir olam. Yetti, sakkiz, balki to'qqiz yil bo'ldi, men ham Istanbulga unchalik uzoq bo'lmagan bir qasabada o'rta maktab muallimi edim. O'z-o'zicha bir olam bo'lgan viloyatda maktab ham boshqa bir olamdir. Deyarli olam ichida bir olam! Dasturlari, maqsadlari bir-biriga zid; to'rt-besh maktab yetishtirgan qari, yosh, aqlli, ahmoq, ezma, kamgap yigirma xil odam: mudir, muovin, muallimlar, yordamchilar... Ma'muriyat xodimlari... Avvalgi zamondan qolgan, bir tomonida quyosh botayotganda boshqa tomonida chiqadigan o'sha eski, ulkan imperiyamizning eng uzoq burchaklaridan kelgan yotoqxonali talabalar... Har irqdan, har zotdan —tillaridan boshqa hech narsasi turklashmagan— bir to'da bola... Ammo, shunchalik yaqqol ziddiyatlar orasida bu qanday samimiy hamohanglik edi! Mutaassiblar, qoloqlar, liberallar, keyin hech qanday aniq kasbi, mashrabi bo'lmaganlar bir-biri bilan aka-uka kabi yashardilar. Bir riyoziyot muallimi bor ediki, haddan tashqari ochiq fikrli edi. Tabiat muallimi hammamizga qora jaholat nazari bilan qarab, ich-ichidan achinadigan jiddiy bir yigit edi. Men adabiyot muallimi edim. Fransuz tili muallimi bir yahudiy edi. Navbatchi bo'lgan paytlarda, kechki mutolaa soatida bolalar undan so'ragan so'zlarni lotin harflari bilan cho'ntak daftarchasiga yozar, ertasi kuni ma'nolarini mendan bilib olardi. Bir marta bechoradan "jazbai Rahmon" — Rahmonning jazbasi nima degani ekanini so'rashibdi. Yaxshi eshitmay, daftariga "jazvai Rahmon" — Rahmonning qahvadoni deb yozibdi. Muallimlar xonasida meni ushlab oldi:

— Rahmonning qahvadoni nima degani?

dedi.

— Unaqa narsa bo'lmaydi!

deb kuldim, u qattiq turib oldi. O'zidan so'ragan talabani toptirdi. Kitobni ochdik. Noto'g'ri tushungani ma'lum bo'lgach, bu oramizda bir masxara mavzusi bo'ldi. Bechoraning nomi "Rahmonning qahvadoni" bo'lib qoldi-ketdi.

Ayniqsa mudir... Men dunyoda bunchalik tartibparast, qonunparast, uslubparast odamni ko'rmaganman. Birinchidan, qo'l ostidagilarning hech biri bilan shaxsiy munosabatda bo'lmas; maktab hay'atidan tashqarida xuddi afsonaviy bir ma'buddek alohida yashardi. Oramizda laqabi "xususida" edi. Juda katta ahamiyat beradigan majlis kunlarida, xonasida yig'ilganimizda, hech birimizga og'iz ochirmas, hammamizga "xususida, xususida, xususida" deb alohida bitiklar yozdirar, qanday masala bo'lmasin, bir xil so'zlar bilan, bir xil jumlalarning oxiriga o'sha mashhur "xususida"ni qo'shib biror narsa yozdirgach, hal qildim deb o'ylardi.

Hamkasblarim ichida eng yaxshi ko'rganim diniy fanlar muallimi Bohir afandi edi. Madrasadan keyin dorulfununni ham tugatgan edi. Yoshi ellikka yaqinlashib qolgan edi. Fikrida qat'iy, so'zamol, ziyrak, g'alati, quvnoq bir odam edi. Men bilan do'stligining sababi tarbiya haqidagi fikrlarimizning bir xilligi edi. Chunki men har qancha millatparvar bir liberal bo'lsam ham, "tarbiya" doim "konservativ" bo'lishi kerakligiga ishonaman. Ijtimoiy inqilobning joyi maktab emas, hayotdir. Muallimlarning vazifasi bolalarga eski hayotning tarbiyasini mustahkamlashdir. U ham mana mendek o'ylagani uchun, majlislarda ikkimiz tarafdorlarimiz bilan bir kuch tashkil etar, liberallarga, yangi zamonaviy tarbiya tarafdorlariga og'iz ochtirmasdik. Bohir hojining eng mahliyo bo'lganim jihatlari jonliligi va "mabniy alayh, mabniy bih, mabniy lah" kabi iboralari edi. Janjallashayotgandek gapirar, so'zlariga go'yo musht shaklida vujud bermoqchidek o'ng qo'lini —bir Qorako'z chaqqonligi bilan— silkitardi. Uning yagona kamchiligi qalyoni edi. Bunga shunchalik mubtalo ediki, qahvaxonada, maktabda kuniga o'nta chekmasa turolmasdi. Qalyon-da bu... Sigaret-pigaretga o'xshagan narsa emas. Hangomali... Mudirdan, nozirlardan yashirish kerak... Bir kuni qahvaxonamizda o'tirib, ko'chma qalyon shaklini o'ylab topmoqchi bo'ldik. Masalan, chekib bo'lgach, usti olinsa, grafinga o'xshasa, lulasi cho'ntakka sig'sa... Bohir hoji:

— Naychasi-chi?

derdi.

— Jubbaning ostidan, beliga o'raysan.

— Sinadi.

— Fesingning ichiga chambarak qilib solasan...

— Sig'maydi...

Shunday gaplashib turganimizda ichkariga shahar shifokori kirganini ko'rdik. Oldimizga keldi, salomlashdik. O'tirdi. Juma kuni Bektoshiylar xonaqohiga borisharkan. Qo'zi go'shti, soz, ozgina may ham bor ekan. Bizni ham taklif qildi.

Men:

— Borolmaymiz!...

dedim. Biz muallim edik. Unday sozli, so'zli, ichkilikli majlislarga kira olmasdik. Shifokor qattiq turib oldi: "Siz ichmaysiz. Quloqlaringizni berkitasiz. Ko'zlaringizni bog'laysiz" derdi. Aslida hamkasblardan bir nechasi rozi bo'lgan ekan... Bohir hoji:

— Qalyonimni olib borsangiz, boraman.

dedi. Shifokor:

— Olib boramiz. Vallohi, o'zim olib boraman, hojim!

deb qasam ichdi.

Qanday quvnoq, qanday dilkash bir yigit edi. Deyarli qasabaning jonli bir xursandchiligi edi. Bemorlar dorisidan ko'ra uning so'zlaridan ko'proq shifo topardilar.

Juma kuni to'p-to'p bo'lib Bektoshiylar xonaqohiga bordik. Bu yer eski baxtli zamonlarda yangiligicha qolgan bir jannatning xayoliga o'xshardi. Go'yo tarix degan bo'ronning shamollari bu asriy chinorlar orasidan, oq, xilvat binoning sokin tomi ustidan sira o'tmagan edi. Atrofida qirg'oqlari bo'lmasa, tabiiy ko'l deb o'ylanadigan darajada katta hovuz zumrad soyalar ichida nilufar tushlarini ochib, uxlardi. Darveshlar yoygan bo'yralarga yonboshladik. Telegrafchi udini, tapu amaldori qonunini oldi. Skripkachi Aleko ham kelgan edi. Soz boshlandi. Shifokor: "Soqiy menman!" deb hammaga tutar, Bohir hojining oldida to'xtab qolardi:

— Mana, mening qalyonim bor-ku?

— Bir ho'plam?

— Umrimda og'zimga bir tomchi olmaganman.

— Bir ho'plam ol, chayqa, keyin tupur.

— Nima foydasi bor?

— Vallohi, chirishga qarshi doridir.

Bohir hoji bunday majlislarda qora mutaassib bo'lib ko'rinishni istamasdi. Og'ziga bir qadah aroq oldi. Ammo shifokor hojini qitiqladi. Bir necha tomchi yuttirib yubordi. Yutganini inkor etsa ham, bu bir necha tomchi unga bir necha xum quvonch berdi. Kulardik. Xursandchilik qilardik. Ammo boshimiz qozondek edi! Bu yashil jannatda to'xtovsiz bir do'zax shovqini bor edi: ulkan hovuz ichida balki bir million qurbaqa... Bor ovozlari bilan baqirishardi. Shunchalikki, deyarli bir-birimizning gapimizni eshitolmasdik.

Shifokor:

— Voy onasini!... dedi, bularni qanday jim qilish kerak? Quloqlarimiz yorilib ketadi.

Darveshlar:

— Nima qilsangiz ham jim qilolmaysiz.

derdilar. Bohir hojidan boshqa hammamiz turdik. Chunki chidab bo'ladigan shovqin emas edi. Tosh, tuproq, qo'limizga nima ilinsa, hovuzga ota boshladik. Qurbaqalar bu tajovuzimizdan g'azablangandek battar baqira boshladilar. Shifokor gazetalarni yoqdi. Qo'rqib qochsin deb ularning ustiga otdi. Yo'q, yo'q... Nima qilsak ham jim bo'lishmas, battar avjiga chiqishardi. Sozni eshitib bo'lmasdi. Oramizdan biri:

— Bu yerdan qochishdan boshqa chora yo'q!

dedi.

— Qayerga boramiz?

— Hovuzdan uzoqroq bir joyga...

Biz shunday hijrat muzokarasi qilayotganimizda qalyonining boshida unutib qo'ygan Bohir hojining:

— Istasam, men ularni bir zumda jim qilaman.

deganini eshitdik.

— Qanday qilib?

— Dam solaman.

— Xo'sh?..

— Darrov jim bo'lishadi.

Shovqindan kayfiyatimiz buzilgan bo'lsa ham, hammamiz yana kuldik. Shifokor: "Bu qurbaqalar shaqiqa emas-ku, bir dam bilan to'xtasa; bular bosh balosi!" derdi. Ammo Bohir hoji yana g'azablangan bir Qorako'z shijoati bilan mushtini silkitar, hammamizning e'tiqodsizligimizni so'kardi. Bir tomonda uning baqirig'i, bir tomonda bir million qurbaqa ko'targan qiyomat... Xullas, bir to'polon edi. Majlisning quvonchi qolmagan edi. Bohir hoji:

— Hamma joyiga o'tirsin, dedi, men hovuzning chetiga boray, dam solay. Jim bo'lmasalar, yuzimga tupuringlar...

— Qani, qani, unday bo'lsa, hoji...

— ......

Ishonmasdik, ammo "bir kulgi chiqar" degan umid bilan joylarimizga o'tirdik. Hoji turdi. Qalyonini qo'liga oldi. Hovuzning chetiga bordi. Orqasini biz tomonga o'girgan edi. Suvlarga qarab puflayotganini ko'rdik. Bir daqiqa o'tmadi. Qurbaqalar birdan jim bo'lib qolgan edi. Ulkan hovuzdan bir chiq etgan ovoz ham chiqmasdi. Hayron qoldik. U mushtini siqib, g'olibona qaytib keldi.

— Xudo haqqi, nima qilding!

deganlarga:

— Ko'rmadingizmi? Ko'zlaringizga ham ishonmaysizmi, dam soldim.

deb javob berdi.

Yarim soat o'tgach, qurbaqalar yana qurillay boshladilar. Endi qo'rqmasdik. Bohir hoji turib hovuzning chetiga borar, bir dam bilan yana hammasini jim qilardi. Ketayotganda sevimli qalyonini "mastsizlar, sindirib qo'yasizlar" deb bizning yonimizda qoldirmasdi. Kechgacha xursandchilik qildik. Bohir hojining damiga hatto skripkachi Aleko ham ishondi. Shifokor ishonolmas, ammo ko'zi bilan ko'rgan natijani inkor etishga ham jur'at qilolmasdi. Mahalliy amaldorlar hayratdan aroqni ham davom ettira olmagan edilar. Bektoshiy darveshlar xayolchan holda dam sohibiga qarar, kim bilsin xayollaridan nimalar o'tardi.

Ertasi oqshom qahvaxonada Bohir hoji bilan yonma-yon o'tirib Istanbul gazetalarini o'qirdik. Men o'qiganimni tushunmas, uning Bektoshiylar xonaqohida buyruq bergandek qurbaqalarni qanday jim qilganini o'ylardim. To'g'ridan-to'g'ri o'zidan so'rasam, aminmanki, yana "Ko'zlaringga ham ishonmaysanmi! Dam soldim, ko'r edingmi?" der, meni ham qurbaqalar kabi jim qilardi. Ammo men go'l emas edim. Unga xayolan ilmiy bir pistirma qurdim. Avval gazetalarni qo'ydirdim. Juda yoqimli bir ruhshunoslik bahsini ochdim. Bunday narsalarga juda qiziqardi. Hayvonlarda ruh yo'qligini, maxluqotlar ma'naviyatdan tashqarida xuddi o'simliklar kabi yashashini aytib berardim.

— Men ham shu fikrdaman.

dedi.

— Yo'q, yolg'on gapiryapsan.

dedim.

— Vallohi...

— Yo'q, yolg'on...

— Qayerdan bilasan?

— Chunki sen qurbaqalarga dam solding. Demak, hayvonlarning ma'naviyatdan tashqarida yashashini bilmaysan.

Qo'llarini stol ustidan tortdi. Orqasiga suyandi, jim qoldi. Ko'zlarimga tik qaradi. Pastga tupursa soqoli, yuqoriga tupursa mo'ylovi edi. Shunday bir holatga solib qo'ygan edimki... Qalin qoshlarini chimirdi:

— Men qurbaqalarga dam solmadim!

dedi.

— Unda ularni qanday jim qilding?

— ....

Og'zini ocholmasdi. Yomon qisilib qolgan edi. O'zicha, yo jaholatini tan oladi, yo haqiqatni aytadi.

— Unday bo'lsa ayt, nima qilding-ki, qurbaqalar jim bo'ldi?

— Haligi, jonim... Ahmoqmisan? Dam-pam bo'ladimi?.. Haligi qildim...

— Nima qilding?

— Qalyonning naychasini osiltirib qo'ydim...

— Xo'sh?..

— Qurbaqalar uni ilon deb o'ylashdi. Darrov tubiga qochishdi.

...Ammo viloyat hayotining bir xususiyati ham sir saqlashdir.

Bohir hoji: "Sodda odamlarning e'tiqodlarini buzmaslik kerak. Ularga ilmiy haqiqatlarning keragi yo'q. Tag'in naychani qurbaqalarga ko'rsatganimni hech kimga aytma! Mayli, dam soldi deb bilishsin" dedi.

Men bu sirni og'zimdan sira chiqarmadim. Butun qasaba ahli hojining dam karomatini eshitdi. Hatto bektoshiylar ham bunga guvoh edilar. Hatto shifokorning shubhalari ham sekin-asta bo'shashdi, erib ketdi. Bohir hojining bir puflashda qurbaqalarni jim qilgani haqida gap ketganda, bechora boshini egib:

— Dunyoda qancha noma'lum narsa bor. Ilmimiz bu noma'lumning yuz milliondan biri ham emas!..

der, o'sha har doimgi sho'x qahqahasini ota olmasdi...$kitap$, 604) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 13, $kitap$Yolg'iz Efe$kitap$, $kitap$Tongdan beri yurardik. Yiqilib-turib o'tayotgan tik echki so'qmoqlarimiz ba'zan sel jarliklari ichida yo'qolar, ba'zan qalin butazorlardan ajralib, tubida uchli-uchli qarag'ay uchlari ko'rinadigan qorong'i chuqurliklarga burilardi. Ayiq oviga ketayotgan edik. Yo'lboshchim Qumdara qishlog'ining eng mashhur merganlaridan edi. Birga chiqadigan baland o'rmonli tog'larimizdan hali juda uzoqda edik. Goh-goh mayda yomg'ir sepalardi. Quyosh yo'q edi. Cheksiz binafsha bir gumbazni eslatadigan tutunli osmondan abadiyatning o'tgan soatlarini eslatuvchi g'amgin kakku ovozlari aks etardi. Endi rosa charchagan edim. Yelkamdagi martin miltig'i tobora og'irlashardi.

— Biroz dam olsak, dedim.

Yo'lboshchim kuldi. Uning oq oralagan, dumaloq soqolli quvnoq yuzi pushtilashdi:

— Holdan toydingmi? deb so'radi.

Orqasida qo'shotar miltig'i va uch kunlik yeguliklarimizdan tashqari mening kigiz yopinchig'imni ham ko'tarib ketayotgan bu baquvvat qishloqiga charchaganimni aytmadim.

— Qani, ozgina g'ayrat! Jar boshiga chiqib olaylik, u yog'idan Oqqovuqqacha yo'l yaxshi, dedi.

— ...

Yana yarim soat tirmashdik. Oyoqlarimiz ostidan mayda toshlar, ohakli tuproqlar to'kilardi.

Juda katta bir qarag'ay daraxti yoniga kelganimizda yo'lboshchim:

— Mana, jar boshi! dedi.

Yerlar loy edi. Sevalayotgan yomg'irning shoxlarga urilayotgan tomchilari chuqur bir shivir chiqarardi. Men darrov cho'kdim. Qarag'ayning yo'g'on tanasiga orqamni suyadim. Cho'ntagimdan qutimni chiqardim. Orqasidan yukini tushirgan keksa ovchiga uzatdim:

— Qani, bir sigaret chek-chi!

Og'ir bir qiyofa bilan:

— Bu yerda tamaki chekilmaydi, dedi.

So'radim:

— Nega? Namozgohmi bu yer?

— Yo'q!

— Unda nima?...

Boshini chayqadi. Sir aytayotgandek sekingina:

— Bu yer Yolg'iz Efening "sirga aylangan" joyi, dedi.

Salqin bir shamol yomg'irning shivirini ko'paytirib esar, ustimizda qora chodirdek yoyilgan qarag'ay shoxlarini titratardi. Anadoluning bu qoyali ufqli, bu bo'm-bo'sh, bu toshloq, bu dahshatli tomoni, Bo'zdog'ga boradigan bu xilvat yo'l qadimdan qaroqchilar qo'nadigan joy edi; buni bilmasdim. Men xilvat bir dovonning yashirin bir burchagida uxlab yotgan kichkina qishloqda tug'ildim. Gar Alining, Go'ro'g'lining, Devalining, Jallovning rivoyatlari ichida o'sdim. Bilmadim, shuning uchunmi, qaroqchi hikoyalarini tinglashni juda yaxshi ko'raman.
Qutimni cho'ntagimga soldim.

— Aytib ber, ota, bu Yolg'iz Efe kim? Qanday qilib sirga aylandi? dedim.

Keksa ovchi xaltasining yoniga chordana qurib o'tirdi, qo'shotarini quchog'iga ko'ndalang qo'ydi, katta qo'ng'ir ko'zlari bilan tik jarning o'tkir chetiga, ro'paradagi yomg'irdan ho'llanib to'q qon rangiga kirgan chuqur granit qoyalarga qaradi, qaradi. Keyin menga o'girildi:

— Aytib beray. Men hozir ellikdan oshdim. O'shanda juda kichkina edim. Uni ko'rgan ayollardan eshitganman. O'zi hech qachon erkakka ko'rinmasdi.

— Nega ko'rinmasdi?

— Chunki qiz edi.

— Qiz edimi?

— Ha.

Hayratim behuda ketdi. O'tmishni sevadigan, barcha mo'jizalarni o'tmishda deb biladigan, o'tmishni muqaddas sanaydigan har bir keksa qishloqi kabi beg'ubor bir ishtiyoq bilan hikoyasini davom ettirdi:

"Tog'ga chiqqanida hali o'n olti yoshda ekan. Otasi yoshligida bizning qishloqqa ko'chib kelgan, qizidan boshqa hech kimi yo'q ekan.

"Bu odam bir kuni qandaydir Esao'g'lining fermasi yonidan o'tadi. U yerdagi begona qo'riqchilardan birida haqi bor ekan, uni so'raydi. Berishmaydi. U ham shekilli bir yomon gap aytadi. Darrov bechorani o'ldirishadi. Qizi eshitgach, otasining jasadi oldiga boradi. Yig'lamaydi, nola qilmaydi. Kim otganini bilib oladi. Keyin tuman markaziga kelib, hukumatga yuguradi. "Otamni otgan falonchi, ushlanglar!" deydi. Hech kim e'tibor bermaydi. Qiz qishloqqa qaytmaydi. O'shanda qayerdan kelgani, qayerlik ekani noma'lum bir mast jandarm leytenanti bor ekan, Esao'g'lining oshnasi ekan. Qiz har kuni uni to'xtatib: "Otamni otganni hali ham ushlamaysanmi?" deb so'raydi. Bir kuni bu mast qizchaga g'azablanadi, og'zini buzadi: "Hoy, buzuq, yana bu yerga kelsang, kallangni sindiraman!" deydi. Qiz qo'rqmaydi, jandarmlar oldida unga: "Mana, bular ham guvoh bo'lsin, sen bugun otamni otganni ushlamasang, men seni o'ldiraman!" deydi. Jandarm leytenanti bu gapdan butunlay g'azabga minadi, sakrab turadi, Yo'rukning qizini rosa do'pposlaydi, jandarmlarga ko'chaga ottiradi.
Qiz bir muddat ko'rinmay ketadi...

"Bir kuni mast leytenant Esao'g'li bergan bir ziyofatga ketayotganda boshiga o'q tegadi, o'sha yerning o'zida jon beradi. Otganni qidirishadi, topisholmaydi. "Yo'rukning qizi otdi" degan gap chiqadi. Ammo bunga hech kim ishonmaydi. Hamma uni Izmirga birovning qo'liga asrandi bo'lib ketgan deb o'ylaydi. Ammo bir hafta o'tmay, Yo'rukni o'ldirgan qo'riqchi ham otiladi. Biroz o'tib hukumatga Yo'rukning da'vosini yopdirib yuborgan ferma egasi Esao'g'lining bo'g'izlangan jasadini uzumzordagi to'shagida topishadi. Qasabalik og'alarning fermalariga qo'riqchi, yilqiboqar, cho'pon bo'lib kelib, qurolsiz aholi orasida miltiq bilan yuradigan qancha begona bo'lsa, sekin-asta hammasi otila boshlaydi. Ish shu darajaga yetadiki, begonalar yolg'iz dalaga chiqolmay qoladi. Nihoyat to'da-to'da bo'lib bu yerlarni tashlab, o'z yurtlariga qaytishadi. Zolim jandarmlarni, qishloqini talaydigan amaldorlarni, dehqonni aldaydigan firibgarlarni sira ko'rinmay o'ldiradigan bu efe kimligi bir muddat aniqlanmaydi.

"Bu efe yolg'iz. Yoniga xizmatkor-pizmatkor olmaydi. Murojaat qilganlarni qaytarib yuboradi. Mana shuning uchun qishloqilar unga "Yolg'iz Efe" deydilar. Rosa o'n besh yil Yolg'iz Efening yuzini ayollardan boshqa hech kim ko'rolmaydi. Tog'da erkak bilan uchrashib qolsa, uzoqdan "Ko'zingni yum!" deb baqirarkan, keyin yoniga kelarkan. Kim ko'zini ochsa, darrov o'ldirarkan; ko'zini ochmagan erkakdan: "Sizlarga zulm qilayotgan kim? Pora oladigan amaldoringiz bormi?" deb so'rarkan. Uning qo'rquvidan tumanda hech kim yomonlik qilolmas ekan. Boylarga, ayollarga xabar yuborib: "Falon kambag'alga yordam beringlar. Falon yetimni uylantiringlar. Falon ko'prikni quringlar. Falon qishloqda bir maktab ochinglar" kabi buyruqlar berarkan. Yana juda taqvodor ekan. Mening xolam bir kuni o'tindan qaytayotganda uni ko'ribdi. Aytib berardi. Boshiga yashil joynamoz ro'moli o'ralgan ekan. Egnida erkak kiyimi bor ekan, yonbag'irda namoz o'qiyotgan ekan, paridek go'zal ekan...

"Ha, bir paytlar uning qo'rquvidan hech kim hech kimga nohaqlik qilolmay qolgan ekan. Nohaqlikka uchragan odam dushmanini: "Boraman, Yolg'iz Efega aytaman!" deb qo'rqitarkan. O'n besh yil na qishlog'imizga, na tumanimizga begona, talonchi kelmay qo'yibdi. Ushrchilar, qo'y solig'ichilar, soliq yig'uvchilar, jandarmlar qishloqlarda qo'zichoqdek halol yurisharkan. Pora u yoqda tursin, tutilgan mevani ham hech kim olishga jur'at qilolmas ekan.

"Yolg'iz Efedan hech kimning shikoyati yo'q ekan. Na birovni tog'ga olib qochgan, na to'lov so'ragan. Istagani hammasi kambag'allar, kimsasizlar, bevalar, yetimlar uchun ekan. Masjidiga qaramaydigan qishloqqa xabar yuborib: "Kelasi Ramazongacha masjidlarni ta'mirlamasalar, somonxonalarini yoqaman" derkan. Uning sharofati bilan masjidlar obod bo'libdi, qishloqi zulmdan qutulibdi, yetimlarning, kambag'allarning yuzi kulibdi. Har bir qishloqning to'qayida yashirin bir daraxtda xurjun osilgan ekan. Qishloq ahli bu xurjun bo'shagan sari ichiga sujuk, qand solisharkan. Yolg'iz Efening tumanda balki ellikta shoxda xurjuni bor ekan. Hech kimga og'irlik qilmas, hech kimni qistamas, hammaning ko'nglidan chiqqani bilan kun ko'rarkan.

"Cho'zmaylik... Mana, aynan o'sha paytda Sokye tomonda juda quturgan bir yunon qaroqchilari to'dasi paydo bo'ladi. Davlat bu qaroqchilarga qarshi bir muntazam batalyon chiqaradi. Aylanib-aylanib bu batalyon bizning tomonga ham keladi, yunonlarning izini sira topa olmaydi. Qasabada Yolg'iz Efening nomini eshitishadi. Bekor turmaslik uchun uni ushlashga kirishadi. Mahalliy jandarmlar yo'lboshchilikka rozi bo'lmaydi. Yolg'iz Efe buni eshitib qoladi. Bo'zdog'ga o'tmoqchi bo'ladi. Bir rota askar undan oldinroq harakat qiladi, orqadan aylanib, Oqqovuqni egallaydi. Yana bir rota askar pastdan chiqa boshlaydi. Yolg'iz Efeni aynan shu yerda qisib qo'yishadi. "Taslim bo'l!" deyishadi. Yolg'iz Efe: "Sizlar askarsizlar, mening aka-ukalarimsizlar, joningizni kuydirishni istamayman. Chetga turinglar, yo'limga ketay!" deydi. Quloq solishmaydi. Unga o'q uzishadi. Yolg'iz Efe bir necha askarni qo'lidan, bilagidan, qulog'idan yengilgina yaralaydi. Yana: "Askar birodarlar, qo'yib yuboringlar meni, joningizni kuydirishni istamayman!" deb baqiradi. Yana quloq solishmaydi. Oqqovuqdan kelib dovonni o'ragan rota ham o'q uza boshlaydi. Ikki o't orasida qolgach: "Askar birodarlar, mening dastimdan bir-biringizni otasizlar; men ketyapman, men endi yo'qman, o'qni to'xtatinglar, yuringlar, uchrashinglar!" deb baqiradi. Yana bir muddat yoppasiga o'q uzishadi. Nihoyat Yolg'iz Efening ovozi o'chgach, otildi deb o'ylashadi. Sekin-sekin yurishadi. Tik yo'lning oldini-orqasini qadam-baqadam qidirishadi. Mana shu qarag'ayning tagida Yolg'iz Efening martini, kiyik terisidan joynamozi va yashil ro'molidan boshqa hech narsa topisholmaydi.
"O'shandan beri Yolg'iz Efega duch kelgan yo'q. Yozda yonbag'irlarda mollarini haydaydigan yo'ruklar bu yerga har kecha nur tushayotganini ko'rganlarini qasam ichib aytishadi."

Oqqovuqqa biroz erta yetib olish uchun harakat qilish kerak edi. Yomg'ir tingan edi. Turdim, martinimning tasmasini yelkamga o'tkazdim. Chol yegulik xaltasini, kigiz yopinchiqni orqalardi. Yurdim. Jarning chetiga keldim. Pasti bosh aylantiradigan darajada chuqur bir jarlik edi. Yaqinda o'tgan bir qora bosish kechasidan qolgan dahshatli tushlarni eslatuvchi parcha-parcha tumanlar bir-biriga aralashgan qarag'aylar bilan qoyalarni yopardi. Yonimga yaqinlashgan yo'lboshchiga:

— Yolg'iz Efe askarning qo'liga tushmaslik uchun o'zini shu yerdan pastga tashlagan bo'lsa kerak... dedim.

— Hosho! Tavba! U Allohdan qo'rqardi. Dini butun edi, deb rad etdi.

— Axir, havoga uchib ketmagandir!

— Sirga aylandi!

Kulib so'radim:

— Qayerdan bilasan?

Katta qo'ng'ir ko'zlarini pirpiratdi. Dalillaridan amin bo'lgan sodda insonlarga xos beg'ubor bir ishonch bilan:

— Qanday bilmayin, sirga aylanmaganida bu yerga har kecha nur tushardimi? dedi.$kitap$, 518) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 14, $kitap$Suzish$kitap$, $kitap$Ikki soatdan beri eski kiyik terisidan joynamoz ustida "Salotu salom" aytayotgan Fotima xonim qo'nog'idan tushayotgan bir ona tovuq qiyofasida o'rnidan turganda, birdan g'azablandi. Derazadan ko'zi qandaydir bog'ga tushib qolgan edi.

— La havla va la quvvata illa billah... dedi.

Boshini chayqadi. "Astag'firulloh, astag'firulloh" deb kekirdi. Mana, yana eri uning qurbonligi bilan ovora bo'lar, bu muborak hayvonni jahlini chiqarar, bechoraga suzdirar edi.

Fotima xonimning yetti pushti ham hoji-xo'ja edi. Sallalilar orasida tug'ilgan, sallalilar orasida o'sgan edi. Juda taqvodor edi. Juda boy edi. Qassom qizi bo'lgan onasidan va shayxulislom o'g'li bo'lgan otasidan unga Erenko'y ahli "hisobsiz..." deydigan bir meros qolgan edi. O'n tanobli ulkan bir bog'ning o'rtasida bezakli oq bir maqbaraga o'xshagan kichkina qasrida jimgina yashar, kechayu kunduz ibodat qilar, pullarini xonaqohlarga, darveshlarga, kambag'allarga, mullalarga, yetimlarga ulashardi. Sira tashqariga chiqmasdi:

— Kofirliklarni ko'rib gunohga botishdan qo'rqaman, derdi.

Uning nazarida yuzini ochgan, yengil ustki kiyim kiygan, kinoga, bozorga, teatrga boradigan har bir ayol kofir edi.

Uyiga faqat taqvodor tanishlari, onasining do'sti bo'lgan keksa ayollar kelardi; Ramazon, Qandil, Qadr kechalarida o'liklarining ruhi uchun bergan ziyofatlarida qatnashar, mashhur, ovozi go'zal Hofiz Soimaga har birini besh liradan o'qitgan mavludlarni tinglashardi. Qirq yoshga yaqinlashgan bo'lsa ham, hali Alloh unga farzand ato etmagan edi. Doim erini eslar:

— Albatta, bunda bir hikmat bor!

der, aslo umidsizlanmasdi. Duolarida doim xayrli, dindor farzand so'rardi. Ammo, ammo eri... Oh, mana shu uning yagona dardi edi. Ayni paytda tog'asining o'g'li bo'lgan bu odam chidab bo'ladigan narsalardan emas edi. Ammo "erga itoat ibodatning eng kattasi" edi. Nima qilardi?.. Uning har bir noo'rinligiga chidardi. Mana, unga turmushga chiqqaniga deyarli yigirma yil bo'lyapti, hali hech bir ishning uchini tutmagan edi. Bugun shoshma, ertaga shoshma... Doim tayyoridan yer, ichar, har kuni Fotima xonimning ming xil bahonalar bilan pulini sug'urib olar, bechoraning ijaraga berilgan mulklarida yashaydigan ijarachilar bilan ovora bo'lib, qilmagan nayrangi, aylantirmagan hiylasi qolmasdi. Fotima xonim uning qilmishlarining hammasidan xabardor edi.

Ammo sir boy bermas, sabrning, chidamning ham ibodat ekanini bilgani uchun, go'yo katta bir savob ish qilayotgandek, xursand bo'lib jim turardi. Qalbi shunchalik pok, shunchalik xayrixoh, shunchalik taqvodor ediki, uzoqdan-yaqindan uni taniganlar: "Bu inson emas, bir farishta!" derdilar. Uyining ichida ham namoz ro'molini yechmas, erini tahoratsiz to'shakka olmas, "bismillo"siz bir ish qilmas, "Yo Rabbim, shukr!"siz hech bir ishni tugatmasdi. Hatto Erenko'yning keksa, eski olijanob ayollari Bolqon mag'lubiyatida unga murojaat qilgan edilar. Bilardilarki, u nima so'rasa, Alloh darhol beradi...

— Fotima xonim, duo qil, askarlarimiz kofirni yengsin! deyishdi.

Ammo u qo'rqdi. Allohning ishiga aralashib bo'larmidi? Chunki Alloh nima qilsa, yaxshi qilardi. Endi ayollar ko'chalarga ochiq-sochiq chiqishardi. Masjidlar jamoatsizlikdan huvillab yotardi. Kichkina bolalarga shlyapa kiygizilardi. Ertaga balki bu bechora go'daklarni sunnat ham qildirmasdilar. Mana, bu barcha yomonliklarga g'azablangan Alloh kofirlari bilan bizning ta'zirimizni berardi. Zilzila, yong'in, ocharchilik, zulm, urush, vabo, o'lat Allohning eng mashhur jazolari edi.

Bizga yuborgan To'rt Kitobda o'ziga isyon qilgan, buyruqlarini tinglamagan millatlarni doim shu jazolar bilan ta'zirlaganini aytmasmidi? Niqob ostida —ya'ni qiyofasini o'zgartirib— yurtlaridan o'tayotgan farishtalarga qilgan o'sha razil tajovuzlari uchun "Lut" qavmini yer bilan yakson qilmaganmidi? Shukrki, endi farishtalar avvalgi zamondagidek yer yuziga tushmasdilar. Bo'lmasa hozir Istanbulning o'rnida shamollar esardi; unday kichkina ko'llar emas, cheksiz ummonlar to'lqinlanardi.

Fotima xonim hatto erining ham "boshiga o'zini imtihon qilish uchun Alloh tomonidan yuborilgan" maxsus bir balo ekaniga ishonardi. Bu ilohiy imtihondan to'liq baho olish ishtiyoqi bilan uning hamma narsasiga chidardi. Ammo ikki holat bor ediki... bularni eslaganda ko'ksi siqilar: "Astag'firulloh, astag'firulloh, astag'firulloh!" deb tasbehining imomasini iyagiga tirar, ko'zlarini yumar, olovsiz bir do'zaxning, yondirib-u kuydirmaydigan azoblarini his qilardi. Uyida ota-onasidan qolgan keksa, sodiq bir arab oshpazidan tashqari o'n yetti yoshli, to'lagina, oppoq, sho'x bir asrandisi bor edi. Har kuni besh vaqt tahorat oldirib, tizzasi tagidan ajratmagan, tinimsiz namoz o'qitgan, Qur'on o'qitgan bu qizga eri yaxshi ko'z bilan qaramasdi. Buni ko'rar, buni tushunardi. Qiz qachon u bilan yolg'iz qolsa, darrov qip-qizil, ko'm-ko'k bo'lib ketardi. Bir kuni keksa oshpazi Nurushab ham:

— Sizga bir gap aytaman, xonim. Bugun ertalab bog'ning oxiridagi qarag'aylar tagida afandining Maqbulani siqib-siqib limonga aylantirganini ko'rib...

deb bir hikoyani boshlaganda:

— Jim, jim...

deb qichqirgan edi. Umrida qulog'i bunday yomon gapni eshitmagan edi. Oshpazni jim qildi. Ammo Maqbulani ham qaytib limon holiga o'tmasligi uchun ko'z oldidan ajratmay qo'ydi. Kechasi yotganda uni qulflab qo'yar, bomdod namoziga turganda ochar, har ishni ko'z oldida qildirardi.

Eri tashqarida nima bema'nilik qilsa ham, bunchalik og'ir botmasdi. Ammo uyning ichida bu qanday dahshatli sharmandalik edi! Esiga tushgan sari yuragi ura boshlar; "Allohim, meni qanday dahshatli imtihon qilyapsan!" deb tishlarini qisar, lablarini burishtirar, baribir ko'z yoshini to'kmasdi. Eri qizdan keyin qurbonlikka ham yopishgan edi. Bundan ham juda siqilardi. To'rt-besh yil oldin bir masjidda va'z tinglayotganda qurbonlik qilinadigan qo'yni hali qo'zi paytida olib, uyda boqishning savoblarini eshitib, darrov eng yaxshi zotdan bir qo'zi oldirgan edi. Uni uch yil bog'da o'z qo'li bilan boqdi. Yong'oq, uzum, kashtan yedirdi. Kun ora xushbo'y sovunlar bilan yuvdi. Bo'yniga oynali bo'yinbog'lar taqdi. Deyarli qurbonlik qo'y uning farzandi o'rnini egalladi. O'sdi, semirdi, ulkan bir qo'chqorga aylandi.

Har qurbon hayitida uni so'yishga ko'zi qiymas: "Inshoolloh, kelasi yilga..." deb bozordan boshqa qurbonliklar oldirardi. Ammo bir kun qandaydir so'yardi. Chunki bu Allohga hadya bo'lardi. Ibrohim alayhissalom o'zining ko'z qorachig'i bo'lgan farzandini ham Allohidan ayamagan edi. Avvallari har ertalab borib qurbonlikni silar, hidlar, o'par, uning yumshoq, qordek toza va oppoq yelkasida Sirot ko'prigidan qanday bemalol o'tishini tasavvur qilardi. Ammo endi bu baxtdan mahrum edi. Chunki qurbonlikning yoniga hech kim yaqinlasha olmasdi. Fe'li yomon, noo'rin eri bu farishtadek yuvosh hayvonning axloqini buzgan, suzishga o'rgatgan edi. Bog'ga kimdir chiqdimi, darrov qurbonlik uning ustiga tashlanar, qorniga, boshiga, qayeriga duch kelsa, orqaga tisarilib-tisarilib suza boshlar, yerga yiqitganda ham alamini ololmay, yiqilganning etaklarini, sochlarini itdek tishlardi. Endi uni kunduzlari zanjir bilan bog'ning bir burchagiga bog'lab qo'yishar, faqat kechalari oyoq tortilgandan keyin bog'ga qo'yib yuborisha olardi.

Mana, asr tasbehidan keyin joynamozidan turgan Fotima xonim derazadan erining yana qurbonlikka suzdirayotganini ko'rgan edi. Noo'rin odam tungi ko'ylagining etaklarini yig'ib, qo'chqorning boshiga tegib, orqa-orqaga sakrardi:

— Suz, suz, qani suz...

deb hayvonchani telba qilardi. Qachon erini qurbonlik bilan shunday ovora bo'layotganini ko'rsa, xayoliga zaharli, iflos do'zax mevalari kabi sap-sariq, siqilgan, ezilib eti chiqarilgan ko'plab limon uyumlari kelar, qachon dasturxonda, oshxonada, sabzavotfurushda, ko'chama-ko'cha sotuvchida limon ko'rsa, yuragi ura boshlar, erining surbetlarcha "suz, suz, qani suz..." deyayotganini eshitayotgandek bo'lardi.

Uning Maqbulaga va qurbonlikka qilganlarini hech bir yo'l bilan hazm qilolmasdi. Qarg'asa, Alloh darhol qabul qilishiga amin edi. Ammo qalbi shunchalik yaxshi ediki, hech kimga o'zidan bir yomonlik yetishini istamas:

— Astag'firulloh; astag'firulloh...

deb ming'irlab turardi. Ammo mana bugun... Qanday bo'lganini bilmaydi, birdan qattiq g'azablandi. Shunchalikki, gapirmadi ham. Qirq besh yoshli salobatli bir afandiga mana bu muborak hayvonni quturtirish yarasharmidi? Keyin...

Yana xayoliga savat-savat siqilgan, chirigan limon po'choqlari to'kildi: Oh, ha, ayniqsa bu sira chidab bo'ladigan narsa emas edi. Bu qanday og'ir imtihon edi? Fotima xonim bir daqiqa oldin turgan kiyik terisidan joynamoz ustiga yana cho'kdi. Ko'zlaridan yosh oqardi. Qo'llarini ko'tardi. Ko'zlarini yuqoriga tikdi. G'azab uni shunchalik esankiratgan ediki, endi Allohning ishiga aralashib qo'yishini ham o'ylamadi.

— Buyuk Allohim, mana shu odamni qilgan ishlari uchun yomon sharmanda qil. Boshqa hech narsa tilamayman! dedi.

Turmadi, to quyosh botguncha, shom namozi vaqti kelguncha "Salotu salom"larini davom ettirdi.

Oradan bir hafta o'tmadi...

Yana bir Qandil kechasi edi. Fotima xonim taqvodor tanishlariga mavlud ziyofati berayotgan edi. Taomlar yeyilgan, qahvalar ichilgan, shom namozi o'qilgan edi. Binafsha bir kunduzdek yorqin, oydin bir yoz kechasi edi. Uzoqlardan bulbul ovozlari kelardi. Qasrning pastki qavatidagi keng zalga yumshoq shol nusxali to'shakchalar yoyilgan, bog'ga chiqadigan katta oynali eshikning ro'parasiga Hofiz Soima mullaning sadafli yong'oq lavhi o'rnatilgan edi. Mehmonlar, xizmat qilayotgan ro'molli taqvodor qo'shni qizlardan tashqari, yigirma yetti xonim edi. Hammasi hoji, xo'ja, ulamo xotinlari edi. Hammasining ro'mol o'ralgan boshlarida yashil ro'mollar bor edi. Farangga o'xshash hech narsa, hech bir libos ko'zga tashlanmasdi. Oynali eshik oldiga oq zig'ir dasturxon yopilgan kattagina bir stol ham qo'yilgan edi. Bu stol ustida grafin-grafin sharbatlar, katta-kichik stakanlar, likop-likop konfetlar, qandlar turardi. Soima mulla lavhiga o'tdi. Kitobini ochdi, ko'zini ishqaladi. Yo'taldi. Barcha mehmonlar ruhoniy bir shivir ichida yig'ildilar. Devorlardagi zarhal katta harflar bilan yozilgan "Isyonim dengiziga g'arq bo'ldim / Senga panoh izlayman, yo Rasululloh", "Allohga tavakkal qildim" va hokazo lavhalar lov-lov yonayotgan chiroqlar yorug'ida go'yo yanada kattalashar, yanada yaltirar, bu oddiy zalga ajoyib bir ibodatxona qiyofasini berardi. Endi mavlud o'qila boshlaydigan edi. Fotima xonim darrov bir ko'z yugurtirdi. Maqbula ko'rinmasdi... Eshik yonida xizmatga tayyor turgan Nurushabga qarab yurdi, sekingina:

— Qiz qani? deb so'radi.

— Tashqarida.

— Nega ichkariga kirmayapti?

— Bilmadim...

Ammo Fotima xonim bilardi. Burniga o'tkir bir limon hidi keldi. Darrov tashqariga otildi. Maqbulani u yerda tik turgan holda ko'rdi:

— Qiz, nega ichkariga kirmayapsan? dedi. Maqbula ezildi, bujmaydi, boshini egdi:

— Hech...

— Qani, kir ichkariga deyapman.

— Kirolmayman-ku...

— Nega?

— .....

— Ayt, nega deyapman?

Qiz battar ezildi, bujmaydi, boshini egdi. Yig'layotgandek ho'l bir ovoz bilan, bilagi bilan yuzini yopib, uyatidan xonimga orqasini o'girib:

— Nopokman! dedi.

— Hay, Alloh haqingni bersin!

Endi Fotima xonim nima qiladi? Mavlud o'qilayotgan joyga bu nopok qizni kiritib bo'lmasdi. Gunoh edi. Yuqoriga yuborsa, afandi bor... Keyin Nurushabni ham qorovuldek qizning yoniga qoldirsa... Bunga ham ishonolmasdi. Keksa arab darrov uxlab qolardi.

— Qani, bu yerdan tezda bog'ga chiq. Zalning oynali eshigiga kel. Eshikni qiya och. Boshingni suq. Mavludni tingla. Vujuding tashqarida qolsin. Ko'zlaringni menga tik. Sira uzma. Tag'in sirg'alib ketay dema. Qasamki, seni juda yomon qilaman, dedi.

Yana zalga kirdi. Sekin-asta lavh yonidagi to'shakchasiga bordi. "Astag'firulloh, astag'firulloh" deb tiz cho'kdi. Bir daqiqadan keyin ro'paradagi oynali bog' eshigi sekin ochildi. Oralig'idan Maqbulaning boshi ko'rindi.

Mavlud boshlandi:

Avval Allohning nomini zikr etaylik,

Har bir ishda har bir bandaga vojib shudir

Soima mullaning ovozi shunchalik o'tli, shunchalik ta'sirli ediki, hamma ho'ng-ho'ng yig'lardi. Fotima xonim ham o'ksirdi. Ammo ko'zini eshik oralig'ida niqobdek osilib turgan Maqbulaning basharasidan ham uzmasdi.

Yuqoridagi, pastdagi xonalarning hammasini qidirgan afandi Maqbulani topolmagach, bog'ga chiqdi. Mavlud o'qilayotganda tashqarida qolishi uchun bu "oy ko'rish" rejasini o'zi tuzgan edi:

— Demak, bizniki yutmabdi... dedi.

G'ashi keldi. O'n to'rtinchi kunning oyi har tomonni oq, binafsha tumanlar bilan to'ldirardi. To'xtadi. Ochiq boshini uzoq-uzoq qashidi. Keng tungi ko'ylagi ichiga pushti, ko'rinmas bir qo'ldek iliq bir salqinlik kirar, har yerini qashir, qichitardi. Yurdi. Oldida soyasi ham qora, dumaloq bir gilamdek yurardi. Bexabar, soyasini bosib-bosib, yana qurbonlik qo'chqorning yoniga bordi. Zerikishdan yorilib ketay derdi. Bir haftadan beri doim shu mavludni o'ylagan, doim shu fursatni kutgan edi. Oxirgi bir harakat bilan qo'chqorning zanjirini yechdi. Qo'lini ko'rsatib:

— Suz, suz, qani suz...

deb hayvonchani g'ashini keltira boshladi. Yorqin oy, issiq kecha qo'chqorga ham juda yomon ta'sir qilgan edi. Kunduzgidan ham ko'proq g'azablanar, ikki oyoqqa turar, uch-to'rt quloch orqaga ketib, dahshatli suzishlar urardi. Afandining qo'llari og'ridi: "Hoy, sen ham bu oqshom quturib ketibsan shekilli!" deb zo'rg'a shoxlaridan ushladi. Yana qoziqqa zanjirladi. Ortiga qaytdi. Kerishdi. Osmonga qaradi. Oy yorilib ketgudek kular, surbet bir mahalla bolasining irjayishi bilan go'yo unga: "Oldingmi kumushni..." derdi. Siqilishdan yorilib ketay derdi. Butun vujudini bir olov qopladi. Qasr tomonga o'girildi. Oynali eshikda kimdir turganini ko'rdi. "Bu kim ekan, mehmonmi?" deb o'yladi. Ammo mehmonning tashqarida nima ishi bo'lishi mumkin edi? Sekin-asta yurdi. Xayolparastlik bilan qo'chqorning zanjirini qoziqqa yaxshi ilmagan edi. Qo'chqor ham orqasidan kela boshladi. Bundan xabari yo'q edi. Boshsiz bir vujudni ko'rdi.

— G'alati narsa! G'alati narsa! derdi.

Yanada yaqinlashdi. Maqbulaning to'lagina vujudini kalta etakli oq ko'ylagidan tanidi. Oldinga yurdi. Yuragi urar, oynali eshik oralig'idan ruhlarni titratadigan darajada latif, muqaddas bir ohang otilib chiqardi:

Bir oq qush keldi qanoti bilan...........

Qo'lini uzatdi. Bu "Kesikbosh" emas, boshi kesik, tirik bir vujud edi. Tegdi. Maqbulaning birdan o'takasi yorilay dedi. Baqirmoqchi bo'ldi. Ammo xonimning ko'zi to ko'zining ichida edi. Jur'at qilolmadi. Nafasi to'xtadi. Titray boshladi. Afandining sekingina:

— Jim, jim, qani jim...

deganini eshitgach, bir zumda qo'rquvi o'tib ketdi. Yengil tortdi.

Ammo afandining orqasidagi quturgan qo'chqor turkchani yaxshi bilmagani uchun Maqbulani yengil torttirgan bu so'zlarni:

— Suz, suz, qani suz...

deb tushungan edi. Birdan qattiq g'azabga mindi. Tisarildi, tisarildi. To'rt quloch narida ikki oyoqqa turib, afandining dumbasiga shunday dahshatli bir suzish urdiki... jaranglab, shaqirlab eshikning qizil-yashil barcha oynalari sindi. Tars-turs ag'darilgan ichkaridagi sharbat, qand stoli ustiga avval o'takasi yorilgan bechora Maqbula, uning ustiga esa nima bo'lganini tushunmagan, ko'zlari kosasidan chiqib ketgan bechora afandi jonsiz bir jasaddek yiqildi. Mavludning ruhoniy ta'siri bilan ruhlari g'ayritabiiy yuksakliklarga uchib ketgan mehmonlar bu to'satdan shovqindan, dahshatli manzaradan birdan tahoratlari buzilib, esankirab, parishon, bor ovozlari bilan qichqirisha boshladilar. Duosi bunchalik dahshat bilan qabul bo'lganini ko'rgan Fotima xonim darrov tars etib hushidan ketdi. Oynalarning sinishidan, ayollarning qichqirig'idan battar g'azablangan qurbonlik qo'chqor esa hamon jahlidan tushmas, yerga yiqitgan afandi bilan Maqbulaning ustiga chiqib, birining etaklarini qo'yib, ikkinchisining sochlarini ushlab, ikkalasini ham titkilab tashlardi.$kitap$, 813) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'uz', 15, $kitap$Burgalar$kitap$, $kitap$Ishq-pishq emas... Biz "tasodif" deydigan, tarixni yaratadigan, baxtlarni bunyod etadigan, oilalarni quradigan o'sha noma'lum qo'l bor-ku? Mana o'sha meni Roz Mayer bilan birlashtirgan edi. Yigirma yoshga to'lganmidim-yo'qmi. Jitdakkina itim Koton bilan Izmirning ikkinchi darajali mehmonxonalaridan birida yashardim. Bir kuni ro'paramdagi xonaga katta moviy ko'zli, sariq sochli bir fransuz qizi keldi. G'amgin ekani yuzidan bilinib turardi. Mehmonxona egasidan kimligini so'radim.

— Parijdan bir arman shifokorining orqasidan kelgan, shifokorning oilasi qabul qilmagan, haydab yuborishgan. Bechora endi yurtiga qaytish uchun paroxod kutyapti, dedi.

Odamning yigirma yoshdagi yuragi qanchalik faol bo'ladi! Men bu oddiy sarguzashtni xayolimda kattalashtirdim. Yig'layverib qizarib ketgan katta moviy ko'zli qizchaning alamlarini, qayg'ularini yashay boshladim. Shekilli, paroxoddan ko'ra pulni ko'proq kutardi. Chunki yashirincha kuzatib yurganim uchun ko'rardimki, har kuni fransuz pochtasiga borib, xat so'rardi. Zinalarda, yo'laklarda yuzma-yuz kelgan sari bir-birimizga diqqat bilan qaray boshladik... Keyin "bonjur, bonsuar" deya boshladik. Nihoyat bir hafta ichida do'st bo'ldik. Menga boshidan o'tganlarni yig'lab aytib berdi. Tasalli berdim. Hayot falsafasini so'qdim. Sira go'r qiz emas edi. Hamma narsani bilardi. Realist edi. Ammo nomusiga juda katta qadr berar, osoyishta bir uy bekasi bo'lishni har qanday xayoliy baxtdan afzal ko'rardi. Go'yo men ham u kabi sokinlikni yaxshi ko'rardim. Bir oy o'tmay kelishib oldik. Parijdagi oilasidan pul kelgan bo'lsa ham ketmadi. Men bilan birlashdi. Ikkinchi Kordonning orqasida kichkina bir xonadon ijaraga oldik. Oh, bu erkin nikohlar! Shunchalik baxtiyor bo'lgan edimki... Ichimda qamalib qolgan telba bir quvonch musichasining ku-kulab pitirlayotganini his qilardim. Roz haqiqatan ham ko'chani, sayrni sira yoqtirmasdi. Ertalabdan kechgacha uy ishlari bilan band bo'lar, to'xtash, dam olishni bilmaydigan bir ishtiyoq bilan har tomonni, hamma narsani yuvardi. Ozodalik ishqini deyarli telbalik darajasiga yetkazgan edi. U, men, itim, uchalamiz kuniga uch marta cho'milardik. Kechalari Parij qahvaxonasiga yoki kinoga borardik. Qaytishda Roz charchab-horib bo'lsa ham poyabzallarimizning tagini kir suvi aralashgan suv bilan artar, Kotonning oyoqlarini yuvish bilan qolmay, ba'zi kechalari bechora hayvonchani boshdan-oyoq g'ichirlatib sovunlardi.

Ammo baxt tushdan boshqa narsami? Bizning baxtimiz ham uzoq davom etmadi. Achchiq bir qayg'u bilan uyg'ondik. Koton qattiq kasal bo'lib qoldi. Yemas, ichmas, o'ynamas, doim yotar, ozib, erib borardi. Roz ham men kabi umidsiz edi.

— Bechora sil bo'lib qoldi! derdi.

Qancha veterinar bo'lsa, hammasiga ko'rsatdik. Xinin berishdi. Ichirolmadik. Ich suradigan dorilar, unisi-bunisi hech foyda bermadi. O'shanda Rahmiy degan bir do'stim bor edi. Rozni faqat u bilan tanishtirgan edim. Yakshanba kunlari uyimizga kelardi. Falokatimizni, Koton uchun qanchalik qayg'urayotganimizni ko'rdi.

— Hech veterinarga ko'rsatdinglarmi? dedi.

— Ko'rsatdik.

— Qaysi veterinarga?

Izmirning barcha veterinarlarini sanab berdim. Ayniqsa ulardan birining mahoratini, ilmini maqtashga ham tushdim. Bu veterinar musulmon bo'lsa ham, santurmi, skripkami, mandolinami, nimaydi, hozir unutganimiz bir cholg'u nomini ko'tarib yurardi. Rahmiy:

— Azizim, itingdan ayrilishni istamasang, bir yevropalik veterinar top, ko'rsat, dedi.

— Veterinarning yevropaligi bilan osiyoligi o'rtasida qanday farq bo'ladi? dedim.

— Ko'p... deb kuldi.

— Masalan?

— Itingni ko'rsatganingda ko'rasan.

Bu taklifni bir paradoks deb o'yladim. Ammo cho'kayotgan ko'pikka yopishadi! Falokat paytida, umidsizlikda eng bo'sh, eng chirik poydevorlar ustiga umid qurish qanday yoqimli tasalli! Roz ham:

— Axir boykot qilmayapmiz-ku... Bir yevropalik veterinarga ko'rsataylik, balki Rahmiy bey haqdir, deya boshladi.

So'radim, surishtirdim. Puntoda keksa bir italyan veterinar bor ekan. Qoramol o'lati mutaxassisi ekan. Holsizlikdan ko'zlarini ocholmayotgan bechora Kotonning jasadini quchog'imga oldim. Uyiga bordim. Eshikni o'zi ochdi. Oq, ayri soqolli bir cholcha edi. Shekilli, ko'chaga chiqayotgan edi. Shlyapasi boshida, hassasi qo'lida edi.

— Nima istaydi? dedi.

— It kasal, dedim.

Yo'g'on hassasini eshikning chetiga suyab qo'ydi. Titroq, ozg'in qo'llari bilan Kotonni quchog'imdan oldi. Ko'zlariga, og'ziga qaradi. Keyin junini hidladi. Qo'llari bilan bu oq junni ochdi. Diqqat bilan-diqqat bilan qaradi.

— Bunga ustiga bir hovuch burga qo'y, tuzalib ketadi! dedi.

— Nima degani?

— Burga, o'g'lim, bir hovuch burga!..

Kotonni uzatdi. Oldim. Birdan juda g'ashim keldi. Odobsiz, aqli ketgan chol, mana, mendan kulyapti.

— Biror dori bermaysizmi? dedim.

Chol kulib yana o'sha noo'rin maslahatini takrorladi:

— Bir hovuch burga! Yuvmaysan. Ustida qolsin. Bu doridir!

G'azablandim.

— Mendan kulyapsizmi?

— Qanaqa kulish? To'g'ri aytaman. Bu boshqa dori istamaydi...

— Aqli ketgan chol!

— Men, men aqli ketgan, a...

— Sen-da...

G'ashim kelganidan oz qoldi cholni urib qo'yishimga.

— Men aqli ketgan, a?

— Ham aqli ketgan, ham odobsiz! Men senga odamdek kasal hayvonni olib kelyapman, sen bo'lsa valdirayapsan.

Yevropaliklarning dahshatli jaholatlar qarshisida achinayotgandek bir sovuq kulishlari bo'ladi-ku. Keksa italyan veterinar mana shu o'ziga xos kulgi bilan meni boshdan-oyoq bir chamaladi. Keyin:

— Qani, ey, kallasiz odam, sen tushunmas narsadan. Bor, men aytganni qil. Tuzalsa, haqimni olib kelasan. Tuzalmasa, yana kelasan. Mening yuzimga "tuf" qilasan.

— ...

Javobni kutmadi, eshikni qattiq tortdi, oldimdan uzoqlashdi.

Bu dorini qilsammikan? Bir tomondan cholning meni "turk" deb pisand qilmay masxara qilganiga jahlim chiqar, bir tomondan esa bu masxarani hamon chin deb o'ylayotganimga g'azablanardim. Uyga keldim. Rozga cholning odobsizligini aytdim.

— Balki chindir, bir marta sinab ko'raylik, dedi.

— Ahmoqmisan? deb kuldim.

— Umid shu.

— Mayli.

Ammo burgani qayerdan topish kerak? Kuniga ikki marta yuviladigan uyda burganing o'zi emas, ruhi ham yo'q edi. Ertasi kuni yana Kotonning qimirlamas jasadini quchog'imga oldim. Anjir savdogarlaridan bo'lgan bir do'stimning do'koniga bordim. Burgaga ehtiyojim borligini aytdim.

— Bizning qop omborimizda bir hovuch emas, qo'shin-qo'shin topiladi, dedi.

Kotonni bir non bilan shu omborga qoldirdik! Ustidan eshikni yopdik. Bir kundan keyin do'konga Kotonni ko'rgani bordim. Omborning eshigini ochdik. Koton jonlanib, oyoqqa turgan edi. Meni ko'rgach, eski, baxtli zamonlaridagidek sakray boshladi. Shunchalik xursand bo'ldimki... Quchoqlab olishim bilan to'g'ri uyga yugurdim. Roz sevimli itimizning qayta hayotga qaytganini ko'rib, mendan ham ko'proq xursand bo'ldi.

— Ehtiyot bo'l, burgalari ustidan uchib ketmasin, dedim.

— Qanday qilib uchirmaymiz?

— Yuvma.

— Yuvmayman.

Roz bir hafta sabr qildi. Haqiqatan ham yuvmadi. Koton shunchalik jonlandi, ishtahasi shunchalik ochildiki... O'z hajmiga teng ovqatga endi to'ymasdi. Shifokorning, qanday ta'sir qilganini hali ham tushunolmagan maslahatini masxara deb o'ylaganimga pushaymon bo'lardim. Bechorani haqorat ham qilgan edim. Ammo tan olingan xatolar doim kechiriladi. Baxtimizni bizga qaytarib bergan bu choldan ham kechirim so'rash, ham ko'rik haqini berish ehtiyoji meni bezovta qila boshladi. Bir kuni ertalab turdim, uyiga bordim. Bu safar eshikni yosh bir xizmatkor qiz ochdi. Meni cholning tyul pardali kichkina xonasiga kiritdi. Maroken kreslosiga cho'zilib, oq chinnidan bir trubka chekayotgan edi. O'rnidan turmadi.

— Qanday it, tuzaldi?

— Tuzaldi, dedim.

— Ko'rdingmi, qanday senda kalla bo'sh! Men aytadi, sen hazil deb o'ylaydi!

Yonidagi stol ustiga bir lira qo'ydim. Chiqayotganda o'zimni tutolmadim, ortga o'girildim.

— Ammo, myosyo, dedim, bizning veterinarlar shuncha dorilar berishdi, ta'sir qilmadi. Burgalar qanday ta'sir qildiki, it jonlandi?

— Bunga sening aqling yetmaydi.

— Nega, myosyo, men inson emasmanmi?

— Inson, ammo boshqa inson! Johil odam!

— Ammo men o'qiganman.

— Sizning veterinarlar qadar o'qiding? Itga ichish uchun dori beradilar! Sakristi!

Fransuzcha gapira boshladim. Burganing qanday ta'sir qilganini tushunishga rosa ahd qilgan edim. Keksa yevropalik kula boshladi. Meni ro'parasiga o'tqazdi. Cho'zib gapiradigan italyancha fransuz tilida:

— Och o'sha bo'sh kallangning katta-katta quloqlarini! dedi.

Bu buyruq meni shunchalik silkitdiki, go'yo quloqlarim cho'zilib, osilib qolganini his qilgandek bo'ldim. O'ng qo'li bilan ayri soqolining birini qo'yib, birini ushlardi. Dars berayotgandek gapira boshladi:

— Siz istaysiz tumor... Siz istaysiz dam solish... Siz istaysiz dori! Holbuki avval kasalliklarning sabablarini topish kerak. Bu sabab topilsa, shifo topildi degani. Sening iting kasal. Nega? Buni sizning veterinarlar o'yladimi? Yo'q... Ammo faqat kasal! Dori kerak... Yo'q, sababni topish kerak. Alloh dunyoda hech bir hayvonni, hech bir a'zoni vazifasiz yaratmagan. Eng yomon hayvonlarning, eng zararli mikroblarning ham vazifalari bor. To'rt oyoqli hayvonlar juda dangasa bo'ladi. Alloh ularning ustiga burgalarni qo'ydi. Nega? Uyg'onganlarida bezovta bo'lib, qayta uxlamasliklari uchun... Bu burgalarning tishlashidan qashinib, harakat, ya'ni gimnastika qilishlari uchun... Siz nima qildingiz? Bu itni yuvdingiz. Ustiga atir surtdingiz. Vujudida birorta ham burga qolmadi. Rohat uxlay boshladi. Uyg'ondi, yana uxladi. Uyg'ongandan keyin uni uxlatmaydigan jonivorlar ustida yo'q edi. Uxlay-uxlay ishtahasi yopildi. Me'dasi buzildi. Yemadi, ichmadi, harakat qilmadi. Vujudi toksinga to'ldi. Kasal bo'ldi. Yana bir oy ustiga burga qo'ymaganingizda, ochlikdan, holsizlikdan o'lardi!..

Keksa veterinar burgalarning hayotdagi barcha vazifalarini birma-bir aytib berdi. Keyin pashshalarga, sichqonlarga, chivinlarga, mushuklarga o'tdi. Kichkina buzoqlarni yugurtirish uchun tabiat ularning tumshug'i yeta olmaydigan bir joyga, masalan, dumlarining tagiga allaqanday yopishqoq, chaqadigan pashshalarni yopishtirib qo'yardi. Darvinning haqiqatlarini tinglardim. Veterinar keyin a'zolarning vazifasiga o'tdi. Sochning, mo'ylovning, kipriklarning, qoshlarning vazifasini aytdi. Soqolning ikkinchi darajali bir hazm quroli ekanini tushuntirayotganda dovdirab qoldim.

— Oh, sizlar turklar, vujud uchun, hayot uchun shunchalik zarur a'zolaringizni kesasizlar, vazifalarini buzasizlar! dedi.

— Masalan?

— Masalan, qo'ltig'ingiz ostidagi tuklarni kesasizlar.

— Ularning vazifasi nima?

— Burningning ichidagi, qulog'ingning ichidagi tuklar kabi uning ham vazifasi bor. Qo'ltiq ostida mushak yo'q. Faqat yupqa bir teri. Holbuki o'pkalarning uchlari shu yerda. O'pkalarni sovuqdan, issiqdan himoya qilish uchun tabiat u yerga tabiiy bir mo'yna qo'ydi...

Yarim soat ichida butun vujudimizning yulib tashlaydigan tabiiy mo'ynalarini, o'ylamay kesib tashlaydigan boshqa a'zolarimizning ham hayratlanarli muhim vazifalarini batafsil o'rgandim. Haqiqatan ham hayotning ijobiy sirlari bir osiyolikning imonga to'la salbiy kallasiga sig'adigan ish emas edi. Rahmiyni haq deb topdim! Roz endi Kotonni yuvishdan voz kechdi. Sevimli itimizning burgalari oz vaqtda butun xonadonga tarqaldi. Shunchalikki... Bizni ham avvalgidek tushgacha to'shagimizda uxlatmas, hali quyosh chiqmasdan erta turib nonushtamizni yeyishga majbur qilardi.$kitap$, 584) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
