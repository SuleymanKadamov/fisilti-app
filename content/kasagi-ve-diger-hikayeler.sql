-- Ömer Seyfettin (1884–1920) — Kaşağı ve Diğer Hikâyeler
-- Kaynak: tr.wikisource.org (kamu malı metinler). Bu dosya otomatik hazırlandı.
begin;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('kasagi-ve-diger-hikayeler', 'Ömer Seyfettin', array['klasik','roman']::text[], '#8A3B2E', '#F6E3D3', null, $kitap${"tr":"Ömer Seyfettin'in en sevilen hikâyeleri bir arada: çocukluğun vicdan azabını anlatan Kaşağı'dan Pembe İncili Kaftan'a, Diyet'ten Forsa'ya on altı unutulmaz hikâye.","en":"Ömer Seyfettin's best-loved short stories in one volume: sixteen unforgettable tales, from the childhood remorse of The Curry Comb to The Pink Pearl Kaftan.","uz":"Umar Sayfiddinning eng sevimli hikoyalari bir kitobda: Qashovdan Pushti marvaridli kaftangacha o'n olti unutilmas hikoya."}$kitap$::jsonb, true, -1)
  on conflict (id) do update set author = excluded.author, categories = excluded.categories, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('kasagi-ve-diger-hikayeler', 'tr', 'Kaşağı ve Diğer Hikâyeler') on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'kasagi-ve-diger-hikayeler' and lang = 'tr';
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 0, $kitap$Kaşağı$kitap$, $kitap$Ahırın avlusunda oynarken aşağıda, gümüş söğütler altında görünmeyen derenin hazin şırıltısını işitirdik. Evimiz iç çitin büyük kestane ağaçları arkasında kaybolmuş gibiydi. Annem, İstanbul'a gittiği için benden bir yaş küçük olan kardeşim Hasan'la artık Dadaruh'un yanından hiç ayrılmıyorduk. Bu, babamın seyisi, ihtiyar bir adamdı. Sabahleyin erkenden ahıra koşuyorduk. En sevdiğimiz şey atlardı. Dadaruh'la beraber onları suya götürmek, çıplak sırtlarına binmek, ne doyulmaz bir zevkti. Hasan korkar, yalnız binemezdi. Dadaruh onu kendi önüne alırdı. Torbalara arpa koymak, yemliklere ot doldurmak, gübreleri kaldırmak eğlenceli bir oyundan ziyade, bizim hoşumuza gidiyordu. Hele tımar... Bu en zevkli şeydi. Dadaruh eline kaşağıyı alıp işe başladı mı, tıpkı... tık... tık... tık... tıpkı bir saat gibi... yerimde duramaz:

— Ben de yapacağım! diye tuttururdum.

O vakit Dadaruh, beni Tosun'un sırtına koyar, elime kaşağıyı verir,

— Hadi yap! derdi.

Bu demir aleti hayvanın üstüne sürter, fakat o uyumlu tıkırtıyı çıkaramazdım.

— Kuyruğunu sallıyor mu?

— Sallıyor.

— Hani bakayım?..

Eğilirdim, uzanırdım. Lakin atın sağrısından kuyruğu görünmezdi.

Her sabah ahıra gelir gelmez,

— Dadaruh, tımarı ben yapacağım, derdim.

— Yapamazsın.

— Niçin?

— Daha küçüksün de ondan...

— Yapacağım.

— Büyü de öyle.

— Ne vakit?

— Boyun at kadar olduğu vakit.

— .....

At, ahır işlerinde yalnız tımarı beceremiyordum. Boyum atın karnına bile varmıyordu. Halbuki en keyifli, en eğlenceli şey buydu. Sanki kaşağının muntazam tıkırtısı Tosun'un hoşuna gidiyor, kulaklarını kısıyor, kuyruğunu kocaman bir püskül gibi sallıyordu. Tam tımar biteceğine yakın huysuzlanır, o zaman Dadaruh, "Höyt.." diye sağrısına bir tokat indirir, sonra öteki atları tımara başlardı. Ben bir gün yalnız başıma kaldım. Hasan'la Dadaruh dere kenarına inmişlerdi. İçimde bir tımar etmek hırsı uyandı. Kaşağıyı aradım, bulamadım. Ahırın köşesinde Dadaruh'un penceresiz küçük bir odası vardı. Buraya girdim. Rafları aradım. Eyerlerin arasına falan baktım. Yok, yok! Yatağın altında, yeşil tahtadan bir sandık duruyordu. Onu açtım. Az daha sevincimden haykıracaktım. Annemin bir hafta önce İstanbul'dan gönderdiği hediyeler içinden çıkan fakfon kaşağı, pırıl pırıl parlıyordu. Hemen kaptım. Tosun'un yanına koştum. Karnına sürtmek istedim. Rahat durmuyordu.

— Galiba acıtıyor? dedim.

Gümüş gibi parlayan bu güzel kaşağının dişlerine baktım. Çok keskin, çok sivriydi. Biraz köreltmek için duvarın taşlarına sürtmeye başladım. Dişleri bozulunca tekrar tecrübe ettim. Gene atların hiçbiri durmuyordu. Kızdım. Öfkemi sanki kaşağıdan çıkarmak istedim. On adım ilerdeki çeşmeye koştum. Kaşağıyı yalağın taşına koydum. Yerden kaldırabileceğim en ağır bir taş bularak üstüne hızlı hızlı indirmeye başladım. İstanbul'dan gelen, ihtimal, Dadaruh'un kullanmaya kıyamadığı bu güzel kaşağıyı ezdim, parçaladım. Sonra yalağın içine attım.
Babam, her sabah dışarıya giderken bir kere ahıra uğrar, öteye beriye bakardı. Ben o gün gene ahırda yalnızdım. Hasan evde hizmetçimiz Pervin'le kalmıştı. Babam çeşmeye bakarken, yalağın içinde kırılmış kaşağıyı gördü; Dadaruh'a haykırdı:

— Gel buraya!

Nefesim kesilecekti, bilmem neden, çok korkmuştum. Dadaruh şaşırdı, kırılmış kaşağı meydana çıkınca, babam bunu kimin yaptığını sordu. Dadaruh:

— Bilmiyorum, dedi.

Babamın gözleri bana döndü, daha bir şey sormadan:

— Hasan dedim.

— Hasan mı?

— Evet, dün Dadaruh uyurken odaya girdi. Sandıktan aldı. Sonra yalağın taşında ezdi.

— Niye Dadaruh'a haber vermedin?

— Uyuyordu.

— Çağır şunu bakayım.

— .....

Çitin kapısından geçtim. Gölgeli yoldan eve doğru koştum. Hasan'ı çağırdım. Zavallının bir şeyden haberi yoktu. Koşarak arkamdan geldi. Babam pek sertti. Bir bakışından ödümüz kopardı. Hasan'a dedi ki:
— Eğer yalan söylersen seni döverim!
— Söylemem.
— Pekala, bu kaşağıyı niye kırdın?
Hasan, Dadaruh'un elinde duran alete şaşkın şaşkın baktı! Sonra sarı saçlı başını sarsarak:
— Ben kırmadım, dedi.
— Yalan söyleme, diyorum.
— Ben kırmadım.
Babam tekrar:
— Doğru söyle, darılmayacağım. Yalan çok fenadır, dedi.
Hasan, inkârında inat etti. Babam hiddetlendi. Üzerine yürüdü, "Utanmaz yalancı" diye yüzüne bir tokat indirdi.
— Götür bunu eve; sakın bunu bir daha buraya sokma. Hep Pervin'le otursun! diye haykırdı.
Dadaruh, ağlayan kardeşimi kucağına aldı. Çitin kapısına doğru yürüdü. Artık ahırda hep yalnız oynuyordum. Hasan evde mahpustu. Annem geldikten sonra da affedilmedi. Fırsat düştükçe, "O yalancı" derdi babam. Hasan yediği tokat aklına geldikçe ağlamaya başlar, güç susardı. Zavallı anneciğim benim iftira atabileceğime hiç ihtimal vermiyordu. "Aptal Dadaruh, atlara ezdirmiş olmasın?" derdi.

Ertesi sene annem, yazın gene İstanbul'a gitti. Biz yalnız kaldık. Hasan'a ahır hâlâ yasaktı. Geceleri yatakta atların ne yaptıklarını, tayların büyüyüp büyümediğini bana sorardı. Bir gün birdenbire hastalandı. Kasabaya at gönderildi. Doktor geldi. "Kuşpalazı" dedi. Çiftlikteki köylü kadınlar eve üşüştüler. Birtakım kuşlar getiriyorlar, kesip kardeşimin boynuna sarıyorlardı. Babam yatağın başucundan hiç ayrılmıyordu.
Dadaruh çok durgundu. Pervin hüngür hüngür ağlıyordu.

— Niye ağlıyorsun? diye sordum.

— Kardeşin hasta.

— İyi olacak.

— İyi olmayacak.

— Ya ne olacak?

— Kardeşin ölecek! dedi.

— Ölecek mi?

Ben de ağlamaya başladım. O hastalandığından beri Pervin'in yanında yatıyordum. O gece hiç uyuyamadım. Dalar dalmaz, Hasan'ın hayali gözümün önüne geliyor, "İftiracı! İftiracı!" diye karşımda ağlıyordu.
Pervin'i uyandırdım.

— Ben Hasan'ın yanına gideceğim, dedim.

— Niçin?

— Babama bir şey söyleyeceğim.

— Ne söyleyeceksin?

— Kaşağıyı ben kırmıştım, onu söyleyeceğim.

— Hangi kaşağıyı?

— Geçen seneki. Hani babamın Hasan'a darıldığını...

Lafımı tamamlayamadım. Derin hıçkırıklar içinde boğuluyordum. Ağlaya ağlaya Pervin'e anlattım. Şimdi babama söylersem, Hasan da duyacak belki beni affedecekti.

— Yarın söylersin, dedi.

— Hayır, şimdi gideceğim.

— Şimdi baban uyuyor, yarın sabah söylersin. Hasan da uyuyor. Onu öpersin, ağlarsın, seni affeder.

— Pekala!

— Haydi şimdi uyu!

— .....

Sabaha kadar gene gözlerimi kapayamadım. Hava henüz ağarırken Pervin'i uyandırdım. Kalktım. Ben içimdeki zehirden vicdan azabını boşaltmak için acele ediyordum. Yazık ki, zavallı masum kardeşim, o gece ölmüştü. Sofada çiftlik imamıyla Dadaruh'u ağlarken gördük. Babamın dışarıya çıkmasını bekliyorlardı.$kitap$, 352);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 1, $kitap$Pembe İncili Kaftan$kitap$, $kitap$Büyük kubbeli serin Dîvan, bugün daha sakin, daha gölgeliydi. Pencerelerden süzülen mavi, mor, sincâbî bahar ışıkları, çinilerinin yeşil derinliklerinde birikiyor, koyulaşıyordu. Yüksek ipek şiltelere diz çökmüş yorgun vezirler, önlerindeki halının renkli nakışlarına bakıyorlar, uzun beyaz sakalını zayıf eliyle tutan ihtiyar sadrazamın sönük gözleri, gayet uzak, gayet karanlık şeyler düşünüyor gibi, mevcûd olmayan noktalara dalıyordu.

— Cesur bir adam lazım; paşalar... dedi. Biz onun sırmalara, altınlara, elmaslara garkederek gönderdiği elçisine, padişahımızın elini öptürmedik; ancak diz öpmesine müsaade ettik. Şüphesiz o da mukâbele etmeye kalkacak.

— Şüphesiz.

— Hiç şüphesiz.

— Mutlaka...

Kubbealtı vezirlerinin tamamıyla kendi fikrinde olduğunu anlayan sadrazam, düşündüğünü daha açık söyledi:

— O halde bizden elçi gidecek adamın çok cesur olması lazım! Öyle bir adam ki, ölümden korkmasın. Devletin şânına dokunacak hareketlere karşı koysun. Ölüm korkusuyla, uğrayacağı hakaretlere boyun eğmesin...

— Evet!

— Hay hay.

— Çok doğru...

Sadrazam, sakalından çektiği elini dizine dayadı. Doğruldu. Başını kaldırdı. Parlak tuğları ürperen vezirlere ayrı ayrı baktı:

— Haydi öyleyse... Bir cesur adam bulun, dedi. Hâcegân'dan, Enderun'dan, Dîvan'dan benim aklıma böyle gözü pek bir adam gelmiyor. Siz de düşünün bakalım.

— ..... Kaldım...

— .....

— .....

— .....

Sofu, sulhperver, sakin padişahın koca devletine sessiz, küçük bir dimağ olan Dîvan düşünmeye başladı.

Bu elçi, yedi sene sonra takdirin "Yavuz" namındaki yaman sillesiyle her gururunun, her cinayetinin cezasını bir anda gören İsmail-i Safevî'ye gönderilecekti! Şehzadeliğini ata binmekten, cirit oynamaktan, silah kullanmaktan ziyade, kitapla geçiren Bayezid-i Veli'nin tabiatı son derece halimdi. Yalnız şiiri, hikmeti, tassavvufu sever; muharebeden, mücadeleden nefret ederdi. Vezirler, sevgili padişahlarının sükûnunu bozmamayı en büyük vazifeleri sanırlardı. Bununla beraber hudutlarda yine kavganın arkası alınamıyordu. Bosna, Eflak, Karaman, Belgrad, Transilvanya, Hırvatistan, Venedik seferleri birbirini takip ediyor; Modon, Koron, Zonkiyo, Santamavro fetholunuyordu. Sanki İstanbul Fâtihi'nin azmiyle dehası -tahta geçer geçmez babasının heykelini "gölgesi yere düşüyor" diye kırdırıp sevaba girmeye kalkan- zâhit halefinin zamanında da sönmüyor; sönmez bir alev, ezeli bir ruh gibi yaşıyordu. Rahat istendikçe, gaile gaile üstüne çıkıyordu. Hele şark... Kan içinde, ateş, zulüm içinde kıvranıyordu. Yıkılan, sönen Akkoyunlu hanedanının enkazı üstünde Şah İsmail serseri bir saltanat kurmuştu. Geçtiği yerlerde dikili ağaç bırakmayan, babasıyla büyük babası Cüneyd'in intikamını aldığı için delice bir gurura kapılan bu kudurmuş Şah, akla gelmedik canavarlarla sağına, soluna saldırıyordu. Kendine iltica eden tarafları bile çağırdığı ziyafette, yemekmiş gibi, kaynattırdığı büyük kazanlara atıp söğüş yapan, mağlup ettiği Özbek padişahının kafatasıyla şarap içen bu gaddar Şah, dünyada hakikaten eşi görülmemiş bir zalimdi. Bayezid Dîvanı'nın edib, sakin, haluk, dindar vezirleri, onun vahşetlerini hatırlamaya tahammül edemezlerdi. Bu zalim, bir gün mutlaka bizim hududumuza da tecavüz edecek, şark eyaletlerini zapta kalkacaktı. Bunu herkes biliyordu. Geçen yıl Zülkadriye hâkimi Alâüddevle'den nikâhla kızını istemişti. Alâüddevle kızını vermedi. İsmail, uğradığı bu red hakaretinden hiddetlendi; intikam için padişahın toprağından geçti. Müdafaasız Zülkadriye arazisine girdi, Diyarbekir, Harput kalelerini aldı. Sarp bir dağa kaçan Alâüddevle'nin oğlu ile iki torunu eline esir düştü. Şah İsmail, bu zavallıları ateşte kızartıp kebap ettirdi. Etlerini kuzu gibi yedi. Böyle bir vahşet şarkta yeni duyuluyordu. Cenk istemeyen padişah, Ankara'ya, Yahya Paşa kumandasında bir ordu göndermekten başka bir şey yapmadı. Bu şah, zalim olduğu kadar da kurnazdı. Osmanlı toprağına geçtiği için özür diliyor, birbiri arkasına elçiler gönderiyordu. O vakit Trabzon valisi bulunan Şehzade Yavuz, babası gibi sabredememiş, Tebriz hududunu geçmiş; Bayburd'a, Erzincan'a kadar her tarafı talan etmiş, hatta Şah'ın kardeşi İbrahim'i esir almıştı. İsmail'in elçisi şimdi bu tecavüzden de şikayet ediyor; Osmanlı toprağına son akınlarının, padişahın devletine karşı değil, sırf Alâüddevle aleyhine olduğunu tekrarlıyordu. İşte Dîvan'da bu kurnaz, bu zalim, gaddar türediye gönderilecek münasip bir elçi bulunamıyordu; çünkü kendini Osmanlı hakanıyla bir tutan, hatta bütün şarkta cihangirlik kuran bu serseri, karşısında devleti temsil edecek adama karşı şüphesiz birçok münasebetsizlikler edecek; münasebetsizliklerine mükâbele edeni ihtimal kazığa vuracak, derisini yüzecek, akla gelmedik kaba bir vahşetle öldürecekti. Sadrazamın sağındaki, deminden beri, bir mezar taşı gibi hareketsiz duran, kırmızı tuğlu kavuk yerinden oynadı. Yavaş yavaş sola döndü:

— Ben tam bu elçiliğe münasip bir adam biliyorum, dedi. Babası benim yoldaşımdı, ama devlet memuriyeti kabul etmez.

— Kim?

— Muhsin Çelebi.

Sadrazam bu adamı tanımıyordu. Sordu:

— Burada mı oturuyor?

— Evet

— Ne iş yapıyor?

— Biraz zengindir. Vaktini okumakla geçirir. Tanımazsınız efendim. Hiç büyüklerle ülfet etmez. İkbâl istemez.

— Neye?

— Bilmem ama, belki "zevâli var" diye.

— Tuhaf...

— Fakat çok cesurdur. Doğrudan ayrılmaz. Ölümden çekinmez. Birçok defa gaza etmiştir. Yüzünde kılıç yaraları vardır.

— Bize elçi olmaz mı?

— Bilmem.

— Bir kere kendisini görsek...

— Bilmem, çağırınca ayağınıza gelir mi?

— Nasıl gelmez?

— Gelmez işte... Dünyaya minneti yoktur. Şahla gedâ nazarında birdir.

— Devletini sevmez mi?

— Sever sanırım.

— O halde biz de kendimiz için değil, devletine hizmet için çağırırız.

— Tecrübe buyurun efendim.

Sadrazam, o akşam kethüdâ sını Muhsin Çelebi'nin Üsküdar'daki evine gönderdi. Devlete, millete dair bir maslahat için kendisiyle konuşacağını, yarın mutlaka tereddüt etmeyip gelmesini yazıyordu.

Sabah namazından sonra sarayının selamlığında, Hint kumaşından ağır perdeli küçük, loş bir odada kâtibinin bıraktığı kağıtları okurken, sadrazama, Muhsin Çelebi'nin geldiğini haber verdiler.

— Getirin buraya, dedi.

İki dakika geçmeden odanın sedef kakmalı ceviz kapısından pala bıyıklı, iri, levent, şen bir adam girdi. İnce siyah kaşlarının altında iri gözleri parlıyordu. Belindeki silahlık boştu. Bütün kullarının tekâpû suna, secdesine alışan sadrazam, bir an, eteğine kapanılmasını bekledi. Oturduğu mor çuha kaplı sedirin daima öpülen ağır sırma saçağındaki yumağı, altından, içi boş küçük bir kafa gibi şaşkın duruyordu. Sadrazam söyleyecek bir şey bulamadı. Böyle göğsü ileride kabarık, başı yukarı kalkık bir adamı ömründe ilk defa görüyordu. Kubbe vezirleri bile huzurunda iki büklüm dururlardı. Muhsin Çelebi, gayet tabii bir sesle sordu:

— Beni istetmişsiniz, ne söyleyeceksiniz efendim?

— Şey...

— Buyrunuz efendim.

— Buyur oğlum, şöyle bir otur da...

Muhsin Çelebi, çekinmeden, sıkılmadan, ezilip büzülmeden, gayet tabii bir hareketle kendine gösterilen şilteye oturdu. Sadrazam hâlâ ellerinde tuttuğu kıvrık kağıtlara bakarak içinden: "Ne biçim adam? Acaba deli mi?" diyordu. Halbuki... Hayır. Bu çelebi gayet akıllı bir insandı! Merde, namerde muhtaç olmayacak kadar bir serveti vardı. Çamlıca ormanının arkasındaki büyük mandıra ile büyük çiftliğini işletir, namusuyla yaşar, kimseye eyvallah etmezdi. Fukaraya, zayıflara, gariplere bakar; sofrasında hiç misafir eksik olmazdı. Dindardı. Ama mutaassıp değildi. Din, millet, padişah aşkını kalbinde duyanlardandı. Devletinin büyüklüğünü, kudsiliğini anlardı. Yegane mefkûre si: "Allah'tan başka kimseye secde etmemek, kula kul olmamak"tı... İlmi, kemali herkesçe malumdu. İbn-i Kemal ondan bahsederken "Beni okutur!" derdi. Şairdi. Lâkin ömründe daha bir kaside yazmamıştı. Hatta böyle methiyeleri okumazdı bile... Yaşı kırkı geçiyordu. Önünde açılan ikbal yollarından daha hiçbirine sapmamıştı. Bu altın kaldırımlı, mîna çiçekli, cenneti andıran nuranî yolların nihayetinde daima "kirli bir etek mihrabı" bulunduğunu bilirdi. İnsanlık onun nazarında çok yüksek, çok büyüktü. İnsan, arzın üzerinde Allah'ın bir halefiydi. Allah, insana kendi ahlakını vermek istemişti. İnsan, her mevcudun fevkinde idi. Kuyruğunu sallaya sallaya efendisinin pabuçlarını yalayan köpeğe tabasbus pek yakışırdı; ama, insana... Muhsin Çelebi, her türlü zilleti hazmederek ikbal tepelerine iki büklüm tırmanan maskara harislerden, izzetinefissiz kölelerden, zâhifeler gibi yerlerde sürünen mülevves esirlerden nefret ederdi. Hatta bunları görmemek için merdümgiriz olmuştu. Yalnız muharebe zamanları Guraba Bölüklerine kumandanlık için meydana çıkardı. Huzurda serbest, tabii oturuşu sadrazamı çok şaşırttı. Ama, kızdırmadı:

— Tebriz'e bir elçi göndermek istiyoruz. Tarafımızdan sen gider misin, oğlum?

— Ben mi?

— Evet.

— Ne münasebet?

— Aradığımız gibi bir adam bulamıyoruz da...

— Ben şimdiye kadar devlet mansıbına girmedim.

— Niçin girmedin?

Muhsin Çelebi biraz durdu. Yutkundu. Gülümsedi:

— Çünkü ben boyun eğmem, el etek öpmem, dedi; halbuki zamanın devletlileri mevkilerine hep boyun eğip, el etek hatta ayak öpüp, bin türlü tabasbusla, riya ile, tekâpu ile çıktıklarından etraflarına daima hep bu zelil mazilerinin çirkin hareketlerini tekrarlayanları toplarlar. Gözdeleri, nedimleri, himaye ettikleri, hep denî riyakarlar, ahlâksız müdâhinler, namussuz maskaralar, haysiyetsiz dalkavuklardır. Mert, doğru, izzetinefis sahibi, hür, vicdanının sesine kulak veren bir adam gördüler mi, hemen garez olur, mahvına çalışırlar. Gedik Ahmed Paşa niçin hançerlendi, paşam?

— ....

Sadrazam yavaşça dişlerini sıktı. Gözlerini süzdü. Tuttuğu kağıdı buruşturdu. Hiddetlenemiyordu. Ama hiddetlendiği zamanlarda olduğu gibi yanaklarına bir titreme geldi. Vezirken değil, hatta daha beylerbeyi iken bile karşısında akranlarından kimse böyle dümdüz laf söyleyememişti. Tekrar "Acaba deli mi?" diye düşündü. Deli değilse... Bu ne küstahlıktı. Bu derece küstahlık, "nizamı âleme" muhalif değil miydi? Gözlerini daha beter süzdü. İçinden, "Şunun başını vurdursam..." dedi. Kapıcılara bağırmak için ağzını açacaktı. Ansızın vicdanının -neresi olduğu bilinmeyen bir yerinden gelen- derin sesini işitti: "İşte, sen de tabasbus, riya, tekâpu yollarından yükselenler gibi, serbest, düz, bir lafı çekemiyorsun! Sen de karşında mert bir insan değil, ayaklarını yalayan bir köpek, zilletinin altında iki kat olmuş bir maskara, bir rezil istiyorsun!" Süzgün gözlerini açtı. Avucunda sıktığı kağıdı yanına koydu. Tekrar Muhsin Çelebi'ye baktı. Ortasında geniş bir kılıç yarasının izi parlayan yüksek alnı...al yanakları...yeni tıraşlı beyaz, kalın boynu...biraz büyücek, eğri burnu...ince sarığı...tıpkı Şehnâme sahifelerinde görülen eski kahramanların resimlerine benziyordu. Evet, bu, alnında yarası görülen kılıcın yere düşüremediği canlı bir kahramandı. İnsaflı sadrazam, vicdanının ruhuna akseden sesini, gururunun karanlığı ile boğmadı. "Tam bizim aradığımız adam işte..." dedi. Bu kadar pervasız bir adam devletine, milletine yapılacak hakareti de çekemez, ölümden korkarak, göreceği hakaretlere eyvallah diyemezdi. Kavuğunu hafifçe salladı:

— Seni Tebriz'e elçi göndereceğiz.

Muhsin Çelebi sordu:

— Katınızda bu kadar nişancılar, kâtipler, hocalar var. Niçin onlardan intihâb etmiyorsunuz?

— Sen, Şah İsmail denen habisin kim olduğunu biliyor musun?

— Biliyorum.

— Devletini seviyor musun?

— Seviyorum.

Hakim sadrazam doğruldu. Arkasına dayandı:

— Pekâlâ öyleyse, dedi, bu habis "elçiye zeval yok" kaidesini kabul etmez. Bizimle rekabet davasındadır. Er meydanında hakkımızda yapamadıklarını bizim göndereceğimiz elçiye yapmak ister. İhtimal işkenceyle idam eder. Çünkü Allah'tan korkusu yoktur. Halbuki elçimize yapılacak hakaret devletimize demektir. Bize öyle bir adam lazım ki, hakaret görünce başından korkmasın... Bu hakareti aynıyla o habise iade etsin... Devletini seversen sen bu fedakarlığı kabul edeceksin!

Muhsin Çelebi hiç düşünmedi:

— Ettim efendim, fakat bir şartla, dedi.

— Ne gibi?

— Mademki bu bir fedakarlıktır, fedakarlık ücretle olmaz. Hasbî olur. Devlete karşı ücretle yapılacak bir fedakarlık, ne olursa olsun, hakikatte şahsi bir kazançtan başka bir şey değildir. Ben maaş, mansıp, ücret filan istemem. Fahri olarak bu hizmeti görürüm. Şartım budur!

— Fakat oğlum, bu nasıl olur? Onun elçisi gayet ağır giyinmişti. Atları, hademeleri mükemmeldi. Bizim elçimizin atları, hademeleri, esvabı daha muhteşem, daha ağır olmak icap eder. Bunlar için mutlaka hazineden sana birkaç bin altın vereceğiz.

Muhsin Çelebi döndü. Önüne baktı. Sonra başını kaldırdı:

— Hayır, dedi, hazineden bir pul almam. İcap eden muhteşem takımlı atları, süslü hademeleri ben kendi paramla düzeceğim. Hatta...

— .....

Sadrazam gözlerini açtı.

— ... Hatta sırtıma Şah İsmail'in ömründe görmediği ağır bir şey giyeceğim.

— Ne giyeceksin?

— Sırmakeş Toroğlu'ndaki, dîbâsı Hind'den, harcı Venedik'ten gelme "Pembe İncili Kaftan"ı alacağım.

— Ne... O kadar parayı nerede bulacaksın, oğlum?

Sadrazamın şaşmaya hakkı vardı. Bir ay evvel tamamlanan, üzeri en nadir pembe incilerle işlemeli bu kaftanın namını İstanbul'da duymayan yoktu. Vezirler, elçiler, padişaha hediye etmek için Toroğlu'na müracaat ettikçe, o, fiyatını artırıyordu. Muhsin Çelebi, bu meşhur kaftanı nasıl alacağını anlattı:

— Çiftliğimle, mandıramı, evimi rehine vereceğim; tüccarlardan on bin altın borç toplayacağım. İki bin altın atlarla hademelere sarf edeceğim. Geriye kalan sekiz bin altına da bu kaftanı alacağım.

Sadrazam bu hareketi makul bulmadı:

— Geldikten sonra bu kaftan senin işine yaramaz. Yalnız bir debdebe aletidir. Mallarını elinden çıkaracaksın. Fakir düşeceksin.

— Hayır. Sekiz bin altına alacağım kaftanı altı ay sonra Toroğlu benden yedi bin altına geri alır. Yedi bin altınla ben çiftliğimi rehinden kurtarırım. Geri kalan borçlarımı ödeyemezsem, varsın babamın yadigar bıraktığı mandıram devlete feda olsun... Devletten hep alınmaz ya... Biraz da verilir!

— ......

Muhsin Çelebi ile konuştukça sadrazamın hayreti büyüyordu. Kalbi rahatladı. İşte küstah, türedi bir hükümdara haddini bildirmek için gönderilecek tam bir adam bulunmuştu. Gülüyor, ağır kavuğunu sallıyordu. Dîvan'ın nazik, korkak, hesapçı çelebileri canlarıyla mallarını çok severlerdi. Bunlardan biri elçi gönderilse, devletinin haysiyetinden ziyade alacağı ihsanı düşünerek, hakkında revâ görülen her hakareti kabul edecekti. Sadrazam, Muhsin Çelebi'yi yemeğe de alıkoymak istedi. Muvaffak olamadı, giderken onu tâ sofaya kadar teşyi etti.

......Altı ay içinde Muhsin Çelebi büyük çiftliğini, mandırasını, evini, dükkânını, bahçesini, bostanını rehine koydu. Tüccarlardan para topladı. Atlarını, hademelerini düzdü. Bunların hepsi hakikaten emsali görülmedik derecede muhteşemdi. Dönüşte yedi bin liraya iade etmek şartıyla Toroğlu'ndan meşhur Pembe İncili Kaftan'ı da aldı. Genç karısıyla iki küçük çocuğunu akrabasından birinin evine bıraktı. Altı aylık nafakalarını ellerine verdi. Sonra padişahın nâmesini koynuna koyarak yola düzüldü. Konak konak ilerledikçe bu yeni elçinin debdebesi, dârâtı, hele incili kaftanının şöhreti bütün Anadolu'dan geçerek Şah İsmail'in diyarına taşıyordu. Muhsin Çelebi bir gün Tebriz kalesine büyük bir ihtişamla girdi. Bu küçük pâyitahtın süse, dârâta, renge, ziynete meftun halkı, İstanbul elçisinin kaftanını görünce şaşırdılar. Şehir, saray, bütün encümenler kaftanın hikâyesiyle doldu. Şah İsmail "Pembe İnci"yi yalnız masallarda işitmiş, daha nasıl şey olduğunu görmemişti. Kendisinin daha görmediği şeye sahip olan bu zengin elçiye karşı nefsinde derin bir garez duydu. Onu hakareti altında ezmeye karar verdi. Huzuruna kabul etmezden evvel tahtının arkasına cellatlarını hazırlattı. Tahtın önündeki dibâ şilteleri, ipek seccadeleri kaldırttı. Sağında vezirleri, solunda muharipleri duruyorlardı.

...Muhsin Çelebi, geniş somaki kemerli açık kapıdan serbest adımlarla girdi. Yürüdü. Başı her vakitki gibi yukarda, göğsü her vakitki gibi ileride idi. Koynundan çıkardığı nâme-i hümâyununu öptü. Başına koydu. Sonra altın tahtın üstüne -allı, yeşilli, mavili, morlu, ipek yığınlarına sarılmış, sırmalarla, tuğlarla, sancaklarla bağlanmış gibi- garip bir yırtıcı kuş sükûnetiyle tüneyen Şah'a uzattı. Ayağı öpülmeyen Şah gazabından sapsarı kesildi. Gözlerinin beyazları kayboldu. Nâmeyi aldı. Muhsin Çelebi, tahtın önünden çekilince şöyle bir etrafına baktı. Oturacak bir şey yoktu. Gülümsedi. İçinden: "Beni mecburen ayakta, hürmet vaziyetinde tutmak istiyorlar galiba..." dedi. Bir an düşündü. Bu hakarete nasıl mukâbele etmeliydi? Hemen sırtından Pembe İncili Kaftan'ı çıkardı. Tahtın önüne, yere serdi. Şah İsmail, vezirleri, kumandanları aptallaşmışlar, hayretle bakıyorlardı. Sonra bu kıymettar kaftanın üzerine bağdaş kurdu. İnce dev, ejderha resimleri nakşolunmuş sivri kubbeyi, yaldızlı kemerleri çınlatan gür sadâsıyla:

— Nâmesini verdiğim büyük padişahım, Oğuz Kara Han neslindendir! diye haykırdı, dünya yaratıldığından beri onun ecdadından kimse kul olmamıştır. Hepsi padişah, hepsi hakandır. Ecdâdı hilkatten itibaren hükümdar olan bir padişahın elçisi, hiçbir ecnebî padişah karşısında dîvan durmaz. Çünkü kendi padişahı kadar dünyada asil bir padişah yoktur.

