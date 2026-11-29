-- kurk-mantolu-madonna: uz çevirisi. Önce kurk-mantolu-madonna.sql çalıştırılmış olmalı. Tekrar çalıştırılabilir.
begin;
insert into public.editions (book_id, lang, title) values ('kurk-mantolu-madonna', 'uz', $kitap$Mo‘yna paltoli Madonna$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'kurk-mantolu-madonna' and lang = 'uz' and idx >= 15;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 0, $kitap$1-bob$kitap$, $kitap$Shu paytgacha uchratgan odamlarim orasida bittasi menga, ehtimol, eng katta ta’sir ko‘rsatgandir. Oradan oylar o‘tgan bo‘lsa-da, bu ta’sirdan hech qutula olmadim. Qachon o‘zim bilan yolg‘iz qolsam, Raif afandining sodda yuzi, biroz dunyodan uzoq, shunga qaramay biror odamni uchratganda xijolatomuz jilmayishga intiladigan nigohlari ko‘z oldimda jonlanadi. Holbuki u aslo g‘ayrioddiy odam emasdi. Hatto juda oddiy, hech qanday o‘ziga xosligi yo‘q, har kuni atrofimizda yuzlabini ko‘rib, qaramay o‘tib ketadiganimiz odamlardan biri edi. Hayotining biz bilgan va bilmagan tomonlarida kishini qiziqtiradigan biror jihat yo‘qligi aniq edi. Bunday kishilarni ko‘rganda ko‘pincha o‘zimizdan so‘raymiz: «Bular nega yashayapti ekan? Yashashdan nima topishyapti? Qaysi mantiq, qaysi hikmat bularning yer yuzida kezib nafas olishlarini buyuryapti?» Ammo shuni o‘ylarkanmiz, faqat o‘sha odamlarning tashqi qiyofasiga qaraymiz; ularning ham boshi borligini, uning ichida xohlashsa ham, xohlashmasa ham ishlashga mahkum bir miya borligini va buning natijasi o‘laroq o‘zlariga yarasha bir ichki olami bo‘lishini hech xayolimizga keltirmaymiz. Bu olamning ko‘rinishlarini tashqariga chiqarmaganlariga qarab, ularni ma’nan yashamaydi, deb hukm chiqarish o‘rniga, eng oddiy insoniy qiziquvchanlik bilan bu noma’lum olamga qiziqsak, ehtimol, hech kutmagan narsalarni ko‘rishimiz, kutmagan boyliklarga duch kelishimiz mumkin bo‘lardi. Lekin odamlar negadir ko‘proq nima topishlarini taxmin qilgan narsalarni izlashni afzal ko‘radilar. Tubida ajdaho yashashi ma’lum bo‘lgan quduqqa tushadigan qahramon topish, shubhasiz, tubida nima borligi umuman noma’lum bo‘lgan quduqqa tushishga jur’at qiladigan odam topishdan osonroqdir. Mening ham Raif afandini yaqinroq tanishim faqat bir tasodif natijasidir.

Bir bankdagi kichik xizmatimdan bo‘shatilganimdan keyin — nega bo‘shatilganimni hali ham bilmayman, menga faqat tejash uchun deyishdi, lekin bir haftadan keyin o‘rnimga odam olishdi — Anqarada uzoq vaqt ish qidirdim. Bir necha so‘m pulim yoz oylarini sudralmay o‘tkazishimga yetdi, ammo yaqinlashib kelayotgan qish do‘stlarning xonalarida, so‘ri ustida yotishning nihoyasiga yetishini talab qilardi. Bir haftadan keyin tugaydigan oshxona talonini yangilashga ham pulim qolmagandi. Natijasi chiqmasligini bila turib kirgan ko‘plab qabul imtihonlarining chindan ham natijasi chiqmagach, negadir baribir ranjirdim; do‘stlarimdan bexabar sotuvchilik uchun murojaat qilgan do‘konlardan rad javobini olgach, umidsizlik ichida yarim tungacha kezib yurardim. Ba’zi tanishlar ora-sira taklif qiladigan ichkilik dasturxonlarida ham ahvolimning umidsizligini unuta olmasdim. Ishning g‘alati tomoni shundaki, qiynalishim oshgani va ehtiyojlarim meni bugundan ertaga olib o‘tishi ham imkonsiz bo‘lib qolgani sari mening tortinchoqligim, uyatchanligim ham oshib borardi. Ilgari ish topib berishlarini so‘rab murojaat qilgan va hech ham yomon muomala ko‘rmagan ba’zi tanishlarni ko‘chada uchratganimda boshimni egib, tez o‘tib ketardim; ilgari bemalol ovqatlantirishlarini so‘ragan va tortinmay qarz olgan do‘stlarimga nisbatan ham o‘zgargandim. «Ahvoling qalay?» deb so‘rashganida, g‘o‘r bir tabassum bilan: «Yomon emas... Arzimas vaqtinchalik ishlar topib turibman!» deb javob berardim-da, darhol qochardim. Odamlarga qanchalik muhtoj bo‘lsam, ulardan qochish ehtiyojim ham shunchalik ortardi.

Bir kuni, kechqurun, vokzal bilan Ko‘rgazma uyi orasidagi xilvat yo‘lda sekin-sekin yurib, Anqaraning ajoyib kuzini to‘yib-to‘yib ichimga tortarkanman, ruhimda nekbin bir kayfiyat yaratmoqchi edim. Xalq uyining oynalarida aks etib, oq marmar binoni qon rangidagi tirqishlarga ko‘mgan quyosh, akatsiya daraxtlari va qarag‘ay ko‘chatlari ustida ko‘tarilgan, bug‘mi, changmi, nimaligi noma’lum tutun, biror qurilishdan qaytayotgan, yirtiq-yamoq kiyimlari ichida jimgina va biroz bukchayib yurgan ishchilar, ustida u yer-bu yerda avtomobil shinalarining izlari cho‘zilgan asfalt... Bularning barchasi mavjudliklaridan mamnun ko‘rinardi. Har narsa har narsani boricha qabul qilayotgan edi. Demak, menga ham qiladigan boshqa ish qolmasdi. Xuddi shu payt yonimdan tez bir avtomobil o‘tdi. Boshimni burib qaraganimda, oyna ortidagi chehrani tanigandek bo‘ldim. Darhaqiqat, mashina besh-o‘n qadam yurgach to‘xtadi, eshigi ochildi; maktabdosh do‘stlarimdan Hamdi boshini chiqarib, meni chaqirayotgan edi.

Yaqinlashdim.

«Qayoqqa ketyapsan?» deb so‘radi.

«Hech qayoqqa, aylanib yuribman!»

«Yur, biznikiga boramiz!»

Javobimni kutmay, yonidan menga joy bo‘shatdi. Yo‘lda aytib berishicha, u ishlayotgan shirkatning ba’zi fabrikalarini aylanib qaytayotgan ekan:

«Kelishimni uyga telegramma bilan bildirgandim, har holda tayyorgarlik ko‘rishgandir. Bo‘lmasa seni taklif qilishga jur’at qilolmasdim!» dedi.

Kuldim.

Ilgari tez-tez ko‘rishib turadigan Hamdini bankdan ketganimdan beri ko‘rmagandim. Mashina va boshqa narsalar bo‘yicha vositachilik qiladigan, ayni paytda o‘rmon va yog‘och-taxta ishlari bilan shug‘ullanadigan bir shirkatda direktor o‘rinbosari ekanini va ancha yaxshi maosh olishini bilardim. Ishsiz paytimda unga murojaat qilmaganim ham deyarli shuning uchun edi: ish topib berishni so‘rashga emas, pul yordami so‘rashga kelgan, deb o‘ylaydi, deb cho‘chigandim.

«Hali ham bankdamisan?» deb so‘radi.

«Yo‘q, ketdim!» dedim.

Hayron bo‘ldi:

«Qayerga kirding?»

Istar-istamas javob berdim:

«Ishsizman!»

Meni boshdan-oyoq bir chamaladi, kiyim-boshimga qaradi, uyiga taklif qilganiga pushaymon bo‘lmagan bo‘lsa kerakki, qo‘lini do‘stona tabassum bilan yelkamga urib:

«Bugun kechqurun gaplashib, biror chorasini topamiz, parvo qilma!» dedi.

Ahvolidan mamnun va o‘ziga ishongan ko‘rinardi. Demak, endi tanishlarga yordam berish hashamatini ham qila oladigan holga kelgan ekan. Havasim keldi.

Kichkina, lekin shinam bir uyda yashardi. Biroz xunuk, ammo xushmuomala xotini bor edi. Hech tortinmay yonimda o‘pishishdi. Hamdi meni yolg‘iz qoldirib, yuvinishga ketdi.

Meni xotiniga tanishtirmagani uchun nima qilishimni bilmay, mehmonxonaning o‘rtasida tik turib qoldim. Xotini ham eshik yonida turar va sezdirmay meni kuzatardi. Bir muddat o‘ylandi. Shekilli, xayolidan «Marhamat, o‘tiring!» deyish o‘tdi. Ammo keyin bunga hojat ko‘rmay, sekin tashqariga sirg‘alib chiqdi.

Hech qachon beparvo bo‘lmaydigan, hatto bunday qoidalarga ortiqcha e’tibor beradigan va hayotdagi muvaffaqiyatining bir qismini ham shu e’tiboriga qarzdor bo‘lgan Hamdining meni bunday o‘rtada tashlab ketishining sababini o‘yladim. Muhimroq mavqelarga chiqqan odamlarning asosiy odatlaridan biri, shekilli, eski — va o‘zlaridan ortda qolgan — do‘stlariga nisbatan ko‘rsatadigan mana shu biroz ongli parishonxotirlik edi. Keyin, o‘sha paytgacha «siz» deb murojaat qilgan do‘stlariga birdaniga qadrdonlarcha «sen» deyadigan darajada kamtar va otaxonday bo‘lib qolish, suhbatdoshining so‘zini yarmida bo‘lib, tasodifan ma’nosiz bir narsa so‘rash va buni juda tabiiy, hatto ko‘pincha shafqat va mehr to‘la tabassum bilan qilish... Bularning hammasiga so‘nggi kunlarda shunchalik ko‘p duch kelgandimki, Hamdidan jahlim chiqish yoki xafa bo‘lish xayolimga ham kelmadi. Faqat turib, hech kimga aytmay ketishni va bu noqulay ahvoldan qutulishni o‘yladim. Lekin shu payt oq fartukli, ro‘mol o‘ragan, keksa bir qishloq ayoli yamoqli qora paypoqlarida hech tovush chiqarmay qahva olib keldi. Ustiga zarhal gullar tikilgan to‘q ko‘k kreslolardan biriga o‘tirib, atrofga qaradim. Devorlarda oila va artistlarning suratlari, chetda, xonimga tegishli ekani bilinib turgan kitob javonida yigirma besh tiyinlik bir nechta roman bilan moda jurnallari bor edi. Bir kichik stol tagiga terib qo‘yilgan bir nechta albom mehmonlar tomonidan ancha titkilanganga o‘xshardi.

Nima qilishimni bilmaganim uchun ulardan birini oldim, hali ochmasimdan Hamdi eshikda ko‘rindi. Bir qo‘li bilan ho‘l sochlarini tarar, boshqasi bilan yoqasi ochiq oq ko‘ylagining tugmalarini qadardi.

«Xo‘sh, qalaysan, gapir-chi!» deb so‘radi.

«Hech!... Aytdim-ku!»

Meni uchratganidan mamnun ko‘rinardi. Ehtimol, erishgan martabalarini ko‘rsata olganidan yoki mening ahvolimni o‘ylab, menga o‘xshamaganidan quvonayotgandir. Negadir hayotda bir muddat birga yurgan odamlarimiz boshiga falokat tushganini, biror qiyinchilikka uchraganini ko‘rganimizda, bu balolarni o‘z boshimizdan qaytargandek yengillik his qilamiz va u bechoralarga, go‘yo bizga ham kelishi mumkin bo‘lgan balolarni o‘z ustilariga olganlari uchun, e’tibor va mehr ko‘rsatgimiz keladi. Hamdi ham menga xuddi shunday tuyg‘ular bilan gapirayotgandek edi:

«Yozuv-pozuv qilyapsanmi?» dedi.

«Ora-sira... She’r, hikoya!»

«Hech bo‘lmasa foydasi bormi?»

Yana kuldim. U «Qo‘y bunday narsalarni, jonim!» deb amaliy hayotning muvaffaqiyatlari haqida, adabiyot singari bo‘sh narsalar maktab partalaridan keyin faqat zarar keltirishi mumkinligi haqida gapirdi. Unga javob berish, bahslashish mumkinligini aslo xayoliga keltirmay, kichkina bolaga nasihat qilgandek gapirar va bu jur’atni hayotdagi muvaffaqiyatidan olganini ko‘rsatuvchi qiliqlari bilan namoyon qilishdan ham hech tortinmasdi. Yuzimda juda ahmoqona ekanini yaxshigina his qilgan bir tabassum bilan unga mahliyo bo‘lib qarar va bu holim bilan unga yanada ko‘proq jur’at berardim.

«Ertaga ertalab menikiga kir», derdi u. «Ko‘ramiz, biror narsa o‘ylab topamiz. Sen aqlli bolasan, bilaman; unchalik tirishqoq emasding, lekin buning ahamiyati yo‘q. Hayot va zaruratlar odamga ko‘p narsalarni o‘rgatadi... Unutma... Erta kelib, meni ko‘r!»

Bularni aytarkan, maktabda o‘zi ham eng oldi dangasalardan bo‘lganini butunlay unutganga o‘xshardi. Yoki buni bu yerda yuziga sololmasligimga ishongani uchun bemalol gapirayotgandi.

O‘rnidan turmoqchi bo‘lgandek harakat qildi, darhol qaddimni rostladim va qo‘limni uzatib:

«Menga ruxsat!» dedim.

«Nega, jonim, hali erta... Lekin o‘zing bilasan!»

Meni ovqatga chaqirganini unutgandim. Shu lahzada esladim. Ammo u butunlay unutganga o‘xshardi. Eshikkacha keldim. Shlyapamni olarkanman:

«Xonimga hurmatlarim!» dedim.

«Bo‘pti, bo‘pti, sen ertaga menikiga kir! Xafa bo‘lma, jonim!» deb yelkamni siladi.

Tashqariga chiqqanimda atrof yaxshigina qorong‘ilashgan, ko‘cha chiroqlari yonib qolgandi. Chuqur nafas oldim. Havo, biroz changga aralashgan bo‘lsa ham, menga g‘oyat toza va yengillatuvchi tuyuldi. Sekin-sekin yurdim.

Ertasi kuni, tushga yaqin, Hamdining shirkatiga bordim. Holbuki kecha kechqurun uyidan chiqqanimda bunga hech niyatim yo‘q edi. Aslida u aniq bir va’da ham bermagandi. «Ko‘ramiz, biror narsa o‘ylaymiz, biror narsa qilamiz!» kabi, murojaat qilgan har bir saxovatpeshadan eshitishga o‘rganib qolgan siyqa so‘zlar bilan meni kuzatgandi. Shunga qaramay bordim. Ichimda umiddan ko‘ra, negadir, o‘zimni xo‘rlangan holda ko‘rish istagi bor edi. Go‘yo nafsimga: «Kecha kechqurun churq etmay tingladingmi, uning senga nisbatan valine’mat qiyofasiga kirishiga rozi bo‘ldingmi, qani endi, buni oxirigacha yetkazish kerak, sen bunga loyiqsan!» demoqchi edim.

Farrosh meni avval kichkina bir xonaga olib kirib kuttirdi. Hamdining huzuriga kirganimda yuzimda yana o‘sha kechagi ahmoqona tabassum turganini sezdim va o‘zimga battar jahlim chiqdi.

Hamdi oldida yoyilib yotgan bir talay qog‘ozlar va kirib-chiqib turgan bir talay xizmatchilar bilan band edi. Menga boshi bilan bir stulni ko‘rsatdi va ishini davom ettirdi. Qo‘lini siqishga jur’at qilolmay, stulning chetiga omonatgina o‘tirdim. Endi uning qarshisida chindan ham boshlig‘im, hatto valine’matimdek bir sarosima his qilar va shunchalik tubanlashgan menligimga bu muomalani rostdan ham munosib ko‘rardim. Kecha kechqurun meni yo‘lda avtomobiliga olgan maktabdoshim bilan o‘n ikki soatdan sal ko‘proq vaqt ichida oramizda qanchalar katta masofa paydo bo‘lgan edi? Odamlar orasidagi munosabatlarni tartibga soladigan omillar naqadar kulgili, naqadar yuzaki, naqadar bo‘sh va ayniqsa asl insoniylik bilan naqadar kam aloqasi bor narsalar edi...

Kecha kechqurundan beri na Hamdi, na men aslida o‘zgarmagandik; nima bo‘lsak, yana o‘sha edik; shunga qaramay, uning men haqimda, mening u haqida bilib olgan ba’zi narsalarimiz, ba’zi mayda va tafsilotga oid narsalar bizni turli yo‘nalishlarga olib ketgandi... Ishning eng g‘alati tomoni shunda ediki, ikkimiz ham bu o‘zgarishni boricha qabul qilar va tabiiy deb bilardik. Mening jahlim Hamdidan ham, o‘zimdan ham emas, faqat bu yerda ekanligimdan edi.

Xona bo‘shab qolgan bir lahzada do‘stim boshini ko‘tarib:

«Senga bir ish topdim!» dedi. Keyin yuzimga o‘sha dadil va ma’noli ko‘zlarini tikib, qo‘shib qo‘ydi: «Ya’ni bir ish o‘ylab topdim. Charchatadigan narsa emas. Ba’zi banklarda, ayniqsa o‘zimizning bankda ishlarimizni kuzatib borasan... Go‘yo shirkat bilan banklar orasidagi aloqa xodimi kabi bir narsa... Bo‘sh vaqtlaringda ichkarida o‘tirasan, o‘z ishlaringni qilasan... Xohlaganingcha she’r yoz... Men direktor bilan gaplashdim, tayinlanishingni rasmiylashtiramiz... Lekin hozircha senga juda ko‘p berolmaymiz: qirq-ellik lira... Keyinchalik, albatta, ko‘payadi! Qani bo‘lmasa... Omad!..»

Kreslosidan turmay qo‘lini uzatdi. Yaqinlashib, minnatdorchilik bildirdim. Yuzida, menga yaxshilik qilgani uchun, samimiy bir mamnunlik bor edi. Uning aslida hech ham yomon odam emasligini, faqat mavqeining talablarini bajarayotganini va bu, ehtimol, chindan ham zarur bo‘lishi mumkinligini o‘yladim. Lekin tashqariga chiqqach, yo‘lakda bir muddat to‘xtab qoldim va u menga tushuntirgan xonaga borish bilan bu yerni tashlab ketish orasida ancha ikkilandim. Keyin sekin-sekin, boshimni egib, bir necha qadam yurib, birinchi uchragan farroshdan tarjimon Raif afandining xonasini so‘radim. Odam qo‘li bilan noaniq bir eshikni ko‘rsatdi va o‘tib ketdi. Yana to‘xtadim. Nega tashlab keta olmayotgandim? Qirq liralik oyligimni qurbon qila olmayotgandimmi? Yoki Hamdiga nisbatan uyat bir ish qilib qo‘yishdan cho‘chiyotgandimmi? Yo‘q! Oylardan beri davom etayotgan ishsizlik, bu yerdan chiqsam qayerga borishimni, qayerdan ish izlashimni bilmaslik... Va endi butunlay changaliga tushib qolgan jur’atsizlik... Mana meni o‘sha qorong‘i yo‘lakda ushlab turgan va u yerdan o‘tadigan boshqa farroshni kutishga undagan narsalar shular edi.

Nihoyat tavakkal bir eshikni qiya ochdim va ichkarida Raif afandini ko‘rdim. Uni ilgari tanimasdim. Shunga qaramay, stoli ustiga engashib o‘tirgan bu odam boshqa birov bo‘lishi mumkin emasligini darhol his qildim. Keyinroq bu ishonch qayerdan kelganini o‘yladim. Hamdi menga: «Bizning nemis tili tarjimonimiz Raif afandining xonasiga sen uchun stol qo‘ydirdim, o‘zi jimgina, ovozi chiqmaydigan, Xudoning bir bandasi, hech kimga zarari tegmaydi», degandi. Keyin hammaga «bay», «bayan» deyiladigan bu paytlarda undan hali ham «afandi» deb gapirardi. Ehtimol, bu ta’riflar xayolimda yaratgan qiyofa u yerda ko‘rganim oqargan sochli, toshbaqa kosasidan gardishli ko‘zoynak taqqan, soqoli o‘sib ketgan odamga juda o‘xshagani uchun hech tortinmay ichkari kirgan va boshini ko‘tarib, parishon ko‘zlari bilan menga qaragan zotdan:

«Raif afandi sizmisiz, to‘g‘rimi?» deb so‘ragandim.

Qarshimdagi odam bir muddat menga tikilib qaradi. Keyin yengil va go‘yo qo‘rqoq bir ovozda:

«Ha, menman! Siz ham, shekilli, bizga kelgan xodimsiz. Hozirgina stolingizni tayyorlashdi. Marhamat, xush kelibsiz!» dedi.

Stulga o‘tib o‘tirdim. Stol ustidagi xira siyoh dog‘larini, chiziqlarni tomosha qila boshladim. Notanish odam bilan yuzma-yuz o‘tirilganda odat bo‘lganidek, xonadoshimni yashirincha o‘rganmoqchi, o‘g‘rincha nigohlar bilan u haqda dastlabki — va albatta noto‘g‘ri — tasavvurlar hosil qilmoqchi edim. Ammo uning bu istakni hech sezmaganini va boshini yana oldidagi ishga egib, go‘yo men xonada yo‘qdek band bo‘lganini ko‘rdim.

Tushgacha shu ahvol davom etdi. Men endi ko‘zlarimni bemalol qarshimdagi odamga tikib olgandim. Qisqa qirqilgan sochlarining tepasi siyraklasha boshlagandi. Kichkina quloqlari ostidan bo‘yniga tomon ko‘p ajinlar cho‘zilgan edi. Uzun va ingichka barmoqli qo‘llarini oldidagi qog‘ozlar orasida yurgizar va qiynalmay tarjima qilardi. Ora-sira topa olmagan bir so‘zni o‘ylayotgandek ko‘zlarini ko‘tarar va nigohlarimiz to‘qnashganda yuzida tabassumga o‘xshash bir harakat paydo bo‘lardi. Yondan va yuqoridan qaraganda ancha keksa ko‘rinsa-da, chehrasi, ayniqsa bunday jilmaygan lahzalarda, kishini hayratga soladigan darajada sodda va bolalarcha ifodaga ega edi. Sariq, uchlari qirqilgan mo‘ylovi bu ifodani yanada kuchaytirardi.

Tushlikka ketayotganimda, uning o‘rnidan qimirlamaganini, stolining tortmalaridan birini ochib, oldiga qog‘ozga o‘ralgan non va kichkina bir ovqat idishini chiqarganini ko‘rdim. «Yoqimli ishtaha!» deb xonani tark etdim.

Kunlar davomida bir xonada yuzma-yuz o‘tirsak ham, deyarli hech narsa gaplashmadik. Boshqa bo‘limlardagi xodimlarning ko‘plari bilan tanishgan, hatto kechqurunlari birga chiqib, bir qahvaxonada nard o‘ynashni ham boshlagandik. Ulardan bilishimcha, Raif afandi muassasaning eng eski xodimlaridan ekan. Bu shirkat tashkil topishidan ham oldin, hozir biz bog‘liq bo‘lgan bankning tarjimoni ekan, u yerga qachon kelganini hech kim eslamasdi. Boshida ancha katta oilasi borligi, olgan maoshi bilan zo‘rg‘a kun ko‘rishi aytilardi. Shunchalik staji bo‘la turib, unga-bunga pulni ayamay sochadigan shirkat nega uning maoshini oshirmasligini so‘raganimda, yosh xodimlar kulib: «Lapashangning biri-da, shuning uchun. Tilni durustroq bilishi ham shubhali!» derdilar. Holbuki uning nemis tilini juda yaxshi bilishini va qilgan tarjimalari juda to‘g‘ri va chiroyli ekanini keyinroq bildim. Yugoslaviyaning Sushak porti orqali keladigan shumtol va oq qarag‘ay taxtalarining sifatiga yoki shpal teshadigan mashinalarning ishlash usuli va ehtiyot qismlariga oid bir xatni osongina tarjima qilar, turkchadan nemischaga o‘girgan shartnoma va kelishuvlarni shirkat direktori hech ikkilanmay manzillariga jo‘natardi. Bo‘sh qolgan paytlarida stol tortmasini ochib, undan tashqariga chiqarmay, xayolchan kitob o‘qiyotganini ko‘rib, bir kuni: «Nima u, Raif bey?» deb so‘ragandim. Go‘yo bir aybni qilayotganda ushlab olgandek qizarib ketgan, duduqlanib: «Hech... Nemischa roman!» degan va darhol tortmani yopgandi. Shunga qaramay, shirkatda hech kim uning chet tilini bilishi mumkinligiga ishonmasdi. Balki haqli ham edilar, chunki qiliqlari va o‘zini tutishida til biladigan odamning qiyofasi aslo yo‘q edi. Gapirganda og‘zidan chet so‘z chiqqanini, qachondir til bilishi haqida gapirganini hech kim eshitmagan; qo‘lida yoki cho‘ntagida chet gazeta va jurnallari ko‘rilmagandi. Xullas, butun borlig‘i bilan: «Biz yevropacha bilamiz!» deb haykiradigan odamlarga o‘xshash hech bir tomoni yo‘q edi. Bilimiga tayanib maoshini oshirishni so‘ramasligi, boshqa va serdaromad ishlar qidirmasligi ham u haqdagi bu fikrni kuchaytirardi.

Ertalablari aynan vaqtida kelar, tushlikni xonasida yer, kechqurunlari mayda-chuyda xaridlarini qilgach, darhol uyiga ketardi. Bir necha marta taklif qilgan bo‘lsam ham, qahvaxonaga borishga rozi bo‘lmadi. «Uyda kutishadi!» dedi. Baxtli oila boshlig‘i, deb o‘yladim, bola-chaqasiga tezroq yetishga oshiqyapti. Keyin aslo bunday emasligini ko‘rdim, lekin bular haqida keyinroq gapiraman. Uning bu intizomi va tirishqoqligi idorada xo‘rlanishiga to‘sqinlik qilmasdi. Bizning Hamdi Raif afandining tarjimalarida kichkina bir mashinkadagi xatoni topsa, darhol bechora odamni chaqirtirar, ba’zan bizning xonagacha kelib, uni tuzukkina koyirdi. Boshqa xodimlarga nisbatan doimo ehtiyotkorroq bo‘lgan va har biri qandaydir tanish-bilishga tayangan bu yigitlardan yomon javob olishdan cho‘chiydigan do‘stimning, o‘ziga aslo qarshi javob qaytarishga jur’at qilolmasligini bilgan Raif afandini shunchalik ezishi, bir necha soat kechikkan tarjima uchun qip-qizarib, butun binoga eshittirib baqirishi juda oson tushunilardi: odamlarni o‘z jinsidan bo‘lgan birov ustida qudrat va vakolatini sinab ko‘rishchalik shirin mast qiladigan nima bor? Ayniqsa, buni qilish imkoniyati qandaydir nozik hisob-kitoblar tufayli faqat muayyan ba’zi kishilarga nisbatan o‘zini ko‘rsatsa.

Raif afandi ora-sira kasal bo‘lib, idoraga kelmasdi. Bular ko‘pincha ahamiyatsiz shamollashlar edi. Ammo yillar oldin boshidan o‘tkazganini aytgan bir plevrit uni o‘ta ehtiyotkor qilib qo‘ygandi. Kichkina tumovda ham darhol uyiga qamalib olar, tashqariga chiqqanida qavat-qavat jun ichki kiyimlar kiyar, idorada bo‘lgan paytlarida aslo deraza ochtirmas va kechqurunlari bo‘yniga, quloqlariga sharflar o‘rab, qalin, ammo biroz eskirgan paltosining yoqasini yaxshilab ko‘tarmasdan ketmasdi. Kasal paytlarida ham ishini e’tiborsiz qoldirmasdi. Tarjima qilinadigan yozuvlar bir xizmatchi orqali uyiga yuborilar va bir necha soatdan keyin olib kelinardi. Shunga qaramay, direktorning va bizning Hamdining Raif afandiga nisbatan muomalasida: «Qara, seni shu injiq, kasalmand holingga qaramay haydamayapmiz!» demoqchi bo‘lgan bir narsa bor edi. Buni har zamonda yuziga solishdan ham tortinmas, bir necha kunlik yo‘qlikdan keyin har kelishida bechorani: «Xo‘sh? Inshoolloh, endi tugadimi?» degan zaharxanda «tuzalib keting»lar bilan kutib olishardi.

Shunday bo‘lsa-da, endi men ham Raif afandidan zerika boshlagandim. Shirkatda unchalik ko‘p o‘tirmasdim. Qo‘limda bir hujjat sumkasi bilan banklarni va buyurtmalarini qabul qiladigan davlat idoralarini kezar; ora-sira bu hujjatlarni tartibga solib, direktorga yoki uning o‘rinbosariga tushuntirish berish uchun stolim yoniga o‘tirardim. Shunga qaramay, qarshimdagi stolda tirikligiga shubha uyg‘otadigan darajada qimirlamay o‘tiradigan, tarjima qiladigan yoki tortmasidagi «nemischa romanini» o‘qiydigan bu odamning rostdan ham ma’nosiz va zerikarli bir maxluq ekaniga ishonch hosil qilgandim. Ruhida biror narsasi bo‘lgan kishi ularni ifoda etish istagiga qarshi tura olmaydi, deb o‘ylar, shunchalik jim va loqayd odamning ichida o‘simliklarnikidan unchalik farq qilmaydigan bir hayot bor, deb taxmin qilardim: mashina kabi bu yerga kelar, ishlarini bajarar, men tushunolmaydigan bir odat bilan qandaydir kitoblarni o‘qir va kechqurunlari xaridini qilib uyiga qaytardi. Ehtimol, bir-biriga aynan o‘xshaydigan bu bir talay kunlar va hatto yillar ichida kasallik paytlari yagona o‘zgarish edi. Hamkasblarning aytishicha, u azaldan shunday yashab kelgan ekan. Uning biror tarzda hayajonlanganini shu paytgacha ko‘rgan odam yo‘q edi. Boshliqlarining eng o‘rinsiz, eng nohaq ayblovlariga hamisha o‘sha osoyishta va ifodasiz nigoh bilan javob qaytarar, qilgan tarjimalarini mashinkachiga berib-olarkan, hamisha o‘sha ma’nosiz tabassum bilan iltimos va minnatdorchilik bildirardi.$kitap$, 1132) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 1, $kitap$2-bob$kitap$, $kitap$Bir kuni yana, faqat mashinkachilar Raif afandiga e’tibor bermaganlari tufayli kechikib qolgan bir tarjima uchun Hamdi bizning xonagacha kelib, ancha qattiq ovozda:

«Yana qancha kutamiz? Sizga shoshilinch ishim bor, ketaman, dedim. Hali ham Vengriya shirkatidan kelgan xatning tarjimasini keltirmadingiz!» deb baqirgandi.

U esa stulidan shoshib qaddini rostlab:

«Men tugatdim, janob! Xonimlar hech yozib ulgurmadilar. Ularga boshqa ishlar berilgan ekan!» dedi.

«Men sizga bu ish hammasidan shoshilinch, demaganmidim?»

«Ha, janob, men ham ularga aytdim!»

Hamdi battarroq baqirdi:

«Menga javob qaytarish o‘rniga, sizga topshirilgan ishni qiling!»

Va eshikni qarsillatib chiqib ketdi.

Raif afandi ham uning ortidan chiqib, mashinkachilarga yana yalinish uchun ketdi.

Men bu butun ma’nosiz sahna davomida menga bir qarab qo‘yishni ham lozim ko‘rmagan Hamdini o‘yladim. Shu payt yana ichkari kirgan nemis tili tarjimoni o‘rniga o‘tirib, boshini egdi. Yuzida kishini hayratga, hatto g‘azabga soladigan o‘sha sarsilmas osoyishtalik bor edi. Qo‘liga qalam olib, bir qog‘ozga nimadir chiza boshladi. Yozuv yozmayotgan, qandaydir chiziqlar tortayotgan edi. Ammo bu harakati asabiy odamning o‘zi sezmagan holda biror narsa bilan mashg‘ul bo‘lishi emasdi. Hatto lablarining chetida, sariq mo‘ylovining shundoq pastida, o‘ziga ishongan bir tabassum paydo bo‘lganini ko‘rgandek edim. Qo‘li qog‘oz ustida sekin-sekin harakatlanar va u har zamonda to‘xtab, ko‘zlarini qisib, oldiga qarardi. Ko‘rgan narsasidan mamnun ekanini yuzini qoplagan o‘sha arang sezilar-sezilmas jilmayishdan anglardim. Nihoyat qalamni yoniga qo‘ydi, chizgan qog‘ozini uzoq tomosha qildi. Men ko‘zimni uzmay unga qarab turardim. Bu safar yuzida butunlay yangi bir ifoda paydo bo‘lganini ko‘rib hayron qoldim: go‘yo kimgadir achinayotgandek bir holi bor edi. Qiziqishdan o‘rnimda o‘tirolmay qoldim. Turmoqchi bo‘lgan paytimda u qaddini rostladi, yana mashinkachilar xonasiga ketdi. Darhol sapchib turdim, bir qadamda qarshidagi stolga yetdim va Raif afandi ustiga nimadir chizgan qog‘ozni oldim. Unga bir ko‘z tashlaganimda hayratdan qotib qoldim.

Kaft barobar qog‘oz ustida Hamdini ko‘rayotgandim. Besh-o‘nta oddiy, ammo g‘oyat mohirona chiziq ichida butun qiyofasi bilan u turardi... Boshqalar aynan shu o‘xshashlikni topishiga unchalik ishonmayman, hatto birma-bir tekshirilsa, ehtimol, hech bir joyi o‘xshamasdi, lekin uning biroz avval xonaning o‘rtasida qanday bor ovozi bilan baqirganini ko‘rgan odam uchun adashishga imkon yo‘q edi. Hayvoniy bir g‘azab va ta’riflab bo‘lmaydigan bir pastkashlik bilan to‘rtburchak shaklida ochilib turgan bu og‘iz; qaragan joyini teshib o‘tmoqchi bo‘lsa-da, ojizlik ichida bo‘g‘ilib qolganga o‘xshagan, chiziq holidagi bu ko‘zlar; qanotlari mubolag‘ali tarzda yonoqlargacha kengayib, chehraga yanada vahshiyroq ifoda beradigan bu burun... Ha, bu bir necha daqiqa avval shu yerda turgan Hamdining, to‘g‘rirog‘i, uning ruhining surati edi. Ammo hayratimning asl sababi bu emasdi: men shirkatga kirganimdan beri, ya’ni oylardan beri, Hamdi haqida bir-biriga zid bir talay hukmlar chiqarib yurardim. Uni ba’zan oqlashga urinar, ko‘pincha esa mensimasdim. Asl shaxsiyatini hozirgi mavqei unga bergan shaxsiyat bilan bir-biriga aralashtirib yuborar, keyin ularni ajratmoqchi bo‘lar va butunlay boshi berk ko‘chaga kirib qolardim. Mana, Raif afandi bir necha chiziq bilan o‘rtaga qo‘ygan Hamdi men uzoq vaqtdan beri ko‘rishni istagan, lekin hech ko‘ra olmagan odam edi. Yuzining butun ibtidoiy va vahshiy ifodasiga qaramay, achinarli bir tomoni bor edi. Zolimlik bilan bechoralikning qo‘shilishi hech qayerda bunchalik aniq ko‘rsatilmagan. Go‘yo o‘n yillik do‘stimni ilk bor bugun chindan tanigandek edim.

Ayni paytda bu surat menga birdaniga Raif afandini ham tushuntirib bergandi. Endi uning sarsilmas osoyishtaligini, odamlar bilan munosabatlaridagi g‘alati tortinchoqligini juda yaxshi tushunardim. Atrofini bunchalik yaxshi taniydigan, qarshisidagining naq ichini bunchalik o‘tkir va aniq ko‘radigan odamning hayajonlanishiga va biror kishidan jahli chiqishiga imkon bormidi? Bunday odam oldida butun kichikligi bilan tipirchilayotgan kishiga qarshi tosh kabi turishdan boshqa nima ham qila olardi? Barcha qayg‘ularimiz, umidsizliklarimiz, g‘azablarimiz qarshimizga chiqqan voqealarning tushunilmagan, kutilmagan tomonlariga qaratilgandir. Har narsaga tayyor turgan va kimdan nima kelishi mumkinligini biladigan odamni larzaga solish mumkinmi?

Raif afandi men uchun yana qiziqarli bir mohiyat kasb etgandi. Boshimda u haqda, biroz avval paydo bo‘lgan yorug‘likka qaramay, ko‘p ziddiyatlar borligini sezardim. Qo‘limdagi suratning chiziqlaridagi aniqlik uning havaskor qo‘lidan chiqmaganini ko‘rsatardi. Buni chizgan kishi uzoq yillar rassomlik bilan shug‘ullangan bo‘lishi kerak edi. Bu yerda faqat qaraganini chindan ko‘radigan ko‘z emas, ko‘rganini butun nozikliklari bilan qayd eta biladigan mahorat ham bor edi.

Eshik ochildi. Qo‘limdagini tezda stolga qo‘ymoqchi bo‘ldim, ammo kech qolgandim. Vengriya shirkatidan kelgan xatning tarjimalari bilan menga tomon kelayotgan Raif afandiga, uzr so‘ragandek:

«Juda chiroyli surat...» dedim.

Uning sarosimaga tushishini, sirini fosh qilishimdan qo‘rqishini o‘ylagandim. Aslo bunday bo‘lmadi. Har doimgi begona va parishon kulgisi bilan qog‘ozni qo‘limdan olib:

«Yillar oldin bir muddat rassomlik bilan shug‘ullangandim!...» dedi. «Ora-sira qo‘l odati bilan nimalarnidir chizib qo‘yaman... Ko‘ryapsiz-ku, ma’nosiz narsalar... Zerikkanimdan-da...»

Suratni kaftida g‘ijimlab, qog‘oz savatiga tashladi.

«Mashinkachi xonimlar juda shoshib yozishibdi!» deb g‘o‘ldiradi. «Har holda xatolar bordir, lekin o‘qishga tutinsam, Hamdi beyning jahlini battar chiqaraman... Haqi ham bor... Bersam bo‘lar...»

Yana tashqariga chiqdi. Ko‘zlarim bilan uni kuzatdim. «Haqi ham bor, haqi ham bor!» deb o‘zimcha ming‘irlardim.

Shundan keyin Raif afandining har bir holi, chindan ham ma’nosiz va ahamiyatsiz harakatlari ham meni qiziqtira boshladi. U bilan gaplashish, asl qiyofasi haqida biror narsa bilib olish uchun har bir imkoniyatdan foydalanishga tutindim. U mening bu ortiqcha yopishqoqligimni sezmagandek ko‘rindi. Menga nisbatan nazokatli, ammo hamisha orada bir bo‘shliq qoldiradigan munosabatini saqladi. Do‘stligimiz tashqaridan qanchalik ilgarilamasin, ichi menga hamisha yopiq qoldi. Hatto oilasini, bu oiladagi ahvolini yaqindan ko‘rganimda, u haqdagi qiziqishim butunlay ortdi. Unga yaqinlashish uchun qo‘ygan har bir qadamim meni ko‘plab yangi jumboqlarga ro‘para qilardi.

Uyiga ilk bor odatiy kasalliklaridan birida bordim. Hamdi ertagacha tarjima qilinishi kerak bo‘lgan bir yozuvni farrosh orqali yubormoqchi edi:

«Menga ber, ham ko‘rib kelgan bo‘laman», dedim.

«Juda soz... Qara-chi, nima bo‘libdi. Bu safar ancha cho‘zilib ketdi!»

Chindan ham bu safar kasalligi biroz uzoq davom etgandi. Bir haftadan beri shirkatga kelmayotgandi. Farroshlardan biri Ismetposho mahallasidagi uyni tushuntirib berdi. Fasl qish o‘rtalari edi. Erta qorong‘i tushadigan ko‘chalarda yura boshladim. Anqaraning asfalt yotqizilgan yo‘llariga sira o‘xshamaydigan, toshlari buzuq tor mahallalardan o‘tdim. Ketma-ket ko‘tarilish va tushishlar bor edi. Uzun bir yo‘lning oxirida, go‘yo shahar tugaydigan joylarda chapga burildim va burchakdagi qahvaxonaga kirib uyni so‘rab bildim: tosh va qum uyilgan bo‘sh yerlar orasida yolg‘iz turgan ikki qavatli, sariq bo‘yalgan bino. Raif afandi pastki qavatda yashashini bilardim. Qo‘ng‘iroqni bosdim. Eshikni o‘n ikki yoshlardagi bir qizcha ochdi. Otasini so‘raganimda, sun’iy bir qiliq bilan yuzini burishtirib, lablarini burib:

«Marhamat!» dedi.

Uyning ichi aslo men o‘ylagandek emasdi. Oshxona sifatida ishlatilayotgani bilinib turgan dahlizda katta, ochilib-yopiladigan stol, chetda ichi billur to‘plamlar bilan to‘la bufet bor edi. Polda chiroyli Sivas gilami yotar, yondagi oshxonadan ovqat hidlari taralardi. Qiz meni avval mehmonxonaga olib kirdi. Bu yerdagi jihozlar ham chiroyli, hatto qimmatbaho narsalar edi. Qizil baxmal kreslolar, past yong‘oq stolchalar va bir chetda ulkan radio xonani to‘ldirib turardi. Har tomonda, stollar ustida va divanlarning suyanchig‘ida nozik to‘qilgan, krem rangli to‘r yopinchiqlar bor edi. Devorlarda yonma-yon kelin-kuyov suratlari va kema shaklida yozilgan «Omantu» lavhasi osilgan edi.

Kichkina qiz bir necha daqiqadan keyin qahva olib keldi. Yuzida negadir hamon o‘sha meni kamsitmoqchi, ustimdan kulmoqchi bo‘lgan erka ifoda bor edi. Finjonni qo‘limdan olarkan:

«Dadam betoblar, janob, to‘shakdan turolmayaptilar, siz ichkariga marhamat qiling!» dedi. Buni aytarkan, mening bu nazokatli muomalaga aslo loyiq emasligimni qosh-ko‘zi bilan anglatmoqchi bo‘lgandek edi.

Raif afandi yotgan xonaga kirganimda butunlay hayron qoldim. Bu yer uyning boshqa tomonlariga sira o‘xshamaydigan, go‘yo internat yotoqxonasi yoki kasalxona palatasi kabi yonma-yon bir talay oq karavotlar terilgan kichkina xona edi. Raif afandi bu karavotlardan birida, oq choyshablar ostida yarim o‘tirgan holda yotar va ko‘zoynagi ortidan menga salom berishga urinardi. O‘tirish uchun stul qidirdim. Xonadagi ikkala stulning ustida ham jun kofta, ayollar paypog‘i, egnidan yechib tashlangan bir nechta ipak ko‘ylak to‘lib yotardi. Bir chetda, eshigi yarim ochiq turgan, olcha rangiga bo‘yalgan arzon kiyim javonining ichida tartibsiz osilgan ko‘ylaklar, kostyumlar va ularning ostida tugilgan tugunlar bor edi. Xonada kishini hayratga soladigan bir betartiblik hukm surardi. Raif afandining bosh tomonidagi tumbochka ustida, tunuka patnis ichida tushdan qolgani bilinib turgan iflos sho‘rva likopchasi, og‘zi ochiq kichkina grafin va ularning yonida shisha yoki tyubiklar ichida bir talay dori turardi.

Bemor:

«Mana bu yerga o‘tiravering, jonim!» deb karavotning oyoq tomonini ko‘rsatdi.

Omonatgina o‘tirdim. Qarshimdagi odamning egnida tirsaklari teshilgan, ola-bula, jundan to‘qilgan ayollar koftasi bor edi. Boshini karavotning oq temirlariga suyagandi. Kiyimlari men o‘tirgan tomonda, karavotning oyoq tomonida ustma-ust osilib turardi.

Xonani ko‘zdan kechirayotganimni sezgan uy egasi:

«Men bu yerda bolalar bilan birga yotaman... Xonani ostin-ustin qilib yuborishadi... Uy o‘zi kichkina, sig‘ishmaymiz ham...» dedi.

«Ko‘pchilikmisizlar?»

«Ha, ancha! Bir voyaga yetgan qizim bor; litseyda o‘qiydi. Yana siz ko‘rgan qizim... Keyin qaynsinglim bilan eri, ikki qaynim... Hammamiz birga yashaymiz. Qaynsinglimning ham bolalari bor... Ikkita... Anqarada uy dardi ma’lum. Alohida chiqishga imkon yo‘q...»

Shu payt tashqarida har zamonda qo‘ng‘iroq jiringlar, shovqindan va baqir-chaqir suhbatlardan uyga oila a’zolaridan biri kelgani anglashilardi. Bir mahal xonaning eshigi ochildi. Ichkariga qirq yoshlardagi, kalta qirqilgan sochlari quloqlari va yuziga to‘kilgan, to‘lachadan kelgan bir ayol kirdi, Raif afandining qulog‘iga engashib nimadir dedi. U ayolga javob bermay, meni ko‘rsatib:

«Idoradagi hamkasblarimdan...» deb tanishtirdi. «Rafiqam.»

Keyin xotiniga o‘girilib: «Pidjagimning cho‘ntagidan ol!» dedi.

Ayol bu safar qulog‘iga engashmay ming‘irladi:

«Voy, pul uchun kelmadim, kim borib oladi... Sen ham hech turolmading!»

«Nurtenni yuborib qo‘y. Uch qadamlik joy!»

«Kechasi bir qarich bolani baqqolga qanday yuboraman. Bu sovuqda, yana qiz bola... Borgin desam ham, gapimga kiradimi?»

Raif afandi o‘yladi, o‘yladi. Keyin, go‘yo nihoyat bir chora topgandek boshini silkitib:

«Boradi, boradi!» dedi va oldiga qaradi.

Ayol chiqib ketgach, menga o‘girilib:

«Bizning uyda non olish ham bir muammo... Biz kasal bo‘lib qoldikmi, yuboradigan odam topisholmaydi!» dedi.

Go‘yo bu mening vazifamdek:

«Qaynilaringiz kichkinami?» deb so‘radim. Yuzimga qaradi; javob bermadi. Hatto chehrasining ifodasi savolimni umuman eshitmagandek taassurot qoldirardi. Ammo bir necha daqiqadan keyin:

«Yo‘q, kichkina emaslar!» dedi. «Ikkovi ham ishga qatnaydi. Ular ham biz kabi xizmatchi. Boja Iqtisodiyot vazirligida, ularni bittadan ishga joylashtirdi. O‘qishmadi, qo‘llarida o‘rta maktab shahodatnomasi ham yo‘q!» Keyin birdan gapini bo‘lib so‘radi:

«Tarjima uchun biror narsa olib keldingizmi?»

«Ha... Ertaga kerak ekan. Ertalab farroshni yuborishadi!»

Qog‘ozlarni olib, yoniga qo‘ydi.

«Men kasalligingizdan ham xavotir oldim.»

«Rahmat... Ancha cho‘zildi. Jur’at qilib turolmayapman!»

Nigohlarida g‘alati bir qiziqish bor edi. Mening e’tiborim samimiymi-yo‘qmi, shuni tekshirayotgandek edi. Uni ishontirish uchun ko‘p narsalarni qilishga tayyor edim, ammo ilk bor biror tarzda hayajon ifoda etganini ko‘rganim ko‘zlari tezda avvalgi ifodasizligiga va o‘sha har doimgi bo‘m-bo‘sh tabassumga qaytdi.

Xo‘rsinib o‘rnimdan turdim. U birdan qaddini rostlab, qo‘limdan ushladi:

«Ko‘rgani kelganingiz uchun rahmat, o‘g‘lim!» dedi. Ovozida bir iliqlik bor edi. Ichimdan o‘tayotgan narsalarni sezganga o‘xshardi.

Chindan ham bugundan keyin Raif afandi bilan oramizda bir yaqinlik paydo bo‘ldi. Uning menga nisbatan muomalasi o‘zgardi, deb unchalik ayta olmayman. Ayniqsa, u men bilan samimiy bo‘ldi, menga ichini ochdi, deb da’vo qilish xayolimga ham kelmaydi. U hamon o‘sha yopiq, jimgina odam bo‘lib qoldi. To‘g‘ri, ba’zi kechqurunlari idoradan birga chiqib, uyigacha piyoda borar, hatto ba’zan ichkariga ham birga kirib, qizil jihozli mehmonxonada bittadan qahva ichardik. Ammo bu paytda yo umuman gaplashmasdik, yoki havoyi narsalardan, Anqaraning qimmatchiligidan, Ismetposho mahallasidagi yo‘laklarning buzuqligidan gaplashardik. Uyi, bola-chaqasi haqida biror narsa aytishi kamdan-kam bo‘lardi. Ora-sira: «Bizning qiz matematikadan yana yomon baho olibdi!» der, keyin darhol gapni boshqa yoqqa burardi. Men ham bu borada biror narsa so‘rashdan tortinardim. Uni ilk bor ko‘rgani borgan kechamda uchratgan oila a’zolari menda unchalik yaxshi taassurot qoldirmagandi.

Bemorning yonidan chiqib, dahlizdan o‘tayotganimda, o‘rtadagi katta stol atrofiga terilib o‘tirgan ikki yigit bilan o‘n besh-o‘n olti yoshlardagi bir qiz bir-biriga suqilib, men orqamni o‘girishimni kutmay pichirlashib kula boshlagandilar. Ustimdan kuladigan biror jihatim yo‘qligini bilardim. Ammo bular ham o‘sha yoshdagi har bir puch odam kabi birinchi uchraganining yuziga kulishni bir xil ustunlik belgisi deb hisoblaydiganlardan edi. Kichkina Nurten ham opasi va tog‘alariga taqlid qilish uchun tipirchilardi. Keyin bu uyga har borganimda xuddi shu narsani ko‘rdim. Men ham hali yosh edim, yigirma besh yoshga to‘lmagandim, ammo ba’zi yosh odamlarda ko‘rgan bu g‘alati odat — tanimagan, ilk bor ko‘rgan odamni juda kulgili narsa deb bilish ishtiyoqi — hayratimni uyg‘otardi. Raif afandining ahvoli ham unchalik yoqimli emasligini va bu olomon ichida u ortiqcha va keraksiz bir narsadek turganini payqardim.

Keyinroq, bu uyga borib-kelib yurganim sari, bu bolalarning hammasi bilan tanish-bilish bo‘lib qoldim. Aslo yomon odamlar emas edilar. Faqat bo‘m-bo‘sh, puch maxluqlar edi. Qilgan noo‘rin ishlari hammasi shundan kelib chiqardi. Ichlaridagi esnayotgan bo‘shliq qarshisida faqat boshqa odamlarni mensimaslik va tahqirlash, ularning ustidan kulish orqali o‘zlarini qoniqtirar, shaxsiyatlarini his qilardilar. Suhbatlariga e’tibor berardim. Iqtisodiyot vazirligining eng kichik ikki xodimi bo‘lgan Vedat bilan Jihodning idoradagi hamkasblarini, Raif afandining katta qizi Neclaning esa maktabdoshlarini g‘iybat qilishdan, o‘zlarida ham aynan mavjud bo‘lgan qandaydir kiyinish va xatti-harakat g‘aroyibliklarini faqat boshqalarda ko‘rib, masxara qilib, piq-piq kulishdan boshqa ishlari yo‘q edi:

«Muallaning to‘yda kiygan o‘sha libosi nima edi, voy? Hih, hih, hih!»

«Qiz bizning Orxonni qanday jerkib tashladi, bir ko‘rsang edi... Qah, qah, qah!»

Raif afandining qaynsinglisi Farhunda xonim uch va to‘rt yoshlardagi ikki bolasi bilan ovora bo‘lishdan va ularni opasiga tashlab ketish imkonini topar-topmas egniga ipak ko‘ylak ilib, shoshib-pishib bo‘yanib sayrga chiqishdan boshqa narsani o‘ylaydigan holda emasdi. Uni faqat bir necha marta bufet ustidagi oynada bo‘yalgan va jingalak qilingan sochlarini to‘rli shlyapasi ostiga joylashtirishga urinayotganda ko‘rdim. Hali ancha yosh, endigina o‘ttiz yoshlarda bo‘lishiga qaramay, ko‘zlari va og‘zining chetini son-sanoqsiz ajinlar qoplagan edi. Munchoqday moviy ko‘zlari narsalar ustida bir soniyadan ortiq to‘xtay olmas va tug‘ilgan onidan beri mahkum bo‘lgan sababsiz bir ichki siqilishni aks ettirardi. Usti-boshi hamisha qarovsiz, yuz-qo‘llari hamisha iflos va rang-ro‘yi hamisha so‘lg‘in bo‘lgan bolalaridan, go‘yo u tushunolmaydigan la’nati bir dushman boshiga solgan ikki jazodek jahli chiqar, yasanib ko‘chaga chiqadigan paytda iflos qo‘llari bilan ustiga yopishadigan ularni yonidan qanday uzoqlashtirishni bilmasdi.

Farhunda xonimning eri, Iqtisodiyot vazirligi bo‘lim boshliqlaridan Nuriddin bey esa bizning Hamdining boshqa bir turi edi. O‘ttiz-o‘ttiz ikki yoshlardagi, jigarrang to‘lqinli sochlarini e’tibor bilan orqaga tarab, sartarosh shogirdlaridek ko‘pchitib qo‘yadigan, «Qalaysiz?» degandan keyin ham go‘yo katta bir hikmat aytgandek lablarini bir-biriga yopishtirib, boshini sekin silkitadigan odam edi. Gapirganda kishining yuziga qotib qolgan ko‘zlar bilan qarar va shu payt ko‘zlari ichida: «E, siz aytganlaringiz ham gapmi? Go‘yo siz nima bilasiz?» degan bir tabassum kezib yurardi.

Bir hunar maktabini bitirgach, charmgarlikni o‘rganish uchun negadir Italiyaga yuborilgan, ammo u yerda faqat biroz til, yana muhim odam qiliqlarini o‘rganib qaytgandi. Shunday bo‘lsa-da, hayotda muvaffaqiyat qozonish uchun muhim fazilatlari bor edi: birinchidan, o‘zini katta ishonch bilan juda yuqori mansablarga munosib ko‘rar va bilgan-bilmagan har bir sohada o‘rinli-o‘rinsiz fikrlar bildirish, istisnosiz hammani mensimaslik orqali atrofidagilarni qadr-qimmatiga ishontirardi. (Uy ahlidagi bu mensimaslik illati ularga juda hayron bo‘lgan mana shu pochchalaridan yuqqan, deb o‘ylayman.) Keyin usti-boshiga juda e’tibor berar, har kuni soqol olar, eskirgan shimlarini o‘z nazorati ostida qattiq dazmollatar, poyabzalning eng zamonaviysini, paypoqning eng xushbichimini topish uchun bir shanba kunini do‘konma-do‘kon kezishga bag‘ishlay olardi. Hatto, keyinroq bilishimcha, olgan maoshi o‘zining va xotinining kiyim-kechagiga zo‘rg‘a yetar, ikki qaynining qo‘liga tushadigan o‘ttiz beshtadan liradan ham biror foyda yo‘qligi uchun, uyning butun xarajati bizning Raif afandining arzimas maoshiga yuklangan edi. Shunga qaramay, uyda bechora choldan boshqa hammaning gapi o‘tardi. Raif afandining hali qirq yoshga yetmay qarib qolgan, bo‘shashgan etlari, kindigiga qadar osilgan ko‘kraklari bilan g‘alati bir semizlikni birlashtirgan xotini Mehriya xonim butun kunini oshxonada ovqat pishirish, bo‘sh paytlarida uyum-uyum bolalar paypog‘ini yamash va singlisining biridan-biri sho‘x «bolakaylari»ga qarash bilan o‘tkazsa ham, uy ahliga hech yoqa olmasdi. Hech kim uy qanday tebranayotganini so‘ramas, faqat har kim, o‘zini ancha yuksak hayotga loyiq ko‘rgani uchun, ovqatlarni yoqtirmaslik, har narsaga lab burib, burun jiyirish orqali yangi bir ko‘ngilsizlik chiqarardi. Nuriddin bey: «Bu qanaqa narsa, jonim?» derkan, go‘yo: «Men bergan yuzlab lira qayoqqa ketyapti, Xudo haqqi?» demoqchidek edi. Bo‘yinlariga yetti liralik sharf taqadigan qaynilar esa: «Men bu ovqatni yoqtirmadim, menga tuxum pishir...» yoki: «Men to‘ymadim, menga kolbasa qovurib ber!» deb Mehriya opalarini dasturxondan turg‘izib, oshxonaga yuborishdan hech tortinmas, keyin esa biror kechqurun non olish uchun o‘n bir tiyin kerak bo‘lsa, buni cho‘ntaklaridan berishga qizg‘anib, xonasida kasal yotgan Raif afandini ko‘zi ilingan uyqusidan uyg‘otishar; bu ham yetmagandek, uning nega hali ham tuzalmaganidan va baqqolga o‘zi bormaganidan jahllari chiqardi.

Uyning mehmonlar ko‘ziga ko‘rinmaydigan qismlaridagi parishonlikka qarama-qarshi o‘laroq, dahlizdagi va mehmonxonadagi tartib ma’lum darajada Neclaning ishi edi. Ammo boshqalar ham munosabatda bo‘ladigan tanishlariga nisbatan uylarining yuziga shu tarzda niqob kiydirishni ma’qul ko‘rishgandi.

Shu sababli, hatto o‘zlari ham qatnashib, mebel do‘konlariga yillar davomida bo‘lib-bo‘lib to‘lov qilishgan, ancha qiyinchilikka chidashgandi. Ammo endi qizil baxmal to‘plamlar mehmonlarni tahsin bilan bosh silkitishga undar va o‘n ikki lampali radio butun mahallani shovqinga ko‘mib yubora olardi. Oynali bufetda terilib turgan oltin hal berilgan billur ichkilik to‘plami esa tez-tez olib kelib birga aroq ichadigan do‘stlari oldida Nuriddin beyni aslo uyatga qo‘ymasdi.

Bu barcha yuklarni tortadigan Raif afandi bo‘lsa ham, uyda uning bo‘lishi bilan bo‘lmasligi teng edi. Eng kichigidan eng kattasigacha hamma uni sezmagandek ko‘rinardi. U bilan kundalik ehtiyojlar va pul masalalaridan boshqa narsa haqida gaplashmasdilar; ko‘pincha bularni ham Mehriya xonim orqali hal qilishni afzal ko‘rardilar. Go‘yo jonsiz bir mashina ertalab qandaydir buyurtmalar bilan tashqariga qo‘yib yuborilar, kechqurun qo‘llari to‘la holda qaytardi. Besh yil oldin, Farhunda xonimga uylanmoqchi bo‘lgan paytlarda, Raif beyning ortidan qolmagan, unga yoqish uchun turli-tuman rollarni o‘ynagan, unashtiruvdan keyin uyga har kelishida bo‘lajak bojasiga ham ko‘nglini oladigan biror narsa olib kelishni unutmagan Nuriddin bey ham endi bunchalik ma’nosiz odam bilan bir uyda yashashdan siqilayotgandek edi. Uning nega ko‘proq pul topmasligidan, nega hashamatliroq hayot ta’minlamasligidan jahllari chiqardi, lekin ayni paytda uning hech narsa, ahamiyatsiz va qadrsiz bir nol ekaniga amin edilar. Ancha aqli raso odamga o‘xshagan Necla bilan hali boshlang‘ich maktabda o‘qiyotgan Nurten ham, ehtimol pochchalari, xolalari va tog‘alarining ta’sirida, otalariga nisbatan umumiy kayfiyatga moslashgan edilar. Unga ko‘rsatgan muhabbatlarida bir majburiyatdan qutulayotgandek shoshqaloqlik; uning kasalligiga qiziqishlarida esa bir faqirga ko‘rsatiladigan yolg‘on shafqat kabi sun’iylik bor edi. Faqat xotini, yillardan beri bir soniya ham yengillamaydigan ishlar va tirikchilik g‘amlari bilan biroz ahmoqlashib qolganga o‘xshagan Mehriya xonim eri bilan qo‘lidan kelganicha mashg‘ul bo‘lar, uni o‘z farzandlari tomonidan kamsitilmasligi, xo‘rlanmasligi uchun harakat qilardi.$kitap$, 1129) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 2, $kitap$3-bob$kitap$, $kitap$Kechki ovqatda mehmon bo‘lgan paytlarda ukalarining yoki Nuriddin beyning «Pochcha borib olib kelaversin!» deb baland ovozda buyurishlariga yo‘l qo‘ymaslik uchun erini yotoqxonaga tortib, shirin bo‘lishga urinayotgan ovozda: «Qani, mana bu baqqoldan sakkizta tuxum bilan bir shisha aroq olib kel. Hozir ularni dasturxondan turg‘izmaylik!» derdi, lekin eri bilan o‘zining bu dasturxonlarga nega o‘tirmasliklarini, qirq yilda bir marta shunday qilib qolishsa, nega go‘yo boshqalarga nisbatan hurmatsizlik qilgandek noxush nigohlarga duch kelishlarini endi o‘zi ham o‘ylamas, ehtimol buni sezmasdi ham.

Raif afandining ham xotiniga nisbatan g‘alati bir mehribonligi bor edi. Oylardan beri egniga bir marta ham oshxona kiyimidan boshqa narsa kiyishga vaqt topolmagan bu ayolga chindan achinayotgandek edi. Ora-sira:

«Qalaysan, xonim, bugun juda charchadingmi?» deb so‘rar, ba’zan uni qarshisiga o‘tqazib, bolalarning sinfdan sinfga o‘tish ahvoli, yaqinlashayotgan bayramning xarajatlari haqida gaplashardi.

Ammo boshqa oila a’zolariga nisbatan eng kichik ma’naviy rishta bilan bog‘langanini ko‘rsatadigan belgilar yo‘q edi. Ba’zan katta qiziga ko‘zlarini tikar, undan nimadir, iliq, shirin bir narsa kutayotgandek turardi. Ammo bu lahzalar tezda o‘tib ketar, farzandining ma’nosiz bir noz-karashmasi, o‘rinsiz bir kulgisi bilan go‘yo oradagi bo‘shliq birdaniga o‘zini ko‘rsatib qo‘yardi.

Raif afandining bu holatlari ustida ko‘p o‘yladim. Bunday odamning — qanday odamning, buni men ham bilmasdim, lekin uning ko‘ringanidek emasligiga amin edim — ha, bunday odamning o‘ziga eng yaqin kishilardan ataylab qochishi mumkin emasdi. Butun gap atrofidagilarning uni tanimasligida edi, u esa o‘zini tanitish uchun biror harakat qiladigan odam emasdi. Shundan keyin oradagi muzni eritishga, bu odamlarning bir-biriga nisbatan his qiladigan dahshatli begonaligini yo‘qotishga imkon yo‘q edi. Odamlar bir-birini tanish qanchalik qiyinligini bilganlari uchun bu mashaqqatli ishga qo‘l urishdan ko‘ra, ko‘rlar kabi tasodifan kezib yurishni va faqat to‘qnashgandagina bir-birining mavjudligidan xabardor bo‘lishni afzal ko‘radilar.

Faqat, aytganimdek, Raif afandi katta qizi Necladan nimadir kutayotgandek edi. Yuz harakatlarida, og‘zi va qo‘llarini qimirlatishda bo‘yanib yuradigan xolasiga taqlid qiladigan va butun ma’naviy kuchini ham pochchasining aqlli bo‘lib ko‘rinishidan oladigan bu qizning, bu qalin tashqi po‘stloqlarga qaramay, ichida haqiqiy insondan nimadir qolganini o‘ylatadigan belgilar mavjud edi. Otasiga nisbatan surbetligini haqorat darajasiga yetkazishga urinadigan singlisi Nurtenni koyishida ba’zan haqiqiy bir g‘azab sezilar, dasturxonda yoki xonada Raif afandi haqida juda mensimay gapirilgan paytlarda eshikni qarsillatib chiqib ketgan paytlari bo‘lardi. Ammo bu holatlar uning ichida yashirinib qolgan insoniylikning ora-sira nafas olish uchun qilgan urinishlaridan iborat edi va muhiti yillar davomida sabrli mehnat bilan yaratgan soxta shaxsiyat asl qiyofasining bosh ko‘tarishiga yo‘l qo‘ymaydigan darajada kuchli edi.

Lekin, ehtimol yoshligim bergan bir toqatsizlik bilan, Raif afandining bu go‘yo dahshatli jimligidan jahlim chiqardi. Shirkatda ham, uyda ham o‘ziga ruhan butunlay begona odamlarning uni odam o‘rnida ko‘rmasliklariga faqat chidab qolmay, bunda go‘yo qandaydir to‘g‘rilik ham topardi. To‘g‘ri, atrofidagilar tushunmaydigan, ular haqida doimo noto‘g‘ri hukm chiqariladigan odamlar vaqt o‘tishi bilan bu yolg‘izliklaridan qandaydir g‘urur va achchiq bir lazzat his qila boshlashlarini bilardim, ammo ular hech qachon atrofdagilarning bu xatti-harakatini haqli deb topishlarini tasavvur qila olmasdim.

Ko‘p munosabatlar bilan uning hislari o‘tmaslashgan odam emasligini payqagandim. Hatto buning aksicha, juda ta’sirchan, g‘oyat nozik nigohli va diqqatli edi. Faqat oldiga qarab turgandek ko‘rinadigan ko‘zlaridan hech narsa qochib qutulmasdi. Bir kuni menga olib kelinadigan qahva uchun qizlarining tashqarida bir-birlari bilan past ovozda: «Sen pishir!» deb tortishayotganlarini eshitgan, churq etmagan, ammo o‘n kundan keyin uylariga ikkinchi marta borganimda darhol tashqariga ovoz berib:

«Qahva pishirmanglar, ichmaydi!» degandi.

O‘ziga og‘ir botgan bir voqeaning takrorlanishini ko‘rmaslik uchun qilgan bu harakatida meni o‘ziga mahram qilgani unga yanada ko‘proq bog‘lanib qolishimga sabab bo‘ldi.

Hali ham biror narsa gaplashmagandik. Ammo endi bundan hayron bo‘lmasdim. Uning jimgina, ovozsiz yashashi, chidashi, odamlarning zaifliklariga shafqat bilan va beadabliklariga ermak qilib qarashi yetarli bir ifoda emasmidi? Birga yurgan paytlarimizda yonimda ketayotganning inson ekanini butun kuchim bilan his qilmasmidim? Shu paytlarda odamlarning bir-birini izlashi, topishi va bir-birining ichini tomosha qilishi uchun gaplashish nega albatta zarur emasligini, nega ba’zi shoirlar tinmay tabiat go‘zalligi qarshisida yonlarida gapirmay yuradigan birovni izlashlarini tushundim. Yonimda og‘iz ochmay yuradigan, qarshimda ovoz chiqarmay ishlaydigan bu odamdan, nimani o‘rganganimni yaxshi bilmasam ham, menga yillar davomida dars bergan kishidan o‘rganishim mumkin bo‘lganidan ancha ko‘proq narsa o‘rganganimga amin edim.

Uning ham mendan mamnun ekanini his qilardim. Har bir odamga, va ilk tanishgan paytlarimizda menga nisbatan ko‘rsatgan o‘sha hurkak va tortinchoq holati qolmagandi. Faqat ba’zi kunlari birdan yovvoyilashib qolar, ko‘zlari butun ifodasini yo‘qotar, kichrayar va unga murojaat qilinganda sekin, ammo har qanday yaqinlashishni man etadigan ovozda javob berardi. Bunday paytlarida tarjima qilishni ham e’tiborsiz qoldirar, ko‘pincha qalamni yoniga qo‘yib, soatlab oldidagi qog‘ozlarni tomosha qilardi. Uning endi barcha masofalar va zamon ortiga chekinib olganini va u yerga hech kimni qo‘ymasligini sezar va hech yaqinlashishga urinmasdim. Faqat ichimni bir xavotir qoplardi: chunki Raif afandining kasalliklari g‘alati bir tasodif bilan ko‘pincha mana shunday kunlardan keyin kelishini payqagandim. Buning sababini juda tez, ammo juda g‘amgin tarzda bilib oldim. Lekin hamma narsani tartib bilan aytib beraman.

Fevral o‘rtalarida bir kuni Raif afandi yana shirkatga kelmadi. Kechqurun uyiga kirganimda eshikni xotini Mehriya xonim ochdi.

«Marhamat, sizmisiz?» dedi. «Hozirgina uxlab qoldi... Istasangiz, uyg‘otay!»

«Yo‘q! Bezovta qilmang... Qalay?» dedim.

Ayol meni mehmonxonaga olib kirdi:

«Isitmasi bor. Bu safar sanchiqdan ham gapiryapti!» Keyin shikoyatomuz ovozda qo‘shib qo‘ydi: «Voy, o‘g‘lim, o‘ziga ham hech e’tibor bermaydi... Bola emas-ku... O‘rtada hech narsa yo‘q bo‘lsa ham, birdan avzoyi buziladi... Nima bo‘layotganini bilmayman... O‘tirib, odam bilan ikki og‘iz gaplashmaydi-ku... Boshini olib ketadi... Keyin mana shunday to‘shakka yiqiladi-qoladi...»

Shu payt yondagi xonadan Raif afandining ovozi eshitildi. Ayol tezda u yoqqa yugurdi. Men hayratda qoldim. Sog‘lig‘iga bunchalik e’tibor beradigan, jun ichki kiyimlar, sharflar ichida o‘zini qanday asrashni bilmaydigan bu odamning biror ehtiyotsizlik qilishi mumkinligiga ishonish mumkinmidi?

Mehriya xonim yana kelib:

«Eshik taqillaganda uyg‘onibdi. Marhamat!» dedi.

Raif afandining ahvolini bu safar biroz og‘irroq ko‘rdim. Rangi juda sarg‘aygan, nafasi juda tez edi. Har doimgi bolalarcha tabassumi menga ko‘proq yuz mushaklarini charchatadigan bir irshayishdek tuyuldi. Ko‘zlari ham, oynalar ostida, chuqurroq botib ketganga o‘xshardi.

«Yana nima bo‘ldingiz, Raif bey, tuzalib keting!» dedim.

«Rahmat!»

Ovozida yengil bir xirillash bor edi. Yo‘talganda ko‘kragi yaxshigina silkinar va xirillardi.

Qiziqishimni tezroq qondirish uchun so‘radim:

«O‘zingizni qanday shamollatdingiz? Har holda shamollash bo‘lsa kerak!...»

Uzoq vaqt to‘shagining oq choyshabiga qarab turdi. Bolalari bilan xotinining oq karavotlari orasiga qisilib qolgan kichkina temir pechka xonani haddan tashqari issiq qilgandi. Shunga qaramay, qarshimdagi odam sovqotayotgandek ko‘rinardi. Ko‘rpasini tomog‘igacha tortib:

«Ha, shamollabman, shekilli!» dedi. «Kecha kechqurun ovqatdan keyin biroz tashqariga chiqqandim...»

«Biror joyga bordingizmi?»

«Yo‘q... Shunchaki ozgina aylanmoqchi bo‘ldim... Qaydam... Ichim siqildi, shekilli...»

Uning biror narsadan ichi siqilganini aytishi meni hayron qoldirdi.

«Biroz ko‘p yuribman... Qishloq xo‘jaligi institutlari tomonga borgandim... Kechiyoran qiyaligining pastki boshigacha kelibman... Tez yurdimmi, nima bo‘ldi... Issiq bosdi... Ustimni ochdim... Havo ham shamolli edi... Biroz qor ham uchqunlab turgandi... Har holda sovqotdim...»

Kechasi, qor va shamolda, xilvat yo‘llarda, ko‘kragini ochib soatlab kezish Raif afandidan kutiladigan narsa emasdi.

«Biror narsadan xafa bo‘ldingizmi?» dedim.

Shoshib javob berdi:

«Yo‘g‘-e, jonim... Ora-sira bo‘lib turadi... Kechasi yolg‘iz o‘zim kezgim keladi. Kim bilsin, uyning shovqini meni siqadimi, nima balo!...»

Keyin, ortiqcha gapirib qo‘yishdan qo‘rqqandek shoshib-pishib:

«Odam qarigan sari shunday bo‘larkan, shekilli!» dedi. «Bola-chaqaning nima aybi bor!»

Tashqarida yana shovqin, tez-tez gaplashuvlar boshlangandi. Maktabdan qaytgan katta qiz ichkari kirdi, otasining yuzlaridan o‘pdi:

«Qalay bo‘lding, dadajon?»

Keyin menga o‘girilib, qo‘limni siqdi:

«Janob, doim shunday bo‘ladi... Ora-sira xayoliga kelib: men biroz qahvaxonaga borib kelaman! deydi, keyin o‘sha yerda o‘zini shamollatadimi, yo‘lda sovqotadimi, nima bo‘ladi, kasal bo‘lib qoladi... Necha martadir shunday bo‘ldi... Qahvaxonada nima bor, bilmayman!»

Paltosini yechib, bir stul ustiga tashlagach, darhol tashqariga chiqdi. Raif afandining bu holatlariga o‘rganib qolganga o‘xshar va ortiqcha ahamiyat bermasdi.

Bemorning yuziga qaradim. U ham ko‘zlarini menga qaratgandi va ularda hech qanday izoh, hech qanday hayrat yo‘q edi. Men uning uy ahliga nega bu yolg‘onni aytganini emas, menga nega haqiqatni aytganini o‘ylar edim, lekin bundan biroz g‘ururlanardim ham: bir odamga boshqalardan yaqinroq bo‘lishning g‘ururi.

Tashqariga chiqib, uyim yo‘lini tutganimda o‘yga botdim. Raif afandi chindan ham oddiy va ichi bo‘m-bo‘sh odam emasmidi? Hayotda hech qanday maqsadi, hech qanday ehtirosi yo‘qligi, odamlarga, o‘ziga eng yaqin bo‘lganlarga nisbatan ham hech qanday qiziqish sezmasligi aniq edi... Unday bo‘lsa, nima istardi? Uni kechasi ko‘chalarga haydagan narsa ichining mana shu bo‘shlig‘i, hayotining mana shu maqsadsizligi emasmidi?..

Shu payt yashab turgan mehmonxonam oldiga kelganimni ko‘rdim. Bu yerda ikki karavot zo‘rg‘a sig‘adigan bir xonada bir do‘stim bilan birga turardik. Soat sakkizdan o‘tgandi. Ovqat yegim kelmagani uchun xonamga chiqib, biroz kitob o‘qishni o‘yladim, lekin darhol bu fikrdan qaytdim: mehmonxona ostidagi qahvaxonada grammofon xuddi shu soatlarda ovozini eng yuqori darajaga ko‘tarar va yonginamizdagi xonada yashaydigan suriyalik bar artistkasi ishga borish uchun yasanarkan, arabcha qo‘shiqlarining eng chiyillog‘ini shu paytlarda aytardi. Orqaga qaytib, chetlari loy asfalt bo‘ylab Kechiyoran tomonga yurdim. Yo‘lning ikki tomonida avval avtomobil ta’mirlash ustaxonalari, pastqam, chaylasimon qahvaxonalar bor edi. Keyin o‘ng tomonda tepaga qarab tirmashib chiqadigan uylar, chapda, biroz chuqurlikda, barglarini to‘kkan daraxtlari bilan bog‘lar boshlandi. Yoqamni ko‘tardim. Tez va nam shamol esayotgandi. Ichimda faqat mast bo‘lgan paytlarimdagina his qiladigan dahshatli bir yurish va yugurish istagi bor edi. Soatlab, kunlab keta olaman, deb o‘ylardim. Atrofga qarashni unutib, ancha ilgarilab ketgandim. Shamol kuchaygani uchun go‘yo ko‘kragimdan birov itarayotgandek bo‘lar, bu kuch bilan kurashib ilgarilash menga lazzat berardi.

Birdan bu yerlarga nega kelganimni o‘yladim... Hech... Sabab-pabab yo‘q edi... Qaror qilmay yurib kelavergandim. Yo‘lning ikki tomonidagi daraxtlar shamoldan ingrar va osmonda bulutlar katta tezlik bilan yugurib ketayotgandi. Oldindagi qora va qoyali tepaliklar hali biroz yorug‘ edi va ularga ishqalanib o‘tadigan bulutlar go‘yo bu yerlarda o‘zlaridan bir parcha qoldirib ketayotgandek edi. Ko‘zlarimni yumib ilgarilar va nam havoni ichimga tortardim. Boshimdan sug‘urib tashlagan savol yana paydo bo‘ldi: nega bu yerlarga keldim?.. Shamol kechagi kechqurungisiga juda o‘xshardi, ehtimol biroz keyin qor ham uchqunlay boshlar... Kecha kechqurun bu yerlarda boshqa bir odam, ko‘zoynagi bug‘lanib, shlyapasi qo‘lida va ko‘kragi ochiq, yugurgandek yurardi... Shamol uning kalta va siyrak sochlari orasiga kirib, kim bilsin qanday yonayotgan boshiga tashqaridan salqinlik berardi. Bu boshning ichida nimalar bor edi? Bu bosh bu kasal, bu keksa vujudni nega bu yerlarga sudrab kelgandi? Raif afandining o‘sha qorong‘i va sovuq kechaning ichida qanday yurganini, yuzi qanday tus olganini tasavvur qilmoqchi edim. Bu yerga nega kelganimni endi tushungandim: uni va uning boshidan o‘tayotgan narsalarni bu yerda yaxshiroq ko‘raman, deb o‘ylagandim. Ammo mana men shlyapamni uchirib ketmoqchi bo‘lgan shamoldan, guvillagan daraxtlardan va yugurib ketarkan, turli shakllarga kiradigan bulutlardan boshqa hech narsa ko‘rmayotgandim. U yashagan joyda yashash u kabi yashash degani emasdi... Shunday deb o‘ylash uchun juda sodda va faqat men kabi g‘ofil bo‘lish kerak edi.

Tez-tez yurib mehmonxonaga qaytdim. Qahvaxonaning grammofoni va suriyalik ayolning qo‘shig‘i to‘xtagan edi. Do‘stim to‘shagida cho‘zilib kitob o‘qiyotgandi. Menga yon tomondan bir ko‘z tashladi:

«Nima bo‘ldi, ishqibozlikdan kelyapsanmi?» dedi.

Odamlar bir-birini qanchalik yaxshi tushunishardi... Yana men shu holimda turib, boshqa bir odamning boshidagi fikrlarni tahlil qilmoqchi, uning tekis yoki chigal ruhini ko‘rmoqchi edim. Dunyodagi eng oddiy, eng bechora, hatto eng ahmoq odam ham kishini hayratdan hayratga soladigan naqadar dahshatli va chigal ruhga egadir!... Nega buni tushunishdan bunchalik qochamiz va inson deb atalgan maxluqni tushunish va u haqda hukm chiqarish eng oson narsalardan biri, deb o‘ylaymiz? Nega ilk bor ko‘rgan pishloqimizning sifati haqida gapirishdan qochganimiz holda, birinchi uchragan odam haqida so‘nggi qarorimizni chiqarib, ko‘ngil xotirjamligi bilan o‘tib ketaveramiz?

Uzoq vaqt uxlay olmadim. Raif afandi oq choyshabli to‘shagida, qizlarining yosh vujudlaridan va xotinining charchagan a’zolaridan xonaga taralgan havoni hidlab, isitma ichida yotardi. Ko‘zlari yumuq edi va ruhi kim bilsin qayerlarda, qayerlarda kezib yurardi?...

Bu safar Raif afandining kasalligi ancha uzoq davom etdi. Har doimgidek oddiy shamollashga o‘xshamasdi. Nuriddin bey olib kelgan keksa doktor xantal qo‘yishni tavsiya qildi va yo‘tal dorisi yozib berdi. Men ikki-uch kechada bir kirib turar va har safar uni biroz battarroq cho‘kkan holda topardim. Ammo o‘zi ortiqcha xavotir qilmas va kasalligiga ahamiyat bermayotgandek ko‘rinardi. Balki uy ahlini xavotirga solishdan tortinardi. Mehriya xonim bilan Neclaning ahvoli chindan ham kishini tashvishga soladigandek edi. Yillardan beri ish qilaverib, o‘ylashni ham unutganga o‘xshagan ayol katta sarosima ichida bemorning xonasiga kirib-chiqar, orqasiga xantal qo‘yayotganda qo‘lidan sochiqlarni yoki likopchani tushirib yuborar, ichkarida yoki tashqarida doimo biror narsani unutar va tinmay qidirib yurardi. Yalang oyoqlaridagi qiyshayib ketgan poshnasiz shippaklar bilan to‘rt tomonga yugurganini hali ham ko‘raman va har uchragan odamga yordam so‘ragandek qadalib qoladigan nigohlarini hali ham ustimda his qilaman. Necla onasi kabi o‘zini yo‘qotib qo‘ymagan bo‘lsa ham, katta qayg‘u ichida edi. So‘nggi kunlarda maktabga bormay, otasining yonida o‘tirardi. Kechqurunlari bemorni ko‘rgani kelganimda qizargan va shishgan ko‘zlaridan uning biroz avval yig‘laganini payqardim. Ammo bularning hammasi Raif afandini battarroq siqayotgandek edi. Yolg‘iz qolgan paytlarimizda bundan shikoyat qilgan, hatto bir marta:

«E, bularga nima bo‘lyapti? Darrov o‘lyapmizmi?» deb ming‘irlagandi. «O‘lsak nima bo‘pti... Ularga nima? Men ular uchun kimman?...» keyin yanada achchiq va shafqatsiz ohangda qo‘shib qo‘ygandi:

«Men ular uchun hech narsa emasman... Hech narsa emasdim... Yillardan beri bir uyda birga yashadik... Bu odam kim ekan, deb qiziqishmadi... Endi chekinib ketishimdan qo‘rqishyapti...»

«Voy, Raif bey», dedim. «Bu qanaqa gaplar... To‘g‘ri, biroz ortiqcha xavotir qilishyapti, lekin buni bunday talqin qilish to‘g‘ri emas... Xotiningiz va qizingiz-ku!»

«Ha, xotinim va qizim... Lekin bor-yo‘g‘i shu...»

Boshini narigi tomonga burdi. So‘nggi so‘zlaridan hech narsa tushunmagan va boshqa narsa so‘rashdan tortingandim.

Nuriddin bey uy ahlini tinchlantirish uchun bir ichki kasalliklar mutaxassisini olib keldi. Bu odam uzoq tekshiruvdan keyin kasallik zotiljam ekanini aytdi va atrofdagilarning sarosimasini ko‘rib:

«Yo‘g‘-e, unchalik jiddiy emas... Mashoolloh, tanasi chidamli, yuragi ham sog‘lom, yengib o‘tadi. Faqat ehtiyot bo‘lish kerak... Sovqotirmanglar. Hatto kasalxonaga yotqizsangiz yaxshiroq bo‘lardi!» dedi.

Mehriya xonim kasalxona gapini eshitib, butunlay o‘zini qo‘yib yubordi. Dahlizdagi stullardan biriga cho‘kib, bor ovozi bilan yig‘lay boshladi. Nuriddin bey ham, go‘yo izzat-nafsiga tegilgandek yuzini burishtirib:

«Nima keragi bor?» dedi. «Uyida har holda kasalxonadan yaxshiroq qaraladi!»

Doktor yelkasini qisib ketdi.

Raif afandi avvaliga kasalxonaga borishni istab, «U yerda hech bo‘lmasa boshim tinchiydi!» derdi. Yolg‘iz qolishni istagani har bir holidan bilinib turardi, ammo atrofidagilar buni qanchalik qattiq rad etayotganlarini ko‘rib, u ham ovozini chiqarmay qo‘ydi. Yuzida umidsiz bir tabassum bilan: «U yerda ham meni tinch qo‘yishmaydi-ku!» deb ming‘irladi.

Bir kuni, hali ham esimda, juma kuni kechqurun Raif afandining bosh tomonidagi stulda o‘tirib, hech gapirmay, uning ko‘kragi xirillab nafas olishini tomosha qilardim. Xonada boshqa hech kim yo‘q edi. Yonginasidagi tumbochka ustida, dori shishalari orasida turgan katta cho‘ntak soati xonani metall ovoz bilan to‘ldirardi. Bemor chuqurga botgan ko‘zlarini ochib:

«Bugun biroz yaxshiman!» dedi.

«Albatta... Hamisha shunday davom etavermaydi-ku...»

O‘shanda u go‘yo iztirob chekayotgan ohangda:

«Xo‘p, lekin bu yana qancha davom etadi...» deb so‘radi.

Savolining haqiqiy ma’nosini tushunib, dahshatga tushgandim. Ovozidagi bezgaklik uning nimani nazarda tutayotganini ko‘rsatardi.

«Sizga nima bo‘lyapti, Raif bey?» dedim.

Ko‘zlarini ko‘zlarimga tikib, qat’iyat bilan so‘radi:

«Xo‘p, lekin nima keragi bor? Yetmaydimi endi?...»

Shu payt Mehriya xonim ichkari kirdi. Menga yaqinlashib:

«Bugun ancha yaxshi!» dedi. «Endi buni ham yengib o‘tdi, inshoolloh!»

Keyin eriga o‘girildi:

«Yakshanba kuni kir yuviladi... Mana bu sening sochig‘ingni janob olib kelib bersa!»

Raif afandi «xo‘p» degan ma’noda boshini qimirlatdi. Ayol javondan nimalarnidir qidirib olgach, yana chiqib ketdi. Bemorning ahvolidagi kichkina bir yaxshilanish xotinining butun xavotir va hayajonlarini olib ketgandi. Endi uning boshi avvalgidek uy tashvishlari, ovqat va kir ishlari bilan to‘la edi. Barcha oddiy odamlarda bo‘lganidek, qayg‘udan quvonchga, hayajondan osoyishtalikka tez o‘tar va barcha ayollar kabi har narsani tez unutardi. Raif afandining ko‘zlarida g‘am to‘la va chuqur bir jilmayish bor edi. Karavotning oyoq tomonida osilib turgan pidjagini boshi bilan ko‘rsatib:

«Mana bu yerda, o‘ng cho‘ntagimda bir kalit bo‘lishi kerak, uni ol-da, mening stolimning yuqori tortmasini och. Xonim aytgan sochiqni olib kelib ber... Ovora bo‘lasan-u...» dedi.

«Ertaga kechqurun olib kelaman!»

Ko‘zlarini shiftga tikib, uzoq jim qoldi. Birdan boshini menga burdi:

«O‘sha yerda, tortmaning ichida nima bo‘lsa, hammasini olib kel!» dedi. «Nima bo‘lsa... Bizning xonim, shekilli, mening endi shirkatga borolmasligimni sezdi... Bizning safarimiz endi boshqa yoqqa...»

Boshi yana yostiqqa botdi.

Ertasi kuni kechqurun shirkatdan ketishdan oldin Raif afandining stoliga bordim. O‘ng tomonda ustma-ust uchta tortma bor edi. Avval pastkilarini ochdim; biri bo‘m-bo‘sh edi, boshqasida qandaydir qog‘ozlar va tarjima qoralamalari bor edi. Yuqori tortmaga kalitni solarkanman, et-etim jimirlab ketdi: Raif afandi yillar davomida o‘tirgan stulda o‘tirganimni va u har kuni bir necha marta qiladigan harakatni takrorlayotganimni endi payqagandim. Shoshib tortmani tortdim. Bu yer ham bo‘shga o‘xshardi. Faqat bir chetda ancha iflos bir sochiq, gazeta qog‘oziga o‘ralgan bir bo‘lak sovun, bir ovqat idishi, bir sanchqi va Singer markali, buramali bir pichoqcha bor edi. Bularni tezda bir qog‘ozga o‘radim. Tortmani joyiga itarib, o‘rnimdan turdim, lekin orqa tomonda biror narsa qolgan bo‘lishi mumkinligi xayolimga kelib, tortmani qaytadan tortdim va qo‘lim bilan ichini paypasladim. Chindan ham naq tubida daftarga o‘xshash bir narsa bor edi. Uni ham olib, boshqa narsalar orasiga qo‘ydim va tashqariga otilib chiqdim. Xonaning ichida qolganim sari, Raif afandi bu stulga endi hech qachon o‘tirmasligi va bu tortmani endi hech qachon ochmasligi ehtimoli xayolimdan ketmasdi.

Uyda yana katta sarosimaga duch keldim. Eshikni Necla ochdi va meni ko‘rib: «So‘ramang, so‘ramang!» deb boshini chayqadi. Go‘yo oila a’zolaridan biridek bo‘lib qolgandim va uy ahli meni begona hisoblamasdi. Yosh qiz:

«Dadam yana yomonlashdi!» dedi. «Bugun ikki marta ahvoli og‘irlashdi. Juda qo‘rqdik. Pochcham doktor olib keldi, hozir yonida... Ukol qilyapti...» Va darhol bemorning xonasiga kirib ketdi.

Ichkari kirmadim. Dahlizdagi stullardan biriga o‘tirib, qog‘ozga o‘ralgan tugunni oldimga qo‘ydim. Mehriya xonim bir necha marta tashqariga chiqqan bo‘lsa ham, bu bechora narsalarni unga berishga uyalardim. Ichkarida bir inson joni bilan olishayotganda, uning yaqinlaridan biriga iflos sochiq va eski sanchqi uzatish juda noo‘rin ish bo‘lardi. O‘rnimdan turib, o‘rtadagi katta stol atrofida aylandim. Bufetning oynasida o‘zimni ko‘rganimda ancha hayron bo‘ldim. Rangim sap-sariq bo‘lib ketgandi. Yuragim tez ura boshladi. Kim bo‘lishidan qat’i nazar, bir insonning yashash bilan o‘lish orasidagi katta ko‘prikda jon talashishi dahshatli narsa edi. Keyin uning eng yaqinlari — xotini, qizlari, qarindoshlari turganida, mening ulardan ko‘proq qiziqish va qayg‘u ko‘rsatishga haqqim yo‘qligini o‘yladim.$kitap$, 1131) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 3, $kitap$4-bob$kitap$, $kitap$Shu payt ko‘zim mehmonxonaning qiya ochiq eshigidan ichkariga tushdi. Biroz yaqinlashib qarasam, Raif afandining qaynilari Jihod bilan Vedatni ko‘rdim. Bir divanga yonma-yon o‘tirib, sigaret chekishardi. Dahshatli ichki siqilish bilan to‘lg‘anayotganlari va uyni tashlab chiqib keta olmaganlari uchun o‘zlaricha ichlaridan zil ketayotganlari bilinib turardi. Nurten bir kreslo ustida boshini qo‘liga qo‘yib o‘tirardi; yig‘layotganmi, uxlayotganmi edi.

Biroz narida Raif afandining qaynsinglisi Farhunda ikki bolasini tizzasiga o‘tqazib, ularni shovqin qilmasliklari uchun nimalardir der, lekin har bir holidan bola ovutishda qanchalik g‘o‘r ekani bilinib turardi.

Bemorning eshigi ochildi va doktor ortidan Nuriddin bey bilan birga chiqdi. Butun loqaydligiga qaramay, ensasi qotgan bir holi bor edi.

«Yonidan jilmanglar va xuruj qilsa, o‘sha ukollardan qilinglar», derdi u.

Nuriddin bey qoshlarini chimirib so‘radi:

«Xavflimi?»

Doktor bunday vaziyatlarda har bir hamkasbi beradigan javob bilan javob qaytardi:

«Aytish qiyin!»

Va boshqa savollarga duch kelmaslik, ayniqsa bemorning xotini tomonidan bezovta qilinmaslik uchun paltosi va shlyapasini tezda kiydi va Nuriddin bey oldindan kaftida tayyorlab qo‘ygan uchta kumush lirani yuzini burishtirib olib, uyni tark etdi.

Sekin bemorning eshigiga yaqinlashdim. Ichkariga qaradim. Mehriya xonim bilan Necla katta qiziqish bilan oldilarida ko‘zlari yumuq yotgan odamga qarab turishardi. Yosh qiz meni ko‘rib, boshi bilan ishora qilib chaqirdi. Endi ular onasi bilan birga bemorning ahvoli menda qanday taassurot uyg‘otishini ko‘rmoqchi edilar. Buni payqaganim uchun butun kuchim bilan o‘zimni qo‘lga olishga urindim. Ko‘rganimdan ko‘nglim tinchigandek bir qiyofada boshimni sekin silkitdim. Keyin chap tomonimda go‘yo bosh-boshni qovushtirib turgan ayollarga o‘girilib, zo‘rma-zo‘raki tabassum bilan:

«Qo‘rqadigan narsa yo‘q, har holda... Yengib o‘tadi, inshoolloh!» dedim.

Bemor ko‘zlarini qiya ochib, tanimagandek menga bir muddat qaradi. Keyin katta kuch sarflab, boshini xotini va qiziga burdi, tushunib bo‘lmaydigan bir necha so‘zni g‘o‘ldiradi, yuzini burishtirib qandaydir ishoralar qildi.

Necla yaqinlashdi:

«Biror narsa xohladingmi, dadajon?»

«Qani, sizlar biroz chiqib turinglar!»

Ovozi juda sekin va uzuq-yuluq edi.

Mehriya xonim bizga ishora qildi. Ammo buni ko‘rgan bemor qo‘lini to‘shakdan chiqarib, bilagimdan ushladi va:

«Sen ketma!» dedi.

Ayollar biroz sarosimaga tushishdi. Necla:

«Dadajon, qo‘lingni chiqarmasang-chi!...» deb ming‘irladi.

Raif afandi «Bilaman, bilaman!» demoqchi bo‘lgandek tez-tez boshini qimirlatdi va ularga chiqishlari uchun yana ishora qildi.

Ikki ayol ham yuzimga savol nazari bilan qarab, xonani tark etishdi.

O‘shanda Raif afandi men butunlay unutib qo‘ygan qo‘limdagi tugunni ko‘rsatdi:

«Hammasini olib keldingmi?»

Avvaliga tushunmay yuziga qaradim. Shuncha tantana shuni so‘rash uchunmidi? Bemor hamon yuzimga qarar va ko‘zlari katta qiziqish ichida bo‘lgandek yonardi.

Ilk bor shu lahzada o‘sha qora muqovali daftarni esladim. Uni bir marta ham ochib ko‘rmagan, ichida nima borligiga qiziqmagandim. Raif afandining bunday daftari bo‘lishi xayolimga ham kelmasdi.

Tugunni tezda ochib, ichidagi sochiq va boshqa narsalarni eshik ortidagi stullardan biri ustiga qo‘ydim. Keyin daftarni qo‘limga olib, Raif afandiga ko‘rsatdim:

«Shuni istaganmidingiz?»

Boshi bilan «Ha» deb ishora qildi.

Sekin daftarning varaqlarini titkiladim. Ichimda qarshi turib bo‘lmaydigan bir qiziqish tobora kattalashayotganini his qilardim. Bir chiziqli sahifalarda yirik va tartibsiz harflar, juda shoshib yozilgani bilinib turgan satrlar bor edi. Birinchi sahifaga bir ko‘z tashladim, sarlavha-parlavha yo‘q edi. O‘ng tomonda 1933-yil 20-iyun sanasi va shundoq uning ostida mana bu satrlar bor edi:

«Kecha boshimdan g‘alati bir voqea o‘tdi va menga o‘n yil oldingi boshqa qandaydir voqealarni qaytadan yashatdi...»

Davomini o‘qiy olmadim. Raif afandi yana qo‘lini chiqarib, qo‘limdan ushlagandi.

«O‘qima!» dedi va boshi bilan xonaning qarshi tomonini ko‘rsatib g‘o‘ldiradi:

«Uni mana u yerga tashla!...»

Ko‘rsatgan tomoniga qaradim. Slyuda oynachalari ortida yonib turgan qizg‘ish ko‘zlari bilan temir pechkani ko‘rdim.

«Pechkagami?»

«Ha!»

Shu lahzada qiziqishim butunlay oshib ketdi. Raif afandining daftarini o‘z qo‘llarim bilan yo‘q qilish men uchun imkonsiz edi:

«Nima keragi bor, Raif bey!» dedim. «Achinarli emasmi? Sizga uzoq vaqt hamroh bo‘lgan daftarni bekorga yoqib yuborish to‘g‘rimi?»

«Keragi yo‘q!» dedi va boshi bilan yana pechkani ko‘rsatdi.

«Endi keragi yo‘q!»

Uni bu fikrdan qaytarib bo‘lmasligini tushundim. Hammadan yashirgan ruhini, ehtimol, shu daftarga to‘kkan va endi u bilan birga ketmoqchi edi.

Odamlarga o‘zidan hech narsa qoldirmoqchi bo‘lmagan va yolg‘izligini o‘limga ketayotganda ham birga olib ketayotgan bu odamga nisbatan ichimda cheksiz bir shafqat va uning taqdiriga nisbatan cheksiz bir qiziqish uyg‘ondi.

«Sizni tushunaman, Raif bey!» dedim. «Ha, juda yaxshi tushunaman. Hamma narsangizni odamlardan qizg‘anishda haqlisiz. Bu daftarni yoqmoqchi bo‘lganingiz ham to‘g‘ri... Ammo buni bir muddatga, hech bo‘lmasa bir kunga keyinga qoldira olmaysizmi?»

Ko‘zlari bilan «Nega?» deb so‘rab, yuzimga qaradi.

Boshlagan narsamni davom ettirish va so‘nggi bir chorani sinab ko‘rish uchun unga yanada yaqinroq bordim va unga nisbatan his qilgan butun qiziqish va muhabbatimni ko‘zlarimga to‘plashga urindim.

«Bu daftarni bir kechaga, faqat bugun kechaga menda qoldirmaysizmi? Shuncha vaqt do‘st bo‘ldik, menga o‘zingiz haqingizda hech narsa aytmadingiz... Sizga qiziqishimni tabiiy deb bilmaysizmi? Mendan ham bunchalik yashirinishga albatta zarurat ko‘ryapsizmi? Dunyoda men uchun eng qadrli odamsiz... Shunga qaramay, sizning nazaringizda hamma kabi hech narsa ekanimni aytib, meni tashlab ketmoqchimisiz?»

Ko‘zlarim yoshlangandi. Ko‘ksim ichi titrab, so‘zimni davom ettirdim. Oylardan beri meni o‘ziga yaqinlashtirishdan qochgan bu odamga nisbatan ruhimda to‘plangan ginalarni ham go‘yo shu lahzada o‘rtaga to‘kayotgandim:

«Odamlardan ishonchingizni tortib olishda, ehtimol, haqlidirsiz? Ammo buning istisnolari yo‘qmi? Bo‘lishi mumkin emasmi? Unutmangki, siz ham shu odamlardan birisiz... Qilayotganingiz oxir-oqibat ma’nosiz bir xudbinlik bo‘lishi mumkin.»

Bu so‘zlar og‘ir bemorga aytiladigan gaplar emasligini eslab, jim qoldim. U ham jim edi. Nihoyat so‘nggi bir urinish bilan:

«Raif bey, siz ham meni tushuning! Siz oxirida turgan yo‘lning men hali boshidaman. Odamlarni o‘rganishni, ayniqsa odamlar sizga nima qilganini bilishni istayman...» dedim.

Bemor boshini qattiq chayqab, so‘zimni bo‘ldi. Nimadir deb g‘o‘ldirardi; engashdim, nafasini yuzimda his qilardim:

«Yo‘q, yo‘q!» derdi u. «Odamlar menga hech narsa qilishmadi... Hech narsa... Hammasi men... Hammasi men...»

Birdan jim qoldi va iyagi ko‘kragiga tushdi. Tezroq nafas olardi. Bu sahna uni charchatgani aniq edi. Men ham katta ruhiy charchoq his qila boshlagandim. Daftarni pechkaga tashlab, tashqariga qochishni o‘ylardim. Bemor yana ko‘zlarini ochdi:

«Hech kimning aybi yo‘q... Hatto mening ham!...»

So‘zini davom ettirolmadi. Yo‘talardi. Nihoyat ko‘zlari bilan daftarni ko‘rsatib:

«O‘qi, ko‘rasan!» dedi. Shuni kutib turgandek darhol qora muqovali daftarni cho‘ntagimga soldim.

«Ertaga ertalab olib kelib, ko‘z oldingizda yoqaman!» dedim. Bemor biroz avvalgi injiqligiga sira o‘xshamaydigan qiyofada «Nima qilsang qil!» degan ma’noda yelkasini qisdi.

Hayotining eng muhim qismlarini o‘z ichiga olgani aniq bo‘lgan bu daftar bilan ham endi aloqasini uzganini tushundim. Xayrlashish uchun qo‘lini o‘pdim. Qaddimni rostlamoqchi bo‘lganimda meni qo‘yib yubormadi, o‘ziga tortdi, avval peshonamdan, keyin yuzlarimdan o‘pdi. Boshimni ko‘targanimda, ko‘zlaridan chakkalariga tomon yosh sizib oqayotganini ko‘rdim. Raif afandi ularni yashirish yoki artish uchun hech qanday harakat qilmas, ko‘zini qirpmay menga qarab turardi. Men ham o‘zimni tutolmay, yig‘lay boshlagandim; bu faqat g‘oyat katta va haqiqiy qayg‘ularda ko‘riladigan, ovozsiz, ho‘ngrashsiz yig‘ilardan biri edi. Undan ajralish menga og‘ir botishini bilardim. Ammo bu shunchalik dahshatli, shunchalik achchiq bo‘lishini tasavvur qila olmagandim.

Raif afandi yana lablarini qimirlatdi. Arang eshitiladigan ovozda:

«Sen bilan hech mana bunday uzoq gaplasha olmadik, bolam... Attang!» dedi va ko‘zlarini yumdi.

Endi bir-birimiz bilan vidolashgan edik... Eshik oldida kutib turganlarga yuzimni ko‘rsatmaslik uchun go‘yo yugurib dahlizdan o‘tdim va ko‘chaga otilib chiqdim. Yo‘lda sovuq shamol yuzlarimni quritdi. Tinmay «Attang... Attang!...» deb ming‘irlardim.

Mehmonxonaga kelganimda do‘stimni uxlab qolgan holda topdim. To‘shakka kirib, bosh tomonimdagi kichkina chiroqni yoqdim va darhol Raif afandining qora muqovali maktab daftarini o‘qishga kirishdim:

1933-yil 20-iyun.

Kecha boshimdan g‘alati bir voqea o‘tdi va menga o‘n yil oldingi boshqa qandaydir voqealarni qaytadan yashatdi. Unutib yuborgan deb o‘ylagan bu xotiralar bundan keyin meni hech tark etmasligini bilaman... Qaysi xoin tasodif kecha ularni yo‘limga chiqardi va meni yillardan beri cho‘mib yotgan chuqur uyqudan, endi sekin-sekin o‘rganib qolgan hissiz karaxtlikdan ajratdi? Aqldan ozaman yoki o‘laman, desam yolg‘on gapirgan bo‘laman. Odam chiday olmayman, deb o‘ylagan narsalariga juda tez o‘rganib qoladi va ko‘nikadi. Men ham yashayman... Lekin qanday yashayman!... Bundan keyingi hayotim qanday chidab bo‘lmas qiynoq bo‘ladi!... Ammo men chidayman... Shu paytgacha bo‘lganidek...

Faqat bir narsaga chidash endi men uchun mumkin emas: hamma narsani boshimda yolg‘iz o‘zim saqlay olmayman. Aytishni, nimalarnidir, ko‘p narsalarni so‘zlab berishni istayman... Kimga?... Mana shu ulkan dunyoda men kabi yakkayu yolg‘iz kezib yurgan yana bir odam bormikan? Kimga, nimani so‘zlab bera olaman? O‘n yildan beri hech kimga biror narsa aytganimni eslamayman. Bekorga hammadan qochibman, bekorga barcha odamlarni o‘zimdan uzoqlashtiribman; ammo bundan keyin boshqacha qila olamanmi? Endi hech narsaning o‘zgarishiga imkon yo‘q... Keragi ham yo‘q. Demak, shunday bo‘lishi kerak ekan. Faqat ayta olsam edi... Bir kishiga bo‘lsa ham ichimdagilarni to‘ka olsam edi... Buni chindan istasam ham, endi bunday odamni topishimga imkon yo‘q... Menda izlaydigan hol qolmadi... Qolsa ham izlamayman... Aslida bu daftarni nega oldim? Kichkina bir umidim bo‘lsa, dunyoda eng yoqtirmaydigan mana shu yozish ishiga qo‘l urarmidim? Odam albatta o‘zini bo‘shatishi kerak... Kechagi voqea bo‘lmaganida... Eh, kecha hamma narsani bilib olmaganimda edi... Hozir eski va, ehtimol, osoyishta hayotim davom etaverardi...

Kecha ko‘chada ketayotib, ikki kishiga duch keldim. Birini ilk bor ko‘rayotgandim, ikkinchisi ham dunyoda menga, ehtimol, eng uzoq odamlardan biri edi. Bularning hayotimga bunchalik dahshatli ta’sir ko‘rsatishi mumkinligi xayolimga kelarmidi?

Lekin mademki bir marta yozishga qaror qildim, hamma narsani xotirjamlik bilan va boshidan aytib berishim kerak... Bunday holda bir necha yil, hatto o‘n, o‘n ikki yil orqaga qaytish kerak... Balki o‘n besh... Ammo zerikmay yozaman... Balki ma’nosiz tafsilotlar orasida asl dahshatli tomonlarni bo‘g‘ib, ularning ta’siridan qutulish mumkin bo‘lar. Balki yozadiganlarim yashaganimchalik achchiq bo‘lmas va men biroz yengil tortarman. Ko‘p narsalar men o‘ylagandan ko‘ra ahamiyatsizroq, oddiyroq ekanini ko‘rib, o‘z hayajonimdan uyalarman... Balki...

Otam Havranlik edi. Men o‘sha yerda tug‘ilib o‘sdim. U yerda boshlang‘ich ta’limni oldim, keyin bir muddat bizdan bir soatcha uzoqlikdagi Edremit idodiysiga qatnadim. Jahon urushining so‘nggi yillarida, o‘n to‘qqiz yoshlarimda askarlikka olindim; ammo hali mashq lagerida ekanimdayoq sulh e’lon qilindi. Shaharchaga qaytdim. Yana idodiyga qatnab, uni tugatmadim. Aslida o‘qishga unchalik havasim yo‘q edi. Oraga tushgan bir yillik vaqt va o‘sha paytlarda bu atrofda hukm surgan chalkash vaziyat meni o‘qishdan sovutgandi.

Sulhdan keyin barcha rishtalar bo‘shashgan, na durustroq bir hukumat, na muayyan bir fikr va maqsad qolgandi. Ba’zi hududlar chet el qo‘shinlari tomonidan bosib olinar, birdaniga paydo bo‘lgan bir talay to‘dalar turli-tuman nomlar ostida, ba’zan dushmanga qarshi front tuzib, ba’zan qishloqlarni talab faoliyat ko‘rsatar; kecha qahramon sifatida nomi og‘izdan og‘izga o‘tib yurgan bir sardorning bir haftadan keyin jazolangani va jasadi Edremitda Hokimiyat oldi maydonida osig‘liq turgani e’lon qilinardi. Bunday bir davrda to‘rt devor orasiga qamalib, Usmonlilar tarixi yoki axloq suhbatlarini o‘qish unchalik jozibali narsa emasdi. Faqat yurtning ancha badavlatlaridan hisoblangan otam negadir meni o‘qitish sevdosiga tushib qolgandi. Tengdoshlarimdan ko‘plari ko‘ndalang patrontash taqib, mavzerni yelkaga osib, to‘dalarga qo‘shilganini, ulardan bir qismi dushman, bir qismi qaroqchilar tomonidan o‘ldirilganini ko‘rib, mening ham oqibatimdan qo‘rqa boshlagandi. Chindan ham men ham bekor turishni istamas, yashirincha tayyorlanardim. Ammo shu payt bosqinchi qo‘shinlar shaharchaga kelishdi va har qanday qahramonlik havaslarim ichimda bo‘g‘ilib qolishga mahkum bo‘ldi.

Bir necha oy daydi kabi kezib yurdim. Do‘stlarimning ko‘pi g‘oyib bo‘lgandi. Otam meni Istanbulga yuborishga qaror qildi. Qayerga borishimni u ham bilmas, «Bir maktab top, o‘qi!» derdi. Hamisha biroz qo‘li gul bo‘lmagan va uyatchan bola bo‘lganim holda otamning menga bunday deyishi o‘g‘lini qanchalik kam tanishini ko‘rsatishga kifoya edi. Nima bo‘lganda ham, ichimda ba’zi tomonlarga qaratilgan qandaydir yashirin istaklarni his qilardim. Maktabda ekanimda ustozlarimning maqtoviga sazovor bo‘lgan bir fanim bor edi: ancha yaxshi rasm chizardim. Istanbuldagi «Sanoyi Nafisa» maktabiga kirish ora-sira xayolimdan o‘tar va menga shirin orzular qurdirardi. Aslida kichikligimdan beri haqiqatdan ko‘ra ko‘proq xayol dunyosida yashaydigan jimgina bola edim. Tabiatimda ma’nosiz deyish mumkin bo‘lgan darajada uzoqqa ketadigan bir tortinchoqlik bor ediki, ko‘pincha atrofimdagilar tomonidan noto‘g‘ri tushunilishimga, ahmoq o‘rnida ko‘rilishimga sabab bo‘lar va meni xafa qilardi. Hech narsa meni o‘zim haqimdagi bir fikrni tuzatish majburiyatichalik qo‘rqitmasdi. Sinfda o‘rtoqlarim qilgan aybni doimo mening bo‘ynimga ag‘darishsa ham, o‘zimni bir so‘z bilan bo‘lsa ham himoya qilishga jur‘at qilolmas, uyga qaytganimda bir chetga yashirinib yig‘lardim. Onam va ayniqsa otamning menga tez-tez: «E, sen qiz bo‘lishing kerak ekan-u, adashib tug‘ilibsan!» deganlarini eslayman. Eng katta zavqim uyning bog‘ida yoki soy bo‘yida yolg‘iz o‘tirib xayollarga cho‘mish edi. Bu xayollar xatti-harakatlarim bilan keskin zid bo‘ladigan darajada dadil va keng edi: o‘qigan son-sanoqsiz tarjima romanlaridagi qahramonlar kabi, har bir so‘zimga ikkilanmay bo‘ysunadigan mulozimlarim bilan atrofni qirib-yondirib yurar, bir mahalla narida yashaydigan va ichimda shaklini aniq belgilay olmagan shirin istaklar uyg‘otadigan Fahriya ismli bir qizni, yuzimda niqob va belimda qo‘sh to‘pponchalar bilan, tog‘lardagi muhtasham g‘orimga olib qochgan paytlarim bo‘lardi. Uning avval qanday qo‘rqib tipirchilashini, keyin oldimda qaltirab turgan odamlarni, g‘ordagi tengsiz boylikni ko‘rib qanday katta hayratga tushishini va nihoyat yuzimni ochganimda yashira olmagan bir quvonch bilan qanday haykirib bo‘ynimga osilishini tasavvur qilardim. Ba’zan buyuk kashfiyotchilar kabi Afrikada kezar, odamxo‘rlar orasida ko‘rilmagan sarguzashtlarni boshdan kechirar, ba’zan mashhur rassom bo‘lib, Yevropani aylanardim. O‘qigan barcha kitoblarim, Mishel Zevakolar, Jyul Vernlar, Aleksandr Dyumalar, Ahmad Midhat afandilar, Vajihi beylar boshimda o‘chmas tarzda o‘rnashib olgandi.

Otam bunchalik ko‘p o‘qishimdan jahli chiqar, ba’zan romanlarni olib tashlab yuborar, ba’zan kechalari xonamga chiroq bermasdi. Ammo mening har narsaga chora topganimni, kichkina pilikli moychiroq yorug‘ida o‘zimni unutib «Parij sirlari»ni yoki «Baxtsizlar»ni o‘qiyotganimni ko‘rgach, tazyiqidan voz kechgandi. Qo‘limga tushgan har narsani o‘qir va har o‘qigan narsamning, xoh Musyo Lekokning sarguzashtlari, xoh Murod beyning tarixi bo‘lsin, ta’siri ostida qolardim.

Eski bir Rim tarixida Mutsiy Stsevola ismli bir elchining dushman bilan sulh muzokarasi olib borayotganda, unga taklif qilingan shartlarni qabul qilmasa o‘ldirilishi haqidagi tahdidga javoban qo‘lini yonidagi olovga tiqib, tirsagigacha kuydirgani va shu payt xotirjamlik bilan muzokarani davom ettirib, bunday tahdidlar bilan qo‘rqitib bo‘lmasligini ko‘rsatganini o‘qiganimda, qo‘limni xuddi shunday olovga tiqish va xuddi shunday matonatni o‘zimda sinab ko‘rish istagiga berilgan va barmoqlarimni ancha qattiq kuydirib olgandim. Eng katta og‘riqqa yuzidagi tabassumni saqlagan holda chidagan bu odamning xayoli meni hech qachon tark etmagan. Bir paytlar o‘zim ham yozuvchilikka, hatto kichik she’rlar qoralashga urinib ko‘rgan, ammo bundan tez voz kechgandim: ichimdagilarni qanday shaklda bo‘lmasin tashqariga chiqarish qo‘rquvi, bu ma’nosiz va keraksiz hurkovlik yozuv yozishimga to‘sqinlik qilardi. Faqat rasm chizishni davom ettirardim. Bu ish menga ichimdan biror narsa berishdek tuyulmasdi. Tashqarini olib, qog‘ozga aks ettirish, bir vositachilikdan iboratdek ko‘rinardi. Darhaqiqat, ish bunday emasligini tushunganimda bundan ham voz kechdim... Hammasi o‘sha qo‘rquv tufayli...

Rasm chizish ham bir xil ifoda, ichki ifoda ekanini Istanbulda va Sanoyi Nafisa maktabida hech kimning yordamisiz, o‘zim o‘rgandim va maktabga qatnamay qo‘ydim. Aslida ustozlar ham menda ortiqcha biror narsa topishmasdi. Uyda yoki ustaxonada chizgan narsalarim orasidan faqat eng ma’nosizlarinigina ko‘rsata olar, men haqimda biror narsani ifoda etadigan, ichida mendan biror narsa bo‘lgan suratlarni katta injiqlik bilan yashirar va o‘rtaga chiqarishdan uyalardim. Bular tasodifan birovning qo‘liga tushib qolsa, yalang‘och va mahram holda ushlab olingan ayol kabi sarosimaga tushar, qip-qizarib ketar va qochardim.

Nima qilishimni bilmay, uzoq vaqt Istanbulda kezib yurdim. Sulh yillari edi, shahar men chiday olmaydigan darajada behayo va chalkash bo‘lib ketgandi. Havranga qaytish uchun otamdan pul so‘radim. O‘n kunlardan keyin uzun bir xat oldim. Otam mening ishga yaraydigan odam bo‘lishim uchun so‘nggi bir choraga murojaat qilayotgan edi.

Germaniyada pulning qadrsizlanishi tufayli chet elliklar juda arzon, hatto Istanbuldagidan ham kamroq pul bilan kun ko‘rishlarini qayerdandir eshitgan ekan, mening u yerga borib «sovungarlik, ayniqsa xushbo‘y sovungarlik»ni o‘rganishimni aytar, yo‘l puli bilan boshqa xarajatlar uchun bir oz pul yuborganini bildirardi. Behad quvondim. Bu hunarlarga nisbatan havas sezganimdan emas, bolaligimdan beri ko‘z oldimda ming bir shaklda jonlanib kelgan, ko‘p xayollarimga mavzu bo‘lgan Yevropani ko‘rish imkoniyati mana shunday hech kutmagan paytda chiqib qolganidan quvondim. Otam xatida: «Bir-ikki yilda bu ishni o‘rganib kelsang, bizning bu yerdagi sovunxonani kattalashtirib, isloh qilib, seni boshqaruvingga beraman, sen ham tijorat hayotiga kirib, qo‘lingdagi oltin hunar sharofati bilan baxtli va farovon bo‘lasan!» derdi. Ammo men ishning bu tomonini o‘ylamas ham edim...

Bir chet tilini o‘rganishimni, bu tilda kitoblar o‘qishimni va eng asosiysi, shu paytgacha faqat romanlarda uchratgan odamlarni mana shu «Yevropa»da topishimni taxmin qilardim. Aslida muhitimdan uzoq turishimning, yovvoyiligimning bir sababi ham kitoblarda tanishgan va o‘zimniki deb bilgan odamlarni muhitimda topa olmasligim emasmidi?

Bir hafta ichida tayyorlandim va Bolgariya orqali poyezdda Berlinga yo‘l oldim. Hech til bilmasdim. To‘rt kunlik safar davomida suhbatlashuv kitobidan yodlagan besh-o‘nta so‘z sharofati bilan manzilini hali Istanbuldayoq daftarimga yozib qo‘ygan bir pansionga bordim.

Ilk haftalar o‘zimni eplaydigan darajada til o‘rganish va hayrat bilan atrofga alanglab shaharni kezish bilan o‘tdi. Dastlabki kunlarning sarosimasi uzoq cho‘zilmadi. Bu yer ham oxir-oqibat bir shahar edi. Ko‘chalari biroz kengroq, ancha tozaroq, odamlari sarg‘ishroq bir shahar. Ammo o‘rtada kishini hayratdan hushidan ketkazadigan biror narsa ham yo‘q edi. Men xayolimda yashatgan Yevropa boshqacha, ko‘p mo‘jizalar bilan to‘la bir joy edi. O‘ylab qarasam, bu xayolimdagi Yevropa qanday narsa ekanini va hozir ichida yashayotgan shaharning unga nisbatan qanday kamchiliklari borligini o‘zim ham bilmasdim... Hayotda hech qachon boshimizdagidek ajoyib narsalar bo‘lishi mumkin emasligini hali anglab yetmagandim.

Til o‘rganmay biror ishga kirishib bo‘lmasligini o‘ylab, Jahon urushida Turkiyada bo‘lgan va biroz turkcha o‘rgangan bir sobiq ofitserdan dars ola boshladim. Pansion egasi madam ham bo‘sh vaqtlarini men bilan gap sotishga bag‘ishlar va yordam berardi. Pansionning boshqa mijozlari ham bir turk bilan tanishishni g‘animat bilishar va bema’ni savollar bilan boshimni qotirishardi. Kechki ovqatlarda dasturxon boshida to‘planadigan olomon ancha rang-barang edi. Ular orasida ayniqsa gollandiyalik beva ayol Frau van Tidemann, portugaliyalik savdogar bo‘lib, Berlinga Kanar orollaridan apelsin olib keladigan Herr Kamera va keksa Herr Dyopke men bilan qadrdon edilar. Oxirgisi Germaniyaning Kamerun mustamlakasida savdo qilayotganda, sulhdan keyin hamma narsasini tashlab vataniga panoh izlab kelgan odam edi. Qutqarib qola olgan bir oz puli bilan ancha kamtarona hayot kechirar, kunini o‘sha paytlarda Berlinda juda ko‘p bo‘ladigan siyosiy yig‘ilishlarga borib, kechqurunlari taassurotlarini so‘zlab berish bilan o‘tkazardi. Ko‘pincha yangi tanishgan, harbiy xizmatdan bo‘shatilgan ishsiz nemis ofitserlarini ham yoniga olib kelar va ular bilan soatlab bahslashardi. Men chala-chulpa tushunganimga ko‘ra, ular Germaniyaning najotini Bismark kabi temir irodali bir odamning hokimiyat tepasiga kelishida va vaqtni boy bermay qurollanishni boshlab, ikkinchi bir urush bilan adolatsizliklarni tuzatishda ko‘rishardi.$kitap$, 1123) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 4, $kitap$5-bob$kitap$, $kitap$Ba’zan pansion mijozlaridan biri ketar, bo‘shagan xonaga darhol boshqa bir mehmon kelardi. Ammo vaqt o‘tishi bilan bu o‘zgarishlarga, ovqatlanadigan qorong‘i zalimizning doimo yonib turadigan qizil abajurli chirog‘iga, kunning hech bir vaqtida kam bo‘lmaydigan turli karam hidlariga, dasturxondoshlarimning siyosiy bahslariga o‘rganib qolgan, hatto bulardan zerika boshlagandim. Ayniqsa bu bahslar... Har kimning Germaniyani qutqarish uchun o‘zicha bir fikri bor edi. Ammo bu fikrlarning barchasi aslida Germaniyaga emas, har birining shaxsiy manfaatlariga bog‘liq edi. Pulning qadrsizlanishi tufayli boyligini yo‘qotgan keksa bir ayol ofitserlardan jahli chiqar, ofitserlar ish tashlagan ishchilarni va urushni davom ettirishni istamagan askarlarni aybdor deb bilar, mustamlaka savdogari esa hech sababsiz urush ochgan imperatorni so‘kardi. Ertalablari xonamni yig‘ishtiradigan xizmatchi qiz ham men bilan siyosatdan gaplashishga tutinar, bo‘sh paytlarida darhol gazetasini o‘qishga kirishardi. Uning ham o‘zicha qizg‘in e’tiqodlari bor edi va ular haqida gapirarkan, yuzi butunlay qizarib ketar, mushtini tugib, havoda silkitardi.

Germaniyaga nega kelganimni unutib qo‘ygandek edim. Sovungarlik masalasini otamdan xat olgandagina eslar, hali til o‘rganish bilan bandligimni, yaqinda shu turdagi bir muassasaga murojaat qilishimni yozib, ham uni, ham o‘zimni ovutardim. Kunlarim bir-biriga aynan o‘xshab o‘tardi. Butun shaharni, hayvonot bog‘ini, muzeylarni aylanib chiqqandim. Bu millionlik shaharning bir necha oy ichida tugab qolgani menga go‘yo umidsizlik berardi. O‘zimga o‘zim: «Mana Yevropa! Go‘yo bu yerda nima bor?» der va aslida dunyo juda zerikarli narsa, degan hukmga kelardim. Ko‘pincha tushdan keyin katta ko‘chalarda, olomon ichida kezar, yuzlarida juda muhim ishlarni bajargan odamlarga xos jiddiylik bilan uylariga qaytayotgan yoki bir erkakning qo‘ltig‘iga osilib, xumor ko‘zlari bilan atrofga tabassum sochayotgan ayollarni va yurishlarida hali ham askar qadamlarini saqlab qolgan erkaklarni tomosha qilardim.

Otamga butunlay yolg‘on gapirmagan bo‘lish uchun bir necha turk do‘stimning yordami bilan bir hashamatli sovun firmasiga murojaat qildim. Shved guruhiga tegishli bu muassasaning nemis xodimlari hali unutilmagan jangdoshlik bergan qiziqish bilan meni juda yaxshi kutib olishdi, ammo bu kasbning Havrandagi sovunxonamizda ko‘ra-ko‘ra o‘rganganimdan chuqurroq tomonlarini, shekilli, firmaning siri deb, menga ko‘rsatishdan tortinishdi.

Balki menda bu ishga ortiqcha havas ko‘rmaganlari uchun bekorga vaqt yo‘qotmaslik maqsadida shunday qilishgandir. Sekin-sekin men fabrikaga bormay qo‘ydim, ular qayerda eding, deb so‘rashmadi, otam xatlarining orasini uzaytirdi va men Berlin shahrida nima qilishimni, bu yerga nega kelganimni hech xayolimga keltirmay yashashda davom etdim.

Haftada uch marta kechqurunlari sobiq ofitserdan nemis tilidan dars olar, kunduzlari muzeylardagi va yangi ochilgan galereyalardagi rasmlarni tomosha qilar va pansionga hali yuz qadam qolganda burnimda karam hidlarini sezardim. Ammo dastlabki oylar o‘tgach, avvalgichalik zerikmay qo‘ydim. Sekin-sekin kitob o‘qishga urinar va vaqt o‘tishi bilan bu ishdan ko‘proq zavq olardim. Bir muddatdan keyin bu go‘yo bir ishtiyoq-tutqunlik holiga keldi. To‘shak ustiga yuztuban yotib, kitobni oldimga ochar, yonimga eski va qalin lug‘atni qo‘yib, soatlab qolardim. Ko‘pincha lug‘at qidirishga ham sabrim yetmay, jumlalarga mazmunidan kelib chiqib ma’no berib o‘tib ketardim. Ko‘z oldimda butunlay yangi bir dunyo ochilayotgandek edi. Bu safar o‘qiganlarim bolaligim va ilk yoshligimdagi tarjima yoki muallif kitoblari kabi faqat qahramonlardan, g‘ayrioddiy odamlardan va ko‘rilmagan sarguzashtlardan so‘zlamasdi. Deyarli hammasida o‘zimdan, atrofimdan, ko‘rgan va eshitganlarimdan bir parcha topardim. Ilgari ichida yashagan bo‘lsam-da tushunmagan, ko‘rmagan narsalarimni birdan eslar va ularga endi haqiqiy ma’nolarini berayotganimni o‘ylardim. Menga eng ko‘p ta’sir qilganlar rus yozuvchilari edi. Turgenevning ulkan qissalarini bir o‘tirishda oxirigacha o‘qib chiqqan paytlarim bo‘lardi. Ayniqsa, ulardan biri meni kunlab larzaga solgandi. «Klara Milich» deb atalgan bu qissaning qahramoni bo‘lgan qiz ancha sodda bir talabaga oshiq bo‘lib qolar, ammo bu haqda hech kimga biror narsa aytmay, bunday ahmoqni sevish uyatidan, o‘zining dahshatli ishtiyoqining qurboni bo‘lib ketardi. Bu qizni negadir o‘zimga juda yaqin topgandim. Ichidan o‘tayotganlarni ayta olmasligi, eng kuchli, eng chuqur, eng go‘zal tomonlarini dahshatli bir qizg‘anchiqlik va ishonchsizlik bilan yashirishi jihatidan uni o‘zimga o‘xshatardim.

Muzeylardagi eski rassom ustozlari ham endi menga zerikmay yashash imkonini berardi. Milliy galereyadagi bir rasmni soatlab tomosha qilgan va keyin kunlab o‘sha chehrani va manzarani boshimda yashatgan paytlarim bo‘lardi.

Germaniyaga kelganimga bir yil bo‘lib qolayotgandi. Bir kuni, juda yaxshi eslayman, yomg‘irli va qorong‘i bir oktyabr kunida gazetalarni varaqlayotib, yangi rassomlar ochgan bir ko‘rgazma haqidagi tanqidiy maqola ko‘zimga tushdi. Men bu yangilardan unchalik narsa tushunmasdim. Balki asarlaridagi ortiqcha da’vo, qanday bo‘lmasin ko‘zga tashlanish, o‘zini ko‘rsatish moyilligi mening tabiatimga zid bo‘lgani uchun ularni yoqtirmasdim... Darhaqiqat, gazetadagi maqolani ham o‘qimadim. Ammo bir necha soatdan keyin, yana tasodifiy ko‘chalarda kezib, kundalik sayrlarimdan birini qilayotganimda, gazetada so‘z yuritilgan ko‘rgazma ochilgan bino oldida turganimni payqadim. Qiladigan muhim ishlarim yo‘q edi. Tasodifga bo‘ysunib, ichkari kirishni afzal ko‘rdim va devorlardagi kichik-katta ko‘plab rasmlarni loqayd ko‘zlar bilan tomosha qilib, uzoq vaqt aylandim.

Rasmlarning ko‘pi kishini jilmayishga undardi: burchakli tizzalar va yelkalar; nomutanosib boshlar va ko‘kraklar; rangli qog‘ozdan yasalgandek keskin ranglar bilan ko‘rsatishga urinilgan tabiat manzaralari. Singan g‘isht bo‘lagidek beshakl billur guldonlar, yillar davomida kitob orasida qolgandek jonsiz gullar va nihoyat, jinoyatchilar albomidan olinganga o‘xshash dahshatli portretlar... Lekin nima bo‘lganda ham kishi ko‘ngil ochardi. Shunchalik oz mehnat bilan shunchalik katta ishlarni amalga oshirishga urinayotgan odamlardan, ehtimol, ranjish kerak edi. Ammo ular hech kim tomonidan tushunilmaslik va kulgili bo‘lish kabi jazoni ham go‘yo kasalvand bir lazzat bilan va ixtiyoriy qabul qilganlarini o‘ylaganda, achinishdan boshqa qiladigan ish yo‘q edi.

Katta zalning eshikka yaqin devori oldida birdan to‘xtab qoldim. O‘sha lahzadagi hislarimni, ayniqsa oradan shuncha yillar o‘tgandan keyin, aytib berishimga imkon yo‘q. Faqat u yerda, mo‘yna paltoli bir ayol portreti oldida mixlangandek turganimni eslayman. Rasmlarni tomosha qilib o‘tayotganlar gavdalari bilan meni o‘ngga, chapga itarishardi, ammo men turgan joyimdan jila olmasdim. Bu portretda nima bor edi?.. Buni tushuntira olmasligimni bilaman; faqat o‘sha paytgacha hech bir ayolda ko‘rmaganim g‘alati, biroz yovvoyi, biroz mag‘rur va juda kuchli bir ifoda bor edi. Bu chehrani yoki shunga o‘xshashini hech qayerda, hech qachon ko‘rmaganimni birinchi lahzadanoq bilishimga qaramay, u bilan oramizda bir tanishlik bordek tuyg‘uga berildim. Bu so‘lg‘in yuz, bu qora qoshlar va ularning ostidagi qora ko‘zlar; bu to‘q jigarrang sochlar va eng asosiysi, beg‘uborlik bilan irodani, cheksiz bir mahzunlik bilan kuchli shaxsiyatni birlashtirgan bu ifoda menga aslo begona bo‘lishi mumkin emasdi. Men bu ayolni yetti yoshimdan beri o‘qigan kitoblarimdan, besh yoshimdan beri qurgan xayol dunyolarimdan tanirdim. Unda Xolid Ziyoning Nihalidan, Vajihi beyning Mehjurasidan, ritsar Byuridanning sevgilisidan va tarix kitoblarida o‘qiganim Kleopatradan, hatto mavlud tinglayotganda tasavvur qilganim Muhammadning onasi Omina xotundan bittadan parcha bor edi. U mening xayolimdagi barcha ayollarning bir birikmasi, bir qorishmasi edi. Yovvoyi mushuk terisidan qilingan mo‘yna ichida, soyada qolganiga qaramay xira oq rangi bilinib turgan kichkina bir bo‘yin parchasi, uning ustida esa biroz chapga burilgan tuxumsimon bir inson yuzi bor edi. Qora ko‘zlari tushunib bo‘lmaydigan, chuqur o‘ylarga cho‘mgandek yerga qarar, go‘yo topa olmasligiga amin bo‘lgan bir narsani so‘nggi umid bilan izlamoqchi edi. Shunga qaramay, nigohidagi mahzunlik biroz beparvolik bilan ham aralashgan edi. Go‘yo: «Ha, izlaganimni topa olmayman... Lekin nima bo‘pti?» deyayotgandek edi. Bu beparvolik ifodasi biroz to‘la va pastkisi kattaroq bo‘lgan lablarida butunlay ochiq tus olardi. Qovoqlari biroz shishgan edi. Qoshlari na juda qalin, na juda ingichka, ammo biroz kalta edi; to‘q jigarrang sochlari burchakli va ancha keng peshonasini o‘rab, pastga tomon cho‘zilar va yovvoyi mushukning tuklariga qo‘shilib ketardi. Iyagi biroz oldinga qayrilgan va o‘tkirroq edi. Ingichka, uzun va qanotlari biroz etli burni bor edi.

Go‘yo qo‘llarim qaltirab katalogni varaqladim. Bu rasm haqida u yerda tafsilot topaman, deb umid qilgandim. Oxirlariga yaqin, sahifaning pastki qismida, rasmning raqami ro‘parasida mana bu uch so‘zni o‘qidim: Maria Puder, Selbstporträt. Boshqa hech narsa yo‘q edi. Rassomning ko‘rgazmada faqat bitta asari, o‘zining portreti borligi anglashilardi. Bundan biroz mamnun ham bo‘ldim. Bu ajoyib suratni chizgan ayolning boshqa rasmlari menga bunchalik katta ta’sir ko‘rsata olmasligini, hatto, ehtimol, ilk hayratimni kamaytirishini o‘ylab qo‘rqardim. Kech kirguncha ichkarida qoldim. Ora-sira aylanar, ko‘rmayotgan ko‘zlar bilan boshqa rasmlarga qarar va keyin tezda o‘sha joyga qaytib, uzoq tomosha qilardim. Har safar uning yuzida yangi ifodalar, tobora o‘zini namoyon qilayotgan bir hayotni ko‘rgandek bo‘lardim. Pastga qarab turgan ko‘zlar yashirincha meni kuzatayotganini, lablar sekin qimirlayotganini o‘ylardim.

Zalda hech kim qolmagandi. Eshik yonida turgan baland bo‘yli bir odam, shekilli, meni kutayotgandi. Tezda o‘zimni yig‘ishtirib, tashqariga chiqdim. Mayda yomg‘ir sevalayotgandi. Har kechqurungisining aksicha, yo‘llarda hech ivirsimay pansionga qaytdim. Darhol ovqatimni yeb, xonamga chekinib, yolg‘iz o‘zim o‘sha chehrani ko‘z oldimga keltirish istagi bilan yonardim. Dasturxonda hech gapirmadim. Pansion egasi Frau Heppner:

«Bugun qayerlarni aylandingiz?» dedi.

«Hech... Kezib yurdim, keyin zamonaviy rassomlarning bir ko‘rgazmasini ko‘rdim!» deb javob berdim.

Zaldagilar darhol zamonaviy rassomlik haqida gaplasha boshlashdi, men esa sekin xonamga ketdim.

Yechinayotganimda pidjagimning cho‘ntagidan yerga bir gazeta tushdi. Uni ko‘tarib stol ustiga qo‘yarkanman, birdan yuragim ura boshladi. Bu ertalab olgan va bir qahvaxonada o‘tirib o‘qiyotganimda ko‘rgazma haqidagi maqolani ko‘rgan gazetam edi. Bu yozuvda o‘sha rasm va uning rassomi haqida nimalar borligini bilish uchun sahifalarni yirtgudek qilib ochdim. Men kabi sekin va hayajonsiz odamning bunchalik shoshilishidan o‘zim ham hayron edim. Maqolani boshidan bir ko‘z yugurtirib chiqdim. O‘rtalariga yaqin ko‘zlarim katalogda ko‘rgan so‘zlarim ustida mixlanib qoldi: Maria Puder...

Bir ko‘rgazmada ilk bor rasm namoyish qilayotgan bu yosh san’atkor haqida ancha uzoq gapirilgan edi. Ko‘proq klassiklar yo‘lidan yurishni istagani anglashilgan rassom ayol hayratlanarli darajada katta ifoda qobiliyatiga ega ekani, o‘z portretlarini chizadigan san’atkorlarning ko‘pchiligida ko‘riladigan «chiroyli qilib ko‘rsatish» yoki «ataylab xunuklashtirish» moyilliklari unda yo‘qligi aytilar, ko‘plab texnik mulohazalardan keyin nihoyat rasmdagi ayol turishi va yuzining ifodasi jihatidan g‘alati bir tasodif natijasida Andrea del Sartoning «Madonna delle Arpie» rasmidagi Bibi Maryam tasviriga kishini hayratga soladigan darajada juda o‘xshashi da’vo qilingan va yarim hazil ohangda bu «Mo‘yna paltoli Madonna»ga muvaffaqiyatlar tilanib, boshqa bir rassom haqida gapga o‘tilgan edi.

Ertasi kuni birinchi ishim mashhur rasmlarning nusxalarini sotadigan do‘konga borib, Arpie Madonnasini qidirish bo‘ldi. Uni katta bir Sarto albomi ichidan topdim. Ancha yomon bosilgan nusxa ortiqcha narsa ko‘rsatmasa-da, maqola muallifining haqi bor edi: quchog‘ida muqaddas go‘dak bilan balandroq bir joyda o‘tirgan, o‘ng tomonidagi soqolli erkakni ham, chap tomonidagi yigitni ham sezmayotgandek ko‘zlarini yerga tikkan bu Madonnaning yuzi, boshini tutishi, nigohlari va lablarida ochiq-oydin ko‘rinib turgan mahzunlik va ranjish ifodasi aynan kecha ko‘rgan rasmimga o‘xshardi. Albomning bu varag‘ini alohida sotishgani uchun darhol olib, xonamga qaytdim. Diqqat bilan qaraganimda, bu rasmda san’at jihatidan katta bir o‘ziga xoslik bor, degan qarorga keldim. Hayotimda ilk bor bunday Madonnani ko‘rayotgandim: shu paytgacha uchratgan Bibi Maryam tasvirlarida keragidan biroz ortiqcha bo‘rttirilgan, hatto ma’nosizlikkacha yetkazilgan bir beg‘uborlik ifodasi bor edi; quchog‘idagi go‘dakka qararkan: «Ko‘rdingizmi? Xudo menga nimalar in’om etdi!» demoqchi bo‘lgan kichkina bolalarga yoki ismini ayta olmaydigan bir erkakdan orttirgan farzandlariga ko‘zlarini tikib, hayron-hayron jilmayadigan xizmatkor qizlarga o‘xshardilar. Holbuki Sartoning bu rasmidagi Maryam o‘ylashni o‘rgangan, hayot haqidagi hukmlarini chiqargan va dunyoni mensimay qo‘ya boshlagan bir ayol edi. Ikki tomonida ibodat qilayotgandek turgan avliyolarga emas, quchog‘idagi Masihga emas, hatto osmonga ham emas, tuproqqa qarar va shubhasiz nimanidir ko‘rardi.

Rasmni stol ustiga qo‘ydim. Ko‘zlarimni yumib, ko‘rgazmadagi suratni o‘yladim. U yerda tasvirlangan inson haqiqatda ham mavjudligi faqat shu lahzada xayolimga keldi. Shunday-ku, rassom o‘zining rasmini chizgan ekan, bu ajoyib ayol oramizda kezib yurar, qora va chuqur ko‘zlarini tuproqqa yoki qarshisidagiga qaratar, pastki labi biroz kattaroq bo‘lgan og‘zini ochib gapirar, xullas, yashayotgan edi. Uni qayerdadir ko‘rish mumkin bo‘lardi... Bu ehtimolni o‘ylaganimda ilk his qilganim katta bir qo‘rquv bo‘ldi. Men kabi hayotida hech sarguzashti bo‘lmagan erkakning ilk bor bunday ayol bilan uchrashishi chindan ham dahshatli bo‘lardi.

Yigirma to‘rt yoshda bo‘lishimga qaramay, boshimdan hech qanday ayol sarguzashti o‘tmagandi. Havranda ekanimda bizdan yoshi kattaroq ba’zi mahalladosh o‘rtoqlarning boshlashi bilan qilgan bir necha sayoqligimiz ma’nosini tushunishimga imkon bo‘lmagan mastlik sarguzashtlaridan boshqa narsa emasdi va tabiatimdagi tortinchoqlik ularni takrorlashga havas qilishimga to‘sqinlik qilgandi. Ayol men uchun xayolimni qamchilaydigan, issiq yoz kunlari zaytun daraxtlari ostida cho‘zilib yotganimda yashagan ming bir xil sarguzashtimga sherik bo‘ladigan, moddiylikdan yiroq, yaqinlashib bo‘lmaydigan bir maxluq edi. Uzoq yillar hech kimga bildirmay oshiq bo‘lgan qo‘shnimiz Fahriya bilan xayolan ko‘pincha behayolikkacha borib yetadigan munosabatlarim bo‘lgan holda, u bilan ko‘chada uchrashib qolganimda yerga yiqilib tushadigan darajada qattiq yurak o‘ynashiga uchrar, yuzim olovdek yonib, qochadigan joy qidirardim. Ramazon kechalari uning onasi bilan birga qo‘lida fonar ko‘tarib taroveh namoziga ketishini tomosha qilish uchun uydan qochib, eshiklari ro‘parasiga yashirinar, ammo bu eshik ochilib, tashqariga taralgan sarg‘ish yorug‘likda qora faranjili gavdalar ko‘rinar-ko‘rinmas boshimni devorga burib, bu yerda ekanimni sezib qolishadi, deb qaltiray boshlardim.

Biror ayol qandaydir tarzda menga yoqib qolsa, birinchi qiladigan ishim undan qochish bo‘lardi. Yuzma-yuz kelganimizda har bir harakatim, har bir nigohim sirimni fosh qilib qo‘yishidan qo‘rqar, ta’riflab bo‘lmaydigan, go‘yo bo‘g‘uvchi bir uyat bilan dunyoning eng bechora odamiga aylanardim. Hayotimda hech bir ayolning, hatto onamning ham ko‘zlariga diqqat bilan qaraganimni eslamayman. So‘nggi paytlarda, ayniqsa Istanbulda bo‘lgan vaqtimda bu ma’nosiz uyatchanlik bilan kurashishni niyat qilgan, do‘stlar orqali tanishgan ba’zi yosh qizlarga nisbatan erkinroq bo‘lishga urinib ko‘rgandim. Ammo ulardan kichkina bir e’tibor ko‘rgan zahotim barcha niyat va qarorlarim uchib ketardi. Hech qachon beg‘ubor odam emasdim: yolg‘iz qolgan paytlarimda boshimda jonlanadigan bu ayollar bilan eng usta oshiqlarning ham xayoliga kelmaydigan sahnalarni yashar, issiq va lo‘qillab turgan lablarning mast qiluvchi bosimini og‘zimda haqiqatda bo‘lishi mumkin bo‘lgandan bir necha barobar kuchliroq his qilardim.

Ammo ko‘rgazmada ko‘rgan bu mo‘yna paltoli surat menga uni xayolan ham tegib ko‘rishga imkon bermaydigan darajada meni qamrab olgandi. U bilan sevgi sahnasini tasavvur qilish u yoqda tursin, yuzma-yuz, ikki do‘st kabi o‘tirishni o‘ylash ham qo‘limdan kelmasdi. Buning evaziga, borib o‘sha rasmni tomosha qilish, menga qaramayotganiga amin bo‘lgan o‘sha ko‘zlarga soatlab cho‘mish istagi tobora ortib borardi. Paltomni egnimga ilib, yana ko‘rgazma yo‘lini tutdim; va bu hol kunlab davom etdi.

Har kuni, doimo tushdan keyin u yerga borar, yo‘laklardagi rasmlarga qarayotgandek sekin-sekin, ammo katta sabrsizlik bilan asl maqsadiga yetishni istayotgan qadamlarimni zo‘rg‘a tiyib aylanar; tasodifan ko‘zimga tushgandek oldida to‘xtagan «Mo‘yna paltoli Madonna»ni tomosha qilishga cho‘mar, toki eshiklar yopilguncha u yerda kutardim. Ko‘rgazma qorovullari va ko‘plari har kuni u yerda bo‘ladigan rassomlar meni endi tanib olganlarini payqagandim. Ichkari kirar-kirmas yuzlarida bir tabassum kezar va ko‘zlari bu g‘alati rasm ishqibozini uzoq kuzatardi. So‘nggi kunlarda boshqa rasmlar oldida o‘ynashga urinadigan rolimni ham tashlagandim. To‘g‘ridan-to‘g‘ri mo‘yna paltoli ayolning oldiga borar, u yerdagi o‘rindiqlardan biriga o‘tirib, ko‘zlarimni goh qarshimga, goh, qarashdan charchaganlarida, oldimga qaratardim.

Bu holim ko‘rgazmadagilarning qiziqishini uyg‘otishi aniq edi. Darhaqiqat, bir kuni qo‘rqqan narsam boshimga keldi. Zalda bir necha marta uchratgan va uzun sochli, qora kiyimli, katta bo‘yinbog‘li rassomlar bilan gaplashishidan o‘zi ham rassom ekanini tushungan bir yosh ayol yonimga yaqinlashib:

«Bu rasm sizga juda qiziq tuyuldimi?» dedi. «Har kuni uni tomosha qilasiz!»

Ko‘zlarimni tez ko‘tardim va darhol tushirdim. Qarshimdagining ortiqcha bemalol va biroz kinoyali kulgisi menga yomon ta’sir qilgandi. Bir qadam oldimda turgan uchi uzun tuflilari javob kutayotgandek yuzimga qarab turardi. Kalta yubkasi ostidan chiqib turgan, chindan ham chiroyli ekanini inkor eta olmaydigan oyoqlari ora-sira sekin taranglashar va paypoq ostida yumaloq tizzalarigacha yoyiladigan shirin bir to‘lqin paydo qilardi. Uning mendan javob olmay ketish niyati yo‘qligini ko‘rib:

«Ha!» dedim. «Chiroyli rasm...» Keyin, nega ekanini bilmayman, bir yolg‘on aytish, bir xil izoh berish zaruratini his qilib, g‘o‘ldiradim:

«Onamga juda o‘xshaydi-da...»

«Ha, demak shuning uchun shunday kelib soatlab qaraysiz!»

«Ha!»

«Onangiz vafot etganmi?»

«Yo‘q!»

So‘zimni davom ettirishimni istagandek kutib turdi. Men boshim hamon egik holda qo‘shib qo‘ydim:

«Juda uzoqda turadi!»

«Shundaymi!... Qayerda?»

«Turkiyada!»

«Turkmisiz?»

«Ha!»

«Chet ellik ekaningizni sezgandim!»

Sekin qah-qah otib kuldi. Juda bemalol qiyofada yonimga o‘tirdi. Oyoqlarini chalishtirganda yubkasi tizzalarining orqasigacha ochilib ketdi va men yuzimga har doimgidek olov urganini sezdim. Bu holim yonimdagini battar ermak qilganga o‘xshardi. Yana so‘radi:

«Sizda onangizning surati yo‘qmi?»

Ayolning bu keraksiz qiziqishi meni siqardi. Faqat masxara uchun shunday qilayotganini sezardim. Boshqa rassomlar uzoqdan bizga qarashar va shubhasiz irshayishardi.

«Bor-u... Bu boshqa!» dedim.

Ayolning ovozi biroz jiddiylashdi:

«Shundaymi!... Demak, bu boshqa.»

Va darhol sekin qah-qah otdi.

Turib qochish uchun harakat qildim. Ayol buni sezib:

«Bezovta bo‘lmang, men ketyapman... Sizni onangiz bilan yolg‘iz qoldiray!» dedi.

O‘rnidan turdi, bir necha qadam yurdi. Keyin birdan to‘xtab, yana yonimga yaqinlashdi; shu paytgacha gapirganlariga sira o‘xshamaydigan, jiddiy, hatto biroz g‘amgin ohangda:

«Chindan ham shunday onangiz bo‘lishini xohlarmidingiz?» dedi.

«Ha... Va qanchalik xohlardim!»

«Shundaymi!...»

Orqasini o‘girib, tez va yosh qadamlar bilan uzoqlashdi. Boshimni ko‘tarib qaradim. Kalta qirqilgan sochlari ensasi ustida sakrar va qo‘llarini nimchasining cho‘ntaklariga solgani uchun tor kostyumi gavdasini mahkam qisib turardi.

So‘nggi aytgan jumlam bilan yolg‘onimni qanday fosh qilib qo‘yganimni o‘ylab, katta sarosimaga tushdim. Darhol o‘rnimdan turdim va ko‘zlarimni atrofga burishga jur’at qilolmay, ko‘chaga otilib chiqdim.

Ichimda safarda tanishib, til topishgan, ammo juda tez ajralishga majbur bo‘lgan bir odam bilan xayrlashayotgandek bir his bor edi. Endi bu ko‘rgazmaga oyoq bosa olmasligimni bilardim. Odamlar, bir-birlaridan hech narsa tushunmaydigan odamlar meni bu yerdan ham quvib chiqarishgandi.

Pansionga qaytar-qaytmas eski ma’nosiz kunlar boshlanishini, ovqat paytida Germaniyaning najot rejalarini yoki inflyatsiya tufayli boyligini yo‘qotgan o‘rtahol odamlarning shikoyatlarini tinglashimni, xonamda Turgenev yoki Teodor Shtormning qissalariga berilib qolishimni o‘ylaganim sari, so‘nggi ikki hafta ichida hayotim qanday ma’no kasb eta boshlaganini va buni yo‘qotish nima ekanini payqadim. Bir imkoniyat, mavjudligiga ishonishga ham jur’at qilolmagan bir imkoniyat bo‘sh va ma’nosiz oqib ketayotgan umrimning yoniga qadar yaqinlashib kelgan va keyin birdan, qanday kelgan bo‘lsa shunday to‘satdan va sababsiz chekinib ketgandi. Buni faqat endi tushunayotgandim. O‘zimni taniganimdan beri barcha kunlarimni, o‘zim bexabar va nafsimga e’tirof etmagan holda, bir insonni izlash bilan o‘tkazgan va shu sababli boshqa barcha odamlardan qochgandim. O‘sha rasm izlagan bu insonni topish mumkinligiga, hatto unga juda yaqin turganimga meni bir muddatga bo‘lsa ham ishontirgan, ichimda boshqa hech qachon uxlatib bo‘lmaydigan bir umid uyg‘otgandi. Shuning uchun bu safar tushgan umidsizligim ham shunchalik katta bo‘ldi. Atrofimdan battarroq qochdim, ichimga battarroq yashirindim. Otamga xat yozib, endi qaytmoqchi ekanimni bildirishni o‘ylardim. Ammo «Yevropada nima o‘rganding?» desa, nima deb javob berardim? Yana bir necha oy qolishga, bu muddat ichida uni mamnun qiladigan darajada «xushbo‘y sovungarlik»ni o‘rganishga niyat qildim. O‘sha shved firmasiga yana murojaat qildim va biroz sovuqroq kutib olinganimga qaramay, muntazam ravishda fabrikaga qatnay boshladim. O‘rgangan formula va usullarimni e’tibor bilan bir daftarga yozib borar, bu kasbga oid yozilgan kitoblarni topib, o‘qishga urinardim.$kitap$, 1131) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 5, $kitap$6-bob$kitap$, $kitap$Pansiondagi gollandiyalik beva Frau Tidemann ham men bilan tanishligini ancha ilgarilatgandi. Internatda o‘qiydigan o‘n yashar o‘g‘li uchun olgan bolalar romanlarini menga berib o‘qitar, fikrimni so‘rardi. Ba’zi kechqurunlari ovqatdan keyin ma’nosiz bir bahona bilan xonamga kelar, uzoq o‘tirib gap sotardi. Ko‘pincha nemis qizlari bilan qanday sarguzashtlarim bo‘lganini bilishga urinar, men haqiqatni aytganimda, «voy, sen sho‘x-ey!» degan ma’noni anglatuvchi bilag‘on bir tabassum bilan ko‘rsatkich barmog‘ini silkitar va ko‘zlarini suzardi. Bir kuni tushdan keyin birga sayr qilishni taklif qilgan, kechqurun uyga qaytayotganimizda qistab meni bir pivoxonaga olib kirgandi. Sezmay kech kirgunicha ichibmiz. Bu yerga kelganimdan beri ora-sira pivo ichsam ham, hech o‘sha kechqurungidek bo‘lmagandim. Bir mahal butun zal boshim ustida aylana boshlaganini va hushimdan ketib, Frau Tidemannning quchog‘iga yiqilganimni eslayman. Bir muddatdan keyin o‘zimga kelganimda, mehribon beva ayol ofitsiantlarga ho‘llatgan dastro‘mol bilan yuzimni artayotganini ko‘rdim. Darhol uyga qaytaylik, dedim. Ayol hisobni o‘zi to‘lashni qattiq turib oldi. Tashqariga chiqqanimizda uning mendan kam chayqalmayotganini payqadim. Qo‘ltiqlashib, o‘tib-ketayotganlarga urilib ilgarilardik. Vaqt yarim tunga yaqinlashgani uchun ko‘chalar unchalik gavjum emasdi. Bir joyda, ko‘chaning narigi tomoniga o‘tayotganimizda, g‘alati bir voqea yuz berdi: qarshi yo‘lakka yetganimizda Frau Tidemannning oyog‘i chetga ilinib qoldi; biroz to‘lachadan kelgan ayol yiqilmaslik uchun menga suyanmoqchi bo‘larkan, shekilli, bo‘yi mendan balandroq bo‘lgani uchun, bo‘ynimga osilib oldi. Ammo bu safar muvozanati joyiga kelgan bo‘lsa ham, meni qo‘yib yubormas, qo‘llari orasida battar qisardi. Bilmadim, mastlikning ta’siridanmi, nimadanmi, men ham uyatchanlikni unutib, uni mahkam quchoqlab olgandim. Birdan bu o‘ttiz besh yoshli ayolning och lablarini yuzimda his qildim. Nafasi biroz issiq bo‘lsa-da, bu jo‘shqin muhabbat izhori ichimga og‘ir, ammo yoqimli bir hid kabi yoyildi. Atrofimizdan o‘tgan bir necha kishi kulib, baxt tiladi. Shu payt ko‘zlarim o‘n qadamcha oldindagi chiroq ustuni ostidan biz tomonga kelayotgan bir ayolga tushdi. Butun vujudim ta’riflab bo‘lmaydigan bir hayajon bilan qaltiray boshlaganini his qildim. Hamon menga yopishib turgan ayol buni sezib, battar qizishib, sochlarimni bo‘salarga ko‘mardi. Ammo men endi o‘zimni qutqarishga urinar va bizga yaqinlashayotgan ayolga qaramoqchi edim. Bu u edi. Bir lahza ko‘rgan yuzi tumanli boshimda chaqmoq kabi chaqnagandi. Bu yovvoyi mushuk mo‘ynasi ichida, so‘lg‘in yuzi, qora ko‘zlari va uzunroq burni bilan ko‘rgazmada ko‘rgan rasmning o‘zginasi, «Mo‘yna paltoli Madonna» edi. Yuzida o‘ziga xos o‘sha g‘amgin va bezor ifoda bilan, atrofini sezmayotgandek yurardi. Bizni ko‘rib, bir soniya hayron bo‘ldi va shu lahzada nigohlarimiz to‘qnashdi. Uning ko‘zlaridan tabassumga o‘xshash bir narsa o‘tganini ko‘rdim. Ensamga qamchi tekkandek seskanib ketdim. U bilan ilk bor shunday holda uchrashishning fojiasini va shunday bir tabassum bilan men haqimda birinchi hukmini chiqarishi nima ekanini mastligimga qaramay juda yaxshi tushunardim. Nihoyat keksa ayolning qo‘llaridan qutuldim. Darhol yugurib «Mo‘yna paltoli Madonna»ga yetib olmoqchi bo‘ldim. Nima qilishimni, nima deyishimni bilmay, ko‘cha burchagigacha bordim. G‘oyib bo‘lgandi. Atrofga daqiqalab alangladim, hech kim yo‘q edi. Frau Tidemann yana yonimga kelib: «Senga nima bo‘ldi? Ayt-chi, senga nima bo‘ldi?» deb so‘rardi. Qo‘ltig‘imdan olib, meni uy tomonga sudradi. Yo‘lda qo‘limni gavdasiga bosar, yuzimga engashardi. Issiq nafasi bu safar menga chidab bo‘lmaydigan darajada og‘ir tuyula boshlagandi... Shunga qaramay qarshilik qilmasdim. Hayotimda hech kimga qarshilik qilishga o‘rganmagandim. Qo‘limdan keladigani faqat qochish edi, uni ham hozir qila olmasdim: ayol uch qadam bormay meni ushlab olardi. Ayni paytda, hozirgina bo‘lgan tasodif meni gangitib qo‘ygandi. Mastligim kamaygani uchun tartibli tarzda o‘ylashga urinar va bir necha daqiqa oldin yuzimga tikilib jilmaygan ko‘zlarni eslamoqchi edim. Ammo bularning hammasi endi menga bir xayol, isitmali boshim to‘qib chiqargan dahshatli manzaralardek tuyulardi. Yo‘q, uni ko‘rmagandim. Bunday holatda u bilan uchrashgan bo‘lishim mumkin emasdi. Bularning hammasi yonimdagi ayolning meni quchoqlashi, o‘pishi va nafasini yuzimda kezdirishidan tug‘ilgan alahlashlar edi... Tezroq uyga borib, to‘shagimga cho‘zilish, darhol uxlab qolish va ma’nosiz vahimalardan qutulishni istardim. Ammo ayolning meni qo‘yib yuborish niyati aslo yo‘q edi. Uyga yaqinlashgan sari harakatlari yanada jo‘shqin tus olar, qondirilmagan ehtiroslar kuchaytirgan qo‘li meni battar qisardi.

Zinapoyada yana bo‘ynimga tashlandi, chaqqon bir harakat bilan qutuldim va yuqoriga otildim. U katta gavdasi bilan zinalarni silkitib va bo‘g‘ilgudek nafas olib, ortimdan yugurardi. Kalitni xonamning eshigiga solishga urinayotganimda, yo‘lakning narigi boshidan sobiq mustamlaka savdogari Herr Dyopke ko‘rindi. Sekin-sekin yurardi. Uning shu paytgacha yotmay bizni kutib turganini tushundim va chuqur nafas oldim; ancha badavlat va ayollik davrining eng qaynoq paytlarida bo‘lgan bu beva ayolga nisbatan qandaydir shirin niyatlar ko‘nglida borligini butun pansion ahli bilardi. Hatto ayol ham bu samimiy hislarga unchalik begona emasligi, ellikdan oshgan bo‘lsa-da tetikligini saqlab qolgan bu keksa bo‘ydoqni yumshoq rishtalar bilan bog‘lab olish borasida muayyan rejalari borligi aytilardi. Ikki qadrdon yo‘lakda bir-biriga duch kelib, bir muddat to‘xtab qolishdi. Men darhol xonamga kirib, eshikni ichkaridan qulfladim. Tashqarida pichirlab bir suhbat boshlandi va uzoq davom etdi. Ehtiyotkorlik bilan berilgan savollarga ko‘ngilga tegmaydigan javoblar berilayotgani va bu izohlar ishonishga ahd qilgan quloqlarga yumshatuvchi ta’sir ko‘rsatayotgani anglashilardi. Biroz o‘tib oyoq tovushlari va pichirlashlar yo‘lakning narigi boshiga tomon uzoqlashib, g‘oyib bo‘ldi.

To‘shakka yotar-yotmas uxlab qolibman. Tongga yaqin og‘ir tushlar ko‘rdim, mo‘yna paltoli ayol turli shakllarda qarshimga chiqar, o‘sha dahshatli va ezuvchi tabassumi bilan meni to‘lg‘antirardi. Unga nimadir demoqchi, nimanidir so‘zlab bermoqchi, izoh bermoqchi bo‘lardim, ammo uddalay olmasdim. Qora ko‘zlarining o‘tkir ifodasi jag‘larimni qulflab qo‘yardi. U tomonidan o‘zgarmas bir hukm bilan mahkum etilganimni ko‘rgan sari battar to‘lg‘anar, chuqur umidsizlikka tushardim. Hali tong otmay uyg‘ondim. Boshim og‘rirdi. Chiroqni yoqib, biror narsa o‘qishga urindim. Satrlar ko‘z oldimdan o‘chib ketar va oq sahifalarning o‘rtasida, tumanlar ichida, mening bechoraligim ustidan ovozsiz va ichdan qah-qah otib kuladigan ikki qora ko‘z paydo bo‘lardi. Kecha kechqurun ko‘zimga faqat bir xayol ko‘ringanini bilsam ham, tinchiy olmasdim. Turib kiyinib, ko‘chaga chiqdim. Sovuq, nam bir Berlin tongi edi. Ko‘chalarda kichkina qo‘l aravachalari bilan uylarga sut, sariyog‘ va kichkina nonlar qoldirib ketayotgan shogirdlardan boshqa hech kim yo‘q edi. Ko‘cha burchaklarida bir necha politsiyachi kechasi devorlarga yopishtirilgan inqilobiy varaqalarni yulib, yirtishga urinardi. Kanal bo‘ylab Tirgartengacha yurdim. Jimjit suv ustida ikki oqqush, o‘yinchoqdek qimirlamay, suzib yurardi. O‘rmonda maysalar va o‘rindiqlar jiqqa ho‘l edi. Bu o‘rindiqlardan birida, ustiga o‘tirilaverib g‘ijimlangan bir gazeta va bir nechta soch to‘g‘nog‘ichi bor edi. Ularni ko‘rib, kecha kechqurungi holimni esladim. Har holda Frau Tidemann ham pivoxonada va yo‘llarda ancha soch to‘g‘nog‘ichi tushirib qoldirgan bo‘lsa kerak va hozir, ehtimol, xonaqo‘shnisi keksa Herr Dyopkening yonida xotirjam uyqu uxlayotgan, ertalab xizmatkorlar uyg‘onmasdan turib, o‘z xonasiga o‘tishi kerakligini o‘ylamayotgan edi.

Fabrikaga har doimgidan ertaroq bordim va eshik og‘asi bilan juda samimiy salomlashdim. Ishga butun kuchim bilan yopishib, ishsizlik tug‘diradigan og‘ir vahimalardan shu yo‘l bilan qutulishga ahd qilgandim. Ichiga atirgul moyi solinadigan sovun qozonlari yonida daftarimga uzoq-uzoq qaydlar yozdim. Sovunlarga tamg‘a bosadigan presslar qaysi fabrikalar mahsuloti ekanini yozib oldim. O‘zimni allaqachon Havranda quradigan katta va zamonaviy sovunxonaning direktori sifatida ko‘rar, ustida «Mehmet Raif — Havran» tamg‘asi bo‘lgan pushti rangli, tuxumsimon sovunlarning yumshoq va xushbo‘y qog‘ozlar ichida butun Turkiyaga qanday tarqalishini tasavvur qilardim.

Tushga yaqin siqilishim kamayganini va hayotni biroz pushti ko‘ra boshlaganimni payqadim. O‘zimni qanchalik ma’nosiz narsalar bilan qiynaganimni tushunar, butun aybni xayolparastligimda, o‘z ichimga yopilib vasvasaga berilishimda ko‘rardim. Ammo endi o‘zgaraman. Kasbga oid kitoblardan tashqari o‘qishni ham kamaytiraman. Men kabi bir obro‘li oila farzandining baxtli bo‘lmasligi uchun qanday sabab bor edi?

Otamning zaytunzorlari, Havrandagi ikki fabrika va bir sovunxona meni kutardi. Ikkalasi ham boy erlarga tekkan opalarimning ulushlarini ham olib, yurtimning obro‘li savdogari bo‘lib yashardim. Dushman vatandan quvilgan, milliy armiya Havranni ozod qilgandi. Otam xatlarida jo‘shib, ketma-ket vatanparvarona jumlalarni terib tashlardi. Biz ham bu yerda, elchixonada katta yig‘ilish o‘tkazib, g‘alabaning hayajonini totgandik. Ora-sira odatiy jimligimdan chiqib, Herr Dyopke va uning yonidagi ishsiz ofitserlarga Germaniyani qanday qutqarish haqida, Anado‘li harakati borasida bilganlarimga tayanib, maslahatlar berardim... Unday bo‘lsa, o‘rtada siqiladigan narsa yo‘q edi. Ma’nosiz — hatto ma’noli bo‘lsa ham nima bo‘pti — bir rasm, xayoliy voqealarga asoslangan bir roman hayotimda nega rol o‘ynashi kerak edi... Yo‘q, endi butunlay o‘zgaraman...

Shunga qaramay, kech kirib, atrof qorong‘ilashgach, ichimga sababsiz bir g‘am cho‘kdi. Dasturxonda Frau Tidemann bilan uchrashmaslik uchun ovqatni tashqarida yeyishga qaror qildim va ikki krujka pivo ichdim. Ammo butun urinishlarimga qaramay, kunduzgi nekbinligim qaytib kelmasdi. Yuragim atrofida tinmay siqilib ezilayotgan bir narsa bordek edi. Ochiq havoda kezsam, bu yomon ruhiy holatdan qutularman, deb umid qilib, shoshib hisobni to‘ladim. Tashqarida mayda yomg‘ir yog‘ar va osmon bulut edi. Shaharning mo‘l chiroqlarining qizg‘ish aksini tepamizdagi past bulutlarda tomosha qilish mumkin edi. Kurfyurstendamm deb ataladigan keng va uzun ko‘chaga keldim. Bu yerda osmon butunlay yorug‘ tus olar, yuzlab metr yuqoridan to‘kiladigan yomg‘ir tomchilari ham to‘q sariq rangga bo‘yalardi. Ko‘chaning ikki tomoni restoranlar, kinoteatrlar, teatrlar bilan qoplangan edi. Yo‘laklarda yomg‘irga qaramay hech tartibini buzmaydigan odamlar sayr qilishardi. Ma’nosiz va bir-biriga aloqasi yo‘q qandaydir narsalarni o‘ylab, sekin-sekin yurardim. Go‘yo boshimga kelishda qaysarlik qilayotgan bir fikrni uzoqlashtirmoqchi edim. Har bir peshlavhani o‘qir, har bir yorug‘ reklamani ko‘zdan kechirardim. Kilometrlab cho‘zilgan bu ko‘chada shu tarzda bir necha marta borib keldim. Keyin o‘ngga burilib, Vittenberg maydoni tomon yurdim.

Bu yerda KaDeVe deb ataladigan katta do‘kon oldidagi yo‘laklarda oyoqlariga qizil etik kiyib, ayollardek yuzlarini bo‘yab yuradigan qandaydir yigitlar o‘tib-ketayotganlarga taklifkor ko‘zlar bilan qarashardi. Soatimni chiqardim. O‘n birdan o‘tgandi. Demak, vaqt shunchalik o‘tib ketgan ekan. Qadamlarim birdan tezlashdi, u yerlarga yaqin bo‘lgan Nollendorf maydoni yo‘lini tutdim. Bu safar qayoqqa ketayotganimni juda yaxshi bilardim. Kecha kechqurun «Mo‘yna paltoli Madonna»ni o‘sha yerda va aynan shu paytlarda uchratgandim. Maydon bo‘sh edi. Janub tomonidagi katta teatr binosi oldida bir politsiyachi aylanib yurardi. Ro‘paradagi ko‘chaga kirdim va bir kecha oldin Frau van bilan quchoqlashib turgan joyimizga keldim. Go‘yo izlagan odamim birdan paydo bo‘ladigandek ko‘zlarimni oldindagi chiroq ustuni ostiga tikdim. Kecha kechqurun ko‘rganim bir xayol, mast boshimning bir vahimasi ekanini o‘zimga shunchalik uqtirgan bo‘lsam ham, mana endi bu yerda uni, o‘sha ayolni, balki o‘sha xayolni kutayotgandim. Ertalabdan beri qurgan binoim o‘rnida shamol esardi. Men yana avvalgidek dunyodan uzoq va hamisha tasavvurlarim va ichki dunyomning o‘yinchog‘i edim.

Xuddi shu payt maydonning o‘rtasidan o‘tib, men turgan ko‘chaga tomon kelayotgan bir odamni ko‘rdim. U yerdagi uylardan birining eshik oralig‘iga yashirinib, kuta boshladim. Boshimni cho‘zib qaraganimda, qisqa va qat’iy qadamlar bilan bu tomonga yaqinlashayotgan mo‘yna paltoli ayolni tanidim. Bu safar adashishimga imkon yo‘q edi. Mast emasdim. Tuflilarining chiqaradigan quruq tovushlari xilvat ko‘chaning ikki tomonidagi uylarga urilib aks-sado berardi. Yuragim maydalanayotgandek og‘riy boshladi va dahshatli tezlikda ura boshladi. Oyoq tovushlari yaxshigina yaqinlashib qolgandi. Ko‘chaga orqamni o‘girib, eshik bilan ovora bo‘lardim. Go‘yo ochib ichkari kiradigandek qiyofaga kirib, engashgandim. Oyoq tovushlari naq orqamga kelganda, yiqilmaslik va kichkina bir faryod chiqarmaslik uchun katta kuch sarfladim va yonimdagi devorni ushladim. Ayol yo‘lida davom etdi, men turgan joyimdan chiqib, uni yana ko‘zdan yo‘qotishdan qo‘rqib, juda yaqindan ergasha boshladim. Yuzini ko‘rmagandim. U bilan uchrashishdan shunchalik qo‘rqqan bo‘lsam ham, endi besh-olti qadam orqasidan yurardim. Ayol buni sezmayotgandek ko‘rinardi. Meni ko‘rib qolishi ehtimoli qarshisida yashirinadigan joy izlagan bo‘lsam, nega bu yerga kelib, yo‘lini poylagan edim? Endi nega orqasidan ketayapman? U o‘shamidi? Tunning qandaydir soatida bir ko‘chadan o‘tgan ayol ertasi kechqurun yana o‘sha joydan o‘tishi kerak, deb qayerdan hukm chiqarardim? Bu savollarning hammasiga javob beradigan holda emasdim. Hech kamaymaydigan yurak o‘ynashi bilan uning orqasidan borar va birdan orqasiga qarab meni ko‘rib qolishi ehtimolini o‘ylagan sari battar hayajonlanardim... Boshim egik, asfalt yo‘lakdan boshqa hech narsani ko‘rmay, oyoq tovushlariga ergashib yurardim. Birdan bu tovushlar tindi. Turgan joyimda qotib qoldim. Boshimni battar egib, mahkumdek kutdim. Hech kim menga yaqinlashmadi, hech kim: «Nega ortimdan kelyapsiz?» demadi. Faqat bir necha soniyadan keyin turgan joyim ko‘chaning boshqa qismlaridan yorug‘roq ekanini payqadim.

Sekin ko‘zlarimni ko‘tardim: o‘rtada hech qanday ayol yo‘q edi. Bir necha qadam oldinda eshigi elektr chiroqlar bilan yoritilgan, ancha mashhur bir kabare bor edi. Ko‘chaga tomon chiqib turgan ulkan bir lavha ustida ko‘k lampalar bilan yozilgan «Atlantik» so‘zi goh yonib, goh o‘chardi va yozuvning pastki qismida yana lampalardan yasalgan, dengiz to‘lqinlariga o‘xshash shakllar bor edi. Eshikda turgan zarhal kiyimli, qizil kepkali, ikki metrcha bo‘yli bir odam engashib, meni ichkariga taklif qildi. Ayol shu yerga kirganini tushundim va ikkilanmay odamga yaqinlashdim:

«Hozirgina oldimda ketayotgan mo‘yna paltoli ayol shu yerga kirdimi?»

Eshik og‘asi yana bir marta engashib: «Ha!» dedi.

Yuzida juda ma’noli bir tabassum bor edi. Xayolimdan birdan bu ayol bu yerning doimiy mijozlaridan biri bo‘lishi mumkin, degan fikr o‘tdi. Har kechqurun aynan bir soatda kelishi shuni ko‘rsatardi. Chuqur va yengil nafas olib, paltomni yechdim va zalga kirdim.

Ichkari gavjum edi. O‘rtada, chuqurlikda, dumaloq raqs maydonchasi; ro‘parada orkestr, chetlarda baland va xilvat lojalar bor edi. Ularning yarmidan ko‘pining pardalari yopiq edi, ichidagi juftliklar ora-sira raqs tushish uchun maydonga chiqar, keyin yana lojalariga kirib, pardalarini tortib olardi. Hali hech kim egallamagani bilinib turgan bittasiga borib o‘tirdim. Bir pivo buyurdim. Yurak o‘ynashim bosilgandi. Hech shoshilmaydigan ko‘zlar bilan atrofga qaradim. Uni, mo‘yna paltoli ayolni, haftalardan beri uyqumni qochirgan insonni yonida keksa yoki yosh bir sayoq bilan shu stollardan birida topishimni va shunchalik katta ahamiyat, shunchalik chuqur ma’no bergan ayolning o‘z nafsini qanday bozorga solayotganini ko‘rib, barcha bo‘sh xayollarimdan qutulishimni umid qilardim. Raqs maydonchasi atrofidagi stollarda yo‘q edi. Har holda lojalardan biriga kirgandi. Achchiq-achchiq kulayotganimni his qildim. Odamlarga ular aslida qanday bo‘lsa, undan boshqacha ko‘zlar bilan qarashda qaysarlik qilishimdan ranjirdim. Yigirma to‘rt yoshga kirgan bo‘lsam ham, hali bolaligimning soddaligidan qutula olmagandim. Oddiy, hatto, ehtimol, unchalik chiroyli bo‘lmagan bir rasm menda qanday haddan ziyod taassurotlar qoldirgan, qanday keng umidlar tug‘dirgandi. O‘sha so‘lg‘in inson yuziga kitoblarni to‘ldirgudek ko‘p ma’nolar bergan, unda haqiqatda aslo mavjud bo‘lmagan fazilatlarni topgandim. Holbuki u ko‘p yosh ayollar kabi bunday ko‘ngilochar joylarda arzon lazzatlar ketidan yugurardi. Men shunchalik hurmat bilan tomosha qilgan yovvoyi mushuk mo‘ynasi ham, har holda, bu yerlardagi xizmatlarining evazi edi.

Pardalari yopiq turgan lojalarni navbat bilan ko‘z ostiga olib, ichidagilarni tanishga qaror qildim; yarim soatdan keyin bu mahram burchaklarning qaynoq juftliklarini butunlay yodlab olgandim. Mo‘yna paltoli ayol ulardan birida emasligi aniq edi. Hammaning qiziqishini uyg‘otishni ham bo‘ynimga olib, pardalar ochilib-yopilgan sari diqqat bilan ichkariga qarardim. Hech birida yolg‘iz yoki juft bo‘lib o‘tirgan va raqsga chiqmaydigan hech kim yo‘q edi.

Yana iztirobli bir ikkilanishga tushdim. Bugun kechqurun ham noto‘g‘ri ko‘rdimmi? Bunday mo‘ynani Berlinda yolg‘iz bir ayol kiymasdi-ku? Aslida yuzini ham ko‘rmagandim. Bir kecha oldin mast holimda kinoyali tabassum bilan menga ko‘zlarini tikkan ayolni yurishidan tanishimga imkon bormidi? Qani, kecha kechqurun uni chindan ko‘rganmidim? Yoki hamma narsa men bugun ertalabdan beri talqin qilganimdek bir xayoldan iboratmidi? O‘zimdan qo‘rqa boshladim. Menga nima bo‘layotgandi? Bir rasmning bunchalik ta’siri ostida qolish... Keyin undagi ayol kechasi qarshimga chiqdi, deb o‘ylash, keyin oyoq tovushlari va mo‘ynasiga qarab hukm chiqarib, tasodifiy bir ayolning orqasidan ergashish... Darhol chiqib ketishdan va o‘zimni qattiq nazorat ostiga olishdan boshqa chora yo‘q edi.

Zal birdan qorong‘ilashdi. Faqat orkestr turgan joyda xira yorug‘lik bor edi. Raqs maydonchasi bo‘shab qolgandi. Biroz o‘tib og‘ir bir musiqa boshlandi. Cholg‘ular ortidan ingichka bir skripka ovozi eshitildi. Ovoz sekin-sekin yaqinlashardi. Oq va juda ochiq yoqali libos kiygan yosh bir ayol skripka chalishda davom etib, pastga tushdi. Juda past, ammo erkak ovoziga yaqin bir alt bilan o‘sha zamonning urfdagi qo‘shiqlaridan birini ayta boshladi. Bir projektor yerda tuxumsimon doira chizib, san’atkorni yoritardi.

Darhol tanidim. Endi barcha ikkilanishlarim, ming bir xil ma’nosiz taxminlarim uchib ketgandi. Ichimni yana bir burov qamrab oldi. Uning bu yerda, atrofiga shunchalik yolg‘ondakam tabassumlar sochishga, shunchalik istamay noz-karashmalar qilishga majbur bo‘lib ishlashi menga juda alamli tuyuldi.

Rasmda ko‘rgan ayolni har qanday holatda, hatto quchoqdan quchoqqa o‘tib yurganda ham tasavvur qilish mumkin edi. Ammo uni bunday ko‘rishimni xayolimga keltira olmasdim. Bu holatida xayolimda yashatgan mag‘rur, beparvo, kuchli irodali ayol bilan qiyoslab bo‘lmaydigan darajada ochiq-oydin bir bechoralik bor edi.

«Uni hozirgina o‘ylaganimdek, erkaklar bilan birga mast bo‘lib ichib, raqs tushib va o‘pishib yurganda ko‘rsam yaxshiroq edi!» deb o‘yladim. Chunki bularni nima bo‘lganda ham xohlab qilgan bo‘lardi. O‘zini unutib, beparvo qilgan bo‘lardi. Ammo endi qilayotgan bu ishini aslo istamasligi ko‘rinib turardi. Skripka chalishida hech qanday g‘ayrioddiylik yo‘q edi va ovozi faqat o‘z-o‘zidan chiroyli, to‘g‘rirog‘i ta’sirli edi. Mast bir o‘g‘il bolaning og‘zidan to‘kilayotgandek shikoyat bilan titraydigan qo‘shiqlar aytardi. Yuzida yamoqdek turgan jilmayish g‘oyib bo‘lish uchun kichkina bir fursat kutayotgandek edi; darhaqiqat, stollardan biriga engashib, mijozlarga qarab bir necha xumor nag‘ma otgandan keyin boshqa stolga ketayotib, chehrasi bir lahzaga jiddiylashar, aynan rasmida ko‘rgan ifodamni olardi. Dunyoda menga hech narsa tabiatan mahzun bir insonning zo‘rlab kulishga urinishichalik achchiq tuyulmagan. U yaqinlashgan stollardan birida o‘tirgan yosh va mast bir erkak sekin stulidan turib, uni yalang‘och yelkasidan o‘pdi. Ayolning yuzidan ilon chaqqandek bir burishish va vujudidan muzdek bir titroq o‘tdi, ammo bu juda qisqa, balki soniyaning chorak qismidan ham kamroq vaqt davom etdi. Keyin qaddini rostlab, jilmayib erkakka qaraganini va ko‘zlari bilan go‘yo: «Oh, qanday yaxshi qildingiz!» deyishga urinayotganini, va yonidagining bu harakatidan asabiylashgandek ko‘ringan, erkakning stoldoshi bo‘lgan ayolga ko‘zlarini qaratib: «Kechirasiz, xonim, erkaklar bizga nisbatan bunday narsalarni qilishda erkinlar!» demoqchi bo‘lgan ifoda bilan boshini silkitganini ko‘rdim.

Har bir qo‘shiqdan keyin bir necha qarsak eshitilar va ayol boshi bilan orkestrga boshqa bir narsa chalishni ishora qilardi. Keyin o‘sha qalin va shikoyat to‘la ovozi bilan boshqa bir qo‘shiqni boshlar, oq etaklari ostida yo‘qolib ketadigan oyoqlarini parket ustida sudrab, stoldan stolga ilgarilar va bir-birining bo‘yniga osilib turgan mast juftliklarning tepasida yoki ichida nimalar bo‘layotgani ko‘rinmaydigan lojalarning yopiq pardalari oldida boshini skripkaga suyab, unchalik usta bo‘lmagan barmoqlarini torlarda yurgizardi.$kitap$, 1087) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 6, $kitap$7-bob$kitap$, $kitap$Uning mening stolimga yaqinlashayotganini ko‘rib, katta sarosimaga tushdim. Unga qanday qarashimni, nima qilishimni bilmasdim. Keyin bu holimga kuldim. Kecha yarim tunda qorong‘i ko‘chada ko‘rgan bir odamni tanishi mumkinmidi? Men u uchun bu yerga ko‘ngil ochishga va ko‘ngilochar hamroh topishga kelgan har qanday yigitdan, bir mijozdan boshqa kim ham bo‘lardim? Shunga qaramay boshimni egib olgandim. Uning yerda sudralaverib uchlari changga botgan etagini va uning ostidan burni biroz tashqariga chiqib turgan oq, ochiq tuflisini ko‘rdim. Paypoqsiz edi. Oyog‘ining ustki qismida, barmoqlari boshlanadigan joyda, projektorning xira oq nuriga qaramay pushtiligi bilinib turgan, bir barmoq enida kichkina bir qism bor edi. Ko‘zlarim shu yerga tushganida, butun vujudini yalang‘och ko‘rgandek bir titroq va uyat bilan ko‘zlarimni yuqoriga ko‘tardim. U diqqat bilan menga qarab turardi. Qo‘shiq aytmayotgan, faqat skripka chalayotgandi. Yuzida o‘sha omonat jilmayish yo‘q edi. Nigohlarimiz to‘qnashganda, ko‘zlari bilan meni do‘stona salomladi. Ha, hech mubolag‘asiz, hech irshaymay, eski bir do‘st kabi meni salomladi. Buni faqat ko‘zlarini bir marta yumib-ochish bilan, ammo adashishimga imkon bermaydigan darajada aniq qildi. Keyin kuldi. Butun yuziga yoyilgan, ochiq, toza, yolg‘onsiz bir kulgi bilan kuldi. Eski do‘stga kulgandek kuldi... Bir muddat chalgach va meni yana bir bor, bu safar ko‘zlari va boshi bilan salomlagach, boshqa stollarga ketdi.

O‘rnimdan sapchib turib, bo‘yniga osilish va uni yig‘lab-yig‘lab o‘pish uchun dahshatli bir istak his qildim. Hayotimda hech qachon bunchalik baxtli bo‘lganimni, ichim bunchalik kengayganini eslamayman. Bir insonning boshqa bir insonni deyarli hech narsa qilmay bunchalik baxtli qilishi qanday mumkin edi? Do‘stona bir salom va toza bir kulgi... Va men shu lahzada boshqa hech narsa istamasdim. Dunyoning eng boy odami edim. Ko‘zlarim bilan uni kuzatib, g‘o‘ldirardim: «Senga rahmat... Rahmat!..» Va ko‘rgazmadagi rasmni tomosha qilarkanman o‘ylaganlarim to‘g‘ri chiqqanini ko‘rib mamnun bo‘lardim. U aynan men tasavvur qilgandek edi... Boshqacha bo‘lganida, menga bunday tanish ko‘zlar bilan qarab, salom berarmidi?

Bir mahal ichimdan jizz etib bir shubha o‘tdi: «Meni birovga o‘xshatdimikan?» dedim. Yoki kecha kechqurun ko‘chada sharmanda holda ko‘rgan bu chehra o‘ziga begona tuyulmagani va meni qayerdan tanishini hech eslay olmagani uchun ehtiyot yuzasidan salomladimi? Ammo yuzida eng kichik ikkilanish, xotirasini titkilayotganini ko‘rsatadigan bir parishonlik yo‘q edi... To‘la ishonch bilan ko‘zlarimning ichiga qaragan, keyin kulgandi. Nima bo‘lganda ham, uning menga bu yaqinlikni ko‘rsatishi meni dunyoning eng baxtiyor odamiga aylantirishga yetardi. Yuzimda hayotidan mamnun odamlarning o‘sha surbet va xotirjam kulgisi bilan stolimda o‘tirar, oldimga, atrofimga va endi zalning narigi boshiga ketgan yosh ayolga qarardim. To‘q rangli, to‘lqinli va kalta sochlari ensasiga to‘kilgandi. Yalang‘och qo‘llari harakatlangan sari beli sekin o‘ngga, chapga egilar, yelkasida ingichka mushaklar qimirlardi.

So‘nggi qo‘shig‘ini aytib bo‘lgach, tez qadamlar bilan orkestr ortida g‘oyib bo‘ldi, chiroqlar yana yondi. Men baxtimning quvonchi ichida hech narsani o‘ylamay bir muddat turdim. Keyin «Endi nima qilish kerak?» deb o‘zimdan so‘radim. Darhol tashqariga chiqib, eshik oldida uni kutishim kerakmidi?... Qanday maqsadda?... U bilan bir og‘iz ham gaplashmagan holda yo‘lini poylab:

«Sizni uyingizgacha kuzatib qo‘ysam bo‘ladimi?» desam, men haqimda qanday hukm chiqarardi? Menga ozgina e’tibor ko‘rsatganiga eng siyqa xotinboz jumlasi bilan javob qaytarardimmi?

Eng nazokatli harakat darhol chiqib ketish va ertaga kechqurun yana kelish, degan qarorga keldim. Sekin-sekin tanishlikni ilgarilatardim... Bir kecha uchun shuncha ham ko‘p edi... Aslida kichikligimdan beri baxtni isrof qilishdan qo‘rqar, bir qismini kelajak uchun saqlab qo‘yishni istardim... Bu hol garchi ko‘p imkoniyatlarni qo‘ldan boy berishimga sabab bo‘lsa-da, ortiqchasini istab, omadimni hurkitib yuborishdan hamisha tortinardim.

Ofitsiantni chaqirish uchun atrofga alangladim. Ko‘zlarim orkestr orasidan o‘tib zalga tomon kelayotgan ayolga tushdi. Qo‘lida skripkasi yo‘q edi. Tez-tez yurardi. Men turgan tomonga yaqinlashayotganini ko‘rib, atrofga qaradim... Menga, mening stolimga kelayotgan edi. Biroz avvalgidek do‘stona kulardi. Oldimda to‘xtadi va qo‘lini uzatib:

«Qalaysiz?» dedi.

Faqat shu lahzada sarosimamdan biroz qutuldim va o‘rnimdan turishni aqlimga keltirdim.

«Rahmat... Yaxshiman!...»

Qarshimdagi stulga o‘tirdi. Yuzlariga to‘kilgan sochlarini orqaga tashlash uchun boshini silkitdi, keyin ko‘zlarini menga tikib:

«Mendan xafamisiz, shekilli?» dedi.

Butunlay dovdirab qoldim. Nima demoqchi ekanini tushunmaganim uchun xayolimga bir talay noo‘rin ehtimollar kelardi.

«Yo‘q», dedim. «Nima keragi bor!»

Ovozi aslo begona emasdi. Yuzining har bir chizig‘ini yoddan bilishim, hatto unda haqiqatda mavjud bo‘lgandan ancha ko‘proq ma’nolar topishim tabiiy edi.

Rasmini kunlab tomosha qilib, xayolimga naqsh qilgan, keyin bu tasvirni Madonna rasmi bilan yaxshigina to‘ldirgandim. Ammo ovozi... Buni har holda qayerdadir eshitgan bo‘lsam kerak. Balki juda uzoq zamonlarda, bolaligimda... Balki faqat xayolimda.

Bularni o‘ylashdan qutulish uchun bir harakat qildim. Mademki u qarshimda turgan va men bilan gaplashayotgan ekan, endi boshqa narsalar bilan mashg‘ul bo‘lish keraksiz va ma’nosiz edi.

Ayol yana so‘radi:

«Demak, xafa emassiz... Xo‘p, lekin nega boshqa hech kelmadingiz?»

Voy... Meni chindan ham boshqa birovga o‘xshatibdi... «Meni qayerdan taniysiz?» deb so‘rash uchun lablarimni qimirlatdim. Unchalik halol bo‘lmagan bir fikr bilan bundan voz kechdim. Agar bu savolimdan keyin adashganini tushunib, qisqa bir uzr bilan turib ketsa-chi?

Bu ajoyib go‘zal tush qanchalik uzoq davom etsa, shunchalik yaxshi edi. Uni bo‘lishga, yarim qoldirishga, haqiqat evaziga bo‘lsa ham uyg‘onishga haqqim yo‘q edi.

Ayol mening javob bermayotganimni ko‘rib, boshqa savolga o‘tdi:

«Onangizdan xat olib turibsizmi?»

Bir soniyadan kam davom etgan dahshatli sarosimadan keyin stuldan sapchib turdim. Uning qo‘llarini ushlab:

«E Xudoyim, u siz edingizmi?» deb qichqirdim. Hamma narsani tushungandim. Bu ovozni qayerdan tanishimni eslayotgandim.

Ayol tiniq qah-qah otib kuldi:

«Juda g‘alati bolasiz!» dedi.

Bu qah-qahani ham esladim. Ko‘rgazmada o‘sha rasm qarshisida xayolchan o‘tirganimda yonimga kelib, bu rasmda nima topganimni so‘ragan, «Onamga o‘xshaydi!» deganimda, «Sizda onangizning surati yo‘qmi?» deb qah-qah otib kulgan ayol shu edi... Uni o‘shanda qanday qilib taniy olmaganimni hech tushunolmasdim. Rasm aslini ko‘rish qudratini ko‘zlarimdan oladigan darajada meni qamrab olganmidi?

«Lekin siz o‘shanda aslo o‘sha rasmga o‘xshamasdingiz!» deb g‘o‘ldiradim.

«Qayerdan bilasiz?» dedi. «Yuzimga qaramadingiz-ku!»

«Yo‘q, unday deb o‘ylamayman... Qanday bo‘lishi mumkin?»

«Ha, bir necha marta qaradingiz... Lekin qanday?... Go‘yo ko‘rmaslik uchun!...»

Keyin hamon kaftlarim ichida turgan qo‘llarini tortib olib:

«Do‘stlarimning yoniga qaytganimda, meni tanimaganingizni aytmadim», dedi. «Bo‘lmasa sizning ustingizdan juda kulishardi!»

«Rahmat!»

Biroz o‘yladi; ko‘zlaridan bir bulut o‘tdi; birdan jiddiylashib:

«Xo‘sh, hali ham shunday onangiz bo‘lishini xohlaysizmi?» dedi.

Avvaliga eslamay to‘xtab qoldim. Keyin tez javob berdim:

«Albatta... Albatta... Va qanchalik!»

«O‘shanda ham aynan shunday degandingiz!»

«Balki...»

Yana kuldi.

«Lekin men sizning onangiz bo‘la olamanmi?»

«Oh, yo‘q, yo‘q!»

«Balki opangiz!»

«Necha yoshdasiz?»

«Shunaqa narsa so‘raladimi? Lekin mayli, yigirma olti!... Siz-chi?»

«Yigirma to‘rt!»

«Ko‘rdingizmi? Opangiz bo‘la olaman!»

«Ha...»

Bir muddat jim qoldik... Boshimning ichida unga aytiladigan cheksiz-chegarasiz narsalar borligini his qilardim, yillab aytilsa ham tugamaydigan narsalar... Ammo ularning hech biri shu lahzada xayolimga kelmasdi. U ham hech narsa demay oldiga qarab turardi. O‘ng tirsagini stolga tiragandi. Qo‘li oq dasturxon ustiga shunchaki tashlab qo‘yilgandi. Kichkina, uchlariga tomon o‘tkirlashadigan va suyaklari juda ingichka ekanini his qildiradigan barmoqlari bor edi va ularning uchi, sovqotgandek, qizil edi. Biroz avval kaftimda tutgan qo‘llari chindan ham sovuq bo‘lganini esladim. O‘zimcha bundan foydalanmoqchi bo‘lib:

«Qo‘llaringiz qanchalik sovuq edi!» dedim.

Ikkilanmay javob berdi:

«Isiting!» Va ikkalasini birdan uzatdi.

Yuziga qaradim. Ko‘zlari hukmron va irodali edi. Ilk bor gaplashayotgan erkakka qo‘llarini topshirishda hech qanday g‘ayrioddiylik ko‘rmayotgandek edi. Nahotki?.. Hamisha o‘sha noo‘rin ehtimollar xayolimga kelardi. Biror narsa deb ularni boshimdan uzoqlashtirish uchun:

«Sizni ko‘rgazmada taniy olmaganim uchun biroz uzrli edim!» dedim. «Shunchalik quvnoq, hatto kinoyali edingizki... Keyin, qanday aytsam, har bir holingiz rasmdagining aksi edi... Sochlaringiz kalta... Yubkangiz ham kalta va ko‘ylagingiz tor-tor edi... Go‘yo yugurgandek, sakragandek yurardingiz... Sizni tanqidchilar «Madonna» degan o‘sha vazmin, o‘ychan, hatto biroz mahzun rasmga o‘xshatish har holda qiyin ish edi... Lekin hayronman... Demak, juda parishon ekanman!»

«Ha, juda... Sizni ko‘rgazmaga birinchi kelgan kuningizdan beri eslayman. Zerikkandek aylanib yurib, birdan mening portretim oldida to‘xtadingiz... Shunday g‘alati diqqat bilan qaray boshladingizki, o‘tib-ketayotganlar ham ajablanishdi. Men ham avvaliga rasmni biror tanishingizga o‘xshatdingiz, deb o‘ylagandim. Keyin har kuni kela boshladingiz... Osonlikcha tushunishingiz mumkin bo‘lgan bir qiziqishga tushdim. Bir necha marta yoningizga yaqinlashib, rasmni siz bilan birga, go‘yo yolg‘iz-yolg‘iz tomosha qildim. Siz hech narsani sezmasdingiz, ko‘zlaringizni ora-sira tinchingizni buzgan bu tomoshabinga qaratsangiz ham, tanimasdingiz. Bu parishonligingizda g‘alati bir joziba bor edi... Aytganimdek, qiziqardim ham... Nihoyat yoningizga borib gaplashishga qaror qildim. Boshqa rassom do‘stlar ham sizga qiziqishardi... Ular ham qistashdi... Lekin qani endi shunday qilmaganimda... Sizni butunlay yo‘qotdik... Boshqa ko‘rgazmaga kelmadingiz!»

«Ustimdan kulishadi, deb o‘ylagandim!» dedim. Ammo darhol pushaymon bo‘ldim. Bu gapimdan ranjishi mumkin edi. Holbuki u:

«Ha, haqingiz bor!» deb javob berdi.

Keyin go‘yo nimanidir qidirayotgandek ko‘zlarini yuzimda kezdirib:

«Berlinda yolg‘izsiz, to‘g‘rimi?» dedi.

«Qanday ma’noda?»

«Ya’ni... Yolg‘iz-da... Hech kimsiz... Ruhan yolg‘iz... Qanday aytsam... Shunday bir holingiz borki...»

«Tushunaman, tushunaman... Butunlay yolg‘izman... Lekin Berlinda emas... Butun dunyoda yolg‘izman... Kichikligimdan beri...»

«Men ham yolg‘izman...» dedi u. Bu safar mening qo‘llarimni o‘z kaftlari ichiga olib: «Bo‘g‘ilgudek yolg‘izman!» deb davom etdi, «kasal it kabi yolg‘iz...»

Barmoqlarimni yaxshigina siqib, biroz yuqoriga ko‘tardi va keyin stol ustiga urdi:

«Siz bilan do‘st bo‘lishimiz mumkin!» dedi. «Siz meni endigina tanimoqdasiz, ammo men sizni o‘n besh-yigirma kun kuzatdim... Hammaga o‘xshamaydigan bir holingiz bor... Ha, siz bilan juda yaxshi do‘st bo‘la olamiz...»

G‘alati-g‘alati yuziga qaradim. Nima demoqchi edi? Bir ayol bir erkakka bu tarzda nimani taklif qila olardi? Hech narsa bilmasdim. Hech tajribam yo‘q edi va odamlarni umuman tanimasdim.

U buni sezgandi. Yuzida haddan oshib ketishdan, noto‘g‘ri tushunilishdan qo‘rqqan odamning xavotiri bilan:

«Tag‘in siz ham boshqa erkaklar kabi o‘ylab yurmang...» dedi. «So‘zlarimga boshqa ma’nolar berishga urinmang... Men doim mana shunday ochiq-oydin gapiraman... Bir erkak kabi... Aslida ko‘p tomonlarim erkaklarga o‘xshaydi... Balki shuning uchun yolg‘izdirman...»

Meni boshdan-oyoq uzoq chamaladi. Birdan:

«Sizda ham biroz ayollik bor...» dedi. «Endi payqayapman... Balki shuning uchun birinchi ko‘rgan lahzamdanoq sizda menga yoqqan bir narsa topdim, deb qaror qilgandirman... Sizda yosh qizlarga xos bir hol bor...»

Onam va otamdan ko‘p eshitgan bu gapni shunday ilk bor gaplashayotgan bir insondan eshitish meni hayron qoldirdi va xafa qildi... U so‘zini davom ettirib:

«Kecha kechqurungi holingizni unutmayman!» dedi. «Tun bo‘yi esimga kelgan sari kuldim... Nomusini himoya qilmoqchi bo‘lgan beg‘ubor yosh qiz kabi tipirchilardingiz. Holbuki Frau van Tidemanndan qutulish unchalik oson emas.»

Hayratdan ko‘zlarimni katta ochib:

«Taniysizmi?» dedim.

«Qanday tanimay, qarindoshim! Tog‘amning qizi... Lekin hozir arazlashganmiz... Men emas... Onam ko‘rishishni istamaydi; mana shu qiliqlari tufayli... Eri advokat edi. Jahon urushida halok bo‘ldi... Endi, onamning iborasi bilan aytganda, «nomunosib» hayot kechiryapti... Lekin bizga nima?... Kecha kechqurun nima bo‘ldi? Qutula oldingizmi? Qayerdan tanishsiz?»

«Bir pansionda turamiz. Kecha kechqurun bir tasodif sharofati bilan yoqamni qutqardim. Bizning pansionda tog‘avachchangizga yaqindan qiziqadigan bir Herr Dyopke bor, o‘sha bilan to‘qnash keldik.»

«Hech bo‘lmasa turmush qurishsa edi.»

Bu jumla bilan mavzuni yopmoqchi ekanini tushundim. Bir muddat jim qoldik. Ikkimiz ham sezdirmay bir-birimizni o‘rganmoqchi bo‘lardik va shu payt ko‘zlarimiz to‘qnashib qolsa, «Ko‘rganlarimdan mamnunman» demoqchi bo‘lgan ma’qullovchi bir tabassum bilan bir-birimizga qarashda davom etardik.

Sukunatni birinchi bo‘lib men buzdim:

«Demak, onangiz bor ekan?»

«Siz kabi!»

Ma’nosiz bir narsa so‘ragandek siqildim. U buni sezib, gapni boshqa yoqqa burdi:

«Sizni bu yerda ilk bor ko‘ryapman!»

«Ha. Bunday joylarga hech kelmagandim... Faqat bugun kechqurun...»

«Bugun kechqurun?»

Butun jur’atimni yig‘ib:

«Sizning ortingizdan keldim!» dedim.

Biroz hayron qoldi:

«Eshikkacha ortimdan kelgan sizmidingiz?»

«Ha. Demak, sezdingiz!»

«Albatta... Ayol kishi bunday narsalarni sezmay qoladimi?»

«Lekin orqangizga qaramadingiz!»

«Hech qachon o‘girilib qaramayman...»

Bir muddat jim qoldi. Nimanidir o‘yladi, keyin sho‘x bir kulgi bilan:

«Bu ham mening bir xil ermagim!» dedi. «Ko‘chada birov ortimdan kelayotganini his qildimmi, butun qiziqishimni yengib, boshimni burmaslikda qaysarlik qilaman va shu payt boshimdan ko‘p ehtimollarni o‘tkazaman: ortimdagi yosh bo‘lishi mumkin, keksa va cho‘kkan bir ayolboz bo‘lishi mumkin, boy bir shahzoda, kambag‘al bir talaba, hatto mast bir daydi ham bo‘lishi mumkin. Qadamlarining chiqargan tovushidan kim ekanini aniqlashga urinaman va shu tarzda qanday kelganimni bilmay qolaman, yo‘l tugab qoladi... Demak, bugun kechqurun siz edingiz-a?.. Holbuki men ikkilanuvchi qadamlaringizdan keksa va uylangan odam deb o‘ylagandim.»

Birdan ko‘zlarimning ichiga qarab:

«Yo‘limni poyladingizmi!» dedi.

«Ha.»

«Bugun kechqurun ham o‘sha joydan o‘tishimni qanday taxmin qildingiz? Bu yerda ishlashimni bilarmidingiz?»

«Yo‘q, lekin qaydam... Balki, dedim... Hatto, balki demagandirman ham, o‘zim sezmagan holda aynan o‘sha soatda o‘zimni u yerda topdim... Keyin siz o‘tayotganingizda, meni ko‘rib qolasiz, deb qo‘rqqanimdan bir eshik oralig‘iga yashirindim.»

«Qani, ketdik... Yo‘lda gaplashamiz...»

Mening sarosimamni ko‘rib so‘radi:

«Meni uyimgacha kuzatib qo‘yishni istamaysizmi?»

Darhol o‘rnimdan sapchib turdim. Bu harakatim uni kuldirdi:

«Shoshmang, do‘stim», dedi. «Hali borib kiyimimni almashtiraman. Siz besh daqiqadan keyin eshik oldida meni kuting!»

Tezda o‘rnidan turdi. O‘ng qo‘li bilan etagini yig‘ib, tez qadamlar bilan orkestr ortida g‘oyib bo‘ldi. Ketayotib yana yuzimga qaragan, o‘sha ajoyib ko‘zlarini qirq yillik do‘stdek qisib, meni salomlagandi.

Ofitsiantni chaqirib, hisobni to‘ladim. Birdan ochilib ketgan, jur’atlanib qolgandim. Uzun varaqli daftarga bir necha raqam yozgan odamning yuziga «Baxtimni sezmayapsanmi, ahmoq!» degandek tik-tik qarar, hali zalni tark etmagan mijozlarni, hatto orkestrni kulib salomlash uchun kuchli istak sezardim. Ichimda birdan barcha odamlar bilan quchoqlashib ketish, uzoq yillar bir-biridan ayri qolgandan keyin nihoyat diydor ko‘rishgan do‘stlar kabi jo‘shqin muhabbat bilan hammani o‘pish istagi bor edi.

O‘rnimdan turdim. Keng, erkin, o‘ziga ishongan qadamlar bilan yurdim va bir necha zinani bir hatlashda sakrab, kiyimxonaga bordim. Bunday saxiyliklar hech odatim bo‘lmasa ham, paltomni bergan ayolga bir mark qoldirdim. Eshik oldida chuqur nafas olib, atrofga qaradim. Tepamdagi «Atlantik» yozuvi o‘chgan, dengiz to‘lqinlari ko‘rinmay qolgandi. Osmon ochiq edi va g‘arbda, ufqqa yaqinlashib qolgan ingichka bir hilol bor edi.

Orqamda sekin bir ovoz:

«Ko‘p kutdingizmi?» dedi.

«Yo‘q... Hozirgina chiqdim!» deb javob berdim va o‘girildim.

U qarshimda turar, qaror qilolmay o‘ylanayotgan odamlar kabi ko‘zlarini pirpiratardi. Nihoyat lablarini sekin qimirlatib:

«Siz chindan ham yaxshi odamga o‘xshaysiz!» dedi.

Butun jur’atim, erkinligim u kelar-kelmas uchib ketgandi. Ichimdan unga minnatdorchilik bildirish, qo‘llariga yopishib o‘pish istagi o‘tsa ham, faqat arang eshitiladigan ovozda:

«Bilmadim!» deya oldim.

Ayol juda bemalol qiyofada qo‘limdan ushladi, boshqa qo‘li bilan iyagimdan tutdi, kichkina bolani erkalagandek yumshoq ovozda:

«Oho, siz chindan ham yosh qizdek uyatchansiz!» dedi.

Yuzim yonib, oldimga qaradim. Bir ayolning menga bunchalik beparvo muomala qilishidan yaxshigina siqilardim. Xayriyatki, u ham haddan oshmadi. Avval iyagimni qo‘yib yubordi, keyin qo‘limni ushlab turgan qo‘li sekin yoniga tushdi. Ko‘zlarimni ko‘targanimda hayratda qoldim. Qarshimdagining yuzida ham dahshatli bir sarosima, hatto uyat bor edi. Bo‘ynidan yuzlariga tomon qizillik yoyilmoqda edi. Ko‘zlari yarim yumuq edi va menga qarashdan tortinardi. Xayolimdan darhol bir savol o‘tdi: «Nega bunday qilyapti? O‘zi bunday ayol emasligi aniq... Lekin nega bunday qilyapti?»

O‘ylarimni taxmin qilgandek:

«Men shunaqaman-da!» dedi. «Men g‘alati ayolman... Men bilan tanish-bilish bo‘lishni istasangiz, ko‘p narsalarga chidashga majbur bo‘lasiz... Juda ma’nosiz injiqliklarim, bir-biriga to‘g‘ri kelmaydigan soatlarim bor... Xullas, do‘st bo‘lgan kishilarim uchun juda bezovta qiluvchi va tushunib bo‘lmaydigan maxluqman...»

Keyin o‘zini bunchalik yomonlaganidan jahli chiqqandek, keskin, go‘yo qo‘pol ovozda qo‘shib qo‘ydi:

«Lekin ko‘nglingiz tilasa... Hech kimga muhtoj emasman... Hech kimdan minnatdor bo‘lish, hech kimning do‘stligini, lutfini so‘rash niyatim yo‘q... Istasangiz...»

Men hamon o‘sha sekin va qo‘rqoq ovozim bilan: «Sizni tushunishga harakat qilaman...» dedim. Bir necha qadam yurdik. Sekin qo‘ltig‘imga kirdi va juda oddiy narsalardan gapirayotgandek rangsiz bir ovozda gapira boshladi:

«Demak, meni tushunishga harakat qilasiz? Yomon fikr emas... Ammo menga shunday tuyuladiki, bekorga mehnat!.. Faqat ba’zan yaxshi do‘st bo‘la olaman, deb o‘ylayman... Vaqt ko‘rsatadi... Mayda-chuyda janjallar qilsam, ahamiyati yo‘q. Parvo qilmaysiz.»

Yo‘lning o‘rtasida to‘xtadi, o‘ng qo‘lining ko‘rsatkich barmog‘ini bolaga odobli turishni tayinlagandek ko‘tarib silkitdi:

«Shuni yodda tutingki, mendan biror narsa so‘ragan kuningiz hamma narsa tugagan bo‘ladi. Hech narsa, tushunyapsizmi, hech narsa so‘ramaysiz...» Keyin noma’lum bir dushmani bilan urishayotgandek jahldor ovozda davom etdi: «Dunyoda sizdan, ya’ni barcha erkaklardan nega bunchalik nafratlanaman, bilasizmi? Faqat mana shunday, go‘yo eng tabiiy haqlaridek, kishidan ko‘p narsalarni so‘raganlari uchun... Meni noto‘g‘ri tushunmang, bu talablar albatta so‘z holiga kelishi shart emas... Erkaklarning shunday bir qarashlari, shunday bir kulishlari, qo‘llarini ko‘tarishlari, xullas, ayollarga shunday muomala qilishlari borki... O‘zlariga qanchalik ortiqcha va qanchalik ahmoqona ishonishlarini sezmaslik uchun ko‘r bo‘lish kerak. Qandaydir tarzda talablari rad etilganda tushadigan sarosimalarini ko‘rish, surbet g‘ururlarini tushunish uchun kifoya. O‘zlarini hamisha ovchi, bizni esa bechora o‘lja deb o‘ylashdan aslo voz kecha olmaydilar. Bizning vazifamiz faqat bo‘ysunish, itoat qilish, so‘ralgan narsalarni berish... Biz so‘ray olmaymiz, o‘zimizdan biror narsa bera olmaymiz... Men bu ahmoqona va surbet erkak g‘ururidan jirkanaman. Tushunyapsizmi? Siz bilan shuning uchun do‘st bo‘la olamiz, deb o‘ylayman. Chunki holingizda o‘sha ma’nosiz o‘ziga ishonch yo‘q... Ammo bilmadim... Qancha qo‘zilarning og‘zidan yovvoyi bo‘ri tishlari irshayib turganini ko‘rganman...»

So‘zlarining o‘rtasiga kelib yana yura boshlagandik. Shoshib va qattiq qadamlar tashlardi. Ko‘zlarini goh yerga, goh osmonga tikib va qo‘llari bilan ishoralar qilib gapirardi. Jumlalar orasida so‘zini tugatgandek tuyg‘u beradigan darajada uzun tanaffuslar qoldirar va shu payt ko‘zlarini yana yarim yumib, yo‘lida davom etardi.

Ancha yurdik. Yana uzoq sukutga cho‘mgandi. Men ham qo‘rqa-pisa yonida borar va jim edim. Tirgarten atrofidagi ko‘chalardan birida, uch qavatli tosh bino oldida to‘xtadi.

«Men shu yerda turaman... Onam bilan birga...» dedi. «Gapimizni ertaga davom ettiramiz... Lekin u yerga kelmang... Sizga o‘sha holimda ko‘rinishdan mamnun bo‘lmayman, deb o‘ylayman... Buni o‘z foydangizga bir nuqta sifatida qayd etib qo‘yishingiz mumkin... Ertaga kunduzi uchrashaylik... Birga sayr qilamiz. Mening Berlinda o‘zimga xos sayr joylarim bor. Ko‘ramiz, sizga yoqarmikan... Qani, hozircha xayrli tun... Bir daqiqa: hali ham ismingizni bilmayman?..»

«Raif!»

«Raifmi?.. Shungina-mi?»

«Xatibzoda Raif!»

«Voy, iloji yo‘q... Na esimda saqlay olaman, na ayta olaman! Shunchaki Raif desam bo‘lmaydimi?»

«Bundan ham mamnunroq bo‘laman!»

«Siz ham menga shunchaki Maria deyishingiz mumkin... Aytdim-ku, minnat ostida qolishni istamayman!»

Yana kuldi; haligacha bir necha marta ifoda o‘zgartirgan chehrasi yana o‘sha shirin, o‘sha do‘stona holga kirdi. Qo‘lini uzatib, qo‘limni kaftida siqdi. Menga negadir uzr so‘rayotgandek tuyg‘u beradigan yumshoq ovozda ikkinchi marta xayrli tun tiladi, sumkasidan kalitini chiqarib, orqasini o‘girdi. Sekin-sekin uzoqlashdim. Besh-o‘n qadam bormasdimki, ortimdan uning ovozini eshitdim.$kitap$, 1103) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 7, $kitap$8-bob$kitap$, $kitap$«Raif!»

Turgan joyimda orqaga o‘girilib kutdim.

«Keling! Keling!» dedi. Ovozida qah-qahalarini zo‘rg‘a tiyib turgandek bir ohang bor edi. Juda nazokatli qiyofaga kirib:

«Sizga faqat ismingiz bilan murojaat qilish imkoniyatini bunchalik tez qo‘lga kiritganimdan baxtiyorman!» derdi. Eshik oldidagi zinaning yuqori pog‘onalariga chiqib olgani uchun boshimni ko‘tarib yuziga qaradim. G‘ira-shira qorong‘ilikda qolgani uchun hech narsani ko‘ra olmadim. So‘zini davom ettirishini kutardim. Darhaqiqat, hamon o‘sha kulgiga o‘xshash ovozda, ammo juda jiddiy bo‘lishga urinib:

«Demak, ketyapsizmi?» dedi.

Yuragim hapqirib, bir qadam oldinga tashladim. Meni mamnun qilgan-qilmaganini o‘sha lahzada aniqlay olmagan bir ehtimol va xayolimga keltirishdan qo‘rqqan bir umid bilan:

«Ketmayinmi?» dedim.

U ham ikki pog‘ona pastga tushdi. Endi ko‘cha fonari tushib turgan yuzi juda yaxshi ko‘rinardi. Qora ko‘zlarini ayyorona qiziqish bilan yuzimda kezdirib so‘radi:

«Sizni nega orqaga chaqirganimni hali ham tushunmadingizmi?»

Tushundim, tushundim... Mana kelyapman, deb quchog‘iga tashlanmoqchi edim. Ammo ichimda bu tuyg‘udan ancha kuchliroq bir yiqilish, bir sarosima, hatto ko‘ngil aynishi his qildim. Qip-qizarib oldimga qaradim. Yo‘q, yo‘q! Men buni istamasdim!..

Ayolning qo‘li yuzlarimni siladi:

«Sizga nima bo‘lyapti? Hademay yig‘lab yuborasiz!.. Siz chindan ham opaga emas, onaga muhtojsiz... Ayting-chi, hozir mendan ajralib ketayotgan edingiz, to‘g‘rimi?»

«Ha!»

«Boshqa meni «Atlantik»da izlamas edingiz... Shunday kelishgandik!»

«Ha! Ertaga kunduzi uchrashamiz!»

«Qayerda?»

Ahmoqona yuziga qaradim. Bu hech xayolimga kelmagandi. Yolvorgandek so‘radim:

«Meni shuning uchun chaqirdingizmi?»

«Albatta... Siz chindan ham boshqa erkaklarga o‘xshamaysiz... Ularning birinchi ishi avvalo shu tomonlarni mustahkamlab olishdir. Siz esa boshingizni olib ketyapsiz... Izlagan odamingiz har doim bugungi kechadagidek, siz istagan joyda yo‘lingizga chiqavermaydi-ku...»

Ruhimdan ezuvchi bir shubha ko‘tarilganini his qildim. U bilan oddiy bir ishqibozlik sarguzashtini boshdan kechirishdan qo‘rqardim. Buni qila olmasdim. Mo‘yna paltoli Madonnani shu holda ko‘rgandan ko‘ra, u tomonidan ahmoq, g‘o‘r o‘rnida ko‘rilishni afzal bilardim. Ammo bu ehtimol ham alamli edi. Ajralgandan keyin ortimdan kulishini, soddaligim, jur’atsizligim ustidan masxara qilishini o‘ylash barcha odamlarga butunlay orqa o‘girishimni, hammadan umidimni uzib, butunlay o‘z ichimga yopilib olishimni taqozo qiladigan darajada og‘ir oqibatlarga olib kelishi mumkin edi.

Ammo endi ko‘nglim xotirjam edi. Bir necha daqiqa avvalgi beadab shubhalarim uchun katta uyat, qarshimdagi ayolga nisbatan esa, meni bu shubhalardan qutqargani uchun, katta minnatdorlik his qilardim. Kutilmagan bir jur’at bilan o‘zimni yig‘ib:

«Siz ajoyib ayolsiz!» dedim.

«Shoshmang... Ayniqsa, men haqimda hukm chiqarayotganda juda ehtiyotkor bo‘ling!»

Qo‘llariga yopishib, o‘pdim. Shekilli, ko‘zlarim yoshlangandi. Bir lahza uning yuzi menga yaqinlashganini, ko‘zlari o‘sha paytgacha ko‘rganlarimdan ancha iliqroq ifoda bilan go‘yo meni quchoqlaganini ko‘rdim. Yuzimdan bir necha santimetr narigacha yaqinlashgan bu baxt qarshisida yuragim to‘xtab qoladigandek bo‘ldi. Ammo u birdan va ancha keskin harakat bilan qo‘llarini tortib oldi va qaddini rostladi.

«Siz qayerda turasiz?»

«Lyutsov ko‘chasida!»

«Uzoq emas ekan!... Unday bo‘lsa, ertaga tushdan keyin kelib, meni shu yerdan olib keting!»

«Qaysi xonadonda turasiz?»

«Men sizni derazada kutaman. Yuqoriga chiqishingizga hojat yo‘q!»

Eshik ustida turgan kalitni burab, ichkari kirdi.

Bu safar tez qadamlar bilan uy yo‘lini tutdim. Vujudim menga har doimgidan yengilroq tuyulardi. Ko‘z oldimda hamon uning xayoli bor edi. Nimalarnidir g‘o‘ldirar, ammo ular nima ekanini bilmasdim. E’tibor bersam, uning ismini takrorlayotganimni va bir talay erkalovchi so‘zlar bilan hamisha unga murojaat qilayotganimni angladim. Ora-sira tiyishimga imkon bo‘lmagan uzuq-yuluq va ovozsiz qah-qahalar otardim. Pansionga kelganimda ufq yorisha boshlagandi.

Bolaligimdan beri, ehtimol, ilk bor hayotimning sababsizligi va bo‘shlig‘ini o‘ylab ichim ezilmay, «Mana bugun ham o‘tdi... Va barcha kunlarim hamisha shunday o‘tadi, keyin go‘yo nima bo‘ladi!» demay uyquga ketdim.

Ertasi kuni fabrikaga bormadim. Soat ikki yarimga yaqin Tirgartendan o‘tib, Maria Puder yashaydigan uyga yaqinlashdim. «Erta emasmikan?» deb o‘zimdan so‘rardim. Tongga qadar uyqusiz qolganini, tungi ishining charchatuvchiligini o‘ylab, uni bezovta qilishdan tortinardim. Ichimda unga nisbatan ta’riflab bo‘lmaydigan bir shafqat bor edi. To‘shagida qanday cho‘zilib yotganini, qanday sekin-sekin nafas olayotganini, sochlari yostiqqa qanday yoyilganini tasavvur qilar va hayotda bu manzarani ko‘rishdan kattaroq baxt bo‘lishi mumkin emas, deb o‘ylardim.

O‘sha paytgacha barcha odamlardan ayagan e’tiborim, hech kimga nisbatan to‘la ma’noda his qilmagan muhabbatim go‘yo to‘planib, ulkan bir uyum holida endi shu ayolga qarshi yuzaga chiqqandi.

Hali u haqda hech narsa bilmasligimni, barcha hukmlarim tasavvur va xayollarimga asoslanganini bilardim. Shunday bo‘lsa-da, aslo aldanmaganim haqida sarsilmas bir ishonchim bor edi.

Butun hayotim davomida doim uni izlagan, uni kutgandim. Butun diqqatini, butun borlig‘ini bir nuqtaga to‘plab, har tomonda shu insonni izlagan, har uchraganini shu nuqtai nazardan tekshiraverib go‘yo kasalvand bir malaka va sezgirlik kasb etgan hislarimning adashishiga imkon bormidi? Bu hislar shu paytgacha aslo xato qilmagandi. Bir odam haqida birinchi hukmni ular chiqarar, keyin aqlim, tajribalarim buni, ko‘pincha noto‘g‘ri tarzda, o‘zgartirardi. Ammo har safar haqli chiqqan yana shu ilk his bo‘lardi. Ijobiy hukm chiqargan bir odamim vaqt o‘tishi bilan menga yomon ko‘ringan yoki buning aksi bo‘lgan paytlar bo‘lardi. O‘shanda o‘zimga o‘zim: «Demak, ilk taassurotim meni aldagan ekan!» derdim, lekin bir muddatdan keyin — bu muddat qisqa yoki juda uzoq bo‘lishi mumkin edi — birinchi hukmimning to‘g‘riligini, uning ustida mantiq, tashqi ta’sirlar yoki aldamchi voqealar qilgan o‘zgarishlarning yolg‘on va o‘tkinchi ekanini tan olishga majbur bo‘lardim.

Endi Maria Puder yashash uchun unga so‘zsiz va shartsiz muhtoj bo‘lgan bir inson edi. Bu tuyg‘u dastlabki lahzalarda menga ham g‘alati tuyulardi. Shu yoshimgacha mavjudligidan ham xabarim bo‘lmagan bir insonning borligi birdaniga men uchun qanday ehtiyojga aylanishi mumkin edi? Ammo hamisha shunday emasmi? Ko‘p narsalarga ehtiyojimizni faqat ularni ko‘rib, tanigandan keyin kashf etmaymizmi?... Men ham o‘sha paytgacha bo‘lgan hayotimning bo‘shlig‘ini, maqsadsizligini faqat shunday bir insondan mahrum bo‘lganimda ko‘ra boshlagandim. Odamlardan qochishim, ichimdan o‘tayotganlarning eng kichik bir parchasini ham atrofimga sezdirishdan tortinishim menga sababsiz va ma’nosiz ko‘rinardi. Vaqti-vaqti bilan meni qamrab oladigan g‘amlar, hayotdan bezorlik ruhiy kasallik belgisi bo‘lishidan qo‘rqardim. Bir kitobni o‘qiyotganda o‘tgan ikki soat umrimning ko‘p yillaridan ko‘ra to‘laroq, muhimroq ekanini payqaganimda, inson hayotining qo‘rqinchli hechligini o‘ylar va umidsizlik ichida qolardim.

Holbuki endi hamma narsa o‘zgargandi. Bu ayolning rasmini ko‘rgan lahzamdan beri o‘tgan bir necha hafta ichida umrimning barcha yillaridan ko‘ra ko‘proq yashaganimni his qilardim. Har bir kunim, har bir soatim, uxlagan paytlarimda ham liq to‘la edi. Menga faqat charchoq beradigan a’zolarimning emas, ruhimning ham yashay boshlaganini, ichimda o‘zim bexabar kutib turgan, usti yopiq chuqur tomonlar ham birdan yuzaga chiqib, menga g‘oyat jozibali, qimmatli manzaralar ko‘rsatayotganini ko‘rardim. Maria Puder menga ruhim borligini o‘rgatgandi va men ham uning, shu paytgacha uchratgan odamlar orasida ilk bor, ruhi borligini aniqlayotgandim. Shubhasiz, barcha odamlarning ruhi bor edi, ammo ko‘plari buni sezmasdi va yana sezmay turib, qayerdan kelgan bo‘lsalar, o‘sha yerga ketishardi. Bu ruh faqat o‘ziga o‘xshashini topgandagina va bizga, bizning aqlimiz, hisob-kitoblarimizga maslahat solishni ham lozim ko‘rmay, yuzaga chiqardi... Biz faqat o‘shandagina chindan yashashni — ruhimiz bilan yashashni boshlardik. O‘shanda barcha ikkilanishlar, uyatlar bir chetga qo‘yilar, ruhlar bir-biri bilan quchoqlashish uchun hamma narsani oyoq osti qilib, bir-biriga yugurardi. Barcha tortinchoqliklarim yo‘q bo‘lgandi. Bu ayolning qarshisida hamma narsamni o‘rtaga to‘kish, barcha yaxshi va yomon, kuchli va zaif tomonlarim bilan, eng kichik bir nuqtani ham yashirmay, yalang‘och ruhimni uning oldiga yoyish uchun sabrsizlanardim. Unga aytadigan qanchalar ko‘p narsalarim bor edi... Bular butun umrim davomida gapirsam ham tugamaydi, deb o‘ylardim. Chunki butun umrim davomida jim qolgan, xayolimdan o‘tgan har narsa uchun: «Qo‘ysang-chi, aytib nima bo‘ladi?» degandim. Ilgari har bir odam haqida hech qanday asosga tayanmay, faqat qarshi turib bo‘lmaydigan ilk bir his, bir oldindan hukmning ta’siri bilan qanday qilib: «Bu meni tushunmaydi!» degan bo‘lsam, bu safar bu ayol haqida, yana hech qanday asosga tayanmay, ammo o‘sha adashmas ilk hisga bo‘ysunib: «Mana bu meni tushunadi!» derdim...

Sekin-sekin yurarkan, Tirgartenning janubiy chetidan o‘tadigan bir kanalgacha kelgandim. Bu yerdagi ko‘prik ustidan Maria Puderning uyi ko‘rinardi. Soat hali uch edi. Uyning oynalari yaltiragani uchun derazalar ortida kimdir bor-yo‘qligi ko‘rinmasdi. Ko‘prikning chetiga suyanib, qimirlamay turgan suvlarga qaradim. Endi boshlangan mayda yomg‘ir suvning yuzini tikkayib turgan tuklardek qilardi. Ancha narida katta motorli bir barja sohildagi aravalarga meva va sabzavot tushirayotgan edi. Chetlardagi daraxtlardan siyrak-siyrak tushadigan barglar havoda aylanib, pastga sirg‘alib tushardi. Bu qorong‘i va siqiq manzara qanchalik go‘zal edi! Ichimga tortayotgan bu nam havo qanchalik toza edi! Yashash, tabiatning eng kichik qimirlashlarini sezib, hayotning sarsilmas mantiq bilan oqib o‘tishini tomosha qilib yashash; hammadan ko‘proq, kuchliroq yashayotganini, bir lahzaga bir umrcha ko‘p hayot to‘ldirganini bilib yashash... Va ayniqsa, bularning hammasini so‘zlab beradigan bir inson mavjudligini o‘ylab, uni kutib yashash...

Dunyoda bundan ham yengillik beradigan narsa bo‘lishi mumkinmidi? Endi u bilan birga mana shu nam yo‘llarda yuramiz, xilvat va g‘ira-shira bir joyda o‘tirib, ko‘zma-ko‘z bo‘lamiz. Unga ko‘p narsalarni, shu paytgacha hech kimga, hatto o‘zimga ham aytmagan narsalarni so‘zlab beraman. Bularning ko‘pi boshimda bir lahzada tug‘ilar va meni hayratga soladigan tezlik bilan o‘rinlarini yangilariga bo‘shatib berardi. Uning qo‘llarini yana kaftlarim ichiga olaman, uchlari biroz qizil bo‘lgan sovqotgan barmoqlarini ishqalab isitaman. Bir so‘z bilan aytganda, unga yaqin bo‘laman.

Soat uch yarimga yaqinlashayotgandi. «Uyg‘ondimikan?» dedim. Uyning oldiga borib, o‘sha yerda aylanib yurish to‘g‘ri bo‘larmidi? Derazadan qarab turishini aytgandi. Bu yerda kutishimni taxmin qila olarmidi? Chindan ham kelarmikan? Bu shubhani darhol boshimdan quvdim. Bunday o‘ylash unga nisbatan ishonchsizlik, nohaqlik, o‘zim qurgan binoga tepki urish ekanini his qilardim. Ammo bir marta xayolimga kelgan bunday ehtimollar katta tezlik bilan bir-birini quvlay boshlardi. Kasal bo‘lib qolgan bo‘lishi mumkin edi. Shoshilinch bir ishi chiqib, biror joyga ketgan bo‘lishi mumkin edi. Shunday bo‘lishi kerak edi. Shunchalik katta baxtning bunchalik osonlikcha kela qolishi tabiiy emasdi. O‘tgan har bir daqiqa bilan xavotirim battar oshar, yuragim tezroq urardi. Kecha kechqurun boshimdan o‘tganlar inson hayotida bir martagina bo‘ladigan g‘ayrioddiy holatlardan biri edi. Uning takrorlanishini kutish to‘g‘ri bo‘lmasdi. Boshim darhol qandaydir tasallilar topishga ham kirishgandi. Hayotimning birdaniga mana shunday yangi va oldi qorong‘i yo‘lga kirishi men uchun, ehtimol, xayrli bo‘lmasdi. Eski osoyishtaligimga qaytish, karaxt kunlar zanjiriga yopishib qolish qulayroq emasmidi?..

Boshimni burganimda, uning menga tomon kelayotganini ko‘rdim. Egnida yupqa yomg‘irpo‘sh, boshida to‘q ko‘k beret, oyoqlarida past poshnali tufli bor edi. Yuzi kulib turardi. Yonimga kelgach, qo‘lini uzatib:

«Meni shu yerda kutdingizmi? Qachondan beri?» dedi.

«Bir soatdan beri!»

Ovozim hayajondan titrardi. U buni shikoyat deb o‘ylab, yarim hazil bir gina bilan:

«O‘zingizning aybingiz, janob», dedi. «Men sizni bir yarim soatdan beri kutyapman. Uyning oldiga kelmay, shu shoirona manzarani afzal ko‘rganingizni biroz avval tasodifan payqab qoldim!»

Demak, meni kutgan ekan. Demak, men u uchun ahamiyatli bir inson ekanman. Erkalangan kichkina mushukchadek ko‘zlarining ichiga qaradim:

«Rahmat!»

«Nima uchun rahmat aytyapsiz?»

Javobimni kutmay qo‘ltig‘imga kirdi:

«Qani, ketdik!»

Unga bo‘ysunib yura boshladim. Qisqa, ammo tez qadamlar tashlardi. «Qayoqqa boramiz?» deb so‘rashdan qo‘rqardim. Ikkimiz ham gapirmasdik. Men bu sukutdan g‘oyat mamnun bo‘lsam ham, albatta biror narsa deyish kerak, deb o‘ylab, o‘zimni yeb qo‘yayotgandim. Biroz avval xayolimdan ketma-ket o‘tgan va har biri muhim va qiziqarli bo‘lishda boshqasidan o‘zib ketadigan o‘sha go‘zal fikrlardan bittasi ham qolmagandi. O‘zimni zo‘rlagan sari boshim butunlay bo‘shab, yanada bechoraroq holga kelganini va miyam lo‘qillab urayotgan bir parcha etdan boshqa narsa emasligini his qilardim. Yon ko‘z bilan qaraganimda, mendagi bu xavotir va hayajondan unda nishon yo‘qligini ko‘rdim. Qora ko‘zlari yerga qaratilgan, yuzida toshdek mustahkam va qimirlamas bir osoyishtalik, lablari chetida tabassumga o‘xshash o‘sha arang sezilar-sezilmas burilish bilan yo‘lida davom etardi. Chap qo‘lini mening qo‘lim ustiga shunchaki tashlab qo‘ygandi. Biroz ko‘tarilib turgan ko‘rsatkich barmog‘i oldindagi bir nuqtani ko‘rsatayotgandek ma’noli edi.

Yana yuziga qaraganimda, qalin va biroz tartibsiz qoshlarini, nimanidir o‘ylayotgandek, ko‘targanini ko‘rdim. Qovoqlarining ingichka, ko‘k tomirlari bilinib turardi. Qora va qalin kipriklari sekin titrar edi va ularning ustida juda mitti bir necha yomg‘ir tomchisi yaltirardi. Sochlari ham u yer-bu yerida ho‘llangandi.

Boshini birdan menga burib:

«Nega menga bunchalik diqqat bilan qarayapsiz?» dedi.

Bu savol ayni paytda mening boshimda ham jonlandi:

Qanday bo‘ldiki, hech tortinmay, bir ayolga, ehtimol, ilk bor bunchalik diqqat bilan qarayotganimni xayolimga keltirmay, uni uzoq-uzoq tomosha qilayotgandim? Va qanday bo‘ldiki, u bu savolni bergandan va ko‘zlarini menga qaratgandan keyin ham jur’atimni yo‘qotmay unga qarashda davom etayotgandim? Meni ham hayratga solgan bir jur’at bilan:

«Istamaysizmi?» dedim.

«Yo‘q, shuning uchun emas, shunchaki so‘radim... Balki istayotganim uchun so‘ragandirman!»

Ko‘zlari shunchalik qora va shunchalik ma’noli ediki, chiday olmadim:

«Siz asli nemismisiz?» dedim.

«Ha! Nega so‘radingiz?»

«Sochlaringiz sariq va ko‘zlaringiz moviy emas!»

«Bo‘lishi mumkin!»

Yuzida har doimgi tabassumiga o‘xshash, ammo biroz ikkilanuvchi ko‘ringan bir harakat bo‘ldi.

«Otam yahudiy edi», dedi. «Onam nemis. Lekin u ham sariq sochli emas!»

Qiziqib so‘radim:

«Demak, siz yahudiysiz?»

«Ha... Yoki siz ham yahudiylarning dushmanimisiz?»

«Nima keragi bor... Bizda bunday narsalar yo‘q. Lekin taxmin qilmagandim!»

«Ha, yahudiyman. Otam praglik edi. Men tug‘ilmasimdan oldin katolik bo‘lgan!»

«Unday bo‘lsa, din jihatidan xristiansiz!»

«Yo‘q... Ya’ni mening hech qanday din bilan aloqam yo‘q!»

Ancha yurgandik. U so‘zini davom ettirmadi. Men ham boshqa narsa so‘ramadim. Sekin-sekin shaharning chekka tomonlariga kelayotgandik. Qayoqqa ketayotganimizga qiziqa boshladim. Har holda bu havoda dalaga sayrga chiqmasdik. Yomg‘ir hamon bir xilda davom etardi. Maria bir mahal:

«Qayoqqa ketyapmiz?» deb so‘radi.

«Bilmadim!»

«Hech qiziqmayapsizmi?»

«Men sizga tobeman... Qayoqqa xohlasangiz!»

Shudring tomchilari bilan qoplangan oq guldek nam va so‘lg‘in yuzini menga burib:

«Juda yuvosh ekansiz... Sizning hech qanday fikringiz, biror istagingiz yo‘qmi?»

Darhol uning kecha kechqurungi so‘zlarini o‘rtaga qo‘ydim:

«Sizdan biror narsa so‘rashni menga man etgandingiz!»

Javob bermadi. Bir muddat kutgach, davom ettim:

«Yoki kecha kechqurun jiddiy emasmidingiz? Yoki bugun fikringizni o‘zgartirdingizmi?»

Qattiq rad etdi:

«Yo‘q! Yo‘q!.. Hamon o‘sha fikrdaman...»

Yana o‘yga cho‘mdi.

Temir panjarali katta bir bog‘ oldiga kelgandik. Qadamlarini sekinlatib:

«Bu yerga kiramizmi?» dedi.

«Bu qayer?»

«Botanika bog‘i!»

«O‘zingiz bilasiz!»

«Unday bo‘lsa, kiraylik... Men doim bu yerga kelaman. Ayniqsa, mana shunday yomg‘irli havolarda.»

Ichkarida hech kim yo‘q edi. Qumli yo‘llarda uzoq aylandik. Ikki tomonimiz kech kuzga qaramay barglarini to‘kmagan bir talay daraxtlar bilan o‘ralgan edi. Katta va qoyali hovuzlar atrofida xilma-xil va rang-barang o‘tlar, gullar, yo‘sinlar bor edi. Suvlarning yuzini yirik barglar qoplagandi. Baland issiqxonalar ichida issiq yurtlarning o‘simliklari, yo‘g‘on tanali va mayda bargli daraxtlar bor edi. Maria:

«Bu yer Berlinning eng go‘zal joyi...» dedi. «Bu faslda tashrif buyuruvchisi yo‘q deyarli darajada xilvat bo‘ladi... Keyin bu g‘alati daraxtlar menga doim sog‘inchini tortgan uzoq yurtlarni eslatadi... Ularning o‘rganib qolgan joylaridan sug‘urib olinib, bu yerga keltirilganini va mana shunday sun’iy choralar, parvarishlar bilan yashatilishga urinilayotganini ko‘rgan sari biroz hollariga achinaman ham. Bilasizmi, Berlinda yilning faqat yuz kunida havo ochiq va quyoshli, ikki yuz oltmish besh kunida esa bulut bo‘ladi. Issiqxonalarning projektorlari va sun’iy quyoshlari bu daraxtlarning yorug‘lik va issiqlikka o‘rgangan barglarini to‘ydira oladimi? Shunga qaramay yashaydilar, qurib qolmaydilar... Lekin buni yashash deb bo‘ladimi? Tirik bir mavjudotni o‘ziga mos iqlimdan ajratib, bir necha ishqibozning ko‘ngli uchun mana shu bema’ni sharoitlarga bo‘ysundirish bir xil qiynoq emasmi?»

«Lekin siz ham shu ishqibozlardan birisiz...»

«Ha, ammo bu yerga har kelganimda ichim chuqur bir g‘am bilan to‘ladi!»

«Unday bo‘lsa, nega kelasiz?»

«Bilmadim!»

Ho‘l o‘rindiqlardan biriga o‘tirdi. Men ham yoniga omonatgina o‘tirdim. Qo‘li bilan yuzidagi yomg‘ir tomchilarini artib:

«Men bu yerdagi o‘simliklarni tomosha qilarkanman, biroz o‘zimni ham o‘ylayman!» dedi. «Balki asrlar oldin mana shu daraxtlar, mana shu g‘alati gullar bilan bir joyda yashagan ajdodlarimni eslayman. Biz ham bular kabi joyimizdan sug‘urib olinib, tarqatib yuborilmaganmizmi? Lekin bular sizni qiziqtirmaydi... To‘g‘risi, meni ham unchalik qiziqtirmaydi... Faqat menga ko‘p narsalarni o‘ylash, boshimning ichida ko‘p narsalarni yashash imkonini beradi... Ko‘rasiz-ku, men dunyodan ko‘ra ko‘proq boshimning ichida yashaydigan odamman... Haqiqiy hayotim men uchun zerikarli bir tushdan boshqa narsa emas... Siz mening «Atlantik»dagi ishimni, ehtimol, juda alamli deb topgandirsiz, holbuki men uning shundaymi-yo‘qmi ekanini sezmayman ham... Hatto ba’zan ko‘nglimni ochadigan paytlari ham bo‘ladi... Aslida bu ishni onam tufayli qilaman. Unga qarashga majburman va bir yil ichida chizgan bir nechta rasmim bilan kun ko‘rishning imkoni yo‘q... Siz rassomlik bilan shug‘ullanganmisiz?»

«Bir oz!»

«Nega davom ettirmadingiz?»

«Iste’dodim yo‘qligini tushundim!»

«Iloji yo‘q... Sizning rassomlikka qanchalik iste’dodingiz borligi ko‘rgazmada rasmlarni tomosha qilayotganingizda yuzingiz olgan ifodadan bilinib turardi... «Jur’atim yo‘qligini tushundim!» deng. Erkak kishi uchun bunchalik qo‘rqoq bo‘lish unchalik yoqimli emas... O‘zingiz uchun aytyapman. Menga kelsak, menda jur’at bor... Rasm chizishni va odamlar haqidagi hukmlarimni ularga aks ettirishni istayman va, ehtimol, biroz uddalayapman ham... Ammo bu ham bo‘sh narsa... O‘zlarini mensimaganim odamlarning buni tushunishiga imkon yo‘q, tushuna oladiganlar esa aslida mensimaslikka loyiq bo‘lmaganlar. Demak, barcha san’atlar kabi rassomlik ham muxotabsiz, ya’ni asl nazarda tutganlariga murojaat qilishdan ojiz... Shunga qaramay, dunyoda jiddiy qabul qiladigan yagona ishim shu... Faqat shuning uchun rasm chizib kun ko‘rishni istamayman. Chunki unda o‘zim istaganni emas, mendan so‘ralganni qilishga majbur bo‘laman... Aslo... Aslo... Vujudimni bozorga solishni afzal ko‘raman... Chunki uning men uchun ahamiyati yo‘q!...»

Qo‘lini bezorilarcha tizzamga urdi.

«Mana, aziz do‘stim, bizning qiladiganimiz ham boshqa narsa emas aslida... Kecha kechqurun bir mast yelkamni o‘payotganda o‘sha yerda edingiz, to‘g‘rimi? O‘padi, albatta... Haqqi bor... Pul sarflayapti... Va mening yelkam ham jozibali, deyishadi... Siz ham o‘pishni istaysizmi? Pulingiz bormi?»

Tilim tutilib qolgandek qotib qoldim. Ko‘zlarimni tez-tez pirpiratar, lablarimni tishlardim. Maria buni sezib, qoshlarini chimirdi, yuzi har doimgidan ham so‘lg‘inroq, ohakdek tus olib:

«Yo‘q, Raif, buni istamayman. Aslo... Eng chiday olmaydigan narsam achinish... Menga achinayotganingizni his qilgan lahzamdayoq — xayr!.. Yuzimni ham ko‘ra olmaysiz!»

Butunlay dovdirab qolganimni, aslida mening o‘zim achinarli holda ekanimni ko‘rib, qo‘lini yelkamga tashladi:

«So‘zlarimdan ranjimang!» dedi. «Kelajakda do‘stligimizni loyqalatishi mumkin bo‘lgan narsalarni ochiq gaplashishdan tortinmasligimiz kerak. Bunday masalalarda qo‘rqoqlik zararli... Nima bo‘pti? Til topisha olmasligimizni tushunsak, xayrlashib ajralamiz... Bu shunchalik katta falokatmi? Hayotda yolg‘iz qolish asosiy narsa ekanini hali ham qabul qila olmaysizmi? Barcha yaqinlashuvlar, barcha birlashuvlar yolg‘on. Odamlar bir-biriga faqat muayyan bir chegaragacha yaqinlasha oladilar, qolganini to‘qib chiqaradilar; va bir kuni xatolarini tushunganlarida, umidsizlikdan hamma narsani tashlab qochadilar. Holbuki mumkin bo‘lganiga qanoat qilsalar, xayollaridagini haqiqat deb o‘ylashdan voz kechsalar, bunday bo‘lmaydi. Har kim tabiiy bo‘lganini qabul qiladi, o‘rtada na xayol puchga chiqishi, na umidsizlik qoladi... Bu holimiz bilan hammamiz achinishga loyiqmiz; lekin o‘zimizga o‘zimiz achinishimiz kerak. Boshqasiga shafqat qilish undan kuchliroq ekanimizni o‘ylash demakdir, holbuki na o‘zimizni shunchalik katta, na boshqalarni o‘zimizdan bechoraroq ko‘rishga haqqimiz yo‘q... Endi ketamizmi?»

Ikkimiz ham o‘rnimizdan turdik. Paltolarimizga to‘plangan yomg‘ir tomchilarini qoqdik. Ho‘l qum oyoqlarimiz ostida g‘ichirlardi.$kitap$, 1126) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 8, $kitap$9-bob$kitap$, $kitap$Ko‘chalar qorong‘ilasha boshlagan, ammo hali chiroqlar yonmagandi. Kelganimizdek tez qadamlar bilan, o‘sha yo‘llardan o‘tib qaytayotgandik. Bu safar men uning qo‘ltig‘iga kirgandim. Kichkina boladek unga suqilar, boshimni o‘sha tomonga egardim, ichimda quvonch bilan g‘am o‘rtasida g‘alati bir hol bor edi. Uning ko‘p hislari, fikrlari menikiga qanchalik o‘xshashini ko‘rgan sari, oramizdagi yaqinlikni kuchliroq his qilib quvonardim; ammo uning bir nuqtada mendan ajralib turishini, haqiqatlarni o‘zidan yashirishni, nima evaziga bo‘lsa ham o‘zini aldashni aslo istamasligini tushunganim uchun qo‘rqardim. Chunki noaniq bir his menga kim bo‘lishidan qat’i nazar, bir insonni to‘la ko‘rgandan va ko‘rganlarini o‘zidan yashirmagandan keyin unga hech qachon butunlay yaqinlashib bo‘lmasligini pichirlardi.

Holbuki men bunchalik haqiqatparast bo‘lishni istamasdim. Hech bir haqiqatning meni undan uzoqlashtirishiga chiday olmasligimni tushunardim. Ruhlarimiz uchun eng zarur, eng qimmatli narsalarni bir-birimizda topgandan keyin boshqa tafsilotlarni ko‘rmaslikka olish, to‘g‘rirog‘i, katta bir haqiqat uchun kichik haqiqatlarni qurbon qilish insoniyroq va insofliroq bo‘lmasmidi?

Har masalada to‘g‘ri va sog‘lom hukm chiqaradigan bu ayolning hayotdagi achchiq tajribalariga, muhitning buzuvchi ta’sirlariga bo‘ysunib shunday o‘ylayotgani aniq edi. Istamagan, yoqtirmagan odamlari orasida yashashga, ularga zo‘rlab kulishga majbur bo‘lgani uchun shunday chuqur bir g‘azabga berilar, hammadan shubhalanardi. Men esa butun umrim davomida odamlardan uzoq qolgan va ular tomonidan unchalik bezovta qilinmaganim uchun hech kimdan jahlim chiqmasdi. Meni kemirgan narsa faqat katta bir yolg‘izlik tuyg‘usi edi va yana shu yolg‘izlikning ta’sirida menga yaqin ekanini tushungan bir insonga nisbatan ko‘p nuqtalarda o‘zimni aldashga tayyor edim.

Shaharning o‘rtalariga kelgandik. Ko‘chalar yorug‘ va gavjum edi. Maria Puder o‘ychan va, shekilli, biroz mahzun edi. Qo‘rqa-pisa:

«Biror narsadan ichingiz siqildimi?» dedim.

«Yo‘q!» deb javob berdi. «Ichimni siqadigan hech narsa bo‘lmadi. Hatto bugungi sayrimizdan mamnunman... Har holda mamnunman...»

Bularni aytarkan, boshqa narsalarni o‘ylayotgani bilinib turardi. Ora-sira yuzimga tushadigan ko‘zlarida parishon bir hol va jilmayishida meni hurkitadigan bir begonalik bor edi. Bir mahal ko‘chaning o‘rtasida to‘xtadi.

«Uyga borgim kelmayapti!» dedi. «Qani, kechki ovqatni biror joyda birga yeylik. Ishim boshlanguncha gaplashamiz!»

Hech kutmagan bu taklifni keraksiz bir hayajon bilan qarshi oldim. Ammo bu holim uni battar begonalashtirayotganini ko‘rib, tezda o‘zimni yig‘ib oldim va oldimga qaradim. Shaharning g‘arb tomonlaridagi kattagina bir restoranga kirdik. Ichkari unchalik gavjum emasdi. Bir burchakda milliy kiyimlaridagi bavariyalik ayollar orkestri shovqinli kuylar chalardi. Chetdagi bir stolga o‘tirib, ovqat va sharob buyurdik.

Qarshimdagining jimligi menga ham yuqqandi. Ichimda sababsiz bir siqilish va ezilish bor edi. Ayol buni sezib, o‘ylaridan qutulishga va biroz ochilishga, jilmayishga urindi. Qo‘lini stol ustida turgan qo‘limga urdi:

«Nega qovog‘ingizni solib oldingiz? Yosh ayol bilan ilk bor ovqatlanayotgan yigitlar quvnoqroq va gapdonroq bo‘ladi!» deb hazillashdi. Ammo aytganlariga o‘zi ham ishonmayotgani ko‘rinib turardi. Darhaqiqat, tezda avvalgi holiga qaytdi. Biror narsa qilgan bo‘lish uchun ko‘zlarini atrofdagi stollarda kezdirdi. Oldidagi sharobdan bir necha qultum ichdi va birdan menga o‘girilib, ko‘zlarimning ichiga qarab:

«Nima qilay? Nima qilay? Boshqacha bo‘lolmayapman-da!» dedi.

Nima demoqchi edi? Buni faqat qorong‘i tarzda sezardim. Uning qila olmayapman degan narsasi bilan meni haligacha qiynayotgan narsa bir ekanini his qilardim, ammo uning mohiyatini aniq belgilay olmasdim.

Ko‘zlari har qaragan joyida ilinib qolmoqchi bo‘lar va u go‘yo ularni u yerdan zo‘rg‘a ajratib olardi. Sadafdek xira oq yuzidan ora-sira arang sezilar-sezilmas titroqlar o‘tardi. Yana gap boshladi. Ovozida birdan paydo bo‘lgan bir titroq, zo‘rg‘a tiyib turilgan bir hayajon bor edi:

«Mendan tag‘in xafa bo‘lmang...» derdi u. «Bo‘sh umidlarga berilmasligingiz uchun siz bilan ochiq-oydin gaplashish yaxshiroq bo‘ladi... Lekin mendan xafa bo‘lmang... Kecha yoningizga keldim... Meni uyimga kuzatib qo‘yishingizni so‘radim... Bugun birga sayr qilishni taklif qildim... Kechki ovqatni birga yeylik, dedim... Go‘yo sizga yopishib oldim... Ammo sizni sevmayman... Haligacha hamisha shuni o‘yladim... Yo‘q, sizni ham sevmayman... Nima qilay? Sizni, ehtimol, yoqimli, hatto jozibali deb bilaman, balki shu paytgacha tanishgan erkaklarimning hammasidan farq qiladigan tomonlaringiz borligini ko‘ryapman, lekin bor-yo‘g‘i shu... Siz bilan gaplashish, ko‘p narsalar haqida so‘zlashish, bahslashish, urishish... Arazlashish, yana yarashish — bular meni shubhasiz mamnun qiladi...

«Ammo sevish? Buni qila olmayman... Endi nega hech sababsiz bularni aytayotganimga qiziqarsiz... Aytganimdek, boshqa narsalarni kutib, kelajakda mendan xafa bo‘lmasligingiz uchun... Sizga nima bera olishimni hozirdanoq bildirib qo‘yay, keyin siz bilan o‘ynadim, deb da’vo qilmasligingiz uchun. Qanchalik boshqacha bo‘lmang, baribir erkaksiz... Va barcha tanishgan erkaklarim buni, ya’ni ularni sevmasligimni, seva olmasligimni tushunganlarida, katta qayg‘u, hatto g‘azab bilan meni tashlab ketishdi... Oq yo‘l... Lekin nega meni aybdor deb o‘ylashdi? Ularga aslo va’da bermagan, faqat o‘z boshlarida yashatgan bir narsani bermadim, deb-mi? Bu adolatsizlik emasmi? Sizning ham men haqimda xuddi shunday o‘ylashingizni istamayman... Buni ham o‘z foydangizga bir nuqta sifatida qayd etib qo‘yishingiz mumkin...»

Dovdirab qolgandim. Ammo osoyishtaligimni buzmaslikka urinib:

«Bularning nima keragi bor? Do‘stligimizning shakli menga emas, sizga bog‘liq. Siz qanday xohlasangiz, shunday bo‘ladi!» dedim.

Qattiq e’tiroz bildirdi:

«Yo‘q, yo‘q, aslo unday bo‘lmaydi. Mana, ko‘rdingizmi? Siz ham boshqa barcha erkaklar kabi hamma narsani qabul qilgandek ko‘rinib, hamma narsani qabul qildirish yo‘lini tutyapsiz. Yo‘q, do‘stim! Mana shunday tinchlantiruvchi gaplar bilan masalalar hal bo‘lmaydi. O‘ylab ko‘ringki, bu mavzu ustida o‘zimga ham, boshqalarga ham doimo ochiq va riyosiz hukm chiqarishga urinsam ham, bir natijaga kela olmadim. Inson, ayniqsa ayol va erkak munosabatlari shunchalik chalkash va istaklarimiz, hislarimiz shunchalik tushunib bo‘lmas va loyqa-ki, hech kim nima qilayotganini bilmaydi va oqimga berilib ketaveradi. Men buni istamayman. Meni yuz foiz to‘ydirmaydigan, menga to‘la ma’noda zarur ko‘rinmaydigan narsalarni qilish meni o‘z ko‘zimda kamsitadi... Ayniqsa, chiday olmaydigan narsam — ayolning erkak qarshisida har doim passiv qolishga majburligi... Nega? Nega doimo biz qochamiz va siz quvlaysiz? Nega doimo biz taslim bo‘lamiz va siz taslim olasiz? Nega sizning yolvorishlaringizda ham bir hukmronlik, bizning rad etishlarimizda ham bir ojizlik bo‘lishi kerak? Bolaligimdan beri bunga doimo isyon qildim, buni aslo qabul qila olmadim. Nega men shundayman, nega boshqa ayollar sezmaydigan ham bir nuqta menga bunchalik muhim ko‘rinadi? Buning ustida ko‘p o‘yladim. Menda g‘ayritabiiy bir tomon bormikan? dedim. Yo‘q, aksincha, balki boshqa ayollardan ko‘ra normalroq bo‘lganim uchun shunday o‘ylayman. Chunki hayotim faqat bir tasodif tufayli boshqa ayollarni taqdirlarini tabiiy deb bilishga o‘rgatadigan ta’sirlardan uzoqda o‘tdi. Otam men hali kichkinaligimda vafot etdi. Uyda onam bilan ikkovimiz qoldik. Onam bo‘ysunishga, itoat qilishga o‘rgangan ayollikning go‘yo timsoli edi. Hayotda yolg‘iz yurish odatini yo‘qotgan, to‘g‘rirog‘i, bu odatni aslo orttirmagan edi. Yetti yoshda bo‘lishimga qaramay, uni men boshqara boshladim. Unga men matonat tavsiya qildim, aql o‘rgatdim, tayanch bo‘ldim. Shu tarzda erkak hukmronligini ko‘rmay, ya’ni tabiiy holda o‘sdim. Maktabda qiz o‘rtoqlarimning lapashangligi, orzulari meni doimo jirkantirdi. Hech narsani o‘zimni erkaklarga yoqtirish uchun o‘rganmadim. Hech qachon erkaklar oldida qizarmadim va ulardan iltifot kutmadim. Bu hol meni dahshatli bir yolg‘izlikka mahkum qildi. Qiz o‘rtoqlarim men bilan do‘stlashishni va fikrlarimni qabul qilishni o‘z zavq va farog‘atlariga zid deb bilishdi. Erkalanadigan o‘yinchoq bo‘lish ularga inson bo‘lishdan osonroq va jozibaliroq tuyulardi. Erkaklar bilan ham do‘st bo‘la olmadim. Izlagan yumshoq luqmani menda topa olmagach, teng kuchlar bilan yuzma-yuz kelgandan ko‘ra qochishni afzal ko‘rishdi. O‘shanda erkak qat’iyati va kuchi nima ekanini juda yaxshi tushundim: dunyoda hech bir maxluq bunchalik oson muvaffaqiyatlar ketidan yugurmaydi va hech bir maxluq erkakchalik xudbin, manman va kibrli, ammo ayni paytda qo‘rqoq va farog‘atiga berilgan emas. Bularni bir marta payqagandan keyin erkaklarni chindan seva olishim imkonsiz edi. Eng yoqtirgan va ko‘p jihatdan menga yaqin bo‘lgan odamlar ham kichik munosabatlar bilan mana shu bo‘ri tishlarini ko‘rsatishganini; ikkovimizga ham bir xil zavq bergan birga bo‘lishlardan keyin uzr so‘rashga, himoya qilishga urinadigan, ammo ayni paytda qandaydir g‘olib bo‘lganini o‘ylaydigan ahmoqona nigohlar bilan yonimga suqilib kelishganini ko‘rdim. Holbuki achinarli holda bo‘lganlar, bechoraliklari fosh bo‘lganlar ular edi. Hech bir ayol ehtiros holidagi erkakchalik ojiz va kulgili bo‘la olmaydi. Shunga qaramay, bu hollarini kuch namoyishi deb o‘ylaydigan darajada o‘rinsiz g‘ururlari bor... E Xudoyim, odam aqldan ozadi... O‘zimda hech qanday g‘ayritabiiy moyillik yo‘qligini bilsam ham, bir ayolga oshiq bo‘lishni afzal ko‘raman...»

Biroz to‘xtab, yuzimni o‘rgandi. Ozgina sharob ichdi. Gapirgan sari ochilib, siqilishidan qutulayotgandek edi.

«Nega dovdirab qoldingiz?» deb davom etdi. «Qo‘rqmang, siz o‘ylagandek emas. Lekin qani endi shunday bo‘la olsam. Shubhasiz, inson ruhini kamroq tubanlashtiradigan bir ish qilgan bo‘lardim... Faqat men rassomman, bilasiz-ku... O‘zimga yarasha go‘zallik tushunchalarim bor... Bir ayol bilan sevishishni go‘zal deb bilmayman... Qanday aytsam... Estetik emas... Keyin men tabiatni juda sevaman... Tabiiy bo‘lmagan narsalarga nisbatan doimo tortinchoq bo‘laman... Shuning uchun albatta bir erkakni sevishim kerak, deb ishonaman... Lekin chindan erkakni... Hech qanday kuchga tayanmay meni ergashtira oladigan bir erkakni... Mendan biror narsa so‘ramay, menga hukmronlik qilmay, meni xo‘rlamay meni sevadigan va yonimda yuradigan bir erkakni... Ya’ni chindan kuchli, to‘la bir erkakni... Endi tushunyapsizmi, sizni nega sevmayman. Aslida sevgudek vaqt ham o‘tmadi, lekin siz ham men izlagan emassiz... To‘g‘ri, biroz avval aytgan o‘sha ma’nosiz kibr sizda yo‘q... Ammo juda bolasiz, to‘g‘rirog‘i, juda ayolga o‘xshaysiz... Xuddi onam kabi sizni ham kimdir boshqarishi kerak... Bu men bo‘lishim mumkin... Agar xohlasangiz... Lekin bundan ortiq narsa bo‘la olmayman... Siz bilan ajoyib do‘st bo‘lamiz... Mening bu so‘zlarimni bo‘lmay, meni fikrimdan qaytarishga, ko‘ndirishga, ya’ni yo‘lga solishga urinmay tinglagan birinchi erkak sizsiz. Meni tushunganingiz ko‘zlaringizdan bilinib turibdi... Aytganimdek, juda yaxshi do‘st bo‘la olamiz. Men siz bilan qanday ochiq gaplashgan bo‘lsam, siz ham menga ichingizni to‘kishingiz mumkin. Shunchasi ham kammi? Ortiqcha narsalarni istab, buni ham yo‘qotish yaxshiroqmi? Men buni aslo istamayman. Kecha kechqurun ham aytgandim, ba’zan bir holim bir holimga to‘g‘ri kelmaydi... Ammo bu sizni noto‘g‘ri fikrlarga undamasligi kerak... Asosiy nuqtalarda aslo o‘zgarmayman... Xo‘sh? Men bilan do‘st bo‘lasizmi?...»

Bu so‘zlarning hammasi meni gangitib qo‘ygandi... U haqda so‘nggi hukm chiqarishdan qo‘rqar va bunda to‘g‘ri bo‘la olmasligimni sezardim. Boshimdan faqat bir istak o‘tardi: nima evaziga bo‘lsa ham, unga yaqin bo‘lish, undan ajralmaslik... Qolgani menga kerak emasdi... Hech bir insondan u menga berganidan ortiq narsa so‘rashga o‘rganmagandim... Shunga qaramay, ichimda g‘alati bir sustlik bor edi. Ko‘zlarimni uning mendan javob kutayotgan qora va parishon ko‘zlariga tikib, sekin-sekin:

«Maria», dedim, «sizni juda yaxshi tushunaman... Hayotdagi tajribalaringiz sizni shunday uzun izoh berishga undaganini ham ko‘ryapman va buni kelajakda do‘stligimizni larzaga solishi mumkin bo‘lgan narsalarga yo‘l qo‘ymaslik uchun qilganingizni o‘ylab, mamnun bo‘lyapman. Demak, bu do‘stlikning siz uchun qadri bor...»

Tasdiqlab, boshini tez-tez silkitdi. Davom etdim:

«Balki menga bularni aytishingizga hojat yo‘q edi. Ammo qayerdan bilasiz? Bir-birimizni endigina taniyapmiz. Ehtiyotkor bo‘lish yaxshiroq... Mening hayotda siz qadar tajribam yo‘q. Juda oz odam bilan tanishdim va doimo o‘zim bilan yashadim. Ko‘ryapmanki, boshqa-boshqa yo‘llardan borgan bo‘lsak ham, ikkimiz ham bir natijaga kelibmiz: ikkimiz ham bir insonni izlayapmiz, o‘z insonimizni... Agar bir-birimizda buni topsak, ajoyib narsa bo‘ladi... Asl ahamiyatli narsa shu, boshqa masalalar ikkinchi darajada qoladi... Ayol va erkak munosabatlariga kelsak, hech qachon siz qo‘rqqan toifadan bo‘lgan odam emasligimga ishonchingiz komil bo‘lishi mumkin. To‘g‘ri, boshimdan o‘tgan sarguzashtlarim yo‘q, lekin o‘zimchalik hurmat qilmagan va o‘zimchalik kuchli deb bilmagan bir insonni seva olishimni xayolimga ham keltirmadim. Hozirgina xo‘rlanish haqida gapirdingiz. Erkakning bunga yo‘l qo‘yishi menimcha o‘z shaxsiyatini inkor etishi, aslida o‘zini xo‘rlashi demakdir. Men ham siz kabi tabiatni juda sevaman, hatto aytishim mumkinki, odamlardan qanchalik uzoq qolgan bo‘lsam, tabiatga shunchalik yaqinlashdim. Mening yurtim dunyoning eng go‘zal joylaridan biri. Tarixlarda o‘qiydiganimiz ko‘p madaniyatlar o‘sha yerlarda qurilgan va qulagan. O‘n-o‘n besh asrlik zaytun daraxtlari ostida yotarkanman, bir zamonlar ularning hosilini yig‘gan odamlarni o‘ylardim. Qarag‘aylar bilan qoplangan tog‘larida, inson oyog‘i bosmagan, deb o‘ylanadigan joylarda marmar ko‘priklarga, naqshli ustunlarga duch kelardim. Bular mening bolaligimning do‘stlari, xayollarimning mavzusi edi. O‘shandan beri tabiatni va uning mantig‘ini hamma narsadan ustun qo‘yaman. Qo‘yaylik, do‘stligimiz ham tabiiy yo‘lida yursin. Biz unga sun’iy yo‘nalishlar berishga, oldindan qarorlar bilan uni bog‘lashga urinmaylik!»

Maria ko‘rsatkich barmog‘i bilan stol ustida turgan qo‘limga urdi:

«Siz men o‘ylaganchalik bola emas ekansiz!» dedi. Ko‘zlari qarorsiz va hurkak holda ustimda kezardi. Biroz kattaroq bo‘lgan pastki labini yanada tashqariga chiqarib, shu tarzda yig‘lash arafasidagi kichkina qizcha qiyofasiga kirgandi. Ko‘zlari esa buning aksicha, o‘ychan va izlanuvchan edi. Qisqa vaqt ichida yuzining qanchalik ko‘p ifoda o‘zgartirganidan hayratlanardim.

«Menga hayotingiz, yurtingiz, zaytun daraxtlari haqida ko‘p narsalarni so‘zlab berishingiz mumkin!» deb gap boshladi. «Men sizga bolaligimni va otamga oid eslay oladigan ba’zi narsalarni aytib beraman. Har holda gaplashadigan so‘z topishda qiynalmaymiz... Lekin bu yerda qanchalik shovqin. Shekilli, zal bo‘shligi uchun shunday... Bechoralar cholg‘ularining shovqini bilan hech bo‘lmasa xo‘jayinni xursand qilmoqchi... Oh, siz bunday joylarning xo‘jayinlari nima ekanini bir bilsangiz edi!»

«Juda qo‘polmi ular?»

«Va qanday! Mana, erkaklarni yaqindan tanish uchun bu ham bir imkoniyat. Masalan, bizning «Atlantik»ning egasi juda nazokatli odam. Faqat mijozlarga emas, u bilan oldi-berdisi bo‘lmagan har bir ayolga nisbatan... Shubhasiz, uning kabaresida ishlamasam, menga baron kabi nozik xushomad qilib, meni nazokatiga mahliyo qilardi. Ammo o‘zidan pul oladigan odamlarga nisbatan birdan o‘zgaradi va buni, shekilli, «kasb axloqi» deydi. «Daromad axloqi» desa to‘g‘riroq bo‘lardi. Chunki shafqatsizlik va ba’zan tarbiyasizlikkacha boradigan qo‘polligi muassasaning jiddiyligini saqlash istagidan ko‘ra ko‘proq aldanib qolish qo‘rquvidan kelib chiqadi. Ehtimol, yaxshi oila boshlig‘i yoki halol fuqaro bo‘lgan bu odamning qanday qilib bizdan faqat ovozimizni, kulgimizni, vujudimizni emas, insoniyligimizni ham sotishimizni talab qilayotganini ko‘rsangiz, seskanib ketasiz...»

Uzoq bir xayol tutashuvi bilan uning so‘zini bo‘ldim:

«Otangiz kim bo‘lib ishlagan?» dedim.

«Aytmaganmidim? Advokat edi. Nega so‘radingiz? Bu ahvolga qanday tushib qolganimga qiziqdingizmi?»

Jim qoldim.

«Germaniyani hali unchalik tanimasligingiz bilinib turibdi. Mening bu holimda hech qanday g‘ayrioddiylik yo‘q. Otam qoldirgan pul bilan o‘qidim. Ahvolimiz yomon emasdi. Urush paytida hamshiralik qildim. Keyin akademiyada o‘qidim. Kichkina daromadimiz inflyatsiya tufayli ketib qoldi. Pul topishga majbur bo‘ldim. Bundan shikoyatim yo‘q. Ishlash aslo yomon narsa emas... Menga tegadigan narsa — ruhlarimizni tubanlashtirmay ishlashni istashimizning yoqtirilmasligi... Keyin yana hamisha mast va inson etiga och bo‘lgan kishilar bilan yuzma-yuz bo‘lish majburiyati meni siqadi. Ba’zan shunday qarashlari borki... Buni shunchaki hayvoniylik, deya olmayman... Faqat shunchalik bo‘lsa, yana tabiiy... Bu hayvoniylikdan ham pastroq narsa... Inson riyokorligi, ayyorligi, bechoraligi aralashgan bir hayvoniylik... Jirkanch...»

Atrofga qaradi. Orkestr shovqinini butunlay oshirib yuborgandi. Bavariya kiyimini kiygan, to‘lachadan kelgan va makkajo‘xori popugidek sochli bir ayol bor ovozi bilan quvnoq tog‘ qo‘shiqlarini aytar, tomog‘idan g‘alati tovushlar chiqarib, aylanib turardi.

Maria:

«Qani, turaylik, jimjit bir joyda o‘tiraylik... Vaqt hali erta!» dedi. Keyin diqqat bilan yuzimga qarab:

«Yoki sizni zeriktiryapmanmi?... Tinmay gapiryapman va sizni ertalabdan beri u yoqdan bu yoqqa sudrayapman. Ayollarning bunchalik suqilib olishi yaxshi narsa emas... Jiddiy aytyapman: zerikkan bo‘lsangiz, sizni ozod qilay!»

Qo‘llaridan ushladim. Uzoq vaqt javob bermadim.

Yuziga ham qaramadim. Shunga qaramay, ichimdan o‘tayotganlarni tushunganiga amin bo‘lgandan keyin, faqat o‘shanda:

«Sizdan minnatdorman!» dedim.

«Men ham sizdan!» dedi va qo‘llarini tortib oldi.

Ko‘chaga chiqqach:

«Yuring, siz bilan shu yaqindagi bir qahvaxonaga boraylik!» dedi. «Juda yoqimli joy. G‘alati odamlarni ko‘rasiz.»

«Romanisches Kaffeegami?»

«Ha, bilasizmi? Borganmisiz?»

«Yo‘q, eshitganman!»

Kuldi:

«Oy oxirlarida pulsiz qoladigan do‘stlaringizdanmi?»

Men ham jilmaydim va oldimga qaradim.

Doimo san’atkorlar tashrif buyuradigan bu qahvaxona kechalari soat o‘n birdan keyin keksa, ishratparast, yoshlarga ishqiboz va pulli ayollar bilan to‘lishini va har millatdan, har yoshdan ko‘plab jigololar shu paytlarda u yerga borib, o‘zlarini yoqtirishga urinishlarini eshitgandim.

Hali vaqt erta bo‘lgani uchun qahvaxonada faqat yosh san’atkorlar bor edi. Guruh-guruh bo‘lib o‘tirib, baland ovozda bahslashishardi. Ustunlar orasidagi zinadan yuqori qavatga chiqdik. Zo‘rg‘a bo‘sh stol topdik.

Atrofimizda keng hoshiyali qora shlyapalari, uzun sochlari bilan fransuzlarga taqlid qiladigan yosh rassomlar, og‘izlarida trubkalari, uzun tirnoqli barmoqlari bilan tinmay sahifa to‘ldiradigan yozuvchilar o‘tirishardi.

Baland bo‘yli, sariq sochli, og‘zi barobarigacha bakenbardli bir yigit uzoqdan ishoralar qilib bizning stolimizga keldi.

«Mo‘yna paltoli Madonnaga salomlar!» deb Mariyaning boshini qo‘llari orasiga oldi, avval peshonasidan, keyin yuzlaridan o‘pdi.

Ko‘zlarimni yerga tikib kutdim. Unday-bunday narsalardan gaplashishdi. Bir ko‘rgazmada rasm namoyish qilishgani anglashilardi. Nihoyat yigit Mariyaning qo‘lini qattiq siqib silkitgach va menga: «Xayr, yosh janob!» deb, har holda san’atkorona salom bergach, uzoqlashdi.

Hamon oldimga qarab turardim. Ayol:

«Nimani o‘ylayapsan?» deb so‘radi.

«Menga «sen» dedingiz, sezdingizmi?»

«Ha... Istamaysizmi?»

«Nima deyapsiz? Rahmat!»

«Uh! Shunchalik ko‘p rahmat aytasizki!»

«Biz sharqliklar juda nazokatli odamlarmiz... Nimani o‘ylayotgandim, bilasizmi? U odam sizni o‘pdi va men hech rashk qilmadim?»

«Rostdanmi?»

«Va nega rashk qilmaganimga qiziqyapman!»

Uzoq-uzoq bir-birimizga qaradik. Ishonch bilan, bir-birimizni izlab-izlab qaradik.

«Menga biroz o‘zingiz haqingizda ham gapirib bering-chi!» dedi.

«Xo‘p» degandek boshimni qimirlatdim. Unga ko‘p narsalarni aytishni kunduzdan rejalashtirib qo‘ygandim. Ammo ularning hech biri xayolimga kelmas, boshimdan butunlay yangi narsalar o‘tardi. Nihoyat qaror qildim va tasodifiy gapira boshladim. Muayyan bir narsani so‘zlamas, bolaligimdan, askarligimdan, o‘qigan kitoblarimdan, qurgan xayollarimdan, qo‘shnimiz Fahriyadan va tanigan qaroqchilarimdan gapirardim. Shu paytgacha o‘zimga ham aytishdan tortingan tomonlarim menga hech bildirmay, yashiringan joylaridan chiqib, o‘rtaga to‘kilardi. Bir insonga ilk bor o‘zim haqimda gapirayotganim uchun butun yalang‘ochligim bilan, hech narsani bekitmay ko‘rinishni istardim. Unga yolg‘on gapirmaslik, o‘zimni buzib ko‘rsatmaslik, hech narsani o‘zgartirmaslik uchun shunchalik kuch sarflar, hatto bu urinishda ba’zan haddan oshib, o‘zimga qarshi nuqtalarni shunchalik bo‘rttirardimki, shu tarzda yana haqiqatdan uzoqlashib qolardim.

Xotiralar va uzoq vaqt tiyib turilgan hislar, hamisha bostirilgan hayajonlar sel kabi, tobora kattalashib, ko‘pirib, tezlashib tashqariga oqardi. Uning qanday diqqat bilan meni tinglayotganini, ko‘zlarini so‘z holiga keltira olmagan tomonlarimni ham tushunmoqchi bo‘lgandek yuzimda qanday kezdirayotganini ko‘rgan sari butunlay ochilib ketardim. Ba’zan tasdiqlagandek sekin-sekin boshini silkitar, ba’zan hayron bo‘lgandek og‘zini sekin ochardi. Hayajonlangan paytlarimda sekin-sekin qo‘limni silar, so‘zlarim shikoyatomuz ohang olganda shafqat bilan jilmayardi.$kitap$, 1069) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 9, $kitap$10-bob$kitap$, $kitap$Bir mahal, noma’lum bir kuch turtib yuborgandek so‘zimni bo‘ldim va soatimga qaradim. O‘n birga yaqinlashayotgandi. Atrofimizdagi stollarda hech kim qolmagandi. O‘rnimdan sapchib turib:

«Lekin ishingizga kechikasiz-ku!» deb qichqirdim.

O‘zini yig‘ishtirishga urindi. Qo‘llarimni battarroq siqdi, shoshilmay qaddini rostlab:

«Haqingiz bor!» dedi. Beretini boshiga joylashtirarkan, qo‘shib qo‘ydi:

«Qanday yaxshi gaplashayotgandik!»

Uni «Atlantik» bari eshigi oldigacha olib keldim. Yo‘lda deyarli hech gaplashmadik. Ikkimiz ham bu kechaning taassurotlarini ichimizga joylashtirmoqchi bo‘lgandek parishon va to‘la edik. Yo‘lning oxirlariga yaqin vujudim junjikkanini his qildim.

«Mening tufayli uyga borib mo‘ynangizni kiya olmadingiz, sovqotasiz!» dedim.

«Sizning tufaylimi?.. To‘g‘ri... Sizning tufayli... Lekin ayb menda... Ahamiyati yo‘q... Tezroq yuraylik!»

«Sizni yana uyga olib borish uchun kutib turaymi?»

«Yo‘q, yo‘q... Aslo... Ertaga uchrashamiz!»

«O‘zingiz bilasiz!»

Balki sovqotmaslik uchun menga yanada suqildi. Elektr chiroqlari yoritib turgan eshik oldiga yaqinlashganda to‘xtadi, qo‘ltig‘imdan chiqib, qo‘lini uzatdi. G‘oyat jiddiy bir narsani o‘ylayotgandek edi. Meni tortib, devor chetiga sudradi. Nihoyat yuzimga engashdi, ko‘zlarini yo‘lakka tikdi va pichirlagandek ovozda, ammo tez-tez:

«Demak, meni rashk qilmaysiz-a?» dedi. «Meni chindan ham shunchalik ko‘p sevasanmi?» Birdan ko‘zlarini ko‘tarib, qiziqish bilan yuzimga qaray boshladi. Shu lahzada nimalarni his qilayotganimni unga aytadigan so‘z topa olmaganim uchun ko‘ksim siqilayotgandek bo‘lganini, tomog‘im qurib qolganini his qildim. Har bir so‘z, hatto og‘zimdan chiqadigan har bir tovush baxtimni buzadi, loyqalatadi, deb qo‘rqardim. U hamon, bu safar biroz qo‘rquv bilan ham, yuzimga qarab turardi. Ilojsizlikdan ko‘zlarim yoshlanganini payqadim. O‘shanda uning chehrasida yengil bir bo‘shashish bo‘ldi. Dam olayotgandek bir soniya ko‘zlarini yumdi. Keyin boshimni ushlab, bir marta lablarimdan o‘pdi va orqasini o‘girib, hech narsa demay, sekin-sekin yurib, ichkari kirib ketdi.

Pansionga go‘yo yugurib qaytdim. Hech narsani o‘ylamaslik, hech narsani eslamaslikni istardim. Bu kechaning voqealari ularga xotiralarim bilan ham tegishdan hurkadigan darajada qimmatli edi. Biroz avval og‘zimdan chiqadigan kichkina tovush o‘sha tasavvur qilib bo‘lmaydigan baxt lahzasining havosini buzishidan qanday qo‘rqqan bo‘lsam, bu safar ham xayolim bilan qiladigan har bir titkilashim bugun yashagan bir necha soatimning ajoyib voqealariga va bu voqealarning tengsiz ohangiga zarar yetkazishidan tortinardim.

Qorong‘i zinali pansion menga juda shinam, yo‘laklarni to‘ldirgan barcha hidlar yoqimli tuyuldi.

Shundan keyin har kuni Maria Puder bilan uchrashib, birga sayr qila boshladik. Bir-birimizga aytadigan narsalarni ilk kechadayoq tugatib qo‘ymagandik. Doim duch keladigan odamlarimiz, manzaralar bizga fikrlarimizni aytish va ular bir-biriga qanchalik yaqinligini aniqlash imkonini berardi. Bu fikr yaqinligi har bir nuqtada bir xil o‘ylashning natijasi edi; to‘g‘ri, bunda bir tomonning fikrini qabul qilib, o‘ziniki qilib olishga boshqa tomonning oldindan tayyor turishining ham ta’siri bor edi. Ammo qarshisidagining har bir e’tiqodini to‘g‘ri deb bilib, o‘ziniki qilib olish uchun bahona izlash ham bir xil ruhiy yaqinlik belgisi emasmidi?

Eng ko‘p muzeylar va rasm galereyalariga borardik. U menga yangi va eski ustozlarning rasmlari haqida tushuntirishlar berar, ularning qadri haqida bahslashardi. Bir necha marta yana botanika bog‘iga, bir-ikki kechqurun operaga ham borgandik. Ammo kechasi soat o‘nda, o‘n yarimda u yerdan chiqib ishiga borish unga og‘ir kelgani uchun opera tashriflaridan voz kechdik. Keyinroq bir kuni menga:

«Faqat vaqt jihatidan emas, boshqa bir sabab tufayli ham operaga borishni istamayman. U yerdan chiqqandan keyin «Atlantik»da qo‘shiq aytish menga dunyoning eng kulgili, eng past ishidek tuyuladi», degandi.

Fabrikaga faqat tushdan oldin borardim. Pansion ahli bilan deyarli ko‘rishmay qo‘ygandim. Frau Heppner ora-sira:

«Sizni birovga boy berib qo‘ydik, shekilli!» deb hazillashsa ham, faqat kulib qo‘yar va gapni cho‘zmasdim. Ayniqsa, Frau van Tidemannning biror narsa eshitmasligini istardim. Maria, ehtimol, bunda hech qanday zarar ko‘rmas edi, lekin men, balki Turkiyadan qolgan bir odat bilan, shunday bo‘lishi kerak, degan fikrda edim.

Holbuki o‘rtada hech kimdan yashiradigan narsa yo‘q edi. Ilk kechadan beri do‘stligimiz oramizda kelishib olgan chegaralar ichida qolgan va «Atlantik» oldidagi sahna ikkovimiz tomonidan ham hech bir munosabat bilan eslatilmagandi. Dastlabki paytlarda bizni bir-birimizga yaqinlashtirgan ko‘proq qiziquvchanlik edi. Yana nimalar bor ekan? deb qiziqar va juda ko‘p gaplashardik. Keyinchalik bu qiziquvchanlik o‘rnini odat egalladi. Qandaydir sabablar bilan ikki-uch kun ko‘risha olmasak, bir-birimizni yaxshigina sog‘inib qolardik. Uchrashganimizda, ayrilib qolgan o‘rtoq bolalar kabi quvonar, qo‘l ushlashib yurardik. Uni juda sevardim. Ichimda butun bir dunyoni sevgudek ko‘p muhabbat borligini his qilar va buni nihoyat biror joyga sarflay olganim uchun o‘zimni baxtli deb bilardim. Uning ham mendan xush ko‘rishi, meni izlashi aniq edi. Ammo do‘stligimizni boshqa sohalarga olib o‘tish uchun aslo imkon bermasdi. Bir kuni Berlin atrofidagi o‘rmon — Gryunevaldda aylanib yurganimizda qo‘lini bo‘ynimga tashlagan, menga suyanib yurardi. Yelkamdan pastga osilib turgan qo‘li sekin-sekin chayqalar va bosh barmog‘i havoda doiralar chizayotgandek qimirlardi. Qanday tug‘ilganini tushunmagan bir istak bilan bu qo‘lni ushladim va kaftining ichidan o‘pdim. Darhol yumshoq, ammo qat’iy bir harakat bilan qo‘lini tortib oldi. Bu haqda hech narsa gaplashmadik va sayrimizni davom ettirdik. Ammo o‘sha lahzadagi jiddiyligi meni boshqa bu tarzdagi hislarimga berilishdan to‘xtatadigan darajada ochiq va kuchli edi. Ba’zan oramizda muhabbat masalalari haqida gapirgan paytlarimiz bo‘lardi. Uning bu mavzuni qanchalik loqayd, qanchalik o‘zidan uzoq bir narsadek o‘rganayotganini ko‘rgan sari ichimda g‘alati bir ezilish his qilardim. Ha, hamma narsaga rozi bo‘lgan, uning barcha shartlarini qabul qilgandim. Ammo shunga qaramay, ba’zan gapni mohirlik bilan o‘zimizga burar, do‘stligimizni tahlil qilishga tutinardim. Mening fikrimcha, muhabbat degan alohida, mavhum bir tushuncha yo‘q edi. Odamlar orasida turli-tuman ko‘rinishda namoyon bo‘ladigan barcha muhabbatlar, xayrixohliklar bir xil ishq edi. Faqat o‘rniga qarab ism va shakl o‘zgartirardi. Ayol bilan erkak orasidagi muhabbatga haqiqiy nomini bermaslik o‘zimizni aldashdan boshqa narsa emasdi.

O‘shanda Maria ko‘rsatkich barmog‘ini silkitib kulardi:

«Yo‘q, do‘stim, yo‘q!» derdi u. «Ishq aslo siz aytgan oddiy xayrixohlik yoki ba’zan chuqur bo‘lishi mumkin bo‘lgan muhabbat emas. U butunlay boshqa, biz tahlil qila olmaydigan shunday bir tuyg‘uki, qayerdan kelganini bilmaganimiz kabi, bir kuni qayoqqa qochib ketganini ham bilmaymiz. Holbuki do‘stlik doimiy va kelishuvga bog‘liq. Qanday boshlanganini ko‘rsata olamiz va buzilsa, buning sabablarini tahlil qila olamiz. Ishqqa kirmaydigan narsa esa tahlildir. Keyin o‘ylab ko‘ring, dunyoda hammamizning xush ko‘radigan ko‘p kishilarimiz, masalan, mening chindan sevadigan ko‘p do‘stlarim bor. (Muhtaram janobning ularning eng boshida turishini ayta olaman.) Endi men bu odamlarning hammasiga oshiqmanmi?»

Men fikrimda turib olib:

«Ha», degandim. «Eng ko‘p sevganingizga chindan va boshqalarga bir parchadan oshiqsiz!»

Maria hech kutmagan javob bergandi:

«Unday bo‘lsa, nega meni rashk qilmasligingizni aytgandingiz?»

Aytadigan narsa topa olmay bir muddat o‘yladim, keyin tushuntirishga urindim:

«Ichida chindan sevish qobiliyati bor inson hech qachon bu muhabbatni bir kishiga xoslab qo‘ya olmaydi va hech kimdan ham shunday qilishni kuta olmaydi. Qanchalik ko‘p odamni sevsak, asl sevganimiz bir kishini ham shunchalik ko‘p va kuchli sevamiz. Ishq tarqalgan sari kamayadigan narsa emas.»

«Men sharqliklarni boshqacha o‘ylaydi, deb o‘ylardim!»

«Men unday o‘ylamayman!»

Maria ko‘zlarini qimirlamas bir nuqtaga tikib, uzoq-uzoq o‘yga cho‘mgandan keyin:

«Men kutgan ishq boshqa!» dedi. «U barcha mantiqlardan tashqarida, ta’riflab bo‘lmaydigan va mohiyati noma’lum bir narsa. Sevish va xush ko‘rish boshqa, istash, butun ruhi bilan, butun vujudi bilan, hamma narsasi bilan istash boshqa... Ishq menimcha mana shu istashdir. Qarshi turib bo‘lmaydigan bir istash!»

O‘shanda uni qo‘lga tushirgandek o‘zimga ishongan ohangda:

«Bu siz aytgan narsa bir lahzaning masalasi», dedim. «Ichingizda mavjud bo‘lgan muhabbat, qiziqish aniq ma’lum bo‘lmagan ba’zi munosabatlar bilan, vaqtini belgilab bo‘lmaydigan bir lahzada birdan to‘planadi, quyuqlashadi; xuddi shirin-shirin isitadigan quyosh nuri linzadan o‘tgandan keyin bir nuqtada to‘planib, kuydira boshlaganidek, kuchini g‘oyat oshirgan bu muhabbat ham sizni qamrab oladi va yondiradi. Uni tashqaridan birdan keladigan narsa deb o‘ylash to‘g‘ri emas. U ichimizda allaqachon mavjud bo‘lgan hislarning bizni hayron qoldiradigan darajada kuchayib ketishidan iborat.»

Bu bahsni shu yerda qoldirgan, ammo boshqa paytlarda yana qo‘lga olgandik. Na o‘z so‘zlarim, na uning fikrlari yuz foiz to‘g‘ri emasligini sezardim. Ikkovimizni ham, bir-birimizga qanchalik ochiq bo‘lishni istamaylik, bizga bo‘ysunmaydigan qandaydir yashirin, noaniq fikrlar va istaklar boshqarayotgani aniq edi. Birlashgan nuqtalarimiz qanchalik ko‘p bo‘lmasin, ayri bo‘lgan joylarimiz ham bor edi va bir tomon boshqa tomonga osongina moslashsa, buni faqat muhimroq deb bilgan bir maqsad yo‘lida qilardi. Ruhlarimizning mana shunday eng yashirin burchaklarini ham o‘rtaga to‘kishdan va ular ustida bahslashishdan tortinmasdik; shunga qaramay, umuman tegmagan tomonlarimiz ham bor edi, chunki ular nima ekanini biz ham durustroq bilmasdik; ammo bir his menga aynan shu tomonlar muhim ekanini pichirlardi.

Shu paytgacha menga bunchalik yaqin bo‘lgan bir insonga duch kelmaganim uchun, menda barcha masalalardan ustun turgan narsa uni saqlab qolish istagi edi. Barcha istaklarimning so‘nggi maqsadi, ehtimol, unga butunlay, hech kamchiliksiz, butun moddiy va ma’naviy borlig‘i bilan egalik qilish edi, ammo qo‘lga kiritganimni ham yo‘qotib qo‘yish qo‘rquvi bilan bu maqsadga ko‘zlarimni qaratishdan tortinar, tomosha qilib turgan va tutmoqchi bo‘lgan ajoyib go‘zal qushni kichkina bir harakati bilan uchirib yuborishdan qo‘rqqan odam kabi qimirlamay qolardim.

Bu harakatsizlik, qo‘rquvga asoslangan bu ikkilanish zararliroq ekanini, inson munosabatlarida bir nuqtada toshdek qotib qolib bo‘lmasligini, oldinga tashlanmagan har bir qadam odamni orqaga olib ketishini va yaqinlashtirmagan lahzalar albatta uzoqlashtirishini qorong‘i tarzda sezar va ichimda jimgina yonayotgan, ammo kundan-kunga kattalashib borayotgan bir xavotir joylasha boshlaganini his qilardim.

Ammo boshqacha qila olishim uchun boshqacha odam bo‘lishim kerak edi. Asosiy nuqta atrofida tinmay aylanib yurganimni bilsam ham, bu nuqtaga olib boradigan yo‘llarni bilmas, izlay olmasdim. Eski uyatchanligim va tortinchoqligim qolmagandi. O‘z ichimga yopilmas, hatto, ehtimol, biroz haddan ziyod ravishda ruhimni namoyon qilardim; ammo hamisha mana shu asosiy nuqtaga tegmaslik sharti bilan...

Bularning hammasini o‘sha paytlarda shunchalik aniq va chuqur o‘ylaganmidim-yo‘qmi, bilmayman. Bugun, oradan o‘n ikki yildan ko‘proq vaqt o‘tgandan keyin, o‘sha kungi holimni ko‘z oldimga keltirar va bu xulosalarni chiqaraman. Maria haqidagi hukmlarim ham o‘sha vaqt masofasining tozalashi va tekshiruvidan o‘tgan.

O‘sha paytlarda Mariyaning ham qandaydir ziddiyatli hislar ichida ekanini tushunardim. Ba’zan haddan tashqari sokin, hatto sovuq bo‘lib qolar, ba’zan esa birdan jo‘shar, menga o‘zimga man etgan jur’atni beradigan darajada haddan ziyod qiziqish ko‘rsatar, go‘yo meni ochiqchasiga qitiqlardi. Ammo bu holatlari juda tez o‘tib ketar, oramizda yana eski do‘stlik havosi paydo bo‘lardi. Uning ham men kabi do‘stligimiz turgan joyida qolib, boshi berk ko‘chaga kirganini payqagani aniq edi. Faqat u, asl izlaganini topa olmagan bo‘lsa ham, mendagi boshqa ko‘p tomonlar o‘zi uchun qurbon qilib bo‘lmaydigan darajada qimmatli ekanini ko‘rar, shuning uchun undan uzoqlashishimga sabab bo‘ladi, deb o‘ylagan narsalarni qilishdan tortinardi.

Bu barcha chalkash hislar, yorug‘likka chiqishdan qo‘rqqandek, ruhlarimizning eng yashirin burchaklarida turardi; va biz, haqiqatda hamon avvalgidek bir-birini izlaydigan, istaydigan, bir-birining huzuridan hamisha mamnunroq va boyroq bo‘lib qaytadigan ikki jonajon do‘st edik.

Ammo birdan hamma narsa o‘zgarib ketdi va hech kutilmagan yo‘nalish oldi. Dekabr oyining oxirlariga yaqin edi. Onasi Rojdestvoni o‘tkazish uchun Prag atrofidagi uzoq qarindoshlaridan birinikiga ketgandi. Maria bundan mamnun edi:

«Dunyoda eng asabimga tegadigan narsalardan biri ham o‘sha shamlar va zarhallar bilan bezatilgan archa ko‘chati», derdi u. «Buni yahudiyligimga yo‘ymang, chunki odamlarning o‘zlarini bir lahzaga baxtli deb o‘ylash sevdosi bilan murojaat qiladigan bunday ma’nosiz marosimlarni bema’ni deb bilar ekanman, mana shunday g‘alati va keraksiz farzlar bilan to‘la yahudiy dinini ham yoqtira olmasligim juda tabiiy. Aslida sof nemis qonidan bo‘lgan protestant onam ham faqat keksa bo‘lgani uchun va ish bo‘lsin deb bu odatlarga bog‘langan. Fikrlarimni dinsizlik deb bilsa, bunda diniy e’tiqodlaridan ko‘ra so‘nggi kunlarining ruhiy osoyishtaligi buzilishidan qo‘rqishi sabab bo‘ladi.»

«Yangi yilning ham sen uchun hech qanday o‘ziga xosligi yo‘qmi?» deb so‘radim.

«Yo‘q», dedi, «yilning boshqa kunlaridan nima farqi bor go‘yo? Tabiat uni qandaydir tarzda ajratib qo‘yganmi? Umrimizdan bir yil o‘tganini ko‘rsatishi ham unchalik muhim emas; chunki umrimizni yillarga bo‘lish ham odamlarning to‘qib chiqargani... Inson umri tug‘ilishdan o‘limgacha cho‘zilgan bitta yo‘ldan iborat va uning ustida qilingan har qanday taqsimot sun’iydir... Lekin falsafani qo‘yaylik-da, xohlasang, Yangi yil kechasi birga biror joyga boraylik. Mening «Atlantik»dagi ishim yarim tundan oldin tugaydi, chunki o‘sha kechasi boshqa ko‘plab g‘ayrioddiy nomerlar ham bor. Birga chiqamiz, hamma qatori biz ham mast bo‘lamiz... Ora-sira o‘zimizdan qutulib, oqimga berilish yoqimli narsa... Nima deysan? Axir biz sen bilan hech raqs tushmadik, to‘g‘rimi?»

«Yo‘q, tushmadik!»

«Men aslida raqs tushishdan ortiqcha zavq olmayman, ba’zan raqs tushayotgan odamim yoqib qoladi va shuning uchun o‘sha qiyinchilikka chidayman.»

«Bu ish uchun senga yoqishimni taxmin qilmayman!»

«Men ham taxmin qilmayman... Lekin mayli, do‘stlikda fidoyilik kerak!»

Yangi yil kechasi kechki ovqatni birga yedik va uning ish vaqtigacha restoranda o‘tirib gaplashdik; «Atlantik»ga yetib borganimizda u kiyinish uchun orqa tomonlardagi bir joyga ketdi; men zalda ilk kelgan kechamda o‘tirgan stolimga joylashdim. Ichkari qog‘oz lentalar, rangli fonarlar, zarhal simlar bilan bezatilgandi. Odamlar hozirdanoq mast bo‘lib qolganga o‘xshardi. Raqs tushayotganlarning deyarli hammasi o‘pishib, erkalanardi. Ichimda sababsiz bir zerikish bor edi:

«Nima bo‘pti go‘yo?» derdim. «Haqiqatan bu kechaning g‘ayrioddiyligi qayerda? O‘zimiz to‘qib chiqarib, o‘zimiz ishonamiz. Hamma uyiga borib yotsa yaxshiroq. Biz nima qilamiz? Bular kabi bir-birimizga yopishib aylanamiz... Bir farq bilan: biz o‘pishmaymiz... Men raqs tusha olarmikanman?»

Istanbulda Sanoyi Nafisa maktabiga qatnagan oylarimda ba’zi do‘stlar o‘sha paytlarda shaharni to‘ldirgan oq ruslardan o‘rgangan qandaydir raqslarni menga ham ko‘rsatgandilar. Hatto ozroq vals ham tusha olardim... Ammo, ehtimol, bir yarim yildan beri hech ko‘rsatmagan bir mahoratni bugun kechqurun eplay olarmidim? «Qo‘ysang-chi, yarmida tashlab o‘tiraman!» dedim.

Mariyaning skripka chalishi va qo‘shiq aytishi men o‘ylagandan ham qisqa bo‘ldi va shovqin-suronga ko‘mildi. Bu kechqurun hamma o‘zining nomeri bo‘lishni afzal ko‘rardi. Maria kiyimini almashtirgach, darhol chiqdik, Anhalter vokzali ro‘parasidagi «Yevropa» deb ataladigan katta bir joyga bordik. Bu yer kichkina va mahram «Atlantik»dan butunlay boshqacha edi. Ko‘z ilg‘amas darajada katta zallarda yuzlab juftliklar tinmay raqs tushardi. Stollarning usti rang-barang shishalar bilan to‘lgandi. Boshini oldiga qo‘yib hozirdanoq uxlab qolganlar, bir-birining tizzasida o‘tirganlar ko‘rinardi.

Maria bu kechqurun g‘alati deyish mumkin bo‘lgan darajada quvnoq edi. Qo‘limga urib:

«Bunday qovoq solib o‘tirishingni bilganimda, bu kecha uchun o‘zimga boshqa bir yigit tanlagan bo‘lardim!» derdi.

Ketma-ket keltirtirgan tirishqoq ta’mli Reyn sharoblarini men hayron qolgan tezlik bilan ichar va meni ham ichishga majburlardi.

Restoranning asl shodligi yarim tundan keyin boshlandi; qichqiriqlar, qah-qahalar, to‘rt xil joyda yirtilgudek chalinayotgan musiqaning shovqini, sakrab-sakrab eski uslubda vals tushayotgan juftliklarning oyoq dupuri bir-biriga qorishib ketardi. Urushdan keyingi yillarning jilovsiz jo‘shqinligi bu yerda butun yalang‘ochligi bilan ko‘rinardi. Ozg‘in gavdalari, suyaklari chiqib turgan yuzlari va asab kasalligiga uchragandek yonib turgan ko‘zlari bilan me’yorsiz bir shodlik ichida o‘zlarini yo‘qotgan yigitlarning va jamiyatning adolatsiz va mantiqsiz rishtalariga, botil hukmlariga isyonning eng yaxshi shakli jinsiy istaklarini erkin qo‘yib yuborishda, deb o‘ylaydigan yosh qizlarning holi chindan ham alamli edi. Maria qo‘limga yana bir qadah tutqazib pichirladi:

«Raif, Raif. Hech yaxshi qilmayapsan... Dahshatli bir zerikish va melanxoliyaga tushmaslik uchun qanchalik kuch sarflayotganimni ko‘ryapsan. Qo‘y, hech bo‘lmasa bugun kechqurun o‘zimizdan ajralaylik... Faraz qil, biz — biz emasmiz. Bu yerni to‘ldirgan bir talay odamlardan birimiz. Aslida ularning ham hammasi ko‘ringanidekmikan? Istamayman. O‘zimni hammadan aqlliroq yoki ta’sirchanroq o‘rniga qo‘yishni istamayman. Ich va kul!...»

Biroz mast bo‘la boshlaganini tushungandim. Qarshimdagi stuldan turib, yonimga o‘tirgan va qo‘lini yelkamga tashlagandi. Yuragim qopqonga tushgan qushning yuragidek tez-tez urardi. U meni mahzun deb o‘ylardi. Holbuki emasdim. Endi kula olmaydigan darajada baxtli edim va baxtimni jiddiy qabul qilardim.

Bir vals chalina boshladi. Sekin qulog‘iga engashdim:

«Qani...» dedim. «Lekin men unchalik yaxshi bilmayman...»

So‘zimning ikkinchi qismini eshitmagandek qildi, o‘rnidan sapchib turib:

«Qani!» dedi.

Olomon ichida aylana boshladik. Bu raqs-paqs emas edi; to‘rt tomonimizdan qisayotgan gavdalarning ixtiyoriga bo‘ysunib, u yoqdan bu yoqqa sudralishdan iborat edi. Ammo ikkimiz ham bundan shikoyat qilmasdik. Maria ko‘zlarini menga tikkandi. Bu qora va parishon ko‘zlarda ora-sira men tushunolmaydigan bir narsa yaltirar va meni hayron qoldirardi. Ko‘ksidan yengil, ammo ajoyib go‘zal bir badan hidi taralardi. Bularning hammasidan ustun — unga yaqin bo‘lish, u uchun biror narsa ekanimni bilish bor edi:

«Maria», deb pichirladim. «Qanday qilib bir inson boshqa bir insonni bunchalik baxtli qila oladi?.. Insonning ichida qanday dahshatli kuchlar yashiringan bo‘lishi kerak!»

Ko‘zlaridan yana o‘sha yaltirash o‘tdi. Ammo menga yana bir muddat diqqat bilan qaragandan keyin labini tishladi. Nigohlari tumanli va ma’nosiz edi:

«Qani, o‘tiraylik!» dedi. «Qanday gavjum! Shekilli, zerika boshlayman!»

Yana va ketma-ket sharob ichdi. Bir mahal o‘rnidan turib:

«Hozir kelaman!» dedi va chayqala-chayqala uzoqlashdi.

Uzoq vaqt kutdim. Uning barcha qistashlariga qaramay, ortiqcha ichishdan qochgandim. Mastdan ko‘ra ko‘proq gangib qolgandim. Boshim og‘rirdi. Oradan o‘n besh daqiqaga yaqin vaqt o‘tgan bo‘lsa ham qaytib kelmadi. Xavotirlana boshladim. Biror joyda yiqilib qolmasin, deb borib barcha hojatxonalarni aylanib chiqdim. Bu yerlarda kiyimlarining yirtilgan joylarini igna bilan tutashtirishga urinayotgan yoki oyna qarshisida pardoz yangilayotgan ayollar bor edi. Mariyani hech birida uchratmadim. Zallarning chetidagi divanlarda bukchayib uxlab qolgan ayollarga birma-bir qaradim. Uni topa olmadim. Ichimda bir lahzada g‘oyat kuchaygan bir xavotir boshlandi. O‘tirgan va tik turgan odamlarga urilib, bir zaldan boshqasiga yugurdim. Zinalarning bir nechtasini birdan hatlab pastki qavatga tushdim va qidirdim. Yo‘q edi.

Shu payt ko‘zim restoranning aylanma eshigining bug‘langan oynalari orasidan tashqariga tushdi. U yerda oq bir narsa turganga o‘xshardi. Eshikka otildim va tashqariga chiqqanimda faryod qilib yubordim. Maria Puder ikki qo‘lini boshi barobarida yonma-yon qo‘yib, eshikning shundoq oldidagi daraxtlardan biriga suyangan va yuzini unga yopishtirib olgandi. Egnida yupqa jun ko‘ylakdan boshqa hech narsa yo‘q edi. Sochlari va ensasiga sekin-sekin qor parchalari tushardi. Ovozimni eshitib, boshini burdi, jilmaydi:

«Qayerda qolding!» dedi.

«Siz qayerda qoldingiz? Nima qilyapsiz? Aqldan ozdingizmi!» deb qichqirdim.

Barmog‘ini lablariga olib borib:

«Jim!..» dedi. «Havo olib, salqinlamoqchiman. Qani, ketdik!»

Uni deyarli zo‘rlab ichkariga kiritdim; bir stul topib o‘tqazdim; yuqoriga chiqib hisobni to‘ladim va kiyimxonadan paltomni va uning mo‘yna paltosini olib keldim. Oyoqlarimiz ko‘chaning qorlariga botib, yura boshladik.

Qo‘limdan mahkam ushlar va tez yurishga urinardi. Ko‘chalarda ko‘plab mast juftliklar bor edi. Katta ko‘chalar gavjum odamlar guruhlari bilan to‘la edi. Yozgi kiyimlari bilan ko‘chaga chiqqandek tuyg‘u beradigan darajada yupqa kiyingan ayollar bu havoda va yarim tundan ikki-uch soat keyin go‘yo bahor sayriga chiqqandek xushchaqchaq qah-qahalar otishar, qo‘shiqlar aytishardi.

Maria bu quvnoq va mast odamlar orasidan tezroq o‘tib ketish uchun meni tortardi. Yo‘lda unga gap otganlarga, bo‘yniga osilmoqchi bo‘lganlarga yuzaki bir tabassum bilan javob qaytarar, ularning qo‘llaridan mohirlik bilan sirg‘alib chiqar va meni sudrab borardi. Uni oyoqda turolmaydigan darajada mast, deb o‘ylab qanchalik xato qilganimni tushunardim.$kitap$, 1120) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 10, $kitap$11-bob$kitap$, $kitap$Biroz xilvatroq ko‘chalarga kelganimizda sekinlashdi. Tez-tez va qattiq nafas olardi. Chuqur bir «uh!» tortdi, keyin menga o‘girildi:

«Qalay? Bu kechadan mamnunmisan? Ko‘ngling ochildimi? Oh, mening juda ko‘nglim ochildi, shunchalik, shunchalik ochildiki...»

Qah-qah otib kula boshladi. Birdan yo‘talga tutildi. Bo‘g‘ilib qoladigandek to‘lg‘anar, ko‘kragi silkinar, ammo qo‘limni qo‘yib yubormasdi. Biroz tinchigach:

«Nima bo‘lding? Ko‘rdingmi, o‘zingni shamollatding!» dedim.

Butun yuzi bilan kulib:

«Oh, shunchalik ko‘nglim ochildiki!...» dedi.

Hademay yig‘lab yuboradi, deb qo‘rqar, uni tezroq uyiga olib borib qo‘yishni bu safar men istardim.

Yo‘lning oxirlariga yaqin qadamlari chalkasha boshladi. Kuchi va irodasi uni tark etganga o‘xshardi. Holbuki sovuq havo meni butunlay ochib yuborgandi. Uni belidan ushlab olib borar, ora-sira oyoqlarini bosib olardim. Bir yo‘lakdan qarshi tomonga o‘tayotganimizda sal qoldi qor ustiga yumalab tushishimizga. Endi arang eshitiladigan ovozda chalkash so‘zlarni g‘o‘ldirardi. Avvaliga o‘zicha qo‘shiq aytishga urinyapti, deb o‘yladim, keyin menga murojaat qilayotganini tushunib, quloq soldim:

«Ha... Men shunaqaman-da...» derdi u. «Raif... Aziz Raif... Men shunaqaman-da... Aytmaganmidim?... Bir kunim bir kunimga to‘g‘ri kelmaydi, deb... Ammo g‘am chekishga hojat yo‘q... Hech narsaga hojat yo‘q... Sen juda yaxshi bolasan... Shubhasiz, sen yaxshi bolasan!...»

Birdan ho‘ngrab yig‘lay boshlar, keyin yana ming‘irlardi:

«Yo‘q, yo‘q, g‘am chekishga hojat yo‘q...»

Yarim soatdan keyin eshigi oldiga keldik. Orqasini zinaning devoriga suyab kutib turdi.

«Kalitlar qayerda?» deb so‘radim.

«Xafa bo‘lma, Raif... Mendan xafa bo‘lma!... Mana... cho‘ntagimda bo‘lishi kerak!»

Qo‘lini mo‘ynasining ichki tomonlariga suqib, uchta kalitdan iborat bir bog‘lamni uzatdi.

Eshikni ochdim, uni yuqoriga olib chiqish uchun o‘girilganimda sirg‘alib chiqdi va yugurib zinalardan chiqa boshladi.

«Yiqilasan!» dedim.

Hansirab javob berdi:

«Yo‘q... O‘zim chiqaman!»

Kalitlar menda bo‘lgani uchun ortidan bordim. Yuqori qavatlardan birida qorong‘ilikdan menga ovoz berdi:

«Shu yerdaman... Mana bu eshikni och!»

Paypaslab ochdim. Birga ichkari kirdik. Xonasida chiroqni yoqdi. Eski, ammo ancha yaxshi saqlangan jihozlar va chiroyli eman karavot birinchi qarashdayoq ko‘zga tashlanardi.

Xonaning o‘rtasida qimirlamay turardim. Mo‘yna paltosini yechib, bir chetga qo‘yarkan, menga bir stulni ko‘rsatib:

«O‘tirsang-chi!» dedi.

Keyin o‘zi karavotning chetiga omonatgina o‘tirdi. Katta tezlik bilan tuflilarini, paypoqlarini yechdi, ko‘ylagini boshidan sidirib, bir stulga tashladi va ko‘rpa ichiga kirdi.

O‘tirgan joyimdan turdim; hech narsa demay, unga qo‘limni uzatdim. Ilk bor ko‘rayotgan odamni tekshirayotgandek meni chamaladi, yuziga mast kulgi yoyildi. Ko‘zlarimni tushirdim. Yana qaraganimda, to‘shakda biroz qaddini ko‘targanini va ko‘zlarini, katta xavotir ichida bo‘lgandek, katta ochganini va ora-sira uyqudan uyg‘onishga urinayotgandek pirpiratayotganini ko‘rdim. Oq choyshablar ostidan chiqib turgan o‘ng yelkasi va qo‘li yuzi kabi so‘lg‘in va oq edi. Chap tirsagini yostiqqa tiragandi.

«Sovqotasan!» dedim.

Qo‘limni tez tortib, meni karavotining chetiga o‘tqazdi. Keyin yaqinlashdi, ikki qo‘limni birdan ushladi, yuzini kaftlarim ichiga joylashtirib:

«Oh, Raif», dedi, «demak, sen shunday ham bo‘la olar ekansan?.. Haqqing bor... Lekin nima qilay? Bilsang edi... Oh, bir bilsang edi...

Lekin ko‘nglimiz ochildi, to‘g‘rimi? Albatta... Yo‘q, yo‘q, bilaman! Qo‘llaringni tortma... Seni hech bunday ko‘rmagandim. Qanday chiroyli jiddiy bo‘la olasan! Lekin sababi nima?»

Boshimni ko‘tardim. To‘shakda tiz cho‘kib, yonimga o‘tirdi, qo‘llarini ikki yuzimga qo‘ydi:

«Menga qara!» dedi. «O‘ylayotganlaring to‘g‘ri emas... Buni senga isbotlayman... Aslida o‘zimga isbotlayman...

Nega bunday turibsan... Hali ham ishonmayapsanmi? Hali ham shubha qilyapsanmi?»

Ko‘zlarini yumdi. Boshining ichida u yoq-bu yoqqa qochib yuradigan va hech qo‘lga tushmaydigan bir narsani tutishga urinayotgandek bir kuch sarflar, peshonasi va qoshlarining orasi burishardi. Yalang‘och yelkalari titrayotganini ko‘rib, ko‘rpani tortdim, yelkasiga o‘radim va sirg‘alib tushmasin, deb qo‘lim bilan ushlab turdim.

Ko‘zlarini ochdi. Hayron-hayron jilmayib:

«Mana shunday... Sen ham kulyapsan, to‘g‘rimi?...» dedi, keyin so‘zini davom ettirolmay, xonaning bir burchagiga qaray boshladi.

Sochlari peshonasiga to‘kilgandi. Yondan tushayotgan chiroq nuri kipriklarining soyasini burnining ustki qismiga tushirardi. Pastki labi sekin-sekin titrardi. Yuzi shu lahzada rasmdagisidan ham, Arpie Madonnasidan ham go‘zal edi. Ko‘rpani ushlab turgan qo‘lim bilan uni o‘zimga tortdim.

Vujudi titrayotganini his qildim. Uzuq-uzuq nafas olib:

«Albatta... Albatta!» dedi. «Albatta sizni sevaman. Va juda sevaman... Boshqacha bo‘lishiga imkon bormi?.. Har holda sevaman... Shubhasiz sevaman. Lekin nega hayron bo‘lyapsiz? Boshqacha bo‘lishi mumkinmi?.. Boshqacha bo‘ladi, deb o‘ylaganmidingiz? Meni qanchalik ko‘p sevishingizni tushunyapman... Men ham sizni, shubhasiz, shunchalik ko‘p sevaman...»

Boshimni o‘ziga tortdi va butun yuzimni olovdek bo‘salarga ko‘mdi.

Ertalab uyg‘onganimda uning chuqur va bir maromdagi nafaslarini eshitdim. Qo‘lini boshi ostiga qo‘yib, menga orqasini o‘girib uxlardi. Sochlari oq yostiqqa to‘lqin-to‘lqin yoyilgandi. Og‘zi biroz ochiq edi va lablarining chetida juda ingichka tuklar bor edi. Nafas olgan sari burnining qanotlari qimirlar, og‘zi ustiga to‘kilgan bir necha tola soch ko‘tarilib, yana tushardi.

Boshimni yostiqqa qo‘ydim, ko‘zlarimni shiftga tikib kuta boshladim. Ichimda bir sabrsizlik bor edi. Uyg‘onganda menga qanday qarashini, menga nimalar deyishini o‘ylab qiziqar, ammo, sababini bilmay, uyg‘onishidan qo‘rqardim. Ichimda ko‘zlarimni ochar-ochmas topishni umid qilgan osoyishtalik va xotirjamlik yo‘q edi. Buning sababini hech tushuna olmasdim. Nega hamon, o‘zi haqidagi hukmni kutayotgan ayblanuvchi kabi, ichim titrardi? Undan yana nima istay olardim? Yana nima kutayotgandim? Barcha istaklarim so‘nggi chegarasigacha amalga oshmaganmidi?

Ichimda bo‘sh qolgan bir tomon borligini va bu bo‘shliq menga go‘yo moddiy bir ezilganlik berayotganini his qilardim. Nimadir yetishmasdi, ammo u nima edi? Uydan chiqqandan keyin biror narsani unutganini payqab to‘xtab qoladigan, ammo unutgani nima ekanini hech topa olmay, xotirasini va cho‘ntaklarini titkilaydigan, nihoyat umidini uzgach, xayoli orqada qolib, oldinga borishni istamaydigan qadamlar bilan yo‘lida davom etadigan odam kabi g‘amgin edim.

Bir muddatdan beri Mariyaning bir maromdagi nafas olishi to‘xtaganini payqadim, sekin boshimni ko‘tarib qaradim.

Ko‘zlarini noaniq bir nuqtaga tikib qarab turardi. Hech qimirlamagan, yuziga to‘kilgan sochlarini ham olib tashlamagandi. Men uni tomosha qilayotganimni bilsa ham, boshini burmay o‘sha noma’lum joyga qarashda davom etdi. Ko‘zini qirpmasdi. Ancha vaqtdan beri uyg‘oq ekanini tushundim va ichimdagi xavotirlar birdan kattalashganini, ko‘ksimni go‘yo ko‘rinmas bir halqa o‘rab, qisayotganini his qildim.

Bu barcha ma’nosiz hislarning, o‘rinsiz qo‘rquvlarning shu lahzada hech keragi yo‘qligini, hayotimning eng yorug‘ kunini vahimalar va yomon sezgilar bilan qoraytirishning sababsizligini o‘ylagan sari butunlay ichim siqilardi.

Boshini burmay so‘radi:

«Uyg‘ondingizmi?»

«Ha!.. Siz uyg‘onganingizga ko‘p bo‘ldimi?»

«Biroz avval!»

Ovozi menga yana jur’at berdi. Uzoq vaqtdan beri quloqlarimning eng shirin tanishi bo‘lgan va menda faqat yaxshi xotiralar uyg‘otadigan bu ovoz, birdan chiqib kelgan ishonchli do‘st kabi, ichimga yengillik olib kelgandi. Ammo bu ta’sir faqat bir lahza davom etdi. Menga «uyg‘ondingizmi?» degandi. To‘g‘ri, so‘nggi kunlarda bir-birimizga tasodifan goh «sen», goh «siz» deb murojaat qilardik. Ammo bu kechaning tongida menga shunday deyishi kerakmidi?

Balki hali uyqusi ochilmagandir.

To‘shakda menga tomon o‘girildi. Jilmayib turardi. Ammo bu uning har doimgi samimiy, yaqin tabassumi emasdi. Ko‘proq «Atlantik»dagi mijozlarga sarflaydiganlariga o‘xshardi.

«Turmaysanmi?» dedi.

«Turaman!... Sen-chi?»

«Bilmadim... O‘zimni unchalik yaxshi his qilmayapman. Biroz lohasman... Balki ichkilikdandir... Yelkam ham og‘riyapti...»

«Balki kecha kechqurun sovqotgandirsan!» dedim. «Yalang‘och ko‘chalarga chiqishning nima keragi bor edi?»

Yelkasini qisdi va yana orqasini o‘girdi.

Turdim, yuzimni yuvdim va tezda kiyindim. Uning yotgan joyidan ko‘z qiri bilan meni kuzatayotganini sezgandim.

Xonaning ichida siqiq bir havo bor edi. O‘zimcha hazil qilmoqchi bo‘ldim:

«Ikkovimizga ham bir jimlik cho‘kdi... Nima bo‘lyapti bizga? Chindan ham turmush qurgan odamlardek bir-birimizdan zerika boshladikmi?»

Nima demoqchi ekanimni tushunmagan ko‘zlar bilan yuzimga qaradi. Battarroq siqildim va jim qoldim. Keyin to‘shakka tomon yaqinlashdim: uni erkalash, oramizdagi muzlarni battarroq qotib qolmasdan sindirishni istardim. U ham qaddini rostladi, oyoqlarini pastga osiltirdi va yelkasiga yupqa kofta tashladi. Hamon yuzimga qarashda davom etardi. Holida yanada yaqinlashishimga to‘sqinlik qiladigan bir narsa bor edi. Nihoyat juda osoyishta ovozda:

«Nega siqilyapsan?» dedi. So‘lg‘in yuzini birdan o‘sha paytgacha hech ko‘rmagan bir pushtilik qopladi. Ko‘kragi sekin-sekin ko‘tarilib-tushib, davom etdi:

«Yana nima istaysan? Boshqa narsa istay olasanmi?.. Lekin men istayman... Ko‘p narsalarni istayman va hech birini qo‘lga kirita olmayman... Har bir choraga murojaat qildim; foydasi yo‘q... Sen endi mamnun bo‘lishing mumkin! Lekin men nima qilay?»

Boshi oldiga tushdi. Qo‘llari jonsizdek pastga osilib qoldi. Yalang oyoqlarining uchlari gilamga tegib turardi. Bosh barmog‘ini yuqoriga ko‘tarar, boshqa barmoqlarini pastga bukardi.

Bir stulni tortib, qarshisiga o‘tirdim. Qo‘llarini ushladim. Eng qimmatli xazinasini, hayotining sababini yo‘qotish arafasida turgan odam kabi, ovozim hayajondan titrab:

«Maria», dedim. «Maria! Mening Mo‘yna paltoli Madonnam! Birdan senga nima bo‘ldi? Senga nima qildim? Hech narsa so‘ramaslikka va’da bergandim. So‘zimning ustidan chiqmadimmi? Bir-birimizga har qachongidan ham yaqinroq bo‘lishimiz kerak bo‘lgan shu lahzada nimalar deyapsan?»

Boshini chayqab:

«Yo‘q, do‘stim, yo‘q!» dedi. «Bir-birimizga har qachongidan ham uzoqmiz! Chunki endi hech qanday umidim yo‘q. Bu so‘nggisi edi... Bir marta buni ham sinab ko‘ray, dedim. Balki shu yetishmayotgandir, deb o‘yladim. Lekin emas ekan... Ichimda hamon o‘sha bo‘shliq bor... Yanada kattalashgan holda... Nima qilaylik?.. Ayb senda emas... Senga oshiq emasman. Holbuki dunyoda senga oshiq bo‘lishim kerakligini, senga ham oshiq bo‘lmaganimdan keyin hech kimni seva olmasligimni, barcha umidlarimni tark etishim kerak bo‘lishini juda yaxshi bilaman... Lekin qo‘limda emas... Demak, men shunaqaman... Buni boricha qabul qilishdan boshqa chora yo‘q... Qanchalik istardim... Boshqacha bo‘lishni qanchalik istardim... Raif... Mening mehribon do‘stim... Boshqacha bo‘lishni sen qadar, hatto sendan ham ko‘proq istaganimga ishonching komil bo‘lsin... Nima qilay? Og‘zimda kecha kechqurungi ichkiliklarning achchiqligidan, yelkamda tobora kuchayib borayotgan og‘riqlardan boshqa hech narsani his qilmayapman.»

Bir muddat jim qoldi. Ko‘zlarini yumdi. Yuziga shirin bir yumshoqlik keldi. Bolaligiga oid bir ertak aytayotgandek shirin ovozda:

«Kecha kechqurun, ayniqsa bu yerga kelgandan keyin, bir lahza nimalarni umid qilgandim... Sehrli bir qo‘l tomonidan butunlay o‘zgartirilishimni, ruhimda kichkina qizchalar kabi beg‘ubor, ammo ayni paytda butun hayotimni qamrab oladigan darajada kuchli hayajonlarni his qilishimni, bugun ertalab uyqudan go‘yo boshqa bir dunyoga tug‘ilgandek uyg‘onishimni o‘ylagandim. Ammo haqiqat qanchalik boshqacha... Havo har doimgidek bulut; xonam sovuq... Yonimda hamma narsaga qaramay menga begona, butun yaqinligiga qaramay mendan ayri, mendan boshqa bir inson... Mushaklarimda charchoq va boshimda og‘riq...»

Yana to‘shagiga kirib, chalqancha cho‘zildi. Qo‘li bilan ko‘zlarini yopdi va davom etdi:

«Demak, odamlar bir-biriga faqat muayyan bir chegaragacha yaqinlasha olar ekanlar va undan keyin battarroq suqilish uchun qo‘yilgan har bir qadam battarroq uzoqlashtirar ekan. Sen bilan oramizdagi yaqinlashuvning chegarasi, oxiri bo‘lmasligini qanchalik istardim. Meni aslida bu umidning ham puchga chiqishi xafa qilyapti... Bundan keyin o‘zimizni aldashga hojat yo‘q... Endi avvalgidek ochiq-oydin gaplasha olmaymiz... Ikki sho‘x o‘rtoq kabi qo‘l ushlashib kezib yura olmaymiz... Bularni nega, nima uchun qurbon qildik? Hech nima uchun!.. Mavjud bo‘lmagan bir narsaga ega bo‘laylik, deb, mavjud bo‘lganlarini yo‘qotdik... Hammasi tugadimi? Unday deb o‘ylamayman. Ikkimiz ham bola emasligimizni bilaman. Faqat bir muddat dam olish va bir-birimizdan uzoq qolish kerak. Toki bir-birimizni yana ko‘rish ehtiyojini qattiq his qilgunimizcha... Qani, endi ket, Raif. Bu lahza kelganda men seni izlayman; balki yana do‘st bo‘lamiz va bu safar aqlliroq harakat qilamiz. Bir-birimizdan bera olganimizdan ortiq narsalarni kutmaymiz va so‘ramaymiz... Qani, endi ket... Shunchalik yolg‘iz qolgim kelyaptiki...»

Qo‘lini ko‘zlaridan olgandi. Yuzimga go‘yo yolvorib qarab turardi, qo‘lini uzatdi. Barmoqlarining uchidan ushladim va: «Xayr», dedim.

«Yo‘q, yo‘q, bunday bo‘lmaydi... Mendan xafa bo‘lib ketyapsiz... Men sizga nima qildim?» deb qichqirdi.

Osoyishta bo‘lish uchun dahshatli kuch sarflab:

«Xafa emasman, qayg‘uliman!» dedim.

«Men qayg‘uli emasmanmi? Meni ko‘rmayapsanmi?.. Bunday ketma... Kel!..»

Boshimni ko‘ksiga tortib, sochlarimni siladi. Yuzini yuzimga surdi:

«Menga bir marta kul, keyin ket!» dedi.

Kuldim va qo‘lim bilan yuzimni berkitib, tashqariga otildim.

Ko‘chada tasodifiy yura boshladim. Atrof xilvat, do‘konlarning ko‘pi yopiq edi. Janub tomonga ketayotgandim. Yonimdan bug‘langan oynalari bilan tramvaylar, avtobuslar o‘tardi. Yurdim... Yuzi qoraygan uylar, parket yo‘laklar boshlandi... Yo‘limda davom etdim... Terlaganim uchun paltomning oldini ochdim. Shaharning oxiriga yetgandim. Yana yurdim... Temir yo‘l ko‘priklari ostidan, muz bog‘lagan kanallar ustidan yurdim... Hamisha yurdim. Soatlab yurdim. Hech narsani o‘ylamasdim. Sovuqdan ko‘zlarimni qisar va yugurgandek tez qadamlar bilan ilgarilardim. Ikki tomonimda tekis ekilgan qarag‘ay o‘rmonlari bor edi. Ora-sira shoxlardan yerga «gup!» etib qor parchalari tushardi. Yonimdan velosipedli odamlar va uzoqdan yerni silkitib bir poyezd o‘tardi. Yurdim... O‘ng tomonda kattagina bir ko‘l va uning ustida konkida uchayotgan olomonni ko‘rdim. Daraxtlar orasiga burilib, o‘sha tomonga bordim. O‘rmonning har tomonida uzun, bir-biriga chalkashib ketgan chang‘i izlari bor edi. Atrofi tikanli sim bilan o‘ralgan to‘qayzorlarda jajji qarag‘ay ko‘chatlari ustlariga yuklangan qor bilan oq pelerinli bolalardek titrardi. Uzoqda ikki qavatli, yog‘och bir qishloq restorani bor edi. Ko‘l ustida kalta yubkali qizlar va pochalari bog‘langan yigitlar tinmay uchardi. Oyoqlaridan birini havoga ko‘tarar, turgan joylarida aylanar, qo‘l ushlashib oldindagi bir burun ortiga tomon uzoqlashardilar. Qizlarning rangli bo‘yin sharflari va yigitlarning sariq sochlari shamolda hilpirar, gavdalari bir maromdagi harakatlar bilan o‘ngga-chapga egilar, bo‘ylari goh cho‘zilib, goh qisqarayotgandek ko‘rinardi.

Bularning hammasiga e’tibor berardim. To‘pig‘imgacha qorga botib yurar va har narsaga e’tibor berardim. Qishloq restorani ortidan aylanib, narigi tomondagi daraxtlar ostiga bordim. Bu yerlarni ilgari ham bir marta ko‘rganimni eslar, ammo qachon kelganimni, bu yer qayer ekanini hech topa olmasdim. Restorandan bir necha yuz metr narida, balandroq bir joyda, bir nechta keksa daraxt bor edi. O‘sha yerda to‘xtadim. Ko‘l ustidagi olomonni yana tomosha qila boshladim.

Balki to‘rt soatdan beri yurayotgandim. Nega yo‘ldan ajralib bu yerga burilganimni, nega orqaga qaytmaganimni sezmasdim. Boshimning yonishi kamaygan, burnimning ildizida his qilgan chumoli o‘rmalashi o‘tib ketgandi. Faqat ichimda dahshatli bir bo‘shliq tuyg‘usi bor edi. Hayotimning eng to‘la, eng ma’noli, deb o‘ylagan bir davri birdan bo‘shab, butun ma’nosini yo‘qotgandi. Eng shirin orzularining ro‘yobga chiqqanini ko‘rgan tushdan achchiq haqiqatga uyg‘ongan odam kabi ichim tortilardi. Undan chindan ham xafa emasdim; aslo jahlim chiqmasdi. Faqat qayg‘uli edim. «Bunday bo‘lmasligi kerak edi», derdim. Demak, meni hech seva olmas ekan. Haqqi bor edi. Meni hayotimda hech, hech kim sevmagandi. Aslida ayollar juda g‘alati maxluqlar edi. Barcha xotiralarimni yig‘ib bir hukm chiqarmoqchi bo‘lganimda, ayollar hech qachon chindan seva olmaydi, degan xulosaga kelardim. Ayol seva oladigan paytda sevmaydi, faqat qondirilmagan istaklardan iztirob chekadi, sindirilgan menligini tuzatmoqchi bo‘ladi, qo‘ldan boy berilgan imkoniyatlarga kuyadi va bular unga ishq qiyofasida ko‘rinadi. Ammo shunday o‘ylash bilan Mariyaga nisbatan nohaqlik qilayotganimni tezda tushundim. Uni, hamma narsaga qaramay, bu toifadagi maxluq deb hisoblay olmasdim. Keyin uning ham qanchalik iztirob chekayotganini ko‘rgandim. Faqat menga achingani uchun bunchalik qayg‘urishi mumkin emasdi. U ham izlagan va topa olmagan bir narsaga kuyardi. Ammo u nima edi? Menda, to‘g‘rirog‘i, oramizdagi munosabatda yetishmayotgan narsa nima edi?

Bir ayol bizga hamma narsasini berdi, deb o‘ylagan lahzamizda uning haqiqatda bizga hech narsa bermaganini ko‘rish, bizga eng yaqin, deb o‘ylagan paytimizda bizdan barcha masofalarning narigi tomonidagidek uzoq ekanini tan olishga majbur bo‘lish achchiq narsa.

Bunday bo‘lmasligi kerak edi. Ammo Mariyaning o‘zi aytganidek, qiladigan ish yo‘q edi; ayniqsa men tomonimdan...

Uning menga bunday qilishga nima haqqi bor edi? Yillardan beri bo‘shlig‘ini aniq ko‘rmay, u yoq-bu yoq qilib bir umr kechirgan, odamlardan qochsam ham, buni tabiatimning g‘alatiligiga yo‘yib, sudralib yurgandim, ammo meni mamnun qiladigan hayot haqida ham bir tasavvurim yo‘q edi. Yolg‘izligimni his qilar va qayg‘urardim, ammo bundan qutulish mumkin bo‘lishini umid qilmasdim. Maria, to‘g‘rirog‘i uning rasmi qarshimga chiqqanida, shu holda edim. U meni birdan jim va qorong‘i dunyomdan ajratib, yorug‘likka va chindan yashashga olib borgandi. Ruhim borligini faqat o‘shanda payqagandim. Endi esa qanday kelgan bo‘lsa shunday sababsiz va to‘satdan chekinib ketayotgandi. Ammo men uchun bundan keyin eski uyquga qaytishning imkoni yo‘q edi. Yashagan muddatim davomida turli-tuman joylarni kezaman, tilini biladigan va bilmaydigan odamlar bilan tanishaman va hamma joyda, hammada uni, Maria Puderni, Mo‘yna paltoli Madonnani izlayman. Uni topa olmasligimni hozirdanoq bilardim. Ammo izlamaslik qo‘limda bo‘lmaydi. U meni butun umrim davomida bir noma’lumni, mavjud bo‘lmagan bir narsani izlashga mahkum qilayotgandi. Bunday qilmasligi kerak edi...

Oldimdagi yillar menga chidab bo‘lmaydigan darajada g‘amgin ko‘rinardi. Bu yukni ko‘tarish uchun bir sabab topa olmasdim. Aynan o‘ylarim shu yerga yetganda ko‘zlarimdan bir parda sidirilgandek bo‘ldi. Turgan joyim qayer ekanini esladim. Bu ko‘l Vanzee edi. Bir kuni Maria Puder bilan Potsdamga, Ikkinchi Fridrixning «G‘amsiz» saroyi parkini ko‘rgani ketayotganimizda u poyezd derazasidan bu yerni ko‘rsatgan, men hozir turgan daraxtlar ostida yuz yildan ko‘proq vaqt oldin baxtsiz nemis shoiri Kleyst sevgilisi bilan birga o‘z joniga qasd qilganini aytgandi.

Meni bu yerga olib kelgan nima edi? Tasodifiy yurib ketayotganimda ko‘zim bu tomonlarga tushganda nega darhol burilgandim? Hatto nega uydan chiqar-chiqmas bu yo‘nalishni tutib, kelishib qo‘ygandek bu yerga kelgandim? Dunyoda eng ishongan maxluqimdan ajralgandan va uning ikki inson bir-biriga faqat muayyan bir chegaragacha yaqinlasha olishi haqidagi so‘zlarini tinglagandan keyin, o‘limga ham birga ketgan bu odamlarning hayotdan ajralgan joyiga kelish bilan unga bir xil javob bergan bo‘layotgandimmi? Yoki faqat o‘zimni ishontirmoqchi, dunyoda yarim yo‘lda qolmaydigan muhabbatlar ham bo‘lishi mumkinligini eslamoqchi bo‘lgandimmi? Bilmayman. Hatto bularni o‘shanda o‘ylagan-o‘ylamaganimni ham aniq belgilay olmayman. Ammo turgan joyim birdan oyoqlarim ostini kuydira boshlagandi! Ayolning ko‘ksida va erkakning boshida bittadan to‘pponcha o‘qi bilan yonma-yon cho‘zilib yotganlarini ko‘rgandek bo‘lardim. Maysalar orasidan ilonizi oqib, kichkina ko‘lmak bo‘lib birlashgan qonlarini bosib turgandek tuyulardim. Taqdirlari kabi qonlari ham bir-biriga qo‘shilib ketgandi. Va mana shu yerda, bir necha qadam narida yotishardi. Hamon birga edilar... Kelgan yo‘limdan orqaga qarab yugura boshladim...

Pastdan, ko‘l ustidan qah-qahalar kelardi. Bir-birini belidan ushlagan juftliklar, go‘yo cheksiz-chegarasiz safarga chiqqandek, tinmay aylanib yurardi. Restoranning har zamonda ochiladigan eshigidan tashqariga musiqa ovozi va oyoq dupuri taralardi. Uchishdan charchaganlar qiyalikka tirmashib, restoran tomonga ketishar, har holda grog ichib isinish va biroz raqs tushishni istashardi.

Ko‘ngil ochishardi. Yashashardi. Va men boshimning ichiga va faqat o‘z ruhimga yopilib olish bilan ulardan ustun emas, pastda ekanimni tushunardim. Shu paytgacha o‘ylaganimdek, olomondan ajralib turish o‘ziga xoslik, ortiqchalik emas, nuqson ekanini his qilardim. Bu odamlar dunyoda qanday yashash kerak bo‘lsa, shunday yashashar, vazifalarini bajarishar, hayotga nimadir qo‘shishardi. Men kim edim? Ruhim yog‘och qurti kabi meni kemirishdan boshqa nima qilardi? Mana bu daraxtlar, ularning shoxlari va etaklarini qoplagan qorlar, mana bu yog‘och bino, mana bu grammofon, mana bu ko‘l va uning ustidagi muz qatlami va nihoyat bu xilma-xil odamlar hayot ularga bergan bir ishni qilish bilan band edilar. Har bir harakatlarining ma’nosi bor edi, birinchi qarashda ko‘zga ko‘rinmaydigan bir ma’nosi. Men esa o‘qidan chiqib, bo‘shliqda yumalab yurgan arava g‘ildiragi kabi chayqalar va bu holimdan o‘zimga imtiyozlar chiqarishga urinardim. Shubhasiz, dunyoning eng keraksiz odami edim. Hayot meni yo‘qotish bilan hech narsa boy bermasdi. Hech kim mendan biror narsa kutmas, men ham hech kimdan biror narsa kutmasdim.$kitap$, 1118) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 11, $kitap$12-bob$kitap$, $kitap$Mana shu lahzadan boshlab menda hayotimning yo‘nalishini belgilab bergan o‘zgarish boshlandi. Keraksizligimga, foydasizligimga shu lahzadan boshlab ishondim. Ora-sira hayotga yana qaytgandek bo‘lgan, yashayapman, deb o‘ylagan paytlarim ham bo‘ldi. Hatto bularni o‘ylagandan bir necha kun keyin butunlay yangi bir vaziyat meni bir muddatga ta’siri ostiga oldi va ovutdi. Ammo ruhimning eng chuqur bir burchagida mana shu ishonch — yer yuzi menga muhtoj emas, degan ishonch — hamisha o‘rnashib qoldi. Hech bir harakatim uning ta’siridan qutula olmadi; va bugun ham, oradan shuncha uzoq yillar o‘tgan bo‘lsa-da, hamma narsani, ayniqsa jur’atimni butunlay sindirib, meni atrofimdan butunlay uzoqlashtirgan o‘sha lahzaning barcha tafsilotlarini eslayman; o‘shanda o‘zim haqimda chiqargan hukmlarimda xato qilmaganimni ko‘raman...

Yugura-yugura asfalt yo‘lga chiqdim va Berlinga tomon yura boshladim. Kecha kechqurundan beri hech narsa yemagandim, ammo me’damda ochlikdan ko‘ra ko‘proq bir xil ko‘ngil aynishini his qilardim. Oyoqlarimda charchoq emas, gavdamga tomon yoyiladigan bir taranglik bor edi. Bu safar sekin-sekin va o‘yga cho‘mib borardim. Shaharga yaqinlashgan sari umidsizligim ortardi. Bundan keyingi kunlarim undan ayri o‘tishini hech qabul qila olmas, bu ehtimolni jiddiylikdan uzoq, kulgili, imkonsiz deb bilardim... Hech qachon boshimni egib, yolvorgani bora olmasdim. Bunday narsa ham qo‘limdan kelmasdi, ham foydasi bo‘lmasdi... Bolaligimda qurgan xayollarimga o‘xshash, ammo ularga nisbatan yanada telbaroq, yanada bema’niroq va yanada qonliroq narsalarni tasavvur qilardim: kechasi, aynan u «Atlantik»da nomer ko‘rsatayotgan paytlarda uni telefonga chaqirtirib, bezovta qilganim uchun kechirim so‘ragandan keyin qisqagina xayrlashib, mikrofon oldida boshimga o‘q uzish qanday yaxshi bo‘lardi! Bu dahshatli tovushni eshitib, avval nima bo‘lganini tushunmay bir muddat turib qolar, keyin telbadek «Raif! Raif!» deb qichqirib, mendan javob olishga urinar edi. Yerda so‘nggi nafasimni chiqarayotganimda, ehtimol, bu tovushlarni ham eshitar va jilmayib o‘lardim. Qayerdan qo‘ng‘iroq qilganimni bilmagani uchun ilojsizlik ichida tipirchilar, politsiyaga xabar bera olmas va ertasi kuni qo‘llari qaltirab gazetalarni varaqlab, siri ochilmagan bu fojia haqidagi tafsilotlarni o‘qiyotganda yuragi pushaymonlik va umidsizlik ichida tipirchilar, umrining oxirigacha meni unuta olmasligini, o‘zimni qon bilan uning xotirasiga bog‘lab qo‘yganimni tushunardi.

Shaharga yaqinlashib qolgandim. Yana o‘sha ko‘priklarning ostidan va ustidan o‘tdim. Kech kira boshlagandi. Qayoqqa ketayotganimni bilmasdim. Kichkina bir bog‘ga kirib o‘tirdim. Ko‘zlarim yonardi. Boshimni orqaga tashlab, osmonga qaradim. Qorlar oyoqlarimni muzlatardi. Shunga qaramay soatlab o‘tirdim. Vujudimga g‘alati bir karaxtlik yoyildi. Shu yerda muzlab qolish va ertasi kuni jimgina bir joyga ko‘mila qolish... Maria kunlar o‘tib, tasodifan buni eshitganda nima qilardi? Yuzi qanday tus olardi? Qilgan barcha ishlaridan qanday pushaymon bo‘lardi?

O‘ylarim hamisha uning atrofida aylanardi. Turdim va yana yo‘lga tushdim. Shaharning o‘rtalariga yetish uchun yana soatlab yurishim kerak edi. Yo‘lda o‘zimcha ming‘irlay boshladim. Hamisha unga murojaat qilardim. Tanishgan dastlabki kunlarimizdagidek ming xil go‘zal, jozibali, ishontiruvchi fikrlar boshimga yopirilib kelardi. Bu so‘zlar unga ta’sir qilmasligi, fikrini o‘zgartirmasligi mumkin emasdi. Ko‘zlarim yoshlanib va ovozim titrab, unga oramizdagi yaqinlikni, ikki insonning bir-birini topishi shunchalik qiyin bo‘lgan bu dunyoda bizning mana shunday ma’nosiz sabablar bilan ajralishimizning imkonsizligini so‘zlab berardim... Men kabi hamisha osoyishta, hamma narsani qabul qilishga tayyor odamning birdan jo‘shib ketishi unga avvaliga g‘alati ko‘rinar, keyin sekin-sekin qo‘llarimni ushlab jilmayar va: «Haqqing bor!» derdi.

Ha... Uni ko‘rish va bularning hammasini so‘zlab berish kerak edi. Ertalab men shunchalik oson qabul qilgan dahshatli qarorni o‘zgartirishi kerak edi... O‘zgartirardi ham. Hatto, balki mening deyarli hech e’tiroz bildirmay uyidan chiqib ketganimdan hayron qolgan, xafa bo‘lgandir. Uni darhol, shu bugun kechqurun ko‘rishim kerak edi.

Soat o‘n birgacha kezib yurdim va kechasi «Atlantik» oldida goh pastga, goh yuqoriga yurib, uni kuta boshladim. Ammo kelmadi. Nihoyat eshikda turgan zarhal kiyimli odamdan so‘radim: «Bilmadim, bugun kechqurun kelmadi!» dedi. O‘shanda kasalligi kuchaygan bo‘lsa kerak, deb taxmin qildim. Yugura-yugura uyining oldigacha bordim. Derazasida chiroq yo‘q edi. Har holda uxlayotgandi. Bezovta qilish to‘g‘ri bo‘lmaydi, deb o‘ylab, pansionga qaytdim.

Uch kun ketma-ket xuddi shunday uni yo‘lda kutdim, keyin eshigi oldiga bordim, qorong‘i derazalariga qaradim va hech narsa qilishga jur’at etolmay qaytdim. Har kuni xonamda o‘tirib, kitob o‘qishga urinardim. Bitta harfini ham sezmay sahifalarni varaqlar, ba’zan diqqat qilishga ahd qilib, boshidan boshlar, ammo bir necha satrdan keyin yana xayolim boshqa joylarda kezib yurganini ko‘rardim. Kunduzlari voqealarni boricha qabul qilar, uning qarori qat’iy ekanini, oradan biroz vaqt o‘tishini kutishdan boshqa hech narsa qila olmasligimni tushunardim. Ammo kech kirishi bilan xayolim ishga tushar, isitmali bemor kabi menga bo‘lmaydigan narsalarni o‘ylatardi. Nihoyat kunduzgi barcha qarorlarimning aksicha, kech vaqtda uydan otilib chiqar, u o‘tadigan yo‘llarda va uyining atrofida kezardim. Endi zarhal kiyimli eshik og‘asidan so‘rashga uyalganim uchun uzoqdan qarash bilan cheklanardim. Shu tarzda besh kun o‘tdi. Uni har kecha avvalgidan ham yaqinroq holda tushimda ko‘rdim.

Beshinchi kuni uning yana ishiga bormaganini tushunib, bir restorandan «Atlantik»ga qo‘ng‘iroq qildim va Maria Puderni so‘radim. Kasal bo‘lgani uchun bir necha kundan beri kelmayotganini aytishdi. Demak, chindan ham shunchalik kasal ekan. Bundan shubha qilayotgandimmi? Nega uning kasalligiga ishonish uchun shunday tasdiq kutgandim? Mendan qochish uchun ishga boradigan soatlarini o‘zgartirmasdi yoki eshik og‘alariga ko‘rsatma berib, meni haydatmasdi-ku!... Uyquda bo‘lsa ham uyg‘otishga qaror qilib, uyi yo‘lini tutdim. Munosabatimiz chegarasi, hamma narsaga qaramay, menga shunday qilish huquqini beradigan darajada keng edi. Bir mastlik kechasining tongidagi sahnaga bunchalik qiymat berish to‘g‘ri bo‘lishi mumkin emasdi.

Zinalardan hansirab chiqdim va ikkilanib voz kechmaslik uchun darhol qo‘limni qo‘ng‘iroqqa olib bordim, qisqagina bosdim va kutdim. Ichkarida hech qanday harakat bo‘lmadi. Shundan keyin yana bir necha marta uzoq-uzoq bosdim. Kutgan oyoq tovushim eshitilmadi. Faqat qarshi tomondagi xonadonning eshigi qiya ochildi, uyqusi qochmagan bir xizmatkor qiz:

«Nima kerak?» deb so‘radi.

«Bu yerda yashaydigan kishi!»

Yuzimga diqqat bilan qaragach, ters qiyofada:

«U yerda hech kim yo‘q!» dedi. Yuragim hapqirib ketdi:

«Boshqa joyga ko‘chib ketishdimi?»

Sarosimam va hayajonim qarshimdagini biroz yumshatganga o‘xshardi, boshini chayqab javob berdi:

«Yo‘q, onasi hali Pragdan kelmadi. O‘zi ham kasal bo‘lib qoldi, qaraydigan hech kimi bo‘lmagani uchun kasallik kassasining doktori kasalxonaga yotqizdirdi!»

Bularni aytgan qizga qarab yugurdim:

«Kasalligi nima? Og‘irmi? Qaysi kasalxonaga olib ketishdi? Qachon?..»

Savollarimning hujumi qarshisida dovdirab qolgan xizmatkor qiz bir qadam orqaga chekindi va:

«Baqirmang, uy ahlini uyg‘otib yuborasiz... Ikki kun oldin olib ketishdi; shekilli, Sharitega olib borishdi!» dedi.

«Kasalligi-chi?»

«Bilmayman!»

Ortimdan hayratlanib qarab qolgan xizmatkor qizga rahmat ham aytmay, zinalardan to‘rttalab sakrab tushdim. Birinchi uchragan politsiyachidan Sharite deb ataladigan bu kasalxona qayerdaligini bilib oldim. Nima maqsadda ekanini bilmay, u yerga bordim. Yuzlab metr uzunlikdagi katta, tosh bino ichimni titratib yubordi. Ammo men hech ikkilanmay katta eshikka bordim va eshik og‘asini xonasidan chiqardim.

Yarim tundan keyin kelgan va bu dahshatli sovuqda uni bezovta qilgan tashrifchiga nisbatan, ehtimol, munosib bo‘lganidan ham biroz ko‘proq nazokat ko‘rsatgan eshik og‘asining menga bera oladigan hech qanday ma’lumoti yo‘q edi. Na bunday ayol kelganidan, na kasalligidan, na qayerga yotqizilganidan xabari bor edi. Har bir savolimga, ensasi qotgan bo‘lsa ham jilmayishga urinib: «Ertaga soat to‘qqizda keling, bilib olasiz!» deb javob qaytarardi.

Maria Puderni qanchalik sevishimni va unga qanday telbalarcha bog‘langanimni tongga qadar baland tosh devorlar atrofida aylanib, hamisha uni o‘ylagan o‘sha kechada to‘la ma’noda tushundim. Ko‘plaridan tashqariga xira va sariq yorug‘lik tushib turgan derazalarga qarar, u qaysi birida ekanini taxmin qilishga urinar; yonida bo‘lish, unga xizmat qilish, qo‘llarim bilan peshonasining terlarini artish uchun qarshi turib bo‘lmaydigan bir istak his qilardim.

Shu kechada tushundimki, bir inson boshqa bir insonga ba’zan hayotga bog‘langanidan ham kuchliroq rishtalar bilan bog‘lanishi mumkin ekan. Yana shu kechada tushundimki, uni yo‘qotgandan keyin men dunyoda faqat puch yong‘oq kabi yumalab, sudralib yura olaman.

Shamol qorlarni bir devordan ikkinchisiga sovurar va ko‘zlarimga to‘ldirardi. Ko‘chalarda hech kim yo‘q edi. Ora-sira oq bir avtomobil kasalxona eshigidan ichkari kirar, biroz keyin yana chiqardi. Bir politsiyachi ikkinchi marta yonimdan o‘tayotib, menga tik-tik qaradi va uchinchi marta bu yerlarda nega aylanib yurganimni so‘radi. Ichkarida bemorim borligini aytganimda, borib dam olishimni va ertaga kelishimni maslahat berdi; ammo shundan keyingi duch kelishlarida holimga achinadigan bir sukut bilan yonimdan o‘tib ketaverdi.

Atrof yorisha boshlagach, ko‘chalar sekin-sekin jonlandi. Biroz o‘tib kasalxonaning ko‘plab eshiklaridan kirib-chiqadigan oq avtomobillar ko‘paydi. Soat roppa-rosa to‘qqizda, tashrif kuni bo‘lmasa ham, navbatchi doktordan bemorni ko‘rishga ruxsat oldim. Har holda yuzimning parishon ifodasi men uchun bu istisno qilinishiga sabab bo‘lgandi.

Maria Puder bir kishilik xonada edi. Yonimda kelgan hamshira ichkarida uzoq qolmasligimni, bemorning charchashi to‘g‘ri emasligini aytdi. Kasallik plevrit edi. Lekin doktor uni unchalik xavfli deb bilmasdi. Maria boshini burib meni ko‘rgach, darhol jilmaydi. Ammo yuzi birdan o‘zgarib, xavotirli tus oldi. Hamshira xonadan chiqib, bizni yolg‘iz qoldirar-qoldirmas:

«Senga nima bo‘ldi, Raif?» deb so‘radi.

Ovozi hech o‘zgarmagandi. Faqat rangining so‘lg‘inligi sarg‘ish tus olgandi. Yoniga yaqinlashib:

«Senga nima bo‘ldi? Qara, ko‘rdingmi?» dedim.

«Hech narsa... Har holda o‘tib ketadi... Lekin sen juda holsiz ko‘rinyapsan!»

«Kasal ekaningni kecha kechasi «Atlantik»dan bildim. Uyga bordim, qarshi xonadonning xizmatkori bu yerga olib kelishganini aytdi. Kechasi ichkariga qo‘yishmadi, men ham tongni kutdim!»

«Qayerda?»

«Shu yerda... Kasalxona atrofida!»

Ko‘zlarini ustimda kezdirdi. G‘oyat jiddiy edi. Nimadir aytmoqchi bo‘lgandek harakat qildi, keyin voz kechdi.

Hamshira eshikni qiya ochdi. Bemor bilan xayrlashdim. Boshini qimirlatdi, ammo jilmaymadi.

Maria Puder kasalxonada yigirma besh kun yotdi. Balki ko‘proq ushlab turishardi, ammo u doktorlarga bu yerda zerikkanini, uyda ham o‘ziga yaxshi qarashlarini aytdi. Uzundan-uzoq tavsiyalar va dasta-dasta retseptlar bilan qorli bir kunda kasalxonadan chiqib, uyiga keldi. Men bu yigirma besh kun ichida nima qilganimni hozir unchalik eslamayman. Shekilli, uni borib ko‘rgan, bosh tomonida turib, terlagan yuzini, ora-sira chetga sirg‘aladigan ko‘zlarini va katta qiyinchilik bilan nafas oladigan ko‘kragini tomosha qilgan paytlarimdan tashqari hech narsa qilmadim. Hatto yashamadim ham; chunki yashaganimda, hozir esimda bu kunlarga oid hech bo‘lmasa kichkinagina bir xotira bo‘lardi. Faqat uning yonida bo‘lganimda ichimni dahshatli bir qo‘rquv — uni yo‘qotish qo‘rquvi — qamrab olardi. To‘shakning chetidan chiqib turgan barmoqlari, choyshabning oxirini ko‘tarib turgan oyoqlari hozirdanoq o‘lik tusini olgandi. Hatto yuzi, lablari va kulgisi ham bu dahshatli o‘zgarishga bo‘ysunish uchun kichkina bir fursat, bir lahzani kutib turgandek edi... O‘shanda men nima qilardim? Ha, osoyishtaligimni saqlab, uning so‘nggi ishlari bilan shug‘ullanardim, qabrining joyini tanlardim, shu paytda Pragdan qaytib kelgan bo‘ladigan onasiga tasalli berardim va nihoyat uni bir necha kishi bilan birga bir chuqurga qo‘yardim. Hamma bilan birga u yerdan ketardim, bir muddatdan keyin yashirincha qabr boshiga kelib, u bilan yolg‘iz qolardim. Va mana hamma narsa shu lahzada boshlanardi. Uni aslida shu lahzadan boshlab yo‘qotgan bo‘lardim. O‘shanda nima qilardim? Shu yergacha hamma narsani butun tafsilotlari bilan o‘ylar, ammo undan keyingisini aslo tasavvur qila olmasdim. Ha, uni tuproq ostiga qo‘ygandan va qabri boshidagilar tarqalib, u bilan yolg‘iz qolgandan keyin nima qila olardim?... Shu lahzada unga oid barcha ishlar tugagan bo‘lishini hisobga olsak, mening yer yuzida bo‘lishimchalik kulgili, sababsiz narsa bo‘lishi mumkin emasdi... Butun ruhim dahshatli bir bo‘shliq holida edi. Tuzala boshlagandan keyin bir kuni menga:

«Doktorlar bilan gaplash, endi meni chiqarishsin», dedi. Keyin oddiy bir narsadek g‘o‘ldiradi:

«Menga sen yaxshiroq qaraysan!»

Javob bermay, tashqariga otilib chiqdim. Mutaxassis yana bir necha kun qolishini istardi. Rozi bo‘ldik. Nihoyat yigirma beshinchi kuni uni mo‘ynasiga o‘rab, qo‘ltig‘idan olib, zinalardan tushirdim. Taksida uyiga olib keldim, yuqoriga olib chiqayotganimda haydovchi ham bir qo‘lidan ushlab yordam berdi; shunga qaramay, uni yechintirib to‘shagiga yotqizganimda holdan toygan edi.

Shu lahzadan boshlab unga chindan ham faqat men qaradim. Keksaroq bir ayol tushgacha kelib uyni tozalar, katta koshinli pechkani yoqar, bir idish bemor ovqati pishirardi. Barcha qistashlarimga qaramay, Maria onasini chaqirishga rozi bo‘lmadi. Qo‘li qaltirab-qaltirab: «Yaxshiman, sen o‘zingni bil va qishni o‘sha yerda o‘tkaz!» deb xatlar yozardi.

«U kelsa, menga yordami tegmaydi, chunki o‘zi yordamga muhtoj... Bekorga xafa bo‘ladi, meni ham xafa qiladi!» derdi. Keyin yana o‘sha ahamiyat bermaydigan ohangida g‘o‘ldirardi:

«Mana sen menga qarayapsan-ku! Yoki charchadingmi, bezor bo‘ldingmi?»

Ammo buni aytarkan, jilmaymas, hazillashmasdi. Aslida kasalligidan beri deyarli hech kulmagandi. Faqat uni kasalxonada ko‘rgan birinchi kunim meni tabassum bilan kutib olgan, shundan keyin qaysar bir jiddiylikni saqlagandi. Biror narsani iltimos qilarkan, minnatdorchilik bildirarkan, biror masala ustida gaplasharkan, hamisha jiddiy va o‘ychan edi. Kechalari kech vaqtgacha bosh tomonida kutar, ertalab erta kelardim. Keyinroq boshqa xonalardan kattagina bir divan va onasining choyshablarini olib kelib, bir xonada yota boshladim. Yangi yil kunining tongida oramizda bo‘lgan voqea, to‘g‘rirog‘i, buni voqea deyish joiz emasdi, o‘sha kichkina suhbat bir so‘z bilan ham eslatilmagandi. Hamma narsa — mening kasalxonaga tashriflarim, uni olib uyiga keltirishim, bu yerdagi hayotimiz — ustida gaplashishga hojat qolmaydigan darajada tabiiy deb qabul qilinardi. Bu masalalar haqida eng kichik bir ishoradan ham ikkovimiz qochardik. Ammo uning nimalarnidir o‘ylayotgani aniq edi. Xonada qandaydir ishlar bilan ovora bo‘lib yurganimda, unga baland ovozda kitob o‘qiyotganimda, ko‘zlari tinmay meni kuzatayotganini, charchamay ustimda to‘xtab qolayotganini his qilardim. Menda nimanidir izlayotgandek edi. Bir kuni kechqurun stol chirog‘i yorug‘ida unga Yakob Vassermanning «Hech o‘pilmagan og‘iz» degan uzun bir hikoyasini o‘qiyotgandim. Unda hayotida hech kim tomonidan sevilmagan va o‘ziga ham e’tirof etmagan holda bir ishq, bir inson muhabbatini kutib qarigan bir muallim haqida so‘z borardi. Bechora odamning ruhiy yolg‘izligi, faqat o‘z ichida tug‘iladigan va hech kim tomonidan sezilmay yana tezda o‘ladigan umidlari usta qalam bilan tasvirlangandi. Hikoya tugagach, Maria uzoq vaqt ko‘zlarini yumib jim qoldi. Keyin menga o‘girildi, loqayd ovozda:

«Yangi yildan keyin bir-birimizni ko‘rmagan kunlarimizda nima qilganingni aytib bermading!» dedi.

«Hech narsa qilmadim!» deb javob berdim.

«Rostdanmi?»

«Bilmadim...»

Yana sukut bo‘ldi. Ilk bor bu mavzuga tegayotgandi. Lekin men hayron bo‘lmagandim. Hatto bu savolni uzoq vaqtdan beri kutib yurganimni payqadim. Ammo javob berish o‘rniga unga ovqatini yedirdim. Keyin ustini yaxshilab yopdim, yana bosh tomoniga o‘tirdim va:

«Biror narsa o‘qib beraymi?» dedim.

«O‘zing bilasan!»

Ovqatdan keyin iloji boricha zerikarli narsalar o‘qib, uni uxlatishni odat qilgandim. Bir lahza ikkilandim:

«Istasang, Yangi yildan keyin o‘tgan besh kunda nimalar qilganimni aytib beray, tezroq uxlab qolasan!» dedim.

Bu hazilimga kulmadi; javob ham bermadi; faqat «Ayt» degandek boshini qimirlatdi. Sekin-sekin, xotiramni yig‘ish uchun ora-sira to‘xtab, boshladim. Uydan qanday chiqqanimni, qayerlarga borganimni, Vanzeeda ko‘rganlarim va o‘ylaganlarimni, kechalari qanday qilib u o‘tadigan yo‘lda va keyin uyi atrofida kezganimni, nihoyat oxirgi kechqurun kasalxonada ekanini eshitgach, qanday u yerga yugurganimni va tongga qadar tashqarida kutganimni so‘zlab berdim. Ovozim g‘oyat osoyishta edi. Go‘yo boshqa birovga oid voqealarni hikoya qilayotgandek hayajonsiz edim. Tafsilotlar ustida to‘xtalar, ichimdan o‘tganlarni birma-bir eslab, tahlil qilishga urinib, o‘rtaga to‘kardim. U ham hech qimirlamasdi. Ko‘zlarini yumgandi. Uxlab qolgan deb o‘ylatadigan darajada harakatsiz edi. Shunga qaramay men davom etardim. Bularning hammasini ko‘proq o‘zimga takrorlayotgandek edim. Mohiyatini hali o‘zim ham tushuna olmagan ba’zi hislarimni boricha aytar, ular ustida bahslashar, bir natijaga kelmay boshqa narsalarga o‘tardim. Faqat bir marta, telefonda u bilan xayrlashmoqchi bo‘lganimni aytayotganimda, ko‘zlarini ochdi, yuzimga diqqat bilan qaradi, yana yumdi. Chehrasining hech bir chizig‘i qimirlamasdi.

Hech narsani yashirmas, bunga hojat ko‘rmasdim. Chunki hech qanday maqsadim yo‘q edi. Ichida yashagan voqealarim menga oradan uzoq yillar o‘tgan xotiralardek begona tuyulardi. Ular bilan oramda bir masofa paydo bo‘lgandi. Shuning uchun ham o‘zim haqimdagi, ham u haqidagi hukmlarimda har qanday yashirin fikr va hisob-kitobdan uzoq, go‘yo shafqatsiz edim. Uni yo‘llarda kutgan kechalarimda boshimga yopirilib kelgan uyum-uyum ishontiruvchi jumlalardan hech biri xayolimga kelmas va men ularni izlamasdim. Ichimda oddiy bir «hikoya qilish ehtiyoji»dan boshqa hech qanday qiziqish yo‘q edi. Voqealarni menga nisbatan emas, o‘z ahamiyati nuqtai nazaridan baholardim. Va u eng kichik bir harakat ham qilmasa-da, meni butun diqqati bilan tinglardi.

Buni juda yaxshi his qilardim. Kasalxonada bosh tomonida uni tomosha qilarkanman nimalarni o‘ylaganimni, uni qanday qilib o‘lik holda tasavvur qilganimni aytayotganimda, bir necha marta ko‘zlarini pirpiratdi... Bor-yo‘g‘i shu...

So‘zlarimni tugatgach, jim qoldim. U ham jim qoldi. Balki o‘n daqiqa shunday qoldik. Nihoyat boshini menga burdi, ko‘zlarini ochdi, uzoq vaqtdan beri ilk bor arang sezilar-sezilmas jilmaydi (yoki menga shunday tuyuldi) va juda osoyishta ovozda:

«Endi uxlamaymizmi?» dedi.

O‘rnimdan turdim; yotadigan joyimni tuzatdim; yechindim va chiroqni o‘chirdim; ammo kech vaqtgacha uxlay olmadim. Uning ham uyg‘oq ekanini nafasi eshitilmayotganidan bilardim. Sekin-sekin ko‘zlarimga og‘irlik cho‘ksa ham, har kecha eshitishga o‘rganib qolgan o‘sha bir maromdagi va yumshoq nafas shitirlashining boshlanishini kutdim. O‘zimdan ketib qolmaslik uchun harakat qilar va tinmay qimirlardim. Shunga qaramay birinchi bo‘lib yana men uyquga ketdim.

Ertalab erta ko‘zlarimni ochdim. Xona hali qorong‘i edi. Pardalar orasidan juda oz yorug‘lik sizib kirardi. Kutgan tovushimni — uning nafas olishini — yana topa olmadim. Xonada kishini hurkitadigan bir sukunat bor edi. Ikkovimiz ham ruhlarimizning butun tarangligi bilan kutayotgandek edik. Ikkovimizning ichimizga ham ko‘p narsalar to‘planardi. Buni go‘yo moddiy tarzda his qilardim. Ayni paytda dahshatli bir qiziqishga tushgandim: qachon uyg‘ondiykin? Yoki umuman uxlamadimi? derdim... Butun harakatsizligimizga qaramay, xonaning ichini bir-birimiz atrofida aylanib yurgan fikrlarimiz taratgan bir havo to‘ldirib turardi.

Sekin boshimni ko‘tardim, qorong‘ilikka o‘rgangan ko‘zlarim Mariyaning orqasini yostiqqa tirab, menga qarab turganini payqadi. «Xayrli tong!» dedim va tashqariga chiqib yuzimni yuvdim. Yana xonaga kirganimda bemor ayol hamon o‘sha holatda edi. Pardalarni ochdim. Tungi chiroqni oldim. Yotgan so‘rimni tuzatdim. Xizmatkorga eshikni ochdim va Mariyaga sutini ichishga yordam berdim.

Bularning hammasini deyarli hech gaplashmay qilardim. Har kuni bir xil turar, bir xil ishlar bilan mashg‘ul bo‘lar, tushgacha sovun fabrikasiga borar va tushdan keyin unga gazeta yoki kitob o‘qib, tashqarida ko‘rgan va eshitganlarimdan gapirib, kechni o‘tkazardim. Bu shunday bo‘lishi kerakmidi-yo‘qmi? Bilmasdim. Hamma narsa o‘z-o‘zidan shu yo‘lga tushgandi va men faqat bo‘ysunardim. Ichimda hech qanday istak yo‘q edi. Na o‘tmishni, na kelajakni o‘ylar, faqat yashayotgan lahzalarimnigina bilardim. Ruhim shamolsiz va to‘lqinsiz dengiz kabi osoyishta edi.

Soqol olib, kiyingandan keyin ketish uchun Mariyadan ruxsat so‘radim:

«Qayoqqa ketasan?» dedi.

Hayron bo‘ldim:

«Bilmaysanmi?» dedim. «Fabrikaga!»

«Bugun bormasang bo‘lmaydimi?»

«Bo‘ladi, lekin nega?»

«Bilmadim... Bugun doim yonimda qolishingni istayman!»

Buni bemorning injiqligi deb bildim; ammo javob bermadim. Xizmatkor to‘shak chetiga qo‘yib ketgan ertalabki gazetalarni varaqlay boshladim.

Mariyaning holida g‘alati bir xavotir, go‘yo bir bezovtalik bor edi. Gazetalarni bir chetga qo‘yib, yoniga borib o‘tirdim va qo‘limni peshonasiga qo‘ydim:

«Bugun qalaysan?»

«Yaxshiman... Juda yaxshiman...»

Hech qanday harakat qilmasa ham, qo‘limni yuzidan olishimni istamasligini tushundim. Barmoqlarim uning yuzlariga, peshonasiga yopishib qolganini his qilardim. Go‘yo butun irodasi terisida to‘plangandi.$kitap$, 1121) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 12, $kitap$13-bob$kitap$, $kitap$Iloji boricha loqayd ko‘rinishga urinayotgan bir ovozda:

«Demak, juda yaxshisan!» dedim. «Xo‘p, unda kechasi nega umuman uxlamading?»

Bir lahza dovdirab qoldi. Bo‘ynidan yuzlariga tomon qizillik yoyildi. Bu savolimga javob bermaslik uchun tipirchilayotgani bilinib turardi. Birdan ko‘zlarini yumdi, katta holsizlik his qilayotgandek boshi orqaga suyandi, arang eshitiladigan ovozda:

«Oh, Raif!...» dedi.

«Nima bo‘ldi?»

Biroz o‘zini yig‘di. Tez-tez nafas olib:

«Hech narsa!» dedi. «Bugun yonimdan ketishingni istamayman... Nega, bilasanmi? Kecha kechqurun aytib bergan narsalaring sen ketar-ketmas boshimga yopirilib keladi, meni bir daqiqa ham tinch qo‘ymaydi, deb o‘ylayman...»

«Bilganimda aytib bermasdim!» dedim.

Boshini chayqab javob berdi:

«Yo‘q, bunday demoqchi emasman... O‘zim uchun aytayotganim yo‘q... Endi senga ishona olmayman! Seni yolg‘iz qoldirishdan qo‘rqaman... Ha, bu kecha deyarli umuman uxlamadim. Hamisha seni o‘yladim. Mendan ajralgandan keyin nimalar qilganingni, kasalxona atrofida qanday aylanganingni barcha tafsilotlari bilan, hatto sen aytmagan qismlari bilan birga ko‘rdim... Shuning uchun endi seni yolg‘iz qoldira olmayman! Qo‘rqaman... Faqat bugun uchun emas... Endi seni hech yonimdan ketkazmayman!...»

Peshonasida mayda-mayda ter tomchilari paydo bo‘lgandi. Ularni sekin artdim. Shu payt kaftim ichida iliq bir namlik his qildim. Hayron bo‘lib yuziga qaradim. Jilmayib turardi, uzoq vaqtdan beri ilk bor ochiq-oydin, tip-tiniq jilmayardi; ammo ko‘zlarining chetidan yuzlariga tomon yoshlar sizib oqayotgandi. Boshini ikki qo‘lim bilan birdan ushladim va qo‘lim ustiga yotqizdim. Endi battarroq, erkinroq kulardi; ammo ko‘z yoshlari ham shunchalik ko‘paygandi. Eng kichik bir tovush chiqarmas, ko‘kragi hech qanday ho‘ngrash bilan silkinmasdi. Dunyoda bunchalik erkin, bunchalik osoyishtalik ichida yig‘lash mumkinligini tasavvur qila olmasdim. Oq choyshab ustida bittadan kichkina oq qushdek turgan qo‘llarini ushladim va ular bilan o‘ynay boshladim. Barmoqlarini bukar, yana ochar va qo‘lini musht qilib, kaftim ichida siqardim. Qo‘lining ichki tomonida barg tomirlari kabi ingichka chiziqlar bor edi.

Boshini sekin yostiqqa qo‘ydim:

«Charchab qolasan!» dedim. Ko‘zlari yaltirab ketdi:

«Yo‘q, yo‘q!» deb qo‘limga yopishdi. Keyin o‘zicha ming‘irlayotgandek:

«Endi oramizda yetishmayotgan narsa nima ekanini bilaman!» dedi. «Bu kamchilik senga emas, menga tegishli... Menda ishonch yetishmas ekan... Meni bunchalik ko‘p sevishingga hech ishona olmaganim uchun senga oshiq emasman, deb o‘ylagan ekanman... Buni endi tushunyapman. Demak, odamlar mendan ishonish qobiliyatini tortib olishgan ekan... Ammo endi ishonaman... Sen meni ishontirding... Seni sevaman... Telbalarcha emas, aqli raso holda sevaman... Seni istayman... Ichimda dahshatli bir istak bor... Qani endi tuzalsam!... Qachon tuzalarkanman?..»

Javob bermadim, yuzimni ko‘zlarining chetiga surib, yoshlarini quritdim.

Shundan keyin u tuzalib, oyoqqa turguniga qadar hech yonidan ketmadim. Oziq-ovqat va meva olish yoki pansionga kirib, ichki kiyim almashtirish uchun uni bir-ikki soat yolg‘iz qoldirishga majbur bo‘lganimda, vaqt menga dahshatli darajada uzun tuyulardi. Uni qo‘ltig‘idan ushlab divanga o‘tqazarkanman yoki yelkasiga yupqa kofta tashlarkanman, hayotimni boshqa bir insonga bag‘ishlaganimning cheksiz baxtini his qilardim. Deraza oldida yuzma-yuz o‘tirib, soatlab tashqarini tomosha qilar, hech narsa gaplashmas, faqat ora-sira bir-birimizga qarab kulardik; uni kasalligi va meni baxtim bolaga aylantirib qo‘ygandi. Bir necha haftadan keyin biroz kuchga kirdi. Yaxshi havolarda birga ko‘chaga chiqib, yarim soatcha sayr qila boshladik.

Tashqariga chiqishdan oldin uni e’tibor bilan tayyorlar, engashganda yo‘tal tutgani uchun paypoqlarini ham kiydirib qo‘yardim. Keyin mo‘yna paltosini egniga kiydirar, zinalardan sekin-sekin tushirardim!.. Va uydan bir yuz ellik metrcha naridagi bir o‘rindiqda biroz dam olardik. U yerdan Tirgartendagi ko‘lchalardan birining bo‘yiga borib, yo‘sinli suvlarni va oqqushlarni tomosha qilardik.

Va bir kuni hamma narsa tugadi... Shunchalik oddiy, shunchalik qat’iy tarzda tugadiki, birinchi lahzada ishning ulkanligini tushunish men uchun mumkin bo‘lmadi... Faqat biroz dovdirab qoldim, ancha qayg‘urdim; ammo bu voqeaning hayotimga bunchalik katta, bunchalik o‘zgarmas ta’sir ko‘rsatishini aslo o‘ylamadim.

So‘nggi kunlarda pansionga borishdan tortinardim. Xonamning pulini oldindan to‘lagan bo‘lsam ham, u yerga hech kirmasligim uy egalarining menga nisbatan biroz sovuq muomala qilishlariga sabab bo‘layotgandi. Bir kuni Frau Heppner:

«Boshqa joyga ko‘chgan bo‘lsangiz, xabar bering, politsiyaga bildirib qo‘yaylik. Keyin bizni javobgar qilishadi!» dedi.

Men ishni hazil bilan o‘tkazib yubormoqchi bo‘ldim:

«Sizni tashlab ketishimga imkon bormi?» deb xonamga kirdim. Ichida bir yildan ko‘proq vaqt yashagan bu xona, ko‘plarini Turkiyadan olib kelgan narsalarim, u yer-bu yerda tashlab qo‘yilgan kitoblar menga butunlay begona ko‘rinardi. Chamadonlarimni ochib, o‘zimga kerak bo‘lgan ba’zi narsalarni oldim, bir gazetaga o‘radim. Shu payt xizmatkor qiz ichkari kirib:

«Sizga telegramma bor, uch kundan beri kutib yotibdi!» dedi va buklangan bir qog‘ozni uzatdi.

Avvaliga hech narsa tushunmadim. Xizmatkorning qo‘lidagi telegrammani hech ola olmasdim. Yo‘q, bu qog‘ozning men bilan hech aloqasi bo‘lishi mumkin emasdi... Uning ichidagini bilmaslik bilan atrofimda aylanib yurgan bir falokatni uzoqlashtira olaman, deb umid qilardim.

Xizmatkor menga hayratlanib qaradi, hech harakat qilmayotganimni ko‘rib, telegrammani stol ustiga qo‘yib ketdi. O‘rnimdan sapchib turdim, bu safar nima bo‘lsa ham tezroq bo‘lsin, deb tezda telegrammani ochdim.

Pochchamdan edi. «Otang vafot etdi. Yo‘l pulini telegraf orqali jo‘natdim. Darhol kel!» derdi. Bor-yo‘g‘i shu edi. To‘rt-besh oddiy, ma’nosi g‘oyat ochiq so‘z... Shunga qaramay uzoq vaqt qo‘limdagi qog‘ozga qarab turdim. Har bir so‘zni birma-bir va bir necha marta o‘qidim. Keyin turdim, biroz avval tayyorlagan tugunni qo‘ltig‘imga qisdim, tashqariga chiqdim.

Nima bo‘lgandi? Atrofimda hech narsa o‘zgarmaganini ko‘rayotgandim. Hamma narsa biroz avval kelayotganimdagidek edi. Na menda, na meni o‘rab turgan narsalarda boshqalik bor edi. Maria har holda derazada meni kutayotgandi. Shunga qaramay men endi yarim soat oldingi «men» emasdim. Minglab kilometr uzoqda bir inson yashamay qo‘ygandi; bu voqea kunlar, balki haftalar oldin bo‘lgan bo‘lsa ham, na men, na Maria biror narsa sezmagandik. Kunlarning bir-biridan farqi yo‘q edi. Ammo birdan kaft barobar bir qog‘oz hamma narsani ostin-ustin qilar, meni bu dunyodan olib u yerga olib ketar, men bu yerga emas, telegramma kelgan uzoq joylarga tegishli ekanimni eslatardi.

Bu yerda bir necha oydan beri meni qamrab olgan hayotni haqiqiy deb o‘ylash, uning davom etishiga umid bog‘lash bilan qanchalik adashganimni juda yaxshi tushunardim. Bir tomondan esa bu haqiqatni hali ham qabul qilmaslik uchun tipirchilardim. Bunday bo‘lmasligi kerak edi. Qayerdadir tug‘ilgan va qandaydir bir odamning o‘g‘li bo‘lish bunchalik muhim emasdi. Asl muhimi ikki insonning bir-birini topishi, bu shunchalik qiyin bo‘lgan mana shu dunyoda mana shu kamyob baxtga erishish edi. Qolgani hammasi tafsilot edi. Ular o‘z-o‘zidan tuzalishi, asl katta nuqtaga — bir-birimizni topganimiz haqiqatiga — moslashishi kerak edi.

Ammo bunday bo‘lmasligini ham juda yaxshi bilardim. Hayotimiz qandaydir ahamiyatsiz tafsilotlarning o‘yinchog‘i ekanini, chunki asl hayot tafsilotlardan iboratligini ko‘rardim. Bizning mantiqimiz bilan hayotning mantiqi aslo bir-biriga to‘g‘ri kelmasdi. Bir ayol poyezd derazasidan tashqariga qarashi mumkin, shu payt ko‘ziga bir parcha ko‘mir kirib qoladi, u ahamiyat bermay uni ishqalaydi va bu jajji voqea dunyoning eng go‘zal ko‘zlaridan birini ko‘r qilib qo‘yishi mumkin edi. Yoki bir cherepitsa yengil shamoldan joyidan qo‘zg‘alib, zamonaning havas qilgan bir boshini parchalab yuborishi mumkin edi. Ko‘z muhimmi, ko‘mir parchasimi? Cherepitsa muhimmi, boshmi? deb o‘ylash qanday xayolimizga kelmasa va bularning hammasini hech mulohaza yuritmay qabul qilishga qanday majbur bo‘lsak, hayotning boshqa ko‘p turli injiqliklariga ham xuddi shunday tavakkal bilan chidashga majbur edik.

Chindan ham shundaymidi? Dunyoda oldini olib bo‘lmaydigan voqealar bor edi va biz ularning sabab va mantig‘ini tushuna olmasdik, bu to‘g‘ri edi; ammo ba’zi mantiqsizliklar va noto‘g‘riliklar bor ediki, go‘yo tabiatdan namuna olib qilingan bo‘lsa ham, qilinmasligi juda mumkin edi. Masalan, meni Havranga bog‘lab turgan narsalar nima edi? Uch-besh zaytunzor, bir nechta sovunxona, ularni tanishga hech qiziqmagan bir nechta qarindosh... Holbuki bu yerga butun hayotim bilan, butun yashayotgan tomonlarim bilan bog‘langandim. Unday bo‘lsa, nega bu yerda qola olmasdim? Juda oddiy: Havranda ishlar qarovsiz qoladi, pochchalarim menga pul yuborishmaydi va men bu yerda hech narsa qila olmay tipirchilab qolardim. Bundan tashqari, yana ko‘p narsalar bor edi: pasportlar, elchixonalar, yashash guvohnomalari... Bularning inson hayotlari uchun qanchalik zarurligini tushunishimga imkon yo‘q edi, ammo shubhasiz, mening hayotimga yo‘nalish beradigan darajada muhim edilar.

Maria Puderga masalani aytganimda, u bir muddat jim qoldi. Yuzida g‘alati bir tabassum bor edi: «Men aytmaganmidim?» degandek oldiga qarab turardi. Ruhimdan o‘tayotganlarning hammasini o‘rtaga to‘ksam, kulgili bo‘lib qolaman, deb o‘ylar, dahshatli kuch bilan o‘zimni bosiq tutishga urinardim. Faqat bir necha marta:

«Nima qilay? Nima qilay?» dedim.

«Nima qilasizmi? Albatta ketasiz... Bir muddatga men ham ketaman. Baribir uzoq vaqt ishlay olmayman. Pragda, onamning yonida qolaman. U yerda qishloq hayoti sog‘lig‘im uchun har holda yaxshi. Bahorni o‘sha yerda o‘tkazaman.»

Meni bir chetga qo‘yib, o‘ziga oid rejalardan gapirishi biroz g‘alati tuyuldi. Ora-sira o‘g‘rincha nigohlar bilan meni kuzatardi.

«Qachon ketasan?» dedi.

«Bilmadim? Yo‘l pulini olgach yo‘lga chiqish kerak...»

«Balki men oldinroq ketarman...»

«Shundaymi?!...»

Hayron bo‘lishim uni kuldirdi:

«Hamon bolasan, Raif!» dedi. «Oldini olib bo‘lmaydigan ishlarda xavotir va hayajon ko‘rsatish bolalik. Yana vaqtimiz bor, ko‘p narsalarni o‘ylab, kelishib olamiz...»

Mayda-chuyda ishlarimni joyiga qo‘yish, pansion bilan aloqamni uzish uchun yana tashqariga chiqdim. Kechqurun Mariyani safarga deyarli tayyor holda ko‘rib, yaxshigina hayron qoldim.

«Bekorga vaqt yo‘qotishning nima keragi bor?» dedi. «Tezroq ketaman va seni yo‘l tayyorgarliklarini yakunlashda ozod qoldiraman. Keyin... Qaydam... Sendan oldin Berlindan ketishga qaror qildim-da... Sababini o‘zim ham bilmayman...»

«Qanday istasang!...»

Boshqa hech narsa gaplashmadik. O‘ylab kelishib olishni niyat qilgan narsalarimizga kichkina bir so‘z bilan ham tegmadik.

Ertasi kuni kechki poyezd bilan ketdi. Tushdan keyin umuman tashqariga chiqmadik. Deraza oldida yuzma-yuz o‘tirib, tashqarini tomosha qildik. Daftarlarimizga bir-birimizning manzillarimizni yozib qo‘ydik. Uning xatlari meni topa olishi uchun har bir xatimda ustiga o‘z manzilim yozilgan bir konvert yuborishim kerak edi. Chunki na uning arab harflarida yozishiga, na bizning Havrandagi pochta xodimlarining lotin harflarini o‘qishiga imkon bor edi.

Bir soatcha havoyi narsalardan, bu yil qish uzoq cho‘zilganidan, fevral oxirlariga kelgan bo‘lsak ham hali atrofdan qor ketmaganidan gaplashdik. Uning tezroq vaqt o‘tishini istayotgani ochiq-oydin edi. Holbuki men, qanchalik bema’ni bo‘lmasin, yonma-yon bo‘lgan vaqtimiz to‘xtab qolishini, aslo tugamasligini tilardim.

Shunga qaramay, gaplashgan narsalarimiz kishini hayron qoldiradigan darajada keraksiz edi. Ora-sira bir-birimizga qarab, hayron-hayron jilmayardik. Vokzalga borish vaqti kelganda go‘yo bittadan chuqur nafas oldik. Shundan keyin vaqt dahshatli darajada tez o‘tdi. Ikki kichkina chamadoni bilan uni Anhalter vokzaliga olib bordim. Narsalarini joylashtirgach, kupeda qolmay, men bilan birga perronga tushishni qattiq turib oldi. O‘sha ma’nosiz jilmayishlar bilan to‘la yigirma daqiqa menga bir soniyadek qisqa tuyuldi. Xayolimdan ming bir xil narsa o‘tardi. Ammo ularni bunchalik tor vaqtga siqishtirgandan ko‘ra, umuman aytmaslikni afzal ko‘rardim. Holbuki kechadan beri juda ko‘p narsalarni aytish mumkin edi. Nega bunchalik quruq ajralayotgandik?

Maria Puder so‘nggi bir necha daqiqa ichida biroz osoyishtaligini yo‘qotganga o‘xshardi. Buni aniqlaganimda mamnun bo‘ldim: uning hech larzaga kelmay ketayotganini ko‘rish meni har holda juda xafa qilardi. Tinmay qo‘limni ushlab, qo‘yib yuborardi:

«Qanday ma’nosiz narsa?... Go‘yo nega ketayapsan?» deb ming‘irlardi.

«Aslida sen ketyapsan, men hali shu yerdaman!» dedim.

Bu so‘zimni sezmagandek ko‘rindi. Qo‘limdan ushladi.

«Raif... Endi men ketyapman!» dedi.

«Ha... Bilaman!»

Poyezdning jo‘nash vaqti kelgandi. Bir xodim vagon eshigini yopayotgandi. Maria Puder zina pog‘onasiga sakrab chiqdi, keyin menga engashib, sekin ovozda, ammo dona-dona qilib:

«Endi men ketyapman. Lekin qachon chaqirsang, kelaman...» dedi.

Avvaliga nima demoqchi ekanini tushunmadim. U ham bir lahza to‘xtadi va qo‘shib qo‘ydi:

«Qayerga chaqirsang, kelaman!»

Bu safar tushungandim. Qo‘llariga yopishib, o‘pish uchun otildim. Maria ichkari kirib ketgan, poyezd jimgina jo‘nab ketgandi. Bir muddat u turgan deraza yonida yugurdim, keyin sekinlashdim, qo‘limni silkitib:

«Chaqiraman... Albatta chaqiraman!» deb qichqirdim.

Kulib boshini qimirlatdi. Yuzi va nigohlari menga ishonganini ko‘rsatardi.

Ichimda yarim qolgan suhbatning g‘ami bor edi. Nega kechadan beri bu nuqtaga tegmagandik? Nega chamadon joylashtirishdan, safarning zavqlaridan, bu yilgi qishdan gapirib, ammo asl o‘zimizga tegishli narsalarga yaqinlashmagandik ham? Lekin, balki shunisi yaxshiroqdir. Uzoq-uzoq gaplashadigan nima bor edi? Hammasi bir natijaga kelmasmidi? Maria eng yaxshi shaklni topgandi... Shubhasiz... Bir taklif va bir qabul... Qisqa, bahssiz va hisob-kitobsiz! Bundan go‘zalroq ajralish bo‘lishi mumkin emasdi. Unga nega ayta olmaganimga kuyib, boshimda saqlagan bir talay chiroyli gaplar buning yonida juda ojiz va rangsiz edi.

Endi uning nega mendan oldin safarga chiqqanini ham tushungandek bo‘lardim. Men ketganimdan keyin Berlin unga dastlabki kunlarda har holda juda zerikarli tuyulardi. Men ham, yo‘l tayyorgarliklari, pasport, chipta, viza ishlari ketidan yugurib ko‘z ochmasam ham, u bilan birga kezgan ko‘chalarimizdan o‘tayotganda g‘alati bo‘lib ketardim. Holbuki o‘rtada endi qayg‘uradigan narsa ham yo‘q edi. Turkiyaga qaytib, ishlarimni biroz joyiga qo‘yar-qo‘ymas uni chaqiraman. Bor-yo‘g‘i shu... Xayol qurishdagi katta mahoratim bu safar ham darhol o‘zini ko‘rsatgandi. Havran atrofida qurdiradigan chiroyli ko‘shkning joyini va uni olib aylantiradigan tepaliklar va o‘rmonlarni ko‘z oldimda ko‘rib turardim.

To‘rt kundan keyin Polsha va Ruminiya orqali Turkiyaga qaytdim. Bu safarning, hatto undan keyingi ko‘p yillarning yoziladigan o‘ziga xosliklari yo‘q... Meni Turkiyaga qaytargan voqea ustida faqat Konstansada paroxodga chiqqandan keyin o‘ylay boshladim. Demak, otam vafot etgan ekan. Buni haqiqatda bunchalik kech anglaganim uchun katta uyat his qildim. To‘g‘ri, otamni chin muhabbat bilan sevishim uchun ham o‘rtada sabab yo‘q edi, u bilan oramizda doimo bir begonalik mavjud bo‘lib qolgandi va kimdir menga: «Sening otang yaxshi odammidi?» deb so‘rasa, beradigan javob topa olmasdim. Chunki uning yaxshiligi va yomonligi haqida fikr yuritadigan darajada uni tanimasdim. Otam men uchun «inson» sifatida deyarli hech mavjud emasdi; faqat «Ota» deb ataladigan mavhum bir tushunchaning inson qiyofasida ko‘rinishi edi. Kechqurunlari qoshlarini chimirib, jimgina uyga kiradigan va na bizni, na onamizni murojaatga loyiq ko‘rmaydigan, sochsiz boshli, dumaloq va oq soqolli odam bilan Hovuzli qahvaxonada ko‘kragini ochib, kulishib ayron ichayotganini va so‘kinib nard o‘ynayotganini ko‘rgan kishim men uchun bir-biridan butunlay boshqa edi... Bu ikkinchisi mening otam bo‘lishini qanchalik istardim... Holbuki u o‘sha holida ham meni ko‘rganda darhol yuzi jiddiylashar:

«Bu yerlarda nima qilib yuribsan?...» deb baqirardi. «Qani, qahva o‘chog‘iga bor, bir sharbat ich-da, mahallaga qayt, o‘sha yerda o‘yna!»

Ulg‘ayganimda, askarlikka borib kelganimda ham menga nisbatan muomalasi o‘zgarmagandi. Hatto negadir men aqlim kirdi, deb o‘ylagan sari uning nazarida battarroq kichrayib borayotgandek edim. Bu safar mening har zamonda o‘rtaga qo‘yadigan shaxsiy fikrlarimga va mulohazalarimga biroz mensimay qarardi. So‘nggi paytlarda har bir istagimga rozi bo‘lishi bahslashishga o‘zini tushirmaydigan darajada menga ahamiyat bermasligining belgisi edi.

Bularning hammasiga qaramay, boshimda uning xotirasini bulg‘aydigan hech narsa yo‘q edi. Uning bo‘shlig‘ini emas, ammo yo‘qligini his qilardim. Havranga yaqinlashgan sari ichimga battarroq g‘am cho‘kardi. Uyimizni va butun shaharchani usiz tasavvur qilish menga og‘ir tuyulardi.

Bularni uzoq-uzoq aytib berishga hojat yo‘q. Hatto shu kunlardan keyingi o‘n yil haqida umuman gapirmaslikni afzal ko‘rardim, ammo ba’zi jihatlarni tushunish uchun hech bo‘lmasa bir necha sahifa hayotimning eng ma’nosiz davri bo‘lgan shu kunlarga ajratilishi kerak. Havranda meni sira yaxshi kutib olishmadi. Pochchalarim masxara qilgandek, opalarim butunlay begona, onam avvalgidan ham bechoraroq edi. Uyimiz yopilgan, onam katta pochchamning yoniga ko‘chib o‘tgandi. Menga bunday taklif qilinmagani uchun eski xizmatkorlardan bir ayol bilan birga ulkan uyda yolg‘iz o‘zim yashay boshladim. Otamning ishlarini qo‘lga olmoqchi bo‘lganimda, u vafotidan oldin merosni bo‘lib berganini eshitdim. Menga tushgan mollar nima ekanini pochchalarimdan hech durustroq bila olmadim. Ikki sovunxona haqida hech gap yo‘q edi; ular bir muddat oldin otam tomonidan, yana pochchalarimdan biriga sotilgani ma’lum bo‘ldi. Ularning puli, hatto otamda juda ko‘p bo‘lgani rivoyat qilinadigan naqd pullar va oltinlar umuman o‘rtada yo‘q edi. Onam hech narsadan xabardor emasdi. So‘raganimda:

«Qaydam, bolam! Rahmatli har holda ko‘mgan joyini aytmay ketgandir. Pochchalaring so‘nggi kunlarda hech boshidan jilmadilar... O‘lishi xayoliga kelarmidi?... Ko‘mgan joyini aytib qo‘ymagani ko‘rinib turibdi... Endi nima qilish kerak? Hech bo‘lmasa bir folbinga borsak... Ularga hamma narsa ma’lum, deyishadi...»

Chindan ham onam shundan keyin Havran atrofida bormagan folbin qoldirmadi. Ularning maslahatlari bilan zaytunzorlarda qazilmagan daraxt tagi, uyda kavlanmagan devor cheti qolmadi. Qo‘lida qolgan besh-o‘nta tilla tangasini shu yo‘lda sarfladi. Opalarim ham folbinlarga birga borishar, ammo xarajatga unchalik yaqinlashishmasdi; ayniqsa pochchalarimning bu hech oxiri ko‘rinmaydigan xazina qidiruvlari ustidan ichlaridan kulayotganlarini sezardim.

Hosil vaqti o‘tib ketgani uchun zaytunzorlardan biror narsa olishimga imkon yo‘q edi. Ularning bir qismining kelgusi yillardagi hosilini sotib, bir necha tiyin topdim. Maqsadim shu yozni u yoq-bu yoq qilib o‘tkazib yuborish, oldinda turgan kuzda, zaytun mavsumi boshlanar-boshlanmas, butun kuchimni sarflab, ahvolimni tuzatish va darhol Maria Puderni chaqirtirish edi.

Turkiyaga kelgandan keyin u bilan tez-tez xat yozishib turdik. Bir talay bema’ni ishlar bilan ovora bo‘lgan bu loyqa bahor va bo‘g‘iq yoz kunlarida menga ozgina yengillik bergan narsa uning xatlari va unga xat yozgan soatlarim edi. Men kelganimdan bir oycha keyin onasi bilan birga Berlinga qaytgandi. Xatlarimni Potsdam maydoni pochtaxonasiga jo‘natardim, u yerdan o‘zi borib olardi. Yoz o‘rtasida bir marta g‘alati narsalarni yozgandi. Menga aytadigan juda yaxshi bir xabari borligini, ammo buni faqat kelganda va shaxsan aytishini bildirardi. (Kuzda uni chaqirishimni umid qilayotganimni yozgandim!) Shundan keyin ko‘p xatlarimda qayta-qayta so‘ragan bo‘lsam ham, bu yaxshi xabar nima ekanini yozmadi. Hamisha «Kut, kelganimda bilib olasan!» derdi.

Ha, kutdim; va faqat kuzgacha emas, roppa-rosa o‘n yil kutdim... Va bu «yaxshi» xabarni roppa-rosa o‘n yildan keyin bildim... Kechagina kechqurun bildim... Ammo hozir buni qo‘yaylik va hamma narsani tartib bilan aytib beraylik.

Butun yoz oyog‘imda etik, ostimda ot, tog‘-u toshda zaytunzorlarni kezdim. Otamning negadir eng sho‘r, eng yo‘lsiz, eng qaqir joylarni menga qoldirganini hayrat bilan ko‘rardim. Buning evaziga tekislikda, suvli va shaharchaga yaqin joylarda bo‘lgan va har bir daraxti yarim qopdan ortiq hosil beradigan zaytunzorlar opalarimga, ya’ni pochchalarimga qoldirilgan edi. Kezib yurgan joylarimdagi daraxtlarning ko‘pi yillardan beri butalmagan va tozalanmagani uchun yovvoyilasha boshlaganini, otam zamonida hech kim ovora bo‘lib bu tog‘ boshlaridan hosil olishga kelmaganini tushundim.

Otamning kasalligi, onamning bechoraligi va opalarimning qo‘rqoqligidan foydalanib, yo‘qligimda ancha nayranglar qilinganga o‘xshardi. Ammo men charchamay ishlash orqali hamma narsani tuzatishni umid qilar, Mariyadan kelgan har bir xatdan yangi jur’at va g‘ayrat olardim.

Oktyabr boshlarida, aynan zaytun ishlari qizg‘in tus ola boshlagan va men uni chaqirishni o‘ylagan paytlarda birdan xatlar to‘xtab qoldi. Uyni ta’mirlatgan, barcha havranliklarning, albatta eng avvalo qarindoshlarimning haqoratgacha borib yetgan mensimasliklari va hayratlari orasida Istanbuldan buyurtma qilgan ko‘plab uy jihozlari qatorida bir vanna ham keltirgan va eski g‘usulxonaga koshin yotqizib, o‘sha yerga o‘rnattirgan edim.$kitap$, 1104) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 13, $kitap$14-bob$kitap$, $kitap$Buning sababini hali hech kimga oshkor qilmaganim uchun hamma bu harakatimni jinnilikka, yuzaki yevropacha taqlidchilikka, aqlli bo‘lib ko‘rinishga yo‘yardi. Ayniqsa men kabi hali ishlarini biror tartibga solmagan odamning qarz olish yoki hosil sotish orqali qo‘liga tushgan bir necha tiyinni oynali shkaf bilan vannaga sarflashi to‘g‘ridan-to‘g‘ri telbalik edi. Men bu ayblovlar ustidan ichimdan kulardim. Ularning meni tushunishiga imkon yo‘q edi. Izoh berishga ham aslo majbur emasdim.

Ammo o‘n besh-yigirma kun o‘tsa ham Mariyaning menga javob yozmasligi meni qattiq xavotirga soldi. Shubhalanishga, vasvasaga tayyor turgan xayolim ming bir xil ehtimol bilan meni to‘lg‘anta boshladi. Ketma-ket yozgan xatlarimga ham javob olmagach, butunlay umidsizlikka tushdim. Aslida uning so‘nggi xatlari orasi tobora uzayib borgan va sahifalar tobora kamroq va qiyinroq to‘ldirilayotgandek edi... Barcha xatlarini oldimga to‘kib, birma-bir o‘qidim. So‘nggi oylarda yozilganlarida biroz sarosima, yashirilmoqchi bo‘lgan qandaydir narsalar va har doimgi ochiq Mariyaga unchalik yarashmaydigan aylanma, yashirin ifodalar bor edi. Hatto, tezroq chaqirishimni istayaptimi, yoki chaqirishimdan qo‘rqyaptimi va so‘zidan qaytishga majbur bo‘lishi uchun qayg‘uryaptimi? deb ikkilanib qolgan paytlarim ham bo‘lgandi. Endi har bir satrdan, har bir yarim qolgan ifodadan, har bir hazildan qandaydir ma’nolar chiqarar va telbaga aylanardim.

Barcha yozganlarim bekorga ketdi va barcha qo‘rqqanlarim to‘g‘ri chiqdi.

Boshqa Maria Puderdan xabar ololmadim va ismini eshitmadim... Faqat kecha... Ammo hali bu yerga kelmadik... Bir oydan keyin so‘nggi yuborgan xatlarim «pochtadan olinmagani uchun jo‘natuvchiga qaytarilsin» degan qayd bilan qaytib keldi. O‘shanda hamma narsadan umidimni uzdim. Bir necha kun ichida qanchalik o‘zgarganimni o‘ylasam, bugun ham hayron qolaman. Menga harakat qilish, ko‘rish, eshitish, his qilish, o‘ylash, xullas, yashash qobiliyatini bergan bir narsa ichimdan sug‘urib olingandek, kunjaraga aylanganimni payqadim. Bu safar Yangi yil kechasidan keyingi kunlardagidek ham emasdim. O‘shanda aslo bunchalik umidsiz bo‘lmagandim. Unga yaqin ekanim haqidagi tuyg‘u, borib u bilan gaplashish, uni ko‘ndirish fikri meni hech qachon tark etmagandi. Ammo endi butunlay ojiz edim. Oradagi bu ulkan masofa qo‘l-oyog‘imni bog‘lab qo‘yardi. Uyda qamalib olar, xonadan xonaga kezar, uning xatlarini va mening qaytib kelgan xatlarimni qayta-qayta o‘qir, shu paytgacha ko‘zimdan qochgan nuqtalar ustida to‘xtalar va achchiq-achchiq kulardim.

Ishlarimga, hatto umuman o‘zimga nisbatan qiziqishim birdan kamayib, yo‘q deyarli holga kelgandi. Zaytunlarni qoqish, terish, fabrikaga olib borib moy chiqarish ishlarini unga-bunga topshirib qo‘ydim. Ba’zan etiklarimni kiyib dalalarga chiqsam ham, hech inson yuzini ko‘rmaydigan tomonlarda kezishni afzal ko‘rar, yarim tunda uyga kelib to‘shakchaga cho‘zilar va bir necha soatlik uyqudan keyin ertasi tong «nega hali ham yashayapman?» degan achchiq bir hissiyot bilan uyg‘onardim.

Maria Puder bilan tanishmasimdan oldingi bo‘sh, maqsadsiz, niyatsiz kunlar avvalgidan ancha iztirobliroq holda yangidan boshlangandi. Orada bir farq bor edi: hayot shundan iborat, deb o‘ylatgan bilimsizligim o‘rnini endi dunyoda boshqacha ham yashash mumkinligini bir marta bilib olganning azobi egallagandi. Atrofimni endi umuman sezmasdim. Hech narsadan zavq olishimga imkon yo‘qligini his qilardim.

Bir muddat, qisqa bir muddat o‘sha ayol meni har doimgi ojiz, lapashang holimdan qutqargan, menga erkak, to‘g‘rirog‘i inson ekanimni, menda ham yashashga moyil tomonlar borligini, dunyo o‘ylanganchalik ma’nosiz bo‘lmasligi mumkinligini o‘rgatgandi. Ammo men u bilan oramdagi rishtani yo‘qotar-yo‘qotmas, uning ta’siridan qutular-qutulmas, yana eski holimga qaytgandim. Unga qanchalik muhtoj ekanimni endi tushunardim. Men hayotda yolg‘iz o‘zi yura oladigan inson emasdim. Doimo u kabi bir tayanchga muhtoj edim. Undan mahrum holda yashashim mumkin emasdi. Shunga qaramay yashadim... Ammo mana natija ko‘rinib turibdi... Agar buni yashash deyish joiz bo‘lsa, yashadim...

Boshqa Mariyadan xabar ololmadim. Berlindagi pansion egasi bergan javobida Frau van Tidemann endi ular bilan yashamasligini, shu sababli men so‘ragan ma’lumotni bera olmasligini bildirardi. Yana kimdan so‘ray olardim? Onasi bilan Pragdan qaytganlarida yangi uyga ko‘chishganini yozgandi. Ammo manzilini bilmasdim. Germaniyada qolgan ikki yilga yaqin vaqt ichida qanchalik oz odam bilan tanishganimni o‘ylab, hayron bo‘ldim. Berlindan boshqa joyga bormagandim, shaharni deyarli boshi berk ko‘chalarigacha bilardim. Kezmagan muzey, rasm galereyasi, botanika va hayvonot bog‘i, o‘rmon va ko‘l qoldirmagandim. Shunga qaramay, bu shaharda yashaydigan millionlab odamlardan faqat bir nechtasi bilan gaplashgan, faqat bittasini tanigandim.

Balki shu ham yetarli edi. Bir insonga bir inson har holda yetardi. Ammo u ham bo‘lmasa-chi? Hamma narsa bir xayol, aldamchi bir tush, to‘la bir vahima ekani ma’lum bo‘lsa, nima qilish mumkin edi? Bu safar ishonish va umid qilish qobiliyatini men yo‘qotgandim. Ichimda odamlarga nisbatan shunday bir ishonchsizlik, shunday bir achchiqlik paydo bo‘lgandiki, bundan vaqti-vaqti bilan o‘zim ham qo‘rqardim. Kim bo‘lishidan qat’i nazar, aloqaga kirgan har bir kishini dushman, hech bo‘lmasa zararli bir maxluq deb bilardim. Yillar o‘tgan sari bu tuyg‘u kuchini yo‘qotish o‘rniga kuchaydi. Odamlarga nisbatan his qilgan shubham kin darajasiga ko‘tarildi. Menga yaqinlashmoqchi bo‘lganlardan qochdim. O‘zimga eng yaqin topgan yoki topaman, deb o‘ylagan odamlardan eng ko‘p qo‘rqardim. «U ham shunday qilgandan keyin!..» derdim... Nima qilgandi, bu ma’lum emasdi; va aynan shuning uchun xayolim eng yomon ehtimollar ustida to‘xtalar va eng og‘ir hukmlarni chiqarardi. Shunday-da... Ajralish lahzasida oddiy bir hayajonning shavqi bilan berilgan so‘zning ustidan chiqmaslik uchun eng oson chora munosabatni hech bahssiz uzib qo‘yish edi. Pochtadan xatlar olinmaydi... Javob berilmaydi... Bor, deb o‘ylangan narsalar bir lahzada yo‘q bo‘lib qoladi. Kim bilsin, qaysi yangi sarguzasht, qaysi yaqin va oqilonaroq baxt endi unga quchog‘ini ochib turgandi. Buni tashlab, sodda bir bolaga biroz ko‘nglini olish uchun aytilgan bir so‘zga bog‘lanib, noma’lum bir hayotga, qayoqqa olib borishi ma’lum bo‘lmagan bir sarguzashtga tashlanish uning doimo yaxshi ishlaydigan boshi qabul qiladigan ish emasdi.

Ammo nega bularni bunchalik nozik o‘ylaganim holda o‘zimni hech voqealarga moslashtira olmasdim? Nega hayotda oldimga chiqqan har bir yangi yo‘lga qadam qo‘yishdan bunchalik tortinar, har bir yaqinlashgan odamni, menga yomonlik qilgani kelayotgandek, xavotir bilan qarshi olardim? Ba’zan o‘zimni bir muddatga unutgan, bir insonda o‘zimga yaqin tomonlar topgan paytlarim bo‘lardi. Ammo boshimga chiqib bo‘lmaydigan tarzda o‘rnashib olgan o‘sha dahshatli hukm darhol o‘zini ko‘rsatar: «Unutma, unutmaki, u senga yaqinroq edi... Shunga qaramay shunday qildi...» deb meni haqiqatga chaqirardi. Biror kishining menga bir qadamgacha yaqinlashganini ko‘rib umidlarga berilsam, darhol o‘zimni yig‘ib olardim: «Yo‘q, yo‘q, u menga ko‘proq yaqinlashgandi... Oramizda endi masofa ham qolmagandi... Ammo mana oqibati!» derdim. Ishonmaslik, ishona olmaslik... Bu qanchalik dahshatli ekanini har kuni, har lahza his qilardim. Bu tuyg‘udan qutulish uchun qilgan barcha urinishlarim bekorga ketdi... Uylandim... O‘sha kuniyoq xotinimning menga hammadan ham uzoq ekanini tushundim. Farzandlarim bo‘ldi... Ularni sevdim, ammo hayotda yo‘qotgan narsamni menga aslo bera olmasliklarini bila turib...

Ishlarim menga hech qachon qiziqish bermadi. Mashina kabi, nima qilayotganimni bilmay ishladim. Bila turib aldandim va bundan bir xil lazzat ham oldim. Pochchalarim tomonidan ahmoq o‘rnida ko‘rildim va parvo qilmadim. Qarzlarim, qarzlarimning foizi va to‘y xarajatlari qo‘limda qolgan bir nechta mulkni olib ketdi. Zaytunzorlar pul qilmasdi. Pullilar egasiz qolgan mulklardan yo‘q narxiga mol olishga o‘rganib qolgandilar. Yiliga yetti-sakkiz liralik hosil bera oladigan bir daraxtning tubiga yarim liraga xaridor topilmasdi. Pochchalarim faqat meni og‘ir ahvolimdan qutqarish va oila boyligining tarqalib ketishiga yo‘l qo‘ymaslik uchun qarzlarimni to‘lab, zaytunzorlarimni olishdi... O‘n to‘rt xonali vayrona uydan va bir nechta jihozimizdan boshqa hech narsam qolmagandi. Xotinimning otasi hali tirik edi va Balikesirda xizmatchi edi; uning yo‘l ko‘rsatishi bilan viloyat markazidagi bir shirkatga xizmatchi bo‘ldim. Yillab qoldim. Oila yuki ortgan sari mening hayotga qiziqishim kamayar, ortishi kerak bo‘lgan g‘ayratim butunlay yo‘q bo‘lib borardi. Qaynotam vafot etdi va qaynsinglim bilan qaynilarim boshimga qoldi. Olgan qirq liram bilan hammasini boqishimga imkon yo‘q edi. Xotinimning uzoq bir qarindoshi meni Anqaraga, hozir ishlayotgan bankimga oldirdi. Til bilganim uchun lapashangligimga qaramay tez yuksalaman, deb umid qilardi. Aslo u kutgandek bo‘lmadi. Qayerda bo‘lsam ham, atrofimdagilar uchun borligim bilan yo‘qligim teng edi. Hamma joyda ko‘p imkoniyatlar chiqar, ko‘p odamlar ruhimda ortig‘i bilan borligini bilgan muhabbatimni sarflash, yana yashay boshlash uchun menga qisqa umidlar berardi. Ammo o‘zimni hech o‘sha shubhadan qutqara olmasdim: «Nima keragi bor? Yangi aldanishlarga, yangi umidsizliklarga tushadigan bo‘lsam, nima keragi bor?» derdim. Dunyoda bitta insonga ishongandim. Shunchalik ko‘p ishongandimki, bunda aldanganim menda endi ishonish qudratini qoldirmagandi. Undan jahlim chiqmasdi. Undan jahlim chiqishiga, ranjishimga, unga qarshi o‘ylashimga imkon yo‘qligini his qilardim. Ammo bir marta sinib qolgandim. Hayotda eng ishongan insonimga nisbatan his qilgan bu ranjish go‘yo barcha odamlarga tarqalib ketgandi; chunki u men uchun butun insoniyatning timsoli edi. Keyin, oradan yillar o‘tgan bo‘lsa ham, hamon unga qanday bog‘langanimni ko‘rgan sari ruhimda battarroq g‘azab his qilardim. U meni allaqachon unutgan bo‘lsa kerak. Kim bilsin, endi kimlar bilan yashayapti, kimlar bilan kezib yuribdi. Kechqurunlari uyda bolalarning shovqinini, oshxonada idish yuvayotgan xotinimning shippak tovushlarini, likopchalar jarangini va qaynsinglim bilan qaynilarimning og‘iz janjallarini tinglarkanman, ko‘zlarimni yumar va Maria shu lahzada qayerda ekanini tasavvur qilardim. Balki yana fikrdosh bir inson bilan birga botanika bog‘ining qizil bargli daraxtlarini yoki g‘ira-shira bir ko‘rgazmada, botayotgan quyoshning oynalardan tushayotgan nuri ostida, usta mo‘yqalamlarning o‘lmas asarlarini tomosha qilayotgandir. Bir kechqurun uyga qaytayotib mahalla baqqoliga kirib, mayda-chuyda olgandim. Aynan eshikdan chiqayotgan paytimda qarshi uyning bir xonasida ijarada turadigan bo‘ydoqning radiosi Veberning «Oberon» operasi uverturasini chala boshladi. Sal qoldi qo‘limdagi tugunlarni yerga tushirib yuborishimga. Maria bilan birga borgan bir nechta operamizdan biri ham shu edi va uning Veberga alohida muhabbati borligini bilardim; yo‘lda hamisha uning uverturasini hushtak bilan chalardi. Undan go‘yo kechagina ajralgandek yangi bir sog‘inch his qildim. Yo‘qotilgan eng qimmatli buyumning, boylikning, har qanday dunyo baxtining alami vaqt o‘tishi bilan unutiladi. Faqat qo‘ldan boy berilgan imkoniyatlar aslo xayoldan chiqmaydi va har eslaganda kishining ichini sirqiratadi. Buning sababi, har holda, «Bu bunday bo‘lmasligi mumkin edi!» degan fikr, aks holda inson taqdir deb bilgan narsalarni qabul qilishga hamisha tayyor.

Xotinimdan, bolalarimdan, umuman uy ahlidan ortiqcha bir e’tibor ko‘rganim yo‘q edi; ammo buni kutishga haqqim yo‘qligini ham bilardim. Berlinda, o‘sha g‘alati Yangi yil kunida ilk bor his qilgan keraksizlik tuyg‘usi menda butunlay o‘rnashib olgandi. Bu odamlarga mening nima keragim bor edi? Besh-o‘n tiyin non puli uchun menga chidash mumkinmidi? Odamlar bir-birining moddiy yordamlariga va pullariga emas, muhabbatlariga va e’tiborlariga muhtoj edilar. Bu bo‘lmagandan keyin oila boshlig‘i bo‘lishning haqiqiy nomi «qandaydir begonalarni boqish» edi. Buning tezroq tugashini va ular menga hech qanday tarzda muhtoj bo‘lmaydigan lahzani sog‘inardim. Sekin-sekin butun hayotim hali juda uzoq bo‘lgan bu kunni sog‘inch bilan kutish shaklini oldi. Go‘yo muddatining tugashini kutayotgan mahbus kabi edim. Kunlarning faqat meni bu oqibatga yaqinlashtirish jihatidangina qiymati bor edi. O‘simlik kabi shikoyatsiz, ongsiz, irodasiz yashab ketaverardim. Sekin-sekin hislarim o‘tmaslashgandi. Hech narsadan qayg‘urmas, hech narsaga quvonmasdim.

Odamlardan jahlim chiqishiga imkon yo‘q edi, chunki odamlarning eng qimmatlisi, eng yaxshisi, eng sevimlisi menga eng katta yomonlikni qilgandi; boshqalardan boshqa narsa kutish mumkinmidi? Odamlarni sevishimga va ularga yana yaqinlashishimga ham imkon yo‘q edi; chunki eng ishongan, eng tayangan insonimda aldangandim. Boshqalarga ishona olarmidim?

Shu tarzda har holda yillar o‘tadi, kutgan kunim keladi va hamma narsa tugaydi. Boshqa hech narsa istamasdim. Hayot menga yomon o‘yin o‘ynagandi. Mayli; mana, na o‘zimdan, na boshqalardan ayb topmay, voqealarni boricha qabul qilar va jimgina chidardim. Ammo buning cho‘zilib ketishiga hojat yo‘q edi. Zerikardim, faqat zerikardim. Boshqa shikoyatim yo‘q edi.

Bir kuni... Ya’ni kecha, shanba kuni, tushga yaqin uyga kelib, yechingandim. Xotinim mayda-chuyda kerakligini aytdi: «Ertaga do‘konlar yopiq bo‘ladi, bozorgacha yana bir ovora bo‘lib kel!» dedi. Istar-istamas kiyindim. Bozorgacha yurdim. Atrof ancha issiq edi. Ko‘chalarda maqsadsiz kezib yurganlar va changli havoda biroz kechki salqinlik izlaganlar ko‘p edi. Men ham xaridni tugatgach, tugunlarni qo‘ltig‘imga qisib, haykal tomon yurdim. Uyga har doimgi egri-bugri ko‘chalardan emas, biroz aylanib bo‘lsa ham, asfalt yo‘ldan qaytmoqchi edim. Do‘konlardan birining oldida chayqalib turgan ulkan soat oltini ko‘rsatardi. Birdan qo‘limdan ushlanganimni his qildim. Bir ayol ovozi qulog‘im tagida go‘yo baqirgandek:

«Herr Raif!» derdi.

Bu nemischa murojaatdan qattiq hayron bo‘ldim. Sal qoldi qo‘rqqanimdan seskanib qochishimga. Ayol meni mahkam ushlab olib:

«Yo‘q, adashmayapman, siz chindan ham Herr Raifsiz!

Voy, odam ham shunchalik o‘zgaradimi!» deb baqirar va ko‘chadan o‘tayotganlar bizga qarashardi.

Boshimni sekin ko‘tardim. Hali yuzini ko‘rmasimdan, ulkan gavdasidan kim ekanini tushungandim. Ovozi ham hech o‘zgarmagandi:

«Oh, Frau van Tidemann, sizni Anqarada ko‘rish kimning xayoliga kelardi?» dedim.

«Yo‘q, Frau van Tidemann emas... Shunchaki Frau Dyopke!... Bir er uchun bir «van»ni qurbon qildim, lekin unchalik zarar ko‘rmadim!»

«Tabriklayman... demak...»

«Ha, ha, siz taxmin qilgandek... Siz qaytganingizdan juda oz vaqt o‘tib, biz ham pansiondan ketdik... Albatta birgalikda... Pragga ketdik.»

«Prag» deyishi bilan ichim jizz etdi. Haligacha xayolimga keltirishni istamagan narsani bu safar tiyib turishimga imkon qolmagandi. Ammo nima deb so‘rayman? Mening Maria bilan bo‘lgan munosabatimdan uning xabari yo‘q edi, savolimga qanday ma’no berardi? Qayerdan tanishimni so‘ramasmidi? Keyin aytadigan narsalari... Bularni umuman bilmaslik yaxshiroq bo‘lmasmidi? Oradan shuncha yillar — roppa-rosa o‘n yil, hatto biroz ko‘proq — o‘tgandan keyin bilishning nima foydasi bor edi?..

Hamon ko‘chaning o‘rtasida turganimizni payqadim va:

«Yuring, biror joyda o‘tiraylik; bir-birimizga so‘raydigan narsalar bor... Sizni Anqarada ko‘rganimdan hali ham hayronman!» dedim.

«Ha, biror joyda o‘tirsak qanday yaxshi bo‘lardi, lekin bizning poyezd vaqtimiz kelyapti, bir soatdan kam qoldi... Qochirib qo‘ymaylik... Anqarada ekaningizni bilganimda, albatta izlardim. Kecha kechasi keldik. Bugun kechqurun ketyapmiz...»

Ayolning yonida sakkiz-to‘qqiz yoshlardagi, rangi sarg‘ish, jimgina bir qizcha borligini endigina ko‘rdim. Kuldim:

«Qizingizmi?» dedim.

«Yo‘q», dedi. «Qarindoshim!... O‘g‘lim huquq ta’limini tugatyapti!»

«Hali ham unga kitob tavsiya qilyapsizmi?»

Bir muddat eslay olmadi, keyin kulib:

«Ha, haqingiz bor, lekin endi mening tavsiyalarimni tinglamaydi. O‘shanda hali juda kichkina edi... O‘n ikki yoshlarda... E Xudoyim, yillar qanchalik tez o‘tadi!..»

«Ha... Lekin siz hech o‘zgarmabsiz!»

«Siz ham!»

Biroz avval samimiyroq bo‘lganini eslab, ovozimni chiqarmadim.

Pastga qarab yurayotgandik. Maria Puder haqida so‘raydigan narsalarimni qanday boshlashni hech bilmay, hamisha keraksiz, meni qiziqtirmaydigan mavzularda aylanib yurardim.

«Anqaraga nega kelganingizni hali ham aytmadingiz!»

«Ha, ha, mana aslida shuni aytib beray... Biz Anqaraga kelmadik, Anqaradan o‘tyapmiz... O‘tayotib kirib o‘tdik.»

Bir limonadchida besh daqiqa o‘tirishga rozi bo‘ldi va hikoyasini o‘sha yerda davom ettirdi:

«Erim hozir Bag‘dodda... Bilasiz-ku, u mustamlaka savdogari!»

«Lekin Bag‘dod nemis mustamlakasi emas, shekilli!»

«Bilaman, jonim... Lekin erimning issiq yurt mahsulotlari bo‘yicha mutaxassisligi bor. Bag‘dodda xurmo bilan ish yuritadi!»

«Kamerunda ham xurmo savdosi qilganmidi?»

Ayol «Juda noo‘rin gapirasan!» degandek yuzimga qaradi:

«Bilmayman, unga xat yozib so‘rang! Ayollarni tijorat ishlariga aralashtirmaydi!»

«Hozir qayoqqa ketyapsiz?»

«Berlinga... Ham yurtni ziyorat qilish, ham...» yonida o‘tirgan rangpar bolani ko‘rsatdi:

«Ham mana shu bola uchun... Biroz nimjon, deb qishni bizning yonimizda o‘tkazdi. Endi yana olib ketyapman.»

«Demak, tez-tez Berlinga borib kelib turasiz!»

«Yilda ikki marta!»

«Herr Dyopkening ishlari yaxshi ketayotganga o‘xshaydi!»

Kuldi va noz qildi.

Hamon so‘ray olmasdim. Endi o‘zim ham payqab qolgandimki, bu ikkilanish qanday so‘rashni bilmaslikdan emas, bilib oladiganlarimdan qo‘rqishdan kelib chiqardi. Ammo men uchun hamma narsa baribir emasmidi? Ichimda hech qanday tirik tuyg‘u yo‘q edi. Nimadan qo‘rqayotgandim? Maria ham o‘ziga yarasha boshqa bir Herr Dyopke topgan bo‘lishi mumkin edi. Balki hali ham turmushga chiqmagandir va erkakdan erkakka yugurib, «ishonadigan odam» izlayotgandir. Har holda mening chehramning chiziqlarini ham unutgan bo‘lsa kerak.

O‘ylab ko‘rganimda, men ham uning chehrasini eslay olmadim va o‘n yildan beri ilk bor na menda unda, na unda menda suratimiz yo‘qligini payqadim... Hayratda qoldim. Qanday qilib ajralayotganimizda buni o‘ylamagandik? Mayli, deylik, juda tez uchrashamiz, deb taxmin qilgan va xotiralarimizning kuchiga ishongandik, ammo buni faqat endi payqashimga nima deyish kerak edi? Uning chehrasini ko‘z oldimga keltirish zaruratini his qilmaganmidim?

Dastlabki oylarda yuzining barcha chiziqlarini xotiramda saqlaganimni va har lahza hech qiynalmay xayolimda yashatganimni eslayotgandim... Keyin... Hamma narsa tugaganini tushungach, bu chehrani ko‘rishdan va tasavvur qilishdan katta ehtiyotkorlik bilan qochgandim. Bunga chiday olmasligimni bilardim. Uning, Mo‘yna paltoli Madonnaning yuzi, xayolimda bo‘lsa ham, menga butun osoyishtaligimni yo‘qotadigan darajada kuchli va ta’sirli edi.

Faqat endi, barcha eski kunlarni va xotiralarni hech qanday hayajon his qilmasligimga amin bo‘lib, yana bir bor yod etmoqchi bo‘lganimda, uning chehrasini izlagan, ammo topa olmagandim... Va menda bitta surati ham yo‘q edi...

Nima keragi bor?

Frau Dyopke soatiga qaradi va turdi. Birga vokzal tomon yurdik.

Ayol Anqaradan va Turkiyadan juda mamnun edi:

«Chet elliklarga bunchalik hurmat qilinadigan yurtni ko‘rmaganman!» derdi. «Hatto Shveytsariya ham, farovonligini chet ellik sayyohlarga qarzdor bo‘lsa-da, bunday emas. Xalq har bir begonaga go‘yo uyiga zo‘rlab kirib olgan odamdek qaraydi... Holbuki Turkiyada hamma bir chet ellikka qulaylik yaratish uchun go‘yo fursat kutib turadi; keyin Anqara menga juda yoqyapti!»

Keksa ayol tinmay gapirardi. Kichkina qiz besh-o‘n qadam oldinda borar, qo‘li bilan yo‘l chetidagi daraxtlarga tegib qo‘yardi. Vokzalga ancha yaqinlashgandan keyin so‘nggi bir qaror bilan, ammo iloji boricha loqayd ko‘rinishga urinib, gap boshladim:

«Berlinda qarindoshlaringiz ko‘pmi?»

«Yo‘q, unchalik ko‘p emas... Men aslida praglikman, chex nemislaridanman... Birinchi erim ham gollandiyalik edi... Nega so‘radingiz?»

«Men u yerdaligimda, sizning qarindoshingiz ekanini aytgan bir ayolni ko‘rgandim-da...»

«Qayerda?»

«Berlinda... Bir rasm ko‘rgazmasida uchratib qolgandim... Shekilli, rassom edi...»

Ayol birdan qiziqib qoldi:

«Xo‘sh... Keyin?» dedi.

Men ikkilanib:

«Keyin... Bilmadim... Bir marta shekilli gaplashgandik... Chiroyli bir rasmi bor edi... O‘sha munosabat bilan...»

«Ismini eslaysizmi?»

«Shekilli, Puder bo‘lsa kerak edi... Ha, Maria Puder! Rasmning ostida imzosi bor edi... Katalogda ham yozilgandi...»

Ayol javob bermasdi. Yana o‘zimni yig‘dim:

«Taniysizmi?» dedim.

«Ha, qarindoshim ekanini sizga nega aytdi?»

«Bilmadim... Shekilli, men turgan pansionim haqida gapirgandim-da, u ham u yerda bir qarindoshim bor, degandi... Yoki boshqacha... Hozir eslay olmayman, albatta... O‘n yil bu!»

«Ha... Oz vaqt emas... Onasi menga qizi bir paytlar bir turk bilan tanish bo‘lganini va kun bo‘yi undan gapirganini aytgandi, siz emasmidingiz, deb qiziqib qoldim. Ammo g‘alati emasmi, ayol qizining hayron bo‘lgan bu turkni bir marta ham ko‘rmagan ekan... O‘sha yili Pragga ketgandi, turk talaba Berlindan ketib qolganini u yerda qizidan bilgan ekan!..»

Vokzalga kelgandik. Ayol poyezd tomon yurdi. Men gapni o‘zgartirsak, boshqa o‘sha mavzuga qayta olmasligimdan va asl istaganlarimni bila olmasligimdan qo‘rqardim. Shuning uchun so‘zini davom ettirishini katta qiziqish bilan kutib, ko‘zlarining ichiga qaradim.

Ayol narsalarini vagonga joylashtirgan mehmonxona ofitsiantini jo‘natib yuborgach, menga o‘girildi:

«Nega so‘rayapsiz?» dedi. «Mariyani juda kam taniganingizni aytayotgandingiz!»

«Ha... Lekin menda juda kuchli taassurot qoldirgan bo‘lsa kerak... Rasmi menga juda yoqqandi...»

«Yaxshi rassom edi!»

Ichimda birdan paydo bo‘lgan, ammo mohiyatini tushuna olmagan bir xavotir bilan so‘radim:

«Rassom edi, dedingizmi? Hozir emasmi?»

Ayol atrofga alanglab, kichkina qizni qidirdi, uning vagonga kirib o‘tirib olganini ko‘rib, boshini menga engashtirib:

«Albatta emas...» dedi. «Chunki endi yashamaydi!»

«Qanday qilib?»

Bu so‘z og‘zimdan hushtak kabi chiqqanini eshitdim. Atrofimizdagilar o‘girilib qarashdi va kupedagi bola boshini derazadan chiqarib, hayron bo‘lib menga tikildi.$kitap$, 1139) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kurk-mantolu-madonna', 'uz', 14, $kitap$15-bob$kitap$, $kitap$Ayolning ko‘zlari diqqat bilan ustimda kezardi:

«Nega bunchalik hayron bo‘lib qoldingiz?» dedi. «Nega rangingiz o‘chib ketdi? Juda kam taniganingizni aytgandingiz-ku?»

«Nima bo‘lganda ham», dedim, «hech kutilmagan o‘lim!»

«Ha... Lekin yangi narsa emas... Balki o‘n yil bo‘lyapti...»

«O‘n yilmi? Iloji yo‘q...»

Ayol menga yana tikilib qaragach, biroz chetga tortdi:

«Ko‘rib turibmanki, Maria Puderning o‘limi sizni qiziqtiradi. Qisqagina aytib beray, unda», dedi. «Siz Turkiyaga qaytish uchun pansiondan ketganingizdan ikki haftacha keyin biz ham Herr Dyopke bilan birga jo‘nab, Prag atrofida ferma egasi bo‘lgan qarindoshlarimiznikiga bordik. U yerda shu Maria Puder bilan onasini uchratib qoldik. Onasi bilan oram unchalik yaxshi emasdi, ammo u yerda buning ustida to‘xtalmadik. Maria juda ozg‘in va holsiz edi, Berlinda og‘ir kasallikni boshdan kechirganini aytardi. Bir muddatdan keyin ular yana Berlinga qaytishdi. Qiz ancha o‘zini o‘nglab olgandi. Biz ham jo‘nab, erimning asl yurti bo‘lgan Sharqiy Prussiyaga ketdik... Qishda Berlinga kelganimizda Maria Puder oktyabr boshlarida vafot etganini eshitdik. Albatta, arazni-parazni unutdim va darhol onasini izlab topdim. Juda parishon edi, go‘yo oltmish yoshli ayolga o‘xshab qolgandi. Holbuki o‘sha paytlarda endigina qirq besh-qirq olti yoshlarda edi. Bizga aytib berishicha, Pragdan ketgandan keyin Maria o‘zida qandaydir o‘zgarishlarni his qilgan, doktorga borgan, homilador ekani ma’lum bo‘lgan. Avvaliga bundan juda mamnun bo‘lgan, ammo onasining barcha qistashlariga qaramay, bola kimdan ekanini aytmagan. Hamisha: «Keyin bilib olasan!» der va yaqinda qiladigan bir safar haqida gapirar ekan. Homiladorlikning oxirlariga yaqin sog‘lig‘i yomonlasha boshlagan, doktorlar tug‘ishni xavfli deb bilishgan, ancha ilgarilab ketgan ahvolga qaramay aralashmoqchi bo‘lishgan, Maria bolaga tegishlariga aslo rozi bo‘lmagan, keyin birdan ahvoli og‘irlashib, kasalxonaga yotgan. Shekilli, albumini ko‘p bo‘lgan... Ilgari boshidan o‘tkazgan kasallik ham vujudini larzaga solgan... Tug‘ishdan oldin bir necha marta butunlay hushini yo‘qotgan. Doktorlar aralashib bolani olishgan va tirik saqlab qolishgan; shunga qaramay, Mariyaga xurujlar kelishda davom etgan va bir haftadan keyin koma holatida vafot etgan. Hech narsa ayta olmagan. O‘lishini aslo taxmin qilmagan ekan. O‘zini bilgan eng so‘nggi daqiqalarida ham onasiga: «Bilganingda hayron qolasan; ammo keyin sen ham mamnun bo‘lasan!» kabi tushunib bo‘lmaydigan narsalarni der, hech odamning ismini aytmas ekan. Onasi Pragga ketishdan oldin qizi unga tez-tez bir turk haqida gapirganini eslaydi. Ammo na yuzini ko‘rgan, na ismini biladi... Bola to‘rt yoshgacha kasalxonalarda va parvarish uylarida qoldi, keyin buvisi o‘z yoniga oldi. Biroz nimjon va sokin qiz; lekin juda yoqimtoy... Siz ham shunday deb o‘ylamaysizmi?»

Turgan joyimda yiqilib tushadigandek bir holsizlik his qildim. Boshim aylanardi. Shunga qaramay tik turar va kulardim:

«Shu qizmi?» dedim va boshim bilan vagon derazasini ko‘rsatdim.

«Ha... Yoqimtoy emasmi? Shunchalik yaxshi xulqli va jimgina-ki!.. Kim bilsin, buvisi uni qanchalik sog‘ingandir!»

Ayol bularni aytarkan, hamisha yuzimga qarab turardi. Ko‘zlarida go‘yo dushmanona deyish mumkin bo‘lgan bir yaltirash bor edi.

Poyezd jo‘nash arafasida edi. Vagonga sakrab chiqdi.

Biroz keyin ikkovi yonma-yon derazada ko‘rindi. Bola loqayd bir tabassum bilan vokzalni va ora-sira meni tomosha qilardi. Keksa va semiz ayol meni hech ko‘zlarining halqasidan qo‘yib yubormasdi.

Poyezd jo‘nadi. Ularga qo‘limni silkitdim. Frau Dyopkening xoinona kulganini payqadim.

Bola ichkariga chekingandi...

Bularning hammasi kecha kechqurun bo‘ldi. Bu satrlarni yozayotgan paytimda oradan yigirma to‘rt soatdan sal ko‘proq vaqt o‘tgan.

Kecha kechasi bir soniya ham uxlay olmadim. To‘shakda chalqancha yotib, hamisha poyezddagi bolani o‘yladim. Vagonning silkinishlari bilan qimirlayotgan boshini ko‘rgandek bo‘lardim. Sochlari qalin bir bola boshi... Na ko‘zlarining, na sochlarining rangini, hatto na ismini bilardim. Unga hech e’tibor bermagandim. Yonginamda, bir qadam narida turgan bo‘lsa ham, bir marta qiziqib yuziga qaramagandim. Ajralayotganda qo‘lini ham siqmagandim. Hech narsa, e Xudoyim, o‘z qizim haqida hech narsa bilmasdim. Ayol shubhasiz ko‘p narsalarni sezgandi... Nega menga shunchalik xoinona qaragandi? Har holda nimanidir taxmin qilgandi... Va qizni olib ketdi... Hozir yo‘ldalar... G‘ildiraklar bir relsdan boshqasiga sakrarkan, qizimning uxlayotgan boshi sekin silkinadi...

Tinmay ularni o‘ylardim. Ammo nihoyat battarroq chiday olmadim va boshimdan uzoq tutmoqchi bo‘lgan xayol sekin, jimgina ko‘z oldimda paydo bo‘ldi: Maria Puder, mening Mo‘yna paltoli Madonnam, lablari chetidagi ingichka burilish va qora ko‘zlarining chuqur nigohlari bilan qarshimda turardi. Yuzida hech qanday ranjish, gina yo‘q edi. Balki biroz hayrat, ammo ko‘proq qiziqish va shafqat bilan menga qarardi. Holbuki menda uning nigohlarini qarshi olishga jur’at yo‘q edi. O‘n yil, roppa-rosa o‘n yil, bechora ruhimning butun ranjishi bilan bir o‘likdan jahlim chiqqan, bir o‘likni aybdor deb bilgandim... Uning xotirasiga bundan kattaroq haqorat qilish mumkinmidi? Hayotimning poydevori, maqsadi, sababi bo‘lgan kishidan o‘n yil davomida, hech ikkilanmay, nohaqlik qilishim mumkinligini hech o‘ylamay, shubhalangan edim. U haqda eng aqlga sig‘mas narsalarni tasavvur qilgan va bir lahza bo‘lsa ham to‘xtab: balki bunday qilishining va meni tashlab ketishining bir sababi bordir, demagandim. Holbuki sabablarning eng kattasi, eng qarshi turib bo‘lmaydigani — o‘lim bor ekan. Uyatimdan aqldan ozay derdim. Bir o‘likka nisbatan his qilinadigan alamli va foydasiz pushaymonlik bilan to‘lg‘anardim. Umrimning oxirigacha tiz cho‘kib, uning xotirasiga nisbatan qilgan jinoyatimning kafforatini to‘lashga harakat qilsam ham, buni baribir uddalay olmasligimni, insonlarning eng begunohiga ayblarning eng og‘irini — sevuvchi bir yurakni tashlab ketish xiyonatini yuklash aslo kechirilmasligini sezardim.

Bir necha soat avval menda uning bitta surati yo‘qligi uchun yuzini eslay olmayman, deb o‘ylagandim. Holbuki shu lahzada uni hayotligida ko‘rganimdan ham ancha jonliroq, tafsilotliroq ko‘rayotgandim. Aynan rasmdagidek biroz mahzun, biroz beparvo edi. Yuzi so‘lg‘inroq, ko‘zlari qoraroq edi. Pastki labi menga tomon cho‘zilar, og‘zi «Oh, Raif!» deyishga tayyorlanardi. Har qachongidan ham ko‘proq yashardi... Demak, o‘n yil oldin vafot etgan ekan? Men uni kutayotganimda, uyimni uni qabul qilishga tayyorlayotganimda vafot etgan ekan. Hech kimga hech narsa aytmay, meni imkonsizliklar ichida to‘lg‘antirmaslik, meni qiyinchilikka solmaslik uchun butun sirini birga olib vafot etgan ekan.

O‘n yildan beri unga nisbatan his qilgan g‘azabimning, atrofimga nisbatan o‘zimni o‘tib bo‘lmas devor ichiga olishimning haqiqiy sababini endi tushunardim: o‘n yil hech kamaymaydigan bir ishq bilan uni sevishda davom etgandim. Ichimga undan boshqa hech kimning kirishiga yo‘l qo‘ymagandim. Ammo endi uni har qachongidan ham ko‘proq sevardim. Qarshimdagi xayolga qo‘llarimni cho‘zar, qo‘llarini yana kaftlarimga olib isitmoqchi bo‘lardim. U bilan birga o‘tgan hayotimiz, o‘sha to‘rt-besh oylik vaqt barcha tafsilotlari bilan ko‘z oldimda edi. Har bir nuqtani, oramizda gaplashilgan har bir so‘zni eslardim. Ko‘rgazmada rasmini ko‘rishdan boshlab, «Atlantik»da qo‘shig‘ini tinglashimni, yonimga yaqinlashishini, botanika bog‘idagi sayrlarni, xonasida yuzma-yuz o‘tirishlarimizni, kasalligini yana bir martadan yashayotgandim. Butun bir hayotni boshdan-oyoq to‘ldiradigan darajada boy bo‘lgan xotiralar shunday qisqa vaqtga siqilgani uchun haqiqatdagisidan ham jonliroq, ta’sirliroq edi. Ular menga o‘n yildan beri bir lahza ham yashamaganimni; barcha harakatlarim, fikrlarim, hislarim mendan uzoq, bir begonaga tegishlidek mendan uzoq ekanini ko‘rsatardi. Asl «men» o‘ttiz besh yilga yaqinlashgan umrimda faqat uch-to‘rt oycha yashagan, keyin men bilan aloqasi bo‘lmagan ma’nosiz bir qiyofaning tubiga ko‘milib qolgandim.

Kecha kechqurun to‘shakda Maria bilan yuzma-yuz ekanimda tushundimki, men bilan munosabati bo‘lmagan bu vujudni, bu boshni ko‘tarib yurish bundan keyin menga yanada og‘irroq keladi. Ularni bir begonani boqqandek to‘ydiraman, u yoqdan bu yoqqa sudrayman va hamisha shafqat va nafrat bilan tomosha qilaman. Yana kecha kechqurun tushundimki, hayotimdan o‘sha ayol chiqib ketgandan keyin hamma narsa haqiqiyligini yo‘qotgan; men u bilan birga, balki undan ham oldin o‘lgan ekanman.

Uy ahli bugun erta hammasi birga sayrga ketishdi. Men betobligimni bahona qilib, uyda qoldim. Ertalabdan beri bularni yozyapman. Atrof qorong‘ilasha boshladi. Hali kelishmadi. Ammo hademay kulishib, baqirishib kirib kelishadi. Mening ular bilan nima aloqam bor? Oradagi barcha rishtalar, ruhlar birga bo‘lmagandan keyin nimani ifoda etadi? Yillardan beri hech kimga bir og‘iz so‘z aytmadim. Holbuki gaplashishga qanchalik muhtojman. Hamma narsani ichida bo‘g‘ishga majbur bo‘lish tiriklayin qabrga qamalishdan boshqa nima? Oh, Maria, nega sen bilan bir deraza chetida o‘tirib gaplasha olmaymiz? Nega shamolli kuz kechqurunlari jimgina yonma-yon yurib, ruhlarimizning gaplashayotganini tinglay olmaymiz? Nega yonimda emassan?

O‘n yildan beri, balki, bekorga hammadan qochibman, odamlarga ishonmaslikda nohaqlik qilibman. Izlaganimda, balki sen kabi birovni topishim mumkin edi. Hamma narsani o‘shanda bilganimda, balki vaqt o‘tishi bilan o‘rganib qolar, seni boshqalarda topishga harakat qilardim. Ammo bundan keyin hammasi tugadi. Asl katta va kechirilmas nohaqlikni senga nisbatan qilgandan keyin, hech narsani tuzatishni istamayman. Sen haqingda chiqargan noto‘g‘ri bir hukmga tayanib, barcha odamlarni aybdor deb bildim; ulardan qochdim. Bugun haqiqatni tushunyapman; ammo nafsimni abadiy yolg‘izlikka mahkum etishga majburman. Hayot faqat bir marta o‘ynaladigan qimor, men uni yutqazdim. Ikkinchi marta o‘ynay olmayman... Endi men uchun avvalgisidan ham battar hayot boshlanadi. Yana mashina kabi kechqurunlari xarid qilaman. Kim va nima ekanliklariga qiziqmaydigan odamlar bilan ko‘rishib, ularning so‘zlarini tinglayman. Hayotimning boshqacha bo‘lishiga imkon bormidi? Unday deb o‘ylamayman. Tasodif seni oldimga chiqarmaganida, yana xuddi shunday, ammo hamma narsadan bexabar yashab ketaverardim. Sen menga dunyoda boshqacha hayot ham mavjudligini, menda ruh ham borligini o‘rgatding. Buni oxirigacha yetkaza olmagan bo‘lsang, ayb senda emas... Menga chindan yashash imkonini bergan bir necha oy uchun senga rahmat. Mana shunday bir necha oy bir necha umrga teng emasmi?.. Vujudingning bir parchasi sifatida ortda qoldirgan farzanding, bizning qizimiz, yer yuzida otasi borligidan bexabar, uzoq joylarda kezib yuradi... Yo‘llarimiz bir marta kesishdi. Ammo u haqda hech narsa bilmayman. Na ismini, na turgan joyini. Shunga qaramay, xayolimda uni hamisha kuzatib boraman. Boshimda unga bir hayot yo‘li o‘ylab topib, yonida yuraman. Uning qanday ulg‘ayishini, qanday maktabga borishini, qanday kulishini va qanday o‘ylashini tasavvur qilib, bundan keyingi yillarimning yolg‘izligini to‘ldirishga harakat qilaman. Tashqarida shovqinlar bo‘lyapti. Har holda biznikilar qaytishdi. Hamon yozgim keladi. Lekin nima keragi bor? Shuncha yozdim, nima bo‘ldi? Bizning qizga ertaga boshqa daftar olib, buni yig‘ishtirib, yashirib qo‘yish kerak. Hamma narsani, hamma narsani, ayniqsa ruhimni hech topilmaydigan joylarga yashirish kerak...

Raif afandining daftari shu yerda tugardi. Boshqa sahifalarda hech qanday qayd, hech qanday yozuv yo‘q edi. Go‘yo katta qo‘rquv bilan yashirgan ruhini bir martagina tashqariga, bu daftarning varaqlariga aks ettirgan, undan keyin yana ichiga yopilib, yillab jim qolgandi. Tong otayotgandi. Bergan so‘zimni bajarish uchun daftarni cho‘ntagimga solib, bemorning uyiga bordim. Eshik ochilganda duch kelgan sarosima, ichkaridan kelayotgan yig‘ilar menga hamma narsani aytib berdi. Bir lahza qarorsiz turib kutdim. Raif afandini so‘nggi bir bor ko‘rmay ketishni istamasdim. Ammo bunga chiday olmasligimni, butun bir kecha hayotining eng jonli tomonlarini tomosha qilgan, hatto birga yashagan bu insonning birdan ma’nosiz bir uyumga aylanganini ko‘ra olmasligimni his qildim, sekin ko‘chaga chiqdim. Raif afandining o‘limi menga unchalik ta’sir qilmagandi. Ichimda uni yo‘qotgandek emas, aksincha endi topgandek bir tuyg‘u bor edi.

Kecha kechqurun menga: «Sen bilan hech mana bunday o‘tirib gaplasha olmadik!» degandi. Men endi bunday o‘ylamasdim. Kecha kechasi u bilan uzoq-uzoq gaplashgandim.

U bu dunyodan ketarkan, mening hayotimga boshqa hech bir insonga nasib etmaydigan darajada jonli tarzda kirib kelayotgandi. Bundan keyin uni hamisha yonimda topaman.

Shirkatda Raif afandining bo‘sh stoliga o‘tirdim va qora muqovali daftarini oldimga qo‘yib, yana bir bor o‘qiy boshladim.

1940-yil noyabr — 1941-yil fevral$kitap$, 670) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
