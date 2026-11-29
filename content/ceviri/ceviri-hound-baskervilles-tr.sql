-- Baskerville’lerin Köpeği (tr) — Fısıltı çevirisi, asıl metin kamu malı (A. Conan Doyle, ö. 1930)
begin;
insert into public.editions (book_id, lang, title) values ('hound-baskervilles', 'tr', $kitap$Baskerville’lerin Köpeği$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'hound-baskervilles' and lang = 'tr' and idx >= 15;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 0, $kitap$1. Bay Sherlock Holmes$kitap$, $kitap$Sabahları genellikle çok geç kalkan Bay Sherlock Holmes —ki bütün geceyi uyanık geçirdiği, hiç de seyrek olmayan günler bunun dışındaydı— kahvaltı masasında oturuyordu. Ben şöminenin önündeki halının üzerinde durmuş, önceki akşam ziyaretçimizin unutup gittiği bastonu elime almıştım. Güzel, kalın, başı topuz biçiminde, “Penang avukatı” denen türden bir bastondu. Topuzun hemen altında, neredeyse bir parmak eninde, geniş bir gümüş halka vardı. Üzerine “C.C.H.’deki dostlarından James Mortimer’e, M.R.C.S.” yazısı ve “1884” tarihi kazınmıştı. Eski usul aile hekimlerinin taşıdığı türden bir bastondu tam: ağırbaşlı, sağlam ve insana güven veren.

“Evet Watson, ne çıkarıyorsun bundan?”

Holmes sırtı bana dönük oturuyordu ve ne yaptığımı ona hiçbir biçimde belli etmemiştim.

“Ne yaptığımı nereden bildin? Galiba ensende de gözlerin var.”

“En azından önümde iyi parlatılmış, gümüş kaplama bir cezve var,” dedi. “Ama söyle bakalım Watson, ziyaretçimizin bastonundan ne çıkarıyorsun? Adamı kaçırmak gibi bir talihsizliğe uğradığımıza ve ne için geldiğini de bilmediğimize göre, bu tesadüfi hatıra önem kazanıyor. Şunu inceleyerek adamı gözümün önünde canlandır bakalım.”

“Bence,” dedim, arkadaşımın yöntemlerini elimden geldiğince izleyerek, “Dr. Mortimer başarılı, yaşlıca bir hekim; çevresinde de saygı görüyor, yoksa onu tanıyanlar ona böyle bir takdir nişanı vermezdi.”

“Güzel!” dedi Holmes. “Mükemmel!”

“Ayrıca büyük ihtimalle bir taşra hekimi; hasta ziyaretlerinin çoğunu da yürüyerek yapıyor.”

“Neden öyle?”

“Çünkü bu baston aslında çok gösterişli olduğu hâlde o kadar hırpalanmış ki bir şehir hekiminin bunu taşıdığını hiç düşünemiyorum. Ucundaki kalın demir halka aşınmış; demek ki bununla çok yol yürümüş.”

“Tamamen yerinde!” dedi Holmes.

“Sonra bir de şu ‘C.C.H.’deki dostları’ meselesi var. Bence bu, ‘Bilmem ne Avı’ gibi bir şey; yerel bir av kulübü. Muhtemelen üyelerine cerrah olarak yardım etmiş, onlar da karşılığında ona küçük bir hediye vermişler.”

“Doğrusu Watson, bugün kendini aştın,” dedi Holmes, sandalyesini geri itip bir sigara yakarak. “Şunu söylemeliyim ki benim küçük başarılarım hakkında yazma inceliğini gösterdiğin bütün hikâyelerde kendi yeteneklerini hep küçümsedin. Belki kendin ışık saçmıyorsun ama ışığı ileten birisin. Bazı insanlar dâhi olmadıkları hâlde dâhiliği uyandırmakta olağanüstü bir güce sahiptir. İtiraf edeyim azizim, sana çok şey borçluyum.”

Daha önce hiç böyle bir şey söylememişti ve itiraf etmeliyim ki sözleri beni çok sevindirdi; çünkü ona duyduğum hayranlığa ve yöntemlerini insanlara tanıtma çabalarıma karşı kayıtsızlığı sık sık canımı sıkmıştı. Onun sistemini, onayını kazanacak biçimde uygulayabilecek kadar öğrenmiş olmaktan da gurur duydum. Bastonu elimden aldı ve birkaç dakika çıplak gözle inceledi. Sonra merak dolu bir yüz ifadesiyle sigarasını bıraktı, bastonu pencereye götürdü ve bu kez bir büyüteçle yeniden baktı.

“İlginç, ama basit,” dedi en sevdiği kanepe köşesine dönerken. “Bastonun üzerinde kesinlikle bir iki ipucu var. Bize birkaç çıkarım için zemin sağlıyor.”

“Gözümden bir şey mi kaçtı?” diye sordum biraz kendini beğenmiş bir tavırla. “Umarım önemli bir şeyi atlamamışımdır?”

“Korkarım, sevgili Watson, vardığın sonuçların çoğu yanlıştı. Beni harekete geçirdiğini söylerken, açık konuşmak gerekirse, senin hatalarını fark ederken zaman zaman doğruya yönlendirildiğimi kastetmiştim. Bu kez tamamen yanıldığını söylemiyorum. Adam kesinlikle bir taşra hekimi. Ve epey yürüyor.”

“Demek haklıymışım.”

“O kadarıyla.”

“Ama hepsi bu kadar.”

“Hayır, hayır sevgili Watson, hepsi bu kadar değil, hem de hiç değil. Örneğin bir hekime verilen hediyenin bir av kulübünden çok bir hastaneden gelmesinin daha olası olduğunu söyleyebilirim. Hastanenin adının önüne ‘C.C.’ harfleri konunca da akla pek doğal olarak ‘Charing Cross’ geliyor.”

“Haklı olabilirsin.”

“İhtimal o yönde. Bunu bir çalışma varsayımı olarak kabul edersek, bu tanımadığımız ziyaretçiyi kafamızda kurmaya başlamak için yeni bir zeminimiz olur.”

“Peki, ‘C.C.H.’nin ‘Charing Cross Hastanesi’ anlamına geldiğini varsayalım. Başka ne çıkarabiliriz?”

“Aklına hiçbir şey gelmiyor mu? Yöntemlerimi biliyorsun. Uygula onları!”

“Aklıma sadece apaçık olan geliyor: adam taşraya gitmeden önce şehirde hekimlik yapmış.”

“Bence biraz daha ileri gidebiliriz. Şöyle bir bak. Böyle bir hediye en çok hangi vesileyle verilir? Dostları ona iyi dileklerinin bir nişanesini vermek için ne zaman bir araya gelir? Elbette Dr. Mortimer kendi muayenehanesini açmak üzere hastaneden ayrıldığı sırada. Bir hediye verildiğini biliyoruz. Şehirdeki bir hastaneden taşradaki bir muayenehaneye geçildiğini düşünüyoruz. O hâlde hediyenin bu değişiklik vesilesiyle verildiğini söylemek çıkarımımızı fazla zorlamak olur mu?”

“Kesinlikle olası görünüyor.”

“Şimdi şuna dikkat et: hastanenin kadrolu hekimlerinden biri olamazdı, çünkü böyle bir mevkiye ancak Londra’da iyice yerleşmiş biri gelebilir ve öyle biri de kalkıp taşraya savrulmaz. Peki neydi o hâlde? Hastanedeydi ama kadroda değildi; o zaman ancak asistan cerrah ya da asistan hekim olabilirdi, yani son sınıf bir öğrenciden biraz fazlası. Ve beş yıl önce ayrıldı; tarih bastonun üzerinde yazıyor. Böylece senin o ağırbaşlı, orta yaşlı aile hekimin buhar olup uçuyor sevgili Watson; yerine otuzunun altında, sevimli, hırssız, dalgın ve çok sevdiği bir köpeği olan genç bir adam çıkıyor ortaya. Köpeği de kabaca bir teriyerden büyük, bir mastiften küçük diye tarif ederim.”

Sherlock Holmes kanepesinde arkasına yaslanıp tavana titrek, küçük duman halkaları üflerken ben inanmazlıkla güldüm.

“Son kısmı kontrol edecek bir imkânım yok,” dedim, “ama en azından adamın yaşı ve meslek hayatı hakkında birkaç ayrıntı öğrenmek zor değil.” Küçük tıp kitaplığımdan Hekimler Rehberi’ni aldım ve adı buldum. Birkaç Mortimer vardı ama ziyaretçimiz olabilecek yalnızca biriydi. Kaydını yüksek sesle okudum:

“Mortimer, James, M.R.C.S., 1882, Grimpen, Dartmoor, Devon. 1882’den 1884’e kadar Charing Cross Hastanesi’nde asistan cerrah. ‘Hastalık Bir Geriye Dönüş müdür?’ başlıklı makalesiyle Karşılaştırmalı Patoloji dalında Jackson ödülünü kazandı. İsveç Patoloji Derneği muhabir üyesi. ‘Atavizmin Bazı Tuhaflıkları’ (Lancet, 1882) ve ‘İlerliyor muyuz?’ (Psikoloji Dergisi, Mart 1883) yazılarının yazarı. Grimpen, Thorsley ve High Barrow kazalarının sağlık memuru.”

“O yerel av kulübünden hiç söz edilmiyor Watson,” dedi Holmes muzip bir gülümsemeyle, “ama senin çok zekice gözlemlediğin gibi bir taşra hekimi. Çıkarımlarımda epey haklı olduğumu düşünüyorum. Sıfatlara gelince, yanlış hatırlamıyorsam sevimli, hırssız ve dalgın demiştim. Tecrübelerime göre bu dünyada takdirname alan tek kişi sevimli olandır, Londra’daki kariyerini bırakıp taşraya giden tek kişi hırssız olandır ve odanda bir saat bekledikten sonra kartvizitini değil de bastonunu bırakıp giden tek kişi de dalgın olandır.”

“Peki ya köpek?”

“Bu bastonu sahibinin arkasından taşımaya alışmış. Baston ağır olduğu için köpek onu ortasından sıkıca tutmuş; dişlerinin izleri gayet açık görülüyor. Bu izlerin arasındaki mesafeden anlaşıldığı kadarıyla köpeğin çenesi bence bir teriyer için fazla geniş, bir mastif için de yeterince geniş değil. Şey olabilir... evet, vallahi de öyle; kıvırcık tüylü bir spaniel bu.”

Konuşurken ayağa kalkmış, odada bir aşağı bir yukarı yürüyordu. Şimdi pencerenin girintisinde durdu. Sesinde öyle bir kesinlik vardı ki şaşkınlıkla başımı kaldırdım.

“Azizim, bundan nasıl bu kadar emin olabilirsin?”

“Çok basit bir nedenle: köpeğin kendisini tam kapımızın eşiğinde görüyorum; işte sahibi de zili çalıyor. Kımıldama, rica ederim Watson. Kendisi senin meslektaşın; burada olman bana yardımcı olabilir. Şimdi kaderin o dramatik anı geldi Watson; merdivende hayatına doğru yürüyen bir ayak sesi duyarsın ve iyiye mi kötüye mi geldiğini bilemezsin. Bilim adamı Dr. James Mortimer, suç uzmanı Sherlock Holmes’ten ne isteyecek? Girin!”

Ziyaretçimizin görünüşü beni şaşırttı, çünkü tipik bir taşra hekimi bekliyordum. Çok uzun boylu, zayıf bir adamdı; birbirine yakın duran, altın çerçeveli gözlüklerinin ardından pırıl pırıl parlayan iki keskin, gri gözün arasından gaga gibi uzun bir burun fırlıyordu. Mesleğine uygun ama biraz özensiz giyinmişti; redingotu solmuş, pantolonunun paçaları yıpranmıştı. Genç olduğu hâlde uzun sırtı şimdiden kamburlaşmıştı; başını öne uzatarak, iyi niyetle etrafı süzen bir hâlle yürüyordu. İçeri girer girmez gözü Holmes’ün elindeki bastona takıldı ve bir sevinç çığlığıyla ona doğru koştu. “Ne kadar sevindim,” dedi. “Burada mı yoksa Gemicilik Bürosu’nda mı bıraktığımdan emin değildim. Dünyalar verseler bu bastonu kaybetmek istemem.”

“Bir hediye, anlaşılan,” dedi Holmes.

“Evet efendim.”

“Charing Cross Hastanesi’nden mi?”

“Oradaki bir iki dostumdan, evlenmem münasebetiyle.”

“Tüh tüh, bu kötü oldu!” dedi Holmes başını sallayarak.

Dr. Mortimer gözlüklerinin ardından hafif bir şaşkınlıkla gözlerini kırpıştırdı. “Neden kötü oldu?”

“Sadece bizim küçük çıkarımlarımızı bozdunuz da. Evlenmeniz, öyle mi dediniz?”

“Evet efendim. Evlendim ve böylece hastaneden ayrıldım; onunla birlikte uzman hekim olma umutlarımdan da vazgeçtim. Kendime bir yuva kurmam gerekiyordu.”

“Hadi canım, demek o kadar da yanılmamışız,” dedi Holmes. “Ee, Dr. James Mortimer...”

“Bay, efendim, Bay... mütevazı bir M.R.C.S.”

“Ve belli ki titiz bir zihne sahip bir adam.”

“Bilimle uğraşan bir amatör, Bay Holmes; o büyük, bilinmeyen okyanusun kıyısından deniz kabuğu toplayan biri. Sanırım Bay Sherlock Holmes’le konuşuyorum ve...”

“Hayır, bu arkadaşım Dr. Watson.”

“Tanıştığıma memnun oldum efendim. Adınızın arkadaşınızın adıyla birlikte anıldığını duymuştum. Siz beni çok ilgilendiriyorsunuz Bay Holmes. Bu kadar uzun bir kafatası ya da kaş kemiklerinin bu kadar belirgin olacağını hiç beklemiyordum. Parmağımı tepe kemiğinizin çizgisi boyunca gezdirmeme itirazınız olur mu? Kafatasınızın bir alçı kalıbı, efendim, aslı mümkün olana dek, herhangi bir antropoloji müzesinin süsü olurdu. Abartmak gibi bir niyetim yok, ama itiraf edeyim, kafatasınızı kıskanıyorum.”

Sherlock Holmes tuhaf ziyaretçimize eliyle bir sandalye gösterdi. “Anlaşılan, benim kendi alanımda olduğum gibi siz de kendi düşünce alanınızda bir tutkunsunuz efendim,” dedi. “İşaret parmağınızdan sigaralarınızı kendiniz sardığınızı görüyorum. Çekinmeden bir tane yakabilirsiniz.”

Adam kâğıtla tütünü çıkardı ve şaşırtıcı bir ustalıkla tütünü kâğıda sardı. Bir böceğin duyargaları kadar çevik ve huzursuz, uzun, titrek parmakları vardı.

Holmes susuyordu ama oradan oraya kayan kısa bakışları, bu tuhaf konuğumuza ne kadar ilgi duyduğunu bana gösteriyordu. “Sanırım efendim,” dedi sonunda, “dün akşam ve bugün beni ziyaret etme onurunu bana sadece kafatasımı incelemek için bahşetmediniz?”

“Hayır efendim, hayır; gerçi bunu da yapma fırsatını bulduğum için mutluyum. Size geldim Bay Holmes, çünkü kendimin pratik bir adam olmadığımı biliyorum ve birden çok ciddi, olağanüstü bir sorunla karşı karşıya kaldım. Sizin Avrupa’nın en büyük ikinci uzmanı olduğunuzu bildiğim için...”

“Öyle mi efendim! Birinciliğin şerefi kime ait, sorabilir miyim?” diye sordu Holmes biraz sert bir sesle.

“Tam anlamıyla bilimsel düşünen bir insana Mösyö Bertillon’un çalışmaları her zaman çok çekici gelir.”

“O hâlde ona danışsanız daha iyi olmaz mı?”

“Tam anlamıyla bilimsel düşünen bir insan için demiştim efendim. Ama pratik işlerde tek olduğunuzu herkes kabul ediyor. Umarım efendim, farkında olmadan...”

“Birazcık,” dedi Holmes. “Bence Dr. Mortimer, daha fazla uzatmadan benden yardım istediğiniz sorunun tam olarak ne olduğunu açıkça anlatırsanız akıllıca davranmış olursunuz.”$kitap$, 1011) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 1, $kitap$2. Baskerville’lerin Laneti$kitap$, $kitap$“Cebimde bir el yazması var,” dedi Dr. James Mortimer.

“Odaya girdiğinizde fark ettim,” dedi Holmes.

“Eski bir el yazması.”

“Sahte değilse, on sekizinci yüzyılın başlarından.”

“Bunu nasıl söyleyebiliyorsunuz efendim?”

“Konuştuğunuz süre boyunca bir iki santimini incelememe sundunuz. Bir belgenin tarihini on yıl kadar bir yanılma payıyla söyleyemeyen uzman, zavallı bir uzmandır. Belki bu konudaki küçük incelememi okumuşsunuzdur. Ben 1730 diyorum.”

“Tam tarihi 1742.” Dr. Mortimer belgeyi göğüs cebinden çıkardı. “Bu aile belgesi, yaklaşık üç ay önceki ani ve trajik ölümü Devonshire’da büyük heyecan yaratan Sir Charles Baskerville tarafından bana emanet edildi. Onun hekimi olduğu kadar yakın dostu da olduğumu söyleyebilirim. Güçlü iradeli bir adamdı efendim; zeki, pratik ve en az benim kadar hayal gücünden yoksun. Yine de bu belgeyi çok ciddiye alıyordu ve zihni, sonunda başına gelen türden bir sona hazırdı.”

Holmes el yazması için elini uzattı ve onu dizinin üzerine yaydı. “Dikkat edersen Watson, uzun s ile kısa s harfleri dönüşümlü kullanılmış. Tarihi belirlememi sağlayan birkaç işaretten biri bu.”

Omzunun üzerinden sararmış kâğıda ve solmuş yazıya baktım. En üstte “Baskerville Konağı” yazıyordu, altında da iri, özensiz rakamlarla “1742”.

“Bir tür ifade, tutanak gibi görünüyor.”

“Evet, Baskerville ailesinde anlatılagelen bir efsanenin kaydı.”

“Ama anladığım kadarıyla bana danışmak istediğiniz şey daha yeni ve daha pratik bir mesele?”

“Çok yeni. Çok pratik, acil bir mesele; yirmi dört saat içinde karara bağlanması gerekiyor. Ama el yazması kısa ve olayla yakından ilgili. İzninizle size okuyayım.”

Holmes koltuğunda arkasına yaslandı, parmak uçlarını birleştirdi ve kaderine razı olmuş bir hâlle gözlerini kapadı. Dr. Mortimer el yazmasını ışığa çevirdi ve tiz, çatlak bir sesle şu tuhaf, eski zaman hikâyesini okudu:

“Baskerville’lerin Köpeği’nin nereden çıktığına dair pek çok şey söylenmiştir; ama ben Hugo Baskerville’in doğrudan soyundan geldiğim ve hikâyeyi babamdan, onun da kendi babasından dinlediği için, onu burada anlatıldığı gibi olduğuna bütün yüreğimle inanarak yazıya geçirdim. Ve oğullarım, şuna inanmanızı isterim ki günahı cezalandıran o Adalet, onu büyük bir merhametle bağışlayabilir de; dua ve tövbeyle kaldırılamayacak kadar ağır bir lanet yoktur. Öyleyse bu hikâyeden geçmişin meyvelerinden korkmamayı, bunun yerine gelecekte tedbirli olmayı öğrenin ki ailemizin bunca acı çektiği o çirkin tutkular yeniden salıverilip bizi felakete sürüklemesin.

“Bilin ki Büyük İsyan zamanında (bilge Lord Clarendon’ın yazdığı tarihini dikkatinize içtenlikle öneririm) bu Baskerville malikânesi aynı adı taşıyan Hugo’nun elindeydi ve onun son derece azgın, küfürbaz ve dinsiz bir adam olduğu inkâr edilemez. Doğrusu komşuları bunu bağışlayabilirdi, çünkü o yörelerde hiçbir zaman ermişler yetişmemiştir; ama onda öyle şımarık ve zalim bir mizaç vardı ki adı bütün batıda dillere düşmüştü. Bu Hugo’nun, Baskerville arazisinin yakınında toprakları olan bir çiftçinin kızına âşık olduğu (gerçi böylesine karanlık bir tutkuya bu kadar parlak bir ad verilebilirse) rivayet olunur. Ama genç kız ölçülü ve iyi tanınan biri olduğundan, Hugo’nun kötü şöhretinden korkup ondan hep uzak dururdu. Derken bir Mikail Yortusu’nda bu Hugo, beş altı aylak ve kötü arkadaşıyla birlikte çiftliğe gizlice inip kızı kaçırdı; kızın babasıyla erkek kardeşleri evde değildi, Hugo da bunu çok iyi biliyordu. Kızı konağa getirdiklerinde onu yukarıdaki bir odaya kapattılar; Hugo ile arkadaşları ise her gece adet edindikleri gibi uzun bir içki âlemine oturdular. Yukarıdaki zavallı kız, aşağıdan gelen şarkılar, bağırışlar ve korkunç küfürler yüzünden neredeyse aklını yitirecekti; çünkü derler ki Hugo Baskerville sarhoşken öyle sözler söylerdi ki söyleyeni çarpacak türdendi. Sonunda korkunun baskısıyla, en cesur, en çevik adamı bile yıldıracak bir şey yaptı: güney duvarını kaplayan (ve hâlâ kaplamakta olan) sarmaşıklara tutunarak saçağın altından aşağı indi ve bataklığın üzerinden evine doğru yola koyuldu; konakla babasının çiftliği arasında üç fersahlık yol vardı.

“Kısa bir süre sonra Hugo, esirine yiyecek ve içecek —belki de daha kötü başka şeyler— götürmek için konuklarını bırakıp yukarı çıktı ve kafesi boş, kuşu da uçmuş buldu. O zaman, anlatılana göre, içine şeytan girmiş gibi oldu; merdivenlerden yemek salonuna koşup büyük masanın üzerine sıçradı, testiler ve tabaklar önünden savruldu ve bütün topluluğun önünde, kızı yakalayabilirse o gece bedenini ve ruhunu Kötülüğün Güçlerine teslim edeceğine dair yüksek sesle and içti. Âlemciler adamın öfkesi karşısında donakalmışken, aralarından ötekilerden daha kötü ya da belki daha sarhoş olan biri, kızın peşine köpekleri salmaları gerektiğini haykırdı. Bunun üzerine Hugo evden fırladı, seyislerine kısrağını eyerlemelerini ve sürüyü kulübeden çıkarmalarını bağırdı; köpeklere kızın bir mendilini koklattı, onları ize soktu ve ay ışığında, bataklığın üzerinde bütün hızıyla dörtnala yola çıktı.

“Âlemciler bir süre ağızları açık kaldılar; böyle aceleyle yapılan şeylerin hepsini kavrayamıyorlardı. Ama çok geçmeden sersemlemiş akılları, bataklıkta yapılmak üzere olan işin ne olduğunu kavradı. Ortalık birbirine girdi; kimi tabancasını, kimi atını, kimi de bir şişe şarap daha istedi. Sonunda çılgın akıllarına biraz sağduyu geri geldi ve hepsi, on üç kişi, atlara binip kovalamaya koyuldular. Ay tepelerinde pırıl pırıl parlıyordu; yan yana hızla at sürdüler ve kız evine ulaşmak istiyorsa mutlaka tutması gereken yolu izlediler.

“Bir iki mil gitmişlerdi ki bataklıkta gece nöbeti tutan çobanlardan birinin yanından geçtiler ve ona avı görüp görmediğini sordular. Hikâyeye göre adam korkudan öyle aklını yitirmişti ki zar zor konuşabiliyordu; ama sonunda zavallı kızı, köpekler peşindeyken gerçekten gördüğünü söyledi. ‘Ama ondan fazlasını da gördüm,’ dedi, ‘çünkü Hugo Baskerville kara kısrağının üstünde yanımdan geçti ve arkasından öyle bir cehennem köpeği sessizce koşuyordu ki Tanrı korusun, öylesi hiçbir zaman benim peşime düşmesin.’ Sarhoş beyler çobana sövüp yollarına devam ettiler. Ama çok geçmeden tüyleri diken diken oldu; çünkü bataklığın üzerinden bir dörtnala koşu sesi geldi ve beyaz köpüklere bulanmış kara kısrak, dizgini sürünerek, eyeri bomboş, yanlarından geçip gitti. Bunun üzerine âlemciler birbirlerine sokulup at sürdüler, çünkü büyük bir korku sarmıştı onları; yine de bataklığın üzerinde izlemeyi sürdürdüler, gerçi her biri yalnız olsaydı atının başını seve seve geri çevirirdi. Böyle ağır ağır ilerleyerek sonunda köpeklere ulaştılar. Cesaretleri ve soylarıyla tanınan bu köpekler, bataklıkta bizim ‘goyal’ dediğimiz derin bir çukurun başında bir araya toplanmış inliyorlardı; kimi sinsice uzaklaşıyor, kimi de tüyleri kabarmış, gözleri faltaşı gibi açılmış, önlerindeki dar vadiye bakıyordu.

“Topluluk durmuştu; tahmin edebileceğiniz gibi yola çıktıkları zamankinden çok daha ayılmışlardı. Çoğu kesinlikle ileri gitmek istemedi; ama içlerinden üçü, en cesurları ya da belki en sarhoşları, çukurdan aşağı at sürdü. Çukur geniş bir düzlüğe açılıyordu; orada eski zamanlarda unutulmuş bazı kavimlerin diktiği, bugün de hâlâ görülebilen o büyük taşlardan ikisi duruyordu. Ay açıklığı pırıl pırıl aydınlatıyordu ve orada, ortada, zavallı kız düştüğü yerde, korkudan ve yorgunluktan ölmüş yatıyordu. Ama bu üç gözü kara azgının saçlarını diken diken eden şey ne kızın cesedini görmekti ne de yanında yatan Hugo Baskerville’in cesedini; asıl dehşet şuydu: Hugo’nun üzerinde, boğazını parçalayan iğrenç bir yaratık duruyordu; köpek biçiminde ama hiçbir ölümlü gözün o güne dek görmediği kadar büyük, kapkara bir canavar. Onlar bakarken yaratık Hugo Baskerville’in gırtlağını söküp kopardı; sonra alev alev yanan gözlerini ve salyalar akan çenesini onlara çevirince üçü birden korkuyla çığlık attı ve canlarını kurtarmak için, hâlâ bağırarak, bataklığın üzerinden kaçtılar. Söylenene göre biri gördükleri yüzünden o gece öldü; diğer ikisi de ömürlerinin sonuna kadar kırık birer adam olarak yaşadı.

“İşte oğullarım, o günden beri aileyi bunca acıyla musallat olduğu söylenen köpeğin ortaya çıkış hikâyesi budur. Bunu yazıya geçirdiysem, açıkça bilinen şeyin, sadece ima edilip tahmin edilen şeyden daha az korkutucu olduğu içindir. Ailenin pek çok ferdinin ani, kanlı ve esrarengiz biçimde, talihsizce öldüğü de inkâr edilemez. Yine de, Kutsal Kitap’ta tehdit edilen o üçüncü ya da dördüncü kuşaktan öte masumları sonsuza dek cezalandırmayacak olan İlahi Takdir’in sonsuz iyiliğine sığınabiliriz. Oğullarım, sizi bu İlahi Takdir’e emanet ediyorum ve tedbir olarak size kötülüğün güçlerinin yükseldiği o karanlık saatlerde bataklıktan geçmekten kaçınmanızı öğütlüyorum.

“[Bu, Hugo Baskerville’den oğulları Rodger ve John’adır; kız kardeşleri Elizabeth’e bundan hiç söz etmemeleri tembihiyle.]”

Dr. Mortimer bu tuhaf hikâyeyi okumayı bitirince gözlüklerini alnına itti ve Bay Sherlock Holmes’e baktı. Holmes esnedi ve sigarasının izmaritini ateşe fırlattı.

“Ee?” dedi.

“İlginç bulmuyor musunuz?”

“Masal koleksiyoncusu için ilginç.”

Dr. Mortimer cebinden katlanmış bir gazete çıkardı.

“Şimdi Bay Holmes, size biraz daha yeni bir şey verelim. Bu, Devon County Chronicle gazetesinin bu yılki 14 Mayıs tarihli sayısı. Bu tarihten birkaç gün önce gerçekleşen Sir Charles Baskerville’in ölümüyle ilgili ortaya çıkan gerçeklerin kısa bir özeti.”

Arkadaşım biraz öne eğildi ve yüzü dikkat kesildi. Ziyaretçimiz gözlüklerini düzeltti ve okumaya başladı:

“Gelecek seçimlerde Orta Devon için Liberal Parti’nin muhtemel adayı olarak adı geçen Sir Charles Baskerville’in yakın zamandaki ani ölümü, bütün kontluğu yasa boğdu. Sir Charles, Baskerville Konağı’nda nispeten kısa bir süre oturmuş olsa da sevimli karakteri ve son derece cömert yapısıyla kendisiyle tanışan herkesin sevgisini ve saygısını kazanmıştı. Sonradan görmelerin bu kadar çoğaldığı şu günlerde, kötü günlere düşmüş eski bir taşra ailesinin bir evladının kendi servetini yapıp ailesinin yitirilmiş ihtişamını yeniden kurmak için onu yanında geri getirebilmesi insanın içini ferahlatıyor. Bilindiği gibi Sir Charles, Güney Afrika’daki yatırımlarından büyük paralar kazanmıştı. Çark aleyhlerine dönene kadar devam edenlerden daha akıllı davranarak kazançlarını paraya çevirmiş ve onlarla İngiltere’ye dönmüştü. Baskerville Konağı’na yerleşeli henüz iki yıl olmuştu ve ölümüyle yarıda kalan yeniden yapım ve iyileştirme planlarının ne kadar büyük olduğu herkesin dilindedir. Kendisinin çocuğu olmadığından, bütün yörenin daha kendi sağlığında onun bu talihinden yararlanmasını istediğini açıkça söylerdi; pek çok kişinin de onun vakitsiz ölümüne yanmak için kişisel nedenleri olacaktır. Yerel ve kontluk düzeyindeki hayır kurumlarına yaptığı cömert bağışlar bu sütunlarda sık sık haber olmuştur.

“Sir Charles’ın ölümüyle ilgili koşulların ölüm soruşturmasıyla tamamen aydınlatıldığı söylenemez; ama en azından yerel batıl inançların doğurduğu söylentileri ortadan kaldırmaya yetecek kadarı yapılmıştır. Bir cinayetten şüphelenmek ya da ölümün doğal nedenler dışında bir şeyden kaynaklanabileceğini düşünmek için hiçbir sebep yoktur. Sir Charles dul bir adamdı ve bazı bakımlardan tuhaf bir kafa yapısına sahip olduğu söylenebilir. Hatırı sayılır servetine rağmen kişisel zevklerinde sadeydi; Baskerville Konağı’ndaki ev hizmetlileri, Barrymore adında evli bir çiftten ibaretti: koca kâhyalık, karısı da kâhya kadınlık yapıyordu. Birkaç dostun ifadeleriyle de desteklenen tanıklıkları, Sir Charles’ın sağlığının bir süredir bozuk olduğunu, özellikle de renk değişiklikleri, nefes darlığı ve şiddetli sinirsel çöküntü nöbetleriyle kendini gösteren bir kalp rahatsızlığı bulunduğunu ortaya koymaktadır. Merhumun dostu ve hekimi Dr. James Mortimer da aynı yönde ifade vermiştir.

“Olayın gerçekleri basittir. Sir Charles Baskerville her gece yatmadan önce Baskerville Konağı’nın ünlü porsuk ağaçlı yolunda yürüyüş yapmayı alışkanlık edinmişti. Barrymore’ların ifadeleri bunun onun âdeti olduğunu göstermektedir. Dört Mayıs’ta Sir Charles ertesi gün Londra’ya gitmeye niyetli olduğunu söylemiş ve Barrymore’a eşyalarını hazırlamasını emretmişti. O gece her zamanki gibi, bir puro içmeyi âdet edindiği gece yürüyüşüne çıktı. Bir daha dönmedi. Saat on ikide konağın kapısını hâlâ açık bulan Barrymore telaşlandı ve bir fener yakarak efendisini aramaya çıktı. Gün yağmurlu geçmişti; Sir Charles’ın ayak izleri yol boyunca kolayca izlenebiliyordu. Bu yolun yarısında bataklığa açılan bir kapı vardır. Sir Charles’ın burada bir süre durduğuna dair belirtiler vardı. Sonra yol boyunca ilerlemiş ve cesedi yolun öbür ucunda bulunmuştu. Açıklanamayan bir gerçek, Barrymore’un, efendisinin ayak izlerinin bataklık kapısını geçtiği andan itibaren biçim değiştirdiğini ve oradan sonra parmak uçlarında yürümüş gibi göründüğünü söylemesidir. Murphy adında bir Çingene at tüccarı o sırada bataklıkta, pek de uzak olmayan bir yerdeydi; ama kendi itirafına göre epey sarhoştu. Çığlıklar duyduğunu söylüyor, ama hangi yönden geldiklerini belirtemiyor. Sir Charles’ın bedeninde hiçbir şiddet belirtisi bulunamadı; hekimin ifadesi yüzde neredeyse inanılmaz bir çarpılmaya işaret etse de —öyle ki Dr. Mortimer önce, önünde yatanın gerçekten dostu ve hastası olduğuna inanmak istememişti— bunun nefes darlığı ve kalp yetmezliğinden ölüm vakalarında görülmesi olağandışı olmayan bir belirti olduğu açıklandı. Bu açıklama, uzun süredir var olan organik bir hastalığı gösteren otopsiyle de doğrulandı ve ölüm soruşturması jürisi tıbbi kanıtlara uygun bir karar verdi. Bunun böyle olması iyidir; çünkü Sir Charles’ın varisinin konağa yerleşmesi ve bu kadar acıklı biçimde yarıda kalan iyi işleri sürdürmesi açıkça büyük önem taşımaktadır. Sorgu hâkiminin bu sıradan kararı, olayla ilgili fısıltıyla anlatılan romantik hikâyelere nihayet son vermeseydi, Baskerville Konağı’na bir sakin bulmak zor olabilirdi. Anlaşıldığına göre en yakın akraba, hâlâ hayattaysa, Sir Charles Baskerville’in küçük kardeşinin oğlu Bay Henry Baskerville’dir. Genç adamdan son haber alındığında Amerika’daydı; bu güzel talihi kendisine bildirmek için araştırmalar başlatılmıştır.”

Dr. Mortimer gazetesini yeniden katlayıp cebine koydu. “Sir Charles Baskerville’in ölümüyle ilgili kamuya açık gerçekler bunlar, Bay Holmes.”

“Dikkatimi, kesinlikle ilginç yönleri olan bir vakaya çektiğiniz için size teşekkür etmeliyim,” dedi Sherlock Holmes. “O sıralar gazetelerdeki bazı yorumları fark etmiştim, ama Vatikan kameoları meselesi denen o küçük işle son derece meşguldüm ve Papa’yı memnun etme telaşı içinde birkaç ilginç İngiliz vakasının izini kaybettim. Bu makalenin kamuya açık bütün gerçekleri içerdiğini mi söylüyorsunuz?”

“Evet.”

“O hâlde bana özel olanları anlatın.” Arkasına yaslandı, parmak uçlarını birleştirdi ve yüzüne en kayıtsız, en yargıç tavrını takındı.

“Bunu yaparken,” dedi artık güçlü bir duygunun belirtilerini göstermeye başlamış olan Dr. Mortimer, “kimseye açmadığım bir şeyi anlatıyorum. Bunu ölüm soruşturmasından saklamamın nedeni, bir bilim adamının halk arasındaki bir batıl inancı onaylıyormuş gibi görünecek bir duruma düşmekten çekinmesidir. Bir başka nedenim de, gazetenin dediği gibi, zaten oldukça kasvetli bir şöhreti olan Baskerville Konağı’nın bu şöhreti artıracak bir şey yapılırsa kesinlikle boş kalacak olmasıydı. Bu iki nedenden ötürü bildiğimden biraz azını anlatmakta haklı olduğumu düşündüm, çünkü bundan pratik hiçbir yarar çıkmayacaktı; ama sizinle tamamen açık konuşmamam için hiçbir sebep yok.

“Bataklıkta nüfus çok seyrektir; birbirine yakın oturanlar da sık sık bir araya gelir. Bu yüzden Sir Charles Baskerville’i sık görürdüm. Lafter Konağı’ndan Bay Frankland’ı ve doğa bilimci Bay Stapleton’ı saymazsak, millerce çevrede başka eğitimli insan yoktur. Sir Charles içine kapanık bir adamdı, ama hastalığı tesadüfen bizi bir araya getirdi ve bilime olan ortak ilgimiz de bizi bir arada tuttu. Güney Afrika’dan pek çok bilimsel bilgi getirmişti; Buşmanlarla Hotantoların karşılaştırmalı anatomisini tartışarak birlikte nice güzel akşam geçirdik.

“Son birkaç ay içinde Sir Charles’ın sinirlerinin kopma noktasına geldiği bana giderek daha açık biçimde belli oldu. Size okuduğum bu efsaneyi aşırı derecede kafaya takmıştı; öyle ki kendi arazisinde yürüse de hiçbir şey onu geceleyin bataklığa çıkmaya ikna edemezdi. Size ne kadar inanılmaz gelse de Bay Holmes, ailesinin üzerinde korkunç bir kaderin asılı durduğuna gerçekten inanıyordu; atalarına dair anlatabildikleri de doğrusu hiç iç açıcı değildi. Korkunç bir varlık fikri onu sürekli rahatsız ediyordu; birden fazla kez, gece hasta ziyaretlerim sırasında tuhaf bir yaratık görüp görmediğimi ya da bir köpeğin ulumasını duyup duymadığımı sordu. Bu son soruyu bana birkaç kez sordu ve her seferinde heyecandan titreyen bir sesle.

“Ölümcül olaydan yaklaşık üç hafta önce bir akşam arabayla evine gittiğimi çok iyi hatırlıyorum. Tesadüfen konağın kapısındaydı. Arabamdan inmiş, karşısında duruyordu ki gözlerinin omzumun üzerinden bir noktaya kilitlendiğini ve en korkunç dehşet ifadesiyle arkama baktığını gördüm. Hemen döndüm ve yolun başından geçen, iri, kara bir buzağı sandığım bir şeyi ancak bir an görebildim. O kadar heyecanlanmış, o kadar korkmuştu ki hayvanın olduğu yere gidip etrafa bakmak zorunda kaldım. Ama gitmişti ve bu olay zihninde çok kötü bir iz bırakmış gibiydi. Bütün akşam yanında kaldım ve gösterdiği heyecanı açıklamak için, buraya ilk geldiğimde size okuduğum o hikâyeyi bana işte o zaman emanet etti. Bu küçük olaydan söz ediyorum, çünkü ardından gelen trajedi düşünülünce belli bir önem kazanıyor; ama o zaman meselenin tamamen önemsiz olduğuna ve heyecanının hiçbir haklı gerekçesi olmadığına inanmıştım.

“Sir Charles’ın Londra’ya gitmek üzere olması benim tavsiyemdi. Kalbinin rahatsız olduğunu biliyordum ve içinde yaşadığı sürekli kaygı, nedeni ne kadar hayalî olursa olsun, belli ki sağlığını ciddi biçimde etkiliyordu. Şehrin eğlenceleri arasında geçecek birkaç ayın onu yepyeni bir adam olarak geri göndereceğini düşündüm. Sağlık durumu için çok endişelenen ortak dostumuz Bay Stapleton da aynı fikirdeydi. Son anda bu korkunç felaket geldi.

“Sir Charles’ın öldüğü gece, cesedi bulan kâhya Barrymore, seyis Perkins’i atla bana gönderdi; geç saate kadar oturduğum için olaydan sonraki bir saat içinde Baskerville Konağı’na varabildim. Soruşturmada sözü edilen bütün gerçekleri kontrol ettim ve doğruladım. Ayak izlerini porsuk ağaçlı yol boyunca izledim, bataklık kapısında beklemiş gibi göründüğü yeri gördüm, o noktadan sonra izlerin biçimindeki değişikliği fark ettim, yumuşak çakılın üzerinde Barrymore’unkiler dışında başka ayak izi olmadığını kaydettim ve son olarak ben gelene kadar dokunulmamış olan cesedi dikkatle inceledim. Sir Charles yüzüstü yatıyordu; kolları iki yana açılmış, parmakları toprağa gömülmüştü; yüz hatları güçlü bir duyguyla öyle çarpılmıştı ki onun o olduğuna yemin etmekte zorlanırdım. Kesinlikle hiçbir türden fiziksel yara yoktu. Ama Barrymore soruşturmada yanlış bir ifade verdi. Cesedin çevresinde yerde hiçbir iz olmadığını söyledi. O hiçbir iz görmemişti. Ama ben gördüm; biraz uzakta, ama taze ve belirgin.”

“Ayak izleri mi?”

“Ayak izleri.”

“Bir erkeğin mi, bir kadının mı?”

Dr. Mortimer bir an bize tuhaf tuhaf baktı ve cevap verirken sesi neredeyse bir fısıltıya dönüştü:

“Bay Holmes, bunlar dev bir köpeğin ayak izleriydi!”$kitap$, 1681) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 2, $kitap$3. Sorun$kitap$, $kitap$İtiraf edeyim, bu sözler üzerine içimden bir ürperti geçti. Doktorun sesinde, anlattığı şeyden kendisinin de derinden etkilendiğini gösteren bir titreme vardı. Holmes heyecanla öne eğildi; gözlerinde, bir şeyle yakından ilgilendiğinde fışkıran o sert, kuru parıltı vardı.

“Bunu gördünüz mü?”

“Sizi gördüğüm kadar açık.”

“Ve hiçbir şey söylemediniz?”

“Ne yararı olacaktı?”

“Nasıl oldu da başka kimse görmedi?”

“İzler cesetten yirmi metre kadar uzaktaydı ve kimse üzerinde durmadı. Bu efsaneyi bilmeseydim ben de durmazdım herhâlde.”

“Bataklıkta çok çoban köpeği var mı?”

“Kuşkusuz var, ama bu bir çoban köpeği değildi.”

“Büyük olduğunu mu söylüyorsunuz?”

“Kocaman.”

“Ama cesede yaklaşmamış?”

“Hayır.”

“Nasıl bir geceydi?”

“Nemli ve soğuk.”

“Ama yağmur yağmıyordu?”

“Hayır.”

“Yol nasıl bir yer?”

“İki sıra, dört metre yüksekliğinde, içinden geçilmez yaşlı porsuk çiti var. Ortadaki yürüme yolu iki buçuk metre kadar genişliğinde.”

“Çitlerle yol arasında bir şey var mı?”

“Evet, her iki yanda iki metre kadar genişliğinde bir çimen şeridi var.”

“Anladığım kadarıyla porsuk çitinde bir yerde bir kapı açılıyor?”

“Evet, bataklığa çıkan küçük bahçe kapısı.”

“Başka bir açıklık var mı?”

“Yok.”

“Yani porsuk ağaçlı yola ulaşmak için ya evden yol boyunca gelmek ya da bataklık kapısından girmek gerekiyor?”

“Yolun öbür ucundaki bir yazlık köşkten de çıkış var.”

“Sir Charles oraya ulaşmış mıydı?”

“Hayır; köşke elli metre kadar uzakta yatıyordu.”

“Şimdi söyleyin bakalım Dr. Mortimer, bu önemli: gördüğünüz izler çimende değil yolun üzerinde miydi?”

“Çimende hiçbir iz belli olmazdı.”

“Yolun bataklık kapısıyla aynı tarafında mıydılar?”

“Evet; yolun kenarında, bataklık kapısıyla aynı taraftaydılar.”

“Beni son derece ilgilendiriyorsunuz. Bir şey daha. Bahçe kapısı kapalı mıydı?”

“Kapalı ve asma kilitliydi.”

“Ne yükseklikteydi?”

“Bir metre yirmi kadar.”

“Yani herkes üzerinden atlayabilirdi?”

“Evet.”

“Peki bahçe kapısının yanında ne gibi izler gördünüz?”

“Özel bir şey görmedim.”

“Aman Tanrım! Kimse incelemedi mi?”

“İnceledi; ben kendim inceledim.”

“Ve hiçbir şey bulmadınız?”

“Her şey çok karışıktı. Sir Charles belli ki orada beş on dakika kadar durmuştu.”

“Bunu nereden biliyorsunuz?”

“Çünkü purosunun külü iki kez düşmüştü.”

“Mükemmel! İşte bizim gönlümüze göre bir meslektaş Watson. Ama izler?”

“O küçük çakıl parçasının her yerine kendi izlerini bırakmıştı. Başka iz seçemedim.”

Sherlock Holmes sabırsız bir hareketle elini dizine vurdu.

“Keşke orada olsaydım!” diye haykırdı. “Belli ki olağanüstü ilginç bir vaka ve bilimsel bir uzmana muazzam fırsatlar sunan bir vaka. Üzerinde pek çok şey okuyabileceğim o çakıldan sayfa, çoktan yağmurla silinmiş ve meraklı köylülerin takunyalarıyla bozulmuştur. Ah Dr. Mortimer, Dr. Mortimer, beni çağırmamış olmanız! Doğrusu hesabını vermeniz gereken çok şey var.”

“Bu gerçekleri dünyaya açıklamadan sizi çağıramazdım Bay Holmes; bunu neden istemediğimin nedenlerini de zaten söyledim. Üstelik, üstelik...”

“Neden duraksıyorsunuz?”

“Dedektiflerin en keskini ve en deneyimlisinin bile çaresiz kaldığı bir alan vardır.”

“Bu şeyin doğaüstü olduğunu mu söylemek istiyorsunuz?”

“Kesin olarak böyle demedim.”

“Hayır, ama belli ki öyle düşünüyorsunuz.”

“Trajediden beri Bay Holmes, kulağıma doğanın yerleşik düzeniyle bağdaştırılması zor birkaç olay geldi.”

“Örneğin?”

“Öğrendim ki bu korkunç olay olmadan önce birkaç kişi bataklıkta bu Baskerville şeytanına uyan, bilimin bildiği hiçbir hayvan olamayacak bir yaratık görmüş. Hepsi bunun kocaman, ışık saçan, ürkütücü, hayalet gibi bir yaratık olduğunda birleşiyor. Bu adamları çapraz sorguya çektim; biri inatçı, gerçekçi bir köylü, biri nalbant, biri de bataklıkta çiftçilik yapan biri. Hepsi bu korkunç görüntüye dair, efsanedeki cehennem köpeğine tıpatıp uyan aynı hikâyeyi anlatıyor. Sizi temin ederim ki yörede bir korku saltanatı hüküm sürüyor ve geceleyin bataklıktan geçecek adam gerçekten yürekli bir adam olmalı.”

“Ve siz, eğitimli bir bilim adamı olarak, bunun doğaüstü olduğuna inanıyorsunuz?”

“Neye inanacağımı bilmiyorum.”

Holmes omuz silkti. “Şimdiye kadar araştırmalarımı bu dünyayla sınırlı tuttum,” dedi. “Mütevazı ölçülerde kötülükle savaştım, ama Kötülüğün Babası’nın kendisiyle uğraşmak belki fazla iddialı bir iş olurdu. Yine de ayak izinin maddi olduğunu kabul etmelisiniz.”

“İlk köpek de bir adamın gırtlağını sökecek kadar maddiydi; ama aynı zamanda şeytanîydi de.”

“Görüyorum ki tamamen doğaüstücülerin tarafına geçmişsiniz. Ama şimdi Dr. Mortimer, şunu söyleyin. Bu görüşteyseniz bana neden danışmaya geldiniz? Aynı nefeste hem Sir Charles’ın ölümünü araştırmanın yararsız olduğunu söylüyorsunuz hem de bunu benim yapmamı istiyorsunuz.”

“Bunu yapmanızı istediğimi söylemedim.”

“O hâlde size nasıl yardımcı olabilirim?”

“Waterloo İstasyonu’na” —Dr. Mortimer saatine baktı— “tam bir saat on beş dakika sonra varacak olan Sir Henry Baskerville’e ne yapmam gerektiği konusunda bana akıl vererek.”

“Varis o mu?”

“Evet. Sir Charles ölünce bu genç beyefendiyi araştırdık ve Kanada’da çiftçilik yaptığını öğrendik. Bize ulaşan bilgilere göre her bakımdan mükemmel bir genç. Şimdi bir hekim olarak değil, Sir Charles’ın vasiyetinin vasisi ve yürütücüsü olarak konuşuyorum.”

“Başka hak iddia eden yok sanırım?”

“Yok. İzini bulabildiğimiz tek diğer akraba, zavallı Sir Charles’ın en büyükleri olduğu üç kardeşin en küçüğü Rodger Baskerville’di. Gençken ölen ikinci kardeş bu Henry’nin babası. Üçüncüsü Rodger ailenin kara koyunuydu. Eski, buyurgan Baskerville soyundan geliyordu ve bana söylendiğine göre ailenin yaşlı Hugo portresinin tıpatıp aynısıydı. İngiltere’de barınamaz hâle geldi, Orta Amerika’ya kaçtı ve 1876’da orada sarıhummadan öldü. Henry, Baskerville’lerin sonuncusu. Bir saat beş dakika sonra onu Waterloo İstasyonu’nda karşılayacağım. Bu sabah Southampton’a vardığına dair bir telgraf aldım. Şimdi Bay Holmes, onunla ne yapmamı önerirsiniz?”

“Neden atalarının evine gitmesin?”

“Doğal görünüyor, değil mi? Yine de oraya giden her Baskerville’in kötü bir akıbete uğradığını düşünün. Eminim ki Sir Charles ölmeden önce benimle konuşabilseydi, eski soyun bu son temsilcisini ve büyük bir servetin varisini o ölümcül yere getirmemem için beni uyarırdı. Öte yandan, o yoksul, ıssız yörenin bütün refahının onun orada bulunmasına bağlı olduğu da inkâr edilemez. Konakta oturan kimse olmazsa, Sir Charles’ın yaptığı bütün iyi işler yerle bir olur. Bu işteki apaçık kişisel çıkarıma fazla kapılmaktan korkuyorum; bu yüzden meseleyi size getiriyor ve tavsiyenizi istiyorum.”

Holmes bir süre düşündü.

“Açık sözlerle söylemek gerekirse mesele şu,” dedi. “Size göre Dartmoor’u bir Baskerville için güvensiz bir yer hâline getiren şeytani bir güç var. Görüşünüz bu mu?”

“En azından bunun böyle olabileceğine dair bazı kanıtlar olduğunu söyleyecek kadar ileri gidebilirim.”

“Tam olarak. Ama doğaüstü kuramınız doğruysa, bu güç genç adama Devonshire’da olduğu kadar kolay Londra’da da kötülük edebilir. Mahalle meclisi gibi yalnızca yerel yetkileri olan bir şeytan, akıl almayacak kadar tuhaf bir şey olurdu.”

“Meseleyi, bu şeylerle bizzat karşılaşsaydınız muhtemelen yapacağınızdan daha hafife alıyorsunuz Bay Holmes. Anladığım kadarıyla tavsiyeniz, genç adamın Devonshire’da da Londra’daki kadar güvende olacağı. Elli dakika sonra geliyor. Ne önerirsiniz?”

“Efendim, bir araba tutmanızı, şu an ön kapımı tırmalayan spanielinizi çağırmanızı ve Sir Henry Baskerville’i karşılamak için Waterloo’ya gitmenizi öneririm.”

“Sonra?”

“Sonra, ben bu konuda kararımı verene kadar ona hiçbir şey söylemeyeceksiniz.”

“Kararınızı vermeniz ne kadar sürer?”

“Yirmi dört saat. Yarın saat onda beni burada ziyaret ederseniz size çok minnettar olurum Dr. Mortimer; Sir Henry Baskerville’i de yanınızda getirirseniz gelecekle ilgili planlarımda bana yardımcı olur.”

“Öyle yaparım Bay Holmes.” Randevuyu gömleğinin koluna karaladı ve o tuhaf, etrafı süzen, dalgın hâliyle aceleyle çıktı. Holmes onu merdivenin başında durdurdu.

“Yalnızca bir soru daha Dr. Mortimer. Sir Charles Baskerville’in ölümünden önce birkaç kişinin bataklıkta bu hayaleti gördüğünü mü söylediniz?”

“Üç kişi gördü.”

“Sonrasında gören oldu mu?”

“Duymadım.”

“Teşekkür ederim. İyi günler.”

Holmes, önünde hoşuna giden bir iş olduğunu gösteren o sessiz, içten memnun bakışla yerine döndü.

“Çıkıyor musun Watson?”

“Sana yardım edemeyeceksem.”

“Hayır azizim, ben senden yardımı harekete geçme saatinde isterim. Ama bu harika; bazı bakımlardan gerçekten eşsiz. Bradley’nin dükkânının önünden geçerken ona bana yarım kilo en sert kıyılmış tütününden göndermesini söyler misin? Teşekkür ederim. Akşama kadar dönmemeyi ayarlayabilirsen iyi olur. O zaman bu sabah önümüze konan bu çok ilginç sorun hakkındaki izlenimlerimizi karşılaştırmaktan çok memnun olurum.”

Arkadaşım için, her kanıt kırıntısını tarttığı, alternatif kuramlar kurup birini ötekiyle karşılaştırdığı ve hangi noktaların esaslı hangilerinin önemsiz olduğuna karar verdiği o yoğun zihinsel çalışma saatlerinde yalnızlığın ve inzivanın çok gerekli olduğunu biliyordum. Bu yüzden günü kulübümde geçirdim ve akşama kadar Baker Street’e dönmedim. Kendimi yeniden oturma odasında bulduğumda saat dokuza geliyordu.

Kapıyı açtığımda ilk izlenimim yangın çıktığıydı; çünkü oda öyle dumanla dolmuştu ki masadaki lambanın ışığı bulanıklaşmıştı. Ama içeri girince korkularım dağıldı: boğazımı yakıp beni öksürten şey, sert, kaba tütünün keskin dumanıydı. Pusun içinden, sabahlığıyla bir koltuğa kıvrılmış, dudaklarının arasında kara toprak piposuyla Holmes’ü belli belirsiz görebildim. Çevresinde birkaç rulo kâğıt duruyordu.

“Üşüttün mü Watson?” dedi.

“Hayır, bu zehirli hava yüzünden.”

“Sen söyleyince fark ettim, galiba epey yoğun.”

“Yoğun mu! Dayanılmaz.”

“Aç o zaman pencereyi! Bütün günü kulübünde geçirdin, anlaşılan.”

“Sevgili Holmes!”

“Haklı mıyım?”

“Elbette, ama nasıl?”

Şaşkın hâlime güldü. “Sende öyle hoş bir saflık var ki Watson, sahip olduğum küçük yetenekleri senin üzerinde denemek bir zevk oluyor. Bir beyefendi sağanaklı, çamurlu bir günde dışarı çıkar. Akşam, şapkası ve botları hâlâ parlak, tertemiz döner. Demek ki bütün gün bir yerde oturup kalmıştır. Yakın dostları olan bir adam değildir. O hâlde nerede olabilir? Apaçık değil mi?”

“Evet, oldukça açık.”

“Dünya, kimsenin tesadüfen bile fark etmediği apaçık şeylerle dolu. Sence ben neredeydim?”

“Sen de bir yerde oturup kaldın.”

“Tam tersine, Devonshire’a gittim.”

“Ruhen mi?”

“Aynen öyle. Bedenim bu koltukta kaldı ve ben yokken, üzülerek belirteyim, iki büyük cezve kahve ile inanılmaz miktarda tütün tüketti. Sen gittikten sonra Stamford’un dükkânına haber gönderip bataklığın bu kısmının resmî haritasını getirttim ve ruhum bütün gün onun üzerinde dolaştı. Kendimi övmek gibi olmasın ama orada yolumu bulabileceğimi sanıyorum.”

“Büyük ölçekli bir harita herhâlde?”

“Çok büyük.”

Haritanın bir parçasını açıp dizinin üzerinde tuttu. “İşte bizi ilgilendiren bölge. Ortadaki Baskerville Konağı.”

“Çevresinde bir koru mu var?”

“Aynen. Porsuk ağaçlı yol, bu adla işaretlenmemiş olsa da bu çizgi boyunca uzanıyor olmalı; gördüğün gibi bataklık da sağında. Buradaki küçük bina kümesi, dostumuz Dr. Mortimer’in merkezinin bulunduğu Grimpen köyü. Gördüğün gibi sekiz kilometrelik bir yarıçap içinde yalnızca birkaç dağınık konut var. Burası hikâyede adı geçen Lafter Konağı. Burada gösterilen ev doğa bilimcinin evi olabilir; yanlış hatırlamıyorsam adı Stapleton’dı. Burada bataklıkta iki çiftlik evi var: High Tor ve Foulmire. Sonra yirmi iki kilometre ötede Princetown’daki büyük hapishane. Bu dağınık noktaların arasında ve çevresinde ıssız, cansız bataklık uzanıyor. İşte trajedinin oynandığı ve belki yeniden oynanmasına bizim de yardım edeceğimiz sahne burası.”

“Vahşi bir yer olmalı.”

“Evet, dekor buna yakışır. Eğer şeytan insanların işlerine karışmak isteseydi...”

“Demek sen de doğaüstü açıklamaya meylediyorsun.”

“Şeytanın uşakları etten kemikten de olabilir, değil mi? Başlangıçta bizi bekleyen iki soru var. Biri, ortada gerçekten bir suç işlenip işlenmediği; ikincisi, suçun ne olduğu ve nasıl işlendiği. Elbette Dr. Mortimer’in tahmini doğruysa ve doğanın olağan yasalarının dışındaki güçlerle uğraşıyorsak, araştırmamız biter. Ama bu varsayıma dönmeden önce diğer bütün varsayımları tüketmek zorundayız. İzin verirsen o pencereyi yeniden kapatalım. Tuhaf bir şey ama yoğun bir havanın düşünceyi yoğunlaştırmaya yardım ettiğini görüyorum. Düşünmek için bir sandığın içine girecek kadar ileri gitmedim, ama inançlarımın mantıklı sonucu bu. Vakayı kafanda evirip çevirdin mi?”

“Evet, gün boyunca epey düşündüm.”

“Ne çıkarıyorsun?”

“Çok şaşırtıcı.”

“Kesinlikle kendine özgü bir yapısı var. Onu ayırt eden noktalar var. Örneğin ayak izlerindeki o değişiklik. Sen bundan ne çıkarıyorsun?”

“Mortimer, adamın yolun o kısmında parmak uçlarında yürüdüğünü söyledi.”

“O yalnızca soruşturmada bir aptalın söylediğini tekrarladı. Bir adam neden yolda parmak uçlarında yürüsün?”

“Ne o zaman?”

“Koşuyordu Watson; çaresizce koşuyordu, canını kurtarmak için koşuyordu, kalbi patlayana kadar koştu ve yüzüstü düşüp öldü.”

“Neden kaçıyordu?”

“Sorunumuz da orada yatıyor. Adamın daha koşmaya başlamadan korkudan aklını yitirdiğine dair belirtiler var.”

“Bunu nasıl söyleyebilirsin?”

“Korkusunun nedeninin ona bataklığın içinden geldiğini varsayıyorum. Eğer öyleyse, ki büyük olasılıkla öyle, ancak aklını yitirmiş bir adam eve doğru değil de evden uzağa koşardı. Çingenenin ifadesi doğru kabul edilirse, yardım çığlıkları atarak yardımın gelme ihtimalinin en düşük olduğu yöne koştu. Sonra bir de şu var: o gece kimi bekliyordu ve neden onu kendi evinde değil de porsuk ağaçlı yolda bekliyordu?”

“Birini beklediğini mi düşünüyorsun?”

“Adam yaşlı ve hastalıklıydı. Akşam yürüyüşü yapmasını anlayabiliriz; ama yer nemliydi, gece de soğuk ve rüzgârlıydı. Dr. Mortimer’in, ona yakıştıracağımdan daha fazla pratik zekâyla puro külünden çıkardığı gibi beş on dakika ayakta beklemesi doğal mı?”

“Ama her akşam dışarı çıkıyordu.”

“Her akşam bataklık kapısında beklediğini sanmıyorum. Tam tersine, kanıtlar bataklıktan kaçındığını gösteriyor. O gece orada bekledi. Londra’ya hareket etmeden önceki geceydi. Mesele biçimleniyor Watson. Tutarlı hâle geliyor. Bana kemanımı uzatabilir misin? Yarın sabah Dr. Mortimer ve Sir Henry Baskerville ile görüşme fırsatını bulana kadar bu işle ilgili bütün düşünceleri erteleyelim.”$kitap$, 1253) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 3, $kitap$4. Sir Henry Baskerville$kitap$, $kitap$Kahvaltı masamız erkenden toplandı ve Holmes söz verilen görüşmeyi sabahlığıyla bekledi. Müşterilerimiz randevularına dakik geldiler; saat tam onu vurmuştu ki Dr. Mortimer, arkasında genç baronetle birlikte yukarı çıkarıldı. Genç adam otuz yaşlarında, ufak tefek, çevik, kara gözlü, çok sağlam yapılı biriydi; kalın kara kaşları ve güçlü, kavgacı bir yüzü vardı. Kırmızımsı tonlarda tüvit bir takım giymişti ve zamanının çoğunu açık havada geçirmiş birinin güneşte yanmış, rüzgârda yıpranmış görünüşüne sahipti; ama yine de sakin bakışlarında ve duruşundaki sessiz özgüvende bir beyefendi olduğunu gösteren bir şey vardı.

“Bu Sir Henry Baskerville,” dedi Dr. Mortimer.

“Evet ya,” dedi o, “ve işin tuhafı Bay Sherlock Holmes, buradaki dostum bu sabah size gelmeyi önermeseydi ben kendi başıma gelecektim. Duyduğuma göre siz küçük bilmeceleri çözüyormuşsunuz; benim de bu sabah başıma, kendi çözebileceğimden fazla düşünmek gerektiren bir tane geldi.”

“Lütfen oturun Sir Henry. Londra’ya geldiğinizden beri sizin de başınızdan dikkate değer bir olay geçtiğini mi söylüyorsunuz?”

“Pek önemli bir şey değil Bay Holmes. Büyük ihtimalle bir şakadır. Bu sabah bana bu mektup geldi; mektup denebilirse tabii.”

Masanın üzerine bir zarf koydu ve hepimiz üzerine eğildik. Sıradan kalitede, grimsi renkte bir zarftı. “Sir Henry Baskerville, Northumberland Oteli” adresi özensiz, kaba harflerle basılı gibi yazılmıştı; posta damgası “Charing Cross”tu ve bir önceki akşam postaya verilmişti.

“Northumberland Oteli’ne gideceğinizi kim biliyordu?” diye sordu Holmes, ziyaretçimize keskin bir bakış fırlatarak.

“Kimse bilemezdi. Buna ancak Dr. Mortimer’le buluştuktan sonra karar verdik.”

“Ama Dr. Mortimer kuşkusuz zaten orada kalıyordu?”

“Hayır, ben bir arkadaşımın yanında kalıyordum,” dedi doktor.

“Bu otele gitmeye niyetli olduğumuza dair hiçbir işaret yoktu.”

“Hımm! Biri hareketlerinizle çok yakından ilgileniyor anlaşılan.” Zarfın içinden dörde katlanmış yarım tabaka büyük boy bir kâğıt çıkardı. Kâğıdı açıp masanın üzerine düzgünce yaydı. Ortasına, basılı sözcükler yapıştırılarak tek bir cümle oluşturulmuştu. Şöyle diyordu:

Canına ya da aklına değer veriyorsan bataklıktan uzak dur.

Yalnızca “bataklık” sözcüğü mürekkeple elle yazılmıştı.

“Şimdi,” dedi Sir Henry Baskerville, “belki bana bunun ne demek olduğunu ve benim işlerimle bu kadar ilgilenenin kim olduğunu söylersiniz Bay Holmes?”

“Siz bundan ne çıkarıyorsunuz Dr. Mortimer? En azından bunda doğaüstü hiçbir şey olmadığını kabul etmelisiniz?”

“Hayır efendim, ama bu işin doğaüstü olduğuna inanmış birinden pekâlâ gelebilir.”

“Hangi işin?” diye sordu Sir Henry sertçe. “Bana öyle geliyor ki siz beyefendiler hepiniz benim kendi işlerim hakkında benden çok daha fazla şey biliyorsunuz.”

“Bu odadan çıkmadan önce bildiklerimizi siz de öğreneceksiniz Sir Henry. Size söz veriyorum,” dedi Sherlock Holmes. “İzninizle şimdilik dün akşam hazırlanıp postaya verilmiş olması gereken bu çok ilginç belgeyle yetinelim. Dünkü Times sende mi Watson?”

“Şurada, köşede.”

“Bana uzatır mısın, iç sayfayı lütfen, başyazıların olduğu?” Gözlerini sütunlarda aşağı yukarı gezdirerek hızla göz attı. “Serbest ticaret üzerine harika bir makale. İzin verin size bir bölümünü okuyayım:

‘Kendi özel ticaretinizin ya da sanayinizin koruyucu bir gümrük tarifesiyle teşvik edileceğini düşünmeye kandırılabilirsiniz; ama böyle bir yasanın uzun vadede zenginliği ülkeden uzak tutacağı, ithalatımızın değerini düşüreceği ve bu adadaki genel yaşam koşullarını kötüleştireceği akla yatkındır.’

“Buna ne dersin Watson?” diye bağırdı Holmes büyük bir neşeyle, memnuniyetle ellerini ovuşturarak. “Sence de hayranlık uyandıran bir düşünce değil mi?”

Dr. Mortimer, Holmes’e mesleki bir ilgiyle baktı; Sir Henry Baskerville ise şaşkın kara gözlerini bana çevirdi.

“Gümrük tarifesi ve bu tür şeylerden pek anlamam,” dedi, “ama bana öyle geliyor ki o not meselesinde izden biraz saptık.”

“Tam tersine, bence tam izin üzerindeyiz Sir Henry. Buradaki Watson yöntemlerimi sizden daha iyi bilir, ama korkarım o bile bu cümlenin önemini tam kavrayamadı.”

“Hayır, itiraf ederim ki hiçbir bağlantı göremiyorum.”

“Oysa sevgili Watson, ikisi arasında öyle yakın bir bağlantı var ki biri ötekinden çıkarılmış. ‘Canına’, ‘aklına’, ‘değer’, ‘veriyorsan’, ‘uzak’, ‘dur’... Bu sözcüklerin nereden alındığını şimdi görmüyor musun?”

“Vallahi haklısınız! Bu ne zekâ!” diye haykırdı Sir Henry.

“Hâlâ bir şüphe kaldıysa, ‘uzak dur’un tek parça hâlinde kesilmiş olması bu şüpheyi ortadan kaldırıyor.”

“Evet ya, öyle!”

“Doğrusu Bay Holmes, bu hayal edebileceğim her şeyi aşıyor,” dedi Dr. Mortimer, arkadaşıma hayranlıkla bakarak. “Birinin bu sözcüklerin bir gazeteden alındığını söylemesini anlayabilirim; ama hangi gazete olduğunu söylemeniz ve üstelik başyazıdan alındığını eklemeniz, gördüğüm en dikkate değer şeylerden biri. Bunu nasıl yaptınız?”

“Sanırım doktor, bir Afrikalının kafatasını bir Eskimonunkinden ayırt edebilirsiniz?”

“Kesinlikle.”

“Ama nasıl?”

“Çünkü bu benim özel merakım. Farklar apaçıktır. Kaş kemiği çıkıntısı, yüz açısı, çene kavisi...”

“İşte bu da benim özel merakım ve farklar da aynı ölçüde apaçık. Benim gözümde bir Times makalesinin aralıklı, burjuva harfleriyle yarım peniye satılan bir akşam gazetesinin özensiz baskısı arasında, sizin o Afrikalınızla Eskimonuz arasındaki kadar fark vardır. Harf türlerini tanımak, suç uzmanı için bilginin en temel dallarından biridir; gerçi itiraf edeyim, bir zamanlar çok gençken Leeds Mercury ile Western Morning News’ü karıştırmıştım. Ama Times başyazısı tamamen kendine özgüdür ve bu sözcükler başka hiçbir yerden alınamazdı. İş dün yapıldığına göre sözcükleri dünkü sayıda bulma ihtimalimiz çok yüksekti.”

“Sizi anlayabildiğim kadarıyla Bay Holmes,” dedi Sir Henry Baskerville, “biri bu mesajı makasla kesmiş...”

“Tırnak makasıyla,” dedi Holmes. “Kesen kişinin ‘uzak dur’ için iki kez makas vurmak zorunda kaldığına bakılırsa ağzı çok kısa bir makas olduğu görülüyor.”

“Öyle. Demek biri mesajı ağzı kısa bir makasla kesmiş, tutkalla yapıştırmış...”

“Zamkla,” dedi Holmes.

“Kâğıda zamkla yapıştırmış. Ama ‘bataklık’ sözcüğünün neden elle yazıldığını bilmek istiyorum.”

“Çünkü onu basılı hâlde bulamamış. Diğer sözcüklerin hepsi basit sözcükler ve herhangi bir sayıda bulunabilir; ama ‘bataklık’ daha az rastlanan bir sözcük.”

“Evet tabii, bu açıklıyor. Bu mesajda başka bir şey okudunuz mu Bay Holmes?”

“Bir iki işaret var, ama bütün ipuçlarını ortadan kaldırmak için büyük özen gösterilmiş. Dikkat ederseniz adres kaba harflerle basılı gibi yazılmış. Ama Times, yüksek eğitimli insanlardan başkasının elinde pek bulunmayan bir gazetedir. Bu yüzden mektubun, eğitimsiz biri gibi görünmek isteyen eğitimli bir adam tarafından hazırlandığını kabul edebiliriz; kendi el yazısını gizleme çabası da bu yazının sizin tarafınızdan biliniyor olabileceğini ya da bir gün bilinebileceğini düşündürüyor. Yine dikkat ederseniz sözcükler düzgün bir çizgi hâlinde yapıştırılmamış; bazıları ötekilerden çok daha yukarıda. Örneğin ‘canına’ olması gereken yerden epey kaymış. Bu, kesen kişinin dikkatsizliğine de işaret edebilir, telaşına ve aceleciliğine de. Genel olarak ikinci görüşe meylediyorum, çünkü belli ki mesele önemliydi ve böyle bir mektubu hazırlayanın dikkatsiz davranması pek olası değil. Acele ettiyse, bu da neden acele ettiği gibi ilginç bir soruyu akla getiriyor; çünkü sabahın erken saatlerine kadar postaya verilen herhangi bir mektup, Sir Henry otelden ayrılmadan ona ulaşırdı. Mektubu hazırlayan kişi bölünmekten mi korkuyordu? Peki kimin tarafından?”

“Artık biraz tahmin yürütme alanına giriyoruz,” dedi Dr. Mortimer.

“Daha çok, olasılıkları tartıp en muhtemel olanı seçtiğimiz alana girdiğimizi söyleyin. Bu, hayal gücünün bilimsel kullanımıdır; ama tahminimize başlamak için her zaman maddi bir temelimiz vardır. Şimdi, kuşkusuz buna tahmin diyeceksiniz, ama bu adresin bir otelde yazıldığından neredeyse eminim.”

“Bunu nasıl söyleyebiliyorsunuz?”

“Dikkatle incelerseniz hem kalemin hem de mürekkebin yazana sıkıntı verdiğini görürsünüz. Kalem tek bir sözcükte iki kez mürekkep sıçratmış ve kısacık bir adreste üç kez kurumuş; bu da şişede çok az mürekkep kaldığını gösteriyor. Oysa insan kendi kalemini ya da mürekkep şişesini nadiren bu hâle düşürür; ikisinin bir arada olması da epey ender olmalı. Ama otel mürekkebini ve otel kalemini bilirsiniz; orada başka bir şey bulmak nadirdir. Evet, Charing Cross çevresindeki otellerin çöp sepetlerini, kesilip parçalanmış Times başyazısının kalıntılarını bulana kadar inceleyebilseydik, bu tuhaf mesajı gönderen kişiyi hemen yakalayabileceğimizi söylemekte hiç tereddüt etmiyorum. Hoppala! Hoppala! Bu da ne?”

Üzerine sözcüklerin yapıştırıldığı kâğıdı gözlerine bir iki santim yaklaştırarak dikkatle inceliyordu.

“Ne var?”

“Hiçbir şey,” dedi, kâğıdı masaya atarak. “Üzerinde filigranı bile olmayan, boş bir yarım tabaka kâğıt. Bence bu tuhaf mektuptan çıkarabileceğimiz kadarını çıkardık. Peki Sir Henry, Londra’ya geldiğinizden beri başınıza ilginç başka bir şey geldi mi?”

“Hayır Bay Holmes. Sanmıyorum.”

“Birinin sizi izlediğini ya da gözetlediğini fark etmediniz mi?”

“Kendimi ucuz bir macera romanının tam ortasında buldum galiba,” dedi ziyaretçimiz. “Kim beni neden izlesin, gözetlesin?”

“Oraya geleceğiz. Bu konuya girmeden önce bize anlatacağınız başka bir şey yok mu?”

“Neyi anlatmaya değer bulduğunuza bağlı.”

“Hayatın olağan akışının dışındaki her şeyi anlatmaya değer bulurum.”

Sir Henry gülümsedi. “İngiliz hayatını henüz pek bilmiyorum, çünkü neredeyse bütün ömrüm Birleşik Devletler’de ve Kanada’da geçti. Ama umarım botlarınızın birini kaybetmek burada hayatın olağan akışından değildir.”

“Botlarınızdan birini mi kaybettiniz?”

“Sevgili efendim,” diye atıldı Dr. Mortimer, “sadece bir yere konup unutulmuştur. Otele dönünce bulursunuz. Bay Holmes’ü bu tür önemsiz şeylerle uğraştırmanın ne anlamı var?”

“Ama benden olağan akışın dışındaki her şeyi istedi.”

“Aynen öyle,” dedi Holmes, “olay ne kadar saçma görünürse görünsün. Botlarınızdan birini kaybettiğinizi mi söylüyorsunuz?”

“Eh, kaybolmuş diyelim. Dün gece ikisini de kapımın önüne koydum, sabah yalnızca biri vardı. Onları temizleyen adamdan aklı başında bir cevap alamadım. İşin kötüsü, o çifti daha dün gece Strand’den almıştım ve hiç giymemiştim.”

“Hiç giymediyseniz neden temizlenmeleri için dışarı koydunuz?”

“Taba rengi botlardı ve hiç cilalanmamışlardı. O yüzden dışarı koydum.”

“O hâlde anladığım kadarıyla dün Londra’ya varır varmaz hemen dışarı çıkıp bir çift bot aldınız?”

“Epey alışveriş yaptım. Buradaki Dr. Mortimer de benimle geldi. Anlarsınız, orada toprak ağası olacaksam ona göre giyinmeliyim; Batı’da yaşarken biraz kendimi salmış olabilirim. Başka şeylerin yanında bu kahverengi botları da aldım, altı dolar verdim, ve daha ayağıma geçirmeden biri çalındı.”

“Çalmak için tuhaf derecede işe yaramaz bir şey gibi görünüyor,” dedi Sherlock Holmes. “İtiraf edeyim, kayıp botun çok geçmeden bulunacağı konusunda ben de Dr. Mortimer’le aynı kanıdayım.”

“Ve şimdi beyler,” dedi baronet kararlı bir sesle, “bana öyle geliyor ki bildiğim o azıcık şey hakkında yeterince konuştum. Artık sözünüzü tutup hepimizin neyin peşinde olduğunu bana eksiksiz anlatmanızın zamanı geldi.”

“İsteğiniz çok yerinde,” diye cevap verdi Holmes. “Dr. Mortimer, bence hikâyenizi bize anlattığınız gibi anlatmaktan daha iyisini yapamazsınız.”

Böyle cesaretlendirilen bilim adamı dostumuz kâğıtlarını cebinden çıkardı ve bütün olayı bir önceki sabah yaptığı gibi anlattı. Sir Henry Baskerville en derin dikkatle ve arada bir şaşkınlık nidaları atarak dinledi.

“Eh, anlaşılan intikam dolu bir mirasa konmuşum,” dedi uzun anlatım bitince. “Köpeği elbette daha çocuk odasındayken duymuştum. Ailenin en sevilen hikâyesidir, ama daha önce hiç ciddiye almayı düşünmemiştim. Amcamın ölümüne gelince... her şey kafamın içinde kaynıyor gibi ve henüz netleştiremiyorum. Bunun bir polis vakası mı yoksa bir papaz vakası mı olduğuna siz de tam karar verememiş gibisiniz.”

“Aynen.”

“Bir de şimdi otelde bana gelen şu mektup meselesi var. Galiba o da yerine oturuyor.”

“Bataklıkta olup bitenler hakkında birinin bizden fazlasını bildiğini gösteriyor gibi,” dedi Dr. Mortimer.

“Ve ayrıca,” dedi Holmes, “bu kişinin size kötü niyet beslemediğini; çünkü sizi tehlikeye karşı uyarıyor.”

“Ya da kendi amaçları için beni korkutup kaçırmak istiyor olabilirler.”

“Evet, elbette bu da mümkün. Bana birkaç ilginç seçenek sunan bir sorunu tanıttığınız için size çok minnettarım Dr. Mortimer. Ama şimdi karar vermemiz gereken pratik nokta Sir Henry, sizin Baskerville Konağı’na gitmenizin akıllıca olup olmadığı.”

“Neden gitmeyecekmişim?”

“Tehlike var gibi görünüyor.”

“Bu aile şeytanından gelen bir tehlikeyi mi kastediyorsunuz, yoksa insanlardan gelen bir tehlikeyi mi?”

“İşte bunu öğrenmemiz gerekiyor.”

“Hangisi olursa olsun cevabım belli. Cehennemde hiçbir şeytan, yeryüzünde de hiçbir insan beni kendi ailemin evine gitmekten alıkoyamaz Bay Holmes; bunu son sözüm olarak kabul edebilirsiniz.” Konuşurken kara kaşları çatıldı ve yüzü koyu bir kırmızıya büründü. Baskerville’lerin ateşli mizacının bu son temsilcilerinde de sönmediği belliydi. “Bu arada,” dedi, “bana anlattığınız her şeyi düşünmeye pek vaktim olmadı. Bir adamın tek oturuşta anlayıp karar vermesi gereken büyük bir şey bu. Kararımı vermek için kendi başıma sakin bir saat geçirmek isterim. Bakın Bay Holmes, saat on bir buçuk ve ben hemen otelime dönüyorum. Siz ve arkadaşınız Dr. Watson saat ikide gelip bizimle öğle yemeği yesenize? O zaman bu işin bana nasıl göründüğünü size daha açık anlatabilirim.”

“Senin için uygun mu Watson?”

“Kesinlikle.”

“O hâlde bizi bekleyebilirsiniz. Bir araba çağırtayım mı?”

“Yürümeyi tercih ederim, çünkü bu iş beni epey sarstı.”

“Ben de memnuniyetle size yürüyüşte eşlik ederim,” dedi arkadaşı.

“O hâlde saat ikide yeniden buluşuyoruz. Görüşmek üzere, iyi günler!”

Ziyaretçilerimizin merdivenden inen ayak seslerini ve dış kapının çarpışını duyduk. Bir anda Holmes, uyuşuk bir hayalperestten bir eylem adamına dönüştü.

“Şapkan ve botların Watson, çabuk! Kaybedecek bir saniyemiz bile yok!” Sabahlığıyla odasına koştu ve birkaç saniye sonra bir redingotla geri geldi. Birlikte merdivenlerden aceleyle inip sokağa çıktık. Dr. Mortimer ile Baskerville, Oxford Street yönünde, önümüzde yaklaşık iki yüz metre ilerde hâlâ görünüyordu.

“Koşup onları durdurayım mı?”

“Dünyalar verseler olmaz sevgili Watson. Sen benimkine katlanırsan ben senin arkadaşlığından fazlasıyla memnunum. Dostlarımız akıllılar; gerçekten de yürüyüş için çok güzel bir sabah.”

Aramızdaki mesafeyi yarı yarıya azaltana kadar adımlarını hızlandırdı. Sonra yine de yüz metre kadar arkada kalarak onları Oxford Street’e ve oradan Regent Street’e doğru izledik. Bir keresinde dostlarımız durup bir dükkân vitrinine baktılar; Holmes de aynısını yaptı. Bir an sonra küçük bir memnuniyet çığlığı attı ve onun hevesli gözlerinin yönünü izleyince, sokağın öbür tarafında durmuş olan, içinde bir adam bulunan iki tekerlekli bir kira arabasının yeniden yavaş yavaş ilerlemeye başladığını gördüm.

“İşte adamımız Watson! Gel! Başka bir şey yapamasak da onu iyice görelim.”

O anda arabanın yan penceresinden bize çevrilmiş gür, kara bir sakalı ve bir çift delici gözü fark ettim. Hemen arabanın tepesindeki kapak açıldı, sürücüye bir şey bağırıldı ve araba Regent Street boyunca deli gibi uzaklaştı. Holmes hevesle etrafına başka bir araba aradı, ama görünürde boş araba yoktu. Bunun üzerine trafiğin akışı içinde çılgınca bir kovalamacaya atıldı; ama araba çok önde başlamıştı ve şimdiden gözden kaybolmuştu.

“İşte böyle!” dedi Holmes, araba seli arasından nefes nefese ve öfkeden bembeyaz kesilmiş bir hâlde çıkarken acı acı. “Hiç böyle bir talihsizlik ve böyle bir beceriksizlik görülmüş müdür? Watson, Watson, dürüst bir adamsan bunu da kaydeder, başarılarımın karşısına koyarsın!”

“Kimdi o adam?”

“Hiçbir fikrim yok.”

“Bir casus mu?”

“Duyduklarımızdan, Baskerville’in şehre geldiğinden beri biri tarafından çok yakından izlendiği açıktı. Yoksa seçtiği otelin Northumberland Oteli olduğu bu kadar çabuk nasıl bilinebilirdi? İlk gün onu izlediyseler ikinci gün de izleyeceklerini düşündüm. Belki fark etmişsindir, Dr. Mortimer efsanesini okurken iki kez pencereye gittim.”

“Evet, hatırlıyorum.”

“Sokakta oyalanan birini arıyordum ama göremedim. Akıllı bir adamla uğraşıyoruz Watson. Bu iş çok derinlere iniyor ve bizimle temas hâlinde olan gücün iyi niyetli mi kötü niyetli mi olduğuna henüz kesin olarak karar vermemiş olsam da, her zaman bir güç ve bir plan olduğunu hissediyorum. Dostlarımız gidince, onların görünmez takipçisini belirleyebilmek umuduyla hemen peşlerinden çıktım. Adam öyle kurnazdı ki yürüyerek izlemeye güvenmemiş, bir araba kullanmıştı; böylece onların arkasında oyalanabiliyor ya da yanlarından hızla geçip dikkatlerinden kaçabiliyordu. Yönteminin bir avantajı daha vardı: onlar bir araba tutarsa hemen peşlerine düşmeye hazırdı. Ama bunun apaçık bir dezavantajı da var.”

“Onu arabacının eline düşürüyor.”

“Aynen.”

“Ne yazık ki numarasını alamadık!”

“Sevgili Watson, ne kadar beceriksizlik etmiş olsam da numarayı almayı ihmal ettiğimi ciddi ciddi düşünmüyorsun herhâlde? 2704 numara bizim adamımız. Ama şimdilik bunun bize bir yararı yok.”

“Daha fazlasını nasıl yapabileceğini anlayamıyorum.”

“Arabayı fark eder etmez dönüp öbür yöne yürümeliydim. Sonra keyfimce ikinci bir araba tutup ilkini uygun bir mesafeden izlemeliydim; ya da daha iyisi, Northumberland Oteli’ne gidip orada beklemeliydim. Meçhul adamımız Baskerville’i otele kadar izledikten sonra, onun oyununu ona karşı oynayıp nereye gittiğini görme fırsatımız olurdu. Oysa şimdi, rakibimizin olağanüstü bir hız ve enerjiyle yararlandığı düşüncesiz bir heves yüzünden kendimizi ele verdik ve adamımızı kaybettik.”

Bu konuşma sırasında Regent Street boyunca ağır ağır yürüyorduk; Dr. Mortimer ile arkadaşı çoktan önümüzde gözden kaybolmuştu.

“Onları izlememizin bir anlamı yok,” dedi Holmes. “Gölge gitti ve geri gelmeyecek. Elimizde başka hangi kozların olduğuna bakmalı ve onları kararlılıkla oynamalıyız. Arabanın içindeki adamın yüzüne yemin edebilir misin?”

“Yalnızca sakalına yemin edebilirim.”

“Ben de öyle; buradan büyük ihtimalle takma sakal olduğu sonucunu çıkarıyorum. Böyle hassas bir iş peşindeki akıllı bir adamın sakala, yüzünü gizlemek dışında ihtiyacı olmaz. Gir buraya Watson!”

Mahalledeki ulak bürolarından birine girdi; müdür onu sıcak bir şekilde karşıladı.

“Ah Wilson, görüyorum ki sana yardım etme şansına eriştiğim o küçük vakayı unutmamışsın?”

“Hayır efendim, kesinlikle unutmadım. Adımı, belki de hayatımı kurtardınız.”

“Abartıyorsun azizim. Wilson, hatırladığım kadarıyla çocukların arasında soruşturma sırasında biraz yetenek gösteren Cartwright adında bir delikanlı vardı.”

“Evet efendim, hâlâ bizimle.”

“Onu çağırabilir misin? Teşekkür ederim! Bir de şu beş sterlinlik banknotu bozdurursan memnun olurum.”

Parlak, zeki yüzlü on dört yaşlarında bir oğlan müdürün çağrısına uymuştu. Şimdi ünlü dedektife büyük bir saygıyla bakıyordu.

“Bana Oteller Rehberi’ni ver,” dedi Holmes. “Teşekkürler! Şimdi Cartwright, burada hepsi Charing Cross’un hemen yakınında bulunan yirmi üç otelin adı var. Görüyor musun?”

“Evet efendim.”

“Bunları sırayla tek tek ziyaret edeceksin.”

“Evet efendim.”

“Her birinde işe dış kapıdaki hamala bir şilin vererek başlayacaksın. İşte yirmi üç şilin.”

“Evet efendim.”

“Ona dünkü atık kâğıtları görmek istediğini söyleyeceksin. Önemli bir telgrafın yanlış yere gittiğini ve onu aradığını söyleyeceksin. Anladın mı?”

“Evet efendim.”

“Ama asıl aradığın şey, makasla birkaç delik açılmış Times’ın orta sayfası. İşte bir Times nüshası. Bu sayfa. Kolayca tanıyabilirsin, değil mi?”

“Evet efendim.”

“Her seferinde dış kapı hamalı içerideki kapıcıyı çağıracak; ona da bir şilin vereceksin. İşte yirmi üç şilin daha. Sonra yirmi üç vakanın muhtemelen yirmisinde önceki günün atıklarının yakıldığını ya da götürüldüğünü öğreneceksin. Diğer üç vakada sana bir kâğıt yığını gösterilecek ve sen de Times’ın bu sayfasını onun içinde arayacaksın. Onu bulma ihtimalin son derece düşük. Acil durumlar için on şilin fazlası var. Akşamdan önce Baker Street’e telgrafla rapor ver. Şimdi Watson, bize yalnızca 2704 numaralı arabacının kim olduğunu telgrafla öğrenmek kalıyor; sonra da otele gitme vaktimiz gelene kadar Bond Street’teki resim galerilerinden birine uğrayıp zaman geçiririz.”$kitap$, 1778) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 4, $kitap$5. Kopan Üç İp$kitap$, $kitap$Sherlock Holmes’ün, zihnini istediği zaman başka şeylerden tamamen ayırabilme gibi çok dikkate değer bir yeteneği vardı. İki saat boyunca içine düştüğümüz o tuhaf iş unutulmuş gibiydi; kendini tamamen modern Belçikalı ustaların tablolarına kaptırmıştı. Galeriden çıktığımız andan Northumberland Oteli’ne varana kadar, hakkında son derece ham fikirleri olduğu sanattan başka hiçbir şeyden söz etmedi.

“Sir Henry Baskerville yukarıda sizi bekliyor,” dedi resepsiyon memuru. “Geldiğinizde sizi hemen yukarı çıkarmamı istedi.”

“Kayıt defterinize bakmamın bir sakıncası var mı?” dedi Holmes.

“Hiç yok.”

Deftere göre Baskerville’den sonra iki isim eklenmişti. Biri Newcastle’dan Theophilus Johnson ve ailesiydi; diğeri Alton, High Lodge’dan Bayan Oldmore ve hizmetçisiydi.

“Bu kesinlikle eskiden tanıdığım Johnson olmalı,” dedi Holmes kapıcıya. “Avukattır, değil mi; kır saçlı, hafif aksayarak yürür?”

“Hayır efendim, bu kömür madeni sahibi Bay Johnson; çok hareketli bir beyefendi, sizden yaşlı değildir.”

“Mesleği konusunda yanılıyor olmayasınız?”

“Hayır efendim! Yıllardır bu otelde kalır, onu çok iyi tanırız.”

“Ah, bu meseleyi kapatıyor. Bayan Oldmore da; bu adı hatırlar gibiyim. Merakımı bağışlayın, ama insan bir dostunu ziyarete gelince çoğu zaman başka birine de rastlar.”

“Hasta bir hanımefendidir efendim. Kocası bir zamanlar Gloucester belediye başkanıydı. Şehre geldiğinde hep bize gelir.”

“Teşekkür ederim; korkarım onunla tanıştığımı iddia edemem. Bu sorularla çok önemli bir gerçeği ortaya koyduk Watson,” diye devam etti alçak sesle, birlikte yukarı çıkarken. “Artık dostumuzla bu kadar ilgilenen kişilerin onun kendi oteline yerleşmediklerini biliyoruz. Bu da gördüğümüz gibi onu gözetlemeye çok hevesli olsalar da, onun kendilerini görmemesini de aynı ölçüde istedikleri anlamına geliyor. Bu çok şey anlatan bir gerçek.”

“Neyi anlatıyor?”

“Şunu anlatıyor... hoppala, azizim, ne oldu Allah aşkına?”

Merdivenin başını dönünce Sir Henry Baskerville’in ta kendisiyle burun buruna gelmiştik. Yüzü öfkeden kızarmıştı ve elinin birinde eski, tozlu bir bot tutuyordu. O kadar öfkeliydi ki doğru dürüst konuşamıyordu; konuştuğunda da sabah ondan duyduğumuzdan çok daha ağır bir Batı şivesiyle konuşuyordu.

“Bana öyle geliyor ki bu otelde beni enayi yerine koyuyorlar,” diye bağırdı. “Dikkat etmezlerse yanlış adamla oyun oynadıklarını görecekler. Vallahi o herif kayıp botumu bulamazsa iş çıkacak. Ben de şakadan anlarım Bay Holmes, ama bu sefer biraz ileri gittiler.”

“Hâlâ botunuzu mu arıyorsunuz?”

“Evet efendim, ve bulmaya da kararlıyım.”

“Ama yeni, kahverengi bir bot olduğunu söylemiştiniz, değil mi?”

“Öyleydi efendim. Şimdi de eski, siyah bir bot.”

“Ne! Yoksa demek istiyorsunuz ki...?”

“Tam da bunu demek istiyorum. Dünyada yalnızca üç çiftim vardı: yeni kahverengiler, eski siyahlar ve şu an giydiğim rugan ayakkabılar. Dün gece kahverengilerden birini aldılar, bugün de siyahlardan birini aşırdılar. Ee, buldun mu? Söylesene adam, dikilip bakma öyle!”

Telaşlı bir Alman garson sahneye çıkmıştı.

“Hayır efendim; bütün otelde sordum soruşturdum, ama kimseden bir şey duyamadım.”

“Bak, ya o bot güneş batmadan geri gelir ya da müdürü görüp bu otelden hemen çıkıp gideceğimi söylerim.”

“Bulunacak efendim; söz veriyorum, biraz sabrederseniz bulunacak.”

“Bulunsa iyi olur, çünkü bu hırsız yatağında kaybedeceğim son eşyam bu olacak. Neyse, neyse Bay Holmes, böyle önemsiz bir şeyle sizi rahatsız ettiğim için kusura bakmayın...”

“Bence rahatsız edilmeye fazlasıyla değer.”

“Bakıyorum da bu konuda çok ciddisiniz.”

“Bunu nasıl açıklıyorsunuz?”

“Açıklamaya kalkışmıyorum bile. Başıma gelmiş en çılgınca, en tuhaf şey gibi görünüyor.”

“En tuhafı belki...” dedi Holmes düşünceli bir sesle.

“Siz kendiniz ne çıkarıyorsunuz?”

“Doğrusu henüz anladığımı iddia etmiyorum. Bu vakanız çok karmaşık Sir Henry. Amcanızın ölümüyle birlikte ele alındığında, uğraştığım beş yüz büyük vakanın hiçbirinin bu kadar derinlere uzandığından emin değilim. Ama elimizde birkaç ip var ve büyük ihtimalle bunlardan biri bizi gerçeğe götürecek. Yanlışını izleyerek vakit kaybedebiliriz, ama er ya da geç doğrusuna rastlarız.”

Bizi bir araya getiren işten pek söz edilmeyen hoş bir öğle yemeği yedik. Holmes, Baskerville’e niyetlerini, sonrasında çekildiğimiz özel oturma odasında sordu.

“Baskerville Konağı’na gitmek.”

“Ne zaman?”

“Hafta sonunda.”

“Genel olarak,” dedi Holmes, “kararınızın akıllıca olduğunu düşünüyorum. Londra’da izlendiğinize dair bol kanıtım var; bu büyük şehrin milyonları arasında bu insanların kim olduğunu ya da amaçlarının ne olabileceğini bulmak zor. Niyetleri kötüyse size bir zarar verebilirler ve biz de bunu önlemekte çaresiz kalırız. Bu sabah evimden çıktığınızda izlendiğinizi bilmiyordunuz, değil mi Dr. Mortimer?”

Dr. Mortimer şiddetle irkildi. “İzlendik mi! Kim tarafından?”

“Ne yazık ki işte bunu size söyleyemem. Dartmoor’daki komşularınız ya da tanıdıklarınız arasında gür, kara sakallı bir adam var mı?”

“Hayır... ya da durun bakayım... evet, var. Sir Charles’ın kâhyası Barrymore gür, kara sakallı bir adam.”

“Ha! Barrymore nerede?”

“Konağın başında.”

“Gerçekten orada mı, yoksa herhangi bir ihtimalle Londra’da olabilir mi, bunu öğrensek iyi olur.”

“Bunu nasıl yapabilirsiniz?”

“Bana bir telgraf formu verin. ‘Sir Henry için her şey hazır mı?’ Bu yeter. Adres: Bay Barrymore, Baskerville Konağı. En yakın telgrafhane neresi? Grimpen. Çok güzel, Grimpen posta müdürüne ikinci bir telgraf göndereceğiz: ‘Bay Barrymore’a gönderilen telgraf bizzat kendisine teslim edilecek. Kendisi yoksa lütfen Northumberland Oteli’nde Sir Henry Baskerville’e telgrafla bildiriniz.’ Bu, Barrymore’un Devonshire’da görevinin başında olup olmadığını akşamdan önce bize bildirir.”

“Doğru,” dedi Baskerville. “Bu arada Dr. Mortimer, bu Barrymore da kim oluyor?”

“Ölen eski bekçinin oğlu. Dört kuşaktır konağa onlar bakıyor. Bildiğim kadarıyla kendisi ve karısı kontluktaki herhangi bir çift kadar saygın insanlardır.”

“Aynı zamanda,” dedi Baskerville, “konakta aileden kimse olmadığı sürece bu insanların çok güzel bir evi olduğu ve yapacak hiçbir işleri olmadığı da apaçık.”

“Bu doğru.”

“Barrymore, Sir Charles’ın vasiyetinden bir şey kazandı mı?” diye sordu Holmes.

“Kendisine ve karısına beşer yüz sterlin kaldı.”

“Ha! Bunu alacaklarını biliyorlar mıydı?”

“Evet; Sir Charles vasiyetinin maddelerinden söz etmeyi çok severdi.”

“Bu çok ilginç.”

“Umarım,” dedi Dr. Mortimer, “Sir Charles’tan miras alan herkese şüpheyle bakmıyorsunuzdur; çünkü bana da bin sterlin kaldı.”

“Sahi mi! Başka kim?”

“Bazı kişilere pek çok önemsiz miktar ve çok sayıda hayır kurumuna bağışlar vardı. Geri kalanın hepsi Sir Henry’ye kaldı.”

“Geri kalan ne kadardı?”

“Yedi yüz kırk bin sterlin.”

Holmes şaşkınlıkla kaşlarını kaldırdı. “Söz konusu olanın bu kadar devasa bir meblağ olduğundan haberim yoktu,” dedi.

“Sir Charles zengin olarak bilinirdi, ama menkul kıymetlerini incelemeye başlayana kadar ne kadar zengin olduğunu bilmiyorduk. Mülkün toplam değeri bir milyona yakındı.”

“Aman Tanrım! Bu, bir adamın uğruna gözü kara bir oyun oynayabileceği bir ödül. Bir soru daha Dr. Mortimer. Diyelim ki buradaki genç dostumuza bir şey oldu —bu tatsız varsayımı bağışlayın!— mülkü kim miras alırdı?”

“Sir Charles’ın küçük kardeşi Rodger Baskerville bekâr öldüğü için mülk, uzak kuzenler olan Desmond’lara geçerdi. James Desmond, Westmoreland’de yaşlı bir din adamı.”

“Teşekkür ederim. Bu ayrıntıların hepsi çok ilginç. Bay James Desmond’la tanıştınız mı?”

“Evet; bir keresinde Sir Charles’ı ziyarete gelmişti. Saygıdeğer görünüşlü, ermişçe bir hayat süren bir adam. Hatırlıyorum, Sir Charles ısrar ettiği hâlde ondan herhangi bir bağış kabul etmeyi reddetmişti.”

“Ve bu sade zevkli adam, Sir Charles’ın binlercesinin varisi olacaktı.”

“Mülkün varisi olurdu, çünkü mülk vakıf olarak bağlıdır. Paranın da varisi olurdu, tabii şimdiki sahibi aksini vasiyet etmezse; o da elbette parayla dilediğini yapabilir.”

“Siz vasiyetinizi yaptınız mı Sir Henry?”

“Hayır Bay Holmes, yapmadım. Vaktim olmadı, çünkü işlerin ne durumda olduğunu daha dün öğrendim. Ama her hâlükârda paranın unvan ve mülkle birlikte gitmesi gerektiğini düşünüyorum. Zavallı amcamın fikri de buydu. Sahibi, mülkü ayakta tutacak kadar parası yoksa Baskerville’lerin şanını nasıl yeniden kuracak? Ev, toprak ve dolarlar bir arada olmalı.”

“Kesinlikle. Peki Sir Henry, gecikmeden Devonshire’a gitmenizin doğru olacağı konusunda sizinle aynı fikirdeyim. Koymam gereken tek bir şart var. Kesinlikle yalnız gitmemelisiniz.”

“Dr. Mortimer benimle dönüyor.”

“Ama Dr. Mortimer’in bakması gereken hastaları var ve evi sizinkinden millerce uzakta. Dünyanın bütün iyi niyetiyle bile size yardım edemeyebilir. Hayır Sir Henry, yanınıza her zaman yanınızda olacak, güvenilir bir adam almalısınız.”

“Sizin gelmeniz mümkün mü Bay Holmes?”

“İşler bir krize varırsa bizzat orada bulunmaya çalışırım; ama geniş danışmanlık işlerim ve dört bir yandan bana gelen sürekli ricalar yüzünden Londra’dan belirsiz bir süre ayrı kalmamın imkânsız olduğunu anlarsınız. Şu anda İngiltere’nin en saygın isimlerinden biri bir şantajcı tarafından lekeleniyor ve feci bir skandalı yalnızca ben durdurabilirim. Dartmoor’a gitmemin ne kadar imkânsız olduğunu görüyorsunuz.”

“O hâlde kimi önerirsiniz?”

Holmes elini koluma koydu. “Arkadaşım bunu üstlenirse, zor bir durumdayken yanınızda bulunmaya ondan daha değer bir adam yoktur. Bunu benden daha büyük bir güvenle kimse söyleyemez.”

Öneri beni tamamen hazırlıksız yakaladı; ama cevap vermeye fırsat bulamadan Baskerville elimi yakalayıp içtenlikle sıktı.

“İşte bu gerçekten çok nazik bir davranış Dr. Watson,” dedi. “Durumumu görüyorsunuz; meseleyi de en az benim kadar biliyorsunuz. Baskerville Konağı’na gelip bu işte bana yardım ederseniz bunu asla unutmam.”

Macera vaadi beni her zaman büyülemiştir; Holmes’ün sözleri ve baronetin beni yol arkadaşı olarak bu kadar hevesle karşılaması da gururumu okşadı.

“Memnuniyetle gelirim,” dedim. “Vaktimi bundan daha iyi nasıl değerlendirebilirim bilmiyorum.”

“Ve bana çok dikkatli raporlar göndereceksin,” dedi Holmes. “Bir kriz çıktığında, ki çıkacak, nasıl davranacağını sana ben söyleyeceğim. Sanırım cumartesiye kadar her şey hazır olur?”

“Bu Dr. Watson’a uyar mı?”

“Kesinlikle.”

“O hâlde aksini duymazsanız cumartesi Paddington’dan kalkan on otuz treninde buluşuyoruz.”

Gitmek için kalkmıştık ki Baskerville bir zafer çığlığı attı ve odanın köşelerinden birine dalarak bir dolabın altından kahverengi bir bot çıkardı.

“Kayıp botum!” diye bağırdı.

“Bütün güçlüklerimiz de böyle kolayca yok olsun!” dedi Sherlock Holmes.

“Ama bu çok tuhaf bir şey,” dedi Dr. Mortimer. “Öğle yemeğinden önce bu odayı dikkatle aramıştım.”

“Ben de aradım,” dedi Baskerville. “Her santimini.”

“O zaman burada kesinlikle bot yoktu.”

“Öyleyse garson onu biz öğle yemeği yerken buraya koymuş olmalı.”

Alman garson çağrıldı, ama olaydan hiçbir şey bilmediğini söyledi; hiçbir soruşturma da meseleyi aydınlatamadı. Birbirini öyle hızla izleyen o sürekli ve görünüşte amaçsız küçük gizemler dizisine bir halka daha eklenmişti. Sir Charles’ın ölümünün bütün o karanlık hikâyesini bir yana bırakırsak, iki gün içinde birbiri ardına açıklanamaz olaylar yaşamıştık: basılı harflerden yapılmış mektubun gelişi, kira arabasındaki kara sakallı casus, yeni kahverengi botun kayboluşu, eski siyah botun kayboluşu ve şimdi de yeni kahverengi botun geri dönüşü. Baker Street’e dönerken Holmes arabada sessizce oturdu; çatık kaşlarından ve keskinleşmiş yüzünden, onun zihninin de benimki gibi bütün bu tuhaf ve görünüşte birbirinden kopuk olayların yerleşebileceği bir plan kurmaya çalışmakla meşgul olduğunu anlıyordum. Bütün öğleden sonra ve akşamın geç saatlerine kadar tütünün ve düşüncelerin içinde kaybolmuş hâlde oturdu.

Akşam yemeğinden hemen önce iki telgraf getirildi. İlki şöyleydi:

Barrymore’un konakta olduğunu az önce öğrendim. BASKERVILLE.

İkincisi:

Söylendiği gibi yirmi üç oteli ziyaret ettim ama üzülerek bildiririm ki kesilmiş Times sayfasının izini bulamadım. CARTWRIGHT.

“İşte iki ipim koptu Watson. Her şeyin aleyhine gittiği bir vakadan daha teşvik edici bir şey yoktur. Başka bir koku bulmak için etrafı kollamalıyız.”

“Casusu taşıyan arabacı hâlâ elimizde.”

“Aynen. Adını ve adresini Resmî Sicil Dairesi’nden öğrenmek için telgraf çektim. Bu benim soruma bir cevap olsa şaşırmam.”

Ama kapı zili bir cevaptan bile daha memnun edici bir şey çıktı; çünkü kapı açıldı ve belli ki adamın ta kendisi olan kaba görünüşlü biri içeri girdi.

“Merkez bürodan, bu adresteki bir beyefendinin 2704 numarayı sorduğuna dair haber aldım,” dedi. “Yedi yıldır arabamı sürüyorum ve hakkımda tek bir şikâyet olmadı. Bana karşı ne derdiniz olduğunu yüzünüze sormak için doğrudan araba yerinden buraya geldim.”

“Dünyada sana karşı hiçbir derdim yok dostum,” dedi Holmes. “Tam tersine, sorularıma açık cevaplar verirsen sana yarım altın vereceğim.”

“Eh, bugün şanslı günümmüş, hiç şüphe yok,” dedi arabacı sırıtarak. “Ne sormak istiyordunuz efendim?”

“Önce adını ve adresini; ileride sana yine ihtiyacım olursa diye.”

“John Clayton, Turpey Sokağı 3, Borough. Arabam Waterloo İstasyonu yakınındaki Shipley’nin araba yerinden çıkar.”

Sherlock Holmes bunu not etti.

“Şimdi Clayton, bu sabah saat onda gelip bu evi gözetleyen ve sonra iki beyefendiyi Regent Street boyunca izleyen müşterin hakkında bana her şeyi anlat.”

Adam şaşırmış ve biraz mahcup görünüyordu. “Size bir şey anlatmamın bir yararı yok, çünkü zaten benim kadar biliyor gibisiniz,” dedi. “Doğrusu o beyefendi bana dedektif olduğunu ve onun hakkında kimseye bir şey söylememem gerektiğini söyledi.”

“Dostum, bu çok ciddi bir iş ve benden bir şey saklamaya kalkarsan kendini epey kötü bir durumda bulabilirsin. Müşterinin sana dedektif olduğunu söylediğini mi söylüyorsun?”

“Evet, söyledi.”

“Bunu ne zaman söyledi?”

“Benden ayrılırken.”

“Başka bir şey söyledi mi?”

“Adını söyledi.”

Holmes bana hızlı, muzaffer bir bakış fırlattı. “Ah, adını söyledi demek? Bu tedbirsizlik olmuş. Söylediği ad neydi?”

“Adı,” dedi arabacı, “Bay Sherlock Holmes’tü.”

Arkadaşımın, arabacının bu cevabı karşısında olduğu kadar şaşkına döndüğünü hiç görmemiştim. Bir an sessiz bir hayretle oturdu. Sonra içten bir kahkaha patlattı.

“Bir dokunuş Watson, inkâr edilemez bir dokunuş!” dedi. “Kendi kılıcım kadar hızlı ve esnek bir kılıç hissediyorum. Bu sefer beni çok güzel vurdu. Demek adı Sherlock Holmes’tü, öyle mi?”

“Evet efendim, beyefendinin adı buydu.”

“Mükemmel! Onu nerede bindirdiğini ve olan her şeyi anlat.”

“Dokuz buçukta Trafalgar Meydanı’nda bana el etti. Dedektif olduğunu söyledi ve bütün gün tam olarak istediğini yaparsam ve hiç soru sormazsam bana iki gine vereceğini teklif etti. Seve seve kabul ettim. Önce Northumberland Oteli’ne gittik ve iki beyefendi çıkıp duraktan bir araba tutana kadar orada bekledik. Onların arabasını, buralarda bir yerde durana kadar izledik.”

“Tam bu kapının önünde,” dedi Holmes.

“Doğrusu bundan emin olamam, ama sanırım müşterim her şeyi biliyordu. Sokağın ortasında durduk ve bir buçuk saat bekledik. Sonra iki beyefendi yürüyerek yanımızdan geçti, biz de Baker Street boyunca izledik ve...”

“Biliyorum,” dedi Holmes.

“...ta ki Regent Street’in dörtte üçüne gelene kadar. Sonra benim beyefendi kapağı açtı ve olabildiğince hızlı bir şekilde hemen Waterloo İstasyonu’na sürmemi bağırdı. Kısrağı kamçıladım ve on dakikadan kısa bir sürede oradaydık. Sonra iki ginesini adam gibi ödedi ve istasyona girip gitti. Yalnız tam ayrılırken döndü ve dedi ki: ‘Bay Sherlock Holmes’ü taşıdığını bilmek ilgini çekebilir.’ Adı böyle öğrendim.”

“Anlıyorum. Onu bir daha görmedin mi?”

“İstasyona girdikten sonra görmedim.”

“Peki Bay Sherlock Holmes’ü nasıl tarif edersin?”

Arabacı başını kaşıdı. “Doğrusu tarif etmesi pek kolay bir beyefendi değildi. Kırk yaşında derim, orta boyluydu, sizden beş altı santim kısa efendim. Kibar takımı gibi giyinmişti, ucu küt kesilmiş kara bir sakalı ve solgun bir yüzü vardı. Bundan fazlasını söyleyebilir miyim bilmiyorum.”

“Gözlerinin rengi?”

“Hayır, onu söyleyemem.”

“Hatırlayabildiğin başka bir şey yok mu?”

“Hayır efendim; hiçbir şey.”

“Pekâlâ, al şu yarım altınını. Daha fazla bilgi getirirsen seni bir tane daha bekliyor. İyi geceler!”

“İyi geceler efendim, teşekkürler!”

John Clayton kıkırdayarak çıktı; Holmes de omuz silkerek ve buruk bir gülümsemeyle bana döndü.

“Üçüncü ipimiz de koptu ve başladığımız yerde bitirdik,” dedi. “Kurnaz alçak! Numaramızı biliyordu, Sir Henry Baskerville’in bana danıştığını biliyordu, Regent Street’te benim kim olduğumu fark etti, arabanın numarasını aldığımı ve arabacıyı bulacağımı tahmin etti ve bu küstah mesajı geri gönderdi. Sana söylüyorum Watson, bu sefer kılıcımıza layık bir düşmanla karşı karşıyayız. Londra’da mat oldum. Sana ancak Devonshire’da daha iyi şanslar dileyebilirim. Ama içim pek rahat değil.”

“Ne konuda?”

“Seni göndermek konusunda. Çirkin bir iş bu Watson, çirkin ve tehlikeli bir iş; ne kadar çok görürsem o kadar az hoşuma gidiyor. Evet azizim, gülebilirsin, ama sana söz veriyorum, seni yeniden Baker Street’te sağ salim görmekten çok mutlu olacağım.”$kitap$, 1490) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 5, $kitap$6. Baskerville Konağı$kitap$, $kitap$Sir Henry Baskerville ile Dr. Mortimer kararlaştırılan gün hazırdı ve anlaştığımız gibi Devonshire’a doğru yola çıktık. Bay Sherlock Holmes benimle istasyona kadar geldi ve bana son tembihlerini ve öğütlerini verdi.

“Kuram ya da şüphe önererek zihnini etkilemeyeceğim Watson,” dedi. “Senden yalnızca bana gerçekleri olabildiğince eksiksiz bildirmeni istiyorum; kuram kurmayı bana bırakabilirsin.”

“Ne tür gerçekler?” diye sordum.

“Vakayla ne kadar dolaylı olursa olsun ilgisi olabilecek her şey; özellikle de genç Baskerville ile komşuları arasındaki ilişkiler ya da Sir Charles’ın ölümüyle ilgili yeni ayrıntılar. Son birkaç günde kendim de bazı araştırmalar yaptım, ama korkarım sonuçlar olumsuz. Kesin görünen tek bir şey var: bir sonraki varis olan Bay James Desmond çok iyi huylu, yaşlı bir beyefendi; dolayısıyla bu takibin kaynağı o değil. Onu hesaplarımızdan tamamen çıkarabileceğimizi gerçekten düşünüyorum. Geriye bataklıkta Sir Henry Baskerville’in çevresinde gerçekten bulunacak insanlar kalıyor.”

“İlk iş bu Barrymore çiftinden kurtulmak iyi olmaz mı?”

“Kesinlikle hayır. Bundan büyük bir hata yapamazsın. Masumlarsa bu acımasız bir haksızlık olur; suçlularsa suçlarını kanıtlama şansından tamamen vazgeçmiş oluruz. Hayır, hayır, onları şüpheliler listemizde tutacağız. Sonra, yanlış hatırlamıyorsam konakta bir seyis var. Bataklıkta iki çiftçi var. Tamamen dürüst olduğuna inandığım dostumuz Dr. Mortimer var, bir de hakkında hiçbir şey bilmediğimiz karısı. Şu doğa bilimci Stapleton var, bir de çekici bir genç hanım olduğu söylenen kız kardeşi. Lafter Konağı’ndan Bay Frankland var; o da bilinmeyen bir etken. Bir iki komşu daha var. İşte özellikle incelemen gereken insanlar bunlar.”

“Elimden geleni yapacağım.”

“Silahın var sanırım?”

“Evet, yanıma almayı uygun buldum.”

“Kesinlikle. Tabancanı gece gündüz yanında tut ve tedbirini asla elden bırakma.”

Dostlarımız birinci sınıf bir kompartıman ayarlamış ve peronda bizi bekliyorlardı.

“Hayır, hiçbir haberimiz yok,” dedi Dr. Mortimer arkadaşımın sorularına cevap olarak. “Bir şeye yemin edebilirim: son iki gündür izlenmedik. Hiçbir zaman dikkatle etrafı kollamadan dışarı çıkmadık ve kimse gözümüzden kaçamazdı.”

“Hep birlikte kaldınız sanırım?”

“Dün öğleden sonra hariç. Şehre geldiğimde genellikle bir günümü tamamen eğlenceye ayırırım; ben de onu Cerrahlar Koleji Müzesi’nde geçirdim.”

“Ben de parka insanları seyretmeye gittim,” dedi Baskerville.

“Ama hiçbir sorun yaşamadık.”

“Yine de tedbirsizlikti,” dedi Holmes, başını sallayarak ve çok ciddi bir yüzle. “Rica ederim Sir Henry, yalnız dolaşmayın. Dolaşırsanız başınıza büyük bir felaket gelecek. Öbür botunuzu buldunuz mu?”

“Hayır efendim, sonsuza dek gitti.”

“Öyle mi. Bu çok ilginç. Peki, hoşça kalın,” diye ekledi, tren perondan kaymaya başlarken. “Sir Henry, Dr. Mortimer’in bize okuduğu o tuhaf eski efsanedeki cümlelerden birini aklınızda tutun ve kötülüğün güçlerinin yükseldiği o karanlık saatlerde bataklıktan uzak durun.”

Peronu çok geride bıraktığımızda dönüp baktım ve Holmes’ün uzun, sert görünüşlü siluetinin kıpırdamadan durup arkamızdan baktığını gördüm.

Yolculuk hızlı ve hoş geçti; ben de onu iki yol arkadaşımı daha yakından tanımakla ve Dr. Mortimer’in spanieliyle oynamakla geçirdim. Birkaç saat içinde kahverengi toprak kızıla dönmüş, tuğlanın yerini granit almış ve iyi çitlenmiş tarlalarda kızıl inekler otlamaya başlamıştı; gür otlar ve daha bereketli bitki örtüsü daha zengin ama daha nemli bir iklimi haber veriyordu. Genç Baskerville hevesle pencereden dışarı bakıyor ve Devon manzarasının tanıdık özelliklerini tanıdıkça sevinçle haykırıyordu.

“Buradan ayrıldığımdan beri dünyanın epey bir kısmını gezdim Dr. Watson,” dedi, “ama buraya benzeyen bir yer görmedim.”

“Kendi kontluğu üzerine yemin etmeyen bir Devonshire’lı görmedim,” dedim.

“Bu, kontluk kadar insanların soyuna da bağlı,” dedi Dr. Mortimer. “Buradaki dostumuza bir bakış, içinde Kelt coşkusunu ve bağlılık gücünü taşıyan yuvarlak Kelt kafasını ortaya koyuyor. Zavallı Sir Charles’ın kafası çok ender bir tipti; özellikleri yarı Gal, yarı İvern’di. Ama Baskerville Konağı’nı son gördüğünüzde çok küçüktünüz, değil mi?”

“Babam öldüğünde daha on üç on dört yaşlarında bir çocuktum ve konağı hiç görmemiştim, çünkü babam Güney Kıyısı’nda küçük bir kır evinde yaşıyordu. Oradan doğruca Amerika’daki bir dostun yanına gittim. Size söyleyeyim, her şey bana da Dr. Watson’a olduğu kadar yeni ve bataklığı görmeye can atıyorum.”

“Öyle mi? O zaman dileğiniz kolayca yerine gelir, çünkü işte bataklığı ilk görüşünüz,” dedi Dr. Mortimer, kompartımanın penceresinden işaret ederek.

Tarlaların yeşil karelerinin ve bir korunun alçak kıvrımının ötesinde, uzakta, tuhaf, sivri tepeli, gri, hüzünlü bir tepe yükseliyordu; uzaklıktan soluk ve belirsiz, bir rüyadaki fantastik bir manzara gibi. Baskerville uzun süre gözleri ona dikili oturdu ve onun hevesli yüzünde bunun kendisi için ne kadar anlamlı olduğunu okudum: soyunun erkeklerinin bunca uzun süre hüküm sürdüğü ve bunca derin iz bıraktığı o tuhaf yeri ilk kez görüyordu. Tüvit takımı ve Amerikan aksanıyla sıradan bir tren kompartımanının köşesinde oturuyordu; ama yine de onun esmer, anlamlı yüzüne baktıkça, o asil kanlı, ateşli ve buyurgan adamlardan oluşan uzun soyun ne kadar gerçek bir torunu olduğunu her zamankinden çok hissettim. Kalın kaşlarında, hassas burun deliklerinde ve iri, ela gözlerinde gurur, yiğitlik ve güç vardı. O ürkütücü bataklıkta önümüzde zor ve tehlikeli bir arayış bekliyorsa, bu en azından uğruna risk alınabilecek, riski cesurca paylaşacağından emin olunabilecek bir yoldaştı.

Tren yol üzerindeki küçük bir istasyonda durdu ve hepimiz indik. Dışarıda, alçak beyaz çitin ötesinde, iki küçük güçlü atın çektiği bir yük arabası bekliyordu. Gelişimiz belli ki büyük bir olaydı, çünkü istasyon şefi ve hamallar eşyalarımızı taşımak için etrafımızı sardı. Tatlı, sade bir köy yeriydi; ama kapının yanında, koyu üniformalı, asker görünüşlü iki adamın kısa tüfeklerine yaslanmış hâlde durduğunu ve geçerken bize keskin bakışlar fırlattığını görünce şaşırdım. Sert yüzlü, budaklı bir ağaç gibi buruşmuş, ufak tefek arabacı Sir Henry Baskerville’i selamladı ve birkaç dakika içinde geniş, beyaz yol boyunca hızla uçuyorduk. İki yanımızda dalgalı otlaklar yükseliyor, eski, üçgen alınlıklı evler sık yeşil yaprakların arasından gözüküyordu; ama huzurlu ve güneşli kırların ardında, akşam göğüne karşı kapkara, sivri ve uğursuz tepelerle bölünmüş, bataklığın uzun, kasvetli kıvrımı hep yükseliyordu.

Araba bir yan yola saptı ve yüzyıllardır tekerleklerin aşındırdığı derin patikalardan yukarı kıvrılarak çıktık; iki yanımızda damlayan yosunlarla ve etli dil eğrelti otlarıyla ağırlaşmış yüksek setler vardı. Bronzlaşan eğrelti otları ve benekli böğürtlen çalıları batan güneşin ışığında parıldıyordu. Hâlâ durmadan yükselerek dar bir granit köprüden geçtik ve gri kaya parçalarının arasında köpürüp gürleyerek hızla akan gürültülü bir derenin kenarından ilerledik. Hem yol hem dere, bodur meşe ve çam ağaçlarıyla dolu bir vadinin içinden kıvrıla kıvrıla yukarı tırmanıyordu. Baskerville her dönemeçte sevinçle haykırıyor, hevesle etrafına bakıyor ve sayısız soru soruyordu. Onun gözünde her şey güzeldi; ama bana göre kırların üzerine, yılın sonuna yaklaşıldığını bu kadar açıkça gösteren bir hüzün çökmüştü. Sarı yapraklar patikaları halı gibi kaplıyor ve biz geçerken üzerimize uçuşuyordu. Çürüyen yaprak yığınlarının içinden geçerken tekerleklerimizin takırtısı kesiliyordu; bana öyle geldi ki doğanın, Baskerville’lerin geri dönen varisinin arabasının önüne serdiği hüzünlü armağanlardı bunlar.

“Hoppala!” diye haykırdı Dr. Mortimer. “Bu da ne?”

Önümüzde, bataklığın dışarı uzanan bir çıkıntısı olan, fundalarla kaplı dik bir arazi kıvrımı vardı. Tepesinde, kaidesinin üzerindeki bir atlı heykel gibi sert ve net, karanlık ve haşin görünüşlü atlı bir asker duruyordu; tüfeği ön kolunun üzerinde hazır bekliyordu. Bizim gittiğimiz yolu gözlüyordu.

“Bu nedir Perkins?” diye sordu Dr. Mortimer.

Arabacımız oturduğu yerde yarı yarıya döndü. “Princetown’dan bir mahkûm kaçmış efendim. Üç gündür dışarıda; gardiyanlar her yolu, her istasyonu gözlüyor, ama şimdiye kadar izine rastlamadılar. Buralardaki çiftçilerin hiç hoşuna gitmiyor efendim, orası kesin.”

“Ama anladığım kadarıyla bilgi verebilirlerse beş sterlin alıyorlar.”

“Evet efendim, ama beş sterlin alma şansı, gırtlağınızın kesilme şansının yanında pek zayıf kalıyor. Anlarsınız, sıradan bir mahkûm gibi değil. Bu, hiçbir şeyden çekinmeyecek bir adam.”

“Kim peki?”

“Notting Hill katili Selden.”

Vakayı çok iyi hatırlıyordum; çünkü suçun alışılmadık vahşeti ve katilin bütün hareketlerine damgasını vuran pervasız gaddarlık yüzünden Holmes’ün ilgilendiği bir vakaydı. Ölüm cezasının hafifletilmesi, davranışları o kadar korkunçtu ki tamamen akıllı olup olmadığı konusundaki bazı şüpheler yüzündendi. Arabamız bir yokuşun tepesine ulaşmıştı ve önümüzde, budaklı, sarp taş yığınları ve kayalık tepelerle benek benek olmuş bataklığın uçsuz bucaksız genişliği yükseliyordu. Oradan esen soğuk bir rüzgâr bizi titretti. Orada bir yerde, o ıssız düzlükte, bu şeytani adam, kendisini dışlamış olan bütün insan soyuna karşı yüreği kinle dolu, vahşi bir hayvan gibi bir inde saklanmış pusuda bekliyordu. Çorak ıssızlığın, dondurucu rüzgârın ve kararan göğün o kasvetli havasını tamamlamak için yalnızca bu eksikti. Baskerville bile sustu ve paltosuna daha sıkı sarındı.

Verimli toprakları geride ve aşağıda bırakmıştık. Şimdi dönüp ona bakıyorduk; alçalmış güneşin eğik ışınları dereleri altın iplere çeviriyor, sabanla yeni sürülmüş kızıl toprağın ve ormanlık alanların geniş karmaşasının üzerinde parlıyordu. Önümüzdeki yol, dev kaya parçalarıyla serpiştirilmiş kocaman, kızıl kahve ve zeytin yeşili yamaçların üzerinden giderek daha çıplak ve vahşi bir hâl alıyordu. Arada bir, duvarı da çatısı da taştan, sert hatlarını yumuşatacak tek bir sarmaşığı bile olmayan bir bataklık kulübesinin yanından geçiyorduk. Birden fincan gibi bir çukura baktık; yıllarca süren fırtınaların öfkesiyle bükülüp eğilmiş bodur meşeler ve çamlarla yer yer kaplıydı. Ağaçların üzerinden iki yüksek, dar kule yükseliyordu. Arabacı kamçısıyla işaret etti.

“Baskerville Konağı,” dedi.

Konağın sahibi ayağa kalkmış, kızarmış yanakları ve parlayan gözleriyle bakıyordu. Birkaç dakika sonra bekçi kulübesinin kapılarına vardık: dövme demirden fantastik süslemelerin oluşturduğu bir labirentti bu; iki yanında hava şartlarından aşınmış, likenlerle lekelenmiş, tepelerinde Baskerville’lerin yaban domuzu başları bulunan sütunlar vardı. Bekçi kulübesi kara granitten ve çıplak kalmış çatı kirişlerinden oluşan bir yıkıntıydı; ama karşısında yarısı yapılmış yeni bir bina vardı: Sir Charles’ın Güney Afrika altınının ilk meyvesi.

Kapıdan geçip ağaçlı yola girdik; tekerlekler yeniden yaprakların arasında sustu ve yaşlı ağaçlar dallarını başımızın üzerinde kasvetli bir tünel gibi uzatıyordu. Baskerville, evin en uçta bir hayalet gibi soluk soluk parıldadığı uzun, karanlık yola bakarken ürperdi.

“Burada mıydı?” diye sordu alçak sesle.

“Hayır, hayır, porsuk ağaçlı yol öbür tarafta.”

Genç varis kasvetli bir yüzle etrafına baktı.

“Böyle bir yerde amcamın başına bir bela geleceğini hissetmesine hiç şaşmamalı,” dedi. “Herkesi korkutmaya yeter. Altı ay içinde buraya bir sıra elektrik lambası koyacağım; tam şuraya, konağın kapısının önüne bin mum gücünde Swan ve Edison lambaları koyunca burayı tanıyamayacaksınız.”

Ağaçlı yol geniş bir çimenliğe açıldı ve ev önümüzde belirdi. Solan ışıkta, ortasında öne doğru çıkıntı yapan bir giriş kapısı bulunan ağır bir bina kütlesi gördüm. Bütün ön cephe sarmaşıklarla örtülmüştü; bir pencerenin ya da bir armanın o karanlık örtüyü deldiği yerlerde sarmaşıklar orada burada budanmıştı. Bu orta kütleden, mazgallı ve üzerinde pek çok mazgal deliği bulunan eski ikiz kuleler yükseliyordu. Kulelerin sağında ve solunda kara granitten daha yeni kanatlar vardı. Kalın, bölmeli pencerelerden donuk bir ışık sızıyordu; dik, keskin açılı çatıdan yükselen yüksek bacalardan tek bir kara duman sütunu fışkırıyordu.

“Hoş geldiniz Sir Henry! Baskerville Konağı’na hoş geldiniz!”

Uzun boylu bir adam arabanın kapısını açmak için girişin gölgesinden çıkmıştı. Holün sarı ışığına karşı bir kadının silueti belirdi. Kadın dışarı çıktı ve çantalarımızı indirmesi için adama yardım etti.

“Doğrudan eve gitmemin bir sakıncası yok, değil mi Sir Henry?” dedi Dr. Mortimer. “Karım beni bekliyor.”

“Kalıp akşam yemeği yemeyecek misiniz?”

“Hayır, gitmeliyim. Muhtemelen beni bekleyen işler vardır. Evi size gezdirmek için kalırdım, ama Barrymore benden daha iyi bir rehber olur. Hoşça kalın; bir yardımım dokunacaksa gece gündüz demeden beni çağırmaktan çekinmeyin.”

Sir Henry ile ben hole girerken tekerleklerin sesi yol boyunca uzaklaşıp kayboldu ve kapı arkamızdan ağır bir gürültüyle kapandı. İçinde bulunduğumuz salon güzel bir yerdi: büyük, yüksek tavanlı ve yaşlanıp kararmış kocaman meşe kirişlerle donatılmış. Yüksek demir ızgaraların arkasındaki büyük, eski usul şöminede kütükler çatırdayarak yanıyordu. Sir Henry ile ben ellerimizi ateşe uzattık, çünkü uzun yolculuktan uyuşmuştuk. Sonra çevremizdeki eski vitrayların yüksek, ince penceresine, meşe kaplamalara, geyik başlarına, duvarlardaki armalara baktık; ortadaki lambanın kısık ışığında hepsi soluk ve kasvetliydi.

“Tam hayal ettiğim gibi,” dedi Sir Henry. “Eski bir aile evinin tıpatıp resmi değil mi? Bunun ailemin beş yüz yıldır yaşadığı salonun ta kendisi olduğunu düşünmek! Bunu düşünmek beni derinden etkiliyor.”

Etrafına bakarken esmer yüzünün çocuksu bir coşkuyla aydınlandığını gördüm. Durduğu yerde ışık üzerine vuruyordu; ama uzun gölgeler duvarlardan aşağı sarkıyor ve başının üzerinde kara bir gölgelik gibi asılı duruyordu. Barrymore eşyalarımızı odalarımıza götürmekten dönmüştü. Şimdi iyi yetişmiş bir hizmetkârın ölçülü tavrıyla karşımızda duruyordu. Dikkat çekici görünüşlü bir adamdı: uzun boylu, yakışıklı, köşeli kara sakallı, solgun ve seçkin yüz hatlı.

“Yemeğin hemen servis edilmesini ister misiniz efendim?”

“Hazır mı?”

“Birkaç dakikaya kadar efendim. Odalarınızda sıcak su bulacaksınız. Karım ve ben Sir Henry, siz yeni düzenlemelerinizi yapana kadar sizinle kalmaktan mutluluk duyarız; ama anlarsınız ki yeni koşullar altında bu ev epey kalabalık bir hizmetkâr kadrosu gerektirecek.”

“Hangi yeni koşullar?”

“Yalnızca şunu demek istedim efendim: Sir Charles çok münzevi bir hayat sürerdi ve biz onun ihtiyaçlarını karşılayabiliyorduk. Siz doğal olarak daha fazla misafir ağırlamak isteyeceksiniz; bu yüzden ev düzeninizde değişikliklere ihtiyacınız olacak.”

“Karınızla birlikte ayrılmak istediğinizi mi söylüyorsunuz?”

“Yalnızca sizin için tamamen uygun olduğunda efendim.”

“Ama aileniz birkaç kuşaktır bizimle, değil mi? Buradaki hayatıma eski bir aile bağını koparmakla başlamak beni üzer.”

Kâhyanın solgun yüzünde bazı duygu belirtileri seçer gibi oldum.

“Ben de öyle hissediyorum efendim; karım da öyle. Ama doğrusunu söylemek gerekirse efendim, ikimiz de Sir Charles’a çok bağlıydık; ölümü bizi sarstı ve bu çevreyi bizim için çok acı verici hâle getirdi. Korkarım Baskerville Konağı’nda bir daha asla içimiz rahat etmeyecek.”

“Ama ne yapmayı düşünüyorsunuz?”

“Hiç şüphem yok efendim, bir iş kurup ayakta durmayı başaracağız. Sir Charles’ın cömertliği bize bunu yapacak imkânı verdi. Şimdi efendim, belki de size odalarınızı göstersem iyi olur.”

Eski salonun üst kısmını, çift merdivenle çıkılan, korkuluklu, kare bir galeri çeviriyordu. Bu merkezî noktadan binanın bütün uzunluğu boyunca iki uzun koridor uzanıyordu; bütün yatak odaları bu koridorlara açılıyordu. Benim odam Baskerville’inkiyle aynı kanattaydı ve neredeyse yan yanaydık. Bu odalar evin orta kısmından çok daha yeni görünüyordu; parlak duvar kâğıtları ve çok sayıdaki mum, gelişimizin zihnimde bıraktığı kasvetli izlenimi bir ölçüde gideriyordu.

Ama salona açılan yemek odası gölgeli, kasvetli bir yerdi. Ailenin oturduğu yükseltiyi hizmetkârlara ayrılmış alçak kısımdan bir basamakla ayıran uzun bir odaydı. Bir ucunda, odaya bakan bir müzisyen balkonu vardı. Başımızın üzerinden kara kirişler uzanıyor, onların ötesinde dumandan kararmış bir tavan görünüyordu. Onu aydınlatan sıra sıra alevli meşalelerle ve eski zaman şölenlerinin renkleri ve kaba neşesiyle belki yumuşayabilirdi; ama şimdi, kara giysili iki beyefendi abajurlu bir lambanın yaydığı küçük ışık halkasında otururken insanın sesi kısılıyor, ruhu çöküyordu. Elizabeth dönemi şövalyesinden Regency dönemi züppesine kadar her türlü kıyafetle atalardan oluşan loş bir sıra, bize yukarıdan bakıyor ve sessiz eşlikleriyle bizi ürkütüyordu. Az konuştuk; yemek bitip modern bilardo odasına çekilerek bir sigara içebildiğimizde ben, en azından, sevindim.

“Vallahi pek neşeli bir yer değil,” dedi Sir Henry. “Herhâlde insan zamanla alışır, ama şu an kendimi biraz yabancı hissediyorum. Böyle bir evde tek başına yaşadıysa amcamın biraz ürkek olmasına şaşmıyorum. Neyse, size de uyarsa bu gece erken yatalım; belki sabah işler daha neşeli görünür.”

Yatmadan önce perdelerimi aralayıp pencereden dışarı baktım. Pencere konağın kapısının önündeki çimenlik alana bakıyordu. Ötede iki koru, yükselen rüzgârda inleyip sallanıyordu. Hızla akan bulutların yarıklarından bir yarım ay göründü. Onun soğuk ışığında ağaçların ötesinde kırık bir kaya şeridini ve hüzünlü bataklığın uzun, alçak kıvrımını gördüm. Son izlenimimin de ötekilerle uyumlu olduğunu hissederek perdeyi kapattım.

Ama yine de bu tam olarak son izlenim değildi. Kendimi yorgun ama uyanık buldum; bir türlü gelmeyen uykuyu arayarak huzursuzca bir o yana bir bu yana döndüm. Uzakta çalan bir saat çeyrekleri vuruyordu; bunun dışında eski evin üzerine ölüm gibi bir sessizlik çökmüştü. Derken birden, gecenin tam ortasında, kulağıma net, tınlayan ve yanlış anlaşılmayacak bir ses geldi. Bir kadının hıçkırığıydı bu; dayanılmaz bir kederle parçalanan birinin boğuk, tıkanır gibi soluğu. Yatakta doğrulup dikkatle dinledim. Ses uzaktan gelmiş olamazdı ve kesinlikle evin içindeydi. Yarım saat boyunca bütün sinirlerim gerilmiş hâlde bekledim; ama çalan saatten ve duvardaki sarmaşığın hışırtısından başka hiçbir ses gelmedi.$kitap$, 1582) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 6, $kitap$7. Merripit Evi’nin Stapleton’ları$kitap$, $kitap$Ertesi sabahın taze güzelliği, Baskerville Konağı’ndaki ilk deneyimimizin ikimizde bıraktığı o kasvetli, gri izlenimi zihnimizden bir ölçüde sildi. Sir Henry ile kahvaltı ederken güneş ışığı yüksek, bölmeli pencerelerden içeri doluyor, pencereleri kaplayan armalardan soluk renk lekeleri saçıyordu. Koyu ahşap kaplamalar altın ışınlar altında bronz gibi parlıyordu; bunun gerçekten önceki akşam ruhumuza öyle bir kasvet salan oda olduğuna inanmak zordu.

“Galiba suçu evde değil kendimizde aramalıyız!” dedi baronet. “Yolculuktan yorulmuş, arabada üşümüştük; o yüzden yere karamsar baktık. Şimdi dinç ve iyiyiz; her şey yine neşeli.”

“Yine de iş tamamen bir hayal meselesi değildi,” diye cevap verdim. “Örneğin gece birinin, sanırım bir kadının, hıçkıra hıçkıra ağladığını duydunuz mu?”

“Tuhaf, çünkü yarı uykulu hâldeyken öyle bir şey duyar gibi oldum. Epey bekledim, ama bir daha duyulmadı; ben de hepsinin rüya olduğuna karar verdim.”

“Ben açıkça duydum ve bunun gerçekten bir kadının hıçkırığı olduğundan eminim.”

“Bunu hemen sormalıyız.” Zili çaldı ve Barrymore’a bu deneyimimizi açıklayıp açıklayamayacağını sordu. Kâhyanın solgun yüzü, efendisinin sorusunu dinlerken bana bir ton daha sararmış gibi geldi.

“Evde yalnızca iki kadın var Sir Henry,” diye cevap verdi. “Biri bulaşıkçı kız; öbür kanatta yatar. Öteki de karım; sesin ondan gelmiş olamayacağına kefil olabilirim.”

Ama bunu söylerken yalan söylüyordu; çünkü kahvaltıdan sonra tesadüfen uzun koridorda, güneş tam yüzüne vururken Bayan Barrymore’la karşılaştım. İri yarı, duygularını belli etmeyen, kaba hatlı, ağzında sert bir ifade donup kalmış bir kadındı. Ama onu ele veren gözleri kızarmıştı ve şişmiş göz kapaklarının arasından bana bakıyordu. Demek gece ağlayan oydu; ağladıysa da kocası bunu biliyor olmalıydı. Yine de böyle olmadığını söyleyerek ortaya çıkma riskini açıkça göze almıştı. Bunu neden yapmıştı? Kadın neden bu kadar acı acı ağlıyordu? Şimdiden bu solgun yüzlü, yakışıklı, kara sakallı adamın çevresinde bir esrar ve kasvet havası toplanıyordu. Sir Charles’ın cesedini ilk bulan oydu ve yaşlı adamın ölümüne yol açan bütün koşullar hakkında elimizde yalnızca onun sözü vardı. Regent Street’te arabada gördüğümüz adam acaba gerçekten Barrymore muydu? Sakal pekâlâ aynı olabilirdi. Arabacı biraz daha kısa boylu bir adam tarif etmişti, ama böyle bir izlenim kolayca yanlış olabilirdi. Bu noktayı kesin olarak nasıl çözebilirdim? Açıkça yapılacak ilk iş Grimpen posta müdürünü görmek ve deneme telgrafının gerçekten Barrymore’un bizzat eline verilip verilmediğini öğrenmekti. Cevap ne olursa olsun, en azından Sherlock Holmes’e bildirecek bir şeyim olurdu.

Sir Henry’nin kahvaltıdan sonra inceleyecek bir sürü evrakı vardı; dolayısıyla gezintim için zaman uygundu. Bataklığın kenarı boyunca altı kilometrelik hoş bir yürüyüştü bu; sonunda beni, iki büyük binanın ötekilerden yüksekte durduğu küçük, gri bir köye götürdü; bunların hanla Dr. Mortimer’in evi olduğu anlaşıldı. Aynı zamanda köyün bakkalı da olan posta müdürü telgrafı açıkça hatırlıyordu.

“Elbette efendim,” dedi, “telgrafı tam söylendiği gibi Bay Barrymore’a teslim ettirdim.”

“Kim teslim etti?”

“Buradaki oğlum. James, geçen hafta o telgrafı konakta Bay Barrymore’a sen teslim ettin, değil mi?”

“Evet baba, ben teslim ettim.”

“Bizzat kendi eline mi?” diye sordum.

“Şey, o sırada tavan arasındaydı, o yüzden kendi eline veremedim; ama Bayan Barrymore’un eline verdim, o da hemen ileteceğine söz verdi.”

“Bay Barrymore’u gördün mü?”

“Hayır efendim; söyledim ya, tavan arasındaydı.”

“Onu görmediysen tavan arasında olduğunu nereden biliyorsun?”

“Eh, kendi karısı kocasının nerede olduğunu bilir herhâlde,” dedi posta müdürü huysuzca. “Telgrafı almadı mı? Bir yanlışlık varsa şikâyet etmek Bay Barrymore’un kendisine düşer.”

Soruşturmayı daha ileri götürmek umutsuz görünüyordu; ama Holmes’ün hilesine rağmen Barrymore’un bütün bu süre boyunca Londra’da olmadığına dair hiçbir kanıtımız olmadığı açıktı. Diyelim ki öyleydi; diyelim ki Sir Charles’ı sağ gören son kişi ile yeni varis İngiltere’ye döndüğünde onu ilk izleyen kişi aynı adamdı. Ne olacaktı o zaman? Başkalarının adamı mıydı, yoksa kendine ait uğursuz bir planı mı vardı? Baskerville ailesini rahatsız etmekte ne çıkarı olabilirdi? Times’ın başyazısından kesilip çıkarılmış o tuhaf uyarıyı düşündüm. O onun işi miydi, yoksa onun planlarını boşa çıkarmaya kararlı birinin işi miydi? Akla gelebilecek tek gerekçe Sir Henry’nin öne sürdüğüydü: aile korkutulup kaçırılabilirse Barrymore’lar için rahat ve kalıcı bir yuva güvence altına alınmış olurdu. Ama böyle bir açıklama, genç baronetin çevresine görünmez bir ağ örüyormuş gibi görünen o derin ve ince planlamayı açıklamaya kesinlikle yetmezdi. Holmes’ün kendisi, sansasyonel soruşturmalarının bütün o uzun dizisinde kendisine bundan daha karmaşık bir vaka gelmediğini söylemişti. Gri, ıssız yol boyunca geri yürürken arkadaşımın bir an önce meşguliyetlerinden kurtulup buraya gelmesi ve bu ağır sorumluluk yükünü omuzlarımdan alması için dua ettim.

Birden düşüncelerim arkamdan gelen koşan ayak sesleri ve adımı söyleyerek seslenen bir sesle bölündü. Dr. Mortimer’i görmeyi bekleyerek döndüm, ama şaşırtıcı bir biçimde beni kovalayan bir yabancıydı. Ufak tefek, ince yapılı, sinekkaydı tıraşlı, derli toplu yüzlü, keten saçlı ve ince çeneli, otuzla kırk arasında bir adamdı; gri bir takım giymiş, hasır şapka takmıştı. Omzunda bitki örnekleri için teneke bir kutu asılıydı ve elinin birinde yeşil bir kelebek ağı taşıyordu.

“Cüretimi bağışlayacağınızdan eminim Dr. Watson,” dedi, nefes nefese yanıma gelince. “Burada bataklıkta biz teklifsiz insanlarızdır, resmî tanıştırmaları beklemeyiz. Adımı belki ortak dostumuz Mortimer’den duymuşsunuzdur. Ben Merripit Evi’nden Stapleton.”

“Ağınız ve kutunuz da bana bunu söylerdi,” dedim, “çünkü Bay Stapleton’ın bir doğa bilimci olduğunu biliyordum. Ama beni nereden tanıdınız?”

“Mortimer’i ziyaret ediyordum; siz geçerken muayenehanesinin penceresinden sizi bana gösterdi. Yolumuz aynı yöne düştüğü için size yetişip kendimi tanıtayım dedim. Umarım Sir Henry yolculuktan yorgun düşmemiştir?”

“Çok iyi, teşekkür ederim.”

“Sir Charles’ın acıklı ölümünden sonra yeni baronetin burada yaşamayı reddedebileceğinden hepimiz biraz korkuyorduk. Zengin bir adamdan böyle bir yere gelip kendini gömmesini istemek çok şey istemek; ama bunun yöre için ne kadar büyük anlam taşıdığını söylememe gerek yok. Sanırım Sir Henry’nin bu konuda batıl korkuları yoktur?”

“Olması pek muhtemel değil.”

“Elbette aileye musallat olan o şeytan köpek efsanesini biliyorsunuzdur?”

“Duydum.”

“Buralardaki köylülerin ne kadar saf olduğu olağanüstü! Pek çoğu bataklıkta böyle bir yaratık gördüğüne yemin etmeye hazır.” Gülümseyerek konuşuyordu, ama gözlerinde meseleyi daha ciddiye aldığını okur gibi oldum. “Hikâye Sir Charles’ın hayal gücünü fena hâlde ele geçirmişti ve onun trajik sonuna bunun yol açtığından hiç şüphem yok.”

“Ama nasıl?”

“Sinirleri öyle gerilmişti ki herhangi bir köpeğin ortaya çıkması bile hasta kalbi üzerinde ölümcül bir etki yapabilirdi. Sanırım o son gece porsuk ağaçlı yolda gerçekten böyle bir şey gördü. Bir felaket olabileceğinden korkuyordum, çünkü yaşlı adamı çok severdim ve kalbinin zayıf olduğunu biliyordum.”

“Bunu nereden biliyordunuz?”

“Dostum Mortimer söylemişti.”

“O hâlde bir köpeğin Sir Charles’ı kovaladığını ve onun da bu yüzden korkudan öldüğünü mü düşünüyorsunuz?”

“Daha iyi bir açıklamanız var mı?”

“Henüz bir sonuca varmadım.”

“Peki Bay Sherlock Holmes vardı mı?”

Bu sözler bir an nefesimi kesti, ama yol arkadaşımın sakin yüzüne ve kararlı gözlerine bir bakış, beni şaşırtmak gibi bir niyeti olmadığını gösterdi.

“Sizi tanımıyormuş gibi davranmamızın bir yararı yok Dr. Watson,” dedi. “Dedektifinizin hikâyeleri buraya kadar ulaştı; onu anlatıp da kendiniz tanınmamanız mümkün değil. Mortimer bana adınızı söyleyince kim olduğunuzu inkâr edemedi. Siz buradaysanız, Bay Sherlock Holmes’ün de bu meseleyle ilgilendiği sonucu çıkıyor; ben de doğal olarak onun nasıl bir görüşe varacağını merak ediyorum.”

“Korkarım bu soruya cevap veremem.”

“Bizi bizzat ziyaret etme onurunu bahşedecek mi, sorabilir miyim?”

“Şu an şehirden ayrılamıyor. Dikkatini çeken başka vakaları var.”

“Ne yazık! Bizim için bu kadar karanlık olan şeye biraz ışık tutabilirdi. Ama sizin kendi araştırmalarınıza gelince, size herhangi bir şekilde hizmet edebileceğim bir yol varsa umarım bana emretmekten çekinmezsiniz. Şüphelerinizin ne olduğuna ya da vakayı nasıl araştırmayı düşündüğünüze dair bir ipucum olsaydı, belki şimdiden size biraz yardım ya da öğüt verebilirdim.”

“Sizi temin ederim ki burada yalnızca dostum Sir Henry’yi ziyaret ediyorum ve hiçbir türden yardıma ihtiyacım yok.”

“Mükemmel!” dedi Stapleton. “İhtiyatlı ve ağzı sıkı olmakta tamamen haklısınız. Haksız bir burnunu sokma olduğunu hissettiğim davranışım için haklı olarak azarlandım; size söz veriyorum, bu konudan bir daha söz etmeyeceğim.”

Yoldan dar, çimenli bir patikanın ayrılıp bataklığın içine doğru kıvrılarak uzandığı bir noktaya gelmiştik. Sağda, eski zamanlarda bir granit ocağı olarak kazılmış, kaya parçalarıyla serpiştirilmiş dik bir tepe vardı. Bize dönük yüzü, oyuklarında eğrelti otları ve böğürtlenler biten karanlık bir uçurum oluşturuyordu. Uzaktaki bir yükseltinin ardından gri bir duman tüyü süzülüyordu.

“Bu bataklık patikasında kısa bir yürüyüş bizi Merripit Evi’ne götürür,” dedi. “Belki bir saatinizi ayırırsınız da sizi kız kardeşimle tanıştırma zevkine erişirim.”

İlk düşüncem Sir Henry’nin yanında olmam gerektiğiydi. Ama sonra çalışma masasını kaplayan evrak ve fatura yığınını hatırladım. Bunlar konusunda ona yardım edemeyeceğim kesindi. Holmes de bataklıktaki komşuları incelemem gerektiğini açıkça söylemişti. Stapleton’ın davetini kabul ettim ve birlikte patikaya saptık.

“Harika bir yerdir bataklık,” dedi, tepeleri sivri granitlerle fantastik dalgalar gibi köpüren uzun yeşil dalgalar hâlindeki inişli çıkışlı kırlara bakarak. “Bataklıktan hiç bıkılmaz. İçinde ne harika sırlar barındırdığını düşünemezsiniz. O kadar uçsuz bucaksız, o kadar çorak ve o kadar esrarengiz ki.”

“Demek iyi biliyorsunuz burayı?”

“Ancak iki yıldır buradayım. Yerliler bana yeni gelen derler. Sir Charles yerleştikten kısa süre sonra geldik. Ama zevklerim beni çevredeki her yeri keşfetmeye yöneltti; burayı benden daha iyi bilen pek az kişi olduğunu sanıyorum.”

“Bilmesi zor mu?”

“Çok zor. Örneğin şu kuzeydeki büyük düzlüğü görüyorsunuz; içinden tuhaf tepeler fırlıyor. Bunda dikkatinizi çeken bir şey var mı?”

“Dörtnala at koşturmak için harika bir yer olurdu.”

“Doğal olarak öyle düşünürsünüz; bu düşünce bugüne kadar birkaç kişinin canına mal oldu. Üzerine sık sık serpiştirilmiş o parlak yeşil lekeleri görüyor musunuz?”

“Evet, ötesinden daha verimli görünüyorlar.”

Stapleton güldü. “Orası büyük Grimpen Batağı,” dedi. “Orada atılan yanlış bir adım, insan olsun hayvan olsun, ölüm demektir. Daha dün bataklık midillilerinden birinin oraya daldığını gördüm. Bir daha çıkmadı. Epey uzun süre başını batak deliğinden uzattığını gördüm ama sonunda batak onu içine çekti. Kurak mevsimlerde bile oradan geçmek tehlikelidir; bu sonbahar yağmurlarından sonra ise korkunç bir yerdir. Yine de ben onun ta kalbine kadar yolumu bulup sağ salim dönebilirim. Vay canına, işte o zavallı midillilerden biri daha!”

Yeşil sazların arasında kahverengi bir şey yuvarlanıp çırpınıyordu. Sonra uzun, ıstırapla kıvranan bir boyun yukarı fırladı ve korkunç bir çığlık bataklığın üzerinde yankılandı. Dehşetten kanım dondu, ama yol arkadaşımın sinirleri benimkinden sağlam görünüyordu.

“Gitti!” dedi. “Batak onu aldı. İki günde iki tane; belki daha fazlası da, çünkü kuru havada oraya gitmeye alışıyorlar ve batak onları pençesine alana kadar farkı anlamıyorlar. Kötü bir yerdir şu büyük Grimpen Batağı.”

“Ve siz içine girebildiğinizi mi söylüyorsunuz?”

“Evet, çok çevik bir adamın kullanabileceği bir iki patika var. Onları ben buldum.”

“Ama böylesine korkunç bir yere neden girmek isteyesiniz?”

“Şu ötedeki tepeleri görüyor musunuz? Onlar aslında, yıllar içinde çevrelerini sarmış geçit vermez batakla dört bir yandan kuşatılmış adalardır. Nadir bitkiler ve kelebekler oradadır; tabii onlara ulaşacak aklınız varsa.”

“Bir gün ben de şansımı denerim.”

Bana şaşkın bir yüzle baktı. “Tanrı aşkına bu fikri aklınızdan çıkarın,” dedi. “Kanınız benim boynuma olur. Sizi temin ederim ki sağ dönme ihtimaliniz zerre kadar olmazdı. Ben bunu ancak bazı karmaşık işaretleri aklımda tutarak yapabiliyorum.”

“Hoppala!” diye haykırdım. “Bu da ne?”

Tarif edilemeyecek kadar hüzünlü, uzun, alçak bir inilti bataklığın üzerinden yayıldı. Bütün havayı doldurdu, ama nereden geldiğini söylemek imkânsızdı. Boğuk bir mırıltıdan derin bir gürlemeye dönüştü ve sonra yeniden hüzünlü, titrek bir mırıltıya indi. Stapleton yüzünde tuhaf bir ifadeyle bana baktı.

“Tuhaf yerdir bataklık!” dedi.

“Ama nedir bu?”

“Köylüler bunun avını çağıran Baskerville’lerin Köpeği olduğunu söylüyor. Daha önce bir iki kez duydum, ama hiç bu kadar yüksek değil.”

Kalbimde soğuk bir korkuyla, saz öbeklerinin yeşil lekeleriyle benek benek olmuş kocaman, dalgalı düzlüğe baktım. Arkamızdaki bir kayalık tepeden yüksek sesle gaklayan bir çift kuzgun dışında o uçsuz bucaksız genişlikte hiçbir şey kıpırdamıyordu.

“Siz eğitimli bir adamsınız. Böyle saçmalıklara inanmıyorsunuz, değil mi?” dedim. “Sizce böyle tuhaf bir sesin nedeni ne?”

“Bataklıklar bazen tuhaf sesler çıkarır. Çamurun çökmesidir, suyun yükselmesidir ya da öyle bir şey.”

“Hayır, hayır, bu canlı bir sesti.”

“Belki de öyleydi. Hiç bir balaban kuşunun öttüğünü duydunuz mu?”

“Hayır, hiç duymadım.”

“Çok nadir bir kuştur; İngiltere’de neredeyse tükendi artık, ama bataklıkta her şey mümkün. Evet, duyduğumuz şeyin son balabanın çığlığı olduğunu öğrensem şaşırmam.”

“Hayatımda duyduğum en ürkütücü, en tuhaf şey.”

“Evet, aslında burası epey tekinsiz bir yer. Şu ötedeki yamaca bakın. Onlardan ne çıkarıyorsunuz?”

Dik yamacın her yeri, en az yirmi tane kadar, gri, daire biçimli taş halkalarla kaplıydı.

“Nedir bunlar? Koyun ağılları mı?”

“Hayır, bunlar değerli atalarımızın evleri. Tarih öncesi insan bataklıkta kalabalık hâlde yaşardı ve o günden beri orada özellikle kimse yaşamadığı için onun bütün küçük düzenlemelerini tam bıraktığı gibi buluruz. Bunlar onun çatısı uçmuş kulübeleri. Merak edip içeri girerseniz ocağını ve yatağını bile görebilirsiniz.”

“Ama burası tam bir kasaba. Ne zaman yaşanıyordu burada?”

“Cilalı Taş Devri insanı; tarihi yok.”

“Ne yapardı?”

“Sığırlarını bu yamaçlarda otlatırdı; bronz kılıç taş baltanın yerini almaya başlayınca da kalay kazmayı öğrendi. Karşı tepedeki büyük hendeğe bakın. Onun izi işte. Evet, bataklıkta çok tuhaf şeyler bulacaksınız Dr. Watson. Ah, bir saniye müsaadenizi rica edeyim! Bu kesinlikle bir Cyclopides.”

Küçük bir sinek ya da güve yolumuzun üzerinden çırpınarak geçmişti ve bir anda Stapleton olağanüstü bir enerji ve hızla peşinden koşmaya başladı. Dehşet içinde, yaratığın doğruca büyük bataklığa uçtuğunu gördüm; tanıdığım ise bir an bile duraksamadan, yeşil ağını havada sallayarak, bir saz öbeğinden ötekine sıçrayarak onun peşinden gitti. Gri giysileri ve kesik kesik, zikzaklı, düzensiz ilerleyişiyle kendisi de kocaman bir güveye benziyordu. Olağanüstü çevikliğine duyduğum hayranlıkla, o hain bataklıkta ayağının kaymasından duyduğum korku arasında kalarak onun kovalamacasını seyrediyordum ki ayak sesleri duydum ve döndüğümde patikada yanımda bir kadın buldum. Duman tüyünün Merripit Evi’nin yerini gösterdiği yönden gelmişti, ama bataklığın çukuru onu iyice yaklaşana kadar gizlemişti.

Bunun bana sözü edilen Bayan Stapleton olduğundan şüphe edemezdim; çünkü bataklıkta herhangi türden hanımların sayısı pek az olmalıydı ve birinin onu bir güzel olarak tarif ettiğini duyduğumu hatırlıyordum. Bana yaklaşan kadın kesinlikle öyleydi, hem de çok alışılmadık bir türden. Kardeşler arasında bundan büyük bir zıtlık olamazdı: Stapleton açık saçlı, gri gözlü, renksiz denebilecek biriyken, kız İngiltere’de gördüğüm bütün esmerlerden daha esmerdi; ince, zarif ve uzun boylu. Gururlu, ince hatlı bir yüzü vardı; o kadar düzgündü ki duygusuz görünebilirdi, eğer o hassas ağız ve o güzel, koyu renkli, hevesli gözler olmasaydı. Kusursuz endamı ve zarif giysisiyle ıssız bir bataklık patikasında gerçekten tuhaf bir hayal gibiydi. Ben döndüğümde gözleri kardeşindeydi; sonra adımlarını hızlandırarak bana doğru geldi. Şapkamı kaldırmış, açıklayıcı bir şey söylemek üzereydim ki onun sözleri bütün düşüncelerimi yeni bir yöne çevirdi.

“Geri dönün!” dedi. “Doğruca Londra’ya dönün, hemen.”

Ona yalnızca aptalca bir şaşkınlıkla bakabildim. Gözleri bana alev alev bakıyordu ve sabırsızca ayağını yere vuruyordu.

“Neden geri döneyim?” diye sordum.

“Açıklayamam.” Alçak, istekli bir sesle, konuşmasında tuhaf bir peltekliğe sahip olarak konuşuyordu. “Ama Tanrı aşkına sizden istediğimi yapın. Geri dönün ve bataklığa bir daha asla ayak basmayın.”

“Ama daha yeni geldim.”

“Ah, ah!” diye haykırdı. “Bir uyarının sizin iyiliğiniz için olduğunu anlayamıyor musunuz? Londra’ya dönün! Bu gece yola çıkın! Ne pahasına olursa olsun bu yerden uzaklaşın! Şşt, kardeşim geliyor! Söylediklerimden tek kelime yok. Şu ötedeki at kuyrukları arasındaki orkideyi benim için koparır mısınız? Bataklıkta orkide çok boldur; ama elbette buranın güzelliklerini görmek için biraz geç kaldınız.”

Stapleton kovalamacadan vazgeçmişti; derin derin soluyarak ve harcadığı çabadan kızarmış hâlde yanımıza döndü.

“Merhaba Beryl!” dedi; bana selamının tonu pek de içten değilmiş gibi geldi.

“Eee Jack, epey terlemişsin.”

“Evet, bir Cyclopides kovalıyordum. Çok nadirdir; sonbaharın sonlarında pek az bulunur. Onu kaçırmış olmam ne yazık!” Kayıtsızca konuşuyordu, ama küçük, açık renkli gözleri durmadan kızdan bana, benden kıza kayıyordu.

“Tanıştınız, görüyorum.”

“Evet. Sir Henry’ye bataklığın gerçek güzelliklerini görmek için biraz geç kaldığını söylüyordum.”

“Neden, sence bu kim?”

“Sir Henry Baskerville olmalı diye düşünüyorum.”

“Hayır, hayır,” dedim. “Yalnızca mütevazı bir halk adamıyım, ama onun dostuyum. Adım Dr. Watson.”

Kızın anlamlı yüzünden bir sıkıntı kızarıklığı geçti. “Birbirimizi yanlış anlayarak konuşmuşuz,” dedi.

“Ama konuşmak için pek vaktiniz olmadı ki,” dedi kardeşi aynı sorgulayıcı gözlerle.

“Dr. Watson’la sadece bir ziyaretçi değil de buralı biriymiş gibi konuştum,” dedi kız. “Orkideler için erken mi geç mi olduğu onun için pek önemli olmasa gerek. Ama gelip Merripit Evi’ni göreceksiniz, değil mi?”

Kısa bir yürüyüş bizi oraya götürdü: bir zamanlar, eski bolluk günlerinde bir hayvancının çiftliği olan, ama şimdi onarılıp modern bir konuta çevrilmiş, ıssız bir bataklık eviydi bu. Çevresinde bir meyve bahçesi vardı, ama ağaçlar bataklıkta hep olduğu gibi bodur ve soğuktan yanmıştı; bütün yerin bıraktığı izlenim sefil ve hüzünlüydü. Bizi evle uyumlu görünen tuhaf, buruşuk, ceketi pas rengine dönmüş yaşlı bir uşak içeri aldı. Ama içeride, hanımın zevkini tanır gibi olduğum bir zarafetle döşenmiş büyük odalar vardı. Pencerelerinden en uzak ufka kadar kesintisiz uzanan, granit benekli o bitmez tükenmez bataklığa bakarken, bu çok eğitimli adamı ve bu güzel kadını böyle bir yerde yaşamaya neyin getirmiş olabileceğine şaşmadan edemedim.

“Seçmek için tuhaf bir yer, değil mi?” dedi adam, sanki düşünceme cevap verir gibi. “Yine de kendimizi epey mutlu etmeyi başarıyoruz, değil mi Beryl?”

“Çok mutluyuz,” dedi kız, ama sözlerinde hiçbir inanç tınısı yoktu.

“Bir okulum vardı,” dedi Stapleton. “Kuzeyde bir yerde. Benim gibi mizaçta bir adam için iş mekanik ve sıkıcıydı; ama gençlerle yaşama, o genç zihinleri biçimlendirmeye yardım etme ve onlara insanın kendi karakterini ve ideallerini aşılama ayrıcalığı benim için çok değerliydi. Ama kader bize karşıydı. Okulda ciddi bir salgın çıktı ve oğlanlardan üçü öldü. Okul bu darbeden bir daha kendini toparlayamadı ve sermayemin büyük bölümü geri dönmemek üzere yutuldu. Yine de, oğlanların o hoş arkadaşlığını yitirmemiş olsaydım kendi talihsizliğime sevinebilirdim; çünkü botaniğe ve zoolojiye olan güçlü merakımla burada sınırsız bir çalışma alanı buluyorum ve kız kardeşim de doğaya en az benim kadar bağlı. Bütün bunları Dr. Watson, bataklığa penceremizden bakarkenki yüz ifadeniz başınıza getirdi.”

“Burasının biraz sıkıcı olabileceği gerçekten aklımdan geçti; belki sizin için değil, ama kız kardeşiniz için.”

“Hayır, hayır, ben hiç sıkılmam,” dedi kız çabucak.

“Kitaplarımız var, çalışmalarımız var, ilginç komşularımız var. Dr. Mortimer kendi alanında çok bilgili bir adamdır. Zavallı Sir Charles da harika bir arkadaştı. Onu iyi tanırdık ve yokluğunu anlatamayacağım kadar hissediyoruz. Sizce bu öğleden sonra uğrayıp Sir Henry’yle tanışırsam rahatsızlık vermiş olur muyum?”

“Eminim çok sevinecektir.”

“O hâlde belki ona böyle bir niyetim olduğunu söylersiniz. Yeni çevresine alışana kadar onun için işleri kolaylaştırmak adına, mütevazı ölçülerimizle bir şeyler yapabiliriz. Yukarı gelip pul kanatlılar koleksiyonumu inceler misiniz Dr. Watson? Sanırım İngiltere’nin güneybatısındaki en eksiksiz koleksiyondur. Siz onlara bakana kadar öğle yemeği de neredeyse hazır olur.”

Ama ben sorumluluğumun başına dönmeye can atıyordum. Bataklığın hüznü, zavallı midillinin ölümü, Baskerville’lerin o korkunç efsanesiyle ilişkilendirilen o tuhaf ses; bütün bunlar düşüncelerimi hüzünle boyuyordu. Sonra bu az çok belirsiz izlenimlerin üzerine Bayan Stapleton’ın kesin ve açık uyarısı gelmişti; öyle yoğun bir ciddiyetle söylenmişti ki arkasında ağır ve derin bir neden yattığından şüphe edemezdim. Öğle yemeğine kalmam için yapılan bütün ısrarlara direndim ve geldiğimiz otlarla kaplı patikadan hemen dönüş yoluna koyuldum.

Ama anlaşılan, yolu bilenler için bir kestirme olmalıydı; çünkü daha ana yola ulaşmadan, Bayan Stapleton’ı patikanın kenarında bir kayanın üzerinde otururken görünce şaşkına döndüm. Yüzü koşmaktan güzelce kızarmıştı ve elini böğrüne bastırmıştı.

“Önünüzü kesmek için bütün yolu koştum Dr. Watson,” dedi. “Şapkamı takmaya bile vaktim olmadı. Durmamalıyım, yoksa kardeşim yokluğumu fark edebilir. Sizi Sir Henry sanmakla yaptığım aptalca hata için ne kadar üzgün olduğumu söylemek istedim. Lütfen söylediğim sözleri unutun; sizinle hiçbir ilgileri yok.”

“Ama onları unutamam Bayan Stapleton,” dedim. “Ben Sir Henry’nin dostuyum ve onun iyiliği beni çok yakından ilgilendiriyor. Sir Henry’nin Londra’ya dönmesini neden bu kadar istediğinizi söyleyin bana.”

“Bir kadın hevesi Dr. Watson. Beni daha iyi tanıdığınızda, söylediğim ya da yaptığım şeylerin nedenlerini her zaman veremeyeceğimi anlarsınız.”

“Hayır, hayır. Sesinizdeki titremeyi hatırlıyorum. Gözlerinizdeki bakışı hatırlıyorum. Lütfen, lütfen bana karşı açık olun Bayan Stapleton; çünkü buraya geldiğimden beri çevremde gölgeler olduğunu hissediyorum. Hayat o büyük Grimpen Batağı gibi oldu; her yerde insanın içine batabileceği küçük yeşil lekeler var ve yolu gösterecek hiçbir rehber yok. Ne demek istediğinizi söyleyin bana; uyarınızı Sir Henry’ye ileteceğime söz veriyorum.”

Bir an yüzünden bir kararsızlık ifadesi geçti, ama bana cevap verdiğinde gözleri yeniden sertleşmişti.

“Bunu fazla büyütüyorsunuz Dr. Watson,” dedi. “Kardeşim de ben de Sir Charles’ın ölümüyle çok sarsıldık. Onu çok yakından tanırdık, çünkü en sevdiği yürüyüş bataklığın üzerinden bizim eve kadardı. Aileye musallat olan lanetten derinden etkilenmişti; bu trajedi olunca da doğal olarak dile getirdiği korkuların bir dayanağı olması gerektiğini hissettim. Bu yüzden ailenin bir başka ferdi burada yaşamaya gelince tedirgin oldum ve karşılaşacağı tehlikeye karşı uyarılması gerektiğini düşündüm. Anlatmak istediğim yalnızca buydu.”

“Ama tehlike nedir?”

“Köpeğin hikâyesini biliyorsunuz, değil mi?”

“Böyle saçmalıklara inanmıyorum.”

“Ama ben inanıyorum. Sir Henry üzerinde bir etkiniz varsa, onu ailesi için her zaman ölümcül olmuş bir yerden uzaklaştırın. Dünya geniş. Neden tehlikeli bir yerde yaşamak istesin?”

“Çünkü orası tehlikeli bir yer. Sir Henry’nin yapısı böyle. Korkarım bundan daha kesin bir bilgi veremezseniz onu buradan ayrılmaya ikna etmek imkânsız olur.”

“Kesin bir şey söyleyemem, çünkü kesin bir şey bilmiyorum.”

“Size bir soru daha soracağım Bayan Stapleton. Benimle ilk konuştuğunuzda bundan fazlasını kastetmediyseniz, söylediklerinizi kardeşinizin duymasını neden istemediniz? Onun ya da başka birinin itiraz edebileceği hiçbir şey yok ki.”

“Kardeşim konakta birinin oturmasını çok istiyor, çünkü bunun bataklıktaki yoksul insanların iyiliği için olduğunu düşünüyor. Sir Henry’nin gitmesine yol açabilecek bir şey söylediğimi bilse çok kızardı. Ama ben artık görevimi yaptım ve daha fazla bir şey söylemeyeceğim. Geri dönmeliyim, yoksa yokluğumu fark eder ve sizi gördüğümden şüphelenir. Hoşça kalın!” Döndü ve birkaç dakika içinde dağınık kaya parçalarının arasında gözden kayboldu; ben de ruhum belirsiz korkularla dolu hâlde Baskerville Konağı’na doğru yoluma devam ettim.$kitap$, 2172) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 7, $kitap$8. Dr. Watson’ın İlk Raporu$kitap$, $kitap$Bundan sonra olayların akışını, önümde masanın üzerinde duran, Bay Sherlock Holmes’e yazdığım kendi mektuplarımı aktararak izleyeceğim. Bir sayfa eksik; ama onun dışında mektuplar tam yazıldıkları gibidir ve o anki duygularımı ve şüphelerimi, bu trajik olaylar konusunda ne kadar net olursa olsun hafızamın yapabileceğinden çok daha doğru biçimde gösterirler.

Baskerville Konağı, 13 Ekim.

SEVGİLİ HOLMES,

Önceki mektuplarım ve telgraflarım, dünyanın bu Allah’ın unuttuğu köşesinde olup biten her şeyden seni epey haberdar etti. İnsan burada ne kadar uzun kalırsa bataklığın ruhu, onun uçsuz bucaksızlığı ve o kasvetli çekiciliği de ruhuna o kadar işliyor. Bir kez bataklığın bağrına çıktın mı modern İngiltere’nin bütün izlerini arkanda bırakıyorsun; ama öte yandan, her yerde tarih öncesi insanların evlerinin ve işlerinin farkındasın. Yürürken dört bir yanında bu unutulmuş insanların evleri, mezarları ve tapınaklarını işaretlediği sanılan dev dikilitaşlar var. Yara bere içindeki yamaçlara karşı onların gri taş kulübelerine baktığında kendi çağını geride bırakıyorsun; deri giysili, kıllı bir adamın alçak kapıdan sürünerek çıktığını ve çakmaktaşı uçlu bir oku yayının kirişine taktığını görsen, onun orada bulunmasının seninkinden daha doğal olduğunu hissedersin. Tuhaf olan, her zaman son derece verimsiz olmuş olması gereken bir toprakta bu kadar kalabalık yaşamış olmaları. Ben bir eski eser uzmanı değilim, ama onların savaşçı olmayan, sürekli kovalanan bir soy olduğunu ve başka hiç kimsenin yerleşmeyeceği bir yeri kabul etmek zorunda kaldıklarını hayal edebiliyorum.

Ama bütün bunlar beni gönderdiğin görevle ilgisiz ve muhtemelen senin son derece pratik zihnine çok sıkıcı gelecektir. Güneşin mi dünyanın, dünyanın mı güneşin çevresinde döndüğüne karşı tam bir kayıtsızlık gösterdiğini hâlâ hatırlıyorum. O hâlde Sir Henry Baskerville’le ilgili gerçeklere döneyim.

Son birkaç günde hiç rapor almadıysan, bunun nedeni bugüne kadar anlatmaya değer önemli bir şey olmamasıdır. Sonra çok şaşırtıcı bir olay yaşandı; onu sırası gelince anlatacağım. Ama önce seni durumdaki diğer bazı etkenlerden haberdar etmeliyim.

Bunlardan biri, hakkında pek az şey söylediğim, bataklıktaki kaçak mahkûm. Artık onun tamamen uzaklaştığına inanmak için güçlü bir neden var; bu da bu yöredeki ıssız evlerde yaşayanlar için büyük bir rahatlama. Kaçışının üzerinden iki hafta geçti ve bu süre içinde ne görüldü ne de ondan bir haber alındı. Bütün bu süre boyunca bataklıkta dayanabilmiş olması kesinlikle akıl almaz. Elbette saklanmak konusunda hiçbir güçlük yok. Bu taş kulübelerin herhangi biri ona bir saklanma yeri sağlar. Ama bataklık koyunlarından birini yakalayıp kesmedikçe yiyecek hiçbir şey yok. Bu yüzden gittiğini düşünüyoruz ve uzak çiftliklerdeki çiftçiler de bu sayede daha rahat uyuyor.

Bu evde dört sağlam adamız, dolayısıyla kendimizi pekâlâ koruyabiliriz; ama itiraf edeyim, Stapleton’ları düşündüğümde huzursuz anlar geçirdim. Her türlü yardımdan millerce uzakta yaşıyorlar. Bir hizmetçi kız, yaşlı bir uşak, kız kardeş ve erkek kardeş var; erkek kardeş de pek güçlü bir adam değil. Bu Notting Hill canisi gibi gözü dönmüş bir adam bir kez içeri girebilse, onun elinde çaresiz kalırlar. Sir Henry de ben de onların durumundan endişelendik ve seyis Perkins’in gidip orada yatması önerildi, ama Stapleton bunu duymak bile istemedi.

İşin aslı şu ki dostumuz baronet güzel komşumuza epey ilgi göstermeye başladı. Buna şaşmamak gerek; çünkü bu ıssız yerde onun gibi hareketli bir adam için zaman ağır geçiyor, kız da çok büyüleyici ve güzel bir kadın. Onda, soğuk ve duygusuz ağabeyiyle tuhaf bir zıtlık oluşturan tropik ve egzotik bir şey var. Yine de adam da içinde gizli ateşler taşıyormuş gibi bir izlenim bırakıyor. Kız üzerinde kesinlikle çok belirgin bir etkisi var; çünkü kızın konuşurken, söylediklerine onay arar gibi sürekli ona baktığını gördüm. Umarım ona iyi davranıyordur. Adamın gözlerinde kuru bir parıltı, ince dudaklarında da kararlı, belki sert bir yapıya yakışan sıkı bir ifade var. Onu ilginç bir inceleme konusu bulurdun.

O ilk gün Baskerville’i ziyarete geldi ve hemen ertesi sabah, kötü Hugo efsanesinin doğduğu sanılan yeri göstermek için ikimizi de götürdü. Bataklığın üzerinden birkaç mil süren bir gezintiydi bu; vardığımız yer o kadar kasvetliydi ki hikâyeye ilham vermiş olabilirdi. Sarp kayalık tepeler arasında, beyaz pamuk otlarıyla benek benek olmuş açık, çimenli bir alana çıkan kısa bir vadi bulduk. Ortasında, üst uçları aşınıp sivrilerek dev bir canavarın çürüyen kocaman dişlerine benzeyen iki büyük taş yükseliyordu. Her bakımdan eski trajedinin geçtiği yere uyuyordu. Sir Henry çok ilgilendi ve Stapleton’a birden fazla kez, doğaüstünün insanların işlerine karışma ihtimaline gerçekten inanıp inanmadığını sordu. Hafif bir tavırla konuşuyordu, ama çok ciddi olduğu belliydi. Stapleton cevaplarında temkinliydi; ama söyleyebileceğinden azını söylediğini ve baronetin duygularını gözettiği için bütün düşüncesini açıklamadığını görmek kolaydı. Bize ailelerin kötü bir etkiden zarar gördüğü benzer vakalardan söz etti ve bu konuda halkın görüşünü paylaştığı izlenimini bıraktı.

Dönüşte öğle yemeği için Merripit Evi’ne uğradık; Sir Henry, Bayan Stapleton’la orada tanıştı. Onu gördüğü ilk andan itibaren ona güçlü bir çekim duymuş gibiydi ve bu duygu karşılıklı değilse ben çok yanılıyorum demektir. Eve dönerken ondan tekrar tekrar söz etti; o günden beri de kardeşleri görmediğimiz gün pek olmadı. Bu akşam bizde yemekteler ve gelecek hafta bizim onlara gitmemizden söz ediliyor. İnsan böyle bir evliliğin Stapleton’ı çok memnun edeceğini sanır; ama yine de Sir Henry kız kardeşine biraz ilgi gösterdiğinde yüzünde en şiddetli hoşnutsuzluk ifadesini birden fazla kez yakaladım. Kuşkusuz kız kardeşine çok bağlı ve onsuz yalnız bir hayat sürecektir; ama böyle parlak bir evlilik yapmasının önünde durursa bu bencilliğin doruğu gibi görünür. Yine de onların yakınlığının aşka dönüşmesini istemediğinden eminim; ikisinin baş başa kalmasını önlemek için özen gösterdiğini birkaç kez gözlemledim. Bu arada, Sir Henry’nin asla yalnız dışarı çıkmasına izin vermemem yönündeki talimatların, diğer güçlüklerimize bir de aşk işi eklenirse çok daha ağır bir yük hâline gelecek. Emirlerini harfiyen yerine getirirsem sevilen biri olmam pek uzun sürmez.

Geçen gün, daha doğrusu perşembe günü, Dr. Mortimer bizimle öğle yemeği yedi. Long Down’da bir höyük kazıyormuş ve onu büyük bir sevince boğan tarih öncesi bir kafatası bulmuş. Onun kadar tek bir şeye kendini adamış bir tutkun görülmemiştir! Sonra Stapleton’lar geldi ve iyi kalpli doktor, Sir Henry’nin isteği üzerine o ölümcül gece her şeyin tam olarak nasıl olduğunu göstermek için hepimizi porsuk ağaçlı yola götürdü. Porsuk ağaçlı yol, iki yanında dar birer çimen şeridi bulunan, budanmış çitlerden iki yüksek duvar arasında uzanan uzun, kasvetli bir yürüyüş yolu. En uçta eski, yıkık dökük bir yazlık köşk var. Yarı yolda, yaşlı beyefendinin puro külünü bıraktığı bataklık kapısı. Mandallı, beyaz bir ahşap kapı. Ötesinde geniş bataklık uzanıyor. Senin olayla ilgili kuramını hatırladım ve olan her şeyi gözümün önünde canlandırmaya çalıştım. Yaşlı adam orada dururken bataklığın içinden gelen bir şey gördü; onu öyle dehşete düşüren bir şey ki aklını yitirdi ve saf dehşet ve tükenmişlikten ölene kadar koştu da koştu. İşte kaçtığı uzun, kasvetli tünel oradaydı. Peki neden kaçıyordu? Bataklıktaki bir çoban köpeğinden mi? Yoksa kapkara, sessiz ve canavarca bir hayalet köpekten mi? İşin içinde bir insan eli var mıydı? Solgun, tetikte Barrymore söylemek istediğinden fazlasını mı biliyordu? Her şey loş ve belirsizdi, ama arkasında her zaman suçun karanlık gölgesi var.

Son yazdığımdan beri bir komşuyla daha tanıştım. Bu, bizim yaklaşık altı kilometre güneyimizde yaşayan Lafter Konağı’ndan Bay Frankland. Yaşlıca, kırmızı yüzlü, beyaz saçlı ve öfkeli bir adam. Tutkusu İngiliz hukuku; büyük bir serveti davalara harcamış. Sırf kavga etmenin zevki için kavga ediyor ve bir meselenin her iki tarafını da savunmaya aynı ölçüde hazır; dolayısıyla bunu pahalı bir eğlence olarak bulmasına şaşmamak gerek. Bazen bir geçiş yolunu kapatıp köyün onu açtırması için meydan okuyor. Bazen de kendi elleriyle başka birinin kapısını yıkıp orada çok eski zamanlardan beri bir patika olduğunu ilan ediyor ve sahibine izinsiz girmekten kendisini dava etmesi için meydan okuyor. Eski malikâne ve topluluk hakları konusunda bilgili ve bilgisini bazen Fernworthy köylülerinin lehine, bazen de aleyhine kullanıyor; bu yüzden son yaptığına göre periyodik olarak ya köyün sokaklarında zafer alayıyla omuzlarda taşınıyor ya da kuklası yakılıyor. Şu anda elinde yaklaşık yedi dava olduğu söyleniyor; bunlar muhtemelen servetinin geri kalanını da yutacak ve böylece iğnesini sökerek onu gelecekte zararsız bırakacak. Hukuk dışında iyi kalpli, iyi huylu biri gibi görünüyor; ondan yalnızca, bizi çevreleyen insanları tarif etmem konusunda titiz davrandığın için söz ediyorum. Şu anda tuhaf bir işle meşgul: amatör bir gökbilimci olduğu için mükemmel bir teleskopu var; onunla kendi evinin çatısında yatıp kaçak mahkûmu bir anlığına görebilmek umuduyla bütün gün bataklığı tarıyor. Enerjisini bununla sınırlasa her şey iyi olurdu; ama Long Down’daki höyükte Cilalı Taş Devri kafatasını çıkardığı için Dr. Mortimer’i en yakın akrabanın izni olmadan mezar açmaktan dava etmeye niyetli olduğuna dair söylentiler var. Hayatımızın tekdüze olmasını önlemeye yardım ediyor ve çok ihtiyaç duyulduğu yerde biraz güldürüyor.

Şimdi seni kaçak mahkûm, Stapleton’lar, Dr. Mortimer ve Lafter Konağı’ndan Frankland hakkında bilgilendirdiğime göre, en önemli olanla bitireyim ve sana Barrymore’lar hakkında, özellikle de dün geceki şaşırtıcı gelişme hakkında daha fazlasını anlatayım.

Önce Barrymore’un gerçekten burada olduğundan emin olmak için Londra’dan gönderdiğin deneme telgrafı hakkında. Posta müdürünün ifadesinin denemenin değersiz olduğunu ve elimizde ne öyle ne böyle bir kanıt olmadığını gösterdiğini zaten açıklamıştım. Sir Henry’ye durumu anlattım; o da kendine has dobralığıyla hemen Barrymore’u çağırıp telgrafı kendisinin alıp almadığını sordu. Barrymore aldığını söyledi.

“Çocuk onu bizzat sizin elinize mi verdi?” diye sordu Sir Henry.

Barrymore şaşırmış göründü ve bir süre düşündü.

“Hayır,” dedi, “o sırada sandık odasındaydım; karım getirip bana verdi.”

“Cevabı kendiniz mi verdiniz?”

“Hayır; karıma ne cevap vereceğini söyledim, o da aşağı inip yazdı.”

Akşam konuya kendiliğinden döndü.

“Bu sabahki sorularınızın amacını tam anlayamadım Sir Henry,” dedi. “Umarım güveninizi kaybetmeme yol açacak bir şey yaptığım anlamına gelmiyordur?”

Sir Henry ona böyle olmadığını temin etmek ve Londra’dan aldığı giysilerin hepsi artık geldiği için eski gardırobunun büyük bir kısmını ona vererek gönlünü almak zorunda kaldı.

Bayan Barrymore ilgimi çekiyor. Ağır, sağlam yapılı, çok sınırlı, son derece saygın ve sofuluğa meyilli biri. Bundan daha duygusuz birini hayal bile edemezsin. Yine de sana buradaki ilk gece onun acı acı ağladığını duyduğumu anlatmıştım; o günden beri de yüzünde birden fazla kez gözyaşı izleri gördüm. Derin bir keder sürekli yüreğini kemiriyor. Bazen ona musallat olan suçlu bir anısı olup olmadığını merak ediyorum, bazen de Barrymore’un evde bir zorba olduğundan şüpheleniyorum. Bu adamın karakterinde tuhaf ve şüpheli bir şey olduğunu her zaman hissettim; ama dün geceki macera bütün şüphelerimi doruğa çıkardı.

Yine de bu kendi başına küçük bir mesele gibi görünebilir. Pek derin uyuyan biri olmadığımı bilirsin; bu evde nöbet tutmaya başladığımdan beri uykum her zamankinden de hafifleşti. Dün gece, sabaha karşı saat iki sularında, odamın önünden geçen sinsi bir ayak sesiyle uyandım. Kalktım, kapımı açıp dışarı göz attım. Koridor boyunca uzun, kara bir gölge sürünüyordu. Elinde bir mumla koridorda usulca yürüyen bir adamın gölgesiydi bu. Üstünde gömlek ve pantolon vardı, ayakları çıplaktı. Yalnızca hatlarını görebiliyordum, ama boyundan Barrymore olduğunu anladım. Çok yavaş ve temkinli yürüyordu; bütün görünüşünde tarif edilemeyecek kadar suçlu ve sinsi bir şey vardı.

Koridorun salonu çevreleyen balkonla bölündüğünü, ama öbür tarafta yeniden devam ettiğini sana söylemiştim. Gözden kaybolana kadar bekledim, sonra onu izledim. Balkonu döndüğümde o, öbür koridorun sonuna varmıştı; açık bir kapıdan sızan ışık parıltısından odalardan birine girdiğini görebiliyordum. Oysa bu odaların hepsi eşyasız ve boştur; dolayısıyla gezintisi her zamankinden de esrarengiz bir hâl aldı. Işık, sanki kıpırdamadan duruyormuş gibi sabit yanıyordu. Koridorda olabildiğince sessizce süründüm ve kapının köşesinden içeri baktım.

Barrymore mumu cama dayamış, pencerenin önüne çömelmişti. Profili yarı yarıya bana dönüktü ve bataklığın karanlığına bakarken yüzü beklentiden kaskatı kesilmiş gibiydi. Birkaç dakika dikkatle bakarak durdu. Sonra derin bir inilti çıkardı ve sabırsız bir hareketle ışığı söndürdü. Hemen odama döndüm ve çok geçmeden o sinsi ayak sesleri dönüş yolunda yeniden önümden geçti. Uzun süre sonra hafif bir uykuya dalmışken bir yerde bir kilitte anahtarın döndüğünü duydum, ama sesin nereden geldiğini anlayamadım. Bütün bunların ne anlama geldiğini tahmin edemiyorum; ama bu kasvetli evde er ya da geç dibine ineceğimiz gizli bir iş dönüyor. Seni kuramlarımla rahatsız etmiyorum, çünkü benden yalnızca gerçekleri bildirmemi istedin. Bu sabah Sir Henry’yle uzun uzun konuştum ve dün geceki gözlemlerime dayanan bir savaş planı yaptık. Şimdilik bundan söz etmeyeceğim, ama bir sonraki raporumu ilgi çekici bir okuma hâline getirecektir.$kitap$, 1180) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 8, $kitap$9. Bataklıktaki Işık [Dr. Watson’ın İkinci Raporu]$kitap$, $kitap$Baskerville Konağı, 15 Ekim.

SEVGİLİ HOLMES,

Görevimin ilk günlerinde seni pek haber vermeden bırakmak zorunda kaldıysam, şimdi kaybedilen zamanı telafi ettiğimi ve olayların artık üst üste, hızla üzerimize yığıldığını kabul etmelisin. Son raporumu pencerenin önündeki Barrymore’la, en yüksek perdeden bitirmiştim; şimdi ise elimde, çok yanılmıyorsam seni epey şaşırtacak bir yığın haber var. İşler tahmin edemeyeceğim bir yöne döndü. Son kırk sekiz saat içinde bazı bakımlardan çok daha açık, bazı bakımlardan da daha karmaşık hâle geldiler. Ama sana her şeyi anlatacağım, sen de kendin karar vereceksin.

Maceramın ertesi sabahı, kahvaltıdan önce koridora gidip Barrymore’un önceki gece içinde bulunduğu odayı inceledim. Onun öyle dikkatle dışarı baktığı batı penceresinin, evdeki bütün pencerelerden ayrılan bir özelliği olduğunu fark ettim: bataklığa en yakın bakışı sağlayan pencere bu. İki ağacın arasında bir açıklık var ve bu noktadan bataklığa doğrudan aşağı bakılabiliyor; diğer bütün pencerelerden ise ancak uzaktan bir parçası görülebiliyor. Demek ki yalnızca bu pencere amaca uygun olduğuna göre Barrymore bataklıkta bir şeyi ya da birini gözlüyor olmalıydı. Gece çok karanlıktı; birini görmeyi nasıl umduğunu pek hayal edemiyorum. Bir aşk entrikasının dönüyor olabileceği aklıma gelmişti. Bu, onun sinsi hareketlerini ve karısının huzursuzluğunu açıklardı. Adam dikkat çekici görünüşlü biri; bir köylü kızının kalbini çalmak için fazlasıyla donanımlı; bu yüzden bu kuramı destekleyen bir şeyler varmış gibi geldi. Odama döndükten sonra duyduğum o kapı açılışı, gizli bir buluşmaya gitmek için dışarı çıktığı anlamına gelebilirdi. Sabah kendi kendime böyle düşündüm; sonuç onların temelsiz olduğunu ne kadar göstermiş olursa olsun, şüphelerimin hangi yöne gittiğini sana anlatıyorum.

Ama Barrymore’un hareketlerinin gerçek açıklaması ne olursa olsun, onları açıklayabilene kadar kendime saklamanın sorumluluğunun benim taşıyabileceğimden fazla olduğunu hissettim. Kahvaltıdan sonra baronetle çalışma odasında görüştüm ve gördüğüm her şeyi ona anlattım. Beklediğimden daha az şaşırdı.

“Barrymore’un geceleri dolaştığını biliyordum ve bu konuda onunla konuşmayı düşünüyordum,” dedi. “İki üç kez, tam senin söylediğin saatlerde koridorda gidip gelen ayak seslerini duydum.”

“Belki de her gece o pencereyi ziyaret ediyordur,” dedim.

“Belki öyledir. Öyleyse onu izleyip neyin peşinde olduğunu görebiliriz. Arkadaşın Holmes burada olsa ne yapardı acaba?”

“Bence tam sizin şimdi önerdiğinizi yapardı,” dedim. “Barrymore’u izler ve ne yaptığını görürdü.”

“O zaman birlikte yaparız.”

“Ama bizi kesinlikle duyar.”

“Adamın kulakları biraz ağır işitir; her hâlükârda bu şansı göze almalıyız. Bu gece benim odamda oturup o geçene kadar bekleriz.” Sir Henry keyifle ellerini ovuşturdu; bataklıktaki biraz sakin hayatına bir ferahlık olarak bu macerayı sevinçle karşıladığı belliydi.

Baronet, Sir Charles için planları hazırlayan mimarla ve Londra’dan bir müteahhitle yazışıyor; dolayısıyla burada yakında büyük değişikliklerin başlamasını bekleyebiliriz. Plymouth’tan dekoratörler ve mobilyacılar geldi; dostumuzun büyük fikirleri olduğu ve ailesinin ihtişamını yeniden kurmak için hiçbir zahmetten ve masraftan kaçınmayacağı açık. Ev yenilenip yeniden döşendiğinde onu tamamlamak için ihtiyacı olan tek şey bir eş olacak. Aramızda kalsın, hanım isterse bunun eksik kalmayacağına dair oldukça açık işaretler var; çünkü bir erkeğin bir kadına, onun güzel komşumuz Bayan Stapleton’a vurgun olduğu kadar vurgun olduğunu pek az gördüm. Yine de gerçek aşkın yolu, bu koşullar altında beklenebileceği kadar düz gitmiyor. Örneğin bugün yüzeyi, dostumuzu epey şaşırtan ve sinirlendiren çok beklenmedik bir dalgalanmayla bozuldu.

Barrymore hakkında aktardığım konuşmadan sonra Sir Henry şapkasını taktı ve dışarı çıkmaya hazırlandı. Doğal olarak ben de aynısını yaptım.

“Ne o, sen de mi geliyorsun Watson?” diye sordu, bana tuhaf bir şekilde bakarak.

“Bataklığa gidip gitmediğinize bağlı,” dedim.

“Evet, gidiyorum.”

“Talimatlarımın ne olduğunu biliyorsunuz. Araya girdiğim için üzgünüm, ama Holmes’ün sizi bırakmamam ve özellikle bataklığa yalnız gitmemeniz konusunda ne kadar ciddi ısrar ettiğini duydunuz.”

Sir Henry hoş bir gülümsemeyle elini omzuma koydu.

“Azizim,” dedi, “Holmes bütün bilgeliğine rağmen benim bataklığa geldiğimden beri olan bazı şeyleri önceden göremedi. Anlıyor musun? Eminim oyunbozanlık yapmak isteyecek dünyadaki son adam sensin. Yalnız çıkmalıyım.”

Bu beni çok zor bir duruma soktu. Ne diyeceğimi, ne yapacağımı bilemedim; daha karar veremeden o bastonunu alıp gitmişti.

Ama meseleyi düşünmeye başlayınca, herhangi bir bahaneyle onun gözümün önünden ayrılmasına izin verdiğim için vicdanım beni acı acı kınadı. Sana dönüp talimatlarına uymadığım için bir felaket olduğunu itiraf etmek zorunda kalsam neler hissedeceğimi düşündüm. Seni temin ederim ki bunu düşünmek bile yanaklarımı kızarttı. Ona yetişmek için hâlâ çok geç olmayabilirdi; bu yüzden hemen Merripit Evi yönünde yola çıktım.

Yol boyunca olabildiğince hızlı koştum; bataklık patikasının ayrıldığı noktaya gelene kadar Sir Henry’den hiçbir iz görmedim. Orada, belki de yanlış yöne gelmiş olabileceğimden korkarak, etrafı görebileceğim bir tepeye çıktım; karanlık taş ocağına oyulmuş olan aynı tepeye. Oradan onu hemen gördüm. Yaklaşık dört yüz metre ötede bataklık patikasındaydı ve yanında Bayan Stapleton’dan başkası olamayacak bir hanım vardı. Aralarında şimdiden bir anlaşma olduğu ve randevuyla buluştukları açıktı. Derin bir sohbete dalmış, ağır ağır yürüyorlardı; kızın, söylediği şey konusunda çok ciddiymiş gibi elleriyle küçük, hızlı hareketler yaptığını, onun ise dikkatle dinlediğini ve bir iki kez şiddetle karşı çıkarcasına başını salladığını gördüm. Kayaların arasında durup onları izledim; bundan sonra ne yapmam gerektiği konusunda kafam çok karışıktı. Onları izleyip mahrem konuşmalarını bölmek bir saygısızlık gibi görünüyordu; ama açık görevim onu bir an bile gözümün önünden ayırmamaktı. Bir dostu gözetlemek nefret edilecek bir işti. Yine de onu tepeden gözlemekten ve sonra ne yaptığımı ona itiraf ederek vicdanımı rahatlatmaktan daha iyi bir yol göremiyordum. Doğrusu, ona ani bir tehlike yönelseydi bir işe yarayamayacak kadar uzaktaydım; ama yine de eminim sen de durumun çok zor olduğu ve yapabileceğim başka bir şey olmadığı konusunda bana hak vereceksin.

Dostumuz Sir Henry ile hanım patikada durmuş, konuşmalarına derinden dalmışlardı ki birden onların görüşmesinin tek tanığı olmadığımı fark ettim. Havada uçuşan yeşil bir tutam gözüme çarptı ve bir daha bakınca bunun, engebeli arazide ilerleyen bir adamın taşıdığı bir sopanın ucunda olduğunu gördüm. Kelebek ağıyla Stapleton’dı bu. Çifte benden çok daha yakındı ve onlara doğru ilerliyor gibiydi. O anda Sir Henry birden Bayan Stapleton’ı kendine doğru çekti. Kolu onun belindeydi, ama bana kız yüzünü çevirerek ondan uzaklaşmaya çalışıyormuş gibi geldi. Sir Henry başını onunkine doğru eğdi, kız da itiraz edercesine bir elini kaldırdı. Bir sonraki an birbirlerinden sıçrayarak ayrıldıklarını ve aceleyle döndüklerini gördüm. Araya giren Stapleton’dı. Gülünç ağı arkasında sallanarak, deli gibi onlara doğru koşuyordu. Âşıkların önünde el kol hareketleri yapıyor, heyecandan neredeyse dans ediyordu. Sahnenin ne anlama geldiğini hayal edemiyordum, ama bana Stapleton, Sir Henry’ye hakaret ediyormuş, Sir Henry de açıklamalar yapıyormuş gibi geldi; öteki açıklamaları kabul etmedikçe bunlar daha öfkeli bir hâl alıyordu. Hanım kibirli bir sessizlik içinde yanlarında duruyordu. Sonunda Stapleton topuklarının üzerinde döndü ve buyurgan bir tavırla kız kardeşine işaret etti; kız Sir Henry’ye kararsız bir bakış attıktan sonra ağabeyinin yanında yürüyüp gitti. Doğa bilimcinin öfkeli hareketleri, hanımın da hoşnutsuzluğuna dahil olduğunu gösteriyordu. Baronet bir dakika arkalarından bakarak durdu, sonra başı önüne eğik, tam bir yılgınlık timsali olarak geldiği yoldan ağır ağır geri yürüdü.

Bütün bunların ne anlama geldiğini hayal edemiyordum, ama dostumun haberi olmadan böyle mahrem bir sahneye tanık olduğum için derinden utandım. Bu yüzden tepeden aşağı koştum ve baronetle tepenin eteğinde karşılaştım. Yüzü öfkeden kızarmıştı ve kaşları, ne yapacağını bilemeyen birininki gibi çatılmıştı.

“Hoppala, Watson! Sen nereden düştün?” dedi. “Her şeye rağmen peşimden geldiğini söyleme bana?”

Ona her şeyi açıkladım: geride kalmayı nasıl imkânsız bulduğumu, onu nasıl izlediğimi ve olan her şeye nasıl tanık olduğumu. Bir an gözleri bana alev alev baktı, ama açık sözlülüğüm öfkesini yatıştırdı ve sonunda oldukça buruk bir kahkaha attı.

“O çayırın ortasının, bir adamın baş başa kalması için oldukça güvenli bir yer olacağını sanırdın,” dedi, “ama vallahi bütün yöre benim kur yapmamı seyretmeye çıkmış gibi; hem de pek de beceriksizce bir kur! Sen nerede yer ayırtmıştın?”

“Şu tepedeydim.”

“Arka sıralarda, ha? Ama ağabeyi ön sıralardaydı. Üzerimize geldiğini gördün mü?”

“Evet, gördüm.”

“Onun deli olduğunu hiç düşündün mü, şu ağabeyinin?”

“Öyle düşündüğümü söyleyemem.”

“Herhâlde düşünmemişsindir. Ben de bugüne kadar onu yeterince akıllı sanırdım; ama şunu benden duy: ya onun ya da benim deli gömleği giymem gerekiyor. Benim neyim var ki? Birkaç haftadır benim yanımda yaşıyorsun Watson. Bana açıkça söyle! Sevdiğim bir kadına iyi bir koca olmamı engelleyecek bir şey var mı bende?”

“Bence yok.”

“Dünyevi konumuma itiraz edemez, demek ki bu kini bizzat bana karşı. Bana karşı neyi var? Bildiğim kadarıyla hayatımda ne bir erkeği ne bir kadını incittim. Yine de kızın parmak uçlarına dokunmama bile izin vermiyor.”

“Öyle mi dedi?”

“Hem bunu hem çok daha fazlasını. Sana söylüyorum Watson, onu ancak birkaç haftadır tanıyorum; ama ilk andan itibaren onun benim için yaratıldığını hissettim. O da, o da benimleyken mutluydu; buna yemin ederim. Bir kadının gözlerinde sözlerden daha yüksek sesle konuşan bir ışık vardır. Ama ağabeyi bir araya gelmemize hiç izin vermedi; onunla baş başa birkaç söz konuşma fırsatını ilk kez ancak bugün yakaladım. Benimle buluşmaktan memnundu, ama buluştuğunda konuşmak istediği şey aşk değildi; elinden gelse benim de bundan söz etmeme izin vermezdi. Burasının tehlikeli bir yer olduğunu ve ben buradan ayrılana kadar asla mutlu olmayacağını söyleyip duruyordu. Ona, onu gördüğümden beri buradan ayrılmak için hiç acelem olmadığını ve gerçekten gitmemi istiyorsa bunun tek yolunun onun da benimle gelmeyi ayarlaması olduğunu söyledim. Bununla birlikte açık sözlerle ona evlenme teklif ettim; ama o cevap veremeden şu ağabeyi çıkageldi, deli gibi bir yüzle üzerimize koşuyordu. Öfkeden bembeyaz kesilmişti, o açık renk gözleri de hiddetle alev alev yanıyordu. Hanımla ne yapıyormuşum? Onun hoşlanmadığı ilgiyi göstermeye nasıl cüret edermişim? Baronet olduğum için istediğimi yapabileceğimi mi sanıyormuşum? Kızın ağabeyi olmasaydı ona nasıl cevap vereceğimi bilirdim. Durum böyle olunca ona kız kardeşine karşı duygularımın utanılacak türden olmadığını ve onun eşim olarak beni onurlandırmasını umduğumu söyledim. Bu durumu hiç düzeltmedi gibi; bunun üzerine ben de kendimi kaybettim ve kız da yanımızda durduğu düşünülürse belki gerektiğinden biraz daha sert cevap verdim. Sonunda gördüğün gibi kızla birlikte gitti; ben de bu kontluktaki herkes kadar şaşkın bir adam olarak burada kaldım. Bütün bunların ne anlama geldiğini söyle bana Watson; ödemeyi umabileceğimden çok daha fazlasını sana borçlu olurum.”

Bir iki açıklama denedim, ama doğrusu ben de tamamen şaşkındım. Dostumuzun unvanı, serveti, yaşı, karakteri ve görünüşü hep onun lehine; ailesinde süregelen o karanlık kader dışında aleyhine hiçbir şey bilmiyorum. Yaklaşımlarının hanımın kendi isteklerine hiç başvurulmadan bu kadar kabaca reddedilmesi ve hanımın da durumu itirazsız kabul etmesi çok şaşırtıcı. Ama tahminlerimize aynı öğleden sonra Stapleton’ın kendisinin yaptığı bir ziyaret son verdi. Sabahki kabalığı için özür dilemeye gelmişti; Sir Henry’yle çalışma odasında baş başa yaptığı uzun bir görüşmenin sonunda aradaki kırgınlığın tamamen giderildiği ve bunun bir işareti olarak gelecek cuma Merripit Evi’nde akşam yemeğine gideceğimiz kararlaştırıldı.

“Şimdi de deli olmadığını söylemiyorum,” dedi Sir Henry. “Bu sabah üzerime koşarkenki gözlerindeki bakışı unutamıyorum; ama kabul etmeliyim ki hiç kimse onun yaptığından daha güzel bir özür dileyemezdi.”

“Davranışı için bir açıklama yaptı mı?”

“Kız kardeşinin onun hayatındaki her şey olduğunu söylüyor. Bu oldukça doğal ve onun değerini bilmesine seviniyorum. Hep birlikte olmuşlar; anlattığına göre tek arkadaşı o olan çok yalnız bir adammış, bu yüzden onu kaybetme düşüncesi onun için gerçekten korkunçmuş. Benim ona bağlanmaya başladığımı anlamamış; ama bunun gerçekten öyle olduğunu ve kızın elinden alınabileceğini kendi gözleriyle görünce öyle sarsılmış ki bir süre söylediklerinden ve yaptıklarından sorumlu olamamış. Olan her şey için çok üzgünmüş ve kız kardeşi gibi güzel bir kadını bütün ömrü boyunca yanında tutabileceğini düşünmenin ne kadar aptalca ve bencilce olduğunu kabul ediyormuş. Kız onu bırakmak zorunda kalacaksa, bunun başka birine değil de benim gibi bir komşuya olmasını tercih edermiş. Ama her hâlükârda bu onun için bir darbeymiş ve buna hazırlanması için biraz zaman gerekecekmiş. Eğer ben üç ay boyunca bu meseleyi bir kenara bırakmaya ve bu süre içinde hanımın aşkını talep etmeden onun dostluğunu geliştirmekle yetinmeye söz verirsem, kendi tarafından bütün itirazlarını geri çekecekmiş. Ben de söz verdim; mesele şimdilik böyle kaldı.”

Böylece küçük gizemlerimizden biri aydınlanmış oldu. İçinde çırpındığımız bu bataklığın herhangi bir yerinde dibe değmiş olmak bir şeydir. Artık Stapleton’ın, Sir Henry gibi evlenilmeye çok uygun biri olsa bile, kız kardeşine talip olana neden hoşnutsuzlukla baktığını biliyoruz. Şimdi bu karmakarışık yumaktan çözdüğüm bir başka ipe geçiyorum: gecenin hıçkırıklarının, Bayan Barrymore’un gözyaşlarıyla ıslanmış yüzünün, kâhyanın batıdaki kafesli pencereye yaptığı gizli yolculuğun gizemine. Beni kutla sevgili Holmes ve bir ajan olarak seni hayal kırıklığına uğratmadığımı, beni buraya gönderirken bana gösterdiğin güvenden pişmanlık duymadığını söyle. Bütün bunlar bir gecelik çalışmayla tamamen aydınlandı.

“Bir gecelik çalışmayla” dedim, ama gerçekte iki gecelik çalışmayla oldu; çünkü ilk gece eli boş döndük. Sir Henry’yle odasında sabah saat üçe kadar oturduk, ama merdivendeki çalan saatten başka hiçbir türden ses duymadık. Çok hüzünlü bir nöbetti ve ikimizin de koltuklarımızda uyuyakalmasıyla sona erdi. Neyse ki cesaretimiz kırılmadı ve yeniden denemeye karar verdik. Ertesi gece lambayı kıstık ve en ufak bir ses çıkarmadan sigara içerek oturduk. Saatlerin ne kadar yavaş süründüğü inanılmazdı; yine de, avın dalmasını umduğu tuzağı gözleyen avcının hissetmesi gereken türden sabırlı bir ilgiyle bunu atlattık. Saat biri vurdu, sonra ikiyi; ikinci kez umutsuzca vazgeçmek üzereydik ki bir anda ikimiz de koltuklarımızda dimdik doğrulduk; bütün yorgun duyularımız yeniden keskin bir biçimde tetikteydi. Koridorda bir adımın gıcırtısını duymuştuk.

Sesin çok sinsice ilerlediğini, ta ki uzakta kaybolana kadar, duyduk. Sonra baronet kapısını yavaşça açtı ve takibe koyulduk. Adamımız çoktan galerinin etrafından dolaşmıştı ve koridor zifiri karanlıktı. Öbür kanada varana kadar usulca süründük. Omuzları kamburlaşmış, parmak uçlarında koridorda ilerleyen uzun, kara sakallı silueti tam zamanında bir anlığına görebildik. Sonra önceki gibi aynı kapıdan girdi; mumun ışığı kapıyı karanlıkta bir çerçeve gibi belirginleştirdi ve koridorun kasvetinde tek bir sarı ışın çizdi. Bütün ağırlığımızı vermeye cesaret etmeden önce her tahtayı yoklayarak dikkatle ona doğru ilerledik. Botlarımızı geride bırakma tedbirini almıştık, ama yine de eski tahtalar ayaklarımızın altında çatırdayıp gıcırdıyordu. Bazen yaklaştığımızı duymaması imkânsız gibi geliyordu. Ama neyse ki adamın kulakları epey ağır işitiyordu ve kendini tamamen yaptığı işe vermişti. Sonunda kapıya varıp içeri baktığımızda, onu tam iki gece önce gördüğüm gibi, elinde mum, solgun ve dikkat kesilmiş yüzünü cama bastırmış, pencerenin önünde çömelmiş bulduk.

Bir savaş planı yapmamıştık; ama baronet, en dolaysız yolun kendisine her zaman en doğal gelen bir adam. Odaya girdi; o girerken Barrymore keskin bir soluk sesiyle pencereden sıçrayıp kalktı ve önümüzde kül gibi, titreyerek durdu. Yüzünün beyaz maskesinden fırlayan kara gözleri, Sir Henry’den bana bakarken dehşet ve şaşkınlıkla doluydu.

“Burada ne yapıyorsunuz Barrymore?”

“Hiçbir şey efendim.” Telaşı o kadar büyüktü ki zar zor konuşabiliyordu; titreyen mumu yüzünden gölgeler bir aşağı bir yukarı sıçrıyordu. “Pencereydi efendim. Geceleri kapalı olup olmadıklarını kontrol etmek için dolaşırım.”

“İkinci katta mı?”

“Evet efendim, bütün pencereleri.”

“Bakın Barrymore,” dedi Sir Henry sert bir sesle, “sizden gerçeği almaya kararlıyız; dolayısıyla onu geç değil erken söylemeniz sizi zahmetten kurtarır. Hadi bakalım! Yalan yok! O pencerenin önünde ne yapıyordunuz?”

Adam bize çaresizce baktı ve şüphenin ve sefaletin son noktasındaki biri gibi ellerini ovuşturdu.

“Kötü bir şey yapmıyordum efendim. Pencereye bir mum tutuyordum.”

“Peki neden pencereye bir mum tutuyordunuz?”

“Bana sormayın Sir Henry, bana sormayın! Size söz veriyorum efendim, bu benim sırrım değil ve onu söyleyemem. Benden başka kimseyi ilgilendirmeseydi sizden saklamaya çalışmazdım.”

Aklıma ani bir fikir geldi ve mumu kâhyanın titreyen elinden aldım.

“Bunu bir işaret olarak tutuyor olmalı,” dedim. “Bakalım bir cevap gelecek mi?” Mumu onun tuttuğu gibi tuttum ve gecenin karanlığına baktım. Ay bulutların arkasında olduğu için ağaçların kara kümesini ve bataklığın daha açık renkli genişliğini belli belirsiz seçebiliyordum. Derken bir sevinç çığlığı attım; çünkü küçücük, iğne ucu kadar sarı bir ışık birden karanlık örtüyü delmiş ve pencerenin çerçevelediği kara karenin ortasında sabit bir şekilde parlamaya başlamıştı.

“İşte orada!” diye bağırdım.

“Hayır, hayır efendim, o bir şey değil; hiçbir şey değil!” diye araya girdi kâhya. “Sizi temin ederim efendim...”

“Işığını pencerenin önünde gezdir Watson!” diye haykırdı baronet. “Bak, öteki de hareket ediyor! Şimdi seni alçak, bunun bir işaret olduğunu inkâr ediyor musun? Hadi, konuş! Oradaki suç ortağın kim ve dönen bu komplo ne?”

Adamın yüzü açıkça meydan okur bir hâl aldı. “Bu benim işim, sizin değil. Söylemeyeceğim.”

“O zaman hemen işten ayrılıyorsun.”

“Pekâlâ efendim. Gerekiyorsa gerekiyor.”

“Hem de rezil olarak gidiyorsun. Vallahi kendinden utanman gerek. Ailen yüz yılı aşkın süredir benimkiyle bu çatı altında yaşadı, ve şimdi seni bana karşı karanlık bir komplonun içine dalmış buluyorum.”

“Hayır, hayır efendim; hayır, size karşı değil!” Bu bir kadın sesiydi; kocasından daha solgun ve daha dehşet içindeki Bayan Barrymore kapıda duruyordu. Şalı ve eteğiyle iri yarı bedeni, yüzündeki duygunun yoğunluğu olmasaydı gülünç görünebilirdi.

“Gitmemiz gerekiyor Eliza. Her şey bitti. Eşyalarımızı toplayabilirsin,” dedi kâhya.

“Ah John, John, seni bu hâle ben mi getirdim? Bu benim suçum Sir Henry, tamamen benim. O yalnızca benim hatırım için ve ben istediğim için yaptı ne yaptıysa.”

“Konuşun o hâlde! Bu ne demek?”

“Bahtsız kardeşim bataklıkta açlıktan ölüyor. Onun kapımızın dibinde ölüp gitmesine izin veremeyiz. Işık, ona yemeğinin hazır olduğunu bildiren bir işaret; onun oradaki ışığı da yemeğin götürüleceği yeri gösteriyor.”

“O hâlde kardeşiniz...”

“Kaçak mahkûm efendim; suçlu Selden.”

“Gerçek bu efendim,” dedi Barrymore. “Bunun benim sırrım olmadığını ve onu size söyleyemeyeceğimi söylemiştim. Ama şimdi duydunuz ve bir komplo varsa da bunun size karşı olmadığını göreceksiniz.”

Demek gecelerin sinsi gezintilerinin ve penceredeki ışığın açıklaması buydu. Sir Henry de ben de kadına hayretle baktık. Bu ağırbaşlı, saygın kişinin ülkenin en kötü şöhretli suçlularından biriyle aynı kandan olması mümkün müydü?

“Evet efendim, kızlık soyadım Selden’dı ve o benim küçük kardeşim. Çocukken onu çok şımarttık, her şeyde istediğini yapmasına izin verdik; sonunda dünyanın kendi keyfi için yaratıldığını ve orada istediğini yapabileceğini düşünür oldu. Sonra büyüdükçe kötü arkadaşlarla tanıştı ve içine şeytan girdi; sonunda annemin kalbini kırdı ve adımızı çamura buladı. Suçtan suça sürüklenerek gitgide daha aşağılara düştü; onu darağacından ancak Tanrı’nın merhameti kurtardı. Ama benim için efendim, o hep bir abla olarak bakıp oynadığım o kıvırcık saçlı küçük oğlandı. Hapishaneden de bu yüzden kaçtı efendim. Benim burada olduğumu ve ona yardım etmeyi reddedemeyeceğimizi biliyordu. Bir gece yorgun ve aç, gardiyanlar da tam peşindeyken sürünerek buraya geldiğinde ne yapabilirdik? Onu içeri aldık, yedirdik, ona baktık. Sonra siz geri döndünüz efendim; kardeşim de ortalık yatışana kadar bataklıkta her yerden daha güvende olacağını düşündü ve orada saklandı. Ama iki gecede bir pencereye bir ışık koyarak onun hâlâ orada olup olmadığından emin oluyorduk; bir cevap gelirse kocam ona biraz ekmek ve et götürüyordu. Her gün gitmiş olmasını umuyorduk, ama orada olduğu sürece onu yüzüstü bırakamazdık. Dürüst bir Hristiyan kadın olduğum kadar gerçek, bütün gerçek bu; ve göreceksiniz ki bu işte bir suç varsa, bu kocamda değil, onun bütün bunları uğruna yaptığı bende.”

Kadının sözleri, insanı ikna eden yoğun bir içtenlikle dökülüyordu.

“Bu doğru mu Barrymore?”

“Evet Sir Henry. Her kelimesi.”

“Peki, kendi karınızın yanında durduğunuz için sizi suçlayamam. Söylediklerimi unutun. Odanıza gidin ikiniz de; bu meseleyi sabah daha ayrıntılı konuşuruz.”

Onlar gidince yeniden pencereden dışarı baktık. Sir Henry pencereyi ardına kadar açmıştı ve soğuk gece rüzgârı yüzümüze çarpıyordu. Uzakta, kapkara uzaklıkta o küçücük sarı ışık noktası hâlâ parlıyordu.

“Nasıl cesaret ediyor, şaşıyorum,” dedi Sir Henry.

“Yalnızca buradan görülebilecek şekilde yerleştirilmiş olabilir.”

“Büyük ihtimalle. Sence ne kadar uzakta?”

“Sanırım Cleft Tor’un oralarda.”

“Bir iki milden fazla değil.”

“O kadar bile değil.”

“Barrymore yemeği oraya götürmek zorunda olduğuna göre uzak olamaz. Ve o alçak, o mumun yanında bekliyor. Vallahi Watson, gidip o adamı yakalayacağım!”

Aynı düşünce benim de aklımdan geçmişti. Barrymore’lar bize kendiliğinden sır vermiş değildi. Sırları onlardan zorla alınmıştı. Adam toplum için bir tehlikeydi; ne acımayı ne de mazereti hak eden katıksız bir alçaktı. Onu bir daha zarar veremeyeceği yere geri koymak için bu fırsatı kullanmakla yalnızca görevimizi yapıyorduk. Vahşi ve şiddet dolu doğasıyla, biz elimizi kolumuzu bağlarsak bedelini başkaları ödeyecekti. Örneğin herhangi bir gece komşularımız Stapleton’lar ona saldırıya uğrayabilirdi; Sir Henry’yi bu maceraya bu kadar hevesli yapan da belki bu düşünceydi.

“Ben de geliyorum,” dedim.

“O zaman tabancanı al ve botlarını giy. Ne kadar erken çıkarsak o kadar iyi, çünkü herif ışığını söndürüp gidebilir.”

Beş dakika içinde kapının dışındaydık ve seferimize başlıyorduk. Sonbahar rüzgârının boğuk iniltisi ve düşen yaprakların hışırtısı arasında karanlık çalılıklardan aceleyle geçtik. Gece havası nem ve çürüme kokusuyla ağırdı. Ay arada bir bir anlığına görünüyordu, ama bulutlar göğün yüzünde sürükleniyordu ve tam bataklığa çıktığımızda ince bir yağmur başladı. Işık hâlâ ileride sabit bir şekilde yanıyordu.

“Silahlı mısınız?” diye sordum.

“Bir av kamçım var.”

“Ona hızla yaklaşmalıyız, çünkü gözü dönmüş biri olduğu söyleniyor. Onu gafil avlayacağız ve direnemeden elimizde olacak.”

“Bak Watson,” dedi baronet, “Holmes buna ne derdi? Kötülüğün gücünün yükseldiği o karanlık saat ne olacak?”

Sanki sözlerine cevap verir gibi bataklığın uçsuz bucaksız karanlığından, büyük Grimpen Batağı’nın kıyısında daha önce duymuş olduğum o tuhaf çığlık birden yükseldi. Gecenin sessizliği içinden rüzgârla geldi: uzun, derin bir homurtu, sonra yükselen bir uluma, sonra da içinde sönüp gittiği o hüzünlü inilti. Tekrar tekrar duyuldu; bütün hava onunla zonkluyordu; tiz, vahşi ve tehditkâr. Baronet kolumu yakaladı ve yüzü karanlıkta beyaz bir parıltı gibi göründü.

“Aman Tanrım, nedir bu Watson?”

“Bilmiyorum. Bataklıkta duyulan bir ses. Daha önce bir kez duydum.”

Ses kesildi ve üzerimize mutlak bir sessizlik çöktü. Kulak kabartarak durduk, ama hiçbir şey gelmedi.

“Watson,” dedi baronet, “bu bir köpeğin ulumasıydı.”

Damarlarımdaki kan dondu, çünkü sesinde onu birden saran dehşeti belli eden bir kırılma vardı.

“Bu sese ne diyorlar?” diye sordu.

“Kim?”

“Yöredeki insanlar.”

“Ah, onlar cahil insanlar. Ne dedikleri sizin neyinize?”

“Söyle bana Watson. Bunun için ne diyorlar?”

Duraksadım, ama sorudan kaçamadım.

“Bunun Baskerville’lerin Köpeği’nin uluması olduğunu söylüyorlar.”

İnledi ve birkaç saniye sustu.

“Bir köpekti,” dedi sonunda, “ama millerce uzaktan, şu taraftan geliyormuş gibiydi galiba.”

“Nereden geldiğini söylemek zordu.”

“Rüzgârla yükselip alçaldı. Şu taraf büyük Grimpen Batağı’nın olduğu yön değil mi?”

“Evet, öyle.”

“İşte oradaydı. Hadi Watson, sen de bunun bir köpeğin uluması olduğunu düşünmedin mi? Ben çocuk değilim. Gerçeği söylemekten korkmana gerek yok.”

“Son duyduğumda Stapleton yanımdaydı. Tuhaf bir kuşun ötüşü olabileceğini söyledi.”

“Hayır, hayır, bir köpekti. Aman Tanrım, bütün bu hikâyelerde biraz gerçek payı olabilir mi? Böylesine karanlık bir nedenden gerçekten tehlikede olmam mümkün mü? Sen inanmıyorsun, değil mi Watson?”

“Hayır, hayır.”

“Yine de Londra’da buna gülmek başka, burada bataklığın karanlığında durup böyle bir çığlık duymak başka. Ya amcam! Yattığı yerin yanında köpeğin ayak izi vardı. Her şey birbirine uyuyor. Korkak olduğumu sanmıyorum Watson, ama o ses kanımı dondurdu sanki. Elimi tut!”

Bir mermer parçası kadar soğuktu.

“Yarın bir şeyiniz kalmaz.”

“O çığlığı kafamdan çıkarabileceğimi sanmıyorum. Şimdi ne yapmamızı önerirsin?”

“Geri dönelim mi?”

“Hayır, vallahi hayır; adamımızı yakalamaya çıktık ve yakalayacağız. Biz mahkûmun peşinde, bir cehennem köpeği de büyük ihtimalle bizim peşimizde. Hadi gel! Cehennemin bütün şeytanları bataklıkta salıverilmiş olsa bile bu işi sonuna kadar götüreceğiz.”

Çevremizde sarp tepelerin kara gölgesi, önümüzde sabit yanan sarı ışık beneğiyle, karanlıkta tökezleyerek ağır ağır ilerledik. Zifiri karanlık bir gecede bir ışığın uzaklığı kadar aldatıcı bir şey yoktur; ışık bazen ufukta çok uzaklardaymış gibi görünüyordu, bazen de birkaç metre ötemizde olabilirdi. Ama sonunda nereden geldiğini görebildik ve o zaman gerçekten çok yaklaştığımızı anladık. Damlayan bir mum, rüzgârdan korumak ve Baskerville Konağı yönü dışında görünmesini önlemek için iki yanından onu kuşatan kayaların bir yarığına sıkıştırılmıştı. Bir granit kaya parçası yaklaşmamızı gizliyordu; arkasına çömelip üzerinden işaret ışığına baktık. Bataklığın ortasında, yakınında hiçbir hayat belirtisi olmadan yanan bu tek mumu görmek tuhaftı: yalnızca o tek, dimdik sarı alev ve iki yanındaki kayanın parıltısı.

“Şimdi ne yapacağız?” diye fısıldadı Sir Henry.

“Burada bekleyin. Işığının yakınında olmalı. Bakalım onu bir görebilecek miyiz?”

Sözler ağzımdan daha yeni çıkmıştı ki ikimiz de onu gördük. İçinde mumun yandığı yarığın üzerindeki kayaların ardından uğursuz, sarı bir yüz uzandı; iğrenç tutkularla kat kat yarılıp çizilmiş korkunç, hayvansı bir yüz. Çamura bulanmış, sakalı diken diken, keçeleşmiş saçlarla çevrili bu yüz, tepelerin yamaçlarındaki inlerde yaşamış o eski vahşilerden birine pekâlâ ait olabilirdi. Altındaki ışık, avcıların ayak seslerini duymuş kurnaz ve vahşi bir hayvan gibi karanlıkta sağa sola hiddetle bakan küçük, kurnaz gözlerinde yansıyordu.

Belli ki bir şey şüphelerini uyandırmıştı. Belki Barrymore’un bizim vermeyi ihmal ettiğimiz özel bir işareti vardı, belki de herifin her şeyin yolunda olmadığını düşünmek için başka bir nedeni vardı; ama korkularını o uğursuz yüzünde okuyabiliyordum. Her an ışığı söndürüp karanlıkta kaybolabilirdi. Bu yüzden ileri atıldım; Sir Henry de aynısını yaptı. Aynı anda mahkûm bize bir küfür savurdu ve bizi siper eden kaya parçasına çarpıp parçalanan bir taş fırlattı. Ayağa fırlayıp kaçmak için dönerken kısa, bodur, güçlü yapılı bedenini bir an gördüm. Aynı anda şans eseri ay bulutların arasından çıktı. Tepenin sırtından koşarak geçtik ve adamımız oradaydı; önüne çıkan taşların üzerinden bir dağ keçisi çevikliğiyle sıçrayarak öbür yamaçtan büyük bir hızla aşağı koşuyordu. Tabancamla yapacağım şanslı, uzun bir atış onu sakat bırakabilirdi; ama tabancayı yalnızca saldırıya uğrarsam kendimi korumak için getirmiştim, kaçan silahsız bir adamı vurmak için değil.

İkimiz de hızlı koşuculardık ve oldukça formdaydık, ama çok geçmeden ona yetişme şansımız olmadığını anladık. Uzaktaki bir tepenin yamacında kaya parçalarının arasında hızla hareket eden küçük bir benek hâline gelene kadar onu uzun süre ay ışığında gördük. Nefesimiz tamamen kesilene kadar koştuk da koştuk, ama aramızdaki mesafe hep açıldı. Sonunda durduk ve onun uzakta kayboluşunu seyrederek nefes nefese iki kayanın üzerine oturduk.

İşte tam bu anda çok tuhaf ve beklenmedik bir şey oldu. Umutsuz kovalamacadan vazgeçerek kayalarımızdan kalkmış, eve gitmek için dönüyorduk. Ay sağda, alçaktaydı ve bir granit tepenin sivri doruğu, ayın gümüş diskinin alt kıvrımına karşı yükseliyordu. Orada, o parlak fonun üzerinde abanoz bir heykel kadar kapkara bir siluet hâlinde, tepenin üzerinde bir adamın şeklini gördüm. Bunun bir yanılsama olduğunu sanma Holmes. Seni temin ederim ki hayatımda hiçbir şeyi bundan daha açık görmedim. Yargılayabildiğim kadarıyla uzun boylu, zayıf bir adamın siluetiydi. Bacakları biraz aralık, kolları kavuşturulmuş, başı eğik duruyordu; sanki önünde uzanan o kocaman turba ve granit çölü üzerine derin derin düşünüyormuş gibi. O korkunç yerin ta kendi ruhu olabilirdi. Mahkûm değildi. Bu adam, mahkûmun kaybolduğu yerden çok uzaktaydı. Üstelik çok daha uzun boyluydu. Bir şaşkınlık çığlığıyla onu baronete gösterdim; ama koluna yapışmak için döndüğüm o an içinde adam gitmişti. Sivri granit doruk hâlâ ayın alt kenarını kesiyordu, ama tepesinde o sessiz ve kıpırtısız siluetin hiçbir izi yoktu.

O yöne gidip tepeyi aramak istedim, ama epey uzaktaydı. Baronetin sinirleri, ailesinin karanlık hikâyesini hatırlatan o çığlıktan hâlâ titriyordu ve yeni maceralara hevesli değildi. Tepedeki o yalnız adamı görmemişti ve onun tuhaf varlığının ve buyurgan duruşunun bana verdiği heyecanı hissedemezdi. “Kuşkusuz bir gardiyandır,” dedi. “Bu herif kaçtığından beri bataklık onlarla dolu.” Belki onun açıklaması doğrudur, ama bunun için biraz daha kanıt görmek isterdim. Bugün Princetown’dakilere kayıp adamlarını nerede aramaları gerektiğini bildirmeyi düşünüyoruz; ama onu kendi tutsağımız olarak geri getirme zaferini gerçekten yaşayamamış olmamız acı bir talihsizlik. Dün gecenin maceraları bunlar; ve kabul etmelisin sevgili Holmes, rapor konusunda sana çok iyi hizmet ettim. Anlattıklarımın çoğu kuşkusuz konuyla tamamen ilgisiz; ama yine de sana bütün gerçekleri bildirmenin ve sonuçlarına varmanda sana en çok yardımcı olacakları kendin seçmeni sana bırakmanın en iyisi olduğunu düşünüyorum. Kesinlikle bir ilerleme kaydediyoruz. Barrymore’lar söz konusu olduğunda hareketlerinin nedenini bulduk ve bu durumu çok aydınlattı. Ama gizemleri ve tuhaf sakinleriyle bataklık her zamanki gibi anlaşılmaz olmayı sürdürüyor. Belki bir sonraki mektubumda buna da biraz ışık tutabilirim. En iyisi senin buraya gelebilmen olurdu. Her hâlükârda önümüzdeki birkaç gün içinde benden yeniden haber alacaksın.$kitap$, 2739) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 9, $kitap$10. Dr. Watson’ın Günlüğünden$kitap$, $kitap$Buraya kadar, bu ilk günlerde Sherlock Holmes’e gönderdiğim raporlardan alıntı yapabildim. Ama artık anlatımımda bu yöntemi bırakmak ve o sırada tuttuğum günlüğün yardımıyla yeniden anılarıma güvenmek zorunda olduğum bir noktaya geldim. Günlükten birkaç alıntı beni, her ayrıntısıyla hafızama silinmez biçimde kazınmış olan sahnelere taşıyacak. O hâlde mahkûmu boşuna kovaladığımız ve bataklıkta başka tuhaf deneyimler yaşadığımız geceyi izleyen sabahtan devam ediyorum.

16 Ekim. Çiseleyen yağmurlu, kasvetli ve sisli bir gün. Ev, arada bir yükselip bataklığın kasvetli kıvrımlarını, tepelerin yamaçlarındaki ince gümüş damarları ve ışığın ıslak yüzlerine vurduğu yerde parıldayan uzak kaya parçalarını gösteren yuvarlanan bulutlarla çevrili. İçerisi de dışarısı da hüzünlü. Baronet gecenin heyecanlarından sonra karamsar bir tepki içinde. Ben de yüreğimde bir ağırlık ve yaklaşan bir tehlike duygusu hissediyorum; her an var olan, tanımlayamadığım için daha da korkunç bir tehlike.

Böyle bir duygu için nedenim yok mu? Hepsi çevremizde iş başında olan uğursuz bir etkiye işaret eden uzun olaylar dizisini düşünün. Konağın son sakininin, aile efsanesinin koşullarını tıpatıp yerine getiren ölümü var; köylülerin bataklıkta tuhaf bir yaratık görüldüğüne dair tekrarlanan haberleri var. Uzaktan gelen bir köpek ulumasına benzeyen sesi iki kez kendi kulaklarımla duydum. Bunun gerçekten doğanın olağan yasalarının dışında olması inanılmaz, imkânsız. Maddi ayak izleri bırakan ve havayı ulumasıyla dolduran hayalet bir köpek kesinlikle düşünülecek şey değil. Stapleton böyle bir batıl inanca kapılabilir, Mortimer de; ama dünyada bir niteliğim varsa o da sağduyudur ve hiçbir şey beni böyle bir şeye inandıramaz. Bunu yapmak, sıradan bir şeytan köpekle yetinmeyip onu ağzından ve gözlerinden cehennem ateşi fışkırırken tarif etmek zorunda hisseden bu zavallı köylülerin düzeyine inmek olurdu. Holmes böyle hayallere kulak asmazdı ve ben onun ajanıyım. Ama gerçekler gerçektir ve bataklıktaki bu çığlığı iki kez duydum. Diyelim ki bataklıkta gerçekten kocaman bir köpek serbest dolaşıyor; bu her şeyi büyük ölçüde açıklardı. Ama böyle bir köpek nerede saklanabilir, yiyeceğini nereden bulur, nereden geldi, nasıl oldu da kimse onu gündüz görmedi? Kabul etmek gerekir ki doğal açıklama da neredeyse öteki kadar güçlük çıkarıyor. Ve köpek bir yana, her zaman Londra’daki insan eli gerçeği var: arabadaki adam ve Sir Henry’yi bataklığa karşı uyaran mektup. Bu en azından gerçekti; ama bir düşmanın işi olabileceği kadar kolay, koruyucu bir dostun işi de olabilirdi. O dost ya da düşman şimdi nerede? Londra’da mı kaldı, yoksa buraya kadar peşimizden mi geldi? Acaba... acaba o, tepede gördüğüm yabancı olabilir mi?

Doğrusu onu yalnızca bir kez görebildim, ama yine de yemin etmeye hazır olduğum bazı şeyler var. Burada gördüğüm biri değil ve artık bütün komşularla tanıştım. Silueti Stapleton’ınkinden çok daha uzun, Frankland’ınkinden çok daha zayıftı. Barrymore olabilirdi belki, ama onu arkamızda bırakmıştık ve bizi izlemiş olamayacağından eminim. Demek ki tıpkı Londra’da bir yabancının izlediği gibi, bir yabancı hâlâ bizi izliyor. Onu hiçbir zaman üzerimizden atamadık. O adamı yakalayabilsem belki sonunda bütün güçlüklerimizin sonuna gelmiş oluruz. Şimdi bütün enerjimi bu tek amaca vermeliyim.

İlk dürtüm bütün planlarımı Sir Henry’ye anlatmaktı. İkinci ve en akıllıca dürtüm ise kendi oyunumu oynamak ve kimseyle olabildiğince az konuşmak. O sessiz ve dalgın. Sinirleri bataklıktaki o sesle tuhaf biçimde sarsıldı. Kaygılarını artıracak hiçbir şey söylemeyeceğim, ama kendi amacıma ulaşmak için kendi adımlarımı atacağım.

Bu sabah kahvaltıdan sonra küçük bir sahne yaşandı. Barrymore, Sir Henry’yle konuşmak için izin istedi ve bir süre çalışma odasına kapandılar. Bilardo odasında otururken birden fazla kez yükselen sesler duydum ve tartışılan meselenin ne olduğu hakkında oldukça iyi bir fikrim vardı. Bir süre sonra baronet kapısını açıp beni çağırdı. “Barrymore haksızlığa uğradığını düşünüyor,” dedi. “Sırrı bize kendi isteğiyle anlattığı hâlde kayınbiraderinin peşine düşmemizin haksızlık olduğunu düşünüyor.”

Kâhya önümüzde çok solgun ama çok sakin bir hâlde duruyordu.

“Belki fazla hararetli konuştum efendim,” dedi, “öyleyse sizden kesinlikle özür dilerim. Ama bu sabah siz iki beyefendinin geri döndüğünü duyup Selden’ı kovaladığınızı öğrenince çok şaşırdım. Zavallı adamın karşı koyması gereken yeterince şey var; benim de peşine başkalarını takmama gerek yok.”

“Bize kendi isteğinizle anlatsaydınız başka bir şey olurdu,” dedi baronet. “Siz bize ancak, daha doğrusu karınız bize ancak sizden zorla alındığında ve başka çareniz kalmadığında anlattı.”

“Bundan yararlanacağınızı düşünmemiştim Sir Henry, gerçekten düşünmemiştim.”

“Adam toplum için bir tehlike. Bataklığın her yanına dağılmış ıssız evler var ve o hiçbir şeyden çekinmeyecek biri. Bunu görmek için yüzüne bir kez bakmanız yeter. Örneğin Bay Stapleton’ın evine bakın; onu savunacak kendisinden başka kimse yok. O kilit altına girene kadar kimse güvende değil.”

“Hiçbir eve zorla girmeyecek efendim. Size bunun için ciddi söz veriyorum. Ama bu ülkede bir daha hiç kimseyi rahatsız etmeyecek. Sizi temin ederim Sir Henry, birkaç gün içinde gerekli düzenlemeler yapılmış olacak ve Güney Amerika’ya doğru yola çıkacak. Tanrı aşkına efendim, yalvarırım polise onun hâlâ bataklıkta olduğunu bildirmeyin. Orada aramayı bıraktılar; gemi onun için hazır olana kadar sessizce saklanabilir. Karımla beni belaya sokmadan onu ihbar edemezsiniz. Yalvarırım efendim, polise hiçbir şey söylemeyin.”

“Sen ne diyorsun Watson?”

Omuz silktim. “Ülkeden güvenle çıkıp giderse vergi mükelleflerini bir yükten kurtarmış olur.”

“Ama gitmeden önce birini soyma ihtimali ne olacak?”

“Öyle çılgınca bir şey yapmaz efendim. Ona isteyebileceği her şeyi sağladık. Bir suç işlemek, nerede saklandığını göstermek olur.”

“Bu doğru,” dedi Sir Henry. “Peki Barrymore...”

“Tanrı sizi korusun efendim, yürekten teşekkür ederim! Yeniden yakalansaydı zavallı karım ölürdü.”

“Galiba bir suça yataklık ediyoruz Watson? Ama duyduklarımızdan sonra adamı teslim edebileceğimi hissetmiyorum; mesele kapanmıştır. Tamam Barrymore, gidebilirsiniz.”

Adam birkaç kesik kesik teşekkür sözüyle döndü, ama duraksadı ve sonra geri geldi.

“Bize o kadar iyi davrandınız ki efendim, karşılığında sizin için elimden gelenin en iyisini yapmak isterim. Bir şey biliyorum Sir Henry; belki daha önce söylemeliydim, ama bunu soruşturmadan çok sonra öğrendim. Henüz hiçbir ölümlüye tek kelime etmedim. Zavallı Sir Charles’ın ölümüyle ilgili.”

Baronet de ben de ayağa fırladık. “Nasıl öldüğünü biliyor musunuz?”

“Hayır efendim, onu bilmiyorum.”

“Neyi o zaman?”

“O saatte kapıda neden bulunduğunu biliyorum. Bir kadınla buluşmak içindi.”

“Bir kadınla buluşmak mı! O mu?”

“Evet efendim.”

“Peki kadının adı?”

“Size adını veremem efendim, ama baş harflerini verebilirim. Baş harfleri L. L. idi.”

“Bunu nereden biliyorsunuz Barrymore?”

“Şöyle Sir Henry, amcanıza o sabah bir mektup gelmişti. Genellikle çok mektubu olurdu, çünkü tanınmış bir adamdı ve iyi kalbiyle bilinirdi; derdi olan herkes ona başvurmaktan memnun olurdu. Ama o sabah tesadüfen yalnızca bu tek mektup vardı, o yüzden ona daha çok dikkat ettim. Coombe Tracey’den geliyordu ve adres bir kadın el yazısıyla yazılmıştı.”

“Sonra?”

“Sonra efendim, meseleyi bir daha düşünmedim; karım olmasaydı da hiç düşünmezdim. Daha birkaç hafta önce Sir Charles’ın çalışma odasını temizliyordu, ölümünden beri hiç dokunulmamıştı, ve ızgaranın arkasında yanmış bir mektubun küllerini buldu. Büyük bölümü kömürleşip parçalanmıştı, ama bir sayfanın sonu olan küçük bir şerit bütün kalmıştı ve kara zemin üzerinde gri olsa da yazı hâlâ okunabiliyordu. Bize mektubun sonundaki bir dipnot gibi geldi ve şöyle diyordu: ‘Lütfen, lütfen, bir beyefendi olarak bu mektubu yakın ve saat onda kapıda olun.’ Altında L. L. baş harfleriyle imzalanmıştı.”

“O şerit sizde mi?”

“Hayır efendim, kıpırdattıktan sonra un ufak oldu.”

“Sir Charles aynı el yazısıyla başka mektuplar almış mıydı?”

“Doğrusu efendim, mektuplarına özellikle dikkat etmezdim. Tesadüfen tek başına gelmeseydi bunu da fark etmezdim.”

“Ve L. L.’nin kim olduğu hakkında hiçbir fikriniz yok?”

“Hayır efendim. Sizden fazla bilmiyorum. Ama o hanımı bulabilsek Sir Charles’ın ölümü hakkında daha çok şey öğreneceğimizi sanıyorum.”

“Bu önemli bilgiyi nasıl olup da sakladığınızı anlayamıyorum Barrymore.”

“Şöyle efendim, hemen ardından bizim kendi derdimiz başımıza geldi. Sonra yine efendim, ikimiz de Sir Charles’ı çok severdik; bizim için yaptığı her şey düşünülünce sevmemiz de çok doğaldı. Bunu deşmek zavallı efendimize yardım edemezdi; işin içinde bir hanım olduğunda da dikkatli davranmak iyidir. En iyilerimiz bile...”

“Onun itibarını zedeleyebileceğini mi düşündünüz?”

“Doğrusu efendim, bundan iyi bir şey çıkmayacağını düşündüm. Ama şimdi siz bize iyi davrandınız; bu konuda bildiğim her şeyi size anlatmazsam size haksızlık etmiş olacağımı hissediyorum.”

“Pekâlâ Barrymore; gidebilirsiniz.” Kâhya bizi bırakınca Sir Henry bana döndü. “Eee Watson, bu yeni ışık hakkında ne düşünüyorsun?”

“Karanlığı eskisinden daha da kararmış bırakıyor gibi.”

“Ben de öyle düşünüyorum. Ama L. L.’nin izini sürebilirsek bütün mesele aydınlanır. Bu kadarını kazandık. Gerçekleri bilen biri olduğunu biliyoruz; yeter ki onu bulabilelim. Sence ne yapmalıyız?”

“Hemen Holmes’e her şeyi bildirelim. Aradığı ipucunu ona verecek. Bu onu buraya getirmezse çok yanılıyorum demektir.”

Hemen odama gittim ve sabahki konuşmanın raporunu Holmes için yazdım. Son zamanlarda çok meşgul olduğu belliydi; çünkü Baker Street’ten aldığım notlar az ve kısaydı, verdiğim bilgiler hakkında hiçbir yorum içermiyor ve görevime neredeyse hiç değinmiyordu. Kuşkusuz şantaj vakası bütün yeteneklerini sömürüyor. Yine de bu yeni etken kesinlikle dikkatini çekecek ve ilgisini tazeleyecektir. Keşke burada olsaydı.

17 Ekim. Bugün bütün gün yağmur yağdı; sarmaşıkların üzerinde hışırdadı, saçaklardan damladı. Çıplak, soğuk, sığınaksız bataklıktaki mahkûmu düşündüm. Zavallı şeytan! Suçları ne olursa olsun, onların kefaretini ödeyecek kadar acı çekti. Sonra öbürünü düşündüm: arabadaki yüzü, aya karşı duran siluet. O da bu sağanağın altında mıydı; görünmeyen gözcü, karanlığın adamı? Akşam yağmurluğumu giydim ve sırılsıklam bataklıkta, karanlık hayallerle dolu, yağmur yüzüme çarparken ve rüzgâr kulaklarımda ıslık çalarken uzun bir yürüyüş yaptım. Tanrı şimdi büyük bataklığa dalanlara yardım etsin, çünkü sağlam yaylalar bile batağa dönüşüyor. Yalnız gözcüyü gördüğüm kara tepeyi buldum ve onun sarp doruğundan ben de hüzünlü kırlara baktım. Yağmur sağanakları onların kızıl kahve yüzeyinde sürükleniyor, ağır, kurşuni bulutlar manzaranın üzerine alçaktan sarkıyor, fantastik tepelerin yamaçlarından gri çelenkler gibi aşağı iniyordu. Soldaki uzak çukurda, sisin yarı yarıya gizlediği Baskerville Konağı’nın iki ince kulesi ağaçların üzerinde yükseliyordu. Tepelerin yamaçlarında sık sık dizilmiş o tarih öncesi kulübeler dışında görebildiğim insan hayatının tek işaretleri onlardı. İki gece önce aynı yerde gördüğüm o yalnız adamın hiçbir izi yoktu.

Geri yürürken, Foulmire’ın uzak çiftlik evinden gelen engebeli bir bataklık yolunda iki tekerlekli arabasını süren Dr. Mortimer bana yetişti. Bize karşı çok ilgili davranıyor; konağa uğrayıp nasıl olduğumuzu sormadığı gün pek olmuyor. Arabasına binmem için ısrar etti ve beni eve kadar götürdü. Küçük spanielinin kaybolması yüzünden çok üzgün olduğunu gördüm. Köpek bataklığa dalmış ve bir daha geri dönmemişti. Elimden geldiğince onu teselli ettim, ama Grimpen Batağı’ndaki midilliyi düşündüm ve küçük köpeğini bir daha göreceğini sanmıyorum.

“Bu arada Mortimer,” dedim, engebeli yolda sarsılarak ilerlerken, “sanırım buraya araba mesafesindeki yerlerde yaşayıp da tanımadığınız pek az kişi vardır?”

“Hemen hemen hiç yoktur sanırım.”

“O hâlde baş harfleri L. L. olan bir kadının adını söyleyebilir misiniz?”

Birkaç dakika düşündü.

“Hayır,” dedi. “Kefil olamayacağım birkaç Çingene ve işçi var, ama çiftçiler ya da eşraf arasında baş harfleri bu olan kimse yok. Ama durun bakalım,” diye ekledi bir duraklamadan sonra. “Laura Lyons var; onun baş harfleri L. L. Ama Coombe Tracey’de yaşıyor.”

“Kim o?” diye sordum.

“Frankland’ın kızı.”

“Ne! O kaçık ihtiyar Frankland’ın mı?”

“Aynen. Bataklığa resim yapmaya gelen Lyons adında bir ressamla evlendi. Adamın alçağın teki olduğu ortaya çıktı ve onu terk etti. Duyduğuma göre kabahat belki tamamen tek tarafta değildi. Babası, izni olmadan evlendiği ve belki bir iki başka nedenle onunla hiçbir ilişkisi olsun istemedi. Böylece yaşlı günahkârla genç günahkâr arasında kız epey zor günler geçirdi.”

“Nasıl geçiniyor?”

“Sanırım ihtiyar Frankland ona azıcık bir para veriyor, ama bundan fazlası olamaz, çünkü kendi işleri epey karışık. Ne hak etmiş olursa olsun, onun umutsuzca kötü yola düşmesine göz yumulamazdı. Hikâyesi duyuldu ve buradaki birkaç kişi onun dürüstçe geçimini sağlayabilmesi için bir şeyler yaptı. Biri Stapleton’dı, biri de Sir Charles. Ben de azıcık bir şey verdim. Bir daktilo işi kurması içindi.”

Sorularımın amacını öğrenmek istedi, ama ona fazla bir şey anlatmadan merakını gidermeyi başardım; çünkü kimseye sır vermemiz için hiçbir neden yok. Yarın sabah Coombe Tracey’nin yolunu tutacağım; şüpheli bir şöhreti olan bu Bayan Laura Lyons’ı görebilirsem, bu gizemler zincirindeki bir olayı aydınlatma yolunda uzun bir adım atılmış olacak. Kesinlikle yılan bilgeliği geliştiriyorum; çünkü Mortimer sorularını rahatsız edici bir noktaya kadar sürdürünce ona gelişigüzel Frankland’ın kafatasının hangi tipe ait olduğunu sordum ve yolculuğumuzun geri kalanında kafatası biliminden başka bir şey duymadım. Yıllarca Sherlock Holmes’le boşuna yaşamadım.

Bu fırtınalı ve hüzünlü günde kaydetmem gereken tek bir olay daha var. Bu da biraz önce Barrymore’la yaptığım ve sırası geldiğinde oynayabileceğim güçlü bir koz daha veren konuşma.

Mortimer akşam yemeğine kalmıştı; yemekten sonra baronetle écarté oynadılar. Kâhya kahvemi kütüphaneye getirdi ve ben de fırsattan yararlanıp ona birkaç soru sordum.

“Eee,” dedim, “o kıymetli akrabanız gitti mi, yoksa hâlâ orada bir yerde mi saklanıyor?”

“Bilmiyorum efendim. Gitmiş olması için Tanrı’ya dua ediyorum, çünkü buraya beladan başka bir şey getirmedi! Ona son yiyecek bıraktığımdan beri haber almadım, o da üç gün önceydi.”

“O zaman onu gördünüz mü?”

“Hayır efendim, ama oradan bir daha geçtiğimde yiyecek yoktu.”

“O hâlde kesinlikle oradaydı?”

“İnsan öyle düşünür efendim, yiyeceği öteki adam almadıysa tabii.”

Kahve fincanım dudaklarımla masa arasında yarı yolda kalmış, Barrymore’a baktım.

“Demek başka bir adam olduğunu biliyorsunuz?”

“Evet efendim; bataklıkta başka bir adam daha var.”

“Onu gördünüz mü?”

“Hayır efendim.”

“O hâlde onu nereden biliyorsunuz?”

“Selden bana ondan söz etti efendim, bir hafta ya da daha fazla önce. O da saklanıyor, ama anlayabildiğim kadarıyla mahkûm değil. Bu hoşuma gitmiyor Dr. Watson; size açıkça söylüyorum efendim, hoşuma gitmiyor.” Birden ateşli bir içtenlikle konuşmuştu.

“Şimdi beni dinleyin Barrymore! Bu meselede efendinizin çıkarından başka hiçbir çıkarım yok. Buraya ona yardım etmekten başka hiçbir amaçla gelmedim. Bana açıkça söyleyin, hoşunuza gitmeyen nedir?”

Barrymore bir an duraksadı; sanki bu patlamasından pişman olmuş ya da kendi duygularını sözcüklerle ifade etmekte zorlanıyormuş gibi.

“Bütün bu olup bitenler efendim,” diye haykırdı sonunda, elini yağmurun kamçıladığı, bataklığa bakan pencereye doğru sallayarak. “Bir yerlerde bir hile var ve kara bir alçaklık hazırlanıyor; buna yemin ederim! Sir Henry’yi Londra’ya dönerken görmekten çok mutlu olurdum efendim!”

“Ama sizi korkutan nedir?”

“Sir Charles’ın ölümüne bakın! Sorgu hâkimi ne derse desin, o yeterince kötüydü. Geceleri bataklıktaki seslere bakın. Para verseniz güneş battıktan sonra oradan geçecek tek adam yoktur. Şu orada saklanıp gözetleyen, bekleyen yabancıya bakın! Neyi bekliyor? Bu ne demek? Baskerville adını taşıyan hiç kimse için iyiye işaret değil; Sir Henry’nin yeni hizmetkârlarının konağı devralmaya hazır olduğu gün bütün bunlardan kurtulursam çok mutlu olacağım.”

“Ama şu yabancı hakkında,” dedim. “Bana onun hakkında bir şey söyleyebilir misiniz? Selden ne dedi? Nerede saklandığını ya da ne yaptığını öğrenmiş mi?”

“Onu bir iki kez görmüş, ama sinsi biriymiş, hiçbir şey belli etmiyormuş. Önce polis olduğunu düşünmüş, ama çok geçmeden kendine ait bir işi olduğunu anlamış. Görebildiği kadarıyla bir tür beyefendiymiş, ama ne yaptığını anlayamamış.”

“Peki nerede yaşadığını söyledi?”

“Yamaçtaki eski evlerin arasında; eski insanların yaşadığı taş kulübelerde.”

“Peki ya yiyeceği?”

“Selden, onun için çalışan ve ihtiyacı olan her şeyi getiren bir oğlanı olduğunu öğrenmiş. Sanırım istediklerini Coombe Tracey’den alıyor.”

“Pekâlâ Barrymore. Bunu başka bir zaman daha ayrıntılı konuşuruz.” Kâhya gidince kara pencereye yürüdüm ve buğulu bir camdan sürüklenen bulutlara ve rüzgârın savurduğu ağaçların sallanan hatlarına baktım. İçeride bile vahşi bir gece bu; bataklıktaki bir taş kulübede nasıl olmalı kim bilir. Bir adamı böyle bir zamanda böyle bir yerde saklanmaya iten nasıl bir nefret tutkusu olabilir! Böyle bir çileyi gerektiren nasıl derin ve ciddi bir amacı olabilir! Orada, bataklıktaki o kulübede, beni bunca üzen sorunun tam merkezi yatıyor gibi. Yemin ederim, gizemin kalbine ulaşmak için insanın yapabileceği her şeyi yapmadan bir gün daha geçmeyecek.$kitap$, 1524) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 10, $kitap$11. Tepedeki Adam$kitap$, $kitap$Bir önceki bölümü oluşturan özel günlüğümden alıntı, anlatımımı bu tuhaf olayların korkunç sonlarına doğru hızla ilerlemeye başladığı on sekiz Ekim’e kadar getirdi. Sonraki birkaç günün olayları hafızama silinmez biçimde kazınmıştır; onları o sırada tuttuğum notlara başvurmadan anlatabilirim. Anlatıma, çok önemli iki gerçeği saptadığım günü izleyen günden başlıyorum: Birincisi, Coombe Tracey’den Bayan Laura Lyons’ın Sir Charles Baskerville’e yazmış ve onunla, onun öldüğü yerde ve saatte buluşmak üzere randevulaşmış olması; ikincisi de bataklıkta saklanan adamın yamaçtaki taş kulübelerin arasında bulunabileceği. Elimde bu iki gerçek varken, bu karanlık noktalara biraz daha ışık tutamazsam ya zekâmın ya da cesaretimin eksik olduğunu hissediyordum.

Önceki akşam baronete Bayan Lyons hakkında öğrendiklerimi anlatma fırsatım olmamıştı, çünkü Dr. Mortimer çok geç saatlere kadar onunla kâğıt oynamıştı. Ama kahvaltıda ona keşfimi anlattım ve benimle Coombe Tracey’ye gelmek isteyip istemediğini sordum. Önce gelmeye çok hevesliydi, ama düşününce ikimize de yalnız gidersem sonuçların daha iyi olabileceği geldi. Ziyareti ne kadar resmî yaparsak o kadar az bilgi alabilirdik. Bu yüzden, vicdanım biraz sızlamadan değil, Sir Henry’yi geride bıraktım ve yeni arayışıma doğru arabayla yola çıktım.

Coombe Tracey’ye varınca Perkins’e atları ahıra koymasını söyledim ve sorgulamaya geldiğim hanımı sordum. Odalarını bulmakta hiç zorlanmadım; şehrin merkezindeydi ve iyi döşenmişti. Bir hizmetçi beni teklifsizce içeri aldı; oturma odasına girdiğimde bir Remington daktilonun önünde oturan bir hanım, hoş bir karşılama gülümsemesiyle ayağa fırladı. Ama bir yabancı olduğumu görünce yüzü düştü; yeniden oturdu ve ziyaretimin amacını sordu.

Bayan Lyons’ın bıraktığı ilk izlenim son derece güzel olduğuydu. Gözleri ve saçları aynı koyu ela renkteydi; yanakları epey çilli olsa da esmerlere özgü o nefis canlılıkla, sarı gülün kalbinde gizlenen o zarif pembeyle kızarmıştı. Tekrar ediyorum, ilk izlenim hayranlıktı. Ama ikincisi eleştiriydi. Yüzünde belli belirsiz bir yanlışlık vardı; ifadesinde bir kabalık, belki gözlerinde bir sertlik, dudaklarında kusursuz güzelliğini bozan bir gevşeklik. Ama bunlar elbette sonradan akla gelen düşünceler. O anda yalnızca çok güzel bir kadının karşısında olduğumun ve onun da bana ziyaretimin nedenlerini sorduğunun farkındaydım. Görevimin ne kadar nazik olduğunu o ana kadar tam anlamamıştım.

“Babanızı tanıma zevkine sahibim,” dedim.

Beceriksizce bir girişti ve hanım bunu bana hissettirdi. “Babamla benim aramda ortak hiçbir şey yok,” dedi. “Ona hiçbir şey borçlu değilim; onun dostları da benim dostlarım değil. Merhum Sir Charles Baskerville ve başka bazı iyi kalpli insanlar olmasaydı, babamın umursadığı kadarıyla açlıktan ölebilirdim.”

“Sizi görmeye merhum Sir Charles Baskerville yüzünden geldim.”

Hanımın yüzündeki çiller birden belirginleşti.

“Size onun hakkında ne anlatabilirim?” diye sordu; parmakları daktilosunun tuşlarında sinirli sinirli geziniyordu.

“Onu tanıyordunuz, değil mi?”

“Onun iyiliğine çok şey borçlu olduğumu zaten söyledim. Kendi geçimimi sağlayabiliyorsam, bu büyük ölçüde onun bahtsız durumuma gösterdiği ilgi sayesindedir.”

“Onunla yazışır mıydınız?”

Hanım ela gözlerinde öfkeli bir parıltıyla hızla başını kaldırdı.

“Bu soruların amacı ne?” diye sordu sertçe.

“Amaç, kamuoyunda bir skandalı önlemek. Meselenin kontrolümüzün dışına çıkmasındansa bu soruları burada sormam daha iyi.”

Sustu; yüzü hâlâ çok solgundu. Sonunda tavrında umursamaz ve meydan okuyan bir şeyle başını kaldırdı.

“Peki, cevap vereceğim,” dedi. “Sorularınız neler?”

“Sir Charles’la yazışır mıydınız?”

“İnceliğine ve cömertliğine teşekkür etmek için ona bir iki kez yazdığım kesin.”

“O mektupların tarihleri sizde var mı?”

“Hayır.”

“Onunla hiç buluştunuz mu?”

“Evet, bir iki kez, Coombe Tracey’ye geldiğinde. Çok içine kapanık bir adamdı ve iyiliği gizlice yapmayı tercih ederdi.”

“Ama onu bu kadar seyrek görüp ona bu kadar seyrek yazdıysanız, söylediğiniz gibi size yardım edebilecek kadar işlerinizi nereden biliyordu?”

Bu güçlüğü büyük bir hazırcevaplıkla karşıladı.

“Acıklı hikâyemi bilen ve bana yardım etmek için birleşen birkaç beyefendi vardı. Biri, Sir Charles’ın komşusu ve yakın dostu Bay Stapleton’dı. Son derece nazikti; Sir Charles da benim durumumu onun aracılığıyla öğrendi.”

Sir Charles Baskerville’in birkaç kez Stapleton’ı yardımlarının dağıtıcısı yaptığını zaten biliyordum; dolayısıyla hanımın ifadesi doğruluk izi taşıyordu.

“Sir Charles’a hiç sizinle buluşmasını isteyen bir mektup yazdınız mı?” diye devam ettim.

Bayan Lyons yeniden öfkeyle kızardı. “Doğrusu efendim, bu çok tuhaf bir soru.”

“Üzgünüm hanımefendi, ama tekrarlamak zorundayım.”

“O hâlde cevap veriyorum: kesinlikle hayır.”

“Sir Charles’ın öldüğü gün bile mi?”

Kızarıklık bir anda kayboldu ve karşımda ölü gibi bir yüz belirdi. Kuru dudakları, duymaktan çok gördüğüm “Hayır”ı söyleyemedi.

“Hafızanız sizi yanıltıyor olmalı,” dedim. “Mektubunuzdan bir bölüm bile aktarabilirim. Şöyle diyordu: ‘Lütfen, lütfen, bir beyefendi olarak bu mektubu yakın ve saat onda kapıda olun.’”

Bayıldığını sandım, ama olağanüstü bir çabayla kendini toparladı.

“Dünyada beyefendi diye bir şey yok mu?” diye soludu.

“Sir Charles’a haksızlık ediyorsunuz. Mektubu yaktı. Ama bazen bir mektup yanmış olsa bile okunabilir. Onu yazdığınızı şimdi kabul ediyor musunuz?”

“Evet, yazdım,” diye haykırdı, ruhunu bir söz seli hâlinde dökerek. “Evet, yazdım. Neden inkâr edeyim? Ondan utanmam için hiçbir nedenim yok. Bana yardım etmesini istiyordum. Onunla görüşebilirsem yardımını kazanabileceğime inanıyordum, bu yüzden benimle buluşmasını istedim.”

“Ama neden böyle bir saatte?”

“Çünkü ertesi gün Londra’ya gideceğini ve aylarca uzakta kalabileceğini daha yeni öğrenmiştim. Oraya daha erken gidememem için nedenler vardı.”

“Ama neden eve bir ziyaret yerine bahçede bir randevu?”

“Bir kadının o saatte bekâr bir adamın evine yalnız gidebileceğini mi düşünüyorsunuz?”

“Peki oraya gittiğinizde ne oldu?”

“Hiç gitmedim.”

“Bayan Lyons!”

“Hayır, size kutsal saydığım her şey üzerine yemin ederim. Hiç gitmedim. Gitmemi engelleyen bir şey araya girdi.”

“Neydi o?”

“O özel bir mesele. Söyleyemem.”

“O hâlde Sir Charles’la onun öldüğü saatte ve yerde randevulaştığınızı kabul ediyor, ama randevuya gittiğinizi inkâr ediyorsunuz.”

“Gerçek bu.”

Onu tekrar tekrar çapraz sorguya çektim, ama bu noktanın ötesine hiçbir zaman geçemedim.

“Bayan Lyons,” dedim, bu uzun ve sonuçsuz görüşmeden sonra ayağa kalkarken, “bildiğiniz her şeyi tamamen açık yüreklilikle anlatmayarak çok büyük bir sorumluluk alıyor ve kendinizi çok yanlış bir duruma sokuyorsunuz. Polisin yardımına başvurmak zorunda kalırsam ne kadar ciddi biçimde suç altında kaldığınızı göreceksiniz. Durumunuz masumsa, neden ilk başta o tarihte Sir Charles’a yazdığınızı inkâr ettiniz?”

“Çünkü bundan yanlış bir sonuç çıkarılabileceğinden ve kendimi bir skandalın içinde bulabileceğimden korktum.”

“Peki Sir Charles’ın mektubunuzu yok etmesi için neden bu kadar ısrar ettiniz?”

“Mektubu okuduysanız bilirsiniz.”

“Mektubun tamamını okuduğumu söylemedim.”

“Bir kısmını aktardınız.”

“Dipnotu aktardım. Dediğim gibi mektup yakılmıştı ve tamamı okunamıyordu. Size bir kez daha soruyorum: Sir Charles’ın öldüğü gün aldığı bu mektubu yok etmesi için neden bu kadar ısrar ettiniz?”

“Mesele çok özel.”

“Kamuya açık bir soruşturmadan kaçınmanız için bir neden daha.”

“O hâlde söyleyeceğim. Bahtsız hikâyem hakkında bir şey duyduysanız düşüncesizce bir evlilik yaptığımı ve pişman olmak için nedenlerim olduğunu bilirsiniz.”

“O kadarını duydum.”

“Hayatım, nefret ettiğim bir kocanın aralıksız zulmüyle geçti. Kanun onun tarafında ve her gün beni onunla yaşamaya zorlayabileceği ihtimaliyle karşı karşıyayım. Sir Charles’a bu mektubu yazdığım sırada, belirli masraflar karşılanabilirse özgürlüğümü yeniden kazanma ihtimalim olduğunu öğrenmiştim. Bu benim için her şey demekti: huzur, mutluluk, kendime saygı; her şey. Sir Charles’ın cömertliğini biliyordum ve hikâyeyi benim ağzımdan duyarsa bana yardım edeceğini düşündüm.”

“O hâlde nasıl oldu da gitmediniz?”

“Çünkü arada başka bir kaynaktan yardım aldım.”

“Peki neden Sir Charles’a yazıp bunu açıklamadınız?”

“Ertesi sabah ölüm haberini gazetede görmeseydim öyle yapacaktım.”

Kadının hikâyesi tutarlıydı ve bütün sorularım onu sarsamadı. Bunu ancak gerçekten de trajedi sırasında ya da o sıralarda kocasına karşı boşanma davası açıp açmadığını öğrenerek doğrulayabilirdim.

Gerçekten Baskerville Konağı’na gittiyse gitmediğini söylemeye cesaret etmesi pek olası değildi; çünkü onu oraya götürmek için bir araba gerekirdi ve sabahın erken saatlerine kadar Coombe Tracey’ye dönemezdi. Böyle bir gezinti gizli tutulamazdı. Dolayısıyla büyük ihtimalle doğruyu, ya da en azından doğrunun bir kısmını söylüyordu. Şaşkın ve cesareti kırılmış hâlde ayrıldım. Görevimin hedefine ulaşmaya çalıştığım her yolun önüne örülmüş gibi görünen o kör duvara bir kez daha çarpmıştım. Yine de hanımın yüzünü ve tavrını düşündükçe benden bir şey saklandığını daha çok hissediyordum. Neden bu kadar sarardı? Neden her itirafa, kendisinden zorla alınana kadar direndi? Trajedi sırasında neden bu kadar ketum davrandı? Bütün bunların açıklaması kesinlikle bana inandırmak istediği kadar masum olamazdı. Şimdilik o yönde daha fazla ilerleyemezdim; bataklıktaki taş kulübelerin arasında aranacak olan öteki ipucuna dönmeliydim.

O da son derece belirsiz bir yöndü. Geri dönerken tepe tepe ardına eski insanların izlerini taşıdığını görünce bunu fark ettim. Barrymore’un tek ipucu, yabancının bu terk edilmiş kulübelerden birinde yaşadığıydı; bataklığın boyu ve eni boyunca da bunlardan yüzlercesi dağılmış durumda. Ama bana rehberlik edecek kendi deneyimim vardı, çünkü adamın kendisini Kara Tepe’nin doruğunda dururken görmüştüm. Aramamın merkezi orası olmalıydı. Oradan başlayarak doğrusuna rastlayana kadar bataklıktaki her kulübeyi araştıracaktım. Adam içindeyse kim olduğunu ve bizi neden bu kadar uzun süredir izlediğini, gerekirse tabancamın namlusu önünde, kendi ağzından öğrenecektim. Regent Street’in kalabalığında elimizden kayıp gidebilirdi, ama ıssız bataklıkta bunu yapmak ona zor gelecekti. Öte yandan kulübeyi bulursam ve sakini içinde olmazsa, nöbet ne kadar uzun sürerse sürsün o dönene kadar orada kalmalıydım. Holmes onu Londra’da kaçırmıştı. Ustamın başaramadığı yerde onu kıstırabilirsem bu benim için gerçek bir zafer olurdu.

Bu soruşturmada şans tekrar tekrar aleyhimize dönmüştü, ama şimdi nihayet yardımıma koştu. İyi talihin habercisi de, yol boyunca ilerlediğim ana yola açılan bahçesinin kapısı önünde kır favorili ve kırmızı yüzlü hâlde duran Bay Frankland’dan başkası değildi.

“İyi günler Dr. Watson,” diye bağırdı alışılmadık bir neşeyle. “Atlarınızı gerçekten biraz dinlendirip bir kadeh şarap içmeye ve beni tebrik etmeye gelmelisiniz.”

Kızına nasıl davrandığını duyduktan sonra ona karşı duygularım dostça olmaktan çok uzaktı; ama Perkins’i ve arabayı eve göndermek istiyordum ve bu iyi bir fırsattı. Arabadan indim ve Sir Henry’ye akşam yemeğine yetişecek şekilde yürüyerek geleceğimi bildirdim. Sonra Frankland’ı yemek odasına kadar izledim.

“Benim için büyük bir gün efendim; hayatımın en önemli günlerinden biri,” diye haykırdı, kıkırdayıp durarak. “Çifte zafer kazandım. Bu yörede kanunun kanun olduğunu ve burada ona başvurmaktan korkmayan bir adam olduğunu onlara öğreteceğim. İhtiyar Middleton’ın parkının tam ortasından, efendim, kendi ön kapısının yüz metre yakınından, dosdoğru geçen bir geçiş hakkı elde ettim. Buna ne dersiniz? Bu kodamanlara halkın haklarını çiğneyemeyeceklerini öğreteceğiz, Allah kahretsin onları! Fernworthy’lilerin piknik yaptığı koruyu da kapattım. Bu Allah’ın belası insanlar mülkiyet hakkı diye bir şey olmadığını, kâğıtları ve şişeleriyle istedikleri yere doluşabileceklerini sanıyorlar. İki dava da karara bağlandı Dr. Watson, ikisi de benim lehime. Sir John Morland’ı kendi tavşan arazisinde avlandığı için izinsiz girmekten mahkûm ettirdiğimden beri böyle bir gün yaşamadım.”

“Bunu nasıl başardınız Allah aşkına?”

“Kitaplara bakın efendim. Okumaya değer: Frankland Morland’a Karşı, Kraliçe’nin Mahkemesi. Bana iki yüz sterline mal oldu, ama kararımı aldım.”

“Bunun size bir yararı oldu mu?”

“Hiç efendim, hiç. Gururla söylerim ki bu işte hiçbir çıkarım yoktu. Tamamen kamu görevi duygusuyla hareket ediyorum. Örneğin Fernworthy halkının bu gece kuklamı yakacağından hiç şüphem yok. Geçen sefer bunu yaptıklarında polise bu yüz kızartıcı gösterileri durdurmaları gerektiğini söyledim. Kontluk Jandarması rezil bir durumda efendim ve bana hakkım olan korumayı sağlamadı. Frankland Kraliçe’ye Karşı davası meseleyi kamuoyunun dikkatine sunacak. Onlara bana böyle davrandıkları için pişman olacaklarını söyledim; sözlerim şimdiden doğru çıktı bile.”

“Nasıl yani?” diye sordum.

İhtiyar adam çok bilmiş bir ifade takındı. “Çünkü onlara bilmek için can attıkları şeyi söyleyebilirim; ama hiçbir şey beni o alçaklara herhangi bir biçimde yardım etmeye ikna edemez.”

Dedikodusundan kurtulmak için bir bahane arıyordum, ama şimdi daha fazlasını duymak istemeye başladım. Bu yaşlı günahkârın aksi yapısını, güçlü bir ilgi belirtisinin onun sır vermesini durdurmanın en kesin yolu olduğunu anlayacak kadar görmüştüm.

“Kuşkusuz bir kaçak avcılık vakasıdır?” dedim kayıtsız bir tavırla.

“Ha ha, evlat, bundan çok daha önemli bir mesele! Bataklıktaki mahkûma ne dersiniz?”

Gözlerimi açtım. “Onun nerede olduğunu bildiğinizi söylemek istemiyorsunuz herhâlde?” dedim.

“Tam olarak nerede olduğunu bilmeyebilirim, ama polisin onu yakalamasına yardım edebileceğimden oldukça eminim. O adamı yakalamanın yolunun yiyeceğini nereden aldığını bulup izini oradan sürmek olduğu hiç aklınıza gelmedi mi?”

Gerçeğe rahatsız edici biçimde yaklaşıyor gibiydi. “Kuşkusuz,” dedim, “ama onun bataklıkta bir yerde olduğunu nereden biliyorsunuz?”

“Biliyorum, çünkü ona yiyeceğini götüren ulağı kendi gözlerimle gördüm.”

Barrymore için yüreğim burkuldu. Bu kinci, ihtiyar işgüzarın eline düşmek ciddi bir şeydi. Ama sonraki sözü içimi rahatlattı.

“Yiyeceğinin ona bir çocuk tarafından götürüldüğünü duyunca şaşıracaksınız. Onu her gün çatıdaki teleskopumla görüyorum. Aynı saatte aynı patikadan geçiyor; mahkûmdan başka kime gidiyor olabilir ki?”

İşte gerçek şans! Yine de bütün ilgi belirtilerini bastırdım. Bir çocuk! Barrymore, meçhul adamımıza bir oğlanın erzak taşıdığını söylemişti. Frankland’ın rastladığı iz mahkûmunki değil, onunkiydi. Bilgisini alabilirsem beni uzun ve yorucu bir aramadan kurtarabilirdi. Ama inanmazlık ve kayıtsızlık açıkça en güçlü kozlarımdı.

“Bence bunun, babasının yemeğini götüren bataklık çobanlarından birinin oğlu olması çok daha olası.”

En ufak bir karşı çıkma belirtisi bu yaşlı zorbadan ateş çıkardı. Gözleri bana kinle baktı ve kır favorileri kızgın bir kedininkiler gibi dikildi.

“Öyle mi efendim!” dedi, uçsuz bucaksız bataklığı işaret ederek. “Şuradaki Kara Tepe’yi görüyor musunuz? Peki, onun ötesindeki, üzerinde dikenli çalı olan alçak tepeyi görüyor musunuz? Bütün bataklığın en taşlık yeri orası. Bir çobanın konaklayacağı bir yer mi orası? Öneriniz son derece saçma efendim.”

Bütün gerçekleri bilmeden konuştuğumu uysalca söyledim. Boyun eğişim onu memnun etti ve daha fazla sır vermesine yol açtı.

“Emin olabilirsiniz efendim, bir görüşe varmadan önce çok sağlam gerekçelerim olur. Oğlanı bohçasıyla tekrar tekrar gördüm. Her gün, bazen de günde iki kez... ama bir saniye Dr. Watson. Gözlerim beni aldatıyor mu, yoksa şu anda o yamaçta bir şey mi hareket ediyor?”

Birkaç mil uzaktaydı, ama donuk yeşil ve gri fonun üzerinde küçük, kara bir noktayı açıkça görebiliyordum.

“Gelin efendim, gelin!” diye bağırdı Frankland, merdivenlerden yukarı koşarak. “Kendi gözlerinizle görür, kendiniz karar verirsiniz.”

Üç ayaklı bir sehpaya monte edilmiş heybetli bir alet olan teleskop, evin düz kurşun kaplı çatısında duruyordu. Frankland gözünü ona dayadı ve bir memnuniyet çığlığı attı.

“Çabuk Dr. Watson, çabuk, tepeyi aşmadan!”

İşte oradaydı, gerçekten de: omzunda küçük bir bohçayla yokuşu ağır ağır tırmanan küçük bir afacan. Tepeye vardığında o pejmürde, hantal siluetin bir an soğuk mavi göğe karşı belirdiğini gördüm. Takip edilmekten korkan biri gibi sinsi ve gizli bir tavırla etrafına baktı. Sonra tepenin ardında kayboldu.

“Ee! Haklı mıyım?”

“Kesinlikle, gizli bir işi varmış gibi görünen bir oğlan var.”

“Ve bu işin ne olduğunu bir kontluk jandarması bile tahmin edebilir. Ama benden tek kelime alamayacaklar; sizi de sır tutmaya mecbur ediyorum Dr. Watson. Tek kelime yok! Anladınız mı!”

“Nasıl isterseniz.”

“Bana utanç verici davrandılar; utanç verici. Frankland Kraliçe’ye Karşı davasında gerçekler ortaya çıktığında, bütün ülkeden bir öfke dalgası geçeceğini düşünmeye cüret ediyorum. Hiçbir şey beni polise herhangi bir biçimde yardım etmeye ikna edemez. Onlar umursamazdı ya, o alçakların kazıkta yaktığı benim kuklam değil de ben olabilirdim. Gitmiyorsunuz herhâlde! Bu büyük olayın şerefine sürahiyi boşaltmama yardım edeceksiniz!”

Ama bütün ısrarlarına direndim ve benimle eve kadar yürüme niyetinden onu vazgeçirmeyi başardım. Gözü üzerimde olduğu sürece yoldan gittim, sonra bataklığa saptım ve oğlanın arkasında kaybolduğu taşlık tepeye yöneldim. Her şey benim lehime işliyordu ve talihin önüme attığı fırsatı enerji ya da sebat eksikliği yüzünden kaçırmayacağıma yemin ettim.

Tepenin doruğuna vardığımda güneş batmak üzereydi; altımdaki uzun yamaçların bir yanı altın sarısı yeşil, öbür yanı gri gölgeydi. En uzak ufuk çizgisinin üzerine alçak bir pus çökmüştü; içinden Belliver’ın ve Vixen Tor’un fantastik biçimleri yükseliyordu. Geniş düzlükte ne bir ses ne de bir hareket vardı. Büyük, gri bir kuş, bir martı ya da bir çulluk, mavi göklerde süzülüyordu. Göğün kocaman kemeriyle altındaki çöl arasındaki tek canlılar o ve bendik sanki. Çorak manzara, yalnızlık duygusu ve görevimin gizemi ve aciliyeti yüreğime bir ürperti saldı. Oğlan hiçbir yerde görünmüyordu. Ama aşağıda, tepelerin bir yarığında eski taş kulübelerden oluşan bir halka vardı; ortalarında da hava koşullarına karşı siper olacak kadar çatısı kalmış bir tane. Onu görünce yüreğim yerinden oynadı. Yabancının saklandığı in burası olmalıydı. Nihayet ayağım onun saklandığı yerin eşiğindeydi; sırrı elimin altındaydı.

Kulübeye, Stapleton’ın ağını hazır tutarak konmuş bir kelebeğe yaklaştığı zamanki kadar temkinli yürüyerek yaklaşırken buranın gerçekten de barınak olarak kullanıldığından emin oldum. Kaya parçalarının arasında belli belirsiz bir patika, kapı işlevi gören harap açıklığa götürüyordu. İçerisi sessizdi. Meçhul adam orada saklanıyor olabilirdi, ya da bataklıkta dolaşıyor olabilirdi. Macera duygusuyla sinirlerim gerildi. Sigaramı atarak elimi tabancamın kabzasına kapattım ve hızla kapıya yürüyerek içeri baktım. Kulübe boştu.

Ama yanlış bir ize rastlamadığıma dair bol işaret vardı. Adamın yaşadığı yer kesinlikle burasıydı. Bir zamanlar Cilalı Taş Devri insanının uyuduğu o taş levhanın üzerinde bir yağmurluğa sarılmış birkaç battaniye duruyordu. Kaba bir ocakta bir ateşin külleri yığılmıştı. Yanında birkaç yemek kabı ve yarısı suyla dolu bir kova duruyordu. Bir yığın boş konserve kutusu yerin bir süredir kullanıldığını gösteriyordu; gözlerim o benekli ışığa alışınca köşede bir maşrapa ve yarısı dolu bir içki şişesi gördüm. Kulübenin ortasında düz bir taş masa işlevi görüyordu ve üzerinde küçük bir bez bohça duruyordu; kuşkusuz teleskoptan oğlanın omzunda gördüğüm bohçanın aynısı. İçinde bir somun ekmek, bir kutu dil konservesi ve iki kutu şeftali konservesi vardı. İnceledikten sonra onu yeniden yerine koyarken altında üzerinde yazı olan bir kâğıt parçası görünce yüreğim hopladı. Kâğıdı kaldırdım ve kurşun kalemle kabaca karalanmış şu satırı okudum: “Dr. Watson Coombe Tracey’ye gitti.”

Bir dakika boyunca kâğıt elimde, bu kısa mesajın anlamını düşünerek orada durdum. Demek bu gizli adam Sir Henry’yi değil beni izliyordu. Beni kendisi izlememişti, ama izime bir ajan, belki de o oğlanı, takmıştı ve bu onun raporuydu. Belki de bataklığa geldiğimden beri gözlenip rapor edilmemiş tek bir adım atmamıştım. Her zaman bu görünmeyen güç duygusu vardı; sonsuz bir ustalık ve incelikle çevremize örülmüş, bizi o kadar hafifçe tutan ince bir ağ ki insan ancak doruk noktasındaki bir anda onun ağlarına gerçekten dolanmış olduğunu fark ediyordu.

Bir rapor varsa başkaları da olabilirdi; bu yüzden onları bulmak için kulübenin içine göz gezdirdim. Ama öyle bir şeyin hiçbir izi yoktu; bu tuhaf yerde yaşayan adamın karakterini ya da niyetlerini gösterebilecek hiçbir işaret de bulamadım; yalnızca Spartalı gibi sade alışkanlıkları olduğu ve hayatın konforunu pek umursamadığı belliydi. Şiddetli yağmurları düşünüp açık çatıya bakınca, onu bu konuksever olmayan barınakta tutan amacın ne kadar güçlü ve sarsılmaz olması gerektiğini anladım. Bizim kötü niyetli düşmanımız mıydı, yoksa tesadüfen koruyucu meleğimiz mi? Bunu öğrenmeden kulübeden ayrılmayacağıma yemin ettim.

Dışarıda güneş iyice alçalıyordu ve batı al ve altın renklerle alev alev yanıyordu. Işığı, büyük Grimpen Batağı’nın ortasındaki uzak su birikintilerinden kızıl lekeler hâlinde geri yansıyordu. Orada Baskerville Konağı’nın iki kulesi, orada da Grimpen köyünü belirten uzak, bulanık bir duman vardı. İkisinin arasında, tepenin arkasında, Stapleton’ların evi duruyordu. Altın akşam ışığında her şey tatlı, olgun ve huzurluydu; yine de onlara bakarken ruhum doğanın huzurundan hiç pay almıyor, her an daha da yaklaşan o görüşmenin belirsizliği ve dehşetiyle titriyordu. Gergin sinirlerle ama kararlı bir amaçla kulübenin karanlık bir köşesine oturdum ve sakininin gelişini kasvetli bir sabırla bekledim.

Ve sonunda onu duydum. Uzaktan bir botun bir taşa çarptığı keskin bir tıkırtı geldi. Sonra bir tane daha, bir tane daha; giderek yaklaşıyordu. En karanlık köşeye çekildim ve yabancıyı bir parça görme fırsatı bulana kadar kendimi belli etmemeye kararlı hâlde cebimdeki tabancanın horozunu kaldırdım. Uzun bir duraklama oldu; durduğu anlaşılıyordu. Sonra ayak sesleri bir kez daha yaklaştı ve kulübenin açıklığına bir gölge düştü.

“Güzel bir akşam sevgili Watson,” dedi çok iyi tanıdığım bir ses. “Bence dışarıda içeriden daha rahat edersin.”$kitap$, 1937) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 11, $kitap$12. Bataklıkta Ölüm$kitap$, $kitap$Bir iki an kulaklarıma inanamadan, nefesim kesilmiş hâlde oturdum. Sonra duyularım ve sesim geri geldi; ezici bir sorumluluk yükü bir anda ruhumdan kalkmış gibiydi. O soğuk, keskin, alaycı ses bütün dünyada yalnızca tek bir adama ait olabilirdi.

“Holmes!” diye haykırdım. “Holmes!”

“Dışarı çık,” dedi, “ve lütfen tabancaya dikkat et.”

Kaba lentonun altından eğilerek çıktım ve o oradaydı; dışarıda bir taşın üzerinde oturuyordu, gri gözleri şaşkın yüzüme düşerken eğlenceyle dans ediyordu. Zayıflamış ve yıpranmıştı, ama zinde ve tetikteydi; keskin yüzü güneşten bronzlaşmış, rüzgârdan sertleşmişti. Tüvit takımı ve kumaş kasketiyle bataklıktaki herhangi bir gezgine benziyordu; onun özelliklerinden biri olan o kedi gibi temizlik merakıyla, çenesinin Baker Street’teymiş gibi pürüzsüz, gömleğinin de kusursuz olmasını sağlamayı başarmıştı.

“Hayatımda birini gördüğüme bu kadar sevinmedim,” dedim, elini sıkarken.

“Ya da bu kadar şaşırmadın, ha?”

“Doğrusu itiraf etmeliyim.”

“Seni temin ederim şaşkınlık yalnızca bir tarafta değildi. Kapıya yirmi adım yaklaşana kadar ara sıra kullandığım sığınağımı bulduğundan, hele içinde olduğundan hiç haberim yoktu.”

“Ayak izimden, sanırım?”

“Hayır Watson, korkarım dünyadaki bütün ayak izlerinin arasında seninkini tanımayı üstlenemem. Beni ciddi olarak aldatmak istiyorsan tütüncünü değiştirmelisin; çünkü üzerinde Bradley, Oxford Street yazan bir sigara izmariti gördüğümde dostum Watson’ın yakınlarda olduğunu anlarım. Şurada, patikanın yanında görürsün. Kuşkusuz onu, boş kulübeye daldığın o büyük anda yere attın.”

“Aynen.”

“Ben de öyle düşündüm; senin hayranlık uyandıran inadını bildiğim için, elinin altında bir silahla pusuya yatıp sakinin dönmesini beklediğinden emindim. Demek gerçekten suçlunun ben olduğumu düşündün?”

“Kim olduğunu bilmiyordum, ama öğrenmeye kararlıydım.”

“Mükemmel Watson! Peki yerimi nasıl belirledin? Belki mahkûm avının olduğu gece, ayın arkamdan doğmasına izin verecek kadar tedbirsiz davrandığımda beni gördün?”

“Evet, o zaman gördüm.”

“Ve kuşkusuz buna gelene kadar bütün kulübeleri aradın?”

“Hayır, oğlan görülmüştü; bu da nereye bakacağım konusunda bana yol gösterdi.”

“Teleskoplu yaşlı beyefendi, kuşkusuz. Merceğin üzerinde parlayan ışığı ilk gördüğümde anlayamamıştım.” Kalktı ve kulübenin içine göz attı. “Ha, Cartwright’ın biraz erzak getirdiğini görüyorum. Bu kâğıt ne? Demek Coombe Tracey’ye gittin, ha?”

“Evet.”

“Bayan Laura Lyons’ı görmeye mi?”

“Aynen.”

“Aferin! Araştırmalarımız belli ki paralel yollarda ilerliyor; sonuçlarımızı birleştirince vaka hakkında epey eksiksiz bir bilgiye sahip olacağımızı umuyorum.”

“Burada olmana yürekten seviniyorum, çünkü gerçekten de hem sorumluluk hem de gizem sinirlerimi fazlasıyla zorlamaya başlamıştı. Ama Allah aşkına buraya nasıl geldin ve ne yapıyordun? Seni Baker Street’te o şantaj vakasıyla uğraşıyor sanıyordum.”

“Senin öyle düşünmeni istiyordum.”

“Demek beni kullanıyorsun ama bana güvenmiyorsun!” diye haykırdım biraz kırgınlıkla. “Bence senden daha iyisini hak etmiştim Holmes.”

“Azizim, başka pek çok vakada olduğu gibi bunda da bana paha biçilmez yardımların oldu; sana bir oyun oynamış gibi göründüysem beni bağışlamanı rica ederim. Doğrusu bunu kısmen senin iyiliğin için yaptım; buraya gelip meseleyi kendim incelememe yol açan da senin karşı karşıya olduğun tehlikeyi takdir etmemdi. Sir Henry’nin ve senin yanında olsaydım bakış açımın seninkiyle aynı olacağından eminim; üstelik orada bulunmam çok çetin rakiplerimizi tetikte olmaları için uyarırdı. Oysa şimdi, konakta yaşasaydım asla yapamayacağım şekilde etrafta dolaşabildim ve bu işte bilinmeyen bir etken olarak kaldım; kritik bir anda bütün ağırlığımı ortaya koymaya hazırım.”

“Ama beni neden karanlıkta bıraktın?”

“Senin bilmenin bize bir yararı olamazdı ve belki de benim ortaya çıkmama yol açabilirdi. Bana bir şey söylemek isterdin ya da iyi kalpliliğinden bana bir rahatlık getirmeye kalkardın ve böylece gereksiz bir risk alınmış olurdu. Cartwright’ı yanımda getirdim, ulak bürosundaki o ufaklığı hatırlarsın; benim basit ihtiyaçlarımla o ilgilendi: bir somun ekmek ve temiz bir yaka. İnsan başka ne ister ki? Bana çok çevik bir çift ayağın üzerinde fazladan bir çift göz sağladı; ikisi de paha biçilmezdi.”

“O hâlde bütün raporlarım boşa gitti!” Onları ne zahmetle ve ne gururla yazdığımı hatırlarken sesim titriyordu.

Holmes cebinden bir deste kâğıt çıkardı.

“İşte raporların azizim, hem de seni temin ederim, didik didik okunmuş. Çok iyi bir düzen kurdum; yolda yalnızca bir gün gecikiyorlar. Olağanüstü zor bir vakada gösterdiğin gayret ve zekâ için seni çok tebrik etmeliyim.”

Bana yapılan bu aldatmacadan hâlâ biraz kırgındım, ama Holmes’ün övgüsünün sıcaklığı öfkemi zihnimden kovdu. Yüreğimde de söylediklerinde haklı olduğunu ve onun bataklıkta olduğunu bilmememin amacımız için gerçekten en iyisi olduğunu hissettim.

“İşte böyle daha iyi,” dedi, yüzümden gölgenin kalktığını görünce. “Şimdi bana Bayan Laura Lyons’a yaptığın ziyaretin sonucunu anlat. Onu görmeye gittiğini tahmin etmek benim için zor olmadı, çünkü Coombe Tracey’de bu konuda bize yararlı olabilecek tek kişinin o olduğunu zaten biliyorum. Aslında bugün sen gitmeseydin büyük ihtimalle yarın ben giderdim.”

Güneş batmış ve alacakaranlık bataklığın üzerine çökmüştü. Hava soğumuştu ve ısınmak için kulübeye çekildik. Orada alacakaranlıkta birlikte otururken Holmes’e hanımla yaptığım konuşmayı anlattım. Öyle ilgilendi ki tatmin olana kadar bazı kısımları iki kez anlatmak zorunda kaldım.

“Bu çok önemli,” dedi ben bitirince. “Bu çok karmaşık işte kapatamadığım bir boşluğu dolduruyor. Belki biliyorsundur, bu hanımla şu Stapleton arasında yakın bir ilişki var.”

“Yakın bir ilişki olduğunu bilmiyordum.”

“Bu konuda hiçbir şüphe olamaz. Buluşuyorlar, yazışıyorlar, aralarında tam bir anlaşma var. Bu da elimize çok güçlü bir silah veriyor. Keşke onu karısını ondan koparmak için kullanabilsem...”

“Karısını mı?”

“Bana verdiğin her şeyin karşılığında sana şimdi biraz bilgi veriyorum. Burada Bayan Stapleton olarak tanınan hanım aslında onun karısı.”

“Aman Tanrım Holmes! Söylediğinden emin misin? Sir Henry’nin ona âşık olmasına nasıl izin verebildi?”

“Sir Henry’nin âşık olması Sir Henry dışında kimseye zarar veremezdi. Senin de gözlemlediğin gibi, Sir Henry’nin ona kur yapmaması için özellikle dikkat etti. Tekrar ediyorum, hanım onun kız kardeşi değil, karısı.”

“Ama neden bu kadar ince düşünülmüş bir aldatmaca?”

“Çünkü kadının özgür bir kadın kimliğiyle kendisine çok daha yararlı olacağını önceden gördü.”

Dile getirmediğim bütün içgüdülerim, belirsiz şüphelerim birden biçimlendi ve doğa bilimcinin üzerinde toplandı. Hasır şapkası ve kelebek ağıyla o duygusuz, renksiz adamda korkunç bir şey görür gibi oldum: sonsuz sabır ve kurnazlığa sahip, yüzü gülen ama yüreği katil bir yaratık.

“O hâlde düşmanımız o; Londra’da bizi izleyen o?”

“Ben bilmeceyi böyle okuyorum.”

“Ya uyarı? O, kadından gelmiş olmalı!”

“Aynen.”

Yarısı görülmüş, yarısı tahmin edilmiş canavarca bir alçaklığın biçimi, uzun zamandır beni kuşatan karanlığın içinden belirdi.

“Ama bundan emin misin Holmes? Kadının onun karısı olduğunu nereden biliyorsun?”

“Çünkü seninle ilk karşılaştığında kendini unutup sana kendi hayatından gerçek bir parça anlattı; herhâlde o zamandan beri bundan defalarca pişman olmuştur. Bir zamanlar İngiltere’nin kuzeyinde öğretmenmiş. Bir öğretmenden daha kolay izi sürülebilecek kimse yoktur. Bu meslekte bulunmuş herhangi bir adamı tanımlayabileceğiniz eğitim ajansları vardır. Küçük bir araştırma, bir okulun korkunç koşullar altında battığını ve sahibi olan adamın, adı farklıydı, karısıyla birlikte ortadan kaybolduğunu gösterdi. Tarifler uyuşuyordu. Kaybolan adamın böceklere tutkun olduğunu öğrenince tanımlama tamamlandı.”

Karanlık kalkıyordu, ama çok şey hâlâ gölgelerin içinde gizliydi.

“Bu kadın gerçekten onun karısıysa, Bayan Laura Lyons nerede devreye giriyor?” diye sordum.

“Bu, senin kendi araştırmalarının ışık tuttuğu noktalardan biri. Hanımla görüşmen durumu çok aydınlattı. Onunla kocası arasında planlanan bir boşanmadan haberim yoktu. Bu durumda Stapleton’ı bekâr bir adam sanarak kuşkusuz onun karısı olmayı umuyordu.”

“Ya gerçeği öğrenince?”

“O zaman hanımı işimize yarar bulabiliriz. Yarın ilk işimiz onu görmek olmalı; ikimiz birlikte. Sence de sorumlu olduğun kişiden biraz uzun süre uzak kalmadın mı Watson? Senin yerin Baskerville Konağı olmalı.”

Son kızıl çizgiler batıda solmuş ve gece bataklığa çökmüştü. Mor bir gökte birkaç soluk yıldız parlıyordu.

“Son bir soru Holmes,” dedim ayağa kalkarken. “Seninle benim aramda kesinlikle gizliliğe gerek yok. Bütün bunların anlamı ne? Neyin peşinde?”

Holmes cevap verirken sesi alçaldı:

“Cinayet Watson; ince, soğukkanlı, planlı bir cinayet. Benden ayrıntı isteme. Onun ağları Sir Henry’nin çevresinde kapandığı gibi benimkiler de onun çevresinde kapanıyor ve senin yardımınla şimdiden neredeyse elimde. Bizi tehdit edebilecek tek bir tehlike var. O da bizden önce, biz hazır olmadan darbeyi indirmesi. Bir gün daha, en fazla iki gün, ve davam tamamlanır; ama o zamana kadar sorumlu olduğun kişiyi, şefkatli bir annenin hasta çocuğunu koruduğu kadar sıkı koru. Bugünkü görevin kendini haklı çıkardı, ama yine de neredeyse onun yanından ayrılmamış olmanı dileyeceğim. Dinle!”

Korkunç bir çığlık, uzun süren bir dehşet ve ıstırap haykırışı, bataklığın sessizliğinden patlayarak yükseldi. O dehşet verici çığlık damarlarımdaki kanı dondurdu.

“Aman Tanrım!” diye soludum. “Nedir bu? Ne demek oluyor?”

Holmes ayağa fırlamıştı ve onun karanlık, atletik silüetini kulübenin kapısında gördüm; omuzları eğik, başı öne uzanmış, yüzü karanlığa bakıyordu.

“Şşt!” diye fısıldadı. “Şşt!”

Çığlık şiddetinden dolayı yüksek çıkmıştı, ama gölgeli düzlükte uzak bir yerden gelmişti. Şimdi kulaklarımıza öncekinden daha yakın, daha yüksek, daha acil çarptı.

“Nerede?” diye fısıldadı Holmes; sesindeki titremeden onun, o demir adamın, ruhunun derinliklerine kadar sarsıldığını anladım. “Nerede Watson?”

“Orada sanırım.” Karanlığı işaret ettim.

“Hayır, orada!”

Istırap dolu çığlık sessiz gecenin içinden yine yayıldı; her zamankinden daha yüksek ve çok daha yakın. Ve onunla yeni bir ses karıştı: denizin alçak, sürekli mırıltısı gibi yükselip alçalan, ahenkli ama tehditkâr, derin, boğuk bir gürleme.

“Köpek!” diye haykırdı Holmes. “Gel Watson, gel! Aman Tanrım, ya geç kaldıysak!”

Bataklığın üzerinde hızla koşmaya başlamıştı; ben de hemen arkasından izledim. Ama şimdi tam önümüzdeki engebeli arazinin bir yerinden son bir umutsuz çığlık geldi, sonra boğuk, ağır bir gümleme. Durup dinledik. Rüzgârsız gecenin ağır sessizliğini başka hiçbir ses bozmadı.

Holmes’ün, aklı başından gitmiş bir adam gibi elini alnına götürdüğünü gördüm. Ayaklarını yere vurdu.

“Bizi yendi Watson. Geç kaldık.”

“Hayır, hayır, olamaz!”

“Elimi tuttuğum için ne aptalmışım. Ya sen Watson, sorumluluğundaki kişiyi bırakmanın ne sonuç verdiğini gör! Ama Tanrı’ya yemin ederim, en kötüsü olduysa onun intikamını alacağız!”

O korkunç seslerin geldiği yöne doğru, kayalara çarparak, karaçalıların arasından zorla geçerek, tepelere soluk soluğa tırmanıp yamaçlardan aşağı koşarak karanlığın içinde körlemesine koştuk. Her yükseltide Holmes hevesle etrafına bakıyordu, ama gölgeler bataklığın üzerinde koyuydu ve onun kasvetli yüzünde hiçbir şey kıpırdamıyordu.

“Bir şey görebiliyor musun?”

“Hiçbir şey.”

“Ama dinle, bu da ne?”

Kulaklarımıza alçak bir inilti çalınmıştı. İşte yine solumuzdaydı! O tarafta bir kaya sırtı, taşlarla dolu bir yamaca bakan dimdik bir uçurumla son buluyordu. Uçurumun sivri yüzünde karanlık, biçimsiz bir şey kolları bacakları açılmış hâlde yatıyordu. Ona doğru koştukça belirsiz silüet belirgin bir biçime büründü. Yüzüstü yere kapanmış bir adamdı; başı korkunç bir açıyla altına kıvrılmış, omuzları yuvarlaklaşmış, bedeni sanki takla atıyormuş gibi büzülmüştü. Duruşu o kadar acayipti ki o anda o iniltinin onun ruhunun çıkışı olduğunu kavrayamadım. Şimdi üzerine eğildiğimiz karanlık bedenden ne bir fısıltı ne de bir hışırtı yükseliyordu. Holmes elini onun üzerine koydu ve bir dehşet nidasıyla elini yeniden kaldırdı. Çaktığı kibritin parıltısı onun pıhtılaşmış parmaklarına ve kurbanın ezilmiş kafatasından yavaş yavaş yayılan korkunç birikintiye vurdu. Ve yüreklerimizi bulandırıp bayıltan başka bir şeye de vurdu: Sir Henry Baskerville’in cesedine!

İkimizin de o kendine özgü kırmızımsı tüvit takımı unutma ihtimali yoktu; Baker Street’te onu ilk gördüğümüz sabah giydiği takımın ta kendisiydi. Onu bir an açıkça gördük; sonra kibrit titreşip söndü, tıpkı umudun ruhlarımızdan sönüp gittiği gibi. Holmes inledi ve yüzü karanlıkta beyaz bir parıltı gibi göründü.

“Hayvan! Hayvan!” diye bağırdım yumruklarımı sıkarak. “Ah Holmes, onu kaderine terk ettiğim için kendimi asla affetmeyeceğim.”

“Ben senden daha suçluyum Watson. Davamın iyice olgunlaşıp tamamlanması için müvekkilimin hayatını heba ettim. Meslek hayatımda başıma gelen en büyük darbe bu. Ama nasıl bilebilirdim, nasıl bilebilirdim ki bütün uyarılarıma rağmen bataklıkta tek başına hayatını tehlikeye atacağını?”

“Çığlıklarını duymuş olmamız, aman Tanrım, o çığlıklar!, ve yine de onu kurtaramamış olmamız! Onu ölüme sürükleyen o hayvan köpek nerede? Şu anda bu kayaların arasında pusuda olabilir. Ya Stapleton, o nerede? Bu işin hesabını verecek.”

“Verecek. Ben ilgileneceğim. Amca da yeğen de öldürüldü; biri doğaüstü sandığı bir hayvanı görmekle korkudan öldü, öteki de ondan kaçmak için çılgınca koşarken sonuna sürüklendi. Ama şimdi adamla hayvan arasındaki bağlantıyı kanıtlamamız gerekiyor. Duyduklarımız dışında hayvanın varlığına bile yemin edemeyiz, çünkü Sir Henry’nin düşerek öldüğü belli. Ama Tanrı’ya yemin ederim, ne kadar kurnaz olursa olsun, herif bir gün daha geçmeden elimde olacak!”

Bu ani ve geri dönüşü olmayan felaketin altında ezilmiş, uzun ve yorucu çabalarımızın böyle acıklı bir sona varmasıyla, parçalanmış cesedin iki yanında buruk yüreklerle durduk. Sonra ay doğarken zavallı dostumuzun üzerinden düştüğü kayaların tepesine tırmandık ve doruktan yarısı gümüş, yarısı karanlık olan gölgeli bataklığa baktık. Uzakta, millerce ötede, Grimpen yönünde tek ve sabit bir sarı ışık parlıyordu. Bu ancak Stapleton’ların ıssız evinden gelebilirdi. Ona bakarken acı bir küfürle yumruğumu salladım.

“Neden onu hemen yakalamıyoruz?”

“Davamız tamamlanmadı. Herif son derece temkinli ve kurnaz. Önemli olan ne bildiğimiz değil, neyi kanıtlayabileceğimiz. Tek bir yanlış hamle yaparsak alçak yine elimizden kaçabilir.”

“Ne yapabiliriz?”

“Yarın yapacak çok işimiz olacak. Bu gece yalnızca zavallı dostumuza son görevlerimizi yerine getirebiliriz.”

Birlikte sarp yamaçtan indik ve gümüşlenmiş taşlara karşı kapkara ve belirgin duran cesede yaklaştık. O çarpılmış uzuvların ıstırabı beni acıyla kıvrandırdı ve gözlerimi yaşlarla buğuladı.

“Yardım çağırmalıyız Holmes! Onu konağa kadar taşıyamayız. Aman Tanrım, sen delirdin mi?”

Bir çığlık atmış ve cesedin üzerine eğilmişti. Şimdi dans ediyor, gülüyor ve elimi sıkıyordu. Bu benim o sert, kendine hâkim dostum olabilir miydi? Bunlar gerçekten gizli ateşlerdi!

“Sakal! Sakal! Adamın sakalı var!”

“Sakal mı?”

“Bu baronet değil; bu... evet, bu benim komşum, mahkûm!”

Hararetli bir aceleyle cesedi çevirmiştik; o sırılsıklam sakal soğuk, berrak aya doğru uzanıyordu. Çıkık alın, çukura kaçmış hayvansı gözler konusunda hiçbir şüphe olamazdı. Bu gerçekten de mum ışığında kayanın üzerinden bana dik dik bakan yüzün ta kendisiydi: suçlu Selden’ın yüzü.

Sonra bir anda her şey bana açık oldu. Baronetin bana eski gardırobunu Barrymore’a verdiğini söylediğini hatırladım. Barrymore da onu Selden’ın kaçmasına yardım etmek için ona vermişti. Botlar, gömlek, kasket; hepsi Sir Henry’nindi. Trajedi hâlâ yeterince karanlıktı, ama bu adam en azından ülkesinin yasalarına göre ölümü hak etmişti. Yüreğim minnet ve sevinçle taşarak Holmes’e durumu anlattım.

“O hâlde zavallı şeytanın ölümüne giysileri yol açtı,” dedi. “Köpeğin Sir Henry’ye ait bir eşyayla, büyük ihtimalle otelden aşırılan botla ize sokulduğu ve böylece bu adamı kovaladığı yeterince açık. Ama çok tuhaf bir şey var: Selden karanlıkta köpeğin izini sürdüğünü nasıl anladı?”

“Onu duydu.”

“Bataklıkta bir köpek duymak, bu mahkûm gibi sert bir adamı yeniden yakalanma riskini göze alarak çılgınca yardım çığlıkları atacak kadar bir dehşet nöbetine sokmaz. Çığlıklarına bakılırsa hayvanın izinde olduğunu anladıktan sonra uzun bir yol koşmuş olmalı. Nasıl anladı?”

“Bana daha büyük bir gizem gibi gelen şu: bu köpek, bütün tahminlerimizin doğru olduğunu varsayarsak...”

“Hiçbir şey varsaymıyorum.”

“Peki o zaman, bu köpek bu gece neden serbestti? Sanırım bataklıkta her zaman serbest dolaşmıyor. Stapleton, Sir Henry’nin orada olacağını düşünmek için bir nedeni olmadıkça onu salıvermezdi.”

“Benim güçlüğüm ikisinin daha çetin olanı; çünkü seninkinin açıklamasını çok yakında alacağımızı düşünüyorum, benimki ise sonsuza dek bir gizem olarak kalabilir. Şimdiki soru şu: bu zavallının cesediyle ne yapacağız? Onu burada tilkilere ve kuzgunlara bırakamayız.”

“Polisle iletişim kurana kadar onu kulübelerden birine koymamızı öneririm.”

“Aynen. Sen ve benim onu oraya kadar taşıyabileceğimizden hiç şüphem yok. Hoppala Watson, bu da ne? Bu, bütün harikalar ve küstahlıklar adına, adamın ta kendisi! Şüphelerini gösterecek tek kelime yok; tek kelime yok, yoksa planlarım yerle bir olur.”

Bataklığın üzerinden bize doğru bir siluet yaklaşıyordu ve bir puronun donuk kırmızı parıltısını gördüm. Ay üzerine vurdu ve doğa bilimcinin derli toplu bedenini ve şen yürüyüşünü seçebildim. Bizi görünce durdu, sonra yeniden yürümeye başladı.

“Aa, Dr. Watson, bu siz değilsiniz, değil mi? Gecenin bu saatinde bataklıkta görmeyi en son bekleyeceğim adamsınız. Ama aman, bu da ne? Biri mi yaralandı? Yoksa... bana bunun dostumuz Sir Henry olduğunu söylemeyin!” Aceleyle yanımdan geçip ölü adamın üzerine eğildi. Keskin bir soluk aldığını duydum ve puro parmaklarından düştü.

“Kim... kim bu?” diye kekeledi.

“Selden; Princetown’dan kaçan adam.”

Stapleton bize ölü gibi bir yüz çevirdi, ama olağanüstü bir çabayla şaşkınlığını ve hayal kırıklığını yenmişti. Holmes’ten bana keskin bir bakış attı. “Aman Tanrım! Ne kadar korkunç bir olay! Nasıl ölmüş?”

“Bu kayalardan düşüp boynunu kırmış gibi görünüyor. Arkadaşım ve ben bataklıkta dolaşıyorduk ki bir çığlık duyduk.”

“Ben de bir çığlık duydum. Beni dışarı çıkaran da oydu. Sir Henry için tedirgin olmuştum.”

“Neden özellikle Sir Henry için?” diye sormaktan kendimi alamadım.

“Çünkü ona bize gelmesini önermiştim. Gelmeyince şaşırdım; bataklıkta çığlıklar duyunca da doğal olarak onun güvenliği için endişelendim. Bu arada,” gözleri yine benim yüzümden Holmes’ünkine kaydı, “bir çığlıktan başka bir şey duydunuz mu?”

“Hayır,” dedi Holmes. “Siz duydunuz mu?”

“Hayır.”

“O hâlde ne demek istiyorsunuz?”

“Ah, köylülerin hayalet köpek falan hakkında anlattığı hikâyeleri bilirsiniz. Geceleri bataklıkta duyulduğu söylenir. Bu gece böyle bir sese dair bir kanıt olup olmadığını merak ediyordum.”

“Öyle bir şey duymadık,” dedim.

“Peki bu zavallının ölümü hakkındaki kuramınız ne?”

“Kaygının ve açıkta kalmanın onu aklından ettiğinden hiç şüphem yok. Deli gibi bataklıkta koşturmuş ve sonunda buradan düşüp boynunu kırmış.”

“En akla yatkın kuram bu gibi görünüyor,” dedi Stapleton ve rahatladığını gösterdiğini düşündüğüm bir iç çekti. “Siz bu konuda ne düşünüyorsunuz Bay Sherlock Holmes?”

Arkadaşım selam verircesine eğildi. “Tanımakta hızlısınız,” dedi.

“Dr. Watson geldiğinden beri sizi bu yörede bekliyorduk. Tam bir trajediyi görmeye yetiştiniz.”

“Evet, gerçekten. Arkadaşımın açıklamasının gerçekleri karşılayacağından hiç şüphem yok. Yarın Londra’ya tatsız bir hatırayla döneceğim.”

“Ah, yarın mı dönüyorsunuz?”

“Niyetim bu.”

“Umarım ziyaretiniz bizi şaşırtan o olaylara biraz ışık tutmuştur?”

Holmes omuz silkti.

“İnsan her zaman umduğu başarıyı elde edemez. Bir araştırmacının efsanelere ya da söylentilere değil, gerçeklere ihtiyacı vardır. Tatmin edici bir vaka olmadı.”

Arkadaşım en açık sözlü ve en kayıtsız tavrıyla konuşmuştu. Stapleton hâlâ ona dikkatle bakıyordu. Sonra bana döndü.

“Bu zavallıyı benim eve taşımayı önerirdim, ama kız kardeşimi o kadar korkuturdu ki bunu yapmayı doğru bulmuyorum. Sanırım yüzüne bir şey örtersek sabaha kadar güvende kalır.”

Böyle kararlaştırıldı. Stapleton’ın konukseverlik teklifini geri çevirerek Holmes ve ben Baskerville Konağı’na doğru yola çıktık; doğa bilimciyi yalnız dönmeye bıraktık. Geriye baktığımızda onun geniş bataklıkta ağır ağır uzaklaşan siluetini ve arkasında, gümüşlenmiş yamaçta, öyle korkunç bir sona varmış olan adamın yattığı yeri gösteren o tek kara lekeyi gördük.

“Sonunda göğüs göğüse geldik,” dedi Holmes bataklıkta birlikte yürürken. “Herifin ne sağlam sinirleri var! Planının yanlış adamı kurban ettiğini görünce yaşamış olması gereken o felç edici şok karşısında nasıl da kendini toparladı. Sana Londra’da söylemiştim Watson, şimdi yine söylüyorum: kılıcımıza bundan daha layık bir düşmanla hiç karşılaşmadık.”

“Seni görmüş olmasına üzülüyorum.”

“Ben de önce üzüldüm. Ama bundan kaçış yoktu.”

“Burada olduğunu bildiğine göre bunun onun planları üzerinde nasıl bir etkisi olacağını düşünüyorsun?”

“Onu daha temkinli olmaya itebilir ya da hemen umutsuz önlemlere başvurmaya zorlayabilir. Çoğu zeki suçlu gibi kendi zekâsına fazla güveniyor ve bizi tamamen aldattığını sanıyor olabilir.”

“Neden onu hemen tutuklatmıyoruz?”

“Sevgili Watson, sen bir eylem adamı olarak doğmuşsun. İçgüdün her zaman enerjik bir şey yapmak. Ama tartışma uğruna diyelim ki onu bu gece tutuklattık; bundan ne kazanırız Allah aşkına? Ona karşı hiçbir şey kanıtlayamayız. İşin şeytani kurnazlığı da burada! Bir insan aracılığıyla hareket etseydi bir kanıt elde edebilirdik; ama bu kocaman köpeği gün ışığına sürüklesek bile bu, sahibinin boynuna ip geçirmemize yardım etmez.”

“Elimizde kesinlikle bir dava var.”

“Gölgesi bile yok; yalnızca tahmin ve varsayım. Böyle bir hikâye ve böyle kanıtlarla gidersek mahkemeden kahkahalarla kovuluruz.”

“Sir Charles’ın ölümü var.”

“Üzerinde tek bir iz olmadan ölü bulundu. Sen ve ben onun saf korkudan öldüğünü biliyoruz, neyin onu korkuttuğunu da biliyoruz; ama on iki ağırbaşlı jüri üyesine bunu nasıl bildireceğiz? Köpeğe dair ne işaret var? Dişlerinin izleri nerede? Elbette bir köpeğin ölü bir bedeni ısırmadığını ve Sir Charles’ın hayvan ona yetişmeden önce öldüğünü biliyoruz. Ama bütün bunları kanıtlamamız gerekiyor ve bunu yapacak durumda değiliz.”

“Peki o zaman, bu gece?”

“Bu gece de pek daha iyi durumda değiliz. Yine köpekle adamın ölümü arasında doğrudan bir bağlantı yok. Köpeği hiç görmedik. Onu duyduk, ama bu adamın izini sürdüğünü kanıtlayamazdık. Bir gerekçe tamamen yok. Hayır azizim; şu an elimizde bir dava olmadığı gerçeğine razı olmalıyız ve bir dava kurmak için her riski göze almaya değer.”

“Peki bunu nasıl yapmayı düşünüyorsun?”

“İşlerin durumu kendisine açıkça anlatıldığında Bayan Laura Lyons’ın bizim için yapabileceklerinden büyük umudum var. Bir de kendi planım var. Yarının derdi yarına yeter; ama umarım gün bitmeden sonunda üstünlüğü ele geçiririm.”

Ondan daha fazla bir şey alamadım; Baskerville’in kapılarına kadar düşüncelere dalmış hâlde yürüdü.

“Yukarı geliyor musun?”

“Evet; artık saklanmak için bir neden görmüyorum. Ama son bir söz Watson. Sir Henry’ye köpekten hiç söz etme. Selden’ın ölümünün Stapleton’ın bize inandırmak istediği gibi olduğunu düşünsün. Raporunu doğru hatırlıyorsam yarın bu insanlarla akşam yemeğine davetli; katlanmak zorunda kalacağı çileye karşı sinirleri daha sağlam olur.”

“Ben de davetliyim.”

“O hâlde sen bir mazeret bulmalısın, o da yalnız gitmeli. Bu kolayca ayarlanır. Şimdi, akşam yemeğine geç kaldıysak bile, ikimiz de gece yemeğine hazırız sanırım.”$kitap$, 2071) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 12, $kitap$13. Ağları Kurmak$kitap$, $kitap$Sir Henry, Sherlock Holmes’ü görünce şaşırmaktan çok sevindi; çünkü birkaç gündür son olayların onu Londra’dan buraya getireceğini bekliyordu. Ama arkadaşımın ne bir valizi ne de bunun yokluğu için bir açıklaması olduğunu görünce kaşlarını kaldırdı. İkimiz birlikte onun ihtiyaçlarını çabucak karşıladık; sonra geç kalmış bir akşam yemeğinde baronete, deneyimlerimizden onun bilmesinin uygun göründüğü kadarını anlattık. Ama önce, haberi Barrymore’a ve karısına vermek gibi tatsız bir görev bana düştü. Adam için bu belki katıksız bir rahatlamaydı; ama kadın önlüğüne kapanıp acı acı ağladı. Bütün dünya için o bir şiddet adamıydı, yarı hayvan yarı şeytan; ama kadın için o her zaman kendi kızlık yıllarının o inatçı küçük oğlanı, eline sarılan çocuk olarak kaldı. Arkasından ağlayacak tek bir kadını olmayan adam gerçekten kötü bir adamdır.

“Watson sabah çıktığından beri bütün gün evde sıkıntıdan patladım,” dedi baronet. “Sanırım bir övgüyü hak ediyorum, çünkü sözümü tuttum. Yalnız dolaşmayacağıma yemin etmeseydim daha hareketli bir akşam geçirebilirdim; çünkü Stapleton’dan beni oraya çağıran bir haber aldım.”

“Daha hareketli bir akşam geçireceğinizden hiç şüphem yok,” dedi Holmes kuru bir sesle. “Bu arada, boynunuzu kırdığınızı sanıp sizin için yas tuttuğumuzun farkında değilsiniz herhâlde?”

Sir Henry gözlerini açtı. “Nasıl oldu bu?”

“Bu zavallı sizin giysilerinizi giymişti. Korkarım bunları ona veren hizmetkârınızın polisle başı derde girebilir.”

“Pek sanmam. Bildiğim kadarıyla hiçbirinin üzerinde bir işaret yoktu.”

“Bu onun için şans; aslında hepiniz için şans, çünkü bu meselede hepiniz kanunun yanlış tarafındasınız. Vicdanlı bir dedektif olarak ilk görevimin bütün ev halkını tutuklamak olup olmadığından emin değilim. Watson’ın raporları son derece suçlayıcı belgeler.”

“Peki ya vaka?” diye sordu baronet. “Bu karmaşadan bir şey çıkarabildiniz mi? Watson’la ben buraya geldiğimizden beri pek bir şey öğrendiğimizi sanmıyorum.”

“Çok geçmeden durumu size daha açık hâle getirebilecek bir konumda olacağımı düşünüyorum. Son derece zor ve çok karmaşık bir iş oldu. Hâlâ aydınlatmamız gereken birkaç nokta var; ama ışık yine de geliyor.”

“Watson’ın kuşkusuz anlattığı gibi bir deneyim yaşadık. Bataklıkta köpeği duyduk; yani bunun tamamen boş bir batıl inanç olmadığına yemin edebilirim. Batı’dayken köpeklerle biraz uğraştım; birini duyduğumda tanırım. O köpeğe ağızlık takıp zincire vurabilirseniz, tüm zamanların en büyük dedektifi olduğunuza yemin etmeye hazırım.”

“Bana yardım ederseniz ona ağızlığı da takarım, zinciri de vururum sanırım.”

“Bana ne yapmamı söylerseniz yaparım.”

“Çok güzel; bunu her zaman nedenini sormadan, gözü kapalı yapmanızı da isteyeceğim.”

“Nasıl isterseniz.”

“Bunu yaparsanız küçük sorunumuzun çok yakında çözülme ihtimali yüksek bence. Hiç şüphem yok...”

Birden durdu ve başımın üzerinden havaya gözlerini dikip baktı. Lamba yüzüne vuruyordu; yüzü o kadar dikkat kesilmiş ve o kadar hareketsizdi ki keskin hatlı klasik bir heykelin, tetikte olmanın ve beklentinin cisimleşmiş hâlinin yüzü olabilirdi.

“Ne oldu?” diye haykırdık ikimiz birden.

Aşağı bakarken içindeki bir duyguyu bastırdığını görebiliyordum. Yüz hatları hâlâ sakindi, ama gözleri eğlenceli bir zafer duygusuyla parlıyordu.

“Bir uzmanın hayranlığını bağışlayın,” dedi, elini karşı duvarı kaplayan portre dizisine doğru sallayarak. “Watson sanattan anladığımı kabul etmez, ama bu sırf konu hakkındaki görüşlerimiz farklı olduğu için duyduğu kıskançlıktan. Bunlar gerçekten çok güzel bir portre dizisi.”

“Bunu söylemenize sevindim,” dedi Sir Henry, arkadaşıma biraz şaşkınlıkla bakarak. “Bu konularda çok şey bildiğimi iddia etmem; bir tablodan çok bir at ya da bir dana konusunda daha iyi hüküm veririm. Bu tür şeylere vakit bulduğunuzu bilmiyordum.”

“İyi olanı gördüğümde tanırım; şimdi de görüyorum. Şuradaki mavi ipekli hanım, yemin ederim bir Kneller; perukalı şişman beyefendi de bir Reynolds olmalı. Hepsi aile portresi sanırım?”

“Hepsi.”

“İsimlerini biliyor musunuz?”

“Barrymore bana ders veriyor; derslerimi epey iyi ezberledim sanırım.”

“Teleskoplu beyefendi kim?”

“O, Batı Hint Adaları’nda Rodney’nin emrinde hizmet etmiş olan Tuğamiral Baskerville. Mavi ceketli, elinde kâğıt rulosu olan adam da Pitt döneminde Avam Kamarası Komisyonlar Başkanı olan Sir William Baskerville.”

“Peki karşımdaki şu Kralcı süvari; siyah kadifeli ve danteli olan?”

“Ah, onu bilmeye hakkınız var. Bütün kötülüklerin kaynağı o; Baskerville’lerin Köpeği’ni başlatan kötü Hugo. Onu unutmamız pek mümkün değil.”

Portreye ilgiyle ve biraz şaşkınlıkla baktım.

“Vay vay!” dedi Holmes. “Oldukça sakin, uysal tavırlı bir adama benziyor; ama herhâlde gözlerinde gizli bir şeytan vardı. Onu daha iri yarı ve daha zorba bir kişi olarak hayal etmiştim.”

“Gerçekliği konusunda hiç şüphe yok, çünkü tuvalin arkasında adı ve 1647 tarihi yazıyor.”

Holmes pek bir şey söylemedi, ama yaşlı âlemcinin resmi onu büyülemiş gibiydi; akşam yemeği boyunca gözleri sürekli resme dikiliydi. Onun düşüncelerinin akışını ancak daha sonra, Sir Henry odasına çekildiğinde izleyebildim. Elinde yatak odası mumuyla beni yeniden ziyafet salonuna götürdü ve mumu duvardaki zamanın lekelediği portreye doğru tuttu.

“Orada bir şey görüyor musun?”

Tüylerle süslü geniş şapkaya, kıvrık zülüflere, beyaz dantel yakaya ve bunların arasında çerçevelenmiş düz, sert yüze baktım. Vahşi bir yüz değildi, ama derli toplu, sert ve haşindi; sıkıca kapanmış ince dudaklı bir ağzı ve soğuk, hoşgörüsüz bir bakışı vardı.

“Tanıdığın birine benziyor mu?”

“Çenesinde Sir Henry’den bir şey var.”

“Belki biraz andırıyor. Ama bir saniye bekle!” Bir sandalyenin üzerine çıktı ve ışığı sol elinde yukarı tutarak sağ kolunu geniş şapkanın üzerinden ve uzun bukleleri çevreleyecek şekilde kıvırdı.

“Aman Tanrım!” diye haykırdım şaşkınlıkla.

Stapleton’ın yüzü tuvalden fırlamıştı.

“Ha, şimdi görüyorsun. Gözlerim yüzleri incelemek için eğitilmiştir, süslerini değil. Bir suç araştırmacısının ilk niteliği bir kılık değiştirmenin ötesini görebilmesidir.”

“Ama bu harika. Onun portresi olabilir.”

“Evet, hem bedensel hem ruhsal görünen ilginç bir atavizm, yani atalara benzeme örneği. Aile portrelerini incelemek, bir adamı ruh göçü öğretisine inandırmaya yeter. Herif bir Baskerville; bu apaçık.”

“Mirasa göz dikmiş biri.”

“Aynen. Bu resim tesadüfü bize en bariz eksik halkalarımızdan birini sağladı. Onu yakaladık Watson, yakaladık; yemin ederim ki yarın geceden önce kendi kelebeklerinden biri kadar çaresiz bir hâlde ağımızda çırpınıyor olacak. Bir toplu iğne, bir mantar ve bir kart, ve onu Baker Street koleksiyonuna ekleriz!” Resimden dönerken o nadir kahkaha nöbetlerinden birine tutuldu. Onun gülmesini pek sık duymadım; ve bu her zaman birileri için kötüye işaret olmuştur.

Sabah erkenden kalktım, ama Holmes daha da erken ayaktaydı; çünkü giyinirken onu ağaçlı yoldan yukarı gelirken gördüm.

“Evet, bugün dolu bir günümüz olacak,” dedi ve eylemin sevinciyle ellerini ovuşturdu. “Ağların hepsi yerinde ve çekmeye başlamak üzereyiz. Gün bitmeden o büyük, ince çeneli turnamızı yakalayıp yakalamadığımızı ya da ağların arasından kaçıp kaçmadığını öğreneceğiz.”

“Şimdiden bataklığa mı gittin?”

“Grimpen’den Princetown’a Selden’ın ölümüyle ilgili bir rapor gönderdim. Sanırım hiçbirinizin bu konuda rahatsız edilmeyeceğine söz verebilirim. Bir de sadık Cartwright’ımla haberleştim; güvende olduğum konusunda içini rahatlatmasaydım, bir köpeğin sahibinin mezarı başında yaptığı gibi kulübemin kapısında kesinlikle eriyip tükenirdi.”

“Sonraki hamle ne?”

“Sir Henry’yi görmek. Ah, işte geldi!”

“Günaydın Holmes,” dedi baronet. “Kurmay başkanıyla bir savaş planlayan bir generale benziyorsunuz.”

“Durum tam olarak bu. Watson emir istiyordu.”

“Ben de istiyorum.”

“Çok güzel. Anladığım kadarıyla bu akşam dostlarımız Stapleton’larla yemeğe davetlisiniz.”

“Umarım siz de gelirsiniz. Çok konuksever insanlar; sizi gördüklerine çok sevineceklerinden eminim.”

“Korkarım Watson’la benim Londra’ya gitmemiz gerekiyor.”

“Londra’ya mı?”

“Evet, şu aşamada orada daha yararlı olacağımızı düşünüyorum.”

Baronetin yüzü gözle görülür biçimde asıldı.

“Bu işte bana sonuna kadar yardım edeceğinizi umuyordum. İnsan yalnızken konak da bataklık da pek hoş yerler değil.”

“Azizim, bana tamamen güvenmeli ve tam olarak size söylediğimi yapmalısınız. Dostlarınıza sizinle gelmekten mutluluk duyacağımızı, ama acil bir işin şehirde bulunmamızı gerektirdiğini söyleyebilirsiniz. Çok yakında Devonshire’a dönmeyi umuyoruz. Onlara bu mesajı iletmeyi unutmazsınız, değil mi?”

“Israr ediyorsanız.”

“Başka çare yok, sizi temin ederim.”

Baronetin bulutlanmış alnından, bizim kendisini yüzüstü bırakmamız olarak gördüğü bu durumdan derinden incindiğini gördüm.

“Ne zaman gitmek istiyorsunuz?” diye sordu soğuk bir sesle.

“Kahvaltıdan hemen sonra. Arabayla Coombe Tracey’ye gideceğiz, ama Watson size döneceğinin bir teminatı olarak eşyalarını burada bırakacak. Watson, Stapleton’a gelemeyeceğin için üzgün olduğunu bildiren bir not göndereceksin.”

“Sizinle Londra’ya gitmeyi çok istiyorum,” dedi baronet. “Neden burada yalnız kalayım?”

“Çünkü görev yeriniz burası. Çünkü bana söyleneni yapacağınıza söz verdiniz, ben de size kalmanızı söylüyorum.”

“Peki o zaman, kalırım.”

“Bir talimat daha! Arabayla Merripit Evi’ne gitmenizi istiyorum. Ama arabanızı geri gönderin ve onlara eve yürüyerek döneceğinizi bildirin.”

“Bataklığın üzerinden yürüyerek mi?”

“Evet.”

“Ama bu tam da yapmamam için beni bunca kez uyardığınız şey.”

“Bu sefer güvenle yapabilirsiniz. Sinirlerinize ve cesaretinize tam güvenim olmasaydı bunu önermezdim; ama bunu yapmanız şart.”

“O zaman yaparım.”

“Ve canınıza değer veriyorsanız, Merripit Evi’nden Grimpen yoluna çıkan ve eve doğal dönüş yolunuz olan düz patika dışında hiçbir yönde bataklıktan geçmeyin.”

“Tam olarak dediğinizi yapacağım.”

“Çok güzel. Öğleden sonra Londra’ya varmak için kahvaltıdan sonra mümkün olduğunca erken yola çıkmak isterim.”

Bu program beni çok şaşırttı; gerçi Holmes’ün önceki gece Stapleton’a ziyaretinin ertesi gün sona ereceğini söylediğini hatırlıyordum. Ama benim de onunla gitmemi isteyeceği aklıma gelmemişti; kendisinin kritik olduğunu söylediği bir anda ikimizin birden nasıl uzakta olabileceğini de anlayamıyordum. Yine de mutlak itaatten başka yapacak bir şey yoktu; bu yüzden üzgün dostumuza veda ettik ve birkaç saat sonra Coombe Tracey istasyonundaydık, arabayı da dönüş yoluna göndermiştik. Peronda küçük bir oğlan bekliyordu.

“Bir emriniz var mı efendim?”

“Bu trenle şehre gideceksin Cartwright. Varır varmaz benim adıma Sir Henry Baskerville’e bir telgraf çekecek ve düşürdüğüm cep defterini bulursa onu taahhütlü postayla Baker Street’e göndermesini söyleyeceksin.”

“Evet efendim.”

“Bir de istasyon bürosuna bana bir mesaj olup olmadığını sor.”

Oğlan bir telgrafla döndü; Holmes onu bana uzattı. Şöyle diyordu:

Telgraf alındı. İmzasız tutuklama müzekkeresiyle geliyorum. Varış beş kırk. Lestrade.

“Bu benim bu sabahki telgrafıma cevap. Sanırım profesyonellerin en iyisi o ve onun yardımına ihtiyacımız olabilir. Şimdi Watson, bence vaktimizi tanıdığın Bayan Laura Lyons’ı ziyaret etmekten daha iyi değerlendiremeyiz.”

Savaş planı belirginleşmeye başlıyordu. Stapleton’ları gerçekten gittiğimize inandırmak için baroneti kullanacak, biz ise gerçekte ihtiyaç duyulabileceğimiz anda geri dönecektik. Sir Henry o Londra telgrafından Stapleton’lara söz ederse, bu onların zihnindeki son şüpheleri de silecekti. O ince çeneli turnanın çevresinde ağlarımızın daraldığını şimdiden görür gibiydim.

Bayan Laura Lyons bürosundaydı; Sherlock Holmes görüşmeye, onu epey şaşırtan bir açık sözlülük ve dolaysızlıkla başladı.

“Merhum Sir Charles Baskerville’in ölümünü çevreleyen koşulları araştırıyorum,” dedi. “Buradaki arkadaşım Dr. Watson, bu konuyla ilgili olarak sizin anlattıklarınızı ve sakladıklarınızı bana bildirdi.”

“Neyi sakladım?” diye sordu meydan okurcasına.

“Sir Charles’tan saat onda kapıda olmasını istediğinizi itiraf ettiniz. Orasının onun öldüğü yer, o saatin de onun öldüğü saat olduğunu biliyoruz. Bu olaylar arasındaki bağlantının ne olduğunu sakladınız.”

“Hiçbir bağlantı yok.”

“O hâlde tesadüf gerçekten olağanüstü olmalı. Ama sanırım sonunda bir bağlantı kurmayı başaracağız. Sizinle tamamen açık konuşmak istiyorum Bayan Lyons. Bu vakayı bir cinayet olarak görüyoruz ve kanıtlar yalnızca dostunuz Bay Stapleton’ı değil, onun karısını da suç altında bırakabilir.”

Hanım sandalyesinden fırladı.

“Karısını mı!” diye haykırdı.

“Bu gerçek artık bir sır değil. Kız kardeşi olarak bilinen kişi aslında onun karısı.”

Bayan Lyons yeniden yerine oturmuştu. Elleri koltuğun kollarını kavramıştı ve pembe tırnaklarının sıkmanın baskısıyla beyazladığını gördüm.

“Karısı!” dedi yine. “Karısı! O evli bir adam değil.”

Sherlock Holmes omuz silkti.

“Kanıtlayın bana! Kanıtlayın! Ve eğer bunu yapabilirseniz...!”

Gözlerinin şiddetli parıltısı her sözden fazlasını söylüyordu.

“Bunu yapmaya hazırlıklı geldim,” dedi Holmes, cebinden birkaç kâğıt çıkararak. “İşte çiftin dört yıl önce York’ta çekilmiş bir fotoğrafı. Arkasında ‘Bay ve Bayan Vandeleur’ yazıyor, ama onu tanımakta hiç zorlanmazsınız; kadını da yüzünden tanıyorsanız onu da. İşte o sırada St. Oliver adlı özel okulu işleten Bay ve Bayan Vandeleur’ün, güvenilir tanıklar tarafından yazılmış üç tarifi. Okuyun ve bu insanların kimliğinden şüphe edip edemeyeceğinize bakın.”

Kâğıtlara göz attı, sonra çaresiz bir kadının kaskatı kesilmiş yüzüyle bize baktı.

“Bay Holmes,” dedi, “bu adam, kocamdan boşanabilmem şartıyla bana evlenme teklif etmişti. Bana akla gelebilecek her şekilde yalan söyledi, alçak. Bana hiçbir zaman tek bir doğru söz söylemedi. Peki neden, neden? Her şeyin benim için olduğunu sanıyordum. Ama şimdi onun elinde bir alet olmaktan başka bir şey olmadığımı görüyorum. Bana hiçbir zaman sadık kalmamış birine neden sadık kalayım? Onu kendi kötü işlerinin sonuçlarından neden korumaya çalışayım? Bana ne isterseniz sorun, saklayacağım hiçbir şey yok. Size bir şeye yemin ederim: o mektubu yazdığımda, bana en iyi dostluğu göstermiş olan o yaşlı beyefendiye bir zarar geleceği aklımın ucundan bile geçmedi.”

“Size tamamen inanıyorum hanımefendi,” dedi Sherlock Holmes. “Bu olayları anlatmak sizin için çok acı verici olmalı; belki de olanları ben anlatırsam ve önemli bir hata yaparsam beni düzeltirseniz daha kolay olur. Bu mektubu göndermeyi size Stapleton mı önerdi?”

“O yazdırdı.”

“Sanırım öne sürdüğü neden, boşanmanızla ilgili hukuki masraflar için Sir Charles’tan yardım alacağınızdı?”

“Aynen.”

“Sonra da mektubu gönderdikten sonra sizi randevuya gitmekten vazgeçirdi?”

“Böyle bir amaç için parayı başka bir erkeğin bulmasının onurunu kıracağını, kendisi yoksul bir adam olsa da aramızdaki engelleri kaldırmak için son kuruşunu harcayacağını söyledi.”

“Çok tutarlı bir karakter gibi görünüyor. Sonra gazetede ölüm haberlerini okuyana kadar hiçbir şey duymadınız?”

“Hayır.”

“Ve Sir Charles’la randevunuz hakkında hiçbir şey söylemeyeceğinize yemin ettirdi?”

“Ettirdi. Ölümün çok esrarengiz olduğunu ve gerçekler ortaya çıkarsa kesinlikle benden şüphelenileceğini söyledi. Beni korkutup susturdu.”

“Öyle. Ama sizin de şüpheleriniz vardı?”

Duraksadı ve gözlerini indirdi.

“Onu tanıyordum,” dedi. “Ama o bana sadık kalsaydı ben de ona her zaman sadık kalırdım.”

“Bence genel olarak şanslı bir kurtuluş yaşadınız,” dedi Sherlock Holmes. “O sizin elinizdeydi ve bunu biliyordu; yine de hayattasınız. Aylardır bir uçurumun kıyısında yürüyordunuz. Şimdi size iyi günler dilemeliyiz Bayan Lyons; büyük ihtimalle çok yakında bizden yeniden haber alacaksınız.”

“Davamız tamamlanıyor ve güçlükler birer birer önümüzden çekiliyor,” dedi Holmes, şehirden gelecek ekspresi beklerken. “Yakında modern zamanların en tuhaf ve en sansasyonel suçlarından birini tek, tutarlı bir anlatı hâline getirebilecek durumda olacağım. Kriminoloji öğrencileri altmış altı yılında Küçük Rusya’da, Grodno’da yaşanan benzer olayları hatırlayacaklardır; elbette Kuzey Carolina’daki Anderson cinayetleri de var; ama bu vakanın tamamen kendine özgü bazı yönleri var. Şu an bile bu çok kurnaz adama karşı elimizde açık bir dava yok. Ama bu gece yatmadan önce yeterince açık olmazsa çok şaşırırım.”

Londra ekspresi gürleyerek istasyona girdi ve birinci sınıf bir kompartımandan ufak tefek, buldok gibi kaslı, sıkı yapılı bir adam atladı. Üçümüz el sıkıştık; Lestrade’in arkadaşıma saygıyla bakışından, birlikte ilk çalıştıkları günlerden beri çok şey öğrendiğini hemen gördüm. Akıl yürütenin kuramlarının o zamanlar pratik adamda uyandırdığı küçümsemeyi çok iyi hatırlıyordum.

“İyi bir şey var mı?” diye sordu.

“Yılların en büyük işi,” dedi Holmes. “Yola çıkmayı düşünmemize iki saat var. Sanırım bunu yemek yiyerek geçirebiliriz; sonra Lestrade, sana Dartmoor’un temiz gece havasından bir nefes çektirip boğazındaki Londra sisini temizleyeceğiz. Hiç gitmedin mi? Eh, ilk ziyaretini unutacağını sanmıyorum.”$kitap$, 1473) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 13, $kitap$14. Baskerville’lerin Köpeği$kitap$, $kitap$Sherlock Holmes’ün kusurlarından biri, buna gerçekten kusur denebilirse, planlarını gerçekleşecekleri ana kadar bir başkasına tam olarak açmaktan son derece kaçınmasıydı. Bu kuşkusuz kısmen, çevresindekilere hükmetmeyi ve onları şaşırtmayı seven buyurgan yapısından kaynaklanıyordu. Kısmen de onu hiçbir zaman şansa bırakmamaya iten mesleki temkininden. Ama sonuç, onun ajanları ve yardımcıları olarak çalışanlar için çok yıpratıcıydı. Ben bundan sık sık çekmiştim, ama hiçbir zaman karanlıktaki o uzun yolculuktaki kadar değil. Büyük sınav önümüzdeydi; sonunda son hamlemizi yapmak üzereydik; yine de Holmes hiçbir şey söylememişti ve ben ancak nasıl hareket edeceğini tahmin edebiliyordum. Sonunda yüzümüze çarpan soğuk rüzgâr ve dar yolun iki yanındaki karanlık, boş alanlar bana yeniden bataklığa döndüğümüzü haber verdiğinde sinirlerim beklentiyle gerildi. Atların her adımı, tekerleklerin her dönüşü bizi en büyük maceramıza biraz daha yaklaştırıyordu.

Kiraladığımız arabanın sürücüsünün varlığı konuşmamızı kısıtlıyordu; sinirlerimiz heyecan ve beklentiyle gerilmişken önemsiz konulardan konuşmak zorunda kaldık. Bu doğal olmayan çekingenlikten sonra nihayet Frankland’ın evinin önünden geçip konağa ve olayların geçeceği yere yaklaştığımızı anlamak beni rahatlattı. Kapıya kadar gitmedik; ağaçlı yolun kapısının yakınında indik. Arabanın parası ödendi ve hemen Coombe Tracey’ye dönmesi söylendi; biz de Merripit Evi’ne doğru yürümeye başladık.

“Silahlı mısın Lestrade?”

Ufak tefek dedektif gülümsedi. “Pantolonum olduğu sürece arka cebim vardır; arka cebim olduğu sürece de içinde bir şey vardır.”

“Güzel! Arkadaşım ve ben de acil durumlara hazırız.”

“Bu iş hakkında çok ağzı sıkısınız Bay Holmes. Şimdiki oyun ne?”

“Bekleme oyunu.”

“Vallahi pek neşeli bir yere benzemiyor,” dedi dedektif ürpererek, tepenin kasvetli yamaçlarına ve Grimpen Batağı’nın üzerinde duran kocaman sis gölüne bakarak. “İlerde bir evin ışıklarını görüyorum.”

“Orası Merripit Evi ve yolculuğumuzun sonu. Sizden parmak uçlarınızda yürümenizi ve fısıltıdan yüksek sesle konuşmamanızı rica etmeliyim.”

Patika boyunca sanki eve gidiyormuşuz gibi temkinle ilerledik, ama evden iki yüz metre kadar uzaktayken Holmes bizi durdurdu.

“Burası olur,” dedi. “Sağdaki bu kayalar harika bir siper oluşturuyor.”

“Burada mı bekleyeceğiz?”

“Evet, küçük pusumuzu burada kuracağız. Şu çukura gir Lestrade. Sen evin içine girdin, değil mi Watson? Odaların yerini söyleyebilir misin? Bu uçtaki kafesli pencereler ne?”

“Sanırım mutfak pencereleri.”

“Peki ötedeki, o kadar parlak ışık saçan?”

“O kesinlikle yemek odası.”

“Panjurlar açık. Arazinin durumunu en iyi sen biliyorsun. Sessizce sürünerek ilerle ve ne yaptıklarına bak; ama Tanrı aşkına izlendiklerini anlamasınlar!”

Patikadan parmak uçlarımda indim ve bodur meyve bahçesini çevreleyen alçak duvarın arkasına eğildim. Gölgesinde sürünerek perdesiz pencereden doğrudan içeriyi görebileceğim bir noktaya vardım.

Odada yalnızca iki adam vardı: Sir Henry ve Stapleton. Yuvarlak masanın iki yanında, profilleri bana dönük oturuyorlardı. İkisi de puro içiyordu; önlerinde kahve ve şarap vardı. Stapleton canlı canlı konuşuyordu, ama baronet solgun ve dalgın görünüyordu. Belki de o uğursuz bataklıktan tek başına geçeceği yürüyüşün düşüncesi zihnine ağır geliyordu.

Ben onları izlerken Stapleton kalkıp odadan çıktı; Sir Henry ise kadehini yeniden doldurdu ve purosundan nefes çekerek koltuğunda arkasına yaslandı. Bir kapının gıcırtısını ve botların çakılın üzerindeki çıtırtısını duydum. Ayak sesleri, arkasına çömeldiğim duvarın öbür tarafındaki patikadan geçti. Duvarın üzerinden bakınca doğa bilimcinin meyve bahçesinin köşesindeki bir müştemilatın kapısında durduğunu gördüm. Bir kilitte anahtar döndü ve içeri girerken içeriden tuhaf bir tepinme sesi geldi. İçeride yalnızca bir dakika kadar kaldı; sonra anahtarın yeniden döndüğünü duydum ve yanımdan geçip eve yeniden girdi. Konuğunun yanına döndüğünü gördüm; ben de gördüklerimi anlatmak için arkadaşlarımın beklediği yere sessizce sürünerek döndüm.

“Hanımın orada olmadığını mı söylüyorsun Watson?” diye sordu Holmes, raporumu bitirdiğimde.

“Hayır, yok.”

“Mutfak dışında başka hiçbir odada ışık olmadığına göre nerede olabilir?”

“Nerede olduğunu kestiremiyorum.”

Büyük Grimpen Batağı’nın üzerinde yoğun, beyaz bir sisin asılı durduğunu söylemiştim. Sis yavaş yavaş bize doğru sürükleniyor ve o tarafımızda alçak ama kalın ve sınırları belirgin bir duvar gibi yığılıyordu. Ay üzerine vuruyordu ve uzaktaki tepelerin dorukları yüzeyinde taşınan kayalar gibi görünen, pırıl pırıl parlayan büyük bir buz alanına benziyordu. Holmes’ün yüzü ona dönüktü ve onun ağır ağır sürüklenişini izlerken sabırsızca homurdanıyordu.

“Bize doğru geliyor Watson.”

“Bu ciddi mi?”

“Gerçekten çok ciddi; dünyada planlarımı bozabilecek tek şey. Artık pek uzun sürmez. Saat şimdiden on. Başarımız, hatta onun hayatı, sis patikayı kaplamadan önce dışarı çıkmasına bağlı olabilir.”

Başımızın üzerinde gece açık ve güzeldi. Yıldızlar soğuk ve parlak parlıyordu; bir yarım ay da bütün manzarayı yumuşak, belirsiz bir ışıkla yıkıyordu. Önümüzde evin karanlık kütlesi uzanıyordu; testere dişi gibi çatısı ve diken diken bacaları gümüş pullarla bezeli göğe karşı keskin hatlarla belirmişti. Alt kat pencerelerinden çıkan geniş altın ışık şeritleri meyve bahçesinin ve bataklığın üzerine uzanıyordu. Bunlardan biri birden söndü. Hizmetkârlar mutfaktan çıkmıştı. Geriye yalnızca yemek odasındaki lamba kalmıştı; orada iki adam, katil ev sahibi ve hiçbir şeyden haberi olmayan konuk, purolarını içerek hâlâ sohbet ediyorlardı.

Bataklığın yarısını kaplayan o beyaz, yün gibi düzlük her dakika eve biraz daha yaklaşıyordu. İlk ince tülleri şimdiden ışıklı pencerenin altın karesinin üzerinde kıvrılıyordu. Meyve bahçesinin uzak duvarı artık görünmüyordu; ağaçlar beyaz bir buhar girdabının içinden yükseliyordu. Biz bakarken sis çelenkleri evin iki köşesinden sürünerek dolandı ve ağır ağır tek, yoğun bir kütle hâlinde yuvarlandı; üst kat ve çatı onun üzerinde gölgeli bir denizdeki tuhaf bir gemi gibi yüzüyordu. Holmes tutkuyla elini önümüzdeki kayaya vurdu ve sabırsızlıkla ayaklarını yere vurdu.

“Çeyrek saat içinde çıkmazsa patika kapanacak. Yarım saat sonra elimizi önümüzde göremeyeceğiz.”

“Daha geriye, daha yüksek bir yere çekilelim mi?”

“Evet, bence iyi olur.”

Böylece sis kütlesi ilerledikçe biz de önünden geri çekildik; evden neredeyse bir kilometre uzaklaşmıştık ki o yoğun beyaz deniz, üst kenarını ay gümüşlerken, yavaş ve amansızca ilerlemeyi sürdürdü.

“Çok uzaklaşıyoruz,” dedi Holmes. “Bize ulaşamadan yakalanma ihtimalini göze alamayız. Ne pahasına olursa olsun bulunduğumuz yerde durmalıyız.” Dizlerinin üzerine çöktü ve kulağını yere dayadı. “Tanrı’ya şükür, sanırım geldiğini duyuyorum.”

Hızlı adım sesleri bataklığın sessizliğini bozdu. Taşların arasına çömelmiş hâlde önümüzdeki gümüş uçlu sis kütlesine dikkatle baktık. Ayak sesleri yükseldi ve sisin içinden, bir perdenin arasından çıkar gibi, beklediğimiz adam çıktı. Açık, yıldızlı geceye çıkınca şaşkınlıkla etrafına baktı. Sonra patika boyunca hızla geldi, yattığımız yerin yakınından geçti ve arkamızdaki uzun yokuşu tırmanmaya devam etti. Yürürken, huzursuz bir adam gibi durmadan iki omzunun üzerinden geriye bakıyordu.

“Şşt!” diye bağırdı Holmes; bir tabancanın horozunun kalkarken çıkardığı keskin tıkırtıyı duydum. “Dikkat! Geliyor!”

Sürünen o sis kütlesinin kalbinde bir yerden ince, çıtır çıtır, sürekli bir pıtırtı geliyordu. Bulut yattığımız yerden elli metre uzaktaydı ve üçümüz de, kalbinden hangi dehşetin fırlayacağını bilmeden ona dik dik bakıyorduk. Holmes’ün dirseğinin dibindeydim ve bir an yüzüne baktım. Solgun ve muzaffer bir yüzdü; gözleri ay ışığında parıl parıl parlıyordu. Ama birden gözleri kaskatı, sabit bir bakışla ileri fırladı ve dudakları hayretle aralandı. Aynı anda Lestrade bir dehşet çığlığı attı ve kendini yüzüstü yere attı. Ayağa fırladım; uyuşmuş elim tabancamı kavramıştı, zihnim sisin gölgelerinden üzerimize fırlayan o korkunç şekil karşısında felç olmuştu. Bir köpekti bu; kömür karası, kocaman bir köpek, ama ölümlü gözlerin hiç görmediği türden bir köpek. Açık ağzından ateş fışkırıyor, gözleri için için yanan bir parıltıyla parlıyor, burnu, ense tüyleri ve gerdan derisi titreşen alevlerle çevriliydi. Bozulmuş bir beynin sayıklayan rüyalarında bile, sis duvarının içinden üzerimize atılan o karanlık şekilden ve vahşi yüzden daha vahşi, daha dehşet verici, daha cehennemî bir şey düşlenemezdi.

Dev kara yaratık uzun sıçrayışlarla patikadan aşağı atılıyor, dostumuzun ayak izlerini yakından izliyordu. Bu hayalet karşısında öyle felç olmuştuk ki kendimizi toparlayamadan onun yanımızdan geçmesine izin verdik. Sonra Holmes ve ben birlikte ateş ettik; yaratık korkunç bir uluma kopardı; bu, en az bir kurşunun ona isabet ettiğini gösteriyordu. Ama durmadı, sıçrayarak ilerlemeyi sürdürdü. Patikanın çok ilerisinde Sir Henry’nin geriye baktığını gördük; yüzü ay ışığında bembeyazdı, elleri dehşetle havaya kalkmıştı, kendisini avlayan o korkunç şeye çaresizce bakıyordu. Ama köpeğin o acı çığlığı bütün korkularımızı savurup götürmüştü. Yaralanabiliyorsa ölümlüydü; onu yaralayabildiysek öldürebilirdik de. Holmes’ün o gece koştuğu gibi koşan bir adam hiç görmedim. Ayağı çabuk biri olarak bilinirim, ama o beni, benim o ufak tefek profesyoneli geçtiğim kadar geçti. Patikadan yukarı uçarken önümüzden Sir Henry’nin art arda çığlıklarını ve köpeğin derin gürlemesini duyuyorduk. Hayvanın kurbanının üzerine atıldığını, onu yere çaldığını ve gırtlağına saldırdığını görmeye yetiştim. Ama bir sonraki an Holmes tabancasının beş kurşununu birden yaratığın böğrüne boşaltmıştı. Son bir ıstırap ulumasıyla ve havayı ısıran kinli bir çene darbesiyle sırtüstü yuvarlandı, dört ayağıyla öfkeyle havayı tırmaladı ve sonra gevşeyip yan üstü düştü. Nefes nefese eğildim ve tabancamı o korkunç, parıldayan kafaya dayadım; ama tetiğe basmanın bir anlamı yoktu. Dev köpek ölmüştü.

Sir Henry düştüğü yerde baygın yatıyordu. Yakasını yırtıp açtık; hiçbir yara belirtisi olmadığını ve kurtarmanın zamanında yapıldığını görünce Holmes bir şükran duası mırıldandı. Dostumuzun göz kapakları şimdiden titriyordu ve hareket etmek için zayıf bir çaba gösterdi. Lestrade konyak matarasını baronetin dişlerinin arasına soktu ve iki korkmuş göz bize baktı.

“Aman Tanrım!” diye fısıldadı. “Neydi o? Tanrı aşkına neydi o?”

“Ne olursa olsun öldü,” dedi Holmes. “Aile hayaletini bir daha dönmemek üzere toprağa gömdük.”

Önümüzde boylu boyunca yatan yaratık, sırf büyüklüğü ve gücüyle bile korkunçtu. Saf bir kan tazısı değildi, saf bir mastif de değildi; ama ikisinin karışımı gibi görünüyordu: sıska, vahşi ve küçük bir dişi aslan kadar iri. Şimdi ölümün sessizliğinde bile kocaman çenelerinden mavimsi bir alev damlıyor gibiydi ve küçük, çukura kaçmış, acımasız gözlerinin çevresi ateşle çevriliydi. Elimi parlayan burnunun üzerine koydum; elimi kaldırdığımda kendi parmaklarım da karanlıkta için için yanıp parıldıyordu.

“Fosfor,” dedim.

“Ondan yapılmış kurnazca bir karışım,” dedi Holmes, ölü hayvanı koklayarak. “Koku alma gücünü bozabilecek hiçbir kokusu yok. Sizi bu korkuya maruz bıraktığımız için size derin bir özür borçluyuz Sir Henry. Bir köpeğe hazırlıklıydım, ama böyle bir yaratığa değil. Sis de onu karşılamak için bize pek zaman bırakmadı.”

“Hayatımı kurtardınız.”

“Önce onu tehlikeye attıktan sonra. Ayakta durabilecek kadar güçlü müsünüz?”

“Bana o konyaktan bir yudum daha verin, her şeye hazır olurum. İşte! Şimdi kalkmama yardım ederseniz. Ne yapmayı düşünüyorsunuz?”

“Sizi burada bırakmayı. Bu gece başka maceralara uygun değilsiniz. Beklerseniz birimiz sizinle konağa döner.”

Sendeleyerek ayağa kalkmaya çalıştı, ama hâlâ ölü gibi solgundu ve her uzvu titriyordu. Onu bir kayaya kadar götürdük; orada yüzünü ellerinin arasına gömmüş, titreyerek oturdu.

“Şimdi sizi bırakmalıyız,” dedi Holmes. “İşimizin geri kalanı yapılmalı ve her an önemli. Davamız elimizde; şimdi yalnızca adamımızı istiyoruz.

“Onu evde bulma ihtimalimiz binde bir,” diye devam etti, patikadan hızla geri dönerken. “O silah sesleri ona oyunun bittiğini söylemiş olmalı.”

“Epey uzaktaydık; bu sis sesleri boğmuş olabilir.”

“Köpeği geri çağırmak için onun peşinden gitti; bundan emin olabilirsin. Hayır, hayır, şimdiye kadar çoktan gitmiştir! Ama evi arayıp emin olacağız.”

Ön kapı açıktı; içeri daldık ve koridorda bizi karşılayan bunak yaşlı uşağın hayret dolu bakışları arasında odadan odaya koştuk. Yemek odası dışında hiçbir yerde ışık yoktu, ama Holmes lambayı kaptı ve evin araştırılmadık tek köşesini bırakmadı. Kovaladığımız adamdan hiçbir iz göremedik. Ama üst katta yatak odası kapılarından biri kilitliydi.

“Burada biri var,” diye bağırdı Lestrade. “Bir kıpırtı duyuyorum. Açın şu kapıyı!”

İçeriden hafif bir inleme ve hışırtı geliyordu. Holmes kilidin hemen üstüne ayağının tabanıyla bir tekme vurdu ve kapı ardına kadar açıldı. Ellerimizde tabancalarla üçümüz birden odaya daldık.

Ama içeride görmeyi beklediğimiz o gözü dönmüş, meydan okuyan alçağın hiçbir izi yoktu. Bunun yerine öyle tuhaf ve öyle beklenmedik bir şeyle karşılaştık ki bir an ona hayretle bakakaldık.

Oda küçük bir müzeye dönüştürülmüştü; duvarlar boyunca, bu karmaşık ve tehlikeli adamın dinlenme uğraşı olan kelebek ve güve koleksiyonuyla dolu cam kapaklı bir sürü dolap sıralanıyordu. Odanın ortasında, bir zamanlar çatıyı boydan boya geçen eski, kurt yemiş kalasa destek olarak konmuş dikey bir direk vardı. Bu direğe bir insan bağlanmıştı; onu sabitlemek için kullanılan çarşaflara öyle sarılıp sarmalanmıştı ki bir an onun erkek mi kadın mı olduğunu anlayamadık. Bir havlu boğazından dolanıyor ve direğin arkasında bağlanıyordu. Bir başkası yüzünün alt kısmını örtüyordu; onun üstünden iki kara göz, keder, utanç ve korkunç bir soruyla dolu gözler bize bakıyordu. Bir dakika içinde ağzındaki tıkacı söküp attık, bağlarını çözdük ve Bayan Stapleton önümüzde yere yığıldı. Güzel başı göğsüne düşerken boynunda bir kamçı darbesinin açık kırmızı izini gördüm.

“Hayvan!” diye haykırdı Holmes. “Buraya Lestrade, konyak şişen! Onu sandalyeye oturtun! Kötü muameleden ve bitkinlikten bayılmış.”

Gözlerini yeniden açtı.

“O güvende mi?” diye sordu. “Kaçtı mı?”

“Bizden kaçamaz hanımefendi.”

“Hayır, hayır, kocamı kastetmedim. Sir Henry? O güvende mi?”

“Evet.”

“Ya köpek?”

“Öldü.”

Uzun, memnun bir iç çekti.

“Tanrı’ya şükür! Tanrı’ya şükür! Ah, bu alçak! Bakın bana nasıl davrandı!” Kollarını yenlerinden dışarı çıkardı; dehşetle kollarının her yerinin morluklarla benek benek olduğunu gördük. “Ama bu hiçbir şey; hiçbir şey! Onun işkence edip kirlettiği şey benim aklım ve ruhum. Onun sevgisine sahip olduğum umuduna hâlâ tutunabildiğim sürece her şeye katlanabilirdim: kötü muameleye, yalnızlığa, aldatmacayla dolu bir hayata, her şeye. Ama şimdi bunda da onun kandırdığı bir aptal ve aleti olduğumu biliyorum.” Konuşurken tutkulu hıçkırıklara boğuldu.

“Ona iyi niyet beslemiyorsunuz hanımefendi,” dedi Holmes. “O hâlde bize onu nerede bulacağımızı söyleyin. Kötülükte ona hiç yardım ettiyseniz, şimdi bize yardım edin ve böylece kefaretini ödeyin.”

“Kaçabileceği tek bir yer var,” diye cevap verdi. “Bataklığın kalbinde bir adada eski bir kalay madeni var. Köpeğini orada tutuyordu; orada bir sığınağı olsun diye hazırlıklar da yapmıştı. Kaçacağı yer orası.”

Sis kütlesi pencereye beyaz bir yün gibi yaslanmıştı. Holmes lambayı ona doğru tuttu.

“Bakın,” dedi. “Bu gece kimse Grimpen Batağı’na yolunu bulamaz.”

Kadın güldü ve ellerini çırptı. Gözleri ve dişleri vahşi bir neşeyle parıldadı.

“İçeri yolunu bulabilir, ama asla dışarı çıkamaz,” diye bağırdı. “Bu gece yol gösteren çubukları nasıl görecek? Batağın içinden geçen yolu işaretlemek için onları birlikte diktik, o ve ben. Ah, keşke bugün onları sökebilseydim. O zaman onu gerçekten elinize düşürmüş olurdunuz!”

Sis kalkana kadar her türlü takibin boşuna olduğu bizim için açıktı. Bu arada Lestrade’i evin başında bıraktık; Holmes ve ben de baronetle birlikte Baskerville Konağı’na döndük. Stapleton’ların hikâyesi artık ondan saklanamazdı; sevdiği kadın hakkındaki gerçeği öğrendiğinde darbeyi cesurca karşıladı. Ama gecenin maceralarının sarsıntısı sinirlerini paramparça etmişti ve sabah olmadan Dr. Mortimer’in bakımı altında yüksek ateşle sayıklayarak yatıyordu. İkisinin kaderinde, Sir Henry o uğursuz mülkün sahibi olmadan önceki o sağlıklı, dinç adam hâline yeniden gelmeden önce birlikte dünyayı dolaşmak vardı.

Şimdi, uzun süre hayatlarımızı bulandıran ve böylesine trajik bir şekilde sona eren o karanlık korkuları ve belirsiz tahminleri okura paylaştırmaya çalıştığım bu tuhaf anlatının sonuna hızla geliyorum. Köpeğin öldüğü gecenin sabahı sis kalkmıştı ve Bayan Stapleton bizi, batağın içinden bir yol buldukları noktaya götürdü. Bizi kocasının izine ne büyük bir hevesle ve sevinçle yönlendirdiğini görmek, bu kadının hayatının ne kadar korkunç olduğunu anlamamıza yardım etti. Onu, geniş bataklığın içine doğru incelerek uzanan sağlam, turbalı topraktan ince bir yarımadanın üzerinde ayakta bırakıp ilerledik. Yarımadanın ucundan itibaren orada burada dikilmiş küçük bir çubuk, yabancıya yolu kapatan o yeşil yosunlu çukurlar ve pis batakların arasında patikanın bir saz öbeğinden ötekine zikzak çizerek nasıl ilerlediğini gösteriyordu. Kokuşmuş sazlar ve gür, sümüksü su bitkileri yüzlerimize bir çürüme kokusu ve ağır, zehirli bir buhar savuruyordu; yanlış bir adım bizi birden fazla kez, ayaklarımızın çevresinde metrelerce yumuşak dalgalar hâlinde sallanan karanlık, titreyen batağa kalçalarımıza kadar gömdü. Yürürken yapışkan kavrayışı topuklarımızı çekiştiriyordu; içine battığımızda sanki uğursuz bir el bizi o iğrenç derinliklere çekiyor gibiydi; bizi tutan pençe o kadar acımasız ve kararlıydı. O tehlikeli yoldan bizden önce birinin geçtiğine dair yalnızca bir kez bir iz gördük. Onu çamurun içinden yukarıda tutan bir pamuk otu öbeğinin arasından karanlık bir şey çıkıyordu. Holmes onu yakalamak için patikadan dışarı adım atınca beline kadar battı; onu çekip çıkarmak için orada olmasaydık bir daha asla sağlam toprağa ayak basamazdı. Havada eski, siyah bir bot tutuyordu. İç tarafındaki deriye “Meyers, Toronto” yazısı basılmıştı.

“Bir çamur banyosuna değer,” dedi. “Bu, dostumuz Sir Henry’nin kayıp botu.”

“Stapleton kaçarken oraya fırlatmış.”

“Aynen. Köpeği ize sokmak için kullandıktan sonra elinde tutmuştu. Oyunun bittiğini anlayınca hâlâ onu sıkıca tutarak kaçtı. Ve kaçışının bu noktasında onu fırlatıp attı. En azından buraya kadar sağ salim geldiğini biliyoruz.”

Ama tahmin edebileceğimiz çok şey olsa da kaderimizde bundan fazlasını öğrenmek yoktu. Batakta ayak izi bulma şansı yoktu, çünkü yükselen çamur hemen izlerin içine doluyordu; ama sonunda batağın ötesindeki daha sağlam toprağa vardığımızda hepimiz hevesle iz aradık. Ama gözümüze en ufak bir iz bile çarpmadı. Toprak doğruyu söylüyorsa, Stapleton o son gece sisin içinde mücadele ederek ulaşmaya çalıştığı o sığınak adasına hiçbir zaman varamadı. Büyük Grimpen Batağı’nın kalbinde bir yerde, onu içine çeken kocaman batağın pis çamurunun derinliklerinde bu soğuk ve acımasız yürekli adam sonsuza dek gömülü yatıyor.

Vahşi müttefikini sakladığı, bataklıkla çevrili adada onun pek çok izini bulduk. Kocaman bir çark ve yarısı molozla dolu bir kuyu, terk edilmiş bir madenin yerini gösteriyordu. Yanında, kuşkusuz çevredeki bataklığın pis kokusu yüzünden kaçıp gitmiş madencilerin kulübelerinin yıkılmakta olan kalıntıları vardı. Bunlardan birinde bir halka ve zincir ile bir yığın kemirilmiş kemik, hayvanın nerede kapatıldığını gösteriyordu. Moloz arasında üzerine kahverengi bir tüy yumağı yapışmış bir iskelet yatıyordu.

“Bir köpek!” dedi Holmes. “Vallahi, kıvırcık tüylü bir spaniel. Zavallı Mortimer gözdesini bir daha asla göremeyecek. Neyse, burasının bizim henüz çözmediğimiz bir sır barındırdığını sanmıyorum. Köpeğini saklayabiliyordu, ama sesini susturamıyordu; gün ışığında bile duyulması pek hoş olmayan o çığlıklar da buradan geliyordu. Acil bir durumda köpeği Merripit’teki müştemilatta tutabiliyordu; ama bu her zaman bir riskti ve bunu ancak, bütün çabalarının sonu olarak gördüğü o büyük günde yapmaya cesaret etti. Teneke kutudaki bu macun kuşkusuz yaratığın üzerine sürülen ışıklı karışım. Elbette bu fikir ona aile cehennem köpeğinin hikâyesinden ve yaşlı Sir Charles’ı korkutarak öldürme isteğinden geldi. Zavallı mahkûm şeytanın, bataklığın karanlığında izinden sıçrayarak gelen böyle bir yaratığı görünce dostumuz gibi, hatta bizim de yapabileceğimiz gibi koşup çığlık atmasına şaşmamalı. Kurnazca bir hileydi; çünkü kurbanını ölüme sürükleme şansı bir yana, bataklıkta böyle bir yaratığı görse, ki pek çoğu gördü, hangi köylü onu fazla yakından araştırmaya cesaret ederdi? Bunu Londra’da söylemiştim Watson, şimdi yine söylüyorum: şurada yatan adamdan daha tehlikeli bir adamı yakalamaya hiç yardım etmedik.” Uzun kolunu, uzaklaşıp bataklığın kızıl kahve yamaçlarıyla birleşene kadar uzanan yeşil lekeli, benekli kocaman bataklık düzlüğüne doğru salladı.$kitap$, 1828) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('hound-baskervilles', 'tr', 14, $kitap$15. Geriye Bakış$kitap$, $kitap$Kasım sonuydu; Holmes ve ben soğuk ve sisli bir gecede Baker Street’teki oturma odamızda harıl harıl yanan şöminenin iki yanında oturuyorduk. Devonshire ziyaretimizin trajik sonucundan beri son derece önemli iki işle uğraşmıştı. İlkinde, Nonpareil Kulübü’nün ünlü kâğıt oyunu skandalıyla ilgili olarak Albay Upwood’un rezil davranışını ortaya çıkarmıştı. İkincisinde, üvey kızı Matmazel Carère’in ölümüyle ilgili olarak üzerinde asılı duran cinayet suçlamasına karşı bahtsız Madam Montpensier’yi savunmuştu; hatırlanacağı gibi o genç hanım altı ay sonra New York’ta hayatta ve evli olarak bulunmuştu. Arkadaşım bir dizi zor ve önemli vakada elde ettiği başarıdan dolayı çok neşeliydi; bu sayede onu Baskerville gizeminin ayrıntılarını konuşmaya ikna edebildim. Fırsatı sabırla beklemiştim; çünkü vakaların birbirine karışmasına asla izin vermeyeceğini, açık ve mantıklı zihninin şu anki işinden koparılıp geçmişin anılarına dalmayacağını biliyordum. Ama Sir Henry ile Dr. Mortimer Londra’daydı; harap olmuş sinirlerinin iyileşmesi için önerilen o uzun yolculuğa çıkmak üzereydiler. Aynı öğleden sonra bizi ziyaret etmişlerdi; dolayısıyla konunun açılması doğaldı.

“Kendine Stapleton diyen adamın bakış açısından bütün olaylar dizisi basit ve dolaysızdı,” dedi Holmes. “Gerçi başlangıçta onun hareketlerinin gerekçelerini bilmek için hiçbir imkânı olmayan ve gerçeklerin ancak bir kısmını öğrenebilen bize her şey son derece karmaşık görünüyordu. Bayan Stapleton’la iki kez konuşma fırsatım oldu ve vaka artık öyle tamamen aydınlandı ki bizim için sır olarak kalmış bir şey bildiğimi sanmıyorum. Vakalarımın dizinli listesinde B başlığı altında konuyla ilgili birkaç not bulursun.”

“Belki olayların akışını bana hafızandan kısaca anlatırsın.”

“Elbette, ama bütün gerçekleri aklımda tuttuğumu garanti edemem. Yoğun zihinsel yoğunlaşmanın geçmişi silmek gibi tuhaf bir huyu vardır. Davasını avucunun içi gibi bilen ve kendi alanında bir uzmanla tartışabilen bir avukat, mahkemelerde bir iki hafta geçirince hepsinin yeniden kafasından çıkıp gittiğini görür. Benim vakalarım da böyle; her biri bir öncekinin yerini alır ve Matmazel Carère, Baskerville Konağı hatıramı bulanıklaştırdı. Yarın dikkatime başka küçük bir sorun sunulabilir ve o da sırası gelince güzel Fransız hanımı ve rezil Upwood’u yerinden eder. Ama köpek vakasına gelince, olayların akışını olabildiğince doğru anlatacağım; sen de unuttuğum bir şey olursa hatırlatırsın.

“Araştırmalarım hiçbir şüpheye yer bırakmayacak şekilde aile portresinin yalan söylemediğini ve bu herifin gerçekten bir Baskerville olduğunu gösteriyor. Sir Charles’ın küçük kardeşi olan ve kötü bir şöhretle Güney Amerika’ya kaçan, orada bekâr olarak öldüğü söylenen Rodger Baskerville’in oğluydu. Gerçekte Rodger evlenmiş ve tek bir çocuğu olmuştu: gerçek adı babasının adıyla aynı olan bu herif. O da Kosta Rika’nın güzellerinden Beryl Garcia ile evlendi; hatırı sayılır miktarda kamu parasını zimmetine geçirince adını Vandeleur olarak değiştirdi ve İngiltere’ye kaçtı; orada Yorkshire’ın doğusunda bir okul kurdu. Bu özel iş koluna girişmesinin nedeni, eve dönüş yolculuğunda veremli bir öğretmenle tanışmış olması ve bu girişimi başarıya ulaştırmak için bu adamın yeteneğinden yararlanmasıydı. Ama öğretmen Fraser öldü ve iyi başlamış olan okul önce itibarını kaybetti, sonra rezalete battı. Vandeleur’ler adlarını Stapleton olarak değiştirmeyi uygun buldular; o da servetinin kalıntılarını, gelecek planlarını ve böcek bilimine olan merakını İngiltere’nin güneyine getirdi. British Museum’da onun bu konuda tanınmış bir otorite olduğunu ve Vandeleur adının, Yorkshire günlerinde ilk kez tanımladığı belirli bir güveye kalıcı olarak verildiğini öğrendim.

“Şimdi onun hayatının bizim için bu kadar ilgi çekici olan kısmına geliyoruz. Herif belli ki araştırma yapmış ve kendisiyle değerli bir mülk arasında yalnızca iki hayat olduğunu öğrenmişti. Devonshire’a gittiğinde planlarının çok belirsiz olduğuna inanıyorum; ama baştan beri kötü niyetli olduğu, karısını kız kardeşi kimliğiyle yanında götürmesinden belli. Onu bir yem olarak kullanma fikri açıkça şimdiden aklındaydı; gerçi planının ayrıntılarının nasıl düzenleneceğinden emin olmayabilirdi. Sonunda mülke sahip olmak niyetindeydi ve bu amaç için her aleti kullanmaya, her riski göze almaya hazırdı. İlk işi ata evine olabildiğince yakın bir yere yerleşmek, ikincisi de Sir Charles Baskerville ve komşularla dostluk kurmaktı.

“Baronet aile köpeğinden ona kendisi söz etti ve böylece kendi ölümünün yolunu hazırladı. Ona Stapleton demeye devam edeceğim; Stapleton yaşlı adamın kalbinin zayıf olduğunu ve bir şokun onu öldüreceğini biliyordu. Bu kadarını Dr. Mortimer’den öğrenmişti. Sir Charles’ın batıl inançlı olduğunu ve bu korkunç efsaneyi çok ciddiye aldığını da duymuştu. Becerikli zihni hemen ona baroneti öldürmenin ama suçu gerçek katile yüklemenin neredeyse imkânsız olacağı bir yol gösterdi.

“Fikri tasarladıktan sonra onu büyük bir incelikle uygulamaya koydu. Sıradan bir entrikacı vahşi bir köpekle çalışmakla yetinirdi. Yaratığı şeytani göstermek için yapay araçlar kullanmak onun bir dâhilik parıltısıydı. Köpeği Londra’da Fulham Road’daki hayvan satıcıları Ross ve Mangles’tan aldı. Ellerindeki en güçlü ve en vahşi köpekti. Onu Kuzey Devon hattıyla getirdi ve kimsenin dikkatini çekmeden eve götürmek için bataklıkta çok uzun bir yol yürüdü. Böcek avlarında Grimpen Batağı’na girmeyi zaten öğrenmişti ve böylece yaratık için güvenli bir saklanma yeri bulmuştu. Onu orada barındırdı ve fırsatını bekledi.

“Ama fırsat epey gecikti. Yaşlı beyefendi geceleri arazisinin dışına çekilemiyordu. Stapleton birkaç kez köpeğiyle pusuda bekledi, ama boşuna. İşte bu sonuçsuz aramalar sırasında o, daha doğrusu müttefiki, köylüler tarafından görüldü ve şeytan köpek efsanesi yeni bir doğrulama kazandı. Karısının Sir Charles’ı felakete sürükleyeceğini ummuştu, ama bu konuda kadın beklenmedik biçimde bağımsız çıktı. Yaşlı beyefendiyi onu düşmanına teslim edebilecek duygusal bir bağın içine çekmeye çalışmadı. Tehditler, hatta söylemekten üzüntü duyuyorum, dayaklar bile onu yerinden kıpırdatmadı. Bu işe hiç karışmak istemedi ve Stapleton bir süre çıkmaza girdi.

“Güçlüklerinden, ona dostluk duymaya başlamış olan Sir Charles’ın bu bahtsız kadın, Bayan Laura Lyons’ın durumunda onu hayırseverliğinin aracısı yapması tesadüfü sayesinde kurtuldu. Kendini bekâr bir adam olarak tanıtarak kadın üzerinde tam bir etki kazandı ve kocasından boşanırsa onunla evleneceğini ima etti. Sir Charles’ın, kendisinin de aynı görüşteymiş gibi davrandığı Dr. Mortimer’in tavsiyesiyle konaktan ayrılmak üzere olduğunu öğrenince planları birden doruğa ulaştı. Hemen harekete geçmeliydi, yoksa kurbanı elinden kurtulabilirdi. Bu yüzden Bayan Lyons’a, yaşlı adama Londra’ya hareketinden önceki akşam kendisiyle görüşmesi için yalvaran bu mektubu yazması için baskı yaptı. Sonra göze hoş görünen bir gerekçeyle onun gitmesini engelledi ve böylece beklediği fırsatı yakaladı.

“Akşam Coombe Tracey’den arabayla dönerken köpeğini almaya, onu o cehennemî boyasıyla boyamaya ve hayvanı, yaşlı beyefendiyi bekler hâlde bulacağını tahmin etmek için nedeni olduğu kapıya getirmeye yetişti. Sahibinin kışkırttığı köpek bahçe kapısının üzerinden atladı ve çığlık atarak porsuk ağaçlı yoldan kaçan bahtsız baroneti kovaladı. O kasvetli tünelde, alev alev yanan çeneleri ve parlayan gözleriyle kurbanının peşinden sıçrayan o kocaman kara yaratığı görmek gerçekten korkunç bir manzara olmalıydı. Kalp hastalığı ve dehşetten yolun sonunda ölü olarak yere düştü. Baronet yolda koşarken köpek çimenli kenarda kalmıştı; bu yüzden adamın izinden başka iz görünmüyordu. Onu hareketsiz yatarken görünce yaratık büyük ihtimalle onu koklamak için yaklaştı, ama ölü olduğunu görünce yeniden uzaklaştı. Dr. Mortimer’in gerçekten gördüğü izi işte o zaman bıraktı. Köpek geri çağrıldı ve aceleyle Grimpen Batağı’ndaki inine götürüldü; geride yetkilileri şaşırtan, yöreyi korkutan ve sonunda vakayı bizim gözlemimizin alanına getiren bir gizem kaldı.

“Sir Charles Baskerville’in ölümü bu kadar. Şeytani kurnazlığını görüyorsun; çünkü gerçekten de gerçek katile karşı bir dava kurmak neredeyse imkânsız olurdu. Tek suç ortağı onu asla ele veremeyecek biriydi ve hilenin acayip, akıl almaz niteliği onu yalnızca daha etkili kılıyordu. Vakaya karışan iki kadın, Bayan Stapleton ile Bayan Laura Lyons, Stapleton’a karşı güçlü bir şüpheyle baş başa kaldılar. Bayan Stapleton onun yaşlı adama karşı niyetleri olduğunu ve köpeğin varlığını da biliyordu. Bayan Lyons bunların ikisini de bilmiyordu, ama ölümün yalnızca onun bildiği, iptal edilmemiş bir randevunun saatinde gerçekleşmesinden etkilenmişti. Ama ikisi de onun etkisi altındaydı ve onlardan korkması gereken bir şey yoktu. Görevinin ilk yarısı başarıyla tamamlanmıştı, ama daha zor olanı hâlâ duruyordu.

“Stapleton’ın Kanada’daki bir varisin varlığından haberi olmamış olabilir. Her hâlükârda bunu çok yakında dostu Dr. Mortimer’den öğrenecekti; Henry Baskerville’in gelişiyle ilgili bütün ayrıntıları da ondan öğrendi. Stapleton’ın ilk fikri, Kanada’dan gelen bu genç yabancının Devonshire’a hiç gelmeden Londra’da öldürülebileceğiydi. Yaşlı adama tuzak kurmasına yardım etmeyi reddettiğinden beri karısına güvenmiyordu ve onun üzerindeki etkisini kaybetmekten korktuğu için onu uzun süre gözünün önünden ayırmaya cesaret edemiyordu. Onu Londra’ya da bu yüzden yanında götürdü. Öğrendiğime göre Craven Street’teki Mexborough Özel Oteli’nde kalmışlar; burası aslında ajanımın kanıt aramak için uğradığı otellerden biriydi. Burada karısını odasına hapsetti; kendisi de sakal takarak Dr. Mortimer’i Baker Street’e, sonra istasyona ve Northumberland Oteli’ne kadar izledi. Karısı onun planlarından biraz şüpheleniyordu; ama kocasından öyle korkuyordu, acımasız kötü muameleye dayanan bir korku, ki tehlikede olduğunu bildiği adamı uyarmak için ona yazmaya cesaret edemedi. Mektup Stapleton’ın eline düşerse kendi hayatı güvende olmazdı. Sonunda, bildiğimiz gibi, mesajı oluşturacak sözcükleri kesip çıkarma ve adresi değiştirilmiş bir el yazısıyla yazma çaresine başvurdu. Mektup baronete ulaştı ve ona tehlikesine dair ilk uyarıyı verdi.

“Stapleton’ın, köpeği kullanmak zorunda kalırsa onu her zaman izine sokabilmesi için Sir Henry’nin giysilerinden bir parça ele geçirmesi çok önemliydi. Kendine özgü çabukluk ve cüretle hemen buna girişti; otelin ayakkabıcısının ya da oda hizmetçisinin planında ona yardım etmesi için iyi rüşvet aldığından şüphe edemeyiz. Ama tesadüfen onun için ele geçirilen ilk bot yeniydi ve dolayısıyla amacı için işe yaramazdı. Bunun üzerine onu geri gönderdi ve bir başkasını aldı. Bu çok öğretici bir olaydı; çünkü gerçek bir köpekle uğraştığımızı kesin olarak kanıtladı; başka hiçbir varsayım eski bir botu elde etmek için bu kadar kaygılanmayı ve yenisine karşı bu kayıtsızlığı açıklayamazdı. Bir olay ne kadar alışılmadık ve acayipse o kadar dikkatle incelenmeyi hak eder; bir vakayı karmaşıklaştırıyormuş gibi görünen nokta, gerektiği gibi düşünülüp bilimsel olarak ele alındığında, onu aydınlatma ihtimali en yüksek olan noktadır.

“Sonra ertesi sabah dostlarımız bizi ziyaret etti; Stapleton da arabada onları hep izliyordu. Odalarımızı ve görünüşümü bilmesinden ve genel davranışından, Stapleton’ın suç kariyerinin hiç de bu tek Baskerville işiyle sınırlı olmadığını düşünmeye meylediyorum. Son üç yılda batı bölgesinde, hiçbirinde hiçbir suçlunun yakalanmadığı dört büyük hırsızlık olması düşündürücü. Bunların sonuncusu, mayısta Folkestone Court’ta yaşanan, maskeli ve tek başına olan hırsızı gafil avlayan uşağın soğukkanlılıkla tabancayla vurulmasıyla dikkat çekiyordu. Stapleton’ın azalan kaynaklarını bu yolla takviye ettiğinden ve yıllardır gözü dönmüş ve tehlikeli bir adam olduğundan şüphe edemem.

“O sabah elimizden o kadar başarıyla kaçarken onun ne kadar becerikli olduğunun, arabacı aracılığıyla bana kendi adımı geri göndermesinde de ne kadar cüretkâr olduğunun bir örneğini gördük. O andan itibaren Londra’da vakayı benim üstlendiğimi ve dolayısıyla orada kendisi için hiçbir şans olmadığını anladı. Dartmoor’a döndü ve baronetin gelişini bekledi.”

“Bir dakika!” dedim. “Olayların sırasını kuşkusuz doğru anlattın, ama açıklamadan bıraktığın bir nokta var. Sahibi Londra’dayken köpeğe ne oldu?”

“Bu konuya biraz kafa yordum ve kuşkusuz önemli. Stapleton’ın bir sırdaşı olduğu kesin; gerçi bütün planlarını onunla paylaşarak kendini onun eline vermiş olması pek olası değil. Merripit Evi’nde Anthony adında yaşlı bir uşak vardı. Stapleton’larla ilişkisi yıllar öncesine, öğretmenlik günlerine kadar uzanıyor; dolayısıyla efendisiyle hanımının gerçekte karı koca olduğunu biliyor olmalıydı. Bu adam ortadan kayboldu ve ülkeden kaçtı. Anthony’nin İngiltere’de yaygın bir ad olmaması, Antonio’nun ise bütün İspanyol ya da İspanyol-Amerikan ülkelerinde yaygın olması düşündürücü. Adam da Bayan Stapleton gibi iyi İngilizce konuşuyordu, ama tuhaf, peltek bir aksanla. Bu yaşlı adamın, Stapleton’ın işaretlediği patikadan Grimpen Batağı’nı geçtiğini kendim gördüm. Bu yüzden efendisinin yokluğunda köpeğe onun bakmış olması çok muhtemel; gerçi hayvanın hangi amaçla kullanıldığını hiç bilmemiş olabilir.

“Stapleton’lar sonra Devonshire’a gittiler; Sir Henry ve sen de kısa süre sonra onları izlediniz. Şimdi o sırada benim ne durumda olduğuma dair bir söz. Belki hatırlarsın, basılı sözcüklerin yapıştırıldığı kâğıdı incelerken filigranı yakından aramıştım. Bunu yaparken kâğıdı gözlerime birkaç santim yaklaştırdım ve beyaz yasemin denen kokunun hafif bir esintisini fark ettim. Bir suç uzmanının birbirinden ayırt edebilmesi çok gerekli olan yetmiş beş parfüm vardır ve kendi deneyimimde birden fazla kez vakalar onların hemen tanınmasına bağlı olmuştur. Koku bir hanımın varlığına işaret ediyordu ve düşüncelerim şimdiden Stapleton’lara yönelmeye başladı. Böylece daha batıya gitmeden köpekten emin olmuş ve suçluyu tahmin etmiştim.

“Benim oyunum Stapleton’ı gözetlemekti. Ama seninle birlikte olsaydım bunu yapamayacağım açıktı, çünkü o keskin bir şekilde tetikte olurdu. Bu yüzden sen de dahil herkesi aldattım ve Londra’da olduğum sanılırken gizlice buraya geldim. Çektiğim sıkıntılar senin hayal ettiğin kadar büyük değildi; gerçi böyle önemsiz ayrıntılar hiçbir zaman bir vakanın araştırılmasını engellememelidir. Çoğunlukla Coombe Tracey’de kaldım ve bataklıktaki kulübeyi ancak olay yerine yakın olmam gerektiğinde kullandım. Cartwright benimle gelmişti ve köylü çocuğu kılığında bana çok yardımcı oldu. Yiyecek ve temiz çamaşır için ona bağımlıydım. Ben Stapleton’ı gözetlerken Cartwright da sık sık seni gözetliyordu; böylece bütün ipleri elimde tutabildim.

“Raporlarının bana hızla ulaştığını, Baker Street’ten Coombe Tracey’ye hemen iletildiğini sana zaten söyledim. Bana çok yararlı oldular; özellikle de Stapleton’ın tesadüfen doğru söylediği o hayat hikâyesi parçası. Adamın ve kadının kimliğini saptayabildim ve sonunda tam olarak ne durumda olduğumu öğrendim. Vaka, kaçak mahkûm olayı ve onunla Barrymore’lar arasındaki ilişki yüzünden epey karmaşıklaşmıştı. Bunu da çok etkili bir biçimde sen aydınlattın; gerçi ben de kendi gözlemlerimden aynı sonuçlara varmıştım.

“Beni bataklıkta bulduğunda bütün iş hakkında eksiksiz bir bilgim vardı, ama bir jüriye götürülebilecek bir davam yoktu. Stapleton’ın o gece Sir Henry’ye karşı giriştiği ve bahtsız mahkûmun ölümüyle sonuçlanan girişimi bile adamımıza karşı cinayeti kanıtlamada bize pek yardımcı olmadı. Onu suçüstü yakalamaktan başka çare yok gibiydi; bunu yapmak için de Sir Henry’yi, yalnız ve görünüşte korumasız hâlde, yem olarak kullanmak zorundaydık. Öyle yaptık ve müvekkilimizin ağır bir şok geçirmesi pahasına davamızı tamamlamayı ve Stapleton’ı yok oluşa sürüklemeyi başardık. Sir Henry’nin buna maruz kalması, itiraf etmeliyim ki vakayı yönetişimde bir kusurdur; ama hayvanın sergilediği korkunç ve felç edici manzarayı önceden görmemizin hiçbir yolu yoktu; onun bu kadar kısa sürede üzerimize atılmasını sağlayan sisi de tahmin edemezdik. Amacımıza, hem uzman hekimin hem de Dr. Mortimer’in bana geçici olacağını temin ettikleri bir bedelle ulaştık. Uzun bir yolculuk dostumuzun yalnızca harap olmuş sinirlerinden değil, yaralanmış duygularından da kurtulmasını sağlayabilir. Hanıma olan aşkı derin ve içtendi; bu kara işin en hüzünlü yanı onun için ondan aldatılmış olmasıydı.

“Geriye yalnızca kadının baştan sona oynadığı rolü belirtmek kalıyor. Stapleton’ın onun üzerinde aşk ya da korku olabilecek, büyük ihtimalle de ikisi birden olan bir etki kurduğundan şüphe edilemez; çünkü bunlar hiç de birbiriyle bağdaşmayan duygular değildir. En azından bu etki tamamen işe yarıyordu. Onun emriyle kız kardeşi olarak görünmeye razı oldu; gerçi adam onu doğrudan cinayete ortak etmeye çalıştığında kadın üzerindeki gücünün sınırlarını gördü. Kocasını suç altında bırakmadan yapabileceği ölçüde Sir Henry’yi uyarmaya hazırdı ve bunu tekrar tekrar yapmaya çalıştı. Stapleton’ın kendisi kıskançlık duyabilen biri gibi görünüyor; baronetin hanıma kur yaptığını görünce, bu kendi planının bir parçası olsa bile, kendine hâkim tavrının o kadar ustaca gizlediği ateşli ruhunu ortaya koyan tutkulu bir patlamayla araya girmekten kendini alamadı. Yakınlığı teşvik ederek Sir Henry’nin sık sık Merripit Evi’ne gelmesini ve er ya da geç istediği fırsatı bulmasını garantiye aldı. Ama kriz günü karısı birden ona karşı döndü. Mahkûmun ölümü hakkında bir şeyler öğrenmişti ve Sir Henry’nin yemeğe geleceği akşam köpeğin müştemilatta tutulduğunu biliyordu. Kocasını tasarladığı suçla yüzleştirdi ve ardından, adamın ona ilk kez aşkında bir rakibi olduğunu gösterdiği korkunç bir sahne yaşandı. Kadının sadakati bir anda acı bir nefrete dönüştü ve adam onun kendisini ele vereceğini gördü. Bu yüzden Sir Henry’yi uyarma fırsatı bulamasın diye onu bağladı; kuşkusuz bütün yöre baronetin ölümünü ailesinin lanetine bağladığında, ki kesinlikle öyle yapacaklardı, karısını olup biteni kabul etmeye ve bildikleri hakkında susmaya yeniden razı edebileceğini umuyordu. Bana kalırsa bu konuda her hâlükârda yanlış hesap yaptı; biz orada olmasaydık bile sonu yine de mühürlenmiş olurdu. İspanyol kanı taşıyan bir kadın böyle bir haksızlığı o kadar kolay bağışlamaz. Şimdi sevgili Watson, notlarıma bakmadan bu tuhaf vaka hakkında sana daha ayrıntılı bir açıklama yapamam. Esaslı bir şeyin açıklanmadan kaldığını sanmıyorum.”

“Sir Henry’yi, yaşlı amcasına yaptığı gibi o umacı köpeğiyle korkutarak öldürmeyi umamazdı.”

“Hayvan vahşi ve yarı aç bırakılmıştı. Görünüşü kurbanını korkudan öldürmese bile en azından gösterebileceği direnişi felç ederdi.”

“Kuşkusuz. Geriye yalnızca bir güçlük kalıyor. Stapleton mirasa konsaydı, kendisinin, yani varisin, mülkün bu kadar yakınında başka bir adla, kimseye haber vermeden yaşamış olmasını nasıl açıklayabilirdi? Şüphe ve soruşturmaya yol açmadan mülkü nasıl talep edebilirdi?”

“Çetin bir güçlük bu; korkarım onu benim çözmemi beklemekle fazla şey istiyorsun. Geçmiş ve şimdi araştırma alanımın içinde; ama bir insanın gelecekte ne yapacağı cevaplanması zor bir sorudur. Bayan Stapleton kocasının bu sorunu birkaç kez tartıştığını duymuş. Üç olası yol varmış. Mülkü Güney Amerika’dan talep edebilir, kimliğini oradaki İngiliz yetkilileri önünde kanıtlayabilir ve böylece servete İngiltere’ye hiç gelmeden konabilirdi; ya da Londra’da bulunması gereken kısa süre boyunca özenli bir kılık değiştirebilirdi; ya da yine bir suç ortağına kanıtları ve belgeleri verip onu varis olarak ortaya sürebilir ve gelirinin bir kısmı üzerinde hak iddia etmeyi sürdürebilirdi. Onun hakkında bildiklerimizden, bu güçlükten bir çıkış yolu bulacağından şüphe edemeyiz. Şimdi sevgili Watson, birkaç haftadır ağır bir iş temposu içindeyiz; sanırım bir akşam olsun düşüncelerimizi daha hoş yönlere çevirebiliriz. Les Huguenots operası için bir locam var. De Reszke kardeşleri dinledin mi? O hâlde yarım saat içinde hazır olmanı rica edebilir miyim? Yolda Marcini’nin lokantasına uğrayıp hafif bir akşam yemeği yeriz.”

SON$kitap$, 1737) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