Çünkü...
Muhsin Çelebi, kaba Türkçe nutkunu bağırdıkça, fârisî bilmeyen Şah kızarıyor, sararıyor, morarıyor, elinde heyecandan açamadığı nâme, tir tir titriyordu. Tahtının arkasındaki cellatlar kılıçlarını çekmişlerdi. Muhsin Çelebi bağırdı, çağırdı. Mukarripler, vezirler, cellatlar, muharipler hükümdarlarının sabrına, tahmmülüne şaşıyorlardı. Hatta içlerinden birkaçı mırıldanmaya başladı. Muhsin Çelebi, sözünü bitirince müsaade filan istemedi, kalktı. Kapıya doğru yürüdü. Şah İsmail donmuş, taş kesilmişti. Çaldıran'da kırılacak gururu, bugün, bu tek Türk'ün ateş nazarları altında erimişti. Muhsin Çelebi dışarı çıkarken, kendi gibi hayretten donan nedimlerine:

— Şunun kaftanını veriniz, dedi.

Muhariplerden biri koştu. Tahtın önünde serili kaftanı topladı. Türk elçisine yetişti:

— Buyurun. Kaftanınızı unutuyorsunuz.

Muhsin Çelebi durdu, güldü. Çıktığı kapıya doğru dönerek Şah'ın işiteceği yüksek bir sesle:

— Hayır, unutmuyorum. Onu size bırakıyorum. Sarayınızda büyük bir padişah elçisini oturtacak seccadeniz şilteniz yok... Hem bir Türk yere serdiği şeyi bir daha arkasına koymaz... Bunu bilmiyor musunuz? dedi.

...Geçtiği yollardan gece gündüz dörtnala döndü. Üsküdar'a girdiği zaman, Muhsin Çelebi'nin cebinde tek bir akçe kalmamıştı. Süslü hademelerine dedi ki:

— Evlatlarım! Bindiğiniz atları, haşa ları, takımları, üstünüzdeki esvâbları, belinizdeki murassâ hançerleri size bağışlıyorum. Bana hakkınızı helal ediyor musunuz?

— Ediyoruz.

— Ediyoruz.

— Anamızın ak sütü gibi.

Cevabını alınca onları başından savdı. Geniş bir nefes aldı. Evine uğramadan, deniz kıyısına koştu. Bir kayığa atladı. Sadrazamın konağına gitti. Nâmeyi Şah'a verdiğini, hiçbir hakarete uğramadığını, Şah'ın müsaadesine tenezzül etmeden habersizce kalkıp İstanbul'a döndüğünü söyledi. Zaten Sadrazam, onun vazifesini hakkıyla îfâ edeceğinden son derece emindi. Yollara, derebeylerine, aşiretlere dair bazı şeyler sordu. Çelebi kalkıp çekileceği zaman:

— Ben satın almak istiyorum, oğlum, kaftanın burada mı? dedi.

— Hayır, getirmedim.

— Acemistan'da mı sattın?

— Hayır, satmadım.

— Çaldırdın mı?

— Hayır.

— Ya ne yaptın?

— Hiç!

Sadrazam ısrar etti, tekrar tekrar sordu. Kaftanın ne olduğunu bir türlü anlayamadı. Muhsin Çelebi, yaptığı ile iftihar edecek kadar küçük ruhlu değildi. O akşam Üsküdar'a döndü. Ertesi günü yedi bin altına geri almak için kendisini bulan Sırmakeş Toroğlu'na da kaftanı ne yaptığını söylemedi. Meraklı İstanbul'da, hiç kimse, meşhur Pembe İncili Kaftan'ın "nasıl, nerede, niçin" bırakıldığını öğrenemedi. Tebriz sarayındaki macera, tarihin karanlığına karıştı, sır oldu. Fakat eski zengin Muhsin Çelebi, bu kaftan için girdiği borçları verip çiftliğini, mandırasını, iradlarını rehinden kurtaramadı. Elçilikten yadigar kalan atı ile murassâ takımını satıp Kuzguncuk'ta minimini bir bahçe aldı. Onu ekip biçti. Çoluğunun çocuğunun ekmeğini çıkardı. Ölünceye kadar Üsküdar pazarında sebzevatçılık etti. Pek fakir, pek acı, pek mahrum bir hayat geçirdi. Ama yine ne kimseye boyun eğdi, ne de bütün servetini bir anda yere atmakla gösterdiği fedakarlığa dair gevezelikler yaparak boşu boşuna pohpohlandı!$kitap$, 1072);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 2, $kitap$Diyet$kitap$, $kitap$Dar kapısından başka aydınlık girecek hiçbir yeri olmayan dükkânında, tek başına, gece gündüz kıvılcımlar saçarak çalışan Koca Ali, tıpkı kafese konmuş terbiyeli bir arslanı andırıyordu. Uzun boylu, iri pençeli, kalın bazulu, geniş omuzlu bir pehlivandı. On senedir bu karanlık in içinde ham demirden dövdüğü kılıç namluları bütün Anadolu'da, bütün Rumeli'de, serhat boylarında büyük bir nâm kazanmıştı. Hatta İstanbul'da bile yeniçeriler, satın alacakları kamaların, saldırmaların, yatağanların üstünde "Amel-i Ali Usta" damgasını arıyorlardı. O, çeliğe "çifte su" vermesini biliyordu. Uzun kılıçlar değil, yaptığı kısacık bıçaklar bile iki kat olur, yine kırılmazdı. "Çifte su vermek", sanatının, yalnız ona özgü bir sırrı idi. Yanına çırak almaz, kimseyle çok konuşmaz, dükkânından dışarı çıkmaz, habire uğraşırdı. Bekardı. Hısımı, akrabası yoktu. Memleketin yabancısıydı. Kılıçtan, demirden, çelikten, ateşten başka laf bilmez, pazarlığa girişmez, müşterileri ne verirse alırdı. Yalnız muharebe zamanları ocağını söndürür, dükkânının kapısını kilitler, kaybolur; muharebeden sonra meydana çıkardı. Şehirde ona dair birçok hikâyeler söylenirdi. Kimi "cellat elinden kaçmış bir çelebi", kimi "sevgilisi öldüğü için vakitsiz dünyayı terketmiş bir garip" derdi. Siyah şahane gözlerinin yüksek bakışından, kibar tavrından, mağrur sükunundan, düzgün sözlerinden onun öyle sıradan bir adam olmadığı belliydi... Ama kimdi? Nereliydi? Nereden gelmişti? Bunları bilen yoktu. Halk kendisini seviyordu. Şehirde böyle meşhur bir ustanın bulunması herkes için ayrı bir iftihardı.

— Bizim Ali...

— Bizim koca usta...

— Dünyada eşi yoktur...

— Zülfikâr'in sırrı ondadır!.. derlerdi.

Koca Ali en kalın, en katı demirleri mısır yaprağı gibi incelten, kağıt gibi yumuşatan sanatını kimseden öğrenmemiş, kendi kendine bulmuştu. Daha oniki yaşındayken, sert bir beylerbeyi olan babasının başı vurulmuş, öksüz kalmıştı. Amcası çok zengindi. Debdebeli bir vezirdi. Onu yanına aldı. Okutmak istedi. Belki devlet katında yetiştirecek, büyük mevkilere çıkaracaktı. Fakat Ali'nin mizacında "başkasına minnettar kalmak" ihtimali derin bir elem sızlatıyordu. "Ben kimseye eyvallah etmeyeceğim," dedi. Bir gece amcasının konağından kaçtı. Serseri bir adsız gibi dağlar, tepeler, dereler aştı. İsmini bilmediği memleketler dolaştı. Nihayet Erzurum'da ihtiyar bir demircinin yanına girdi. Otuz yaşına kadar Anadolu'da uğramadığı şehir kalmadı. Kimseye boyun eğmedi. Minnettar kalmadı. Ekmeğini taştan çıkardı. Alnının teriyle kazandı. Çok çalıştı. Emsalsiz işler meydana getirdi. Pek az kazanca kanaat etti. İçinde "mukaddes ateş"ten bir şûle bulunan her mucit gibi, para için değil, sanatı, sanatının zevki için çalışıyordu. "Çeliğe çifte su vermek" onun aşkıydı. Gönüllü gibi muharebelere gittiği zamanlar yeniçerilerin, sipâhîlerin, sekbanların içinde "Ali Usta" işinin methini işittikçe tadı dille anlatılmaz manevi bir zevk duyardı. Ölünceye kadar böyle hiç durmadan çalışırsa daha birkaç bin gazîye kırılmaz kılıçlar, kalkanları parçalayan çelik yatağanlar, zırhları kesen ağır saldırmalar yapacaktı. Bunu düşündükçe gülümser, tatlı tatlı yüreği çarpar, ruhundan kopan bir hamleyle örsünün üzerinde milyonlarca kıvılcımlar tutuştururdu.

— Tak!

— Tak, tak!...

— Tak, tak!

İşte bugün de sabah namazından beri durmadan on saat uğraşmıştı. Dövdüğü eğri namluyu örsünün yanındaki su fıçısına daldırdı. Ocağının sönmeye başlayan ateşine baktı. Çekici bırakan eliyle terini sildi. Kapıya döndü. Karşıki mescitte hazin hazin akşam ezanı okunuyor; bacasının tepesindeki yuvada leylekler nihayetsiz bir takırtı koparıyorlardı. İkindi abdesti daha duruyordu. Yalnız ellerini yıkadı. Kuruladı. Yenlerini indirdi. Saltasını omzuna attı. Dışarıya çıktı. Kapısını iyice çekti. Kilitlemeye lüzum görmezdi. Uzun meydandan mescite doğru yürüdü... Şehrin kenarındaki bu mütevazi mabede hep fakirler gelirdi. Minaresi sokağa bakan küçük bir pencereydi. Müezzin buradan başını çıkarır, ezanını okurdu.

Koca Ali mescide girince her vakitkinden fazla bir kalabalık gördü. Daima üç kandil yakılırken bu akşam Ramazan gibi bütün kandiller yanmıştı. Daha namaz safları dizilmemişti. Kapının yanına çöktü. Yanında alçak sesle konuşanların sözlerine istemeye istemeye kulak kabarttı. Konya'dan iki garip derviş geldiğini, yatsı namazına kadar Mesnevî okuyacaklarını duydu.

Akşam namazı kılınıp bittikten sonra cemaatin bir kısmı çıktı.

Koca Ali yerinden oynamadı. Zaten biraz başı ağrıyordu. "Mesnevî dinler, açılırım!" dedi. Büyük bir gönül rahatlığı içinde, iki garip dervişin ruhu ürperten nağmeleriyle gaşyoldu. Her âşık gibi onun kalbinde de nihayetsiz bir vecd, bir heyecan, bir galeyan istidâdı vardı. En küçük bir vesileyle coşardı. Mânâsını anlamadığı bu lisanın uhrevî ahengi onun sakin kanını sular altında saklı derin bir girdap gibi kaynattı. Her tarafı sebepsiz bir sarsıntıyla titriyor, sökülmez bir hıçkırık boğazına tıkılır gibi oluyordu. Yatsı namazını kıldıktan sonra mescitten çıkınca, doğru dükkânına giremedi. Yürüdü. Uykusu yoktu. Ilık, yıldızlı bir yaz gecesiydi. Saman uğrusu, sarı altın tozundan nihayetsiz bir bulut gibi göğün bir tarafından öbür tarafına uzanıyordu. Yürüdü, yürüdü. Şehirden mandıralara giden yolun geçtiği tahta köprüde durdu. Kenara dayandı. Geniş derenin dibine akseden yıldızlar, nurdan çakıltaşları gibi parlıyor, şırıldıyordu. Kenarlardaki karanlık top söğütlerde bülbüller ötüyordu. Daldı, gitti. Saatlerce kımıldamadı. Dinlediği nağmelerin, ruhunda kalan ahenklerini işitiyor, tıpkı mescidde gibi gaşyoluyordu. Ansızın arkasından bir ses:

— Kimdir o?...

Diye bağırdı.

— ....

Daldığı tatlı âlemden uyandı. Döndü. Köprünün öbür tarafından iki üç karaltı ilerliyordu. Gayr-i ihtiyarî cevap verdi:

— Yabancı yok!

— Kimsin?

— Ali...

— Hangi Ali?

— .....

Gölgeler yaklaştılar. Bir adım kalınca onu kıyafetinden tanıdılar:

— Koca Ali... Koca Ali, be!

— ....

— Sen misin, Ali Usta?

— Benim!

— Ne arıyorsun bu vakit buralarda?

— Hiç...

— Nasıl hiç? Suya çekicini mi düşürdün yoksa!...

— !....

Bunlar şehir subaşısının adamları, dizdarlardı. Kol geziyorlardı. Ne cevap vereceğini şaşırdı. Geceleri afyon yutan bu serseriler, ehl-i ırzlar nazarında hırsızlardan, uğursuzlardan daha korkunçtu. Kendilerinden başka dışarıda bir gezeni yakaladılar mı, dayaktan canını çıkarırlardı. Ama, ona fena muamele etmediler. Dizdarbaşı:

— Ali Usta, sen deli mı oldun? dedi.

— Yok...

— Böyle gece yarısına yakın değil, hatta yatsıdan sonra sokakta, bâhusus böyle şehir kenarında kimsenin dolaşmasına ağamızın razı olmadığını bilmiyor musun?

— Biliyorum.

— Ey, ne arıyorsun buralarda?

— Hiç...

— Nasıl hiç?..

— .....

Koca Ali yine cevap vermedi. Dizdarlar onun namuslu bir adam olduğunu biliyorlardı. Hırpalamadılar. Yalnız:

— Haydi yerine git, dolaşma... dediler.

Geldiği yollardan hızlı hızlı dönen Koca Ali, ruhunda demin dinlediği ahengi tekrarlıyordu.
Bülbüller keskin keskin ötüyor, uzaktan mandıraların köpekleri havlıyorlardı. Sokakta hiç kimseye rastgelmedi. Dükkânının önüne gelince durdu. Bacasının üstündeki leylek uyumamış, kefenli bir hayal gibi ayakta duruyordu. Kapısı aralıktı. Çıkarken sıkı sıkıya kapadığını hatırladı:

— Tuhaf, rüzgâr açmış olacak!...

Dedi. Dükkanında örsü ile çekicinden başka kıymetli bir şeyi yoktu. Bunlar da çalınmaya değmezdi. Kimsenin işine yaramazdı ki, hırsız aşırmak sıkıntısına girsin...

İçeriden kapıyı sürmeledi. Dizdarların müdahalesi canını sıkmıştı. İşte şehirde yaşamak da bir türlü esirlikti. Halbuki dağ başında, köyde sanatı geçmezdi. Birden ağır bir yorgunluk duydu. Kandilini yakmaya üşendi. Ocağın soluna gelen alçak musandıraya el yordamıyla çıktı. Büyük bir ayı pöstekisinden ibaret olan yatakçığına uzandı.

Sıçrayarak uyandı. Kapısı vuruluyordu. Uyku sersemliğiyle:

— Kim o? diye haykırdı.

— Aç çabuk.

Sabah olmuştu. Kapının aralıklarında bembeyaz ziya çizgileri parlıyordu. O hiç böyle dalıp kalmaz, güneş doğmadan uyanırdı. Doğruldu. Musandıradan atladı. Ayakkabılarını bulmadan yürüdü. Hızla sürmeyi çekti. Birdenbire açılan kapının, dükkânı dolduran aydınlığı içinde, palabıyıklı, yüksek kavuklu dizdarbaşıyı gördü. Arkasında keçe külâhlı, çifte hançerli genç yamakları da duruyorlardı. "Ne var?" gibi yüzlerine baktı. Dizdarbaşı:

— Ali Usta, dükkânı arayacağız! dedi.

Koca Ali şaşkınlıkla sordu:

— Niçin?...

— Bu gece Budak Bey'in mandırasında hırsızlık olmuş.

— Ee, bana ne?...

— Onun için işte dükkânı arayacağız.

— O hırsızlıktan bana ne?

— Hırsızlar, çaldıkları bir kuzuyu köprünün altında kesmişler. Meşin keselerin içindeki paraları alarak bir tanesini oraya bırakmışlar.

— Bana ne?...

— O keselerden bir tanesini de bu sabah senin dükkânın önünde bulduk. Sonra... Şu eşiğe bak. Kan lekeleri var!

Koca Ali, kamaşan gözleriyle kapısının temiz eşiğine baktı. Hakikaten el kadar bir kan lekesi sürülmüştü. O, bu kırmızı lekeye dalgın dalgın bakarken, palabıyıklı dizdar:

— Hem bu gece, geç vakit, ben seni köprünün üstünde gördüm. Orada ne arıyordun? dedi.

— ...

Koca Ali yine verecek bir cevap bulamadı. Önüne baktı:

— Arayın...

Diye geri çekildi. Dizdarla yamakları dükkâna girdiler. Örsün yanından geçen yamaklardan biri haykırdı:

— Ay! İşte, işte...

— !..

Koca Ali gayr-i ihtiyarî, dizdarın baktığı tarafa gözlerini çevirdi. Yeni yüzülmüş bir deri gördü. Şaşırdı. Yamaklar hemen deriyi yerden kaldırdılar. Açtılar. Daha ıslaktı. Bir ağalarının, bir de mücrimin yüzüne bakıyorlardı. Dizdarbaşı hiddetlenerek sordu:

— Çaldığın paraları nereye sakladın?

— Ben para çalmadım.

— İnkâr etme, işte kuzunun derisi dükkânında çıktı.

— Bu deriyi ben buraya koymadım.

— Ya kim koydu?

— Bilmiyorum.

Koca Ali zaten çok lakırdı söyleyemezdi. Subaşının karşısına çıkartıldığı zaman da, gece geç vakit köprünün üstünde ne aradığını anlatamadı. Dizdarların bulduğu bütün deliller aleyhine çıkıyordu. Budak Bey'in yeni sattığı beşyüz koyun ücreti de mandıradan çalınmıştı. İki kuvvetli hırsız, bekçi çobanı sımsıkı bağlamışlardı. Sonra canını çıkarıncaya kadar dövmüşler, hatta işkence için bir kolunu da kırmışlardı. Ertesi gün hâkimin huzurunda bu çoban, hırsızın birini Koca Ali'ye benzettiğini söyledi. Gece geç vakte kadar dükkânına gelmemesi, derinin dükkânda, para keselerinden birinin kapısı önünde bulunması, Koca Ali'nin ithamına kâfi geldi. Ne kadar inkâr etse hırsızlığı te'vil götürmüyordu. Zaten hükümetçe nereden geldiği, nereli olduğu da belli değildi.

Sol kolunun kesilmesine karar verildi.

Koca Ali, bu kararı duyunca ömründe ilk defa olarak sarardı. Dudaklarını ısırdı. Karara rızadan başka çare yoktu... Sendeleyerek ayağa kalktı. Hâkime dik bir sesle:

— Kolumu bırakın, kafamı kesin!

Diye rica etti. bu ömründe ilk ricasıydı. Fakat ihtiyar hâkim çok adildi:

— Hayır oğlum, dedi, sen adam öldürmedin. Eğer çobanı öldürseydin, o vakit kafan giderdi. Ceza kabahate göredir. Sen yalnız hırsızlık ettin. Kolun kopacak. Hak böyle istiyor. Şeriatin kestiği yer acımaz..

— ...

Koca Ali'nin kolu kafasından çok kıymetliydi. Çeliğe "çifte su"yu bu iki kol sayesinde veriyor, bu iki el sayesinde serhadlerde dövüşen binlerce gaazîlere çelik kalkanları kıran, ağır zırhları yırtan, demir tolgaları ikiye biçen tüy gibi hafif kılıçlar yetiştiriyor, yok pahasına, pîr aşkına çalışıyordu.

Onu, Ağa kapısında dizdarların odası altına kapattılar. Kısas gününü burada bekliyor, hıç sesini çıkarmıyor, çolak kalınca örsünün başında çekiç vuramayacağını düşünerek, mâbudu ölen bir mümin matemini duyuyordu. Kolunun diyetini verecek on parası yoktu... Şimdiye kadar para için çalışmamıştı.

...Bütün şehir halkı, Koca Ali gibi mahir bir ustanın kolu kesileceğine acıdı. Bu kadar yakışıklı, mert, çalışkan, kuvvetli, güzel bir adamın ölünceye kadar sakat sürünmesine en duygusuz vicdanlar bile dayanamıyordu.

İşte herkes onu seviyordu.

Sipâhîler kendilerine pek ucuz kılıç döven bu adamı kurtarmaya sözleştiler. Şehrin en büyük zengini Hacı Mehmed'e müracaat ettiler; bu adam Karun kadar mal sahibi olduğu halde son derece hasisti. Hâlâ şehrin pazar yerinde küçük bir dükkânda kasaplık yapıyordu. Düşündü, taşındı; nazlandı. Suratını ekşitti. Başını salladı. Ama sipâhîlerle hoş geçinmek lazımdı.

— Madem ki siz istiyorsunuz, dedi, ben de önün kolu için diyet veririm. Ama bir şartla...

— Ne gibi? diye sordular.

— Varın kendisine söyleyin. Eğer ben ölünceye kadar bana bedava hizmetçilik, çıraklık etmeye razı olursa...

— Pekâlâ, pekâlâ...

...Sipâhîler, Ağa kapısına koştular. Hacı Kasap'ın teklifini Koca Ali'ye söylediler. O, evvela "kasaplık bilmediğini" ortaya sürdü. Kabul etmek istemiyordu. Sipâhîler "Adam sen de! Kasaplık iş mi? O kadar harp gördün. Kılıç salladın. Bağlı koyunu yer yatırıp kesemez misin?" diye ısrar ettiler. "Kula kul olmak", fâni dünyada "birisine minnettar kalmak" azapların en ağırı idi.

O daha pek gençken, vezir amcasının lütfunu bile çekememiş, minnettar kalmamak için aile ocağından kaçmış, gurbet ellerine atılmıştı. Şimdi kör talihi, onu bak kime köle edecekti?

Sipâhîler: "Hacı'nın yaşı yetmişi aşmış... Zaten daha ne kadar yaşar ki... O ölünce yine sen hür kalır, bize kılıç yaparsın. Haydi, düşünme usta, düşünme!" diyorlardı.

Hacı Kasap, kesilecek kolun diyetini hâkime saydığı gün, Koca Ali'yi arkasına taktı. Dükkâna getirdi. Bu adam gayet titiz, gayet huysuz, gayet berbat bir ihtiyardı. Hiç durmadan dırdır söylenirdi. Hasisliğinden şimdiye kadar bir hizmetçi, bir çırak tutamamıştı. Koca Ali'yi eline geçirince hemen dükkânının köşesinde bir set yerleştirdi. Üstüne bir şilte koydu. Geçti, oraya oturdu. Her şeyi ona yaptırmaya başladı. Ama her şeyi... Sabah namazından beş saat evvel şehirden iki saat ötedeki mandırasından o gün satılacak koyunları ona getirtiyor, ona kestiriyor, ona yüzdürüyor, ona parçalatıyor, ona sattırıyor... Tâ akşam namazına kadar durmadan emirler veriyordu. Zavallıya verdiği yalnız bulgur çorbasıydı. Bazen kendi artıklarını köpeğe verir gibi önüne atardı. Geceleri dükkanı baştan aşağı yıkatıyor, uykuya yatırmadan ertesi sabah için koyun getirmek üzre mandırasına yolluyordu. Odununu bile ormandan ona kestiriyor, suyunu ona taşıtıyor, her işi, her işini ona gördürüyordu. Hatta evinin bahçesindeki lağım kuyusunu bile ona ayıklattı.

Koca Ali sade suya bulgur çorbasıyla bu kadar zahmetlere yıllarca göğüs gerebilecekti. Fakat Hacı Kasap'ın ikide bir:

— Ulan Ali!... Kolunun diyetini ben verdim. Yoksa çolak kalacaktın!...

Diye yaptığı iyiliği tekrarlamasını çekemiyordu. Bir gün, iki gün, üç gün dişini sıktı. Durmadan çalıştı. Gece uyumadı. Gündüz koştu. Efendisinin karşısında elpençe dîvan durdu. Yine:

— Kolunun diyetini ben verdim.

— ...

— Şimdi çolak kalacaktın, ha...

— ...

— Benim sayemde kolun var.

— ...

Hacı Kasap, âdeta bu sözleri "aferin" tarzında diline pelesenk etmişti. Her emrinin icrasından sonra kır sakallı, çirkin, sıska suratını ekşiterek, mavi çukur gözleriyle onu tepeden tırnağa kadar süzer, "Aklında tut, benim esirimsin!" der gibi verdiği diyeti hatırlatırdı. Koca Ali susar, kalbinin yırtıldığını, göğsüne sıcak sıcak bir şeyler yayıldığını, kilitlenen çenelerinin çatırdadığını, şakaklarının attığını duyardı. Geceleri uyuyamıyor, gündüzleri uğraşırken, mandıraya gidip gelirken, salhânede koyunları yüzerken, müşterilere et keserken, "Ne yapacağım, ne yapacağım?" diye düşünüyor, hiçbir şeye karar veremiyordu. Dünyada kimseye eyvallah etmeyerek kanaatle, gururunun saadeti için yaşamak isterken başına gelen bu bela neydi?

Kaçmayı namusuna yediremiyordu.

İşte o vakit gerçekten hırsızlık etmiş olacaktı.

Fakat bu herifin ikide bir de bu yaptığını başa kakmasına tahammül... Ölümden pek güç, ölümden pek acı, ölümden pek ağırdı...

Hacı Kasap'a köle olduğunun tam haftasıydı. Günlerden Cuma idi. Yine erkenden mandıraya gitmiş, koyunları getirmiş, salhânede yüzmüş, dükkandaki çengellere asmıştı. Tezgahın solundaki büyük, yağlı siyah taşta satırları biliyor, yine "Ne yapacağım, ne yapacağım?" diye düşünüyor, dudaklarını ısırıyordu. Daha efendisi gelmemişti. Satırları bitirince, büyük bıçakları bilemeye başladı. "Ne yapacağım, ne yapacağım?" hülyasına öyle dalmıştı ki... Kasabın geldiğini duymadı. Ansızın uğursuzun boğuk sesi yüreğini ağzına getirdi:

— Ne yapıyorsun be?...

Döndü. Efendi köşesinde oturmuş, çubuğunu tüttürüyordu:

— Bıçakları biliyorum, dedi.

— Hay tembel miskin hay!... Sabahtan beri ne yaptın?

Cevap vermedi. Kapakları çürümüş bu küçük, bu hain, bu yılan gözlere kırpmadan baktı, baktı. İhtiyar beklemediği bu acı bakıştan kızdı. Sordu:

— Ne bakıyorsun?

— ...

Koca Ali, sesini çıkaramıyor, bir hafta içinde belki beş senelik hizmetini durup dinlenmeden gördüğü halde, kendini yine "tembel, miskin" diye tahkir etmeye sıkılmayan bu kötü insanı ezici bir bakışla süzüyordu. Yine kalbi yırtılır gibi oluyor, göğsüne sıcak bir şeyler yayılıyor, çeneleri kilitleniyor, şakakları zonkluyordu. Bir anda bu titreme durdu. Koca Ali gözlerini açtı. Bir hafta buna nasıl tahammül etmişti? Şaşırdı. Hacı Kasap çubuğu yanına bıraktı. Hizmetçisinin bu ağır bakışından kurtuluvermiş gibi dırlandı:

— Kolunun diyetini benim verdiğimi unutuyorsun galiba, dedi, ben olmasam şimdi çolak kalacaktın...

Koca Ali yine cevap vermedi. Acı acı gülümsedi. Kızardı. Sonra birden sarardı. Hızla döndü. Bilediği satırların en büyüğünü kaptı. Sıvalı kolunu, yüksek kıyma kütüğünün üstüne koydu. Kaldırdığı, ağır satırı öyle bir indirdi ki... O anda kopan kolunu tuttu. Gördüğü şeyin dehşetinden gözleri dışarı fırlayan Hacı Kasap'ın önüne:

— Al bakalım, şu diyetini verdiğin şeyi! diye hızla fırlattı. Sonra esvabının kolsuz kalan yenini sıkı bir düğüm yaptı. Dükkândan çıktı.

Onun, vaktiyle geldiği yer gibi, şimdi gittiği yeri de, şehirde kimse öğrenemedi.$kitap$, 959);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 3, $kitap$Falaka$kitap$, $kitap$Çocukluk hatıralarından

Her sabah Çarşı Camii'nin arkasındaki harap zaptiye ahırlarının önünden, bir serçe sürüsü gibi cıvıldayarak geçerdik. Mektep biraz daha ileride, alçak duvarlı, oldukça geniş bir avlunun ortasında idi. Tek kattı, etrafında yükselen büyük kestane ağaçlarının birbirine karışmış koyu gölgeleri, bütün çatısını kaplardı. Biz daha avlunun kapısından girmeden Hoca Efendi'nin bulunup bulunmadığını, şöyle bir bakar, anlardık:

"Abdurrahman Çelebi gelmiş mi be?"

"Gelmiş, gelmiş..."

Abdurrahman Çelebi, Hoca Efendi'nin ihtiyar eşeğiydi. Siyah, huysuz, inatçı bir hayvan... Her sabah bizim gibi erkenden mektebe gelir, akşama kadar kalır; evlerimizden nöbetle getirdiğimiz kucak kucak otları, yazsa ağaçların, kışsa sol taraftaki abdestlik sundurması altında yavaş yavaş yerdi. Ona su vermek, onu tımar etmek mektepte bir imtiyazdı. Hoca Efendi'ye kim yaranırsa bu mükafatı kazanırdı. Mektebin kapısına dar, taş bir merdivenle çıkılırdı. İçeri girilince ta karşıya Hoca Efendi'nin rahlesi gelirdi. Rahlenin önünde top yavrusu, müthiş, tuhaf bir tüfek gibi, siyah kayışlı, ağır falaka asılı dururdu. Hepimiz kırk çocuktuk. Kızları birkaç ay evvel bizden ayırarak başka yere kaldırmışlardı. Sınıf taksimi filan yoktu. Elifbe'yi, Amme'yi her şeyi bir ağızdan okuyor, rakamları bir ağızdan sayıyor, bir ağızdan ilâhi söylüyorduk. Bütün derslerimiz yeknesak umumi bir bestenin, mânâlarını asla anlamadığımız güfteleriydi.

Hoca Efendi, ak sakallı, uzun boylu, bağırtkan bir ihtiyardı. Yaz, kış, daima cübbesiz, abdest almaya hazırlanmış gibi kolları paçaları çıplak, sıvalı, yerinde otururdu. Öğleden sonra Çarşı Camii'ni süpürmeye gidip hiç gelmeyen kalfa daha gençti. Müezzinlik de yapıyordu. Bize şeker, leblebi, keçiboynuzu, hünnap, iğde vesaire satardı.

Gönen'den geldiğimiz günden beri bu mektebe devam ediyordum. Ama dersten mersten hiç haberim yoktu. Bir ağızdan okumaya başladık mı, ne olursa olsun, ben de karışır, bağırmaya başlardım. En birinci zevkim falaka tutmak!.. Fakat bir gün Hakim Efendi ile setre pantolonlu, gülmez suratlı biri geldi.

"Kaymakam Bey! Kaymakam Bey!" dediler.

Sakalsız, esmer, uzun boylu, aksi bir adam. Kapıdan girer girmez Hoca Efendi'nin işareti üzerine hepimiz ayağa kalktık. Birisini çağırıyormuş gibi elini, başını sallayarak bizi oturttu. Hepimizi ayrı ayrı gözden geçirdi. Birkaçımızı okutmak istedi. Halbuki biz tek ağızla, ahenksiz okuyamazdık. Yüzünü buruşturdu. Yere bakarak başını salladı. Sonra gözlerini Hoca Efendi'nin başında asılı duran falakaya dikti. Baktı, baktı... Ömründe ilk defa bir falaka görüyormuş gibi dikkatle baktı. Döndü, selam vermeden çıkarken;

"Biraz dışarı gelir misiniz, Hoca Efendi?" dedi.

Hoca Efendi titreyerek dîvan duruyor gibi kollarını önüne kavuşturarak yürüdü. Hakim Efendi ile kaymakamın arkasından bahçeye çıktı. Dışarda ne konuştuklarını bilmiyorduk. Ama falaka ertesi gün yerinde yoktu.

"Falaka yasak olmuş..." diyorlardı. Sözde kaymakam bey yasak etmiş!..

Dayak korkusu kalkınca, biz, kırk çocuk, öyle azdık, öyle kudurduk ki... Ne yaptığımızı bilmiyor, artık hocayı hiç dinlemiyor, yüzüne leblebi atıyor, minderine iğne koyuyor, pabuçlarını saklayıp onu saatlerce arattırıyor, yalvartıyorduk. Dayaksız bizi okutamayacağını anlayan
Hoca Efendi, nihayet yine bir gün falakayı çıkardı. Ama başucuna asmadı, oturduğu minderin arkasına sakladı. Ama şimdi kim kabahat işlerse eskisinden fena dövüyordu.

