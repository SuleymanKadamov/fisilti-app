-- Yeni: Nutuk (tamamı) + Bomba ve Diğer Hikâyeler'e 4 öykü. Hepsi kamu malı. Tekrar çalıştırılabilir.
-- Dosya 1/2 — dosyaları SIRAYLA çalıştır. Bu dosyada: nutuk
begin;
-- nutuk (77 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('nutuk', $kitap$Mustafa Kemal Atatürk$kitap$, array['tarih', 'klasik']::text[], '#5A1E1E', '#F6E8DC', null, $kitap${"tr": "Mustafa Kemal Atatürk'ün 1927'de altı gün boyunca okuduğu büyük söylev: 19 Mayıs 1919'da Samsun'a çıkışından Cumhuriyet'in kuruluşuna, Kurtuluş Savaşı'nın ve yeni devletin hikâyesi kendi ağzından. Gençliğe Hitabe ile biter. Özgün 1927 metni.", "en": "The great speech Mustafa Kemal Atatürk delivered over six days in 1927: from his landing at Samsun on 19 May 1919 to the founding of the Republic, the story of the War of Independence in his own words. Ends with his Address to the Youth. Original 1927 Turkish text.", "uz": "Mustafo Kamol Otaturkning 1927-yilda olti kun davomida o‘qigan buyuk nutqi: 1919-yil 19-mayda Samsunga chiqishidan Respublika tashkil topishigacha — Istiqlol urushi tarixi o‘z tilidan. «Yoshlarga murojaat» bilan tugaydi. Asl 1927-yil turkcha matni."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('nutuk', 'tr', $kitap$Nutuk$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'nutuk' and lang = 'tr' and idx >= 77;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 0, $kitap$I. Samsun'a çıktığım gün umumî vaziyet ve manzara$kitap$, $kitap$1335 senesi Mayıs’ının on dokuzuncu günü Samsun’a çıktım. Vaziyet ve manzara-i umumiye:

Osmanlı Devleti’nin dahil bulunduğu grup, Harb-i Umumî’de mağlûp olmuş, Osmanlı ordusu her tarafta zedelenmiş, şerâiti ağır bir mütarekenâme imzalanmış. Büyük harbin uzun seneleri zarfında millet yorgun ve fakir bir halde. Millet ve memleketi Harb-i Umumî’ye sevk edenler kendi hayatları endişesine düşerek memleketten firâr etmişler. Saltanat ve hilâfet mevkiini işgal eden Vahideddin, mütereddi, şahsını ve yalnız tahtını temîn edebileceğini tahayyül ettiği denî tedbirler araştırmakta. Damad Ferid Paşa’nın riyâsetindeki kabine âciz, haysiyetsiz, cebîn, yalnız pâdişâhın irâdesine tâbi ve onunla beraber şahıslarını vikaye edebilecek herhangi bir vaziyete razı.

Ordunun elinden esliha ve cephanesi alınmış ve alınmakta...

İtilâf Devletleri, mütareke ahkâmına riayete lüzum görmüyorlar. Birer vesile ile İtilâf donanmaları ve askerleri İstanbul’da. Adana vilâyeti, Fransızlar; Urfa, Maraş, Ayıntab, İngilizler tarafından işgal edilmiş. Antalya ve Konya’da, İtalyan kıtaat-ı askeriyesi, Merzifon ve Samsun’da İngiliz askerleri bulunuyor. Her tarafta ecnebi zâbit ve memurları ve hususî adamları faaliyette. Nihayet, mebde-i kelâm kabul ettiğimiz tarihten dört gün evvel, 15 Mayıs 335’te İtilâf Devletleri’nin muvâfakatiyle Yunan ordusu İzmir’e ihraç ediliyor.

Bundan başka, memleketin her tarafında, anâsır-ı Hıristiyaniye hafî, celî, hususî emel ve maksatlarının temîn-i istihsaline, devletin bir an evvel çökmesine sarf-ı mesâi ediyorlar.

Bi’l-âhire elde edilen mevsûk ma’lumât ve vesâik ile teeyyüd etti ki İstanbul Rum Patrikhanesi’nde teşekkül eden Mavri Mira Heyeti (Vesika: 1), vilâyetler dahilinde çeteler teşkil ve idâre etmek, mitingler ve propagandalar yaptırmakla meşgûl. Yunan Salib-i Ahmer’i, Resmî Muhâcirîn Komisyonu, Mavri Mira Heyeti’nin teshîl-i mesâisine hâdim. Mavri Mira Heyeti tarafından idâre olunan Rum mekteplerinin izci teşkilâtları, yirmi yaşını mütecâviz gençler de dahil olmak üzere her yerde ikmâl olunuyor.

Ermeni Patriği Zaven Efendi de Mavri Mira Heyeti’yle hem-fikir olarak çalışıyor. Ermeni hazırlığı da tamamen Rum hazırlığı gibi ilerliyor.

Trabzon, Samsun ve bütün Karadeniz sahillerinde teşekkül etmiş ve İstanbul’daki merkeze merbût Pontus Cemiyeti sühûletle ve muvaffakiyetle çalışıyor (Vesika: 2).

Mukabil halâs çareleri

Vaziyetin dehşet ve vahameti karşısında, her yerde, her mıntıkada birtakım zevât tarafından mukabil halâs çareleri düşünülmeye başlanmış idi. Bu düşünce ile alınan teşebbüsât, birtakım teşekküller doğurdu. Meselâ: Edirne ve havalisinde Trakya-Paşaeli unvanıyla bir cemiyet vardı. Şarkta, (Vesika: 3) Erzurum’da ve Elaziz’de (Vesika: 4) merkez-i umumisi İstanbul’da olmak üzere Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti teşkil edilmişti. Trabzon’da Muhafaza-i Hukuk namında bir cemiyet mevcut olduğu gibi Dersaadet’te de Trabzon ve Havalisi Adem-i Merkeziyet Cemiyeti vardı. Bu cemiyet merkezinin gönderdiği murahhaslarla, Of kazasıyla Lâzistan livası dahilinde şubeler açılmıştı (Vesika: 5, 6).

İzmir’in işgal olunacağına dair Mayıs’ın on üçünden beri fiilî emâreler gören İzmir’de bazı genç vatanperverler, ayın 14/15. gecesi, bu elîm vaziyet hakkında müdâvele-i efkâr eylemişler ve emr-i vâki hâline geldiğine şüphe kalmayan Yunan işgalinin ilhakla neticelenmesine mâni olmak esasında müttefik kalmışlar ve Redd-i İlhak prensibini ortaya atmışlardır. Aynı gecede bu maksadın teşmilini temîn için İzmir’de Yahudi Maşatlığı’na toplanabilen halk tarafından bir miting yapılmışsa da ertesi gün sabahleyin Yunan askerlerinin rıhtımda görülmesiyle bu teşebbüs ümit edilen derecede temîn-i maksat edememiştir.

Millî teşekküller, siyasi maksat ve hedefleri

Bu cemiyetlerin maksad-ı teşekkülleri ve hedef-i siyasileri hakkında muhtasaran ita-yı ma’lumât eylemek muvâfık olur mütâlaasındayım.

Trakya-Paşaeli Cemiyeti’nin rüesâsından bazılarıyla daha İstanbul’ da iken görüşmüş idim. Osmanlı Devleti’nin izmihl â lini çok kuvvetli bir ihtimal dahilinde görüyorlardı. Vatan-ı Osmanî’nin inkısâma uğrayacağı tehlikesi karşısında, Trakya’yı, mümkün olursa Garbî Trakya’yı da raptederek, bir kül olarak İslâm ve Türk camiası hâlinde kurtarmayı düşünüyorlardı. Fakat bu maksadın temîni için o zaman vârid-i hâtırları olan yegâne çare İngiltere’nin, bu mümkün olmazsa Fransa’nın muâvenetini temîn etmek idi. Bu maksatla bazı ecnebi ricâl ile temas ve mülâkatlar da aramışlardı. Hedeflerinin bir Trakya Cumhuriyeti teşkili olduğu anlaşılıyordu.

Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti’nin maksad-ı teşekkülü de (nizamnâmelerinin ikinci maddesi) şark vilâyetlerinde mütemekkin bi’l-cümle unsurların dinî ve siyasî haklarının serbestî-i inkişafını temîn edecek esbâb-ı meşrû’aya teşebbüs etmek, mezkûr vilâyetler ahâli-i İslâmiye’sinin tarihî ve millî haklarını, inde’l-hace, âlem-i medeniyet huzurunda müdafaa eylemek, şark vilâyetlerinde vâki olan mezâlim ve cinâyâtın esbâb ve avâmili ve fâil ve müsebbibleri hakkında bî-tarafâne tahkikat icrâsıyla mücrimlerin müsâraaten tecziyelerini talep etmek; anâsır beynindeki su-i tefehhümün izâlesi ile kemâ fi’s-sâbık revâbıt-ı hasenenin teyidine gayret etmek, hâl-i harbin vilâyât-ı şarkiyede tevlîd ettiği harabî ve sefalete hükümet nezdinde teşebbüsâtta bulunmak suretiyle mümkün mertebe çare-sâz olmaktan ibaret idi.

İstanbul’daki merkez-i idârelerinden verilmiş olan bu direktif dahilinde Erzurum şubesi, vilâyât-ı şarkiyede Türk’ün hukukunu muhafaza ile beraber tehcir esnasında yapılan su-i muâmelâtta milletin kat’iyen medhaldar bulunmadığını ve Ermeni emvâlinin Rus istilâsına kadar muhafaza edildiğini, buna mukabil Müslümanların pek gaddarâne harekâta ma’rûz kaldığını ve hatta hilâf-ı emir, tehcirden alıkonulan bazı Ermenilerin hâmilerine karşı revâ gördükleri muâmelâtı, müdellel vesâikle âlem-i medeniyete arz ve iblâğa ve vilâyât-ı şarkiyeye karşı dikilen enzâr-ı ihtirâsı hükümsüz bırakmak için çalışmağa karar veriyor (Erzurum şubesinin beyannâmesi).

Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti’nin ilk Erzurum şubesini teşkil eden zevât, vilâyât-ı şarkiyede yapılan propagandalar ve bunların hedefleri, Türklük-Kürtlük-Ermenilik mesâilini ilmî, fennî ve tarihî nokta-i nazarlardan tetkik ve tetebbu ettikten sonra, müstakbel mesâilerini şu üç noktada tespit ediyorlar (Erzurum şubesinin matbû raporu):

Kat’iyen muhâceret etmemek.

Derhal ilmî, iktisadî, dinî teşkilât yapmak.

Tecâvüze ma’rûz kalacak vilâyât-ı şarkiyenin herhangi bir bucağını müdafaada birleşmek.

Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti’nin İstanbul’daki merkez-i idâresinin medenî ve ilmî vesâitle temîn-i maksat edilebileceği hakkında fazla nîkbîn olduğu anlaşılıyor. Fi’l-hakika bu yolda sarf-ı mesâiden geri durmuyor. Vilâyât-ı şarkiyede Müslüman anâsırın hukukunu müdafaa için Le Pays namında Fransızca bir gazete neşrediyor. Hâdisât gazetesinin imtiyâzını deruhde ediyor. Bir taraftan da İstanbul’daki Düvel-i Mütelife mümessillerine ve İtilâf Devletleri başvekillerine muhtıra veriyor. Avrupa’ya bir heyet i’zâmına teşebbüs ediyor (Vesika: 7).

Bu izâhâttan sühûletle anlaşılacağını zannederim ki Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti’ni vücuda getiren mühim sebep ve endişe, vilâyât-ı şarkiyenin Ermenistan’a verilmesi ihtimali oluyor. Bu ihtimalin tahakkuku da şark vilâyetleri nüfusunda Ermenilerin hâiz-i ekseriyet gösterilmesine ve tarihî hukuk nokta-i nazarından, mukaddem telâkki ettirilmesine çalışanların ilmî ve tarihî vesâikle cihan efkâr-ı umumiyesini iğfale muvaffakiyetinde ve bir de Müslüman ahâlinin Ermenileri katliâm eder vahşiler olduğu iftirasının hakikat şeklinde kabulü hâlinde olabileceği faraziyesi hâkim oluyor. Binâenaleyh cemiyet, aynı esbâb ve vesâitle mücehhez olarak hukuk-ı milliye ve tarihiyeyi müdafaaya çalışıyor.

Karadeniz’e sahil olan mıntıkalarda da bir Rum Pontus hükümeti vücuda getirileceği korkusu vardı. İslâm ahâliyi, Rumların boyunduruğu altında bırakmayıp, hakk-ı beka ve mevcudiyetlerini muhafaza gayesiyle, Trabzon’da da bazı zevât ayrıca bir cemiyet teşkil eylemişlerdi.

Merkezi İstanbul’da olan Trabzon ve Havalisi Adem-i Merkeziyet Cemiyeti’nin maksat ve hedef-i siyasîsi, isminden müstebân olmaktadır. Her halde merkezden ayrılmak gayesini takip ediyor.

Memleket dahilinde ve İstanbul'da millî varlığa düşman teşekküller

Vücuda gelmeye başlayan bu teşekküllerden başka, memleket dahilinde daha birtakım teşebbüsler ve teşekküller de vukua gelmişti. Ez-cümle Diyarbekir (Vesika: 8, 9), Bitlis, Elaziz vilâyetlerinde, İstanbul’dan idâre olunan Kürt Teâli Cemiyeti vardı. Bu cemiyetin maksadı, ecnebi taht-ı himayesinde bir Kürt hükümeti vücuda getirmekti.

Konya ve havalisinde, İstanbul’dan idâre olunan, Teâli-i İslâm Cemiyeti teşkiline çalışılıyordu. Memleketin hemen her tarafında İtilâf ve Hürriyet, Sulh ve Selâmet Cemiyetleri de vardı.

İngiliz Muhipleri Cemiyeti

İstanbul’da, muhtelif maksatlarla hafî ve alenî olmak üzere de, birtakım fırka veya cemiyet unvanı altında teşekküller vardı.

İstanbul’da mühim addolunacak teşebbüslerden biri İngiliz Muhipleri Cemiyeti idi. Bu isimden, İngilizlere muhip olanların teşkil ettiği bir cemiyet anlaşılmasın! Bence, bu cemiyeti teşkil edenler, kendi şahıslarını ve menfaat-i şahsiyelerini sevenler ve şahıslarıyla menfaatlerinin masûniyeti çaresini Lloyd George hükümeti marifetiyle İngiliz himayesini temînde arayanlardır. Bu bedbahtların, İngiltere Devleti’nin kül hâlinde bir Osmanlı Devleti muhafaza ve himaye etmek emelinde olup olamayacağını, bir defa mülâhaza edip etmedikleri cây-i teemmüldür.

Bu cemiyete intisap edenlerin başında Osmanlı pâdişâhı ve hâlife-i rûy-i zemin unvanını taşıyan Vahideddin, Damat Ferit Paşa, Dahiliye Nezareti’ni işgal eden Ali Kemal, Âdil ve Mehmet Ali Beyler ve Sait Molla bulunuyordu. Cemiyette İngiliz milletine mensup bazı sergüzeşt-cûlar da vardı. Meselâ: Rahip Frew gibi. Ve muâmelât ve icrââttan anlaşıldığına göre, cemiyetin reisi Rahip Frew idi.

Bu cemiyetin iki cephe ve mahiyeti vardı. Biri alenî cephesi ve medenî teşebbüsâtla, İngiliz himayesini talep ve temîne ma’tûf mahiyeti idi. Diğeri hafî ciheti idi. Asıl faaliyet bu cihette idi. Memleket dahilinde teşkilât yaparak isyan ve ihtilâl çıkarmak, şuur-ı milliyi felce uğratmak, ecnebî müdahalesini teshîl etmek gibi hainâne teşebbüsât, cemiyetin bu hafî kolu tarafından idâre edilmekte idi. Sait Molla’nın cemiyetin alenî teşebbüsâtında olduğu gibi hafî cihetinde de ondan daha ziyade rolör olduğu görülecektir. Bu cemiyet hakkında söylediklerim, sırası geldikçe vereceğim izâhât ve icabında irâe edeceğim vesâikle daha vâzıh anlaşılacaktır.

Amerika mandası isteyenler

İstanbul’da bir kısım ricâl ve nisvân da halâs-ı hakikinin Amerika mandasını talep ve temînde olduğu kanaatinde bulunuyorlardı. Bu kanaatte bulunanlar fikirlerinde çok ısrar ettiler. İsabet-i mutlakanın nokta-i nazarlarının tervîcinde olduğunu isbâta çok çalıştılar. Bu hususta da sırası gelince bazı izâhât vereceğim.

Ordumuzun vaziyeti

Vaziyet-i umumiyeyi tespit için ordu cüz’-i tâmlarının nerelerde ve ne halde olduğunu tasrih etmek isterim. Anadolu’da, başlıca iki ordu müfettişliği tesis olunmuştu. Mütarekeye dahil olur olmaz, kıtaatın muharip efrâdı terhîs olunmuş, silâh ve cephanesi elinden alınmış, kıymet-i harbiyeden mahrum bir takım kadrolar hâline getirilmişti.

Merkezi, Konya’da bulunan İkinci Ordu Müfettişliği’ne mensup kıtaatın vaziyeti şöyle idi:

Bir fırkası (41. Fırka) Konya’da ve bir fırkası (23. Fırka) Afyonkarahisarı’nda bulunan 12. Kolordu, karargâhıyla Konya’da bulunuyordu. İzmir’de esir olan 17. Kolordu’nun, Denizli’de bulunan 57. fırkası da bu kolorduya ilhak edilmişti.

Bir fırkası (24. Fırka) Ankara’da ve bir fırkası (11. Fırka) Niğde’de bulunan 20. Kolordu, karargâhıyla Ankara’da.

İzmit’te bulunan 1. Fırka, İstanbul’daki 25. Kolordu’ya raptedilmişti. İstanbul’da da 10. Kafkas Fırkası vardı.

Balıkesir ve Bursa havalisinde bulunan, 61. ve 56. Fırkalar, karargâhı Bandırma’da bulunan İstanbul’a merbût 14. Kolordu’yu teşkil ediyorlardı. Bu kolordunun kumandanı Meclis’ in küşâdına kadar, merhum Yusuf İzzet Paşa idi.

3. Ordu Müfettişliği ki müfettişi ben idim, karargâhımla Samsun’a çıkmış bulunuyorum. Doğrudan doğruya taht-ı emrimde iki kolordu bulunacaktı. Biri, merkezi Sivas’ta bulunan 3. Kolordu (kumandanı beraberimde getirdiğim Miralay Refet Bey). Bu kolorduya mensup bir fırkanın (5. Kafkas Fırkası) merkezi Amasya’da, diğer fırkasının (15. Fırka) merkezi Samsun’da idi. Diğeri, merkezi Erzurum’da bulunan 15. Kolordu idi. Kumandanı Kâzım Karabekir Paşa idi. Fırkalarından birinin (9. Fırka) merkezi Erzurum’da, kumandanı Rüştü Bey. Diğerinin (3. Fırka) merkezi Trabzon’da idi. Kumandanı Kaymakam Halit Bey idi. Halit Bey İstanbul’a davet edilmiş olduğundan, kumandadan çekilerek Bayburt’ta ihtifâ etmiş, fırka vekâletle idâre olunuyor. Kolordunun diğer iki fırkasından 12. Fırka Hasankale şarkında hudutta, 11. Fırka Beyazıt’ta bulunuyordu.

Diyarbekir havalisinde bulunan, iki fırkalı, 13. Kolordu, müstakil idi, İstanbul’a tâbi bulunuyordu. Bir fırkası (2. Fırka) Siirt’te, diğer fırkası (5. Fırka) Mardin’de idi.

Müfettişlik vazifemin geniş selâhiyetleri

Benim, bu iki kolorduya doğrudan doğruya emir ve kumandam câri olduğundan fazla bir salâhiyetim vardı ki müfettişlik mıntıkasına mücâvir bulunan kıtaat-ı askeriyeye dahi tebligat yapabilecektim. Kezalik mıntıkamda bulunan ve mıntıkama mücâvir bulunan vilâyâta da tebligatta bulunabilecektim.

Bu salâhiyete göre Ankara’da bulunan 20. Kolordu ve bunun mensup olduğu müfettişlik ile ve Diyarbekir’deki kolordu ile ve hemen bütün Anadolu rüesâ-yı memûrîn-i mülkiyesiyle muhabere ve münasebette bulunabilecektim.

Bu vâsi salâhiyetin, beni İstanbul’dan nefy ü teb’îd maksadıyla Anadolu’ya gönderenler tarafından, bana nasıl tevdî edildiği mûcib-i istiğrâbınız olabilir! Derhal ifade etmeliyim ki bana bu salâhiyeti onlar bilerek ve anlayarak vermediler. Herçi-bâd-âbâd benim İstanbul’dan uzaklaşmamı arzu edenlerin icat ettikleri sebep “Samsun ve havalisindeki asayişsizliği mahallinde görüp tedbir almak için Samsun’a kadar gitmek” idi. Ben, bu vazifenin ifası, bir makam ve salâhiyet sahibi olmaya mütevakkıf olduğunu ileri sürdüm. Bunda hiçbir beis görmediler. O tarihte Erkân-ı Harbiye-i Umumiye’de bulunan ve benim maksadımı bir dereceye kadar istişmâm eden zevât ile görüştüm. Müfettişlik vazifesini buldular ve salâhiyete müteallik talimatı da ben kendim yazdırdım. Hatta Harbiye Nâzırı olan Şakir Paşa bu talimatı okuduktan sonra imzada tereddüt etmiş, anlaşılır anlaşılmaz bir tarzda, mührünü basmıştır.

Umumî manzarayı dar bir çerçeve içinde görüş

Bu izâhâttan sonra manzara-i umumiyeyi daha dar bir çerçeve dahiline alarak, serî ve sehîl bir surette hep beraber müşahede edelim:

Muhâsım devletler, Osmanlı devlet ve memleketine maddeten ve manen tecâvüz hâlinde, imhâ ve taksime karar vermişler. Pâdişâh ve hâlife olan zat, hayat ve rahatını kurtarabilecek çareden başka bir şey düşünmüyor. Hükümeti de aynı halde. Farkında olmadığı halde başsız kalmış olan millet, zulmet ve mübhemiyet içinde tecelliyâta muntazır. Felâketin dehşet ve sıkletini idrâke başlayanlar, bulundukları muhît ve hissedebildikleri tesirâta göre çare-i halâs telâkki eyledikleri tedbirlere mütevessil... Ordu, ismi var cismi yok bir halde. Kumandanlar ve zâbitler, Harb-i Umumî’nin bunca mihnet ve meşakkatleriyle yorgun, vatanın parçalanmakta olduğunu görmekle dil-hûn, gözleri önünde derinleşen karanlık felâket uçurumu kenarında dimâğları çare, çare-i halâs aramakla meşgûl...

Burada, pek mühim olan bir noktayı da kayıt ve izah etmeliyim. Millet ve ordu, pâdişâh ve hâlifenin hıyanetinden haberdâr olmadığı gibi, o makama ve o makamda bulunana karşı asırların kökleştirdiği dinî ve an’anevî rabıtalarla mu’tî ve sadık. Millet ve ordu çare-i halâs düşünürken bu mevrûs itiyâdın sevkiyle kendinden evvel makam-ı muallâ-yı hilâfet ve saltanatın halâs ve masûniyetini düşünüyor. Hâlife ve pâdişâhsız halâsın manasını anlamak istidâdında değil.. Bu akideye muhâlif rey ve ictihâd izhâr edeceklerin vay hâline! Derhal dinsiz, vatansız, hain, merdûd olur..

Diğer mühim bir noktayı da ifade etmek lâzımdır. Çare-i halâs ararken İngiltere, Fransa, İtalya gibi düvel-i muazzamayı gücendirmemek esas gibi telâkki olunmakta idi. Bu devletlerden yalnız biriyle dahi başa çıkılamayacağı vehmi hemen bütün dimâğlarda yer etmişti. Osmanlı Devleti’nin yanında, koskoca Almanya, Avusturya-Macaristan varken hepsini birden mağlûp eden, yerlere seren İtilâf kuvvetleri karşısında tekrar ânlarla husûmete müncer olabilecek vaziyetler almaktan daha büyük mantıksızlık ve akılsızlık olamazdı.

Bu zihniyette olan yalnız avam değildi. Bilhassa havâs denilen insanlar böyle düşünüyordu.

O halde çare-i halâs ararken iki şey mevzu-i bahis olmayacaktı. Bir defa İtilâf Devletleri’ne karşı vaz’-ı husûmet alınmayacaktı ve pâdişâh ve hâlifeye canla başla merbût ve sadık kalmak şart-ı esasî olacaktı.

Düşünülen kurtuluş çareleri

Şimdi, Efendiler, müsaade buyurursanız, size bir sual sorayım. Bu vaziyet ve şerâit karşısında halâs için nasıl bir karar vârid-i hâtır olabilirdi?
İzah ettiğim ma’lumât ve müşahedâta göre üç nev’î karar ortaya atılmıştı:

Birincisi, İngiltere himayesini talep etmek.

İkincisi, Amerika mandasını talep etmek.

Bu iki nev’î karar sahipleri, Osmanlı Devleti’nin bir kül hâlinde muhafazasını düşünenlerdir. Osmanlı memâlikinin muhtelif devletler beyninde taksiminden ise kül hâlinde bir devletin taht-ı himayesinde bulundurmayı tercih edenlerdir.

Üçüncü karar: Mahallî halâs çarelerine ma’tûftur. Meselâ bazı mıntıkalar, kendilerinin Osmanlı Devleti’nden fekkedileceği nazariyesine karşı ondan ayrılmamak tedbirlerine tevessül ediyor. Bazı mıntıkalar da Osmanlı Devleti’nin imhâ ve Osmanlı memleketlerinin taksim olunacağını emr-i vâki kabul ederek, kendi başlarını kurtarmağa çalışıyorlar.

Bu üç nev’î kararın esbâb-ı mûcibesi, vermiş olduğum izâhât meyânında mevcuttur.

Benim kararım

Efendiler, ben bu kararların hiçbirinde isabet görmedim. Çünkü bu kararların istinâd ettiği bütün deliller ve mantıklar çürüktü, esassız idi. Hakikat-i halde, içinde bulunduğumuz tarihte Osmanlı Devleti’nin temelleri çökmüş, ömrü tamam olmuştu. Osmanlı memleketleri tamamen parçalanmıştı. Ortada bir avuç Türk’ün barındığı bir ata yurdu kalmıştı. Son mesele, bunun da taksimini temînle uğraşılmaktan ibaretti. Osmanlı Devleti, onun istiklâli, pâdişâh, hâlife, hükümet, bunlar hepsi medlûlü kalmamış bir takım bî-mana elfâzdan ibaretti.

Nenin ve kimin masûniyeti için kimden ve ne muâvenet talep olunmak isteniyordu?

O halde ciddî ve hakikî karar ne olabilirdi?

Efendiler, bu vaziyet karşısında bir tek karar vardı. O da hâkimiyet-i milliyeye müstenid, bilâkayd ü şart müstakil yeni bir Türk Devleti tesis etmek!
İşte, daha, İstanbul’dan çıkmadan evvel düşündüğümüz ve Samsun’da Anadolu topraklarına ayak basar basmaz tatbikatına başladığımız karar, bu karar olmuştur.

Ya istiklâl ya ölüm

Bu kararın istinâd ettiği en kuvvetli muhakeme ve mantık şu idi:

Esas, Türk milletinin haysiyetli ve şerefli bir millet olarak yaşamasıdır. Bu esas ancak istiklâl-i tâmma malikiyetle temîn olunabilir. Ne kadar zengin ve müreffeh olursa olsun istiklâlden mahrum bir millet, beşeriyet-i mütemeddine muvacehesinde uşak olmak mevkiinden yüksek bir muameleye kesb-i liyakat edemez.

Ecnebi bir devletin himaye ve sahâbetini kabul etmek insanlık evsâfından mahrumiyeti, acz ü meskeneti itiraftan başka bir şey değildir. Fi’l-hakika bu derekeye düşmemiş olanların isteyerek başlarına bir ecnebi efendi getirmelerine asla ihtimal verilemez.

Halbuki Türk’ün haysiyet ve izzet-i nefis ve kabiliyeti çok yüksek ve büyüktür. Böyle bir millet esir yaşamaktansa mahvolsun evlâdır!

Binâenaleyh, ya istiklâl ya ölüm!

İşte halâs-ı hakikî isteyenlerin parolası bu olacaktı.

Bir an için bu kararın tatbikatında adem-i muvaffakiyete dûçâr olunacağını farz edelim! Ne olacaktı? Esaret!

Peki efendim. Diğer kararlara mutavaat hâlinde netice bunun aynı değil miydi?

Şu fark ile ki istiklâli için ölümü göze alan millet, insanlık haysiyet ve şerefinin icabı olan bütün fedakârlığı yapmakla müteselli olur ve bi’t-tabi esaret zincirini kendi eliyle boynuna geçiren miskin, haysiyetsiz bir millete nazaran yâr u ağyâr nazarındaki mevkii farklı olur.

Sonra Osmanlı hanedan ve saltanatının idâmesine çalışmak, elbette Türk milletine karşı en büyük fenalığı işlemekti. Çünkü millet her türlü fedakârlığı sarf ederek istiklâlini temîn etse de, saltanat devam ettiği takdirde, bu istiklâle müemmen nazarıyla bakılamazdı. Artık vatanla, milletle hiçbir alâka-i vicdaniye ve fikriyesi kalmamış bir sürü mecânînin, devlet ve millet istiklâl ve haysiyetinin muhafızı mevkiinde bulundurulması nasıl tecvîz olunabilirdi?

Hilâfet vaziyetine gelince, ilim ve fennin nurlara müstağrak kıldığı hakikî medeniyet âleminde gülünç telâkki edilmekten başka bir mevzuu kalmış mıydı?

Görülüyor ki verdiğimiz kararın tatbikatını temîn için henüz milletin ünsiyet etmediği meselelere temas etmek lâzım geliyordu. Umûmca mevzu-i bahis olmasında azîm mahzurlar tasavvur olunan hususların mevzu-i bahis olmasında zaruret-i mutlaka bulunuyordu.

Osmanlı hükümetine, Osmanlı pâdişâhına ve Müslimîn’in hâlifesine isyan etmek ve bütün milleti ve orduyu isyan ettirmek lâzım geliyordu.

Tatbikatı safhalara ayırmak ve kademe kademe yürüyerek hedefe varmak

Türk ata yurduna ve Türk’ün istiklâline tecâvüz edenler kimler olursa olsun, onlara bütün milletçe müsellahan mukabele ve onlarla mücadele eylemek icap ediyordu. Bu mühim kararın bütün icâbat ve zarûriyâtını ilk gününde izhâr ve ifade etmek, elbette musîb olamazdı. Tatbikatı birtakım safhalara ayırmak ve vakayi ve hâdisâttan istifade ederek milletin hissiyât ve efkârını ihzâr eylemek ve kademe kademe yürüyerek hedefe vâsıl olmaya çalışmak lâzım geliyordu. Nitekim öyle olmuştur. Ancak dokuz senelik ef’âl ve icrââtımız bir silsile-i mantıkıye ile mütâlaa olunursa, ilk günden bugüne kadar takip ettiğimiz istikamet-i umumiyenin ilk kararın çizdiği hattan ve teveccüh eylediği hedeften asla inhirâf eylememiş olduğu kendiliğinden tebârüz eder.

Burada, zihinlerde mevcut olması ihtimali bulunan bazı tereddüt düğümlerinin çözülmesini teshîl için bir hakikati beraber müşahede etmeliyiz. Tezâhür eden millî mücadele, haricî istilâya karşı vatanın halâsını yegâne hedef addettiği halde, bu millî mücadelenin muvaffakiyete iktirân ettikçe safha safha bugünkü devre kadar irâde-i milliye idâresinin bütün esâsât ve eşkâlini tahakkuk ettirmesi tabii ve gayr-i kabil-i ictinâb bir seyr-i tarihî idi. Bu mukadder seyr-i tarihiyi an’anevî itiyâdâtıyla derhal ihtisâs eden hanedan-ı hükümdarî ilk andan itibaren millî mücadelenin hasm-ı bî-âmânı oldu. Bu mukadder seyr-i tarihîyi ilk anda ben de müşahede ve ihtisâs ettim. Fakat nihayete kadar şâmil olan bu ihtisâsâtımızı ilk anda kâmilen izhâr ve ifade etmedik. Müstakbel ihtimâlât üzerine fazla beyânât, giriştiğimiz hakikî ve maddî mücadeleye, hayâlât mahiyetini verebilirdi. Haricî tehlikenin yakın tesirâtı karşısında müteessir olanlar arasında, an‘anelerine ve fikrî kabiliyetlerine ve ruhî hâletlerine mugayir olan muhtemel tahavvülâttan ürkeceklerin ilk anda mukavemetlerini tahrik edebilirdi. Muvaffakiyet için amelî ve emin yol, her safhayı vakti geldikçe tatbik etmekti. Milletin inkişaf ve itilâsı için selâmet yolu bu idi. Ben de böyle hareket ettim. Ancak bu amelî ve emin muvaffakiyet yolu, yakın refîk-i mesâim olarak tanınmış zevâttan bazılarıyla aramızda, zaman zaman ictihâdta, muâmelâtta, icrââtta esaslı ve tâlî birtakım ihtilâflar, iğbirârlar ve hatta iftirâkların da sebebi ve izahı olmuştur. Millî mücadeleye beraber başlayan yolculardan bazıları, millî hayatın bugünkü cumhuriyete ve cumhuriyet kanunlarına kadar gelen tekâmülâtında, kendi fikriyât ve ruhiyâtının ihatası hudûdu bittikçe, bana mukavemet ve muhalefete geçmişlerdir. Bu noktaları, tenevvür etmeniz için, efkâr-ı umumiyenin tenevvürüne medâr olmak için, sırası geldikçe, birer birer işaret etmeye çalışacağım.

Millî sır

Bu son sözlerimi hulâsa etmek lâzım gelirse, diyebilirim ki ben milletin vicdanında ve istikbâlinde ihtisâs ettiğim büyük tekâmül istidadını, bir millî sır gibi vicdanımda taşıyarak, peyderpey, bütün heyet-i ictimâiyemize tatbik ettirmek mecburiyetinde idim.$kitap$, 2108) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 1, $kitap$Ordu ile temas$kitap$, $kitap$Şimdi, Efendiler, ilk iş olmak üzere bütün ordu ile temasa gelmek lâzımdı.

Erzurum’da On Beşinci Kolordu Kumandanı’na 21 Mayıs 335’te yazdığım bir şifrede “ahvâl-i umumiyemizin almakta olduğu şekl-i vahîmden pek müteessir ve müteellim olduğumu; millet ve memlekete medyûn olduğumuz en son vazife-i vicdaniyeyi yakından, müşterek mesâi ile, en iyi ifa etmek mümkün olacağı kanaatiyle bu son memuriyeti kabul ettiğimi; bir an evvel Erzurum’a gitmek arzusunda bulunduğumu ve fakat Samsun ve havalisinin vaziyeti, asayişsizlik yüzünden fena bir akıbete dûçâr olmak mahiyetinde bulunduğundan buralarda birkaç gün kalmak zarureti olduğunu bildirdikten sonra, beni şimdiden tenvîre medâr olacak hususât varsa iş’ârını” ricâ ettim (Vesika: 10).

Fi’l-hakika Samsun ve havalisinde Rum çetelerinin İslâm ahâliye tecâvüzü ve zaten vasıtasız bırakılmış olan hükümet-i mahalliyenin ecnebi müdâhalâtı yüzünden hiçbir tedbir alamaması, vaziyeti müşkil kılmıştı.

Tanıdığımız ve kendisinden büyük enerji ümit ettiğimiz bir zatın Samsun’a mutasarrıf tayinini temîn için teşebbüs almakla beraber, Üçüncü Kolordu Kumandanı’nı muvakkaten Canik mutasarrıfı tayin ettim. Mümkün olan tedâbîr-i mahalliye alınmaya ve bilhassa ahâlinin vaziyet-i hakikiye hakkında tenvîrine ve orada bulunan ecnebi müfreze ve zâbitlerinden ictinâb ve ihtiraza mahal olmadığını izaha ehemmiyet verildi ve hemen o havalide millî teşkilâta tevessül olundu.

23 Mayıs 335’te Ankara’da bulunan Yirminci Kolordu Kumandanı’na, “Samsun’a geldiğimi ve kendisiyle daha sıkı temasta bulunmak istediğimi ve İzmir havalisine dair daha kolaylıkla alabileceği ma’lumâttan haberdâr olmak istediğimi bildirdim.”

Bu kolordunun vaziyeti ile daha İstanbul’da iken alâkadar olmuştum. Cenuptan Ankara havalisine şimendiferle nakli mevzu-i bahis idi. Bu nakliyata mümânaat edilmekte olduğunu anlamış olduğumdan İstanbul’dan hareketim günlerinde Erkân-ı Harbiye-i Umumiye Reisi olan Cevat Paşa’dan, kolordunun şimendiferle nakli teehhür ederse karadan yürüyerek Ankara’ya sevkini ricâ etmiştim. Bundan dolayı bahsettiğim şifre telgrafnâmemde “Yirminci Kolordu aksâmının kâmilen Ankara’ya gelmeğe muvaffak olup olmayacağını sordum. Canik livası hakkında ma’lumât verdikten sonra bir iki güne kadar Samsun’dan karargâhımla, bir müddet için Havza’ya gideceğimi ve her halde Samsun’dan hareketimden evvel beni tenvîr edecek ma’lumâta intizâr eylediğimi yazdım.”

Yirminci Kolordu Kumandanı’ndan, üç gün sonra 26 Mayıs 35’te aldığım cevapta “İzmir’den muntazam ma’lumât alamadıklarını, Manisa’nın da işgal edildiğini telgraf memurlarının haber verdiğini, kolordunun Ereğli’de bulunan aksâmının kâmilen şimendiferle nakline muvaffak olamadıklarından karadan yürüyüşe başladıklarını, fakat mesafenin uzaklığı sebebiyle Ankara’ya ne vakit muvâsalat edeceğinin ma’lûm bulunmadığını bildiriyordu.”

Kolordu kumandanı aynı telgrafnâmesinde “Afyonkarahisar ı’nda bulunan 23. Fırka’nın mevcudunun pek az olduğundan ve orada ellerine geçen efrâdı bu fırkaya göndermekte olduklarından bahsettikten sonra, Kastamonu ve Kayseri havalisinde bazı muhill-i asayiş vakayi hakkında haberler gelmeğe başladığını zikrediyor ve peyderpey ma’lumât vereceğini yazıyordu” (Vesika: 11).

27 Mayıs 1335 tarihinde Havza’dan, Yirminci Kolordu Kumandanı’ndan ve aynı zamanda bu kolordunun mensup olduğu Konya’daki Ordu Müfettişliği’nden “Afyonkarahisarı’ndaki fırkanın takviyesi için hangi menâbiden istifade edilmekte olduğunu ve tezyîd-i kuvvetine imkân-ı maddî bulunup bulunamayacağını ve bugünkü ahvâl ve vaziyetimize nazaran, bu fırkaya nasıl bir vazifenin tevcîhi düşünüldüğünü sordum” (Vesika: 12, 13).

Kolordu kumandanı 28 Mayıs 335’te sorduğum hususâta dair ma’lumât veriyor ve Yirmiüçüncü Fırka “düşmanın bir işgali vaziyeti karşısında mevkiini terk etmeyecek ve dûçâr-ı tecâvüz olursa, ahâli-i mahalliyeden alacakları takviye ile mevkiini müdafaa edecektir” diyordu (Vesika: 14).

Ordu müfettişi de 30 Mayıs 335’te verdiği cevapta “Yirmiüçüncü Fırka’nın Karahisar’daki asayişi muhafaza ile beraber her türlü işgal hadisesine her türlü vesâitle mukavemet edecektir” diyordu. Bu vesâitin hazırlanmakta olduğunu ve Konya’da orduya zahîr olabilecek bir kuvvet ihzârına çalışıldığını, ancak bir isim ve unvana mâlik olmadığını bildiriyordu.

Ben, müfettişliğe yazdığım telgrafta, Konya’da bir vatan ordusu teşkil edilmekte olduğuna dair bazı havadisler şâyidir, bunun mahiyet ve teşkilâtı nedir, demiştim. Böyle bir sual tevcîhinden maksadım biraz da medâr-ı teşvik ve tenbîh olmak idi. Müfettişliğin son ma’lumâtı bunun üzerinedir (Vesika: 15).

Kolordu kumandanı bu istîzâhıma “Konya’da vatan ordusunun teşkilinden haberdâr değilim” demişti.

Yirminci Kolordu ve Konya’daki Ordu Müfettişliği ile temasım neticesinde edindiğim ma’lumâttan teyakkuz ve intıbâhı mûcib noktaları 1 Haziran 335’te Erzurum’da On Beşinci Kolordu ve Samsun’da Üçüncü Kolordu ve Diyarbekir’da On Üçüncü Kolordu kumandanlarına bildirdim (Vesika: 16).

Trakya’da bulunan kuvvet ve kumanda vaziyetini bilmiyordum. O mıntıka ile de irtibat tesisi lâzım idi. Bu maksatla, İstanbul’da, Erkân-ı Harbiye-i Umumiye Reisi Cevat Paşa’dan 16 Haziran 35’te zâtî şifre ile –Cevat Paşa ile müfârekatim günü mahrem ve şahsî bir şifre kararlaştırmış idik– Edirne’de kolordu kumandanının kim olduğunu ve Cafer Tayyar Bey’in nerede bulunduğunu sordum (Vesika: 17). Cevat Paşa 17 Haziran’da cevap verdi. “Cafer Tayyar Bey’in Birinci Kolordu Kumandanı olarak Edirne’de bulunduğunu” öğrendim (Vesika: 18).

Amasya’dan 18 Haziran 335 tarihinde, Edirne’de, Birinci Kolordu Kumandanı Cafer Tayyar Bey’e şifre ile verdiğim direktifte esaslı olarak şu hususâtı kaydettim. “İstiklâl-i millimizi boğan ve inkısâm-ı vatan tehlikelerini ihzâr eden Düvel-i İtilâfiyenin icrââtı ve hükümet-i merkeziyenin esir ve âciz vaziyeti malûmunuzdur.”

“Milletin mukadderâtını bu mahiyette bir hükümete teslim etmek, inkıraza münkad olmaktır.”

“Trakya ve Anadolu teşkilât-ı milliyesini tevhîd ve seda-yı milliyi gür sesle cihana duyuracak emin bir mahal olan Sivas’ta müşterek ve kuvvetli bir heyet teşkili mukarrerdir.”

“Trakya-Paşaeli Cemiyeti, hâiz-i salâhiyet olmamak üzere İstanbul’da bir heyet bulundurabilir.”

“Ben İstanbul’da iken Trakya Cemiyeti azasından bazılarıyla teati-i efkâr etmiş idim. Şimdi zamanı geldi. İcap edenlerle mahremâne görüşerek derhal teşkilât yapınız ve benim yanıma da murahhas olarak kıymettar bir iki zat gönderiniz. Onlar gelinceye kadar Edirne vilâyetinin hukukunun müdafii olmak üzere beni tevkîl ettiklerine dair imzaları tahtında bir vesikayı imzanızla şifreli telgrafla bildiriniz.”

“Gaye-i istiklâlin istihsaline kadar, tamamıyla milletle birlikte, fedakârâne çalışacağıma mukaddesâtım namına yemin ettim. Artık benim için Anadolu’dan hiçbir yere gitmemek kat’îdir.”

Trakya kuvve-i maneviyesini takviye maksadıyla bu talimata şu ma’lumâtı da derc ettim: Anadolu ahâlisi baştan aşağı yekvücûd bir hale getirildi. Kararlar, bilâ-istisna tekmil kumanda heyetleri ve arkadaşlarımızla müşterek ittihâz ediliyor. Vali ve mutasarrıfların hemen kâffesi bizimle beraberdir. Anadolu’daki teşkilât-ı milliye kaza ve nahiyelere kadar tevessü etti. İngiliz himayesi altında bir müstakil Kürdistan teşkili hakkındaki propaganda ve tarafdârânı bertaraf edildi, Kürtler Türklerle birleşti (Vesika: 19).

Yunan ordusunun Manisa ve Aydın civarını işgali

Bu tarihe kadar, Yunan ordusunun Manisa ve Aydın civarlarını da işgal eylediğinden haberdâr oldum. Fakat İzmir’de ve Aydın’da bulunduklarını bildiğim kuvvetlerin ne halde olduklarına dair hiçbir taraftan henüz sarîh bir ma’lumâta dest-res olamıyordum. Doğrudan doğruya bu kuvvetler kumandanlarına da bazı emirler yazmıştım. Nihayet 29 Haziran’da, Fırka 56 Kumandanı Bekir Sami Bey’in iki gün evvelki tarihli bir şifre telgrafını aldım.

56. Fırka’ya İzmir’de Hürrem Bey namında bir zat kumanda ediyormuş. Bu zat ve İzmir’deki iki alayın bakıyetü’s-süyûfu zâbitleriyle beraber hemen kâffesi esir olmuş. Yunanlılar bunları gemilerle Mudanya’ya nakletmişler. Bekir Sami Bey bu bakiyetü’s-süyûfun kumandasını deruhde etmek üzere gönderilmiş.

Bekir Sami Bey 27 Haziran 335 tarihli telgrafnâmesinde, 22 Haziran 335 tarihli iki emrimi ancak 27 Haziran’da Bursa’ya muvâsalâtında alabildiğini söylüyor ve verdiği ma’lumât ve izâhâtta “Makasid-i milliyeyi hayyiz-i fiile îsâl edecek vesâit-i kâfiye bulamadığımdan, fırkamı tanzim ve tensîke muvaffak olursam daha iyi hidemâtın icrasını kabil gördüğümden 21 Haziran sabahı Kula’dan Bursa istikametinde harekete mecbur oldum. Mamafih birçok mevânie rağmen hareket-i milliyenin memleketin istihlâsı için elzem olduğu fikrini her tarafa yaymaya muvaffak oldum.” diyor, kanaat ve icrââtına kavî imanı olduğunu bildiriyor ve bu hususta hemen teşebbüsâta başladığını, Çine’de bulunan 57. Fırka’ya da emir vermekliğimi ve kendisine de emir vermekte devam etmemi istiyordu (Vesika: 20).$kitap$, 769) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 2, $kitap$II. Millî teşkilât vücuda getirilmesi ve milletin ikazı$kitap$, $kitap$Bir hafta kadar Samsun’da ve 25 Mayıs’tan 12 Haziran’a kadar Havza’da kaldıktan sonra Amasya’ya gittim. Bu müddet zarfında bütün memlekette millî teşkilât vücuda getirilmesi lüzumunu ta’mîmen bi’l-cümle kumandanlara ve rüesâ-yı memûrîn-i mülkiyeye tebliğ ettim.

Şâyân-ı dikkattir ki İzmir’in ve bunu takiben Manisa’nın ve Aydın’ın işgali ve icrâ olunan tecâvüz ve mezâlim hakkında henüz millet tenevvür etmemiş ve mevcudiyet-i milliyeye vurulan bu fecî darbeye karşı alenen bir gûne teessür ve şikâyet izhâr olunmamıştı. Milletin bu haksız darbe karşısında sâkit ve hareketsiz kalması, elbette milletin lehinde tefsir olunamazdı. Onun için milleti ikaz edip harekete getirmek lâzımdı. Bu maksatla 28 Mayıs 335 tarihinde valilere ve müstakil mutasarrıflıklara, Erzurum’da On Beşinci Kolordu, Ankara’da Yirminci Kolordu ve Diyarbekir’de On Üçüncü Kolordu Kumandanlıklarına, Konya’da Ordu Müfettişliği’ne ta’mîmen şu yolda tebligatta bulundum:

İzmir’in ve maalesef bunu takip eden Manisa ve Aydın’ın işgali, müstakbel tehlikeyi daha alenî ihsâs etmiştir. Tamamiyet-i mülkiyemizin muhafazası için, tezâhürât-ı milliyenin daha canlı olarak izhâr ve idâmesi lâzımdır. Hayat ve istiklâl-i milliyi rahnedâr eden işgal ve ilhak gibi hadiseler, bütün milleti dil-hûn etmektedir. Teessürât zapt olunamıyor. Kabil-i hazm ü tahammül olamayan bu ahvâlin derhal izâlesini, bütün medenî milletlerle büyük devletlerin adl ü tesirinden sabırsızlıkla intizâr zemininde önümüzdeki hafta zarfında ve muhtelif vilâyâta göre Pazartesi başlayıp Çarşamba günü mürâcaatın arkası alınmak üzere büyük ve heyecanlı mitingler akdiyle tezâhürât-ı milliyede bulunulması ve bunun tekmil mülhakata da teşmîli ve bütün düvel-i muazzama mümessilleriyle Bâbıâli’ye müessir telgraflar verilmesi ve ecnebî olan yerlerde ecnebilere de tesir yapılmakla beraber tezâhürât-ı milliyede âdâb ve sükûnetin fevkalâde mahfûziyeti ve Hıristiyan halka karşı bir taarruz ve nümâyiş ve husûmet gibi etvâr alınmaması elzemdir. Zât-ı âlilerinin bu fikirler etrafında hassas ve müessir bulunmaları cihetiyle işin hüsn-i idâresinden ve muvaffakiyetten âcizlerinde itminân-ı tâm mevcuttur. Neticesinin inbâ buyurulmasını ricâ eylerim.

Mitingler, millî tezahürler

Verdiğim bu talimat üzerine her yerde mitingler yapılmağa başlandı.

Yalnız mahdûd yerlerde, bazı tevehhümât tesiriyle tereddüt edildiği anlaşılmıştır. Meselâ: On Beşinci Kolordu Kumandanı’nın, Trabzon hakkında gönderdiği 9 Haziran 335 tarihli şifreden (Vesika: 21): “Miting esnasında Rumların münâsebetsizliğine ma’rûz kalınması ve hiç yoktan bir hadise çıkması düşüncesine binâen mitinge karar verilmiş iken mevki-i fiile konulmadığı ... miting heyetinin ictimâında Strati, Polidi’nin de hazır bulunduğu” anlaşılıyordu.

Trabzon, Karadeniz sahilinde mühim bir merkez olduğundan orada millî teşebbüsât ve faaliyet hususlarında mütereddidâne hareket ve Yunanlılar aleyhinde tezâhürât-ı milliye müzâkerâtına Strati, Polidi Efendileri iştirak ettirmek gibi teşebbüsün adem-i ciddiyetine delâlet edecek gevşeklikler bi’t-tabi İstanbul ve düşmanlar için pek kıymetli emâreler telâkki edilir.

Verdiğim talimattaki nokta-i nazarı aleyhte kullanacak kadar mahâret gösterenler de oldu. Meselâ: Sinop’a yeni tayin olunan bir mutasarrıf, orada yapılan tezâhürâtı bizzat tedvîr ediyor ve miting mukarrerâtını bizzat yazıp ahâliye imza ettirdiğini söylüyor ve bize de bir suretini gönderiyor. Bu zatın zavallı ahâliye, gürültü patırdı arasında imza ettirdiği uzun yazılar içinde şu satırlar gizleniyordu: “Türkler terakki ve tekâmül edemedi ve Avrupa’nın esâsât-ı medeniyesini kabul ve temessül edemediyse bu da şimdiye kadar iyi bir idâreye mazhar olamamasından ileri gelmiştir. Türk milleti, ancak kendi pâdişâhının saltanat ve hâkimiyeti tahtında olmak şartıyla Avrupa’nın nezaret ve murakabesiyle teşekkül edecek bir idâre ile yaşayabilir.”

Efendiler, Sinop ahâlisi namına İtilâf Devletleri mümessillerine verilen 3 Haziran 1335 tarihli bu muhtıranın zîrindeki imzalara göz gezdirirken müftü vekili efendinin imzasını müteakib gördüğüm imza, arz ettiğim satırları yazan ve yazdıran ruhu bana keşfettirdi. O imza, Hürriyet ve İtilâf Fırkası Reis-i Sanisi olan zatın imzası idi.

Millî tezahürlerin akisleri

Her tarafta tezâhürât yapılması için yaptığım tebligat tarihinden üç gün sonra yani 31 Mayıs 335 tarihli Harbiye Nâzırı’nın şu telgrafını aldım:

İngiltere Fevkalâde Komiserliği’nden Bâbıâli’ye tebliğ olunup Harbiye Nezareti’ne tevdî olunan nota sureti aynen ber-vech-i zîrdir:

Bugüne kadar gelen raporlardan Üçüncü Kolordu mıntıkasında şekavet-i âdiyeden başka bir şey olmadığı ma’lûm olmakla beraber son notada beyan olunan ahvâl hakkında tahkikat-ı mahsusa bi’l-icra neticesinin sür’at-i iş’ârını ricâ ederim.

Sivas’taki hal ve mevki-i hâzıra ve şehr-i mezkûrda veyahut bu şehrin kurbunda azîm mikdarda tecemmu’ etmekte bulunan Ermeni mültecilerinin selâmetine mütedâir ahiren oldukça dâi-i endişe havadis almış olduğumu zât-ı sâmî-i fahîmânelerine bildirmekle kesb-i fahr ederim.

Binâenaleyh askerî kumandanının daire-i memuriyeti dahilinde bulunan Ermenilerin hüsn-i muhafazası ile himayeleri için bi’l-cümle tedâbîr-i mümkine ittihâz etmesini âmir ve bir gûnâ kıtâl veyahut su-i muamele vukua geldiği takdirde kendisinin doğrudan doğruya mes’ûl tutulacağını müş’ir bir telgrafnâmenin Harbiye Nezaret-i Celîlesi’nce mûmâileyh kumandana acilen keşîdesi zımnında evâmir ita buyurulmasını zât-ı sâmî-i fahîmânelerinden ricâ ederim.

Bu talimata mümâsil talimatın memûrîn-i mülkiye-i âidesine itasını ayrıca ricâ ederim.

Dahil-i memleketteki asayişsizlik hakkında zât-ı sâmî-i fahîmanelerinin ne derece muhik surette endişe-nâk bulunduklarını bildiğim cihetle zât-ı sami-i fahîmanelerine ayrıca işbu (..................) mümâşât buyurulacağından mutmainim.

Mevzu-i bahis olan talimatın tarih-i itası hakkında verilecek ma’lumâtın mahzûziyet-i senâverânemi mûcib olacağını beyan ederim.

Sivas Vali Vekâleti’nden 2 Haziran 335 tarihli aldığım bir telgrafta da “bugün Miralay Demange imzasıyla alınan telgrafn â mede ‘Aziziye’de İzmir’in işgali üzerine Hıristiyanların katl ile tehdit edildiği ve bu ise muvâfık olmayıp size vaziyeten haber veriyorum ki bu haller müttefik askerleri tarafından vilâyetinizin işgaline sebep olur.’ mealinde iş’ârâtta bulunulmaktadır... ilh.” denilmekte idi.

Hakikatte ne Sivas’ta dâi-i endişe bir hal vardı ve ne de Hıristiyanların katl ile tehdit edildiği vâki idi. Mesele, milletçe yapılmağa başlanılan mitinglerden müteessir olan ve bunu emellerinin husûlüne mâni addeden anâsır-ı Hıristiyaniye’nin, ecnebilerin nazar-ı dikkatini celp için bi’l-iltizâm yaptıkları işâat kabilinden olarak kabul etmek lâzımdır (Vesika: 22, 23, 24). Harbiye Nezareti’nin nota suretini ihtivâ eden telgrafına verdiğim cevâbı aynen arz edeceğim.

C: 2 Haziran 335 şifre:

Sivas ve civarında evvelce bulunan Ermenileri ve bi’l-âhire gelen mültecileri tedhîş edecek hiçbir hadise olmamıştır. Ne Sivas’ta ve ne de civarında dâi-i endişe hiçbir hal yoktur. Herkes sâkinâne iş ve güçleriyle meşgûldür. Bunu suret-i katiyede arz ve temîn ederim. Binâenaleyh İngiliz notasındaki istihbârât menbaının ne olduğu âcizlerince bilinmek lâzımdır. İzmir’in ve Manisa’nın işgali haber-i müessifi üzerine ahâli-i İslâmiye’ce yapılan ve anâsır-ı Hıristiyaniye hakkında hiçbir fikr-i husûmet tazammun etmeyen ictimâlardan belki de bazılarının mütevahhiş olmaları vârid-i hâtırdır. İtilâf Devletleri, milletimizin hukuk ve istiklâline riayetkâr kaldıkça ve millet, vatanın tamamî-i masûniyetinden emin bulundukça anâsır-ı gayr-i Müslime’nin dûçâr-ı huşyet olmasına hiçbir sebep yoktur ve bu bâbda devlete karşı her türlü mes’ûliyeti taahhüd ve buna tamamıyla emniyet buyurulmasını istirham ederim. Fakat istiklâl ve mevcudiyet-i milliyeyi imhâ ve beka-yı hayatı tehlikeye îsâl eden işgal, su-i kast ve taaddi gibi İzmir havalisinde görülmekte olan filiyâtın zuhûrât-ı mümâsilesine karşı ne milletin heyecan ve teessür’at-ı vicdaniyesini ve ne de buna müstenid tezâhürât-ı milliyeyi men’ ve tevkif için nefsimde ve hiç kimsede kudret ve takat göremeyeceğim gibi bu yüzden tahaddüs edecek vakayi ve hâdisâtın karşısında da mes’ûliyet kabul edebilecek ne kumandan ve ne de mülkiye memuru ve ne de hükümet tasavvur ederim.

Bu nota suretiyle tarafımdan verilen cevap sureti bi’l-umûm kumandanlara, vali ve mutasarrıflara ta’mîmen tebliğ edildi.

Bu tarihlerde bütün milletin İngiliz Muhipler Cemiyeti’ne iştirakle İngiltere müzâheretinin talep edilmesi, bu cemiyet namına, Sait Molla imzasıyla umum belediye riyâsetlerine bir telgrafla bildirildiği ve bu telgrafın tesirini akîm bırakmak için milleti lüzumu gibi tenvîr etmekle beraber hükümet nezdindeki teşebbüsâtım malûmunuz olmuştur (Vesika: 25). Bundan başka 27 Mayıs 335 tarihinde Türkiye-Havass-Reuter ismindeki ajansın, in’ikad eden Şûrâ-yı Saltanat hakkındaki tafsilâtta “heyet-i umumiyenin fikri, Türkiye’nin düvel-i muazzamadan birinin müzâheretini temîn merkezindedir” havadisini neşr ü ta’mîm etmesi üzerine sadrazama “Milletin istiklâl-i milliyi muhafazaya âzim olduğunu ve bütün avâkıb-ı meş’ûmeye karşı en son fedakârlığı göze aldırdığını ve vicdan-ı milliyi temsil etmeyen ihbârâtın şâyân-ı endişe akisler tevlîd ettiğini” yazmakla beraber bütün milleti de bu keyfiyetten nasıl haberdâr ettiğimi başka bir münasebetle beyan etmiştim.

Sadrazam Ferit Paşa’nın Paris’e, ma’lûm olan daveti üzerine Birinci Türkiye Büyük Millet Meclisi’nin ilk ictimâ günlerinde bazı beyânâtta bulunmuştum. Bu meselede nokta-i nazar ve suret-i hareketimin ne olduğunu tavzîh maksadıyla şu vesikayı aynen arz edeceğim:

Samsun’da Üçüncü Kolordu Kumandanı Refet Beyefendi’ye.

Erzurum’da On Beşinci Kolordu Kumandanı Kâzım Paşa Hazretlerine.

Canik Mutasarrıfı Hamit Beyefendi’ye.

Erzurum Valisi Münir Beyefendi’ye.

Sivas Vali Vekili Hâkim Hasbi Efendi Hazretlerine.

Kastamonu Valisi İbrahim Beyefendi’ye.

Ankara’da K. O. 20 Kumandanı Ali Fuat Paşa Hazretlerine.

Konya’da Yıldırım Kıtaatı Müfettişi Cemal Paşa Hazretlerine.

Diyarbekir’de On Üçüncü Kolordu Kumandan Vekili Cevdet Beyefendi’ye.

Van Valisi Haydar Beyefendi’ye.

Fransa Mümessil-i Siyasisi Mösyö Defrance’ın nezd-i sadaret-penâhiye gelerek hukuk-ı Osmaniye’yi konferans huzurunda müdafaa için Paris’e azîmet edebileceklerini tebliğ eylediği Dahiliye Nezareti’nin tebligat-ı resmiyesinden ve ajans neşriyatından anlaşılmıştır. İzmir vakası üzerine milletimizin gösterdiği asabiyet-i milliye ve bu suretle muhafaza-i istiklâliyet hususunda tezâhür eden azm-i katisi neticesi olan bu mazhariyet şâyân-ı şükrandır. Fakat buna rağmen Yunanlılar İzmir vilâyetinde işgalden menedilmiş değildir. Her halde milletin, hukukunu müdrik ve onu çiğnetmemek için yekvücûd olarak fedakârâne harekete müheyyâ olduğu Düvel-i İtilâfiye’ye karşı izhâr ve isbâta devam edildikçe düvel-i müşarünileyhümün milletimize hürmetkâr ve hukukuna riayetkâr olacağına şüphe yoktur.

Sadrazam Paşa Hazretlerinin konferans huzurunda hukuk-ı Osmaniye’yi müdafaa için bezl-i himmet buyuracakları tabiidir. Ancak milletçe kat’iyen müdafaası matlûb ve mültezem olan hukuk, bilhassa iki noktada kesb-i nezaket eder. Birincisi, ale’l-ıtlak devlet ve milletin istiklâliyet-i tâmmesi. İkincisi de eczâ-yı asliye-i vatanda ekseriyetin ekalliyetlere feda edilmemesidir. Bu hususta Paris’e mütteheyyi-i hareket heyetin ictihâdıyla vicdan-ı millinin taleb-i kat’isi arasında mutabakat-ı tâmme şarttır. Aksi takdirde millet, gayet müşkil vaziyette ve gayr-i kabil-i telâfi emr-i vâkiler karşısında kalabilir. Bu endişeyi tevlîd eden sebepler şunlardır: Sadrazam Paşa Hazretleri mesmû olan beyânâtında bir Ermeni muhtariyeti esasını kabul etmiş olduğunu bildirdi. Bunun hudûdunu zikretmedi. Bundan vilâyât-ı şarkiye ahâlisi bi’t-tabi müteessir ve istîzâh-ı keyfiyete mecbur oldu. İn’ikad etmiş olan Şûrâ-yı Saltanat’ta da hemen heyet-i umumiye istiklâl-i millinin muhafazasını ve mukadderât-ı milletin bir şûrâ-yı milliye tevdîini talep eylediği halde yalnız hükümetin istinâd eylediği İtilâf ve Hürriyet Fırkası namına Reisi Sadık Bey’in tahrîrî ifadesinde İngiltere’nin himayesi teklif olundu. Bir Ermenistan muhtariyet-i vâsiasını ve devletin bir ecnebî himayesini kabul mesâilinde arzu-yı millî ile hükümet-i hâzıranın ictihâdında mutabakat olmadığı taayyün ediyor. Sadrazam Paşa Hazretleriyle beraberinde hareket edecek olan heyetin, müdafaa-i hukuk-ı millette takip edeceği esâsât ve program milletçe ma’lûm olmadıkça mârrü’l-arz noktalarda endişe-nâk olmaktan men’-i nefs edilemez. Bu suretle vilâyât ve mülhakatındaki Müdafaa-i Hukuk-ı Milliye ve Redd-i İlhak Cemiyetlerinin heyet-i mümessileleri ve henüz teşkilâtı ikmâl edilemiyen yerlerde de belediye heyetleri Sadrazam Paşa Hazretlerine ve doğrudan doğruya zât-ı şâhâneye telgrafnâmelerle mürâcaat ederek istiklâl-i tâmm-ı millinin masûniyeti ve hukuk-ı ekseriyet-i milliyenin mahfûziyeti milletçe şart-ı esasî olduğunu beyan ve buna nazaran gidecek heyetin müdafaa esâsâtını millete resmen ve alenen iblâğı talep olunmalıdır. Milletin bu tarz-ı hareketiyle, gidecek heyetin müdafaasına çalışacağı esâsâtın hakikaten milletin arzu ve talebi olduğu Düvel-i İtilâfiyece ma’lûm olacak ve bi’t-tabi daha ziyade ehemmiyetle nazar-ı dikkate alınarak heyetin vazifesini teshîl eyliyecektir. Mütâlaat-ı mesrûdenin icap edenlere sür’at-i îsâl ve iblâğını vatanımızın mukadderâtı namına zât-ı âli-i vatanperverîlerinden hassaten istirham eylerim. Bu telgrafın zaman-ı vusûlünün iş’âr buyurulmasını da ricâ ederim.

İstanbul'a geri çağrılışım

Bu tarihten beş gün sonra, yani 8 Haziran 335’te İstanbul’a Harbiye Nâzırı tarafından davet olunduğumu ve mahrem sualim üzerine kimler tarafından ve ne için talep edildiğimi, ricâlimizden bir zatın haber verdiğini vaktiyle bi’l-münâsebe vuku bulan beyânâtımda ifade etmiştim. O zat, Erkân-ı Harbiye-i Umumiye Riyâseti makamında bulunan Cevat Paşa idi. Bunun üzerine, İstanbul ile vuku bulmuş olan muhaberâtın bir kısmı umûmca ma’lûm olmuştur. Bu muhaberât, Erzurum’da istifa ettiğim tarihe kadar muhtelif harbiye nâzırlarıyla ve doğrudan doğruya saray ile devam etmiştir.

Anadolu’ya dahil olalı bir ay olmuştu. Bu müddet zarfında bütün ordular aksâmıyla temas ve irtibat temîn edilmiş ve millet mümkün olduğu kadar tenvîr edilerek teyakkuz ve intibâha getirilmiş, teşkilât-ı milliye fikri taammüme başlamıştı. Vaziyet-i umumiyeyi artık bir kumandan sıfatıyla sevk ve idâreye devam imkânı kalmamıştı. Vuku bulan davet emrine adem-i itaat ve adem-i icâbet gösterilmiş olmakla beraber millî teşkilât ve harekâtın sevk ve temînine devam etmekte olduğuma göre şahsen asi vaziyete geçmiş olduğuma şüphe edilemezdi. Bundan başka ve bilhassa tatbikine karar verdiğim teşebbüsât ve icrââtın esaslı ve şedîd olacağını tahmin güç değildi. Binâenaleyh teşebbüsât ve icrââtın bir an evvel şahsî olmak mahiyetinden çıkarılması ve bütün milletin vahdet ve tesanüdünü temîn ve temsil edecek bir heyet namına olması elzemdi.

Sivas'ta umumi bir millî heyet toplama kararı

Bu sebeple, 18 Haziran 335 tarihinde Trakya’ya verdiğim direktifte işaret ettiğim bir noktanın tatbiki zamanı gelmiş bulunuyordu. Hatırınızdadır ki o nokta, Anadolu ve Rumeli teşkilât-ı milliyesini tevhîd ederek bir merkezden temsil ve idâre eylemek üzere Sivas’ta umumî bir heyet-i milliye toplamaktı. Bu maksadın temîni için yaverim Cevat Abbas Bey’e 21/22 Haziran 335 gecesi Amasya’da dikte ettiğim ta’mîmin esas noktaları şunlar idi:

Vatanın tamamiyeti, milletin istiklâli tehlikededir.

Hükümet-i merkeziye deruhde ettiği mes’ûliyetin ic â bâtını ifa edememektedir. Bu hal milletimizi mâ’dum tanıttırıyor.

Milletin istiklâlini yine milletin azim ve kararı kurtaracaktır.

Milletin hal ve vaz’ını derpîş etmek ve seda-yı hukukunu cihana işittirmek için her türlü tesir ve murakabeden âzâde bir heyet-i milliyenin vücûdu elzemdir.

Anadolu’nun bi’l-vücûh en emin mahalli olan Sivas’ta milli bir kongrenin serian in’ikadı takarrür etmiştir.

Bunun için tekmil vilâyetlerin her livasından milletin itimâdına mazhar üç murahhasın sür’at-i mümkine ile yetişmek üzere hemen yola çıkarılması icap etmektedir.

Her ihtimale karşı keyfiyetin bir sırr-ı millî hâlinde tutulması ve murahhasların lüzum görülen mahallerde seyahatlerinin mütenekkiren icrası lâzımdır.

Vilâyât-ı şarkiye namına 10 Temmuz’da Erzurum’da bir kongre in’ikad edecektir. Mezkûr tarihe kadar vilâyât-ı sâire murahhasları da Sivas’a vâsıl olabilirlerse Erzurum Kongresi’nin azası da Sivas ictimâ-ı umumisine dahil olmak üzere hareket eder (Vesika: 26).

Görüyorsunuz ki bu dikte ettiğim husus, zaten vermiş ve dört gün evvel Trakya’ya tebliğ etmiş olduğum bir kararın Anadolu’ya da ta’mîmen tebliğine müteallik bulunuyor. Bu kararın 21/22 Haziran 1919 gecesi, karanlık bir odada ittihâz edilmiş mahûf ve esrarengiz, yeni bir karar olmadığı zannımca sühûletle takdir buyurulur.

Bu noktanın tavazzuhu için, arzu buyurursanız küçük bir izahta bulunayım.

Efendiler, o müsvedde işte aynen şu kâğıtlardır. (Göstererek) Dört maddeyi ihtivâ ediyor, muhteviyâtını beyan ettim. Nihayetinde benim imzam vardır. Bir de vazife itibarıyla Erkân-ı Harbiye Reisim bulunan Miralay Kâzım Bey’in (elyevm İzmir Valisi Kâzım Paşa), erkân-ı harbiyemden tebliğe memur Hüsrev Bey’in (elyevm sefir), makamât-ı askeriyeye şifre eden yaverim Muzaffer Bey’in ve makamât-ı mülkiyeye şifre eden bir memur efendinin imzaları vardır. Bundan başka daha bazı imzalar vardır.

Bu imzaların bu müsveddeye konması bir hüsn-i tali’ ve tesâdüftür.

Adını saklayan bir tanıdığın Amasya'ya gelmesi

Daha Havza’da bulunduğum sırada Ankara’da bulunan Yirminci Kolordu Kumandanı Ali Fuat Paşa’dan bir şifre telgraf aldım. Bu telgraf, “tanıdığınız bir zat bazı rüfeka ile İstanbul’dan buraya gelmiştir. Suret-i hareketleri hakkında ne emir buyuruyorsunuz” mealinde idi. Adeta bir muammayı andıran bu telgraf, pek ziyade merak ve istiğrâbımı mûcib oldu. Mevzu-i bahis zatı tanıyorum, benden hatt-ı hareket soruyor. Ankara’da arkadaşım olan emin bir kumandanın yanında, telgraf da şifredir. O halde neden ismini şifre olarak dahi yazdırmaktan ictinâb ediyor?! Bir hayli düşündüm. İntikal eder gibi oldum. Tahmin buyurulur ki muamma halliyle iştigale zamanım müsait değildi. Fakat, Fuat Paşa’yı yakından görmek, mıntıkaları, muhîtleri, düşünceleri hakkında müdâvele-i efkâr eylemek, bence pek ziyade şâyân-ı arzu idi. Bu muammalı telgraftan mülhem olarak kendisine şu ricâda bulundum: “Ankara’dan ayrıldığınızı ihsâs etmeyecek tertibât ve tedâbîr aldıktan sonra, tebdil-i nam ve kıyafet ederek birkaç gün için serian bana mülâki olunuz. İstanbul’dan gelen arkadaşları da beraber getiriniz.”

Fi’l-hakika Fuat Paşa, dediğim gibi Havza’ya hareket eder. Fakat bazı mücbir esbâbdan dolayı, derhal Havza’yı terk edip Amasya’ya gitmeğe mecbur olmuştum. Fuat Paşa, Havza yolunda vaziyeti anlar ve Amasya’ya teveccüh eder. İşte bu suretle 21/22’de Amasya’da nezdimde bulunuyor. İsmi şifrede zikrolunmayan zat da Rauf Bey idi.

İstanbul’u terk etmek üzere, ikametgâhımdan otomobile bineceğim esnada Rauf Bey nezdime gelmişti. Râkib olacağım vapurun takip olunacağını ve İstanbul’da iken tevkif etmediklerine göre belki de Karadeniz’de batırılacağımı mevsûkan işitmiş, onu haber verdi. Ben İstanbul’da kalıp tevkif olunmaktansa batıp boğulmayı müreccah gördüm ve hareket ettim. Kendisine de evvel ve âhir İstanbul’dan çıkmak mecburiyetinde kalırsa benim yanıma gelmesini söyledim.

Rauf Bey, fi’l-hakika İstanbul’dan çıkmak lüzumunu hissetmiş ve çıkmış fakat benim yanıma gelmedi. Arkadaşı olan Ellialtıncı Fırka Kumandanı Miralay Bekir Sami Bey’e mülâki olmak ve İzmir cephesine daha yakın bir yerde, daha faal ve daha faydalı olacağını farz ederek Bandırma-Akhisar tarîkiyle Manisa havalisine gitmiş. Gittiği yerde, ahvâl-i maneviyeyi bozuk, vaziyeti mühlik ve müthiş görmüş. Derhal tebdil-i nâm ederek oradan Ödemiş, Nazilli, Afyonkarahisar üzerinden Aziziye-Sivrihisar tarîkiyle ve araba ile de Ankara’ya Fuat Paşa’nın nezdine gelmiş ve bana mürâcaat etmiş. Pek güzel ama ismini saklamak suretiyle beni üzmekte mâna var mıydı?

Diğer taraftan, Üçüncü Kolordu Kumandanım olup Samsun Mutasarrıflığı’nda bıraktığım Refet Bey’i artık Sivas’a, kolordu merkezine göndermek istiyordum. Birkaç defa gelmesi için emir vermiştim. Mülhakata çıkmış. Emirlerime cevap dahi alamıyordum. Nihayet o da, bi’t-tesâdüf o gün gelmişti.

Rauf ve Refet Beylerin tereddüdü

Şimdi, imza meselesine gelelim:

Ben, müsveddenin yeni gelen arkadaşlar tarafından da imzalanmasını arzu ettim. O esnada Rauf ve Refet Beyler benim odamda, Fuat Paşa diğer bir odada bulunuyorlardı.

Rauf Bey misafir olduğundan bu müsveddeye vaz’-ı imza için kendinde bir alâka ve salâhiyet görmediğini nezaketen ifade etti. Bunun bir hatıra-i tarihiye olduğunu dermeyan ederek imza etmesini söyledim. Bunun üzerine imza etti.

Refet Bey imzadan istinkâf etti ve böyle bir kongre akdindeki maksat ve faydayı anlayamadığını söyledi.

İstanbul’dan beri beraber getirdiğim bu arkadaşın –tuttuğumuz yola nazaran– anlaşılması pek basit olan bir meselede, izhâr ettiği hâlet-i fikriye ve hissiyeden müteellim oldum. Fuat Paşa’yı çağırttım. Paşa, nokta-i nazarımı anlayınca derhal imza etti. Fuat Paşa’ya Refet Bey’in tereddüdü sebebini anlayamadığımı söyledim. Fuat Paşa, Refet Bey’den, biraz ciddî, istîzâhta bulunduktan sonra Refet Bey müsveddeyi eline alarak kendine mahsus bir işaret vaz’ etti. Öyle bir işaret ki bunu, bu müsveddede bulmak biraz müşkildir.

(Buyurun! Merak eden tetkik edebilir.)

Efendiler, lüzumsuz gibi görülebilen bu izâhât, müteakib senelere ve hadiselere ait bazı muzlim noktaları tenvîre medâr olur zannıyla dermeyan edilmiştir.

İstanbul'da bazı zatlara gönderdiğim mektup

Kongreye daveti mutazammın ta’mîm, makamât-ı mülkiye ve askeriyeye şifre olarak verildi. Bundan başka İstanbul’da bulunan bazı zevâta da gönderildi. Fakat bu zevâta ayrıca bir de umumî mektup yazdım. Kendilerine mektup yazdığım zevât şunlardı: Abdurrahman Şeref Bey, Reşit Akif Paşa, Ahmet İzzet Paşa, Seyyit Bey, Halide Edip Hanım, Kara Vasıf Bey, Ferit Bey (nafia nâzırı idi), Sulh ve Selâmet Fırkası Reisi Ferit Paşa (bi’l-âhire harbiye nâzırı oldu), Cami Bey, Ahmet Rıza Bey.

Bu mektupta söylediğim noktaları muhtasaran tekrar edeceğim:

Yalnız mitingler ve tezâhürât, büyük gayeleri, hiçbir vakit kurtaramaz.

Bunlar, ancak sine-i milletten bi’l-fiil doğan kudret-i müşterekeye istinâd ederse rehakâr olur.

Zaten acı olan vaziyeti mühlik şekle koyan, en müessir âmil, İstanbul’daki muhâlif cereyânlar ve âmâl-i milliyeyi muzır bir şekilde infirâda uğratan siyasî ve gayr-i millî propagandalardır. Bunun mücâzâtını vatanımız aleyhinde pek mebzûl bir surette görmekteyiz.

Artık İstanbul Anadolu’ya hâkim değil, tâbi olmak mecburiyetindedir.

Size teveccüh eden fedakârlık pek büyüktür (Vesika: 27).$kitap$, 1973) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 3, $kitap$Ali Kemal Bey'in tamimi$kitap$, $kitap$25 Haziran’a kadar Amasya’da kaldım. Hatırlardadır ki o tarihlerde Dahiliye Nezareti’nde bulunan Ali Kemal Bey, benim azledildiğim ve artık benimle hiçbir muamele-i resmiyeye girişmemek ve hiçbir matlûbumu is’âf etmemek hususunda şifre ile bir ta’mîm yapmıştı.

23 Haziran 335 tarih ve 84 numaralı olan bu şifre muhteviyâtı, şâyân-ı dikkat bir zihniyeti gösterir vesika olduğu için aynen arz edeceğim:

Mustafa Kemal Paşa büyük bir asker olmakla beraber siyaset-i zamana o derece âgâh olmadığı için, fart-ı hamiyet ve gayretine rağmen, memuriyet-i cedîd esinde asla muvaffak olamadı. İngiliz mümessil-i fevkalâdesinin talep ve ısrarıyla azledildi ve edildikten sonra yaptıkları ve yazdıkları ile de bu kusurlarını daha ziyade meydana vurdu. Redd-i İlhak Cemiyetleri gibi Karesi ve Aydın havalisinde ahâli-i İslâmiyeyi nâ-hak yere kırdırmaktan ve fakat bu vesileden istifade ile halkı haraca kesmekten başka bir iş görmiyen emirsiz, saygısız ve gayr-i kanunî teşkil edilen bazı heyetler için öteden beri çektiği telgrafnâmelerle de hata-yı siyasisini idâreten de arttırdı. Müşarünileyhin İstanbul’a celbi Harbiye Nezareti’ne ait bir vazifedir. Lâkin Dahiliye Nezareti’nin size emr-i kat’îsi artık o zatın ma’zûl olduğunu bilmek, kendisiyle hiçbir muamele-i resmiyeye girişmemek, umûr-ı hükümete müteallik hiçbir matlûbunu is’âf ettirmemektir. Bu talimat dairesinde hareket eylemekle ne gibi mes’ûliyetlerin münde fi olacağını takdir buyuracağınızdan ve bu mühim ve vahim dakikalarda memur, ahâli her Osmanlıya terettüb eden en büyük vazife, sulh konferansınca mukadderâtımıza dair karar verilirken ve beş senedir yaptığımız cinnetlerin hesapları görülürken artık aklımızı başımıza devşirdiğimizi göstermek, âkilâne ve müdebbirâne hareketlere imtisal etmek, fırka mezhep, ırk ihtilâflarını gözetmeksizin her ferdin hayatını, malını, ırzını sıyânetle nazar-ı medeniyette bu memleketi bir daha lekelememek değil midir?

Ali Kemal Bey ve padişah

Bu şifre ta’mîmden ben ancak Sivas’a muvâsalat ettiğim 27 Haziran 335 tarihinde haberdâr oldum. Ali Kemal Bey 23 Haziran tarihinde bu ta’mîmi ile düşmanlara ve pâdişâha mühim bir vazife ifa ettikten sonra 26 Haziran 335 tarihinde hükümetten çekilmiştir. Ali Kemal Bey’in Sadaret’e verdiği resmi istifanâmeden başka, saraya gidip pâdişâha bizzat verdiği istifanâmesi suretlerine ve şifahî ma’rûzâtına ve pâdişâhın ona verdiği cevâba çok sonra muttali oldum.

Ali Kemal Bey istifanamelerinde, bilhassa pâdişâha olanında: “Bilâd-ı Osmaniye’nin mahâll-i muhtelifesinde serzede-i zuhûr olan âsâr-ı ihtilâl ve iğtişâştan, nâire-i ihtilâlin derhal ve mevzian teskin ü itfâ ve imhâsı maksadıyla ittihâz-ı tedâbîr sırf makamına ait iken, mazhar olduğu iltifat ve itimâd-ı şâhâneyi çekemeyen bazı rüfekasının birçok a’zâr-ı vâhiye serdiyle ihtilâlin tevsi-i daire-i şümûl etmesine sebebiyet vermekte olduklarından” bahsettikten sonra “memuriyet-i resmiyeden çekilmekle beraber suret-i hususiyede arz-ı hizmet ve sadakat edeceğini” ilâve ediyor ve şifahen de “vazife-i resmiyeden tecerrüdü ni’me’l-vesile addeden husemâsının tehacümünden kulunuzu muhafaza buyurunuz” istirhamında bulunuyor.

Pâdişâh, cevâben “beni büsbütün yalnız bırakmayacağına eminim. Sadakatiniz, beni büyük ümit ve tesellilere sevk etmişti. Saray her dakika size açıktır. Refik Bey’le teşrik-i mesâiden ayrılmayınız” iltifatında bulunuyorlar (Vesika: 28).

Sadakatinden pâdişâhın büyük ümit ve teselliye kapıldığı Ali Kemal’i nezaret makamında ve huzur-ı şâhânede gördükten sonra, onu bir de asıl, hakikî vazifesi başında görelim! Canınız sıkılmazsa, Sait Molla’nın, Rahip Frew’a yazdığı mektuplardan birini gözden geçirelim:

“Ali Kemal Bey’e son felâketi üzerine beyan-ı teessür ettiğinizi söyledim. Bu zatı elde bulundurmak lâzım, bu fırsatı kaçırmayalım. Bir hediye takdimi için en münasip bir zamandır.”

“Ali Kemal Bey dün o zatla görüşmüş. Matbûat meselesinde biraz teenni lâzım olduğunu söylemiş. Bir kere lehine imâle edilen erbâb-ı fikir ve kalemi, evvelkine muhâlif bir gayeye sevk etmek bizde kolaylıkla mümkün olmaz. Bütün resmî memurlar harekât-ı milliyeyi şimdilik iyi görüyorlar, demiş. Ali Kemal Bey, talimatınıza harfiyen riayet edecek. Zeynel Abidin partisiyle de teşrik-i mesâiye çalışıyor. Hulâsa, işler bulandırılacak.”

Aynı mektubun bir haşiyesi vardır. Şimdi onu da okuyalım: “Haşiye: Birkaç defadır söylemek istediğim halde unutuyorum. Mustafa Kemal Paşa’ya ve tarafdârlarına biraz müsait görünmeli ki kendisi kemâl-i emniyetle buraya gelebilsin. Bu işe fevkalâde ehemmiyet veriniz. Kendi gazetelerimizle tarafdârlık edemeyiz.”

Bu vesâik hakkında sırası gelince, daha ziyade ma’lumât veririm. Şimdilik bu kadarı kâfidir.

Ali Galip Bey Sivas'ta

Ali Kemal Bey’in, Amasya’da iken henüz haberdâr olmadığımı arz ettiğim ta’mîmi, memûrînin ve halkın efkârını hakikaten teşettüte sevk etmiş. Her yerde eksik olmayan menfî ruhlu kimseler derhal aleyhimde propagandaya ve faaliyete geçmişler.

Bu yoldaki menfî tezâhürâtın ve fi’liyâtın en mühimmi Sivas’ta hazırlanmaya başlanmış.

Müsaade buyurursanız, bunu muhtasaran tasvir edeyim: Dahiliye Nâzırı Ali Kemal Bey’in ta’mîmen verdiği emrin tarihi olan 23 Haziran günü Sivas’ta, Ali Galip Bey namında bir zat, on kadar refakatiyle hazır bulunuyormuş. Bu zat İstanbul’dan, Mamuretülaziz valisi olarak gönderilmiş olan Erkân-ı Harp Miralayı Ali Galip’tir. Güya, vilâyet memûrîn-i tâliyesi olmak üzere bir takım insanları da İstanbul’dan intihap etmiş, beraberinde götürüyor.
Ali Galip güzergâhında bulunan, Sivas’ta tevakkuf etmiş. Vazife-i mahsusası bulunduğuna şüphe etmemek lâzım gelen Ali Galip, orada derhal kuvvetli tarafdârlar bulmuş. Vazifesini hüsn-i tatbik için tertibât ve tedâbîr almağa başlamış.

Dahiliye Nezareti’nin, aleyhimdeki emri gelir gelmez faaliyet başlamış. Sivas sokaklarında “benim; hain, asi, muzır bir adam olduğuma dair” duvarlara yaftalar yapıştırılmış.

Kendisi de bir gün; Sivas’ta vali bulunan Reşit Paşa merhumun nezdine giderek, Dahiliye Nezareti’nin emrinden bahsettikten sonra, Sivas’a gittiğim takdirde hakkımda tatbik edeceği muameleyi sormuş.

Reşit Paşa, ne yapılabileceğini istîzâh etmiş. Ali Galip, ben senin yerinde olsam derhal kollarını bağlar, tevkif ederim ve senin de böyle yapman lâzımdır demiş.

Reşit Paşa, bu işin bu kadar basit olacağına inanamamış, müzakere hayli uzamış. Müzakereye iştirak edenler çoğalmış... Hatta bir kısım ahâli, verilecek kararı anlamak üzere toplanmış..

Bugün, Haziran’ın 27. günüdür. Nazarlarımızı, tekrar temas etmek üzere bir an için bu levhadan ayıralım ve Amasya’ya tevcîh edelim.

Sivas'a hareket

Ayın 25. günü Sivas’ta aleyhimde bazı münasebetsiz ahvâl cereyâna başladığından haberdâr oldum. 25/26 Haziran gecesi yaverim Cevat Abbas Bey’i çağırdım ve yarın sabah karanlıkta Amasya’dan cenuba hareket edeceğiz dedim. Bu hareketimizin gizli tutularak, hazırlanılması için emir verdim.

Bir taraftan da Beşinci Fırka Kumandanı ve erkân-ı harbiyemle mahrem olarak şu tedbiri kararlaştırdık: Beşinci Fırka Kumandanı, fırkasından, güzide zâbit ve efrâdtan mürekkeb ve mümkün olduğu kadar kuvvetli bir atlı piyade müfrezesini derhal o geceden başlayarak serîan teşkil edecekti. Ben, 26 Haziran sabahı karanlıkta arkadaşlarımla beraber otomobil ile Tokat’a hareket edecektim. Müfreze teşekkül eder etmez, Tokat üzerinden Sivas istikametine sevk olunacak ve benimle irtibat arayacaktı. Hareketimiz, hiçbir tarafa telgrafla bildirilmeyecek ve mümkün olduğu kadar Amasya’da da ifşa olunmayacaktı.

26’da Amasya’dan hareket ettim. Tokat’a vâsıl olur olmaz telgrafhaneyi kontrol altına aldırarak, benim muvâsalatımın Sivas’a ve hiçbir tarafa bildirilmemesini temîn ettim. 26/27 gecesini orada geçirdim, 27’de Sivas’a hareket ettim. Otomobil ile Tokat’tan Sivas’a takrîben altı saattir.
Sivas valisine, Tokat’tan Sivas’a hareket ettiğime dair açık bir telgraf yazdım, imzada Ordu Müfettişliği unvanını istimâl etmiştim.

Telgrafta bi’l-iltizâm saat-i hareketimi kaydetmiştim. Fakat bu telgrafın, hareketimden altı saat sonra çekilmesini ve o zamana kadar hiçbir suretle Sivas’a ma’lumât verilmemesini temîn edecek tedâbîri aldırdım.

Şimdi, Efendiler. Nazarlarımızı tekrar Sivas’ta terk ettiğimiz levhaya atfedelim.

Ali Galip Bey ve Reşit Paşa arasında hakkımda tatbik olunacak muamelenin münakaşası sahnesine… Münakaşanın hararetli bir safhasında Reşit Paşa’nın eline, benim Tokat’tan çekilen telgrafımı verirler. Reşit Paşa, hemen Ali Galip Bey’e uzatır. “İşte kendisi geliyor, buyurun tevkif edin!” der. Reşit Paşa, telgrafta yazılı olan hareket saatini görünce hemen kendi saatini çıkarır, bakar... “Efendim geliyor değil, gelmiş olacaktır” diye ilâve eder.
Bunun üzerine, Ali Galip, “ben tevkif ederim dedimse, benim vilâyetim dahilinde olursa tevkif ederim demek istedim” deyince, hâl-i ictimâda bulunanları bir heyecan kaplar... Hep birden “haydi öyle ise istikbâline gidelim” diyerek ictimâa hitam verirler...

Ancak, eşrâf ve mütehayyizân ve ahâli ve askerle parlak bir istikbâl ihzâr edebilmek için biraz zaman kazanmak lâzım geldiğini, halbuki hesapça benim Sivas şehri medhallerine kadar takarrüb etmiş olacağımı nazar-ı dikkate alarak beni, medhale yakın olan Ziraat Numune Çiftliği’nde bir istirahata imâle edecek çare düşünmüşler. Vali Paşa, karargâhımın sıhhiye reisi olup evvelce teşkilât için Sivas’a göndermiş olduğum Tali Bey’i davet ve bu vazifenin ifasını ondan ricâ etmiş ve tertibâtı temîn eder etmez kendisinin de bize mülâki olacağını söylemiş...

Fi’l-hakika, tam Numune Çiftliği civarında, karşımıza çıkan bir otomobilin içinden, Tali Bey göründü. Otomobillerden indik, çiftliğin avlusunda oturduk. Tali Bey, hikâye ettiğim vaziyeti bertafsil izah ettikten sonra, vazifesinin, beni burada biraz meşgûl etmek olduğunu söyleyince, der-akab ayağa kalktım, “çabuk otomobillere ve Sivas’a” dedim!

Bunun sebebini ifade edeyim. O anda hatırıma gelen şu idi: İstikbâl merasimi yapacağız diye Tali Bey’i iğfal etmiş olabilirler ve hakikatte aksi bir tertip yapmak için zaman kazanmak isteyebilirlerdi. Otomobillere binmek üzere iken Sivas tarafından diğer bir otomobil yanımıza yaklaştı. İçinde Vali Paşa vardı.

Reşit Paşa, “Efendim birkaç dakika daha istirahat buyurulmaz mı” diye söze başladı. “Yarım dakika dahi istirahata ihtiyacım yoktur. Derhal hareket edeceğiz ve sen benim yanıma gel” dedim.

— Efendim, dedi, sizin yanınıza Rauf Bey binsin, ben arkadaki otomobille de gelirim.

— Hayır, hayır dedim. Siz buraya..

Bu basit tedbirden maksat, muhtac-ı izah değildir.

Sivas şehrinin medhâline vusûlümüzde, caddenin iki tarafı azîm bir kalabalık ile dolmuş, kıtaat-ı askeriye vaz’-ı mahsusunu almış bulunuyordu. Otomobillerden indik. Yürüyerek askeri ve ahâliyi selâmladım...

Bu manzara, Sivas’ın muhterem ahâlisinin ve Sivas’ta bulunan kahraman zâbit ve askerlerimizin bana ne kadar merbût ve muhabbetkâr olduğunu isbât eden canlı bir şahit idi...

Binâenaleyh doğru Kolordu Kumandanlık dairesine gittim ve der-akab maiyetiyle beraber Ali Galip’i ve onun vasıta-i icraiyesi olduğunu anladığım müfsidleri celp ettirdim. Onlara yaptığım muameleyi izah ederek zaten, kâfi derecede yorgunluğu mûcib olduğuna şüphe etmediğim teferruatı uzatmak istemem.

Yalnız, bir noktayı işaret etmekle iktifâ edeceğim.

Efendiler, bu Ali Galip, gördüğü su-i muameleden sonra, mahrem beyânâtı olduğunu söyleyerek gece yalnız olarak yanıma gelmek istedi, kabul ettim. Harekâtının zevahirine ehemmiyet vermemekliğimizi ricâ ile Mamuretülaziz vilâyetini kabul ederek gelmekten maksadının, benim nokta-i nazarıma hâdim olmak bulunduğunu ve Sivas’ta tevakkufu, bana mülâki olup bizzat talimat almak için olduğunu izah ve bin türlü delillerle isbâta çalıştı ve bizi sabaha kadar işgal etmek suretiyle, muvaffak dahi olduğunu itiraf etmeliyim.

Erzurum'a hareket

Sivas’ta, teşkilât ve tarz-ı hareket hakkında icap edenlere talimat verdikten sonra, hiç uyumadan geçen 27/28 gecesinin sabahında bir bayram günü, Sivas’tan Erzurum istikametinde hareket edildi.

Bir haftalık meşakkatli bir otomobil yolculuğundan sonra 3 Temmuz 335 günü ahâlinin ve askerin cidden samimî tezâhürâtı içinde, Erzurum’a muvâsalat olundu. Hükümet-i merkeziyenin muhtemel menfî tebligatını kontrol ve tevkif için muhabere kanalı olan mühim merkezlerde tedâbîr ve tertibât alınması için umum kumandanlara, 5 Temmuz 335 tarihinde emir verdim (Vesika: 29).

Kumandan, vali ve Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti Erzurum Şubesiyle temasa gelindi.

Vali Münir Bey, İstanbul’ca azledilmişti. Hareket etmeyip Erzurum’da kalması hakkındaki iş’ârım üzerine henüz Erzurum’da bulunuyordu. Bitlis vilâyetinden infikâk edip İstanbul’a gitmek üzere Erzurum’dan geçen Mazhar Müfit Bey de aynı suretle Erzurum’da bana intizâr ediyordu.

Millî gaye için ortaya atılma kararı

Bu iki vali beylerle, On Beşinci Kolordu Kumandanı Kâzım Karabekir Paşa ve beraberimde bulunan Rauf Bey, İzmit Mutasarrıf-ı Sâbıkı sâbıkı Süreyya Bey ve karargâhıma mensup Erkân-ı Harbiye Reisi Kâzım Bey ve Erkân-ı Harp Hüsrev Bey, Doktor Refik Bey arkadaşlarımla ciddî bir müdâvele-i efkârda bulunmayı münasip gördüm. Kendilerine umumî ve hususî vaziyeti ve takibi mecburî olan hatt-ı hareketi mevzu-i bahis ettim. Bu münasebetle en gayr-i müsait vaziyetleri ve umumî, şahsî mehâliki her ihtimale karşı ihtiyârı zarurî olan fedakârlığı izah ettim. Bir de, “milli gaye için ortaya atılacakların bugün imhâsını düşünen yalnız saray, hükümet ve ecnebîlerdir. Fakat bütün memleketin iğfal edilmesini ve aleyhe çevrilmesini de ihtimal dahilinde görmek lâzımdır. Pişvâ olacakların, her ne olursa olsun, gayeden dönmemesi, memlekette barınabilecekleri son noktada, son nefeslerini verinceye kadar, gaye uğrunda fedakârlığa devam edeceklerine işin başında karar vermeleri icap eder. Kalplerinde bu kuvveti hissetmeyenlerin teşebbüse geçmemeleri elbette evlâdır. Zira bu takdirde, hem kendilerini ve hem de milleti iğfal etmiş olurlar.

Bir de mevzu-i bahis vazife, resmî makam ve üniformaya sığınarak el altından kabil-i tedvîr değildir. Bu tarzın bir derecesi olabilir. Fakat artık o devir geçmiştir. Alenen ortaya çıkmak ve milletin hukuku namına yüksek seda ile bağırmak ve bütün milleti, bu sedaya iştirak ettirmek lâzımdır.

Benim azlolunduğuma ve her türlü avâkıba mahkûm bulunduğuma şüphe yoktur. Benim ile alenen teşrik-i mesâi etmek, aynı avâkıbı şimdiden kabul etmektir. Bundan başka, mevzu-i bahis ettiğimiz vaziyetin talep ettiği adamın, diğer birçok nokta-i nazarlardan dahi mutlaka benim şahsım olabileceği gibi bir iddia mevcut değildir. Yalnız, her halde bu memleket evlâdından birinin ortaya atılması zarurî olmuştur. Benden başka bir arkadaşı dahi düşünmek mümkündür. Yeter ki o arkadaş, bugünkü vaziyetin kendisinden talep ettiği tarzda harekete muvafakat etsin!” dedim.

Bu beyânât ve izâhâttan sonra, sümme’t-tedârik karar vermek muvâfık olamayacağından bir müddet düşünmek ve hususî müdâvele-i efkâr edebilmek için müzakereye hitam verdiğimi beyan ettim.

Tekrar ictimâ ettiğimizde, işin başında, benim devam etmemi ve kendilerinin bana muîn ve zahîr olacaklarını beyan ettiler. Yalnız bir arkadaş, Münir Bey, ciddî mazeretine binâen bir zaman için kendisinin fiilî vazifeden affını ricâ etti. Ben, şeklen vazife ve askerlikten istifa ettikten sonra tıpkı şimdiye kadar olduğu gibi mâfevk kumandan imişim gibi emirlerimin ifası, muvaffakiyet için şart-ı esasî olduğunu zikrettim. Bu cihet tamamen tasvib ve tasdik olunduktan sonra ictimâa nihayet verildi.

Efendiler, İstanbul’da, Erkân-ı Harbiye-i Umumiye Riyâseti makamında, yekdiğerine halef, selef olan Cevat ve Fevzi Paşalardan, İstihzârat-ı Sulhiye Komisyonu’nda çalışan İsmet Bey’den başlayarak Erzurum’a gelinceye kadar her yerde temas ve münasebette bulunduğum kumandan, zâbit ve her türlü ricâl ve zevât ile burada, Erzurum’da yaptığım gibi müzakereler ve anlaşmalar yapmıştım. Bundaki faide takdir buyurulur.

Erzurum Kongresi hazırlıkları

Erzurum’a muvâsalatımın ilk günlerinde, Erzurum Kongresi’ nin in’ikadını temîn için ittihâz-ı tedâbîr ile iştigale ehemmiyet verildi.

Efendiler, Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti ’ nin, 3 Mart 335 tarihinde, bir heyet-i faâle vücuda getirmek suretiyle teşekkül etmiş olan Erzurum şubesi, Trabzon ile de anlaşarak 335 senesi Temmuz’unun onuncu günü Erzurum’da bir Vilâyât-ı Şarkiye Kongresi akdine teşebbüs etti. Benim henüz Amasya’da bulunduğum tarihlerde, Haziran içinde, şark vilâyetlerine murahhas göndermeleri için teklif ve davette de bulundu. Vilâyetlerden murahhas celbi için o tarihten itibaren benim Erzurum’a muvâsalatıma kadar ve ondan sonra da bu hususta fevkalâde sarf-ı gayret etti.

Fakat o günlerin şerâiti içinde böyle bir maksadın temînindeki müşkilâtın büyüklüğü suhûletle takdir olunur. Kongrenin yevm-i ictimâı olan 10 Temmuz takarrüb ettiği halde, vilâyetlerden icap eden murahhaslar intihap ve i’zâm olunmuyordu.

Halbuki bu kongrenin akdini temîn etmek artık pek mühim olmuştu. Bu sebeple, tarafımızdan da ciddî teşebbüsât alınmak icap etti.

Vilâyetlerin her birine alenî iş’ârâtta bulunmakla beraber, bir taraftan da şifre telgraflarla valilere, kumandanlara icabı gibi tebligatta bulunuldu. Nihayet on üç gün teehhürle mikdar-ı kâfi murahhas celp ve cem’ine muvaffakiyet hâsıl oldu.

Efendiler, faaliyet-i milliyeye ordu mensuplarının müzâhereti ve askerî ve millî faaliyeti hem-ahenk kılmak hususu mühimdi.

Trabzon’daki fırka, vekâletle idâre olunuyordu. Asıl kumandanı Halit Bey Bayburt’ta muhtefî idi. Halit Bey’i iki nokta-i nazardan ihtifâgâhından çıkarmak lâzımdı. Biri ve en mühimmi, İstanbul’a davetin ve bu davete adem-i icâbetin korkulacak, ihtifâ edilecek mahiyette olmadığını millete ve bilhassa ordu mensuplarına göstererek kuvve-i maneviyeyi yükseltmek icap ediyordu. Diğer sebep, sahilde mühim bir nokta olan Trabzon’a haricin bir tasallutu vukuunda oradaki fırkanın başında ateşîn bir kumandan bulundurmak muvâfık idi.

Binâenaleyh, Halit Bey’i Erzurum’a celp ettirdim. Kendisine bizzat talimat-ı mahsusa verdikten sonra, icabında derhal fırkasının başına geçmek üzere Maçka’da bulunması için emir verdirdim.

Biz bu işlerle meşgûl olurken, bir taraftan da İstanbul’da Harbiye Nezareti makamında bulunan Ferit Paşa’nın ve pâdişâhın, İstanbul’a avdetimi temîn için temâdi eden iğfalkâr telgraflarına da birer suretle cevap vermekle, izâa-i vakte mecbur bulunuyorduk.

Resmî sıfat ve salâhiyetleri bırakarak milletin şefkat ve civanmertliğine güvenmek ve vicdani vazifeye devam etmek kararı

Harbiye Nezareti, “İstanbul’a gel!” diyor. Pâdişâh, “evvelâ tebdil-i hava al, Anadolu’da bir yerde otur, fakat bir işe karışma” diye başladı. Nihayet ikisi birlikte, “behemehâl gelmelisin!” dedi. “Gelemem!” dedim. Nihayet 8/9 Temmuz 335 gecesi, sarayla açılan bir telgraf başı muhaberesi esnasında, birdenbire perde kapandı ve 8 Haziran’dan, 8 Temmuz’a kadar, bir aydır devam eden oyun hitama erdi. İstanbul, benim o dakikada resmî memuriyetime hitam vermiş oldu. Ben de aynı dakikada 8/9 Temmuz 335 gecesi saat 10.50 sonrada Harbiye Nezareti’ne, saat 11.00 sonrada pâdişâha vazife-i memuremle beraber silk-i askerîden istifamı müş’ir telgrafları vermiş oldum.

Keyfiyet, tarafımdan ordulara ve millete iblâğ edildi. Bu tarihten sonra resmî sıfat ve salâhiyetten mücerred olarak, yalnız milletin şefkat ve civanmertliğine güvenerek ve onun bitmez feyz ve kudret menbaından ilham ve kuvvet alarak, vicdanî vazifemize devam ettik...

Biz, 8/9 Temmuz gecesi İstanbul ile telgraf başında konuşurken, bunu başka dinleyenlerin ve alâkadar olanların da bulunduğunu tahmin etmek güç değildir.

O tarihlerde ve ondan sonraki zamanlarda, en hafif tâbirle safdilliklerini mukteza-yı kiyâset ve tedbir göstermeğe çalışmış olanlar hakkında bir fikir vermiş olmak için, müsaade buyurursanız şu vesikayı aynen ıttılâınıza arz etmek isterim.

Telgraf ve Posta Müdir-i Umumisi Refik Halid Bey ile Konya Valisi Cemal Bey, 6/7 Temmuz gecesi, telgrafla makine başında muhabere ettiler.

Muhaberenin şu suretle cereyân ettiğini haber aldım.

Mustafa Kemal Paşa Hazretlerinin icabına bakıldı. İstanbul’a getirilecek. Cemal Paşa Hazretlerinin de hakkında yapılacak muamele derdesttir.

Konya valisi de:

— Teşekkür ederim. Dediler.

Münasip surette Paşa Hazretlerine arz etmenizi ricâ ederim.

Mersinli Cemal Paşa'nın İstanbul'a gitmesi

Fi’l-hakika, Konya’da bulunan İkinci Ordu Müfettişi Cemal Paşa’nın on gün müddetle mezunen Dersaadet’e gittiğinden dört gün evvel haberdâr olmuş ve mütehayyir kalmıştım.

Cemal Paşa ile Samsun’a çıktığımdan itibaren, makasid-i milliyeyi temîn için teşrik-i mesâi sadedinde ve askerî, millî tertibât ve teşkilât hususlarında muhhaberâtımız vardı. Kendisinden, ümit-bahş, müsbet cevaplar almıştım.

Benim ile bu tarzda münasebete girmiş olan bir kumandanın, kendi kendine mezuniyet alıp İstanbul’a gitmesi kâr-ı âkıl olamamak lâzım gelirdi. Bu sebeple: 5 Temmuz 335 tarihli şifre ile Konya’da On İkinci Kolordu Kumandanı Miralay Salâhattin Bey’e şu iki maddeyi yazdım:

Cemal Paşa’nın on gün müddetle Dersaadet’e hareketinin sebeb-i hakikisini vâzıhan ve serian iş’âr buyurmanızı,

Zât-ı âlinizin hiçbir sebep ve suretle oradaki kuvânın başından infikâkiniz câiz değildir. Bu bâbda Fuat Paşa ile de muhabere ederek en menfî ihtimale karşı tedâbîr almanız elzemdir. Her gün vaziyetiniz hakkında kısa ma’lumât vermenizi ricâ ederim.

Aynı şifrenin suretini aynı tarihte Ankara’da Fuat Paşa’ya da verdim.

Salâhattin Bey’in Konya’dan 6/7 Temmuz tarihinde, yani Refik Halid Bey’in Konya Valisi Cemal Bey’le telgraf başında konuştuğu sırada, verdiği cevâbî şifre telgrafta “Cemal Paşa, İstanbul’da bazı zevât ile temas etmek ve ailesiyle görüşmek üzere on gün müddetle ve kendi arzusuyla mezunen Dersaadet’e gitmiştir” denilmekte idi (Vesika: 30, 31, 32, 33).

Cemal Paşa gitti, fakat gelemedi. Kendisini çok zaman sonra Ali Rıza Paşa Kabinesi’nde Harbiye Nâzırı göreceğiz.

Kumandayı terk etmemek emri

Maa’t-teessüf, bu vaziyetin şahidi olan ve kendisine kuvvetlerin yanından ayrılmaması tavsiye olunan Salâhattin Bey’in de bir müddet sonra İstanbul’a gittiğini haber aldık. Cemal Paşa’nın gösterdiği bu su-i misâl üzerine 7 Temmuz 335 tarihinde, şu umumî tebligatta bulundum:

İstiklâlimizi muhafaza uğrunda teşekkül ve taazzuv etmiş olan milli kuvvetler, her türlü müdahale ve tecâvüzden masûndur. Devlet ve milletin mukadderâtında, îrâde-i milliye âmil ve hâkimdir. Ordu işbu irâde-i milliyenin tâbi ve hâdimidir.

Müfettiş ve kumandanlar, herhangi bir sebeple kumandadan ıskat edildikleri takdirde kendilerini istihlâf edecek zevât tevhîd-i mesâi olunabilecek evsâfa mâlik bulunursa kumandayı tevdî ve fakat mıntıka-i nüfûzlarında kalarak vezâif-i milliyelerini ifaya devam edeceklerdir. Aksi takdirde, yani bir ikinci İzmir vakasına meydan verebilecek kimselerin tayini hâlinde, kumanda asla terk olunmayacak ve bi’l-umûm müfettiş ve kumandanlar tarafından, emniyet ve itimâdın selb olunduğu serdiyle, muamele-i vâkıâ reddolunacak ve kabul edilmeyecektir.

Memleketimizi kolaylıkla işgal maksadına ma’tûf olmak üzere İtilâf Devletleri tarafından vâki tazyikat neticesinde, hükümet herhangi bir kıta ve teşkilât-ı askeriye ve milliyemizi ilgaya emir verirse, kabul ve tatbik edilmeyecektir.

Âmâl ve gayesi istiklâl-i millinin temînine ma’tûf olan Müdafaa-i Hukuk-ı Milliye ve Redd-i İlhak Cemiyetlerinin ve teşebbüsâtının zaaf ve inhilâline bâdi olacak herhangi bir tesir ve müdahaleyi ordu, kat’iyen menedecektir.

Devlet ve milletin temîn-i istiklâli gayesinde, bi’l-cümle memûrîn-i mülkiye-i devlet, Müdafaa-i Hukuk-ı Milliye ve Redd-i İlhak Cemiyetlerinin ordu gibi meşrû’ müzâhiridir.

Vatanın herhangi bir mıntıkasına taarruz vukuu hâlinde, umum millet müdafaa-i hukuka âmâde bulunduğundan, bu gibi hâdisât vukuunda tevhîd-i icrâât için derhal her taraf biribirini en serî surette haberdâr ederek vahdet-i harekât temîn olunacaktır.

Bu tebligat Anadolu ve Rumeli’de bulunan bi’l-umûm ordu ve kolordu kumandanlarına ve sâir icap edenlere tebliğ olunmuştur.

Bu tebligat Anadolu ve Rumeli’de bulunan bi’l-umûm ordu ve kolordu kumandanlarına ve sâir icap edenlere tebliğ olunmuştur.$kitap$, 2085) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 4, $kitap$Refet Bey'in üçüncü kolordu komutanlığını bırakması$kitap$, $kitap$Bu tebligat-ı umumiyemizden beş altı gün sonra, Kavak’tan, (K.O. 3 Kumandanı Refet) imzalı 13 Temmuz 1919’da yazılmış bir şifre telgraf aldım. Telgrafın metni aynen şudur:

İstanbul’dan bir İngiliz gemisiyle, Harbiye Dairesi Reisi Miralay Salâhattin Bey, beni tebdil etmek üzere geldi. Benim dahi aynı gemi ile avdetimi Nezaret emrediyor. Salâhattin Bey maksat dahilinde çalışacak. Vaziyet-i umumiyeye nazaran kumandayı mûmâileyhe devri muvâfık buldum ve Harbiye Nezareti’ne hitaben istifamı verdim. Ayrıca tafsilât veririm. Sivas istikametinde hareket ediyorum. Beşinci Fırka Kumandanı Arif Bey vasıtasıyla Amasya’ya cevap veriniz.

Efendiler, itiraf etmeliyim ki bu tarz ve tavırdan pek memnun olmadım. Refet Bey’in benimle olan müşâreket-i ef’âli İstanbul’ca malûm. Bu ef’âli mürevvic olan bir zat onu tebdile ve hem de İngiliz gemisi ile gelince, derhal verilmesi tabii olan hüküm bu zatın İngiliz nokta-i nazarına hâdim olabileceğine dair kendisine itimat edilmiş olmasıdır. Bu hüküm, bir zan mertebesinde olsa dahi, Refet Bey’in kumandayı tevdîde istical etmemesi, hiç olmazsa bizim de nokta-i nazarımızı alması iktiza ederdi.

İtimat edip kumandayı tevdî ettiğine göre de hiç olmazsa bir müddet ondan ayrılmayıp vaziyet ve nokta-i nazarlarımızı tamamen telkin edebilecek kadar beraber çalışması ve kendisini bizimle irtibata koyduktan sonra uzaklaşması makul olurdu, mütâlaasında bulundum. Maahaza, emr-i vâki karşısında bırakılmış olduğuma göre iki noktada teselli aramakla iktifâya mecbur idim. Birincisi, Refet Bey’in telgrafı metnindeki “Salâhattin Bey maksat dahilinde çalışacak” cümlesi, diğeri de Refet Bey’in hiç olmazsa İstanbul’a gitmemiş olması idi.

Bu vaziyet üzerine, “kumandanların İstanbul’a gitmek hususunda en küçük bir gafletlerinin pek pahalı olacağını ve programımızı hüsn-i tatbike devam edeceğimizi” umum kumandanlara bildirmek suretiyle hemen nazar-ı dikkatlerini celp ettim. Refet Bey’e de aynı tarihte (14 Temmuz 335) “Salâhattin Bey’in, kararlarımızı hüsn-i tatbik eyleyeceği buradaki rüfeka nezdinde pek ziyade tahassüsâtı mûcib ve kuvvet-bahş olmuştur” cümlesini de ihtivâ eden bir şifre telgraf keşîde ettirdim.

Salâhattin Bey’in kendisine de aynen şu telgrafı çektirdim:

Refet Bey’edir: Zîrdeki telgrafnâmeyi muvâfık görürseniz Salâhattin Bey’e tevdî ve iblâğ ve inbâ buyurunuz.

Salâhattin Beyefendi’ye: İstanbul’un mahsûr muhîtinden, mübarek sine-i millete gelmeniz ve rüfeka-yı hamiyetiniz saha-i azm-i vatan-perverîsini teşrifiniz büyük bir meserretle karşılandı. Gaye-i mukaddesemizin tahsili uğrunda sebk edecek gayret-i müşterekede Cenâb-ı Hak cümlemizi zafer-yâb eyleyecektir. Gözlerinizden öperim.

Salâhattin Bey hakkında ilk şüphe ve tereddüt yine Salâhattin Bey’in “maksat dahilinde çalışacağını” söyleyerek itimat eden ve hemen kumandayı teslim edip Sivas istikametinde uzaklaşan Refet Bey tarafından izhâr edilmiş oldu.

Refet Bey’in Amasya’dan yazdığı bir telgraf, yalnız Salâhattin Bey hakkında tereddüdü değil, daha birkaç noktaya taalluk eden mütâlaatı da ihtivâ ediyordu. Müsaade buyurursanız aynen arz edeyim:

Mustafa Kemal Paşa Hazretlerine:

Salâhattin Bey’i tanırsınız. Birdenbire ürkmemesi lâzımdır. Evvelâ Kâzım Paşa tebrik vesilesiyle mülâyim ifadelerle kendisiyle muhabereye girişmelidir. Hamit Bey’in azli hakkında henüz bir şey yok. Fakat mahallinde ibkası için teşebbüsâtta bulunuldu. Azlolunursa buralarda kalacağını pek ümit etmiyorum. Mamafih tesir yapıyorum. Benim avdetim için İngilizlerin, hükümeti tazyik edecekleri muhakkak. Ben vaziyete göre icabına tevessül ederek buralarda kalacağım. İngilizlerden ve buradan geçen Amerikalıdan anladığıma göre Kâzım Paşa’nın vaziyeti dahi tehlikelidir. Daima itidâlin gözetilmesini ve vaziyetin iyi idâre edilmesini tekrar tavsiye ederim (Refet).

Bu telgrafnâmede ismi geçen Hamit Bey, Samsun mutasarrıfı bulunuyordu. Hamit Bey, Samsun’a muvâsalatımızın ilk günlerinde, Refet Bey’in, mazideki hukuk ve muârefesi sebebiyle, maksad-ı müşterek dahilinde nihayete kadar bizimle beraber, fedakârane çalışacak evsâfta bir arkadaş olduğuna itimâdı bulunduğu cihetle, bana tavsiye ettiği ve benim Sadaret’e ve hususî olarak Erkân-ı Harbiye-i Umumiye Reisi Cevat Paşa’ya vuku bulan iş’ârâtımla Samsun’a getirebildiğimiz zat idi.

Böyle bir zatın er geç azlolunacağına şüphe var mıydı? Fakat Refet Bey, “mahallinde ibkası için teşebbüsâtta bulunuldu” diyor. Hangi mahalde? Kimlerin nezdinde? Kim teşebbüsâtta bulundu?! Sonra “azlolunursa buralarda kalacağını pek ümit etmiyorum. Mamafih tesir yapıyorum!” diyor, nereye, İstanbul’a mı gidecek, nasıl? Bu zat bugüne kadar bizimle çalışmıyor muydu?

Bu telgrafında Refet Bey, kendisinin avdeti için İngilizlerin hükümeti tazyik edeceklerini muhakkak görüyor ve vaziyete göre icabına tevessül ederek buralarda kalacağını söylüyor. Halbuki vaziyet ma’lûm ve yapılacak şeyi ben kendisine 7 Temmuz 335 tarihli umumî talimatımda bildirdim (Mezkûr talimatın ikinci maddesi). Ondan başka yapılacak şey yoktu.

Refet Bey, İngilizlerden ve buradan geçen Amerikalılardan anlamış ki “Kâzım Paşa’nın da vaziyeti tehlikelidir.” Bu ne demektir? Salâbetlerini en çok muhafaza etmeleri lâzım gelen arkadaşlarım, her halde rahmet okumayacak kimselerin sözlerinden tehlikeler tahayyül etmeleri ve bunu bir kanaatle söylemeleri neye delâlet eder?

Refet Bey, telgrafının sonunda bana da ders veriyor. “Daima itidâlin gözetilmesini” ve “vaziyetin iyi idâre edilmesini tekrar tavsiye ederim” diyor.
Buradaki, itidâl kelimesinden maksadın ne olabileceğinin tefsirini, erbâb-ı iz’âna terk ederim.

Bana iyi idâreyi tavsiye eden zat, bu tavsiyeyi benim verdiğim emir ve talimatı hüsn-i tatbik edip vazifesi başından ayrılmadan evvel yapmış olsaydı, daha samimi hareket etmiş olurdu, zannındayım.

Hamit Bey'in İstanbul Hükûmetince azli

Efendiler, Hamit Bey, 14 Temmuz 335 tarihinde Samsun’dan bana şu kısa telgrafı yazmıştı:

Azlolunduğumu mevsûkan haber aldım. Şu bir iki gün zarfında vürûduna intizâr ediyorum. Müteakiben İstanbul’a gideceğimi arz eylerim.

Refet Bey’in kumandayı terk etmiş olmasından müteessir iken aynı günde mühim bir noktada kendisinden fedakârâne bir vaziyet me’mûl ettiğimiz diğer bir arkadaşın da, sanki tabii şerâit dahilinde bulunuyormuşuz gibi, gayr-i kabil-i tefsir bir zihniyet göstermekte olmasına muttali oluyorum.
Hamit Bey’e 15 Temmuz 335 tarihinde, şöyle bir telgraf yazıldı:

Kardeşim Hamit Bey, sizin yerinize İbrahim Ethem Bey’in tayin olunduğunu haber aldık. Refet’e yazdım ve birleşerek beraberce dahile doğru gelmenizi ricâ ettim. Bilmem hangi mülâhaza-i emniyet, size İstanbul’a gitmek fikrini telkin ediyor. Bundan mâadâ, biz kıymetli arkadaşlarımızı Dersaadet’ten Anadolu’ya çekip çıkarmaya ve bu vechile ciddî vatanperverânı mahrum-ı âmâl etmemeye çalışırken, siz bu hareketinizle, lâakal mahsûr bir muhîte giriyorsunuz. Biz hiç câiz görmedik. Refet’e mülâki olunuz. Ya Sivas civarında birlikte kalırsınız veyahut müreffehen bizim nezdimize gelirsiniz. Cevâb-ı kat’î bekleriz (Vesika: 34).

Beş gün sonra (20 Temmuz 335) Canik Mutasarrıfı Hamit Bey’in Samsun’dan gelen telgrafı şu idi:

Bizans’ın mütezâyid rezaletleri karşısında meyus olan millet, şarktan bir şule-i ümit bekliyor.

Buralara ve buradakilere öyle hayalî şekil ve vücutlar veriyorlar ki acaba bir şey var mı diye ben de şüpheleniyorum. Kayıtsızlığımdan utanıyorum.

Fi’l-hakika uyumuyoruz. Bir şey yapmak istiyoruz. Fakat bu şeyin şekil ve nazariyâtıyla uğraştığımıza, uzun yollar intihap ettiğimize kaniim. Zamanın, hâlin intizâra tahammülü yoktur. Memleketin vaziyeti, dakikadan dakikaya fenalaşıyor. Binâenaleyh efkârımızı telhis, ef’âlimizi tesrî’ iktiza ediyor. Bu hususta, benim hatırıma gelen şudur:

Aynı zamanda her taraftan zât-ı şâhâneye bir telgraf çekelim. On aydan beri gözü önünde, ale’l-ekser kendi arzu ve hevesi dahilinde cereyân eden rezaletler delâletiyle nereye sürüklenmekte olduğunu gören milletin herçi-bâd-âbâd mukadderâtını ele almaya karar verdiğini ihtar ve kırk sekiz saat zarfında, milletin itimâdını hâiz bir kabine teşkil ve meclis-i müessisânın daveti taht-ı karara alınmadığı takdirde, ne kendisini ve ne de hükümetini tanımadığımızı ilâve edelim. Bunda hiçbir müşkil yok, an’anevi boyun kırmaktan müteessir olmayan millet, biz yürüyelim, arkamızdan gelsin, Efendim.

Beş gün evvel, azl olunduğu takdirde İstanbul’a gideceğini arz eden Canik mutasarrıfının bu telgrafını, biraz mütehevvirâne yazılmış olmakla beraber, karar ve faaliyet telkin eder bir mahiyette bulduğunuzu tahmin etmek isterim.

Mutasarrıf Bey, milletin bir şule-i ümit beklediği yerde, acaba bir şey var mı diye şüpheleniyor.

Bizi, ne yapmak istediğini bilmeyen, şekil ve nazariyâtla uğraşan şaşkınlar zannediyor. Efkârı telhis, ef’âli tesrî’ için yapılacak şeyi de söylüyor. Eğer bundan sonra bütün nokta-i nazarlarındaki adem-i isabeti tebârüz ettiren çirkin bir fikri izhâr etmese idi iyi ederdi.

Efendiler, tarih “an’anevî boyun kırmaktan müteessir olmayan millet, biz yürüyelim, arkamızdan gelsin!” fikir ve ictihâdında bulunanların dûçâr oldukları akıbetler ve ukubetlerle doludur. İdare adamlarının, bilhassa millet adamlarının, böyle sakîm ve merdûd zihniyetlere asla kapılmamaları lâzımdır. Hamit Bey bu telgrafında, bizim Refet Bey’le beraber dahile çekilmesi hususundaki iş’ârımıza asla temas etmiyor.

Hamit Bey’in bu telgrafına 21 Temmuz 335 tarihinde verdiğimiz bir cevapta: “İnşallah her şey olacaktır. Yalnız, milletin itimâdını hâiz bir kabine teşkil etmek için evvelâ o kabinenin istinâd edebileceği bir kuvveti vücuda getirmek lâzımdır. O da, vilâyât-ı şarkiye kongresinin ve onu müteakiben de, Sivas umumî kongresinin in’ikadıyla olacaktır” dedik.

Refet Bey'le muhabereler

Efendiler, Üçüncü Kolordu’ya, bu münasebetle Refet ve Salâhattin Beylere tekrar temas etmek icap ediyor. Vesile şudur:

İngilizler, Sivas’a bir tabur göndereceklerini işâa ettiler. Her ihtimale karşı Sivas’a gelen muhtelif istikametler üzerinde, tedâbîr-i askeriye aldırmak lâzım geldi. Bu münasebetle Amasya’da bulunan Beşinci Fırka Kumandanlığı’na, 18 Temmuz 335 tarihinde, verdiğim bir emir metninde, henüz Amasya’da bulunan Refet Bey’e ait de şu cümleler vardı: “Keyfiyet hakkında Refet Bey’in ehemmiyetle nazar-ı dikkati celp olunur. İhtimal ki Refet Bey böyle bir vaziyeti nazar-ı dikkate alarak şimdilik Amasya’da kalmayı da tercih eder.”

Beşinci Fırka Kumandanı’nın 19 Temmuz 335’te verdiği cevapta, câlib-i dikkat şu cümleler vardı: “Salâhattin Bey elân Samsun’dadır. Şimdiye kadar kendisiyle temas edemediğim gibi hiçbir muhabere-i ciddiye ve mühimme cereyân etmemiş olduğundan mîr-i mûmâileyhin fikir ve kanaatinin ne merkezde olduğunu bilemiyorum.”

“Fakat –Refet Bey– icabında İngilizlere mukavemet edecek kadar cür’et gösteremeyeceğini ihsâs etmişti.”

“Refet Bey 18 Temmuz 1919’da Sivas’a hareket etti.” (Vesika: 35).

Bunun üzerine Refet Bey’e şu şifreyi verdirdim:

Refet Bey’edir: Salâhattin Bey’e telgrafımı verdiniz mi? Mûmâileyh arkadaşımızın kanaat-i kat’iyelerinin mutlaka tespit edilmesi ve çünkü tereddüt yahut iki cepheli idâre gibi mûcib-i felâket bir vaziyete hiçbir vechile tahammül ve mümâşât olunmaması bir vecibe-i vataniye olduğundan, bu hususta, evet veya hayır tarzında kendisinden söz alınması ve ona göre bir karar verilmesi elzemdir. Sizin bıraktığınız noktadan başlamak, kendileri için yegâne programdır. Şimdiye kadar hemen bir hafta olduğu halde hiçbir kat’î ma’lumât alınmaması ve İstanbul’dan alınan bir ma’lumâtta mûmâileyh hakkında muhkem bir kanaat gösterilmemesi ve hareketinden evvel Sadık Bey’le hafî bir temas ve hususiyetinden bahis ve şikâyet edilmesi bu telgrafımın yazılmasına sâik tir. Bunu ve bunun avâkıbını bilhassa sizin takdir ve halletmeniz lâzımdır. Zira herhangi bir mahfil-i ahâlide söyleyeceği yanlış ve gaye-i milliyeye mugayir bir tek sözün dahi husûle getireceği tesir-i ma’kûsu ve bunun ihdâs eyleyeceği vaziyeti şimdiden düşünmek kâfidir (Mustafa Kemal).

Yalnız bu telgrafımıza değil, çok şeye cevap olan Refet Bey’in bu telgrafını aynen arz edeceğim:

Mustafa Kemal Paşa Hazretlerine: Telgrafınızı Salâhattin Bey’den ayrıldıktan sonra aldığım için kendine veremedim. Salâhattin Bey’i herkes gibi siz de âlâ tanırsınız. Mütereddid tâbiatlı bir zat. On günden fazla bu mıntıkada kalmamak niyetiyle gelmiş. Az kaldı kumandayı almadan geri kaçacaktı. Kendisini temîn ve tatmîn ederek vazife-i vataniyesini hatırlattım. Memleketini her halde sever ve fakat vakitsiz icrââta gelemez. Aşağı yukarı Vali Reşit Paşa’dan biraz daha iyi. On Üçüncü Kolordu’dan geçen eslihadan ma’lumâttar olduğu gibi bu işin tesviyesi için İstanbul’da dahi çalışmış ve muvaffak olmuş. Buraya intihâbı Cevat Paşa tarafından olmuş. Binâenaleyh maksada muzır olamaz ve hiçbir mahfil-i ahâlide gayeye mugayir tek bir söz söylemez. Bilakis maksat dahilinde ve fakat sâkit bir surette çalışmayı vadetti. Sadık Bey’le münasebeti hakkında verilen ma’lumâta inanamıyorum. Zaten, aldığımız haberi iyi tevsîk ve muayyen bir program tanzim etmeden çalışmak kuvvetlerin ziyâını mûcib oluyor. Şark ahvâli hakkında bana verdiğiniz ma’lumâtta aldığınız mübâlâğalı haberlere kapılmamış olsaydınız, ihtimal ki ben vaziyeti daha iyi idâre eder ve kumandayı terke mecbur kalmazdım. Re’sen karar verecek insanların hakikî vaziyeti bilmeleri lüzumunu siz de takdir buyurursunuz. Binâenaleyh Salâhattin Bey’i maksatsız bir surette ürkütmek ve hayır dedirtmekle ne çıkacak. Zaten o kaçmaya hazır. Yerine acaba kim gelecek. Emirlerinizin kısa ve sarîh olmasını ricâ ederim. Salâhattin Bey hakkındaki telgrafınızı lütfen bir daha okuyunuz. Fırtına ile başlayıp sükûnet ile hitam bulan bu telgraftan, kat’î maksadınızı çıkaramadım. Mamafih birkaç güne kadar Salâhattin Bey Samsun’dan avdet ediyor. Kendisiyle görüşeceğim. Her halde mûmâileyhi muvâfık bir tarzda maksat dahilinde idâre için ittihâz-ı tedâbîr ediyorum.

Samsun’a çıkarılan taburun, buradaki Hintli Müslümanları değiştirmekle beraber, bilhassa Sivas’ta bulunduğunu zannettikleri zât-ı âlilerine karşı bir tehdit maksadıyla çıkarıldığını İngilizlerle temasımda anladım. Beni İstanbul’a gitmeye ikna için Kavak’ta bulunduğum zaman bir İngiliz binbaşısı geldi. İngilizlere gösterdiğim mukavemetten istifade ederek ve fakat zât-ı âlilerini dûçâr-ı zaaf etmek için beni aldırdıklarını açıktan söyledi. Zât-ı âlilerinin diğer mesnedi Kâzım Paşa imiş, binâenaleyh Kâzım Paşa, İngilizlerin ısrarını mûcib olacak zâhirî bir sebep vermemelidir. Ferit Paşa’nın istifası hengâmında Kâzım Paşa’yı vekâlete tayin etmesi İstanbul’dakilerden bir kısmının fena bir maksadı olmadığını gösteriyor. Fakat İngilizlerin ısrarı karşısında bir şey yapamazlar. Kâzım Paşa’nın vekâlete tayini de Salâhattin Bey’in Sadık Bey hesabına buraya gelmediğine delildir.

Benim İstanbul’a celbim için İngilizlerin suret-i resmiyede İstanbul’u tazyik etmeleri pek muhtemeldir. Çünkü benim ile İngilizlerin arasında suret-i resmiyede bir mecra var (!) Bu tazyik artarsa Salâhattin Bey’i müşkil bir vaziyette bırakmamak için izimi kaybedeceğim.

Hamit Bey’in tebdili şâyiası henüz tahakkuk etmedi. Mûmâileyhin mahallinde ibkası için gerek Salâhattin Bey [*] ve gerekse İngilizler İstanbul’a mürâcaat ettiler. Mûmâileyhin tebdili teşebbüsü Dahiliye Nezareti ile kavga etmesi neticesidir. Salâhattin Bey’in yerine, Konya’ya Sedat Bey’in geldiği dahi doğru değildir. Her ne kadar tekmil kumandanların tebdil edileceğini istihbâr ettiğini mûmâileyh yazıyorsa da Kâzım Paşa’nın vekâlete tayini bunun aksini gösteriyor.

Sivas Kongresi hakkında sadaretten doğruca vilâyetlere tebliğ olunan 20 Temmuz 335 tarihli telgrafnâmeyi gördünüz mü? Karahisar’daki Fırka Kumandanı bu kongreye murahhas intihâbı için buralara beyannâme neşretmiş. Bu tarz-ı hareketi muvâfık buluyor musunuz? Alman sulhu ve şarktaki sükûnet, vaziyetin inkişafına intizâren, bizim de ihtiyatkâr bulunmaklığımızı icap ettirmiyor mu? Şahsım hakkında hiçbir endişem olmadığını artık anlamışınızdır. (!) Yalnız, kararsız ve programsız hareketlerle maksadı ihlâl edeceğiz. Ya ihtiyatkâr olalım veyahut hemen işi açığa vuralım. Fakat ikisinden birini yapalım. Sivas Kongresi’nden hâl-i hazırda bir faide ümit ediyor musunuz? Bugünkü vaziyete nazaran bu kongrenin Sivas’ta ve alenî bir tarzda yapılmasını tehlikeli bulmuyor musunuz? Cenup istikametlerinden Sivas’a gelecek bir darbe, bilhassa bu vilâyet ahâlisinin kansızlığı sebebiyle Anadolu’yu ikiye ayırır ve pek tehlikeli olur. Bunun için bu vilâyetin, son zamana kadar adeta bî-taraf görünmesi pek ziyade hâiz-i ehemmiyettir. Bu kongrenin mutlaka akdine lüzum varsa, aldığınız haberlere nazaran murahhasların vürûdu mümkünse, acaba bunun şarkta bir mahalde akdi daha muvâfık olmaz mı?

Sivas ve Amasya şehirleri halkı pek mülevves, kazalarda, köylerde halk bunlara nazaran pek çok iyi. Fimâba’d ona göre tanzim-i mesâi edeceğim.

İstanbul’dan aldığım haberde buradaki harekât-ı milliyenin hiçbir fırka veyahut bir şahsın âmâl-i mahsusasını tatmîn maksadıyla olmayıp, sırf selâmet ve istiklâl-i millinin temîni gayesine ma’tûf olduğu hakkında taraf-ı âlilerinden bir beyannâme neşri suretiyle İngilizlerin teskini tavsiye olunuyor. Buna lüzum görüldüğü halde, ben bunun taraf-ı âlilerinden bir beyannâme şeklinde değil, belki Erzurum Kongresi’nin mukarrerâtına idhâlen neşri muvâfık olacağını zannediyorum.

Ajanslar, Meclis-i Mebusan intihâbâtından bahsediyorlar. Bu hususta ne düşünüyorsunuz? (Refet).

Bu telgrafa verdiğimiz cevâbı da aynen zikretmekle iktifâ edeceğim.

Salâhattin Bey hakkındaki telgrafı bir defa daha okumak üzere aradım. Fakat bulunamıyor. Hatırladığıma göre mîr-i mûmâileyh hakkında bahsolunan hususât İstanbul’dan bildirilmişti. Her alınan haberi arzu edildiği vechile tevsîk, nâdiren müyesser olur. Şark ahvâli hakkında aldığımız ma’lumât, mübâlâğadan ârî olmamakla beraber, bize yanlış bir hatve attırmış değildir kanaatindeyim. Mukarrerâtımızda, yalnız şark hâdisâtının tecelliyâtı esasına istinâdla iktifâ edilmiş değildir. Teşkilât-ı milliyeye vüs’at ve uzviyet vermek, kongrelerle âmâl-i milliyeyi temessül ettirmek, orduyu teşkilât-ı milliyeye müzâhir bulundurmak, maksad-ı millinin zıyâına meydan vermemek için kumanda, silâh mesâilinde, ma’lûm kat’î kararı vermek hususâtında yapıldığından başka türlü ve daha müteenni davranmak, acaba bugünkü semereyi verebilir miydi? Her halde vaziyet-i hâzıra, cümlenin memnuniyetini mûcib derecededir.

Kâzım Paşa’nın vekâlete tayini pek münasip olmuştur. İngilizlerin ısrarını mûcib zâhirî bir sebep vermemeğe çalışıyor. Fakat silâh meselesi ve Trabzon’a ihraca mümânaat keyfiyetinde müsamahakâr davranamayacağımız âşikârdır. Halbuki bu sebepler İngilizlerin elbette hoşuna gitmeyecektir.

İngilizler, benim İstanbul’a celbim hususunda fevkalâde ısrar ve hükümeti son derece tazyik ettiler. Hükümet ve zât-ı şâhâne ile makine başında, günlerce devam eden muhhaberâtta, bu cihet pek âşikâr bildirildi. Bu muhhaberât, mülâkatımızda manzûr-ı âlileri olacaktır. Fakat meslekten istifa edince ısrar hitam buldu. Buna kıyasen zât-ı âliniz hakkında da istifadan sonra büyük ısrar me’mûl etmem. Maahaza aksi takdirde dahi izinizi kaybetmekten ise Salâhattin Bey’in müşkil vaziyete girmesini tercih ederim. Burada Halit Bey hakkında, hükümet ve İngilizler, Kâzım Paşa’ya çok ısrar ettiler. Kâzım Paşa bir şey yapılamayacağını söylemekte ısrar suretiyle elyevm Halit Bey, gayr-i resmî, fırkasına sahip bulunuyor.

Hamit Bey son bir telgrafıyla hepimizden daha serî hareket arzusunu izhâr ediyor. Şimdilik ta’dîl olundu.

Sivas Kongresi hakkındaki telgrafı henüz görmedim. Fi’l-hakika bazı yerlerde müsbet ve bazı yerlerde de menfî ifratkârlık görülüyor. Şüphesiz vaziyete göre müsmir harekâtta bulunabilecek surette ihtiyatkâr hareket tarafdârıyım. Umum için bu kat’î ve sarîh program bugün in’ikada başlayan Erzurum Kongresi müzâkerâtından çıkacaktır. Sivas Kongresi’nden pek çok faide beklerim. Bugün değil, Sivas Kongresi ilk mevzu-i bahis olduğu gün dahi her taraftan ve bilhassa cenuptan bir darbe vürûdunu agleb-i ihtimal gördüğüm ve bu sebeple müdafaa tedâbîri zımnında ricâda bulunduğum der-hatır buyurulur. Maahaza, Erzurum Kongresi’nin devam-ı in’ikadı esnasında, Sivas’a vürûd edecek murahhasların miktarına ve Erzurum Kongresi’nin yapacağı tesirâtla hâdis olacak vaziyete göre daha amelî ve emin bir suret dahi düşünülür.

Tanzim-i mesâi hususundaki nokta-i nazar-ı birâderîleri pek musîbdir. Maahaza şehirlileri de millî his ve tesir altında tutmaktan hâli kalınmayacağını ümit ederim.

Harekât-ı milliyenin gaye ve maksadı, kongre marifetiyle ta’mîm olunacak beyannâmelerle, tasavvur buyurduğunuz vechile neşrolunacaktır.

Meclis-i Mebusan toplanmalıdır. Fakat İstanbul’da değil, Anadolu’da. Bu husus kongrede tezekkür ve bunun üzerine teşebbüs edilecektir. Cümleten gözlerinizden öperiz kardeşim.

*Bi’l-iltizâm şeddeli yazılmıştır.

Erzurumluların yardımları

Efendiler, askerlikten istifamı müteakib, Erzurum halkının bilâ-istisna ve Vilâyât-ı Şarkiye Müdafaa-i Hukuk-ı Milliye Cemiyeti’nin Erzurum şubesinin, hakkımda pek bâriz bir surette gösterdikleri itimat ve samimiyetin bende bıraktığı unutulmaz hatırayı, burada, alenen zikretmeyi bir vecibe addederim.
Cemiyetin Erzurum şubesinden aldığım 10 Temmuz 335 tarihli tezkerede, “cemiyetin başına geçmemi ve heyet-i faâle riyâsetini kabul etmemi teklif ediyorlar ve beraber çalışmak üzere tayin ve tefrîk ettikleri beş zatın isimlerini” bildiriyorlardı.

Bu beş zat; Raif Efendi, mütekaid Binbaşı Süleyman Bey, mütekaid Binbaşı Kâzım Bey, Albayrak gazetesi Müdürü Necati Bey, Dursunbeyzade Cevat Bey idi. Bahsettiğim tezkerede, Rauf Bey’in de heyet-i faâle riyâset-i sâniyeliğine intihap edildiği bildiriliyordu (Vesika: 36).

Bu tarihlerde, Erzurum Şubesi Heyet-i İdaresi Reisi Raif Efendi ve aza Hacı Hafız Efendi, Süleyman Bey, Maksut Bey, Mesut Bey, Necati Bey, Ahmet Bey, Kâzım Bey ve Kâtip Cevat Bey idi.

Erzurum şubesi, İstanbul’daki merkez-i idâre riyâsetlerine îsâle çalıştıkları bir telgrafla, “merkez-i umumî namına beyan-ı rey ve mütâlaa eylemek salâhiyetinin bana verildiğinin telgrafla iş’ârını” da ricâ ettiler (Vesika: 37).

Bundan başka bizim, Erzurum Kongresi’ne girmemizi teshîl için kongreye, Erzurum mümessili olarak intihap edilmiş olan mütekaid Binbaşı Kâzım ve Dursunbeyzade Cevat Beyler mümessillikten istifa ettiler.

Erzurum Kongresi

Efendiler, malûm-ı âlileri olduğu vechile Erzurum Kongresi 335 senesi Temmuz’unun 23. günü, pek mütevazı bir mektep salonunda in’ikad etti. İlk günü, beni riyâsete intihap ettiler. Kongre heyetini, vaziyet ve bir dereceye kadar nokta-i nazar hakkında tenvîr için vuku bulan beyânâtımda:

“Tarih ve hâdisâtın sevkiyle, bi’l-fiil içine düştüğümüz kanlı ve kara tehlikeleri görmeyecek ve bundan müteheyyiç olmayacak hiçbir vatanperverin tasavvur edilemeyeceğine işaret ettim. Mütareke ahkâmına muhâlif olarak yapılan tecâvüz ve işgallerden bahsettim.

Tarihin, bir milletin varlığını ve hakkını hiçbir zaman inkâr edemeyeceğini, binâenaleyh vatanımız, milletimiz aleyhinde verilen hükümlerin muhakkak mahkûm-ı iflâs olduğunu söyledim.

Vatan ve milletin mukaddesâtını tahlîs ve himaye hususunda son sözü söyleyecek ve bunun hükmünü tatbik ettirecek kuvvetin, bütün vatanda bir elektrik şebekesi hâline girmiş olan millî cereyânın ruh-ı celâdeti olduğunu ifade ettim.

Kuvve-i maneviyenin takviyesine medâr olmak üzere de bütün mazlum milletlerin maksad-ı millilerine vâsıl olmak için –içinde bulunduğumuz tarihteki– faaliyetlerine dair mevcut bazı ma’lumâtı hulâsa ettim.

Ve mukadderâta hâkim bir irâde-i milliyenin, ancak Anadolu’dan zuhûr edebileceğini tasrih ettim ve irâde-i milliyeye müstenid bir şûrâ-yı millî tesisini ve kuvvetini irâde-i milliyeden alacak bir hükümetin teşkilini, ilk hedef-i mesâi olarak gösterdim.” (Vesika: 38).$kitap$, 2055) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 5, $kitap$Erzurum Kongresi beyannamesi ve kararları$kitap$, $kitap$Efendiler, Erzurum Kongresi 14 gün devam etti. Muhassala-i mesâisi, tespit ettiği nizamnâme ve bu nizamnâme muhteviyâtını ilân eden beyannâmedeki münderecâttan ibarettir.

Bu nizamnâme ve beyannâme muhteviyâtından, zaman ve muhîtin istilzam ettirdiği birtakım tâlî ve sûrî mütâlaat ve mülâhazât-ı zâide tayy olunarak tetkik olunursa, birtakım esaslı ve şümûllü prensiplere ve kararlara dest-res oluruz.

Müsaade buyurursanız, bu prensiplerin ve kararların bence, daha o zaman nelerden ibaret telâkki edilmiş olduğunu işaret edeyim:

Hudûd-ı milliye dahilinde bulunan bi’l-cümle aksâm-ı vatan bir küldür. Yekdiğerinden infikâk kabul etmez (Beyannâme, madde 6. Nizamnâme, madde 3’ün tafsilâtı. Nizamnâme ve beyannâmenin birinci maddeleri mütâlaa ve tetkik buyurulsun).

Her türlü ecnebi işgal ve müdahalesine karşı ve Osmanlı Hükümeti’nin inhilâli hâlinde millet, müttehiden müdafaa ve mukavemet edecektir (Nizamnâme, madde 2 ve 3, beyannâme, madde 3)

Vatanın ve istiklâlin muhafaza ve temînine hükümet-i merkeziye muktedir olamadığı takdirde, temîn-i maksat için bir hükümet-i muvakkate teşekkül edecektir. Bu hükümet heyeti, millî kongrece intihap olunacaktır. Kongre mün’akid değilse, bu intihâbı Heyet-i Temsiliye yapacaktır (Nizamnâme, madde 4, beyannâme, madde 4).

Kuvâ-yı milliyeyi âmil ve irâde-i milliyeyi hâkim kılmak esastır (Beyannâme, madde 3).

Anâsır-ı Hıristiyaniye’ye hâkimiyet-i siyasiye ve muvazene-i ictimâiyemizi muhil imtiyâz ita olunamaz (Beyannâme, madde 4).

Manda ve himaye kabul olunamaz (Beyannâme, madde 7).

Meclis-i millinin derhal ictimâını ve icrâât-ı hükümetin Meclis’in murakabesine vaz’ını temîn etmek için çalışılacaktır (Beyannâme, madde 8).

Bu prensipler ve bu kararlar muhtelif şekillerde görülmüşlerse de asla mahiyet-i asliyelerini değiştirmeksizin, imkân-ı tatbik bulmuşlardır.

Efendiler, biz kongrede hulâsa ettiğim bu kararları ve bu prensipleri tespite çalışırken, Sadrazam Ferit Paşa da ajanslarla birtakım beyânât neşrediyordu. Bu beyânâta, sadrazamın, milleti jurnali dense sezâdır. 23 Temmuz 335 tarihli ajansla, dünyaya şunu ilân ediyordu: “Anadolu’da iğtişâş zuhûr etti. Kanun-ı Esasî’ye muhâlif olarak Meclis-i Mebusan namı altında ictimâât vuku buluyor. Bu hareketin, memûrîn-i mülkiye ve askeriye tarafından men’i icap eder.”

Buna karşı icap eden tedâbîr alındı ve Meclis-i Mebusan’ın ictimâa daveti talep olundu (Vesika: 39).

Ağustos’un yedinci günü kongre ictimâına hitam verirken, kongre heyetine:

“Esaslı mukarrerât ittihâz olunduğunu ve cihana milletimizin mevcudiyet ve birliğinin gösterildiğini” söyledim ve “tarih, bu kongremizi ender ve büyük bir eser olarak kaydedecektir” dedim (Vesika: 40).

Sözlerimde isabetsizlik olmadığını, zaman ve hâdisâtın isbât etmiş olduğuna kaniim, Efendiler.

Erzurum Kongresi, nizamnâme mûcibince bir Heyet-i Temsiliye teşkil etmişti.

Cemiyetler Kanunu’na tevfîkan ilmühaber itası zımnında, Erzurum vilâyeti makamına verilen 24 Ağustos 335 tarihli beyannâmede, Heyet-i Temsiliye azasının isim ve hüviyetleri, şu suretle mündericti:

(Vesika: 41)

Efendiler, istitrâd kabîlinden şunu arz edeyim ki bu zevât hiçbir vakit bir araya gelip birlikte çalışmış değillerdir. Bunlardan İzzet, Servet ve Hacı Musa Beyler ve Sadullah Efendi hiç gelmemişlerdir, Raif ve Şeyh Fevzi Efendiler, Sivas Kongresi’ne iştirak etmişler ve onu müteakib biri Erzurum’a, diğeri Erzincan’a avdet ederek bir daha iltihak eylememişlerdir. Rauf Bey ve Sivas Kongresi’nde iltihak eden Bekir Sami Bey İstanbul’da Meclis-i Mebusan’a gidinceye kadar, beraber bulunmuşlardır.

Erzurum Kongresi'nde görülen tereddütler

Efendiler, hatıra olarak küçük bir noktaya da işaret etmek isterim. Benim, bu Erzurum Kongresi’ne aza olarak girip girmemekliğim şâyân-ı teemmül görülmüş olduğu gibi, Kongre’ye dahil olduktan sonra da reis olup olmamaklığım üzerinde izhâr-ı tereddüt edenler bulunmuştur. Bu tereddüdü izhâr edenlerden bir kısmının mülâhazatını hüsn-i niyet ve samimiyetlerine atfetmek câiz olduğu halde diğer bazı kimselerin bu hususta tamamen samimiyetten uzak, bilakis maksad-ı mel’anet takip ettiklerine daha o zaman şüphem kalmamıştı. Meselâ, düşman casusu olup her nasılsa Trabzon vilâyeti dahilinde bir yerden kendini kongreye murahhas tayin ettirip gelen Ömer Fevzi Bey ve bunun rüfekası gibi. Bu zatın bi’l-âhire hıyaneti Trabzon’da ve oradan firâr ettikten sonra İstanbul’daki ef’âl ve harekâtıyla sübût bulmuştur.

Kongrenin hitamından iki üç gün evvel diğer bir münakaşa da mevzu-ı bahis olmaya başlamıştı. Bazı samimî arkadaşlarım, benim Heyet-i Temsiliye’ye dahil olarak alenî faaliyetimi mahzurlu görüyorlardı. Mütâlaaları şu noktalarda hulâsa edilebilir: “Millî teşebbüsât ve faaliyetin bütün manasıyla milletten doğduğunu, hakikaten millî olduğunu göstermek lâzımdır. Bu takdirde teşebbüsât daha kuvvetli olur ve kimsenin su-i tefsirine ve bilhassa ecnebilerin menfî düşüncelerine mahal bırakmaz. Fakat tanınmış ve bâ-husûs hükümet-i merkeziyeye ve makam-ı hilâfet ve saltanata karşı asi vaziyete düşmüş, nokta-i hücum teşkil eden benim gibi bir adamın, bütün bu teşebbüsât-ı milliyenin başında bulunduğu görülürse, faaliyetin makasid-i milliyeye müstenid olmaktan ziyade hususî emeller istihsaline ma’tûf telâkki edilmesine imkân olur. Binâenaleyh, Heyet-i Temsiliye, vilâyât ve müstakil sancakların seçeceği zevât olmalıdır. Ancak bu suretle, millî bir kuvvet gösterilebilir.”

Bu mütâlaatta ne dereceye kadar isabet olup olmadığını araştıracak değilim. Yalnız benim de bu mütâlaata muhâlif olan mütâlaatımı istinâd ettirdiğim noktalardan bazısını ta’dâd edeyim: Evvelâ ben, behemehâl kongreye dahil olmalı ve onu idâre etmeli idim. Çünkü, zaman geçirmeksizin, irâde-i milliyenin faaliyete geçirilmesini ve milletin bizzat fiilen ve müsellahan ittihâz-ı tedâbîre başlamasını temîn zaruretine kani idim. Bu esaslı noktaları, takdir ve tespit ettirebilmek için kongrede tenvîr ve irşad ve bizzat idâre suretiyle çalışmamı elzem görüyordum. Nitekim öyle oldu. Erzurum Kongresi’nin, daha evvel izah ettiğim esâsât ve mukarrerâtını, herhangi bir heyet-i temsiliyenin tatbik ettirebileceğine benim emniyetim taalluk etmediğini itiraf ederim. Nitekim zaman ve vakayi beni teyid etmiştir. Bundan başka, daha Amasya’da iken takarrür ve bütün millete vesâit-i mümkine ile tebliğ ettirdiğim Sivas Umumî Kongresi’nin akdini temîn etmek, bütün milleti ve memleketi yalnız bir heyetle temsil etmek, sonra, yalnız vilâyât-ı şarkiyeyi değil, bi’l-cümle aksâm-ı vatanın aynı dikkat ve hassasiyetle müdafaa ve halâsını temîn çarelerini bulmağa çalışmak hususlarını, herhangi bir heyetin temîn edebileceğine kani olmadığımı açıkça ifade etmek zaruretindeyim. Çünkü, bende böyle bir kanaat mevcut olsaydı, benim teşebbüs aldığım güne kadar teşebbüsât ve faaliyette bulunanların netâyic-i mesâiyesine intizâren istifa etmemek yolunu bulurdum. Hükümet, pâdişâh ve hâlifeye karşı isyana lüzum görmezdim. Bilakis, ben de, bazı ikiyüzlü ve iki cepheliler gibi, zâhiren pek mutantan ve müdebdeb olan, o günün ordu müfettişliğini ve yaver-i hazret-i şehriyarî sıfatını muhafazada berdevam kalırdım. Gerçi, benim alenen ortaya atılmamda ve bi’l-umûm millî ve askerî harekâtın başına geçmemde şüphesiz mahzur vardı. Fakat o mahzur, adem-i muvaffakiyet hâlinde herkesten evvel ve herkesten ziyade en büyük ikab ve azaba dûçâr edilmekten başka bir şey olabilir miydi? Halbuki bütün vatanın ve koskoca bir milletin, hayat ve memâtı mevzu-i bahis olurken vatanperverim diyenlerin kendi akıbetlerini düşünmesine mahal var mıdır?

Efendiler ben, bazı rüfekaca serd olunan mütâlaat ve tevehhümâta mutavaat gösterseydim, iki nokta-i nazardan, büyük mahzurlar tevellüd edecekti. Birincisi, mütâlaatımda, mukarrerâtımda ve bütün hüviyetimde isabetsizlik ve zaaf olduğunu itiraf etmek ki bu husus, benim vicdanen deruhde ettiğim vazife nokta-i nazarından gayr-i kabil-i telâfi bir hata olurdu.

Efendiler, tarih gayr-i kabil-i itiraz bir surette isbât etmiştir ki büyük meselelerde muvaffakiyet için kabiliyet ve kudret-i lâ-yetezelzel bir reisin vücûdu elzemdir. Bütün ricâl-i devletin nâ-ümidî ve acz içinde... bütün milletin başsız olarak zulmetler içinde kaldığı bir sırada, her vatanperverim diyen bin bir çeşit zatın, bin bir suret-i hareket ve ictihâd gösterdiği hengâmelerde istişarelerle, birçok hatırlara ve nüfûzlara mahkûmiyet lüzumuna kanaatle, sâlim ve esaslı ve bilhassa şedîd yürümek ve en nihayet çok müşkil olan hedefe vâsıl olmak mümkün müdür? Tarihte bu tarzda mazhariyete nâil olmuş bir heyet-i ictimâiye irâe olunabilir mi? İkincisi, Efendiler, millet, memleket, siyaset ve ordu idâreleriyle hiçbir alâka ve münasebetleri ve bu hususta liyakatleri görülmemiş ve tecrübe edilmemiş gelişigüzel zevâttan, bi’l-farz Erzincanlı bir Nakşî şeyhi ve Mutkili bir aşiret reisi gibi zavallılardan da teşkili ihtimalden hariç olmayan herhangi bir heyet-i temsiliyeye, mevzu-i bahis olan vaziyet ve vazife bırakılabilir miydi? Ve bırakıldığı takdirde, memleket ve milleti kurtaracağız, dediğimiz zaman, milleti ve kendimizi iğfal etmiş olmak gibi bir hata irtikâb etmeyecek miydik? Bu mahiyette bir heyete perde arkasından yardım edilebileceği mevzu-i bahis olsa da, bu tarz, şâyân-ı emniyet telâkki edilebilir miydi?

Bu söylediklerimin, o günlerde değilse bile artık bugün cihanca, gayr-i kabil-i red hakayıktan görüldüğüne asla şüphe yoktur. Mamafih ben, bu söylediklerimi geçmiş günlere ait bazı hatırat ve vesâik ile de burada teyid etmeyi, nesl-i âtinin ictimâî ve siyasî ahlâkiyâtı nokta-i nazarından bir vazife addederim.

Bu dakikaya kadar olduğu gibi bundan sonra da temas edeceğim vakayi münasebetiyle, bu husus kendiliğinden tavazzuha başlayacaktır.

Efendiler, Erzurum Kongresi’nin hitamında, Ferit Paşa’dan sonra Harbiye Nezareti’ne yeni geldiği anlaşılan bir Nazım Paşa imzasıyla 15. Kolordu Kumandanlığı’na 30 Temmuz tarihli şöyle bir emir geldi:

Mustafa Kemal Paşa ile Refet Bey’in mukarrerât-ı hükümete muhâlif ef’âl ve harekâtlarından dolayı hemen derdestleriyle Dersaadet’e i’zâmları Bâbıâli’ce bi’t-tensîb mahallî memûrînine evâmir-i lâzime verildiğinden kolorduca ciddî muâvenette bulunulması ve neticesinden ma’lumât itası ricâ olunur.

Bu emre, Kolordu Kumandanlığı tarafından lâyık olduğu vechile cevap verildi ve bu cevâbı diğer kumandanlara da aynen verdirerek nazar-ı dikkatlerini celp ettirdim.

Kongre beyannâmesi, dahilde her tarafa ve ecnebi mümessillerine muhtelif vasıtalarla iblâğ olundu. Nizamnâme de kumandanlara ve sâir şâyân-ı itimat olan makamâta kısım kısım şifre ile verilerek mahallerince tab’ ve teksîr ve neşrinin temînine çalışıldı. Bu husus, bi’t-tabi günlerce devam etti. Bu münasebetle Sivas’ta Üçüncü Kolordu Kumandanı Salâhattin Bey’den, 22 Ağustos 35 tarihli aldığım bir telgrafnâmede, “nizamnâmenin, ikinci ve dördüncü maddelerinin intişarını mahzurlu mülâhaza ettiği, bir kere daha tetkiki lüzumu” bildiriliyordu (Vesika: 42).

İkinci madde — Müttehiden müdafaa ve mukavemet esasının kabul edildiğine;

Dördüncü madde — İdâre-i muvakkate teşekkül edebileceğine dair olan maddelerdir.

Karakol Cemiyeti

Biz Erzurum’da, Kongre mukarrerâtının her tarafça anlaşılmasına ve müttehiden tatbikatını temîn esbâbına tevessül ederken, “Karakol Cemiyeti’nin Teşkilât-ı Umumiye Nizamnâmesi” ve “Karakol Cemiyeti Vezâif-i Umumiye Talimatnâmesi” diye matbû birtakım evrakın, bütün orduya, kumandan, zâbit herkese tevzi olunduğundan haberdâr edildik.

Bu talimatnâmeyi okuyan, bana en yakın kumandanlar dahi bu teşebbüsü şahsıma atfederek birçok şüphe ve tereddütlere düşmüşler. Benim bir taraftan kongrelerle alenî ve millî müşterek mesâide bulunurken, bir taraftan da esrarengiz ve müthiş bir komite teşkiliyle iştigal etmekte olduğum zehâbına düşmüşler. Fi’l-hakika bu teşkilât ve teşebbüsâtın fâilleri ki İstanbul’da bulunuyorlarmış, teşebbüslerini benim nam ve hesabıma yapmakta imişler.
Karakol Cemiyeti’nin Teşkilât-ı Umumiye Nizamnâmesi’ne göre, merkez-i umumî azaları ve adetleri ve mahal ve tarz-ı ictimâları, suret-i intihap ve tavzîfleri suret-i mutlakada hafî ve mektûm tutulur.

Bir de en ufak ifşaat veya Karakol Cemiyeti’ne hatar ve tehlike ve hatta tehlikeyi dâi bir şüphe getiren, derhal idam olunur.

Vezâif-i Umumiye Talimatnâmesi’nde de “bir millî ordudan” bahsolunuyor ve “bu ordunun başkumandanı ve büyük erkân-ı harbiyesi, ordu ve kolordu ve fırka kumandanları ve erkân-ı harbiyeleri müntehap ve mansûb olup mektûm ve hafî tutulur. Bunlar, vazifelerini suret-i mahremânede, hafiyen ifa ederler” sarahati okunur.

Efendiler, derhal kumandanları ikaz ve bu nizamnâme ve talimatnâme ahkâmını asla mevki-i tatbike koymamaları lâzım geldiğini ve teşebbüsün menbaını tahkik etmekte olduğumu bildirdim.

Sivas’a muvâsalatımdan sonra, oraya gelen Kara Vasıf Bey’ den anladım ki bu işi yapan kendisi ve bazı rüfekası imiş.

Her halde, bu tarz-ı hareket doğru değildi. Herkesi idam ile tehdit ederek mechûl bir merkeze, mechûl bir başkumandana, mechûl birtakım kumandanlara itaate mecbur kılmaya kalkışmak, çok hatar-nâk idi. Fi’l-hakika derhal bütün ordu mensuplarında yekdiğere karşı bir adem-i emniyet ve tevahhuş başladı. Meselâ herhangi bir kolordu kumandanının, benim kumanda etmekte olduğum kolordunun acaba mektûm ve hafî kumandanı kimdir? Bu gizli kumandan, acaba ne vakit ve nasıl kumandaya vaz’-ı yed edecek? Ve acaba bana ne muamele yapacak? Gibi bi-hakkın bir takım tevehhümâta kapılması müsteb’ad değildi.

Sivas’ta Kara Vasıf Bey’e, gizli merkezin, gizli başkumandanın ve gizli büyük erkân-ı harbiyenin kimler olduğunu sorduğum zaman, hepsi siz ve arkadaşlarınızdır cevâbını vermişti. Bu büsbütün istiğrâbımı mûcib olmuştu. Bu cevap, elbette makul ve mantıkî olamazdı. Çünkü bana, asla böyle bir tertip ve teşkilden kimse bahsetmiş ve muvafakatimi almış değildi.

Bu cemiyetin bi’l-âhire, hassaten İstanbul’da muhafaza-i unvan ederek idâme-i faaliyete çalışmış olduğu anlaşıldıktan sonra, teşkilinde ve buna dair bi’z-zarure bize verilmiş olan ma’lumâtta samimiyet bulunabileceği iddia olunamaz.

Avrupa'dan bir şey beceremeden dönen Ferit Paşa'ya çektiğim şifre

İstanbul hükümetini, teşebbüsât-ı milliyeye mümânaattan sarf-ı nazar ettirmek, muvaffakiyet için sür’at ve sühûleti mûcib olacağından mühimdi. Bu mülâhaza ile Ferit Paşa’nın bi’t-tabi hiçbir şeye muvaffak olamayarak, adeta muhakkar bir surette İstanbul’a avdetinden istifade ederek, kendisine 16 Ağustos 335 tarihinde bir şifre telgraf yazdım. Bu telgrafta başlıca şu cümleler vardı:

Mösyö Clemenceau’nun zât-ı fahamet-penâhîlerine olan mufassal cevapnâmeleri, ahîren mütâlaa-güzar-ı çâkerânem olduktan sonra, Dersaadet’e nasıl bir hamûle-i ye’s ü âlâm ile muâvedet buyurduklarını takdir ediyorum ……….. ……………………….. ……………………………………………………… …………………………………………………………………………………………………. ………………………………. taksim ve imhâ kanaatini bu kadar bâriz ve haysiyet-şiken gösteren bir ifade karşısında titremeyecek ferd-i hassas tasavvur edemem. Cenâb-ı Hakk’a binlerce hamd ü sena edelim ki milletimiz ruhundaki azm ü celâdetle tarihî hayat ve mevcudiyetini ne tevekküle ne de böyle cellâdâne hükümlere hiçbir zaman kurban etmeyecektir.

Şimdi pek eminim ki zât-ı fahamet-penâhîleri, bugünkü vaziyet-i umumiyeyi ve menâfi-i sahiha-i devlet ve milleti üç ay evvelki nazarlarla görmüyorlar.
Dokuz aydan beri iş başına gelen kabinelerin daima, biribirinden fazla zaafa uğraması ve nihayet maalesef artık meflûc bir menzeleye inmesi haysiyet-i âliye-i milliye karşısında cidden pek hazin oluyor. Muhakkaktır ki vatan ve millet mukadderâtı için dahilen ve haricen mesmû ve sahib-i kelâm olmak mutlaka irâde-i milliyeye istinâd ile meşrûttur.

Hakk-ı hayat ve istiklâli için çalışan milletin maksadındaki nezahet ve ciddiyete mukabil hükümet-i merkeziye hasım vaziyet almak cihetini iltizâm ediyor. Bu tarz-ı hareket bi’t-tabi mûcib-i esef-i azîmdir. Milleti, hükümet-i merkeziyeye karşı arzu edilmeyen hareketlere sâik olabilecek mahiyettedir. Gayet samimî arz edeyim ki, millet, her türlü irâdesini ikaa muktedirdir. Teşebbüsâtının önüne geçebilecek hiçbir kuvvet mevcut değildir. Hükümet-i merkeziyenin menfî teşebbüsâtı hiçbir tarafta ve hiçbir kimse tarafından cây-i tatbik bulamamaya mahkûmdur. Millet, çizdiği program dairesinde gayet kat’î ve sarîh hatvelerle maksadına yürümektedir. Hükümet-i merkeziyenin şimdiye kadar olan mümânaatkâr teşebbüslerinin hiçbir tarafta hiçbir tesir yapamamakta olmasıyla hakikat-i vaziyetin takdir buyurulmuş olacağına şüphe yoktur.

İngilizlerin irâe eyledikleri tarîkte çare-i halâs aramak dahi abestir ve bi’n-netice mûcib-i hüsrandır. Maahaza, İngilizler dahi en nihayet kuvvetin millette olduğunu takdir ederek hiçbir istinâdı olmayan ve millet namına hiçbir taahhütte bulunamayan ve bulunsa bile milletçe mutâ’ olamayacak olan bir heyet-i hükümetle neticeli bir işe girişmek mümkün olamayacağına kani olmuşlardır.
………………………………………………………………………………………………………………………………………………………………………………………………………

Bütün temenniler şu merkezdedir ki hükümet, meşrû’ olan cereyân-ı milliye karşı mümânaatkârlıktan feragatle Kuvâ-yı Milliye’ye istinâd ve her türlü teşebbüsâtında âmâl-i milliyeyi rehber ittihâz eylesin.
Bunun için de mevcudiyet ve irâde-i milliyeyi temsil edecek olan Meclis-i Mebusan’ın en kısa bir zamanda in’ikadını temîn eylesin!

……………………………………………………………………………………………………………

Sivas Kongresi hazırlıkları

Efendiler, Sivas’ta in’ikadını temîne çalıştığımız kongreye her taraftan murahhas intihap ettirmek ve onların Sivas’a gelmelerini temîn etmek için daha Amasya’da başlamış olan mesâi ve muhâberât elân devam ediyordu. Bütün kumandanlar ve her tarafta birçok erbâb-ı hamiyet fevkalâde sarf-ı himmet ediyorlardı. Fakat yine her tarafta menfî ve aleyhdârâne propagandalar ve bilhassa hükümet-i merkeziyenin mâni tedâbîri, işi müşkilleştiriyordu.

Bazı yerlerden hem murahhas intihap etmiyorlar ve hem de kuvve-i maneviyeyi kesredecek ve herkesi nâ-ümidîye sevk eyleyecek cevaplar veriyorlardı. Meselâ, Yirminci Kolordu Kumandanı namına Erkân-ı Harbiye Reisi Ömer Halis Bey’in İstanbul’dan alınan ma’lumâtı muhtevi 9 Ağustos 335 tarihli şifresinde şu maddeler, nazar-ı dikkati câlib görüldü:

“1– Dersaadet murahhas göndermiyor. Oradaki icrââtı tasvip etmekle beraber cür’etkâr bir vaziyete girmeyi arzu etmiyor.

2– Dersaadet’ten murahhas göndermek imkân haricindedir. Teklif olunan zevât, orada müsmir, muvaffakiyetli iş göreceklerine emin olmadıklarından dolayı, beyhude masârif etmemek ve meşâkk-ı seferiyeye ma’rûz kalmamak için hareket etmiyorlar. (Malûmdur ki bazı zevâtı hususî mektupla da davet etmiştik.)”.

Biz, her taraftan murahhas intihap ve i’zâm ettirmek hususunda tesâdüf edilen müşkilâtı bertaraf etmeğe çalışırken diğer taraftan, en emin olmak üzere Kongre’ye mahall-i in’ikad intihap ettiğimiz Sivas’ta da bir telâş ve heyecan başladı.

Efendiler, burada bi’l-münâsebe arz edeyim ki ben Sivas’ı hakikaten min külli’l-vücûh emin addetmiş olmakla beraber, daha Amasya’da iken, Sivas’a gelen bütün yollar üzerinde uzaktan ve yakından icap eden tedâbîr ve tertibât-ı askeriyeyi aldırmayı da muvâfık-ı ihtiyat bulmuştum.$kitap$, 1647) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 6, $kitap$Sivas valisinin endişeleri$kitap$, $kitap$Sivas’ın heyecanına şu suretle ıttılâ hâsıl oldu. 20 Ağustos günü öğleyin, Sivas Valisi Reşit Paşa tarafından telgraf başına davet olunduğum zaman Paşa’nın uzun bir telgrafı veriliyordu. O telgraf budur:

Evvelâ tasdiimden dolayı aff-ı âlilerini ricâ ve afiyet-i devletlerini istifsâr ederim. Maksad-ı tasdiimi ber-vech-i âti arz ve izah ediyorum efendim. Zâhiren Fransızlara ait müessesâtı tesellüm etmek, hakikatte buraların ahvâli hakkında tetkikatta bulunmak üzere, Cizvit papazlarıyla beraber İstanbul’dan evvelki gün Sivas’a gelerek makam-ı vilâyeti ziyaret eden Fransız zâbitlerine iâde-i ziyaret için dün sabah yanlarına gitmiştim. Ziyaret ve mülâkatın hitamında orada hazır bulunan Fransız binbaşılarından Jandarma Müfettişi Mösyö Brunot biraz hususî görüşmek arzusunu izhâr ederek, bendenizi diğer bir odaya aldı. Söylediği sözleri aynen naklediyorum:

Mustafa Kemal Paşa ile Kongre Heyeti’nin Sivas’a gelip burada da bir kongre yapacaklarını işittim. Bunu İstanbul’dan gelen Fransız zâbitleri söylediler. Sizinle bu kadar samimî görüşür ve şahsınıza karşı pek ziyade hürmetler beslerken bu meseleyi benden ketm etmenize çok müteessir oldum, dedi. Bendeniz de lâzım gelen cevâbı vererek kendisini iknaa çalıştımsa da son söz olarak “eğer Mustafa Kemal Paşa Sivas’a gelir ve burada kongre akdine teşebbüs olunursa, beş on gün zarfında buraların taht-ı işgale alınması mukarrer olduğuna suret-i katiyede vâkıfım. Sizin şahsınıza karşı beslediğim hiss-i hürmet icâbatı olarak bunu haber veriyorum. İnanmazsanız, emr-i vâki hâlini aldığında kanaat edersiniz. Ol vakit vatanınızın bâis-i felâketi olanlar meyânına siz de girmiş olursunuz” sözlerini sarf etti. Dahiliye Nezareti’nden dün aldığım şifreli telgraf da başka şekilde yazılmakla beraber aynı kanaati verecek zeminde idi. Yeni gelen Fransız zâbitlerinden biri de dün Kolordu Kumandanı ile uzun uzadıya görüşerek kongre hakkında Kumandan Beyefendi’nin fikrini anlamağa çalıştığı gibi bu sabah da Mösyö Brunot bendenize gelerek saat alafranga 3.00’te diğer Fransız zâbitleriyle beraber kongre hakkında görüşüleceğini ve fakat kendisinin aradaki samimiyete binâen daha evvel ayrıca görüşmek istediğini beyan etti. Bir müddet konuşulduktan sonra netice itibarıyla şunu da söyledi. “Ben dünden beri bu mesele üzerine pek çok imal-i fikir ettim. Nihayet şuna karar verdim ki eğer Mustafa Kemal Paşa ile Kongre Heyeti Sivas Kongresi’nde İtilâf Devletleri aleyhine tahrikâtta bulunmazlar ve onlar hakkında mütecâvizâne lisan kullanmazlarsa, kongrenin in’ikadında hiçbir mahzur yoktur. Bizzat ben Ceneral Frachet d’Esperey’e yazar, Mustafa Kemal Paşa hakkındaki tevkif emrini geri aldırır ve kongrenin in’ikadına muhalefet olunmaması hakkında Dahiliye Nezareti’nden size emir verdiririm. Fakat şu şartla ki siz de benden hiçbir hususu ketm etmeyeceksiniz ve samimî dostluğumuzdan dolayı daima yekdiğerimize karşı açık bir lisan kullanacağız. Yalnız kongrenin tarih-i in’ikadını öğrenmek lâzımdır” dedi. Bendeniz de kendisine bu bâbda kat’î bir şey bilmediğimi ve öğrendiğimde kendisini haberdâr edeceğimi ve aradaki dostluğa binâen hiçbir şeyi ketm eylemeyeceğimi söyledim. Binbaşının işgal meselesinde dünkü katiyet-i ifadesine rağmen bugünkü mülâyemeti sebebini nazar-ı âli-i dakika-danîlerine arz etmeyi vecibeden ve bu bâbda tafsilât-ı zevâidden addederim. Ayânen anlaşılıyor ki bunların fikri, kongreyi Sivas’ta toplatmağa muvâfık görünerek kongre heyet-i kirâmıyla sizi burada ictimâ ettirmek ve el altından tedârikâtta bulunarak cümle ihvânı ele geçirmekten ve aynı zamanda işgal meselesini de emr-i vâki hâline koymaktan ibarettir. Dün akşam Dahiliye Nezareti’nden aldığım şifre bir telgraf da başka şekilde yazılmış olmakla beraber hemen aynı zeminde idi. İşte bendeniz her hakikati mektûm tutulmak istirhamıyla efendimize arz ediyorum. Bundan sonra hatt-ı hareketin tayini size aittir. Entrikalı bir tehlikenin bu kadar mütekarrib ve adeta el ile tutulacak derecede mer’î olduğunu bilip dururken keyfiyetten zât-ı âlilerini haberdâr etmemeyi ve binâenaleyh Sivas’ta kongre akdinden sarf-ı nazar edilmesini arz eylememeyi vicdanıma sığdıramadım. İşte bunun için zât-ı devletlerinden ve orada bulunan diğer ihvân-ı kirâmdan pek ziyade ricâ ederim ki ikinci bir kongrenin behemehâl akdine lüzum-ı kat’î yoksa vazgeçilsin. Var ise, dört taraftan işgali pek kolay olan Sivas’ın merkez-i ictimâ olmasından sarf-ı nazarla, işgal ihtimali pek baîd olan Erzurum’da veyahut tensîb buyurulursa Erzincan’da in’ikadı esbâbına tevessül buyurulmasını selâmet-i memleket namına istirham ederim. Kolordu Kumandanı Salâhattin Beyefendi de bu bâbdaki nokta-i nazarlarını ayrıca Kâzım Paşa Hazretleri vasıtasıyla size yazacaklardır. Şimdi yanımda bulunan Sivas Mebus-ı Sâbıkı Rasim Bey de Erzurum Mebus-ı Sâbıkı Hoca Raif Efendi Hazretlerine bu bâbdaki ma’lumât ve mütâlaasını hâvî bir telgraf tevdî edecektir. bi’t-tabi mütâlaa buyurduktan sonra Hoca Raif Efendi Hazretlerinin Ilıca’dan avdetinde kendilerine lütfen yollarsınız. İşte efendim vaziyet bu merkezdedir. Hamiyet-i müsellemenize karşı fazla tasdî’den hazer eder ve emr-i cevâbînize intizâr eylerim efendim. İşte Rasim Bey’in telgrafı.

Bu telgrafa orada verdiğim cevâbı aynen arz edeceğim. Ertesi gün Heyet-i Temsiliye namına da aynı mealde, uzun bir telgrafla teskin ve tatmîne çalışıldı (Vesika: 43). Ayrıca Kadı Hasbi Efendi’ye de bi’l-vasıta bir telgraf verildi (Vesika: 44). Kolordu Kumandanı’na da icabı gibi yazıldı (Vesika: 45). Rasim Bey’e de müsterih olması için bizzat yazdım (Vesika: 46).

İta buyurduğunuz ma’lumâta ve mütâlaat-ı samilerine hassaten arz-ı teşekkür ederim. Mösyö Brunot ve rüfekasının makam-ı tehdidde vuku bulan ifadelerini tamamen blöf olarak telâkki ederim. Sivas Kongresi’nin in’ikadi yeni bir mesele olmayıp aylarca mukaddem dünyaca ma’lûm olmuş bir teşebbüstür. Gariptir ki İstanbul’da bulunan salâhiyettar Fransız ricâl-i siyasiyesinin de âcizlerine gönderdikleri haberler, Anadolu’da millet tarafından vuku bulmakta olan teşebbüsâtın pek muhik ve meşrû’ olduğu ve milletimizin mutalebâtı kendilerine sarîh olarak iblâğ edildiği takdirde hüsn-i kabul ve tatbikini deruhde edeceklerine dair şimdiden tahrirî temînat vermeye hazır oldukları merkezindedir. Mösyö Brunot’nun ikinci mülâkatta tebdil-i lisan ve kesb-i mülâyemet eylemesi, âcizlerini kazanmak cihetine ma’tûf olmaktan müsteb’ad değildir. Fransızlar tarafından Binbaşı Brunot’nun dediği gibi beş on günde Sivas’ın işgali o kadar kolay bir şey değildir. Hâtır-ı devletinizde olsa gerektir ki İngilizler bu husustaki tehdidâtında daha ileri giderek Batum’daki askerlerinin Samsun’a ihracına karar verdiler ve hatta mahzâ bendenizi tehdit için bir tabur dahi çıkardılar. Fakat bu teşebbüse karşı, milletin kavî bir azm-i iman ve ateş ile mukabele edeceği hakikati kendilerince tahakkuk ettikten sonra hem kararlarından sarf-ı nazar etmeye ve hem de Samsun’a çıkarmış oldukları askerleriyle beraber orada bulunan taburu nakletmeğe mecbur olmuşlardır. Sivas Kongresi’nde mevzu-i bahis olacak hususât, Erzurum Kongresi Beyannâmesi muhteviyâtından suhûletle istidlâl olunacağına nazaran Kongre’de İtilâf Devletleri aleyhinde tahrikâtta bulunmak gibi maksatlar kat’iyen mevcut değildir. Burada şunu da arz edeyim ki bendeniz ne Fransızların ve ne de herhangi bir devlet-i ecnebiyenin sahâbetine tenezzül eden şahsiyetlerden değilim. Benim için en büyük nokta-i sıyânet ve menba-ı şefaat milletimin sinesidir. Kongrenin lüzum ve zaman ve mahall-i in’ikadı hakkında müessir olmak, bendenizin şahsî hükmümün pek ziyade fevkinde hâiz-i tesir olan millet kararına taalluk eder bir keyfiyettir. Yalnız tahmin buyurulduğu gibi Fransızların, kongre heyetinin Sivas’ta toplanmasına mürevvic görünerek ve ba’dehu heyeti ele geçirmeğe imkân bulması, âcizlerince pek baîd tevehhümâttandır. Bütün bu ma’rûzâtımı aynen Mösyö Brunot’ya söylemenizde de hiçbir mahzur görmüyorum ve bu münasebetle Mösyö Brunot ve rüfekasına, milletimizin muhafaza-i hukuk ve müdafaa-i istiklâl için Erzurum Kongresi Beyannamesi’yle bütün cihana olduğu gibi kendilerinin İstanbul’daki mümessil-i siyasilerine de iblâğ eylemiş olduğu mukarrerât-ı esasiyeyi tatbikte hiçbir suret ve sebeple dûçâr-ı tereddüt olmasına imkân bulunmadığı bildirilmiş olur. Mösyö Brunot bilmelidir ki Fransızların Sivas’ı işgale karar vermeleri kendilerine pek pahalıya mal olabilecek yeni kuvvetlerle ve çok paralarla yeni bir harbe karar vermelerine mütevakkıftır. Böyle bir kararın, Jandarma Binbaşısı Mösyö Brunot ve rüfekası arasında tezekkür edilse bile, Fransız milletince matâ’ olabileceğine ihtimal verilemez.

Mebus Rasim Bey’in Raif Efendi Hazretlerine olan telgrafnâmesini okudum. Korkmaya mahal olmadığının kendilerine lütfen iblâğını ricâ ederim.

Gerek âcizlerine ita buyurmuş olduğunuz ma’lumât ve mütâ laatı ve gerek Rasim Bey’in telgrafnâmesini Heyet-i Temsiliye’ ye aynen takdim edeceğim. Binâenaleyh Sivas Kongresi hakkındaki karar-ı kat’î ancak Heyet-i Temsiliye’nin müzâkerâtı neticesinde taayyün edecektir. bi’t-tabi takarrür edecek suret zât-ı samilerine arz olunacaktır. Yalnız bugün için istirhamım, Brunot’nun tehdidâtının halka işâasıyla kuvve-i maneviyenin kesrine mümânaat buyurulmasıdır. İhtirâmât-ı mahsusamın kabulünü ve Salâhattin ve Refet Beyefendilere selâmımın tebliğini istirham ederim muhterem Paşa Hazretleri.

Bendeniz anlayabildiğim kadarını efendimize arz etmekle vazife-i vicdaniyemi ifa etmiş oluyorum. İstanbul’daki Fransız ricâlinin nokta-i nazarlarını ve zât-ı devletlerine karşı olan taahhütlerinin ne dereceye kadar şâyân-ı itimat olduğunu kestirememekte mazurum. Hamiyet-i müsellemelerine nazaran vatanın selâmeti mevzu-i bahis olduğuna göre iyice düşünerek lâzım gelen hatt-ı hareketin tayini, efendimizle kongre heyet-i kirâmından orada bulunan zevât-ı muhteremeye aittir. Emirlerinizi ifa edeceğimi arz ile ihtirâmât-ı mahsusamı takdim ederim Efendim.

Efendiler, Diyarbekir ve Bitlis havalisinde efkârı tenvîr maksadıyla, oralarda ordu kumandanı olarak bulunduğum sıralarda kısmen şahsen tanıdığım bir takım rüesâya hususî mektuplar yazdım ve Van, Beyazıt civarlarında bulunan bazı aşâir rüesâsıyla da temas ve irtibatlar temîn ettim (Vesika: 47, 48, 49, 50, 51, 52, 53).

Nihayet, Efendiler, Ağustos içinde her taraftan birtakım murahhasların Sivas’a müteveccihen hareket eyledikleri ve kısmen Sivas’a muvâsalat etmeye de başladıkları anlaşıldı. Sivas’a muvâsalat eden murahhaslar tarafından Sivas’a ne vakit hareket edeceğimiz istifsâr olunmağa başlandı.

Erzurum'u terk lüzumu

Artık, Erzurum’u terk etmek lâzım geliyordu. Fakat şimdiye kadar verdiğim ma’lumâttan müstebân olmuştur ki Sivas Kongresi, şark ve garp vilâyetlerinin ve Trakya’nın, yani bütün memleketin ittihâdını temîn gayesine ma’tûf idi. Bu sebeple şark vilâyetlerinin bu kongrede murahhasları bulunmak icap ederdi. Bu vilâyetlerden, Sivas Kongresi için murahhaslar intihap ettirmeye kalkışmak gayr-i amelî bir fikirdi. Erzurum Kongresi’ni akdeden murahhasların Sivas’a tahriklerine kalkışmanın da mümkün olamayacağı anlaşılıyordu. Zaten Vilâyât-ı Şarkiye Müdafaa-i Hukuk’u namına mahallerinden salâhiyet almış olan bu murahhasların daha umumî bir gayeye müteallik salâhiyetleri de yok idi. Aynı nokta-i nazardan, Erzurum Kongresi’nin Sivas Kongresi’ne vilâyât-ı şarkiye namına bir heyet-i murahhasa göndermeye salâhiyeti olamayacağı da meydanda idi.

Yeniden murahhas intihap ettirmeye kalkışmak ne kadar gayr-i amelî idiyse, birtakım nazariyât çerçevesi içinde, sıkışıp kalmak dahi o kadar gayr-i amelî idi.

En basit ve amelî çare, Vilâyât-ı Şarkiye Müdafaa-i Hukuk Cemiyeti Heyet-i Temsiliyesi’ni Sivas’a götürüp kongreye idhâl etmekten ibaret idi.

Azadan, Mutki Aşiret Reisi’nin, Mutki dağlarından çıkmaktan mütevahhiş olduğunu bizzat bilirdim. Siirt Mebusu Sadullah Bey ortada yok.

Servet ve İzzet Beyler, kongre biter bitmez birer mazeretle Trabzon’a gitmiş bulunuyorlar.

Erzurum’da Rauf Bey ve Raif Efendi var. Raif Efendi de beyan-ı mazeret ediyor.

Yolumuzda, Erzincan’da Şeyh Fevzi Efendi’yi bulabileceğiz.

Servet ve İzzet Beyleri davet ettim, gelmediler. Raif Efendi’ye bize refakat etmesi için ricâ ettik, kabul etti.

Nihayet, Heyet-i Temsiliye azası olarak, Erzurum’dan üç kişi, Erzincan’dan bir kişi ve Sivas’ta bulduğumuz Bekir Sami Bey’le beş kişi olduk ve Sivas Kongresi’ni vücuda getiren murahhasların vesikalarını tetkik lüzumu hissolunduğu zaman ben, orada şöyle bir vesika yazdım ve altını Heyet-i Temsiliye mührüyle mühürledim.

“Heyet-i Temsiliye’den:

Mustafa Kemal Paşa

Rauf Bey

Ulemadan Raif Efendi

Şeyh Fevzi Efendi

Bekir Sami Bey

Ber-vech-i bâlâ esâmisi ma’rûz zevât, Şarkî Anadolu namına Sivas Kongresi’nde bulunmak üzere Erzurum Kongresi’nce memur edilmiştir. (Mühür)”

Efendiler, Erzurum’u terk ettiğimiz tarih 29 Ağustos 335’tir.

Sivas yolunda

Amasya’dan, Erzurum’a gelirken, Sivas’ta küçük bir hikâyeye zemin olan vaka hatırlarınızdadır. Gariptir ki, Erzurum’dan Sivas’a giderken de buna mümâsil küçük bir vaziyete temas ettik.

Erzincan’dan garba hareket ettiğimiz günün sabahı, Erzincan Boğazı medhâline gelir gelmez, bazı jandarma neferlerinin ve zâbitlerinin, heyecanlı ve mütelâşi bir tarzda otomobillerimizi tevkif ettiklerini gördük.

Vaziyeti izah ettiler: “Dersim Kürtleri Boğaz’ı tutmuşlardır. Tehlike var. Geçilemez.”

Bir zâbit, merkeze kuvvet gönderilmesini yazmış. O kuvvet gelince tertibât alacak, hücum edecek, bu eşkıyayı tard edecek ve yolu açacak imiş...

Pek iyi ama, bu eşkıyanın kuvveti nedir, neresini nasıl tutmuş, ne kadar kuvvet ve ne vakit gelecek?!

Bu muammalar halledilinceye kadar geri, Erzincan’a dönmek ve kim bilir ne kadar günler beklemek lâzım! Bizim ise işimiz pek acele idi. Ben, Erzurum ile Sivas arasındaki mesafeyi mutâd zamanda kat’ edip muayyen günde, Sivas’ta bulunamazsam, şurada veya burada, şu veya bu sebeple tevahhuş ve tevakkuf ettiğim Sivas’ta ve her tarafta şâyi olursa panik başlayabilir, işler alt üst olabilirdi.

O halde karar? Tehlikeyi göze alıp yola devam etmek. Başka çaremiz de yok idi. Yalnız ufak bir tertip almayı muvâfık buldum.

Hafif mitralyözlerle mücehhez bulunan, fedakâr arkadaşlarımızdan birkaçını –elyevm bir alay kumandanı olan Osman Bey ki Tufan Bey namıyla maruf olmuştur, bunların başında idi– bir otomobil ile kendi otomobilimize takaddüm ettirdik. Sağdan soldan gelecek, uzak mesafedeki ateşlere ehemmiyet verilmeyerek, otomobiller serî hareketle şose üzerinde ileri yürümeğe devam edecekler. Vurulan, ölen olursa onlarla meşgûl olunmayacak. Tam şose üzerinde ve yakınında, şoseyi kapayan eşkıyaya temas edilirse, hep otomobillerden atlayacağız ve bunlara hücum ederek yolu açacağız ve kalanlar tekrar kabil-i istimâl otomobillere binerek serian ileri uzaklaşarak yola devam edecekler... İşte verilen emir de bu idi...

Bu tertip ve tarz-ı hareketi makul ve emniyetli görmeyenler bulunabilir. Gerçi bu tarihlerde Elaziz Valisi Ali Galip Bey’in Dersim’de dolaştığı ve bazı tesvîlât ve tertibâta çalıştığı ma’lûm idiyse de izah edeyim ki ben, evvelâ hakikaten boğazın tutulduğuna kani olmadım. Bunu, hükümet-i merkeziyenin mümâşâtkârı olabileceğini tahmin ettiğim bazı kimseler tarafından, mahzâ beni tevakkufa mecbur etmek için tasnî edilmiş bir plân telâkki ettim. Saniyen, Dersim Kürtleri boğazı tutmuşlarsa, bunların alabilecekleri tertibâtın, uzak tepelerden yola ateş etmekten ibaret kalması, bence çok muhtemel idi.

Hulâsa, yürüdük, boğazı geçtik ve 2 Eylül 335 günü Sivas’a muvâsalat ettik. Ahâlinin şehrin çok uzaklarından başlayan büyük ve parlak tezâhürâtıyla karşılandık.

Üçüncü Kolordu Kumandanı olan Salâhattin Bey, Sivas’ta bulunuyordu. Vali Paşa ile birlikte, Kongre’ye gelen murahhasların yerleştirilmesinde ve Heyet-i Temsiliye için lise binasının ve Kongre’ye mahsus salonun ihzârında ve her türlü tertibât ahzında mihmân-nüvâzlığa misâl olacak surette fevkalâde çalışmışlardı.

Refet Bey orada değildi. Nerede bulunduğunu da kimse bilmiyordu. Halbuki 7 Temmuz 335 tarihli talimatımız mûcibince, kendi mıntıkası olan Üçüncü Kolordu mıntıkasından ayrılmamak lâzım ve bilhassa tam Sivas’ta Kongre in’ikad edeceği günlerde orada bulunması muvâfıktı. Muhabere ile kendisinin Ankara’da olduğu anlaşıldı. Ankara’da Kolordu Kumandanı Ali Fuat Paşa’ya “derhal ve behemehâl Sivas’a gönderilmesini” emrettim. 7 Eylül’de geldi ve Heyet-i Temsiliye azası olarak tarafımdan Kongre Heyeti’ne takdim olundu.

Efendiler, bizden evvel gelmiş olan murahhaslar, muvâsalatımıza intizâren, aralarında ictimâlar yapmışlar ve ihzârî bazı projeler kaleme almışlar.

Muvâsalatımızdan sonra da bazı hususî ictimâlar ve müzakereler olmuş ve bu defa bazı kararlar da verilmiş. Müsaade ederseniz çok karakteristik olduğu için bu noktayı izah edeyim:

Sivas Kongresi açılıyor

Sivas Kongresi, 335 Eylül’ünün 4. Perşembe günü zevâlden sonra saat ikide açıldı.

Öğleden evvel murahhaslar meyânında bulunan ve öteden beri şahsen tanıdığım Hüsrev Sami Bey yanıma gelerek şöyle bir ma’lumât verdi: “Rauf Bey ve sâir bazı zevât, Bekir Sami Bey’in evinde hususî bir ictimâ akdetmişler ve beni reis yapmamaya karar vermişler.” Arkadaşların, bilhassa Rauf Bey’in böyle bir hareketine asla ihtimal vermedim ve Hüsrev Sami Bey’e, itiraf edeyim ki biraz ciddî olarak, böyle manasız sözleri bana îsâl etmemesini ihtar ettim. Verdiği haberin aslı olmak imkânı ve ihtimali bulunmadığını, arkadaşlar arasında, su-i tefehhümâtı mûcib sözler sarfının câiz olmadığını da ilâve ettim.

Efendiler, ben bu Kongre’de riyâset meselesine ehemmiyet vermiyordum. Riyâsete, belki müsin bir zatın getirilmesi muvâfık olacağını düşünüyordum. Bu maksatla bazı arkadaşların da nokta-i nazarını istimzâc ettim. Bu meyânda, Kongre salonuna girmezden evvel koridorda Rauf Bey’e tesâdüf ettim. “Kimi reis yapalım?” dedim. Rauf Bey, adeta heyecanlı bir sesle, zaten söylemeğe hazırlanmış olduğu o anda hâlinden anlaşılan bir tavırla ve keskin bir lisanla: “Sen reis olmamalısın!” dedi. Derhal Hüsrev Sami Bey’in verdiği ma’lumâtın sıhhatine inandım ve bi’t-tabi müteessir oldum. Gerçi, Erzurum Kongresi’nde de benim riyâsetimi mahzurlu görenler vardı. Fakat onların ne mahiyette insanlar olduğunu izah etmiştim. Bu defa en yakın arkadaşlarımın, aynı zihniyeti izhâr etmeleri beni düşündürdü. Rauf Bey’e: “Anladım, Bekir Sami Bey’in evinde ittihâz ettiğiniz kararı bana tebliğ ediyorsun.” dedim ve cevâbına intizâr etmeden, yanından uzaklaşarak Kongre salonuna girdim.

Kongre’nin küşâdını müteakib ilk söz alan bir zât-ı âlinin, kongre zaptında aynen mazbût olan şu ifadesini işittik.

“— Efendim, şimdi tabii riyâset meselesi mevzu-i bahis olacak. Bendeniz riyâsetin birer gün veyahut birer hafta devam etmek üzere münâvebe ile olmasını ve aza veya temsil edilen vilâyet ve sancak isimlerinin baş harfleri itibarıyla hurûf-ı hecâ sırasıyla ihrâz edilmesini teklif ediyorum.”

Efendiler, garip tesâdüftür ki bu teklif sahibinin temsil ettiği vilâyetin ismi elif ile başladığı gibi isminin de ilk harfi elif ile başlıyordu. Ben, sahib-i davet sıfatıyla bir nutuk irad ederek (Vesika: 54), kongreyi açtıktan sonra, muvakkaten makam-ı riyâsette bulunuyordum.

“— Bu neden icap ediyor, efendim?” diye sordum.

Sahib-i teklif “— Bu suretle işin içine şahsiyet karışmamış olacağı gibi harice karşı da müsâvâta riayet ettiğimizden hüsn-i tesir etmiş olur” dedi.

Efendiler, ben vatanın, sahib-i teklifle beraber bütün milletin, hepimizin nasıl bir girîve-i felâket içinde bulunduğumuzu göz önüne getirerek, çare-i halâs, olduğuna kani bulunduğum teşebbüsâtı, namütenahi müşkilât ve mevânie rağmen maddî, manevî bütün mevcudiyetimle hayyiz-i fiile çıkarmaya çalışırken, benim en yakın arkadaşlarım, daha dün İstanbul’dan gelmiş ve bi’t-tabi vaziyetin iç yüzüne gayr-i vâkıf, hürmet ettiğim ihtiyâr bir zat lisanıyla bana, şahsiyattan bahsediyorlar.

Bu teklifi reye koydum. Ekseriyetle reddettiler ve reis intihâbını rey-i hafî ile reye vaz’ ettim. Üç rey müstesna olmak üzere beni reis intihap ettiler.

Sivas Kongresi'nin meşgul olduğu işler

Sivas Kongresi’nin, rûzname-i müzâkerâtını, Erzurum Kongresi’ nin nizamnâme ve beyannâmesi muhteviyâtı ve bir de bizim Sivas’a muvâsalatımızdan evvel gelmiş olan yirmi beş kadar azanın hazırladığı bir muhtıra teşkil edecekti.

İlk küşâd günü olan 4 Eylül günü ile beşinci, altıncı günleri, yani üç gün; İttihatçı olmadığımızı teyid için yemin etmek lüzumuyla ve yemin formülü hazırlamakla, pâdişâha arîza yazmakla ve kongrenin küşâdı münasebetiyle gelen telgraflara cevap vermekle ve bilhassa kongre siyasetle iştigal edecek mi, etmeyecek mi zemininin münakaşasıyla geçti. İçinde bulunulan mücadele ve faaliyet, siyasetten başka bir şey değil iken bu son zemin-i münakaşa şâyân-ı hayret değil midir?

Nihayet, Kongre’nin dördüncü günü asıl maksadı temas ettik ve aynı günde, Erzurum Kongresi Nizamnâmesi muhteviyâtını müzakere ve hemen intâc ettik. Bunun sebebi Erzurum Kongresi Nizamnâmesi’nde yapılması lâzım gelen ta’dîlâtı zaten ihzâr ve icap edenleri tenvîr etmiş bulunuyorduk.

Maahaza yapılan ta’dîlât, bi’l-âhire bazı itirazat ve ihtilâfâtı ve birçok muhhaberât ve münakaşatı mûcib olduğu için, bu ta’dîl olunan noktaların mühimlerini işaret edeceğim:

1– Cemiyetin unvanı “Şarkî Anadolu Müdafaa-i Hukuk Cemiyeti” idi. “Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti” oldu.

2– “Heyet-i Temsiliye, Şarkî Anadolu’nun heyet-i umumiyesini temsil eder” kaydı yerine “Heyet-i Temsiliye vatanın heyet-i umumiyesini temsil eder” dendi. Mevcut azaya da daha altı zat ilâve olundu.

3– “Her türlü işgal ve müdahaleyi, Rumluk ve Ermenilik teşkili gayesine ma’tûf telâkki edeceğimizden, müttehiden müdafaa ve mukavemet esası kabul edilmiştir” yerine “Her türlü işgal ve müdahalenin ve bilhassa Rumluk ve Ermenilik teşkili gayesine ma’tûf harekâtın reddi hususlarında, müttehiden müdafaa ve mukavemet esası kabul edilmiştir.” denildi.

Bu iki cümledeki fark, mâna itibarıyla bi’t-tabi pek büyüktür. Birincisinde Düvel-i İtilâfiye’ye karşı hasmâne vaziyet ve mukavemet telaffuz olunmuyor. İkincisinde bu cihet sarahat kesbediyor.

4– Nizamnâmede, dördüncü maddeyi teşkil eden mesele oldukça münakaşayı mûcib oldu. Madde şu idi:

“Hükümet-i Osmaniye bir tazyik-i düvelî karşısında buraları (yani şark vilâyetlerini) terk ve ihmal etmek ıztırında bulunduğu anlaşıldığı takdirde alınacak idarî, siyasî, askerî vaziyetlerin tayin ve tespiti” yani idâre-i muvakkate teşkil etmek meselesi.
Sivas Kongresi Nizamnâmesi’nde bu maddedeki “buraları” yerine “mülkümüzün herhangi bir cüz’ünü terk ve ihmal etmek...” suretinde şâmil ve umumî bir kayıt kondu.$kitap$, 1949) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 7, $kitap$Amerika mandası için propagandalar$kitap$, $kitap$Bundan sonra 8 Eylül ictimâında, bahsettiğim muhtıraya temas edildi. Bu muhtırada başlıca Amerika mandası meselesi mevzu-i bahis ediliyordu.

O günlerde, İstanbul’dan gelen bazı zevât, Amerikalı Mister Brown namında bir de gazeteciyi Sivas’a getirmişlerdi. Bu mesele hakkında Kongre’de cereyân eden müzâkerâttan bahsetmeden evvel mesele hakkında, heyet-i âliyenizin kâfi derecede tenevvürüne medâr olmak üzere evvelâ, bu zemine mukaddeme olacak bazı ma’lumât arz edeyim. Bu ma’lumâtı, Erzurum’dan beri başlayan bazı muhhaberâttan daha iyi anlaşılacağı için aynen arz edeceğim.

1– Mustafa Kemal Paşa’ya mahsustur: Bugün 25 Temmuz 335 akşamı Bekir Sami Beyefendi Amasya’ya muvâsalat ettiler. Kendileriyle uzunca müddet teşerrüf ettim. Mustafa Kemal Paşa’ya ve Rauf Beyefendi’ye arz-ı ihtirâmât ederler. Müşarünileyh, âtideki mütâlaasını arz etmekliğimi ricâ etmiştir.

2– İstiklâl, şâyân-ı arzu ve tercihtir. Ancak istiklâl-i tâm talep ettiğimiz halde mülkün menâtık-ı müteaddideye taksimi, kat’î ve şüphesizdir. Şu halde iki üç vilâyete münhasır kalacak istiklâle, tamamiyet-i mülkiyemizi temîn edecek mandaterlik elbette müreccahtır. Memâlik-i Osmaniye’nin cümlesine şâmil meşrûtiyetimiz ve hariçte hakk-ı temsilimiz bâki kalmak şartıyla bir müddet-i muayyene için Amerika mandaterliğini talep etmeyi milletimiz için en nâfi bir şekl-i hal kabul ediyorum. Bu bâbda Amerika mümessili ile görüştüm. Birkaç şahsın değil, bütün milletin sedasını Amerika’ya duyurmak lâzım geldiğini söyledi ve âtideki şerâit dairesinde Wilson’a, Senato’ya ve Amerika Kongresi’ne mürâcaatta bulunulmasını dermeyan eyledi.

a) Âdil bir hükümetin tesisi.

b) Maarif-i umumiyenin neşr ü ta’mîmi.

c) Hürriyet-i edyân ve mezâhibin temîni.

d) Muâhedât-ı hafiyenin ilgası.

e) Umum memâlik-i Osmaniye’yi şâmil olmak üzere Amerika hükümetinin mandaterliğimizi kabul eylemesi.

3– Bundan başka Kongre’mizin intihap edeceği bir heyeti, Amerika’ya bir zırhlı ile îsâl etmeyi de mümessil deruhde etmiştir.

4– Bekir Sami Bey daha bir iki gün buralarda kalacağından her gûne emir ve talimatın vasıta-i âcizânemle tebliğini ve hassaten Sivas Kongresi’nin ne zaman ictimâ edeceğini ve kendilerinin yevm-i mezkûra kadar nerede intizâr eylemesi muvâfık olacağının iş’âr buyurulmasını istirham eylemekte olduğu.

1– Elyevm Amasya’da bulunan Vali-i esbak Bekir Sami Beyefendi’ye mahsustur: Telgrafnâme-i âlilerinden pek müstefid olduk. Hâl-i in’ikadda bulunan Vilâyât-ı Şarkiye Kongresi hemen her tarafta memleketleri halkınca hâiz-i tesir ve nüfûz ve sahib-i kelâm tanınmış zevâttan mürekkeb bir heyet-i muktedire hâlindedir. Bu Kongre’de şimdiye kadar olan müzâkerâtta devlet ve milletin istiklâl-i tâmmı musırran müdafaa olunmaktadır.

Binâenaleyh henüz bizce de şurût ve mahiyeti mübhem bir Amerika mandaterliğinden Kongre’ye doğrudan doğruya bahsolunması, pek mahzurlu olacağı cihetle zât-ı âlilerinin Dersaadet’te hâl-i temasta bulunduğu zevât ile olan müzakereye istinâden zîrdeki noktaların izahıyla bizleri serian tenvîr buyurmanızı hassaten ricâ ederiz. Bundan evvel de re’sen Dersaadet’ten buna dair gelen ma’lumât meşkûk görüldüğü cihetle aynı esaslar dairesinde istîzâh kılındığı gibi 21 Temmuz 335 tarihinde de Sivas’ta Refet Bey vasıtasıyla Dersaadet’ten gelen ma’lumâtta aynı meşkûkiyet bulunduğu cihetle oradan da doğruca şurût ve izâhât talep edilmiştir.

a) İstiklâl-i tâm talep edildiği halde mülkün menâtık-ı müteaddideye taksimi kat’î ve şüphesizdir buyuruluyor. Bu kanaatin menbaı nedir?

b) Tamamiyet-i mülkiyeden maksat, mülkün tamamîsi mi yoksa hukuk-ı hükümrânî midir?

c) Memâlik-i Osmaniye’nin cümlesine şâmil meşrûtiyetimiz ve hariçte hakk-ı temsilimiz bâki kalmak şartıyla mandaterlik talebini en nâfi bir şekil olarak kabul buyuruyorsunuz. Ancak mümessilin dermeyan ettiğini bildirdiğiniz mevâd ile bu şekil biribirine mütenâkız görünüyor. Çünkü meşrûtiyetimiz bâki kalınca hükümet kuvve-i teşriiyenin itimâdına mazhar ve murakabesine tâbi bir heyetten ibaret olur ki artık bu heyetin tesisinde Amerika’nın dahl ü tesiri olamaz. Şu halde ya meşrûtiyet bâkidir, âdil bir hükümetin tesisini Amerika’dan talebe mahal yoktur veyahut âdil bir hükümetin tesisi Amerika’dan talep edilince meşrûtiyetin bekası lafzdan ibaret kalır.

d) Maarif-i umumiyenin neşr ü ta’mîminden maksat nedir? Vehleten hatırımıza gelen, memleketin her tarafında Amerikan mekteplerinin tesisidir. Çünkü daha şimdiden yalnız Sivas’ta yirmi beş kadar müessese ihdâs etmişlerdir ki yalnız bir tanesinde bin beş yüz kadar Ermeni talebe vardır. Binâenaleyh maarif-i Osmaniye ve İslâmiye’nin neşr ü ta’mîmi ile bu teşebbüsün suret-i imtizâcı nasıl olacaktır.

e) Hürriyet-i edyân ve mezâhibin temîni fıkrası da mühimdir. Patrikhaneler imtiyâzâtı mevcut iken bunun fark ve manası nedir?

f) Mümessilin beşinci madde olarak bahseylediği umum memâlik-i Osmaniye’nin hudutları nedir? Yani kable’l-harb olan hudûdumuz mudur? Eğer bu tâbir içinde Suriye ve Irak dahil ise Anadolu halkının Arabistan namına mandaterlik talebine hak ve salâhiyeti olabilir mi?

g) Hükümet-i hâzıranın siyaseti nedir? Tevfik Paşa neden Londra’ya gitti? Amerikalılar gibi İngilizlerin de ayrıca bir mandaterlik takip ettiği görülüyor. Farklar nedir? Hükümet Amerika mandasını nasıl telâkki ediyor? Yani buna mütemâyil mi, müstağni mi? Amerikalılar neden Ermenistan mandaterliğini terk ettiler? Amerikalılar mandayı almaya ne dereceye kadar mütemâyil ve arzukeştir?

2– Sivas Kongresi’nin in’ikadı Erzurum Kongresi’nin hitamına muallâktır. Bununla ayrıca iştigal edilmektedir. Zât-ı samilerinin buna intizâren ya Tokat’ta yahut Amasya’da bulunmaları muvâfıktır. Arz-ı hürmet eyleriz.

1– Mustafa Kemal Paşa’ya mahsustur: Bekir Sami Bey’den alınan cevap ber-vech-i âti arz olunur:

a) İstiklâl-i tâm talep edildiği halde mülkün menâtık-ı adiyeye taksim ve birkaç mandaya tâbi tutulacağımız Dörtler Meclisi’nce mukarrerdir. Binâenaleyh buna mâni olmak için bir mandayı talep etmek de en muvâfık olacağını beyan etmiştir.

b) Yalnız hukuk-ı hükümet mevzu-i bahis, tamamî-i mülkümüzün muhafazası esastır.

c) Amerika’dan herhangi şekilde bir hükümet talep etmeyeceğiz. Amerika’ya âdil bir hükümeti tesis edeceğimizi temîn edeceğiz. Kanun-ı Esasîmiz ahkâmı mer’î, hanedan-ı saltanatın her türlü hukuk-ı hükümrânisi bâki ve mahfûz ve hariçte heyet-i temsiliyemiz kemâkân mevcut olmak şartlarıyla Amerika hükümetinin esbâb-ı saadet ve inkişafımıza müzâhir olmasını talep edeceğiz. İsteyeceğimiz mandaterlik bu şekildedir.

d) Maarif-i umumiyenin neşr ü ta’mîminden maksat Amerika mekteplerinin köylerimize kadar girmesine müsaade değil, maarif-i milliye ve İslâmiye’mizi neşr ü ta’mîme sarf-ı ihtimam edeceğimize kendilerini temîn ile beraber müzâheretlerini taleptir. Mandaterliği Amerika misyonerlerine değil, Amerika hükümetine tevdî etmek istiyoruz.

e) Hürriyet-i edyân ve mezâhib esasen ahkâm-ı diniye ve İslâmiye’miz muktezasındandır. Amerika efkâr-ı umumiyesi bu hakikate vâkıf olmadıkları için kendilerine bu temînatı vermek istiyoruz ve mümessilin bahsettiği hudut, kable’l-harb mevcut olan hudûdumuzdur. Suriye ve aksâm-ı sâire hakkında bizim mandaterlik talebine salâhiyetimiz olup olmaması Kongre’ce halledilecek bir meseledir. Esasen Suriye ve Irak’ta Amerika heyetleri ârâ-yı umumiyeye mürâcaat ettiler. Suriye ve Filistin de müstakil bir Arap hükümeti tesisini talep ile beraber Amerika mandaterliğini diğerlerine tercih eylediklerini izhâr ettiler.

f) Hükümet-i hâzıra henüz teşekkül ettiğinden siyaseti mechûldür. Ancak evvelki hükümetlerin siyasetleri acz ve kuvâ-yı İtilâfiye’nin her bir emrine mümâşât idi. Tevfik Paşa Londra’ya gitmeyerek Ferit Paşa ile avdet etmiştir. Amerika, Ermenistan hükümeti taayyün etmeden, dolaşan heyetlerinin raporlarına nazaran, büyük bir Ermenistan teşekkülüne maddeten imkân mevcut olmadığı merkezindedir. Mandaterlik hakkında mufassal bir arîza posta ile takdim olunmak üzeredir.

2– Şimdilik tarafınızdan vâki olacak tebligata intizâren Tokat’ta bulunacağım. Amasya ve Tokat’ta ve kazalarda icap eden tebligat icra, iyi neticeler vereceğini ümit, etmekteyim. Cümlenize ihtirâmâtımı takdim ederim efendim.

Bu telgrafın hemen Bekir Sami Beyefendi’ye îsâli ve cevâ bının müstacelen alınması ricâ olunur:

Bekir Sami Beyefendi’yedir.

C: 3.7.335. Amerikan mandeterliği hakkındaki izâhât-ı ahîrenize muttali olduk. Bu şerâite göre esas itibarıyla korkulacak bir şey olmamak lâzım. Maahaza daha bir nokta hakkındaki mütâlaa-i âlilerini de almak istiyoruz. Lehimizde bu kadar şerâit dermeyanına müsait bulunacak olan Amerika hükümeti bu şekildeki mandaterliği kabul etmesine, yani buna katlanmasına mukabil Amerika namına ne gibi fevâid ve menâfi temîn etmiş olacaktır? Bununla kendi hesaplarına olacak gaye nedir? Bu bâbdaki kanaat ve istitlâât-ı sâmîleriyle de tenvîr buyurmalarına müsâraaten intizâr eyleriz efendim.

Bekir Sami Bey’den alınan cevap ber-vech-i âti arz olunur:

Mustafa Kemal Paşa’ya mahsustur: Amerikalılarla şimdiye kadar cereyân eden müzâkerât bi’t-tabi daima hususî bir şekilde vâki olmuş ve sırf bir faraziyeden ibaret bulunmuş olduğuna nazaran mandaterliklerin tarafeyn-i akideyne tahmil edilecek şerâit hakkında teati-i efkâr edilmemiştir. Mümkün olduğu takdirde ihzâr ile Sivas Kongresi’nin sür’at-i küşâdı lüzumunu hulâsaten arz eylerim.

Muhterem Efendim.

Memleketin siyasî vaziyeti en hâd bir devreye geldi. Kendimize bir istikamet tayini için Türk milletinin zarını atıp müsbet bir vaziyet almak zamanı ise geçmek üzere bulunuyor.

Haricî vaziyet İstanbul’da şöyle görünüyor:

Fransa, İtalya, İngiltere, Türkiye’de mandaterlik meselesini Amerika Senatosu’na resmen teklif etmiş olmakla beraber bütün kuvvetlerini Senato’nun kabul etmemesi için sarf ediyorlar. Taksimden hisse kaçırmak tabii işlerine gelmiyor.

Suriye’de hüsrana uğrayan Fransa, zararını Türkiye’de telâfi etmek istiyor, İtalya namuskâr bir emperyalist olduğundan muharebeye ancak Anadolu taksiminde pay almak için girdiğini açıktan açığa söylüyor. İngiltere’nin oyunu biraz daha incedir.

İngiltere Türk’ün vahdetini, asrîleşmesini, hakikî bir istiklâl almasını, âti için bile olsa istemiyor. Yeni vesâit ve fikirle tamamen asrî ve kavî bir Müslüman-Türk hükümeti, başında hilâfet de olursa İngiltere’nin Müslüman esirleri için bir su-i misâl teşkil eder. Türkiye’yi kül hâlinde İngiltere alabilse, kafasını kolunu koparır, birkaç senede sadık bir müstemleke hâline koyar. Buna en başta bilhassa klerikal sınıflar memleketimizde çoktan tarafdârdır. Fakat bunu Fransa ile dövüşmeden yapabilmek kabil olamayacağından tarafdâr olamaz. Fakat Türkiye’yi vahdet hâlinde muhafaza zarurî görülürse, yani taksim ancak büyük askerî fedakârlıklarla husûle geleceğini anlarsa Latinleri sokmamak için Amerika fikrine zahîr ve tarafdâr olur. Nitekim İngiliz siyasî adamları arasında zaten bu fikre temâyül mevcut. Morisson gibi meşhur simalar Amerika’nın Türkiye’de umumî manda almasına tarafdâr oluyorlar.

Diğer bir suret-i hal de Türkiye’yi Trakya’dan, İzmir’den, Adana’dan belki de Trabzon’dan ve mutlak İstanbul’dan mahrum ettikten sonra eski “kapitülasyon”ları ve boğulmaya mahkûm dahilî hudûdu ile müstakil bırakmak.

Biz İstanbul’da kendimiz için bütün eski ve yeni Türkiye hudutlarını şâmil olmak üzere muvakkat bir Amerika mandasını ehven-i şer olarak görüyoruz. Sebeplerimiz şunlardır:

1– Aramızda herhangi şerâit altında Hıristiyan ekalliyetleri kalacaktır. Bunlar hem Osmanlı tebaası hukukundan istifade edecekler, hem de hariçte bir Avrupa devletine dayanarak şûriş çıkaracaklar, mütemadî müdahaleye sebebiyet verecekler, zaten sûrî olan istiklâlimizden ekalliyetler namına her sene parça parça kaybedeceğiz.

Muntazam bir hükümet ve asrî bir idâre tesisi için Patrikhane’ nin siyasî imtiyâzları, ekalliyetlerin kuvvetli devletler vasıtasıyla mütemadî tehdidi ortadan kalkmalıdır. Küçük ve zayıf bir Türkiye bunu yapamayacaktır.

2– Biribirini ifnâ eden, menfaat, hırsızlık veyahut sergüzeşt ve şöhret namına yaşâyânların hırsını tatmîn eden hükümet nazariyesi yerine, milletin refah ve inkişafını temîn, halkı, köyleri, sıhhati ve zihniyeti ile asrî bir halk hâline koyabilecek bir hükümet nazariyesine ve tatbikatına ihtiyacımız var. Bunda lâzım gelen para, ihtisâs ve kudrete sahip değiliz. Siyasî istikrazlar, siyasî esareti tezyîd ediyor. Tarafgirlik, cehâlet ve çok konuşmaktan başka müsbet bir netice veren yeni bir hayat yaratamıyoruz.

Bugünkü hükümet adamlarını takdir etmese bile, halkı ve halk hükümeti tesisini münferid bilen Filipin gibi vahşi bir memleketi bugün kendi kendini idâreye kadir asrî bir makine hâline koyan Amerika bu hususta çok işimize geliyor. On beş yirmi sene zahmet çektikten sonra yeni bir Türkiye ve her ferdi tahsili, zihniyeti ile hakikî istiklâli kafasında ve cebinde taşıyan bir Türkiye’yi ancak yeni dünyanın kabiliyeti vücuda getirebilir.

3– Haricî rekabetleri ve kuvvetleri memleketimizden uzaklaştırabilecek bir zahîre ihtiyacımız var. Bunu ancak Avrupa haricinde ve Avrupa’dan kuvvetli bir elde bulabiliriz.

4– Bugünkü emr-i vâkiler kalkmak ve sür’atle davamızı dünyaya karşı müdafaa edebilmek için lâzım gelen kuvveti hâiz bir devletin müzâheretini istemek lâzımdır. İstilâcı Avrupa’nın bin bir vesâiti ve mel’ûn siyasetine karşı böyle bir vekil sıfatıyla Amerika’yı kendimize kazanarak ortaya atâbilirsek Şark Meselesi’ni de, Türk Meselesi’ni de âti için kendimiz halletmiş olacağız.

Bu sebeplerden dolayı sür’atle istememiz lâzım gelen Amerika da tabii mahzursuz değildir. İzzet-i nefsimizden epeyce fedakârlık etmek mecburiyetinde bulunuyoruz. Yalnız bazılarının düşündüğü gibi Amerika’nın resmî sıfatında dinî temâyül ve tarafgirlik yoktur. Hıristiyanlara para verecek misyoner kadını Amerika’sı, Amerika’nın idarî makinesında bir mevki tutmaz. Amerikanın idâre makinesı dinsiz ve milliyetsizdir. O çok ahenktar muhtelif cins ve mezhepte adamları çok imtizâclı bir surette bir arada tutmanın usûlünü biliyor.

Amerika şarkta mandaterliğe ve Avrupa’da gaile almağa tarafdâr değildir. Fakat onların izzet-i nefis meselesi yaptıkları, Avrupa’ya usûlleri ve idealleriyle fâik bir millet olmak dâiyesindedirler. Bir millet, samimiyetle Amerika milletine mürâcaat ederse Avrupa’ya, girdikleri memleket ve milletin hayrına nasıl bir idâre tesis edebildiklerini göstermek isterler.

Resmî Amerika’nın mühim adamları arasında lehimize epeyce bir temâyül husûle geldi. İstanbul’a Ermeni dostu olarak gelen birçok mühim Amerikalılar, Türk dostu ve Türk propagandacısı olarak döndüler.

Bu cereyânı temsil eden resmî ve gayr-i resmî Amerika’nın fikri, hafî olarak şudur: Türkiye’yi olduğu gibi, hiçbir parçaya ayırmamak, eski hudutları dahilinde vahdet içinde muhafaza etmek şartıyla umumî ve bir tek manda almak istiyorlar. Suriye, Amerika Komisyonu orada iken umumî bir kongre akdederek Amerika’yı istemiştir. Amerika’da Suriye’nin bu arzusu pek hararetle karşılanmıştır.

Resmî Amerika bizim topraklarımız üzerinde Ermenistan yapmaya mütemâyil görünmüyor. Eğer manda alırlarsa bütün milletleri müsavî şerâit altında bir memleket evlâdı olarak telâkki edip alacaklarını, en mühim mehâfilinden haber aldım.

Fakat Avrupa mutlak bir Ermenistan meselesi yapmak –bilhassa İngiltere– Ermenilere tavizat vermek istiyor, Amerika efkâr-ı umumiyesinde Ermeni mazlumları namına bir oyun oynamağa çalışıyor. Avrupa korkusu bizim mütefekkirleri düşündürüyor. Reşat Hikmet Bey gibi, Cami Bey gibi, hatta vahdet-i milliyeyi teşkil eden diplomatlarımızın, Ermeni meselesi için bir suret-i hal tavsiyeleri var. Resmen size yazılıyor.

Çok tehlikeli anlar geçiriyoruz. Anadolu’daki harekâtı dikkat ve muhabbetle takip eden bir Amerika var. Hükümet ve İngilizler bunun, Hıristiyanları öldürmek, İttihatçıları getirmek için bir hareket olduğunu Amerika’ya telkine el birliğiyle çalışıyorlar.

Her an bu millî harekâtı durdurmak için kuvvet sevki mutasavver, bunun için İngilizleri kandırmağa çalışıyorlar. Millî hareket sür’atle ve müsbet arzularla hemen meydana çıkarsa (ve Hıristiyan düşmanlığı gibi bir rengi de olmazsa) Amerika’da hemen zahîr bulacağını yine çok mühim temîn ediyorlar.
Sivas Kongresi in’ikad edinceye kadar Amerika komisyonunu alıkoymaya çalışıyoruz. Hatta kongreye Amerikalı bir gazeteci göndermeye de belki muvaffak olabileceğiz.

İşte bütün bunlar karşısında, davamızda zahîr olabilmesi için, bu fırsat dakikalarını kaybetmeden, taksim ve izmihlâl korkusu karşısında, kendimizi Amerika’ya mürâcaata mecbur görüyorum. Vasıf Bey kardeşimizle bu hususta müşterek olan noktaları kendisi de ayrıca yazacaktır.

Türkiye’yi azim ve irâde sahibi geniş kafalı bir iki kişi belki kurtarabilir.

Sergüzeşt ve cidâl devri artık geçmiştir. Atî için inkişaf ve vahdet muharebesi açmaya mecburuz. Hudûdunda bu kadar çok evlâdı ölen zavallı memleketimizin fikir ve temeddün muharebesinde kaç tane şehidi var? Biz Türkiye’nin hayırlı evlâdlarından yarının bânileri olmalarını istiyoruz. Rauf Bey kardeşimizle sizin müştereken, temelleri bile çöken zavallı memleketimiz için uzakları görerek düşünüp çalışmanıza intizâr ediyoruz.

Hürmetlerimi gönderir, muvaffakiyetinize dua ederim. Millî davada canıyla ve başıyla çalışanlar arasında sade bir Türk askeri tevazuu ile sizinle beraber olduğumu beyan ederim.

Mustafa Kemal Paşa’ya mahsustur: Dersaadet’teki fırak-ı muhtelifenin bi’l-ittihâd Amerika heyetine verilmek üzere ittihâz ettikleri mukarrerât ber-vech-i zîr maruzdur:

1– Ermenistan için Türkiye’nin şark hudûdu üzerinde Ermenilerin işine yarayacak bir arazi parçası terk etmeye vilâyât-ı şarkiyenin Türkleri ve orada iş başında bulunan büyükleri âtide refahını ve serbest inkişafını düşünerek razı olabilecekleri fikrinde oldukları, yalnız bu fikirlerini oradaki Kürtlerle teşrik-i mesâi eylemiş olmak ve Kürtlerin de Ermenilere terk-i arazi fikrine kat’iyen mütemâyil olmamak dolayısıyla izhâra tarafdâr olmadıklarını ve hatta izhâr etseler bile orada Türk ekseriyetinin şerâit-i âtiye kendilerine –temin edilmedikçe– bu fikirde Kürtlerden ayrılmayacağını zannettiklerini, şöyle ki: Evvelen, Türk ve Kürt ekseriyeti ve aralarındaki ekalliyet-i sâirenin meskûn olduğu arazinin tamamiyeti, sâniyen, Türk istiklâl-i tâmmı temîn edilmek ve fiilen teyid olunması, râbian, Türkiye’nin asrî tekâmülâta mazhar olabilmesi için serbestçe inkişafına mâni olan kuyûdun ref’iyle Wilson prensiplerinde vaad edildiği vechile istiklâl ve hukukundan en emin bir tarzda istifadesine imkân bahşolunması, hâmisen, bu hususâtta ve Türklerin tesrî’-i terakkiyatında Amerika’nın bize müzâheretini Cemiyet-i Akvâm’a karşı taahhüt etmesi.

2– Tahliye edilecek araziden çıkarılacak olan Türk ve Kürtlerin yeni nakledileceği arazide derhal iskânı ve derhal arazilerinden istifadelerini temîn etmesi için Amerika’nın muâvenet etmesi.

3– O civarda ve bilhassa Erzincan ve Sivas arasında mütekâsif Ermenilerin de yeni Ermenistan hudûdu dahiline nakillerinin temîni.

4– Ermenistan nam ve hesabına olarak vâki olmasını muhtemel gördüğümüz terk-i arazi keyfiyeti müstakil bir Ermenistan namına değil ancak büyük ve medenî bir devletin mandası altında inkişâf edecek asrî bir devlet namına olacaktır. Çünkü bugünkü Ermenistan’a arazi terk etmek Türkiye’nin başına ikinci bir Makedonya yapmak demek olduğu gibi Kafkasya için de bir âmil teşkil etmek demektir.

5– Bütün bunlar kabil-i münakaşa bir “teklif” mahiyetindedir. Bunların kat’î mahiyet iktisâb etmesi ancak memleketteki heyetlerle temas etmek mümkün olursa oraya Amerika heyetinden bir zatın i’zâmı elzemdir.

6– Ve en nihayet meselenin şekl-i kanun ve meşrû’a ircâ’ı için Meclis-i Millî-i Osmanî’ye tevdîi tabiidir.

(Yalnız K.O.12) C, 13.8.1919 şifre:
Dersaadet’te fırak-ı muhtelifenin Amerika heyetine verilmek üzere ittihâz eyledikleri mukarrerât burada Heyet-i Temsiliye’mizce son derece şâyân-ı tesessür ve teessüf görüldü. Çünkü birinci maddede Ermenistan’a vilâyât-ı şarkiyeden arazi terki mevzu-i bahis olmaktadır. Halbuki ekseriyet-i kahire Türk ve Kürt olan bu vilâyetlerden bir karış toprağın bile Ermeniler hesabına kaydının bugün için bi’l-amel mümkün olamayacağı şöyle dursun, unsurlar arasındaki münâferet ve hiss-i intikamın dehşet ve şiddeti Osmanlı Ermenilerinin avdetleri halinde bile vilâyetler dahilinde mütekâsif olarak iskânlarını tehlikeli göstermektedir. Binâenaleyh erbâb-ı cerâimden olmayan Osmanlı Ermenilerine yapılacak azamî müsaade, şerâit-i âdile ve mütesâviye dairesinde vatanlarına avdete rızadan başka bir şey olamayacaktır. Üçüncü maddede Erzincan ve Sivas arasında mütekâsif bir Ermenilik tahayyülü ilimsizlik ve vukûfsuzluktan başka bir şey değildir. Harpten evvel bile buraların sekenesi kısm-ı azamı Türk ve kısm-ı kalîli Zaza denilen Kürtlerden ve pek az da Ermeni’den ibaret idi. Bugün ise mevcudiyetinden bahsedilecek miktarda Ermeni yoktur, binâenaleyh bu gibi cemiyetler salâhiyetlerini takdir eylemeli ve bir iş yapmak isterlerse hiç olmazsa Harbiye ve Hariciye Nezaretlerinin sulh hazırlıkları meyânında yaptıkları resmî istatistik ve grafiklere olsun mürâcaat zahmetinden kaçınmamalıdır. İşbu telgrafın aynen İstanbul’a gönderilmesini ricâ ederiz.

1– Mustafa Kemal Paşa’ya: Dersaadet’e hitaben yazmış olduğunuz son cevaplarınız, mahalline îsâl edilmiş ve cevap olarak matbû raporla Ahmet Rıza Bey, Ahmet İzzet, Cevat, Çürüksulu Mahmut Paşalar, Reşat Hikmet, Cami, Reşit Sadi Beyler, Esat Paşalar gibi pek çok zevâtın fikrine muvâfık olan Kara Vasıf’ın yani Cengiz’in, Halide Edip Hanım’ın mütâlaalarını hâvi uzun mektuplar geldi. Bunlar sıra ile hulâsa edilerek arz edileceği gibi asılları da Sivas’a gönderilecektir. Bunların cümlesinde bir müzâherete ihtiyaç mess ettiği ve bu müzâheretin Amerika tarafından ifası ehven-i şer olarak kabul ve tasvip edildiğine dair esbâb-ı mûcibe beyan edilmektedir. Matbû rapor; Cami, Rauf Ahmet, Reşat Hikmet, Reşit Sadi Beylerle Halide Hanım, Kara Vasıf, Esat Paşa, bütün fırka ve cemiyetlerin efkârı yoklandıktan sonra, ekseriyet-i azîmeye göre tanzim edilmiştir. Vakit varmış. Kongrede bir an evvel iş görmek, Amerikalılar gitmeden tebligat yapılmak lâzım imiş. Amerikalıları oyalayarak tehir-i hareketlerine çalışılıyormuş. Kongre sür’atle kat’î karar verebilir mi? sualiyle Amerikalılar, tarafdârlığını ima ediyormuş. Kongrenin in’ikadını ta’cil buyurmaları ricâ olunuyor.

Bu telgrafta bahsolunan uzun mektuplar, günlerce telleri işgal eden şifrelerle verildi. Yekdiğerine zeyl olan o şifrelerden biri de şu idi:

Mustafa Kemal Paşa Hazretlerine: 16.7.335 ve 880 numaralı şifrenin dokuzuncu maddesine zeyldir:

Kara Vasıf’ın 10 numaralı madde hakkında zeyl olarak verdiği ma’lumât:

1– Bir müzâheret şeklinde Amerika’ya tarafdâr olursak ve bunu Vilâyât-ı Şarkiye Kongresi, Millî Kongre, bir arzu gibi telgrafla hükümetimize yazarsa, Wilson’un Amerika Kongresi’ne karşı güzel bir nokta-i istinâd olacağı, Dersaadet’te ekser münevverân buna tarafdâr ve böyle bir şey ihzâr ediyorlar. Eğer Anadolu da yaparsa faydalı olur, diyorlar. Böyle olursa Amerika’nın mandasından bi’l-istifade diğer habîsleri çıkarmak ve sonra yalnızca Amerikalılarla karşılaşmak kabil olur ve uğraşmak da kolay olur. Bir de Amerikalılar bizi şiddetle takbîh ediyorlar. Yani hükümeti terzîl ve milletimizi de takbîh ediyorlar. Murahhasların İstanbul’dan çıkışını Paris’e gidişini, muhtıraları ………….. sonra diyorlar ki Avrupa’nın cesaret etmediğini siz kabul ediyorsunuz. Meselâ; Avrupa büyük Ermenistan yapmıyor. Sizin Sadrazam Toros’tan hudut veriyor. Ermenistan istiyor. Halbuki şimdiye kadar Amerika komisyonlarından hiçbirisi bile buna mümkün demedi. Umum raporlara nazaran Anadolu’da Türkiye’de bir Ermenistan olmak, hatta muhtar ve mahallî idâreler tesis etmek bile mümkün değildir. Nüfusları yok. Toprakları yok. Bu idâre müthiş bir kuvve-i askeriyeye istinâd ettirilmezse olmaz. Ermenilerde bu kuvvet olamaz. Amerika bu lutfu yapamaz. Diğer devletler de buna tahammül edemez. Meğer ki oralarını zapt etsin ve (........ sulh) yapsınlar. Bu da kabil değil. Rekabet manidir. İşte Dersaadet’in havadisleri. Oraca teemmül edilsin. Zaman epeyce vardır. Amerika Kongresi hemen hemen Wilson’u dinlemek üzeredir.

2– Dersaadet’te büyük temaslar var. Onun için Mustafa Kemal Paşa umumî bir emir verir mi? Yoksa Dersaadet’in karar ve mesâisine muvâfık kalır mı? Mesâideki gaye milletin vahdeti, mülkün tamamîsi, istiklâl ve hâkimiyetin temîni! Eğer Mustafa Kemal Paşa buraya umumî bir emir vermezse ve kendisi de serian oradan Amerika ve İngiliz ve sâirleriyle irtibat yapmazsa tabii burada da faaliyet devam edecektir. Belki muhâlif bir şey olur. Buna nazar-ı dikkati celp ederim. Bu rolü, siyaseti daha âlâ tedvîr eder bir [t g t l k h n]. Mustafa Kemal Paşa harekâtına kuvvetine istinâd ise [ b t 1 s t n] onun akval ve beyânâtı etvâr u harekâtıyla fiilen ve kavlen tekzîb edilmiş.

3– Çolak Hüseyin Salâhattin ikiyüzlü gidiyor. Sadık Bey’in en gözde bendelerinden olan bu zatın mevki sahibi olmaması düşünülüyor.

Kara Vasıf Bey’e bildirilmek üzere verilen cevap şu idi:

C: 17.8.1919

1– Bahsedilen Amerika manda müzâheretinin gayet dikkatli olarak tahlili ve gaye-i milliyemiz ile mukayese olunması pek mühimdir. Dersaadet’teki zümre-i mesâinin gayesi milletin vahdeti, mülkün tamamîsi, istiklâl ve hâkimiyetin temîni noktasında tasvir ve irâe edildiğine göre Amerika mandasını kabul halinde bu gaye masûn kalabilir mi?

2– Arzu-yı milliye tâbi ve muvâfık olmayan kararlar hiçbir zaman millet nazarında mutâ’ olmayacağı cihetle mukadderât-ı milliye ve vataniyede vicdan-ı milliye tercüman olmaktan ibaret bulunan vazifemizi hüsn-i ifa için arzu-yı millinin ictimâ ve taallukunu beklemeden hiçbir meselede salâhiyettar görünmemiz câiz değildir. Bu sebebe mebnidir ki tarafımızdan ecânib ile temas ve irtibatın Kongre’nin mukarrerâtına istinâd ettirerek millet namına yapılmasını tercih etmekteyiz. Lehü’l-hamd vatanımızdaki cereyân-ı millinin pek ziyade inkişaf ve taazzuvu ve kesb-i kuvvet eylemekte olması bizleri daima bu noktaya cezb ve davet ediyor.

3– Şurası da nazar-ı dikkatte tutulmalıdır ki memleket ve milletin mukadderâtı hakkında Amerika veya herhangi bir devletle anlaşmaya salâhiyettar olabilecek bir hükümet ancak hâkimiyet-i milliye esasını kabul ve bir şûrâ-yı millinin vücûdunu tasvip ile ona istinâd etmeyi tervîc eden bir hükümettir. Şu takdirde hükümet-i merkeziyeyi terkib edecek zevâtın mutlaka bu evsâfta olması muktezidir. Bizce olduğu gibi oradaki mesâiniz de bu noktanın temînine ma’tûf olmalıdır.

4– Karîben Kongre mukarrerâtına vâkıf olacaksınız. Gözlerinizden öperiz.

Bir küçük ma’lumât daha vereyim. Sivas’a gelmiş olan, gazeteci Mister Brown ile bizzat görüşmeyi münasip gördüm. Muhatabını suhûletle anlayan çok zeki bir genç.$kitap$, 2302) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 8, $kitap$Manda meselesinin kongrede müzakeresi$kitap$, $kitap$Şimdi, Efendiler, Kongre’de manda hakkında, cereyân etmiş olan müzakere ve münakaşayı mümkün olduğu kadar cereyân ettiği gibi heyet-i âliyenize dinletmeğe çalışacağım:

Birçok zevât söz aldılar. Kimseye söz vermeden evvel makam-ı riyâsetten, zabıtnâmede aynen münderic olan şu kısa mülâhazayı serd ettim: Bu muhtıra muhteviyâtı hakkında müdâvele-i efkâra başlamadan evvel bazı noktalara nazar-ı dikkatinizi celp etmek isterim. Bu raporda meselâ Mister Brown’dan bahsedilmekte ve elli bin kişilik bir amele ordusu getirileceğini söylediği zikrolunmaktadır.

Efendiler, Mister Brown: “Ben hiçbir sıfat-ı resmiye ile görüşmüyorum, tamamıyla hususî bir surette görüşüyorum” diyor ve hatta Amerika’nın mandayı kabul edeceğini değil, belki etmeyeceğini söylüyor! Onun için sözleri Amerika namına değil, kendi namınadır. Mandanın ne olduğunu kendisi de bilmiyor! “Manda, siz ne derseniz odur!” diyor. Bu muhtırada mühim olarak manda meselesi vardır. Bunun hakkında müdâvele-i efkâr etmezden evvel on dakika istirahat edelim [Saat: 3 25].

Müteakib celsede — İlk söz Vasıf Bey’indir, dedim. Vasıf Bey evvelâ, mandanın tarifi hakkında uzun beyânâtta bulundu. Diğerlerine sözü bıraktı. Tekrar söz aldı ve “bir kere esas itibarıyla mandayı kabul edelim de şerâit hakkında bi’l-âhire görüşürüz” dedi.

Azadan Macit Bey namında bir zat — Heyet-i umumiyece asıl müzakere edilecek mesele şimdiden sonra yalnız yaşayabilecek miyiz, yaşayamayacak mıyız, mandayı ne şekil ve surette anlayarak mandaterle ne suretle görüşeceğiz? Mandater kim olacaktır? Asıl mesele budur, tarzında beyânâtta bulundu. Ben, makam-ı riyâsetten — “Zannederim bu rapordan iki nokta-i nazar tezâhür ediyor: Bunların birincisi; devletin dahilî ve haricî istiklâlinden vazgeçememesi ve ikincisi de devlet ve milletin haricin tazyikat-ı muzırrasına karşı bir muâvenet ve müzâheret ihtiyacında bulunup bulunmamasıdır. Asıl tereddüdü mûcib olan nokta budur. Müsaade buyurulursa, bu noktayı, teemmül için teklif encümenine havale edelim. Bi’l-âhire huzur-ı âlilerine arz edelim. Herhalde dahilî ve haricî istiklâlimizi kaybetmek istemiyoruz” dedim. Bunun üzerine söz alan Bekir Sami Bey: “Deruhde ettiğimiz vazife gayet ağır ve mühimdir; beyhude münakaşata hasredecek hiçbir dakikamız yoktur. Bu muhtıramızı müzakere edelim ve serian, vakit geçirmeksizin bir karar ittihâz edelim” dedi. Ben, makam-ı riyâsetten, “Bu meseleyi encümen reisi olmak dolayısıyla izah edeyim (ben aynı zamanda teklif encümeni reisi idim): Bu muhtıra muhteviyâtı encümende okundu ve birçok müzakere ve münakaşa edildi; fakat kat’î karar verecek tarzda kanaat tahassul etmedi; evvelce heyet-i umumiyede okunmaksızın teklif encümenine havale edilmişti. Bu sebeple bir defa da burada okunup heyet-i umumiyenin nokta-i nazarı taayyün ettikten sonra tekrar teklif encümenine havale edilerek kat’î kararı vermek istemiştik” dedim. İsmail Fazıl Paşa (merhum) da söz alarak şu beyânâtta bulundu: “Bekir Sami Bey’in fikrine iştirak ederim. Kaybedecek vaktimiz yoktur, esasen mesele de basitleşmiştir: Tam istiklâl mi yoksa manda mı kabul edeceğiz? Tespit edeceğimiz karar budur. Böyle mühim ve ehem olan bir meseleyi tekrar encümene ve ondan sonra tekrar heyet-i umumiyeye havale ile vakit geçirmeyelim, iş uzar. Zamanımız kıymettardır. Buna bugün, yarın yahut öbür gün her halde heyet-i umumiyede bir karar verelim. Encümende vakit geçirmeyelim. Çünkü pek ruhlu bir meseledir.”

Bunu müteakib Hâmi Bey söz alarak İsmail Paşa Hazretleriyle Bekir Sami Beyefendi’nin fikirlerine iştirak ettiğini söyledikten sonra “her halde bir müzâherete muhtacız ve bunun en iptidaî delili de, vâridât-ı devletin ancak borcumuzun faizine tekabül edebilmesidir!” buyurdular.

Bundan sonra, Raif Efendi manda aleyhinde söz söyledi. İsmail Fazıl Paşa ona cevap verir tarzda uzun beyânâtta bulundu. Ondan sonra tekrar Bekir Sami Bey söz söyledi ve dedi ki: “İsmail Fazıl Paşa Hazretlerinin tamamıyla iştirak ettiğim beyânâtına yalnız bir şey ilâve edeceğim: Kırım Muharebesi’nde galip sıfatıyla çıkarak iştirak etmiş olduğumuz Paris Kongresi’ndeki müttefiklerimizin bize tahmil etmiş oldukları şerâit-i malûme ile bu şimdi okunan muhtıradaki metâlibimiz mukayese edilecek olursa, hangisinin daha çok muhill-i istiklâl olduğu anlaşılır zannederim!”

Bekir Sami Bey’den sonra Hâmi Bey ve Hâmi Bey’den sonra da Refet Bey (Refet Paşa) söz söylediler. Refet Bey’in beyânâtı aynen şu idi: “Mandanın istiklâli ihlâl etmeyeceği muhakkak iken bazı rüfekamız –müstakil mi kalacağız, yoksa mandayı mı kabul edeceğiz?– tarzında bir takım mütâlaalar dermeyan ediyorlar! Onun için her şeyden evvel mandanın ne olduğu anlaşılmalıdır. Mamafih mandadan bahsetmezden evvel de efkârı gıcıklayan bu raporda, bu tâbirin ne suretle telâkki edilmiş olduğunu anlamak lâzımdır. Fazıl Paşa Hazretleri “istiklâli muhafaza şartıyla manda” buyuruyorlar. Hâmi Beyefendi tarafından manda hakkında verilmiş olan muhtıra iki kısma ayrılıyor: Bir esbâb-ı mûcibe kısmı var, ondan sonra bir de mandanın tarifine ait kısım var... Manda meselesini bunlardaki nokta-i nazarlara göre muhakeme için evvelâ bir noktayı anlamak isterim; bu muhtıra muhteviyâtı heyet-i umumiyece müzakereye vaz’edilmiş midir, edilmemiş midir?” İsmail Fazıl Paşa: “Su-i tefehhümü mûcib olduğundan biz üçümüz –yani Fazıl Paşa, Bekir Sami ve Hâmi Beyler– bu muhtırayı istirdâd ediyoruz. Keen-lem-yekün addettik” dedi (bu muhtıranın müsveddesi de, tebyîzi de kendilerinde kalmıştır.)
Riyâsetten — “Muhtıra istirdâd olunmuştur” dedim.

Muhtıranın istirdâd edilmiş olmasına rağmen, söz alan Refet Bey zabıtnâmede beş altı sahife yer tutan belîğ bir nutuk îrâd etti. Bu nutuktan aynen zabıtnâmeden aldığım bazı cümleler, hatibin maksadını izaha kifayet edecektir, zannederim!

Refet Bey diyordu ki: “Bizim, Amerika mandasını tercih etmekten maksadımız, bütün cemiyetleri esir eden, kalpleri, vicdanları söndüren İngiliz mandasından kurtulmak ve sakin ve milletlerin vicdanlarına riayetkâr Amerika’yı kabul etmektir. Yoksa asıl iş para meselesi değildir. ………………………………………………………………………………………………………. ……………… Lâf itibarıyla, manda ile istiklâl biribirine mâni şeyler değildir. Yalnız, eğer biz hakikatte kuvvetli olmayacak olursak, işte o zaman mandanın altında eziliriz ve o zaman manda bizim için muhill-i istiklâl olur. Bir de diyelim ki biz haricî ve dahilî bir istiklâl-i tâm isteriz! Fakat acaba kendi başımıza yapabilecek miyiz? Yapamayacak mıyız? Ondan evvel, acaba bizi kendi başımıza bırakacaklar mı, bırakmayacaklar mı? Bunu düşünelim! Şurası muhakkaktır ki, bugün bizi İngiltere, Fransa, İtalya ve Yunanistan taksim etmek istiyorlar; fakat eğer biz, bugün bir devletin kefaleti altında bir sulh akdedecek olursak ileride, müsait şerâit altında bulunur bulunmaz hemen döner ve kendi faydamızı temîn ederiz. Lâkin eğer menfîbir vaziyet hâsıl olacak olursa, acaba büsbütün ziyan etmiş olmayacak mıyız? ................................................................. ……………………………………………………………………………………………………......

Her halde bir Amerika kefaletini kabul etmek mecburiyetindeyiz. Yirminci asırda beş yüz milyon lira borcu, harap bir memleketi, pek münbit olmayan bir toprağı ve ancak on, on beş milyon lira vâridâtı olan bir kavim için bir müzâheret-i hariciye olmaksızın idâme-i hayat etmek imkânı olamaz! Eğer bundan sonra da bu halimizde kalır ve haricî bir muâvenet sayesinde terakki edemeyecek olursak, ihtimal, âtide Yunanistan’ın bile taarruzlarına karşı kendimizi müdafaa edemeyiz...

Allah muhafaza buyursun, eğer İzmir Yunanistan’da kalsa ve aramızda bir muharebe açılsa, düşmanımız, Yunanistan’dan vapurlarla asker getireceği halde acaba biz Erzurum’dan hangi şimendiferlerle nakliyatımızı yapabileceğiz? Binâenaleyh, Amerika mandası her şeyden evvel bir kefil ve müzâhir bulmak için lâzımdır.” Hatip sözlerini şu cümle ile bitirdi: “Eğer bu ma’rûzâtımla müzâkerât-ı âtiye için bir mukaddeme yapabildimse müteşekkirim.”
Efendiler, bu parlak ve mahirâne nutkun, dinleyenlerin fikir ve kanaatleri üzerinde yapabileceği dalâletkâr tesirin derecesini sühûletle takdir buyurursunuz... Efkârın, bunu takip etmesi muhtemel olan aynı fikirdeki hatiplerin nutuklarıyla büsbütün tesemmüm etmesine meydan vermemek ve suret-i hususiyede tenvîr ve irşada zaman bulabilmek için, derhal “on dakika istirahat edelim efendim” diyerek celseyi tatil ettim (Saat: 5 30’da).

Efendiler, bu nutkun son cümleleri câlib-i dikkattir. Refet Beyefendi, Yunanlıları İzmir’de muvakkat telâkki ediyor ve hâl-i harpte olduğumuzu kabul etmiyor. Yunanlılar İzmir’de kalırsa ve hâl-i harbe girilirse başa çıkamayacağımız kanaatinde bulunuyor.

Bundan sonraki celsede Bursa murahhaslarından Ahmet Nuri Bey, manda aleyhinde uzun beyânâtta bulundu. Hâmi Bey buna daha uzun beyânâtla cevap verdi ve hakikaten pek uzun olan diskurunun sonlarına doğru beyânâtını şu ma’lumâtı ita ederek teyid ediyordu:

“Fakat şimdi biraz da işin kat’î bildiğim bir cihetinden bahsedeceğim. Meselenin bu safhasında alâkadar olan zat ile şahsen temas ettiğimden sözlerim tahminî değil, kat’îdir. İstanbul’dan hareketimden evvel Sadr-ı Sâbık İzzet Paşa Hazretlerini ziyarete gitmiştim. Her halde bir manda ihtiyacında bulunduğumuza kendileri de kani idiler. Bendenizden de bu husustaki fikrimi sordular, ben de düşündüklerimi arz ettim. Birkaç gün sonra bendenizi çağırtıp şu meseleyi izah ettiler. Suriye ve Adana havalisinde dolaştıktan sonra İstanbul’a gelip siyasî fırkaların nokta-i nazarlarını istîzâh ile meşgûl olan Amerika Tahkikat Heyeti azası, İzzet Paşa’yı konağında ziyaretle Anadolu’daki teşkilât-ı milliyenin Türk milletini temsil ettiğine kani olduklarını ve paşayı da –yani İzzet Paşa’yı– bu işin müteşebbisi bildiklerini söylemişler ve: “Eğer siz Erzurum ve Sivas Kongrelerine Amerikan mandasını talep ettirecek olursanız, Amerika da Osmanlı mandasını kabul edecektir” demişler; Paşa, bunu bendenize izah ettikten sonra, bu milletin bir harbe daha kudreti kalmadığından ve her halde böyle bir çareye tevessül mecburiyetinde bulunduğumuzdan bahsetti ve Sivas’a gittiğim zaman oradakilere bu vaziyeti anlatmaklığımı tavsiye buyurdu. İzzet Paşa’nın kanaati de bu suretle talep edilecek bir mandanın yüzde doksan ihtimal-i kabulü bulunduğu ve yalnız bizim için birtakım şerâit dermeyanı zarurî olduğu merkezindedir. Hatta Paşa, Amerika için milletin arzusuna istinâd etmeden mandayı kabul etmek mümkün olmadığından, Kongre’miz tarafından izhâr edilecek arzunun Avrupa devletlerine karşı Amerika lehinde bir nokta-i istinâd olacağını da söyledi. Bendeniz bu meseleyi İstanbul’dan şifre ile Erzurum’da Rauf Bey’e bildirdim.” “Mandanın cisminden ziyade ismine itiraz edenler beyhude telâş ediyorlar, kelimenin ehemmiyeti yoktur. Ehemmiyet, işin hakikatinde ve mahiyetindedir. Manda altına girdik demeyelim de isterlerse (devlet-i ebed-müddet olduk!) diyelim.”

Bu son söze cevap verenler meyânında Hüsrev Sami Bey’in şu sedası işitildi: “Fakat bizim bu mesâiden maksadımız, kendimizi müdafaa ile millet-i ebed-müddet olduğumuzu isbât etmektir!” Hâmi Bey, buna, bir ricât ima eder tarzda cevap verirken, Kara Vasıf Bey söz aldı ve o günkü ictimâın nihayetine kadar beyânâtta bulundu. Vasıf Bey’in uzun sözlerinin kısasını, zabıtnâmede aynen mazbût olan şu cümlelerle enzâr-ı âliyenize vaz’ ediyorum: “Bütün devletler bizi tamamen müstakil bile bırakacaklarını söyleseler yine müzâherete muhtacız. (Vasıf Bey sözlerinin mebâdisinde mandaya, müzâheret ismini verelim demişti). Dört yüz ilâ beş yüz milyon lira borcumuz var. Bu parayı kimse kimseye bağışlamaz; bize bunu ödeyiniz, diyecekler. Halbuki bizim vâridatımız bunun faizine bile kâfi değildir. O zaman müşkil bir vaziyette kalacağız. Bunun için müstakil yaşamaya vaziyet-i maliyemiz müsait değildir. Sonra, yanı başımızda, bizi taksim etmeyi emel edinmiş hükümetler var. Onların ihtirâsâtına karşı mahvoluruz! Parasız, ordusuz ne yapabiliriz? Onlar tayyare ile havada uçuyorlar, biz henüz kağnı arabasından kurtulamıyoruz. Onlar dretnot yapıyor, biz yelkenli bir gemi yapamıyoruz; bu haller ile bugün istiklâlimizi kurtarsak bile yine günün birinde bizi taksim ederler.” Vasıf Bey hitabesini şu sözlerle bitiriyordu:

“…………… İstanbul’daki Amerikalılar (mandadan korkmayınız, Cemiyet-i Akvâm Nizamnâmesi’ne dahildir) diyorlar. İşte bütün bu esbâba mebni İngiltere’yi kendimize daimî düşman ve Amerika’yı da ehven-i şer addediyorum. Eğer tasvip ederseniz buradan İstanbul’daki mümessile bir mektup yazıp gizlice bir heyet göndermek için bir torpido isteyebiliriz”.

Eylül’ün dokuzuncu Salı günkü ictimâda, manda meselesine temas eden Rauf Bey’in mazbût beyânâtı aynen şudur: “Bu manda meselesi hakkında şimdiye kadar gerek matbûat ve gerekse sâir tarafından birçok sözler söylendi. Vâkıâ heyet-i âliye, müzâheret-i hariciye esasını kabul buyurdu ise de bu müzâhereti kimden isteyeceğimiz tasrih edilmedi; Amerika olduğu ima tarîkiyle anlatılıyorsa da benim kanaatimce doğrudan doğruya zikrinde bir mahzur olamaz.”

Erzurum Kongresi hiçbir suretle manda kabulü hakkında karar vermiş değildir

Bu sözlerden, Rauf Bey’in telâkkisiyle, gerek Sivas Kongresi Heyeti’nin ve gerek Erzurum Kongresi Heyeti’nin telâkkiyâtı arasında bir su-i tefehhüm olduğuna şüphe yoktur. Rauf Bey’in telâkkisini tefsir eden bu beyânâtının, gerek Erzurum ve gerek Sivas Kongreleri beyannâmelerinin yedinci maddesindeki tarz-ı tahrirden neş’et ettiğine hükmolunabilir. Fi’l-hakika bu maddenin tarz-ı tahririnde ihtimal ki mandacılıkta pek ileri giden ve nâmütenahî propagandalarıyla efkâr-ı umumiyeyi dûçâr-ı zaaf edenleri iskât ve belki bundan daha ziyade onların müddealarına bir cevap olmak üzere bir nev’î hususiyet vardır. Madde muhteviyâtı mantık dairesinde tetkik ve mütâlaa olununca ne manda ve ne de Amerika’nın mandaterliğini talep fikri mevcut olmadığı tahakkuk eder. Bu noktayı vâzıhan irâe için mevzu-i bahis maddeyi aynen hatırlatmak isterim:

Madde: 7– Milletimiz, asrî gayeleri tebcîl ve fennî, sınaî ve iktisadî hal ve ihtiyacımızı takdir eder. Binâenaleyh devlet ve milletimizin dahilî ve haricî istiklâli ve vatanımızın tamamiyeti mahfûz kalmak şartıyla altıncı maddede musarrah hudut dahilinde milliyet esaslarına riayetkâr ve memleketimize karşı istilâ emeli beslemeyen herhangi devletin, fennî, sınaî, iktisadî muâvenetini memnuniyetle karşılarız ve bu şerâit-i âdile ve insaniyeyi muhtevi bir sulhun da acilen takarrürü selâmet-i beşer ve sükûn-ı âlem namına ahass-ı âmâl-i milliyemizdir.

Efendiler, bu maddenin hangi noktasında manda ve mandaterin Amerika olacağı fikri vardır? Olsa olsa “herhangi devletin fennî, sınaî, iktisadî muâvenetini memnuniyetle karşılarız” sözlerinden manda fikrine zâhib olanlar bulunabilir. Fakat mandanın mâna ve medlûlü bu olmadığı muhakkaktır. Her zaman ve bugün dahi bu sarahat dairesinde vuku bulacak muâvenetleri maa’l-memnuniye karşılamaktayız ve karşılarız. Nitekim Ankara-Ereğli ve Keller-Diyarbekir şimendiferlerinin inşası için bir İsveç grubunun ve Kayseri-Sivas-Turhal hatlarının inşası için de bir Belçika grubunun fennî, sınaî, iktisadî muâvenetini memnuniyetle kabul ettik ve meselâ Ankara şehrinin ve diğer Anadolu şehirlerimizin bir an evvel inşalarında ve alelumum diğer şimendifer hatlarımızın, yollarımızın, limanlarımızın inşaları teklifinde bulunacak ecnebi sermayedarânının muâvenetlerini maa’l-memnuniye kabul ederiz. Yeter ki memleketimize sermaye getireceklerin devlet ve milletimizin dahilî ve haricî istiklâlini ve vatanımızın tamamiyetini ihlâle ma’tûf muzmerrâtı olmasın. Bu maddede münderic olan “milliyet esaslarına riayetkâr ve memleketimize karşı istilâ emeli beslemeyen herhangi devlet” ifadesinden Amerika Devleti manası çıkarılmaya da mahal yoktur. Çünkü bu esaslara riayetkâr dünya devletleri meyânında yalnız Amerikalılar değildir. Meselâ İsveç Devleti, Belçika Devleti aynı vasıfta devletler değil midir? Bu devletlerden herhangi birinin mandaterliği de mevzu-i bahis olabilir mi? Bir de eğer Amerika Devleti’ne bir ima yapılmak istenseydi “herhangi devletin” yerine “bir devletin” veya hiç olmazsa sadece “devletin” kelimesiyle iktifâ edilmek lâzım gelirdi. Binâenaleyh maddenin izah ettiği şerâit dahilinde fennî, sınaî, iktisadî muâvenetin hüsn-i telâkkisi umum devletlere şâmil olduğu sarîhtir.

Efendiler, bu manda meselesi hakkındaki nokta-i nazarımın, –ki bundan evvel câri ve bu dakikada heyet-i âliyenizin de ıttılâı dahilinde bulunan bunca muhhaberât ve münakaşatımızla sâbit olmuştur– aylardan beri gece gündüz beraberimde bulunan bir arkadaş tarafından hâlâ anlaşılmamış olduğuna hükmolunabilir mi? O halde Rauf Bey, ya esasen benimle hem-fikir değildi veyahut hem-fikir idi de Sivas’ta İstanbul’dan gelenlerle mülâkattan sonra tebdil-i fikir etmiş oluyor. Burasını kestirmek bence müşkildir. Şimdi biraz daha Rauf Bey’i dinleyelim, Rauf Bey, şu suretle sözüne devam ediyor:

“Mütarekenin bidayetinde Almanlar sulhu imza etmeyecek zannolunurken İngiliz matbûatı bazı ifşaatta bulundu. Bunun birinci kısmı Almanya’nın sulhu imza edeceğine dairdi. Bu tahakkuk etti. İkinci kısmı da Türkiye’nin taksimine dairdi. Bu hamdolsun tahakkuk etmedi. Bu kısımda konferansın kararı mûcibince Kızılırmak’ın şark tarafı Ermenistan addedilerek Amerika himayesine veriliyor, belki Gürcistan’la Azerbaycan da Amerika’ya bırakılıyor deniliyordu. Kızılırmak’ın garbındaki arazi de İzmir ve İstanbul müstesna olmak üzere mahreci Antalya olarak Türkiye’yi teşkil ediyordu. Bu kısmın şimali, İtalya ve Fransız ve cenubu da İngiliz himaye ve idâresine veriliyordu. İzmir’in işgali bu ifşaatın doğruluğunu isbâta başladı. Binâenaleyh bu tehlike karşısında memleketimize karşı en bî-taraf vaziyette bulunan Amerika’nın müzâheretini kabule mecburuz. Ben bu kanaatteyim.”
Rauf Bey’in fikrini anlamak için bundan sonra daha çok devam eden sözlerini dinlemeye bilmem ki ihtiyaç kaldı mı?

Efendiler, pek uzun ve münakaşalı devam eden bu manda müzakeresi, tarafdârlarını iskât edecek mutavassıt bir çare ile hitam buldu. Hem de bu çareyi teklif eden yine Rauf Bey oldu: “Amerika’da senelerden beri aleyhimizde yapılmakta olan menfî propagandaların tevlîd ettiği cereyân-ı efkârı tashih için her şeyden evvel Amerika Kongresi’nden memleketimizi tetkik edecek ve hakikati görecek bir heyeti davet etmek”. Bu teklif ittifak-ı ârâ ile kabul olundu. Kongre Divanı Riyâseti’nin imzalarıyla bu yolda bir mektup tesvîd olunduğunu hatırlıyorsam da bu mektubun gönderilebilip gönderilmediğini pek iyi hatırlamıyorum. Esasen bu mektuba suret-i mahsusada ehemmiyet atfetmiş değildim.

Efendiler, küçük bir istitrâd yapayım. Vesika olarak mürâcaat ettiğim kongre zabıtnâmesi, Divan-ı Riyâset Kâtipli’ğinde bulunan Afyonkarahisar Murahhası Şükrü ve manda lehinde nutuklarını dinlediğimiz Hâmi Beyler tarafından tutulmuş ve Hâmi Bey’in yazısıyla muntazam bir deftere tebyiz olunmuştur.

Efendiler, Kongre 11 Eylül’de hitam buldu. 12 Eylül’de Sivas ahalisinin de huzuruyla açık bir celse yapılarak bazı nutuklar îrâd edildi. Kongre müzâkerâtı esnasında mühim olarak Meclis-i Mebusan’ın tesrî’-i intihâbı ve mahall-i ictimaı neresi olmak lâzım geleceği hususâtına temas edildi. Fakat şimdi izahına başlayacağım mesâil kongre müzâkerâtını kısa kesmeyi icap ettiriyordu. Bu son noktalarla bi’l-âhire Heyet-i Temsiliye iştigal etti.

Sivas Kongresi'ni akim bırakmak teşebbüsleri

9 Eylül 335 günü toplanmış olan bazı ma’lumât Kongre’ye şu suretle izah edildi: “Eskişehir ve Afyonkarahisarı’ndaki İngiliz kuvvetleri taz’îf edildi. General Milne Konya’ya geldi. Konya Valisi Cemal Bey ve Ankara Valisi Muhittin Paşa muhalefette tereddüt ediyorlar. Yeni Kastamonu Valisi Ali Rıza Bey de tıpkı Cemal Bey fasîlesinden bir adammış. Rüfeka-yı kirâmın böyle vaziyetler karşısında şiddetle hareket tarafdârı olduğunu bildiğimden serî ve şedîd tedâbîr ittihâzını Fuat Paşa’dan ricâ etmiştim. Fuat Paşa da Kongre’nin kendisine olan itimâdına istinâden Kongre namına icap eden tebligat ve teşebbüsâtta bulunmuştur. Bu tarz-ı hareketin heyet-i âliyenizce kabul edilmesini ricâ ediyor. Fuat Paşa, valilere şedîd ihtaratta bulunuyor. Mıntıkalara ümerâ-yı askeriyeden millî kumandanlar tayin ediyor ve bu kumandanlara millet namına her nev’î salâhiyet bahşedilmiştir diyor”. Kongre teklifi kabul etti. Bunu müteakib şu yolda izâhâta devam ettim:

“Buraya Galip Bey isminde bir vali tayin edilmiş, geliyormuş, fakat bunun Harput Valisi Ali Galip Bey mi yoksa Trabzon Valisi Mehmet Galip Bey mi olduğu anlaşılamadı. Fakat biz başka bir ma’lumâta dest-res olduk. Mister Noell isminde bir İngiliz binbaşısı Bedirhanîlerden Kâmran, Celâdet ve Cemil Beylerle beraber maiyetinde on beş kadar Kürt atlısı olduğu halde Malatya’ya gelmiş ve Mutasarrıf Bedirhanî Halil Bey tarafından istikbâl edilmişlerdir. Harput Valisi de zâhiren bir posta hırsızını takip bahanesiyle otomobille Malatya’ya gelmiştir. Bu maksatla bunlara Hısnımansur’daki müfreze de verilmiştir. Maksatlarının Kürtleri, Kürdistan teşkili vaatiyle aleyhimize ve bize karşı su-i kast icrasına sevk etmek olduğu anlaşılmış ve mukabil tedâbîre de tevessül edilmiştir. Meselâ valiyi ve diğerlerini tevkif ettirmek istiyoruz. Malatya Mutasarrıfı da Kürt aşâirini Malatya’ya davet etmiştir. Bu vaziyet üzerine 13. Kolordu mıntıkasında faaliyete girdik. İcap eden tedâbîr ittihâz edilmiştir. Yarın akşam Harput’tan sevk edilen bir müfreze-i askeriye erbâb-ı fesâdı tenkîl edecektir. Buradaki Kolordu Kumandanı da lâzım gelen tedâbîri ittihâz etmiştir. Malatya ve diğer mahallere de lâzım gelen emirler verilmiştir.”

Efendiler, hemen Sivas Kongresi’nin bütün müddet-i cereyânınca sinirlere gerginlik verecek mahiyette haberler almaktan hâli kalmıyordum. Ancak aldığım bütün ma’lumâtı olduğu gibi Kongre Heyeti’ne arz etmekte faydadan ziyade mahzur tasavvur ediyordum. Gördünüz ki şimdi izah edeceğim vechile hakikaten tehlikeli addedilebilecek mahiyette olan Ali Galip meselesinden de bahsederken ihtiyatkâr bir lisan kullanmayı tercih etmiştim. Bence en mühim mesele her nev’î müşkilât ve mehâlike rağmen Sivas Kongresi’nin neticeli mukarrerâtla müzâkerâtını bir an evvel ikmâl etmiş olmak ve bu mukarrerâtı memlekette tatbike girişmek idi. Bu arzum husûl buldu. Bütün memlekete şâmil millî teşkilât nizamnâmesinin ve Umumî Kongre beyannâmesinin der-akab tab’ı ve neşr ü ta’mîmi esbâbına tevessül olundu. Yalnız me’mûlün fevkinde yeni hâdisât karşısında kalındığından Kongre’nin hitam bulmuş olmasına rağmen Kongre Heyeti’nin yeni vaziyetler inkişaf edinceye kadar Sivas’ta kalmalarını münasip gördüm ve icap ederse daha kuvvetli fevkalâde bir kongre akdi için de istihzaratta bulundum. Ali Galip’in firârı üzerine Kongre Heyeti’ni Sivas’ta alıkoymaktan sarf-ı nazar edildiği gibi, Ferit Paşa Kabinesi’nin sukutu üzerine fevkalâde kongre akdine de ihtiyaç görülmedi (Vesika: 55).$kitap$, 1965) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 9, $kitap$Ali Galip Hâdisesi$kitap$, $kitap$Şimdi Efendiler, mücadele tarihimizde mühim bir vaka teşkil eden Ali Galip meselesi hakkında müsaade buyurursanız biraz tafsilât vereyim:

Efendiler, daha Temmuz bidayetinde, Erzurum’da bulunduğum zaman Celâdet ve Kâmran Âli isminde iki şahsın ecnebiler tarafından, külliyetli para ile Dersaadet’ten Kürdistan’a gönderileceği, bunların tesvîlât ve aleyhte tahrikâta memur oldukları ve bir iki gün zarfında hareket etmiş veyahut edecekleri istihbâr edildi. Bu haber üzerine, bunların, dağdağasız tarassud ve derdestleri lüzumunu 3 Temmuz tarihinde Diyarbekir’da 13. Kolordu Kumandanı’na ve ayrıca Erkân-ı Harbiye Reisi olan Halit Bey’e ve Canik Mutasarrıfı’na bildirdim.

20 Ağustos’ta, 13. Kolordu Kumandanı’na verdiğim emirde, mevzu-i bahis insanların İstanbul’dan hareket eylediklerinin bildirildiğini ve ittihâz olunacak tedâbîr meyânında hassaten Mardin İstasyonu’nda sıkı bir murakabe tesisinin muvâfık olacağını yazdım.

Sivas Kongresi’nin ikinci günü yani 6 Eylül tarihinde, “Bedirhanî ailesinden Celâdet ve Kâmran ile Diyarbekirlı Cemilpaşazade Ekrem namlarında üç şahsın, refakatlerinde vaktiyle Diyarbekir vilâyetinde aleyhimizde propaganda yapan bir ecnebi zâbiti bulunduğu halde, silâhlı Kürtler muhafazasında olarak Elbistan ve Arga üzerinden Malatya’ya geldikleri ve Mutasarrıf, Belediye Reisi taraflarından istikbâl edildikleri 13. Kolordu’nun iş’ârından anlaşılıyor.” 15. Kolordu Kumandanı Kâzım Karabekir Paşa’nın 3. Kolordu Kumandanlığı’na buna dair gönderdiği 6 Eylül 35 tarih ve 529 numaralı şifresinde verilen ma’lumâtta “ecnebi zâbitinin, Türk, Kürt ve Ermeni nüfusunu tetkik etmek üzere hükümet-i merkeziyenin müsaadesiyle dolaştığını söyledikleri, Malatya’da bulunan süvari alayı, mevcudu az olduğundan bunları tevkife cesaret edemediği, maahaza bunların derhal tevkifi için İstanbul’a mürâcaat edildiği 13. Kolordu’dan bildirilmiştir. Bu adamların ne maksat ve ne vazife için nereleri gezecekleri hakkındaki ma’lumâtını Harput Valisi’nden sordum.” denilmekte idi (Vesika: 56). Harput Valisi Ali Galip Bey’dir. Bu adamların ne maksatla geldikleri 3 Temmuz tarihinden beri malûmumuzdur. Beş on müsellah Kürde karşı bir süvari alayının mevcudu az görülmüş, tevkifine cesaret edilememiş. Asıl câlib-i hayret olan cihet, bunların tevkifi için İstanbul’a mürâcaat edilmiş olduğu haberidir!

Bu küçük ve ehemmiyetsiz gibi görünen noktaları, o zamanki vaziyeti görüşte şâyân-ı dikkat telâkki ve zihniyet farkları gösterdiği için kayıt ve işaret ediyorum.

Diyarbekir’de, 13. Kolordu Kumandanı’nın tarz-ı hareketi, mûcib-i iştibâh görüldüğünden, doğrudan doğruya bu Kolordu’nun Erkân-ı Harbiye Reisi’ne, 3. Kolordu Kumandanı’nın imzasıyla 7 Eylül 335 tarihinde yazılan (zata mahsus) şifrede, Vali Galip, Malatya Mutasarrıfı Halil ve Kâmran ve Celâdet ve Ekrem Beylerle beraber İngiliz Binbaşısı’nın behemehâl tevkif ve Sivas’a sevk edilmeleri için, Elaziz’de bulunan 15. Alay Kumandanı İlyas Bey’in bizzat emrinde altmış kadar atlı ve ester-süvârın en geç olarak 9 Eylül’de Harput’tan Malatya’ya hareketi için –tesrî’an li’l-maslaha– doğrudan doğruya tebligat yapıldığı bildirildi ve müfrezenin sür’at-i hareketinin temîni ricâ edildi. 8 Eylül’de, Sivas’tan da bir otomobil ile bazı zâbitân gönderileceği ma’lumâtı verildi (Vesika: 57).

Diyarbekir’dan, Erkân-ı Harbiye Reisi’nin 7/8 Eylül 335 tarihiyle bana gönderdiği şifrede “tevkif hakkındaki arzuya muttali oldum. Bu bâbda Kumandan Bey’in emir vereceğini hiç zannetmiyorum. Çünkü havâss-ı askeriyelerine tamamen vâkıfım. Tarafımdan vuku bulacak tebligatı ise tamamen icrada tereddüt ederler. Bu bâbda İstanbul’la muhaberedeyiz. Bu hale göre icrâ-yı icabı, menût-ı rey-i âlileridir. Şifre kaleminin 357 numarasıyla arz edilmiştir.”

Elaziz’deki Alay Kumandanı İlyas Bey’den K.O.13 Kumandanı ’ nın emrine cevâben gelen 8 Eylül tarihli telgrafta da “Kolordu’dan aldığım emir üzerine hareketim tehir edilmiştir. Kolordu’nun muvafakati olmadan, buradan hareket etmekliğim münasip olmayacağından hareket emrimin Kolordu’dan tebliğine delâlet buyurunuz” denilmekte idi (Vesika: 58).

Halit Bey’e der-akab verdiğim cevap, aynen şu idi:

Zevât-ı malûmenin habâseti sâbit olmuştur. Hükümet-i merkeziye ……….. bu habâsette müşterektir. Oradan emir beklemek, düşmana fırsat vermektir. Bu bâbda, tebligatımızda hiç kimseyi tereddüde sevk etmeyecek surette derhal emir vermek, vakit geçirmemek lâzımdır. Kumandanın tereddüt edeceğine ihtimal veriyorsanız, zât-ı âliniz tarafımızdan Elaziz ve Malatya’daki alay kumandanlarına vuku bulmuş tebligatımızın icrasını bildiriniz. Lüzum-ı hakikî varsa, kumandayı münasip gördüğünüz fırka kumandanlarından birisi deruhde etsin! Teenni zamanı geçmiştir. icrâât cevâbınıza muntazırız kardeşim.

Alay Kumandanı İlyas Bey’e de aynı tarihte, bizzat şu emri verdim: “Zevât-ı malûmenin hıyaneti tahakkuk etmiştir. İstanbul’daki hükümet-i merkeziye dahi bunların hıyanetinde müşterektir. Kolordunuz kumandanının, bu hususta istîzân etmesi ve cevap alamaması vârid-i hâtırdır. Binâenaleyh meselenin hallini ve temînini zât-ı âlinizden beklerim. Cevâbınıza muntazırım efendim. Malatya’daki icrââtınızı müteakib lüzum hâsıl olursa Sivas’ta bize iltihak edersiniz. Mustafa Kemal”. Şifre haricindeki imza da K.O.3 Erkân-ı Harbiye Reisi Zeki Bey’in idi.

Malatya’da bulunan Süvari Onikinci Alay Kumandanı’nı da 7/8 Eylül gecesi, bizzat telgraf başına çağırmış ve görüşmekte idim. Alay Kumandanı Cemal Bey’den vaziyet ve kuvveti hakkında ma’lumât aldım. Gelenlerin beraberlerindeki müsellah Kürtlerin “on beş yirmi kişi kadar” olduğunu ve alayın da merkezde “ancak o kadar kuvveti” bulunduğunu söyledi. Ben kuvveti kâfi gördüm. Hatta süvari ve topçu alayının yalnız zâbitleri kâfi gelebilirdi.

Yalnız hususî vaziyet ve hâlet-i ruhiyeyi anlamak istiyordum.

Bunun üzerine telgraf mükâlemesi şöyle cereyân etti:

“Ben — Vali Galip Bey, İngiliz Binbaşısı ve Kâmran ve Celâdet ve Ekrem Beylerin kâffesinin müdebbirâne bir tertiple bu gece tevkifleriyle Sivas’a tahrikleri elzemdir. Vaziyetiniz bunu yapmağa müsait midir? Size buradan ve Harput’tan muâvenet yetiştirilecektir.

Cemal Bey — Valiyi de beraber mi?

Ben — Bilhassa, evet!
Cemal Bey — Arz ettiğim vechile vaziyet ve kuvvetim buna gayr-i müsaittir. Kâmran, Celâdet ve Ekrem Beylerin tevkifleri hakkında 13. Kolordu Kumandanı’yla muhabere cereyân etti. Neticesinde, şimdilik tevkifleri vaziyetin nezaketi hasebiyle muvâfık olamayacağı hakkında emir de vürûd etmiştir” dedi.

Artık bu zatın daha ziyade üzerine varılamazdı. “Kendilerine hissettirmeksizin sıkı tarassudâtta bulundurunuz. Kolordunuzdan emir gelecektir. Hareket ederlerse, istikamet-i hareketlerini ve ne vasıta ile hareket edeceklerini derhal bildiriniz” talimatını vermekle iktifâ ettim (Vesika: 59).
8 Eylül günü Cemal Bey’den şifre ile “zevât-ı malûmenin hâlâ orada olup olmadıklarını ve tarassud tertibâtının derece-i emniyetini” sordum ve “kendisine günde iki defa rapor vermesini” emrettim.

Halit Bey’e yazdığım telgrafa ertesi günü (8 Eylül 335) aldığım cevapta, Elaziz’de Alay Kumandanı İlyas Bey’e emir verildiği ve bu emrin sureti bildiriliyordu (Vesika: 60).

Kolordu Kumandanı Cevdet Bey dahi, İlyas Bey’in 52 ester-süvâr ve iki mitralyözle 9 Eylül sabahı hareket ettiğini ve 10 Eylül akşamı Malatya’da bulunacağını bildirdi. 9 Eylül tarihli olan bu şifresinde “muhalefetlerle dolu bir muhîtte daha fazla icrâât yapmamak hususunda kendisini mazur göreceğimi” de beyan ediyordu (Vesika: 61).

9 Eylül’de, İlyas Bey müfrezesinden mâadâ, Aziziye’den iki süvari bölüğü, Siverek’ten Malatya’daki alaya mensup bir bölük dahi Malatya’ya tahrik edildi (Vesika: 62, 63, 64).

Vali Ali Galip’in ve Bedirhanîlerle, Cemilpaşazade’nin yaptığı propaganda tesirini izâle için Elaziz ve Dersim havalisi ile alâkası olduğu malûmum olan ve Kemah’ta bulunan Hâlet Bey’e (Sâbık Mebus) 9 Eylül’de Elaziz’e hareket ve Haydar Bey’le tesis-i irtibat etmesini yazdım (Vesika: 65). Ayın nihayetine doğru vâsıl oldu.

Van Valisi bulunan Haydar Bey de Elaziz vilâyetini deruhde etmek üzere Erzurum’dan tahrik edilmişti. Haydar Bey 15. Kolordu’ya mensup olup Mamahatun’da bulunan bir süvari alayıyla da irtibat tesis ederek icabında bu alayı Malatya istikametine tahrik edecekti.

Otomobil ile bazı zâbitânın da Malatya’ya sevk edileceğine dair bir kayıt vardı.

Fi’l-hakika, arkadaşlarımızdan, Recep Zühtü Bey, Üçüncü Kolordu yaveri sıfat-ı zâhiriyesiyle benden aldığı hususî talimatla, refakatinde bazıları olduğu halde 9 Eylül’de, otomobil ile Malatya’ya hareket etti. Maalesef, râkib olduğu otomobil yolların bozuk ve çamurlu olmasından Kangal’da kırılmış ve tam zamanında Malatya’ya yetişememişti. Kangal’dan sonra kâh araba ve kâh hayvanla gece, gündüz kat’-ı mesafe ederek Sivas’tan hareketinin dördüncü günü ba’de’z-zevâl Malatya’ya vâsıl olabilmişti. Recep Zühtü Bey’in verdiği raporlar vaziyetin tenvîrine çok hâdim olmuştu.

Efendiler, 10 Eylül günü geç vakit şu telgrafı aldık:

Mustafa Kemal Paşa Hazretlerinedir:

10.9.335 saat 2.00 sonrada bilâ-vukuât Malatya’ya muvâsalat olunmuştur.

Zevât-ı malûmenin kâffesi maalesef Kâhta istikametine firâr ettikleri, tafsilâtın müteakiben arz edileceği maruzdur.

Aynı günde ve fakat İlyas Bey’in telgrafından sonra da şu telgrafı alıyoruz:

Mustafa Kemal Paşa Hazretlerine:

Harput Valisi ile Malatya Mutasarrıfı ve İngiliz Binbaşısı ve hempâları olan ma’lûm eşhâs, Alay 15’in Elaziz’den hareketini ve kendilerinin tevkif edileceklerini haber alır almaz, bugün ale’s-sabah firâr etmişlerdir. Bunların Kâhta’daki Bedir Ağa nezdine gittikleri ve oradan tedârik edecekleri Ekrâd ile burayı basmaya gelecekleri mervîdir.

Bunların ve Bedir Ağa aşiretinin fenalığa cür’et ettikleri takdirde, takibat icrası hakkında Kolordu’dan emir alınmış, izleri takip edilmekte ve netice ayrıca arz edilecektir.

Alay 15 Kumandanı, maiyetindeki kuvvetle bugün saat 2.00 sonrada, Malatya’ya geldikleri maruzdur.

Aynı tarihte yazılmış olan bu iki telgraf, yan yana getirilerek tetkik olunursa şâyân-ı dikkat bazı noktaların nazara çarpmamasına imkân yoktur.

Süvari Alay Kumandanı Cemal Bey, tarafımızdan aldığı talimatı vechile ma’lûm eşhâsı sıkı ve emin bir surette tarassud altında bulunduracak ve günde iki defa rapor verecekti.

Eşhâs-ı merkume 10 Eylül günü ale’s-sabah kaçtıkları halde Cemal Bey, bu ma’lumâtı, ancak, İlyas Bey müfrezesinin muvâsalatından ve İlyas Bey’in raporundan sonra bildiriyor. Cemal Bey firârîlerin, İlyas Bey müfrezesinin Elaziz’den hareketlerini haber aldıklarını söylüyor. Halbuki telgrafhane Cemal Bey’in taht-ı tarassudunda idi.

Sonra, firârîlerin Ekrâd toplayıp Malatya’yı basacaklarının mervî olduğunu da ilâve ediyor. Bu noktalar, süvari alay kumandanı hakkında şüphe ve tereddüdü celp etmekten hâli değildir.

Bi’l-âhire alınan ma’lumâttan anlaşıldı ki, Ali Galip ve rüfekası 9 Eylül akşamı herşeyden haberdâr edilmişler. Ali Galip geceyi uykusuz hükümet dairesinde geçirmiştir. 10 Eylül’de maiyetlerinde birkaç jandarma ve müsellah Kürt olduğu halde, hükümet dairesinde toplanıyorlar, Sandık Emini’nin odasına giriyorlar, sandığı açıyorlar, beraber almak üzere altı bin lira sayıp bir kenara koyuyorlar ve sandığa vaz’ etmek üzere de şu senedi yazıyorlar:

İlyas Bey müfrezesinin, Malatya’ya yaklaşmakta olduğu anlaşıldığı bir sırada, Süvari Alay Kumandanı zâbitlere, Mutasarrıf’ın evini hedef gösteriyor. Mutasarrıf’ın evini sarıyorlar ve telefon tellerini kesiyorlar ve evi basıyorlar. Bu ameliyenin başladığını hisseden Halil Bey’in ailesi, hükümet dairesine haber veriyor. Hükümette, para almakla meşgûl olan Vali, Mutasarrıf ve refîkleri vaziyetten haberdâr olur olmaz havf ve telâş ile her şeyi unutup ayırdıkları parayı ve yazdıkları senedi olduğu gibi bırakıyorlar ve maiyetleriyle birlikte hazır bulunan atlarına binerek hemen firâr ediyorlar (Vesika: 66, 67).

Süvari Alay Kumandanı’nın ve Topçu Alay Kumandanı’nın, valinin geceyi hükümet dairesinde geçirmekte olduğunu bilmedikleri kabul edilemez.

Mutasarrıf’tan ziyade Vali’nin tevkifi mühim olduğu da meydanda idi. Binâenaleyh, ma’lûm eşhâsın firârında müsamaha olduğu muhakkaktır. En zayıf tefsire göre ma’lûm eşhâsın maiyetlerindeki beş on müsellah jandarma ve Kürt ile müsaademeden büyük fenalık çıkabileceği vehmi Malatya’dakileri –endirek– tedbire sevketmiş ve merkum eşhâsı ürküterek kaçırmayı tercih ettirmiştir, denilebilir.

10 Eylül’de İlyas Bey’e verdiğim talimatta başlıca zikrettiğim noktalar:

Firârîlerin sür’atle derdestleri;

Kürtlük cereyânına asla müsait zemin bırakılmaması;

Malatya’da mutasarrıflığın Jandarma Kumandanı Tevfik Bey tarafından deruhde edilmesi, münasip ve sahib-i namus ve hamiyet bir zatın da Harput’ta makam-ı vilâyeti serian işgal etmesi;

Malatya ve Harput’taki kuvâ-yı hükümeti tamamen ele alarak millet ve vatan aleyhinde hiçbir icrââta meydan verilmemesi;

Firârîlere uyanların bilâ-aman ve merhamet imhâ edileceğinin ta’mîmi ve namuslu halkın hakikatten haberdâr edilmesi;

Mevcudiyet-i milliyemizi tehlikeye sokacak olan ecnebi askerine de mukabele olunacağının derpîş edilmesi ve tertibât ve tedâbîrinin iş’ârından ibaret idi (Vesika: 68).

Efendiler, firârîlerin etraf ve civar aşâirinden birtakım Kürtleri toplayabileceklerini ve hatta Maraş’ta bulunan ecnebi kuvvetlerinden temîn-i istifade edebileceklerini muhakkak gibi kabul etmek lâzımdı. Onun için alınmış olan tertibâtı ve bu işe hasredilmiş olan kuvvetleri takviye etmek icap ediyordu. Bu maksatla Sivas’tan daha bir ester-süvâr müfreze 9 Eylül akşamı Malatya’ya sevk edildiği gibi Üçüncü Kolordu mümkün olduğu kadar kuvvetlerini cenuba indirecek, On Üçüncü Kolordu takip keyfiyetini temîn edecek ve hainlere kıpırdayacak bir fırsat vermemek için azamî tesiri göstermek lüzumuna binâen Mamahatun’daki süvari alayı da Harput istikametine tahrik olunacaktı. Bu hususta 3., 13. ve 15. Kolordu Kumandanlarına icabı gibi tebligat ve temenniyâtta bulunuldu (Vesika: 69).

Efendiler, verdiğimiz, direktifler dairesinde firârîleri takip ettirirken, bir taraftan da elimize geçen bazı vesâiki gözden geçirelim. Bu vesâik, hadiseyi ve Ali Galip teşebbüsünü ve hükümet-i merkeziyenin redâetini her türlü izâhâttan daha mükemmel bir surette tebârüz ettireceğini zannettiğimden aynen mütâlaaları zâid addolunmaz fikrindeyim.

Evvelâ, Dahiliye Nâzırı Âdil Bey’le Harbiye Nâzırı Süleyman Şefik Paşa’nın müşterek imzalarıyla, Elaziz Valisi Ali Galip Bey’e verilen 3 Eylül 335 tarihli talimatnâmeyi okuyalım!

Bunu müteakib, Dahiliye Nâzırı’nın, sevk olunacak kuvvet ve sarf olunacak para miktarı hakkında Bâbıâli’den çektiği telgrafını görürüz:

C: 2 Eylül 335 numara iki:

Arz olunmuştur. İrade-i seniyesi bugün sâdır olacaktır. Binâenaleyh kesb-i katiyet etmiştir. Talimat şudur: Malûmunuz olduğu vechile Erzurum’da kongre namı altında birkaç kişi toplanarak birtakım kararlar ittihâz ettiler. Ne toplananların ne de ittihâz ettikleri kararların esası, ehemmiyeti vardır. Fakat bu haller memleketçe birtakım kîl ü kali mûcib oluyor. Avrupa’ya ise pek mübâlâğa ile aksettirilmekte oluyor. Binâen-alâ-zâlik pek fena su-i tesirât hâsıl etmekte oluyor, ortada şâyân-ı ehemmiyet hiçbir kuvvet, hiçbir vaka olmadığı halde mücerred bu mübâlâğat ve su-i tesirâttan endişeye düşen İngilizlerin ahîren Samsun’a epeyce bir kuvvet çıkaracakları istidlâl olunuyor. Hükümetin, umum sırasında tarafınıza da icrâ ettiği tebligat-ı malûmeye mugayir hareketine devam etmekte olursa çıkarılacak ecnebi kuvvetlerin Sivas’a ve oradan daha ilerleyerek birçok mahalleri işgal etmeleri ihtimali baîd değildir. Bu ise memleketin menâfiine bi’t-tabi münâfidir. Erzurum’da toplanan eşhâs-ı malûmenin karîben Sivas’ta ictimâ ederek yine bir kongre akdetmek istemekte oldukları muhaberât-ı vâkıâdan anlaşılıyor. Böyle beş on kişinin orada toplanmasından hiçbir şey çıkmayacağı hükümetçe malûmdur. Fakat bunları Avrupa’ya anlatmak mümkün değildir. İşte bunun için bunların orada toplanmasına meydan vermemek icap ediyor. Bunun için de evvel-be-evvel Sivas’ta hükümetin itimâd-ı tâmmına mazhar ve selâmet-i memlekete muvâfık olan tebligatı harfiyen icraya âzim bir vali bulundurmak lâzım gelmektedir. Zât-ı vâlâlarını onun için oraya gönderiyoruz. Gerçi Sivas’ta kongre akdetmek istemekte olan birkaç kişiye mümânaat etmek o kadar güç bir şey değil ise de erkân ve ümerâ ve zâbitân ve askerin bazıları da bunlarla hem-fikir oldukları anlaşılmasına nazaran, hükümetin ittihâz edeceği tedâbîri ellerinden geldiği kadar tas’îb ve eşhâs-ı malûmeyi mümkün olduğu kadar iltizâm edecekleri nazar-ı dikkate alınarak şâyân-ı itimâd bir iki yüz kişinin refakatinizde bulunması temîn-i muvaffakiyet için münasip görülmektedir. Binâberîn evvelce yazdığım vechile oralardaki Kürtlerden itimat edilen yüz, yüz elli kadar süvariyi birlikte alarak ne için oradan gidildiği hiç kimseye sezdirilmeden Sivas’a, hiç kimsenin intizâr etmediği bir zamanda bi’l-vüsul vali ve kumandanlığı hemen ele alacak ve oradaki jandarma ve askeri, miktarları cüz’î olmakla beraber hüsn-i idâre edecek olursanız karşınızda başka bir kuvvet bulunmayacağı cihetle derhal tesis-i nüfûz ederek ictimâa meydan vermemiş olacak ve orada bulunanlar varsa hemen derdest edip mahfûzen İstanbul’a gönderebileceğiniz derkârdır. Bu suretle ihrâz olunacak nüfûz ve iktidar-ı hükümet, dahilde sergüzeşt-cûyâne harekâtta bulunanları yıldırarak bu gibi harekât-ı gayr-i marziyenin vukuuna mâni olacağı gibi hariçte de pek ziyade hüsn-i tesir ederek ecnebilerin asker çıkarmak ve oraları işgal etmek hususlarındaki tasavvurlardan sarf-ı nazar etmeleri için hükümetçe bir mümessek-i kaviye mürâcaat ve teşebbüs teşkil edecektir. Zaten Sivas muteberân-ı ahalisinden bazılarından mevsûkan tahkik olunduğu vechile, ahali bu politikacıların tahrikâtından, para toplamak için vâki olan tazyikatından pek ziyade müteneffir ve bunların men’i için hükümete her suretle müzâherete hazırdır. Orada jandarmaya derhal yazılacak istenildiği kadar efrâd bulunacağı ve buna müteneffizan tarafından suret-i mahsusada muâvenet olunacağı ihbar edilmektedir. Bu suretle miktar-ı kâfi ve hükümete kaviyen merbût bir jandarma teşkil edildikten sonra birlikte götüreceğiniz süvarileri tatyîben yerlerine iade ederiz. İşte yapılacak tedâbîr bundan ibarettir. Bunun kemâl-i sühûletle ve muvaffakiyetle tatbiki mücerred derece-i nihayette iltizâm-ı mektûmiyete vâbestedir. Sivas’a memuriyetinizden, hatta o cihetlere gideceğinizden efrâd-ı ailenizden en emin olduğunuz hiçbir kimseye bile bahsetmeyiniz ve Sivas’a girinceye kadar maksadı yanınızdakilere dahi sezdirmeyiniz. Bu, muvaffakiyetin üssü’l-esasıdır. Bu cihetle şimdilik, her halde ailenizi orada bırakarak etraftaki aşâiri teftiş için beş on gün duracağınızı efrâd-ı ailenize ve sâirlerine bi’l-ifade hemen hareketle bir gün evvel Sivas’a bağteten vâsıl olmaya gayret eylemelisiniz. Oraya vusûlünüzde âtide münderic telgrafnâme, icap edenlere bi’t-tebliğ vali ve kumandanlığı ele alarak hemen işe başlamalısınız. Bir taraftan da makine başında Nezaret’e iş’âr-ı keyfiyet etmelisiniz. Bu suretle vaziyet ma’lûm olur olmaz size yine makine başında tarafımdan icâb-ı hale göre tebligat-ı lâzime icrâ olunacaktır. Bu suretle işe başladıktan sonra ne vakit münasip görürseniz ailenizi ve eşyanızı Sivas’a celp edebilirsiniz. Şu kadar ki elyevm orada bulunan Reşit Paşa’nın valilikten azlolunduğu, yerine diğerinin gönderileceği her nasılsa şâyi olarak müşarünileyh tarafından Nezaret’e mürâcaat edildiğinden ve isimleri malûmunuz olan kimselerin Sivas’ta karîben birleşmek istedikleri iş’ârât-ı vâkıâdan anlaşıldığından beyhude bir dakika geçirilmeyerek biran evvel hareket ve bir saat evvel muvâsalata gayret etmeniz de maslahaten ehem ve elzemdir. Şu esbâb ve mülâhazata göre ne vakit hareket ve ne kadar müddette muvâsalat edebileceğinizin iş’ârı muktezidir. Sivas’ta ibrâz edeceğiniz telgrafnâme şudur: Zât-ı âlilerinin Sivas Vali ve Kumandanlığı’na tayinleri Meclis-i Vükelâ kararıyla bi’l-istîzân şeref-sâdır olan irâde-i seniye-i hazret-i pâdişâhî iktizasından olduğundan hemen hareketle bu telgrafnâmeyi Sivas’taki memûrîn-i mülkiye ve askeriyeden icap edenlerine bi’l-irâe vali ve kumandanlığı deruhde ederek ifa-yı vazifeye mübaşeret ve hemen iş’âr-ı keyfiyet etmeleri tebliğ olunur.

C: 6 Eylül 335

Eşkıya takibi için sevk olunacak kuvvet masârifinin jandarma tahsisatına mahsuben mal sandığından tesviyesi zaruridir. Kaç kuruş sarf olunacağının ve sevk edilecek kuvvetin miktarıyla yevm-i hareketin serian iş’ârı.

Dahiliye Nâzırı üç gün sonra da Ali Galip’in bir telgrafına cevap olduğu anlaşılan şu telgrafı veriyor:

C: 8 Eylül 35. Numara iki:

Sivas’ta şâyân-ı itimat vasıta olmadığı cihetle ma’lumât-ı kâfiye ………… alınmamakta ise de ora ahalisinden, burada bulunan bir adamın ifadesine ve sâir yerlerden de alınan ma’lumât-ı umumiyeye nazaran evvelâ ahali bu tahrikâta tarafdâr değildir. Saniyen asker ekall-i kalîldir. Bu hareketi idâre etmekte olanlar eşhâs-ı malûme ile kumandan ve zâbitândan bazılarıdır. Bunlar, işe millî bir şekil vererek maksatlarını tervîc ettirmeğe çalışmaktadır. Halbuki millet bu işlere tarafdâr değildir. Orası daha karîb olduğu cihetle istediğiniz ma’lumâtı daha sühûletle istihsal edebilirsiniz. Maahaza gazeteler her nasılsa oraya memuriyetinizden bahsettikleri cihetle bir gün evvel azîmetiniz daha ziyade kesb-i ehemmiyet etmiştir. Birlikte bulunduracağınız kuvvetin ne kadar ziyade olursa muvaffakiyeti o nisbette teshîl edeceği derkârdır. Bu kuvvetin miktarlarıyla vakt-i hareketinizin bir gün evvel tayin ve iş’ârına muntazırım.

Ali Galip Bey, cevâben, Malatya’dan son olarak şu telgrafı veriyor:

Şehr-i halin on dördüncü günü kâfi kuvvetle eşkıyanın takip ve derdesti için Malatya’dan hareket edecek vechile tedâbîr-i mukteziye icrâ edilmiştir. Bi-avnihi teâlâ müsaademede neticeten muvaffakiyet olduğuna itimat buyurulsun. Yalnız iş’ârâtın cevapları ve mukteziyatı tehir buyurulmamalıdır.

Bu telgraftan, 9/10 Eylül gecesini hükümet dairesinde, heyecanlar içinde sabaha kadar uykusuz geçiren Ali Galip’in, 9 Eylül 335 günü henüz kahramanlığının üzerinde ve bi-avnihi teâlâ müsaademede muvaffakiyetten pür-ümit olduğu anlaşılıyor.

Efendiler, vaka ve bu vesâikten haberdâr edilen rüesâ-yı memûrîn-i mülkiyeden, Dahiliye Nâzırı Âdil Bey’e ve kumandanlardan da Harbiye Nâzırı Süleyman Şefik Paşa’ya adem-i itimâdı mutazammın telgrafnâmeler keşîdesi muvâfık olacağı düşünüldü. Umumun nazar-ı dikkati celp olundu.

Sivas Valisi Reşit Paşa’nın telgrafına cevap veren Âdil Bey’in şu sözleri ne kadar hayret ve istiğrâba sezâdır. Âdil Bey bahsettiğim telgrafını şu cümlelerle bitiriyordu: “… Elbette îrâde-i seniye-i cenâb-ı hilâfetpenâhî hükm-i âlisine mutavaat lüzumunu takdir edersiniz!” (Vesika: 70).

Efendiler, bi’t-tesâdüf bu muhabere esnasında ben de telgrafhanede bulunuyordum. Bir aralık dayanamadım, şu telgrafı tesvîd edip çekilmek üzere memura verdim:

Milleti, pâdişâhına ma’rûzâtta bulunmaktan men’ ediyorsunuz. Alçaklar, caniler! Düşmanlarla millet aleyhinde tertibât-ı hainânede bulunuyorsunuz. Milletin kudret ve irâdesini takdirden âciz olduğunuza şüphe etmiyordum. Fakat vatan ve millete karşı hainâne ve mezbûhâne harekette bulunacağınıza inanmak istemiyordum. Aklınızı başınıza toplayın. Galip Bey ve hempâları gibi bülehânın ahmakça olan mevhûm vaîdlerine kapılarak ve Mister Noell gibi milletimiz ve vatanımız için muzır olan ecnebilere vicdanınızı satarak irtikâb ettiğiniz denâetlerin milletçe tatbik olunacak mes’ûliyetini nazar-ı dikkatte tutunuz. Güvendiğiniz eşhâs ve kuvvetin akıbetini öğrendiğiniz zaman kendi akıbetinizle mukayeseyi unutmayınız.

Bi’l-cümle kumandanlar da icabı gibi mürâcaatlarda bulundular.

12 Eylül’e kadar aldığımız raporlardan firârilerin, 10/11 Eylül gecesini Raka’da geçirdikleri ve 11/12 Eylül gecesini de, Raka’nın yarım saat yakınında bir köyde, bir aşiret reisinin yanında geçireceklerinin anlaşıldığı bildiriliyordu (Vesika: 71). Bu ma’lumât, 20., 15. ve 13. Kolordu Kumandanlarına bildirildi (Vesika: 72).

11 Eylül’de ve 11/12 Eylül’de Malatya ile telgraf başında vuku bulan muhaberât, henüz Malatya’da, evâmir ve talimat-ı kat’iye almış olan zevâtın zihinlerinde teşevvüşe delâlet edecek mahiyette idi.

Elaziz’den gelen Alay Kumandanı İlyas Bey, “Mutasarrıf Bey’in gönderdiği bir adam-ı mahsus tarafından, Vali Ali Galip ve Mutasarrıf Halil Beylerin bazı şerâitle mevkilerine avdet etmek istedikleri” ifade edilmiş. Binâenaleyh “selâmet-i memleket namına bunların bu suretle vâki olan tekliflerini kabul etmek muvâfık olup olmadığı hakkındaki emrinizin intizârında bulunduğumuz maruzdur” demekte idi (11 Eylül) (Vesika: 73).

Bunu takiben, 11/12 Eylül gecesi de yine telgraf başına gelen Süvari Alay Kumandanı Cemal ve Mutasarrıf Vekili Tevfik ve Topçu Alay Kumandanı Münir ve Jandarma Yüzbaşısı Faruk ve Baytar Binbaşısı Mehmet ve Elaziz’den gelen Alay Kumandanı İlyas Beyler namına İlyas Bey şunları yazdırdı:

Malatya’dan İlyas Bey:

—Şimdi şâyân-ı itimat olan Jandarma Yüzbaşısı Faruk Bey’den alınan ma’lumât ber-vech-i zîrdir:

Faruk Bey Kâhta ve civarında takipte idi. Malatya’ya beş saat mesafede Raka karyesinde Kürtlerin ictimâ eylediklerini ve elyevm Mutasarrıf’la rüfekasının orada bulunduğunu, Siverek’e kadar olan aşâirin peyderpey mahall-i mezkûra gelmekte oldukları ve Dersim aşâirine varıncaya kadar Kürtlük namına davet edildiği, Mutasarrıf’ın fikri, evvelâ Malatya’ya hücum ve kâmilen yağma edildikten sonra bütün kuvvetle Sivas istikametine yürüyeceklerini, Malatya’da bulunan Türkleri katl ve tard edeceklerini ve Dersimlilerin de aynı zamanda Harput’a yürüyeceklerini bildiriyor. Çünkü Mutasarrıf’ın Malatya’dan gitmesi Kürtlük namına kendilerine büyük bir zül ve hakaret imiş gibi telâkki olunuyormuş. Vali, bu yağma ve katl-i nüfusa tarafdâr ve razı olmadığını fakat Mutasarrıf’ın fikrine de mâni olamayacağını bildirmiştir. Malatya’ya harben girdikleri zaman Kürt bayrağı çekileceğini ve beraberlerinde bulunan İngiliz Binbaşısı da Urfa’da bulunan İngiliz fırkasının harekete âmâde olduğunu bildirmiş ise de Hacı Bedir Ağa da bunu kabul etmediği ve aşâirin Malatya’nın Kürdistan ve Malatya’da Kürt bayrağı çekilmesine ısrar eyledikleri dün akşam Vali Malatya’ya avdet etmek istemiş ise de bırakmadıkları mübâlâğadan âri olarak arz olunur. Şartları zîrdedir:

Vali’nin yerine avdeti;

Mutasarrıf’ın kemâkân yerinde kalması;

Elaziz’den gelen askerin iadesi;

Vali’nin yüz müsellah Kürt’le Malatya’ya girdiği zaman sükûnetin muhafazası ve Sivas istikametine yürümesi;

Aşâirden alınan yedi tüfek, bir rovelverin iadesi;

Ber-vech-i bâlâ ma’rûzâtıma irâdeleri.

İlyas Bey’e şunu yazdım:

Verdiğiniz ma’lumât, heyetimizce nazar-ı dikkate alındı. Zât-ı âlilerinize şerâit dermeyan eden kimlerdir? bi’t-tabi böyle bir münasebete girişmek kat’iyen doğru değildir. Hıyanetleri tahakkuk eden Vali, Mutasarrıf ve hempâlarının derdestleri ve tahrik etmeğe çalıştıkları bazı gafil kimseleri irşad etmek mevzu-i bahistir. Bunun için kemâl-i şiddetle mukabele etmek lâzımdır. 13. ve 15. ve 3. Kolordu Kumandanları, bu dakikada telgraf başında müştereken ittihâz olunacak tedâbîri kararlaştırmaktadırlar. Mümkün olan kuvvetler her taraftan tahrik olunmuştur. Sükûnet ve ciddiyetle oraca icap eden tedâbîrin taraf-ı âlinizden ittihâz edilmiş bulunduğuna emniyetimiz berkemâldir. O mıntıkada bulunan bi’l-cümle telgrafhanelerin tutulması ve Mutasarrıf Vekili Tevfik Bey biraderimizin hükümet kuvvetini ve nüfûzunu azamî surette göstermesi nazar-ı dikkatte tutulmalıdır.

Bu anda bütün Anadolu merâkizinden zât-ı şâhâneye hıyanet-i vâkıâ arz edilmektedir. Oraca da aynı suretle hareket olunmalıdır.

İngiliz Binbaşısı’nın sözleri blöftür. Kürtlerin de ictimâa muvaffak olsalar bile kuvve-i askeriye karşısında ne dereceye kadar muvaffak olacaklarını takdir buyurursunuz.

Bedir Ağa’yı ve Keven aşireti rüesâsını ve bu harekât-ı hainâneye muhâlif olan rüesâyı tarafınıza celbe tevessül buyurulması münasip olur.

Hısnımansur’dan hareket eden süvari bölüğüyle Siverek ve Diyarbekir’den hareket eden birer taburla irtibatınız var mı? Nerelere vardılar?

Gerçi, kongre hâl-i ictimâda ve telgrafhane de bulunmuyordu. Fakat kuvve-i maneviyeyi takviye için Kongre Heyeti’nin alâkasını göstermeyi muvâfık gördüğüm gibi imza olarak yalnız “Kongre Heyeti” diye de aynı mealde ayrıca bir telgraf da yazdım (Vesika: 74).

Bu telgrafıma zeyl olarak, Urfa’da, Ayıntap’ta, Maraş’ta bulunan ve cüz’î olan ecnebi kuvvetlerini bildirerek “size bir ecnebi fırkasından bahsedenlerin beyânâtı, vatan ve millet hainlerinin yalanını naklederek maneviyatınızı kırmak alçaklığından...”dır dedim (Vesika: 75).

İlyas Bey iş’âratıma verdiği cevapta “taarruz halinde mukavemet-i şedîde ibrâzı suret-i kat’iyede kararlaştırılmıştır” dedikten sonra, “eldeki kuvvet, Malatya’yı uzun müddet bir Kürt taarruzuna karşı müdafaaya kâfi değildir. Bunun için sür’at-i mümkine ile kuvâ-yı muâvine sevkine delâlet buyurulması ekîden müsterhamdır” dedi (Vesika: 76).

İlyas Bey’e, icabında bir şey tebliğ edilebilmek için, telgrafhanede bir zâbit bırakarak, mühim olan işinin başına gitmesini ricâ ettim (Vesika: 77).

İlyas Bey’den 12 Eylül’de keşîde olunan bir telgrafnâmeyi, muhtelif nokta-i nazarlardan zâbitlerimiz ve memurlarımız için şâyân-ı istifade olacağı mülâhazasıyla aynen arz edeceğim:

Halep’teki İngiliz ordusuna mensup miralay rütbesinde Mösyö P. Peel isminde bir İngiliz zâbiti bugün 12.9.335 zevâlinde Malatya’ya gelmiştir. Maksadı Malatya, Harput ve Diyarbekir mıntıkalarında eşrâf ve memûrîn-i mülkiye ve askeriye ile görüşmek olduğunu; firârî Mister Nowill’in vazife-i memuriyeti hakkında adem-i ma’lumât beyan etti ve bu hususta İngiliz hükümetinin kat’iyen ma’lumâtı olmadığını ve böyle bir propagandacı zâbitin buralarda gezmesini kabul edemeyeceğini ve aşâir içerisinden derhal buraya celbi için kendisine emir vereceğini söyledi. Eğer maksad-ı hainâne ile buralarda gezdiğine kanaat hâsıl ederse mevkûfen Halep’e sevk edeceğini ilâve etti ve Vali Galip Bey’in de kendisiyle görüşmek üzere hayatının muhafazası hususunda kendisine temînat vererek buraya davet etmesini talep etti. Bu hususta mâfevk makamdan mûmâileyhin buraya gelebileceği hakkında emir almadan buraya gelmesinin mümkün olamayacağını ve bu hususta makamâta mürâcaat edeceğimi de söyledim. Bu muvafakat emrinin sür’at-i tebliğine delâletimi ricâ etti. Kendisi mutemed-i âli-i siyasî namıyla yâd edilirmiş. Hükümet-i merkeziye kendisini tanırmış. Kendisi burada iki gün ikametten sonra Harput’a gidecekmiş. Vesikası yoktur. Kendisi muhterem bir misafir olduğu ve hakkında ihtirâmât-ı mahsusa yapılacağı söylenmiştir. Valiyi buraya getirtmesine ve bu zatın Harput’a doğru seyahat yapmasına müsaade edelim mi? Iş’ârı. Sivas’tan iki zâbitin şimdi geldiği maruzdur.

Bu telgraf muhteviyâtında mevzu-i bahis hususât hakkında tarz-ı hareketi müş’ir nokta-i nazarlarımız, şu suretle kısaca bildirildi:

C: 12.9.335:

Kim olursa olsun vesikasız bir ecnebi zâbitinin memâlik-i Osmaniye dahilinde işi yoktur. Kendisine kemâl-i nezaketle fakat askerce kat’î bir surette keyfiyeti iblâğ ve geldiği yere hemen dönmesini ihtar ediniz. Memleketten çıkıncaya kadar da eşrâf ve memûrîn ile hiçbir siyasî temasa gelmemesi için yanına muktedir, müdrik bir zâbit terfîk ediniz.

Firârî Vali’nin hıyanet-i vataniye ile müttehem olduğunu, ele geçince derdest ile kanunun pençe-i adâletine teslim edileceğini, bu bâbda başka türlü bir şey yapmak imkânı olmadığını ayrıca izah edersiniz efendim.

Efendiler, alınan tedâbîr ve tertibât ve bilhassa gösterilen asabiyet ve şiddet sayesinde, Ali Galip ve Halil Beylerin iğfale çalıştıkları aşâir dağılmış, nâ-ümid kalan Ali Galip evvelâ Urfa’ya ve oradan Halep’e firâr etmiştir. Mister Nowill de nezaret tahtında müreffehen Elbistan üzerinden gitmiştir. Diğerleri de birer suretle firâr eylemişlerdir. Bu safahatı, daha ziyade izahta bir faide görmüyorum. Bu hususâta dair beyânâtıma lâhika olarak intişar edecek olan vesâikin mütâlaasından hal ve âti için şâyân-ı intibâh noktalar istihrâc olunacağını ümit ederim (Vesika: 78, 79, 80, 81).$kitap$, 2765) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 10, $kitap$Hıyanetin müşterek müteşebbislerinden Ferit Paşa Kabinesi'ne taarruz$kitap$, $kitap$Efendiler, Ali Galip teşebbüsünün, pâdişâhın ve Ferit Paşa hükümetinin ve ecânibin müşterek bir teşebbüsü olduğuna, arz ettiğim vesâike muttali olduktan sonra, şüphe ve tereddüt edenler kalmaz, zannederim. Bu hıyanetin, müşterek müteşebbislerine karşı alınması lâzım gelen vaziyet sarîhtir. Ancak mukabil teşebbüste mümkün olduğu kadar cephe hücumundan sarf-ı nazar etmek, o günün icâbatı olmakla beraber teşebbüs kuvvetini muhtelif hedeflere tevcîhten ictinâben bir noktada temerküz ettirmek, muvâfık-ı ihtiyat idi. Biz de hedef-i taarruz olarak yalnız Ferit Paşa Kabinesi’ni tespit ettik ve pâdişâhın zî-medhal olduğunu bilmemezlikten geldik. Ferit Paşa Kabinesi’nin, pâdişâhı hakayıktan haberdâr etmeyip iğfal etmekte olduğu tezini tuttuk. Pâdişâh, vaziyetten âgâh olduğu takdirde derhal kendisini iğfal edenlere lâyık oldukları muameleyi tatbik edeceğine emniyetimiz olduğunu ileri sürdük ve hükümetin sâbit olan cinayeti üzerine kendisine itimâdın insilâbı tabii olduğundan hakikat-i hali yalnız ve ancak doğrudan doğruya pâdişâha arz etmekle vaziyetin ıslâhı mümkün olacağını teşebbüsâtımız için nokta-i azîmet addettik. Bu mülâhazaya binâen, Eylül’ün onbirinci günü, pâdişâha hitaben bir telgrafnâme hazırlandı; bu telgrafnâmede tahmin buyuracağınız vechile zamanın icabı olan birçok sûrî elfâz içinde “hükümetin bi’l-muharebe kongreyi basmak suretiyle beyne’l-İslâm sefk-i dimaya tasaddi ettiğinden, Kürdistan’ı ayaklandırmak suretiyle vatanı parçalatmak planını para mukabilinde taahhüt etmiş oldukları vesâik ile tahakkuk ettiğinden, hükümetin bu bâbda vasıta-i icraiyesi olanların hâsiren firâra icbâr edildiği, derdestleri halinde kanunun pençe-i icrââtına tevdî olunacakları ve bu cinayetleri tertip ve Dahiliye ve Harbiye Nâzırları tarafından tebliğ ve tatbik ettiren hükümet-i merkeziyeye, milletin itimat ve emniyetinin münselib olduğu zikredildikten sonra, namuslu zevâttan mürekkeb bir heyet-i cedîde-i hükümetin teşkili ile bu casus şebekesi hakkında tahkikat ve icrâât-ı seria-i âdilânenin icrası talep ve bir heyet-i âdile-i hükümetin teessüsüne kadar merkezî hükümetle bir vechile muhabere ve münasebette bulunmamaya karar vermiş olan milletten, ordunun ayrılamayacağını, zât-ı vakaya muttali ve mahalline mücâvir olan kolordular kumandanları arza mecbur olduk” deniliyordu (Vesika: 82).

İşte bu telgrafnâme suretinin umum kolordularca İstanbul’a çekilmesi münasip düşünüldü. 11 Eylül günü telgraf başında kolordu kumandanlarına şu servisi verdim:

Şimdi, doğrudan doğruya başkumandan-ı akdesimiz, halife-i zî-şânımız efendimize ma’rûzât-ı mühimmede bulunmak mecburiyetindeyiz. Hâil ika’ edilmemesini ricâ eder, aksi takdirde tevellüd edecek netâyic-i vahimenin mes’ûliyetinin sırf zât-ı fahîmânelerine râci kalacağını arz ederiz. K.O.12, K.O.13, K.O.20, K.O.15, K.O.3.

Vuku bulacak ma’rûzât-ı mühime, arz etmiş olduğum vechile pâdişâha yazılan telgrafnâme muhteviyâtından ibaret idi.

Eylül’ün 11. günü, bilhassa 11/12. gecesi her tarafta kolordu kumandanları telgraf merkezlerini işgal ederek mukarrer olduğu vechile İstanbul ile muhabereye çalışıyordu. Fakat Sadrazam ortadan kaybolmuş gibi idi. Cevap vermiyordu. Biz de telgraf başında, Sadrazam’ın telgrafları alıp cevap vermesi için tazyikatta bulunuyorduk. İstanbul merkezi telgraf memurlarıyla vuku bulan uzun çekişmelerden sonra bir telgraf memuru şu servisi verdi:

“Sadrazam Paşa’ya yazılan ifade, telefonla söylenildi. Alınan cevapta: Telgrafnâme münderecâtı Sadrazam Paşa Hazretlerine arz olundu. Vuku bulacak ma’rûzâtları usûlü dairesinde telgrafla arz olunmalıdır. Telgrafnâmeler de usûlü dairesinde takdim edilir, buyurduklarını Müdür Bey söylüyor efendim” (Vesika: 83).

Bunun üzerine nısfü’l-leylden sonra saat 4.00’te şu telgraf Sivas telgrafhanesine gönderildi:

Vatan ve milletin hukuk ve mukaddesâtını pây-mâl ve zât-ı hazret-i pâdişâhînin şeref ve haysiyet-i mülûkânelerini ihlâl ile teşebbüsât ve harekât-ı gafilâneniz tahakkuk eylemiştir. Milletin pâdişâhımızdan başka hiçbirinize emniyeti kalmamıştır. Bu sebeple hal ve istirhamlarını ancak zât-ı hümâyûna arz etmek ıztırarındadırlar. Heyetiniz gayr-i meşrû’ harekâtının netâyic-i vahimesinden korkarak millet ile pâdişâh arasında hâil oluyor. Bu bâbdaki temerrüdünüz daha bir saat devam ederse millet artık kendisini her türlü harekât ve icrââtında serbest telâkkide mazur görecektir ve bütün vatanın heyet-i gayr-i meşrû’anızla suret-i kat’iyede alâka ve irtibatını kat’ edecektir. Bu, son ihtarımızdır. Bundan sonra milletin alacağı vaziyet burada bulunan ecnebi zâbitânı marifetiyle İtilâf mümessillerine dahi mufassalan bildirilecektir.

Sivas Telgraf Müdüriyeti’ne de aynı zamanda, telefonla şu emir verildi:

Kongremizden müntehap bir heyetle telgrafhaneye gönderilecek bir telgrafımızın doğrudan doğruya mâbeyn-i hümâyûna keşîdesine İstanbul’ca mümânaat olunduğu bildiriliyor. Bir saat zarfında telgrafın keşîdesine muvafakat olunmadığı takdirde İstanbul’la bütün Anadolu telgraf muhaberâtını kat’a mecbur olacağımızı mâfevkinize bildiriniz.

Kolordu kumandanlarına da âtideki umumî tebliğ yapıldı:

Kongre’nin atebe-i mülûkâneye olan ma’rûzâtına Dersaadet’te Telgraf Başmüdüriyeti’nce mümânaat edilmiştir. Bir saat mühlet zarfında mâbeyn-i hümâyûna yol verilmezse, tekmil Anadolu’nun Dersaadet’le muhabere-i telgrafiyesi kestirileceği cevâben mezkûr müdüriyete tebliğ ettirilmiştir. Kongre’nin bu matlab-ı meşrû’una cevâb-ı muvafakat alınmadığından ân-ı tebliğden itibaren Ankara, Kastamonu, Diyarbekir telgraf merkezleriyle Sinop’ta telgraf muhaberâtının tatili, yani Kongre’nin iş’âratından mâadâ hiçbir telgraf Dersaadet’e geçirilmemesi ve Dersaadet’ten kabul olunmaması ve Garbî Anadolu ile muhaberemize mâni olmayacaksa Geyve Boğazı cihetindeki hattın dahi tutulması veya muvakkaten kat’ı ve icrâât neticesinin iş’ârı ricâ olunur.

Bu talimata mümânaat edecek telgraf memurları, mahallerinde derhal divan-ı harbe verilerek haklarında en ağır ceza tatbik olunacaktır. İşbu tebligatın infazı 20., 15., 13 ve 3. Kolordu Kumandanlıklarından ricâ edilmiştir. Vusûlünün iş’âr buyurulması.

Bu telgraf muhteviyâtı, müteakib telgraflarla ikmâl edildi (Vesika: 84, 85).

11/12 Eylül gecesi yapılmış olan umumî tebliğe zeyl olarak da şu ricâda bulunuldu:

Bu gece netice elde edilinceye kadar bütün kumandanlar ve rüesâ-yı memûrîn-i mülkiye ve alâkadar heyetlerin telgrafhaneleri terk etmemeleri ricâ olunur.

Telgrafhanelere de şu ihtarda bulunuldu:

Lâhikadır: Bu tebligatın icrâ olunduğu haberi Kongre Heyeti’nce ma’lûm olduktan sonra aynı vechile beynimizde muhâberâta devam olunacağından telgrafhanelerde adam bulundurulması mercûdur.$kitap$, 573) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 11, $kitap$III. İstanbul'daki hükûmetle münasebeti kesme kararı$kitap$, $kitap$İstanbul’un, verilen bir saat mühlet zarfında saraya yol vermeyeceği anlaşılıyordu. Binâenaleyh 12 Eylül 1919 günü umum kumandanlara ve vilâyâta şu tebliğ-i umumî yapıldı:

Bir saate kadar, sureti âtide münderic telgrafnâme Umumî Kongre Heyeti tarafından Sadrazam’a çekilecektir. Binâenaleyh siz de hemen bu esas ve mealde birer telgrafnâme keşîde ediniz ve hemen bildiriniz efendim.

Saat beşte Sadrazam’a berâ-yı ma’lumât kaydıyla verilen ve aynı zamanda bi’l-umûm kumandanlara ve vilâyâta vuku bulan tebligat şundan ibaret idi:

Hükümet milletin sevgili pâdişâhına olan ma’rûzât ve irtibatını kesmekte ve tahakkuk eden hareket-i hâinânesinde devamda temerrüd eylediğinden millet de meşrû’ bir heyet-i hükümet re's-i kâra geçinceye kadar hükümet-i merkeziye ile münâsebât-ı idariyesini ve İstanbul ile her türlü telgraf ve posta muhâberât ve mürâselâtını tamamen kat’a karar vermiştir. Mahallî memûrîn-i mülkiye, askerî kumandanlarla müttehiden bu hususu temîn edecek ve neticeyi Sivas’ta Umumî Kongre Heyeti’ne bildirecektir.

İşbu tebligat bi’l-cümle kumandanlara ve rüesâ-yı memûrîn-i mülkiyeye verilmiştir.

Mebusan intihabı ile iştigale başlanması

Efendiler, ayın on ikinci günü hükümet-i merkeziye ile umumiyetle muhabere ve irtibat kat’ edildi. Bazı müstesna mahaller ve bu mahallerle olan münakaşatımızı ayrıca izah edeceğim. Ondan evvel müsaade buyurursanız daha mühim telâkki edilmesi lâzım gelen bir mesele hakkında arz-ı ma’lumât edeyim. Malûm-ı âlileridir ki, Ferit Paşa hükümeti mebusan intihâbı için suretâ bir emir vermişti. Fakat içinde bulunduğumuz tarihe kadar, yani Anadolu’nun İstanbul’la kat’-ı irtibat ettiği 12 Eylül gününe kadar bu emir tatbik olunmamıştı. Son vaziyet üzerine en mühim meselenin mebusan intihâbını ta’cilen temîn etmek olacağını takdir buyurursunuz. Binâenaleyh 13 Eylül’de derhal bu hususla da iştigale başlanıldı (Vesika: 86). Uzun tafsilât vermektense zikrettiğim tarihte verilen ilk umumî talimatı aynen nazar-ı ıttılâınıza vaz’ etmeği daha faydalı addederim. Tebligat şudur:

Hükümet-i merkeziyenin ittihâz ve takip etmekte olduğu meslek-i irticakârâneye ve yaşamakta olduğumuz günlerin mehâlik ve muhatarât-ı azîmesine karşı müdafaa-i hukuk ve muhafaza-i mevcudiyet için Meclis-i Millî’nin intihap ve in’ikadını temîn ve tesrî’ etmek bugünün en mühim vazifesidir.

Hükümet-i merkeziye milleti iğfal ile mebusan intihâbatını aylarca icrâ etmemiş olduğu gibi son zamanda verdiği intihap emrini de türlü esbâb ile ta’vîk ve tehir etmektedir. Ferit Paşa’nın, Toros’un ötesindeki vilâyâtımızdan feragat ettiği Sulh Konferansı’na verdiği nota ile sâbit ve Aydın vilâyetinde Yunanlılarla tahdîd-i hudûda teşebbüsü oradaki işgali emr-i vâki halinde bir ilhak olarak kabul ettiğine delil bulunmuş ve aksâm-ı meşgûle-i sâire-i memleket için de bunlara benzer gafilâne ve hainâne siyasetiyle mülk ve milleti inkısâma uğratacağı kaviyen melhûz ve Meclis-i Millî’nin in’ikadından evvel sulhnâmeyi imza ile milleti bir emr-i vâki karşısında bulundurmak niyetinde olduğu me’mûl bulunmuş olduğundan Umumî Kongre, orduyu ve milleti intıbâha davetle ber-vech-i âti hususâtın sür’at-i icrasını mesâil-i hayatiye-i milliyeden ad ve beyan eyler:

Evvelâ- İntihabat hazırlıklarının mer’î kanundaki en asgarî müddet zarfında icrâ ve ikmâli için belediyeler ve Müdafaa-i Hukuk Cemiyetleri faaliyet-i tâmme ile çalışmalıdır.

Saniyen- Sancaklardan çıkarılacak mebusların mikdar-ı nüfusuna nazaran adedi hemen tespit olunarak Heyet-i Temsiliye’ye şimdiden bildirilmelidir. Namzetler meselesi bi’l-âhire bi’l-muhabere hallolunacaktır.

Salisen- Gerek intihap hazırlıkları, gerek intihâbatın icrasında mûcib-i teehhür esbâbın şimdiden teemmül ile ref’i ve hiçbir teehhüre meydan verilmeyerek asgarî müddet zarfında intihâbatın intâcı.

İşbu kararı mıntıkamızdaki bi’l-cümle Belediye ve Müdafaa-i Hukuk Cemiyetlerine tebliğ ve icabının sür’at-i ifasına muâvenet buyurmanız ricâ olunur.

Memleketi mercisiz bırakmamak için

Ferit Paşa hükümeti, taannüdünde devam ediyordu. Ma’lûm olduğu vechile düşünceye kadar devam etti. Memleketi günlerce mercisiz bırakmak elbette pek büyük mahzurları dâi olurdu. Bu sebebe binâen, evvelâ mütâlaa sormak üzere ve müteakiben bazı itirazata bakmaksızın emir tarzında tebliğ ettiğimiz mukarrerâtı Eylül’ün 13/14 gecesi şu suretle tespit ve tesvîd etmiştim:

Kongrece ittihâzı tasavvur edilen tedâbîri hâvi suret ber-vech-i âti maruzdur: Bu bâbdaki nokta-i nazar ve mütâlaa-i âlileri alındıktan sonra heyet-i umumiyece tezekkür olunarak mevki-i tatbike konacaktır. 15.9.35 zevâline kadar iş’ârına muntazırız efendim.
Amâl-i milliyeyi bir suret-i hainânede tevil ve tefsir ile teşebbüsât ve harekât-ı milliyemizi gayr-i meşrû’ olmak üzere ilân eden ve makam-ı saltanat ve hilâfete karşı sadakat-i ebediyesini bütün vesâit-i meşrû’a ve kanuniye ile teyide müsaraat ettiğimiz halde, pâdişâh ile millet arasında bir sedd-i hâil teşkil eden ve ahaliyi yekdiğeri aleyhine teslîh ve mukateleye sevk ve tahrik eyleyen hükümet-i merkeziye ile kat’-ı münasebat ıztırârında kalan Umumî Kongre Heyeti, ber-vech-i zîr mukarrerâtı zât-ı âlilerine tebliği vazife addeyler:

Nâm-ı nâmi-i hazret-i pâdişâhîye olarak kavânîn-i mevzua dairesinde umûr ve muâmelât-ı devlet, kemâkân tedvîr ve temşiyete devam olunacaktır. Bilâ-tefrîk-i cins ü mezhep ahalinin can, mal ve ırzı ve her türlü hukuku taht-ı temînde bulundurulacaktır.

Memûrîn-i hükümetin vazife-i mevdualarını milletin âmâl-i meşrû’asına tevfîkan icrâ eylemeleri tabiidir. Maahaza ifa-yı vazifeden istinkâf eyleyenlerin mazeretleri, istifa makamında kabul olunarak yerlerine münasipleri tevkil olunacaktır.

Esnâ-yı vazifede âmâl ve cereyân-ı millî hilâfında hareketleri tezâhür ve tahakkuk edeceklerin selâmet-i din ve millet namına bir suret-i şedîdede tecziyeleri kat’idir.

Memûrîn-i müstafiye ve ahaliden her kim olursa olsun mukarrerât-ı milliyeye muhâlif harekât ve telkinat-ı mefsedetkâranede bulunanlar dahi şedîden dûçâr-ı mücâzât olacaklardır.

Mülk-i milletin selâmet ve saadeti, adl ü hakkaniyet, dahil-i memlekette emn ü asayişin temîniyle kabildir. Bu bâbda icap eden her türlü tedâbîrin ittihâzı kolordu kumandanlarıyla vali ve müstakil mutasarrıflıklardan muntazardır.

Milletin ma’rûzâtı zât-ı şâhâneye arz ve iblâğa muvaffak olunup da emn ü itimâd-ı milliyi hâiz bir hükümet-i meşrû’anın teşekkülüne kadar merci-i muhaberât Sivas’ta Umumî Kongre Heyet-i Temsiliyesi olacaktır.

İşbu mukarrerât bi’l-cümle teşkilât-ı milliye merâkizine tevdî ve ilân olunacaktır.

Yapılan itiraz ve tenkitler

Efendiler, bu son arz ettiğim tebligatımız üzerine, kısmen hafif ve fakat kısmen de oldukça şedîd itirazlara, mukavemetlere ve hatta mukabil teşebbüslere ve tehditlere ma’rûz kaldık. İtirazat ve tenkidât, yalnız son tebliğimiz ahkâmına münhasır kalmadı. Bu münasebetle daha başka noktalara da şümûl peyda etti. Bu hususta heyet-i âliyenize bir fikr-i mahsus vermiş olmak için bu yolda cereyân etmiş olan muhaberâttan bazılarını kısaca arz etmekliğime müsaadenizi ricâ ederim.

Erzincan Müdafaa-i Hukuk Cemiyeti Heyet-i Merkeziyesi’nin 14 Eylül 335 tarihli telgrafında: “mukarrerâtını tatbikinden evvel, hükümet-i merkeziyeye kırk sekiz saat mühlet itasının muvâfık olacağı umumca karar-gîr olmuştur” tarzında zararsız bir mütâlaa serd olunuyordu (Vesika: 87).

Diyarbekir’den 13. Kolordu Kumandanı Cevdet Bey, 14 Eylül 1919 tarihli uzun şifresinde: “merkez-i hükümetle büsbütün kat’-ı alâka edilerek merci-i muhaberât Kongre Heyet-i Temsiliyesi olursa, muhâlifler, siyasî bir maksat takip edenler bu hareketi hilâfete karşı isyan edilmiş göstererek efkârı taglît edeceklerdir”. “Bu vaziyet devam ederse memur ve askerin maaşatı ve iaşe masârifatı için menba ve tedbir düşünüldü mü?”. “Hükümet-i merkeziye İngiliz nüfûzu altındadır. Her türlü ısrar ve mesâiye rağmen başka türlü hareket edebilecek bir hükümet teşkiline imkân yoktur. İngilizler, hükümetin muvafakatıyla vâsi mikyasta bir işgal plânı tatbik ederse yeni baştan İngilizlerle muharebeye girişmeye tarafdâr mısınız? Ve girişildiği takdirde muvaffakiyetten ne dereceye kadar eminsiniz? Bu hareket-i musırrâne vatanın menâfiine muvâfık mıdır?” (Vesika: 88) tarzında birtakım mütâlaat ve sualleri ihtivâ ediyordu.

Erzurum Heyet-i Merkeziyesi’nin 15 Eylül 335 tarihli telgrafında: “Talimatnâmemizin altıncı maddesinin (yani Heyet-i Temsiliye’nin merciiyetine ait) nizamnâmemizle tevfîk edilmek üzere heyet-i merkeziyelerden muvafakat istihsali icap eder” denilmekte idi.

Malatya’da Kumandan İlyas Bey’in 15 Eylül 335 tarihli telgrafında: “Elaziz vilâyeti halkının, Kongre’nin maksat ve emelinden haberdâr edilerek hiç olmazsa bir derece tenvîrlerine değin bu hususun tehir edilmesi tensîb buyurulursa muvâfık bulduğumu arz eylerim” mütâlaası dermeyan ediliyordu (Vesika: 89).

İçinde bulunduğumuz Sivas’ın Müdafaa-i Hukuk Cemiyeti Heyet-i Merkeziyesi de uzun bir raporunda: “Tebliğ buyurulan mevâddın heyet-i mecmuasından memlekette bir idâre-i muvakkate ilân edileceği anlaşılmaktadır” maddesiyle başladıktan sonra “bunun, cemiyet nizamnâmesinin madde-i mahsusasına ve hiçbir maddesine istinâd etmek imkânı görülememekte olduğu hakkında” nazar-ı dikkatimiz celp ediliyor ve “zât-ı şâhâneye iblâğ-ı ma’rûzât edebilecek vesâili kemâl-i sükûn ve samimiyetle ve tatlı bir şekilde aramayı” tavsiye ediyordu (Vesika: 90).

Heyet-i Temsiliye azamızdan bulunup müteaddit davet ve ricâlarımıza rağmen bize refakat etmeyen, Sivas Kongresi’nde bulunmamak için mazeretler icat eden Servet Bey’in “Esselâmü aleyküm” hitab-ı dindarânesiyle başlayan 15 Eylül 335 tarihinde Trabzon’dan keşîde ettiği açık telgrafnâmesinde: “Sivas Kongresi beyannâmesini ve bi’l-âhire tebligatınızı aldık. Cevâben bildirdiğimiz mütâlaat Kâzım Paşa Hazretlerince görülmek arzu edilmiş ve görülmüştür.”... “Evvelâ Sivas Kongresi, umumî kongre şekline girmiş ve bir Heyet-i Temsiliye vücuda getirmiş olduğu anlaşılıyor ki bu cihet mukarrerâtımıza münâfidir.”... “Sivas Kongresi, Heyet-i Temsiliyemiz meyânına aza intihâbına salâhiyettar olamayacaktı.”... “Hükümet-i merkeziye ile kat’-i muhaberât bir emr-i vâki oldu.”... “Heyet-i Temsiliyenin merciiyeti meselesi efkâr-ı umumiye nazarında pek nahoş tesirler yapacaktır. Bu cihetten kat’iyen sarf-ı nazar buyurulmalıdır.”.. “Sivas Kongresi, Erzurum Nizamnâmesi’ni ta’dîle salâhiyettar değildir. Bu Kongre, Vilâyât-ı Şarkiye Heyet-i Temsiliyesi’ne tebaiyete mecbur olacaktı. Erzurum mukarrerâtı hakkında, ezhân-ı umumiyenin, bir devre-i ihtizâz geçirdiği bugünlerde, onun gayrı ahkâma şüpheli nazarlarla bakacağında şüphe buyurmayınız.”.. “Erzurum Kongresi ahkâmı haricinde yapılacak muameleye iştirâk edemeyeceğiz.” protestosuyla hitam buluyordu (Vesika: 91).

15. Kolordu Kumandanı Kâzım Karabekir Paşa’nın 15 Eylül 1919 tarihinde vuku bulan iş’ârâtında: “Sivas Kongresi’nin istifsârına cevâben, Trabzon heyetinden Servet, İzzet ve Zeki Beylerin vermek istedikleri cevâbı okudum. Pek yakından tanıdığım bu zevâta itimat ve hürmetim fevkalâdedir. Mûmâileyhümün mütâlaatına sâik olan fikr-i aslîyi anlıyorum ve tarafdârım” dedikten sonra teferruat hakkındaki nikat-ı nazarını serd ediyor ve ez-cümle “Erzurum Kongresi, Şarkî Anadolu vilâyâtı namınadır. Sivas Kongresi ise umum milleti temsil eden bir kongredir ki bu Kongre’nin de ayrıca bir heyet-i temsiliyesi olmak tabiidir. Ancak Sivas Umumî Kongresi Heyet-i Temsiliyesi, Şarkî Anadolu Vilâyâtı Heyet-i Temsiliyesi’ni ilga etmiş olmuyor. Bu Heyet-i Temsiliye bi’t-tabi her an mevcuttur. Yalnız bu Heyet-i Temsiliye’den olup elyevm Sivas Kongresi Heyet-i Temsiliyesi’ne dahil olmuş bulunanlar varsa, bunların, Şarkî Anadolu Vilâyâtı Heyet-i Temsiliyesi’nden istifa etmelerini talep etmek doğru olabilir. Sivas Kongresi, umum milletin menâfini ve Şarkî Anadolu Vilâyâtı Heyet-i Temsiliyesi de münhasıran Şarkî Anadolu vilâyâtının hukuk ve menâfiini muhafaza eder.”... “Heyet-i Temsiliye’nin merciiyet ve salâhiyet keyfiyeti, meselenin ruh-ı esâsîsini teşkil etmektedir ki bu mebhasta şimdiden istical edilmemesi hususunda sizinle tamamen hem-fikirim. Heyet-i Temsiliye teklifatından birden beşe kadar olan maddelerine gelince, bunların değil sorulmasını hatta beyannâme halinde veya bir temenni şeklinde bile neşrini fazla görürüm” mütâlaasında bulunuyordu (Vesika: 92).

Trabzon’da Servet Bey’e yazdığımız cevâbî telgrafla Kâzım Karabekir Paşa’ya verdiğimiz cevaptan da bahsedeyim. Servet Bey’e yazılan telgrafnâme şu idi:

Trabzon Heyet-i Merkeziyesi’nden sorulan mütâlaaya henüz cevap gelmedi. Bu husus ayrıca Kâzım Paşa Hazretlerinden de sorulmuştu. Mütâlaatın mezcine neden lüzum görüldüğü bi’t-tabi anlaşılamamıştır. Sıra ile vuku bulan mütâlaatımza aynı sıra ile ber-vech-i âti arz-ı cevap ediyorum:

Evvelâ, Sivas Kongresi’nin umumî bir kongre olacağı cümlenin malûmu idi. Bunun, sizce, başka mahiyette telâkki edilmekte olduğunu şimdi ilk defa sizden işitiyorum. Heyet-i Temsiliye meselesine gelince, bu heyet, esasen Erzurum Kongresi’nin intihap ve kabul ettiği heyettir. Elân bendenizle beraber Rauf Bey, Bekir Sami Bey, Raif Efendi, Şeyh Hacı Fevzi Efendi Sivas’ta hazır bulunmaktadırlar. Daha dört azamız noksan olmakla beraber ekseriyet vazifesini ifa etmektedir. Bu cihetin de zât-ı âlilerince bâriz bir surette ma’lûm olacağına şüphemiz yoktur. Çünkü sizi de vaziyetin ehemmiyetine binâen daha Erzurum’da iken davet etmiş ve diğer rüfekanın beraber götürüleceği bildirilmişti. Sivas Umumî Kongresi’nin, nizamnâmemizin sekizinci maddesi mûcibince bazı aza ile Heyet-i Temsiliyemizi takviye edebileceği beraber mevzu-i bahis olmuş ve bunda da beis görülmemiş, bilakis vahdet-i umumiyeyi temsil için bu, lâzimeden addedilmişti. Sivas Umumî Kongresi’nde bundan başka bir şey yapılmamıştır. Hükümet-i merkeziye ile kat’-i muhâberât, mukarrerât-ı esasiyemizin dördüncü maddesinin haricinde değil, dahilinde ve hatta o muhteviyâtın istiap edemeyeceği vârid-i hâtır olmayan hıyanetkârâne esbâba müstenid mahiyettedir. Esasen bu emr-i vâkii yapan biz değil, hükümet-i merkeziyedir. Şifre telgrafnâmemizin tatbik-i muhteviyâtı bir emr-i zarurîdir. Bundan, hiçbir suretle sarf-ı nazar etmeye imkân kalmamıştır. Biz, cihet-i tatbikiyede rey-i muvâfakatınızı istihsale teşebbüsü bir vazife addettik. Muvafakat edip etmemek, sizce takdir olunacak bir keyfiyettir. Yalnız şunu da arz edeyim ki bugün bütün Anadolu ve Rumeli’nin müttehiden harekete mecbur olduğu bir istikamette, ekalliyetin değil ekseriyetin muvâfakatine tâbi olmak ve ekalliyetleri bu tâbiiyete ircâ’ etmek mecburiyet-i kat’iyesi vardır. Merciiyet ve salâhiyet meselesi hakkında daha makul bir nokta-i nazarınız varsa lütfen bildiriniz. İttihazı zarurî görülen bugünkü tarz-ı hareket dikkatle tetkik buyurulursa tamamen nizamnâmemize ve Erzurum Kongresi mukarrerât-ı esasiyesine mutabıktır. Bunun haricine çıkıldığı noktayı göremiyorum. Binâenaleyh zât-ı âlilerinizin kendinizi hariç bırakmak istediğiniz nizamnâme ve mukarrerât-ı malûme fevkindeki icrââtın izah buyurulmasını ricâ ederim. Bugün gayr-i kabil-i ictinâb bir hareket varsa, o da hükümet-i merkeziyenin mukadderât-ı millet ve memleketi alçakça İngilizlerin arzusuna tevdî ve kendi menfaatlerine kurban etmesidir. Buna karşı buraca ittihâz olunan karardan başka bir karar ittihâzına imkân varsa lütfen bildiriniz.

Kâzım Karabekir Paşa’ya da verdiğimiz mufassal cevâbın mukaddemâtı aynen şöyle idi:

“Servet ve İzzet Beylerin, Heyet-i Temsiliye’nin Trabzon Heyet-i Merkeziyesi’nden istîzâh eylediği hususâta cevâben çektikleri açık telgrafnâme alındı. Muhteviyâtının açık olarak işâası mahzurdan sâlim olmayan bu mütâlaatı, Heyet-i Temsiliye, tamamen Servet ve İzzet Beylerin şahsî mütâlaaları olarak telâkki eder. Heyet-i Temsiliye, ta’mîmen talep ettiği mütâlaatı, İzzet ve Servet Beylerden değil, nizamnâme mûcibince Trabzon Heyet-i Merkeziyesi’nden talep etmiştir. Servet ve İzzet Beylerin nokta-i nazarlarını hâvi hususi telgrafnâme ile taraf-ı âlinizden hem kendilerine ve hem de Heyet-i Temsiliye’ye cevap olmak üzere dermeyan buyurulan mütâlaat hakkında da ber-vech-i âti izâhâta lüzum görülmüştür:

a) Evvelâ; mûmâileyhümâyı, malûmunuz olan mütâlaata sâik olan fikr-i aslîyi keşfetmek maa’t-teessüf Heyet-i Temsiliyece mümkün olamamıştır.

b) Nizamnâmenin dördüncü maddesi muhteviyâtı, bir idâre-i muvakkate teşkili esbâb ve şerâitini izah eder. Halbuki ma’lûm vakayi-i ahire-i ihanetkârâne sebebiyle ittihâz edilmiş ve edilmesi lüzumu hakkında mütâlaa sorulmuş olan tedâbîr, hiçbir vakit idâre-i muvakkate teşkil etmek gayesine ma’tûf değildir. Binâenaleyh bu hususla dördüncü madde arasında münasebet aramaya lüzum yoktur. Tedâbîr, zât-ı şâhâneye doğrudan doğruya arz-ı hale yol bulmak ve meşrû’ bir kabinenin mevkii iktidara is’âdını istirham etmek maksadına ma’tûftur.

c) Sivas’ta in’ikad eden Kongre, Garbî Anadolu murahhaslarıyla Erzurum Kongresi’nin heyet-i umumiyesi, binâenaleyh umum şarkî Anadolu vilâyâtı namına sahib-i salâhiyet olmak üzere, Kongre’nin kararına tevfîkan intihap edilen bir heyet-i mahsusa bulundurmakla, Sivas Kongresi bi’t-tabi umum Anadolu ve Rumeli namına ve bütün milleti temsil etmek üzere umumî bir kongre halini kesbetmiştir. İşbu Kongre, Erzurum Kongresi mukarrerât ve teşkilâtını aynen, fakat bi’t-tabi teşmilen kabul eylemiş ve bi’n-netice Şarkî Anadolu Müdafaa-i Hukuk Cemiyeti, Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti unvan-ı şâmili altında tevsian tevhîd edilmiştir.

Nizamnâmenin üçüncü maddesi ve Kongre’nin mukarrerât-ı esasiyesi, zaten bu gaye-i âliyenin temînini emel-i kat’î olarak göstermiştir. Sivas Umumî Kongresi, Erzurum Kongresi’nde Şarkî Anadolu Müdafaa-i Hukuk Cemiyeti namına intihap eylediği Heyet-i Temsiliye’ye, tamamen beyan-ı itimat ederek, aynen Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti için Heyet-i Temsiliye olarak kabul eylemiştir. Buna nazaran, Sivas Umumî Kongresi’nin kararları başka, Erzurum Kongresi’nin kararları başka ve Şarkî Anadolu Müdafaa-i Hukuk Cemiyeti’nin Heyet-i Temsiliyesi başka ve Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti’nin Heyet-i Temsiliyesi başka gibi başkalıklar ve ayrılıklar elbette mevzu-i bahis olamaz ve bunun mevzu-i bahis olması şüphesiz ki pek samimî olan maksad-ı vahdet ve gaye-i mukaddesemiz için son derece muzırdır. Bu takdirde biribirini ilga eden heyet-i temsiliyeler olmadığı gibi, birine dahil olunca, diğerinden istifasını talep etmek doğru olabileceği azalar da mevcut değildir. Bugün, umum Anadolu ve Rumeli’ye şâmil olan Cemiyetimizin, Sivas’ta bulunan yegâne Heyet-i Temsiliyesi; Erzurum Kongresi’nde nizamnâmenin mevâdd-ı mahsusasına tevfîkan müntehap dokuz zattan beşinin huzuruyla ifa-yı vazifeye devam etmektedir”... “Hukuk ve salâhiyeti ve menâfii Şarkî Anadolu vilâyâtından bi’t-tabi hiçbir vechile az olmayan Garbî Anadolu’nun, muhik ve meşrû’ olan mütâlaat ve tekâlifini nazar-ı dikkate almayarak onları, ale’l-ıtlâk tâbi vaziyetinde bulundurmaya kalkışmak, bizim aklımızın bir türlü kabul edemediği hususâttandır.” ... “Bu sebeple Heyet-i Temsiliyemiz altı aza ilâvesiyle takviye olunmuştur” (Vesika: 93).

Bundan sonra daha birçok izâhâtı ihtivâ eden bu telgrafnâmemiz, aynen Trabzon Heyet-i Merkeziyesi’ne de keşîde edilmiştir (Vesika: 94).

Bu münakaşat üzerinde daha bir hayli izah ve istîzâhlar oldu. Hatta “Müdafaa-i Hukuk Heyeti Trabzon Merkezi” imza-yı mevhûmuyla diğer vilâyâta aleyhimizde telgraflar da çekildiği görüldü (Vesika: 95). Nihayet on beş gün sonra Trabzon’dan bir telgrafnâme aldık. Fakat Servet Bey’den değil... Aynen arz edersem vaziyet anlaşılır.

Sureti zîrde derc edilen Trabzon Belediye Heyeti’nin telgrafı Dersaadet’e şimdi keşîde ediliyor. Bir sureti 15. Kolordu Kumandanlığı’na yazdırıldığı maruzdur.

Bugüne kadar Anadolu’dan yükselen feryâd-ı milliyi, Trabzon kendisine mahsus vakar ve sekînetle tetkik ve takip etti. Memleketin bu vaziyete fazla tahammülü yoktur. Muhabbet-i vataniyeniz varsa artık terk-i mevki ediniz Paşa Hazretleri.$kitap$, 1719) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 12, $kitap$Kâzım Karabekir Paşa'nın tavsiyeleri$kitap$, $kitap$Kâzım Karabekir Paşa’dan 17 Eylül 335 tarihinde de zata mahsus bir şifre aldım. Pek samimî ve uhuvvetkârâne bir lisanla yazılmış olan bu şifre bir iki ihtarı ihtivâ ediyordu. Kâzım Karabekir Paşa: “Paşam, diyor, Sivas’tan gelen tebligat ve ta’mîmler, kâh Heyet-i Temsiliye namına ve kâh re’sendir. 10 Eylül 335 tarihinde, Dersaadet’teki hükümete hitaben, re’sen tebligat ve ihtaratınız vâki olmaktadır. Buna itimat ve emniyet buyurunuz ki bu tarzda imzanızla vâki olan tebligat, sizi en ziyade hürmetle sevenler nezdinde bile büyük bir samimiyetle ve selâmet-i fikirle tenkit olunuyor. ………….. Bunun ne kadar müessir ve aksü’l-amele sâik olacağını takdir buyurursunuz.”... “Binâenaleyh Heyet-i Temsiliye ve Kongre mukarrerâtını daima imzasız, sadece Heyet-i Temsiliye diye neşrini ricâ ederim.” Telgrafnâme şu cümlelerle hitam buluyordu. “Zât-ı samilerinin her halde ortada münferit bir şekilde görülmemesi mukteza-yı nef’-i memlekettir. İttifak-ı ârâ ile (bu noktada reyleri toplanan zevât veya heyetin kimler olduğunu henüz bugüne kadar öğrenmek müyesser olmamıştır.) ma’rûz olan işbu ricâlarımın hüsn-i telâkki buyurulacağından eminim, ellerinizden öperim” (Vesika: 96)...

Kâzım Karabekir Paşa’yı samimî olarak tereddüt ve tenkide düşürdüğünü gördüğünüz noktaları mümkün olduğu kadar bâriz olarak muhakeme ve izaha ihtiyaç derkârdır. O tarihteki hissiyât ve efkârımın mahsul-i ilhamı olan mütâlaamı, bugünün yeni tesirâtına kaptırmaktan ihtirâzen, o tarihte verdiğim cevâbı aynen arz etmeyi tercih ederim:

C: Muhterem kardeşim, derin bir samimiyete müstenid olduğuna asla şüphe etmediğim kanaatinizi açık bir lisan-ı uhuvvetle bildirmiş olmanız revâbıt-ı uhuvvetimizin tarsînine ve kalbî memnuniyetimin tecellisine bâdi olmuştur. Tasavvur buyurulan mehâzîri tamamen takdir ediyorum. 10 Eylül tarihinde re’sen hükümete vuku bulmuş bir tebliğim yoktur. Yalnız telgrafhanede bulunduğum bir sırada bi’t-tesâdüf Dahiliye Nazırı Âdil Bey ile makine başında karşı karşıya geliverdik. Onun Sivas Valisi Reşit Paşa’ya verdiği manasız cevaplara karşı bendeniz sırf şahsî olmak üzere mûmâileyhin şahsına hitaben malûmunuz olan biraz sertçe ihtaratta bulundum. Bu adeta bir muhavere şeklinde câri olmuştur. Bundan başka gerek hükümete ve gerek zât-ı şâhâneye ve gerek ecânibe vuku bulan mürâcaatlarda ale’l-ıtlâk “Kongre Heyeti” veya “Heyet-i Temsiliye” ifadesi imza makamına kaim olmuştur. Yalnız Amerika Senatosu’na yazılan ve malûmunuz olan bir mektuba Kongre kararıyla beş kişi vaz’-ı imza etmiştir ki bu meyânda bendenizin de imzam vardır. Dahilî olan alenî muhhaberâta gelince, bunda da Heyet-i Temsiliye ibaresini imza makamında kullanmakta idik. Ancak bunun bazı taraflarca su-i tesir ve adem-i emniyeti mûcib olduğu görüldü. Fi’l-hakika böyle umumî bir tâbirin delâlet eylediği şahsiyetler ve kuvvet gizli kalıyor. Ortada mes’ûl kimdir? Bazı taraflardan, bilhassa Kastamonu, Ankara, Malatya, Niğde, Canik gibi yerlerden doğrudan doğruya şahsen makine başına çağrılmaya başlandım. Adeta Heyet-i Temsiliye unvanı altında gizlenen şahıslarla, müşâreket-i şahsiyem olup olmadığına dair bir tereddüt emâresi hissolundu. Hatta Trabzon’dan Servet Bey de Heyet-i Temsiliye imzalı tebligatı su-i telâkki ve heyet-i mezkûrenin keyfiyet ve kemiyeti hakkında birçok yanlış mütâlaalardan sonra şahsen bendenizi makine başına çağırdı. Görüşüldükten sonra bütün bu münakaşaların sebebinin imzanın Heyet-i Temsiliye olarak, mevhûm bir şahsiyet ifade eder tarzda vaz’ edilmiş olduğunu söyledi. İşte bu esbâbdan nâşi bu imza meselesi iş’âr-ı birâderîlerinden evvel Heyet-i Temsiliye’ce mevzu-ı müzakere olmuştu. Heyet-i Temsiliye’nin hafî bir komite heyet-i icraiyesi olmayıp hükümetin müsaade-i resmiyesini almış kanunî, meşrû’ bir cemiyetin mümessillerinden mürekkeb bulunması cihetiyle kanun-ı mahsusuna tevfîkan, mukarrerât ve tebligatın bir şahs-ı mes’ûl tarafından imzalanması usûlü zarurî görülmüştü ve Heyet-i Temsiliye’nin tebligat ve neşriyatına umumî ve mevhûm bir nam izafesi suretiyle düşeceği gayr-i kanunî şeklinden dolayı hâsıl olacak mahzurlar cereyân-ı millî aleyhdârlarının esasen yapmakta oldukları muzır propagandalara imza bulunmak yüzünden ilâve edebilecekleri zarardan pek fazla görüldü ve bi’n-netice müttefikan, vaz’-ı imza usûlü taht-ı karara alındı. Bu karara rağmen, bu defa vuku bulan ihtar-ı birâderîleri üzerine meselenin bir kere daha mevki-i tezekküre vaz’ını Heyet-i Temsiliye’ye teklif ettim. Evvelce dermeyan edilmiş olan esbâb ve mütâlaata binâen aynı suretle yazılan şeylerin Heyet-i Temsiliye kararıyla olduğu tasrih edilmek üzere yazılmasına müttefikan karar verdiler. Şahsım mevzu-i bahis olmak itibarıyla bu müzakerede bî-taraf kalmayı münasip gördüm. Prensip olarak bir zatın imza etmesi kabul edildikten sonra benim yerime diğer bir zatın imza etmesi mevzu-i bahis oldu. Bu noktada heyetin dermeyan eylediği mehâzîr şunlardır: Bütün cihan benim bu işin içinde bulunduğumu bilir. Bugün diğer bir zatın imzasıyla tebligata başlanınca ve benim ismimin ortadan kalkmasıyla ya aramızda bir nifak ve iftirâk olduğuna hükmolunacak veyahut herhangi bir zat imza eylediği halde benim ortaya çıkmaktan mücânib, gayr-i meşrû’ bir vaziyette olduğuma ve binâenaleyh harekâtın gayr-i meşrû’ bulunduğu zehâbına düşülecektir. Bundan sarf-ı nazarla, heyet-i umumiyeye itimat ve emniyet-bahş olacak diğer bir arkadaşımız, imzasıyla ortaya çıkınca bugün benim hakkımda vârid olan mehâzîr aynen o arkadaşımızın da hakkında vârid olacaktır. O halde onun da çekilip diğer birinin vaz’-ı imzaya başlaması gibi bi’n-netice bizim için eser-i zaaf teşkil edecek olan bir silsile takip etmek lâzımdır. Bilmem bu ciheti ne dereceye kadar tasvip buyurursunuz? Fi’l-hakika bendenizin şahsım, bilhassa işin mebdeinde hedef-i taarruz gibi tasavvur edilmişti. Fakat gerek dahilen ve gerek haricen muhtemel olan taarruzlar vâki olmuş, elhamdülillah kâmilen maksadımız lehine neticelenmiştir. Hükümet-i merkeziye ve bedhâhân, her teşebbüsünde makhûr olmuştur. Ecânibe gelince, Amerikalılar, Fransızlar ve İngilizlerle pek ciddî temas hâsıl olmuş ve bunların Sivas’a kadar gelen sahib-i salâhiyet memûrîni lehimizde bizimle hüsn-i münasebata girişmişlerdir. Bizim de dahil olduğumuz Kuvâ-yı Milliye’nin, bir iki kişinin eser-i tahrikatı olmayıp tamamen millî ve umumî bir şekil ve mahiyette olduğunu ıttılâımız dahilinde bâ-rapor mercilerine bildirmişlerdir. Bir de bu gibi harekâtta az çok önayak olanlar hakkında memleketimizde ma’lûm olan ahlâksızlık icabı bazı kirli vicdanlı insanların kîl ü kalinin önüne geçmek mümkün değildir. Bu hâlet-i hissiye her millette de aynıdır. Bu gibi mahzurlara karşı buraca düşünülen yegâne çare, bizim sarsılmaz bir tesanüd-i samimiyetle maksad-ı mübeccelimize yürümekte bir an tereddüt göstermemekliğimizdir. Bendeniz menâfi-i umumiyeye ait ve şâmil olan ef’âl ve harekâtımızda, zâtî içtihâdâtımla değil, umum rüfeka-yı kirâmımın vicdanî ve samimî birliğiyle hareketi tercih ettiğim zât-ı birâderîlerince müsellemdir. Maahaza bu hususta başkaca vârid olacak mütâlaa-i birâderîlerinin iş’ârına intizâr eder, kemâl-i hürmet ve samimiyetle gözlerinizden öperim kardeşim.

Efendiler, İstanbul hükümetiyle kat’-ı muhhaberât eylediğimiz 12 Eylül 335 tarihinden sonra Ferit Paşa Kabinesi’nin sukutu tarihine kadar muhtelif tarihlerde tekrar pâdişâha, ecnebi mümessillere, İstanbul Şehremaneti’ne ve umum matbûata muhtelif muhtıra ve beyannâmeler yazıldı (Vesika: 97).

Padişahın beyannamesi

20 Eylül 335 tarihli, Sadrazam Damat Ferit imzalı bir tebliğ-i umumî ile pâdişâhın da bir beyannâmesinin intişar ettiğini hatırlayacaksınız (Vesika: 98). Bu beyannâmenin şâyân-ı dikkat noktalarını tekrar hatırlatmak isterim. Bu noktaları sıra ile işaret edeceğim:

Hükümetin takip ettiği siyaset neticesinde İzmir fecâyii Avrupa düvel ve milel-i mütemeddinesinin nazar-ı dikkat ve meveddetini celp etti.

Bir heyet-i mahsusa, mahallinde bî-tarafâne tahkikata ibtidâr etti. Hakkımız enzâr-ı medeniyette tezâhür etmektedir.

Vahdet-i milliyemizi ihlâl edecek hiçbir karar ve teklif olmadı.

Bazı kimseler tarafından güya ahali ile hükümet arasında muhalefet olduğu ilân ediliyor.

Bu hal, şerâit-i kanuniye dairesinde bir an evvel icrasını arzu eylediğimiz intihâbatı da dûçâr-ı tehir ediyor ve sulhun takarrüb eylemekte bulunduğu bir sırada, vücûdu lâbüd olan Heyet-i Mebusan’ın ictimâını ta’vîk eyleyecektir.

Bugün umum efrâd-ı milletimden intizârım evâmir-i hükümete tamamî-i ittibadır.

Düvel-i muazzamanın hissiyât-ı nasfetkârâneleri, Avrupa ve Amerika efkâr-ı umumiyesinin itidâlperverliği mevki ve haysiyetimizi temîn edecek bir sulha karîben nâiliyet ümidimi tevsîk eylemektedir.

Malum-ı âlileridir ki bu beyannâmenin neşr-i ta’mîmi bizim, memleketle İstanbul hükümeti arasında muhaberât ve münâsebâtı kat’ ettiğimiz ve bu noktada ısrar eylemekte bulunduğumuz günlerde vuku buluyor. Her halde verdiğimiz talimat ve evâmir-i umumiyeye riayet edildiği takdirde, hiçbir taraftan alınmaması ve millete okutturulmaması lâzimeden idi. Halbuki şimdi arz edeceğim bir telgrafnâmeden, mukarrerât ve tebligatımıza mugayir ve nokta-i nazarımıza külliyen muhâlif olarak bu beyannâmenin bazı taraflardan alındığı anlaşıldı.

Trabzon Mevki Kumandanı’na

Zât-ı şevket-simât-ı hazret-i tâc-dâr-ı ekremînin milletine karşı lütfen vuku bulan beyannâme-i hümâyûnlarının derhal memûrîn ve ahali-i beldeye tevdîi lâzımdır. Ta ki hükümet-i haine-i hâzıranın, melek-simât pâdişâhımız efendimizi ne kadar küstahâne bir cür’etle hâlâ iğfal etmekte olduklarını anlamayanlar kaldıysa, tamamen muttali olsunlar. Millet ve memleketi için kalb-i hümâyûnlarının ne kadar büyük bir şefkat ve muhabbetle mâli olduğunu gösteren işbu beyannâmede, en âşikâr bir surette göze çarpan hususu, kabinenin harekât-ı hainânesi hakkında atebe-i hilâfet-penâhîye millet tarafından arz olunan şikâyetnâmenin hâlâ vâsıl-ı ıttılâ-i şâhâneleri olmadığı keyfiyetidir. Çünkü millet ve vatana karşı bizzat kabine erkânının tevcîh ettiği hançer-i ihanete muttali olsalar idi bu hainleri bir dakika bile mevkilerinde tutmayacaklarına beyannâme-i hümâyûndaki samimiyeti ifade en büyük bir şahittir. Bu hainler, bu hakikati bildikleri için hilâfet-penâh efendimizi doğrudan doğruya milletle temasa getirmiyorlar. Binâenaleyh millete düşen vazife, pâdişâh-ı zî-şânına muhabbet ve sadakat-i müebbedesini tekrar ale’t-tekrar arz ve izhâr etmekle beraber umum millet ve ordunun bir kütle-i müttehide halinde hukuk-ı müeyyede-i şâhânelerini ve hayat-ı millet ve memleketi kurtarmağa çalıştıkları ve fakat bu hain kabinenin, bu hareket-i meşrû’a-i sadıkaneyi, pâdişâhımız efendimizden gizledikleri, büsbütün ma’kûs bir şekilde gösterdikleri hakikatini dün karar verildiği vechile atebe-i hilâfet-penâhîye bilâvasıta arz ve iblâğ etmektir. Erzurum ahalisinin bu bâbda yazacakları telgraf sureti oraya bildirilecektir.

21 Eylül 335

Kâzım Karabekir Paşa, bu telgrafını şöyle bir haşiye ile bize de bildiriyordu:

Bu bâbda mütâlaat-ı âlileri var mı? Bu beyannâme-i hümâyûn milletin pâdişâhına karşı arz-ı hakikat eylemesine tekrar bir fırsat vermiştir ki Erzurum ahalisi kabinenin bi’l-cümle cinayetlerini tekrar etmek suretiyle yeniden atabeye ma’rûzâtta bulunacaklardır. Bunun suretini ya berâ-yı keşîde veya berâ-yı ma’lumât heyet-i muhteremelerine takdim edeceğim.

Makine başında cevâben bildirdiğimiz mütâlaa şu idi:

Ferit Paşa Kabinesi’nin ef’âl ve harekât-ı cinayetkârânesine ait olan vesâik, millete lüzumu derecede, kurâ ve nevâhiye kadar tebliğ ve ta’mîm edilememiş olduğu malûm-ı âlileridir. Böyle olsa bile bu tebligat ile beyannâme-i hümâyûn muhteviyâtını karşılaştırarak mukayese ve muhakeme etmek ve hakikat-i hali istihrâc etmek kat’î değildir. Bu cihetle biz esasen böyle bir beyannâmenin Bâbıâli’de tasnî edilmekte olduğunu daha evvel haber almış ve bunun, ezhân-ı milleti teşvîşten, sıyânet için İstanbul’dan alınmamasını tensîb etmiştik. Zaten İstanbul’la muhaberât-ı resmiyenin münkatı’ bulunması hasebiyle doğrudan doğruya saraydan değil, yine Ferit Paşa’nın haşiyesiyle Bâbıâli’den verilen işbu beyannâmenin Sivas, Ankara, Kastamonu ve sâir merâkizde olduğu gibi hiçbir taraftan alınmamış olduğunu zannediyorduk. Bu beyannâmeyi almak için daha evvel milletin zât-ı şâhâneye arz-ı hal ve hakikat etmesine müsaade olunması lâzım gelirdi. Binâenaleyh bu beyannâmenin neşr ü ta’mîmine vesâteti faydalı bulmuyoruz. Fakat bu beyannâme Trabzon, Erzurum ve Sivas gibi merâkizde icap edenler tarafından okunmuş bulunduğuna nazaran, tasavvur buyurduğunuz gibi her merkezden İstanbul’a bir telgraf keşîdesi muvâfık olur.

Pâdişâhın bu beyannâmesinin, efkâr-ı millette hâsıl edeceğine şüphe olmayan menfî tesirâtın bir dereceye kadar önüne geçebilmek için mezkûr beyannâme muhteviyâtını tekzîb ve iptale medâr olacak tarzda pâdişâha bir cevap yazmayı ve bunu memlekette neşr ü ta’mîm ederek okutturmayı yegâne çare düşündük ve öyle yaptık (Vesika: 99).

Halit Bey'in Trabzon ve civarında teşkilât-ı milliyeye memur edilmesi

Efendiler, Trabzon’da bir iki zatın, pek hamiyetli ve muhterem olan Trabzon halkının hiç de ma’lumâtı taalluk etmediği halde, onlar namına, oradaki mevcudiyet-i milliyeyi şahıslarında temsile kalkıştıklarına ve bu yüzden tesebbüsât ve mukarrerât-ı milliyenin lüzumu gibi tatbik ve icrâ edilememekte olduğuna kani oldum. Trabzon’da vali bulunan Galip Bey namında bir zatın da menfî cereyânı tevlîde âmil olduğunu anladım. Buna binâen Trabzon civarında Torul’da bulunan ve henüz fiilen fırkasına kumandaya başlamamış bulunan Halit Bey’in Trabzon havalisinde teşkilât-ı milliyeye memur edilmesi muvâfık mütâlaa edildi ve Kolordu Kumandanı’na bu mütâlaa bildirildi. 20 Eylül 35’te alınan cevapta: “İngilizlere karşı ihfa edilen, Halit Bey’in mizacı iktizası, ihdâs etmesi muhtemel vaziyetlerin bu nazik zamanda belki ıslâhı mümkün olamaz” zemini üzerinde bazı mütâlaattan sonra, “Halit Bey haberim olmadan ma’rûzâtta bulunsa bile tervîc edilmemesi” bildiriliyordu (Vesika: 100).

Kâzım Karabekir Paşa’nın bu telgrafına verdiğimiz cevapta: İngiliz mahzurunun bizlerce mutasavver olmadığını ve şedîd ve kat’î hareketin mahzurlu görüldüğüne göre Trabzon’un ıslâhı neye ve ne gibi vasıtaya mütevakkıf ise onun doğrudan doğruya kendileri tarafından ittihâzını, 22 Eylül 335 tarihli bir şifre telgrafla, ricâ ettik (Vesika: 101).

Bizim, On Beşinci Kolordu Kumandanı’yla bu muhaberelerimiz tarihinde, Torul’dan Kaymakam Halit Bey de doğrudan doğruya bizimle muhabereye başladı. Kendisini cevapsız bırakmamak ve vaziyet hakkında tenvîr etmek maksadıyla mukabelede bulunduk.

On Beşinci Kolordu Kumandanı’nın, nev’ân-mâ bizim 22 Eylül 335 tarihli telgrafımıza cevap teşkil eden, 27 Eylül 335 tarihli bir şifre telgrafını aldık. Bunda halkı, evvelâ tenvîr ve irşad etmek vazifesini yaptıktan, temerrüd edenler görülürse, onları da lâyık oldukları muameleye ma’rûz bırakmaktan ibaret olan ve pek büyük tecrübelerle tahassul eden prensibini aynen Trabzon muhîtinde tatbik ettiğini beyandan ve Dokuzuncu Fırka Kumandanı Rüştü Bey’i, erkân-ı harbiyesiyle birlikte, Üçüncü Fırka Kumandanlığı vekâletiyle Trabzon’a gönderdiğini, Halit Bey’i Trabzon için münasip bulmadığını bildirdikten sonra “İngiliz telâkkisine gelince, âcizlerince mümkün olduğu müddetçe âşikâr ve maddî bir husûmetten ictinâbı tercih ederim” kanaati ifade olunuyordu (Vesika: 102). Buna verdiğim 29 Eylül 335 tarihli hususî ve şahsî cevâbımda şunları yazdım: “Trabzon vilâyeti efkâr-ı umumiyesi hakkında tamamen buraca da tenevvür edilmiştir. Trabzon merkezi müstesna olmak üzere bütün kaza ve livalarıyla muhabere edilmektedir. Merkezdeki hal dahi Vali’nin tevkif ve teb’îdinden sonra zâil olmuştur. (Vali’yi tevkif ve mahfûzen Erzurum’a gönderen, işaretim üzerine, Halit Bey’dir.) Rüştü Bey’in Üçüncü Fırka Kumandanlığı vekâletiyle Trabzon’a gönderilmesinde vârid-i hâtırım olan nikatı arz edeceğim.

Evvelâ, Vali’yi tevkif eden Halit Bey’dir. Birkaç gün sonra Rüştü Bey’in bu suretle gönderilmesi Halit Bey’in hareketini oradaki bedhâhâna karşı tenkit gibi olabilir. Saniyen, Halit Bey mühim vaziyetlerde, fırkasının başına geçmeğe müterakkıb iken, bugün geçirmekte olduğumuz mühim ve tarihî âvânda, diğer bir zatın yerine geldiğini görmekten müteessir olabilir. Bu tertipten sarf-ı nazar buyurulmasını ricâ ederim. Maahaza kolordunuzun hususât-ı askeriyesine müdahale etmek istemem (Vesika: 103).

Kâzım Karabekir Paşa’nın verdiği 2 Teşrinievvel 335 tarihli uzun cevapta: Bu muamelenin Halit Bey’in mürâcaatı üzerine olduğunu ve kendisine vaziyeti lâyıkıyle anlatmak için Erzurum’a davet edildiğini bildirdi (Vesika: 104). Halbuki 1 Teşrinievvel 1919 tarihinde Üçüncü Fırka Emir Zâbiti Mülâzım-ı evvel Tarık imzasıyla, Seryaverim Cevat Abbas Bey’e gelen hususî bir şifrenin nihayet cümleleri şöyle idi:

Ahîren Kumandan Bey, Üçüncü Fırka kumanda vaziyet-i hâzırasının tebdilini, kolordudan talep etti. Şayet kolordu bu teklifi kabul ve icrâ etmezse bilâ-emir fiilen kumandaya ibtidâr eyleyeceğini ve karar-ı sâbık vechile kolordudan ayrılarak Kongre’yi re’sen âmir tanıyacağını arz eylerim. Paşa Hazretlerini lüzumu vechile tenvîr buyurunuz efendim (Vesika: 105).

Bu tarihten on beş gün sonra idi, Kâzım Karabekir Paşa’dan 17 Teşrinievvel 335 tarihli şu telgrafı aldım:

Mıntıka-i âcizîde arzu-yı millînin temîn ve tatbiki için son noktaya kadar askerlikten ve silsile-i merâtibden ayrılmamak cihetini, âtinin zabt ü rabtı için dahi elzem görüyorum. Cür’etle basiretin mezc edilmediği yerlerde ve işlerde, netice pek parlak da olsa, tez elden ma’kûs ve mahkûm olduğu emsaliyle sâbittir. Bilhassa, İngiliz, Fransız mümessillerinin bulunduğu Trabzon muhîtinde silsile-i merâtibin rana görülmesine ve pek basiretkâr harekete ihtiyaç, fevkalâdedir.
Maa’t-teessüf verdiğim sarîh talimata rağmen Halit Bey’in bizzat ve kıyafet-i askeriyesiyle, Vali’yi tevkif ettiği garabeti, dile destan olmuştur. (Halit Bey’i bu harekete sevk edenin kim olduğunu arz etmiştim.) İntihâbât meselesinde de bu suretle ibrâz-ı faaliyet ederse, kendi haklarında İngilizlerce vâki olan demarşın tekerrürü ve müşkil vaziyetin tahassulü, gayr-i kabil-i ictinâb olur. (İntihabat meselesinin tesrî’ ve arzu-yı millîye mutabık temîni için Halit Bey’e ve sâir icap eden birçok zevâta, sarf-ı himmet ve gayret eylemeleri bilhassa ricâ edilmişti. Bir de, İngiliz demarşının gayr-i kabil-i ictinâb ne gibi bir vaziyet vücuda getirebileceğini, kendi vaziyetimi göz önüne getirerek bir türlü anlayamamış olduğumu itiraf edeyim.) Bunun için mîr-i mûmâileyh ile muhabere edilmeyerek arzu-yı âlilerinin tatbikinde delâlet-i âcizânemi istirham eylerim. Mûmâileyhin vaziyet-i zâtîyesi her türlü davadan berî ise herhangi bir mıntıkadan mebus intihâbı hakkındaki fikr-i samilerinin iş’ârı maruzdur.

Bu telgrafa 19 Teşrinievvel 335 tarihinde sadece şu cevâbı verdim:

Halit Bey’in meb’ûs olmak veya olmamak hususundaki temâyülâtını bilemediğimden bu bâbda beyan-ı mütâlaa edemeyeceğim efendim.

Efendiler, Ferit Paşa Kabinesi’nin sukutuna kadar geçen günler zarfında karşılaştığımız mesâil mütenevvidir. Mevâni ve müşkilât az değildi. Bunların kâffesini ta’dâd ve izaha kalkışmak heyet-i aliyyenizi çok yorabilir. Bu sebeple, bu safhayı ikmâl edeceğini tasavvur ettiğim bazı noktalara yalnız, temas etmekle iktifâ edeceğim.

Ali Galip’in tavsiyesi üzerine, hükümet-i merkeziyece Dersim mutasarrıflığına tayin edildiği anlaşılan ve Sivas’a muvâsalat eden Osman Nuri Bey, 8 Eylül’de Sivas’ta alıkonuldu.

Cereyân-ı millî aleyhinde, harekât-ı hainânede bulunduğu tahakkuk eden Ankara Valisi Muhittin Paşa, maksad-ı mahsusla devre çıkmış idi. 13 Eylül’de Çorum’da bulunuyordu. Muhittin Paşa’nın derdestiyle mahfûzen Sivas’a sevki Ankara’da Kolordu Kumandanı’na ve Samsun’da Beşinci Kafkas Fırkası Kumandanı’na emir verildi. Muhittin Paşa mevkûfen Sivas’a getirilmiştir. Kendisiyle bizzat görüştüm. Nasâyih ve ihtarat-ı lâzimede bulunduktan sonra sinnine hürmeten Samsun üzerinden İstanbul’a gönderdim. Çorum Mutasarrıfı Samih Fethi Bey de üç dört gün sonra hususî tarzda Sivas’a davet olundu.

Harekât-ı milliyeye muhalefetleri anlaşılan Niğde Mutasarrıfı, Muhasebecisi ve Komiseri’nin tahte’l-hıfz Sivas’a sevkleri 16 Eylül’de Niğde’de Fırka Kumandanlığı’na emrolundu.$kitap$, 1746) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 13, $kitap$Kastamonu valisinin İstanbul Hükûmetince değiştirilmesi ve bundan çıkan hadise$kitap$, $kitap$Efendiler, Kastamonu’da vali bulunan İbrahim Bey, ben Ordu Müfettişi iken Erkân-ı Harbiye Reisim bulunan Miralay Kâzım Bey’in şahsen tanıdığı bir zat idi. Bu sebeple kendisine her türlü esrar tevdî olunmuştu. Aramızda şifre muhhaberât câri idi. Kendisi hükümet-i merkeziye tarafından İstanbul’a davet olundu. Bu davete asla icâbet etmemesi lâzım gelirken, anlaşılmaz esbâb ve mülâhazat ile –İstanbul’da tevkif olunmak için– Kastamonu’yu terk etmişti. İstanbul, İbrahim Bey’in yerine diğerini Kastamonu’ya vali tayin etmişti. Bu zat, 16 Eylül’de İnebolu’ya muvâsalat etmiş bulunuyordu. Mûmâileyhin tevkifini, mahallinde icap edenlere emrettik. Bu meselede enteresan küçük bir safha oldu. Müsaadenizle biraz tafsil edeyim; Kastamonu’da ve Kastamonu vilâyeti dahilinde zaaf ve tereddüt âsârı meşhûd olmaya başlayınca, Kastamonu’ya şâyân-ı emniyet ve muktedir bir zâbitin gönderilmesini Ankara’da bulunan Ali Fuat Paşa’dan ricâ etmiştim. Fuat Paşa, Kastamonu mevki kumandanı sıfatıyla oraya Miralay Osman Bey’i göndermişti. Osman Bey, tam 16 Eylül günü Kastamonu’ya muvâsalat etmişti ve yeni gelen vali hakkında verdiğimiz emrin tatbikini mîr-i mûmâileyhten intizâr ediyorduk. Arz ettiğim emri verdikten sonra, tatbikat ve icrâât hakkında telgraf başında ma’lumâta intizâr ediyordum. Gece olmuştu. İstediğim ma’lumâtı verecek, Kastamonu’da bir muhatap bulamıyordum. Nihayet, 16/17 Eylül gecesi, Kastamonu ve Havalisi Kumandanı Miralay Osman Bey, Kastamonu telgrafhanesine geldi ve aynen şu telgrafı verdi:

Bugün Kastamonu’ya geldim. Hükümet-i merkeziyenin adamları ve Vali Vekili ve Jandarma Kumandanı’nın dessâslığı ile hanemde tevkif edildim. Timsal-i hamiyet zâbitânımızın himmetleriyle şimdi kurtuldum. Ben de Vali Vekili’ni ve Jandarma Alay Kumandanı’nı beraber tevkif ettirdim. Telgrafhaneyi işgal ettim. Buradaki vaziyet mühimdir. Kongre’ye istirham ederim, bütün mukarrerâtından burayı haberdâr ederek Kastamonu ahali-i muhteremesini tenvîr buyursun. Yeni Vali’nin İnebolu’ya indiği müstahberdir, hakkında ne muamele yapılacaktır? Burada vali vekili ve sâire tayini hakkında Millî Kongre’nin bana salâhiyet vermesine ve işbu istirhamımın cevâbına makine başında şimdi intizâr eylediğim maruzdur.

Osman Bey’le makine başındaki muhaberemiz şu suretle devam etti. Kendisinden sordum:

“Elyevm orada vaziyete hâkim misiniz? Ne kadar kuvvetiniz var? Orada erkân-ı vilâyetten şâyân-ı itimat kim vardır? Yeni tayin olunup İnebolu’ya geldiği haber alınan valinin ismi nedir?”

Osman Bey’in cevâbı şu idi: “Hâlen vilâyete hâkimim, her halde Kongre’nin müzâhir olarak beni tenvîr etmesi lâzımdır. Tayin olunan vali, Konya valiliğinden mütekaid, gayet eski bir zat olduğu rivayet olunuyor, ismi Ali Rıza’dır. Kuvvetim, iki yüz elli kişi çıkarır bir tabur ve dört tüfekli bir mitralyöz bölüğünden ibarettir. Halk ile henüz görüşülememiştir. Erkân-ı vilâyetten Defterdar Ferit Bey vardır.”

Osman Bey’e şu emri verdim: “Şimdi bizzat vali vekâletini deruhde buyurunuz ve bütün kuvâ-yı askeriye ve mülkiyeyi elinize almaya tamamen salâhiyettarsınız. Gelmekte olan valiyi, derhal tevkif ettirecek tedâbîr-i seria ittihâz buyurunuz, icrââtınıza fiilen mümânaat edenlere karşı bilâ-tereddüt silâh istimâl ettiriniz. Vilâyet defterdarı, benim Diyarbekir’dan tanıdığım Ferit Bey ise size muâvenet etmesi lâzımdır. Bolu Mutasarrıfı’na, aldığınız vaziyet ve salâhiyeti şimdi bildirerek onun da İstanbul’a karşı aynı vechile hareket etmesini tarafımızdan söyleyiniz. Sinop Mutasarrıfı Mazhar Tevfik Bey’e de benim tarafımdan aynı talimatı veriniz. Yanınızda hangi şifre miftâhı vardır?”

Osman Bey’in cevâbı: “Vali vekâletini Defterdar Ferit Bey’e vereceğim, kendim deruhde edemeyeceğim. Bildiğiniz Ferit Bey’dir. Sinop Mutasarrıfı bildiğinizdir, kendisi azledilmiştir. Vekâlet, Jandarma Tabur Kumandanı Remzi Bey’dedir. Mazhar Tevfik Bey’in Sinop’ta olduğu bildiriliyor. Şifre miftâhı, mevkûf Alay Kumandanı’ndadır. Talep edildi, alacağım cevâba göre arz ederim efendim.”

“Yanınızda başka şifre miftâhı var mıdır? Ferit Bey şimdi nerededir, vaziyetten ma’lumâttar mıdır?” diye sordum.

“Vaziyetten ma’lumâtı yoktur. Şimdi çağrıldı, gelecektir. Ben hiç şifre miftâhı almadım çünkü tevkif edileceğimi bilmiyordum. Makam şifresiyle yazarım ümidinde idim” cevâbını verdi.

“Oradaki Jandarma Tabur Kumandanı kimdir, ne kadar jandarma kuvveti vardır. Emriniz altına girdi mi?” sualini yazdırdım. Buna da verdiği cevapta:

“Jandarma Kumandanı Emin Bey, yanımda ve benimle teşrik-i mesâi etmiştir, merkezde jandarma mevcudu otuz beş kadardır. Polis Müdürü Halil Bey de yanımda ve benimle teşrik-i mesâi etmiştir, mevcudu kırk tanedir. Piyade Tabur Kumandanı Şerif Bey, kendisi biraz budala olduğundan şimdilik tevkif edilmiştir. Jandarma Tabur Kumandanı Emin Bey yüzbaşıdır. Defterdar Ferit Bey geldi, yanımdadır.”

“Emin Bey’i biraz anlatır mısınız” sualine “318 neş’etli, Üsküplü Emin, tanırsınız. Mahsus ellerinizden öpüyorlar.”

Bunun üzerine şu satırları yazdırdım: “Emin Efendi’yi tanırım, teşekkür ederim. Ferit Bey’e vaziyeti anlattınız mı? Mühim hususât, makam şifresiyle bildirilebilir. Sinop Mutasarrıf Vekili olan Jandarma Kumandanı şâyân-ı emniyet olmadığı takdirde onun yerine sizce tensîb olunacak münasip birinin vekâlete geçirilmesi esbâb ve tedâbîrinin istikmâli düşünülmelidir. Muâvenete ihtiyaç görüyor musunuz?” Osman Bey: “Kuvvetçe ihtiyaç görüp görmediğimi bi’l-âhire arz edeceğim; Jandarma Tabur Kumandanı yeni geldiği için ahvâli ma’lûm olamamıştır Efendim” cevâbını verdi. Osman Bey’e başka bir söyleyeceği olup olmadığını ve Ferit Bey’le ahvâle dair görüşüp görüşmediklerini sorup anladıktan sonra, şu telgrafı yazdırdım:

Tedâbîr ve icrââtınızda muvaffakiyet temenni ederim. Bizi vaziyetinizden ve gelmekte olan valinin tevkif edildiğinden haberdâr buyurmanıza intizâr eyleriz.

Kastamonu da İstanbul'a karşı harekete geçiyor

Ferit Bey, Vali Vekili, Miralay Osman Bey, Kastamonu ve Havalisi Kumandanı sıfatıyla faaliyete başladıktan bir iki gün sonra, kendilerini tekrar telgraf başına davet ederek ma’lumât talep etmiştim.

İstanbul’da icap eden makamâta matlûb vechile umumun imzası tahtında telgraflar yazıldığı ve bi’l-umûm vilâyât ve elviyeye de bu telgrafların tebliğ kılındığı bildirilmekle beraber birtakım sualler de soruluyordu. Ez-cümle “Halk diyormuş ki: 1- Diğer vilâyât efkâr-ı umumiyesi bizimle beraber değiller midir? 2- Bu gayr-i tabii ahvâl ne zamana kadar devam edecektir? 3- Kabinenin temerrüdüne karşı ne gibi tedbir buyuruldu? Lütfen bizi tenvîr buyurunuz Paşam!”

Halka atfen tevcîh olunan bu suallerin Vali Vekili ve Kumandan Beylerin de fikirlerini işgal etmekte olduğuna hükmetmek ve ona göre cevap vermek zahmete değerdi. Binâenaleyh saatlerce Sivas-Kastamonu telini işgal eden uzun ma’lumât ve izâhât verildi. Bu izâhâtı şu suretle hulâsa edebilirim:

Tezâhürât-ı milliye, vatanın her köşesinde salâbet ve hararetle mevcuttur. Bütün vilâyetlerin en ufak köylerine kadar halk ve en ufak cüz’-i tâmmına kadar bütün ordularımız tamamen hassas ve vahdet-i kâmile halinde, tebliğ olunan mukarrerâtı tatbik ve icrâ eylemektedirler ve halkın ikinci ve üçüncü sualine cevap olmak üzere de:

Ne vakit ki Kastamonu halkı, bu hali gayr-i tabii bulup endişeye düşmek zaafından kurtularak maksadımızı istihsal edinceye kadar sebat etmekte eser-i tereddüt göstermeyecektir, işte o zaman bu gayr-i tabii hal kendiliğinden zâil olacaktır. Kabinenin temerrüdü tabiidir buna karşı başka tedbire kalkışmadan evvel ilk tedbirimizi hakkıyla ve her tarafta katiyetle tatbik etmek çarelerini düşünelim. Meselâ Bolu vaziyeti hakkında ne yapılmıştır? Bolu hizasına kadar tekmil mevâkiin İstanbul ile muhaberât-ı resmiyesinin kat’ olunduğundan emin miyiz? Buna dair, muntazır bulunduğumuz ma’lumât henüz vürûd etmedi. İşte, bu dediğim ilk tedbir, İstanbul’a kadar teşmil olunduğu takdirde kabinenin temerrüde takati kalmayacağını zannederim. Maahaza bundan sonra da bir inad-ı echelâne ve eblehâneye devam etmek isterlerse her halde daha müessir tedbirler tatbikine imkân vardır.

Bundan sonra Vali ve Kumandan’ın verdiği ma’lumâttan şunlar anlaşıldı: İnebolu’dan İstanbul’a iade edilen yeni vali Zonguldak’ta, Dahiliye Nâzırı’ndan şöyle bir emir almış:

“Bolu ve havalisi serbesttir, Zonguldak’a çıkınız, vilâyetin icap eden mahalleriyle muhabere ediniz ve emr-i ahîre kadar orada bekleyiniz. “Fi’l-hakika yeni vali, Zonguldak’ta kalmış ve tehdidâta başlamış. Ferit ve Osman Beyler, Zonguldak Mutasarrıfı’na yeni valiyi tevkif edip karadan Kastamonu’ya gönderilmesini emreylemişler, Mutasarrıf bunu yapmamış. Maahaza teşebbüsten haberdâr olan yeni vali, orada barınamayarak, Dersaadet’e avdet eylemiş (Vesika: 106).

Ali Fuat Paşa Garbi Anadolu Kuva-yi Milliye kumandanı

Bi’l-münâsebe arz etmiştim ki Yirminci Kolordu Kumandanı Ali Fuat Paşa, Kongre namına bazı mukarrerât ve tertibât ittihâz eylemişti. Ali Fuat Paşa’ya, Kongre’ce “Garbî Anadolu Kuvâ-yı Milliye Kumandanı” unvanı verildi. Paşa, Eskişehir ve havalisini millî bir mıntıka addedip kumandanlığına Süvari Kaymakamı Atıf Bey’i; Afyonkarahisar havalisini de millî bir mıntıka addedip kumandanlığa Yirmi üçüncü Fırka Kumandanı Ömer Lütfü Bey’i tayin etmişti. Bu fırka ile Anadolu’ya geldiğimizin daha ilk günlerinde temas ve iştigalde bulunulduğunu o günlere ait beyânâtım sırasında zikretmiştim. İstanbul hükümeti Fuat Paşa’nın yerine Hamdi Paşa’yı tayin ve i’zâm etmişti. Hamdi Paşa, Eskişehir’e kadar geldi. Orada, kendisine 16 Eylül’de İstanbul’a avdeti lüzumu tebliğ olundu.

İngilizler Eskişehir Mıntıkası Kuvâ-yı Milliye Kumandanı olan Atıf Bey’i tevkif edip İstanbul’a gönderdiler. Kuvâ-yı Milliye Kumandanı olan bir zatın kendini suhûletle hasım eline düşürmeyecek tedâbîr almış olması lâzım gelirdi. Bu husustaki gaflet ve tedbirsizlik kendisini kurtarmak için uzun zaman mütevâli teşebbüsâtta bulunmamızı icap ettirdi. Malûm-ı âliniz, o tarihte Eskişehir’de İngiliz kıtaatı vardı. Fuat Paşa, toplayabildiği millî kuvvetlerle bizzat Eskişehir’e yakın Cemşit mevkiine gitmişti. Eskişehir’i uzaktan ihata etti. Eskişehir’de bulunan Mü’telifîn Kuvvetleri Kumandanı General Sally Clade’in Fuat Paşa’ya gönderdiği bir mektupta kullanılan tâbirât ve Kuvâ-yı Milliyemizi suret-i tavsif, millî kumandanlarımızın ve Kuvâ-yı Milliyemizin yüksek şeref ve haysiyetlerine karşı bir tecâvüz telâkki edildiğinden ve mûmâileyh General’in hak ve salâhiyeti haricinde görüldüğünden bu hususta İstanbul’da bulunan Düvel-i itilâfiye mümessil-i siyasîlerinin bir muhtıra ile nazar-ı dikkatleri celp olunmuştu. 25 Eylül 1919 tarihinde General Sally Clade’in Fuat Paşa nezdine gönderdiği bir heyet –ki bir erkân-ı harp binbaşısı ile Eskişehir İngiliz Kontrol Zâbiti’nden mürekkeb idi– İngilizlerin, ahvâl-i dahiliyemize ve harekât-ı milliyemize kat’iyen müdahale eylemeyeceklerine dair söz verdiler. Bu sıralarda İngilizler, Merzifon’da bulunan kuvvetlerinin geriye alınması halinde memnun olup olmayacağımızı istimzâc eylemişlerdi. bi’t-tabi pek memnun olacağımızı bildirmiştik. Fi’l-hakika oradaki kuvvetlerini bütün ağırlıklarıyla beraber evvelâ, Samsun’a çektiler. Ba’dehu oradan da İstanbul’a naklettiler. Eskişehir’e hâkim olduktan sonra Fuat Paşa’yı, Bilecik ve Bursa havalisine göndermeyi düşünüyorduk.

Konya Valisi Cemal Bey İstanbul'a kaçıyor ve Konya halkı da İstanbul'u tanımıyor

Efendiler, Konya’da vali bulunan Cemal Bey, Ferit Paşa Kabinesi’nin Anadolu’da mühim bir nokta-i istinâdı haline geldi. Konya’da Ordu Müfettişi olan Cemal Paşa’nın İstanbul’a gidip gelememesi, orada bulunan Kolordu Kumandanı Salâhattin Bey’in mütereddidâne tavır ve hareketi ve en nihayet habersiz İstanbul’a çekilip gitmesi, Konya ve havalisini Vali Cemal Bey’in taht-ı hükmünde bırakmıştı. Oraya, maksadı yakından anlamış olan bir zatın gönderilmesine ihtiyaç vardı. Sivas’ta yanımızda bulunan Refet Bey’in gönderilmesi tensîb edildi. Refet Bey hareket etti. Konya’da Heyet-i Temsiliye tarafından bir kumandan gelmekte olduğu haber alınınca, erbâb-ı hamiyet canlanmış, diğer taraftan da Vali Cemal Bey hapishanede ne kadar kanlı katil, mevkûf varsa hepsini çıkarıp teslîh etmiş ve kendisine bir kuvvet yapmak istemişti. Konya ahali-i muhteremesi, bu zelilâne harekete karşı ayaklanarak mukteza-yı hamiyeti ifaya karar vermiş ve bunun farkına varan Cemal Bey, 26 Eylül’de İstanbul’a firâr eylemiştir (Vesika: 107). Halk, belediye dairesinde ictimâ ederek Hoca Vehbi Efendi’yi vali vekâletine tayin etmişti.

Refet Bey'in yerinde olmayan bazı teklifleri

Efendiler, şâyân-ı dikkat bir noktadır; bu anda hatırıma geldi. Heyet-i aliyyenize arz etmeden geçemeyeceğim. Sivas-Konya yolu üzerinde bir telgraf merkezinden, Refet Bey’den bir servis aldım. Refet Bey, bunda Konya ve havalisinde temîn-i muvaffakiyet için kendisine İkinci Ordu Müfettişliği unvan ve salâhiyetinin verilmesi lüzumunu bildiriyordu. Refet Bey birçok zaman sonra Ankara’da bulunduğum sırada, Bolu ve havalisindeki usâtın tenkîline memur edildiği zaman dahi oradan bir şifre ile halk üzerinde mühim tesiri olacağından bahisle kendisine Paşa unvanının tevcîhini benden talep etmişti. O zamanlar Refet Bey’in gerek birinci ve gerek ikinci arzularını tatmîn edecek resmî mevki ve salâhiyette bulunmadığımı izaha hacet yoktu. Bilhassa bunu Refet Bey’in en iyi bilmiş olmasına şüphe edilebilir mi? Refet Bey, bu arzularını tatmîn ettirmek için benim hükümet-i merkeziye nezdinde delâletimi ima etmek istiyordu da denilemezdi. Çünkü dünyaca ma’lûm idi ki ben, ordu müfettişliğinden ve askerlikten istifa etmiş olduktan başka pâdişâh ve hükümet-i merkeziye tarafından tard edilmiş ve idama mahkûm bulunuyordum. Faaliyetim bir kongrenin intihap ettiği heyet içinde, Heyet-i Temsiliye içinde onun namına vuku buluyordu. Millî mesâide bulunmak ve bilhassa bu hususta muvaffak olmak için resmî unvan ve salâhiyet meşrût ise zaten o, benim kendimde yok idi. Esbâb-ı muvaffakiyet için, içinde bulunduğum evsâf ve şerâitin mahiyeti anlaşıldıktan sonra, benden resmî şekiller dahilinde sıfat ve salâhiyet aramaya lüzum olamayacağı tabii idi. Şüphesiz Refet Bey’i Konya’ya memur ederken biz kendisine maksat dahilinde her türlü ef’âl ve harekât için salâhiyet-i kâmile ve vâsia vermiştik. Bunun istimâl ve tatbiki onun kendi liyakat ve kudretine vâbeste idi.

Efendiler, her tarafı faaliyet ve teşkilât-ı milliyeye sevk ve imâleye çalışırken hükümet-i merkeziyenin emeline hâdim bazı rüesâ-yı memûrîn-i mülkiye tarafından güya manevî tehdidâtı mutazammın telgraflar da alıyorduk. Meselâ, Urfa Mutasarrıfı Ali Rıza namında biri tarafından harekâtımızın Düvel-i İtilâfiye’ye taarruz telâkki olunduğu ve bu yüzden umum Osmanlı kıtasının Düvel-i İtilâfiye’ce işgal-i askerî altına alınarak Türk Hükümeti’ne hitam verileceği, temas neticesinde aldığı ma’lumâta atfen bildiriliyor ve Kabine ile itilâf teklif olunuyordu. Bu telgrafın Mutasarrıf’a ecnebiler tarafından dikte ettirildiğine şüphe yoktu. Buna bi’t-tabi icabı gibi cevap verildi (Vesika: 108).

General Harbord Heyeti ve generale verdiğim cevap

Efendiler, hatırlarınızda olsa gerektir ki memleketimizde ve Kafkasya’da tetkikat yapmak üzere Amerika Hükümeti, General Harbord’un taht-ı riyâsetinde bir heyet göndermişti. Bu heyet Sivas’a geldi. 22 Eylül 335 günü General Harbord ile uzun uzadıya mükâlemede bulunduk. General’e, harekât-ı milliyenin maksat ve gayesi ve teşkilât ve vahdet-i milliyenin sebeb-i zuhûru, anâsır-ı gayr-i Müslime’ye karşı olan hissiyât ve ecnebilerin memleketimizdeki menfî propagandası ve icrââtı hakkında mufassalan ve müdellelen beyânâtta bulundum. General’in bazı garip suallerine de muhatap kaldım. Meselâ, millet kabil-i tasavvur her türlü teşebbüsât ve fedakârlıkta bulunduktan sonra dahi muvaffak olunamazsa ne yapacaksın? Verdiğim cevapta –hatıramda aldanmıyorsam– demiştim ki: Bir millet mevcudiyet ve istiklâlini temîn için kabil-i tasavvur olan teşebbüsât ve fedakârlığı yaptıktan sonra muvaffak olur. Ya muvaffak olamazsa demek, o milletin ölmüş olduğuna hükmetmek demektir. Binâenaleyh millet, berhayat oldukça ve teşebbüsât-ı fedakâranesine devam eyledikçe adem-i muvaffakiyet mevzu-i bahis olamaz.

General’in sorduğu sualden maksûd-ı aslînin ne olabileceğini araştırmak istemedim. Fakat verdiğim cevâbın tarafından takdirle karşılandığını bugün bi’l-vesile zikretmek isterim.$kitap$, 1407) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 14, $kitap$Abdülkerim Paşa'nın tavassutları$kitap$, $kitap$Efendiler, Eylül’ün 25. günü akşamı, Ankara’da bulunan Yirminci Kolordu Kumandan Vekili Mahmut Bey’den aldığım bir şifre telgraf müfâdı şu idi: “Bu gece İstanbul telgrafhanesinden Fuat Paşa’yı telgraf başına istediler. Dahiliye Nezareti’nin vilâyet şifresiyle bir şifre yazdırdılar. Bunun hulâsası, pâdişâhın beyannâmesindeki irşâdât-ı âlimâneye tatbik-i hareket suretiyle halâs-ı vatan müyesser olacaktır. Harekât-ı milliye, âlem-i medeniyette menfûr gayeler suretinde tecelli ettirildi. Hükümetle milletin ayrılığı müdahale-i ecnebiyeyi davet edecektir. Konferans hakkımızda karar verirken, bu ihtilâf nişane-i hayır ve selâmet olmayacaktır. Neticede, müdîrân-ı harekât ile görüşmek üzere, zevât-ı âliye ile bildirilecek yerde, mülâkatı emr-i vâki suretinde arz ve vaktin darlığından cevap beklenilmektedir. İçtihadat-ı fikriyeye riayeti, şahsa ve şerefe ait masûniyeti temhîdât-ı müselsele ile ilâve ediyor. Telgrafı yazan, bu zat, erkân-ı harbiye Mirlivalarından Abdülkerim Paşa’dır. Bu telgrafa Ticaret ve Ziraat Nâzırı Hadi Paşa vesâtetiyle ve aynı şifre ile cevap intizârındadır. Mûmâileyh, bu hilesi ile mürâcaatın bizden olduğunu ilân ve işâa etmek istediği anlaşılıyor. Telgraf başında intizârda bulunduklarından bir dakika evvel kabul edilip edilmeyeceği ile ne cevap verileceğinin iş’ârı müsterhamdır. Ali Fuat Paşa Hazretlerine de yazılmıştır” (Vesika: 109).

Mahmut Bey’e, aynı günde saat 7.00 sonrada makine başında verdiğim telgrafta şunları bildirdim: “Kerim ve Hadi Paşalara, Fuat Paşa’nın Ankara’da bulunmayıp meşgûl olduğunu ve fakat görüşmek arzu eyledikleri takdirde, Sivas’ta bulunan, Heyet-i Temsiliye ile ve bu Heyet meyânında bulunan Mustafa Kemal Paşa ile makine başında arzu eyledikleri tarzda görüşmek mümkün olduğunu bildirirsiniz. (Onlar görüşmek arzusunda iseler) kaydında dikkatli bulunmak lâzımdır” (Vesika: 110).

Mahmut Bey, Kerim Paşa’nın Ankara’ya çektiği telgrafı aynen bize de yazdı. Muhteviyâtı, aşağı yukarı Mahmut Bey’in hulâsa ettiğinden ibaretti (Vesika: 111).

Efendiler, hükümet-i merkeziye ile yaptığımız rüptür (rupture)ün on beşinci günündeyiz. Karar-ı millîye karşı vaz’-ı muhalefet alan bazı yerler, hâh-nâ-hâh, cereyân-ı millîye mutavaata mecbur edildi. Hükümet-i merkeziyeye hâdim bazı memurlar ya firâr ettiler veya mahkûm vaziyete ilka edildiler. İstanbul’a, bütün memleketten, her gün hükümet-i merkeziyenin ıskatı talebine ait binlerce telgraflar yağdırılmağa başlandı. İtilâf Devletleri’nin, Anadolu’da dolaşan zâbit ve memurları, harekât-ı milliyeye karşı bî-taraf olduklarını, memleketin vaziyet-i dahiliyesine karışmayız sözünü, her tarafta açıktan söylemeye başladılar. Bu vaziyet karşısında nihayet, pâdişâh ve Ferit Paşa, harekât-ı milliye müdîrânıyla itilâftan başka çare kalmadığına ve fakat her halde, muhafaza-i mevki eylemek şartıyla, bu itilâf yolunu bulabilecek vasıtalar araştırmaya başladıklarına hükmolunursa hata edilmiş olmaz itikadındayım.

Efendiler, ismi geçen Abdülkerim Paşa merhum, benim çok kadîm arkadaşım idi. Çok namuslu, hamiyetli ve temiz kalpli bir vatanperverdi. Selânik’te ben kolağası, o binbaşı olarak bir büroda çalışmış, senelerce hususî arkadaşlık etmiştik. Merhumun etvâr ve akvâlinden tarîkat mensubîninden olduğu anlaşılıyordu. Bazı tekkelere müdâvemet ettiği de görülmüştür. Fakat herhangi bir şeyhe mürit olduğunu bilen yoktur. Çünkü, kendisini i’tikadât ve vicdanî telâkkiyâtında, derecat-i maneviyede –Hazret-i Evvel, Büyük Hazret– kabul ediyordu ve daire-i uhuvvetinde bulunanlara hazret, kutup ve sâire gibi –kendisince muhatabında gördüğü istidâda göre– makamlar tevcîh ederdi. Bana da Kutbü’l-aktâb derdi. Şimdi izah edeceğim muhaberemizde de bu noktalara tesâdüf edeceğiz. Kerim Paşa’nın, kendine mahsus, bir usûl-i beyan ve tarz-ı tahriri vardı. Kerim Paşa, çok samimî ve zamanında pek çok mûcib-i şöhreti olan yüksek bir belâgatle görüşür ve öyle yazardı. Kendisinde, ikna hassa ve kudreti olduğu da zan ve farz edilirdi. Bizim, Selânik’te bulunduğumuz sıralarda, orada ordu kumandanlığı ve ordu müfettişliği ile bulunmuş olan, Hadi Paşa, Kerim Paşa’yı izah ettiğim evsâfıyla beyne’l-ihvân muhterem ve mahbûb olarak tanımıştı.

İşte, Ferit Paşa’nın kabine arkadaşı Hadi Paşa, sıkışmış olan pâdişâhın ve Ferit Paşa’nın, pek münasip bir vasıta ile imdadına yetişmek istiyordu. Kerim Paşa Ali Fuat Paşa’yı da Selânik’ten tanıyordu.

Efendiler, 27/28 Eylül 335 gecesi, gece yarısına bir saat kala telgraf başında, Kerim Paşa ile karşı karşıya geldik. Tarafeyn yekdiğerini şu sözlerle tanıdı:

Sivas — Mustafa Kemal Paşa, telgraf başındadır. Kerim Paşa’ya söyleyiniz, buyursunlar, diyorlar.

İstanbul — Zât-ı Samileri, Mustafa Kemal Paşa Hazretleri misiniz, ruhum.

Ben — Evet, Muhterem Kerim Paşa Hazretleri, dedikten sonra:

Kerim Paşa — Sivas’ta Mustafa Kemal Paşa Hazretlerine: Adresini yazdırdı ve “Paşa’ya söyleyiniz anlar. Hazret-i Evvel karşınızdadır” sözlerini, bir nev’î parola gibi ilâve etti. Kerim Paşa, “Afiyet-i âlileri iyidir inşallah kardeşim” diye başladı.

Kerim Paşa’nın, İstanbul hükümeti tarafından saffet-i kalbinden ve necâbet-i ahlâkıyesinden istifade edilerek nasıl aldatıldığını anlamak için mukaddeme-i kelâmını aynen kendisine tekrar ettireceğim. Kerim Paşa merhum şöyle devam etti:

Emr-i hayr-ı vatan için, büyük vatanperver kardeşim ile ve ihvân-ı âliye-i temsiliye ile müdâvele-i efkâr etmek isterim. Hâk-i pâyinize îsâl kılınmak üzere Ali Fuat Paşa vasıtasıyla bir telgraf göndermiştim. Yed-i âlinize vâsıl olan işte, o telgraf esası üzerine bir hall-i meşkûr, inşallah iktitaf ederiz. Memleketin geçirmekte olduğu nazik ve pek mühim devre-i mu’dileyi lûtf-i Huda ile sahne-i teysîre îsâl kılarız. Bundan, bi-kerem-i Huda nurdan mahlûk âmâl-i rehakârımız mürşid-i dilimizden buna dair mühim şeyler konuşarak, telfîk-i maksûd-ı vatan kılalım değil mi? Pek fatin ve müdebbir kardeşim. Ne buyurursunuz, ruhum! Bedhâhân-ı hâksarın bu güzel memleketimiz üzerindeki iftirââtını ve alenî takibat-ı mel’anetlerini kıralım ve onları kemîn-gâh-ı ümitlerinde meflûc ve bîhayat bırakalım ve yalnız, hükümet ile milletin sırf selâmet-i vataniyeye ait hidemât ve icrââtını telif edelim ki, gaye-i müştereke ve mübeccele zaten hep birdir. Endişe-i vatanla gösterilen bunca necîb tezâhürâtın, cihan-ı medeniyet karşısında muazzez topraklarımızın hıfz ü sıyânetine ait en büyük hamiyet-i vatanperverî olduğunu bir kere daha temhîd zımnında mevcut müşkilât-ı ahvâli ref’ edelim ve buna bir çare bulmak için de bu muazzez kardeşiniz ile müdâvele-i efkâra başlayalım, muntazırım kardeşim. Bu teşebbüsüm hakkında, hükümetin vâsi derecede bir hüsn-i niyet izhâr ettiğini ilâve eylerim ruhum.

Efendiler, Kerim Paşa ile 27/28 Eylül, gece yarısından evvel saat 11.00’de başlayan bu muhaberemiz, gece yarısından sonra saat yedi buçuğa kadar, tam sekiz buçuk saat devam etti. Üç safhaya ayrılabilen bu muhaberemiz, eser-i cedîd denilen büyük tabaka kâğıtlardan yirmi beş sahife doldurdu. Bunların kâffesini, burada okuyarak, tahammülünüzü su-i istimâl etmekten, korkarım. Kerim Paşa merhumun, esaslı nokta-i nazarlara ve –kendisinin telâkkisine rağmen– maa’t-teessüf kuvvetli bir mantığa istinâd etmemekle beraber tatlı sözlerinin ve mutantan cümlelerinin okunup işitilmesini temîn için, neşredeceğim vesâik meyânına, bu muhaberemizi de aynen idhâl edeceğim.

Yalnız, bu muhaberede tarafeynin, takip ettikleri hedef ve istinâd ettiği esas noktalar hakkında bilhassa neticesine dair mücmel bir fikir verebilmek için müsaade buyurursanız her safhasından birer nebze bahsedeceğim.

Kerim Paşa’nın, arz ettiğim ilk telgrafına cevap verirken, biraz da onun tarz ve üslûbuna uymuş olduğum görülecektir.

Cevâbımda, ben de böyle başladım:

“Kerim Paşa Hazretlerine (Kutbü’l-aktâb) deyiniz anlar!” hitabını müteakib “şimdi cevap veriyorum” dedim.

“Pek muhterem ve nezih kalpli kardeşim Abdülkerim Paşa Hazretlerine. Elhamdülillah afiyetim berkemâldir. Büyük ve necîb milletimizin, hukuk-ı meşrû’asını müdrik ve onu muhafaza ve müdafaaya bütün mevcudiyetiyle mütevessil olduğunu görmekle pek mesudum... Müdâvele-i efkâr etmek hususunda izhâr buyurulan arzuya samimiyetle teşekkür ederiz …………………
…………… Fuat Paşa Hazretleri vasıtasıyla keşîde buyurulan telgrafnâme müfâdına vâkıf bulunuyoruz. ……………………………………………………………………………………… …………………………………………………………………………………………………….. Medâr-ı istinâd ittihâz buyurulan beyannâme muhteviyâtının Ferit Paşa ve rüfekasına bir hitâb ve itâb olduğu ednâ mülâhaza ve tetkik ile sübût bulacak bedîhîyâttandır. Kalb-i hümâyûnu amîk teessür’ata dûçâr eden ahvâl ve harekât, milletimiz tarafından değil fakat Ferit Paşa, Dahiliye Nâzırı Âdil Bey, Harbiye Nâzırı Süleyman Şefik Paşa ve bunların rüfeka-yı mesâisi bulunan Harput Valisi Ali Galip Bey, Ankara Valisi Muhittin Paşa, Trabzon Valisi Galip Bey, Kastamonu Valisi Ali Rıza Bey, Konya Valisi Cemal Bey taraflarından irtikâb olunmuştur.

Malatya teşebbüs-i ihanetkârânesi, Çorum tertib-i hainânesi, Konya teşebbüs-i mezbuhânesi safahat-ı hakikiyesiyle vâsıl-ı ıttılaınız olmuş değilse, zât-ı âlilerinizi de mebde-i hal olmak üzere tasavvur buyurduğunuz noktada isabetsizlikten dolayı mazur görürüz. …………… ……………………………………………………………………………………………

Enzâr-ı ecânibin lehimize tebeddülü mahz-ı hakikattir. Ancak bu tebeddül, hiçbir vakit Ferit Paşa hükümetinin takip eylediği siyaset neticesi değildir. Bu netice, milletimizin izhâr ve isbât-ı mevcudiyet zımnında bizatihi aldığı, teşebbüs-i azimkârâne semeresidir. İşte bu hususta, zât-ı şâhâneyi iğfal ediyorlar.

Çare-i necât ve umde-i hayat ancak ve ancak “Kuvâ-yı Milliye’nin âmil ve îrâde-i milliyenin hâkim” olmasındadır. Bu esas-ı metîn ve meşrû’dan zerretüma inhirâf, maazallahü tealâ, devlet ve millet ve vatanımız için hüsran-ı elîmi mûcib olur. ……………………………………

Harekât-ı necibe-i milliyemizi su-i tefsir ve ilân etmekten hâli kalmayan, bedhâhân-ı hâksarın çok olduğu muhakkaktır. Fakat şâyân-ı esef-i amîktir ki bu bedhâhân-ı mel’anetin başında, devlet-i ebed-müddetimizin sadr-nişîni Ferit Paşa ve nezaret mevkilerinde bulunan Âdil Bey, Süleyman Şefik Paşa gibi devlet adamları bulunuyor.

Memleketimize takım takım Bolşevikler girdiğini ve harekât-ı milliyenin Bolşevik harekâtı olduğunu resmen ilân ve işâa eden bu bedbahtlardır.

Necîb ve nezih harekât-ı milliyemizin, İttihatçıların harekât-ı mezbûhânesi olduğunu ve İttihatçıların parasıyla tedvîr olunduğunu resmen ve alenen cihana, ecnebi gazetecilerine söyleyen bu gafillerdir.

Anadolu’da şûrîş olduğunu ajanslarla resmen ilân eden ve –mütareke madde-i mahsusasına nazaran– muazzez vatanımızı düşman işgaline ma’rûz bırakmak isteyen bu cahillerdir.

Malatya ahali-i İslâmiye’siyle Sivas ahali-i İslâmiye’sini biribiriyle mukateleye sevk etmek isteyen bu zavallılardır. Harekât-ı milliyenin önüne geçeceğim diye Sivas’ın ve hassasiyet-i milliyenin görüldüğü her yerin, ecnebiler tarafından işgalini isteyen bu hainlerdir. Maahaza, bizim en mübeccel gayemiz, tıpkı tasavvur-ı birâderîleri vechile bedhâhânın, bu güzel memleketin üzerindeki iftirââtını ve alenî takibat-ı mel’anetlerini kırmak ve onları kemîn-gâh-ı ümitlerinde meflûc ve bîhayat bırakmak ve devlet ile milletin icrââtını sırf selâmet-i vataniyeye ait noktada telif eylemektir. Elhamdülillâhi tealâ, bu gayenin temîn-i istihsalinde, artık milletimiz her türlü âsâr-ı bedhâhâneyi kırmış ve bütün celâdetiyle hatve-i azimkârânesini atmıştır. Ecânib dahi milletin kuvvet-i şâmilesini ve niyet-i azimkârânesini ve buna mukabil hükümet-i merkeziyenin ne kadar, bî-asıl ve millet ile alâkasız, bir heyet-i âcize olduğunu takdir etmiştir. Merzifon’u tahliye ettiler. Samsun’u da tahliyeye başladılar. Umûr-ı dahiliyemize ve harekât-ı milliyemize karşı bî-taraf kalacaklarını ifade ediyorlar. İşte teşebbüsât-ı milliyemizin, temîn-i istiklâl hususunda istihsaline muvaffak olduğu ilk netice budur.

Cereyân-ı millî, İstanbul’da, Kanun-Esasî ahkâmına temîn-i riayetle netice-pezîr olacaktır.

Hükümet-i hâzıranın, vâsi derecede bir hüsn-i niyete mâlik bulunduğu zannında isabet olmadığını arz etmeme müsaade buyurmanızı ricâ ederim.

Ben, daha, Erzurum’dan, Ferit Paşa’ya hakikat-i vaziyeti izah ederek, milletin kuvvet ve irâdesine karşı çıkacak hiçbir kuvvet kalmadığını yazmıştım ve kendisine muhalefet ve mümânaat vadisinde devam etmemesi lüzumunu ihtar etmiştim. Bu zât-ı gafil, buna cevap vermemekle beraber, cereyân-ı millînin birkaç kişinin eser-i tahrikâtı olduğunu ilân etti ve hırs-ı menfaatle ve amâ-yı cehl ü gafletle iki tarafı idâre ederek muhafaza-i mevki edebilecekleri zann-ı bâtılında bulunan birkaç valisinin iğfalkâr raporlarını benim nezih ve vatanperverâne irşâdâtıma tercih etti. Bugün, her türlü habâset ve hıyanet ve acz ü meskenet mevkiinde kaldıktan ve millet de bütün hakayık-ı ahvâle vuzûh-ı tâm ile vâkıf olduktan sonra, bize düşen vazife, en serî hareketle âmâl-i milliyeye mutavaatkâr, yeni bir kabinenin mevki-i iktidara gelmesini temîn etmektir.

Eğer bugünkü kabinenin, şahısları ve hayatları hakkında bir gûnâ tereddütleri varsa, bugün için bu gibi şeylerle iştigal tenezzülünden pek yüksek olan milletimiz namına kendilerine istedikleri söz ve temînatı vermeği dahi milletimizin menfaati mukteziyatından addederiz. Fakat tuttukları tarîk-i nâ-savâbda taannüd ve temerrüde devamları halinde, hâdis olacak avâkıbın mes’ûliyeti kendilerine râci olacaktır.

İşte, vuku bulan teşebbüs-i hayırhâhîleri münasebetiyle bir defa daha ve son defa, zât-ı necibâneleri gibi kalbi cidden vatan ve millet aşkıyla ve pâdişâha muhabbet ve sadakatle memlû olan ve hatıra-i uhuvvetini daima hürmetle muhafaza eylediğim kardeşim Abdülkerim Paşa Hazretleriyle de iblâğ etmiş olmak, bizim için her türlü vicdanî huzurun teeyyüdüne medâr olmuştur.”

Efendiler, buraya kadar söylediğim sözler bir maddenin hulâsasıdır.

Bundan sonra gelen maddede:

“Harekât-ı milliye, vüs’at-i kâmile ile İstanbul’a ilerlemektedir. Ferit Paşa ve rüfekası buna vâkıftır. Zât-ı âlileri de bu ma’lumâtı talep ve tenevvür buyurunuz” dedikten sonra fi’l-hakika o günlerde, tecelli etmiş olan muvaffakiyetli harekât raporlarını hulâsa ederek izâhât verdim ve “Artık, bütün bu harekâtı tevkif, yalnız ve ancak bir şeye mütevakkıftır. O da, âmâl-i milliyeye bütün manasıyla mutavaatkâr bir zata kabine riyâsetinin tevcîhine ve o zatın da âmâl-i milliyeyi anlayarak ona göre ittihâz-ı tedâbîre tevessül eylemesine vâbestedir” dedim.

“Bütün bu mesrûdâtımıza nazaran bir mütâlaa-i birâderîleri varsa lütfen bildirmenizi ricâ ederim” cümlesinden sonra “Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti Heyet-i Temsiliyesi namına Mustafa Kemal” diye imzamı koydum.

Bunu müteakib, Kerim Paşa: “Evvelâ, zât-ı âlileriyle birlikte bulunan zevât-ı muhteremenin cümlesine selâm ve tekrîmimi arz ve iblâğa lütuf buyurmanızı ricâ ederim” mukaddemesiyle muhaberemizin ikinci safhasını küşâd ettiler. Kerim Paşa, devam etti:

“Başladığım kısa mükâlemâtın bütün safahatını zât-ı âliniz izah ettiniz. İki yerde, hall-i emirde isabet gösterilmediğini beyan ile mazur makamını serd ettiniz. Gerçi, bütün ahvâl ve vakayi-i mahalliye ma’lûm olamayınca bir meselede hakemlik etmek, müteassir ise de memlekete ait işin hall ü faslında, sirâc-ı münîr, endişe-i nezih-i vatan olmak itibarıyla, müsned-i müttekâ-bih metîn ve ruşenâdır. Vatanın mukadderâtına hükmedileceği şu sıralarda yekvücûd bir millet ve hükümetin göreceği işi nazar-ı ıttılâa alarak bunun hall-i sehîle mazhar olmasını arz etmek isterdim.
Mebde-i hareket ittihâz ettiğime işaret buyurduğunuz, beyannâme-i hümâyûnun, tarz-ı tefehhümünde, mümkündür ki bendeniz hata edeyim. Yalnız müsaade ediniz de asıl hall-i umûra en büyük bir istinâdgâh telâkki edilen bu beyannâme-i âlideki cihet-i camiayı izah ile kelâm-ı mülûkânenin şümûl-i ihatakârânesini beyan edeyim. Ben zannediyorum ki pâdişâhımız....”

Ben, derhal Kerim Paşa’nın devamına mâni olarak, şunu yazdırdım:

— Kerim Paşa Hazretleri, lüzumundan fazla izâhât maksad-ı aslîden, tarafeyni uzaklaştırabilir ve bir de beyannâme-i hümâyûnun tefsiratıyla fazla iştigal bî-fâidedir. ricâ ederim, asıl mesele üzerinde görüşelim.

Kerim Paşa cevap verdi:

— Asıl mesele üzerine görüşeceğiz. Müsaade buyurunuz devam edelim efendim.

Ben — Ricâ ederim en son söz ve teklif üzerinde anlaşalım, dedim.

Kerim Paşa — Evet, oraya geleceğiz efendim.$kitap$, 1406) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 15, $kitap$Ferit Paşa Kabinesi çekilmelidir$kitap$, $kitap$Söze ben devam ettim ve “Kerim Paşa Hazretleri, mesâi-i meşrû’amızın ve tezâhürât-ı milliyenin artık daha fazla su-i telâkki edilmesine ve muhtac-ı tashih görülmesine ve bâ-husûs, bu tashihat ve ta’dîlât için de cinayet ve ihaneti mertebe-i sübûta varan bir kabine erkânının müdafaât-ı gayr-i meşrû’asının esas ittihâz edildiğini görmeye tahammülümüz yoktur. Biz, son vaziyeti izah ve kat’î matlebi milleti arz ettik. Bilmem tekrarı lâzım mıdır? Zât-ı âlileri bu lâzımü’l-intâc arzu-yı millîye mukabil, Ferit Paşa Kabinesi’nin sadr-ı muallâ-yı devleti, hâlâ telvîs etmesine vesâtet etmek istiyorsanız bu mesâiniz, hiçbir semere-i nâfıa bahşedemeyeceğinden başka, hakk-ı âli-i biraderilerindeki hissiyât-ı kadîme-i uhuvvetimizin de mûcib-i tezelzülü olacağından endişe ederim.

Şimdi, Ferit Paşa, bilâ-ifâte-i ân mevkiini bir ehl-i namusa terk edecekse ve buna kanaatiniz varsa, hallolunacak hiçbir müşkil kalmamıştır. Aksi takdirde, tavassutunuz rencide-kalb olmanızdan ve bî-sûd bir yorgunluktan başka bir neticeye iktirân etmeyecektir.

Ferit Paşa, muhafaza-i mevkie devam ederse, kendisinin akıbet-i elîmeye dûçâr olmasına sebebiyet verecektir. En son ve en kat’î söz budur. Maksadımız, bu hakikat-i lâ-yetegayyeri, pâdişâhın ıttılâına vaz’ etmektir. Siz, ancak bu vazife-i asîlâneyi ifa ile bugün vatan ve milletin zât-ı samilerinden intizâr eylediği vazife-i diniye ve milliyeyi ifa buyurmuş olursunuz.”

Kerim Paşa, “Sözü uzatmamak tabii maksûd-i aslîdir” diye başlayarak sözü lüzumundan fazla uzattı. Bu uzun sözler şu cümle ile hitam buldu. “Li-vechi’l-vatan, burada, yaptığım şu teşebbüs elbette nezd-i ilâhide ve millette, bütün necâbetleriyle pîrâye-dâr kalır ve işin sahib-i hakikîsi olan hüdavend-i kadîr, millet ve vatanın rehâsını temîn edecek esâsâtı müsebbibata böylece rabten ikmâl eder, ulu Allah’ı, hallâl-i müşkilât eyler! Uyûn-ı muazzezelerinizi takbil ederim.”

Tekrar cevap vermek sırası bana, gece yarısından sonra saat 4.30’da geldi. Kerim Paşa’nın temas ettiği noktaları cevapsız bırakamazdım, ben de uzun mütâlaat serd ettim ve nihayetinde, “binâenaleyh –dedim– bizim ve zât-ı âlileri gibi erbâb-ı hamiyet ve vatanperverânın alacağı teşebbüsün gayesi ne olmak lâzım gelir? Her dakika-i idâresinden millet için, mukadderât-ı âtiyemiz için yeni bir sebeb-i felâket ihzârından başka bir semereye intizâr olunmayan, Ferit Paşa ile milletin arasını bulmak imkânsızlığıyla iştigal mi, yoksa bir an evvel bu heyet-i gayr-i meşrû’anın yerine ihtiyâcât ve mukadderât-ı millet ve memleketle mütenâsib bir heyet-i cedîdenin deruhde-i umûr-ı devlet eylemesi lüzumunu pâdişâha iblâğa yol aramak mıdır? Lütfen bu iki noktadan biri için evet veya hayır suretinde ita-yı cevap buyurursanız, nezd-i ilâhide ve millette bütün necâbetleriyle pîrâye-dâr kalacağına şüphe olmayan teşebbüs-i necîbânelerinin bizlere ait cihetindeki safhasını ikmâl buyurmuş olursunuz.”

Kerim Paşa, talep ettiğimiz kısa cevâba yine uzun cevap verdi. Fakat bu uzun sözler arasında, bazı cümlelerle, bize pâdişâhın iğfâl edilmiş olmayıp her şeye vâkıf bulunduğunu anlatıyordu.

Kerim Paşa’nın bazı cümlelerinde şu sözler vardı: “Südde-i seniye-i mülûkâne hall ü hasm makamı olup meşrû’ bir devlette bu atebe-i ulya, bütün efrâd-ı millete mihrâb-ı teveccühtür. Anadolu umum ma’rûzâtının meşmûl-i luhâza-i hilâfet-penâhîleri kılındığı hakkında bendenize ma’lumât vermişlerdir. O halde, kıblegâh-ı umûr-ı âmme ve kabulgâh-ı makasid-i âliye olan pâdişâhımız efendimizin ıttılâ-ı hümâyûnlarında her şey vardır”.
Kerim Paşa, kendine mahsus cümlelerle devam ettiği mütâlaatına şu suretle hâtime verdi:

“Cenâb-ı Mevlâ, nice âli esbâb halkı ile ve telkini ile bu müşkil-güşâ ukdeyi tamamen hal buyuracaktır. Elbette ki Huda’nın emri güzeldir ve karîbdir. Yedullahi fevka eydihim. Âtimiz, bikeremi Mevlâ istihkak-ı millîmiz yüceliğinde pür-sa’d-i zî-selâm olacaktır. İşte ruh-ı Kerim budur. Ruh-ı muazzezim.”

Bu defa Efendiler, gece yarısından sonra saat 6.10’a gelmiş olmasına rağmen, üçüncü safhanın açılmasına ben sebebiyet verdim.

Merhum Kerim Paşa’nın pek hoşlandığını bildiğim bir tâbirle –Büyük Hazret!– tâbiriyle söze başladım:

“Mihrâb-ı muallâ-yı ümmet ve millet olduğu içindir ki ma’rûzât-ı milliyeyi iblâğa fürce-yâb olmaya teşebbüsten geri durmadık.

Yalnız, büyük bir hatadan zât-ı âlinizi tahlîs maksadıyla arz edelim ki Anadolu umum ma’rûzâtının meşmûl-i luhâza-i hilâfetpenâhî kılındığı hakkındaki ma’lumâta, milletin henüz itimâdı kat’î değildir. Çünkü millet emindir ki pâdişâh, ihanetleri sâbit olan birkaç şahsı millete tercih buyurmazlar.”
Kerim Paşa’nın temas ettiği noktalara cevap verirken, “Ahsen ve karîb olan emr-i Huda’nın tecellisiyle bedbaht ve mazlum millet-i necîbemizin mazhar-ı necât ve selâmet olmasını, derya-yı rahmet-i izzetten tazarru ve âfâkı daima “bir dûd-ı muannidle” sarılı olan İstanbul’daki bazı zevâtın hakikati görmekteki hiss-i hasîs-i temerrüdlerinin zevâline intizâr eyleriz. Ruh-ı necib-i millet de işte böyle mütehassistir. ……..

Yalnız, tekrar etmekliğime müsaadenizi ricâ ederim ki evet veya hayır suretinde ita-yı cevap buyurulmasını istirham eylediğimiz sualler maa’t-teessüf cevapsız bırakılmıştır. Azizim, yedullahi fevka eydihim. Fakat bununla beraber, hall-i müşkilât ve mesâile tevessül edenlerin, mukarrer bir hedefi olmak gerektir.”
…………………………………………………………………………………………..

.... Millet, emr-i Huda’yı ifa edecektir ve buyurduğunuz gibi istihkak-ı millimiz pür-sa’d-i zî-selâm olacaktır. Duâ-yı keremkârîlerinin eksik edilmemesini ricâ ederim. Sa’y bizden, tevfîk Huda-yı lemyezeldendir.

Artık, Kerim Paşa’nın yorulduğu anlaşılıyordu. “Son iki sözüm ruhum” diyerek “âmâl-i milliyenin esâsâtını tebcîl ve hıfz eylemek şartıyla temenniyât-ı halisenin bast ü beyan edildiğini ve yedullahi ayet-i kerimesinin hayır ile kabul buyurulmak üzerine masrûf” olduğunu söyledikten sonra “Allaha ısmarladık, yine görüşeceğiz” diyerek çekilmek istedi.

Bırakmadık!

Son sözü ... söylemek istedik ve dedik ki: “Hatır-nişîn-i birâderîleri olmak üzere son bir cümle arz ediyorum.

— Millet kavî, müdrik, azminde kat’îdir. Harekât-ı fiiliye cereyân-ı serî’ini almıştır. Zât-ı şevket-simât-ı tâc-dâr-ı azamînin lütfen ve âtıfeten ita-yı karar ve hall-i mesele buyurmaları zamanıdır.” (Vesika: 112).

Efendiler, bundan sonra Ferit Paşa Kabinesi daha ancak üç gün sebât edebilmiştir.

Görüşmeye muvaffak olamadığım, dostum merhum Kerim Paşa’nın bazı zevâta ifade ettiğine nazaran bu muhaberemizi aynen pâdişâha göstermeye muvaffak olmuş ve onun üzerine hiss-i mukavemet kırılmış.

Kerim Paşa’nın, Kara Vasıf Bey’e olan 8 Teşrinisani 335 tarihli mektubunda da bu cihet işaret edilmiştir.

Merhumun bu mektubunda şu satırlar vardır:

“Sadr-ı Sâbık en son muhabere neticesiyle ve bunun pek devamlı tesir ve ciddiyeti münazarasıyla bi’n-nihaye çekilmek lüzumuna kail ve bütün kuvâ-yı maneviye-i mukavemeti zâil olarak istifasını takdim eyledi... İşte sessiz sedasız, li-vechi’l-vatan çalışılan ve tek başına bir azm-i nâçîz-i nezahet-perverî ile başarılan vaka-i muazzama budur...

Nazar-ı dikkate almalıdır ki, bu yazıları ben yazmış ve sadr-ı sâbık ile pâdişâhımız efendimiz hazretleri, bunun cereyân-ı kâmilinden sonra, netâyicine ıttılâ ile derecat-ı muhkemesi karşısında ittihâz-ı karar kılmışlardır.... Teşebbüsün ve yazılan yazıların ne dereceye kadar yüksek nikatı ihtivâ ettiği ve nasıl bir vicdan-ı selim ve fikr-i vekkad ile hakayık-ı cariyenin nakş-i kırtâs kılındığı elbette nezd-i Huda ve nazar-ı tarih-i millette pîrâye-dâr-ı asalet kalacaktır...

Bütün bunları bast ü izaha beni sevk eden esbâb (tesbit-i hakayık-ı macera-yı mesbûkadır)...” Kerim Paşa merhum mektubunun sonunda, “bu kâğıdımın bir suretini Heyet-i Temsiliye’ye göndermek lütfunu diriğ etmezseniz hakayık-ı âliyenin tamamen ve iştiraken neşrine lütfetmiş olursunuz” demiş ve sureti değil, fakat mektubun aslı bana gönderilmiştir. Bu mektubu da neşrolunacak vesâik meyânına koyacağım (Vesika: 113).

Efendiler, bu muhaberenin vuku bulduğu gecenin ferdası, yani 28 Eylül günü hulâsası tekmil kolordulara şifre ile bildirildi.

Trabzon'dan gelen teklif

Kerim Paşa merhumun Fuat Paşa’ya hitaben yazdığı ilk telgrafnâmesinde, İstanbul’dan zevât-ı âliyenin müdîrân-ı harekâtla taayyün edecek mahalde mülâkatlarından bahsolunduğunu görmüştük. Buna mümâsil, fakat ma’kûs yani dahilden İstanbul’a gitmek yolunda bir teklif de bundan daha evvel Trabzon’dan çıkmıştı. Bunu, müsaade buyurursanız biraz izah edeyim. Trabzon Valisi Galip Bey 18, 19 Eylül tarihlerinde devren Ardasa’da bulunuyordu. Kâzım Karabekir Paşa’nın Ardasa’ya gidip Vali ile görüşmesi mevzu-i bahis idi. Bu zemin üzerinde 19 Eylül’de telgraf başında Kâzım Karabekir Paşa ile görüştük. Vesile, 18 Eylül tarihli Trabzon’dan aldığım bir telgrafnâme idi. Kendisine aynen verdiğim bu telgrafnâmede “menâfi-i milliyeyi muhil olan 6 maddeyi kabul etmiyoruz. (Bu 6 madde İstanbul ile kat’-ı münasebete ait emirdir.) Ma’rûzâtımızın zât-ı şâhâneye iblâğı ciheti ise bir heyet-i seferiye ile temîn olunabilir kanaatindeyiz” denilmekte idi (Vesika: 114). Kâzım Karabekir Paşa, makine başında Trabzon Valisi ile görüşmüş, hulâsasını bildirdi. Vali sual tarzında birtakım mütâlaalar serd etmiş, Karabekir Paşa muvâfık cevaplar vermiş. Vali en nihayet “İstanbul’a bir heyet gönderilerek keyfiyetin hâk-i pâya arzını ve bu heyetle kendisinin gitmesini teklif etmiş ise de bizim vesâit-i muhtelife ile arz-ı keyfiyete tevessül ettiğimize göre, bu fikrinden nükûl etmiştir. Böyle bir heyetin gitmesi ve buna saray ahvâline vâkıf olan Gümüşhane Murahhası Zeki Bey’in de ilâvesi teklif edilmektedir” denilmekte idi (Vesika: 115).

Gariptir ki iki gün sonra yani 21 Eylül 335’te Torul’da Kaymakam Halit Bey’in gönderdiği bir şifrede de bu heyet meselesinden bahsediliyordu. Fazla evhâma dûçâr olan pâdişâhı, ecnebilerin ve Ferit Paşa’nın kucağına atmamak için Dersaadet’e mütenekkiren bir heyet i’zâmı muvâfık olacağı ve bu heyete murahhas Servet ve Zeki Beyler dahil edilirse memnunen kabul edecekleri Zeki Bey ifadesiyle bildiriliyordu (Vesika: 116). Halit Bey’e, 22 Eylül’de verdiğim cevapta; Zeki ve Servet Beylerden mürekkeb bir heyetin İstanbul’a gönderilmesi münasip olmadığını bildirdim. 24/25 Eylül tarihinde Halit Bey’den aldığım bir telgrafta, Trabzon muhalefetinin merkezini teşkil eden Trabzon Valisi Galip Bey’i, Kolordu ile Erzurum Valisi’nin davetini kabul edip Erzurum’a gitmediğinden, bi’z-zarure kuvve-i müsellaha ile mahfûzen bu gece (24/25 Eylül) Erzurum’a gönderdim” deniliyordu (Vesika: 117).

Efendiler, garip tesâdüf değil midir ki merhum Kerim Paşa’nın ilk tavassut telgrafı Trabzon Valisi’nin tevkif olunduğu gecenin ferdasında, Trabzon’da Vali ve Zeki ve Servet Beylerin ve bunların iğfali üzerine bazı zevâtın İstanbul ile kat’-ı rabıtayı ihlâl hususundaki teşebbüslerinin ve İstanbul’a bir heyet-i mütenekkire halinde gitmek hususundaki plânlarının dûçâr-ı akamet edildiği tahakkuk ettiği bir günde, yani 25 Eylül günü keşîde olunuyor ve bizi ancak 27/28 Eylül gecesi aramak lüzumu hissediliyor. Cereyân-ı muhhaberâttan anlaşıldığına göre Erzurum’a giden Vali Galip Bey, tekrar Kâzım Karabekir Paşa’ya, İstanbul’a bir heyet marifetiyle mürâcaattan bahsettiğine dair Paşa’nın 27 Eylül tarihli bir istîzân telgrafını alıyoruz. Buna 28 Eylül’de cevâben verilen telgrafnâmede, Kerim Paşa muhaberesi hulâsası mütâlaa olunduktan sonra, “Mevzu-i bahis mürâcaata lüzum görülüp görülmeyeceğinin iş’ârını ricâ ederiz. Lüzum görüldüğü takdirde Trabzon Valisi’nin, Dahiliye Nâzırı Âdil Bey’den, harekât-ı milliyemize muhalefet hususunda hiçbir farkı olmadığından kendisinin harekât-ı necibe-i milliyemize hiçbir suretle müdahalesine müsaade buyurulmaması” cevâbı veriliyor (Vesika: 118). Kâzım Karabekir Paşa’nın 30 Eylül’de verdiği cevapta; “Trabzon Valisi’nin bu gibi işlere karıştırılmaması hakkındaki” mütâlaamızın isabeti tasdik olunduktan sonra, Trabzon ahvâlinde çoktan intizâr olunan salâh-ı hal husûl buldu (Vesika: 119).

Efendiler, bu son ma’rûzâtımla daha bir hakikat üzerinde fikirleri tenvîr etmek isterim. Trabzon Valisi Galip Bey, Zeki Bey saray ve Ferit Paşa ile münasebettar idiler. Bir heyet halinde İstanbul’a gitmekten maksatları, maksad-ı millîye hâdim olmak olmayıp İstanbul’da icap edenleri tenvîr ve bazı tedbirler tavsiye ve yeni talimat almak gibi makaside müstenid olduğuna bence şüphe etmeye mahal yoktu. Nitekim, Zeki Bey bi’l-âhire İstanbul’a gittikten sonra arkasından lüzumu kadar para ve cephane gönderilmek vaatiyle ve talimat-ı mahsusa ile Trabzon ve Gümüşhane havalisinde, teşkilât yapmak üzere gönderilmiştir. Mûmâileyhi, İnebolu’da tevkif ve Ankara’ya celp ettirmiştim. Bana, bu söylediğim hususâtı tamamıyla itiraf eyledi.

Yalnız, güya İstanbul’u aldattığını, alacağı para ve eslihayı güya bize teslim etmek niyetinde bulunduğunu söyledi. Buna o gün ve hatta bugün inanacak safdiller bulunabilir mi? Mamafih ben, bu zatı Erzurum Kongresi’ndeki münasebet hatırasına hürmeten yalnız ihtarat ve nasâyih-i lâzimede bulunmakla iktifâ ederek serbest bırakmıştım.

İlk Bozkır Hâdisesi ve İzmit mutasarrıfının muhalefeti

Efendiler, hükümet-i merkeziye tarafından, Kolordu Kumandanı olarak Konya’ya gönderilen Sait Paşa’yı 30 Eylül’de İstanbul’a iade ettik. Konya Valisi firârî Cemal Bey’in firârından evvel, tertip ettiği ilk Bozkır hadisesinin önüne geçmek için, Yirminci Kolordu ve Niğde’de On Birinci Fırka marifetleri ve muâvenetleriyle, tedâbîr-i mukteziye alınarak İstanbul’un zuhûruna intizâr ettiği fenalığı tevkif ettik. Ereğli, Bolu, Adapazarı, İzmit havalisinde teşkiline çalışılan Kuvâ-yı Milliye Eylül ayının son günlerinde büyük hassasiyet göstermeğe başladı ve o civarlardaki Kuvâ-yı Milliye rüesâsı, kabinenin temerrüdü halinde İstanbul’a harekete müheyyâ bulunduklarını bildiriyorlardı. Bu hususu, 28 Eylül’de, bütün memlekete ve bi’t-tabi İstanbul’a da ta’mîmen bildirdik. Ancak, İzmit şehrinde 2 Teşrinievvel gününde menfî denebilecek yeni bir vaziyet karşısında kaldık. O tarihte İzmit Mutasarrıfı Suat Bey namında bir zat idi. Kendisini telgraf başına çağırdık. Son günlerdeki tebligatımızın tamamen alınıp icâbatının yapılıp yapılmadığını sordum. Mutasarrıf Bey, verdiği izâhâtta diyordu ki: “Tebligatı aldım. İhtilâf ve şûriş olmaması için, ahaliyi serbest bırakarak dinlemeyi en doğru hareket buldum. Menfî şâyiât vardır. Heyet-i Temsiliye’den izâhât istemek ve bilhassa maksadın (İttihat Hükümeti’ni evvelki şeklinde ihyâ olup olmadığını kat’iyen anlamak azmindedirler. Bendeniz, en bî-taraf bir adam olmak üzere muhafaza-i sükûn ve asayişle mükellefim.); (bendeniz her kim ve her ne için olursa olsun neticesi mechûl bir maceraya başkalarını sevk etmeyi doğru görmem.) (Teenni ve ihtiyat edilmesi tarafdârı olduğumu tam bir tecrübem üzerine arz ederim.) (Vesika: 120).”

Verdiğim cevap, aynen şu idi:

C. — İzmit’te zerre kadar ihtilâf ve şûrişe meydan vermemek, esas vazifeniz olduğu gibi tarafımızdan da hassaten ricâ edilmiş bir husustur. Teşkilât ve harekât-ı milliyemizin maksat ve mahiyet-i meşrû’asını, gerek zât-ı âlinize ve gerek İzmit’te birçok zevâta ve bütün dünyaya karşı yazmış ve yazmakta bulunduğumuz beyannâme ve izahnâmelerle, en garazkâr düşmanlarımıza bile anlatmış olduğumuza şüphemiz kalmamıştır. Artık, ancak a’vâmın kîl ü kalinden başka bir mahiyeti olamayan dedikoduların, ita-yı karar hususunda, müessir olabileceğine imkân tasavvur etmiyoruz. Bundan başka, ahalinin istîzâha lüzum gördüğü noktalar var idiyse, bunlar neden derhal istîzâh olunup hall-i mesele edilmemiş bulunuyor? Zât-ı âliniz bî-taraf mevkiinde kalmayı tercih buyuruyorsunuz. Halbuki takip ettiğiniz hatt-ı hareket kat’iyen bî-taraflık olamaz. Çünkü zât-ı âliniz milletin meşrû’ harekâtına karşı bî-taraflığınızı iddia eylediğiniz halde, harekât-ı ihanetkârânesiyle gayr-i meşrû’ ve bizatihi ma’dûm Ferit Paşa Kabinesi’nin memurluğunu ifa etmekle meşgûlsünüz. İttihatçılığın ihyâsıyla iştigal edecek satıh-bînlerden olmadığımızı zât-ı âliniz pek güzel takdir buyurabilirsiniz. Zât-ı âlinize pek halisâne ve fakat bütün katiyetiyle şunu arz ederim ki, zât-ı âliniz henüz Ferit Paşa Kabinesi’ne itimat beslemiyorsanız bunu, Dahiliye Nezareti’ne resmen bildirmelisiniz. Eğer milletin hükmü ve arzusu hilâfına olarak Ferit Paşa Kabinesi’ne itimâdınız mevcut ise, İzmit ahali-i muhteremesini harekât-ı meşrû’a-i milliyesinde serbest bırakmak üzere derhal mevkiinizi terk ile İstanbul’a hareket ediniz. Bu iki noktadan herhangi birine adem-i riayetiniz halinde hakk-ı âlinizde vukuu me’mûl halin müsebbib ve mes’ûlü yine zât-ı âliniz olmuş bulunacağını kemâl-i samimiyetle iblâğı bir vazife-i vicdaniye addederim.

Mutasarrıf Bey’in, “kulunuzu itidâl ile dinleyiniz efendim, bendeniz iyi ifade edemedim. Maksadınızın ulviyet ve meşrû’iyetinden, zaten bahsedilemez” cümleleriyle başlayan cevâbında yazılan satırlar “bizi, yarınki Cuma namazı ictimâına kadar, halimize bırakınız. Ferit Paşa’ya, kim bilir kaç defa kalemle hücum eden bendenizi ne kadar fena nazarla görüyorsunuz efendim” cümleleri ile hitam buluyordu (Vesika: 121).

Bunun üzerine, ertesi günkü Cuma namazı ictimâına kadar intizâr edeceğimize dair yazdırdığım telgrafnâmeye, şu iki cümleyi ilâve ettim: “Zât-ı âlinizi fena nazarla gördüğüm hakkındaki zan doğru değildir. Çünkü vicdanımız muztarib olmaksızın verebileceğimiz hükümler, ancak netâyic-i fiiliyeye muallâktır efendim” (Vesika: 122).

O tarihte, İzmit’te, Miralay Asım Bey namında bir zat, fırka kumandanı olarak bulunuyordu. Asım Bey’e de bir iki günden beri, telgraf başında tebligatta bulunulmuştu. Fakat hiçbir cevap alınamıyordu. Onu da 2 Teşrinievvel günü makine başına çağırdım, konuştum. Kendisine; “Kabine’nin sukut edeceği ve belki de sukut etmiş olması muhakkaktır, binâenaleyh milletin azim ve irâdesi her türlü tereddüdün fevkinde hâiz-i salâbettir” dedikten sonra kat’î mütâlaa ve kararına muntazır olduğumu söyledim (Vesika: 123). Fırka Kumandanı Asım Bey’in uzun mazeretler ve mütâlaalarla dolu cevâbından çıkan müsbet mana, şimdiye kadar cevap vermeyişinin sebebi, İstanbul’daki Kolordu Kumandanı’ndan istîzâna cevap alamayışından ileri geldiği (Vesika: 124) ve yarınki Cuma namazında mukarrerât ittihâz edileceği cümleleriyle hulâsa edilebilir (Vesika: 125). Bazı nasâyih ve teşvikatı mutazammın cevâbımızda ez-cümle şunları dedim: “Ferit Paşa’nın, yarına kadar çekilmesi agleb-i ihtimaldir. Bu takdirde, yarınki ictimâınız neticesinde zât-ı şâhâneye ve taayyün ettiği takdirde yeni Kabi’ne reisine, kabinenin âmâl-i milliyeye tamamen mutavaatkâr, bî-taraf zevâttan terkibini istirham etmek hususunu ve buna intizâr edildiğinin arz edilmesini temîn buyurunuz. Bir de vatanımızı ve istiklâl-i millîmizi kurtarmak için, teşekkül edecek yeni kabine ile müttehiden, daha pek çok çalışmaya ihtiyacımız olduğundan tamamen sükûnet dairesinde Heyet-i Temsiliye kararıyla arz ettiğim hususâtı nazar-ı dikkatte bulundurarak teşkilâta devam buyurulmasını ricâ ederim” (Vesika: 126).

Ferit Paşa'nın istifası

Efendiler, ben, Asım Bey’e bu son cümleleri yazdırırken (2 Teşrinievvel 335, saat 3.40 sonrada) araya imzasız şöyle bir servis girdi:
“Paşa Hazretleri, İstanbul’da hususî arkadaşlar söylediler. Tekmil akşam gazeteleri yazıyormuş. Ferit Paşa ahvâl-i sıhhiyesine binâen istifa etmiş. Tevfik Paşa kabineyi teşkile memur buyurulmuş. Daha sabahtan söyleniyordu, fakat teeyyüd etmemişti, şimdi teeyyüd etti efendim.”
Bu telgrafı kim veriyor? Anlayınız, dedim. Sormaya zaman kalmadan telgraf şu suretle devam etti:

“Biz, Ankara telgrafçıları! Paşa Hazretlerinin hâk-i pâyine arz-ı ta’zîmat eyleriz ve vatanımızın başına bir kâbus-ı belâ olan bu kabinenin devrilmesi için milletin başında bulunup muvaffak olmasını tebrik ederiz. Lütfen söyleyiniz.”

Telgraf muhaberesi münkatı’ oldu. Hakikaten 2 Teşrinievvel günü Ferit Paşa Kabinesi sukut etmiş bulunuyordu. Fakat yeni kabineyi teşkil eden Tevfik Paşa değil, Âyân’dan Birinci Ferik Ali Rıza Paşa idi.

Efendiler, sırası gelmişken arz edeyim; umum telgrafçılarımızın, teşebbüsât ve harekât-ı milliyemize ifa eyledikleri fedakârâne hizmetlerinin millî tarihimizde mühim mevkii vardır. Kendilerine bugün alenen teşekkür etmeyi bir vazife addederim.

Ali Rıza Paşa Kabinesi

Efendiler, Ferit Paşa Kabinesi’nin sukutunu ve Ali Rıza Paşa’nın kabine teşkiline memur edildiğini 2/3 Teşrinievvel 335 tarihinde yazdığım bir ta’mîm ile bütün millete iblâğ ettim. Bu ta’mîmin bir suretini de, berâ-yı ma’lumât kaydıyla, yeni sadrazama verdim (Vesika: 127).

2 Teşrinievvel günü yeni kabine reisiyle temas aramıştık. Ertesi gün Meclis-i Vükelâ’nın ictimâı esnasında Heyet-i Temsiliye ile görüşecekleri vaad edilmişti.

Arz ettiğim bu ta’mîmde belli başlı noktalar şunlardı:

Yeni Kabine, Erzurum ve Sivas Kongrelerinde tayin ve tespit edilen teşkilât ve makasid-i millete riayetkâr olduğu takdirde, Kuvâ-yı Milliye ona müzâhir olacaktır.

Yeni Kabine, Meclis-i Millî’nin in’ikadıyla murakabe-i fiilîye başlayıncaya kadar mukadderât-ı millet hakkında bir gûnâ taahhüdâta girmeyecektir.

Sulh konferansına tayin olunacak murahhaslar, milletin bi-hakkın âmâlini müdrik ve itimâdına mazhar ehl-i vukûf ve iktidardan intihâb olunacaktır.

Beyannamede, bu saydığım esasların yeni kabine tarafından kabul edilmesi teklif edileceği tasrih edildikten sonra, “bu bâbda başkaca mütâlaaları varsa yarın zevâle kadar sür’at-i iş’ârı” temenni edildi.

3 Teşrinievvel 335 günü Sadrazam Ali Rıza Paşa’ya yazdığım telgrafta, “millet, şimdiye kadar re’s-i kârına geçenlerin, Kanun-ı Esasî’ye ve âmâl-i milliyeye münâfi harekâtından müteessir oldu. Bundan dolayı hukuk-ı meşrû’asını tanıtmak ve mukadderâtını ehil ve emin ellerde görmek karar-ı kat’îsini verdi. Lâzım gelen teşebbüsât-ı azimkârâneye tevessül etti. Teşkilât-ı muntazamaya tâbi Kuvâ-yı Milliye, irâde-i kat-iye-i milleti, tamamen izhâr ve isbât kudretini ihrâz eyledi.

Millet, pâdişâhın emn ü itimâdı olan zât-ı fehamet-pen â hîleriyle rüfeka-yı kirâmınızı, müşkil vaziyette bırakmak istemez. Bilakis müzâhir olmaya bütün samimiyetiyle hazırdır. Ancak Heyet-i Vükelâ meyânında Ferit Paşa ile teşrik-i faaliyet eylemiş nuzzârın mevcudiyeti, heyet-i celîlelerinin nokta-i nazarlarıyla, âmâl-i milliyenin derece-i mutabakatını, kemâl-i hulûs ile anlamak mecburiyetini hâsıl eylemiştir. Milletçe, emniyet-i tâmme tahassul etmedikçe, atılmış olan hatve-i salâhın tevkîfi ve yarım tedbirlerle iktifâ olunması, gayr-i câiz görülmektedir. Binâenaleyh şu hususâtın sizce kabul edilip edilmeyeceğini kat’î ve sarîh anlamak isteriz” dedik ve ta’mîm münasebetiyle zikrettiğim üç esası ta’dâd ettik. Ba’dehu, “bu nikat-ı esasiyede mutabakat hâsıl olduğu anlaşıldıktan sonra, ahvâl-i gayr-i tabiiyenin izâlesi maksadıyla, bazı ma’rûzât-ı tâliyede de” bulunacağımızı bildirdik (Vesika: 128).

Ali Rıza Paşa, bugün, berâ-yı tahlîf, saraya gideceklerinden telgrafımıza yarın cevap verileceği bildirildi.$kitap$, 1975) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 16, $kitap$Ali Rıza Paşa Kabinesi'nde sezilen tereddüt$kitap$, $kitap$Biz, bazı tavırlardan, Ali Rıza Paşa Kabinesi’nde bir tereddüt, bu kabineyi teşkil eden zevâtın da kafalarında bir bulanıklık keşfeder gibi olduk. Onun için bazı tedbirler almayı muvâfık gördük.

Aynı günde, bir ta’mîm yazdık. Bunda, “hükümet ile millet arasında mutabakat-ı enzâr ve âmâl husûlü, ta’mîmen tebliğ edilinceye kadar, kemâ fi’s-sâbık muhhaberât-ı resmiyenin münkatı’ bir halde bulundurulması” lüzumunu bildirdik (Vesika: 129).

Bundan başka, her taraftan gelen teklif ve mütâlaaları mezc ederek, umum kolordu kumandanlarına ve harekât-ı milliyeye müzâhir olan valilere de 3 Teşrinievvel günü bazı mahrem tebligatta bulunduk. Yeni Kabine ile ilk temasımıza ait olan bu vesâiki, aynen enzâr-ı âliyenize vaz’ etmeyi –bundan sonraki– muhhaberât ve münasebatın suhûletle anlaşılabilmesi için muvâfık görüyorum. Müsaade buyurur musunuz?

Ber-vech-i âti telgrafın Harbiye ve Dahiliye Nâzırlarına keşîde ve inbâsı ricâ olunur:

“Dahiliye Nâzırı’nın harekât-ı ihanetkârânesine alet olarak ahaliyi bi’l-fiilteslîh ve mukateleye kıyâm eden Konya Valisi Cemal ve Elaziz Valisi Ali Galip ve Malatya Mutasarrıfı Halil Beylerin tevkifleriyle divan-ı harbe tevdîleri ve Trabzon Valisi Galip, Kastamonu sâbık valileri İbrahim ve Ali Rıza Beylerle Ankara Valisi Muhittin Paşa’nın istihdam olunmaması ve hukuk-ı kanuniye-i milliyeye tecavüz etmediklerinden ve harekât ve âmâl-i milliyeye müzaheretlerinden dolayı azledilen Sivas Valisi Reşit Paşa’nın memuriyet-i asliyesinde ibkası, Bitlis Vali-i Sâbıkı Mazhar Müfit ve Van Vali-i Sâbıkı Haydar Beylerin derhal münhal vilâyâta tayin ve istihdamları talep olunur.”

Ber-vech-i âti mealde Sadrazam’a mürâcaat buyrulması ve neticenin inbâsı ricâ olunur:

“Ahali-i İslâmiye’yi teslîh ve yekdiğeri aleyhine mukateleye sevke kıyâm eyleyen ve orduyu inhilâl ettirmek ve bi’n-netice vatanı müdafaasız bırakmak için emir verdiklerinden ve ordunun esrarını, şifreleri çalmak için tertibât-ı fiiliye ittihâzı suretiyle fâş eden ve Kanun-ı Esasî ahkâmınca taarruzdan masûn olan muhaberât-ı hususiye-i millete mâni olan nuzzâr-ı sâbıkadan Ali Kemal Bey, Süleyman Şefik Paşa, Dahiliye Nâzırı Âdil Bey’in Millet Meclisi’nin küşâdında Divan-ı Ali’ye tevdî edilmek üzere hiçbir tarafa firârlarına meydan verilmemesini ve Telgraf Müdür-i Umumisi Refik Halid Bey’in aynı esbâbdan dolayı derhal tevkifiyle mahkeme-i âidesine tevdîini kanunun masûnîyet ve kudsiyeti namına talep ederiz.”

Bi’t-tabi, Harbiye Nezareti’ne geçen Cemal Paşa, orduya bir tebliğ-i resmî yapacaktı. İşte ona ilk cevap olmak üzere kolordulara şu telgrafın verilmesini tavsiye ettik:

Harbiye Nazırı Cemal Paşa’nın ilk tebliğine cevap olmak üzere ber-vech-i âti telgrafın mahrem olarak müşarünileyhe keşîde ve inbâsı ricâ olunur:

“Zât-ı devletlerinin harekât-ı milliye-i meşrû’anın bidayetinden beri büyük bir kanaat ve imanla başında bulunduğunuz malûmumuzdur. Harbiye Nezareti’ni teşrifleri memnuniyetle karşılanmıştır. Muvaffakiyet-i devletlerine bütün ordu ve tekmil Kuvâ-yi Milliye müzâhir olacaktır. Mahzâ temîn-i muvaffakiyetleri maksadıyla âtideki hususâtın sür’at-i mümkine ile tatbikini ricâ ederiz.

a) Cevat Paşa veyahut Sâbık Birinci Ordu Müfettişi Fevzi Paşa’yı Erkân-ı Harbiye-i Umumiye Riyâseti’ne.

b) Galatalı Miralay Şevket Bey’i veyahut Yusuf İzzet Paşa’yı İstanbul’daki Kolordu Kumandanı ve İstanbul Muhafızı, Yusuf İzzet Paşa İstanbul Muhafızı ve Galatalı Şevket Bey 25. Kolordu Kumandanı suretinde olabilir.

c) Miralay İsmet Bey’in Harbiye Nezareti Müsteşarlığı’na.

d) Fırka Kumandanı Kaymakam Kemal Bey’in Polis Müdüriyet-i Umumiyesi’ne tayinine delâlet.

e) Ordu üzerinde su-i tesir yapmış olan ve Harbiye Nezareti’ni âtıl ve kıymetsiz bir hale dûçâr eden ve iade-i rütbeleri Meclis-i Millî’den geçmeksizin olan ve fikr-i mahsus-ı Siyasî ile istihdam edilmekte bulunan mütekaidînin derhal asıllarına ircâ’ıyla mühim ve hassas makamların emniyetli ellere tevdîi lazımdır.

f) Üçüncü Kolordu Kumandan-ı Sâbıkı Miralay Refet Bey, bilâ-sebeb istifaya mecbur edildiğinden bu muamelenin tashihiyle kendisinin elyevm bulunduğu Konya’da On İkinci Kolordu Kumandanlığı’na tayini ve Fuat Paşa’nın hakkındaki muamelenin tashihiyle Yirminci Kolordu Kumandanlığı’nda ibkası.

g) Fuat Paşa’nın yerine tayin edilen Hamdi Paşa ve Onikinci Kolordu’ya tayin edilen Sait Paşa derhal asıllarına ircâ’olunmalıdır.

h) İlk fırsatta müfettişliklerin ihyâsıyla Şarkî Anadolu’daki Kolorduların, 13. Kolordu da dahil olduğu halde Kâzım Karabekir Paşa’ya ve Garbî Anadolu’daki Kolorduların, İstanbul ve Edirne de dahil olduğu halde Ali Fuat Paşa’ya tevdîi ve şimdilik iki müfettişlikle iktifâ olunması münasip mütâlaa kılınmıştır.″

Ali Rıza Paşa Kabinesi teşkilat ve makasıd-ı milliyeyi soruyor

Efendiler, yeni sadrazamdan intizâr eylediğimiz cevap, nihayet vürûd etti, şudur:

C: 2 ve 3 Teşrinievvel 335.

Erzurum ve Sivas Kongrelerinde tayin ve tespit edildiği telgrafnamelerinde beyan buyrulan teşkilât ve makasidin neden ibaret olduğu heyet-i vükelâca gayr-i ma’lûm olduğundan, icâb-ı keyfiyet tetkik edilmek üzere evvel emirde mezkûr kongreler mukarrerâtının acilen işarı mütemennadır efendim.

Sadrazam Paşa ve rüfeka-yı kirâmının, –içlerinde biraz sonra görüleceği vechile Kuvâ-yi Milliye’nin murahhası olarak Heyet-i Vükelâya dahil olduğunu beyan eden Cemal Paşa bulunmuş olmasına rağmen– hükümeti işgal ettikleri güne kadar, makasid-i milliyenin neden ibaret olduğunu bilmediklerini söylemeleri cây-ı istiğrâb görülmeye sezâ değil midir? Bundan daha ziyade câlib-i dikkat nokta, makasid-i milliyeye riayet edip etmemek hususunda karar verebilmek için evvel emirde kongreler mukarrerâtını talep eylemeleridir. Halbuki bu kadar dağdağaya ve tatbikatı selefinin sukutuna bâdi olan kongreler mukarrerâtını bilmemelerine imkân tasavvur olunabilir miydi? Maksatlarının zaman kazanmak ve bize karşı hiçbir taahhüde girmeksizin, yeni ve şeytanetkâr tedbirlerle milleti iğfal ederek, husûl bulmuş olan tesanüd ve irtibatı gevşetmek olduğuna asla şüphe etmedim. Fakat rüptür olacaksa, ben de evvel emirde onların bütün muzmerrâtını millet nazarında tebârüz ettirecek bir tarz-ı hareketi tercih ettim. Binâenaleyh Sadrazam’ın ve rüfeka-yı kirâmının talebini is’âf ettim. 4 Teşrinievvel 335 tarihli telgrafla, kongre beyannamesini aynen ve nizamnamenin yalnız teşkilâta müteallik nikat-ı esasiyesini de hulâsaten bildirdim (Vesika: 130). Muhhaberât-ı resmiyeye hiçbir taraftan girişilmemesi hakkında tekrar umumî tebliğler yapıldı (Vesika: 131).

Efendiler, aynı günde şöyle bir telgraf aldık:

C: Taht-ı riyâsetimde teşekkül eden heyet-i celîle-i vükelâ, milletin âmâli vechile, vatan ve memleketin saadet ve selâmetini temîn için, azm-i kat’î ile sarf-ı mesâi etmek hususunda, tamamıyla müttehidü’l-efkârdır. Camia-i Osmaniye’nin temîni ve istiklâl-i millînin muhafazası ve makam-ı muallâ-yı hilâfet ve saltanatın masûnîyeti Kanunu-ı Esasî ahkâmınca bütün milletin kuvvet ve irâdesine istinâden temîn olunacağı bî-iştibâh bulunduğu gibi mütareke tarihindeki hudut dahilinde kalan bi’l-cümle arazi ve bilâd-ı Osmaniye’nin, esas-ı mütareke olan Wilson prensiplerine tevfîkan doğrudan doğruya zîr-i idâre-i saltanat-ı seniyede ibkası ve hudut dahilinde kalıp ekseriyet-i azîme-i İslâmiye ile meskûn bulunan vahdet-i mülkiyenin inkısâmını men’ ile bu topraklar üzerindeki hukuk-ı tarihiye ve ırkiyye ve diniye ve coğrafiyemizin ve bu suretle hakk u adle muvâfık bir karar ittihâzının temîni dahi hükümet-i hâzıraca maksûd-ı kat’î ve Meclis-i Millî’nin in’ikadına kadar mukadderât-ı millet hakkında bir gûnâ taahhüd-i kat’î ve resmîye girilmemesi ve sulh konferansına gönderilecek murahhasların âmâl-i milliyeyi müdrik ve mazhar-ı itimat, erbâb-ı reviyet ve iktidardan intihâb olunması tabiidir. Memleketimizde usûl-i meşrûtiyet icabınca hâkimiyet-i milliye câri bulunmasıyla vazifesini bi-hakkın müdrik olan hükümet-i hâzıra, milletin kararını istihsal etmeksizin, mukadderât-ı memleket hakkında karar ittihâz edemeyeceği cihetle hükümet, intihâbatın bir an evvel icrası için her türlü teşebbüsât ve tevessülâta mürâcaat ve Meclis-i Mebusan’ın tesrî’-i in’ikadı zımnında lâzım gelen teshîlâtı ifaya gayret etmekte olup ancak hükümetin rehber-i harekâtı, ahkâm-ı kanuniyeye tamamen riayetle hilâf-ı ahvâlin men’ ve izâlesinden ibaret olduğundan ve ahvâl-i gayr-i tabiiye ve gayr-i kanuniyenin devamı Devlet-i Osmaniye’nin merkeziyle Anadolu’yu yekdiğerinden tefrîke müncer olarak birçok avâkıb-ı vahîmeyi tevlîd ile eliyazübillâhi tealâ pâyitahtın bekasını tehlikeye ilka ve aksâm-ı memâlikin işgal altına alınmasını intâc ve binâenaleyh vahdet-i mülkiyeyi ihlâl edeceğinden hükümet-i hâzıra, tarafınızdan vaz’-ı yed olunan devâir-i resmiyenin tahliyesi ve muâmelât-ı hükümete îrâs olunan sektenin ref’i ve ednâ halelden bile masûniyeti vâcib olan nüfûz-ı hükümete riayet olunması ve ecânib ile münasebat-ı siyasiyeye girişilmemesi ve mebusan intihâbatında ahalinin hürriyetine kat’iyen tecavüz olunmaması hususlarının tarafınızdan taahhüt edilmesini talep ediyor.

Muhterem Efendiler, dikkat buyrulursa, bu telgrafta ne adres vardır ve ne de imza... Gerçi, Sadaret makamından yazıldığı anlaşılıyordu. Fakat diğer bir şey daha anlaşılıyordu ki bu satırları yazan zat veya zevât, bir defa Heyet-i Temsiliye’yi tanımak ve onunla imza tahtında resmî muhaberede ve müdâvele-i efkârda bulunmak istemiyordu.

Bir de bizim, kongrelerde tespit ettiğimiz mukarrerâtı ve kendilerine teklif eylediğimiz üç noktanın nazar-ı dikkate alınmasını, yeni kabinenin sadrazamı ve vükelâsı tabii buluyorlar. Bu mukarrerât ve esâsâtın temînine zaten gayret etmekte olduklarını söylüyorlar.

Ancak, hükümetin rehber-i harekâtı ahkâm-ı kanuniyedir. Vazifesi, hilâf-ı ahvâlin men’ ve izâlesinden ibarettir mukaddimesinden sonra, bizim ahvâl ve harekâtımızın gayr-i tabii ve gayr-i kanunî olduğunu ima ederek, bunun devamı halinde merkezle Anadolu’nun yekdiğerinden tefrîkine müncer olacağını ve bundan tevellüd edecek tehlikeleri ta’dâd ediyor ve nihayet baklayı ağzından çıkararak, tarafınızdan vaz’-ı yed olunan devâir-i resmiyenin tahliyesi ve muâmelât-ı hükümete îrâs olunan sektenin ref’i ve nüfûz-ı hükümete riayet olunması ve ecânib ile münâsebât-ı siyasiyeye girişilmemesi ve mebusan intihâbâtında ahalinin hürriyetine kat’iyen tecavüz olunmaması hususlarının tarafımızdan taahhüt edilmesini talep etmek suretiyle, bizim mevcudiyetimizi ve faaliyetimizi bertaraf etmek maksadında olduğunu ifade etmiş bulunuyor.

Efendiler, belki unuturum, tafsilâta girişmeden evvel söylemeliyim ki tarafımızdan işgal olunmuş devâir-i resmiye yok idi. Yalnız Sivas vilâyeti Heyet-i Temsiliye’yi, mekteplerin tatil bulunması münasebetiyle lisede misafir etmişti. Mevzu-i bahis edilmek istenilen daire-i resmiye bu olacaktı. Yeni kabine her türlü icrââtına mukaddime olmak üzere Heyet-i Temsiliye’yi buradan kovarak nüfûz ve haysiyetini enzâr-ı umumiyede kırmak istiyordu.

Efendiler, kimden kime yazıldığı sarîh olmayan bu telgrafname üzerine Sivas telgraf merkeziyle, İstanbul telgraf merkezi arasında aynen şu muhabere vuku buldu:

Sadaret merkezinden yazılan telgrafname bâlâ ve imzası olmadığı için Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti Heyet-i Temsiliyesi tarafından kabul edilmedi. Telgraf sureti merkezimizde mevkûftur. İcap edenlere ma’lumât verilmesi mercûdur.

— Bize, üzerine Sadrazam Paşa Hazretlerinin cevâbıdır, serlevhasıyla Âmedci Bey verdi ve kopyası telgrafhanededir. Siz Paşa Hazretlerine böyle veriniz.

— Heyet-i Temsiliye’ye hitap değildir ve kimden olduğu mechûldür. Binâenaleyh muhatap ve imza olmadığı için kabul etmiyorlar.

— O halde şimdi dağıldı. Meclis-i Vükelâ’da bu hususta bir şey yazarlarsa tabii keyfiyet tavazzuh eder efendim.

Bu cevabî ifadeyi verdikleri vakit dağıldılar. Artık bize bir şey gelmez. Fakat Sadrazam Paşa ikametgâhı olan mahalden belki yazar. Bizim bu merkezin işi Meclis dağılınca hitam bulur, kapanır azizim.

— Siz dediğimizi Âmedci Bey’e söyleyin.

— Âmedci Bey de gitti. Yalnızım.

— Telefonla söyleyiniz.

— Bizde şehir telefonu yok. Mamafih siz telgrafı öylece muhafaza ediniz de sabahleyin resmen bir şey yazdıralım efendim.

— Sadrazam Paşa’ya telefon edin.

— Kardeşim Sadrazam Paşa’ya anlatamayız ki...

Sivas Kongre Merkezi Müdüriyeti’ne Erenköy’ünde ikamet buyuran Sadrazam Paşa Hazretleri telefondan arandığı ve saat yirmi biri yirmi beş geçtiği halde bulunamadı. Cereyânî-i muhabere bi’z-zarure yarın arz edilecektir efendim.

C: Bâbıâli Müdüriyeti’nden dahi bildirildiği vechile şimdi yirmi biri yirmi beş geçeye kadar telefondan arandıkları halde Sadrazam Paşa Hazretlerinin konaklarından cevap alınamadı. Biraz sonra yine arayacağım. Cevap alırsam derhal bildiririm. Alamazsam sabahı beklemek zarurî olacaktır efendim.

Efendiler, ertesi günü, yani 5 Teşrinievvel 335 tarihinde, imzasız telgrafın Sadrazam tarafından, Heyet-i Temsiliye’ye hitaben ve cevâben yazıldığı söylendi. Bunu resmen tespit eder, resmî ve imzalı bir işar olmamakla beraber, biz böyle küçük bir noktada daha fazla tevakkufu faydalı ve câiz görmedik. Sadrazam Paşa’ya cevap yazmayı muvâfık bulduk. 5 Teşrinievvel’de yazdığımız uzun cevâbın esas noktalarını hulâsa edeyim:

Tekliflerimizin tamamen tasvip ve kabul edilmiş olduğu anlaşıldı dedikten sonra, tarafımızdan taahhüt olunması talep edilen nikat hakkında izâhât verdik ve dedik ki “Ahvâl-i gayr-i tabiiye ve gayr-i kanuniyenin âmil ve müsebbibi Ferit Paşa Kabinesi idi. Bu husus, Ferit Paşa Kabinesi tarafından ika’ edilmiş olan gayr-i meşrû’ ef’âl ve harekât esbâb ve müvellidâtının ref’i için tarafınızdan tedâbîr-i kat’iye ittihâz olunduğu takdirde, kendiliğinden zâil olur.”

“Cemiyetimizin, heyet-i vükelâ-yı hâzıraya taahhüdât ve müzaherette bulunabilmesi için evvelâ hükümetin teşkilât-ı milliyemizi hüsn-i kabul eylediğini sarîh ve kat’î bir lisanla ifade etmesi lâzımdır. Aksi takdirde, emniyet ve samimiyet-i mütekabilenin husûl bulduğu meşkûk kalacak ve mütebâyin harekât ve teşebbüsâtın zuhûru melhuz bulunacaktır.”

Ali Rıza Paşa’nın, imzasız telgrafında; “memleketimizde usûl-i meşrûtiyet icabınca, hâkimiyet-i milliye câri bulunduğu” noktasına da fi’l-hakika öyle “ise de feshinden itibaren Meclis-i Mebusan’ın dört ay zarfında ictimâı Kanun-ı Esasî’mizin ahkâm-ı sarîhasından iken bugüne kadar intihâbatın defâtir-i esasiyesi bile tanzim edilmemiştir. Bu hareket, Ferit Paşa Kabinesi’nin açıktan açığa meşrûtiyete bir darbesini ve Kanun-ı Esasî’ye tecavüz-i kat’îsini teşkil eder ve Kanun-ı Ceza’nın madde-i mahsusasına tevfîkan bir cinayet addedilerek müsebbibleri hakkında ahkâm-ı kanuniyenin tamamî-i tatbiki, hâkimiyet-i milliyeyi kabul ve ahkâm-ı kanuniyenin tatbikini kendisi için bir vazife-i kanuniye addedecek her hükümet-i meşrû’anın, ilk vazife-i mukaddesesidir” cevâbında bulunduk. Ondan sonra, şu teklifleri serde başladık:

Memlekette sükûn ve asayiş olduğunu ve âmâl-i milliyenin tamamıyla haklı ve meşrû’ olduğunu resmî bir beyanname ile ilân ederek milletin vahdet-i umumiyesine hükümetin de iltihak ettiğini izhâr ediniz.

Hükümet-i sakıtanın harekât-ı ihanetkârânesine alet olmuş bulunan birtakım rüesâ-yı memurîn vardır. Onları mahkeme-i aidesine tevdî ediniz. Harekât-ı milliyeye mümânaat eden bazı sâbık valiler hakkında hizmet-i devlette kullanamamaları için muamele-i lâzimesini yapınız. Harekât-ı milliyeye hâdim oldukları için azlolunanları memuriyetlerine iade ediniz.

İade-i rütbeleri Meclis-i Millî’nin tasdikine iktirân etmeyen ve yegâne sebeb-i istihdamları birtakım mülâhaza-i sakîme-i siyasiyeden ibaret bulunan mütekaidîni, derhal eski vaziyetlerine ircâ’ ediniz. Mühim makamât-ı askeriyeyi ehil ellere tevdî eyleyiniz.

Nuzzâr-ı sâbıkadan Ali Kemal ve Âdil Beylerle Süleyman Şefik Paşa’nın Meclis-i Millî küşâdında Divan-ı Âli’ye tevdî edilmek üzere, hiçbir tarafa firârlarına meydan verilmemesini, Posta ve Telgraf Müdür-i Umumîsi Refik Halid Bey’in derhal tevkifiyle mahkeme-i âidesine tevdîini, kanunun masûniyeti ve hukuk-ı milliyenin kudsiyeti namına talep ederiz.

Harekât-ı milliyeye iştirak etmiş veya harekât-ı milliyeyi tervîc eylemiş olanlar aleyhinde başlanılmış olan takibat ve tazyikata nihayet veriniz.

Matbûatı ecnebi sansüründen kurtarınız.

İşte efendiler, hulâsaten saydığım bu noktalara ait müt â laat ve teklifâttan sonra telgrafımızı şu tarzda ikmâl eyledik: “Ma’rûzât ve tekâlif-i mesrudeye, milleti tatmîn edecek cevâb-ı sarîh ve muvâfık ita buyrulacağı zamana kadar, temîn-i makasid-i milliye için, milletçe ittihâz edilmiş olan tedâbîr-i fiiliyeye, kemakân devam zaruretinde kalınacağını ve bi’l-cümle vilâyât ve müstakil elviye ile mülhakatından aldığımız kararlar üzerine, kemâl-i kat’iyetle, arz eyleriz.

İmza: Anadolu ve Rumeli Müdafaai Hukuk Cemiyeti Heyet-i Temsiliyesi namına, Mustafa Kemal” (Vesika: 132).

Efendiler, İstanbul’la muhabere biter bitmez, derhal şu tebliğ ile memleketi vaziyetten haberdâr ettim:

Sadrazam Paşa Hazretleri Erzurum ve Sivas Kongrelerindeki mukarrerât-ı esasiye ve makasid-i teşkilât-ı milliyeyi tabii bulmakla beraber mütâlaalarında bazı izahı muhtaç cihât görüldüğünden hükümetle milletin hakikî olarak temîn-i itilâfı maksadıyla ve bi’l-cümle merâkizin hulâsa-i mütâlaatına istinâden ita olunan cevap ve dermeyan edilen tekâlif ber-vech-i âti aynen ta’mîm ve tebliğ olunur. Vürûd edecek cevap ve ona nazaran ittihâz olunacak mukarrerât derhal tebliğ olunacaktır.$kitap$, 1500) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 17, $kitap$Yunus Nadi Bey tavsit ediliyor$kitap$, $kitap$Efendiler, Ali Rıza Paşa Kabinesi’nin mevki-i iktidara geçtiğinin beşinci gününe geldik. Hâlâ anlaşamıyoruz. Memleketin, İstanbul ile olan muhhaberât ve münasebat-ı resmiyesi hâlâ rüptür halinde devam ediyor. Sadrazam Paşa Hazretleri teklifatımıza cevap vermiyor ve hiçbir vakit vermemiş olduğunu göreceksiniz. Heyet-i Vükelâ’dan, hiç kimse, bize muhatap olmak istemiyor.

Bugün, yani 6 Teşrinievvel 335 günü, Yunus Nadi Bey arkadaşımız, Harbiye Nâzırı olan Cemal Paşa’yı, daveti üzerine makamında ziyarete gitmiş. Cemal Paşa, Yunus Nadi Bey’e vaziyet hakkında, bilhassa hükümetle Heyet-i Temsiliye arasında henüz itilâf edilemediğinden bahsetmiş ve anlaşıldığına göre bizi haksız göstermiş ve kendilerinin her şeyi kabul ve tatbike âmâde bulunduklarını anlatmış ve her halde ihtilâf çıkaran ve bunda ısrar eden tarafın, Heyet-i Temsiliye olduğunu söylemiş. İhtimal ki Yunus Nadi Bey’in bizimle şahsî muârefesine binâen, telif-i beyne tavassutunu teklif etmiş olacak.

Yunus Nadi Bey, bu tavassut teklifini maa’l-memnuniye kabul etmiş yalnız Yunus Nadi Bey’in, Cemal Paşa’nın verdiği ma’lumâtı esas ve hakikat telâkki ettiği ve vaziyeti ona göre mütâlaa eylediği şimdi bahsedeceğim telgrafnamesi müfâdından anlaşılmakta idi.

Yunus Nadi Bey’le telgraf başında vuku bulmuş olan bu muhaberemiz, yeni kabine ile bizi zâhiren olsun itilâfa sâik olmak nokta-i nazarından mühimdir.
Bu sebeple müsaade buyurursanız biraz izah edeceğim.

Harbiye Nâzırı Paşa’nın beni telgraf başına davet ettiğini haber verdiler. Zaten dairemizde bulunan makine başına gittim.

İstanbul — Harbiye telgrafhanesi, Yunus Nadi Bey zât-ı devletinizle görüşmek istiyor efendim, denildikten sonra, Harbiye telgrafhanesinde makine başında hazırım! dendi. Hazır olan kimdir? dedim.

Telgrafçı — Yunus Nadi Bey ve yanında Nâzır Paşa’nın Yaveri Cevat Rifat Bey vardır efendim.

Nazır Paşa’yı istediler mi, yoksa... İzahında bulundu.

—Kendileriyle şimdi görüşürüz. Yalnız, beni telgrafa davet ettikleri zaman Nâzır Paşa istiyor demişlerdi. Davet eden Nâzır Paşa mıdır, yoksa zât-ı âlileri mi?

Yunus Nadi Bey — Nâzır Paşa’nın müsaadesiyle ve Yaveri vasıtasıyla Harbiye merkezinden, zât-ı devletlerini aradık. Bundan galattır efendim, dedi.

Ben — Teşekkür ederim. Buyurun! Dedim.

Bunun üzerine Yunus Nadi Bey’in sözleri alınmaya başlandı. Yunus Nadi Bey mütâlaatına şu mukaddimeyi yaptı: “İrade-i milliyenin, hâkimiyet-i milleti infaz etmesi netice-i meşkûresi olarak meydana gelen takallüb üzerine, burada teşekkül eden hükümetle, teşkilât-ı milliye arasında aheng-i ittihâd husûlünün gecikmeyeceğine hükmetmiş idim. Tahkikatım neticesinde henüz bir iki noktada ihtilâf bulunduğunu anladım. Bu ahengin teehhür-i husûlü, dahilen ve haricen iyi olmayacağı cihetle, bazı ma’rûzâtta bulunmayı vazife addettim.”

Ondan sonra, şimdi hulâsa edeceğim noktalara ait ma’lumât ve mülâhazalarını, birinci mesele olarak zikrettiler.

Ferit Paşa Kabinesi’nde bulunmuş olan bazı zevâtın bu kabineye iştiraklerinden dolayı su-i nazarla görülmelerine mahal olmadığını ve Abuk Paşa’nın Ferit Paşa Kabinesi’nin ıskatında rol oynadığını;

Rıza Paşa Hükümeti’nin intikal devresi hükümeti olduğunu, hayatının intihâbat-ı teşriiye neticesine kadar devam edebileceğini;

Hükümet-i hâzıra emel ve metâlib-i milliyenin kâffesini hüsn-i telâkki etmek ve hüsn-i intâcına da sa’y eylemek hususunda en ufak şüpheye mahal vermemekte olduğunu beyan ve;

Hususiyle, Cemal ve Abuk Paşalar gibi zevâtın, hükümette teşkilât-ı milliyenin bir murahhası ve kâfili gibi telâkki olunmalarında tereddüde mahal yoktur, hükmünü ita ettiler.

İkinci mesele olarak da Yunus Nadi Bey, eşhâsa taalluk eden kısma temas ettiler. Bunda tamamen bizimle hem-his olmakla beraber “biraz itidal tavsiyesine cesaret edeceğim” dedi ve nokta-i nazarını, muvaffakiyet-i milliyenin husûle getirdiği tesirât-ı hasenenin bazılarınca intikamcılıkla tefsir olunarak, şaibedar olmaktan masûn bulundurulması mühim olduğu mütâlaasıyla tavzîh etti.

Yunus Nadi Bey, “heyet-i hâzıra-i hükümetin erkânıyla vuku bulan temaslarımdan teşkilât-ı milliye metâlibinin tamamî-i icrâ ve infazına azmetmiş olduğu müstebân oluyor” dedikten sonra, şu ma’lumâtı verdi:

“Harbiye Nâzırı Cemal Paşa, bugün neşredilecek beyannamede bu cihetin zaten kâfi derecede musarrah olduğunu ve ancak beyanname, lisan-ı resmî-i hükümetle yazıldığına göre her taraf nazar-ı dikkate alınarak derc edilmiş, sûrî birkaç kelimeye atf-ı ehemmiyet olunmaması lâzım geldiğini beyan eyledi.”

Yunus Nadi Bey, sadr-ı cedîd in ve hükümetinin –her türlü su-i tefehhümü izâle için– teşkilât-ı milliye erkânının irâe edeceği bir heyetle doğrudan doğruya temas etmeleri hususundaki arzu-yı samimîsini bildirdikten sonra, bütün mütâlaatını şu cümle ile hulâsa eyledi: “Halen, bendenizin en ziyade lâzım addettiğim cihet buhranın gayr-i münhal ve müşevveş bir vaziyette temâdi etmemesinden ibarettir” (Vesika: 133).

Yunus Nadi Bey, mütâlaama intizâr eylediği için, ben de, şu cevâbı verdim:

Heyet-i Temsiliye’ce Sadrazam Paşa Hazretlerine vuku bulan teklifat-ı esasiye ve tâliye ve müşarünileyhin heyetimize verdiği cevap, bilhassa bu cevâbın son fıkraları manzûr-ı âliniz oldu mu? Beyânât ve mütâlaat-ı âliyelerinden bu yazıları görmemiş olduğunuza ve tekliflerimizin mahiyet ve samimiyeti tamamen anlaşılmamış olanlar tarafından zât-ı âlinize hikâye edilmiş olduğuna hükmediyoruz. Bu sebeple, esas hakkında burada müdâvele-i efkârı müşkil görüyoruz. Yalnız şahsî olan mütâlaa-i âliyelerinde bazı noktaları tenvîr maksadıyla, ber-vech-i âti sıra ile ita-yı izâhât olunur:

Yeni kabine ile teşkilât-ı milliyemiz arasında, aheng-i ittihâd husûlünün gecikmeyeceğine, biz de hüküm vermekte idik. Bunun teehhürü sebebini bizde değil, yeni kabinenin dört günden beri göstermekte olduğu tavr-ı mütereddidde aramak lâzımdır. Yeni kabine ile aramızda ihtilâf olduğunu dahi yeni kabine bize bildirmemiştir. Yeni kabinede ibka edilen eski nâzırların namusları hakkında şüphe etmemekle beraber, eski kabinenin harekât-ı cinayetkârânesine bilerek veya bilmeyerek iştirak eylemiş oldukları nazar-ı dikkatte tutulacak mühim bir noktadır. Abuk Paşa’nın Kabine’nin ıskatında yapmış olduğu rol mechûlümüzdür. Biz, neticeyi temîn eden kuvveti pek iyi biliriz. Bizim maksadımız, bu hükümeti tasavvur buyrulduğu gibi, intikal devresi hükümeti gibi telâkki etmek değildir. Bilakis mukadderât-ı milleti takrir edecek ve sulhu yapacak en mühim bir heyet olabilmesini temenni ederiz. Menâfi-i esasiye-i milliyemizde ağyârın bizce hiç ehemmiyeti yoktur. Biz, hatt-ı hareketimizi ağyârın dedikodusuna uydurmak zaafını merdûd görenlerdeniz. Dahilî ve haricî vaziyete bütün vuzûhuyla vâkıfız. Attığımız hatve tesâdüfî değil, amîk düşüncelere ve metîn esaslara ve umum milletin teşkilât-ı muntazamaya tâbi kuvve-i hakikiyesine ve azm ü irâdesine müsteniddir. Millet, hâkimiyetini bütün manasıyla bütün cihana tanıttırmaya karar-ı kat’î vermiştir. Bunun için de her yerde, her türlü tedâbîr alınmıştır. Hükümet-i hâzıranın âmâl ve metâlib-i milliyeyi hüsn-i telâkki ve intâca sa’y eylemesini talep ederiz. Çünkü başka türlü icra-yı hükümet edemez. Abuk Paşa’yı bilmiyoruz. Fakat Cemal Paşa’dan teşkilât-ı milliyemizin murahhası olmaktan başka bir şeye intizâr etmeyiz.

[Efendiler, şunu izah etmeliyim ki Cemal Paşa bizim murahhasımız değildi ve böyle bir vaziyet ve vazifenin kendisine verilmesine malûmunuz olan tarz-ı hareketinden dolayı cihet-i münasebet de yoktu. Ancak Yunus Nadi Bey’in telgrafında Cemal Paşa’nın murahhas gibi telâkkisinde tereddüde mahal yoktur denilmiş olmasından bunu arzu ettiğine zâhib ve emr-i vâki halinde tevcîh olunmuştur.]

Ve nâzır olur olmaz kendilerinin herkesten evvel bilâ-vasıta bizimle temasa gelip vaziyet-i hakikiyeyi anlayacağını ve ona göre hükümetle teşkilât-ı milliyenin nokta-i nazarlarını tevhîde tevessül edeceğini ümit ediyorduk. Halbuki henüz böyle bir temastan müctenib olduğu görülüyor. Bizim yeni kabineye karşı vuku bulan tekâlif ve metâlibimiz, şahsî ve indî olmayıp bi’l-cümle vilâyât ve evliye-i müstakille ile mülhakatının ve beş kolordu kumandanının ve teşkilât-ı milliyeye sadık rüesâ-yı memurînin Heyet-i Temsiliye’mize bildirdikleri tekliflerin, Heyet-i Temsiliye’mizce hükümeti mümkün olduğu kadar müşkil vaziyete sokmamak ciheti nazar-ı dikkate alınarak istihrâc edilmiş hulâsatü’l-hulâsasıdır. Ve bu tekâlif ve metâlibde tasavvur ve tasvir buyurduğunuz mehâzir yoktur. Hükümet, Heyet-i Temsiliye’mizle, samimî ve ciddî münasebet ve müdâvele-i efkârda bulunduğu takdirde, vuku bulmuş olan metâlib ve teklifâtın hükümetçe kabil-i tatbik olabilecek şekil ve zamanını takrir etmekte hiçbir hâil yoktur. Yalnız Sadrazam Paşa’nın, Heyet-i Temsiliye’mize 4 Teşrinievvel’de vuku bulan cevâbi telgrafındaki son fıkralar câlib-i nazar-ı dikkattir. Eğer teşkilât-ı meşrû’a-i milliyemiz ve bunun re’s-i idâresinde bulunanlar, gayr-i meşrû’ ve gayr-i kanunî tanınmak zihniyeti idâme olunacak ise hiçbir imkân-ı itilâf bulunamayacağına şüphe yoktur. Bugün neşredileceğini bildirdiğiniz beyannamede, teşkilât ve harekât-ı milliyemiz hakkında her ne sebep ve suretle olursa olsun, münekkidâne bir lisan kullanıldığı takdirde ve bu suret, sûrî birkaç kelimeye münhasır kalsa bile tarafımızdan derhal her türlü itilâf imkânı münselib olmuş telâkki edilecektir ve zaten hükümet-i merkeziye, Heyet-i Temsiliye ile tamamen anlaşmadıkça, beyannamesi hiçbir taraftan alınmayacaktır. Belki İstanbul’a münhasır kalabilir.

Heyet-i Temsiliye’miz, bi’l-cümle vilâyât ve evliye-i müstakille namına mahallerinde milletin ârâ-yı umumiyesiyle intihâb olunmuş mümessillerden teşekkül ve Erzurum ve Sivas’ta ictimâ eden heyet-i umumiyeler tarafından tefrîk ve intihâb olunmuş bir heyet-i meşrû’a-i milliyedir. Kabiliyet ve kudret-i temsiliyesi de âsâr-ı fiiliyesiyle meydandadır. Meclis-i Mebusan ictimâ ile bi’l-fiil murakabeye başlayacağı güne kadar, Heyet-i Temsiliye’nin mukadderât-ı millet ve memleketle alâkadar bulunması zarurîdir. Hükümetin, heyetimizle temas ve münasebet-i samimiyesi bi’t-tabi kendi mevki ve kuvvetini takviye edecektir. Ayrı ayrı istikametlerde yüründüğü takdirde menâfi-i memleket ve millet için câlib-i mehâzir olacağı tabiidir.

Biz, bugünkü Kabine’de bilhassa vücûdları memleket ve millet için nâfi olacağına kani bulunduğumuz bazı zevâtın, sâbıka olduğu gibi birer birer Kabine’den çıkarılması tarzındaki son usûl kabine manevralarına ma’rûz kaldıklarını görmek istemeyiz.

Sivas’ta mün’akid bulunan Heyet-i Temsiliye, hükümetle bizzat doğrudan doğruya, en samimî temasta bulunmaya hazır ve müheyyâdır. Bu vazifeyi başkalarına tevdî etmek salâhiyetine mâlik değildir. Hükümetle itilâf-ı tâm hâsıl olduğu takdirde, temasın teshîl ve temîni için başka çareler dahi düşünülebilir. Hulâsa müşevveş vaziyetin acilen bertaraf edilmesi, evvel emirde hükümetin kendisine arz ve teklif ettiğimiz tarzda bir beyannamesinin, sûrî kelimelerle değil, samimî bir lisan ile neşrine ve tekâlif-i sâirenin hüsn-i telâkki edilip infaz edileceğine dair Sadaret’in ma’rûzâtımıza doğrudan doğruya cevap ita etmesiyle, mümkün olacaktır. Yoksa hâlâ Refik Halid Bey tarafından telgraflarımız ve beyannamelerimiz kontrol, sirkat ve tevkif edilirken, hükümetin samimiyetinden bahsolunması, bize pek garip geliyor.

Hükümet bu mütereddid vaziyetinde birkaç gün daha devam edecek olursa, millet nazarında henüz taayyün edemeyen emniyet ve itimâdı büsbütün selbe sebebiyet verecektir. Her taraftan aldığımız telgrafnamelerde, hükümet-i cedîdenin şâyân-ı emniyet olup olmadığına dair sualler sorulmaktadır. Arz-ı ihtiram ederim kardeşim.

Efendiler, Yunus Nadi Bey, verdiğim ma’lumât ve izâhâttan hakikî vaziyeti anladı. Bizimle muhabereye devama lüzum görmedi. Bilakis yeni hükümeti ve hassaten Cemal Paşa’yı irşada çalışmış... Fi’l-hakika, izah edeceğim vechile, zâhiren olsun bir itilâf vaziyet ve manzarası teessüs etti.

Efendiler, 6 Teşrinievvel 335 günü de geçti. Biz, mevcut tedâbîrin ehemmiyet ve dikkatle idâmesi lüzumunu ta’mîmen emrettik (Vesika: 134).

Efendiler, Yunus Nadi Bey’le, muhaberemizin ferdasında, nihayet Sadrazam’dan cevap değil, fakat Cemal Paşa’dan şu telgrafnameyi aldık:

Cemal Paşa kabine namına irade-i milliyeye mugayir harekâttan tevakki olunacağını taahhüt ediyor

Şimdiye kadar olan muhhaberâtın hulâsası:

Kabine, sizinle müttehidü’l-efkâr ve irâde-i milliyenin hâkimiyetini kabul eder. Ancak bir intikam kabinesi olmaktan tehaşi eder. Kabahatlilerin tecziyesini şekl-i kanunîde icrâ etmeyi dahi muvâfık görüyor.

Zarara uğramış valilerin mağduriyetlerinin ref’ ve tazmin, ehil olanların intihâb, bilhassa tayin ve ordunun şeref ve intizamını iade etmeyi tamamen deruhde eder.

Devletin harice karşı şeref ve haysiyetini iade için irâde-i milliyeye ve Heyet-i Temsiliye’ye istinâd edecektir.

Heyet-i Temsiliye’nin murahhası sıfatıyla ve bütün samimî ve hürmetkâr bir his ile arz ediyorum ki Heyet-i Temsiliye’nin hem hariç ve dahile karşı hâkim manasını vermeksizin Kabine’ye müzâhir halinde kalmasını ister ve bu büyük kuvvetin faidesini takdir eder. Evvel emirde, telgrafların mütekabilen ve serbest keşîdesini ve ibkaen ve müceddeden tayin olunacak vali ve kumandanların hemen hareket edebilmesini, bilhassa kabul edilen yeni İntihab-ı Mebusan Kanunu’nun tevzi ve ilân edilebilmesini pek faydalı görür.

İrâde-i milliyeye mugayir harekâttan tevakki olunacağını taahhüd eder isem, teferruatının şekil ve zamanı kalır ki pek kolay olacağına itimâdım vardır. İstihlâs-ı vatana ma’tûf gayenin husûlüne, el birliğiyle hemen çalışabilmek için, teferruat üzerinde ısrar olunmamasını, muâvenet-i devletlerini bekler (a m h s n y) pek ricâ eyler ve bütün rüfeka-yı kirama da arz-ı hürmet eylerim.

Bu telgrafa der-akab, müsbet ve samimî olan şu cevâbımızı verdik:

C: Beyânât-ı devletlerine madde madde sıra ile ber-vech-i âti arz-ı cevap olunur:

1– Kabinenin bizimle müştereken ve müttehiden irâde-i milliyenin hâkimiyeti esasını kabul buyurmasına, millet namına arz-ı teşekkür eyleriz. Kabine’nin ve Heyet-i Temsiliye ve bütün teşkilât-ı milliyemizin intikam-cûlukla şaibedar olması, bizce dahi fevkalâde şâyân-ı tevakki ve tehaşidir. Bu noktada ve kabahatlilerin şekl-i kanunîde tecziyeleri lüzumunda dahi Kabine ile tamamen hem-fikiriz.

2– İkinci madde muhteviyâtından dolayı da, hassaten teşekkür ederiz. Vuku bulmuş olan ma’rûzâtta, bu noktanın tasrihine lüzum şu idi:
Amal ve harekât-ı milliyeye muhalefetlerinden dolayı, millet tarafından tecrit edilen bazı vali ve kumandanlar, şekle riayet mülâhazasıyla velev muvakkaten olsun, memuriyetlerine iade edildikleri takdirde, mahallerince kabullerine imkân görülmediğinden nüfûz-ı hükümete karşı riayetsizlik vuku bulabilir endişesi idi.

3– Üçüncü madde, bilhassa mûcib-i şükrandır. İnşallah müttehiden ve müttefikan, vatan ve milletimizin saadet ve selâmetini temîn müyesser olur.

4– Kemâl-i samimiyet ve büyük temînatla arz ederiz ki Kabine ibrâz buyurduğu ciddiyet ve samimiyetine mukabil Heyet-i Temsiliye ne dahile ve ne harice karşı hiçbir vakit hâkim vaziyeti almayacak, bilakis müttehiden kabul buyrulan nikat-ı nazar dairesinde, hükümetin nüfûz ve kuvvetini tahkim ve takviyeyi, vatan ve milletin selâmeti için vazife addedecektir. Bu hususta kat’iyen şüphe ve tereddüt buyrulmamasını arz ve ricâ ederiz. Bilhassa zât-ı devletlerinin, nizamnamemizin sekizinci maddesi mûcibince doğrudan doğruya Heyet-i Temsiliye’miz azası sıfatıyla Kabine’de murahhas bulunmaları, tarafeynin icrâât ve mukarrerâtında temîn-i mutabakatı kâfil olacağı cihetle bâis-i memnuniyettir.

Artık Kabine ile teşkilât-ı milliyemiz arasında, her noktada mutabakat ve itilâf-ı enzar hâsıl olduğu tahakkuk eylediğine nazaran bi’t-tabi muhhaberât hususunda vaz’olunan takyidatın ref’ edileceği tabiidir. Ancak Heyet-i Temsiliye, bütün Anadolu ve Rumeli’deki teşkilât merakiziyle muhafaza-i irtibat mecburiyetinde olduğundan, servis tarzında vuku bulmakta olan muhhaberât-ı telgrafiyemizin kemâkân devamına müsaade buyrulmasını hassaten istirham ederiz. Burada şunu da arz edelim ki hükümet evâmirini tebliğe başladığı dakikada hiçbir tarafta bir gûnâ hâile tesâdüf etmemek ve bu suretle zerre kadar nüfûzu kesredilmemek lâzimeden bulunmakla bu hususun temîni için Heyet-i Temsiliye tarafından icap edenlere lüzumu gibi tebligatta bulunulabilmek maksadıyla kırk sekiz saat kadar zaman bırakılmasını ricâ ederiz. Heyet-i Temsiliye tarafından yapılacak tebligata esas olmak, millete emniyet bahşetmek üzere neşrini ricâ eylediğimiz Kabine Beyannamesi’nin mahrem olarak kable’n-neşr bir suretinin heyetimize lütuf buyrulmasını hassaten istirham ederiz. Çünkü bu beyannamede bir kelime, milletçe su-i tefehhümatın idâmesini mûcib olabileceğini ve Heyet-i Temsiliye’yi de millete karşı pek müşkil bir vaziyette bırakabileceğini kemâl-i samimiyetle arz eyleriz.

Heyet-i Temsiliye tarafından zât-ı şâhâneye takdim olunacak bir arîza-i şükraniye ile millete yapılacak tebligat suretini kable’l-irca zât-ı devletlerine şimdi arz edeceğiz ve bunların muhteviyâtına dair Kabine’nin vuku bulacak mütâlaatı, hürmetle nazar-ı dikkate alınacaktır.
Yeni İntihab-ı Mebusan Kanunu hakkındaki mütâlaamızı ba’dehu arz etmek üzere, kanun-ı mezkûrun ne nokta-i nazardan yapılmış olduğunu lütfen işar buyurmanızı ricâ ederiz.

5 — Esâsâtta itilâf-ı tâm hâsıl olduktan sonra zât-ı devletleriyle rüfeka-yı kirâmınızın samimiyetlerine şüphe edilemeyeceğinden teferruat hakkında kendiliğinden mutabakat-ı efkârın husûl-pezîr olacağı tabiidir. Âcizleri ve bütün rüfeka-yı mesâimin en büyük hürmet ve samimiyetlerimizle zât-ı devletinizin ve dahil bulunduğunuz Kabine’nin mazhar-ı muvaffakıyât olmasına ve bu sayede istihlâs-ı vatana ma’tûf gayenin bir an evvel tecelli etmesine bütün mevcudiyetimizle çalışacağımıza emniyet buyurmanızı arz ve burada hazır olan bi’l-cümle rüfekamın selâm ve hürmetlerini takdim ederim.

Cemal Paşa, bu telgrafımıza o gece cevap verdi. Bunda “beyannamenin tesrî’-i neşrine zaruret hâsıl olduğunu ve fakat nikat-ı lâzimeye dikkat olunduğunu bildiriyordu” (Vesika: 135). Biz de aynı gecede, nezaket icabı olmak üzere cevap verdik (Vesika: 136).

Fakat Efendiler, Hükümet Beyannamesi’ni kable’n-neşr bize göstermek istemediği anlaşılınca, biz de millete olan beyannamemizi, bilâ-istişare neşrettik ve Pâdişâh’a olan telgrafı da aynı suretle çektik.

Efendiler, 7 Teşrinievvel 335 tarihli olan beyannamemiz, milleti, takip olunan yolda isabet ve muvaffakiyet olduğu ve muhafaza-i vahdetle, bugüne kadar olduğu gibi devam edilmesi hususunda bi’l-vesile tenvîr ve irşada ve kuvve-i maneviyeyi takviyeye medâr olmak maksatlarını ihtivâ etmekte idi (Vesika: 137)

Pâdişâh’a yazılan telgraf da millet namına teşekkürü tazammun ediyordu (Vesika 138 ve Vesika 139).

Efendiler, istitrâd kabîlinden küçük bir ma’lumât arz edeceğim. Heyetimiz, bütün memlekete müşterek arzu-yı millî icabını tatbik ettirmeye çalıştığı sırada, taht-ı işgalde bulunan İzmir’e de doğrudan doğruya tebligatta bulunuyordu. Ali Rıza Paşa Kabinesi’yle anlaşmakta olduğumuz 7 Teşrinievvel 35 tarihinde, İzmir’e de şu telgrafı veriyorduk:

Şimdiye kadar vâki olan tebligat ve iş’ârâtımızın vâsıl olup icâbatının yapılmakta olup olmadığının, vâsıl olmamış ise esbâb-ı mânianın sür’at-i iş’ârı mercudur.

İzmir’in ve İzmir Valisi’nin ne hal ve şerâit dahilinde bulunduğu, şüphesiz malûmumuz idi. Tebligatımızı alıp alamayacağı meşkûk olmakla beraber, tatbik edemeyeceği tabii idi. Fakat biz bütün memleket mukadderâtıyla meşgûl ve işgal tanımayan bir kuvvet merkezi olduğunu düşmanlarımıza da bildirmekte faide görüyorduk.$kitap$, 1688) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 18, $kitap$Kâzım Karabekir Paşa'nın benim hükûmet işlerine karışmam hakkındaki fikri$kitap$, $kitap$Efendiler, içinde bulunduğumuz günlere ait mesâil ve vakayie temas etmişken, burada küçük bir noktayı daha, izah etmeme müsaadenizi ricâ edeceğim.
8 Teşrinievvel 335 tarihli olup Kâzım Karabekir Paşa’dan gelen bir telgrafta, şöyle bir mütâlaa bast ü beyan olunuyordu:

“Heyet-i Temsiliye’den zât-ı samileriyle, Rauf Beyefendi’nin ve bu kıbâlde olan zevât-ı müessire-i âliyenin mebus olduktan sonra da bir vechile hükümete karışmayarak daima Meclis-i Millî’deki grubun başında nâfiz ve kabinenin şekl-i terkibi ve ricâlinin kıymet ve hüviyeti ne olursa olsun, daima Meclis-i Millî içinde nâfiz ve murakıp bulunmayı, en mühim bir hadise-i muvaffakiyet ve elzemü’t-tatbik bir karar addeylerim.”

“Bir emelin ve bir grubun en yüksek ve en muktedir tanınmış ricâli, kendi dairesinden çıkıp da hükümet işine karışınca, Meclis-i Millî daima zayıf kalmış ve müteaddit cereyânlar karşısında ya sürüklenmiş veyahut parçalanmıştır.”

“Vatan ve milletin felâh-ı tâmmı şiddetle mevzu-i bahis olan bu devrede, işbu ma’rûzâtım etrafında kat’î bir karar ile mücehhez bulunmamızı kemâl-i hürmetle istirham eylerim.”

Efendiler, fi’l-hakika, Erzurum’da bulunduğum zamanlarda, Kâzım Karabekir Paşa, vicâhen de bu mütâlaaya mümâsil mütâlaalar serd eylemişti. Benim de dermeyan ettiğim mütâlaat şu mealde idi: “Her şeyden evvel, memlekette, milletin mevcudiyet ve irâdesini tebârüz ettirmek ve bunu sarsılmaz bir tarzda, Meclis-i Millî’de temsil etmek lâzımdır. Bu da, memlekette millî bir mefkûre etrafında, kuvvetli bir teşkilât yapmak ve bu teşkilâta müstenid, Meclis’te bir grup, bulundurmakla mümkündür. En zî-nüfûz zevâtın gayesi bu olmalıdır. Halbuki, şimdiye kadar görüldüğüne nazaran, asıl olan bu cihete ehemmiyet verilmeksizin, az-çok kendinde liyakat görenler hemen hükümete geçmek hevesine, hırsına kapılıyorlar. Bu gibi insanların teşkil ettiği hükümetlerin mesnedleri, millî teşkilâta merbut, Meclis’te kavî bir grup olamayınca, yalnız saltanat ve hilâfet makamı kalıyor. Bu yüzden, millî meclisler, şeref ve kudret-i milliyeyi temsil edemiyor, arzu-yı millî tecelli edemiyor ve icâbatı tatbik olunamıyor. Binâenaleyh bizim için ilk ve en esaslı prensip, evvelâ, memlekette teşkilât-ı milliyeyi vücuda getirmek, sonra da bu teşkilâttan kuvvet alan bir grubun başında, Meclis’te çalışmak olmalıdır. Hükümet teşkiline veya teşekkül edecek herhangi bir hükümete dahil olmaya kalkışmakta faide yoktur. Çünkü bu mahiyette bir hükümet, vatana ve millete hiçbir esaslı hizmet ifa edemeden, der-akab düşmeye veyahut pâdişâha dayanarak Meclis’e karşı ve dolayısıyla millete karşı vaziyet almaya mecbur olacaktır ki birincisinde istikrarsızlık gibi büyük bir mahzur tevali edecek, ikincisinde de hâkimiyet-i milliyenin, bi’t-tedric ma’dûm hükmüne getirilmesine hizmet edilmiş olacaktır.” Nitekim meşmûl-i ıttılâınız olduğu ve fiilen de sübût bulduğu vechile, biz evvelâ memlekette teşkilât-ı milliye yaptık. Sonra Meclis’i topladık. Evvelâ meclis hükümeti yaptık. Ondan sonra da hükümet yaptık.

Bundan başka, münasebet düştükçe Kabine’ye girilmeyeceği ve yüksek makam ve memuriyetler kabul olunmayacağı hakkında ve esasen büyük ve millî gayeden başka hiçbir maksat takip etmediğimiz ve en büyük hisse-i faaliyetimizin, Kuvâ-yı Milliye’nin şimdiye kadar olduğu gibi bundan sonra da, tevzînine hasr-ı mesâi etmekten ibaret bulunduğuna dair millete karşı beyânât ve tebligatımız vuku bulmuştu. Kâzım Karabekir Paşa, telgrafnamesinde Erzurum’daki mütâlaatımı ve bu nokta-i nazardan olan tebligatımızı tahattur ettirerek, beyan-ı takdirat eyledikten sonra, “fakat, bu güzel azim ve kararın şimdiye kadar, bizde görünmüş tecârib ve netâyicine nazaran, daha şümûllü olmasını da hassaten arz ve mütâlaa eylerim” diyorlardı (Vesika: 140).

Efendiler, Kâzım Karabekir Paşa’nın bu mütâlaa ve teklifi, telgrafnamelerinin sonunda söyledikleri gibi vatan ve milletin halâsı mevzu-i bahis olduğu bir devirde ve benim izah ettiğim vechile henüz memlekette hiçbir teşkilât ve meclis yok iken ve Meclis toplandığı zaman da Meclis’te böyle bir teşkilâta ve kudret-i milliyeye güvenir mefkûre sahibi bir grup isbât-ı mevcudiyet edememişken, her ne suretle olursa olsun hükümet teşkiline veya teşekkül edecek hükümete dahil olmaya heves etmek elbette doğru olamazdı. Bu tarz-ı harekete, memleket ve millet menâfiine hizmet emelinden ziyade, şahsî hırs ve menfaat veya hiç olmazsa cehâlet atfetmekte, itikadımca asla isabetsizlik olmaz.

Ancak, Efendiler, Karabekir Paşa’nın dediği gibi Kabine’nin şekl-i terkibi ve ricâlinin kıymet ve hüviyeti ne olursa olsun, meclis’te taazzuv etmiş siyasî bir grubun en müessir âza-yı âliyesinin, daima Meclis içinde nâfiz ve murâkıb kalması, en mühim bir hadise-i muvaffakiyet ve elzemü’t-tatbik bir karar addolunamaz.

Cidden hâkimiyet-i milliye esası üzerinde tedvîr olunan medenî devletlerde, kabul edilmiş ve fiilen câri bulunan esas, milletin âmâl-i umumiyesini azamî temsil eden ve bu âmâlin taalluk ettiği menâfi ve icâbatı, en yüksek kudretle ve salâhiyetle yapabilecek zümre-i siyasiyenin, umûr-ı devletin idâresini deruhde etmesi ve bunu en yüksek liderinin dûş-i mes’ûliyetine tevdî etmesi prensibinden ibarettir.

Zaten bu şerâiti ihrâz edemeyen bir hükümet ifa-yı vazife edemez. Hükümet’in, kuvvetli grup âzası meyânından ve fakat birinci derecede olmayanlarından zayıf bir hükümet yapmak ve onu fırkanın birinci liderlerinin talimat ve nasâyihiyle yürütmeye kalkışmak fikri, bi’t-tabi doğru değildir. Bunun fecî netâyici bilhassa Osmanlı Devleti’nin son günlerinde görülmüştür.

İttihat ve Terakki rüesâsının elinde bâziçe olan sadrazamlardan ve onların hükümetlerinden, millete gelen zararlar sayılamayacak kadar çok değil midir?

Meclis’te hâkim olan fırkanın, hükümet teşkilini, muhâlif ve ekalliyette bulunan bir fırkaya terk etmesi ise asla mevzu-i bahis olamaz.
Kaideten ve usûlen milletin ekseriyetini temsil eden ve gaye-i mahsusası bâriz olan fırka, hükümeti teşkil mes’ûliyetini üzerine alır ve kendi gaye ve prensiplerini memlekette tatbik eder.

Zaten cümlenin malûmu olan ve o yolda hareket edilmekte bulunan bir hakikati, burada tavzîhten maksadım vatanperverlik, ulüvv-i ahlâk, insan-ı kâmillik ve buna mümâsil birtakım evsâf-ı güzide icabı gibi gösterilmek istenilen safsatalara karşı milletin ve nesl-i âtinin nazar-ı dikkat ve intıbâhını celp etmektir. Bu mütâlaatıma vesile teşkil etmiş olan Kâzım Karabekir Paşa’nın da bu noktada, umumiyetle benimle hem-fikir ve hem-mütâlaa bulunduğuna asla şüphem yoktur. Çünkü Kâzım Karabekir Paşa’nın maksûdu elbette yalnız benim veya Heyet-i Temsiliye’de bulunan bazı arkadaşların hükümet yapmamasını veyahut hükümete girmemesini istihdâf etmek değildi. Kâzım Karabekir Paşa, bu meseleye ait telgrafnamesinde, Rauf Bey’in ve benim ismimi zikrederken “bu kıbâlde olan zevât-ı müessire-i âliye” demiş olduğuna ve kendisini aynı kıbâlde gördüğü tabii bulunduğuna göre, şüphesiz, kendileri de prensiplerinden hariç kalmamak bedîhî idi. Halbuki Kâzım Karabekir Paşa, hatıramda yanılmıyorsam mebus olarak Meclis’te çalıştığı sırada, bir vaziyetin icabı olarak yeni bir heyet-i hükümet teşkili mevzu-i bahis oldu. Ben, bu hususta müdâvele-i efkâr eylemek üzere Fethi Bey, Fevzi Paşa, Fuat Paşa, Kâzım Paşa, Ali Bey, Celâl Bey, İhsan Bey ve Heyeti Vekile arkadaşları ve sâir on, on beş arkadaşı ve bu meyânda Kâzım Karabekir Paşa’yı Çankaya’da nezdime davet etmiştim. Kâzım Karabekir Paşa, nezdime gelmeden evvel, o tarihte Fırka Kâtib-i Umumîsi bulunan Recep Bey’in Meclis’te yanına giderek, kendisini davet ettiğimi ve agleb-i ihtimal hükümet riyâsetini teklif edeceğimi söyledikten sonra şimdiden kendisinin vaziyet hakkında tenevvürüne yardım edecek ma’lumât varsa bildirmesini söylemiştir.

Kâzım Karabekir Paşa'nın şahsen hükûmet işlerine karışması hakkındaki fikri

Kâzım Paşa’nın, Çankaya’da, ictimâ ve müzakere esnasındaki vaz’ı da hazırûn tarafından mânidar görülmekten hâli kalmadı. Kâzım Karabekir Paşa, esnâ-yı müzakerede “bu suretle de millete hizmetten çekinmediğini” pek haklı ve münasip olarak dermeyan etmişti. Cereyân-ı müzakere bir noktaya saplandı:

Hükümet reisi Fethi Bey mi, Karabekir Paşa mı olsun? Bu nokta üzerinde müdâvele-i efkâr edilirken, Kâzım Karabekir Paşa, bana 8 Teşrinievvel 335 tarihinde tavsiye ettiği vechile “kabinenin şekl-i terkibi ve ricâlinin kıymet ve hüviyeti ne olursa olsun, daima Meclis-i Millî içinde, nâfiz ve murâkıb kalmayı elzemü’t-tatbik bir karar addettiğini” beyan etmedi. Bilakis vaziyeti, hükümet teşkiline salâhiyettar kılınmasını arzu eder mahiyette görülüyordu. Halbuki, henüz vatan ve milletin felâh-ı tâmmının mevzu-i bahis olduğu devrin müthiş ve karanlık bir safhasını daha yaşıyorduk.

Müzakereyi intâc etmedim, verdiğim bir teneffüs esnasında Fevzi Paşa Hazretlerini bahçeye götürdüm. Kendisinin, Fethi Bey ve Kâzım Karabekir Paşalardan birini hükümet reisliğine intihapta hakem olmasını ricâ ettim. Fakat ikisini aynı zamanda çağırıp “meselenin, şahsî ve basit bir mesele olmadığını ve mes’ûliyetin vatanî ve büyük olduğunu izahtan sonra açıktan açığa, kendilerine hangisinin daha iyi yapabileceklerini vicdanlarına mürâcaat ederek bizzat söylemeleri talebinde bulunacaktı.”

Tekrar toplandık. Hükümeti ya Fethi Bey veyahut Karabekir Paşa teşkil edecektir. Netice-i müzâkerâttan bunu anlıyorum. Meselenin hallinde Fevzi Paşa Hazretlerini hakem yapalım dedim. Kabul olundu. Müşir Paşa, Fethi Bey’i ve Karabekir Paşa’yı aldı. Bahçeye çıktılar. İzah ettiğim gibi hareket olunmuş. Fethi Bey, ben, daha iyi yaparım demiş. Müşir Paşa da bu kanaatte bulunmuş ve Fethi Bey intihâb edilmiştir. Bu suretle Karabekir Paşa’nın hükümet teşkiline memur edilmesine delâlet fırsatı zâil olmuş bulundu.

Padişah bendeliğile ihraz olunan iktidar makamı iktidarsızlığın numunesidir

Efendiler, Ali Rıza Paşa Kabinesi’yle başladığımız temas noktasına gelelim:

Arz etmiştim ki hükümet bize beyannamesini, neşrinden evvel vermediği için, biz de millete olan beyannamemizi, hükümetin mütâlaasını almaya lüzum görmeden neşretmiştik.

Bunun üzerine hükümet, Cemal Paşa vasıtasıyla daha dört maddenin vesâit-i muhtelife ile ta’mîmini lüzumlu görmekte olduğunu, 9 Teşrinievvel’de bildirdi. Bu maddeler şunlardı:

İttihatçılıkla münasebet bulunmadığı,

Devlet-i Osmaniye’nin Harb-i Umumî’ye karışması doğru olmadığı ve müsebbibleri aleyhinde tayin-i esâmi suretiyle bazı neşriyat icrası ve haklarında takibat ve mücâzât-ı kanuniyenin tertibi,

Harp esnasında yapılan her nev’î cinayat fâillerinin ceza-yı kanunîden kurtulmayacakları,

İntihabatın serbest cereyân edeceği.

Cemal Paşa, bu maddeleri saydıktan sonra, bunların tavzîh ve ta’mîmi, dahilen ve haricen birtakım su-i telâkkiyâtın önüne geçeceğinden bahisle, memleketin menâfi-i âliyesi icabı olarak suret-i mahsusada hüsn-i telâkkisini ricâ ediyordu (Vesika: 141).

Efendiler, Ali Rıza Paşa Kabinesi’nin ne kadar zayıf ve nahîf düşündüğünü ve hakikati görmekteki kasr-ı basarını anlamak için bu maddeler adeta bir miyardır. Devletin içine düştüğü girîve-i izmihlâlin umk u dehşetini görmekten âciz olan zavallılar, bi’t-tabi ciddî ve hakikî çareyi görmemek için gözlerini yumarlar. Çünkü o ciddî ve hakikî çare, kendilerini daha çok tedhîş eder.

Akıl ve ferasetlerindeki mahdudiyet, tab’ ve ahlâklarındaki zaaf ve tereddi icabı böyledir.

Çoktan bende olduğuna şüphe kalmamış olması lâzım gelen, pâdişâh ve halifenin, bendeliğiyle ihrâz olunabilecek makam-ı iktidarın, iktidarsızlığa numune olması tabii değil miydi?

Ferit Paşa’yı istihlâf eden, Ali Rıza Paşa ve evvelki kabineden müdevver ve yeni rüfeka-yı mesâisi, Ferit Paşa’nın bıraktığı noktadan başlayarak, onun intâca muvaffak olamadığı âmâl-i ağyârı takip ve intâca çalışmaktan başka zaten ne yapabilecekti?

Bu, bizce, vâzıhan ma’lûm idi. Fakat tahmin ve takdir buyrulacak birçok esbâb ve mülâhazata binâen, hâzım ve sabûr davranmaktan başka çare-i muvaffakiyet yok idi.

Efendiler, itilâf eylemiş görünmeyi muvâfık mütâlaa ettiğimiz bu yeni kabine ile bizim nokta-i nazarlarımızda mevcut ihtilâfın inkişaf eden mebadisini görmek için bu dört maddeye ait mütâlaamızı ihtivâ eden cevâbımızı, Büyük Millet Meclisi zabıtnamelerinin ilk günlerine ait sahifelerinde lütfen bir defa daha gözden geçirirsiniz (Vesika: 142).

Efendiler, bugünlerde İstanbul’daki matbûat mensubîni bir cemiyet teşkil etmişler ve Tasvir-i Efkâr, Vakit, Akşam, Türk Dünyası ve İstiklâl gazeteleri namına, 9 Teşrinievvel’de bazı sualler soruyorlar ve neşriyata esas olacak nokta-i nazarlar talep ediyorlardı. Bunlara, icap eden hususât ve ma’lumât bildirildi (Vesika: 143).

Damat Şerif Paşa milleti zehirliyor

Bu matbûat heyetinin reisi olan Velid Bey’in de kendi gazetesi namına şâyân-ı dikkat sualleri ihtivâ eden bir telgrafı vardı. Ona da yaverim vasıtasıyla cevap verdirdim (Vesika: 144). Bunları vesâik meyânında mütâlaa buyuracaksınız.

Efendiler, yeni Heyet-i Vükelâ’ya dahil ve Heyet-i Temsiliye’ miz murahhası sıfatını hâiz bulunan Cemal Paşa ile vuku bulan ve bulmakta olan muhhaberâtımız, heyet-i aliyyenize, Dahiliye Nezareti makamını işgal etmiş bulunan, Damat Mehmet Şerif Paşa’dan bahsetmeyi geciktirdi.

Biz, yeni kabine ile itilâf zemini ararken Şerif Paşa, çoktan milleti tesmîme başlamış bulunuyordu.

Nezarete geçtiğini ilk tebliğ eden 2 Teşrinievvel tarihli ta’mîmi muhteviyâtı, tahattur buyurulursa, orada şu cümlelere tesâdüf edilir:

“Efrâd-ı milletin bir vifak ve ittihâd-ı tâm halinde olması, devletin menâfi-i hakikiyesi icâbatından bulunduğu halde, bir müddettir dahilî memlekette, âsâr-ı nifak ve şikak rû-nüma olması, müşkilâtın bir kat’ daha tezâyüdünü müstelzim olmak itibarıyla pek ziyade şâyân-ı teessüftür.”

“... Muvaffakiyet... Hükümetin telkinatına mutavaatla, menâfi-i memlekete muzır harekâttan mücânebet edilmekle hâsıl olacağından, hemen merkez ve mülhakata bu dairede icra-yı vesâyâ ediniz” (Vesika: 145).

Efendiler; Damat Ferit Paşa’dan daha akıllı olduğu rivayet edilen Damat Şerif Paşa, pek acemice işe başlamış oluyor. O tarihlerde İstanbul’da bizi dağî, bağî “sempl solda -simple soldat” telâkki eden bazı romancılar gibi, Damat Paşa da bizi kendi akl-ı ebleh-firîbânesince gafil ve gayr-i müdekkik farz ediyordu galiba!..

Halbuki biz der-akab, Nâzır Paşa’nın maksad-ı denâetini anlamış ve daha müteyakkız bir vaziyet almış bulunuyorduk. Şerif Paşa, bizim ef’âl ve harekâtımızı ve Ferit Paşa Kabinesi’ni ıskat zımnında milletçe tatbik olunan icrââtı memlekette âsâr-ı nifak ve şikak olarak tavsif ve pek ziyade teessüf ediyor.

Hükümetin telkinatına mutavaat ve muzır harekâttan mücâ nebet telkinini hemen bütün memlekete neşir için istical ediyor.

Bir de Efendiler, hükümetin Dahiliye Nazırı Mehmet Şerif imzasıyla intişar eden beyannamesinin birkaç noktasına hep beraber göz gezdirelim (Vesika: 146):

“Heyet-i vükelâ-yı hâzıra mütecânistir.” Çok doğrudur. Bu cihet kemâliyle tavazzuh edecektir.

“Hutût-ı esasiyede müttehidü’l-efkârdır. Hiçbir fırkaya mensup değildir. Muhtelif siyasî grupların hiçbirine dahi temâyül etmiyor. Hepsinden muâvenet-i maneviyeye intizârda bulunuyor.”

Bu cümlelerden çıkan mâna sarîhtir. Hükümet, teşkilât-ı milliye ve onu idâre eden Heyet-i Temsiliye ile beraber değildir. Hatta, temâyülü dahi yoktur, İtilaf ve Hürriyet Fırkası’ndan, Muhipler Cemiyeti’nden, Kızıl Hançercilerden, Nigehbâncılardan, ilâ ahirihi... mevcut olan cemiyetlerden ne kadar muâvenete intizâr ediyorsa bizden de ancak o kadar... Cemal Paşa vasıtasıyla bizi işgal ve iğfale ma’tûf telgraflar muhteviyâtı hep yalandır.
Sonra Efendiler, şu cümleyi okuyalım: “Mukadderât-ı memleketin, vükelâ-yı millet vesatetiyle tayini ehass-ı âmâlimizdir.”

Bundan çıkan mâna da şudur: Sivas’ta birkaç kişi toplanmış, millet namına idâre-i kelâm ediyor, mukadderât-ı milletle alâkadar oluyor. Heyet-i Temsiliye diye bir de unvan takınarak millet ve memleketin –vazifeleri olmadığı halde– işlerine karışıyorlar. Bunların sözünü dinlemeyiniz. Çünkü bunlar vükelâ-yı millet değildir!

Hükümet, bu beyannamede, şu suretle sulh hakkındaki nokta-i nazarını da izah ediyor: “Wilson prensiplerinden bi-hakkın istifade olunarak, Devlet-i Osmaniye’nin müttehid ve pâdişâhının etrafında müctemi bir devlet-i müstakille olarak temîn-i bekası için hiçbir teşebbüsten geri durulmayacaktır.”

Yeni kabine, bu nokta-i nazarlarında muvaffak olacaklarına dâir şu kuvve-i teyidiyeyi gösteriyor: “Zaten düvel-i muazzamanın hissiyât-ı nasfetkârâneleri ve hakikaten gittikçe tavazzuh etmekte olan Avrupa ve Amerika efkâr-ı âmmesinin itidâlperverliği de bu bâbda emniyet-bahş olmaktadır.”

Efendiler, bütün bu fikirler Ferit Paşa Kabinesi’nin pâdişâh lisanıyla neşrettiği beyanname muhteviyâtının harfi harfine aynı değil midir?
Bu tarz beyannameler neşrinden maksat, milleti iğfal ve meskenete ircâ’ değil midir?

Hangi nasfetten bahis olunuyor? Hangi itidâlperverlikten dem vuruluyor? Bunların asılları var mıydı? Memleketin merkezinden itibaren her yerdeki tezâhürât-ı ecnebiye hakikatte bunun aksini isbât edecek delâil-i fiiliye ve bâhire değil miydi?

Hakikatte Wilson prensipleriyle beraber, sahneden çekilmiş ve aksâm-ı memâlik-i Osmaniye’nin Suriye’de, Filistin’de, Irak’ta, İzmir’de, Adana’da ve her yerde işgaline seyirci bulunmuyor muydu?

Bu kadar, kat’î âsâr-ı izmihlâl muvacehesinde aklı, feraseti, vicdanı olan adamların kendilerini aldatmalarına ihtimal verilir mi? Bu gibi adamlar fi’l-hakika, kendilerini aldatacak kadar ebleh olurlarsa onların mukadderât-ı memleketi idâre etmelerine aklı eren, hakikati, fecaati görenler tahammül edebilir mi? Eğer bu adamlar hakikati biliyorlar ve kendilerini aldatmıyorlarsa milleti iğfal ederek koyun sürüsü halinde düşmanın pençesine tevdî etmeye canla, başla çalışmalarına ne mâna verilebilir?

Bu cihetlerin mütâlaasıyla verilecek hükmü efkâr-ı umumiyeye bırakırım.

Yegâne kabahatimiz

Efendiler, hükümetin beyannamesinin manasızlığına ve ihtivâ ettiği efkârın sakametine rağmen, biz Heyet-i Temsiliye namına aynı tarihte, 7 Teşrinievvel günü, yeni kabineye müzaherete karar veriyor, hükümet-i cedîd e ile âmâl-i milliye arasında itilâf-ı tâm husûl bulduğunu millete tebşîr ediyoruz ve her tarafta umûr-ı hükümete asla müdahale edilmemesini temîn ve hükümet kuvvet ve icrââtını tahkim edecek tedâbîr alıyoruz. Dahil ve hariçte, vahdet-i tamme olduğunu fiilen isbât edecek vaziyet alıyoruz. Hulâsa, memleketin temîn-i selâmetini saffet ve samimiyetle düşünenlerin, aklen ve vicdanen yapmaya mecbur oldukları –vârid-i hâtır olan– her şeyi yapmaya çalışıyoruz. Bir an evvel mebusların intihâbını temîn için teşvikatta ve tavsiyelerde bulunuyoruz. Yalnız bir şey yapmıyoruz. Teşkilât-ı milliyeyi lâğvetmiyoruz ve Heyet-i Temsiliye’yi fesheylemiyoruz. Yegâne kabahatimiz budur.

Damat Ferit Paşa’dan sonra, diğer bir damat paşanın etrafında, sadrazam diye, nâzır diye toplanmış birtakım sebük-mağzânı, alçak bir pâdişâhın denî fikirlerini suhûletle tatbikte serbest bırakmayacağımızı ihsâs ediyoruz.

Murahhasımız Cemal Paşa, bizim, Kabine hakkında hüsn-i zan ve itimâdımızı tahsil için her çareye başvurmaktan geri durmuyor. Ahmet İzzet Paşa’ya da Kabine’yi tezkiye ettirerek mevcudiyetimizin silinmesi lüzumuna dair nasâyih verdiriyordu.$kitap$, 1653) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 19, $kitap$Ahmet İzzet Paşa'nın nasihatnamesi$kitap$, $kitap$Fi’l-hakika, Ahmet İzzet Paşa’nın şifre dahilinde kalan imzasıyla, Harbiye Nâzırı Cemal Paşa’dan 7/8 Teşrinievvel 335 tarihli şöyle bir telgraf almıştık:

Yeni kabinede, ekseriyetle mevcut olan, kadîm ve samimî rüfekamı ziyaret ederek istîzâh-ı ahvâl ve teati-i efkâr etmiş idim. Muttali olduğum bazı ahvâl üzerine, menâfi-i hayatiye-i millet ve memleket endişesi ve beynimizde müesses olan revâbıt-ı muhâdenet ve uhuvvet-i askeriye ümniyesiyle, mütâlaat-ı âtiyeyi serde müsaraat ediyorum:

Birkaç aydan beri memleketin dûçâr olduğu tehlike-i istilâ ve izmihlâlin önüne geçilebilmek emrinde, şimdiye kadar kuvâ ve harekât-ı milliyenin tesirât-ı nâfiası, cümlece tasdik edilmektedir.

Yalnız, bu hizmetin netâyicini iktitaf etmek, bundan sonra hakîmâne ve kanunî bir idârenin tesisine vâbeste olduğu da, erbâb-ı nazarca müsellemdir. Artık hükümet ve millet, ikilikten ayrılarak bir vahdet-i kâmile şekli irâe etmesine, fikr-i âcizanemce, ihtiyac-ı acil ve mübrem vardır. Kabine’yi teşkil eden zevâtın hulûs-i niyet ve itidâl-i fikrinden, cümlenin emin olduğuna mutemidim. Hiçbir kabinenin devamı memuriyetine imkân bırakmayacak bir vaz’-ı hâl-i dahilînin, siyaset-i hariciye üzerine olabilecek tesirât-ı meş’ûmesi, muhtac-ı izah değildir. Bir an evvel mebusanın intihâbı ve Meclis’in cem’i için, hükümet-i seniyece tedâbîr-i seria ittihâz olunmaktadır. Muhafaza-i vatan emrindeki azim ve niyet-i civanmerdânelerinin, erkân-ı hükümetçe suret-i telâkkisi, bugünkü beyannameden istimbat olunacağından hulûs-i niyetle ittihâd-ı efkâr husûl bulacağına emniyetim berkemâldır.

Ancak, bu sabah nezd-i âcizâneme gelen vâkıf-ı ahvâl ve şâyân-ı emniyet bir zat, Kütahya ve Bilecik cihetlerinde, mugayir-i marzî bazı ahvâlin zuhûrundan bahseylemiştir. Bizi, fetret ve ihtilâfa sevk etmek için hariç ve dahilden birçok teşvikat ve tahrikat vuku bulacağı tahmin ve teslim edileceği tabiidir. Diğer taraftan, dün vükelâdan bir zatın irâe ettiği Kastamonu Vali Vekili’nden mevrûd bir telgrafname ile de, bazı memûrînin tayin ve tecziyesi gibi hususâtta hükümet-i merkeziyeye adeta emredilmek isteniliyor idi. Bu misillû hâlâtın, devleti bu derekeye getirmiş olan ve nezdinizde dahi rütbe-i merdudiyeti beyanname ve tahlîfnamelerde maa’l-mesar görülen, idâre-i sakîmeyi aynen taklîd demek olacağından bu misillû adamlara vesile-i hareket ve faaliyet verilmemesini, müsellem olan kiyaset ve fatanetinizden ümit ederim. Hulâsa, artık memlekette vahdetin temînini ve kavânîn-i esasiye dairesinde hükümetle rabıta tesisini kemâl-i hulûs ile tavsiye ve ricâya müsaraat ederim. (Ahmet İzzet).

Bu telgrafa, mümkün olduğu kadar hiçbir fikir ve hiss-i mahsus izhâr etmemeye çalışarak mülâyim ve hatta itminân-bahş bir cevap vermek, muvâfık mütâlaa edildi. Cevap budur:

C. — 7/8. 10.335

“Ahmet İzzet Paşa Hazretlerine”.

Mütâlaa-i samileri, lâyık olduğu ehemmiyetle nazar-ı dikkate alındı. Harekât-ı milliyenin tesirâtı hakkındaki hüsn-i telâkkiye teşekkür olunur. Bugüne kadar olduğu gibi, bundan sonra dahi, hidemât-ı vâkıâ-i milliyenin hakîmâne bir tarzda idâme edileceğine ve kanunî bir idârenin tamamî-i teessüsüne bütün mevcudiyetimizle çalışılacağına itimat buyrulmasını ricâ ve çünkü gaye-i mesâimizin bir devre-i kanuniye küşâdına ma’tûf bulunduğunu arz ederim. Elhamdülillah hükümet ile millet, nokta-i nazarlarında itilâf-ı tâm hâsıl eylemiş olduklarından fîmâba’d devam edeceğinden emin bulunduğumuz samimiyet-i mütekabile ve vahdet-i kâmile şeklini menâfi-i millet ve memleketi kâfil olacak surette irâe edecektir.

Harekât ve siyaset-i sakîmesi cümlenin malûmu olan Ferit Paşa Kabinesi’ne milletin mutavaat ve âmâl ve ef’âline müşâreket etmemesi, siyaset-i hariciyemiz üzerinde hiçbir tesir-i meş’ûm bırakmayıp bilakis Ferit Paşa Kabinesi’nin sebebiyet verdiği bi’l-cümle tesirât-ı menhûseyi bertaraf etmiş ve şâyân-ı şükr ü mahmidet olan bugünkü müsait vaziyet-i siyasiyemizi temîn eylemiştir.

Milletin itimâdına mazhar bugünkü kabine ile müttehid bulunmak, vaziyet-i dahiliyemizi, siyaset-i hariciye üzerinde en nâfi ve müessir bir âmil kılacağına şüphe yoktur. Hâdisât-ı fevkalâdede bazı yerlerde arzu hilâfında bazı vakayiin zuhûru gayr-i kabil-i ictinâb ahvâl-i zaruriye ve tabiiyedendir. Bilhassa Kütahya ve Bilecik ve Eskişehir gibi mevâkiin ve bu mevâkideki masum mağdur halkın tahtında bulunduğu tazyik ve tahkîr, lütfen ve nazar-ı insaf ile bir an düşünülürse bâis-i şikâyet görülen ahvâlin ne derece muhik olduğu ednâ mülâhaza ile sâbit olur. Buralardaki vaziyet-i elîme ve müessifenin de, bâis ve müsebbibi sâbık hükümetin tavr-ı miskinânesi olduğu düşünülünce hedef-i tâ’rîz ve tahtienin harekât-ı milliyeye tevcîhi haksızlık olur itikadındayım. Kastamonu Vali Vekili’nin manzûr-ı devletleri buyrulan telgrafnamesinden vekil-i mûmâileyhi de mazur görmenizi ricâ ederim. Çünkü bu tarz-ı mürâcaat yalnız Kastamonu’dan değil, daha bazı yerlerden de vâki olmuş ve yeni kabinenin mütereddid gibi görünen tavr-ı ibtidâîsi bir iki gün daha devam etseydi, bu nev’î mürâcaatlar memleketin her köşesinden yağacaktı. Fîmâba’d, bu gibi hâlâta kat’iyen meydan verilmemesi için icap eden her türlü tedâbîr alınacak ve tesirât icrâ edilecektir ve tavsiye-i fahîmâneleri vechile vahdet-i tâmmenin temîni ve kavânîn-i esasiye dairesinde hükümetle rabıta-i samimiyenin tesisi için kemâl-i hulûs ile sarf-ı mesâi edilecektir. Hürmet ve ta’zîm ile ellerinizden öperim efendim.

Ali Rıza Paşa cumhuriyet yapılacağını keşfediyor

Efendiler, Ahmet İzzet Paşa’nın yazdığı nasihatname ve verdiğimiz cevâbın mütâlaası bir hatıramı ihyâ etti. Nazar-ı millette ve tarihte mazbût kalması için onu da söylemiş olayım:

Ali Rıza Paşa, bir gün Ahmet İzzet Paşa’yı ziyaret eder. Esnâ-yı sohbette aleyhimde birtakım tefevvühâtta bulunur ve bu tefevvühâta mühim bir keşfini de ilâve eder: “Cumhuriyet yapacaklar, cumhuriyet!” diye bağırır. Doğrusunu isterseniz Efendiler, Makedonya’da Osmanlı İmparatorluğu’nun Garp Orduları Başkumandanı Ali Rıza Paşa’nın aslanlardan mürekkeb, koskoca Türk ordularını, mahv ü perişan ettirdikten ve kıymetli Makedonya topraklarını, düşmanlara terk ve teberru ettikten sonra; devletin en müşkil anında, Vahideddin’in hâdim-ı âmâli olmak için, icap eden evsâfı iktisâb eylemiş olduğuna ve bu meşhur ordular başkumandanının, bu defa kendine en mâhir muâvin olarak, eski erkân-ı harbiye reisini, Harbiye Nezareti’ne getirmeyi düşüneceğine tabii nazarıyla bakılabilirdi. Fakat teşebbüsât-ı milliyenin, cumhuriyeti istihdâf ettiğini, bu kadar sür’at ve sühûletle ihtisâs ve idrâk eyliyeceğine takdirhan olmamak mümkün değildir.

Efendiler, bana bu ma’lumâtı veren, hikâyeyi bizzat İzzet Paşa’nın ağzından işiten, çok muhterem ve içimizde hazır bir arkadaştır.

Salih Paşa Heyet-i Temsiliye ile temas için geliyor

Efendiler, Cemal Paşa 9 Teşrinievvel tarihli bir şifre ile, Heyet-i Temsiliye ile yakından temas etmek üzere, Bahriye Nâzırı Salih Paşa’nın hareketinin tensîb edilmekte olduğunu bildirdi. Fakat Salih Paşa, biraz rahatsız olduğu için mahall-i mülâkatın mümkün mertebe yakın olması ve İstanbul’dan bahren hareketinin münasip teemmül edildiği tasrih edildikten sonra Heyet-i Temsiliye’den kimlerle ve nerede mülâkatları tasavvur olunduğunu sordu.

10 Teşrinievvel’de verdiğimiz cevapta, mahall-i mülâkat olarak Amasya’yı tespit ettik. Görüşmek üzere, Heyet-i Temsiliye’den benimle beraber Rauf ve Bekir Sami Beyler gidecekti. Bunu da bildirdik. Salih Paşa’nın İstanbul’dan hangi gün hareket edeceğinin ve Amasya’ya hangi gün vâsıl olabileceğinin vakt ü zamanıyla iş’ârını ricâ ettik.

Efendiler, memleketin her tarafında, teşkilât-ı milliyenin tevsi ve tarsîni faaliyetine devam ediyorduk. Aynı zamanda mebusan intihâbını temîn ve tesrî’e çalışıyor ve bu husustaki nokta-i nazarlarımızı da icap edenlere iblâğ ediyor ve bazı zevâtı tavsiye dahi ediyorduk. Ancak Cemiyet namına namzet vaz’ etmemeyi prensip kabul etmekle beraber, mebus olmak teşebbüsünde bulunanların, Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti esaslarını ve mukarrerâtını hüsn-i kabul etmiş zevâttan olmasını pek ziyade arzu ediyor ve bu gibi zevâtın, kendiliklerinden Cemiyet namına namzetliklerini vaz’ etmeleri lüzumunu da ilân ediyorduk.

11 Teşrinievvel 335 tarihinde, bu arz ettiğim hususâta dair yeniden bazı emirler verdik (Vesika: 147, 148, 149).

Âmâl-i milliyeye hâdim memurlar birer suretle nakil ve tahvil olunmak, âmâl-i milliyeye muhalefetlerinden dolayı, millet tarafından kovulan memurların sıfat-ı memuriyetlerini muhafazada devam olunmak yüzünden bazı yerlerden, yeni kabine ile mana-yı itilâfımız anlaşılamadığı tarzında tâ’rîzler gelmeye başladı.

Bu hususu, 11 Teşrinievvel’de Cemal Paşa’ya yazarak, Kabine’nin nazar-ı dikkatini celp etmek istedik.

Askerî Nigehbân Cemiyeti

Bir de Efendiler, malûmunuzdur ki İstanbul’da Askerî Nigehbân Cemiyeti diye bir heyet-i fesadiye türemişti. Bu heyetin o zamanki ma’lumâta nazaran re’s-i kârında bulunanlar, Kiraz Hamdi Paşa, hırsızlıktan dolayı matrûd, Erkân-ı Harp Miralayı Refik Bey, sâbık Halâskâr grubundan Binbaşı Kemal Bey, Bandırma Sâbık Sevkiyat Reisi Topçu Binbaşılarından Hakkı Efendi ve henüz bu cemiyetle kat’-ı rabıta edip etmediği ma’lûm olmayan matrûd Erkân-ı Harp Binbaşılarından Nevres Bey gibi seyyiâtları yüzünden ordudan tard olunmuş veya tekaüde sevk edilmiş kesân ile ahlâksızlıklarıyla tanınmış mahdudü’l-mikdar eşhâstan ibaret bulunmakta idi.

İşte bu cemiyet İkdam gazetesinin 23 Eylül 335 tarih ve 8.123 numaralı nüshasında bir muhtıra neşretmişti. Bu cemiyet, bu muhtırasıyla kendilerine vatan ve milletin nigehbânı süsünü vermek istiyordu. Cevat Paşa’nın Harbiye Nezareti zamanında, bu cemiyet hakkında takibata başlanılmıştı. Tebeddülâttan dolayı arkası kesildi.

Bu cemiyetin mevcudiyeti ve faaliyeti ordu mensuplarının asabiyetini tahrik ediyordu. Heyet-i Temsiliye’ye mürâcaatlar başlamıştı.

12 Teşrinievvel 1919 tarihinde, Harbiye Nâzırı Cemal Paşa’dan, kendi muvaffakiyeti nokta-i nazarından, bu menba-ı fesadın kökünden sökülüp atılmasını ve mensuplarının şedîden tecziyelerini ve icrââtın orduya ta’mîmini ricâ ettim (Vesika: 150).

Cemal Paşa’dan 14 Teşrinievvel’de aldığım “bu, kat’î, mukarrerdir” (Vesika: 151) kısa ve kat’î telgrafını 15 Teşrinievvel’de bütün orduya suret-i hususiyede iblâğ ettim (Vesika: 152).

Fakat Cemal Paşa’nın bu kat’î kararının hiçbir vakit tatbik olunduğunu hatırlayamıyorum.

İşgali şayan-ı tatbih bulmayan bir siyaset

Efendiler, tahattur buyurursunuz İngilizler, Merzifon ve müteakiben Samsun’u tahliye eylemişlerdi. Bu münasebetle ve Ferit Paşa Kabinesi’nin sukutu üzerine Sivas ahalisi fener alayı yaptı, tezâhürâtta bulundu. Birtakım nutuklar verildi. Bu sırada halk da “Kahrolsun işgal” diye bağırdılar. Sivas’ta münteşir İrâde-i Milliye gazetesi, bu hadiseyi olduğu gibi yazdı. Dahiliye Nâzırı Damat Şerif Paşa, bu gazetenin istihbâratına atfen, Sivas vilâyetine yaptığı bir tebliğde “kahrolsun işgal” tarzındaki yazılar, hükümetin hâl-i hazır siyasetine gayr-i muvâfıktır; diyordu.

Bu ne demektir Efendiler? Hükümet, işgali şâyân-ı takbîh bulmayan bir siyaset mi takip ediyordu? Yoksa kahrolsun işgal dedikçe, memleketi daha ziyade işgale mi sebebiyet verilecekti? İşgal ve tecavüz karşısında milletin muhafaza-i sükût ve sükûnet etmesi, işgalden mütehassis olmuş görünmemesi mi muvâfık-ı akıl ve siyaset idi?

Böyle sakîm ve hayvanca bir düşünce, izmihlâl ve inkıraz uçurumuna kadar tekmelenmiş bir devleti kurtarabilecek siyasete esas olabilir miydi?

İşte bu münasebetle, 13 Teşrinievvel 335’te Harbiye Nâzırı Cemal Paşa’ya yazdığım bir telgrafta: “Vatanın kısmen tahliyesini idrâk eyleyen milletin, bu tarzda, hatta daha bâriz bir surette, izhâr-ı hissiyât etmesini pek muvâfık ve makul gördüğümüzü” ve “milletin hissiyât-ı hakikiyesine müsteniden hükümetin bu haksız işgalleri, lisan-ı resmî-i siyasî ile red ve mütareke ahkâmına mugayir, bugüne kadar vuku bulmuş müdahalatı protesto ve tamirlerini talep eyliyeceğine intizâr eylemekteyiz” dedikten sonra, “bu vesile ile hükümetin takip ettiği siyasette, Heyet-i Temsiliye’ce “henüz ma’lûm olmamış cihetler varsa tenvîrini” ricâ ettim (Vesika: 153).

Murahhasımız ve Harbiye Nâzırı Cemal Paşa’nın cevâbı çok enteresandır (Vesika: 154). 18 Teşrinievvel 335 tarihli olan bu cevapta, şu cümlelerin ihtivâ eyledikleri maânî, şâyân-ı dikkattir: “Âmâl-i milliye dairesinde tedvîr-i umûr mes’ûliyetini tahammül eden hükümet-i merkeziye, harekât ve icrââtında icâbât-ı siyasiyeyi kollamak, ecânibe karşı daha mihmân-nüvâzâne ve mülâyimâne hareket eylemek ıztırârında”dır.

Süngülerini milletin kalbine saplayan yabancıları misafir sayan bir harbiye nâzırı

Efendiler, Rıza Paşa Kabinesi ve o kabinede Harbiye Nâzırı olan zat; aziz vatanımızı işgal eden, süngülerini milletin kalbgâhına saplayan ecânibi, misafir kabul ediyor ve onlara mihmân-nüvâzâne ve mülâyimane harekette ıztır görüyor! Bu ne mütâlaadır, bu ne kafadır? Âmâl-i milliye bu muydu?

Harbiye Nâzırı, “hususiyle teşebbüsât-ı milliye su-i tefsiratına -dair- faaliyetlerin henüz kuvvetten düşmediği şu zamanlarda işaret eylediğim ihtiyatkârlıkların nâbemahâll olmadığı tasdik buyurulur” itikadında olduğunu söyleyerek, teşebbüsât-ı milliyenin îrâs-ı zarar eylemiş olduğunu ima ediyor ve bu yüzden hâsıl olan fenalığı tamir için tedbirlerinin nâbemahâll olmadığını bize de tasdik ettirmek mahâretini göstermeye çalışıyor.
Harbiye Nâzırı, telgrafnamesini şu cümle ile ikmâl ediyor: “İsbât-ı âsâr-ı rüşd eylemiş olan millet-i necîbenin hâiz-i itimâdı bulunan hükümet-i hâzıra, icrâât-ı vâkıâsından âzâde-ser kaldıkça, harice karşı daha fazla ismâ-ı kelâm eyleyebileceği bedîhîyatına karşı Heyet-i Muhtereme-i Temsiliye’den, icrâât-ı hükümeti daha ziyade mürevvickâr bulunmalarını ricâ ederim.”

Efendiler, Cemal Paşa, hakikaten mühim noktalara temas ediyor: Evvelâ, milletin isbât-ı rüşd ettiğini söyleyerek bizim, millet namına delâlet ve irşadımıza ihtiyaç olmadığını ima ediyor ve bununla, bizi millet indinde fuzulî birtakım müdahaleciler telâkki ediyor. Saniyen; bizim, hükümeti âzâde-ser bırakmadığımızı ve bu yüzden harice karşı ismâ-ı kelâma mâni teşkil eylediğimizi ifade ediyor.

Efendiler, millet-i necîbemizin, rüşdünü isbât eden âsâr; Erzurum, Sivas Kongreleri ve bu Kongrelerde ittihâz eylediği mukarrerât ve bu mukarrerâtın tatbikine çalışmak sayesinde vahdet ve tesanüd kesbetmeye başlanması ve Sivas Kongresi’ni yapanları imhâya kalkışan Ferit Paşa Kabinesi’ni ıskat gibi ef’âl ve harekât ve teyakkuzdu.

Bu kadarla iktifâ etmek, bütün bu harekât ve faaliyette olduğu gibi bundan sonra da millete rehberlikte bulunmak vazife-i vicdaniyesinden sarf-ı nazar ederek, hükümeti âzâde-ser bırakabilmek ancak bir şartla mümkün olabilirdi. O da, âzâde-ser olmaya liyakati tahakkuk edecek, Millet Meclisi’ne müstenid millî bir kabinenin mukadderât-ı memleket ve milleti bi-hakkın tekeffül ettiğine kanaat idi. Milletin, “kahrolsun işgal” âvâze-i şikâyetini boğmaya çalışan, bî-hiss ü idrâk insanlardan mürekkeb, hayvan ve terkibinde hain bulunan bir heyetin, eblehâne ve echelâne ve miskinâne hareketlerinin seyircisi kalmak, erbâb-ı akl ü iz’an ve hamiyetten talep olunabilir miydi?!.

Bir de Efendiler, Cemal Paşa: “Milletin hâiz-i itimâdı bulunan hükümet-i hâzıra” sözüyle pek büyük ve alenî bir yalan irtikâb ediyordu. Milletin hükümete itimâdı henüz tahakkuk etmemişti. Bu söz, ancak ve hiç olmazsa Millet Meclisi huzurunda Kabine itimat reyi aldıktan sonra telaffuz olunabilirdi. Halbuki henüz Millet Meclisi’nin azaları bile intihap olunmuş değildi.

Harbiye Nâzırı, bu sözü telâffuz ettiği dakikada, yalnız bir zatın hâiz-i itimâdı bulunuyorlardı. O zat da devlet riyâsetini telvis etmekte bulunan hain Vahideddin idi.

Heyet-i Temsiliye’nin, kendileriyle, itilâfa lüzum görmüş olması, millet namına ihrâzı itimat gibi telâkki etmek istiyor ve maksûdları bu idiyse, milletin kendilerine vasıta-i itimâdı olan bu heyeti aradan çıkarmaya çalışmaya ihtiyaç nedendi?

Millî teşkilat genişliyor ve kuvvetleniyor

Efendiler, Ferit Paşa Hükümeti’nin sukutu, memlekette bazı mütereddid görünen mahallerin de hissiyât ve maneviyatı üzerinde hüsn-i tesir yaptı. Her tarafta, rüesâ-yı memûrîn-i mülkiye ve askeriye başta olmak üzere, teşkilâta germî verildi.

Ali Fuat Paşa, garp vilâyetlerinin hemen kâffesiyle alâkadar oldu. Bizzat Eskişehir, Bilecik ve bi’l-âhire Bursa havalisinde dolaşmak ve icap edenlerle muhabere eylemek suretiyle çalışılıyordu.

Balıkesir’de bulunan Miralay Kâzım Bey, (Meclis Reisi Kâzım Paşa) o havalide millî teşkilât ve askerî tertibât ile alâkadâr ve meşgûl idi.

Bursa’da Miralay Bekir Sami Bey, 8 Teşrinievvel’de, Ferit Paşa’nın adamı olan valiyi İstanbul’a göndererek, Kongre mukarrerâtını tatbike başlatmış ve bir heyet-i merkeziye teşkil ettirmişti.

Teşkilât-ı milliye ile uğraşıldığı kadar, intihâb-ı mebusan ile de büyük bir alâka ile uğraşılıyordu.

Memlekette, bi’l-cümle teşkilât-ı milliyenin, aynı unvan altında Heyet-i Temsiliye’ye merbutiyeti esası takip olunuyordu. Eskişehir, Kütahya, Afyonkarahisarı havalisinde teşkilâtın tarsîni ve Aydın, Konya, Bursa, Karesi mıntıkalarının sühûlet-i irtibatı nokta-i nazarından tedbirler alınıyordu. Garp cepheleri hakkında Harbiye Nezareti tenvîre ve hükümetçe ne gibi icrâât ve tertibât düşünüldüğü de sorularak, hükümetin alâkasını isticlâba çalışılıyordu.

Efeler tarafından idâre olunan Aydın cephesi aksâmına bir kumandan göndermek hususu düşünülmeye başlandı. 14 Teşrinievvel’de işgal altındaki mahallerde hafî teşkilât-ı milliye yapılması için Fuat Paşa’ya ve Afyonkarahisarı’nda Yirmi Üçüncü Fırka Kumandanı Ömer Lütfü Bey’e yazıldı. Maahaza, bu tarihlerde henüz bazı yerlerde maksadın tamamen anlaşılamadığı görülüyordu. Meselâ, Redd-i İlhak heyetlerinin, kendi namlarına, tebligatta bulunmakta olduğu ve 10 Teşrinievvel 335 tarihinde, Redd-i İlhak Cemiyeti Reisi imzasıyla, Teşrinievvel’in yirmisinde, bir büyük kongre ictimâ edeceği ve bu kongreye iki murahhas i’zâmı vilâyetlerden talep ediliyor ve birtakım tedbirler icrası bildiriliyordu.

Bir taraftan, Karakol Cemiyeti’nin de İstanbul’dan mâadâ, Bursa havalisinde de faaliyette bulunduğu anlaşıldı.

Bu teşettütün önüne geçmek için icap eden tedbirler alındı. Bilhassa Ali Fuat Paşa’ya, Balıkesir’de Kâzım Paşa’ya, Bursa’da Bekir Sami Bey’e, Bursa Heyet-i Merkeziyesi’ne icabı gibi yazıldı (Vesika: 155).

İtilâf ve Hürriyet Cemiyeti de düşmanlarla beraber Anadolu ’da mukabil teşkilât yapmak üzere yetmiş beş kişi kadar göndermiş. Bu haber alındı. Kolorduların nazar-ı dikkati celp olundu.

İstanbul’da hafî çalışmaya karar verildi. Trakya’ya teşkilâtın tevsii için Cafer Tayyar Bey vasıtasıyla talimat verildi.

Meclis-i Mebusan'ın toplanacağı yer

Efendiler, mebusların intihâbına çalışırken, bir taraftan da Meclis-i Mebusan’ın, nerede toplanabileceği fikri dimâğımızı işgal ediyordu. Hatırlıyacaksınız ki Erzurum’dan, Refet Paşa ’ nın bu meseleye müteallik bir telgrafına cevap verirken “Meclis toplanmalı fakat İstanbul’da değil, Anadolu’da” demiştim. Fi’l-hakika ben, Meclis’in İstanbul’da toplanması kadar mantıksız ve maksatsız bir hareket tasavvur edemiyordum. Ancak, bu hususta salâhiyettar olanları ve efkâr-ı umumiyeyi, bu hakikate imâle etmedikçe fikrimizin hayyiz-i fiile gelmesi mümkün değildi, İstanbul’da içtimâın mehâzîrini tabii bir surette tebellür ettirmek icap ediyordu. Bu maksatla, makasid-i milliyeyi Rum ve ecnebilere karşı Hıristiyanlar aleyhinde göstermek hususunda, Ali Kemal ve Mehmet Ali Beylerin faaliyeti, Ermeni Patrikhanesi’nde akdolunan içtimalar ve Hürriyet ve İtilâf Fırkası’nın teşebbüsâtı üzerine Harbiye Nâzırı vasıtasıyla, hükümet-i merkeziyenin nazar-ı dikkatini celp ettik.

13 Teşrinievvel 335 tarihinde, Meclis-i Mebusan’ın küşâ dından sonra, Müdafaa-i Hukuk Cemiyeti’nin nasıl bir vaziyet-i siyasiye alması fikrinde bulunduğunu, Cemal Paşa vasıtasıyla hükümetten istimzâc ederken, Meclis-i Mebusan’ın Dersaadet’te içtimaında ne gibi temînat-ı siyasiye istihsalinin düşünüldüğünü de sorduk. Aynı tarihte, Meclis-i Mebusan’ın Dersaadet’te temîn-i selâmeti için ne gibi tertibât-ı inzibatiye ve tedâfüiyeye tevessül edilmek mutasavver olduğunu ve ne yapılmak lâzım geldiğinin İstanbul’a, teşkilâtımızın heyet-i merkeziyesinde bulunan ve Çanakkale Mevki-i Müstahkem Kumandanı olan Miralay Şevket Bey’den sorduk.$kitap$, 1751) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 20, $kitap$Amasya mülakatı$kitap$, $kitap$Efendiler, hatırınızdadır ki Bahriye Nâzırı Salih Paşa ile Amasya’da bir mülâkat takarrür etmişti. Nâzır Paşa ile hükümetin siyaset-i hariciyesi ve idâre-i dahiliyesi ile ordunun istikbâline ait esâsât üzerinde görüşülmek ihtimali vardı. Bu sebeple daha evvel kolordu kumandanlarının fikir ve mütâlaalarını bilmek, bence pek faydalı idi.

14 Teşrinievvel 335 tarihli şifremde, kolordu kumandanlarının bu üç noktaya ait mütâlaalarını ricâ ettim. Kumandanların raporlarını vesâik meyânında mütâlaa buyurursunuz (Vesika: 156).

Salih Paşa, 15 Teşrinievvel’de, İstanbul’dan hareket etti. Biz de, 16 Teşrinievvel’de Sivas’tan hareket ettik. 18 Teşrinievvel’de Amasya’da bulunduk.
Salih Paşa’ya, uğrayacağı iskelelerde teşkilât-ı milliye tarafından mutantan istikbâller yapılması ve tarafımızdan beyan-ı hoş-amedî edilmesi hakkında talimat verilmişti (Vesika: 157).

Biz de Amasya’da bizzat pek büyük tezâhürâtla kendisini istikbâl ettik.

Salih Paşa ile Amasya’da, 20 Teşrinievvel’de başlayan müzâkerâtımız, 22 Teşrinievvel’de hitam buldu. Üç gün devam eden müzâkerât neticesinde, ikişer nüsha olmak üzere beş kıta protokol tanzim edildi. Bu beş kıta protokoldan üçü –Salih Paşa nezdinde kalanlar bizim tarafımızdan ve bizde kalanlar Salih Paşa tarafından– imza edildi. İki kıta protokol mahrem addedilerek imza edilmedi.

Amasya mülâkatı neticesi olan mukarrerât, kolordulara da bildirildi (Vesika: 158).

Efendiler, bu münasebetle, bir noktayı tebârüz ettirmek isterim. Bizce, teşkilât-ı milliyenin ve Heyet-i Temsiliye’nin, hükümet-i merkeziye tarafından resmen tanınmış bir mevcudiyet-i siyasiye olduğunu ve müzâkerâtımız resmî ve netâyicinin lâzimü’r-riâye olarak tarafeynce resmen taahhüd edilmiş bulunduğunu teyid ettirmek esastı.

Binâenaleyh, müzâkerât netâyic-i mazbûtatının protokol olduğunu kabul ettirmek ve hükümet-i merkeziyenin murahhası olan Bahriye Nâzırı’na imza ettirmek mühimdi.

21 Teşrinievvel 335 tarihli protokol muhteviyâtı, denilebilir ki hemen kâmilen Salih Paşa’nın tekâlifi olup kabulünde beis görülmeyen birtakım mevâddan ibarettir (Vesika: 159).

22 Teşrinievvel 335 tarihli ikinci protokol, uzun süren bir müzakere ve münakaşanın hulâsa-i zaptıdır.

Bu müzakerede, tarafeynin hilâfet ve saltanat hakkında temînat-ı mütekabilesine ait tafsilâtına dair mukaddimeden sonra, Sivas Kongresi’nin 11 Eylül 335 tarihli beyanname mevâddının tezekkürüne başlandı:

Beyannamenin birinci maddesinde, tasavvur ve kabul olunan hudûdun en asgarî bir talep olmak üzere temîn-i istihsali lüzumu müştereken kabul edildi. Kürtlerin istiklâli maksad-ı zâhirisi altında yapılmakta olan tezvirâtın önüne geçmek hususu tensîb edildi. Hâlen ecnebi taht-ı işgalinde bulunan menâtıktan, Kilikya’yı Arabistan ile Türkiye arasında bir “etat tampon” vücuda getirmek maksadıyla anavatandan ayırmak arzusunda bulunulduğu mevzu-i bahis edildi. Anadolu’nun en koyu Türk muhîti ve en mahsuldar ve zengin bir mıntakası olan bu kıtanın hiçbir suretle ayrılmasına muvafakat edilmeyeceği; Aydın vilâyetinin de aynı katiyetle (ve evleviyetle) eczâ-yı vatandan gayr-i kabil-i infikâk olduğu esası umumiyetle kabul edildi. Trakya meselesine gelince: Burada da, zâhiren bir hükümet-i müstakille ve hakikatte bir müstamere tesisi ve bu halde Şarkî Trakya’dan dahi Midye-Enez hattına kadar olan mıntakayı bizden ayırmak arzusunda bulunulmak ihtimali derpîş edildi. Fakat Edirne’nin ve Meriç hudûdunun bir hükümet-i müstakille-i İslâmiye’ye ilhak edilmek için dahi olsa, hiçbir suretle terkine rıza gösterilmemesi esası müştereken tasvip edildi. Maahaza bütün bu madde muhteviyâtı hakkında heyet-i teşriiyenin vereceği en son karar bi’t-tabi mutâ’dır, dendi.

Beyannamenin dördüncü maddesinde, anâsır-ı gayr-i Müslime’ye hâkimiyet-i siyasiye ve muvazenet-i ictimâiyemizi ihlâl edecek mahiyette imtiyâzat itasının kabul edilmeyeceğine dair olan fıkra, ehemmiyetli bir surette tezekkür olundu. Bu kaydın istiklâlimizi fiilen temîn için, istihsali mübrem bir talep mahiyetinde telâkki edilmesi ve bundan yapılacak en ufak bir fedakârlığın istiklâlimizi esaslı bir surette rahnedar eyliyeceği dermeyan edildi. Mezkûr dördüncü maddede mevzu-i bahis olan ve anâsır-ı Hıristiyaniye’ye fazla imtiyâzat verilmemesine matûf olan gaye, lâzimü’l-istihsal bir hedef olarak kabul edilmiştir. Maahaza gerek bu bâbda ve gerek hakk-ı hayatımızın müdafaası emrindeki metâlib-i sâiremize ait hususâtta –birinci maddenin nihayetinde olduğu gibi burada da– Meclis-i Millî’nin reyi kararının mutâ’ olacağı kaydı konuldu.

Beyannamenin yedinci maddesine nazaran istiklâlimiz tamamen mahfûz kalmak şartıyla fennî, sınaî ve iktisadî ihtiyâcâtımızın suret-i tesviyesi hususu münakaşa edildi. Memleketimize pek çok sermaye dökecek olan bir devlet olursa, bunun umûr-ı maliyemiz üzerinde talep edebileceği bir hakk-ı murakabenin derece-i şümûlü kestirilemiyeceğinden, bu hususun istiklâlimizi ve menâfi-i hakikiye-i milliyemizi zarar-dîde etmeyecek vechile mütehassıslarca esaslı bir surette düşünülerek tahdîd ve tesbitinden sonra Meclis-i Millî’ce tensîb edilecek suretin kabülü tezekkür olundu.

11 Eylül 335 tarihli Sivas Kongresi mukarrerâtının mevâdd-ı sâiresi de Meclis-i Mebusan’ın kabulüne iktirân eylemek şartıyla esas itibarıyla muvâfık görüldü.

Bundan sonra, Sivas Kongresi’nin 4 Eylül 335 tarihli mukarrerâtının teşkilât kısmına ait 11. maddesi muhteviyâtı olan Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti’nin vaziyeti ve bundan sonraki şekil ve saha-i faaliyeti hususu mevzu-i bahs olundu.

Bu maddede, irâde-i milliyeyi hâkim kılacak olan Meclis-i Millî’nin, hukuk-ı teşriiye ve murakabesine emniyet ve serbestî ile sahip olduktan ve bu emniyet Meclis-i Millî’ce teyid edildikten sonra, Cemiyet’in şekli kongre kararıyla tayin edileceği musarrahtır. Burada mevzu-i bahis olan kongrenin, şimdiye kadar vuku bulan Erzurum ve Sivas Kongreleri gibi hariçte ayrı bir kongre halinde olması meşrût değildir, dendi. Cemiyet’in programını kabul eden mebusan, Cemiyet’in nizamnamesinde musarrah olan murahhaslar ad ve telâkki edilerek akdedecekleri ictimâ-ı mahsus, kongre makamına kaim olabilir. Bundan sonra Meclis-i Millî’nin İstanbul’da tamamen hâl-i emniyette, serbest olarak icra-yı vazife edebilmesi şarttır, dendi. Bunun, şerâit-i hâzıraya göre ne dereceye kadar temîn edilebileceği teemmül edildi. İstanbul’un ecnebi taht-ı işgalinde bulunması hasebiyle mebusanın vazife-i teşriiyelerini hakkıyla ifaya pek müsait olamıyacağı fikri tezâhür etti. Yetmiş seferinde Fransızların Bordeaux’da ve ahîren Almanların Weimar’da yaptıkları vechile, sulhun akdine kadar muvakkaten, Meclis’i Millî’nin Anadolu’da, hükümet-i seniyenin tensîb edeceği emin başka bir mahalde ictimâı muvâfık görüldü. Meclis-i Millî’nin ictimâından sonra, derece-i emniyet ve mahfûziyeti taayyün edeceğinden emniyet-i tâmme görüldüğü takdirde, Cemiyet Heyet-i Temsiliyesi’nin ilgasıyla teşkilât-ı hâzırasının hedef-i mesâisinin tayini, zikrettiğim vechile kongre makamına kaim olacak olan ictimâ-ı mahsusta kararlaştırılacağı ifade olundu.

Mebusanın intihâbında serbestî-i tâm bulunması lüzumu hükümetçe emredilmiş olması hasebiyle intihâbatın icrasında, Cemiyet Heyet-i Temsiliyesi’nce, müdahale vâki olmamakta olduğu beyan edildi.

Mebusan meyânında, İttihat ve Terakki’ye mensup ve orduda seyyiâtlı eşhâs bulunduğu takdirde bunların mebus intihap edilmesine meydan verilmemek için Heyet-i Temsiliye’ce irşad suretinde, suret-i münasibede bazı telkinat yapılması muvâfık olacağı da mülâhaza olundu. Heyet-i Temsiliye’nin bu bâbda suret-i tavassutu da ayrıca bir formül halinde üçüncü protokol olarak tesbit edildi (Vesika: 160).

Mahrem telâkki edilip imza altına alınmayan dördüncü protokol şu idi:

Bazı kumandanların tardına ve bir kısım zâbitânın divan-ı harbe tevdîlerine dair sâdır olan îrâdât-ı seniye ve evâmir-i sâirenin tashih olunması.

Malta’ya nefy edilmiş olanlar hakkında kendi mehâkim-i âidemizde takibat-ı kanuniye yapılmak üzere Dersaadet’e celpleri esbâbına tevessül.

Ermeni zalimlerinin de mahkemeye verilmesi [Meclis-i Mebusan’a terk olunacaktır].

İzmir’in tahliyesi için hükümet-i merkeziye tarafından yeniden protesto yapılması ve icap ederse hafî talimat ile ahaliye mitingler akdettirilmesi.

Umum Jandarma Kumandanı, Merkez Kumandanı, Polis Müdürü ve Dahiliye Müsteşarının tebdilleri [Harbiye ve Dahiliye Nezaretlerince],

İngiliz Muhipler Cemiyeti’nin [kapı, kapı dolaşıp] ahaliye kâğıt mühürlettirmelerine mâni olmak.

Ecnebi parasıyla satın alınmış cemiyetlerin faaliyetlerine ve bu gibi gazetelerin muzır neşriyatına nihayet verilmesi [bilhassa zâbitân ve memurînin bu gibi cemiyetlere intisap eylemelerinin kat’iyen men’i].

Aydın Kuvâ-yı Milliyesi’nin takviyesi ve iaşelerinin teshîl ve temîni [bu husus Harbiye Nezareti’nce tanzim olunur. Donanma Cemiyeti’nin 400.000 lirasından lüzumu kadarı hükümet tarafından bu maksada tahsis kılınabilir].

Harekât-ı milliyeye iştirak etmiş memurların umumca sükûnet ve emniyet-i tâmme husûlüne kadar yerlerinden kaldırılmamaları ve âmâl-i milliyeye muhâlif hareket etmelerinden nâşi millet tarafından işten el çektirilmiş memûrînin yeni memuriyetlere tayinlerınden evvel suret-i hususiyede müdâvele-i efkâr edilmesi.

Garbî Trakya muhâcirlerinin sevk ve naklinin temîni.

Acemî Sadun Paşa ve maiyetinin suret-i münâsibede ikdârı.

İmzasız beşinci protokol da sulh konferansına gidebilecek zevâtın esâmisini ihtivâ ediyordu. Maahaza bu hususta hükümet, esasa riayet etmek şartıyla serbest bulunacaktı.

Murahhaslar:

Heyet-i Mütehassısa:

Heyet-i Tahririye:

Efendiler, bu müzâkerâtımız mazbûtâtı meyânında en mühim noktanın, Meclis-i Millî’nin mahall-i ictimâına ait olduğu nazar-ı dikkat-i âlilerinizi celp etmiş olacağını tahmin ederim.

Meclis’in İstanbul’da in’ikadı câiz olmadığı hakkındaki kadîm fikir ve kanaatimizi Salih Paşa’ya kabul ve tasdik ettirdik. Ancak Paşa, şahsen bu kanaate iştirak etmekle beraber, bu iştirakin şahsına ait olup, şimdiden bütün kabine namına söz veremiyeceği kayd-ı ihtirazîsini de dermeyan etmişti. Kendisi, kabine erkânını ikna ve bu fikre iştirak ettirmek için elinden geleni yapacağını vaîd ve muvaffak olamadığı takdirde kabineden çekilmekten başka yapacak bir şeyi olmadığını beyan eylemiş idi.

Salih Paşa, bu hususta muvaffak olamamıştır.

Meclis-i Mebusan’ın mahall-i ictimâı meselesine tekrar avdet eylemek üzere Amasya mülâkatına ait ma’rûzâtıma hitam veriyorum.

Sivas'ta aleyhime yapılan bir teşebbüs: Şeyh Recep Vakası

Yalnız, Efendiler; biz Amasya’ya gelmek üzere Sivas’tan ayrılır ayrılmaz, Sivas’ta pek de hoşa gitmeyen bir hadise cereyân etmiştir. Bu hadise hakkında kısaca arz-ı ma’lumât edeyim:

Amasya’ya muvâsalatımızda, İtilâf ve Hürriyetçilerin ecânible müştereken birtakım harekât-ı hıyanetkârâneye teşebbüs ettiklerine dair ma’lumât almıştık. Bunu derhal ta’mîmen tebliğ etmiştim. Sivas’ta da aleyhimde pâdişâha telgraf çekilmek gibi bir teşebbüs olduğunu istihbâr ettim fakat inanmadım. Elbette Heyet-i Temsiliye arkadaşlarımızın ve karargâhımıza mensup zevâtın, valinin ve sâirenin dikkati buna mânidir dedim.

Halbuki, Şeyh Recep ve rüfekasından Ahmet Kemal ve Celâl namında üç şahıs bir gece telgrafhanede, kendilerine mensup bir telgrafçı vasıtasıyla arzu ettikleri telgrafları çekmişler...

Fi’l-hakika, Amasya telgrafhanesinden Salih Paşa’ya ait şu telgrafı getirdiler:

Aylardan beri memleketimizde cereyân eden hali anlamak ve mahiyet-i meseleye vukûf peyda etmek üzere merkez-i vilâyete kadar ihtiyâr-ı zahmet buyurmanızı menâfi-i mülk ü millet namına cümleten istida ve mülk ü millet namına makine başına teşriflerini kemâl-i ubûdiyetle istirham eyleriz.

Bana da 19 Teşrinievvel 335 tarihli olan şu telgraf geldi:

Ahalimiz, pâdişâh ve hükümet efkârını bizzat Salih Paşa’dan veyahut emin bir lisandan işitmedikçe, aradaki ihtilâfa hallolunmuş nazarıyla bakamayacaktır. Binâenaleyh iki şıktan birini ihtiyâra mecburiyetinizi arz ederiz.

Efendiler, biz bütün memleketi irşad ve tenvîr ile uğraşıyoruz. Fakat düşmanlarımız da bize mukabil her yerde ve hatta bizzat bulunduğumuz ve her suretle hâkim olduğumuz Sivas şehrinde bile habâsetlerini icrâ ettirebilecek denî vasıtalar bulmakta muvaffak olabiliyorlar.

Bütün ikazlarımıza, ihtarlarımıza rağmen şahsen gaybûbet eder etmez, Sivas’taki zevâtın görülen dalgınlığı her yerde ne kadar kayıtsızlıklar ve müsamahalar vuku bulmuş olduğuna çok güzel bir misâl teşkil eder.

19 Teşrinievvel günü Sivas’taki arkadaşlar, Heyet-i Temsiliye imzasıyla şu telgrafı veriyorlardı:

Şeyh Recep ve rüfekasının zât-ı devletlerine çekilmek üzere telgrafhaneye şimdi verdikleri telgraf sureti aynen ber-vech-i zîr arz olunur:

Bu bâbda Topçu Binbaşısı Kemal Bey ayrıca tahkikat icrâ etmektedir.

Bu telgrafa, aldığımı arz ettiğim telgrafın suretini ilâve ediyorlar.

Sivas Telgraf Başmüdürü de aynı günde şu ma’lumâtı veriyor:

An evlâd-ı Şemseddin-i Sivasî Recep, İlyaszade Ahmet Kemal ve Zaralızade Celâl imzalarıyla yazılan telgrafnameleri takdim ederim. Bu telgrafnameler gece getirilmiş ve memurlarımız ihafe edilerek yazdırılmıştır. Her ferdin şerâit-i mahsusa dairesinde telgraf yazmaya hakkı derkârdır. Ancak makine odasına rastgelenin girmesi memnu bulunmak şöyle dursun, memurların tehdit ve ihafesi gibi haysiyet ve vakar-ı hükümeti rencide edecek harekâta ictisâr etmek doğrusu kanuna isyan mahiyetindedir. Keyfiyeti vilâyet-i celîleye arz ettim ve memlekette tesis-i intizam için çalışmakta olan zât-ı devletlerine de arz-ı hal ederim. İhtiramat ve ta’zîmat-ı mahsusamın kabul buyurulması müsterhamdır.

Dersaadet Merkez Şefi Bey’e:

Lisan-ı umumîden arz olunan ve selâmet-i mülk ü millet namına takdimi istirham olunan telgraflarımızı tevkif eden hain-i din ve devlettir. Nihayet kan dökülmesine sebep olacaktır. Sem’-i şâhâneye îsâl için azmimiz kat’îdir. Cevap bekliyoruz.

Mâbeyn-i Hümâyûn Başkitabet-i Celîlesine:

Delâlet-i âliyeleriyle takdim kılınan arîza-i çakerânemizin cevâbını selâmet-i mülk ü millet namına makine başında intizâr ediyoruz.

Mâbeyn-i Hümâyûn Başkitabeti delâletiyle Südde-i merahim-zübde-i Cenâb-ı Hilâfet-penâhîye:

Memleketimiz bulunan Sivas’ta, Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti namıyla teşekkül eden Kongre Heyeti Reisi Mustafa Kemal Paşa, itimâdname-i hümâyûnlarını hâmil bulunduğunu işâa ile memleketimizde setr-i seyyiât etmek isteyen bir hizb-i kalîlin iştirakiyle irâde-i milliyeyi temsil suretinde gösteriyorlar. Halbuki halife-i zî-şânımız ve sevgili pâdişâhımıza her suretle mutî ve merbutiyet-i tâmmemiz mukteza-yı din olduğundan Bahriye Nâzırı Salih Paşa ile Seryaver-i Hazret-i Şehriyarî Naci Beyefendi’nin Amasya’ya i’zâmlarını istihbâr ettik. Ahali arasında husûle gelen heyecanı teskin için ulemâ, eşrâf ve tüccardan iki yüzü mütecâviz imzayı hâvi davetiye telgrafımıza cevap alamadık. Efkâr-ı umumiyenin ne merkezde olduğunu bizzat müşahede buyurulmak üzere Sivas’a kadar gönderilmesini rû-mâl-i ubûdiyet ve kemâl-i tehâlükle tazarru ve niyaz ederiz. Ol bâbda ve katıbe-i ahvâlde emr ü ferman pâdişâhımız efendimiz hazretlerinindir.

Efendiler, düşmanlar Şeyh Recep’e hakikaten mühim bir rol ifa ettirmiş bulunuyorlardı. Sırası gelince arz edeceğim vesâikten, Sait Molla’nın Rahip Frew’a olan 24 Teşrinievvel tarihli bir mektubunda Molla, Papaz’a “Sivas vakasını nasıl buldunuz? Biraz düzensiz ama yavaş yavaş düzelecek” diyordu.

Bütün milletin vahdet ve tesanüdünden ve teşkilât-ı milliyenin memleketin her köşesine teşmil edildiğinden bahseden, milletin müşterek arzusuna tebaan ve teşkilât-ı milliye ve askeriyeye müsteniden kabine ıskat eden, yeni kabine ile karşı karşıya geçen bir heyetin reisi aleyhinde –tam yeni kabine murahhasıyla müzakereye girişeceği bir sırada ve bu maksatla Sivas’tan çıktığının ferdası– bütün Sivas ahalisi namına kıyâmı gösterir bir telgrafın, telgrafhane tehdit edilerek çektirilebilmesi elbette mânidar idi.

Böyle bir heyetin, bizzat bulunduğu Sivas ahalisi aleyhinde bulununca, bütün milletin, aynı his ve fikirde olmayacağını isbât etmek cidden müşkildir. O halde, mahiyet-i temsiliyesi böyle olan bir heyetin ve reisinin istinâd ettiği kuvvetin dahi çürük olacağına hükmetmek neden câiz olmasın!

Sivas’tan yükseltilen bu sedanın düşmanlar için ne kadar kuvvetli ve mühim olduğu takdir buyurulur.

Efendiler, Salih Paşa’ya ait telgrafı, Amasya’ya muvâsalatında kendisine verdirdim. Fakat Şeyh Recep ve rüfekasının hükümetçe tecziyesini talep ettim.

Sivas’taki Heyet-i Temsiliye azasına da telgraf başında 19 Teşrinievvel’de şunları sordum:

Şeyh Recep, Ahmet Kemal ve Celâl imzasıyla mâbeyn-i hümâyûna çekilen telgrafnameyi gördünüz mü?

Telgrafhanede nöbetçi zâbiti yok mu?..

Cümlenizin mevcudiyetine rağmen böyle bir küstahlık nasıl vuku bulabilir. Bâ-husûs bu mecânînin teşebbüsleri cümlenizce ma’lûm bulunuyor. Salih Paşa’ya ve Naci Bey’e hitaben üç imza ile telgraf hazırladıklarını biz buradan işitmiştik. Sizin bundan haberiniz yok mu idi?

Ecânible beraber İtilaf ve Hürriyetçilerin bir takım harekât-ı hıyanetkârâneye teşebbüs ettiklerine dair dün ta’mîmen vuku bulan tebligat alınmadı mı?

Tazyik ve ihafe edilen telgraf memurlarının hemen icap edenleri, Vali Paşa’yı ve diğer alâkadaranı haberdâr etmemelerinin ve nöbetçi zâbitinin bunda gaflet göstermesinin sebebi nedir?

Başmüdür Bey’in ita-yı ma’lumât eylemesi üzerine ittihâz edilmiş olan tedâbîr nedir?

Vilâyetin meseleyi cihet-i askeriyeye havale ettiği anlaşılması üzerine Kolordu Erkân-ı Harbiye Reisi Zeki Bey’e de şunu yazdım:

Mevzu-i bahis olan meselede zî-medhal olanların tevkif ve tecziyesi için vilâyetçe mevcut olan vesâit kullanılmış da veyahut gayr-i kâfi görülmüş de mi kolorduya iş atılıyor. Yoksa bu küstahâne harekâta karşı dahi vilâyetçe ittihâz-ı tedâbîrde tereddüt mü ediliyor? Bu cihet anlaşıldıktan sonra hall-i mesele daha sehil ve esaslı olur.

Ba’dehu Sivas’ta bulunanlara şu emri verdim:

Telgrafhane tamamen kontrol altına alınacaktır. Bir zâbit kumandasında bir manga asker ikame edilecektir. Vâki olduğu gibi, telgrafhaneyi işgal ve memûrîni tazyik ederek vahdet-i meşrû’a-i milliye aleyhinde tahdiş-i ezhânı mûcib ve asayişi muhil teşebbüsâtta bulunacak hainler, kat’iyen men’ edilecektir. Bu gibi harekât-ı asayiş-şikenânede hadd-i kanunîyi tecavüz ve askere taarruz edenlere karşı bilâ-tereddüt, her nerede olursa olsun istimâl-i silah edilecektir.

Küstahâne harekâta mütecâsir olanlar hakkında temîn-i inzibat nokta-i nazarından Erkân-ı Harbiye Reisi’nin dermeyan eylediği esbâba binâen, firârlarına mahal verilmeksizin derhal icâb-ı hal yapılacak ve neticesi bir-iki saate kadar bildirilecektir. Ancak bu hususta karar vermek için, orada mevcut zevâttan hiçbirinin teşebbüs almayıp, istîzâna kalkışması cidden mûcib-i teessüf görülmüştür. Bu karar, bir taburu Sivas’ta bulunan Beşinci Fırka Kumandanı Cemil Cahit Bey tarafından tabur kumandanına emredilmiştir. Oraca bu kararın sür’at-i tatbikine hiç olmazsa delâlet buyrulması niyaz olunur.

Sivas’ta temîn-i inzibat için uyanık olarak bütün alâkadaranca tedâbîr-i kat’îye ve şedîde alınması lüzumunu arz ederim.

Hususî olarak Osman Tufan ve Recep Zühtü Beylere şu talimatı verdim:

Harekât-ı milliye aleyhinde küstahlık edenler hakkında yapılacak muamele, icap edenlere bildirilmiştir. Vaziyeti bi’t-takib harfiyen tatbik olunup olunmadığını ve müsamaha görüldüğü takdirde bizzat müdahale ederek eşhâs-ı malumenin tevkifi ve hempâlarının iskâtı matlûbdur. Bu bâbda lüzum hâsıl olursa, her kime karşı olursa olsun icabını ifada tereddüde mahal yoktur.

20 Teşrinievvel’de Vali Reşit Paşa, uzun uzadıya vakayı hikâye ettikten sonra, “vakanın tevessü eylemesi ihtimali vârid iken önüne geçilmiş ve gösterilen icrâât-ı seria ve şedîdeden dolayı buna mümâsil ahvâlin ba’demâ adem-i zuhûru derkâr bulunmuş” olduğunu yazıyordu (Vesika: 161).

Efendiler, hükümet-i merkeziyenin Şeyh Recep’i ve rüfekasını tecziye etmiş olduğunu bi’t-tabi farzetmediniz. “An evlâd-ı Şemseddin-i Sivasî” diye imza atan bu miskin ve âdi şeyhin, bundan sonra da düşman aleti olarak irtikâb eyleyeceği habâsetlere tesâdüf edeceğiz.$kitap$, 1730) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 21, $kitap$Adapazarı havalisinde tahrikât$kitap$, $kitap$Adapazarı kazasının Akyazı cihetlerinde türeyen, Talustan Bey ve İstanbul’dan para ve talimatla gelerek, süvari olacaklara 30 ve piyade yazılacaklara 15 lira vaad eden Bekir Bey ve Sapanca’nın Avçar karyesinden Beslân namında bir tahsildar birleşiyorlar. Bu adamlar başlarına topladıkları atlı, yaya birtakım eşhâs ile Adapazarı kasabasını basmaya karar veriyorlar. Tahir Bey isminde olan Adapazarı Kaymakamı, bunu haber alıyor. Tahir Bey, İzmit’ten gönderilen bir binbaşı ile ve tedârik ettiği yirmi beş kadar atlıyı alarak, kasabayı basmaya gelenlere karşı hareket eder. Lutfiye denilen bir köyde karşılaşırlar. Bu güruha maksad-ı hareketleri sorulmuş... Verdikleri cevap şu imiş: “Zât-ı pâdişâhînin hayatta ve makam-ı muallâ-yı hilâfetlerinde olup olmadığını öğrenmek için Adapazarı’na makina başına gelmek istiyoruz. Mustafa Kemal Paşa’yı, pâdişâh makamına kabul edemeyiz...”

Tahir Bey’in makine başında, İzmit Mutasarrıfı’na verdiği ma’lumâtta: “Merkumların İstanbul’da mühimce zevâtla temasları olduğunu ve hatta pâdişâhın da bu hareketlerinden haberdâr bulunduğunu beyan eyledikleri” derc ediliyordu. Resmen verilen ma’lumâtta: “Bekir’in, toplanan eşhasa, bu iş için İstanbul’ca bir hafta müddet tayin ettiler, beş gün geçti. İki günümüz kaldı. İşi ta’cil edelim diye” beyânâtta bulunduğu da bildiriliyordu (Vesika: 162).

İzmit’teki Fırka Kumandanı, Adapazarı üzerine bir müfreze gönderecekti. Ali Fuat Paşa da, Düzce üzerine bir miktar kuvvet sevk edecekti.
23 Teşrinievvel tarihinde İzmit’te Fırka Kumandanı’na, Bekir’in İtilâf ve Hürriyetçilerle ecnebi düşmanlar tarafından gönderildiği ve harekât-ı mefsedetkârânelerinin men’i lüzumu bildirildi.

Adapazarı Kaymakamı Tahir Bey’e de 23 Teşrinievvel’de doğrudan doğruya “Bekir ve rüfekası hakkında tedâbîr-i şedîde ve serianın tatbikinde kat’iyen tereddüt gösterilmeyerek izâle-i mazarratlarıyla neticenin iş’ârını” emrettim (Vesika: 163).

Efendiler, 23 Teşrinievvel tarihli bir şifre ile merkum Bekir ve hempâlarının hareketleri ve hüviyetleri hakkında dest-res olduğumuz ma’lumâtı, Harbiye Nâzırı Cemal Paşa’ya bildirdik ve “hükümet-i seniyece bu gibi ef’âl ve harekât-ı mefsedetkârâneye karşı vakt ü zamanında tedâbîr-i müessire alınmayıp, mesele teşkilât-ı milliyeye temas eylediği takdirde en şedîd tedâbîre tevessülde kendimizi mazur göreceğimizi arz ederiz” dedik (Vesika: 164).

İzmit’ten giden ve mahallinde takviye olunan millî ve askerî bir müfreze, “mühim miktarda toplanmış ve toplanmakta olan eşhâs-ı şerîreyi dağıtmış, tahsildar Beslân ve biraderi Hasan Çavuş’u derdest etmiş, asıl talimat ve para ile bir hafta evvel İstanbul’dan gelmiş olan Bekir firâr eylemiş.” Bu Bekir, zâbitlikten matrûd ve Manyaslıdır (Vesika: 165, 166). Bundan sonra, vermeye mecbur olduğumuz emirlerle, İzmit’te muharrik ve mürettib olanlardan, İngiliz İbrahim denmekle maruf biri ve sâir birtakımları hakkında takibat başladı (Vesika: 167, 168).

“Bekir’in, mahallince ittihâz olunan tedâbîr neticesinde teşebbüsünün akîm kaldığını ve firâr eylediğini ve tekrar İstanbul’a avdet ederek yeniden teşebbüsât-ı mel’ûnânede bulunması agleb-i ihtimal olduğunu, hakkında takibat-ı mahsusada bulunulmasını” Amasya’dan, 26 Teşrinievvel 335 tarihinde Harbiye Nâzırı Cemal Paşa’ya yazdım (Vesika: 169).

27 Teşrinievvel 335 tarihinde Bolu Mutasarrıfı Haydar Bey’den gelen telgrafta: “Bekir’in maiyetinde iki zâbit, kırk müsellah adam olduğu halde Abaza köylerinde halkı, hükümet-i hâzıra namına hareket-i milliye aleyhine teşvik ve birçok para sarf ettiği ve Nezaret’e vukubulan iş’ârâtının cây-i kabul bulamamakta olduğu” bildiriliyordu (Vesika: 170).

Efendiler, bu gibi mesâilde hükümeti ikaz ve vazifesinin ifasına davetten ibaret olan mürâcaatlarımız, elbette hükümetin işine müdahale gibi telâkki edilmez itikadındayım.

İstanbul’da hükümetin gözü önünde tertip olunan ve dahilî, haricî düşmanların pâdişâhın ma’lumât ve muvafakatıyla olduğuna şüphe etmediğimiz teşebbüslerinin, fiilen muvaffak olacakları dakikaya kadar beklemek ve elbette hükümet tedbir alır, mâni olur, tevekkül-i safdilânesine kapılmak câiz olamazdı.

Efendiler, Amasya’da müzakereye başladığımız 20 Teşrinievvel gününde, vürûd eden ma’lumât hulâsası şu idi: İstanbul’da, Hürriyet ve İtilâf Fırkası, Askerî Nigehbân Cemiyeti ve Muhipler Cemiyeti bir blok teşkil ettiler. Bu blok ve Ali Kemal ve Sait Molla gibi eşhâs, anâsır-ı gayr-i Müslime’yi, mütemâdiyen Kuvâ-yı Milliye aleyhine tahrike başladılar. Rum ve Ermeni patrikleri, Kuvâ-yı Milliye aleyhinde Düvel-i İtilâfiye mümessillerine mürâcaat ettiler. Ermeni Patriği Zaven Efendi, Neologos gazetesinde neşrettiği bir mektupla harekât-ı milliye-i ahîreden dolayı Ermenilerin muhâceret etmekte olduklarını ilân etti.

Maslub Kâzım’ın kardeşi Hikmet namında biri, İstanbul’dan aldığı talimat ile Adapazarı civarında, başına birtakım müsellah adamlar toplamaya başladı. Bu Hikmet ismine mühim bir vesikada da tesâdüf edeceğiz. Adapazarı civarında, Değirmendere’de de para ile adam toplanmaya başlandı. Çete halinde toplananların, Geyve hükümetini basmaya karar verdikleri istihbâr kılındı. Karacabey’de de buna mümâsil ufak tefek harekât görüldü. Bursa’da, Gümülcineli İsmail’in tertip ettiği çetelerin Kuvâ-yı Milliye aleyhine harekâtı hissolunmaya başlandı. Nigehbâncıların mevkûf bulunanları bir günde kâffesi hapisten çıkarıldı

Düşmanlar tarafından, Kuvâ-yı Milliye aleyhinde tertip olunan çetelerin faaliyete başlaması, muhâlif blokun alenî hareketi, İstanbul Polis Müdürü’nün aleyhte faaliyeti, Ali Rıza Paşa Kabinesi’ne aleyhdâr nâzırların mevcudiyeti, bazı teşkilât merkezlerimizi, bilhassa İstanbul merkezimizi nâ-ümidîye sevk etmeye başladı (Vesika: 171, 172).

Hükümetin umumiyetle hiçbir maksat ve karar sahibi olduğunu gösterecek harekette bulunamaması ve yalnız Dahiliye Nâzırı Şerif Paşa’nın menfî ve serî faaliyetini tasvipkâr davranması, hakikaten şâyân-ı teemmül ve endişe bir manzara arz ediyordu.

İstanbul'da Kuva-yi Milliye aleyhine tahrikât

Bu hususta ilk hassasiyet ve inisiyatif gösteren Ankara oldu. Ankara Vali Vekili Yahya Galip Bey’in Sivas’a keşîde ettiği 15 Teşrinievvel 335 tarihli bir şifresini, merhum Hayati Bey’in imzasıyla diğer bir şifre içinde 22 Teşrinievvel’de Amasya’da aldım. O şifre aynen şudur:

Paşa Hazretleri, biz mukadderâtımızı, ne böyle, milletin mukadderâtını bilmiyen hükümete ve ne de sümmettedârik gönderilecek valilere terk edemeyiz. Defaatle zât-ı âlilerine arz ettiğimiz düşünceler nazar-ı itibara alınmadığından dolayı hükümet-i merkeziye, mahûd Ferit Paşa Kabinesi’nin tayin edip de gönderemediği Bitlis Vali-i Sâbıkı Ziya Paşa’yı buraya ve hayat-ı memuriyetinde hiçbir mevcudiyet gösterememiş olan Suphi Bey’i de Konya’ya vali tayin etmek suretiyle ilk adımını atmaya başladı. İşte bu gibi mülahazata binâen, Meclis-i Mebusan teşekkül etmeden evvel hiçbir memuriyete hariçten kimsenin getirilmemesini geçende arz etmiş idik. Mademki hükümet-i hâzıra buraya yeniden vali göndermeye kıyâm etmiştir, şu halde buradaki harekât-ı milliyenin söndürülmesi iltizâm ediliyor demektir. Nasıl ki zât-ı âlileri askerlikten istifa ederek bir ferd-i millet gibi çalışmaya karar verdiniz, bendeniz de buradan çekilerek aynı surette milletimin vazifesini ifaya karar verdim. Vali gelinceye kadar vekâleti kime tevdî edeceğimi lütfen bildiriniz efendim.

Bir gün sonra da 23 Teşrinievvel’de Cemal Paşa’nın 21 Teşrinievvel 335 tarihli şu telgrafını aldım:

Ankara’dan Belediye Reisi ve Müftü Efendi, hariçten gelecek valiyi kabul etmeyeceklerini Ankara’ya, Ankara’dan vali tayin olunması lüzumunu, kendi salâhiyetlerine binâen iddia ediyorlar. Böylece her taraftan ayrı ayrı metâlib dermeyanı hükümeti müşkil vaziyete sokmaktadır. Bedhâhân ve anâsır-ı sâire, bu gibi ahvâli türlü türlü tefsir ediyor. (...) Hükümete müzaheret vaati üzerine bu gibi hususların men’i lüzumunu ricâ ederim ve nasbı, irâde-i seniyeye iktirân eden valinin hareketi icap edeceği tabii takdir buyurulur.

Fi’l-hakika, başta Müftü Efendi olduğu halde, (elyevm Diyanet İşleri Reisi bulunan muhterem Rıfat Efendi Hazretleri idi) Ankaralılar protesto mahiyetinde İstanbul’a mürâcaat etmişlerdi.

Ankara’yı teskin ederek, nüfûz-ı hükümeti kırmamak için telgraf başında birçok nasâyihte bulundum. Fakat Ankara’nın haklı olduğunu teslim etmemek mümkün değildi. Nihayet Cemal Paşa vasıtasıyla hükümete yazdığım telgraftan bahsederek alınacak cevâba kadar vaziyetin hüsn-i idâre edilmesini, Ankara’da Kolordu Kumandanı Vekili Mahmut Bey’e yazdım.

Bu noktada bi’l-münâsebe bir hakikati arz etmek muvâfık olur. Biz Heyet-i Temsiliye, hükümetin vaziyet ve mahiyetini pek âlâ anlamıştık. Erkân-ı hükümetten bazılarının, hükümete dahil olmaktan nâdim bulunduklarını ve bu gibilerin çekilmek için bahane aradıklarını da anlıyorduk. Bundan başka haricî ve dahilî düşmanların ve Pâdişâh’ın müttefikan, Ali Rıza Paşa Kabinesi yerine, kendi nokta-i nazarlarını açıktan açığa ve sür’atle tatbik edecek diğer bir kabineyi mevki-i iktidara getirmeye âzim bulunduklarından da gafil değildik ve bunun için de Ali Rıza Paşa Kabinesi’ni ehven-i şer buluyorduk. Bir de Ferit Paşa’nın sukutundan sonra, yeni kabine ile anlaşmak için geçen dört-beş gün zarfında bazı taraflardan mümkün olduğu kadar çabuk uyuşmak hususunda alınmış olan tavsiyeler de bizce nazar-ı dikkatte tutulması icap eden mâna ve mahiyette idi. Binâenaleyh, maksada emniyetle vâsıl oluncaya kadar, lüzum görülürse biraz da fedakârlık yapmak zaruretini hissediyorduk.

Mahmut Bey’e yazdığım şifrede bu noktalar da ima edilmişti (Vesika: 173)

Cemal Paşa’ya verdiğim cevâbı aynen arz edeceğim:

C: 21.10.35 tarih ve 419 numaralı şifreye:

Ankara’dan Vali hakkında vuku bulmuş olan mürâcaat ve istirhamın, esbâb-ı âtiyeden neş’et ettiği anlaşılmıştır.

Şöyle ki: Dersaadet’ten alınan mevsûk haberlerde, İngilizler ile İngiliz Muhipler Cemiyeti ve İtilaf ve Hürriyet ve Nigehbâncıların, Hıristiyan anâsır ile teşrik-i mesâi eyledikleri ve Anadolu’ya birçok muhâlifler sevk ederek teşkilât-ı milliyeyi ihlal ve hükümet-i seniyeyi ıskat teşebbüsâtına giriştikleri ve bu erbâb-ı mefsedetin Adapazarı ve Bursa’dan hareket eyledikleri bildirildiği gibi, Adapazarı’nda da son günlerde bazı fi’liyât görülmesi mûcib-i endişe olmuştur. Konya’ya gönderilen Vali Suphi Bey’in, İngiliz Muhipler Cemiyeti İstanbul heyet-i idâresi azasından olduğunu, Konya’da Refet Bey’e ifade eylemiş bulunduğunun şüyû’u, hâsıl olan tereddüdü teşdid eylemiştir. Ankara vilâyetine tayin olan Ziya Paşa’nın meslek ve namusu hakkında bir şey denemezse de kendisinin ehliyet ve iktidarı da meşkûk görüldüğünden, Ankara vilâyeti gibi teşkilât ve harekât-ı milliyemizin en mühim merâkizinden biri olan mahalde, daha henüz vaziyetler tavazzuh edip sükûnet ve emniyet-i tâmme husûl bulmadan, buradaki mühim vaziyetin re’s-i kârına, tamamen mücerreb olmayan âciz bir valinin tayini, mûcib-i tereddüt olmuştur. Ankara’da bulunan Vali Vekili ve Kumandan ile Heyet-i Temsiliye arasında cereyân eden muhhaberât üzerine, hükümet-i hâzıranın her ne surette olursa olsun, evâmire ve icrââtına münkad olmak tabii görülmüş ve o yolda hareket edilmiş ise de doğrudan doğruya ahali, tasavvur ettikleri tehlikeye karşı verdikleri temînatı gayr-i kâfi görerek, emniyet-i tâmme husûlüne kadar kendilerince âmâl-i milliyeye mutavaatı mücerreb bulunan Vali Vekili’nin idâre-i memuriyetini elzem addederek, doğrudan doğruya hükümete mürâcaat eylemişlerdir. Son iş’âr-ı devletleri üzerine Ankara’da icap edenlerle tekrar müdâvele-i efkâr edilmiş hatta mehâzîri olsa dahi mahzâ nüfûz-ı hükümeti haleldar etmemek için, Ziya Paşa’nın hüsn-i kabulünün temînine çalışılmıştır. Ancak mehâlikten ve mefsedetkârâne cereyân eden ahvâlden fevkalâde mütevahhiş olan halkı tatmîn etmek mümkün olamamıştır.

Dahiliye Nâzırı Paşa hazretleri, içinde bulunduğumuz veziyetin nezaket ve ehemmiyetini düşmanlarımızın her ne kadar iblisâne ve faâlâne sarf-ı mesâi eylemekte olduklarını takdir buyurdukları şüphesiz bulunduğuna göre ve makam-ı nezareti yeni teşrif buyurmuş olmaları itibarıyla, layık-ı istihdam olan memûrîni tanımakta mazur oldukları gibi, Âdil Bey’in dahi müsteşarlığını yapmış olan Keşfi Bey’in, elân müsteşarlık makamında bulunması nazar-ı dikkate alınınca bilhassa rüesâ-yı memûrînin tayinin de ne dereceye kadar iltizâm-ı basiret olunması tahakkuk eder. Binâenaleyh Ziya Paşa’nın şimdilik i’zâm olunmaması hususunun temîn buyrulmasına delâlet-i sâmîleri ve neticesinin emr ü inbâ buyrulması ma’rûz ve müsterhamdır.

Efendiler, Ali Fuat Paşa, 28 Teşrinievvel 35 tarihli bir şifresiyle, İstanbul’daki teşkilâtımızın namıma gönderdikleri bir telgrafı bildirdi. Bu telgrafta verilen ma’lumât mühimdi.

Çerkes Bekir’in ihdâs ettiği ma’lûm vaka, Adapazarı civarında Kuvâ-yı Milliye aleyhinde mebde-i isyan telâkki edilmiş. Bundan ne suretle istifade olunacağı hakkında “Zât-ı Şâhâne, Ferit Paşa, Âdil Bey ve Sait Molla ile Ali Kemal Bey’den mürekkeb” bir heyet, birtakım tasavvurâtta bulunmuşlar.

Bu telgrafta, yukarıda ismi geçen Hikmet hakkında da izâhât veriliyordu. Bu Hikmet, iki ay mukaddem Amasya’dan Adapazarı’na gelmiş. O havalide öteden beri kendisine ve ailesine muhâlif olanların, teşkilât-ı milliyeye dahil olduğunu anlamış. Hikmet Bey, Amasya’dan geldiğini ve beni tanıdığını ve teşkilât-ı milliyeye ancak kendisinin mezun olduğunu ileri sürerek Sivas’la muhabereye kalkışmak ister. Muhâlif taraf mâni olur. Hikmet, muhâlif teşkilât yapar. Bunu hisseden Sait Molla, Hikmet’i elde edecek çareyi bulur. Kendisini Hıristiyanlar aleyhinde bir isyana teşvik eder.

Efendiler, Hikmet hakkında ve düşmanlarımızın Hıristiyanlar aleyhinde hareket tertiplerine dair verdiğim ma’lumât, bilahare temas edeceğimiz bazı vaziyetlerin suhûletle anlaşılmasına yarayacağı için zâid addolunmamasını ricâ ederim (Vesika: 174, 175).

Efendiler, bu ma’lumât üzerine Cemal Paşa’ya yazdığım telgrafın aynen manzûr-ı âlileri buyurulmasını arzu ederim:

Adapazarı havalisinde, hükümet ve teşkilât-ı milliye aleyhinde cereyân eden vaka malûm-ı samileridir. Bu vaka vahdet-i milliyenin azmi ve hükümet-i seniyenin tedâbîr-i musîbe ve kat’iyesi sayesinde bertaraf edilmiş ise de henüz oralarda tohum-ı fesâd mevcut bulunmaktadır. Milletin vahdeti karşısında tamamen mahv ü nâbûd olacağına şüphe yoktur. Ancak bu harekât-ı mefsedetkârânede Damat Ferit Paşa, Dahiliye Nâzır-ı Sâbıkı Âdil ve Esbakı Ali Kemal Beyler ve Sait Molla’nın müşevvik ve mürettib oldukları anlaşılmıştır. Kendi hıyanet-i vataniyelerinden başka ma’rûzü’l-esâmi zevât, gayet büyük ve tehlikeli bir hata daha irtikâb eylemişlerdır. O da teşebbüsât-ı mel’anetkârânelerinden güya zât-ı akdes-i hümâyûnun da ma’lumâtdâr olduğunu işâa etmek gibi bir denâet-i kübradır. Kabine heyet-i muhteremesinden, kemâl-i hulûs ile ricâ ederiz. Vakt ü zamanıyla keyfiyeti suret-i münasibede zât-ı pâk-i hümâyûna arz eylesinler. Milletin ve teşkilâtının bu gibi erâcife elbette atf-ı ehemmiyet eylemiyeceği bedîdârdır. Erbâb-ı mefsedetin, yalanlarla, vahdet-i milliyeyi lekedar etmek istediklerini ileri sürerek, mahallinde hükümet-i seniye tarafından resmen tekzîbi suretiyle, her türlü su-i tefehhümün izâlesi ve bu eşhâs-ı muzırra hakkında tetkikat-ı lâzime bi’l-ifa takibat-ı kanuniyeye tevessül kılınması hayatî bir mesele addolunmaktadır efendim.

Ali Rıza Paşa Kabinesi'ni tutmak kararı

Efendiler, Ali Rıza Paşa Kabinesi’nin malûmumuz olan mahiyet-i terkibine rağmen, muhafazasına ve mümkün olduğu kadar takviyesine neden lüzum görüldüğünü bir nebze ima etmiştim.

Amasya’dan, Sivas’a avdetimizden sonra Heyet-i Temsiliye ve diğer mevcut rüfeka ile akdettiğimiz ictimâda Amasya mülâkatı ve sâire hakkında arkadaşlara uzun uzadıya izâhât verdim. Bu ictimâda, Heyet-i Temsiliye mukarrerâtı zabıtnamesinin 29 Teşrinievvel 335 günü müzakeresine ait sahifesinde, aynen mukayyed olan şu kararı tesbit ettik:

Başta Sadrazam Ali Rıza Paşa olmak üzere cümlesinin âciz, nazar-ı şâhânede bir mevki tutmak istiyen zevâttan oldukları, kısmen harekât-ı milliyeye lehdâr ve kısmen de aleyhdâr bulundukları, maahaza zât-ı şâhânenin ilk fırsatta, bunları ıskat ile yerine istibdadı idâme edebilecek bir heyet getirmek istiyeceği cihetle Meclis-i Millî teşekkül edip vezâif-i teşriiyesini ifaya mübaşeret edinciye kadar Heyet-i Temsiliye’nin bu kabineyi muhafaza etmesinin, vatan ve millet için hayırlı bir suret olduğu, kabul olundu.

Fi’l-hakika, bu kararımızı tatbik ettik. Bunu teyid eden bir hususu bu münasebetle arz edeyim: İstanbul’daki teşkilâ tımız, mevsûk istihbârata müstenid olduğunu bildirdiği bazı ma’lumâtı 31 Teşrinievvel 35 tarihinde bize iblâğ etti. O ma’lumât şu idi:

“İki günden beri Kiraz Hamdi Paşa mâbeyne gidiyor, iki üç saat huzurda kalıyor ve şu karar tesbit olunuyor. Müşir Zeki Paşa taht-ı riyâsetinde bir kabine teşkil edilecek, Hamdi Paşa Harbiye Nâzırı, Prens Sabahattin Bey Hariciye Nâzırı, Tevfik Hamdi Bey Dahiliye, Eşref, Mahir Sait ve sâire diğer nezaretleri alacaktır. Bunlardan Sabahattin ve Mahir Sait’e henüz teklifat olmamıştır. Zât-ı şâhâne, Ali Rıza Paşa’ya, vakt-i münasibinde, belki bugünlerde istifa teklif edecektir. Bu meselede, evvelce faaliyetinden bahsolunan blok, bir cemiyet-i hafiye vardır.” Bu ma’lumât üzerine, Cemal Paşa’ya, 2 Teşrinisani 335’te Sadrazam’ın hiçbir sebep ve bahane ile mevkiini terk etmemesi lüzum-ı kat’îsinin bildirilmesi ve bu takdirde bütün memleketin İstanbul ile suret-i katiyede kat’-ı alâka edeceği bildirildi (Vesika: 176). Rumeli ve Anadolu’da bulunan bütün kumandanlara da vaziyetten ve Cemal Paşa’ya yazılan telgraftan ma’lumât verildi ve vaziyetten, temasta bulunulan Müdafaa-i Hukuk Heyet-i Merkeziyelerini haberdâr etmek lüzumu da bildirildi (Vesika: 177).

Efendiler, Salih Paşa’nın, İstanbul’a avdeti üzerine, 21 Teşrinievvel tarihli protokolda mezkûr olan ve mühim olduğunu ma’rûzâtım sırasında işaret eylediğim nokta üzerinde, yani Meclis-i Mebusan’ın mahall-i ictimâı hakkında, hükümetle aramızda münakaşa başladı. Hükümetin Cemal Paşa vasıtasıyla yazdıkları, bizim dermeyan ettiğimiz mütâlaat bir defa daha mütâlaaya değer itikadındayım. Bu muhhaberâtımızın esasını Büyük Millet Meclisi’nin ilk ictimâına ait zabıtnamede görebileceğiniz cihetle burada, ondan tekrar bahsetmiyeceğim.

Ancak Efendiler, bu husustaki muhaberât ve münakaşât yalnız hükümet-i merkeziye ve Cemal Paşa ile cereyân etmekle kalmıyor. Bütün memleketin ve bilhassa İstanbul’daki teşkilâtımızın, bu meseleye dair nokta-i nazarını anlamak icap ediyordu. Burada, bu cihetlere müteallik bazı ma’lumât arz edeceğim.$kitap$, 1598) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 22, $kitap$Akd-i sulha kadar İstanbul'a ayak basmamaklığımız ve mebus olmamaklığımız tavsiyesi$kitap$, $kitap$İstanbul teşkilâtımızdan 13 Teşrinievvel 335 tarihinde vuku bulmuş olan ilk istimzâc telgrafımıza verdikleri 20 Teşrinievvel 335 tarihli cevapta, “mebusanın İstanbul’da toplanmasında bir mahzur ve tehlike olmadığı, Düvel-i İtilâfiye’nin herhangi bir hareketlerinin cihan-ı medeniyete karşı su-i tesir yapacağının imkân dahilinde görüldüğü” beyanına, yalnız “kuvve-i teşriiye, hâl-i hazır salâhiyetinin tevsiine teşebbüs ederse, zât-ı şâhânenin Meclis’i feshetmeye kalkışması ve muhâliflerin tehlikeli vaziyet almaları, Düvel-i Mütelife’nin de bundan bi’l-istifade, zât-ı devletleri gibi zevâta taarruz etmeye içtisarları muhtemeldir.” haberi ilâve olunuyordu. Bu telgrafın nihayetinde, “bizim akd-i sulha kadar İstanbul’a ayak basmamaklığımız ve mebus olmamaklığımız” tavsiye olunuyordu (Vesika: 178, 179).

İstanbul’da teşkilât merkezimizden Kara Vasıf Bey’in gizli ve Şevket Bey’in açık imzasıyla aldığımız 30 Teşrinievvel 335 tarihli şifrede teşkilâtımıza mensup olanların mütâlaatı birçok zevâtın mütâlaalarıyla takviye edilmekte idi. Bu şifrenin birinci maddesi şöyle başlıyordu: “Ahmet İzzet Paşa, Sadrazam, Harbiye Nâzırı, Erkân-ı Harbiye Reisi, Nafia Nâzırı ve programlara bi-hakkın sadık ve hâdim olan ve sadakatiyle beraber mühim de bir kuvveti bulunan Göz Tâbibi Esat Paşa ile ayrıca Rauf Ahmet Bey ve sâir zevâtla gerek talepleri ve gerek münasebet itibarıyla görüştüm. Bütün efkârın ittihâd ettiği noktalar ber-vech-i âtidir:”

Bundan sonra, bütün efkârın müttehid olduğu noktalar hulâsa ediliyordu:

1) Meclis-i Mebusan’ın suret-i mutlakada İstanbul’da ictimâı zarurîdir. Yalnız biz İstanbul’a gitmemeliyiz. Sadrazam Paşa, Meclis’in İstanbul’da huzur-ı vicdan ile ittihâz-ı karar eyleyebileceğini, ecânibden söz alarak vaad etti. Fakat yalnız, bizim için temînat almak mümkün olamayacağından mebus olurlarsa, mezun olarak veyahut mebus olmayarak daha âli, mahbûb-ı kulûb kalmaları muvâfık olur deniliyordu.

Bir (b) fıkrasında, “zaten hükümet, akdedilecek muâhedede temsil-i nisbîyi ekalliyetlerin hukuku namına kabule mecburdur. Şu halde Meclis-i Millî’nin, ekalliyetlerin de yeniden iştiraki için dağıtılıp tekrar toplanması mehafilce katiyetle ümit edilmektedir.” gibi yeni bir ma’lumât veriliyordu.

Bir (c) fıkrasında da “hükümet hakikaten hüsn-i niyet sahibi ve müstağnidir.” temînatı okunuyordu.

2. maddede de: “Mümkün mertebe sosyalist, birkaç temiz Hürriyet ve İtilâfçı ilh... çıkarmak” gibi bizim anlayamayacağımız muğlak ve müşevveş bir zihniyetin ifadesine tesâdüf ediyorduk. Ondan sonra:

3. maddeyi: “Hükümeti müşkilâta düşürmemek.”

4. maddeyi de: “Bize zararı dokunacakları her suretle temîn ederek elde etmek istiyorum. Her taraf da bana bunu tavsiye ediyor. Meselâ Refi Cevat, sosyalistler gibi” mütâlaaları teşkil ediyordu (Vesika: 180).

1 ve 4 Teşrinievvel [edit: kaynakta böyle yazılı ancak Teşrin-i Sani olmalı, tarihler tutmuyor] 335 tarihlerinde İstanbul’daki teşkilâtımıza uzun mütâlaa ve tahlilleri hâvi cevaplar verdik. Bu cevaplarımızda ez-cümle:

“Mebusanın İstanbul’da ictimâı tamamen tehlikeli ve mahzurludur.” dedik ve izah ettik. Cemal Paşa vasıtasıyla hükümete bildirdiğimiz mütâlaaları hulâsa eyledik. “Bizim için mevcut tehlikenin, bütün milletvekilleri için vârid olduğunu” isbâta çalıştık. “Bizim, seyirci mevkiinde kalmamız, behemehâl arzu buyuruluyorsa esbâb-ı mûcibesiyle” iş’ârını talep ettik (Vesika: 181).

Yalnız, Kara Vasıf Bey’e hitap olan telgrafnamede:

“Ahmet İzzet Paşa Hazretleri, esasen harekât-ı milliyenin İstanbul’da katliâma sebep olabileceği zannında idi. Sözlerinin mesmû olması, evvel emirde bu i’tikadlarının tebeddül edip etmediğini bilmekle kaimdir. Harbiye Nâzırı Cemal Paşa Hazretlerine gelince, müşarünileyhin de mütereddid olduğu mechûlünüz değildir. Abuk Paşa da aynı evsâf ve hâlet-i ruhiyededir. Göz Tâbibi Esat Paşa hakkında kat’î bir fikrim yoktur. Yalnız bazıları bu zatı son derece mahdûdü’l-fikr, pek fazla haris-i şan ü şöhret gösteriyorlar. Velhâsıl azim ve fikirlerinde istikrar ve isabet mevcut olmayan ve İstanbul’da düşman tazyiki altında düşünen ricâl ve zevâtın nasâyihi şâyân-ı tetkiktir.” dedikten ve mevzu-i bahis, mahall-i ictimâ hakkında tekrar muhtemel mehâlik ve mehâzîri saydıktan sonra “asıl şâyân-ı istigrab nokta, bizi, malûmü’l-esâmi iki üç kişiyi temînde izhâr-ı acz eden hükümetin, diğer mebusları nasıl vikaye edebileceği meselesidir.

Bizde, yavaş yavaş hâsıl olmaya başlıyan fikir ve kanaat, maalesef ecnebiler değil belki onlardan ziyade hükümet ricâl-i hâzırası ile zevât-ı sâireden bazılarının, bizi, mahzurlu addeylemekte olmalarıdır.” dedik.

Bundan sonraki fıkraların birinde: “temsil-i nisbînin kabûlü zarureti karşısında meclis dağıtılmasını şimdiden düşünen bir muhîtte Meclis-i Mebusan’ın toplanılmaması lüzumu tabii görülmek iktiza eder.” zannını ifade ettik.

Bir fıkrada da hükümetin müstağni bulunduğu kaydından bir şey anlayamadığımızı işaret ederek “gayesinin bizi müşkil zamanlarda yalnız bırakmak mıdır?” sualinden sonra, onların bir fikirlerine cevap olarak da “muhâliflerin mevki-i iktidara geçmesinden korkmak faide vermez. Binâenaleyh, bundan dolayı tebdil-i meslek ve meşrep edilemez.” dedik (Vesika: 182).

Efendiler, bu muhaberâttan ve bu muhaberâtta dermeyan olunan mütâlaattan sühûletle istinbât olunmakta idi ki bizim, İstanbul’daki teşkilâtımız serâmedânı, hükümet ricâlinin, şunun bunun mütâlaalarına zebûn kalmışlar ve artık porte-parole olmaktan başka bir vazife ifa etmiyorlardı.

İşte diğer bir şifre telgrafname ki 6 Teşrinisani 335 tarihinde yazılıyor fakat şifrenin metnini Kara Vasıf Bey’in mütâlaası ve imzası teşkil ediyor ve Harbiye Nâzırı Cemal Paşa imzasıyla geliyordu. Bu şifrede, yine mahall-i ictimâdan bahsolunarak bilhassa: “Evvelâ mehâzîr-i siyasiye var. Sâniyen mehâzîr-i idariye var, sâlisen de imkân-ı ictimâ yoktur... Zaruret, hisse hâkim olmalıdır... Muvâfık cevâbınızı âcilen Kabine’ye iş’âr buyurunuz” sözleriyle tazyik yapılıyor ve “Japon Rıza Bey’le pek yakında iyi haberlerle size mülâki olacağım” tebşîrâtında bulunuluyordu. “Sulh ü selâmeti tamamen kazandık demektir. Millî Türk, keza bizim. Millî Ahrar’ı yıkıyoruz. Millî Kongre yola gelecek” cümlesiyle de iyi haberlerin nelere, ne gibi vâhi şeylere müteallik olduğunu işarette istical ediliyordu (Vesika: 183).

Kara Vasıf Bey’e, 7 Teşrinisani 335’te, serian Sivas’a gelmesini yazdım.

Kara Vasıf Bey’in, yine aynı meseleye mütedâir gönderdiği 19 Teşrinisani 335 tarihli şifresinde uzun mütâlaatına istinâd ettirdiği muhakeme ve mantığını şu cümlede hulâsa ediyordu:

“Kuvâ-yı Milliye ile hem-fikir olan Meclis, pâdişâha karşı ilân-ı husûmet eylerse, Anadolu kimin arkasından gider?!... Kuvâ-yı Milliye’ye mi tâbi olsun?!... Meclis’i Anadolu’da toplamak fikrinden feragat bir farîza-i vataniyedir...” (Vesika: 184).

Kumandanlarla fikir müdavelesi

Efendiler, çok mühim olan bu mahall-i ictimâ meselesine hôd-be-hôd karar vermek ve bu kararı millete ve intihap olunan mebuslara tatbik ettirmek pek hatar-nâk olurdu. Bu sebeple çok dikkat ve hassasiyetle bütün hususî, umumî efkâr ve hissiyâtı tetebbu etmek, temâyül-i hakikiyi anlıyarak kabil-i icrâ kararı bulmak zarureti karşısında bulunuyordum.

Bir taraftan, gördüğünüz gibi İstanbul ricâliyle muhabere ederken, bir taraftan da muhtelif vasıtalarla efkâr-ı umumiyeyi istimzâc ediyordum. Vereceğim kararın temîn-i tatbiki için ordunun nokta-i nazarını almak da pek mühimdi. Bu sebeple daha Teşrinievvel’in 29’unda, On Beşinci, Yirminci, On İkinci ve Üçüncü Kolordu Kumandanlarını Sivas’ta bir ictimâa davet ettim.

Diyarbekir’deki Kolordu Kumandanı’na, Edirne’deki Kolordu Kumandanı Cafer Tayyar Bey’e, Bursa’da Yusuf İzzet Paşa’ya, Balıkesir’de Kâzım Paşa’ya, Bursa’da Bekir Sami Bey’e de “kendilerini bu’diyet-i mesafe ve vaziyet-i hususiyeleri icabı davet etmediğimi ve mukarrerâtı bildireceğimi” yazdım (Vesika: 185, 186).

Efendiler, davet olunan kumandanlardan, Salâhattin Bey zaten Sivas’ta idi. Kâzım Karabekir Paşa Erzurum’dan, Ali Fuat Paşa Ankara’dan ve Konya’daki Kolordu Kumandanı’nın cephe ile bazı mühim vaziyetleri bizzat halli lâzım geldiğinden ona vekâleten Erkân-ı Harbiyesi Reisi Şemsettin Bey Konya’dan gelip Sivas’ta toplandılar. Heyet-i Temsiliye’ye dahil olan ve olmayıp da refakatlerinden istifade olunan zevât ile ve kumandanların iştirakiyle, 16 Teşrinisani 35 günü müzâkerâta başladık. Rûzname-i müzâkerâtımız şu üç noktaya münhasır olacaktı:

Meclis-i Mebusan’ın mahall-i ictimâı.

Ba’de’l-ictimâ Heyet-i Temsiliye ve teşkilât-ı milliyenin alacağı şekil ve tarz-ı faaliyeti.

Paris Sulh Konferansı’nın hakkımızda müspet veya menfî bir karar vermesi haline karşı tarz-ı hareket.

Dört aykırı nokta-i nazar ve aldığımız karar

Efendiler, bu tarihe kadar cemiyet heyet-i merkeziyelerimizden vâki olan istilâmatımıza vürûd eden cevaplar, dört nokta-i nazara ayrılıyordu.

1. nokta-i nazara göre: Meclis-i Mebusan’ın hariçte ictimâı muvâfık görülüyordu.

2. nokta-i nazara göre ki, bu nokta-i nazarı serd edenlerin başında Erzurum, Trabzon, Balıkesir ve bütün Karesi, Saruhan heyetleri bulunuyordu; İstanbul’da... İstanbul’daki ricâl ve zevâtın hemen kâmilen bu fikirde olduğunu biliyoruz. Pâdişâh’ın arzusu, hükümetin ısrarı da bu idi.

3. nokta-i nazar ki, Trakya-Paşaeli’nin fikri idi: İstanbul civarında...

4) Bir kısım heyet-i merkeziyeler de Salih Paşa’nın, kanaat-i zâtiyelerine istinâden hükümetin muvafakati halinde, hariçte ictimâda bir mahzur görmüyorlardı

Efendiler, hükümet-i merkeziye ve onun yardakçılarının, efkâr-ı umumiyeyi ne derece teşettüt ve teşevvüşe uğratmış olduğunu, milletin izhâr ettiği bu ihtilâf-ı efkârdan sühûletle anlamak kabildir.

Artık bunun üzerine ısrarın, muzır netâyic vereceğine hükmetmek de müşkil değildir.

Şimdi, 16 Teşrinisani 335’ten 29 Teşrinisani 335 tarihine kadar günlerce devam eden müzakere ve münakaşattan çıkan netâyic ve mukarrerât zabtını aynen nazar-ı ıttılâ-ı âlilerinize arz ediyorum:

1– Meclis-i Millî’nin İstanbul’da ictimâındaki mehâzîr ve mehâlike rağmen, hükümet-i seniyenin hariçte ictimâına adem-i muvafakati yüzünden ve memleketi buhrana dûçâr etmekten ictinâben, İstanbul’da ictimâı zarureti kabul edildi. Ancak âtideki tedâbîrin ittihâzı lüzumu takarrür etti:

a) Bi’l-umûm mebusları vaziyet hakkında tenvîr ile münferiden mütâlaalarını talep etmek.

b) Mebuslar, İstanbul’a gitmeden evvel Trabzon, Samsun, İnebolu, Eskişehir ve Edirne gibi mahallerde kısım kısım toplanarak Meclis-i Millî’nin İstanbul’da ictimâına nazaran gerek İstanbul’da ve gerek hariçte alınması lâzım gelen emniyet tedâbîrini ve programımızın esâsâtını müdafaa edecek kuvvetli bir grubun vücuda getirilmesi esbâbını tezekkür ve teemmül eylemesi.

c) Teşkilât-ı cemiyeti sür’atle teşmil ve tarsîn için kolordu kumandanlarının, mıntaka kumandanları ve ahz-ı asker rüesâsı vasıtasıyla delâlet-i seria-i fiiliyede bulunmaları.

d) Bi’l-cümle rüesâ-yı memûrîn-i mülkiyeden her ihtimale karşı teşkilât-ı milliyeye sadakatte bulunacaklarına dair söz almak ve kendilerinin vesâit-i mevcudeleriyle teşkilât-ı cemiyeti, taazzuv ettirmeye sür’at-i tevessüllerini talep etmek.

2– Meclis-i Millî İstanbul’da ictimâ ettikten sonra mebusan, emniyet ve serbestî-i tâm ile vazife-i teşriiye ifa eylemekte olduklarını teyid edeceği güne kadar Heyet-i Temsiliye, şimdiye kadar olduğu gibi hariçte kalarak vazife-i milliyesine devam edecektir. Ancak bi’l-cümle livalardan ve mebus olan zevâttan intihap edilmek üzere birer ve vilâyet ve müstakil livalardan ikişer zatın, nizamnamenin sekizinci maddesine istinâden Heyet-i Temsiliye azası olarak Eskişehir kurbunda cem’ edilerek, vaziyetin tavzîhi ve Meclis-i Mebusan’da suret-i hareketin takriri tezekkür edilecektir. Bu sebeple Heyet-i Temsiliye dahi mahall-i mezkûre intikal edecektir. Bu ictimâı müteakib Heyet-i Temsiliye suret-i münasibede takviye olunduktan sonra diğer zevât İstanbul’a Meclis-i Millî’ye gideceklerdir. Heyet-i Temsiliye’nin vazifeye devam ettiği müddetçe teşkilât-ı milliyenin şekil ve tarz-ı faaliyeti, nizamnamede münderic olduğu gibi olacaktır.

Meclis-i Mebusan, emniyet-i mutlaka içinde bulunduğunu teyid ettiği zaman Heyet-i Temsiliye, nizamnamede mevcut salâhiyetine istinâden, umumî kongreyi ictimâa davet ederek on birinci madde mûcibince cemiyetin alacağı vaziyet-i âtiyenin takarrürünü kongrenin kararına terk edecektir. Kongrenin mahall-i ictimâı ve suret-i in’ikadı, o zamanki ahvâl ve icâbata tâbi olacaktır. Kongrenin davet olunduğu zaman ile in’ikadı arasında geçecek müddet zarfında Heyet-i Temsiliye, hükümet-i merkeziye ve Meclis-i Mebusan riyâseti ile mecburiyet-i kat’iye görmedikçe münasebat-ı resmiyede bulunmaz.

3– Paris Sulh Konferansı, hakkımızda menfî bir karar verdiği ve hükümet ve Meclis-i Millî’ce kabul ve tasdik edildiği halde vesâit-i seria-i münasibe ile irâde-i milliye bi’l-istimzâc nizamnamede musarrah olan esâsâtın istihsaline çalışılacaktır.

Mebuslara verilen talimat

Efendiler, bu mukarrerât mûcibince, mebusları tenvîr için verdiğimiz ma’lumât ve talimatı aynen arz edeceğim.

İntihap olunan mebuslara iblâğ edilen ma’lumât ve talimat şudur:

Madde 1– İstanbul’un Düvel-i İtilâfiye ve bilhassa İngiliz Kuvâ-yı berriyesinin taht-ı işgalinde ve Kuvâ-yı bahriyesinin taht-ı muhasarasında olduğu ve Kuvâ-yı inzibatiyesinin ecânib elinde ve muhtelit bir surette bulunduğu malûmdur. Bundan başka, Rumların kendilerinden İstanbul mebusu namıyla kırk kişi intihap ettikleri ve Atina’dan gelmiş Yunan rüesâ ve kumandanları taht-ı idâresinde olmak üzere hafî polis ve kuvve-i ihtilâliye teşkilâtı yaparak, devletimize ân-ı lâzımında âsi bir vaziyet alacakları tahakkuk etmiştir. Hükümetin İstanbul’da maa’t-teessüf mukayyed olduğunu itiraf eylemek mecburiyeti vardır. Bu esbâbdan nâşi, Meclis-i Millî’nin mahall-i ictimâını münakaşa etmek gibi bir mesele tahaddüs eylemiş bulunuyor. Meclis-i Millî İstanbul’da in’ikad eylediği takdirde, mebusanın ifa edecekleri vazife-i vataniye nazar-ı dikkate alınırsa, mehâlike ma’rûz kalmalarından cidden tevahhuş olunur. Fi’l-hakika, İtilâf Devletleri’nin mütareke ahkâmını bozarak ve sulhun takarrürüne intizâra lüzum görmeksizin, vatanımızın aksâm-ı mühimmesini işgal ve anâsır-ı Hıristiyaniye’ye hukukumuza tecavüz fırsatını bahşeylemek suretiyle, vuku bulan hak-şikenâne muâmelâtını tenkid ve red ile tamamiyet-i mülkiye ve masûniyet-i istiklâlimizi azimkârâne bir surette talep ve müdafaa edecek olan heyet-i mebusanın dağıtılması ve azasının tevkif veya iclâ edilmesi müsteb’ad değildir. Kars’ta in’ikad eden İslâm Şura-yı Millî’sine İngilizlerin yaptıkları gibi intihâbata iştirak eylememiş olan anâsır-ı Hıristiyaniye’nin ve onlara peyrev olan İngiliz Muhipler ve Nigehbân Cemiyetlerinin, bu hususta düşmanların âmâlini tervîcen her türlü fenalığa tasaddi eyleyebilecekleri de vârid-i hâtırdır. Binâenaleyh Meclis-i Millî’nin İstanbul’da ictimâı, Meclis’ten intizâr olunan vazife-i ciddiye ve tarihiyenin ifasını akîm bırakacağı ve Meclis-i Millî, devlet ve milletin timsal-i istiklâli olduğundan ona vurulacak darbe ile istiklâlimizin de rahnedar edileceği müstağni-i arzdır. Kabine namına Amasya’da Heyet-i Temsiliye ile müzâkerâtta bulunan Bahriye Nâzırı Salih Paşa Hazretleri dahi bu hakayıkı derpîş ile Meclis-i Millî’nin İstanbul’un haricinde emin bir mahalde ictimâı lüzumuna vicdanen ve fikren kanaat hâsıl etmiş ve bu husustaki muvâfakatini imzası tahtında teyid eylemiştir. Meclis-i Millî’nin düşman tesirinden âzâde ve emniyet-i mutlakayı hâiz bir mahalde ictimâı halinde, İstanbul’da ictimâına nazaran mutasavver bi’l-cümle mehâzîr bertaraf edilmiş olacağı gibi makam-ı hilâfet ve saltanatın tehlikede bulunduğunu cihan efkâr-ı umumiyesine ve be-tahsis âlem-i İslâm’a fiilen ihsâs etmiş olacak ve istiklâl ve mevcudiyet-i milliyemizin aleyhinde sudûru me’mul bir karar karşısında vezâif-i milliye ve vataniyesini ifaya kadir bir halde bulunacak ve İtilâf Devletleri nazarında Meclis’in mukadderât-ı millete tamamen hâkim bulunduğu daha bâriz bir surette izhâr olunabilecektir. Meclis’in hariçte ictimâında vârid-i hâtır olan mehâzîr ber-vech-i âtidir:

Bedhâhân, İstanbul’dan vazgeçildiği tarzında muzır bir propagandaya fırsat bulacaktır. Hükümet, İstanbul’da olduğu gibi Meclis’le temas ve irtibatında mazhar-ı suhûlet olamayacaktır. Meclis’in merasim-i iftitâhiyesi, zât-ı şâhâne’yi seyahat külfetine ma’rûz bırakmamak maksadıyla, tevkil buyuracakları bir zat vasıtasıyla olabilecektir. İşte bu mehâzîre istinâden hükümet-i hâzıra Meclis-i Millî’nin hariçte küşâdına muvâfakat eylememiştir. Bu adem-i muvâfakat yüzünden mehâzîr-i mevcudeye, âtideki mahzurlar dahi inzimam eylemekte bulunmuştur:

Meclis-i Millî’nin kanunî bir şekilde ictimâı, Meclis-i Mebusan ve Â’yân’ın aynı zamanda ve aynı mahalde bulunmasına vâbeste olduğundan hükümetin hariçte tensîb edeceği bir mahalde ictimâa muvâfakat etmemesi yüzünden Meclis-i A’yân ve hükümet, hariçteki ictimâa icâbet etmeyecek ve zât-ı şâhâneye usûlü dairesinde Meclis’i küşâd ettirmiyecektir.

Buna nazaran, Meclis-i Millî’nin hariçte ictimâına kanunen imkân kalmayıp İstanbul’da in’ikadı mehâzîr-i ma’rûzaya rağmen zaruret hükmüne girmiş bulunuyor. Mebusan-ı kirâm İstanbul’a gitmekte tereddüt gösterip hariçte kendiliklerinden toplandıkları takdirde, vücuda gelecek bu ictimâ bi’t-tabi Meclis-i Millî’nin ma’lûm olan mahiyet-i teşriiyesi şeklinde olamaz. Belki milletin mevcudiyetini, âmâlini, istiklâlini temsil ve mukarrerâtı hakkında verilecek hükümleri tenkid ve millete istinâden reddedebilecek bir ictimâ-i millî şeklinde olabilir. Bu takdirde, Meclis-i Millî de bi’t-tabi İstanbul’da in’ikad etmemeye mahkûm kalır. Bu tarz-ı hareket, hükümetin itiraz ve aleyhinde tedâbîr-i zecriyeyi ve bi’n-netice milletle hükümet-i merkeziye arasında inkıta-ı münâsebâtı mûcib olması da vârid-i hâtırdır. Mebusanın bir kısmının İstanbul’a gitmesi ise bu bâbdaki mahzuru tezyîd edebilir.

Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti bâlâda serd olunan bi’l-cümle hususâtı nazar-ı dikkat ve münakaşadan geçirdikten sonra, Meclis-i Millî’nin İstanbul’da ictimâı zaruretine karşı, vaziyetten bi’l-cümle mebusları haberdâr ederek her birinin mütâlaa ve nokta-i nazarlarını istihsal eylemeyi vazife addetmiştir. Bundan başka İstanbul’da Meclis-i Millî’ye dahil olmadan evvel, mebusîn-i kirâmın, suhûlet-i ictimâ nazar-ı dikkate alınarak bazı mevkilerde toplanıp âtideki hususâtı tezekkür ve netâyic-i müzâkerâtı tevhîd maksadıyla Heyet-i Temsiliye’ye bildirmeleri lüzumlu görülmüştür. Tezekkür olunacak hususât şunlardır:

a) İstanbul’da ictimâ zaruretine karşı İstanbul’da ve haricen umum vatanda ittihâz olunması lâzım gelen tedâbîr ve tertibât;

b) Meclis-i Mebusan’da vatanın tamamîsini ve devlet ve milletin istiklâlini tahlîsten ibaret olan gayeyi muhafaza ve müdafaa için müttefik ve azimkâr bir grup vücuda getirmek esbâbının teemmülü.

Mebusanın mezkûr hususâtta müdâvele-i efkâr için toplanmaları münasip görülen mevâki şunlardır:

Trabzon, Samsun, İnebolu, Eskişehir, Bursa, Bandırma, Edirne.

Madde 2- Birinci maddeyi aynen mıntaka-ı âlilerinde bulunan mebuslara tebliğ ile evvelâ; Şahsî mütâlaalarını, sür’at-i mümkine ile istihsal ve bilâ-ifâte-i ân Heyet-i Temsiliye’ye iblâğ ve mıntaka-i âlilerindeki heyet-i merkeziyelere de ita ile bu hususta faaliyetlerinin temîni.

Saniyen; mıntaka-i âlilerindeki mebusların birinci maddede tasrih olunan mevâkide ictimâlarını teshîl ve temîn ile netice-i müzakerelerinin Heyet-i Temsiliye’ye iblâğı için iktiza eden tertibât ve tedâbîrin ahzı müsterhamdır.

Mıntaka-i âlileri dahilinde mebus olup hâlen İstanbul’da bulunanların İstanbul’a karîb ictimâ mahallerinden birine, daire-i intihâbiyelerince davet ettirilmesi lâzımdır.

Teşrinievvel 335'te mühim dahili işler

Efendiler, 335 senesi Teşrinievvel’ine ait olup temas etmek istediğim bazı hususâtı da birkaç kelime ile hulâsa etmeme müsaadenizi ricâ ederim.
İzmir vilâyeti dahilinde taht-ı işgalde bulunan İslâm ahaliye zulüm ve katl tatbik olunuyordu. Bunun için Düvel-i İtilâfiye mümessilleri nezdinde müessir teşebbüslerde bulunmasını hükümetten ricâ ettik. Yunanlıların zulüm ve i’tisâfı devam ederse mukabele-i bilmisle mecbur kalınacağını da bildirdik. İzmir fecâyii üzerine İstanbul’da bir miting akdedilmek istenmişti. Buna mümânaat edildiği istihbâr olunması üzerine, Cemal Paşa’nın nazar-ı dikkatini celp ettik.

Anzavur, Bandırma havalisinde hainâne ve caniyâne ef’âle başlamıştı (Vesika: 187). İzâle-i mazarratı için ve Karabiga ve Bandırma taraflarına çıkan Nigehbân Cemiyeti’ne mensup zâbitler hakkında Balıkesir’de Kâzım Paşa’ya ve daha bazı münasebettar olanlara yazdık. Otuz kadar Nigehbâncı zâbitin de bir ecnebi işgaline zemin hazırlamak için, Hıristiyanlara karşı hareket etmek üzere Trabzon ve Samsun’a çıkacaklarını istihbâr ettik. Derhal K.O. 15’in ve Canik Mutasarrıfı’nın nazar-ı dikkatlerini celp ettik.

Malûm-ı âlileridir Maraş, Urfa, Ayıntap’ta bidayette İngiliz kıtaatı vardı. Bu kıtaatı Fransız askerleri tebdil etti. Bu münasebetle tekrar işgali men’e çalıştık. Vukuundan sonra da evvelâ siyasî, ba’dehu fiilî teşebbüsâta geçtik.

Bozkır’da, yeniden mühimce bir kıyâm çıktı. Onun itfâsı için muhtelif tedbirlere tevessül ettik. Maraş ve Ayıntap’a Kılıç Ali Bey’i ve Kilikya mıntakasına da Topçu Binbaşısı Kemal ve Yüzbaşı Osman Tufan Beyleri göndererek ciddî teşkilât ve teşebbüsâta geçtik.

Efendiler, bu münasebetle hatırıma gelen bir noktayı da arz etmiş bulunayım: Sivas Kongresi’nden sonra, kongreler nizamname ve beyannamelerinden başka, Heyet-i Temsiliye mes’ûliyeti üzerine alarak Sivas Kongresi Nizamnamesi’ne lâhika olmak üzere, “Müdafaa-i Hukuk Cemiyeti Teşkilâtı Nizamnamesine Lâhikadır (1)” serlevhalı, yalnız alâkadârâna mahsus ve mahremdir kayıtlı, millî teşkilât-ı müsellahaya mahsus hafî bir talimat tanzim etti. Düşmanla temasta bulunulan mahallerde bu talimata göre müsellah müfrezeler, kıtâlar teşekkül etti (Vesika: 188).$kitap$, 1889) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 23, $kitap$Ali Rıza Paşa Kabinesi fikrinde musir$kitap$, $kitap$Efendiler, 2 Teşrinisani’de, Harbiye Nâzırı Cemal Paşa’dan aldığım bir şifre telgrafnamede: Zaten az olmayan dedikodulara biri daha ilâve olundu. Ziya Paşa’nın, Ankara’ya kadar gitmemesi müzaheret buyurulan hükümetin kesr-i nüfûzundan başka bir manaya delâlet edemez. Bu meselede hükümet fikrinde musırdır.” denilmekte ve bunun cevâbının sür’atle beklenilmekte olduğu bildirilmekte idi. Ziya Paşa’nın gönderilmemesi hakkındaki ricâmıza hükümet iltifat etmemişti. Ziya Paşa’yı memur ve i’zâm eylemişti. Ziya Paşa, Eskişehir’e kadar gelmiş ve oradan mezuniyet alarak geri dönmüştü.

Cemal Paşa, aynı telgrafnamesinde “Bozkır hadisesinden dolayı matbûata tebliğ buyurulan beyannamenin tarzını hükümet aramızdaki itilâfa mugayir görmektedir.” diyordu. Halbuki böyle bir beyannamemiz yoktu.

Cemal Paşa’nın bu telgrafına şu cevâbı verdik:

C: 2. XI.35 tarih 501 numaralı şifre:

Hükümetle teşkilât-ı milliye arasında samimî bir itilâf, hakikî bir vahdet esası kabul eyledik. Zât-ı devletleri vasıtasıyla pek mühim bir istirhamımız var idi. O da maksad-ı meşrû’ teşkilât-ı milliyeyi halelden vikaye için bi’l-cümle rüesâ-yı memûrînin bu nokta-i nazardan intihâbı, muhâlif olanların tebdili idi. Bunlara ait mükerrer istirhamatımıza cevap alamadık. Trabzon, Diyarbekir Valileri, Antalya Mutasarrıfı hakkında ne yapıldığını henüz bilmiyoruz. Bilakis vaziyet-i mahalliyeyi tetkik etmeksizin, Dahiliye Nezareti Konya’ya gayet zayıf, âciz, Muhibler Cemiyeti azasından Suphi Bey’i vali olarak gönderdi. Dahiliye Nâzırı’nın bu mesâilde bizimle hiçbir temas ve münasebet kabul etmediği, adeta teşkilât-ı milliyeye muhalefetkâr hareket eylediği zehâbı hâsıl oluyor. Bu fikrimizde yanılıyorsak tashih ve tenvîrimizi ricâ ederiz. Ankara Valisi Ziya Paşa’nın, arzusu ile mezuniyet aldığını arz etmiştim. Tabii yine kendisi, resmen Ankara Valisi addolunmaktadır. Fakat arz ettiğim noktadaki şek ve zan izâle olununcaya kadar, Vali-i müşarünileyhin mezuniyetten istifadeye devam eylemesi en hayırlı şekil olarak kabul olunmalıdır. Polis müdüriyetinin elân Nurettin Bey gibi bir zat elinde bulunmakta olması, zât-ı devletinizin de bu pek mühim noktaya karşı lâkayt davranmakta olduğunuza dair bir fikir vermektedir. Halbuki bu tesamühün neticesi hem hükümete, hem de teşkilât-ı milliyeye muzır olacaktır. Heyet-i Temsiliye’mizin teşkilât ve vahdet-i milliyeyi ihlâl edecek en ufak bir hale karşı müsamahakâr davranamıyacağını elbette mazur görürsünüz.

Bozkır hadisesi hakkında, Heyet-i Temsiliye tarafından, matbûata bir beyanname verilmemiştir. Bunda bir yanlışlık olacaktır. Muhtemeldir ki bu iş’ârât, İrade-i Milliye gazetesinin istihbâratı olacaktır. Heyet-i Temsiliye’nin bir gazeteyi sansüre salâhiyeti olmadığı malûm-ı samileridir. Maahaza, celb-i nazar-ı dikkat olunmak üzere bu ajans muhteviyâtında hükümetle aramızdaki itilâfa mugayir görülen nikatın izah buyurulmasını istirham eyleriz.

Heyet-i Temsiliye’nin murahhası ve harekât-ı milliyenin mürevvici olduğunu iddia eden Cemal Paşa’nın telgrafımıza cevâbı şudur:

Mustafa Kemal Paşa Hazretlerine: Beyanname-i resmîde yazıldığı vechile, hükümet-i hâzıra böyle bir zamanda, mahzâ vatan ve memlekete hizmet emeliyle azîm mes’ûliyeti deruhde etmiş ve bu vazifesini ifa için kemâl-i bî-tarafî ve hulûs ile hareket etmekte bulunmuş olduğundan, nikat-ı âtiyenin izahına lüzum-ı acil hâsıl oldu:

Evvelen mebusan intihâbına anâsır-ı gayr-i Müslime iştirak etmediği gibi fırak-ı muhtelife dahi elyevm müctenib vaziyettedir. Fırak-ı muhtelife, memlekette iki hükümet mevcut olduğunu ve intihâbatın bî-tarafâne icrâ kılınmadığını sebep olarak göstermekte ve anâsır-ı gayr-i Müslime’nin dahi bi’l-âhire bu sebebe mebni iştirak etmediğini dermeyan eylemesi pek melhuz bulunmakta... İntihabatın daire-i selâmette icrâ olunmadığına dair şikâyet ve mesmûat tevâli ederek, mehafil ve matbûat-ı ecnebiyeye kadar, münakistir. Meclis-i Mebusan, milletin aksâm-ı muhtelifesini temsil etmediği ve bâ-husûs Kuvâ-yı Milliye’nin tesirâtı ile teşekkül eylediği takdirde, bunun enzâr-ı cihanda ne suretle telâkki edileceği muhtac-ı izah değildir. Binâenaleyh mebusan intihâbında tazyikat icrasına meydan verilmemesi elzemdir.

Saniyen, tekrarına lüzum olmıyan esbâba mebni, Meclis-i Mebusan’ın, pâyitahttan başka bir yerde ictimâı, dahilen ve haricen envâ-i mehâzîr ve mazarratı dâi olduğundan, Meclis’in behemehâl, İstanbul’da akd-i ictimâ eylemesi, memleketin menâfi-i hayatiyesi icâbatındandır.

Salisen, taşralarda, teşkilât-ı milliye namına bazı kimseler tarafından, umûr-ı hükümete müdahale vuku bulmakta olduğu, iş’ârât ve ihbârât-ı mütevâliyeden anlaşılmakta olmasıyla bu müdâhalâtın acilen ve serian men’i elzemdir.

Hükümet-i hâzıra, şu üç talebinde sâbittir. Başka suretle idâre-i umûr eylemek imkânı mefkuddur.

Cemal Paşa’nın bu iş’ârına –Seryaver Salih Bey tarafından açılacaktır kaydıyla– verdiğimiz cevâbı aynen arz etmek isterim:

C: 4/5. XI. 1919.

Anâsır-ı gayr-i Müslime ile bu vatan ve bu millet için anâsır-ı gayr-i Müslime’den daha muzır olan bazı fırak-ı siyasiyenin intihâbata adem-i iştirakini onların bi’l-iltizâm işâa eyledikleri esbâba istinâd ettirmek elbette doğru olamaz. Anâsır-ı Hıristiyaniye daha teşkilât-ı milliyenin ismi yokken, intihâbata iştirak etmeyeceklerini ilân eyledikleri ma’lûm değil midir? Yaygara koparan fırak-ı siyasiyeye gelince, bunlar yalan söylüyorlar. Çünkü her tarafta intihâbata iştirak etmişlerdir. Ancak beşer, onar kişiden ibaret olan bu fırkaların millet nezdinde bir mevkileri olmadığından ve millet bu defa İstanbul’daki politikacılardan değil, kendi sinesindeki öz vatandaşlardan mebuslarını intihap etmekte olduğundan, kendilerinin muvaffak olamayacaklarını anlayarak telâş ediyorlar. Buna karşı bizim elimizden ne gelebilir? Bu noktadaki hakikatte, kabinenin mütereddid bulunuşu cây-i istiğrâbdır. Bahsolunan tazyik nerede, kimin tarafından ve nasıl vâki olmuştur? Lütfen izah buyurulmalıdır ki, Heyet-i Temsiliye vazifesini ifa edebilsin. Vâhi müddeayâta atf-ı ehemmiyet ederek telâşa düşmek câiz değildir.

Mahall-i ictimâ hakkındaki nokta-i nazarda hükümetin sebatında isabet veya adem-i isabet olduğunu zaman ve vakayi isbât edecektir. Bu bâbdaki son mütâlaatımızın, merakizden alınacak cevaplar üzerine arz edileceğini bildirmiştik.

Teşkilât-ı Milliye namına umûr-ı hükümete, nerede ve kimin tarafından müdahale edilmişse derhal bildirilmelidir ki icap eden muameleye tevessül mümkün olsun. Ancak, Dahiliye Nâzırı Paşa Hazretlerinin şüphe ilham edebilecek tarzdaki muamelelerine nazar-ı dikkat-i samilerini celbe lüzum görürüz efendim.

Dahiliye nâzırının memlekete sevk ettiği nasihat heyetleri

Dahiliye Nâzırı, memlekete birtakım heyetler sevk etmeye kalkıştı. Bunlardan biri de Harbiye Nezareti Sâbık Müsteşarı Ahmet Fevzi Paşa namında bir zatın riyâsetinde, Mahkeme-i Temyiz azasından İlhami ve Fetva Emini Hasan Efendilerden mürekkeb idi.

Heyet-i Temsiliye’miz murahhası olan Cemal Paşa bundan bizi haberdâr eylememişti. 5 Teşrinisani 1919 tarihli bir şifre ile kendisinden bu heyetin maksad-ı i’zâmını sorduk ve “bilhassa Fetva Emini ile Kâmil Paşa Kabinesi zamanında polis müdürü olan zevâtın böyle bir heyetteki hikmet-i vücûdlarının” anlaşılamadığını zikrettik (Vesika: 189).

Efendiler, Fuat Paşa’nın Ankara’da kolordusunun başında bulunmasını istilzam eden esbâb, tezâhür etmeye başladı. Bu sebeplerin mühimmini dahilde, ahalinin tesmim edilmeye başlanması teşkil ediyordu. Dahilî ve haricî düşmanların müttefik mesâisi, Ali Rıza Paşa Kabinesi zamanında, Ferit Paşa zamanındakinden daha çok fazla muvaffak olmaya başlamıştı.

Refet Paşa Salihli ve Aydın cephelerine kumandan olarak gönderiliyor

Balıkesir havalisinde Kâzım Paşa, cephe teşkiline ve vaziyete hâkim olmaya çalışıyordu. Salihli ve Aydın cephelerindeki sevk ve idârenin, askerî bir nokta-i nazara tevfîk edilmesi icâp ediyordu. Buraya, az çok tanınmış bir askerin gitmesi lâzımdı. Elimizde kabil-i istifade, Konya’da bulunan Refet Paşa vardı. Konya’daki kolordunun başına Fahrettin Bey (Müfettiş Fahrettin Paşa Hazretleri) geçmiş bulunuyordu. Binâenaleyh, Aydın Kuvâ-yı Milliye Kumandanlığı’nı deruhde etmek üzere cepheye hareketini Refet Paşa’ya ve Ali Fuat Paşa’nın Ankara’ya avdetini, kendisine yazmıştık.

Refet Paşa’nın, Nazilli’ye muvâsalatı anlaşıldıktan sonra da Erkân-ı Harbiye-i Umumiye Riyâseti’ne gelmiş olan Cevat Paşa’dan, harb-i zâilde tecrübe görmüş genç erkân-ı harplerden müntehap dört, beş zâbitin, Nazilli’de Refet Paşa nezdine i’zâmını ricâ ettim. Bu hususu, Refet Paşa’ya da bildirdim.

Refet Paşa Demirci Efe'nin maiyetine giriyor

Efendiler, Nazilli’ye giden Refet Paşa, Demirci Mehmet Efe’den kumandayı almaya lüzum ve bunda bir faide görmemiş veyahut kim bilir, belki de kumandaya vaz’-ı yed ettirilmemiş? Demirci Efe’nin maiyetinde erkân-ı harp gibi ifa-yı vazife etmeyi daha faydalı ve müreccah görmüş... Refet Paşa bunu bize bildirdi. Mahallî şerâiti yakından görmüş olan bir zatın kararını nakz etmek ekseriya müşkildir. Çünkü ya hakikaten Refet Paşa’nın gördüğü ve tercih ettiği gibi, Efe’nin kumandasını idâme etmekte ve ona muâvin olmakta faide vardı veyahut Refet Paşa o cephenin kumandasına li-sebebin mine’l-esbâb vaz’-ı yed edemiyordu. Her iki ihtimale göre de behemehâl kumandayı al diye emir vermek bî-sûd olurdu.

Asıl garabet, bundan sonra görüldü. Bir müddet sonra Refet Paşa, Nazilli’den gaybûbet etti. Birkaç gün sonra Balıkesir’de olduğunu, birtakım ecnebi zâbitlerle münasebete girip girmemesini bizden sorması vesilesiyle anladık.

22 Kânunuevvel 335 tarihinde verdiğimiz cevapta: “Teşkilât-ı milliyeye mensup olanların, bilhassa Heyet-i Temsiliye’ye dahil âza tanınmış olmak haysiyetiyle kendisinin, hiçbir suretle temasını arzu etmediğimizi bildirdik.” Refet Paşa, tekrar gaybûbet etti. Nihayet bir gün Bursa’dan, Refet imzalı kısa bir telgraf aldık: “İstanbul üzerinden Bursa’ya geldim.”

Bu telgrafın bir türlü mânasını anlamıyordum. Refet Paşa’nın İstanbul ile ne münasebeti vardı? Bir de “Nazilli-Balıkesir-Bursa” yolu İstanbul’dan mı geçer? Bu muammayı bir türlü halledemedim. Nihayet mesele anlaşıldı.

Refet Paşa, Nazilli’yi terk ettikten ve Balıkesir’de Kâzım Paşa’ya uğradıktan sonra Bandırma’ya inmiş, oradan da bir Fransız torpidosuyla İstanbul’a gitmiş, orada bazı rüfekasıyla görüşmüş, ba’dehu Bursa’ya avdet eylemiş...

Efendiler, bu muammayı hâlâ, halledemiyorum. Bunda beni mazur göreceğinizi ümit ederim.

Refet Bey’in, bir İngiliz gemisiyle Samsun’a gelen Salâhattin Bey tarafından tebdil edildiği ve aynı gemi ile Refet Bey’in İstanbul’a avdeti talep olunduğu ve bunun üzerine, gitmeyip istifa eylediği ve İstanbul hükümetinin benim ile beraber kendisinin derdestiyle İstanbul’a i’zamımıza ta’mîmen emir verdiği malûmunuzdur. Bu kadar çok ma’lumâtla bir mechûlü halledememek, cebir bilenlerce pek de mazur görülmezse de benim, bu noktada izhâr-ı acz eylediğimi itiraf ederim. vâkıâ, Ferit Paşa Kabinesi yerine Ali Rıza Paşa Kabinesi kaim olmuştu. Fakat yeni kabinenin vesâit-i istihbâriye ve icraiyesinin evvelkinin aynı olduğu malûmunuzdur.

Efendiler, Refet Paşa’nın bu hafif hareketi, Aydın ve Salihli cephelerinde muntazam ordunun teşkiline kadar, ciddî bir sevk ve idâre tesis edilememesine bâis oldu.

Dahiliye nâzırının şüphe veren halleri

Efendiler, bu garip hikâyeden sonra, vakayii tekrar bıraktığımız noktadan takibe başlayalım:

Cemal Paşa, bizim 5 Teşrinisani 335 tarihli şifremizin bir noktasını anlayamamış, Bâbıâli merkezinden çektiği kısa bir şifre ile şu suretle istîzâh ediyordu: “(Dahiliye Nâzırı’nın şüphe celp edebilecek tarzdaki muamelelerine nazar-ı dikkatinizi celbe lüzum görürüz.) fıkrasından maksat ne olduğu anlaşılamadı. Burasının acilen, muvazzahan iş’ârı!” (Vesika: 190).

Bu kısa istîzâha verdiğimiz cevap biraz uzundur. Sıkılmazsanız, aynen arz edeyim:

C: 8. X1.335 tarih ve 8084 numara.

Dahiliye Nâzırı Paşa Hazretlerinin şüphe ilham eden ef’âl ve harekâtından vârid-i hâtır olanlar, ber-vech-i âti arz olunur:

1– Ankara gibi bazı vilâyetlerde, rüesâ-yı memûrîn-i mülkiyeyi telgraf başına celp ederek Ferit Paşa Kabinesi aleyhinde harekât-ı milliye esnasındaki icrâât müteşebbislerinin ahvâlini, ithâmâtın esbâbını, kanuna derece-i mutabakatini tehditkâr bir surette tahkik.

2– Uzun müddet esir-i firaş iken tifodan vefat eden Tokat Mutasarrıfı’nın esbâb-ı irtihalinin esrarengiz bir vaka telâkki ederek Sivas vilâyetinden şifre ile sorulması...

3– Adliye Nâzırı ile birlikte, Balıkesir cephesinden gelen heyet-i milliye ile hafî mülâkatları esnasında Adliye Nâzırı’nın harekât-ı milliye rüesâsı aleyhinde icrââta imkân olup olmadığını, müşarünileyhin yanında mevzu-i bahis edebilmesi.

4– Hıyanet-i vataniyesi maddeten sâbit olan Sâbık Dahiliye Nâzırı Âdil Bey’in mahrem-i efkâr ve ef’âli bulunan Dahiliye Müsteşarı Keşfi Bey’in, nezaret deruhde buyrulduğu zaman, ilk icrâât-ı milliyetperverâne olmak üzere defedilmesi lâzım gelirken, elân muhafaza edilmesi ve bunun delâletiyle memûrîn-i mülkiye tebeddülâtının icrâ edilmesi.

Tâbiîdir ki bu müsteşarın tayin ettireceği memûrîn pek haklı olarak itimâd-ı millîye mazhar olamaz. Meselâ harekât-ı milliyenin bidayetinden nihayetine kadar bir vaz’-ı muhalefet almış ve nihayet ahali tarafından işten el çektirilmiş ve hasta olması cihetiyle o zaman tevkifi ve teb’îdi cihetine gidilmemiş olan Kayseri Mutasarrıf-ı Sâbıkı Ali Ulvi Bey, evsâf-ı idariyeden büsbütün mahrum ve aceze gürûhundan olmasına rağmen Burdur’a tayin buyrulmuştur.

Kezalik adem-i iktidarından ve Canik livası için gayr-i muvâfık görüldüğünden dolayı arzusunun inzimamıyla, vaktiyle İstanbul’a gönderilen Ethem Bey de Menteşe’ye tayin kılınmıştır. Aydın mutasarrıflığına da sâbık Niğde Mutasarrıfı olup Sivas’a getirilen Cavit Bey tayin olunmuştur. Bunlara rağmen, Konya Vali-i Sâbıkı hain-i vatan Cemal Bey’in adamı olan Antalya Mutasarrıfı, mükerrer mürâcaatlarımıza ve ahalinin feryâdlarına rağmen el'ân yerinde oturuyor.

5– Memûrîn müdüriyeti gibi en mühim makam, bir Ermeni elinde bulunduruluyor.

6– Matbûat müdüriyetinde, ajans vaziyetinde bir tebeddül görülmemektedir.

7– Memleketin mukadderâtını temîn edecek yegâne kuvvet, vahdet-i milliye olduğu ve bunu idâme eyleyecek de teşkilât-ı milliye bulunduğu malûmdur. Bu vahdet ve teşkilâtın, vatanı inkısâmdan kurtarmak, devlet ve milletin istiklâlini temînden ibaret olan gaye-i mukaddesesini bozmaya çalışanlar da İstanbul’daki erbâb-ı mefsedettir. Bunların men’-i mazarratı, ancak kavî ve ciddî bir inzibata mütevakkıftır. Bunun da başlıca çaresi, polis müdürünü namuslu, milliyetperver, muktedir, müteşebbis zevâttan intihap ve tayindir. Halbuki zât-ı samilerince de malûmdur ki bugünkü Polis Müdür-i Umumîsi, sakıt hain-i millet kabinenin ve tevâbiinin yegâne nigehbânıdır. Sait Molla’nın Mister Frew’a yazmış olduğu mektuplar münderecâtından anlaşıldığına göre de bu zat muhâliflere, yani millet düşmanı olanlara bugün bir melce ve penâh teşkil etmektedir. Amasya’da Salih Paşa Hazretleri de bunu tasdik buyurmuşlardı. Halbuki Dahiliye Nâzırı, memleket ve milletin mukadderâtını böyle bir şahsın elinde bırakmakta bir mahzur tasavvur etmiyor, belki faide görüyor demektir. Jandarma Kumandanı Kemal Paşa’nın ise, gerek âmâl-i milliye ve gerekse sizler için muzır bir şahıs olduğu muhakkak iken, elân makamında durması da Dahiliye Nezareti’nin hüsn-i niyetine mi atfedilmelidir?

Ali Rıza Paşa Kabinesi teşkilat-ı milliyeyi düşman teşkilatla, bizi Ali Kemal ve Sait Molla ile bir tutuyor

Efendiler, Harbiye Nâzırı’nın 9 Teşrinisani 335 tarihli bir telgrafı vardı: Onun da muhteviyâtı enteresandır. Bu telgrafnamesinde Cemal Paşa, Kabine’nin fikrini şu noktalar üzerinde teksif ediyordu:

“1–Intihâbatın daire-i selâmette cereyânı,

2–Meclis-i Mebusan’ın İstanbul’da toplanması,

3–Teşkilât-ı milliye namına umûr-ı hükümete müdahale olunmaması hakkında hükümetin tarafınıza evvel ve âhir vâki olan tebligatı kat’îdir.

4–Müteaddid telgrafnamelerinizde dermeyan olunan met â libin de aynı mahiyette –yani müdahale mahiyetinde– olduğu derkârdır.

5– Hükümet, beyannamesinde tesbit ve ilân eylediği bî-taraflıktan ayrılmıyacaktır. Bu cihetle teşkilât-ı milliyeye muhâlif ictihadda bulunanların tazyik ve tecziyesi cihetine gidemez.” Telgrafın nihayetinde şu tehdit vardı: “Şimdiki hal, bir müddetçik daha devam edecek olursa Heyet-i Vükelâ’nın çekileceği muhakkaktır.” (Vesika: 191).

Muhterem Efendiler, bu maddelerin ifade eyledikleri manalar, esasen bütün hakayıkı meydana koymuş bulunuyordu. Kabine, teşkilât-ı milliyeye muhâlif ictihâdta bulunanların memleket ve millete düşman olanlar bulunduğunu kabul etmiyordu. Teşkilât-ı milliye ile düşman teşkilât-ı hainânesini, Ali Kemal ile Sait Molla ile bizi müsavî telâkki ediyordu. Adapazarı, Karacabey, Bozkır, Anzavur hadiselerini efal-i cürmiyeden addetmiyordu.

Cemal Paşa’ya verdiğimiz cevapta, bu noktaları izah ettikten sonra hükümetin his ve temâyülünü açık söyletmek maksadıyla şu cümleyi de ilâve ettik:

“Beyânât-ı vâkıâlarından anladığımıza göre, hükümet-i seniye, teşkilât-ı milliyenin mevcudiyetini ihtimal ki zâid görüyor. Fi’l-hakika keyfiyet bu merkezde olup teşkilât-ı milliyeye ihtiyaç olmaksızın, memleketi tahlîs edecek kuvvete mâlik bulunuluyorsa, ona nazaran esbâbına tevessül edilmek üzere vâzıhan emr ü iş’ârını, arada her türlü su-i tefehhümün izâlesi için arz ve istirham eyleriz.” (Vesika: 192).

Dahiliye Nâzırı Damat Şerif Paşa mütemadiyen millî vahdeti bozmakla, harbiye nâzırı, mümessilimiz Cemal Paşa da hükûmetin icraatını müdafaa ile meşgul

Efendiler, Cemal Paşa’nın, suret-i mahsusada Sivas’a gönderdiği 10 Teşrinisani 335 tarihli ve kendi el yazısıyla olan bir mektubunu da 18 gün sonra –yani 28 Teşrinisani 335 tarihinde– almıştım. Cemal Paşa bu mektubunda, cereyân eden muhhaberâtın taalluk ettiği mesâili, madde madde hulâsa ve her biri hakkında izâhât veriyordu.

Ez-cümle, Meclis-i Mebusan’ın İstanbul’dan başka bir mahalde tecemmu’u meselesinden bahsederken, “bu meseleye Pâdişâh’ın rıza göstermeyeceği tamamen anlaşılmıştır. Kuvâ-yı işgaliyenin, Meclis-i Mebusan’a taarruzlarının, belki devlet-i aliyye için hayırlı neticeler verebileceğini, Amerikalılar ihsâs ve hatta izhâr ettiler ve bu taarruzu ihtimal dairesinde göremediler.” diyordu.

Cemal Paşa, “Kuvâ-yı Milliye ruhuyla mütehassis olmayan memurların kodamanları, işgal ordularına adeta istinâd etmiş vaziyettedirler.” tarzında, sanki bilinmeyen bir ma’lumât da verdikten ve bu ma’lumâtı, “sâbık kabine erkânının ekseri müsteniddir” ma’lumâtıyla itmâm ettikten sonra “meselâ polis müdürünün tebdilinde bu hal tamamıyla tezâhür etti” diye bir de misâl zikrediyor.

Cemal Paşa, Kabine birçok işler yapmayı düşünmüş ise de “esaslı bir teşebbüs için dayandığı kuvvetin ciddiyetine hâlâ inanamadı.” fıkrasıyla bizi ithamdan sonra şu kanaatini serd eyliyordu: “Dahiliye Nâzırı bu kuvvete –yani Kuvâ-yı Milliye’ye– ihtiyaç gösterenlerin başında desem mübâlâğa olmaz.”
Cemal Paşa, mektubuna imza koyduktan sonra yine imzasıyla, mektubuna leffettiği bir hulâsada şu cümle vardı: “Muhâlifler ve ecânib Meclis’in küşâdına mümânaata karar vermişlerdir. Heyet-i Temsiliye de bu mümânaata, mahal münazaasıyla devam ederse işimiz Allah’a kalıyor demektir.” (Vesika: 193).

Efendiler, bu mektup muhteviyâtında ve buna takaddüm eden iş’ârât ile bundan sonra tevali edecek olan mütâlaattaki mantık, muhakeme ve isabet-i nazar hakkında söz söylemeyeceğim. Yalnız bu mektuba, 28 Teşrinisani 335 tarihinde verdiğimiz izâhâtlı cevâbımızın bir fıkrasını aynen nakletmekle iktifâ edeceğim. O fıkra şudur: “Hükümet-i seniyenin esaslı bir teşebbüs için dayandığı kuvvetin ciddiyetine itimâdını münselib gibi gösterilen mevâddı ciddî görmüyoruz.”

Efendiler, Dahiliye Nâzırı Damat Şerif Paşa, tereddütsüz ve ârâmsız vahdet-i milliyeyi bozmak, milleti her gün tevâli ve tevessü etmekte bulunan tecavüzler karşısında sâkit ve âtıl tutacak tedâbîr almaktan geri durmuyordu. Diğer nezaretleri de aynı prensipte harekete müşevvik olduğu gürülüyordu. Meselâ; Eskişehir’de Hamdi Efendi namında bir kadı vardı, Kuvâ-yı Milliye’ye aleyhdâr olduğu için orada duramamış, avdet etmemek üzere İstanbul’a gitmiş ve bu Kadı Efendi yeni kabine tarafından tekrar Eskişehir’e gönderilmiş. Keyfiyetten bahisle mûmâileyhin tahvil-i lüzumu, Mutasarrıf tarafından Adliye Nezareti’ne yazılmış, cevap verilmemiş. Mutasarrıf ve Eskişehir Mıntaka Kumandanı, bu vaziyeti Heyet-i Temsiliye’ye bildirmekle beraber “eğer Nezaret bu iş’ârı nazar-ı itibara almayacak olursa, def’i zarurîdir. İrade ve mütâlaa-i devletleri müsterhamdır” deniliyordu. Biz de mütâlaa bekleyenlere şu cevâbı vermek zaruretinde kaldık: “Âmâl-i milliyeye mutavaatkâr olacağını vaad eden ve bu esas dahilinde teşkilât-ı milliyenin her türlü müzaheretine mazhar olan hükümet-i seniyeye mûmâileyhin tahvili ismâ edilemezse, nihayet def’inin bir zaruret haline gireceği bedîhîdir.” bi’t-tabi bu vaziyette bulunan İstanbul memurları az değildi.

Buna mümâsil birtakım hususâttan bâhis olmak üzere Harbiye Nâzırı Cemal Paşa’nın, Kabine’nin nokta-i nazarını iblâğ eden 24 Teşrinisani 335 tarihli bir şifresinin ilk cümlesi şu idi:

“Devletin umûr-ı dahiliye ve siyasiyesi kat’iyen iştirak kabul etmez. “ (Vesika: 194). Bu telgrafa 27 Teşrinisani 335 tarihinde verdiğimiz mufassal cevapta biz de şöyle dedik: “Devletin umûr-ı dahiliye ve siyasiyesinin kat’iyen iştirak kabul etmediği bir hakikat olmakla beraber emsali nâ-mesbûk vaziyet-i hâzırada, vatan ve milletin mukadderâtını temîn edecek olan teşkilât-ı milliyeyi bilerek bilmeyerek zaafa dûçâr eyleyecek ve vahdet-i milliyeyi ihlâl edecek hiçbir muameleye milletin muvâfakat edemeyeceği de pek meşrû’ ve tabiidir.” Bu telgrafın son cümlesi şu tarzda idi: “Heyetimiz, imzası tahtındaki taahhüdâtına tamamıyla sadıktır... Şu kadar ki taahhüdât mütekabil olmak gerektir. Halbuki hükümet, Salih Paşa’nın imzası tahtındaki taahhüdât ve notların henüz hiçbirini ifa eylememiş ve varsa, esbâb-ı mânia dahi bildirilmemiştir.” (Vesika: 195).

Efendiler, şimdi vereceğim kısa bir ma’lumât ve irâe edeceğim vesâik -ki bu ma’lumâtı tevsîk etmektedir– Ali Rıza Paşa Kabinesi’nin bizi tahtiede ne kadar haksız ve icrâât-ı hükümette, en hafif manasıyla ne kadar kayıtsız olduğunu enzâr-ı âliyenizde tecelli ettirecektir zannederim.

Efendiler, İstanbul’daki hafî cemiyetler ve bu cemiyetlere pişvâlık eden birtakım zatlar –Harbiye Nâzırı Cemal Paşa’nın mektubunda da itiraf olunduğu vechile ecnebilere müstenid bulunuyorlardı– bol para ve Ali Rıza Paşa Kabinesi’nin mebzûl müsamaha ve atâleti sayesinde, memleketi baştanbaşa ateşe vermek için olanca vüs’ ü gayretleriyle çalışıyorlardı. Bu husustaki ma’lumât ve elde edilen vesâik de vukûf ve ıttılâları haricinde bırakılmış değildi. İstanbul’daki teşkilât ve tertibâtımız sayesinde elde edilmiş bir kısım vesâik, olduğu gibi Cemal Paşa’nın, Sadrazam Paşa’nın yedlerine teslim edilmişti. Bu vesâik, o tarihte ecnebi mümessillere de verilmiş ve bu suretle Düvel-i İtilâfiye hükümetlerinin ekserisince ma’lûm olmuş ve o tarihlerde hulâsaları bi’l-cümle kumandanlara ve sâir icap edenlere tebliğ edilmiş olduğuna göre artık hadisenin tarihe karışmış olduğu bugünde, heyet-i âliyenizce ve milletçe bilinmesinde bir mahzur görmüyorum.$kitap$, 2003) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 24, $kitap$Sait Molla nasıl çalışıyordu?$kitap$, $kitap$Mücadelât-ı milliye esnasında ma’rûz kalmış olduğumuz zâhir ve hafî müşkilât hakkında, esaslı bir fikir husûlüne medâr ve ensâl-i âtiye için ibret ve intıbâhı mûcib olacak mahiyette bulunan mevzu-i bahis vesâiki aynen ıttılâınıza vaz’ etmeyi münasip mütâlaa ediyorum. Bu vesâik, İngiliz Muhipler Cemiyeti’nin gûyâ reisi tanınmış bulunan Sait Molla’nın Mister Frew namındaki rahibe gönderdiği mektupların suretleridir.

Efendiler, bu mektupların suretlerinin alındığını hisseden Sait Molla’nın, Türkçe İstanbul gazetesinin 8 Teşrinisani 335 tarihli nüshasında, mezkûr mektuplardan bahisle uzun ve şedîdü’l-lisan bir tekzîb neşretmiş olmasına rağmen hakikat gayr-i kabil-i inkârdır. Bu mektuplar suretleri, Sait Molla’nın evinden ve mektupların müsveddelerinin yazılı bulunduğu bir defterden aynen istinsah olunmuştur. Bundan sarf-ı nazar, mektuplar muhteviyâtı, memlekette zuhûr eden ahvâl ve hâdisât ile ve taayyün eden bazı eşhâs ile tetabuku tam ifade etmektedir. Şimdi müsaade buyurursanız, bu mektupları tarih sırasıyla arz edeyim:

Aziz dostum;

Verilen iki bin lirayı Adapazarı’nda Hikmet Bey’e gönderdim. Oradaki işlerimiz pek yolunda gidiyor. Birkaç gün sonra netâyic-i müsmiresini elde edeceğiz. Şimdi aldığım şu ma’lumâtı, şu tezkeremle size tebşîre müsaraat ettim. Yarın sabah bizzat gelip tafsilât vereceğim.

Kuvâ-yı Milliye tarafdârlarının Fransa’ya fevkalâde inhimâk gösterdiklerini ve Ceneral d’Esperey’nin Sivas’a gönderdiği zâbitlerin, Mustafa Kemal Paşa ile görüşerek İngiltere Hükümeti aleyhinde bazı kararlar ittihâz ettiklerini Ankara’daki (N. B. D. 285/3) adamımız suret-i mahsusada bir kurye ile gönderdiği mektupta bildiriyor. (D. B. K. 91/3) Her ne kadar cemiyetimize dahil ise de bu zatın Fransızlara casusluk ettiği ve sizin bu teşkilâta riyâset eylediğinizi işâa ve beyan eylediği kanaati, bendenizde hâsıl olmuştur. Bu mesele hakkında da, kanaat-i âlilerine ve itimâd-ı üstadânelerine muhâlif olarak vuku bulacak beyânâtımla şimdiye kadar o zat hakkında göstermiş olduğunuz itimaddaki hatayı izhâr etmiş olacağım. Dün sabah Âdil Bey’le birlikte Damat Ferit Paşa Hazretlerini ziyaret ettim. Biraz daha sabır ve intizâr buyurmaları lüzumunu tarafınızdan kendilerine tebliğ ettim. Müşarünileyh hazretleri, cevâben, size teşekkür etmekle beraber Kuvâ-yı Milliye’nin Anadolu’da tamamen kök saldığını ve mukabil bir hareket neticesi olarak rüesâ-yı mel’ûnesi tepelendirilmedikçe, kendilerinin mevki-i iktidara gelemeyerek Zât-ı Şâhâne’nin de tasvibine iktirân eden mukavele ahkâmının, konferansta müdafaasına imkân olmadığını ve Kuvâ-yı Milliye’nin dağıtılması için İngiltere Hükümet-i fahîmesi nezdinde teşebbüsât-ı seria icrâ edilerek müşterek bir notanın, mebusânın intihâbından evvel Bâbıâli’ye verilmesini ve çetelerimizin Adapazarı, Karacabey ve Şile’de Rumlara karşı ika’ edecekleri harekât-ı tecavüziyeyi esas ittihâz ederek, Kuvâ-yı Milliye’nin asayişi ihlâl ettiklerini ileri sürerek, maksadın teşriine çalışmamızı ve İngiliz matbûatının Kuvâ-yı Milliye aleyhinde neşriyatta bulunmasının temînini ve suret-i mahsusada torpido ile gönderilen (E. B. K. 19/2)'ye telsiz telgrafla dün görüştüğümüz mesâil hakkında talimat verilmesini ricâ ediyor. Bu gece on birde Âdil Bey (K)'de sizi görecek ve Ferit Paşa’nın bazı hususî ricâlarını daha tebliğ edecektir. Ba’dehu, Zât-ı Şâhâne ile Mister (T.R.) görüşebilecektir. Refik Bey’e artık itimat etmeyiniz. Sadık Bey de bizimle çalışabilecektir. Hürmetlerimi takdim ederim.

Tahşiye:

Karacabey’le Bozkır’dan henüz bir haber alamadık.

12 tarihiyle Ankara’daki (N. B. D. 285/3) tarafından gelen mektupta, Sivas Heyet-i Temsiliyesi’nden Erkân-ı Harbiye Miralaylığından mütekaid Vasıf Bey’in, d’Esperey ile temas etmek üzere gönderileceği ve birkaç güne kadar yola çıkacağı bildiriliyor. Hikmet Bey paraları almış. Biraz daha para istiyor. Evvelki gün sizi ziyarete geldiğimde takip edildiğimi söylememiştim. Avdetimde biri sarı bıyıklı ve diğeri kumral ve köse iki şahsın sokak başında beni beklediklerini gördüm. Gece olduğu için epeyce korktum. Yalnız birbirlerine yavaşça “Bu Sait Molla imiş, artık gidelim” dediklerini işittim. Bu fazla temas benim hakkımda hayırlı olmayacak. Fuat Paşa Türbesi civarındaki görüştüğümüz haneyi işgal edebilirseniz temas yapabileceğiz. Nâzım Paşa, cemiyetimizden haberdâr olmuş. Bana çok teessüf etti. Müsaadenizle (N. B. S. 495/1) tertibine kendilerini idhâl ettim. Hane meselesi halledilinceye kadar teması müşarünileyh yapacaktır. Karacabey’de (N. B. D. 289/3)'e gönderilen bin iki yüz lira vâsıl olmuştur, hareket edeceklerdir. Ferit Paşa, Bâbıâli’ye verilecek notaya her dakika muntazırdır. Zât-ı Şâhâne bu vaziyetten pek müteessirdir. Teselli ettirmeniz ve daima kendisine ümit-bahş beyânâtta bulundurmanız menâfiimiz icabındandır. Bizim pâdişâhların, her şeye karşı zayıf olduklarını unutmayınız. Seyyid Abdülkadir Efendi, o mesele hakkında pek tuhaf beyânâtta bulundu. Güya arkadaşları “muhâlif-i hamiyet olur” diyorlarmış. Artık siz icabına bakınız. Polis Müdürü Nurettin Bey’in tebdili rivayet olunuyor. Hepimizin hâmisi olan bu zat hakkında lâzım gelenlerin nazar-ı dikkatini celb ettiriniz. Hürmetlerimi takdim ederim.

Tahşiye:

Ali Kemal Bey o zatla görüşmüş. Muhavereyi idâre edemediğinden muhatabı maksadını anlamış ve hatta kendisine kemâl-i hakaretle “Biz, sizin İngiliz hesabına çalıştığınızı anladık” demiş.

Yapılan propagandaları Göz Tâbibi Esat Paşa kolu ve bilhassa Çürüksulu Mahmut Paşa, ma’lumât-ı resmiyeye istinâden, mütemâdiyen tekzîp ettiriyor ve halkın teskin-i heyecanına çalışıyorlar. Bu adamlara mürâcaatlarında hiç cevap verilmemesini, dün kararlaştırılan zata, Zât-ı Şâhâne vasıtasıyla emir vermenizi ricâ ve hürmetlerimi takdim ederim.

Aziz Üstad;

Muhibler arasında Franmason teşkilâtı bâdi-i itiraz oluyor. İttihatçıların eserine imtisalden çekiniliyor. Bu teşkilâtın idâresine kalb, ruhuyla tenmiye edilmiş gençlerin idhâliyle bu progamı tatbik edebileceğiz. Benim kisve-i zâhiriyemin haylûleti hasebiyle, muhibb-i kadîminiz (K. B. V. 4/35) esâsât-ı mukarrere dahilinde işe başlıyacaktır. Ankara ve Kayseri’den yine haber yok. Hürmetlerimi takdim ederim üstadım.

Üstat;

Kasidecizade Ziya Molla, dün Adam Block’a haber göndermiş. Kadîm dostu olduğuna iğtirâren benim başta bulunduğum Muhipler Cemiyeti’nin mazhar olduğu himayenin, İngilizlerin seciyesi ile gayr-i kabil-i telif olduğunu ve bunun efkâr-ı umumiyede fena tesirler yaptığını ve bu cihetle erbâb-ı namusun temsil etmesi lâzım geleceğini, bi’l-vasıta bildirmiş ve benim aleyhimde pek fena şeyler ilâve etmiş. Bu zatın bana karşı husûmet-i şahsiyesi olduğunu hatırlatmak isterim. Ziya Molla’nın damadının hemşiresi mukaddema benim zevcem idi. Kendisini tatlik ettiğimden dolayı bu husûmet bana tevcîh edilmiştir. Adam Block Hazretlerine iblâğı ve Ziya Molla’nın hâlen İngiliz tarafdârı olmayıp harekât-ı milliye mürevviclerinin bir propaganda vasıtası ve Mustafa Kemal Paşa ile aralarında münasebet mevcut olduğunu ve hakkımdaki isnâdatıyla mahiyetini göstermekte olduğunu nazar-ı üstadânelerine arz etmek isterim.

Haşiye: Mahzur yoksa Adam Block Hazretlerine, size olan hizmetimi iblâğ ediniz.

Muhterem Üstat;

Ankara’dan “N. B. D. 295/3”ten kurye ile gelen 20 Teşrinievvel 19 tarihli mektupta, “K. D. S. 93/1” talimatımız vechile orada bırakılarak kendisi Kayseri’ye hareket etmiştir. Talimatın musaddak suretini de Galip Bey’e gönderdiğini bildiriyor. Evvelki tahsisatın sarf olunmasından yeniden tahsisat istiyor. Teşkilât-ı hafiyenin tevessü ettiğine ve rüesâ-yı şerîreden yakasını kurtaran muhiplerimizin, şimdilik köylerde kalmak şartıyla el altından işe başladıklarını tebşîr ve tertibât-ı âhire-i üstadânelerinin semere-bahş olacağını beyan ediyor. “M.K.B.” fasih Türkçesi sayesinde mühim rol çeviriyormuş. Hele hocalığına diyecek yok diyor. Talimatın “X.VV” tertibi tamamen ihzâr edilmiş, aramızda yeni yabancılar girmemiş ise meydana çıkmadan, maksat fiilen temîn edilmiş olacaktır. Yeni tahsisatın irsaline intizâren kurye (4. R.) burada alıkonulmuştur.

Haşiye: Ahmet Rıza Bey’in İtalya mandası hakkındaki beyâ nâtını risalenin nihayetine ilâve ettim. Kendisinin Fransa’ya geçmesi, bizce tehlike olur. Bunu temîn ediniz.

Üstadım;

Ali Kemal Bey dün o zatla görüşmüş. Matbûat meselesinde bir an teenni lâzım olduğunu söylemiş. Bir kere lehine icale edilen erbâb-ı fikr ü kalemin evvelkine muhâlif bir gayeye sevk etmek, bizde kolaylıkla mümkün olmaz. Bütün resmî memurlar, harekât-ı milliyeyi şimdilik iyi görüyor demiş. Ali Kemal Bey, talimatınıza harfiyen riayet edecek. Zeynel Abidin partisiyle de teşrik-i mesâiye çalışıyor.

Hulâsa, işler bulandırılacak. Bugünlerde Fransa ve Amerika mehafilinde benim ismimden çok bahsediliyormuş. Bunun hikmetini hâlâ anlayamadım. Harekât-ı milliye tarafdârlarının, bu hükümetin siyasî memurları üzerinde yaptıkları tesir neticesi olarak hayatımın muhafazası size mevdudur. Ben bu ümniye ile kendimi teşcî’ ediyorum. Hikmet ile bizzat görüştüm. Bu sefer kendisini mütelevvince gördüm. Mamafih temînat-ı kaviye verdi. “Ben merdim. Sözümden dönmem” dedi. Sivas vakasını nasıl buldunuz? Biraz düzensiz ama yavaş yavaş düzelecek. Kadıköylü de işi deruhde ediyor. Fakat mel’ûn İttihatçı matbûat, bazan bizim işlere mâni oluyor. Bunların yazılarına dikkat lâzım. Paşamız hâlâ sinirli. Ne vakit olacak, diyor. Hane meselesinin hâlâ hallolunmamış bulunması, temas ve münasebetimizi işkâl ediyor. (N. B. S. 495/1) Konya’ya ehemmiyet verilmesini tavsiye ediyor. Size şifahen izah ettiği mesele hakkında nazar-ı dikkatini Celp etmemi ricâ ediyor. Ali Kemal Bey’in son felâketi üzerine beyan-ı teessür ettiğinizi söyledim. Bu zatı elde bulundurmak lâzım. Bu fırsatı kaçırmayalım. Bir hediye takdimi için en münasip bir zamandır. 19 Teşrinievvel tarihli mektubumu almadığınıza müteessirim. Vasıtayı biraz sıkıştırınız. Tehlikeden ictinâb etmek benim için pek mühimdir. Yeni bir parola gönderiniz. Hikmet’e ve Kadıköylüye numaralarını vereceğim. Hürmetlerimi takdim ederim üstadım.

Haşiye:

Birkaç defadır söylemek istediğim halde unutuyorum. Mustafa Kemal Paşa’ya ve tarafdârlarına biraz müsait görünmeli ki kendisi kemâl-i emniyetle buraya gelebilsin. Bu işe fevkalâde ehemmiyet veriniz. Kendi gazetelerimiz ile tarafdârlık edemeyiz.

Aziz Üstat;

İntihabatı ta’vîk ve ta’lîk için gerek Mustafa Sabri ve gerek Hamdi ve Vasfi Efendilerle uzun uzadıya, talimatınız dahilinde görüştüm. Muvafakatlarını istihsal ettim. Mahallâtta propagandalar başladı. İcâp edenleri elde edecekler. Bol para tevzii suretiyle ârâyı teşettüte uğratacaklardır. Zât-ı Şâhâne’nin bu hususta tenvîri elzemdir. Maksada rey ve tedbir-i üstadâneleriyle vâsıl olacağımızı temîn ederim üstat.

“9. R.” kurye geldi. Keskin teşkilâtı bitmiştir. Arkadaşlara propaganda için talimat verdim. Muvaffakıyâtımızın ilk semerâtını karîben iktitaf edeceğimizden eminim üstadım.

Aziz Üstat;

Mâbeynde, yeni kabine teşkili tertibât ve tasavvurâtı şâyi olmuştur. Bu işin tesrî’i elzemdir. Anadolu teşkilâtımızın bazı tertipleri Kuvâ-yı Milliye’ce anlaşılmış, ale’l-husus Ankara ve Kayseri’de aleyhimizde faaliyet başlamıştır. Kürt Cemiyeti, verdiği vaati hilâfına, faaliyet gösteremedi. Çetelerimizden bir kısmı tenkîl olunuyor. Herçi-bâd-âbâd mutasavver kabinenin mevki-i iktidara getirilmesi mutlak elzemdir. Ali Rıza Paşa’nın, tertibâtımıza karşı tedâbîr-i mânia ittihâz edeceğini de tahmin ediyorum. Bozkır’a gidecek adamlarımız tanınmış şahsiyetler olması hasebiyle fazlaca tevahhuş gösteriyorlar. Konya’da “K. B. 81/1”e sizin vasıta ile hadisenin teşdidi hakkında tebligat icrasıyla, propaganda heyetlerinin bu mesele için faaliyete davet edilmesi lüzum ve zaruretini arz eder ve takdim-i ihtirâmât eylerim.

Benim bir mektubumdan Hikmet’e bahsedilmiş. Bu mektubun muhteviyâtını nereden öğrenmişler? Bizzat Hikmet ile görüştüm ve bunun vâki olduğunu kemâl-i hayretle Hikmet’ten dinledim. Casus benim muhîtimde midir, yoksa sizde midir?

Aziz Üstadım;

Kürt Teali Cemiyeti’ndeki samimî dostlarımızla görüştüm. Yeni geldiklerinden, birkaç gün sonra verilen talimat dairesinde tertibât ittihâz edeceklerini, yalnız Kürdistan’a gönderilecek muhtelif arkadaşlar için büyük bir tahsisatın vücûduna ihtiyaç olduğunu söylediler. “D. B. R. 3/141”den gelen mektupta irâe ettiler. Urfa, Ayıntap, Maraş’ta Fransızlar aleyhine lüzumundan fazla tahrikât yaptıklarını ve Kolordu Kumandanı’nın takip ettiği siyaset-i leyyine hilâfına ahaliyi imâle ettikleri mündericdir. Kabine riyâsetine Zeki Paşa’nın getirilmemesi hakkında beyan olunan mütâlaa doğru değildir. Bu zat, Kürtler üzerinde hâkimdir. Eski Ermeni kıtâli unutulmuştur. Sizce vârid mütâlaa, her halde bugün için nâ-be-mevsimdir. Bunu, icabında tevil etmek mümkündür. Himmet-i üstadânenize her dakika muntazırız. Karşıdaki vakayı diğerlerine de vermeye çalışıyoruz. İhtiramat-ı âcizânemi takdim ederim.

Aziz Üstadım;

Ahmet Rıza’nın Temps muhabirine olan beyânâtı bi’t-tabi nazar-ı dikkatinizi celp etmiştir. Emîr Faysal’a Fransızlar ile itilâf akdini tavsiye etmesindeki meâninin şâmil olduğu nükte-i siyasiye nazar-ı üstadânelerinden uzak kalmamalıdır. Kuvâ-yı Milliye rüesâsının, Fransa’ya ahîren şâyân-ı dikkat bir surette eser-i temâyül gösterdikleri gibi, Irak’ta çıkardıkları iğtişaşa mukabil diğer cihetten Suriye’deki hâkimiyetinize de darbe vurmak istiyorlar. Bu kuvvetin idâmesinde gösterilecek ihmal ve teseyyüb, âlem-i İslâm’ın İngiltere aleyhindeki galeyân-ı fevkalâdesiyle netice-pezîr olacaktır. Bu nokta-i mutenabihâyı ehemmiyetle görmek ve ricâl-i âliye-i siyasiyenize göstermek ehem ve elzemdir. Şu mütâlaamla, kıymet-i ilmiyenize karşı bir düşnâmda bulunduğuma hükmetmeyiniz. Çünkü Türkiye üzerinde sizden başka bir kuvvetin idâme-i nüfûz ve hâkimiyeti, gaye-i siyasiyemize münâfidir. Fransa, İtalyan ve bilhassa Amerika’nın gerek ricâli ve gerek matbûatıyla bu kuvvete karşı izhâr eyledikleri temâyülât-ı muhtelife, satvet-i siyasiye ve askeriyenizin dûçâr-ı istirkab olduğunun bir delil-i bâhiridir. Ahmet Rıza gibi Clemencau ve Pichon’un, muhtelif ricâl-i siyasiyenin en samimî ve kadîm dostluklarına mazhar olmuş zevâtın Fransa’da mühim bir rol çevireceğinden ve efkârı, mana-yı tâmmıyla celp ve cezbedeceğinden emin olunuz. Bu zatın, İsviçre’ye geçeceğine mütedâir ma’lumâta nazaran oradan ber-takrib Fransa’ya geçmek emelinde olduğuna kani olabilirsiniz. Balıkesir civarındaki kuvvetlerimiz bozularak firâr etmiş ve “A: R.” mevkiinde ihtifâ eylemiştir. Yeni kuvvetler ihzâr ediliyor. Beş bin liradan aşağı olmamak üzere tahsisat istiyor. Karaman’dan “D. B. S. 40/5’’ten gelen mektupta şimdilik intizâr zaruretinde olduklarını ve Kayseri’de “K. B. R. 87/4”ten gelen mektupta da karîben harekâta başlıyacaklarını bildiriyor. Ziya Efendi de “H. K.”, “C. H.” mevkilerinde teşkilât bittiğinden yalnız tahsisatla oraya hareket etmek mecburiyetinde olduğunu şifahen beyan ediyor. Arzu ederseniz vaziyet hakkında şifahen tafsilât verecektir. Şiddetli takip edildiğimizi, tertibâtımızdan Sivas’ın muntazaman haber aldıklarını arz edebilirim. Mehmet Ali’ye emniyet etmeyiniz. Ketûm değildir. Her halde boşboğazlık ediyor. Tertibât ve teşkilât-ı hariciyede bendenizden başkasını istihdam etmeseniz daha musîb hareket edersiniz. Ali Kemal Bey’in listeye idhâli zarurîdir. Bu kadar esrarımızı taşıyan bu zatı gücendirirsek, tertibâtımız tamamıyla eyâdi-i ağyâra geçer. Bu zatı sıkça, sıkça kollayınız. Hürmetlerimi takdim ederim üstadım.

Kemal yakalanmış, mensubiyeti itibarıyla “K. B. R. 15/1”in teşkilâtla derece-i münasebeti meydana çıkmış demektir. Bu zatı himaye elzemdir.

Mister Frew'a yazdığım mektup

Efendiler, bu tertibât-ı vâsiaya mâni olmak ve ihdâs olunan mühlik vaziyetleri bertaraf etmek için elimizden gelen her çare ve tedbire tevessül ettik. Şimdiye kadar ifade ettiğim ve bundan sonra sırası geldikçe hatırlatmaya çalışacağım ma’lûm isyanları, ihtilâlleri, resmî düşman kuvvetleri tecavüzlerini bastırmak, bertaraf etmek için çok uğraştık. Ali Rıza Paşa Kabinesi, gözüne batan Kuvâ-yı Milliye’yi batırmaya ve bunun için bizimle didişmeye hasr-ı nazar etmekten başka bir yardımda bulunmadığı gibi ondan sonra mevki-i iktidara gelen rüfeka-yı kirâmı dahi onun isrini takipten ve bi’n-netice felâketten felâkete ve rezaletten rezalete sürüklenmekten başka bir hizmet görmediler. Efendiler, bütün bu tertibât-ı hafiye menâbiinin, Rahip Frew’un dimâğında temerküz ettirildiği ve oradan din kardeşlerimiz olacak hainlerin kafalarına zerk edilerek fi’liyâta inkılâb ettiği tahmin olunduğundan, Rahip Frew’un bir zaman için olsun tevakkuf ve tebâüdünü temîne vesile olur mütâlaasıyla, bizzat kendisine bir mektup yazdım. Mektubun iyi anlaşılabilmesi için şu ma’lumâtı da ilâve edeyim ki ben, Mister Frew ile İstanbul’da bir iki defa mülâkat ve münakaşatta bulunmuştum. Frew’a Fransızca olarak gönderdiğim mektubun Türkçesi şudur:

Zât-ı âlinizle Mösyö Martin delâletiyle vuku bulan mülâ katlarımız hatırasını memnuniyetle muhafaza etmekteyim. Senelerce memleketimizde ve milletimiz arasında yaşamış olan zât-ı âlinizin, hakkımızda en doğru fikir ve kanaatlerle mücehhez bulunacağınızı ümit ederdim. Halbuki, maa’t-teessüf İstanbul muhîtinde temasınıza gelen bazı gafil ve menfaatperest kimselerin sizi yanlış istikametlere sevk ettiklerini pek büyük teessüfle anlıyorum. Ez-cümle Sait Molla ile tertip ve tatbikine başladığınız, mevsûkan haber alınan plânın, İngiltere milletinin cidden takbîhine seza bir mahiyette olduğunu arz etmekliğime müsaadenizi ricâ ederim. Milletimiz, Sait Molla’nın değil fakat hakikî vatanperverlerimiz nazarıyla görüldüğü takdirde, böyle plânların artık memleketimizde ve milletimiz üzerinde cây-ı tatbiki kalmadığına kolaylıkla hükmolunur. Nitekim daha bugünün vakayiinden olan Adapazarı ve Karacabey hâdisâtının manzara-i akameti sözümüzü teyide kâfidir. Fakat buna ne hacet vardı? İngiliz Zâbiti Nowill’ in Diyarbekir havalisinde, Kürt usûl-i İslâmiye’sini izlâle birçok çalıştıktan sonra Malatya’da, Elaziz Vali-i Sâbıkı Galip ve Malatya Mutasarrıfı Halil Beylerle Sivas aleyhine ihdâsına çalıştığı vaka, netice itibarıyla bütün âlem-i medeniyete karşı mûcib-i hacâlet değil miydi?

Zât-ı âlinize kemâl-i ciddiyet ve samimiyetle arz ederim ki İngiliz milleti, milletimizin hüsn-i nazar ve itimâdını kıymetten âri görüyorsa, bundaki hata pek amîktir. Aksi takdirde ise kullandığınız vesâit pek hatalı olup, netice ve semere verecek mahiyette değildir. Sait Molla vasıtasıyla Adapazarı’na gönderilen iki bin liranın, yakında müsmir netice vereceği hakkındaki vaatin butlânını, vakayi size isbât etmiş olacağından fazla söze lüzum görmem. Bâ-husûs sizinle temasa gelen sahtekârlar tarafından Osmanlı Pâdişâhı’nın da müşterek mesâi ve mesâilinizde zî-medhal gösterilmesi pek hatar-nâktir. Zât-ı âliniz pek âlâ takdir edersiniz ki zât-ı şâhâne, gayr-i mes’ûl ve bî-taraf olup irâde ve hâkimiyet-i milliyemizin taalluk edeceği hakayıkı tebdil ve tağyir buyurmazlar. Memleketimizde bulunan İngiliz memûrîn-i siyasiyesinin, şüphesiz İngiliz milletinin, temâyülât ve menâfiine mugayir olarak vatan ve milletimiz aleyhinde gayr-i insanî ve gayr-i medenî bir tarzda vuku bulmakta olan teşebbüslerini elimizde mevcut vesâik ile İngiliz milletinin nazarına arz edersek, netice dünyaca şâyân-ı takdir görülmez zannederim. Fakat bu hususta garabeti itibariyle şunu da arz etmek mecburiyetindeyim ki zât-ı âlileri silk-i ruhaniye mensup iken siyaset manevralarında, ale’l-husus mukateleye müncer olacak vaziyetlerde rolör olmak sevdasında bulunmamalıydınız. Zât-ı âlinizle vuku bulan mülâkatlarımda, sizi bu kabil bir recül-i siyasî olarak değil, insaniyete hâdim, adâlete muhabbetkâr bir zât-ı faziletkâr telâkki etmiştim. Bunda ne kadar aldandığımı son ma’lumât-ı mevsûkamın teyid etmekte olduğunu iblâğla kesb-i şeref eylerim.$kitap$, 1707) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 25, $kitap$Ali Rıza Paşa Kabinesi düşman iftira ve mugalatalarına hakikat diye inanıyor$kitap$, $kitap$Efendiler, İstanbul’da hükümetin gözü önünde ve ıttılâı dahilinde cereyân etmiş ve etmekte bulunan teşebbüsât-ı denâ etkârânenin ve bu teşebbüslerin bütün memlekette âsâr-ı meş’ûmesine delâlet-i sarîhada bulunan tezâhürâtın, hakikî menşe ve âmilleri hakkında hükümet-i merkeziyenin, Heyet-i Temsiliye’den ziyade vukûf ve ma’lumât hâsıl etmiş bulunacağına hâlâ şüphe edilebilir mi?

Efendiler, bu vukûf ve ma’lumât sahibi olan bir hükümet ricâlinin, düşmanların mahzâ taglît ve ızlâl maksadıyla olan iftirâât ve işâatına hakikat nazarıyla bakıp, yine onların tavsiyelerini çare ve tedbir olarak tatbike kalkışacaklarına ihtimal verilebilir mi?

Bu suallere cevap vermek için heyet-i aliyyenizi it’âb-ı zihne sâik olmaktan ictinâben, Ali Rıza Paşa Kabinesi’nin fikrini tercüme eden Harbiye Nâzırı Cemal Paşa’ya sözü terk etmeyi tercih ederim.

Efendiler, itiraf ederim ki ben Cemal Paşa’nın bu hususta verdiği şifre telgrafın mâna ve medlûlünü anlamakta dûçâr-ı müşkilât ve hayret oldum ve kendilerinden telgrafnamelerinin tekrarını talep ettim. Nâzır Paşa, 9 Kânunuevvel 335 günü aynen arz edeceğim, yekdiğerini vely eden telgrafnameleri keşîde buyurdular.

Mustafa Kemal Paşa Hazretlerine:

Tekrarı talep buyurulan telgrafname ber-vech-i âti maruzdur:

Hükümetin, Sulh Konferansı’na davet olunmak hususunda metâlibde bulunduğu malûmdur. Musalâhanın hüsn-i neticeye iktirânı, gidecek murahhaslarımızın emniyet ve itimâd-ı millîyi hâiz, hem de icrâât-ı dahiliyede hükmü nâfiz bir hükümeti temsil etmesiyle ancak kabil olabilir. Mümessilîn-i ecnebiye taraflarından, dahilde emniyet ve asayişin tesis ve takriri, musırrâne tavsiye olunuyor ve Anadolu’da bir katliâma uğrıyacakları endişesiyle dûçâr-ı havf u huşyet olan ahali-i Hıristiyaniye’nin, fevc fevc taht-ı işgalde bulunan yerlere iltica etmekte bulundukları müessir ve câlib-i dikkat bir lisan ile söyleniyor. Gerçi, mevâki-i meşgûleye ve ale’l-husus Adana havalisine gidenler, oralarda Ermeni unsurunu teksif maksadıyla azîmet etmekte iseler de Anadolu’da fikr-i intizamın ve emniyet-i kalbiyenin muhtel olması sebep gösterilerek hükümet tarafından vukubulan red ve tekzîbin tesirini azaltıyor. Çünkü Heyet-i Temsiliye tarafından verilen temînata rağmen, vilâyâtta bazı kimselerin kendilerine hoş görünmeyen memurları hôd-be-hôd azil ve tebdil ve icrâât-ı hükümeti sektedar eylemek ve cebren iane veya vergi derc ve cibayet eylemek gibi harekât ve müdâhalâtının tamamıyla önü alınamadığından mehafil-i ecnebiyece dahi henüz endişe berdevamdır. Devletimizin berren ve bahren vaziyet-i hâzırasında, mukadderâtımız hakkında ittihâz-ı mukarrerât edecek olan devletlere karşı tehditkâr bir vaziyet alması, her halde muzırdır. Bundan başka mümessillere, Heyet-i Temsiliye namına, telgrafnameler keşîde edilmesi, memlekette iki hükümetin vücûdunu gösterdiği, Fransa mümessili tarafından alenen ifade olunmuştur. Hele bunlardan herhangi birine karşı elfâz-ı tahkîriye istimâli, mütehallik olduğumuz nezahet-i ahlâkiye ve fikr-i selim-i dûr-endîşâne ile telif edilemez. Tehlike ve musîbet anlarında, muhafaza-i vakar ve sekînet, şiar-ı millîmizden olduğu unutulmamalı ve ye’s ü fütûrun hatıra getireceği müfrit ve mühlik âmâl ve tasavvurâta, menâfi-i âliye-i vatan feda olunmamalıdır. Hukukumuzu, vaziyet-i hâzıramızda ancak siyaset ve kiyaset ve mukteza-yı hale âkilâne tevfîk-i hareketle müdafaa edebiliriz, işbu mülâhazat, nezd-i vâlâlarında malûmu i’lâm kabilinden ise de rüfekaya ve şuabâta dahi vesâyâ-yı vatanperverânede bulunmak mutlakü’l-lüzumdur. İçtimaı takarrüb eden Meclis-i Mebusan’ımızın, vatan-ı azizimizin halâs ve felâhı hususunda ittihâz olunacak tedâbîr-i hakîmâneyi takdir ile bu maksad-ı ulvînin istihsaline hasr-ı nefs ve ihtimam eyleyeceğine intizâr olunmaktadır.

Efendiler, mesmûunuz olan bu telgraf muhteviyâtını tahlil ile heyet-i aliyyenizi yormayı lüzumsuz addederim. Yalnız müsaade buyurursanız, buna verdiğim cevâbı olduğu gibi arz etmekle iktifâ edeceğim.

Kabine’nin fikri olmak üzere iblâğ buyurulan 9 Kânunuevvel 35 tarihli telgrafname heyetimizce mütâlaa olundu. Bu telgrafname münderecâtı dahi bunca izâhât ve ma’rûzâtımıza rağmen, iş’ârât-ı sâbıkadaki telâkkileri tekrar mahiyetinde görülmüştür. Heyet-i Temsiliye’mizin gayesi, nüfûz-ı hükümeti halelden vikaye, itimâd-ı millîyi tarsînden ibaret olduğu mükerreren teyid olunmuştur. Ma’rûzâtımızın maalesef lâyıkı vechile nazar-ı im’âna alınmadığı kanaati hâsıl olmaktadır.

1– Anadolu’da fikr-i intizam ve emniyet-i kalbiyenin muhtel olduğu doğru değildir. Belki sakıt Damat Ferit Paşa Kabinesi zamanında husûle getirilmiş olan bu ihtilâl-i efkâr ve emniyetsizlik, ahîren vahdet-i milliye sayesinde zâil olmuştur.

2– Eşhâs tarafından hod-be-hod memur azil ve tebdili vâki değildir. Yalnız Dahiliye Nezareti, harekât-ı milliyeye aleyhdârlıklarından dolayı, sâkıt kabine zamanında millet tarafından kovulan ve her tarafça isimleri ma’lûm olan memûrîni nasb ve tayindeki ısrarıyla pek mânidar bir meslek takip ediyor. Dahiliye Nezareti’nin âmâl-i milliyeye külliyen mugayir ve hâlâ Nâzır-ı Sâbık Âdil Bey ruhunun Dahiliye Nezareti’nde yaşadığını efkâr-ı umumiyeye ihsâs eyleyen icrââtı, elbette pek muhik ve meşrû’ olarak halkça mutâ’ olmamaktadır. Aynı müsteşar, aynı idâre-i umumiye-i dahiliye, aynı memûrîn müdürünün icra-yı vazifede devam eylemeleri, hakikaten hem heyet-i celîlelerini ve hem de millete karşı taahhüt altında bulunan Heyet-i Temsiliye’mizi pek müşkil bir vaziyete sokmaktadır …… tarihli telgrafname ile arz ettiğimiz Dersim Mutasarrıfı meselesi câlib-i dikkattir. Artık bu bâbda Heyet-i Temsiliye’ce yapılacak bir şey kalmamıştır. Ba’demâ da Dahiliye Nezareti’nin bu gibi icrââtı yüzünden tahassul edecek vaziyetlerin ıslahı için hüsn-i kabul ve itimâda mazhar olamadığından, istirhamatta da bulunulmayacaktır.

Son defa olarak şunu arz edelim ki, hükümet-i seniyeleri, milletin emn ü itimâdını bi-hakkın kazanmak ve bu mülk ü millete nâfi olmak arzusunda ise ki buna heyetimizin hiç şüphesi yoktur, milletin ruhuna, vaziyetin derece-i nezaketine göre bir hatt-ı hareket intihap etmeli, asıl derdi kendi içinde tedavi eylemelidir. Yoksa makam-ı iktidara gelindiğinden itibaren tutulan usûl vechile, Heyet-i Temsiliye’yi hedef ittihâz ederek aynı zemin üzerinde mütevâliyen yazı yazmakla maksat temîn edilemez.

3– Hükümet-i sakıtanın millete düşman, düşmanlara dost olarak takip etmiş olduğu siyaset-i hainânenin mirası olan Aydın cephesinde, para dercinde belki bazı uygunsuzluklar olmuş olabilir. Şu kadar ki Sivas Umumî Kongresi ile taazzuv eden vahdet-i milliye ve Harbiye Nezareti’nin himemat ve muâvenet-i vatanperverânesi sayesinde, bu gibi hallerin de önü alınmış demektir.

4– Millet, hâl-i mütarekede bulunduğu düşman devletlerden hiçbirisine tehditkâr vaziyet almış değildir. Yalnız hukuk-ı mukaddese ve meşrû’asına müdâhalâtı, lüzum-ı kat’î hâsıl olursa, silâhla dahi men’e azmeylemiştir.

5– Heyet-i Temsiliye’nin mümessillere telgraf keşîde etmesi bahsine gelince: Bu ancak protestolara inhisar etmektedir ki heyet-i celîlelerinin muvafakatına da iktirân eylemiştir. Esasen millî birliğin mümessili olmak sıfatıyla Heyet-i Temsiliye’nin millet namına bu kabîl mürâcaatlarda bulunması bir hakk-ı meşrû’udur. Eğer hükümet de aynı hassasiyeti gösterir ve milletle hem-fikir olduğunu bu kabîl fırsatlarda izhâr ve irâeye şitâbân olursa, siyasete zarar şöyle dursun, fevâid-i azîme iktitaf olunacağı bedîhîdir. Halbuki Heyet-i Celîlelerinin Adana’nın işgali gibi sarîh bir haksızlığı bile protesto eylemediğini Fransızlar söylüyorlar. Binâenaleyh Fransız mümessilinin ifadât-ı aleniyesinin hikmetini bu noktada aramalıdır. Hulâsa, şunu arz edelim ki Heyet-i Temsiliye ne ye’s ü fütûra düşmüştür ve ne de vezâif-i mukaddesesinde, selâmet-i millet ve vatana ait icâbatı idrâk edemeyecek şuursuzlukla malûldür. Milletin selâmeti namına ittihâz eylediği tedâbîr ve icrâ eylediği bi’l-umûm muâmelâtta vakar ve haysiyeti, meskenet ve zillete tercih eylemeyi esas kabul etmiştir. Siyaset, kiyaset ve mukteza-yı hale tevfîk-i hareketin ancak bu tarîkte olduğuna iman eylemiştir. Binâenaleyh, elîm hakikatler karşısında müteyakkız ve mütenebbih olan ruh-ı milletten iktibas eylediği bu esasların aksini millete tavsiye eyleyemez ve karîben ictimâını elzem addeylediği Meclis-i Mebusan’ın da aynı ruh ve his ile mütehalli olacağı ümniyesini kaviyen besler.

6 — Heyet-i Temsiliye’mizin nokta-i nazarı, ber-vech-i bâlâ arz olundu. Bu gibi hususâtta, murahhasımız olmak itibarıyla, zât-ı devletlerinin heyet-i vükelâyı tenvîr ve gayr-i vâki hususâtı kendilerine izah buyurmaklığınız lâzım olduğunu, selâmet-i memleket namına, kemâl-i hürmetle arz eyleriz.

Çürüksulu Mahmut Paşa'nın beyanatı

Efendiler, İstanbul’da istihlâs-ı vatana müteallik en mühim vezâifle iştigal eden muhterem ve âkil tanınmış zevâtın, o devirde İstanbul hava-yı mesmûmunu teneffüs yüzünden zihniyet ve telâkkilerinde ne kadar menfî inhirâflar husûl bulmuş olduğuna misâl olmak üzere henüz Sivas’ta iken temas ettiğim küçük bir meseleyi müsaadenizle arz etmek isterim. İhtimal, aza-yı kirâm meyânında hatırlayanlar vardır. Â’yân azasından Çürüksulu Mahmut Paşa, Bosphore gazetesi muharrirlerinden birisine, vaziyet-i siyasiyemiz hakkında beyânâtta bulunmuştu. Mahmut Paşa’nın o tarihlerde İstihzarat-ı Sulhiye Komisyonu azası olduğunu da hatırlarsınız. Paşa’nın, 31 Teşrinievvel 335 tarihli Tasvir-i Efkâr gazetesinde de intişar eden beyânâtını, 17 gün sonra Sivas’ta okudum. “Ermenilerin fazla mutalebâtına hak vermeksizin, hudutlarda bazı tashihatın icrasına razı oluruz.” ifadesi nazar-ı dikkatimi celp etti. Şarkî Anadolu’da, Ermenistan lehine tavizât-ı arziyede bulunulacağı va’dini tazammun eden bu cümlenin, sulh komisyonu azasından bir recül-i devlet tarafından sarf edilmiş bulunması cidden teemmül ve istiğrâba şâyân idi. Bu sebeple 17 Teşrinisani 335 tarihinde Çürüksulu Mahmut Paşa Hazretlerine yazmayı faydalı addettiğim bir telgrafnamede: Beyânâtındaki işaret ettiğim cümleden dolayı, “Şarkî Anadolu ahalisinin pek muhik olarak son derece münfail ve müteessif olduğunu zikrettikten sonra, Erzurum ve Sivas Kongreleri mukarrerâtı vechile milletin Ermenistan’a bir karış toprak terk etmeyeceğini ve hatta hükümet bu kabil bir mecburiyet-i elîmeye ser-fürû ederse, millet kendi hukukunu bizzat müdafaaya azmeylediğini ve bunun cihana ilân edilmiş olduğunu” yazdım ve bu azm ü karar-ı millînin herkesten evvel İstihzarat-ı Sulhiye Komisyonu aza-yı kirâmınca ma’lûm ve mutâ’ bulunması lüzumunu arz ettim (Vesika: 196).

Efendiler, Sivas’ta geçen ikametimiz esnasında birçok mesâil ve hâdisâta temas edilmiş ve bi’z-zarure millî, idarî, askerî ve siyasî teşebbüsât ve icrââtta bulunulmuştur. Bunların kâffesini tafsil etmek uzun sürer. Yalnız, takip ettiğimiz silsile-i vakayiin irtibatına medâr olacak bazı noktaları kayıt ve işaret ederek geçeceğim.$kitap$, 938) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 26, $kitap$IV. Teşkilât-ı milliyenin tanzim ve tensikı$kitap$, $kitap$Efendiler, teşkilât-ı milliyenin tanzim ve tensîki mühimdi. Bunun için tedâbîr-i mahsusa ittihâz edildi. İntihabat münasebetiyle husûl bulan bazı ihtilâfât-ı efkârın izâlesi esbâbına tevessül olundu.

Maraş’ta bazı Çerkes vatandaşlar, güya Maraş’ın umum Çerkesleri namına Cebel-i Bereket “Guvernör”ünün Maraş’a i’zâmını, Ayıntap’ta Fransız Askerî Kumandanı’ndan telgrafla talep eylemişlerdi. Buna müsaade eden Maraş Mutasarrıfı’na teessüf edildi. Maraş eşrâf ve mütehayyizânının, mûmâileyh Guvernör geldiği takdirde, istikbâl eylememeleri lüzumu bildirildi. Hükümet-i merkeziyenin de nazar-ı dikkati celp olundu.

Bolu havalisinde asayişsizlik gittikçe artıyordu. İzmit’te, Asım Bey’den sonra, Birinci Fırka Kumandanı olan Rüştü Bey’e bu hususta talimat verildi.
Efendiler, 20 Teşrinisani 335 tarihinde İstanbul’daki teşkilâtımızdan Kara Vasıf ve Miralay Şevket Bey imzalarıyla gelen bir şifrede: “Gebze Kaymakamı’nın muhâlif olduğu ve bu kaymakamın, envâ-i fecâyie cür’et eden Yahya Kaptan’ın fenalıklarını örtmeye ve sâireye başlayarak Kuvâ-yı Milliye’ye leke sürmeye sâi olduğu” bildiriliyor ve Kaymakamın becayişi mevzu-i bahis ediliyordu (Vesika: 197).

Biz de bu mütâlaaya samimiyetle iştirak ederek meselenin Cemal Paşa vasıtasıyla temînini, cevâben bildirdik (Vesika: 198).

Efendiler, bu Yahya Kaptan meselesi, inkılâb safahatından mühim birine dahil ve çok mânidar olduğu için biraz tafsilât vermeyi münasip görüyorum.
Şimdiye kadar verilen ma’lumâttan anlaşılmış olacağına şüphe yoktur ki muhtelit, memzûc, müşterek düşmanların tatbikine çalıştıkları plânın mühim bir noktası da dahil-i memlekette asayişsizlik olduğunu ve anâsır-ı Hıristiyaniye’ye tecavüzatta bulunulduğu keyfiyetini, fiilî ve maddî âsar ve hâdisât ile enzâr-ı cihanda isbâta ve bu ef’âl ve harekâtın Kuvâ-yı Milliye tarafından ika’ edildiğini iknaa ma’tûf idi. Bu hafî ve habîs maksadın temîni için de malûmumuz olduğu vechile bir takım çeteler teşkil ederek, bilhassa ahali-i Hıristiyaniye üzerine saldırmak ve bu çetelerin ika’ edecekleri cinâyâtı, teşkilât-ı milliyeye atfetmek yolunu takib ediyorlardı. Bu teşebbüsât, az çok memleketin her tarafında filiz vermeye başlamakla beraber, en mühim inkişaf ve faaliyet, İstanbul’a kurbiyeti itibarıyla Biga, Balıkesir ve bilhassa İzmit, Adapazarı, Bolu havalisinde nazar-ı dikkati câlib bir manzara arz ediyordu.

Biz bu hainâne ve fakat –itiraf olunmalıdır ki– çok mâhirâne teşebbüse mukabil, fevkalâde tedbir ve teşebbüs almak mecburiyetinde kaldık. Çünkü hükümet-i merkeziye, bütün bu düşman teşebbüslerini fi’l-hakika, Kuvâ-yı Milliye’ye atfediyor ve tenkîlleri için tedâbîr-i şedîde ittihâz edecek yerde muttasıl, Heyet-i Temsiliye’yi tahtie ve tazyik ederek, bu âmil-i fecâyi olan düşman çetelerinin faaliyetine hitam vermeyi bizden talep ediyordu. Maa’t-teessüf hükümet, bu fikir ve kanaatini İstanbul’daki teşkilâtımız rüesâsına da tamamıyla zerk ve telkine muvaffak olabilmişti.
Efendiler, bizim bilhassa İstanbul’a yakın olan İzmit mıntakasında tatbikini düşündüğümüz tedbir, orada müsellah millî müfrezeler teşkil etmek ve o havalide şâyân-ı emniyet olan kumandan ve zâbitlerimizin, bu millî müfrezelere muâvenet ve müzahereti ile hain çeteleri takip ederek mazarrat ve vücûdlarını izâle eylemek idi.

Yahya Kaptan meselesi

İşte bu maksatla vücuda getirebildiğimiz millî müfrezelerin en mühimmi ve kuvvetlisi bu Yahya Kaptan denmekle ma’rûf bir fedakâr vatanperverin müfrezesi idi.

Merhum Yahya ile ilk münasebetimiz şöyle oldu:

Bir gün telgrafçılar, Sivas Telgraf Merkezi’ne bu ma’lumâtı veriyorlardı. Gayet müstacel bir telgrafı tevkif ettiler, yani Dersaadet’te tevkif edilmiştir. Meali şudur:

Dün İzmit’ten tavsiye edilen Yahya, benim. Yarın akşam Kuşçalı telgrafhanesinde emrinize muntazırım.

Kuşçalı, Üsküdar’la Gebze arasında bir köydür. Fi’l-hakika Yahya Kaptan, bana İzmit’te teşkilâtımız tarafından tavsiye edilmişti.

4 Teşrinievvel 335 tarihinde Kuşçalı merkezinden şu telgrafı aldım:

Mühim ve gayet müstaceldir.
Bendeniz size iki gün evvel İzmit’ten tavsiye edilen Yahya’yım. Emriniz üzere telgraf başında emirlerinizi telâkki etmeye geldim. Nihayet yarın akşama kadar Kuşçalı telgrafhanesindeyim.

Anlaşıldığına göre Yahya Kaptan İstanbul’dan telgrafının çekilmediğini anlayınca kendisi henüz Kuşçalı’ya gelmeden, bu telgrafı Kuşçalı merkezine göndererek çektirmiş (Vesika: 199).

Ben de şu emri verdim (Vesika: 200).

Bulunduğunuz havalide kuvvetli bir teşkilât yapınız. Adapazarı Kaymakamı Tahir Bey vasıtasıyla bizimle tesis ve temîn-i irtibat eyleyiniz. Şimdilik hazır bulununuz.

Efendiler Yahya Kaptan, aldığı bu emir üzerine teşkilât yaptı ve aylarca İstanbul’la temas eden muhîtlerde hain çetelerin icrââtına mâni oldu.

Nihayet, İstanbul hükümeti tarafından katlettirildi. Gerçi Yahya Kaptan’ın faaliyeti ve suret-i feciada vuku-ı şehadeti, bundan sonraki aylara müteallik bir hadise ise de burada vakaya temas edilmişken, bir daha avdet etmemek üzere meselenin izah edilmesi muvâfık olur mütâlaasındayım.

24 Teşrinisani 335 tarihinde Kartal merkezinden şu telgrafı aldım (Vesika: 201):

Köy içinde bilâ-kabahat katl, Nahiye Müdürü’nü alâ melei’n-nâs darp, köylerde gasp meselesinden dolayı Yahya Kaptan’ı hükümete teslime mecburiyet el vermiştir. Dahiliye Nezareti ehemmiyetle bu meseleyi takip ediyor. Hükümetin müşkil vaziyette kalmaması, Yahya Kaptan’ın teslimini iktiza ettiriyor. Emr-i devletlerinize makine başında muntazırım, efendim.

Askerlerin ve resmî memurların, bizim teşkilât-ı milliye heyetlerinin alenen riyâsetlerini almaları usûlümüz değildi. Bir de bizim teşkilât nizamnamemize vâkıf olması lâzım gelen hey’ât rüesâsının, Heyet-i Temsiliye’nin yalnız bir heyet olduğunu, her yerde birer heyet-i temsiliye olamayacağını bilmesi lâzım gelirdi. Bu telgraf üzerine İzmit’te Fırka Kumandanı’na şu telgrafı yazdım.

İzmit’te Birinci Fırka Kumandanı Rüştü Beyefendi’ye Kartal Müdafaa-i Hukuk Cemiyeti Reisi unvanıyla Binbaşı Ahmet Necati Bey tarafından vürûd eden bir telgrafta: Katl ve Nahiye Müdürü’nü darp, köylerde gasp mesâilinden dolayı Yahya Kaptan’ın hükümete teslimi mecburiyeti hâsıl olduğu ve Dahiliye Nâzırı’nın da bu meseleyi ehemmiyetle takip eylediği bildirilmektedir.

Bidayetten beri harekât-ı milliyede hüsn-i hizmeti meşhûd olan bu zatın, memleketimizin bu buhranlı zamanlarında hükümete teslimi asla muvâfık görülmemekte olduğundan işin, hükümetin de nüfûzunu nazar-ı itibara almak suretiyle, Yahya Kaptan’ın takibat-ı kanuniyeden bu aralık tahlîsi hususunun tanzimi, Kartal’da Necati Bey’e icap eden talimatın itası ve neticenin inbâsı ehemmiyetle ricâ olunur.

26 Teşrinisani 335 tarihinde Hereke merkezinden de şu telgrafı aldım:

Millet namına istirham ediyorum. Bugünlerde Binbaşı Necati Bey’in su-i istimâlâtı, Kuvâ-yı Milliye’yi lekelemektedir. Hemen tahkikat icrasına emir buyurulmasını ricâ ederim.

İzmit’teki Fırka Kumandanı’ndan aldığım cevap aynen şudur:

C: 25. XI. 335

Heyet-i Temsiliye Riyâseti’ne: Şimdiye kadar vâki tahkikatıma nazaran Yahya Kaptan’ın katl, Nahiye Müdürü’nü darp gibi fiilde bulunmadığı ve Binbaşı Necati Bey denilen zatın, kendi menâfi-i şahsiyesini temîn için Yahya Kaptan’ın ortadan vücûdunu kaldırmak gayesini takip ettiği ve bu bâbda zât-ı âlinize telgrafla mürâcaatta bulundukları zaman, Yahya’yı da iğfal ile nezdlerine celp ile katletmek tertibâtında oldukları halde Yahya işi sezerek kendisini kurtarmış olduğu anlaşılmıştır. Keyfiyeti icabı vechile ta’mîk ediyorum. Neticeyi arz ederim.

Fırka Kumandanı Rüştü Bey’in birkaç gün sonra verdiği mütemmim ma’lumât şu idi:

Heyet-i Temsiliye’ye:

Binbaşı Necati Bey, Maltepe Endaht Mektebi’nde muvazzaf memur olduğu halde, Müdafaa-i Hukuk Cemiyeti Reisi sıfatını takınarak Kuvâ-yı Milliye namıyla başına topladığı Arnavut Küçük Aslan çetesiyle ortalığı soydurmakta olduğu ve Gebze Jandarma Yüzbaşısı Nail Efendi’nin de bununla şerik olduğuna bende şüphe kalmamıştır. Son zamanda, hükümetin başına gaile çıkaran Darıca Rum bekçilerinin katli ve Stelianos isminde bir zenginin dağa kaldırılarak para talebi gibi hususâtın mezkûr çete marifetiyle yaptırılması ve böyle ef’âl-i redîeye yanaşmayan Yahya Kaptan’a isnâd-ı keyfiyet ile gerek oraya ve gerek hükümete mûmâileyh hakkında ihbârât-ı kâzibede bulunulması, her halde bunların teşkilât-ı milliye perdesi altında halkın hükümetin başına mesele çıkararak keselerini doldurmaktan başka bir maksat beslemediklerine ve belki de siyasî daha başka maksat takip eylediklerine hükmediliyor. Şimdiye kadar pek namuslu hareket etmiş ve etmekte bulunan Yahya Kaptan’ın, bu gibi ef’âle iştirak etmemesi ve bâlâda mezkûrü’l-ism çetenin kendi mıntakasında ika-ı fazayiha meydan vermemesi hasebiyle mûmâileyhin vücûdunu resmen veya gayr-i resmî olarak ortadan kaldırmaya çalışıyorlar. Dün Yahya Kaptan, nezdime gelerek hayatının tehlikede olduğunu ve binâenaleyh avenesinin esliha ve mühimmâtını bana getirip teslim ederek kendisinin de buradan gaybûbet edeceğini bana resmen söyledi. Kendisine nasâyih-i lâzime vererek ve daha hizmet edecek mühim zamanlar olduğunu söyleyerek mahalline iade ettim. Her şeyi iyi bilmesi lâzım gelen Gebze Kaza Kaymakamı’na resmen ettiğim istîzâha aldığım cevapta, tamamen bâlâda arz ettiğim şekilde, yani Necati ve Nail Efendilerin aleyhinde, Yahya Kaptan’ın lehinedir. Necati İstanbul’da nere ile muhabere ettiğini bilemiyor isem de bir yerden ara sıra para aldığı söyleniyor. Bunların vücûdu ve cana kasd ettikleri dolayısıyla, Yahya Kaptan bu havalide durmak istemiyor. Binâenaleyh zaten muvazzaf bir zâbit olan Necati Efendi’nin başka bir mahalle ve Nail Efendi’nin de keza diğer bir yere kaldırılması elzem olduğuna hükmediyorum. Oraları İstanbul’la muhabere etmekte olduklarından tabii bendenizce bir şey yapılamamaktadır. Oraca icra-yı icabı ma’rûzdur.

Rüştü Bey’in verdiği ma’lumâttan mufassalan bahsederek, 8 Kânunuevvel 35 tarihinde, Harbiye Nâzırı Cemal Paşa’ya yazdım (Vesika: 202).

Aynı tarihte, vaziyet ve Cemal Paşa’ya olan mürâcaat izah edilerek meselenin takibi İstanbul’daki teşkilâtımız rüesâsına da bildirildi (Vesika: 203).

On dokuz gün sonra yani 27 Kânunuevvel 35 tarihli ve şifre dahilinde Vasıf ve haricinde Miralay Şevket Bey’in imzası bulunan uzun bir telgrafta şu ma’lumât veriliyordu:

“... Asayişsizliğin başlıca müsebbibleri Yahya Kaptan’la, refîki Kara Aslan ve Alemdağı’nda dolaşan Sadık çeteleridir.”

Yahya Kaptan’ın birtakım şımarıklıklarından bahsettikten sonra, “... Bizi, artık bu şeriri ika-ı mazarrat edemeyecek bir hale getirmeye teşebbüs ettirmişti.”

“Öteden beri araları iyi olmayan Küçük Aslan çetesinin teveccühte olması! kendisini muhtelif vasıtalarla setr-i kabâyihe sevk etmiştir.”

“Yüzbaşı Nail, Yahya’nın aleyhindedir. Necati Bey’e gelince; hükümet-i sakıta zamanında Kartal kazasınca reis intihap olunarak, Kuvâ-yı Milliye namına, merkezle kat’-ı alâka etmiş?.. Teşkilât-ı Milliye’yi esaslandırmış... Yeniköy Rumlarının etrafa sarkıntılıkları üzerine, Küçük Aslan çetesini dolaştırmaya başlamış... Tarafınızdan para dahi verilmiştir?!”

“Yahya Kaptan... her şeyi akîm bırakmak manevrasına mürâcaat etmektedir?!”

“Binbaşı Necati, biraz idâresiz ise de cezaya müstahak değildir.”

Gebze Kaymakamı’nın... bir an evvel kaldırılarak Rum ve Ermeni entrikalarına nihayet verdirilmesi...” (Vesika: 204).

Efendiler, bu ma’lumât meyânında, benim vâkıf olmadığım noktalar vardı. Meselâ ben Küçük Aslan çetesinden ve onun teveccühte olmasından haberdâr değildim. Bu çeteye Necati Bey vasıtasıyla para verdiğimi asla hatırlayamıyordum.

Yahya Kaptan’ın, verdiğimiz talimat mûcibince düşman çetelerini bertaraf eylemeye ve hiç olmazsa, onların ahali-i Hıristiyaniye’ye tecavüz ederek düşman maksadını temîne ma’tûf her teşebbüslerini akîm bırakmaya çalıştığını pek âlâ biliyorduk.

Gebze Kaymakamı’nın mahiyeti, şimdi ilâve edeceğim vesâikle takdir olunabilecektir, zannındayım.

4 Kânunusani 35 tarihinde Fırka Kumandanı Rüştü Bey’e, Vasıf Bey’in verdiği ma’lumâtı olduğa gibi hulâsa ederek bu ma’lumâtın kendi tarafından verilen ma’lumâtla tezat teşkil ettiğini ve binâenaleyh, bir kere daha şâyân-ı emniyet ve itimat zevât vasıtasıyla tahkik ve tetkik-i keyfiyet ettirilmesini ve kanaatleriyle beraber muvazzahan iş’ârını ricâ ettim (Vesika: 205).

Efendiler, bu meselede hakikatin tavazzuhuna medâr olan vesâikten ma’lumâttar olmanızı arzu ettiğim için, Rüştü Bey’in cevâbını aynen arz etmeme müsaade buyurunuz:

C: 4.I.1920 şifreye:

Heyet-i Temsiliye Riyâseti’ne:

Yahya Kaptan hakkında vâki muhtelif isnâdat üzerine birkaç defa Yüzbaşı Ali Aguş Efendi vasıtasıyla ettirdiğim tahkikat, mûmâileyhin lehinde çıktı. Mamafih kendisi cahil olmak itibarıyla, hizmet zannıyla bazı şeyler yapmış olması muhtemeldir. Büyük ve Küçük Aslanlar ise zaten şakîdir. Fakat teşkilât-ı milliyenin fikren aleyhinde idüğü muhakkak olan ve Yahya hakkında iştikâya herkesten ziyade hâhiş-ker olması lâzım gelen Gebze Kaymakamı’na bu bâbda yazdığım tahrîrâta aldığım 1. XIl. 335 tarihli ve 17 numaralı cevap sureti zîrde aynen mündericdir:
Bendeniz, bu telgrafın müfâdına kısmen olsun itimat etmek mecburiyetinde kaldım ve aynı itimatla bu tahrîrâtı İstanbul’a bizzat Şevket Bey’e de gösterdim. Bendenizin vâkıf olamadığım bazı esbâb üzerine, İstanbul’ca hakkında bir muamele icrasına lüzum görüldüğü takdirde bi’t-tabi bir şey denemeyeceği ma’rûzdur.

30. XI. 335 tarihli, 53 numaralı emirname-i âlileri cevâbıdır:

Kartal Müdafaa-i Hukuk Cemiyeti Reisi Binbaşı Necati Bey’in, katl ve Nahiye Müdürü’nü darp ile vukubulan ihbârâtı, zat ve zaman beyan etmemek itibarıyla, muvâfık-ı hakikat değildir. Zira darp edildiği beyan olunan Nahiye Müdürü Burhanettin Bey ise Yahya Kaptan tarafından darp ve taarruza ma’rûz kalmadığını resmen ve tahriren beyan ettiği gibi bu bâbda makam-ı âciziye dahi bir gûna şikâyette bulunmamıştır.

Katl meselesine gelince; Yahya Kaptan hakkında hükümete ve adliyeye fiil-i katl hususunda hiçbir taraftan mürâcaat ve şikâyet olmadığı gibi, aleyhinde celp ve ihzâr müzekkeresi bile sâdır olmamıştır. Şayet Darıca Rumlarından iki Rum’un katli ve Kartal’ın Paşa köyünden Stelianos çorbacının dağa kaldırılarak fidye-i necât ahz ü talebi keyfiyeti murâd olunuyorsa, bu ef’âl-i cinâiye Küçük Aslan çetesi tarafından ika’ edildiği mütevâtir ve muhakkak olup, mezkûr çete ise Yahya Kaptan’a öteden beri muârız olduğundan ve esasen Yüzbaşı Nail Efendi’nin himaye ve tesahübünde iken adedi on sekize bâliğ olan mezkûr çete, elyevm Binbaşı Necati Bey’in emrine mevdu bulunduğu ve hatta kendilerine ellişer lira maaş tahsisine gidilmekte olduğu müstahber olup köyleri soymaktan fâriğ olmadıkları âşikârdır. Binbaşı Necati Bey, Yüzbaşı Nail Bey’in kadîm mektep arkadaşı olduğu ve kendisiyle bir buçuk mâh mukaddem Aydınlı karyesinde Küçük Aslan çetesi efrâdından Ali Kaptan’ın, dağa kaldırdığı çorbacıdan alınan para ile yaptığı meşhur düğününde mülâkat ederek bi’l-âhire müteaddit defalar Binbaşı Necati Bey, Yüzbaşı Nail Bey’in hanesine gelip misafir kaldıkları ve hemfikir bulundukları cihetle Yüzbaşı Nail Bey’in öteden beri Yahya Kaptan’ın aleyhinde olup, teşkilât yaptığı esnada hudûd-ı kazam haricine tard ü teb’îd etmek teşebbüsünde bulunduğu gibi Küçük Aslan çetesi tarafından ika’ edildiği mütevâtir ve muhakkak olan ber-vech-i bâlâ iki vaka-i cinâiyenin, Kuvâ-yı Milliye’yi şaibedar ve Yahya Bey’i lekedar etmek fikir ve emeli perverde edildiği hissedilmiş ve halbuki cinâyât-ı vâkıâ, mezkûr Aslan çetesinin daire-i cevelân ve faaliyeti dahilinde vukua gelmiş olup hatta icra-yı takibata gönderilecek olan İstanbul Muhafız Alayı’na mensup Süvari Müfrezesi Kumandanı Hakkı Bey’in, Yüzbaşı Nail Bey tarafından vücûduna lüzum kalmadığı beyanıyla lede’l-muhabere Dersaadet’e kaldırılarak takipsiz bıraktırmış olduğu emr-i muhakkaktır. Serd edilen katl meselesi, bundan başka bir hadise ise tavzîh-i keyfiyet olunmak üzere, zat ve zaman beyanıyla zikredilmek lâzımdır. Darıca Rum bekçilerinin yevm-i katlinde çarşıda serbest gezen Küçük Aslan çetesi tarafından fiil-i katlin vukuu şüyû’ bulması üzerine havfından nâşi Yüzbaşı Nail Bey mahall-i ahere tahvil-i memuriyete talip olmuş ve burada kat’iyen oturmayacağını beyan etmiş ise de Alay ve Tabur Kumandanları ve Binbaşı Necati Bey buraya gelerek Yahya Kaptan hakkında bir muamele yapılması için Murahhas Sırrı Bey’e yazdıracaklarını vaat ve temîn ederek ibkasını iltizâm eylemişlerdi. Bu defa, 25 Teşrinisani 335 Salı günü giden gelen Necati Bey’i, Yüzbaşı bi’l-iğfal ve hilâf-ı hakikat ihbârât ve isnâdâta sevk ettiği gibi telefonla Yahya Kaptan’ı merkeze davet ettirerek, diğer taraftan Küçük Aslan çetesini dahi kendi hanesinde ihzâr ederek derdesti cihetine gitmek tasavvurunda bulunmuş ise de her nedense buna ictisâr edemeyerek teşebbüs-i vâkiden sarf-ı nazar etmeye ve Necati Bey dahi Kartal’a avdete mecbur kalmıştır. Binâen-alâ-zalik, Yüzbaşı Nail Bey, gerek Necati Bey ve gerek âlet-i icraiyesi olan Küçük Aslan çetesi vasıtasıyla Yahya Kaptan aleyhinde, isnâdat ve tertibât icrasından bir an hâlî kalmamaktadır. Yahya Kaptan, muhâlif ve muârız bulunan Küçük Aslan çetesi gibi kurâyı yağma ve Hıristiyanları katl ve imhâya mesâğ vermeyip maiyetinde bulunan Büyük Aslan Bey çetesi tarafından bazı gûnâ münasebetsiz harekât zuhûrunda, derhal men’ ü te’dîb cihetine giderek gaye-i milliye olan istiklâl ve selâmet-i vatan endişesiyle muhafaza-i inzibat ve asayişe hizmet etmekte olduğu ve akdemce de Büyük Aslan Bey çetesinin istimân ve dehaletine muâvenet ederek aff-ı âliye mazhar eylemek suretiyle, hidemât-ı vâkıâsı şâyân-ı şükran bulunduğu ve aleyhindeki isnâdatın Yüzbaşı’nın âmâl-i şahsiyesine ser-fürû etmediğinden ve Küçük Aslan çetesi tarafından yapılıp Yahya Kaptan’a atf-ı isnâd edilmek istenilen vukuât-ı cinâiyenin zuhûrundan ve mütecâsirlerinin mazhar-ı tesahüb olmasından dolayı izhâr-ı teessüfle Yüzbaşı’ya ihtarat-ı şedîdede bulunmasından idüği arz olunur.

Efendiler, bu ma’lumâtın vürûdundan evvel, şöyle bir havadis verdiler: “Yahya Kaptan Tavşancıl’da taht-ı muhasaraya alındı. Bunu yapan İstanbul’dan gelen bir kıta-i askeriyedir.”

Bu havadis üzerine, İzmit’te Fırka Kumandanlığı’ndan, 7 Kânunusani 336 tarihli şifre ile makine başında istîzâh-ı keyfiyet ettik ve havadis doğru ise, “İstanbul’dan geldiği bildirilen Kıta Kumandanı’na, mûmâileyhin –Yahya Kaptan’ın– bizim adamımız olduğunu ve eğer bir kusur ve kabahati varsa tarafımızdan icabının yapılması tabii bulunduğunu ve hiçbir suretle Yahya Kaptan’ın muhasara ve tevkif edilmesine razı olmadığımızı bildiriniz” dedik (Vesika: 206).

Efendiler, 7 Kânunusani 336’da yazılıp 8’de aldığımız iki telgraf vardır. Bunlardan biri İzmit’ten, Birinci Fırka Kumandan Vekili imzasıyla Fevzi Bey’dendir. Müfâdı şudur: “Bu gece iki bin kişilik bir kuvvet Tavşancıl’a çıkarak Kuvâ-yı Milliye Kumandanı Yahya Bey’i muhasara etmişlerdir. Yapılacak muamelenin iş’ârı ma’rûzdur.”

Diğer telgrafname Düzce’de bulunan asıl Fırka Kumandanı’ndan geliyordu. Rüştü Bey, merkezde bulunan vekilinden aldığı aynı ma’lumâtı bildiriyordu (Vesika: 207).

Fırka Kumandan Vekili Fevzi Bey’in, 7 Kânunusani 336 tarihli istîzâhımıza verdiği 7/8 Kânunusani 336 tarihli cevâbında, Yahya Kaptan’ın henüz ele geçmediği, Kuvâ-yı Milliye ile, gelen müfreze arasında bir müsaademe ihtimali olduğu ve gelen Müfreze Kumandanı’na emrimizi bildireceği iş’âr ediliyordu (Vesika: 208).

Efendiler, o tarihte mebus olarak İstanbul’da bulunan yaverim Cevat Bey’den, 10 Kânunusani 36’da şöyle bir telgraf geldi:

Mustafa Kemal Paşa Hazretlerine:

6.1.336 gecesi sabaha karşı Umum Jandarma Kumandan Muâvini Hilmi Bey ve Üsküdar Jandarma Kumandanı Nazmi Bey kumandasında dört zâbit, elli jandarma ve Yüzbaşı Nahit Efendi kumandasında İstanbul Muhafız Alayı’ndan doksan nefer, Bandırma vapurunun ışıkları söndürülerek Hereke’ye vâsıl olmuş ve ale’s-sabah Hereke’ye çıkan müfreze derhal Tavşancıl’ı kuşatmış ve muhtelif haneler basılmıştır. Gelen heyet, köy heyet-i ihtiyâriyesini toplayarak hain-i vatan olan Yahya’yı, ya teslim veya nerede olduğunu söylemezlerse Tavşancıl’ı insanlarıyla beraber yakacaklarını ifade ederler. Heyet-i ihtiyâriye, iki günden beri Yahya Kaptan’ın köylerinde olmadığını ve nerede bulunduğunu bilmediklerini musırran ifade ettiler. Yahya, sağ olarak ele geçemeyecektir. Fakat Yahya’nın imhâsından sonra Marmara havzasına sahip ve hâkim olan ve her gün İngilizler ve Fransızlar tarafındanteslîh edilen Rumların ve İstanbul’daki rüzelânın pek büyük muvaffakiyete mazhar olacakları bedîhîdir ve Kuvâ-yı Milliye namını taşımakta olan Yahya’nın tenkîli İzmit, Adapazarı ve İstanbul havalisinde düşmanlarımızın hesabına birçok fesâd çetelerinin doğmasına da sebebiyet verecektir. Binâenaleyh, Cemal Paşa Hazretlerinin işe müdahalesiyle, Yahya’nın tebdil-i nam ile bir evvelki ma’rûzâtım dairesinde serbestîsinin temîni için icap edenlere emir buyurulması müsterhamdır (Cevat).

Bu telgrafın, Harbiye şifresiyle ve Cemal Paşa imzasıyla kapatılmış olması ve fakat muhteviyâtında “Cemal Paşa Hazretlerinin işe müdahalesiye Yahya’nın halâsı” çaresinin temîni fıkrası, câlib-i nazar-ı dikkattir. Demek ki Cema1 Paşa, Cevat Bey’in telgrafının okumaya lüzum görmeden kendi şifresiyle ve imzası tahtında çekilmesine müsaade etmiştir. Çünkü bir defa Yahya’yı takip ettiren Cemal Paşa’dır. Bundan başka temîn-i serbestîsi için kendi delâletlerinin tarafımdan emrolunmasını, kendi ma’lumâtı tahtında, elbette yazdırmazlardı.

İzmit’te, Fırka Kumandan Vekili’nden gelen 9 ve 10 Kânunusani 336 tarihli iki telgrafname ile, mesmûata atfen, iki müsaademeden sonra, Yahya Kaptan’ın meyyiten istisal olunduğu bildirildi (Vesika: 209).

11 Kânunusani 336’da, Fırka Kumandan Vekili’nden, İstanbul’dan gelen Müfreze Kumandanı’na, tarafımızdan tebligatta bulunup bulunmadığını sordum (Vesika: 210). Üç gün sonra 14 Kânunusani 336 tarihli raporunda, Fırka Kumandan Vekili şu ma’lumâtı verdi: “Bizzat icrâ ettiğim tahkikattan... müsaademe olmadığı ve yalnız, Yahya Kaptan teslim olduktan sonra, köy haricinde âlet-i câriha ile katledilmiştir. Kafatasının olmaması bunu müeyyitdir.” (Vesika: 211).

Efendiler, bu meş’ûm haber üzerine İstanbul’daki teşkilâ tımıza, 20 Kânunusani 36 tarihinde, Miralay Şevket Bey vasıtasıyla şu telgrafı yazdık:

Yahya Kaptan’ın tenkîline lüzum gösteren esbâb ile teslim olunduktan sonra kasden şehit edildiği anlaşılmakla katline kimlerin dahl ü tesiri olduğunun, Dersaadet’ten mürâcaat eden müteaddid fedakâr arkadaşlara izâhât verilmek üzere, sür’at-i iş’ârı ricâ olunur efendim.

Eski bir iş’ârımıza cevap olmak üzere, İstanbul’dan 20 Kânunusani 36’da yazılıp bir gün sonra vâsıl olan telgraf da şu idi:

Mustafa Kemal Paşa Hazretlerine mahsustur.

C: 17.1.336.

1– Mahall-i vakada bulunan şâyân-ı itimat bir zatın ifadesine nazaran Yahya Kaptan yakalanıp köy haricinde bulunan karakol mahalline götürülürken civardan on kadar şakînin karakol üzerine ateş etmesi üzerine firâra teşebbüs etmiş ve bu esnada katlolunmuştur. Mamafih iyi bir tahkikat yapılması hususunda hükümet nezdinde teşebbüsâtta bulunuldu.

2– Yahya Kaptan’ın Kuvâ-yı Milliye namına pek çok fenalıklar yaptığı tevâtür derecesine vardığı gibi resmî ve hususî yapılan tahkikat da bunu teyid ettiği cihetle hükümet takibata karar vermiş fakat heyetimizce merkumun muvakkaten ihtifâ ederek Kuvâ-yı Milliye işlerine karışmaması ve fenalığa cür’et etmemesi, yanında bulunan firârî asker ve jandarmaları iade etmeleri şartıyla takibat yapılmaması arzu edilmiş ve lâzım gelenler nezdinde teşebbüsât yapılmakla beraber Gebze’ye de memur-ı mahsus gönderilmişti. Bu esnada hükümet gizlice birdenbire asker sevk etmiş ve sırf Yahya Kaptan’ı derdest etmek istediğini ilân ederek ma’rûz hal vukua gelmiştir efendim. (Vasıf)

Efendiler, “köy haricindeki karakola götürülürken civardan ateş edilmiş? Firâra teşebbüs etmiş, bu esnada katledilmiş!!” bu tâbirin bu gibi su-i kastlerde bir formül gibi kullanıldığını anlamamak için çok safdil olmak lâzımdır.

Yahya Kaptan’ı imhâ etmek için beraber çalıştıkları ve karar verdikleri hükümetin gizlice, birdenbire emr-i vâki yapıvermiş olduğu hakkındaki ifade de şâyân-ı dikkattir. İstanbul’da jandarmadan, İstanbul Muhafız Alayı’ndan zâbit, asker tefrîk olunuyor... İstanbul’da vaziyete hâkim olduğunu iddia eden teşkilât rüesâmız haberdâr olamıyor. Kara Vasıf Bey’in bu telgrafına cevap olmak üzere vuku bulan istîzâhımız şudur:

Yahya Kaptan’ın katli meselesini ciddî surette takip eden ve hesabını isteyen bilhassa İstanbul’da pek çok kimseler vardır. Tayin-i hakikate medâr olmak üzere tevâtür derecesine vardığı bildirilen fenalıkların nelerden ibaret olduğunun sür’at-i iş’ârı ricâ olunur.

Efendiler, bu istîzâhımıza verilen cevâbı da, tahammülünüze sığınarak aynen arz edeceğim:

Mustafa Kemal Paşa Hazretlerine mahsustur.

C: 22.1.336.

1– Yahya Kaptan’ın teslim olduktan sonra katlolunduğunu işittik. Tahkikat yapıyoruz. Neticeyi arz edeceğiz.

2– Merkumun tenkîline sebep hiçbir kimseyi dinlememesi, Kuvâ-yı Milliye namına alenî fecaat, şekavet yapması ve eşkıyayı evvelden beri ihfa etmesi veya gösterilen mahalle gitmesi hakkında verilen emirleri dinlememesi üzerine, hükümet kendisine köylerden ve etraftan mürâcaat edenlerin ısrarına dayanamayarak kendiliğinden ve hatta heyetimizin haberi olmadan teşebbüsât yapmasıdır efendim. (Vasıf)

Muhterem efendiler, telgrafnamenin ikinci maddesindeki, merkumun hiç kimseyi dinlememesinin tenkîline, katline sebep olarak gösterilmesi asla doğru olamaz. Şehid-i merhum beni dinliyordu, benden emir alıyordu. Verdiğim emre göre hareket ediyordu. Başka bir makama veya eşhâsa merbût olduğunu, onlardan emir alması lüzumunu kendisine emretmemiştim. Bu sebeple, İstanbul’dan her önüne gelenden, Dahiliye Nâzırı’ndan, Jandarma Kumandanı hain Kemal Paşa’dan verilen emirleri ısga etmemesi, zaten matlûbumuz idi. Kuvâ-yı Milliye namına şekavet ve fecaat yapanın da kendisi olmayıp, Küçük Aslan çetesi gibi maksad-ı mahsus-ı hainâne ile teşkil edildikleri vesâika müsteniden anlaşılmış olan çeteler olduğu ve Yahya’nın bunların men’-i şekavetlerine çalıştığı da, sözlerine itimat olunmak lâzım gelen zevâtın tahkikatıyla sâbit olmuş bir keyfiyettir.

Gebze Müdafaa-i Hukuk Heyeti Reisi ile Gebze Kaymakamı Fevzi Bey’in müşterek imzalarıyla vaka-i müessifenin vukuundan evvel, makine başında vuku bulmuş olan bir mürâcaatı da zikretmeden geçemeyeceğim:

Gebze Kuvâ-yı Milliye Kumandanı Yahya Bey hakkında bazı kesânın iftiralarıyla en nihayet Salı gecesi İstanbul’dan erkân ve ümerâ kumandasında gelen iki bin kadar bir kuvvetle, Tavşancıl’da taht-ı muhasaraya alındığı ve elyevm muhasara altında bulunduğu, şimdi ahaliden aldığım ma’lumâttan anlaşılmıştır. Böyle vatanı için çalışan bir zata karşı yapılan bu muamelenin, pek haksız olduğu malûm-ı âli-i kumandânîleridir. Mir-i mûmâileyhin kurtarılması hakkında ne gibi bir muamele yapılacağının emir ve iş’ârını makine başında bekliyoruz.

Efendiler, o tarihlerde İzmit havalisinde Kuvâ-yı Milliye teşkilâtı ile uğraşan Mebus Sırrı Bey’in de bu bâbdaki iş’ârâtını aynen arz etmeme müsaadenizi ricâ ederim:

1– Mustafa Kemal Paşa Hazretlerine: Muhaberesi dört gün olmuş olan Yahya Kaptan meselesi, nihayet haber almış olacağınız vechile, şehadetiyle neticelendi.

2– Yahya Kaptan’ın, İstanbul kapısında, müteazzıv bir mahiyette muhafaza-i mevcudiyeti her halde Kuvâ-yı Milliye’ye karşı muârız bulunan zevâtı tedhîşten hâli kalmadığından izâlesi tasmim edilmiş bulunduğunda şüphe yoktur.

3– İzâlenin bu maksada mebni tasmimi, meseleyi mevziî mahiyetten çıkartmakta ve Heyet-i Temsiliye’ce teemmülünü vâcib kılmaktadır.

4– İzmit livası, eşkıya yüzünden bî-huzur iken, yerinden kımıldamayan ve maiyetinde hiçbir kıtaya emir vermeyen, yanındaki mahpushaneden on beş-yirmi kişinin birden firâr eylemesini her gün mesâil-i âdiye telâkki eden Alay Kumandanı Hikmet Bey, Yahya’nın izâlesi keyfiyetini ehemmiyetle telâkki ve aldığı jandarma kuvveti ile bizzat hareket etmiş ve nihayet Kuvâ-yı Milliye’ye mühim bir darbe vurmak suretiyle maksadına nâil olmuş bulunuyor. Mabadı var. (Mebus Sırrı).

5– Gebze’de teşkil edilmiş bulunan Kuvâ-yı Milliye’nin başsız kalması, bundan sonra oraları dehşete ilka edecektir.

6– Buralarca bütün Kuvâ-yı Milliye’nin istinâdgâhı bilinen Yahya’nın bu suretle imhâsı, efkâr-ı umumiyeyi bi-hakkın teşvîş etmiştir.

7– Yahya’nın izâlesi, Hükümetin Kuvâ-yı Milliye’ye karşı ba’demâ alacağı mütecâvizâne vaziyete delil addedilmektedir.

8– Bu hareket ecnebilerce dahi bilâ-şek Kuvâ-yı Milliye’nin nazar-ı hükümette kabil-i ihmal ve imhâ bir mahiyette görüldüğüne hükmedilecektir. Bu itibar ile tedâbîr-i lâzime ittihâz olunmalıdır. Mabadı var. (Mebus Sırrı).

1– 68 numaralı şifreye zeyldir: Mabad. Vaziyet-i teşevvüşten tahlîs ve Gebze kuvâsının hemen mutemet bir zata tefvizi tedbiri ittihâz olunmadığı takdirde, Üsküdar livası dahi dahil olduğu halde, bütün İzmit sancağında, ferd-i vâhidin Kuvâ-yı Milliye tarafdârlığı etmesine imkân bulunamayacağı kat’iyen bilinmelidir.

2– Jandarma Alay Kumandanı Hikmet Bey’in bilâ-ifâte-i vakt kaldırılması elzemdir.

3– İzmit livasında Kuvâ-yı Milliye’nin kesb-i mevcudiyet edebilmesi, nizamiye hizmetinde bulunan Kaymakam Fevzi Bey’in, jandarma kumandanı olmasına mütevakkıftır. Başka çare yoktur. Bunu ehemmiyetle arz ediyorum. (Mebus Sırrı)

1– 79 numaralı şifreye zeyldir:

Kuvâ-yı Milliye’nin, Anadolu taraflarında, istiskal edilmekte olduğu hakkında deveran eden şâyiat, hadise-i elîme üzerine muhâliflere daha ziyade kuvvet-bahş olduğundan, eski miknet ve zindegînin zıyâa uğramadığını gösterecek fiilî bir tedbir ittihâzı elzemdir.

2– Ali Fuat Paşa Hazretlerinin buraya kadar teşriflerini lüzumlu görmekteyim.

3– İzmit livasına ehemmiyet verilmesini ve ehemmiyet verildiğini gösterecek fiilî tedbirler ittihâzı lüzumunu tekrar için mecburiyet görüyorum. (Mebus Sırrı)

O tarihte İstanbul’da bulunan Rauf Bey de şu mektubu gönderdi:

Yahya Kaptan’ın teslim olduktan sonra itlâf edildiği buraca da anlaşılmıştır. Muhafızlığa mürâcaat edilmiş, feth-i meyyit ameliyatı da yapılmıştır. Takibat-ı kanuniyeyi hükümet, eline almıştır efendim. Arz-ı ta’zîmat eyleriz.$kitap$, 2597) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 27, $kitap$Vicdani vazifelerimden biri$kitap$, $kitap$Efendiler, Yahya Kaptan’ın katledildiğine şüphe kalmamıştı. Bu hakikat bilindikten sonra, katil olan hükümetin, takibat-ı kanuniyeyi eline almış olması, cinayet fâillerinin meydana çıkmayacağına delil değil miydi? Fakat Efendiler, zaman her şeyin, her hakikatin, tarihin samimî sinesinde mütâlaasını zamindir.

Muhterem Efendiler, hükümeti ve İstanbul’daki teşkilâtımız rüesâsını böyle çirkin bir cinayetin irtikâb olunmasına delâlete sâik olan esbâb ve müessiratın tetkikinin cidden şâyân-ı ibret netâyice müncer olacağına kani bulunduğum cihetledir ki zahiren ehemmiyetsiz gibi görülebilecek olan bir vakayı delâile ve vesâike istinâd ettirerek izah ettim. Bu izâhâtımla enzâr-ı millette vâzıh bir zemin-i tetkik husûlüne yardım edebildiysem vicdanî vazifelerimden birini yapmış olduğuma kani ve müsterih olacağım.

Efendiler, bu hadiseyi mütâlaa ederken, iki noktayı nazar-ı dikkatte tutmak faydalı olur! O noktalardan:

Birincisi; Sait Molla’nın mensup olduğu teşkilât-ı hafiye ve Gebze, Kartal havalisinde tamamen bu teşkilâta mensup eşhâs ve çetelerin rolü ve bu rolü, bizim adamlarımıza ve teşkilâtımıza atfetmekte ve vatanperver yaşâyân zevâtı iğfal ve iknada gösterilen mahâret ve muvaffakiyet.

İkincisi; İstanbul teşkilâtımızın rüesâsı ki bize Heyet-i Temsiliye’ye tâbi ve onun talimatı ve iş’ârâtı dairesinde hareketle mükellef bulunuyorlardı ve ancak bu mükellefiyeti, samimî ifa etmekle istikamet-i umumiyede isabetle yürümenin agleb-i ihtimal olacağını kabul eylemeleri icâp ederdi. Halbuki bu zevât, kendi akıl ve tedbirlerini Heyet-i Temsiliye’nin ikazları karşısında, yüksek görmekten fâriğ olamamışlar ve istiklâl-i hareketlerine mümânaat olunmasını, izzet-i nefis meselesi yaparak, asabileşmişler ve bu hiss-i sakîm taht-ı tesirinde, iğfal olunmaya kadar varmışlardır (Vesika: 212).

Şimdi Efendiler, vicdan ve şefkat sahibi olanları cidden dilhun eden bir telgrafı daha nazargâh-ı rikkatinize vaz’ederek, bu meseleye dair beyânâtıma hitam vereceğim:

Zevcim Yahya Kaptan, mahzâ zât-ı sâmîlerine olan münasebeti dolayısıyla bir cürm-i kanunisi olmaksızın, arz-ı teslimiyet ettiği halde, Gebze Jandarma Yüzbaşısı Nail ve Mülâzım-ı evvel Abdurrahman Efendiler tarafından alçakçasına şehit edildi. Bütün Tavşancıl ahalisi vakanın şahididir. İhkak-ı hak için Adliye ve Dahiliye Nezaretlerine mürâcaat edildi. İki nefer yetim ile perişan bir halde bulunuyoruz. Bu bâbda teşebbüsât ve muâvenet-i samilerine muntazırız ferman.

335 sonbaharında karşılaştığımız diğer bazı vakayi

Efendiler, Yahya Kaptan meselesine, 20 Teşrinisani 335 tarihinde temas ettik. Birçok mesafe ve zaman kat’etmek suretiyle, vakanın izahını ikmâl etmek zaruretinde kaldık. Şimdi, müsaade buyurursanız tekrar, bıraktığımız tarihe avdet ederek, vakayii takip edelim.

Ankara-Eskişehir şimendiferinin işletilmesine, İtilâf Devletleri tarafından mümânaat edilmişti. Bu hattın işletilmesi için, Düvel-i İtilâfiye mümessilleri nezdinde, şedîd bir surette protesto edilmesi, 21 Teşrinievvel 336’da Ankara Heyet-i Merkeziyesi’ne bildirildi.

Adana teşkilâtı müteşebbislerinin, Niğde’ye veya Kayseri’ye gelerek, bizimle temasta bulunmak suretiyle idâme-i faaliyetleri temîn edildi.

Aydın cephelerinde vaziyet hergün kesb-i nezaket ve ciddiyet peyda etmekte olduğundan, Salih Paşa ile Amasya’da kararlaştırdığımız vechile, Donanma Cemiyeti’nin dört yüz bin lirasının bu cephelerin ihtiyâcâtına tahsis edilmesini Harbiye Nâzırı’na yazdık. Bu cephedeki mücahidîne esliha, cephane itasını ve cephenin makineli tüfek ve topçu kıtaatıyla takviyesini, Konya’da On İkinci Kolordu Kumandanı’ndan ricâ ettik.

Efendiler Fransızlar, Bandırma-Soma şimendifer hattının murakabesi bahanesiyle Bandırma’ya bir müfreze çıkarmışlardı. Asayişi mükemmel olan Bandırma’ya asker ikamesine hakları olmadığı bedîhî idi. Bu noktaya, 24 Teşrinisani 335’te On Dördüncü Kolordu ve Elli Altıncı Fırka Kumandanlarının nazar-ı dikkatini celp ettik.

Ecnebi zâbitleri, Aydın cephelerinde dolaşarak propaganda yapıyorlar ve vaziyeti anlıyorlardı. Bu gibi zâbitlerin cephede kıtaat ile temasına kat’iyen meydan verilmemesini ve resmî mürâcaatlarının hükümete, eğer Kuvâ-yı Milliye’ye ait bir söyleyecekleri olursa heyet-i merkeziyelerimiz vasıtasıyla bize mürâcaatları lüzumunun kendilerine tebliği ve propaganda yapanları olursa, tahte’l-hıfz mıntakadan ihrâcları ve mecburiyet-i kat’iye hâsıl olursa, cephede görülecek İtilâf askerlerine de silâh istimâl edilmesi cepheye bildirildi.

Efendiler, biz İzmir ahalisinin de fiilen intihâba iştirakini temîn etmek istiyorduk ve o yolda muhtelif vesâitle maksadımızı iblâğ ediyorduk. Fakat Yunanlılar, bi’t-tabi mâni oluyordu.

29 Teşrinisani 335 tarihinde bu hususu Düvel-i İtilâfiye mümessilleri ve bî-taraf sefaretler nezdinde protesto ettik ve bundan İzmir Telgraf ve Posta Başmüdürü bulunan Ethem Bey’e yazarak, İzmir ahalisini de haberdâr etmek istedik.

Efendiler, ihtimal birçoklarınızın hatırındadır. İşgal zamanında Adana’da Ferda namında, Kuvâ-yı Milliye aleyhinde bir ecnebi gazetesi intişar ediyordu. Bu gazete mahzâ, Anadolu efkâr-ı milliyesini iğfal ve ızlâl maksadıyla ve bizim aleyhimizde, hezeyanlarla mâlî sütunlara mâlik idi. bi’t-tabi, bu gazetenin dahile girmesine mümânaat ettik.

Fakat bu gazetenin memlekette okunmasını elbette faydalı gören, Ali Rıza Paşa Kabine’sinin Dahiliye Nâzırı Cemal Paşa’nın mükerreren tezkiye eylediği Damat Şerif Paşa, Ferda gazetesinin bu zehirli paçavranın serbestî-i duhûlüne mümânaat olunmaması için emirler vermişti. Bu sebeple, Şerif Paşa’nın arkadaşı Cemal Paşa’nın, 3 Kânunuevvel 35’te nazar-ı dikkatini celbe lüzum gördük.

Ankara'ya geliş

Efendiler, Meclis-i Mebusan’ın İstanbul’da toplanmasına mâni olamamak zarureti üzerine, İstanbul’da ictimâ edecek Meclis’te, “vatanın tamamîsini, devlet ve milletin istiklâlini temînden ibaret olan gayeyi muhafaza ve müdafaa için müttefik ve azimkâr bir grup vücuda getirmeyi” yegâne çare olarak mütâlaa ettik. Bunun temîni için, malûmunuz olduğu vechile, 18 Teşrinisani 335 tarihli talimat ve ta’mîmde mebusların muayyen mahallerde grup, grup ictimâ ederek, müdâvele-i efkâr edecekleri mühim noktalardan biri olarak bu meseleyi kaydetmiştik.

Aynı tarihte, düşündük ki bu grubun teşkilini temîn için her livadan birer mebusu Eskişehir’e davet edelim. Eskişehir üzerinden şimendiferle İstanbul’a gidecek mebusları da davet edeceğimiz mebuslarla birleştirdim ve bizzat Eskişehir’e giderek, umumi bir ictimâ yaparak, esaslı bir surette müdâvele-i efkâr edelim. Bu meyânda, İstanbul’da, mebusanın emniyetlerine müteallik tedâbîri de mevzu-i bahis etmek istiyorduk. Fakat bundan sonra vereceğim izâhâtla, aynı ictimâı Ankara’da kalarak yapmayı tercih ettik. Daha bir ay kadar Sivas’ta kaldıktan sonra nihayet Ankara’ya hareket ettik.

Ankara’ya muvâsalatımızı, 27 Kânunuevvel 335 tarihli, şu açık tebliğ ile ta’mîm ettik:

Sivas’tan Kayseri tarîkiyle Ankara’ya hareket eden Heyet-i Temsiliye, bütün güzergâhında ve Ankara’da, büyük milletimizin hâr ve samimî tezâhürât-ı vatanperverânesini içinde bugün muvâsalat eyledi. Milletimizin gösterdiği eser-i vahdet ve azim, memleketimizin temîn-i istikbâli hakkındaki kanaatleri, lâ-yetezelzel bir surette tarsîn edici mahiyettedir.

Şimdilik, Heyet-i Temsiliye merkezi Ankara’dır. Takdim-i hürmet eyleriz efendim.

2 Kânunusani 336 tarihinde, cemiyet heyet-i merkeziyelerine, Hacıbektaş’ta Çelebi Cemalettin Efendi’ye, Mutki’de Hacı Musa Bey’e ayrıca bir tebliğde bulunduk.

Bu tebliğimizin metni ve tarz-ı tahriri, şöyle idi:

... Seyahatimizdeki müşahedât ve tetkikatımız, bizlere, Cenâb-ı Hâfız-ı Hakiki’nin inayet-i rabbaniyesiyle tecelli eden millî birliğimizin müstenid olduğu teşkilât-ı milliyenin taazzuv etmiş ve mukadderât-ı millet ve memleketi tahlîs için bi-hakkın şâyân-ı istinâd bir kuvvet ve kudret haline gelmiş olduğunu, maaa’ş-şükran gösterdi.

Vaziyet-i hariciye, bu millî azim ve vahdet sayesinde Erzurum ve Sivas Kongresi esâsâtı dairesinde, menâfi-i mülk ü millete müsait bir şekle girmiştir.

Mukaddes vahdet ve azm ü imanımıza istinâden mutalebât-ı meşrû’amızın temîni gününe kadar, kemâl-i sebat ile çalışılması ve bu beyânâtımızdan, köylülere kadar milletin dahi haberdâr kılınması ta’mîmen ricâ olunur.

Kâzım Karabekir Paşa Heyet-i Temsiliye'nin Ankara'ya gitmesine taraftar değildi

Efendiler, Heyet-i Temsiliye merkezinin, Ankara’ya nakli fikri oldukça eski idi. Bu fikir ilk mevzu-i bahis olduğu sıralarda, Kâzım Karabekir Paşa’dan vürûd etmiş olan bir telgrafı aynen burada zikredeceğim:

Heyet-i Temsiliye’ye: Kuvâ-yı Milliye’yi temsil eden heyet-i aliyyenin, değil Ankara’ya, hatta Sivas’ın garbına bile geçmemesi fikrindeyim. Çünkü şarkî vilâyâtın Kuvâ-yı Milliye’sini teşkil eden heyetin bütün bütün uzaklaşması dolayısıyla bu vilâyetlerin teşkilâtsızlığını mûcib olacağı gibi, şimdiye kadar pek meşrû’ ve mantıkan idâre edilmekte olan harekât-ı milliyenin; öteden beri daima her bir teşebbüsümüzü fena görmek ve göstermek isteyen düşmanlarımızca sâbıkı misillû, bir yerde muhafazası için Heyet-i Temsiliye’nin Sivas’tan garba geçmemesi mütâlaasında bulunduğumu arz eylerim.

Böyle bir telgrafnamenin, asl ü esası olamayacağına hükmetmek istedim. Fakat ne çare ki bu şifre telgrafname Erzurum’dan, Sivas’ta Üçüncü Kolordu’ya keşîde edilmiştir. Şifre mahlûlünün altında “Açıldı. Fethi, 4/5 minh” yazı ve imzası olduğu halde de Üçüncü Kolordu’dan bize gönderilmiştir.

Efendiler, Kâzım Karabekir Paşa, davetimiz üzerine Sivas’a geldikten ve birlikte müzakerede bulunduktan sonra şüphesiz bu telgrafname ile evvelce bildirdiği fikir ve mütâlaasında isabet olmadığını görmüş olacaktır. Fakat bu fikir ve mütâlaadaki isabetsizliği anlamak için behemehâl vicâhen müdâvele-i efkâra hiç de hacet olamayacağı bedîhîyâttandır. Bu fikir ve mütâlaanın istinâd ettirildiği sebeplere en basit bir nazar atfetmek, onların butlânını anlamaya kâfi gelir zannederim.

Bir defa, Heyet-i Temsiliye’nin yalnız, şarkî vilâyâtın Kuvâ-yı Milliye’sini teşkil veyahut temsil etmediği ve belki bütün memleketin –Anadolu ve Rumeli’nin– Kuvâ-yı Milliye’sini temsil eylediği çoktan ma’lûm olmuş bulunmak lâzımdı. Bâ-husûs, bu nokta üzerinde günlerce devam eden telgraf başı münakaşaları olmuştu. Bir de Heyet-i Temsiliye’nin Sivas’tan Ankara’ya nakletmesi, şarkî vilâyetlerin teşkilâtsızlığını mûcib olacak bir sebep teşkil edemezdi. Heyet-i Temsiliye’nin, şarkî vilâyetlere Sivas’tan telgrafla verdiği evâmir ve talimatı, Ankara’dan aynı suretle verebileceğine şüphe yoktu.

Fakat Heyet-i Temsiliye’nin şark vilâyetlerinden ziyade garp vilâyetlerine, İstanbul’a yakın bulunmasını istilzam eden ve haklı gösteren esbâb-ı mantıkiye elbette çok idi. Evvelâ, garp ve garb-ı cenubî vilâyetlerimizden fiilen düşman işgali altına alınmış olanlar vardı. Bu vilâyetlerimizi işgal eden düşman karşısında, esaslı müdafaa cepheleri teşkil ve onların esbâb-ı tarsînini temîn etmek lâzımdı. Halbuki şark vilâyetlerimizde böyle fecî bir vaziyet yok idi. Kat’î olarak karîb bir tehlike-i fiiliye de muhtemel görülmüyordu. Baîd bir ihtimale göre, faraza şarktan Ermenilerin fiilî bir tecavüzü kabul olunsaydı bile, onun karşısında Kuvâ-yı Milliye ile takviyesi mukarrer olan kendilerinin taht-ı kumandasında, On Beşinci Kolordu hazır bulunuyordu. Fakat İzmir cephelerinde muhtelif tarz-ı kumandalar, muhtelif mahiyette kuvvetler ve muhtelif ve mütenevvi, menfî menâbiden muzır tesirler vardı. Adana işgaline karşı henüz cephe teşekkül edememişti.

Vaziyet-i umumiyeyi idare ve sevk mesuliyetini deruhde edenler en mühim hedefe ve en yakın tehlikeye mümkün olduğu kadar yakın bulunmalıdırlar

Binâenaleyh, usûl ve kaide şudur ki vaziyet-i umumiyeyi idâre ve sevk mes’ûliyetini deruhde edenler, en mühim hedefe ve en yakın tehlikeye mümkün olduğu kadar yakın bulunur. Yeter ki bu takarrüb, vaziyet-i umumiyeyi nazardan mehcûr bırakacak derecede olmasın!

Ankara, bu şerâiti câmi bir nokta idi. Her halde cephelerle iştigal edeceğiz diye Balıkesir’e, Nazilli’ye veyahut Karahisar’a gitmiyorduk. Fakat cephelere ve İstanbul’a şimendiferle merbût ve vaziyet-i umumiyeyi idâre nokta-i nazarından Sivas’tan asla farkı olmayan Ankara’ya gelecektik.

Meclis-i Mebusan’ın İstanbul’da toplanması zarurî görüldükten sonra ise Ankara’ya gelmek ne derece lüzumlu ve faydalı mütâlaa edilmek lâzım geldiğini izaha lüzum görmem.

Efendiler, Heyet-i Temsiliye’nin Ankara’ya nakletmemesi için sebepler serd olunurken, bu meyânda hele “öteden beri daima her teşebbüsümüzü fena görmek ve göstermek isteyen düşmanlardan” bahsedilmiş olmasına hiçbir mâna veremedim. Fi’l-hakika, kendisinin dediği gibi düşmanlar bizim hangi hareketimizi, hangi teşebbüsümüzü iyi görmüşlerdir veya görebilirler ki ona göre hareket edelim!

Eğer bu fikir ve mütâlaayı tevlîd eden: “İstanbul’da âmâl-i milliyeye mutabık bir Ali Rıza Paşa Hükümeti vardır. Meclis-i Mebusan da orada ictimâ ederek mukadderât-ı millet ve memleketi murakabeye başladıktan sonra, Heyet-i Temsiliye’nin garp cepheleriyle, Meclis-i Mebusan ile alâka ve münasebetine ne lüzum kalır. Bu takdirde, Heyet-i Temsiliye’nin yalnız şark vilâyetlerinin teşkilâtıyla iştigal ve iktifâ eylemesi vâfi ve daha nâfi olmaz mı?” gibi bir mülâhaza ve mütâlaa idiyse, bir dereceye kadar şâyân-ı teemmül görülebilir. Fakat bu takdirde de vaziyet-i umumiyeyi ve hakikat-i ahvâl ve şerâiti görüşte ve tarz-ı telâkkide Heyet-i Temsiliye ile Kâzım Karabekir Paşa arasında gayr-i kabil-i imlâ bir hendek olduğunu kabul etmek icap eder.

Heyet-i Temsiliye’nin Ankara’ya gelmesini düşmanlar fena görecektir noktasında daha çok tevakkuf edilerek belki dermeyan edilmiş olan fikir ve mülâhazanın menba ve menşeine daha ziyade nüfûz edilebilirse de bizim şimdilik buna hasredecek fazla zamanımız yoktur.$kitap$, 1186) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 28, $kitap$Yeni mebuslarla Ankara'da görüşmek teşebbüsü$kitap$, $kitap$Efendiler, bundan evvel bahsettiğim vechile bir iki günlük bir ictimâ ve müzakere maksadıyla, mebusları davet için ilk yazdığımız telgrafta –ki bu telgraf suretini matbû olarak tahrîrât halinde posta ile göndermiştik– maksattan bahsettikten sonra “Heyet-i Temsiliye’nin bulunacağı mahalde zaman-ı ictimâ, gönderilecek mebusların isim ve adresleri ma’lûm olduktan sonra bi’l-muhabere kararlaştırılacaktır. Heyet-i Temsiliye, karîben İstanbul’da yakın bir mahalle nakledecektir.” denmişti (Vesika: 213).

Ankara’ya muvâsalatımızda, Ankara-Eskişehir hattı işlemeye başlamış olduğundan evvelki tebliğimize 29 Kânunuevvel 335 tarihinde yaptığımız bir zeyl ile mebuslarla mahall-i mülâkat olmak üzere Ankara’yı tesbit ve ta’mîmen tebliğ ettik. Bu ta’mîmin bir maddesi de diğer mebuslardan mümkün olduğu kadar fazla zevâtın müzakereye iştiraki son derece arzu edilmekte olduğu kaydından ibaretti (Vesika: 214).

Efendiler, neticesinden pek ziyade faide me’mul ettiğimiz bu teşebbüs-i hayırhâhâne ve vatanperverânenin dahi İstanbul ricâli tarafından önüne çıkıldığını arz edersem hayret etmezsiniz zannederim.

Müsaade buyurursanız, bu ciheti biraz izah edeyim. Biz mebusları, Ankara’ya davet ederken, birtakım zevât da bu daveti hükümsüz, mutasavver ictimâı akîm bırakmak için mukabil tedbir ve teşebbüs alıyorlarmış... Bazı mebusların verdikleri telgraflarla, bu hususa muttali olduk. Meselâ, Burdur Mebusu Hüseyin Bâki imzalı ve 29 Kânunuevvel 335 tarihli şöyle bir telgraf vürûd etti:

İstanbul’da ictimâ eden mebuslar namına Aydın Mebusu Hüseyin Kâzım imzasıyla Heyet-i Teftişiye Riyâseti’ne gelen telgrafta, en serî vasıta ile Darü’l-hilâfet’e gelmekliğim elzemiyeti iş’âr edilmekte ve bugün de Dahiliye Nezareti’nden mevrûd telgrafta dahi azîmetim bildirilmekte.

Mukaddema Heyet-i Temsiliye namına Mustafa Kemal Paşa Hazretleri tarafından vâki olan emir ve iş’âr üzerine nokta-i nazarım arz ve izah kılındığı halde henüz bu bâbda bir emir telâkki edilemediğinden iş’âr-ı devletlerine kemâl-i ehemmiyetle muntazırım efendim.

Akdağmadenî Mebusu Bahri imzalı Ve aynı tarihli bir telgrafta da:

Aydın Mebusu Hüseyin Kâzım imzasıyla vürûd eden telgrafta, mebusların en serî vasıta ile Dersaadet’e gelmeleri bildiriliyorsa da Heyet-i Temsiliye’ye aza intihap olunan mebuslar mı yoksa bi’l-umûm mebuslar mı davet olunduğunda tereddüt edilmiştir. Lütfen hatt-ı hareketimin tayinine müsaadeleri müsterhamdır ferman.

Efendiler, buna mümâsil telgraflar tevali etti. Bu iş’ârâttan sühûletle müstebân olmakta idi ki mebus arkadaşlar, Heyet-i Temsiliye ile hükümeti ve İstanbul’dan bütün mebusları davet etmek salâhiyetini kendinde görebilen zevâtı, maksad-ı müşterekte hem-fikir ve hem-ahenk telâkki ediyorlardı. Hükümetin ve mebhus zevâtın menfî muzmerrâtını hâtır u hayallerine bile getiremiyorlardı. Olsa olsa, bizimle İstanbul’daki zevât arasında, yeni takarrür etmiş bir vaziyet bulunduğunu veyahut arada tertip noktasından bir yanlışlık olabileceğini zan ve farz eylemiş oldukları, iş’ârlarındaki saffet ve samimiyetten anlaşılmakta idi.

Mürâcaat eden mebuslara, verdiğim cevap şu idi:

Hüseyin Kâzım Bey’in iş’ârı ile bizim bir gûnâ alâkamız yoktur. Mûmâileyhin vaziyete tamamen âgâh olmadığı anlaşılıyor. 17 ve 29.12.335 tarihli telgrafnamelerimiz ahkâmınca hareket, menâfi-i milliye ve vataniyemize daha muvâfık olduğu cihetle onların tesrî’-i icabını ve Kâzım Bey’in hôd-be-hôd vuku bulmuş olan iş’ârına münasip cevap itasını ve keyfiyetin iş’ârını ricâ ve takdim-i ihtirâmât eyleriz efendim.

Umum mebuslara da şu ta’mîmi yazdık:

Aydın Mebusu Hüseyin Kâzım Beyefendi’nin mebusîn-i kirâmdan bazılarına, Dersaadet’e sür’at-i hareketlerine dair telgrafnameler keşîde eylediği anlaşıldı. Bu teşebbüs, mîr-i mûmâileyhin vaziyete tamamen âgâh olmadığını gösterdiğinden kendisine vaziyet ifhâm ve . . . . tarih . . . . numaralı tebligata dair ma’lumât ita ettirildi. Binâenaleyh, Heyet-i Temsiliye’ce istirham olunduğu vechile Heyet-i Temsiliye azası olarak intihap olunmuş mebusîn-i kirâmla diğer mebusînden müzâkerâtta hazır bulunmak isteyen zevât-ı muhteremenin, Kânunusani’nin beşinden itibaren Ankara’ya teşrifleri tavzîhan istirham olunur.

30 Kânunuevvel 35 tarihli bir şifre ile de İstanbul’daki teşkilâtımıza: “Hüseyin Kâzım Bey’in teşebbüsünden bahsettikten sonra, kendisinin bizim tebligatımızdan haberdâr edilmesini ve müzâkerâtta hazır bulunmak arzu buyuruyorlarsa lütfen ve serian Ankara’ya teşrifleri lüzumunun ifhâmını” bildirdik (Vesika: 215).

Efendiler, biz İstanbul’daki teşkilâtımızdan haber beklerken, karşımıza bir zat çıktı. Bunun kim olabileceğini tahminde güçlük çekmezsiniz zannederim. Ma’lûm ya bizim İstanbul’da hem murahhasımız ve hem de nâzır olan zat... Cemal Paşa... Evet; 1 Kânunusani 336 tarihli şu telgraf Harbiye Nâzırı Cemal Paşa imzasıyla geliyordu:

Mustafa Kemal Paşa Hazretlerine:

Dersaadet’te bulunan mebusandan bir grup mürâcaatla, ita eyledikleri tahrirî metâlibini aynen ber-vech-i atî arz eylerim:

1– Meclis-i Mebusan’ın bir an evvel ictimâı elzemdir. Şu sırada bazı mebusların Ankara’ya davet edilmeleri, Meclis’in müsâraaten açılmasına mâni olacaktır.

2– Bu halin ve davet keyfiyetinin meydan vereceği su-i tefsir arasında en ziyade câlib-i dikkat-i ağyâr olan, kuvve-i teşriiyenin başka kuvvetlerin taht-ı tesirinde hareket etmekte olması zannıdır. Bunun dahilde ve hariçte pek büyük bir itimatsızlık tevlîd edeceği muhakkaktır.

3– Böyle bir hal ve vaz’da, Meclis’in kendisinden beklenilen hidemâtı ifa edebilmesi mümkün değildir.

4– Evvelce yapıldığı gibi mebuslarla temas ve münasebette bulunmak üzere salâhiyet-i vâsiayı hâiz bir zatın murahhas sıfatıyla İstanbul’a i’zâmı temîn-i maksada kâfidir.

5– Ankara’ya davet edilen mebusların tehir-i azîmetleri ve orada toplanan zevâtın da hemen İstanbul’a hareketleri hakkında yeniden tebligat-ı seria ifasına intizâr edilmektedir.

Efendiler, bu tarz-ı hareket ve iş’ârda bir samimiyet ve necâbet görüyor musunuz? Evvelâ, bizim, mebuslarla ictimâ akdi kararımız ve bu bâbdaki tebligatımız, bundan bir buçuk ay evvelinden beri ma’lûm idi. Eğer bu hareketimiz menâfi-i vataniyeye cidden gayr-i muvâfık ve mahzurlu görülmüş idiyse, bizimle aynı gaye-i milliyeyi takip ettiklerini iddia etmekte bulunan efendilerin ve hükümetin, bizim davet ettiğimiz mebuslara, İstanbul’a celp telgrafları yazmadan evvel bizimle anlaşması, hiç olmazsa nokta-i nazar ve teşebbüslerinden bizi haberdâr eylemeleri iktiza eylemez miydi? Böyle yapmayıp da doğrudan doğruya Darü’l-hilâfe’ye hareketlerini tesrî’ ettirmek için heyet-i teftişiye riyâsetleri vasıtasıyla, Şeyh Muhsin-i Fâni’nin ve Dahiliye Nâzırı’nın imzalarıyla, taşradaki mebusları sıkıştırıp şaşırtmak ve emr-i vâki ihdâsıyla bizim teşebbüsümüzü akamete uğratmaya kalkışmak doğru muydu?

Saniyen efendiler, tecdîd-i intihap aylarca ve aylarca icrâ olunmayıp müddet-i muayyene-i kanuniye çoktan geçirilmiş olduğu tarihlerde, hiç de istical göstermeyi tahattur etmiyen bu efendiler, bizim Erzurum’dan, Sivas’tan beri namütenahi teşebbüsât ve faaliyetimizin bir eser-i muvaffakiyeti olarak, temîn edilebilen tecdîd-i intihaptan sonra ve her birerlerinin mebusluklarını ayrıca tavassut ve takip ile temînden sonra nihayet üç-beş gün gibi kalil bir teehhür ve bâ-husûs bu teehhür büyük bir gayenin ve bâ-husûs İstanbul’da toplanmak gafletini gösterenlerin şahıslarının dahi masûniyetine müteallik tedâbîrin temîni esbâbını tezekkür maksadıyla olduğuna göre, bu efendileri bu kadar isticale sevk etmeli miydi? Hiçbir tedbir ve karar almadan, bir an evvel, maruz-ı hakaret ve rezalet olmakta istical, neden ileri geliyordu?

Salisen efendiler, saf ve nezih arkadaşlarını bi’l-iğfal İstanbul’da, kendilerinin dahil oldukları tehlike ve hakaret çemberine, sür’at-i serîa ile sokmak istiyen bu efendiler, Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti’ne mensup değiller miydi? Bu millî cemiyetin azası bulunmuyorlar mıydı? Bir cemiyetin efrâd ve azası, mebus oldukları halde dahi cemiyetin liderleriyle müdâvele-i efkâr ederek en nihayet, tesbit olunacak program dahilinde harekete mecbur değil midirler? Dünyanın her tarafında, bütün medenî hey’ât-ı ictimâiyede bu böyle değil midir?

Bir grubun, bir fırkanın liderleriyle temas ve münasebete gelmesinden, kuvve-i teşriiyenin başka kuvvetlerin taht-ı tesirinde hareket etmiş olduğu zannının tevellüd edeceği vahimesinden ve bunun enzâr-ı ağyârın câlib-i dikkati olacağından, neden havf ediliyordu? Bu efendiler, tecdîd-i intihâbı ve mebusların intihâbını temîn etmiş olan teşkilât kuvvetinin taht-ı tesirinde görülmeyi, mutena şeref ve haysiyetlerine münâfi mi buluyorlardı?

Mebusların, memleket dahilinde kuvvetli bir millî teşkilâta mensup olduklarını ve o teşkilât-ı şâmilenin tesbit eylediği muayyen gayelerden ayrılmayacağını ve her ihtimale karşı, o teşkilât kuvvetinin taht-ı tesirinde bulunduklarını, açık bir vicdan ve alınla ilân etmenin, asıl bunun dahilde ve hariçte en büyük itimat ve saygıyı temîn edebileceğini bu efendiler takdir edemiyorlar mıydı?

Ve asıl bu salâbet-i vicdan ve kanaatte bulunup muayyen gaye-i milliyeyi temîn yolunda her tehlikeyi iktihâma hazır bir hal ve vaziyet alınmadıkça, Meclis’in kendisinden beklenilen hidemâtı ifa edebilmesine imkân olamayacağını anlamak, kehanete mi yoksa vâki olduğu gibi tecavüz ve hakarete miskince mutavaata mı vâbeste idi?

Bu efendiler, benim şahsen mebuslarla temasta bulunmamı arzu etmiyorlar ve yine hükümet ve bazı efendiler, benim İstanbul’a da gitmemi câiz görmüyorlar. Ancak, salâhiyet-i vâsia ile bir murahhasın gönderilmesini tavsiye ediyorlar. Doğrusu bu noktadaki akıl ve ferasetlerine diyecek yok! Gönderdiğimiz murahhaslar değil miydi ki milletvekillerinin düşman pençesine girmesine birinci derecede müessir olmuşlar ve en nihayet, kendi şahıslarını bile müdafaa tedbir ve çaresini tatbikten âciz olduklarını isbât eylemişlerdir.

Mebusların, hôd-be-hôd davetlerinde, iğfal ve emr-i vâki ihdâsına muvaffak olamadıktan sonra, bizim tarafımızdan tebligat icrâ ettirmeyi talepte de gösterilen nezaket pek ince değil midir? Efendiler.

Muhterem Efendiler, bu bahsettiğim telgrafa cevâben, evvelâ şu kısa şifreyi yazdım:

C: Sahib-i takrir mebusların isimlerinin ve bu takriri kime hitaben verdiklerinin iş’ârına muntazırız efendim.

C: 5 Kânunusani 1920.

Mustafa Kemal Paşa Hazretlerine:

Mebusların esâmisi şunlardır: Hüseyin Kâzım, Tahsin, Celâlettin Arif, Hâmit... ilh. dir. Bana getirenler baştaki iki zattır.

Efendiler, bi’l-âhire bize verilen ma’lumâta nazaran bana telgraf yazan zevât, mebuslardan mürekkeb bir grup değildi. Sadrazam, şahsen tanıdığı Hakkı Bey namında bir zatı –Siverek mebusu olduğu ma’lumâtı üzerine– ve Hüseyin Kâzım Bey’i nezdine davet ederek, bana hitaben kısa bir telgraf yazdırmış. Bu telgrafı, elden bazı zevâta imza ettirmişler. Şifre gönderilmek üzere Hakkı ve Hüseyin Kâzım Beyler Cemal Paşa’ya götürmüşlerdir.

O halde, beş maddelik ve takrir namı verilen telgrafname bi’l-âhire uydurulmuştur. Zaten, takrirden bahsolunduğu halde, bunun takdim olunduğu makamın henüz mevcut olmaması da meselede hile ve maksad-ı mahsus olduğunu irâeye kâfidi. Henüz Meclis açılmış ve Meclis Riyâseti vazifeye başlamış değildi. Maahaza Cemal Paşa’nın bu telgrafını aldıktan sonra, şu şifre telgrafı yazdım:

Hüseyin Kâzım, Tahsin, Celâlettin Arif, Hâmit Beyefendilere:

Ankara’ya gelmenin su-i tefsirata uğrayacağına dair, Harbiye Nâzırı Paşa Hazretleri vasıtasıyla iblâğ buyurulan mütâlaalarına vâkıf olduk. Mesele, vatan ve milletin hayatıyla alâkadardır. Meclis-i Millî’de, teşkilât-ı milliye üzerine müstenid, kuvvetli bir grup husûle gelmez ve Sivas Umumî Kongresi’yle milletin cihana ilân eylediği mukarrerât, ekseriyet-i azîme tarafından bir akide ve düstûr ittihâz kılınamazsa, vahdet-i milliyemizin temîn edeceği muvaffakiyet heba olur. Memleket bir felâkete ma’rûz kalabilir. Binâenaleyh, birtakım vatansız ve dinsizlerin propagandaları bizim için düstûrü’l-amel olamaz. Gaye, milletin necât ve vatanın halâsıdır. Bir iki gün için teşrifleriyle müdâvele-i efkâr ve tevhîd-i âmâl edilmek bizce pek mühimdir. Buna nazaran tarz-ı hareketin tayini menût-ı rey-i âlileridir. Arz-ı ihtirâmât eyleriz efendim.

Bayburt'ta bir yalancı peygamber

Muhterem Efendiler, İstanbul’un temas ve izahında bulunduğumuz can sıkıcı vaziyetiyle uğraşırken, memleketin aksa-yı şarkında da bir yalancı peygamberin ihdâs ettiği mühimce ve kanlı bir vaka cereyân ediyordu. Buna dair On Beşinci Kolordu Kumandanlığı’ndan müteaddit raporlar vürûd ediyordu. Bayburt’a dört saat mesafede Hart karyesi vardır. Bu karyede mukîm Eşref namında bir şeyh, Şiilik telkinatında bulunuyormuş. Bundan müteesir olan Bayburt Müftü ve ulemâsı Şeyh’i celb ederek isticvâb eylemek için teşkil eyledikleri bir heyeti Hart’a göndermişler ve hükümet-i mahalliye namına Şeyh’i davet etmişler... Şeyh bu davete icâbet etmemiş... Hükümet-i mahalliye 50 kişilik bir müfreze göndermiş. Bundan büsbütün münfail olan Şeyh, müridânıyla birlikte müfrezenin esliha ve mühimmâtını almış ve efrâd ve zâbitânını esir ve bazılarını şehit etmiş... Bunun üzerine, civardan bazı kıtaat Bayburt’a sevk olunmakla beraber meselenin kan dökülmeksizin, muslihâne halli tercih edilmiş... Şeyh nezdine ulemâ ve ümerâdan mürekkeb birkaç heyet gönderilmiş... Hükümete mutavaatı için nasâyihte bulunulmuş... On altı gün, bu suretle zayi edilmiş. En son giden Erzurum kadısı heyetinin de ricâsı Şeyh Eşref üzerinde müessir olamamış. Bilakis Şeyh, bunlara hitaben: “Hepiniz kâfirsiniz! Kimseyi tanımam, itaat etmem, harbedeceğim. Allah, bana şeriat ilânına memursun dedi” tarzında bir ültimatom vermekle beraber, bir taraftan da köylere, “sahib-i şeriat” ve “mehdi-i muntazar” imzalarıyla birtakım beyannameler göndererek halkı iğfal ve kendisine iltihak ettirerek isyan etmiş... Bunun üzerine, bizzat Bayburt’a gelip Dokuzuncu Fırka’nın kumandasını alan Kaymakam Halit Bey, 25 Kânunevvel 335 günü, kâfi kuvvetle Hart’a hareket eder. Şeyh, topladığı âsilerle müdafaaya karar verdiğinden topçu ve piyade kuvvetleriyle müsaademe ve muharebeye ihtiyaç hâsıl olur. Bu esnada, Şeyh’in müritlerinden birtakımları da Hart’a yardım etmek üzere civar köylerde ictimâ ederler. Nihayet, Kaymakam Halit Bey’in doğrudan doğruya Bayburt’tan, bana gönderdiği 1 Kânunusani 336 tarihli şifresinde dediği gibi, “Hart meselesi, yalancı peygamberin ve oğullarının ve tevâbiinden bazılarının itlafı ve Hart’ın teslimiyle neticelenmiştir.”

Halit Bey, bu şifresinde mebuslara müteallık bazı ma’lumât da verdiğinden, kendisine 1/2 Kânunsani 336 tarihinde şu şifreyi yazdım:

Hart hadisesinde elde edilen muvaffakiyet-i birâderîlerini tebrik ve mebusların Ankara’ya gelmesi hakkında sarf buyurulan mesâiye teşekkür ederim.

Harbiye Nâzırı Cemal Paşa işbaşından genç kumanda unsurlarını uzaklaştırmak istiyor

Efendiler, Harbiye Nezareti ile Heyet-i Temsiliye arasında, müzmin hale gelmiş bir mesele vardı.

Nazır Paşa, İstanbul’da bulunan erkânı, kolorduların ve miralay rütbesindeki ümerâyı, fırkaların başına geçirmek istiyordu. sâir ümerâ ve zâbitânı da Anadolu’da kıtaata göndereceğinden bahsediyordu. Bu arzuyu bir prensip olarak ileri sürmüş ve tatbikatına da Harbiye Nezareti Müsteşar-ı Sâbıkı Ahmet Fevzi Paşa’yı, Ankara’da Ali Fuat Paşa’nın yerine Yirminci Kolordu Kumandanlığı’na ve Nurettin Paşa’yı da Konya’da Miralay Fahrettin Bey’in yerine On İkinci Kolordu Kumandanlığı’na tayin eylemek suretiyle bir emr-i vâki halinde yapmak istemişti.

Bu sistem takip ve tatbik olunduğu takdirde, Harb-i Umumî’de yetişmiş ve kolordu ve fırka kumandanlıklarına irtika eylemiş ne kadar genç erkân ve ümerâ varsa, şüphesiz kâffesi bu makamâttan teb’îd edilmiş olacaklardı. Çünkü İstanbul’da müterâkim eski erkân ve ümerâ, kıdemen ve rütbeten, ordu büyük cüz’-i tâmları başında bulunan genç kumandanlara takaddüm etmekte idiler.

Biz bu prensibin asla mürevvici olamazdık. Bilhassa içinde bulunduğumuz şerâit unutularak, böyle sakîm icrââta elbette muvafakat edemezdik. Binâenaleyh, Cemal Paşa’ya evvel ve âhir nokta-i nazarımızı ve tayin olunan yeni kolordu kumandanlarının gönderilmemeleri lüzumunu bildiriyorduk.

Fahrettin Paşa, kolordusu başında bulunarak, Aydın cephesine muâvenet ve müzaheretle meşgûl oluyordu. Ali Fuat Paşa, Ferit Paşa zamanında azledilmişti. Cemal Paşa, o haksız muameleyi tashih etmek istememişti.

Yirminci Kolordu’ya, Ankara’da bulunan Yirmi Dördüncü Fırka Kumandanı Kaymakam merhum Mahmut Bey vekâleten kumanda ediyordu. Ali Fuat Paşa, hem Kuvâ-yı Milliye Kumandanlığı yapıyor ve hem de hakikatte kolordusuna hâkim bulunuyordu.

Biz, kolordu ve fırka cüz’-i tâmlarında kumanda tebdilini, bâ-husûs makasid-i milliyeye tâbi ve o yolda hareket etmekte bulunan, şahısları ma’lûm kumandanları böyle vâhi ve kim bilir nasıl bir maksad-ı mahsusa mübteni prensibe feda etmemeye kat’iyen karar verdik. Yalnız, İstanbul’da bulunan genç ve fedakâr zâbitânın ve etıbbânın, bir an evvel, Anadolu’ya, ordu kıtaatına gönderilmesini faydalı ve şâyân-ı arzu buluyorduk. Cemal Paşa, Ankara’ya muvâsalatımız günlerinde bu mesele üzerinde daha çok ısrar ve istical göstermeye başladı. Meseleyi izzet-i nefis meselesi yaptı, istifa edeceğini bildirmekle tehdidâta başladı. Makine başında cevap itası hususundaki ısrarı üzerine, Harbiye Nâzırı’na 29 Kânunuevvel 35 tarihinde yazdığım şifrede:

Ali Fuat Paşa’nın kumandadan infikâkini biz esasen hiçbir vakit daimî kabul etmedik. Ahmet Fevzi Paşa’nın asaleten kumandanlığa tayini mevzu-i bahis olamaz. Sulhun takarrüründen evvel tasavvur ve tasvip edilen prensibin mevki-i tatbike konması mehâzîr-i azîmeyi dâidir. Harpte bilfiil iktisâb-ı makam ve mevki etmiş zevâtı, mâdûn vaziyete sokmak olamaz. Bu nâ-be-mevsim teşebbüsât, teşkilât-ı milliye için çalışmakta olan zevâtın iş başından ayrılmalarını ve bu suretle vahdet-i milliyenin müteessir olmasını müstelzimdir.

Açıkta kalmış muktedir zevât, kolordular dairelerinde ve kolorduların emrinde, mıntıka ve mevki kumandanlıklarına, ahz-ı askerlere tayin olunarak terfih olunabilirler.

Küçük rütbeli zâbitân ve etibbânın ise bir an evvel gönderilmesi lâzımdır. On İkinci Kolordu’ya gelince: Bu kolordu, muharebe eden Kuvâ-yı Milliye ile teşrik-i mesâi etmiş ve tarafeyn arasında fiile müstenid bir itimâd-ı mütekabil tahassul eylemiştir. Tebeddül kat’iyen câiz değildir. Oradaki vaziyetin de böyle bir hale asla tahammülü yoktur.

dedim.

Efendiler, bu mesele üzerinde Anadolu ve Rumeli’de bulunan bi’l-cümle kumandanlarla muhabere ederek, nazar-ı dikkatlerini celb etmiştim. Kânunusani bidayetinde, Ankara’da bulunan Fuat Paşa’ya olduğu gibi, Konya’da bulunan Fahrettin Paşa’ya da “Nurettin Paşa tayin olunacak olursa, kumandayı terk etmeyerek kemâkân vazife-i milliye ve vataniyenize devam etmeniz icap eylemektedir. Binâenaleyh bu bâbda vâki olacak tebligattan bizi vaktiyle haberdâr ediniz” emrini verdim.

Harbiye Nâzırı Cemal Paşa dediklerim yapılmazsa istifa ederim ve Meclis-i Mebusan'ın açılması bir hayal-i muhal olur diyor

Cemal Paşa Kânunusani bidayetlerinde, o tarihte Harbiye Nezareti Seryaveri bulunan Salih Bey’i –Sekizinci Kolordu Kumandanı Salih Paşa’dır– iki mektubunu ve bu mektuplara melfûfen Düvel-i İtilâfiye fevkalâde mümessillerinin 24 Kânunuevvel 335 tarihli müşterek bir takririni ve bu takrire hükümetin verdiği cevap suretini hâmil olarak gönderdi.

Cemal Paşa, bu mektuplarında da kumanda tebdil ve tensîki hakkındaki prensibinden ve tayin ettiği Ahmet Fevzi ve Nurettin Paşaların azîmetlerini temîn lüzumundan bahsediyor ve bilhassa “ordunun mühim kumanda makamlarında, son harekât-ı milliye ile ayân olarak meşgûl olmuş zevâtın bizzat ve resmen bulunmaları, harice ve bilhassa ecânibe karşı orduda siyasiyatın hükümrân olduğu manzarasını verir ve bu da her halde su-i tesiri mûcib olur. Nezaret, bi’l-fiil bu tesirâtın fiilî tesiri karşısındadır” diyordu ve yine istifasını tekrar ediyor ve bu defa, bu halde artık Meclis-i Mebusan’ın in’ikadı bir hayal-i muhâl olacağını ihbar ediyor (Vesika: 216).

Efendiler, bu meseleye mütedâir verdiğim cevapları şu suretle hulâsa edebilirim: “Mütâlaatımızda isabet olduğuna ait kanaatimizi tekrar ederiz. Ferit Paşa’nın miras-ı seyyiâtı olan Aydın cephesinin ve mıntıkasının ve oralardaki Kuvâ-yı Milliye’nin hal ve âtisini, son derece alâka ile nazar-ı dikkate alıyoruz. Âti için ümit-bahş bir vaziyetin temînini düşünüyoruz.

Ali Fuat Paşa’nın devlet nazarında, umûm nazarında her türlü tenkitten muarra bulunduğu kanaatinin mahfuziyeti şart-ı esasîdir. Harekât-ı milliye esnasında her ne suretle olursa olsun ileri atılmış olanların makam ve vaziyetlerinden infisâl ettirilmeleri, fedakârlıklarının kabahat olarak telâkki edildiğine atfolunur. Bu, mahfuziyeti müemmin olmak zarurî bulunan nikat-ı nazarımıza göre asla kabil-i tecvîz değildir.

Hükümetçe vârid siyasî mehâziri bertaraf etmek için yapılacak her şey yapılmıştır.

Ahmet Fevzi Paşa, bizimle teşrik-i mesâi kabiliyetini hâiz değildir. Ahmet Fevzi Paşa’nın vazife-i mahsusa ile geşt ü güzar ederken vâki, mantıksız ifadâtını bildirmiştik. Bunu me’mûl etmem buyurmuştunuz. Ahmet Fevzi Paşa’nın arkadaşlara yazdığı hususî bir şifrede, ordu bugünkü anarşi vaziyetinde kaldıkça memleket için felâket muhakkaktır, diyor. Bu zat, ordunun teşkilât-ı milliyeye müzâhir vaziyetini anarşi telâkki ediyor. Halbuki bilmek lâzımdır ki ordu, teşkilât-ı milliye kadrosu haricinde değil, belki onun ruh ve esasını teşkil etmektedir.

Ahmet Fevzi Paşa’nın Gönen’de ilk iş olarak yaptığı marifet, Anzavur meselesinden dolayı bin müşkilâtla ele geçirilen canilerin tahliyesini talep etmek olmuştur. Bizimle müdâvele-i efkâr eylemeden tayin ettiğiniz iki zatın adem-i kabulü hakkındaki zarurî ve muhik mütâlaamıza karşı bir izzet-i nefis meselesi yapmayınız. Bu, vatan ve millete sadakat ve merbutiyetle kabil-i telif değildir.

“İstifanız halinde, Meclis-i Mebusan in’ikadının bir hayal-i muhâl olacağı” hakkındaki kaydınızdan, Sadrazam da dahil olduğu halde Kabine’nin, meşrûtiyet-i idârenin aleyhdârı bulunduğu anlaşılmaktadır. Pek mühim olan bu noktanın tamamıyla teşrih ve izahı ricâ olunur.” (Vesika: 217)$kitap$, 1907) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 29, $kitap$Düvel-i İtilâfiye fevkalâde mümessillerinin Ali Rıza Paşa Kabinesi'ne verdikleri müşterek takrir$kitap$, $kitap$Efendiler, şimdi, Seryaver Salih Bey vedâatiyle gönderildiğini arz ettiğim, Düvel-i İtilâfiye fevkalâde mümessillerinin, Ali Rıza Paşa Kabinesi’ne verdikleri müşterek takrirden de bir nebze bahsedeyim:

Fransa, Büyük Britanya ve İtalya fevkalâde komiserleri, Karadeniz Ordusu Başkumandanı Sir George Milne ile Osmanlı Harbiye Nâzırı arasında cereyân eden birtakım muhhaberâta, Osmanlı Hükümeti’nin nazar-ı dikkatini celp ettikten sonra, “bu muhhaberâttan vâzıhan anlaşılıyor ki, Harbiye Nâzırı Cemal Paşa, Karadeniz Ordusu Başkumandanı’nın, Paris’teki Meclis-i Âli’nin kararlarına tebaan, verdiği talimatı tatbik edecek yerde, memuriyet-i âliyesinin istilzam ettiği mes’ûliyetten kaçınarak, birtakım gayr-i kabil-i kabul mazeretler ve sebepler serd etmiştir.

Fevkalâde komiserler, Harbiye Nâzırı’nın aldığı vaziyetin mûcib olacağı vahim netâyic hakkında Osmanlı Hükümeti’nin nazar-ı dikkatini celp etmekle beraber, Karadeniz Ordusu Başkumandanı tarafından tebliğ olunan konferans kararlarının tatbiki için ne gibi tedâbîr almayı düşündüğünü öğrenmek ister.

Fevkalâde komiserler, vakadan haberdâr olan Müttefikîn Meclis-i Âlisi’ni tenvîr etmek üzere, Meclis-i Âli namına verilen emirlerin, Harbiye Nâzırı tarafından yapılmaması hususunu, Osmanlı Hükümeti’nin nasıl mütâlaa ettiğini derhal bildirmesini talep eder.” diyorlar.

Efendiler, Osmanlı Hükümeti bu takrire verdiği cevapta: “İzmir’in bidayet-i işgalinin nasıl vuku bulduğunu, muhtelit komisyonun tahkikatını ve tahkikata kadar geçen zaman zarfında, Yunan yırtıcılığı karşısında halkın hıfz-ı hayat ve sıyânet-i namus kaydına düştüğünü ve hükümetle ordunun daima tahkik komisyonunun adl ü nasfetine itimat ettiğini ve yalnız akan kanları, muvakkaten olsun dindirmek için Osmanlı Harbiye Nezareti’nin, General Milne cenaplarına 23 Ağustos 335 tarihli tezkere ile teklifte bulunmuş olduğunu zikr ve bu teklifin, Yunan kıtaatıyla Kuvâ-yı Milliye arasına Osmanlı kıtaatı vaz’ından ibaret olduğunu ve bu teklifin reddolunduğunu” ifade ediyor.

Sonra, “mıntaka-i işgalin Yunan kıtaatından gayrı, İtilâf kıtaatı tarafından işgali teklifine ait, 20 ve 27 Ağustos 335 tarihli iki kıta tezkereye ve bunların da cevapsız kaldığına” işaret olunuyor.

Bundan sonra da; “General Milne cenaplarının, tahdîd-i hudûdu gösterir tezkerelerinin (3 Teşrinisani 335) Harbiye Nezareti’ne gönderildiği noktasına temas edilerek, Harbiye Nâzırı’nın böyle bir tebliğin ahkâmını tatbike re’sen salâhiyettar bulunmadığından, hükümete mürâcaatından ve hükümetçe de komiserlere arz-ı hal edildiğinden” bahsolunuyor.

Ba’dehu, –muvakkat hatt-ı hudûdun Yunanlılar tarafından tamamî-i işgaline mümânaat eden– kuvvetin ahali kütlesinden ibaret olduğunu söylüyor. Hükümetin ve ordunun halka mukavemet ibrâzında âciz olduğunu beyan ederek meselenin çare-i hal ve adlini tekrar niyaz ettikten sonra “gerek hükümet ve gerek Harbiye Nezareti güya Meclis-i Âli mukarrerâtını tatbik etmiyor gibi bir töhmetten artık tahlîse mürüvveten delâlet buyurulması” niyazlarına ihtirâmât-ı fâikasını da zam ve ilâve ederek cevapnameye hitam veriliyor (Vesika: 218).

Muhterem Efendiler, şimdi de Cemal Paşa’nın mektupları muhteviyâtında, temas ettikleri noktalara da işaret edeceğim.

Harbiye Nâzırı, bize İtilâf Devletleri komiserlerinin takririni okuturken, bir taraftan da öteden beri yaptırmak veyahut bizi yapmaktan menetmek istediği noktaları tekrar ve teyid ediyordu. Cemal Paşa, arzularını bu defa serd ve teklif ederken bu takriri de okutmak suretiyle, bizim ahvâl-i ruhiye ve maneviyemiz üzerinde müessir olmayı düşünmüş bulunduğuna, bilmem ihtimal vermek câiz olur mu?

Cemal Paşa, Düvel-i İtilâfiye’nin temâyülât-ı siyasiyesinden bahsettikten sonra, hükümet, Wilson prensipleri esası dahilinde kabul edebilecekleri ıslâhâtı vaad eden bir beyannameyi karîben neşredecektir. Dahiliye Nâzırı’nı gücendirmemelidir ve çünkü istifa eder. Bu takdirde buhran olur. Meclis’in küşâdında Dahiliye ve Hariciye Nâzırlarının tebdili muhakkaktır. Düşmanlar, Meclis’i küşâd ettirmemek istiyor, hatta Muhipler Cemiyeti’nin zât-ı şâhâneye mürâcaatla bu Meclis’in meşrû’ olmadığını beyan ve feshini isteyecekleri haber alındı (Vesika: 219) diyor ve mebusların Ankara’ya gelmesi meselesinden bahsediyor.

İtilâf Devletlerinin Karadeniz başkumandanı Osmanlı Devleti'nin harbiye nâzırına doğrudan doğruya talimat ve emir vermektedir

Şimdi efendiler, bu üç vesika muhteviyâtını göz önünde tutarak hep beraber kısa bir tahlil yapalım!

Komiserlerin takririnden anlıyoruz ki İtilâf Devletleri’nin Karadeniz Başkumandanı Mister George Milne, Osmanlı Devleti’nin Harbiye Nâzırı’na, Cemal Paşa’ya, doğrudan doğruya taht-ı emrinde imiş gibi talimat ve evâmir vermektedir. Cemal Paşa, şimdiye kadar bundan bize bahsetmedi.

Ve yine anlıyoruz ki, Osmanlı Devleti’nin Harbiye Nâzırı, aldığı talimat ve emirleri yapamamaktan ve gayr-i kabil-i kabul mazeretler ve sebepler serd etmiş olmaktan nâşi tahtıe ediliyor.

Harbiye Nâzırı’nın aldığı emirlerin ne olduğunu istidlâl ediyoruz ve ne için yapamamakta olduğunu da anlıyoruz. Çünkü Kuvâ-yı Milliye mânidir... Kuvâ-yı Milliye, Harbiye Nâzırı’nın ve hükümetin, Başkumandan Mister George Milne’in evâmir ve talimatına tevfîkan verdiği veya vereceği emirlere itaat etmiyor... İşte komiserler, Paris’teki Meclis-i Âli namına bunu kabil-i kabul mazeret ve sebep telâkki etmiyorlar. Demek istiyorlar ki hükümetseniz, Harbiye Nâzırı iseniz memlekete, millete, orduya hâkim olmalısınız! Hâkim iseniz, mazeretler ve sebepler kabil-i kabul değildir.

Efendiler, Ali Rıza Paşa Kabinesi 2 Teşrinievvel 335’te mevki-i iktidara geldi. Ondan evvel Ferit Paşa Kabinesi vardı. Buna nazaran, Kuvâ-yı Milliye ile Yunan kıtaatı arasına Osmanlı kıtaatı vaz’ına müteallik 23 Ağustos 335 tarihindeki teklifi yapan Ferit Paşa Kabinesi’dir. Mıntaka-i işgalin, yalnız İtilâf kıtaatı tarafından işgaline dair 20 ve 27 Ağustos 335 tarihindeki teklifi de yapan Ferit Paşa Kabinesi’dir.

Ali Rıza Paşa Kabinesi henüz bir teklif dermeyan etmiş değildir. Fakat bilakis 3 Teşrinisani 335 tarihinde işgal mıntakasına bir hudut tayin ve bu hudûda kadar Yunanlıların işgalini temîn hususunu Başkumandan Milne, Harbiye Nâzırı Cemal Paşa’ya emrediyor. İşte, Cemal Paşa’nın infaz ettiremediği emir bu oluyor. Şâyân-ı teşekkürdür ki gerek kendisi ve gerek mensup olduğu kabine, mevki-i iktidara geldiklerinden nihayet bir ay sonra, Kuvâ-yı Milliye’ye karşı âciz olduklarını, ecnebi komiserlere söyleyebilmişlerdir.

Efendiler, bu vesâikten anlaşılması lâzım gelen en mühim ve en mânidar nokta bence, Kabine’nin müşterek takrire cevâbında, komiserlerin dermeyan ettikleri noktalara kemâl-i tevazuyla ve büyük nezaketle cevap verilirken, bir cihet asla kale alınmıyor. O da Efendiler, Mister George Milne’in doğrudan doğruya Osmanlı Devleti’nin Harbiye Nâzırı’na emir ve talimat vermekte olmasıdır. Bu hal, ne teşkilât-ı milliyeye karşı izzet-i nefis meseleleri çıkaran Harbiye Nâzırı’nın ve ne de Osmanlı Devleti’nin istiklâlini temîn etmek mes’ûliyetini deruhde etmiş olan Kabine’nin izzet-i nefis ve haysiyetine dokunmuyor. Bu halin, kendilerinin haysiyetini ve devletin istiklâlini çoktan rahnedar eylemiş olduğunu fark etmek istemiyorlar. Hiç olmazsa protesto etmiyorlar. Hiç olmazsa, bu tasallut ve tecavüz-i istiklâl-şikenâneye vasıta olamayız diye feryâda cesaret edemiyorlar... Cesaret edemiyorlar Efendiler, çünkü korkuyorlar. Nitekim korktukları başlarına geldi. Bunu karîben göreceğiz. Korkmamak için, haysiyet-i insaniyenin ve izzet-i nefs-i millînin dûçâr-ı tecavüz olamayacağı muhît ve şerâitte bulunmak lâzımdır. Buna ehemmiyet vermeyenlerin zaten bir insan için, bir millet için gayr-i kabil-i tecavüz olarak mahfuziyeti, en büyük gaye-i namus olan mukaddesat hakkında, çoktan lâübali ve gayr-i hassas olduklarına hükmetmekte hata yoktur!

Nafset ve merhamet niyaz etmekle millet işleri, devlet işleri görülemez

Nasfet ve merhamet niyaz etmekle millet işleri, devlet işleri görülemez. Millet ve devlet şeref ve istiklâli temîn edilemez...

Nasfet ve merhamet dilenmek gibi bir prensip yoktur. Türk milleti, Türkiye’nin müstakbel çocukları bunu bir an hatırdan çıkarmamalıdırlar.

Efendiler, Cemal Paşa’ya, kumanda tebeddülüne ait noktalarda verdiğimiz cevâbı arz etmiştim. Müsaade ederseniz o cevâbın baş tarafını teşkil eden hususât-ı sâire hakkındaki mütâlaatımızı da hulâsa edeyim.

Mevâdd-ı esasiyeye dair nikat-ı nazarımız şu idi:

“1– Düvel-i Mütelife’nin her biri azamî menfaatini, umum Türkiye’de temîn etmek gayesindedir. Bu, Türkiye’de şâyân-ı itimat bir istinâd noktası temînini müstelzimdir. Ecnebilerin açıktan açığa muârız ve gayr-i memnun görünmeleri sebebini, Kabine’nin vaz’-ı bî-tarafîsinde aramalıdır, âciz ve istinatsız olmasında aramalıdır.

2– Kabine, beyanname neşretmekte istical etmemelidir. Beyanname, Kabine mevkiini takviye ettikten sonra neşrolunmalıdır. Kabine’nin kuvvetli olması, her nokta-i nazardan Kuvâ-yı Milliye’ye müstenid olduğu kanaatini bahşedecek bir tarîk-i hareket kabulüyle ve bunu âleme izhâr eylemesiyle mümkündür.
Meclis ictimâ ettikten sonra ve orada kuvvetli bir “Müdafaa-i Hukuk Cemiyeti Grubu” vücut bulduktan sonra, beyannameye sıra gelebilir. Her halde beyanname, sulh murahhaslarının azîmetinden evvel ve fakat grupla müttehidü’l-fikr olarak tanzim olunmalıdır. Çünkü böyle olmazsa, hâiz-i kıymet ve itibar addedilmeyecektir. Bir de işe kabul olunacak ıslâhâtı ilân etmekle başlamak doğru değildir. Bilakis beyannamede milletin istiklâl ve mülkün tamamîsinden başlamak, ancak bunun temînine muallâk ve meşrût olmak üzere umûr-ı idârenin hutût-ı esasiyesi takrir olunmak muvâfık olur.

Bu beyannameye esas olacak hutût-ı mühimme, Sivas Umumî Kongresi beyanname ve nizamnamesinde mevcuttur. Orada müstakbel hudutlar, devlet ve milletin istiklâli, ekalliyetlerin hukuku, müzaheretin milletçe tarz-ı telâkkisi hususları musarrahtır. Böyle bir beyanname şimdiden ihzâr ve Meclis’in küşâdında ekseriyet grubuyla bi’l-müzakere ilân olunur. Muvâfık olan budur.

3– Dahiliye Nâzırı’nın istifasıyla Kabine’de bir buhran husûlüne sebep görülmemektedir. Böyle bir mütâlaadan Dahiliye Nâzırı’nı Sadrazam telâkki etmekte olduğunuz manası çıkar. Bir kabinede buhran, ancak hükümet reisinin istifasıyla çıkabilir. Kabine’nin, Dahiliye Nâzırı Şerif Paşa’ya, onun da Ferit Paşa’ya tâbi ve merbût olduğu anlaşılıyor.

Meclis’in küşâdıyla Dahiliye ve Hariciye Nâzırlarının tebdilinin muhakkak olduğu hakkındaki işareti anlayamadık. Bu nâzırlar şimdiden böyle bir vaatde bulundular mı?

Düşmanların, Meclis’i küşâd ettirmek istemeyecekleri tabiidir. Yalnız, Pâdişâh’ın Meclis’i feshetmesi ihtimali vârid-i hâtır mıdır? Eğer böyle bir ihtimal varsa o halde Meclis’i İstanbul’da dağıtmak ve milleti Meclis-i Mebusan’sız bırakmak için mi topluyoruz? Binâenaleyh, Pâdişâh’ın bu bâbdaki nokta-i nazarlarının, heyetimizce kat’î olarak şimdiden bilinmesi lâzımdır ki mebusları hariçte, emin bir mahalde toplamak için teşebbüsâtta bulunalım! Aksi halde, “Meclis İstanbul’da ictimâ yüzünden ber-vech-i bâlâ ahvâle dûçâr olursa, bunun mes’ûliyeti, Dersaadet’te ictimâı hususunda ısrar edenlere râci olacaktır.

4– Mebusların müdâvele-i efkâr için Ankara’ya gelmeleri faydalıdır.”

Ankara halkı ile yakından tanışmak için verdiğim konferans

Efendiler, beni cidden samimî ve parlak ve emniyet-bahş hissiyât ile karşılamış olan Ankara ahali-i muhteremesiyle daha yakından tanışmak ve onlarla müdâvele-i efkâr etmek bir vazife hükmünde idi. Onun için –berâ-yı müzakere– davet ettiğimiz mebusların muvâsalatına intizâr eylediğimiz günlerde, ictimâ eden muhterem Ankaralılara, bir konfererans vermiştim (Vesika: 220).

Bu konferansa zemin ittihâz ettiğim noktalar üzerinde kısaca konuşayım:

Wilson prensipleri: Bu prensiplerin 14 maddesinden Türkiye’ye taalluk edenler vardı. Zaten mağlûp olan ve akd-i mütareke eden Osmanlı Devleti, bu prensiplerin gönül okşayıcı manzara-i serabıyla bir zaman oyalandı.

30 Teşrinievvel 334, Mondros Mütarekenamesi mevâddı ve bilhassa bu maddeler meyânında yedincisi, dimâğı yakan ateşîn bir zehirdi. Yalnız bu madde, bakiye-i vatanı düşmanların emr-i işgal ve istilâsına âmâde bulundurmaya kâfi idi!

İstanbul’da, biribirini vely eden acezeden mürekkeb kabineler şerefsiz, haysiyetsiz, süflî manzaralarıyla masum ve mütevekkil milletin timsali tanındı, itibara lâyık görünmemeye başlandı. Bu yüzden, dünyanın medenî devletleri, icâbat-ı medeniyeyi unutacak kadar lâübali oldular. Öteden beri Türk milleti aleyhinde aktar-ı cihanda yapılan en mantıksız propagandalar her zamandan ziyade istimâa şâyân görüldü.

Dokuz aydan beri başlıyan millî intibâh ve faaliyet, vaziyet ve manzarayı değiştirdi ve daha çok değiştirecektir. Millet, hâsıl olan vahdeti muhafaza ederse ve istiklâli için fedakârlıktan çekinmezse muvaffakiyet muhakkaktır. Erzurum ve Sivas Kongreleri esâsâtı, milletin istihsal edeceği gayeler için düstûrdur.

Ferit Paşa Kabinesi’ni ıskat eden millettir. Fakat Ali Rıza Paşa Kabinesi’ni mevki-i iktidara getirmiş olmak mes’ûliyet-i millete ait değildir. Maahaza itilâf halindeyiz.

Ankara'ya gelen mebuslarla yaptığım temaslar

Efendiler şimdi, Ankara’ya gelen mebus efendilerle temas ve müdâvele-i efkâra başlayalım:

Mebuslar, aynı günde veya günlerde müctemian bulunamadılar. Münferiden veya küçük küçük gruplar halinde gelip gittiler. Bu zevâtın veya heyetlerin kâffesine, ayrı ayrı hemen aynı esas noktaları... günlerce tekrar ve yine tekrar etmek mecburiyeti hâsıl oldu.

Her şeyden evvel kuvve-i mâneviyenin, kuvve-i kalb ve vicdanın yüksek tutulması şarttır. Bunu bilirsiniz. Biz de bu noktayı tenmiye etmek üzere,

Evvelâ; dahilî ve haricî vaziyetin emniyet ve ferah verici mahiyetinde ve inkişafında bulunan noktalarını ve cihetlerini araştırarak izah ve isbâta çalıştık,

Sonra; muayyen maksat etrafında şuurlu ve azimkârâne ittihâdın, sarsılmaz kuvvet olduğu hakikatini yorulmaksızın tekrar ettik.

Bir heyet-i ictimâiyenin beka ve saadetinin ancak emelde ve istihsal-i âmâlde iştirak-i tâm halinde bulunmasına mütevakkıf olduğunu izah ettik. “Vatanın halâsı, istiklâlin temîni” hedefine müteveccih vahdet-i milliyemizin esaslı, muntazam teşkilâtın vücuduna ve bu teşkilâtı hüsn-i sevk ve idâreye muktedir dimâğların, enerjilerin bir dimâğ ve bir enerji halinde müttehid ve mümtezic bir hale gelmesine vâbeste olduğunu söyledik ve bu münasebetle, İstanbul’da açılacak Meclis-i Mebusan’da, kuvvetli, mütesanit bir grup teşkili zaruretini meydana koyduk.

Millet, ancak devletlerin izmihlâl ve inkırazları hengâ melerinde tarihin kaydettiği çok mühim ve hatar-nâk anları yaşıyordu. Böyle anlarda, tâli’ ve mukadderâtını bizzat kendi eline almakta gaflet gösteren milletlerin âkıbetleri mechûl ve felâket-âlûddur.

Türk milleti, bu hakikati anlamaya başlamıştı. Bu idrâki neticesiydi ki ümid-i halâs vaad eden, her samimî işarete şitâbân olmakta idi. Ancak uzun asırların uyuşturucu idâre ve terbiyesinin, bir heyet-i ictimâiyeyi bir günde, bir senede azat edebileceğini tasavvur ve kabul etmek doğru değildir.

Bu sebeple, vâkıf-ı tâbiat ve hakikat olanlar, elinden geldiği kadar, mensup olduğu milleti tenvîr ve irşad ederek onlara halâs hedefine yürümekte delâleti, en büyük insanlık vazifesi bilmelidirler.

Türk milletinin en bâriz arzu ve imanı: Kurtuluş

Türk milletinin kalbinden, vicdanından sânih ve mülhem olan en esaslı, en bâriz arzu ve iman ma’lûm olmuştu: Kurtuluş!..

Bu kurtuluş feryâdı, Türk vatanının bütün âfâkında aks-endaz olmakta idi. Milletten, başka istîzâhatta bulunmaya mahal yoktu. Artık, bu arzuyu ifade etmek kolaydı. Nitekim Erzurum ve Sivas Kongrelerinde arzu-yı millî tebellür ettirilmiş ve ifade olunmuştu.

Bu kongreler esâsâtına sadık olduklarını beyan ettikleri için milletçe vekil intihap edilen zevât, her şeyden evvel bu esâsâta merbût zevâttan ve bu esâsâtı ilân eden cemiyete nisbetini gösterir unvanda bir grup yapacaktı: “Müdafaa-i Hukuk Cemiyeti Grubu”... İşte bu grup, teşkilât-ı milliyeye ve dolayısıyla millete müsteniden her nerede olursa olsun, milletin mukaddes âmâlini cesaretle ifade ve müdafaa edecekti.$kitap$, 1387) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 30, $kitap$V. Misak-ı Millî hazırlanıyor$kitap$, $kitap$Efendiler, milletin âmâl ve makasidini da kısa bir programa esas olacak surette toplu bir tarzda ifadesi de görüşüldü. Misak-ı Millî unvanı verilen bu programın ilk müsveddeleri de bir fikir vermek maksadıyla kaleme alındı. İstanbul Meclisi’nde bu esaslar hakikaten toplu bir surette tahrir ve tesbit olunmuştur.

Efendiler, her görüştüğümüz zat veyahut zevât, bizimle fikir ve kanaatte müttehid kalarak ayrılmışlardı. Fakat İstanbul Meclisi’nde, “Müdafaa-i Hukuk Cemiyeti Grubu” diye bir grup teşekkül ettiğini işitmedik. Niçin?! Evet, niçin? Buna bugün cevap isterim!

Çünkü Efendiler, bu grubu teşkil etmeyi vicdan borcu, millet borcu bilmek vaziyet ve kabiliyetinde bulunan efendiler imansız idiler... cebîn idiler... cahil idiler.

İmansız idiler, çünkü âmâl-i milliyenin ciddiyet ve katiyetine ve bu âmâlin mesnedi olan teşkilât-ı milliyenin salâbetine inanmıyorlardı.

Cebîn idiler, çünkü teşkilât-ı milliyeye mensubiyeti dâi-i mehâlik görüyorlardı.

Cahil idiler, çünkü yegâne istinâdgâh-ı halâsın millet olduğunu ve olacağını takdir edemiyorlardı. Pâdişâh’a tekâpû ederek, ecânibe hoş görünerek, mülâyim ve nazik davranarak, büyük gayelerin istihsal olunabileceği gafletini gösteriyorlardı.

Fikr-i millî ve teşkilât-ı milliyenin kısa bir zamanda temîn ettiği şeref ve mevcudiyeti istisgar edenler

Bundan başka, Efendiler; nankör ve hôdperest idiler... Fikr-i millî ve teşkilât-ı milliyenin kısa bir zamanda temîn ettiği şeref ve mevcudiyeti istisgar ediyorlardı. Vücut bulmuş olan vaziyet ve varlığın sehlü’l-istihsal olduğunu zan ve vehmetmekle çirkin gururlarını tatmîn sevdasına düşüyorlardı...

Erzurum’da, Sivas’ta telaffuz olunmuş, tesbit olunmuş bir unvanı aynen kabul etmek zül olmaz mıydı ?! O unvandan daha mânalı unvan mı yoktu?!

Evet, işittik Efendiler, varmış: “Fellâh-ı Vatan Grubu”.

Efendiler, maziye ait safahat ve hâdisâtı burada beyan edebileceğim çerçeve dahilinde, hakikate mutabık olarak tesbit etmek azmindeyim. Bu sebeple, tam üzerinde bulunduğumuz noktaya ait bir hususu da kemâl-i samimiyetle ıttılâınıza tevdî edeceğim.

Ankara'da toplanmak

Ben, Meclis-i Mebusan’ın İstanbul’da dûçâr-ı tecavüz olacağına, dağılacağına kat’iyen intizâr ediyordum. Bu takdirde, tevessül olunacak tedbiri de takarrür ettirmiştim. Hazırlığımız ve tertibâtımız da başlamıştı. Ankara’da toplanmak...

İşte bu vazifeyi yaparken, milletçe su-i tefehhümâtı mûcib olmamak için tedbir olarak da bir şey düşünmüştüm. Meclis-i Mebusan Riyâseti’ne intihap olunmak. Bundan maksat, dağıtılan mebusları, Meclis-i Mebusan Reisi sıfat ve salâhiyetiyle davet etmekti. Gerçi bu tedbir ancak zevâhiri muhafazada ve muvakkaten faydalı idi. Fakat her halde buhranlı zamanlarda faydası muvakkat olsa da her türlü tedbirin alınmış olması zâid addedilemez...

Hakikatte, İstanbul’a gitmeyecektim. Fakat bunu itiraf etmeksizin zaman kazanacak ve muvakkaten gaybûbette bulunuyormuşum gibi vaziyet ve muamele tanzim olunacak ve Meclis, reis vekilleri vasıtasıyla idâre olunacaktı.

Bu tedbirin tatbiki, bi’t-tabi Meclis’e giden, hakikat-i vaziyeti müdrik olması lâzım gelen arkadaşların himmet ve mesâisiyle olabilecekti.

Efendiler, bu hususu, icap eden zevâta söyledim. Mütâlaa ve nokta-i nazarımı muvâfık buldular. Bu yolda çalışacaklarını vaad ve temîn ederek İstanbul’a gittiler.

Fakat pek müstesna, belki bir veya iki arkadaştan mâadâ sının bu fikri telaffuz dahi etmediklerini öğrendim.

Bu meselede hâkim olan bir muhakeme ve mantık şu imiş... Bunca milletvekilleri içinde meclis reisi olacak liyakatta bir adam dahi yok mudur ki hazır olmayan bir mebusu gıyaben reis intihap edeceğiz... Meclis’i teşkil eden aza-yı kirâmı bu kadar liyakatsiz göstermek enzâr-ı ağyârda su-i tesiri mûcib olmaz mı?

Diğer bir mantık da Meclis riyâsetine Kuvâ-yı Milliye Reisi’ni intihap etmekle daha ilk günden, Meclis üzerine şüphe ve tecavüzü celbe vesile vermektir. Kâr-ı âkıl olamaz.

Bu nev’î muhakeme ve mantık yapanların, pek de uzak insanlar olmadığını görenler, ihtiyâr-ı sükûtu tercih eylemişler...

Efendiler, itiraf etmeliyim ki bu tedbirin alınmamış olması, Meclis dağıldıktan sonra beni küçük bir müşkil ile karşılaştırmıştır. Bu ciheti de sırası gelince arz edeceğim.

Harbiye Nâzırı Cemal Paşa'nın işten uzaklaştırılması teklifi karşısında Ali Rıza Paşa Kabinesi

Efendiler, Meclis-i Mebusan, 19 Kânunsani 336 tarihinde açılmıştı. Takrîben bir ay sonra Harbiye Nâzırı’nın 21 Şubat 1920 tarihli telgrafını aldım. Aynen arz ediyorum:

Mustafa Kemal Paşa Hazretlerine:

İngilizler, hükümete verdikleri bir notada benim ile Cevat Paşa Hazretlerinin vazifeden çekilmekliğimizi talep ettiler. Kabine’ce şedîden cevâb-ı red verildiyse de vaziyet Kabine’nin kalmasını ve yalnız benim ile Cevat Paşa’nın çekilmemizi icap ettirdi.

Harbiye Nezareti’ne Salih Paşa vekâlet edecektir. Kabine’yi müşkil vaziyete sokacak bir harekette bulunulmamasını ricâ ederim. Aksi halde vaziyet, tasavvur buyurduğunuzdan daha vahim olur.

Bu telgraf 22 Şubat vâsıl olmuştu. Derhal telgraf başında saat 11.30 evvelde bu telgrafı yazdım:

1– Verilen notayı aynen lütfeder misiniz?

2– Teklif-i vâkii is’âfta istical buyurmayınız. Notayı ba’de’l-mütâlaa mütâlaatımızı arz edeceğim.

Cemal Paşa’nın, imzasını gizleyerek verdiği cevap şu idi:

Mustafa Kemal Paşa Hazretlerine:

Notanın muhtasaran sureti ber-vech-i zîrdir:

1–Suret-i mahsusada müntehap zâbitânın Kuvâ-yı Milliye Erkân-ı Harbiyesi’ne i’zâmı.

2–14. Kolordu’dan terhîs ve tefrîk suretiyle Kuvâ-yı Milliye’ye efrâd i’zâmı.

3–Top kaması ve sâir edevat kaçırılması.

4–Zonguldak’tan İstanbul’a gelen taburun iadesini ta’vîk eylemek.

5–Afyonkarahisarı’ndan Alaşehir’e alay nakletmek.

6–Bursa’dan Bandırma’ya bir alay nakletmek.

7–Bu ahvâlde Harbiye Nâzırı ve Erkân-ı Harbiye Reisi’nin şahsen medhaldar oldukları tebeyyün etmiş. Kırk sekiz saat zarfında bu iki şahsın vazifelerinden uzaklaştırılması.

Dikkat buyuruluyor ki Aydın cephesi meselesi bu notada mevzu-i bahis bile değildir. Bu notaya cevâben bir, iki, üçüncü maddeler yalandır. Dördüncü mesele benim zamanımda değildir. Ben mürâcaatları üzerine iade ettim. Beşinci meselede, Fırka Kumandanı’nı tebdil ettim. Altıncı mesele, Ahmet Anzavur meselesi de asayişe taalluk eder. Bu bâbda muhaberelerimiz vardır. Şimdi de dosyalar tetkik olunursa anlaşılır denildi. Kabul etmediler. Ânın üzerine üç şık mevzu-i bahis oldu: Notaya birinci cevaptan sonra cevap vermemek ve ahkâmına kulak asmamak, Kabine kâmilen istifa etmek. Benim istifam. Birinci madde halinde, burada bir iskandal zuhûrundan korkuldu. İkinci madde halinde, zaten istedikleri zuhûra ve Ferit Paşa Kabine’ye gelmiş olacağı mülâhaza olundu. Binâenaleyh, benim istifam ile nezaretin vekâletle idâresi tercih edildi. Her halde kararınızın evvelâ bana tebliğini ricâ ve sizlere hürmetlerimi ilâ eylerim efendim.

Cemal Paşa, bu notada, Aydın cephesinin mevzu-i bahis olmadığını işaret etmekle bilmem ne murad ediyor? Şüphe yok ki mevzu-i bahis olan Aydın cephesidir, ona muâvenettir ve Kuvâ-yı Milliye’dir. Yalnız Cemal Paşa, bu imasıyla müsebbibin Heyet-i Temsiliye olduğunu anlatmak sevdasındadır.

Cemal Paşa’ya, bu telgrafına cevâben yazdığım telgrafla, şu emri verdim:

Vazifeden çekilmek suretiyle İngilizlerin talebine ıktifâ etmeniz, öyle vahim bir vaziyet husûle getirir ki sizin aksi halde tasavvur buyurduğunuz vahamete fâiktir. Bundan mâadâ, Heyet-i Temsiliye’nin bir murahhası olan zât-ı devletlerinin, Heyet-i Temsiliye’nin haberi olmaksızın ve hatta ânın mütâlaasına rağmen çekilmeniz kabul edilemez, İngilizlerin, sizi cebren vazifeden ayırmaları ihtimali bile bizim hesabımızdadır. Ve tedâbîr-i seria alınmıştır. Binâenaleyh, evvelâ notayı aynen bildiriniz, sonra ahvâlden ma’lumât vererek karara intizâr ve kemâl-i metânetle mevkiinizi muhafaza buyurmanız kat’iyen matlûbumuzdur.

Ali Rıza Paşa’ya da şu telgrafı yazdım:

İngilizlerin, Harbiye Nâzırı’nın ve Erkân-ı Harbiye-i Umumiye Reisi’nin tebdilini talep etmeleri, devletin istiklâl-i siyasîsine kat’î bir tecavüzdür. Bu tecavüz, bir müddetten beri memâlikimizin taksimi ve mevcudiyet-i siyasiyemizin imhâsı yolunda cihan efkâr-ı umumiyesinde deveran eden münakaşatın, bir karar-ı kat’îye iktirân etmiş olması neticesi midir? Yoksa mevcudiyet-i siyasiyemizi imhâ yolunda vuku bulacak teşebbüsâtın ne netice vereceğini keşif için yapılmış bir teşebbüs müdür? Yoksa İtilâf Devletleri’nin alıştıkları vechile, yekdiğerinin muvafakat ve kararını almaya lüzum görmeksizin, münferiden ika-ı nüfûz yolunda herhangi bir hareket midir? Bunları tefrîk edebilecek ma’lumâta mâlik değiliz ve mâlik olamayız. Kezalik Yunanlıların Salihli cephesinde başlayan taarruzlarının bu teşebbüsât ile derece-i münasebetini de tayin edemeyiz. Fakat istiklâl-i siyasîmize vuku bulan bu kasd-ı sarîhi, devletçe kabul ve milletçe sükût edersek, mevcudiyet-i siyasiyemiz aleyhinde en bedbîn mukarrerât ve icrââta kendi tarafımızdan yol verilmiş olacağımıza şüphemiz yoktur. Binâenaleyh, İngilizlerin İstanbul’da muhtemel tecavüzleri ne şekil ve ne dereceye varacak olursa olsun, dahil ve hariç nazarında, Müdafaa-i Hukuk Cemiyeti’ne müstenid bilinen hükümetin, bu teklifi şiddetle red ve Nazır ile Reis’i behemehâl muhafaza etmesi kat’iyen matlûbumuzdur. Bunun haricinde bir hareket-i mutavaatkârâne, yalnız milletin istiklâline ve mevcudiyetine münâfi olmaz fakat hükümeti millete karşı vermiş olduğu taahhütten inhirâf etmiş ve istiklâl uğrundaki mücahedât-ı milliyemizi ta’vîk ve tas’îb etmiş vaziyetine koyar. Binâenaleyh hükümet kabul etse dahi biz, hükümetin heyetimize karşı taahhüdâtını ifa etmemekle, milletten aldığı kuvvetini tamamen zayi etmiş olduğunu ve muhill-i istiklâl tavır ve hareketinden dolayı hükümeti mes’ûl addettiğimizi ilân etmek mecburiyetinde kalırız. Hükümetin mukavemeti halinde, İngilizler Harbiye Nâzırı’nı cebren kaldırmak ve bütün hükümeti ıskat etmek cihetine bile teşebbüs etseler, vaziyet gerek hariç ve gerek dahile karşı, onların emriyle Nâzır’ı feda etmek şıkkından daha müsaittir. Vaziyetin safahatı hakkında bir iki saate kadar cevâb-ı fahîmânelerini istirham ederiz, İstanbul ile muhabere, İngilizler tarafından men’ olunursa istiklâl-i millî uğrunda mücahede-i milliye ve diniye ilân etmek yolunda ilerleyeceğiz!

Aynı günde Cemal Paşa’ya, bu telgrafı yazdım:

İngilizlerin emri neticesi olarak Harbiye Nezareti’ni terk buyurdukları anlaşılıyor. Devlet ve milletimizin istiklâlini muhil olan bu çekilmek keyfiyetini, herçi-bâd-âbâd kabul etmemek sizin ve bizim vazifemiz iktizasındandır. Biz vazifemizi sonuna kadar ifa etmek için her türlü tedâbîri alıyoruz. Sizi de makamınıza oturup nezaretinizi ifa etmek suretiyle vazifenizin ifasına davet ederiz. Eğer şahsî veya ictihâdî herhangi bir sebeple durmak istemiyorsanız İngilizlerin notası üzerine değil, müstakil bir milletin nâzırına câiz olan şekilde infisâl eylersiniz. Meseleyi şahsî bir nokta-i nazardan değil, bu müdahale, vatanımız için hatıra gelebilecek ağır felâketlerin mukaddimesi olabilir nokta-i nazarından muhakeme etmenizi ricâ ederiz, nezaretten bu suretle çekilmeniz, İngilizlerin müdahalesini ve istiklâl-i milletin ihlâlini teshîl edecektir. Eğer vazife başına gelmemekte ısrar ederseniz, İngilizlerin istiklâl-i milleti ihlâl ettiğini ilân ederken, Harbiye Nâzırı’nın da vazife-i vataniyesini ifa etmemekten mes’ûl olduğunu ağır bir surette ilâve eylemek mecburiyetindeyiz. Nota mealini bir gün sonra bildirmeniz ve elân heyetimizle temasa gelemeyecek surette uzaklaşmanız vaziyeti ağırlaştırmaktadır. Cevap vermenizi talep ve ricâ ederiz.

Sadrazam ile telgraf başında şu muhabereler cereyân etti:

Harbiye Nâzırı Cemal Paşa’nın Kabine’den çekilmesi ve Erkân-ı Harbiye Reisi Cevat Paşa’nın tebdili, yalnız İngilizler tarafından talep olunmamıştır. İngiltere, İtalya ve Fransa mümessilleri Bâbıâli’ye müşterek bir ültimatom vererek esbâb-ı mûcibe serdiyle kırk sekiz saat zarfında şu matlebin husûlünü istemişlerdir. Bu ağır teklif karşısında Kabine’ce bi’l-etraf müdâvele-i efkârdan sonra umumen çekilmeye karar verildi ve Meclis-i Mebusan müteşekkil bulunsaydı Kabine’ce başka gûnâ hareket edilmek mümkün idi. Tekliflerini geri aldırmak üzere düvel-i selâse mümessilleri nezdinde, serd ettikleri esbâb-ı mûcibenin reddiyle, teşebbüsât-ı lâzimede bulunuldu. Mümessiller tekliflerinde ısrar ettiler. Kabine’nin istifası tahakkuk etmişken Meclis-i Mebusan’ın henüz müzâkerâta başlayamadığı bir zamanda Kabine’nin çekilmesi menâfi-i âliye-i vatana mugayir olacağını, Cemal Paşa bizzat îrâd ederek ve böyle bir buhranlı zamanda Kabine’nin istifası, İstanbul’u Anadolu’dan ayırmaya kadar varıp gayet vahim netâyic tevlîd eyleyeceğini ileri sürerek, kendi istifasıyla meselenin hallolunmasını tercih etmiştir. Meselenin safahatı bundan ibarettir. Meclis-i Mebusan’ın, nihayet bir iki güne kadar nisâb-ı ekseriyeti hâiz olarak ictimâı muhakkak olduğundan hükümet, her nev’î hususâtı Meclis’in pîş-i nazarına vaz’ edecektir. Tarafınızdan bu bâbda hiçbir gûna teşebbüsât vuku bulmaması lâzımdır. Çünkü söz sahibi Meclis-i Mebusan’dır. Vükelâ, vahamet-i vaziyeti tamamen müdrik ve ef’âl ü harekâtının selâmetine kani olduğundan ehven-i şerri ihtiyâr etmiştir. Müdâhalâta nihayet verileceği Cumartesi sabahına kadar bildirilmediği halde Kabine’nin mevki-i iktidardan çekileceği ve bundan tevellüd edecek hâdisâtın mes’ûliyeti kendisine ait olmayacağı beyan olunur.

Efendiler, Sadrazam Paşa kendilerini tahkîr edene değil, bize dehşetli ültimatom veriyor.

Telgrafname-i fahîmâneleri üzerine Heyet-i Temsiliye’ce bir karar ittihâz edilmek için evvel emirde ültimatom suretinin aynen bildirilmesine ihtiyac-ı kat’î vardır. Bunun lütfen tebliğini arz ve ricâ ederim.

C: Ba’de’l-müzakere bildirilecektir.

Burada, söylemeliyim ki hükümet bu nota suretini aynen bize vermek istememiş ve vermemiştir.

Sadrazam’a verdiğim cevap budur:

Ültimatom suretini gördükten sonra karar-ı kat’îyi arz edeceğiz. Ancak vaziyetin mütâlaa edildiği esaslarda, hükümetle aramızda müşahede farkı vardır ki evvelâ onu bertaraf etmek isteriz. Hükümet bizim ma’rûzâtımızı kendi icrââtına müdahale şeklinde telâkki etmiş, yani vaka-i hariciyeyi bir tarafa bırakarak, bir mesele-i dahiliye önünde bulunduğunu zannetmiştir. Vakayı, münhasıran ecnebilerin bir nâzırı tebdil edebilmesi nokta-i nazarından düşünmek lâzımdır. Kezalik istidlâl olunduğu vechile Harbiye Nâzırı’nın şahsı dahi mevzu-i bahis değildir. Aynı vaziyette diğer bir nâzır ve herhangi bir zat olsa, vaka aynı suretle muhakeme edilecekti. Diğer taraftan Nâzır’ın tebdilini emreden kuvvetin, Meclis-i Mebusan’ın in’ikadına ve hükümetin izâhâtından sonra Meclis-i Mebusan’ın bir karar ittihâz etmesine müsaade edip etmeyeceği de şu anda mechûldür. Meclis-i Mebusan söz sahibi olmazdan evvel vuku bulacak emr-i vâkilere hazırlanmak icap ettiği için hükümet-i seniyenin kararını anlamak istiyoruz. Meclis-i Mebusan söz sahibi olmazdan evvel emr-i vâkiler tevâli eder ve mesele-i hariciyenin mahiyetine muvâfık tedâbîr almak teehhür ederse, bundan mütevellid mes’ûliyetin de heyetimize râci olamayacağı teslim buyurulur. Meclis-i Mebusan fi’l-hakika toplanır ve ifa-yı vazifeye başlarsa, hükümete hiçbir şey için mürâcaat etmeyeceğimiz tabiidir. Notayı yalnız İngilizlerin değil, Düvel-i İtilâfiye’nin müştereken tebliğ etmesi, mesele-i hariciyenin ehemmiyetini ihata için ayrı bir sebeptir.

Cemal Paşa, son telgrafımıza 23/24 Kânunusani’de verdiği cevapta, çekilmesinin zaruretinden ve Meclis-i Millî’nin tarz-ı hareketine intizâr lüzumundan bahsediyordu (Vesika: 221).

Efendiler, aynı günün zevâlinde Ankara, Erzurum, Sivas, Diyarbekir, Bandırma, Balıkesir, Konya, Edirne, İstanbul ve Bursa’da bulunan kumandanlara vaziyet ve nokta-i nazarımız bildirilerek nazar-ı dikkatleri celp ve mütâlaaları istifsâr olundu (Vesika: 222).

İstanbul’daki Onuncu Kafkas Fırkası Kumandanı Kemalettin Sami Bey’e de (Berlin Sefiri Kemalettin Sami Paşa’dır) ayrıca şu emri verdim:

Hemen Rauf Bey’i bularak vaziyeti beraber ve emniyet dahilinde takip etmenizi ricâ ederiz. İngilizlerin talebini is’âf etmek kat’iyen gayr-i câizdir. Buraca o nokta-i nazardan tedâbîr-i seriaya tevessül edildi. İstanbul’daki telgraf muhhaberâtını taht-ı temîne almanız lâzımdır (Vesika: 223).

Efendiler, Rauf Bey, Bekir Sami, Cami Bey ve umum mebuslara da Kafkas Fırkası Kumandanı Kemal ve Mevki-i Müstahkem Kumandanı Şevket ve Harbiye Nezaret Seryaveri Salih Beyler vasıtalarıyla da şifre olarak şu tebliğde bulundum:

İngilizler, Harbiye Nâzırı Cemal Paşa ile Erkân-ı Harbiye-i Umumiye Reisi Cevat Paşa’nın vazifeden çekilmesini talep etmişlerdir. Bu teşebbüs, devletin istiklâli aleyhinde kat’î bir harekettir. Binâenaleyh, bu teşebbüs aleyhine milletin icrâ edeceği harekât, muhafaza-i istiklâl için yapılacak mücahedât cümlesindendir. İlk devre-i mücahedâtta vazife, milletin mebuslarınındır. Mebuslar, Kabine azasının mevcudiyetine müdahale ve ika-ı tesir suretiyle devletin İstiklâl-i siyasîsi aleyhine, ingilizlerin vuku bulan tecavüzlerini, dahil ve harice karşı kat’iyen ve serian reddeylemek mecburiyetindedir. Bunun tarz-ı icrasını kararlaştırarak buraya bildiriniz. Fakat icrââtta şu noktaları behemehâl temîn etmek icâp eder:

Evvelâ, Meclis’in feshi hakkında bir irâdenin Meclis’te bağteten okunması ihtimaline ma’rûz kalmamalıdır. Eğer bu ihtimal kat’iyen gayr-i vârid olmazsa, mebuslar teşebbüslerini hususi ictimâ halinde de yaparlarsa kâfidir. Saniyen, devletin istiklâl-i siyasîsi aleyhine kat’î bir hareket vuku bulduğunu Sulh Konferansı’na ve Avrupa milletlerine ve âlem-i İslâm’a ve dahil-i memâlike ilân etmek lâzımdır, İngilizlerin tecavüzü geri alınmadığı takdirde, Meclis’in vazifesi, Anadolu’ya geçmek ve idâre-i milliyeyi deruhde etmektir. Bu icrâât, bütün milletin kuvvetlerini cem’ etmiş olan Kuvâ-yı Milliye tarafından her vasıta ile teyid olunacaktır. Şimdiden tedâbîr-i lâzime ittihâz olunmuştur.

Bu tebliğ sureti aynen umum kumandanlara bildirildi.

Efendiler, ayrıca Rauf Bey’e de 23 Kânunusani 336’da, Onuncu Kafkas Fırkası Kumandanı vasıtasıyla yazdığım şifrede, “Harbiye Nâzırı’nın infisâli bir emr-i vâki olmakla beraber, meselenin ehemmiyeti bâkidir dedim.” Düvel-i İtilâfiye mümessilleri, hükümetimizi istedikleri gibi terkib etmek yolunu tutmuş oluyorlardı. Yarın, Meclis’in itimat edeceği bir hükümete de aynı suretle muamele etmelerine misâl hazırlanmış oluyordu. Hükümetin, milleti ve matbûatı haberdâr etmeyerek, bir kabine meselesi yapmayarak mutavaat göstermesi istiklâl-i milleti muhildi. Hadiseyi kapatmayarak Meclis-i Mebusan’da, hükümeti, istiklâl-i milleti muhafaza edemediğinden alenen ıskat etmek lâzım idi. İşte, bütün bunları Rauf Bey’e yazdım (Vesika: 224).

Aynı tarihte, Onuncu Kafkas Fırkası Kumandanı’yla Rauf Bey’e müştereken şu direktifi vermiştim:

Hükümet mukavemet ederek Sulh Konferansı’nı, Kuvâ-yı Milliye’den dolayı Türk Hükümetini ıskata karar verdiğini, bütün cihana karşı ilâna mecbur etmek lâzımdır. Kabine’nin eslâfı gibi, istiklâl-i millîden sükûnetle fedakârlık etmesi, salâbet-i şahsiye itibarıyla zaafını, idrâk ve ihata itibarıyla da asla şâyân-ı itimat olmadığını bir daha vâzıhan göstermiştir. Bu kadar muğlâk mesâili seciyeten ve fikren bu mertebe zayıf zevât ile idâre etmeye çalışmak artık gayr-i mümkündür. Binâenaleyh, Kabine’nin son meseleden dolayı ıskatı lâzımdır. Milletin itimâd-ı âmmesine lâyık bir kabinenin mevki-i iktidara gelmesi yolunda çalışınız (Vesika: 225).

Anadolu'da bulunan ecnebi zâbitlerinin tevkifi kararı

Efendiler, ecnebilerin İstanbul’da tecavüzatı artırarak nâzır veya mebuslardan bazılarının tevkifine başlamaları ihtimaline binâen, bi’l-mukabele, Anadolu’da bulunan ecnebi zâbitlerinin tevkif edilmesine karar verdim. Bu kararımı ve buna nazaran ittihâz-ı tedâbîr edilmesi lüzumunu, 22 Kânunusani 36 tarihinde Ankara, Konya, Sivas ve Erzurum’daki Kolordu Kumandanlarına, zata mahsus olarak, şifre ile emrettim (Vesika: 226).

Efendiler, mebuslara yazdığım telgrafa Vasıf, Rauf, Bekir Sami Beylerin müşterek imzasıyla cevap geldi. Bu cevapta, Meclis resmen müzâkerâta başlayınca, mesele-i hâzıra sebebiyle Kabine çekilecektir. O zamana kadar vaziyetin emniyeti için Kabine’nin ibkası lâzımdır. Siz, hareket ve müdahale etmeyiniz. Emirlerinizi bize bildiriniz. Nokta-i nazarlarınızın her makam nezdinde hakkıyla müdafaa edileceğine itimat ediniz denilmekte idi (Vesika: 227).

Ben, ne hükümete ve ne de Meclis’e iş’ârâtta bulunmamaya karar vermiş ve artık işi muhterem mebus arkadaşlarımıza bırakmıştım (Vesika: 228).

Efendiler, İstanbul’daki zevâtın, ne gibi nasâyihe göre hareketlerini tanzim ettiklerini tebârüz ettirmek için, şu kısa ma’lumâtı arz edeyim:

Filân mümessil-i siyasî çok namuslu ve doğru sözlü ve Türk muhibbi imiş. Bu zat, çok samimî ve müteessir bir lisanla demiş ki eğer Harbiye Nâzırı ile Cevat Paşa çekilmeseydiler, Harbiye Nezareti işgal olunacaktı. Kuvâ-yı Milliye’nin gösterdiği sükûnet ve metânet, bazılarını çıldırtıyor. Fakat acele etmeyin, ezilirsiniz. Bana itimat edin. Hakaret varsa, yapanlar utansın. Belki daha delilikler olacaktır. Fakat siz zinhar delilik yapmayın.

İstanbul’daki zevât, biz bu ifadâtın samimiyetine şüphe etmiyoruz diyorlardı (Vesika: 229).$kitap$, 1827) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 31, $kitap$Meclis-i Mebusan reisi olmam mahzurlu görülüyor$kitap$, $kitap$Efendiler, mebuslar İstanbul’da toplandıklarından bir hafta sonra, divan-ı riyâset intihâbı hakkında ve bu münasebetle Meclis riyâsetine dair müdâvele-i efkâra başlamışlar. Bir yerde işaret etmiştim ki ben Meclis Reisi intihap olunmayı, bazı fevâidine binâen lüzumlu bir tedbir telâkki etmiş ve icap eden zevâta nokta-i nazarımı bildirmiştim. İşte, arz ettiğim vechile bu mesele üzerinde görüşülmeye başlandığı günlerde, 28 Kânunusani 36 ve 1 Şubat 336 tarihlerinde Rauf Bey’in vuku bulan iş’ârâtında, birtakım mütâlaattan sonra, “biz pek azîm mahzur tevlîd edecek olan bu ciheti ileri sürmekten sarf-ı nazar ediyoruz.” denmekte (Vesika: 230) ve “... Hususî, mahrem bir ictimâda tekrar mevzu-i bahis oldu. Şeref Bey, intihâbınız fevâidinden bahsetti... İntihap hususunda teşettüt-i ârâ, tekrar katiyetle mahsûs olduğundan, milletin res-i kârında, Meclis-i Millî’ye nigehbân olarak kalmayı zaten tercih buyurdukları tarafımızdan söylenerek alkışlarla hakk-ı samilerinde tezâhürât-ı samimâneye şahit olundu. İçtima-i umumîde Reşat Hikmet Bey Reis-i Evvel ve Hüseyin Kâzım Bey birinci ve Hoca Abdülaziz Mecdi Efendi ikinci reis vekili intihap olundu.” haberi verilmekte idi.

Efendiler, benim riyâsetimden bahseden demek ki yalnız Şeref Bey oluyor. sâir zevât tarafından, ne maksatla riyâsete intihâbım mevzu-i bahis edildiği, mahrem olduğu bildirilen bu ictimâda imaen olsun söylenmiyor. Ciddî mütâlaata istinâden, benim riyâsetimi mevzu-i bahis etmeliydiler. Ondan sonra teşettüt-i efkâr olup olamayacağını tetkik eylemeliydiler. Yalnız Şeref Bey’in ifadâtı üzerine, efkârın cihet-i temâyülüne hüküm vermekte isabet olmayabilirdi.

Efendiler, Rauf Bey’in riyâset meselesine ait izâhâtına verdiğim cevapta demiştim ki: “Serd olunan mehâzir evvelce etrafıyla düşünülen şeylerdir. Benim riyâsetimi mevzu-i bahis eden esbâb malûmdur. Kuvâ-yı Milliye’nin millet tarafından kabul edildiğini teyid etmek, Meclis fesholunduğu halde riyâsete ait vezâifi emniyetle ifa eylemek, hayatımızla gayr-i kabil-i telif bir sulh teklifi karşısında kıyâm-ı millî yapılırsa riyâset vaziyetiyle milletin maddî ve mânevî kuvvetlerini müdafaaya tevcîh etmek mülâhazalarıdır. Mütâlaanızdan, müdafaaya taalluk eden bu esbâbın, bugün İstanbul muhîtinde şâyân-ı ihmal addolunduğu anlaşılıyor. Eğer nokta-i nazarda isabet etmemekten, müdafaa-i milliyede hâlen ve âtiyen noksan hâsıl olursa, mes’ûliyet hata edenlere ait olur. Şahsen benim bu hususta müstağni olduğumu temîne hacet yoktur.”

Efendiler, Harbiye Nâzırı ve Erkân-ı Harbiye Reisi’nin cebren ıskat edildiğini biliyoruz. Meclis riyâsetine intihap olunan merhum Reşat Hikmet Bey’in bir sebeple ecnebiler tarafından tevkif olunduğundan haberdâr olunmuştuk. İstanbul’da bulunan Heyet-i Temsiliye azalarının tevkifi düşünüldüğü, Rauf Bey’in 28 Kânunusani 336 tarihli iş’ârıyla bildiriliyordu. Bu ahvâlden Kuvâ-yı Milliye aleyhdârlığı, Meclis’in feshi ihtimali, binâenaleyh müdafaa-i milliyeye teşebbüs zamanının daha karîb olduğu meydanda idi. Fakat bu hakikati ihtisâs eden azdı.

Efendiler, Reşat Hikmet Bey’in kurtarılması için de Ankara’ dan çalışmak lâzım geldi (Vesika: 231).

Rauf Bey’in, Meclis vaziyetini tasvir eden 27 Kânunusani 336 tarihli şifre telgrafnamesi muhteviyâtında şâyân-ı endişe bazı cümleler vardı. Meselâ Kabine, bidayetinde istifayı düşünmüş fakat yapmamıştır. Meclis’in bugünkü vaziyeti bu meseleyi halle müsait değildir. Buradaki mebuslar, milletin Maraş havalisine dair gönderdiği telgrafları heyet-i umumiyede okumaya dahi müsait değildir. İtilâf Devletleri’nden filân, falana mümâşâtkâr davranmaklığımızı tavsiye ediyor. Toplanacak yerimiz yoktur (Vesika: 232, 233).

Rauf Bey’e, 7 Şubat 336’da vuku bulan bir iş’ârımızda şu mütâlaatımızı bildirdik: Mebusan, İstanbul’un dahilî ve haricî tesirâtiyle sulha ma’tûf olan gayeyi ihmal ederek ubûdiyet, ikbal, haset, vehim ve ilâ... gibi avâmil ile iftirâka düşmüşlerdir. Arkadaşlarımız, çok mebustan mürekkeb bir ekseriyet temîn edebilmek için kendi tasavvurât ve mutekadâtından mütemâdiyen fedakârlık yapmışlar ve uysal olmak sevdasıyla hükümet ve mahâfil-i malûme nezdindeki tesirâtını kâmilen zayi eylemişlerdir. Şirazeyi bozmamak kaygısıyla devam edilirse, âmâl-i gayr-i milliyeye ve ihtirâsât-ı gûn-â-gûna vasıta olmaktan, mesâil-i milliye aleyhine mukarrerât ittihâzına mâni olamamaktan korkulur. Bu hale karşı tedbir budur: Prensiplerimize tamamen sadık arkadaşlardan mürekkeb, ekalliyet halinde olsa da bir heyetle iktifâ eylemek... Bunun mahzuru uysallıktan azdır. Hükümeti bilâ-kayd ü şart düşürmek lâzımdır. Kat’î mücadele vaziyeti alınmak lâzımdır (Vesika: 234).

Hükûmeti bilâ-kayd ü şart düşürmek ve kat'î mücadele vaziyeti almak lüzumu

Rauf Bey’e, 7 Şubat 336’da vuku bulan bir iş’ârımızda şu mütâlaatımızı bildirdik: Mebusan, İstanbul’un dahilî ve haricî tesirâtiyle sulha ma’tûf olan gayeyi ihmal ederek ubûdiyet, ikbal, haset, vehim ve ilâ... gibi avâmil ile iftirâka düşmüşlerdir. Arkadaşlarımız, çok mebustan mürekkeb bir ekseriyet temîn edebilmek için kendi tasavvurât ve mutekadâtından mütemâdiyen fedakârlık yapmışlar ve uysal olmak sevdasıyla hükümet ve mahâfil-i malûme nezdindeki tesirâtını kâmilen zayi eylemişlerdir. Şirazeyi bozmamak kaygısıyla devam edilirse, âmâl-i gayr-i milliyeye ve ihtirâsât-ı gûn-â-gûna vasıta olmaktan, mesâil-i milliye aleyhine mukarrerât ittihâzına mâni olamamaktan korkulur. Bu hale karşı tedbir budur: Prensiplerimize tamamen sadık arkadaşlardan mürekkeb, ekalliyet halinde olsa da bir heyetle iktifâ eylemek... Bunun mahzuru uysallıktan azdır. Hükümeti bilâ-kayd ü şart düşürmek lâzımdır. Kat’î mücadele vaziyeti alınmak lâzımdır (Vesika: 234).

Efendiler, Ali Rıza Paşa Kabinesi çekilmemiş, Meclis de bir mesele ihdâsından ictinâben ıskatı cihetine gidememiş ve muaddel Ali Rıza Paşa Kabinesi’ne itimat reyi vermiştir.

Ali Rıza Paşa Kabinesi’nin, Meclis huzurunda okuduğu beyanname muhteviyâtını bilmem tahattur buyurur musunuz? Bu beyannamede:

Sadrazam Paşa, ifa ettiği en mühim vazifeyi mukaddime-i kelâm olarak kaydediyor. Hükümet-i merkeziye ile Anadolu arasında inkıta-ı muhhaberâta kadar varan beynûnetin izâlesine muvaffak olduğunu, bundan böyle irâde-i milliyenin Meclis-i Âli’de tecelli ettiğini, artık kavaid-i meşrûtiyete tamamen tevfîk-i harekete hiçbir mâni tasavvur etmediğini, söylüyor.

Efendiler, bu sözlerle Heyet-i Temsiliye’nin irâde-i milliye namına hareketine ve kavaid-i meşrûtiyete muvâfık harekete mümânaatına artık mahal olmadığı gibi bir mâna işrâb edilmek isteniliyor. Daha dün, Meclis-i Millî’nin İstanbul’da müctemi bulunduğu bir sırada, irâde-i milliyeye de kavaid-i cihana da münâfi olarak bizzat kendilerinin ve kendileriyle beraber, Meclis’in ve milletin ne kadar ağır bir tecavüze ma’rûz kaldığını söylemeye lüzum görmeyen Sadrazam, hâlâ Heyet-i Temsiliye’yi jurnal etmekle teşfiye-i sadra çalışıyor ve bizim muhterem mebus arkadaşlarımız da bu sözleri kemâl-i sükûnetle dinlemek kabiliyetini gösteriyorlar.

Hükümet, siyasî zümrelere karşı bî-taraflıktan ayrılmadığını ve ayrılmayacağını teyid ettikten sonra, bugüne kadar istihsal ettiği muvaffakıyâtın derecesinin takdirini Meclis’e havale ediyor.

Sadrazam, idâre-i devletin muhtac-ı ıslâh olduğunu beyan ederek, Osmanlı Devleti’nin, her tazyik-i düvelî karşısında kaldığı zaman takip ettiği meslek-i kadîmini ihyâen, cihana yeni ıslâhât vaad ediyor. Vâsi mikyasta tevsi-i mezuniyet yapacağız. Ekalliyetlerin hukukunu temînen temsil-i nisbî kaidesine tevessül edeceğiz. Umûr-ı adliye, maliye ve nafia ve inzıbatiyede ve hatta idâre-i mülkiyede ecnebilere emr-i teftişte salâhiyet-i kâfiye vereceğiz diyerek kasdettikleri ıslâhâtın esaslarını ta’dâd ediyor.

Sadrazam Paşa, umûr-ı hariciyeden bahsederken de mütareke ahkâmından inhirâf edilmemek hükümet-i seniyece mütehattim görülmektedir taahhüdünü zikrederken, İzmir’in işgalinden dolayı hâsıl olan galeyân ve tezebzübe hitam verecek ancak sulhtur demekle iktifâ ediyor ve “azm ü basiretin” usru yüsre tahvil edeceği kanaat-i tâmmesinde olduğunu söyleyerek beyannamesine hâtime veriyor (Vesika: 235).

Ali Rıza Paşa ve kabinesinin mahiyeti

Efendiler, Meclis-i Mebusan’ın tasvibine iktirân eden bu beyanname muhteviyâtını tahlil ve tefsir ile burada izâa-i vakti bî-lüzum addederim.

Yalnız Efendiler, Sadrazam Ali Rıza Paşa’nın ve kabinesinin muzmerrâtını ve hayâsızlığını gösteren bir vesikayı aynen arz etmeme müsaadenizi ricâ edeceğim:

Ahîren Meclis-i Mebusan’da kıraat ve ekseriyet-i azîme ile tasvip olunarak hükümete beyan-ı itimat olunan programın, nikat-ı mühimmesinden biri olduğu üzere Meclis-i Umumî ictimâ ederek her türlü âmâl-i milliyenin tecelligâh-ı münferidi, lehü’l-hamd icra-yı faaliyete başladığına nazaran, ahkâm-ı meşrûtiyenin her nev’î mevâni ve tesirâttan âri olarak tamamıyla cereyân etmesi lâzım gelen dahil-i memleket, meclis-i mezkûrdan başka yerde, –irâde-i milliye namına idâre-i kelâm ve serd-i metâlibe, artık mahal ve imkân kalmadığından– umûr-ı hükümete müdahale şeklinde her nev’î ef’âl ve harekât müstelzim-i mücâzât olacağı ta’mîmen tebliğ olunur.

Efendiler, böyle bir ta’mîme ne hacet vardı! Heyet-i Temsiliye’yi millet nazarında, küçük düşülmekten, onun tecziye edilebileceğinden bahsetmekte ne faide vardı? Eğer Heyet-i Temsiliye zaman zaman hükümetin nazar-ı dikkatini celbe lüzum görüyor idiyse, bu hareketinin ne kadar temiz ve âli maksatlarla olduğuna ve ne derece vatanî zaruretler yüzünden vuku bulduğuna hâlâ şüphe edilebilir miydi? Heyet-i Temsiliye’yi, dolayısıyla milletin vahdet ve tesanüdünü bertaraf etmeyi hedef-i aslî ittihâz eden hükümet Aydın, Adana, Maraş, Urfa, Ayıntap cephelerinde vuku bulmakta olan müsaademâttan ise asla mütehassis görünmüyordu. Ecnebi devletlerin doğrudan doğruya kendi kabinelerine vuku bulmuş olan tecavüzünden müteessir olmuyordu. Şunu da açık olarak zikretmeliyim ki her türlü âmâl-i milliyenin tecelligâh-ı münferidi olmak lâzım gelen Meclis-i Millî’nin, henüz Sadrazam Paşa’nın hamdederek bahsettiği gibi icra-yı faaliyete başladığı da maalesef görülmüyordu.

Efendiler, Sadrazam’ın, bu beyannamesi üzerine biz de şu tebliğ-i umumî ile milletin nazar-ı dikkatini celbe lüzum gördük:

İrade-i milliyenin tecelligâh-ı kanunîsi olan Meclis-i Mebusan’ı açarak hâkimiyet-i milliyeyi teyide muvaffak olan Cemiyetimizin en mühim ve en esaslı vezâifinden biri de âmâl-i milliyeye mutabık esâsât dahilinde, bir sulhun akdine kadar, vahdet-i milliyeyi muhafaza etmektir. Cemiyetimizin her müşkili iktihâm ile vatanı ve mevcudiyet-i milliyeyi kurtarmak hususundaki mesâi-i rehakârânesine, maksûd-ı millînin istihsal ve istidrâkine kadar, daha büyük bir azm ü iman ile devamı lâzimeden bulunmakla, hayat ve beka esasından ibaret olan teşkilât-ı milliyenin, vatanın her köşesinde âmm ve şâmil bir surette, taazzuvuna ke’l-evvel devam edilmesini bi’l-cümle hey’ât-ı merkeziye ve idârelerden bir kere daha ricâ ve te’kid eyleriz.

Aldatıcı vaitler, ağır iftiralar

Efendiler, İstanbul’dan vuku bulan 19 Şubat 336 tarihli iş’ârâtta “İngiltere Devleti Hariciye Nezareti’nden Dersaadet’teki mümessil-i siyasîliğine sebk eden ve mümessil-i siyasîlik tarafından da resmen hükümete vâki olan tebligat-ı şifahiyede, Pâyitaht-ı Saltanat’ın Devlet-i Osmaniye’de bırakıldığı bildirilmiş ve fakat bununla beraber Ermeni kıtâliyle, Yunanlılar da dahil olduğu halde, Mütelifîn kuvvetlerine karşı tarafımızdan yapılan harekâtın hemen ta’dîli ve aksi takdirde, şerâit-i sulhiyemizin tebeddül etmesinin muhtemel bulunduğu da ilâveten dermeyan edilmiştir” denilmekte ve bazı hususât, bilhassa “mûcib-i şikâyet en küçük hadiselere bile meydan bırakılmaması” tavsiye olunmakta idi.

Efendiler, bu şifahî vaatin mâna ve medlûlü ne olabilirdi? Yunanlıların, Fransızların ve sâirenin taht-ı işgalinde bulunan aksâm-ı memâlikten mâadâ, İstanbul’un da alınması mukarrer idi. Fakat dermeyan olunun şarta riayet olunursa, İstanbul’u almaktan sarf-ı nazar edeceğiz mi denilmek isteniyordu? Yoksa Yunanlıların, Fransızların, İtalyanların işgalleri zaten muvakkattır, Düvel-i İtilâfiye yalnız İstanbul’u alacaktı, fakat teklif ettikleri şarta riayet edersek, onu da bırakacaklardır, manası mı çıkarılıyordu?

Yoksa efendiler, Yunanlıların, Fransızların, İtalyanların işgalleri emr-i vâkidir, İstanbul’un işgali de mutasavverdir, fakat Yunanlıları, Fransızları, İtalyanları işgal eyledikleri mıntakalarda rahat ve emin bırakırsanız, onların işgallerini kabul eylediğinizi fiilen gösterirseniz, İstanbul’un işgal tasavvurundan vazgeçeriz mi denilmek isteniliyordu?

Veyahut efendiler, İtilâf Devletleri, Kuvâ-yı Milliye’nin işgal mıntakalarında, işgal kuvvetlerine karşı aldığı cepheleri bozdurmaya ve açtığı muharebeleri, tevessül eylediği hareketleri durdurmaya hükümet-i merkeziyenin muktedir olamayacağını yakînen anladıklarından, Yunanlılar da dahil olmak üzere İtilâf Devletleri’ne tecavüz men’edilememiş ve hadd-i zâtinde mevcut olmayan Ermeni kıtâline nihayet verilmemiş olduğu bahanesiyle İstanbul’u da mı işgal eylemek kasdında idiler?!

Vakayi-i âtiye, bu son tahminin doğru olduğunu göstermiştir zannederim. Fakat hükümet-i merkeziyenin, İngiliz mümessilliğinin teklifinden, böyle bir mâna çıkarmaya yanaşmamış, bilakis ümide düşmüş olduğu görülüyordu.

Efendiler, vuku bulmuş olan teklifin ne derece nâ-be-mahâll olduğuna dair bir fikir verebilmek için biz de o günlere ait bazı vaziyetleri hatırlayalım. Şüphe edilmemek lâzımdı ki Ermeni kıtâli hakkındaki beyânât, mâ-vakaa mutabık değildi. Bilakis cenup menâtıkında, ecnebi kuvvetleri tarafındanteslîh edilen Ermeniler, mazhar oldukları himayeden cür’et alarak bulundukları mahallerdeki İslâmlara tasallut etmekte idiler. İntikam fikriyle her tarafta bî-rahmâne bir surette katl ve imhâ siyasetine sâik olmakta idiler. Maraş hadise-i fecîası, bu sebepten zuhûr etmişti. Ecnebi kuvvetleriyle birleşen Ermeniler, top ve mitralyözlerle Maraş gibi kadîm bir İslâm beldesini hâk ile yeksan eylemişlerdi. Binlerce âciz ve mâsum valide ve çocukları kahr ü imhâ eylemişlerdi. Tarihte emsali nâ-mesbûk olan bu vahşetin fâili Ermenilerdi. Müslümanlar ancak muhafaza-i namus ve hayat kaydıyla mukavemet ve müdafaada bulunmuşlardı. Yirmi gün devam eden Maraş katliâmında, Müslümanlarla birlikte şehirde kalan Amerikalıların, bu hadise hakkında İstanbul’daki mümessillerine çektikleri telgraf, facia müsebbiblerini gayr-i kabil-i tekzîb bir surette tayin etmekte idi.

Adana dahilindeki Müslümanlar, tepeden tırnağa kadar teslîh edilen Ermenilerin süngüleri tehdidi altında, her dakika katliâma ma’rûz bulunuyorlardı. Hayat ve istiklâlinin muhafazasından başka bir şey istemeyen İslâmlara karşı tatbik edilen bu zulüm ve imhâ siyaseti, beşeriyet-i mütemeddinenin nazar-ı dikkat ve insâfını câlib mahiyette iken aksinin vâki olduğunu iddia ve ondan sarf-ı nazar edilmesi teklifi, nasıl ciddî kabul olunabilirdi?

İzmir ve Aydın havalisinde vaziyet buna mümâsil ve belki daha fecî değil miydi? Yunanlılar her gün kuvvet ve vesâitini tezyîd ve taarruz hazırlıklarını ikmâl ediyordu. Bir taraftan da mıntaka mıntaka tecavüzden geri durmuyordu. O günlerde İzmir’e yeniden bir piyade alayı ile teçhizâtı tam bir süvari alayı ve yirmi dört adet yük otomobiliyle külliyetli nakliye arabası ve altı adet top ve birçok mühimmât çıkarıldığı ve cephelere küllî miktarda cephane sevk edilmekte olduğu anlaşılmıştı. Hakikat şu idi ki milletimiz bilâ-sebeb hiçbir yerde, hiçbir unsur-ı ecnebîye mütecâviz değildi.

Binâenaleyh Efendiler, vatanımızın aksâm-ı meşgûlesinden düşmanların çekildiklerini görmeden veya hiç olmazsa çekileceklerine kanaat-i tâmme hâsıl olmadan, mevâîd-i kâzibeye lüzumundan ziyade atf-ı ehemmiyet olunmak kâr-ı âkıl mı idi? Tâli’-i memleketin yegâne nokta-i istinâdı kalmış bulunan Kuvâ-yı Milliye’yi dağıtmaya ma’tûf, bu gibi teklifat ve teşebbüsâtı anlamakta müşkilât var mı idi? Âtinin meşkûkiyet ve mübhemiyeti içinde hemen dava-yı millîden feragat câiz mi idi? Yalnız İstanbul’un değil, Boğazların, İzmir’in, Adana havalisinin, hulâsa hudûd-ı milliyemiz dahilinde bi’l-cümle aksâm-ı vatanın hâkimiyetimiz dahilinde ibkası gaye-i milliyemiz değil mi idi? Buna nazaran, yalnız İstanbul’un, Osmanlı Devleti’ne terk olunacağı vaati karşısında, Osmanlı Devleti’nin Sadrazamı Ali Rıza Paşa memnun olsa da Türk milletinin memnun olacağı ve bununla iktifâ ederek ihtiyâr-ı sükût ve atâlet eyleyeceği nasıl farz olunabilirdi? Vahdeddin’in Sadrazamı, Kuvâ-yı Milliye’yi dağıtmaya ma’tûf bütün bu teşebbüsâtın mes’ûliyet-i tarihiyesini, nazar-ı teemmüle almak istemiyor mu idi?

Efendiler, ecnebi teklifi ve onu tatbike kalkışan hükümetin arzu ve emrinin, milletçe ve Kuvâ-yı Milliye’ce mutâ’ olamayacağı tabii idi.$kitap$, 1437) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 32, $kitap$Millî bir kabine teşkili imkânsızlığı$kitap$, $kitap$Muhterem Efendiler, Rauf Bey, 19 Şubat 336 tarihli bir şifre ile, hükümet ve Meclis hakkında pek şâyân-ı teemmül ma’lumât veriyordu. Bu ma’lumâtı hulâsa edeyim:

“Şubat’ın on dokuzuncu günü Sadrazam, Dahiliye Nâzırı, Bahriye Nâzırı, Felâh-ı Vatan ittifakı ictimâına gitmişler. Sadrazam, Kuvâ-yı Milliye’nin ikinci bir hükümet şeklinde görünmemesi, icrâât-ı hükümete karışmaması ve Maraş taraflarındaki harekâtın daha ilerilere temdîd edilmeyerek tevkifi ile intizam ve asayişin temîni lüzumunu siyaseten mûcib-i muhassenat gördüğünü söylemiş. Ziya Paşa’nın vali ve Ahmet Fevzi Paşa’nın, kolordu kumandanı olarak Ankara’ya gönderileceğini bildirmiş. Dahiliye Nâzırı da serbestî-i icrââtına müdahale olunmamasını söylemiş. Polis Müdürü ile Jandarma Kumandanı’nın tebdiline muktedir olamadıklarını anlatmış. Eskiden beri dostu olan Keşfi Bey’in namuskârlığından ve onu Bursa’ya vali ve Fâik Âli Bey’i müşteşar yaptığından bahsetmiş. Salih Paşa da Maraş havalisinde tahliye ettirilen mahallere, hükümetçe vaz’-ı yed etmeyi siyaseten mümkün görmemiş, Fransız matbûatını aleyhimize çevirir, demiş. Pâdişâh, hükümete Meclis’ten ziyade hâkim imiş. Meclis’in hâlet-i ruhiyesine göre, bu hükümeti ıskat ve yerine şerâit-i lâzimeyi hâiz, millî bir kabine ikame etmek mümkün değilmiş.” (Vesika: 236).

Bu ma’lumâtı, Anadolu ve Rumeli’de bulunan tekmil kumandanlara bildirirken, şunu da ilâve eyledik:

Heyet-i Temsiliye, taht-ı işgalde ve muhtelif tesirât-ı ecnebiye tazyikinde bulunan İstanbul’da daha millî ve fedakâr bir hükümetin re’s-i kâra getirilmesindeki müşkilâtı takdir ettiğinden, Sadrazam Paşa’nın ma’lûm olan beyannamesine mukabil 17 Şubat 336 tarihindeki ta’mîm ile nokta-i nazarını bütün teşkilâtına ilân etmişti. Vahdet-i milliyenin ihlâli fikriyle yapılacak her teşebbüs ve taarruzu, ma’kulât dahilinde akîm bırakmak taht-ı vücûbdadır. Âmâl-i milliyeye mutabık bir sulh istihsal edilmedikçe Kuvâ-yı Milliye’nin terk-i faaliyet etmesi imkânının mevcut olamayacağı hakkında alâkadârânın tekrar nazar-ı dikkati celp edilmekle beraber, vahdet ve tesanüd-i millînin takviye ve idâmesi hususunda her zamandan ziyade mütebassır ve müteyakkız bulunulmasını hassaten ricâ ve temenni eyleriz (Vesika: 237).

Rauf Bey’e de, cevâben şunu yazdım:

Rauf Bey’e:

C: 19.2.36 şifreye:

Felâh-ı Vatan grubunun Sadrazam Paşa ve rüfekasıyla icrâ ettiği münakaşatın heyet-i umumiyesinden istidlâl olunduğuna göre, hükümet-i hâzıra, Meclis-i Millî’den aldığı itimâda istinâden, Kuvâ-yı Milliye’nin memleketteki nüfûz ve tesirini izâleye sâi olduğu vuzûh ile anlaşılıyor. Harekât-ı milliyeye muhalefetinden dolayı azledilen Fâik Âli Bey’i Müsteşarlığa, Ferit Paşa ve Ali Kemal ile birlikte çalışan Müsteşar Keşfi Bey’i Bursa vilâyetine tayin etmesi ve evvelce memuriyetleri milletçe kabul edilmeyen Ahmet Fevzi Paşa ile Ziya Paşa’yı da Ankara’ya göndermek hususunda ısrar eylemesi, açıktan açığa Kuvâ-yı Milliye aleyhine hareket edildiğinin bir misâl-i bâhiridir. Hükümetle milletin tam bir vahdet dahilinde çalışarak tesbit edilen esâsât dahilinde, âmâl-i milliyeye muvâfık bir sulh istihsal edilmesi lüzumunu, her zamandan ziyade takdir etmekte olduğumuzdan, icrâât-ı hükümete karşı her türlü muhalefet ve müşkilât ihdâsından ictinâb eylemeyi bir vazife-i vataniye telâkki ediyoruz. Her şey bitmiş, gaye-i milliye istihsal edilmiş değildir. Arada daha pek müthiş ihtimâlât mevcuttur. Âtinin meşkûkiyet-i bî-nihayesi içinde, Kuvâ-yı Milliye’nin mesâi-i rehakârânesinden müstağni bulunup bulunmadığının hükümetten istifsârı icâp eder. Bize gelince, tarihin bu memlekette şimdiye kadar husûle getirmediği bu vahdet ve tesanüd-i millînin ihlâline ait her hareketi bir hıyanet-i vataniye telâkki ederek ona göre mukabele-i lâzimesini icrada tereddüt etmeyeceğiz. Bu mecburiyet ve ıztırârın erkân-ı hükümetçe bilinmesi pek faydalı olacaktır. Hükümetle aramızdaki ahenk ve vahdetin muhafazası ancak hâl-i hâzırın ibkasıyla mümkün olabilir. Lüzumsuz tayin ve aziller icrası ve bilhassa harekât-ı milliyeye muhalefetinden dolayı infisâl ettirilmiş olan memurlar hakkında ısrar olunması, Kuvâ-yı Milliye aleyhine bir husûmet telâkki edileceğinden bu gibilerin memuriyetlerine müsamaha olunmayacaktır. Bilhassa, Ahmet Fevzi Paşa ile Ziya Paşa’nın, gönderildikleri takdirde derhal iade edileceklerinin bir emr-i vâki telâkki edilmesi icâp eder.

Vaziyet-i hâzıranın vahametini müdrik olan Meclis-i Millî’deki rüfekanın dahi böyle gayr-i tabii hâdisâta karşı iltizâm-ı sükût etmesi, her taraftan tahrik ve teşvik edilen hükümeti teşcî’ edeceğinden bu hususta da gayeye merbût arkadaşların metîn ve sarîh bir vaziyet almaları muktezidir. Hükümetin Meclis’e hâkim olması, emr-i murakabeyi işkâl edeceğinden, böyle bir halin hudûsu halinde, ihlâs-ı vatan namına mukarrerât-ı sâlime ittihâz edilemeyeceği ve bi’n-netice âmâl-i milliyenin husûl bulamayacağı âşikârdır. Bütün milletçe mutâ’ ve mukaddes telâkki edilen Kuvâ-yı Milliye gayelerinin, Meclis’çe de temîn-i tatbiki ve icrâât-ı hükümetin bu gayeler etrafında icra-yı murakabesi hususunda, son gayret-i vatanperverânelerinin ibzal buyurulmasını ehemmiyetle ricâ eyleriz.

Rauf Bey’in, diğer bir iş’ârına da verdiğimiz cevâbı arz edeyim:

Rauf Bey’e:
C: 20.2.336 şifreye:
Hükümetin Meclis-i Millî’deki gruba karşı bir vaz’-ı tehdit alması, grubun mütesanit bir kuvve-i siyasiye halinde inkişaf ve tebellür edememesinden inbiâs ettiği vâzıhan anlaşılmaktadır. Her şeye tercihan grubun, bu nokta-i nazardan müdrik bir kuvve-i murâkıbe haline getirilmesi lüzumu tahakkuk ediyor. Hükümetin, bi’l-âhire tatyîb-i hatır maksadıyla sizleri davet etmesi, bugünkü zaafını anlamasından ve kuvvet yapıncaya kadar oyalayıp vakit kazanmak fikrinden münbaistir. Hükümete karşı kat’î bir vaziyet almak zamanı gelmiştir. Sadrazam’a ve Dahiliye Nâzırı’na açıkça söylemek lâzımdır ki Kuvâ-yı Milliye, neticeye kadar icra-yı faaliyet eyleyecektir.

Memleketi işgal eden ve milletimizin esaret-i mutlakasını isteyen düşmanlarımız, Kuvâ-yı Milliye’nin faaliyetini istememekte kendilerini haklı bulabilirler. Fakat devlet ve milletin tahlîsine sâi bu kuvve-i milliyenin, kendi hükümetimiz tarafından dûçâr-ı hücum ve taarruz olması şâyân-ı istiğrap görülmektedir.

İstanbul’un, hâkimiyet-i Osmaniye’de ibkası hakkındaki Düvel-i Mütelife nokta-i nazarı ne kadar meserretle telâkki edilmiş ise İzmir ve Adana cephelerinde terk-i faaliyet edilmesi hususundaki talepleri de o kadar mûcib-i hayret oldu. Harbiye Nâzırı’na, İzmir ve Adana’nın da hâkimiyet-i Osmaniye’de kalması temîn edilinceye kadar terk-i silâh edilemeyeceği, Ermenilere tarafımızdan bir tecavüz vâki olmadığı, Fransızlar tarafındanteslîh ve teşvik edilen Ermenilerle bazı hâdisât zuhûr etmişse, bunun mes’ûliyetinin Ermeni nasyonalistlerine ve onların muharriklerine ait olacağı bildirilmiştir.

Maraş ve Urfa’dan ileriye gidilmemesi hakkındaki hükümetin teklifine karşı milleti tatmîn etmek ve Kuvâ-yı Milliye’yi tevkif edebilmek için Fransızların Adana’yı derhal tahliyeye başlamaları talep olunmalıdır. Aksi halde Kuvâ-yı Milliye’yi, harekât-ı istihlâskârânesinden men’etmek mümkün olamayacağını ve bu ateşin Halep ve Suriye’ye sirâyete başlamak üzere bulunduğunu, Fransızlar Adana ve civarının tahliyesinde ne kadar istical gösterirlerse o kadar menfaattar olacaklarını kendilerine açıkça izah etmelidir. Anadolu matbûatının şiddetli lisanının tahfifi Düvel-i Mütelife’nin mezâlim ve tecavüzatına nihayet vermekle kabildir. Bu kadar haksızlıklara, zulümlere hatta katliâmlara karşı feryâd eden mâsum bir milleti iskât etmek zulmünü bizden talep etmemelidir. Esasen, cihanın her noktasında matbûat bu gibi kuyûdât-ı örfiyeden âzâde olup hür ve serbesttir. Akbaş cephanesinin bir kısmının İngilizlere iadesi hakkındaki muâvenetinizin kat’iyen masrûf olmamasını arzu ederdik. Boş bir fişek kovanının bile İngilizlere iade edilmemesi daha muvâfık olur fikrindeyiz.

Hükümet, Düvel-i İtilâfiye’ye karşı böyle sahte cemîleler izhârıyla hakkımızda isticlâb-ı merhamete muvaffak olacağı ve bu riyakârâne harekâtın, şerâit-i sulhiyenin ta’dîline tesir edeceği zannını perverde ediyorsa, kendilerinin gafletine acırız. Hulâsa, sulhumuzun mevzu-i bahis olduğu bu mühim anlarda, Kuvâ-yı Milliye’yi zayıf gösterecek her hareketin mukadderât-ı milliyemiz üzerine meş’ûm bir tesir icrâ edeceği şüphesiz olduğundan Meclis’teki rüfekaya terettüb eden vazife-i murakabenin azamî fedakârlıklarla icrâ edilmesini hassaten ricâ eyleriz.

Kuvâ-yı Milliye'nin devam-ı faaliyeti hakkındaki efkârı kontrol

Efendiler, bugünlerde hissolunan lüzum üzerine Rauf Bey’e aynı tarihte şu telgrafı da yazdım. Bu lüzum, Heyet-i Temsiliye ve Kuvâ-yı Milliye’nin devam-ı faaliyeti hakkındaki efkârı kontrol etmek idi. Rauf Bey’e yazdığım bu telgrafı, aynen Erzurum’da Kâzım Karabekir Paşa’ya da vermiştim.

Rauf Bey’e:

Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti’nin tebdil-i şekline salâhiyettar olacak kongrenin in’ikadı, nizamnamemizin sonuncu maddesi mûcibince Meclis-i Mebusan’ın emniyet ve serbestî-i tâm dairesinde ifa-yı vazife-i teşriiye eylediğini Meclis’çe teyide vâbestedir. Heyet-i Temsiliye’nin, teşkilât-ı umumiyenin başında sulha kadar muhafaza-i şekil etmesi lüzumu, bi’l-cümle rüfekanın tensîb ve ısrarı üzerine kabul edilmiştir. Halbuki hükümet tarafından adeta mazhar-ı teşvik olan muhâlif gazetelerin hücumları, Meclis-i Â’yân’ın alenî taarruzları, hükümetin ef’âl ve icrââtı ve bilhassa Sadrazam Paşa’nın beyannamesi ve Meclis-i Mebusan’da Kuvâ-yı Milliye’nin gayr-i meşrû’iyetini alkışlattıran nutuklar, efkâr-ı umumiyeyi teşkilât-ı milliye aleyhine çevirmekte ve Heyet-i Temsiliye’mizi müşkül bir vaziyete ilka etmektedir.

Bir taraftan arzu-yı şâhâneye tevfîkan Zeynel Abidin, Hoca Sabri, Sait Molla gibi zevâtın mahzâ Kuvâ-yı Milliye’yi ıskat maksadıyla her tarafta vücuda getirmeye çalıştıkları Teali-i İslâm Cemiyeti namı altındaki tertipler, teşkilât-ı milliyeye fiilî taarruzlara başlamışlardır. Ez-cümle, Niğde ve Nevşehir’de mâh-ı halin on dokuzuncu günü, Meclis-i Mebusan açıldı. Teşkilât-ı milliyeyi pâdişâhımız istemiyor gibi sözlerle halkı alenî ictimââta ve tezâhürâta sevk etmişlerdir. Bu hal, Sadrazam Paşa’nın tebliğini alan bazı memurlar tarafından da mazhar-ı teşvik olmuştur. Bu hadisenin Konya’ya ve her tarafa sirâyet etmesi baîdü’l-ihtimal değildir. Binâenaleyh:

1– Hükümetin, Kuvâ-yı Milliye’nin muhafazası taraftarı olup olmadığını kat’iyen bildirmesini kendisinden talep etmek lâzımdır.

2– Felâh-ı Vatan grubunun, mevzu-i bahis olan emniyet ve serbestî-i tâmma mâlik olduğunu ve Kuvâ-yı Milliye’yi dağıtmak lüzumuna kail bulunduğunu veyahut aksini derpîş etmesi ve henüz muhafazasına lüzum görüyorsa ona göre hükümete ihtaratta bulunmakla beraber, Meclis’te dahi lüzumu vechile müdafaa eylemesi icap eder. Bu hususun, grupça mevki-i müzakere ve münakaşaya vaz’ olunması mütâlaasındayız.

3– Teşkilât ve Kuvâ-yı Milliye’nin imhâsı, menâfi-i vatan için tercih olunduğu takdirde İzmir, Maraş ve sâir cephelerde bulunan düşman kuvvetlerine karşı hükümetçe tedâbîr-i lâzimenin ittihâzını taht-ı temîne aldırmak lâzımdır.

Bâlâdaki ma’rûzât ve mütâlaatımızın kemâl-i ehemmiyet ve ciddiyetle nazar-ı dikkate alınıp icâbatına tevessül ve bizi şahsen de müşkil vaziyetten tahlîs için neticesinin sür’at-i mümkine ile iş’ârını ricâ ederiz. İstanbul’daki bazı rüfekanın bunca emeklerle vücuda getirilmiş olan vahdet ve Kuvâ-yı Milliye’ye vurulan darbelere karşı kat’î tedbir almakta, son gayret ve ciddiyeti göstermekten ziyade, haricî ve uzak kuvvetlerden büyük ümitlere kapılarak müteselli oldukları zehâbı hâsıl oluyor. Biz, elimizdeki kuvveti hüsn-i muhafaza edemediğimiz takdirde, haricî kuvvetlerin dahi iltifatına değerimiz kalmayacağını, hatıra olarak arz eyleriz.

Kâzım Karabekir Paşa, bu telgrafa verdiği 23 Şubat 336 tarihli cevâbında, “İstanbul’da Meclis-i Millî’de mütehassıl cereyâna karşı Heyet-i Temsiliye’nin ve Kuvâ-yı Milliye’nin ma’kûs ve mütehakkim bir vaziyet almasını hiç muvâfık bulmuyorum. Yalnız Heyet-i Temsiliye, bu işin içinden vakarlı çıkmak ve işin mes’ûliyetini ve takdir-i keyfiyeti, Meclis-i Millî’nin uhde-i namus ve hamiyetine bırakmayı mütâlaa ediyorum”, “Kuvâ-yı Milliye’nin ve Heyet-i Temsiliye’nin muhafaza-i mevcudiyet etmesine Meclis-i Millî tarafdâr olmazsa... kongrelerin mukarrerâtı vechile emniyet-i tâmme ile murakabe-i teşriiyesine sahip ve hâkim olduğu cihetle, Heyet-i Temsiliye’nin, artık Meclis-i Millî’ye tevdî-i mukadderât ederek dağılmasını ve mevki-i faaliyetten çekilmesini yazar ve bir de teşekkür eder” “fakat Meclis-i Millî’nin böyle bir mes’ûliyet deruhde ederek mevki ve âtilerinden emin olduklarına dair karar ittihâz ve tebliğ edecekleri pek meşkûktur. Rauf Beyefendi bu teklifi yapar ve bu mukarrerâtı istihsal eder de Heyet-i Temsiliye’nin mevki-i faaliyetten çekilmesini tebliğ ederlerse, o zaman Heyet-i Temsiliye bunu maa’l-memnuniye kabul eder. Matbûata ve dahile karşı neşr ü ta’mîm eyler ve artık faaliyetten uzaklaşır. Mevki-i şeref ve vakarını da meşrû’ bir şekilde mahfûz tutar. Şüphesiz ki bir seneden beri ibram-ı millî ile husûle gelmiş Aydın cephesi ne dağılıp Yunanlılara teslim-i mukadderât eyler ve ne de hükümet bunları dağıtâbilir. O mücahitler kendiliğinden ve sâbıkı misillû devam eder. Fakat mevziî olur ve kolordu kumandanları kendi mıntakalarında bunu ahvâl ve maksada göre hüsn-i suretle idâre eyler, ondan sonra da vaziyet ve harekât-ı müstakbelemiz için zuhûrâta tâbi kalınır işte nokta-i nazar-ı âcizânem bundan ibaret olduğu ma’rûzdur” diyor (Vesika: 238).

Zuhûrâta tâbi olamazdık

Efendiler, İstanbul’un bi’l-fiil işgalinden takrîben yirmi gün evvel izhâr olunan bu görüş ve mütâlaa şâyân-ı tetkiktir. Ben yalnız bir noktaya işaret etmekle iktifâ edeceğim. O nokta, zuhûrâta tâbi olmak tevekkülüdür. Biz elbette böyle bir vaz’-ı mütevekkilâne alamazdık. Bilakis zuhûrâtın ne olabileceğini, zuhûrundan evvel keşif ve teyakkun ederek, mukabil tedâbîrini düşünmek ve anında, tereddütsüz tatbik etmek tarafdârı idik. İşte bu maksatla idi ki daha evvelinden efkârı istimzâca başlamıştık.

Efendiler, Mebus Mazhar Müfit Bey’in bir mektubuna verdiğim cevâbı aynen arz edersem, Kâzım Karabekir Paşa’nın mütâlaasına verilmek lâzım gelen cevap da kendiliğinden anlaşılmış olur. Mazhar Müfit Bey’in mektubu muhteviyâtını tekrar etmeyeceğim. Onu icap ederse kendileri neşrederler. Benim verdiğim cevap şu idi:

Efendim Hazretleri:

14.2.1920 tarihli mufassal mektubunuzu ancak dün aldım ve yarınki postaya yetiştirmek üzere cevâbını şimdi yazıyorum. Meclis-i Âli-i Millî’nin ve Felâh-ı Vatan nam grubun, ahvâl-i hakikiyesini tasvir eden beyânât-ı aliyyeleri mûcib-i teessürüm oldu. İzâhât ve tavsifatınızla, nazarımda tecelli eden manzara, elem-âlûddur. Zavallı millet; hayatını, mevcudiyetini, mukadderâtını müdafaa, muhafaza ve temîn etmekle mükellef bildiği muhterem mebuslarını, vazife-i hakikiye-i milliye ve vataniyelerini ilk anda ve ilk hatvede ferâmûş etmiş görüyor. Garp ve bütün düşman dediğimiz milletler Türkiye’de, Türklerde kabiliyet olmadığından her şeyi bizim için menfî, her şeyi tatbike cevaz verdikleri ma’lûm iken ve her birimiz ayrı ayrı bu zannın butlânını isbâta azmetmiş olduğumuzu iddia ederken, hissiyât-ı menfaat-cûyânemiz, ihtirâsât-ı hasîsemiz bize her şeyi unutturabilir. Evvel gelen mebuslar şöyle yapacakmış, sonra gelen mebuslar böyle tavır almış, Heyet-i Temsiliye şuna mahrem nazarla bakmış, bunu bayağı görmüş... Bunları söyleyenler, koca Türk milletinin muhterem mebusları, öyle mi? Bu hâlet-i ruhiye, bu mahiyet-i ahlâkiye karşısında mebhût, mütehayyir ve sâmît kalırım. Yeni grup veya parti teşkilâtından bahis buyuruluyor... Azizim Mazhar Müfit Bey! İzah ettiğiniz mantalite ve karakterlerin teşkil edecekleri gruptan da partiden de ben memleketi kurtarıcı bir vaz’-ı metînin alınabileceğine hükmedemiyorum. Ben ve Heyet-i Temsiliye namı altında ifa-yı vazife-i fedakârî eden arkadaşlar, bu vatanın halâsı, milletin felâhı için ölünceye kadar çalışmak isterken, mebusan-ı kirâm, vaz’u tavırlarıyla ve a’mâk-ı gaflete sukutlarıyla anlıyorum ki buna dahi müsaade etmeyeceklerdir. Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti’nin teşkilâtına ve bu teşkilâtın vücuda getirdiği Kuvâ-yı Milliye’ye istinâda ihtiyaç kalmadığını, tıflâne ve gafilâne muâmelât ve harekâtıyla ima eden Meclis-i Mebusan’ın ve Felâh-ı Vatan grubunun, bu bâbdaki karar-ı kat’îsinin istimzâc ve tarafımıza iş’ârını Rauf Bey’e yazdık. Bu kararın istihsalini tesrî’’ için sizin de yardımınızı ricâ ederiz. Bu kararı verirken, mebusan-ı kirâmın mahall-i in’ikadı olan Darü’l-hilâfe’de, kırk bin Fransız, otuz beş bin İngiliz, iki bin Yunan ve dört bin İtalyan kuvve-i berriyesinin tahaşşüd ettiğini ve İngiliz Bahr-i Sefid donanmasının Fındıklı Sarayı’na karşı, lenger-endâz bulunmuş olduğunu göz önünde bulundurmak lüzumunu hatırlatırım.

Akbaş Cephaneliği ve Köprülülü Hamdi Bey

Efendiler, Rauf Bey’e yazdığımız son şifrede Akbaş Cephaneliği’ndeki cephanenin bir kısmının İngilizlere verilmesine muâvenet ettiklerine ait bir tâ’rîz vardı. Bu meseleyi biraz izah edeyim. Rumeli sahilinde, Gelibolu civarında, Akbaş mevkiinde bir cephane deposu vardı. Orada Fransızların taht-ı muhafazasında külliyetli esliha ve mühimmât bulunuyordu. Hükümet İtilâf Devletleri’ne karşı teslimiyet-i tâmme göstermiş olmayı muvâfık-ı menfaat gördüğünden, zikrettiğim cephanelikteki esliha ve mühimmâttan bir kısmını İtilâf Devletleri’ne vermeyi vaad etmişti. Onlar da Wrange1 ordusuna göndereceklermiş. Rusya’ya nakli için bir Rus vapuru da Gelibolu’ya gelmiş. Hükümet daha evvel İstanbul’daki teşkilâtımız rüesâsının muvafakat ve muâvenetini de temîn etmiş...

Halbuki Efendiler, Köprülülü Hamdi Bey namında kahraman bir arkadaşımız, Kuvâ-yı Milliye’den bir müfreze ile 26/27 Şubat 1920 gecesi sallarla Rumeli sahiline geçti. Akbaş cephaneliklerine vaz’-ı yed etti. Depo muhafızları olan Fransızları tevkif ve hutût-ı muhabereyi kat’ etti. Eslihayı kâmilen ve cephaneyi kısmen ve muhafız Fransız efrâdını da mahfûzen Lapseki’ye nakletti. Esliha ve mühimmâtı dahile sevk ettikten sonra Fransız efrâdını iade etti. Akbaş Deposu’nda sekiz bin Rus tüfeği, kırk Rus mitralyözü, yirmi bin sandık cephane tahmin ediliyordu (Vesika: 239).

Bu vaka üzerine İngilizler, Bandırma’ya iki yüz kişilik bir kuvvet çıkardılar, İtilâf kuvvetlerinin harekât-ı milliye mıntıkaları gerilerinde, Düvel-i İtilâfiye askerlerinin de bulundukları mahallerdeki depolarda bulunan esliha ve cephanenin başka yere nakli veya gayr-i kabil-i istimâl bir hale vaz’ veya bu gibi mahallerin işgal edilmesi ihtimaline karşı umum kumandanlara verdiğimiz emirde bazı tedbirler tavsiye etmekle beraber, bi’l-cümle kumandanların kemâl-i azm ü kat’iyetle hareketleri lüzumunu bildirdik (Vesika: 240).

Anzavur'un millî cephelerimizi arkadan vurmak teşebbüsü

Efendiler, hemen aynı günlerde, Anzavur, Balıkesir ve Biga havalisinde oldukça mühim ve mühlik vaziyetler ihdâsına muvaffak olabilmişti. Balıkesir’de millî cephelerimizi arkadan vurmak istiyordu. Başına külliyetli adam toplanmıştı. Karşısına gönderilen millî kuvvetlerle Biga’da kanlı bir muharebe oldu. Anzavur galip geldi. Kuvvetimizi dağıttı. Top ve mitralyözlerimizi gasp etti. Efrâd ve zâbitânımızı esir ve şehit etti. Akbaş kahramanı Hamdi Bey de bu şühedâ meyânında idi. Bundan sonra Ahmet Anzavur, kendi ismine nisbet ettiği Ahmediye Cemiyeti namı altında, tevsi-i habâsete devam etti.

Efendiler, 3 Mart 36 tarihli, münderecâtı fevkalâde câlib-i dikkat bir şifre aldım. Bu şifre, İstanbul’dan, İsmet Paşa’dan geliyordu. İsmet Paşa, ben Ankara’ya muvâsalattan sonra, Ankara’ya yanıma gelmişti. Beraber çalışıyorduk. Fakat Cemal Paşa’dan sonra, Harbiye Nezareti makamına Fevzi Paşa Hazretleri geldi. Müşarünileyhin suret-i mahsusada talebi üzerine ve bilhassa mühim bir maksatla, kendisini mevzu-i bahis tarihten birkaç gün evvel İstanbul’a göndermiştim.

Mühim olarak mütâlaa ettiğimiz, şu idi: Yunanlılar taarruza hazırlanıyorlar. Buna karşı makul olan, bütün kuvvetleri seferber ederek muntazam bir harbe girmekti. Bâ-husûs Fevzi Paşa Hazretleri, bu lüzum ve ıztırârı takdir etmekte idi.

İşte bu hazırlığı yapmak üzere İsmet Paşa’nın İstanbul’da bulunması ve hatta Erkân-ı Harbiye Riyâseti’ne resmen getirilerek temîn-i mesâisi çok nâfi olacak idi. Bu maksatla, İstanbul’a gitmesine lüzum görmüştüm. İsmet Paşa’nın telgrafı şudur:

Alınan ma’lumâta göre İstanbul’da bir cemiyet teşekkül ve bu cemiyet İngilizlerle tevhîd-i mukarrerât etmiş. Hükümetin ıskatıyla ma’lûm bir hükümetin tesisi, Meclis’in feshi, İzmir ve Adana’nın temîn-i işgali için Kuvâ-yı Milliye’nin ilgası, cihan için âmil-i sulh ve müsâlemet olmak üzere İstanbul’da beyne’l-İslâm bir şûrâ-yı hilâfet teşkili, Bolşeviklik aleyhine fetva ısdârı mukarrerât cümlesinden imiş. Nâzır Paşa, bu cemiyetin faaliyetine ehemmiyet veriyor. Anadolu’daki Anzavur teşebbüsâtı bu faaliyetten olduğu gibi, İngilizlerin hükümeti en ziyade tazyik etmeleri de aynı sebeptendir. Ma’lumât olarak arz etmekliğimi arzu ettiler, (İsmet.)

Ali Rıza Paşa Kabinesi'nin istifası

Efendiler, malûm-ı âlinizdir ki İngiliz mümessili, Yunanlılar da dahil olduğu halde, İtilâf kuvvetlerine karşı tatil-i harekât edilmesini hükümete teklif etmişti ve bu temîn olunursa, İstanbul’u Devlet-i Osmaniye’ye bırakacakları gibi yaldızlı bir vaatde de bulunmuşlardı. Fakat İstanbul’da bu teklif yapılırken, Şubat’ın 18., 19. ve 20. günlerinde Yunanlıların İzmir’e yeni kuvvet, vesâit-i nakliye, külliyetli cephane getirdiği ve cephelere sevk ederek yeni bir taarruza hazırlandığı, bizim malûmumuz idi. Bu ma’lumâtımızı –icraat-ı hükümete müdahale etmeyiniz yaygarasına bakmaksızın– hükümet-i merkeziyeye de iblâğ ederek nazar-ı dikkatini celpten hâli kalmadık.

Yunanlılar bu suretle taarruza hazırlanırlarken, Ali Rıza Paşa Kabinesi diğer bir teklif karşısında kalıyor.

“Yunanlılar karşısında bulunan Kuvâ-yı Milliye’yi 3 kilometre geri aldırmak!..”

Ali Rıza Paşa Kabinesi’nin buna muktedir olmadığı meydanda idi. Fakat maksat onun ıskatı idi. Sadrazam, bi’z-zarure bu teklifin kabil-i icrâ olmadığını cevâben bildirmiş.

3 Mart 336 günü Yunanlılar taarruza geçtiler. Gölcük Yaylası’yla, Bozdağı’nı işgal ettiler.

İşte bu hadise üzerine Ali Rıza Paşa’nın, makamını daha fazla muhafazadan sarf-ı nazarla, düşünebildiği yegâne çare hemen istifa edip, bu mes’ûliyetli işten yakayı sıyırmak olmuştur. Çünkü harekât-ı milliyeyi tatil ettirmek hususunda vuku bulan teklifi tatbike çalışmış ve fakat muvaffak olamamış olan Ali Rıza Paşa’nın, bu defaki teklifi de tatbik ettireceğim vaatinde bulunup da adem-i muvaffakiyeti halinde, İtilâf Devletleri nezdinde mes’ûl tutulması ihtimali de vârid-i hâtır değil miydi?

Harbiye Nâzırı Cemal Paşa, Başkumandan Mister George Milne’in evâmirini tatbik ettiremediğinden dolayı en nihayet Kabine’den ihraç muamelesine ma’rûz kalmamış mıydı? Aynı halin Ali Rıza Paşa’ya, tatbikine kalkışıldığı takdirde kendisini Pâdişâh’ın muhafaza edebileceğinden emin olabilir miydi? Böyle bir halin vukuunda âmâl-i milliyenin tecelligâh-ı münferidi olduğunu söylediği İstanbul’daki Meclis-i Millî’ye güvenebilecek miydi? İrade-i milliye namına idâre-i kelâm ve serd-i metâlibe artık mahal ve imkân kalmadığını söyleyerek tecziye ile tehdit ettiği Heyet-i Temsiliye’ye istinâda tenezzül etmeli miydi? Binâenaleyh, kendisi için istifadan ehven bir şey olamazdı. İşte o da öyle yapmıştır (Vesika: 241). Ali Rıza Paşa, bu istifasını, Kabine’ye ilk tecavüz vukuunda yapması lüzumu hakkında ikaz ve ihtarda bulunduğumuz zaman kabul etmedi. Yerinde durmakla vatana nâfi olacağını söyledi. Meclis-i Mebusan da bu mütâlaa-i cahilâneyi tasviben onu yerinde tuttu. Acaba, ifası mevzu-i bahis vazife, Yunanlıların taarruz hazırlıklarını ikmâl ederek vatanın mukaddes topraklarından daha bir kısmını çiğnemek ve aziz vatandaşlardan daha bir kısmını süngüler altında inletmek için muhtaç olduğu fırsatı sükûnetle ona bahşetmek miydi?!$kitap$, 2065) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 33, $kitap$Pâdişâh, icab-ı hal ve vaziyete göre birisini sadarete intihap edeceğim diyor$kitap$, $kitap$3 Mart 336 tarihli şifrelerle Rauf ve Kara Vasıf Beyler bu istifa meselesini haber verirken, Felâh-ı Vatan Grubu Reisi’nin, Meclis Reis Vekillerinin Saray’a gönderildiğini de bildiriyorlardı. Bu rüesâ, huzur-ı şâhâneye kabul olunmamışlar. Başkâtip ve başmâbeynci ile müzakere etmeleri îrâde buyurulmuş. Grup Reisi, teşkilât-ı milliyenin Pâdişâh’a sadakatini teyid etmiş. Sözü istifa meselesine naklettirmiş. Pâdişâh, Başkâtip vasıtasıyla şu îrâdeyi tebliğ etmiş: “Bütün mebuslara selâm. Ahvâl ve vaziyetin vahametini ben de onlar kadar müdrikim. İcab-ı hal ve vaziyete göre birisini sadarete intihap edeceğim. Onun salâhiyetine tecavüzle rüfekasının intihâbına müdahale edemem. Ancak ona, ekseriyet grubuyla anlaşmasını tavsiye edeceğim.”

Beni muâmelât ve icrââta müdahaleden men etmek isteyenler benden tedâbîr-i müessire bekliyor

Rüesâ heyeti, bi’t-teşekkür ayrılmışlar (Vesika: 242). Verilmekte olan ma’lumât meyânında şunlar da vardı: “Mebuslar mütelâşi fakat arzuya muvâfık bir kabine geleceğinden emindirler. Ecnebiler, Hürriyet ve İtilâfçılar ve Nigehbâncılar tertip ettikleri harekât-ı irticâiyede muvaffak olabilmek için, Ferit Paşa ve yârânından birini mevki-i iktidara getirmeleri de muhtemeldir. Meclis’i bi’t-tabi feshedeceklerdir. Nezd-i şâhânede oradan tedâbîr-i müessirede bulunulması... ma’rûzdur.”

Efendiler, garip değil midir ki bugün bu ma’rûzâtta bulunanlar daha birkaç hafta evvel: “Meclis resmen küşâd edilmiş olmasına nazaran, âtiyen evâmirinizin âcizlerinize tebliğini ve nikat-ı nazarınızın her makam nezdinde hakkıyla müdafaa edileceğine itimat buyrulmasını” tebliğ eden zevâttır. Birkaç hafta evvel hükümet-i merkeziye ile hem-fikir olarak beni muâmelât ve icrââta müdahaleden men’etmek isteyen zevât, bugün İstanbul’da hiçbir şey yapmaya muktedir bulunmadıklarını itiraf ederek buradan, Heyet-i Temsiliye’den tedâbîr-i müessireye intizâr ediyorlar.

Biz, bu arzuyu da ifa edeceğiz. Fakat bu zevâtın arzusu olduğu için değil, bunu, menfaat-i vatan emrettiği için...

Efendiler, 3 Mart ve 3/4 Mart gecesi, İstanbul ile muhhaberât ve oradaki vaziyeti anlamakla geçti. 4 Mart günü, gerek İsmet Paşa’dan ve gerek zevât-ı sâireden aldığım ma’lumât üzerine vaziyeti ta’mîmen bütün ordulara ve teşkilât merkezlerimize ve millete iblâğ ettim (Vesika: 243, 244). Meclis-i Mebusan Riyâseti’ne şunu yazdım:

Düvel-i Mütelife’nin müdâhalât-ı mükerreresine karşı nihayet Ali Rıza Paşa Kabinesi’nin huzur-ı Meclis’te istifasını verdiği teessürle haber alınmıştır. Aydın cephesinde mübarek vatanı istilâ etmeye çalışan düşmanla Kuvâ-yı Milliye çarpışmakta ve her karış toprağına sadık ve fedakâr evlâdlarının naaşlarını defnetmektedir. Hiçbir kuvvet, hiçbir salâhiyet tarihin emrettiği bu vazifeden milletimizi men edemeyecektir. İstiklâl-i millî ve vatanımızın temîni hususunda her fedakârlığa âmâde bulunan milletimizin heyecan-ı mukaddesini ancak milletin itimâd-ı tâmmını hâiz bir hükümetin re’s-i kâra getirilmesi tatmîn edebilir. Bütün millet, bu tarihî günlerde irâde-i milliyesinin vekâlet-i mutlakasını hâiz bulunan mebuslarının mukarrerât-ı katiyesine nâ-şekîbâne muntazırdır. Vatana ve tarihe karşı, deruhde ettiğiniz mes’ûliyet-i azîmeyi ve bütün cihanın kürsi-i müzâkerâtımıza ma’tûf olan enzâr-ı tetkikini düşünerek, milletin azm-i fedakârânesiyle mütenâsib kararlar ittihâz buyurulacağından emin olduğumuzu ve vatanperverâne mesâinizde bütün milletin refîk ve müzâhir olduğunu arz eyleriz efendim.

Pâdişâha da şu telgrafı çektim Efendiler;

İtilâf Devletleri’nin muhill-i istiklâl ve haysiyet tecavüzatına ve mütareke ahkâmı hilâfındaki müdâhalât ve harekâtına, daha ziyade tâb-âver-i metânet olamayan Kabine’nin istifasıyla yeniden devlet-i aliyyelerinde bir buhran-ı vükelâ zuhûr etmesi, efkâr-ı umumiye-i millette derin bir heyecan tevlîd etmiştir. Makam-ı saltanat ve hilâfet-i hümâyûnları etrafında tevhîd-i fikir ve emel ederek istiklâl ve masûniyet-i şâhâneleri ve tamamiyet-i memâlik-i devlet-i aliyyeleri için son fedakârlığı göze aldırmış olan bi’l-umûm tebaa-i mülûkâneleri, düşmanlar tarafından idâre edilen bazı nifak ve ihtilâl tertibâtından dolayı zaten müteessir ve endişe-nâk bir halde, buhran-ı vükelânın sür’at-i mümkine ile zevâline ve âmâl-i milliyeyi bi-hakkın tatmîn edebilecek bir heyet-i muhtereme-i vükelânın teşkiline muntazırdır. Meclis-i Millî’nin ekseriyet grubunda tekâsüf eden âmâl ve temâyülât-ı milliyenin taraf-ı şâhânelerinden mazhar-ı himaye olacağına, bütün tebaa-i hümâyûnları gibi heyetimiz de emindir. Ancak, dahilî ve haricî bin türlü ihtirâsâtın galeyânıyla sükûn ve selâmeti tehdit altında bulunan memleketimizin, vicdan-ı millîyi temîn edemeyecek bir kabine reisine hiçbir dakika tahammül edemeyeceğini ve maazallah böyle bir halin vukuu, Devlet-i Osmaniye tarihinde mesbûk olmayan hâdisât-ı elîmeye bâis olacağını atebe-i seniye-i hazret-i şehriyârîlerine arz etmeyi vazife-i hamiyet telâkki ederiz. Ol bâbda ve katıbe-i ahvâlde.

Bu telgrafın bir suretini berâ-yı ma’lumât Meclis-i Mebusan Riyâseti’ne ve Kolordu Kumandanlarına vermekle beraber, bunun bir suretini kopya ederek İstanbul gazetelerine ve Matbûat Cemiyeti’ne vermesini de İstanbul telgrafhanesine emrettik. Bundan başka Efendiler, kumandanlara, valilere, mutasarrıflara ve Müdafaa-i Hukuk heyet-i merkeziyelerine ayrıca şu ta’mîmi de yaptık:

İtilâf Devletleri’nin tahammül-fersâ bir şekle gelen müdâhalât ve tazyikatından dolayı Kabine, 3 Mart dünkü gün istifa etmiştir. İstitlâât-ı mevsûkamıza nazaran Kabine’nin ıskatı Ferit Paşa’nın veya emsalinden birinin mevki-i iktidara getirilmesi ve İstanbul’da ecnebi âmâline hâdim bir şûra-yı hilâfet teşkili esasları üzerinde haricî düşmanlar tararından idâre edilen ve muhâlif fırkaların tavassutuyla vücuda gelen bir komitenin netice-i faaliyetidir. Yani komitenin faaliyetine zemin hazırlamak için İtilâf Devletleri, evvelâ Kabine’yi istifaya mecbur edecek tazyikat icrâ etmişlerdir. Vaziyetin bu vahameti karşısında, Meclis-i Mebusan, bi’t-tabi icap eden teşebbüsât-ı müessirede devam etmektedir. Ancak teşebbüsât-ı mezkûrenin fiilen teyidi için, acilen âmâl-i milliyeyi tatmîn edemeyecek bir kabine reisine, milletin tahammül edemeyeceğini gayet şedîd bir lisanla mâbeyn-i hümâyûna, Meclis-i Mebusan Riyâseti’ne ve matbûata bildirmek lâzımdır. Bu telgrafın vusûlünde, dakika fevt edilmeyerek bu şekilde telgraflar ihzâr ve bu gece behemehâl keşîdesi esbâbının istikmâliyle buraya da yarın sabaha kadar ma’lumât itasını ehemmiyetle ricâ ederiz.

Efendiler, verdiğimiz talimat mûcibince memleketin her tarafından, milletin her makamından 4/5 Mart gecesinden itibaren başlayan telgraf fırtınası, ayın beşinci ve altıncı günleri Pâdişâh ve Meclis-i Mebusan saraylarında matlûb tesiri yaptı.

Salih Paşa sadrazam oluyor

Nihayet 6 Mart günü, kim ve ne olduğuna intikal edemediğim bir zat tarafından şu haber verildi:

Makam-ı Sadaret’in, Bahriye Nâzırı Salih Paşa’ya tevcîh kılındığı ma’rûzdur.

Bu telgrafı, şu telgraf takip etti:

Zât-ı akdes-i hazret-i hilâfet-penâhî, şimdi Meclis-i Mebusan Reisi’ni huzur-ı hümâyânlarında şeref-i müsûle nâil kılarak mesned-i sadareti, Â’yân’dan Bahriye Nâzır-ı Sâbıkı Salih Paşa’ya tefviz buyurduklarını ferman buyurmuş ve müşarünileyh dahi kabineyi teşkil ile meşgûl bulunmuş olduğundan buhranın yarın akşama kadar tamamıyla zâil olacağı tebliğ olunur.

Efendiler, Rauf Bey’in de aynı günde fakat henüz kabine reisi taayyün etmeden verdiği ma’lumât vardır. Şâyân-ı dikkat olduğu için bu ma’lumâtı muhtevi telgrafını, aynen arz ediyorum:

Mustafa Kemal Paşa Hazretlerine:

1 — Dün gece İzzet ve Salih Paşalarla görüştüm. Her ikisine de sadaret teklifi vâki olmamıştır. Vekâlet eden kabine de kimin olacağını bilmiyor. Dahiliye Nâzır-ı Esbakı Reşit Bey’in Saray ile Fransa ve İngiltere Sefaretleri arasında cevelân etmekte olduğu mevsûkan istihbâr ediliyor. Bir rivayete göre, mûmâileyhin makama getirileceği merkezindedir. Evvelsi gece zât-ı şâhâne Tevfik Paşa’yı kabul etti. Bi’l-âhire Ferit Paşa’yı kabul ile beşten on sonraya kadar görüştü. Dünkü Cuma günü Baltalimanı’nda Ali Kemal ve Esbak Dahiliye Nâzırı Mehmet Ali dahil olduğu halde uzun müzakereler cereyân etti. Bi’l-âhire Rahip Frew’un iştirakiyle Ali Kemal’in evinde müzakere devam eyledi. Celâlettin Arif Bey, dün dört sonrada huzura kabul olundu ve buhran-ı hazırın devama tahammülü olmadığından ve dahilin ve mebusanın itimâdını hâiz bir kabinenin bir an evvel mevki-i iktidara getirilmesi için vâki olan mükerrer ma’rûzâtına zât-ı şâhâne, vaziyetin nezaketini aynı suretle idrâk eylediğini ve Kuvâ-yı Milliye’nin lüzumunu serd ettikten sonra, dahil ve haricin itimâdını hâiz olabilecek bir zatı tayin hususu, pek acele kabil olamayacağı ve Pazar’a kadar teemmül lâzım geldiği tarzında cevap vermişler. Sâlifü’l-arz hususâttan mütehassıl ihtisâsât-ı şahsiyem, Pâdişâh’ın İngilizlerle mükâleme ve muhaberede olduğu ve Londra’dan cevap intizârında bulunduğu kanaatini veriyor. Her halde vaziyet pek buhranlıdır, İngilizlerden ümitvar olurlar ise hatta Ferit Paşa’nın mevki-i iktidara getirilmesi istib’âd edilemez. Hulâsa, şimdiye kadar Pâdişâh doğrudan doğruya Tevfik ve Ferit Paşalardan mâadâ kimseyi kabul etmemiş ve Ferit Paşa ile mülâkatı da hafî olmuştur. Saray’a mensup, itimâdınızı hâiz olduğunu bildiğim bir zat, Perşembe günü zât-ı şâhâne’nin pek yakınları namına bendenizi suret-i mahsusada gördü ve fikrimi sordu. Cevâben vaziyeti, saltanat, devlet ve millet lehine halledebilecek zatın, zât-ı devletleri olabileceği ve fakat şu sırada meşgûl bulunan İstanbul’a avdetiniz mümkün olamayacağına nazaran İzzet Paşa’nın mevki-i iktidara gelmesi lüzumunu açık bir lisanla söyledim. Salih Paşa, Meclis’in seddinin de muhtemel olduğunu ima ediyor. Birinci Reis Vekili Hüseyin Kâzım Bey’in de saray ve İngilizler ile Meclis namına entrika yaptığı anlaşılıyor. Berâ-yı ma’lumât ma’rûzdur.

Celâlettin Arif Bey, bugün saraya gidecek. Vaziyeti gayet sarîh bir surette zât-ı şâhâne’ye anlatacak. Muhâlifleri mevki-i iktidara getirirse Anadolu teşkilâtının sarsılması ve bu suretle şarktaki, kendileri için bi’n-netice muzır olacak prensiplerin, memleketimize gireceğini ve makam-ı hilâfetin nazar-ı İslâm’da dûçâr olacağı vaziyeti teşrih edecek ve Anadolu’dan, teşkilât-ı milliye merkezlerinden buna dair gelmiş olan bi’l-umûm telgrafları gösterecek ve bu hususa ait ayrıca tahriren bir rapor takdim eyleyecektir. Rapor birlikte yazılmıştır. Suretini bilahare takdim ederiz. (Rauf.)
2 — Bu telgraf, 6.3.336 saat 17.15 sonrada Harbiye telgrafhanesine verilmiştir.

Efendiler, Rauf Bey’in sadrazam bulmak mevzu-i bahis olurken benden bahsetmesi elbette lüzumsuz idi. Aramızda asla böyle bir şey mevzu-i bahis olmuş değildi. Ben, İstanbul Hükümeti’nin yaşayacağından esasen ümitvar değildim. Osmanlı Devleti’nin itmâm-ı hayat ettiğine ise çoktan kani idim. Osmanlı Devleti’nin, makam-ı sadaretini işgal etmek gibi zayıf ve bî-mana bir fikrin benim dimâğımda yeri olamayacağı tabii idi. Ben, güzerânı tabii olan safahat-ı inkılâbı sükûnetle takip ederken, âtinin tedbirlerinden başka bir şey düşünmüyordum.

Rauf Bey, bahsettiği Celâlettin Arif Bey’in raporu suretini de gönderdi (Vesika: 245). Kabine teşekkül ettikten sonra da şu ma’lumâtı verdi:

Mustafa Kemal Paşa Hazretlerine:

1– Kabine şu vechile teşekkül etmiştir: Sadrazam Salih Paşa, Şeyhülislâm ibka, Dahiliye ibka, Hariciye Safa Bey ibka, Harbiye ibka, Bahriye Salih Paşa vekâleten, Nafia Tevfik Bey asaleten, Maliye Tevfik Bey vekâleten, Şûrâ-yı Devlet Abdurrahman Şeref Bey vekâleten, Maarif Abdurrahman Şeref Bey asaleten, Evkaf Şeyhülislâm-ı Esbak Ömer Hulusi Efendi asaleten, Adliye Celâl Bey, Ticaret Defterhane Emini Ziya Bey.

2– Celâl Bey’in mesleğini bilmiyoruz. Bu şekil, Damat Ferit Paşa’ya zaman kazandırmak maksadıyla sarayın tertibidir. Salih Paşa, bir buhrana set çekmek suretiyle bu suretle vatana nâfi bir hizmet yaptığı itikadındadır. Bizim fikrimiz bu kabineye itimat vermemektir ve bunu grupta temîn için çalışıyoruz. Ferit Paşa tehlikesi elân mevcuttur. Ona nazaran vaziyetin temîn buyurulması maruzdur.

3 — Şâyân-ı dikkat olarak şunu da arz edelim ki, Salih Paşa’ca Meclis-i Mebusan dahilinden nâzır almaklığın adem-i imkânı anlaşıldıktan sonra, hariçten alacakları zevâtın tesbiti için grubun fikrini istimzâc edecekti. Halbuki ahîren bundan da sarf-ı nazar ederek esâmisi ma’rûz kabineyi kendiliğinden teşkil eylemiştir efendim. (Rauf.)

Trakya'da Cafer Tayyar Bey'in takip ettiği yanlış bir nokta-i nazar

Efendiler, İstanbul buhranı hakkında verdiğim izâhât epeyce uzadı. İstanbul’da zaten öteden beri mevcut ve mütezahir olan vaziyette, daha çok tecellilere şahit olacağız.

Müsaade buyurursanız, tekrar, İstanbul’a gelmek üzere, biraz da Edirne havalisindeki vaziyete atf-ı nazar edelim. Şimdiye kadar vuku bulmuş olan umumî beyânâtım sırasında vesile düştükçe Trakya’yı da teşkilât ve tasavvurâtımızdan hiçbir vakit hariç tutmadığımızı anlatmış olduğumu ümit ederim. Edirne ile münâsebât ve muhaberâtımız, memleketin her yeriyle olduğu gibi muhafaza ve idâme edilmekte idi.

Câri muhaberâtımızda şâyân-ı dikkat bazı noktaları heyet-i aliyyenize tavzîhan arz etmek muvâfık olur.

Birinci Kolordu Kumandanı Cafer Tayyar Bey, 31 Kânunuevvel 335 tarihli gayet mufassal bir raporunda, Trakya ve bilhassa Garbî Trakya’da vuku bulmakta olan Yunan teşebbüsât ve faaliyetini pek mükemmel izah ediyordu. Kendisinin bu faaliyet-i fevkalâdeye mukabil lüzumu gibi tertibât alamadığından şikâ yeti vardı.

“Kolordusunun işbu vaziyet ve âtiyen tahaddüsü muhtemel ahvâl karşısında vazifesini ifa edebilecek bir vaz’ü’l-ceyş almasına General Milne’in muvâfakat etmediğinin bi’l-muhabere anlaşıldığını” haber veriyordu (Vesika: 246).

General Milne’in, tertibât almamıza muvafakat etmeyeceğine elbette şüphe yoktu. Bu bedâheti, bi’l-muhabere tahkike, bilmem nasıl bir fikir ve muhakeme sevkiyle kalkışılmıştı?

Cafer Tayyar Bey’e, 3 Kânunusani 336’da verdiğim talimatta, gönderdiğimiz hafî talimatnameye tevfîkan müsellah müfrezeler teşkilini tekrar hatırlattım. “Vaz’ü’l-ceyş tebdili ile istihsal olunamayan fevâidin bu suretle telâfisi lâzımdır” dedim (Vesika: 247).

Harbiye Nâzırı bulunan Cemal Paşa’ya da aynı tarihte, vaziyetten bahsederek Yunanlıların Şarkî Trakya’da olsun hazırlıklarına mümânaat etmesini yazdım (Vesika: 248).

Trakya-Paşaeli Cemiyeti’nin gönderdiği raporlarda, lüzumu gibi teşkilât yapılamamakta olduğundan bahsediyorlar ve bazı rüesâ-yı memûrînden şikâyet ediyorlardı (Vesika: 249). Bu gibi memurlara evvel ve âhir, bazı ihtaratta bulunuyordum (Vesika: 250).

Şikâyetin mühimmi, Cafer Tayyar Bey’den olmaya başladı. Meselâ, buna dair okuyacağım şu mektup bir fikir verebilir zannederim.

Muhterem Paşam;

Arif Bey’in Trakyalılar hakkındaki beyânâtını tasdik ederim. Trakya Cemiyeti, kuvve-i maddiye ile teyid edilmemiştir. Maalesef, Cafer Tayyar cümlemizi aldatmış, zerre kadar teşkilât, bir tek tüfek ileteslîhat bile yapmamıştır. Cafer’i, şahsını düşünmekle itham ederim. Bulgarya ahvâlinden de tamamen bîhaber, gaflet-i mutlaka halindedir.

Son günlerde, Cafer’in fırkalarına yazdığı bir emirname, tesâdüfen elimize geçti. Yunanlıların harekâtından, efkârından bahsettikten sonra, bu hal karşısında artık Müdafaa-i Hukuk talimatı vechile millî teşkilâta başlamak lâzım ise de kumandanların bu bâbda zâbitân vasıtasıyla ahaliye yardım edip etmemek hakkında mütâlaalarını soruyor, fatebiru... Allah mesâil-i milliyede aldatanları kahretsin. Fakat veyl aldanmış olanlara.

Netice, Bulgar askeri Garbî Trakya’yı tahliye ederek gitiği, beş on memurla 150–200 jandarmadan mâadâ kuvveti bulunmadığı halde bile, kendisinden ihtilâl ve muharebe ile müdafaa-i vatan gayesini beklediğimiz Trakya bir şey yapamadı. Cafer bu vaziyette bir elem hissetti mi bilmem. Binâenaleyh, artık Topçu İhsan’ı, Baytar Rasim’i (zeki, cevvâl, mutedil, pek şâyân-ı itimat bir arkadaş) teşkilât için Trakya’ya göndereceğiz. Buradan silâh da göndereceğiz. Kör olası Cafer yalnız bunları serbest bıraksın. Gölge etmesin başka ihsan istemeyiz.

Edirne hattını, İngilizler, halis İngiliz askerleriyle teslim alıyor. Yunanlılar Hadımköy, Çorlu, Lüleburgaz’da gruppe oluyor. Bulgarya kaynaşıyor. Yunan şekaveti ziyade, halkın tazallümü karşısında Vali elini oğuşturmakta, Cafer aczini göstermekte. Trakya’nın Bolşevizme karşı tahşîdâta –ecnebi– ma’rûz olduğu Bulgarların, harekâtına hedef olması me’muldür. Orada kuvvetli bir pençe ve dimâğ lâzım. Ne Cafer, ne Vali bu işin ehli ve fedakâr değillerdir. İşte hal ve vaziyet budur. Ben bunlarla çok uğraşıyorum. Geçen gün bir şifrenizi almış, pek müteessir olmuş ve şifre ile istîzâh etmiştim. Cevap alamadım. Paşam, şahsî bir siyaset takip ettiğimi mi zannediyorsunuz. Yoksa maksadı kavramayacak, vaziyeti ihata etmeyecek humekadan olduğumu mu tahmin ediyorsunuz? Her iki hali de protesto ederim. İman ve itikadım birdir, bilâ-inhirâf yürüyorum. Yalnız başka bir şey düşünüyor ve bana söylemek istemiyorsanız ona bir şey demem. Açıkça bildirmenizi ricâ ederim. Sert ve tevbihâmiz sözlerle son derece müteessir olurum. Bu, beni mesâiden alıkoymaz. Beni muhalefete sevk etmez. Fakat arada şahsiyet meselesini pek âlâ tevlîd edebilir. Buna nazar-ı dikkatinizi celp eder ve bir hakikat tezâhür etmeden ve benim neler çektiğimi takdir etmeden, teşebbüsâtta bulunmamanız, mevkiinizden beklenen ve hiç ihmal edilemeyecek olan nezaket ve itidal icabı olduğunu, şuracıkta dermeyana müsaade buyurunuz. Arz-ı ihtiram ile temenni-i muvaffakiyet eylerim Paşam.

Efendiler, Edirne’den gelen iş’ârlardan, raporlardan, bence yanlış bir nokta-i nazar-ı siyasî takip edildiği anlaşılıyordu. Şimdi okunan mektupta da bu hatalı nokta-i nazarın tasvip edildiğine delâlet eden cümleler vardır. Bu hatalı prensibi tashih için, öteden beri vâki olan mütâlaamızı, 3 Şubat 336 tarihinde bir defa daha Cafer Tayyar Paşa’ya ve İstanbul’da Rauf Bey’e tekrar ettim.

Tekrar ettiğim mütâlaa şu idi:

Şarkî ve Garbî Trakya’nın bir vahdet-i milliye altında tasavvur ve ifadesi doğru bir siyaset değildir. Şarkî Trakya gayr-i kabil-i itiraz ve münakaşa bir surette eczâ-yı memâlikimizdendir. Garbî Trakya ise bir muâhede ile vaktiyle terk edilmiş bir kıtadır.
Olsa olsa, Şarkî Trakya, Garbî Trakya’nın halâsına çalışanların bir üssü’l-harekesi olabilir.

Şarkî ve Garbî Trakya’nın vahdetini musırran iddia etmek, Şarkî Trakya’da da bazı müddeayât serdine müntic olabilir. Bulgarların da Adalar Denizi’nde bir mahrec-i iktisadî talep etmeleri, ayrıca muhtac-ı teemmüldür. Bulgaristan dahilinde bu nokta-i nazardan sarf-ı mesâi edilmelidir (Vesika: 251).

Cafer Tayyar Paşa da memurlardan, eşrâftan, ahaliden şikâyet ediyordu. 7/8 Mart 336 tarihli bir şifresinde, “bizde ahali her işi hükümetten beklemekte, rüesâ-yı mülkiyenin vaz’-ı bî-tarafîsi yüzünden teşkilât-ı milliye matlûb-ı âli üzere taazzuv edememektedir. Vilâyet dahilinde sık sık icrâ etmekte olduğum teftişlerde bilhassa köylülerle sıkı temas ediyorum...

Fakat her köye gitmek kabil olamıyor”, “... Keyfiyetin, esaslı ve şümûllü olması cümlemizce şâyân-ı arzu olup bu da mehâzîr-i mesrûdenin ref’ine çalışılmakla kabil olacağı ma’rûzdur” diyordu (Vesika: 252).

Efendiler, Cafer Tayyar Paşa’ya, General Milne vaz’ü’l-ceyş tebdil ettirmiyor. Vali ve mutasarrıflar bî-taraf kalıyor ve her işi hükümetten bekleyen ahaliye, teşkilât-ı milliye hususunda delâlet ve pişvâlık etmiyor. Bu mahzurlar kalkmadıkça, keyfiyetin esaslı ve şümûllü olması kabil görülmüyor!

Karakol Cemiyeti İstanbul'da teşkilâtını tevsie çalışıyor

Efendiler, bi’l-münâsebe bir Karakol Cemiyeti’nden ve onun men’-i faaliyeti hususundaki teşebbüsâtımızdan bahsetmiştim. Bu Cemiyetin, hâlâ İstanbul’da, tevsi-i teşkilâta çalıştığı anlaşılıyordu. Tekrar şöyle bir ikazda bulunmak icap etti:

İstanbul’da mevcut teşkilâtımızın, maksadı temîne gayr-i kâfi olduğu anlaşılmaktadır. Muhtelif zamanlarda ve bilhassa bugünlerde Ankara’ya gelen vâkıf-ı ahvâl bazı zevâtın verdiği ma’lumâta nazaran, bundaki adem-i muvaffakiyetin sebebi, Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti teşkilâtı namı altında Karakol Nizamnamesi’nin tatbikine çalışılmakta olduğu anlaşılmıştır.

Karakol Nizamnamesi, birçoklarını teşkilâta temas etmekten tedhîş eylemiştir. Bu sebeple Müdafaa-i Hukuk Teşkilât Nizamnamesi esasına göre teşkilâtı taazzuv ettirmek, İstanbul için bilhassa kâfidir. Zira İstanbul’da esas kuvveti, fikir cereyânlarını tevhîdde aramalıdır. İstanbul’da fiilî harekât ve hususî teşebbüsât için dahi yapılacak müsellah teşkilâtta Müdafaa-i Hukuk Nizamnamesi lâhikasının tatbiki kâfidir. İstanbul heyet-i merkeziyesi ve aksâm-ı tâbiasındaki heyet-i idârelerin meydana çıkmasında mahzur tasavvur ediliyorsa, bu heyetleri teşkil edecek olan zevât, şahıslarını hafî tutâbilirler. Bu esas dairesinde yapılmış ve yapılacak olan teşkilâtın ve heyet-i merkeziye ile heyet-i idâreleri teşkil eden zevât isimlerinin, emin vasıta ile irsâline lütuf ve himmet-i âlileri bilhassa istirham olunur efendim.$kitap$, 1807) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 34, $kitap$İstanbul'daki Kuvâ-yı Milliye rüesâsının tevkifi hakkında Londra'dan gelen emir$kitap$, $kitap$Şimdi arzu buyurursanız, tekrar İstanbul’a avdet edelim 11 Mart 336 tarihli bir telgrafta Rauf Bey şu ma’lumâtı veriyordu: 10 Mart 336 günü zevâlden sonra, İtilâf mümessilleri ictimâ etmişler. Londra’dan gelen ve İstanbul’daki Kuvâ-yı Milliye rüesâsının tevkifi emrini hâvi olan bir meseleyi tezekkür etmişler ve emri infaza karar vermişler. Bu ma’lumât, şâyân-ı itimat bir zata mevsûk menbadan mahremâne ihbar edilmiş ve bu gibi zevâtın bir an evvel Dersaadet’ten uzaklaşmaları lüzumu bildirilmiş. Bu hususu, muhtelif ihtimâlâta göre muhakeme ettikten sonra, işin sonuna kadar İstanbul’da kalarak vazife-i namusu ifaya karar vermişler. Sadrazam Salih Paşa, bu vaziyete bilerek sebep olmakta imiş. Onun için Kabine’yi ıskata çalışacaklarmış. Muvaffak da olacaklarına emin imişler (Vesika: 253).

Rauf Bey’in bu telgrafını, aynı tarihte takip eden kısa bir telgrafında, “son ma’rûzâtımıza ve Kabine vaziyetleri hakkında bir gûnâ mütâlaatınıza dest-res olamadığımızdan, adem-i vusûlünden ve sıhhatinizden bi-hakkın endişedeyim. Cevâbınıza muntazırız” denilmekte idi.

Rauf Bey’e ve berâ-yı ma’lumât On Beşinci ve Üçüncü Kolordulara 11 Mart tarihinde şu ma’lumâtı vermiştim:

Dün akşam, yani 10/11 Mart 336 Ankara’da, Fransız Mümessili Yüzbaşı Boizeau’nun tercümanı olup bize öteden beri ihbârât-ı mahremânede bulunan bir zat Ankara’da İngiliz Mümessili Withall’un aldığı bir telgrafname üzerine bütün ahmâl ve eskâli ve maiyetiyle birlikte bugün Ankara’yı terk ederek İstanbul’a hareket eyleyeceğini ve bu trenden sonra şimendifer münakalâtının İngilizlerce tatil edileceğini ihbar etti. Mûmâileyh Withall, fi’l-hakika bugün ihbara mutabık olarak hareket etti. Binâenaleyh, tren münakalâtının da münkatı’ olması kaviyen me’muldür. Keyfiyetin, İtilâf Devletleri’nce İstanbul’da alınan tedâbîr ile alâkadar bulunduğunda şüphe yoktur.

Rauf Bey’in son iş’ârına da şu cevâbı vermiştim:

Kabine’ye adem-i itimat reyi vermek suretiyle taarruzun tarafınızdan yapılması o kadar kuvvetli bir sebebe istinâd ettirilemiyecektir. Grubun, derece-i tesanüd ve tecellüdüne ve vahdetli hareketteki azm-i kat’îsine dair sarîh bir fikir ve kanaat hâsıl etmedikçe, Salih Paşa’nın grup heyet-i idâresiyle müzakere etmeksizin hareket etmesini, bir meşrûtiyet meselesi yapmak hususundaki karar hakkında hiçbir mütâlaa dermeyan edemem. İngilizlerin tevkif kararına karşı Meclis’in cesurâne nihayete kadar vazifesine devamı pek nâfi ve parlaktır. Ancak zât-ı âlinizle beraber vücutları teşebbüsât ve harekât-ı âtiyemiz için elzem olan arkadaşların neticede, bize iltihakları esbâbı behemehâl müemmen olmak şarttır. Aksi takdirde, grubun vahdet ve azim dairesinde hareketini tanzim edebilecek zevâtın şimdiden tavzîfi ile sizlerin hemen buraya gelmeleri elzemdir. Buraya gelecek zevât meyânında memleketi temsil evsâfını hâiz olanlarla icabında hükümet teşkil ve idâre liyakatindekilerin bulunması mühimdir.

İtilâf Devletleri’nin muamele-i zecriye tatbik edeceklerine şüphe yoktur... ilh.

Mustafa Kemal (Vesika: 254).

Efendiler, Rauf Bey’i ve diğer zevâtı tam zamanında davet etmiş olduğumuz, vakayi ile hem de üç-dört gün geçmeden sâbit oldu. Fakat maa’t-teessüf bu davetimiz, lâyık olduğu ehemmiyet ve ciddiyetle nazar-ı dikkate alınmak mazhariyetine nâil olamadı. Rauf Bey, Vasıf Bey gibi zevât en nihayet kemâl-i mutavaatla Malta’ya gittiler. Bu cihet malûmunuzdur.

Son dakikaya kadar Anadolu’ya geçmek ve Ankara’ya gelmek fırsat ve tedâbîrinin bazı arkadaşlar tarafından tehiye ve temîn olunduğu bana hikâye edilmiştir. Eğer böyle idiyse, bu zevâtın Ankara’ya gelmeye muvafakat etmeyip İngilizlere teslim olmayı ve Malta’ya gitmeyi tercih eylemelerindeki sebep ve mazeret, cidden tetkike şâyân görülür. Fi’l-hakika, Türkiye vaziyetinin ve akıbetinin meşkûk, muzlim, mühlik görüldüğü faraziyesine nazaran bu karanlık tehlike içine atılanların mahûf ve müthiş bir akıbetle karşılaşmaları vehmi, taht-ı tesirinde en nihayet herhangi bir zindanda bir müddet kalmak üzere düşmana arz-ı teslimiyeti müreccah görebilecekleri istib’âd olunamaz. Maahaza, ben burada böyle ağır bir muhakeme yürütmekten ictinâb ederim. Bu mütâlaaya binâendir ki bu zevâtı Malta zindanlarından kurtarmak için her fırsattan istifade ederek mümkün olan teşebbüsâtta bulunmaktan geri durmadım.

İstanbul'un işgali

Efendiler, İstanbul’da Onuncu Fırka Kumandanı’ndan Ankara’da Yirminci Kolordu Kumandanlığı’na 9 Mart 336 tarih ve 465 numaralı şifre olarak 14 Mart 336 günü bir tahrîrât geldi. Mahlûlü şu idi:

Mustafa Kemal Paşa Hazretlerine: İngilizler tarafından Türk Ocağı binasının işgali üzerine Millî Talim ve Terbiye binasına nakleden Ocak’ın bu yeni işgal ettiği bina, dün zevâlde İngilizler tarafından tekrar işgal edilmiştir efendim. 9 Mart 336 (Hâdi.)

Efendiler, 336 senesi Mart’ının 16. günü öğlenden evvel saat onda, makine başında şöyle bir telgraf verildi:

Bu sabah, Şehzadebaşı’ndaki Muzika Karakolu’nu İngilizler basıp, oradaki askerlerle İngilizler müsaademe ederek, neticede şimdi İstanbul’u işgal altına alıyorlar. Berâ-yı ma’lumât ma’rûzdur.

Ben, bu telgrafın altına kurşun kalemiyle “serian kolordulara benim imzamla M. Kemal” işaretini koyduktan sonra bu telgrafı verenden istîzâhata başladım. Manastırlı Hamdi Efendi mütemâdiyen ma’lumât vermeye devam etti.

Bizim en emniyetli bir arkadaşımız var ki yalnız o değil, herkes, yani gelen söylüyor. Şimdi de Harbiye’nin işgalini haber aldık. Hatta Beyoğlu Telgrafhanesi’nin önünde İngiliz askeri olduğunu fakat Telgrafhane’yi işgal edip etmeyeceği mechûldür.

Bu esnada efendiler; Harbiye telgrafhanesinden, memur Ali ma’lumât vermeye başladı:

Sabah İngilizler basarak altı kişi şehit ve on beş kadar da mecruh oldu. Şimdi, İngiliz askerleri dolaşıyor. Şimdi, işte, İngiliz askerleri Nezaret’e giriyorlar. İşte içeri giriyorlar. Nizamiye kapısına. Teli kes! İngilizler buradadır.

Tekrar Manastırlı Hamdi Efendi bizi buldu.

Paşa Hazretleri.

Harbiye telgrafhanesini de İngiliz bahriye askeri işgal edip teli kat’ettiği gibi bir taraftan Tophane’yi işgal ediyorlar. Bir taraftan zırhlılardan asker ihraç olunuyor. Vaziyet vahamet kesbediyor efendim. Sabahki müsaademede 6 şehit, 15 mecruhumuz vardır Paşa Hazretleri. Emr-i devletlerine muntazırım. 16 Mart 336.

Hamdi Efendi devam etti:

Sabahki, bizim asker uykuda iken, İngiliz bahriye efrâdı karakola gelip işgal etmekte iken, askerimiz uykudan şaşkın kalkınca müsaademeye başlanılıyor. Neticede bizden altı şehit, on beş mecruh olup bunun üzerine zaten mel’anetlerini tasavvur etmiş ki hemen zırhlıları rıhtıma yanaştırıp Beyoğlu cihetini ve Tophane’yi işgal edip bir taraftan Harbiye Nezareti’ni işgal etmişler, hatta şimdi ne Tophane ve ne de Harbiye telgrafhanesini bulmak kabil olmuyor. Şimdi de haber almış olduğuma nazaran Derince’ye kadar tevessü ediyormuş efendim.

İşte Beyoğlu telgrafhanesi de yok. Orasını da işgal ettiler galiba. Allah muhafaza buyursun. Burasını işgal etmesinler. İşte Beyoğlu telgraf memurları, müdürleri geldiler. Kovmuşlar.

Bir saate kadar burası da işgal olunacaktır. Şimdi haber aldım efendim.

Hayati Bey merhum, benim ilk haber telgrafı üzerine yaptığım işaret vechile verilen ma’lumâtı hulâsa etmiş. Rumeli ve Anadolu’daki bi’l-cümle kumandanlar adresine keşîde ettiriyordu. Bir an evvel İstanbul üzerinden Edirne’ye keşîde ettirilmesini söylemiştim (Vesika: 255). Hamdi Efendi:

Emr-i samileri infaz olunuyor. Edirne’ye yazıyorum ve hep merkezleri hazır ettirdik.

Hamdi Efendi’den:

Mebusan için bir haber aldınız mı? Mebusan telgrafhanesi muhabere ediyor mu?

diye sordum.

Hamdi Efendi:

Evet yapıyor. 14. Kolordu Kumandanı hazır, Paşa istiyordu verelim mi?

Efendiler, bundan sonra artık Hamdi Efendi’nin sözünü işitemedik, İstanbul merkezinin de işgal edilmiş olduğuna hükmettik.

Manastırlı Hamdi Efendi

Bu hamiyetli ve cesur Manastırlı Hamdi Efendi olmasaydı, İstanbul felâketinden kim bilir haber almak için ne kadar intizârlar içinde kalacaktık. İstanbul’da bulunan nâzır, mebus, kumandan, teşkilâtımız mensupları içinden bir zat çıkıp vaktiyle bize haber vermeyi düşünememiş olduğu anlaşılıyor. Demek ki cümlesini heyecan ve halecân kaplamıştı. Bir ucu Ankara’da bulunan tel’în İstanbul’da bulunan ucuna yanaşamayacak kadar şaşkın bir hale gelmiş olduklarına bilmem ki hükmetmek câiz olur mu? Telgraf Memuru Hamdi Efendi bi’l-âhire bizzat Ankara’ya gelerek karargâhımız telgraf memurluğunu ifa etmiştir. Kendisine borçlu olduğum teşekkürü burada alenen ifade etmeyi millî ve vatanî vazifelerimden addederim.

Efendiler, bu vaziyet üzerine her şeyden evvel vukuu melhûz bir fenalığın önüne geçmek için şu emri verdim:

Bugünkü vaziyete nazaran, milletimiz cihan-ı medeniyetin hissiyât-ı insaniyetkârâne ile mütehassis vicdanlarından ve bütün âlem-i İslâm’ın müşâreket-i ruhiyesinden emin olmakla beraber, bir müddet için dost olsun, düşman olsun bütün resmî âlem-i haricî ile muvakkaten temas edemeyecektir.

Bugünler zarfında vatanımızda yaşâyân Hıristiyan ahali hakkında göstereceğimiz muamele-i insaniyetkârânenin kıymeti pek büyük olduğu gibi hiçbir hükümet-i ecnebiyenin fiilî veya zâhirî himayesini görmeyen Hıristiyan ahalinin kemâl-i huzur ve sükûnetle imrâr-ı hayat eylemeleri, ırkımızın fıtraten mütehalli olduğu kabiliyet-i medeniyeye en kat’î bir bürhan teşkil eyleyecektir. Menâfi-i vataniyeye mugayir faaliyetleri meşhûd olanlar ve huzur ve asayiş-i memleketi ihlâl eyleyenler hakkında, din ve milliyet mensubiyetine bakılmayarak, ahkâm-ı kanuniyenin seyyanen ve şiddetle tatbiki ve hükûmât-ı mahalliyeye itaat ve vezâif-i tabiiyeti ifada kusur etmeyenler hakkında da refet ve şefkatle muamele edilmesini, ehemmiyet-i mahsusa ile arz ve bu hususâtın tekmil alâkadarlara sür’atle tebliğini ve bütün efrâd-ı millete vesâit-i münasibe ile ta’mîmini ricâ ederiz efendim.

İtilâf Kuvvetlerinin telgrafla memlekete yapmak istedikleri tebliğ-i resmî

Efendiler, Kuvâ-yı İtilâfiye İstanbul telgraf merkezini işgal ettikten sonra memlekete telgrafla bir tebliğ-i resmî yapmak istediler. Tarafımızdan vuku bulan ikaz ve ihtar üzerine –bazı merkezler müstesna– bu tebliğ-i resmî alınmadı. Alanlar ve cevap verenlerden belli başlıları şunlardır: İzmit Mutasarrıfı Suat Bey (Vesika: 256), Konya Valisi Suphi Bey (Vesika: 257).

Tebliğ-i Resmî

Beş buçuk sene evvel Memâlik-i Osmaniye’nin mukadderâ tını her nasılsa elde etmiş olan İttihat ve Terakki Cemiyeti’nin rüesâsı, Alman telkinatına kapılarak Devlet ve Millet-i Osmaniye’yi Harb-i Umumî’ye iştirak ettirdiler. Bu haksız ve meş’ûm siyasetin neticesi malûmdur. Devlet ve millet-i Osmaniye bin türlü felâket geçirdikten sonra öyle bir mağlûbiyete dûçâr oldu ki İttihat ve Terakki Cemiyeti’nin rüesâsı bile bir mütarekename akdederek firâr etmekten başka bir çare bulamadılar. Mütarekenamenin akdini müteakib, Düvel-i İtilâfiyeye bir vazife terettüb etti. İşbu vazife eski memâlik-i Osmaniye’nin bütün ahalisinin bilâ-tefrîk-i cins ü mezhep saadet-i müstakbelelerini, inkişaflarını, hayat-ı ictimâiye ve iktisadiyelerini temîn edecek bir sulhün temellerini atmaktan ibaret idi. Sulh Konferansı, bu vazifenin ifası ile meşgûl iken firâri İttihat ve Terakki erkânının mürevvic-i efkârı bulunan bazı eşhâs, teşkilât-ı milliye nâm-ı müstearı altında bir tertip teşkil ederek ve Pâdişâh ile hükümet-i merkeziyenin evâmirini hiç addetmekle harbin netâyic-i elîmesinden büsbütün tükenmiş olan ahaliyi askerlik için toplamak, anâsır-ı muhtelife meyânında nifak çıkarmak, iane-i milliye bahanesiyle ahaliyi soymak gibi ef’âle cür’et ettiler ve bu vechile sulh değil, adeta yeni bir muharebe devrini açmaya teşebbüs eylediler. Bu teşvikat ve tahrikâta rağmen Sulh Konferansı vazifesine devam etti ve nihayet İstanbul’un Türk idâresinde kalmasına karar vermiştir. İşbu karar kulûb-i Osmaniye’yi müsterih edecektir. Ancak, bu kararlarını Bâbıâli’ye tebliğ ettikleri zaman, icrasının ne gibi şerâite tâbi olduğunu da ihtar eylediler. İşbu şerâit, vilâyât-ı Osmaniye’de bulunan Hıristiyanların hayatlarını tehlikeye ma’rûz bırakmamak ve elyevm Düvel-i İtilâfiye ile müttefiklerinin kuvâ-yı askeriyeleri aleyhinde mütemâdiyen vuku bulmakta olan hücumlara hitam vermekten ibaret idi. Hükümet-i merkeziye bu ihtara karşı, bir dereceye kadar hüsn-i niyet göstermiş ise de, Teşkilât-ı Milliye nâm-ı müstearı altında hareket eden eşhâs, maa’t-teessüf teşvikat ve tahrikâtlarından vazgeçmek istemediler. Bilakis, hükümeti kendi hareketlerine iştirak ettirmeye teşebbüs eylediler. Herkesin kemâl-i heves ile beklediği sulh için büyük bir tehlike teşkil eden bu vaziyete karşı, Düvel-i İtilâfiye, yakında taht-ı karara alınacak ahkâm-ı sulhiyenin tatbikini temîn edebilmek üzere, tedâbîr-i lâzimeyi teemmül etmeye mecbur oldular. Bunun için, bir tek çare buldular. Bu da, İstanbul’u muvakkaten işgal etmek idi. İşbu karar, bugün mevki-i icraya vaz’edildiğinden, efkâr-ı umumiyeyi berâ-yı tenvîr nikatı âtiye tasrih olunur:

1– İşgal muvakkattir. 2– Düvel-i İtilâfiye’nin niyeti, makam-ı saltanatın nüfûzunu kırmak değil, bilakis, idâre-i Osmaniye’de kalacak memâlikte o nüfûzu takviye ve tahkim etmektir. 3– Düvel-i İtilâfiye’nin niyeti, yine Türkleri Dersaadet’ten mahrum etmemektedir. Fakat maazallahü tealâ taşrada iğtişaş-ı umumî veya katliâm gibi vukuât zuhûr ederse, bu kararın ta’dîli muhtemeldir. 4– Bu nazik zamanda, Müslim olsun, gayr-i Müslim olsun herkesin vazifesi, kendi işine gücüne bakmak, asayişin temînine hizmet etmek, Devlet-i Osmaniye’nin enkazından yeni bir Türkiye’nin ihdâsı için son bir ümidi cinnetleriyle mahvetmek isteyenlerin iğfâlâtına kapılmamak ve hâlen makarr-ı saltanat kalan İstanbul’dan ita olunacak evâmire itaat etmektir.

Bâlâda zikrolunan teşvikata iştirak eden eşhâsın bazıları, Dersaadet’te derdest olunarak, onlar tabii kendi ef’âlinden ve bi’l-âhire o ef’âlin neticesi olarak vukuu melhuz ahvâlden mes’ûl tutulacaktır.

Bu tebliğ münasebetiyle derhal şu ta’mîmi yaptım:

İstanbul’un, İtilâf Devletleri tarafından bi’l-müsaademe cebren işgali tahakkuk etmiştir. Bu su-i kastten bi’l-istifade birçok makasid-i hıyanetkârâne sahiplerinin milleti iğfale teşebbüsleri muhtemeldir. Nitekim tebligat-ı resmiye şeklinde imzasız bazı beyannamelerin neşredilmek istenildiğine kesb-i ıttılâ ediyoruz. Yanlış harekâta mahal kalmamak ve hakayık-ı ahvâle mugayir heyecanlar tevlîdine meydan verilmemek üzere bu gibi işâata kat’iyen atf-ı ehemmiyet edilmemesi lâzımdır. Vaziyet-i hakikiyeyi takip eden Anadolu ve Rumeli Müdafaa-i Hukuk Cemiyeti, milleti tenvîr edecektir.

Ecnebi devletlere yaptığım protesto

Efendiler, aynı günde muhtelif vesâitle şu protestoyu gönderdim:

İstanbul’da İngiliz, Fransız, İtalya Mümessil-i Siyasîlerine, Amerika Mümessil-i Siyasîsine, bi’l-umûm bî-taraf Devletler Hariciye Nezaretlerine ve Fransa, İngiltere, İtalya Meclis-i Mebusanlarına verdirilmek üzere Antalya’da İtalyan Mümessilliği’ne

İstanbul’da bi’l-umûm devâir-i resmiye, istiklâl-i millîmizi temsil eden Meclis-i Mebusan dahi dahil olmak üzere, Mütelifîn kuvâ-yı askeriyesi tarafından, resmen ve cebren işgal edilmiş ve âmâl-i milliye dairesinde hareket eden birçok vatanperver eşhâsın tevkifine de teşebbüs olunmuştur. Millet-i Osmaniye’nin hâkimiyet ve hürriyet-i siyasiyesine havale edilen bu son darbe, hayat ve mevcudiyetini ne pahasına olursa olsun müdafaa etmeye azmetmiş olan biz Osmanlılardan ziyade, yirminci asr-ı medeniyet ve insaniyetin mukaddes addettiği bütün esâsâta, hürriyet, milliyet, vatan hissiyâtı gibi bugünün cemiyât-ı beşeriyesine esas olan bütün umdelere ve bu umdeleri vücuda getiren vicdan-ı umumî-i beşere râcidir.

Biz, hukukumuzu ve istiklâlimizi müdafaa için giriştiğimiz mücahedenin kudsiyetine kail ve hiçbir kuvvetin bir milleti yaşamak hakkından mahrum edemeyeceğine kaniiz. Tarihin bugüne kadar kaydetmediği bir su-i kast teşkil eden ve Wilson prensiplerine müstenid bir mütarekenin milleti esbâb-ı müdafaasından tecrit etmiş olmasından mütevellid bir hileye de mübteni bulunmak hasebiyle ait oldukları milletlerin şeref ve haysiyetiyle dahi kabil-i imtizaç olmayan bu hareketin takdir-i mahiyetini resmî Avrupa ve Amerika’sının değil, ilm ü irfan ve medeniyet Avrupa ve Amerika’sının vicdanına tevdî ile iktifâ ve bu hadiseden tevellüd edecek mes’ûliyet-i azîme-i tarihiyeye son defa bir daha nazar-ı dikkat-i umumîyi celp ederiz. Davamızın meşrû’iyet ve kudsiyeti, bu müşkil zamanlarda Cenâb-ı Hak’tan sonra en büyük zahîrimizdir.

Aynı günün gecesi bu talimatı ta’mîmen tebliğ ettim:

İstanbul’un ve makamât-ı resmiyenin, hususiyle Meclis-i Mebusan’ın, İtilâf Devletleri tarafından ve cebren işgal edilmiş olmasından ve bu hareketin, mütareke ile milleti silâhından tecrit ettikten sonra vukua getirilmesinden bahis ile İtilâf Devletleri Mümessillerine ve bi’l-umûm bî-taraf devletler Hariciye Nezaretleri’yle İtilâf Devletleri’nin Meclis-i Mebusan riyâsetlerine protesto telgrafları çekilmek üzere mitingler akdi muktezi görülmektedir. Protesto telgraflarında bilhassa tecavüz-i vâkiin, Osmanlı hâkimiyetinden ziyade, yirmi asırlık bir medeniyet ve insaniyetin mevlûdu olan hürriyet, milliyet ve vatanperverlik esâsâtına bir darbe teşkil edeceği ve millet-i Osmaniye’nin müdafaa-i beka ve istiklâl hususundaki azim ve imanına, bu hadisenin hiçbir tesir vücuda getiremeveceği, yalnız medeni milletlerin bu tecavüzü kabul etmekle, azîm bir mes’ûliyet-i tarihiye altına girmiş olacakları tasrih edilmelidir, bî-taraf devletler Hariciye Nezaretleriyle Meclis-i Mebusan Riyâsetlerine keşîde edilecek telgraflar, İstanbul’da ait oldukları makamâta verilmekle beraber Antalya’da İtalyan mümessilinin vesâtetiyle de verilmelidir. Protesto telgraflarının birer suretinin de buraya irsal buyurulmasını ricâ ederiz.

Hadise-i ahîre münasebetiyle her tarafta yapılan mitingler neticesinde çekilecek protesto telgraflarının birer suretlerinin ile İtilâf Devletleri’nin hâl-i in’ikadda bulunan Meclis-i Mebusanları riyâsetine ve bî-taraf devletlerin de Hariciye Nezaretlerine tebliğ edilmesini faydalı addediyoruz. Antalya’daki İtalyan Mümessili’nin bu husustaki muâvenetini temîn etmenizi ricâ ederiz.

Millete neşrettiğim beyanname

Efendiler, aynı günde millete şu beyannameyi neşrettim:

İtilâf Devletleri’nin şimdiye kadar memleketimizi taksime yol bulmak için tevessül ettikleri muhtelif tedâbîr malûmdur. Evvelâ; Ferit Paşa ile bi’l-itilâf milleti müdafaasız bir halde ecnebi idâresine esir etmek ve memleketin muhtelif aksâm-ı mühimmesini galip devletler müstemlekâtına ilâve eylemek düşünülmüştü. Kuvâ-yı Milliye’nin müzaheret-i umumiye-i milliye ile müdafaa-i istiklâl hususunda gösterdiği azim ve metânet, bu tasavvuru alt üst etti. Saniyen; Kuvâ-yı Milliye’yi iğfal ve onun müsaadesiyle şarkta bir rüchân siyaseti takip etmek için Heyet-i Temsiliye’ye mürâcaat edildi. Heyet, milletin istiklâlini ve mülkün tamamiyetini temîn etmedikçe ve hususiyle işgal sahalarının tahliyesine teşebbüs olunmadıkça, hiçbir nev’î müzakereye yanaşmadı. Salisen: Kuvâ-yı Milliye ile tevhîd-i harekât eden hükümetlerin icrââtına müdahale etmek suretiyle vahdet-i milliyeyi sarsmak ve hainâne muhalefetleri teşvik ve tezyîd-i cür’ete sevk eylemek tarîki takip olundu. Vahdet-i milliyenin teşkil ettiği metânet ve tesanüd karşısında bu savletler de eridi. Rabian; mukadderât-ı memleket hakkında endişe-âver kararlar verildiğinden bahsolunmak suretiyle efkâr-ı umumiyenin tazyikine başlandı. Müdafaa-i namus ve memleket uğrunda her fedakârlığı göze almış olan millet-i Osmaniye’nin azim ve irâdesi önünde, bu tehdidât dahi faide vermedi. Nihayet bugün İstanbul’u cebren işgal etmek suretiyle Devlet-i Osmaniye’nin yedi yüz senelik hayat ve hâkimiyetine hitam verildi. Yani, bugün Türk milleti, kabiliyet-i medeniyesinin, hakk-ı hayat ve istiklâlinin ve bütün istikbâlinin müdafaasına davet edildi. Cihan-ı insaniyetin enzâr-ı istihsanı ve âlem-i İslâm’ın âmâl-i istihlâsı, makam-ı hilâfetin tesirât-ı ecnebiyeden tahlîsine ve istiklâl-i millînin mazi-i şevketimize lâyık bir iman ile müdafaa ve temînine mütevakkıftır. Giriştiğimiz istiklâl ve vatan mücahedesinde Cenâbı Hakk’ın avn ü inayeti bizimledir.

Efendiler, aynı zamanda bütün âlem-i İslâm’a da tevcîh-i hitap edilerek tecavüz-i vâki bir beyannamede tafsil ve vesâit-i muhtelife ile ilân edildi.

Efendiler, hadise hakkında fazla ma’lumâta intizâr etmeksizin, telgrafçı Manastırlı Hamdi Efendi’nin verdiği ma’lumâttan ve bu ma’lumâtı teyid eden, kuvve-i işgaliye namına olan tebliğ muhteviyâtından, vaziyetin mahiyetini anlayarak lüzumlu ve müstacel gördüğüm tedbirleri, izah olunduğu vechile hemen işgal günü ittihâz ve tatbik ettim. İstanbul’un suret-i işgali ve tevkifat icrası hakkında muhtelif menbalardan mütebâyin ve mübâlâğalı surette ma’lumât gelmeye başladı. Biz de muhtelif vesâitle tahkikat icrasına devam ettik. İfa-yı vazife-i teşriiyeye imkân göremeyerek dağılan mebusların ve bazı zevâtın İstanbul’dan firâr ederek Ankara’ya teveccüh ettikleri anlaşıldı. Seyahatlerini teshîl için güzergâhlarında icap edenlere iktiza eden emirleri verdim.

Efendiler, 16 Mart’ta İstanbul’un işgali tahakkuk eder etmez ittihâz ettiğim tedâbîr meyânında daha birtakım tedbirler vardır ki onları Büyük Millet Meclisi’nin ilk küşâdında beyan etmiş olduğum için, burada tekrar tafsil etmedim Meselâ, Eskişehir ve Afyonkarahisarı’ndaki ecnebi kıtaatının silâhtan tecridi veya teb’îdi ve Geyve, Ulukışla civarlarında şimendifer hatlarının tahribi ve Anadolu’da bulunan ecnebi zâbitânının tevkifi ve sâire gibi tedâbîre ait tafsilâtı, Büyük Millet Meclisi’nin ilk zabıtnamesinde mütâlaa buyurmuşsunuzdur. Bu tedâbîr meyânında en mühimmini salâhiyet-i fevkalâdeyi hâiz bir meclisin Ankara’da ictimâını temîn husundaki vazife-i milliye ve vataniyemize ait karar ve bu kararın tatbiki teşkil eder.$kitap$, 1874) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 35, $kitap$Salâhiyet-i fevkalâdeyi hâiz bir meclisin Ankara'da ictimâı kararı$kitap$, $kitap$Efendiler, 16 Mart’ta İstanbul’un işgali tahakkuk eder etmez ittihâz ettiğim tedâbîr meyânında daha birtakım tedbirler vardır ki onları Büyük Millet Meclisi’nin ilk küşâdında beyan etmiş olduğum için, burada tekrar tafsil etmedim Meselâ, Eskişehir ve Afyonkarahisarı’ndaki ecnebi kıtaatının silâhtan tecridi veya teb’îdi ve Geyve, Ulukışla civarlarında şimendifer hatlarının tahribi ve Anadolu’da bulunan ecnebi zâbitânının tevkifi ve sâire gibi tedâbîre ait tafsilâtı, Büyük Millet Meclisi’nin ilk zabıtnamesinde mütâlaa buyurmuşsunuzdur. Bu tedâbîr meyânında en mühimmini salâhiyet-i fevkalâdeyi hâiz bir meclisin Ankara’da ictimâını temîn husundaki vazife-i milliye ve vataniyemize ait karar ve bu kararın tatbiki teşkil eder.

Efendiler, bu husustaki kararımızı ve bu kararın suret-i tatbikini gösteren bir tebliği 19 Mart 336’da yani İstanbul işgalinden üç gün sonra ta’mîm ettim.

Efendiler, bu mesele hakkında iki gün kadar kumandanlarla makine başında müdâvele-i efkâr ederek mütâlaalarını aldım. Ben ilk yazdığım müsveddede “meclis-i müessisân” tâbirini kullanmıştım. Maksadım da toplanacak meclisin “rejim”i değiştirmek salâhiyetiyle ilk anda mücehhez bulunmasını temîn etmek idi. Fakat bu tâbirin kullanılmasındaki maksadı lüzumu gibi izah edemediğim için veyahut izah etmek istemediğim için halkın ünsiyet etmediği bir tâbirdir diye, Erzurum ve Sivas’tan ikaz edildim. Bunun üzerine “salâhiyet-i fevkalâdeye mâlik bir meclis” tâbirini kullanmakla iktifâ ettim.

Merkez-i devletin dahi Düvel-i İtilâfiye tarafından resmen işgali, kuvve-i teşriiye ve adliye ve icraiyeden ibaret olan kuvâ-yı milliye-i devleti muhtel etmiş ve bu vaziyet karşısında ifa-yı vazifeye imkân göremediğini hükümete resmen tebliğ ederek Meclis-i Mebusan dağılmıştır. Şu halde, makarr-ı devletin masûniyetini, milletin istiklâlini ve devletin tahlîsini temîn edecek tedâbîri teemmül ve tatbik etmek üzere millet tarafından, salâhiyet-i fevkalâdeyi hâiz bir meclisin, Ankara’da ictimâa daveti ve dağılmış olan mebusandan Ankara’ya gelebileceklerin dahi bu meclise iştirak ettirilmesi zarurî görülmüştür. Binâenaleyh, zirde derc edilen talimat mûcibince, intihâbatın icrası, hamiyet ve reviyet-i vatanperverânelerinden muntazardır:

1– Ankara’da, salâhiyet-i fevkalâdeye mâlik bir meclis, umûr-ı milleti tedvîr ve murakabe etmek üzere ictimâ edecektir.

2– Bu meclise aza olarak intihap olunacak zevât, mebusan hakkındaki şerâit-i kanuniyeye tâbidir.

3– Intihâbatta livalar esas ittihâz edilecektir.

4– Her livadan, beş aza intihap olunacaktır.

5– Her liva, kazalarından celp edeceği müntehib-i sanilerinden ve merkez-i liva müntehib-i sanilerinden ve liva idâre ve belediye meclisleriyle liva Müdafaa-i Hukuk Heyet-i İdarelerinden ve vilâyetlerde merkez-i vilâyet heyet-i merkeziyelerinden ve vilâyet idâre meclisiyle merkez-i vilâyet belediye meclisinden ve merkez-i vilâyet ile merkez kazası ve merkeze merbût kaza müntehib-i sanilerinden mürekkeb bir meclis tarafından aynı günde ve aynı celsede icrâ edilecektir.

6– Bu meclis azalığına, her fırka, zümre ve cemiyet tarafından namzet gösterilmesi câiz olduğu gibi her ferdin de bu mücahede-i mukaddeseye fiilen iştiraki için müstakilen namzetliğini istediği mahalde ilâna hakkı vardır.

7– Intihâbata, her mahallin en büyük mülkiye memuru riyâset edecek ve selâmet-i intihaptan mes’ûl olacaktır.

8– İntihap, rey-i hafî ve ekseriyet-i mutlaka ile icrâ ve tasnîf-i ârâ, meclisin içlerinden intihap edeceği iki zat tarafından fakat huzur-ı mecliste ifa edilecektir.

9– İntihap neticesinde, bi’l-umûm azanın imza veya zat mühürlerini muhtevi üç nüsha mazbata tanzim olunacak, bir nüshası mahallinde alıkonularak diğer iki nüshasının biri intihap olunan zata tevdî ve diğeri meclise irsal olunacaktır.

10– Azaların alacakları tahsisat, bi’l-âhire meclisçe takarrür ettirilecektir. Ancak azîmet harcırahları intihap meclislerinin masârif-i zaruriye hesabıyla takdir edeceği miktar üzerinden, mahalleri hükümetlerince temîn olunacaktır.

11– Intihâbat, nihayet on beş gün zarfında ekseriyetle Ankara’da ictimâı temîn edebilmek üzere itmâm olunarak azalar tahrik ve netice, azanın isimleriyle birlikte derhal iş’âr edilecektir.

12– Telgrafın saat-i vusûlü bildirilecektir.

Haşiye: Kolordu Kumandanlarına, vilâyâta, müstakil livalara tebliğ olunmuştur.

Efendiler, bir hafta zarfında muhtelif istikametlerde Ankara’ya gelmekte olan mebuslarla, telgraf muhhaberâtıyla bizzat temasa gelindi. Kendilerine elemlerinin ta’dîline, kuvve-i maneviyelerinin tarsînine medâr olacak ma’lumât verildi. İstanbul’da nokta-i nazarımızı takip edecek kimse kalmamıştı. Aylarca ve muhtelif tarz ve suretlerle vuku bulan ikazlarımıza rağmen bizim dediğimiz tarzda teşkilât yapmayıp, Karakol Cemiyeti’nin vücut bulmasına çalışanların başları, Malta’ya gitmiş ve İstanbul’da, efrâdının hayat ve faaliyetlerinden eser kalmamıştı. Orada yeniden teşkilât yapmak için çok zahmetli mesâi ve o zamanki halimize göre haddimizden fazla para sarf etmeye mecbur oldum.

Muhterem Efendiler, beyânât-ı umumiyem meyânında bir iki noktada, benim İstanbul’daki Meclis-i Mebusan’a reis intihâbım hususuna ait meseleden ve bundaki maksattan bahsetmiştim. Bunun temîn edilmemiş olmasından, küçük bir müşkil ile karşılaştığımı da arz etmiştim. Fi’l-hakika, İstanbul’da Meclis dûçâr-ı tecavüz olup dağılınca mebusları toplamaya ve bâ-husûs izah ettiğim vechile bir meclis tesisine tevessül edebilmek için, bir an tereddüt ettim. Meclis-i Mebusan Reisi bulunan Celâlettin Arif Bey’in Ankara’ya gelip gelmeyeceğini bi’t-tabi bilemiyordum. Gelmesi halinde, onun muvâsalatına intizâr ve daveti onun vasıtasıyla yaptırmayı düşündüm. Fakat vaziyet pek çok sür’at ve isticali âmir bulunuyordu. Mechûl bir ihtimale intizâren izâa-i vakit etmeyi muvâfık-ı ihtiyat bulmadım. Fakat vereceğim kararın temîn-i tatbikatı için de, bir iki gün telgraf başında bütün kumandanların mütâlaalarını dinlemek ile vakit geçirmeye mecburiyet hissettim. Celâlettin Arif Bey’le Mart’ın 27/28. gecesi Düzce’ye muvâsalatında irtibat hâsıl olmuştu. Kendisine şu telgrafı yazdım:

İstanbul’un resmen ve fiilen İngilizler tarafından işgaliyle kuvâ-yı devletin tazyik ve esaret altına alınması ve Meclis-i Mebusan’a taarruz olunarak milletin istiklâline ve namus-ı millîye tecavüz edilmiş olması ve bu yüzden milletvekillerinin mukadderât-ı memleket hakkındaki vazifelerini ifaya muvaffak olamayacaklarına kanaatle sine-i millete ilticaya mecbur olmaları, devlet ve milletin kuvâ-yı umumiyesini hüküm ve murakabesi altında bulunduracak bir meclis-i fevkalâdeye şiddetle ihtiyaç tevlîd etmiş olduğundan fevkalâde salâhiyetle Ankara’da bir meclis ictimâına Heyet-i Temsiliye’nin karar verdiği ve icra-yı icabının ta’mîmen tebliğ edildiği malûm-ı âlileridir. Bu bâbdaki 19.3.336 tarihli tebliğnameyi ba’de’l-mütâlaa, ahkâm-ı mündericesini teyid ve intihâbatın tesrî’iyle ictimâın bir an evvel temîni için bu nokta-i nazarımızın taraf-ı âlilerinden dahi kısa bir beyanname şeklinde efkâr-ı umumiyeye şimdiden tebliğ ve ilânını faydalı addediyoruz. Cevâb-ı âlilerine muntazırım efendim.

Celâlettin Arif Bey ile nokta-i nazar ihtilâfı

Celâlettin Arif Bey’in verdiği cevap şudur:

İş’âr buyurulan 19.3.336 tarihli beyannameyi görmedim. Bir meclis-i fevkalâdenin ictimâı ne kadar musîb ise de böyle bir meclisin elden geldiği kadar kanuna temas eylemesi lâzımdır. Vâkıâ, bizim Kanun-ı Esasî’mizde böyle fevkalâde bir meclisin toplanabilmesine dair bir işaret mevcut değilse de kavânîn-i esasiye-i sâirede mevcut desâtirden istifade olunabilir. Meselâ, Fransız Kanun-ı Esasî’sine göre meclis, gayr-i kanunî bir surette fesholunur veya bir taarruza dûçâr olursa dûçâr-ı taarruz olan meclis azalarından kurtulabilenler, vilâyât ve elviye mecâlis-i idâresinden intihap olunan ikişer âza ile birlikte bir mahall-i münasipte ictimâ ederler ve meclisin yeniden küşâdı veya taarruzun ref’i için ittihâz-ı mukarrerât ederler. Bu meclisin mukarrerâtı mutâ’dır ve bu meclisin mukarrerâtını ısga etmeyenler hıyanet-i vataniye ile itham olunurlar. Bendeniz de bu esası düşünmekte idim.

19.3.336 tarihli beyannamenin ne gibi esâsât üzerine mübteni olduğu anlaşıldıktan sonra Ankara’ya muvâsalatımda ba’de’l-istişare bir beyanname yazmak mütâlaasındayım. Yine görüşürüz. Makine başında birlikte bulunan İsmail Fazıl Paşa ile Saruhan Mebusu Reşit Bey arz-ı ihtiram ederek veda eyleriz. Rüfekamdan Kırşehir Mebusu Rıza Bey de arz-ı ihtiram eyliyor ve kendisinin de Bolu’da bulunduğunun Keskin’deki pederine haber verilmesini istirham ediyor efendim.

Bu cevâbî telgrafname muhteviyâtına dikkatle atf-ı nazar buyurulursa, Celâlettin Arif Bey’le nokta-i nazarlarımız arasında büyük ihtilâf olduğu sühûletle fark olunur. Ben, fevkalâde salâhiyeti hâiz bir meclisin Ankara’da ictimâına karar verirken bizim Kanun-ı Esasî’mizde böyle bir meclisin toplanabilmesine dair bir işaret olmadığını elbette bilirdim. Fakat kararımı verebilmek için böyle bir işaretin mevcudiyet ve adem-i mevcudiyetini düşünmek asla hatırıma gelmedi. Bundan başka dûçâr-ı taarruz olan meclis azalarından kurtulabilenler ile vilâyet ve elviye mecâlis-i idâresinden intihap olunacak ikişer aza ile birlikte Meclis-i Mebusan’ın yeniden, eski şekil ve mahiyetinde toplanmasını temîn için çalışmasını asla hatırıma getirmedim Bilakis büsbütün başka mahiyet ve salâhiyette, daimî bir meclis teşkil etmeyi ve bu meclisle tasavvur ettiğim inkılâb safahatını beraber geçirmeyi düşündüm. Buna nazaran, mütebâyin olduklarına şüphe etmediğim nokta-i nazarlarımızın, ba’de’l-istişare tevhîdine imkân bulunacağından nâ-ümmîd oldum. Maahaza, 19 Mart 336 tarihli beyannamemi telgrafla Celâlettin Arif Bey’e verdirdim. Ertesi gün aldığım cevap şu idi:

Heyet-i Celîle-i Temsiliye’nin 19.3.336 tarihli tebligat-ı umumiyesi mütâlaa olundu. Mevâdd-ı mündericesi bendenizin düşündüğü esaslara suret-i umumiyede mutabıktır. Binâenaleyh Ankara’ya muvâsalat-ı âcizânemi müteakib bi’l-istişare ayrıca bir beyannamenin ilânı tabiidir. Yarın bi’z-zarure Bolu’da kalınarak 29 Mart 336’da Ankara’ya müteveccihen hareket olunacağı maa’l-ihtiram arz olunur.

Celâlettin Arif Bey Meclis-i Mebusan reisliğini bırakamıyor

Celâlettin Arif Bey, beyannamemizi mütâlaa ettikten sonra, münderecâtının düşündüğü esaslara suret-i umumiyede mutabık olduğunu söylemekle beraber bu münderecâtı teyiden hemen bir beyanname yazıp ilân etmiyor. Bunu Ankara’ya geldikten ve istişare ettikten sonraya ta’lîk ediyor.

Efendiler, Celâlettin Arif Bey, Ankara’ya geldikten sonra kendisiyle ve diğer bazı kanun-şinâsân ile bu meseleye mütedâir oldukça uzun süren müzakere ve münakaşalar cereyân etti. Fakat aldanmıyorsam Celâlettin Arif Bey, hiçbir vakit benim Büyük Millet Meclisi’nin mahiyet ve salâhiyeti hakkındaki nokta-i nazarıma iştirak etmemiştir. O, daima toplanmış olan heyetin vazife-i esasiyesini, İstanbul Meclis-i Mebusanı’nın temîn-i in’ikadından ibaret ve kendisini daima İstanbul Meclis-i Mebusanı’nın Reisi telâkki eylemiştir. Bunu teyid eder ufak bir hatıramı müsaade ederseniz arz edeyim:

Ben, Türkiye Büyük Millet Meclisi Reisi ve kendisi Reis-i Sâni bulunduğu sırada, bir gün, Divan-ı Riyâset ictimâında, Celâlettin Arif Bey’in muhassasat meselesinden bahsettiğini ve kendisinin Meclis-i Mebusan Reisi olması dolayısıyla o makama ait muhassasat talebinde bulunduğunu o tarihte Meclis Başkâtibi bulunan Recep Bey beyan etti. Malûm-ı âlinizdir ki o devirde Meclis reisi ve reis-i sanisi ve diğer reisler ile Meclis azası muhassasatları arasında fark yoktu. Celâlettin Arif Bey, yalnız kendisini Meclis-i Mebusan Reisi sıfatıyla istisna ederek fazla tahsisat almak hakk-ı kanunîsinden bahsediyordu. Ben, bu meselenin halline Divan-ı Riyâset’in salâhiyettar olmadığını ve taleb ve iddiasında ısrar ederse meseleyi Meclis heyet-i umumiyesine arz ederek istihsal olunacak karara göre hareket olunabileceğini dermeyan ettim. Celâlettin Arif Bey, Meclis huzuruna çıkmayı muvâfık görmeyerek talebinden sarf-ı nazar eyledi.

İntihâbat esnasında bazı yerlerdeki rüesâ-yı memûrîn-i mülkiyenin çıkardıkları müşkülât

Muhterem Efendiler, 19 Mart 336 tarihli talimat mûcibince memleketin her tarafında intihâbat, sür’at ve ciddiyetle yapılmaya başlandı. Yalnız bazı yerlerde tereddüt ve mümânaat izhâr ettiler ve bunlardan bazıları az, bazıları uzunca müddet tereddüt ve mukavemetlerinde ısrar gösterdiler. Nihayet bilâ-istisna, tekmil devâir-i intihâbiyenin mebusları Büyük Millet Meclisi’nde bütün milletin, memleketin mümessili olarak isbât-ı vücut eylediler. Bu müstesna yerler şunlardı:

Dersim, Malatya, Elaziz, Konya, Diyarbekir, Trabzon… Efendiler, hakikat-i hali ifade etmiş olmak için şunu da tasrih etmeliyim ki tereddüt izhâr eden, mukavemet gösteren bu devâir halkı değildir. Belki o tarihte o dairelerde bulunan rüesâ-yı memûrîn-i mülkiyedir. Halk, hakikati anlar anlamaz, derhal müşterek arzu-yı millîye iltihakta asla tereddüt göstermemişlerdir.

Şimdi Efendiler, tekrar inkılâbın muktaziyat-ı tabiiyesinden olan vakalardan bazılarına temas edelim:

Samsun'daki zâbitân arasında güya pâdişâhperestlik hissiyâtı varmış

29 Mart 336 tarihli olup Üçüncü Kolordu Kumandanı Salâhattin Bey’den aldığım bir şifrede, “Samsun’da bulunan On Beşinci Fırka’nın ruhiyâtının bozuk olduğundan ve güya, zâbitân arasında pâdişâhperestlik hissiyâtı bulunduğundan” bahsolunuyordu. “Zâbitler, pâdişâh aleyhinde verilecek emirleri icrâ etmeyeceklerine dair âmirlerine mürâcaat etmişler. Tazyik olunurlarsa terk-i vazife etmeleri mahsûs imiş. İstanbul’dan gelen yolculardan ve gazetelerden, işgalin ikinci günü işgal edilen mebâninin kâmilen tahliye edildiği ve Salih Paşa Kabinesi’nin yerinde olduğu, Meclis-i Â’yân’ın ifa-yı vazife eylediği son Cuma selâmlığında, Harbiye ve Bahriye Nâzırı hazır bulunarak sâbıkı misillû merasim-i lâzime ifa olunduğu anlaşılmış....”. “Şu halde Dersaadet’te bir kabine mevcut iken Kabine’nin ma’lumâtı olmaksızın yapılan işler nedir?” diyorlarmış. Zâbitânın bu efkâr ve etvârını i’lâm eden On Beşinci Fırka Kumandanı şu yolda mütâlaat serd ediyordu: “Burada bir zâbiti hapsetmekten bir fevkalâdelik mutasavver değildir. Ancak bundan bi’l-istifade Anadolu üzerine yürümek gibi ahvâl zuhûr edecektir. İzmir cephesinde Kuvâ-yı Milliye ne suretle istihdam edildiğini bilemiyorum. Zannedersem bunlar para ile istihdam olunmakta imiş. Bir muharebe zuhûrunda, bütün ahaliye maaş verilmeyeceği derkâr bulunduğundan Kuvâ-yı Milliye namı altında mevcut kuvvetten, harbin ikinci günü meydanda hiçbir kuvvet kalmayacağına eminim. Nizamiye kıtaatına gelince, şimdiden firâr vukuâtı başlamıştır. Parasızlık böyle devam ettikçe ve Dersaadet’te hükümet-i merkeziye bulundukça zâbitândan dahi şüphem vardır” Bundan başka Üçüncü Kolordu Kumandanı Salâhattin Bey, vermiş olduğumuz talimat mûcibince Amasya’ya gelen Kontrol Memuru Forbes namında bir yüzbaşıyı tevkif etmiş. Samsun’a bir İngiliz mümessili yüzbaşı gelmiş. Salâhattin Bey’e Yüzbaşı Forbes’in bir dakika tehir edilmeyerek Samsun’a gönderilmesini yazmış ve aksi takdirde Salâhattin Bey’in mes’ûl olacağını ilâve etmiş. Bu bâbdaki istîzâh üzerine Salâhattin Bey’e vereceği cevap hakkında şu tavsiyede bulundum: “Forbes’i tevkif eden ben değilim, payitahtları mütarekeye, insaniyete mugayir olarak işgal olunan millettir. Binâenaleyh tahliyesini de ancak millet yapabilir.” Maahaza bu Forbes memleketten çıkarılmakla iktifâ edilmiş, tevkif edilmemiştir.

Bolu Mutasarrıfı Haydar Bey’in 9 Nisan 336 tarihli kısa bir şifresinden Adapazarı ile Hendek arasında kâin Çatalköprü nam mahaldeki köprülerin ve Mudurnu suyu köprüsünün Kuvâ-yı Milliye aleyhdârları tarafından tahrip edildiği anlaşıldı.

Bolu ve Havalisi Kumandanı Mahmut Nedim Bey’in, Düzce’ den yazdığı 9 Nisan 336 tarihli şifresinden de 8 Nisan’da Adapazarı’nda Kuvâ-yı Milliye aleyhine tezâhürât yapıldığı, Hendek ile Adapazarı arasında telgraf ve telefon hatlarının kat’edildiği ve Düzce Abazalarından bî-taraf kalanların da muhâliflere iltihak etmek üzere hareket ettikleri anlaşıldı. Hendek ile Adapazarı arasında, Mudurnu suyu üzerindeki büyük köprünün tahribi dolayısıyla muvasalanın münkati olduğu da anlaşılıyordu. Bu ma’lumât üzerine, Geyve’de bulunan Yirmi Dördüncü Fırka Kumandanı Mahmut Bey’in nazar-ı dikkati celp olundu. Nevşehir’de de Nevşehir Kaymakamı Nedim Bey’in taht-ı riyâsetinde Teali-i İslâm Cemiyeti’nin bir şubesi teşekkül etmiş, verilen raporda, Cemiyet’in en müfsid azalarından sekiz kişinin Niğde’ye celp edildiği bildiriliyordu. Bu Cemiyet’in azası, Pâdişâh’tan gayrı hiçbir kuvvet tanımayız, Kuvâ-yı Milliye’yi dağıtmak için malen, bedenen bütün kuvvetlerimizi sarf etmeye ahd ü peyman ettik diyorlarmış. Her gece ictimâ ediyorlarmış, ileri gelenleri, Niğde’deki Fırka Kumandanı’nın gönderdiği bir müfreze ile tevkif olunmuş.

Efendiler, bu nev’î vakayie bundan sonra vâsi mikyasta tesâdüf edeceğiz. Büyük Millet Meclisi’nin ictimâını ve küşâdını temîn için çalıştığımız günlerde, bizi en çok işgal eden Düzce, Hendek, Gerede gibi Bolu mıntıkasına dahil mevâkiden başlayıp, Nallıhan, Beypazarı üzerlerinden Ankara’ya takarrüb istidadını gösteren irtica ve isyan dalgaları olmuştur. Ben, bir taraftan bu dalgaların tevkifine çalışırken, bir taraftan da Ankara’da toplanmakta olan ve vaziyet-i umumiyeye henüz lâyıkıyle vâkıf bulunmayan mebusları, tedhîş edecek manzaralar karşısında bırakmamak ve bu gibi vaziyetlerin hudûsuyla Meclis’in ictimâa muvaffak olamaması gibi meşûm ihtimâlâta meydan vermemek çarelerini düşünüyordum. Bunun için, Meclis’in küşâdında pek çok istical ediyordum. Nihayet, gelebilmiş mebuslarla iktifâ ederek Meclis’in, Nisan’ın 23. Cuma günü açılmasına karar verdik. Bu karar üzerine 21 Nisan 336 tarihinde ta’mîmen yaptığım tebligat muhteviyâtı, o günün hissiyât ve telâkkiyâtına ne derece tetabuk mecburiyetinde bulunulduğunu gösterir bir vesika olmak itibarıyla, aynen nazar-ı ıttılânıza arz etmeği muvâfık görüyorum.$kitap$, 1545) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 36, $kitap$VI. Bölüm — Türkiye Büyük Millet Meclisinin toplanması$kitap$, $kitap$Efendiler, bu nev’î vakayie bundan sonra vâsi mikyasta tesâdüf edeceğiz. Büyük Millet Meclisi’nin ictimâını ve küşâdını temîn için çalıştığımız günlerde, bizi en çok işgal eden Düzce, Hendek, Gerede gibi Bolu mıntıkasına dahil mevâkiden başlayıp, Nallıhan, Beypazarı üzerlerinden Ankara’ya takarrüb istidadını gösteren irtica ve isyan dalgaları olmuştur. Ben, bir taraftan bu dalgaların tevkifine çalışırken, bir taraftan da Ankara’da toplanmakta olan ve vaziyet-i umumiyeye henüz lâyıkıyle vâkıf bulunmayan mebusları, tedhîş edecek manzaralar karşısında bırakmamak ve bu gibi vaziyetlerin hudûsuyla Meclis’in ictimâa muvaffak olamaması gibi meşûm ihtimâlâta meydan vermemek çarelerini düşünüyordum. Bunun için, Meclis’in küşâdında pek çok istical ediyordum. Nihayet, gelebilmiş mebuslarla iktifâ ederek Meclis’in, Nisan’ın 23. Cuma günü açılmasına karar verdik. Bu karar üzerine 21 Nisan 336 tarihinde ta’mîmen yaptığım tebligat muhteviyâtı, o günün hissiyât ve telâkkiyâtına ne derece tetabuk mecburiyetinde bulunulduğunu gösterir bir vesika olmak itibarıyla, aynen nazar-ı ıttılânıza arz etmeği muvâfık görüyorum.

1– Bimennihi’l-kerim Nisanın 23. Cuma günü, Cuma namazını müteakip Ankara’da Büyük Millet Meclis’i küşâd edilecektir.

2– Vatanın istiklâli, makam-ı refî-i hilâfet ve saltanatın istihlâsı gibi en mühim ve hayatî vezâifi ifa edecek olan bu Büyük Millet Meclisi’nin yevm-i küşâdını Cuma’ya tesâdüf ettirmekle yevm-i mezkûrun mebrûkiyetinden istifade ve kable’l-küşâd bi’l-umûm mebusîn-i kiram hazaratı ile Hacıbayram-ı Veli Cami-i Şerif’inde Cuma namazı eda olunarak envâr-ı Kur’ân ve salâttan da istifâza olunacaktır. Bade’s-salât lihye-i saadet ve sancak-ı şerifi hâmilen daire-i mahsusaya gidilecektir. Daire-i mahsusaya dahil olmazdan evvel bir dua kıraatıyla kurbanlar zebh olunacaktır. İşbu merasimde Cami-i Şerif’ten bed’ ile daire-i mahsusaya kadar Kolordu Kumandanlığı’nca kıtaat-ı askeriye ile tertibât-ı mahsusa alınacaktır.

3– Yevm-i mezkûrun teyid-i kudsiyeti için bugünden itibaren merkez-i vilâyette Vali Beyefendi Hazretlerinin tertibiyle hatim ve Buhari-i şerif tilâvetine bed’ olunacak ve hatm-i şerifin son aksâmı teberrüken Cuma günü namazdan sonra daire-i mahsusa önünde ikmâl edilecektir.

4– Mukaddes ve mecruh vatanımızın her köşesinde aynı suretle bugünden itibaren Buhari ve hatemât-i şerife kıraatine şurû edilerek Cuma günü ezandan evvel minarelerde salâvât-ı şerife okunacak ve esnâ-yı hutbede hilâfet-meâbımız Pâdişâhımız Efendimiz Hazretlerinin nâm-ı nâmi-i hümâyûnu zikredilirken zât-ı şevket-simât-ı pâdişâhîlerinin ve memâlik-i şâhâneleriyle bi’l-umûm tebaa-i mülûkânelerinin bir an evvel nâil-i halâs ve saadet olmaları duası ilâveten tezkâr olunacak ve Cuma namazının edasından sonra da ikmâl-i hatmedilerek makam-ı muallâ-yı hilâfet ve saltanatın ve bi’l-cümle aksâm-ı vatanın halâsı maksadıyla vuku bulan mesâi-i milliyenin ehemmiyet ve kudsiyeti ve her ferd-i milletin kendi vekillerinden mürekkeb olan bu Büyük Millet Meclisi’nin tevdî eyleyeceği vezâif-i vataniyeyi ifaya mecburiyeti hakkında mevizeler îrâd olunacaktır. Ba’dehu Halife ve Pâdişâhımızın, din ve devletimizin, vatan ve milletimizin halâsı, selâmeti ve istiklâli için dua edilecektir. Bu merasim-i diniye ve vataniyenin ifasından ve camilerden çıkıldıktan sonra bilâd-ı Osmaniye’nin her tarafında, makam-ı hükümete gelinerek Meclis’in küşâdından dolayı resmen tebrikât icrâ edilecektir. Her tarafta Cuma namazından evvel münasip surette mevlid-i şerif okunacaktır.

5– İşbu tebliğin hemen neşr ü ta’mîmi için her vasıtaya mürâcaat olunacak ve serian en ücra köylere, en küçük kıtaat-ı askeriyeye, memleketin bi’l-umûm teşkilât ve müessesatına iblâğı temîn edilecektir. Ayrıca, büyük levhalar halinde her tarafa ta’lîk ve mümkün olan mahallerde tab’ ve teksir ve meccânen tevzi edilecektir.

6– Cenâb-ı Hak’tan muvaffakiyet-i kâmile tazarru olunur.

22 Nisan 336 tarihinde de şu küçük tebliği ta’mîm ettim:

Bimennihi’l-kerim Nisan’ın 23. Cuma günü Büyük Millet Meclisi küşâd edilerek ifâ-yı vazifeye mübaşeret eyleyeceğinden, yevm-i mezkûrdan itibaren bi’l-umûm makamât-ı mülkiye ve askeriyenin ve umum milletin mercii meclis-i mezkûr olacağı ta’mîmen arz olunur.

Muhterem Efendiler;

Şimdiye kadar, vuku bulan ma’rûzâtım, şahsen ve Heyet-i Temsiliye namına, temas ettiğim vakayi ve hâdisâtın izahına ma’tûf idi. Bundan sonraki beyânâtım, Türkiye Büyük Millet Meclisi’nin küşâdından ve ale’l-usul hükümet teşekkül ettikten bugüne kadar, vukua gelmiş olan hâdisât ve inkılâbâta şâmil olacaktır. Bu beyânâtım, esasen herkesçe vâzıhan ma’lûm olan veyahut sühûletle ma’lûm olması mümkün bulunan vakayi safhalarına aittir. Fi’l-hakika, Meclis’in zabıtnamelerinde, vekâletlerin dosyalarında, matbûat koleksiyonlarında, bu vakayi ve hâdisâtın vesâiki mazbût ve mahfûz bulunmaktadır. Binâenaleyh ben, bütün bu vakayiin yalnız istikamet-i umumiyesini işaret ve tespit etmekle iktifâ edeceğim. Maksadım, inkılâbımızın tetkikinde, tarihe medâr-ı sühûlet olmaktır. Bütün bu vakayi ve hâdisâtın cereyânında, Türkiye Büyük Millet Meclisi ve Hükümeti Reisi, Başkumandan ve Reisicumhur sıfatlarını hâiz bulunmuş olmaktan ziyade, teşkilâtımızın Reis-i Umumîsi sıfatıyla bu vazifeyi ifaya kendimi mecbur addederim.

Türk milletinin takip etmesi lâzım gelen siyasî prensip: Millî siyaset

Efendiler, Meclis’in küşâd olunduğu ilk günlerde Meclis’e, içinde bulunduğumuz vaziyet ve şerâiti izah ve takip ve tatbikini muvâfık mütâlaa ettiğim nokta-i nazarlarımı arz ettim. Bu nokta-i nazarların başlıcası, Türkiye’nin, Türk milletinin takip etmesi lâzım gelen siyasî prensibe müteallik idi.

Malûmdur ki Osmanlılar devrinde, muhtelif meslek-i siyasîler takip olunmuştu ve olunuyordu. Ben, bu siyasî mesleklerin hiçbirinin, yeni Türkiye teşekkül-i siyasîsinin mesleği olamayacağına kani olmuştum. Bunu, Meclis’e anlatmaya çalıştım. Bu nokta üzerinde bi’l-âhire de çalışmaya devam olunmuştur. Bu hususa dair evvel ve âhir, vuku bulmuş olan beyânâtımın esas noktalarını, burada hep beraber hatırlamayı faydalı bulurum.

Efendiler, bilirsiniz ki hayat demek mücadele, müsaademe demektir. Hayatta muvaffakiyet, mutlaka mücadelede muvaffakiyetle mümkündür. Bu da manen ve maddeten kuvvete, kudrete istinâd eder bir keyfiyettir. Bir de insanların meşgûl olduğu bütün mesâil, ma’rûz kaldığı bi’l-cümle mehâlik, istihsal ettiği muvaffakiyetler, ma’şerî, umumî bir mücadelenin dalgaları içinden tevellüd edegelmiştir. Akvâm-ı şarkiyenin, akvâm-ı garbiyeye taarruz ve hücûmu, tarihin belli başlı bir safhasıdır. Akvâm-ı şarkiye meyânında, Türk unsurunun başta ve en kavî olduğu malûmdur. Fi’l-hakika Türkler, kable’l-İslâm ve ba’de’l-İslâm, Avrupa içerisine girmişler, taarruzlar, istilâlar yapmışlardır. Garba taarruz eden ve istilâlarını İspanya’da Fransa hudutlarına kadar temdîd eden Araplar da vardır. Fakat Efendiler, her taarruza karşı, daima mukabil taarruz düşünmek lâzımdır. Mukabil taarruz ihtimalini düşünmeden ve ona karşı emniyete şâyân tedbir bulmadan hareket edenlerin akıbeti, mağlûp ve münhezim olmaktır, münkariz olmaktır.

Garbın, Araplara mukabil taarruzu, Endülüs’te acı ve şâyân-ı ibret bir felâket-i tarihiye ile başladı fakat orada bitmedi. Takip, Afrika şimalinde devam etti.

Atilla’nın, Fransa ve Garbî Roma topraklarına kadar teşmil edilmiş olan imparatorluğunu hatırladıktan sonra, Selçuk Devleti enkazı üzerinde teşekkül eden Osmanlı Devleti’nin, İstanbul’da Şarkî Roma İmparatorluğu’nun taç ve tahtına sahip olduğu devirlere ircâ-ı nazar edelim. Osmanlı tâc-dârları içinde, Almanya’yı, Garbî Roma’yı zapt ve istilâ ederek muazzam bir imparatorluk kurmak teşebbüsünde bulunmuş olan vardı. Yine, bu hükümdarlardan biri, bütün İslâm âlemini bir noktaya raptederek sevk ve idâre etmeyi düşündü. Bu emelin sevkiyle Suriye’yi, Mısır’ı zabt etti. Halife unvanını takındı. Diğer bir sultan da hem Avrupa’yı zapt etmek, hem âlem-i İslâm’ı hükmü ve idâresi altına almak gayesini takip etti. Garbın mütemâdi mukabil taarruzu, İslâm âleminin hoşnutsuzluğu ve isyanı ve böyle cihângîrâne tasavvurlar ve emellerin aynı hudut içine aldığı muhtelif unsurların adem-i imtizaçları, bi’n-netice emsali gibi Osmanlı İmparatorluğu’nu da tarihin sinesine tevdî etti.

Efendiler, haricî siyasetin en çok alâkadar olduğu ve istinâd ettiği husus, devletin dahilî teşkilâtıdır. Haricî siyaset, dahilî teşkilâtla mütenâsib olmak lâzımdır. Garpta ve şarkta başka başka tabâyi ve harsa ve emele mâlik mütehâlif unsurları cem’ eden bir devletin dahilî teşkilâtı, elbette asılsız ve çürük olur. O halde haricî siyaseti de esaslı ve metîn olamaz. Böyle bir devletin teşkilât-ı dahiliyesi, bilhassa millî olmaktan uzak olduğu gibi, meslek-i siyasîsi de millî olamaz. Buna nazaran, Osmanlı Devleti’nin siyaseti millî değil, fakat şahsî, gayr-i vâzıh ve gayr-i müstakar idi.

Muhtelif milletleri, müşterek ve umumî bir unvan altında cem’ etmek ve bu muhtelif unsur kütlelerini aynı hukuk ve şerâit altında bulundurarak kavî bir devlet tesis etmek parlak ve cazip bir nokta-i nazar-ı siyasîdir. Fakat aldatıcıdır. Hatta hiçbir hudut tanımayarak, dünyada mevcut bütün Türkleri dahi bir devlet halinde birleştirmek, gayr-i kabil-i istihsâl bir hedeftir. Bu, asırların ve asırlarca yaşamakta olan insanların çok acı, çok kanlı hâdisât ile meydana koyduğu bir hakikattir.

Panislâmizm, Panturanizm siyasetinin muvaffak olduğuna ve dünyayı saha-i tatbik yapabildiğine tarihte tesâdüf edilememektedir. Irk farkı gözetmeksizin, bütün beşeriyete şâmil, cihângîrâne devlet teşkili hırslarının netâyici de tarihte mazbûttur. Müstevlî olmak hevesleri, mevzu-i bahsimizin haricindedir. İnsanlara her türlü hissiyât ve revâbıt-ı mahsusalarını unutturup, onları uhuvvet ve müsâvât-ı tâmme dairesinde birleştirerek, insanî bir devlet kurmak nazariyesi de kendine mahsus şerâite maliktir.

Bizim vuzûh ve kabiliyet-i tatbikiye gördüğümüz meslek-i siyasî, millî siyasettir. Dünyanın bugünkü umumî şerâiti ve asırların dimâğlarda ve karakterlerde temerküz ettirdiği hakikatler karşısında hayalperest olmak kadar büyük hata olamaz. Tarihin ifadesi budur, ilmin, aklın, mantığın ifadesi böyledir.

Milletimizin kavî, mes’ûd ve müstakar yaşayabilmesi için, devletin tamamen millî bir siyaset takip etmesi ve bu siyasetin, teşkilât-ı dahiliyemize tamamen mutabık ve müstenid olması lâzımdır. Millî siyaset dediğim zaman, kastettiğim mâna ve medlûl şudur: Hudûd-ı milliyemiz dahilinde, her şeyden evvel kendi kuvvetimize müsteniden muhafaza-i mevcudiyet ederek millet ve memleketin hakikî saadet ve ümranına çalışmak... Ale’l-ıtlak tûl-i emeller peşinde milleti işgal ve ızrar etmemek... Medenî cihandan, medenî ve insanî muameleye ve mütekabil dostluğa intizâr etmektir.

Hükûmet teşkili

Efendiler, Meclis’e teklif ettiğim mühim bir husus da hükümet teşkili meselesiydi. Bu meselenin ve buna dair teklifte bulunmanın, o devir için ne kadar nazik olduğunu takdir buyurursunuz.

Hakikat, Osmanlı saltanatının ve hilâfetin münkariz ve mülga olduğunu düşünerek yeni esaslara müstenid, yeni bir devlet kurmaktan ibaret idi. Fakat vaziyeti olduğu gibi telaffuz etmek, maksadın büsbütün ziyâını mûcib olabilirdi. Çünkü efkâr ve temâyülât-ı umumiye, henüz pâdişâh ve halifenin mazur mevkiinde bulunduğu merkezinde idi. Hatta Meclis’te, ilk anda makam-ı hilâfet ve saltanatla irtibat ve hükümet-i merkeziye ile itilâf aramak cereyânı baş göstermişti.

İstanbul şerâitinin halife ve pâdişâh ile ne alenî ve ne de hususî ve mahrem temasa müsait olmadığını izaha çalıştım. Böyle bir temasla ne anlamak istediğimizi sordum ve “milletin; istiklâl ve tamamiyet-i mülkiyenin temîni için çalışmakta olduğunu haber vermek için ise, buna hacet yoktur.

Pâdişâh, halife olan zatın da bundan başka bir şey düşünmesine ve arzu etmesine imkân var mıdır? Bunun aksini ağzından işitsem inanmam, mutlaka bunun icbâr ve tazyik altında söyletildiğini kabul ederim” dedim. Aleyhimizde çıkarılmış olan fetvanın sanî’a ve hükümet-i merkeziye evâmir ve tebligatının muhtac-ı tefsir olduğunu söyleyerek, bazı zayıf kalpli ve zayıf muhakemeli insanların sâik olmak istedikleri teenniye lüzum görmediğimizi izah ettim.

Hâkimiyet-i milliye esâsına müstenit halk hükûmeti: Cumhuriyet

Arz etmek istiyorum ki hükümet teşkili hakkında teklif dermeyan etmeden evvel, hissiyât ve telâkkiyâtı derpîş etmek zarureti vardı. Bu zarurete tâbi olmakla beraber maksadı mahfûz bulunduran teklifimi bir takrir halinde takdim ettim. Kısa bir münakaşa ile ve bazı itirazlara rağmen kabul olundu.

Bu takriri, bugün gözden geçirecek olursak, orada esaslı umdelerin tespit ve ifade edilmiş olduğunu görürüz.

Bu umdeleri, müsaade buyurursanız burada tebârüz ettirerek sayacağım:

1– Hükümet teşkili zarurîdir.

2– Muvakkat kaydıyla bir hükümet reisi tanımak veya bir pâdişâh kaymakamı ihdâs etmek kabil-i tecvîz değildir.

3– Meclis’te mütekâsif irâde-i milliyeyi, bi’l-fiil mukadderât-ı vatana vâzı’ü’l-yed tanımak umde-i esasiyedir. Türkiye Büyük Millet Meclisi’nin fevkinde bir kuvvet mevcut değildir.

4– Türkiye Büyük Millet Meclisi teşriî ve icraî salâhiyetleri câmidir.

Meclisten tefrîk ve tevkil edilecek bir heyet umûr-ı hükümeti rüyet eder. Meclis reisi, bu heyetin de reisidir.

Hatıra: Pâdişâh ve halife, cebir ve ikrahtan âzâde olduğu zaman, Meclis’in tanzim edeceği esâsât-ı kanuniye dairesinde vaziyetini ahzeder.

Efendiler, bu esaslara müstenid olan bir hükümetin mahiyeti, sühûletle anlaşılabilir. Böyle bir hükümet, hâkimiyet-i milliye esâsına müstenit halk hükümetidir. Cumhuriyettir.

Böyle bir hükümetin teşekkülünde esas, vahdet-i kuvâ nazariyesidir. Zaman geçtikçe, bu esâsların şâmil olduğu manalar anlaşılmaya başladı. İşte o zaman münakaşalar ve vâkıâlar teâkub etti.

Türkiye Büyük Millet Meclisi reisliğine beni seçti

Muhterem Efendiler, alenî ve hafî celselerde bir iki gün devam eden izâhât ve beyânâtımdan ve işaret ettiğim esasları ihtivâ eden teklifi dermeyan eyledikten sonra, Meclis-i Âli, beni riyâsete intihap etmekle hakkımda umumî itimâdını izhâr eyledi.

Burada, ufak bir noktayı da izah etmeliyim:

Hatırlarsınız ki hâsıl olmaya başlayan vahdet-i milliyeyi, milletin galeyân ve intıbâhı neticesine atfetmekten ziyade şahsî teşebbüs semeresi telâkki ediyorlardı. Bu meyânda benim teşebbüsten menedilmemi mühim görüyorlardı... Beni millete, hükümete redd ü tel’în ettirmekten faide me’mûl ediyorlardı. Yapılan propagandada, ben redd ü tel’în olunduğum takdirde, millet ve devlet aleyhinde hiçbir harekette bulunulmayacak... Bütün fenalığın müsebbibi benim şahsımdır. Bir adam için, bir milletin birçok mehâliki göze aldırması makul değildir tarzında idi. Hükümet ve düşmanlar, benim şahsımı, millete karşı bir silâh gibi kullanıyordu, binâenaleyh, 24 Nisan 336 günü hafî bir celsede, Meclis’e bu ciheti izah ettim. Riyâset intihâbında, bunun da bir mahzur olarak nazar-ı dikkate alınmasını ve yalnız millet ve memleketin selâmeti düşünülerek rey ve kararlarının isabetle verilmesini ricâ ettim.

İcra Vekilleri Heyeti teşkili

Efendiler, Büyük Millet Meclisi İcra Vekillerinin intihâbına dair 2 Mayıs 336 tarihli kanun ile Erkân-ı Harbiye-i Umumiye işleri de dahil olmak üzere Büyük Millet Meclisi’nde, 11 vekilden mürekkeb bir “İcra Vekilleri Heyeti” vücûda geldi.

Görülüyor ki Meclis’in tarih-i küşâdı olan 23 Nisan’dan beri bir hafta kadar zaman geçmiş bulunuyor. Bu müddet zarfında, bi’t-tabi memleket ve millet işleri ve bilhassa menfî cereyân ve faaliyete karşı tedbir almak hususu bir an bile tevakkuf edemezdi ve etmemiştir. Yalnız, İcra Vekilleri intihâbına dair olan kanun çıktığı zaman Meclis’çe vekâlete intihap olunan zevâttan bazıları, daha evvel fiilen vazifeye başlamışlar ve bana muâvenet ediyorlardı. Bu meyânda İsmet Paşa Hazretleri de Erkân-ı Harbiye-i Umumiye umûrunu deruhde etmiş bulunuyordu.

Efendiler, bu münasebetle bir noktayı kaydetmeye lüzum görüyorum: O günlerde, mevcut arkadaşların ne suretle tavzîflerinin münasip olacağı düşünülürken, Erkân-ı Harbiye- i Umumiye Riyâseti için İsmet Paşa’yı tercih etmiştim. Ankara ’da bulunan Refet Paşa, beni suret-i hususiyede görerek istîzâhatta bulundu. Anlamak istediği; Erkân-ı Harbiye-i Umumiye Riyâseti’nin en büyük askerî makam olup olmadığı noktası idi. Benden, mevzu-i bahis makamın en büyük makam-ı askerî olduğu ve ondan daha büyük makamın Millet Meclisi olacağı cevâbını alınca buna itiraz etti. İsmet Paşa’nın, Başkumandanlık demek olan bu vaziyetine razı olamayacağımı söyledi. Vazifenin çok mühim ve nazik olduğunu ve benim bütün arkadaşlar hakkındaki vukûfuma ve bî-taraflığıma emniyet etmek muvâfık olacağını söyledim. Kendisinin böyle bir iddiada bulunması münasip olmadığını da ilâve ettim.

Efendiler, bi’l-âhire Garp Cephesi Karargâhı’nda görüştüğüm Fuat Paşa da İsmet Paşa ’nın Erkân-ı Harbiye-i Umumiye Reisliğine suret-i kat’iyede muârız oldu. Fuat Paşa’yı da halin en muvâfık icabı olan tarz-ı hallin kabulündeki zarurete iknaa çalıştım. Refet ve Fuat Paşaların kendilerine mahsus bazı mülâhazalarına ilâve ettikleri itiraz şu idi: Kendileri daha evvel Anadolu’da benimle teşrik-i mesâi etmişler ve fakat İsmet Paşa bi’l-âhire iltihak etmiş. Halbuki bundan evvelki beyânâtımda sıra ve münasebet düştüğü için arz etmiştim ki İsmet Paşa, benim İstanbul’dan hareketimden evvel benimle teşrik-i mesâi etmişti. Bi’l-âhire Anadolu’ya gelip beraber çalışmıştı. Fakat, Fevzi Paşa Hazretlerinin Harbiye Nezareti’ne gelmesi üzerine mütâlaat-ı mühimmeye binâen vazife-i mahsusa ile tekrar İstanbul’a gönderilmişti. Binâenaleyh, ittihâd-ı efkâr ve müşâreket-i ef’âlde kıdem mevzu-i bahis olamazdı.

Erkân-ı Harbiye-i Umumiye vazifesinin ilk defa İsmet Paşa’ya tevcîhinde isabetsizlik olsaydı, bu hususta Fevzi Paşa Hazretlerinin de beni ikaz etmeleri vatanî bir vazife hükmünde idi. Halbuki müşarünileyh, bilakis bu tarz-ı tavzîfi pek münasip bulmuş ve kendileri teklif olunan Müdafaa-i Milliye Vekâ leti’ni pek samimî bir hisle derhal kabul buyurmuştur. İsmet Paşa’nın, gerek Erkân-ı Harbiye-i Umumiye Riyâseti’nde ve gerek bi’l-âhire bi’l-fiil cephe kumandanlığında gösterdiği liyâkat ve fart-ı gayret kendisine tevcîh-i vazifede isabetimi fiilen isbât etmiş bulunduğu için millete karşı, orduya karşı ve tarihe karşı tamamen müsterihim.

Hıyanet-i Vataniye Kanunu ve istiklâl mahkemeleri teşkili

Efendiler, Meclis 29 Nisan 336 tarihinde Hıyanet-i Vataniye Kanunu’nu ve müteakib aylarda İstiklâl Mehâkimi Kanunlarını da vaz’ etmekle inkılâbın icâbât-ı tabiiyesine tevessül eylemiş oldu.

Efendiler, İstanbul’un işgalini müteakib başlayan birtakım menfî cereyânlara, vakalara, isyanlara temas etmiştik. Bunlar, serî bir surette memleketin her tarafında tezâhür ve tevâli etti.

İstanbul’da Damat Ferit Paşa, derhal yeniden mevki-i iktidara getirildi. Damat Ferit Paşa Kabinesi ve İstanbul’da bütün menfî ve hain teşekkülâtın vücuda getirdiği blok ve bu bloğun Anadolu dahilindeki tekmil isyan teşkilâtı ve bi’l-cümle düşmanlar ve Yunan ordusu, müştereken aleyhimize faaliyete geçtiler. Bu müşterek tecavüz politikasının talimatı da pâdişâh ve halifenin, düşman tayyareleri de dahil olduğu halde, her türlü vasıtalarla memlekete yağdırdığı “huruc ale’s-sultan” fetvası idi.

Bu umumî, mütenevvi ve hainâne savletlere karşı biz de daha Meclis açılmadan evvel, Afyonkarahisarı’nda, Eskişehir’de ve bütün hat boyunda bulunan ecnebi kıtaatını Anadolu’dan çıkarmakla Geyve, Lefke, Cerablus köprülerini tahrip etmekle ve Meclis ictimâ eder etmez Anadolu ulemâ-yı kirâmının fetvasını almakla mukabil tedâbîre geçtik.$kitap$, 1682) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 37, $kitap$VII. Dahilî isyanlar$kitap$, $kitap$Efendiler, 1919 senesi içinde, teşebbüsât-ı milliyemiz aleyhine başlayan dahilî isyanlar, sür’atle memleketin her tarafına sirâyet etti.

Bandırma, Gönen, Susığırlık, Kirmasti, Karacabey, Biga ve havalisinde; İzmit, Adapazarı, Düzce, Hendek, Bolu, Gerede, Nallıhan, Beypazarı havalisinde; Bozkır’da; Konya, Ilgın, Kadınhan, Karaman, Çivril, Seydişehir, Beyşehir, Koçhisar havalisinde; Yozgat, Yenihan, Boğazlayan, Zile, Erbaa, Çorum havalisinde; Ümraniye, Refahiye, Zara, Hafik havalisinde; Viranşehir havalisinde alevlenen şûriş ateşleri, bütün memleketi yakıyor, hıyanet, cehâlet, kin ve taassup dumanları, bütün vatan semasını kesif karanlıklar içinde bırakıyordu. İsyan dalgaları, Ankara’da karargâhımızın duvarlarına kadar çarptı. Karargâhımızla şehir arasındaki telefon ve telgraf hatlarını kesmeye kadar varan akurâne kasıtlar karşısında kaldık. Garbî Anadolu’nun, İzmir’den sonra, yeniden mühim mıntıkaları da Yunan ordusunun taarruzlarıyla çiğnenmeye başlandı.

Şâyân-ı dikkattir ki sekiz ay evvel, millet Heyet-i Temsiliye etrafında toplanarak, Damat Ferit Hükümeti’yle münasebet ve muhhaberâtını kat’ etmiş iken, Ali Galip teşebbüsü gibi münferit vakalardan başka böyle umumî kıyâm olmamış idi. Bu seferki müstevlî ve umumî kıyâmlar, sekiz ay zarfında memleket içinde çok hazırlık yapıldığını gösteriyordu. Damat Ferit’i takip eden hükümetlerle millî şuurun muhafaza ve tarsînine ma’tûf mücadelâtımızın ne kadar haklı sebeplere müstenit olduğu acı bir surette bir daha anlaşılmış oluyordu. Millî mücadeleye kuvvet vermek için, cephelerle ve ordu ile iştigal etmekte, İstanbul’daki hükümetlerin gösterdiği diğer nev’î ihmallerin acı netâyici de ayrıca görülecektir.

Anzavur isyanları, Düzce İsyanı

Efendiler, evvelâ, dahilî isyanlar hakkında sarîh bir fikir edinmek için müsaade buyurursanız bu isyan harekâtına bi’l-münâsebe temas ettikçe, temas olunan safhaları hulasaten arz edeyim:

21 Eylül 335 senesinde Balıkesir şimal mıntıkasında başlayan birinci Anzavur isyanı, 16 Şubat 36’da yine aynı mıntıkada ikinci defa olarak vuku buldu. Bu iki isyan, kıtaat-ı askeriyemiz ve millî müfrezelerimizle bastırıldı. 13 Nisan 336 tarihlerinde Bolu, Düzce havalisi de isyan etti. Bu isyan, 19 Nisan 336 tarihinde Beypazarı’na kadar sirâyet etti. Bu esnada Anzavur, 11 Mayıs 336 tarihlerinde top ve mitralyözlerle mücehhez beş yüz kişilik bir kuvvetle, üçüncü defa olarak Adapazarı ve Geyve havalisinde zayıf bir millî müfrezemize taarruz etmek suretiyle meydana çıktı. Anzavur, gönderdiğimiz millî müfrezelerimize, nizamiye kıtaatımıza mütemâdiyen saldırdı. 20 Mayıs 336 tarihinde Geyve Boğazı civarında mağlûp ve firâra mecbur edildi.

Düzce havalisindeki isyan hadisesi mühim idi. Abaza ve Çerkeslerden mürekkeb dört bin kişilik bir cemm-i gafir, Düzce ’yi basarak hapishaneleri tahliye ettiler ve müsaademe ile oradaki süvari müfrezemizin silâhlarını aldılar. Hükümet memurlarıyla zâbitânı hapsettiler.

Her taraftan, âsiler üzerine kuvvet şevk ettik. Bu meyânda, Geyve’de bulunan Yirmi Dördüncü Fırka da Kumandanı Kaymakam Mahmut Bey başta olduğu halde Düzce’ye hareket etti. Mahmut Bey, Meclis’in açıldığı gün, yani 23 Nisan 336’da Hendek’ten Düzce’ye geçerken, Hendek de isyan etti. Adapazarı da âsiler tarafından elde edildi. Mahmut Bey, 25 Nisan 336’da Hendek-Düzce yolu üzerinde asiler tarafından iğfal edilerek pusuya düşürülmüş ve ilk ateşte şehit edilmiştir. Erkân-ı Harbi Sami Bey, Yaveri ve daha birkaç zâbit de aynı zamanda şehit düştüler. Bunun üzerine, Yirmi Dördüncü Fırka muharebe edememeksizin kâmilen âsiler tarafından esir edildi. Tekmil tüfekleri, topları alındı. Ağırlıkları yağma edildi. Bu esnada, İstanbul’dan İzmit Mutasarrıfı Çerkes İbrahim Adapazarı’na geldi. Ahaliye selâm-ı şâhâneyi tebliğ etti ve yüz elli lira maaşla gönüllü kaydına başladı. Toplanan âsi kuvvetler, bütün o havaliye hâkim olduktan sonra Geyve Boğazı’ndaki kuvvetlerimize taarruza başladılar.

Bizim, bu isyan sahasına tevcîh ettiğimiz kuvvetler şunlardı:

1– Salihli ve Balıkesir Kuvâ-yı Milliye’sinden müteşekkil Çerkes Ethem Bey müfrezesi;

2– İki tabur nizamiye, dört cebel topu ve beş makineli tüfek ve üç yüz efe süvarisinden mürekkeb Binbaşı Nazım Bey müfrezesi;

3– İki tabur piyade, sekiz makinelı tüfek, iki sahra ve iki cebel topundan mürekkeb Kaymakam Arif Bey müfrezesi;

4– Üç yüz kişilik millî kuvvet ve iki makinelı ve iki bomba topundan ibaret Binbaşı İbrahim Bey müfrezesi (Çolak İbrahim Bey).

Kumandan olarak da Ali Fuat Paşa, Geyve Boğazı civarından Adapazarı istikametinde ve Refet Paşa da Ankara’dan Beypazarı tarîkiyle Bolu istikametinde memur edildiler.

Hilâfet Ordusu

Efendiler, İzmit’te de Süleyman Şefik Paşa kumandasında, Hilâfet ordusu unvanını taşıyan bir hain kuvvet tahaşşüd ediyordu. Bunun bir kısım kuvveti de Bolu civarlarında Erkân-ı Harp Binbaşısı Hayri Bey kumandasında âsileri takviye etmişti. Bu kuvvetle beraber İstanbul’dan gönderilmiş birçok zâbitân da vardı.

Hilâfet ordusunun, Süleyman Şefik Paşa’dan sonra, belli başlı kumandanları Süvari Mirlivası Suphi Paşa ve Topçu Kaymakamlarından Senai Bey’di. İstanbul’da da suret-i mahsusada teşkil edilmiş bir erkân-ı harbiye heyeti vardı. Bu heyetin belli başlı rüesâsı da Erkân-ı Harp Miralayı Refik ve Erkân-ı Harp Kaymakamı Hayrettin Beylerdi.

Suphi Paşa hakkında küçük bir hatıramı nakledeyim: Suphi Paşa’yı Selânik’ten tanırdım. Ben kolağası, o daha o zaman mirliva ve süvari fırkası kumandanı idi. Aradaki rütbe farkına rağmen çok samimî arkadaşlığımız vardı. İlân-ı meşrûtiyette, ilk defa İştip havalisinde Cumalı namında bir yerde süvari manevraları yaptırmıştı. Diğer bazı erkân-ı harpler meyânında beni de tatbikat ve manevrada bulunmak üzere davet etmişti. Kendisi Almanya’da tahsil görmüş, çok mâhir bir binici idi. Fakat sanat-ı askeriyeyi anlamış bir kumandan değildi. Manevranın hitamında ben, salâhiyetim ve rütbem müsait olmadığı halde, Paşa’yı, umum zâbitân muvacehesinde acı bir tarzda tenkit etmiştim ve müteakiben “Cumalı Ordugâhı” isminde küçük bir eser de yazmıştım. Suphi Paşa, gerek alenî tenkidâtımdan ve gerek intişar eden bu eserimden pek meyus oldu. Kendi itirafı vechile kuvve-i maneviyesi kırıldı. Fakat şahsen bana gücenmedi. Arkadaşlığımız temâdi etti. İşte hilâfet ordusuna buldukları kumandan bu Suphi Paşa’dır. Paşa, bi’l-âhire Ankara’ya geldi. Seyahate çıkıyordum. İstasyonda çok kalabalık içinde bir birimize tesâdüf ettik. Kendisine ilk sualim şu oldu: “Paşam, niçin hilâfet ordusu kumandanlığını kabul ettin?” Suphi Paşa bir an tereddüt etmeksizin: “Size mağlûp olmak için.” cevâbını verdi.

Bu cevâbıyla anlatmak istiyordu ki bu vazifeyi bi’l-iltizâm kabul etmişti. Suphi Paşa böyle bir histe bulunabilir. Fakat hakikatte kumandayı deruhde ettiği zaman kuvvetleri zaten mağlûp edilmiş bulunuyordu.

Bolu, Düzce, Adapazarı ve İzmit havalisindeki bu isyan, bu defa 4 Haziran 336 tarihine kadar üç aydan fazla devam etti. Fakat bundan sonra, 29 Temmuz’da tekrar bir isyan oldu. Bundan sonra dahi bu havalide tamamen sakin kalınmış değildir. Mamafih, usât, bi’n-netice, kâmilen münhezim edilmiş ve rüesâsı, Türkiye Büyük Millet Meclisi’nin kanunlarına tevdî olunmuştur. Hilâfet ordusunun, Bolu civarında bulunan kısmı da münhezim edildi. Kumandanı Binbaşı Hayri ve zâbitleri Yüzbaşı Ali, Mülâzım-ı Evvel Şerefettin, Mülâzım-ı Evvel Hayrettin, Makineli Tüfek Zâbiti Mehmet Hayri, Tabur Kâtibi Hasan Lütfü, Cerrah İbrahim Ethem Efendiler diğer rüesâ-yı usât gibi muamele gördüler. Hilâfet ordusu da İzmit’ten İstanbul’a firâra mecbur edildi.

Yenihan, Yozgat ve Boğazlıyan isyanları

Efendiler, memleketin şimal-i garbî mıntıkasında âsilerle uğraşırken, memleketin ortasında Yenihan, Yozgat ve Boğazlıyan havalisinde de isyan başlıyor. Bu isyan hareketleri de şâyân-ı tezkârdır.

14 Mayıs 1920 tarihinde Postacı Nâzım ve Çerkes Kara Mustafa namında birtakım adamlar, otuz kırk kişi ile Yenihan’a tâbi Kaman karyesinde isyan ettiler. Bu hareket, mütezâyid bir şiddetle tevessü etti. Âsiler, 27/28 Mayıs 336 gecesi Çamlıbel’de bulunan bir müfrezemizi basarak esir ettiler. 28 Mayıs 336’da diğer bir kısım usât da Tokat civarında yürüyüş halinde bulunan bir taburumuza hücum ederek dağıttılar ve kısmen esir ettiler. Cür’etlerini arttıran âsiler, 6/7 Haziran 36 gecesi Zile’yi işgal ettiler. Oralardaki askerlerimiz Zile Kalesi’ne çekilerek müdafaa ettiler. Askerin erzak ve cephanesi tükendiğinden üç gün sonra usâta teslim oldular. Usât 23/24 Haziran 336’da da Boğazlıyan’a baskın yaptılar. Orada bulunan bir müfrezemizi dağıttılar. Amasya’da bulunan Beşinci Kafkas Fırkası, başında Cemil Cahit Bey olduğu halde, Usât aleyhine tahrik edildi. Ayıntap mıntıkasında bulunan Kılıç Ali Bey de bir millî müfreze ile bu havaliye celp edildi. Erzurum’dan Ankara’ya gelmekte olan bir Erzurum millî müfrezesi de o havalide terk olundu. 336 senesi Temmuz’unun evâsıtına kadar, bu usâtın takip ve tenkîli ile uğraşıldı. Yenihan isyanı, Orta Anadolu’nun diğer yerlerindeki erbâb-ı fesadı da harekete getirdi. Çapanoğullarından Celâl, Edip, Salih, Halit Beyler; Aynacıoğulları ve Deli Ömer çeteleri gibi birtakım eşkıyayı başlarına toplayarak 13 Haziran’da Yozgat civarında Köhne nahiye merkezini işgal etmek suretiyle isyan ettiler ve 14 Haziran’da da Yozgat şehrini işgal ederek büyük bir mıntıkaya hâkim oldular. Merkezi Sivas’ta olan Üçüncü Kolordu kuvvetleri ve o mıntıkada bıraktığımız millî kuvvetler gayr-i kâfi geldi. Eskişehir’den Ethem Bey müfrezesi ve Bolu havalisinden İbrahim Bey müfrezesi de Yozgat mıntıkasına sevk olundular.
Yozgat ve havalisinde usât tenkîl olunduktan sonra, oraya gönderilen müfrezelere, diğer mıntıkalarda vazife verildi. Fakat bu havalide umumiyetle sükûn teessüs edemedi.

7 Eylül 336’da Küçük Ağa, Deli Hacı, Aynacıoğulları denilen birtakım serseriler, Zile civarlarında; Kara Nâzım, Çopur Yusuf namında birtakım adamlar da Erbaa cihetlerinde tekrar faaliyete geçtiler. Bunlardan Aynacıoğulları üç yüz atlı kadar kuvvet toplayabilmişlerdi. Bu vaziyet üzerine İkinci Kuvve-i Seyyare namını alan İbrahim Bey müfrezesi, tekrar, bulunduğu Eskişehir mıntıkasından Yozgat’a vararak mahallî millî müfrezeler ve jandarma kuvvetleriyle müştereken Maden, Alaca, Karamağara, Mecitözü mıntıkalarında, muhtelif gruplar halinde, icrâ-yı mefsedet ve şekavet eden âsileri takip ve tenkîl etti. İbrahim Bey, âsilerin tenkîline ancak üç aydan fazla bir zamanda muvaffak olabildi.

Cenup hudutlarımızda olan hâdiseler

Efendiler, bu tarihlerde cenup mıntıkalarımızda da bizi ciddî bir surette meşgûl eden mühim isyanlar vukua geldi:

Milli Aşireti rüesâsı Mahmut, İsmail, Halil, Bahur, Abdurrahman Beyler cenupta düşmanlarla gizli temas ve irtibat tesis ettikten sonra, Siirt’ten, Dersim havalisine kadar, tekmil aşâirin reisi sıfatını takınarak o havaliye tahakküm ve riyâset dâiyesine kalkıştılar.

Fransızlar, 336 senesi Haziran’ının bidayetinde, Urfa’yı ikinci defa zapt etmek maksadıyla hareket ettikleri zaman Milli Aşireti de Siverek istikametinde ilerledi. Buna karşı, o havalide bulunan Beşinci Fırkamız memur edildi. Bu Fırka, o havalideki millî kuvvetlerimizle de takviye olundu. 19 Haziran 36 tarihinde, kıtaatımızın takibi altında cenub-ı şarkî istikametinde düşman mıntıkasına firâra mecbur edildi. Bu aşiret, bir müddet düşman mıntıkasında hazırlandıktan sonra, 24 Ağustos 336’da üç bin atlı ve develi ve bin kadar piyadeden ibaret bir kuvvetle tekrar arazimize geçti. Viranşehir civarına geldi. Âsiler, istimân etmek maksadıyla geldiklerini söyleyerek mahallî kumandanlarımızı iğfal ve tedbir almakta ihmale sevk ettiler. Bu sırada o civarda müteferrik bulunan müfrezelerimize hücum ederek, onları mağlûp ve 26 Ağustos 336’da Viranşehir’i işgal ettiler. Muhabere ve irtibatımıza mâni olmak üzere de o mıntıkadaki tekmil telgraf hatlarını kestiler.

Ancak, on beş gün sonra, Beşinci Fırka’nın Siverek, Urfa, Resülayn ve Diyarbekir’de bulunan kıtaattan gönderilen aksâm ve sadık aşiret kuvvetleri, âsileri mağlûp edebilmişlerdir. Takip olunan Milli Aşireti tekrar cenuba, çöle firâr eyledi.

Efendiler, cenupta Milli Aşireti isyanını itfâya çalışırken, Afyonkarahisar mıntıkasında Çopur Musa namında bir adam da başına topladığı kuvvetle askerleri firâra teşvik ve millete, askere gitmemeyi telkin ediyor. Çopur Musa 21 Haziran 336 tarihinde Çivril’i bastı. Gönderilen kuvvetler karşısında firâr ve Yunan ordusuna iltihak etti.

Konya İsyanı

Efendiler, Çopur Musa hadisesine takaddüm eden bir fesâd hareketi de Konya’da oldu. 5 Mayıs 336 tarihinde, Konya’da bir fesâd cemiyeti keşfolundu. Bu cemiyete mensup olanların ileri gelenleri tevkife başlandı. Bir gün sonra, tevkif edilmekte bulunan bu ileri gelenler, halkı da ifsâd ederek Konya içinde müsellah bir ictimâa teşebbüs ettiler. Bir kısım ahali de müsellahan hariçten gelerek hep beraber isyan ettiler. Konya’da bulunan kumandan, mâlik olduğu kuvvetlerle cesurâne hareket ederek usâtı dağıtmaya ve önayak olanları tevkif ve takibe muvaffak oldu.

Harp cephelerinin vaziyeti

Efendiler, Meclis’in açıldığı ilk günlerde, muhtelif cephelerin ne halde olduklarını da hep beraber bir defa daha tahattur edelim:

1) İzmir Yunan cephesi:

Malûm-ı âlinizdir ki Yunanlılar İzmir’e çıktıkları zaman, orada, On Yedinci Kolordu Kumandanı olarak, karargâhıyla bizzat Nadir Paşa bulunuyordu. Kuvvet olarak, Kaymakam Hurrem Bey kumandasında Elli Altıncı Fırka’nın iki alayı vardı. Bu kuvvet, bilhassa, Kolordu Kumandanı’nın emriyle, mukavemet ettirilmeksizin, büyük hakaretler altında, Yunanlılara teslim edilmiştir. Bu fırkanın bir alayı (172. Alay) Ayvalık’ta bulunuyordu. Kumandanı Kaymakam Ali Bey idi (Afyonkarahisar Mebusu Miralay Ali Bey’dir).

Yunan ordusu daire-i işgalini tevsi ederken, Ayvalık’a da asker çıkardı. Ali Bey, bu Yunan kuvvetine karşı, 28 Mayıs 335’te muharebeye girişti. Bu tarihe kadar, Yunan kıtaatı hiçbir tarafta ateşle mukabele görmemişti. Bilakis, bazı şehir ve kasabalar ahalisi tedhîş edilmiş, hükümet-i merkeziyenin emirlerine tevfîkan, rüesâ-yı memûrîn başta olmak üzere, Yunan kıtaatını heyet-i mahsusalarla istikbâl eylemişlerdi. Ali Bey’in, Ayvalık mıntıkasında muharebe cephesi teşkil etmesi üzerine, tedricen Soma’da, Akhisar’da, Salihli’de millî cepheler teşekküle başlamıştı.

5 Haziran 335 senesi bidayetinden itibaren, Miralay Kâzım Bey (Meclis Reisi Kâzım Paşa Hazretleri), Balıkesir’deki Altmış Birinci Fırka’nın kumandasını, vekâleten deruhde eylemişti. Muahharen Ayvalık, Soma, Akhisar aksâmından mürekkeb Şimal Cephesi Kumandanlığı’nı ifa eylemişti. Fuat Paşa’nın, Garp Cephesi Kumandanlığı’na tayinini müteakib Kâzım Bey’e, Şimal Kolordusu Kumandanlığı makam ve salâhiyeti verildi. Aydın havalisinde, İzmir’in işgalini müteakib, asker ve ahaliden bazı vatanperverân, Yunanlılara karşı müdafaa ve ahaliyi teşvik ve müsellah millî teşkilât tesis etmek için çalışıyorlardı. Bu meyânda, İzmir’den tebdil-i nam ve kıyafet ederek o havaliye gitmiş olan Celâl Bey’in (İzmir Mebusu Celâl Bey’dir), gayret ve fedakârlığı şâyân-ı tezkârdır. 15/16 Haziran 335 gecesi, Ali Bey’in Ayvalık’tan gönderdiği kuvvetler, Bergama’daki Yunan kuvâ-yı işgaliyesini bir baskınla bertaraf etmişlerdi. Bu baskına, Balıkesir ve Bandırma’dan gönderilen kuvvetler de kısmen iştirak etmişti. Bu vaka üzerine, Yunanlılar, müteferrik ve zayıf müfrezelerini geri çekip toplamak lüzumunu hissettiler. Bu meyânda Nazilli’yi de tahliye eylediler. Bu sebeple, Aydın’da da hazırlıkta bulunurken, etraftan toplanan ahali kuvvetleri bunları tazyike başladı. Yunanlılarla ahali beyninde şiddetli bir müsaademe vuku buldu. Neticede, Yunanlılar, Aydın’ı da tahliye edip çekildiler.

Bu suretle, 335 senesi Haziran evâsıtında, Aydın cephesi de teşekkül etti. Bu mıntıkada bulunan Elli Yedinci Fırka’nın Kumandanı Miralay Mehmet Şefik Bey ve Fırka Topçu Kumandanı Binbaşı Hakkı Bey, alay kumandanlarından Binbaşı Hacı Şükrü Bey ve millî kuvvetlerin başında Yörük Ali Efe, Demirci Mehmet Efe vardı. Bi’n-netice, Demirci Mehmet Efe, vaziyete hâkim olarak Aydın Cephesi Kumandanlığı’nı şahsında takarrür ettirdi, bi’l-münâsebe arz etmiştim ki bi’l-âhire oraya gönderdiğim Miralay Refet Bey (Refet Paşa) dahi, Demirci Mehmet Efe’nin kumandanlığını kabul eylemiştir.

Efendiler, İzmir’in muhtelif cephelerinde teessüs eden ve tedricen zâbitân ve kıtaat-ı askeriye ile takviyeye çalışılan, millî cephelerin iaşeleri, esaslı olarak doğrudan doğruya o menâtık ahalisi tarafından temîn olunuyordu. Bunun için de geri mıntıkalarda, millî teşkilât yapılmıştı. Bu vazifenin, ahaliden hükümete intikali, Büyük Millet Meclisi Hükümeti’nin teşekkülünden sonra temîn olunabilmiştir.

2) Cenup Fransız cephesi:

a) Doğrudan doğruya Adana mıntıkasında, Fransız kıtaatına karşı, Mersin, Tarsus, Islahiye mıntıkalarında ve Silifke havalisinde millî kuvvetler teşekkül etmiş ve çok cesurâne faaliyete geçmişlerdi. Şarkî Adana mıntıkasında, Tufan Bey unvanıyla hareket eden Yüzbaşı Osman Bey’in kahramanlıkları kayda şâyândır. Millî müfrezeler; Mersin, Tarsus, Adana şehirlerinin medhallerine kadar tesis-i hâkimiyet ettiler. Pozantı’da Fransızları muhasara ve ricâta mecbur ettiler.

b) Maraş’ta, Ayıntap’ta, Urfa’da ciddî muharebat ve müsademât oldu. Neticede işgal kuvvetleri, buralardan çekilmeğe mecbur edildiler. Bu muvaffakiyetlerin ihrâzında başlıca âmil olan Kılıç Ali ve Ali Saip Beylerin isimlerini yâd etmeyi vazife addederim.

Fransız işgal mıntıkalarında ve cephelerinde millî kuvvetler, her gün daha esaslı bir surette taazzuv ediyorlardı. Millî kuvvetler, nizamiye kıtaatıyla da takviye olunmaya başlanmıştı. İşgal kuvvetleri, her taraftan sıkı ve şedâd bir surette tazyik ediliyordu.

Efendiler, bu vaziyet üzerine Fransızlar, Mayıs 336 ibtidâlarından itibaren bizimle temas ve müzakere aradılar. Evvelâ; Ankara ’ya İstanbul ’dan bir binbaşı ile bir sivil geldi. Bu zevât İstanbul’dan evvelâ Beyrut’a gitmişler; sâbık Van Mebusu Haydar Bey bunlara delâlet ediyordu. Bu mülâkat ve mükâlemâtımızdan esaslı bir netice çıkmadı. Fakat Mayıs nihayetlerine doğru, Suriye Fevkalâde Komiseri namına hareket eden Mösyö Duquest namında bir zatın riyâsetinde, bir Fransız heyeti Ankara’ya geldi. Bu heyetle yirmi günlük bir mütareke yaptık. Bu muvakkat tatil-i muhâsamât ile biz, Adana mıntıkasının tahliyesine bir mukaddeme ihzârını istihdâf ediyorduk.

Efendiler, bu Fransız heyetiyle yaptığım yirmi günlük mütareke, Büyük Millet Meclisi’nde bazılarının itirazatına uğradı. Halbuki, benim bu mütarekeyi kabul etmekle temîn etmek istediğim noktalar şunlardı:

Evvelâ, Adana mıntıka ve cephelerinde bulunan ve kısmen askerle de takviye olunan millî kuvvetleri, sükûnetle tanzim ve tensîk etmek istiyordum. Millî kuvvetlerin bu fâsıla-i müsademâtta dağılmaları ihtimalini de nazar-ı dikkate alarak terk-i muhâsamât tebliğini de bazı tedâbîrle beraber emrettim. Bundan başka, Efendiler; mühim addettiğim siyasî bir faydayı da istihsal etmek istiyordum. Büyük Millet Meclisi ve Hükümeti, henüz İtilâf Devletlerince bi’t-tabi tasdik edilmemişti. Bilakis, memleket ve milletin mukadderâtına müteallik mesâilde, İstanbul’da Ferit Paşa Hükümeti’yle münasebet ve muamelede bulunmakta idiler. Bu itibarla, Fransızların İstanbul Hükümeti’ni bir tarafa bırakıp Ankara’da bizimle müzakerede bulunmaları ve herhangi bir meselede itilâf eylemeleri, o gün için temîni mühim siyasî bir nokta idi. Bu mütareke müzakeresinde, hudûd-ı milliyemiz dahilinde olup Fransızlar tarafından taht-ı işgalde bulunan menâtıkın, kâmilen tahliyesini vâzıh ve kat’î olarak dermeyan ettim. Fransız murahhasları, bu hususta salâhiyet almak üzere Paris’e gitmek mecburiyetini ileri sürdüler. Yirmi günlük mütareke, nev’ân-mâ daha esaslı bir itilâf yapmak için salâhiyet istihsaline zaman bırakmak gibi telâkki edildi. Efendiler, bu müzakere ve mükâlemelerimizden bende hâsıl olan intıbâ, Fransızların Adana ve havalisini tahliye edecekleri merkezinde idi. Bu mütâlaa ve kanaatimi, Meclis’e ifade etmiştim. Gerçi Fransızlar, mütareke müddeti hitam bulmadan Zonguldak’ı işgal etmek suretiyle itilâfın yalnız Adana mıntıkasına ait olduğunu göstermek istemişlerse de biz bu hareketi mütarekenin feshini mûcib addettik. Fransızlarla anlaşmamız bir müddet teehhür etti.

İstanbul Ankara ile temas arıyor ve bu teması Nurettin Paşa temîne çalışıyor

Muhterem Efendiler,

9 Mayıs 336 günü Meclis’te hafî celse halinde izâhât verirken ve Fransız memurları ve heyetleri tarafından temas ve irtibat arandığını beyan ederken, mebuslardan biri, (hatıramda yanılmıyorsam, Çorum Mebusu merhum Fuat Bey) birkaç günden beri güya İstanbul, bizim ile anlaşmak istiyormuş, bu hususta ma’lumât verir misiniz? diye bir sual tevcîh etti.

Fi’l-hakika, o tarihten dört beş gün evvel, İstanbul’da, Leon isminde birisi Çanakkale üzerinden bizi aramıştı. Ankara’yı bulduktan ve bizim burada bulunduğumuzu anladıktan sonra dediler ki “söyleyeceğimiz şeyler gayet mühimdir. Onun için muhabereyi geceye ta’lîk edelim. Ordu merkezleri de aradan çekilsinler.” O gece görüşmediler. Fakat bir iki gece sonra tekrar aradılar. Bu defa karşımıza çıkan muhataptan, İzmir Vali-i Sâbıkı Nurettin Paşa imzasıyla bir telgraf verildi. Bu telgrafname muhteviyâtı şöyle idi: “Ben, iki arkadaşımla beraber, İstanbul’un sizinle anlaşmasına tavassut etmeyi menâfi-i vataniyeden addederim. Buradaki hükümet ve İngilizler buna muvafakat ettiler. Sizin de cevâb-ı muvafakatinize intizâr ederiz.” Nurettin Paşa, telgrafını Heyet-i Temsiliye Riyâseti’ne tevcîh ediyordu. Türkiye Büyük Millet Meclisi’nin ve Hükümeti’nin teşekkül ve icra-yı faaliyete başladığından ve Büyük Millet Meclisi’nin mevcudiyet ve meşrû’iyetini teyid eden Hıyanet-i Vataniye Kanunu’ndan bîhaber görünüyordu. Nurettin Paşa’nın telgrafını, Müdafaa-i Milliye Vekili bulunan Fevzi Paşa Hazretlerine havale ettim. Müşarünileyh, Nurettin Paşa’ya cevap verdi. Bu cevâbında dedi ki “Telgrafınızı Heyet-i Temsiliye Riyâseti’ne keşîde etmekle henüz vaziyet-i hakikiyeye ıttılâ peyda edememiş olduğunuz anlaşılıyor.” ve vaziyeti izah ettikten sonra “İstanbul’da hangi makam, Ankara’da hangi makamla görüşmek istiyor.” dedi. Bu telgrafa imzasız gelen cevapta “telgrafnameyi yazan zevât şimdi burada değildir. Bunu bıraktılar, gittiler. Yarın saat onda size ma’lumât veririz.” deniliyordu. Bundan sonra Nurettin Paşa, ikinci defa olarak yine mürâcaat etti. Bu defa, “telgraf muhhaberâtıyla anlaşmak imkânı olmadığından, tarafınızdan sahib-i salâhiyet bir heyeti İstanbul’a gönderin, görüşelim ve anlaşalım” diyordu.

Efendiler, biz de cevâben dedik ki “pek doğrudur, hakikaten telgrafla anlaşmak mümkün değildir, fakat siz Mudanya’ya geliniz ve ne vakit gelebileceğinizi de bildiriniz. Bizim tarafımızdan da orada sahib-i salâhiyet zevât hazır bulunur. Bursa’ya da icap eden talimat verildi.” Ondan sonra, bir daha mürâcaat vâki olmadı. Hoca Müfit Efendi (Kırşehir), “Acaba hakikaten Nurettin Paşa mı idi” diye sordu. Ben de “Evet! Hakikaten Nurettin Paşa” cevâbını verdim.

Efendiler, Nurettin Paşa vasıtasıyla, İstanbul’un vuku bulan bu mürâcaatının, Anzavur’un Balıkesir mıntıkasında mağlûp edildiği ve Bolu’da muvaffakiyet istihsaline başlandığı günlere tesâdüf ettiğini de kayıt ve işaret etmeliyim.$kitap$, 1997) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 38, $kitap$Nurettin Paşa Ankara'da$kitap$, $kitap$Efendiler, Nurettin Paşa’dan bir daha telgraf almadık. Fakat kendisi, Diyarbekirli Kâzım Paşa ile beraber, 336 senesi Haziran’ı evâsıtında Ankara’ya geldi. Bizimle teşrik-i mesâi etmeden evvel bazı meseleler hakkında nokta-i nazarımızı anlamak istediğini dermeyan etti.

Bu noktalar şunlardı:

Birincisi, makam-ı hilâfet ve saltanata karşı tasavvur ve nokta-i nazarımız;

İkincisi, Bolşeviklik hakkındaki nokta-i nazarımız;

Üçüncüsü, İtilâf Devletleri’ne karşı, bilhassa İngilizlere karşı dahi muharebeye karar verip vermediğimiz meselesi idi.

Mülâkat, Ziraat Mektebi’ndeki karargâhımızın bir odasında gece vâki oldu. Bu mülâkatta, Nurettin Paşa ile beraber gelen Kâzım Paşa’dan başka, Fevzi ve İsmet Paşalar da hazır bulunuyorlardı. Nurettin Paşa birinci, ikinci suallere aldığı cevapları pek tatmînkâr bulmadı. Fakat bilhassa üçüncü sualin cevâbı, uzun ve hararetli münakaşatı intâc etti. Çünkü biz demiştik ki maksadımız, hudûd-ı milliyemiz dahilinde tamamiyet-i mülkiyemizi ve milletin istiklâl-i tâmmını temîn etmektir. Buna mâni olmak üzere karşımıza çıkacak olan kuvvet, kim ve ne olursa olsun, behemehâl çarpışırız ve muvaffak oluruz. Bu husustaki karar ve kanaatimiz, kat’îdir. İşte Nurettin Paşa, bir türlü buna kani ve razı olamıyordu. Nihayet kendisine dedik ki bu müdâvele-i efkârı kabul etmekle yeni kanaat ve kararlar almak mevzu-i bahis değildir. Sen, bugüne kadar milletin tebellür etmiş, tahakkuk etmiş kanaatlerine tâbi olacaksın! Ondan sonra, kendisine verebileceğimiz münasip bir vazife mevzu-i bahis edildi. Kendisinin, Konya Valisi vazife-i mülkiyesi ve Konya Havalisi Kumandanı unvanıyla Yunan cephesinin cenubundaki mıntıkanın kumandanı olmasını tensîb ettik. Asıl garp cephesi için, kumandan olarak Ali Fuat Paşa’yı, 18 Haziran 336’da memur eyledik.

Efendiler, o günlerde, Yunan cephesinde düşmanın bazı hazırlıkları mahsûs olduğundan cephede hassasiyet ziyadeleşti. Bu münasebetle, Nurettin Paşa’nın memuriyetini intâc ve kendisini mahall-i memuriyetine i’zâm edemeden müstacelen garp cephesine hareketim icap etti. Nurettin Paşa’nın tavzîfi muamelesinin ikmâlini, Erkân-ı Harbiye-i Umumiye Reisi bulunan İsmet Paşa’ya terk ettim. Fi’l-hakika düşman, bütün cephe üzerinde taarruza geçmişti. Bizim kıtaatımız çekiliyorlardı. Nurettin Paşa, cephedeki gayr-i müsait vaziyeti anlayınca İsmet Paşa’ya vazife kabul edebilmek için birtakım şartların, hükümetçe taht-ı karara alınması lüzumundan bahsetmiş. O şartlara göre hükümet, memleketin idâresinde ve mühim mesâilde esaslı ve kat’î karar almadan evvel Nurettin Paşa’nın mütâlaa ve muvafakatini istihsale mecbur olacaktır. Çünkü Büyük Millet Meclisi Hükümeti’ni teşkil edenler Tevfik Paşa ve emsali gibi sinn-i Kemâlde mücerreb zevât olmayıp, genç birtakım kimseler imiş. İsmet Paşa, şâyân-ı istiğrâb bulduğu bu zihniyet ve teklifi, der-akab şifre ile bana bildirdi. Ben de Nurettin Paşa’nın kendisine vazife teklif ettiğim zaman söylemediği bu mütâlaayı, vaziyet-i umumiyenin buhran kesbetmesi üzerine ortaya atmasını mânidar buldum ve İsmet Paşa’ya verdiğim cevapta kendisine vazife verilmemesini emrettim. Nurettin Paşa’nın, Yunan taarruzu başladıktan iki gün sonra bana gönderdiği bir tezkeresi muhteviyâtını, şâyân-ı dikkat bulmuştum. Arzu buyurursanız bu tezkereyi aynen heyet-i âliyenize okuyayım:

Efendim hazretleri;

Tayin edilmiş olduğum kumandanlıktan ve vilâyetten suret- i infisâlimi ve keyfiyet-i azlin tarz-ı tebliğini hakaret telâkki ettim. Bir recül-i devlet tarafından dermeyan edilen vatanî bir fikir ve mütâlaanın münakaşasına değil, hatta istimâına bile rağbet ve tenezzül edilememesini ve alâkadar Büyük Millet Meclisi’nin ve heyet-i icrâiyesinin istihsal-i ârâsına kadar bile intizâr ve tahammül edilmeyerek veyahut belki buna lüzum görülmeyerek iki veya üç zat gibi aza-yı mahdûdenin fikir ve arzularıyla bu yolda muâmelât icrasında beis görülmemesini ve binâen-alâ-zâlik memleketin, eğer yanılmıyorsam bu zihniyetle sevk ve idâresini, millet ve vatan için mûcib-i tehlike ahvâlden görmekte bulunduğumun arzına müsaade-i riyâset-penâhîlerini ricâ ederim.

Şerâit-i hâzıra ile vazife kabulünü mahzurdan sâlim ve teşrik-i mesâiyi faydalı göremediğim için, memleketim olan Bursa’da ikamet etmek üzere ilk tren ile Ankara’dan avdet olunacağını berâ-yı ma’lumât ve makam-ı vedada arz eylerim efendim hazretleri.

Efendiler, benim bu tezkereye verdiğim cevap da, aynen şu idi:

24 Haziran 335 tezkere-i vâlâları cevâbıdır:

Bahis buyurulan kumandanlık ve vilâyet vezâifi, henüz Müdafaa- i Milliye ve Dahiliye Vekâletlerince resmen zât-ı âlilerine tevdî ve tebliğ edilmemişti. Binâenaleyh, ne tayininiz ne infisâliniz vâki değildir. Yalnız, zât-ı âlinize vazife tevdîi tasavvur ve bu hususta rey ve muvafakatınız istimzâc edilmiş idi. Keyfiyet-i tayin, henüz takarrür ettirilmemiş olduğu bir sırada Erkân-ı Harbiye-i Umumiye vesâtetiyle ıttılâ hâsıl olan efkâr ve kanaatinizdeki tereddütleriniz üzerine, Heyet-i Vekilece tayininizden sarf-ı nazar edilmesi karar-gîr oldu. Böyle bir kararı tespit için zan buyurduğunuz gibi Büyük Millet Meclisi’nin heyet-i umumiyesine arz-ı keyfiyet, kavânîn-i mevcude ve mevzua icâbatından değildir. Bursa’ya azîmet ve orada ikametiniz meselesine gelince, müntesib bulunduğunuz meslek-i askerî dolayısıyla bu bâbda Müdafaa-i Milliye Vekâlet-i Celîlesine ale’l-usul mürâcaat buyurmanız lüzumu tebliğ olunur efendim.

Nurettin Paşa Bursa’ya değil, fakat Taşköprü’ye gitmiş ve uzun müddet orada kalmıştır. Bundan sonra da kendisine, tekrar birkaç vaziyette temas edeceğiz. O vaziyetleri de sırasında lüzumu derecede izah edeceğim.

Türkiye Büyük Millet Meclisi Hükûmeti'nin mesâil-i hariciye hakkında ilk verdiği karar: Moskova'ya bir heyet i'zâmı

Efendiler, teşekkül eden Türkiye Büyük Millet Meclisi Hükümeti’nin, mesâil-i hariciye hakkında ilk verdiği karar, Moskova ’ya bir heyet i’zâmı olmuştur. Heyet, Hariciye Vekili Bekir Sami Bey’in riyâsetinde idi. İktisat Vekili Yusuf Kemal Bey aza bulunuyordu. 11 Mayıs 1920’de Ankara’dan hareket eden heyetin esas vazifesi Rusya ile irtibat tesis etmekti. Rusya’nın, hükümetimizle akdedeceği muâhedenin bazı esâsâtı, 24 Ağustos 336-1920’de parafe edilmiş olmakla beraber, vaziyetin icabı olarak itilâf mümkün olamayan bazı noktalardan dolayı teehhür etmiştir. Moskova Muâhedesi namıyla yâd olunan vesika-i düveliyenin imzası, ancak 16 Mart 337-1921’de mümkün olabilmiştir.

Muhterem Efendiler, memleket dahilinde yer yer zuhûr eden dahilî isyanları takip etmekte gecikmeyen ilk umumî Yunan taarruzu, nazarımızı tekrar garba tevcîh ettirecektir.

İlk umumî Yunan taarruzu

Yunanlılar, 22 Haziran 336’da Milne hattından umumî taarruza geçtiler. Kuvvetleri altı fırkaya bâliğ olmuş bulunuyordu. Üç fırka ile iki koldan Akhisar-Soma istikametinde, iki fırka ile Salihli istikametinde; bir fırka ile de Aydın cephesinden taarruz ettiler. Düşmanın şimal kolu, 30 Haziran 336’da Balıkesir’e girdi ve süvarileri 2 Temmuz 336’da Kirmasti ve Karacabey’i işgal etti. Bu düşman karşısında bulunan Altmış Bir ve Elli Altıncı Fırkalarımız, Uluabat Köprüsü’nü tahrip ederek Bursa istikametine çekildi. Düşman, takibe devam ederek Bursa’yı da işgal etti ve ileri hatlarını Dimboz-Aksu hattına kadar sürdü. Bunun karşısındaki kuvvetlerimiz fazla sarsıldı. Eskişehir’e kadar çekildi. Bu harekât esnasında İngilizler, 25 Haziran 336 Mudanya’ya ve 2 Temmuz 336’da da Bandırma’ya birer müfreze çıkardılar.

Salihli istikametinde şarka ilerleyen iki Yunan fırkası da 24 Haziran’da Alaşehir’e girdi. Ve bi’l-âhire ilerleyerek 29 Ağustos’ta Uşak’ı zapt etti ve Dumlupınar sırtları elimizde kalmak üzere bu mıntıkaya kadar ilerledi. Bu düşman karşısında bulunan Yirmi Üçüncü Fırka ve millî kuvvetlerimiz, çok zayiata ve zaafa uğradı!... Aydın’dan ilerleyen bir Yunan kolu da Nazilli’ye kadar geldi.

Bu harekât esnasında, fırkalarımızın kadro halinde ve mühimmâtsız oldukları ve takviyelerine de henüz imkân olmadığı malûmunuzdur.

Efendiler, bizzat Eskişehir’e ve oradan ileri mıntıkalara gittim. Gerek orada ve gerek diğer menâtıkta bulunan kuvvetlerimizin tensîk ve tanzimini emrettim. Yeniden, düşman karşısında muntazam kumandaya tâbi cepheler tesisini temîn eyledim.

Yunan taarruzu karşısında millî cephelerin bozulması üzerine mecliste şiddetli ta'rîzât ve tenkidât

Efendiler, Yunan taarruzu ve millî cephelerin bozulması, Meclis’te büyük buhranı ve şiddetli ta’rîzât ve tenkidâtı mûcib oldu.

Büyük Millet Meclisi’nin 13 Temmuz 336 günü, 41. ictimâında, taksirât ve idâresizliklerinden dolayı Bursa Kumandanı Bekir Sami ve Valisi Hacim Muhittin Beylerin ve Alaşehir Kumandanı Âşir Bey’in ne için bir divana tevdî edilmediklerinden dolayı Erkân-ı Harbiye-i Umumiye Riyâseti’nden ve Dahiliye Vekâleti’nden istîzâh takrirleri okundu.

Bu takrir sahibi, Afyonkarahisar Mebusu Mehmet Şükrü Bey’di. Sinop Mebusu Hakkı Hâmi Bey’in de serian tecziye hususundaki ısrarı “bravo” sesleriyle karşılanıyordu. Sahib-i takrir olan Mehmet Şükrü Bey’in; “biz mes’ûl edildiğini görmek istiyoruz” feryâdı üzerine istîzâh kabul ediliyor. İstîzâh günü olarak tespit edilen 14 Ağustos 336’da Erkân-ı Harbiye-i Umumiye Reisi cevap verdi. Fakat bir türlü kanaat ve sükûnet hâsıl olmuyordu. Karahisar Mebusu Şükrü Bey “anket” istiyor. Diğer bir hatip, bazı zâbitân ve kumandanların tecziyeleri tabii olduğundan bahsederek müteaddit misâller ta’dâd ediyor, diğer bir hatip, asker ricât ederken bir kumandanın otuz altı deve eşya götürmüş olduğunu söylüyor, başka bir hatip de Yunan ordusunun kısa bir zaman zarfında Akhisar’dan Marmara sahillerine varıncaya kadar, bütün şehirler ve köyleri yıldırım sür’atiyle istilâ eylediğinden bahsederek, Bursa felâketi dolayısıyla uğramış olduğumuz müthiş ziyan, cihan nazarında Anadolu’da müdafaa denilen şeyin bir göz korkuluğu olduğuna umumî bir zehâb uyandırmıştır diyor ve mutantan hezimetin mes’ûllerinin tecziyesini talep ediyordu.

Efendiler, uzun ve hararetli devam eden münakaşata, benim de karışmam icap etti. Vâki olan elîm vaziyette, Meclis’in teessür ve alâkasını takdir ettikten sonra, efkârı ve hissiyâtı tatmîn maksadıyla beyânât ve izâhâtta bulundum. Benim sözlerime karşı da vuku bulan ufak tefek ta’rîzlere cevap verdikten sonra, izâhât-ı umumiye kâfi görüldü.

Efendiler, tafsilâtını zabıt ceridelerinde mütâlaa buyurduğunuz bu hararetli müzakereden evvel, 26 Temmuz 336 günü de hafî bir celsede, buna mümâsil bir müzakere cereyân etmişti. Orada da uzun izâhâtta bulunmaya mecbur olmuştum. Çünkü teessür ve teellüm neticesi olarak yapılmakta olan tenkitlerde ve tekliflerde, bu mağlûbiyetin esbâb ve avâmil-i hakikiyesi, sanki unutulmuş gibi idi. Bütün felâketin müsebbibi olmak üzere, daha teşekkül ve deruhde-i mes’ûliyet edeli iki ay olmayan Heyet-i Vekile’yi mes’ûl etmek istihdâf olunuyordu. Bir seneyi mütecâviz bir zamandan beri, Yunan ordusunun İzmir mıntıkasında yerleşmiş ve mütemâdiyen hazırlanmakta bulunmuş olduğu ve buna mukabil İstanbul hükümetlerinin ordumuzu mütemâdiyen meflûc edecek esbâb ihzârıyla meşgûl olduğu ve milletin kendiliğinden teşkil edebildiği millî kuvvetleri inhilâl ve imhâ ettirmeye sâi olmaktan başka bir şey yapmadığı asla düşünülmüyordu. Eğer, bu bir sene zarfında Yunan kuvvetleri karşısında, az çok bir vaziyet vücuda getirilmiş idi ise bunun da beş on fedakârın kendiliğinden vuku bulmuş olan azim ve gayretleri mahsulü olduğunu nazar-ı insafa almak istemiyorlardı. Harekât-ı askeriyeyi, vaziyet-i hakikiyeye vâkıf olarak ve icâbat-ı askeriye nazar-ı dikkatte tutularak mütâlaa ve tetkik eden yoktu. Söylenilen sözler, ya hiss-i hamiyet galeyânıyla veyahut zaaf-ı kalb eseri olarak feryâd ü figan halinde dermeyan ediliyordu. Söz söyleyenler içinde, ender olmakla beraber, akide-i milliye ve merbûtiyet-i vataniyesi meşkûk olanlar dahi vardı.

Bu mevzu-i bahis ettiğimiz celse-i hafiyede, uzun beyânâtım meyânında bilhassa demiştim ki: “Felâket başa gelmeden evvel, onun esbâb-ı mânia ve müdafaası düşünülmek lâzımdır. Geldikten sonra teellümün faydası yoktur. Yunan taarruzu vâki olmadan evvel, vukuu kuvvetli ihtimal dahilinde idi. Eğer, buna mâni esbâb ve tedâbîr ittihâz edilememiş ise, bunun mes’ûliyeti, Türkiye Büyük Millet Meclisi’ne ve onun Hükümeti’ne ait olamaz. Büyük Millet Meclisi Hükümeti’nin mevki-i mes’ûliyete geldiğinden beri almaya başladığı tedbirler, bir sene evvelinden beri İstanbul hükümetleri tarafından, bütün milletle beraber ve ciddiyetle alınmaya başlanmak lâzımdı. Bazı kuvvetlerin cepheden alınıp dahilî isyanların bastırılmasına memur edilmesi, Yunan kuvvetleri karşısında bulundurulmasındaki faydadan daha mühim ve zarurî idi ve elân da öyledir. Gerçi Bursa’da terki zarurî olan bir fırka, Adapazarı isyan mıntıkasına sevk olunan iki fırka, Hendek’te inhilâl eden bir fırka, yani dört fırka; Zile, Yenihan mıntıkasında usâtla uğraşan bir fırka ve bütün bu nizamiye kuvvetlerine muâvenet eden millî müfrezeler, cephede bulundurulabilseydiler, ihtimal düşman taarruzu bu derece terakki edemezdi. Fakat, memleketin sükûneti, milletin emel-i halâsı noktasında, vahdet ve tesanüdü temîn olunmadıkça, haricî bir düşmanın pây-ı istilâsını durdurmaya çalışmak ne kabildir ve ne de bundan esaslı bir faide ve netice me’mûldür. Ancak, memleket ve milletçe, dediğim vaziyet muhafaza edilirse, düşmanın herhangi bir zamandaki muvaffakiyeti ve bunun neticesi olarak fazla arazi işgali, muvakkat olmak mahiyetinden kurtulamaz. Vahdette ve emelde azim ve ısrar eden millet, mağrur ve mütecâviz her düşmanı, evvel ve âhir gurur ve tecavüzünde nâdim kılabilir. Onun için, dahilî isyanları bastırmak, Yunan taarruzunu tevkif etmekten elbette daha mühimdir. Zaten, cepheden dahilî isyanlara karşı kuvvet tefrîk edilmemiş olsaydı dahi neticenin başka türlü olabileceğini farzetmek müşkildir. Meselâ düşman, şimal cephesine üç fırka ile tecavüz etti. Bizim orada, cephe ile mütenâsib kuvvetimiz yoktu. Filân noktada, filân derede, filân köydeki kuvvetimiz veya oradaki zâbit veya kumandanımız, düşmanın geçmesine müsaade etmeseydi, bu felâket başımıza gelmezdi tarzında feryâd etmekte mâna yoktur. Tarihte yarılmamış ve yarılmayan cephe yoktur. Bâ-husûs, mevzu-i bahis olan cephe, tahsis olunan kuvvetle tamamen mütenâsib dar bir cephe olmayıp da böyle yüzlerce kilometre imtidâdında bulunursa, bu cephenin şurasında ve burasında bulunan zayıf bir kuvvetin, ilânihaye müdafaasını kabul etmek bütün tasavvurât ve muhakemâtı hataya sevk eder. Cepheler delinebilir, buna karşı tedbir, delinen kısmı derhal kapamaktan ibarettir. Bu ise cephe üzerindeki kuvvetlerden mâadâ geride, ihtiyatta kuvvetli kademeler bulundurmakla mümkündür. Halbuki, Yunan ordusu karşısındaki millî cephemiz bu vaziyet ve bu kuvvette mi idi? Bütün Garbî Anadolu vilâyetlerimiz, Ankara ve havalisi dahil olduğu halde, daha doğrusu bütün memlekette, kuvvet denilecek bir cüz’-i tâm bırakılmış mı idi?

Ciddî teşkilât-ı askeriye yapabilmek için ve bunda imkân-ı muvaffakiyet temîn edebilmek için zaman şarttır

Muharebe hatlarına mücâvir köyler ahalisinin yapabileceği müdafaadan, hayalî neticelere intizâr etmek makul olamaz. Memleketin bütün kuvvet menâbiinden istifade şerâit ve salâhiyetine mâlik olduktan sonra dahi ciddî teşkilât-ı askeriye yapabilmek için ve bunda imkân-ı muvaffakiyet temîn edebilmek için, zaman şarttır. Bursa’da Bekir Sami Bey’in emrine tevdî edilen kuvvetin esası, İzmir’de tüfek attırılmaksızın Yunanlılara teslim edilen ve Yunan gemileriyle Mudanya’ya çıkarılan iki alay kadrosu değil miydi? Bu kuvvetin tebdil-i maneviyeti için İstanbul hükümetleri herhangi bir tedbir almışlar mıydı? İstanbul hükümetleri değil miydi ki Balıkesir’de, müdafaaya çalışan kuvvetlerimizin Yunan taarruzundan evvel, Anzavur’u arkalarına saldırdı. Yine İstanbul Hükümeti ve halife ve pâdişâh değil miydi ki Yunan cephesinde kullanılacak nisbeten kuvvetli bir fırkayı, Yirmi Dördüncü Fırka’yı Hendek-Düzce yolunda hilâfet ordusu ve usât grupları tarafından ızlâl ederek dağıtmış ve kumandanlarını şehit ettirmişti.

Mukadderât-ı memleket mes’ûliyetini yeni deruhde etmiş olan Heyet-i Vekile, bu tarihteki şerâite göre seferberlik yapabilmeyi acaba düşünebilir miydi? Memleketin adeta baştan başa halifenin fetvâsı hükmünü infaza sevk ve icbâr olunduğu bir sırada, milleti askere davet etmek câiz ve mümkün görülebilir miydi? Bundan başka, bütün milleti silâh altına davet etmeden evvel, silâh miktarını ve mevcut silâhı, hâl-i faaliyette tutâbilmek için cephane ve para miktarları, menbaları düşünülmek zarurî değil miydi? Vaziyeti muhakeme ederken ve tedbir düşünürken, acı olsa da hakikati görmekten bir an fâriğ olmamak lâzımdır. Kendimizi ve biribirimizi aldatmak için lüzum ve mecburiyet yoktur. Biz, vaziyetin ve cephelerin ihtiyâcâtından gafil değiliz. Her taraftan, namıma nâmütenâhi telgraflar gelmektedir: “Kuvâ-yı muntazama-i muazzama sevk ediniz”; “şu kadar cephane gönderiniz”, “bunlar gelmezse burada mağlûp oluruz” denilmekte ve tehlike ve ateş içinde bulunmaktan mütehassıl heyecan sevkiyle acı lisanla izah-ı hal edilmektedir. Bizim vazifemiz ve vaziyetimiz, onların teessür ve heyecanına iştirak ederek umûmun kuvve-i maneviyesini kırmak değildir, bilakis onlara metânet ve sebât ve ümit verecek tarzda hareket etmektir.

Bundan sonra, elbette vaziyetler değişecek ve bütün memleket ve millete cidden ümit ve emniyet bahşedecek tedbirler tatbik olunacaktır. Artık, buna mâni kalmamıştır. Heyet-i icraiye, bir kısım tevellüdlüleri silâh altına da celp edebilecektir.”

Yeşilordu

Muhterem Efendiler,

Bazı mübhem mesâilin kolaylıkla izahına medâr olacağını zannettiğim için heyet-i âliyenize, bir “Yeşilordu”dan bahsedeceğim:

Türkiye Büyük Millet Meclisi’nin ve Hükümeti’nin teessü-sünden sonra Ankara ’da, “Yeşilordu” namı altında, bir cemiyet teşekkül etti. Bu cemiyetin ilk müessisleri, pek yakın ve ma’lûm arkadaşlardı. Maksad-ı teşkili izah için, dahilî isyanları ve bu isyanlara karşı gönderilen nizamiye kuvvetlerinin ve millî müfrezelerin gösterdikleri bazı vaziyet ve manzaraları tahattur etmek icap eder. Usât, nizamiye efrâdına halifenin fetvasından, pâdişâhın askerliği affettiğinden, Ankara’daki hükümetin gayr-i meşrû’iyetinden bahsederek onları sühûletle iğfal ettikleri mükerreren görüldü. Fi’l-hakika, birçok yerlerde bazı nizamiye efrâdı, usâtla müsaademe etmeksizin, bilakis silâhlarını bırakarak köylerine, memleketlerine savuşuyorlardı. Millî müfrezelerin inkılâb maksadını daha sühûletle anladıkları ve usâtın iğfâlâtına kapılmadıkları anlaşılmıştı. Bu sebeple Osmanlı ordusunun bekayası denilebilecek olan o tarihlerdeki yorgun ve bezgin ve yeni inkılâb mefkûresine göre yetiştirilmemiş kıtaat ile inkılâbı başarmak hususundaki müşkilât, mahsûs bir derecede idi. Orduyu, yeni zihniyete göre şuurlu bir hale getirmek, o günlerin şerâiti içinde pek müşkil olacağı zehâbı vardı. Binâenaleyh evsâf-ı matlûbeyi hâiz, şuurlu kimselerden güzide ve inkılâb için şâyân-ı istinâd teşkilât yapmak fikri, bazı zevâtta hâkim olmaya başladı. Yekdiğerini vely eden ve kanlı ve mühlik vaziyetler arz eden dahilî ihtilâlât karşısında, bu arz ettiğim fikir ve temâyül kuvvetlendi. Nihayet, bazı zevât, böyle bir teşkil vücuda getirmek üzere fiilen teşebbüs aldılar. Ben, bir taraftan ordumuzu ihyâ ve takviye esbâbına tevessül ederken, teşekkül etmiş bulunan millî müfrezelerden de her türlü mahzurlarına rağmen, her yerde bi’z-zarure azamî istifadeye çalışmakta idim. Fakat ciddî inzibat ve bilâ-kayd ü şart ve bilâ-tereddüd itaat talep eden ciddî vezâif-i askeriyenin, ancak muntazam ordu ile kabil-i ifa olduğu hakikatini unutmaya elbette mahal yoktu. Millî müfrezelerden istifade, zaman kazanmak maksadına müstenid olabilirdi. Şüphesiz istihdamları zarurî olan millî müfrezelerin, güzide ve şuurlu kimselerden terkib edilebilmesi şâyân-ı arzu idi.

Yeşilordu teşkilâtının ilk müteşebbisleri meyânında bulunan yakın arkadaşlar, mahzâ bana yardım maksadıyla ve beni ayrıca yormamak fikriyle, kendileri teşebbüs alarak faaliyette bulunmayı münasip görmüşler, bana, yalnız nâfi bir iş yapacaklarını söyleyerek, basit bir tarzda bu teşebbüslerinden bahsetmişlerdi. Ben, cidden çok meşgûl olduğum için, arkadaşların bu teşebbüsleriyle uzunca bir zaman alâkadar olamadım. Yeşilordu teşkilâtı, nev’ân-mâ hafî bir teşkilât mahiyetinde teessüs ve oldukça tevessü etmiş. Kâtib-i Umumîsi Hakkı Behiç Bey ve Ankara’daki heyet-i idâresi, ciddî ve esaslı faaliyet sarf etmişler. Matbû nizamnameleri ve muvazzaf memurları her tarafa gönderilmiş. Yalnız, bir noktayı da işaret etmeliyim ki Yeşilordu teşkilâtıyla iştigal edenler, işin benim ma’lumât ve muvafakatim ve arzum dahilinde olduğunu söylediklerinden, her tarafta, benim namıma teşkilâtı tevsi ve takviyeye çalışanlar çoğalmış. Tatbik edilmekte olan teşkilât, sadece millî müfrezeler vücuda getirmek gibi mahdûd bir sahadan çıkmış, çok umumî bir gayeye teveccüh eylemiş.

Teşkilâtın müessisleri meyânına, mebus bulunan Çerkes Reşit Bey ve Ankara üzerinden Yozgat’a gidip gelirken olacak, Çerkes Ethem ve biraderi Tevfik Beyler dahil olmuşlar. Bundan başka, Ethem ve Tevfik Bey müfrezelerinin tekmil efrâdı, Yeşilordu’nun adeta esasını teşkil eylemişler.$kitap$, 1821) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nutuk', 'tr', 39, $kitap$Çerkes Ethem Bey ve kardeşlerinin ilk defa şâyân-ı dikkat görülmeğe başlanan bazı tavır ve muameleleri$kitap$, $kitap$Efendiler, bu mukaddemeden sonra, Çerkes Ethem Bey ve kardeşlerinin, ilk defa şâyân-ı dikkat görülmeğe başlanan bazı tavır ve muameleleri hakkında heyet-i âliyenizi tenvîr etmek isterim.

Çerkes Ethem Bey, millî bir müfreze ile evvelâ Anzavur takibinde ve ba’dehu Düzce isyanında, muvaffakiyetli bazı hizmetler ifa etmiş olduğu cihetle Yozgat’a gitmek üzere Ankara’ya celp olunduğu zaman, hemen herkes tarafından iltifat ve takdirat gördü. Kendisini mübâlâğalı bir tarzda medh ü sitayiş edenler de şüphesiz bulunmuştur. Ethem Bey ve kardeşlerinin, bi’l-âhire gösterdikleri vaziyetten, gördükleri muamele-i takdirkârâneden mağrur oldukları ve hatta bazı hayâlâta kapıldıkları anlaşılıyor. Ethem Bey ve kardeşlerinden Tevfik Bey, Yozgat isyanını teskinle Yozgat’ta meşgûl olduğu sırada, kendine yakın, uzak ne kadar askerî ve millî kumandanlarımız varsa bunların rütbe ve mevkilerine ehemmiyet vermeksizin hepsine birer birer muhakkirâne ve mütecâvizâne muamelede bulunmakta hiçbir beis görmemeye başladı. Ekserisi Ethem Bey’in şahsını, mahiyet ve kıymetini tanımayan kumandanlar, memleketin ateş içinde bulunduğunu ve Ethem Bey’in mübâlâğalı bir tarzda işittikleri hizmetini düşünerek, mümkün olduğu kadar kendisiyle fazla muârazada bulunmaktan tevakki etmişlerdi. Bundan cür’et alan Ethem ve kardeşi Tevfik Beyler, Türk ordusunda değerli hiçbir zâbit ve kumandan bulunmadığına ve kendileri herkesin fevkinde birer kahraman bulunduklarına zâhib olmuşlar ve bu zehâblarını açıktan açığa, bîpervâ herkese söylemekten ictinâb etmemeye başlamışlardı. Doğrudan doğruya valilere ve herkese emirler veriyorlar ve emirlerinin adem-i icrası halinde idam edileceği tehdidini de ilâve ediyorlardı. Ethem Bey Ankara ve Ankara’daki Hükümet üzerinde dahi ika-ı nüfûz tecrübesinde bulunmuştur. Güya Yozgat isyanı, Yozgat’ın tâbi bulunduğu Ankara Valisi’nin su-i idâresinden neş’et etmiş, binâenaleyh diğer isyan müsebbibleri hakkında tatbik ettiği cezayı ki o ceza salben idam idi, Ankara Valisi hakkında da bizzat mahall-i vakada tatbik etmeğe karar vermişti. Yozgat’a i’zâmını talep ettiği Ankara Valisi, teşebbüsât-ı milliyede fevkalâde hizmet ve fedakârlık göstermiş ve göstermekte bulunan Yahya Galip Bey idi. Yahya Galip Bey’in, bilhassa bizce hizmeti takdir olunmuş ve vücudu pek lüzumlu ve nâfi bir zat olduğu ma’lûm idi. İşte böyle bir zatı, kendi eline, idam sehpasına vermeye bizi mecbur etmekle en büyük nüfûz ve tesiri ihrâz edebileceğini düşünmüştü. bi’t-tabi Yahya Galip Bey’i veremezdik ve vermedik. Ethem ve kardeşleri bu mesele üzerinde fazla ısrar gösteremediler. Fakat, Yozgat’ta, bilhassa mebuslara; “Ankara’ya avdetimde Büyük Millet Meclisi Reisi’ni Meclis önünde asacağım.” yollu tefevvühâtı mesmû olmuştur. “Yozgat Mebusu Süleyman Sırrı Bey de bu tefevvühâtı işitenlerdendir.” Biz, bütün ma’lumât ve istihbâratımıza rağmen, bu “kardeşleri” daima şâyân-ı istifade bir halde bulundurmak cihetini tercih ettik. Bu sebeple, kendilerini idâre ettik. Yozgat’tan sonra Ankara üzerinden Kütahya havalisine gönderdik. Bu meseleye tekrar avdet etmek üzere asıl mevzu-i bahsimiz olan Yeşilorduya nakl-i kelâm edeceğim.

Arz etmiştim ki her yerde, Yeşilordu teşkilâtını, benim namıma yapıyorlardı. Şahsen tanıdığım zevâttan biri, Erzurumlu Nâzım Nazmi Bey’in, memur bulunduğu Malatya’dan gönderdiği bir mektupta, Yeşilordu teşkilâtının mûcib-i memnuniyetim olabilecek tarzda tevsie çalışıldığı bildiriliyordu. Bu haberden müteyakkız olarak, bu hafî cemiyet hakkında tetkikatta bulundum. Bu cemiyetin, muzır bir şekil ve mahiyet aldığına kani oldum. Der-akab lağvı cihetini düşündüm. Tanıdığım arkadaşları tenvîr ettim. Nokta-i nazarımı söyledim, icabını yaptılar. Fakat, Kâtib-i Umumî olan Hakkı Behiç Bey, cemiyetin lağvı hakkındaki teklifimin gayr-i kabil-i is’âf ve tatbik olduğunu söyledi. Ben, lağvettiririm dedim. Bunun da gayr-i kabil olduğunu ve çünkü vaziyetin tahminden daha büyük ve daha kavî olduğunu ve bu cemiyeti tesis edenlerin nihayete kadar, maksatlarından ayrılmayacaklarına dair yekdiğerlerine söz vermiş olduklarını, bir vaz’-ı mahsus ile ifade etti. Vakayi gösterdi ki biz bu hafî cemiyetin men’-i faaliyetine çalıştığımız halde tamamen muvaffak olamadık. Cemiyet rüesâsının bir kısmı ki Reşit, Ethem, Tevfik biraderler başta bulunuyorlardı, faaliyetlerine ve bu defa bi’t-tabi, tamamen menfî ve aleyhdârane bir tarzda, devam eylemişlerdir. Eskişehir’de çıkarttıkları Yeni Dünya gazetesi ile de fikir ve maksatlarını mütecâvizâne bir surette neşrettiriyorlardı.

Celâlettin Arif ve Hüseyin Avni Beylerin Erzurum'a gidişi ve oradan ortaya attıkları meseleler

Muhterem Efendiler, takibini düşündüğüm sıraya göre, heyet-i âliyenizi biraz şark cephemizle meşgûl edeceğim. Fakat temas edeceğim vaziyete takaddüm eden bir safha vardır ki evvelâ onu izah etmek lâzım geliyor.

Birinci Büyük Millet Meclisi’nde Reis-i Sâni olan Erzurum Mebusu Celâlettin Arif Bey 15 Ağustos 336 tarihli bir takrirle, Meclis’ten iki ay müddetle mezuniyet aldı. Dermeyan ettiği mazeret, ta’b-ı dimâğî neticesi dûçâr olduğu daimî baş ağrısı idi. Aynı zamanda, çoktan beri görmediği daire-i intihâbiyesini de teftiş eylemek arzu ediyordu.

Celâlettin Arif Bey, Erzurum mebuslarından Hüseyin Avni Bey’in kendisine refakat ettirilmesini, hususî olarak benden ricâ etti. Hüseyin Avni Bey’in Meclis’ten mezuniyet talep edebilmesi için sarîh bir mazereti yoktu. Kendisini ben, hususî bir vazifeyi hâiz olarak gönderecektim. Bu hususu, 18 Ağustos 336’da Meclis’ten ricâ ettim. Tasvip olundu.

Celâlettin Arif ve Hüseyin Avni Beylerin, Erzurum’a muvâsalatlarını müteakib, Celâlettin Arif Bey’den 10 ve 15/16 ve 16 Eylül 336 tarihlerinde üç şifre telgraf aldım. Bu telgrafnamelere göre, Erzurum ahalisinde hassasiyet ve galeyân varmış fakat Celâlettin Arif Bey’in Ankara’dan Erzurum’a hareketinden haberdâr olunca halk intizâr vaziyetini almış. Galeyân esbâbı da ordu ambarlarına ve tüfek ve cephane ziyâına ve su-i tevziine müteallik imiş...

Celâlettin Arif Bey, bazı memurların tebdil ve tecziyesi gibi icrââtta sür’at talep ediyordu. Mevzu-i bahis memurların tebdil ve tecziyesinde, Erzurum vali vekâletinde bulunan Miralay Kâzım Bey (İzmir Valisi Kâzım Paşa) başta bulunuyordu. Celâlettin Arif Bey, ahali ile müzakerede bulunarak, Adana Vali-i Sâbıkı Nâzım Bey’in, Erzurum valiliğine memur edilmesinin takarrür ettirilmiş olduğundan ve Trabzon tarîkiyle tebligat yapmalarından ve Nâzım Bey’in muvâsalatına kadar halkın ârâ-yı umumiyesine mürâcaatla bir vekil intihâbından bahsettikten sonra, verilecek cevâb-ı muvâfakatla halkın mütezâyid galeyânı acilen teskin edilemezse, tahassul edecek netâyicin vahametinden tehaşi edilmekte olduğunu bildiriyordu. Sonuncu telgrafnamesinde, “mesele, Ankara, şikâyeti nazar-ı itibara almadığından, Ankara’dan itimâdın zâil olması suretine inkılâb edebilecektir.” denilmekte idi.

Efendiler, şarktaki kolordumuzda dehşetli fenalık ve su-i istimalât varmış... Fenalık derecesi o kadar tevessü etmiş ki halkın hamiyetine dokunmuş, müthiş galeyânını mûcib olmuş.. Fakat bu kadar umumî ve gayr-i kabil-i teskin galeyânı Erzurum’da, ne Vali Vekili, ne Kolordu Kumandanı anlamış!.. Böyle bir galeyânın, hiçbir vazifedar, hiçbir alâkadar fârıkı olamamış, hükümeti haberdâr eden hiçbir kimse bulunmamış... Maamafih halk, Celâlettin Arif Bey’in ta’b-ı dimâğîden dolayı mezun, Hüseyin Avni Bey’in de benim tarafımdan memur olarak Erzurum’a hareketlerinden haberdâr olduklarından, hassasiyet ve galeyânlarını zapt etmişler... Mebus Beylerin muvâsalatlarıyla beraber izhâr ediyorlar...

Doğrusu Efendiler, ben bu ma’lumâta asla inanamadım. Celâlettin Arif ve Hüseyin Avni Beylerin birer suretle Ankara ’dan Erzurum’a temîn ettikleri seyahatlerini mânidar buldum ve hayret ettim. Bilhassa, halkın ârâ-yı umumiyesiyle vali tayini teklifinin, hukuk profesörlüğü etmiş, kanun-şinâs tanınmış, Meclis-i Mebusan Riyâseti’nden, Türkiye Büyük Millet Meclisi Riyâset-i Sâniyesi’ne gelmiş, Celâlettin Arif Bey’den vuku bulduğunu görmek hayretimi tezyîd etti.

Erzurum’da, Büyük Millet Meclisi Reis-i Sanisi’ne, 16/17 Eylül 336 tarihinde “telgrafnamelerinin Heyet-i Vekile’de okunduğunu ve bu bâbda Cephe Kumandanlığı’yla muhabere edilmekte olduğunu” bildirdim. Şark Cephesi Kumandanlığı’na da Celâlettin Arif Bey’in iş’ârâtını hulâsa ettikten sonra ma’lumât ve mütâlaasını sordum.

Celâlettin Arif Bey'in vâsi mikyasta vilâyat-ı şarkiye valiliği teklif ediliyor

Şark Cephesi Kumandanı Kâzım Karabekir Paşa’nın da 14 Eylül 336’da benim telgrafımdan evvel yazılmış bir şifre telgrafını, 19 Eylül’de aldım. Bu telgrafnamede, “Celâlettin Arif Bey’in, Lâzistan, Trabzon, Erzurum, Erzincan, Van, Beyazıt vilâyetlerini ve Meclis-i Âli’ce tensîb buyurulacak diğer menâtıkı ihtivâ etmek üzere vilâyât-ı şarkiye valiliğine tayin buyurulmasını arz ve teklif eylerim.” denildikten sonra, şu mütâlaat ilâve olunuyordu: “Bu teklifin tasvip ve icrası halinde askerî ve mülkî her iki vazifenin lâyık olduğu ehemmiyet ve dikkatle yapılacağı faydasından başka, hîn-i hâcette, umûr-ı mühimmeyi müzakere ve icâb-ı serîini ifa için milletvekili olarak bir zat daha bulunmuş olur. Ma’rûzât-ı sâlifenin Büyük Millet Meclisi’nce lâyık olduğu ehemmiyetle nazar-ı dikkate alınarak kabul ve tasvip buyurulacağını ümit ve bu hususta zât-ı sâmîlerinin delâlet ve himmetlerini istirham eylerim. Keyfiyet, hutût-ı esasiyesi itibarıyla, Celâlettin Arif Beyefendi ile görüşülmüş ve müşarünileyhçe de muvâfık-ı hal bulunmuş ise de bu bâbdaki kararın Millet Meclisi’nin tensîb ve muvâfakatine menût olduğu tabiidir.”

Efendiler, ordunun su-i istimalinden, ahalinin galeyânından, Erzurum’a ârâ-yı umumiye ile vali intihâbından ve serian cevâbı muvâfık verilmezse Ankara’ya adem-i itimat hâsıl olacağından bahseden Celâlettin Arif Bey, ordunun kumandanıyla görüşüyor ve kendisinin vâsi mikyasta vilâyât-ı şarkiye valiliğini teklif ettiriyor. Ordu Kumandanı da Celâlettin Arif Bey’in, bi’n-netice kendi aleyhinde olan şikâyâtından bîhaber görünüyor. Vaziyeti, maksad-ı mahsusla tertip olunmuş bir oyun ve aynı zamanda bir gaflet manzarası irâesinden hâli telâkki etmek müşkil idi.

Kâzım Karabekir Paşa’nın, 16/17 Eylül tarihli telgrafıma 18 Eylül’de verdiği cevapta: “Celâlettin Arif Bey’in iş’ârâtı, birkaç zatın, Vali Vekili Miralay Kâzım Bey’in, mahzâ Erzurum’dan uzaklaştırmak için yaptıkları dedikoduya müstenidtir. Halkın galeyânı ve ârâ-yı umumiye ile vali intihâbı hususları, maa’t-teessüf Celâlettin Arif Bey’in yanlış bir istikameti tutmalarından başka bir şey olduğunu zannetmiyorum. Küçüklerinin, büyüklerinin, bütün şarkın pek ziyade hürmet ve emniyetini kazanan bendenize, mevzu-i bahis şikâyetlerin yapılmaması, iş çevirmek isteyenlerin muvaffak olamayacaklarını bilmeleri neticesidir.

Celâlettin Arif Bey, Miralay Kâzım Bey’in, Vilâyet Vekâleti’nden ve Kolordu Kumandanlığı Vekâleti’nden infikâk ettirilerek Erzurum’dan uzaklaştırılmasını bendenize teklif etti. Vilâyet vekâletinden alınması, Dahiliye Vekâleti’nden emrolunmasıyla ve vilâyet vekâletinin bizzat kendileri tarafından, yani Celâlettin Arif Bey tarafından, deruhde edilmesiyle mümkün olabileceğini bildirdim.

Celâlettin Arif Bey kendi kendine Erzurum vali vekili oluyor

Celâlettin Arif Bey’in, Erzurum’daki gayr-i resmî vaziyetinin nüfûzunu kırabileceğini zannederim. Derhal Erzurum Vali Vekâleti’ni deruhde buyurması, başladıkları işin sükûnetle ve muvaffakiyetle hitama erdirilmesi için elzemdir. Bi’l-âhire tasvip buyurulursa, vilâyât-ı şarkiye müfettişliğine veya valiliğine tayin buyurulur. Her halde bahis buyurdukları galeyân ve hassasiyetin, kendi teşrifleri üzerine intizâr vaziyetine geçtiğini kabul etmiyorum. Böyle bir sözün kemâl-i ehemmiyetle kabul edildiğini gören zatın cür’etkâr ifadeleri diye telâkki ediyorum...”

Kâzım Karabekir Paşa’nın, 14 ve 18 Eylül tarihli telgraflarına, 20 Eylül’de verdiğim cevapta “Büyük Millet Meclisi azalığıyla memuriyet bir zat uhdesinde ictimâ edemeyeceği” hakkındaki 5 Eylül 336 tarihli kanunun madde-i mahsusasını aynen yazdıktan sonra, “Celâlettin Arif Bey’in Erzurum Valiliği ’ne tayini gayr-i mümkündür. Mebusluktan istifa eylediği takdirde, vilâyet-i mezkûreye tayini Heyet-i Vekile’ye teklif olunabilir.” dedim.

Halbuki, Efendiler, Kâzım Karabekir Paşa’nın son telgraf tarihi olan 18 Eylül günü bizim, 20 Eylül’de bildirdiğimiz kanunun hükmüne münâfi olan vaziyet, Erzurum’da alınmış imiş...

Bu mugayir-i kanun hareketten, aynı zamanda yeni Türkiye’nin Adliye Vekili bulunan Celâlettin Arif Bey’in, 18 Eylül’de yazılıp 21 Eylül’de aldığım telgrafnamesiyle haberdâr edildim. Kendi kendine Erzurum Vali Vekili olan, Adliye Vekili’nin telgrafı aynen şudur:

Kâzım Paşa Hazretlerine şeref-mevrûd telgrafname-i sâmîleri üzerine, müşarünileyh ile mesâil-i maruza hakkında mufassalan görüştük. Paşa, ahvâlin vahametini anlamak istemiyorlar ve maiyetinde bulunan zevât, her vechile himaye oluyor. Efkâr-ı umumiyedeki galeyânın bir an evvel teskini için esliha ve mühimmât ve levâzım-ı sâire ile kilisede mervî su-i istimalâtı ciddî bir surette tahkik ve mütecâsirlerini pence-i kanuna teslim edebilmek için, âmmenin mazhar-ı hürmeti olan 9. Fırka Kumandanı Halit Bey’in memur buyurulmasını istirham eylerim. Ordu hesâbâtının teftişi de lâzım geldiğinden vesâit-i seria ile bir maliye müfettişinin i’zâmı menût-ı rey-i devletleridir. Kâzım Paşa’dan şimdi aldığım bir tezkerede evvelce vilâyet vekâletinden bilâ-kayd ü şart çekilmeye karar veren Miralay Kâzım Bey, tebdil-i fikir ederek vekâleti bendenize veya Dahiliye Vekâleti’nden tayin olunacak bir vekile devredeceğini bâ-tezkire beyan etmiş ve mumaileyhin devam-ı vekâleti de mahzurlu ve muhataralı görülmüş olduğundan şu bir iki gün zarfında ahvâlin nezaketi ve memlekette muhtemel olan herc ü merce meydan verilmemek üzere bi’z-zarure Dahiliye’den gelecek emre intizâren bizzat vekâleti kabul mecburiyetinde kaldım. Erzurum ahalisince, vekâleti arzu olunan rüfekadan Hüseyin Avni Bey’e tevdî-i vekâlet buyurulması müsterhamdır. Dermeyan eylediğim işbu tekâlif sayesinde, efkâr-ı umumiye teskin olunabileceğinden icra-yı icabı rey-i devletlerine menûttur.

Efendiler, Büyük Millet Meclisi Reis-i Sanisi ve Adliye Vekili Celâlettin Arif Bey’in bu tarz-ı hareket ve iş’ârâtı, bizim için anlaşılmaz bir muamma halini aldı. Vaziyet çok mühim ve nazik idi. Bu ehemmiyet ve nezaketin sebebi bence, Celâlettin Arif Bey’in ve beraber hareket ettiği rüfekasının, temînini tahayyül ettikleri muzmerrât ve bu maksatla aldıkları tavır veyahut yaptıklarını zannettikleri emr-i vâki değildi. Hayatının mühim bir kısmını muharebe meydanlarında geçirmiş, ihtilâller ve inkılâblar içinde pûyân olagelmiş insanlar için, bu gibi ufak tefek zuhûrâtın mukabil tedâbîrini bulup tatbik etmekte, vehim ve teenni edileceğini zannedenlerin aldanacaklarına şüphe yoktur.

Şark Cephesi'nde Ermenistan'a taarruz kararı verdiğimiz sırada

Fi’l-hakika, vaziyet çok mühim ve çok nazik idi. Çünkü o günlerde şark cephesinde Ermenistan’a artık taarruza karar vermiştik. Bunun için hazırlanmakta ve tedâbîr almakta idik. Şark Cephesi Kumandanı’na da icap eden evâmir ve talimat verilmişti. Şarka, ileri tevcîh edilen ordunun arkasında, hükümetin Adliye Vekili, güya o ordunun hırsızlığını, mensuplarının su-i istimal erbâbından bulunduklarını meydana çıkarmak için, vilâyet vali vekili sıfatını gayr-i kanunî iktisâb etmeyi çare ve yegâne tedbir buluyor.

Erzurum’dan, cephede karargâhına gitmiş bulunan Cephe Kumandanı, nihayet 22 Eylül tarihinde diyor ki:

Celâlettin Arif Beyefendi’nin Vilâyât-ı Şarkiye Vali-i Umumîliği’ne tayini hakkında, zât-ı devletlerine mukaddemâ vâki olan teklifim bendenize ihsâs edilmiş ve tarafımdan samimî telâkki olunmuş bir fikrin neticesi idi. Erzurum hakkında, Celâlettin Arif Bey’in, teşebbüsât ve mürâcaatı ile hakikat inkişaf etmiş bulunduğundan, müşarünileyhin Vali-i Umumîliğe tayinindeki teklifimden bi’t-tabi sarf-ı nazar eylediğim maruzdur.

Celâlettin Arif Bey'in ültimatomu

Erzurum Vilâyeti Vekâleti’ni deruhde eden Büyük Millet Meclisi Reis-i Sânisi’nden de aynı tarihli, yani 22 Eylül 336 tarihli bir telgraf aldım. Bu telgrafta deniliyordu ki: “Esliha ve mühimmât ve erzâk ve emvâl-i metrûkede vuku bulan su-i istimalât ve gayr-i kanunî ve nâ-mahdûd tekâlif ahzı, kanunsuz tahakküm ve tecebbür, halkın hissiyâtını büsbütün rencide etmiş... Erzurum’un emniyetsiz ve ümitsiz bir vaziyete düşerek artık kendi elleriyle idâre edilmeleri lüzumunu, yegâne çare-i necât ve halâs addeylemiş olduğu bir zamanda buraya geldik. Karabekir Paşa’nın da hareketi, menâfi-i memlekete tevafuk etmedi. Bu sebeple, alenen yapılan fenalıklara, hemen nihayet vermek ve müsebbiblerini tecziye etmek lüzumunda ahali müttefikan ısrar etti. Emniyet-bahş tedâbîrin acilen ittihâzı talebi ve vilâyet vekâletini bizzat kabul etmekliğim, Paşa da dahil olduğu halde ahali tarafından istirham olundu. Vekâleti Hüseyin Avni Bey’e tevdî lüzumunu yazmıştım. Memleketin kendilerinden addederek emniyet gösterdikleri Mebus Hüseyin Avni Bey’in yirmi dört saate kadar tebliğ-i memuriyeti.. Celâlettin Arif” (Ves. 258).

Muhterem Efendiler; halkın kendi eliyle kendini idâre etmesi prensibini ortaya koyan bizdik. Fakat bundan, her vilâyetin veya her mıntıkanın, ayrı ayrı birer idâre teşkil etmesini, asla kastetmedik. Maksadımızı, Büyük Millet Meclisi’nin ilk günlerinde sarîh ifade ettik.
Meclis’in de kabul ettiği maksat ve gayemiz, irâde-i milliyenin yegâne tecelligâhı olan Millet Meclisi’nin, umum vatanın mukadderâtına vâzıü’l-yed olduğu suretinde ifade olundu.

Bu Meclis’in rüesâsından biri ve Heyet-i İcraiye’de Vekili, hem de Adliye Vekili olan zatın, orduda veya herhangi bir yerde kanuna mugayir bir hareketi meydana çıkartmak ve müsebbiblerini pence-i kanuna tevdî etmek için tevessül edeceği tedbir bir takım sebük-mağzâna uyarak çok yakından tanıdığım, cidden vatanperver Erzurum hemşerilerimin asla muvâfakat edemeyecekleri isyankâr bir vaziyet almak mı olacaktı?

Hüseyin Avni Bey’in 24 saate kadar vali vekâletine tayinini talep ediyor. Bu ültimatomun manası var mıydı?

Celâlettin Arif Bey, bu teklifini Kâzım Karabekir Paşa’ya da yapmış... Kâzım Karabekir Paşa, ona demiş ki: “Hüseyin Avni Bey, ihtiyat mülâzımı olarak sahnelerde zâbitânı eğlendiren, hiçbir memuriyette bulunmamış vasat bir adamdır. Bunu vali vekili yapmak hükümeti oyuncak yapmak istemek olur.”
Efendiler, Celâlettin Arif Bey’in ültimatomuna verdiğim cevap aynen şu idi:

C: 22.9.336 şifreye: İlk telgrafnamenizi ehemmiyetle nazar-ı dikkate almış ve bu hususta Şark Cephesi Kumandanlığı ile muhabere edilmekte olduğunu yazmıştım. Müşarünileyh Kumandanlıkça icâb-ı ahvâlin yapılacağı pek tabii idi. Buna rağmen, tevâli eden gayr-i kanunî ve gayr-i musîb teklifat ve teşebbüsâtınız Heyet-i Vekile’ce mûcib-i istiğrâb olmuştur. Dahiliye ve Müdafaa-i Milliye Vekâletlerince makamât-ı âidesine tebligat-ı lâzimede bulunulmuştur. Zât-ı âlilerinin, Heyet-i Vekile’nin lüzum gördüğü izâhâtı vermek ve icap ederse Meclis huzurunda da izâhâtta bulunmak üzere Ankara’ya hemen avdetiniz lâzımdır.

Efendiler, Kâzım Karabekir Paşa, 22 Eylül 336 tarihli bir şifresinde, şu ma’lumâtı veriyordu:

Şimdi anlıyorum ki Celâlettin Arif Bey, daha Ankara’da iken, müşarünileyh ile bazı külah kapmak isteyenler, güzel bir program yapmışlardır. Meselâ, Hüseyin Avni Bey, Erzurum valisi olacak... Celâlettin Arif Bey, şark vilâyetlerinin vali-i umumîsi olacak...

Celâlettin Arif Bey ya oyuncak olarak oynatılıyor veyahut daha karar vermedim, pek zekidir, kendi bir iş yapmak istiyor. Çünkü Halit Bey’i bendenize teklif etmeden yazması ve Hüseyin Avni Bey hakkındaki ısrarı, başka mâna ifade etmiyor. Halit Bey’in Miralay Kâzım Bey’le arası pek iyi olmadığından, Kâzım Bey aleyhine kendisine bir karar verdirilebilir. Hüseyin Avni Bey de Vali namı altında güzel bir oyuncak olur. Hüseyin Avni Bey’in vali vekâletine inhasını işitenler meyus oluyorlar ve iğreniyorlar. Hulasaten arz edeyim ki Erzurum Mebusu Necati Bey’in biraderi olup ahîren Maarif Müdürlüğü’ne tayin olunan Mithat Bey, Bolşevikliği, memleketin iş beceremeyenlerin mevki kapması tarzında telâkki ettiğini zannediyor. Bu zat, menfaatperest olduğundan ekseriyet tarafından pek sevilmez. Halk hükümeti meselesinde, bendenizi müsait bulamadığından Celâlettin Arif ve Hüseyin Avni Beylerle muhabere ederek işin daha evvelden tertip ve tasvip edildiğini zannediyorum.

Efendiler, Celâlettin Arif Bey’i Ankara’ya davet eden 23 Eylül tarihli telgrafnamem, 24 Eylül tarihli şedîdü’l-meal bir telgrafname ile karşılandı. Bu telgrafname Meclis Riyâseti makamına hitaben yazılmış idi. “Heyet-i Vekile’de ve Büyük Millet Meclisi’nde kıraat olunacaktır.” ihtarını da ihtivâ ediyordu. Benim telgrafımdaki iki kelimeyi, gayr-i kanunî ve gayr-i musîb kelimelerini alarak, Celâlettin Arif Bey Erzurum’daki teşebbüs ve tekliflerini birer birer bu iki kelime ile tartıyordu. Bu mu gayr-i kanunîdir? Bu mu gayr-i musîbdir? diyerek kendini müdafaa ediyordu. Yaptığı işlerin ne olduğu bi’l-münâsebe verilen ma’lumâttan anlaşıldığı için hangisinin gayr-i kanunî olmadığını ve hangisinin gayr-i musîb bulunmadığını takdir etmek güç olmayacaktır. Celâlettin Arif Bey, “gayr-i kanunî ve gayr-i musîb teklifin benden sudûr eylemeyeceğine Heyet-i Vekile’nin kail olmasını beklerdim.” dedikten sonra, “aranızda müddeayâtımı takdir edecek arkadaşlarım mevcut olacağına kaniim.” ifadesiyle, kendisini takdir edebilmenin kendisinin eşi, arkadaşı olmak mahiyetinde bulunmakla ancak mümkün olabileceği hakikatini ityân ediyordu. Celâlettin Arif Bey, daire-i intihâbiyesini teftiş etmeksizin, Ankara’ya “muâvedet” edemeyeceğini de bildiriyordu.$kitap$, 1867) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
