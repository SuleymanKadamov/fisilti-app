-- Baskervillar iti (uz) — Fısıltı çevirisi, asıl metin kamu malı (A. Conan Doyle, ö. 1930)
begin;
insert into public.editions (book_id, lang, title) values ('hound-baskervilles', 'uz', $kitap$Baskervillar iti$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'hound-baskervilles' and lang = 'uz' and idx >= 15;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 0, $kitap$1. Janob Sherlok Xolms$kitap$, $kitap$Odatda ertalab juda kech turadigan — tunni bedor o‘tkazgan, kam bo‘lmaydigan kunlarni hisobga olmaganda — janob Sherlok Xolms nonushta stoli yonida o‘tirardi. Men kamin oldidagi gilam ustida turib, kecha kechqurun mehmonimiz unutib qoldirib ketgan hassani qo‘limga oldim. Bu boshi do‘mboq, «Penang advokati» deb ataladigan xildagi chiroyli, yo‘g‘on yog‘och hassa edi. Boshining tagida enining deyarli bir dyuymga yetadigan keng kumush halqa bor edi. Unga «C.C.H.dagi do‘stlaridan James Mortimer, M.R.C.S.ga» degan yozuv va «1884» sanasi o‘yib yozilgan edi. Bu xuddi eski uslubdagi oilaviy shifokorlar olib yuradigan hassa edi: salobatli, mustahkam va kishiga ishonch bag‘ishlaydigan.

— Xo‘sh, Uotson, bundan qanday xulosa chiqarasiz?

Xolms menga orqasini o‘girib o‘tirar, men esa nima bilan bandligimni unga hech qanday bildirmagan edim.

— Nima qilayotganimni qayerdan bildingiz? Ensangizda ham ko‘zingiz bor shekilli.

— Hech bo‘lmasa, oldimda yaxshilab artilgan, kumush suvi yugurtirilgan qahvadon bor, — dedi u. — Lekin aytingchi, Uotson, mehmonimizning hassasidan nima xulosa chiqarasiz? Uni ko‘rmay qolishdek baxtsizlikka uchraganimiz va nima ish bilan kelganini ham bilmaganimiz uchun bu tasodifiy esdalik muhim ahamiyat kasb etadi. Qani, uni ko‘zdan kechirib, odamni ko‘z oldimda gavdalantirib bering-chi.

— Menimcha, — dedim men, hamrohimning usullariga imkonim boricha ergashib, — doktor Mortimer omadli, keksaroq shifokor, hurmat qozongan odam, aks holda uni tanigan kishilar unga bunday e’tirof belgisini bermas edilar.

— Yaxshi! — dedi Xolms. — Ajoyib!

— Yana menimcha, u, ehtimol, bemorlarini asosan piyoda borib ko‘radigan qishloq shifokori.

— Nega bunday deysiz?

— Chunki bu hassa aslida juda chiroyli bo‘lsa-da, shu darajada titilib ketganki, uni shahar shifokori olib yurishini sira tasavvur qilolmayman. Uchidagi qalin temir halqa yeyilib ketgan, demak, u bilan juda ko‘p yo‘l yurgani aniq.

— Mutlaqo to‘g‘ri! — dedi Xolms.

— Keyin yana «C.C.H.dagi do‘stlari» masalasi bor. Menimcha, bu qandaydir «Falon ov», ya’ni mahalliy ovchilar klubi bo‘lsa kerak; u, ehtimol, uning a’zolariga jarroh sifatida yordam bergan, ular ham buning evaziga unga kichik bir sovg‘a qilishgan.

— Rostini aytsam, Uotson, bugun o‘zingizdan o‘zib ketdingiz, — dedi Xolms stulini orqaga surib, sigaret tutatarkan. — Aytishim kerakki, mening kichik muvaffaqiyatlarim haqida yozishga marhamat qilgan barcha hikoyalaringizda o‘z qobiliyatingizni doim kamsitib keldingiz. Balki siz o‘zingiz nur sochmassiz, lekin nurni o‘tkazuvchisiz. Ba’zi odamlar daho bo‘lmasa-da, dahoni uyg‘otishda ajoyib qudratga ega bo‘ladilar. Tan olaman, azizim, sizdan juda qarzdorman.

U ilgari hech qachon bunday gap aytmagan edi va tan olishim kerakki, so‘zlari meni juda xursand qildi, chunki unga bo‘lgan hayratimga va uning usullarini odamlarga tanitish uchun qilgan urinishlarimga befarqligi ko‘p marta ko‘nglimga tekkan edi. Uning tizimini uning ma’qullashiga loyiq tarzda qo‘llay oladigan darajada o‘zlashtirganimdan ham faxrlandim. U hassani qo‘limdan olib, bir necha daqiqa oddiy ko‘z bilan ko‘zdan kechirdi. So‘ng qiziqish bilan sigaretini qo‘ydi va hassani deraza oldiga olib borib, uni yana lupa bilan ko‘rib chiqdi.

— Qiziq, lekin oddiy, — dedi u divanning o‘zi sevgan burchagiga qaytarkan. — Hassada albatta bir-ikkita ishora bor. Bu bizga bir nechta xulosa uchun asos beradi.

— Biror narsa nazarimdan chetda qoldimi? — so‘radim men biroz o‘zimga bino qo‘yib. — Umid qilamanki, muhim hech narsani o‘tkazib yubormaganman?

— Qo‘rqamanki, aziz Uotson, xulosalaringizning ko‘pi noto‘g‘ri edi. Meni uyg‘otasiz deganimda, ochig‘ini aytsam, sizning xatolaringizni payqab, ba’zan haqiqatga yo‘l topganimni nazarda tutgan edim. Bu safar butunlay xato qildingiz demoqchi emasman. Bu odam albatta qishloq shifokori. Va u ko‘p piyoda yuradi.

— Demak, men haq ekanman.

— Shu darajada.

— Lekin hammasi shu.

— Yo‘q, yo‘q, aziz Uotson, hammasi emas, aslo hammasi emas. Masalan, men shifokorga beriladigan sovg‘a ovchilar klubidan ko‘ra kasalxonadan kelishi ehtimoli kattaroq, deb aytgan bo‘lardim; kasalxona nomi oldiga «C.C.» harflari qo‘yilganda esa xayolga tabiiy ravishda «Charing-Kross» so‘zlari keladi.

— Balki haqdirsiz.

— Ehtimol shu tomonda. Agar buni ishchi faraz sifatida qabul qilsak, bu notanish mehmonimizni ko‘z oldimizda tiklash uchun yangi asosga ega bo‘lamiz.

— Mayli, «C.C.H.» haqiqatan «Charing-Kross kasalxonasi» degan ma’noni bildiradi, deylik. Yana qanday xulosalar chiqarishimiz mumkin?

— Hech narsa xayolingizga kelmayaptimi? Usullarimni bilasiz. Qo‘llang ularni!

— Faqat aniq bir xulosa xayolimga keladi: bu odam qishloqqa ketishdan oldin shaharda shifokorlik qilgan.

— Menimcha, biz bundan biroz uzoqroqqa borishimiz mumkin. Masalaga bu tomondan qarang. Bunday sovg‘a eng ko‘p qaysi munosabat bilan berilishi mumkin? Do‘stlari unga xayrixohliklari ramzini berish uchun qachon birlashadilar? Albatta, doktor Mortimer o‘z amaliyotini boshlash uchun kasalxona xizmatidan ketgan paytda. Sovg‘a berilganini bilamiz. Shahar kasalxonasidan qishloq amaliyotiga o‘tilganiga ishonamiz. Shunday ekan, sovg‘a shu o‘zgarish munosabati bilan berilgan, desak, xulosamizni haddan oshirgan bo‘lamizmi?

— Albatta, ehtimolga yaqin.

— Endi e’tibor bering: u kasalxonaning shtatdagi shifokorlaridan biri bo‘lishi mumkin emas edi, chunki bunday lavozimni faqat Londonda mustahkam o‘rnashib olgan odam egallay olardi, bunday odam esa qishloqqa sudralib ketmaydi. Unda u kim edi? Agar u kasalxonada bo‘lib, shtatda bo‘lmagan bo‘lsa, demak, faqat yordamchi jarroh yoki yordamchi shifokor bo‘lishi mumkin edi — ya’ni yuqori kurs talabasidan biroz ortiqroq. Va u besh yil oldin ketgan — sana hassada yozilgan. Shunday qilib, sizning o‘sha salobatli, o‘rta yoshli oilaviy shifokoringiz havoga uchib ketadi, aziz Uotson, uning o‘rniga o‘ttizdan oshmagan, xushmuomala, shuhratparast bo‘lmagan, parishonxotir va sevimli iti bor yigit paydo bo‘ladi. Itini esa taxminan terer’dan katta, mastifdan kichik deb ta’riflagan bo‘lardim.

Sherlok Xolms divanga suyanib, shiftga mayda, titroq tutun halqalarini puflar ekan, men ishonqiramay kuldim.

— Oxirgi qismini tekshirishga imkonim yo‘q, — dedim men, — lekin hech bo‘lmasa bu odamning yoshi va kasbiy faoliyati haqida bir nechta tafsilotni bilib olish qiyin emas. — Kichkina tibbiy javonimdan «Shifokorlar ma’lumotnomasi»ni olib, ismni topdim. Bir nechta Mortimer bor edi, lekin mehmonimiz bo‘lishi mumkin bo‘lgani faqat bittasi edi. Uning yozuvini ovoz chiqarib o‘qidim:

— «Mortimer, James, M.R.C.S., 1882, Grimpen, Dartmur, Devon. 1882-yildan 1884-yilgacha Charing-Kross kasalxonasida yordamchi jarroh. „Kasallik orqaga qaytishmi?“ nomli maqolasi bilan qiyosiy patologiya bo‘yicha Jekson mukofoti sovrindori. Shved patologiya jamiyatining muxbir a’zosi. „Atavizmning ba’zi g‘alati holatlari“ (Lancet, 1882), „Biz rivojlanyapmizmi?“ (Psixologiya jurnali, 1883-yil mart) maqolalari muallifi. Grimpen, Torsli va Xay-Barrou ruhoniylik okruglarining tibbiyot xodimi.»

— O‘sha mahalliy ovchilar klubi haqida hech narsa yo‘q, Uotson, — dedi Xolms shayton tabassum bilan, — lekin siz juda zukkolik bilan payqaganingizdek, qishloq shifokori. Menimcha, xulosalarimda ancha haqman. Sifatlarga kelsak, yanglishmasam, xushmuomala, shuhratparast bo‘lmagan va parishonxotir degan edim. Mening tajribamga ko‘ra, bu dunyoda faqat xushmuomala odam tashakkurnoma oladi, faqat shuhratparast bo‘lmagan odam London karyerasini tashlab qishloqqa ketadi va faqat parishonxotir odam xonangizda bir soat kutgandan keyin tashrif qog‘ozini emas, hassasini qoldirib ketadi.

— Iti-chi?

— Bu hassani xo‘jayini orqasidan ko‘tarib yurishga odatlangan. Hassa og‘ir bo‘lgani uchun it uni o‘rtasidan mahkam tishlagan va tishlarining izlari juda aniq ko‘rinib turibdi. Bu izlar orasidagi masofaga qaraganda, itning jag‘i menimcha terer uchun juda keng, mastif uchun esa yetarlicha keng emas. Bu... ha, xuddi shunday, bu jingalak junli spaniel.

U gapirar ekan, o‘rnidan turib, xonada u yoqdan bu yoqqa yurardi. Endi u deraza tokchasi oldida to‘xtadi. Ovozida shunday qat’iyat bor ediki, men hayron bo‘lib boshimni ko‘tardim.

— Azizim, bunga qanday qilib bunchalik ishonch hosil qila olasiz?

— Juda oddiy sababga ko‘ra: itning o‘zini ostonamizda ko‘rib turibman, mana, egasi qo‘ng‘iroqni chalyapti. Joyingizdan qimirlamang, iltimos, Uotson. U sizning kasbdoshingiz, bu yerda bo‘lishingiz menga yordam berishi mumkin. Mana, taqdirning dramatik lahzasi, Uotson: zinada hayotingizga qadam qo‘yib kelayotgan oyoq tovushini eshitasiz-u, yaxshilikkami yoki yomonlikkami — bilmaysiz. Ilm odami doktor James Mortimer jinoyatlar mutaxassisi Sherlok Xolmsdan nima so‘rarkin? Kiring!

Mehmonimizning tashqi ko‘rinishi meni hayron qoldirdi, chunki men odatdagi qishloq shifokorini kutgan edim. U juda baland bo‘yli, ozg‘in odam bo‘lib, bir-biriga yaqin joylashgan, tilla gardishli ko‘zoynagi ortidan yarqirab turgan ikki o‘tkir kulrang ko‘z orasidan tumshuqqa o‘xshash uzun burni chiqib turardi. U kasbiga mos, lekin ancha beparvo kiyingan edi: syurtugi rangi o‘chgan, shimining pochalari titilgan edi. Yosh bo‘lishiga qaramay, uzun beli allaqachon bukchaygan, boshini oldinga cho‘zib, xayrixohlik bilan atrofni ko‘zdan kechirib yurardi. Ichkariga kirishi bilan ko‘zi Xolmsning qo‘lidagi hassaga tushdi va quvonch bilan xitob qilib unga qarab yugurdi.

— Juda xursandman, — dedi u. — Uni shu yerda qoldirdimmi yoki Kemachilik idorasidami, aniq bilmasdim. Bu hassani dunyoni bersalar ham yo‘qotishni istamayman.

— Sovg‘a ekan-da, — dedi Xolms.

— Ha, ser.

— Charing-Kross kasalxonasidanmi?

— U yerdagi bir-ikki do‘stimdan, uylanganim munosabati bilan.

— Ey-y, bu yomon bo‘ldi! — dedi Xolms boshini chayqab.

Doktor Mortimer ko‘zoynagi ortidan biroz hayratlanib ko‘zlarini pirpiratdi.

— Nega yomon bo‘ldi?

— Faqat bizning kichik xulosalarimizni buzib qo‘ydingiz. Uylandim dedingizmi?

— Ha, ser. Uylandim va shu sababli kasalxonadan ketdim, u bilan birga maslahatchi shifokor bo‘lish umidlaridan ham voz kechdim. O‘z uyimni qurishim kerak edi.

— Qo‘ying, demak, unchalik ham xato qilmagan ekanmiz, — dedi Xolms. — Xo‘sh, doktor James Mortimer...

— Mister, ser, mister — kamtarin bir M.R.C.S.

— Va, aftidan, aniq fikrlaydigan odam.

— Ilm bilan havaskorlarcha shug‘ullanuvchi, mister Xolms, buyuk noma’lum ummon sohilidan chig‘anoq teruvchi. O‘ylaymanki, men mister Sherlok Xolms bilan gaplashyapman, va...

— Yo‘q, bu mening do‘stim doktor Uotson.

— Tanishganimdan xursandman, ser. Ismingizni do‘stingizning ismi bilan birga tilga olinganini eshitganman. Siz meni juda qiziqtirasiz, mister Xolms. Bunchalik uzunchoq bosh suyagini yoki qosh suyaklarining bunchalik aniq rivojlanganini kutmagan edim. Barmog‘imni tepa suyagingiz choki bo‘ylab yurgizib ko‘rsam, qarshi bo‘lmaysizmi? Bosh suyagingizning gipsdan qolipi, ser, asli qo‘lga kirguncha, har qanday antropologiya muzeyining bezagi bo‘lardi. Xushomad qilish niyatim yo‘q, lekin tan olaman, bosh suyagingizga havasim keladi.

Sherlok Xolms g‘alati mehmonimizga qo‘li bilan stul ko‘rsatdi.

— Sezyapmanki, ser, men o‘z sohamda qanday bo‘lsam, siz ham o‘z fikr doirangizda shunday ishqibozsiz, — dedi u. — Ko‘rsatkich barmog‘ingizdan sigaretlaringizni o‘zingiz o‘rashingizni payqayapman. Bemalol bittasini tutatavering.

Odam qog‘oz va tamaki chiqarib, hayratlanarli epchillik bilan tamakini qog‘ozga o‘radi. Uning hasharot mo‘ylovlari kabi chaqqon va bezovta uzun, titroq barmoqlari bor edi.

Xolms jim edi, lekin uning u yoqdan bu yoqqa chaqnab o‘tayotgan qisqa nigohlari bu g‘alati hamsuhbatimizga qanchalik qiziqayotganini menga ko‘rsatib turardi.

— O‘ylaymanki, ser, — dedi u nihoyat, — kecha kechqurun va bugun meni yo‘qlab kelish sharafini faqat bosh suyagimni tekshirish uchungina ko‘rsatmagandirsiz?

— Yo‘q, ser, yo‘q; garchi buni ham qilish imkoniyatiga ega bo‘lganimdan xursand bo‘lsam-da. Sizning oldingizga keldim, mister Xolms, chunki o‘zimning amaliy odam emasligimni bilaman va birdaniga juda jiddiy va g‘ayrioddiy muammoga duch keldim. Sizni Yevropadagi ikkinchi eng yirik mutaxassis deb bilganim uchun...

— Shundaymi, ser! Birinchilik sharafi kimga tegishli ekanini so‘rasam bo‘ladimi? — so‘radi Xolms biroz qattiqroq ohangda.

— Aniq ilmiy fikrlaydigan odamga musyo Bertilonning ishlari doim juda yoqadi.

— Unda unga murojaat qilganingiz ma’qul emasmi?

— Aniq ilmiy fikrlaydigan odamga, dedim, ser. Lekin amaliy ishlarda siz yagona ekaningizni hamma tan oladi. Umid qilamanki, ser, beixtiyor...

— Ozgina, — dedi Xolms. — Menimcha, doktor Mortimer, ortiqcha gapni qo‘yib, mendan yordam so‘rayotgan muammoingiz aynan nimadan iboratligini ochiq-oydin aytib bersangiz, oqilona ish qilgan bo‘lardingiz.$kitap$, 1102) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 1, $kitap$2. Baskervillar la’nati$kitap$, $kitap$— Cho‘ntagimda bir qo‘lyozma bor, — dedi doktor James Mortimer.

— Xonaga kirganingizda payqagan edim, — dedi Xolms.

— Bu eski qo‘lyozma.

— Agar soxta bo‘lmasa, o‘n sakkizinchi asr boshlariga oid.

— Buni qanday ayta olasiz, ser?

— Gapirgan butun vaqtingiz davomida uning bir-ikki dyuymini ko‘zdan kechirishimga imkon berdingiz. Hujjatning sanasini o‘n yil chamasi aniqlikda ayta olmaydigan mutaxassis — bechora mutaxassisdir. Balki bu mavzudagi kichik tadqiqotimni o‘qigandirsiz. Men 1730-yil deyman.

— Aniq sanasi 1742-yil. — Doktor Mortimer uni ko‘krak cho‘ntagidan chiqardi. — Bu oilaviy hujjatni menga taxminan uch oy oldin to‘satdan va fojiali vafoti Devonshirda katta shov-shuvga sabab bo‘lgan ser Charlz Baskervil ishonib topshirgan edi. Aytishim mumkinki, men uning shifokori bo‘lish bilan birga shaxsiy do‘sti ham edim. U irodali, aqlli, amaliy va xuddi men kabi xayolparastlikdan yiroq odam edi, ser. Shunga qaramay, u bu hujjatni juda jiddiy qabul qilgan, aqli esa oxir-oqibat boshiga tushgan aynan shunday yakunga tayyor edi.

Xolms qo‘lyozmani olish uchun qo‘lini cho‘zdi va uni tizzasiga yoydi.

— E’tibor bering, Uotson, uzun va qisqa «s» harflari navbatma-navbat ishlatilgan. Bu sanani aniqlashimga yordam bergan bir nechta belgilardan biri.

Men uning yelkasi osha sarg‘aygan qog‘oz va o‘chib ketgan yozuvga qaradim. Tepasida «Baskervil-Xoll» deb yozilgan, pastda esa yirik, qiyshiq raqamlar bilan «1742» deyilgan edi.

— Qandaydir bayonga o‘xshaydi.

— Ha, bu Baskervillar oilasida yurgan bir rivoyatning bayoni.

— Lekin tushunishimcha, siz men bilan maslahatlashmoqchi bo‘lgan narsa yangiroq va amaliyroq masala?

— Juda yangi. Juda amaliy, shoshilinch masala, yigirma to‘rt soat ichida hal qilinishi kerak. Lekin qo‘lyozma qisqa va ish bilan chambarchas bog‘liq. Ruxsatingiz bilan uni sizga o‘qib beraman.

Xolms kreslosiga suyandi, barmoq uchlarini bir-biriga tiradi va taqdirga tan bergandek ko‘zlarini yumdi. Doktor Mortimer qo‘lyozmani yorug‘likka o‘girdi va ingichka, xirillagan ovozda quyidagi g‘alati, qadimiy hikoyani o‘qidi:

«Baskervillar itining kelib chiqishi haqida ko‘p gaplar aytilgan; lekin men Xyugo Baskervilning to‘g‘ridan-to‘g‘ri avlodidan bo‘lganim va bu hikoyani otamdan, u esa o‘z otasidan eshitgani uchun, uni bu yerda bayon qilinganidek sodir bo‘lganiga butun qalbim bilan ishongan holda yozib qoldirdim. Va o‘g‘illarim, ishonishingizni istaymanki, gunohni jazolovchi o‘sha Adolat uni katta marhamat bilan kechira ham oladi, duo va tavba bilan ko‘tarib bo‘lmaydigan darajada og‘ir la’nat yo‘q. Shunday ekan, bu hikoyadan o‘tmish mevalaridan qo‘rqmaslikni, aksincha, kelajakda ehtiyotkor bo‘lishni o‘rganingki, oilamiz shunchalik azob chekkan o‘sha razil ehtiroslar yana bo‘shab, bizni halokatga olib bormasin.

Bilingki, Buyuk Isyon davrida (uning tarixini olim lord Klarendon yozganini sizlarga chin dildan tavsiya qilaman) bu Baskervil mulki shu nomdagi Xyugoning qo‘lida edi va uning g‘oyat yovvoyi, so‘kong‘ich va xudosiz odam bo‘lganini inkor etib bo‘lmaydi. Rostini aytganda, qo‘shnilari buni kechirishlari mumkin edi, chunki u yerlarda hech qachon avliyolar yetishib chiqmagan; lekin unda shunday erka va shafqatsiz bir tabiat bor ediki, nomi butun G‘arbda zarbulmasalga aylangan edi. Rivoyat qilishlaricha, bu Xyugo Baskervil yerlari yaqinida yeri bo‘lgan bir dehqonning qiziga oshiq bo‘lib qoldi (agar shunday qorong‘i ehtirosni shunday yorug‘ nom bilan atash mumkin bo‘lsa). Lekin yosh qiz odobli va yaxshi nom qozongan bo‘lgani uchun, uning yomon dovrug‘idan qo‘rqib, undan doim qochardi. Shunday qilib, bir Mikoil kuni bu Xyugo besh-olti bekorchi va yovuz o‘rtog‘i bilan fermaga yashirincha tushib, qizni olib qochdi; qizning otasi va akalari uyda yo‘q edi, Xyugo buni juda yaxshi bilardi. Qizni qasrga olib kelganlaridan keyin uni yuqoridagi xonaga qamab qo‘ydilar, Xyugo va do‘stlari esa har kechagidek uzoq ichkilikbozlikka o‘tirdilar. Yuqoridagi bechora qiz pastdan chiqayotgan qo‘shiqlar, qichqiriqlar va dahshatli so‘kinishlardan aqldan ozay dedi, chunki aytishlaricha, Xyugo Baskervil mast bo‘lganida shunday so‘zlarni aytardiki, ular aytgan kishini urib yiqitardi. Nihoyat, qo‘rquv zo‘ridan u eng jasur va eng chaqqon erkakni ham cho‘chitadigan ishni qildi: janubiy devorni qoplagan (hozir ham qoplab turgan) pechakka yopishib, tom bo‘g‘otidan pastga tushdi va botqoqlik orqali uyiga qarab yo‘l oldi; qasr bilan otasining fermasi orasida uch farsaxlik yo‘l bor edi.

Oradan ko‘p o‘tmay Xyugo mehmonlarini qoldirib, asiriga ovqat va ichimlik — balki boshqa yomonroq narsalar ham — olib chiqdi va qafasni bo‘sh, qushni esa uchib ketgan holda topdi. Shunda, aytishlaricha, unga go‘yo shayton kirgandek bo‘ldi: zinadan ziyofat zaliga yugurib tushib, katta stol ustiga sakradi, ko‘zalar va laganlar oldidan uchib ketdi va butun davra oldida, agar qizni quvib yeta olsa, o‘sha kechaning o‘zida jonini va tanini Yovuzlik Kuchlariga topshirishga baland ovozda qasam ichdi. Ayshchilar uning g‘azabidan dahshatga tushib turganlarida, ulardan biri, boshqalardan yovuzroq yoki, ehtimol, mastroq bo‘lgani, qizning ortidan itlarni qo‘yib yuborish kerak, deb baqirdi. Shunda Xyugo uydan yugurib chiqib, otboqarlariga biyasini egarlashni va itlarni chiqarishni buyurdi, itlarga qizning ro‘molini hidlatib, ularni izga soldi va oy yorug‘ida botqoqlik bo‘ylab chopib ketdi.

Ayshchilar bir muddat og‘izlarini ochib turib qoldilar, bunchalik shoshilib qilingan ishlarning barchasini tushuna olmadilar. Lekin ko‘p o‘tmay garang aqllari botqoqlikda qilinmoqchi bo‘lgan ishning mohiyatini angladi. Hamma yoq to‘s-to‘polon bo‘lib ketdi: kimdir to‘pponchasini, kimdir otini, kimdir yana bir shisha sharob so‘radi. Nihoyat, telba aqllariga bir oz es kirdi va hammalari, o‘n uch kishi, otlarga minib, ta’qibga tushdilar. Tepalarida oy charaqlab turar, ular esa yonma-yon tez ot surib, qiz uyiga yetib olmoqchi bo‘lsa, albatta yurishi kerak bo‘lgan yo‘ldan borar edilar.

Ular bir-ikki mil yurganlarida, botqoqlikda tunda qo‘y boqadigan cho‘ponlardan birining yonidan o‘tdilar va undan ovni ko‘rgan-ko‘rmaganini so‘radilar. Rivoyatga ko‘ra, u odam qo‘rquvdan shunday es-hushini yo‘qotgan ediki, zo‘rg‘a gapira olardi; lekin nihoyat, baxtsiz qizni, izida itlar bilan, rostdan ham ko‘rganini aytdi. „Lekin men bundan ko‘prog‘ini ko‘rdim, — dedi u, — chunki Xyugo Baskervil qora biyasida yonimdan o‘tdi, uning ortidan esa shunday do‘zax iti ovoz chiqarmay chopib borardiki, Xudo saqlasin, bunaqasi hech qachon mening izimdan tushmasin.“ Mast beklar cho‘ponni so‘kib, yo‘llarida davom etdilar. Lekin tez orada ularning badani muzlab ketdi, chunki botqoqlik orqali dupur-dupur ot tuyog‘i ovozi keldi va oq ko‘pikka belangan qora biya, jilovi sudralib, egari bo‘m-bo‘sh holda yonlaridan o‘tib ketdi. Shunda ayshchilar bir-biriga yaqinlashib ot surdilar, chunki ularni katta qo‘rquv qamrab olgan edi; lekin baribir botqoqlik bo‘ylab ta’qibni davom ettirdilar, garchi har biri yolg‘iz bo‘lganida otining boshini bajonidil orqaga burgan bo‘lardi. Shu tariqa sekin ot surib, nihoyat itlarga yetib keldilar. Jasorati va zoti bilan mashhur bu itlar botqoqlikdagi, biz „goyal“ deb ataydigan chuqur jarlik boshida to‘planib g‘ingshib turardilar: ba’zilari sekin chekinib ketar, ba’zilari esa yollari hurpayib, ko‘zlari olaygan holda oldilaridagi tor vodiyga tikilib turardi.

Davra to‘xtadi; taxmin qilganingizdek, yo‘lga chiqqandagidan ancha hushyorroq edilar. Ularning ko‘pchiligi aslo oldinga yurishni istamadi, lekin uchtasi, eng jasurlari yoki, ehtimol, eng mastlari, jarlikdan pastga ot surdi. Jarlik keng maydonga ochilar edi, u yerda qadim zamonlarda unutilgan qandaydir xalqlar tiklagan, hozir ham ko‘rinib turgan o‘sha katta toshlardan ikkitasi turardi. Oy maydonni yorqin yoritib turar, uning o‘rtasida esa baxtsiz qiz qo‘rquv va charchoqdan jon bergan holda yiqilgan joyida yotardi. Lekin bu uch telba kayfsafochining sochlarini tikka qilgan narsa uning jasadini ko‘rish ham, yonida yotgan Xyugo Baskervilning jasadini ko‘rish ham emas edi; dahshat shunda ediki, Xyugoning tepasida, uning bo‘g‘zini g‘ajib, jirkanch bir maxluq turardi — it shaklidagi, lekin biror bandaning ko‘zi hech qachon ko‘rmagan darajada katta, qop-qora yirtqich. Ular qarab turganlarida maxluq Xyugo Baskervilning bo‘g‘zini yulib oldi va yonib turgan ko‘zlarini va so‘lagi oqib turgan jag‘ini ularga qaratganda, uchovlari qo‘rquvdan chinqirib, jon saqlash uchun, hamon qichqirgancha, botqoqlik bo‘ylab qochdilar. Aytishlaricha, ulardan biri ko‘rgan narsasidan o‘sha kechasiyoq o‘ldi, qolgan ikkisi esa umrining oxirigacha siniq odam bo‘lib qoldi.

O‘g‘illarim, o‘shandan beri oilani shunchalik qattiq azoblagani aytiladigan itning paydo bo‘lishi haqidagi hikoya ana shu. Agar men uni yozib qoldirgan bo‘lsam, buning sababi shuki, aniq ma’lum bo‘lgan narsa faqat shama qilingan va taxmin qilingan narsadan kamroq qo‘rqinchlidir. Oilaning ko‘p a’zolari to‘satdan, qonli va sirli tarzda, baxtsiz o‘lim topganini ham inkor etib bo‘lmaydi. Lekin biz Muqaddas Kitobda tahdid qilingan o‘sha uchinchi yoki to‘rtinchi avloddan nariga begunohlarni abadiy jazolamaydigan Xudoning cheksiz marhamatiga panoh topishimiz mumkin. O‘g‘illarim, sizlarni o‘sha Taqdirga topshiraman va ehtiyot yuzasidan yovuzlik kuchlari avjga chiqadigan qorong‘i soatlarda botqoqlikni kesib o‘tishdan saqlanishingizni maslahat beraman.

[Bu Xyugo Baskervildan o‘g‘illari Rodjer va Jonga, singillari Elizabetga bu haqda hech narsa demasliklari tayinlangan holda.]»

Doktor Mortimer bu g‘alati hikoyani o‘qib bo‘lgach, ko‘zoynagini peshonasiga surib, janob Sherlok Xolmsga tikildi. Xolms esnadi va sigaretining qoldig‘ini olovga otdi.

— Xo‘sh? — dedi u.

— Sizga qiziq tuyulmayaptimi?

— Ertaklar yig‘uvchiga qiziq.

Doktor Mortimer cho‘ntagidan buklangan gazetani chiqardi.

— Endi, mister Xolms, sizga biroz yangiroq narsani beramiz. Bu shu yilning 14-mayidagi «Devon County Chronicle» gazetasi. Unda shu sanadan bir necha kun oldin sodir bo‘lgan ser Charlz Baskervilning o‘limi yuzasidan aniqlangan faktlarning qisqacha bayoni bor.

Do‘stim biroz oldinga engashdi, yuzi diqqatli tus oldi. Mehmonimiz ko‘zoynagini to‘g‘riladi va o‘qiy boshladi:

«Kelgusi saylovlarda O‘rta Devondan Liberallarning ehtimoliy nomzodi sifatida nomi tilga olingan ser Charlz Baskervilning yaqinda to‘satdan vafot etishi butun grafligimizni qayg‘uga soldi. Ser Charlz Baskervil-Xollda nisbatan qisqa muddat yashagan bo‘lsa-da, xushfe’lligi va g‘oyat saxiyligi bilan u bilan muloqotda bo‘lgan barchaning mehri va hurmatini qozongan edi. Yangi boylar ko‘paygan bu kunlarda, og‘ir kunlarga tushib qolgan qadimgi grafllik oilasining bir farzandi o‘z boyligini o‘zi orttirib, nasl-nasabining so‘ngan ulug‘vorligini qayta tiklash uchun uni o‘zi bilan olib qaytgani kishi ko‘nglini ko‘taradi. Ma’lumki, ser Charlz Janubiy Afrikadagi oldi-sotdilarda katta pul ishlagan edi. Charx o‘zlariga qarshi aylanguncha davom etaveradiganlardan oqilonaroq yo‘l tutib, u daromadini naqd qilib, u bilan Angliyaga qaytgan edi. Uning Baskervil-Xollga ko‘chib kelganiga atigi ikki yil bo‘ldi va uning o‘limi bilan to‘xtab qolgan qayta qurish va obodonlashtirish rejalari qanchalik katta bo‘lgani hammaning og‘zida. O‘zining farzandi bo‘lmagani uchun u butun atrof-mintaqa o‘zining hayotligidayoq uning omadidan bahramand bo‘lishini ochiq istardi va ko‘pchilikning uning bevaqt o‘limidan qayg‘urishga shaxsiy sabablari bo‘ladi. Uning mahalliy va graflik xayriya muassasalariga qilgan saxiy xayr-ehsonlari bu sahifalarda tez-tez yoritib kelingan.

Ser Charlzning o‘limi bilan bog‘liq holatlar tergov natijasida to‘liq oydinlashdi deb bo‘lmaydi, lekin hech bo‘lmasa mahalliy xurofot keltirib chiqargan mish-mishlarga barham berish uchun yetarlicha ish qilindi. Qotillikdan shubhalanish yoki o‘lim tabiiy sabablardan boshqa narsadan bo‘lishi mumkinligini tasavvur qilish uchun hech qanday asos yo‘q. Ser Charlz beva erkak edi va ba’zi jihatlardan g‘alati fikrlaydigan odam bo‘lgan deyish mumkin. Katta boyligiga qaramay, u shaxsiy didida sodda edi va Baskervil-Xolldagi ichki xizmatkorlari Berrimor ismli er-xotindan iborat edi: er boshqaruvchi, xotini esa uy bekasi vazifasini bajarardi. Bir necha do‘stlarning ko‘rsatmalari bilan tasdiqlangan ularning guvohliklari ser Charlzning sog‘lig‘i bir muncha vaqtdan beri yomonlashganini, ayniqsa rang o‘zgarishi, hansirash va asabiy tushkunlikning o‘tkir xurujlarida namoyon bo‘ladigan qandaydir yurak xastaligini ko‘rsatadi. Marhumning do‘sti va shifokori doktor James Mortimer ham xuddi shu mazmunda ko‘rsatma berdi.

Ishning faktlari oddiy. Ser Charlz Baskervil har kecha yotishdan oldin Baskervil-Xollning mashhur tis xiyobonida sayr qilishni odat qilgan edi. Berrimorlarning ko‘rsatmalari bu uning odati bo‘lganini ko‘rsatadi. To‘rtinchi may kuni ser Charlz ertasi kuni Londonga jo‘nash niyatini aytib, Berrimorga yuklarini tayyorlashni buyurgan edi. O‘sha kechasi u odatdagidek tungi sayrga chiqdi, bu sayr chog‘ida u sigara chekishni odat qilgan edi. U boshqa qaytmadi. Soat o‘n ikkida qasr eshigini hamon ochiq ko‘rgan Berrimor xavotirga tushib, fonusni yoqdi va xo‘jayinini qidirib ketdi. Kun yomg‘irli bo‘lgan edi va ser Charlzning oyoq izlarini xiyobon bo‘ylab osongina kuzatish mumkin edi. Bu yo‘lakning o‘rtasida botqoqlikka chiqadigan darvoza bor. Ser Charlz bu yerda bir oz turganiga oid belgilar bor edi. So‘ng u xiyobon bo‘ylab yurgan va jasadi uning narigi chetida topilgan. Izohlanmagan bir fakt — Berrimorning aytishicha, xo‘jayinining izlari botqoqlik darvozasidan o‘tgan paytdan boshlab o‘z ko‘rinishini o‘zgartirgan va u yerdan nariga oyoq uchida yurganga o‘xshagan. Merfi ismli lo‘li ot savdogari o‘sha paytda botqoqlikda, uncha uzoq bo‘lmagan joyda bo‘lgan, lekin o‘z e’tirofiga ko‘ra, ancha mast bo‘lgan. U qichqiriqlarni eshitganini aytadi, lekin ular qaysi tomondan kelganini ayta olmaydi. Ser Charlzning tanasida zo‘ravonlikning hech qanday izi topilmadi va shifokorning ko‘rsatmasi yuzning deyarli aql bovar qilmaydigan darajada qiyshayganini ko‘rsatgan bo‘lsa-da — shu darajadaki, doktor Mortimer avvaliga oldida yotgan odam haqiqatan o‘z do‘sti va bemori ekaniga ishongisi kelmagan, — bu hansirash va yurak yetishmovchiligidan o‘lim holatlarida kam uchramaydigan alomat ekani tushuntirildi. Bu izoh uzoq vaqtdan beri mavjud organik kasallikni ko‘rsatgan murdani yorib tekshirish bilan ham tasdiqlandi va tergov hay’ati tibbiy dalillarga muvofiq hukm chiqardi. Bu yaxshi, chunki ser Charlzning merosxo‘ri qasrga o‘rnashishi va shunchalik achinarli tarzda to‘xtab qolgan xayrli ishlarni davom ettirishi g‘oyat muhim ekani aniq. Agar tergovchining bu oddiy xulosasi ish yuzasidan pichirlab aytilayotgan romantik hikoyalarga nihoyat chek qo‘ymaganida, Baskervil-Xollga yashovchi topish qiyin bo‘lishi mumkin edi. Ma’lum bo‘lishicha, eng yaqin qarindosh, agar hali tirik bo‘lsa, ser Charlz Baskervilning ukasining o‘g‘li mister Genri Baskervildir. Yigitdan oxirgi marta xabar olinganida u Amerikada bo‘lgan va unga bu baxtli xabarni yetkazish maqsadida surishtiruvlar boshlangan.»

Doktor Mortimer gazetani qayta buklab, cho‘ntagiga soldi.

— Ser Charlz Baskervilning o‘limiga oid ommaga ma’lum faktlar ana shular, mister Xolms.

— Diqqatimni shubhasiz qiziqarli jihatlari bor ishga qaratganingiz uchun sizga minnatdorchilik bildirishim kerak, — dedi Sherlok Xolms. — O‘sha paytda gazetalardagi ba’zi sharhlarni payqagan edim, lekin Vatikan kameyalari degan o‘sha kichik ish bilan juda band edim va Papani mamnun qilish tashvishida bir nechta qiziq ingliz ishlarining izini yo‘qotib qo‘ydim. Bu maqolada ommaga ma’lum barcha faktlar bor, deysizmi?

— Ha.

— Unda menga shaxsiy faktlarni aytib bering. — U suyanib, barmoq uchlarini tiradi va yuziga eng beparvo, eng sudyaona ifodani berdi.

— Buni qilar ekanman, — dedi kuchli hayajon belgilarini ko‘rsata boshlagan doktor Mortimer, — hech kimga aytmagan narsamni gapiryapman. Uni tergovdan yashirganimning sababi shuki, ilm odami xalq orasidagi xurofotni ma’qullayotgandek ko‘rinadigan holatga tushishdan cho‘chiydi. Yana bir sababim, gazeta aytganidek, allaqachon ancha qo‘rqinchli dovrug‘i bor Baskervil-Xoll bu dovrug‘ni oshiradigan biror narsa qilinsa, albatta bo‘sh qolishi edi. Shu ikki sababga ko‘ra bilganimdan biroz kamroq aytishga haqqim bor deb o‘yladim, chunki bundan hech qanday amaliy foyda chiqmasdi; lekin siz bilan to‘liq ochiq bo‘lmasligim uchun hech qanday sabab yo‘q.

Botqoqlikda aholi juda siyrak, bir-biriga yaqin yashovchilar esa tez-tez uchrashib turadi. Shu sababli men ser Charlz Baskervilni ko‘p ko‘rardim. Lafter-Xolldagi mister Franklend va tabiatshunos mister Steplton bundan mustasno, ko‘p millar atrofida boshqa ma’lumotli odam yo‘q. Ser Charlz kamgap odam edi, lekin uning kasalligi tasodifan bizni bir-birimizga yaqinlashtirdi, ilmga bo‘lgan umumiy qiziqishimiz esa yaqinligimizni saqlab qoldi. U Janubiy Afrikadan ko‘p ilmiy ma’lumotlar olib kelgan edi va biz bushmen va gotentotlarning qiyosiy anatomiyasini muhokama qilib, ko‘p yoqimli oqshomlarni birga o‘tkazganmiz.

So‘nggi bir necha oy ichida ser Charlzning asablari uzilish darajasiga yetgani menga tobora ayon bo‘lib bordi. U sizga o‘qib bergan rivoyatni haddan tashqari ko‘ngliga olgan edi — shu darajadaki, o‘z yerlarida sayr qilsa ham, hech narsa uni kechasi botqoqlikka chiqishga ko‘ndira olmasdi. Sizga qanchalik aql bovar qilmaydigan tuyulmasin, mister Xolms, u oilasi tepasida dahshatli taqdir osilib turganiga chin dildan ishonardi, uning ajdodlari haqida aytib bera oladigan voqealar ham, rostini aytsam, ko‘ngilni ko‘taradigan emas edi. Qandaydir dahshatli mavjudot haqidagi fikr uni doim ta’qib qilardi va u mendan bir necha bor tungi bemor ko‘rishga borganimda biror g‘alati maxluqni ko‘rgan yoki it uvillashini eshitgan-eshitmaganimni so‘ragan. Oxirgi savolni u menga bir necha marta bergan va har safar hayajondan titrayotgan ovoz bilan.

Halokatli voqeadan taxminan uch hafta oldin bir oqshom aravada uning uyiga borganimni yaxshi eslayman. U tasodifan qasr eshigi oldida turgan edi. Men aravachamdan tushib, uning qarshisida turgan edim, ko‘zlari yelkam osha bir nuqtaga qadalib, eng dahshatli vahima ifodasi bilan ortimga tikilganini ko‘rdim. Men darhol o‘girildim va xiyobon boshidan o‘tib ketayotgan katta qora buzoqqa o‘xshash nimanidir bir lahzagina ko‘rib qoldim. U shunchalik hayajonlangan va qo‘rqib ketgan ediki, men hayvon turgan joyga borib atrofni qarab chiqishga majbur bo‘ldim. Lekin u g‘oyib bo‘lgan edi va bu voqea uning ruhiyatiga juda yomon ta’sir qilganga o‘xshardi. Men butun oqshom uning yonida qoldim va o‘sha paytda, ko‘rsatgan hayajonini tushuntirish uchun, birinchi kelganimda sizga o‘qib bergan hikoyani menga omonat qilib berdi. Bu kichik voqeani aytayotganimning sababi, keyin sodir bo‘lgan fojia nuqtai nazaridan u biroz ahamiyat kasb etadi; lekin o‘shanda men bu masala mutlaqo arzimas va uning hayajoni asossiz ekaniga ishongan edim.

Ser Charlzning Londonga ketmoqchi bo‘lishi mening maslahatim bilan edi. Uning yuragi xasta ekanini bilardim va u yashayotgan doimiy tashvish, sababi qanchalik xayoliy bo‘lmasin, sog‘lig‘iga jiddiy ta’sir qilayotgani aniq edi. Shahar ko‘ngilochar joylari orasida o‘tgan bir necha oy uni butunlay yangi odam qilib qaytaradi, deb o‘yladim. Uning sog‘lig‘idan juda xavotirda bo‘lgan umumiy do‘stimiz mister Steplton ham shu fikrda edi. Oxirgi lahzada esa bu dahshatli falokat yuz berdi.

Ser Charlz vafot etgan kechasi jasadni topgan boshqaruvchi Berrimor otboqar Perkinsni otda menga yubordi va men kech tungacha uxlamay o‘tirganim uchun voqeadan keyin bir soat ichida Baskervil-Xollga yetib bordim. Tergovda tilga olingan barcha faktlarni tekshirdim va tasdiqladim. Tis xiyoboni bo‘ylab izlarni kuzatdim, botqoqlik darvozasi oldida u kutgandek ko‘ringan joyni ko‘rdim, o‘sha nuqtadan keyin izlar shaklining o‘zgarganini qayd etdim, yumshoq shag‘al ustida Berrimornikidan boshqa iz yo‘qligini belgiladim va nihoyat men kelgunimcha hech kim tegmagan jasadni sinchiklab ko‘zdan kechirdim. Ser Charlz yuztuban yotar, qo‘llari ikki tomonga yoyilgan, barmoqlari yerga botgan, yuz qiyofasi qandaydir kuchli tuyg‘udan shu darajada buzilgan ediki, bu u ekaniga qasam ichishga ham qiynalgan bo‘lardim. Hech qanday jismoniy jarohat albatta yo‘q edi. Lekin Berrimor tergovda bitta noto‘g‘ri ko‘rsatma berdi. U jasad atrofida yerda hech qanday iz yo‘q edi, dedi. U hech qanday izni payqamagan. Lekin men payqadim — biroz narida, lekin yangi va aniq.

— Oyoq izlarimi?

— Oyoq izlari.

— Erkaknikimi yoki ayolnikimi?

Doktor Mortimer bir lahza bizga g‘alati qaradi va javob berar ekan, ovozi deyarli pichirlashgacha pasaydi:

— Mister Xolms, bular ulkan itning izlari edi!$kitap$, 1790) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 2, $kitap$3. Muammo$kitap$, $kitap$Tan olaman, bu so‘zlardan badanim junjikib ketdi. Doktorning ovozida u aytayotgan narsadan o‘zi ham chuqur hayajonlanganini ko‘rsatadigan titroq bor edi. Xolms hayajon bilan oldinga engashdi, ko‘zlarida esa biror narsaga qattiq qiziqqanida chaqnaydigan o‘sha qattiq, quruq yaltiroq bor edi.

— Buni ko‘rdingizmi?

— Sizni qanday aniq ko‘rib turgan bo‘lsam, shunday.

— Va hech narsa demadingizmi?

— Nima foydasi bor edi?

— Qanday qilib boshqa hech kim ko‘rmadi?

— Izlar jasaddan yigirma yardcha narida edi va hech kim ularga e’tibor bermadi. Bu rivoyatni bilmaganimda, men ham bermagan bo‘lardim.

— Botqoqlikda cho‘pon itlari ko‘pmi?

— Shubhasiz, lekin bu cho‘pon iti emas edi.

— Katta edi, deysizmi?

— Ulkan.

— Lekin u jasadga yaqinlashmagan?

— Yo‘q.

— Qanday kecha edi?

— Nam va sovuq.

— Lekin yomg‘ir yog‘mayotgan edimi?

— Yo‘q.

— Xiyobon qanday joy?

— Ikki qator, o‘n ikki fut balandlikdagi, ichidan o‘tib bo‘lmaydigan qadimiy tis devori bor. O‘rtadagi yo‘lak sakkiz futcha keng.

— Devor bilan yo‘lak orasida biror narsa bormi?

— Ha, har ikki tomonda olti futcha kenglikdagi maysa tasmasi bor.

— Tushunishimcha, tis devori bir joyda darvoza bilan kesilgan?

— Ha, botqoqlikka chiqadigan kichkina darvoza.

— Yana biror ochiq joy bormi?

— Yo‘q.

— Demak, tis xiyoboniga yetib borish uchun yo uydan xiyobon bo‘ylab kelish, yo botqoqlik darvozasidan kirish kerak?

— Narigi chetidagi yozgi shiypon orqali ham chiqish bor.

— Ser Charlz unga yetib borganmidi?

— Yo‘q; u undan ellik yardcha narida yotgan edi.

— Endi aytingchi, doktor Mortimer — bu muhim — siz ko‘rgan izlar yo‘lakda edimi, maysada emasmi?

— Maysada hech qanday iz ko‘rinmasdi.

— Ular yo‘lakning botqoqlik darvozasi tomonidami edi?

— Ha, ular yo‘lak chetida, botqoqlik darvozasi tomonda edi.

— Siz meni haddan tashqari qiziqtiryapsiz. Yana bir nuqta. Darvoza yopiq edimi?

— Yopiq va qulflangan.

— Balandligi qancha edi?

— To‘rt futcha.

— Demak, undan har kim oshib o‘tishi mumkin edi?

— Ha.

— Darvoza yonida qanday izlarni ko‘rdingiz?

— Alohida hech narsa.

— Yo Xudo! Hech kim tekshirmadimi?

— Tekshirdi, o‘zim tekshirdim.

— Va hech narsa topmadingizmi?

— Hammasi juda chalkash edi. Ser Charlz u yerda besh-o‘n daqiqa turgani aniq.

— Buni qayerdan bilasiz?

— Chunki sigarasining kuli ikki marta to‘kilgan edi.

— Ajoyib! Mana, Uotson, ko‘nglimizga yoqadigan hamkasb. Lekin izlar-chi?

— U o‘sha kichkina shag‘al maydonchaning hamma yeriga o‘z izlarini qoldirgan edi. Boshqa izlarni ajrata olmadim.

Sherlok Xolms sabrsizlik bilan qo‘lini tizzasiga urdi.

— Qani endi men u yerda bo‘lganimda! — deb xitob qildi u. — Bu, aftidan, g‘oyat qiziqarli ish va ilmiy mutaxassis uchun ulkan imkoniyatlar bergan ish. Men undan juda ko‘p narsa o‘qiy oladigan o‘sha shag‘al sahifa allaqachon yomg‘irda yuvilib, qiziquvchi dehqonlarning yog‘och kovushlari bilan buzib tashlangan. Oh, doktor Mortimer, doktor Mortimer, meni chaqirmaganingizni qarang-a! Rostdan ham, javob berishingiz kerak bo‘lgan ko‘p narsa bor.

— Bu faktlarni dunyoga oshkor qilmasdan sizni chaqira olmasdim, mister Xolms, buni nega istamaganimning sabablarini esa allaqachon aytdim. Bundan tashqari, bundan tashqari...

— Nega ikkilanyapsiz?

— Shunday soha borki, unda eng zukko va eng tajribali detektiv ham ojizdir.

— Bu narsa g‘ayritabiiy, demoqchimisiz?

— Men buni qat’iy aytmadim.

— Yo‘q, lekin shunday o‘ylayotganingiz aniq.

— Fojiadan beri, mister Xolms, qulog‘imga tabiatning qaror topgan tartibi bilan muvofiqlashtirish qiyin bo‘lgan bir nechta voqealar yetib keldi.

— Masalan?

— Bilishimcha, o‘sha dahshatli voqea sodir bo‘lishidan oldin bir necha kishi botqoqlikda Baskervillar devining ta’rifiga mos keladigan, ilmga ma’lum biror hayvon bo‘lishi mumkin bo‘lmagan bir maxluqni ko‘rgan. Hammalari uning ulkan, yog‘du sochuvchi, vahimali, arvohga o‘xshash maxluq ekanida bir fikrda. Men bu odamlarni so‘roq qildim: biri kallasi mustahkam qishloqi, biri temirchi, biri botqoqlik fermeri — hammasi rivoyatdagi do‘zax itiga aynan mos keladigan o‘sha dahshatli sharpa haqida bir xil hikoyani aytadi. Sizni ishontirib aytamanki, mintaqada qo‘rquv hukmron va kechasi botqoqlikni kesib o‘tadigan odam chindan ham yuraklik bo‘lishi kerak.

— Va siz, o‘qigan ilm odami, buni g‘ayritabiiy deb ishonasizmi?

— Nimaga ishonishni bilmayman.

Xolms yelka qisdi.

— Hozirgacha tergovlarimni shu dunyo bilan cheklab kelganman, — dedi u. — Kamtarona tarzda yovuzlikka qarshi kurashganman, lekin Yovuzlik Otasining o‘zi bilan olishish, ehtimol, haddan tashqari shuhratparast ish bo‘lardi. Shunday bo‘lsa-da, oyoq izi moddiy ekanini tan olishingiz kerak.

— Birinchi it ham odamning bo‘g‘zini yulib oladigan darajada moddiy edi, lekin u ayni paytda shaytoniy ham edi.

— Ko‘rib turibmanki, butunlay g‘ayritabiiylikka ishonuvchilar tomoniga o‘tib ketibsiz. Lekin endi, doktor Mortimer, menga shuni ayting. Agar shunday fikrda bo‘lsangiz, nega men bilan maslahatlashgani keldingiz? Bir nafasda menga ser Charlzning o‘limini tergov qilish befoyda, deb aytyapsiz va buni mendan qilishimni istayapsiz.

— Buni qilishingizni istayman, demadim.

— Unda sizga qanday yordam bera olaman?

— Vaterloo stansiyasiga, — doktor Mortimer soatiga qaradi, — rosa bir soatu chorakdan keyin yetib keladigan ser Genri Baskervil bilan nima qilishim kerakligi haqida maslahat berib.

— Merosxo‘r o‘shami?

— Ha. Ser Charlz vafot etgach, biz bu yosh janobni surishtirdik va uning Kanadada dehqonchilik qilayotganini bildik. Bizga yetib kelgan ma’lumotlarga ko‘ra, u har jihatdan ajoyib yigit. Men hozir shifokor sifatida emas, ser Charlz vasiyatining ishonchli vakili va ijrochisi sifatida gapiryapman.

— Boshqa da’vogar yo‘q, shekilli?

— Yo‘q. Izini topa olganimiz yagona boshqa qarindosh — bechora ser Charlz to‘ng‘ichi bo‘lgan uch aka-ukaning eng kichigi Rodjer Baskervil edi. Yoshligida vafot etgan ikkinchi aka-uka — mana shu Genri yigitning otasi. Uchinchisi, Rodjer, oilaning qora qo‘yi edi. U Baskervillarning qadimgi, hukmron zotidan bo‘lib, aytishlaricha, qari Xyugoning oilaviy portretiga quyib qo‘ygandek o‘xshardi. U Angliyada yashay olmaydigan holga keldi, Markaziy Amerikaga qochdi va u yerda 1876-yilda sariq isitmadan vafot etdi. Genri — Baskervillarning oxirgisi. Bir soatu besh daqiqadan so‘ng uni Vaterloo stansiyasida kutib olaman. Uning bugun ertalab Sautgemptonga kelgani haqida telegramma oldim. Endi, mister Xolms, u bilan nima qilishni maslahat berasiz?

— Nega u ota-bobolarining uyiga bormasin?

— Tabiiy tuyuladi, shunday emasmi? Lekin u yerga borgan har bir Baskervil yomon taqdirga duch kelishini o‘ylab ko‘ring. Ishonchim komilki, ser Charlz o‘limidan oldin men bilan gaplasha olganida, qadimgi naslning bu oxirgi vakili va katta boylikning merosxo‘rini o‘sha halokatli joyga olib kelmaslikka meni ogohlantirgan bo‘lardi. Shunga qaramay, butun qashshoq, kimsasiz mintaqaning farovonligi uning u yerda bo‘lishiga bog‘liq ekanini inkor etib bo‘lmaydi. Agar qasrda yashovchi bo‘lmasa, ser Charlz qilgan barcha xayrli ishlar barbod bo‘ladi. Bu ishdagi o‘zimning aniq manfaatimga haddan tashqari berilib ketishdan qo‘rqaman, shuning uchun ishni sizning oldingizga olib keldim va maslahatingizni so‘rayapman.

Xolms bir oz o‘ylab qoldi.

— Oddiy so‘zlar bilan aytganda, masala bunday, — dedi u. — Sizning fikringizcha, Dartmurni Baskervil uchun xavfli maskanga aylantiradigan shaytoniy kuch bor. Fikringiz shumi?

— Hech bo‘lmasa, bu shunday bo‘lishi mumkinligiga ba’zi dalillar bor, deyish darajasiga borishim mumkin.

— Aynan. Lekin agar g‘ayritabiiy nazariyangiz to‘g‘ri bo‘lsa, u yigitga Devonshirda qanchalik oson yomonlik qila olsa, Londonda ham shunchalik oson qila oladi. Mahalla kengashi kabi faqat mahalliy vakolatlarga ega shayton aqlga sig‘maydigan narsa bo‘lardi.

— Siz masalani, bu narsalar bilan shaxsan to‘qnash kelganingizda qiladiganingizdan ko‘ra yengilroq qabul qilyapsiz, mister Xolms. Demak, tushunishimcha, maslahatingiz shuki, yigit Devonshirda ham Londondagidek xavfsiz bo‘ladi. U ellik daqiqadan so‘ng keladi. Nima tavsiya qilasiz?

— Tavsiya qilamanki, ser, bir izvosh olasiz, hozir old eshigimni tirnayotgan spanielingizni chaqirib olasiz va ser Genri Baskervilni kutib olish uchun Vaterlooga borasiz.

— Keyin-chi?

— Keyin, men bu masala bo‘yicha qaror qabul qilmagunimcha, unga hech narsa demaysiz.

— Qaror qabul qilishingizga qancha vaqt kerak?

— Yigirma to‘rt soat. Ertaga soat o‘nda, doktor Mortimer, meni shu yerda yo‘qlab kelsangiz, juda minnatdor bo‘lardim; ser Genri Baskervilni ham o‘zingiz bilan olib kelsangiz, kelajak rejalarimda menga yordam bergan bo‘lardi.

— Shunday qilaman, mister Xolms.

U uchrashuvni ko‘ylagining yengiga yozib qo‘ydi va o‘zining g‘alati, atrofni ko‘zdan kechiruvchi, parishon tarzida shoshib chiqib ketdi. Xolms uni zina boshida to‘xtatdi.

— Yana bitta savol, doktor Mortimer. Ser Charlz Baskervil vafotidan oldin bir necha kishi botqoqlikda bu sharpani ko‘rgan, deysizmi?

— Uch kishi ko‘rgan.

— Keyin ko‘rgan bormi?

— Eshitmadim.

— Rahmat. Xayr.

Xolms oldida yoqimli ish turganini bildiradigan o‘sha sokin, ichki mamnunlik qiyofasi bilan joyiga qaytdi.

— Chiqyapsizmi, Uotson?

— Agar sizga yordam bera olmasam.

— Yo‘q, azizim, men sizdan yordamni harakat soatida so‘rayman. Lekin bu ajoyib, ba’zi jihatlardan rostdan ham noyob. Bredlining do‘koni yonidan o‘tayotganingizda, unga bir funt eng achchiq maydalangan tamakisidan yuborishini aytib qo‘yasizmi? Rahmat. Kechgacha qaytmaslikni uddalasangiz yaxshi bo‘lardi. Shunda bugun ertalab bizga taqdim etilgan bu juda qiziq muammo yuzasidan taassurotlarimizni solishtirsak, juda xursand bo‘lardim.

Men do‘stim uchun, u har bir dalil zarrasini tarozida tortib, muqobil nazariyalar tuzib, birini ikkinchisi bilan solishtirib, qaysi nuqtalar asosiy, qaysilari ahamiyatsiz ekani haqida qaror qabul qiladigan o‘sha zo‘r aqliy jamlanish soatlarida yolg‘izlik va xilvat juda zarurligini bilardim. Shuning uchun kunni klubimda o‘tkazdim va kechgacha Beyker-stritga qaytmadim. Yana mehmonxonamizda bo‘lganimda soat to‘qqizga yaqinlashib qolgan edi.

Eshikni ochganimda birinchi taassurotim yong‘in chiqqani bo‘ldi, chunki xona shunday tutunga to‘lgan ediki, stoldagi chiroqning yorug‘i xira tortib ketgan edi. Lekin ichkariga kirgach, qo‘rquvim tarqaldi, chunki tomog‘imni qitiqlab yo‘taltirgan narsa achchiq, dag‘al tamakining o‘tkir tutuni edi. Tuman orasidan xalatini kiyib, labida qora sopol trubkasi bilan kresloga o‘ralib o‘tirgan Xolmsni xira ko‘rdim. Atrofida bir nechta o‘ram qog‘oz yotardi.

— Shamollab qoldingizmi, Uotson? — dedi u.

— Yo‘q, bu zaharli havo tufayli.

— Siz aytganingizdan keyin sezdim, havo ancha quyuq shekilli.

— Quyuq! Chidab bo‘lmaydi.

— Unda derazani oching! Kun bo‘yi klubingizda bo‘lgansiz, ko‘rinib turibdi.

— Aziz Xolms!

— Haqmanmi?

— Albatta, lekin qanday qilib?

U mening hayron qiyofamga kuldi.

— Sizda shunday yoqimli soddalik borki, Uotson, o‘zimdagi kichik qobiliyatlarni sizning hisobingizga ishlatish menga zavq bag‘ishlaydi. Bir janob jala quyib, loy bo‘lgan kunda tashqariga chiqadi. Kechqurun shlyapasi va botinkasi hamon yaltirab, top-toza qaytadi. Demak, u kun bo‘yi bir joyda qimirlamay o‘tirgan. U yaqin do‘stlari bor odam emas. Unda qayerda bo‘lishi mumkin? Ravshan emasmi?

— Ha, ancha ravshan.

— Dunyo hech kim tasodifan ham payqamaydigan ravshan narsalarga to‘la. Siz-chi, men qayerda bo‘lgan deb o‘ylaysiz?

— Siz ham bir joyda qimirlamay o‘tirgansiz.

— Aksincha, men Devonshirda bo‘ldim.

— Ruhanmi?

— Aynan. Tanam shu kresloda qoldi va, afsus bilan aytaman, men yo‘qligimda ikki katta qahvadon qahva va aql bovar qilmaydigan miqdorda tamaki iste’mol qildi. Siz ketgandan keyin Stemfordning do‘konidan botqoqlikning shu qismining rasmiy xaritasini olib keldirdim va ruhim kun bo‘yi uning ustida aylanib yurdi. O‘zimni maqtashga o‘xshamasin-u, u yerda yo‘limni topa olaman deb o‘ylayman.

— Katta masshtabli xarita bo‘lsa kerak?

— Juda katta.

U bir qismini ochib, tizzasi ustida tutdi.

— Mana bizni qiziqtiradigan hudud. O‘rtadagisi Baskervil-Xoll.

— Atrofida o‘rmon bormi?

— Aynan. Menimcha, tis xiyoboni, garchi bu nom bilan belgilanmagan bo‘lsa-da, shu chiziq bo‘ylab cho‘zilgan bo‘lsa kerak, botqoqlik esa, ko‘rib turganingizdek, uning o‘ng tomonida. Mana bu kichik binolar to‘dasi do‘stimiz doktor Mortimer qarorgohi joylashgan Grimpen qishlog‘i. Ko‘rib turganingizdek, besh millik radiusda faqat bir nechta tarqoq uylar bor. Mana bu hikoyada tilga olingan Lafter-Xoll. Bu yerda belgilangan uy tabiatshunosning uyi bo‘lishi mumkin — yanglishmasam, ismi Steplton edi. Mana botqoqlikdagi ikki ferma uyi — Xay-Tor va Faulmayr. So‘ng o‘n to‘rt mil narida Prinstaundagi katta qamoqxona. Bu tarqoq nuqtalar orasida va atrofida kimsasiz, jonsiz botqoqlik cho‘zilib yotibdi. Mana, fojia sahnalashtirilgan va, ehtimol, biz uni qayta sahnalashtirishga yordam beradigan sahna shu.

— Yovvoyi joy bo‘lsa kerak.

— Ha, manzara munosib. Agar shayton odamlar ishlariga aralashmoqchi bo‘lsa...

— Demak, siz ham g‘ayritabiiy izohga moyil bo‘lyapsiz.

— Shaytonning malaylari et va qondan ham bo‘lishi mumkin, shunday emasmi? Boshidanoq bizni ikki savol kutmoqda. Biri — umuman jinoyat sodir etilganmi; ikkinchisi — jinoyat nima va u qanday sodir etilgan? Albatta, agar doktor Mortimerning taxmini to‘g‘ri bo‘lsa va biz tabiatning odatdagi qonunlaridan tashqaridagi kuchlar bilan ish ko‘rayotgan bo‘lsak, tergovimiz tugaydi. Lekin bu farazga qaytishdan oldin boshqa barcha farazlarni tugatishimiz shart. Qarshi bo‘lmasangiz, derazani yana yopamiz. G‘alati, lekin quyuq havo fikrni jamlashga yordam beradi deb hisoblayman. Fikrlash uchun qutiga kirib olish darajasiga yetmadim, lekin bu e’tiqodlarimning mantiqiy natijasi. Ishni xayolingizda aylantirib ko‘rdingizmi?

— Ha, kun bo‘yi ancha o‘yladim.

— Qanday xulosaga keldingiz?

— Juda chalkash.

— Albatta, uning o‘ziga xos xususiyati bor. Uni ajratib turadigan jihatlari bor. Masalan, izlardagi o‘sha o‘zgarish. Siz bundan qanday xulosa chiqarasiz?

— Mortimer odam xiyobonning o‘sha qismida oyoq uchida yurgan, dedi.

— U faqat tergovda qandaydir ahmoqning aytganini takrorladi. Nega odam xiyobonda oyoq uchida yursin?

— Unda nima?

— U yugurgan, Uotson — umidsiz yugurgan, jonini qutqarish uchun yugurgan, yuragi yorilguncha yugurgan va yuztuban yiqilib jon bergan.

— Nimadan qochib?

— Muammomiz ham shunda. Odam yugurishni boshlashdan oldinoq qo‘rquvdan aqldan ozganiga ishoralar bor.

— Buni qanday ayta olasiz?

— Men uning qo‘rquvi sababi unga botqoqlik tomondan kelgan deb taxmin qilyapman. Agar shunday bo‘lsa, va bu juda ehtimolga yaqin, faqat aqlini yo‘qotgan odamgina uyga qarab emas, uydan uzoqqa qarab yugurgan bo‘lardi. Agar lo‘lining ko‘rsatmasini to‘g‘ri deb qabul qilsak, u yordam so‘rab qichqirib, yordam kelishi eng kam ehtimol bo‘lgan tomonga yugurgan. Keyin yana: o‘sha kechasi u kimni kutayotgan edi va nega uni o‘z uyida emas, tis xiyobonida kutayotgan edi?

— Uni kimnidir kutgan deb o‘ylaysizmi?

— Odam keksa va kasalmand edi. Uning kechki sayrga chiqqanini tushunsa bo‘ladi, lekin yer nam, kecha esa sovuq va shamolli edi. Doktor Mortimer, men unga ishonganimdan ko‘ra ko‘proq amaliy aql bilan, sigara kulidan chiqargandek, besh-o‘n daqiqa tik turib kutishi tabiiymi?

— Lekin u har oqshom chiqardi-ku.

— Har oqshom botqoqlik darvozasi oldida kutgan deb o‘ylamayman. Aksincha, dalillar uning botqoqlikdan qochganini ko‘rsatadi. O‘sha kechasi u o‘sha yerda kutgan. Bu Londonga jo‘nashidan oldingi kecha edi. Ish shakl olyapti, Uotson. Izchil bo‘lib boryapti. Skripkamni uzatib yuborsangiz, ertalab doktor Mortimer va ser Genri Baskervil bilan uchrashish imkoniga ega bo‘lgunimizcha bu ish haqidagi barcha fikrlarni keyinga qoldiramiz.$kitap$, 1362) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 3, $kitap$4. Ser Genri Baskervil$kitap$, $kitap$Nonushta stolimiz erta yig‘ishtirildi va Xolms va’da qilingan uchrashuvni xalatida kutdi. Mijozlarimiz o‘z vaqtida keldilar: soat endigina o‘nni urgan edi, doktor Mortimer yuqoriga boshlab chiqildi, uning ortidan esa yosh baronet keldi. U o‘ttiz yoshlardagi, past bo‘yli, chaqqon, qora ko‘zli, juda baquvvat gavdali, qalin qora qoshli va kuchli, jangari yuzli odam edi. U qizg‘ish tusdagi tvid kostyum kiygan va vaqtining ko‘pini ochiq havoda o‘tkazgan kishining shamol va quyosh qoraytirgan qiyofasiga ega edi; shunga qaramay, uning vazmin nigohida va o‘zini tutishidagi sokin ishonchda janob ekanini ko‘rsatadigan nimadir bor edi.

— Bu ser Genri Baskervil, — dedi doktor Mortimer.

— Ha, albatta, — dedi u, — va g‘alati tomoni shundaki, mister Sherlok Xolms, agar bu yerdagi do‘stim bugun ertalab sizning oldingizga kelishni taklif qilmaganida, o‘zim kelgan bo‘lardim. Eshitishimcha, siz kichik jumboqlarni yechar ekansiz, menga esa bugun ertalab men o‘ylay oladiganimdan ko‘proq o‘ylashni talab qiladigan bittasi duch keldi.

— Iltimos, o‘tiring, ser Genri. Tushunishimcha, Londonga kelganingizdan beri sizning boshingizdan ham g‘ayrioddiy voqea o‘tdimi?

— Unchalik muhim narsa emas, mister Xolms. Ehtimol, shunchaki hazildir. Bugun ertalab menga mana shu xat keldi, agar uni xat deb atash mumkin bo‘lsa.

U stol ustiga konvert qo‘ydi va hammamiz unga engashdik. Bu oddiy sifatli, kulrang tusdagi konvert edi. «Ser Genri Baskervil, Nortumberlend mehmonxonasi» degan manzil qo‘pol bosma harflarga o‘xshatib yozilgan; pochta muhri «Charing-Kross» bo‘lib, xat oldingi kuni kechqurun jo‘natilgan edi.

— Nortumberlend mehmonxonasiga borishingizni kim bilardi? — so‘radi Xolms mehmonimizga o‘tkir nazar tashlab.

— Hech kim bila olmasdi. Bunga faqat doktor Mortimer bilan uchrashganimdan keyin qaror qildik.

— Lekin doktor Mortimer, shubhasiz, allaqachon o‘sha yerda turgandir?

— Yo‘q, men bir do‘stimnikida turgandim, — dedi doktor.

— Bu mehmonxonaga borish niyatimiz borligiga hech qanday ishora yo‘q edi.

— Hm! Kimdir sizning harakatlaringiz bilan juda chuqur qiziqayotganga o‘xshaydi.

U konvertdan to‘rt buklangan yarim varaq katta qog‘ozni chiqardi. Uni ochib, stol ustiga tekis yoydi. Uning o‘rtasida bosma so‘zlarni yopishtirish yo‘li bilan bitta jumla tuzilgan edi. Unda shunday deyilgan edi:

Agar hayotingni yoki aqlingni qadrlasang, botqoqlikdan uzoq yur.

Faqat «botqoqlik» so‘zi siyoh bilan qo‘lda yozilgan edi.

— Endi, — dedi ser Genri Baskervil, — balki menga buning nima ma’noni bildirishini va mening ishlarim bilan bunchalik qiziqayotgan kim ekanini aytarsiz, mister Xolms?

— Siz bundan qanday xulosa chiqarasiz, doktor Mortimer? Hech bo‘lmasa, bunda g‘ayritabiiy hech narsa yo‘qligini tan olishingiz kerak?

— Yo‘q, ser, lekin bu ishni g‘ayritabiiy deb ishongan kishidan kelgan bo‘lishi juda mumkin.

— Qanday ish? — so‘radi ser Genri keskin ohangda. — Menga shunday tuyuladiki, siz, janoblar, mening o‘z ishlarim haqida mendan ancha ko‘p narsa bilasiz.

— Bu xonadan chiqib ketishingizdan oldin bilganlarimizni siz ham bilasiz, ser Genri. Sizga va’da beraman, — dedi Sherlok Xolms. — Ruxsatingiz bilan hozircha kecha kechqurun tuzilib, jo‘natilgan bo‘lishi kerak bo‘lgan bu juda qiziq hujjat bilan cheklanamiz. Kechagi «Times» sizdami, Uotson?

— Mana, burchakda.

— Uni menga bersangiz — ichki sahifasini, iltimos, bosh maqolalar bilan.

U ko‘zlarini ustunlar bo‘ylab yuqoriga-pastga yugurtirib, tezda ko‘z yugurtirdi.

— Erkin savdo haqida zo‘r maqola. Ruxsat bering, undan bir parcha o‘qib beray:

«Sizni o‘zingizning maxsus savdongiz yoki sanoatingiz himoyaviy boj tarifi bilan rag‘batlantiriladi, deb o‘ylashga aldab ko‘ndirishlari mumkin, lekin bunday qonunchilik uzoq muddatda boylikni mamlakatdan uzoq tutishi, importimiz qiymatini kamaytirishi va bu oroldagi umumiy hayot sharoitlarini yomonlashtirishi aqlga muvofiqdir.»

— Bunga nima deysiz, Uotson? — deb xitob qildi Xolms katta quvonch bilan, mamnuniyat bilan qo‘llarini ishqalab. — Sizningcha ham bu ajoyib fikr emasmi?

Doktor Mortimer Xolmsga kasbiy qiziqish bilan qaradi, ser Genri Baskervil esa hayron qora ko‘zlarini menga qaratdi.

— Men boj tariflari va shunga o‘xshash narsalar haqida ko‘p narsa bilmayman, — dedi u, — lekin menga shunday tuyuladiki, o‘sha xat masalasida biroz izdan chetga chiqib ketdik.

— Aksincha, menimcha, biz izning ayni ustidamiz, ser Genri. Bu yerdagi Uotson mening usullarimni sizdan ko‘ra yaxshiroq biladi, lekin qo‘rqamanki, hatto u ham bu jumlaning ahamiyatini to‘liq anglamadi.

— Yo‘q, tan olaman, hech qanday bog‘liqlik ko‘rmayapman.

— Va shunga qaramay, aziz Uotson, ular orasida shunchalik yaqin bog‘liqlik borki, biri ikkinchisidan olingan. «Hayot», «aql», «qadrla», «uzoq», «yur»... Bu so‘zlar qayerdan olinganini endi ko‘rmayapsizmi?

— Voy, haqsiz! Mana bu zukkolik! — deb xitob qildi ser Genri.

— Agar biror shubha qolgan bo‘lsa, «uzoq yur» so‘zlari bir bo‘lak qilib kesilgani bilan u ham bartaraf bo‘ladi.

— Ha, xuddi shunday!

— Rostdan ham, mister Xolms, bu men tasavvur qila oladigan har qanday narsadan oshib tushadi, — dedi doktor Mortimer do‘stimga hayrat bilan qarab. — Kimdir bu so‘zlar gazetadan olingan desa, tushunardim; lekin siz qaysi gazeta ekanini aytishingiz va bosh maqoladan olinganini qo‘shishingiz — men bilgan eng ajoyib narsalardan biri. Buni qanday qildingiz?

— Taxmin qilamanki, doktor, siz afrikalikning bosh suyagini eskimosnikidan ajrata olasiz?

— Albatta.

— Lekin qanday qilib?

— Chunki bu mening alohida qiziqishim. Farqlar ravshan. Qosh usti qirrasi, yuz burchagi, jag‘ egriligi...

— Bu esa mening alohida qiziqishim va farqlar ham xuddi shunday ravshan. Mening ko‘zimda «Times» maqolasining siyrak, burjua shriftlari bilan yarim pennilik kechki gazetaning beparvo bosmasi o‘rtasida sizning afrikalik va eskimosingiz orasidagi kabi farq bor. Shriftlarni aniqlash jinoyat bo‘yicha mutaxassis uchun bilimning eng boshlang‘ich sohalaridan biri, garchi tan olsam, juda yosh bo‘lganimda bir marta «Leeds Mercury»ni «Western Morning News» bilan adashtirgan bo‘lsam ham. Lekin «Times» bosh maqolasi butunlay o‘ziga xos va bu so‘zlar boshqa hech qayerdan olinishi mumkin emas edi. Ish kecha qilingani uchun so‘zlarni kechagi sonda topish ehtimoli juda katta edi.

— Sizni tushunishimcha, mister Xolms, — dedi ser Genri Baskervil, — kimdir bu xatni qaychi bilan kesib olgan...

— Tirnoq qaychisi bilan, — dedi Xolms. — Ko‘rishingiz mumkinki, bu juda kalta tig‘li qaychi edi, chunki kesuvchi «uzoq yur» uchun ikki marta qirqishga majbur bo‘lgan.

— Shunday. Demak, kimdir xatni kalta tig‘li qaychi bilan kesib olib, kley bilan yopishtirgan...

— Yelim bilan, — dedi Xolms.

— Qog‘ozga yelim bilan yopishtirgan. Lekin men nega «botqoqlik» so‘zi qo‘lda yozilganini bilmoqchiman.

— Chunki uni bosma holda topa olmagan. Qolgan so‘zlarning hammasi oddiy so‘zlar bo‘lib, istalgan sonda topilishi mumkin, lekin «botqoqlik» kamroq uchraydi.

— Ha, albatta, bu tushuntiradi. Bu xatdan yana biror narsa o‘qidingizmi, mister Xolms?

— Bir-ikkita ishora bor, garchi barcha izlarni yo‘qotish uchun katta g‘ayrat qilingan bo‘lsa-da. Payqaganingizdek, manzil qo‘pol bosma harflarda yozilgan. Lekin «Times» yuqori ma’lumotli odamlardan boshqalarning qo‘lida kam uchraydigan gazeta. Shuning uchun biz xat o‘zini ma’lumotsiz qilib ko‘rsatmoqchi bo‘lgan ma’lumotli odam tomonidan tuzilgan deb hisoblashimiz mumkin, uning o‘z qo‘lyozmasini yashirishga urinishi esa bu qo‘lyozma sizga ma’lum bo‘lishi yoki ma’lum bo‘lib qolishi mumkinligini ko‘rsatadi. Yana e’tibor bering, so‘zlar to‘g‘ri chiziq bo‘ylab yopishtirilmagan, ba’zilari boshqalaridan ancha balandda. Masalan, «hayot» o‘z joyidan ancha chetga chiqib ketgan. Bu kesuvchining beparvoligini ham, hayajon va shoshqaloqligini ham ko‘rsatishi mumkin. Umuman olganda, men ikkinchisiga moyilman, chunki masala aniq muhim edi va bunday xatni tuzuvchining beparvo bo‘lishi ehtimoldan yiroq. Agar u shoshgan bo‘lsa, bu nega shoshgan degan qiziq savolni keltirib chiqaradi, chunki erta tonggacha jo‘natilgan har qanday xat ser Genriga u mehmonxonadan chiqishidan oldin yetib borardi. Xatni tuzuvchi xalal berishlaridan qo‘rqqanmidi? Kim tomonidan?

— Endi biroz taxminlar sohasiga kirib boryapmiz, — dedi doktor Mortimer.

— Yaxshisi, ehtimollarni tarozida tortib, eng ehtimolligini tanlaydigan sohaga kiryapmiz, deng. Bu tasavvurdan ilmiy foydalanish, lekin bizda taxminimizni boshlash uchun doim qandaydir moddiy asos bor. Endi, siz buni, shubhasiz, taxmin deysiz, lekin men bu manzil mehmonxonada yozilganiga deyarli aminman.

— Buni qanday ayta olasiz?

— Agar diqqat bilan qarasangiz, ham pero, ham siyoh yozuvchiga qiyinchilik tug‘dirganini ko‘rasiz. Pero bitta so‘zda ikki marta siyoh sachratgan va qisqa manzilda uch marta qurib qolgan, bu esa shishada juda kam siyoh qolganini ko‘rsatadi. Shaxsiy pero yoki siyohdon kamdan-kam hollarda bunday holga keltiriladi, ikkalasining birga bo‘lishi esa juda kam uchraydi. Lekin mehmonxona siyohini va mehmonxona perosini bilasiz, u yerda boshqasini topish qiyin. Ha, men hech ikkilanmay aytamanki, agar Charing-Kross atrofidagi mehmonxonalarning chiqindi savatlarini, kesib tashlangan «Times» bosh maqolasining qoldiqlarini topgunimizcha tekshira olganimizda, bu g‘alati xatni yuborgan odamni darhol qo‘lga olgan bo‘lardik. Hoy! Hoy! Bu nima?

U so‘zlar yopishtirilgan qog‘ozni ko‘zlaridan bir-ikki dyuym masofada tutib, diqqat bilan tekshirayotgan edi.

— Xo‘sh?

— Hech narsa, — dedi u qog‘ozni tashlab. — Bu hatto suv belgisi ham bo‘lmagan bo‘sh yarim varaq qog‘oz. Menimcha, bu g‘alati xatdan olish mumkin bo‘lgan hamma narsani oldik. Xo‘sh, ser Genri, Londonda bo‘lganingizdan beri boshingizdan yana biror qiziq narsa o‘tdimi?

— Yo‘q, mister Xolms. O‘ylamayman.

— Kimdir sizni kuzatayotganini yoki poylab yurganini payqamadingizmi?

— Arzon sarguzasht romanining qoq o‘rtasiga tushib qolganga o‘xshayman, — dedi mehmonimiz. — Nega kimdir meni kuzatsin yoki poylasin?

— Bunga yetib kelamiz. Bu masalaga kirishdan oldin bizga aytadigan boshqa hech narsangiz yo‘qmi?

— Bu nimani aytishga arziydi deb hisoblashingizga bog‘liq.

— Hayotning odatiy oqimidan tashqaridagi har qanday narsani aytishga arziydi deb hisoblayman.

Ser Genri jilmaydi.

— Men hali Britaniya hayotini yaxshi bilmayman, chunki deyarli butun umrim Qo‘shma Shtatlar va Kanadada o‘tgan. Lekin umid qilamanki, botinkangizdan birini yo‘qotish bu yerda hayotning odatiy oqimiga kirmasa kerak.

— Botinkangizdan birini yo‘qotdingizmi?

— Aziz ser, — deb xitob qildi doktor Mortimer, — u shunchaki qayergadir qo‘yilib unutilgan. Mehmonxonaga qaytganingizda topasiz. Mister Xolmsni bunday arzimas narsalar bilan bezovta qilishning nima keragi bor?

— Axir u mendan odatiy oqimdan tashqaridagi hamma narsani so‘radi-ku.

— Aynan shunday, — dedi Xolms, — voqea qanchalik bema’ni ko‘rinmasin. Botinkangizdan birini yo‘qotdim, deysizmi?

— Xo‘sh, qayergadir qo‘yilib unutilgan, deylik. Kecha kechasi ikkalasini ham eshigim oldiga qo‘ydim, ertalab esa faqat bittasi bor edi. Ularni tozalaydigan yigitdan aqlli javob ololmadim. Eng yomoni shundaki, bu juftni kecha kechqurungina Strenddan sotib olgan edim va hech kiymagan edim.

— Agar hech kiymagan bo‘lsangiz, nega ularni tozalash uchun tashqariga qo‘ydingiz?

— Ular och jigarrang botinkalar bo‘lib, hech moylanmagan edi. Shuning uchun tashqariga qo‘ydim.

— Demak, tushunishimcha, kecha Londonga kelishingiz bilan darhol chiqib, bir juft botinka sotib oldingizmi?

— Ancha xarid qildim. Mana bu doktor Mortimer men bilan birga bordi. Ko‘rasizmi, agar u yerda yer egasi bo‘ladigan bo‘lsam, unga yarasha kiyinishim kerak, G‘arbda yashaganimda esa biroz beparvo bo‘lib qolgan bo‘lishim mumkin. Boshqa narsalar qatori mana bu jigarrang botinkalarni ham sotib oldim — olti dollar berdim — va oyog‘imga kiymasimdanoq bittasini o‘g‘irlab ketishdi.

— O‘g‘irlash uchun g‘alati darajada befoyda narsa, — dedi Sherlok Xolms. — Tan olaman, men ham yo‘qolgan botinka tez orada topilishiga oid doktor Mortimerning ishonchiga qo‘shilaman.

— Endi, janoblar, — dedi baronet qat’iyat bilan, — menga shunday tuyuladiki, men bilgan ozgina narsa haqida yetarlicha gapirdim. Va’dangizni bajarib, hammamiz nima maqsadda ekanimizni menga to‘liq aytib berish vaqti keldi.

— Iltimosingiz juda o‘rinli, — javob berdi Xolms. — Doktor Mortimer, menimcha, hikoyangizni bizga qanday aytgan bo‘lsangiz, shunday aytib berishdan yaxshiroq ish qila olmaysiz.

Shunday dalda olgan ilmiy do‘stimiz qog‘ozlarini cho‘ntagidan chiqarib, butun ishni oldingi kuni ertalab qilganidek bayon qildi. Ser Genri Baskervil eng chuqur diqqat bilan va vaqti-vaqti bilan hayrat xitoblari bilan tingladi.

— Xo‘sh, aftidan, qasosga to‘la merosga ega bo‘libman, — dedi u uzun hikoya tugagach. — Albatta, it haqida bolalar xonasida bo‘lganimdan beri eshitib kelaman. Bu oilaning eng sevimli hikoyasi, garchi ilgari uni jiddiy qabul qilishni hech o‘ylamagan bo‘lsam ham. Lekin amakimning o‘limiga kelsak... hammasi boshimda qaynab ketayotganga o‘xshaydi va hali aniq tasavvur qila olmayapman. Siz bu politsiyachining ishimi yoki ruhoniyning ishimi, hali to‘liq qaror qilmaganga o‘xshaysiz.

— Aynan.

— Endi bir mehmonxonada menga kelgan xat masalasi ham bor. O‘ylaymanki, u ham o‘z o‘rniga tushadi.

— Bu kimdir botqoqlikda nima bo‘layotgani haqida bizdan ko‘proq bilishini ko‘rsatayotganga o‘xshaydi, — dedi doktor Mortimer.

— Shuningdek, — dedi Xolms, — kimdir sizga yomonlik tilamasligini ham, chunki u sizni xavfdan ogohlantiryapti.

— Yoki ular o‘z maqsadlari uchun meni qo‘rqitib haydab yubormoqchidirlar.

— Ha, albatta, bu ham mumkin. Bir nechta qiziq muqobil yo‘llarni taqdim etuvchi muammo bilan tanishtirganingiz uchun sizdan juda minnatdorman, doktor Mortimer. Lekin hozir hal qilishimiz kerak bo‘lgan amaliy masala, ser Genri, sizning Baskervil-Xollga borishingiz oqilona yoki yo‘qligi.

— Nega bormasligim kerak ekan?

— Xavf borga o‘xshaydi.

— Bu oilaviy devdan keladigan xavfni nazarda tutyapsizmi yoki odamlardan keladigan xavfnimi?

— Ana shuni aniqlashimiz kerak.

— Qaysi biri bo‘lmasin, javobim qat’iy. Do‘zaxda hech qanday shayton, yer yuzida esa hech qanday odam yo‘qki, meni o‘z ajdodlarimning uyiga borishimdan to‘xtata olsa, mister Xolms, buni mening yakuniy javobim deb qabul qilishingiz mumkin.

U gapirar ekan, qora qoshlari chimirildi va yuzi to‘q qizil tusga kirdi. Baskervillarning olovli tabiati ularning bu oxirgi vakilida so‘nmagani aniq edi.

— Ayni paytda, — dedi u, — menga aytganlaringizning hammasini o‘ylab ko‘rishga vaqtim bo‘lmadi. Bir o‘tirishda tushunib, qaror qabul qilish kerak bo‘lgan katta narsa bu. Qaror qilish uchun bir soat yolg‘iz qolishni istardim. Qarang, mister Xolms, hozir soat o‘n bir yarim, men esa darhol mehmonxonamga qaytaman. Siz va do‘stingiz doktor Uotson soat ikkida kelib biz bilan tushlik qilsangiz-chi? Shunda bu ish menga qanday ta’sir qilayotganini aniqroq ayta olaman.

— Bu sizga to‘g‘ri keladimi, Uotson?

— Mutlaqo.

— Unda bizni kutishingiz mumkin. Izvosh chaqirtiraymi?

— Piyoda yurishni afzal ko‘raman, chunki bu ish meni ancha hayajonga soldi.

— Men ham bajonidil sizga hamroh bo‘laman, — dedi uning sherigi.

— Unda soat ikkida yana uchrashamiz. Ko‘rishguncha, xayr!

Mehmonlarimizning zinadan tushayotgan qadam tovushlarini va tashqi eshikning gursillab yopilganini eshitdik. Bir lahzada Xolms lanj xayolparastdan harakat odamiga aylandi.

— Shlyapangiz va botinkangiz, Uotson, tez! Bir lahza ham yo‘qotmaslik kerak!

U xalatida xonasiga yugurib kirdi va bir necha soniyadan keyin syurtukda qaytib chiqdi. Birga zinadan shoshib tushib, ko‘chaga chiqdik. Doktor Mortimer va Baskervil hamon Oksford-strit tomonda, bizdan ikki yuz yardcha oldinda ko‘rinib turardi.

— Yugurib borib ularni to‘xtataymi?

— Dunyoni bersalar ham yo‘q, aziz Uotson. Agar siz menga chidasangiz, men sizning hamrohligingizdan juda mamnunman. Do‘stlarimiz aqlli, chunki bu rostdan ham sayr uchun juda ajoyib tong.

U qadamini tezlatib, oramizdagi masofani yarmiga qisqartirdi. So‘ng yuz yard orqada qolib, ularni Oksford-strit va undan Rijent-strit bo‘ylab kuzatdik. Bir marta do‘stlarimiz to‘xtab, do‘kon vitrinasiga tikilishdi, Xolms ham shunday qildi. Bir lahzadan keyin u mamnunlik bilan ohista xitob qildi va uning hayajonli nigohi yo‘nalishiga qarab, ko‘chaning narigi tomonida to‘xtab turgan, ichida bir odam bo‘lgan ikki g‘ildirakli kira aravasi yana sekin oldinga yura boshlaganini ko‘rdim.

— Mana bizning odamimiz, Uotson! Yuring! Boshqa hech narsa qila olmasak ham, uni yaxshilab ko‘rib olamiz.

O‘sha lahzada arava yon oynasidan bizga qaratilgan qalin qora soqol va bir juft o‘tkir ko‘zni payqadim. Darhol tepadagi tuynuk ochildi, aravakashga nimadir qichqirildi va arava Rijent-strit bo‘ylab telbalarcha uchib ketdi. Xolms boshqa arava izlab hayajon bilan atrofga qaradi, lekin ko‘zga bo‘sh arava ko‘rinmasdi. Shunda u transport oqimi orasida telbalarcha ta’qibga tashlandi, lekin arava juda oldinda boshlagan edi va allaqachon ko‘zdan g‘oyib bo‘lgan edi.

— Mana! — dedi Xolms achchiq ohangda, transport to‘lqini orasidan hansirab va g‘azabdan oqarib chiqar ekan. — Shunday omadsizlik va shunday no‘noqlik bo‘lganmi? Uotson, Uotson, agar halol odam bo‘lsangiz, buni ham yozib qo‘yasiz va muvaffaqiyatlarim qarshisiga qo‘yasiz!

— U odam kim edi?

— Hech qanday tasavvurim yo‘q.

— Josusmi?

— Eshitganlarimizdan aniq ediki, Baskervil shaharga kelganidan beri kimdir uni juda yaqindan kuzatib yuribdi. Aks holda u Nortumberlend mehmonxonasini tanlagani bunchalik tez qanday ma’lum bo‘lardi? Agar uni birinchi kuni kuzatgan bo‘lsalar, ikkinchi kuni ham kuzatadilar, deb fikr yuritdim. Balki payqagandirsiz, doktor Mortimer rivoyatini o‘qiyotganida men ikki marta deraza oldiga borgan edim.

— Ha, eslayman.

— Ko‘chada aylanib yurganlarni qidirayotgan edim, lekin hech kimni ko‘rmadim. Biz aqlli odam bilan ish ko‘ryapmiz, Uotson. Bu ish juda chuqurga ketadi va biz bilan aloqada bo‘lgan kuch xayrixohmi yoki yovuzmi, hali uzil-kesil qaror qilmagan bo‘lsam-da, doim qudrat va reja borligini his qilaman. Do‘stlarimiz chiqib ketganda, ularning ko‘rinmas kuzatuvchisini aniqlash umidida darhol ularning ortidan tushdim. U shunchalik ayyor ediki, piyoda kuzatishga ishonmay, aravadan foydalangan, shunda u ularning ortidan sekin yura olar yoki yonlaridan tez o‘tib ketib, e’tiborlaridan chetda qola olardi. Uning usulining yana bir afzalligi bor edi: agar ular arava olsalar, u darhol ularning ortidan tushishga tayyor edi. Lekin uning bitta ravshan kamchiligi ham bor.

— Uni aravakashning qo‘liga topshirib qo‘yadi.

— Aynan.

— Afsus, raqamini ololmadik!

— Aziz Uotson, qanchalik no‘noqlik qilgan bo‘lsam ham, raqamni olishni unutdim deb jiddiy o‘ylamayotgandirsiz? 2704-raqam — bizning odamimiz. Lekin hozircha buning bizga foydasi yo‘q.

— Bundan ortiq nima qila olardingiz, tushunmayapman.

— Aravani payqashim bilan darhol burilib, teskari tomonga yurishim kerak edi. Keyin bemalol ikkinchi arava olib, birinchisini hurmatli masofada kuzatishim, yoki undan ham yaxshisi, Nortumberlend mehmonxonasiga borib, o‘sha yerda kutishim kerak edi. Noma’lum odamimiz Baskervilni uyigacha kuzatib borgach, uning o‘z o‘yinini o‘ziga qarshi o‘ynab, qayerga borishini ko‘rish imkoniga ega bo‘lardik. Holbuki hozir, raqibimiz favqulodda tezlik va g‘ayrat bilan foydalangan beparvo shoshqaloqlik tufayli o‘zimizni fosh qildik va odamimizni yo‘qotdik.

Bu suhbat davomida Rijent-strit bo‘ylab sekin sayr qilib borardik va doktor Mortimer sherigi bilan allaqachon oldimizda g‘oyib bo‘lgan edi.

— Ularni kuzatishimizning ma’nosi yo‘q, — dedi Xolms. — Soya ketdi va qaytib kelmaydi. Qo‘limizda yana qanday kartalar borligini ko‘rib, ularni qat’iyat bilan o‘ynashimiz kerak. Aravadagi odamning yuziga qasam icha olasizmi?

— Faqat soqoliga qasam icha olaman.

— Men ham, bundan esa u, ehtimol, soxta soqol bo‘lgan degan xulosaga kelaman. Bunday nozik vazifani bajarayotgan aqlli odamga soqol faqat yuzini yashirish uchun kerak. Bu yerga kiring, Uotson!

U mahalladagi chopar idoralaridan biriga kirdi, u yerda boshqaruvchi uni iliq kutib oldi.

— Ah, Uilson, ko‘rib turibmanki, sizga yordam berish baxtiga muyassar bo‘lgan o‘sha kichik ishni unutmabsiz?

— Yo‘q, ser, rostdan ham unutganim yo‘q. Siz nomimni, balki hayotimni ham saqlab qoldingiz.

— Azizim, mubolag‘a qilyapsiz. Esimda bor, Uilson, bolalaringiz orasida tergov paytida biroz qobiliyat ko‘rsatgan Kartrayt ismli bir o‘smir bor edi.

— Ha, ser, u hali ham biz bilan.

— Uni chaqira olasizmi? Rahmat! Yana shu besh funtlik banknotni maydalab bersangiz xursand bo‘lardim.

Yorqin, zukko yuzli o‘n to‘rt yoshli bir bola boshqaruvchining chaqiruviga kelgan edi. U endi mashhur detektivga katta ehtirom bilan tikilib turardi.

— Menga mehmonxonalar ma’lumotnomasini bering, — dedi Xolms. — Rahmat! Endi, Kartrayt, bu yerda hammasi Charing-Krossning yaqin atrofidagi yigirma uchta mehmonxonaning nomi bor. Ko‘ryapsanmi?

— Ha, ser.

— Ularning har birini navbat bilan ziyorat qilasan.

— Ha, ser.

— Har birida ishni tashqi eshik darboniga bir shilling berishdan boshlaysan. Mana yigirma uch shilling.

— Ha, ser.

— Unga kechagi chiqindi qog‘ozlarni ko‘rmoqchi ekaningni aytasan. Muhim telegramma noto‘g‘ri yetkazilgan va sen uni qidirayotganingni aytasan. Tushundingmi?

— Ha, ser.

— Lekin aslida sen qidirayotgan narsa — qaychi bilan bir nechta teshik kesilgan «Times»ning o‘rta sahifasi. Mana «Times»ning bir nusxasi. Mana shu sahifa. Uni osongina taniy olasan, shundaymi?

— Ha, ser.

— Har safar tashqi darbon ichkaridagi eshik og‘asini chaqiradi, unga ham bir shilling berasan. Mana yana yigirma uch shilling. So‘ng yigirma uchtadan ehtimol yigirmatasida oldingi kunning chiqindilari yoqib yuborilgani yoki olib ketilganini bilasan. Qolgan uchtasida senga bir uyum qog‘oz ko‘rsatishadi va sen uning ichidan «Times»ning shu sahifasini qidirasan. Uni topish ehtimoling juda kam. Favqulodda holatlar uchun o‘n shilling ortiqcha. Kechgacha Beyker-stritga telegramma orqali hisobot ber. Endi, Uotson, bizga faqat 2704-raqamli aravakashning kimligini telegraf orqali bilish qoladi, keyin mehmonxonaga borish vaqti kelguncha Bond-stritdagi rasm galereyalaridan biriga kirib vaqt o‘tkazamiz.$kitap$, 1923) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 4, $kitap$5. Uzilgan uch ip$kitap$, $kitap$Sherlok Xolms o‘z aqlini istagan paytda boshqa narsalardan butunlay uzib olishdek g‘oyat ajoyib qobiliyatga ega edi. Ikki soat davomida biz aralashib qolgan g‘alati ish unutilganga o‘xshardi, u butunlay zamonaviy belgiyalik ustalarning rasmlariga berilib ketgan edi. Galereyadan chiqqanimizdan to Nortumberlend mehmonxonasiga yetib kelgunimizcha u san’atdan boshqa hech narsa haqida gapirmadi, san’at haqida esa juda xom tasavvurlarga ega edi.

— Ser Genri Baskervil yuqorida sizni kutyapti, — dedi xizmatchi. — Kelganingizda darhol yuqoriga olib chiqishimni so‘radi.

— Ro‘yxat daftaringizni ko‘rib chiqsam, qarshi emasmisiz? — dedi Xolms.

— Aslo.

Daftarga ko‘ra, Baskervildan keyin ikkita ism qo‘shilgan edi. Biri Nyukasldan Teofilus Jonson va oilasi, ikkinchisi Alton, Xay-Lojdan missis Oldmor va uning xizmatkori edi.

— Bu albatta men ilgari tanigan o‘sha Jonson bo‘lsa kerak, — dedi Xolms darbonga. — Advokat, shunday emasmi, sochlari oqargan, biroz oqsoqlanib yuradi?

— Yo‘q, ser, bu ko‘mir koni egasi mister Jonson, juda harakatchan janob, sizdan katta emas.

— Uning kasbi haqida yanglishmayapsizmi?

— Yo‘q, ser! U ko‘p yillardan beri shu mehmonxonada to‘xtaydi, biz uni juda yaxshi bilamiz.

— Ah, bu masalani hal qiladi. Missis Oldmor ham; bu ismni eslaganday bo‘lyapman. Qiziqishimni kechiring, lekin ko‘pincha bir do‘stni yo‘qlab kelganda boshqasini ham uchratib qolasiz.

— U kasalmand xonim, ser. Eri bir paytlar Gloster meri bo‘lgan. Shaharga kelganida doim bizda to‘xtaydi.

— Rahmat; qo‘rqamanki, u bilan tanishman deya olmayman. Bu savollar bilan biz juda muhim faktni aniqladik, Uotson, — davom etdi u past ovozda, birga yuqoriga chiqar ekanmiz. — Endi bilamizki, do‘stimizga bunchalik qiziqqan odamlar uning o‘z mehmonxonasiga joylashmagan. Demak, ular, ko‘rganimizdek, uni kuzatishga juda ishtiyoqmand bo‘lsalar ham, uning o‘zlarini ko‘rmasligini ham xuddi shunday istaydilar. Bu juda ko‘p narsani anglatadigan fakt.

— Nimani anglatadi?

— Shuni anglatadiki... hoy, azizim, nima bo‘ldi o‘zi?

Zina tepasidan burilganimizda to‘satdan ser Genri Baskervilning o‘zi bilan to‘qnashib qoldik. Uning yuzi g‘azabdan qizarib ketgan, bir qo‘lida eski, changli botinka ushlab turardi. U shu qadar g‘azablangan ediki, zo‘rg‘a gapira olardi, gapirganida esa ertalab undan eshitganimizdan ancha qo‘pol va ancha G‘arbcha shevada gapirardi.

— Menga shunday tuyuladiki, bu mehmonxonada meni go‘l o‘rnida ko‘rishyapti, — deb baqirdi u. — Ehtiyot bo‘lmasalar, noto‘g‘ri odam bilan hazillashayotganlarini ko‘rishadi. Qasamki, agar o‘sha yigit yo‘qolgan botinkamni topa olmasa, janjal chiqadi. Men ham hazilni tushunaman, mister Xolms, lekin bu safar ular biroz haddan oshdi.

— Hamon botinkangizni qidiryapsizmi?

— Ha, ser, va topmoqchiman ham.

— Lekin u yangi jigarrang botinka edi, demaganmidingiz?

— Shunday edi, ser. Endi esa eski qora botinka.

— Nima! Demoqchi emassizki...

— Aynan shuni demoqchiman. Dunyoda bor-yo‘g‘i uch juft poyabzalim bor edi: yangi jigarranglar, eski qoralar va hozir kiyib turgan laklangan tuflilar. Kecha kechasi jigarranglardan birini olib ketishdi, bugun esa qoralardan birini o‘marishdi. Xo‘sh, topdingmi? Gapir, odam, qaqqayib turma!

Sahnada hayajonlangan nemis ofitsiant paydo bo‘lgan edi.

— Yo‘q, ser; butun mehmonxonani so‘rab chiqdim, lekin hech kimdan hech narsa eshitmadim.

— Bilib qo‘y, yo bu botinka quyosh botguncha qaytadi, yo men boshqaruvchini ko‘rib, bu mehmonxonadan darhol chiqib ketishimni aytaman.

— Topiladi, ser — sizga va’da beraman, biroz sabr qilsangiz, topiladi.

— Topilgani yaxshi, chunki bu o‘g‘rilar uyasida yo‘qotadigan oxirgi narsam shu bo‘ladi. Xo‘p, xo‘p, mister Xolms, sizni shunday arzimas narsa bilan bezovta qilganim uchun kechirasiz...

— Menimcha, bu bezovta bo‘lishga arziydi.

— E, bu masalada juda jiddiy ko‘rinyapsiz.

— Buni qanday izohlaysiz?

— Izohlashga urinmayman ham. Bu boshimdan o‘tgan eng telbacha, eng g‘alati narsaga o‘xshaydi.

— Eng g‘alatisi, ehtimol... — dedi Xolms o‘ychanlik bilan.

— O‘zingiz bundan qanday xulosa chiqarasiz?

— Rostini aytsam, hali tushunganimni da’vo qilmayman. Bu ishingiz juda murakkab, ser Genri. Amakingizning o‘limi bilan birga olib qaralganda, men shug‘ullangan besh yuzta muhim ishning birortasi bunchalik chuqurga borishiga ishonchim komil emas. Lekin qo‘limizda bir nechta ip bor va ulardan biri yoki boshqasi bizni haqiqatga olib borishi ehtimoli katta. Noto‘g‘risini kuzatib vaqt yo‘qotishimiz mumkin, lekin ertami-kechmi to‘g‘risiga duch kelamiz.

Bizni bir yerga to‘plagan ish haqida kam gapirilgan yoqimli tushlik qildik. Xolms Baskervildan niyatlari haqida keyin biz o‘tgan shaxsiy mehmonxonada so‘radi.

— Baskervil-Xollga borish.

— Qachon?

— Hafta oxirida.

— Umuman olganda, — dedi Xolms, — qaroringiz oqilona deb o‘ylayman. Londonda sizni ta’qib qilishayotganiga yetarli dalillarim bor va bu ulkan shaharning millionlari orasida bu odamlar kimligini yoki maqsadlari nima ekanini aniqlash qiyin. Agar niyatlari yomon bo‘lsa, ular sizga ziyon yetkazishi mumkin va biz buning oldini olishda ojiz bo‘lardik. Bugun ertalab mening uyimdan sizni kuzatib borishganini bilmagansiz, shunday emasmi, doktor Mortimer?

Doktor Mortimer qattiq seskanib ketdi.

— Kuzatishganmi! Kim?

— Afsuski, aynan shuni ayta olmayman. Dartmurdagi qo‘shnilaringiz yoki tanishlaringiz orasida qora, qalin soqolli odam bormi?

— Yo‘q... yoki, to‘xtang... ha, bor. Ser Charlzning boshqaruvchisi Berrimor qalin qora soqolli odam.

— Ha! Berrimor qayerda?

— U qasrga qarab turibdi.

— U rostdan ham o‘sha yerdami yoki biror ehtimol bilan Londondami, aniqlaganimiz ma’qul.

— Buni qanday qila olasiz?

— Menga telegraf blankasini bering. «Ser Genri uchun hammasi tayyormi?» Bu yetarli. Manzil: mister Berrimor, Baskervil-Xoll. Eng yaqin telegrafxona qayerda? Grimpen. Juda yaxshi, Grimpen pochta boshlig‘iga ikkinchi telegramma yuboramiz: «Mister Berrimorga telegramma shaxsan uning qo‘liga topshirilsin. Agar u yo‘q bo‘lsa, iltimos, Nortumberlend mehmonxonasiga ser Genri Baskervilga telegraf orqali xabar bering.» Bu bizga kechgacha Berrimor Devonshirda o‘z joyidami yoki yo‘qmi, bildiradi.

— Shunday, — dedi Baskervil. — Aytgancha, doktor Mortimer, bu Berrimor o‘zi kim?

— U vafot etgan keksa qarovchining o‘g‘li. Ular to‘rt avloddan beri qasrga qarab kelishadi. Bilishimcha, u va xotini grafliktagi har qanday er-xotin kabi hurmatli odamlar.

— Shu bilan birga, — dedi Baskervil, — qasrda oiladan hech kim bo‘lmasa, bu odamlarning juda ajoyib uyi bor va hech qanday ishi yo‘qligi ham aniq.

— Bu to‘g‘ri.

— Berrimor ser Charlzning vasiyatidan biror narsa oldimi? — so‘radi Xolms.

— U va xotiniga besh yuz funtdan qoldi.

— Ha! Buni olishlarini bilishganmi?

— Ha; ser Charlz vasiyatining shartlari haqida gapirishni juda yaxshi ko‘rardi.

— Bu juda qiziq.

— Umid qilamanki, — dedi doktor Mortimer, — ser Charlzdan meros olgan har kimga shubha bilan qaramayapsiz, chunki menga ham ming funt qoldirilgan.

— Shundaymi! Yana kimga?

— Ayrim kishilarga ko‘plab arzimas summalar va ko‘p sonli jamoat xayriya muassasalariga. Qolgan hammasi ser Genriga o‘tdi.

— Qolgani qancha edi?

— Yetti yuz qirq ming funt.

Xolms hayrat bilan qoshlarini ko‘tardi.

— Gap bunchalik ulkan summa ustida ketayotganidan xabarim yo‘q edi, — dedi u.

— Ser Charlz boy degan nomga ega edi, lekin qimmatli qog‘ozlarini tekshirmagunimizcha uning qanchalik boy ekanini bilmasdik. Mulkning umumiy qiymati millionga yaqin edi.

— Voy-bo‘! Bu uchun odam bemalol tavakkal o‘yin o‘ynashi mumkin bo‘lgan mukofot. Yana bitta savol, doktor Mortimer. Faraz qilaylik, bu yerdagi yosh do‘stimizga biror narsa bo‘ldi — bu yoqimsiz farazni kechirasiz! — mulkni kim meros qilib olardi?

— Ser Charlzning ukasi Rodjer Baskervil uylanmay o‘tgani uchun mulk uzoq amakivachchalar bo‘lgan Desmondlarga o‘tardi. Jeyms Desmond — Uestmorlenddagi keksa ruhoniy.

— Rahmat. Bu tafsilotlarning hammasi juda qiziq. Mister Jeyms Desmond bilan uchrashganmisiz?

— Ha; u bir marta ser Charlzni ko‘rgani kelgan edi. U muhtaram qiyofali, avliyolarcha hayot kechiradigan odam. Esimda, ser Charlz qanchalik qistamasin, u undan hech qanday mablag‘ olishni rad etgan edi.

— Va bu sodda didli odam ser Charlzning minglarining merosxo‘ri bo‘lardi.

— U mulkning merosxo‘ri bo‘lardi, chunki mulk vaqf qilib bog‘langan. Agar hozirgi egasi boshqacha vasiyat qilmasa, u pulning ham merosxo‘ri bo‘lardi; egasi esa, albatta, pul bilan xohlaganini qila oladi.

— Siz vasiyatnomangizni yozdingizmi, ser Genri?

— Yo‘q, mister Xolms, yozmadim. Vaqtim bo‘lmadi, chunki ishlar qanday ekanini kechagina bildim. Lekin har holda, pul unvon va mulk bilan birga o‘tishi kerak deb hisoblayman. Bechora amakimning fikri ham shu edi. Agar egasining mulkni saqlashga puli yetarli bo‘lmasa, Baskervillarning shon-shuhratini qanday tiklaydi? Uy, yer va dollarlar birga bo‘lishi kerak.

— Mutlaqo to‘g‘ri. Xo‘sh, ser Genri, kechiktirmay Devonshirga borishingiz maqsadga muvofiqligi borasida men siz bilan bir fikrdaman. Qo‘yishim kerak bo‘lgan bitta shart bor. Siz albatta yolg‘iz bormasligingiz kerak.

— Doktor Mortimer men bilan qaytadi.

— Lekin doktor Mortimerning qarashi kerak bo‘lgan bemorlari bor, uyi esa sizning uyingizdan millarcha uzoqda. Dunyodagi barcha yaxshi niyati bilan ham u sizga yordam bera olmasligi mumkin. Yo‘q, ser Genri, siz o‘zingiz bilan doim yoningizda bo‘ladigan ishonchli odamni olishingiz kerak.

— O‘zingiz kela olasizmi, mister Xolms?

— Agar ishlar inqirozga yetsa, shaxsan hozir bo‘lishga harakat qilardim; lekin tushunasizki, keng maslahat amaliyotim va har tomondan menga keladigan doimiy murojaatlar tufayli Londondan noma’lum muddatga uzoqlashishim mumkin emas. Ayni damda Angliyaning eng hurmatli nomlaridan biri bir shantajchi tomonidan bulg‘anmoqda va halokatli janjalni faqat men to‘xtata olaman. Dartmurga borishim qanchalik imkonsiz ekanini ko‘rib turibsiz.

— Unda kimni tavsiya qilasiz?

Xolms qo‘lini mening bilagimga qo‘ydi.

— Agar do‘stim buni o‘z zimmasiga olsa, qiyin ahvolda qolganingizda yoningizda bo‘lishiga undan munosibroq odam yo‘q. Buni mendan ko‘ra ishonchliroq hech kim ayta olmaydi.

Taklif meni butunlay kutilmaganda tutdi, lekin javob berishga ulgurmasimdan, Baskervil qo‘limni ushlab, samimiy siqdi.

— Mana bu rostdan ham juda mehribonlik, doktor Uotson, — dedi u. — Ahvolimni ko‘rib turibsiz, masalani ham men qanchalik bilsam, shunchalik bilasiz. Agar Baskervil-Xollga kelib, bu ishda menga yordam bersangiz, buni hech qachon unutmayman.

Sarguzasht va’dasi meni doim maftun qilgan va Xolmsning so‘zlari hamda baronetning meni hamroh sifatida bunchalik ishtiyoq bilan qarshi olishi meni faxrlantirdi.

— Bajonidil boraman, — dedim men. — Vaqtimni bundan yaxshiroq qanday sarflashim mumkinligini bilmayman.

— Va menga juda puxta hisobot berib turasiz, — dedi Xolms. — Inqiroz kelganida, kelishi aniq, qanday harakat qilishingizni men ko‘rsataman. Shanbagacha hammasi tayyor bo‘lar, shekilli?

— Bu doktor Uotsonga to‘g‘ri keladimi?

— Mutlaqo.

— Unda, agar aksini eshitmasangiz, shanba kuni Paddingtondan soat o‘n yarimda jo‘naydigan poyezdda uchrashamiz.

Biz ketish uchun o‘rnimizdan turgan edik, Baskervil g‘alaba bilan xitob qildi va xonaning burchaklaridan biriga sho‘ng‘ib, javon tagidan jigarrang botinkani sug‘urib oldi.

— Yo‘qolgan botinkam! — deb qichqirdi u.

— Barcha qiyinchiliklarimiz ham shunday oson yo‘qolsin! — dedi Sherlok Xolms.

— Lekin bu juda g‘alati narsa, — dedi doktor Mortimer. — Tushlikdan oldin bu xonani sinchiklab qidirgan edim.

— Men ham, — dedi Baskervil. — Har bir dyuymini.

— O‘shanda bu yerda botinka yo‘q edi, albatta.

— Unda biz tushlik qilayotganimizda ofitsiant uni shu yerga qo‘ygan bo‘lsa kerak.

Nemisni chaqirishdi, lekin u bu ishdan hech narsa bilmasligini aytdi, hech qanday surishtiruv ham masalani oydinlashtira olmadi. Bir-birini shunchalik tez kuzatib kelgan o‘sha doimiy va ko‘rinishidan maqsadsiz kichik sirlar zanjiriga yana bir halqa qo‘shilgan edi. Ser Charlz o‘limining butun dahshatli hikoyasini bir chetga surib qo‘ysak ham, ikki kun ichida bir qator tushuntirib bo‘lmaydigan voqealar yuz bergan edi: bosma so‘zlardan tuzilgan xatning kelishi, aravadagi qora soqolli josus, yangi jigarrang botinkaning yo‘qolishi, eski qora botinkaning yo‘qolishi va endi yangi jigarrang botinkaning qaytishi. Beyker-stritga qaytayotganimizda Xolms aravada jim o‘tirdi va uning chimirilgan qoshlari va o‘tkirlashgan yuzidan uning aqli ham, meniki kabi, bu barcha g‘alati va ko‘rinishidan bir-biriga bog‘liq bo‘lmagan voqealar sig‘adigan biror reja tuzish bilan band ekanini bilardim. Kunduzi va kechaning kech soatlarigacha u tamaki va o‘yga cho‘mib o‘tirdi.

Kechki ovqatdan sal oldin ikkita telegramma keltirildi. Birinchisida shunday deyilgan edi:

Berrimor qasrda ekanini hozirgina bildim. BASKERVIL.

Ikkinchisi:

Ko‘rsatilgandek yigirma uchta mehmonxonani aylanib chiqdim, lekin afsuski, «Times»ning kesilgan sahifasi izini topa olmadim. KARTRAYT.

— Mana ikkita ipim uzildi, Uotson. Hamma narsa sizga qarshi ketayotgan ishdan ko‘ra rag‘batlantiruvchiroq narsa yo‘q. Boshqa iz qidirishimiz kerak.

— Hali josusni olib yurgan aravakash bor.

— Aynan. Uning ismi va manzilini Rasmiy ro‘yxatdan olish uchun telegramma yubordim. Bu mening savolimga javob bo‘lsa, ajablanmayman.

Lekin qo‘ng‘iroq javobdan ham mamnunroq narsa bo‘lib chiqdi, chunki eshik ochildi va aftidan o‘sha odamning o‘zi bo‘lgan qo‘pol ko‘rinishli kishi kirib keldi.

— Bosh idoradan bu manzildagi bir janob 2704-raqamni so‘rab-surishtirganini eshitdim, — dedi u. — Yetti yildan beri aravamni haydayman va bitta ham shikoyat bo‘lmagan. Menga qarshi nima borligini yuzingizga so‘rash uchun to‘g‘ri hovlidan bu yerga keldim.

— Dunyoda senga qarshi hech narsam yo‘q, do‘stim, — dedi Xolms. — Aksincha, savollarimga aniq javob bersang, senga yarim soveren beraman.

— Xo‘sh, bugun omadli kunim ekan, shubhasiz, — dedi aravakash tirjayib. — Nima so‘ramoqchi edingiz, ser?

— Avvalo isming va manzilingni, keyin yana kerak bo‘lib qolsang.

— Jon Kleyton, Terpi-strit 3, Boro. Aravam Vaterloo stansiyasi yaqinidagi Shiplining hovlisidan chiqadi.

Sherlok Xolms buni yozib oldi.

— Endi, Kleyton, bugun ertalab soat o‘nda kelib bu uyni kuzatgan va keyin ikki janobni Rijent-strit bo‘ylab kuzatib borgan yo‘lovching haqida menga hamma narsani aytib ber.

Odam hayron bo‘lgan va biroz xijolat tortganga o‘xshardi.

— Sizga biror narsa aytishimning foydasi yo‘q, chunki siz allaqachon men qancha bilsam, shuncha bilasiz shekilli, — dedi u. — Gapning rosti, o‘sha janob menga detektiv ekanini va u haqda hech kimga hech narsa demasligim kerakligini aytdi.

— Do‘stim, bu juda jiddiy ish va mendan biror narsani yashirishga urinsang, o‘zingni ancha yomon ahvolda topishing mumkin. Yo‘lovching senga detektiv ekanini aytdi, deysanmi?

— Ha, aytdi.

— Buni qachon aytdi?

— Mendan ajralib ketayotganda.

— Yana biror narsa dedimi?

— Ismini aytdi.

Xolms menga tez, g‘olibona nigoh tashladi.

— Oh, ismini aytdi, shundaymi? Bu ehtiyotsizlik bo‘libdi. U aytgan ism qanday edi?

— Uning ismi, — dedi aravakash, — mister Sherlok Xolms edi.

Do‘stimni aravakashning bu javobidan bunchalik butunlay dovdirab qolganini hech qachon ko‘rmagan edim. Bir lahza u indamay hayratda o‘tirdi. Keyin samimiy qahqaha otdi.

— Zarba, Uotson — inkor etib bo‘lmaydigan zarba! — dedi u. — O‘zimniki kabi tez va egiluvchan qilichni his qilyapman. Bu safar u meni juda chiroyli urdi. Demak, uning ismi Sherlok Xolms edi, shundaymi?

— Ha, ser, janobning ismi shu edi.

— Ajoyib! Uni qayerda olganingni va nima bo‘lganini hammasini aytib ber.

— U soat to‘qqiz yarimda Trafalgar maydonida meni chaqirdi. Detektiv ekanini aytdi va agar kun bo‘yi u xohlagan narsani aynan bajarsam va hech qanday savol bermasam, ikki gineya berishini taklif qildi. Men jon deb rozi bo‘ldim. Avval Nortumberlend mehmonxonasiga bordik va ikki janob chiqib, bekatdan arava olgunlaricha o‘sha yerda kutdik. Ularning aravasini shu atrofda bir joyda to‘xtaguncha kuzatdik.

— Aynan shu eshik oldida, — dedi Xolms.

— Buni aniq ayta olmayman, lekin, menimcha, yo‘lovchim hammasini bilardi. Ko‘chaning o‘rtasida to‘xtab, bir yarim soat kutdik. Keyin ikki janob piyoda yonimizdan o‘tishdi va biz Beyker-strit bo‘ylab ularni kuzatib bordik va...

— Bilaman, — dedi Xolms.

— ...Rijent-stritning to‘rtdan uch qismiga yetguncha. Keyin mening janobim tuynukni ochdi va imkoni boricha tezroq darhol Vaterloo stansiyasiga haydashimni qichqirdi. Biyani qamchiladim va o‘n daqiqaga yetmay u yerda edik. Keyin u ikki gineyasini mardona to‘ladi va stansiyaga kirib ketdi. Faqat ketayotganda burilib, dedi: «Mister Sherlok Xolmsni olib yurganingni bilish senga qiziq bo‘lishi mumkin.» Ismni shunday bildim.

— Tushunarli. Va uni boshqa ko‘rmadingmi?

— Stansiyaga kirgandan keyin ko‘rmadim.

— Mister Sherlok Xolmsni qanday ta’riflaysan?

Aravakash boshini qashidi.

— Xo‘sh, uni ta’riflash unchalik oson janob emas edi. Unga qirq yosh berardim, o‘rta bo‘yli edi, sizdan ikki-uch dyuym pastroq, ser. Zodagonlardek kiyingan edi, uchi to‘rtburchak qirqilgan qora soqoli va oqarib ketgan yuzi bor edi. Bundan ortiq biror narsa ayta olamanmi, bilmayman.

— Ko‘zlarining rangi?

— Yo‘q, buni ayta olmayman.

— Eslay oladigan boshqa hech narsa yo‘qmi?

— Yo‘q, ser; hech narsa.

— Xo‘p, mana senga yarim sovereningni. Yana ma’lumot olib kelsang, yana bittasi seni kutyapti. Xayrli tun!

— Xayrli tun, ser, rahmat!

Jon Kleyton kulib chiqib ketdi va Xolms yelka qisib, achchiq tabassum bilan menga o‘girildi.

— Uchinchi ipimiz ham uzildi va boshlagan joyimizda tugatdik, — dedi u. — Ayyor muttaham! U bizning uy raqamimizni bilardi, ser Genri Baskervil men bilan maslahatlashganini bilardi, Rijent-stritda mening kim ekanimni payqadi, aravaning raqamini olganimni va aravakashni topishimni taxmin qildi va shu bilan bu surbet xabarni qaytarib yubordi. Sizga aytaman, Uotson, bu safar qilichimizga munosib dushmanga duch keldik. Londonda menga mot qilishdi. Sizga faqat Devonshirda omadingizni tilashim mumkin. Lekin ko‘nglim bu haqda tinch emas.

— Nima haqda?

— Sizni yuborish haqda. Bu xunuk ish, Uotson, xunuk va xavfli ish, qanchalik ko‘p ko‘rsam, shunchalik kam yoqadi. Ha, azizim, kulishingiz mumkin, lekin sizga so‘z beramanki, sizni yana Beyker-stritda sog‘-salomat ko‘rsam, juda xursand bo‘laman.$kitap$, 1587) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 5, $kitap$6. Baskervil-Xoll$kitap$, $kitap$Ser Genri Baskervil va doktor Mortimer belgilangan kuni tayyor edilar va biz kelishilganidek Devonshirga yo‘l oldik. Janob Sherlok Xolms men bilan stansiyagacha bordi va menga so‘nggi tayinlari va maslahatlarini berdi.

— Nazariya yoki shubhalarni taklif qilib, fikringizga ta’sir qilmayman, Uotson, — dedi u. — Sizdan faqat menga faktlarni imkon qadar to‘liq yetkazishingizni istayman, nazariya tuzishni esa menga qoldirishingiz mumkin.

— Qanday faktlar? — so‘radim men.

— Ish bilan, qanchalik bilvosita bo‘lmasin, aloqasi bo‘lishi mumkin bo‘lgan har qanday narsa, ayniqsa yosh Baskervil va uning qo‘shnilari o‘rtasidagi munosabatlar yoki ser Charlzning o‘limiga oid har qanday yangi tafsilotlar. So‘nggi bir necha kun ichida o‘zim ham ba’zi surishtiruvlar qildim, lekin natijalar, qo‘rqamanki, salbiy. Faqat bitta narsa aniq ko‘rinadi: keyingi merosxo‘r mister Jeyms Desmond juda xushfe’l keksa janob, shuning uchun bu ta’qib undan kelib chiqmaydi. Menimcha, uni hisob-kitoblarimizdan butunlay chiqarib tashlashimiz mumkin. Botqoqlikda ser Genri Baskervilni haqiqatda o‘rab turadigan odamlar qoladi.

— Birinchi navbatda bu Berrimor er-xotindan qutulish yaxshi bo‘lmasmidi?

— Aslo yo‘q. Bundan katta xato qila olmaysiz. Agar ular aybsiz bo‘lsa, bu shafqatsiz adolatsizlik bo‘lardi, aybdor bo‘lsalar esa, aybini isbotlash imkoniyatidan butunlay voz kechgan bo‘lardik. Yo‘q, yo‘q, ularni gumondorlar ro‘yxatimizda saqlab qolamiz. Keyin, yanglishmasam, qasrda otboqar bor. Botqoqlikda ikki fermer bor. Butunlay halol deb hisoblaydigan do‘stimiz doktor Mortimer bor, uning haqida hech narsa bilmaydigan xotini bor. Mana bu tabiatshunos Steplton bor va jozibali yosh xonim deb aytiladigan singlisi bor. Lafter-Xolldan mister Franklend bor, u ham noma’lum omil, yana bir-ikki qo‘shni bor. Ana shu odamlar sizning alohida o‘rganishingiz kerak bo‘lganlar.

— Qo‘limdan kelganini qilaman.

— Qurolingiz bor, shekilli?

— Ha, olib olishni ma’qul ko‘rdim.

— Albatta. Revolveringizni kecha-kunduz yoningizda tuting va ehtiyot choralarini hech qachon bo‘shashtirmang.

Do‘stlarimiz allaqachon birinchi klass vagonidan joy olib, platformada bizni kutib turishardi.

— Yo‘q, hech qanday yangilik yo‘q, — dedi doktor Mortimer do‘stimning savollariga javoban. — Bir narsaga qasam icha olaman: so‘nggi ikki kun ichida bizni kuzatishmadi. Hech qachon sergaklik bilan atrofni kuzatmasdan tashqariga chiqmadik va hech kim e’tiborimizdan chetda qola olmasdi.

— Doim birga bo‘ldingiz, shekilli?

— Kecha tushdan keyin bundan mustasno. Shaharga kelganimda odatda bir kunni butunlay ko‘ngilxushlikka bag‘ishlayman, shuning uchun uni Jarrohlar kolleji muzeyida o‘tkazdim.

— Men esa parkka odamlarni tomosha qilgani bordim, — dedi Baskervil.

— Lekin hech qanday muammo bo‘lmadi.

— Baribir ehtiyotsizlik edi, — dedi Xolms boshini chayqab, juda jiddiy qiyofada. — Iltimos qilaman, ser Genri, yolg‘iz yurmang. Yursangiz, boshingizga katta ko‘rgilik tushadi. Ikkinchi botinkangizni topdingizmi?

— Yo‘q, ser, abadiy yo‘qoldi.

— Shundaymi. Bu juda qiziq. Xo‘p, xayr, — deya qo‘shib qo‘ydi u poyezd platforma bo‘ylab sirpana boshlaganda. — Ser Genri, doktor Mortimer bizga o‘qib bergan o‘sha g‘alati qadimiy rivoyatdagi jumlalardan birini yodda tuting va yovuzlik kuchlari avjga chiqadigan qorong‘i soatlarda botqoqlikdan uzoq bo‘ling.

Platformani ancha ortda qoldirganimizda orqaga qaradim va Xolmsning baland, qat’iy qiyofasi qimirlamay turib, ortimizdan qarab qolganini ko‘rdim.

Yo‘l tez va yoqimli o‘tdi, men uni ikki hamrohim bilan yaqinroq tanishish va doktor Mortimerning spanieli bilan o‘ynash bilan o‘tkazdim. Bir necha soat ichida jigarrang tuproq qizg‘ishga aylandi, g‘isht o‘rnini granit egalladi, yaxshi to‘siq bilan o‘ralgan dalalarda qizil sigirlar o‘tlab yurardi, u yerdagi qalin o‘tlar va serobroq o‘simliklar boyroq, ammo namroq iqlimdan dalolat berardi. Yosh Baskervil derazadan hayajon bilan tikilar va Devon manzarasining tanish xususiyatlarini tanir ekan, quvonchdan baland ovozda xitob qilardi.

— Bu yerdan ketganimdan beri dunyoning ancha qismini kezdim, doktor Uotson, — dedi u, — lekin bunga teng keladigan joyni ko‘rmadim.

— O‘z grafligiga qasam ichmaydigan devonshirlikni hech ko‘rmaganman, — dedim men.

— Bu grafliktan ko‘ra odamlarning zotiga ham bog‘liq, — dedi doktor Mortimer. — Bu yerdagi do‘stimizga bir nazar tashlasangiz, ichida kelt jo‘shqinligi va sadoqat qudratini olib yuruvchi yumaloq kelt boshini ko‘rasiz. Bechora ser Charlzning boshi juda kam uchraydigan tipda, belgilari bo‘yicha yarim gel, yarim ivern edi. Lekin Baskervil-Xollni oxirgi marta ko‘rganingizda juda yosh edingiz, shunday emasmi?

— Otam vafot etganida o‘smir bola edim va qasrni hech ko‘rmagan edim, chunki u Janubiy qirg‘oqdagi kichik bir uychada yashardi. U yerdan to‘g‘ri Amerikadagi bir do‘stimnikiga ketdim. Sizga aytaman, bu menga ham doktor Uotsonga qanchalik yangi bo‘lsa, shunchalik yangi va botqoqlikni ko‘rishga juda intiqman.

— Shundaymi? Unda istagingiz osongina amalga oshadi, chunki mana botqoqlikning birinchi ko‘rinishi, — dedi doktor Mortimer vagon derazasidan ishora qilib.

Dalalarning yashil kvadratlari va o‘rmonning past egri chizig‘i ortida, uzoqda, g‘alati tishli cho‘qqisi bor kulrang, g‘amgin tepalik ko‘tarilib turardi, uzoqdan xira va noaniq, xuddi tushdagi qandaydir fantastik manzaradek. Baskervil uzoq vaqt ko‘zlarini unga tikib o‘tirdi va men uning hayajonli yuzida bu uning uchun qanchalik katta ma’no kasb etishini o‘qidim: o‘z qonidan bo‘lgan erkaklar uzoq vaqt hukmronlik qilgan va bunchalik chuqur iz qoldirgan o‘sha g‘alati joyni birinchi marta ko‘rishi edi. U tvid kostyumi va amerikacha talaffuzi bilan oddiy temir yo‘l vagonining burchagida o‘tirardi, lekin men uning qorachadan kelgan, ifodali yuziga qarar ekanman, uning o‘sha asl qonli, olovli va hukmron erkaklar uzun silsilasining naqadar haqiqiy avlodi ekanini har qachongidan ko‘proq his qildim. Uning qalin qoshlarida, nozik burun kataklarida va katta jigarrang ko‘zlarida g‘urur, mardlik va kuch bor edi. Agar o‘sha vahimali botqoqlikda oldimizda qiyin va xavfli izlanish turgan bo‘lsa, bu hech bo‘lmasa, xavfni jasorat bilan baham ko‘rishiga ishonch bilan tavakkal qilish mumkin bo‘lgan hamroh edi.

Poyezd yo‘l bo‘yidagi kichik bir stansiyada to‘xtadi va hammamiz tushdik. Tashqarida, past oq panjara ortida, ikki pakana ot qo‘shilgan arava kutib turardi. Kelishimiz, aftidan, katta voqea edi, chunki stansiya boshlig‘i va hammollar yuklarimizni olib chiqish uchun atrofimizga to‘planishdi. Bu shirin, sodda qishloq joyi edi, lekin darvoza yonida qisqa miltiqlariga suyanib turgan va o‘tib ketayotganimizda bizga o‘tkir nazar tashlagan qora formadagi ikki askarnamo odamni ko‘rib hayron bo‘ldim. Qo‘pol yuzli, g‘adir-budur, pakana aravakash ser Genri Baskervilga salom berdi va bir necha daqiqadan keyin keng, oq yo‘l bo‘ylab tez uchib borardik. Ikki tomonimizda to‘lqinsimon yaylovlar yuqoriga ko‘tarilar, qalin yashil barglar orasidan uchburchak peshtoqli eski uylar mo‘ralab turardi, lekin osuda va quyoshli qishloq ortida, kechki osmonga qarshi qorayib, tishli va dahshatli tepaliklar bilan bo‘lingan botqoqlikning uzun, g‘amgin egri chizig‘i doim ko‘tarilib turardi.

Arava yon yo‘lga burildi va biz asrlar davomida g‘ildiraklar yeyib yuborgan chuqur so‘qmoqlar bo‘ylab yuqoriga ko‘tarildik, ikki tomonimizda tomchilab turgan mox va etli qirqquloqlar bilan og‘irlashgan baland qirg‘oqlar bor edi. Bronza tusga kirayotgan qirqquloqlar va xoldor maymunjon botayotgan quyosh nurida yaltirardi. Hamon to‘xtovsiz ko‘tarilib, tor granit ko‘prikdan o‘tdik va kulrang xarsanglar orasida ko‘piklanib, guvillab tez oqayotgan shovqinli soy bo‘ylab yurdik. Yo‘l ham, soy ham pakana eman va archa bilan qoplangan vodiy bo‘ylab yuqoriga burilib-burilib ketardi. Har bir burilishda Baskervil quvonch bilan xitob qilar, atrofga hayajon bilan qarar va son-sanoqsiz savollar berardi. Uning ko‘ziga hamma narsa go‘zal tuyulardi, lekin menga yilning so‘nib borayotganini bunchalik aniq ko‘rsatib turgan qishloq ustiga qandaydir g‘amginlik cho‘kkanday tuyuldi. Sariq barglar so‘qmoqlarni gilam kabi qoplab, biz o‘tayotganimizda ustimizga uchib tushardi. Chiriyotgan barg uyumlari orasidan o‘tganimizda g‘ildiraklarimizning taqir-tuquri tinardi — menga tabiat Baskervillarning qaytib kelayotgan merosxo‘ri aravasi oldiga sochayotgan g‘amgin sovg‘alardek tuyuldi.

— Hoy! — deb xitob qildi doktor Mortimer. — Bu nima?

Oldimizda qir-adir bilan qoplangan tik bir yer egri chizig‘i — botqoqlikning tashqariga chiqib turgan bir tumshug‘i — yotardi. Uning tepasida, poydevordagi otliq haykaldek qattiq va aniq, qorong‘i va qahrli otliq askar turardi, miltig‘i bilagi ustida tayyor holda turardi. U biz ketayotgan yo‘lni kuzatardi.

— Bu nima, Perkins? — so‘radi doktor Mortimer.

Aravakashimiz o‘rindig‘ida yarim o‘girildi.

— Prinstaundan bir mahbus qochibdi, ser. Uch kundan beri tashqarida, nazoratchilar har bir yo‘l va har bir stansiyani kuzatishyapti, lekin hali uning izini ko‘rishmadi. Bu yerdagi fermerlarga bu yoqmayapti, ser, bu aniq.

— Lekin tushunishimcha, agar ma’lumot bera olsalar, besh funt olishadi.

— Ha, ser, lekin besh funt olish imkoniyati bo‘g‘zingiz kesilish imkoniyati oldida juda arzimas narsa. Ko‘rasizmi, u oddiy mahbusga o‘xshamaydi. Bu hech narsadan qaytmaydigan odam.

— Kim u o‘zi?

— Notting-Xill qotili Selden.

Men bu ishni yaxshi eslardim, chunki jinoyatning g‘ayrioddiy vahshiyligi va qotilning barcha harakatlariga xos bo‘lgan bebosh shafqatsizlik tufayli Xolms u bilan qiziqqan edi. Uning o‘lim jazosi yengillashtirilganining sababi, xatti-harakati shu qadar dahshatli ediki, uning to‘liq es-hushi joyidaligiga ba’zi shubhalar paydo bo‘lgan edi. Aravamiz bir tepalik ustiga chiqdi va oldimizda g‘adir-budur, qoyali tosh uyumlari va cho‘qqilar bilan xoldor bo‘lgan botqoqlikning ulkan kengligi ko‘tarildi. Undan esgan sovuq shamol bizni titratib yubordi. U yerda, o‘sha kimsasiz tekislikda qayerdadir, uni quvib chiqargan butun insoniyatga qarshi yuragi kinga to‘la, yovvoyi hayvondek inda yashiringan bu shaytoniy odam pusib yotardi. Taqir sahroning, muzlatuvchi shamolning va qorayib borayotgan osmonning dahshatli ruhini to‘ldirish uchun faqat shu yetishmasdi. Hatto Baskervil ham jim bo‘lib qoldi va paltosiga mahkamroq o‘raldi.

Serhosil yerlarni ortda va pastda qoldirgan edik. Endi unga orqaga qarab tikilardik: past quyoshning qiya nurlari soylarni oltin iplarga aylantirar, omoch yangi haydagan qizil tuproq va o‘rmonlarning keng chalkashligi ustida yaltirardi. Oldimizdagi yo‘l ulkan xarsanglar sochilgan, qizg‘ish-jigarrang va zaytun rang ulkan yonbag‘irlar ustidan tobora taqirroq va yovvoyiroq bo‘lib bordi. Vaqti-vaqti bilan devori va tomi toshdan, qo‘pol chiziqlarini yumshatadigan bitta ham pechagi bo‘lmagan botqoqlik uychasi yonidan o‘tardik. To‘satdan biz yillar davomidagi bo‘ronlar g‘azabidan qiyshaygan va egilgan pakana eman va archalar bilan qoplangan kosasimon chuqurlikka qaradik. Daraxtlar ustidan ikkita baland, ingichka minora ko‘tarilib turardi. Aravakash qamchisi bilan ishora qildi.

— Baskervil-Xoll, — dedi u.

Uning egasi o‘rnidan turib, qizargan yonoqlari va porlayotgan ko‘zlari bilan tikilib turardi. Bir necha daqiqadan keyin biz darvozaxona darvozalariga yetib keldik: bu ikki tomonida likenlar bosgan, ob-havodan yemirilgan, tepasida Baskervillarning to‘ng‘iz boshlari bo‘lgan ustunlar bilan, zarb qilingan temirdan fantastik naqshlar labirinti edi. Darvozaxona qora granit va ochilib qolgan tom to‘sinlaridan iborat xaroba edi, lekin uning qarshisida yarim qurilgan yangi bino turardi — ser Charlzning Janubiy Afrika oltinining birinchi mevasi.

Darvozadan xiyobonga o‘tdik, u yerda g‘ildiraklar yana barglar orasida tinchidi, keksa daraxtlar esa shoxlarini boshimiz ustida g‘amgin tunnel qilib cho‘zib turardi. Baskervil uzun, qorong‘i xiyobon bo‘ylab, uy narigi chekkada arvohdek xira yaltirab turgan joyga qarab, titrab ketdi.

— Shu yerdami edi? — so‘radi u past ovozda.

— Yo‘q, yo‘q, tis xiyoboni narigi tomonda.

Yosh merosxo‘r g‘amgin yuz bilan atrofga qaradi.

— Bunday joyda amakim boshiga balo kelayotganini his qilganiga ajablanmaslik kerak, — dedi u. — Har qanday odamni qo‘rqitishga yetadi. Olti oy ichida bu yerga bir qator elektr chiroqlar o‘rnataman, mana shu yerga, qasr eshigi oldiga ming sham quvvatli Svon va Edison chiroqlari qo‘yilsa, bu joyni tanimay qolasiz.

Xiyobon keng maysazorga ochildi va uy oldimizda paydo bo‘ldi. So‘nayotgan yorug‘likda markazi og‘ir bino bloki ekanini, undan ayvon oldinga chiqib turganini ko‘ra oldim. Butun old tomoni pechak bilan qoplangan, deraza yoki gerb qorong‘i pardani teshib o‘tgan joylarda u yer-bu yerda pechak kesib tashlangan edi. Bu markaziy blokdan qadimiy, shinakli va ko‘plab o‘q teshiklari bilan teshilgan egizak minoralar ko‘tarilgan edi. Minoralarning o‘ng va chap tomonida qora granitdan qurilgan zamonaviyroq qanotlar bor edi. Og‘ir romli derazalar orqali xira yorug‘lik tushib turar, tik, o‘tkir burchakli tomdan ko‘tarilgan baland mo‘rilardan esa yagona qora tutun ustuni otilib chiqardi.

— Xush kelibsiz, ser Genri! Baskervil-Xollga xush kelibsiz!

Baland bo‘yli bir odam arava eshigini ochish uchun ayvon soyasidan chiqdi. Zalning sariq yorug‘ligiga qarshi bir ayolning qorasi ko‘rindi. U tashqariga chiqib, odamga sumkalarimizni tushirishda yordam berdi.

— To‘g‘ri uyga ketishimga qarshi emassiz, ser Genri? — dedi doktor Mortimer. — Xotinim meni kutyapti.

— Qolib, kechki ovqat qilmaysizmi?

— Yo‘q, ketishim kerak. Meni biror ish kutayotgan bo‘lsa kerak. Uyni ko‘rsatish uchun qolardim, lekin Berrimor mendan yaxshiroq yo‘l ko‘rsatuvchi bo‘ladi. Xayr, agar biror xizmatim kerak bo‘lsa, kechasimi-kunduzimi meni chaqirishdan tortinmang.

Ser Genri bilan zalga burilganimizda g‘ildiraklar tovushi xiyobon bo‘ylab tindi va eshik ortimizdan og‘ir gursillab yopildi. Biz o‘zimizni topgan xona chiroyli edi: katta, baland va asrlar qoraytirgan ulkan eman to‘sinlar bilan qoplangan. Baland temir tayanchlar ortidagi katta eski uslubdagi kaminda xodalar chirsillab yonardi. Ser Genri bilan qo‘llarimizni unga cho‘zdik, chunki uzoq yo‘ldan uvushib qolgan edik. Keyin atrofimizga — eski rangli oynalardan yasalgan baland, ingichka derazaga, eman taxtakashlikka, bug‘u boshlariga, devorlardagi gerblarga qaradik, markaziy chiroqning xira yorug‘ida hammasi xira va g‘amgin edi.

— Xuddi tasavvur qilganimdek, — dedi ser Genri. — Eski oilaviy uyning ayni tasviri emasmi? Mening ajdodlarim besh yuz yildan beri yashagan zal aynan shu ekanini o‘ylash! Bu haqda o‘ylash meni chuqur ta’sirlantiradi.

Atrofiga qarar ekan, uning qoramtir yuzi bolalarcha jo‘shqinlik bilan yorishganini ko‘rdim. U turgan joyda yorug‘lik uning ustiga tushib turardi, lekin uzun soyalar devorlardan pastga tushib, tepasida qora soyabon kabi osilib turardi. Berrimor yuklarimizni xonalarimizga olib borib qaytgan edi. U endi yaxshi tarbiya ko‘rgan xizmatkorning vazmin qiyofasi bilan oldimizda turardi. U ko‘zga tashlanadigan qiyofali odam edi: baland bo‘yli, kelishgan, to‘rtburchak qora soqolli, rangpar, nafis yuz chiziqlari bilan.

— Kechki ovqat darhol tortilishini istaysizmi, ser?

— Tayyormi?

— Bir necha daqiqada, ser. Xonalaringizda issiq suv bor. Xotinim va men, ser Genri, siz yangi tartiblaringizni o‘rnatmaguningizcha siz bilan qolishdan xursand bo‘lamiz, lekin tushunasizki, yangi sharoitda bu uy ancha ko‘p xizmatkorni talab qiladi.

— Qanday yangi sharoit?

— Faqat shuni nazarda tutdim, ser, ser Charlz juda xilvat hayot kechirardi va biz uning ehtiyojlarini qondira olardik. Siz, tabiiyki, ko‘proq mehmon kutishni xohlaysiz, shuning uchun xo‘jaligingizda o‘zgarishlar kerak bo‘ladi.

— Siz va xotiningiz ketmoqchi ekaningizni aytmoqchimisiz?

— Faqat sizga mutlaqo qulay bo‘lganda, ser.

— Lekin oilangiz bir necha avloddan beri biz bilan, shunday emasmi? Bu yerdagi hayotimni eski oilaviy aloqani uzish bilan boshlashdan afsuslanardim.

Boshqaruvchining oppoq yuzida qandaydir hayajon belgilarini ko‘rgandek bo‘ldim.

— Men ham shunday his qilaman, ser, xotinim ham. Lekin rostini aytsam, ser, ikkalamiz ham ser Charlzga juda bog‘langan edik, uning o‘limi bizni larzaga soldi va bu muhitni biz uchun juda og‘riqli qilib qo‘ydi. Qo‘rqamanki, Baskervil-Xollda boshqa hech qachon ko‘nglimiz tinch bo‘lmaydi.

— Lekin nima qilmoqchisiz?

— Shubha qilmaymanki, ser, biror ish boshlab, oyoqqa turib olamiz. Ser Charlzning saxiyligi bizga buning imkonini berdi. Endi, ser, sizga xonalaringizni ko‘rsatsam yaxshi bo‘lar.

Eski zalning tepasini ikki tomonlama zinadan chiqiladigan, panjarali to‘rtburchak galereya aylanib o‘tardi. Bu markaziy nuqtadan binoning butun uzunligi bo‘ylab ikkita uzun yo‘lak cho‘zilgan bo‘lib, barcha yotoqxonalar ularga ochilardi. Meniki Baskervilniki bilan bir qanotda va deyarli qo‘shni edi. Bu xonalar uyning markaziy qismidan ancha zamonaviyroq ko‘rinardi, yorqin gulqog‘ozlar va ko‘plab shamlar kelishimiz ongimda qoldirgan g‘amgin taassurotni bir oz tarqatdi.

Lekin zalga ochiladigan ovqatxona soya va g‘amginlik maskani edi. Bu oila o‘tiradigan supani xizmatkorlar uchun ajratilgan pastki qismdan bitta zina ajratib turadigan uzun xona edi. Uning bir chetida unga qarab turgan sozandalar balkoni bor edi. Boshimiz ustidan qora to‘sinlar o‘tgan, ularning ortida tutundan qoraygan shift ko‘rinardi. Uni yoritadigan qator-qator alangali mash’alalar va qadimiy ziyofatning rang-barangligi va qo‘pol shodligi bilan u yumshashi mumkin edi; lekin endi, qora kiyimli ikki janob abajurli chiroq tashlagan kichik yorug‘lik doirasida o‘tirganida, odamning ovozi pasayib, ruhi cho‘kib qolardi. Elizabet davri ritsaridan Regentlik davri olifta yigitigacha har xil libosdagi ajdodlarning xira qatori yuqoridan bizga tikilib, sokin hamrohliklari bilan bizni cho‘chitardi. Kam gaplashdik va men, hech bo‘lmasa, ovqat tugab, zamonaviy bilyard xonasiga o‘tib sigaret chekishimiz mumkin bo‘lganda xursand bo‘ldim.

— Qasamki, bu unchalik quvnoq joy emas, — dedi ser Genri. — O‘ylaymanki, odam vaqt o‘tib unga ko‘nikadi, lekin hozircha o‘zimni biroz begonadek his qilyapman. Agar amakim bunday uyda yolg‘iz yashagan bo‘lsa, biroz qo‘rqoq bo‘lib qolganiga ajablanmayman. Mayli, agar sizga ham ma’qul bo‘lsa, bugun erta yotamiz, ehtimol ertalab hamma narsa quvnoqroq ko‘rinar.

Yotishdan oldin pardalarimni surib, derazamdan tashqariga qaradim. Deraza qasr eshigi oldidagi maysazorga qaragan edi. Narida ikki o‘rmoncha kuchayib borayotgan shamolda ingrab, chayqalardi. Yugurayotgan bulutlar yoriqlaridan yarim oy chiqdi. Uning sovuq yorug‘ida daraxtlar ortida singan qoyalar chizig‘ini va g‘amgin botqoqlikning uzun, past egri chizig‘ini ko‘rdim. Oxirgi taassurotim ham qolganlariga mos ekanini his qilib, pardani yopdim.

Lekin bu hali oxirgisi emas edi. O‘zimni charchagan, lekin uyg‘oq his qildim, kelmayotgan uyquni izlab, u yondan bu yonga bezovta ag‘darildim. Uzoqda chalinayotgan soat har chorak soatni urib turardi, aks holda eski uy ustida o‘lim sukunati hukm surardi. Va keyin to‘satdan, tunning aynan qoq yarmida, qulog‘imga aniq, jarangdor va adashtirib bo‘lmaydigan bir ovoz keldi. Bu ayolning yig‘isi edi — bostirib bo‘lmaydigan qayg‘udan ezilayotgan kishining bo‘g‘iq, bo‘g‘ilayotgan nafasi. Men karavotda o‘tirib, diqqat bilan quloq soldim. Ovoz uzoqdan kelgan bo‘lishi mumkin emas edi va albatta uy ichida edi. Yarim soat davomida har bir asabim taranglashgan holda kutdim, lekin chalinayotgan soat va devordagi pechak shitirlashidan boshqa hech qanday ovoz kelmadi.$kitap$, 1688) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 6, $kitap$7. Merripit-Xausdagi Stepltonlar$kitap$, $kitap$Ertasi tongning yangi go‘zalligi Baskervil-Xolldagi birinchi tajribamiz ikkalamizda qoldirgan g‘amgin va kulrang taassurotni xotiramizdan biroz o‘chirdi. Ser Genri bilan nonushta qilib o‘tirganimizda, quyosh nuri baland, romli derazalardan ichkariga quyilib, ularni qoplagan gerblardan xira rang dog‘larini sochardi. Qorong‘i taxtakashlik oltin nurlar ostida bronzadek yaltirardi va bu haqiqatan ham kecha kechqurun ruhimizga shunchalik g‘amginlik solgan xona ekaniga ishonish qiyin edi.

— O‘ylaymanki, uyni emas, o‘zimizni ayblashimiz kerak! — dedi baronet. — Yo‘ldan charchagan, aravada sovqotgan edik, shuning uchun joyga xira nazar bilan qaradik. Endi tetik va sog‘miz, shuning uchun hammasi yana quvnoq.

— Lekin bu butunlay tasavvur masalasi emas edi, — javob berdim men. — Masalan, kechasi kimningdir, menimcha ayolning, yig‘layotganini eshitdingizmi?

— Bu qiziq, chunki yarim uyqu holatida shunga o‘xshash narsani eshitgandek bo‘ldim. Ancha kutdim, lekin boshqa eshitilmadi, shuning uchun hammasi tush edi degan xulosaga keldim.

— Men aniq eshitdim va bu rostdan ham ayolning yig‘isi ekaniga aminman.

— Buni darhol so‘rashimiz kerak.

U qo‘ng‘iroq chalib, Berrimordan bizning boshimizdan o‘tgan narsani tushuntira oladimi, deb so‘radi. Menga shunday tuyuldiki, boshqaruvchining rangpar yuzi xo‘jayinining savolini tinglar ekan, yana bir tus oqarib ketdi.

— Uyda faqat ikki ayol bor, ser Genri, — javob berdi u. — Biri idish yuvuvchi qiz, u boshqa qanotda yotadi. Ikkinchisi mening xotinim, ovoz undan kelmaganiga kafolat bera olaman.

Va shunga qaramay, u buni aytar ekan, yolg‘on gapirdi, chunki tasodifan nonushtadan keyin uzun yo‘lakda quyosh to‘ppa-to‘g‘ri yuziga tushib turgan missis Berrimorni uchratdim. U yirik, his-tuyg‘usini bildirmaydigan, qo‘pol yuzli, og‘zida qattiq ifoda qotib qolgan ayol edi. Lekin uni fosh qiluvchi ko‘zlari qizargan va shishgan qovoqlari orasidan menga qarab turardi. Demak, kechasi yig‘lagan u edi, agar yig‘lagan bo‘lsa, eri buni bilishi kerak edi. Shunga qaramay, u bunday emasligini aytib, fosh bo‘lish xavfini ochiqdan-ochiq bo‘yniga olgan edi. Nega bunday qildi? Ayol nega bunchalik achchiq yig‘ladi? Bu rangpar yuzli, kelishgan, qora soqolli odam atrofida allaqachon sir va g‘amginlik muhiti to‘planayotgan edi. Ser Charlzning jasadini birinchi bo‘lib topgan u edi va keksa odamning o‘limiga olib kelgan barcha holatlar haqida bizda faqat uning so‘zi bor edi. Rijent-stritda aravada ko‘rgan odamimiz haqiqatan ham Berrimor bo‘lishi mumkinmidi? Soqol bir xil bo‘lishi mumkin edi. Aravakash biroz pastroq bo‘yli odamni ta’riflagan edi, lekin bunday taassurot osongina noto‘g‘ri bo‘lishi mumkin edi. Bu masalani qanday qilib uzil-kesil hal qila olardim? Aniqki, birinchi qilinadigan ish Grimpen pochta boshlig‘ini ko‘rib, sinov telegrammasi haqiqatan Berrimorning o‘z qo‘liga topshirilganmi, bilish edi. Javob qanday bo‘lmasin, hech bo‘lmasa Sherlok Xolmsga xabar qiladigan biror narsam bo‘lardi.

Ser Genrining nonushtadan keyin ko‘rib chiqishi kerak bo‘lgan ko‘plab hujjatlari bor edi, shuning uchun sayrim uchun vaqt qulay edi. Bu botqoqlik chekkasi bo‘ylab to‘rt millik yoqimli sayr bo‘lib, nihoyat meni kichik kulrang qishloqqa olib keldi, u yerda ikkita kattaroq bino — mehmonxona va doktor Mortimerning uyi ekani ma’lum bo‘ldi — qolganlaridan baland turardi. Ayni paytda qishloq baqqoli ham bo‘lgan pochta boshlig‘i telegrammani aniq eslardi.

— Albatta, ser, — dedi u, — telegrammani ko‘rsatilganidek aynan mister Berrimorga yetkazdirdim.

— Kim yetkazdi?

— Mana bu o‘g‘lim. Jeyms, o‘tgan hafta o‘sha telegrammani qasrda mister Berrimorga sen yetkazding, shundaymi?

— Ha, ota, men yetkazdim.

— O‘zining qo‘liga beringmi? — so‘radim men.

— Xo‘sh, u o‘sha paytda chordoqda edi, shuning uchun o‘z qo‘liga bera olmadim, lekin missis Berrimorning qo‘liga berdim, u darhol yetkazishga va’da qildi.

— Mister Berrimorni ko‘rdingmi?

— Yo‘q, ser; aytdim-ku, u chordoqda edi.

— Agar uni ko‘rmagan bo‘lsang, chordoqda ekanini qayerdan bilasan?

— Axir, o‘z xotini erining qayerdaligini bilishi kerak-ku, — dedi pochta boshlig‘i jahl bilan. — Telegrammani olmadimi? Agar biror xato bo‘lsa, shikoyat qilish mister Berrimorning o‘ziga bog‘liq.

Surishtiruvni davom ettirish umidsiz tuyulardi, lekin Xolmsning hiylasiga qaramay, Berrimor butun bu vaqt davomida Londonda bo‘lmaganiga hech qanday dalilimiz yo‘qligi aniq edi. Faraz qilaylik, shunday — faraz qilaylik, ser Charlzni tirik ko‘rgan oxirgi odam va yangi merosxo‘r Angliyaga qaytganda uni birinchi bo‘lib kuzatgan odam bir kishi edi. Unda nima? U boshqalarning qo‘g‘irchog‘imidi yoki o‘zining biror yovuz rejasi bormidi? Baskervillar oilasini ta’qib qilishdan uning qanday manfaati bo‘lishi mumkin? «Times»ning bosh maqolasidan kesib olingan o‘sha g‘alati ogohlantirish haqida o‘yladim. Bu uning ishimidi yoki, ehtimol, uning rejalarini barbod qilishga ahd qilgan kimningdir ishimidi? Aqlga sig‘adigan yagona sabab ser Genri aytgan sabab edi: agar oilani qo‘rqitib haydab yuborish mumkin bo‘lsa, Berrimorlar uchun qulay va doimiy uy ta’minlangan bo‘lardi. Lekin bunday izoh yosh baronet atrofida ko‘rinmas to‘r to‘qiyotgandek tuyulgan o‘sha chuqur va nozik rejalashtirishni tushuntirish uchun mutlaqo yetarli emas edi. Xolmsning o‘zi butun shov-shuvli tergovlarining uzun silsilasida bundan murakkabroq ish unga kelmaganini aytgan edi. Kulrang, kimsasiz yo‘l bo‘ylab qaytib ketar ekanman, do‘stim tezroq mashg‘ulotlaridan qutulib, bu yerga kelishi va bu og‘ir mas’uliyat yukini yelkamdan olishi uchun duo qildim.

To‘satdan fikrlarim ortimdan kelayotgan yugurayotgan oyoq tovushlari va meni ismim bilan chaqirgan ovoz bilan bo‘lindi. Doktor Mortimerni ko‘rishni kutib o‘girildim, lekin ajablanarlisi shundaki, meni quvib kelayotgan notanish odam edi. U past bo‘yli, ozg‘in, soqoli toza qirilgan, ozoda yuzli, zig‘ir rang sochli va ingichka jag‘li, o‘ttiz bilan qirq orasidagi odam bo‘lib, kulrang kostyum kiygan va somon shlyapa taqqan edi. Yelkasida o‘simlik namunalari uchun tunuka quti osilgan, bir qo‘lida yashil kapalak to‘ri ko‘tarib olgan edi.

— Ishonchim komilki, jur’atimni kechirasiz, doktor Uotson, — dedi u men turgan joyga hansirab yetib kelib. — Bu yerda, botqoqlikda biz sodda odamlarmiz va rasmiy tanishtirishni kutib o‘tirmaymiz. Ismimni umumiy do‘stimiz Mortimerdan eshitgandirsiz. Men Merripit-Xausdan Steplton.

— To‘ringiz va qutingiz menga buni aytib turibdi, — dedim men, — chunki mister Steplton tabiatshunos ekanini bilardim. Lekin meni qanday tanidingiz?

— Mortimernikiga kirgan edim, u o‘tib ketayotganingizda kabinet derazasidan sizni menga ko‘rsatdi. Yo‘limiz bir tomonga bo‘lgani uchun sizga yetib olib, o‘zimni tanishtiray deb o‘yladim. Umid qilamanki, ser Genri yo‘ldan charchab qolmagandir?

— U juda yaxshi, rahmat.

— Ser Charlzning achinarli o‘limidan keyin yangi baronet bu yerda yashashdan bosh tortishi mumkin, deb hammamiz biroz qo‘rqib turgan edik. Boy odamdan kelib, o‘zini shunday joyga ko‘mishini so‘rash ko‘p narsa so‘rash demak, lekin bu mintaqa uchun juda katta ahamiyatga ega ekanini aytishim shart emas. Ser Genrida bu masalada hech qanday xurofiy qo‘rquvlar yo‘qdir, shekilli?

— Bunday bo‘lishi ehtimoldan yiroq.

— Albatta, oilaga musallat bo‘lgan dev it rivoyatini bilasiz?

— Eshitganman.

— Bu yerdagi dehqonlarning naqadar ishonuvchanligi g‘ayrioddiy! Ularning ko‘pchiligi botqoqlikda shunday maxluqni ko‘rganiga qasam ichishga tayyor.

U jilmayib gapirdi, lekin uning ko‘zlarida masalaga jiddiyroq qarashini o‘qigandek bo‘ldim.

— Hikoya ser Charlzning tasavvurini qattiq egallab olgan edi va uning fojiali o‘limiga shu sabab bo‘lganiga hech shubham yo‘q.

— Lekin qanday qilib?

— Uning asablari shunchalik taranglashgan ediki, har qanday itning paydo bo‘lishi uning xasta yuragiga halokatli ta’sir qilishi mumkin edi. Menimcha, u o‘sha oxirgi kechasi tis xiyobonida haqiqatan ham shunga o‘xshash narsani ko‘rgan. Biror falokat yuz berishidan qo‘rqardim, chunki keksa odamni juda yaxshi ko‘rardim va uning yuragi zaif ekanini bilardim.

— Buni qayerdan bilardingiz?

— Do‘stim Mortimer aytgan edi.

— Demak, sizningcha, qandaydir it ser Charlzni quvgan va u natijada qo‘rquvdan o‘lgan?

— Bundan yaxshiroq izohingiz bormi?

— Hali biror xulosaga kelmadim.

— Mister Sherlok Xolms-chi?

Bu so‘zlar bir lahza nafasimni to‘xtatdi, lekin hamrohimning osoyishta yuzi va qat‘iy ko‘zlariga bir nazar tashlash uning meni hayratga solish niyati yo‘qligini ko‘rsatdi.

— Sizni tanimaganga olishimizning foydasi yo‘q, doktor Uotson, — dedi u. — Detektivingiz haqidagi hikoyalar bizgacha yetib kelgan va siz uni ulug‘lab, o‘zingiz tanilmasligingiz mumkin emas. Mortimer menga ismingizni aytganida, kim ekaningizni inkor eta olmadi. Agar siz bu yerda bo‘lsangiz, demak, mister Sherlok Xolms ham bu masala bilan qiziqmoqda va men tabiiyki, u qanday fikrga kelishi mumkinligini bilishga qiziqaman.

— Qo‘rqamanki, bu savolga javob bera olmayman.

— U o‘zi bizni ziyorat qilish sharafini beradimi, so‘rasam bo‘ladimi?

— U hozir shahardan chiqa olmaydi. Uning diqqatini tortadigan boshqa ishlari bor.

— Qanday afsus! U biz uchun bunchalik qorong‘i bo‘lgan narsaga biroz yorug‘lik tushirishi mumkin edi. Lekin o‘zingizning tadqiqotlaringizga kelsak, agar biror yo‘l bilan sizga xizmat qila olsam, umid qilamanki, menga buyurasiz. Agar shubhalaringiz qanday yoki ishni qanday tekshirmoqchi ekaningiz haqida biror ishora bo‘lganida, ehtimol hozirning o‘zidayoq sizga biroz yordam yoki maslahat bera olardim.

— Sizni ishontirib aytamanki, men bu yerda shunchaki do‘stim ser Genrini ziyorat qilish uchun turibman va hech qanday yordamga muhtoj emasman.

— Ajoyib! — dedi Steplton. — Ehtiyotkor va og‘zi mahkam bo‘lishda mutlaqo haqsiz. Men o‘zimcha asossiz aralashuv deb hisoblagan narsam uchun haqli ravishda tanbeh oldim va sizga va’da beramanki, bu masalani boshqa tilga olmayman.

Biz yo‘ldan tor, o‘tli so‘qmoq ajralib, botqoqlik bo‘ylab egilib ketgan joyga yetib kelgan edik. O‘ng tomonda o‘tgan zamonlarda granit koni qilib qazilgan, xarsanglar sochilgan tik tepalik bor edi. Bizga qaragan tomoni qorong‘i jarlikni hosil qilgan bo‘lib, uning bo‘shliqlarida qirqquloq va maymunjonlar o‘sib yotardi. Uzoqdagi bir tepalik ortidan kulrang tutun tutami suzib chiqardi.

— Bu botqoqlik so‘qmog‘i bo‘ylab bir oz yursak, Merripit-Xausga yetamiz, — dedi u. — Ehtimol, bir soat ajratarsiz, shunda sizni singlim bilan tanishtirish baxtiga muyassar bo‘lardim.

Birinchi fikrim ser Genrining yonida bo‘lishim kerakligi bo‘ldi. Lekin keyin uning yozuv stolini qoplagan qog‘oz va hisob-varaqlar uyumini esladim. Ular bilan unga yordam bera olmasligim aniq edi. Xolms esa botqoqlikdagi qo‘shnilarni o‘rganishim kerakligini aniq aytgan edi. Stepltonning taklifini qabul qildim va birga so‘qmoqqa burildik.

— Ajoyib joy bu botqoqlik, — dedi u tepalari tishli granitdan fantastik to‘lqinlar bo‘lib ko‘piklanib chiqqan uzun yashil to‘lqinlar kabi to‘lqinsimon qirlar ustidan atrofga qarab. — Botqoqlikdan hech qachon zerikmaysiz. Uning ichida qanday ajoyib sirlar borligini tasavvur ham qila olmaysiz. U shunchalik keng, shunchalik taqir va shunchalik sirli.

— Demak, uni yaxshi bilasiz?

— Bu yerda bor-yo‘g‘i ikki yildan beriman. Mahalliy aholi meni yangi kelgan deyishadi. Biz ser Charlz o‘rnashganidan ko‘p o‘tmay keldik. Lekin didim meni atrofdagi har bir joyni o‘rganishga undadi va menimcha, uni mendan yaxshiroq biladigan odamlar kam.

— Uni bilish qiyinmi?

— Juda qiyin. Masalan, mana bu shimoldagi, ichidan g‘alati tepaliklar chiqib turgan katta tekislikni ko‘ryapsiz. Unda biror g‘ayrioddiy narsani payqayapsizmi?

— Ot choptirish uchun ajoyib joy bo‘lardi.

— Tabiiyki, shunday deb o‘ylaysiz va bu fikr shu paytgacha bir necha kishining hayotiga zomin bo‘lgan. Uning ustiga qalin sochilgan o‘sha yorqin yashil dog‘larni payqayapsizmi?

— Ha, ular qolgan joydan serhosilroq ko‘rinadi.

Steplton kuldi.

— Bu katta Grimpen botqog‘i, — dedi u. — U yerda bitta noto‘g‘ri qadam odam uchun ham, hayvon uchun ham o‘lim demakdir. Kechagina botqoqlik otchalaridan birining unga kirib ketganini ko‘rdim. U boshqa chiqmadi. Uning boshini ancha vaqt botqoq chuqurligidan cho‘zilib turganini ko‘rdim, lekin oxiri u uni tortib ketdi. Hatto quruq mavsumlarda ham uni kesib o‘tish xavfli, bu kuzgi yomg‘irlardan keyin esa dahshatli joy. Shunga qaramay, men uning ayni qalbigacha yo‘l topib, tirik qaytib chiqa olaman. Voy, mana yana bitta bechora otcha!

Yashil qamishlar orasida nimadir jigarrang dumalab, tipirchilardi. Keyin uzun, azob bilan tolg‘anayotgan bo‘yin yuqoriga otildi va botqoqlik ustidan dahshatli faryod yangradi. U meni dahshatdan muzlatib yubordi, lekin hamrohimning asablari menikidan mustahkamroq ko‘rinardi.

— Ketdi! — dedi u. — Botqoq uni oldi. Ikki kunda ikkitasi, ehtimol, ko‘proq ham, chunki ular quruq havoda u yerga borishga odatlanib qoladilar va botqoq ularni changaliga olguncha farqni bilmaydilar. Yomon joy bu katta Grimpen botqog‘i.

— Va siz unga kira olaman deysizmi?

— Ha, juda chaqqon odam o‘ta oladigan bir-ikkita so‘qmoq bor. Ularni men topdim.

— Lekin nega bunchalik dahshatli joyga kirmoqchi bo‘lasiz?

— Xo‘sh, nariroqdagi tepaliklarni ko‘ryapsizmi? Ular aslida yillar davomida ularni o‘rab olgan o‘tib bo‘lmas botqoq bilan har tomondan kesilgan orollardir. Agar ularga yetib borish uchun aqlingiz yetsa, noyob o‘simliklar va kapalaklar o‘sha yerda.

— Bir kun men ham omadimni sinab ko‘raman.

U menga hayron yuz bilan qaradi.

— Xudo haqqi, bu fikrni xayolingizdan chiqaring, — dedi u. — Qoningiz mening bo‘ynimda qoladi. Sizni ishontirib aytamanki, tirik qaytib kelish imkoniyatingiz zarracha ham bo‘lmasdi. Men buni faqat ba’zi murakkab belgilarni eslab qolganim tufayli qila olaman.

— Hoy! — deb xitob qildim men. — Bu nima?

Ta’riflab bo‘lmas darajada g‘amgin, uzun, past ingrash botqoqlik ustidan yoyilib ketdi. U butun havoni to‘ldirdi, lekin qayerdan kelganini aytish mumkin emas edi. Bo‘g‘iq g‘o‘ng‘illashdan chuqur bo‘kirishga aylandi, keyin yana g‘amgin, titroq g‘o‘ng‘illashga qaytdi. Steplton yuzida g‘alati ifoda bilan menga qaradi.

— G‘alati joy bu botqoqlik! — dedi u.

— Lekin bu nima?

— Dehqonlar buni o‘ljasini chaqirayotgan Baskervillar iti deyishadi. Ilgari bir-ikki marta eshitganman, lekin hech qachon bunchalik baland emas.

Yuragimda sovuq qo‘rquv bilan qamish to‘plamlarining yashil dog‘lari bilan xoldor bo‘lgan ulkan, to‘lqinsimon tekislikka qaradim. Ortimizdagi qoya cho‘qqisidan baland qag‘illagan bir juft qarg‘adan boshqa bu ulkan kenglikda hech narsa qimirlamasdi.

— Siz o‘qimishli odamsiz. Bunday bema’nilikka ishonmaysiz-ku? — dedim men. — Sizningcha, bunchalik g‘alati ovozning sababi nima?

— Botqoqlar ba’zan g‘alati ovozlar chiqaradi. Bu loyning cho‘kishi yoki suvning ko‘tarilishi, yoki shunga o‘xshash narsa.

— Yo‘q, yo‘q, bu tirik ovoz edi.

— Xo‘sh, balki shundaydir. Hech qachon qo‘ng‘ir qarqaraning bo‘kirishini eshitganmisiz?

— Yo‘q, hech qachon.

— Bu Angliyada hozir juda kam uchraydigan — deyarli yo‘qolib ketgan — qush, lekin botqoqlikda hamma narsa mumkin. Ha, biz eshitgan narsa oxirgi qo‘ng‘ir qarqaraning faryodi ekanini bilsam, ajablanmasdim.

— Bu hayotimda eshitgan eng vahimali, eng g‘alati narsa.

— Ha, bu umuman olganda ancha sirli joy. Ana u yonbag‘irga qarang. Ulardan qanday xulosa chiqarasiz?

Butun tik yonbag‘ir kamida yigirmatacha kulrang dumaloq tosh halqalar bilan qoplangan edi.

— Bular nima? Qo‘y qo‘tonlarimi?

— Yo‘q, bular munosib ajdodlarimizning uylari. Tarixdan oldingi odam botqoqlikda zich yashagan va o‘shandan beri u yerda alohida hech kim yashamagani uchun uning barcha kichik tartiblarini u qoldirgan holda topamiz. Bular uning tomi uchib ketgan kulbalari. Agar ichkariga kirishga qiziqsangiz, hatto uning o‘chog‘i va yotog‘ini ham ko‘rishingiz mumkin.

— Lekin bu butun bir shaharcha-ku. Unda qachon yashashgan?

— Neolit davri odami — sanasi yo‘q.

— U nima bilan shug‘ullangan?

— Molini shu yonbag‘irlarda boqqan, bronza qilich tosh boltani siqib chiqara boshlaganda esa qalay qazishni o‘rgangan. Qarshidagi tepalikdagi katta ariqqa qarang. Bu uning izi. Ha, botqoqlikda juda g‘alati narsalarni topasiz, doktor Uotson. Oh, bir lahzaga uzr! Bu albatta Cyclopides.

Kichkina pashsha yoki kuya yo‘limiz ustidan uchib o‘tgan edi va bir lahzada Steplton favqulodda g‘ayrat va tezlik bilan uning ortidan chopib ketdi. Dahshatimga qarab, maxluq to‘g‘ri katta botqoqqa qarab uchdi, tanishim esa bir lahza ham to‘xtamay, yashil to‘rini havoda silkitib, bir o‘t tupidan boshqasiga sakrab, uning ortidan ketdi. Kulrang kiyimi va qaltis, zig-zag, notekis harakati uni o‘zini ham qandaydir ulkan kuyaga o‘xshatib qo‘ygan edi. Men uning favqulodda chaqqonligiga qoyil qolish va makkor botqoqda oyog‘i toyib ketishidan qo‘rqish aralash tuyg‘u bilan ta’qibini kuzatib turgan edim, qadam tovushlarini eshitdim va o‘girilib, so‘qmoqda yonimda bir ayolni ko‘rdim. U tutun tutami Merripit-Xausning joyini ko‘rsatgan tomondan kelgan edi, lekin botqoqlikning chuqurligi uni juda yaqinlashguncha yashirib turgan edi.

Bu menga aytilgan miss Steplton ekaniga shubha qila olmadim, chunki botqoqlikda har qanday xonimlar kam bo‘lishi kerak, men esa kimningdir uni go‘zal deb ta’riflaganini eshitganimni eslardim. Menga yaqinlashib kelayotgan ayol haqiqatan ham shunday edi, yana juda g‘ayrioddiy turdagi go‘zal. Aka va singil o‘rtasida bundan katta qarama-qarshilik bo‘lishi mumkin emas edi, chunki Steplton och sochli va kulrang ko‘zli, betaraf rangli odam bo‘lsa, singlisi Angliyada men ko‘rgan har qanday qoramag‘izdan ham qoraroq edi — ingichka, nafis va baland bo‘yli. Uning mag‘rur, nozik chizilgan yuzi shunchalik muntazam ediki, agar nozik og‘zi va go‘zal qora, intiluvchan ko‘zlari bo‘lmaganida, his-tuyg‘usiz ko‘rinishi mumkin edi. Mukammal qaddi-qomati va nafis kiyimi bilan u, haqiqatan ham, kimsasiz botqoqlik so‘qmog‘ida g‘alati bir sharpa edi. Men o‘girilganimda uning ko‘zlari akasida edi, keyin qadamini tezlatib menga qarab keldi. Men shlyapamni ko‘tarib, biror tushuntiruvchi gap aytmoqchi edim, lekin uning so‘zlari barcha fikrlarimni yangi yo‘nalishga burdi.

— Qayting! — dedi u. — To‘g‘ri Londonga qayting, darhol.

Men unga faqat ahmoqona hayrat bilan tikila oldim. Uning ko‘zlari menga qarab yonardi, u sabrsizlik bilan oyog‘ini yerga urardi.

— Nega qaytishim kerak? — so‘radim men.

— Tushuntira olmayman.

U past, intiluvchan ovozda, talaffuzida g‘alati bir duduqlik bilan gapirardi.

— Lekin Xudo haqqi, so‘raganimni qiling. Qayting va botqoqlikka boshqa hech qachon qadam bosmang.

— Lekin men endigina keldim.

— Voy, voy! — deb xitob qildi u. — Ogohlantirish o‘zingizning foydangiz uchun ekanini tushunmaysizmi? Londonga qayting! Bugun kechqurun yo‘lga chiqing! Bu joydan nima bo‘lsa ham uzoqlashing! Jim, akam kelyapti! Aytganlarimdan bir og‘iz ham yo‘q. Ana u yerdagi qirqbo‘g‘imlar orasidagi orxideyani menga uzib bera olasizmi? Botqoqlikda orxideyalar juda ko‘p, garchi, albatta, bu joyning go‘zalliklarini ko‘rish uchun biroz kech qolgan bo‘lsangiz ham.

Steplton ta’qibdan voz kechib, harakatidan qattiq nafas olib va qizarib, oldimizga qaytib keldi.

— Salom, Beril! — dedi u, va menga uning salomining ohangi unchalik samimiy emasdek tuyuldi.

— Xo‘sh, Jek, juda terlab ketibsan.

— Ha, Cyclopides quvayotgan edim. U juda kam uchraydi va kuz oxirida kamdan-kam topiladi. Uni qo‘ldan chiqarganim qanday afsus!

U beparvo gapirardi, lekin uning kichik, och ko‘zlari tinmay qizdan menga, mendan qizga qarab turardi.

— Tanishib olibsizlar, ko‘rib turibman.

— Ha. Ser Genriga botqoqlikning haqiqiy go‘zalliklarini ko‘rish uchun biroz kech qolganini aytayotgan edim.

— E, sen buni kim deb o‘ylayapsan?

— Ser Genri Baskervil bo‘lsa kerak deb o‘ylayman.

— Yo‘q, yo‘q, — dedim men. — Shunchaki oddiy fuqaro, lekin uning do‘stiman. Ismim doktor Uotson.

Uning ifodali yuzidan xijolat qizilligi o‘tdi.

— Bir-birimizni noto‘g‘ri tushunib gaplashibmiz, — dedi u.

— Axir gaplashish uchun ko‘p vaqtingiz ham bo‘lmadi-ku, — dedi akasi o‘sha savol nazari bilan.

— Men doktor Uotson bilan u shunchaki mehmon emas, bu yerlik odamdek gaplashdim, — dedi u. — Orxideyalar uchun erta yoki kech ekanligi unga unchalik ahamiyatli bo‘lmasa kerak. Lekin kelib Merripit-Xausni ko‘rasiz, shunday emasmi?

Qisqa yurish bizni unga olib keldi: bu bir paytlar, eski farovon kunlarda qandaydir chorvadorning fermasi bo‘lgan, lekin endi ta’mirlanib, zamonaviy turar joyga aylantirilgan kimsasiz botqoqlik uyi edi. Uni bog‘ o‘rab turardi, lekin daraxtlar, botqoqlikda odatdagidek, pakana va sovuq urgan edi, butun joyning taassuroti esa g‘arib va g‘amgin edi. Bizni uyga mos ko‘rinadigan g‘alati, burishgan, kamzuli zang rangiga kirgan keksa xizmatkor ichkariga kiritdi. Lekin ichkarida, men xonimning didini tanigandek bo‘lgan nafislik bilan jihozlangan katta xonalar bor edi. Ularning derazalaridan eng uzoq ufqqacha uzluksiz cho‘zilib yotgan, granit dog‘li cheksiz botqoqlikka qarar ekanman, bu yuqori ma’lumotli erkak va bu go‘zal ayolni bunday joyda yashashga nima olib kelganiga hayron bo‘lmay iloj topa olmadim.

— Tanlash uchun g‘alati joy, shunday emasmi? — dedi u go‘yo fikrimga javob bergandek. — Shunga qaramay, o‘zimizni ancha baxtli qila olamiz, shunday emasmi, Beril?

— Juda baxtli, — dedi u, lekin so‘zlarida ishonch ohangi yo‘q edi.

— Mening maktabim bor edi, — dedi Steplton. — Shimolda. Mening tabiatimdagi odam uchun bu ish mexanik va zerikarli edi, lekin yoshlar bilan yashash, o‘sha yosh ongni shakllantirishga yordam berish va ularga o‘z xarakteri va g‘oyalarini singdirish imtiyozi men uchun juda qadrli edi. Lekin taqdir bizga qarshi chiqdi. Maktabda jiddiy epidemiya tarqaldi va bolalardan uchtasi vafot etdi. Maktab bu zarbadan boshqa o‘ziga kelmadi va sarmoyamning katta qismi qaytarib bo‘lmas tarzda yutib yuborildi. Shunga qaramay, agar bolalarning yoqimli hamrohligini yo‘qotmaganimda, o‘z baxtsizligimdan quvonishim mumkin edi, chunki botanika va zoologiyaga kuchli qiziqishim bilan bu yerda cheksiz ish maydonini topyapman, singlim esa tabiatga men kabi berilgan. Bularning hammasini, doktor Uotson, derazamizdan botqoqlikka qarab turgandagi yuz ifodangiz boshingizga keltirdi.

— Bu yer biroz zerikarli bo‘lishi mumkin degan fikr rostdan ham xayolimdan o‘tdi — siz uchun emas, balki singlingiz uchun.

— Yo‘q, yo‘q, men hech qachon zerikmayman, — dedi u tezda.

— Kitoblarimiz bor, tadqiqotlarimiz bor, qiziqarli qo‘shnilarimiz bor. Doktor Mortimer o‘z sohasida g‘oyat bilimdon odam. Bechora ser Charlz ham ajoyib hamroh edi. Biz uni yaxshi bilardik va uning yo‘qligini aytib bo‘lmas darajada his qilyapmiz. Sizningcha, bugun tushdan keyin kelib ser Genri bilan tanishsam, bezovta qilgan bo‘lamanmi?

— Ishonchim komilki, u juda xursand bo‘ladi.

— Unda, ehtimol, unga shunday niyatim borligini aytib qo‘yarsiz. U yangi muhitga ko‘nikkuncha, biz kamtarona imkoniyatimiz bilan unga ishlarni yengillashtirish uchun biror narsa qila olamiz. Yuqoriga chiqib, tangachaqanotlilar kolleksiyamni ko‘rib chiqasizmi, doktor Uotson? Menimcha, bu Angliyaning janubi-g‘arbidagi eng to‘liq kolleksiya. Siz ularni ko‘rib chiqquningizcha tushlik ham deyarli tayyor bo‘ladi.

Lekin men o‘z vazifam boshiga qaytishga oshiqardim. Botqoqlikning g‘amginligi, bechora otchaning o‘limi, Baskervillarning dahshatli rivoyati bilan bog‘langan o‘sha g‘alati ovoz — bularning hammasi fikrlarimni qayg‘u bilan bo‘yagan edi. Keyin bu ozmi-ko‘pmi noaniq taassurotlar ustiga miss Stepltonning aniq va ravshan ogohlantirishi qo‘shilgan edi, u shunday kuchli jiddiyat bilan aytilgan ediki, uning ortida qandaydir jiddiy va chuqur sabab yotganiga shubha qila olmasdim. Tushlikka qolish uchun barcha qistovlarga qarshi turdim va darhol kelgan o‘tli so‘qmoqdan qaytish yo‘liga tushdim.

Lekin, aftidan, yo‘lni biladiganlar uchun qandaydir yorliq bor ekan, chunki men katta yo‘lga yetib bormasimdan, miss Stepltonni so‘qmoq chetidagi qoya ustida o‘tirganini ko‘rib hayratda qoldim. Uning yuzi harakatdan chiroyli qizargan edi va qo‘lini biqiniga bosib turardi.

— Sizning yo‘lingizni to‘sish uchun butun yo‘lni yugurib keldim, doktor Uotson, — dedi u. — Hatto shlyapamni kiyishga ham vaqtim bo‘lmadi. To‘xtamasligim kerak, aks holda akam meni yo‘qotib qo‘yishi mumkin. Sizni ser Genri deb o‘ylab qilgan ahmoqona xatoim uchun qanchalik afsusdaligimni aytmoqchi edim. Iltimos, aytgan so‘zlarimni unuting, ular sizga mutlaqo taalluqli emas.

— Lekin ularni unuta olmayman, miss Steplton, — dedim men. — Men ser Genrining do‘stiman va uning farovonligi meni juda yaqindan qiziqtiradi. Ser Genrining Londonga qaytishini nega bunchalik istaganingizni menga ayting.

— Ayolning injiqligi, doktor Uotson. Meni yaxshiroq bilganingizda, aytgan yoki qilgan ishlarimga doim sabab keltira olmasligimni tushunasiz.

— Yo‘q, yo‘q. Ovozingizdagi titroqni eslayman. Ko‘zlaringizdagi nigohni eslayman. Iltimos, iltimos, men bilan ochiq bo‘ling, miss Steplton, chunki bu yerga kelganimdan beri atrofimda soyalar borligini his qilyapman. Hayot o‘sha katta Grimpen botqog‘iga o‘xshab qoldi, har yerda odam botib ketishi mumkin bo‘lgan kichik yashil dog‘lar va yo‘lni ko‘rsatadigan hech qanday yo‘lboshchi yo‘q. Unda nimani nazarda tutganingizni menga ayting, men esa ogohlantirishingizni ser Genriga yetkazishga va’da beraman.

Bir lahza uning yuzidan ikkilanish ifodasi o‘tdi, lekin menga javob berganida uning ko‘zlari yana qattiqlashgan edi.

— Siz buni haddan tashqari bo‘rttiryapsiz, doktor Uotson, — dedi u. — Akam ham, men ham ser Charlzning o‘limidan juda larzaga tushdik. Biz uni juda yaqindan tanirdik, chunki uning sevimli sayri botqoqlik orqali bizning uyimizgacha edi. U oila ustida osilib turgan la’natdan chuqur ta’sirlangan edi va bu fojia yuz berganida, tabiiyki, u bildirgan qo‘rquvlarning qandaydir asosi bo‘lishi kerak deb his qildim. Shuning uchun oilaning yana bir a’zosi bu yerda yashash uchun kelganida xavotirga tushdim va uni duch keladigan xavf haqida ogohlantirish kerak deb his qildim. Aytmoqchi bo‘lganim faqat shu edi.

— Lekin xavf nima?

— It haqidagi hikoyani bilasizmi?

— Bunday bema’nilikka ishonmayman.

— Lekin men ishonaman. Agar ser Genriga biror ta’siringiz bo‘lsa, uni oilasi uchun doim halokatli bo‘lgan joydan olib keting. Dunyo keng. Nega u xavfli joyda yashashni istasin?

— Chunki u xavfli joy. Ser Genrining tabiati shunday. Qo‘rqamanki, agar menga bundan aniqroq ma’lumot bera olmasangiz, uni ketishga ko‘ndirish imkonsiz bo‘ladi.

— Aniq hech narsa ayta olmayman, chunki aniq hech narsa bilmayman.

— Sizdan yana bitta savol so‘rayman, miss Steplton. Agar men bilan birinchi gaplashganingizda bundan ortiq narsani nazarda tutmagan bo‘lsangiz, nega aytganlaringizni akangiz eshitishini istamadingiz? Unda u ham, boshqa hech kim ham e’tiroz bildiradigan hech narsa yo‘q-ku.

— Akam qasrda kimdir yashashini juda istaydi, chunki bu botqoqlikdagi kambag‘al odamlarning manfaati uchun deb o‘ylaydi. Agar ser Genrining ketishiga sabab bo‘ladigan biror narsa aytganimni bilsa, juda g‘azablanardi. Lekin men endi burchimni bajardim va boshqa hech narsa demayman. Qaytishim kerak, aks holda u meni yo‘qotadi va sizni ko‘rganimdan shubhalanadi. Xayr!

U o‘girildi va bir necha daqiqada tarqoq xarsanglar orasida g‘oyib bo‘ldi, men esa ruhim noaniq qo‘rquvlarga to‘lgan holda Baskervil-Xoll tomon yo‘limni davom ettirdim.$kitap$, 2365) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 7, $kitap$8. Doktor Uotsonning birinchi hisoboti$kitap$, $kitap$Shu paytdan boshlab voqealar rivojini oldimda stol ustida yotgan, janob Sherlok Xolmsga yozgan o‘z xatlarimni ko‘chirib berish orqali kuzatib boraman. Bitta sahifa yo‘q, lekin qolgan qismi aynan yozilgandek va o‘sha paytdagi his-tuyg‘ularim va shubhalarimni, bu fojiali voqealar haqida qanchalik aniq bo‘lmasin, xotiram qila oladiganidan ko‘ra aniqroq ko‘rsatadi.

Baskervil-Xoll, 13-oktyabr.

AZIZ XOLMS,

Oldingi xatlarim va telegrammalarim sizni dunyoning bu Xudo unutgan burchagida sodir bo‘layotgan hamma narsadan ancha xabardor qilib turdi. Odam bu yerda qancha uzoq qolsa, botqoqlikning ruhi, uning cheksizligi va dahshatli jozibasi uning qalbiga shunchalik chuqur singib boradi. Bir marta uning bag‘riga chiqsangiz, zamonaviy Angliyaning barcha izlarini ortda qoldirasiz, lekin boshqa tomondan, hamma joyda tarixdan oldingi odamlarning uylari va mehnatini his qilasiz. Yurganingizda har tomoningizda bu unutilgan xalqning uylari, qabrlari va ularning ibodatxonalarini belgilagan deb taxmin qilinadigan ulkan monolitlar bor. Yaralangan yonbag‘irlarga qarshi ularning kulrang tosh kulbalariga qarar ekansiz, o‘z davringizni ortda qoldirasiz va agar teriga o‘ralgan, junli bir odamning past eshikdan emaklab chiqib, chaqmoqtosh uchli o‘qni kamon ipiga o‘rnatayotganini ko‘rsangiz, uning u yerda bo‘lishi siznikidan ko‘ra tabiiyroq ekanini his qilardingiz. G‘alati tomoni shundaki, ular doim eng hosilsiz bo‘lgan tuproqda bunchalik zich yashagan. Men qadimshunos emasman, lekin ular hech kim egallamaydigan narsani qabul qilishga majbur bo‘lgan qandaydir jangovar bo‘lmagan, ta’qib qilingan xalq bo‘lgan deb tasavvur qila olaman.

Lekin bularning hammasi siz meni yuborgan vazifaga begona va, ehtimol, sizning qat’iy amaliy aqlingizga juda zerikarli tuyuladi. Quyosh yer atrofida aylanadimi yoki yer quyosh atrofidami, bunga mutlaqo befarqligingizni hali ham eslayman. Shuning uchun ser Genri Baskervilga oid faktlarga qaytay.

Agar so‘nggi bir necha kun ichida hech qanday hisobot olmagan bo‘lsangiz, bu bugungacha aytishga arziydigan muhim narsa bo‘lmagani uchundir. Keyin juda ajablanarli holat yuz berdi, uni o‘z vaqtida aytib beraman. Lekin avvalo, sizni vaziyatdagi boshqa ba’zi omillardan xabardor qilishim kerak.

Ulardan biri, u haqda kam gapirgan edim, botqoqlikdagi qochoq mahbus. Endi uning butunlay uzoqqa ketganiga ishonish uchun kuchli asos bor, bu esa bu mintaqadagi yolg‘iz uy egalari uchun katta yengillik. Qochganiga ikki hafta bo‘ldi, bu vaqt ichida u ko‘rinmadi va undan hech qanday xabar eshitilmadi. U butun shu vaqt davomida botqoqlikda chidab tura olgani albatta aqlga sig‘maydi. Albatta, yashirinish masalasida hech qanday qiyinchilik yo‘q. Bu tosh kulbalarning har biri unga yashirinish joyi bo‘la oladi. Lekin botqoqlik qo‘ylaridan birini tutib so‘ymasa, yeyishga hech narsa yo‘q. Shuning uchun biz u ketgan deb o‘ylaymiz va natijada chekka fermerlar yaxshiroq uxlaydilar.

Bu xonadonda biz to‘rtta sog‘lom erkakmiz, shuning uchun o‘zimizni yaxshi himoya qila olamiz, lekin tan olaman, Stepltonlar haqida o‘ylaganimda bezovta lahzalarni boshdan kechirdim. Ular har qanday yordamdan millarcha uzoqda yashaydilar. Bitta xizmatkor qiz, keksa xizmatkor, singil va aka bor, akasi esa unchalik kuchli odam emas. Agar bu Notting-Xill jinoyatchisi kabi umidsiz odam bir marta ichkariga kira olsa, ular uning qo‘lida ojiz qolardilar. Ser Genri ham, men ham ularning ahvolidan xavotirda edik va otboqar Perkinsni borib o‘sha yerda yotishini taklif qildik, lekin Steplton bu haqda eshitishni ham istamadi.

Gap shundaki, do‘stimiz baronet go‘zal qo‘shnimizga ancha qiziqish bildira boshladi. Bunga ajablanmaslik kerak, chunki bu kimsasiz joyda uning kabi faol odam uchun vaqt og‘ir o‘tadi, qiz esa juda maftunkor va go‘zal ayol. Unda o‘zining sovuqqon va hissiz akasiga g‘alati qarama-qarshilik hosil qiladigan qandaydir tropik va ekzotik narsa bor. Shunga qaramay, u ham yashirin olovlar taassurotini beradi. Uning singlisi ustidan albatta juda aniq ta’siri bor, chunki men qizning gapirar ekan, aytganlariga ma’qullash izlagandek, unga doim qarab turganini ko‘rganman. Umid qilamanki, u unga yaxshi muomala qiladi. Uning ko‘zlarida quruq yaltiroq va ingichka lablarida qat’iy siqiqlik bor, bu qat’iy va, ehtimol, qattiq tabiatga xos. Uni qiziqarli o‘rganish obyekti deb topgan bo‘lardingiz.

U o‘sha birinchi kuni Baskervilni ko‘rgani keldi va ertasi kuni ertalab ikkalamizni yovuz Xyugo rivoyati kelib chiqqan deb taxmin qilinadigan joyni ko‘rsatish uchun olib bordi. Bu botqoqlik bo‘ylab bir necha millik sayr bo‘lib, hikoyaga turtki bergan bo‘lishi mumkin bo‘lgan darajada g‘amgin joyga borardi. Biz qoyali cho‘qqilar orasidagi qisqa vodiyni topdik, u oq paxtao‘t bilan xoldor bo‘lgan ochiq, o‘tli maydonga olib chiqardi. Uning o‘rtasida yuqori uchi yeyilib, o‘tkirlashgan, qandaydir yirtqich hayvonning chirib borayotgan ulkan tishlariga o‘xshab ketadigan ikkita katta tosh ko‘tarilib turardi. U har jihatdan eski fojia sahnasiga mos kelardi. Ser Genri juda qiziqdi va Stepltondan bir necha bor g‘ayritabiiy kuchning odamlar ishlariga aralashish imkoniyatiga haqiqatan ishonadimi, deb so‘radi. U yengil ohangda gapirardi, lekin juda jiddiy ekani aniq edi. Steplton javoblarida ehtiyotkor edi, lekin uning aytishi mumkin bo‘lganidan kamroq gapirgani va baronetning his-tuyg‘ularini hisobga olib, butun fikrini bildirmagani oson ko‘rinib turardi. U bizga oilalar qandaydir yovuz ta’sirdan zarar ko‘rgan o‘xshash holatlar haqida gapirib berdi va bu masalada xalq fikriga qo‘shiladi degan taassurot qoldirdi.

Qaytishda tushlik uchun Merripit-Xausga kirdik va aynan o‘sha yerda ser Genri miss Steplton bilan tanishdi. Uni ko‘rgan birinchi lahzadan boshlab u qizga qattiq maftun bo‘lganga o‘xshardi va agar bu tuyg‘u o‘zaro bo‘lmasa, men juda adashgan bo‘laman. Uyga qaytishda u qayta-qayta uni tilga oldi va o‘shandan beri aka-singilni ko‘rmagan kunimiz deyarli bo‘lmadi. Ular bugun kechqurun bizda ovqatlanishadi va kelgusi haftada bizning ularnikiga borishimiz haqida gap bor. Bunday turmush Stepltonga juda ma’qul bo‘ladi deb o‘ylash mumkin, lekin men bir necha bor ser Genri singlisiga biroz e’tibor ko‘rsatganida uning yuzida eng kuchli norozilik ifodasini ko‘rib qolganman. U singlisiga, shubhasiz, juda bog‘langan va usiz yolg‘iz hayot kechiradi, lekin agar u uning bunchalik yorqin turmush qurishiga to‘sqinlik qilsa, bu xudbinlikning cho‘qqisi bo‘lib ko‘rinardi. Shunga qaramay, men ularning yaqinligi muhabbatga aylanishini istamasligiga aminman va bir necha marta ularning yolg‘iz qolishlarining oldini olish uchun harakat qilganini kuzatdim. Aytgancha, ser Genrini hech qachon yolg‘iz chiqishga qo‘ymaslik haqidagi ko‘rsatmalaringiz, agar boshqa qiyinchiliklarimizga muhabbat masalasi ham qo‘shilsa, ancha og‘irroq bo‘ladi. Agar buyruqlaringizni so‘zma-so‘z bajarsam, mening obro‘yim tezda pasayadi.

Kuni kecha — aniqrog‘i payshanba kuni — doktor Mortimer biz bilan tushlik qildi. U Long-Daunda bir qo‘rg‘onni qazib, tarixdan oldingi bosh suyagini topgan, bu uni katta quvonchga to‘ldirgan. Undek birgina narsaga berilgan ishqiboz hech qachon bo‘lmagan! Keyin Stepltonlar keldi va yaxshi doktor ser Genrining iltimosiga ko‘ra o‘sha halokatli kechada hamma narsa qanday sodir bo‘lganini aniq ko‘rsatish uchun hammamizni tis xiyoboniga olib bordi. Tis xiyoboni — ikki baland qirqilgan to‘siq devori orasida, ikki tomonida tor maysa tasmasi bilan uzun, g‘amgin yo‘lak. Narigi chetida eski, qulab borayotgan yozgi shiypon bor. Yarmida keksa janob sigara kulini qoldirgan botqoqlik darvozasi. Bu ilgakli oq yog‘och darvoza. Uning ortida keng botqoqlik yotibdi. Sizning bu ish haqidagi nazariyangizni esladim va sodir bo‘lgan hamma narsani ko‘z oldimga keltirishga harakat qildim. Keksa odam u yerda turganida botqoqlik orqali kelayotgan nimanidir ko‘rdi, uni shunchalik dahshatga solgan narsani ko‘rdiki, aqlini yo‘qotdi va sof dahshat va holsizlikdan o‘lguncha yugurdi va yugurdi. Mana u qochgan uzun, g‘amgin tunnel. Nimadan qochgan? Botqoqlikdagi cho‘pon itidanmi? Yoki qop-qora, ovozsiz va dahshatli sharpa itdanmi? Bu ishda inson qo‘li bormidi? Rangpar, sergak Berrimor aytishni istaganidan ko‘proq narsa bilarmidi? Hammasi xira va noaniq edi, lekin uning ortida doim jinoyatning qorong‘i soyasi bor.

Oxirgi marta yozganimdan beri yana bir qo‘shni bilan tanishdim. Bu bizdan to‘rt milcha janubda yashovchi Lafter-Xolldan mister Franklend. U keksa, qizil yuzli, oq sochli va jizzaki odam. Uning ehtirosi Britaniya qonunchiligi va u katta boylikni sud jarayonlariga sarflagan. U faqat jang qilish zavqi uchun jang qiladi va masalaning ikkala tomonini ham bir xil tayyorlik bilan himoya qiladi, shuning uchun buni qimmat ko‘ngilochar deb topganiga ajablanmaslik kerak. Ba’zan u o‘tish yo‘lini yopib qo‘yadi va qishloqqa uni ochishga majburlab ko‘rishga da’vat qiladi. Boshqa paytlarda esa o‘z qo‘li bilan birovning darvozasini buzib tashlab, u yerda qadimdan beri so‘qmoq bo‘lganini e’lon qiladi va egasini o‘zini ruxsatsiz kirgani uchun sudga berishga da’vat qiladi. U qadimiy mulk va jamoa huquqlarini yaxshi biladi va bilimini goh Fernvorti qishlog‘i aholisi foydasiga, goh ularga qarshi qo‘llaydi, shuning uchun oxirgi qilmishiga qarab vaqti-vaqti bilan yo qishloq ko‘chasida zafar bilan qo‘llarda ko‘tariladi, yo uning qo‘g‘irchog‘i yoqiladi. Aytishlaricha, hozir uning qo‘lida yettitacha sud ishi bor, ular, ehtimol, boyligining qolgan qismini ham yutib yuborib, nayzasini sindiradi va kelajakda uni zararsiz qilib qo‘yadi. Qonunchilikdan tashqari u mehribon, xushfe’l odamga o‘xshaydi va men uni faqat bizni o‘rab turgan odamlar haqida ta’rif yuborishimni qat’iy talab qilganingiz uchun tilga olyapman. U hozir g‘alati ish bilan band, chunki havaskor astronom bo‘lgani uchun ajoyib teleskopi bor, u bilan o‘z uyining tomida yotib, qochoq mahbusni bir ko‘rib qolish umidida kun bo‘yi botqoqlikni kuzatadi. Agar u kuchini faqat shunga sarflasa, hammasi yaxshi bo‘lardi, lekin Long-Daundagi qo‘rg‘ondan neolit davri bosh suyagini qazib olgani uchun doktor Mortimerni eng yaqin qarindoshlarning roziligisiz qabr ochganlikda ayblab sudga bermoqchi ekani haqida mish-mishlar bor. U hayotimiz bir xil bo‘lib qolishiga yo‘l qo‘ymaydi va juda zarur joyda biroz kulgi baxsh etadi.

Endi sizni qochoq mahbus, Stepltonlar, doktor Mortimer va Lafter-Xolldan Franklend haqida xabardor qilganimdan keyin, eng muhimi bilan yakunlab, Berrimorlar haqida, ayniqsa kechagi ajablanarli voqea haqida ko‘proq aytib beray.

Avvalo, Berrimor haqiqatan ham shu yerda ekaniga ishonch hosil qilish uchun Londondan yuborgan sinov telegrammangiz haqida. Pochta boshlig‘ining ko‘rsatmasi sinov befoyda bo‘lganini va bizda u yoki bu tomonga hech qanday dalil yo‘qligini ko‘rsatishini allaqachon tushuntirgan edim. Ser Genriga ahvol qandayligini aytdim, u esa o‘zining to‘g‘ridan-to‘g‘ri uslubida darhol Berrimorni chaqirib, telegrammani o‘zi olganmi, deb so‘radi. Berrimor olganini aytdi.

— Bola uni o‘zingizning qo‘lingizga berdimi? — so‘radi ser Genri.

Berrimor hayron ko‘rindi va biroz o‘ylab qoldi.

— Yo‘q, — dedi u, — men o‘sha paytda sandiqxonada edim, xotinim uni menga olib chiqdi.

— Unga o‘zingiz javob berdingizmi?

— Yo‘q; xotinimga nima deb javob berishni aytdim, u pastga tushib yozdi.

Kechqurun u o‘z ixtiyori bilan bu mavzuga qaytdi.

— Bugun ertalabki savollaringizning maqsadini to‘liq tushunmadim, ser Genri, — dedi u. — Umid qilamanki, ular ishonchingizni yo‘qotishimga sabab bo‘ladigan biror ish qilganimni anglatmaydi?

Ser Genri unga bunday emasligini ishontirishga va Londondagi kiyimlarning hammasi endi yetib kelgani uchun eski kiyimlarining katta qismini unga berib, ko‘nglini olishga majbur bo‘ldi.

Missis Berrimor meni qiziqtiradi. U og‘ir, salmoqli, juda cheklangan, g‘oyat obro‘li va zohidlikka moyil odam. Undan ko‘ra kamroq his-tuyg‘uli odamni tasavvur ham qila olmaysiz. Shunga qaramay, men sizga bu yerdagi birinchi kechada uning qanday achchiq yig‘laganini eshitganimni aytgan edim va o‘shandan beri bir necha marta uning yuzida ko‘z yosh izlarini payqadim. Qandaydir chuqur qayg‘u uning yuragini doim kemiradi. Ba’zan uni ta’qib qilayotgan aybdorlik xotirasi bormikan deb o‘ylayman, ba’zan esa Berrimorni uydagi zolim deb gumon qilaman. Bu odamning xarakterida qandaydir g‘alati va shubhali narsa borligini doim his qilganman, lekin kechagi sarguzasht barcha shubhalarimni avjiga chiqardi.

Shunga qaramay, bu o‘z-o‘zidan kichik narsa bo‘lib ko‘rinishi mumkin. Bilasizki, men qattiq uxlaydigan odam emasman va bu uyda qorovullik qila boshlaganimdan beri uyqum har qachongidan ham yengillashdi. Kecha kechasi, tungi soat ikkilarda, xonam yonidan o‘tayotgan yashirin qadam tovushidan uyg‘onib ketdim. Turib, eshigimni ochdim va tashqariga mo‘raladim. Yo‘lak bo‘ylab uzun qora soya sudralib borardi. Uni qo‘lida sham ushlab yo‘lak bo‘ylab ohista yurayotgan odam tashlab turardi. U ko‘ylak va shimda, oyoqlari yalang edi. Faqat qorasini ko‘ra olardim, lekin bo‘yidan bu Berrimor ekanini bildim. U juda sekin va ehtiyotkorlik bilan yurardi, butun qiyofasida ta’riflab bo‘lmas darajada aybdor va yashirin nimadir bor edi.

Sizga yo‘lak zal atrofida aylanib o‘tadigan balkon bilan bo‘linishini, lekin narigi tomonda yana davom etishini aytgan edim. U ko‘zdan g‘oyib bo‘lguncha kutdim, keyin uning ortidan ergashdim. Balkonni aylanib o‘tganimda, u narigi yo‘lakning oxiriga yetgan edi va ochiq eshikdan tushib turgan yorug‘lik shu’lasidan u xonalardan biriga kirganini ko‘rdim. Holbuki, bu xonalarning hammasi jihozlanmagan va bo‘sh, shuning uchun uning sayri har qachongidan ham sirliroq tus oldi. Yorug‘lik go‘yo u qimirlamay turgandek bir tekis yonardi. Men yo‘lak bo‘ylab imkon qadar shovqinsiz emaklab bordim va eshik burchagidan ichkariga mo‘raladim.

Berrimor shamni oynaga tutib, deraza oldida cho‘nqayib o‘tirardi. Uning profili yarim menga qaragan edi va botqoqlikning qorong‘iligiga tikilar ekan, yuzi kutishdan qotib qolganga o‘xshardi. U bir necha daqiqa diqqat bilan qarab turdi. Keyin chuqur ingradi va sabrsiz harakat bilan chiroqni o‘chirdi. Men darhol xonamga qaytdim va tez orada yashirin qadamlar qaytish yo‘lida yana yonimdan o‘tdi. Ancha vaqtdan keyin, yengil uyquga ketganimda, qayerdadir qulfda kalit burilganini eshitdim, lekin ovoz qayerdan kelganini ayta olmadim. Bularning hammasi nimani anglatishini taxmin qila olmayman, lekin bu g‘amgin uyda qandaydir yashirin ish ketyapti, ertami-kechmi uning tagiga yetamiz. Sizni nazariyalarim bilan bezovta qilmayman, chunki mendan faqat faktlarni yetkazishimni so‘ragansiz. Bugun ertalab ser Genri bilan uzoq suhbatlashdim va kechagi kuzatuvlarimga asoslangan harakat rejasini tuzdik. Hozircha bu haqda gapirmayman, lekin u keyingi hisobotimni qiziqarli o‘qishga aylantirsa kerak.$kitap$, 1278) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 8, $kitap$9. Botqoqlikdagi chiroq [Doktor Uotsonning ikkinchi hisoboti]$kitap$, $kitap$Baskervil-Xoll, 15-oktyabr.

AZIZ XOLMS,

Agar vazifamning dastlabki kunlarida sizni ko‘p yangiliksiz qoldirishga majbur bo‘lgan bo‘lsam, endi yo‘qotilgan vaqtni to‘ldirayotganimni va voqealar ustimizga zich va tez yog‘ilayotganini tan olishingiz kerak. Oxirgi hisobotimni eng baland notada, deraza oldidagi Berrimor bilan yakunlagan edim, endi esa qo‘limda, agar juda adashmasam, sizni ancha hayratga soladigan bir dasta yangilik bor. Ishlar men oldindan ko‘ra olmagan tus oldi. So‘nggi qirq sakkiz soat ichida ular ba’zi jihatlardan ancha oydinlashdi, ba’zi jihatlardan esa murakkablashdi. Lekin sizga hammasini aytib beraman va o‘zingiz hukm qilasiz.

Sarguzashtimning ertasi kuni ertalab, nonushtadan oldin yo‘lak bo‘ylab borib, Berrimor oldingi kechasi bo‘lgan xonani ko‘zdan kechirdim. U shunchalik diqqat bilan tikilgan g‘arbiy derazaning, payqaganimdek, uydagi boshqa barcha derazalardan ajralib turadigan bir xususiyati bor — u botqoqlikka eng yaqin manzarani beradi. Ikki daraxt orasida ochiq joy bor, u bu nuqtadan botqoqlikka to‘g‘ridan-to‘g‘ri qarash imkonini beradi, boshqa barcha derazalardan esa faqat uzoqdan bir parchasini ko‘rish mumkin. Bundan kelib chiqadiki, Berrimor, faqat shu deraza maqsadga xizmat qila olgani uchun, botqoqlikda nimanidir yoki kimnidir poylagan bo‘lishi kerak. Kecha juda qorong‘i edi, shuning uchun u kimnidir ko‘rishni qanday umid qilganini tasavvur ham qila olmayman. Xayolimga qandaydir ishqiy fitna bo‘lishi mumkin degan fikr kelgan edi. Bu uning yashirin harakatlarini ham, xotinining bezovtaligini ham tushuntirgan bo‘lardi. Bu odam ko‘zga tashlanadigan qiyofali, qishloq qizining yuragini o‘g‘irlash uchun juda yaxshi jihozlangan, shuning uchun bu nazariyani qo‘llab-quvvatlaydigan biror narsa borga o‘xshardi. Xonamga qaytganimdan keyin eshitgan o‘sha eshik ochilishi uning qandaydir yashirin uchrashuvga chiqqanini anglatishi mumkin edi. Ertalab o‘zim bilan shunday mulohaza yuritdim va natija ularning asossiz ekanini qanchalik ko‘rsatgan bo‘lmasin, shubhalarimning yo‘nalishini sizga aytib beryapman.

Lekin Berrimorning harakatlarining haqiqiy izohi qanday bo‘lmasin, ularni tushuntira olgunimcha o‘zimda saqlash mas’uliyati men ko‘tara oladiganidan ortiq ekanini his qildim. Nonushtadan keyin baronet bilan uning kabinetida suhbatlashdim va ko‘rgan hamma narsamni aytib berdim. U men kutganimdan kamroq hayron bo‘ldi.

— Berrimor kechalari yurishini bilardim va u bilan bu haqda gaplashmoqchi edim, — dedi u. — Ikki-uch marta yo‘lakda borib-kelayotgan qadamlarini eshitganman, xuddi siz aytgan soatlarda.

— Unda u har kecha o‘sha derazaga borar ekan-da, — dedim men.

— Balki shundaydir. Agar shunday bo‘lsa, uni kuzatib, nima qilayotganini ko‘ra olamiz. Do‘stingiz Xolms bu yerda bo‘lganida nima qilardi ekan?

— Menimcha, u aynan siz hozir taklif qilgan narsani qilardi, — dedim men. — U Berrimorni kuzatib, nima qilayotganini ko‘rardi.

— Unda buni birga qilamiz.

— Lekin u bizni albatta eshitadi.

— Odamning qulog‘i biroz og‘ir, har holda bu tavakkalni bo‘ynimizga olishimiz kerak. Bugun kechqurun mening xonamda o‘tirib, u o‘tguncha kutamiz.

Ser Genri zavq bilan qo‘llarini ishqaladi va u bu sarguzashtni botqoqlikdagi biroz sokin hayotiga yengillik sifatida qarshi olgani aniq edi.

Baronet ser Charlz uchun loyihalarni tayyorlagan me’mor va Londondagi pudratchi bilan yozishmoqda, shuning uchun bu yerda tez orada katta o‘zgarishlar boshlanishini kutishimiz mumkin. Plimutdan bezakchilar va mebelchilar kelishdi va do‘stimizning katta g‘oyalari borligi hamda oilasining ulug‘vorligini tiklash uchun hech qanday mehnat va xarajatni ayamaslikni niyat qilgani aniq. Uy ta’mirlanib, qayta jihozlangach, uni to‘ldirish uchun unga faqat xotin kerak bo‘ladi. O‘rtamizda gap, agar xonim rozi bo‘lsa, bu yetishmay qolmasligi haqida ancha aniq belgilar bor, chunki men bir erkakning ayolga go‘zal qo‘shnimiz miss Stepltonga bo‘lganchalik oshufta bo‘lganini kamdan-kam ko‘rganman. Shunga qaramay, haqiqiy muhabbat yo‘li bunday sharoitda kutilganidek ravon kechmayapti. Masalan, bugun uning yuzasi juda kutilmagan to‘lqin bilan buzildi, bu esa do‘stimizni ancha hayron va xafa qildi.

Berrimor haqida keltirgan suhbatimizdan keyin ser Genri shlyapasini kiyib, tashqariga chiqishga tayyorlandi. Tabiiyki, men ham shunday qildim.

— Nima, siz ham kelyapsizmi, Uotson? — so‘radi u menga g‘alati qarab.

— Bu botqoqlikka borayotganingizga bog‘liq, — dedim men.

— Ha, boryapman.

— Xo‘sh, ko‘rsatmalarim qandayligini bilasiz. Aralashganim uchun afsusdaman, lekin Xolms sizni tashlab ketmasligimni va ayniqsa botqoqlikka yolg‘iz bormasligingizni qanchalik qattiq talab qilganini eshitgansiz.

Ser Genri yoqimli tabassum bilan qo‘lini yelkamga qo‘ydi.

— Azizim, — dedi u, — Xolms o‘zining barcha donoligiga qaramay, men botqoqlikka kelganimdan beri sodir bo‘lgan ba’zi narsalarni oldindan ko‘ra olmadi. Meni tushunyapsizmi? Ishonchim komilki, siz dunyoda o‘yinbuzar bo‘lishni istaydigan oxirgi odamsiz. Men yolg‘iz chiqishim kerak.

Bu meni juda noqulay ahvolga soldi. Nima deyishni yoki nima qilishni bilmay qoldim va qaror qilishimdan oldin u hassasini olib chiqib ketdi.

Lekin masalani o‘ylab ko‘rganimda, vijdonim uni har qanday bahona bilan ko‘zimdan qochirishga yo‘l qo‘yganim uchun meni qattiq qiynadi. Agar sizga qaytib, ko‘rsatmalaringizga e’tibor bermaganim tufayli biror baxtsizlik yuz berganini tan olishga majbur bo‘lsam, qanday his qilishimni tasavvur qildim. Sizni ishontirib aytamanki, bu haqda o‘ylashning o‘zi yonoqlarimni qizartirib yubordi. Unga yetib olish uchun hali ham kech bo‘lmasligi mumkin edi, shuning uchun darhol Merripit-Xaus tomon yo‘lga chiqdim.

Ser Genridan hech qanday iz ko‘rmay, butun tezligim bilan yo‘l bo‘ylab shoshildim, to botqoqlik so‘qmog‘i ajraladigan joyga yetguncha. U yerda, nima bo‘lganda ham noto‘g‘ri tomonga kelgan bo‘lishim mumkin deb qo‘rqib, atrofni ko‘ra oladigan tepalikka chiqdim — qorong‘i karyerga kesilgan o‘sha tepalikka. U yerdan uni darhol ko‘rdim. U chorak milcha narida botqoqlik so‘qmog‘ida edi, yonida esa faqat miss Steplton bo‘lishi mumkin bo‘lgan bir xonim bor edi. Ular orasida allaqachon kelishuv borligi va uchrashuvni oldindan belgilaganlari aniq edi. Ular chuqur suhbatga berilib sekin yurishardi va men qizning aytayotgan gapiga juda jiddiy bo‘lgandek qo‘llari bilan tez, kichik harakatlar qilayotganini, ser Genrining esa diqqat bilan tinglab, bir-ikki marta qattiq e’tiroz bildirgandek boshini chayqaganini ko‘rdim. Men qoyalar orasida turib ularni kuzatdim, keyin nima qilishim kerakligi haqida juda boshim qotdi. Ularning ortidan borib, samimiy suhbatlarini buzish haqorat bo‘lib tuyulardi, lekin mening aniq burchim uni bir lahza ham ko‘zimdan qochirmaslik edi. Do‘stni josuslik qilib kuzatish jirkanch ish edi. Shunga qaramay, uni tepalikdan kuzatishdan va keyin qilganimni unga tan olib, vijdonimni tozalashdan yaxshiroq yo‘l ko‘rmadim. To‘g‘ri, agar unga to‘satdan biror xavf tahdid qilganida, men foyda keltira olmaydigan darajada uzoqda edim, lekin ishonchim komilki, vaziyat juda qiyin ekani va men boshqa hech narsa qila olmaganim haqida menga qo‘shilasiz.

Do‘stimiz ser Genri va xonim so‘qmoqda to‘xtab, suhbatlariga chuqur berilib turgan edilar, to‘satdan ularning uchrashuvining yagona guvohi emasligimni angladim. Havoda suzib yurgan yashil tutam ko‘zimga chalindi va yana bir qarash uni notekis yer bo‘ylab harakatlanayotgan odam tayoqda ko‘tarib borayotganini ko‘rsatdi. Bu kapalak to‘ri bilan Steplton edi. U juftlikka mendan ancha yaqin edi va ular tomon harakatlanayotganga o‘xshardi. Shu lahzada ser Genri to‘satdan miss Stepltonni o‘ziga tortdi. Uning qo‘li qizning belida edi, lekin menga qiz yuzini burib, undan uzoqlashishga urinayotgandek tuyuldi. U boshini qizning boshiga egdi, qiz esa norozilik bildirgandek bir qo‘lini ko‘tardi. Keyingi lahzada ularning bir-biridan sakrab ajralganini va shoshib o‘girilganini ko‘rdim. Xalaqit bergan Steplton edi. U bema’ni to‘rini orqasida silkitib, telbalarcha ular tomon yugurib borardi. U oshiqlar oldida qo‘llarini silkitib, hayajondan deyarli raqsga tushardi. Bu sahna nimani anglatishini tasavvur qila olmadim, lekin menga Steplton ser Genrini haqorat qilayotgandek, u esa tushuntirishlar berayotgandek tuyuldi, boshqasi ularni qabul qilmagani sari tushuntirishlar g‘azablirok tus olardi. Xonim mag‘rur sukutda yonlarida turardi. Nihoyat Steplton tovoni ustida burildi va singlisiga buyruq ohangida imo qildi, u esa ser Genriga ikkilanib qaragandan keyin akasining yonida yurib ketdi. Tabiatshunosning g‘azabli harakatlari xonim ham uning noroziligiga kirganini ko‘rsatardi. Baronet bir daqiqa ularning ortidan qarab turdi, keyin boshini quyi solib, kelgan yo‘lidan sekin qaytdi, tushkunlikning ayni timsoli edi.

Bularning hammasi nimani anglatishini tasavvur qila olmadim, lekin do‘stimning xabarisiz bunday samimiy sahnaga guvoh bo‘lganimdan qattiq uyaldim. Shuning uchun tepalikdan yugurib tushdim va baronetni etakda uchratdim. Uning yuzi g‘azabdan qizargan, qoshlari esa nima qilishini bilmay qolgan odamnikidek chimirilgan edi.

— Hoy, Uotson! Qayerdan tushdingiz? — dedi u. — Hamma narsaga qaramay ortimdan keldim, demoqchi emassiz-ku?

Unga hamma narsani tushuntirdim: orqada qolishni qanday imkonsiz deb topganimni, uni qanday kuzatganimni va sodir bo‘lgan hamma narsaga qanday guvoh bo‘lganimni. Bir lahza uning ko‘zlari menga yonib qaradi, lekin ochiq so‘zliligim uning g‘azabini qaytardi va nihoyat u ancha achchiq kulib yubordi.

— O‘sha dashtning o‘rtasi odamning yolg‘iz qolishi uchun ancha xavfsiz joy deb o‘ylagan bo‘lardingiz, — dedi u, — lekin, qasamki, butun mintaqa mening sovchiligimni tomosha qilgani chiqqanga o‘xshaydi — yana qanaqa ojiz sovchilik! Siz qayerdan joy olgan edingiz?

— Ana u tepalikda edim.

— Ancha orqa qatorda, a? Lekin uning akasi ancha oldinda edi. Uning ustimizga chiqqanini ko‘rdingizmi?

— Ha, ko‘rdim.

— U sizga hech qachon telbadek tuyulganmi — uning bu akasi?

— Tuyulgan deb ayta olmayman.

— Shunday bo‘lsa kerak. Men ham bugungacha uni yetarlicha aqli joyida deb hisoblardim, lekin mendan eshiting: yo uni, yo meni telbalar ko‘ylagiga solish kerak. Menga nima bo‘lgan o‘zi? Bir necha haftadan beri yonimda yashayapsiz, Uotson. Menga to‘g‘risini ayting! Menda sevgan ayolimga yaxshi er bo‘lishimga to‘sqinlik qiladigan biror narsa bormi?

— Yo‘q deb aytgan bo‘lardim.

— U mening dunyodagi mavqeimga e’tiroz bildira olmaydi, demak, bu adovati menga qarshi. Menga qarshi nimasi bor? Bilishimcha, hayotimda hech bir erkak yoki ayolni xafa qilmaganman. Shunga qaramay, u hatto qizning barmoq uchlariga tegishimga ham yo‘l qo‘ymasdi.

— U shunday dedimi?

— Shuni va yana ko‘p narsani. Sizga aytaman, Uotson, men uni atigi bir necha haftadan beri bilaman, lekin birinchi kundanoq uni men uchun yaratilgan deb his qildim, u ham — u men bilan bo‘lganida baxtli edi, bunga qasam ichaman. Ayolning ko‘zlarida so‘zlardan balandroq gapiradigan nur bor. Lekin u hech qachon bizni birga qolishimizga yo‘l qo‘ymagan va u bilan yolg‘iz bir necha so‘z gaplashish imkoniyatini faqat bugun birinchi marta ko‘rdim. U men bilan uchrashganidan xursand edi, lekin uchrashganda u gapirmoqchi bo‘lgan narsa muhabbat emas edi, agar to‘xtata olganida, menga ham bu haqda gapirishga yo‘l qo‘ymasdi. U bu xavfli joy ekanini va men bu yerdan ketmagunimcha hech qachon baxtli bo‘lmasligini qayta-qayta takrorlardi. Men unga uni ko‘rganimdan beri ketishga shoshilmayotganimni va agar u rostdan ham ketishimni istasa, buni amalga oshirishning yagona yo‘li uning men bilan birga ketishni tashkil qilishi ekanini aytdim. Shu bilan unga ochiq so‘zlar bilan turmush qurishni taklif qildim, lekin u javob berishga ulgurmasidan, ana shu akasi telbanikidek yuz bilan ustimizga yugurib keldi. U g‘azabdan oppoq oqarib ketgan edi, o‘sha och ko‘zlari esa jahldan yonardi. Men xonim bilan nima qilayotgan ekanman? Unga yoqmaydigan e’tibor ko‘rsatishga qanday jur’at etibman? Baronet bo‘lganim uchun xohlaganimni qila olaman deb o‘ylaymanmi? Agar u qizning akasi bo‘lmaganida, unga qanday javob berishni yaxshiroq bilardim. Shunday bo‘lgani uchun unga singlisiga bo‘lgan his-tuyg‘ularimdan uyalmasligimni va u xotinim bo‘lish orqali meni sharaflashini umid qilishimni aytdim. Bu ishni yaxshilamaganga o‘xshardi, shunda men ham o‘zimni yo‘qotdim va qiz yonimizda turganini hisobga olsak, ehtimol kerak bo‘lganidan biroz qizishib javob berdim. Shunday qilib, ko‘rganingizdek, u qiz bilan ketib qoldi, men esa bu grafliktagi har qanday odamdan ko‘ra ko‘proq dovdirab qolgan odam sifatida shu yerdaman. Bularning hammasi nimani anglatishini menga ayting, Uotson, men sizga to‘lashni umid qila oladiganimdan ham ko‘proq qarzdor bo‘laman.

Bir-ikkita izoh berib ko‘rdim, lekin, rostini aytsam, o‘zim ham butunlay dovdirab qolgan edim. Do‘stimizning unvoni, boyligi, yoshi, xarakteri va tashqi ko‘rinishi — hammasi uning foydasiga va men uning oilasida davom etib kelayotgan o‘sha qorong‘i taqdirdan boshqa unga qarshi hech narsa bilmayman. Uning murojaatlari xonimning o‘z xohishiga hech qanday murojaat qilinmasdan bunchalik qo‘pol rad etilishi va xonimning vaziyatni e’tirozsiz qabul qilishi juda ajablanarli. Lekin taxminlarimizga o‘sha kuni tushdan keyin Stepltonning o‘zining tashrifi chek qo‘ydi. U ertalabki qo‘polligi uchun uzr so‘ragani kelgan edi va ser Genri bilan uning kabinetida uzoq yolg‘iz suhbatdan keyin natija shunday bo‘ldiki, ular o‘rtasidagi nizo butunlay bartaraf etildi va buning belgisi sifatida kelgusi juma kuni Merripit-Xausda kechki ovqatga boramiz.

— Hozir ham u telba emas demayman, — dedi ser Genri. — Bugun ertalab menga qarab yugurgandagi ko‘zlaridagi nigohni unuta olmayman, lekin tan olishim kerakki, hech kim u qilgandan ko‘ra chiroyliroq uzr so‘ray olmasdi.

— U o‘z xatti-harakatiga biror izoh berdimi?

— Singlisi uning hayotidagi hamma narsa, deydi. Bu juda tabiiy va uning qadrini tushunishidan xursandman. Ular doim birga bo‘lishgan va uning aytishicha, u yagona hamrohi singlisi bo‘lgan juda yolg‘iz odam ekan, shuning uchun uni yo‘qotish fikri u uchun rostdan ham dahshatli ekan. U mening singlisiga bog‘lanib qolayotganimni tushunmagan ekan, lekin buning haqiqatan ham shunday ekanini va singlisi undan olib ketilishi mumkinligini o‘z ko‘zi bilan ko‘rganida, shunday zarba olibdiki, bir muddat aytgan va qilgan ishlariga javobgar bo‘lmay qolibdi. U bo‘lib o‘tgan hamma narsa uchun juda afsuslanar ekan va singlisi kabi go‘zal ayolni butun umri davomida o‘zida ushlab tura oladi deb o‘ylashi qanchalik ahmoqona va xudbinlik ekanini tan oldi. Agar singlisi uni tashlab ketishi kerak bo‘lsa, boshqa birovga emas, menga o‘xshagan qo‘shniga ketishini afzal ko‘rarkan. Lekin har holda bu uning uchun zarba ekan va unga tayyorlanish uchun biroz vaqt kerak ekan. Agar men uch oy davomida bu masalani chetga surib qo‘yishga va bu vaqt ichida xonimning muhabbatini talab qilmasdan uning do‘stligini rivojlantirish bilan qanoatlanishga va’da bersam, u o‘z tomonidan barcha e’tirozlarini qaytarib olarkan. Men va’da berdim va masala shu bilan to‘xtab turibdi.

Shunday qilib, kichik sirlarimizdan biri oydinlashdi. Biz tipirchilayotgan bu botqoqlikning biror joyida tubga oyoq tekkizish — bu ham bir narsa. Endi biz nega Steplton singlisining da’vogariga — hatto o‘sha da’vogar ser Genri kabi munosib bo‘lsa ham — norozilik bilan qaraganini bilamiz. Endi chalkash kalavadan ajratib olgan boshqa ipga o‘taman: tundagi yig‘ilar, missis Berrimorning ko‘z yoshlariga bo‘yalgan yuzi, boshqaruvchining g‘arbiy panjarali derazaga yashirin sayri sirlari. Meni tabriklang, aziz Xolms, va men sizni agent sifatida hafsalangizni pir qilmaganimni — meni bu yerga yuborganingizda ko‘rsatgan ishonchingizdan afsuslanmasligingizni ayting. Bularning hammasi bir kechalik ish bilan butunlay oydinlashdi.

Men «bir kechalik ish bilan» dedim, lekin aslida bu ikki kechalik ish bilan bo‘ldi, chunki birinchi kechasi butunlay quruq qoldik. Ser Genri bilan uning xonasida tungi soat uchgacha o‘tirdik, lekin zinadagi chalinayotgan soatdan boshqa hech qanday ovoz eshitmadik. Bu juda g‘amgin bedorlik bo‘ldi va har birimizning kresloda uxlab qolishimiz bilan tugadi. Baxtimizga ruhimiz tushmadi va yana urinib ko‘rishga qaror qildik. Keyingi kechasi chiroqni pasaytirib, zarracha ovoz chiqarmay sigaret chekib o‘tirdik. Soatlar naqadar sekin sudralib o‘tgani aql bovar qilmas edi, shunga qaramay, ov tushishini umid qilgan tuzog‘ini kuzatayotgan ovchi his qilishi kerak bo‘lgan o‘sha sabrli qiziqish bizga bunga chidashga yordam berdi. Soat birni urdi, keyin ikkini, va biz ikkinchi marta umidsizlikdan deyarli voz kechgan edik, bir lahzada ikkalamiz ham kreslolarimizda tikka o‘tirdik, barcha charchagan sezgilarimiz yana o‘tkir sergaklikda edi. Yo‘lakda qadamning g‘ichirlaganini eshitgan edik.

Uning juda yashirincha o‘tib, uzoqda tinib ketganini eshitdik. Keyin baronet eshigini ohista ochdi va biz ta’qibga chiqdik. Odamimiz allaqachon galereyani aylanib o‘tgan edi va yo‘lak butunlay qorong‘i edi. Boshqa qanotga yetguncha ohista yurib bordik. Baland bo‘yli, qora soqolli qiyofani, yelkalari bukchayib, oyoq uchida yo‘lak bo‘ylab ketayotganini bir lahza ko‘rib qolishga ulgurdik. Keyin u avvalgidek o‘sha eshikdan o‘tdi va shamning yorug‘i qorong‘ilikda uni ramkaga solib, yo‘lakning qorong‘iligiga bitta sariq nur tashladi. Biz unga qarab ehtiyotkorlik bilan surildik, butun og‘irligimizni qo‘yishga jur’at etishimizdan oldin har bir taxtani sinab ko‘rdik. Botinkalarimizni ortda qoldirish ehtiyot chorasini ko‘rgan edik, lekin shunga qaramay, eski taxtalar oyog‘imiz ostida chirsillab g‘ichirlardi. Ba’zan uning yaqinlashayotganimizni eshitmasligi imkonsizdek tuyulardi. Lekin baxtimizga odamning qulog‘i ancha og‘ir edi va u qilayotgan ishiga butunlay berilgan edi. Nihoyat eshikka yetib, ichkariga mo‘ralaganimizda, uni xuddi ikki kecha oldin ko‘rganimdek, qo‘lida sham, oppoq, diqqatli yuzini oynaga bosgan holda deraza oldida cho‘nqayib o‘tirganini ko‘rdik.

Biz hech qanday harakat rejasi tuzmagan edik, lekin baronet eng to‘g‘ri yo‘l doim eng tabiiy bo‘lgan odam. U xonaga kirdi va u kirar ekan, Berrimor keskin nafas tovushi bilan derazadan sakrab turdi va oldimizda ko‘karib, titrab qoldi. Yuzining oq niqobidan chaqchayib turgan qora ko‘zlari ser Genridan menga qarar ekan, dahshat va hayratga to‘la edi.

— Bu yerda nima qilyapsiz, Berrimor?

— Hech narsa, ser.

Uning hayajoni shunchalik katta ediki, zo‘rg‘a gapira olardi, shamining titrashidan soyalar sakrab tushib-chiqardi.

— Deraza edi, ser. Kechalari ular yopiqligini tekshirish uchun aylanib chiqaman.

— Ikkinchi qavatdami?

— Ha, ser, barcha derazalarni.

— Qarang, Berrimor, — dedi ser Genri qattiq ohangda, — biz sizdan haqiqatni olishga qaror qildik, shuning uchun uni kechroq emas, ertaroq aytsangiz, o‘zingizni ovoragarchilikdan qutqargan bo‘lasiz. Qani! Yolg‘on yo‘q! O‘sha deraza oldida nima qilayotgan edingiz?

Odam bizga ojizlarcha qaradi va shubha va iztirobning oxirgi nuqtasidagi odamdek qo‘llarini qisdi.

— Hech qanday yomonlik qilmayotgan edim, ser. Derazaga sham tutayotgan edim.

— Nega derazaga sham tutayotgan edingiz?

— Mendan so‘ramang, ser Genri — mendan so‘ramang! Sizga so‘z beraman, ser, bu mening sirim emas va uni ayta olmayman. Agar u mendan boshqa hech kimga tegishli bo‘lmaganida, sizdan yashirishga urinmasdim.

Xayolimga to‘satdan bir fikr keldi va men boshqaruvchining titrayotgan qo‘lidan shamni oldim.

— U buni signal sifatida tutayotgan bo‘lsa kerak, — dedim men. — Ko‘raylik-chi, javob bormi.

Men uni u tutgandek tutib, tunning qorong‘iligiga tikildim. Daraxtlarning qora tizmasini va botqoqlikning ochroq kengligini xira ajrata olardim, chunki oy bulutlar ortida edi. Keyin men g‘alaba bilan xitob qildim, chunki to‘satdan kichkina, igna uchidek sariq yorug‘lik qorong‘i pardani teshib o‘tdi va deraza ramkasidagi qora kvadratning o‘rtasida bir tekis yona boshladi.

— Mana u! — deb qichqirdim men.

— Yo‘q, yo‘q, ser, bu hech narsa — mutlaqo hech narsa! — gapga aralashdi boshqaruvchi. — Sizni ishontirib aytamanki, ser...

— Chirog‘ingizni deraza bo‘ylab yurgizing, Uotson! — deb xitob qildi baronet. — Qarang, boshqasi ham qimirlayapti! Endi, muttaham, bu signal ekanini inkor qilasanmi? Qani, gapir! U yerdagi sherigning kim va bu qanday fitna?

Odamning yuzi ochiqdan-ochiq qarshilik ifodasini oldi.

— Bu mening ishim, sizniki emas. Aytmayman.

— Unda darhol xizmatimdan ketasan.

— Juda yaxshi, ser. Kerak bo‘lsa, kerak.

— Va sharmandalik bilan ketasan. Qasamki, o‘zingdan uyalsang arziydi. Oilang yuz yildan ortiq bu tom ostida meniki bilan yashadi, mana endi seni menga qarshi qandaydir qorong‘i fitnaga botib yurganingni topyapman.

— Yo‘q, yo‘q, ser; yo‘q, sizga qarshi emas!

Bu ayolning ovozi edi va eridan ham rangparroq va dahshatga tushgan missis Berrimor eshikda turardi. Ro‘mol va yubkadagi uning yirik qiyofasi, agar yuzidagi his-tuyg‘ularning kuchliligi bo‘lmaganida, kulgili ko‘rinishi mumkin edi.

— Ketishimiz kerak, Eliza. Hammasi tugadi. Narsalarimizni yig‘ishtirishing mumkin, — dedi boshqaruvchi.

— Oh, Jon, Jon, seni shu ahvolga men soldimmi? Bu mening ishim, ser Genri — butunlay meniki. U faqat men uchun va men so‘raganim uchun qildi.

— Unda gapiring! Bu nimani anglatadi?

— Baxtsiz ukam botqoqlikda ochlikdan o‘lyapti. Uning darvozamiz yonida halok bo‘lishiga yo‘l qo‘ya olmaymiz. Chiroq unga ovqat tayyorligi haqida signal, uning u yerdagi chirog‘i esa ovqatni qayerga olib borish kerakligini ko‘rsatadi.

— Demak, ukangiz...

— Qochoq mahbus, ser — jinoyatchi Selden.

— Bu haqiqat, ser, — dedi Berrimor. — Men bu mening sirim emas va uni sizga ayta olmayman degan edim. Lekin endi eshitdingiz va agar fitna bo‘lgan bo‘lsa, u sizga qarshi emasligini ko‘rasiz.

Demak, tundagi yashirin sayrlar va derazadagi chiroqning izohi shu edi. Ser Genri ham, men ham ayolga hayrat bilan tikildik. Bu og‘ir-bosiq, hurmatli odam mamlakatdagi eng mashhur jinoyatchilardan biri bilan bir qondan bo‘lishi mumkinmidi?

— Ha, ser, mening qizlik familiyam Selden edi va u mening ukam. Bolaligida uni haddan tashqari erkalatdik va hamma narsada xohlaganini qilishiga yo‘l qo‘ydik, oxiri u dunyo uning zavqi uchun yaratilgan va unda xohlaganini qila oladi deb o‘ylay boshladi. Keyin katta bo‘lgach, yomon do‘stlar bilan tanishdi, unga shayton kirdi, oxiri onamning yuragini sindirdi va nomimizni loyga bulg‘adi. Jinoyatdan jinoyatga u tobora pastga tushib bordi, to uni dor ostidan faqat Xudoning rahmati qutqarib qoldi; lekin men uchun, ser, u doim opasi sifatida boqib, o‘ynagan o‘sha jingalak sochli kichkina bola bo‘lib qoldi. Qamoqdan ham shuning uchun qochdi, ser. U mening shu yerdaligimni va unga yordam berishdan bosh torta olmasligimizni bilardi. Bir kecha u charchagan va och holda, nazoratchilar esa izidan quvib kelayotganida, sudralib bu yerga kelganida, biz nima qila olardik? Uni ichkariga olib, ovqatlantirdik va unga qaradik. Keyin siz qaytdingiz, ser, ukam esa shov-shuv bosilguncha botqoqlikda boshqa har qanday joydan xavfsizroq bo‘ladi deb o‘yladi va u yerda yashirinib yotdi. Lekin har ikki kechada bir derazaga chiroq qo‘yib, u hali ham o‘sha yerdami, bilib turardik, agar javob bo‘lsa, erim unga biroz non va go‘sht olib chiqardi. Har kuni u ketgan bo‘lishini umid qilardik, lekin u o‘sha yerda ekan, uni tashlab keta olmasdik. Halol nasroniy ayol ekanim kabi, bu butun haqiqat, va ko‘rasizki, agar bu ishda ayb bo‘lsa, u erimda emas, balki u bularning hammasini qilgan menda.

Ayolning so‘zlari ishontiruvchi qizg‘in samimiyat bilan aytilardi.

— Bu to‘g‘rimi, Berrimor?

— Ha, ser Genri. Har bir so‘zi.

— Xo‘p, o‘z xotiningizni qo‘llab-quvvatlaganingiz uchun sizni ayblay olmayman. Aytganlarimni unuting. Ikkalangiz ham xonangizga boring, bu masalani ertalab batafsil gaplashamiz.

Ular ketgach, yana derazadan tashqariga qaradik. Ser Genri uni lang ochib yuborgan edi va sovuq tungi shamol yuzimizga urilardi. Uzoqda, qora masofada o‘sha kichkina sariq yorug‘lik nuqtasi hamon yonib turardi.

— Qanday jur’at etadi, hayronman, — dedi ser Genri.

— U faqat bu yerdan ko‘rinadigan qilib joylashtirilgan bo‘lishi mumkin.

— Juda ehtimol. Sizningcha, qanchalik uzoqda?

— Menimcha, Kleft-Tor yaqinida.

— Bir-ikki mildan ortiq emas.

— Bunchalik ham emas.

— Xo‘sh, agar Berrimor ovqatni u yerga olib borishi kerak bo‘lgan bo‘lsa, uzoq bo‘lishi mumkin emas. Va u yaramas o‘sha sham yonida kutyapti. Qasamki, Uotson, men chiqib, o‘sha odamni ushlayman!

Xuddi shu fikr mening ham xayolimdan o‘tgan edi. Berrimorlar bizga o‘z ixtiyorlari bilan sir aytgandek emas edi. Ularning siri ulardan majburan olingan edi. Bu odam jamiyat uchun xavf edi, unga na rahm, na uzr bor bo‘lgan mutlaq yaramas. Uni yana zarar yetkaza olmaydigan joyga qaytarish uchun bu imkoniyatdan foydalanishda biz faqat burchimizni bajarayotgan edik. Uning vahshiy va zo‘ravon tabiati bilan, agar qo‘limizni bog‘lab o‘tirsak, boshqalar buning bahosini to‘lashi kerak bo‘lardi. Masalan, istalgan kechada qo‘shnilarimiz Stepltonlar unga hujum qilinishi mumkin edi va ser Genrini bu sarguzashtga bunchalik ishtiyoqmand qilgan narsa ham, ehtimol, shu fikr edi.

— Men ham boraman, — dedim men.

— Unda revolveringizni oling va botinkangizni kiying. Qancha tez chiqsak, shuncha yaxshi, chunki u yigit chirog‘ini o‘chirib, ketib qolishi mumkin.

Besh daqiqada biz eshik tashqarisida, sayrimizni boshlayotgan edik. Kuzgi shamolning bo‘g‘iq ingrashi va to‘kilayotgan barglarning shitirlashi orasida qorong‘i butazor orqali shoshildik. Tungi havo nam va chirish hidi bilan og‘ir edi. Vaqti-vaqti bilan oy bir lahzaga mo‘ralardi, lekin bulutlar osmon yuzi bo‘ylab haydalib borardi va biz botqoqlikka chiqqanimizda ingichka yomg‘ir yog‘a boshladi. Chiroq hali ham oldinda bir tekis yonardi.

— Qurollimisiz? — so‘radim men.

— Ov qamchim bor.

— Unga tez yaqinlashishimiz kerak, chunki u umidsiz odam deyishadi. Uni to‘satdan bosamiz va u qarshilik ko‘rsatishga ulgurmasidan qo‘limizda bo‘ladi.

— Ayting-chi, Uotson, — dedi baronet, — Xolms bunga nima derdi? Yovuzlik kuchi avjga chiqadigan o‘sha qorong‘ilik soati-chi?

Go‘yo uning so‘zlariga javob bergandek, botqoqlikning ulkan qorong‘iligidan to‘satdan men katta Grimpen botqog‘i chekkasida eshitgan o‘sha g‘alati faryod ko‘tarildi. U tunning sukunati orqali shamol bilan keldi: uzun, chuqur g‘o‘ng‘illash, keyin kuchayib borayotgan uvillash, keyin esa u so‘nib ketgan g‘amgin ingrash. U qayta-qayta yangradi, butun havo u bilan titrardi — chiyildoq, yovvoyi va tahdidli. Baronet yengimni ushladi va uning yuzi qorong‘ilikda oppoq yaltirab ko‘rindi.

— Xudoyim, bu nima, Uotson?

— Bilmayman. Bu botqoqlikdagi ovoz. Ilgari bir marta eshitganman.

U tindi va ustimizga mutlaq sukunat cho‘kdi. Quloqlarimizni ding qilib turdik, lekin hech narsa kelmadi.

— Uotson, — dedi baronet, — bu itning uvillashi edi.

Tomirlarimdagi qon muzlab ketdi, chunki uning ovozida uni to‘satdan qamrab olgan dahshatni bildiradigan uzilish bor edi.

— Bu ovozni nima deb atashadi? — so‘radi u.

— Kim?

— Mintaqadagi odamlar.

— Oh, ular johil odamlar. Ular nima deb atashlari sizga nima?

— Ayting, Uotson. Ular bu haqda nima deyishadi?

Ikkilandim, lekin savoldan qochib qutula olmadim.

— Ular bu Baskervillar itining uvillashi deyishadi.

U ingradi va bir necha lahza jim qoldi.

— It edi, — dedi u nihoyat, — lekin millarcha uzoqdan, ana u tomondan kelganga o‘xshardi, menimcha.

— Qayerdan kelganini aytish qiyin edi.

— U shamol bilan ko‘tarilib-pasaydi. Ana u tomon katta Grimpen botqog‘i tomoni emasmi?

— Ha, shunday.

— Xo‘sh, u o‘sha yerda edi. Qani, Uotson, o‘zingiz ham bu itning uvillashi deb o‘ylamadingizmi? Men bola emasman. Haqiqatni aytishdan qo‘rqmasangiz ham bo‘ladi.

— Oxirgi marta eshitganimda Steplton men bilan edi. U bu g‘alati qushning chaqirig‘i bo‘lishi mumkin, dedi.

— Yo‘q, yo‘q, bu it edi. Xudoyim, bu hikoyalarning hammasida biror haqiqat bo‘lishi mumkinmi? Bunchalik qorong‘i sababdan haqiqatan ham xavf ostidamanmi? Siz bunga ishonmaysiz-ku, Uotson?

— Yo‘q, yo‘q.

— Shunga qaramay, Londonda bunga kulish bir narsa, bu yerda botqoqlikning qorong‘iligida turib, bunday faryodni eshitish boshqa narsa. Amakim-chi! U yotgan joy yonida itning izi bor edi. Hammasi bir-biriga mos tushyapti. O‘zimni qo‘rqoq deb o‘ylamayman, Uotson, lekin o‘sha ovoz qonimni muzlatib yuborganga o‘xshaydi. Qo‘limni ushlab ko‘ring!

U marmar bo‘lagidek sovuq edi.

— Ertaga hammasi joyida bo‘ladi.

— O‘sha faryodni boshimdan chiqara olaman deb o‘ylamayman. Endi nima qilishimizni maslahat berasiz?

— Orqaga qaytamizmi?

— Yo‘q, qasamki; odamimizni ushlash uchun chiqdik va buni qilamiz. Biz mahbusning ortidan, do‘zax iti esa, ehtimol, bizning ortimizdan. Yuring! Agar do‘zaxning barcha devlari botqoqlikda bo‘shab ketgan bo‘lsa ham, buni oxiriga yetkazamiz.

Biz atrofimizda qoyali tepaliklarning qora sharpasi, oldimizda esa bir tekis yonayotgan sariq yorug‘lik dog‘i bilan qorong‘ilikda qoqilib-surinib sekin yurdik. Qop-qorong‘i kechada chiroqning masofasidan ko‘ra aldamchiroq narsa yo‘q va ba’zan yaltiroq ufqda juda uzoqdagidek tuyulsa, ba’zan bizdan bir necha yard narida bo‘lishi mumkin edi. Lekin nihoyat u qayerdan kelayotganini ko‘ra oldik va shunda haqiqatan juda yaqin ekanimizni angladik. Oqib tushayotgan sham uni shamoldan himoya qilish va Baskervil-Xoll tomonidan boshqa yoqdan ko‘rinmasligi uchun ikki tomondan o‘rab turgan qoyalarning yorig‘iga tiqib qo‘yilgan edi. Granit xarsang yaqinlashuvimizni yashirdi va uning ortiga cho‘nqayib, uning ustidan signal chiroqqa qaradik. Botqoqlikning o‘rtasida, yaqinida hech qanday hayot belgisi bo‘lmagan holda yonib turgan bu yagona shamni ko‘rish g‘alati edi — faqat bitta tik sariq alanga va uning ikki tomonidagi qoyaning yaltirashi.

— Endi nima qilamiz? — pichirladi ser Genri.

— Shu yerda kuting. U chirog‘ining yaqinida bo‘lishi kerak. Uni bir ko‘rib qola olamizmi, qaraylik.

So‘zlar og‘zimdan chiqar-chiqmas, ikkalamiz ham uni ko‘rdik. Ichida sham yonayotgan yoriq ustidagi qoyalar ortidan yovuz sariq yuz — iflos ehtiroslar bilan to‘la-to‘kis tilim-tilim qilingan dahshatli hayvonsimon yuz cho‘zildi. Loyga belangan, soqoli hurpaygan, kigizlashgan sochlar osilib turgan bu yuz tepaliklar yonbag‘irlaridagi inlarda yashagan o‘sha qadimgi yovvoyilardan biriga tegishli bo‘lishi mumkin edi. Uning ostidagi yorug‘lik uning kichik, ayyor ko‘zlarida aks etar, ular esa ovchilarning qadam tovushini eshitgan ayyor va yovvoyi hayvondek qorong‘ilik orqali o‘ngga va chapga yovuz tikilardi.

Biror narsa uning shubhasini uyg‘otgani aniq edi. Ehtimol, Berrimorning biz berishni unutgan qandaydir maxsus signali bo‘lgandir, yoki bu odamning hammasi joyida emas deb o‘ylashiga boshqa biror sababi bo‘lgandir, lekin men uning yovuz yuzida qo‘rquvini o‘qiy olardim. Har qanday lahzada u chiroqni o‘chirib, qorong‘ilikda g‘oyib bo‘lishi mumkin edi. Shuning uchun men oldinga otildim, ser Genri ham shunday qildi. Ayni paytda mahbus bizga la’nat yog‘dirib qichqirdi va bizni panalagan xarsangga urilib parchalangan toshni otdi. U sakrab turib, qochish uchun o‘girilganida uning kalta, to‘ladan kelgan, baquvvat gavdasini bir lahza ko‘rib qoldim. Ayni paytda baxtli tasodif bilan oy bulutlar orasidan chiqdi. Biz tepalik qirrasidan oshib o‘tdik va mana odamimiz narigi tomondan katta tezlik bilan pastga yugurib borar, yo‘lidagi toshlar ustidan tog‘ echkisi chaqqonligi bilan sakrab o‘tardi. Revolverimdan baxtli uzoq o‘q uni majruh qilishi mumkin edi, lekin men uni faqat hujum qilinsa o‘zimni himoya qilish uchun olgan edim, qochib ketayotgan qurolsiz odamni otish uchun emas.

Ikkalamiz ham tez yuguruvchilar va ancha chiniqqan edik, lekin tez orada unga yetib olish imkoniyatimiz yo‘qligini angladik. Uni uzoq vaqt oy yorug‘ida ko‘rdik, to u uzoqdagi tepalik yonbag‘ridagi xarsanglar orasida tez harakatlanayotgan kichik nuqtaga aylanguncha. Nafasimiz butunlay qaytguncha yugurdik va yugurdik, lekin oramizdagi masofa tobora uzayib bordi. Nihoyat to‘xtadik va uning uzoqda g‘oyib bo‘lishini kuzatib, ikki qoya ustida hansirab o‘tirdik.

Va aynan shu lahzada g‘oyat g‘alati va kutilmagan narsa sodir bo‘ldi. Umidsiz ta’qibdan voz kechib, qoyalarimizdan turib, uyga qaytish uchun burilayotgan edik. Oy o‘ngda past turardi va granit cho‘qqining tishli uchi uning kumush diskining pastki egri chizig‘iga qarshi ko‘tarilib turardi. U yerda, o‘sha porloq fonda qora daraxt haykalidek qop-qora qiyofada, cho‘qqi ustida bir odamning gavdasini ko‘rdim. Buni xayol deb o‘ylamang, Xolms. Sizni ishontirib aytamanki, hayotimda hech qachon biror narsani bundan aniqroq ko‘rmaganman. Bilishimcha, bu baland bo‘yli, ozg‘in odamning gavdasi edi. U oyoqlarini biroz kerib, qo‘llarini qovushtirib, boshini egib turardi, go‘yo oldida yoyilib yotgan torf va granitning ulkan sahrosi ustida o‘yga cho‘mgandek. U o‘sha dahshatli joyning ayni ruhi bo‘lishi mumkin edi. Bu mahbus emas edi. Bu odam mahbus g‘oyib bo‘lgan joydan uzoqda edi. Bundan tashqari, u ancha baland bo‘yli edi. Hayrat bilan xitob qilib, uni baronetga ko‘rsatdim, lekin uning qo‘lini ushlash uchun o‘girilgan lahzada odam g‘oyib bo‘lgan edi. Granitning o‘tkir cho‘qqisi hali ham oyning pastki chetini kesib turardi, lekin uning uchida o‘sha sokin va qimirlamas gavdaning hech qanday izi yo‘q edi.

Men o‘sha tomonga borib, cho‘qqini qidirmoqchi edim, lekin u ancha uzoqda edi. Baronetning asablari oilasining qorong‘i hikoyasini eslatgan o‘sha faryoddan hali ham titrardi va u yangi sarguzashtlarga kayfiyatda emas edi. U cho‘qqidagi bu yolg‘iz odamni ko‘rmagan edi va uning g‘alati borligi va hukmron qiyofasi menga bergan hayajonni his qila olmasdi.

— Nazoratchi bo‘lsa kerak, — dedi u. — Bu yigit qochganidan beri botqoqlik ularga to‘lib ketgan.

Xo‘sh, ehtimol, uning izohi to‘g‘ridir, lekin men buning yana biror dalilini ko‘rishni istardim. Bugun Prinstaundagilarga yo‘qolgan odamlarini qayerdan qidirishlari kerakligini xabar qilmoqchimiz, lekin uni o‘z mahbusimiz sifatida qaytarib olib kelish g‘alabasiga erisha olmaganimiz achinarli. Kechagi sarguzashtlar ana shular, va tan olishingiz kerak, aziz Xolms, hisobot masalasida sizni juda yaxshi ta’minladim. Sizga aytayotganlarimning ko‘pi, shubhasiz, mutlaqo ahamiyatsiz, lekin baribir sizga barcha faktlarni berib, xulosalaringizga yetishingizda sizga eng foydali bo‘ladiganlarini o‘zingiz tanlashingizni sizga qoldirish eng yaxshisi deb hisoblayman. Albatta, biroz oldinga siljiyapmiz. Berrimorlarga kelsak, ularning harakatlari sababini topdik va bu vaziyatni ancha oydinlashtirdi. Lekin o‘zining sirlari va g‘alati aholisi bilan botqoqlik hamon tushunarsizligicha qolmoqda. Ehtimol, keyingi xatimda bunga ham biroz yorug‘lik tushira olarman. Eng yaxshisi siz bizning oldimizga kela olsangiz bo‘lardi. Har holda, keyingi bir necha kun ichida mendan yana xabar olasiz.$kitap$, 3011) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 9, $kitap$10. Doktor Uotsonning kundaligidan parcha$kitap$, $kitap$Hozirgacha men bu dastlabki kunlarda Sherlok Xolmsga yuborgan hisobotlarimdan iqtibos keltira oldim. Lekin endi hikoyamda bu usuldan voz kechib, yana o‘sha paytda yuritgan kundaligim yordamida xotiralarimga ishonishga majbur bo‘lgan nuqtaga yetib keldim. Kundalikdan bir nechta parcha meni har bir tafsiloti bilan xotiramga o‘chmas bo‘lib muhrlangan sahnalarga olib boradi. Shunday qilib, mahbusni behuda quvganimiz va botqoqlikdagi boshqa g‘alati tajribalarimizdan keyingi tongdan davom etaman.

16-oktyabr. Mayda yomg‘ir sevalab turgan xira va tumanli kun. Uyni yumalab borayotgan bulutlar o‘rab olgan, ular vaqti-vaqti bilan ko‘tarilib, botqoqlikning g‘amgin egri chiziqlarini, tepaliklar yonbag‘irlaridagi ingichka kumush tomirlarni va yorug‘lik ularning ho‘l yuzlariga tushgan joyda yaltirayotgan uzoqdagi xarsanglarni ko‘rsatadi. Tashqarida ham, ichkarida ham g‘amgin. Baronet kechagi hayajonlardan keyin qora tushkunlikda. Men o‘zim ham yuragimda og‘irlik va yaqinlashib kelayotgan xavf tuyg‘usini his qilyapman — doimiy mavjud xavf, uni ta’riflay olmaganim uchun yanada dahshatliroq.

Bunday tuyg‘u uchun asosim yo‘qmi? Atrofimizda qandaydir yovuz ta’sir harakat qilayotganiga ishora qiluvchi voqealarning uzun zanjirini ko‘rib chiqing. Qasrning oxirgi egasining o‘limi bor, u oilaviy rivoyat shartlarini aynan bajardi, dehqonlardan botqoqlikda g‘alati maxluq paydo bo‘lgani haqida takroriy xabarlar bor. Ikki marta o‘z qulog‘im bilan itning uzoqdan uvillashiga o‘xshash ovozni eshitdim. Uning haqiqatan ham tabiatning odatiy qonunlaridan tashqarida bo‘lishi aql bovar qilmaydigan, imkonsiz narsa. Moddiy iz qoldiradigan va havoni uvillashi bilan to‘ldiradigan sharpa it haqida o‘ylab ham bo‘lmaydi. Steplton bunday xurofotga berilishi mumkin, Mortimer ham, lekin agar menda yer yuzida biror fazilat bo‘lsa, bu sog‘lom aql va hech narsa meni bunday narsaga ishontira olmaydi. Buni qilish oddiy dev itdan qanoatlanmay, uni og‘zi va ko‘zlaridan do‘zax olovi otilib turgan holda tasvirlashi kerak bo‘lgan bu bechora dehqonlar darajasiga tushish bo‘lardi. Xolms bunday xayollarga quloq solmasdi, men esa uning agentiman. Lekin faktlar faktligicha qoladi va men botqoqlikdagi bu faryodni ikki marta eshitdim. Faraz qilaylik, unda haqiqatan ham qandaydir ulkan it erkin yurgan bo‘lsa; bu hamma narsani ko‘p jihatdan tushuntirib berardi. Lekin bunday it qayerda yashirinib yotishi mumkin, ovqatini qayerdan oladi, qayerdan kelgan, qanday qilib uni kunduzi hech kim ko‘rmagan? Tan olish kerakki, tabiiy izoh ham deyarli boshqasi kabi ko‘p qiyinchiliklarni keltirib chiqaradi. Va doim, itdan tashqari, Londondagi inson qo‘li — aravadagi odam va ser Genrini botqoqlikdan ogohlantirgan xat fakti bor. Bu hech bo‘lmasa haqiqiy edi, lekin u dushmanning ishi bo‘lishi mumkin bo‘lganidek, himoyachi do‘stning ishi ham bo‘lishi mumkin edi. O‘sha do‘st yoki dushman hozir qayerda? U Londonda qoldimi yoki bizning ortimizdan bu yerga keldimi? U... u men cho‘qqida ko‘rgan begona bo‘lishi mumkinmi?

To‘g‘ri, men uni faqat bir marta ko‘rdim, lekin shunday narsalar borki, ularga qasam ichishga tayyorman. U bu yerda men ko‘rgan biror kishi emas, men esa endi barcha qo‘shnilar bilan tanishdim. Gavda Stepltonnikidan ancha baland, Franklendnikidan ancha ozg‘in edi. Berrimor bo‘lishi mumkin edi, lekin biz uni ortda qoldirgan edik va u bizni kuzatib kela olmaganiga aminman. Demak, xuddi Londonda bir begona bizni kuzatganidek, hozir ham bir begona bizni kuzatyapti. Biz uni hech qachon ustimizdan ag‘dara olmadik. Agar o‘sha odamni qo‘lga tushira olsam, nihoyat barcha qiyinchiliklarimizning oxiriga yetgan bo‘lardik. Endi butun kuchimni shu yagona maqsadga bag‘ishlashim kerak.

Birinchi turtkim barcha rejalarimni ser Genriga aytish edi. Ikkinchi va eng oqilonasi esa o‘z o‘yinimni o‘ynash va hech kim bilan imkon qadar kam gaplashish. U jim va parishon. Botqoqlikdagi o‘sha ovoz uning asablarini g‘alati larzaga solgan. Uning tashvishlarini oshiradigan hech narsa demayman, lekin o‘z maqsadimga erishish uchun o‘z qadamlarimni qo‘yaman.

Bugun ertalab nonushtadan keyin kichik bir sahna bo‘ldi. Berrimor ser Genri bilan gaplashishga ruxsat so‘radi va ular biroz vaqt uning kabinetiga qamalib olishdi. Bilyard xonasida o‘tirib, bir necha marta ko‘tarilgan ovozlarni eshitdim va muhokama qilinayotgan masala nima ekani haqida ancha yaxshi tasavvurim bor edi. Biroz vaqtdan keyin baronet eshigini ochib, meni chaqirdi.

— Berrimor o‘zini xafa qilingan deb hisoblaydi, — dedi u. — U sirni bizga o‘z ixtiyori bilan aytganidan keyin uning qaynisini quvganimiz bizning tomonimizdan adolatsizlik deb o‘ylaydi.

Boshqaruvchi oldimizda juda rangpar, lekin juda vazmin turardi.

— Balki men juda qizishib gapirgandirman, ser, — dedi u, — agar shunday bo‘lsa, sizdan albatta kechirim so‘rayman. Shu bilan birga, bugun ertalab siz ikki janobning qaytganingizni eshitib, Seldenni quvganingizni bilganimda juda hayron bo‘ldim. Bechora yigitning kurashadigan narsasi yetarli, men uning izidan yana odam qo‘yishimga hojat yo‘q.

— Agar bizga o‘z ixtiyoringiz bilan aytganingizda, boshqa gap bo‘lardi, — dedi baronet, — siz bizga faqat, aniqrog‘i xotiningiz bizga faqat, sizdan majburan olinganda va boshqa iloji qolmaganda aytdingiz.

— Bundan foydalanasiz deb o‘ylamagan edim, ser Genri — rostdan ham o‘ylamagan edim.

— Bu odam jamiyat uchun xavf. Botqoqlik bo‘ylab tarqalgan yolg‘iz uylar bor va u hech narsadan qaytmaydigan odam. Buni ko‘rish uchun uning yuziga bir qarash kifoya. Masalan, mister Stepltonning uyiga qarang, uni himoya qiladigan o‘zidan boshqa hech kim yo‘q. U qulf ostiga olinmagunicha hech kim xavfsiz emas.

— U hech qanday uyga bostirib kirmaydi, ser. Bunga sizga tantanali so‘z beraman. Lekin u bu mamlakatda boshqa hech qachon hech kimni bezovta qilmaydi. Sizni ishontirib aytamanki, ser Genri, bir necha kun ichida kerakli tayyorgarliklar ko‘rilgan bo‘ladi va u Janubiy Amerikaga yo‘lga tushadi. Xudo haqqi, ser, sizdan iltimos qilaman, politsiyaga uning hali botqoqlikda ekanini bildirmang. Ular u yerdagi ta’qibdan voz kechishgan va u kema uning uchun tayyor bo‘lguncha jim yotishi mumkin. Xotinim va meni balo-qazoga qo‘ymasdan uni fosh qila olmaysiz. Sizdan iltimos qilaman, ser, politsiyaga hech narsa demang.

— Siz nima deysiz, Uotson?

Yelka qisdim.

— Agar u mamlakatdan xavfsiz chiqib ketsa, soliq to‘lovchilarni bir yukdan ozod qilardi.

— Lekin ketishdan oldin kimnidir talash ehtimoli-chi?

— U bunday telbalarcha ish qilmaydi, ser. Biz unga kerak bo‘lishi mumkin bo‘lgan hamma narsani berdik. Jinoyat qilish qayerda yashiringanini ko‘rsatish bo‘lardi.

— Bu to‘g‘ri, — dedi ser Genri. — Xo‘p, Berrimor...

— Xudo sizni yorlaqasin, ser, chin dildan rahmat! Agar u yana qo‘lga olinsa, bechora xotinimni o‘ldirardi.

— Menimcha, biz jinoyatga yordam berib, sherik bo‘lyapmiz, Uotson? Lekin eshitganlarimizdan keyin odamni topshira olmaydigandek his qilyapman, shuning uchun gap tamom. Xo‘p, Berrimor, borishingiz mumkin.

Bir necha uzuq-yuluq minnatdorchilik so‘zlari bilan odam o‘girildi, lekin ikkilandi va keyin qaytib keldi.

— Siz bizga shunchalik mehribon bo‘ldingizki, ser, buning evaziga siz uchun qo‘limdan kelgan eng yaxshi ishni qilmoqchiman. Men bir narsani bilaman, ser Genri, balki uni ilgari aytishim kerak edi, lekin uni tergovdan ancha keyin bildim. Hali hech bir bandaga bir og‘iz ham aytmaganman. Bu bechora ser Charlzning o‘limi haqida.

Baronet ham, men ham oyoqqa turib ketdik.

— U qanday o‘lganini bilasizmi?

— Yo‘q, ser, buni bilmayman.

— Unda nimani?

— U o‘sha soatda darvoza oldida nima uchun bo‘lganini bilaman. Bir ayol bilan uchrashish uchun edi.

— Ayol bilan uchrashish uchunmi! Umi?

— Ha, ser.

— Ayolning ismi-chi?

— Ismini ayta olmayman, ser, lekin bosh harflarini ayta olaman. Uning bosh harflari L. L. edi.

— Buni qayerdan bilasiz, Berrimor?

— Xo‘sh, ser Genri, o‘sha kuni ertalab amakingizga xat keldi. Odatda unga juda ko‘p xat kelardi, chunki u jamoat odami edi va mehribon yuragi bilan mashhur edi, shuning uchun boshiga tashvish tushgan har kim unga murojaat qilishdan xursand bo‘lardi. Lekin o‘sha kuni ertalab, tasodifan, faqat shu bitta xat bor edi, shuning uchun unga ko‘proq e’tibor berdim. U Kum-Treysidan kelgan edi va manzil ayol qo‘li bilan yozilgan edi.

— Xo‘sh?

— Xo‘sh, ser, bu masala haqida boshqa o‘ylamadim va agar xotinim bo‘lmaganida hech qachon o‘ylamagan ham bo‘lardim. Bir necha hafta oldin u ser Charlzning kabinetini tozalayotgan edi — u vafot etganidan beri unga hech kim tegmagan edi — va panjara orqasida yoqib yuborilgan xatning kulini topdi. Uning katta qismi ko‘mirdek kuyib parchalangan edi, lekin bitta kichik bo‘lak, sahifaning oxiri, butun qolgan edi va yozuv qora fonda kulrang bo‘lsa-da, hali ham o‘qilardi. U bizga xat oxiridagi qo‘shimchaga o‘xshab ko‘rindi va unda shunday deyilgan edi: «Iltimos, iltimos, janob bo‘lganingiz uchun bu xatni yoqib yuboring va soat o‘nda darvoza oldida bo‘ling.» Uning tagida L. L. bosh harflari bilan imzo qo‘yilgan edi.

— O‘sha bo‘lak sizdami?

— Yo‘q, ser, uni qimirlatgandan keyin ushalib, parcha-parcha bo‘lib ketdi.

— Ser Charlz shu qo‘lyozmada boshqa xatlar olganmidi?

— Xo‘sh, ser, men uning xatlariga alohida e’tibor bermasdim. Agar bu xat tasodifan yolg‘iz kelmaganida, unga ham e’tibor bermagan bo‘lardim.

— Va L. L. kim ekani haqida hech qanday tasavvuringiz yo‘qmi?

— Yo‘q, ser. Sizdan ortiq emas. Lekin o‘ylaymanki, agar o‘sha xonimni topa olsak, ser Charlzning o‘limi haqida ko‘proq narsa bilib olardik.

— Tushuna olmayman, Berrimor, bu muhim ma’lumotni qanday qilib yashirdingiz.

— Xo‘sh, ser, shundan keyin darhol bizning o‘z tashvishimiz boshimizga tushdi. Keyin yana, ser, ikkalamiz ham ser Charlzni juda yaxshi ko‘rardik, u biz uchun qilgan hamma narsani hisobga olsak, shunday bo‘lishi tabiiy edi. Buni qo‘zg‘atish bechora xo‘jayinimizga yordam bera olmasdi va ishda xonim ishtirok etganda ehtiyotkorlik bilan harakat qilish yaxshi. Hatto eng yaxshilarimiz ham...

— Bu uning obro‘siga putur yetkazishi mumkin deb o‘yladingizmi?

— Xo‘sh, ser, bundan hech qanday yaxshilik chiqmaydi deb o‘yladim. Lekin endi siz bizga mehribonlik qildingiz va bu masala haqida bilganlarimning hammasini aytmasam, sizga nisbatan adolatsizlik qilgandek his qilyapman.

— Juda yaxshi, Berrimor; borishingiz mumkin.

Boshqaruvchi bizni tark etgach, ser Genri menga o‘girildi.

— Xo‘sh, Uotson, bu yangi yorug‘lik haqida nima deb o‘ylaysiz?

— Qorong‘ilikni avvalgidan ham qoraroq qilib qoldirganga o‘xshaydi.

— Men ham shunday o‘ylayman. Lekin agar L. L.ning izini topa olsak, butun ish oydinlashadi. Shuncha narsaga erishdik. Bilamizki, faktlarni biladigan kimdir bor, faqat uni topsak bo‘ldi. Sizningcha, nima qilishimiz kerak?

— Darhol Xolmsga bu haqda hamma narsani xabar qilaylik. Bu unga u izlayotgan kalitni beradi. Agar bu uni bu yerga olib kelmasa, men juda adashgan bo‘laman.

Darhol xonamga borib, ertalabki suhbat haqida Xolms uchun hisobot tuzdim. Uning so‘nggi paytlarda juda band ekani menga aniq edi, chunki Beyker-stritdan olgan xatlarim kam va qisqa edi, men yetkazgan ma’lumotlar haqida hech qanday izoh yo‘q va vazifamga deyarli hech qanday ishora yo‘q edi. Shubhasiz, uning shantaj ishi barcha qobiliyatlarini o‘ziga tortib olgan. Shunga qaramay, bu yangi omil albatta uning diqqatini tortib, qiziqishini yangilaydi. Qani endi u shu yerda bo‘lsa.

17-oktyabr. Bugun kun bo‘yi yomg‘ir quydi, pechak ustida shitirlab, bo‘g‘otlardan tomchiladi. Sovuq, panasiz, kimsasiz botqoqlikdagi mahbus haqida o‘yladim. Bechora shayton! Jinoyatlari qanday bo‘lmasin, ularni yuvish uchun biroz azob chekdi. Keyin men boshqasi haqida o‘yladim — aravadagi yuz, oyga qarshi turgan qiyofa. U ham o‘sha jalada tashqaridamidi — ko‘rinmas kuzatuvchi, qorong‘ilik odami? Kechqurun yomg‘irpo‘shimni kiyib, qorong‘i xayollarga to‘la holda, yomg‘ir yuzimga urilib, shamol qulog‘im atrofida hushtak chalib, ivib ketgan botqoqlik bo‘ylab uzoq yurdim. Xudo endi katta botqoqqa adashib kirganlarga yordam bersin, chunki hatto qattiq qirlar ham botqoqqa aylanib bormoqda. Men yolg‘iz kuzatuvchini ko‘rgan qora cho‘qqini topdim va uning qoyali tepasidan o‘zim ham g‘amgin qirlar ustidan tashqariga qaradim. Yomg‘ir shiddatlari ularning qizg‘ish-jigarrang yuzi bo‘ylab suzib o‘tardi, og‘ir, shifer rangli bulutlar manzara ustida past osilib, fantastik tepaliklar yonbag‘irlaridan kulrang chambaraklar bo‘lib pastga sudralardi. Chapdagi uzoq chuqurlikda, tuman bilan yarim yashiringan holda, Baskervil-Xollning ikkita ingichka minorasi daraxtlar ustida ko‘tarilib turardi. Tepaliklar yonbag‘irlarida zich joylashgan o‘sha tarixdan oldingi kulbalarni hisobga olmaganda, ular men ko‘ra olgan inson hayotining yagona belgilari edi. Ikki kecha oldin xuddi shu joyda ko‘rgan o‘sha yolg‘iz odamning hech qayerda izi yo‘q edi.

Qaytib kelayotganimda Faulmayrning chekka ferma uyidan chiqadigan qo‘pol botqoqlik yo‘lida aravachasida kelayotgan doktor Mortimer menga yetib oldi. U bizga juda e’tiborli bo‘lib keldi va qasrga kirib, ahvolimizni so‘ramagan kuni deyarli bo‘lmadi. U aravachasiga chiqishimni qistadi va meni uygacha olib bordi. Uni kichkina spanielining yo‘qolganidan juda tashvishda ekanini ko‘rdim. It botqoqlikka adashib kirib ketgan va qaytib kelmagan edi. Qo‘limdan kelganicha unga tasalli berdim, lekin Grimpen botqog‘idagi otchani esladim va u kichkina itini boshqa ko‘rishini xayol qilmayman.

— Aytgancha, Mortimer, — dedim men qo‘pol yo‘lda silkinib borar ekanmiz, — bu yerdan aravada boriladigan masofada yashaydigan, siz bilmaydigan odamlar kam bo‘lsa kerak?

— Deyarli yo‘q, menimcha.

— Unda menga bosh harflari L. L. bo‘lgan biror ayolning ismini ayta olasizmi?

U bir necha daqiqa o‘ylab qoldi.

— Yo‘q, — dedi u. — Men javob bera olmaydigan bir nechta lo‘li va mardikor bor, lekin fermerlar yoki zodagonlar orasida bunday bosh harfli hech kim yo‘q. Lekin to‘xtang, — deb qo‘shib qo‘ydi u biroz to‘xtab. — Lora Layons bor — uning bosh harflari L. L. — lekin u Kum-Treysida yashaydi.

— U kim? — so‘radim men.

— U Franklendning qizi.

— Nima! O‘sha qari g‘alati Franklendningmi?

— Aynan. U botqoqlikka rasm chizgani kelgan Layons ismli rassomga turmushga chiqdi. U yaramas bo‘lib chiqdi va uni tashlab ketdi. Eshitishimcha, ayb butunlay bir tomonda bo‘lmagan bo‘lishi mumkin. Otasi uning roziligisiz turmushga chiqqani va, ehtimol, yana bir-ikkita boshqa sababga ko‘ra u bilan hech qanday aloqasi bo‘lishini istamadi. Shunday qilib, qari gunohkor va yosh gunohkor o‘rtasida qiz ancha og‘ir kunlarni boshdan kechirdi.

— U qanday kun ko‘radi?

— O‘ylaymanki, qari Franklend unga arzimas nafaqa beradi, lekin bundan ortiq bo‘lishi mumkin emas, chunki o‘z ishlari ancha chalkash. U nimaga loyiq bo‘lmasin, uning umidsiz tarzda yomon yo‘lga kirib ketishiga yo‘l qo‘yib bo‘lmasdi. Uning hikoyasi tarqaldi va bu yerdagi bir necha kishi unga halol tirikchilik qilish imkonini berish uchun biror narsa qildi. Biri Steplton edi, boshqasi ser Charlz. Men o‘zim ham arzimas narsa berdim. Bu uni mashinkada yozish ishini yo‘lga qo‘yish uchun edi.

U surishtiruvlarimning maqsadini bilmoqchi edi, lekin men unga ko‘p narsa aytmasdan qiziqishini qondirishga muvaffaq bo‘ldim, chunki kimgadir sir aytishimizga hech qanday sabab yo‘q. Ertaga ertalab Kum-Treysiga yo‘l olaman va agar shubhali obro‘ga ega bu missis Lora Layonsni ko‘ra olsam, bu sirlar zanjiridagi bir voqeani oydinlashtirish yo‘lida uzun qadam tashlangan bo‘ladi. Men albatta ilonning donoligini rivojlantiryapman, chunki Mortimer savollarini noqulay darajaga yetkazganda, undan beparvolik bilan Franklendning bosh suyagi qaysi tipga mansubligini so‘radim va yo‘limizning qolgan qismida kranologiyadan boshqa hech narsa eshitmadim. Sherlok Xolms bilan yillar davomida bekorga yashamaganman.

Bu bo‘ronli va g‘amgin kunda qayd etishim kerak bo‘lgan yana bitta voqea bor. Bu hozirgina Berrimor bilan bo‘lgan suhbatim, u menga o‘z vaqtida o‘ynashim mumkin bo‘lgan yana bitta kuchli karta beradi.

Mortimer kechki ovqatga qolgan edi va keyin u va baronet ekarte o‘ynashdi. Boshqaruvchi kutubxonaga menga qahva olib keldi va men fursatdan foydalanib, unga bir nechta savol berdim.

— Xo‘sh, — dedim men, — o‘sha qadrli qarindoshingiz ketdimi yoki hali ham u yerda yashirinib yuribdimi?

— Bilmayman, ser. Xudo xohlasa, ketgan bo‘lsin, chunki u bu yerga tashvishdan boshqa hech narsa olib kelmadi! Unga oxirgi marta ovqat qoldirganimdan beri undan xabar yo‘q, bu esa uch kun oldin edi.

— O‘shanda uni ko‘rdingizmi?

— Yo‘q, ser, lekin keyingi safar o‘sha yoqqa borganimda ovqat yo‘q edi.

— Unda u albatta o‘sha yerda bo‘lgan?

— Shunday deb o‘ylash mumkin, ser, agar uni boshqa odam olmagan bo‘lsa.

Qahva finjoni labimga yarim yo‘lda to‘xtab qoldi va men Berrimorga tikildim.

— Demak, boshqa odam borligini bilasizmi?

— Ha, ser; botqoqlikda boshqa bir odam bor.

— Uni ko‘rganmisiz?

— Yo‘q, ser.

— Unda u haqda qayerdan bilasiz?

— Selden menga u haqda aytgan edi, ser, bir hafta yoki undan ko‘proq oldin. U ham yashirinib yuribdi, lekin men tushunishimcha, mahbus emas. Bu menga yoqmaydi, doktor Uotson — sizga ochiq aytaman, ser, bu menga yoqmaydi.

U to‘satdan qizg‘in samimiyat bilan gapirdi.

— Endi menga quloq soling, Berrimor! Bu masalada xo‘jayiningizning manfaatidan boshqa hech qanday manfaatim yo‘q. Bu yerga unga yordam berishdan boshqa hech qanday maqsad bilan kelmadim. Menga ochiq ayting, sizga nima yoqmaydi?

Berrimor bir lahza ikkilandi, go‘yo bu portlashidan afsuslanayotgandek yoki o‘z his-tuyg‘ularini so‘z bilan ifodalash qiyin bo‘layotgandek.

— Bu bo‘layotgan hamma narsa, ser, — deb xitob qildi u nihoyat, qo‘lini yomg‘ir savalayotgan, botqoqlikka qaragan deraza tomon silkitib. — Qayerdadir nopok ish bor, qora yovuzlik qaynayapti, bunga qasam ichaman! Ser Genrini yana Londonga qaytayotganini ko‘rsam, juda xursand bo‘lardim, ser!

— Lekin sizni nima xavotirga soladi?

— Ser Charlzning o‘limiga qarang! Tergovchi nima demasin, bu yetarlicha yomon edi. Kechalari botqoqlikdagi ovozlarga qarang. Pul to‘lasangiz ham quyosh botgandan keyin uni kesib o‘tadigan biror odam yo‘q. Ana u yerda yashirinib, kuzatib, kutib turgan bu begonaga qarang! U nimani kutyapti? Bu nimani anglatadi? Bu Baskervil nomini ko‘targan hech kim uchun yaxshilik anglatmaydi va ser Genrining yangi xizmatkorlari qasrni qabul qilishga tayyor bo‘lgan kuni bularning hammasidan qutulsam, juda xursand bo‘laman.

— Lekin bu begona haqida, — dedim men. — U haqda menga biror narsa ayta olasizmi? Selden nima dedi? U qayerda yashiringanini yoki nima qilayotganini bilibdimi?

— U uni bir-ikki marta ko‘rgan, lekin u ichimdan pishgan odam va hech narsani oshkor qilmaydi. Avvaliga uni politsiya deb o‘ylagan, lekin tez orada uning o‘z maqsadi borligini bilgan. Ko‘rishicha, qandaydir janob ekan, lekin nima qilayotganini tushuna olmagan.

— U qayerda yashashini aytdi?

— Tepalik yonbag‘ridagi eski uylar orasida — qadimgi odamlar yashagan tosh kulbalarda.

— Lekin ovqati-chi?

— Selden uning uchun ishlaydigan va kerak bo‘lgan hamma narsani olib keladigan bir bolasi borligini bilgan. O‘ylaymanki, u kerak bo‘lgan narsalar uchun Kum-Treysiga boradi.

— Juda yaxshi, Berrimor. Bu haqda boshqa safar batafsil gaplashamiz.

Boshqaruvchi ketgach, men qora deraza oldiga borib, xira oyna orqali haydalib borayotgan bulutlarga va shamol savalagan daraxtlarning chayqalayotgan qiyofasiga qaradim. Bu xonaning ichida ham yovvoyi kecha, botqoqlikdagi tosh kulbada qanday ekan! Odamni bunday vaqtda bunday joyda yashirinishga undaydigan qanday nafrat ehtirosi bo‘lishi mumkin! Bunday sinovni talab qiladigan unda qanday chuqur va jiddiy maqsad bo‘lishi mumkin! U yerda, botqoqlikdagi o‘sha kulbada, meni bunchalik qattiq qiynagan muammoning ayni markazi yotganga o‘xshaydi. Qasam ichamanki, sirning qalbiga yetish uchun odam qila oladigan hamma narsani qilmagunimcha yana bir kun o‘tmaydi.$kitap$, 1719) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 10, $kitap$11. Cho‘qqidagi odam$kitap$, $kitap$Oxirgi bobni tashkil etgan shaxsiy kundaligimdan parcha hikoyamni o‘n sakkizinchi oktyabrgacha, bu g‘alati voqealar o‘zlarining dahshatli yakuniga tez harakatlana boshlagan vaqtga olib keldi. Keyingi bir necha kunning voqealari xotiramga o‘chmas bo‘lib o‘yilgan va ularni o‘sha paytda yozilgan qaydlarga murojaat qilmasdan aytib bera olaman. Men ularni ikkita juda muhim faktni aniqlagan kunimdan keyingi kundan boshlayman: birinchisi, Kum-Treysidan missis Lora Layons ser Charlz Baskervilga xat yozib, u o‘lim topgan aynan o‘sha joy va soatda u bilan uchrashuv belgilagani; ikkinchisi, botqoqlikda yashiringan odamni tepalik yonbag‘ridagi tosh kulbalar orasidan topish mumkinligi. Qo‘limda bu ikki fakt bo‘lgan holda, agar bu qorong‘i joylarga yana biroz yorug‘lik tushira olmasam, yo aqlim, yo jasoratim yetishmayapti deb his qildim.

Kecha kechqurun baronetga missis Layons haqida bilganlarimni aytishga imkonim bo‘lmadi, chunki doktor Mortimer u bilan juda kechgacha karta o‘ynab qoldi. Lekin nonushtada unga kashfiyotim haqida xabar berdim va men bilan Kum-Treysiga borishni xohlaysizmi, deb so‘radim. Avvaliga u kelishga juda ishtiyoqmand edi, lekin o‘ylab ko‘rgach, ikkalamizga ham agar yolg‘iz borsam natijalar yaxshiroq bo‘lishi mumkindek tuyuldi. Tashrifni qanchalik rasmiy qilsak, shunchalik kam ma’lumot olishimiz mumkin edi. Shuning uchun men ser Genrini, vijdonim biroz sanchishsiz emas, ortda qoldirdim va yangi izlanishimga yo‘l oldim.

Kum-Treysiga yetib borganimda Perkinsga otlarni otxonaga qo‘yishni aytdim va so‘roq qilgani kelgan xonimni surishtirdim. Uning xonalarini topish qiyin bo‘lmadi, ular markazda va yaxshi jihozlangan edi. Xizmatkor qiz meni hech qanday rasmiyatchiliksiz ichkariga kiritdi va men mehmonxonaga kirganimda Remington yozuv mashinkasi oldida o‘tirgan xonim yoqimli kutib olish tabassumi bilan sakrab o‘rnidan turdi. Lekin mening begona ekanimni ko‘rgach, yuzi tushib ketdi va u yana o‘tirib, tashrifimning maqsadini so‘radi.

Missis Layons qoldirgan birinchi taassurot nihoyatda go‘zallik edi. Uning ko‘zlari va sochlari bir xil to‘q jigarrang tusda edi, yonoqlari esa ancha sepkilli bo‘lsa-da, qoramag‘izlarga xos nafis tarovat, oltingugurt rangli atirgulning qalbida yashiringan nozik pushti rang bilan qizargan edi. Takror aytamanki, birinchi taassurot hayrat edi. Lekin ikkinchisi tanqid edi. Yuzda qandaydir nozik bir noto‘g‘rilik bor edi — ifodada qandaydir qo‘pollik, ehtimol, ko‘zda qandaydir qattiqlik, labda uning mukammal go‘zalligini buzadigan qandaydir bo‘shlik. Lekin bular, albatta, keyingi o‘ylar. O‘sha lahzada men shunchaki juda chiroyli ayolning huzurida ekanimni va u mendan tashrifim sabablarini so‘rayotganini anglardim. O‘sha lahzagacha vazifam qanchalik nozik ekanini to‘liq tushunmagan edim.

— Otangizni tanish baxtiga egaman, — dedim men.

Bu noqulay boshlanish edi va xonim buni menga his ettirdi.

— Otam bilan mening o‘rtamda umumiy hech narsa yo‘q, — dedi u. — Men unga hech narsa qarzdor emasman va uning do‘stlari mening do‘stlarim emas. Agar marhum ser Charlz Baskervil va boshqa ba’zi mehribon qalblar bo‘lmaganida, otamning parvo qilganicha ochlikdan o‘lishim mumkin edi.

— Men sizni marhum ser Charlz Baskervil haqida ko‘rgani keldim.

Xonimning yuzidagi sepkillar birdan bo‘rtib chiqdi.

— U haqda sizga nima ayta olaman? — so‘radi u va barmoqlari yozuv mashinkasining tugmalari ustida asabiy o‘ynadi.

— Siz uni tanirdingiz, shunday emasmi?

— Men uning mehribonligidan juda qarzdor ekanimni allaqachon aytdim. Agar o‘zimni ta’minlay olayotgan bo‘lsam, bu ko‘p jihatdan uning baxtsiz ahvolimga ko‘rsatgan qiziqishi tufaylidir.

— U bilan yozishib turganmisiz?

Xonim jigarrang ko‘zlarida g‘azabli yaltiroq bilan tezda boshini ko‘tardi.

— Bu savollarning maqsadi nima? — so‘radi u keskin ohangda.

— Maqsad — jamoatchilik janjalining oldini olish. Masala bizning nazoratimizdan chiqib ketgandan ko‘ra, ularni shu yerda so‘raganim yaxshiroq.

U jim qoldi va yuzi hali ham juda rangpar edi. Nihoyat u xatti-harakatida qandaydir beparvo va qaysar bir narsa bilan boshini ko‘tardi.

— Xo‘p, javob beraman, — dedi u. — Savollaringiz qanday?

— Ser Charlz bilan yozishganmisiz?

— Albatta, uning nozikligi va saxiyligiga minnatdorchilik bildirish uchun unga bir-ikki marta xat yozganman.

— O‘sha xatlarning sanalari sizda bormi?

— Yo‘q.

— U bilan hech uchrashganmisiz?

— Ha, bir-ikki marta, u Kum-Treysiga kelganida. U juda kamgap odam edi va yaxshilikni yashirincha qilishni afzal ko‘rardi.

— Lekin agar uni bunchalik kam ko‘rgan va unga bunchalik kam yozgan bo‘lsangiz, siz aytganingizdek, sizga yordam bera oladigan darajada ishlaringiz haqida qayerdan bilardi?

U qiyinchiligimni g‘oyat tayyorlik bilan qarshi oldi.

— Mening qayg‘uli tarixim haqida biladigan va menga yordam berish uchun birlashgan bir nechta janoblar bor edi. Ulardan biri ser Charlzning qo‘shnisi va yaqin do‘sti mister Steplton edi. U nihoyatda mehribon edi va ser Charlz mening ahvolim haqida u orqali bildi.

Men ser Charlz Baskervil bir necha bor Stepltonni o‘z xayr-ehsonlarini tarqatuvchi qilib tayinlaganini allaqachon bilardim, shuning uchun xonimning bayonoti haqiqat izini ko‘tarardi.

— Hech qachon ser Charlzga u bilan uchrashishni so‘rab xat yozganmisiz? — davom etdim men.

Missis Layons yana g‘azabdan qizarib ketdi.

— Rostdan ham, ser, bu juda g‘alati savol.

— Afsusdaman, xonim, lekin uni takrorlashim kerak.

— Unda javob beraman: albatta yo‘q.

— Hatto ser Charlz vafot etgan kunning o‘zida hammi?

Qizillik bir lahzada so‘ndi va oldimda o‘likdek yuz paydo bo‘ldi. Uning quruq lablari men eshitishdan ko‘ra ko‘rgan «Yo‘q»ni ayta olmadi.

— Albatta, xotirangiz sizni aldayapti, — dedim men. — Men hatto xatingizdan bir parchani keltira olaman. U shunday edi: «Iltimos, iltimos, janob bo‘lganingiz uchun bu xatni yoqib yuboring va soat o‘nda darvoza oldida bo‘ling.»

Men u hushidan ketdi deb o‘yladim, lekin u katta kuch bilan o‘zini o‘nglab oldi.

— Dunyoda janob degan narsa yo‘qmi? — hansiradi u.

— Siz ser Charlzga nohaqlik qilyapsiz. U xatni yoqib yubordi. Lekin ba’zan xat yoqilgan bo‘lsa ham o‘qilishi mumkin. Endi uni yozganingizni tan olasizmi?

— Ha, men yozdim, — deb xitob qildi u, qalbini so‘zlar oqimiga to‘kib. — Men yozdim. Nega inkor etishim kerak? Undan uyalishim uchun hech qanday sabab yo‘q. Men undan yordam so‘ramoqchi edim. Agar u bilan uchrashsam, uning yordamini qo‘lga kirita olaman deb ishonardim, shuning uchun undan men bilan uchrashishini so‘radim.

— Lekin nega bunday soatda?

— Chunki uning ertasi kuni Londonga ketishini va oylab uzoqda bo‘lishi mumkinligini endigina bilgan edim. U yerga ertaroq bora olmasligim uchun sabablar bor edi.

— Lekin nega uyga tashrif o‘rniga bog‘da uchrashuv?

— Sizningcha, ayol bunday soatda bo‘ydoq erkakning uyiga yolg‘iz bora oladimi?

— Xo‘sh, u yerga borganingizda nima bo‘ldi?

— Men hech qachon bormadim.

— Missis Layons!

— Yo‘q, sizga muqaddas deb bilgan hamma narsam bilan qasam ichaman. Men hech qachon bormadim. Borishimga to‘sqinlik qiladigan bir narsa aralashdi.

— U nima edi?

— Bu shaxsiy masala. Uni ayta olmayman.

— Demak, siz ser Charlz bilan u o‘lim topgan aynan o‘sha soat va joyda uchrashuv belgilaganingizni tan olasiz, lekin uchrashuvga borganingizni inkor qilasiz.

— Haqiqat shu.

Men uni qayta-qayta so‘roq qildim, lekin bu nuqtadan nariga hech qachon o‘ta olmadim.

— Missis Layons, — dedim men bu uzoq va natijasiz suhbatdan so‘ng o‘rnimdan turar ekanman, — bilgan hamma narsangizni mutlaqo ochiq aytmaslik bilan juda katta mas’uliyatni zimmangizga olyapsiz va o‘zingizni juda noto‘g‘ri ahvolga solyapsiz. Agar politsiya yordamiga murojaat qilishimga to‘g‘ri kelsa, qanchalik jiddiy obro‘ga putur yetkazilganingizni ko‘rasiz. Agar sizning ahvolingiz begunoh bo‘lsa, nega birinchi navbatda o‘sha sanada ser Charlzga xat yozganingizni inkor qildingiz?

— Chunki bundan qandaydir noto‘g‘ri xulosa chiqarilishi va o‘zimni janjal ichida topishim mumkinligidan qo‘rqdim.

— Va nega ser Charlz xatingizni yo‘q qilishini bunchalik qattiq talab qildingiz?

— Agar xatni o‘qigan bo‘lsangiz, bilasiz.

— Xatning hammasini o‘qiganimni aytmadim.

— Siz undan bir qismini keltirdingiz.

— Men qo‘shimchani keltirdim. Aytganimdek, xat yoqilgan edi va hammasi o‘qilmasdi. Sizdan yana bir bor so‘rayman: ser Charlz vafot etgan kuni olgan bu xatni yo‘q qilishini nega bunchalik qattiq talab qildingiz?

— Masala juda shaxsiy.

— Jamoatchilik tergovidan qochishingiz uchun yana bir sabab.

— Unda sizga aytaman. Agar mening baxtsiz tarixim haqida biror narsa eshitgan bo‘lsangiz, bilasizki, men shoshilinch turmush qurdim va bundan afsuslanishimga sabab bo‘ldi.

— Shuncha narsani eshitdim.

— Mening hayotim men nafratlanadigan erning tinimsiz ta’qibidan iborat bo‘ldi. Qonun uning tomonida va har kuni u meni u bilan yashashga majbur qilishi mumkinligi ehtimoliga duch kelaman. Ser Charlzga bu xatni yozgan paytimda, agar ba’zi xarajatlar qoplansa, ozodligimni qaytarib olish imkoniyati borligini bildim. Bu men uchun hamma narsa edi — xotirjamlik, baxt, o‘zimga hurmat — hamma narsa. Ser Charlzning saxiyligini bilardim va agar u hikoyani mening o‘z og‘zimdan eshitsa, menga yordam beradi deb o‘yladim.

— Unda qanday qilib bormadingiz?

— Chunki o‘rtada boshqa manbadan yordam oldim.

— Unda nega ser Charlzga xat yozib, buni tushuntirmadingiz?

— Agar ertasi kuni ertalab gazetada uning o‘limi haqida o‘qimaganimda, shunday qilgan bo‘lardim.

Ayolning hikoyasi izchil edi va barcha savollarim uni silkita olmadi. Men uni faqat fojia paytida yoki o‘sha atrofda u haqiqatan ham eriga qarshi ajrashish ishini qo‘zg‘atgan-qo‘zg‘atmaganini aniqlash orqali tekshira olardim.

Agar u haqiqatan ham Baskervil-Xollga borgan bo‘lsa, bormaganini aytishga jur’at etishi ehtimoldan yiroq edi, chunki uni u yerga olib borish uchun arava kerak bo‘lardi va u erta tonggacha Kum-Treysiga qaytib kela olmasdi. Bunday sayrni sir saqlab bo‘lmasdi. Shuning uchun u haqiqatni, yoki hech bo‘lmasa haqiqatning bir qismini aytayotgan bo‘lishi ehtimoli katta edi. Men dovdirab va ruhim tushib chiqib ketdim. Yana bir bor vazifamning maqsadiga yetishga urinayotgan har bir yo‘l bo‘ylab qurilgandek tuyulgan o‘sha berk devorga urildim. Shunga qaramay, xonimning yuzi va xatti-harakati haqida qanchalik ko‘p o‘ylasam, mendan nimadir yashirilayotganini shunchalik ko‘proq his qilardim. Nega u bunchalik oqarib ketdi? Nega har bir e’tirofga undan majburan olinmaguncha qarshilik ko‘rsatdi? Nega fojia paytida bunchalik og‘zini yumib yurdi? Albatta, bularning hammasining izohi u menga ishontirmoqchi bo‘lganidek begunoh bo‘lishi mumkin emas edi. Hozircha men bu yo‘nalishda davom eta olmasdim va botqoqlikdagi tosh kulbalar orasidan qidirilishi kerak bo‘lgan o‘sha boshqa izga qaytishim kerak edi.

Bu esa juda noaniq yo‘nalish edi. Men buni qaytib kelayotganimda, tepalikdan tepalikka qadimgi odamlarning izlari ko‘rinayotganini payqaganimda angladim. Berrimorning yagona ishorasi begona bu tashlandiq kulbalardan birida yashashi edi va ulardan yuzlabtasi botqoqlikning bo‘yi va eni bo‘ylab tarqalib yotibdi. Lekin mening yo‘lboshchim sifatida o‘z tajribam bor edi, chunki u menga odamning o‘zini Qora cho‘qqi tepasida turganini ko‘rsatgan edi. Demak, qidiruvimning markazi o‘sha yer bo‘lishi kerak edi. U yerdan boshlab, to‘g‘risiga duch kelgunimcha botqoqlikdagi har bir kulbani tekshirishim kerak edi. Agar bu odam uning ichida bo‘lsa, kim ekanini va nega bizni bunchalik uzoq vaqt kuzatganini, kerak bo‘lsa revolverim nayzasi ostida, uning o‘z og‘zidan bilib olardim. U Rijent-stritning olomonida bizdan sirg‘alib ketishi mumkin edi, lekin kimsasiz botqoqlikda buni qilish unga qiyin bo‘lardi. Boshqa tomondan, agar kulbani topsam-u, uning egasi ichida bo‘lmasa, nazorat qanchalik uzoq bo‘lmasin, u qaytguncha o‘sha yerda qolishim kerak edi. Xolms uni Londonda qo‘ldan chiqargan edi. Ustozim muvaffaqiyatsizlikka uchragan joyda uni qo‘lga tushira olsam, bu men uchun haqiqiy g‘alaba bo‘lardi.

Bu tergovda omad bizga qayta-qayta qarshi chiqqan edi, lekin endi nihoyat u menga yordamga keldi. Va omad xabarchisi men ketayotgan katta yo‘lga ochiladigan bog‘ darvozasi tashqarisida kulrang bakenbardli va qizil yuzli holda turgan mister Franklenddan boshqa hech kim emas edi.

— Xayrli kun, doktor Uotson, — deb qichqirdi u odatdagidan bo‘lmagan xushchaqchaqlik bilan, — otlaringizga albatta dam berib, bir qadah sharob ichish va meni tabriklash uchun kirishingiz kerak.

Uning qiziga qanday munosabatda bo‘lgani haqida eshitganlarimdan keyin unga bo‘lgan his-tuyg‘ularim do‘stona bo‘lishdan juda yiroq edi, lekin men Perkins va aravani uyga yuborishni istardim va imkoniyat yaxshi edi. Aravadan tushdim va ser Genriga kechki ovqatga yetib boradigan qilib piyoda borishimni aytib xabar yubordim. Keyin Franklendning ortidan uning ovqatxonasiga kirdim.

— Bu men uchun ulug‘ kun, ser — hayotimning qizil harflar bilan yozilgan kunlaridan biri, — deb xitob qildi u ko‘p kikirlab. — Ikki tomonlama g‘alabaga erishdim. Bu yerlarda qonun — bu qonun ekanini va bu yerda unga murojaat qilishdan qo‘rqmaydigan odam borligini ularga o‘rgatmoqchiman. Keksa Midltonning bog‘ining qoq o‘rtasidan, ser, uning o‘z old eshigidan yuz yard naridan to‘ppa-to‘g‘ri o‘tadigan o‘tish huquqini qo‘lga kiritdim. Bunga nima deysiz? Bu katta boylarga oddiy odamlarning huquqlarini oyoq osti qila olmasliklarini o‘rgatamiz, la’nati! Va Fernvorti aholisi piknik qiladigan o‘rmonni yopdim. Bu la’nati odamlar mulk huquqi degan narsa yo‘q va qog‘ozlari va shishalari bilan xohlagan joyiga to‘planishlari mumkin deb o‘ylashadi. Ikkala ish ham hal bo‘ldi, doktor Uotson, ikkalasi ham mening foydamga. Ser Jon Morlendni o‘z quyonxonasida ov qilgani uchun ruxsatsiz kirganlikda sudga berganimdan beri bunday kunni boshdan kechirmagan edim.

— Buni qanday qildingiz, axir?

— Kitoblardan qarang, ser. O‘qishga arziydi — Franklend Morlendga qarshi, Qirolicha sudi. Bu menga ikki yuz funtga tushdi, lekin hukmni oldim.

— Bu sizga biror foyda keltirdimi?

— Hech qanday, ser, hech qanday. Faxr bilan aytaman, bu ishda hech qanday manfaatim yo‘q edi. Men butunlay jamoat burchi tuyg‘usidan harakat qilaman. Masalan, Fernvorti aholisi bugun kechqurun mening qo‘g‘irchog‘imni yoqishiga hech shubham yo‘q. Oxirgi marta ular buni qilganda politsiyaga bu sharmandali namoyishlarni to‘xtatish kerakligini aytdim. Graflik politsiyasi sharmandali ahvolda, ser, va u menga haqli bo‘lgan himoyani bermadi. Franklend Qirolichaga qarshi ishi bu masalani jamoatchilik e’tiboriga havola qiladi. Men ularga menga bo‘lgan munosabatlaridan afsuslanishlarini aytgan edim va so‘zlarim allaqachon to‘g‘ri chiqdi.

— Qanday qilib? — so‘radim men.

Chol juda bilag‘on qiyofa oldi.

— Chunki men ularga bilish uchun jon berayotgan narsani ayta olardim; lekin hech narsa meni bu muttahamlarga biror tarzda yordam berishga undamaydi.

Men uning g‘iybatidan qutulish uchun biror bahona izlayotgan edim, lekin endi undan ko‘proq eshitishni istay boshladim. Men bu keksa gunohkorning teskari tabiatini yetarlicha ko‘rgan edimki, har qanday kuchli qiziqish belgisi uning sirlarini aytishini to‘xtatishning eng ishonchli yo‘li ekanini tushunardim.

— Qandaydir brakonerlik ishi bo‘lsa kerak? — dedim men befarq ohangda.

— Ha-ha, bolam, bundan ancha muhimroq masala! Botqoqlikdagi mahbus haqida nima deysiz?

Men tikilib qoldim.

— U qayerda ekanini bilasiz demoqchi emassiz-ku? — dedim men.

— Aynan qayerda ekanini bilmasligim mumkin, lekin politsiyaga uni qo‘lga olishda yordam bera olishimga juda aminman. O‘sha odamni ushlashning yo‘li u ovqatni qayerdan olishini bilish va shu orqali unga yetib borish ekani hech xayolingizga kelmaganmi?

U albatta haqiqatga noqulay darajada yaqinlashib borayotganga o‘xshardi.

— Shubhasiz, — dedim men, — lekin uning botqoqlikning biror joyida ekanini qayerdan bilasiz?

— Bilaman, chunki unga ovqat olib boradigan xabarchini o‘z ko‘zim bilan ko‘rdim.

Yuragim Berrimor uchun siqilib ketdi. Bu kinachi qari ishbilarmonning qo‘lida bo‘lish jiddiy narsa edi. Lekin uning keyingi gapi xayolimdan og‘irlikni oldi.

— Uning ovqatini bir bola olib borishini eshitib hayron qolasiz. Men uni har kuni tomdagi teleskopim orqali ko‘raman. U bir xil soatda bir xil so‘qmoq bo‘ylab o‘tadi, mahbusdan boshqa kimga borishi mumkin?

Mana bu haqiqiy omad! Shunga qaramay, men barcha qiziqish belgilarini bostirdim. Bola! Berrimor bizning noma’lum odamimizni bir bola ta’minlab turishini aytgan edi. Franklend qoqilgan iz mahbusniki emas, balki uniki edi. Agar uning bilganlarini olsam, bu meni uzoq va charchatuvchi ovdan qutqarishi mumkin edi. Lekin ishonchsizlik va befarqlik aniq mening eng kuchli kartalarim edi.

— Menimcha, bu otasining tushligini olib borayotgan botqoqlik cho‘ponlaridan birining o‘g‘li bo‘lishi ehtimoli ancha katta.

Eng kichik qarshilik ko‘rinishi bu qari zolimdan olov chiqardi. Uning ko‘zlari menga yovuzlik bilan qaradi va kulrang bakenbardlari g‘azablangan mushuknikidek hurpaydi.

— Shundaymi, ser! — dedi u keng cho‘zilgan botqoqlikka ishora qilib. — Ana u yerdagi Qora cho‘qqini ko‘ryapsizmi? Xo‘sh, uning ortidagi ustida tikanli buta bor past tepalikni ko‘ryapsizmi? Bu butun botqoqlikning eng toshloq qismi. Cho‘ponning qo‘nim topishi mumkin bo‘lgan joymi u? Sizning taklifingiz, ser, g‘oyat bema’ni.

Men barcha faktlarni bilmasdan gapirganimni muloyimlik bilan aytdim. Itoatkorligim unga yoqdi va uni yana sirlar aytishga undadi.

— Ishonchingiz komil bo‘lsin, ser, men biror fikrga kelishdan oldin juda yaxshi asoslarim bo‘ladi. Men bolani tugunchasi bilan qayta-qayta ko‘rganman. Har kuni, ba’zan kuniga ikki marta, men... lekin bir lahza to‘xtang, doktor Uotson. Ko‘zlarim meni aldayaptimi yoki ayni damda o‘sha yonbag‘irda nimadir qimirlayaptimi?

U bir necha mil uzoqda edi, lekin men xira yashil va kulrang fonda kichik qora nuqtani aniq ko‘ra oldim.

— Yuring, ser, yuring! — deb qichqirdi Franklend yuqoriga yugurib. — O‘z ko‘zingiz bilan ko‘rasiz va o‘zingiz hukm qilasiz.

Uch oyoqli tagkursiga o‘rnatilgan dahshatli asbob — teleskop uyning tekis qo‘rg‘oshin tomida turardi. Franklend ko‘zini unga qo‘ydi va mamnunlik bilan xitob qildi.

— Tez, doktor Uotson, tez, u tepalikdan oshib o‘tmasidan!

U o‘sha yerda edi, shubhasiz: yelkasida kichik tugunchasi bilan tepalikka sekin tirmashib chiqayotgan kichkina shumtaka. U tepaga yetganida, men pala-partish, qo‘pol qiyofani bir lahza sovuq moviy osmonga qarshi ko‘rdim. U ta’qibdan qo‘rqadigan odamdek yashirin va ehtiyotkor nigoh bilan atrofiga qaradi. Keyin tepalik ortida g‘oyib bo‘ldi.

— Xo‘sh! Haqmanmi?

— Albatta, qandaydir yashirin topshirig‘i borga o‘xshaydigan bola bor.

— Va topshiriq nima ekanini hatto graflik politsiyachisi ham taxmin qila oladi. Lekin ular mendan bir og‘iz ham eshitmaydi, sizni ham sir saqlashga majbur qilaman, doktor Uotson. Bir og‘iz ham! Tushundingizmi!

— Xohlaganingizdek.

— Ular menga sharmandali munosabatda bo‘lishdi — sharmandali. Franklend Qirolichaga qarshi ishida faktlar oshkor bo‘lganda, mamlakat bo‘ylab g‘azab to‘lqini o‘tadi deb o‘ylashga jur’at etaman. Hech narsa meni politsiyaga biror tarzda yordam berishga undamaydi. Ularning parvo qilganicha bu muttahamlar gulxanda mening qo‘g‘irchog‘im o‘rniga o‘zimni yoqishlari mumkin edi. Ketmayapsiz-ku! Bu ulug‘ voqea sharafiga grafinni bo‘shatishga yordam berasiz!

Lekin men uning barcha iltimoslariga qarshi turdim va uni men bilan uygacha piyoda borish niyatidan qaytarishga muvaffaq bo‘ldim. Uning ko‘zi menda ekan, yo‘ldan yurdim, keyin botqoqlik bo‘ylab burilib, bola g‘oyib bo‘lgan toshloq tepalik tomon yo‘l oldim. Hamma narsa mening foydamga ishlayotgan edi va men taqdir yo‘limga tashlagan imkoniyatni g‘ayrat yoki sabr-toqat yetishmasligi tufayli qo‘ldan chiqarmasligimga qasam ichdim.

Tepalik cho‘qqisiga yetganimda quyosh allaqachon botib borardi va ostimdagi uzun yonbag‘irlarning bir tomoni oltin-yashil, boshqa tomoni kulrang soya edi. Eng uzoq ufq chizig‘ida past tuman yotar, undan Belliver va Viksen-Torning fantastik shakllari bo‘rtib chiqib turardi. Keng kenglik ustida hech qanday ovoz va hech qanday harakat yo‘q edi. Bitta katta kulrang qush, chag‘alay yoki balchiqchi, moviy osmonda baland suzib yurardi. U va men osmonning ulkan gumbazi va uning ostidagi sahro o‘rtasidagi yagona tirik mavjudotlardek edik. Taqir manzara, yolg‘izlik tuyg‘usi va vazifamning sirli va shoshilinchligi — bularning hammasi yuragimga sovuq soldi. Bola hech qayerda ko‘rinmasdi. Lekin pastda, tepaliklar yorig‘ida eski tosh kulbalardan iborat doira bor edi va ularning o‘rtasida ob-havodan himoya qiladigan darajada tomi saqlanib qolgan bittasi bor edi. Uni ko‘rganimda yuragim ichimda sakrab ketdi. Bu begona yashiringan in bo‘lishi kerak. Nihoyat oyog‘im uning yashirinish joyining ostonasida edi — uning siri qo‘limda edi.

Men kulbaga, Steplton tayyor to‘ri bilan qo‘ngan kapalakka yaqinlashgandek ehtiyotkorlik bilan yaqinlashar ekanman, bu joy haqiqatan ham turar joy sifatida ishlatilganiga ishonch hosil qildim. Xarsanglar orasidagi noaniq so‘qmoq eshik vazifasini bajaradigan vayron bo‘lgan teshikka olib borardi. Ichkarida hammasi jim edi. Noma’lum odam o‘sha yerda yashirinib turgan bo‘lishi mumkin edi yoki botqoqlikda aylanib yurgan bo‘lishi mumkin edi. Sarguzasht tuyg‘usidan asablarim jimirlardi. Sigaretimni tashlab, qo‘limni revolverimning dastasiga qisdim va eshikka tez yurib, ichkariga qaradim. Joy bo‘sh edi.

Lekin noto‘g‘ri izga tushmaganimga oid yetarli belgilar bor edi. Bu odam yashaydigan joy albatta shu edi. Bir paytlar neolit davri odami uxlagan o‘sha tosh taxta ustida yomg‘irpo‘shga o‘ralgan bir nechta adyol yotardi. Qo‘pol o‘choqda olov kuli uyulgan edi. Uning yonida bir nechta oshxona idishlari va yarmigacha suv to‘la chelak turardi. Bir uyum bo‘sh konserva qutilari joy bir muncha vaqtdan beri band ekanini ko‘rsatardi va ko‘zlarim chipor yorug‘likka o‘rganib qolgach, burchakda tunuka krujka va yarmi to‘la ichimlik shishasini ko‘rdim. Kulbaning o‘rtasida tekis tosh stol vazifasini bajarar, uning ustida esa kichik mato tugunchasi turardi — shubhasiz, men teleskop orqali bolaning yelkasida ko‘rgan o‘sha tugun. Unda bir bo‘lak non, til konservasi va ikki quti konservalangan shaftoli bor edi. Uni ko‘rib chiqib, yana joyiga qo‘yayotganimda, uning ostida yozuvi bor qog‘oz varag‘i yotganini ko‘rib, yuragim sakrab ketdi. Uni ko‘tardim va qalam bilan qo‘pol chizilgan quyidagi so‘zlarni o‘qidim: «Doktor Uotson Kum-Treysiga ketdi.»

Bir daqiqa qo‘limda qog‘oz bilan bu qisqa xabarning ma’nosi haqida o‘ylab turdim. Demak, bu yashirin odam ser Genrini emas, meni kuzatayotgan ekan. U meni o‘zi kuzatmagan, lekin izimga agent — ehtimol, o‘sha bolani — qo‘ygan va bu uning hisoboti edi. Ehtimol, botqoqlikka kelganimdan beri kuzatilmagan va xabar qilinmagan bironta qadam ham qo‘ymagandirman. Doim ko‘rinmas kuch, cheksiz mahorat va nozik bilan atrofimizga tortilgan ingichka to‘r tuyg‘usi bor edi, u bizni shunchalik yengil ushlab turardiki, odam faqat qandaydir hal qiluvchi lahzadagina haqiqatan ham uning to‘rlariga o‘ralib qolganini anglardi.

Agar bitta hisobot bo‘lsa, boshqalari ham bo‘lishi mumkin edi, shuning uchun ularni qidirib kulba atrofiga qaradim. Lekin bunday narsaning hech qanday izi yo‘q edi, bu g‘alati joyda yashaydigan odamning xarakteri yoki niyatlarini ko‘rsatishi mumkin bo‘lgan hech qanday belgi ham topa olmadim, faqat u spartancha odatlarga ega va hayot qulayliklariga kam e’tibor berishi kerakligi aniq edi. Kuchli yomg‘irlarni o‘ylab, ochiq tomga qaraganimda, uni bu noqulay maskanda ushlab turgan maqsad qanchalik kuchli va o‘zgarmas bo‘lishi kerakligini tushundim. U bizning yovuz dushmanimizmi yoki tasodifan bizning qo‘riqchi farishtamizmi? Bilmagunimcha kulbadan ketmasligimga qasam ichdim.

Tashqarida quyosh pastga botib borar, g‘arb esa qirmizi va oltin bilan yonardi. Uning aksi katta Grimpen botqog‘i o‘rtasida yotgan uzoq ko‘lmaklardan qizg‘ish dog‘lar bo‘lib qaytardi. Ana Baskervil-Xollning ikki minorasi, ana Grimpen qishlog‘ini belgilagan uzoqdagi tutun dog‘i. Ikkalasining o‘rtasida, tepalik ortida Stepltonlarning uyi edi. Oltin oqshom yorug‘ida hamma narsa shirin, yumshoq va osoyishta edi, lekin men ularga qarar ekanman, qalbim tabiatning osoyishtaligidan hech narsa olmay, har lahza yaqinlashib kelayotgan o‘sha uchrashuvning noaniqligi va dahshatidan titrardi. Asablarim jimirlagan, lekin qat’iy maqsad bilan kulbaning qorong‘i burchagida o‘tirdim va uning egasining kelishini g‘amgin sabr bilan kutdim.

Va nihoyat uni eshitdim. Uzoqdan botinkaning toshga urilgan keskin tiqillashi keldi. Keyin yana bittasi va yana bittasi, tobora yaqinlashib. Men eng qorong‘i burchakka qisildim va begonani biroz ko‘rish imkoniga ega bo‘lgunimcha o‘zimni ko‘rsatmaslikka qaror qilib, cho‘ntagimdagi to‘pponchaning tepkisini ko‘tardim. Uzoq to‘xtam bo‘ldi, bu uning to‘xtaganini ko‘rsatardi. Keyin yana bir bor qadam tovushlari yaqinlashdi va kulbaning teshigiga soya tushdi.

— Ajoyib oqshom, aziz Uotson, — dedi juda tanish ovoz. — Menimcha, sizga ichkaridan ko‘ra tashqarida qulayroq bo‘ladi.$kitap$, 2171) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 11, $kitap$12. Botqoqlikdagi o‘lim$kitap$, $kitap$Bir-ikki lahza nafasim qaytib, quloqlarimga zo‘rg‘a ishonib o‘tirdim. Keyin hushim va ovozim menga qaytdi, ezuvchi mas’uliyat yuki bir lahzada qalbimdan ko‘tarilgandek bo‘ldi. Bu sovuq, o‘tkir, kinoyali ovoz butun dunyoda faqat bitta odamga tegishli bo‘lishi mumkin edi.

— Xolms! — deb xitob qildim men. — Xolms!

— Chiqing, — dedi u, — va iltimos, revolverga ehtiyot bo‘ling.

Men qo‘pol peshtoq ostidan egilib chiqdim va u tashqarida bir tosh ustida o‘tirar, kulrang ko‘zlari hayratlangan yuzimga tushar ekan, xursandchilik bilan o‘ynardi. U ozg‘in va charchagan, lekin tetik va sergak edi, o‘tkir yuzi quyoshda bronza rangiga kirgan va shamolda dag‘allashgan edi. Tvid kostyumi va mato kepkasida u botqoqlikdagi har qanday sayyohga o‘xshardi va o‘zining xususiyatlaridan biri bo‘lgan o‘sha mushuksimon shaxsiy ozodalikka bo‘lgan muhabbati bilan iyagi xuddi Beyker-stritdagidek silliq, ko‘ylagi esa benuqson bo‘lishiga erishgan edi.

— Hayotimda birovni ko‘rganimga hech qachon bunchalik xursand bo‘lmaganman, — dedim men uning qo‘lini siqar ekanman.

— Yoki bunchalik hayron, a?

— Xo‘sh, buni tan olishim kerak.

— Hayrat faqat bir tomonda emas edi, sizni ishontirib aytaman. Eshikdan yigirma qadam masofaga kelgunimcha vaqti-vaqti bilan foydalanadigan panohimni topganingizdan, ayniqsa uning ichida ekaningizdan hech qanday xabarim yo‘q edi.

— Oyoq izimdan, shekilli?

— Yo‘q, Uotson, qo‘rqamanki, dunyodagi barcha oyoq izlari orasida siznikini taniyman deb kafolat bera olmayman. Agar meni jiddiy aldamoqchi bo‘lsangiz, tamaki sotuvchingizni o‘zgartirishingiz kerak; chunki «Bredli, Oksford-strit» deb belgilangan sigaret qoldig‘ini ko‘rganimda do‘stim Uotson yaqin atrofda ekanini bilaman. Uni ana u yerda, so‘qmoq yonida ko‘rasiz. Shubhasiz, siz uni bo‘sh kulbaga bostirib kirgan o‘sha hal qiluvchi lahzada tashladingiz.

— Aynan.

— Men ham shunday o‘yladim — va sizning qoyil qolarli qat’iyatingizni bilganim uchun, qo‘lingiz yetadigan joyda qurol bilan pistirmada o‘tirib, egasining qaytishini kutayotganingizga amin edim. Demak, siz haqiqatan ham jinoyatchi men deb o‘yladingizmi?

— Kim ekaningizni bilmasdim, lekin bilib olishga qaror qilgan edim.

— Ajoyib, Uotson! Joyimni qanday aniqladingiz? Ehtimol, mahbus ovi kechasi, men oyning ortimdan chiqishiga yo‘l qo‘yadigan darajada ehtiyotsizlik qilganimda meni ko‘rgandirsiz?

— Ha, o‘shanda sizni ko‘rdim.

— Va, shubhasiz, bunga yetib kelguningizcha barcha kulbalarni qidirdingizmi?

— Yo‘q, bolangizni payqab qolishgan edi va bu menga qayerdan qidirishni ko‘rsatdi.

— Teleskopli keksa janob, shubhasiz. Linzada yaltiragan yorug‘likni birinchi ko‘rganimda tushuna olmagan edim.

U o‘rnidan turib, kulbaga mo‘raladi.

— Ha, ko‘rib turibmanki, Kartrayt biroz oziq-ovqat olib kelibdi. Bu qanday qog‘oz? Demak, Kum-Treysida bo‘ldingizmi?

— Ha.

— Missis Lora Layonsni ko‘rgani-mi?

— Aynan.

— Barakalla! Tadqiqotlarimiz, aftidan, parallel yo‘llarda ketayotgan ekan va natijalarimizni birlashtirsak, ish haqida ancha to‘liq bilimga ega bo‘lamiz deb kutaman.

— Xo‘sh, bu yerda ekaningizdan chin dildan xursandman, chunki rostdan ham mas’uliyat ham, sir ham asablarim uchun haddan tashqari bo‘lib borayotgan edi. Lekin mo‘‘jiza nomi bilan, bu yerga qanday keldingiz va nima qilyapsiz? Men sizni Beyker-stritda o‘sha shantaj ishi bilan band deb o‘ylagan edim.

— Men sizning shunday o‘ylashingizni istagan edim.

— Demak, siz mendan foydalanasiz-u, lekin menga ishonmaysiz! — deb xitob qildim men biroz achchiqlik bilan. — Menimcha, sizdan yaxshiroq munosabatga loyiq edim, Xolms.

— Azizim, siz bu ishda ham, boshqa ko‘p ishlarda bo‘lganidek, men uchun bebaho bo‘ldingiz va agar sizga hiyla ishlatgandek ko‘ringan bo‘lsam, meni kechirishingizni so‘rayman. Aslida, men buni qisman sizning manfaatingiz uchun qildim va meni bu yerga kelib, masalani o‘zim tekshirishga undagan narsa siz duch kelayotgan xavfni anglashim edi. Agar ser Genri va siz bilan bo‘lganimda, nuqtai nazarim siznikiga o‘xshash bo‘lishiga ishonchim komil, va mening borligim juda xavfli raqiblarimizni ehtiyot bo‘lishga undardi. Holbuki hozir, agar qasrda yashaganimda mutlaqo qila olmaydigan tarzda aylanib yura oldim va bu ishda noma’lum omil bo‘lib qolyapman, hal qiluvchi lahzada butun og‘irligimni tashlashga tayyorman.

— Lekin nega meni qorong‘ilikda saqladingiz?

— Sizning bilishingiz bizga yordam bera olmasdi va, ehtimol, mening fosh bo‘lishimga olib kelishi mumkin edi. Siz menga nimadir aytmoqchi bo‘lardingiz yoki mehribonligingizdan menga biror qulaylik olib chiqardingiz va shunday qilib keraksiz xavfga yo‘l qo‘yilardi. Kartraytni o‘zim bilan olib keldim — chopar idorasidagi o‘sha kichkina bolani eslaysiz — va u mening oddiy ehtiyojlarimni ta’minladi: bir bo‘lak non va toza yoqa. Odamga bundan ortiq nima kerak? U menga juda chaqqon oyoqlar ustida qo‘shimcha bir juft ko‘z berdi va ikkalasi ham bebaho bo‘ldi.

— Unda barcha hisobotlarim behuda ketibdi-da!

Ularni qanday mehnat va g‘urur bilan tuzganimni eslar ekanman, ovozim titrardi.

Xolms cho‘ntagidan bir dasta qog‘oz chiqardi.

— Mana hisobotlaringiz, azizim, va sizni ishontirib aytamanki, juda yaxshi titkilangan. Men ajoyib tartib o‘rnatdim va ular yo‘lda faqat bir kunga kechikadi. Favqulodda qiyin ishda ko‘rsatgan g‘ayratingiz va aqlingiz uchun sizni juda tabriklashim kerak.

Menga nisbatan qo‘llanilgan aldovdan hali ham biroz ranjigan edim, lekin Xolmsning maqtovining iliqligi g‘azabimni xayolimdan haydab chiqardi. Yuragimda ham uning aytganlarida haq ekanini va uning botqoqlikda ekanini bilmasligim maqsadimiz uchun haqiqatan ham eng yaxshisi bo‘lganini his qildim.

— Shunisi yaxshiroq, — dedi u yuzimdan soyaning ko‘tarilganini ko‘rib. — Endi menga missis Lora Layonsga tashrifingiz natijasini aytib bering — siz uni ko‘rgani borganingizni taxmin qilish men uchun qiyin bo‘lmadi, chunki u Kum-Treysida bu masalada bizga foydali bo‘lishi mumkin bo‘lgan yagona odam ekanini allaqachon bilaman. Aslida, agar siz bugun bormaganingizda, ertaga men borishim ehtimoli juda katta edi.

Quyosh botgan va botqoqlik ustiga g‘ira-shira cho‘kayotgan edi. Havo sovigan edi va biz isinish uchun kulbaga kirdik. U yerda, g‘ira-shirada birga o‘tirib, Xolmsga xonim bilan suhbatimni aytib berdim. U shunchalik qiziqdiki, u qanoatlanguncha ba’zi qismlarini ikki marta takrorlashimga to‘g‘ri keldi.

— Bu juda muhim, — dedi u men tugatganimda. — Bu g‘oyat murakkab ishda men ko‘prik qura olmagan bo‘shliqni to‘ldiradi. Balki bilarsiz, bu xonim va Steplton ismli odam o‘rtasida yaqin munosabat bor.

— Yaqin munosabatdan xabarim yo‘q edi.

— Bu masalada hech qanday shubha bo‘lishi mumkin emas. Ular uchrashishadi, yozishishadi, ular o‘rtasida to‘liq kelishuv bor. Endi bu qo‘limizga juda kuchli qurol beradi. Agar men undan foydalanib, uning xotinini undan ajrata olsam edi...

— Uning xotininimi?

— Endi menga bergan hamma narsangiz evaziga sizga biroz ma’lumot beryapman. Bu yerda miss Steplton nomi bilan yurgan xonim aslida uning xotini.

— Yo Xudo, Xolms! Aytganingizga ishonchingiz komilmi? Qanday qilib u ser Genrining unga oshiq bo‘lishiga yo‘l qo‘ydi?

— Ser Genrining oshiq bo‘lishi ser Genridan boshqa hech kimga zarar yetkaza olmasdi. O‘zingiz kuzatganingizdek, u ser Genri unga sevgi izhor qilmasligi uchun alohida g‘amxo‘rlik qildi. Takror aytaman, xonim uning singlisi emas, xotini.

— Lekin nega bunday murakkab aldov?

— Chunki u xotini erkin ayol qiyofasida unga ancha foydaliroq bo‘lishini oldindan ko‘rgan edi.

Barcha aytilmagan instinktlarim, noaniq shubhalarim to‘satdan shakl oldi va tabiatshunosga qaratildi. Somon shlyapasi va kapalak to‘ri bilan o‘sha befarq, rangsiz odamda men qandaydir dahshatli narsani — cheksiz sabr va ayyorlikka ega, yuzi jilmaygan va yuragi qotil maxluqni ko‘rgandek bo‘ldim.

— Demak, bizning dushmanimiz u ekan — Londonda bizni kuzatgan u ekan-da?

— Men jumboqni shunday o‘qiyman.

— Ogohlantirish-chi — u ayoldan kelgan bo‘lishi kerak!

— Aynan.

Yarim ko‘rilgan, yarim taxmin qilingan qandaydir dahshatli yovuzlikning shakli meni shunchalik uzoq vaqt o‘rab olgan qorong‘ilik orqali bo‘rtib ko‘rindi.

— Lekin bunga ishonchingiz komilmi, Xolms? Ayol uning xotini ekanini qayerdan bilasiz?

— Chunki u siz bilan birinchi uchrashganida o‘zini unutib, sizga o‘z tarjimai holidan haqiqiy bir parcha aytib berdi va, aytishga jur’at etaman, o‘shandan beri bundan ko‘p marta afsuslangan. U bir paytlar Angliya shimolida maktab o‘qituvchisi bo‘lgan. O‘qituvchidan ko‘ra izini topish osonroq odam yo‘q. Bu kasbda bo‘lgan har qanday odamni aniqlash mumkin bo‘lgan o‘quv agentliklari bor. Kichik bir tekshiruv menga dahshatli sharoitda inqirozga uchragan maktab borligini va uning egasi bo‘lgan odam — ismi boshqacha edi — xotini bilan g‘oyib bo‘lganini ko‘rsatdi. Ta’riflar mos keldi. G‘oyib bo‘lgan odam entomologiyaga berilgan ekanini bilganimda, aniqlash yakunlandi.

Qorong‘ilik ko‘tarilayotgan edi, lekin ko‘p narsa hali soyalar ichida yashiringan edi.

— Agar bu ayol haqiqatan ham uning xotini bo‘lsa, missis Lora Layons qayerdan paydo bo‘ladi? — so‘radim men.

— Bu sizning tadqiqotlaringiz yorug‘lik tushirgan nuqtalardan biri. Xonim bilan suhbatingiz vaziyatni ancha oydinlashtirdi. Men u va uning eri o‘rtasida rejalashtirilgan ajrashuv haqida bilmasdim. Bu holda, Stepltonni uylanmagan erkak deb hisoblab, u, shubhasiz, uning xotini bo‘lishga umid qilgan.

— Haqiqatni bilganida-chi?

— Shunda biz xonimni foydali deb topishimiz mumkin. Ertaga uni ko‘rish — ikkalamiz ham — birinchi vazifamiz bo‘lishi kerak. Sizningcha, Uotson, mas’uliyatingizdan ancha uzoq vaqt ajralib qolmadingizmi? Sizning joyingiz Baskervil-Xollda bo‘lishi kerak.

So‘nggi qizil chiziqlar g‘arbda so‘ndi va tun botqoqlik ustiga cho‘kdi. Binafsha osmonda bir nechta xira yulduzlar yaltirardi.

— Oxirgi savol, Xolms, — dedim men o‘rnimdan turar ekanman. — Albatta, siz bilan mening o‘rtamda sirga hojat yo‘q. Bularning hammasi nimani anglatadi? U nimaga intilyapti?

Xolms javob berar ekan, ovozi pasaydi:

— Bu qotillik, Uotson — nafis, sovuqqon, puxta o‘ylangan qotillik. Mendan tafsilotlarni so‘ramang. Uning to‘rlari ser Genri atrofida qanday yopilayotgan bo‘lsa, mening to‘rlarim ham uning atrofida shunday yopilmoqda va sizning yordamingiz bilan u allaqachon deyarli mening qo‘limda. Bizga tahdid soladigan faqat bitta xavf bor. Bu u biz tayyor bo‘lmasimizdan oldin zarba berishi. Yana bir kun — ko‘pi bilan ikki kun — va mening ishim to‘liq bo‘ladi, lekin ungacha mas’uliyatingizdagi odamni mehribon ona kasal bolasini qo‘riqlaganidek qattiq qo‘riqlang. Bugungi vazifangiz o‘zini oqladi, shunga qaramay, deyarli uning yonidan ketmagan bo‘lishingizni istardim. Quloq soling!

Dahshatli chinqiriq — uzoq davom etgan dahshat va iztirob faryodi — botqoqlikning sukunatidan otilib chiqdi. O‘sha qo‘rqinchli faryod tomirlarimdagi qonni muzga aylantirdi.

— Oh, Xudoyim! — hansiradim men. — Bu nima? Bu nimani anglatadi?

Xolms sakrab turdi va men uning qorong‘i, sportchi qiyofasini kulba eshigida ko‘rdim, yelkalari bukchaygan, boshi oldinga cho‘zilgan, yuzi qorong‘ilikka tikilgan.

— Jim! — pichirladi u. — Jim!

Faryod shiddati tufayli baland bo‘lgan edi, lekin u soyali tekislikda qayerdandir uzoqdan yangragan edi. Endi u quloqlarimizga avvalgidan yaqinroq, balandroq, shoshilinchroq bo‘lib urildi.

— Qayerda? — pichirladi Xolms; va men uning ovozidagi titroqdan o‘sha temir odamning ham qalbigacha larzaga kelganini bildim. — Qayerda, Uotson?

— Ana u yerda, menimcha.

Qorong‘ilikka ishora qildim.

— Yo‘q, u yerda!

Yana iztirobli faryod sokin tun bo‘ylab har qachongidan balandroq va ancha yaqinroq yangradi. Va unga yangi ovoz qo‘shildi — chuqur, bo‘g‘iq gumburlash, ohangdor, lekin tahdidli, dengizning past, doimiy shovqinidek ko‘tarilib-pasayib.

— It! — deb qichqirdi Xolms. — Yuring, Uotson, yuring! Yo Xudo, agar kech qolgan bo‘lsak!

U botqoqlik bo‘ylab tez yugura boshlagan edi, men esa uning ortidan ergashdim. Lekin endi to‘ppa-to‘g‘ri oldimizdagi notekis yer orasidan qayerdandir oxirgi umidsiz chinqiriq, keyin esa bo‘g‘iq, og‘ir gursillash eshitildi. To‘xtab, quloq soldik. Shamolsiz tunning og‘ir sukunatini boshqa bironta ovoz buzmadi.

Men Xolmsning aqlini yo‘qotgan odamdek qo‘lini peshonasiga qo‘yganini ko‘rdim. U oyoqlarini yerga urdi.

— U bizni yengdi, Uotson. Kech qoldik.

— Yo‘q, yo‘q, bunday bo‘lishi mumkin emas!

— Qo‘limni tutib turganim uchun qanday ahmoq ekanman. Siz-chi, Uotson, mas’uliyatingizdagi odamni tashlab ketish nimaga olib kelishini ko‘ring! Lekin, osmonga qasamki, agar eng yomoni sodir bo‘lgan bo‘lsa, uning qasosini olamiz!

Biz qorong‘ilikda ko‘r-ko‘rona yugurdik, xarsanglarga urilib, tikanli butalar orasidan zo‘rlab o‘tib, tepaliklarga hansirab chiqib, yonbag‘irlardan yugurib tushib, doim o‘sha dahshatli ovozlar kelgan tomonga yo‘nalib. Har bir balandlikda Xolms ishtiyoq bilan atrofga qarardi, lekin botqoqlik ustida soyalar quyuq edi va uning g‘amgin yuzida hech narsa qimirlamasdi.

— Biror narsa ko‘ryapsizmi?

— Hech narsa.

— Lekin quloq soling, bu nima?

Quloqlarimizga past ingrash chalindi. Mana yana chapimizda! U tomonda qoyalar tizmasi toshlar sochilgan yonbag‘irga qaragan tik jarlik bilan tugardi. Uning tishli yuzida qandaydir qorong‘i, notekis narsa yoyilib yotardi. Biz unga qarab yugurganimizda noaniq qiyofa aniq shaklga kirdi. Bu yuztuban yerga cho‘zilgan odam edi, boshi dahshatli burchak ostida ostiga bukilgan, yelkalari yumaloqlangan va tanasi xuddi umbaloq oshayotgandek bukchaygan edi. Holati shunchalik g‘ayritabiiy ediki, men o‘sha lahzada o‘sha ingrash uning jon berishi bo‘lganini anglay olmadim. Biz engashgan qorong‘i jasaddan endi na pichirlash, na shitirlash ko‘tarilardi. Xolms qo‘lini uning ustiga qo‘ydi va dahshat xitobi bilan uni yana ko‘tardi. U chaqqan gugurtning yaltirashi uning qotgan qonli barmoqlariga va qurbonning ezilgan bosh suyagidan sekin kengayib borayotgan dahshatli ko‘lmakka tushdi. Va u yana bir narsaga tushdiki, bu yuragimizni siqib, holsizlantirdi — ser Genri Baskervilning jasadi!

Ikkalamizning ham o‘sha o‘ziga xos qizg‘ish tvid kostyumni unutishimiz mumkin emas edi — u Beyker-stritda uni birinchi ko‘rgan tongimizda kiygan aynan o‘sha kostyum edi. Uni bir lahza aniq ko‘rdik, keyin gugurt lipillab o‘chdi, xuddi umid qalbimizdan o‘chgani kabi. Xolms ingradi va uning yuzi qorong‘ilikda oppoq yaltiradi.

— Yirtqich! Yirtqich! — deb qichqirdim men mushtlarimni qisib. — Oh, Xolms, uni taqdiriga tashlab ketganim uchun o‘zimni hech qachon kechirmayman.

— Men sizdan ko‘ra ko‘proq aybdorman, Uotson. Ishimni yaxshi yaxlitlash va yakunlash uchun mijozimning hayotini qurbon qildim. Bu mening kasbimdagi eng katta zarba. Lekin qanday bilishim mumkin edi — qanday bilishim mumkin edi — u barcha ogohlantirishlarimga qaramay, botqoqlikda yolg‘iz hayotini xavf ostiga qo‘yishini?

— Uning qichqiriqlarini eshitdik — Xudoyim, o‘sha qichqiriqlar! — va shunga qaramay, uni qutqara olmadik! Uni o‘limga haydagan bu yirtqich it qayerda? U ayni damda bu qoyalar orasida yashiringan bo‘lishi mumkin. Steplton-chi, u qayerda? U bu ish uchun javob beradi.

— Beradi. Men buni ta’minlayman. Amaki ham, jiyan ham o‘ldirildi — biri g‘ayritabiiy deb o‘ylagan yirtqichni ko‘rishning o‘zidanoq qo‘rquvdan o‘ldi, ikkinchisi undan qochib qutulish uchun yovvoyi yugurishida o‘limga haydaldi. Lekin endi biz odam va yirtqich o‘rtasidagi bog‘liqlikni isbotlashimiz kerak. Eshitganlarimizdan tashqari, biz hatto ikkinchisining mavjudligiga ham qasam icha olmaymiz, chunki ser Genri aftidan yiqilishdan vafot etgan. Lekin, osmonga qasamki, u qanchalik ayyor bo‘lmasin, yana bir kun o‘tmasdan u mening qo‘limda bo‘ladi!

Biz uzoq va charchatuvchi mehnatlarimizni shunchalik achinarli yakunga olib kelgan bu to‘satdan va qaytarib bo‘lmas falokatdan ezilib, achchiq yuraklar bilan majaqlangan jasadning ikki tomonida turdik. Keyin oy chiqqanda biz bechora do‘stimiz qulagan qoyalar tepasiga chiqdik va cho‘qqidan yarim kumush, yarim qorong‘i soyali botqoqlikka qaradik. Uzoqda, millarcha narida, Grimpen tomonda yagona sariq yorug‘lik bir tekis yonardi. U faqat Stepltonlarning yolg‘iz maskanidan kelishi mumkin edi. Unga qarar ekanman, achchiq la’nat bilan mushtimni do‘ladim.

— Nega uni darhol ushlamaymiz?

— Bizning ishimiz to‘liq emas. U yigit oxirgi darajada ehtiyotkor va ayyor. Muhimi biz nimani bilishimiz emas, nimani isbotlay olishimiz. Agar bitta noto‘g‘ri qadam qo‘ysak, yaramas hali ham bizdan qochib ketishi mumkin.

— Nima qila olamiz?

— Ertaga qiladigan ishimiz ko‘p bo‘ladi. Bugun kechqurun faqat bechora do‘stimizga oxirgi xizmatlarni ado eta olamiz.

Birga tik yonbag‘irdan pastga tushib, kumushlangan toshlarga qarshi qop-qora va aniq ko‘rinib turgan jasadga yaqinlashdik. O‘sha burishgan a’zolarning iztirobi meni og‘riq tutqanog‘i bilan urdi va ko‘zlarimni yosh bilan xiralashtirdi.

— Yordam chaqirishimiz kerak, Xolms! Uni qasrgacha ko‘tarib bora olmaymiz. Yo Xudo, aqldan ozdingizmi?

U xitob qilib, jasad ustiga engashgan edi. Endi u raqsga tushar, kular va qo‘limni siqardi. Bu mening qattiqqo‘l, o‘zini tuta oladigan do‘stim bo‘lishi mumkinmi? Bular haqiqatan ham yashirin olovlar edi!

— Soqol! Soqol! Bu odamning soqoli bor!

— Soqol?

— Bu baronet emas — bu — ha, bu mening qo‘shnim, mahbus!

Isitmali shoshqaloqlik bilan jasadni ag‘dardik va o‘sha tomchilab turgan soqol sovuq, tiniq oyga qarab turardi. Bo‘rtib chiqqan peshona, botiq hayvonsimon ko‘zlar haqida hech qanday shubha bo‘lishi mumkin emas edi. Bu haqiqatan ham sham yorug‘ida qoya ustidan menga chaqchayib qaragan o‘sha yuz — jinoyatchi Seldenning yuzi edi.

Keyin bir lahzada hammasi menga ravshan bo‘ldi. Baronet menga eski kiyimlarini Berrimorga berganini aytganini esladim. Berrimor esa Seldenga qochishida yordam berish uchun ularni unga bergan edi. Botinkalar, ko‘ylak, kepka — hammasi ser Genriniki edi. Fojia hali ham yetarlicha qora edi, lekin bu odam hech bo‘lmasa o‘z mamlakati qonunlariga ko‘ra o‘limga loyiq edi. Yuragim minnatdorlik va quvonchdan to‘lib-toshib, Xolmsga ish qanday ekanini aytdim.

— Demak, kiyimlar bechora shaytonning o‘limiga sabab bo‘libdi, — dedi u. — Itni ser Genriga tegishli biror narsa — ehtimol, mehmonxonada o‘g‘irlangan botinka — bilan izga solib, shu tariqa bu odamni quvib yetishgani yetarlicha aniq. Lekin bitta juda g‘alati narsa bor: Selden qorong‘ilikda it uning izida ekanini qanday bildi?

— Uni eshitdi.

— Botqoqlikda itni eshitish bu mahbus kabi qattiq odamni yana qo‘lga tushish xavfiga qaramay yordam so‘rab telbalarcha qichqiradigan darajada dahshat tutqanog‘iga solmaydi. Uning qichqiriqlariga qaraganda, u hayvon izida ekanini bilgandan keyin uzoq yo‘l yugurgan bo‘lishi kerak. U qanday bildi?

— Men uchun kattaroq sir shuki, bu it, barcha taxminlarimiz to‘g‘ri deb faraz qilsak...

— Men hech narsani faraz qilmayman.

— Xo‘p, unda nega bu it bugun kechasi bo‘sh edi? Menimcha, u botqoqlikda doim bo‘sh yurmaydi. Agar ser Genri u yerda bo‘ladi deb o‘ylashga asosi bo‘lmasa, Steplton uni qo‘yib yubormasdi.

— Mening qiyinchiligim ikkalasining dahshatlirog‘i, chunki menimcha sizning savolingizga tez orada izoh olamiz, meniki esa abadiy sir bo‘lib qolishi mumkin. Endi savol shuki, bu bechoraning jasadi bilan nima qilamiz? Uni bu yerda tulkilar va qarg‘alarga qoldira olmaymiz.

— Politsiya bilan bog‘lana olgunimizcha uni kulbalardan biriga qo‘yishni taklif qilaman.

— Aynan. Siz va men uni u yergacha ko‘tarib bora olishimizga shubham yo‘q. Hoy, Uotson, bu nima? Bu o‘sha odamning o‘zi, barcha ajoyib va surbet narsalar nomi bilan! Shubhalaringizni ko‘rsatadigan bir og‘iz ham so‘z yo‘q — bir og‘iz ham, aks holda rejalarim barbod bo‘ladi.

Botqoqlik bo‘ylab bizga qarab bir qiyofa yaqinlashib kelardi va men sigaraning xira qizil chug‘ini ko‘rdim. Oy uning ustiga tushdi va men tabiatshunosning ozoda qiyofasi va shaddod yurishini ajrata oldim. U bizni ko‘rib to‘xtadi, keyin yana yurib keldi.

— E, doktor Uotson, bu siz emasmisiz? Siz tunning bu vaqtida botqoqlikda ko‘rishni kutgan eng oxirgi odamsiz. Lekin voy, bu nima? Kimdir jarohatlandimi? Yo‘q — menga bu do‘stimiz ser Genri ekanini aytmang!

U yonimdan shoshib o‘tib, o‘lik odam ustiga engashdi. Uning keskin nafas olganini eshitdim va sigara barmoqlaridan tushib ketdi.

— Kim — bu kim? — duduqlandi u.

— Bu Selden, Prinstaundan qochgan odam.

Steplton bizga o‘likdek yuz o‘girdi, lekin katta kuch bilan hayrati va hafsalasi pir bo‘lganini yengdi. U Xolmsdan menga o‘tkir qaradi.

— Voy-bo‘! Qanday dahshatli voqea! U qanday o‘ldi?

— U bu qoyalardan yiqilib, bo‘ynini sindirganga o‘xshaydi. Do‘stim bilan botqoqlikda sayr qilib yurgan edik, qichqiriqni eshitdik.

— Men ham qichqiriqni eshitdim. Meni tashqariga olib chiqqan ham shu bo‘ldi. Ser Genri uchun xavotirda edim.

— Nega aynan ser Genri uchun? — so‘ramasdan turolmadim.

— Chunki men unga bizning uyga kelishni taklif qilgan edim. U kelmagach, hayron bo‘ldim va botqoqlikda qichqiriqlarni eshitganimda, tabiiyki, uning xavfsizligidan xavotirga tushdim. Aytgancha, — uning ko‘zlari yana mening yuzimdan Xolmsning yuziga o‘tdi, — qichqiriqdan boshqa biror narsa eshitdingizmi?

— Yo‘q, — dedi Xolms. — Siz-chi?

— Yo‘q.

— Unda nimani nazarda tutyapsiz?

— Oh, dehqonlarning sharpa it va shunga o‘xshash narsalar haqida aytadigan hikoyalarini bilasiz-ku. U kechalari botqoqlikda eshitiladi deyishadi. Men bugun kechasi bunday ovozning biror dalili bormikan deb qiziqayotgan edim.

— Biz bunday narsa eshitmadik, — dedim men.

— Bu bechoraning o‘limi haqida sizning nazariyangiz qanday?

— Ishonchim komilki, tashvish va ochiq havoda qolish uni aqldan ozdirgan. U botqoqlik bo‘ylab telbalarcha yugurgan va oxiri shu yerdan yiqilib, bo‘ynini sindirgan.

— Bu eng oqilona nazariya ko‘rinadi, — dedi Steplton va u xo‘rsindi, men buni uning yengil tortganining belgisi deb bildim. — Siz bu haqda nima deb o‘ylaysiz, mister Sherlok Xolms?

Do‘stim ta’zim qildi.

— Tanishda tez ekansiz, — dedi u.

— Doktor Uotson kelganidan beri sizni bu yerlarda kutayotgan edik. Fojiani ko‘rish uchun o‘z vaqtida keldingiz.

— Ha, haqiqatan ham. Do‘stimning izohi faktlarni qamrab olishiga hech shubham yo‘q. Ertaga Londonga o‘zim bilan yoqimsiz xotira olib ketaman.

— Oh, ertaga qaytasizmi?

— Niyatim shu.

— Umid qilamanki, tashrifingiz bizni hayron qoldirgan voqealarga biroz yorug‘lik tushirgandir?

Xolms yelka qisdi.

— Odam doim umid qilgan muvaffaqiyatga erisha olmaydi. Tergovchiga rivoyatlar yoki mish-mishlar emas, faktlar kerak. Bu qoniqarli ish bo‘lmadi.

Do‘stim eng ochiq va eng beparvo tarzda gapirdi. Steplton hali ham unga tikilib qarab turardi. Keyin menga o‘girildi.

— Bu bechorani mening uyimga olib borishni taklif qilardim, lekin bu singlimni shunchalik qo‘rqitadiki, buni qilishni o‘rinli deb bilmayman. Menimcha, uning yuziga biror narsa yopsak, u ertalabgacha xavfsiz bo‘ladi.

Shunday kelishildi. Stepltonning mehmondo‘stlik taklifini rad etib, Xolms va men Baskervil-Xoll tomon yo‘lga tushdik, tabiatshunosni yolg‘iz qaytishga qoldirdik. Orqaga qarab, uning keng botqoqlik bo‘ylab sekin uzoqlashib borayotgan qiyofasini va uning ortida, kumushlangan yonbag‘irda, bunchalik dahshatli o‘lim topgan odam yotgan joyni ko‘rsatadigan o‘sha yagona qora dog‘ni ko‘rdik.

— Nihoyat yoqalashib qoldik, — dedi Xolms botqoqlik bo‘ylab birga yurar ekanmiz. — Bu yigitning qanday asablari bor! Uning fitnasining qurboni noto‘g‘ri odam bo‘lganini topganida, falajlovchi zarba bo‘lishi kerak bo‘lgan narsa qarshisida o‘zini qanday tutib oldi. Sizga Londonda aytgan edim, Uotson, va endi yana aytaman: qilichimizga bundan munosibroq dushman hech qachon duch kelmagan.

— Uning sizni ko‘rganidan afsusdaman.

— Men ham avvaliga afsuslandim. Lekin bundan qochib bo‘lmasdi.

— Endi siz shu yerda ekaningizni bilgani uning rejalariga qanday ta’sir qiladi deb o‘ylaysiz?

— Bu uni ehtiyotkorroq bo‘lishga undashi yoki darhol umidsiz choralar ko‘rishga majbur qilishi mumkin. Ko‘pchilik aqlli jinoyatchilar kabi, u o‘z aqliga haddan tashqari ishonib, bizni butunlay aldadim deb o‘ylashi mumkin.

— Nega uni darhol hibsga olmaymiz?

— Aziz Uotson, siz harakat odami bo‘lib tug‘ilgansiz. Instinktingiz doim biror g‘ayratli ish qilish. Lekin faraz qilaylik, bahs uchun, biz uni bugun kechasi hibsga oldirdik — bundan nima yutamiz, axir? Biz unga qarshi hech narsani isbotlay olmasdik. Uning shaytoniy ayyorligi shunda! Agar u inson vositachisi orqali harakat qilganida, biror dalil olishimiz mumkin edi, lekin bu katta itni kunduzgi yorug‘likka sudrab chiqsak ham, bu uning egasining bo‘yniga arqon solishimizga yordam bermasdi.

— Albatta, bizda ish bor.

— Uning soyasi ham yo‘q — faqat taxmin va farazlar. Agar bunday hikoya va bunday dalillar bilan kelsak, sudda bizni kulgi bilan chiqarib yuborishadi.

— Ser Charlzning o‘limi bor.

— Ustida hech qanday iz bo‘lmagan holda o‘lik topilgan. Siz va men uning sof qo‘rquvdan o‘lganini bilamiz va uni nima qo‘rqitganini ham bilamiz, lekin buni o‘n ikkita og‘ir-bosiq hakamlar hay’ati a’zosiga qanday bildiramiz? Itning qanday belgilari bor? Uning tish izlari qayerda? Albatta, itning o‘lik tanani tishlamasligini va ser Charlz yirtqich unga yetib olmasidan oldin o‘lganini bilamiz. Lekin bularning hammasini isbotlashimiz kerak va biz buni qila oladigan ahvolda emasmiz.

— Xo‘sh, unda bugun kechasi?

— Bugun kechasi ham ahvolimiz unchalik yaxshi emas. Yana it va odamning o‘limi o‘rtasida to‘g‘ridan-to‘g‘ri bog‘liqlik yo‘q edi. Biz itni hech qachon ko‘rmadik. Uni eshitdik, lekin u bu odamning izidan yugurayotganini isbotlay olmasdik. Motiv butunlay yo‘q. Yo‘q, azizim; hozircha bizda ish yo‘qligi faktiga ko‘nikishimiz kerak va uni qurish uchun har qanday tavakkalga borishga arziydi.

— Va buni qanday qilmoqchisiz?

— Ishlar holati unga tushuntirilganda missis Lora Layons biz uchun nima qilishi mumkinligiga katta umidim bor. Va o‘zimning rejam ham bor. Ertangi kunning tashvishi ertaga yetadi; lekin umid qilamanki, kun o‘tmasdan nihoyat ustunlikni qo‘lga kiritaman.

Men undan boshqa hech narsa ola olmadim va u o‘yga cho‘mib, Baskervil darvozalarigacha yurdi.

— Yuqoriga kelyapsizmi?

— Ha; endi yashirinishga hech qanday sabab ko‘rmayapman. Lekin oxirgi bir so‘z, Uotson. Ser Genriga it haqida hech narsa demang. Seldenning o‘limini Steplton bizni ishontirmoqchi bo‘lganidek deb o‘ylasin. Ertaga u boshdan kechirishi kerak bo‘lgan sinovga asablari mustahkamroq bo‘ladi, agar hisobotingizni to‘g‘ri eslasam, u o‘sha odamlar bilan kechki ovqatga taklif qilingan.

— Men ham.

— Unda siz uzr so‘rashingiz kerak va u yolg‘iz borishi kerak. Buni osongina tashkil qilish mumkin. Endi, agar kechki ovqatga kech qolgan bo‘lsak ham, menimcha ikkalamiz ham tungi taomga tayyormiz.$kitap$, 2308) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 12, $kitap$13. To‘rlarni o‘rnatish$kitap$, $kitap$Ser Genri Sherlok Xolmsni ko‘rib, hayron bo‘lishdan ko‘ra ko‘proq xursand bo‘ldi, chunki u bir necha kundan beri so‘nggi voqealar uni Londondan bu yerga olib keladi deb kutayotgan edi. Lekin do‘stimning na yuki, na uning yo‘qligiga biror izohi yo‘qligini ko‘rib, qoshlarini ko‘tardi. Ikkalamiz birgalikda tezda uning ehtiyojlarini qondirdik, keyin kechikkan tungi taom ustida baronetga bizning boshimizdan o‘tganlardan u bilishi maqsadga muvofiq bo‘lgan qismini tushuntirdik. Lekin avval menga Berrimor va uning xotiniga xabarni yetkazishdek yoqimsiz burch tushdi. Er uchun bu, ehtimol, to‘liq yengillik bo‘lgandir, lekin xotin peshbandiga yuzini berkitib, achchiq yig‘ladi. Butun dunyo uchun u zo‘ravon odam, yarim hayvon va yarim shayton edi; lekin u uchun u doim o‘z qizligidagi o‘sha qaysar kichkina bola, uning qo‘liga yopishgan bola bo‘lib qoldi. Ortidan yig‘laydigan bitta ham ayoli yo‘q odam haqiqatan yovuz odamdir.

— Uotson ertalab ketganidan beri kun bo‘yi uyda zerikib o‘tirdim, — dedi baronet. — Menimcha, biroz maqtovga loyiqman, chunki va’damni bajardim. Agar yolg‘iz yurmaslikka qasam ichmaganimda, ancha qiziqarliroq oqshom o‘tkazishim mumkin edi, chunki Stepltondan meni o‘sha yoqqa taklif qilgan xabar oldim.

— Ancha qiziqarliroq oqshom o‘tkazgan bo‘lardingiz, bunga hech shubham yo‘q, — dedi Xolms quruq ohangda. — Aytgancha, bo‘yningizni sindirgan deb sizga motam tutganimizni bilmasangiz kerak?

Ser Genri ko‘zlarini ochdi.

— Bu qanday bo‘ldi?

— Bu bechora sizning kiyimingizda edi. Qo‘rqamanki, ularni unga bergan xizmatkoringizning politsiya bilan boshi og‘rishi mumkin.

— Bunday bo‘lishi ehtimoldan yiroq. Bilishimcha, ularning birortasida ham belgi yo‘q edi.

— Bu uning uchun omad — aslida bu sizlarning hammangiz uchun omad, chunki bu masalada hammangiz qonunning noto‘g‘ri tomonidasiz. Vijdonli detektiv sifatida birinchi burchim butun xonadonni hibsga olish emasmikan, ishonchim komil emas. Uotsonning hisobotlari g‘oyat ayblovchi hujjatlar.

— Lekin ish-chi? — so‘radi baronet. — Bu chalkashlikdan biror narsa chiqardingizmi? Bu yerga kelganimizdan beri Uotson bilan men ko‘p narsa bilib olganimizni bilmayman.

— Menimcha, tez orada vaziyatni sizga ancha aniqroq qilib bera oladigan ahvolda bo‘laman. Bu g‘oyat qiyin va juda murakkab ish bo‘ldi. Hali ham bizga yorug‘lik kerak bo‘lgan bir nechta nuqta bor — lekin baribir u kelyapti.

— Bizning boshimizdan bitta voqea o‘tdi, Uotson sizga, shubhasiz, aytgandir. Botqoqlikda itni eshitdik, shuning uchun hammasi bo‘sh xurofot emasligiga qasam icha olaman. G‘arbda bo‘lganimda itlar bilan biroz ishim bo‘lgan va bittasini eshitganimda uni taniyman. Agar o‘sha itga tumshuqbog‘ taqib, zanjirga sola olsangiz, siz barcha zamonlarning eng buyuk detektivi ekaningizga qasam ichishga tayyorman.

— Menimcha, agar menga yordam bersangiz, unga tumshuqbog‘ ham taqaman, zanjirga ham solaman.

— Menga nima qilishni aytsangiz, shuni qilaman.

— Juda yaxshi; va sizdan buni ko‘r-ko‘rona, doim sababini so‘ramasdan qilishingizni ham so‘rayman.

— Xohlaganingizdek.

— Agar buni qilsangiz, menimcha, kichik muammoimiz tez orada hal bo‘lishi ehtimoli katta. Hech shubham yo‘q...

U to‘satdan to‘xtadi va boshim ustidan havoga tikilib qoldi. Chiroq uning yuziga tushib turardi va u shunchalik diqqatli va shunchalik qimirlamas ediki, aniq chizilgan klassik haykalning, sergaklik va kutishning timsolining yuzi bo‘lishi mumkin edi.

— Nima bo‘ldi? — deb xitob qildik ikkalamiz.

U pastga qarar ekan, qandaydir ichki hayajonni bostirayotganini ko‘rdim. Uning yuz qiyofasi hali ham osoyishta edi, lekin ko‘zlari quvnoq g‘alaba bilan porlardi.

— Bilimdonning hayratini kechiring, — dedi u qarama-qarshi devorni qoplagan portretlar qatoriga qo‘lini silkitib. — Uotson men san’atdan biror narsa bilishimni tan olmaydi, lekin bu shunchaki hasad, chunki bu mavzudagi qarashlarimiz farq qiladi. Bular haqiqatan ham juda ajoyib portretlar turkumi.

— Buni aytganingizdan xursandman, — dedi ser Genri do‘stimga biroz hayron qarab. — Men bu narsalar haqida ko‘p bilaman deb da’vo qilmayman va rasmdan ko‘ra ot yoki buqani yaxshiroq baholardim. Bunday narsalarga vaqt topishingizni bilmagan edim.

— Yaxshi narsani ko‘rganimda taniyman va hozir ko‘ryapman. Ana u yerdagi moviy ipakdagi xonim — qasamki, Neller, parikli semiz janob esa Reynolds bo‘lishi kerak. Hammasi oilaviy portretlardir, shekilli?

— Hammasi.

— Ismlarini bilasizmi?

— Berrimor menga ulardan dars berib keldi va menimcha, darslarimni ancha yaxshi yodlay olaman.

— Teleskopli janob kim?

— Bu G‘arbiy Hindistonda Rodni qo‘mondonligida xizmat qilgan kontr-admiral Baskervil. Moviy kamzulli va qog‘oz o‘ramli odam — Pitt davrida Jamoalar palatasi qo‘mitalari raisi bo‘lgan ser Uilyam Baskervil.

— Qarshimdagi bu kavaler-chi — qora baxmal va to‘r bilan?

— Ah, u haqda bilishga haqqingiz bor. Bu barcha ko‘rgiliklarning sababchisi — Baskervillar itini boshlab bergan yovuz Xyugo. Uni unutishimiz ehtimoldan yiroq.

Men portretga qiziqish va biroz hayrat bilan tikildim.

— Voy-bo‘! — dedi Xolms. — U ancha sokin, yuvosh tabiatli odamga o‘xshaydi, lekin, aytishga jur’at etaman, ko‘zlarida yashirin shayton bor edi. Men uni ancha baquvvat va bezoriroq odam sifatida tasavvur qilgan edim.

— Haqiqiyligi haqida hech qanday shubha yo‘q, chunki ism va sana — 1647 — kanvasning orqasida.

Xolms boshqa ko‘p gapirmadi, lekin keksa aysh-ishratchining rasmi uni maftun qilganga o‘xshardi va tungi taom davomida ko‘zlari doim unga qadalgan edi. Faqat keyinroq, ser Genri xonasiga ketgandan so‘ng, men uning fikrlari oqimini kuzata oldim. U yotoqxona shamini qo‘lida tutib, meni yana ziyofat zaliga olib bordi va uni devordagi vaqt dog‘lab qo‘ygan portretga tutdi.

— U yerda biror narsa ko‘ryapsizmi?

Men keng patli shlyapaga, jingalak kokillarga, oq to‘r yoqaga va ular orasida ramkaga olingan tik, qattiq yuzga qaradim. Bu vahshiy yuz emas edi, lekin ozoda, qattiq va qahrli edi, mahkam yopilgan, ingichka labli og‘zi va sovuq, murosasiz nigohi bor edi.

— U siz biladigan biror kishiga o‘xshaydimi?

— Jag‘ida ser Genridan nimadir bor.

— Ehtimol, faqat bir ishora. Lekin bir lahza kuting!

U stul ustiga chiqdi va chap qo‘lida chiroqni yuqori ko‘tarib, o‘ng qo‘lini keng shlyapa ustidan va uzun jingalaklar atrofidan egdi.

— Yo Xudo! — deb xitob qildim men hayrat bilan.

Kanvasdan Stepltonning yuzi otilib chiqqan edi.

— Ha, endi ko‘ryapsiz. Mening ko‘zlarim bezaklarni emas, yuzlarni tekshirishga o‘rgatilgan. Jinoyat tergovchisining birinchi fazilati — niqob ortini ko‘ra olish.

— Lekin bu ajoyib. Bu uning portreti bo‘lishi mumkin.

— Ha, bu ham jismoniy, ham ruhiy ko‘rinadigan atavizmning qiziqarli namunasi. Oilaviy portretlarni o‘rganish odamni ruhning qayta tug‘ilishi ta’limotiga ishontirish uchun yetarli. Bu yigit Baskervil — bu aniq.

— Merosga ko‘z tikkan.

— Aynan. Rasmning bu tasodifi bizga eng aniq yetishmayotgan halqalarimizdan birini berdi. Uni qo‘lga oldik, Uotson, qo‘lga oldik va qasam ichamanki, ertaga kechgacha u o‘zining kapalaklaridan biridek ojiz holda to‘rimizda tipirchilaydi. To‘g‘nog‘ich, po‘kak va karton — va biz uni Beyker-strit kolleksiyasiga qo‘shamiz!

U rasmdan o‘girilar ekan, o‘zining kamdan-kam uchraydigan kulgi tutqanoqlaridan biriga tushdi. Men uning kulishini tez-tez eshitmaganman va bu doim kimgadir yomonlikdan darak bergan.

Ertalab erta turdim, lekin Xolms undan ham ertaroq oyoqda edi, chunki kiyinayotganimda uni xiyobon bo‘ylab kelayotganini ko‘rdim.

— Ha, bugun to‘la kunimiz bo‘lishi kerak, — dedi u va harakat quvonchidan qo‘llarini ishqaladi. — To‘rlarning hammasi joyida va tortish boshlanmoqda. Kun tugashidan oldin katta, ingichka jag‘li cho‘rtanbalig‘imizni tutdikmi yoki u to‘r ko‘zlaridan o‘tib ketdimi, bilib olamiz.

— Allaqachon botqoqlikka bordingizmi?

— Grimpendan Prinstaunga Seldenning o‘limi haqida hisobot yubordim. Menimcha, hech biringiz bu masalada bezovta qilinmasligingizga va’da bera olaman. Va sodiq Kartraytim bilan ham aloqa qildim, agar men uning xavfsizligim haqidagi xavotirini tinchitmaganimda, u it egasining qabri ustida qilgandek, albatta kulbamning eshigi oldida g‘amdan so‘lib qolardi.

— Keyingi qadam nima?

— Ser Genrini ko‘rish. Ah, mana u!

— Xayrli tong, Xolms, — dedi baronet. — Siz shtab boshlig‘i bilan jangni rejalashtirayotgan generalga o‘xshaysiz.

— Vaziyat aynan shunday. Uotson buyruqlarni so‘rayotgan edi.

— Men ham.

— Juda yaxshi. Tushunishimcha, bugun kechqurun do‘stlarimiz Stepltonlarnikida kechki ovqatga taklif qilingansiz.

— Umid qilamanki, siz ham kelasiz. Ular juda mehmondo‘st odamlar va sizni ko‘rishdan juda xursand bo‘lishlariga ishonchim komil.

— Qo‘rqamanki, Uotson va men Londonga borishimiz kerak.

— Londongami?

— Ha, menimcha, hozirgi bosqichda u yerda foydaliroq bo‘lamiz.

Baronetning yuzi sezilarli darajada cho‘zildi.

— Bu ishda oxirigacha menga yordam berasiz deb umid qilgan edim. Odam yolg‘iz bo‘lganda qasr ham, botqoqlik ham unchalik yoqimli joylar emas.

— Azizim, siz menga to‘liq ishonishingiz va aynan aytganimni qilishingiz kerak. Do‘stlaringizga biz siz bilan kelishdan xursand bo‘lardik, lekin shoshilinch ish shaharda bo‘lishimizni talab qildi, deb aytishingiz mumkin. Tez orada Devonshirga qaytishni umid qilamiz. Ularga bu xabarni yetkazishni unutmaysizmi?

— Agar talab qilsangiz.

— Boshqa iloj yo‘q, sizni ishontirib aytaman.

Men baronetning bulutli peshonasidan u bizning tashlab ketishimiz deb hisoblagan narsadan qattiq xafa bo‘lganini ko‘rdim.

— Qachon ketmoqchisiz? — so‘radi u sovuq ohangda.

— Nonushtadan so‘ng darhol. Kum-Treysiga aravada boramiz, lekin Uotson sizga qaytishining garovi sifatida narsalarini qoldiradi. Uotson, Stepltonga kela olmasligingizdan afsuslanayotganingiz haqida xat yuborasiz.

— Siz bilan Londonga borishni juda istayman, — dedi baronet. — Nega bu yerda yolg‘iz qolishim kerak?

— Chunki bu sizning burch joyingiz. Chunki menga aytilganini qilishga so‘z bergansiz va men sizga qolishni aytyapman.

— Xo‘p, unda qolaman.

— Yana bitta ko‘rsatma! Merripit-Xausga aravada borishingizni istayman. Lekin aravangizni qaytarib yuboring va ularga uyga piyoda qaytmoqchi ekaningizni bildiring.

— Botqoqlik bo‘ylab piyodami?

— Ha.

— Lekin bu siz meni qilmaslikka shunchalik ko‘p ogohlantirgan narsaning aynan o‘zi-ku.

— Bu safar buni xavfsiz qila olasiz. Agar sizning asablaringiz va jasoratingizga to‘liq ishonmaganimda, buni taklif qilmasdim, lekin buni qilishingiz zarur.

— Unda qilaman.

— Va agar hayotingizni qadrlasangiz, Merripit-Xausdan Grimpen yo‘liga olib boradigan va uyga tabiiy yo‘lingiz bo‘lgan to‘g‘ri so‘qmoqdan boshqa hech qaysi yo‘nalishda botqoqlikni kesib o‘tmang.

— Aynan aytganingizni qilaman.

— Juda yaxshi. Tushdan keyin Londonga yetib borish uchun nonushtadan keyin imkon qadar tezroq jo‘nab ketsam xursand bo‘lardim.

Men bu rejadan juda hayratda qoldim, garchi Xolms kecha kechasi Stepltonga tashrifi ertasi kuni tugashini aytganini eslasam ham. Lekin uning meni ham o‘zi bilan olib ketishni istashi xayolimga kelmagan edi, o‘zi hal qiluvchi deb e’lon qilgan lahzada ikkalamiz qanday qilib yo‘q bo‘lishimiz mumkinligini ham tushuna olmasdim. Lekin so‘zsiz itoatdan boshqa iloj yo‘q edi; shuning uchun xafa do‘stimiz bilan xayrlashdik va bir-ikki soatdan keyin Kum-Treysi stansiyasida edik va aravani qaytish yo‘liga jo‘natgan edik. Platformada kichkina bir bola kutib turardi.

— Biror buyruq bormi, ser?

— Bu poyezdda shaharga ketasan, Kartrayt. Yetib borishing bilan mening nomimdan ser Genri Baskervilga telegramma yuborib, agar u men tushirib qoldirgan cho‘ntak daftarini topsa, uni buyurtma pochta orqali Beyker-stritga yuborishini aytasan.

— Ha, ser.

— Va stansiya idorasidan menga xabar bormi, so‘ra.

Bola telegramma bilan qaytdi, Xolms uni menga uzatdi. Unda shunday deyilgan edi:

Telegramma olindi. Imzosiz order bilan kelyapman. Soat beshu qirqda yetaman. Lestreyd.

— Bu mening bugun ertalabki telegrammamga javob. Menimcha, u professionallarning eng yaxshisi va bizga uning yordami kerak bo‘lishi mumkin. Endi, Uotson, menimcha, vaqtimizni tanishingiz missis Lora Layonsni yo‘qlashdan yaxshiroq sarflay olmaymiz.

Uning harakat rejasi ayon bo‘la boshlagan edi. U Stepltonlarni haqiqatan ham ketganimizga ishontirish uchun baronetdan foydalanadi, biz esa aslida bizga kerak bo‘lishi ehtimoli bo‘lgan lahzada qaytamiz. Agar ser Genri Stepltonlarga o‘sha London telegrammasi haqida gapirsa, u ularning xayolidagi oxirgi shubhalarni ham olib tashlashi kerak edi. O‘sha ingichka jag‘li cho‘rtan atrofida to‘rlarimiz yaqinlashib borayotganini allaqachon ko‘rgandek edim.

Missis Lora Layons idorasida edi va Sherlok Xolms suhbatni uni ancha hayratga solgan ochiqlik va to‘g‘rilik bilan boshladi.

— Men marhum ser Charlz Baskervilning o‘limiga oid holatlarni tekshiryapman, — dedi u. — Bu yerdagi do‘stim doktor Uotson menga siz bu masala bo‘yicha nima aytganingizni va nimani yashirganingizni xabar qildi.

— Men nimani yashirdim? — so‘radi u qaysarlik bilan.

— Siz ser Charlzdan soat o‘nda darvoza oldida bo‘lishini so‘raganingizni tan oldingiz. Biz bilamizki, bu uning o‘limining joyi va soati edi. Siz bu voqealar o‘rtasidagi bog‘liqlik nima ekanini yashirdingiz.

— Hech qanday bog‘liqlik yo‘q.

— Unda tasodif haqiqatan ham g‘ayrioddiy bo‘lishi kerak. Lekin menimcha, oxir-oqibat bog‘liqlikni aniqlashga muvaffaq bo‘lamiz. Men siz bilan mutlaqo ochiq bo‘lmoqchiman, missis Layons. Biz bu ishni qotillik deb hisoblaymiz va dalillar nafaqat do‘stingiz mister Stepltonni, balki uning xotinini ham ayblashi mumkin.

Xonim kursisidan sakrab turdi.

— Uning xotini! — deb xitob qildi u.

— Bu fakt endi sir emas. Uning singlisi sifatida yurgan odam aslida uning xotini.

Missis Layons yana o‘tirdi. Uning qo‘llari kursi suyanchiqlarini mahkam ushlab turardi va men pushti tirnoqlari siqish bosimidan oqarib ketganini ko‘rdim.

— Uning xotini! — dedi u yana. — Uning xotini! U uylangan odam emas.

Sherlok Xolms yelka qisdi.

— Menga isbotlang! Menga isbotlang! Va agar buni qila olsangiz...!

Uning ko‘zlarining shiddatli chaqnashi har qanday so‘zdan ko‘proq narsani aytdi.

— Buni qilishga tayyor holda keldim, — dedi Xolms cho‘ntagidan bir nechta qog‘oz chiqarib. — Mana to‘rt yil oldin Yorkda olingan er-xotinning fotosurati. Orqasiga «Mister va missis Vandeler» deb yozilgan, lekin siz uni tanishda hech qanday qiyinchilikka duch kelmaysiz, agar uni ko‘rib bilsangiz, uni ham. Mana o‘sha paytda Sent-Oliver xususiy maktabini boshqargan mister va missis Vandeler haqida ishonchli guvohlarning uchta yozma ta’rifi. Ularni o‘qing va bu odamlarning shaxsiga shubha qila olasizmi, ko‘ring.

U ularga ko‘z yugurtirdi va keyin umidsiz ayolning qotib qolgan, qattiq yuzi bilan bizga qaradi.

— Mister Xolms, — dedi u, — bu odam agar erimdan ajrasha olsam, menga turmush qurishni taklif qilgan edi. U menga, yaramas, aqlga sig‘adigan har qanday yo‘l bilan yolg‘on gapirgan. U menga hech qachon bir og‘iz ham to‘g‘ri so‘z aytmagan. Va nega — nega? Men hamma narsa men uchun deb o‘ylagan edim. Lekin endi men uning qo‘lida faqat qurol bo‘lganimni ko‘ryapman. Menga hech qachon sodiq bo‘lmagan odamga nega sodiq bo‘lishim kerak? Uni o‘zining yovuz qilmishlarining oqibatlaridan nega himoya qilishim kerak? Mendan nima xohlasangiz so‘rang, men hech narsani yashirmayman. Sizga bir narsaga qasam ichaman: xatni yozganimda, menga eng mehribon do‘st bo‘lgan keksa janobga hech qanday zarar yetishini xayolimga ham keltirmaganman.

— Sizga butunlay ishonaman, xonim, — dedi Sherlok Xolms. — Bu voqealarni aytib berish siz uchun juda og‘riqli bo‘lsa kerak va, ehtimol, agar nima sodir bo‘lganini men aytib bersam, siz esa biror jiddiy xato qilsam, meni tekshirsangiz, osonroq bo‘lar. Bu xatni yuborishni sizga Steplton taklif qildimi?

— U aytib turib yozdirdi.

— O‘ylaymanki, u keltirgan sabab ajrashuvingiz bilan bog‘liq sud xarajatlari uchun ser Charlzdan yordam olishingiz edi?

— Aynan.

— Va keyin xatni yuborganingizdan so‘ng, u sizni uchrashuvga borishdan qaytardi?

— U menga bunday maqsad uchun pulni boshqa erkak topishi uning g‘ururiga tegishini aytdi va garchi o‘zi kambag‘al bo‘lsa ham, bizni ajratib turgan to‘siqlarni olib tashlash uchun oxirgi tiyinini ham sarflashini aytdi.

— U juda izchil xarakterga ega ko‘rinadi. Va keyin gazetada o‘lim haqidagi xabarlarni o‘qiguningizcha hech narsa eshitmadingizmi?

— Yo‘q.

— Va u sizga ser Charlz bilan uchrashuvingiz haqida hech narsa demaslikka qasam ichtirdimi?

— Ichtirdi. U o‘lim juda sirli ekanini va agar faktlar oshkor bo‘lsa, mendan albatta shubhalanishlarini aytdi. U meni qo‘rqitib, jim turishga majbur qildi.

— Shunday. Lekin sizning shubhalaringiz bor edimi?

U ikkilanib, pastga qaradi.

— Men uni bilardim, — dedi u. — Lekin agar u menga sodiq qolganida, men ham doim unga sodiq qolardim.

— Menimcha, umuman olganda, siz omadli qutulib qoldingiz, — dedi Sherlok Xolms. — U sizning qo‘lingizda edi va u buni bilardi, shunga qaramay siz tiriksiz. Bir necha oydan beri jarlik chetiga juda yaqin yurgansiz. Endi sizga xayrli kun tilashimiz kerak, missis Layons, va ehtimol, tez orada bizdan yana xabar olasiz.

— Bizning ishimiz yaxlitlanmoqda va qiyinchilik ortidan qiyinchilik oldimizda yupqalashib boryapti, — dedi Xolms shahardan keladigan ekspressni kutib turar ekanmiz. — Tez orada zamonamizning eng g‘alati va shov-shuvli jinoyatlaridan birini yagona bog‘langan hikoyaga aylantira oladigan ahvolda bo‘laman. Kriminologiya talabalari oltmish oltinchi yilda Kichik Rossiyada, Grodnodagi shunga o‘xshash voqealarni eslashadi va, albatta, Shimoliy Karolinadagi Anderson qotilliklari bor, lekin bu ishning butunlay o‘ziga xos ba’zi xususiyatlari bor. Hozir ham bu juda ayyor odamga qarshi aniq ishimiz yo‘q. Lekin agar bugun kechqurun yotishimizdan oldin u yetarlicha aniq bo‘lmasa, juda hayron bo‘laman.

London ekspressi gurillab stansiyaga kirdi va birinchi klass vagonidan kichkina, chayir, buldogsimon odam sakrab tushdi. Uchalamiz qo‘l siqishdik va men Lestreydning hamrohimga ehtirom bilan qarashidan ular birga ishlay boshlagan kunlardan beri u ko‘p narsani o‘rganganini darhol ko‘rdim. O‘shanda mulohaza yurituvchining nazariyalari amaliy odamda uyg‘otgan nafratni yaxshi eslardim.

— Biror yaxshi narsa bormi? — so‘radi u.

— Yillar davomidagi eng katta ish, — dedi Xolms. — Yo‘lga chiqishni o‘ylashimizdan oldin ikki soatimiz bor. Menimcha, uni tushlik qilishga sarflashimiz mumkin, keyin esa, Lestreyd, Dartmurning toza tungi havosidan nafas oldirib, tomog‘ingizdan London tumanini chiqarib yuboramiz. Hech borganmisiz? Ah, xo‘p, birinchi tashrifingizni unutmaysiz deb o‘ylayman.$kitap$, 1610) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 13, $kitap$14. Baskervillar iti$kitap$, $kitap$Sherlok Xolmsning kamchiliklaridan biri — agar uni haqiqatan ham kamchilik deyish mumkin bo‘lsa — u o‘z rejalarini amalga oshish lahzasigacha boshqa birovga to‘liq aytishni g‘oyat istamasligi edi. Bu qisman, shubhasiz, atrofidagilarni boshqarishni va hayratga solishni yaxshi ko‘radigan hukmron tabiatidan kelib chiqardi. Qisman esa uni hech qachon tavakkal qilmaslikka undaydigan kasbiy ehtiyotkorligidan. Lekin natija uning agentlari va yordamchilari sifatida harakat qilayotganlar uchun juda qiyin edi. Men bundan ko‘p azob chekkanman, lekin qorong‘ilikdagi o‘sha uzoq yo‘ldagidek hech qachon. Katta sinov oldimizda edi; nihoyat so‘nggi harakatimizni qilmoqchi edik, shunga qaramay Xolms hech narsa demagan edi va men faqat uning harakat yo‘nalishi qanday bo‘lishini taxmin qila olardim. Nihoyat yuzimizdagi sovuq shamol va tor yo‘lning ikki tomonidagi qorong‘i, bo‘sh kengliklar yana botqoqlikka qaytganimizni aytganida, asablarim kutishdan titrab ketdi. Otlarning har bir qadami va g‘ildiraklarning har bir aylanishi bizni oliy sarguzashtimizga yaqinlashtirardi.

Kira aravasi haydovchisining borligi suhbatimizga xalal berardi, shuning uchun asablarimiz hayajon va kutishdan taranglashgan bir paytda arzimas narsalar haqida gaplashishga majbur bo‘ldik. O‘sha g‘ayritabiiy tiyilishdan keyin nihoyat Franklendning uyi yonidan o‘tib, qasrga va harakat sahnasiga yaqinlashayotganimizni bilganimda yengil tortdim. Biz eshikkacha bormadik, xiyobon darvozasi yaqinida tushdik. Arava haqi to‘landi va darhol Kum-Treysiga qaytishga buyruq berildi, biz esa Merripit-Xaus tomon piyoda yo‘lga tushdik.

— Qurollimisiz, Lestreyd?

Kichkina detektiv jilmaydi.

— Shimim bor ekan, orqa cho‘ntagim bor, orqa cho‘ntagim bor ekan, unda biror narsa bor.

— Yaxshi! Do‘stim va men ham favqulodda holatlarga tayyormiz.

— Siz bu ish haqida juda og‘zi mahkamsiz, mister Xolms. Hozir qanday o‘yin?

— Kutish o‘yini.

— Qasamki, bu unchalik quvnoq joyga o‘xshamaydi, — dedi detektiv titrab, tepalikning g‘amgin yonbag‘irlariga va Grimpen botqog‘i ustida yotgan ulkan tuman ko‘liga qarab. — Oldinda uyning chiroqlarini ko‘ryapman.

— Bu Merripit-Xaus va yo‘limizning oxiri. Sizdan oyoq uchida yurishingizni va pichirlashdan baland gapirmasligingizni so‘rashim kerak.

Biz so‘qmoq bo‘ylab go‘yo uyga ketayotgandek ehtiyotkorlik bilan harakat qildik, lekin Xolms undan ikki yuz yardcha masofada bizni to‘xtatdi.

— Shu yer bo‘ladi, — dedi u. — O‘ngdagi bu qoyalar ajoyib to‘siq hosil qiladi.

— Shu yerda kutamizmi?

— Ha, kichik pistirmamizni shu yerda quramiz. Bu chuqurchaga kiring, Lestreyd. Siz uyning ichida bo‘lgansiz, shunday emasmi, Uotson? Xonalarning joylashuvini ayta olasizmi? Bu chetdagi panjarali derazalar nima?

— Menimcha, ular oshxona derazalari.

— Narigisi-chi, bunchalik yorqin porlayotgani?

— U albatta ovqatxona.

— Pardalar ochiq. Siz joyni yaxshiroq bilasiz. Sekin oldinga emaklab boring va ular nima qilayotganini ko‘ring — lekin Xudo haqqi, ular kuzatilayotganini bilmasin!

Men so‘qmoq bo‘ylab oyoq uchida pastga tushdim va pakana bog‘ni o‘rab turgan past devor ortiga engashdim. Uning soyasida emaklab, pardasiz deraza orqali to‘g‘ridan-to‘g‘ri ichkariga qaray oladigan nuqtaga yetdim.

Xonada faqat ikki erkak bor edi — ser Genri va Steplton. Ular dumaloq stolning ikki tomonida profillari menga qaragan holda o‘tirishardi. Ikkalasi ham sigara chekar, oldilarida qahva va sharob turardi. Steplton jonli gapirar, lekin baronet rangpar va parishon ko‘rinardi. Ehtimol, o‘sha shum botqoqlik bo‘ylab yolg‘iz sayr qilish fikri uning xayolini og‘ir bosayotgandir.

Men ularni kuzatayotganimda Steplton o‘rnidan turib xonadan chiqdi, ser Genri esa qadahini yana to‘ldirdi va sigarasini tutatib, kursisiga suyandi. Men eshikning g‘ichirlashi va shag‘al ustidagi botinkalarning g‘archillagan tovushini eshitdim. Qadamlar men cho‘nqayib turgan devorning narigi tomonidagi so‘qmoq bo‘ylab o‘tdi. Devor ustidan qarab, men tabiatshunosning bog‘ burchagidagi yordamchi binoning eshigi oldida to‘xtaganini ko‘rdim. Qulfda kalit burildi va u ichkariga kirar ekan, ichkaridan g‘alati tipirchilash ovozi keldi. U ichkarida bir daqiqacha qoldi, keyin kalitning yana burilganini eshitdim va u mening yonimdan o‘tib, uyga qaytib kirdi. Uning mehmoni yoniga qaytganini ko‘rdim va ko‘rganlarimni aytib berish uchun hamrohlarim kutib turgan joyga ohista emaklab qaytdim.

— Xonim u yerda yo‘q deysizmi, Uotson? — so‘radi Xolms men hisobotimni tugatganimda.

— Yo‘q.

— Unda u qayerda bo‘lishi mumkin, axir oshxonadan boshqa hech qanday xonada chiroq yo‘q-ku?

— Qayerda ekanini o‘ylay olmayman.

Men katta Grimpen botqog‘i ustida quyuq oq tuman osilib turganini aytgan edim. U sekin biz tomonga suzib kelar va o‘sha tomonimizda past, lekin qalin va aniq chegaralangan devordek to‘planib turardi. Oy uning ustiga tushib turardi va u uzoqdagi cho‘qqilarning uchlari uning yuzasida ko‘tarilgan qoyalardek ko‘rinadigan ulkan, yaltirab turgan muz maydoniga o‘xshardi. Xolmsning yuzi unga qaragan edi va u uning sust suzishini kuzatar ekan, sabrsizlik bilan to‘ng‘illadi.

— U biz tomonga kelyapti, Uotson.

— Bu jiddiymi?

— Juda jiddiy, haqiqatan — yer yuzida mening rejalarimni buzishi mumkin bo‘lgan yagona narsa. U endi uzoq qolmasa kerak. Soat allaqachon o‘n. Muvaffaqiyatimiz va hatto uning hayoti ham tuman so‘qmoqni qoplashidan oldin uning chiqishiga bog‘liq bo‘lishi mumkin.

Tun tepamizda tiniq va go‘zal edi. Yulduzlar sovuq va yorqin porlardi, yarim oy esa butun manzarani yumshoq, noaniq yorug‘likka cho‘mdirgan edi. Oldimizda uyning qorong‘i gavdasi yotardi, uning tishli tomi va hurpaygan mo‘rilari kumush yulduzli osmonga qarshi aniq chizilgan edi. Pastki derazalardan chiqqan keng oltin yorug‘lik chiziqlari bog‘ va botqoqlik bo‘ylab cho‘zilib yotardi. Ulardan biri to‘satdan o‘chdi. Xizmatkorlar oshxonadan chiqib ketishgan edi. Faqat ovqatxonadagi chiroq qoldi, u yerda ikki erkak — qotil mezbon va hech narsadan bexabar mehmon — hali ham sigaralari ustida suhbatlashib o‘tirishardi.

Botqoqlikning yarmini qoplagan o‘sha oq paxtadek tekislik har daqiqa uyga tobora yaqinroq suzib kelardi. Uning birinchi ingichka tolalari allaqachon yoritilgan derazaning oltin kvadrati bo‘ylab buralib o‘tayotgan edi. Bog‘ning narigi devori allaqachon ko‘rinmay qolgan edi va daraxtlar oq bug‘ girdobidan chiqib turardi. Biz kuzatayotganimizda tuman chambaraklari uyning ikkala burchagidan emaklab aylanib o‘tdi va sekin bitta zich qatlamga aylanib dumaladi, uning ustida yuqori qavat va tom soyali dengizdagi g‘alati kemadek suzib turardi. Xolms qo‘lini oldimizdagi qoyaga ehtiros bilan urdi va sabrsizlikdan oyoqlarini yerga depsindi.

— Agar u chorak soat ichida chiqmasa, so‘qmoq qoplanib qoladi. Yarim soatdan keyin oldimizdagi qo‘limizni ham ko‘ra olmaymiz.

— Balandroq joyga, orqaroqqa chekinaylikmi?

— Ha, menimcha, shunday qilsak yaxshi bo‘ladi.

Shunday qilib, tuman qatlami oldinga oqib kelar ekan, biz uning oldidan orqaga chekindik, to uydan yarim mil uzoqlashguncha, lekin o‘sha zich oq dengiz, oy uning yuqori chetini kumushlab, sekin va muqarrar tarzda oldinga surilardi.

— Juda uzoqqa ketyapmiz, — dedi Xolms. — U bizga yetib kelishidan oldin quvib yetilishi xavfini olishga jur’at etolmaymiz. Nima bo‘lsa ham, turgan joyimizda turishimiz kerak.

U tizzalariga cho‘kdi va qulog‘ini yerga qo‘ydi.

— Xudoga shukur, menimcha, uning kelayotganini eshityapman.

Botqoqlik sukunatini tez qadam tovushi buzdi. Toshlar orasida cho‘nqayib, oldimizdagi kumush uchli qatlamga diqqat bilan tikildik. Qadamlar balandroq bo‘ldi va tuman orasidan, xuddi parda orasidan chiqqandek, biz kutayotgan odam chiqdi. U tiniq, yulduzli tunga chiqqanida hayrat bilan atrofiga qaradi. Keyin so‘qmoq bo‘ylab tez yurib, biz yotgan joyning yaqinidan o‘tdi va ortimizdagi uzun yonbag‘ir bo‘ylab yuqoriga ketdi. U yurar ekan, bezovta odamdek tinmay ikkala yelkasi osha orqaga qarardi.

— Jim! — deb qichqirdi Xolms va men to‘pponchaning tepkisi ko‘tarilgandagi keskin chiqillashni eshitdim. — Ehtiyot bo‘ling! Kelyapti!

O‘sha emaklab kelayotgan qatlamning qalbidan qayerdandir ingichka, aniq, uzluksiz tupir-tupur eshitildi. Bulut biz yotgan joydan ellik yard narida edi va biz uchalamiz ham uning qalbidan qanday dahshat otilib chiqishini bilmay, unga tikilib turardik. Men Xolmsning tirsagi yonida edim va bir lahza uning yuziga qaradim. U rangpar va g‘olibona edi, ko‘zlari oy yorug‘ida yorqin porlardi. Lekin to‘satdan ular qotib qolgan, qadalgan nigoh bilan oldinga otilib chiqdi va lablari hayratdan ochilib qoldi. Ayni paytda Lestreyd dahshatdan qichqirib, o‘zini yuztuban yerga tashladi. Men oyoqqa sakrab turdim, uvushgan qo‘lim to‘pponchamni changallagan, aqlim tuman soyalaridan ustimizga otilib chiqqan dahshatli shakl oldida falaj bo‘lgan edi. Bu it edi, ko‘mirdek qop-qora ulkan it, lekin bandalarning ko‘zi hech qachon ko‘rmagan it. Ochiq og‘zidan olov otilib chiqar, ko‘zlari tutab yonayotgan chaqnoq bilan porlar, tumshug‘i, yollari va bo‘yin terisi lipillab turgan alanga bilan chizilgan edi. Buzilgan miyaning alahsirab ko‘rgan tushida ham tuman devoridan ustimizga otilib chiqqan o‘sha qorong‘i shakl va vahshiy yuzdan ko‘ra vahshiyroq, dahshatliroq, do‘zaxiyroq narsani tasavvur qilib bo‘lmasdi.

Ulkan qora maxluq uzun sakrashlar bilan so‘qmoq bo‘ylab do‘stimizning izidan quvib borardi. Biz bu sharpadan shunchalik falaj bo‘lib qolgan edikki, o‘zimizga kelgunimizcha uning yonimizdan o‘tib ketishiga yo‘l qo‘ydik. Keyin Xolms va men birga o‘q uzdik va maxluq dahshatli uvilladi, bu hech bo‘lmasa bittasi unga tekkanini ko‘rsatdi. Lekin u to‘xtamadi, sakrab oldinga ketdi. So‘qmoqning ancha narisida ser Genrining orqaga qarayotganini ko‘rdik, uning yuzi oy yorug‘ida oppoq, qo‘llari dahshatdan ko‘tarilgan, uni ovlayotgan qo‘rqinchli narsaga ojizlarcha tikilib turardi. Lekin itning o‘sha og‘riq faryodi barcha qo‘rquvlarimizni shamolga sovurdi. Agar u yaralanadigan bo‘lsa, demak, o‘ladigan edi, agar uni yaralay olsak, o‘ldira ham olardik. Men hech qachon Xolms o‘sha kechasi yugurgandek yugurgan odamni ko‘rmaganman. Meni chaqqon oyoqli deb hisoblashadi, lekin u meni men kichkina professionalni ortda qoldirgandek ortda qoldirdi. So‘qmoq bo‘ylab uchib borar ekanmiz, oldimizda ser Genrining qichqiriq ortidan qichqirig‘ini va itning chuqur bo‘kirishini eshitdik. Men yirtqichning qurbonining ustiga sakraganini, uni yerga uloqtirganini va bo‘g‘ziga yopishganini ko‘rishga ulgurdim. Lekin keyingi lahzada Xolms revolverining beshta o‘qini maxluqning biqiniga bo‘shatgan edi. Oxirgi iztirob uvillashi va havoni shafqatsiz g‘ajish bilan u chalqancha dumaladi, to‘rt oyog‘i bilan g‘azab bilan havoni tirnadi va keyin bo‘shashib yonboshiga yiqildi. Men hansirab engashdim va to‘pponchamni o‘sha dahshatli, yaltirab turgan boshga tiradim, lekin tepkini bosishning foydasi yo‘q edi. Ulkan it o‘lgan edi.

Ser Genri yiqilgan joyida hushsiz yotardi. Biz uning yoqasini yirtib ochdik va Xolms hech qanday jarohat belgisi yo‘qligini va qutqaruv o‘z vaqtida bo‘lganini ko‘rib, minnatdorlik duosini pichirladi. Do‘stimizning qovoqlari allaqachon titrar va u qimirlashga zaif urinardi. Lestreyd konyak flyagasini baronetning tishlari orasiga tiqdi va ikki qo‘rqib ketgan ko‘z bizga qaradi.

— Xudoyim! — pichirladi u. — Bu nima edi? Osmon nomi bilan, bu nima edi?

— U nima bo‘lmasin, o‘ldi, — dedi Xolms. — Oilaviy arvohni bir marta va abadiy tinchitdik.

Oldimizda cho‘zilib yotgan maxluq faqat kattaligi va kuchi bilan ham dahshatli edi. U sof qon izquvar ham, sof mastif ham emas edi; lekin ikkalasining aralashmasiga o‘xshardi — oriq, vahshiy va kichkina urg‘ochi sherdek katta. Hozir, o‘lim sukunatida ham, ulkan jag‘lari mavimsi alanga tomizayotgandek, kichik, chuqur botgan, shafqatsiz ko‘zlari esa olov bilan o‘ralgandek edi. Men qo‘limni yaltirayotgan tumshug‘iga qo‘ydim va ko‘targanimda o‘z barmoqlarim ham qorong‘ilikda tutab, yaltirab turardi.

— Fosfor, — dedim men.

— Undan tayyorlangan ayyorona aralashma, — dedi Xolms o‘lik hayvonni hidlab. — Uning hid bilish qobiliyatiga xalal berishi mumkin bo‘lgan hech qanday hid yo‘q. Sizni bu qo‘rquvga duchor qilganimiz uchun sizdan chuqur uzr so‘rashimiz kerak, ser Genri. Men itga tayyor edim, lekin bunday maxluqqa emas. Tuman esa uni kutib olishimizga kam vaqt qoldirdi.

— Hayotimni qutqardingiz.

— Avval uni xavf ostiga qo‘yib. Turishga kuchingiz yetadimi?

— Menga yana bir qultum konyak bering, har narsaga tayyor bo‘laman. Mana! Endi turishimga yordam bersangiz. Nima qilmoqchisiz?

— Sizni shu yerda qoldirmoqchimiz. Siz bugun kechqurun boshqa sarguzashtlarga yaroqli emassiz. Agar kutsangiz, birimiz siz bilan qasrga qaytamiz.

U oyoqqa turishga urinib gandiraklab ketdi; lekin u hali ham o‘likdek rangpar edi va har bir a’zosi titrardi. Biz unga qoyagacha yordam berdik, u yerda u yuzini qo‘llari bilan berkitib, titrab o‘tirdi.

— Endi sizni qoldirishimiz kerak, — dedi Xolms. — Ishimizning qolgan qismi bajarilishi kerak va har lahza muhim. Bizning ishimiz tayyor, endi bizga faqat odamimiz kerak.

— Uni uyda topishimiz mingdan bir ehtimol, — davom etdi u biz so‘qmoq bo‘ylab tez qaytar ekanmiz. — O‘sha o‘qlar unga o‘yin tugaganini aytgan bo‘lishi kerak.

— Biz biroz uzoqda edik, bu tuman ularni bo‘g‘gan bo‘lishi mumkin.

— U itni chaqirib olish uchun uning ortidan ergashgan — bunga ishonchingiz komil bo‘lsin. Yo‘q, yo‘q, u allaqachon ketgan! Lekin uyni qidirib, ishonch hosil qilamiz.

Old eshik ochiq edi, shuning uchun biz ichkariga otildik va yo‘lakda bizni kutib olgan hovliqib qolgan keksa xizmatkorning hayratiga xonadan xonaga shoshildik. Ovqatxonadan boshqa hech qayerda yorug‘lik yo‘q edi, lekin Xolms chiroqni ushlab oldi va uyning bironta burchagini tekshirmasdan qoldirmadi. Biz quvayotgan odamning hech qanday izini ko‘ra olmadik. Lekin yuqori qavatda yotoqxona eshiklaridan biri qulflangan edi.

— Bu yerda kimdir bor, — deb qichqirdi Lestreyd. — Qimirlashni eshityapman. Bu eshikni oching!

Ichkaridan zaif ingrash va shitirlash keldi. Xolms qulfning tepasiga oyog‘ining tagi bilan urdi va eshik lang ochildi. Qo‘lda to‘pponcha bilan uchalamiz xonaga otildik.

Lekin ichkarida biz ko‘rishni kutgan o‘sha umidsiz va qaysar yaramasning hech qanday izi yo‘q edi. Buning o‘rniga biz shunchalik g‘alati va shunchalik kutilmagan narsaga duch keldikki, bir lahza unga hayrat bilan tikilib qoldik.

Xona kichik muzeyga aylantirilgan edi va devorlar bo‘ylab bu murakkab va xavfli odamning dam olish mashg‘uloti bo‘lgan kapalak va kuyalar kolleksiyasi bilan to‘la bir nechta oyna qopqoqli qutilar qator turardi. Bu xonaning markazida tik to‘sin bor edi, u bir paytlar tomni kesib o‘tgan eski, qurt yegan yog‘och to‘singa tayanch sifatida qo‘yilgan edi. Bu ustunga bir qiyofa bog‘langan edi, uni mahkamlash uchun ishlatilgan choyshablarga shunchalik o‘ralgan va bekitilgan ediki, bir lahza uning erkakmi yoki ayolmi ekanini aytib bo‘lmasdi. Bitta sochiq bo‘ynidan o‘tib, ustunning orqasida bog‘langan edi. Boshqasi yuzning pastki qismini qoplab turar, uning ustidan esa ikki qora ko‘z — qayg‘u, sharmandalik va dahshatli savolga to‘la ko‘zlar — bizga qarab turardi. Bir daqiqada biz og‘iz bog‘ini yulib oldik, bog‘ichlarni yechdik va missis Steplton oldimizda polga cho‘kdi. Uning go‘zal boshi ko‘ksiga tushganda, men uning bo‘ynida qamchi zarbining aniq qizil izini ko‘rdim.

— Yirtqich! — deb qichqirdi Xolms. — Bu yoqqa, Lestreyd, konyak shishangizni bering! Uni kursiga o‘tqazing! U yomon muomala va holsizlikdan hushidan ketgan.

U yana ko‘zlarini ochdi.

— U xavfsizmi? — so‘radi u. — U qochib ketdimi?

— U bizdan qochib qutula olmaydi, xonim.

— Yo‘q, yo‘q, men erimni nazarda tutmadim. Ser Genri? U xavfsizmi?

— Ha.

— It-chi?

— U o‘ldi.

U uzoq, mamnun xo‘rsindi.

— Xudoga shukur! Xudoga shukur! Oh, bu yaramas! Qarang, menga qanday muomala qildi!

U qo‘llarini yenglaridan chiqarib ko‘rsatdi va biz dahshat bilan ularning hammasi ko‘karishlar bilan chipor bo‘lganini ko‘rdik.

— Lekin bu hech narsa — hech narsa! U qiynagan va harom qilgan narsa mening aqlim va qalbim. Men hammasiga — yomon muomalaga, yolg‘izlikka, aldovga to‘la hayotga, hamma narsaga chiday olardim, toki uning muhabbatiga ega ekanim umidiga yopishib tura olsam, lekin endi bilamanki, bunda ham men uning laqmasi va quroli bo‘lganman.

U gapirar ekan, ehtirosli yig‘ladi.

— Siz unga hech qanday yaxshilik tilamaysiz, xonim, — dedi Xolms. — Unda bizga uni qayerdan topishimizni ayting. Agar siz unga yovuzlikda hech yordam bergan bo‘lsangiz, endi bizga yordam bering va shu bilan gunohingizni yuvasiz.

— U qochishi mumkin bo‘lgan faqat bitta joy bor, — javob berdi u. — Botqoqning qalbidagi orolda eski qalay koni bor. U itini o‘sha yerda saqlardi va u yerda o‘ziga panoh bo‘lishi uchun tayyorgarlik ham ko‘rgan edi. U o‘sha yoqqa qochadi.

Tuman qatlami derazaga oq junday yopishib turardi. Xolms chiroqni unga tutdi.

— Qarang, — dedi u. — Bugun kechasi hech kim Grimpen botqog‘iga yo‘l topa olmaydi.

U kulib, qarsak chaldi. Uning ko‘zlari va tishlari shafqatsiz xursandchilikdan yaltiradi.

— U ichkariga yo‘l topishi mumkin, lekin hech qachon tashqariga chiqa olmaydi, — deb qichqirdi u. — Bugun kechasi yo‘l ko‘rsatuvchi tayoqlarni qanday ko‘radi? Biz ularni birga ekkan edik, u va men, botqoq orqali o‘tadigan yo‘lni belgilash uchun. Oh, qani endi bugun ularni sug‘urib tashlay olganimda edi. Shunda haqiqatan ham uni qo‘lingizga tushirgan bo‘lardingiz!

Tuman ko‘tarilguncha har qanday ta’qib behuda ekani bizga aniq edi. Shu orada biz Lestreydni uyning boshida qoldirdik, Xolms va men esa baronet bilan Baskervil-Xollga qaytdik. Stepltonlarning hikoyasini endi undan yashirib bo‘lmasdi, lekin u sevgan ayol haqidagi haqiqatni bilganda zarbani mardona qabul qildi. Lekin kechagi sarguzashtlarning zarbasi uning asablarini parchalab tashlagan edi va tong otmasdan u doktor Mortimerning qaramog‘ida yuqori isitma bilan alahsirab yotardi. Ikkalasiga ser Genri o‘sha shum mulkning egasi bo‘lishidan oldingi sog‘lom, baquvvat odamga qaytgunicha birga dunyo bo‘ylab sayohat qilish taqdir etilgan edi.

Endi men bu g‘alati hikoyaning yakuniga tezda yetib kelyapman, unda o‘quvchini hayotimizni shunchalik uzoq vaqt qorong‘ilashtirgan va shunchalik fojiali tarzda tugagan o‘sha qorong‘i qo‘rquvlar va noaniq taxminlarga sherik qilishga harakat qildim. It o‘lgan kechadan keyingi tongda tuman ko‘tarilgan edi va missis Steplton bizni ular botqoq orqali yo‘l topgan nuqtaga olib bordi. Uning bizni erining iziga qanday ishtiyoq va quvonch bilan solganini ko‘rib, bu ayolning hayoti qanchalik dahshatli bo‘lganini anglashimizga yordam berdi. Biz uni keng tarqalgan botqoqqa torayib kirib boradigan qattiq, torfli tuproqdan iborat ingichka yarim orol ustida turgan holda qoldirdik. Uning oxiridan boshlab u yer-bu yerga ekilgan kichik tayoq so‘qmoq begonaning yo‘lini to‘sgan o‘sha yashil qoplamali chuqurlar va iflos botqoqlar orasida bir qamish tupidan boshqasiga zig-zag qilib qanday ketishini ko‘rsatardi. Sassiq qamishlar va semiz, shilimshiq suv o‘simliklari yuzimizga chirish hidi va og‘ir, zaharli bug‘ urardi, noto‘g‘ri qadam esa bizni bir necha marta oyoqlarimiz atrofida yardlab yumshoq to‘lqinlar bilan silkinadigan qorong‘i, titroq botqoqqa sonimizgacha botirdi. Yurganimizda uning yopishqoq changali tovonlarimizni tortardi va biz unga botganimizda, go‘yo qandaydir yovuz qo‘l bizni o‘sha jirkanch chuqurliklarga tortayotgandek edi, u bizni ushlab turgan changal shunchalik shafqatsiz va maqsadli edi. Faqat bir marta biz bizdan oldin kimdir o‘sha xavfli yo‘ldan o‘tganining izini ko‘rdik. Uni balchiqdan yuqorida ushlab turgan paxtao‘t tupi orasidan qandaydir qorong‘i narsa chiqib turardi. Xolms uni ushlash uchun so‘qmoqdan chetga qadam qo‘yganida beligacha botdi va agar biz uni tortib chiqarish uchun u yerda bo‘lmaganimizda, u boshqa hech qachon qattiq yerga oyoq bosa olmasdi. U havoda eski qora botinkani ushlab turdi. Charmning ichki tomoniga «Meyers, Toronto» deb bosilgan edi.

— Loy vannasiga arziydi, — dedi u. — Bu do‘stimiz ser Genrining yo‘qolgan botinkasi.

— Steplton qochib ketayotganda uni bu yerga uloqtirgan.

— Aynan. U itni izga solish uchun ishlatgandan keyin uni qo‘lida saqlab qolgan. O‘yin tugaganini bilganida, hali ham uni changallagan holda qochdi. Va qochishining shu nuqtasida uni uloqtirib yubordi. Hech bo‘lmasa bilamizki, u bu yergacha xavfsiz yetib kelgan.

Lekin bundan ortiq narsani bilish bizga hech qachon nasib etmadi, garchi taxmin qilishimiz mumkin bo‘lgan ko‘p narsa bo‘lsa ham. Botqoqda oyoq izlarini topish imkoniyati yo‘q edi, chunki ko‘tarilayotgan loy ularning ichiga tezda sizib kirardi, lekin nihoyat botqoqning narigi tomonidagi qattiqroq yerga yetganimizda, hammamiz ularni ishtiyoq bilan qidirdik. Lekin ularning eng kichik izi ham ko‘zimizga tushmadi. Agar yer haqiqatni aytsa, Steplton o‘sha oxirgi kecha tuman orasidan kurashib intilgan o‘sha panoh oroliga hech qachon yetib bormagan. Katta Grimpen botqog‘ining qalbida qayerdadir, uni yutib yuborgan ulkan botqoqning iflos balchig‘i ostida bu sovuq va shafqatsiz qalbli odam abadiy ko‘milgan.

U o‘zining vahshiy ittifoqchisini yashirgan, botqoq bilan o‘ralgan orolda biz uning ko‘p izlarini topdik. Ulkan g‘ildirak va yarmigacha axlat bilan to‘lgan quduq tashlandiq konning joyini ko‘rsatardi. Uning yonida, shubhasiz, atrofdagi botqoqning sassiq hidi tufayli haydalib ketgan konchilar uychalarining qulab borayotgan qoldiqlari bor edi. Ulardan birida halqa va zanjir hamda bir uyum g‘ajilgan suyaklar hayvon qayerda qamalganini ko‘rsatardi. Vayronalar orasida unga jigarrang jun chigali yopishgan skelet yotardi.

— It! — dedi Xolms. — Voy-bo‘, jingalak junli spaniel. Bechora Mortimer sevimli itini boshqa hech qachon ko‘rmaydi. Xo‘sh, bu joyda biz allaqachon tushunib yetmagan biror sir bor deb o‘ylamayman. U itini yashira olardi, lekin uning ovozini o‘chira olmasdi va kunduzi ham eshitish yoqimli bo‘lmagan o‘sha faryodlar shundan kelib chiqqan. Favqulodda vaziyatda u itni Merripitdagi yordamchi binoda saqlay olardi, lekin bu doim xavf edi va u buni faqat barcha sa’y-harakatlarining yakuni deb hisoblagan o‘sha oliy kunda qilishga jur’at etdi. Qutichadagi bu pasta, shubhasiz, maxluq surtilgan yorug‘lik sochuvchi aralashma. Bu g‘oya, albatta, oilaviy do‘zax iti haqidagi hikoya va keksa ser Charlzni qo‘rqitib o‘ldirish istagidan kelib chiqqan. Bechora mahbus shaytonning, xuddi do‘stimiz kabi, va biz o‘zimiz ham qilishimiz mumkin bo‘lgandek, botqoqlikning qorong‘iligida izidan sakrab kelayotgan bunday maxluqni ko‘rganda yugurib, qichqirganiga ajablanmaslik kerak. Bu ayyorona hiyla edi, chunki qurboningni o‘limga haydash imkoniyatidan tashqari, qaysi dehqon botqoqlikda bunday maxluqni ko‘rsa, ko‘pchilik ko‘rgan bo‘lganidek, uni juda yaqindan tekshirishga jur’at etardi? Men buni Londonda aytgan edim, Uotson, va hozir yana aytaman: biz hech qachon ana u yerda yotgan odamdan ko‘ra xavfliroq odamni ovlashga yordam bermaganmiz.

U uzun qo‘lini qizg‘ish-jigarrang botqoqlik yonbag‘irlariga qo‘shilib ketguncha cho‘zilib yotgan yashil dog‘li botqoqning ulkan chipor kengligi tomon silkitdi.$kitap$, 1999) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'uz', 14, $kitap$15. Orqaga nazar$kitap$, $kitap$Noyabr oxiri edi, Xolms va men xom va tumanli kechada Beyker-stritdagi mehmonxonamizda lovullab yonayotgan kaminning ikki tomonida o‘tirardik. Devonshirga tashrifimizning fojiali yakunidan beri u g‘oyat muhim ikki ish bilan band bo‘lgan edi: birinchisida u Nonparel klubining mashhur karta janjaliga aloqador polkovnik Apvudning jirkanch xatti-harakatini fosh qilgan, ikkinchisida esa o‘gay qizi madmuazel Karerning o‘limi bilan bog‘liq holda ustida osilib turgan qotillik ayblovidan baxtsiz madam Monpansyeni himoya qilgan edi; eslanganidek, o‘sha yosh xonim olti oydan keyin Nyu-Yorkda tirik va turmushga chiqqan holda topilgan edi. Do‘stim ketma-ket qiyin va muhim ishlarda erishgan muvaffaqiyatidan juda yaxshi kayfiyatda edi, shuning uchun men uni Baskervil sirining tafsilotlarini muhokama qilishga ko‘ndira oldim. Men bu imkoniyatni sabr bilan kutgan edim, chunki u hech qachon ishlarning bir-biriga aralashishiga yo‘l qo‘ymasligini va uning tiniq va mantiqiy aqli hozirgi ishidan uzilib, o‘tmish xotiralari ustida to‘xtalmasligini bilardim. Lekin ser Genri va doktor Mortimer Londonda, uning parchalangan asablarini tiklash uchun tavsiya etilgan o‘sha uzoq sayohatga yo‘lda edilar. Ular o‘sha kuni tushdan keyin bizni yo‘qlab kelishgan edi, shuning uchun bu mavzuning muhokama uchun ko‘tarilishi tabiiy edi.

— Voqealarning butun rivoji, — dedi Xolms, — o‘zini Steplton deb atagan odam nuqtai nazaridan oddiy va to‘g‘ri edi, garchi boshida uning harakatlari motivlarini bilish uchun hech qanday vositaga ega bo‘lmagan va faktlarning faqat bir qismini bila olgan bizga hammasi g‘oyat murakkab ko‘ringan bo‘lsa ham. Men missis Steplton bilan ikki marta suhbatlashish imkoniga ega bo‘ldim va ish endi shunchalik to‘liq oydinlashdiki, biz uchun sir bo‘lib qolgan biror narsa borligini bilmayman. Ishlar ro‘yxatimda B sarlavhasi ostida bu masala bo‘yicha bir nechta qaydlarni topasiz.

— Ehtimol, voqealar rivojini menga xotirangizdan qisqacha bayon qilib berarsiz.

— Albatta, garchi barcha faktlarni xayolimda saqlab yurganimga kafolat bera olmasam ham. Kuchli aqliy jamlanish o‘tgan narsani o‘chirib tashlashning g‘alati usuliga ega. Ishini besh barmog‘idek biladigan va mutaxassis bilan uning o‘z sohasida bahslasha oladigan advokat sudlarda bir-ikki hafta o‘tkazgach, hammasi yana boshidan chiqib ketganini ko‘radi. Shunday qilib, mening har bir ishim oldingisini siqib chiqaradi va madmuazel Karer mening Baskervil-Xoll haqidagi xotiramni xiralashtirdi. Ertaga mening e’tiborimga boshqa kichik muammo taqdim etilishi mumkin, u ham o‘z navbatida go‘zal fransuz xonimni va badnom Apvudni siqib chiqaradi. Lekin it ishiga kelsak, men sizga voqealar rivojini iloji boricha aniq beraman, siz esa men unutgan biror narsani taklif qilasiz.

Mening surishtiruvlarim hech qanday shubhasiz oilaviy portret yolg‘on gapirmaganini va bu yigit haqiqatan ham Baskervil bo‘lganini ko‘rsatadi. U ser Charlzning ukasi, yomon obro‘ bilan Janubiy Amerikaga qochgan va u yerda uylanmay o‘lgan deb aytilgan o‘sha Rodjer Baskervilning o‘g‘li edi. Aslida u uylangan va bitta farzandi bo‘lgan — haqiqiy ismi otasinikiga o‘xshash bu yigit. U Kosta-Rikaning go‘zallaridan biri Beril Garsiyaga uylandi va ancha davlat pulini o‘zlashtirib, ismini Vandelerga o‘zgartirdi va Angliyaga qochdi, u yerda Yorkshirning sharqida maktab ochdi. Uning aynan shu ish turiga urinishining sababi, u vatanga qaytish yo‘lida sil kasaliga chalingan o‘qituvchi bilan tanishgan va korxonani muvaffaqiyatli qilish uchun bu odamning qobiliyatidan foydalangan edi. Lekin o‘qituvchi Freyzer vafot etdi va yaxshi boshlangan maktab obro‘sizlikdan sharmandalikka botdi. Vandelerlar ismlarini Steplton deb o‘zgartirishni qulay deb topdilar va u boyligining qoldiqlarini, kelajak rejalarini va entomologiyaga bo‘lgan qiziqishini Angliya janubiga olib keldi. Britaniya muzeyida men uning bu sohada tan olingan mutaxassis ekanini va Vandeler nomi u Yorkshir kunlarida birinchi bo‘lib ta’riflagan ma’lum bir kuyaga abadiy biriktirilganini bildim.

Endi biz uning hayotining bizni shunchalik qiziqtirgan qismiga keldik. Yigit, aftidan, surishtirib, o‘zi bilan qimmatbaho mulk o‘rtasida faqat ikki hayot turganini bilgan. U Devonshirga borganida, menimcha, uning rejalari g‘oyat noaniq edi, lekin u boshidanoq yomonlik niyat qilgani xotinini singlisi qiyofasida o‘zi bilan olib borganidan aniq. Undan qopqon sifatida foydalanish g‘oyasi aniq allaqachon uning xayolida edi, garchi u fitnasining tafsilotlari qanday tartibga solinishini aniq bilmagan bo‘lishi mumkin. U oxir-oqibat mulkka ega bo‘lishni niyat qilgan va bu maqsad uchun har qanday quroldan foydalanishga va har qanday xavfga borishga tayyor edi. Uning birinchi ishi ota-bobolar uyiga imkon qadar yaqin joylashish, ikkinchisi esa ser Charlz Baskervil va qo‘shnilar bilan do‘stlik o‘rnatish edi.

Baronetning o‘zi unga oilaviy it haqida aytib berdi va shu tariqa o‘z o‘limiga yo‘l ochdi. Men uni Steplton deb atashda davom etaman, Steplton keksa odamning yuragi zaif ekanini va zarba uni o‘ldirishini bilardi. Shuncha narsani u doktor Mortimerdan bilib olgan edi. U yana ser Charlz xurofotchi ekanini va bu dahshatli rivoyatni juda jiddiy qabul qilganini eshitgan edi. Uning zukko aqli darhol baronetni o‘ldirish mumkin bo‘lgan, lekin aybni haqiqiy qotilga yuklash deyarli imkonsiz bo‘ladigan yo‘lni taklif qildi.

G‘oyani o‘ylab topgach, u uni katta nafislik bilan amalga oshirishga kirishdi. Oddiy fitnachi vahshiy it bilan ishlashdan qanoatlangan bo‘lardi. Maxluqni shaytoniy qilish uchun sun’iy vositalardan foydalanish uning tomonidan dahoning chaqnashi edi. Itni u Londonda Fulxem-rouddagi savdogarlar Ross va Menglsdan sotib oldi. Bu ularning qo‘lidagi eng kuchli va eng vahshiy it edi. U uni Shimoliy Devon temir yo‘li orqali olib keldi va hech qanday gap-so‘zga sabab bo‘lmasdan uyga yetkazish uchun botqoqlik bo‘ylab katta masofani piyoda bosib o‘tdi. U hasharot ovlari chog‘ida Grimpen botqog‘iga kirib borishni allaqachon o‘rgangan edi va shu tariqa maxluq uchun xavfsiz yashirinish joyini topgan edi. U uni o‘sha yerda saqladi va o‘z imkoniyatini kutdi.

Lekin u ancha vaqtgacha kelmadi. Keksa janobni kechasi o‘z yerlaridan tashqariga aldab chiqarib bo‘lmasdi. Steplton bir necha marta iti bilan pistirmada yotdi, lekin natijasiz. Aynan shu samarasiz izlanishlar paytida uni, aniqrog‘i uning ittifoqchisini dehqonlar ko‘rib qolishdi va dev it rivoyati yangi tasdiq oldi. U xotini ser Charlzni halokatga aldab olib boradi deb umid qilgan edi, lekin bu masalada u kutilmaganda mustaqil bo‘lib chiqdi. U keksa janobni dushmaniga topshirishi mumkin bo‘lgan sentimental munosabatga chalg‘itishga urinmadi. Tahdidlar va hatto, aytishdan afsuslanaman, kaltaklar ham uni joyidan qo‘zg‘ata olmadi. U bu ish bilan hech qanday aloqasi bo‘lishini istamadi va bir muddat Steplton boshi berk ko‘chada qoldi.

U qiyinchiliklaridan chiqish yo‘lini tasodifan topdi: unga do‘stlik his qilgan ser Charlz bu baxtsiz ayol, missis Lora Layons ishida uni o‘z xayr-ehsonining vakili qildi. O‘zini bo‘ydoq erkak sifatida ko‘rsatib, u ayol ustidan to‘liq ta’sirga ega bo‘ldi va agar u eridan ajrashsa, unga uylanishini tushuntirdi. Uning rejalari ser Charlz doktor Mortimerning maslahati bilan qasrni tark etmoqchi ekanini bilgach, to‘satdan avjiga chiqdi, u o‘zi ham bu fikrga qo‘shilgandek ko‘rinardi. U darhol harakat qilishi kerak edi, aks holda qurboni uning qo‘lidan chiqib ketishi mumkin edi. Shuning uchun u missis Layonsga bu xatni yozishga bosim o‘tkazdi, unda keksa odamdan Londonga jo‘nab ketishidan oldingi kechqurun u bilan uchrashishni iltijo qilingan edi. Keyin u yolg‘on dalil bilan uning borishiga to‘sqinlik qildi va shu tariqa o‘zi kutgan imkoniyatga ega bo‘ldi.

Kechqurun Kum-Treysidan qaytib, u itini olishga, unga do‘zaxiy bo‘yog‘ini surtishga va yirtqichni keksa janobni kutib turgan holda topishiga asosi bo‘lgan darvozaga olib kelishga ulgurdi. Egasi qo‘zg‘atgan it darvoza ustidan sakrab o‘tdi va tis xiyoboni bo‘ylab qichqirib qochgan baxtsiz baronetni quvdi. O‘sha g‘amgin tunnelda alangali jag‘lari va yonib turgan ko‘zlari bilan qurbonining ortidan sakrab borayotgan o‘sha ulkan qora maxluqni ko‘rish haqiqatan ham dahshatli manzara bo‘lgan bo‘lsa kerak. U xiyobon oxirida yurak xastaligi va dahshatdan yiqilib o‘ldi. Baronet yo‘lakdan yugurganida it maysali chetda qolgan edi, shuning uchun odamnikidan boshqa iz ko‘rinmasdi. Uning qimirlamay yotganini ko‘rib, maxluq, ehtimol, uni hidlash uchun yaqinlashgan, lekin uni o‘lik topib, yana orqaga burilgan. Aynan o‘shanda u doktor Mortimer haqiqatan ham kuzatgan izni qoldirdi. It chaqirib olindi va Grimpen botqog‘idagi iniga shoshilinch olib ketildi va hukumat organlarini hayron qoldirgan, atrofni xavotirga solgan va oxir-oqibat ishni bizning kuzatuv doiramizga olib kelgan sir qoldi.

Ser Charlz Baskervilning o‘limi haqida shuncha. Uning shaytoniy ayyorligini ko‘rasiz, chunki haqiqatan ham haqiqiy qotilga qarshi ish qurish deyarli imkonsiz bo‘lardi. Uning yagona sherigi uni hech qachon fosh qila olmaydigan biri edi va hiylaning g‘ayritabiiy, aqlga sig‘mas tabiati uni yanada samaraliroq qilishga xizmat qilardi. Ishga aloqador ikkala ayol — missis Steplton va missis Lora Layons — Stepltonga nisbatan kuchli shubha bilan qoldilar. Missis Steplton uning keksa odamga nisbatan niyatlari borligini va itning mavjudligini ham bilardi. Missis Layons bularning hech birini bilmasdi, lekin o‘lim faqat unga ma’lum bo‘lgan bekor qilinmagan uchrashuv vaqtida sodir bo‘lganidan ta’sirlangan edi. Lekin ikkalasi ham uning ta’siri ostida edi va undan qo‘rqadigan hech narsasi yo‘q edi. Vazifasining birinchi yarmi muvaffaqiyatli bajarildi, lekin qiyinroq qismi hali ham qolgan edi.

Steplton Kanadadagi merosxo‘rning mavjudligini bilmagan bo‘lishi mumkin. Har holda, u buni tez orada do‘sti doktor Mortimerdan bilib olardi va Genri Baskervilning kelishi haqidagi barcha tafsilotlarni undan eshitdi. Stepltonning birinchi g‘oyasi Kanadadan kelgan bu yosh begonani Devonshirga umuman kelmasdan Londonda o‘ldirish mumkin degan fikr edi. U xotiniga keksa odamga tuzoq qo‘yishda yordam berishdan bosh tortganidan beri ishonmasdi va uning ustidan ta’sirini yo‘qotishdan qo‘rqib, uni uzoq vaqt ko‘zidan qochirishga jur’at etmasdi. Aynan shu sababdan u uni o‘zi bilan Londonga olib bordi. Bilishimcha, ular Kreyven-stritdagi Meksboro xususiy mehmonxonasida to‘xtashgan, bu aslida mening agentim dalil izlab kirgan mehmonxonalardan biri edi. Bu yerda u xotinini xonasida qamab qo‘ydi, o‘zi esa soqol taqib, doktor Mortimerni Beyker-stritgacha, keyin esa stansiyaga va Nortumberlend mehmonxonasiga kuzatib bordi. Xotini uning rejalaridan biroz xabardor edi; lekin u eridan shunchalik qo‘rqardiki — shafqatsiz kaltaklarga asoslangan qo‘rquv — xavf ostida ekanini bilgan odamni ogohlantirish uchun xat yozishga jur’at etmadi. Agar xat Stepltonning qo‘liga tushsa, uning o‘z hayoti xavfsiz bo‘lmasdi. Oxir-oqibat, bilganimizdek, u xabarni tashkil etadigan so‘zlarni kesib olish va xat manzilini o‘zgartirilgan qo‘lyozmada yozish usulini qo‘lladi. Xat baronetga yetib bordi va unga xavf haqida birinchi ogohlantirishni berdi.

Stepltonga ser Genrining kiyimlaridan biror narsani olish juda zarur edi, shunda agar itdan foydalanishga majbur bo‘lsa, uni doim izga solish vositasiga ega bo‘lardi. O‘ziga xos tezkorlik va jasorat bilan u darhol bunga kirishdi va mehmonxonaning poyabzal tozalovchisi yoki xona xizmatkori uning rejasida yordam berish uchun yaxshi pora olganiga shubha qila olmaymiz. Lekin tasodifan unga birinchi olib kelingan botinka yangi edi va shuning uchun uning maqsadi uchun yaroqsiz edi. Keyin u uni qaytartirdi va boshqasini oldi — bu juda ibratli voqea, chunki bu mening xayolimda biz haqiqiy it bilan ish ko‘rayotganimizni qat’iy isbotladi, chunki boshqa hech qanday faraz eski botinkani olishga bo‘lgan bu tashvishni va yangisiga bo‘lgan befarqlikni tushuntira olmasdi. Voqea qanchalik g‘ayrioddiy va g‘aroyib bo‘lsa, u shunchalik sinchiklab tekshirilishga loyiq va ishni chalkashtirayotgandek ko‘ringan nuqta, tegishli tarzda o‘ylab ko‘rilib, ilmiy yondashilganda, uni oydinlashtirishi ehtimoli eng katta bo‘lgan nuqtadir.

Keyin ertasi kuni ertalab do‘stlarimizning tashrifi bo‘ldi, ularni doim aravadagi Steplton kuzatib bordi. Uning xonalarimizni va tashqi ko‘rinishimni bilishidan, shuningdek umumiy xatti-harakatidan, men Stepltonning jinoyat yo‘li faqat shu yagona Baskervil ishi bilan cheklanmagan deb o‘ylashga moyilman. So‘nggi uch yil ichida g‘arbiy grafliklarda to‘rtta katta o‘g‘irlik sodir bo‘lgani va ularning hech birida hech qanday jinoyatchi hibsga olinmagani ibratli. Ularning oxirgisi, may oyida Folkston-Kortda, niqobli va yolg‘iz o‘g‘rini ustidan chiqqan xizmatkor bolani sovuqqonlik bilan otib tashlash bilan ajralib turardi. Shubha qilmaymanki, Steplton o‘zining kamayib borayotgan mablag‘larini shu tarzda to‘ldirgan va yillar davomida umidsiz va xavfli odam bo‘lgan.

O‘sha kuni ertalab u bizdan shunchalik muvaffaqiyatli qochib ketganida uning topqirligining namunasini va aravakash orqali menga o‘z ismimni qaytarib yuborishdagi jasoratini ko‘rdik. O‘sha paytdan boshlab u men Londonda ishni o‘z qo‘limga olganimni va shuning uchun u yerda unga hech qanday imkoniyat yo‘qligini tushundi. U Dartmurga qaytdi va baronetning kelishini kutdi.

— Bir daqiqa! — dedim men. — Siz, shubhasiz, voqealar ketma-ketligini to‘g‘ri ta’rifladingiz, lekin bitta nuqtani izohsiz qoldirdingiz. Egasi Londonda bo‘lganida itga nima bo‘ldi?

— Men bu masalaga biroz e’tibor berdim va u shubhasiz muhim. Stepltonning sirdoshi borligiga hech qanday shubha bo‘lishi mumkin emas, garchi u barcha rejalarini u bilan baham ko‘rib, o‘zini uning qo‘liga topshirgani ehtimoldan yiroq bo‘lsa ham. Merripit-Xausda Antoni ismli keksa xizmatkor bor edi. Uning Stepltonlar bilan aloqasini bir necha yil orqaga, maktab o‘qituvchiligi kunlariga qadar kuzatish mumkin, shuning uchun u xo‘jayini va bekasi aslida er va xotin ekanini bilgan bo‘lishi kerak. Bu odam g‘oyib bo‘ldi va mamlakatdan qochib ketdi. Antoni Angliyada keng tarqalgan ism emasligi, Antonio esa barcha ispan yoki ispan-amerika mamlakatlarida keng tarqalgani ibratli. Bu odam, xuddi missis Steplton kabi, yaxshi inglizcha gapirardi, lekin g‘alati duduq talaffuz bilan. Men o‘zim bu keksa odamning Steplton belgilagan so‘qmoq bo‘ylab Grimpen botqog‘ini kesib o‘tganini ko‘rganman. Shuning uchun xo‘jayini yo‘qligida itga u qaragan bo‘lishi juda ehtimol, garchi u yirtqich qanday maqsadda ishlatilganini hech qachon bilmagan bo‘lishi mumkin.

Keyin Stepltonlar Devonshirga ketishdi, u yerga tez orada ser Genri va siz ularning ortidan keldingiz. Endi o‘sha paytda mening o‘zim qanday ahvolda bo‘lganim haqida bir so‘z. Ehtimol, eslarsiz, men bosma so‘zlar yopishtirilgan qog‘ozni tekshirganimda suv belgisini sinchiklab qidirgan edim. Buni qilar ekanman, uni ko‘zlarimdan bir necha dyuym masofada tutdim va oq yasmin deb ataladigan atirning zaif hidini sezdim. Jinoyat bo‘yicha mutaxassis bir-biridan ajrata olishi juda zarur bo‘lgan yetmish beshta atir bor va mening o‘z tajribamda bir necha marta ishlar ularni tezda tanib olishga bog‘liq bo‘lgan. Hid xonimning borligiga ishora qilardi va fikrlarim allaqachon Stepltonlar tomon burila boshladi. Shunday qilib, men g‘arbiy grafliklarga borishimizdan oldinoq itga ishonch hosil qilgan va jinoyatchini taxmin qilgan edim.

Mening o‘yinim Stepltonni kuzatish edi. Lekin agar siz bilan bo‘lsam, buni qila olmasligim aniq edi, chunki u qattiq hushyor bo‘lardi. Shuning uchun men hammani, jumladan sizni ham aldadim va Londonda bo‘lishim kerak deb hisoblanganida yashirincha bu yerga keldim. Mening qiyinchiliklarim siz tasavvur qilganchalik katta emas edi, garchi bunday arzimas tafsilotlar hech qachon ishni tergov qilishga xalal bermasligi kerak. Men asosan Kum-Treysida qoldim va botqoqlikdagi kulbadan faqat harakat sahnasiga yaqin bo‘lish zarur bo‘lganda foydalandim. Kartrayt men bilan kelgan edi va qishloq bolasi qiyofasida menga katta yordam berdi. Men oziq-ovqat va toza kiyim uchun unga qaram edim. Men Stepltonni kuzatganimda, Kartrayt tez-tez sizni kuzatardi, shuning uchun men barcha iplarni qo‘limda ushlab tura oldim.

Men sizga hisobotlaringiz menga tez yetib kelganini, Beyker-stritdan Kum-Treysiga darhol yuborilganini allaqachon aytgan edim. Ular menga katta xizmat qildi, ayniqsa Stepltonning tasodifan haqiqatni aytgan o‘sha tarjimai holi parchasi. Men erkak va ayolning shaxsini aniqlay oldim va nihoyat qanday ahvolda ekanimni aniq bildim. Ish qochoq mahbus voqeasi va u bilan Berrimorlar o‘rtasidagi munosabatlar tufayli ancha murakkablashgan edi. Buni ham siz juda samarali tarzda oydinlashtirdingiz, garchi men allaqachon o‘z kuzatuvlarimdan xuddi shu xulosalarga kelgan bo‘lsam ham.

Siz meni botqoqlikda topganingizda men butun ish haqida to‘liq bilimga ega edim, lekin hakamlar hay’atiga taqdim etiladigan ishim yo‘q edi. Hatto Stepltonning o‘sha kechasi ser Genriga qilgan, baxtsiz mahbusning o‘limi bilan tugagan urinishi ham odamimizga qarshi qotillikni isbotlashda bizga ko‘p yordam bermadi. Uni jinoyat ustida qo‘lga olishdan boshqa iloj yo‘qdek tuyulardi va buni qilish uchun biz ser Genridan, yolg‘iz va ko‘rinishidan himoyasiz holda, o‘lja sifatida foydalanishimiz kerak edi. Biz shunday qildik va mijozimizga og‘ir zarba berish evaziga ishimizni yakunlashga va Stepltonni halokatga haydashga muvaffaq bo‘ldik. Ser Genrining bunga duchor bo‘lishi, tan olishim kerak, ishni boshqarishimdagi qusur, lekin biz yirtqich namoyish etgan dahshatli va falaj qiluvchi manzarani oldindan ko‘rishga hech qanday vositaga ega emas edik, uning bizga bunchalik qisqa vaqt ichida otilib chiqishiga imkon bergan tumanni ham oldindan aytib bera olmasdik. Biz maqsadimizga erishdik, uning bahosi esa, mutaxassis ham, doktor Mortimer ham meni ishontirib aytishicha, vaqtinchalik bo‘ladi. Uzoq sayohat do‘stimizga nafaqat parchalangan asablaridan, balki yaralangan tuyg‘ularidan ham tuzalishiga imkon berishi mumkin. Uning xonimga bo‘lgan muhabbati chuqur va samimiy edi va u uchun bu qora ishning eng qayg‘uli tomoni uning undan aldangani edi.

Faqat uning butun davomida o‘ynagan rolini ko‘rsatish qoladi. Stepltonning uning ustida muhabbat yoki qo‘rquv, yoki juda ehtimol, ikkalasi bo‘lishi mumkin bo‘lgan ta’siri borligiga hech qanday shubha bo‘lishi mumkin emas, chunki ular aslo bir-biriga zid tuyg‘ular emas. Har holda, bu ta’sir mutlaqo samarali edi. Uning buyrug‘i bilan u uning singlisi sifatida yurishga rozi bo‘ldi, garchi u uni qotillikda to‘g‘ridan-to‘g‘ri sherik qilishga urinib ko‘rganida, uning ustidagi hokimiyatining chegaralarini topgan bo‘lsa ham. U erini ayblamasdan ser Genrini qanchalik ogohlantira olsa, shunchalik ogohlantirishga tayyor edi va qayta-qayta buni qilishga urindi. Stepltonning o‘zi ham rashk qila oladigan odamga o‘xshaydi va u baronetning xonimga xushomad qilayotganini ko‘rganida, garchi bu o‘zining rejasining bir qismi bo‘lsa ham, o‘zini tutishi juda ustalik bilan yashirgan olovli qalbini fosh qilgan ehtirosli portlash bilan aralashmasdan turolmadi. Yaqinlikni rag‘batlantirish orqali u ser Genrining tez-tez Merripit-Xausga kelishini va ertami-kechmi o‘zi istagan imkoniyatni olishini ta’minladi. Lekin inqiroz kuni uning xotini to‘satdan unga qarshi chiqdi. U mahbusning o‘limi haqida biror narsa bilib qolgan edi va ser Genri kechki ovqatga keladigan kechqurun it yordamchi binoda saqlanayotganini bilardi. U erini rejalashtirgan jinoyati uchun aybladi va g‘azabli sahna bo‘lib o‘tdi, unda u unga birinchi marta muhabbatida raqibi borligini ko‘rsatdi. Uning sadoqati bir lahzada achchiq nafratga aylandi va u uning o‘zini fosh qilishini ko‘rdi. Shuning uchun u ser Genrini ogohlantirishga imkoniyati bo‘lmasligi uchun uni bog‘lab qo‘ydi va, shubhasiz, butun atrof baronetning o‘limini oilasining la’natiga bog‘laganida, albatta shunday qilishardi, xotinini yana o‘ziga qaytarib, sodir bo‘lgan faktni qabul qilishga va bilganlari haqida jim turishga ko‘ndira olaman deb umid qildi. Menimcha, bunda u har holda xato hisob-kitob qildi va agar biz u yerda bo‘lmaganimizda ham, uning taqdiri baribir hal bo‘lgan bo‘lardi. Ispan qonli ayol bunday haqoratni bunchalik oson kechirmaydi. Endi, aziz Uotson, qaydlarimga murojaat qilmasdan, sizga bu g‘alati ish haqida batafsilroq ma’lumot bera olmayman. Biror muhim narsa izohsiz qolgan deb bilmayman.

— U ser Genrini keksa amakisini qo‘rqoq it bilan qo‘rqitganidek qo‘rqitib o‘ldirishni umid qila olmasdi.

— Yirtqich vahshiy va yarim och edi. Agar uning tashqi ko‘rinishi qurbonini qo‘rqitib o‘ldirmasa ham, hech bo‘lmasa ko‘rsatilishi mumkin bo‘lgan qarshilikni falaj qilardi.

— Shubhasiz. Faqat bitta qiyinchilik qoladi. Agar Steplton merosga ega bo‘lganida, u, merosxo‘r, mulkka bunchalik yaqin joyda boshqa ism ostida e’lon qilinmasdan yashaganini qanday tushuntirardi? Shubha va surishtiruvga sabab bo‘lmasdan uni qanday talab qila olardi?

— Bu jiddiy qiyinchilik va qo‘rqamanki, uni hal qilishimni kutganingizda haddan tashqari ko‘p narsa so‘rayapsiz. O‘tmish va hozirgi zamon mening tergovim doirasida, lekin odam kelajakda nima qilishi mumkinligi javob berish qiyin bo‘lgan savol. Missis Steplton erining bu muammoni bir necha marta muhokama qilganini eshitgan. Uchta mumkin bo‘lgan yo‘l bor edi. U mulkni Janubiy Amerikadan talab qilishi, u yerdagi Britaniya hukumati organlari oldida shaxsini tasdiqlashi va shu tariqa boylikni Angliyaga umuman kelmasdan olishi mumkin edi; yoki u Londonda bo‘lishi kerak bo‘lgan qisqa vaqt davomida puxta niqob qabul qilishi mumkin edi; yoki yana, u sherigiga dalillar va hujjatlarni berib, uni merosxo‘r sifatida qo‘yib, uning daromadining ma’lum bir qismiga da’vosini saqlab qolishi mumkin edi. U haqida bilganlarimizdan shubha qila olmaymizki, u qiyinchilikdan chiqishning biror yo‘lini topgan bo‘lardi. Endi, aziz Uotson, bizda bir necha hafta og‘ir ish bo‘ldi va bir oqshom uchun, menimcha, fikrlarimizni yoqimliroq yo‘nalishlarga burishimiz mumkin. Menda «Gugenotlar» operasi uchun loja bor. De Reske aka-ukalarni eshitganmisiz? Unda yarim soat ichida tayyor bo‘lishingizni iltimos qilsam maylimi, yo‘lda Marchinining restoraniga kirib, yengil kechki ovqat qilamiz.

TAMOM$kitap$, 1924) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