İyice hatırlıyorum; kırk çocuk, hepimiz müttefik. Aramızdan müzevir çıkmıyor, Hoca Efendi'ye karşı tek bir vücut gibi hareket ediyorduk. Bir gün bahçede sözbirliği ettik. İçerde hepimiz birden esnemeye başladık. Hoca Efendi de esnemeye başladı. Zavallı ihtiyar uyuyuverdi. O zaman kalktık, rahlenin üzerindeki enfiye kutusunu aldık, hepimiz çektik. Bütün mektebin içinde bir hapşırmadır gitti... Hoca Efendi gürültüden uyanınca işi anladı. Enfiyesini kimin çaldığını sordu. Bir ağızdan ahenkle,

"Bilmiyoruz, bilmiyoruz!" dedik.

"Hepinizi falakaya çekeceğim."

"Bilmiyoruz, bilmiyoruz!"

"Kimse söylemeyecek mi?"

"Bilmiyoruz ki, bilmiyoruz ki..."

"Bilmiyor musunuz, pekâlâ! Necip, git camiden kalfayı çağır, çabuk."

Beş dakika sonra kalfa geldi. Korkunç bir sahne başladı. Sopayı biri bırakıp biri alıyordu. Nöbetleşe falaka tutuyorduk. Hepimizi sıra dayağına çektiler. Bu günden sonra Hoca Efendi esneme ile hapşırmayı en büyük kabahat sayıyordu. Hele hapşırmak...Kazara, kendiliğinden hapşıranı, "Benimle eğleniyor musunuz?" diye yere yıkıyor, bayıltıncaya kadar dövüyordu. Aksi gibi, benim hiç durmadan esneyeceğim geliyor, hapşırmak istiyordum. Birkaç defa bunun için dayak yedim. Hoca Efendi dayağı bitirince bütün kuvvetiyle rahlesine vuruyor:

"Kim hapşırırsa, şart olsun ki öldürünceye kadar döveceğim! diye haykırıyordu.

"Şart olsun, kim hapşırırsa..."

"Şart olsun!" Bu nasıl yemindi? Evde anneme sordum. Başını salladı. Gözlerini açtı:

"Çok büyük yemin!" dedi.

"Yalan yere bu yemini eden çarpılır mı?"

"Hayır."

"Ya ne olur?"

"Daha fena."

"Nasıl?"

"Karısı boş düşer."

İyice anlamadım. Ama bu yeminin dehşetini mektepte çocuklara etrafıyla söyledim. Artık hep, evli adamlar gibi, yalan-doğru, biz de "Şart olsun!" yeminine başladık. "Vallahi, billahi!" unutuldu. Hoca Efendi de her sabah rahlesine çökerken hiç unutmuyor:
"Kim hapşırırsa, şart olsun, öldürürüm!" diye tekrarlıyordu.

Bir gün öğle paydosundan sonra içeri girdik. Her vakitki gibi derin bir uğultu... Ben baktım, Hoca Efendi dalmış uyuyor! Hemen ayağa kalktım. Çocuklara, işaret parmağımı dudaklarıma götürerek, "Susunuz!" işaretini verdim. Ses seda kesildi. Hepsi ne yapacağıma bakıyordu. Gözüme rahlenin üzerinde, kapağı açık duran bir tabaka kadar büyük enfiye kutusu ilişmişti. Yürüdüm, ayaklarımın ucuna basarak yaklaştım, kutuyu aldım. İçindeki enfiyeleri cüzümün arasına boşalttım. Kutuyu yine açık olarak yerine bıraktım. Çocuklar çekmek için etrafıma toplandılar.

"Hayır, biz çekmeyeceğiz" dedim. "Sonra hapşırırız. Uyanır."

"Ya sen ne yapacaksın?"

"Görürsünüz..."

"Ne yapacaksın, ne yapacaksın?"

"Söylemem diyorum. Çok güleceğiz."

Öyle bir şeytanlık kurmuştum ki, daha yapmadan, gülüyor, katılıyordum. Çocuklar da bana bakarak gülüyorlardı. Gülüşme gürültüsüne Hoca Efendi uyandı. Hemen kutuya baktı. İçinde enfiye yok... Hiddetlendi:

"Kim aldıysa söylesin, şart olsun gebertirim."

Hep bir ağızdan, ahenkle,

"Şart olsun, haberimiz yok!" dedik.

"Kim aldı? Söyleyiniz."

"Bilmiyoruz, bilmiyoruz!"

"Pekâlâ, ben size gösteririm. Şimdi hapşırınca alan meydana çıkar. Şart olsun, onu falakaya yıkacağım. Gebertinceye kadar döveceğim."

Kazara hapşıracağız diye hepimizin ödü kopuyordu.

"Şart olsun... Ah bugün biriniz hapşırırsa...Şart olsun, geberteceğim..."

"Ah şart olsun, biriniz hapşırırsa..."

Hoca Efendi'nin öfkesi bir türlü geçmiyordu. Ben rahlenin altında, cüzümden kopardığım iki yaprağı boru gibi büküyor, enfiyeleri içine dolduruyordum.

Akşam yaklaştı. Hoca Efendi kollarını indirdi. Çoraplarını, mestini giydi. Cübbesini omuzuna aldı. Hep bir ağızdan, kerrat cetvelinin tegannî sinden sonra ilâhiye başladık. Ben nihayete doğru yanımdaki çocuğu dürterek kalktım. O da kalktı. Ellerimizi kaldırdık. Hoca Efendi bağırdı:

"Ne var?"

"Abdurrahman Çelebi'yi hazırlayalım mı?"

"Haydi, pekâlâ, çabuk!"

Kapıdan çıktık. Her akşam Hoca Efendi'nin izin verdiği iki çocuk önden çıkar, eşeğin yularını, semerini vururdu. Taş merdiveni koşarak indik. Abdurrahman Çelebi, yiyemediği otların üstüne uzanmış yatıyordu. Tekmeleyerek kaldırdık. Yularını, semerini vurduk. Artık ilâhi sesleri kesilmişti. Ben cüzdanımdan içi enfiye dolu kâğıt boruları çıkardım. Yavaşça eğildim. Abdurrahman Çelebi daha bir şey anlamıyordu. Bu borulardan bir tanesini bütün kuvvetimle burnuna üfledim. Genzine bir tabanca sıkılmış gibi şaha kalktı, ikinci boruyu üfleyemedim. Yularından tuttum. Sıçrata sıçrata taş merdivenin önüne doğru götürdüm. Öteki çocuk yanımdan geliyor, gülmemek için eliyle ağzını tutuyordu. Hoca Efendi cübbesini giymiş, vakarla yavaş yavaş merdivenlerden iniyordu. Çocukların hepsi bir turna dizisi gibi arkasından iniyorlardı. Eşek şaha kalkıyordu.

"Ne olmuş bu hayvana?"

"Bilmem efendim, uyuyordu..."

"Gemini yanlış vurmuşsunuz."

"Hayır."

"Getirin bakayım."

Bütün çocuklar da bakıyordu. Eşeği taş basamağa yaklaştırdım. Tam bu esnada Abdurrahman Çelebi nezleye tutulmuş bir insan gibi, "Pişih, pişih..." diye başını sarstı, bütün çocuklar gülmeye başladı.

Hoca Efendi şaşırdı. Enfiyenin etkisini duymaya başlayan Abdurrahman Çelebi, habire hapşırıyordu. Ben sanki hiçbir şeyden haberim yokmuş gibi:

"Sizinle eğleniyor efendim," dedim.

"Halt etmişsin..."

Daha ziyade küstahlaştım:

"Bunu da falakaya yıkmalısınız."

"O hayvan, o..."

Kahkahalarla katılan çocuklar:

"Falaka, falaka..." diye bağırıyorlardı. Ben onlardan cesaret aldım. Dedim ki:

"Hoca Efendi, bugün mektepte, 'Kim hapşırırsa şart olsun falakaya yıkacağım,' dediniz. Eğer Abdurrahman Çelebi'yi affederseniz karınız boş düşer."

Çocuklar ders gibi bir ağızdan ve ahenkle:

"Karınız boş düşer! Karınız boş düşer!.." diye haykırışıyorlardı.

Hoca Efendi bir an şaşırdı. Bineceği zamanlar, "Oh benim Abdurrahman Çelebi, oh benim Abdurrahman Çelebi!" diye diye sevgiyle okşadığı eşeğine dehşetle baktı. Kapının yanından bir çocuk içeri koşmuş, falakayı, değneği çıkarmıştı. Abdurrahman Çelebi'cik düzensiz aralarla hapşırıyor, burnunu yere sürmek istiyordu.

Falaka, değnek, elden ele Hoca Efendi'nin önüne kadar geldi. Çocuklar gülmekten katılıyorlar,

"Karınız boş düşer! Karınız boş düşer!.." diye bir ağızdan tekrarlıyorlardı. Çocuklara mı, eşeğe mi, neye kızdığını bilmeyen Hoca Efendi, gayr-i ihtiyâri,

"Yıkınız!" emrini verdi.

Belki yirmi çocuk Abdurrahman Çelebi'nin başına üşüştü. Uzun bir uğraşıdan sonra yere yatırdık. Arka ayaklarını falakaya taktık. Hoca Efendi sopayı eline aldı. Nallar gibi "tak tak" vurmaya başladı. Eşek debeleniyor, çocuklar bağırıyor, gülüyor, nâralar atıyorlardı. Müthiş bir gürültü... Ansızın arkadan bir çocuk;

"Kaymakam Bey!" diye bağırdı.

Hepimiz sustuk. Yüzümüzü avlu kapısına çevirdik; siyah setre pantolonlu, kırmızı fesli, ekşi suratlı bir adam... Sağında solunda birer zaptiye dimdik duruyordu.

"Ne oluyor, Hoca Efendi?" diye sordu.

Hoca Efendi fena halde şaşaladı. Önüne baktı. Değnek elinden düştü. Falakayı tutanlar bıraktılar. Kurtulan ürkmüş eşek çifte ata ata, kestane ağaçlarının altına kaçıyor, hem de avazı çıktığı kadar anırıyordu. Kaymakam avluya girdi. Yavaş yavaş yürüdü. Mektebin önüne yaklaştı. Kaşları çatılmıştı. Hiddetle tekrar sordu:

"Ne yapıyordunuz?"

"Şey... Efendim..."

Hoca Efendi kekeliyordu.

"Ne?"

"Şart etmiştim."

"Ne demek?"

"Hapşıran için..."

"Ne hapşıranı?"

"Eşek hapşırdı."

"Eşek mi hapşırdı?"

"! ! !"

Çocuklar, hem hapşırıyor, hem gülüşüyorlardı. Kaymakam, vakarına dokunan bu arsızlığa hiddetlendi. Isıracak gibi dişlerini göstererek,

"Defolun bakayım oradan, terbiyesizler!" dedi.

Biz korktuk, hemen sustuk. Sonra şaşkın, perişan, yere bakan Hoca Efendi'ye döndü:

"Benimle birlikte geliniz."

Kaymakam önde, zaptiyelerle Hoca Efendi arkada, çıkıp gittiler.

Bundan sonra mektepte ne falakayı gördük, ne de... Hoca Efendi'yi!..

Şimdi ben kimi hapşırırken görsem, pek küçükken yaptığım bu tuhaf muzipliği hatırlarım. Gülümserim. Yüreğimde belirsiz bir acı sızlar. Benim sebebime hocalıktan kovulan, ihtimal aç kalan bu ak sakallı, fakir ihtiyarın zavallı hayali karşıma dikilir. Zaman geçtikçe hafifleyecek yerde, daha ziyade ağırlaşan bir vicdan azabı duyarım.

Fakat...

Fakat, bunun gibi, hayattaki her gülünç şeyin altında görünmez bir facia yok mudur?$kitap$, 597);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 4, $kitap$Forsa$kitap$, $kitap$Akdeniz'in, esâtir yuvası nihayetsiz ufuklarına bakan küçük tepe, mini mini bir çiçek ormanı gibiydi. İnce uzun dallı badem ağaçlarının alaca gölgeleri sahile inen keçi yoluna düşüyor, ilkbaharın tatlı rüzgarlarıyla sarhoş olan martılar, çılgın naralarıyla havayı çınlatıyorlardı. Badem bahçesinin yanı geniş bir bağdı. Beyaz taşlardan yapılmış kısa bir duvarın ötesindeki zeytinlik, ta vadiye kadar iniyordu. Bağın ortasındaki viran kulübenin kapısız medhalinden bir ihtiyar çıktı. Saçı sakalı bembeyazdı. Kamburunu düzeltmek istiyormuş gibi gerindi. Elleri, ayakları titriyordu. Gök kadar boş, gök kadar sakin duran denize baktı, baktı.

— Hayırdır inşallah! dedi.

Duvarın dibindeki taş yığınlarına çöktü. Başını ellerinin arasına aldı. Sırtında yırtık bir çuval vardı. Çıplak ayakları topraktan yoğurulmuş sanılacaktı. Zayıf kolları kirli tunç rengindeydi. Tekrar başını kaldırdı. Gökle denizin birleştiği dumandan çizgiye dikkatle baktı. Fakat görünürde bir şey yoktu.

Bu, her gece uykusunda kendini kurtarmak için birçok gemilerin pupa yelken geldiğini gören zavallı eski bir Türk forsasıydı. Esir olalı kırk seneden ziyâde geçmişti. Otuz yaşında dinç, levent, kuvvetli bir kahramanken Malta korsanlarının eline düşmüştü. Yirmi sene onların kadırgalarında kürek çekti. Yirmi sene iki zincirle iki ayağından rutubetli bir geminin dibine bağlanmış yaşadı. Yirmi senenin yazları, kışları, rüzgârları, fırtınaları, güneşleri önün granit vücudunu eritemedi. Zincirleri küflendi, çürüdü, kırıldı. Yirmi sene içinde birkaç defa halkalarını, çivilerini değiştirdiler. Fakat onun çelikten daha sert adaleli bacaklarına bir şey olmadı. Yalnız abdest alamadığı için üzülürdü. Daima güneşin doğduğu tarafı sol ilerisine alır, gözlerini kıbleye çevirir, beş vaktini gizli gizli, işaretle edâ ederdi. Elli yaşına gelince, korsanlar onu, "Artık iyi kürek çekemez!" diye çıkarıp bir adada satmışlardı. Efendisi bir çiftçiydi. On sene kuru ekmekle onun yanında çalıştı. Allah'a çok şükrediyordu. Çünkü artık bacaklarından mıhlı değildi. Abdest alabiliyor, tam kıblenin karşısına geçiyor, unutmadığı âyetlerle namaz kılıyor, duâ edebiliyordu. Bütün ümidi memleketine, Edremit'e kavuşmaktı. Otuz sene içinde hiçbir an ümidini kesmedi. "Öldükten sonra dirileceğime nasıl inanıyorsam, elli yıl esirlikten sonra da memleketime kavuşacağıma öyle inanırım!" derdi. En şanlı, en meşhur Türk gemicilerindendi. Daha yirmi yaşındayken Tarık Boğazı'nı geçmiş, poyraza doğru haftalarca, aylarca, kenar, kıyı görmeden gitmiş, rast geldiği ücra adalardan cizyeler almış, irili ufaklı donanmaları tek başına hafif gemisiyle berbat etmişti. O vakitler Türkeli'nde namı dillere destandı. Padişah bile kendisini saraya çağırtmış, maceralarını dinlemişti. Çünkü Hızır Aleyhisselam'ın gittiği diyarları dolaşmıştı. Öyle denizlere gitmişti ki, üzerinde dağlardan, adalardan büyük buz parçaları yüzüyordu. Oraları tamamıyla başka bir cihandı. Altı ay gündüz, altı ay gece olurdu! Karısını, işte bu, senesi bir büyük günle bir büyük geceden ibaret olan başka cihandan almıştı. Gemisi altın, gümüş, inci, elmas, esir dolu vatana dönerken, kenarsız denizin ortasında evlenmiş, oğlu Turgut, Çanakkale'yi geçerken doğmuştu. Şimdi kırkbeş yaşında olmalıydı. Acaba yaşıyor muydu? Hayalini unuttuğu, karlardan beyaz karısı acaba hâlâ sağ mıydı? Kırk senedir, yalnız taht şehrinin, İstanbul'un minareleri ufku, hayalinden hiç silinmemişti. "Bir gemim olsa gözümü kapar, Kabataş'ın önüne demir atarım" diye düşünürdü. Altmış yaşını geçtikten sonra efendisi, onu sözde âzâd etti. Bu âzâdetmek değil; sokağa, açlığa, perişanlığa atmaktı. İhtiyar esir, bu viran bağın içndeki harap kulübeyi buldu. İçine girdi. Kimse bir şey demedi. Ara sıra kasabaya iniyor, ihtiyarlığına acıyanların verdiği ekmek parçalarını toplayıp dönüyordu. On senes daha geçti. Artık hiç kuvveti kalmamıştı. Hem bağ sahibi de artık kendisini istemiyordu. Nereye gidecekti?

Fakat işte, eskiden beri gördüğü rüyaları yine görmeye başlamıştı. Kırk senelik bir rüya... Türkler'in, Türk gemilerinin gelişi...

Gözlerini kadit elleriyle iyice ovdu. Denizin gökle birleştiği yere yine baktı. Evet, mutlaka geleceklerdi. Buna o kadar emindi ki...

— Kırk sene görülen bir rüya yalan olamaz!

Diyordu. Kulübe duvarının dibine uzandı. Yavaş yavaş gözlerini kapadı. İlkbahar bir umut tufanı gibi her tarafı parlatıyordu. Martıların:

— Geliyorlar, geliyorlar, seni kurtarmaya geliyorlar!

Gibi işittiği tatlı seslerini dinleye dinleye daldı. Duvar taşlarının arasından çıkan kertenkeleler üzerinde geziniyorlar, çuvaldan esvabının içine kaçıyorlar, gür beyaz sakalının üstünde oynaşıyorlardı. İhtiyar esir rüyasında, ağır bir Türk donanmasının limana girdiğini görüyordu. Kasabaya giden yola birkaç bölük asker çıkarmışlardı. Al bayrağı uzaktan tanıdı. Yatağanlar, kalkanlar güneşin aksiyle parlıyordu.

— Bizimkiler! Bizimkiler!

Diye bağırarak uyandı. Doğruldu. Üstündeki kertenkeleler kaçıştılar. Limana baktı. Hakikaten kalenin karşısına bir donanama gelmişti. Kadırgaların, yelkenlerin, küreklerin biçimine dikkat etti. Sarardı. Gözlerini açtı. Kalbi hızla çarpmaya başladı. Ellerini göğsüne koydu. Bunlar Türk gemileriydi. Kenara yanaşıyorlardı. Gözlerine inanamadı. "Acaba rüyam devam mı ediyor?" şüphesine düştü. Fakat uyanıkken rüya görülür müydü? Kanaat getirmek için elini ısırdı. Yerden sivri bir taş parçası aldı. Alnına vurdu. Evet, işte hissediyordu. Uyanıktı. Gördüğü rüya değildi. O uyurken, donanma burnun arkasından birdenbire zuhur etmiş olacaktı. Sevinçten, hayretten dizlerinin bağı çözüldü. Hemen çöktü. Karaya çıkan bölükler, ellerinde al bayrak, kalenin etrafına doğru ilerliyorlardı. Kırk senelik bir beklemenin son azmiyle davrandı. Birden kemikleri çatırdadı. Badem ağaçlarının çiçekli gölgeleriyle örtülen yoldan yürüdü. Kenara doğru koştu. Koştu. Koştu. Karaya çıkan askerler, ak sakallı bir ihtiyarın kendilerine doğru koştuğunu görünce:

— Dur!

Diye bağırdılar. İhtiyar durmadı, bağırdı:

— Ben Türk'üm, oğullar, ben Türk'üm.

— ...

Askerler onun yaklaşmasını beklediler. İhtiyar, Türkler'in yanına yaklaşınca önüne ilk geleni tutup öpmeye başladı. Gözlerinden yaşlar akıyordu. Haline bakanların hepsi müteessir olmuştu. Biraz heyecanı sükun bulunca ona sordular:

— Kaç yıldır tutsaksın?

— Kırk!

— Nerelisin?

— Edremitli.

— Adın ne?

— Kara Memiş.

— Kaptan mıydın?

— Evet...

İhtiyarın etrafındaki askerler birbirine karıştı. Bir çığlıktır koptu. "Bey'e haber verin!... Bey'e haber verin!" diye bağrışıyorlardı. İhtiyarın kollarına girdiler. Kuş gibi deniz kenarına uçurdular. Bir sandala koydular. Büyük bir kadırgaya çıkardılar. Askerin içinde onun menkıbelerini bilmeyen, şöhretini duymayan yoktu. Biraz güvertede durdu. Sevinçten kırk senedir hasret kaldığı millettaşlarını görmekten, şaşırmış, aptallaşmıştı. Ayağına bir çakşır geçirdiler. Sırtına bir kaftan attılar. Başına bir kavuk koydular.

— Haydi, Bey'in yanına!

Dediler. Kendini kadırgaya getiren askerlerle beraber büyük geminin kıçına doğru yürüdü. Kara palabıyıklı, sırmalı esvabının üzerine demir, çelik zırhlar giymiş, iri bir adamın karşısında durdu.

— Sen kaptan Kara Memiş misin?

— Evet! dedi.

— Hızır Aleyhisselâm'in geçtiği yerlerden geçen sen misin?

— Benim.

— Doğru mu söylüyorsun?

— Ne yalan söyleyeceğim?

— Aç bakayım sağ kolunu!

İhtiyar, kaftanın altından kolunu çıkardı. Sıvadı. Bey'e uzattı. Pazusunda haç şeklinde derin bir yara izi vardı. Bu yarayı, gecesi altı ay süren bir adadan karısını kaçırırken almıştı. Bey, ellerine sarıldı. Öpmeye başladı.

— Ben senin oğlunum! dedi.

— Turgut musun?

— Evet

— ...

İhtiyar esir sevincinden bayılmıştı. Kendine gelince oğlu, ona:

— Ben karaya cenk için çıkıyorum. Sen gemide rahat kal, dedi.

Eski kahraman kabul etmedi:

— Hayır. Ben de beraber cenge çıkacağım.

— Çok ihtiyarsın baba.

— Fakat kalbim kuvvetlidir.

— Rahat et! Bizi seyret!

— Kırk yıldır dövüşü özledim.

Oğlu:

— Vurulursun! Vatana hasret gidersin!

Diye onu gemide bırakmak istedi. Kara Memiş, o vakit birdenbire gençleşmiş bir kaplan gibi doğruldu. Duramıyordu. Kalkan, kılıç istedi. Sonra geminin kıçında sallanan sancağı göstererek:

— Şehit olursam bunu üzerime örtün! Vatan al bayrağın dalgalandığı yer değil midir? dedi.$kitap$, 435);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 5, $kitap$Başını Vermeyen Şehit$kitap$, $kitap$"...Hak budur ki, ol guzzâtın içinde
böyle gaziler olmasa. Zigetvar'a
bu kadar kurbi civarda, cevânib-i
erbaa kafir hisarı iken, meks ve
ârâm, bâhusus böyle cenge ikdâm
ne mümkün idi..."

Peçevî, s.355

Yarın arifeydi. Öbür günkü bayram için hazırlanan beyaz kurbanlar, küçük Grijgal palangasının etrafında otluyorlardı. Karşıda... Yarım mil ötede Toygun Paşa'nın son muhasarasından çılgın kışın hiddeti sayesinde kurtulan Zigetvar Kalesi, sönmüş bir yanardağ gibi, simsiyah duruyordu. Hava bozuktu. Ufku, küflü demir renginde, ağır bulut yığınları eziyor... Sürü sürü geçen kargalar tam hisarın üstünden uçarken sanki gizli bir kara haber götürüyorlarmış gibi, acı acı bağırıyorlardı. Palanga kapısının sağındaki beden siperinde sahipsiz bir gölge kadar sakin duran Kuru Kadı yavaşça kımıldadı; ikindiden beri rutubetli rüzgarın altında düşünüyor, uzakta, belirsiz sisler içinde süzülen kurşuni kulelere bakıyordu. Bunların hepsi Türklerin elindeydi. Yalnız şu Zigetvar...

Yıkılmaz bir ölüm seddi halinde "Kızılelma" yolunu kapatıyordu. Sanki bu uğursuz kargalar hep onun mazgallarından taşıyor, anlaşılmaz bir lisanın çirkin küfürlerine benzeyen sesleriyle her tarafı gürültüye boğuyorlardı. Kuru Kadı içini çekti. Sonra "Ah..." dedi. İncecik, sinirli boynunun üstünde bir taş topuz gibi duran çıkık alınlı, iri kafasını salladı. Yeşil sarığını arkaya itti. Islak gözlerini ovuşturdu. Şimdiye kadar, asker olmadığı halde, her muharebeye girmişti. Birkaç bin yeniçeriyle dört beş topu olsa... Bir gece içinde şu kaleyi alıvermek işten bile değildi! Şimdi vâkıa müstakildi. Ne isterse yapabilirdi. Palanganın kumandanı Ahmed Bey, öteki boy beyleriyle beraber Toygun Paşa ordusuna katılıp Kapuşvar fethine gitmişti. Kapuşvar'dan sonra Zigetvar'ı saran ordu, kışın aman vermez zoruyla, zaptı yaza bırakarak Budin'e dönünce, o da askerleriyle tekrar palangasına gelmemiş, Toygun Paşa'nın yanında kalmıştı. Bugün Grijgal'den altı mil uzaktaydı. Palangaya yalnız Kuru Kadı karışıyordu; esmer, zayıf yüzünü buruşturdu: "Palanga, palanga...Amma topu tüfeği kaç kişi?" dedi. Bütün genç muharipleri, Ahmed Bey, beraberinde götürmüştü. Hisardakiler zayıflardan, bekçilerden, hastalardan, ihtiyar sipahilerden ibaretti. Hepsi yüz on üç kişiydi!!! Düşman, galiba öteki palangalardan çekiniyordu. Yoksa burasını bırakmaz, mutlaka almaya kalkardı. Biraz eğildi. İnce yosunlu, soğuk sipere dirseklerini dayadı. Aşağıya baktı. İki üç asker beyaz koyunların arasında dolaşıyordu. Bir tanesi karşısına geçtiği iri bir koçu, başına dokunarak kızdırıyor tos vurduruyordu. Öbürleri elleri silahlarında bu oyunu seyrediyordu. Bağırdı:

— Oynamayın şu hayvanla...

Askerler, başlarını tepelerinden gelen sese doğru kaldırdılar. Kuru Kadı'dan hepsi çekinirlerdi. Gayet sert, gayet titiz, gayet sinirli bir adamdı. Âdeta deli gibi bir şeydi. Sabahtan akşama kadar namaz kılar, zikreder, geceleri hiç uyumazdı. Daha yatıp uyuduğunu kalede gören yoktu. Vali Ahmed Bey ona "bizim yarasa" derdi. Zavallının "dâûsseher" denilen hastalığını kerametine de yoranlar vardı. Tekrar bağırdı:

— Haydi, artık akşam oluyor, içeri alın onları.

Askerler koyunları toplamaya başladılar. Kuru Kadı'nın dirsekleri acıdı. Doğruldu. Tekrar Zigetvar'a baktı. Üst tarafındaki göl, kirli bakır bir levha gibi yeri kaplıyordu. Kargalar, havaya boşaltılmış bir çuval canlı kömür ellemeleri gibi karmakarışık geçiyorlar, sükûtu parçalayan keskin, sivri sesleriyle gaklıyorlardı. Kalbinde ağır bir elem duydu. "Hayırdır inşallah..." dedi. Canı o kadar sıkılıyordu ki... Elleri arkasında, başı önüne eğik, bastığı siyah kaplama taşlarına görmez bir dikkatle bakarak yavaş yavaş yürüdü. Derin bir karanlık kuyusunu andıran merdivenin dar basamaklarında kayboldu.

... Arife sabahı, herkes uyurken, o, her vakitki gibi yine uyanıktı! Mescit odasının önündeki taş yalakta, iki büklüm, abdestini tazeliyordu. Giden gece, daha gölgeden eteklerini toplayamamıştı. Bahçeye çıkan kapı kemerinde asılı kandil, sönük ziyasıyla, duvarları titretiyordu.

— Hey, çavuşbaşı... Hey!...

Elinden ibriği bıraktı. Kulak kabarttı. Bu, kuledeki nöbetçinin sesi idi. Kolları sıvalı, ayakları çıplak, başında takke, hemen yukarı koştu. Merdivende çavuşa rastgeldi. Onu itti. Yürüdü. Nöbetçinin yanına atıldı:

— Ne var?

— Kaleden düşman çıkıyor.

Erguvanî bir esmerlik içinde siyah bir kaya gibi duran Zigetvar'a baktı. Bu kayadan yine koyu, uzun bir karartı süzülüyor, palangaya doğru akıyordu.

— Bize geliyorlar!..

Dedi. Çavuşa döndü:

— Haydi, gazileri uyandır. Kurban bayramını bugünden yapacağız. Koş. Bana da çabuk topçuyu gönder.

Çavuş, bir eliyle bakır tolgasını tutarak, koştu. Merdivene daldı. Kuru Kadı, uzakta, kara yerin üstünde daha kara bir leke gibi yavaş yavaş ilerleyen düşman alayına dikkatle baktı. Gözlerini küçülttü, büyülttü. Önlerinde birkaç top da sürüklüyorlardı. Binden ziyadeydiler. Halbuki hisardaki gaziler? Kendisiyle beraber yüz on dört kişi... "Ama, yine haklarından geliriz!" dedi. Uyanan, yukarı koşuyordu. Hisar kapısının iyice bağlanmasını emretti. Sarığını, cübbesini, kılıcını, tüfeğini getirtti. İhtiyar topçu gelince, ona da, hemen "haber topları"nı atmasını söyledi. Bu bir âdetti. Taarruza uğrayan bir palanga hemen "işaret topu" atarak etraftaki kuleleri imdadına çağırırdı.

Biraz sonra düşman hisarın önünde, harp nizamına girmiş bulunuyordu. Toplar başsız, gür ejderha yavruları gibi siyah ağızlarını bedenlere çevirmişti. Türkçe bağırdılar:

— Size teklifimiz var. Elçimizi içeri alır mısınız?

Kuru Kadı:

— Alırız. Gönderin, gelsin!

Cevabını verdi. Bedenler, kalkanlı, tüfekli, oklu gazilerle dolmuştu. Palanganın ruhu, neşesi, keyfi olan iki arkadaş, bu esnada tuhaf tuhaf laflar söyleyip yine herkesi güldürüyordu. Bunların ikisine de "deli" derlerdi:

Deli Mehmed, Deli Hüsrev... Serhat muharebelerinde, hayale sığmayacak yararlıklarıyla masal kahramanları gibi inanılmaz bir şöhret kazanan bu iki deli, hiçbir nizama, hiçbir kayda, hiçbir zapt ü rapta girmeyen, dünya şerefinde gözleri olmayan Anadolu dervişlerindendi. Her zaferden sonra kumandanları onlara rütbe, hilat, murassâ kılıç gibi şeyler vermeye kalkınca, gülerler: "İstemeyiz fâni vücuda kefen gerektir. Hilat nâdan ları sevindirir..." derler, hak uğrundaki gayretlerine ücret, mükafat, şâbâş kabul etmezlerdi. Harp onların bayramıydı. Tüfekler, oklar atılmaya, toplar gürlemeye, kılıçlar, kalkanlar şakırdamaya başladı mı, hemen coşarlar, kendilerinden geçerler; naralar savurarak düşman saflarına saldırırlar, alevli gözlerle takip edilemeyen birer canlı yıldırım olup tutuşurlardı.

Kuru Kadı, onların herkesi güldüren münakaşalarını, saçma sapan sözlerini gülümseyerek dinlerken, elçiyi yanına getirdiler, iki deli de sustu. Herkes kulak kesildi. Bir elçi Türkçe biliyordu. Küstahça tekliflerini söyledi.

Palangayı saran Zigetvar kumandanı Kıraçin'di. Yanında iki bine yakın muharibi vardı. Grijgal'in "Vire" ile verilmesini istiyordu. Ateşe, nura, haça, İncil'e, Zebur'a yemin ediyor; çıkıp giderken muhafızlara hiçbir ziyanı dokunmayacağına dair söz veriyordu.
Kuru Kadı:

— Pekâlâ!... Haydi git. Biz aramızda anlaşalım, kararımızı size öğleden sonra bildiririz!

Diye elçiyi aşağı gönderip kapıdan attırdı. Sonra etrafındakilere döndü. Şöyle bir göz gezdirdi. Sırtının hafif kamburu içeri çekildi:

— İşittiniz ya, gaziler! dedi, Kıraçin haini bizim yüz on dört kişiden ibaret olduğumuzu anlamış... Üzerimize iki bin kişi ile geldi. Teklif ettiği "Vire"yi kabul etmek isteyenler varsa ellerini kaldırsın!

— .......

Kimsenin eli kalkmadı.

— Öyleyse hazır olalım. Haydi...

Bir gürültüdür koptu:

— Hazırız....

— Hepimiz, hepimiz...

— Hepimiz, hepimiz hazırız.

— Kılıçlarımız, kalkanlarımız yağlı.

— Oklarımız bağlı.

— Yatağanlarımız keskin...

— Bugün nusret bizim.

— Âmin, âmin...

Kuru Kadı:

— Yarabbelâlemîn...

Diye ellerini kaldırdı. Bir duaya başlayacaktı. Deli Mehmed yalın kılıç karşısına dikildi. Palabıyıklı, gök gözlü, geniş beyaz çehresi, yeni doğmuş bir ay gibi parlıyordu:

— Duayı bırak efendi, dedi, gaza duadan efdal dir. Gel... Lütfet. Bize şu kapıyı aç. Kalbindeki korkuyu at. İşte hepimiz hazırız. Şu ayağımıza gelen gaza fırsatını kaçırmayalım.

Kuru Kadı'nın elleri aşağı düştü. Deli Hüsrev de arkadaşının yanına sokulmuştu. Bütün gaziler bu iki delinin arkasına üşüştü. Sanki hepsi bir anda deli oldular... Hepsi bir ağızdan:

— Aç bize kapıyı, aç...

Diye bağırmaya başladılar. Kuru Kadı'nın iri patlak gözleri yaşardı. Yüzü sapsarı oldu. Uzun siyah sakalı kımıldadı. İki deliyi bile titreten, bütün gazilerin saçlarını ürperten ilahî bir mersiye ahengi kadar müessir sesiyle haykırdı:

— Meydan erleri! Ey mertler! Padişahımız Süleyman Gazi aşkına şu sözümü dinleyiniz. Benim muradım sizi gazadan menetmek değildir. Bugün can, baş feda olsun... Bâhusus yarın kurban bayramı... Fakat bakınız maksadım ne? Bugün Cuma, hem de arife... Bugün hacılarımız Arafat'ta, diğer müminler camilerde bizim gibi gazilerin nusreti için dua etmekteler... Bunda şüphesi olan var mı?

— Hayır.

— Hayır, asla...

— Hayır.

— O halde münasip olan budur ki, biz de namazlarımızı eda edelim. Gözlerimizin yaşını dökelim. Dua edelim. Birbirimizle helalleşelim. Sonra gazaya girişelim. Kalanlarımız gazi, ölenlerimiz şehit olsun! Dünyada iyi nam ile anılalım. Ahirette Peygamberimizin alemi dibinde toplanalım... Ne dersiniz?

— Hay, hay.

— Muvâfık...

— Pekâlâ!

Gazilerin hepsi buna razı oldu. Öğleye kadar durdular. Abdest aldılar, namaz kıldılar, tekbir çektiler, helalleştiler. Kıraçin'in askerleri sardıkları palangadan yükselen derin uğultuyu hep teklif ettikleri "Vire" münakaşasının gürültüsü sanıyorlardı.

Ansızın, uzaktaki Türk kulelerinden atılan "işaret topları" işitildi. Bu, "Biz, dörtnala geliyoruz!" demekti. Kuru Kadı, eliyle hisarın kapısını açtı. Grijgal gazileri "Allah, Allah" naralarıyla müthiş bir çöl fırtınası gibi fışkırdılar. İki koldan hücum olunuyordu. Kollardan birisine Deli Hüsrev, birisine Deli Mehmed baş olmuştu.

Ovada, Grijgal'e gelen yollardan bir toz dumandır kalkıyordu. Nice bin atlı imdada koşuyor sanılırdı. Düşman, bu hâli görünce şaşırdı. İki ateş arasında kaldığını anladı. Halbuki toz duman içinde yaklaşanlar ancak beş on gaziydi.

... Bozgun başladı.

Deli Mehmed'le Deli Hüsrev'in takımları düşmanı kaçırmamak için iyice sarıyordu. Kuru Kadı cübbesini atmıştı. Elinde kılıç, teşcî ettiği gazilerin arkasından yürüyordu. Deli Hüsrev, bir sarhoş gibi Karaçin'in alayına dalmış, kesiyor, kesiyor... İnanılmaz bir çabuklukla kaçanlara yetişiyor, ikiye biçiyordu.

Kuru Kadı'nın gözleri Deli Mehmed'i aradı.

Bakındı, bakındı.

Göremedi.

Acaba o muydu? Yüreği ağzına geldi. Düşman safına karışıp kaynaşan kolun arkasında iri bir vücut yere uzanmıştı. Elli altmış adam kadar kendisinden uzaktı. Siyah, yüksek atlı bir şövalye, uzun bir kargıyı bu uzanmış vücuda saplıyordu. Durmadı. İlerledi. Koşarken ayağı bir taşa takıldı. Yuvarlanıyordu. Kılıcı ileri fırladı. Hemen toplandı. Kalktı. Düşen kılıcını aldı. Doğruldu. Koşacağı tarafa baktı. Şövalye atından inmiş, kargıladığı şehidin başını teninden ayırmıştı. Bir anda, bu kestiği baş elinde, yine siyah bir ifrit gibi şahlanan atına sıçradı. Kaçacaktı... Kuru Kadı, bütün kuvvetiyle ona yetişmek için koşarken, baktı ki, solu ilerisinde Deli Hüsrev kalkanını sallayarak, avazı çıktığı kadar bağırıyor:

— Mehmed, Mehmed!.. Canını verdin!.. Başını verme Mehmed!..

Bu nara o kadar müthiş, o kadar müessir, o kadar yanıktı ki... Kuru Kadı: "Vah, Deli Mehmedmiş!" diye olduğu yerde dikildi kaldı. Durur durmaz, o an, kırk adım kadar yaklaştığı kesik başlı şehidin yerden fırladığını gördü. Nefesi tutuldu. Şaşırdı. Bu başsız vücut uçar gibi koşuyordu. Kendi kellesini götüren zırhlı şövalyeye yetişti. Eliyle öyle bir vuruş vurdu ki...Lâin hemen yüksek atından tepesi üstü yuvarlandı. Götürmek istediği baş elinden yere düştü. Deli Mehmed'in başsız vücudu canlıymış gibi eğildi. Yerden kendi kesik başını aldı. Hemen oracığa, yorgun bir kahraman gibi, uzanıverdi. Bunu Kuru Kadı'dan başka kimse görmemişti! Herkes kaçan düşmanı kovalıyordu. Yalnız Deli Hüsrev:

— Yüzün ak olsun, ey celâsın! diye bağırdı. Sonra Kuru Kadı'ya doğru koşarak sordu:

— Nasıl, gördün mü bu civanı?

— .....

— Görmedin mi?

— .....

Kuru Kadı sesini çıkaramadı. Gördüğü harika onu dondurdu. Olduğu yerde öyle dimdik kaldı. Sanki ölmüştü. Deli Hüsrev onu hızla sarstı.

— Ne durursun be, can! Ne oldun, haydi gazaya... Düşman kaçıyor. Deli Hüsrev'in kalkması Kuru Kadı'ya baştan can verdi. "Allah, Allah" diyerek ileriye atıldı. Mücahitlere karıştı.

Cenk akşama kadar sürdü.

Er meydanının kanlı yüzüne "gece siyah saçlarını" dağıtırken münadi nin:

— Gaziler hisara!...

Sadâsı duyuldu. Dönen gaziler içinde kılıcından kanlar damlayan Kuru Kadı, birkaç sipahi ile dışarıda kaldı. Yaralıları taşıttı. Şehit olanları saydırdı. Bunlar tam on dokuz kahramandı... Düşman altmış dört ceset bırakmış, diğer ölülerinin hepsini kaçırmıştı. Kuru Kadı, sabahtan beri yemek yememiş, su içmemiş, durup dinlenmemişti... Toplattığı şehitleri hisarın önündeki meydana yığdırdı. Şehit Deli Mehmed'in naaşını kendi buldu. Kesik başı koltuğunda, uyur gibi, sakin yatıyordu. Olduğu yerde gömdürdü. Sonra yanındakileri savdı. Bu taze mezarın başına çöktü. Ezberden "Yâsin" okumaya başladı. Dışarlarda kimse yoktu, yalnız uzakta palanga kapısındaki nöbetçi dolaşıyordu. Kuru Kadı okurken, önündeki mezarın birden yeşil nurlarla tutuştuğunu gördü. Sesi kısıldı. Dudaklarını oynatamadı. Çeneleri kitlendi. Bu yeşil nurun içinde Deli Mehmed'in kanlı boynuna sarılmış beyaz kanatlı bir melâike, hem onu nurdan elleriyle okşuyor, hem açık alnını öpüyordu. Bu sıcak, bu yeşil nur büyüdü. Taştı. Bütün âlem bu nurun içinde kaldı. Kuru Kadı'nın gözleri kamaştı. Ruhu yandı. Kendinden geçti.

Onu, daha ilk defa böyle derin bir uykuya dalmış gören yoldaşları zorla kaldırdılar. Koltuklarına girdiler:

— Haydi, kapı kapanacak, dediler; içeri gir.

Kuru Kadı'nın dili tutulmuştu. Cevap veremedi. Sarhoş gibi sallana sallana hisara girdi. Hâlâ titriyordu. Palanganın içinde Deli Hüsrev'in menzilinden geçerken durdu. Kulak verdi; ağlıyor mu, inliyor mu diye... Hayır, Deli, şıkır şıkır, atını kaşağılıyor, keyifli bir türkü söylüyordu. Seslendi:

— Hüsrev!..

— Efendim?

Kapı açıldı. Kaşağı elinde, kolları paçaları sıvalı, başı kabak Deli Hüsrev... Daha Kuru Kadı bir şey sormadan:

— Gördün mü Deli Mehmed'in zevkini? dedi.

— Siz de benim gibi buradan gördünüz mü?

— "Gözlüye hod gizli yoktur!"

Küttedek kapıyı kapadı. Yine türküsüne başladı.

Kuru Kadı palangada sabahı dar etti. Güneş doğmadan Deli Mehmed'in mezarına koştu. Artık bütün günlerini bu mezarın başında geçiriyordu. Bu mezarın daimi ziyaretçisi oldu. Büyük bir taş yontturdu. Yazdırdı. Başına diktirdi. Beş vakit namazlarını bile cemaatine bu kabrin başında kıldırmak isterdi. Artık ne hâcet dilese, ne muradetse, ona nâil oluyordu.

Grijgal'de, komşu palangalarda Kuru Kadı için "deli oldu" diyorlardı. Her an "bekâ" bâdesi ni içmiş ezeli bir sarhoş gibi nihayetsiz bir gaşy, pâyansız bir şevk, sükûn bulmaz bir heyecan içinde yaşıyordu. Fakat nasıl "deniz çanağa sığmaz"sa, onun büyük sırrı da ruhuna sığmadı. Taştı. Huruç günü gördüğü harikayı herkese anlatmaya başladı. Hatta daha ileri gitti, çok iyi okuduğu "Mevlid-i Şerîf" lisanıyla o gün gördüğünü yazdı. Yüzlerce beyitlik bir destan düzdü.

Ama o zaman eski şevki kayboluverdi. Ruhuna koyu bir karanlık doldu. Kalbine acı bir ağırlık çöktü. Artık Deli Mehmed'in yeşil nurdan mezarı içinde sürdüğü ilahî zevki göremez oldu. Bu mahrumiyet onu delirtti. Yemekten, içmekten kesildi. Bir gün yine perişan, kırlarda dolaşırken Deli Hüsrev'e rastgeldi. Meğer o da geziniyormuş. Elindeki yayıyla yavaşça Kuru Kadı'nın arkasına dokundu.

— Ahmak, dedi, neye gördüğünü halka söyledin? Adam gördüğünü kâle geçirirse kazandığı hâli kaybeder. Eğer susaydın, gördüğün keramete ölünceye kadar şahit olacaktın...

Kuru Kadı yere diz çöktü, ağlamaya başladı:

— Çok perişanım, diye inledi, lütfet. Gel, beni gaflet uykusundan uyandır. Benim o görmüş olduğum ahvâl ne hikmettir? İçinde aklımı kaçırdığım bu mehâbet, bu heybet nedir? Benimle senden başka onu gören oldu mu?

— Bir gören daha var. O "can" herkese görünmez.

— Kimdir?

— Bilemezsin...

— Başkaları görmedi de, biz ikimiz niçin gördük?

— Şehitlik müjdesidir! İkimiz de mutlaka şehit düşeceğiz!..

Kuru Kadı, gittikçe öyle serseri, öyle perişan, öyle berbat oldu ki... Kendisini o kadar seven Vali Ahmed Bey bile, Budin'den gelince, onun hallerine dayanamadı. Nihayet "Bu meczup bir kişidir. Palangada hizmetinden istifade olunamaz." diye geriye göndermeye mecbur oldu. Aradan epey zaman geçti. Serhadde değil, hatta Grijgal hisarında bile herkes Kuru Kadı'yı unuttu. Yalnız yazdığı destan okunuyor, hiç unutulmuyordu.

On iki sene sonra...

Zigetvar'ın zaptı akşamı yaralılar toplanırken meşhur kahraman Deli Hüsrev'in —bir gülleyle parçalanmış— naaşı yanında, uzun boylu, ak saçlı, ak sakallı, yeşil cübbeli bir şehit buldular. Kıbleye karşı yüzükoyun uzanmış yatan bu şehidin büyük, yeşil sarığı henüz bozulmamıştı. Üzerinde hiçbir silah yoktu. Yarası, neresinden olduğu belli değildi. Günlerce süren muhâsara esnasında hiç kimse böyle bir adam görmemişti. İnceden inceye tahkîkat yapıldı. Kim olduğu bir türlü anlaşılamadı.
O vakit birçok gazilerin "gayp ordusundan imdada gelmiş bir velî" sandıkları bu şehit, acaba, Grijgal hisarının o eski meczup kadısı mıydı?$kitap$, 944);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 6, $kitap$Topuz$kitap$, $kitap$Karamanın koyunu,
Sonra çıkar oyunu...
Atasözü

Küçük pâyitahtın karışık sokakları bugün çok kalabalıktı. Tıpkı ilkbaharda bir bayram gibi... Bütün kadınlar, bol beyaz yenli, sırma yelekli pazar esvaplarını giymişler, beyaz poturlu dinç erkeklerin dolu testilerle sundukları şarapları içerek coşuyorlardı. Genç, ihtiyar, kadın, çocuk... Nihayetsiz bir "Hurrâ" zinciri, bağırarak, sallanarak kalabalığın içinden geçiyor, canlı bir girdap dalgası halinde, döne döne, sarayın meydanında birikiyordu. Kiliselerin çanları uğulduyordu. Saray kapısının önünde cesur Boyar atlıları saf saf olmuş, bekliyorlardı. Sabahtan beri çektiği şaraplarla epeyce başı dönen meşhur kumandan tolgasının siperini geri itti. Atının ağır üzengileri üstünde biraz kalktı. İleriye baktı. Yanındaki birinci zâbitine:

— Daha görünmüyorlar, dedi.

— Geç kaldılar.

— Evet.

— Niçin acaba?

— Mankafa Türkler işte... Teşrifattan, merasimden ne anlarlar?

— Hem de "Bizans'a lâyıkız" derler.

— Nerede o incelik?

— Nerede?..

— .....

Önlerinde birdenbire genişleyen sık bir "hurrâ" halkası ikisini de susturdu. Gemlerini kastılar. Atlarını biraz çektiler. Kumandan, istiklâlini kazanan halkın bu deli, bu sarhoş sevincine bakıyor, keyifleniyordu. Yarı baygın kızlar, şen delikanlıların kucaklarında, gaydaların âhengine ayak uyduruyorlar, "Yaşasın prens! Yaşasın prens!" nakaratını haykırışarak yeni hükümdarlarının şerefine testileri deviriyorlar, oynuyorlar, sıçrıyorlardı... Son Eflâk tacını giyen papazı, Tergoviç'te bozan Mehmed Bey, bir sene vardı ki, kendisini sancak beyi ilan etmişti. Ama, Eflâklılar, bu hâkime boyun eğmemiş, Zips Kontu Zapolya'dan imdat istemişlerdi. İşte bu tehlikeli ittifaktan ürken Mehmed Bey çarçabuk onların haklarını, imtiyazlarını, istiklâllerini vermişti. Açık mavi, bulutsuz ufukta yükselen güneşin aydınlığı kahraman Boyar atlılarının uzun mızraklarını yaldızlıyordu. Kumandan, zırhlı göğsünü kabartan tatlı bir teessürle bir halka, bir askerine bakıyor; mahmuzlarıyla dokunarak atını şahlandırıyordu. Birinci zâbit, onun gibi iri yarı, yakışıklı değildi. Kara kuru bir şey... Uzun saçları kırdı. Köse yüzü hem zayıf, hem buruşuktu. Neşeli kumandan, hora tepenler geçince, yine atını ileri sürdü.

— Kansız bir zafer kazandık!

Dedi. Siyah atının yelesini okşayan zâbit:

— Kansız zafer olmaz!

Diye başını salladı.

— Niçin olmasın?

— Benim Türkler'e emniyetim yok...

— Kuşkulanmaya da hacet yok! Biz daha resmen ihtilale kalkmadan onlar haber gönderdiler: "Gidiniz bir şef tayin ediniz" dediler. Biz zaten prensimizi tahtına çıkarmıştık. Şimdi, işte bize bir de "cemîle" yapıyorlar.

— Berat, sancak, davul, topuz göndermek bir "cemîle" mi?

— Ya ne?

— Tabiiyet alâmetleri...

Coşkun kumandan, görünmeyen bir surata tokat atacakmış gibi elini yukarı kaldırdı. Hiddetli bir tehâlükle:

— Asla! diye bağırdı. Biz artık müstakiliz! Berat, istiklâlimizi tasdik etmektedir. Sancak, davul, topuz da padişahın prensimize hediyeleri...

— ......

Zâbit cevap vermedi. Kumandan kadar içmediği için Türkler'in hakikatini hâlâ hatırlayabiliyordu. Elini kalçasına dayadı. Atının siyah yelesine daldı gitti. Kiliselerin çanları beyninde ötüyordu. Halkın gürültüsü taşmış, bir tûfan gibi sarayın saçaklarına çarpıyor, muh&afız neferlerin yüksek atlarını huylandırıyor, tepindiriyordu. Oynayanların içinde zorla kendine yol açan bir atlı kumandanı selamladı:

— Elçi, maiyetiyle beraber menzilinden çıktı, dedi.

— Pekala... Maiyeti kaç kişi var?

— Üç yüz atlı!

Kumandanın solundan neferin sözünü işiten zâbit:

— Üç yüz atlı mı?

Diye sapsarı kesildi.

— Evet...

Bugünkü teşrifata memur olan kumandan güldü:

— Gidi Türkler... Sıkıya geldi mi nasıl küçülürler. Hani eski gururları? Şimdi dünya değişti. Rumeli'nde kuvvvetleri yok. İşte prensimize büyük bir imparator muamelesi yapıyorlar!

Birinci zâbit, daha beter sarararak sordu:

— Nereden anladınız?

— Elçilerin derecesi maiyetin adediyle münasiptir. İşte bak, padişahın hediyelerini, beratını üç yüz atlıyla bir elçi getiriyor!

— Elçi bunları yalnız getirseydi, daha iyi olurdu.

— Niçin?

— İşte öyle...

— Ama biz kabul etmezdik.

— Neden?

— Çünkü şanımızla mütenasib olmazdı. Bir emir, lütuf, bir ihsan gibi... Halbuki böyle maiyetinde üç yüz atlı bulunan bir elçi... Ne demektir? Biliyor musun?

— Ne demektir?

— Padişah, bizim prense: "Benimle müsâvîsin!" demek istiyor.

— Keşke müsâvî olmasaydı da, bu üç yüz atlı Eflâk'a girmeseydi!

— Sen bunamışsın, Dimko...

Birinci zâbit acı acı gülümsedi. Tüysüz yüzünü ekşitti. Atının yelesinden kaldırdığı dalgın sönük gözleriyle kumandanına baktı:

— Ben bunamışım ha?

Dedi.

— Koca Eflâk'ın içinde üç yüz atlıdan kuşkulanıyorsun. Bunlar elçi maiyeti.. İşlemeli mızraklarına, süslü esvaplarına, altın haşalarına, sırma eyerlerine aldanma... Göze parlaklıklarıyla çarparlar ama, ellerinden bir şey gelmez.

— Bunlar Türk değil mi?

— Türk... Ne olacak?

— Kılıçları ne kadar süslü olsa yine keser..

— Sen korkaksın! Bir avuç atlı, üç yüz kişi, koca bir devletin içinde ne yapabilir?

— .......

Kumandan, sarayın önündeki atlılarına, onların etrafında sıkışık nizamda duran dalkılıç piyadelerine bir göz gezdirdi. Sonra atını oynatarak zâbite döndü:

— Yalnız şu meydanda dört binden fazla askerimiz var! Türkler teşrifatta bir kabalık yaparlarsa hepsini tükürükle boğarız.

Gaydalar sustu. Meydanın gürültüsü birdenbire durdu. Hora zincirleri dağıldı. Ortadan geniş bir yol açıldı. Padişahın gönderdiği Türk, ak bir atın üstünde, yüksek kavuğu ile geliyor, uzun kaftanının etekleri iki tarafında çırpınıyordu. Arkasından tırıs süren sırma takımlı, murassâ kılıçlı maiyeti, yeni gördükleri bu halka gülerek bakıyorlardı. Saraya elli altmış adım kalınca, muhafızların meşhur kumandanı, al atını yine şahlandırarak ileri sürdü. Elçinin tâ önüne geldi. Selamladı. Öyle durdu. Yanına koşan yayan tercümanına söyletti:

— Burada attan ineceksiniz. Prensimizin sarayına yürüyerek gideceksiniz.

Mütevazi Türk:

— Pekâlâ..., dedi.

Atından indi. Geniş omuzlu, orta boylu, düşük bıyıklı, esmer bir adamdı. Parlak ipek kaftanının altından görünen sırma kenarlı neftî esvaplarının, murassâ kemerinin ihtişamı, kalın vücuduna pek uymuyordu. Tavrında ince bir çelebilik değil, durgun bir askerlik vardı. Kalabalık meydan üç yüz Türk ile ağzı ağzına dolmuş gibiydi. Teşrifatçı kumandan kabararak tercümanla bir teklif daha etti:

— Maiyetiniz burada kalacak. Huzura yalnız gireceksiniz.

Türk, tercümana sordu:

— Padişahtan getirdiğim şeyleri ben nasıl yalnız taşıyayım?

Tercüman, kumandana anlattı. Aldığı cevabı Türkçe tekrarladı:

— Maiyetinden üç nefer alacaksın. Onlar da yaya olarak arkandan huzura hediyeleri sokacaklar.

— Pekâlâ...

— Haydi.

Kumandan, atını şahlandırarak "Hurrâ, hurrâ!.." diye kendisini alkışlayan keyifli halka boyun kırarak kabarıyordu. Bu ne zaferdi! İşte koca bir Türk elçisi arkasından yaya geliyordu. Sarayın kapısına gelince attan atladı. Tercüman vasıtasıyla nasıl arkasından huzura gireceklerini, nasıl selam vereceklerini, nasıl dîvân duracaklarını, elçiyle "meşin kılıflı bir davul, kırmızı torbaya konulmuş bir sancak, ağır bir topuz" taşıyan üç askere anlattı. Kılıcını çekti. Taş basamakları bir hamlede çıktı. Büyük dehlizi geçti. Yeni mâbeyinin adamları, Türk elçisini görmek için kapılara üşüşüyorlardı. Elçi, büyük kavuğunu sallaya sallaya yürüyordu! Adımları hem seyrek, hem ağırdı. Etrafında kendine bakanlara gülümsüyor, selamlar veriyordu. İri, siyah gözleri pek şen, pek parlaktı. Sağ kaşı yukarı kalkıktı. Kavuğunun kenarına dokunuyordu. Kumandan taç salonuna gelince durdu, döndü. Türkler'in kıyafetinde teşrifata mugâyir bir şey var mı gibi dikkatle hepsini bir süzdü. Sonra eliyle elçinin pek öne eğilmiş kavuğunu düzeltti. Biraz geri itti. Prensin huzurunda nasıl eğileceklerini işaretle anlattı. Sonra iki tarafında yalın kılıç nöbetçiler duran yüksek kapı perdesini açtı. Önden girdi. Tahtta oturan prense ilerledi. Yerlere kadar eğildi. Geri çekildi. Dışarı çıktı. Elçiyle üç Türk ortada kaldılar... Yüksek tahtın etrafına bütün Boyar reisleri, meşhur muharipler, voyvodalar dizilmişlerdi. Hepsi ayakta duruyorlardı. Açık pencerelerden giren çiğ bir aydınlık, bu ağır saray sükununa karışıyor, kalabalık salona tenha bir mâbed hali veriyordu. Elçi koynundan çıkardığı beratı öptü. Başına koydu. Sonra yere bakarak ilerledi. Tahtta murassâ bir heykel gibi kımıldamayan prense uzattı. Prensin sağ elinde altın bir asâ vardı. Sol eliyle aldığı bu kağıda gayet ehemmiyetsiz bir şeymiş gibi baktı. Sonra solundaki mavi sorguçlu genç mâbeyincisine verdi. Elçi yine gözleri yerde, geri geri gitti. Ortadaki neferin omuzundan topuzu aldı. Bu gayet ağır, altın yaldızlı, sarı parlak kabzalı bir aletti. Yere bakarak yürüyor, gülümsüyordu. Bütün gözler hareketini takip ediyordu. Tahtın önüne geldi. Ansızın... Gözle görülmeyecek bir çabuklukla havaya kaldırdığı bu müthiş topuzu prensin elmaslı tacına öyle bir indirdi ki...

...Salonun içinde kimse kımıldayamadı. Hepsi olduğu yerde dondu. Taş kesildi. Akabinde kaftanının altından büyük bir kılıç sıyıran elçi, Ulahça:

— İşte gördünüz ya... İstiklâl sevdasına düşen asi cezasını buldu!

Diye haykırdı. Gözleri alevlenmiş, boyu birdenbire bir dev kadar büyümüş, kavuğu sivrilmiş, düşük bıyıkları kabarmıştı. Boyar reisleri, zırhlı muharipler, kahraman voyvodalar, cansız gibi kımıldamıyorlar, tahtında kafası ezilmiş ölü hükümdarlarına baka baka titriyorlardı. Elçi, salonun ortasındaki askerlerine döndü:

— Hasan, dedi, git kapıdan davul çal. Mustafa! Sen de Ulahça nara at. Meydandaki askerler hemen silahlarını bırakıp teslim olsunlar.

Sonra sancağı tutana da:

— Haydi, çabuk koş, meydana sancağı dik!

Emrini verdi.

— Başüstüne...

— Başüstüne...

Diye, üçü de koşarak dışarı çıktı.

Saray halkı karanlık duvarlara yapılmış parlak, muhteşem yldızlı resimler gibi sessiz, sakin, cansız duruyorlardı. Hâlâ içlerinden kimse kımıldanamıyordu.

Mum rengi çehrelerin şaşkın gözleri karşısında, bu tek Türk, kaftanının uzun eteklerini omuzlarına attı. Kılıcını kınına koydu. Uzandı, ezdiği başın üstünde duran kanlı topuzu aldı. Yere bıraktı. Sonra tahttaki ölüyü aşağı çekti. Onun yerine oturdu.

Gayet fasîh bir Ulahçayla:

— Haydi padişah namına bana itaat edin!

Dedi...

Sebebi bilinmez bir korkunun şaşırtıcı heyecanıyla dilleri tutulmuş kurt kürklü zengin Boyar reisleri, büyük kılıçlı cesur muharipler, çelik zırhlı voyvodalar, iki dakika evvelki hükümdarlarının daha soğumayan naaşını çiğneyerek, bir anda, bir darbeyle bütün Eflâk'ı zaptediveren bu korkunç Türk'ün elini öpüyorlar, yüzüne bakamıyorlardı.

Sarayın dışındaki muhafızlar da, içerdekiler gibi şaşırdılar. Korkudan kımıldayamadılar. Silahlarını yerlere atıp teslim oldular. Yalnız iki kişinin... Davul çalana "Teşrifatı bozuyorsunuz!" diye kılıç kaldıran sarhoş kumandanla, dolu dizgin kaçmak isteyen birinci zâbitin kelleleri uçuruldu! İşte bu kadar..$kitap$, 578);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 7, $kitap$Kesik Bıyık$kitap$, $kitap$Darvin denilen adamın sözüne inanmalı. Evet. İnsanlar mutlaka maymundan türemişler! Çünkü işte neyi görsek hemen taklit ediyoruz; oturmayı, kalkmayı, içmeyi, yürümeyi, hâsılı hâsılı her şeyi…

Ne kadar adamlar vardır ki hiç ihtiyaç yokken «monokl» dediğimiz tek gözlükleri takarlar. Çünkü terzide seyrettikleri moda albümlerinde­ki resimler tek sözlüklüdür.

Neyse… Lâfı uzatmayalım. Ben de taklitçinin birisiyim. Her modayı yaparım. Altı yedi sene evvel, gördüm ki herkes bıyıklarını Amerikanvari kesiyor, benim de hemen kestirdiğimi tabiî tahmin edersiniz. Ah, evet ben de kestirdim; hakikaten, Darwin’in istediği gibi, ecdadıma benzedim.

Fakat ilk zamanlar o kadar utandım ki, size tarif edemem. Hele ilk gün bir arkadaşa rastgelmeyeyim diye arka sokaklardan eve gel­dim. Kapıyı açan evlâtlık beni bu halde görünce dehşetli bir nâra attı. Kurt görmüş bir kısrak heyecanıyla, haykıra haykıra kaçtı. Ben kapıyı iterek yukarı çıktım. Hınzır, kız, kim bilir anneme neler söylemiş. Oda­ma annem geldi. Ben, dişlerim ağrıyormuş gibi ağzımı tutuyor, bıyıkla­rımı göstermiyordum.

– Ah hain, alçak! Artık benim evlâdım değilsin! dedi.

Hıçkıra hıçkıra ağlıyordu. Zavallı kansız elleri titriyor, yüreğinin şiddetli çarpmasından derin derin geğirmeler göğsünü, başım sarsıyor­du.

– Niçin anneciğim? dedim.

– Niçin mi? diye inledi, hani bıyıkların?

– Bıyıklarımı kesmekle niçin alçak, niçin hain olayım? Annem daha beter ağlamağa, daha beter geğirmeğe başladı:

– Beni anlamaz mı sanıyorsun? dedi. Bıyıklarını farmasonlar keserlermiş. Demek sen de farmasonmuşsun! Verdiğim süt sana haram olsun! Ah, demek sen de farmasonmuşsun da bizim haberimiz yokmuş!..

Ben her ne kadar bu rezaleti sırf taklitçilik yüzünden, hem âdeta haberim olmadan yaptığımı anlatmağa kalktımsa da hiç para etmedi. Annem daha beter ağladı. Lâflarıma inanmıyordu. Dizlerim döverek:

– Seni doğuracağıma keşke taşları doğuraydım!., diye çırpmıyordu.

Tam bu esnada babam gelmez mi?.. Evlâtlık kız bıyıklarımın halini ona da yetiştirmiş. Aralık kalan kapıdan onu kalın bastonuyla beraber yukarı çıkmış görünce titredim. Korkmadım desem yalan söylemiş olu­rum. Mahvolduğumu anladım. Babam hızla içeri girdi. Ben hâlâ ellerim­le bıyıklarımı kapalı tutuyordum. Bastonunu havada savurarak:

– Aç bakayım ellerini!..

diye bağırdı. Artık iş çatallaşmıştı. Hemen bir yalan uydurdum:

– Babacığım, bugün sigaramı yakarken kazara bıyığımın bir ta­rafını tutuşturdum… Onun için kestirdim. Ama bizim ihtiyarda hacı gözü yoktu:

– Sen bana dolma yutturamazsın, dedi, demek ki sokakları doldu­ran züppelerin hepsinin bıyıkları kibritle mi yandı?

Sustum. Cevap vermedim.

Babam açtı ağzını yumdu gözünü…

Babamın hiddeti karşısında ne yapacağımı şaşırıyor, «bıyıklarımı keseceğime keşke kafamı keseydim!» diye içimi çekiyordum. Babam son sözünü söyledi: Beni reddetti, evden kovdu.

– Hemen çık! bir daha sakın buraya geleyim, deme… Çünkü artık bıyıkların çıksa bile namusun yerine gelmez…

Ne yapalım? Çarnaçar çıktım. Gidecek yerim yoktu. Aklıma Topkapı’da bir arkadaşım geldi. «Bari gidip ona misafir olayım» dedim.

Tramvay yoluna doğru yürüdüm. Köşe başında bizim sporcu arka­daşları gördüm. Bana gözleri ilişince:

– Bonjur, bonjur! diye haykırıştılar, işte şimdi adama benzedin… Neydi o pala bıyıklar?.. Mezardan kalkmış bir yeniçeri ağası gibi!..

Ne cevap, ne selâm verdim. Yürüdüm. Annemin, babamın ayrı ay­rı mânalar verdiği felâketimi bu beyler çok muvafık, çok hoş buluyor­lardı.

Topkapı tramvayına bindim. İçerisi tenha idi. Kabahatli gibi bir tarafa iliştim. Geldi, yanıma abani sarıklı, kır sakallı bir hoca efendi oturdu. Biletimi aldım. Arasıra dışarı bakıyordum. Gözüm hoca efendi­ye kaçtı. Dikkat ettim. Dik dik bana bakıyor… Yüreğim hop etti. «Sa­kın bu da bıyıklarım için küfrüme hükmetmesin» diyordum. Gittikçe yüreğimin çarpması ziyadeleşti. Kalkmak, dışarı çıkmak istedim. Hazır­lanıyordum. Hoca efendi gülümsedi:

– Eksik olmayınız oğlum! yar olunuz! dedi. Heyecanıma şimdi hayret de karışmıştı:

– Niçin efendim? diye sordum.

– Sizin gibi şık gençleri sünnetli görmek, bizim için ne büyük bir iftihardır, dedi.

Hoca güldü:

– İşte bıyıklarınızı kestirmişsiniz ya oğlum, dedi, bu sünnet-i şerif değil midir?$kitap$, 230);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 8, $kitap$Teselli$kitap$, $kitap$Batıdan gelen büyük düz yolun tâ ağzındaki taş konak, zairsiz bir türbe gibi sakindi. Yeşil boyalı demir kapısının aralığına yaslanmış ak sakallı, garip, meyus bir kethüdâ; yere, karmakarışık serseri izlere bakarak düşünüyordu. Kapakları örtülü ıssız pencerelerin arkasında sanki derin, duyulmaz bir matem feryadı gizliydi. Beş hafta evvelki bozgunun şehri dolduran yaralıları, kuskunsuz atlar, aç katırlar, kırık arabalar, topallayan askerler, kalkansız süvariler, tolgasız yeniçeriler, mızraksız sipâhîler; yüksek, beyaz duvarlara, geçici bir gölge kabusu halinde, mahzun akislerini bir an sürüyorlar, sonra titreyerek, siliniveriyorlardı.

Bu türbede yatan ölü, Erzurum kumandanı İskender Paşa idi. Haftalardan beri, tozlu bir sanduka içi gibi karanlık odasında, dizlerini acıtan seccadeye kapanmış, yapayalnız oturuyordu. Mihânikî bir huzur ile "Salâtü selam" çekerek beklediği, geç kalan Azrail'di. İşte tam otuz gün... Daima kulağında bir ayak sesi işitir gibi olur, genç kahyasını çağırırdı:

— Fâzıl!

— Efendim.

— Bir gelen mi var?

— Hayır efendim.

— ....

Sadık genç, araladığı kapıyı çekince, yine birden kararan sanduka sükunu içinde, İskender Paşa, galeyansız ibadetine başlardı. Artık dünyaya dair hiçbir ümidi kalmamıştı. İstediği yalnız bir iman selametiydi. Vâkıa korkak bir adam değildi. Ama, muhakkak bir ölümü her gün, her saat, her dakika, hatta her saniye beklemek... Onun cesaretini kırmış, sinirlerini zayıflatmıştı. Evet, ya kafası kesilecek, ya boğulacaktı! Düşündükçe, ensesinde soğuk bir satırın sarih temasını duyar gibi oluyordu. Bu sarih temas silinirken karşısına kendi boğuk hayali gelirdi; gözleri patlamış, kavuğu bir tarafa yuvarlanmış, boynu yağlı bir kement ile sıkılmış, ayağından pabuçları çıkmış, ipek kuşağı çözülmüş, karanlık, köpüklü ağzından siyah dili sarkmış bir naaş... İskender Paşa'nın yerde sürünen ölüsü!

Titrer, gözlerini oğuşturur, yine salât-ü selamlarını çekmeye başlardı. Yakın akıbetinin bu uzvî hatırası o kadar bariz, o kadar kuvvetliydi ki... Çocukluğunun saf muhayyilesini süsleyen cennet bahçelerini, hûri, gılman alaylarını, Tûba ağacını, Sırat köprüsünü şimdi düşünemiyordu bile... Zihni durmuştu. Sinirleri, beyni pek yorgundu. Yemek yiyemiyordu. Boğazına kurşundan bir yumruk tıkanmıştı. Yalnız ara sıra su içerdi. Abdestini tazelemeye kalktığı zamanlar dizleri çözülüyor, gözlerinde karanlık, kırmızı benekler uçuşuyordu. Bazen sedirin üstüne uzanıp dalınca, korkunç, muzip rüyalarla uyanırdı. Ölümden sonrası havsalasına sığamıyor, adem, tasavvuru gibi birdenbire kararıyordu. En büyük hakikat işte, gözünün önünden ayrılmayan, şu kendi boğuk hayaliydi! Evet, hiçbir ümit, hiçbir kurtuluş ümidi yoktu. Kabahati pek büyüktü. Zamanın Süleyman'ı, Türk bayrağını, Viyana surlarına doğru dalgalandırırken... Er meydanlarında beraber şan aldığı birçok arkadaşları, bahtiyar beylerbeyleri, en asil düşmanları önlerinde dize getirirken, o kıymetsiz bir türedinin pususuna düşmüş, perişan olmuştu; Şah'ın oğlu İsmail Mirza, hile ile Erciş'e girmiş, kaleyi yıkmış, kale muhafızı, padişahın o kadar sevdiği cihan pehlivanı İbrahim'in başını kestirmiş, sonra Ahlat ahalisini bin düzenle kandırmış, "Vire" ile şehri terke davet etmişti. Sözde zavallılar serbestçe çekilip gideceklerdi. Halbuki İsmail Mirzâ haini, daha kalenin kapılarından çıkar çıkmaz hepsini, çoluk çocuk, kadın, ihtiyar... Hepsini doğramış, bir tek cana olsun aman vermemişti. Bu canavar katili cezalandıracakken, o, acemi bir asker dalgınlığı ile, aleyhine kurulan pusuya yuvarlanmıştı. Yanında en namdâr kahramanlar; Trabzon, Malatya, Bozok, Karahisar Beyleri şehit düşmüştü. Biga Sancak Beyi Mahmud Bey gibi zarif, kıymettar, şair bir adamla sağ ve sol cenah ağaları esir olmuşlar, ihtimal ki kesilmişlerdi de... Kendi, nasılsa kurtulmuştu! Bu bir mucize idi. Ama keşke kurtulmasaydı. Beklenilmeyen bir ölüm kadar ehemmiyetsiz ne olabilirdi? Fakat bu ölüm beklenildiği zaman ne müthişti!

İskender Paşa, yine ayak sesleri işitti:

— Fâzıl!

— Efendim.

— Bir gelen mi var?

Kahya, kapının aralığından cevap verdi:

— Birkaç zâbit gelmiş efendim.

— Defterdara gönder, onunla konuşsunlar.

— Başüstüne efendim.

Bir aydır her şeyi defterdarına bırakmış, "Bizim artık dünya gâilesi ile uğraşacak vaktimiz kalmadı. Tövbe zamanımızdır." demişti. Halbuki bozuk ordunun erzakını, intizâmını, zapt ü raptını temin edemeyen defterdar, yine ara sıra zâbitleri kumandana yollamaya mecbur oluyordu. Efendilerinin akıbetini, tıpkı kendisi gibi sarih bir ümitsizlikle bekleyen, kapı halkı, artık onu taciz etmiyorlardı. Herkes kendi başının çaresine düşmüştü. İçinde Azrail beklenilen bu boş konağın mezar havasını hiçbir ses bozmuyordu. Vakit vakit esen serin, hiddetli bir rüzgar, duvarlara çarparak çatılardan süzülüyor, tenha sofalarda cinler top oynuyordu.

Fakat İskender Paşa, bir gün seccadesinin üstünde, iki büklüm, sülûke varmış bir derviş tevekkülüyle, muhakkak ölümünü unutmak istedi. O an mazisini hatırladı. Pek gençken Hüsrev Paşa'nın yanındaki silahşörlüğü, sonra kapıcıbaşılığı, daha sonra çavuşluğu hayalinden geçti. "Orta defterdarı" iken evlenmişti. Karısı, çocukları... Çocukları daha pek küçüktü. Şimdi acaba neredeydiler? Ne olacaklardı! Bir vakitler Van kalesinin fethinde gösterdiği yararlıklarla nasıl padişahın gözüne girmişti! Bu tehlikeli kalede ümerâdan kimse kalmaya cesaret edemiyordu. Kendi isteyerek kalmış, kaç defalar düşmanı bozmuştu. Sonra kumandan olduğu Erzurum havâlisinde de nâmı düşmanları titretmiyor muydu? Lâkin işte nasılsa bir tedbirsizlik etmişti. Padişahın bu serhadde gönderdiği yeniçerilerle ümerâ maiyetine "Kışın Erzurum kalesinde çok adam barınamaz" diye izin vermişti. Mirza İsmail'in zuhûrunu hiç düşünmemişti. Elinin altındaki asker pek azdı. Hemen yalnız ümerâ ile kapı halkından asker pek azdı. Sonra, Mirza ile karşılazmazdan bir gece evvel gördüğü o rüya... İşte hatırlıyordu; kendi siyah at üstünde, dar, çalılık bir yoldan giderken, önüne bir yılan çıkmıştı. Bu yılan, iki çatal dilini ona çıkarıyor, çalıların arasına kaçıyordu. Atından atlıyor, koşuyor, onu tutuyordu. Ama tutar tutmaz elleri kan içinde kalmıştı. Artık yılan filan yoktu. Sabahleyin yanına gelen ümerâ ile ulemâya bunu anlatmış, biri:

— Yılan tutmak zehir tutmaktır. Gam ile gussa suretidir.

Demiş, ihtiyar bir hoca da:

— Şahoğlu galiba üzerinize geliyor. İnşallah onu tutacaksınız...

Diye tabir etmişti.

İşte o, bu hayırlı tabire inanmış, Mirza'nın kendini aldatmak için ileri sürdüğü iki alayını görünce, sabrını, kararını, aklını, muhakemesini kaybederek üzerlerine atılmıştı. Vâkıa sonra arkasını kaleye verdi. Saatlerce dövüştü. Altında oniki at öldü. Cenk meydanında gece oluncaya kadar, tek başına kalıncaya kadar vuruştu. Fakat harp, yalnız cesaret miydi? Asıl tedbir lazımdı. Tedbirli, büyük padişah, serhadde o kadar asker tayin etmişken, o, bu hareketin hikmetini anlamamış, birçoğuna icazet vererek evlerine göndermişti. Kabahatı büyüktü!.. Affolunamayacak derecede büyüktü! Bu kabahati ancak ölüm temizleyebilirdi...

Yine ölümünü düşünmeye başladı. Evet, artık İstanbul'dan çıkan cellatla hasekiler ihtimal çok yaklaşmış olmalılardı. Kazaya rızâdan başka ne çare vardı? Yavaş yavaş doğruldu. Odasının hiç aydınlatmadığı karanlığına gözleri alışıktı. Geniş sedir, köşede duran abdest leğen ibriğini görüyordu. Pencerenin kapakları etrafında ziyâdan ince çizgiler parlıyordu. Kalktı. Ve titreyerek, dolabın rafındaki küçük testiden birkaç yudum su içti... Sonra sedire uzandı. Kahyasını çağırdı:

— Fâzıl!

— Efendim.

— Gel içeri.

Uzun, dar cübbeli, bodur üsküflü delikanlı girdi:

— Buyurunuz efendim?

— Fermanımızı getirenlerin buraya pek yaklaştıkları bana malum oldu. Sen hep yola bak. Bekle. Yolda atlıları görünce hemen gel, haber ver. Eğer uyuyorsam uyandır, abdest alayım. Namaza durayım. Ben tahiyyatta otururken, cellat, aldığı emri yapsın. Hasekilere söyle. Vasiyetim budur. Ben hiçbirini görmeyeyim. Anladın mı oğlum?

— Anladım efendim.

Delikanlı hıçkırıyordu. İskender Paşa gözlerini kapadı. Kahya dışarı çıkınca odanın eski sanduka sükutu, sabahsız bir bela gecesi gibi, yine karardı.

Bir gün, akşama doğru, bu abûs karanlıkta, İskender Paşa, tövbe, istiğfar ederken kahya kapıdan içeri girdi. Ağzını açamadı:

— ......

— Ne var, oğlum?

— ......

— Söylesene...

— ... Geliyorlar!

Kimlerin geldiğini sormaya hacet yoktu. Biliyordu.

— Pekala, dedi, vasiyetimi aynıyla icra et... Sakın namazımı fazla bozmasınlar. Ne emir aldılarsa yapsınlar. Ben Allah'la beraberim.

Delikanlı velinimetinin ellerini tuttu. Ağlayarak öpmeye başladı:

— Bana hakkınızı helal ediniz efendim.

— Helal olsun oğlum, inşallah muradına erersin. Sakın bana laf söyletme... Haydi, şimdi şu pencerelerin kapaklarını aç.

Ağlayan kahya, haftalarca örtülü kapakları açtı. İçeriye çiy aydınlık boşandı. Uzaktan, kaldırdıkları toz duman önünde birtakım süvariler koşuşuyordu. Paşa'nın zaten abdesti vardı. Kıbleye doğru serilmiş seccadesinde ayağa kalktı. Başını sağa çevirdi. Açılan pencerelere baktı. Bu mavi göğü, bu beyaz bulutları artık son defa görüyordu. zayıf ellerini kulaklarına götürdü; dünyaya, mâsivâya dair aklında ne varsa unutmak için bir daha kendini zorladı. İçinden "Allah'la beraber olayım!" dedi. Sureleri okuyor, rükûa, secdeye varıyordu. İki rekat kıldıktan sonra tekrar namaza durdu. Hem okuyor, hem istemeyerek nal sesleri, kılıç şakırtıları duyuyordu.

— ... Yukarı çıkıyorlardı!

En hafif bir pıtırtı, dimağında gürültülü akislerle büyüyordu. Kahyasının fısıldayan sesini bir nâra gibi işitti. Vasiyetini onlara söylüyordu:

— Sakın namazını bozmayın.

— Olur, olur.

— Ne emir almış iseniz hemen yapın.

— Peki, peki!

— İşte burada! Gelin...

Arkasındaki kapı açıldı. Vücudunu yakarak damarlarından hızla çekilen bütün kanlarının tıkanmış göğsüne biriktiğini hissetti. Boğulacaktı. Nefes alamıyordu. Tahiyyatta oturuyordu. "Eşhedü enlâ..." derken dizinin üstünde taş kesilen sağ elinin şahadet parmağını kaldırmak istedi. Şuurunun son gayretini sarfetti. Kaldıramadı. Kuvveti yoktu. Ettehiyyâtın aşağısını okuyamadı. Çeneleri kilitlendi. Gözleri kararıyordu. Kalbi durdu. Hatta titreyemedi. Fakat... Hani? Tekrar çarpmaya başlayan kalbiyle zehirli bir ateş bütün vücuduna yayıldı. Her tarafı yanıyordu. Düşecekti. Düşmeden en son bir gayretle selam verdi:

— Esselâmü aleyküm ve rahmetullah...

Soluna da döndü. Sonra, hiçbir tarafa bakmadan gözlerini kapadı:

— Ne duruyorsunuz, haydi!

Diye son nefesini çıkardı.

— . . . . . . . . .

— Size hatt-ı şerifle padişahımızın ihsanları var, paşam!

— . . . . . . . .

Tanımadığı bir ses!... Başını arkaya çevirip, yalın kılıç, yahut elinde kemendiyle yağız bir ifrit görecek yerde, kırmızı esvaplı, şal kuşaklı, sırma üsküflü dört çavuş gördü. Birisi kucağında kundak gibi büyük, sırmalı bir bohça tutuyordu. İkincisinin elinde altın bir kılıç... Üçüncüsüne göz attı, murassâ bir topuz... Dördüncü çavuş yürüdü. Yanına yaklaştı. Diz çöktü. Elinde tuttuğu kırmızı torbayı öptü. Başına koydu. Sonra ona uzattı. Kılıçla kement görmeyen paşa şaşırmıştı. Kendisine uzatılan torbayı dalgın bir isti'calle kaptı. Hızla öptü. Başına koydu, mumu kopardı, açtı. Padişahının yazısını tanıdı:

"... İki cihanda yüzün ak olsun. Şahoğlu askeriyle senin küfvün değildi. Ancak ispat-ı vücud ettin. Ve bahadırlıkta taksir etmedin. Nusrat ü hezimet hod meşiyyet-i Hüdâya mütealliktir. Hatırın hoş tutasın..."

Gözlerine inanamadı. Sevincinden ölecekti. Padişah, eski kahramanlıklarını anlatıyor, uğradığı hezimet felaketi için teselli veriyor, üzülmesin diye kendisine bir hil'at, bir altın kılıç, bir murassâ topuz ihsan ettiğini yazıyordu. Bu ulvi tesliyetnâmeyi, bu adil, bu büyük, bu mukaddes hatt-ı şerifi bitirince, İskender Paşa, o kadar hafifledi ki... Tüy gibi ayağa kalktı. Uzun boyu çelik bir sütun kadar dimdikti. Sararmış yanakları hemen kızardı. İri mavi gözlerinde bir hayat alevi tutuştu. Çavuşta öteki vezirlerin de mektupları vardı. Onları da aldı. Birer birer açtı. Göz gezdirdi. Hepsi padişahın emriyle onu teselli ediyorlardı. Sırma bohçayı, altın kılıcı, murassâ topuzu sedirin üstüne bıraktırdı.

Kahyasına:

— Fâzıl, ağaları bir odaya yerleştir. Rahat etsinler, yarın kendileriyle konuşuruz, dedi.

Yerlere eğilerek kendini selamlayan süslü çavuşların arkasından kahyası da dışarı çıktı. İki dakika evvelki, cansız İskender Paşa, ansızın dirilmişti. Yalnız kalınca gülümsedi. Gerindi. Esnedi. Yavaş yavaş sedire doğru yürüdü. Bohçayı açtı. Düğmeleri elmastan, ağır, sırmalı, erguvanî bir hil'at... Uzandı, kılıcı eline aldı. Sapıyla kını som altındandı. Çekti, sol elinin baş parmağı ile namlu demirini yokladı. Sonra başını aydınlık pencereye çevirdi. Ufukta, yolun tâ nihayetinde yarım batmış güneş, tıpkı yaklaşılmış bir cennet kapısı gibi duruyordu. Baktı, baktı: bu ulvi kapının içinde, hatt-ı şerifin hareketinden bahsettiği büyük orduyu ince mızraklarıyla, bayraklarıyla görüyor gibi oldu. Bu ordu, mert Turan'ın ortasındaki şımarık İran'a adalet nurları saçacaktı. Bütün tüyleri ürperdi. Sevinçten, heyecandan gözleri yaşardı. İşte, yarın, şüphesiz kendisi de... Onlarla beraber kendisi de, şimdi elinde tuttuğu şu altın saplı keskin kılıcı hak uğrunda, hakikat uğrunda sallayacaktı!$kitap$, 704);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 9, $kitap$Perili Köşk$kitap$, $kitap$Sermet Bey döndü, arkasındaki bekçiye:

— İşte bir boş köşk daha...

Dedi.

Küçük bir çam ormanının önünde beyaz, şık bir bina. Mermerdenmiş gibi göz kamaştıracak derecede parlıyordu. Tarhlarını yabanî otlar bürümüş. Bahçesinin demir kapısında büyük bir "Kiralıktır" levhası asılıydı. Bekçi başını salladı:

— Geç efendim, geç!... Orası size gelmez.

— Niçin canım?

— Demin gösterdiğim evi tutunuz. Küçük ama çok uğurludur. Kim oturursa erkek çocuğu dünyaya gelir.

— On iki kişi nasıl sığarız beş odaya! Buraya bakalım, buraya... Tam bize göre...

Bekçi tekrar, katî bir işaretle:

— Buraya oturamazsınız efendim...

Dedi.

Sermet Bey, gözünü köşkten alamıyordu. Her tarafında geniş balkonları vardı. Temellerinin üzerine yaslanmış sanılacaktı. Kuluçka yatan beyaz bir Nemse tavuğu gibi yayvandı. Yirmi senedir, çoluğa çocuğa kavuşalıdan beri, hep böyle bir yuva tahayyül ederdi. Asabî bir isticâl ile:

— Niçin oturamayız? diye sordu.

— Efendim, bu köşkte peri vardır.

— Ne perisi?

— Bayağı peri! Gece çıkar. Evdekilere rahat vermez.

Sermet Bey, gözüyle gördüğüne, kulağıyla işittiğine inananlardan değildi. Eliyle sıkı sıkıya tutup hissetmeyince bir şeyin varlığına hükmetmezdi. Gözle kulak onca birer yalan kovuğuydu. Yalanla hep bize bu dört kapıdan girerdi. Fakat el... Fakat lâmise, hiç dolma yutmazdı. Bütün hurafeler, bâtıl itikatlar dimağımıza hücum için gözle kulağa koşardı. Güldü.

— Perinin bize zararı dokunmaz!

Dedi. Bekçi bir küfür işitmiş gibi Sermet beyin yüzüne baktı.

— Her giren evvela böyle söyler, ama bir ay oturmaz.

— Senin nene lazım. Haydi burasını gezelim.

— Anahtarı sahibindedir.

— Sahibi kim?

— Sahibi Hacı Niyazi Efendi. İşte şu yandaki köşkte oturan...

— Haydi anahtarı alalım.

— Peki, ama...

Döndüler. Sık ağaçlar arasından yalnız üst katının çatısı görünen kırmızı aşıboyalı bir eski eve doğru yürüyorlardı.

İhtiyar bekçi yolda beyaz köşkün tarihini kısaca anlattı. On senedir buraya girenler bir aydan ziyade oturamamışlardı. Evvela peri görünüyor, sonra büyük büyük taşlar atıyor, nihayet gelip camları kırıyor, içeridekilere geceleri hiç rahat vermiyordu. Kiracılardan ikisinin yüreğine inmiş, üçünün evlatlıkları çarpılmış, birisinin karısı korkudan altı aylık çocuğunu düşürmüştü. Gölgelerinde koyunlar otlayan çiçekli badem ağaçlarının altından geçtiler. Kırmızı köşkün yeşil kapısını çaldılar.

Hacı Niyâzi Efendi eski bir evkaf memuruydu. Hürriyette tazminat olarak daireden çekilmiş, ev alıp satmakla geçinmeye başlamıştı. Fakat çok doğru bir adamdı. Senede belki yüz ev sattığı halde kendi perili köşkünü hariçten gelip Hanya'dan Konya'dan haberi olmayan enayi bir müşteriye sokmuyor: "Allah'tan korkarım neme lazım!" diyordu. Köşkünün perili olduğunu hiç saklamazdı. Kapıyı kendi açtı. Bekçi,Sermet Bey'in evi gezmek istediğini söyledi:

— Pekâlâ, buyurun! Dedi.

Önlerine düştü. Bahçeden geçtiler. Hacı Niyâzi Efendi sokakta sarı aba cübbesinin cebinden pirinç bir anahtar çıkardı. Bahçe kapısını açtı. Sermet Bey'e:

— Bu anahtar köşkü de açar.

Dedi. Yürüdüler, bahçe hakikaten biraz vahşiydi. Bakımsızlıktan, ayak basmamış bir dere içine dönmüştü. Köşkün arkasındaki küçük çam ormanında da vahşi bir sükun vardı. Bekçi köşke girmedi. Kapıda kaldı. Sermet Bey, ev sahibiyle gezdi. Tezyinata hiç diyecek yoktu. Alt kat bütün mermerdi. Sarnıç, banyo, kuyu, kümes, ahır... Hepsi tamamdı.

— Kirası ne kadar?

— Çok istemiyorum. Yüz seksen lira. Ama üç seneliğini peşin isterim.

— Niçin?

— Bakınız beyim, niçin: Düşmanlarım, köşk kiracısız kalsın diye peri lafı çıkarmışlar. Birisi girdi mi, herkes fi-sebîlillâh peri propagandasına başlar. Nihayet kiracılar işittikleri yalanı, gördük sanıyorlar. Mesela kış ortası köşkü başıma bırakıp savuşuyorlar. Daha fenası, çıkanlar da propagandacılara katılıyor. İki sene daha böyle giderse malımı ne satabileceğim, ne de kiracı bulabileceğim.

Sermet Bey sordu:

— Köşkünüz ne kadar boş kaldı?

— Vâkıâ şimdiye kadar hemen hiç... Fakat giren, komşuların lafına kapılır. Çok durmaz. Ürker, kaçar.

— Ben ürkmem.

— İnşallah.

— Fakat üç senelik peşin, bu biraz ağır...

— Ne yapayım beyim. Canım yandı. İsterseniz...

Sermet Bey köşkü çok beğenmişti. Hem kirası da ucuzdu. Şimdi üç odalı kulübelerin seneliğine yüz elli lira istiyorlardı.

Hemen o gün kontratı yaptılar. Üç senelik kira olan beş yüz kırk lira peşin verilecekti. Hacı Niyâzi Efendi'nin evinden çıktıktan sonra Sermet Bey bekçiyi çıkardı, bahşiş diye bir yirmi beşlik kağıt verdi. Bekçi:

— Paranıza yazık oldu efendi dedi, üç sene değil, üç ay oturamazsınız.

— Görürsün.

— Görürüz. Hacı Efendi her girenden böyle üç seneliğini peşin alır, ama hiçbirisi bir yaz kalamaz. Verdikleri para da yanar.

Sermet Bey bir hafta sonra kalabalık ailesiyle köşke taşındı. Halis bir zevk ehliydi. Her gece çalgı çağanak, yemek, içmek, keyif, sefa gırla giderdi. Daima akrabalarından kadın, erkek, dört beş misafiri bulunurdu. Sermet Bey Türkiyeli'ydi. Fakat Avrupalıların "Gündüz cefa, gece sefa" düsturunu kabul etmişti. Çocukları mektebe giderlerdi. Kızlarını büyük ticarethanelere kâtip diye yerleştirmişti. Karısı kız mekteplerinde piyano dersi verirdi. Evde çalışmayan yalnız yetmiş beşlik annesiydi. O da mutfağa, hizmetçilere, filan bakardı. Yemeği gece yarısına yakın yerler, yemekten sonra hiç oturmazlar, hemen yatarlardı. Aradan on beş gün geçmedi. Bir gece aşağı kattan bir çığlık koptu. Hizmetçi Artemisya, avazı çıktığı kadar haykırarak yukarı koştu. Arkada, çamların arasında beyaz bir şeyin gezindiğini haber verdi.

— Gözünüze öyle görünmüştür!

Dedi. Gören diğer hizmetçilere de kanmadılar. Çoluk, çocuk, hepsi arka odanın balkonuna çıktılar. Artemisya'nın parmağıyla gösterdiği beyaz hayaleti gördüler. Ağaçların altında duruyor, sanki köşke bakıyordu. Sermet Bey gözlerini oğuşturdu:

— Vay anasını! dedi, telkinin kuvvetine bak!

Karısı, kızları, çocukları korkudan sapsarı kesildiler. Büyük kızı:

— Ne telkini beybaba! İşte karşımızda, görmüyor musun?

Dedi.

— Görüyorum.

— Ey, o halde telkin ne demek?

— Buraya girdik gireli peri masalından başka bir şey işittik mi? Her gelen bir şey söyledi. Şimdi biz bu tesirle böyle hepimiz birden, olmayan bir şeyi görüyoruz.

— Bu mümkün değil.

— Nasıl değil?

Sermet Bey, hokkabaz Kazanöv'ün nasıl bütün bir tiyatro halkına ceplerindeki saati yanlış gösterdiğini filan anlattı. "Gözümüz kulağımızdan giren yalanları görür dedi, fakat elimizi bu gördüğümüz şeye sürmeyiz. Hemen kaybolur". Sonra kalktı. Karısının menetmesini filan dinlemedi. Elini görünen hayale sürmek için bahçeye fırladı. Çamlara doğru gitti. Fakat hayal kaçtı. Kayboldu. O gece evin içinde Sermet Bey'den başka kimse uyuyamadı.

... Artık her gece bu hayali görüyorlardı. Sermet Bey, elini sürmeye çıkınca hayal kaçıyordu. Biraz alışır gibi oldular. Fakat bir gece hepsi uyurken müthiş bir sarsıntı köşkü yerinden oynattı. Balkonlara koştular. Bir şey göremediler. Sabahleyin yemek odasının dibinde kocaman bir taş buldular. Sermet Bey'e annesi: "Bizi bu köşkten çıkarmazsan sana hakkımı helâl etmem" demeye başladı. Beşyüzkırk liraya iki ay oturmak... Bu Sermet Bey'in işine gelecek şey değildi. Ama gece aşırı büyük büyük taşlar ev halkına uyku uyutmuyor, hepsini heyecan içinde bırakıyordu. Sermet Bey, her defasında hayalin üzerine gidiyor, bir türlü elini süremiyordu. Taşların başladığını duyan komşular: "Daha çıkmazsanız camlarınızı da kırar" diyorlardı. Sermet Bey kontratın, "Çıkarken bütün tamirat müstecire aittir" maddesini hatırlayarak daha ziyade canı sıkılıyor, bu cam kırma devresinin hulûlünden evvel bir şey yapmayı düşünüyordu. Yavaş yavaş kendi itikadı da bozulmaya başladı. Nihayet çıkmaya karar verdiler. Fakat başka bir ev bulamıyorlardı. Köşke dair daha bin türlü hikayeler işitmeye başladılar. Sözde burası eskiden kabristanmış. Mutfağın olduğu yerde beşyüz senelik bir evliya yatıyormuş... Sermet Bey, atılan taşlara, kırılan camlara rağmen hâlâ periye inanmıyordu. Bu peri daima çamlığın içine kaçıyor, orada sır oluyordu. Sermet Bey, bir gün çamlığın içine saklanıp birdenbire perinin karşısına çıkmayı, yahut arkasından yavaşça gidip elini sürüvermeyi düşündü. Evdekilerin hiçbiri buna razı olmadı: "Seni hemen oracıkta çarpar!" diyorlardı. Fakat Sermet Bey, bulanan gönlüne rağmen, periye, ecinniye filan bir türlü inanmıyordu. Ertesi akşam koruya gitti. Büyük bir çamın alt dallarından birine bindi. Bekledi, bekledi. Gece yarısı oldu. Köşktekiler de meraktan uyuyamıyorlardı. Zavallıların balkonlarda gezindiklerini görüyordu. Birdenbire yüreği hop etti. Hayal sökün etmişti.

Eliyle dokununca gölge gibi uçup silineceğini katiyen bildiği halde yine Sermet Bey'in dizleri titremeye başladı. İçinden: "Ben korkmuyorum, fakat vücudum korkuyor!" dedi. Yavaşça aşağı atladı. Hayalin arkasından yürüdü. Şeklinin hatları pek sarih gözüküyordu. Yaklaştığını hayalet hiç duymadı. Yavaşça elini uzattı. Beyaz cisme dokundu. Hayal birdenbire fena halde ürktü. Ama kaybolmadı. Döndü, Sermet Bey'i görünce alabildiğine kaçmaya başladı.

Sermet Bey, dokununca kaybolmadığı için bu hayalin peri filan olmadığını hemen anlamıştı. Peşini bırakmadı. Kovaladı. Çamlığın sonundaki alçak duvara dayalı bir tahtaya tırmanırken yakaladı. Gayet kuvvetliydi. Hayal, mukâbele olmadığını anlayınca çırpınmaktan vazgeçti. Sermet Bey:

— Ben sana elâlemle alay etmesini gösteririm!

Diye zavallı hayali sırtladı. Köşke doğru sürükledi. Bağırdı:

— Lamba getirin, suratını görelim.

— ...

Köşk halkı bahçe kapısına inmişti.

— İnsanmış kerata! Ben dünyada ecinni filan yoktur, demez miyim?

Hayal bir türlü beyaz çarşafı başından bırakmak istemiyordu. Sermet Bey zorla çekti. Sakalı bıyığına karışmış Hacı Niyâzi Efendi'yi görünce şaşırdılar. Biçare, yüzünü göstermemek için elleriyle örtüyordu. Arkasındaki Şam kumaşından gecelik entarisi yırtılmıştı.

Sermet Bey bir kahkaha attı.

Kızlar, çocuklar, hizmetçiler alıklaştılar.

Büyük Hanım,

— Niçin ümmet-i Muhammed'i korkutup deli ediyorsun a efendi?...

Dedi. Sermet Bey:

— Onun sebebini ben bilirim!

Cevabını verdi. Sonra büyük kızına hokka kalemle, yazıhanedeki kontrat kağıdını çabucak getirmesini söyledi. Hacı Niyâzi Efendi donmuş gibi, sorulan şeylere hiç cevap vermiyor, hep yüzünü karanlıklara çeviriyordu. Kontrat kağıdıyla hokka kalem gelince, Sermet Bey:

— Haydi bakalım, al eline kalemi!... Yüreğine indirdiklerinin, düşürttüğün çocukların cezasını görmek istemiyorsan söylediğimi yaz, imzayı bas!

Dedi. Hacı Niyâzi Efendi mihânîkî bir hareketle kaleme kaptı. Sermet Bey'in kelime kelime söylediklerini tereddüt etmeden yazdı:

"Kiracım Sermet Bey'den köşkün altı senelik kirası olan bin seksen lirayı peşinen, aldım".

— Hah şöyle!

— ...

İmzasını attı. Beyaz örtüsüne bu sefer yarım bürünmüş olduğu halde, her gece sır olduğu tarafa gitti.

Sermet Bey'in iki senedir köşkte oturabildiğine herkes hayrette kaldı. Komşuları Hacı Niyâzi Efendi'ye:

— Galiba senin evin ecinnileri, başka eve göç ettiler. Yeni kiracın hiç çıkacağa benzemiyor! Dedikçe, evvela sararıyor, sonra kızarıyor, şu cevabı homurdanıyordu:

— Ne abdest, ne oruç, ne namaz, ne niyaz... Karılı, erkekli, çoluklu çocuklu hepsi akşamdan sabaha kadar sarhoş! Ayol onlara ecinni değil, şeytan bile görünemez!$kitap$, 614);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 10, $kitap$Bahar ve Kelebekler$kitap$, $kitap$Küçük salonun fes renginde kalın ve ağır perdeli penceresinden dışarısı muhteşem, parlak bir suluboya levhası gibi görünüyordu. Saf mavi bir sema. Çiçekli ağaçlar... Cıvıldayan kuşlar... Uyur gibi sessiz duran deniz... Karşı sahilde mor, fark olunmaz sisler altındaki dağlar, korular, beyaz yalılar... Ve bütün bunların üzerinde bir esâtir rüyasının havâi hakikati gibi uçan martı sürüleri! Pencerenin önündeki şişman koltuğa gayet zayıf, gayet sarı, gayet ihtiyar bir kadın oturmuştu. Bahar ve hayata dargınmış gibi arkasını dışarıya çevirmişti. Sönmüş gözleri köşelerdeki gölgelere karışıyordu. Karşısında, bir şezlonga uzanmış esmer, güzel bir kız, siyah maroken kaplı bir kitap okuyor; pencereden, çiçek, kır kokuları; deniz, dalga fısıltıları getiren tatlı bir nisan rüzgârı giriyordu. Bir saatten beri ikisi de susuyor, öyle duruyorlardı. Bu ihtiyar büyük nine tam doksan yedi yaşında idi. Köşelerin hafif karanlıklarından bazen uyanır gibi ayrılan gözlerini ara sıra, karşısında kitap okuyan genç kıza, bu torununun torununa atfediyordu... Birden, üç dişi kalan buruşuk ağzını açtı. Esnedi. Bir mumya uzvu kadar sararmış, katılaşmış elini başına götürdü. Kahve rengindeki yemenisinin altında daha beyaz görünen saçlarına dokundu. Bir an düşündü. Yine esnedi. Galiba uyanacaktı. Arkasındaki açık pencereden giren muharrik rüzgâr onu tehyic ediyor, kuşların güneşli cıvıltıları, çiçek ve çimen kokuları hayalinde uzak, ezeli bir fecir, nihayetsiz, mülevven bir sabah uyandırıyordu. Yavaş yavaş kamburunu arkasına dayadı. Ellerini dizlerine koydu, başını kaldırdı. Biraz doğruldu. Torununun torununa:

— Yavrum, niçin susuyorsun? dedi. Biraz konuşalım.

Genç, esmer kız, yeni neslin son Türk kadınlarının o asla tatmin edilemeyecek olan ebedi hicran elemiyle bulutlanan siyah gözlerini kitabından ayırmayarak:

— Okuyorum büyükanneciğim.

Dedi. Ancak on sekiz yaşında vardı. Şezlongdaki mühmel uzanışı ona müstesna bir letafet veriyor, ince jüponun altında bediî bir vuzuh ile irtisam eden kalçaları daha dolgun, daha geniş, dizleri daha narin, daha mütenasip, eteklerinin pembe ve beyaz gölgeleri içinde pek şuh, pek uyanık duran bacakları daha tombul, daha nefis, ayakları daha küçük görünüyordu. Tuttuğu siyah maroken cildin üzerinde beyaz bir tenevvür le parlayan parlak, zarif ve ince elleri asi bir istical ile göğsünden fırlamak ister gibi kabaran memelerine dayanıyor, sanki onları zaptediyordu. Gür, siyah saçları mağmum ve hüzünlü çehresi etrafında mesut edici, düşündürücü bir zevk veriyor gibiydi. Büyük nine sordu:

— Okuduğun ne, kızım?

— Bir roman.

— Neden bahsediyor?

— Hiç.

Büyük nine tekrar daldı. Karşısındaki, senelerce evvel ihtiyarlayıp ölen torununun bu güzel, bu taze torununa bakıyordu. Bu vücut işte hayatın baharı idi. Arkasındaki, görmek istemediği şu pencerenin dışarısındaki gürültülü, kokulu bahara niçin bu kadar yabancı duruyordu. Kendisini tehyiç eden, mukavemet olunmaz bir gençlik arzusu veren, on yedi yaşında bir âşığın busesi kadar leziz ve muharrik olan bu nisan rüzgârı, niçin onun meçhul matemlerini örtmüyor, onun dudaklarında biraz tebessüm, gözlerinde biraz şule uyandırmıyordu. Tekrar sordu:

— Söyle yavrum. O roman ne diyor?

Genç kız büyük gözlerini kaldırdı. Kitabı dizlerine indirdi. Nazik bir şive ile:

— Büyükanneciğim, Fransızca bir roman işte...

Dedi. Lakin büyük nine merak ediyordu, mutlaka anlamak istiyordu:

— İsmi ne?

— Désenchanter...

— Ne demek?

— "Sevinçten ve saadetten mahrum kadınlar" demek.

— Onlar kimmiş?

— Biz... Türk kadınları...

Büyük nine düşündü. Sol eliyle siyah, parlak saçlarını düzelten torununun torununa şimdi pek elemli bakıyordu; bu kız tıpkı büyük matemler geçirmiş, felaketler görmüş bir zavallı gibiydi.
Hiç gülmüyor, hep mahzun duruyordu. Ah, işte hep bu kitaplar onları zehirliyor, onları solduruyordu. Onları bahara, saadete yabancı bırakıyordu. Ansızın kalbinde bir acı duydu. Bu genç, bu güzel kıza acıyordu. Titreyen kadît ellerini koltuğunun yanlarına dayadı. Hiddetlenmiş gibi biraz yükseldi:

— Sevinçten, saadetten mahrum kadınlar, Türk kadınları mı? dedi. Hayır hayır! Türk kadınları asla sevinçten, saadetten mahrum değildiler. Sevinçten ve saadetten mahrum olanlar sizsiniz. Şimdiki kadınlar... Siz bozuldunuz. Siz büyükannelerinize benzemediniz. Ah biz!... Gençken ne kadar mesuttuk. Bahar, şu arkamdaki bahar bizi sevinçten deli ederdi. Şimdi siz bunları görmüyorsunuz, siz bu zehirleyici kitaplar üzerine düşüyor, kararıyor, soluyor, soluyor, hırçın, berbat, tahammül olunmaz bir mahluk oluyorsunuz.

Genç kız gülümsedi. Büyük ninesinin böyle hiddetli serzenişlerini her vakit dinler, bazen onunla münakaşa ederdi.

— Hiç siz okumaz mıydınız, büyük nineciğim? diye sordu.

— Okurduk. Kibar ve zengin efendiler kızlarına Farisî öğretir, Cami dersleri gösterirlerdi. "Tuhfe-i Vehbî" 'yi okuturlardı. Fuzûlî'nin, Bâkî'nin gazellerini ezberlerdik. Mesnevî'yi anlardık. Mükemmel seci'ler, kafiyeler yapar, kocalarımızla müşâare eder, hafızamıza, zekamıza, nüktelerimize onları hayran ederdik. O vakit bir kadın için en büyük medih: "Fâzıla, edîbe, şaire, âkıle...." idi. Şimdi siz Frenk mürebbiyeler elinde büyüyor, kendi lisanınızın güzelliklerini tanımıyor, başka memleketlerin, başka şeylerini öğreniyorsunuz. Onlara benzemek istedikçe, kendi benliğinizden uzaklaşıyor, etrafınızdan nefret ediyor, hakikaten sevinçten ve saadetten mahrum kalıyorsunuz. Ah... At elinden o kitabı!

Esmer, güzel kız yine gülümsedi:

— Peki, büyük nineciğim, dedi, bu kitabı atayım. Okumayayım. Sonra bize müebbet ve yıkılmaz bir hapishane olan bu sıkıcı evin içinde, bu mevkufiyet in yalnızlığı içinde çıldırayım mı? Okuyor, eğleniyor, biraz teselli buluyorum.

&mdas; Hayır kızım, okuyor, fakat eğlenemiyorsun. Gözlerini görsen... Bir bulut, bir sis içinde gibi! Bütün bütün fenalaşıyorsun. Bu kitaplar hep zehir, hep keder...

— Peki söyleyiniz, okumayayım da ne yapayım?"

Büyük nine düşünmeye başladı; evet, ne yapsın? Şimdi hakikaten her taraf hapishaneye dönmüştü. Seksen sene evvelki hayatı birden hatırladı; o vakit erkeklerden ayrı bir kadınlar âlemi vardı ki, şimdi tamamıyla dağılmıştı. Bu âlem pek genişti. Binlerce kadın birbiriyle konuşur, görüşür, eğlenirlerdi. Kendilerine mahsus eğlenceleri, zevkleri vardı. Moda yoktu. Annelerinin esvaplarını kızlar giyer, büyük ninelerinin mücevherlerini torunlar takardı. Sırmalı çedik pabuçlar, kırmızı ferâceler... ah hele kırmızı ferâceler... Baharın yeşil çimenleri üzerinde, seyir yerlerinde kadınlar tıpkı bir gelincik çiçeği gibi parlarlardı. Hiç aralarında çirkin, yani zayıf, hastalıklı yoktu. Erkekler yalnız kadınlarını tanırlar, işlerinden sonra erkence evlerine gelirler. Zevcelerine doyulmaz aşk ve muhabbet sahneleri ibda ederlerdi. Kıraathaneler, gazinolar, birahaneler, kulüpler, tiyatrolar, kafeşantanlar, bekarhaneler, bütün bu Türk erkeklerini eşlerinden ayıran, zavallı Türk kadınlarını tenha evlerde unutulmuş bir bekçi gibi bırakan felaket mahalleri yoktu. Kadınlar erkekleriyle üzülmeden yaşıyor, sonra o vakitki aşı boyalı büyük evlerin büyük sofalarında, havuzlu, kameriyeli bahçelerinde, bostanlarda, deniz kenarlarında, cesim, nadir yalılarda toplanıyor, eğleniyor, mesut oluyorlardı. Ne oyunlar, ne âdetler, ne zevkler vardı ki, bugün hepsi tamamıyla unutulmuştu.

Bugün Frenkçe okumak, mütemadiyen esvap değiştirmek, moda yapmak çılgınlıklarından, soğukluklarından, boş bir tekebbür den, mânâsız ve münasebetsiz bir tefevvuk iddiasından başka bir şey yoktu. Alafrangalık bir veba gibi içimize girmiş, yanaklarımızın allığını, dudaklarımızın tebessümünü silmiş, ferâcelerimizi parçalamış, pabuçlarımızı atmış, parmaklarımızı narin bir mercan gibi parlatarak güzelleştiren kınalarımızı bile ortadan kaldırmıştı. Eşyamızı, esvaplarımızı değiştirirken ruhlarımızı da değiştirmişti; her şey yalan, her şey sahte, her şey taklit oldu. Ananelerimiz öldü. Saadet uzak bir hayale, yetişilmez bir hulyaya inkılâp etti. Âdetlerimizle beraber sevinçlerimiz de söndü. Şimdi şaşkın ve mustarip bir nesil!... Her şeyden nefret eden, her şeyi fena gören, karanlık gören, berbat, hasta, tedavisi imkan haricinde bir nesil... Ah şimdiki mariz ve müteverrim muhit...

Büyük ninenin gözleri kapanıyordu. Seksen sene evvelki saadetlerin bugünkü ıstıraplarıyla seri ve ani mukayesesi, zihninde şedîd bir yorgunluk husûle getiriyor, onu hala yaşadığına müteessif ediyordu. Genç ve esmer kız yüz yaşına girmeye birkaç adımı kalmış olan bu annesinin annesinin annesinin annesine, bu mükerrer büyük ninesine dalgın dalgın bakarak onun zamanındaki kadınların saadetinin ne olabileceğini tahayyül ediyordu. Fakat bunu bulamıyordu:

— Sustunuz, büyük nineciğim... dedi.

İhtiyar kadın, buruşuk gözlerini açtı:

— Ah!... Eski günleri, eski saadetleri düşünüyorum.

— Eski zamanda, sizin zamanınızda bugünden fazla ne vardı, nineciğim?

— Çok... birçok şeyler...

Büyük nine tamamıyla doğruldu. Söyleyeceklerini zihninde toplar gibi bir an düşündü. Sonra yine başladı. Genç kız onun kırık dişli ağzının içindeki derin sivri karanlığa bakıyor, oradan çıkan kelimeleri sanki ziyade temaâşâ ediyordu.

— Evet yavrum, birçok şeyler vardı. Her şey bizim için zevk, eğlence idi. Her şey! Çocukluk, mektebe başlayış, ferâceye giriş, kocaya varış, doğuruş, hatta ihtiyarlayış bile... Bunların hep ayinleri vardı. Her kadının bu devirleri diğer birçok kadınlar için bir zevk, bir eğlence vesilesi olurdu. Bütün hayatımız eğlence içinde geçerdi. Bir hafta olmazdı ki bir mektebe başlama, bir sünnet, bir düğün, bir lohusa cemiyeti görmeyelim. Esvaplarımız, kınalarımız bile eğlenceye vesile olurdu. Mânilerimiz, şarkılarımız vardı. Toplanır, aramızda müşâere eder, kış geceleri dîvanlardan tefeül ederdik, mevsimler bile bir eğlence idi. Her mevsimin kendine mahsus âdeti, eğlencesi, ananesi vardı. Daha hiç açmamış, bir senelik gül ağaçlarının dibine akşamdan beyaz kavanozlar kor içine yüzüklerimizi, yüksüklerimizi atar, ertesi sabah güneş doğarken mani söyleyerek tekrar çıkarırdık. Birbirine benzemeyen bin mani bilen, bütün kış herkesin lafına, bir söylediğini bir daha tekrar etmeden binlerce kafiye bulan kadınlar vardı.

Büyük nine ateh getirmiş ihtiyarların yalnız çenelerine mahsus olan o yorulmaz faaliyetle devam ediyor, sözünü uzatıyordu. O esnada bir kuş kümesi pencerenin yakınındaki bir ağacın dallarına konmuştu. Şiddetle cıvıldaşıyorlar, keskin çığlıklarını ihtiyarın hafif ve titrek sedasına karıştırıyorlardı:

— Evet, yavrum biz sizin gibi: 'Ne yapalım?' diye düşünmezdik. Buna lüzum yoktu. Can sıkıntısının ne olduğunu bilmezdik. Hâsılı her şey gülmeye, eğlenmeye vesile idi. Mesela bahar... Ah, siz odalarda kapalı oturuyorsunuz. Bahar geldi mi, biz hepimiz bahçelere dökülürdük. Baharın kendine mahsus eğlenceleri, ananeleri vardı.

— Ne gibi büyük ninecigim?

— Ne gibi olacak, bahar da her mevsim gibi eğlence vesilesiydi. Biz bir senelik hayatımızı baharda tefeül eder, güler, eğlenir, oynardık. Ah bu tefeül... Pek şairane, pek latif, pek hassastı. Daima doğru çıkardı. Hepimiz îtikat ederdik.

— Nasıl?

— Bahar geldi, ağaçlar çiçek açmaya, yapraklar yeşillenmeye, çimenler baş göstermeye başladı mı, bizim gözlerimiz artık odalarda duramazdı. Bahçeye koşar, baharın ortasında gezinirdik. İlk göreceğimiz kelebek bir senelik talihimizdi. Onu tecessüs eder, onu beklerdik. İlk kelebeğin beyaz, yahut pembe olması için mâniler söyler, dalların üzerine beyaz ve pembe kumaş parçaları atardık. Sarı veyahut siyah bir kelebek göreceğiz diye korkar, ne kadar heyecanlar geçirirdik.

— Niçin?

— Çünkü kelebeklerin birer mânâları vardı. Ah, siz bunları bilmez, bunlara îtikat etmezsiniz. Beyaz kelebek: Saadete, talihe... Pembe kelebek: Sıhhat ve afiyete... Sarı kelebek: Kedere, hastalığa... Siyah kelebek: Felakete, matem ve ölüme delalet ederdi. Beyaz kelebek görünce talihimizin o sene açık olduğuna, mesut olacağımıza kâil olurduk... Bahar çiçekleri altında beyaz kelebeğin şerefine semâîler okurduk...

Büyük nine devam ediyor, ilk defa küme halinde görülen kelebeklerin de umumî mânâlarını anlatıyor, beyaz kelebek kümelerinin zenginliğe, pembe kelebek kümelerinin bolluğa, sarı kelebek kümelerinin kıtlığa; kırmızı kelebeklerden müteşekkil ve pek nadir görülen meşum kümelerin mutlaka kanlı bir muharebeye, siyah kelebek kümelerinin fetrete padişahın öleceğine işaret olduğunu söylüyor, uzatıyor, büyük vakalardan evvel hep bu kümeleri o vakitki kadınların müşahede ederek erkeklerine haber verdiklerini hikâye ediyordu. Genç ve esmer kız artık dinlemiyor; büyük, siyah gözlerini büyük ninesinin arkasındaki pencereden görülen nisan semasının mavi ve beyaz aydınlığına dikmiş, tahayyül ediyordu. Hakikaten seksen sene evvel kadınların mesut olmaları lazım geliyordu. Kendileri, yeni nesil okudukça, anladıkça, erkeklere yaklaştıkça iptidâi kadınlıklarından, dişilikten uzaklaşıyorlar, ruhlarda bir isyan, bir ihtilal tutuşuyor, eski kadınlığın zevke, saadete vesile addettiği dişilik kayıtları kendilerine ateşten, demirden bir zincir gibi geliyordu. Hususî bir mâbet kadar sessiz, meçhul duran evlerine hapishane nazarıyla bakıyorlar, siyah çarşaflı kalın peçeleri ezici, soldurucu, vahşi, merhametsiz esaret örtüleri telâkkî ediyorlardı. Fakat haksız mıydılar? Mademki "terakkî" den ictinap kabil değildi; terakkî ise mutlaka değiştirmek, mutlaka eskiye benzememek idi, o halde asırlarca evvelki Türk kadınlığı da iptidâi, mebnâî halinde kalamazdı. Kuklalıktan, bebeklikten, masumiyetten, hâsılı dişilikten çıkacak, hakiki kadın haline gelecek, erkeklere tefevvuk etmese bile müsâvî bulunacak, bütün mânâsıyla insan, insan olacaktı... Büyük ninesinin "tarih-i mukaddes" hikâyeleri gibi garip vehimler içinde uzayan sözlerini artık işitmiyordu. Hayalinden bir sene evvelki gürültüleri, sevinçleri, nutukları, tiyatroları, konferanslarıyla Meşrutiyetin ilanı geçiyor, hâlâ tükenmez el şakırtılarını, alkış kabuslarını işitiyor gibi oluyordu. O günler kendileri için ne mesuttu. Bir an, bu siyah, sıkı esaretten azat edileceklerini, insanlık hakkına nâil olacaklarını ümit etmişlerdi. Ah bu ümit, nasıl çabucak sönmüş, söndürülmüş; bu hayal nasıl, ne feci bir surette kırılmıştı... Düşünüyor, ağlamak istiyor, titriyordu. Lakin... Lakin istikbâlden bir şey ümit edemezler miydi? Türk kadınlığı bir gün yüksek idrakiyle, altı asırlık tesadüfî, tabii bir istifa sayesinde harika haline gelen hüsnüyle, zekasıyla, bir Avrupalı kadın gibi insanlık sahnesine çıkarak ihtiramlar, perestişler önünde yükselemeyecek miydi?... Bugünkü tevekkül daha ne kadar devam edebilirdi? Büyük nine nihayetsiz hikâyesine devam ediyor; genç, esmer kız tahayyül ediyor, zihninde müphem hayallere karışan abus suallere cevap veremiyordu. Birden gülümsedi. Kelebeklerle tefeül etmek... Bu pek hoş olacaktı. Eski Türk kadınlığının îtikatları yeni Türk kadınlığının talihine nasıl bir hüküm verecekti? Merak ediyordu. Uzandığı şezlongdan doğruldu. Ayağa kalktı. Büyük nine susmuştu. Torununun bu ani kalkışına taaccüple bakıyordu. Sordu:

— Ne var kızım, neye kalktın?

Güzel, esmer kız gülerek:

— Ben de bu bahar hiç kelebek görmedim. Kendim için değil, benim gibi olanlar için Türk kızları için, bütün Türk kızlarının talihi için bakacağım.

Dedi, pencereye yaklaştı. Büyük nine titreyerek koltuğundan kalktı.

— Gözlerim o kadar görmez ama diyordu, ben de bakayım sizin için...

İkisi de pencerenin kenarında idiler. Sağda genç kız muhteşem ve levent endamıyla yükseliyor, solda minimini ve kambur büyük nine çürümüş bir balmumu külçesi gibi, sessiz ve donuk duruyordu. Dışarıya bakıyorlardı. Bütün tabiat gözleri kamaştıran tatlı, sıcak bir aydınlıkla parlıyordu. Denize güneş aksetmiş, onu başka âlemlere akıp giden ebedî, nihayetsiz bir gümüş nehrine benzetmişti. Ağaçların ufak, koyu yeşil yaprakları hazdan, hayattan titriyor, yollara beyaz çiçekler düşüyordu. Karşı sahil tirşe dağları, mor koruları, beyaz yalılarıyla bir serap memleketini, bir peri payitahtını andırıyordu. Susuyor, bakıyorlardı. Henüz bir kelebek görmemişlerdi. Çiçek tarhları üzerinde küçük sinek kümeleri görünüyor ve birden kayboluyorlardı. Tek bir martı yakın bir tehlikeden, meçhul bir şeâmetten kaçar gibi hızla geçiyor, haykırıyordu. Nerede oldukları görülmeyen kuşlar mütemadiyen ötüyorlar, cıvıltıları canlı ve tannan bir ziya yağmuru gibi semadan yağıyor zannolunuyordu. Genç kız birden, elini kalbine götürdü, yavaş bir sesle:

— Ah işte...

Dedi.Pencerenin yakınında, ağacın çiçekli dalları altında siyah bir kelebek uçuşuyordu. Gösterdi. Büyük nine korkunç ve iskelet parmağıyla:

— Fakat ben senden evvel şu beyazı gördüm.

Diye mermer havuzun üstünde dolaşan bir kelebeği gösterdi. Genç kız son bir cebirle ona da baktı:

— Ah büyük nineciğim, iyi göremiyorsunuz, dedi, o beyaz değil, sarı bir kelebek...

...Ansızın ruhuna meçhul bir elem hücum etti, gözleri karardı. Bu parlak ve taze tabiat şimdi ona meyus görünüyor, mermer havuz genç, esir bir melikenin türbesine, bahçenin tarhları müteverrim ve mahbus kızların metruk çiçekli kabirlerine benziyordu. Geri çekildi. Yine şezlonga uzandı. Büyük nine de kendisine ölümü ihtar eden bu sarı, siyah kelebekli bahardan ürkmüş, yine arkasını dönmüştü. Koltuğunda yusyuvarlak oturuyor, kamburunu iyice çıkarıyordu. Genç kız elinden bırakmadığı siyah maroken kaplı kitabını açtı, bu kitap şimdi siyah, cesim, ölü bir kelebek gibi onun yüzünü tamamıyla örtüyordu. Okumuyor, irsi, intisalî bir vehim ile kelebeklerin yalan söylemediğine; zavallı yeni neslin, şimdiki Türk kadınlığının talihi ancak felaket, keder, ölüm olduğuna, ebediyyen siyah kefenini yırtamayacağına, tesettürden kurtulamayacağına, evlerin boş ve tenha duvarları arasında, meçhul çiçekler gibi açmadan solacağına, doğmadan öleceğine kanaat getirir gibi oluyordu... Mazi, batıl îtikatlar o kadar kuvvetli, müthiş idi ki, bütün idrake, bütün ilme, bütün fenne, bütün hakikate galebe çalıyor, tahavvül kanununun o muhayyel nazari kuvvetini esasından kırıyordu. Düşünüyordu; fakat bu batıl îtikatlar, bu haşin, anûd, katil mazinin anif tahakkümü yalnız Türklere, yalnız Türkiye'ye mahsus değildi. Birkaç hafta evvel Paris'te tahsilde bulunan kardeşi, oturduğu evin tabldotunda perhiz münasebetiyle et ve yağ bulunmadığını, Paris'te aileler arasındaki Katolik deliliğinin, dini taassubun bir mislini Sudan'da, çöllerde, kumlu, hudutsuz yamyamlar memleketinde bile bulmak mümkün olmayacağını yazıyordu... Birden kendisi gibi başka ufuklar, başka saadetler, başka hayatlar tahayyül eden mahrum kadınların romancısı, büyük bir garp muharririnin şâkirdine her şeyin bir hududu olduğundan bahsettikten sonra: "...Lakin insanların behimiyetine nihayet yoktur!" dediğini hatırladı.

Pencereden, sevdiğine kavuşmadan ölen genç ve müteverrim bir âşıkın son veda busesi kadar mahzun ve nazik bir rüzgar giriyor, taze mezarlar üzerine bırakılmış, taze çelenk kokuları getiriyor, odanın gölgelerinde görünmez, matemli hayaller dalgalanıyordu...

Büyük ninenin gözleri kapanıyordu. Bu meşum tefeülün ihtiyar dimağında husûle getirdiği yorgunluk ona bir uyku ilacı gibi tesir etmişti. Genç kız... Genç, esmer kız gözlerini kitaba dikmiş, okumuyor, kitabı tutan zambak ellerini asi, anarşist göğsüne bastırarak, içinden dudaklarına yükselen kalbî ihtilali, bu şedîd, sebepsiz hıçkırığı tutmaya çalışıyordu. Odanın uyutucu gölgeli sükununda sanki bu iki vücut eski, yeni Türk kadınlığının meyus, teselli kabul etmez iki timsali idi. Biri, bir asır evvelki neslin son numunesi, hayattan ziyade ölüme, nisyana ait bir hatırası... Diğeri, bugünün bir asırlık mecburi ve meşum terakkinin tagayyürün narin ve tatmin olunmaz bir çiçeği idi. Netice itibariyle ikisinin de talihi bu kapalı tenha oda, bu muhteşem, süslü mezar idi. Pencerenin yakınlarına gelen kuş kümesi, bazen şedid bir cıvıltı, aydınlık bir gürültü koparıyor, sonra susuyordu. Büyük nine uyudu. Artık hafif, kuvvetsiz bir ihtizar hırıltısı ile horluyordu. Torununun torunu, genç kız, güzel kız, esmer kız hâlâ hıçkırığını zaptediyor, donmuş gibi, şezlonguna uzanmış duruyordu. Geniş pencereden intizamsız fasılalarla giren kokulu ve çiçekli bahar rüzgarının cereyanı ansızın deminden gördükleri siyah kelebeği getirdi! Bu siyah kelebek parlak, muhteşem tabiatın, çiçekli, müşfik baharın cennetinde, cehennemin, zulmet, cehalet müvekkilinin siyah ruhunu andırıyordu. Şimdi bu siyah ruh çimen, çiçek kokularıyla gelmiş, şu geniş pencerenin önünde çırpınıyordu. İçerdeki, müstebit muhitin, hain mazinin, zalim îtikatların doğmadan katlettiği bu canlı ölüleri, onların müebbet sükununu seyrederek mahzuz ve mütelezziz oluyor, nerede oldukları belli olmayan kuşlar insafsız ve yakıcı bir hücuma uğramışlar gibi ansızın bütün kuvvetleriyle cıvıldamaya başlıyor, bütün tabiatı istila eden şedid, feci cıvıltılarla acı acı feryat ediyorlardı.$kitap$, 1089);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 11, $kitap$İlk Namaz$kitap$, $kitap$Oh, bu sabah ne kadar soğuktu, yatağımın hararetlerini terk ettiğim vakit, çılgın fırtınalarla haykırarak, tehditkâr rüzgarlarla camları döğerek, geçen gecenin bütün bürûdetini massetmiş olan soğuk terliklere çıplak ayaklarımı sokunca, içimde bakıyye-i leyl bir üşümenin titrediğini hissettim. Hizmetçim tabii ki uyuyordu, onu bu yakıcı soğukta sıcak yatağından kaldırmaya acırdım. Odamın kapısını açtım. Dışarıda kesici ve parçalayıcı kışın, müfteris soğukları yüzümü ve ellerimi tokatladılar. Bu merhametsiz tokatların altında kollarımı sıvadım. Abdestimi aldım. Odama dönünce yalancı bir sıcaklık, bir nefes-i teselli gibi, havlunun altından kollarıma, yüzüme, ıslanmış saçlarıma temas ediyordu. Daha fecr-i sâdık uyanmamıştı. Fecr-i kâzibin donuk, kırmızı sükuneti gecenin serâdik-i zalâm-ı bâridini parçalayarak büyüyor ve genişliyordu. Pencereye dayandım. Önümde, zîr-i pâyimdeki bütün evler, ebedî bir uykunun uyanılmaz kabuslarını itmâm ediyor gibi câmid ve bî-hayat duruyorlardı. Deniz, nâmahdut bir incimâd-ı laciverdi ile uyuyor ve fecrin zâil gölgeleriyle titreyen uzak ve sisli sahillere beyaz dalgalarıyla nihayetsiz bir hatt-ı fasıl çiziyordu.

Evlerin arasında fakir ve nâçiz, fakat bir azamet-i maneviye ile semaya doğru yükselen Eski Cami'in küçük ve ihtiyar minaresi daha boştu. Sonra... Bu dakika-i ezeliyette, bütün o intihâ-i leyâl sincâbî zulmetler, mâî bir şeffafiyet-i sürh gibi takattur ederken, minarenin şerefesinde genç müezzin zıll-ı zâifi hareket etti. Ben hırkama bütün bütün büründüm. Soğuktan büzülmüş ve mütefekkir, bu kainat-ı melul ve esmere karşı unutulmaz bir hitab-ı ulûhiyetin hâtırası gibi derinden akis ve ruhumu lerze-rîz-i haşyet eden ezanı dinlerken, onbeş senedir kalkabildiğim bu büyük ve meşbû-ı ruhaniyet sabahların birincisini düşünüyordum. Ah, onbeş sene evvel...

Şimdi muhit-i tesellisinden ne kadar uzak bulunduğum annem, dünyada en sevdiğim, dünyada yegane prestiş ettiğim bu vücud-ı muhterem, işte derhatır ediyorum, onbeş sene evvel beni ilk sabah namazına kaldırmış idi. Galiba yine böyle bir kıştı. Onun odasına bitişik olan küçük odamdaki küçük karyolamda uyurken bir buse-i esir u hâr gibi alnımı okşayan nazik eliyle, nazik ince parmaklarıyla saçlarımı tarayarak:

— Haydi Ömer'ciğim kalk, demişti, kalk, haydi yavrucuğum.

Ben gözlerimi açmıştım. Köşedeki küçük yazıhânemin üzerindeki yanan küçük gece kandili —an, bunu unutamam, bu bir kedi kafası idi— iki pencereli olan odamın beyaz, muşamba perdelerinin esmerliklerini aydınlatıyor ve yeşil camdan gözleriyle bakıyordu.

— Fakat anneciğim, demiştim, daha gece...

Her vakit öptüğü yerden, sol kaşımın ucundan tekrar öperek:

— Yok yavrucuğum, saat oniki, sonra vakit geçer...

Diye koltuklarımdan tutarak kaldırdı. İçi fanileli küçük terliklerimi giyerek ve gözlerimi yumruklarımla uğuşturarak onu takibettim. Karanlık sofadan bir lahzada geçerek odasına girdik. Bağdaş kurmuş bir zenciye benzeyen siyah ve alçak soba gürüldeyerek yanıyordu.

— Aa... Pervin de kalkmış...

Pervin —hizmetçimizdi— elindeki sarı güğümü sobanın üzerinden indiriyordu. Onun kalkacağına hiç ihtimal veremezdim. Annem demişti ki:

— Pervin her sabah kalkar.

Ben hiç kalkmadığım halde onun her sabah kalkmasına taaccüp ettim. Hırkamı çıkardılar, kollarımı sıvadılar, abdest leğeninin yanına çömeldim. Anneciğim:

— Öyle yorulursun.

Diye küçük bir iskemleyi altıma koydu, ona oturdum:

— Haydi, besmele çek!..

Pervin ılık suyu ellerime döküyor, annem baş ucumda.

— Yüzünü... Kollarını, yine üç defa...

Diye fısıldıyor, unuttukça:

— Aa, hani başına mesh?

Gibi ihtarlarla yanlışlarımı bana tekrar ettiriyordu. Abdest bitince annemle beraber yavaş bir sesle namaz duâlarını okuyarak kollarımı ve yüzümü kuruladık, Pervin de ayaklarımı kuruladı. Ve çoraplarımı giydirdi. Isınmak için sobanın önüne gitmiştim. Arkama dönünce, annemi, arakiye seccadeyi açıyor gördüm... Sonra başına yeşil baş örtüsünü örterek beni çağırmıştı:

— Gel...

Gittim. Küçücük ben, onunla bir seccadede, bir yavru samimiyet ve saadetiyle o muazzez, hassas anne vücudunun yanında durdum. İki lakırdı ile, bana, yapacağımı, evvelden öğrettiklerini tekrar etti:

— İki rekât sünnet... Gece öğrendiklerini zammet, unutmadın ya?

— Hayır...

— Haydi...

O, iftitah tekbirini ellerini omuzlarına kaldırarak kadın gibi yaparken, ben de gayr-i ihtiyarî onu taklit etmiştim. Sünneti bitirdikten sonra, bana, gözlerinin nûşin ve nafiz bir tebessümü ile gülerek:

— Yavrum, demişti, sen kadın mısın? Kadınlar öyle başlar, sen erkeksin, ellerini kulaklarına götüreceksin.

Ve hararetli elleriyle benim küçük ellerimi kulaklarıma kaldırarak:

— İşte böyle...

Diyerek erkek iftitahını öğretti. Ben de tekbiri öyle alıp annemden farkımı, niçin erkek olduğumu, erkekliğin ne olduğunu, erkek olmanın yalnız küçük kızları dövmek ve onlara hâkim olmaktan başka da farkları olacağını düşünerek namazı bitirdim.

Duâ ederken sordum ki:

— Nasıl duâ edeceğim anne?

O duâ ediyor ve dudakları hareket ettikçe baş örtüsü de ihtizâz eder gibi oluyordu. Başını salladı, duâsını bitirdikten sonra, daha hâlâ hatırımda:

— Evvela İslam olduğum için ey cenâb-ı vâcibül-vücut hazretleri sana hamd ederim, de... Sonra vatanımızın düşmanlarını perişan etmeni senden istirham ederim, de... Sonra da bütün eziyet çeken, hasta olan, felakette bulunan, fakir olan Müslümanların selamet ve sıhhatlerini senden temeni ederim, de... Kendin için, kendi iyi olman ve şeytanın yalanlarına aldanmaman için duâ et!

Demişti. Ben bu basit ve Türkçe duâyı, annemin dolabındaki birbiri üstüne duran ve karıştırmaklığım "duâ kitaplarıdır, sakın ilişme!" ihtarı ile daima men olunan, yıpranmış, Arapça, ve esreli üstünlü kitapları derhatır ederek içimden söyledim, fâtiha...

Annem seccadeyi toplayarak bana uyuyup uyumayacağımı sordu, uykum var mıydı? Bunu bilmiyordum... Cevap vermedim.

— Haydi öyleyse, git kitabını getir, dersini dinleyelim.

— Peki.

Artık esmer ve duman gibi bir aydınlıkla tenevvür eden sofadan hızla geçtim. Odamın perdeleri biraz beyazlaşmış, küçük gece kandilinin yeşil gözleri sönerek siyah iki nokta gibi kalmış; sanki, geceleri kendisine bakarak uyuduğum bu kedi kafası ölmüş, terk-i hayat etmişti. Yazıhânemin üstünde açık duran kitabımı kaptım, annemin yanına koştum, hiç yanlışım çıkmadı. Annem geceleri derdi ki:

— Yatmazdan evvel dersini üç defa oku, yavrum, uyurken melâikeler sana onu öğretir.

O melâikeler bu gece de, uykumda bana dersimi öğretmişlerdi. Annem müşfik aferinlerle saçlarımı okşadı. Ve:

— Daha mektebe çok vakit var.

Diye beni kendi yatağına yatırdı. Uykum yoktu, anneme bakıyordum. Yeşil baş örtüsü başında, bu zulmet-i münevvere içinde, bir hayal gibi hareket ederek Kur'an'ını aldı ve pencerenin kenarına, geniş sedire oturarak mühtez ve rakik sesi ile tilâvete başladı. Ruhumda bir aks-i enîn-i şiir âlûd bırakan bu güzel sesi dinleyerek... Büyük, yeşil baş örtüsünün altında, tıpkı ölen bir hemşireme benzeyen güzel ve âsım çehresini görerek... Ve yavaş yavaş sallanan başının aheng-i hafif-i münâcâtını seyrederek dalıyordum. Perdelerin altından görülen dumanlı sema gittikçe aydınlanıyor, geç kalmış birkaç yıldız koyu lacivert bir atlasa düşmüş mâî ve nadide elmaslar gibi parlıyor, vâpesîn-i mâî neşrederek parlıyorlardı. Annemi bir meleğe benzetiyordum. Bu tahayyülle melâikeleri düşünerek... Kur'an okuyan annemin şimdi etrafına toplanmaları gereken melâikeleri müşahede ediyorum zannederek dalıyordum. Yüzümün üstünde, ahirette güller bitecek ve cehenneme girecek olursam katiyyen yanmayacak olan sol kaşımın ucunda tatlı bir ürperme duyuyor, sonra annemin münevver bir zambak aydınlığıyla parlayan dudaklarının kımıldamasına bakarak.... O görülemeyen melâike kanatlarının saçlarıma, annemin şimdi Kur'an tutan ince parmaklarıyla okşadığı sarı ve çok saçlarıma dokunduklarını hisseder gibi oluyor ve dalıyordum.

Ah, onbeş sene evvelki sabâvet ve şimdiki ben... Tatsız, neşvesiz, muhabbetsiz, aşksız ve heyecansız, her şeysiz, boş bir hiçten daha boş geçen hayat-ı serâyı taabâlûd... Şimdi mülevves emelleriyle, hırslarla, hakikatte kıymetsiz olan baîdül-vusul arzularla, hâsılı bütün bunların bir icmal-i mebhûtu olan o sebepsiz ve tahammülsüz bîkararlılıklarla mecruh olan ruhum, mecruh olan kalbim ve maneviyatım... Şimdi, daha bu gece görülmüş gibi, onbeş saniye evvel görülmüş ruhanî ve bir rüyayı kıymetdar gibi saadetleri unutulamayan ve zaten velveleli ve hüsranhîz bir rüya olan bu ömr-i fâni içinde yalnız kabus olmayan sabâvet ve hâtıratı... Şimdi düşünüyorum ki, hayatta bu muztar ve şefkatsiz mâzilerin güzâriş-i ademinden mütehassıl ne garip bir hiçlik, ne zevalperver ve pür hayal bir beyhudelik, ne müphem, ne esrar âlûd bir sürat var!...$kitap$, 469);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 12, $kitap$Kurbağa Duası$kitap$, $kitap$Taşra âlemi... Yani İstanbul'un dışında geçen hayat, ne hoştur! Bunu ancak yaşayan bilir. Bir taraftan eşraf, ulemâ filan! Öbür taraftan memurlar, zâbitler, muallimler... Sonra kasabanın çift, çubuk sahibi yerli ahalisi... Her sınıfın, her zümrenin ayrı kahvesi, ayrı eğlencesi, ayrı zevki vardır. "Beynessınıf" denilebilecek yegâne adam kazanın belediye doktorudur. O daima herkesle konuşur, düşer, kalkar. Muallimlerin, memurların, zâbitlerin oturdukları kahvelere girer. Eczane ise eşrafın kulübüdür. Büyük rütbeli memurlar da oraya uğrarlar. Avukat yazıhaneleri de bir dereceye kadar eczaneye benzer.

Hâsılı taşra, başlı başına gayet hoş bir âlemdir. Yedi, sekiz, belki dokuz sene oluyor, ben de İstanbul'a pek uzak olmayan bir kasabada idâdi muallimi idim. Başlı başına bir âlem olan taşrada, mektep de, başka bir âlemdir. Âdeta âlem içinde bir âlemdir! Programları, gayeleri birbirine zıt; dört, beş mektebin yetiştirdiği yaşlı, genç, zeki, budala, zevzek, sükutî yirmi muhtelif adam: Müdür, muavin, muallimler, muînler... İdare memurları... Evvel zamandan kalma, hani o bir tarafından güneş batarken öbür tarafından doğan eski kocaman imparatorluğumuzun en uzak köşelerinden gelme leylî talebe.. Her ırktan, her cinsten –lisanlarından başka hiçbir şeyleri Türkleşmemiş– bir sürü çocuk... Fakat, bu kadar bariz tezatlar arasında o ne samimi ahenktir! Mutaassıplar, mürtecîler, liberaller, sonra hiçbir muayyen mesleği, meşrebi olmayanlar birbirleriyle kardeş gibi geçinirlerdi. Bir riyâziye muallimi vardı ki, aşırı derecede açık fikirliydi. Tabiat muallimi hepimize kara cahil nazarıyla bakıp için için acıyan ciddi bir gençti. Ben edebiyat muallimi idim. Fransızca muallimi bir Yahudi idi. Nöbetçi olduğu vakitler, gece müzakeresinde, çocukların kendisine sorduğu lügatları latin harfleriyle cep defterciğine yazar, ertesi günü mânâlarını benden anlardı. Bir kere "cezbe-i Rahman" ın ne demek olduğunu zavallıya sormuşlar. İyi anlamamış, defterine "cezve-i Rahman" yazmış. Muallimlerin odasında beni tuttu:

— Cezve-i Rahman ne demek?

Dedi.

— Öyle şey olmaz!

Diye güldüm, ısrar etti. Kendisine soran talebeyi buldurdu. Kitabı açtık. Yanlış anladığı meydana çıkınca, bu aramızda bir alay mevzuu oldu. Biçarenin adı "Cezve-i rahman" kaldı, gitti.

Hele Müdür... Ben dünyada bu kadar intizamperver, kanunperver, usulperver bir adam görmedim. Bir kere maiyetinin hiçbirisiyle hususî münasebette bulunmaz; mektep heyetinin haricinde, tıpkı bir esatir mâbudu gibi ayrı yaşardı. Aramızda lakabı "zımnında" idi. Son derece ehemmiyet verdiği meclis günleri, odasında toplandığımız vakit, hiçbirimize laf söyletmez, hepimize "zımnında, zımnında, zımnında" diye ayrı tahrîratlar yazdırır, herhangi mesele olsa, aynı kelimelerle, aynı cümlelerin nihayetine mâhut "zımnında"yı takarak bir şey kaleme aldırınca hallettim sanırdı.

Arkadaşlarımın içinde en sevdiğim ulûm-ı diniye hocası Bâhir Efendi idi. Medreseden sonra darülfünunu da tamamlamıştı. Yaşı elliye yaklaşıyordu. Fikrinde musır, cerbezeli, açıkgöz, tuhaf, şen bir adamdı. Benimle dostluğuna sebep, terbiye hakkındaki fikirlerimizin bir olmasıydı. Çünkü ben her ne kadar milliyetperver bir liberal isem de, "terbiye"nin daima "muhafazakârâne" olması lazım geldiğine mûtekidim. İçtimâi inkılabın yeri mektep değil, hayattır. Muallimlerin vazifesi çocuklara, eski hayatın terbiyesini ibrâm etmektir. O da işte benim gibi düşündüğü için, meclislerde ikimiz taraftarlarımızla bir kuvvet teşkil eder, liberallere, yeni asrî terbiye taraftarlarına ağız açtırmazdık. Bâhir Hoca'nın en meftun olduğum şeyleri canlılığı ile "mebnî-aleyh, mebnî-bih, mebnî-leh" gibi tâbirleri idi. Kavga eder gibi konuşur, kelimelerine sanki yumruk şeklinde vücutlar vermek istiyormuş gibi sağ kolunu –bir Karagöz çevikliğiyle– sallardı. Kusuru yalnız nargilesiydi. Buna o kadar müptela idi ki, kahvede, mektepte, günde on tane içmeden yapamazdı. Nargile bu... Cigara filan gibi bir şey değil. Havaleli... Müdürden, müfettişlerden gizlemek lazım... Bir gün kahvemizde oturmuş, portatif bir nargile şekli düşünüyorduk. Mesela içildikten sonra üzeri çıkarıldı mı, sürahiye benzesin, lüle cebe girebilsin... Bâhir Hoca:

— Ya marpuç?

Diyordu.

— Cübbenin altına, beline sararsın.

— Kırılır.

— Fesinin içine çörekle...

— Sığmaz...

Böyle konuşurken içeri, belediye doktorunun girdiğini gördük. Bizim yanımıza geldi, selamlaştık. Oturdu. Cuma günü Bektaşî Tekkesi'ne gideceklermiş. Kuzu, saz, biraz da mey varmış. Bizi de davet etti.

Ben:

— Gidemeyiz!...

Dedim. Biz muallimdik. Öyle sazlı, sözlü, içkili meclislere giremezdik. Doktor ısrar etti: "Siz içmezsiniz. Kulaklarınızı tıkarsınız. Gözlerinizi bağlarsınız." diyordu. Zaten arkadaşlardan birkaçı razı olmuş... Bâhir Hoca:

— Nargilemi götürürseniz gelirim.

Dedi. Doktor:

— Götürürüz. Hem vallahi ben götürürüm, hocam!

Diye yemini bastı.

Ne şen, ne babayânî bir delikanlıydı. Adeta kasabanın canlı bir neşesiydi. Hastalar ilacından ziyade onun sözlerinden şifa bulurlardı.

Cuma günü cümbür cemaat Bektaşî Tekkesi'ne gittik. Burası eski mesut zamanlarda taptaze kalmış bir cennetin hayaline benziyordu. Sanki tarih denen fırtınanın rüzgarları bu asırlık çınar ağaçlarının arasından, beyaz münzevî binanın sakin çatısı üstünden hiç geçmemişti. Etrafta setleri olmasa tabii bir göl sanılacak derecede büyük havuz zümrüt gölgeler içinde, nilüfer rüyalar açmış, uyuyordu. Dervişlerin yaydığı hasırlara yan geldik. Telgrafçı udunu, tapu memuru kanununu aldı. Kemancı Aleko da gelmişti. Saz başladı. Doktor: "Sâki benim!" diye herkese sunuyor, Bâhir Hoca'nın önünde dikilip kalıyordu:

— İşte benim nargilem var?

— Bir yudum?

— Ömrümde bir katre ağzıma almamışım.

— Bir yudum al, gargara et, sonra tükür.

— Ne faide?

— Vallahi muzâdd-ı taaffündür.

Bâhir Hoca, bu gibi meclislerde kara mutaassıp görünmek istemezdi. Ağzına bir kadeh rakı aldı. Fakat doktor hocayı gıdıkladı. Birkaç damla yutturdu. Yuttuğunu inkar etmekle beraber, bu birkaç damla ona birkaç küp neşesi verdi. Gülüyorduk. Eğleniyorduk. Lâkin kafamız kazan gibiydi! Bu yeşil cennette ardı arası kesilmez bir cehennem gürültüsü vadı: Kocaman havuzun içinde belki bir milyon kurbağa... Avazları çıktığı kadar haykırıyorlardı. O kadar ki, âdeta birbirimizin söylediğini işitemiyorduk.

Doktor:

— Vay anasını!...dedi, bunları nasıl susturmalı? Kulaklarmız patlayacak.

Dervişler:

— Ne yapsanız susturamazsınız.

Diyorlardı. Bâhir Hoca'dan başka hepimiz kalktık. Çünkü dayanılacak gürültü değildi. Taş, toprak, elimize ne geçtiyse havuza atmaya başladık. Kurbağalar bu tecavüzümüzden hiddetlenmiş gibi daha beter bağrışmaya koyuldular. Doktor, gazeteler tutuşturdu. Korkup kaçsınlar diye üzerlerine attı. Hayır, hayır... Ne yapsak susmuyorlar daha ziyade azıtıyorlardı. Sazı duymak mümkün değildi. İçimizden birisi:

— Buradan kaçmaktan başka çare yok!

Dedi.

— Nereye gidelim?

— Havuzun uzağında bir yere...

Biz böyle hicret müzakeresi ederken nargilesinin başında unuttuğumuz Bâhir Hoca'nın:

— İstersem, ben onları bir anda sustururum.

Dediğini işittik.

— Nasıl?

— Bir nefes ederim.

— Ey?..

— Hemen susarlar.

Gürültüden neşemiz kaçmışken, hepimiz yine güldük. Doktor: "Bu kurbağalar yarım başağrısı değil ki, bir nefeste dursunlar; bunlar baş belası!" diyordu. Fakat Bâhir Hoca, yine hiddetlenmiş bir Karagöz tehâlükü ile yumruğunu sallıyor, hepimizin itikatsızlığına sövüp sayıyordu. Onun bağırtısı bir taraftan, bir milyon kurbağanın kopardığı kıyamet bir taraftan... Hâsılı bir curcunadır gidiyordu. Meclisin neşesi kalmamıştı. Bâhir Hoca:

— Herkes yerine otursun, dedi, ben havuzun kenarına gideyim, nefes edeyim. Susmazlarsa yüzüme tükürün...

— Haydi, haydi öyleyse Hoca...

— ......

İnanmıyorduk, lâkin "bir alay çıkar" ümidiyle yerlerimize oturduk. Hoca kalktı. Nargilesini eline aldı. Havuzun kenarına gitti. Arkasını bizden tarafa çevirmişti. Sulara doğru üfürdüğünü gördük. Bir dakika geçmedi. Kurbağalar birdenbire susmuşlardı. Koca havuzdan bir çıt bile çıkmıyordu. Şaşırmıştık. O, yumruğunu sıkarak muzafferane döndü, geldi.

— Ne yaptın Allah aşkına!

Diyenlere:

— Görmediniz mi? Gözlerinize de mi itimadınız yok, nefes ettim.

Cevabını verdi.

Yarım saat geçince kurbağalar yine ötmeye başladılar. Artık korkmuyorduk. Bâhir Hoca kalkıp havuzun kenarına gidiyor, bir nefeste yine hepsini susturuyordu. Giderken sevgili nargilesini "sarhoşsunuz, kırarsınız" diye bizim yanımızda bırakmıyordu. Akşam kadar eğlendik. Bâhir Hoca'nın nefesine Kemancı Aleko bile inandı. Doktor inanamıyor, fakat gözüyle gördüğü neticeyi de inkar etmek cesaretini gösteremiyordu. Yerli memurlar hayretten rakıya bile devam edememişlerdi. Bektaşi dervişleri dalgın dalgın, nefes sahibine bakıyorlar, kimbilir akıllarından neler geçiriyorlardı.

Ertesi akşam, kahvede Bâhir Hoca ile yan yana oturmuş İstanbul gazetelerini okuyorduk. Ben okuduğumu anlamıyor, onun Bektaşi Tekkesi'nde kumanda verir gibi kurbağaları nasıl susturduğunu düşünüyordum. Doğrudan doğruya kendisine sorsam, eminim ki, yine "Gözlerine de mi itimadın yok! Nefes ettim, kör müydün?" diyecek, beni de kurbağalar gibi susturacaktı. Fakat ben enayi değildim. Ona zihnen, ilmî bir pusu kurdum. Evvela gazeteleri bıraktırdım. Gayet tatlı bir ruhiyat bahsi açtım. Böyle şeylere çok meraklıydı. Hayvanlarda ruh olmadığını, mahlukatın maneviyat haricinde tıpkı nebatat gibi yaşadıklarını anlatıyordum.

— Ben de bu fikirdeyim.

Dedi.

— Hayır, yalan söylüyorsun.

Dedim.

— Vallahi...

— Hayır, yalan...

— Ne biliyorsun?

— Çünkü sen kurbağalara nefes ettin. Demek ki hayvanların maneviyat haricinde yaşadıklarını bilmiyorsun.

Kollarını masanın üzerinden çekti. Arkasına dayandı, durdu. Gözlerime dik dik baktı. Aşağı tükürse sakalı, yukarı tükürse bıyığı idi. Öyle bir vaziyete sokmuştum ki... Kalın kaşlarını çattı:

— Ben kurbağalara nefes etmedim!

Dedi.

— Ya nasıl susturdun onları?

— ....

Ağzını açamıyordu. Fena sıkışmıştı. Aklı sıra, ya cahilliği kabul edecek, ya hakikati söyleyecekti.

— Söyle öyleyse, ne yaptın da, kurbağalar sustular?

— Şey, canım... Budala mısın? Nefes filan olur mu?.. Şey ettim...

— Ne ettin?

— Nargilenin marpucunu sarkıttım...

— Ey?..

— Kurbağalar onu yılan sandılar. Hemen dibe kaçtılar.

...Fakat taşra hayatının bir vasfı da sır saklamaktır.

Bâhir Hoca: "Saf adamların itikatlarını bozmamalı. Onlara ilmî hakikatlerin lüzumu yok. Sakın marpucu kurbağalara gösterdiğimi kimseye söyleme! Varsın, nefes ettim diye bilsinler" dedi.

Ben, bu sırrı ağzımdan hiç kaçırmadım. Bütün kasaba halkı hocanın nefes kerâmetini işitti. Hatta Bektaşiler de buna şahitti. Doktorun bile şüpheleri yavaş yavaş gevşedi, eridi. Bâhir Hoca'nın bir üfürüşte kurbağaları susturduğundan bahsolunduğu vakit, zavallı boynunu büküp:

— Dünyada ne kadar meçhul var. İlmimiz bu meçhulün yüz milyonda biri bile değil!..

Der, o her vakitki şuh kahkahasını atamazdı...$kitap$, 571);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 13, $kitap$Yalnız Efe$kitap$, $kitap$Sabahtan beri yürüyorduk. Düşe kalka geçtiğimiz sarp keçi yolları bazen sel yarıkları içinde kayboluyor, bazen sık fundalıklardan ayrılarak, dibinde sivri sivri çam tepeleri görünen karanlık çukurlara sapıyordu. Ayı avına gidiyorduk. Kılavuzun Kum dere köyünün en namlı nişancılarındandı. Beraber tırmanacağımız yüksek ormanlı dağların daha çok uzağındaydık. Vakit vakit ince bir yağmur serpeliyordu. Güneş yoktu. Nihayetsiz mor bir kubbeyi andıran dumanlı gökten sonsuzluğun geçmiş saatlerini hatırlatır gamlı guguk sesleri aksediyordu. Artık iyice yorulmuştum. Omzumdaki martin gittikçe ağırlaşıyordu.

— Biraz dinlensek, dedim.

Kılavuzum güldü. Onun kır çember sakallı şen çehresi pembeleşti:

— Kesildin mi? diye sordu.

Sırtında çiftesi ile üç günlük yiyeceğimizden başka benim kebemi de taşıyan bu dinç köylüye yorgunluğumu söylemedim.

— Ha biraz gayret! Yarın başına bir çıkalım, oradan öte Akkovuk’a kadar yol iyidir, dedi.

-...

Yarım saat daha tırmandık. Ayaklarımızın altından küçük taşlar, kireçli topraklar dökülüyordu.

Gayet büyük bir çam ağacının yanına gelince kılavuzum:

— İşte yarın başı! dedi.

Yerler çamurdu. Çiseleyen yağmurun dallara çarpan damlaları derin bir fısıltı çıkarıyordu. Ben hemen çöktüm. Çamın kalın gövdesine arkamı dayadım. Cebimden paketimi çıkardım. Sırtından yükünü indiren ihtiyar avcıya uzattım:

— Yak bir cigara bakalım!

Ağır bir tavırla:

— Burada tütün içilmez, dedi.

Sordum:

— Niçin? Namazgâh mı burası?

— Hayır!

— Ya ne?...

Başını salladı. Gizli bir şey söylüyormuş gibi yavaşça:

— Burası Yalnız Efenin “sır olduğu” yerdir, dedi.

Serin bir rüzgâr yağmurun fısıltısını çoğaltarak esiyor, üstümüzdeki siyah bir çadır gibi açılan çam dallarını titretiyordu. Anadolu’nun bu yalçın ufuklu, bu boş, bu kayalık, bu korkunç tarafı, Bozdağı’na giden bu ıssız yol eskiden beri eşkıya uğrağı idi; bunu bilmiyordum. Ben tenha bir geçidin gizli bir köşesinde uyuyan küçük bir köyde doğdum. Ger Ali’nin, Köroğlu’nun, Develi’nin, Cellav’ın menkıbeleri içinde büyüdüm. Bilmem onun için mi, eşkıya hikâyelerini dinlemeyi pek severim.
Paketimi cebime soktum.

—Anlat bana baba, bu Yalnız Efe kim? nasıl sır oldu? dedim.

İhtiyar avcı torbasının yanına bağdaş kurdu, çiftesini kucağına uzattı, iri ela gözleriyle dik yarın keskin kenarına, karşıdaki yağmurla ıslanarak koyu kan rengine giren derin granit uçurumlara baktı, baktı. Sonra bana döndü:

—Anlatayım. Ben şimdi elli yaşını geçiyorum. O vakit pek ufaktım. Onu gören kadınları dinlerim. Kendisi hiç erkeğe gözükmezdi.

— Niye gözükmezdi?

— Çünkü kızdı.

— Kız mıydı?

— Evet.

Hayretim boşuna gitti. Geçmişi seven, bütün harikaları geçmişte sanan, geçmişi kut sayan her yaşlı köylü gibi masum bir şevkle hikayesine devam etti:

“Dağa çıktığı zaman daha on altı yaşındaymış. Babası gençliğinde bize köye göçmüş, kızından başka kimsesi yokmuş.

“Bu adam, bir gün nasılsa Ese oğlunun çiftliğinden geçer. Oradaki yabancı korucuların birinde alacağı varmış, onu ister. Vermezler. O da galiba kötü bir laf söyler. Hemen zavallıyı öldürürler. Kızı duyunca babasının ölüsüne gider. Ağlamaz, sızlamaz. Kimin vurduğunu anlar. Sonra kazaya gelir, hükümete koşar. Babamı vuran filandır, tutun! der. Aldıran olmaz. Kız yine köye dönmez. O vakit, nereden geldiği, nereli olduğu belli olmayan sarhoş bir zaptiye mülazım varmış, Eseoğlu’nun ahbabıymış. Kız her gün onu tutar, “Babamı vuranı daha tutmayacak mısın?” diye sorar. Bir gün bu sarhoş, kızcağıza öfkelenir, ağzını bozar, “Bre kahpe, bir daha buraya gelirsen senin kafanı kırarım!” der. Kız korkmaz, zaptiyelerin yanında ona “işte bunlar da şahit olsun sen bu gün babamı vuranı tutmazsan ben seni öldüreceğim!” der. Zaptiye mülazımı bu lafa bütün bütün gazaplanır, fırlar, Yörük’ün kızını iyice döver, zaptiyelere sokağa attırır.
Kız bir zamanlar görünmez olur...

“Bir gün sarhoş mülazım, Eseoğlu’nun verdiği bir ziyafete giderken kafasına bir kurşun yer, hemen orada can verir. Vuranı ararlar bulamazlar. “Yörük’ün kızı vurdu” diye bir laf olur. Ama buna kimse inanmaz. Herkes onu İzmir’e birinin yanına evlatlık gitti sanır. Fakat bir hafta geçmeden, Yörük’ü öldüren korucu da vurulur. Biraz sonra hükümete Yörük’ün davasını hasır altı ettiren çiftlik sahibi Eseoğlu’nun boğazlanmış ölüsünü bağdaki yatağında bulurlar. Kasabalı ağaların çiftliklerine koruyucu, hergeleci, çoban gibi gelip silahsız ahali içinde tüfekle gezen ne kadar yabancı varsa yavaş yavaş hepsi vurulmaya başlar. İş o dereceğe varır ki, yabancılar yalnız kıra çıkamaz olur. Nihayet takım takım buralarını bırakırlar, kendi yurtlarına dönerler. Zalim zaptiyeleri, köylüyü soyan memurları, rençperi dolandıran madrabazları hiç görünmeden öldüren bu efenin kim olduğu bir zaman anlaşılmaz.

Bu efe tek başına. Yanına uşak filan almaz. Müracaat edenleri ters yüzüne çevirir. İşte bunun için köylüler ona “Yalnız Efe” derler. Tam on beş sene Yalnız Efe’nin yüzünü kadınlardan başka kimse göremez. Dağda erkekle karşılaşınca, uzaktan “gözlerini yum!” diye bağırırmış, sonra yanına gelirmiş. Kim gözünü açarsa hemen öldürürmüş, gözünü açmayan erkeğe; “size zulüm eden kim? rüşvet alan memurunuz var mı?” diye sorarmış. Onun korkusundan kaza da kimse kötülük yapamazmış. Zenginlere, kadınlara haber gönderir, “filan fakire yardım ediniz. Filan öksüzü evlendiriniz. Filan köprüyü yapınız. Filan köyde bir mektep kurunuz.” gibi emirler verirmiş. Hem çok sofuymuş. Benim teyzem bir gün odundan gelirken onu görmüş. Anlatırdı. Başında yeşil bir namaz bezi sarılıymış. Arkasında erkek elbisesi varmış, yamaçta namaz kılıyormuş, peri gibi güzelmiş...

“Evet, bir zaman onun korkusundan kimse kimseye haksızlık edemez olmuş. Haksızlığa uğrayan düşmanını, “gider Yalnız Efe’ye söylerim!” diye korkuturmuş. On beş sene ne köyümüze, ne kazamıza yabancı, yağmacı gelmez olmuş. Öşürcüler, ağnamcılar, tahsildarlar, zaptiyeler köylerde kuzu gibi namuslu dolaşırlarmış. Rüşvet değil, ikram olunan yemişi bile kimse alamaya cesaret edemezmiş.

“Yalnız Efe’ den kimsenin şikayeti yokmuş. Ne kimseyi dağa kaldırmış ne de fidye istemiş. İstediği hep fakirler, kimsesizler, dullar, öksüzler içinmiş. Camisine bakmayan köye haber gönderir; “Gelecek Ramazana kadar mescitleri tamir etmezlerse samanlıklarını yakarım.” dermiş. Onun sayesinde camiler şenlenmiş, köylü zulümden kurtulmuş, öksüzlerin, yoksulların yüzü gülmüş. Her köyün korusunda gizli bir ağaçta bir heybe asılı imiş. Köy halkı bu heybe boşaldıkça içine sucuk, şeker korlarmış. Yalnız Efe’nin kaza içinde belki elli dalda heybesi varmış. Kimseye ağırlık olmaz, kimseyi sıkıştırmaz, herkesin gönlünden kopanla geçinirmiş.

“Uzatmayalım... İşte tam o sırada Söke tarafında gayet azgın bir Rum eşkıyası türer. Devlet bu haydutlara karşı bir nizamiye taburu çıkarır. Döne dolaşa bu tabur bizim tarafa da gelir, Rumlar’ın izlerini bir türlü bulamazlar. Kasabada Yalnız Efe’nin namını işitirler. Boş durmamak için onu tutmaya kalkarlar. Yerli zaptiyeler kılavuzluğu kabul etmezler. Yalnız Efe bunu haber alır. Boz dağı’na geçmek ister. Bir bölük asker ondan evvel davranır, arkadan dolaşır, Akkovuk’u tutar. Bir bölük askerde aşağıdan çıkmaya başlar. Yalnız Efe’yi tam burada sıkıştırırlar. “Teslim ol!” derler. Yalnız Efe: “siz askersiniz, benim kardeşlerimsiniz, canınızı yakmak istemem. Savulun, yoluma gideyim!” der. Dinlemezler. Üzerine ateş ederler. Yalnız Efe birkaç askeri elinden, kolundan, kulağından hafifçe yaralar. Tekrar: “asker kardeşler, bırakın beni sizin canınızı yakmak istemem!” diye haykırır. Yine dinlemezler. Akkovuk’tan gelip de geçidi saran bölük de ateşe başlar. İki ateş arasında kalınca:”asker kardeşler, benim yüzümden birbirinizi vuracaksınız; ben gidiyorum, ben artık yoğum, ateşi kesin, yürüyün buluşun!” diye haykırır. Bir zaman daha yaylım ederler. Nihayet Yalnız Efe’nin sesi kesilince vuruldu sanırlar. Yavaş yavaş yürürler. Dik yolun önünü arkasını adım adım ararlar. İşte bu çamın dibinde Yalnız Efe’nin martini ile geyik postu seccadesinden, yeşil namaz bezinden başka bir şey bulamazlar.
“O vakitten beri Yalnız Efeye rasgelen yok. Yazın yamaçlarında hayvanlarını süren Yörükler buraya her gece nur inerken gördüklerini yemin ederek anlatırlar.”

Akkovuk’a biraz erken yetişmek için davranmak icap ediyordu. Yağmur dinmişti. Kalktım, martinin kayışını omzuma geçirdim. İhtiyar, yemek torbasını, kebeyi sırtlıyordu. Yürüdüm. Yarın kenarına geldim. Aşağısı baş döndürecek kadar derin bir uçurumdu. Yeni geçmiş bir kâbus gecesinden kalma korkunç rüyaları andıran parça parça sisler, birbirine karışmış çamlarla kayaları örtüyordu. Yanıma yaklaşan kılavuza:

—Yalnız Efe askerin eline düşmemek için buradan kendisini aşağıya atmış olmalı... dedim.

— Haşa! Tövbe! O Allah’tan korkardı. Dini bütündü, diye reddetti.

— Ee, havaya uçmadı ya!

— Sır oldu!

Gülerek sordum:

— Ne biliyorsun?

İri ela gözlerini kırptı.Delillerinden emin olan sade insanlara ait saf bir inançla:

— Ne bilmeyeceğim, sır olmasa buraya her gece nur iner mi? dedi.$kitap$, 492);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 14, $kitap$Tos$kitap$, $kitap$İki saattir eski geyik postu seccadesinin üstünde "Salâtüselam" çeken Fatma Hanım, tüneğinden inecek bir anaç tavuk edasıyla ayağa kalkınca, birdenbire hiddetlendi. Pencereden gözü nasılsa bahçeye kaçmıştı.

— Lahavle velâ kuvvete illâ billâh... Dedi.

Başını salladı. "Estağfirullah, estağfirullah" diye geğirdi. İşte yine kocası onun kurbanlığıyla uğraşıyor, bu mübarek hayvanı kızdırıyor, zavallıya tos vurduruyordu.

Fatma Hanım'ın yedi ceddi de hacı-hocaydı. Sarıklılar içinde doğmuş, sarıklılar içinde büyümüştü. Çok sofuydu. Çok zengindi. Bir kassam kızı olan anasıyla bir şeyhülislam oğlu olan babasından kendisine, Erenköy ahalisinin "hesapsız..." dedikleri bir miras kalmıştı. On dönümlük koca bir bahçenin ortasında süslü beyaz bir türbeye benzeyen küçük köşkünde sessiz sedasız oturuyor, gece gündüz ibadet ediyor, paralarını tekkelere, dervişlere, fakirlere, mollalara, öksüzlere dağıtıyordu. Hiç dışarı çıkmıyor:

— Gâvurlukları görüp günaha girmekten korkarım, diyordu.

Onun nazarında yüzlerini açan, yeldirme giyen, sinemaya, çarşıya, tiyatroya giden her kadın gâvurdu.

Evine yalnız sofu ahbapları, ana dostu ihtiyar kadınlar gelirler; Ramazan, Kandil, Kadir geceleri ölülerinin canı için verdiği ziyafetlerde bulunurlar, meşhur güzel sesli Hafız Saime'ye tanesini beşer liraya okuttuğu mevlûtleri dinlerlerdi. Kırk yaşına yaklaştığı halde henüz Allah ona evlat ihsan etmemişti. Daima kocasını hatırlar:

— Elbet bunda bir hikmet var!

Der, asla meyus olmazdı. Dualarında hep hayırlı, dindar evlat isterdi. Fakat, fakat kocası... Ah bu, işte onun yegâne derdi idi. Aynı zamanda dayısının oğlu olan bu adam, çekilir şeylerden değildi. Ama "ehline itaat ibadetin en büyüğü" idi. Ne yapacaktı?.. Her münasebetsizliğine tahammül ediyordu. İşte ona varalı hemen hemen yirmi sene oluyordu, daha hiçbir işin ucunu tutmamıştı. Dur bugün, dur yarın... Hep hazırdan yiyor, içiyor, her gün Fatma Hanım'ın bin türlü bahanelerle parasını çekiyor, zavallının irat larında oturan kiracılarla uğraşarak kırmadığı koz, çevirmediği dolap kalmıyordu. Fatma Hanım onun yaptıklarının hep farkında idi.

Fakat renk vermiyor, sabrın, tahammülün de bir ibadet olduğunu bildiği için, büyük bir sevap işliyormuş gibi, sevine sevine susuyordu. Kalbi o kadar temiz, o kadar hayırsever, o kadar sofu idi ki, uzaktan yakından kendini tanıyanlar: "Bu insan değil, bir melâike!" derlerdi. Evinin içinde bile namaz bezini çıkarmaz, kocasını abdestsiz yatağa almaz, "besmele"siz bir şey yapmaz, "Yarabbi şükür!" süz hiçbir işi bitirmezdi. Hatta Erenköy'ün ihtiyar, eski kibar takımından kadınları Balkan bozgunluğunda ona müracaat etmişlerdi. Biliyorlardı ki, o ne isterse Allah hemen verir...

— Fatma Hanım, dua et de, bizim asker gâvuru bozsun! Dediler.

Lâkin o korktu. Allah'ın işine karışılır mıydı? Çünkü Allah ne yaparsa iyi yapardı. Artık kadınlar sokaklara açık saçık çıkıyorlardı. Camiler cemaatsizlikten çın çın ötüyordu. Küçük çocuklara şapka giydiriliyordu. Yarın ihtimal ki bu zavallı yavrucakları sünnet de ettirmeyeceklerdi. İşte bütün bu fenalıklara kızan Allah, gâvurlarıyla bizim terbiyemizi veriyordu. Zelzele, yangın, kıtlık, zulüm, muharebe, kolera, veba, Allah'ın en meşhur cezalarıydı.

Bize gönderdiği Dört Kitap'ta, kendine isyan eden, emirlerini dinlemeyen milletleri hep bu cezalarla tedip ettiğini söylemiyor muydu? Mütenekkiren -yani tebdil olarak- memleketlerinden geçen melâikelere karşı yaptıkları o rezilce tecavüz için "Lut" kavmini yerlere geçirmemiş miydi? Çok şükür artık melâikeler, evvel zamandaki gibi, yeryüzüne inmiyorlardı. Yoksa şimdi İstanbul'un yerinde yeller eser; öyle ufacık göller değil, nihayetsiz ummanlar dalgalanırdı.

Fatma Hanım kocasının bile "başına, kendisini imtihan için Allah tarafından gönderilmiş" hususi bir bela olduğuna inanırdı. Bu ilahî imtihanda tam numara almak hırsıyla onun her şeyine tahammül ediyordu. Amma iki hali vardı ki... bunları hatırlayınca göğsü daralır: "Estağfirullah, estağfirullah, estağfirullah!" diye tespihinin imamesini çenesine dayar, gözlerini kapar, ateşsiz bir cehennemin, tutuşturup da yakmayan azaplarını duyardı. Evinde anadan ve babadan kalma ihtiyar, emektar bir Arap aşçısından başka, on yedi yaşında, tombul, beyaz, oynak bir ahretliği vardı. Her gün beş vakitte abdest aldırıp dizinin dibinden ayırmadığı, durmadan namaz kıldırdığı, Kur'an okutturduğu bu kıza, kocası iyi bir gözle bakmıyordu. Bunu görüyor, bunu anlıyordu. Kız ne vakit onunla yalnız kalsa hemen alı al, moru mor kesilirdi. Bir gün de ihtiyar aşçısı Nuruşeb:

— Size bir şey söyleyeceğim hanımefendi. Bu sabah bahçenin nihayetindeki çam ağaçlarının altında efendinin Makbule'yi sıkıp sıkıp limona çevirdiğini görünce...

Diye bir hikâyeye başlarken:

— Sus, sus...

Diye haykırmıştı. Onun ömründe kulakları böyle fena bir şey işitmemişti. Aşçıyı susturdu. Fakat Makbule'yi de bir daha limon haline geçmemesi için gözünün önünden ayırmaz oldu. Geceleyin yatarken onu üzerinden kilitliyor, sabah namazına kalktığı vakit açıyor, her işi gözünün önünde gördürüyordu.

Kocası dışarıda ne halt ederse etsin, o kadar gücüne gitmeyecekti. Amma evin içinde bu ne korkunç bir rezaletti! Aklına geldikçe yüreği atmağa başlar; "Allah'ım, beni ne dehşetli imtihan ediyorsun!" diye dişlerini sıkar, dudaklarını büzer, yine göz yaşlarını akıtmazdı. Kocası, kızdan sonra kurbanlığa da musallat olmuştu. Buna da canı çok sıkılıyordu. Dört beş sene evvel bir camide vaaz dinlerken, kurban edilecek koyunun daha kuzu iken alınarak evde beslenmesinin sevaplarını duymuş, hemen en iyi cinsten bir kuzu aldırmıştı. Bunu üç sene, bahçede eliyle besledi. Fındık, üzüm, kestane yedirdi. Gün aşırı mis sabunlarıyla yıkadı. Boynuna aynalı tasmalar taktı. Âdeta kurbanlık koyun onun evladı yerine geçti. Büyüdü, semirdi, koca bir koç haline girdi.

Her kurban bayramında onu kesmeye kıyamıyor: "İnşallah gelecek seneye..." diye çarşıdan başka kurbanlar aldırıyordu. Fakat bir gün nasılsa kesecekti. Çünkü bu Allah'a hediye olacaktı. İbrahim aleyhisselam kendi gözbebeği evladını bile Allah'ından esirgememişti. Evvelden her sabah gider, kurbanlığı okşar, koklar, öper, onun yumuşak, kar gibi temiz ve beyaz sırtında Sırat köprüsünü nasıl rahat rahat geçeceğini tahayyül ederdi. Ama şimdi artık bu saadetten mahrumdu. Çünkü kurbanlığın yanına kimse yaklaşamıyordu. Huysuz, münasebetsiz kocası, bu melek gibi uslu hayvanın ahlakını bozmuş, tosa alıştırmıştı. Bahçeye birisi çıktı mı hemen kurbanlık üzerine atılıyor, karnına, kafasına, neresine rasgelirse gerilip gerilip tos vurmaya başlıyor, yere düşürünce bile hırsını alamıyor, düşenin köpek gibi eteklerini, saçlarını ısırıyordu. Artık onu gündüzleri zincirle bahçenin bir köşesine bağlıyorlar, yalnız geceleri el ayak çekildikten sonra bahçeye salıverebiliyorlardı.

İşte ikindi tespihinden sonra seccadesinden kalkan Fatma Hanım, pencereden kocasının yine kurbanlığa tos yaptırdığını görmüştü. Münasebetsiz adam, gecelik entarisinin eteklerini toplamış, koçun başına dokunarak geri geri sıçrıyordu:

— Tos, tos, haydi tos...

Diye hayvancığı delirtiyordu. Ne vakit kocasını böyle kurbanlıkla uğraşırken görse, aklına zehirli, pis cehennem meyveleri halinde sarı sarı, sıkılmış, mıncığı çıkarılmış birçok limon yığınları gelir, ne vakit sofrada, mutfakta, manavda, gezdiricide limon görse, yüreği çarpmaya başlar, kocasının arsız arsız, "tos, tos, haydi tos..." dediğini işitir gibi olurdu.

Onun Makbule'yle kurbanlığa karşı yaptığını hiçbir türlü hazmedemiyordu. İnkisar da bulunsa Allah'ın hemen kabul edeceğinden emindi. Amma kalbi o kadar iyiydi ki, kimseye kendinden bir fenalık geldiğini istemez:

— Estağfirullah; estağfirullah...

Diye mırıldanır dururdu. Amma işte bugün... Nasıl oldu bilinmez, birdenbire fena halde hiddetlendi. O kadar ki, söylenmedi bile. Kırk beş yaşında kelli felli bir efendiye şu mübarek hayvanı azdırmak yakışır mıydı? Sonra...

Yine hayaline küfe küfe sıkılmış, çürük limon kabukları döküldü: Ah evet, hele bu hiç dayanılacak bir şey değildi. Bu ne müşkül bir imtihandı? Fatma Hanım bir dakika evvel kalktığı geyik postu seccadesinin üstüne tekrar çöktü. Gözlerinden yaşlar akıyordu. Ellerini kaldırdı. Gözlerini yukarı dikti. Hiddet onu o kadar şaşırtmıştı ki, artık Allah'ın işine karışmış olacağını bile düşünmemişti.

— Büyük Allah'ım, şu adamı yaptığı şeylerden fena utandır. Başka bir şey dilemem! Dedi.

Kalkmadı, ta güneş batıncaya kadar, akşam namazı vakti gelinceye kadar "Salâtüselam"larına devam etti.

Aradan bir hafta geçmedi...

Yine bir Kandil gecesiydi. Fatma Hanım sofu ahbaplarına mevlit ziyafeti veriyordu. Yemekler yenmiş, kahveler içilmiş, akşam namazı kılınmıştı. Mor bir gündüz gibi parlak, mehtaplı bir yaz gecesiydi. Uzaklardan bülbül sesleri geliyordu. Köşkün alt kattaki geniş sofasına yumuşak şal örneği minderler serilmiş, bahçeye çıkan büyük camekânlı kapının ta karşısına Hafız Saime Molla'nın sedefli ceviz rahlesi kurulmuştu. Davetliler, hizmet eden başörtülü sofu komşu kızlarından maada yirmi yedi hanım idi. Hepsi hacı, hoca, ulema karılarıydı. Hepsinin yemenili başlarında yeşil başörtüleri vardı. Alafrangaya benzer hiçbir şey, hiçbir tuvalet göze çarpmıyordu. Camekânın önüne de beyaz keten örtülü büyücek bir masa konulmuştu. Bu masanın üstünde sürahi sürahi şerbetler, irili ufaklı bardaklar, tabak tabak şekerlemeler, şekerler duruyordu. Saime Molla rahlesine geçti. Kitabını açtı, gözünü ovuşturdu. Öksürdü. Bütün davetliler ruhanî bir fısıltı içinde toplandılar. Duvarlardaki yaldızlı büyük harflerle yazılmış "Garîk-i bahri isyanım/Dahîlek ya Resûlallah" "Tevekkeltü alâllah" ve ilâh... gibi levhalar alev alev yanan lambaların aydınlığıyla sanki daha ziyade büyüyor, daha ziyade parlıyor, bu sade sofaya muhteşem bir mabet şeklini veriyordu. Tam mevlit okunmaya başlanacaktı. Fatma Hanım, hemen bir göz gezdirdi. Makbule meydanda yoktu... Kapının yanında divan duran Nuruşeb'e doğru yürüdü, yavaşça:

— Kız nerede? Diye sordu.

— Dışarda.

— Niçin içeri girmiyor?

— Bilmem...

Fakat Fatma Hanım biliyordu. Burnuna keskin bir limon kokusu geldi. Hemen dışarı fırladı. Makbule'yi orada ayakta duruyor gördü:

— Kız niçin içeri girmiyorsun? Dedi. Makbule ezildi, büzüldü, boynunu büktü:

— Hiç...

— Haydi gir içeri diyorum.

— Giremem ki...

— Niçin?

— .....

— Söyle, niçin diyorum?

Kız daha ezildi, büzüldü boynunu büktü. Ağlar gibi ıslak bir sesle, kolu ile yüzünü kapayarak, utancından hanıma arkasına dönerek:

— Kirliyim! Dedi.

— Hay Allah müstahakkını versin!

Şimdi Fatma Hanım ne yapacaktı? Mevlit okunan yere bu pis kız sokulamazdı. Günahtı. Yukarıya gönderse efendi var... Sonra Nuruşeb'i de nöbetçi gibi kızın yanına bıraksa... Buna da emniyet edemiyordu. İhtiyar Arap hemen uyuyuverirdi

— Haydi buradan çabuk bahçeye çık. Sofanın camekân kapısına gel. Kapıyı aralık et. Başını sok. Mevlidi dinle. Vücudun dışarıda kalsın. Gözlerini bana dik. Hiç ayırma. Sakın savuşayım deme. Tövbe olsun seni çok fena ederim, dedi.

Tekrar sofaya girdi. Yavaş yavaş rahlenin yanındaki minderine gitti. "Estağfirullah, estağfirullah" diye diz çöktü. Bir dakika sonra karşıki camekândaki bahçe kapısı usulca açıldı. Aralığından Makbule'nin başı göründü.

Mevlit başladı:

Allah adın zikredelim evvela

Vacib oldur cümle işte her kula

Saime Molla'nın sesi o kadar yanık, o kadar müessirdi ki, herkes hüngür hüngür ağlıyordu. Fatma Hanım da hıçkırıyordu. Fakat gözünü kapının aralığında asılı bir maske gibi duran Makbule'nin suratından da ayırmıyordu.

Yukardaki, aşağıdaki odaların hepsini arayan efendi, Makbule'yi bulamayınca, bahçeye çıktı. Mevlit okunurken dışarda kalabilmek için bu "aybaşı" planını kendisi kurmuştu:

— Demek bizimki yutmadı... Dedi.

Canı sıkıldı. Ayın on dördü her tarafı beyaz, mor sislerle dolduruyordu. Durdu. Açık başını uzun uzadıya kaşıdı. Bol gecelik entarisinin içine pembe, görünmez bir el gibi ılık bir serinlik giriyor, her tarafını kaşıyor, kaşındırıyordu. Yürüdü. Önünde, gölgesi de siyah, yuvarlak bir halı gibi yürüyordu. Haberi olmadan, gölgesine basa basa, yine kurbanlık koçun yanına gitti. Can sıkıntısından patlayacak gibiydi. Bir haftadan beri hep bu mevlidi düşünmüş, hep bu fırsatı beklemişti. Nihaî bir hareketle koçun zincirini çözdü. Elini göstererek:

— Tos, tos, haydi tos...

Diye hayvancığı kızdırmaya başladı. Parlak ay, sıcak gece, koça da pek fena tesir etmişti. Gündüzdekinden ziyade hiddetleniyor, şaha kalkıyor, üç dört arşın geri giderek dehşetli toslar vuruyordu. Efendinin elleri acıdı: "Ulan, bu akşam sen de azmışsın galiba!" diye güç bela boynuzlarından yakaladı. Tekrar kazığına zincirledi. Geri döndü. Gerindi. Havaya baktı. Ay katılacak gibi gülüyor, arsız bir mahalle çocuğu yılışıklığıyla sanki ona: "Aldın mı gümüşü..." diyordu. Sıkıntıdan patlayacaktı. Bütün vücudunu bir ateş kapladı. Köşke doğru döndü. Camlı kapıda birisinin durduğunu gördü. "Bu acaba kim, bir misafir mi?" diye düşündü. Fakat misafirin dışarda ne işi olabilirdi? Yavaş yavaş yürüdü. Dalgınlıkla koçun zincirini kazığına iyice takamamıştı. Koç da arkasından gelmeye başladı. Bundan haberi yoktu. Kafasız bir vücut gördü.

— Tuhaf şey! Tuhaf şey! diyordu.

Daha yaklaştı. Makbule'nin tombul vücudunu, kısa etekli beyaz entarisinden tanıdı. İlerledi. Kalbi çarpıyor, camlı kapının aralığından ruhları ürpertecek derecede latif, mukaddes bir ahenk fışkırıyordu:

Geldi bir ak kuş kanadıyla...........

Elini uzattı. Bu "Kesikbaş" değil, başı kesik, canlı bir vücuttu. Dokundu. Makbule'nin birdenbire ödü kopacaktı. Bağırmak istedi. Fakat hanımın gözü ta gözünün içindeydi. Cesaret edemedi. Nefesi durdu. Titremeye başladı. Efendinin yavaşça:

— Sus, sus, haydi sus...

Dediğini duyunca bir anda korkusu geçti. Ferahladı.

Fakat efendinin arkasındaki azgın koç, iyi Türkçe bilmediğinden, Makbule'yi ferahlatan bu sözleri:

— Tos, tos, haydi tos...

Anlamıştı. Birdenbire fena halde gazaplandı. Geriledi, geriledi. Dört arşından şaha kalkarak, efendinin kaba etlerine öyle müthiş bir tos indirdi ki... şangur, şungur, kapının allı yeşilli bütün camları kırıldı. Paldır, küldür devrilen içerdeki şerbet, şeker masasının üstüne evvela ödü kopan zavallı Makbule, onun üstüne de ne olduğunu anlamayan, gözleri çerçevesinden fırlamış biçare efendi, cansız bir ceset gibi yığıldı. Mevlidin ruhanî tesiriyle ruhları gayri nasutî yüksekliklere uçmuş bulunan davetliler, bu nagehanî gürültüden, korkunç manzaradan birdenbire abdestleri bozulmuş, şaşkın, perişan, avazları çıktığı kadar haykırışmaya başlamışlardı. Duasının bu kadar dehşetle kabul olunduğunu gören Fatma Hanım, hemen şak diye bayılmıştı. Camekânın, camların kırılmasından, kadınların bağrışmalarından daha beter hiddetlenen kurbanlık koç ise hâlâ hızını alamıyor, yere serdiği efendiyle Makbule'nin üzerine çıkmış, birinin eteklerini bırakıp, ötekinin saçlarını yakalıyor, ikisini de didik didik ediyordu.$kitap$, 792);
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'tr', 15, $kitap$Pireler$kitap$, $kitap$Aşk filan değil... Hani şu "rastlantı" dediğimiz, tarihi yapan, mutlulukları yaratan, yuvaları kuran belirsiz el yok mu? İşte o, beni Rose Mayer'le birleştirmişti. Yirmi yaşında ya vardım, ya yoktum. Küçücük köpeğim Koton'la İzmir'in ikinci sınıf otellerinden birinde oturuyordum. Bir gün karşımdaki odaya, iri mavi gözlü, sarı saçlı bir Fransız kızı geldi. Kederli olduğu yüzünden belli idi. Otelciye kim olduğunu sordum.

— Paris'ten bir Ermeni doktorunun peşine takılmış, doktorun ailesi kabul etmemiş, kovmuşlar. Zavallı şimdi memleketine dönmek için vapur bekliyor, dedi.

İnsanın yirmi yaşındayken kalbi ne faaldir! Ben, bu basit serüveni hayalimde büyüttüm. Ağlamaktan kızarmış iri mavi gözlü kızcağızın acılarını, üzüntülerini yaşamaya başladım. Galiba vapurdan daha çok, para bekliyordu. Çünkü gizlice takip ettiğim için görüyordum ki, her gün Fransız postanesine gidiyor, mektup soruyor. Merdivenlerde, koridorlarda karşı karşıya geldikçe birbirimize dikkatli bakmaya... Sonra "bonjur, bonsuvar" demeye başladık. Nihayet bir hafta içinde dost olduk. Bana başına gelenleri ağlayarak anlattı. Teselli verdim. Hayatın felsefesini yaptım. Hiç de toy bir kız değildi. Her şeyi biliyordu. Realistti. Fakat namusuna pek büyük kıymet veriyor, sakin bir ev kadını olmasını her hayali mutluluğa tercih ediyordu. Güya ben de onun gibi sessizliği seviyordum. Bir ay geçmeden anlaştık. Paris'teki ailesinden para geldiği halde gitmedi. Benimle birleşti. İkinci Kordon'un arkasında küçük bir apartman kiraladık. Ah bu serbest evlilikler! O kadar mutlu olmuştum ki... İçimde kapalı kalmış çılgın bir sevinç kumrusunun dem çekerek çırpındığını duyuyordum. Rose, gerçekten hiç sokağı, gezmeyi sevmiyordu. Sabahtan akşama kadar evin işleriyle uğraşıyor, durmak, dinlenmek bilmez bir hırsla her tarafı, her şeyi yıkıyordu. Temizlik merakını adeta delilik derecesine getirmişti. O, ben, köpeğim, üçümüz de günde üç defa banyo ediyorduk. Geceleri Paris Kahvesi'ne veya sinemaya giderdik. Dönüşte, Rose, yorgun argın ayakkabılarımızın altını çamaşır sulu suyla siler, Koton'un ayaklarını yıkamakla kalmaz, bazı geceler zavallı hayvancağızı tepeden tırnağa kadar gıcır gıcır sabunlardı.

Fakat mutluluklar rüyadan başka bir şey midir? Bizim mutluluğumuz da çok sürmedi. Acı bir kederle uyandık. Koton fena halde hastalandı. Yemiyor, içmiyor, oynamıyor, daima yatıyor, zayıflıyor, eriyordu. Rose da benim kadar ümitsizdi.

— Zavallı verem oldu! diyordu.

Ne kadar veteriner varsa hepsine gösterdik. Kınakına verdiler. İçiremedik. Müshiller, şunlar bunlar hiçbir fayda vermedi. O vakitler Rahmi isminde bir arkadaşım vardı. Rose'u yalnız onunla tanıştırmıştım. Pazar günleri evimize gelirdi. Felaketimizi, Koton için ne kadar üzüldüğünü gördü.

— Hiç veterinere gösterdiniz mi? dedi.

— Gösterdik.

— Hangi veterinere?

İzmir'in bütün veterinerlerini saydım. Hele bir tanesinin iktidarını, ilmini de övmeye kalktım. Bu veteriner İslam olduğu halde santur mu, keman mı, mandolin mi ne idi, şimdi unuttuğumuz bir çalgı ismi taşıyordu. Rahmi:

— Azizim, köpeğini kaybetmek istemezsen, Avrupalı bir veteriner bul, göster, dedi.

— Veterinerin Avrupalısı ile Asyalısı arasında ne fark olur? dedim.

— Çok... diye güldü.

— Ne gibi?

— Köpeğini gösterince görürsün.

Bu öneriyi bir paradoks olarak düşündüm. Ama denize düşen köpüğe sarılır! Felaket zamanında, ümitsizlikte en boş, en çürük temeller üzerine ümit bina etmek ne hoş bir tesellidir. Rose da:

— Boykotaj yapmıyoruz ya... Bir Avrupalı veterinere gösterelim, belki Rahmi Bey'in hakkı var, demeye başladı.

Sordum, soruşturdum. Punto'da ihtiyar bir İtalyan veteriner varmış. Sığır vebası uzmanıymış. Halsizlikten gözlerini açamayan zavallı Koton'un cesedini kucağıma aldım. Evine gittim. Kapıyı kendisi açtı. Beyaz, çatal sakallı bir adamcağızdı. Galiba sokağa çıkıyordu. Şapkası başında, bastonu elindeydi.

— Ne istiyor? dedi.

— Köpek hasta, dedim.

Kalın bastonunu kapının kenarına dayadı. Titrek zayıf elleriyle Koton'u kucağımdan aldı. Gözlerine, ağzına baktı. Sonra tüyleri kokladı. Elleriyle bu beyaz tüyleri araladı. Dikkatli dikkatli baktı.

— Bunun üzerine bir avuç pire koy, iyi olacak! dedi.

— Ne demek?

— Pire oğlum, bir avuç pire!..

Koton'u uzattı. Aldım. Birdenbire fena halde canım sıkıldı. Terbiyesiz, bunak, işte benimle eğleniyordu.

— Bir ilaç vermeyecek misiniz? dedim.

İhtiyar gülerek yine münasebetsiz tavsiyesini tekrarladı:

— Bir avuç pire! Yıkamayacaksın. Üzerinde kalsın. Bu ilaçtır!

Hiddetlendim.

— Benimle eğleniyor musunuz?

— Ne eğlenmek? Doğru söylerim. Başka ilaç istemez bu...

— Bunak herif!

— Ben, ben bunak ha...

— Sen ya...

Canımın sıkıntısından az daha ihtiyarı dövecektim.

— Ben bunak ha?

— Hem bunak, hem terbiyesiz! Ben sana insan gibi hasta hayvanı getiriyorum, sen gevezelik ediyorsun.

Hani Avrupalıların dehşetli cehaletler karşısında acır gibi donuk bir gülüşleri vardır. İhtiyar İtalyan veteriner bu özel gülüşle beni baştan aşağı bir süzdü. Sonra:

— Haydi bre, kafasız adam, sen anlamaz bir şeyden. Git, benim dediğimi yap. İyi olursa viziteyi getireceksin. İyi olmazsa yine geleceksin. Benim yüzüme "tuh" yapacaksın.

— ...

Cevabı beklemedi, kapıyı hızla çekti, önümden uzaklaştı.

Acaba bu ilacı yapmalı mıydım? Bir taraftan ihtiyarın "Türk" diye bana önem vermeyip alay edişine kızıyor, bir taraftan hâlâ bu alayı sahi zanneder gibi oluşuma hiddetleniyordum. Eve geldim. Rose'a, ihtiyarın terbiyesizliğini söyledim.

— Belki sahidir, bir kere deneyelim, dedi.

— Budala mısın? diye güldüm.

— Ümit bu.

— Pekala.

Fakat pireyi nerede bulmalı? Her gün iki defa yıkanan evde pirenin kendi değil, ruhu bile yoktu. Ertesi gün yine Koton'un hareketsiz cesedini kucağıma aldım. İncir tüccarlarından bir arkadaşımın mağazasına gittim. Pireye ihtiyacım olduğunu anlattım.

— Bizim çuval deposunda bir avuç değil, ordularla bulunur,dedi.

Koton'u bir ekmekle bu depoya bıraktık! Üzerinden kapıyı kapadık. Bir gün sonra mağazaya Koton'u görmeye gittim. Deponun kapısını açtık. Koton canlanmış, ayağa kalkmıştı. Beni görünce eski, mesut zamanlarında olduğu gibi sıçramaya başladı. O kadar sevindim ki... Kucakladığım gibi doğru eve koştum. Rose, sevgili köpeğimizin tekrar hayata geldiğini görünce benden ziyade sevindi.

— Aman pireleri üzerinden uçmasın, dedim.

— Nasıl uçurmayalım?

— Yıkama.

— Yıkamam.

Rose bir hafta sabretti. Hakikaten yıkamadı. Koton o kadar canlandı, o kadar iştahı açıldı ki... Hacmine eşit yemekle artık doymuyordu. Doktorun, bu nasıl etki ettiğini hâlâ anlayamadığımız tavsiyesini alay zannettiğime pişman oluyordum. Zavallıya hakaret de etmiştim. Fakat itiraf edilen kusurlar hep affedilirler. Mutluluğumuzu tekrar bize veren bu ihtiyara hem af dilemek, hem bakma ücretini vermek ihtiyacı beni rahatsız etmeye başladı. Bir sabah kalktım, evine gittim. Bu sefer kapıyı genç bir hizmetçi kız açtı. Beni ihtiyarın tül perdeli küçük odasına soktu. Maroken bir koltuğa uzanmış, beyaz porselenden bir pipoyu içiyordu. Yerinden kalkmadı.

— Nasıl köpek, iyi oldu?

— Oldu, dedim.

— Gördün, nasıl sende kafa boş! Ben söyler, sen şaka sanır!

Yanındaki masanın üzerine bir lira bıraktım. Çıkarken kendimi tutamadım, döndüm.

— Fakat mösyö, dedim, bizim veterinerler o kadar ilaçlar verdiler, etki etmedi. Pireler nasıl etki etti de köpek canlandı?

— Buna senin aklın ermez.

— Niçin mösyö, ben insan değil miyim?

— İnsan ama, başka insan! Cahil adam!

— Fakat ben okudum.

— Sizin veterinerler kadar okudun? Verirler köpeğe içmek için ilaç! Sacristi!

Fransızca söylemeye başladım. Pirenin nasıl etki ettiğini anlamaya iyice kararlıydım. İhtiyar Avrupalı gülmeye başladı. Beni karşısına oturttu. Medli İtalyan Fransızcasıyla:

— Aç o boş kafanın kocaman kulaklarını! dedi.

Bu emir, beni öyle sarstı ki, adeta kulaklarımın uzayarak sallandıklarını hisseder gibi oldum. Sağ eliyle çatal sakalının birini bırakıp birini tutuyordu. Ders verir gibi söylenmeye başladı:

— Siz isterseniz muska... Siz istersiniz üfürük... Siz istersiniz ilaç! Halbuki hastalıkların evvela nedenlerini bulmak lazım. Bu neden bulununca şifa bulundu demektir. Senin köpek hasta. Niçin? Bunu sizin veterinerler düşündü mü? Hayır... Ama yalnız hasta! İlaç lazım... Hayır, nedeni bulmak lazım. Allah dünyada hiçbir hayvanı, hiçbir organı görevsiz yaratmadı. En fena hayvanların, en muzır mikropların bile görevleri vardır. Dört ayaklı hayvanlar çok tembeldirler. Allah bunların üzerine pireleri koydu. Niçin? Uyandıkları zaman rahatsız olup tekrar uyumamaları için... Bu pirelerin ısırmalarından kaşınarak hareket, yani jimnastik yapmak için... Siz ne yaptınız? Bu köpeği yıkadınız. Üzerine kolonya sürdünüz. Vücudunda hiç pire kalmadı. Rahat uyumaya başladı. Uyandı, tekrar uyudu. Uyandıktan sonra onu uyutturmayacak hayvanlar üzerinde yoktu. Uyuya uyuya iştahı kapandı. Midesi bozuldu. Yemedi, içmedi, hareket etmedi. Vücudu toksin doldu. Hastalandı. Bir ay daha üzerine pire koymayaydınız açlıktan, halsizlikten ölecekti!..

İhtiyar veteriner, pirelerin hayattaki bütün görevini sırasıyla anlattı. Sonra sineklere, farelere, vızvızlara, kedilere geçti. Küçük buzağıları koşturmak için tabiat, burunlarının dokunamayacağı bir yere, mesela kuyruklarının dibine birtakım yapışkan sokucu sinekler musallat ediyordu. Darwin'in gerçeklerini dinliyordum. Veteriner, sonra organların görevine geçti. Saçın, bıyığın, kirpiklerin, kaşların görevini söyledi. Sakalın ikinci derecede bir hazım aleti olduğunu anlatırken şaşaladım.

— Ah siz Türkler, vücut için, hayat için ne kadar lüzumlu olan organlarını keser, görevlerini bozarsınız! dedi.

— Ne gibi?

— Mesela koltuğunuzun altındaki kılları kesersiniz.

— Onların görevi ne?

— Burnunun içindeki, kulağın içindeki kıllar gibi onun da görevi var. Koltuğun altında adale yoktur. Yalnız ince bir deri. Halbuki ciğerlerin uçları burada. Soğuktan, sıcaktan ciğerleri korumak için tabiat, oraya doğal bir kürk koydu...

Yarım saat içinde bütün vücudumuzun kopardığımız doğal küreklerini, düşünmeden kestiğimiz diğer organlarımızın da hayret verici önemli görevlerini ayrıntısı ile öğrendim. Gerçekten hayatın pozitif esrarı bir Asyalının iman dolu olumsuz kafasına sığacak iş değildi. Rahmi'ye hak verdim! Rose, artık Koton'u yıkamaktan vazgeçti. Sevgili köpeğimizin pireleri az zamanda bütün apartmana yayıldı. O kadar ki... Bizi bile eskisi gibi öğleye kadar yatağımızda uyutmuyor, daha güneş doğmadan erkence kalkıp kahvaltımızı yemeye mecbur ediyordu.$kitap$, 567);
commit;
