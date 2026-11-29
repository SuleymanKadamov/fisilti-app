-- Geçmiş Günler (tr) — çeviri. Tekrar çalıştırılabilir. Önce kitabın asıl dosyası çalıştırılmış olmalı.
begin;
insert into public.editions (book_id, lang, title) values ('otkan-kunlar', 'tr', $kitap$Geçmiş Günler$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'otkan-kunlar' and lang = 'tr' and idx >= 58;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 0, $kitap$Yazardan$kitap$, $kitap$Madem ki yeni bir devre ayak bastık, öyleyse her konuda bu yeni devrin yeniliklerinin peşinden gideceğiz; destancılıkta, romancılıkta, hikâyecilikte de yenilenmeyi, halkımızı bu zamanın «Tahir ile Zühre»leri, «Çar Derviş»leri, «Ferhat ile Şirin»leri ve «Behram-ı Gûr»larıyla tanıştırmayı kendimize borç biliyoruz. Yazmaya niyetlendiğim bu «Geçmiş Günler», yeni zaman romancılığıyla tanışma yolunda küçük bir deneme, daha doğrusu bir hevestir. Bilindiği gibi her işin yeni, ilk devrinde birçok eksiklikle ortaya çıkması, ehlinin yetişmesiyle yavaş yavaş düzelip olgunluğa yüz tutması tabii bir hâldir. İşte buna dayanarak hevesimde cesaret ettim, heveskârlığın ardından gelecek kusur ve hatalardan çekinmedim. Geçmişe dönüp iş görmek hayırlıdır, derler. Buna göre konuyu geçmişten, yakın geçmiş günlerden, tarihimizin en kirli, en kara günleri olan son «hanlar devri»nden seçtim.

Abdulla Kadiri (Culkunbay)$kitap$, 47) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 1, $kitap$1. Yusufbek Hacı'nın Oğlu Otabek$kitap$, $kitap$Birinci Kısım

Hicrî 1264, delv ayının on yedisi, kış günlerinden biri; güneş batmış, dört bir yandan akşam ezanı duyuluyor...

Kapısı güneydoğuya bakacak şekilde yapılmış bu ünlü kervansarayı Taşkent, Semerkant ve Buhara tüccarları tutmuşlardı; birkaç odayı saymazsak ötekiler yolcularla dolu. Saray halkı gündüzkü işlerinden kurtulup odalarına dönmüş, odaların çoğu akşam yemeği pişirmekle meşgul; bu yüzden saray gündüze göre daha canlı: insanların gürül gürül konuşmaları, kahkahalarla gülüşmeleri sarayı göğe kaldıracak gibi.

Sarayın başköşesinde ötekilerden daha gösterişli bir oda vardı. Öbür odalara keçe serili olduğu hâlde bu odada kıpkırmızı bir halı; ötekilerde bez yorganlar görülürken burada ipek ve atlas yorganlar; ötekilerde kara kandiller tüterken bu odada mum yanıyor; başka odalarda hafif yaratılışlı, şakacı insanlar bulunurken bu odanın sahibi bambaşka bir yaradılışta.

Ağırbaşlı, iri yapılı, yakışıklı ve ak yüzlü, endamlı, kara gözlü, düzgün kara kaşlı ve bıyıkları yeni terlemiş bir delikanlı. Demek ki bu oda, yapısı ve döşemesi bakımından da, sahibi bakımından da dikkati çekecek kadardı. Bir düşünce içinde oturan bu genç, Taşkent'in ünlü ileri gelenlerinden Yusufbek Hacı'nın oğlu Otabek'ti.

Saray kapısından iki kişi girince, içlerinden biri kapı yanındaki birine sordu:

— Otabek bu saraya mı inmiş?

Bizim bildiğimiz oda gösterilince bu tarafa doğru yürüdüler. Bu iki kişiden biri ufak tefek, dolgun yüzlü, az sakallı bıyıklı, yirmi beş yaşlarında bir delikanlıydı; Margilan zenginlerinden Ziya Şahici denen adamın Rahmet adlı oğluydu. Öteki uzun boylu, kara çiçek bozuğu yüzlü, ela gözlü, seyrek sakallı, otuz beş yaşlarında çirkin bir adamdı. Bu adam epeyce varlıklı olduğu hâlde ünü nedense zenginliğiyle değil, «Kadın düşkünü Hamid» diye yayılmıştı; insanlar Hamid'in arkasından konuşurken adına takılmış lakabı eklemezlerse, yalnızca «Hamidbay» demekle onu tanıtamazlardı. Hamid'in Otabek'le tanışıklığı olmasa da Rahmet'in yakın akrabasıydı: Ziya Şahici'nin kayınbiraderi, Rahmet'in dayısı.

Odaya girdiler. Otabek gelenleri büyük saygıyla karşıladı.

— Bizi bağışlayın, Bek ağabey, — diye özür diledi Rahmet, — vakitsiz gelip sizi rahatsız ettik.

Otabek onlara başköşeden yer gösterirken hoş bir tavırla:

— Rahatsız etmediniz, aksine sevindirdiniz, — dedi, — şehrinize ilk defa geldiğim için tanıdıksızlık, yalnızlık beni çok sıkmıştı.

Bu sırada odaya bir ihtiyar girdi, o da misafirlerle hâl hatır sorup çıktı. Bu ihtiyarın adı Hasanali'ydi; altmış yaşlarında, uzun yüzlü, tümsek alınlı, sarıya çalan yuvarlak kara gözlü, bembeyaz uzun sakallıydı. Sakalının akına bakmadan boyunda yaşlılık alametleri sezilmiyor, yüzünde de pek bir değişiklik yoktu.

Otabek misafirleri tandıra oturtup fatihadan sonra Hasanali'ye sordu:

— İyi misiniz, baba?

— Allah'a şükür, — dedi Hasanali, — demincekinden biraz hafifledim. Galiba is çarpmış.

— Bazı işler buyursam...

— Buyurun, oğlum.

— Sağ olun baba, öyleyse bize bir çay kaynatıverin.

— Peki, beyim.

Hasanali çıktı. Rahmet, Otabek'le bir kez daha hâl hatır sorduktan sonra sordu:

— Bu zat sizin neyiniz olur, Bek ağabey?

Otabek, Rahmet'in sorusuna cevap vermeden kapıya baktı. Hasanali'nin odadan uzaklaşmasını bekleyip sonra cevap verdi:

— Kölemiz.

Bu sözden nedense Hamid şaşırmıştı.

— Köleniz mi?

— Öyle.

Hasanali'yi çocukken İran'dan insan kaçırıp getiren bir Türkmen'in elinden Otabek'in dedesi on beş altına satın almıştı. Hasanali'nin Otabeklerin ailesinde kölelik etmesinin üzerinden elli yıl kadar zaman geçmiş, artık ailenin gerçek bir üyesi olmuştu. Efendisi Yusufbek Hacı'ya, özellikle de efendisinin oğlu Otabek'e itaati ve bağlılığı tamdı; buna karşılık onlardan da güven ve saygı görüyordu. Hasanali otuz yaşındayken satın alınmış bir cariyeyle evlendirilmişse de oğlu kızı olmamış, olanlar da küçükken ölmüşlerdi. Belki bu yüzden Otabek'e gönül vermiş, ona kendi evladı gibi bakıyordu: «Öldükten sonra ruhuma bir sure okursa, bir zamanlar Hasanali baba da vardı diye anarsa, bu bana yeter» diye karar vermiş ve şimdiden Otabek'e bu konuda vasiyetler edip ondan içten sözler alan ak yürekli bir köleydi.

Hasanali hakkındaki bu sözden sonra Rahmet sordu:

— Taşkent'ten neler getirdiniz, Bek ağabey?

— Değersiz şeyler: kumaş, kalaylı bakır eşya ve biraz kazan.

— Margilan'da kumaşla kalaylı eşyanın pazarı canlıdır, — dedi Hamid.

Otabek makasıyla mumun fitilini kesip düzeltti. Arada bir yabancılık hâli vardı; nedense bir konuşup iki duruyorlardı. Bu tatsız durumdan kurtulmak ve sohbeti açmak için Rahmet çabalıyor gibi görünüyordu.

— Margilan'ı nasıl buldunuz, Bek ağabey, beğendiniz mi, yoksa?..

Bu sorunun cevabında Otabek duraksar ve sıkılır gibi oldu.

— Ne desem bilmem... Margilan'ı her hâlde... beğendim; Margilan, Türkistan'ımızın dokumacılık hünerinde birinci şehridir.

Duraksayarak verilen bu cevaptan Hamid'le Rahmet birbirlerine baktılar. Otabek bunu sezdi ve sözünü şakaya vurup açıkladı:

— Geldiğim günden beri Margilan'ınızı beğenmemeye başlamıştım. Çünkü tanıdığım yok, gurbet iyice hissedilir olmuştu. Artık bu saatten itibaren Margilan'dan razıyım, çünkü arayıp soran sizin gibi dostlar da varmış.

— Kusura bakmayın, Bek ağabey, — dedi Rahmet, — Margilan'a geldiğinizi bugün babamdan duydum. Yoksa elbette sizi yalnız bırakmazdım.

— Gerçekten mi?

— Doğru söz, — dedi Rahmet, — babam Taşkent'e gittiğinde dosdoğru sizin kapınıza iner de siz kervansaraya inersiniz. Bu bakımdan sizden gücenecek olan biziz.

— Hakkınız var, — dedi Otabek, — ama birincisi, evinizi sorup bulmak bana zor geldi; sonra da malımızı yükleyen deveciler bu saraya tayin edilmişti.

— Her hâlde bu bir özür değil.

Hasanali sofrayı serip semaveri getirdi. Alışılmış ikramlarla sofraya ve çaya bakıldı. Hamid ekmeği pekmeze banarken sordu:

— Kaç yaşındasınız, Bek?

Otabek dudağını kıpırdatmadan, çay dolduran Hasanali cevap verdi:

— Allah Bek'e ömür verirse, bu yıl hamdolsun tam yirmi dört yaşına adım atacaklar.

— Yirmi dördüne mi girdim, baba? — dedi Bek. — Doğrusu kaç yaşına girdiğimi kendim de bilmiyorum.

— Yirmi dördüne girdiniz, Bek.

Hamid yine sordu:

— Evli misiniz?

— Hayır.

Hasanali, Otabek'in yalnızca «hayır» deyip susmasıyla yetinmedi, bu konuda kendi tarafından açıklama yapmayı uygun gördü:

— Bek için birkaç yerden kız istetilmek istendiyse de, — dedi, — önce kısmet olmadığından, sonra Bek'in evlenmeye karşı çıkmasından bugüne kadar düğün yapamadık. Büyük efendimizin kesin niyeti, bu yolculuktan döndükten sonra Bek'i evlendirmek.

— Bence dünyada evlenmek kadar nazik bir iş yoktur, — dedi Rahmet ve Otabek'e döndü. — Evlendikten sonra karın tabiatına uygun düşerse ne âlâ; yoksa dünyada bundan ağır bir şey olmaz.

Otabek, Rahmet'in bu sözünü içtenlikle karşıladı.

— Sözünüzün doğruluğunda şüphe yok, — dedi, — ama şunu da eklemek gerek ki, alacağınız kadının size uygun olmasıyla birlikte kocanın da karısına uygun tabiatta olması lazım.

— Kocanın karısına uygun olup olmamasının pek gereği yok, — dedi Hamid itiraz ederek, — kadınlara «koca» adının kendisi yeter... ama yeğenin dediği gibi, kadın dediğin kocasına uygun olsa yeter.

Rahmet gülerek Otabek'e baktı. Otabek de alaycı bir gülümsemeyle Hamid'e göz ucuyla baktı.

— Evlenmekteki irademiz, — dedi Rahmet, — anne babalarımızda olduğundan, alacakları gelin oğullarının değil, kendilerinin hoşuna gitse yeter. Bu konuda evlenecek delikanlıyla kocaya varacak kızın ağzını açmaya hakkı ve iradesi yoktur; bu âdetimiz makul ve meşru işlerden değildir. Mesela ben anne babamın beğenmesiyle evlendim... ama karım anne babama uygun olsa da bana uygun değil; sizin dediğiniz gibi, belki ben de karıma uygun değilimdir... Sözünüz çok doğru, Bek ağabey.

Otabek, Rahmet'in sözünü içtenlikle dinledi ve «sen ne dersin?» der gibi Hamid'e baktı.

— Yeğen, — dedi Hamid Rahmet'e bakarak, — ilk evlenmen elbette anne baban için olur, onlardan gücenip durmanın yeri yok. Karın gönlüne uymuyorsa, uygununu al da kadını ikile. Bu da uymazsa üçüncüsünü al. Karım uygun değil diye ah vah edip yanıp yakılmak erkek kişinin işi değildir.

Rahmet gülümseyerek Otabek'e baktı da dayısına cevap verdi:

— Kadın çoğaltıp aralarında azap çekmenin ne hikmeti olsun? — dedi. — Bence bir kadınla sevgi içinde ömür sürmek en makul iş. Mesela iki kadınlılardan biri siz değil misiniz? Evinizde her gün kavga, bir dakika huzurunuz yok.

— Senin gibi delikanlılara elbette bir kadın bile fazla gelir, — diye güldü Hamid. — Çok kadın arasında azap çekmek ne demek oluyor? Kamçından kan damlarsa yüz kadın arasında da keyifle yaşarsın. Ben bugüne kadar iki kadın arasında kavgaya doymuş değilim, üçüncüsünü almayı da düşünmüyor değilim.

— Size söz yok, dayı.

Hamid mağrur bir tavırla Otabek'e baktı. Otabek onun sözüne gülümsemişti. Hasanali pilava bakmak için dışarı çıktı. Otabek misafirlere çay doldurup uzattı. Hamid'in o sözünden sonra aradaki tartışma kesilmişti. Üçü de bir şeyin hayaline dalmış gibi görünüyorlardı. Bir süre böyle kaldıktan sonra Rahmet dayısına sordu:

— Mirzakerim ağabey kızını kocaya verdi mi, duydunuz mu?

Bu sorudan nedense Hamid'in yüzü bozuldu ve istemeye istemeye cevap verdi:

— Bundan haberim olmadı. Sanırım vermemiştir.

Rahmet sohbetin dışında bırakmamak için Otabek'i de araya aldı:

— Bizim Margilan'da bir kız var, — dedi, — öyle güzel ki, bu civarda benzeri olmaz diye düşünüyorum.

Hamid tuhaf bir hâlle yan gözle yeğenine baktı. Dayısının hâlinden habersiz Rahmet sözüne devam etti:

— Şehrimizde Mirzakerimbay adında bir tüccar var, bu onun kızıdır. Belki siz Mirzakerim ağabeyi tanırsınız, bir zamanlar Taşkent'te kutidarlık (hazinedarlık) yapmış?

— Hayır... Tanımıyorum.

Hamid'in yüzündeki deminki hâl daha da kuvvetlenmiş, sanki sabrı tükenmiş gibi görünüyordu. Rahmet devam etti:

— Evi pabuççular çarşısının köşesindeki binadır. Kendisi varlıklı bir adam; Taşkent eşrafının çoğuyla ilişkisi olduğundan belki babanızla tanışıktır.

— Belki, — dedi Otabek ve nedense elinde olmadan bir sarsıldı. Yüzünde bir değişiklik, vücudunda bir sarsıntı vardı. Ondaki bu değişiklikten Rahmet habersiz olsa da Hamid onu göz ucuyla takip ediyordu. Bu takip Otabek'teki o değişikliği sezdiği için mi, yoksa tesadüf müydü, bu konuda bir şey söylemek elbette mümkün değil. Bir süre daha sustular.

— Bize ne zaman misafir olacaksınız, Bek ağabey?

Rahmet'in bu sözüyle Otabek düşüncelerinden başını kaldırdı:

— Allah dilediği vakit oluruz...

— Hayır, Bek ağabey, — dedi Rahmet, — siz kesin bir gün tayin edin, biz buraya sizi davet etmeye geldik.

— Zahmete girmenin ne gereği var?

— Bunda zahmet denen bir şey yok. Elimizden gelse sizi bu saraydan eve taşırız. Şimdilik bir gün tayin edip bize misafir olun bakalım... Babam sizinle oturup Taşkent'in ahvalini konuşmaya can atıyor.

— Bu saraydan size taşınmam zor, — dedi Otabek, — ama babanızı ziyarete gitmeye her zaman hazırım.

— Sağ olun, Bek ağabey, geleceğiniz günü tayin edebilir misiniz?

— Bildiğiniz gibi geceleri boşum; bununla birlikte babanız hangi vakti seçerse kabul etmekten başka çarem olmaz.

— Sağ olun, — dedi Rahmet, — şunu da sizden sorayım: oturmaya yabancı kişiler de çağrılsa olur mu, rahatsız olmaz mısınız? Çağrılanlar da kendimize yakın ve ehil kişiler olur, mesela Mirzakerim Kutidar gibi.

Bu sırada Otabek'in rengi yine demincekinden değişti; ama sezdirmemeye çalışarak cevap verdi:

— Benim için fark etmez.

Yemekten sonra misafirler vedalaşıp çıktılar.$kitap$, 654) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 2, $kitap$2. Han Kızına Layık Bir Delikanlı$kitap$, $kitap$Otabek kendisiyle burada görüşen iki yabancıyı tanımadığından bir iki kez onları göz ucuyla süzdü. Bunu fark eden Ziya Şahici onları Otabek'e tanıttı:

— Amcalarınızı tanımıyorsunuzdur elbette, — dedi. — Bu zat babanızın yakın dostlarından Mirzakerim Kutidar. Bu zat da Andican tüccarlarından Ekrem Hacı.

Mirzakerim adlı adam kırk beş elli yaşlarında, kara kaşlı, kara gözlü, yakışıklı yüzlü, iyi giyimli biriydi; Ekrem Hacı ise elli beş yaşlarında bir ihtiyardı. Otabek, Mirzakerim Kutidar'ı yeniden süzdü.

— Babamın eski dostlarıyla tanıştırdığınız için teşekkür ederim, amca, — dedi ve Ekrem Hacı ile Mirzakerim ağabeye saygıyla eğildi. — Babam sizin gibi yakın dostlarına selam söylemeyi bana emanet etmişti.

— Sağ olsun, sağ olsun.

Meclis, Ziya Şahici'nin evinde Otabek'i ağırlamak için toplanmıştı; yukarıda adları geçen zatlardan başka Hamid, Rahmet ve Hasanali de vardı. Tanıştırmadan sonra Otabek'le Kutidar'ın gözleri sık sık karşılaşmaya başladı. Kutidar Otabek'e bir şey sormak için ağzını açacak olsa da Ekrem Hacı ile Ziya Şahici'nin bir konudaki sohbeti ardı arkası kesilmeden sürüp gidiyordu. Gözleri üçüncü kez karşılaştığında Kutidar gülümseyerek sordu:

— Beni hatırlayabiliyor musunuz, Bek?

Otabek dikkatle Kutidar'ı süzerek cevap verdi:

— Hayır, amca.

— Kaç yaşındasınız?

— Yirmi dört...

Kutidar kendi kendine bir hesap yaptı da:

— Gerçekten de beni hatırlayamazsınız, — dedi. — Ben Taşkent'te kutidarlık yaptığım sırada siz aşağı yukarı beş altı yaşında bir çocuktunuz... Sanki Taşkent'te dün oturmuşum, dün sizin evinizde misafir olmuşum gibi... Oysa gerçekte aradan on beş yirmi yıl geçmiş, siz de koca delikanlı olmuşsunuz; ömür atılmış ok gibiymiş.

— Siz bizim evde bulundunuz mu?

— Çok kere misafir oldum, — dedi Kutidar, — o zaman dedeniz de hayattaydı.

Bu ikisinin sözlerine kulak vererek kenarda oturan Hasanali de söze karıştı:

— Amcanız bizim eve gelip gittiği zamanlarda siz küçük çocuktunuz, Bek, — dedi. — Amcanız sizi kervansaraylara da götürürdü.

Otabek utangaç bir gülümsemeyle Kutidar'a baktı:

— Ne yazık ki hatırlayamıyorum, — dedi.

Kutidar yine bir şey söyleyecekti ki Ekrem Hacı ona fırsat vermedi.

— Hacı ağabeyimiz bugünlerde ne işle meşguller?

Otabek:

— Taşkent beyinin yanında müşavir olarak bulunuyorlar.

— Azizbek bugün de Taşkent'e hâkim mi?

— Öyle.

— Bey dediğin yerin dibine batsın, Aziz bacça deyin, — dedi Hamid ve Ekrem Hacı'ya bakarak güldü. — Daha yakınlarda Topal Müslüman'ın eğlencesi bu Aziz bacçayla kızışırdı, — dedi ve büyük bir şey keşfetmiş gibi mağrur, meclise göz gezdirdi. Hamid'in gereksiz yere kusur araması meclise yabancı gelmiş olmalı ki birbirlerine baktılar. Bu yersiz kurcalama meclisi biraz susturdu da sonra Ekrem Hacı sorusuna devam etti:

— Hâkiminiz çok zalimmiş, bu doğru mu?

— Doğru, — dedi Bek. — Azizbek'in zulmünden halkın canı burnunda.

Otabek'in bu cevabına yalnız Ekrem Hacı değil, meclisin öbür üyeleri de şaşırdılar.

Babasının velinimeti olan bir beyin zulmünü itiraf etmek gerçekten şaşılacak şeydi. Azizbek'in Türkistan hanlığının en zalim ve müstebit sayılan beylerinden biri olduğu ve kendi idaresindeki Taşkent halkına yaptığı zulümler Fergana'da dillere destandı; ama Ekrem Hacı'nın bu sorusu Azizbek'in en yakını olan birinin oğlunu sınamak içindi. Bu sınamanın sonucu Ekrem Hacı'nın şaşkınlığını artırdı ve işin sırrını öğrenmeyi merak etti:

— Babanız Azizbek'in müşaviriymiş, — dedi Ekrem Hacı, — neden onu biraz olsun yola getirmiyor?

— Bağışlayın, amca, — diye gülümsedi Otabek, — siz babamın müşavirliğini biraz başka türlü anlamışa benziyorsunuz... Bizim beylere hüküm verdikleri sırada müşavir olmak imkânsız bir şeydir. Babam Azizbek'in müşaviri ve yakın sohbet arkadaşı sayılsa da bu yalnızca önemsiz işlerdedir; bunun için size bir misal getireyim, bu iş daha yakınlarda oldu: Taşkent'teki cuma sohbet toplantılarından birinde bir adam Azizbek'i övüyor, buna karşı öteki «Ne diye bu kadar övüyorsun, Azizbek'in aslı bir bacçadır» diyor. Bu konuşmalarını kenardan dinleyen hafiyelerden biri bu sözü Azizbek'in kulağına ulaştırıyor. Ertesi gün Azizbek bu iki adamı huzuruna getirtip öveni büyük bir makamla ödüllendiriyor, ötekini ölüme mahkûm ediyor... Bu hüküm meclisinde hazır bulunan babam mahkûmun bağışlanmasını isteyince Azizbek cellada bağırıyor: «Çabuk götür!» Babam yine yalvarınca cellada emrediyor: «Elindekini bırak, yerine Hacı'yı götür!» İşte gördünüz mü babamın kadrini kıymetini.

— Öyleyse halk hana şikâyetname yazmıyor mu?

— Kaçıncı şikâyetnameyi soruyorsunuz, — dedi Otabek, — Azizbek'ten zulüm, cefa görenlerle birlikte şimdi onuncu şikâyetnamemizi göndermişizdir... Ama hanın yol göstericisi olan adamın kendisi zulümde Azizbek'ten birkaç basamak yukarıda yer tutan biri olursa, biz ne yapalım? Bununla birlikte şu da var ki, son zamanlarda Azizbek Hokand'ın yarlık ve fermanlarını önemsememeye başladı. «İtaatten baş çekmesin...» düşüncesiyle yazdığımız şikâyetlere merkezin göz yumması da mümkündür. Her hâlde Taşkent halkı Azizbek'in istibdadından bıkıp usandı, kimden yardım isteyeceğini de bilmiyor.

Yusufbek Hacı'nın nasıl bir adam olduğu özellikle Ekrem Hacı'nın aklına yattı, bu konuda daha fazla tartışılmadı ve söz başka konulara geçti.

Ziyafet samimiyetle verildiğinden sofra kıymetli misafire özel olarak çeşitlendirilmişti. Ziya Şahici ile oğlu Rahmet'in her an misafirleri sofraya buyur etmeleri ötekilerin iştahını açsa da bizim Otabek'e hiç etki etmiyor, düşünceli oturuyordu. Ne hakkında düşünüp neyi kuruyordu, bunu bilmek güç olsa da şu andaki bazı hareketleri dikkati çekecek kadardı: düşünürken gözleri elinde olmadan karşısındaki Kutidar'a bakıyor, Kutidar'ın gözü kendisine değer değmez gözünü ondan çekip sofradaki canının istemediği şeylere uzanmaya başlıyordu... Otabek'in bu hâlini meclistekiler sezmeseler de Hamid onu takip ediyor gibiydi.

— Ticaret için hangi şehirlere gittiniz, Bek? — diye sordu Kutidar.

— Kendi şehirlerimizin çoğunu gördüm, — dedi Bek, — Rus şehirlerinden Semey'e de gittim.

— Ha, ha, Semey'e de mi gittiniz? — diye şaşırdı Ziya Şahici.

— Geçen yıl gitmiştim, — dedi Bek, — gidişim elverişsiz bir zamana denk geldi, çok zahmet çektim.

— Gerçek tüccar sizmişsiniz, — dedi Kutidar, — biz bu yaşa geldik, daha kendi büyük şehirlerimizi bile göremedik; siz Rus'un Semey'ine kadar gitmişsiniz.

— Yürüyen derya, oturan hasır imiş, — dedi Ekrem Hacı.

Rus şehirlerine gidip ticaret yapanlar Türkistan'da çok az olduğundan, yabancı memleketler görmüş Otabek meclise ilginç geldi. Ruslar hakkında birtakım hayalî rivayetler duyup duran Kutidar ile Ziya Şahici gerçek durumu Otabek'ten öğrenmek istediler ve Semey'de görüp yaşadıklarını sordular. Otabek Semey hatıralarını anlattı. Rusların siyasî, iktisadî ve toplumsal ilerleyişlerini dinleyenleri hayretler içinde bırakacak kadar ayrıntılı anlattıktan sonra:

— Semey'e gitmeden önce kendi hükümdarlığımızı görüp başkaları da böyledir sanırdım, — dedi Bek, — ama Semey benim fikrimi altüst etti, beni de bambaşka bir adam yaptı. Rus'un idare işlerini görünce kendi idaremizin tıpkı bir oyuncak olduğunu itiraf etmeye mecbur kaldım... Bizim idaremiz bugünkü düzensizliğiyle böyle giderse hâlimizin ne olacağına aklım ermez oldu. Semey'deyken, kanadım olsa da vatana uçsam, dosdoğru han ordasına insem, Rus'un hükümet kanunlarını tek tek arz etsem, han da arzımı dinlese, bütün halka yarlık yazıp Rus'un idare düzenini yol gösterici yapmayı emretse, ben de bir ay içinde kendi halkımı Rus'unkiyle bir hizada görsem... diye düşünürdüm; ama kendi memleketime dönünce gördüm ki, Semey'de düşündüklerim, can attıklarım tatlı bir hayalmiş. Burada sözümü dinleyen kimse olmadı, olsalar da: «Senin arzunu bu hanlar dinler mi, bu beyler yerine getirir mi?» diyerek beni ümitsizliğe düşürdüler. Önceleri onların sözüne inanmazdım, sonra doğru söylediklerini anladım. Gerçekten de mezarlıkta «hayya alel felah» nidasını kim duyar ki?

Meclis Otabek'in Semey izlenimlerini zevkle dinlemiş, bugüne kadar kimseden duyulmamış fikirlerine şaşırmıştı. Geleceğin kaygısı rüyalarına bile girmemiş bu Türkistan babaları, Otabek'in yüreğinin derinliğinden çıkararak söylediği sözlerden nasipsiz kalmadılar:

— Emir Ömer Han gibi adil bir padişah olsa, — dedi Kutidar, — biz de Rus'u geçerdik.

Ziya Şahici:

— Bu hâle düşmemiz kendi huyumuzdan, tabiatımızdan.

Ekrem Hacı:

— Doğru.

Hamid de ötekilerden geri kalmamak için: «Allah kâfire dünyayı vermiş» deyiverdi.

— Bence Rus'un bizden üstünlüğü birliğinden olsa gerek, — dedi Otabek, — ama bizim günden güne geriye gitmemize kendi aramızdaki çekişme sebep oluyor, diye düşünüyorum; başka bir deyişle Ziya amcanın fikirleri kısmen doğru. Aramızda bu korkunç durumu hakkıyla anlayacak iyi insanlar yok; aksine bozguncu ve fitneci unsurlar kök salıp her zaman saf halkı felaket çukuruna doğru çekiyorlar. Bugünkü Karaçapanlılar ile Kıpçaklar çekişmesini size bir örnek olarak göstereyim: düşünülsün, bu çekişmelerden bize ne kadar fayda, Kıpçak kardeşlere ne menfaat hâsıl oluyor? Bundan faydalananlar ancak iki halkın arasına düşmanlık tohumu saçan birkaç fitneci başkandır. Mesela Müslümankul'u kim halis bir adam sanıyor? Onun memleket için kan dökmekten başka neye faydası dokundu? Müslümankul kendi garazı yolunda arada olmayan çekişmeleri kışkırtıp damadı Şirali Han'ı öldürdü, günahsız Murat Han'ı şehit etti, koyun gibi uysal Taşkent hâkimi Salimsakbek'i öldürüp yerine Azizbek gibi bir zalimi koydu, kendini de binbaşı ilan edip akılsız bir çocuğu (Hudayar'ı) han yaparak halkın sırtına bindi. Tamam, eğer Müslümankul bu işleri iyi bir amaç güderek yapsa, zalimleri ortadan kaldırıp memlekete huzur verse, ona kim ne diyebilirdi? Oysa Taşkent tarihinde benzeri görülmemiş Azizbek gibi bir vahşiyi ancak bu Müslümankul'un elinden aldık. Eğer Müslümankul gerçek insan olsaydı, insandan vahşi doğduğunu kimse duymuş değildir. Madem ki kendi garazları yolunda istibdat yoluyla halkın üzerinde hüküm sürenler yok edilmiyor, bize kurtuluş yoktur; ancak böyle garazcıları, kim olurlarsa olsunlar, iş başından kovmak ve yerlerine iyi, halis insanları oturtmak kurtuluşumuzun biricik yoludur.

Otabek meclise tamamen yeni ve duyulmamış fikirler söyledi; onlar Bek'in ağzına bakakalmışlardı. Gerçekten de aradaki bitmez çekişmelerin asıl kaynağını iyi kavrayıp tahlil ediyor ve doğru değer biçiyordu. Onun bu yoldaki düşünce ve fikirleri meclise karışmış ipin ucunu bulup vermiş gibi oldu ve sözle olmasa da mana bakımından onların takdir ve alkışlarını aldı.

Otabek yatsı namazı için abdest almaya misafir odasından çıkmıştı; arkasından:

— Babasının oğlu işte, — diyerek Ziya Şahici misafirlere baktı.

— Ömrü uzun olsun, — dedi Ekrem Hacı, — delikanlılarımızın en akıllısıymış... Han seçmek benim elimde olsaydı, Otabek'i han yapardım... Kendisi okumuş mu?

Bu övgülerle derisine sığmaz olan Hasanali cevap verdi:

— Taşkent Beylerbeyi medresesinin önde gelen talebelerindendi; ama üç yıl kadar oldu, efendimiz medreseden alıp ticaret işine koydular.

— Allah her şeyi vermiş bir delikanlıymış, — dedi Kutidar.

Meclis ehli Otabek'i göklere çıkararak övüyordu; ama Hamid bu övgülere katılmıyor ve bir şeye diş biliyormuş gibi görünüyordu. Bu arada Kutidar'ın Hasanali'ye «evli mi?» diye sorması Hamid'i yine başka bir hâle soktu. Hasanali'nin, soranın sorusuna Bek'in kız beğenmemesini sebep göstererek bugüne kadar evlenmediğini ayrıntılarıyla anlatmasından sonra Hamid'in sabrı tükenir gibi oldu:

— Belki beyinizin gözü han kızındadır, — dedi alayla Hamid, — böyle delikanlılar evlendiklerinde de el kızını ömür boyu azap içinde yaşatırlar...

Sebebini anlamak güç olan bu alaya karşı Hasanali susmadı:

— Onun han kızı almak niyeti olduğunu bilmiyorum, — dedi gülümseyerek, — ama o han kızını alsa layık olmayacak bir delikanlı değil... Hatta altınla satın alınmış kölesi olduğum hâlde bana bile sert söz söylemekten sakınan bir delikanlı, nikâhındaki hür bir kıza elbette eziyet etmez diye düşünürüm. Karısını döven ve kadın üstüne kadın alıp karılarına zulmeden bazı hayvan tabiatlı insanlardan olması bence ihtimalden çok uzaktır, kardeşim Molla Hamid...

Hasanali geçen bölümde Hamid'in kendi ağzından karılarına karşı kamçı kullandığını duymuştu. Buna göre bu son cümlesi Hamid'in başını yere eğdirdi, ağzını açmaya mecal bırakmadı. Ziya Şahici kayınbiraderi Hamid'e «Tuzlandın mı?» der gibi baktı ve Hasanali'den özür diledi:

— Bağışlayın, baba, bizim Hamidbay böyle kaba sözler için yaratılmış bir adamdır.

Kutidar da Hasanali'nin gönlünü aldı:

— Sözünüz doğru, baba, — dedi, — Otabek han kızına layık bir delikanlıymış.

Hamid'e tartışacak yol kalmamıştı. Tuhaf bir şekilde sırıtıp göz ucuyla Hasanali'ye baktı.

Yemekten sonra önce Hamid, sonra öteki misafirler dağıldılar. Otabek'le Kutidar'ın yolları bir olduğundan birlikte gittiler. Kutidar evine dönerken Bek'le vedalaştı:

— Mutlaka öbür gün bize buyurursunuz, tamam mı?

— Peki, amca.

— Bizim ev şu köşedeki kapı... Dönüp bugün bizde kalsanız olmaz mı?

— Sağ olun... Hoşça kalın, esen kalın.

Durup konuştukları yerden vedalaşıp uzaklaştıktan sonra, oradaki bir köşeden çapanına bürünmüş biri çıkıp demin onların geldiği tarafa doğru yürüdü...$kitap$, 736) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 3, $kitap$3. Bek Âşık$kitap$, $kitap$Saray derin uykuda, gece yarısı. Hasanali odanın uzun burmalı kilidini açıp içeride mum yaktı ve Bek'in yatağını serip onun girip yatmasını bekledi. Ama Otabek nedense hemen girmedi. Odanın kapısının açıldığından, mumun yakılıp yatağın serildiğinden sanki habersizmiş gibi direğe yaslanmış, donmuş duruyordu.

— Yatağınızı serdim, Bek.

Otabek bu sözle odaya girdi, gidip yatağının yanına oturdu. Hasanali Bek'in soyunup yatmasını bekliyordu, çünkü onu yatırıp yanan mumu kendisiyle öbür odaya götürmek istiyordu. Ama Otabek yatağının yanına oturdu da yine düşüncelere daldı... Otabek birkaç günden beri Hasanali'nin gözüne başka türlü görünüyordu.

Hasanali beş altı günden beri Otabek'te o güne kadar görülmemiş tuhaf bir hâle şaşıp duruyordu. Hasanali'yi şaşırtan hâl de Bek'in böyle düşünceler içinde her şeyi unutması ve başka işlere ilgisiz, aldırışsız kalmasıydı. Hasanali Bek'in şimdiki iğnesinden ipliğine kadar tuhaf hâlini uzun süre izledi. Ama Otabek düşünmekten bıkmasa da Hasanali izlemekten bıktı.

— Bana bir işiniz yok mu?

Otabek bu sözü anlamadı galiba, kalkıp Hasanali'nin yüzüne baktı da yine gözünü bir noktaya dikip kaldı. Bu hâlden Hasanali'nin endişesi arttı, Bek'in bu kadar dalgınlaşmasına ne mana vereceğini de bilemiyordu. Otabek bu hâlde daha bir süre oturdu, sonunda uykudan uyanan biri gibi silkinip kendisini izleyene baktı:

— Çıkıp yatmıyor musunuz?

— Bana bir işiniz yok mu?

— Ne işim olsun, mumu da alıp gidin.

Hasanali mumu alıp kendi odasına çıktı. Onun odası Otabek'inkiyle aynı sıradaydı; kumaş, ayakkabı ve bunun gibi mallarla doluydu; Otabek'ten ayrı bir odada kalması da bu malları beklemek içindi. Hasanali yatağını sererken «tövbe» deyiverdi.

Yukarıda söylendiği gibi, Otabek'teki bu hâli bir haftadan beri fark etse de şimdiki gibi endişeye düşmemiş ve bu kadar dikkat etmemişti. Efendisinin oğlundaki bu hâl onu türlü türlü düşüncelere sürüklemeye başladı. Yatağının üstüne oturmuş, ak sakalını sağ eliyle tutamlayıp düşünüyordu: Ticarette bir hata mı yaptı, Ziya Şahici'nin evinde yemekten doğru dürüst yemedi, bir ağrısı mı var acaba... Gurbette hastalanırsa... Ama bu düşüncelerinin hiçbirine kendisi kanmadı. Çünkü ticaret işleri ondan gizli değildi, hastalansa da elbette şikâyet duyardı.

Düşündü düşündü, hiçbir şeye aklı ermeyince kalkıp rafta yanan mumu söndürdü. Oda önü arkası seçilmeyecek kadar karardı. Karanlıkta el yordamıyla odanın kapısına geldi de gıcırdatmadan, sakınarak kapıyı açtı ve yavaşça dışarı başını uzatıp sarayı gözetledi. Kimse olmadığına kanaat getirip mestli ayağını usulca basarak Otabek'in odasının yanında durdu, sarayı yine gözden geçirdi. Saray kapkaranlık, derin uykudaydı; ama bu sessizliği sarayın ahırındaki atların kart kurt saman çiğnemeleri ve civardaki horozların ötüşleri bozuyordu. Hasanali yavaşça pencerenin altına uzanıp oda içine kulak verdi. Oda içi sessizdi. Aradan üç dört dakika geçti, odadan çıt çıkmadı. Birkaç dakika daha kulak kesilip durduktan sonra yerinden kalkacaktı ki içeriden «offf» diye bir inilti duydu. Hasanali'nin kulakları dikildi, kalktı; gözleri faltaşı gibi açılmıştı.

— Bek hasta, — dedi içinden ve kararlı adımlarla odanın kapısına yürüdü. Kapıyı açıp Otabek'in yanına girecekti. Kapıyı itmeye giden elini bırakıp «belki hasta değildir» diye durdu. Gireyim mi, girmeyeyim mi diye duraksadıktan sonra yürüyüp kendi odasına geldi. Ama Otabek hakkındaki kaygısı demincekinden on kat artmıştı. Soyunup uyumak için yatmışsa da Bek'in durumu onu göz yummaya bırakmadı. Bek hakkında türlü türlü düşüncelere dalıyordu. Yusufbek Hacı'nın «Oğlum genç, sen dünyanın sıcağını soğuğunu tatmış, güvendiğim adamsın. Oğlumun her hâlinden haberdar olmak senin görevindir» diye tembihlemesi, Otabek'in annesi Özbek Ayım'ın yaşlı gözlerle: «Seni Allah'a, Otabek'i sana emanet ettim!» diye yalvarışları, ağlayışları kulaklarının dibinde tekrarlanıyor gibiydi. Uyuyamadı. Gömlekle sırtına çapanını alıp kalktı, odadan çıkıp yine Otabek'in penceresinin altına gelip oturdu.

Gece ayazdı, dondurucu rüzgâr dört bir yana koşup can yakmak istiyordu. Hasanali yarı çıplak hâlde büzülmüş, pencere altında, ayazın kucağında oturuyordu. Yediği soğuğa aldırmıyor, vücudunu ayaza teslim edip aklını oda içine göndermişti.

Oda içine bir süre kulak verip oturduktan sonra uzun bir nefes alıp başını aralıktan çekti; Otabek'in mışıl mışıl uyuyan sesini duyunca bir derece rahatladı. Vesveseden kurtulur gibi olsa da yerinden kıpırdamadı, nedense soğuktan büzülerek oturmaya devam etti. Aradan birkaç dakika daha geçince Hasanali tamamen rahatladı, kalkıp gidecekti ki o sırada içeriden bir sayıklama duydu:

— «Kara gözleri, keman kaşları...»

— A-a-a, — dedi Hasanali ve yeniden kulağını aralığa götürdü. Şimdi bütün varlığı kulak kesilmiş, kendini unutup bütün dikkati oda içine akmıştı.

Aradan çok zaman geçmedi, demincek sayıklama yine tekrarlandı:

— «Ay gibi yüzler, gülerek bakışlar, ürkerek kaçışlar... Off».

Hasanali için ilkinde anlaşılmadan kalan manalar bu son sözle çözüldü. Hasanali artık oturmayı gereksiz bulup kalktı, odasına girerken başını sallayıp kendi kendine söylendi:

— Bek âşık!

Yatağının üstüne çapanını örttü de yorganının içine girip oturdu ve «gerçekten âşık mı?» sorusunu gönlünden geçirdi. Tanımadığı bir şehirde, kimin olursa olsun kızına rastlasın, beş altı gün içinde bu derece, uykuda bile... meseleye bu açıdan bakınca Bek'in aşkına inanası gelmiyordu. Ama öte yandan, kulağının dibinde Bek'in kendi ağzından duyulan «gülerek bakışlar, ürkerek kaçışlar...» sözleri tekrarlanıyor ve efendisinin oğlundaki birkaç günlük değişikliğe aşktan başka bir hâdise diye mana veremiyordu. Bu iki türlü meselenin önünü arkasını çevirip tartıştı ve ölçtü. Hasanali'nin kendisi terazinin inanmamak kefesinde olsa da «gülerek bakışlar, ürkerek kaçışlar» hâlâ kulaklarının dibinde tekrarlanıyordu. Gece sabaha yaklaşmış, onun uykulu beyni bu muammayı hiçbir şekilde çözemiyordu. Çok düşündüyse de bir karara varamadı. Ama yarın Bek'in kendisini sınamaya niyet ederek gözü uykuya daldı.$kitap$, 329) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 4, $kitap$4. Margilan'ın Havası Yaramadı$kitap$, $kitap$Sabah çayı hazırlanmış. Otabek suskun oturuyor, Hasanali ise onun hâlini izliyordu. Aradaki sessizlik birer kâse çay içilene kadar bozulmadı. Sonunda Hasanali Otabek'in yüzüne birkaç kez göz atıverdi.

— Birkaç günden beri biraz suskun görünüyorsunuz?

Otabek soruyu sorana baktı ve onaylar bir işaret yaparak:

— Bilmem, — dedi ve biraz durup açıkladı. — Suskunluğum size de mi sezildi, bilmem... Margilan'ın havası mizacıma uymadı galiba...

— Dediğiniz gibi, — dedi Hasanali. — Margilan'ın havası bozukmuş, bir iki günden beri benim de hâlim değişmeye başladı. Margilan'dan çabuk yola çıkmazsak ben de işe yaramaz hâle geleceğe benziyorum...

Bu sözden sonra Hasanali'nin gözü Bek'e dikilmişti; eğer geceki sayıklama Hasanali'nin düşündüğü ihtimale uyuyorsa, kendi bu sözünün Otabek'te bir değişiklik yapacağından şüphe etmiyordu.

Otabek çıkmaz sokakta kalmış gibi oldu, cevap vermekte zorlandı:

— Gideriz, — dedi biraz düşündükten sonra, — mal fiyatları konusunda anlaşamıyoruz, alıcılar ucuz istiyor. Bu yüzden birkaç gün daha kalmamız gerekecek mi acaba. Bilmem...

Hasanali'nin sınaması sonuca ulaşmış gibi oldu; hatta yukarıdaki cevabı duyduğu sırada nedense kendini tuhaf bir gülmekten zor tutmuştu. Ortaya yine suskunluk hâkim oldu; Hasanali işi biraz daha açmakla bu hâliyle bırakıp gitmek arasında çekişiyordu. Hasanali kendini Bek'in her sırrına sadık saydığından, gerçekten de Otabek'e mahrem olmaya layık bir şefkate sahip olduğundan, efendisinin oğluyla açık konuşmaya karar verdi. Birkaç dakika giriş için plan kurup oturduktan sonra dile geldi:

— Oğlum, Otabek.

— Söyleyin.

— Söyleyin bakalım, ben sizin neyinizim?

Otabek, Hasanali'nin maksadını anlayamayarak belirsiz bir bakışla ona baktı:

— Siz mi? — diye gülümsedi. — Babam olmasanız da beni babalık sevgisiyle seven sadık ve şefkatli bir insansınız, yani manevi babam.

— Aferin, oğlum, — dedi Hasanali, — cevabınız benim düşündüğüm gibi. Şimdi sizden şunu da sorayım: efendisine sadık bir köle, sizin deyişinizle manevi bir baba, kendi oğluna kötülük diler mi, bu konuda cevap verin bakalım?

Otabek bu beklenmedik soruya şaşırdı:

— Sözünüzü anlayamadım, baba, — dedi, — öyle olsa da cevap vereyim: bugüne kadar siz yalnız benim değil, ailemizin babası makamında durup iyilikten başka bir şey dilemediniz.

Hasanali yüzünü bozmadı:

— Önceleri belki öyleydi, ama şimdi, özellikle siz...

— Özellikle ben... açık konuşun.

— Özellikle sizin bana beslediğiniz güven tükenmiş gibi; kendimden ne kusur geçtiğine şaşıp kalıyorum.

— Tuhaf sözler söylüyorsunuz, — dedi Otabek, şaşkınlığı artmıştı. — Bana ne kötülük dilediniz ki size güvenim bitsin? Vesveselenmenin yeri yok; bundan sonra da hem sizin hayırhah öğütlerinize, hem varlığınıza muhtacım; emanetim, başka her şeyim bundan sonra da ana karnında saklanır gibi sizde saklanacağına inanıyorum, buna sizin de emin olmanız gerek, baba.

— Ama... dil ile gönül ayrı ayrı şeylerdir, oğlum...

Otabek bu ters ve sert karşılıktan sabırsızlandı:

— Yanılıyorsunuz, baba.

— Yanılmıyorum, aksine bilerek, kanaat getirerek söylüyorum.

— Dilimle gönlümün ayrı olduğunu ispat edin.

Hasanali sitemli bir tavırla kaşlarını çattı ve:

— Benden gizleyip durduğunuz bir sırrınız var, — dedi.

— Sizden gizlediğim bir sırrım mı var?

— Var oğlum, var, — dedi Hasanali, — eğer davanız doğruysa, bana gerçekten kendi adamım diye bakıyorsanız o sırrı gizlemeyin.

Otabek birden değişip demincek sinirli hâlini kaybetti; yine de kendini toplayıp güler gibi yaptı:

— Demek sizden gizli sırrım var, öyle mi?

— Var.

— Öyleyse lütfen keşfinizi söyleyin.

Hasanali kâseyi ağzına götürüp çayı höpürdetti, keşfini açtı:

— Margilan'a geldiğiniz günlerden itibaren sizde tuhaf bir hâl var, — dedi, — siz bu hâli «Margilan'ın havası yaramadı» diye yorumlasanız da ben bundan başka şeyler seziyorum...

Otabek kendisine sertçe bakıp duran Hasanali'den yüzünü yana çevirmeye mecbur oldu. Sanki bu büyücü ihtiyar bütün sırları yüzünden okuyordu. Hasanali'nin hâlâ kendisine baktığını bilerek alnını kaşır gibi yaptı:

— Peki, devam edin...

— Bu sırrınızı benden gizlemek istiyorsunuz, — dedi tam bir kanaatle Hasanali, çünkü artık kendi keşfine çok inanmıştı. — Peki, gizlemeye belki hakkınız da vardır... ama böylece sır saklamakla bir sonuca varmak mümkün mü?

— ...

Otabek kıpkırmızı kızarıp günahkârlar gibi yere bakmıştı. Hasanali'nin yüzüne babaca bir merhamet ifadesi gelip yaşlılara özgü ahenkli bir sesle Bek'in üzerindeki ağır yükü almaya başladı:

— Ayıbı yok, oğlum, — dedi, — sevgi pek az delikanlıya nasip olan bir gönül cevheridir. Bununla birlikte çoğu zaman insana zararlı da çıkar. Bu yüzden güç harcayarak da olsa unutmak, çok düşünmemek gerekir.

Bu son sözle Otabek kalkıp Hasanali'ye baktı ve uzun bir nefes alıp yine yere baktı. Sanki bununla «unutmak mümkün değil» diye kesin bir söz söylemişti. Araya sessizlik girdi. İkisi de düşünceye dalmıştı. Hasanali'nin aşırı dalarak düşündüğü zamanlarda sakalını kıvırıp ısırmak gibi bir âdeti vardı, şimdi de sakalını çiğnemekle meşguldü. Uzun uzun düşündükten sonra işin açılmadan kalan kısmını çözmeyi başka bir vakte bırakmaya karar verdi. Çünkü Otabek bu kadarına bile epeyce kızarıp bozarmıştı.$kitap$, 299) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 5, $kitap$5. Güvey Dediğin Böyle Olmalı$kitap$, $kitap$Pabuççular pazarı ve onun köşesindeki ev... Okuyucu elbette bu evin sahibiyle tanışıktır. Görünüşsüz, kir bağlayıp kararmış, çok hizmet edip yaşlanmış, açılıp kapandıkça türlü türlü feryat eden, burada sayılan sıfatlarını bir araya toplayıp sonuç çıkarınca «şartı gitmiş, partı kalmış» bir kapının eşiğinden üç dört adım içeri girilince Buhara zindanlarından biri hissedilir ve karanlık dehlizin sonundaki aydınlığa doğru acele edilir. Tökezleyip sürtünerek dehliz zindanından kurtulunca büyük bir arığın kıyısına, saray gibi bir avluya çıkılır ve rahat bir nefes alınır. Avlunun doğusunda batıya bakacak şekilde yapılmış, pek övülecek olmasa da zamanının önde gelen binalarından sayılan bir eyvan ile bir eve göz ilişir. Avlu ve binalar insandan boş; bu yüzden bu avlunun ailenin dış kısmı, yani misafirhane olduğu anlaşılır. Avlunun kuzey ve batı tarafları küçük odalarla çevrilmiş; bu odaların bütün kapıları kapalı ve kilitli olup mallarla dolu olduğu ve ev sahibinin varlıklı biri olduğu bilinir. Avlunun güney tarafı dükkânların arkasıdır, ama oraları büyük kiraz ağaçları kaplamaktadır.

Şimdi biz dış avluyu bırakıp misafirhanenin yanından içeri gireceğiz. İç avlunun dehlizi de ötekisi gibi üstü ve yanları kapalı, karanlık; dehlizin sonuna varıp sağa yürünürse ahıra, sola yürünürse ilk girdiğimiz gibi büyük bir avluya çıkarız. Avlunun dört tarafı türlü ihtiyaç binalarıyla, baştaki binanın iki yanı büyük odalarla çevrilmiştir; bu iki odanın arasına oturtulmuş çinili ve nakışlı dört sütunlu eyvan bu avlunun ilk göze çarpan güzelliklerindendir. Bu dört sütunlu eyvanın ortasında, üstüne atlas yorganlar örtülmüş tandırın baş tarafında duvara yaslanarak, yüzüne kara çuha geçirilmiş samur kürk giymiş bir adam oturuyor. Bu adamla ikinci kez tanışmayacağız, çünkü bu kişi okuyucunun tanıdığı Mirzakerim Kutidar'dır. Tandırın iki yanında iki kadın: bunlardan biri içine atlas gömlek, üstüne sade han atlası entari giymiş, başına beyaz örtüyü gelişigüzel atmış, otuz beş yaşlarında güzel, biçimli bir kadın. Yüzünden yumuşaklık, kocasına itaat, doğruluk manaları damlayan bu kadın Kutidar'ın hanımı Oftob Ayım'dır; ikincisi yetmişini geçmiş bir kocakarı.

Oftob Ayım'ın annesi Ayşe Bibi. Ocak başında iriyarı, kırk beş yaşlarında bir kadın daha çay kaynatıp dolaşıyor. Bu kadın ailenin cariyesi Toybeke'dir. Bunlarla tanışmayı burada bırakıp eyvanın sol tarafındaki pencereden odaya giriyoruz ve odanın başköşesine serilmiş atlas yorgan, kuş tüyü yastık kucağında, soğuktan üşenerek mi yoksa başka bir sebeple mi uyanık yatan bir kız görüyoruz. Kara zülfü kuş tüyü yastığın türlü yanlarına düzensizce dağılmış; koyu kıvrık kirpikler altındaki simsiyah gözleri bir noktaya dikilmiş, sanki bir şey görmüş gibi... Kapkara keman, son derece ince, çekik kaşları çatıldığında sanki bir şeyden ürkmüş gibi... Dolunay gibi lekesiz ak yüzü biraz kızarmış, sanki birinden utanmış gibi... Bu sırada yorganı kıvırıp tutan ak, nazik elleriyle ince burnunun sağ yanında, tabiatın son derece usta eliyle kondurulmuş kara benini kaşıdı ve başını yastıktan kaldırıp oturdu. Sarı Rus atlası gömleğin üstünden orta boy göğsü biraz kabarıyordu. Kalkıp oturunca başını bir silkti de ürperdi. Silkinmenin ardından dağılmış saç telleri yüzünü sarıp onu can yakıcı bir hâle soktu. Bu kız suretinde görünen melek, Kutidar'ın kızı Kumuşbibi idi.

Kumuşbibi birkaç günden beri soğuk alıp baş ağrısı ve göz kararmasına benzer ağrılardan şikâyet edip duruyordu; bu yüzden annesi «rahat uyusun, fazla yorulmasın» diye bugün onu namaza bile uyandırtmamıştı. Kumuş giyinip odadan çıktı, Toybeke'nin hazırlayıp verdiği sıcak suyla yüzünü yıkadı. Odasına girip kurulanıp düzeldikten sonra eyvana çıktı. Eyvandakilere selam verip babasının yanına gelip oturdu.

Kutidar kızını süzdü:

— İyi misin, kızım?

— Hayır, babacığım, başım hâlâ ağrıyor.

Kutidar kızının alnını tuttu:

— Eyvah, Kumuş, hâlâ ateşin var, — dedi. — Kendini koru kızım, yatağını kalın yapıp sarınıp yat; terlersen açılırsın, kızım. Toybeke, Kumuş'un çayını sütle beyazlatıver bakalım.

Oftob Ayım kocasının sözünü kuvvetlendirdi:

— Ateşi var, yüzü de kızarıp şişmiş.

Ruhsuz sesiyle Ayşe Nine de söze karıştı:

— Siz gece haberiniz olmadı, beni nasıl da korkuttu, ödümü kopardı. Ateşin içinde ne idüğü belirsiz sözler söyleyip durdu...

Kumuşbibi birden ninesine bakıverdi.

— Hepsi o hastalık hararetinden, — dedi Kutidar. — Ben bugün bir hekime sorayım bakalım... Al kızım, şu kâsedeki çayını iç bakalım, — dedi ve kızını bir kez daha süzdü.

Çay içildikten sonra Kutidar fatiha okuyup yerinden kalktı:

— Sana söyleyeyim, — dedi kalkarken Kutidar Oftob Ayım'a, — bu akşama bir misafir çağırmıştım. Cariyeni çıkarıp misafirhaneyi temizlet. O yeni kaplattığın yorganları ver, tandıra onu örtsün. Büyük halıyı da çıkar; odanda meyve var mıydı?

— Var.

— Varsa iyi. Biraz sonra et getirtirim, börek pişirin.

Oftob Ayım börek pişirilmesinden o günkü misafirin sıradan biri olmadığını anladı.

— Nasıl bir misafir?

— Sen tanımazsın, Taşkentli bir delikanlı; bir de buradaki üç dört dost.

Tamam mı, söylediklerimi anladın mı?

— Anladım, anladım.

Kumuşbibi babasının sözüne aldırış etmedi. Kutidar dükkânına gittikten sonra Oftob Ayım Toybeke'yi misafirhaneye gönderdi, kendisi de hamur yoğurmaya oturdu.

Kumuşbibi suskundu. Bir şey hakkında mı düşünüyordu, yoksa baş ağrısı mı şiddetliydi, her hâlde akşamsefası çiçeği gibi kapalıydı. Karşısında oturan ninesinin geçmişten anlattığı hikâyelere üşenerek kulak veriyor, gönlünü açmak için söylenen tuhaf sözlere gülümsemekle karşılık veriyordu.

Kumuşbibi bir saatini böyle geçirdi, sonra kalkıp küçük, zarif ayaklarına babasının yakınlarda alıp verdiği kala pabucunu giydi ve mutfak işiyle uğraşan annesinin yanına gitti.

Kumuşbibi şimdi on yediyi bitirip on sekize adım attığından boyu da annesine yetişmek üzereydi, ama gövdesi annesine göre daha dolgundu. Annesinin işine biraz baktıktan sonra dışarıya doğru gitti. Eyvanın bir kenarından misafirhanede halı seren Toybeke'ye bakar gibi yaptı da eyvanın orta direğine gelip yaslandı. Şimdi demincekine göre biraz hafiflemiş gibiydi; can alıcı kara gözleri hareketlenmeye başlamış, kızarmış al yanakları biraz açılmıştı. Eyvan direğine yaslanınca kara çekik kaşlarını çatıp sokak dehlizine doğru baktı, biraz bakıp durdu da eyvandan yere inip dehlize doğru, arık kenarına gitti.

Su bir dükkânın altından çıkıp bu avluda üç dört kulaç kadar açık havada akıyor ve köprü-damın altına gidiyordu. Kumuşbibi arık kenarından bir yeri gözüne kestirdi de sıçrayıp öbür yanına geçti ve çömeldi. Gözleri usulca suyun üstüne eğildi. Arığın tertemiz berrak suyu uysalca akıp geliyor, Kumuşbibi'nin karşısına gelince sanki ona saygı göstermek için yavaşça bir kez dönüveriyor, kendi üstünde oturan büyücünün büyüsüne tutulmuş gibi daha büyük bir halkada bir kez daha dönünce usulca köprünün altına akıp gidiyordu. Arık suyunun bu sonsuz hareketini uzun uzun seyredip oturduktan sonra el uzatıp sudan aldı ve yüzünü yıkadı. Yüzünü öpüp düşen su damlalarıyla arık harekete gelip çalkalandı; sanki suyun içinde bir fitne kopmuştu... İkinci, üçüncü kez yüz yıkayışta bu fitne daha da şiddetlendi...

Nazik ayaklar yoruldu galiba; sedef gibi ak dişlerini bir iki kez çalkaladı, arık kenarını ve sularını bırakıp gitti. Demincekine göre epey hafiflemiş olarak içeri girdi, hareketleri de bir hayli değişmişti. Ayşe Nine ondaki bu değişiklikten sevindi:

— Hafifledin mi, kızım?

— Şükür...

— Artık fazla yorulma kızım, rahat otur.

Kış günleri bir tutam olur, «hah» demeye kalmadan akşam olur. Bugün de «hah» demeye bile kalmadan akşam olmuş, misafirlerin gelişinin üzerinden yarım saat kadar zaman geçmişti. Kutidar misafirleri içtenlik ve samimiyetle ağırlıyor, ziyafet koyusu sulusuyla dopdolu sürüyordu. Toybeke iç ile dış arasında koşarak sofra yeniliyor, çay taşıyordu. Hizmet bitmek üzereyken Toybeke soğumuş yemeğini yemek için Oftob Ayımların yanına oturdu.

Sözden söz açılıp Oftob Ayım Toybeke'ye sordu:

— Misafirler nasıl adamlarmış, tanıdın mı?

— Siz o genç misafiri görmediyseniz dünyaya gelmemişsiniz, — dedi Toybeke yemeği sağlı sollu çiğneyerek, — öyle güzel, öyle akıllı, üstelik herkesten yukarıda oturuyor; daha yirmisine bile varmamıştır, bıyığı da yeni yeni çıkıyor... Tam bize güvey olacak bir delikanlıymış, — dedi ve Kumuş'a bakarak güldü.

Bu sözden Oftob Ayım da gülümseyerek kızına baktı:

— İşte, Kumuş, duydun mu ablanın sözünü; Toybeke sana koca bulmuş, sen ise başım ağrıyor diye yatıyorsun.

Kumuşbibi'nin sezilir sezilmez gülümsemesinden yakut gibi dudakları altındaki sedef gibi ak dişleri göründüyse de bu hâli çabucak somurtkanlığa dönüştü.

— Kalan hizmetlerinizden biri de artık bana koca bulmaktı.

Toybeke Kumuş'un somurtmasına aldırmadı:

— Ey... kardeşim, sen daha bilmiyorsun, — dedi, — o delikanlıyı bir görsen, «hu» deyip gidiverirsin... Sen değil, şu yaşımla benim bile ona varasım geldi, — dedi ve kahkahayı bastı.

Kumuşbibi birden yüzünü Toybeke'den çevirdi.

— Çabuk varıverin.

— Keşke varabilsem, — dedi Toybeke, — ben onun bir tüyüne bile değmem. Ama sen ona denk olurdun. «Denk denkiyle, tezek çuvalıyla».

Ha-ha-ha!..

Toybeke'nin böyle şakaları başka zamanlarda Kumuş'u epeyce güldürse de şimdi ona hoş gelmedi galiba; kızgın kızgın yatmak için odasına girip gitti. Oftob Ayım «çocukluktur» diye düşünmüştü. Bu yüzden bu konuda söz açmadı.

— Dışarıdan bir haber alın bakalım, abla, — dedi Oftob Ayım, — çay gerekti mi acaba.

Toybeke yemeğini apar topar yiyip dışarı çıktı. Aradan bir dakika geçti geçmedi, telaşla eyvana geldi:

— Tuh, kuruyası, canım çıktı ya!

Bir saatten beri seccadeden kıpırdamadan tespih çeken Ayşe Nine Toybeke'yi baştan ayağa süzüp yine işiyle meşgul oldu. Oftob Ayım ilgisizce gülümseyerek tandırdan sordu:

— Ne oldu, bu ne korku?

Toybeke soluğunu düzeltip direğin dibine oturdu:

— Enişteden sofrayı alıp silkelemek için kiraz ağacının yanından geçiyorum, bir belaya çarpıp gittim. Korkudan az kalsın feryadı basacaktım... Galiba misafirlere bakıyormuş.

— Kim belaymış?

— Karanlıkta iyi seçemedim, suratını alacakaranlıkta o kara Hamid'e benzettim. Ya oydu ya başkası, Allah bilir; hışır hışır etti de çıkıp gitti.

Kutidar misafirleri uğurlayıp yatmak için soyunurken Oftob Ayım sordu:

— Güzel delikanlı, akıllı delikanlı diye öve öve Toybeke'nin bağırsakları koptu; kimdi o?

— Misafirimiz oydu, — dedi Kutidar, — Taşkentli Yusufbek Hacı adlı yakın dostumun oğlu.

— Toybeke'nin övdüğü kadar var mı kendisi?

— Var, — dedi Kutidar ve iç geçirdi, — Allah insana oğul verirse böylesini versin.

Oftob Ayım güle güle Toybeke'nin Otabek hakkında söylediği sözleri ve Kumuş'la olan atışmasını anlattı. Kutidar da gülmekten kendini tutamayarak:

— Senin delinin aklı bela; güvey dediğin böyle olmalı, — dedi.$kitap$, 611) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 6, $kitap$6. Taşkent Üzerinde Kanlı Bulutlar$kitap$, $kitap$Bu günlerde Margilan'da şöyle bir haber yayıldı: «Taşkent hâkimi Azizbek Hokand'a karşı baş kaldırmış. Han tarafından haraç (zekât, vergi) için gönderilen divan beylerini öldürmüş!» İkinci gün bu haber daha da başka bir kılığa büründü: «Müslümankul, Nurmuhammed Kuşbegi'ye beş bin asker katıp Taşkent üzerine göndermiş!»

Bu haberler halk tarafından pek sıradan, son derece soğukkanlılıkla karşılandı. Bu olaya kimse şaşırmadı, bunda olağanüstülük görmedi. Halk bunda haklıydı; çünkü böyle karışıklıkları göre göre artık iyice alışmış, bugün değilse yarın kendi bahadırbaşısının, ibrikçisinin, kısacası kim olursa olsun beylerinden birinin böyle bir karışıklık çıkarmasına «mümkün ve olacak iş» diye bakıyordu. Ama biz Otabek'i bu konuda halkla bir tutamayız. Çünkü o bu habere soğukkanlılıkla bakamazdı ve bakamadı. Bu haberi duyunca yediği ağzında, yuttuğu boğazında kaldı: Böyle başına buyrukluğun ardından açık gözüyle, keskin zihniyle korkunç, felaketli manzaralar görüyor; milletini, halkını, Müslümanını korkunç bir uçurumun, dipsiz bir cehennemin kıyısında, düşmek üzere buluyor da ürperip «Sen koru, Tanrım!» diyordu. Bu haberi duyduktan sonra şaşırıp aklını kaybetti. Yarası tazelendi:

— Akı karadan ayıramayan halkın birkaç garazcı müstebidin keyfi yolunda birbirinin kanına susamaları ve sonunda geleceğin korkunç görünüşleri!

Böyle kaygılar içinde boğulup otururken Hasanali elinde bir mektupla odaya girdi. Mektubu Otabek'e uzatıp: «Taşkent'tenmiş, babanızdan olsa gerek» dedi. Otabek mektubu açtı: büyük bir kâğıda kalın kalemle yazılmış uzun bir mektuptu. Okudu (aynen):

«Hüvel Bâri... Gözümüzün nuru, belimizin kuvveti, hayatımızın meyvesi oğlumuz Molla Otabek'e ulaşıp malum ve aşikâr olsun ki, elhamdülillah biz duacınız babanız, zavallı anneniz ve yakın dostlarınız burada Hak Teâlâ'nın himayesinde sıhhat ve selamet içindeyiz ve gözümüzün nurunun canına duayı sabah akşam, hatta daima Rabbülâlemin'den rica ve temenni etmekteyiz. Cenab-ı Hak en yakın vakitlerde, mübarek saatlerde eksiksiz bir şekilde kavuşmayı nasip ve kısmet etsin, âmin ya Rabbelâlemin. Bundan sonra sözümüz şudur: Oğlum, Margilan'a sağ salim vardığına dair mektubunu alıp Hak Teâlâ'ya şükürler ettik. Bizim Taşkent'ten hâl sorarsan, belki Margilan'da da duyulmuştur, burada Azizbek bir kuvvete dayanarak Hokand'a isyan etti. Hazine hesabını almak için gelen divan beylerini öldürüp orda kapısına astı; buna karşı Hokand da rahat durmamış olsa gerek. Bugün Kirovçi'den beş bin askerle Nurmuhammed Kuşbegi'nin Taşkent üzerine gönderildiğini duyduk. Halkın daha ne çekecekleri varmış, oğlum! Daha dün kanlı kılıcını halkın üzerinde gezdiren Azizbek'in zulüm kılıcıyla kara kanına bulanmış oğlunun, babasının, annesinin, ağabeyinin mazlum bedeni toprak altında daha çürüyüp bitmeden, bugün halk yine Azizbek'e, o kan içiciye, kendi kanıyla yemin etti; Azizbek'i kendi kanının son damlasına kadar korumaya and içti. Azizbek'in emriyle dün orda önüne bütün Taşkent halkı toplanmış; bu toplantıda ulema da var, fuzala da var; kısacası şehrin her sınıfından hazır bulunanlar vardı. Azizbek orda karakolundan halka selam verdi. Azizbek'in selamıyla şereflenenlerin gözlerinden yaşlar akıyordu. Oğlum, sen biraz akı karadan ayırabilirsin, yazdıklarımı dikkatle oku. Azizbek orda kapısına asılmış iki cesedi göstererek sordu:

«Halkım! Görüyor musunuz bu iki günahkârı? Neden bu cezayı hak ettiler?»

Halk:

«Bilmiyoruz, efendim».

Azizbek kendisi cevap verdi:

«Bunlar Topal Müslüman'ın serdarlarından, Kıpçakların önderlerinden ve Karaçapanlıların düşmanlarından olan iki domuzun leşleri! Ben bunları siz Karaçapanlı halkım adına öç için öldürdüm, siz Karaçapanlı kardeşlerin Kıpçak elinde şehit olmuş akrabalarınızın ruhlarını şad etmek için öldürdüm! Yoksa bu hareketim adaletten değil mi, halkım?»

Halk cevap verdi:

«Adalet! İyi ettiniz, efendim! Kıpçakların cezası böyle olmalı!»

Azizbek maksada geçti:

«Siz Karaçapanlılara halisane yaptığım bu hizmete karşı elbette Kıpçaklar canıma kastederler, beni Taşkent hâkimliğinden azletmek ve ellerinden gelirse öldürmek isterler! Siz bu ihtimale nasıl bakıyorsunuz?»

Halk aşağıdaki cevabıyla göğü inletti:

«Bir damla kanımız kalana kadar yolunuzda can veririz! Kıpçakların ne haddine ki, biz sağken sizin bir tel kılınızı eğsinler!»

Azizbek halka teşekkür edip yarasını deşti:

«Sağ olun halkım! Duyuyorum ki Kıpçaklar Nurmuhammed Kuşbegi komutasında Taşkent üzerine harekete başlamışlar. Buna karşı bizim hazırlanmamız gerekir mi, gerekmez mi, halkım?»

Halk:

«Gerekir, elbette gerekir, efendim! İzin verirseniz bugünden itibaren surları onarmaya başlarız!»

Azizbek:

«Sağ olun halkım! Arkamda sizin gibi halkım durdukça bana hiçbir kaygı yoktur!»

Halk:

«Siz sağ olun, huzurla oturun, Kıpçağa yol vermeyiz, efendim! Sur onarmaya fatiha verin, efendim!»

Azizbek fatiha verdi. Halk savaş hazırlığına girişti. İşte oğlum, bizim halkın hâline ağlamayı da bilmezsin, gülmeyi de! Her hâlde Taşkent üzerine yine kanlı bulutlar çıktı; işin sonu ne ile sakinleşir, bu yalnız Allah'a malumdur. Başka sözlerden daha çok aklına şunu sokayım ki, siyaset konularında düşünerek konuş! Değersiz sebeplerle telef olmuş canları daima gözünün önünde tut! Seninle benim gönüllerimizdekini yalnız Yaratan bilir; ama Fergana'da beni Azizbek'in ortağı sanmaları ve seni bir fitnecinin oğlu diye tanımaları ihtimalden uzak değildir; bu tarafları düşünerek adım at! Bu karışıklık zamanında seninle benim hayatımızın tehlike altında olduğunu unutma! Şunu da söyleyeyim ki bu karışıklık bastırılmadıkça Taşkent'e gelmemen uygundur. Taşkent sakinleştikten sonra (eğer sağ kalırsam) kendim haber gönderirim. Burada bütün eş dost sağdır; benden Hasanali'ye selam söyle. Mektubu yazan baban Yusufbek Hacı.

Taşkent,

1264 yılı delv ayının 27'sinde yazıldı».

Otabek mektubu bitirip anlamadan geçtiği cümleleri yeniden gözden geçirirken, Azizbek olayının üzerine gelince elinde olmadan «tilki» deyiverdi.

«...bastırılmadıkça Taşkent'e gelmemen uygundur!» cümlesini okuyunca: — Öyleyse hiç sakinleşmeyin, — dedi de uysalca gülümseyiverdi...$kitap$, 318) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 7, $kitap$7. Mecburiyet$kitap$, $kitap$Hokand'dan hemen her gün haberler gelip duruyordu. «Hokand askeri tarafından Taşkent kuşatıldı» haberinin üzerinden on beş gün kadar zaman geçmişti. Ama hâlâ «Taşkent alındı» diye bir söz yoktu.

Dünden beri insanların ağzında: «Nurmuhammed Kuşbegi yaralanmış, Hokand askerinden bin beş yüzü kırılmış» diye bir haber dolaşmaya başladı. Görünüşe göre Azizbek kolay kolay can verecek gibi değildi.

O yarasının üstüne Taşkent faciası da gelip eklenince Otabek daha da dalgınlaşmış, suskunluğunu daha da artırmıştı. Hatta bazı günler odasından dışarı çıkmıyor, insanlarla konuşmuyor; başka bir deyişle günden güne münzevîliğe yaklaşıyordu.

Bugün sabah çayından sonra Hasanali dünkü fikrini ciddi olarak yerine getirmeye karar verdi. Çünkü Otabek'teki değişiklik — günden güne renginin solması, odadan dışarı çıkmaması, suskunluğu ve ötekiler — Hasanali'yi epey korkutmuş, yalnızca seyirci olarak kalmasından rahatsız olmuştu. Doğrusu, Otabek'in aşkından haberdar olduğundan beri onu bir dakika bile gözünün önünden uzak tutmamış; sevgilisi kim, kimin kızı, bir çaresi bulunsa olur mu, işte bunun gibi meseleleri araştırıp öğrenip düşünüp gelmişti. Ama bu konuda Otabek'e yardıma ciddi olarak bel bağlamaktan onu bazı ihtimaller alıkoymuş: «Otabek genç; gençlerin sevgisi uçarı kuştur, belki bugün yarın unutup da gider» gibi düşüncelerle oyalanmıştı. Sonunda Otabek'teki dalgınlığın ve tuhaf hâllerin günden güne şiddetlenmesi Hasanali'yi o düşünceden vazgeçirip başka yollar aramaya mecbur etti.

Kararı bir nokta üzerinde durmuş olsa da bu hâlde yetinmedi; yine yüz türlü başka yollar düşündü, bin türlü hayallere gidip döndü; ama onların hiçbirini Otabek'in derdine deva bulmadı ve sonunda:

— Bakalım, adımım uğurlu olacak mı, — deyiverdi.

Akşam yemeğini geçirdikten sonra Hasanali kendi odasından giyinip çıktı da Otabek'in yanına girdi. Otabek «Babürname» okumakla meşguldü. Bazı ihtimallere karşı niyetini bildirmeden:

— Bana bir işiniz yok mu, Bek? — diye sordu Hasanali. — Hamama gitmek istiyordum...

Otabek gözünü kitaptan ayırmadan cevap verdi:

— İşim yok, gidin.

Hasanali çıktı. Kaş kararmış, karanlık basmak üzereydi. Hava bulutlu; acı, soğuk rüzgâr dört yana koşuyor, ara sıra kar kıvılcımlarını kovalayıp hırpalıyordu. Kar erirken bele kadar çamur geçmek gereken sokakların çamuru donmuş; bu yüzden yürüyen zorlanmıyor, aksine alaca bulaca kar parçalarını basmaktan doğan ayak altındaki «gırç gurç» sesleri insana tuhaf bir keyif, müzikli bir hafiflik veriyordu. Dükkânlar kapalı olsa da çayhaneler açıktı; insanlar ortaya ateş yakmış, çayhanecinin bacçasını kimi zaman kendilerine han seçiyor, kimi zaman «han kızı» diye de ad koyuyorlardı. Han seçenler arasında genç delikanlılar olduğu gibi büyük sarıklı molla kılıklılar, yetmişlik ihtiyarlar da görünüyordu... Kış geceleri pek uzundur, bu yüzden çayhaneler kalabalıktır; halk tadını çıkararak bacçanın uğurlu saydığı çayını içer, güzelliğini seyredip Allah'ın kudretine hayran kalırdı...

Hasanali Ziya Şahici'nin dış avlusuna gelip girdi de misafirhanenin penceresine baktı. Pencere aralığından görülen ışık misafirhanede birinin bulunduğunu bildiriyordu. Hasanali üstünü başını düzeltti ve içeri girdi. Ziya Şahici namaz kılıyordu; misafirhane yabancılardan boştu. Bu tesadüften Hasanali sevindi ve Ziya ağanın namazı bitirmesini bekleyip oturdu. Ziya Şahici yanlarına selam verip seccadeden arkasına bakıverdi. Fatiha için el kaldırdı. Fatihadan sonra gelip Hasanali ile hâl hatır sordu:

— Gelin baba, hayırdır?

— Şükür, hayırdır.

Tandırın etrafına oturdular. Bir süre sözsüz kaldılar. Ziya Şahici bu vakitsiz ziyareti anlayamayarak «ne işin var?» der gibi birkaç kez Hasanali'ye baktı.

— Şaşırmayın, bay ağa, gelişimde bir mecburiyet var.

— Sizi Otabek mi gönderdi?

— Hayır, kendim geldim, bay ağa.

Ziya Şahici yine anlayamadı. Doğrusu, Hasanali'nin bu gelişi Ziya ağa için yabancı bir işti. Çünkü Hasanali Otabek'in kölesiydi. Kölelerle ciddi bir muamelede bulunmak, özellikle Ziya Şahici gibi insanlar için olağanüstü bir iş. Bunun üstüne bir de mecburiyet altında kendiliğinden gelmesi...

Ziya ağanın kafası karıştı, sonunda sordu:

— Mecburiyetiniz?

Hasanali gülümsedi:

— Mecburiyetimi duyarsanız belki inanmazsınız.

— Peki.

— Kendinizin de bildiği gibi, — dedi düzgün oturarak Hasanali, — Margilan'a geleli yirmi beş gün, bir ay kadar zaman geçti. O zamandan beri Otabek dertli.

Ziya ağa şaşırmıştı:

— Ne dertliliği, Otabek sağlam ya?

— Doğru söylüyorsunuz, — dedi Hasanali, — ama ben de onun derdini birkaç gün anlayamadan dolaşmıştım.

— Peki, derdi?

— Sevda.

— Sevda mı?

— Sevda! — diye tekrarladı Hasanali. — Şu yirmi beş günlük süre içinde o tamamen insanlıktan çıkmak üzere. Bu arada ne kaygılara düşmedim, sorarsanız.

— Kime gönül vermiş, haberiniz oldu mu?

— Oldu. Kutidar'ın kızına.

— Ha, ha-a! — diye bağırıverdi Ziya ağa ve biraz düşündükten sonra sordu: — Bunu siz kesin biliyor musunuz?

— Kesin biliyorum.

— Kendisi mi söyledi?

— Kendisi söylemese de buna yaklaştırdı.

— Otabek kızı nerede görmüş?

— Ne yazık ki bunu öğrenemedim.

Hasanali'nin gelme mecburiyeti ve neden geldiği Ziya ağaya iyice anlaşıldıysa da yine de sordu:

— Şimdi ne yapmak istiyorsunuz?

— Huzurunuza gelmemin baş sebebi de bundandır, — dedi Hasanali. — Bu konuda siz ne yollar gösterir, ne öğütler verirseniz elbette ona göre bir iş yaparız diye hizmetinize geldim.

Ziya ağa düşünüp kaldı. Tuhaf iş diye bir iki kez enfiye çekti. Bu arada Hasanali baştan sona hikâyeyi anlattı.

— Nazik iş, — dedi sonunda Ziya ağa, — eğer biz Otabek'i burada evlendirirsek, Hacı bize gücenmez mi acaba?

— Çok yaşayın, bay ağa. Kulunuz da bu konuda çok düşündüm. Gücenirse ne çaremiz var, biz bu işe mecbur kaldıysak. Bununla birlikte Yusufbek Hacı da bu söze gücenecek kadar akılsız insanlardan değildir. Ama ben Kutidar razı olur mu, olmaz mı, diye bu tarafı düşünüyorum.

Ziya ağa yine düşünüp başını kaşıdı:

— Dediğiniz gibi meselenin bu tarafı da nazik, — dedi, — Kutidar'ın Otabek'e bakışını iyi bilsem de ortada uzaklık meselesi var... Kızımı gurbetçiye vermem der mi acaba, bilmem...

— Bence Kutidar'ın önünden bir kez geçilsin, — dedi Hasanali, — eğer razı olup «peki» derse, ne âlâ; razı olmazsa bu haberi Otabek'e ulaştırırız, belki bununla gönlü soğuyuverir.

Hasanali'nin bu sözü Ziya ağanın da aklına yattı:

— Öyleyse Kutidar'ın evine ne zaman gidilsin dersiniz?

— Bundaki irade sizdedir.

Ziya ağa düşünüp durdu da yüzüne bir gülümseme çıktı:

— Hemen gideriz, — dedi, — biz de ömürde bir kez dünürcülük yapalım.

Ziya ağa giyinmek için kalkmıştı. Hasanali ona sordu:

— Benim de birlikte gitmem uygun mu, yoksa yalnız siz mi?

Ziya ağa elini sallayarak:

— Sizin gelmenizden zarar yok, — dedi.$kitap$, 389) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 8, $kitap$8. Hayırlı Olsun$kitap$, $kitap$...Ziya Şahici'nin gülerek söylediği sözlere Kutidar hiç anlam veremiyor, beklenmedik misafirlerin geliş sebebini sormaktan çekiniyordu.

— Ateşi bırakın da dünürlere sofra getirin.

Ziya Şahici'nin bu şakasından sonra Kutidar tandıra ateş yığmayı bırakıp sofra buyurmak için içeri yöneldi. Arkasından Hasanali: «Kısmet olsun da», deyivermişti; Şahici kesin bir dille: «İnşallah olur; böyle bir delikanlıyı damatlığa kabul etmeyen birini biz adamdan saymayız» dedi.

Kutidar geri çıktı... Ziya ağa ile Hasanali manalı manalı birbirlerine bakıyorlardı. Kutidar, özellikle Ziya ağanın ağzını gözetleyerek, davetsiz misafirlerden anlaşılması güç bir mana seziyordu. Aradaki sessizlik uzayıp gidince Kutidar Hasanali'ye sordu:

— Bek sağ mı?

Ziya ağa sözün yerine geldiğini fark edip Hasanali'ye susmasını işaret etti ve kendisi cevap verdi:

— Bizim size davetsiz misafir olmamız da Otabek'in sağlığı içindir.

Kutidar bu cevaptan bir şey anlayamadı ve bu yüzden tekrar sordu:

— Otabek sağ mı?

— Bugüne kadar Otabek sağlam, — dedi Ziya ağa ağır ağır, — ama Bek'in bundan sonraki sağlığı sizin elinizde kalmışa benziyor.

Kutidar yine anlayamayıp şaşkınlıkla misafirlere baktı.

— Anlayamadım...

— Yani Otabek bugüne kadar sağlam, — dedi Ziya ağa yine. — Ama bundan sonraki sağlığı sizin elinizde...

— Benim elimde mi?

— Sizin irade ve ihtiyarınızda.

— Otabek gibi bir delikanlının sağlığı her akıllı insan için bir dilek olsa da, — dedi şaşkınlıkla Kutidar, — sözünüzün tuhaf yanı şu ki, bir delikanlının sağlığı başka birinin elinde olsun.

Ziya ağa demincek tavrını bozmadı:

— Şaşırmayın, arkadaş, — dedi, — Bek'in bundan sonraki sağlığı sizin elinizde; bu oyun değil, doğru söz.

Kutidar birden maksadın kim ve ne hakkında olduğunu sezip içinde tuhaf bir sıkıntı duydu. Ziya ağa Toybeke'nin serdiği sofrayı düzeltip çörekleri böldü. Hasanali ile Kutidar'ı ekmeğe buyur edip maksadı daha açık anlatmak istedi:

— Sevda denen şey pek az kişiye nasip olan paha biçilmez bir incidir, — dedi Ziya ağa. — Eski dostunuz Yusufbek Hacı'nın oğlu Otabek birkaç günden beri gizli bir dertle hastaydı. Görünüşte kölesi, ama gerçekte Otabek'in manevi babası olan Hasanali baba onun gizli derdinin asıl sebebini arıyor; Bek ise kendi hâlini hiç sezdirmeyip derdini saklıyor. Böylece efendisine bağlı Hasanali'nin tecrübeli gözünden Bek'in gizli derdi uzağa kaçamıyor ve sonunda sır açılıyor... Şeriat işinde utanma yoktur derler, arkadaş; size de bana da biraz ağır gelse de yine söylemek gerekiyor: günlerden bir gün kader rüzgârı esiyor da birinin iffet perdesi ardında oturan kızının yüzündeki peçeyi kaldırıp öte yandan bizim Otabek'i o iffetliye karşı getiriyor. O dakikadan itibaren Bek'te o iffetliye karşı bir aşk, hem de gerçek bir aşk doğuyor...

Ziya Şahici kendi tarafından da daha birçok söz ekleyip sözünü bitirdi. Kutidar epeyce sıkılmıştı. Yalnız Kutidar değil, dünürcüler de sıkılmışlardı. Meselenin inceliğini üçü de anlıyor ve bu yüzden anlaşmış gibi derin bir sessizliğe gömülmüşlerdi.

Maksat gün gibi aşikâr olduğu hâlde Kutidar nedense yine kendini bilmezlikten gelip sordu:

— O kimin kızıymış?

Ziya Şahici Kutidar'ın kendisine soracağı bu soruyu bekliyordu.

— Sizin kerimeniz, — dedi.

Kutidar yersiz sorusuna pişman olup yere baktı. Ortada yine sessizlik, sıkıntı başladı. Bir süre böyle sessizce oturduktan sonra yine Ziya Şahici'nin kendisine konuşmak düştü:

— Biz bu gelişimizde size dünyaya bedel bir oğul armağan ettiğimiz gibi, inşallah dönüşümüzde de Otabek için iffet timsali bir eş armağan ederiz.

Bu sözden sonra Hasanali'nin yüreği titremeye başladı. Çünkü şu dakikada Kutidar'ın ağzından ya ret ya kabul cevabı duyacaktı. Öte yandan, beklenmedik bu dünürlüğe inansın mı inanmasın mı bilemeyerek telaşla oturan Kutidar da ağzına bakıp duran iki kişiye ne cevap vereceğini şaşırmıştı.

— Otabek gibi bir delikanlıyı oğul edinme şerefine nail olabilirsem kendimi en bahtiyar babalardan sayardım, — dedi sonunda Kutidar, — ama bu konudaki bütün irade kendi elimde değil; arada göğüs sütü verip büyüten kadın da var... Bu iş için yalnız ben kabul cevabı verip annesini bir kenarda bırakırsam belki sağlam iş yapmamış oluruz. Uygun görürseniz bu konuda onunla danışırdım...

Kutidar'ın cevabından içtenlik ve samimiyet manaları damlıyordu. Cevabı duyan dünürcülerin damarlarına ümit kanları yürüdü.

— Bu at alışverişi değil, ömür alışverişi, kardeşim, — dedi Ziya ağa, — yengemizle danışın, Otabek ve babası hakkında bildiklerinizi anlatın, ondan sonra iyice düşünüp bize cevap verin.

Bu sözden sonra Kutidar misafirleri bırakıp içeri girdi. Kumuşbibi uyumaya yatmıştı. Toybeke ise ocak başının yanındaki odacığını titreterek horluyordu. Kutidar oda kapısını açarken eyvanda kendisini bekleyip oturan Oftob Ayım'a dedi:

— Mumu alıp yanıma gir bakalım.

Oda eşyaca son derece zengindi, sanki müze görünümü veriyordu. Yüklükte türlü renkte atlas ve ipeklilerle kaplanmış yorganlar, yüklük raflarına yığılmış kuş tüyü yastıklar, sıra sıra Çin işi eşyalar: kâseler, testiler, porselen demlikler, tepsiler; gümüş kınlı hançer ve kılıçlar, kalkan ve siperler; askıya asılmış türlü türlü erkek ve kadın giysileri: kürk, çekmen ve ötekiler; kıpkırmızı halı ve ipek minderler insanın gözünü kamaştıracak derecedeydi.

Merakla ağzını gözetleyen Oftob Ayım'a Kutidar bir gülümseyiverdi de:

— Hanım, sen daha kapıdaki dünürcülerden habersizsindir? — dedi.

Oftob Ayım kocasının «dünürcü» haberini sıradan karşıladı; çünkü iki üç yıldan beri evlerine her gün dünürcü kafileleri yağıp durduğundan bu dünürcüler de onlardan biridir diye düşünmüştü:

— Hayırlı olsun, kimler dünürcü?

Kutidar yine bir güldü:

— Ziya Şahici, bir de senin tanımadığın biri.

Oftob Ayım bugünkü dünürcülerin Kutidar'da başka türlü bir değişiklik yarattığını fark etti ve bunu kocasının içtenliğinden ve acelesinden sezdi:

— Kim için gelmişler?

— Bundan on beş gün kadar önce biz Taşkentli bir tüccar delikanlıyı misafir etmiştik, belki aklındadır?

— Aklımda, Toybeke'nin övüp durduğu delikanlı.

— Ölme, hanım, — dedi Kutidar, — işte o delikanlı için gelmişler.

Bu sözden Oftob Ayım irkildi ve kocasına karşı hoşnutsuz bir tavır aldı:

— Gurbetçi ya?

Oftob Ayım'ın bu sözüyle Kutidar başını kaşıdı ve ümitsiz bir sesle:

— Ben de bu yanına şaşıp kaldım, — dedi. — Yoksa kendisi tam bizim aradığımız, her bakımdan olgun bir delikanlıydı.

Oftob Ayım öteki kadınlarımız gibi kocasının görüşüne ve isteğine, genel olarak bütün şahsına saygı gösteren bir kadındı. Bu yüzden kocasının şimdiki görüşünü kendi dileğine büsbütün aykırı bulsa da yalnızca «gurbetçilik» meselesiyle söze son vermeyip başka taraflardan da eksiklikler bularak, temelli bir şekilde, Kutidar'ın Otabek'e doğru ısınmak üzere olan yüreğine soğuk su serpmek istedi:

— Kendisi nasıl birinin oğlu, babasını tanıyor musunuz?

Oftob Ayım'ın bu sorusu kendisi için zararlı çıktı. Çünkü Kutidar, Yusufbek Hacı'nın nasıl biri olduğunu, bugün hangi işte bulunduğunu ve kendisine olan ilişkisini ince ayrıntılarıyla anlatıp sözünün sonunda: «Delikanlının soyunu kusurlu bulmak olmaz; doğrusunu söylemek gerekirse bu delikanlı soyca bizden epey yukarıdadır» deyiverdi.

Oftob Ayım bu kez başka bir yoldan gitti:

— Evli mi, değil mi?

— Evli değil. Bunu bir mecliste kölesinden duymuştum.

— Yaşı kaç?

— Çok olsa yirmi beş yaşlarındadır, yoksa yirmi iki yirmi üçten geçmiş değildir.

— Ne mecburiyetle bize damat olmak istiyor, Taşkent'te kız bulunmadı mı?

— Bulunsa da beğenmiyormuş, — dedi Kutidar ve sıkılarak olayı fısıldayıp anlattı.

Meselenin bu şekilde başlamasına ve bunun üstüne kocasının da gönül vermesine Oftob Ayım ne diyeceğini bilemedi. Gerçi kocasının meylinin epeyce delil ve sebebe dayanan bir meyil olduğunu anlamış, damat olacak delikanlının kendilerine oğul olmaya layık biri olduğunu da iyi kavramıştı; ama şimdi bu sözlerden daha önde «gurbetçilik» meselesi duruyordu; birkaç yıldan beri uygun damat arayıp arayıp sonunda Taşkentli bir gurbetçiye vermenin hakareti Oftob Ayım için ağırdı.

— Şimdi ne öğüt verirsin, hanım?

Oftob Ayım kendi fikrini açıkça söylemeye yüreklenemiyor, kocasının gönlünün kırılmasından korkuyordu; ama «gurbetçi» meselesine canı gönülden karşıydı.

— Sizin uygun gördüğünüz bir işe karşı çıkıp görüşünüzü döndüremem, — dedi çok düşündükten sonra Oftob Ayım, — çünkü ne olursa olsun sizin babalık adınız var, irade de daha çok sizin elinizdedir. Ben elbette gözünüzün akı karası olan biricik kızınızı yaramaz, olmadık birine tutup verirsiniz diye düşünmüyorum. Bu bakımdan bu işe rızam bilinse de karşı çıkmamın sebebi şudur ki, damat Taşkentli olunca kızınızı kendisiyle birlikte alıp götürür ve sizi beni biricik evladımızdan ayırır... Bu duruma gelince sizi bilmem ama benim böyle bir ayrılığa hiç tahammülüm yoktur... İşte bu tarafı biraz hafife almışa benziyorsunuz, canım.

— Sözlerin doğru, hanım, — dedi düşünerek Kutidar, — ama kısmet olduğundan mı, neden olursa olsun, bu delikanlıya karşı gönlüm cız edip duruyor. Bu fikrim sana uygun gelir mi, gelmez mi; her hâlde biz artık uzun uzun danışıp oturmayalım da kendi isteğimize göre cevap verelim: mesela dünürcülere rızamızı bildirelim, ama Kumuş'u Margilan'dan götürmemeyi şart koşalım. Şartımızı kabul ederlerse biricik evladımız iki olur, tam bizim muradımız; kabul etmezlerse o zaman kabahat kendilerinde olsun. İşte bu öğüde ne dersin, hanım?

— Gurbetçiliği?

— Biz ta'neyi damat yapmayacağız, — dedi Kutidar, — bize gerçek bir delikanlı lazım; halk «gurbetçiye verdi» diye laf ederse etsin.

Oftob Ayım kocasındaki meyli baştan fark etmişti; bu yüzden istemeye istemeye «siz bilirsiniz» cevabını verdi. Cevabı alıp Kutidar dünürcülerin yanına çıktı ve malum şartı onlara bildirdi. Bu şartı Otabek adına Ziya Şahici kabul edip Kutidar'ı Otabek gibi bir delikanlıyı damat edinmesinden dolayı tebrik etti ve böylece bu teklifsiz dünürcülükle ömür alışverişi bitmiş sayıldı. İki gencin sevgi içinde, çoluk çocuk sahibi olmalarına dua edildikten sonra dünürcülere sırmalı kaftanlar giydirildi. Hasanali Kutidar'a minnettarlığını anlatıp bitiremiyor, söz aralarında onu dualara boğuyordu.

— Kaftanlar mübarek olsun!

— Size damat oğul mübarek olsun!

Kutidar içtenlik ve samimiyetle:

— Hayırlı olsun! — dedi.$kitap$, 585) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 9, $kitap$9. Karşılama$kitap$, $kitap$Bugünkü beklenmedik gece Hasanali babayı sersemletmiş, yaşlı gözleri uykuyla tamamen birbirine yapışmıştı. O, bu haberi yarın sabah ne yolla Bek'e bildireceğini düşünüyordu. Bu olağanüstü müjdeyi Bek'in nasıl karşılayacağını düşünüyordu. Bu haberi duyunca Otabek'te görülecek değişiklikleri, hâlleri, hareketleri... hepsini tek tek gönlünden geçiriyordu. Bu sözü duyduktan sonra haftalardır odadan çıkmadan yatan Bek'i sokaklarda, pazarlarda, Kutidar'ın evlerinde sevinçle, coşkuyla dolaşırken görüyordu. Bu düşünceleri bitirdikten sonra gözleri uykuya doğru kapanmaya başlıyor, karşısına Otabek gelip duruyordu: «Baba, ben sizin bu yaptığınız iyiliği hiç unutmam» diye minnettarlık eder gibi oluyordu. Hasanali uyanıyor ve yeniden bu konuda düşünmeye başlıyordu: «Zavallı. Sevdiğini düşüne düşüne başın ağrıyıp ahlar çekerek yatıyorsundur... Yardımcın olmadığından ümidin kesilip derdini kime anlatacağını bilmiyorsundur. Kaygılanma beyim. Hasanali baban o konuda da seni unutmadı... Bu gece senin kederli gecelerinin en sonuncusu, aydınlık ve şiirli gecelerinin de arifesidir, beyim».

Hasanali'nin gözleri yine uykuya dalıyor, karşısına Otabek ile güzel, endamlı bir kız çıkıyor ve ikisi ona bakıp gülümsüyorlardı: «Bizim gerçek babamızsınız» der gibi oluyorlardı. Hasanali'nin yine uykusu kaçıyordu. «Yaşım altmış dördüne geldi, oğlum kızım olmadı... Dünyadan çerağcısız gidiyorum... Ama Otabek bana oğulluk etmez mi, karısı bana kız olmaz mı, onların çocukları beni «dede» diye arkamdan koşmazlar mı acaba? Toprak altında unutulup yattığım zamanlarda: «Bir zamanlar Hasanali babamız da vardı» diye anarlarsa, iyilikle hatırlarlarsa bana bu yeter».

Geceler uzun; sabahı edip Otabek'i sevindirmeye kadar sabır dayanmıyor, göz yummaya bu gibi hayaller engel oluyordu. Böylece yarı uykulu bir hâlde sabahı edip müjdeleme saatleri de geldi.

Çaydan sonra odasına çıkıp giden Hasanali koltuğunda bir şeyle girip Bek'in karşısına oturdu. Otabek'teki suskunluk, hayal, düşünce gibi hâlleri yolup koparıp yerlerine çiçek tohumları ekmek, ümit suları serpmek istiyordu. Hasanali:

— Artık size mübarek olsun, — dedi.

Otabek anlayamayarak Hasanali'ye baktı. Hasanali gülümsediği hâlde koltuğundaki sırmalı çapanı alıp tandırın üstüne koydu.

— Bu ne çapan? — diye sordu Bek.

— Mübarek olsun, dedim ya.

— Ne mübarek olsun?

— Size iffetli ve sevgili bir eş ile Kutidar gibi bir kayınbaba, Hasanali'ye de gelin.

Otabek tuhaf bir hâlde kaldı: bir türlü titredi, gözleri yuvasından fırlayacak dereceye geldi. Elinde olmadan kımıldanıp oturduktan sonra sordu:

— Bu ne demek oluyor?

— Ne dediğimi sormayın, dediğime inanın yeter, — dedi gülerek Hasanali, — ben sizi Kutidar'ın kızıyla evlendirmeye karar verdim, kararımı da bu gece Ziya Şahici ile yerine getirdim... yani Kutidar'ın kızını sizin için nişanlayıp geldik.

Otabek sersemleyip telaşla sordu:

— Hangi kızını nişanlayıp geldiniz?

— Kutidar'ın biricik kızını, — dedi Hasanali, — bundan içiniz rahat olsun, Bek. Ziya Şahici sabah çayını içip gelirim demişti; onunla şimdi düğün danışmalarını yapacağız.

Otabek'in yüzünde sevinç mi kederli mi belli olmayan bir hâl vardı. Nişanlanma meselesine karşı çıkmadığı gibi sevincini de açığa vurmadı...

Kumuşbibi uykudan kalkıp olağanüstü bir hâlle karşılaşıyor:

— Bir gecede herkesin rüyasına «düğün» girip çıkmış.

Düğün için yeni yorganlar kaplamak istiyorlar, kuş tüyü döşekler almak istiyorlar; damada ne giysinin yakışacağı da tartışılıyor. Oftob Ayım kocasına altın kemer almasını söylüyor... Tövbe, demek çare yok: Oftob Ayımların damatları kim, hangi kızlarını kocaya veriyorlar, onların Kumuş'tan başka kızları var mı? Onların kızları biricik; demek Kumuş kocaya veriliyor... Anlaşılacak söz değil:

— Kocaya kim varıyor?

— Kumuş.

— Kumuşbibi damadı beğeniyor mu, beğenmiyor mu? Bu konuda onun fikrini bilmek gerekmez mi?

— Konuşmak da gerekmez, bildirmek de.

— Neden?

— Çünkü âdet böyle! Kumuş anne babanın beğendiği kişiye razı olmaya mecbur!

Kumuşbibi damadın kim olduğunu Toybeke'nin şu sözlerinden sonra sezdi:

— İşte, hanımcığım, — dedi gülerek Toybeke. — Toybeke ablanı sen hiçe sayıyorsun. Ama doğrusu onun kerameti var. Ablan bir şeyi diline ya da gönlüne aldı mı, hemen melekler «âmin!» der. O günkü genç misafiri sana övünce kızdın, ama gele gele bugün seni ona verdiler... Artık bundan sonra Toybeke ablana inan, hanımcığım!

Bu haberi duyan Kumuşbibi'nin kara gözleri yaşla doldu, kirpikleri yaşa bulandı.

— Ağlama hanımcığım, — dedi Toybeke, — biz biliriz sizin gözyaşlarınızın neden olduğunu: erkekler sevinince gülerlerse, senin gibi kızlar ağlar; senin ağlaman sevinmendir... Beni kocaya verdiklerinde ben de senin gibi ağlamıştım, ama içimden nikâh gününün çabucak gelmesini bekleye bekleye ölmüştüm.

— Sabrım tükendi, abla, — dedi Kumuş, — daha fazla konuşmayın.

— Konuşmam, — dedi Toybeke, — ama doğrusunu söylerim... Ah, bir görseydin damadı. Ne kadar güzel, ne kadar akıllı olduğunu bilirdin, hanımcığım. Yıldızlarınız tam birbirinize denk düşmüş; ikinizin de birbirinizden eksiğiniz yok.

Kumuşbibi daha fazla dayanamadı, korkunç bir sesle haykırdı:

— Ah, öleceğim, çok konuşma!

Kumuş'un bu sesine Oftob Ayım ile Ayşe kocakarı odadan koşup çıktılar:

— Ne oldu, ne oldu?

Kumuşbibi annesiyle ninesinin odadan çıkmalarıyla başını tandırın yorganına bürüyüp yatıverdi. Toybeke çok korkmuştu:

— Nişanlısı hakkında söz açmıştım, benimle kavga etti.

Oftob Ayım Toybeke'ye beddua etti:

— Seni akılsız ölesice, Kumuş'u utandırmışsındır! Sen rahat dursan seni bir kimse bir şey yapar mı? Git, işine git!

Anneler Kumuş'un bu haykırışını utanmaya yordular da yine odaya girip sandık karıştırmakla, düğün hazırlığını görmekle meşgul oldular.

Kumuşbibi bir süre böyle bürünüp yattı. Sonra kalkıp dış avluya doğru gitti. Çok ağladığından gözleri kızarmış, gözkapakları şişmiş, yüzü kabarmıştı. Ama bu değişiklikler onun güzelliğini, zarafetini zerre kadar azaltmamış, belki on kat artırmıştı. Dışarı çıktıktan sonra eyvanın ucuna gelip oturdu ve yüzünü sağ elinin avucuna alıp düşünceye daldı. Bu hâlde uzun süre kaldı. Ondan sonra elini yüzünden çekti de hıçkırarak soluk aldı ve birini arıyormuş, birini bekliyormuş gibi etrafına bakındı...

— Arık kenarı, sırlı arık kenarı.

Yaşlı gözler arık kenarına düştü, nazik ayaklar arık kenarına doğru hareketlendi. Arık kenarına varınca malum yere sıçrayıp geçti de çömeldi. Bir avuç su alıp yüzünden döktü ve usulca dehlize doğru baktıktan sonra suyun akışına gözünü dikti. Kumuş'un derdini kimse bilmez, onun hayalini kimse anlamazdı; meğer şu arık kenarı anlar gibi, bilir gibi... Sırlı arık kenarı ona bir şeyler söyler, ondan bir şeyler dinler; bundan dışarıdan kimse haberdar olamaz, olması da mümkün değildir.

Gözlerinden akan inci damlalarını bu sırlı arık suyuyla yıkadı; bir kez yıkamadı, tekrar tekrar yıkadı. Demincek öfkesinden biraz yatışmış, göz kızarıklıkları geçmiş bir hâlde adım adım içeri döndü.$kitap$, 384) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 10, $kitap$10. Düğün, Kızlar Meclisi$kitap$, $kitap$Kutidar'ın dış avlusunu erkek misafirler, iç avlusunu kadın misafirler doldurmuş; koyu, sulu yemeklerle, helvalarla, nişaldalarla ağırlanıyorlar. Dışarıda bir takım sazende dutar, tambur, ğıccek, rebap, ney ve benzeri sazlarla dünyaya can suyu serperken şehrin ünlü hafızları şarkı söylüyor. Düğün pek coşkulu...

İçeride kadınlar meclisi: annelerin deyişiyle kum toprak gibi çoklar, ama meclisin gidişatında düzen yok; avlu ve odalar kadınlarla dolu; kimi avluda bir tabak pilavı yiyip oturuyor, kimi ağlayan çocuğunu avutmakla uğraşıyor, biri «yâr-yâr» okuyor, bir başkası sevincini içine sığdıramayıp kahkahalarla dünyayı yıkıyor; kısacası gürültü yedi kat göğü aşıyor...

Oftob Ayım biraz kederli, yüzü biraz solmuş gibi... Misafir ağırlamaktan yorulduğundan mı, neden olursa olsun, pek şaşkın; bazen yapacağı işi de karıştırdığı, mesela odaya girecekken kilere girdiği görülüyor. Düğüne gelen kadınların «Düğünler mübarek, damat oğul mübarek!» diye hâl hatır sormalarına da güvensiz bir ahenkle «Hayırlı olsun» diyor.

Oftob Ayım ambarın kapısında durup kadınların arasından birini yanına çağırdı. Yaşı elliyi geçmiş, gülmesi içine sığmayan bir kadının oturduğu yerden kalkıp kendisine doğru yürüdüğünü görünce ambara girdi. Kadın da içeri girince Oftob Ayım kapıyı aralık bıraktı da kederli bir bakışla kadına baktı.

— Neden kederli görünüyorsun, Oftob?

Oftob Ayım uzun bir nefes alıp kapıya baktı ve yarım sesle:

— Şu sırada içime kandil yaksalar da aydınlanmıyor, abla, — dedi ve gözüne yaş doldu.

— Neden?

— Kızım yüzünden...

— Kızına ne oldu?

— Nişanlanalı bugün yedinci gün, — dedi Oftob Ayım, — o zamandan beri Kumuş'unuz gece de ağlıyor, gündüz de; sebebini sorsam hiç cevap vermiyor da alıç tanesi gibi gözyaşını akıtıp duruyor. Bugün ağlaması daha da arttı. Neyse ki yalvarıp yakarıp güçlükle hamama gönderdik.

Kadın Oftob Ayım'ın bu sözüne şaştı ve düşünerek sordu:

— Ne o, damadın çirkin mi?

— Kendim görmedim, — dedi Oftob Ayım, — ama görenlerin sözlerine bakılırsa eşi benzeri olmayan yakışıklı, emsalsiz akıllı bir delikanlıymış... Babası kendisi delikanlıyı çok beğenip damat yapmıştı.

— Kumuş'un kendisi delikanlı hakkında hiçbir şey bilmiyor mu?

— Biliyor, — dedi Ayım, — onun yanında biz bile bile damadı övüyoruz, ama bu övgüleri duymak istemeyip ağlamasını artırıyor.

Kadının da bu sözden şaşkınlığı arttı ve bunda nasıl bir sır olduğuna aklı ermedi. Oftob Ayım'ı avutmak için geçmişten ve başta ağlayarak kocaya varıp gerdekte delikanlıyla can ciğer olan kızlardan hikâyeler anlattı:

— Kaygılanma, Oftob, — dedi, — damadın bu kadar yakışıklı, söz sohbette eşi yoksa, daha gerdekte kızının sarmaşık gibi kocasına dolandığını göreceğiz.

— Ah, ablacığım, — dedi ümitsizce Ayım, — benim buna gönlüm yatmıyor.

— Yatsın, Oftob. Ben böyle ağlak kızların çoğunu gördüm; böyle kızların utanmadan sıkılmadan gerdekte hatta delikanlıdan bile fazla davrandıklarını da gördüm; senin kızın da onlardan biri, kaygılanma Oftob.

— İnşallah öyle olsun da.

— Olur, olur, — dedi gülerek kadın, — dur bakalım, Oftob. Eğer kızın benim dediğim gibi değişirse bana ne verirdin?

— Size baştan ayağa giysi.

— Sözünden dönme, Oftob. Sarmaşık gibi kocasına dolandığını göreceğiz daha, Allah gösterirse; git, gülüp oynayarak misafirlerini ağırla!

Bundan sonra ikisi ambardan çıkıp kadınların arasına girdiler.

Kızlar meclisi; güller, laleler, papağanlar, kumrular meclisi! Bu odada, Kumuşbibi'nin dayısının evinde kızlar meclisi, güller meclisi!

Bu odaya otuz kırk kadar kız toplanmış; toplanmaktan maksat: kızlar kendi en zarif, en güzel bir üyelerini bugün kadınlık âlemine uğurlamak istiyorlar. Bu uğurlama meclisini canlı, coşkulu geçirmek için bütün kızlar en asil, en ince giysilerini giymiş, olağanüstü süslenip güzellik âlemini bir kat daha, bir kez daha bezemişler. Eğer bu odaya girip bu meclisin üyelerini bir kez gözden geçirseniz, şimdiden söylemek mümkün ki elbette aklınız başınızdan gider:

— Bu mu güzel, şu mu? Hayır, öbürü! Ondan çok şu! Hepsinden de ortadaki!.. İşte böylece aklınızdan da olursunuz; gül seçmekte bir karara varamayıp el içinde gülünç de olursunuz, rezil de.

İşte meclisin üyeleri böylesine birbirinden ateş melekler, perilerdi. Meclisin şairleri, oyuncuları, def ve dutar çalanları, hepsi de hazırdı; yalnız Kumuşbibi hamamdan dönmemişti. Bu yüzden meclis açılmamış, açılsa da ruhsuz; Kumuş gelince meclise ruh gireceğine herkes inanıyor ve onu sabırsızlıkla bekliyordu.

Biri, aralarından biri «geldiler!» deyiverdi. Bütün kızlar odanın penceresi yanına üşüşüp avluya baktılar. Gerçekten de o, yanında iki yengesiyle gelmişti. Tam şu anda bize Otabek gerekti! Neden derseniz, o gelseydi de sevdiğini bir görseydi: hamamla birlikte o... yalnız can istiyor, yaralı göğüslere ok atıyor... Başındaki beyaz ipek yaşmak, içindeki beyaz ipek gömlek, üstündeki beyaz gümüş sırmalı kürk, gerdanı sarıp öpen yaka kunduzlarının yakışması, salınıp düşen kara kıvırcık saçların boynun etrafına dolanması, ham gümüş gibi yüzlerin kızarması...

Yengeler Kumuş'u avludan kızlara teslim ettiler:

— İşte Kumuşbibi size, kızlar! Kumuş'un gönlünü iyice açın, kızlar!

İki üç kız koşup avluya indiler de Kumuşbibi'den peçesini alıp odaya buyur ettiler. Yengeler Kumuş'u kızlara teslim edip gittiler. Avlu erkekten de kadından da boşaldı, yalnızca kızlara özgü kaldı.

Kumuşbibi buyur eden kızlarla odaya girdi; ondan yayılan itır kokularıyla oda doldu. Kızlar kendilerine özgü bir konuşmayla Kumuş'la görüşmeye başladılar:

— Esen misiniz, gelinlikler mübarek?

Kumuşbibi'nin kızlara verdiği cevap duyulur duyulmazdı:

— Hayırlı olsun...

Kumuşbibi odanın başköşesine oturtuldu. Kızlar odanın etrafına oturduktan sonra araya nedense bir sessizlik girdi. Kızlar manalı manalı göz ucuyla Kumuş'a bakıyorlar. Mecliste bir tür hüzün var. Kızlar neyi düşünüyorlar ve ne hakkında hüzünleniyorlar, bu ise kızların bize bilinmeyen iç sırlarıdır. Kızlar ipe dizilmiş çiçekler gibi odanın etrafını almışlar; bunun üstüne uysallık, düşünceli hâl yüzlerine manevi bir güzellik ve ciddiyet verip güzelliklerine yüz güzellik katmıştı. Eğer şu sırada kuyumculuk için kolları sıvasak, yani gülü gülden ayıracak olsak, demincek gibi şaşırıp kararsız kalmayız; çünkü Kumuşbibi lalelerin kokusundaki bir gül ya da yıldızlar arasındaki dolunaydı.

Arada hâlâ o sessizlik hüküm sürüyordu.

Her meclisin canlandıran, idare eden bir iki kahramanı olduğu gibi bu kızlar meclisi de böyle kahramanlardan yoksun değildi. Meclisin bu kadar ruhsuzlaşıp hüzün içinde kalmasına Gülsinbibi dayanamadı:

— Biz ne için toplandık da ne diye yer çizip oturuyoruz! — dedi. — Biz buraya yas açmaya mı geldik?

Gülsin'in yanına Hanımbibi katıldı:

— Çok düşünmeyin, arkadaşlar! — dedi, — nasılsa bu iş hepimizin başında var! Kalk Savra! Avluya ateş yakıp defini ısıt! Anargül, sen dutarını al! Kumuşbibi, siz o kadar dalmayın, gülerek oturun. Nasılsa yarın boş yere çektiğiniz kederden pişman olursunuz! — dedi de meclisi kahkahalara boğdu.

Kumuşbibi de istese de istemese de bu gülüşmeye çekildi; uysalca gülümsemesinden yakut gibi dudakları altındaki sedef gibi ak dişleri biraz göründü. Bu sözden sonra meclise beklenmedik bir ruh girdi. Anargül'ün elindeki dutar «Arkadaşlar» havasını tenlere titreme vererek çaldı. Hanımbibi kızların ısrarını beklemeden yerinden sıçrayıp kalktı da oynamaya başladı. Dutarın yanına defin tıngırtısı da gelip katılınca eğlence daha da canlandı. Alkışlar da yükseldi.

Oyun kızışıyordu; pencere kapakları kapatılıp raflara mum yakıldıktan sonra eğlencenin ruhu daha da arttı. Rüzgârla oynaşarak yanan mum ışığı kızları tuhaf bir hâle sokuyor, meclis ise «Binbir Gece» hikâyelerindeki «periler» eğlencesini hatırlatıyordu. Dutar «İfor» havasını çalarken def de ince bir yolla ona katılıp gitti. Oyun da bir tür nezaket kazanıp Gülsinbibi yorgalamaya başladı. Dutar gönlün ince bir yerini gıdıklıyor, def yüreği bir şeye acele ettiriyor, Gülsin kızın yorgalaması bütün uzuvları zangırdatıyordu. Eğlence pek tatlı, pek gönül açıcıydı.

Kumuşbibi'nin de bu tatlı eğlenceden ötekiler gibi pay aldığı, sevinip coştuğu düşünülmesin; çünkü vücudu kızlar eğlencesinin içinde olsa da hayali bilinmez yerlerde uçup gidiyor gibi; gözleri oynayan kızlarda olsa da gerçekte başka bir şey görüyor gibi... Görünüşten sonuç çıkarıp söylersek, bu tatlı meclis onun için eğlence yerini değil, yas yerini tutuyor gibiydi...

İki saatlik tatlı bir eğlenceden sonra kızlar yoruldular da oyunu durdurdular. Gülsin ile Hanımbibi şimdi dutar eşliğinde türküye oturdular. Gülsin çıngırak gibi sesiyle «Ağlarım» havasından başladı:

Arkadaşlar, elime alsam telimi,

Elimde değil, anarım sevdiğimi!

İkinci tekrarda ona Hanımbibi katıldı. Bir tür, tek ahenkli ince, müzikli sesler insanın bütün vücuduna, kan damarlarına tuhaf bir değişiklik vermişti. Şu ana kadar boynu bükük, hayallere dalıp oturan Kumuşbibi bir ürperdi de türkü söyleyen kızlara baktı.

Kızlar ikinci beyte geçtiler:

Bir görünüp yağmaladı gönlümü,

Bir daha göremedim nazlı yârimi!

O sırada beklenmedik bir şekilde Kumuş'un iki gözü yaşla dolmuştu. Üçüncüye geçtiler:

Eğer görsem yeniden sevdiğimi,

Bağışlardım bütün varımı yoğumu!

Dördüncü:

Bilir mi, bilmez mi o zalim acep:

Gece gündüz çektiğim ahımı zarımı!

Kumuş'un sabrı tükenmişti...

Beşinci:

Doğrusunu söyleyin bana arkadaşlar,

Yeniden görür müyüm sevdiğimi?

Son:

Gitti sabrım, gitti takatim... gittiler...

Vurup yere kırarım şu telimi!

Bu son beyte kulak veren kalmadı. Çünkü yanındaki kıza sarılıp ağlamaya başlayan Kumuşbibi'ye herkes şaşkınlık içindeydi; herkesin gözü, kulağı ondaydı.

— Ne oldu, Kumuş?

— Neden ağlıyorsunuz, Kumuş abla?

— Bir yerin mi ağrıyor, Kumuş?

Kumuşbibi üstüne üşüşen kızlara gözlerini açıp baktı da kendine gelir gibi bir hareket yaptı ve çabucak cebinden mendilini alıp gözyaşlarını kuruladı.

— Neden ağladın?

Bu soruyu soran Gülsin'e Kumuş zorla gülümseyerek baktı da:

— Öyle... — dedi.

— Vay başına çorba dökülsün, Kumuş! — dedi Gülsin, — ben böyle bir koca bulup varsam başım göğe ererdi!

Gülsin'in sözüne kızlar güldüler. Kumuş çok üzgün göründüğünden gönlünü açmak gerekiyordu. Bu yüzden başka oyunları bırakıp meclisin en eğlenceli yanı sayılan laparlar söylemeye geçtiler. Gülsin damat rolünü oynuyor, Hanımbibi Kumuş rolünde; ikisinin birbirine karşı okudukları laparlar herkesi bağırsakları kopacak derecede güldürüyor. Ama Kumuş'un dişinin akını görmek pek zor; onun bütün işi yalnızca boynunu büküp dalmak...

Kızlara düğün evinden pilavlar, tepsiler gelip çekildi. Yemekten sonra yengeler gelip kızlardan Kumuş'u istediler. Kızların «Hayır, biz Kumuşbibi'yi size vermeyiz!» diye oyun olsun diye söyledikleri sözler Kumuşbibi'ye gerçekmiş gibi duyuluyor; yengelerle odadan çıkarken yardım istercesine kızlara bakıp duruyordu. Böylece kızlar kendi arkadaşlarından birini kadınlık dünyasına uğurlayıp meclisten dağıldılar.$kitap$, 603) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 11, $kitap$11. Beklenmedik Mutluluk$kitap$, $kitap$Kumuşbibi'den vekâlet almak da pek zor oldu. Hocanın: «Siz ki Mirzakerim kızı Kumuşbibi, kendinizi Taşkentli, Müslüman Yusufbek Hacı oğlu Otabek'e vermek vekâletini amcanız Yoldaş oğlu Muhammedrahim'e verdiniz mi?» sorusu altı yedi kez tekrarlandıktan sonra, onda da yengelerin sıkıştırması altında güçlükle onun rızası alındı.

Akşam saat beşlerde Kutidar'ın evi dört gözle damadın gelişini bekliyor. Damat için pilavlar, koyu sulu yemekler, birçok türlü nimet hazırlanmış; bunlar da damadı bekleyip duruyor. Sonunda saat beş buçuklarda damat geldi. Yirmi otuz kadar genç delikanlı, Rahmet'in arkadaşları, aralarında Otabek, damat göründü: başında cıva renkli ipek sarık, üstünde kara çuha geçirilmiş samur kürk, içinde Semey'de diktirdiği gök mavisi çuha yelek, çuha pantolon; ayağında kalaylı bakır işi ayakkabılar, belinde Kumuşbibi'nin usta eliyle dikilmiş ipek kuşak... Yüzler kızarmış, ağız sırıtıyor, gözler oynayıp birini arıyor. Yemeklerini yemiş olsalar da bile bile damat görmek için oturan mahalle sakinleri birbirlerini dürtüşüp: «İyi iyi, damatlığa layık; kaş kaşına uymuş, elma ile nar» dediler. Damda damat bekleyip oturan kadınlar içinden Oftob Ayım'ın ablası telaşla kız kardeşinin yanına indi de: «Oftob, hemen üzerlik hazırla, damadını kötü gözden Allah korusun!» dedi. Kutidar kapı dibinde el bağlayıp misafirleri karşılıyor, göz ucuyla damadına bakıp kimseye sezdirmeden kendi kendine gülümsüyor. Misafirhane eyvanında ak sakallı, heybetli görünüşlü ve ağırbaşlı hoca ile Ziya Şahici, Hasanali, kızın vekili ve daha birkaç kişi oturuyor. Delikanlılar damadı hocaların karşısına getirip durdurduktan sonra Otabek'in vekili Ziya Şahici ile Kumuş kızın vekili Muhammedrahim arasında mehir meselesi açılıyor. Çok çekiştikten sonra şu meblağlar mehir olarak belirleniyor: üç yüz altın para; bundan sonra alıp vermek vaadiyle Margilan'dan saray gibi bir ev, sağmak için inek, ev eşyası... Buna Otabek de rızasını bildiriyor. Hoca hutbeye başlıyor. Farsça okunan hamd, salavat ve ötekilerden sonra hutbe en nazik bir yere gelip duruyor: «Siz ki Yusufbek Hacı oğlu Otabek, Mirzakerim kızı Kumuşbibi'yi kendinize şer'i eşliğe kabul ediyor musunuz?» Farsça sorulan bu soru Otabek'in gülmesini getirip gönlünden geçiriyor:

— Kabul ediyor musunuz, ha?

O, ilk soruda hemen «uçarak, konarak kabul ediyoruz» diye cevap vermek istese de halkın «ölüp duruyormuş» diye edeceği ta'neden çekinip cevap vermiyor. Hoca tarafından yukarıdaki «siz ki falanca...» cümlesi bir kez daha tekrarlanıyor. Damatlara üçüncü soruda cevap vermek âdet hükmünde olsa da Otabek bu tekellüfe dayanamıyor. Sanki üçüncü soru yerine «Demek Kumuşbibi'yi almıyorsunuz...» diye meclis dağılacakmış gibi geliyor da bütün sesini koyup herkese duyurarak «Kabul ettik!» deyiveriyor.

Hoca elhamdülillah, elhamdülillah... ile nikâhı bitirip meclis tarafından gelin ile damadın hakkına duaya başlanıyor; herkes duaya el kaldırıyor, hatta damdaki seyirci kadınlara kadar «âmin»e yardım ediyorlar ve bundan sonra nikâh meclisi kapanıyor. Delikanlılar damadı misafirhaneye götürüyorlar, ziyafet başlıyor. Otabek'te bir dakikaya olsun sabır olmadığı bir sırada birkaç saate doğru uzanan bu boğaz meclisiyle elbette pek iyi geçinemiyor. Yatsıya yakın hiç görülmemiş bir iştahla yenip boşaltılan tepsiler, tabaklar kaldırılıp sofralar toplandı. Bize göre bir buçuk saat, Otabek'e göre kim bilir kaç yıl sayılan bir zaman geçti; sonunda yengeler damadı istediler. İki gence sevgi dolu ömür dilenip fatiha okunduktan sonra Otabek içeri uğurlandı.

Hasanali misafirhane eyvanında Bek'i bekliyordu:

— Artık damatlık mübarek olsun, beyim?

— Hayırlı olsun.

Hasanali baştan ayağa Bek'i süzdü, babalık sevgisiyle Bek'in sırtını sıvazladı ve yaşlı gözleriyle dua ederek ona izin verdi. Otabek yengelerin bekleyip durduğu tarafa yürüdü. O şimdi tuhaf bir hâldeydi: bu ne iş, rüya mı, gerçek mi; neler geçip neler oluyor, olup biten iş gerçek mi?

Biz içeri giriyoruz: avlunun iki tarafı, Kumuşbibi'nin odasına kadar, sıra sıra damat bekleyen kadınlarla, çoluk çocukla dolu. Bazı bekleyen kadınların elinde mum yanıyor; damadın ineceği oda düğün eşyalarıyla pek süslenmiş. Yukarıda yazılan Kutidar'ın odasındaki eşyanın çoğu bu odaya, Kumuş kızın odasına taşınmış. Yalnız bunlar değil, kadınların kızların eliyle işlenmiş türlü süs perdeleriyle de bezenmiş; tavanda büyük bir avize, avizede otuz kadar mum yanıp odayı sırlı bir hâle sokuyor. Köşede, kızlar meclisinde görülen beyaz giysilerle Kumuşbibi duruyor... Güzelliği bezenmiş odanın aklarıyla, gökleriyle, sarılarıyla ve kırmızılarıyla parlayıp hayalî bir suret almış... Gözyaşlarını akıtıp yengesinin sözüne kulak asmıyor. Dışarıdan duyulan «Damat! Damat!» sözüyle gözyaşları daha da çoğaldı, rengi de değişti. Yengesi Kumuş'u bu hâlde bırakıp koşarak kapıya çıktı. Damat geliyordu: iki tarafı kaplayan kadınlar kızlar arasından Otabek geliyordu. Arkasından Oftob Ayım'ın ablası üzerlik tütsülüyordu. Kadınlar ellerinde mumlarla ona bakıyor ve arkasından bakakalıyorlardı. Damat odanın yanına vardı. Yüzü utancından iyice kızarmış, kaçacak yer bulamıyordu. Tam bu sırada odanın kapısı açıldı da yenge tarafından karşılandı.

— Girin, Bek.

Otabek'in yüreğinin çarpışı belki yengesine de duyuluyordu... Otabek odaya girdikten sonra yengesi dışarı çıkıp kapıyı kendisinin görebileceği kadar aralık bırakarak kapattı... Odanın başköşesinde yanını Otabek'e vermiş, yaşmağının ucunu düğümlüyor mu yırtıyor mu, Kumuşbibi duruyor ve kim geldi diye yanına bakmıyor. Yaşmak düğümlemekle meşgul zarif elleri yabancı bir el gelip sıktı:

— Canım!

Kumuşbibi yabancı elden ürktü ve ellerini kurtarmaya çalışarak:

— Tutmayın, — dedi, sıkan elden kurtulmak için de geriye çekildi.

Titrek ve kısık bir sesle:

— Neden kaçıyorsunuz? Neden bakmıyorsunuz? — dedi Bek.

Kumuşbibi şu ana kadar bakmamış ve bakmayı da istememişti. Mecburiyet altında, düşman bakışıyla yavaşça düşmanına baktı... Bu bakışta bir süre donup kaldı. Ondan sonra birkaç adım atıp Otabek'in koynuna yakın geldi ve şaşkın, heyecanlı bir sesle sordu:

— Siz o musunuz?

— Ben oyum, — dedi Bek. İkisi de birbirine elinde olmadan bakakaldılar.

Kumuşbibi ağır bir nefes alıp:

— Gözlerime inanmıyorum, — dedi.

Otabek gözlerini doldurarak bakıp:

— Ben de, — dedi.

O sırada iki dudak kendiliğinden birbirine kavuştu... Küçük nazik eller omuz üstüne, güçlü eller koltuk altına yapıştı.

Kumuşbibi Otabek'in yüzüne uzun uzun baktı da:

— Beklenmedik bir mutluluk, — dedi ve kendi adı gibi bir şeyin sesi gibi güldü. Bu gülüş avlulara kadar duyuldu. Aralık duran oda kapısı da sıkıca kapandı. Kumuşbibi Otabek'in elinden tutup aşağıda serilmiş sofranın yanına götürdü:

— Siz olduğunuzu önceden bilseydim başka türlü karşılardım, — dedi.

— Başkası mı sandınız?

— Ne sanması, siz olacağınız aklıma bile gelmemişti, — dedi de yine güldü.

Sofranın yanında Kumuşbibi'nin zarif parmağına Otabek altın yüzük takarken o yere bakar hâldeydi.

— Ben size hiçbir şey hazırlamamıştım...

— Hazırlamadığınız için mi üzülüyorsunuz?

— ...

— Üzülmeyin, — dedi Bek, — sizden bir şey istesem esirgemezsiniz?

— Esirgemem.

Otabek Kumuşbibi'nin dudakları üstündeki kara beni işaret ederek:

— Buradan bir öpücük verseniz, siz de büyük bir hatıra hazırlamış olurdunuz, — dedi.

Kumuşbibi kızardı.

***

Otabek Margilan'a geldiğinin ikinci günü pabuççular pazarındaydı. İkindi namazının vakti geçmek üzere olduğundan oradaki dükkâncılardan birinden abdest almak için su istedi. Sokaktaki su arığın dibinden sığ akıyordu, bu yüzden ondan faydalanmak elverişli değildi. Dükkâncı ona suyun elverişli yerini gösterdi: «Şu köşedeki kapıdan içeri girerseniz arığın yüzeye yakın yerini bulup abdest alırsınız» dedi. Otabek dükkâncının gösterdiği yerden Kutidar'ın dış avlusuna girdi. O sırada tesadüfen bir iş için misafirhaneden çıkıp gelen bir meleğe gözü ilişti.

Kumuş da arık kıyısına gelip duran uzun boylu delikanlıya elinde olmadan bakakaldı. İstemeyerek, elde olmadan ikisi de bir süre birbirinden göz alamadılar. Sonunda Kumuş bir şeyden ürkmüş gibi oldu, hafif bir hareketle kendini iç dehlize doğru çevirdi. Bu dönüşle önünü arkasını kaplayan kırk örgüsü dalgalandı. Kumuş içeri koşarken yolun üstünden arık başında donup kalan delikanlıya bir kez daha bakıverdi ve bu bakışta ona hafif bir gülümseme de hediye etti... Kumuş içeri girip gözden kayboldu; ama Otabek birkaç dakika daha yere çakılmış gibi donup durdu... Sonunda gözlerini kocaman açıp geçen dakikada karşılaştığı hayalî güzeli arayarak düşüncelere daldı. Ama gerçek başkaydı. Abdest almak için arık kenarına oturdu. Ama gözü hayalin gizlendiği dehlizdeydi. Abdesti bitti, yine gözünü o taraftan ayıramadı. Kurulandıktan sonra yine ayakta kalakaldı. Gizlenen güzel bir daha görünmedi; belki de Otabek'i ipsiz bağlayıp kendisi bir köşeden esirini seyrediyordu. Çok bekledi, ikindi namazını kazaya bırakıp zorla Kutidar'ın evinden çıktı ve bu dakikadan itibaren onda sevda macerası doğmuştu ki, bundan sonrası okuyucumuza malumdur. Kumuşbibi'nin yukarıda «Siz o musunuz!» diye sorması buna dayanıyordu; ama ona meselenin anlaşılmadan kalması ve gerçek mutluluğun tam tersine karşılanması tuhaftı. Böylece iki gencin ilk ve saf sevgileri kavuşmayla sonuçlandı.$kitap$, 508) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 12, $kitap$12. Gammazlık$kitap$, $kitap$— Bugün yedi gün... Otabek Kutidar'ın kızıyla evlendi.

O, bu haberi Hokand'dan dönüşte duymuştu. Kendi kılığına yaraşır korkunç yollar ararken kulaklarının dibinde «...kızıyla evlendi» cümlesi tekrarlanıp duruyor gibiydi.

Onun Hokand'dan dönüşü iki karısı için de büyük bir felaket oldu. Çünkü değersiz bir sebeple ikisi de epeyce dayak yedi. Bu yüzden iki kuma onun yanına girmekten korkarak, daha doğrusu onun soğuk suratını görmekten tiksinerek avlunun kenar köşelerinde dolaşıyor, iki kuma birleşip ona ölüm diliyorlardı: «Hokand'da ölse, leşini köpekler yese biz acır mıydık?» diyorlardı.

O, oturduğu yerde ne hakkındaysa kafa patlatarak düşünüyordu. O sırada yüzünden yırtıcılık, bir günahsızın üstüne saldırmaya hazırlanan vahşilik belirtileri görülüyordu. Her hâlde o iyiliğe değil, ne olursa olsun bir vahşiliğe yollar, planlar arıyordu. Sonunda yüzünde alaycı bir sırıtma görüldü de bir şeye karar vermiş gibi bir hareket yaptı ve yerinden fırlayıp kalkarak çividen kirlenmiş sarığını eline aldı ve avluya çıktı. Dış avlusunda beş dükkânda iş dokuyan kalfa çıraklarına bazı talimatlar verdikten sonra büyük bir kapıdan sokağa yürüdü. Sarılıp bitmemiş sarığını düzelte düzelte dar, girintili çıkıntılı sokaklardan şehrin batısına, beyler mahallesine doğru gitti.

Beyler mahallesinin başlangıcında, güneye bakacak şekilde yapılmış büyük bir kapının yanında tüfekli ve kılıçlı iki delikanlı konuşup duruyorlardı. Bunların yanına bizim bildiğimiz kişi gelip durdu ve onlara sordu:

— Bey evde mi?

Sözlerini kestiği için delikanlılardan biri dik dik soruyu sorana baktı, ikincisi elleri arasındaki tüfeğiyle içeriyi işaret ederek cevap verdi:

— Var!

Kapıdan içeri girilince saray gibi bir avlu; eyvanda on beşe yakın silahlı delikanlı kütüklerden ateş yakmış ısınıp oturuyorlardı. O, baştaki eyvandan yürünen odanın kapısında duran yiğitbaşının yanına gitti ve korbaşı ile görüşmek arzusunda olduğunu söyleyip ondan girmek için izin istedi. Yiğitbaşının rehberliğiyle içeri girdi: başına gök sarık sarmış, sırtına Ura-tepe basmasından çekmen giymiş, beline gümüş kemer bağlayıp gümüş kınlı kılıcını dizine basmış, esmer tenli olsa da haşhaş mı, afyon mu kullanmaktan yüzü sararmış kırk elli yaşlarında bir adam ferman gibi bir yazıyı okuyup oturuyordu. Korbaşı gelenin selamına ilgisizce karşılık verir gibi yaptı da ruhsuz bir sesle:

— Ne geziyorsunuz? — diye sordu.

— Efendim, size arzım var.

Yiğitbaşı geleni bırakıp çıktı. Gelen kapı yanında ayakta el bağlamış duruyordu.

— Ne arzın var?

— Efendim... izin verirseniz otursam...

— Peki, otur.

Gelen, çok kullanılıp rengi solmuş halının üzerinden yürüyüp gitti, korbaşının karşısına alçakgönüllülükle oturdu. Korbaşı elindeki yazıyı katlayıp koynuna soktu da geleni göz ucuyla süzdü:

— Nerelisin?

— Efendim... buralı, Margilanlı.

— Adın ne?

— Efendim... Hamid.

— Ne iş yaparsın?

— Ustalık.

— İyi, arzını söyle?

Hamid sesine yapma bir ahenk verip arzına başladı.

— Gelinin babası şehinşah Müslümankul Bahadır'ın adalet zamanlarında bile, — dedi Hamid, — Karaçapanlılar hâlâ rahat durmayıp memleketi Kıpçak kardeşlere karşı ayaklandırmak istiyorlar; işi yine tedbirsiz Karaçapanlıların eline alıp memleketi yıkıma sokmak istiyorlar... Biz böyle bozguncular yalnız Taşkent'teki Azizbek ile onun yol göstericisi olan Yusufbek Hacı diye biliyorduk. Ama onların tohumu bizim Margilan'a da saçılmış.

Korbaşının gözleri faltaşı gibi açıldı:

— Ne diyorsun? O kimmiş Margilan'da?!

— Biri ünlü bozguncu Taşkentli Yusufbek'in şimdi Margilan'da bulunan oğlu, Otabek adlı bir delikanlı; ikincisi onun yandaşı ve kayınbabası olan Mirzakerim Kutidar.

— Daha da mı?

— Öyle, efendim.

— Sen bu sözü nereden öğrendin?

— Şu günlerde onların bir meclislerinde bulunmuştum, efendim...

— Peki, peki, mecliste?

— Mecliste çok söz geçti, efendim, — dedi Hamid, — meclisin başı olan Otabek Kıpçakların zulmünü ve tecavüzünü, işi Kıpçaklardan almak için Taşkent'te Azizbek ve kendi babası başta olmak üzere fiilen işe başladıklarını anlatıp Margilan'ın da bundan sonra ayağa kalkması gerektiğini söyledi... Meclis ehli, özellikle Mirzakerim onun sözünü kuvvetlendirdi. Eğer bu işin önü alınmazsa hükümet ve memleket için sonuç korkunçtur, efendim.

— Meclis kimin evindeydi?

Hamid için beklenmedik bir soru. Hamid kendisine sorulan bu soru karşısında duraksadı. Çünkü meclisin yerini söylerse eniştesiyle yeğeni Rahmet'in de yakalanacakları kesin ve bununla kendi ayağına balta vurmuş olacaktı. Bu düşünceyle kekeledi:

— Meclisin yeri aklımda değil, efendim.

Bu mantıksız cevaba karşı korbaşı öfkeyle bağırdı:

— Aklımda değil mi?!

Hamid sersemledi ve kırık bir sesle:

— Aklımda olsa da nazik bir yerdi, efendim, — dedi.

— Nazik bir yer miydi! — diye zehir gibi güldü korbaşı. — Eğer söylemezsen o alçakların tıkılacağı çukura sen de atılırsın.

— Bağışlayın, efendim.

Korbaşı yırtıcılar gibi böğürdü:

— Bağışlamak yok!

Hamid için son çareden başka yol yoktu; cebini karıştırmaya koyuldu ve yüz zahmetle kesesini çıkardı. Keseden ona yakın altını saymadan alıp korbaşıya uzattı:

— Efendim... size ayırdığımız adağımızdı...

Hamid karıştırmaya başlar başlamaz korbaşının üzerine soğuk su serpilmişti. O, altınları cebine koyup yerleştirdikten sonra sesi de eski hâline döndü, sözler de yumuşadı.

— Demek nazik bir yerdi, diyorsun Hamidbay.

— Efendim...

— Bedbahtlar böyle bir danışma yaptılar demek?

— Efendim... Bu işin önü alınmazsa sonuç kötü olur elbette.

— Elbette biz o bozguncuların cezalarını veririz... Ben şimdi gidip beye arz edeyim, bu geceden bırakmadan yakalarız alçakları, — dedi korbaşı.

Hamid'in yüzü açılmıştı. Korbaşı onun imasına ve işaretine uyduğundan gözünde öç almanın sevinçleri ve ondan sonraki, Hamid'in kendisine malum bir mutluluğun ümitleri oynuyordu. Korbaşı raftan divit, kalem alıp önüne koydu da yazmaya hazırlanıp sordu:

— Söyle bakalım, Hamidbay, alçaklar kimlerdi?

— Biri Taşkentli Yusufbek Hacı'nın oğlu Otabek.

Korbaşı yazdı:

— Ha-ha! Demek Yusufbek Hacı'nın oğlu diyorsun. Bizim Margilan'ı da kana bulamak istiyormuş, alçaklar; ikincisi?

— Şu günlerde Otabek'e kızını veren Margilanlı Mirzakerim.

— Alacalı alacalıyı karanlıkta bulmuş; üçüncüsü?

— Otabek'in kölesi Hasanali.

— Dördüncüsü?

Hamid biraz düşünüp cevap verdi:

— Bilmem... Şimdi Margilan'da mı değil mi, Andicanlı Ekrem Hacı.

Korbaşı yazdı:

— İş büyükmüş, başka?

— Artık yok, efendim, — dedi Hamid ve sözüne şunu da ekledi, — Otabek ile Mirzakerim yakalanırsa yılanın başı ezilmiş sayılır; ötekiler elinden iş gelecek adamlar değil, efendim.

Korbaşı yazıyı bitirip koynuna soktu: «Öyleyse iş bitti, yarın sabah olup biteni duyarsın» dedi. Hamid yerinden kalkıp korbaşıya kulluk ederek çıktı.$kitap$, 375) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 13, $kitap$13. Hapis$kitap$, $kitap$«Yarmazar» mevkiinde şehir surlarına dayanarak yapılmış orda. Orda kapısının önü batmanlarca hesaplanan bir meyve bahçesiydi; burada elma, kayısı, armut ve dut ağaçları epeyce vardı. Kapının iki yanını kuşatan, çamuruna çiçekler, nakışlar işlenmiş sekiz arşın yüksekliğinde orda suru; kapının iki burcunda alacadan mı, bezden mi uzun çapanlar giymiş, başlarına kulaklık kondurmuş, kayış kemer üstüne kılıç sokup tüfeklerine yaslanmış iki delikanlı görünüyor; bunlar nöbetçi orda bekçileri. Karanlık basmaya yaklaştığından aralık kapanmış duran kapıyı biri, içeriden biri sıkıca kapattı da güç harcayarak kapının kalın zincirini şakır şukur bağladı. Şimdi bizim orda içine girmemiz mümkün olmadığından surun dış çevresinde dolaşalım: kapının sol yanına doğru iki yüz adım gidersek sur duvarı biter, burca varılır. Sur burcuna bekçi durması için özel minare biçimli bir yer yapılmışsa da şimdi nöbetçiden boştur. Ondan sonra bir boş arazi ile surun güneyine doğru gidilir. Dört yüz adım kadar gidilince surun güneydoğu burcuna varılır, bu burç da ötekisi gibi bekçisiz bulunur. Bu burçtan bakan kişiye surun güneybatı burcu da görünür; böylece ordanın dört burcu dolaşılınca bin altı yüz adım atılmış olur ve ordanın batı tarafından bizim tanıdığımız orda kapısına gelinir. Şimdi karanlık da iyice çöktüğünden insan insanı tanımayacak derecedeydi. Demincek kapı üstünde görünen bekçiler hâlâ kara heykeller gibi donup duruyorlardı. Şehir içinden orda kapısına doğru gelmekte olan birkaç at ayağını duyunca bekçilerden biri «toynak sesi mi?» diye ötekisine soru attı. İkinci bekçi uzanıp uzanıp yola baktı:

— Üç atlı görünüyor.

— Vakitsiz gelen kim ki?

Böyle vakitte korbaşıdan başka kimse gelmezdi, belki odur. Gerçekten de korbaşı iki delikanlısıyla geldi ve atından inip dizginini delikanlısının eline verirken bekçilere emretti:

— Kapıyı açsınlar!

Bekçiler içeriye haber verdikten sonra kapı açıldı, korbaşı içeri girdi. Ordanın çevre ölçüsünü tahmin etmiştik, bu yüzden ordanın ne derece geniş olduğu da bize kıyasla malum. Ama ordanın büyük kısmı kapı tarafında bırakılmış, güneye doğru çekilmiş dümdüz bir duvarla bölünmüştü. Öbür taraf ordanın iç kısmını oluşturuyor, orada bey, yani hâkimin ailesi oturuyordu. Ordanın dış kısmının üç tarafı (güney, doğu, batı) binasız, yalnızca sur duvarlarının merdivenleriydi. Ama bina kısmı kapıyla aynı sıradaydı; sol yanında divanhane, onun sırasında boyu kırk, eni yirmi arşın yer kaplayan on beş pencereli kocaman dört direkli bir oda; içinde elli kadar bey delikanlısı ateş yakıp oturuyorlardı. Bu odanın sırasını mutfak, ahır ve bunun gibi ihtiyaç yerleri oluşturuyordu.

Korbaşı kapıcının yanında durup ona sordu:

— Bey içeride mi?

Kapıcı kapıyı ıkınarak kapatırken cevap verdi:

— Bilmem, efendim.

Ordanın çerağcısı kapının yakınındaki meşale direğine ateş verince bütün orda içi aydınlandı. Korbaşı kapının sağ tarafına doğru yürüdü. Bu tarafta son derece süslenerek yapılmış yüksek binalar vardı; şehir ustalarının bütün sanat ve maharetleri bu binalarda can buluyordu. Korbaşı birinci kapı yanında duran silahlı bekçinin önünden geçip küçük, nakışlı bir odaya girdi. İkinci kapıdan geçip büyük bir salona çıktı. Salon çok ince işlenmişti: altın avizedeki elli kadar mumun ışığıyla nakışlı duvarların altın, gümüş, gök kızıl, ak pembe, sarı kara çiçekleri yıldızlar gibi parlayıp odaya hayalî bir hâl veriyorlardı. Odanın altına serilmiş kırmızı lale desenli halı insanı sanki bir çimenlikte hissettiriyordu. Salonun baş tarafında, küçük süslü bir kapıcığın yanında, atlas minder üstünde on beş yaşlarında, kırmızı kadifeden giyinmiş yakışıklı bir oğlan pilav yiyip oturuyordu.

Korbaşı kapıdan girerken oğlana bakıp gülümsedi:

— Ha, Ahmethan, siz buradaymışsınız, — dedi.

Ahmethan yerinden kıpırdamadı:

— Ben hep buradayım; buyurun yemeğe.

— Sağ olun. Kuşbegi içeride mi?

— İçeride, — dedi Ahmethan, — ben doydum, gelsenize.

— Öyleyse mübarek elinizle bir lokma yedirseniz.

Ahmethan avucunu dolduracak kadar pilav alıp korbaşıya tuttu, korbaşı iştiyakla Ahmethan'ın elinden yedi. O yalnız pilavı değil, hatta Ahmethan'ın elini de yiyecek gibiydi.

Çok zaman geçmedi. Baştaki küçük kapı açılıp içeriden dolgun yüzlü, gür kaşlı, ağır bakışlı gözlü, seyrek sakallı, orta boylu, üstüne kemha kaftan giyip beline kılıç asmış kırk beş yaşlarında bir adam göründü. Ahmethan ile korbaşının yerlerinden kalkıp eğilmelerinden bu zatın kim olduğu anlaşılıyordu. Bu kişi gelip atlas minder üstüne oturdu ve ağır sesiyle:

— Nasılsın, Halikbek, — dedi, — memleketleriniz huzurlu mu, oturun.

— Allah'a şükür, devletleri gölgesinde, — diye eğildi korbaşı ve el bağlayıp kuşbeginin yakınına diz çöktü. Ahmethan boş tepsiyi sofrasıyla kaldırıp kuşbeginin girdiği kapıdan çıktı.

— Dünkü hırsızlar ne oldu, yakaladınız mı?

— Devletleri gölgesinde... Hırsızlardan biri yakalandı; devletleri yâr olursa kalanları da yakalanır diye düşünüyorum.

— Başka ne haberler var?

Korbaşı yüzüne ciddi bir hâl verdi:

— Devletleri yâr olursa hükümetimiz için korkunç olan bir bozguncular yuvasını bulmuş gibiyim, — dedi.

Kuşbegi kendisini rahatsız eden kılıcını dizine alıp hâlâ soğukkanlılıkla sordu:

— Ne bozguncular yuvası?

— Ne bozguncular yuvası olacak, efendim, — dedi korbaşı, — dünyada Karaçapanlılardan daha güçlü bozguncular olur mu?

Kuşbegi biraz doğruldu ve gözleri biraz daha büyük açıldı:

— Peki?

— Bildiğiniz gibi onlardan Azizbek ile Yusufbek Taşkent'te fiilen isyan çıkarıp duruyorlar. Ama onlar bununla yetinmeyip Margilan'ı da bozmak fikrine düşmüşler ve bu maksatla buraya adam da kondurmuşlar.

— Adamı kim, tanıdınız mı?

— Tanıdım, efendim, — dedi korbaşı mağrur bir ahenkle, — Yusufbek Hacı'nın oğlu ve kendi Margilan'ımızdan daha birkaç bozguncu.

— Yusufbek Hacı'nın oğlu mu?

— Efendim... adı Otabek.

Kuşbeginin gözü yandı... Alnı kırıştı, sol eliyle sakalını tutamlayıp düşünceye daldı. Bu haber onda başka türlü bir etki yapmıştı: Taşkent'in Hokand'a karşı isyan ettiği bir zamanda, isyancılardan biri hem de birincisi olarak tanınan Yusufbek Hacı gibi birinin kendi oğlunu Margilan'a gönderip burada da isyan çıkarmak kastında olması ona göre pek yakın ve şüphesizdi.

— O şimdi nerede kalıyor?

— Mirzakerim Kutidar adında birinin evinde.

— Mirzakerim ile ne ilişkisi varmış?

— Aferin, efendim, — dedi korbaşı, — Otabek'in Margilan'da bulduğu en yakın kişi bu Kutidar'dır. Bundan birkaç gün önce Otabek'e kendi kızını verip damat da etmiş. Söylendiğine göre Otabek'in bütün planları bu Kutidar ile danışılarak oluyormuş.

— Onların etrafına kimler toplanmış?

Korbaşı koynundaki yazıyı alıp kuşbegiye uzattı:

— Şimdilik bana malum olan bozguncular bunlar.

Kuşbegi yazıya göz gezdirip listedeki kişilerin hemen getirilmesini emretti. Korbaşı kulluk edip çıkınca bir kez daha yazıyı okuyup düşünceye daldı.

Utabbay Kuşbegi biraz önce iç ordadan dönüp çıkmıştı. Bu arada korbaşı girip ona kulluk etti:

— Getirdim, efendim. Ama ikisini bulamadım.

Kuşbegi sabırsızlıkla:

— Otabek'i ya? — diye sordu.

Korbaşı muzaffer bir edayla cevap verdi:

— Yakaladım, efendim; Kutidar'ı da.

— Getirin.

Kuşbegi rahatladı; korbaşı dehlizden dışarıya işaret verdi ve dönüp kuşbegiye izin kulluğunu yerine getirdi, ondan izin alıp oturdu. Kapıdan iki silahlı delikanlının muhafazasında Otabek ve Kutidar görünüp beye kulluk ettiler. Kuşbegi silahlı delikanlıların geri dönmesini emredip suçluları yumuşak bir sesle kendi yanına çağırdı. Otabek'te anlamamaktan başka bir değişiklik sezilmese de Kutidar çok korkmuş, rengi atmıştı. İkisi yan yana kuşbeginin karşısına diz çöktüler. Otabek'i fazla bir dikkatle süzdükten sonra kuşbegi sordu:

— Otabek denen siz misiniz?

— Efendim, benim.

— Taşkentli Yusufbek Hacı'nın oğlu musunuz?

— Efendim.

— Şimdi Margilan'da mı kalıyorsunuz?

— Efendim.

— Margilan'a geleli çok oldu mu?

— Kırk gün kadar.

— Margilan'a ne iş için gelmiştiniz?

— Ticaret için, efendim.

— Kendiniz yalnız mısınız?

— Bir adamım vardı.

Kuşbegi elindeki listeye bakıp devam etti:

— Hasanali kim oluyor?

Otabek'teki demincek anlamamazlık bir şüpheye dönüştü. Ama aldırmazca cevabını verdi:

— Kölemiz olur; Taşkent'ten gelirken yol arkadaşım sizin dediğiniz bu Hasanali idi.

— Hasanali bugün nerede?

— Margilan'da.

— Sizinle birlikte mi kalıyor?

— Hayır. Kervansarayda birtakım mallarımız vardı, sarayda mallara bakıyor.

— Bu zat sizin neyiniz?

— Kayınbabamız.

— Çoktan beri mi?

— Bugün sekizinci gün...

— Önceden evli miydiniz?

— Hayır.

— Kendiniz Taşkentli olduğunuz hâlde ne mecburiyet altında Margilan'dan evlendiniz?

Bu sorudan Otabek biraz sıkılıp durdu. Ama bu sıkılmadan kuşbeginin önünde başka bir gerçek açılmış gibi oldu:

— Cevap verin.

— Kader, efendim.

Kuşbegi biraz düşünüp yine sordu:

— Margilan'da kimleri tanıyorsunuz?

— Margilan'da üç dört kişiden başka kimseyi tanımıyorum.

— Ekrem Hacı'yı tanır mısınız?

— Tanıyorum. Onunla birkaç mecliste oturmuştuk.

— Bugün dostunuz Ekrem Hacı nerede?

— Bilmem, efendim, — dedi ve kayınbabasına baktı.

Kutidar cevap verdi:

— Ekrem Hacı bugünlerde Andican'da olsa gerek, efendim.

— Peki. Otabek, siz cevap verin: Ekrem Hacı ile olan meclisleriniz kimin evindeydi?

Otabek böyle sorguların boşuna olmadığını sezip bunun altında ne olursa olsun bir iş olduğuna inandı:

— İlk meclisimiz bundan bir ay kadar önce Ziya ağa denen birinin evinde, ikincisi (Kutidar'ı işaret ederek) bu zatın evinde olmuştu. Bu meclislerde Ekrem Hacı da vardı.

— Ziya ağanın evindeki meclisinize kimler katıldı?

— Ben, Ziya Şahici, bu zat (Kutidar), — dedi ve biraz düşündü, — Ziya ağanın oğlu Rahmet, Ekrem Hacı, Hasanali, Hamid adında bir kişi daha.

Hamid adını duyan korbaşı onaylar gibi bir hareket yapıverdi. Kuşbegi korbaşıya göz ucuyla bakıp devam etti:

— İkinci meclisinizde kimler vardı?

— İkinci meclisimizde demin saydıklarım vardı. Yalnız Hamid yoktu.

— Demin, Margilan'a geleli kaç gün oldu dediniz?

— Kırk gün kadar.

— İyi, — dedi kuşbegi, — söyleyin bakalım, kırk gün Margilan'da kalmanızın sebebi neydi?

— Bilindiği gibi şimdi Taşkent kuşatma hâlindedir. Böyle bir vakitte Taşkent'e dönmek akılsızlık olurdu.

— Karaçapanlı olduğunuz için, — dedi alayla kuşbegi, — Kıpçak kardeşlerden mi korktunuz?

— Sözünüzü anlayamıyorum, — dedi gülerek Otabek.

Bu sözü sıradan birine söyler gibi söyledi. Kutidar onun bu sözünden değil, gülmesinden son derece korkuya düşüp içinde sıcak soğuk bir hâl hissetmişti. Hâkimlere doğru bile olsa kaba söz söylemek ölümü istemekle eşitti. Utabbay Kuşbegi zamanın hâkimlerinin iyisi olsa da, az da olsa onların etkisi bunda da vardı. Otabek'in bu sözünden kızıştı:

— Kıpçak düşmanı olan babanız Yusufbek Hacı'yı unuttunuz mu? Babanızın size verdiği vekâlet nerede kaldı?

— Kıpçak düşmanı kim, babam kime ne vekâlet vermiş, Allah aşkına açık söyleyin, yoksa çatlayacağım, efendim!

— Kendinizi bilmezlikten gelmeyin, bey delikanlı, — dedi kuşbegi, — babanızın kim olduğunu, sizi Margilan'a niçin gönderdiğini, Kutidar ile burada ne işler yapmakta olduğunuzu, hepsini belgeleriyle biliyoruz. Siz Margilanlı kardeşleri Kıpçaklara karşı ayaklandırmak istiyorsunuz, bunu da iyi biliyoruz!..

Otabek büsbütün boğulduğundan morarmış, Kutidar sıtmalılar gibi titremeye başlamıştı. Otabek kendini zorla topladı:

— Bunda büyük bir iftira var, efendim, — dedi, — babamı Kıpçak düşmanı, beni de Margilan kardeşlerini isyana hazırlamak için gelmiş mi sanıyorsunuz?

— Sanmıyoruz, ama iyi biliyoruz. Kutidar'ın size kızını neden verip damat ettiğini de iyi anlıyoruz.

Kutidar resim gibi donup kaldı; Otabek ise içindeki heyecanı güç bela dağıtmaya çalışıyordu. Kuşbegi ile korbaşı bu iki suçluyu izliyor, onlardaki her hareketi kendilerince bir şeye yoruyorlardı.

Üç dört dakikalık sessizlikten sonra Otabek dile geldi:

— Biz şu dakikada sizin düşüncenize göre sanki bir fitneci, sanki bir isyancı olarak tanınıp duruyoruz, — dedi Bek, — gerçekten öyle insanlar mıyız, değil miyiz, bunu elbette sizin incelemeleriniz, gerçekleriniz gösterir. Ben sizin kılıcınız altında ölümden korkarak ya da size dalkavukluk için konuşmuyorum; hükümet adamlarımız arasında anlayan bir insan olduğunuz için babamın ve kendimin ne fikir ve meslek adamı olduğumuzu söylemek istiyorum: biz ne Kıpçaklara taraftar biriyiz, ne şehirli kardeşlere. Bu iki fırka bizim nazarımızda birbirinden seçkin, idare işinde biri ötekinden üstün halklar değildir. Buna göre Türkistan halklarının geleceğini bu iki fırkanın birine havale etmek tıpkı koyunu kurda teslim etmek kabilinden olur. Neden derseniz, her iki tarafın iş başına can atan adamlarının göğsüne el koyup baksanız, birinin yalnızca halkı soymak, servet artırmak için olan garazını, ikincisinin güzel kadınlar, yüksek yaşayış için olan maksadını görürsünüz; iki arada «halkı huzura kavuşturayım, halk da rahat yaşasın» diyen üçüncü bir yüce maksadı kandil yakıp arasanız da bulamazsınız. İşte biz, efendim, bu son işte görülmese de yalnızca tatlı hayallerde yaşayan o yüce fırkaya kendimizde taraftarlık hissediyoruz. Babamın Azizbek'e yakın durması Kıpçak düşmanı, Karaçapan taraftarı olduğundan değil, belki o mesleğe bir hizmet etmek içindir. Ne yazık ki babamın Azizbek'ten olan ümidi boşa çıktı: bugün o kendi kötü hayali yolunda handan yüz çevirdi ve bu arada nice günahsızın kanının dökülmesine sebep olmaktadır. Benim bu sözlerime inanın inanmayın, irade elbette sizdedir. Ama böyle en kaba bir iftirayla karalanmama vicdanım karşısında son derece azap çekiyorum, efendim!

Kuşbegi Otabek'in bu sözlerinden epeyce duraksamıştı; ama «Azizbek'in atalığı ve danışmanı» olan Yusufbek Hacı'nın oğlu olması onun kafasını karıştırmış, belki bu sözler böyle ihtimallere karşı önceden ezberletilmiştir, diye düşünmüştü. Otabek'in yukarıdaki sözlerinden sonra ondaki değişiklik de yalnızca bu işi iyice incelemek ve şimdiden bir hüküm vermemek oldu.

— Her hâlde sizin iyi niyetli kişiler olmadığınız gözümüzün önündedir, — dedi kuşbegi, — bu yüzden gerçek ortaya çıkana kadar ikiniz de zindanda kalırsınız.

Otabek bir söz söylemeden sustu. Kutidar «çare yok mu?» der gibi damadına baktı. Kuşbeginin işaretiyle delikanlılar hazır olup suçlular zindana gönderildiler. Kuşbeginin «Yarın evinde meclis kurulanları ve bu meclise katılan ötekileri de yakalayıp huzuruma getirin!» emrinden sonra korbaşı da izin alıp çıktı.$kitap$, 807) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 14, $kitap$14. Kurtuluş Arayarak Taşkent'e$kitap$, $kitap$Sekiz günden beri «beklenmedik bir mutluluğun» sahibi olan Kumuşbibi için bu hâl beklenmedik bir mutsuzluk, beklenmedik bir felaketti. Daha yeni «Bek'i evlendirdim, sevdiğine kavuşturup sevindirdim» diye bu evlendirmenin iyisini kötüsünü doğru dürüst düşünemeyen Hasanali için de bu olay küçük bir iş, az bir keder değildi. Gözünün akı karası, biricik kızını övülmüş bir damada verip kızıyla damadının bir dakika bile birbirlerinden ayrılamadıklarını görerek gömleğine sığmaz olan Oftob Ayım için yalnız damadının değil, kocasının da bu belaya düşmesi dayanılacak bir hâl değildi. Kumuşbibi kendi «beklenmedik mutluluğuna» inanmamış gibi dolaşıyordu. Gerçekten de bundan sonra yeniden kavuşmalarına inanmaz oldu. Hasanali «kurtuldum» demişti, yine dağ gibi bir kedere tutuldu. Oftob Ayım'ın sevinci içine düştü.

Kumuşbibi ile Oftob Ayım'ın bu felakete karşı bulup buldukları yalnızca gözyaşı dökmek oldu. Bu felaketin ağırlığı yine kendi dağ gibi büyüklüğüyle Hasanali'nin üstüne düştü. Kumuşbibi kocasıyla babasının kurtuluşunu kimden bekleyeceğini bilmiyor da kara gözlerini yaşla doldurup «şimdi ne yapacağız?» der gibi Hasanali'ye bakıp duruyordu. Kutidar ailesinde başka erkek bulunmadığından Oftob Ayım'ın akrabalarından «canayakın» diye tanınan kişi Kumuş'un dayısı Ahmetbek'ti; o da ömrünün çoğunu Hokand'da mı, Hocent'te mi geçirirdi; bu yüzden ondan da yardım beklemek uzak bir şeydi. İşte bu bakımdan da Kumuş ve annesinin biricik güvendikleri yine Hasanali'nin kendisiydi.

Bütün ağırlık Hasanali'nin üstünde. Kendi doğup büyüdüğün yerde ağabeylerin kardeşlerin, eşin dostun olur da her nesnede onlardan böyle ağır günlerde sözle, işle bir yardım alabilirsin. Ama bizim Hasanali Taşkent'te değil, Margilan'da, gurbette, insanlarını tanımadığı bir şehirde. Başta Hasanali Ziya Şahici ile oğlu Rahmet'ten epeyce ümit beslemiş, her hâlde onlardan başka dayanacak kimsem yok, diye düşünmüştü. Ne yazık ki bu fikirden de çabucak el yıkadı: Ziya ağa ile Rahmet de yakalandılar ve Hasanali'nin kendisi de aranmaya başlandı. Hasanali ve Kumuşbibilerin kederi bir kat daha arttı, korku üstüne korku eklendi. Hasanali de Otabeklerle birlikte ilk gün beraber hapsedilmiş olurdu; ama onun kervansarayda bulunması onlardan ayrı kalmasına sebep olmuştu. Korbaşının delikanlıları tarafından Hasanali de aranmaya başlanınca onlardaki «belki bugün yarın salıverirler» ümidi de boşa çıktı. Başta Hasanali kendi isteğiyle hükümete teslim olup mahpuslara ceza gelirse birlikte çekmeyi, kurtulmak nasip olursa birlikte kurtulmayı düşünmüştü. Onun bu fikrine Kumuş ile annesi karşı çıktılar: «Sizin serbest dolaşmanız mahpuslar için belki faydalı olur» dediler. Hasanali'nin kendisi de onların görüşünü uygun buldu. Ama onun kaygısı iki kat arttı: her dakika korku içinde, korbaşının delikanlılarından kaçıp saklanmaya, her saat yer değiştirmeye mecburdu.

Hasanali günlerini aç, gecelerini uykusuz geçirmeye başladı: Otabekler neden hapsedildiler, ne günahları varmış? Otabek'in iğnesinden ipliğine kadar olan sırrı ona malum değil miydi? Bu bakımdan düşününce «Kutidarların bir işinin belasına kaldı galiba» diye fikir ediyordu. Bu felaketi daha genel olarak incelemeye başlayınca halk ağzında atasözü yerine kullanılan «Ecelinin gelmesi yaptığın suçtan değil, bey ağabeyinin kana susamasından» sözü aklına düşüyor da elinde olmadan of çekiyordu. Aradan beş gün kadar geçti; mahpuslar zindan belasından kurtulamadıkları gibi hapsedilmelerinin sırrı da kimseye bilinmedi. Hasanali bu beş gün içinde mahpusların kurtuluşu yolunda kara pul edecek bir iş çıkaramadığı gibi bundan sonra da bir iş yapabileceğine gözü kesmez oldu. Çünkü korbaşının delikanlılarından korunabilmenin kendisi bile onun için büyük bir görev derecesindeydi.

Sonunda Margilan'da kalma fikrinden vazgeçip Taşkent'e gitme düşüncesine düştü. Bu günlerde de Taşkent karışıklığı bir sonuca bağlanmamış, Taşkent'in hâlâ Hokand askerleri tarafından kuşatma hâlinde olduğuna dair haberler gelmekteydi.

Hasanali bu sözlerden habersiz değildi; Taşkent'e girmenin ne derece korkunç olduğu da onun gözünün önündeydi. İş böyle olsa da o Taşkent'e gitmek için kendinde bir mecburiyet hissediyor, kurtuluş yollarını artık Taşkent'ten aramazsa başka çare yoktu. Kararı buna bağlayıp bu fikrini Kumuş ile Oftob Ayım'a söyledi. Onlarda aklı başında bir beyin, Hasanali'ye yol gösterecek irade kalmamış, buldukları yalnızca gözyaşıydı. Hasanali'nin «Sizin ve benim elimizden bir iş çıkacağa benzemiyor. Ne olursa olsun ben Taşkent'e gidip kurtuluşu oradan aramazsam olmaz» demesine karşı Kumuşbibi kırık bir sesle:

— Margilan'da bulunmayan kurtuluş Taşkent'te mi bulunacak? — dedi.

— Biz artık buna mecburuz, kızım, — dedi Hasanali, — kayınbabanız belki bunun bir çaresini bulur.

— Biz şimdi böyle mi kalacağız, eğer zalimler... — dedi de Kumuş sözünün sonunu söyleyemeyip hıçkırıverdi. Hasanali de kendini güç bela ağlamaktan tutarken Kumuş'u avuttu:

— Öyle olmadık hayallere düşmeyin, kızım, — dedi, — kuşbegi ötekilere göre insaflı bir hâkimdir. Allah dilerse ben Taşkent'ten dönene kadar onlar da zindandan kurtulurlar.

O gece yol hazırlıklarını gördü. Binip gitmesi için Kutidar'ın kula yorga atını seçti. Ertesi sabah Margilan'ın Hokand kapısından ilk çıkan Hasanali oldu.$kitap$, 282) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 15, $kitap$15. Taşkent Kuşatmada$kitap$, $kitap$Bugün Taşkent kuşatmasının elli birinci günü. Soğuk biraz yumuşamış, güneş açık havada dolaşmaktaydı. Toprak erimiş, her yer cıvık çamur; sur mazgallarındaki kırağılar buhara dönüşüp göğe yükseliyordu.

Bugün sabahtan başlayarak Taşkent'in Semerkant kapısı tarafından yapılan Hokandlıların saldırıları kendileri için son derece felaketle bitmiş. Hokand askerleri bir sonraki saldırıya kadar hasarlarını onarmak, yaralarını sarmak, soluklanmak için surun yanından bir yerlere, ordugâhlarına gitmişler. Bakmak bir yana, söylemek bile dehşet: Kemalan kapısı ile Semerkant kapısına kadar olan sur dipleri (bu iki kapının arası beş yüz adım gelir) başsız ve donundan başka her şeyi soyulmuş insan cesetleriyle dolmuş. Bu açık mezarlığı sur mazgalları üstünde savunmadan sonra yorulup güneşte ısınarak oturan sarıklı, külahlı ve kalpaklı Taşkent savunucuları bin türlü sevinç içinde seyrediyorlar. Bu iki kapı arasında iki türlü hâl hüküm sürüyor: sur diplerinde cehennem dehşetiyle çırılçıplak, başı gövdesinden alınıp kara kanına bulanmış insan cesetleri yatarken, sur üstünde başka insanlar dünya sevinci içinde yüzüyorlar.

Sur üstündeki kahramanlardan biri güle güle bir serdarı vurup öldürdüğünü anlatıp: «Kahrolasıcayı kendim tam vurdum da, atın üstünden üç arşın havalanıp düştü!» diyor. Bir başkası ölüler arasından birini gösterip: «İşte, işte, şu işte! O Kıpçağa kurşun değmiş, ölüp ölemeden, yürüyüp yürüyemeden inleyip yatıyormuş. Kılıcımla başını şırt diye kesip belindeki altın kemerini ve üstündeki kemha kürkünü alıp çıktım!» diyor. Herkes bugünkü savaştaki yiğitlikleriyle, ele geçirdiği altın kemer, yakut taşlı yüzük, samur kürk, gümüş kınlı kılıç ve başka ganimetleriyle övünüyor.

O sırada sur üstünden türkü sesi duyuluyor:

Zamanın zaman olsun, yâr,

Aziz beyin aman olsun, yâr.

Derdine deva bulmasın, dost,

Nurmuhammed'in yanıp ölsün, yâr!

Biz şimdi bu ölülerin yanından sur boyunca biraz ileri yürürsek altı arşın yükseklikte, beş arşın genişlikte, iki yanı sekiz arşınlık sur duvarıyla çevrilmiş, batıya bakacak şekilde yapılmış Semerkant kapısının yanında dururuz. Çevremizden düşmanın saldırma korkusu olduğundan biz fazla sabırsızlıkla kapıyı çalmaya başlarız:

— Açın bey ağabey, çabuk açın!

Kapı beyleri bize aldırmadan oturup dururlar. Bizim on beş dakika can acısıyla bağırıp çağırmamızdan sonra kapıcılardan biri bıkıp yavaşça sur duvarına çıkar da eğilip bize bakar. O bizim kesin Taşkentli olduğumuza inanırsa kapıya vurulmuş erkek devenin başı gibi kilidi bin zahmetle açıp zincirini indirir. Biz kendimizi içeri atınca kapıcı hazmının kaldırdığı kadar bize homurdanır da kapıyı kapatma telaşına düşer. Şimdi biz kapının heyetine bakarız: işlenmiş koyun postundan kürk giymiş, beline bütün bir bezden kuşak bağlamış ve kuşağına yarım arşın kadar anahtar asmış, Türkmen kalpaklı bir adam. Ondan sonra biz kapının sağ tarafına doğru yürürüz. Kapıdan on beş adım ötede, çardağa benzer dört tarafı açık bir binada kapı beyleri ateş yakıp nargile çekerek oturuyorlar. Biz surun dibinden ilerlemeye devam ederiz. Şimdi biz demincek savunucuları içeriden görürüz: savunucular surun en yukarı basamağında türlü renk ve biçimdeki giysileriyle, kimi şeşper tutup, kimi tüfek tutup, sur mazgalına yaslanıp başlarını güneşe verip oturuyorlar. Surun Kemalan kapısına kadar olan korunak yerleri de böyle savunucularla dolu olup kendine özgü bir görünüm oluşturuyor.

Kemalan ve Semerkant kapılarının orta bir yeri olan sur dibinde kemha kaftan giyip cıva renkli sarık sarmış, beline gümüş kemer bağlayıp kılıç takmış bir bey önündeki bir yığın şeyi işaret ederek yanındaki bir delikanlıya bir şeyler anlatıyordu. Biz elli altmış adım daha yürüyüp bu konuşan beylerin yakınına varırsak, sur dışında gördüğümüz dehşetleri kendi gölgesinde bırakacak bir «dehşetler tepesine» daha gözümüz ilişir de korkumuzdan saatlerce aklımızı yitirmeye mecbur oluruz.

Üç dört yüz insan başından dikilmiş bir tepe.

Karışa varan uzun sakallar, başlardaki kana bulanmış seyrek saçlar, morarmış yüzler; kana bulanıp yarı açık hâlde göz bebeği yerini korkunç bir aklık kaplamış gözler dünyaya ve bu hayata lanet okur gibi bakıyorlar. Özellikle bir baş, belki daha yirmisini bile geçmemiştir, bıyığı bile çıkmamış. Kana bulanmış gür kaşları altındaki yarı açık gözleri birini arıyor gibi bakıyor... Yarı açık dudakları içindeki ak dişleriyle dilini kıtır diye ısırmış; sanki bu yaşayışta, bu başsız halkın içinde doğduğu için «yazık» okuyor.

Bu baş yığınının üstünde duran sur beyi yanındaki delikanlıya başlar arasından birini gösterip kendi tanıdıklarından bir beyin başı olduğunu anlatıyor. Tam bu sırada Kemalan kapısı tarafından silahlanmış üç atlının at koşturarak geldikleri görülüp sur üstünde oturan savunucular arasında yaygara koptu:

— Hudayçı, Süleyman Hudayçı! — dediler.

Hudayçı sur beyinin yanına varıp bey hazretlerinin hemen geleceklerini müjdeledi, yine atının başını çevirip delikanlılarıyla geri döndü. Hudayçıbaşının haberinden bugünkü büyük zaferi kutlamak için Azizbek'in geleceği anlaşılıyordu.

Hudayçı gidince sur beyinin dolağına kurt düştü, çırpınıp kaldı ve oradan oraya koşmaya başladı:

— Hey sur üstündeki yiğitler! Hazır olun, saf tutun, bey geliyorlar! Hey Hüseyinbek, kapıcılara koş, hazır dursunlar! Ganibek Yüzbaşı, siz delikanlılarınızı düzene sokun! Yasavulbaşı, hazır olun!

Surun korunak yerindeki kahramanlar harekete geldiler, yukarı korunaktan bir basamak aşağı inip saf tuttular. Gürültü patırtı arasında sur beyi at üstünde surun bir başından öbür başına koşup:

— Hazır ol, yiğitler! Düzenini düzelt, selama hazırlan! — diye bağırıp dolaşıyordu. Kahramanlar ellerindeki tüfek, şeşper, aybalta, kılıç ve mızraklarıyla dizildiler. Safın orta yerinden yeşil bayrak kaldırıldı. Böylece Aziz Pervaneci'nin karşılanmasına gerekli ve vacip olan bütün düzen ve törene hazırlanılmış oldu.$kitap$, 318) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 16, $kitap$16. Azizbek$kitap$, $kitap$Aradan üç dört dakika geçtikten sonra Kemalan tarafından yüz kadar serdar ve delikanlılarıyla Azizbek göründü. Altın koşumlu kızıl aygıra binmiş; güneş ışığıyla türlü renge girip parıldayan, yaka ve eteklerine altın sırma geçirilmiş kemha kaftan giymiş; belindeki altın kemere gümüş kınlı Cezayir kılıcı asmış; başına beyaz ipekten sarık sarmış, ayaklarını gümüş üzengiye dayamış; seyrek kaşlı, sivri sakallı, buğday benizli, kırk beş elli yaşlarında bir adamdı. Onun arkasından kara ata binmiş, mavi çuhadan sırmalı kaftan giymiş, gümüş kemerin sağ yanına kılıç, soluna tabanca sokmuş, başına kuzu kalpak giymiş; cin yalamış dedikleri gibi kaşsız, esmerce yüzlü, iki şakağının üstünde biraz, çenesinde biraz seyrek, çirkin kara sakallı, gözleri içeri çökük ama kan oturmuş gibi bir adam geliyordu. Bu adam Azizbek'in ordu komutanı ve sağ kolu olan Rayimbek Dadhah'tı. Onun yanındaki ikinci adam küçükçe kula ata binmiş, üstüne Buhara'nın alaca bayrak kumaşından çapan giymiş, kemer yerine çapanını düğmelemiş, başına büyük sarık sarmış, kamçı sapıyla eyerin kaşına dayanmış; dolgun yakışıklı yüzlü, iri ela gözlü, uzun kırçıl sakallı, molla kılıklı bir zattı; bu kişi silahsızdı. Azizbek'in arkasından gelen bu iki atlıdan sonra asker takımı başlıyordu: mavi çuhadan dize kadar inen kısa yelek, kırmızı çuhadan pantolon, ayaklarında sağrı çizme, başta Rayimbek Dadhah'ın başındaki gibi kalpak ama üst tarafı kırmızı çuhadan, ak kayıştan kemer, sollarına kılıç asılmış, sağ yanlarına tabanca sokulmuş, her sırada dörder atlı geliyorlardı. Askerlerin yaşlılıklarına dair kusur hesaba katılmazsa görünüş düzenliydi.

Sur üstünde saf tutan kahramanlar el bağlayıp iki büklüm olmuş gibi eğilerek Azizbek'i önlerinden geçirmeye başladılar. Azizbek onlara karşı altın saplı kamçısını göğsüne çapraz koyup başıyla da karşılık işareti vererek ilerliyordu. Bu sırada baş yığınının yanında duran sur beyi atından yere inip dizginini kavuşturulmuş elleri arasına aldı. Baş yığını ile Azizbek arasında kırk elli at adımı kalmıştı.

Azizbek kahramanların selamlarına karşılık vermeyi bile unutup gözünü kesik başlara dikti. Azizbek'in arkasındaki serdarlar ve askerler de bu dehşet yığınını eyerde yan oturarak seyrede seyrede geliyorlardı. Azizbek adamlarıyla başların yanına gelip durdu. Azizbek bir süre başları seyredip durdu da karşısında el bağlamış sur beyine bakıp sırıttı:

— Gayretlerinize aferin, — dedi Azizbek, — bugün Kıpçaklara Rüstem gibi cevap verip kendilerini de köpek gibi kırmışsınız. Bu kadar gayret gösteren halka teşekkürler, dünya durdukça dursunlar!

Azizbek teşekkürünü bitirince hudayçı sur üstündeki kahramanlara bütün sesiyle bağırdı:

— Bey cenapları bugünkü Rüstem gibi gayretlerinize teşekkür edip haklarınıza dua ediyorlar!

Savunucular dünyayı yıkarak cevap verdiler:

— Kulluk efendim, kulluk! Efendimiz dünya durdukça dursun, devlet gölgeleri başımızdan eksik olmasın!

Azizbek kamçısını çapraz koyup savunuculara kulluk etti ve hudayçıya emretti:

— Sur beyine kemha kaftan, yüzbaşılara atlas çapan, öteki delikanlılara üçer tenge para bahşedilsin.

Hudayçının duyurusundan sonra savunucular karşılık verdiler:

— Devletleri ziyade olsun!

Hazinedarlar askerlerin arkasından iki atı yederek hudayçının yanına geldiler. Bir atın üstüne çapanlar yüklenmiş, ikinci attaki büyük heybenin iki gözü lebalep tengeydi. Önce hudayçı at üstünden bir kemha kaftanı alıp sur beyine giydirdi. Sur beyi kaftanı giyip Azizbek'in hakkına uzun bir dua etti. Sonra hudayçı bir delikanlının koltuğuna kaftan verip, ikinci delikanlıya tengelerden aldırıp sur beyiyle birlikte kahramanların yanına çıktı. Sur beyinin göstermesiyle kimine üç tenge para, kimine atlas çapan dağıtılmaya başlandı.

Azizbek at üstünde baş yığınının çevresinde dolaşıp Rayimbek Dadhah'a ve alaca bayrak kaftanlı adama kendi tanıdığı serdarlardan birilerinin başlarını gösteriyor, hayattayken ne işlerde bulunduklarını ve Karaçapanlılara ne zulümler ettiklerini anlatıyordu. Azizbek'in bu sözlerini Rayimbek Dadhah içtenlikle dinlese de alaca bayrak kaftanlı adam «efendim, efendim» diye karşılık verip baş yığınından tiksiniyormuş gibi eyerinin kaşına gözünü dikip duruyordu. Yarım saatlik bir zamandan sonra surun baştan sona saf tutan kahramanlarına bahşişler dağıtılıp bitti de hudayçı boş heybesiyle Azizbek'in yanına gelip kulluk etti. Azizbek karşısında el bağlayıp duran sur beyine sordu:

— Delikanlılarınızın hepsi bir şey aldı mı?

— Devletinizin gölgesinde, efendim.

— Kıpçakların bugünkü saldırısı hangi vakitte oldu?

— Tan ağarır ağarmaz Aktepe tarafından top atmaya başladılar, — dedi sur beyi, — on beş dakika geçer geçmez atlı Kıpçak askerleri görünüp Semerkant kapısına koştular. O zamana kadar ben de devletinizin gölgesinde iki kapı arasına nişancıları yaymıştım. Önce Semerkant kapısı korunağından ateş açmalarını emrettim. Nişancılar on beş dakika ardını kesmeden tüfeklere ateş verip durdular. Kıpçaklar bizim taraftan atılan tüfek kurşunlarına dayanamayıp Semerkant kapısını bırakıp Kemalan kapısına yöneldiler. Sonra devletleri gölgesinde Kemalan korunağındaki nişancıları işe koştum. Bir saat kadar çatıştıktan sonra düşman bizim kurşunumuza dayanamayıp iki kapı arasında üç dört yüz ölü bırakıp kaçmaya mecbur oldu. Bizden yalnız beş kişi öldü, dokuz kişi yaralandı.

Azizbek pek keyiflenmişti; bir kez daha aferin okuyup sordu:

— Kıpçak Nurmuhammed göründü mü?

— Hayır efendim: surun yakınına yanaşmadı, yanaşsaydı...

— Ona hazır olmak gerek.

— Devletleri yâr olursa elbette bizim muradımız da bu...

Azizbek kendi ağzıyla savunuculara «Ben sizlerden razıyım!» diye bağırdı ve savunucuların çığlık çığlığa duaları altında askerleriyle Semerkant kapısına doğru hareket etti.

Bugün Azizbek galibiyetin verdiği cesaretle surları bir dolaşmak istiyordu. Bu yüzden Semerkant kapısından geçip surun dibinden Çakar'a doğru yürüdüler. Sur Çakar'ın derin uçurumlu arığına dayanıp bitiyordu. Çakar suyunun üstüne sur dikmek mümkün olmadığından uçurumun üstü surdan doğal olarak boştu. Ama uçurumun öbür tarafı bir tepeden ibaretti; güney yanı malum Çakar suyuyla, batısı Boz su ve Kökçe arığıyla çevrilmiş burun gibi bu tepe sursuz da düşmanın saldırısına elverişsizdi. Tepe üstünde asker durması için birkaç bina yapılmış; güneybatıya bakan bir, batıya bakan bir ve kuzeybatıya bakan bir daha, hepsi üç top konmuştu. Bu tepe üstünde daimi topçu ve bekçiler dururdu.

Azizbek askerleriyle uçuruma indi ve su geçip o tepeye yöneldi. Topçular, bekçiler gözden geçirilip onlara birkaç tenge bahşiş verildi. Ondan sonra tepenin doğusuna doğru döndüler. Çünkü tepenin öbür tarafları yukarıda söylendiği gibi birkaç kavak boyu uçurum olduğundan Kökçe kapısına geçmek için Süzük Ata mezarının yakınından Kökçe arığına inilir ve ondan sonra Kökçe surlarına dönülürdü.

Kökçe surlarının korunağında ötekiler gibi çok savunucu olmasa da yok da değildi. Hudayçı Azizbek'ten önce bekçileri uyararak gidiyor, tüfek, şeşper tutan genç ve yaşlı muhafızlar onu selamlayıp karşılıyorlar ve Azizbek'in «Sağ olun halkım!» sözünü duyunca epeyce kabarıyorlardı. Bu şekilde Kökçe, Çağatay, Sağban, Karasaray, Tahtapul, Labzak kapılarını geçip en son Kaşgar kapısına vardılar. Kaşgar kapısı ordaya yakın olduğundan burada epeyce muhafız ve asker vardı. Onların selamlarına gömülüp Azizbek Kaşgar kapısının köşesine varmıştı ki dışarıdan birinin kapıyı aceleyle tak tak vurduğu duyuldu; Azizbek'in atı ürktü mü korktu mu, geri dönüp durdu. Ötekiler de durmaya mecbur oldular. Azizbek karşısında el bağlayıp duran kapı beyine bağırdı:

— Ne bakıp duruyorsun, kapının üstüne çık, kimmiş o köpek?!

Kapı beyi koşup sur duvarına çıktı:

— Efendim, bir ihtiyar!

— Kapını açıp içeri al! — dedi Azizbek.

Kapı açıldı. Dışarıdan kula atını yederek Hasanali girdi de beklenmedik bir işin üstüne çıktığı için korkup Azizbek'e selam verdi.$kitap$, 427) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 17, $kitap$17. Yusufbek Hacı$kitap$, $kitap$Rayimbek Dadhah'ın yanındaki bizim tanıdığımız alaca bayrak kaftanlı adam Hasanali'yi görür görmez:

— Ha-a-a, bizim Hasanali ya! — dedi, — gel Hasan, görüşelim; Otabek esen mi?

Hasanali gelip görüştü. Yusufbek Hacı görüşürken Azizbek'e dedi:

— Bu bizim adamımız efendim, Margilan'dan geliyor.

Azizbek dudağını ısırıp kaldı. Çünkü kapıyı çalıp atını ürküten Hasanali'yi cellada teslim etme niyeti elbette yok değildi. Yusufbek Hacı'nın sözüne cevap vermeden yoluna devam etti. Hasanali askerlerin arkasından, Yusufbek Hacı da Azizbek'in ardından ordaya doğru yürüdüler. Orda kapısına varınca bekleyip duran orda beyi Azizbek'in koltuğundan tutup attan indirdi. Azizbek orda içine girerken Yusufbek Hacı attan inip sordu:

— Bana izin var mı, bey?

Azizbek yolun üstünden Hacı'ya baktı:

— İzin var; yarın çayı ordaya gelip için.

— Peki, efendim.

Yusufbek Hacı askerlerden birinin koltuğundan tutmasıyla atına binip ötede bekleyen Hasanali'ye doğru yürüdü. Askerler de orda içine at yedekleyerek girmeye başladılar. Yusufbek Hacı Hasanali'nin vakitsiz, hem de Otabek'siz dönüşünden kaygılanmış ve ne olursa olsun bir felaket olduğuna inanmıştı:

— Neden vakitsiz geldin, Otabek sağ mı? — diye sordu.

Yusufbek Hacı Hasanali'ye varmadan bu soruyu sordu; Hasanali duymadı mı, yoksa duyduğu hâlde duymazlıktan mı geldi, her nasılsa cevap vermedi.

— Neden sesini çıkarmıyorsun?

— Otabek sağ...

— Öyleyse neden vakitsiz geldin, Otabek nerede?

Otabek'in hapsedildiğini haber vermek Hasanali'ye çok ağır gelmişti. Sonunda gözündeki yaşı sildi de:

— Otabek Margilan hâkimi tarafından hapsedildi, — dedi.

— Neden, neden? — dedi Hacı; atından sıçrayıp düşecek gibi olmuştu. — Sebebi ne?

— Sebebi belli değil.

— Estağfurullah, — deyiverdi Hacı; kendini biraz toparlamıştı.

Hasanali Otabek'in Margilan'a gidişinden hapsedilişine kadar olan hikâyesini anlattı. Yusufbek Hacı Bek'in evlenmesini de sıradan sözler arasında dinleyip geçirdi.

— Margilan'da durup bir iş çıkarmaya gözüm kesmeyince Taşkent'e gelmeye mecbur oldum, — dedi Hasanali ve bu sözle olayı anlatıp bitirdi.

Hacı olayı dinleyip derin bir düşünce içinde gidiyordu. Onun nasıl biri olduğunu Taşkent'in yedi yaşındakinden yetmiş yaşındakine kadar bildiğinden, meydanlarda ve mahallelerde ona rastlayan kişiler yerlerinden kalkıp selam veriyorlardı; Hacı ise karşılık vermeyi bilmiyor, sanki insanları da görmüyordu. Sonunda bu hâlde çok yürüdükten sonra arkasından gelmekte olan Hasanali'ye doğru atının başını çevirdi ve:

— Otabek'le birlikte hapsedilenler kaç kişi dedin? — diye sordu.

— Üç kişi: biri Mirzakerim Kutidar, ikincisi Ziya Şahici, üçüncüsü Rahmet.

— İyi; sen bu dördünün oturmalarında bulundun mu?

— Bulunmuştum.

— Ne ve hangi konularda konuştular; Otabek Kıpçaklara karşı konuşmadı mı?

— Konuşmadı. Ötekilerin de bu konuda sözleri olmadı.

— Onların meclislerinde bulunmadığın vakit de oldu mu?

— Her oturuşlarında ben hazırdım.

— İyi; sen onlarla hangi yerlerde oturdun?

— İlk kez Ziya ağanın evinde olduk, ikinci...

— Dur, Ziya ağanın evinde misafirler kaç kişiydi?

— Kutidar, Otabek, Andicanlı Ekrem Hacı, ben, Ziya ağanın kayınbiraderi Hamid denen biri. Ziya ağa ve oğlu... Hepsi yedi kişi.

Yusufbek Hacı atının yelesini kamçısıyla tararken üç dört dakika düşünüp kaldı, sonra sordu:

— İkinci oturma nerede oldu?

— İkinci oturma Ziya ağanınkinden iki gün sonra Kutidar'ın evinde oldu. Bu mecliste de o ilkindeki kişiler vardı. Yalnız Hamid yoktu.

— Başka nerede oturdunuz?

— Başka yerde oturmadık... Bundan yirmi gün sonra düğün oldu. Düğünde elbette böyle sözler konuşulmaz.

— İkinci meclisinizde kim demin, Hamid mi dedin, neden yoktu?

— Bilmem, neden yoktu... Kutidar çağırmamış olsa gerek.

— Hapsedilenler: Otabek, Kutidar, Ziya ağa, Rahmet; öyle mi?

— Öyle, Hacı.

— Seni de korbaşının delikanlıları aradılar?

— Aradılar.

— Ekrem Hacı Andican'a gitmişti. Bu yüzden onu bulamadılar; öyle mi?

— Öyle.

— Hamid'i ya?

— Onu aramadılar galiba... Otabek hapsedildikten sonra bir yerde görmüş gibiyim.

— Bize gelin olanı güzel mi dedin?

— İnşallah Otabek sağ salim kurtulsun; sevdiği kadar var...

— Gelinin güzelliği Margilan'da biliniyor muymuş?

— Biliniyormuş, dillerde destanmış.

— Hamid evli bir delikanlı mı, öğrendin mi?

— Evli. Bizim odaya geldiğinde iki karısı olduğunu kendi ağzından duymuştuk.

— Hamid sizin odaya ne için gelmişti? — diye sordu Hacı, — neden bunu demin söylemedin?

— Aklımdan çıkmış, — diye özür diledi Hasan, — Hamid Rahmet'le birlikte Otabek'i Ziya ağanın evine davet etmeye gelmişti, biz de onlara yemek ikram edip yolcu etmiştik. Ama onların öyle böyle sözleri olmamış, düpedüz gelip gitmişlerdi.

— İyi; o Hamid'i sen nasıl bir adam sanıyorsun?

— Kaba sözlü, içi karaca bir delikanlıydı, — dedi Hasanali; biraz gittikten sonra sordu:

— Otabek'in işini ağır diye düşünmezsiniz?

Hacı cevap vermedi. O cevap vermekten de korkuyordu. Ona göre iş çok nazik, son derece korkunçtu. Çünkü Margilan zindanında yatan, Kıpçak düşmanı Azizbek'in atalığının oğluydu. Taşkent'in isyan çıkardığı bir zamanda Otabek gibi bir delikanlının Margilan'da ne günahla olursa olsun yakalanması her bakımdan korkunçtu.

O, oğlunun kurtuluşu yolunda her bir düşünce sokağına girip çıkıyor, ama her birinden boş ve ümitsiz dönüyordu. En sonunda oğluna saldıran bu felaketin tedbirinden aklı aciz kaldı, beyni çalışmaktan durdu ve ondan sonra «Perverdigâr, yaşlandığım günlerde acısını gösterme» dedi ve gözyaşlarıyla sakalını yıkadı.

— Hasanali, sakın onun hapsedildiğini annesi bilmesin.

— Elbette.

Bundan sonra atlarını yederek içeri girdiler.$kitap$, 319) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 18, $kitap$18. İlan$kitap$, $kitap$... Bugün saat on ikide Otabek ile Kutidar'ın isyancılık suçuyla darağacına asılacaklarını tellal şehre ilan ederek dolaşıyor, halk ağzında Otabeklerin «-mış, -miş» hikâyeleri dolaşıyordu.

Hamid'le birlikte giren mirşebi korbaşı dışarı çıkmasını emretti de Hamid'e oturmasını işaret etti.

Korbaşı bir şeyler söylemek istese de nedense dili kolayca harekete gelmiyor ve kendisi de tuhaf bir sıkıntı içindeydi. Sonunda korbaşı kendine bir tür cesaret verdi:

— Atalar: «Dünyanınki bir eksik iki» demişler, — dedi, — doğrusu da öyle: kendini yüz yana vursan da yaşayışın bir başka yaması çıkıp duruyor...

Uyanık Hamid korbaşının ne maksadı olduğunu sezdi:

— Doğru söylüyorsunuz, efendim, — dedi, — dünyanınki her zaman bir eksik iki; bu yetişmezlik belasından bıkıp bazı zamanlarda insanın dünyadan çıkıp gidesi gelir. İyi ki dünyada dost, kardeş denen kimseler var... Eğer bunlar olmasa insan çoktan dünyadan çıkıp gider. Bu yüzden ben kardeşleri gözlerimin üstünde tutarım, onları ihtiyaç zamanlarında görürsem kendimi rehin koyup da olsa ihtiyaçtan kurtarmaya çalışırım.

Korbaşı dizinin üstüne çapraz koyduğu kılıcının iki ucundan bastırıp bir kımıldandı:

— Aferin, aferin, Molla Hamid, böyle kardeşlere kurban olsan değer, — dedi ve boğazını temizledi. — Şu günlerde oğlancıkların yaşı gelip sünnet-i nebiyyeyi yerine getirmek gerekiyor... Düğün ihtiyaçlarının çoğunu tedarik etmişsem de eksik yerleri de çok. Bunu sizin gelişinizden önce düşünüp oturuyordum...

— Bey ağabey, — dedi Hamid ve yüzüne yapma bir gülümseme getirdi, — siz kızsanız da söyleyeyim: beyler soyu insana hiç dost olmazmış. Özellikle siz hâlâ kendi beyliğinize gidip gururunuzu eskisi gibi sürdürüyorsunuz... Başınızda bu kadar kaygınız varmış da bir ağız bana söylemezmişsiniz?

— Hayır, hayır, Molla Hamid, — dedi, — bu tarafta iş var: hükümet hizmetinde durduktan sonra yüz yanın düşüncesini yapıyormuşsun...

— Tamam, bey ağabey, ama benim dostluğum bambaşkadır, — dedi Hamid ve kesesini çıkarıp bir elinden öbür eline altınları sayarak düşürmeye başladı. Korbaşının gözü altınların üstünde oynuyor, bunların bereketiyle yapacağı sünnet düğününü, Margilan beyleri önünde artıracağı itibarını düşünüyordu. Altınlardan yirmisi ayrılınca saymaya inanmayıp gördüğüm rüya mı diye sayıklıyordu. Hamid altınları uzattı:

— İşte, bey ağabey, bu değersiz altın halis dostluğumuzun bağlanmasıdır; yine yetmeyeni olursa bakıp durmayız.

Korbaşı titreyerek, bağrışarak altınları yerleştirdi. Hamid'den son derece memnundu:

— Peki, Molla Hamid, şimdi bugünkü olaylardan konuşalım, — dedi bey. — Eniştenizle yeğeninizin bu işe karışmaları kötü oldu da.

Bu sözden Hamid'in yüzünde kederlenme belirtisi çıktı ve dikkatle korbaşının ağzına baktı.

Korbaşı devam etti:

— Bu iki günahsızın hapsedilmesine de o kötü sebep oldu. Yoksa onları hapse almayı kuşbegi emretmezdi. Ama dün kuşbegiye söylediğiniz söz Otabek ile kayınbabasını ölüme mahkûm ettiği gibi eniştenizle yeğeninizi bir dereceye kadar aklıyor. Bu yüzden ben vardıktan sonra olacak hüküm meclisinde belki akrabalarınızı kurtarmaya muvaffak olurum. Her hâlde akrabalarınızın ağır ceza çekmeleri şüphelidir; fark ettiniz mi etmediniz mi, dün ben tellala bugün asılacakların Otabek ile Mirzakerim olduğunu tayin etmiştim.

— Lütfunuza kulluk, — dedi Hamid, — ama öyle olsa da akrabalarım hakkında endişedeyim... Bunun başka türlü bir çaresini bulmak olmaz mı acaba?

Demincek ödüller korbaşıyı gerçekten kafa yormaya mecbur ediyordu. Bu konuda epey düşündü:

— Dün kuşbeginin önünde Otabekleri ne şekilde suçlayarak konuşmuştunuz, bir daha dinleyip işin planını alayım bakalım?

— Kuşbegiye söylediğim şöyleydi: «Otabek dedi ki: Artık bizim Taşkent halkı Kıpçakların cebir ve zulmü ve tedbirsiz idaresi altında yatıp çok bıktı. Önce Taşkent'ten Kıpçak belasını yok etmek için Azizbek ve babam başta olmak üzere isyana hazırlandılar. Bu maksatla Margilan kardeşleri de Kıpçaklara karşı ayaklandırmak için beni buraya gönderdiler. Biz ne zamana kadar Kıpçakların eli altında ezileceğiz ve bir avuç kerata önünde baş eğeceğiz, dedi. Otabek'in bu sözüne Kutidar ve Ekrem Hacılar katılıp ona bu yolda yardım etmek istediler. Ama ben bu söze karşı çıkıp: Sizin bu fikirleriniz yanlıştır; biz üç yıl boyunca Cenab-ı Utabbay Kuşbegi'nin eli altında yaşayıp hiçbir zulüm görmedik. Bu hâlde hükümete karşı girişimimiz nimete nankörlük olur, dedim. Otabek bana sert sözler söyledi. Eniştem ile yeğenim ise benim fikrimdeydiler, ama evimize gelen misafir diye onlara açık karşılık vermediler. Bu meclisten sonra ben bir süre Otabek ve yoldaşlarının kanı dökülmesin diye bu sözü içime atıp dolaştım. Ama Taşkent'te Azizbek ve Yusufbek Hacıların isyanı başlayınca kendi bu davranışımı hükümetimize ihanet bilip korbaşı cenaplarına haber verdim. Kendi sadakatli bu hizmetim karşılığında cenaplarından acizane ricam şudur ki, bu sırrı size bildirenin ben olduğumu kendilerinden başka kimse bilmesin, hatta alçaklar bile sezmesinler» — işte fakirin Otabekleri suçlamamın ve akrabalarımı aklamamın özeti budur.

— Aferin, — dedi korbaşı, — sizin bu sözleriniz pek yerinde düşmüş; ben inanıyorum ki Ziya ağa ile Rahmet kurtulurlar.

— Bunu neye dayanarak söylüyorsunuz?

— Dayanağınız belli, — dedi korbaşı, — kuşbegiye Otabek ile Kutidar'ı asmak fikrini veren bu söz, eniştenizle yeğeninizi nasıl kurtarmasın?

— Eniştem ile yeğenim önceki sorguda nasıl cevap vermişlerdi, bunu hatırlayabilir misiniz?

— Onların cevapları dünkü sizin aklamanıza hiç aykırı düşmüyor. Çünkü onlar mecliste böyle söz olmadı diye inkâr ettiler. Bu ise kendi evlerine gelen misafirleri gözetmeleri olarak çıkıyor da yine iş sizin aklamanıza yapışıp geliyor.

Hamid yine bir düşünceye dalmıştı. Onun bu hâlini izleyip duran korbaşı:

— Artık fazla düşünmeyin, Molla Hamid, — dedi, — arada sizin korkacağınız hiçbir iş yok.

Hamid bir şey söylemek istiyor da sıkılıp duruyordu. Bir iki kez ağzını açar gibi yaptıysa da yine söyleyemedi. Korbaşı onun bu hâlinden haberdar oldu:

— Söyleyin, söyleyin, burada yabancı yok.

Korbaşının bu sözünün verdiği cesaretle Hamid yüreklendi:

— Bugün hüküm meclisinde eniştem ile yeğenim sözlerinden şaşırırlarsa ne olur?

— Neden şaşırsınlar, onlar bildiklerinden fazlasını elbette söylemezler. Ölüm denen şey göz önüne gelip durunca Otabek gibi misafirleri gözetmek gönülden yıkanır, sözün doğrusunu söylemeye mecbur olurlar ve iş de sizin suçlama, aklamalarınızın ruhuna gelip durur.

Hamid daha da sıkıldı; kendi iç sırrını şu ana kadar anlayamayan korbaşıya lanetler okurken:

— Suçlama, aklama sözlerimin ruhunu siz bir yana bırakın da işin iç tarafını düşünün, korbaşı ağabey, — dedi.

Hain ile satılmış gözler çarpıştılar da birbirinden mana aldılar ve araya birkaç dakika sözsüzlük, sessizlik girdi. Korbaşı gerçekten de bu ana kadar Hamid'in iç sırrına vâkıf olmamış, eline geçen altınları da yalnızca onun akrabalarının kurtuluşu yolundaki çay parası diye biliyordu. Ama şimdi önceden ve şimdi cebe düşen altınların Otabek ile Kutidar'ın kan bedeli olduğunu sezince vicdanı dalgalanır gibi oldu ve kararsızlığa düştü. Korbaşının bu hâli Hamid'i malum iki yol üzerinde bırakmıştı. Bu iki yol üzerinde kalan Hamid telaş içindeydi. Kendisini cehenneme göndermek de kurtuluşa çıkarmak da karşısındaki beyin elindeydi. Ona sık sık bakıyor ve hâl diliyle ona daha çok altınlar vaat ediyordu. Bu vaatleri Hamid'in yüzünden okuyan korbaşı «iki kişinin kan bedeli!» diye bağırmak üzere olan vicdan sesini dinleyip oturmadı:

— Şimdi buna karşı ne yollar düşünüyorsunuz?

Hamid kendi kurtuluş tarafına eğildiğini sezip derin bir soluk aldı:

— Kuşbegiye yaptığım suçlama, aklama yollarımı eniştem ile yeğenime anlatmak gerek diye düşünüyorum.

— Anlatırsak daha iyi.

— Sağ olun, bey ağabey; öyleyse vakit kaçırmadan onların yanlarına inip hüküm vaktine kadar anlatabilir misiniz?

— Mümkün; kendiniz inerseniz daha iyi.

Hamid başını salladı:

— Yalnız Otabek ile Kutidarların değil, hatta eniştem ile yeğenimin de benim bu işlerde payım olduğunu bilmemeleri gerekir.

— Makul. Ama bunda sizin maksadınıza karşı bir şey var ki, hüküm sırasında kuşbegi sizi sorarsa ne olur? Bu durumda onlar sizin bu işin sebebi olduğunuzu bilmezler mi?

Meselenin bu tarafı da Hamid için kötüydü. Melek gibi saf kalmak isteyen Hamid'in bu hâli sırrını açıyor, yüzündeki maskeyi almaya, rakiplerle yüz yüze gelmeye mecbur ediyordu:

— Hüküm meclisinde bulunmamamı üstünüze alamaz mısınız?

— Üstlenmek zor, — diye başını salladı korbaşı, — ama bu yalnızca bir ihtimaldir, çünkü kuşbeginin bir şeye karar verdikten sonra daha fazla inceleyip oturacak âdeti yoktur.

Hamid uzun düşünüp durmadı; yüzündeki soğuk bir değişiklik içinde:

— Olsun, eğer yüzleşmek gerekirse ben hazırım, — dedi; bundan sonra ayrıldılar.$kitap$, 495) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 19, $kitap$19. Hükümname$kitap$, $kitap$Keskin, kana susamış hançerini beline asıp aybaltasını kaldırmış cellat kuşbeginin hükmünü bekliyordu. Kuşbeginin sağ tarafında korbaşıdan başlayarak şehrin ileri gelenleri, karşısında Otabek, Kutidar, Ziya Şahici ve oğlu Rahmet, yani suçlular, onların arkasında da muhafız delikanlılar.

Otabek ile Kutidar'ın suçları büyük olduğundan ellerinde kelepçe vardı; Ziya ağa ile Rahmet'in ellerinde bu şey yoktu. Kutidar'ın yüzüne ölü rengi gelmiş, Otabek ise sersemlemiş bir kılıkta. Ötekiler kendilerini biraz dinç tutuyorlardı.

Kuşbegi yazılıp hazırlanmış hükümnamesini eline alıp okumaya hazırlandı. Herkes sessiz sakin, yere bakıyordu:

«Ben ki Margilan hâkimi Utabbay Kuşbegi, kendi hükmümü hakan ibn-i hakan cenab-ı âli Hudayar Han'ın şerefli adlarından duyuruyorum...»

Hudayar adını duyan ileri gelenler onun saygısı için yerlerinden kalkıp yine oturdular. Kuşbegi hükmünü okudu: «Güvenilir bir kişinin şahitliğine dayanarak Taşkentli Yusufbek Hacı'nın oğlu Otabek, bugün hanımıza karşı baş kaldırmış Aziz Pervaneci ve kendi babasının vekâletleriyle Margilan'a gelip buradaki halkı da han cenaplarına karşı ayaklandırmak isteyen Otabek'in bu hareketi ülü'l-emr olan cenaba isyan olup onu, yani Yusufbek Hacı oğlu Otabek'i ölüm cezasıyla cezalandırmak gerekmektedir. İkinci olarak, Otabek'e yolda yardımcı olarak dolaşan Margilan halkından Mirzakerim Kutidar da bu cezaya layık tutulur. Ziya Şahici ile oğlu Rahmet bu isyandan haberdar oldukları hâlde zamanında hükümete bildirmedikleri için bir yıl zindan cezasına mahkûm olurlar!»

— Haksız ceza, — diye gülümseyiverdi Otabek... Kutidar ise gerçek ölü rengine girmişti.

Ziya ağa ile oğlu zindana gönderildiler, Otabek ile Kutidar cellat eline teslim edildiler; bununla hüküm meclisi bitti.

Aradan on dakika kadar zaman geçmişti; kuşbeginin ileri gelenlere anlatıp oturduğu hikâyenin çabucak bitmesini bekleyen korbaşı sonunda dayanamayıp yerinden kalktı ve:

— Darağacının altına gidip hüküm infazı sırasında hazır bulunmama izinleri olur mu? — diye sordu.

O bu sözü bitirir bitirmez orda bekçisi Pirmat göründü de kuşbegiye kulluk etti:

— Bir kadın arzım var diyor, girsin mi?

Kuşbegi korbaşıya izin işareti verip Pirmat'a dedi:

— Girsin.

Uygunsuz bir yerde bir kadının arza gelmesi korbaşının gönlüne şüphe saldı. Meçhul kadının ne arzı olduğunu öğrenip gitmeyi istese de kuşbegiden izin almış olduğu için mahkemeden çıkmaya mecburdu. Korbaşı mahkeme kapısından dehlize çıkarken eskice bir peçeye bürünmüş bir kadın kuşbeginin karşısında durup eğilerek selam verdi. Kadında heyecan ve soluk soluğa olma hâlleri vardı. Bu yüzden korbaşının demincek şüphesi daha da kuvvetlendi; kuşbeginin gözünden kaybolmak maksadıyla kendini kapının arkasına çekip gitmeden durdu.

Kadın telaşla pabucunu çıkardı da kapı dibinde peçe içinden bir şey aradı. Kadının bu hareketine anlam veremeyip şaşıran kuşbegi:

— İçeri girip arzınızı söyleyin, abla, — dedi.

Kadın içeri girdi ve kuşbeginin önüne gidip ona bir şey verdi de geri dönüp kapı yanına gelip durdu. Kadının verip gittiği şey üç dört katlanmış bir kâğıttı. Kuşbegi yavaş yavaş kâğıdın katlarını açmaya başladı...

— Allah rızası için çabuk. Yoksa... iki günahsızın kanına girersiniz!

Kadının bu sözünden ileri gelenler birbirlerine baktılar. Kuşbegi çabuk çabuk kâğıt katlarını açıp bitirdi ve kalın kalemle yazılmış uzun bir mektubu okumaya başladı. Mektubu okuyup bitirmek uzun sürdüğünden kadın son derece sabırsızlanmıştı. Sonunda kuşbegi mektubun sonlarına gelip durdu da çağırdı:

— Pirmat, Pirmat!

Pirmat koşup girdi.

— Buyurun, efendim!

Kuşbeginin sesinde şu ana kadar duyulmamış bir hâl vardı:

— Hemen o asılmak için gönderilen suçluların arkasından at ile koş! Darağacının altından da olsa geri getir! Emrimi korbaşıya söylersen anlar!

Pirmat kulluk edip dehliz tarafına baktı:

— Korbaşı da buradalar, — dedi.

— Çağır!

Dehlizden korbaşı girip kulluk etti.

— Emrin, efendim.

— İyi, siz gitmemişsiniz, — dedi kuşbegi, — Pirmat ile gidip hemen o suçluları geri getirin.

Şüphesinin boşuna olmadığını sezen korbaşı yanında dikilip duran kadına baktı:

— Sebep, efendim?

— Sebebini soruşturacak vakit değil, koş dedim, koş!

Korbaşı kulluk edip Pirmat ile çıktı. Onun arkasından kuşbegi «kahrolası» diye sövüp ileri gelenlere baktı. Artık kadının heyecanı biraz yatışmıştı. Kuşbegi elindeki mektubu yine okumaya koyuldu. Şehrin ileri gelenleri bu kadar işe yarayan kuşbeginin elindeki mektuba ve onu getiren kadına bakıyorlardı. Kuşbegi mektubu ikinci kez okuyup bitirince kadına baktı:

— Oturun, kızım, — dedi.

Kadın oturacaktı ki peçe içinden onun atlas entarisi ve ince ak elleri görünüverdi. Kuşbegi göz ucuyla kadını süzdü de elindeki mektubun önünü arkasını inceleyip baktı. Mektup epey yıpranmış, kâğıdı buruşmuştu. Sonra kadına sordu:

— Kutidar ile Otabek'in neyi oluyorsunuz, kızım?

— Kutidar'ın kızı, Otabek'in karısı.

Bu sözü duyan ileri gelenler birbirlerine bakıverdiler.

— Bunu neden daha önce getirmediniz?

Kuşbeginin bu sorusundan Kumuşbibi korkunç bir mana anladı. Sanki «iş geçtikten sonra gelmişsin» der gibi anlamıştı. Bu yüzden titrek bir sesle sordu:

— Artık işe yaramıyor mu?

— Hayır, hayır, kızım, — dedi kuşbegi, — ben neden dün ve geçen günlerde getirmediniz demek istiyorum.

Kumuşbibi bir hıçkırdı ve kendini tutup:

— Ben de bu mektubu daha bugün gördüm, — dedi.

— Mektubu önceden görmemiş miydiniz?

— Görmemiştim.

— Mektup neredeymiş?

— Onun eski yeleğinin cebindeymiş.

Bu sözden sonra kuşbegi mektubu kendisine yakın oturan Azim Pençyüzbaşı'ya uzattı:

— Siz de okuyup bakın bakalım, pençyüzbaşı, — dedi ve Kumuş'a sordu: — Okudunuz mu?

— Okudum.

— Kocanızın hükümete karşı hareketini önceden de biliyor muydunuz?

— Ne hareketini?

— Mesela biz babanızı ve kocanızı ne için asmak istedik?

— Haksız, günahsız!

— Bu mektupla kocanızın ölümden kurtulabileceğini size kim söyledi?

— Kendim anladım.

— Öyleyse önceden kocanızın o hareketini de biliyormuşsunuz demek?

— Hayır, efendim, — dedi Kumuş. Kuşbeginin maksadını artık anlamıştı. — Ben annemle bugüne kadar onların ne günahla hapsedildiklerini bilemeyip hasret içindeydik. Yalnız bugün insanların ağzından duyup öğrendik ki siz onu Taşkent'ten isyan çıkarmaya gelen diye suçlu sayıyormuşsunuz. Annemin ve benim talihime beklenmedik yerden mucize gibi bu mektup bulundu da ben hizmetinize koştum...

Kumuş sözünü bitiremedi; koşmaktan soluk soluğa kalmış Pirmat dehlizden görünüp beye kulluk etti:

— Darağacının yanından döndüler!

Kumuşbibi sıçrayıp Pirmat'ın yüzüne baktı ve uzun bir nefes aldı. Şu ana kadar mektup okuyup oturan pençyüzbaşı mektuptan çok etkilenmişti. Mektubu yanındakine verirken kuşbegiye dedi:

— Bu mektup Taşkentli Yusufbek hakkındaki fikrimizi tamamen değiştiriyor, efendim! Onun Azizbek taraflısı biri olduğu Fergana'nın her has ve avamının ağzında anlatılsa da hiçbir kimse onun içine girip çıkmamıştır. Herkesin gönlündekini yalnız bir Allah'tan başka kim bilsin!

«Düşman kaçınca bahadır çoğalır» kabilinden, şu ana kadar ağzını açmadan oturan şehrin ileri gelenleri de meseleyi anlayıp söze karıştılar:

— Allah hakkı haksız etmedi, zavallı genç delikanlının kanı haksız yere dökülmedi.

— Kutidar gibi koyun mizaçlı bir adamın böyle büyük bir işe karıştığına akıl da inanmıyordu.

Sanki bu sözler Kumuşbibi'nin sönmüş kandilini yeniden yakıyor, ümit göğünün kaybolup gizlenmiş yıldızları yine yerlerine gelip konmuş gibi oluyor; onun gözü önünde yer alan karanlıklar bu yanmaya başlayan kurtuluş mumlarının ışığıyla kendiliğinden yok oluyor gibi görünüyordu.

Dehliz kapısının dibinde bir küme ayak sesi duyulup korbaşı göründü.

— Geldiler, efendim, girsinler mi?

Kuşbegi cevap vereceği yerde mektubu alıp minderin altına sakladı ve Kumuşbibi'yi uyardı: «Mecliste benim iznim olmadan konuşmanız babanızla kocanızın ölümünü istemenizdir, anladınız mı?» Kumuş kabul ifadesini verdikten sonra kuşbegi dehlizde bakıp duran korbaşıya «Girsinler» dedi. Kumuşbibi onları demin yol üstünde, delikanlılar arasında görmüş olsa da dehşet içinde yalnızca ordaya doğru koşup gitmişti. Şimdi «Girsinler» cümlesini duyunca yüreği fazlasıyla çırpındı; onu karşılamak için kalkmayı ve boynuna sarılıp ağlamayı istese de karşısındaki «alacalılar» buna engeldi. O sırada delikanlıların önünde, ellerinde kelepçe olduğu hâlde Otabek ile Kutidar girdiler.

— Delikanlılar, siz çıkın! Korbaşı, siz kelepçeleri çözün! — diye emretti kuşbegi.

Bundan sonraki çekeceklerini felaketler vadisinde gören korbaşı önce kelepçe anahtarını Kutidar'ın eline soktu. Anahtarı çevirirken eli zangır zangır titriyordu. Hamid'in bilinmeyen bir garazı yolunda kurban edilmek üzere olan ve bu garazda kendisinin de payı olduğunu kabul eden korbaşı, işin bu şekilde tersine dönmesinden sırrın açıldığını kesin bilip kendisinin şu saat cellat eline teslim edilmesini kesin olarak bekliyordu. Bin bela ile Kutidar'ın elini çözüp sıra Otabek'e geldi. Otabek ellerini çözen korbaşının bu kadar titreyip sarsılmasından kendi rakiplerinden birinin bu adam olduğunu düşündü. Kendi kurtuluşu henüz karanlık olsa da korbaşıyı bir sınamak için bütün gücünü iki gözüne topladı da ona baktı. Olağanüstü bir dehşet kazanmış gözleri karşısında korbaşının suçlu gözleri dayanamadılar da yere baktılar; Otabek'in bu sınaması kendi fikrinin doğru çıkmasıyla sonuçlandı.

Kuşbeginin emriyle iki suçlu diz çöküp oturdular. Korbaşı da torbasını yitirmiş dilenci gibi kuşbeginin sol yanına, Kumuşbibi'nin yukarısına gidip oturdu. Otabek ile Kutidar'ın gözleri Kumuşbibi'ye ilişse de kendi kederleriyle meşgul olup ona aldırmamışlar, hâkimin mahkemesinde peçeli bir kadının ne aradığındaki olağanüstülük de akıllarına gelmemişti. Darağacının altından dönüş sırrı, ellerden kelepçelerin alınış sebebi onları çok telaşlandırmış, bu yüzden kuşbeginin ağzına bakmışlardı. Kuşbegi ise nedense uzun uzun düşünüp oturuyor, çabucak söze başlamıyordu. Bu hâlde bütün meclis ehli sıkıntı içinde, kırk kulak olup onun ağzına bakıyorlardı. Ama bu hâle korbaşı can-ı gönülden taraftardı; bu hâlde birkaç gün değil, yıllarca sözsüz kalmayı diliyordu.

— Otabek, — dedi kuşbegi söze başlayarak, — yakalandığınız gün bana kendinizin ve babanızın nasıl kişiler olduğunuzu, yani mesleğinizi anlatmıştınız. Ama biz o sözlerinize delil ve ispat olmadan inanamayız. Sizi darağacının altından geri getirmemiz de o davanıza bir ispatınız var mı, yoksa kuru bir söz mü diye hükmün infazını bir süreliğine durdurmaktır. Şimdi siz o davanızı ispat edebilir misiniz?

— O gün söylediklerim babamla benim iç sırlarımızdı, — dedi Bek, — elbette buna şahit ve ispat bulmak zordur. Eğer babam gelip benim sözümü kuvvetlendirse de yine de siz oğlunu kurtarmak için konuşuyor derdiniz de fitnecilerin sözüne inanıp kendi hükmünüzü yapardınız.

Yıldırım gibi çarpan bu sözlerinden kuşbegi kendini güçlükle tuttu:

— Demek o sözlerinizi ispat etmek için belgeniz yok?

— Yok... İspat için vicdanımdan başka şahidim yok.

— Yakın zamanda Taşkent'ten bir şey almış mıydınız?

— Yani ne?

— Mesela mektup.

Otabek çok düşünemedi; bütün varlığıyla hareket edip bağırdı:

— Aldım, aldım! İspatım da var!

Şehrin ileri gelenleri onun bu hâline dayanamayıp gözlerine yaş aldılar.

Otabek yine dedi:

— Adam katarsanız ben getireyim şahidimi!

— Sakin olun, Otabek, — dedi kuşbegi. Otabek biraz kendini topladıktan sonra sordu: — Ne almıştınız?

— Mektup.

— Kimden?

— Babamdan.

— Ne zaman?

— Taşkent'te isyan başlamadan önce.

— Ondan sonra?

— Almadım.

— Babanız o mektubunda nelerden bahsediyordu?

— Anlamayan Taşkent halkının Azizbek'in hilesine kapıldığından, en sonda... — etkilenip durdu, — benim bu hâle düşmemi keramet kabilinden söyleyip bana birtakım öğütler de vermişti.

Otabek'in bu sözünden sonra pençyüzbaşı «artık olur» der gibi kuşbegiye baktı. Korbaşı ise Otabek'in üstünde daha bu kadar sorgu olduğu için kendini biraz tuttu. Kuşbegi minderin altından mektubu alıp Otabek'e gösterdi.

— Bu ne mektup, tanıyor musunuz?

Otabek gören gözlerine inanmıyormuş gibi:

— Tanıyorum, — dedi, — tarifini size söylediğim babamın mektubu! Şaşılacak şey, bunu size kim getirdi, efendim?

Kuşbegi hafifçe gülümseyerek Kumuşbibi'yi işaret etti:

— Kurtuluş meleği, — dedi.

Kutidar ile Bek birden Kumuş'a baktılar. Artık Kumuş daha fazla dayanamadı:

— Babacığım, ben kızınız!

Otabek'in kulağına duyulan bu ses onun yüreğinin en ince yerine gidip değmişti. Aklını yitirip duran kayınbabasına bakmadan:

— Siz misiniz, Kumuş mu?

— Ben, ben!

Bu soru cevapla iki vücudun bütün hasretleri, acıları birbirine anlaşılmış; iki sesin birbirine gelip karışmasından ikisinde de dille anlatılamayacak bir hâl ortaya çıkmıştı.

— Bu sen misin, kızım?

— Benim, babacığım!

Bu ana kadar başka bir düşünce içinde oturan kuşbegi onların sözlerini keserek Otabek'e sordu:

— Kölenizi Hasanali'yi neden bugüne kadar bulmak mümkün olmadı?

— Hapsedildiğim günden beri ondan haberim yok, efendim, — dedi de Otabek Kumuş'a baktı.

— Bugün on iki gün; Hasanali baba Taşkent'e gitmiştir, o zamandan beri ondan haber olmadı, — dedi Kumuş.

— Taşkent'e gitmeye onu ne mecbur etti? — diye yersiz bir soru sormuştu kuşbegi; Kumuşbibi onun neden gittiğini söyleyip kanaat verdi. Mesele yine mektubun üstüne geçip Otabek kuşbegiye sordu:

— Elinizdeki mektupla belki biz aklanmış oluruz? — Kuşbegiden onay işareti alıp devam etti. — Şimdi biz sizin adaletli hükmünüzden bir şey istiyoruz: o da şudur ki, bizim hakkımızda kötü maksatla size gammazlık eden fitneci ve garazcılar bu meclise getirilsinler de kendi uğursuz keşiflerini ya da görüp duyduklarını ispat edip bizi yeniden darağacının altına göndersinler. Aksine ispat edemezlerse, bize kazdıkları çukura kendileri düşürülsünler! Adaletinizden bizim talebimiz budur! — dedi ve korbaşıya baktı. Onun yüzünde korku ve ızdırap belirtileri gördü.

— Talebiniz yerinde, — dedi kuşbegi, — ama hasmınızı bu meclise getirmek için vaktimiz azdır; bununla birlikte bugün onu yakalarız ve öbür gün beşinizi bir yere toplayıp kendi hükmümüzü veririz, — dedi. Yüzünü Kumuşbibi'ye çevirdi. — Kızım, sizin bu kadar zekâ ve cesaretinize babanız ve kocanız ne kadar teşekkür etseler ve bundan sonraki ömürlerini sizin bağışınız bilseler değer. Ben de sizin bu hizmetiniz karşılığında kocanızı ve babanızı şu andan itibaren serbest bıraktım. Ama Otabek iş bir sonuca bağlanana kadar kaçmayacağı için kefil vermeye mecburdur.

Bütün malı ve mülküyle Kutidar Otabek'e kefil oldu ve kuşbeginin hakkına dua edip üçü mahkemeden birlikte çıktılar.

— Ziya ağa ile oğlu Rahmet'i bırakın, sonra öbürünü yakalayın! — emrini alıp korbaşı da sıvıştı. Bununla bugünkü hüküm meclisi bitti ve şehrin ileri gelenleri şaşkınlık içinde dağılmaya başladılar.$kitap$, 821) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 20, $kitap$20. Bağımsızlık Derdi$kitap$, $kitap$Yetmiş günlük bir kuşatmadan sonra üç bin askeri bin beşyüze düşürüp bin beş yüz askeri Taşkent surlarının altında kurban veren Nurmuhammed Kuşbegi eli boş dönmeye mecbur oldu.

Bu yetmiş günlük kuşatma sırasında Azizbek'in sadık halkı olan Taşkentliler canı gönülden ona hizmet edip cansiperane yiğitlik göstererek sonunda Kıpçakları ümitsiz bir şekilde Hokand'a geri döndürmeye nail oldular. Nail oldular, ama kendileri de epeyce bitkin düştüler. Yetmiş günlük bir kuşatma, yetmiş gün dışarıyla ve en azından köylerle ilişkiyi kesmek elbette Taşkent'i bitirmişti. Bu yetmiş günlük kuşatma Taşkent'in henüz toplayıp içeri alamadığı tahıllarını, ekinlerini düşman elinde bıraktı. Ticaret işleri tamamen durmuş, tüccarlar büyük felakete uğramışlardı. Esnaf, fakir halkın hâli çok kötüydü: ekmeksiz, tahılsız, giysisiz, susuz, kıyas edilemeyecek hâlde son kerteye gelince ancak kuşatma belasından «parıldasın, titresin» bir zaferle kurtuldular. Halk bu yetmiş gün içinde çektiği zahmet ve azapları Kıpçaklara karşı kazandığı zaferle bir derece yudu da işine, ekinine sarılmayı düşündü; doğrusu düşünemedi de...

Azizbek, bundan sonra Taşkent'in bağımsız hükümdarı Azizbek! Kıpçaklara karşı kazandığı zafer için derisine sığmıyor... O artık «Kıpçaklar Taşkent'i alırlarsa...» diye korkunç tehlikeden kurtulmuş; o artık Taşkent'in ve çevresinin hanı, hakanı! Artık kadife ve atlasların üstünde oturmakla yetinmeyip kendi şanına, kendi kudretine uygun taçlar, tahtlar yaptırmak istiyor. Eski mahreminden gönlü dolmayıp başka bir oyuncu, şarkıcı, güzel bir mahrem bulmak ve bu ünlü mahremiyle yeryüzüne (Türkistan'a ve Buhara'ya) şan şöhret salmak istiyor! Azizbek artık çok rahattı. Kıpçakların yeniden Taşkent üzerine gelmelerini ihtimal bile saymıyordu. Çünkü kendisinin Kıpçaklara indirdiği darbenin onlara yüz yıl kendine gelme fırsatı vermeyeceğini biliyordu.

Her iş yerli yerinde, ama yalnız bir şey gönlün ince yerini yaralıyor. Azizbek'in gözüne şimdi aydınlık dünya karanlık; bu karanlık içinde demincek tatlı hayaller, yaptırılacak taç ve tahtlar ve ötekiler görünmez oluyor: yetmiş günlük Kıpçak savaşı bin türlü yolla toplanmış hazineyi berbat etmiş; hazine Kıpçaklar üzerindeki zafer ve bağımsızlık sarhoşlukları yolunda kurumuş, halkın can atıp Kıpçakları kırıp yok etmeleri için bahşişlere, ihsanlara ve erzaklara kurban edilmişti.

İşte buydu Azizbek'in gözlerinin önünü karartan yara! Bu işin danışmasına değil, verilmiş kararı yerine getirmek için Yusufbek Hacı'ya delikanlı gönderip şimdi onu dört gözle bekleyip oturuyordu. Sonunda yarım saatlik bir beklemeden sonra Yusufbek Hacı kapı dibinden göründü. Azizbek alışılmış karşılamanın yanına bir iltifat da ekleyip Hacı'ya başköşeden yer gösterdi. Bu olağanüstü iltifatın sebebini düşünmeye Hacı'nın vakti yok, çünkü kendi kederi düşünmeye, fikretmeye yetecek kadardır. Gözünün akı karası olan Otabek'in hâli ne oldu; karanlık zindanlarda, rutubetli, nemli yer altlarında açlıktan, susuzluktan, soğuktan aziz göğsünü yere verip can mı verdi acaba? Zalim beyler, kan içici hâkimler, merhametsiz celladlar, uğursuz darağaçları ve korkak halklar arasında yaşlı babasını, zavallı annesini göremeden dünyadan mı göçtü acaba?

İşte böyle bin türlü vesveseler içinde karşısındaki Azizbek'i de unutuyordu. Azizbek ise yalnızca «mücevher kakılmış taçlar, altın tahtlar, nazenin peri yüzlüler, ünlü mahremler» hakkında düşünüyordu.

— Hacı, — dedi Azizbek söze başlayarak, — benim sizi ordaya çağırmamın sebebini elbette bilmiyorsunuzdur?

Yusufbek Hacı düşüncelerinden göz açtı:

— Efendim... çağırmanız elbette halkın huzuru, reayanın rahatı, hükümetin sağlam durması içindir.

Hacı'nın bu sözü Azizbek'i yıldırım gibi çarptı. Gözlerinin önü karardı, o tatlı hayaller yine karanlıkta gizlendiler. O fazlasıyla sıkıldı ve istemeye istemeye:

— Öyle... — dedi ve biraz düşünüp kaldıktan sonra: — Yetmiş günlük kuşatmayla hazinemiz çok fakirleşti, hatta şu son günlerde askerlerin erzakı için bile zorlanır olduk. İşte bu konularda sizi danışmaya çağırmıştım, — dedi.

— Makul, efendim.

— Ben bu konuda bir karara da vardım.

— Kararları mübarek olsun.

— Kararım şundan ibarettir ki, yarından itibaren memlekete otuz ikişer tenge vergi salacaksınız.

Yusufbek Hacı memleketin perişanlığı ve oğul kederiyle sinirlenmişti. Azizbek'in bu alçakça kararına karşı kızıştı. Azizbek'in bu zalimane emrine karşı sert sözler söylemeyi düşündüyse de öfkesinin kime söyleneceğini düşünüp kendini biraz topladı.

— Efendim, emrinize karşı çıkacak yerim yok, — dedi, — ama şunu biraz düşünmek gerekir ki memleket yetmiş gün kuşatma yaşadı. Anadan doğma azaplar, açlıklar geçirdi ve geçirmekte. Bana kalırsa bu günlerde otuz iki tenge değil, otuz iki kara pul salmak bile ağırdır. Memleket beş on gün kendini toparlasın, sonra...

Hacı sözünü bitiremedi; Hacı'nın ters sözüne dayanamayan Azizbek vahşice haykırdı:

— Ne diyorsun?!

Hacı işin bu kadar kötüye gideceğini düşünmemişti. Şu dakikada işin önünü almazsa artık iş yalnızca Azizbek'in cellat çağırmasına kalacaktı:

— Efendim, siz topla diyorsanız yarın değil, bugünden toplamaya başlarım. Memleket hele vermesin bakalım? Bana yalnızca sizin emriniz yeter.

Bu söz Azizbek'e büyü gibi etki etti; dehlizde duran delikanlı aracılığıyla cellat çağırmaya hazırlanan dili kendi zararına hareket etti:

— Orda beyine söyle, Hacı'ya bir kemha kaftan çıkarıp giydirsin! — dedi.

***

Yusufbek Hacı sırtında kemha kaftanla ordadan çıktı. Ordadaki «Kaftan mübarek olsun!» diye soranlara alaycı bir gülümseme altında belirsiz bir cevap veriyordu. Orda köprüsünden geçerken demincek gibi kendi kendine bir kez daha gülümseyiverdi ve deli gibi kendi kendine söylenmeye başladı: «Otuz ikişer tenge vergi topla, imiş... Bir haftadan sonraya kalmasın, imiş... Vergi toplamada karşı çıkanı değneğe yatırmak, uygun görülünce astırmak hakkı da bana verilmiş, imiş... Sanki Yusufbek de kendisi gibi bir kan içiciye, bir zalime dönüşsün, imiş... Ben kan içicilik için Allah'ın farz kıldığı haccı yerine getirmedim; önümde oğlum var, bende başkalarının oğlunu değneğe yatırma sırasında önüme dikilecek vicdan var, din var, diyanet var. Bizim halkı yer yutsun. Azizbek'in tilkiliğine kandı da onun dünkü zulümlerini unuttu; yetmiş gün bir zaman can verip can alıp sonunda hizmet hakkı için otuz iki tenge mükâfat; en son lokma ekmeğini de ver!»$kitap$, 345) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 21, $kitap$21. İnkılap$kitap$, $kitap$Yusufbek Hacı üstünde o kemha kaftanıyla Şeyhantahur'un Zencirlik'ine varınca meydanda toplanıp oturan ve kendisine selam vermek için yerlerinden kalkan halka hitap etti:

— Eviniz yansın, Müslümanlar! İyi diye yolunda can verdiğiniz Azizbek bugün size iyiliğinizi otuz iki tenge vergiyle ödemek istedi. Şimdi sizin için iki yol var: oğlunuzu kızınızı satarak da olsa otuz iki tengeyi Azizbek'in hazinesine ödemek ya da aklınız başınızdayken eteği örtüp Azizbek'i ortadan kaldırmak... Eviniz yandı, Müslümanlar!

— Otuz iki tenge!

Halk Yusufbek Hacı'dan zerre kadar kötülük ya da olmadık bir öğüt duymamıştı; bu yüzden o nereye yürürse oraya gitmeye hazırdı. Özellikle otuz iki tenge haberi meydan halkının yüreklerini birleştirdi ve bunu duyar duymaz isyana el koydular.

Önce Zencirlik halkı sokaklara barikat kurma, Azizbek'e karşı savaş hazırlığı görme düşüncesine düştü. Yusufbek Hacı Eski Cuva'ya varana kadar yukarıdaki sözünü sokak sokak, meydan halkına tekrarlayarak geliyordu. Eski Cuva'da büyük bir cemaat toplayıp Azizbek ile olan macerasını anlattı ve üstündeki kemhayı gösterip alay yollu:

— Vergiyi vermeyin demem, çünkü sizin itaatiniz bana böyle kaftanlar verir! — dedi.

Halk son derece kızıştı. Sanki biri kurumuş sazlığa ateş vurdu. Yaşı kurusu dedikleri gibi büyük küçük birlikte yanmaya başladı.

— İyiliğimizi unuttu, domuz! Otuz iki tengeyi biz ona güzelce verelim! Daha bir ay geçmeden mi, utanmaz?! — diye sözler duyulmaya başladı.

Hemen üç kişi Sebzar, Kökçe ve Beşyağaç mahallelerine haber için gönderildi. Ya kırılıp bitmeye ya da Azizbek'i ortadan kaldırmaya fatiha okundu.

Aradan bir saat bile geçmedi, bütün dükkânlar kapanıp Taşkent sokakları barikatlarla doldu. Herkes silahlanmış, savaşa hazırdı. Şehrin karıştığı haberi ordaya da duyuldu. İşi küçük sanan Azizbek şehirden durum öğrenmek için Rayimbek Dadhah'ı elli kadar delikanlıyla gönderdi. Durum öğrenmeye gidenler Zencirlik'e varır varmaz işin ne dereceye geldiğini tam olarak sezdiler: sokaklar barikatla dolmuş, barikat arkaları şeşper, tüfek, hançer, mızrak tutan kalabalıkla dopdoluydu. Rayimbek Dadhah'ın «Barikatları kaldırın, kendiniz dağılın!» diye söylediği güzel söze kulak veren olmadı. Dadhah kabalık etmişti ki kalabalıktan biri tüfek atıp iki askeri yere de serdi.

Akşamüstü saat dörtlerde, ikindiden biraz önce hükümet askeriyle halk arasında savaş başladı. Yarım saatlik atışmadan, kılıç kılıca vuruşmadan sonra askerler Zencirlik kalabalıklarını kaçırıp Baland mescit barikatına vardılar. Can acısına uğrayan Azizbek ordaya birtakım asker bırakıp bütün gücünü toplamış hâlde Rayimbek Dadhah'ın yardımına yetişti. Bununla askerler daha da güçlenip kalabalığı Hadra'ya doğru sürmeye muvaffak oldular. Hadra barikatında kanlı savaşlar başladı. Otuz iki tenge vergi korkusuyla kalabalık da Beşyağaç, Sebzar, Kökçe mahallelerinden kendine her zaman silahlı yardımlar alıyordu.

O gece Taşkent kan içinde; mahallelerdeki hükümet adamları halk tarafından öldürülüyor, evlerine ateş verilip malları yağmaya düşüyor. Şehrin yürekli delikanlıları Hadra barikatına doğru koşuyor; yüreksizler ve yaşlılar meydanlarda ve mahallelerde kütüklerden ateş yakıp «otuz iki tenge» kederi içinde kalabalığa zafer diliyorlar.

Gece yarısı sularında kalabalık Hadra'dan Eski Miskerlik'e doğru çekilmeye mecbur oldu. Beklenmedik bu çekilişler Yusufbek Hacı'yı büyük kaygıya soktu. Bundan sonra halkın kendisine güvenemeyip Taşkent'i alamadan dönen Nurmuhammed Kuşbegi'ye yardıma gelmesi için ulak koşturdu.

Eski Miskerlik'te iki taraf da sabahı ettiler. Sabah yine kanlı savaşlar başladı. Ama halk artık kendini epeyce toparlamıştı ve her dakika dört taraftan yeni güçler alıyordu. Bu yüzden askerler bir adım ileri basamaz oldular. Ama halk askerleri basacakmış gibi kabarıyordu. Bu hâlden son derece bunalan Rayimbek Dadhah kılıç çekip askerlerin önünde kalabalığa doğru koştu. Ama onun bu gayreti kendisi için felaketle sonuçlandı; Usta Mominjan adlı bir tüfek ustasının attığı kurşunla göğsünden yaralanıp düştü.

Rayimbek Dadhah Azizbek hâkimiyetinin direğiydi. Onun ölümünden sonra askerlerin şevki kırıldı. Hatta Azizbek'in emrine de kulak asmadan darmadağın kaçmaya başladılar. Sonunda Azizbek de yanındaki kırk elli sadık adamıyla kaçıp ordaya kapanmaya mecbur oldu. Yusufbek Hacı başta olmak üzere yere göğe sığmayan muzaffer halk ordanın çevresini kuşattı. Azizbek hemen teslim olmadığı için binlerce halk orda çevresinden kıpırdamadan, hatta yemeklerini de orada yiyerek rahatça yatıp kaldı.

Azizbek için beklenmedik felaketler olmuştu. Kaçıp kurtulmak mümkünken tuzağa düşer gibi ordaya da kapanıvermişti. Ne yapsın, kanadı yok ki uçup kurtulsun... Kuşatılmasının ikinci günü orda damına çıktı; bu hakan en son ve en alçakça çareyi görmek istiyordu. Önce halka selam verdi, sonra kırık ve aciz kalmış bir sesle halktan özür diledi:

— Artık kendi yaptıklarımdan pişman oldum... Ben sizlerin yaptığınız iyilikleri unutmuşum... Sizler kendi bu işlerinizle benim giden aklımı yine beynime yerleştirdiniz... Sağ olun halkım... Günahımı bağışlayın, yaptıklarımdan pişman oldum, halkım!

Ama halk böyle yalvarışlara, tövbelere kulak asmadı; çünkü iş geçmiş, tuğla kalıptan çıkmıştı:

— Şimdi mi aklın başına geldi, hırsız? Baştan düşünüp iş yapsaydın başında bu belalar yoktu! Sen bize neler yapmadın? Her gün nice günahsızı astıran, kestiren, çocuklarımızı yetim, annelerimizi kan ağlatan sen değil misin? Hançerini yetersiz görüp mahallelere akrep vergisi salan, ağabeylerimizi akrep zehriyle öldüren kimdi? Git domuz, git; tövbe zamanı geçti, kaderine sen de boyun eğ! — diyordu halk.

Halk bunun gibi sözlerle yüz yandan ona saldırıyor, hatta ağza alınmaz sözlerle de sövüyordu. Azizbek hâlâ «Tövbe ettim, halkım!» cümlesiyle özrünü söyleyip duruyordu:

— Siz iyilerim, bu kısa düşüncenizle kendi ayağınıza kendiniz balta vurup yine Kıpçakların eline muhtaç olacaksınız! Benim tövbemi hiç değilse kendiniz için kabul edin!

Azizbek'in bu sözlerinden sonra kalabalık daha da kızışıp şu sözleriyle göğü inletti:

— İki kez aldanmak yok! Senin gibi köpekten bize Kıpçak iyi!

Halkın bu cevabı işin ne dereceye geldiğini anlatacak kadardı. Bu sözden sonra Azizbek tamamen ümitsizleşip dünyalar kadar keder içinde damdan inip gitti.

Yusufbek Hacı'nın Nurmuhammed Kuşbegi'ye gönderdiği ulak Kirovçi yakınında ona yetişmiş ve Kuşbegi'yi bütün askerleriyle Taşkent'e döndürmüştü. Öfkeli Kuşbegi bu müjdeli haberden uçup konarak Azizbek'in ordaya kapanmasının üçüncü günü boru zurna ile geldi. Kalabalığın yanına Kıpçak askerleri gelip katılınca ordaya basıp girdiler de Azizbek'i yakaladılar. Yetmiş gün kadar bir süre uğraştırıp binlerce kişinin kanının dökülmesine sebep olan Azizbek'i Hokand'a götürüp teslim etmek Nurmuhammed Kuşbegi için değerliydi.

O, ordada otururken böyle büyük bir düşmanı ele geçirmenin baş amili olan Yusufbek Hacı'ya minnettarlığını anlatıp bitiremiyor, onun bu hizmetini han ile Müslümankul'a anlatıp ona büyük bir rütbe alıp vermeye vaatler veriyordu. Elbette Yusufbek Hacı için bu vaatlerin hiç önemi yoktu; yalnızca oğlunun sağlığını bilse ve Margilan zindanından onun kurtarılmasına söz alsa, onun için dünyalar kadar rütbe ve hürmetti. Kuşbeginin vaadine ilgisizce kulak verip durdu da:

— İltifatınız için teşekkürler, Kuşbegi, — dedi. — Ben artık dünyadan göçmekte olan biriyim; bundan sonraki makamlara pek ilgi duyamam. Eğer benim yaptığım hizmet böyle iltifatlara layık görülecekse, han cenaplarından isteyeceğim birkaç dileğim var.

— İsteyin Hacı, han vermese de alıp vermeye ben kefilim.

— Benim ilk halis dileğim elbette mazlum halkın dilinden olur: bundan sonra Taşkent hâkimliğine her olmadık adam konmasın.

— Han cenaplarının bütün maksadı da bunda. Çünkü biz Azizbek gibilerden yalnız halkı değil, kendimizi de sıkıntıya sokturuyoruz.

Taşkent beyliği hakkında çok müzakere ve görüşmeden sonra Yusufbek Hacı kendi yarasının üstünde durdu. O ilk kez olarak kendi iç hastalığını, usta hekim bilip Nurmuhammed Kuşbegi'ye açtı. Konuşurken yüreği uğursuz bir ihtimalin dehşetinden titriyor, dili de kolay kolay kıpırdamıyordu. Çünkü kendi bu ricasını kuş uçtuktan sonra atılmak istenen sapan kabilinden sayıyor ve faydasız bir rica diye ürküyordu.

— Eğer benim bu hizmetim han cenaplarının lütfuna layık görülecekse, — dedi Hacı, — bana en makbul olan mükâfat oğlumun serbest bırakılmasıdır. Dünya kavgasından el yıkamak isteyen bir babaya yaşlandığı günlerde evlat acısı görmemenin kendisi de büyük bir mükâfattır, — dedi ve gözüne yaş aldı. Bundan Kuşbegi de nasipsiz kalmayıp etkilenen Yusufbek Hacı'ya teselli verdi:

— Korkmayın Hacı, — dedi, — Margilan hâkimi yersiz kan döken bir adam değildir. Hokand'a varınca ilk işim oğlunuzu kurtarmak olsun; yersiz yere kederlenmeyin, Hacı.

— Kulluk, Kuşbegi; eğer bu hizmeti üstünüze alırsanız, üstüme büyük bir minnet koymuş olursunuz... Ama ben korkuyorum ki siz Hokand'a varana kadar iş vaktinden geçsin...

Kuşbegi de bu konuda düşünüp kaldı ve Hacı'nın ihtimalinden ürkerek o saat bir mektupla Hokand'a ulak göndermeye karar verdiler; bu işin uygun kişisi elbette Hasanali olduğundan ulak olarak belirlendi. On beş günden beri böyle bir hizmeti bekleyip yatan Hasanali atın başını Hokand tarafına çevirdi de bir dakika içinde gözlerden kayboldu.

Bir gün sonra Nurmuhammed Kuşbegi de bir miktar askeri Taşkent'te bırakıp Hokand'a gitme hazırlığına girişti. Taşkent kalabalığının istekleriyle Azizbek'in iki ayağından ip ile bağlayıp atın kuyruğuna sürüttüler.

Askerler Hokand'a doğru hareket ederken Hokand kapısına dolan halk Azizbek'in at ayakları altında sürüklenip gitmesini zevkle seyrediyordu.$kitap$, 526) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 22, $kitap$22. Bir Çaresiz Garip$kitap$, $kitap$Bu tarihteki han ordası Hokand'ın bugün Hoda pazarı denen yerindeydi. Romanın on üçüncü bölümünde Margilan ordasının tarifi yazıldığından ve bu ordanın da dış çevresi o orda gibi bir renkte, bir üslupta ve bir genişlikte olduğundan burada yine kâğıt karalamak fazladır. Orda kapısı, nöbetçi bekçi, kapı önünün genişliği, hepsi de o orda gibi; ama bunun dış görünüşündeki üstünlüğü dört burcunda dikilip duran nöbetçileriydi. Orda kapısından içeri girilince buradaki yapı Margilan'dakinden neredeyse tamamen başka çıkıyor; buna göre bu yerle tanışma ihtiyacı doğuyordu.

Ordanın iç sağ, sol yanları asker durması için yapılmış binalar; avlusunda ise bizim Taşkent'te görüp tanıdığımız şekilde giyinmiş askerler (delikanlılar) küme küme olup pençyüzbaşıların gözetiminde kılıç talimi alıyorlardı. Ordanın ortasından, yani kuzeyden doğuya doğru dümdüz bir duvar ve bu duvarın iki tarafını eşit bölecek şekilde ordanın iç kısmına, han sarayına girilecek bir kapı yapılmıştı. Bu kapı eskimiş gibi görünse de aslındaki yaratılış inceliği, mimari sanatkârlığı silinmek üzere olsa da ondaki ince ince sırlar, oyma nakışlar hâlâ insanı hayran bırakacak kadardı. Özellikle kapının iki yanındaki «öğürme gül» tarzında işlenmiş çiçek demetleri, kapı kemerindeki alçıdan kabartılarak yapılmış kabartma nakışlar, çiçekler henüz inceliklerini pek kaybetmemişti. Güneş batıya doğru eğilmiş; kubbelerin üstüne kondurulmuş altın hilal alametleri güneş ışığıyla gözü kamaştıracak derecede parlıyordu. Kapının iki yanındaki özel yapılmış bekçihane sekilerinde iki nöbetçi duruyordu. Nöbetçiden geçip kapıya girilince kubbe biçiminde bir koridor; sağa yürünürse divanhaneye, sola gidilirse han mahkemesine çıkılır da mahkeme eşiğinde yine demincek gibi iki nöbetçiyle karşılaşılır.

Margilan ordasında gördüğümüz gibi bir dehliz; ama bu kendi nakışları, çiçekleri, türlü sırları, yüceliği ve güzelliğiyle Margilan'ınkini gölgede bırakacak kadar olsa da eskimiş olması üstünlüğüne halel veriyordu. Dehlizden içeri bakılınca nakışlı ve süslü bir salon; iki tarafında hanın şıgavulbaşıları, yasavulbaşıları, sofracıları ve ibrikçileri, tunkatar ve pervanecileri, atalık ve mehterbaşıları ve daha nice vezir vüzerası sıra sıra dizilip oturuyorlardı. Salonun üçüncü penceresinden öte taraf ince nakışlı bir duvarla ayrılmış; içeri girilecek kapısız bir yol; bu yolla o duvar ikiye ayrılmış; her bölümün ortasında insan başı sığacak kadar bir delik; bu deliklerin yanında ellerinde aybalta tutan iki cellat donup duruyordu. Bu celladlar arasından geçip üçüncü bölüme girilince karşıda yarım arşın yükseklikte, dört ayaklı ak mermerden yapılmış taht üstünde, altın kemere takılmış altın saplı kılıcını dizinin üstüne çapraz koymuş, kırmızı kadifeden dikilmiş kürk yelek üstüne atlas kaftan giymiş, başına cıva renkli ipek sarık sarmış, on sekiz yaşlarında, uzunca yüzlü, buğday benizli han oturuyordu. Bu Hudayar'dı. Hanın sol tarafındaki altın yaldızlı kürsü boştu; sağdaki, iç saraya girilen kapıcığın yanındaki kürsü üstünde Ura-tepe çekmeni üstüne kayış kemer bağlayıp sade bir kılıç takmış, başına ak kuzu kalpak giymiş, suratındaki burnu yüzüyle neredeyse düz yaratılmış, orta sakallı, çekik gözlü, buğday benizli, orta yaşlı bir Kırgız, Müslümankul oturuyor ve biraz önce hudayçı tarafından kendisine teslim edilen arzuhal ve mektuplardan açıp okuyordu. Okuduğu arzuhal önemsiz olsa gerek, kâğıdı ikiye yırttı da ayağının altına attı ve ikinci mektubu açtı. Bu Oş hâkimi tarafından yazılmıştı:

«Devletimizin direği, gelin babası şehinşah Müslümankul Bahadır huzurlarına; hümayun nameleri beraberinde Oş medreselerinde tahsilde bulunan fakir Kırgız talebesine lütfettikleri hediyeler talebenin ilmî derecelerine göre ayrıcalıkla taksim edildi. Son derece fakir ve ihtiyaç içinde acı geçim çekmeye mecbur ve mahkûm olan Kırgız mollaları gelin babası şehinşahın şahane iltifatlarından rikkate gelip ağladılar ve Hak Teâlâ'nın geniş dergâhından kötü işli düşmanlarına zafer bulmalarını ve uzun yaşayıp Emir Timur Gürgan gibi cihangir olmalarını dua ve niyaz ettiler. Bundan sonra yüce hatırlarına gizli kalmasın ki, şehrimiz ve çevre illerimiz büyük ve güçlü devletlerinin himaye gölgesinde ahdini bozan alçakların endişe ve korkusundan emindir. Namenin sonunda genç şahımız cenab-ı hakan-ı havakin, sultan-ı selatin hazretlerine gelin babası şehinşahın himaye panahında çok yıllar devr-i devran, afiyet ve selamet dileyerek nökerleri...»

Müslümankul Hudayar'a Oş'un durumunu anlatıp üçüncü mektubu açtı. Bu mektup özel bir kişiden olsa gerek, mühür ve başka tekelluflerden yoksundu:

«Mazlumların feryadına, kahrolanların imdadına kendi adaletli kılıcıyla yetişen Kıpçak Müslümankul hizmetlerine... Gözlerim zulüm yaşıyla dolu, gönlüm devlet hainlerinin korkusundan titreyen bir hâlde kalem oynatıyorum. Devletin sadık bir halkı, bağlı bir delikanlısı devlet üstüne kendi korkunç darbesini atıp duran ahdini bozan birinin oğlunun, o babasının vekâletiyle ikinci bir sakin, büyüklere itaatli, fermana uyar bir şehir halkını ayaklandırmak isteyen bu delikanlıyı ispatları, şahitleriyle darağacının altına çeken sadık bir kulu göklere çıkaracakları yerde hapsetmek ve ayağına zulüm zinciri vurmak istiyorlar... Müslümankul cenapları gibi bir bahadırdan çekinmeden onun düşmanlarını yükseltip dostlarını kederlendiriyorlar...»

Mektubun dumanlı manasını anlayamayan Müslümankul bu yerde durdu da mektubun sonuna göz atıverdi:

«Buraya kadar benim heyecan ve keder arasında yazdığım satırlarımı belki anlamamışsınızdır; bunun için öfkelenmeyip bu günahımı size sadık bir kulluğum yoluna bağışlarsınız. Bugünkü Taşkent isyanının başlarından olan Yusufbek Hacı, nankör Azizbek'in danışmasıyla Margilanlıları da cenabınıza karşı ayaklandırmak maksadıyla kendi oğlunu buraya göndermiş. Fakir sadık kulunuz bu fitneci delikanlının etrafına kendi taraftarlarını toplayıp kurduğu bir meclislerine denk gelip onun Margilan'a ne için geldiğini sezince sonsuz bir korkuya düştüm. Onun sözleri Kıpçakları yok edip hükümeti şehirlilerin eline almaktı. Kıpçakların hayırhahı bendeniz kulunuz bu sırrı içime yutamayıp birkaç aracıyla Margilan hâkimi Utabbay'a bildirdim. Utabbay Kuşbegi Yusufbek Hacı'nın oğlu olan adı geçen Otabek ile onun taraftarı ve kayınbabası Mirzakerim adlı kişiyi yakalayıp zindana attı. Kuşbeginin çağırmasıyla huzuruna varıp Otabek'in ağzından ne duymuşsam tek tek anlatıp verdim. Halis şahitliğimin sonunda Otabek ile kayınbabası Mirzakerim'i Kuşbegi asarak öldürmeyi emretti. Ama Utabbay'ın ihanet kesesine Mirzakerim'in evinden gelip düşen bir torba altın karşılığında darağacının altına varmış fitnecileri ölümden kurtardı; devletin sadık kullarından olan halis bendenizi alçakların yerine zindana atmak ve asarak öldürmek istedi. Çünkü bendeniz kulunuzun size şikâyet etmemden son derece korkuyordu. Ama devletleri yâr olup sadakatli hizmetkârlarınızdan olan Margilan korbaşısının yardımıyla Utabbay'ın pençesinden güçlükle kurtulmaya muvaffak oldum...»

Mektubun bu yerine gelince Müslümankul mektuptan başını kaldırdı. Şimdi onun kirpiksiz çekik gözlerinde ateşler yanıyordu. Bağırdı:

— Nargile!

«Böylece sizin kendi adamınız olan Utabbay tuz hakkınızı unuttu. Bir kese altın diye düşmanlarınız tarafına geçti. Sizin hayırhah kullarınızdan biri kendi şehrini bırakıp Hokand'a kaçmaya ve yüce dergâhınıza sığınmaya mecbur oldu. Ben halis kulunuz kendi sadakatim karşılığında böyle bir mükâfat aldığım için kederlenmem; ama Utabbay ve Otabek gibi hainlerin günden güne kuvvet alıp şehriyar devletine dehşetli bir felaket doğurmalarından kederlenirim. Bu mektup sadık bir kulun halis sadakatinden bir örnektir. Ben bununla belki kendi boynumdaki görevi yerine getirmiş olurum. Belki devlet düşmanlarının kendi ayaklarından yıkılıp gitmelerine sebep olmuş olurum. Kendi bu hizmetim karşılığında bir mükâfat alma muradında olmadığımdan ve cenaplarının yolunda ne zahmet çekmişsem kendi vicdani görevim bildiğimden, bu mektupta kendi adımı yazmayı da istemedim. Genç hanımıza huzurlu ve şevketli bir devir, devlet hainlerine ölüm dileyerek bir çaresiz garip».

Müslümankul son derece öfkelenmişti. Şimdiki bütün acısını tütünden alacakmış gibi hudayçının getirdiği nargileye yapıştı da şıkır şıkır, lülesini kıracak dereceye getirerek çekti. Ağzından bulut bulut duman çıkarırken mektubun içeriğini Hudayar'a anlattı. Taşkent üzerine gönderdiği askerleriyle Nurmuhammed Kuşbegi'nin sonunda Taşkent'i alamadan döndüğü haberini duyup son derece keder içinde oturan Müslümankul için bu mektup yara üstüne tuz serpmek kabilinden daha da acı olarak düşmüştü.

— Hudayçı!

— Buyurun efendim!

— Mirza'yı çağır! — dedi Müslümankul; sonra elindeki mektubu katlarına koyarken Hudayar'a dedi: — Duydunuz mu, oğlum! Azizbek ile Yusufbek bize neler yapmak istiyorlar? Kendi sadık adamımız diye beslediğimiz Utabbay da düşmanlarımızla birlikte başlamış... Peki, ellerinden geleni yapıp görsünler bakalım; biz de bundan sonra böyle nankörlerle yapacağımız muameleyi biliriz.

Kendi saltanatına gedik açmaktan ibaret olan bu haberlerden Hudayar Han'ın etkilendiği belli değildi; o bu sözü duymadan önce nasılsa şimdi de değişiklik olmadan aynı hâldeydi. Müslümankul'un yanıp tutuşan, ateş gibi öfkelenerek söylediği sözü sessizlikle geçiştirmemek için olsa gerek, kuru ve tatsız bir şekilde:

— Herkesten çok Utabbay'ı söyleyin, alçak bir adammış, — dedi, — beni saymasa da sizi gözetmesi gerekirdi.

— İyilik ettiğin kişiden hiçbir iyilik dönmezmiş, — dedi Müslümankul.

— Bunlardan biri gözümüzün önünde: Azizbek. Ben onu küçüklüğünden başlayarak kendi elimde büyüttüm; Taşkent hâkimliğinden Salimsakbek'i alıp onun yerine hâkim tayin ettik. Ama bu kadar iyiliklerimize karşı sonunda bize düşman oldu; olsun, o yalnız Taşkent'le yetinmeyip Margilan ile de iş yapmak istiyorsa, bunu da biz görelim.

Mirzabaşı girip hana kulluk etti ve Müslümankul'a doğru el bağladı.

Müslümankul'un yine keyfi gelmişti; «Nargile!» diye dışarıya bağırdı, sonra mirzabaşıya dedi:

— Hemen Margilan hâkimi Utabbay Kuşbegi'ye bir mektup yazıp ulakla gönder. Mektubu aldığı anda Yusufbek Hacı'nın oğlu Otabek denen adamı alıp huzurumuza gelsin!

Mirzabaşı kulluk edip geri geri yürüyerek çıktı.$kitap$, 531) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 23, $kitap$23. Müslümankul$kitap$, $kitap$Devletin erkânı toplanmış, Hudayar tahtına binmiş; Müslümankul han olmasa da hanlıktan daha yüksek bir güce sahip olan siyaset kürsüsüne oturmuştu. Önce atalık girip hana selam verdi ve onun hakkına uzun bir dua edip çıktı. Atalıktan sonra öteki ileri gelenler teker teker girip dua edip çıkmaya başladılar. Duacıların en sonunda hudayçı göründü; selam ve duadan sonra yüzünü Müslümankul'a çevirip:

— Margilan hâkimi Utabbay Kuşbegi yüce huzurlarına girmek için izin istiyor! — dedi.

Bütün fikri zikri Utabbay'ın üstünde kalan Müslümankul bu haberi duyar duymaz güçlü bir nefes alıp hudayçıya baktı:

— Yalnız kendisi mi, yoksa yanında adamları da var mı? — diye sordu.

Hudayçı bir kulluk daha etti:

— On kadar silahlı delikanlısı da var.

— Başka?

— Silahsız bir delikanlı daha göründü.

— Utabbay'ın kendisini huzurumuza sok, — dedi Müslümankul; kulluk edip çıkmaya başlayan hudayçıyı yine durdurup sordu: — Utabbay'ın delikanlıları ordanın dışında mı, içinde mi?

— Efendim, içinde.

— İyi; Kuşbegi bizim yanımıza girince orda delikanlıları onlara hazır olsunlar!

Hudayçı kulluk edip çıktı. Onun arkasından Müslümankul sesine zafer ahengi verip hana dedi:

— Hırsızların ikisi kapana düştü, han!

— Talihimiz.

Kuşbegi girdi. Hana iki büklüm eğilip selam verdikten sonra gelip onun elini öptü. Utabbay'la görüşme için Müslümankul da sanki hiçbir şey görmemiş gibi yerinden kalkıp onunla kucaklaşarak görüştü. Utabbay Müslümankul'un göstermesiyle hanın sol tarafındaki kürsüye oturdu. O, Müslümankul'un samimi karşılamasından korkulu yüreğini bir dereceye kadar yatıştırmıştı. Kürsüden yine kalkıp hana kulluk edip tekrar oturdu. Müslümankul Kuşbegi'yi göz ucuyla süzerken sordu:

— Memleketleriniz huzurlu mu, kendiniz de sağ mısınız?

— Elhamdülillah, genç şahımızın devletleri ve güzel teveccühleri gölgesinde memleketimiz huzurlu, halkımız yüce cenabın canına dua ile meşgul.

Hudayar küçük bir işaretle ona teşekkür etti. Buna karşı Kuşbegi kürsüden kımıldanıp kulluk etti. Müslümankul bıyığını sıvazlayıp bir şeyin düşüncesindeydi. Onun bu hâli bir dakika kadar uzadığından Hudayar ile Kuşbegi onun ağzına bakmışlardı.

— Haberiniz oldu mu bilmem, biz Taşkent üzerine gönderdiğimiz Nurmuhammed Kuşbegi'den çok kötü bir haber aldık, — diye Müslümankul Utabbay'a baktı; ondan habersizlik cevabını alınca sözüne devam etti: — Nurmuhammed Kuşbegi üç bin askerle yetmiş gün Taşkent'i kuşatıp yatmış, sonunda bir iş çıkaramayıp adamlarıyla dönmeye mecbur olmuş. Azizbek ile Yusufbek Hacıların canı gönülden karşı koymaları bizim adamları eli boş döndürmeye mecbur etmiş. İşte bu yüzden bundan sonra bizim başka bir yolla iş görmemiz gerekiyor... Dün biz birinden Yusufbek Hacı'nın oğlu olan Otabek denen kişinin sizin Margilan'da olduğunu duyduk. Bundan sonra Taşkent hakkında göreceğimiz tedbirler için onun gerekli olacağını düşünüp sizinle birlikte onu huzurumuza çağırmıştık...

Bu yerde Kuşbegi Müslümankul'u durdurdu da güldü, sonra Hudayar'a dedi:

— Otabek'in üstünde epey maceralar geçti. Bunun hikâyesi uzun; şimdilik binbaşının görüşlerini dinleyelim... devam edin bakalım.

— Otabek sizinle birlikte mi? — diye sordu Müslümankul; birlikte olduğu cevabını alınca tamamen rahatlamış hâlde devam etti: — Yukarıda söylediğim gibi bundan sonra tedbir yoluyla Azizbek'i yok etmekten başka çaremiz yoktur. Bizim bu son planımız yolunda iş görecek biri varsa o da bana kalırsa bu Otabek olur. Çünkü ötekilere göre onun Taşkent'e gitmesi ve Azizbek'in yakın adamının oğlu olduğu için onunla ilişkide bulunması, zehir vermesi ya da başka bir yolla onu ortadan kaldırabilmesi, ona en uygun bir iştir. Hastanın iyileşeceği varsa hekim kendi ayağıyla gelir dedikleri gibi, Otabek'in Margilan'da olduğu haberini duyunca han ile ben çok sevindik... İşte sizi çağırmaktan maksadımız budur. Ayrıca sizin bu konudaki görüşünüz ne ise dinleriz.

Müslümankul'un bu sözlerine Utabbay Kuşbegi tamamen inanmış; ama Hudayar onun önceki maksadını iyi bildiğinden bu son sözlerle son derece tereddüde düşmüştü. Doğrusu da Müslümankul'un bu son sözü insanı tereddüde düşürmeden bırakmazdı.

— Bu fikriniz bence de makul, — dedi Kuşbegi, — ama bunda bir mesele var: o da Otabek'in bu görevi üstüne alıp almayacağı meselesidir. Çünkü Otabek'in Azizbek taraftarı olduğuna dair bu arada kendi incelediğim bir iş beni şüpheye düşürüyor. Şöyle ki, bundan yirmi beş gün kadar önce korbaşımın haber vermesiyle Azizbek tarafından Margilan'da kargaşa çıkarmaya gelmiştir diye düşünüp yanındaki birkaç adamıyla zindana attırdım. Onun Yusufbek Hacı'nın oğlu olması da o düşüncemin doğruluğuna beni inandırıyordu. Ayrıca korbaşıya Otabek hakkında şikâyet edenin şahitliğiyle bu şüpheme inanıp bundan beş gün önce Otabek ile onun kayınbabası Mirzakerim adlı Margilanlıyı ölüm cezasına mahkûm ettim. Suçluları darağacının altına götürmelerinin üzerinden bir süre geçmişti ki mahkemeye bir kadın gelip elime bir mektup verdi. Okuyup bakınca, Azizbek Taşkent'te Hokand'a karşı isyan çıkarmak üzereyken Yusufbek Hacı tarafından oğlu Otabek'e yazılmış bir mektup olup benim elimi ayağımı gevşetti. Çünkü bu mektup Yusufbek Hacı'nın Azizbek'e tamamen karşı biri olduğunu anlatıyordu. Suçluları darağacının altından döndürmeye mecbur oldum. Ben yalnızca bu mektubun delaletine inanarak suçluları bırakıvermeyip elimden geldiğince yine inceleyip sorguladım. Otabek'in sözleri insanı tamamen inandıracak derecede mektuba uygundu. Öyle olsa da yalnız Mirzakerim'i serbest bırakıp sonraki sorgular bitene kadar Otabek'i kefile verdim. Kendi bir düşmanlığı için böyle sözleri kışkırtıp dolaşmasın diye bana şahitlik edeni yakalayıp Otabek ve ötekilerle yüzleştirmek istediğimde nedense o kaçtı. Bugüne kadar onu bulmak mümkün olmadı. Bunun kaçması bu şahitliğin bir düşmanlık yüzünden yapılmış gammazlık olduğunu anlatsa da ben yine hâlâ Otabek'i kefalette tutuyordum ki yüce cenabınızdan bu haber geldi. Hemen Otabek'i delikanlılara çevreletip şehinşah saadethanesine yola çıktım. Otabek'in Margilan macerası bundan ibarettir; bence Otabek üzerinde daha böyle sorgular sürerken ona böyle sorumlu bir görev vermek nasıl olur acaba, diyorum...

Müslümankul gibi hilekâr bir tilkinin düşündüklerini Kuşbeginin doğru sözleri altüst etti ve onun Utabbay hakkındaki kötü zanları biraz azaldı. Ama Müslümankul'un iki kişi üzerine yönelmiş kahrı ve gazabı bütün dehşetiyle yalnız Otabek'in üzerine dikildi ve Taşkent surlarının altında kurban edilen askerlerinin kanını Azizbek'in sağ kolu olanın oğlundan almak istedi.

— Yusufbek Hacı'nın mektubu yanınızda mı?

— Efendim, — dedi Kuşbegi ve mektubu alıp Müslümankul'a uzattı.

Müslümankul mektuba orasına burasına göz gezdirip geçti de zehir gibi bir gülüş içinde Utabbay'a baktı:

— Yusufbek Hacı'nın kurduğu hilelere anlam vermeyen belki Margilan'dan başka bir yerde bulunmamıştır! O tilki kendi oğlunu Margilan'da kargaşa çıkarmak için diye gönderirken her ihtimale karşı bu mektubu yazıp vermiş; bunu Margilan ahmakları anlamasalar da biz anlayabiliriz! — dedi ve mağrur bir tavırla Hudayar'a bakıverdi.

Kuşbegi onun bu alayını yutmaya mecburdu. Çünkü biraz dili kayarsa kendisinin de Otabek'in sırasına katılacağını iyi anlıyordu. Sustu.

— Hudayçı!

— Kulunuz!

— O Kuşbegi ile birlikte gelen delikanlıyı huzurumuza getir!

Müslümankul'un suratı daha da dehşetli bir hâle girmiş; taht üstüne kondurulmuş canlı Hudayar heykeli de sessizlik içinde; kendisinin ne olacağını anlamayan Utabbay da var ile yok arası bir hâlde...

Otabek hudayçının arkasından girip hana eğildi ve el bağlayıp durdu. Otabek Müslümankul'un adını, onun yırtıcılığını iyi bilse de kendisini şahsen görmemişti; bu yüzden hanın yanındaki hakana iltifat etmedi. Onun bu iltifatsızlığı Müslümankul'da etkisiz kalmadı da öfke üstüne öfke, kin üstüne kin eklendi ve bunların içinde yapılıp çıkan alaycı bir sırıtmayla ve bir sesle:

— Bana bakın, bey delikanlı, — dedi. Otabek kendisine bakınca: — Siz kim oluyorsunuz? — diye sordu. O hâlâ demincek alaycı hâldeydi.

— Ben Otabek.

— Dünyada Otabek'ten çok ne var; siz hangi Otabek?

— Yusufbek Hacı oğlu Otabek.

— Ha-a-a, öyle deyin bakalım... Taşkentli Yusufbek Hacı ki, Azizbek'imizin kâhyası olan şerefli zatın oğulları?

Otabek bu kesik süpürgeyi tanıdı ve onun alaylarını sezdi. O bundan sonraki çekeceğini bütün manasıyla anlayıp manasız bu sorulara cevap verip oturmaktansa sessizliği hayırlı buldu. Sanki kendi bu sessizliğiyle Müslümankul'a manalı bir cevabı ifade ediyordu. Gerçekten de Müslümankul bu sessizlikten hakarete uğradı; dumanı göğe yükselirken bağırdı:

— Neden cevap vermiyorsun?!

— Siz beni nasıl tanıdıysanız öyle olsun; ben öyle birinin oğluyum, — dedi Bek. — Ben ve babam size ve Kuşbegiye birkaç türlü tanınsak da kendi vicdanımız önünde tek türlüyüz! Bu yüzden siz dilediğiniz tarafa hüküm verin de emrinizi verin!

Müslümankul'un yüzündeki demincek öfkelerin yerini bir keyiflenme hâli aldı. Gülümseyerek Otabek'i süzerken:

— Dev yüreğin varmış, delikanlı... Yazık ki günahın boynunda, — dedi ve çağırdı:

— Cellat!

Kapı yanında bekleyip duran aybaltalılar hareketlendiler:

— Hançerimiz kana susamış!

Celladların önünde giren hudayçı hana arz etti:

— Taşkent'ten bir ulak var, huzurunuza girmek için izin istiyor!

Hudayar Müslümankul'a baktı. Müslümankul ise Otabek'i cellada teslim etmek için hazırlanmış dilini tutmaya mecbur oldu.

— Girsin! — dedi ve kendisinden emir bekleyip duran celladlara: — Biraz sonra, — dedi ve çıkıp durmalarını işaret etti. Çünkü ulağın Taşkent'ten olması bu hükümde biraz acele etmemeyi gerektiriyordu; ulak aracılığıyla bu hüküm belki haklı bir hüküm çıkar ve Müslümankul da hiç değilse ömründe bir kez olsun yerinde kan dökmüş olurdu.

Otabek sersemlemiş gibi duvara yaslanmış; buradaki bir takım manaları anlatan taht, taç, han, bey gibi döküntüler onun gözünde kara pul kadar değersiz... Doğrusu o tuhaf bir tabiata girmiş, vücudu kuru ve duygusuz... Hayır, o sezse de bilse de, sanki ayağı eli bağlanıp boğazlanmaya hazırlanmış bir koyun gibi bilenen bıçağa büsbütün aldırışsız, korkusuz bakıyordu. Bu yaşayış, bu hâkimiyet, sonu görünmeyen bu karanlık... onun için hiç ilginç değillerdi: o yoktu, huzurluydu; o geldi, huzur bulmadı; o yine yok olursa belki yine huzur bulurdu. İşte bu yüzden de o dalıp gitmişti. Yalnız... yalnız bu yaşayıştaki biri onun gönlünden çabucak yıkanmıyor ve yıkanması da zor gibi... Sonunda bundan da kurtulmuş gibi oldu. Ama... ama son nefesinde onunla vedalaşsa, boğazına hançer batarken onun yüzüne bakarak gözünün nuru sönse... Onun bütün arzusu şimdi buydu.

Hudayçı ulağı alıp girdi. Ulak nameyi diz çöküp Hudayar'a teslim ettikten sonra geri dönüp gözünü duvardaki dalgına atmasın mı... O kendisinin han huzurunda olduğunu da unuttu da kendini Otabek'in üstüne attı. Taşkent ulağının bu beklenmedik hareketi hanı, Müslümankul'u, Kuşbegi'yi ve hudayçıyı ve öndeki salonda oturan ileri gelenleri bir hayrette bırakmıştı. Otabek'in teselli vermesiyle Hasanali ondan el çektiyse de ondan heyecan, ağlama henüz geçmemişti.

— Edep! — diye bağırdı Müslümankul; sonra kendisine doğru el bağlayan Hasanali'ye sordu: — Sen kimin ulağısın?

— Nurmuhammed Kuşbegi'nin.

— Nereden?

— Taşkent'ten, efendim.

Müslümankul şaşkınlık içinde kendisine Hudayar tarafından uzatılan nameyi aldı. Açıp insanların duyacağı şekilde okudu:

«Genç hanımıza ve gelin babası şehinşah Müslümankul Bahadır huzurlarına. Genç şahımızın baht ve talihleri ruhsuz bedenlerimize yeniden ruh, kederli gönüllerimize geri dönmez sanılan ümit bağışladı. Fakir kulları bundan dört gün kadar önce Taşkent'ten askerlerle ümitsiz dönmeye mecbur olup o konuda huzurlarına haber de göndermiştim. Bu hâlde biz askerlerle Kirovçi yakınına varmıştık ki arkamızdan bir ulak Taşkent'te Azizbek'e karşı isyan başladığını, bizi yardım için Yusufbek Hacı'nın Taşkent'e çağırdığını söyleyip onun adına bir mektup verdi. Ben hemen askerlere Taşkent'e dönmelerini emrettim de haber aldığımın ikinci günü Taşkent'e vardım. Biz Taşkent'e girdiğimizde Yusufbek Hacı başta olmak üzere kalabalık Azizbek'i orda içine kapatıp yatıyorlarmış. Kalabalık, özellikle Yusufbek Hacı bizi çok iyi karşıladılar. Biz vardıktan sonra ordaya basıp girdik de Azizbek'i yakaladık. Başta ben Yusufbek Hacı'yı belki Taşkent beyliğine göz diker diye düşünmüştüm. Ama onun bütün ordayı ve hazineyi, eşyayı ve silahları benim elime teslim etmesi bu fikrimi boşa çıkardı. Yusufbek Hacı son derece tamahsız, halkın menfaatini gözeten bir adammış. Buna göre onun hakkındaki bizim kötü zanlarımız hata çıkıyor. Onun Azizbek'e karşı halkı ayaklandırmasının sebebi de bizim Taşkent'ten ayrılışımızın ikinci günü Azizbek'in ne kadar sıkılmış halkın üstüne otuz ikişer tenge saldığı vergi olmuş. Taşkent halkı Azizbek'in hilesine aldanıp bize düşmanlık ettiği için pişman ve onun zulmünden kurtulduğu için sevinçlidir.

Ben Yusufbek Hacı'nın bu kadar büyük hizmeti karşılığında han hazretlerinden yüce bir rütbe alıp vermeye vaat etmiştim. O buna karşı özür dileyip Taşkent'e insaflı bir bey belirlenirse benim için yeter, dedi. Onun han cenaplarından beklediği bir lütfu varmış ki, şu yakınlarda ticaretle Margilan'da dolaşan biricik oğlunu bilinmeyen bir sebeple Utabbay Kuşbegi'nin hapsettiğini duymuş. Onun bu hizmetini bir mükâfata değer görürlerse, o hapisteki oğlunu serbest bırakmak için han hazretlerinin yapacakları inayet her şeyden ona daha aziz bir mükâfat olur. Kulunuza göre de Yusufbek Hacı'nın devletimiz üstüne koyduğu bu minnet küçük bir şey değildir. Buna göre onun oğlu ölüm cezasına layık olsa da şahane merhametin coşturulması biz nökerlerine de uygun görülür. Geçici olarak Taşkent beyliğine Koşdadhah'ı belirleyip yanına birtakım askerler verdim. Kendim Azizbek'i alıp çabucak hizmetlerine yürürüm. Nurmuhammed Kuşbegi, mühür».

Müslümankul mektubu bitirdi de utanmazca Otabek'e bakıp sırıttı ve hudayçıya emretti:

— İki sırmalı kaftan getir!

Otabek'in mucize kabilinden son dakikalarında ikinci kez kurtuluşunu gören Utabbay Kuşbegi elinde olmadan yakasını tuttu. Hudayar Han da yırtıcı kayınbabasının pençesinden kurtulduğunu kutlar gibi Otabek'e gülerek baktı.

Müslümankul topallayarak kendi eliyle Otabek'e sırmalı kaftan giydirirken:

— Babanızın büyük hizmeti gölgesinde ölümden kurtulduğunuz gibi sırmalı kaftanlı da oldunuz, — diye bir kez daha utanmazlık etti.

Birkaç gün daha kalıp dönmek üzere Otabek Margilan'a, Hasanali baba da Yusufbek Hacı'yı sakinleştirmek için Taşkent'e yola çıktılar.

Birinci Kısmın Sonu

ÖZÜR

Size roman diye sunulan bu şey dünyaya gelir gelmez talihsizliğe uğramaya başlamıştı: beş yıl basılamadan yattı. Sonunda bugün basılması nasip olduğunda da türlü darbelere uğradı; imlası üç dört imlacımız tarafından düzeltilip (!) tuhaf bir yamalı bohça hâline geldi; musahhihlerimizin hoşgörüleri ardından teknik bakımdan göz görüp kulak işitmemiş bir şekilde çıktı. Bunların sebebi basılma sırasında kendimin hazır bulunamaması oldu. Ama bu yerde kendi cehaletim hakkında söyleyip durmayı lüzumlu görmüyorum da yalnız okuyucuların affını diliyorum.

Romanın ikinci kısmının böyle hatalardan arınmış olabileceğine söz veremesem de basılma kaderinin yayıncının elinde olduğunu bildireyim.$kitap$, 835) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 24, $kitap$24. Anne Babanın Arzusu$kitap$, $kitap$İkinci Kısım

Azizbek Taşkent'ten gönderildi. Onun yerine Hokand'dan Nurmuhammed Kuşbegi tayin edilip geldi.

Azizbek'i yakalatıp vermekle Kıpçakların nazarında da Yusufbek Hacı'nın kadri kıymeti yükselmişti. Ama makam sevmemesi yüzünden yine eskisi gibi «Yusufbek Hacı» olarak kaldı. Bununla birlikte Azizbek'in yanında nasıl bir mevki tutmuşsa Nurmuhammed Kuşbegi'nin önünde ondan daha yüksek ve daha manalı bir itibar kazandı. Onun her görüşüne Nurmuhammed Kuşbegi kanunen mecbur olmasa da manen bir mecburiyet hissediyordu: yersiz adam öldürmeler, vakitsiz ve yersiz vergi salmalar, boş orda israfları, olmadık yasaklar ve fazla dinî tekellüfler bir hayli düzene sokuldu.

Üç yıl Azizbek'in istibdadında ezilen Taşkent halkı serbest nefes aldı: alışveriş, ekin biçin ve esnaflık yükselmeye başladı. İnsanlar canlanmış gibi olup bu hâli:

«Zaman zaman, huzurlu zaman,

Nurmuhammed efendim olsun esen!»

diye başladıkları şarkıları da ifade ediyordu.

Özbek Ayım elli beş yaşlarında, yarım yamalak tabiatlı bir kadın olsa da kocasına karşı keskinliğiyle ünlüydü. Onun keskinliği yalnız kocasına değil, Taşkent kadınlarına da yaygındı. Başka kadınlar onun gölgesine selam verip düğünlerinde, yaslarında, kısacası çıt çıkan toplantılarında evlerinin baş köşesini Özbek Ayım'a ayırırlardı. Yalnız bu değil; kız çıkaracak, oğul evlendirecek, sünnet düğünü yapacak kadınlar kendi düğünlerini Özbek Ayım'ın danışması dışında yapamazlardı. Özbek Ayım'ın karıştığı düğün sahibi kadınların gönüllerindeki arzu hevesleri de kocaları tarafından eksiksiz yerine getirilirdi; çünkü «Özbek Ayım böyle buyurdular» sözü kocalar için de farz gibi duyulur, Özbek Ayım'ın dediği gibi hazırlık görülmeye başlanırdı. Bu bakımdan bakılınca Özbek Ayım'ın keskinliğinin kocalar tarafından da onaylandığını kabul etmek gerekir.

Özbek Ayım öyle sıradan düğünlere, yaslara «pabucum sokakta kalmadı» diye gitmezdi. Bu yüzden kadınlar kendi düğünlerini Özbek Ayım'ın katılımıyla geçirebilirlerse kendilerini şehrin en bahtiyar kadınlarından sayıp «Benim düğünümü bey hanım kendi elleriyle yaptılar» cümlesini toplantılarda övünç yerine söyleyip dolaşırlardı. Özbek Ayım'ın itibarı yalnız bunlarla sınırlı kalmıyor, onu orda hanımları da hürmet edip kendi «anahanları» diye biliyorlardı. Buna göre bazı zamanlarda orda yasavulları Yusufbek Hacı'nın kapısına araba yanaştırıp «orda bey hanımı buyurdular» diye Özbek Ayım'ın süslenip çıkmasını beklerlerdi. Bu yönden bazı toplantılarda Özbek Ayım kadınların aklını da başından alırdı: «Dün orda bey hanımından bana araba gelmiş, huyum bozuk duruyordu, gitmeyip arabayı boş döndürdüm... Vallahi, orda hanımıysa kendisine, dedim» derdi. Başka bir zaman: «Geçen gün ordaya gitmiştim; hanımlar yatıp kalacaksınız diye bırakmadılar, çaresiz bir gece yatıp geldim» diye söz arasına sıkıştırıverirdi. Bu sözleri duyan kadınlar ne kadar büyük bir kadının sohbetine nail olduklarını düşünüp Özbek Ayım'a hürmeti daha da artırırlardı. O kendi evinde otururken de üstündeki atlas entariyle atlas yeleği, ak ipek başörtüsüyle kehribar tespihi bırakmaz; kış günleri tandırdan kuş tüyü yastığa dayanıp, yaz günleri eyvanın baş köşesine yaslanıp Hasanali'nin karısı olan Oybodok'a, cariye kız Hanife'ye hamuru ekşitmemeyi, pilavı dibine tutturmamayı tembih ederek otururdu.

Otabek'in Margilan'dan evlenmesi babası için pek hoşnutsuzluğa sebep olmasa da, oğlunun düğününden itibaren Taşkent kızlarını altüst edip «bunun kızı iyi olsa da evi barkı kötüymüş; bunun evi barkı iyi olsa da kızı çirkinmiş; bunun kızında, evinde barkında iyi, ama soyu aşağıymış» diye kız, dünür, ev, bark, nesil ve neseb inceleyip dolaşan Özbek Ayım'ın, Otabek'i evlendirip bunun ardından göreceği arzu hevesleri, düğün eğlenceleri bir anda kesen bu evliliğe ne diyeceği ve nasıl bakacağı elbette belliydi. Biricik oğlu Margilan denen yerde, kimlerin elinde, aslı bilinmeyen insanların kızıyla evlensin de bugün yarın oğlumun arzusunu hevesini göreceğim diye can atıp oturan ve oğul büyütüp koca adam eden ana, Özbek Ayım, iki elini burnuna sokup bakakalsın... Bu haberi Hasanali'den duyduğu günler bu işe dayanamadı: «Artık bana böyle oğul gerekmez... Ak sütümü aka, gök sütümü göğe sağdım... Artık Taşkent'e gelmesin o başına buyruk utanmaz!» diye bağırıp çağırıp, ağlayıp sızlanıp, derdi hasreti başına giydi.

Aradan on beş gün geçer geçmez Margilan'dan Otabek geldi. Üç ay görmediği oğlunu kucağına alıp görüşmek yerine ondan yüzünü çevirip sen kimsin, geldin mi diye sormadı ve selamını da almadı. Sanki uyumak isteyen tavuk gibi kabarıp kaldı. Otabek annesinin küsmesini çoktan anlamış, bu hâli Margilan'dayken de beklemişti. Bir iki kez özür dileyip denedikten sonra Özbek Ayım'ın yola geleceğine inanmaz oldu ve bu yüzden o da sanki bilmeyen, anlamayan biri gibi dolaşıverdi.

Elbette Otabek'in Margilan'a uzun süre gitmeden durması mümkün değildi. Aradan iki hafta geçer geçmez babasına bir bahane gösterip yol hazırlığını görmeye başlıyor ve annesine bildirmeden Margilan'a gidiyor. Özbek Ayım oğlunun «ölünün üstüne çıkıp tekmelemek» kabilinden olan bu hareketinden dumanı göğe çıkıp bütün kahrını öfkesini kocasının üstüne döküyor: «Siz yaşlanıp aklınızı yemişsiniz; oğlunuzu Margilanlıya teslim edip de el içinde başınızı kaldırıp dolaşmak mı istiyorsunuz?..» diyor.

Yusufbek Hacı'nın tuhaf bir tabiatı var: yalnız karısıyla değil, genel olarak ev halkıyla hangi mesele üzerinde olursa olsun uzun uzun konuşup oturmaz. Otabek mi, annesi mi, Hasanali mi, kısacası ev halkından birinin sözü ya da danışması olursa gelip Hacı'nın yüzüne bakmadan anlatırlar; maksat söylenip bitince yavaşça kalkıp onun yüzüne bakarlar. Hacı bir süre konuşanı kendi ağzına baktırarak oturduktan sonra, eğer aklına yatarsa «peki» der, söze anlam vermediyse «ne» der, uygun değilse «doğru değil» der ve kendisine pek uygunsuz gelen bir sözse bir gülümsemekle yetinip bundan başka söz söylemez; söylese de üç dört kelimeden öteye geçmez. Ev halkı onun bu huyunu çok iyi anladıklarından çoğu zaman bir ağız cevap almakla yetinirler. Ama Otabek ile bir konuda konuşmak isterse onu çoğunlukla misafirhaneye çağırır ya da çağırtır.

Özbek Ayım yukarıdaki sitem ve hitabına kocasından bir gülümseme cevabı alıp susar ve çaresiz otuz gün kadar bir zamanı kendi kendine Margilanlıya beddua etmekle geçirir. Otabek Taşkent'e dönüp gelince «artık küslük bitmiştir» düşüncesiyle annesine selam verir. Küslüğün bitmesi nerede; Özbek Ayım'ın oğluna karşı kini birkaç kat daha artmış; ama bu kez selam verene bir bakar da «Oğlum, bana selam verip ne yapacaksın, Margilanlı ananın duasını al!» diye yüzünü yana çevirir. O annesinin bu imasını gülmekle geçirip yine eskisi gibi küs kalırlar. Otabek yine on beş günü geçirip yine ince bir sebebi ortaya atıp annesinin izni olmadan Margilan'a gidiverir. Yine Özbek Ayım'ın rengi solmuş, kanı çekilmiş: tabağı kâseye, kepçeyi fincana vurup feryat figan: «Siz baba mısınız, nesiniz sonunda; oğlunuzu dizginlemek hiç aklınıza gelir mi? Oğlunuzun bu işi sebepsiz değil: Margilanlı büyü mü yaptı, sihir mi yaptı; neyse, siz bu şekilde yürüyüp giderseniz yarın öbür gün oğuldan ayrılırsınız. Bu ahmak oğlunuz Margilanlının kapısında kul olup yatıverir...» Ama Yusufbek Hacı karısının sözünü bu kez de önemsemez, yalnızca: «Bırak hanım, kendisi sağ olsun da bir gün aklını bulur» deyiverir. Bir buçuk ay kadar vakti Margilan'da geçirip yine Otabek Taşkent'e gelir. Yine ana oğul arasında kin kedurat... Yine küslük... On beş gün geçmeden yine Andican yolculuğu, yine Özbek Ayım'ın feryadı göklere... Margilanlının büyücüsüne cadısına ölüm dilemek; beni oğlumdan ayırırsa kendisi de sevdiğinden ayrılsın, bedduası...

Sonunda aradan bir yıl kadar zaman geçip Margilan'a gidip gelmeler yedi sekize varınca, Özbek Ayım'ın dırdırıyla olsa gerek, Yusufbek Hacı'da da bir değişiklik görülmeye başlar. Karısının «Oğul büyütmeyi, oğul dizginlemeyi bilmiyorsunuz» diye çıkışmasına: «Ne yap diyorsun şimdi?» diye sorar.

— Biz Otabek'i Taşkent'ten evlendirip başını bağlamazsak her gün onun Margilan'a koşmasından kurtulamayız. Taşkent'ten evlenirse su dökülmüş gibi duruluverir; Margilan belasını aklından da çıkarır... — der Özbek Ayım. Yani her zaman yüreğini çırpındırıp beynini meşgul eden muradı söyleyiverme fırsatını kaçırmaz.

— Oğlun dönsün bakalım, öyleyse...

Kocasının bu sözüne Özbek Ayım fazlasıyla kızışır, dudağı dudağına değmeden havlar gibi söylenir:

— Siz bugüne kadar bütün iradeyi oğlunuza teslim edip çocuğu çocuk etmediniz, bir bencil ettiniz... Oğul büyütmek bu şekilde olmaz; o istesin istemesin, kesin kesin istediğiniz gibi yapın da bakıp durun. Siz kendi bu «oğlun bilir» sözünüzle nice iyi yerlerden kaldınız, sonunda Margilanlı belasına rastladınız... Artık irade bende: o gelene kadar iyi bir yere nişanlayayım da geldikten sonra düğünü de yapıverelim!

— Dur bakalım...

Hacı'nın bu kadar gevşek gelmesi Özbek Ayım'a kanat kuyruk vermiş gibi oldu ve bundan sonra rahat duramadı. Bu sözün ikinci günü Hasanali'yi bırakmadan araba koşturup şehrin dört tarafına kız görmek için gitti. Margilanlı gelinin tarifini Hasanali'den çok duymuştu. Otabek'in gönlünü o güzel Margilanlıdan soğutmak yolunda ondan da güzel, ondan da alımlı kız bulma derdine düştü. Buna göre ona öyle sıradan kız beğendirmedi, şehirdeki birçok kapıyı saymak gerekti. Yedinci kez sokağa çıkışta Alim Pençyüzbaşı denen adamın kızı yakaya düşüp Hacı'ya arz edildi. Hacı önce karısının bu sözüne güldü, ondan sonra «dur bakalım, oğlun gelsin» dedi. Özbek Ayım'ın havlaması şiddetlenince: «Ne yaparsan kendin bil; eğer oğlun razı olmazsa ben zorlamam!» dedi. Özbek Ayım kocasına yalvarmaya başladı:

— Bir sözlülüğünüzü bırakın, kocam; kendisi asilzade; hiç değilse bir ağız oğlunuza söyleyip geçmeye söz verin bakalım, — dedi.

— İyi. Söz de vereyim, ama sen nişanlamadan dur.

— Nişanlamam, ama oğlunuza nişanladık diye duyururuz... Tamam mı?

— Makul.

Bu oturuştan sonra Özbek Ayım pek canlandı ve ertesi gün Alim Pençyüzbaşı'nın evine doğru yine araba koşturdu. Bu ikinci dünürcülükte sanki dünürler gibi karşılandı. Alim Pençyüzbaşılar Yusufbek Hacı'ya dünür olacağız diye pek telaşlanmış, hürmeti ikramı haddinden aşırmışlardı. Yiyen ağız utanır kabilinden Özbek Ayım da muameleyi dünürce yaptı; hatta: «Bey babanız ile ben sözü bir yere koyduk. Yalnız iş Otabek'in gelmesine kaldı» deyiverdi. Akşam eve dönüp bu söylediği sözü anlatınca Hacı dudağını ısırıp kaldı ve: «Sana hiç akıl yetmeyecekmiş demek» dedi.

Bir ay kadar geciktikten sonra Otabek döndü geldi ve bu gelişinin vicdan azabı ve istemediği bir teklifi duymak için değil, belki kabul etmek için olduğunu sezdi. O bu sözü annesinin önceki ekşi sözlerinin ve küslüklerinin bittiğinden, yerine tatlı sözler, yumuşak muameleler gelip «Esen sağ geldin mi, yavrum»larından sezmişti. Böyle olmadık bir teklifi duymamak için kendini kenara çekip babasına, özellikle annesine rastlamaktan kaçıp dolaşmaya mecbur oldu. İki arada bu kaçış kovalama işi uzun sürmedi; bir gün misafirhanede baba oğul konuşup otururken üstlerine Özbek Ayım gelip girdi ve oturmadan Hacı'ya işaret etti. Bu işaretleşmeyi Otabek fark etmemişse de o sözün tam bu mecliste açılacağına gözü kesip çıkıp gitmenin çaresini bulamadı. Özbek Ayım girdikten sonra Yusufbek Hacı bir süre düşünüp kaldı. Özbek Ayım ayaklarını yere vura vura kocasına bakıp duruyordu. Epey sözsüz oturduktan sonra Hacı yumuşakça söz açtı.

— Oğlum, sen duydun mu bilmem; neyse, biz senin adına bir iş yapıverdik...

Otabek elbette onların «yapıverdiği ya da yapmak istediği işleri» biliyordu. Öyle olsa da bilmezlikten geldi:

— Akıllı kişilerin oğulları adına yaptıkları işler elbette uygunsuz olmaz, — dedi.

Hacı oğlunun bu cevabından yere baktı ve nasıl devam edeceğini bilemeyip kaldı. Alay karışık karısına bakıverdi. Yine araya sessizlik girdi. Bu sessizliğin manasını Özbek Ayım anlayamamıştı. Biraz bakıp oturduktan sonra yüreği kaynamış gibi oldu:

— Biz senin için Alim Pençyüzbaşı'nın kızını nişanlayıverdik... Şimdi seninle düğün danışmasını yapmak istiyorduk...

Otabek annesine bir ağız söz söylemeden manalı manalı babasına baktı. Hacı utanır gibi «öyle» deyiverdi.

— Sizi gücendirerek de olsa bir kez evlenmiştim ya? Şimdi...

— Sen evlendin diye biz gücenir miydik? — dedi gülerek Hacı.

— Gücenmediyseniz...

Hacı düzgünce oturdu:

— Bu gücenmekten değil, ihtiyaçtan, oğlum.

— Ne ihtiyacı?

— Hasanali'nin sözüne bakılırsa kayınbaban kızını Taşkent'e göndermezmiş. Oğul büyütüp koca adam eden ananın ise önüne gelin koyası geliyor...

Otabek annesine baktı:

— Bugüne kadar gelinsiz de yaşayıp geldiniz, bundan sonra da onsuz durmak olurdu ya, — dedi.

Özbek Ayım Margilanlı tarafından büyülenmiş oğluna karşı kızıştı. Bir yıldan beri içine biriktirip geldiği kinini döküverdi:

— Ben seni bu ümitle besleyip büyütmemiştim... Sen bizim soyumuzu yüceltecek yerde yere vurup kirlettin. Biz senin Margilan andısına bu kadar tutkun düşeceğini düşünmemiştik, edepsiz... Sana kalırsa bu Margilanlıyı karından sayıp gidiverirmişsin demek, utanmaz!..

Otabek de kızıştı:

— Karım değilse ne, sonunda?!

— Kaşlı gözlü bir andı!

— Andı dediğiniz ne ki?

Yusufbek Hacı oğlunu yatıştıracağı yerde «cevap ver» der gibi gülümseyerek karısına baktı. Özbek Ayım «andı»nın manasını bildirip andıların büyüsünü reddetmek için biraz kekeleyip zorlandı:

— Andı... andı... kendisi Hıtay mı, ne bela... kendisi Kalmuk'tan türemiş olur... Anlamadıysan, Çingenelerin bir takımı...

Bu cevaba Yusufbek Hacı kahkahayla gülmekten kendini tutamadığı gibi Otabek de gülüverdi. Karısının tırnak altından kir arayıp davasını ispat için mırıldanmasından fazlasıyla gülüp keyiflenen Yusufbek Hacı gözüne gelen yaşları silerken ciddiyetle oğluna dedi:

— Oğlum, sen annenin sözüne kızma. O her ne derse yalnızca Margilan'dan evlenmene karşı olduğundan söylüyor. Ama bana sorarsan, Margilan'daki ne dünürümüzü ne gelinimizi hiçbir şekilde küçümseyemem; belki bize dünür olmaya en uygun kişilerdi, aferin oğlum, derim. Senin huzur bulman, gelişip serpilmen için sevinmeyen anne baba sağlam sayılmaz. Sen buna iyice inan. Ama bizim şimdiki bazı görüşlerimiz sana uygun gelmiyorsa buna hakkın da var; ama öte yandan bizi de haksız bırakma. Oğlum, bizim senden başka ümit nişanımız, hayat sevincimiz yok. Dünyada görüp geçeceğimiz bütün arzumuz hevesimiz yalnız sana bakıp kalmış. Biz Allah Teâlâ'ya binlerce şükürler ederiz ki sen başkalarının evladı gibi akıllı fikirli oldun; insanlar gibi seninle övünemesek de senin yüzünden mahcup olmayacağımıza inandık. Özellikle annenin senin sayende yaşayacağı ümitleri gittikçe arttı. Bugün annen senin önüne diz çöküp, annenin gönlü için ben de araya girip senden istiyoruz: sen kendi isteğin yolunda evlendiysen, eşin sana mübarek olsun. Akıllılık iddiasında dolaşan anne babanın dileği elbette bundan başka olmaz. Bununla birlikte senin varlığının sebebi olan bir kişi kendi hayatı içinde evladı aracılığıyla bir arzu heves yaşamak istiyor... Onun bu arzusuna hak verir misin, vermez misin, yine irade sende...

Hacı'nın bu sözü Özbek Ayım'ın ne kadar hoşuna gittiyse Otabek'i o kadar yere baktırmıştı. Hacı kendinden fazla söylediği bu sözlerini şu sözle bitirdi:

— Bilen bulup söyler, bilmeyen kapıp, dedikleri gibi annenin söylemek istediği söz yalnızca buydu. Demincek sözleri ise kendi hakkını koruma yolunda yalnızca şamatasıydı; benden çok annenin huyunu sen kendin iyi bilirsin...

Otabek hâlâ sessizlikte, Özbek Ayım ise başıyla «öyle» işareti veriyordu. Yusufbek Hacı yukarıda geçen sözleri kuru ve temelsiz söylememiş, belki bu yaşayışın rüknünü ve temelini bir derece söyleyip geçmiş; Otabek ise bunu bu muhitin bir oğlu olarak dinlemişti. Doğrusu da o babası tarafından söylenen bu kanuna karşı çıkmak için gerekli olan kuvvete sahip değil; demek ki güçsüzlüğün sonucu sessizlikti. O bir yandan böyle arzu heves için evlat büyüten anne babayı mükâfatlandırmak ve babasının dediği mahcup etmeyen oğullardan olmak istese de, öte yandan kendisini esir eden ela gözler ona nefretle bakıyor gibi oluyor, sanki vefasız, sözsüz diye bağırıyorlardı. Doğrusu da onu anne baba mükâfatına karşı ayaklandırmak isteyen şey o gözlerdi; ama onun bu isyan benzeri hareketinden başka unsurlar arayıp çıkarmak yersiz düşerdi. Anne babanın arzusunu yerine getirmekten, bir saniye bile gözünün önünden hayali gitmeyen o ilahi sevgiye hiçbir eksiklik gelmeyeceğine inansa da şimdi onun yüreğini başka bir gerçek tırmalamaya başlamış ve vicdanını yalnızca bu mesele sarmıştı. Otabek'e göre en nazik sayılan bu mesele, karşısında cevap bekleyip oturanları sonunda bıktırdı.

— Bizi bekletme, oğlum.

Otabek yenik bir bakışla bu sözü söyleyen babasına baktı ve yalvaran bir ahenkle cevap verdi:

— Ben sizlerin arzularınızı yerine getirmeye, eğer sevinciniz bununla olacaksa, her zaman hazırım. Ama bir zavallıya göre göre, bile bile zulüm de ihanet...

Hacı oğlunun maksadını hemen anlayamadı ve sordu:

— Kime, karına mı?

— Hayır, sizin alacağınız gelininize. Oğlunuzun vücuduyla arzunuzu gidermek kolay olsa da gelininizin karşısında beni cansız bir heykel yerinde tasavvur edin.

Yusufbek Hacı birden karısına baktı. Özbek Ayım ise alacağı geline güveni yüksek olduğundan düşünüp taşınıp durmadı:

— Olsun yavrum; şu tarafı şimdi sen düşünme, — dedi.

Otabek bir ağız söz söylemeden sustu. Yusufbek Hacı ise oğlunun sözünün doğruluğuna, sonradan yüz gösterecek tatsız işlere aklı erse de bir düşünceyle geleceğin karanlık işlerini şimdi pek düşünüp bakmadı:

— Çok doğru söylüyorsun, oğlum; ama annenin bir düşüncesizliğine baştan ben dudağımı ısırıp kalmıştım. Şimdi de bu hâlde kalmaya mecburum, — dedi ve: — Biz şimdi çekincenin kuluyuz; ben değil, annen birini inandırıvermiş; bizim aileden sözsüzlük çıkması bana uygun görünmüyor.

Otabek anne babanın arzusuna kendi deyişiyle cansız heykel olarak rıza verdi. Ama kendi rızasının şartı olarak düğünden önce Margilan'a gidip gelmeyi ve bir derece onlara söyleyip geçmeyi, ondan sonra düğün başlatmayı ahdetti. İşin kolay gitmesine sevinen ana Otabek'in bu şartına ağzını açmadan razı oldu ve arzulu düğünü çabucak başlatmak için oğlunu Margilan'a gitmeye sıkıştırmaya başladı.$kitap$, 1011) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 25, $kitap$25. Unutmaz mısınız?..$kitap$, $kitap$Onun bu seferki Margilan yoluna koyuluşu fazlasıyla bir ağırlıkla, bir tereddütle sarılmıştı. Kumuşbibi için dünyaya sığmayan bir sevincin, gören gözlerine inanamayacağı bir bahtın bu kez kaldırılamayacak bir keder, dayanılamayacak bir hasret olup gideceğini o iyi anlıyordu. Her Margilan'a gidişinde götürdüğü zarif hediyeleri bu kez pek zehirli, fazlasıyla acı bir hediyeye dönüşmüş; Kumuşbibi bu soğuk kuma hediyesini görünce belki... neler olur ve ne hâllere düşerdi. Bu korkunç hediyeyi belki onun anne babası da kabul etmezler: biricik tek kızları için böyle bir sözün yakışmadığını söyleyip «Hediyen de gerekmez, kendin de» cevabıyla yüzüne de çarparlar. İşte onun bu seferki ağır davranışına ve yola koyuluşuna bunlar sebepti. Bu acıya arzu sahiplerinin sıkıştırmaları sonunda galip geldi. Yani çaresiz bu tutarsız hediyeyi yüklenip yola düşmeye mecbur oldu.

Atın başını kendi iradesine bırakmış, eskisi gibi yürek çarpıntıları içinde atı hızlı yürümeye sıkıştırmadan suya düşmüş ekmek gibi ıslanıp gevşemiş, yüz türlü soğuk, kötü hayallerin elinde ezilip dünyada var mı yok mu olduğunu da anlamadan gidip duruyor.

Şimdi bahar günleri: tepeler, dağlar, dereler; mavi kırmızı, ak kara, sarı yeşil, pembe benekli ve daha birçok renkli çiçeklerle üstlerini süsleyip kış boyunca donup güçbela kavuşan âşıklarına yeni hayat, yeni ümit veriyorlar. Kış boyunca hangi kuytu köşelerin altında büzülüp çıkan kuş soyları: serçeler, baştankaralar, toygarlar, sığırcıklar ve daha birçok kuş türü kendi sürüleriyle cıvıl cıvıl, şakır şakır ötüp gülüyorlar; yeryüzünü kaplayan çiçek halılarının üstünü öpüp yalıyorlar, yatıp gagalıyorlar, sıçrayıp uçuyorlar... uzaklardan guguk kuşu da varlığını bildiriyor: «guguk, guguk». Uçsuz bucaksız tepelerin sonsuz, pırıl pırıl, görmeye doyulmaz yeşil halıları ve onların burunlara zorla koklattığı şifalı kokular, hoş rayihalar her ne kadar işten çıkmak üzere olan bir canlıyı az da olsa kendine getirebilirler. Aynı şekilde bu çiçek tepeleri kendi bağrında süzülüp giden Otabek'i de kendine çekmeden bırakmıyor.

Onun fikri o karanlıklar içinde yüzse de gözü çiçeklerin ve yeşilliklerin seyrinde, burnu kokuların koklanmasında, kulağı kuşların nağmesinde oluyor. Ne olursa olsun çevresindeki bahar süslerini gözden geçirerek gidiyor. Gide gide fikri de bu manzaralardan pay almaya başlıyor.

— İşte orada bir kırlangıç, dosdoğru ok gibi atılıp gidiyor, uçtuğu yolda cıvıl cıvıl ötüveriyor da. Kırlangıcın derdi yok, sevdiğinin yanına daha çabuk varmak için acele ediyordur: ötüşü de sevdiğini görme sevinci içindir... Bahtiyar kırlangıç: aldığı hediye de korkunç değildir, anne babasının da arzu hevesleri yoktur. Onların yaşayış kanunları pek kolay, ikişer ikişer, seven sevdiğini alıyor da dağlarda, yerlerde, göklerde uçup dolaşıveriyorlar. Ben de bu kırlangıç gibi ona doğru atılıp, cıvıl cıvıl ötüp uçardım.

Onun kırlangıç kanadı anne baba mükâfatıyla kırılmış. Ona uçmaya izin vermiyorlar. Ama hayvan onun kırık kanadına bakmadan kendi eski adımlarıyla tepeler, dağlar aşıp sular geçiyor; yedi sekiz kez gidip geldiği tanıdık şehre can atıp duruyor. Bu aşışlar, bu geçişler başka zamanlarda Otabek'e huzur ve heyecan bağışlamışsa da bu kez onu tiksindiriyor; gitmeden geri dönme fikri ikide bir gönlüne geliyor.

Uzakta çift sürüp dolaşan bir delikanlının türküsü duyuluyor: «İki yari ayıran şu feleğin gerdişi!» Ruhlu, güçlü bir göğüsten çıkan bu türkü çevreyi zangır zangır titretmiş gibi Otabek'e de başka bir etki yapıyor. Sanki bu çiftçi onun geleceğini anlatıyor gibi oluyor. Bu beyit çiftçinin ağzından yine tekrarlanıp yine çevreyi çınlatıyor. Şimdi Otabek'in gönlünden bir söz geçip gidiyor: «İki yari ayıran şu feleğin gerdişi değil, anne babanın arzusu!» Kendi sırlı manasıyla Otabek'in geleceğini önüne getiren bu beyit sonunda onu ağlatıyor. Gözyaşları yüzünden eyerinin kaşına ve atının yelesine damlamaya başlıyor...

Margilan'a dört konakta girerdi, bu kez altıncı konakta vardı. Çevreden ikindi ezanı duyulduğu sırada attan indi. Atını Kutidar'ın dehlizine yederken nedense yüreği oynayıverdi. Bu kez âdetinden on gün kadar geciktiği için «belki bekleyip oturuyordur» diye düşünüp bu yürek çarpıntısı daha da arttı ve dehlizden misafirhane avlusuna çıkınca istemeden atının boynuna yaslanıp durmaya mecbur oldu. Gerçekten de o eyvanın önünde bekleyip oturuyordu. Hayaller içinde Otabek'in gelip girdiğini fark etmedi bile. Sonunda kara ahu gözlerini doldurup buna doğru çevirince yerinden kalktı da iç avluya dönüp gidiverdi. Bu dönüşün manasını Otabek çoktan anlamıştı; bu, kendisinin gecikip onu bekletmesi yüzündendi... Gecikme için bu kadar küsen bu güzelin kuma için ne hâle düşeceği belliydi. Otabek tamamen bir şaşkınlık içinde kaldı. Atını ahıra bağlayıp hediyelerle doldurup getirdiği ipek heybeyi yüklenip içeri girdi. Sevgili güveyi dehlizde gören Oftob Ayım yaptığı işi bir kenara atıp Otabek'in yanına koştu; canını bin kez kurban edip görüştükten sonra gecikmesi yüzünden ne kadar endişeler çektiğini ve ne rüyalar gördüğünü dudağı dudağına değmeden anlatmaya koyuldu. Bir yerlerde dolaşan Toybeke de koşup gelerek hâl hatır sormaya utansa da «yakışıklı delikanlı»nın elindeki heybeyi aldı.

Oftob Ayım koşa koşa kat kat minderler serip güveyi oturmaya davet etti ve karşılamayı her seferkinden de aşırıverdi. Ama Otabek bu karşılanmalara pek güvensizce bakıyor, bugün olmasa yarın «anne baba arzusu» yüzünden bu ikramların birden değişeceğine iman getirip ne şekilde oturduğunu bile fark etmiyordu. Oftob Ayım'ın bir hayli iyi dileklerle yaptığı duasına da güvensizce el kaldırdı ve uğursuz «arzu»nun böyle iyi duaları altüst edeceğini düşündü. Fatihadan sonra Oftob Ayım tabağı küpe, küpü tabağa vurarak güveye ayran çıkardı ve Otabek'in içmemesine de bırakmayıp «için, yol tozunu alır» diye sıkıştırmaya başladı. Sonra Toybeke'ye çay kaynatmasını emredip kendisi güveyiyle hâl hatır sordu:

— Babanız, anneniz sağ salim mi?

— Şükür, size selam söylediler.

— Hasanali babam sağ mı, niye sizinle gelmedi?

— Şükür, sağ; bazı işleri olduğundan gelemedi, — bu cevabı verir vermez gönlünden geçti: «Niye yalan söylüyorsun, Hasanali düğün hazırlıklarıyla meşgul değil mi...»

Otabek'in girip oturmasının üzerinden birkaç dakika geçmiş olsa da Kumuş hâlâ odadan çıkmadı da küslüğünü sıkıca tutup oturuverdi. Oftob Ayım güveyinin yüzünde görülen dalgınlığı Kumuş'un odadan çıkmamasına yorup kızını çağırdı:

— Kumuş! Nişanlın geldiler ya, çıkıp hâl hatır sormayı da bilmiyorsun!

Oftob Ayım'ın bu şekilde çağırması üç dört kez tekrarlansa da Kumuş duymamazlıktan gelip önemsiz şeylerle uğraşıyormuş gibi yapıp çıkmadı. Otabek'in yüzündeki dalgınlığa dikkat ettikçe Oftob Ayım'ın demincek şüphesi büyüdü; güveyinin gözünü oyalayıp kızının yanına girdi ve fısıldayarak Kumuş'u azarlamaya başladı: «Aklını mı yedin kızım, kocan senin için Taşkent denen şehirden gelsin de sen kim geldi diye karşısına çıkmayasın. Kalk, çıkıp hâl hatır sor; küsüp gidiverirse ne yaparsın?» Oftob Ayım'ın bu son sözü gerçekten de Kumuş'u düşündürdü: «...Gidiverirse ne yaparım?» cümlesini gönlünden geçirdi de annesinden önce, güya eyvan rafından bir şey alacakmış gibi yapıp kendisine bakıp duran Otabek'e yan gözle usulca bir gülümseyerek baktı ve raftaki gereksiz bir kâseyi alıp yine odaya girip gitti.

Özbek Ayım'ın büyücü cadı diye beddua etmesi de hikmetsiz bir söz değilmiş. Kumuşbibi'nin bu gülerek bakışı Otabek'te acayip bir inkılap yapmıştı. Ondaki bu anlık değişiklik pek tuhaf ve hiç inanılmazdı. O bu yan gözle bir gülümseyerek bakışın etkisiyle üstünde dağ gibi çöküp yatan «arzu»yu devirip atmış ve kuş gibi hafiflemişti. Onun bu anlık değişikliği şundan ibaretti: «Onların arzu ve rızaları, bu rıza sayesinde bulunacak sevap, memleketin aşağı yukarı sözleri — hepsi de Kumuş'un yalnızca bu tek gülerek bakışının önünden geçip gitsin!» Bu anlık değişiklikten sonra tereddütsüz şu kararı gönlünden geçirdi: «Onların arzularını bunlara söylemem de Taşkentlerine de gitmem». Ondaki bu değişiklik anlık olduğu kadar pek ciddi de idi. Gönlüne kaç günden beri boylu boyunca uzanıp yatan bu düğüm «bir gülerek bakış» büyüsüyle çözülmüş ve Margilan'da daimî kalış için bağlanmıştı... Bu değişiklikten sonra anadan yeni doğmuş gibi hafifledi; sanki bundan sonra kendisinin olmuş gibi güvenli ve sakin gözlerle odaya baktı. O sırada odanın içindeki zalim peri kendi büyülü gözleriyle Otabek'e yine gülerek bakıyordu da sanki bu gülüşle kendi büyüsünün ne derecelerde güçlü olduğunu anlatıp övünüyordu.

Aradan on beş gün kadar zaman geçti. Kumuş'un tekrar tekrar sormasına:

— Gerçekten gerçekten: bundan sonra Taşkent'e gitmem, — cevabını veriyordu. Kumuş bu söze şaşırıyor, doğrusu, seviniyordu.

Margilan'a gelişinin yirminci günü. Otabek demin bir yerlere çıkıp gitmişti. Kutidar âdetine aykırı olarak çarşıdan gündüz saat üç sularında dönüp geldi de Otabek'i sordu; yokluğunu öğrendikten sonra karısını misafirhaneye götürdü.

— Hayırdır? — diye soran Oftob Ayım'a sevinci de kederi de belli olmayan bir tavırla cevap verdi:

— Hayır.

Misafirhanede karı koca yan yana oturdular. Oftob Ayım bu başı sonu belirsiz işten patlayacak dereceye gelmişti.

— Otabek'ten hiçbir söz duydun mu? — diye sordu Kutidar.

— Ne söz duyayım, her zaman konuşur, elbette ben duyarım.

— Taşkent hakkında hiç söz söylemiyor mu?

— Taşkent'e bir şey mi olmuş?

— Taşkent'e hiçbir şey olmamış, — diye gülümsedi Kutidar. — Benim maksadım başka konularda. Kızından da hiç söz duymadın mı?

— Hiç söz... Ha, sahi dün, kocasının bundan sonra Taşkent'e gitmeyeceğini söyler gibi olmuştu.

Kutidar bir şeyi anlamış gibi gözlerini oynatıverdi ve sordu:

— Artık Taşkent'e gitmezmiş mi?

— Bilmiyorum; doğru mu, doğru değil mi, her neyse kızınızdan duyar gibi olmuştum. Ne o, anne babasıyla kavga edip mi gelmiş?

— Hayır, — dedi Kutidar ve cebinden bir şey çıkarırken söyledi, — ben bugün Taşkent'ten tuhaf bir mektup aldım.

— Kimden?

— Dünüründen, — dedi Kutidar ve mektubu açarken, — bunu sana okumak istiyorum, — dedi.

— Sonunda nedir mesele? — diye sordu Oftob Ayım.

— Dinlersen öğrenirsin.

«Dünürümüz Mirzakerim Kutidar'a ve dünür hanımımıza ulaşıp malum olsun ki, biz burada sağ salimiz ve o taraftaki siz hürmetli ve izzetlilerin sıhhatlerini âlemlerin Rabbinden beş vakit namaz önünde sorup durmaktayız. Bundan sonra gizli kalmasın ki, güvey oğlunuz hizmetlerinize gönderilmişti. İnşallah salimen varmış olsa gerek. Ama siz hürmetlilere malumdur ki, bizim şu Otabek'ten başka evladımız olmayıp dünyada kendimizden sonra bırakacağımız tek yadigârımız ve göz diktiğimiz arzu hevesimiz, ümit hedefimiz yalnız şu Otabek'tir. Muhterem siz kardeşimizin şu biricik oğlumuzu evlatlığa kabul edip de bizim gelin kızımızı Taşkent'e göndermemeleri, bizim zatıâlinize olan minnettarlığımızı ve yine oğlumuza olan merhametlerini biraz tamamlayamadı. Ama acizleri bu husustaki kabahati tamamen sizin üstünüze yükleyemeyiz; zira bizim başımızda olan «tek yadigârlık» sevdası sizin de başınızda vardır. Nitekim Otabek'in ömrünün çoğu Margilan'da geçip bizleri de sizin düşündüğünüz ağırlığa sokmaktadır. Aziz kardeşim, siz benim bu sözlerimden darılmayasınız; zira fakiriniz bu sözleri bir yol gelişi yüzünden yazıp geçtik. Dünya arzu heves evidir derler. Yukarıda beyan edildiği gibi ve kendilerinin bildikleri gibi, bilhassa dünür hanımınızın dünyaya gelip beklediği şey bu tek oğlunun arzu hevesidir. Zatıâliniz bu işe hak verirler mi, vermezler mi; ama azizlerin iznini almadan Otabek'i Taşkent'ten de evlendirmek isteyip bu manada bazı hareketler yapıvermiştik. Ama bizim bu fikrimize oğlunuz karşı çıkıp her ne kadar reddetse de sonunda annesinin sözünü yerde bırakmamak için kabul etmişti. Ama bu husustaki siz zatıâlinizin izinlerinden sonra cevap vermek isteyip hizmetlerinize gitmişti. Siz hürmetliler bu manayı sevap bulur musunuz bulmaz mısınız, bu cihet yine merhametinize bağlıdır. Bu mektubu yazmaktan kastımız şudur ki, Otabek'in o ikinci evliliğe hiç rızası olmayıp ve yine sizlere söylemeden o tarafta bizleri mahcup ediverir mi diye düşündük. Kerim kardeşim, siz dünya görmüş bir kişisiniz; annesinin bu talebini iyice düşünüp görünüz. Bu husustaki fikri oğlunuza bakarak da, fakirimizce, sizde olduğu için elbette razı etmeye gayret ve çaba gösterirsiniz diye inanıyoruz. Otabek'in ikinci evliliği hakkında gelin kızımıza bildirilmezse iyi olurdu. Bizim sevinçlerimiz yolunda Otabek ile birlikte Taşkent'e inip kendi ellerinizle düğünümüzü yapacağınıza inanarak Yusufbek Hacı ve dünür hanımınız. Hicrî 1265 yılının sevr ayının 17'sinde yazıldı».

Kutidar mektubu okuyup bitirdi de karısına baktı. Oftob Ayım'a bu mektup buzlu suya daldırılma etkisi yapmış, oturduğu yerde donup kaskatı kesilmişti. Babalara böyle sözler o kadar kötü etki yapmasa da kadınlara nasıl tesir edeceği bellidir. Oftob Ayım'a sanki kızının bir kusuru yüzünden bu işe mecbur olunmuş gibi, Kumuş ise artık kocasına sevimsiz, işe yaramaz hâle gelip köşeye tıkılmış bir paçavra gibi görünmeye başlamıştı. Mektubu duyan kulakları yanlış duymuş gibi oluyordu.

— Bir daha okuyuverin bakayım...

Kutidar karısının sözüne güldü:

— Tekrar okumanın faydası yok, mektubun maksadı senin anladığın gibi, — dedi.

Oftob Ayım başı ezilmiş yılan gibi kıvrandı:

— Kızımın üstüne kuma mı?!

Kutidar kafese yeni konmuş kuş gibi çırpınmaya başlayan karısını yatıştırmak istedi:

— Fazla çırpınma, önce gerçeği anla bakalım...

— Gerçeği ne?

— Bunda bir mesele var.

— Ne mesele var?

— Eğer bu işte güveyinin de izi sezilmiş olsaydı, sen değil ben de bu söze dayanmaz ve kızımın üstüne düşen bu ağır meseleyi sükûnetle karşılamazdım. Ama bunda güveyinin katılımı görülmeyince benim nefesim kesildi. Demin onun kızına: «Bundan sonra Taşkent'e gitmem» dediğini anlatmıştın ya?

— Yalan mı, doğru mu, — dedi Oftob Ayım isteksizce, — duyar gibi olmuştum.

— Duyar gibi olsan da bu söz doğrudur, — dedi Kutidar, — çünkü dersen, mektubun muhtevasından da anlaşılıyor ki bu ikinci evliliğe Otabek tamamen karşı olup yalnız bu iş dünürlerinin işidir. Bu yüzden güveyinin evlenmesini kızının üstüne gerçek manasıyla kuma diye görmek olmaz.

Oftob Ayım'ın beklemediği yerde Kutidar tamamen Otabek'i ikinci kez evlendirme tarafını tutarak konuşuyor ve ölünün üstüne çıkıp tekmeliyordu.

— Eğer Otabek bu ikinci evliliğe razı olsaydı, önce izin almak için Margilan'a gelip dolaşmazdı...

— Durun bakalım, — dedi Oftob Ayım, — kendinize göre ne söylüyorsunuz?

— Bu ikinci evlilikte Otabek'in rızasızlığını.

— Güveyinizin rızası yoksa Allah hayrını versin, vesselam.

— Mesele onda değil ki, — dedi gülerek Kutidar.

— Neyde? — dedi kızışarak Oftob Ayım. — Kızınızın üstüne kuma belasını kendi elinizle yüklemek istiyorsunuz galiba!

Kutidar soğukça gülüverdi:

— Anlamıyorsun, hanım.

— Her şeyi anlıyorum.

— Anladıysan bu mektuba ne cevap vereceğiz?

— Bize uygun değil, deyin.

— Uygun değil demekle iş bitmez, bir delil göstermek gerekir.

— Bulursunuz ya delili.

Kutidar tamamen kaftanı ters giymiş karısına bakıp başını kaşıdı:

— Mektupta ikinci kez evlendirmenin sebebi olarak kızımızı Taşkent'e göndermediğimiz gösteriliyor, — dedi Kutidar. — Senin dediğin gibi güveyin Taşkent'ten ikinci kez evlenmesin de Kumuş'u dünürlerinin yanına kalıcı olarak gönderelim, olur mu?

— Niye ben biricik kızımı Taşkent'e göndereyim, — dedi gözlerini dönerek, — biz kızımızı verirken Margilan dışına götürmemek sözüyle verdik.

— Bu sözün doğru ya, — dedi Kutidar, — ben de Kumuş'u Taşkent'e göndermeye karşıyım. Mesele burada: biz Otabek'ten bu sözü aldığımız sırada «Anne babandan vazgeçeceksin, ikinci kez evlenmeyeceksin» sözünü de almış mıydık?

— Böyle bir söz vermiş olsun olmasın, — dedi soluyarak, — sevip aldıktan sonra ikinci evlilik sözünü ağzına da almasın.

— Kim söyledi sana, ağzına aldı diye?

— Kimse söylemediyse de siz araya girmeyin diyorum, kendi ayağınıza kendiniz balta vurmayın diyorum.

— İğneyi kendine batır, acımazsa çuvaldızı başkasına, diye bir söz var, — dedi ciddi bir tavırla, — benden de sen daha iyi anlıyorsun ki eğer bizim rızamız olmazsa Otabek asla ikinci kez evlenmez. Mesela biz ikimiz dünürlerin yerinde olsak da biricik oğlumuz başka bir şehirde, bizim tanımadığımız bir kızla evleniverse — düşünüp bak, dayanabilir miydik? Oğlumuz razı olmasa da kendi şehrimizden ikinci kez evlendirmeye girişmez miydik? Bu dileğimize karşı çıkıp oğlumuzu kendi şehrinde ve kendi evinde alıkoyan dünürlerimize lanet okuyup ölüm dilemez miydik?

Bu söz Oftob Ayım'ı biraz düşündürdü. Ama hâlâ inadını bırakmamıştı.

— Şimdi ne yapmak istiyorsunuz?

— Ne yapacağım, — dedi Kutidar; artık bütün iradeyi kendi eline almıştı, — Otabek razı olmasa da razı edip kendim birlikte Taşkent'e inerim...

— Kızınız zavallıya...

— Kızıma bir şey yok. Hâlâ izzeti, hürmeti kendi elinde.

— Kuruyup gitsin şu dünyanın işleri!

— Kızını Taşkent'e göndermeye razı olmuyorsan.

Oftob Ayım cevap vermek yerine hıçkıra hıçkıra ağladı.

Kayınpeder, kayınvalide, güvey... Bu üç köşeli oturuştan Otabek'in gönlünde kaç türlü şüphe doğuyordu. Bu âdet dışı çağrı neden misafirhanede oldu? Neden Kumuş bu oturuşa çağrılmadı? Kayınvalidesi neden ona dikkatle bakıyor? Kutidar tarafından bu arada onun beklemediği bir soru da atılıverdi.

— Otabek, utanmadan, çekinmeden cevap veriniz; bu kez Taşkent'ten çıkışınızdaki asıl maksadınız neydi?

Otabek tarafından beklenmeyen bu soru onu telaşlandırdı ve ne cevap vereceğini bilemedi.

— Şey... sizleri görmek için.

— Doğrusunu söyleyin, bey, — Kutidar bu sözü yarı ciddi gülerek söyledi. Çünkü Otabek'i bu şekilde bazı yönlerden rahatlatmak ve ona bu konuda cesaret vermek istiyordu.

— Söyledim ya.

— Doğru söylemediniz...

Otabek telaşlı bir hâldeydi:

— Taşkent'ten çıkışımdaki maksadı söylemek size bir huzursuzluk verdiği gibi kendime de ağır... O konuda kesin bir karara vardığım için size anlatıp durmak da faydasız, — dedi.

Oftob Ayım kocasına bakıverdi; Kutidar yumuşacık bir sesle sordu:

— Söylemek ağır mı?

— Yalnız bana değil, hepimize ağır...

— Peki, eğer biz rıza versek?

Kocasının bu cesaretine karşı Oftob Ayım'ın yüzünde rızasızlık belirtisi çıktı. Otabek ise ürperip uykudan uyanmış gibi oldu ve tereddütle sordu:

— Siz neye rıza veriyorsunuz?

— Bu kez Taşkent'ten ne maksatla çıktıysanız — ona.

Otabek mahcubiyetle terledi:

— Taşkent'ten ne maksatla geldiğimi biliyor musunuz?

— Biliyoruz, — diye güldü Kutidar.

— Sizi böyle bir işe rıza vermeye kim ve ne mecbur ediyor?

— Kimse mecbur etmiyor, — dedi gülerek Kutidar, — mecbur eden şey: böyle günler için oğul büyüten anne babanın rızalarıdır yalnızca; belki sizi de bu söz mecbur eder.

— Babamla annemin rızaları için bundan başka sebep kalmadığına ne diyeceğimi de bilmiyorum. Gerçi Taşkent'teyken bu rıza yoluna bel bağlamış olsam da şimdi bu bel bağlamanın tamamen yersiz olduğunu anladım...

Oftob Ayım az kaldı «doğru!» diye bağıracaktı. Ama Kutidar karısına kaşlarını çatarak baktı.

— Kısa düşünüyorsunuz, Otabek, — dedi, — babanız bize başvurmasaydı biz bu işte tarafsız kalsak olurdu. Şu hâlde biz de sizin sözünüze katılırsak siz değil, kötü adlı olan biz oluruz.

— Onu düşünmeyin.

— Niye düşünmeyelim?

— Bütün kabahati benim üstüme yükleyip cevap yazın.

Kutidar güldü ve sordu:

— Taşkent'teyken babanızın teklifini kabul etmiş miydiniz?

— Kabul etmiştim.

— Bizim iznimizi almak için Margilan'a da gelmiştiniz, öyle mi?

— Öyle...

— Aferin; Margilan'a gelip bu sözden caydınız, değil mi?

— Caydım...

— Şimdi Taşkent'e Margilan'dan cayıp mı gideceksiniz?

— ...

— İşte gördünüz mü, bu işte yalnız biz kötü adlı oluruz. Kendi bu hatanız yüzünden de bu sözü kabul etmeye mecbursunuz.

Otabek ne diyeceğinde aciz kaldı, kendi çocukça hareketinden ürperdi ve mahcubiyet içinde sordu:

— Babam size ne zaman mektup yazmıştı?

— Dün aldım. Demek razı oldunuz?

— Ben bu söze adamakıllı düşünmeden cevap veremem.

— Ne kadar düşünseniz de cevabınız tek olmalı; yani rıza.

Kutidar'ın bu sözü pek kesindi. Bu kesinliği anlayan, gönlünden çıkarmak üzere olduğu bu meseleyi ciddi ciddi düşünmeye mecburdu. Ne olursa olsun gönlünün bir köşesini kirletip yatan bu «anne baba arzusu» bir yönden bakılınca pek kolay aşılmıştı. Ama öbür yönden meselenin çözülmemiş yerleri de vardı.

— İyi, — dedi, — ben sizin teklifinize razı olayım; ama razı olmanın ve rızanın gerekliliği kızınızda değil mi?

O vakte kadar boynu bükük oturan Oftob Ayım birden kocasına baktı, sonra sınırsız bir şefkat nazarıyla Otabek'e baktı.

— Siz kızımızın gönlünü düşünüp durmayın, bey, — dedi Kutidar, — bu işin en iyisi ona bildirmemektir; sonra kendisi alışır gider, bu taraflardan endişe gerekmez.

— Hayır, — dedi bey, — ben bu işe farz edelim razı olsam da kızınızdan gizlemem.

— Niye?

— Çünkü onun rızasını almadan bu işe ayak basmam mümkün değil.

— Ya razı olmazsa?

— Razı olmazsa ben de razı olmamaya mecburum.

Bu kesip atan sözden Kutidar düşünüp kaldı. Oftob Ayım ise kızının kadrini bu kadar arşlara kadar yükselten delikanlıya karşı kendinde sınırsız bir muhabbet, uçsuz bucaksız bir hürmet hissediyor ve nedense ağlayası ve güveyinin yüzünden öpesi geliyordu.

— Peki, — dedi Kutidar, — onun rızasını kendiniz mi almak istersiniz?

— Hayır, çünkü kızınız için hakaret olan bu sözü söylemek benim elimden gelecek iş değil, — dedi. Karı koca birbirlerine bakıverdiler. Son sözü söyleyip bitirince Otabek'in gözlerine yaş gelmişti. Kendi hâlinden utandı galiba, onların yanından kalkıp dışarı çıktı. O çıktıktan sonra karı koca yine yarım saat kadar kavga edip oturdular.

Yatsı namazından sonra yenilenmiş endişeleri biraz unutturur ümidiyle şamdanın yanına oturup Fuzuli divanını karıştırıyordu. Ama Fuzuli'nin rengârenk şiirleri üzerinde kanaat edip durmuyor, hâlâ karıştırdıkça karıştırıyordu. Şairin zarif şiirleri şimdi onun için tatsız sözler yığınından başka bir şey değildi. O sırada birden kitabı kapadı da eyvana kulak verdi. Çünkü demin konuşup oturan Kumuş ile annesinin sesleri kesilmişti. O bu hâlden şüphelendi. Eyvandan ana kızın bir yerlere kaybolduklarını fark edince yüzünde bir değişiklik olduğu hâlde dönüp gelip oturdu. Nedense şimdi onda bir faciaya düşecek kişinin hâli vardı. İnsan ıstıraba düştüğü zamanlarda isteyerek değil, istemeden bazı yersiz işlere uğraşır. Aynı şekilde o da ciddi bir tavırla Fuzuli okumaya daldı.

O kendi şüphesindeki söze kani; aradan yarım saat değil, bir saat zaman geçse de bu ona sıkıcı değil; çabuk geleceğine gelmemesi iyi; iyilik mi, kötülük mü, her neyse olacak tatsız sözün gecikmesi iyi... Fuzuli'yi iyice okumak gerek. Bu yüzden de manalı şiirlerden başını kaldırmıyor da sanki kitaba çivilenmiş...

Kumuş'un odaya gelip girdiği de ona sezilmedi. O kuşlar gibi latif ses çıkarmadan halının üstünden yürüyüp geldi de usulca şamın yanına — Otabek'in karşısına oturdu. Onun entarisinin çıkardığı hafif bir rüzgârla yanıp duran şam «lop» etti de görüşür gibi, oynaşır gibi oldu. Bu hâlden kitabın üstüne yüzüstü kapanıp oturan ürküp başını kaldırıp baktı. Karşısında: Fuzuli'nin deyişiyle elma çenesi nedense kızarmış, ok kirpikleri gözyaşlarıyla çiftlenmiş o peri vardı... İlk bakışta beklediği işin doğruluğuna inandı ve günahkârlar gibi gözünü yere dikti. O Kumuş'tan sitemli sözler, acı hitaplar bekliyor; ilk sitemde hemen anne babanın günahına tövbe etmeye hazırlanıyordu. Ama iş onun beklediği gibi çıkmadı. Beklenmedik yerde, sanki onu bu ağır hâlden kurtarmak ister gibi:

— Fuzuli iyi kitap, — dedi Kumuş, — ben de yalnız kaldığım zamanlarda bu kitaptan başımı kaldıramazdım; siz de mi?

Bu yüce gönüllü güzele ne diyeceğini bilmiyor, nereden söze başlayacağına şaşırıyordu:

— Kim ağlattı sizi?

— Ağlamış mıyım?

— Gözünüz, kirpiğiniz...

— Kendiliğinden öyle...

— Ağlatan ben değil miyim?

— Kitabı niye kapadınız? Açıp okuyun, ben dinleyeyim.

— Anne baba rızasını bir damla gözyaşınıza değer gördüm mü?

— Ben razıyım, ben razı oldum, — dedi birden Kumuş; bu sözü bir şeyden korkmuş gibi aceleyle söyledi.

— Razı oldunuz... niye, ha?

Otabek hayret ve şaşkınlık içindeydi.

— Çünkü, — dedi Kumuş, — ben size inanıyorum...

— Bu yüzden...

— Bu yüzden razı oldum...

— Gönlünüz meleklerin gönlü gibi.

— Sizin de gönlünüz...

İki can, iki yürek sanki tek bir yürek gibi birbirini anlıyor, birinden ötekine geçip dolaşıyordu o sırada.

— Öyleyse niye ağladınız?

Bu sorudan Kumuş biraz mahcup olup utanç karışık bir tebessümle:

— Şey... — dedi ve ardından kendi bütün dilek ve şartlarının manasını toplayan, — beni unutmaz mısınız? — sorusunu sordu. O ne diyeceğine söz bulamadı. Çünkü yürek sırrını ifade edecek cümle bulmak mümkün değildi. Cevap vermek yerine kendi kendine söylendi:

«Anne baba arzusu...»

— Biliyorum, — dedi avutan bir sesle Kumuş.

— Benim arzumu da biliyor musunuz?

Kumuş Otabek'in yanına sokuldu ve dirsekleriyle onun dizine yaslanıp nazlandı...

Kutidar tarafından yarın Taşkent'e yola çıkılacağı ilan edildi. İkisinin bütün vakitleri şamın yanında konuşarak geçti...$kitap$, 1437) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 26, $kitap$26. Kabak Divane'nin Kuşağı$kitap$, $kitap$Aç karnına sarımsak yiyip yeşil çay içmekten sıkılan adamlar çayhaneye Kabak Divane'nin girmesiyle hemen ona laf attılar:

— Gelin gelin, divane!

— Bir kâse çayınız var mı, be adam?

— Var var, evliya; bir oğlanımız olursanız kabıyla sizin.

Kabak Divane dediğimiz orta yaşlı, seyrek sakallı, kuru, günün sıcağına inat eder gibi başına eski bir kalpak, sırtına pamuğundan başkası dağılıp gitmiş kaba bir çapan giymiş, yeni bez kuşağını beş altı kez dolayıp bağlamış ve ona nargile kabağından tutun da su kabağına, enfiye kabağına ve süs kabaklarına kadar beş altı kabak asmış; kabakların ağırlığından güçbela hareket eden, kendi zamanının ünlü bir divanesiydi. Bu divane Taşkent'in hepsince bilinirdi; beylerden, zenginlerden, kısacası şehrin büyüğünden küçüğüne kadar kendine bağlılar edinmiş ve çoklarının tarafından gösterdiği kerametleri rivayet edilen bir mecnundu. Şehirdeki herkes onun dostuydu; kerametine aldırmayanlar bile onun tuhaf hareketlerine ve tutarsız sözlerine merak duyardı. Bu çayhanedekiler de bu son sınıftandı. Bir bağlısının elinden güzelce karnını doyurmuş olmalı, şimdi onun susuzluğunu gidermek niyetindeydi.

— Oğlanın kim, oğlanın? Anam beni oğlanlık için doğurmadı... Çayından ver, çayından!

— Ananız sizi ne için doğurdu?

— Hanın koyununu gütmek için, kabakları bele takmak için; çayından versene, be adam!

Divaneye bir kâse çayı içmeye de rahat vermediler. İçlerinden biri gözünü oyalayıp belindeki kabaklardan birini koparıp kaçtı da. İş kötüye döndü. Kovaladı, yakalayamadı. Sonra gelip bir kâse çay daha içti ve şuna buna kabağı hakkında yalvarır gibi baktı. Olmayınca kabağını özleyip hüngür hüngür ağlamaya başladı. Eğlence arayanların beklediği de yalnızca onun gözyaşının sümüğüne, sümüğünün tükürüğüne karışarak ağlamasıydı.

Kabağı koparıp kaçan damdan gelip sekinin üstündeki çardağa kabağı astı ve kendisi inip divanenin yanına geldi:

— Kabak hırsızını yakaladınız mı, divane?

— Hayır, kardeşim! Kabağım gibi şişip ölsün, kaçıp gitti!

Biri onu Eski Cova'da gördüğünü ve kabağa binip gittiğini anlattı. İkincisi «ne kabaktı ama» dedi, üçüncüsü «yazık» deyiverdi. Divanenin ciğeri şişti. Eğlence arayanlar onun yüreğini sırayla tutuşturuyorlardı.

— Kabağınızın kendisi bu iklimde bulunmaz bir şeydi ya, — dedi biri. Divane kabağının hayat hikâyesini anlattı:

— Babam şıra kabağı, annem maş kabağı, ben bel kabağı... — dedi. Güldüler. Eğlence arayanlardan biri yukarıda asılı kabağı gösterip şaştı:

— Aaa, o kimin kabağı öyle?

Divane sevgili kabağını çardakta görüp sevinç içinde kaldı:

— Vay be adam... deliler, vay akılsız adamlar! Kabağımı verin, deliler!

— Tamam tamam, evliya. Kabağınızı indirip versem ne verirsiniz?

— İstediğini al, deli... Oyim köyüne bey ol, ahmak: altın koşumlu ata bin, deli...

— Ben Oyim köyünün beyliğinin hakkından gelemem. Kabaklarınızın işini söyleseniz yeter bana.

Divane bu şarta razı oldu, kabak indirildi, divanenin eline sağ salim geçti. Sevgili kabak fazlasıyla bir dikkat ve itinayla bele — öteki arkadaşlarının yanına bağlandı.

— Hadi bakalım şimdi, divane!

Kabak Divane belindeki kabaklardan eğri büğrü birini gösterip: — Şu, Müslüman Topal, — dedi; onun yanındaki küçük süs kabağını dürtüp: — bu, Hudayoğlan (Hudayar oğlan), — dedi; su kabağını okşayıp «Nar Kelle» (Nurmuhammed Kuşbegi), — dedi. Kalan iki düzgün kabakçığa da «enfiye kabağı, ince boğaz» deyiverdi. Eğlence arayanlar güldüler. Bu kabak hırsızlarının arasından çabucak kaçıp kurtulmak için gitmeye davranmıştı ki biri tutup alıkoydu.

— Durun bakalım, söz var! — divane sövüp durdu. — Şu belinizdeki kuşağı nereden çaldınız?

— Bırak, genç ölesice, boğulasıca!

— Geçen gün çaldırdığın kuşağın bu değil mi, Kerimkul? — diye yanındakine baktı eğlence arayan.

— Evet, evet, tıpkı çaldırdığım kuşağım; yakaladık hırsızı!

Kabak Divane tıpkı kuşağından ayrılacakmış gibi iki eliyle beline yapıştı.

— Seninki bu değil, ahmak!

— Hayır, tıpkı benimki bu; çöz, yoksa zaptiye çağırırım.

— Be adam... ne diyor bu!

— Doğru söyle, bunu nereden çaldın?!

Divane kuşağının düğümüne can ü gönülden yapışmış hâlde:

— Çalmadım, ahmak; hacı enişten'in düğününden aldım, deli! — dedi.

— Hacı enişten kim? Yalan söyleme, hırsız!

— Hacı enişteni tanımıyor musun, ahmak?

— Taşkent'te hacı enişteden çok mu var, hırsız?

— Aklın gitmiş, deli... Yusufbe hacın ya. Sonunda; düğün oldu, eğlence oldu, oğul evlendi... bırak, genç ölesice, boğulasıca!

Divane eğlence arayanların elinden güçbela kurtulup çıktı. Ama onların içinden gözü sargılı bir adam nedense divanenin arkasından takıldı. Çayhaneden epeyce uzaklaşmışlardı.

— Divane! — diye çağırdı o takip eden.

Divane kendisine doğru gelen bu göz ağrısını tanıdı. Sevgili kabaklarının üstüne bela gelmesin diye, giderken kabaklarını sakınarak tuttu:

— Ne diyorsun, göz ağrısı?

— Korkmayın, divane! — dedi göz ağrısı ve adımlarını hızlandırdı.

— Ne işin var?

— Durun.

Divane güçbela durdu. Göz ağrısı onu ürkütmemek için uzaktan durup cebini karıştırdı.

— Size adağım var.

Bu sözü duyup divane yola koyuldu. Göz ağrısı onun ardından koştu ve:

— Al! — diye para gösterdi. Divane aldırmadan gidiverince: — Dur diyorum! — diye bağırdı. Divane ileride durdu:

— Gelme, gelme, göz ağrısı!

Göz ağrısı on adım kadar ileride durdu:

— Demin, kim oğlunu evlendirdi, dedin?..

— Kim evlendirdi, dedin?

— Söyledin ya çayhanede!..

— Söyledin ya çayhanede...

— Kuşağı nereden aldın?

— Ninen verdi.

— Doğru söyle!

— Düğüne mi geldin?

— Düğüne geldim...

— Yusufbe'lere mi?

— Yusufbe'lere.

— Kuşağın yok mu?

— Yok.

— Düğün geçince gelmişsin.

— Yusufbe hangi oğlunu evlendirdi?

— Kaç oğlu var?

— Kaç oğlu var!

— Bir tane... Karategin'den mi geldin, ablan sağ mı?

— Sağ... ne zaman evlendirdi?

— Kendin evli misin?.. Karategin'den kaç günde geldin?

— Beş günde. Ne zaman evlendirdi?

— Eşeğe binip mi, yayan mı?

— Eşeğe binip.

— Esrarın var mı?

— Var.

— Azıcık versene.

— Veririm, önce söyle; ne zaman evlendirdi?

— Düğün geçince gelmişsin, ahmak... Bana da bir tepsi pilav düştü.

— Çarşıdan pilav alıp versem yer misin?

— Yüzüne ne zaman çiçek çıktı?

Göz ağrısı bu tutarsız sözlerden sinirlendi:

— Ne zaman evlendirdi diyorum?

— Düğün geçince gelmişsin dedim ya... Bir hafta oldu, on gün oldu, bir ay oldu. Ha, ha, yemekleri yeni olacakmış... yemeklere git. Karategin.

— Taşkent'ten mi evlendirdi?

— Hi, hi, hi, ahmak. Taşkent'ten olmayıp Karategin'den mi evlendirsin?

Bundan sonra göz ağrısı çayhaneye döndü...$kitap$, 380) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 27, $kitap$27. Büyücü Hintli$kitap$, $kitap$Kayınpederinin yakalandığı hastalıktan iyileşemeyip ya da çabucak ölüp dirileri kurtarmayıp «yemekler» belasıyla kendini ipsiz bağladığı için son kerteye kadar sıkılmış, bu yüzden annesine acı acı konuşuyordu:

— Düşünüp bakın, anneciğim! Bir zavallı sizin arzunuz için kızının üstüne kuma yükledi ve birlikte düğününüzü yaptılar. İşinden gücünden kalıp on gün Taşkent'te dolaştı. Ne olursa olsun birinin iyiliğini bilmek gerekirdi.

Özbek Ayım kendi bir haftalık sözünü tekrarlıyordu:

— Şimdi ne yap diyorsun yavrum, yemekleri yapmadan gitmen ayıp.

— Ayıp diyorsunuz da ayıbı kendiniz anlamıyorsunuz.

Özbek Ayım oğlunun ters sözünden kızıştı.

— Pek acele etme, oğlum. Yemekler de geçer, andının yüzünü de görürsün!..

— Anneciğim, — dedi Otabek, — sizin zehirli sözlerinize ne diyeceğime de şaşırıyorum... Vallahi benim acelem sizin dediğiniz gibi olsa... yalnız karımın değil, onun anne babasının gönlünü düşünerek acele ediyorum. Onların gönüllerine bir şey gelmesin diye düşünerek aceleyle hareket ediyorum. Ben sizin arzunuza tamamen karşı çıkıp Taşkent'inizi ağzıma almayacak kadar ileri gittiğimde o zavallılar sizin hatırınız için beni buraya sürükler gibi getirdiler... Ayıbı bilirseniz, en azından bunun düşüncesi gerekmez mi?

— Öyleyse yemekleri bekleme de koşuver, — dedi Özbek Ayım, — Margilanlının ökçenden vurduğu belli oldu.

Otabek fazlasıyla boğulduğundan susmaya mecbur oldu; çünkü bu arzu heves annesi yarayı her seferinde daha büyük açmaya pek ustaydı ve bu ustalığı onun bütün beklediklerinin günden güne boşa çıkmasındandı. Özellikle ona şimdi bütün manasıyla sır anlaşılmış, Margilanlının büyüsünün pek güçlü olduğuna iman getirmişti. Oğlunun arzu hevesini gördü — görmek de nasıl — arzuladığından fazla. Fakat bu arzu hevesin ardından beklenen Margilanlı belasından oğlunu kurtarma meselesi onun dilediği gibi çıkmadı da yine Margilanlının sihri keskinlik etti... Nikâh günü Otabek'in giysilerini Yahudi hocaya okutmalar, Margilanlıdan soğutup Taşkentliye ısındırmalar — hepsi de şimdi kendi acizliklerini ona itiraf ediyorlardı. Sonraki «beşbaş» hocanın verdiği tütsüler, ezip içmeler, dualar ve muskalar da nedense etki belirtisi göstermediler...

Özbek Ayım Margilanlının hocasının güçlü olduğundan şüphe etmese de bir işe pek şaşırıyordu: Yahudinin yaptığı büyüyü — Yahudi, Müslüman hocanınkini — Müslüman bozabilirdi; niye bunlar hiç etki etmiyor? — Şimdi Özbek Ayım bunun sırrını düşünüp bulamıyordu. Bu çıkmaz sokakta o uzun süre hapsolup kalmadı — bunun sırrını birden buldu, hem de pek doğru buldu: «Margilanlının hocası ne Yahudi ne de Müslüman — Hintli! Hintlilerin de en beteri: öyleyse onun sihrini ne Müslüman hocası bozsun ne Yahudi. O Hintlinin kendisi bozmazsa başka çare yok!»

Ne yapmak gerek? Taşkent'te bir tek Hintli hoca yok ki çaresine baksın... Şimdi kadın başıyla Margilan'a mı başvursun?

Başa gelen çekilir, diye bir söz var. Özbek Ayım da başına gelen bu belayı çekmeye mecburdu: «Bu seferden bırakmadan Otabek'in yanına Hasanali'yi katıp Margilan'a gönderirim; Hasanali oradaki Hintli hocayla görüşüp Otabek'in üstündeki sihir büyüleri çözdürsün... Hintli ne kadar alırsa alsın, varlığımdan şunu bunu satıp para edip veririm».

Otabek annesinin karşısında demincek susuşuna dalmış hâlde sessiz oturuyordu. Özbek Ayım o keşfinden kurtulup bu konudaki son kararını da verdikten sonra Otabek'e dedi:

— Oğlum... yeni evlendiğin bir karın var. Benim yanımda oturup ne yapacaksın? Zavallı yalnız oturuyor.

Otabek annesine bir bakıverdi de cevap vermedi.

— Git, yavrum, git. İyi değil bu işin... — Özbek Ayım sözünü keserek pencerenin yanına gelip duran Oybodok'a baktı.

— Sütlü çay hazır oldu, koyup getireyim mi?

— İki kâseyi gelin odasına ver, benimkiyle Hasanali'ninkini buraya getir.

Oybodok gitmeye başlamıştı ki Otabek onu durdurdu:

— Benimkini de buraya getir, — dedi. Oybodok Özbek Ayım'a baktı. Özbek Ayım oğluna kaşlarını çattı. Otabek kaş çatmaya aldırmadan Oybodok'a «öyle yap» işareti verdi.

— Öyleyse gelininkini de buraya verip kendisini çağır. Hasanali odasında içsin, — dedi Özbek Ayım. Oybodok gidince oğluna sordu: — Bu ne tavır, yavrum?

— Tavır değil.

— Gelinle birlikte içsen ne olurdu? Birinin evladını bu kadar hor görmek iyi değil.

— Bundan hor görmek çıkmaz. Kendisini buraya çağırdınız — iş bitti.

Özbek Ayım daha bir şey söyleyecekti ki Oybodok sofrayı taşıyıp girdi.

— Geline söyledin mi?

— Söyledim.

Sofra serilip öğle çayı geldi. Özbek Ayım kâsesine ekmek doğrayıp gözü kapıda, yani gelini bekliyordu. Gelin kapıdan görününce oğluna «karşıla» der gibi baktı. On yedi yaşlarında, yuvarlak yüzlü, bembeyaz, orta güzellikte Zeynep kayınvalidesinin dileğine ve şanına layık tevazu ve edeplerle adım adım basarak sofranın yanına geldi. Kayınvalide tarafından «oturun» izni verildikten sonra büzülüp çekinerek ses çıkarmadan oturdu. Özbek Ayım'ın gözü oğlunda. Oğlu ise çaya ekmek batırıp yiyordu. Bir iki kez kaşlarını çata çata oğluna baktı da onun gözünü yakalayamayınca ona söz söylemeye mecbur oldu:

— Yemeklerin de bir türlü olmadı ki kayınpederini gidip göresin. Yoksa yemeksiz de görüverir misin?

Zeynep gözünü kocasına dikip kaldı. Otabek soğukça annesine cevap verdi:

— Görsem olur... — dedi ve gülümser gibi Zeynep'e baktı. Zeynep de güler gibi yaptı. Bu küçücük gülümseme Özbek Ayım'ı epeyce yatıştırdı. Ama sohbet bununla durup araya yine o sessizlik girdi. Oğlunun en küçük hâlinden sırrını ayırt edip oturan ana yine telaşlı bir ağrıya uğradı. Zeynep'in gözü sık sık Otabek'e düşüyor, o ise höpür höpür çayı içiyordu. Bu hâlden Özbek Ayım içini dışını yiyip yuttuğu lokmanın tadını da bilmiyordu; kısacası oturuş sözsüz, sanki tuzsuz ve manasızdı. Bu manasızlığın çaresine bakmak yine Özbek Ayım'ın üstündeydi:

— Gelin hanıma altın yüzük ısmarladın mı?

— Ismarladım. Yarın öbür gün biter. — Otabek sözü uzatmaya yol vermedi. Ama annesi sözden söz çıkarıp söze söz eklemek istiyordu:

— Altın saç süsünüz var mıydı?

Zeynep kocasına baktı ve çekinerek cevap verdi:

— Yok.

— Yoksa alıp veririm, — dedi Otabek. Özbek Ayım epeyce canlandı. Yine şundan bundan söz açmak istediyse de pek başarılı olmamaya başladı. Sütlü çaydan sonra güğümde çay geldi. Zeynep ilk kâseye doldurup yerinden kalktı ve kayınvalidesine iki eliyle uzattı; ikinci kâseyi doldurup yerinden kalkmak istedi ki Otabek onu durdurdu.

— Bundan sonra çay verirken yerinizden kalkıp oturmayın, — dedi. — Oturduğunuz yerden verseniz de olur.

Ama bu söz kayınvalideye hoş gelmedi, itiraz etti:

— Niye öyle diyorsun, çocuk. Yerinden kalkıp çay vermek insanoğlunun ziynetidir; gelinlerin bütün gelinliği de bunda ya!

— Sizin için de oturarak çay versin demiyorum; ama bu tekellüfün bana gereği yok, — dedi ve elindeki çayı çabuk çabuk içip boşalttı. Fatiha okuyup yerinden kalkarken: — Elbette size yerinden kalkıp çay vermesi gerekir... — dedi ve çıktı. Bu sözü Zeynep gerçek saydığı için başka bir şey fark etmedi; ama Özbek Ayım bozarıp hemen aklına Hintlinin büyüsü geliverdi.

Bu oturuştan bir saat kadar sonra Özbek Ayım odayı boşaltıp Hasanali'yi kendi yanına çağırtıp girdi. Hasanali bu çağrıdan bir şey sezmemişti, çünkü hanımının iç sırlarına pek aşina değil; yemeklerin danışmasıdır, diye düşünüyordu. Özbek Ayım odanın kapısını kapatıp geldi de Hasanali'nin yakınına oturdu ve yarım sesle maksadı açmaya başladı.

— Artık iş Taşkent hocalarıyla bitecek gibi değil... Düşünüp baktım, Margilanlının hocası Hintliymiş. Bu yüzden çaresiz seni yanıma çağırttım. Sen de adam gibi sözümü anlayıp bu konuda aklın erdiğince zihnini koştur... Kendin biliyorsun ki günden güne Margilanlıyı unutacak yerde her saat aklı ona gidiyor. Bu hâllerin hepsi o Hintlinin büyüsündendir; müvekkiller Otabek'in boynuna ilmek geçirip Margilan'a çekiyorlar...

Hasanali hanımının çoktan beri hocalarla şeyhlerle sersem olup dolaştığını bilse de onun «Hintli, ilmek geçirip çekmek» gibi sözlerini anlamadı. Hanımının huyunu suyunu iyi bildiği için, yani onun bedduasından korktuğundan anlamadığını belli etmedi de «bakalım sözün dibi nereye varacak» diye sessizce kulak veriyormuş gibi oturup durdu. Ama Özbek Ayım sözünü o yerde kesip «Sen buna ne öğüt verirsin?» sorusunu sordu.

— Ben ne diyeyim... Siz neyi uygun görürseniz o, — dedi. Hasanali'nin anlamamazlık arkasında verdiği bu cevap Özbek Ayım'a son derece uygun geldi:

— Aferin, Hasan. İşte bunun çaresini kendin yapacaksın.

— İyi...

— Yarın öbür gün yemekler yapılıp geçerse elbette Otabek Margilan'a koşar. O sırada sen de bir şeyi bahane edip birlikte Margilan'a gidersin de nereden olursa olsun o Hintliyi bulursun ve adağını verip iyice geri çevirme yaptırırsın...

— Kimi?

— Kimi olacak, Otabek'i tabii.

— Niye?

— Anlamadın mı?

— Anlamaya anladım... Sadece iyice öğrenmek istiyorum.

— Margilanlı Otabek'i Hintli hocaya kendisine bağlatıvermiş. Bunu sen de fark edip dolaşıyorsundur ya?

— Fark etmediysem de maksadınızı şimdi anladım, — dedi gülerek Hasanali. — Niyetiniz Otabek'i Margilanlı gelinden soğutmak.

— Aferin, — dedi Özbek Ayım, — soğutmak değil yalnız, onun pençesinden Otabek'i kesin olarak kurtarmak.

Hasanali şaştı. Çünkü hanımının Margilanlıya bu kadar düşmanlığı var diye düşünmüyordu.

— Niye peki?

— Oğlumu Margilanlıların eline vermem ya, sonunda. Önceden Taşkent'te karısı olmadıysa — şimdi var; bundan sonra andı geline bizim ihtiyacımız yok...

— Peki, şimdi ne yapmak istiyorsunuz?

— Ne yapacağım günden de aydın, — dedi Özbek Ayım ve tam bir kanaat ve güvenle demincek maksadı tekrarladı: — sana söylediğim gibi, Margilan'daki Hintli hocanın kendisine bir kez geri çevirme yaptırırsak Margilanlının sihir büyüleri bozulur da Otabek kendiliğinden andıyı boşayıverir...

— Siz Margilanlı Hintli hocanın oğlunuza yaptığı büyüyü nereden öğrendiniz?

Özbek Ayım bu soruyla kendi keşfinden biraz şüphelendi de güvensizce:

— Kendim bildim, — dedi.

— Kendiniz nereden bileceksiniz, sonunda biri söylemiştir size?

— Kendi aklımla buldum.

Hasanali kendini tutamayıp gülüverdi:

— Ama bu konuda aklınız biraz yanılmış...

— Niye?

— Çünkü ortada ne sihirci Hintli var ne sihir yaptıran Margilanlı; Otabek de büyülenmiş değil.

— Öyleyse niye Otabek evlense de durmadan Margilan'a can atıyor?

— Bunun sebebini hâlâ bilmiyor musunuz?

— Biliyorum, sihir büyü kuvveti.

— Büyüyü kim yaptırıyor?

— Kayınpederi, kayınvalidesi, hatta karısı.

— Yanılıyorsunuz, anne.

— Niye yanılıyorum?

— Sihir büyü yapmaktan onların maksadı ne, biliyor musunuz?

— Saf oğlumun aklını çalıp parasını yemek istiyorlar.

— Parasını yemek mi istiyorlar? — diye güldü Hasanali. — Margilanlı dünürlerinizin servetinin yanında bizimki yok sayılır. Ondan sonra ben iyi biliyorum ki onlar Otabek'e üç paralık bile masraf yaptırmıyorlar. Bunu kendim iyi bildiğim gibi oğlunuzun kendisinden de «onların masraf yaptırmamalarından çok sıkılıyorum» sözünü kaç kez duydum. Şunu da iyi bilmek gerek ki o büyücü dünürleriniz kötü insanlar olsaydı Otabek'i Taşkent'ten evlendirmek sizin düşündüğünüz kadar kolay iş olmazdı. Oğlunuzun Margilan'a gittikten sonra sözünden caydığını elbette Hacı'dan duymuşsunuzdur...

Özbek Ayım yenilmek üzere olsa da bilhassa Hasanali'ye karşı dili tutulup kalmak istemiyordu. Sanki geçen bunca söze değer vermiyormuş gibi:

— Ben bunun sırrını şimdi iyice öğrendim, — deyiverdi.

Hasanali güldü.

— Öğrendiyseniz de yanlış anlamışsınız; çünkü bunun sırrı sizin düşündüğünüz gibi değil.

— Nasıl?

— Oğlunuzun her seferinde Margilan'a can atması... bilhassa bu kez kayınpeder ve kayınvalidesini düşünmüş. Ondan sonra...

— Ondan sonra?

— Ondan sonra büyük gelininiz oğlunuzun göz açıp gördüğü kişi.

— Göz açıp gördüğü mü? — dedi Özbek Ayım ve alayla güldü. — Zeynep o Margilanlı kadar olmamış, mı diyorsun?

— Ben nereden bileyim... Belki oğlunuza göre öyledir...

— Sen kendin onların ikisini de gördün; açık söyle: onlardan hangisinin güzelliği daha fazla?

Hasanali bu soru karşısında ne diyeceğini bilemedi...

— Muhabbet denen şey güzelliğe bakmaz.

— Bakar mı bakmaz mı, sana onu sormuyorum. Hangisi daha güzel diye soruyorum?

Hasanali zorlandı ve sözü başka yere saptırmak için:

— Peki, şimdi danışma ne oldu? — diye sordu.

— Önce sözüme cevap ver bakalım, yer yutasıca!

— Sorunuz tuhaf, ne cevap vereceğime şaşırıyorum... Doğrusunu mu söyleyeyim?

— Doğrusunu!

— Doğrusunu açık söylersem, — dedi ve zorlanıp durdu, — her gülün kokusu kendine göre.

— Doğrusunu diyorum!

— O gelininizin ölüsü bile daha üstün...

— Söyleme söyleme, — dedi Özbek Ayım, — başta bu Margilanlı belasına sen sebep olmuşsun, hâlâ da onun tarafını tutup konuşuyorsun! Senin gibi sakalı uzun, aklı kısadan danışma isteyip oturan ben de ahmak!

Hasanali'nin sözü saptırması ve şaşırması Özbek Ayım'ın tabiatını iyi bildiği içindi. O kendi isteğine ters düşen gerçeği görmeyen tuhaf bir tabiata sahipti.

— Doğrusunu kendiniz söyletip yine niye bana darılıyorsunuz, anne, — diye karşılık vermeye başlamıştı ki Özbek Ayım yine gürledi:

— Yeter yeter... tuzunu yiyip tuzluğuna tüküreni Allah kaldırsın, — dedi. Hasanali hanımının bedduası ve azarı altında güle güle odadan çıktı. Bu sohbet görünüşte Özbek Ayım'a pek bir değişiklik vermemiş gibi görünse de ruhen onu epeyce gevşetmişti.

Bu sözden bir hafta kadar sonra ve yemekleri beklemenin on beşinci günleriydi. Otabek misafirhanede raftaki kitapların arasında bir kitap ararken Hasanali onun yanına girdi.

— Perşembe günü yemekler imiş, haberini verip gitti.

Otabek kitaplardan birini çekip aldı ve karıştırırken «yemekleri de kurusun» deyiverdi. Gönlünden geçirdi: «Bugün pazartesi ise daha arada dört gün var».

— Şu mektup da sizeymiş, — dedi Hasanali ve ona bir mektup uzattı, — demin biri bırakıp gitmişti, — dedi ve aceleyle kaza olmak üzere olan ikindi namazını kılmak için seccade serdi. Otabek mektubun üstündeki adrese göz attı:

«Taşkent'te... mahallesinde oturan Yusufbek Hacı oğlu Otabek'e ulaşsın». Kim tarafından yazıldığı ona belli olup elindeki kitabı rafa koydu ve aceleyle mektubu açtı.

Büyük bir kâğıtta soluk mürekkeple yazılmış uzun bir mektup. Onun gözü yazının üstünde gezindi. Gezindikçe nedense yüzünde büyük bir değişiklik, vücudunda bir titreme oluyordu. Bu mektup ona sevinç mi veriyordu, dehşet mi, kendisinden başkasına bilinmezdi. Bu bilinmez değişikliklerin son kertesine varınca mektuptan gözünü aldı ve isteyerek mi istemeyerek mi, her neyse bütün sesiyle «korkutmak istiyor!» deyiverdi. Bu sözle Hasanali de alelacele namazını bitirdi de seccadeden dönüp baktı:

— Ne oldu?

— Hiçbir şey yok, — dedi Otabek ve şaşkınlık hâlinde ona baktı.

— Korkutmak istiyor, dediniz ya; mektup kimden?

— Mektup mu? — dedi ve bununla biraz aklını başına toplamış gibi oldu, — mektup gelininizden... Korkutmak isteyip bazı imalar yazmış...

Bu sözü söyledikten sonra mektubu katlayıverdi. Hasanali fatiha okuyup Otabek'in yanına geldi.

— İmalar yazması geciktiğiniz içindir, — dedi. Otabek onaylama işareti verir gibi başını salladı.

— Bilhassa bu kez gecikmeniz zavallı geline ağır gelip imalar yazmaya mecbur olmuş, — dedi Hasanali. — Gerçekten de zavallıya pek ağır; «kuma — kadın soyunun ölümü» demişler. Şimdi, ne olursa olsun aranızda az kaldı; yemekleri yapar yapmaz yola çıkarsınız.

Otabek cevap vermedi, çünkü Hasanali'nin son sözünden hoşnut olmamıştı.

Hasanali onu yatıştırmak için: — Eğer gönlünüz rahat etmezse, — dedi gülerek, — siz de imalı bir mektup yazıverin. Mektubu getiren yarın haber almaya uğrayacağını bildirmişti.

Otabek bu sözden biraz canlanmış gibi oldu. Çünkü onun gönlüne bu imalı mektubun kasten yazılmış olduğu gelmişti.

— Bu söz doğru mu? — diye sordu.

— Doğru. Yarın sabah erkenden gelip mektup varsa alıp gidecekti.

— İyi, — diye gülümsedi Otabek, — sabah gelirse mektup veririm.

Hasanali misafirhaneden çıkınca kendini toparlamış hâlde ikinci kez mektubu gözden geçirdi:

«Vefasıza. Ben bu mektubumu gözyaşlarımla yazıyorum. Çünkü şimdi benim yalnız gözyaşlarım değil, bütün varlığım mürekkeptir. Ben artık ağızlardaki «vefa» sözüne inanmıyorum. Çünkü ben vefasına inandığım bir delikanlıdan büyük vefasızlık gördüm. Utancımdan gözlerimi açamıyorum. Çünkü yerler gökler, dağlar taşlar ve dünyadaki bütün şeyler benim aldatıldığım için gülüp alay ediyormuş gibi bakıyorlar... Bu günümden, bu hasretimden kurtulmak için kendime ecel çağırıyorum. Ama ecel de ben bahtsızdan tiksinmiş gibi, sanki o da bana vefasızlık ediyor.

Beyim, gerçi kızsanız da söylemeye mecburum: sizde vicdan, insaf, merhamet, söz, vefa, iyilik bilmek, hatta insanlıktan hiç eser yokmuş. Bilakis siz: hilekâr bir tilki, ağzı kanlı bir kurt, merhametsiz bir cellat, utanmaz bir delikanlısınız! Size hilekâr dedim: aklınızda mı, saf babamı, saf annemi nasıl da aldattınız? Hatırınızda mı, şamın yanında beni aldatarak söylediğiniz sözler, verdiğiniz sözler, «benim arzum» diye yaptığınız hitaplar, döktüğünüz gözyaşları?.. Yeter, bu hileler, bu mekirler sizden başka kimde bulunsun?

Size ağzı kanlı bir kurt dedim: çünkü sizde merhamet yok. Siz kendi zehirli dişlerinizle mazlumların göğsünü, zavallıların bağrını yarıyorsunuz; yeni açılmış gülleri, yeni baş vermiş laleleri vakitsiz solduruyorsunuz, açılıp bitmeden öldürüyorsunuz! Size utanmaz dedim: önceki vahşetinizle kendi hakkınızın bittiğini bile bile yine utanmadan kızarmadan vicdansızların emrini veriyorsunuz ve utanmazlığınızı bir kat daha artırıyorsunuz!

Ben sizin bazı iddialarınıza şaşıp kalıyorum: babam Taşkent'teyken bu sözü söylemeye utanmışsınız... Sanki bununla namuslu görünmek istiyorsunuz galiba?!

Annem bazı zamanlarda:

Yeni yar bulunca dostlar, eskiden geçmek gerek,

Eskiyi ölmüş sayıp paçavra kefen biçmek gerek

beytini okuyuverir, ben ise o zamanlarda bunun manasını anlamazdım.

Ama... şimdi bu beytin kime söylendiğini ve onun manalarını iyice anlıyorum. Terk edilmişliğin son ricası olarak sizden şunu istiyorum: üçüncü yar bulduğunuzda ikinci zavallıya da böyle utanmazlık yapılmasa. Bu dileğime şaşmayın; çünkü «iğneyi kendine batır, acımazsa çuvaldızı başkasına» derler.

Size yeni yar, bana utanmazlığın kurbanı olmak mübarek olsun. Kumuş değil, Toprakbibi yazdım. 17 cevza, 1265 yılı, Margilan».$kitap$, 1032) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 28, $kitap$28. İhanet$kitap$, $kitap$Kutidar'ın Taşkent'ten yalnız dönüp gelmesi Kumuş'u epeyce telaşlandırmıştı. Ama Otabek'in başına gelen özür meselesi onu bir derece yatıştırdı. İnansa da inanmasa da şüphe ve vesveselerden biraz arındı: «O beni unutmamış, sözleri gerçek, söyledikleri doğru... O da beni seviyormuş...» diyerek eski âdetiyle ara sıra kocasının yoluna çıkıp beklemeye de başladı.

Babasının gelişinin sekizinci günüydü. O bu gece gördüğü bazı rüyaları onun bugün gelişine yordu da sabahtan kalkıp saçlarını çözdü. Saçlarının arasındaki düğümleri dikkatle tarayıp leğenin yanına oturdu. Onun zarif kara saçları arkasına önüne dağılıp acayip bir manzara verdiler. Saçını ayranla ve sabunla yıkadıktan sonra annesine iki örgü yaptırdı. Oftob Ayım'ın: «Niye kırk örgü yapmıyorsun?» diye sormasına: «Kızınız artık kızlık devrinden geçip gelinlik devrine girdi. Kızınızın bundan sonra güveyinizden başka görücüleri de yok» diye güldü. Ama bu iki örgü saç kırk örgüsüne bakınca kendisine pek yakışıp ona bir kez daha ululuk ve yücelik bağışladılar. Saçını ördürdükten sonra odasına girdi de giysilerin katlanıp konduğu rafın yanında durdu. Kemerli rafta onun on beş kadar asıl entarisi yığılmıştı. Sarı Rus atlasını giymeye niyetlenmişse de entariyi aldığı yerde bu fikrinden döndü. Kırmızıyı... maviyi... elma çiçeklisini... kısacası hangisini giyeceğine tereddüt etti. Entariler içinde kendisine yakışmayanı yok: ak elma için yaprağı da çiçeği de bir... Onun kendisine sarı atlas hoş gelse de şimdi kendi isteğini bir yana koyarak Otabek'in gönlüne göre giyinmeye karar verdi. Çünkü Otabek çoğunlukla kara entari giymesi için ısrar ederdi. Sansar çiçekli kara atlas entarisini giyip başına yeşil ipek başörtüsünü örttü ve inci gözlü küçük altın halkayı kutudan alıp kulağına taktı. Bu sadecik süslenmeden sonra ikinci rafta dayalı duran aynanın yanına gitti. Aynanın içinden dağılıp karışmış görünen saç tellerini düzeltip kendini seyretti. Aynanın içinden görünen melek kendi sahibini de keyiflendirip usulca gülümseyivermişti; öbür taraftaki devrin fitnesi de sedef gibi ak dişlerini yakut gibi dudaklarının arasından gösterir gibi oldu. Bu güzelliğe babalık vazifesi görür gibi görünen latif burnunun yanındaki kara beni tabiiliğine inanmıyormuş gibi kaşıyıp gördü ve aynanın yanından ayrıldı. Ayrılırken «...güzel olsa da benimki gibi beni yoktur» diye gönlünden geçirdi.

Akşam ocak vaktinde dış avluda şuna buna uğraşıp dolaşıyordu. Bugün gördüğü rüya onu fazlasıyla inandırmıştı; bu yüzden Toybeke'nin dış avluda yapacağı işleri de kendisi görüyor, Toybeke'ye su serptirip kendisi yer süpürürken kulakları dehliz tarafından duyulacak ayak seslerindeydi.

Avludaki ufak tefek işleri bitirince eyvanın önüne oturup üstünü başını düzeltti; düzeltirken dehlizden yürüyüp gelmekte olan bir ayak sesini duyup yüreği nedense heyecanla çarpıverdi. Ayak sesi içeriye yaklaştıkça o kendinde titreme karışık bir hâl hissediyordu. Sonunda dehlizdeki ayak sesi bitti ve Kumuş'un beklemediği yerde peçeli bir kadın gelip çıktı. Kumuş uzun bir iç çekiverdi. Kadın Kumuş'a doğru geliyordu. O yerden biçilip alınmış gibi bodur mu bodur, burnu yüzüyle aşağı yukarı aynı hizada dümdüz, gözü sökülmüş kazık yeri gibi derin mi derin, ağzı kulaklarına kaşık uzatacak derecede pek büyük, yüzü kırk yıllık hastalarınki gibi sapsarı, kırk beş yaşlarında bir kadındı. Kumuşbibi kendisine doğru gelen bu dehşetli kadını ömründe ilk kez görüyordu. «Ne arıyor bu aç hortlak!» diye düşündü. Kadın on adım uzaktan yüzüne soğuk ve rüyada korkulacak bir gülüş ifadesi verdi. Burnuyla «hık» ediverdi.

— Hi-hi-hi, kurban olayım size, sultan kız! Mirzakerim Bay'ın evleri bu mu? — diye sordu. Kumuş «bu» cevabını verince kendisiyle görüşmek isteyen bu kadının önüne iki adım yürüyüp isteksizce omzunu tuttu. Onun dümdüz mevzun boyuna yerden biçilmiş korkunç kadının elleri güçbela yetişti de «esen misiniz, sultan kız» diye hâl hatır sordu. Kadın peçesiyle eyvanın önüne oturunca «üff» diye sallandı ve «epey yolmuş, takatim kurudu gitti ya?» diye şikâyet etti.

— Mirzakerim Bay'ın evleri kesin bu mu?

— Bu.

— Siz Bay'ın nesi olursunuz?

— Ben, kızları.

— Hık... size versem de olurmuş, — dedi kadın ve cebinden bir mektup çıkardı. — Oğlum Taşkent ile Margilan arasında gidip gelip alışveriş yapar. Bu kez Taşkent'ten dönüşünde biri ona bu mektubu verip Mirzakerim Bay'ın evine çabucak ulaştırırsınız diye rica etmiş. Hık, hi-hi, kurban olayım size sultan kız, hık... Övünmek olmasın, oğlum da bana benzer, birinin hizmeti yolunda ölüp kurtulur: bugün öğle vakti Taşkent'ten geldi de annesiyle hâl hatır sormayı bile bilmeden bu mektubu elime tutuşturdu. «Can ana, kendim yolda çok yorulup geldim; sana edepsizlik olsa da hemen Mirzakerim Bay'ınkini sorup bunu götürüp ver; veren çabuk verirsiniz diye yalvarmıştı» dedi. Ben de yufka yürekliyim, kurban olayım sultan kız; hastalıktan yakında kalktığım için bir adım atmaya takatim olmasa da sevaptan mahrum kalmayayım diye sürüne sürüne, evinizi sora sora bulana kadar öldüm bittim... hık... — dedi. Kumuş mektubu kadının elinden alıp teşekkür etti ve mektubun üstündeki adrese göz attı: «Margilan şehrinde oturan Mirzakerim Kutidar'ın evine».

— Yanılmamışsınız, teyze.

— Niye yanılayım, kurban olayım size, sultan kız. Ulu dergâhınızı sokaktaki herkes biliyormuş, — dedi kadın ve dalkavukça yerinden kalktı. — Şimdi ben gideyim; yavrucuğum yoldan aç geldi, bir kaşık sıcağa hasret oturuyordur.

— İçeri girin, çay kaynatalım.

— Sağ olun, sultan kız. Bir dahaki sefere içeriz çay olursa... hık. Bir gören bilir, iki gören tanır, derler...

Kumuşbibi kadını fazla sıkıştırmadı da dehlize kadar uğurladı. Kadın dehlize dönerken dönüp durdu:

— Bu dünyada böyle ihtiyaç gidermekten bulmuşuz; eğer Taşkent'e mi, Hokand'a mı babanızın mektupları olursa oğlum seve seve götürür. Bu taraflara gelirsem haber alıp geçeyim mi? — diye sordu. Kumuş «hayır» demeye ağzı varmayıp «nasıl isterseniz, zahmet olmazsa» diye cevap verdi. Kadın dehlize döndü. Kumuş eyvan tarafına dönerken aceleyle mektubu açtı. Mektup küçük bir kâğıtta ölçülü sözlerden ibaretti.

«Mirzakerim Bay kızı Kumuşbibi'ye — Taşkentli kocası Yusufbek Hacı oğlu Otabek'ten. Babanız Taşkent'teyken ben bu işi açmaya ağırsınmış, doğrusu utanmıştım. Malumunuz, Taşkent'ten evlendikten sonra tek başıma hem Taşkent'ten hem Margilan'dan iki kadın tutmak ağır gelmeye başladı. Bu yüzden bu iki kadından birinden vazgeçmek gerekti ve sonunda yaşayışım için kolay ve arzuma uygun olan bir şeye karar verdim. O da Taşkentli karımla kalıp sizi boşamaktı. Mektubu aldığınız günden itibaren kendinizi benden yabancı ve nikâhımdan dışarıda sayabilirsiniz. Benim bu boşama mektubumu elbette şeriat önderleri şerî sayıp iddetiniz bitince size başka koca edinme izni verirler. Yusufbek Hacı oğlu Otabek.

13 cevza, 1265 yılı, Taşkent».

...O bu mektubu son damla gücüyle okuyup bitirdi de can yakıcı bir sesle «utanmaz!» diye haykırdı ve yere yıkılıp kendinden geçti... Yıkılırken elinden çıkan kâğıt parçası rüzgârla uçup gidip başının yanına düştü. Dehlizin gölgesinden korkunç bir surat çıkıp bir iki kez ona gülerek baktıktan sonra kayboldu...

Çarşıdan dönen Kutidar yerde baygın yatan kızının üstüne dehşet içinde koşup geldi. Şakağını nemli toprağa verip yıkılmış ve kesek gibi hissiz kızını can havliyle kucağına aldı. «Kızım... Kumuş... gözünü aç!» Ama Kumuş'tan cevap yoktu. Dehşeti yüz derece artmış hâlde Kumuş'u kaldırıp içeri yürüdü. Evde Oftob Ayım ile Toybeke çığlığı kopardılar. Eyvana yatırmışlarsa da Kumuş'u kendine getirmenin çaresini bilmeyip, doğrusu ne çare bulacaklarını akılları bulamıyordu. Bereket versin ki aklı yarım olsa da Toybeke ömründe ilk iş yaptı: soğuk su getirip Kumuş'un alnına ve göğsüne serpti de ürperip kendine geldi. Aklını kaybetmek üzere olan zavallılar bu hâlden sonra biraz canlanmış gibi oldular. Kumuş'u soğuk ter basıp bir süre sessizce yattı; ondan sonra yavaşça doğrulup yatınca gözünü açtı.

— Ne oldu kızım, gözüne bir şey mi göründü?

Kumuş gözünü yumdu da iç çekiverdi. Cevap vermedi. Bu soru babası tarafından da sorulunca:

— Beni dışarıdan kim getirdi? — diye sordu.

— Ben, kızım!

— Yanımda hiçbir şey görmediniz mi?

Kutidar bu sorudan başka bir şey anladı:

— Hayır kızım, sen tek başına yatıyordun.

— Öyle mi... — dedi. Sözünün sonunu söyleyemedi.

— Söyle, söyle, kızım.

— Yanımda bir mektup vardı... beni bu hâle koyan o mektuptur, — dedi; bu sözü son derece zorlanarak söyledi.

Vakit yatsıya yaklaşmıştı. Kızının o cevabıyla sabırsızlığa düşen Kutidar eline şam alıp dışarı çıktı ve yerden mektubu aldı. Kızını bu kadar felakete düşüren mektubu aldığı yerden kımıldamadan okuyup çıktı. Mektup gerçekten can yakıcıydı. Kutidar'ın da az kaldı aklı başından uçacaktı... Son kerteye kadar horlanmış ve olağanüstü sarsılmış yüreğiyle istemeden «hilekâr, insafsız!» dedi. Gözlerinin önü kararıp bir süre donup kaldı. Yine «iyilik bilmez haramzade» deyiverdi. Demin bu mektuptan habersizdi. Şimdi kızının yanına girip onun yüzüne bakmak ona pek ağır gelmişti; çünkü bu facianın baş etkeni olarak kendini görmüştü. Gidip eyvanın önüne oturdu ve başını ellerinin arasına aldı. Bu horlanma, bu âdet dışı utanmazlık zavallı Kutidar'ı çok ezmişti; ne yapacağını, horlanmış, tahkir edilmiş kızını ne şekilde avutacağını, bu kara günleri nasıl geçireceğini bilmiyordu. Bu hâlde ne zamana kadar kaldı. Kocasının gecikmesinden endişeye düşen Oftob Ayım onun yanına çıktığında da o demincek hâldeydi.

Karı koca kızlarının yanına girdiler de onun ayak ucuna geçip yavaş yavaş oturdular. Epey birbirlerine bakıp kaldıktan sonra Oftob Ayım aldığı etkiyi içine yutmaya dayanamadı da yağmur gibi gözyaşı dökmeye başladı. Kutidar da karısını bekliyormuş gibi gözyaşlarıyla sakalını yıkamaya koyuldu. Gözü kapalı olsa da onların şimdiki hâllerini sezip yatan Kumuş'un da kaynayıp çıkan gözyaşları iki şakağından yastığa akıp düşmeye başladı. O sırada nedense rafta yanıp duran şam da titreşip söndü... Bununla bu avluyu gerçek manasıyla karanlık bastı.

Bu olayın üçüncü günü Kumuşbibi yıllarca yatan hastalar gibi sararıp zayıflamıştı; yeni yeni goncadan çıkmak üzere olan bu yasemin gülünü hain ellerin zehri soldurmuş, fesat ocağının utanmaz bozguncuları güzellik bahçesinin bu yeni nazlısını, inandığı ve göz diktiği kişinin adıyla tahkir ettirip ümitsiz bir vücut ya da cansız bir heykel hâline koymuşlardı. Onun gözlerinde daimî bir hüzün, geçmeyen bir keder, her an bir iç çekip sarsılma vardı. Oftob Ayım da son kerteye kadar horlanmış olsa da ona bu horlanmadan önce şununla bununla kızını avutmak, onun gönlünü açıp bu soğuk, ayıp sözü unutturmak, her hâlde gözünün akı karası olan Kumuş'un bir hastalığa yakalanmaması yolunda çabalamak daha önemliydi. Ve iki sözün birinde «Fazla düşünme kızım... Aklından çıkar; artık üzülmenin hiç faydası yok» diyordu. Kumuş ise baygın gibi annesinin ağzına bakakalıyor ve her zaman hüzünlüydü. Kumuş'un bu hâli zavallı ananın yüreğini koparıyor, yüz türlü vesveseye sokuyordu.

— Kumuş, — dedi Oftob Ayım öğle çayından sonra, — dayınlara gidip gelsek mi?

— Ne yapacağız dayımlarda?

— Ne yapacağız. Oynayıp güleriz, kederlerini sokağa atarız.

Kumuş annesinin sözüne nedense güldü ve «olur» dedi.

— Kalk öyleyse, elini yüzünü yıkayıp hazırlan; Allah ölüm versin utanmaz kocana.

Kumuş yumuşacık annesine bir baktı. Yerinden kalkıp Toybeke'nin hazırladığı ibriğin yanına yıkanmak için oturdu.

Onlar tamamen yola hazırlanmışlardı ki dehliz tarafından geçen gün mektup getiren kadın göründü. Kumuş'un gözüne bu kadın bir afet gibi görünse de öte yandan o sevindi. Annesini gelen kadınla tanıştırıp kim olduğunu anlattı.

— Hi-hi, kurban olayım hanımlara... Şöyle kızımlara gitmiştim, hık... ve'adü deyn, diye yol üstünden dönüp girdim... — diye basık burunlu kadın söylenerek geliyordu. Ana kız ellerine aldıkları peçeleri yere koymaya mecbur oldular. Kadın Kumuş ile görüştükten sonra acır gibi sordu: — Ha, kurban olayım, sultan kız, size ne oldu, pek zayıflamışsınız?

Basık burunluya yer gösterip Oftob Ayım cevap verdi:

— Bir iki günden beri rahatsız.

— Allah korusun, Allah korusun, — dedi kadın, — hık... vakitsiz gelip sizleri yoldan mı alıkoydum... hayırdır, Allah kardeşimi kötü gözden korusun, — diye fatiha okudu.

— Hoş geldiniz, — dedi Oftob Ayım...

— Hoş kalın, kurban olayım, hık... — dedi kadın ve Kumuş'a bakıp devam etti, — o günkü sözünüzle yoldan dönüp girmiştim. Yarın oğlum Taşkent'e gidecek; babanızın mektupları varsa... hık.

Kumuş cevap vermek yerine annesine baktı. Kızının bakışındaki manayı anlayan Oftob Ayım «göndereceğimiz mektup yoktur» diye cevap verdi. Bu sözle basık burunlu kadın sinsice Kumuş'a bakıverdi. Kumuş annesini habersiz gösterip cevap verdi:

— Babamın mektupları yok, benimki var; biraz beklemeye vaktiniz varsa yazıp verirdim.

Basık burunlunun gelişinden maksadı yalnızca bu yazılıp verilecek mektuptu. Kumuş'un ricası ona yağ gibi geldi:

— Yazıp verin, kurban olayım, sultan kız; gideceğim yerden gecikirsem de sevabı var ya, hık... — dedi. Kumuş kadına minnettar olup mektup yazmak için odasına girdi.

Yukarıda Otabek tarafından alınan mektubun gerçeği işte bu şekilde bir ihanetin sonucuydu ki, biz şimdi okuyucuyu ihanetin kahramanlarıyla tanıştıracağız.$kitap$, 758) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 29, $kitap$29. Sıtma Nöbeti Arasında$kitap$, $kitap$Saratanın ikinci günü... Margilan'ın kuzeyinde bulunan B... mahallesinin doğu yanında güneye doğru dönen dar sokağın yukarı köşesinde atının dizginini tutmuş hâlde bir delikanlı giysisine konan tozu toprağı silkeliyordu. Delikanlının epey uzak bir yoldan geldiği, kirpik ve kaşlarına, hem de yeni yeni çıkmaya başlayan sakal bıyığına konan tozlardan belliydi. Yirmi iki yaşlarında olan bu delikanlı sarı tenli, baykuş gözü gibi pörtlemiş, oynayıp yanan kırmızı gözlü, yüzüne perçinlenmiş gibi basık burunlu, alnı ne kadar dışarı çıkmışsa yüzü o kadar içeri göçmüş, kısacası biraz vakitsiz yaratılıvermiş bir mahluktu. Köşede yerden iki buçuk arşın kadar yükseklikte batıya bakacak şekilde yapılmış iki çirkin tek kanatlı kapı yüzlerine kapalı hâldeydi.

Malum delikanlı başındaki külahını eline aldı da o kapıların sağdakini açıp atıyla içeri yürüdü. Kapı fazlasıyla dar olduğu için at sıkışarak geçti; şimdi uzunca, üstü açık bir dehliz başladı. Dehlizden sonra avlu vardı. Avlunun doğu ve güney tarafları yıkılıp yarılıp yatan eski harabe binalar olup avlunun yüzü türlü çöplerle kirli, sanki yıllardan beri temizlenmemiş, süpürge görmemiş gibiydi. Avlunun ortasında bodurcak bir balık dutu bitmiş, altına kül ve başka çöpler yığılmıştı. Avlunun batı tarafında harabeliğin biraz berisinde bulunan, o dehlize dayatılıp yapılmış iki pencereli bir oda, bu odanın sırasında bir eyvan olup bununla bu avlunun ayakta duran binasının hesabı bitiyordu. Bu hanenin mutfağı olmadığı için olsa gerek o eyvanın bir köşesine ocak yapılmış. Dumanlardan eyvan dediğimiz kapkara is, sanki eyvan olduğuna yemin ediyor. Bunun üstüne ocak başındaki tabak kaşıklar, leğen ve kazanlar düzensiz bir şekilde pis yatıyor, kazanın çevresinde eşelenip duran üç dört tavuk buradaki pisliği bir kat daha artırıyordu. Eyvanın öbür yanındaki pencereden odaya girilirdi. Odanın yarısı kuru toprak — kara sıvadan ibaret olsa da başköşede yama bağlayıp parlamakta olan — kirli, yıldız gibi delik deşik, cefakeş bir ak keçe ile yüklükteki eski sandığın üstüne yığılmış bir yığın pamuğu çıkmış paçavralar yorgan yastık adını üstlerine alıyorlardı. Bir raftaki kenarı kırılmış, rengi atmış üç dört kâse ile bir kara güğümü, ikinci raftaki ömründe yıkanmamış kara bakır tepsiyi, boş çiviler gönlü için asılmış tek bir kirli sofra bezini anmakla bu avlunun bütün eşyası, malı mülkü, ev bark düzeni yazılıp bitirilmiş olurdu; köşedeki rafta katı ekmek kemirip oturan fareyi göstermeden geçilirse bu evde başka canlı bir varlık da görünmezdi. Karşıdaki saçağı düşüp ortası yıkılmış, duvarlarından kurbağa sarığı bitmiş harabe binaların orada burada görülen eski nakışlarından ve sırlarından bu ailenin önceden zengin bir hane olduğu, ama bugün fazlasıyla fakirlik içinde yaşadığı anlaşılırdı.

Delikanlı atını dut ağacına bağlayıp odaya doğru yürümüştü ki köşedeki harabe odadan, okuyucunun Kutidar'ın avlusunda gördüğü bodur kadın üstünü başını düzelterek, sanki anaların «zararlı albastı»ları gibi çirkin bir kılıkta delikanlıya doğru koşarak gelmeye başladı. Kadın delikanlıyla esenlik sorduktan sonra ikisi odaya girdiler. Delikanlı kaftanını çıkarıp odanın başköşesine fırlattı, başından külahını alıp çiviye astı. Bundan sonra ikisi de oturdular.

— Nasıl, — diye sordu kadın, — işin yolunda mı?

— Fena değil.

— Kendisi demin buradaydı. Becerip gelse iyi olur diye endişelenip oturdu. Sen gelmeden hemen önce çıkıp gitmişti.

— Eve mi gitti?

— Bilmiyorum, gelir herhalde. Kendisi de gidip gelmekten ölüyor; dün de gelip gitti, hık...

— Neden endişeleniyor?

— İşi dediğim gibi yapamazsa bütün emek dört para, diyor.

Delikanlı gülümsedikten sonra sordu:

— Bizim işler nasıl?

Bu sorudan kadının yüzüne ümitsizlik rengi girdi:

— Bilmiyorum; dosttan mı, düşmandan mı, her neyse önün açılmıyor; görücülüğe çıkmadığım günüm yok, hık... Kötü komşuyu yer yutsun; Merayim çırpıcı yumuşamış gibi olmuştu, onu da ölesice komşular caydırmışlar... Hamid Bay ise bugün nişanlarsanız yarın düğünü başlatırız diyor, hık...

Bu sözden delikanlının gözleri dönüp acayip bir renge girdi.

— Hangi komşuymuş o?

— Kuruyup gitsin, kötü komşular, hık... Ben sana hangi komşuyu tutup vereyim, hepsi de caydırıyormuş.

— Sen bana o... yu gösterip ver, hakkından geleyim onun ananın...

İkisi bu çekişmedeydiler. Dehlizden girer girmez duta bağlı kendi atından adamın geldiğini anlayan Hamid eyvandan dolaşıp girmeye sabrı dayanmayıp pencereden aşıp odaya girdi de delikanlıyla kucaklaşıp görüşmeye koyuldu. Oturur oturmaz Hamid ona sormaya başladı:

— Ee-ee-eeh, Sadık Pehlivan, işler nasıl, Taşkent'te ne haberler var?

— Ne haber olsun. Taşkent'te huzur var. Bahane ile Taşkent'i de görüverdik.

— Kapısını bulabildiniz mi?

— Buldum. Dediğiniz gibi onun kapısını Taşkent'te herkes biliyormuş.

— Öyleyse mektubu da teslim etmişsinizdir?

— Teslim ettim.

— Aferin aslanım; mektubu elinizden kim aldı?

— Bir ihtiyar.

— Yüzü uzunca, şakakları çökükçe bir ihtiyardır.

— Tıpkı kendisi.

— Mektubunu da alabildiniz mi? — dedi ve sabırsızlanıp Sadık'ın ağzına dikildi. Sadık yüzüne mağrur bir renk ve sesine zafer ahengi vererek «mektubunu da aldım» cevabını verdi. Bu cevaptan sonra Hamid'in ağzı kulaklarına varmış, Sadık'ın omzuna vurmaya başlamıştı. Sadık koynundaki mektubu çıkarırken kullandığı hileyi anlattı:

— Mektubu ihtiyara verdim de yarın Margilan'a gidiyorum, mektup verirseniz rahatça, dedim. İhtiyar biraz düşündükten sonra şimdilik mektubumuz yok, size zahmet olmazsa sabah bir uğrayıp haber alıp gider misiniz, kendiniz şu anda nerede kalıyorsunuz, diye sordu. Ben ağır gelmiş gibi düşünüverdim ve peki, dedim, kaldığım han uzak olsa da bir uğrayıp geçerim, dedim. İşin yoluna girmesine sevinip bir geceyi çayhanede geçirdim, ertesi gün söz verilen vakitte yine gittim; imanlı babam mektubu buz gibi hazırlatıp koymuş; Margilan neredesin diye bir at, bir kamçı yola düştüm.

Hamid mektubu alırken Sadık'ın omzuna vurup «sağ ol, sağ ol» deyiverdi ve: «Biz de sizin işinizin peşindeyiz» sözünü de ekleyiverdi. Mektubu açarken Hamid'in yüzünde sevinç karışık bir ciddiyet görülüyordu.

«Ümidimin yıldızı, arzumun çiçeği, hayatımın dayanağı Kumuş'uma! İmalar ve acılarla dolu mektubunuzu aldım. Mektubu yazdığınız sırada tamamen bir ateş içinde, öfke denizinde yüzdüğünüz canlanıp gözümün önünden geçtiler. Geçmekle kalmadılar, hatta bana o kadar etki ettiler ki, sanki melikesinin öfkesine uğrayan kul ne derecede aklını başından kaybederse, yapacağı işten, düşüneceği düşünceden şaşarsa, benim de şimdiki hâlim bunun yüz derece üstüne vardı. Doğrusu zehirli mektubunuzu insanca anlayamadım ve anlamaya da lüzum görmedim; çünkü öfke üstünde söylenen sözler akıllı kişilerce tartışmaya ve incelemeye layık olamaz; gulhandan sonra alevin hesabı hiçbir zaman sorulmaz. Ama mektubunuzun bir yerine ne mana vereceğimde tamamen aciz kaldım: «Önceki sözünüzle kendi hakkınızın bittiğini bile bile yine utanmadan, kızarmadan vicdansızların emrini veriyorsunuz da utanmazlığınızı bir kat daha artırıyorsunuz...» ve «Babam Taşkent'teyken bu sözü söylemeye utanmışsınız», «sanki bununla namuslu, utangaç bir delikanlı görünmek istiyorsunuz galiba?!»

Bu sözlerinizle ne demek istiyorsunuz, sağlığınız yerinde mi? Doğru, ben babanıza birlikte gidemeyeceğimi, yemekleri üç dört gün bekleyip kalacağımı bir süre söyleyemeden dolaştım ve sonunda babanız gitmek için izin istemeye başlayınca babam aracılığıyla özrümü söylettim; öyleyse bunda ne utanmazlık olsun? Sanırım sıtmanız şiddetli tutmuş görünüyor ve bu deli saçması mektubunuzu sıtma nöbeti arasında yazmışa benziyorsunuz...»

Hamid mektubun bu yerine gelince istemeden kahkaha atıverdi de «vay ahmak» deyiverdi. Basık burunlu kadın ile Sadık gülerek ona baksalar da o aldırmadan okumaya devam etti:

«Mektubu sıtma nöbeti arasında yazdığınıza tamamen kanaat ettim. Bu yüzden sizi suçlamaya hakkım yok, hem siz mazursunuz. Bu imalı ve zehirli mektubu yazmaya sizi mecbur eden, beni hilekâr tilki, ağzı kanlı kurt, utanmaz delikanlı... ve daha bir hayli mertebelere bindirilmemin baş etkeni — elbette babanızdan da duymuşsunuzdur — bugüne kadar yemekler belasıyla tutsak olmam, arzu heves kayınpederinin hasta yatmasının uğursuzluğudur. Sonunda sizin acı mektubunuzun bereketiyle bugün yemeklerin haberi de geliverdi. Siz benim bu mektubumu okuyup günahlarımı bağışladığınız sıralarda elbette ben Margilan yolunda olurum. Annenizin okuduğu beyit benim şanıma tamamen ters; çünkü anne baba arzusu hiçbir zaman yeni yarlık vazifesini göremez ve her zaman başkalarının arzu hevesi olarak kalır. Siz kendinizi toprakla bir tutmak istemişsiniz; ama ben şimdi Kumuş'la da yetinmeyip Altınbibi diye adlandırma fikrine düştüm... Varlığım muhabbetinizin alevleriyle tutuşmuş hâlde, kocanız Otabek. 26 cevza, 1265 yılı. Taşkent».

Mektubun baş tarafını okurken Hamid'in yüzünde görülen sevinç değişiklikleri mektubun sonuyla nedense yıkanmış ve sevincin yerini derin bir düşünce almış gibi oldu. Bir iki dakikalık bir düşünceden sonra Otabek'in «Siz benim bu mektubumu okuyup günahlarımı bağışladığınız sıralarda elbette ben Margilan yolunda olurum...» cümlesini gözünden geçirdi de Sadık'a sordu:

— Taşkent'ten çıkalı kaç gün oldu?

— Altı gün.

Sadık'ın cevabı onun üstündeki yükü daha da ağırlaştırmış gibi hissedilip o başını aşağı eğdi ve seyrek sakalını düzelterek düşünceye daldı. Hamid'deki bu son değişiklikten habersiz, yüklükteki paçavraları düzeltmekle uğraşıp dolaşan basık burunlu kadın Hamid'in yanına oturup çirkin bir sırıtma arasında sordu:

— Nasıl, Hamid Bay, işler yolunda mı? Paşanisa'ya artık görücülüğe gidiverelim mi?

Hamid ümitsizce başını salladı ve ağır ağır cevap verdi:

— İşimiz henüz o dereceye varmış değil; biz şimdi yalnızca görücünün yolundaki ilk engeli yıktık.

Hamid basık burunlu kadın aracılığıyla Kumuş'un mektubunu aldırmakla ilk kez gönderdiği ihanet mektubunun olağanüstü bir başarıyla sonuçlandığını sezince, Otabek'in de göğsüne el atıp yoklamak ve onun Kumuşbibi'ye olan ilişkisini öğrenip ona göre iş yürütmek için Kumuş'un mektubunu Sadık aracılığıyla Taşkent'e göndermiş; Sadık ise okuyucuya malum mektubu Otabek'e teslim edip Otabek'in Kumuş'a yazdığı mektubu da getirmişti ki, yukarıda bu mektup Hamid tarafından okunup geçti.

Otabek'in bu mektubu fazlasıyla onun Kumuş'a olan ilişkisinin hâlâ eski hâlinde kaldığını ilan ediyor ve onun kolaylıkla rakibe teslim olmayacağını söylüyordu. Bu yolda ilk adımını başarıyla atan Hamid sonrakilerin de ilki gibi gitmesi için kaygılanıyordu. Bugün yarın Otabek gelir de Kumuş ile buluşur. İhanet mektubunun kendisinin olmadığını ispat edip Hamid'in düşündüğü işi yine geriye savurur ya da büsbütün Hamid'in ümidini keser — işte bu açık, görünüp duran ihtimal değil, gerçek karşısında o şaşkın ve buna karşı tedbir düşünmekle sersemdi. O bu konuda uzun düşünüp durmadı; bir şeye karar vermiş gibi düşünceden gözünü açtı ve basık burunlu kadına dedi:

— Cennet Abla, bir nargile verin bakalım, — Cennet Abla nargile hazırlamak için kalkınca Sadık'a dedi: — Kardeşim Sadık Bay, işimiz daha pek ham.

Sadık'ın kırmızı baykuş gözleri oynayarak cevap verdi:

— Gam yemeyin, ağabey; ham ise iyice pişiririz, ölmezsek.

Sadık'ın bu cevabı Hamid'in güvenini yağlamış gibi oldu; takkesini başından alıp keçeye attıktan sonra minnettarlık ahengiyle:

— Sen ile Cennet Ablam sağ oldukça pişiririz elbette! — dedi ve Cennet Abla'nın elindeki nargileyi alıp takır tukur hazırladı ve fokur fokur sesle başlığını kıracak derecede içine çekince ağzından çıkan bölük bölük dumanlar arasında nargileyi Sadık'a uzatıp Cennet Abla'ya dedi: — Abla, siz bir kez daha Kutidar'ın evine mektup götüreceksiniz...

— Hık, canım feda olsun. Sadık'ın getirdiği mektubu mu?

Hamid güldü.

— Hayır abla; eğer bu mektubu götürürseniz bunca yaptığımız işler bir pul eder. Önceki sefer yazdırıp verdiğim gibi kendi planımıza uygun olarak Otabek'in ağzından yine birini döşetip veririm.

— Hi-hi-hi, kurban olayım, hık... Ben bu işleri nereden bileyim, Hamidcan.

— Elbette bilmezsiniz. Ama bundan sonra iyi bilmeniz gerek; azıcık yanılsanız da bütün yaptıklarımız rüzgâra uçar, ondan sonra... — birden bu yerde Hamid'in aklına kendi bir hatası geliverdi: ilk sefer Otabek'in ağzından yazdığı sahte mektubunu onun el yazısını düşünmeden göndermiş ve bugüne kadar bu sırrın Kutidar, Kumuşbibiler tarafından sezilmesinden korkup duruyordu. Şimdi bu ikinci sahte mektubu yazdırmada gerçi şu anda Otabek'in el yazısı kendi elinde olsa da yine korkusu yok değildi. Bundan sonraki mektubu son derece dikkatle örneğe bakarak yazdırmayı gönlünden geçirdi de yine bir konuda uzun uzun düşündükten sonra Sadık'a dedi:

— Kardeşim Sadık Bay, size de yine büyük bir hizmet var, farz edelim...

— Kişinin hizmetinden kaçan delikanlı değilim!

Hamid Sadık ile Cennet Abla'ya bakıverdi ve: — Öyle mi? — diye inanmamış gibi tekrar sordu; ondan olumlu cevap alınca cebini karıştırarak:

— Cennet Abla, — dedi, — Sadık yorulup karnı acıkıp gelmiş görünüyor, ben de sabahtan beri boğazıma bir şey koymadım; biz Sadık ile konuşup otururken siz şu parayla çarşıya çıkıp bir çeyrek et getirip çorba yapıverseniz.

Cennet Abla peçesini örtüp ete gitti; sonra Hamid Sadık'a tekrar sordu:

— Kişinin hizmetinden kaçan delikanlı değilim, deyin bakalım?

Nedense Hamid Sadık'ın tekrar tekrar «kaçan adam değilim, denemeden hizmetinizi söyleyin» demesine inanmıyordu. Sonunda:

— Farz edelim size buyuracağım hizmet bugüne kadar yaptığınız işlerden tamamen başka ve ağır olursa? — dedi. Sadık Hamid'in maksadını anlamış gibi oldu ve düşünmeden:

— Adam öldürmek mi? — diye sordu. Hamid Sadık'a inanmamış hâlde bir dakika kadar bakıp durdu, sonra çevresine göz gezdirdikten sonra şaka yollu:

— Farz edelim adam öldürmek olsa? — diye sordu.

— Bugüne kadar ikisini yerleştirdim, üçüncüye geçse ne olur? — dedi Sadık ve mağrurca gülüverdi. Bu sözden sonra Hamid üstündeki yükü atmış gibi nefes alıvermişti.

— Ben kişinin hizmetini unutacak delikanlı değilim, — dedi Hamid ve devam etti, — erkek için erkekliğim, kötü için kötülüğüm var; farz edelim bu hizmeti yerine getirmeyi üstlenirsen, yeminle söylüyorum ki servetimin yarısı senin olsun!

Sadık oturduğu yerden elini Hamid'e uzatıp «dönmez misiniz?» diye sordu. Hamid elini alıp «söz de bir, Allah da bir» cevabını verdi. Bu günün ertesinden itibaren Sadık Kutidar'ın kapısının önü çevresinde Otabek'i bekleyecek, o gelip dehlize girdi mi arkasından gidip onun işini bitirecekti. Sadık'ın fikrince bu işi kapı dışında yapmak uygunsa da nedense Hamid buna razı olmayıp Kutidar'ın uzun karanlık dehlizini uygun bulmuştu. Sadık'ın «ne zaman gelecekmiş?» sorusuna:

— Elbette şehrin kapısı sabah açılıp akşamla kapanır; sanırım sabah Hokand'dan çıkarsa ikindi vakitlerinde Margilan'a girer, — dedi ve sözün sonunda arada konuşulup geçen şartı yine pekiştirdi.

— İyi düşün, Sadık. Allah korusun ele düşersen, sorgu sırasında suçu yalnız kendi boynuna alıp araya beni karıştırmayacaksın.

— İçiniz rahat olsun; Sadık dediğiniz böyle alçaklığı celladın elinde bile yapmaz, Allah aşkına.

— Ondan sonra ikinci şart: bu sır yalnızca ikimizin arasında kalacak; kendin de sezmişsindir ki Cennet Abla'yı ete uğraştırmam onu da bu sırrın dışında tutmak içindi.

— Gönlünüzü benden pek tok tutun, ağabey! Afgan hançerinizi vereceğim demiştiniz ya?

— Çorba pişene kadar getiririm, — dedi Hamid ve gitti.$kitap$, 863) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 30, $kitap$30. Kovuluş$kitap$, $kitap$Üçüncü günden beri Kutidar'ın kapısının çevresinden Sadık ayrılmıyordu... Şimdi akşam saat yedi olduğu için bugün de onun gelmeyeceğine karar vermiş ve gitmeye hazırlanıyordu; ama uzaktan gelen bir atlı görse belki o olmasın diye yine bekleyip kalıyordu. Durumu öğrenmek için olsa gerek, Hamid de atına yan oturup geçip gitti. Soru nazarıyla bakmıştı; Sadık başını sallayarak cevap verdi. Sonunda Kutidar da her günkü vakitte çarşıdan dönüp evine girdi. Vakit akşama yaklaştığından tek tük dükkânlar da kapanmış, gelip geçenler de seyrekleşmişti. Bunca beklemenin on dakikası diye olsa gerek, o hâlâ bu civarda dolaşıp duruyordu.

Pabuççular çarşısının doğuya doğru uzanan sokağının başından bir sürü delikanlı buna doğru geliyordu. Başta o gelenleri tanımamıştı; delikanlılar yaklaşınca kendi arkadaşları olduğunu anlayıp tedirgin olmaya başladı. Kendini onlardan gizlemek için Kutidar'ın dehlizine yönelmişti ki delikanlılardan biri: «Burada Sadık ne yapıp dolaşıyor» deyiverdi; ikinci delikanlı «Sadık Bay, Sadık Bay!» diye çağırmaya koyuldu ve bununla Sadık döndüğü yerde durup kalmaya mecbur oldu.

— Niye burada değirmencinin işsiz kalmış eşeği gibi büzülüp oturuyorsun, Sadık? — dedi bir delikanlı. Ötekiler bunun sözüne güldüler. Sadık da gülmeye katılıp delikanlıların yanına geldi.

— Birinde işim vardı, onu bekleyip oturuyorum.

— Sadık, — dedi o delikanlı ve Sadık'tan «ha» cevabını alınca, — burnun mu Risolat Teyzemin ekmek yastığı? — dedi. Delikanlılar yine sokağı ayağa kaldırarak gülüşüverdiler.

— Yürü, eğlenceye!

— Ne eğlencesine?

— Şamşadbek'in eğlencesine; daha Şamşadbek'in düğününden haberin yok mu? Yürü Sadık yeğenim; suratın mı, doluya kalmış tezek mi?

Sadık tereddütle cevap verdi:

— Ben biraz sonra giderim.

— Eh, alçak, — dedi delikanlı ve arktan sıçrayıp Sadık'ın yanına geçti. — Andican'daki Kaymakhan da gelmiş; Cemşid eğlencesi desene; yürü! — Delikanlı Sadık'ı sürüklemeye başladı. Ötekiler de onun arkasından ittiler. Sadık arkadaşlarının zoru altında çaresiz gitse de öte yandan beklediğinin bugün de gelmeyeceğine kararı yok değildi. On on beş adımdan sonra arkadaşlarına ittirmeden kendi isteğiyle yürümeye başladı. Sokağın güneyine doğru gidiyorlardı. Aradaki batıya doğru uzanan sokağı da geçip dosdoğru ilerlemeye başlamışlardı ki uzaktan at koşturup bu tarafa gelen atlıyı gören Sadık sokağın ortasında durdu. O yumruğu kuvvetli delikanlı onu bir dürttü de: «Yürü, yürü, it yavrusu, delirdin mi?» diye sürüklemeye başladı; ötekiler de ona dört bir yandan sığırcık gibi yapıştılar. Böylece «zavallı» Sadık'ı kendi hâline bırakmadan sokaktan epeyce öteye sürükleyip götürdüler. Onlar bu sokaktan otuz kırk adım uzaklaşmışlardı ki o uzaktan görülen atlı doru rahvanını şakırdatarak büyük sokağa çıktı ve delikanlıların geldiği tarafa — kuzeye döndü. Sadık giderken atlıya dönüp baktı. Hasanali'den mektup almaya gittiğinde ahırda gördüğü kara doru atı tanıdığı an koltuğuna girmiş baş belasından kurtulmaya çabaladı; ama hakkından gelemeyince gözlerini yırtıcılar gibi pörtletip koltuğundaki canlı kelepçeye «it emmiş deyyus!» dedi...

Oradan buradan akşam ezanı duyulmaya başlamıştı. Malum atlı Kutidar'ın kapısında atını durdurdu da sağ ayağını üzengiden çekti. Tam o sırada akşam namazını kaçırmamak için acele ederek Kutidar da dehlizden çıkıp geldi. Atını sokağın ortasında bırakıp kayınpederiyle görüşmek için koşan güveyinin önünde namazını da unutan Kutidar tir tir titreyerek durmuştu. Görüşmek için kendisine uzatılan eli boş havada bırakıp kapısının yanına gitti. Böyle bir muamele karşısında Otabek'in ne hâlde kaldığı açıklamaya pek muhtaç olmasa gerek. O durduğu yerde kazık gibi çakılıp kalmıştı. Kutidar'ın yanına yürümeyi de bilmiyor, konuşmaya da dili varmıyordu.

— Bu ne hareket, baba?

Kutidar titrek ve heyecanlı bir sesle:

— Utanmaza benim evimde yer yok, utanmazla konuşmaya da takatim yok... Gidin, benim kapımın yanında durmayın! — dedi de kendini içeri attı ve kapıyı kapatıp şıkır şıkır zincirini bağlamaya başladı...

Otabek aklını başına toplayıp çakıldığı yerden kımıldadığında akşam namazı kılınıp bitmiş, insanlar evlerine dönmeye başlamışlardı. O makine gibi gelip atına bindi ve «deh» dedi, ama at kımıldamadı. İki üç kamçıdan sonra söğüde bağlanmış dizgin şart diye kopunca, demin yürüyüp giden atını gelip geçenlerden birinin bağlayıp durduğunu hatırladı. «Deh» dedi. At sokağın doğusuna doğru gitti.

Bu gidişte onun aklının başında olduğunu söylemek zor; bu yüzden atın başını nereye doğru çevirdiği de belli değil; belki ona şimdi at yürüse yeter. At sokağın ayrıldığı yere varıp «şimdi nereye gidelim» der gibi durmuştu ki sahibi yine «deh» diye cevap verdi. At kuzeye doğru döndü. Bu sokakla uzun süre yürüyünce altıncı bölümde okuyucuyla tanıştırılan B... mahallesine çıkıp at yine hangi tarafa yürüyeceğini sorarak durdu.

— Deh.

At sokağın doğusuna yürüyüp okuyucuya malum köşedeki iki kapıdan da yine kuzeye dönerek dar sokak boyunca uzun süre gitti. Vakit yatsıya yaklaştığından karanlık iyice çökmüştü. At bu seferki duruşunda sahibinin deh dehine de sırt verip direndi ve Otabek gözünü açıp yola bakmaya mecbur oldu. Atın dar sokağın sonuna varıp yolsuzluktan durduğunu anlayınca geçen işlerden kendine hesap vermeye başladı. Kayınpederinin kapısında atını yola saldığını biraz hatırlasa da başkasını bilmiyordu. Her hâlde Margilan'ın kenarındaki bir çıkmaz sokakta ve büyük bir kapının yanında durduğunu anladı. Atın başını çevirmeyi de çevirmemeyi de bilmeden biraz düşünüp durdu. O düşünüp dururken kapının içinden iki kişinin vedalaşıp ayrıldıkları seziliyordu. İçerideki ayak sesi kapıya yaklaşınca o çıkana engel olmamak için atının başını kenara çevirdi. Otabek'in durduğu yer dört taraftaki binalarla iyice karanlıktı; bu yüzden kapıdan çıkanın yalnızca başındaki ak sarığından başkası göze ilişmiyordu. Çıkan kapının yanında duran atlıdan ürktü mü yoksa kendiliğinden mi sordu:

— Kim duruyor atta?

— Ben, — dedi Otabek ve kendi mantıksız cevabından tedirgin olup düzgün bir cevap vermeye ağzını açmıştı ki çıkan «siz kimsiniz?» sorusuyla onu durduruverdi.

— Ben... bir garip yolcu, — diye cevap verdi de nedense damlamaya can atan gözyaşını güçle durdurup kaldı. — Margilan'a akşam vakti girmiştim, gideceğim yeri bulamayıp yolumu şaşırdım...

— Haydi öyleyse, buyurun bize, misafir, — söyleyenin söz ahenginden arkadaşlık kokusu gelip Otabek'in burnuna vursa da:

— Sağ olun, ağabey, — dedi; ama onun bu sözü de yersiz düşmüştü.

— Kendiniz yolumu şaşırdım dediniz ya, daha nereye gitmek istiyorsunuz?

— Size ağır gelmezse...

— Ağırlığı yok, buyurun, — dedi ve öne düşüp Otabek'e yol gösterdi: — Ben de sizin gibi bir garip.

Otabek adamın arkasından gitti; önlü arkalı konuşmadan sokağın aşağısına doğru gidiyorlardı. Epeyce yürüdükten sonra yol gösteren «atınıza da yer var» deyiverdi. Otabek cevap vermedi. Bu şekilde sözsüzce sokağın dönemecine vardılar da adam Otabek'e durmasını söyledi; kendisi aceleyle okuyucuya malum Cennet Abla'nın kapısının sol tarafındaki ikinci kapıyı açmak için kilidi yokladı. Kapıyı açar açmaz:

— Attan inin, misafir, — dedi ve atı Otabek'in elinden alınca, — siz heybenizi alıp dehlizden dosdoğru giriverin, — dedi. Otabek heybeyi yüklenip kapıdan girdi, üstü kapalı kapkaranlık dehlizden geçip oldukça büyük bir avluya çıktı ve heybeyi avlunun ortasına götürüp koydu. Adam atı köşedeki üstü kapalı yemliğe mi, sekiye mi bağladıktan sonra gelip heybeyi aldı.

— Haydi eyvana, — diye yol gösterdi. Adam Otabek'i oturttuktan sonra raftan toprak bir tabak ile kavı alıp çakmak çaktı. Şam yakıldı. Bu adam kırk yaşlarında, kansız yüzlü, seyrekçe sakallı, koyun gözlü, uzun süre medrese riyazeti çekmişe benzer, kuru, uzun boylu bir adamdı. Eyvanın kilim ve eşyalarında pek zenginlik görülmese de sağlam, temiz, kir bulaştırılmamış bir şekilde toplanmış olmasından sahibinin rint tabiatlı olduğuna şahitlik ediyordu. Eyvanın sol tarafında görülen bir kapıyla oda mı, hücre mi, bir şeyin varlığı belli oluyordu.

Ev sahibi Otabek'i iyice göz ucuyla süzdükten sonra sordu:

— Karnınız elbette açtır, misafir? — Otabek'ten cevap beklemeden kendisi hükmü de veriverdi. — Yolla elbette acıkmışsınızdır; havuç soğan ve etlerim hepsi hazır, yalnızca ocağa ateş yaksam yeter; kendim de daha yemek yemedim; çok değil azıcık, bir tutamcık yaparım. — Otabek'in özrüne kulak vermeden pilava girişti. Otabek artık geçen işleri gözünün önünden geçirmeye başlamıştı. Bugünkü beş dakika içinde olup geçen olayı hiçbir şekilde beynine sığdıramıyor, gerçekten olmuş bir iş diye düşünmeye aklı yatmıyordu. Ama kulaklarının dibinde demin söylenen «Utanmaza benim evimde yer yok... Gidin, kapımın yanında durmayın!» sözünün yankısı ne olursa olsun ona bir gerçeği açıkça söylüyor, nefsinde hissedilen horlanma ve heyecan bunu onaylıyordu; yalnız bu da değil, yüzüne kapanan kapının, şıkır şıkır bağlanan zincirin sesi de bu gerçeği pekiştiriyordu. Bundan sonra Kumuş'un zehirli bilmece mektubu bir kez gözünün önünden geçip gitti. Mektuptaki anlaşılması zor nükte ve işaretler yine bir kez zehir saçıp geçmiş gibi oldular. Ama bunların hepsini toplayıp apaçık bir sonuç çıkarma gücünden aciz, sanki sıtma sırasında olan tutarsız, bağlantısız, sayıklama hâlini yaşayıp işleri birbirine bağlayamıyordu. Ama şu anda ona en açık etki eden şey: «Gidin, kapımın yanında durmayın!» cümlesiydi; dalgalanmış izzetinefsi, her zaman «kara ahu gözleri» görmeye alışmış yürek gözünü horluk perdesiyle gizlemeye çabalıyordu. Gerçekten de doğup yalnız nazlılıkla büyüyen, hayatın kaba muamelesine yabancı, yalnız onun tatlı sözlerini dinleyip gelen Otabek'e bu horlanma yaşayıştan ilk darbeydi. Bu yüzden Kumuş'a bağışlanmış yürek düğümünü çözülmüş hâlde görüyordu; sanki inci bağlanmış harir mendil hırsızlıktan sonra ayak altlarında bomboş yatıyor ve sahibi o çalınan mücevherlerin acısını çekip duruyor gibiydi.

Ev sahibi pilava havuç basıp Otabek'in yanına geldi; o öteki hislerini ve düşüncelerini geçici olarak unutup kendini toparladı. Ev sahibi Otabek'in yanına otururken sordu:

— Nerelisiniz, misafir?

— Taşkent'ten, molla ağabey.

— Adınız?

Otabek alnını kaşıdıktan sonra cevap verdi:

— Şakirbek...

— Margilan'a ilk gelişiniz mi?

— İlk gelişim...

— Ticaret yüzünden gelmişsinizdir? — ev sahibi Otabek'i kılığından ve üstünden başından tüccara benzetmişti.

— Hayır... Ben aslında Hokand'a gelmiştim; ama Margilan'da babamın tanıdıklarından birinde biraz alacağımız olup bu kişiyle görüşüp gideyim diye Margilan'a geçmiştim, — Otabek kendi yalan söylemesinden tedirgin olup biraz durdu, — bu kişinin nerede oturduğu bana açıkça belli değildi ve Margilan'da başka tanıdığım olmadığından ve vaktin geç olmasından yolumu şaşırdım...

Ev sahibi güldü:

— Kısmetten kaçılmaz, Şakirbek; bu gece bana misafir olmanız varmış. Görüşeceğiniz kişinin adı ne?

— Kâmil Bay...

Ev sahibi düşünüp durdu da:

— Bizim buralarda böyle bir kişi yok, belki öbür semttedir, — dedi ve kalkıp pilavına doğru gitti. Otabek kendi kıpkırmızı yalanından vicdanı önünde kızardı. Ama o bir yandan buna mecburdu da; çünkü onun Kutidar ile hapsedilip ölüme mahkûm edilme hikâyesi bütün Margilan'da meşhur olup gerçek adını gizlemeden söylediğinde belki başka sırları da açmak gerekecekti. Ev sahibi kazanın yanına gidince o da yerinden kalkıp avluya indi. Eyvanın öbür yanıyla doğuya doğru girilen bir dehliz aracılığıyla bir bahçeye mi, meydana mı çıkıldığını anlayıp o tarafa yürüdü ve küçükçe bir meyveliğe çıktı. Gecenin karanlığı üstüne meyvelerin sık yaprakları da eklenip bu meydan bilhassa Otabek'in şimdiki gönlüne yakın geliyordu. Onun gönül meyvesi bugünkü kara olayla nasıl sarılıp kaybolup gittiyse, buradaki ağaçlar da kendi meyvelerini gece rengiyle boyayıp yeşil yapraklarıyla gömmüşlerdi; yani burada yetişen ağaçlar ne meyve veriyor — ayırt etmek zordu. O bu karanlıklıkla kaynaşıp gitmiş gibi ve karanlığın kucağına girip gidiyormuş gibi meyveliğin içerisine yürüyüp gitti. Ve sonunda dalları bağrına sarkıp düşmüş bir ağacın altına oturdu ve bu oturuşta uzun süre donup kalmış gibi hareketsizdi. On beş dakika kadar sonra içine yel hapsolmuş körük gibi üff edince yerinden kalktı. Bahçenin batısıyla harabe binaların yanından yürüdü.

Otabek eyvana döndüğünde ev sahibi pilavı demleyip bitirip eyvanda bekleyip oturuyordu.

— Atınıza biraz mısır verdim.

— Sağ olun, molla ağabey, — dedi Otabek. Ev sahibi bir şey söylemek istiyor gibi olsa da tedirgin bir şekilde Otabek'e dik dik bakıyordu.

— Mesleğim dokumacılık, Şakirbek, — dedi ev sahibi. Otabek sözün bitmediğini anlayıp onun ağzına bakıp duruyordu:

— Hep nemde oturup çalıştığımdan mı yoksa kendi tabiatımda zayıflık mı var, her neyse çoktan beri dermansızlık çekip dolaşıyorum, — dedi ve devam etti, — ara sıra göğsüm de ağrıyıverir. Yakınlarda tabiplere göstermiştim; kanınız az, kımız için, yemekten önce maviz tüketin, diye öğüt verdiler. Onların öğüdü uyarınca üç dört gün kımız ve maviz tüketip baktım; gerçekten de bir hayli faydası da görüldü. Size bunu anlatıp şunu söylemek istiyorum ki pilavdan önce bir iki kâse maviz içiversem elbette buna sizin itirazınız olmaz, değil mi? — dedi ve güldü.

— Ne itirazım olsun, siz mazursunuz.

Ev sahibi sırıtmış hâlde hücreye girip kendi deyişince şarap değil, bir testicik mavizi (kuru üzümden yapılan içkiyi) alıp çıktı; raftan kâse alınca gelip Otabek'in yanına oturdu. Mavizi kâseye şırıldatarak dökerken misafire yan gözle bakıp gülümseyiverdi.

— Sizin de içtiğiniz var mı?

— Hayır.

Doğrusu da Otabek içkiden şiddetle tiksinir ve bugüne kadar şarabı kendine düşman gibi görüp gelirdi. Ev sahibi doldurduğu kâseyi yudumlayıp bitirince belli etmeden ürperiverdi ve:

— Kesin içmediniz mi? — diye yine sordu; Otabek başını sallamakla yetindi.

— Ciddi bir özür olmadıkça içmemek de makul, — dedi ve ikinci kâseyi doldururken devam etti, — ama bu şey bir yandan insanın sağlığına fayda verirse, öbür yandan hayatın keder ve acılarını da unutturuyormuş. Başıma ölünceye kadar unutamayacağım keder hasretler düştü, Şakirbek. Bilhassa son yıllarda kendime hiçbir yerden avuntu bulamayıp sonunda bu acı suyla avunacak hâle geldim, — dedi ve uzun bir nefes alıp doldurduğu kâseyi önüne koydu. İkisi de bir süre sessiz kaldılar. O ikinci kâseyi içince Otabek'i dikkatle süzdü.

— Yanılmıyorsam siz de biraz kederli görünüyorsunuz misafir; bir kâse içiverir misiniz?

— Sağ olun, molla ağabey, — dedi Otabek; ama kendinde tarifi söylenip geçen şeye bir ihtiyaç hissetmeye başlamış ve kendini de mazurlar sırasına koymak üzereydi. Onun bu hâlini ev sahibi sezdi mi yoksa denemek mi istedi, her neyse üçüncü kâseyi doldurup Otabek'e uzattı:

— Elimi geri çevirmeyin, misafir. İkimiz de mazur görünüyoruz.

Otabek özrünü söyleyip kâseyi almadan durmuştu ki o da kâseyi uzatmış hâlde gülüp durdu.

— Ben mavizi tamamen şerî olarak hazırlarım; geçen gün mahallemizin ahundu da helal olduğuna fetva verip gitti.

Otabek kâseyi almaya mecbur oldu. Ev sahibinin dediği gibi maviz pek berrak, iyi demlenmiş yeşil çay gibi saftı. Kâseye uzun süre bakıp durmadan içiverdi de. Aç karnına düşen keskin içki vıj diye mideyi kaynattı da boğazının altını yakmaya başladı. Otabek'e ilk kâseyi içirdikten sonra ev sahibi pilavı tabağa koymaya gitti.$kitap$, 869) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 31, $kitap$31. Baht ve Bahtsızlık$kitap$, $kitap$Pilavı tabağa koyup getirince misafiri pilava davet etmeden önce yine raftaki testiyi alıp bir kâse doldurdu ve Otabek'e uzattı.

— İçin bunu da, sonra pilavı yeriz, — dedi. Bu kez pek sıkıştırmak gerekmedi; ilk kâseyle onun gözlerinin önü karıncalanmaya ve kendinde bir hafiflik hissetmeye başlamıştı ve bu ikinci kâse sanki «beni içersen daha da hafiflersin» diyordu. Otabek'in ikinci kâsesinden sonra pilava oturdular. Tek bir «tane»nin sindirilmesini bile hayal etmeyen onun midesi art arda düşen lokmaları itirazsız kabul ediyordu. Böyle bir iştahı belki o ömründe ilk kez görmüştü. Yemek arasında ev sahibinin sorduğu sorulara iyi cevap verdiği gibi kendisi de bazı sözleri dokuyuveriyor; demincek az konuşmalarının yerini gevezelik olmasa da ılımlı bir hâl almıştı.

Pilavdan sonra tabak ve sofrayı toplayan ev sahibine sarhoş ve kızarmış gözleriyle uzun uzun bakıverdi. Bu bakış ona minnettarlık ve teşekkür bakışıydı. Ev sahibi Otabek'in yanına iki yastık getirip koydu ve birini kendi yanına da aldı.

— Uzanın, bey, — dedi ve önce kendisi uzandı. Otabek de ona uydu. İkisinin arasındaki şam rüzgârla oynaşarak ışık serpiyor, ikisi de sözleşmiş gibi şama göz dikip bir düşünceye dalmış gibi görünüyorlardı. Bir süre sonra ev sahibi gözünü şamdan aldı ve yan gözle Otabek'i süzdükten sonra sordu:

— Evli misiniz, bey?

Otabek'in sarhoşluğu ağır mıydı yoksa sözü anlayamadı mı, her neyse o anda cevap veremedi.

— Evliyim.

Soran biraz durduktan sonra yine sordu:

— Karınıza muhabbetiniz var mı?

Otabek bu soru karşısında sersemlemiş gibi oldu; gerçekten de araya ağır bir soru düşmüştü; belli etmeden üfleyiverdi.

— Muhabbetim yok.

— İyiymiş, — dedi ev sahibi. Otabek onun bu sözünü anlayamayıp «niye?» der gibi bakıp duruyordu.

— Sözüme şaştınız galiba?

— Hayır, — dedi Otabek; ama onun şaşkınlığı ev sahibine açıkça görünüyordu.

— Belki muhabbet bahtlı kişiler için iyidir; ama kendi tecrübeme göre bahtsız kişi için bedbahtlıktır. Mesela siz eğer gerçekten de karınıza muhabbetsizseniz, kendiniz de itiraf edebilirsiniz: eve girseniz karınız var gibi, sokağa çıksanız yok gibi; yani size karının ağırlığı da hafifliği de bir. Öyle değil mi?

— Öyle, — dedi Otabek; ama muhabbet hakkında söylenen bu sözler onun sarhoş gözünü açar gibi oldular.

Ev sahibi devam etti:

— Ben bu sözleri kendi hâlime göre söylüyorum; belki yanılırım, — dedi ve uzun bir nefes alınca sordu: — Siz evlenirken kendiniz beğenerek mi evlendiniz yoksa aradakilerin beğenmesiyle mi?

Otabek soranın ne maksadı olduğunu anlamadı.

— Annemin beğenmesiyle.

— Aferin, — dedi ev sahibi ve, — bence bütün bela kendin görüp sevip evlenmekte, — dedi ve dinleyenin beklemediği yerde susuverdi. Otabek, bir gömleği kendinden önce yırtmış kişi hakkında sanki kendi macerasının eski tarihini düşünmeye başlamış, karşısında oturanı da kayınpederinin kapısından kovulmuş biri olarak görmüştü. Kayınpederin seni de mi kovdu demese de buna yakın olan «sevdiğiniz kadın sizi bırakıp mı gitti?» sorusunu sordu. Ev sahibi başını salladı:

— Bırakıp gitmeye — gitti; ama kendi isteğiyle değil, — dedi. Otabek bu sözden sonra bunun da kayınpederi ya da kayınvalidesi tarafından zulüm gördüğüne inanmıştı.

— Kötü adamın yüzü kurusun, — deyiverdi; bu söz ev sahibine anlaşılır olmadı galiba, Otabek'e soru nazarıyla baktı.

— Gevezelik olsa da başımdan geçenleri anlatayım mı, misafir? — dedi.

Kendi macerasıyla farksız gibi görünen bu hikâyeyi dinlemeye onun hevesi artmıştı:

— Siz anlatmasanız da ben anlattırmak isteyip duruyordum.

— Benim maceramda sizin beklediğiniz tuhaflık yok. Ama öyle olsa da anlatayım, — dedi ve yastığı göğsüne koyunca hikâyesine başladı:

— Ben aslen Hokandlıyım. Anne babamdan küçükken yetim kalıp dayımın elinde büyüdüm. Yaşım 17-18'lere varınca kendi günüm kendime kaldı; bir arkadaşımın öğüdüyle bundan yirmi yıl önce Margilan'a gelip bugünkü ustamın babasına dokumacılık sanatına çırak girdim. Dört yıl kadar yaptığım hizmetten sonra o ustanın yanında kalfa olarak çalışmaya başladım. Başka delikanlılar gibi fazla yersiz harcamalarım olmadığı için kısa zamanda üç dört altın paralı da oldum. İşime ihlasla baktığım için benim dokuduğum işler başkalarınınkinden kıymetli geçer ve halk arasında da adım «Küçük Usta Alim» olarak şöhret bulmuştu. Malumdur ki dokumacıların yanına çoğunlukla kadınlar kızlar gelip yeni desen arayıp dolaşırlar. Benim dokuduğum işler ve çıkardığım desenler herkese makbul, bilhassa kadınlar kızlar arasında meşhur olup her zaman dokuma dükkânımın yanından kadınlar kızlar ayrılmazdı.

Günlerden bir gün henüz erkekten kaçacak yaşa gelmemiş on üç on dört yaşlarında tombulcuk bir kız gelip benim çıkardığım yeni desenli ipekliden istedi. Kızın istediği desen dokunup satılıp gitmişti. Bu yüzden «yok» diye cevap verdim. Kız gözlerini fıldır fıldır oynatarak durup «benim için dokuyup veremez misiniz?» diye sordu. Ben kızın yüzüne bakıp «mümkün değil abla, bir elbiselik ipekli için desen boyamak ağır» dedim. Kız sözü döndürüp benden söz almaya çabalıyordu. Ben söz arasında yine ona bakıverdim. Yanımdaki kalfalardan biri kızdan yana olup «dokuyun usta, ablayı üzmeyin!» deyiverdi. Üçüncü bakışta kendimde kıza karşı bir yakınlık hissetmiş, ona uzun uzun bakıp kalmaya mecbur olmuştum. Gerçi kızın söylediği deseni hazırlamak ağır olsa da bir güç etkisiyle o kıza söz veriverdim. O çıkıp gidince nasıl bir söz verdiğimi düşünüp söz günü gelirse dokuyamadım derim, sözünü gönlümden geçirdim; ama kızın günahsız oynayıp duran kara gözleri, kırmızı elma gibi damar damar yanakları hâlâ gözümün önünde görünüp duruyor ve «benim için dokuyup veremez misiniz?» sözü kulağımın dibinde tekrar söyleniyor gibi oluyordu.

Birkaç gün böyle tereddütle dolaştıktan sonra sonunda kendime anlaşılmaz bir sevk altında sözümü yerine getirmeye de başlamışım; bir elbiselik ipekli için otuz elbiselik olacak ipeği boyamak, çözgü, atkı, makara zahmetleri gözüme hiç görünmemiş. Sözümden iki gün önce ipekliyi dokuyup onun geleceği yolu gözlüyordum; o gelmiyordu. Sonunda söz günü de gelip geçti, gelmedi. Size şunu da söyleyeyim ki bir kez gördüğünüz kişinin yüzünü elbette uzun süre hatırınızda tutamazsınız; ama bu kız hakkında ben tamamen başka bir hâlde oldum: öyle ki onun kaşını, gözünü, rengini, bebek gibi boyunu gözümün önünde tuta tuta tamamen bir yıllık tanışlar gibi olmuşum. Onun ses tonları kulağımın hafızasında o kadar iyi saklanmamış olsa da «benim için dokuyup veremez misiniz?» sözünü demin duymuş gibi oluyordum.

Söz gününden üç dört gün geçmişse de hâlâ o gelmiyordu. Ben onun sokağını sormadığıma üzülüyordum. Çünkü ipekliyi kendim götürüp vermeye de artık hazırlanmıştım. Bu bekleme günlerimde nedense yanımdaki kalfa çıraklarla olan muamelelerim de değişmeye başlamış, yani sözlerim kaba ve sert olmaya dönmüş; sanki bununla Ali'nin öcünü Veli'den alıyordum. Sonunda sözün beşinci günü kız geldi. Kızı görür görmez ben var mı yok mu hâlinde kalmış, bir süre benim için söz bulmak bile zorlaşmıştı. Kız ipekliyi sormadan bana bakıp duruyordu. Onun minnettarlığını yalnızca ipekliyle almak istediğim için bu hâl bana ağır geldi. «Niye söz verdiğiniz gün gelmediniz?» dedim. Kız tedirgin olup günahkârlar gibi gözünü yere dikmiş hâlde sordu:

— İpekliyi satıp gönderdiniz mi?

Yanıma koyup oturduğum ipekliyi kıza uzattım. O ipeklinin arkasını önünü çevirip baktı ve: «İyi dokumuşsunuz» deyip bana ümitsizce bakıverdi. İpekliyi bana verip elindeki ufak paraları önüme döktü.

— İpekliniz kaç para?

Ben cevap yerine paraları sayıp çıktım; bir tane altmış pullu tengesinden başkası bir pullu, beş pullu pas basmış bozukluklar olup uzun zamandan beri biriktirilip geldiği belliydi. Verdiği paranın ipeklinin yarı fiyatını ancak karşılayıp karşılamadığını söyledim.

— Daha ne kadar gerek? — diye sordu.

— Üç tenge, — dedim. Kızın düşünceli yüzünü yine keder bastı. Ben onun yüzünde büyük güzel kızlarda görülen bir ululuk seyrediyor ve onun sözünde duramamasının sırrını anlıyordum. Bu genç meleği bu hâlde bırakmaya gönlüm razı olmadı ve dedim:

— Kalanını ne zaman getirirsiniz?

Buna da çabuk cevap vermedi ve cevapsızlıkla yine kendi hâlini bana arz eder gibi oldu.

— Para bulunca getirir misiniz? — dedim de onun cevabını beklemeden eline ipekliyi tutuşturdum. Kız bana inanmamaya başlamıştı:

— Bana güveniyor musunuz?

Ben güvenimi söyleyip durmadım:

— Eviniz nerede?

— Ç... mahallesinde.

— Kimin kızısınız?

— Şerif Tüfekçi'nin kızıyım.

— Babanız yaşlandı mı?

— Öldü. Annem var.

— Ağabeyiniz yok mu?

— Yok. Bir küçük erkek kardeşim var.

— Adınız ne?

— Saadet.

Bundan sonra Saadet'i ipekliyle gönderiverdim. Saadet benim bu işime inanmadan çıkıp gitti. Kalfa çıraklar: «Pek iyisiniz ya, usta» diye bana iğneli söz attılar. Ama ben Saadet için her ağırlığı taşıyacakmış gibi görünüyordum...

Ev sahibi olan Usta Alim hikâyesini durdurup Otabek'ten sordu:

— Hikâyem uzayıp gitti galiba, sıkıldınız mı?

Otabek onu fazlasıyla bir dikkatle dinliyordu; sarhoşça:

— Anlatın siz, — dedi.

Usta Alim devam etti:

— Bana üç tengenin önemi yoktu. Ama Saadet ile bağlantıda kalmam için bu üç tenge bin tengenin işini görüyordu. Aradan on günü geçirip üç tenge bahanesiyle Saadet'in evine gittim. Saadet teyzesinin evine gitmiş; annesine kendimi tanıtıp duvar arkasından epeyce konuştuk: kocası ölüp erkeksiz kaldığından, iplik eğirip geçindiğinden ve kızının danışmadan ipekli ısmarladığından dert yanıp durdu; sözünün sonunda bir hafta daha bekleyip durmamı rica etti. Bir haftadan sonra bağlantıyı kesmek benim takatimi kurutacağı için işi başka bir planla yürütmek isteyip dedim: — Kendiniz iplik eğirip geçiniyorsanız size üç tenge değil üç pul vermek bile ağırmış; eğer size uygun gelirse gönlüme bir söz geliyor; şöyle ki, siz erkeksiz olduğunuz gibi ben de anne babasız yalnız bir delikanlıyım... Çoğu zaman çamaşır yıkatma ve yırtık yama yüzünden zorlanıyorum. O sizdeki para karşılığında bir süre çamaşırıma bakıp yırtığımı yamayıp verirseniz nasıl olur... Kocakarı bu sözümü memnuniyetle kabul etti ve ertesi gün çamaşırlarımı getirmesi için Saadet'i göndermek istedi. Böylece bugün bağlantıyı iyi bir temele kurup döndüm. Ertesi gün Saadet gelip çamaşırlarımı alıp gitti. Üç gün sonra yıkanmış çamaşırları getirip dokuma dükkânımın yanında epeyce bakıp oturdu. Ben onun gelmesi için her haftanın perşembe gününü belirledim. Günden güne Saadet'e daha sıkı bağlandığımı anlıyor, perşembeyi bayram gibi karşılıyordum. Aradan üç dört hafta geçince eline «annene götürüp ver» diye yirmi otuz bozukluk para da verdim. Saadet ile ilişki kurmamın dördüncü ayında ramazan bayramı geldi. Fıtır sadakası bahanesiyle Saadet için sekiz arşın han atlası, annesi ile kardeşine bezden gömlek yaptırıp Saadetlerin evine kendim çağırıp gittim. Saadet beni dehlizden karşıladı ve günahsızca elimden tutup içeri götürdü. Ben: — Saadet, aklını mı yedin, annen benden kaçmaz mı? — dedim. Saadet çekmeye devam edip:

— Kaçmaz; kendisi bana usta ağabeyin gelirse kaçmam, demiş.

Ben Saadet'in rehberliğiyle içeri girdim. Eyvanın önünde Saadet'in annesi iplik eğirip otururken kızının elinde yabancı bir delikanlıyı görünce şaşırıp kalmıştı. Saadet beni avlunun ortasında bırakıp annesinin yanına koştu ve:

— Usta ağabeyim ya! — dedi. Annesi alelacele başörtüsünü düzeltip yerinden kalktı. Selamlaşmadan sonra hâl hatır sorduk. Saadet altıma minder serdi; ben koynumdakini çıkarıp ortaya koydum. Fatihadan sonra biraz yadırgayıp utanıp açılamadık. Sonra kocakarı Saadet'in benim hakkımda söylediği sözlerden bir mukaddime yapıp dedi:

— Saadet sizi tıpkı kendi ağabeyi gibi seviyor; geçen gün Irak sabunu al diye otuz pul vermişsiniz. Sabunu getirince yatıp uykusu gelmedi; vay usta ağabeyime kurban olayım, vay usta ağabeyimin ömrünü Allah bahtıma uzun etsin diye bütün geceyi sabaha kadar dua ederek geçirdi.

Bu sözü kocakarı söylerken ben tedirgin olup yan gözle Saadet'e bakıverdim. Saadet kızarıp bozarıp kenara dönüvermişti. Kocakarı devam etti: — Bizim hâlimize bu kadar acıdığınız için beş vakit namazın önünde ben de hakkınıza dua etmeyi unutmam ve her hafta yaptığınız merhameti görüp düşünürüm: Allah kuluna merhametlidir, hâlimize acıyıp bu cömert delikanlıyı bize rastlattı diye; gönlünüzdeki her ne dileğiniz varsa O'na ayandır. Siz yetimlere acırsanız sizin gamınızı da O yesin.

Kocakarı bir üfledikten sonra dedi: — Alnım karaymış, yavrum; Saadet'in Kayyumcan adlı bir ağabeyi vardı; yaşı yediye çıkıp rahmetli babası daha yeni sünnet düğünü yapacağım derken kızamık denen bir felaket hastalığa tutulup dünyadan göçtü; bunun üstüne Saadet'in babası da merhum olup bizleri yolun ortasında bırakıp gitti. Hiç değilse bu çocuk olsaydı biz böyle ağır günlere kalır mıydık, diye düşünürüm, — gözyaşını silip sözünü bitirdi. — Kulun elinden gelen ah vahtan öteye geçemezmiş, yavrum!..

Ben gönül kaldırır gibi yaptım:

— Önünüzde küçük olsalar da kızınız ve oğlunuz varmış; bugün olmasa yarın sonunda siz de aydınlık günlere çıkıverirsiniz, ana, — dedim ve getirdiğim şeyi kocakarının önüne itip: — Şu değersiz şeyi Saadet ile kardeşine bayramlık olarak getirmiştim; bu kusurum için elbette beni azarlamazsınız, — dedim.

— İnsanlığınıza kurban olayım, — dedi kocakarı ve ağzına gelen sözlerle dua ve minnettarlık etmeye başladı. Demincek sözden sonra utanmış hâlde bizden uzakça oturan Saadet yavaşça bizim yanımıza geldi ve kâğıda sarılmış elbiseliği açıp atlası aldı. «Bu bana mı?» diye benden sordu ve cevabımı beklemeden çizgili bezi aldı. «Bu Seyfi'ye» dedi. Onun arasındaki sade bezi görüp: «Bu anneme» dedi. Saadet bu şeyleri pek sıradan bir şekilde gördü ve sadece o sözleri söyleyiverdi. Sanki bu şeyleri önceden bekliyordu. Atlası iyice inceleyince beğenmiş gibi oldu; bir bana, bir atlasa bakıp bir şey söylemek istediyse de söyleyemedi. Ben ne demek istediğini sezmiştim. Bu arada biz kocakarıyla dertleşip duruyorduk ki o gelip sözü kesti:

— Usta ağabey, — dedi; ben baktım. — Oruçlu musunuz?

— Oruçluyum.

— Oruçlu olmasanız çay kaynatırdım, — dedi. Annesi güldü.

— Çayı bayramda geldiğimde kaynatıp verirsin, — dedim.

— Bayramda gelirseniz pilav da yapıp verirdim, — dedi ve annesine baktı.

— Ağabeyine ne yapsan da değer, kızım, — dedi kocakarı ve nedense gözlerine yaş geldi; ben de güçbela gözyaşımı durdurup kaldım.

— Öyleyse bugün iftarı burada açıverin.

Saadet'in bu sözüne annesi de katıldı. Ben özür diledim. Ama gerçekte ise Saadet ile birlikte oturup iftar açmayı gönül istemeye başlamıştı. Uzun uzun konuşup oturdum; bu evden çıkıp gitmek istemiyor, bir saat içinde tamamen açılıp saçılan Saadet'in çocukça hallerini görmeye doyamıyordum. Saadet bazen benimle, bazen atlasla meşgul; demincek utanıp durmasını bir yana toplayıp koymuş, annesi ile beni güldürüp epeyce kabarmaya başlamış latif göğsünün üstüne «senciğine kurban olayım!» diye atlası bastırıp kucaklıyordu. Ben ise sanki atlas değil, kucaklanan kendimmişim gibi keyifleniyordum.

Ben kocakarıyla vedalaşıp çıkmaya başlamıştım ki Saadet «Perşembe günü geleyim mi?» diye sordu. Ben kocakarının yanına dönüp gittim de dedim: — Saadet'inizin boyu uzamış görünüyor; bundan sonra mektepten boşaldığı vakitte Seyfi'yi gönderseniz nasıl olur, ve elim boşaldığı zamanlarda kendim de gelip dururum, — dedim. Sanki kocakarı da benden bu sözü bekleyip duruyormuş; hamiyetime ve aklıma aferin okudu ve kızına baktı. «İşte, duydun mu usta ağabeyinin sözünü; artık vakitli vakitsiz sokağa da çıkıverme!» dedi. Ben çıkarken Saadet'e bakmıştım; bana gücenmiş gibi göründü. Ama benim bu sözüm boşuna değil, belki kalfa çıraklardan bazılarının ona kötü gözle baktıklarını fark ettiğim içindi.

Bu şekilde Saadet'in annesi de benden kaçmaz oldu ve ilişkimiz daha da sıkılaştı. Beklemediğim bu başarı birkaç güne kadar gözümdeki uykuyu da kaçırdı. Üç dört gün sanki bugün yarın Saadet ile evlenecekmişim gibi heyecanla dolaştım da.

Az çok şeyi esirgemediğim için olsa gerek, çok geçmeden sanki Saadetler ailesinin reisi hâlini aldım. Cuma günleri pilav malzemesini taşıyıp Saadetlere gidiyor, Saadet'in eliyle pilav yaptırıp yiyip dönüyordum. Saadet günden güne büyüyor, bu nispette güzelliğine güzellik katılıyor ve ben daha da onun meftunu oluyordum. Bu hâlde aradan iki yıl kadar zaman geçip gitti ve Saadet de on altı yaşlarına geldi. Artık benim âşıkane bakışlarımın manasını anlamaya başlamış, nedense «ağabey» diye yaptığı hitapları da terk etmişti. İki yıldan beri kocakarının yanına görücü sokmayı düşünüp gelsem de nedense Saadet gibi bir kızla evlenme bahtına ermeyi kendime hayal edemiyordum. Bu konudaki bütün ümidim Saadet'in annesindendi; belki kendisi söz açar ya da araya adam koyar diye bekliyordum. Araya önce kendim görücü koymaktan çekiniyor, doğrusu kendime anlaşılmayan bir korku altında bu cesaretten mahrumdum. Bir gün âdetim üzere Saadetlerin evine gitmiştim. Yemekten sonra kocakarı Saadet'i ocak başı işine gönderip bana bakıp güldü:

— Saadet'e iyi bir yerden güvey çıkıverdi. Dün nişanlasak nişanlanacak gibi de olmuştuk; fakat sizin danışmanızı alayım diye görücüleri geri çevirdim, — demesin mi; üstüme bir kova soğuk su dökülmüş gibi soluğum kesildi; ne cevap vereceğime dilim varmadı. Uzun süre kesek gibi hareketsiz kaldıktan sonra güç bela dilimi şu söze hareket ettirdim:

— Yeri iyiyse düşünüp bakmak gerek...

Güveyin kimin oğlu olduğunu ve ne iş yaptığını anlatmaya başlamıştı ki sabrım tamamen tükendi:

— Öyleyse dün görücüleri boşuna geri çevirmişsiniz, — dedim. Kocakarı benim bu imamı anlamamıştı:

— Güveyin aslı esası bana uygun gelmesine geldi ya; yalnız şimdi iş sizin danışmanıza bakıp kaldı. Siz Saadet'e baba olmasanız da babalıktan yüksek işler yapıp geldiniz. Şimdi Saadet'i gelin ederken de babalığınızı esirgemeyin, — dedi. Bu sözle yine ölünün üstüne çıkılıp tekmelenmiş gibi oldum. Akrep gibi beni zehirlemekte olan kocakarının doğru sözünü dinleyip durmaya artık dayanamadım da yarına kadar düşünüp cevap vereceğimi söyleyip kocakarının yanından çıktım. Çıkınca ayağı yanmış tavuk gibi dört bir yana koşmaya başladım. Doğru dürüst bir söz aklıma gelmiyordu. Sonunda aklımı başıma toplayıp sırrımdan haberdar bir dostuma danıştım. O uzun düşünüp durmadan ertesi gün benim tarafımdan görücü olarak kocakarının yanına gitmek istedi. Ama bütün gece gözüme uyku gelmeyip dikene yuvarlanmış gibi azap çekiyor ve gevşekliğim için kendi kendime sövüyordum...

Usta Alim hikâyesini buraya getirince şamın fitilini makasladı ve ağzını gözetleyip duran Otabek'ten «sıkılmadınız mı?» diye sorup devam etti:

— Görücüyü gönderip rahat edemedim; işe elim varmıyor ve bir yerde durup duramıyor, oradan kalkıp buraya oturuyor, bin türlü hayalle sersem kılığına girmiştim. Gönderdiğim kişi çabucak dönmeyince bir iki kez Saadetlerin kapısının yanına gidip geldim. Sonunda beynim şişip Saadet'in evinin yakınındaki bir cevizin gölgesinde oturuyordum ki görücüm çıkıverdi; yüreğim arkama çekildi. Ve önüne düşüp yürüyüverdim; çünkü görücüye rastlayıp gerçeği öğrenmek de bana pek zor gelmişti.

— Dur dur, hey, güvey! — dedi görücüm. Şakacı olduğu için işin ters gittiğine inanmış, onun bu «güvey» sözünü alaya yormuştum; gidiverdim. O arkamdan hızla yürüyüp yetişti:

— Haydi, kaftanı çıkar! — dedi ve kaftanımı kendine çekmeye başladı.

— Yüreğim patlayacak hâle geldi, şaka yapma! — dedim.

Gerçekten sözü doğruymuş; ağzından öptüm. Sel olup dolan gözyaşımdan da utanıp durmadım. Görücüm yol boyunca kocakarıyla olan hikâyesini anlatıp gitti: Saadet'e bir yıldan beri hemen her gün görücüler gelip gidiyor, kocakarı hepsine de başı bağlı diye cevap verip geliyormuş. Bunun yanında benim ağzımı gözetliyor ya da adam koymamı bekliyormuş. Sonunda bir tarafı gerçek ve bir tarafı söz alma maksadıyla dünkü sözü bana söylemiş ve buna göre iş yapmak istemiş. Uzun sözün kısası, kocakarının cevabı: bir kızım değil, yüz kızım olsa da Usta Alim'e adadım — olmuş.

Derime sığmıyordum; iki yıllık yürek derdim sonunda hekimini bulmuştu. Birkaç gün utanıp kocakarının yanına gitmeden dolaşmıştım ki oğlu aracılığıyla beni arattı. Gittim. Ama gidişimdeki duygularımı size bu dille anlatamam. Ben var mı yok mu kapıdan girdiğimde Saadet çamaşır seriyordu. Beni görünce kızarıverdi ve serilmiş çamaşırın arkasına saklanırken ela gözlerindeki sezilir sezilmez tebessümün farkına vardım.

Kocakarıyla utana utana düğün meselelerini konuştuk. Kocakarı fazla tekellüflere yol vermese de ben kendim Saadet'in gönlü kırılmasın diye düğünü büyük yapmaktan yanaydım. Kocakarıyla düğün ve nikâh günlerini kesinleştirince ben gitmeye kalktım. Saadet çamaşırın yanında bana bir göründükten sonra bir daha görünmemişti. Ah, ben ise onu bir daha görmek ve kendisine bir iki ağız söz söylemek istiyordum. Ocak başında kazan yıkarken dosdoğru önüne yürüyüp gittim. O beni sezmedi mi yoksa sezse de bilmezlikten mi geldi, her neyse arkası dönük eğilmiş hâlde işle meşguldü. Tek bir örgü olup düşen uzun kumral saçı onun hareketiyle koltuğunun altında oynuyordu. Epeyce arkasından seyredip durduktan sonra:

— Saadet, — dedim. Baktı. Ocakta yanan ateşin sıcağından mı yoksa utancından mı onun yüzü kıpkırmızı elmaydı. Elindeki havlusuyla yanıma yakın gelip durdu. — Duydun mu, — dedim. Yere baktı. Onu fazla utandırmamak için kapıya doğru yürümeye başladım da: — Olur mu? — diye sordum.

Cevap yerine: — Pilav yemeden mi gidiyorsunuz? — dedi. Bu onun ikinci türlü söylenmiş «olur» cevabıydı. Yalnız bu da değil; kırk yıllık can yoldaşı bir kadın tarafından kocasına yapılan şefkatin en tatlısıydı. Çıkarken «Pilav yemeden mi gidiyorsunuz?» sözünün keyfiyle tamamen sarhoş olmuştum.

Usta Alim bu son sözlerini söyleyip bitirirken Otabek'in kaşları çatılmış, sanki kendisinin de bu türlü hatıralarının ebediyen geri gelmemek üzere — yokluğa çıktığını bir kez daha anlıyordu. Usta Alim devam etti:

— On gün içinde hazırlığı bitirip düğün yaptık. Sonunda Saadet benim oldu ve saadetli günlerim başladı. Saadet'e olan muhabbetim bir derece size malum olduğundan o günlerdeki mesudiyetimi de bu ölçüye vurup bilebilirsiniz. Eşim Saadet gerçekten mesut ediciydi. Bu yıl kendime beklemediğim derecede bir güç ve dirlik kazanıp düğünle tükenen servetimi geri getirmiştim. Oturmaya Saadetlerin evi fazla dar gelmeye başladığından bu avluyu (Cennet Abla'nın avlusuna işaret ederek) şimdiki komşumuzdan satın almayı da başardım. Kayınvalidem, kayınbiraderim ve karı koca bu avluya taşınıp oturmaya başladık. Günden güne Saadet'e olan muhabbetim arttığı gibi işim de verimli olmaya başlamış; evlenmemin ikinci yılı o komşumuzdan kendinizin gördüğü bahçeyi de satın almıştım. Evlenmemin üçüncü yılı Saadet gebe kaldı. Karı koca birimiz baba ve birimiz ana olacağımızı düşünüp seviniyorduk. Geceleri yatıp uykumuz gelmiyordu. Sonunda Saadet'in günü yaklaştı... — Usta Alim uzun bir nefes aldıktan sonra devam etti: — ... yaklaştı... ama ebedî bahtsızlık günlerim, uğursuz saatlerim de yaklaştı... — dedi ve sözden durdu.

— Devam edin, — dedi Otabek. Usta Alim bir üfledikten sonra:

— Saadet doğumda zorlanıp üç gün azap çekti de dördüncü gün öldü, — dedi.

Otabek'in sarhoşluğu dağılmış gibi olup gözlerini zorla açtı ve kendini yastıktan kaldırıp oturunca sordu:

— Öldü mü?!

Usta Alim gözyaşını silip:

— Öldü, — dedi ve devam etti: — dünyaya gelip gördüğüm biricik sevincimden ayrılmıştım. Hayatın bütün ömrüme yetecek korkunç darbesini sevinç içinde karşılamıştım. Aylar boyunca gözyaşımı yağmur gibi döktüm. Çünkü bana bundan başka bir avuntu kalmamıştı. Gözyaşlarımın dinmediğini gören kayınvalidem Saadet'in vefatının ikinci yılı beni zorla evlendirdi. Ama bu ikinci kadın bana Saadet olamadı. Gerçekten saadetim gömülmüştü. Sonraki yıllarda çökmeye başlayan kayınvalidem kızından yirmi ay sonra on bir yaşındaki oğlunu bana bırakıp dünyadan göçtü. Kayınvalidemin vefatından sonra ev idaresi kendi eline kalan sonraki karım hayasızca ev barkımı dağıtmaya başladı. Gizli gizli ve açık açık kumarbaz ağabeyine bağışlamaya girişti. Günden güne işim geriye gidip kazandığım eve kırıntı bile olmamaya başladı. Kötü kadının uğursuz ayağıyla evimden bereketin kalktığını ve bütün bereketlerimin eşim Saadet ile birlikte gömüldüğünü anlayıp sonraki karımı boşadım. Artık üçüncü yıldır ki kadınsız yaşıyorum ve evlenmeyi de düşünmüyorum. Çünkü merhum Saadet ile geçirdiğim günlerin tatlı hatıraları bana ebedî lezzet bağışladıkları gibi hem de acı acı ağlatıyorlar. Evlenmem için öğüt veren arkadaşlarıma: — Ben artık dünyadan geçmiş bir kişiyim; bugün olmasa yarın yarin mezarı üstünde yanan şamda kendini helak eden bir pervaneyim, — diyorum.

Şimdi düşündüğüm yalnızca kayınbiraderimi evlendirmek; sonra... sonra yüzü ak olarak Saadet'in kucağına girmek... — dedi ve dermansız kalmış gibi yastığa uzandı. Ustanın bu son sözü Otabek'i fazlasıyla etkilemiş, göz çukuru bir iki kez yaş suyuyla dolup taşmıştı.

İkisi de uzun süre sessiz kaldılar. Otabek kendi kederini neredeyse tamamen unutmuş, karşısındaki yere sinip yatan cisimleşmiş aşktan göz ayıramaz olmaya başladı. Ustanın geçmişinde değil, hâlinde büyük bir mana görüyordu. Ama onun geleceğinde bir boşluktan başka hiçbir şeye rastlayamasa da yine büyük bir mana görmüş gibi oluyordu. Kendi geleceğini de bu ustanınki gibi görmek istese de bunun için bir şey eksikmiş, yetişmiyormuş gibi geliyor; ikinci bir Usta Alim olmak için bir «öldü» sözünü aradan bulamıyordu. Sonra bu «öldü» sözünü eklemekle de Usta Alim olmanın zorluğunu anlamaya başladı; çünkü Otabek Kumuş tarafından sövülmüş ve terk edilmişti. Hâlbuki Saadet sövmemiş ve terk etmemiş, belki kocasının bir günahı yüzünden genç ömrünü hazan etmiş; Usta Alim de kayınpederi tarafından hayvan gibi kovulmamış... ve kayınpeder tarafından güvey yoluna tuzak kurulup Saadet'i geri alma fikrine düşülmemiş, yani araya şeytanlık girmemiş... Bu son fikri o hiç düşünmediği yerden ilham kabilinden dokuyuvermişti; yani kendisinin Taşkent'ten evlenmesine Kutidar tarafından rıza verilmesini, hatta onun düğünü kendi eliyle yapıp gelmesini önceden hazırlanıp gelinen bir tuzak diye anlamıştı. Muhakemesi buraya kadar gelince Usta Alim derecesine erişmek için kendinde hiçbir yakınlık görmedi... Usta Alim'in serip verdiği yatağa girip yatarken kendi kendine diyordu: «Kovulmaya, tahkir edilmeye layık görülen Otabek, Usta Alim olmaya da layık değil!» O uykuya dalarken yüreği yavrularını uçurup gitmiş bir kırlangıcın yuvası gibi bomboştu.

Otabek sabah namazına kalktığında gözü Şamşadbek'in eğlencesinden ezanla dönüp gelip deliksiz uyuyup yatan Seyfi'ye düştü. On beş yaşlarında olan bu delikanlı kendi keskin güzelliğiyle Saadet'ten haber veriyordu.

Bir iki kâse çay içer gibi yaptı da Usta Alim ile vedalaştı.$kitap$, 1524) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 32, $kitap$32. Unutamazsa Ne Yapsın$kitap$, $kitap$Bu kez Otabek'in beklenmedik bir şekilde Margilan'dan çabuk dönüp gelmesine Özbek Ayım, Yahudi hocaya yaptırdığı büyünün Hint sihrini yendiğine yorup sevinmişti. Fakat Otabek'in çoğunlukla misafirhanede yatıp kalması onu bu konuda şüpheye düşürmüş ve bunda ne hikmet olduğunu doğrudan öğrenmek için bir falcı hocaya gitme fikrine düşmüştü. Yusufbek Hacı'nın ise böyle ufak işleri inceleyip dolaşmaya vakti de yok; onun Nurmuhammed Kuşbegi'nin yanından boşaldığı vakit pençyüzbaşı ve beylerin evinde danışma ve ziyafetlerle bitiyordu. Onun dikkatini çeken şey ise, o da Otabek'in tedbirsiz siyaset ve ahmak başlar konusundan açtığı şikâyet ve hasretinin son günlerde sessizleşip gitmesiydi. Bu günlerde Otabek'e en yakın duran kişi Hasanali Baba'ydı. Çünkü Otabek bu son günlerini misafirhanede geçirdiğinden Hasanali'ye de onun yanına girmek ve bir hayli konuşup oturmak düşmeye başlamıştı. Bu yüzden Otabek'in kederli hâlleri, uykusuz okumalarla geçen geceleri ve genel olarak ondaki değişiklikler bu konuda Hasanali'yi düşündürse de sebebini sormaya cesareti yetmiyor ve sormayı da faydasız biliyordu. Çünkü o, Otabek'teki bu hâllerin sırrını biliyormuş gibi, muhabbetinin arasına çomak olup düşen son evliliğinin acısından diye karar vermişti.

Otabek'in arzulu gelinin yanına girmemesi yüzünden Özbek Ayım kızdı; sonunda öfkesine dayanamadığı bir gün misafirhanede Otabek yatağını serip dururken girip geldi ve serilmiş yatağı bozup toplayıp attı ve:

— Misafirhanede yatıp durup ne yapacaksın, içeri girip yat! — diye azarladı. Ama oğlu artık eski Otabek değildi; annesinin azarına kulak vermedi de yeniden yatağı sermeye başladı. Özbek Ayım'ın öfkesi daha da alevlendi:

— Sözümü duyuyor musun, sağır?!

Otabek soğukça cevap verdi:

— Sağır değilim; ama sizin bu teklifiniz karşısında hem sağır hem körüm. Bu konuda artık siz fazla baş ağrıtmayın!

— İnsafsız, adaletsiz!

Otabek zehirli bir gülüşle sordu:

— Ben başta size ne demiştim?

— Ne demiştin?

— Gelininiz benden iyilik görmez, dememiş miydim? Siz ile babam buna razı olmamış mıydınız; siz bunu inkâr mı ediyorsunuz?

— Anne babamdan söz aldım diye böyle bir kadına zulmedip durur musun?

— Gelininize zulmü istemiyorsanız ve kendi dediğiniz insafa dönerseniz en kolay bir yol var, — dedi ve annesinden malum «ne?» diye bilinen soruyu bekleyip durdu. Ama Özbek Ayım soru yerine dudağını ısırıp başını iki omzuna salladı. — Siz sormak istemeseniz de ben söyleyeyim: gelininize zulmü istemiyorsanız benden boşattırın ve bir zavallıya bu şekilde azap verip durmayın! — dedi ve biraz durup devam etti. — Sizin bildiğiniz insafı ben de bilirim. Bir zavallıya yalnızca sizin keyfiniz için azap değil, çektiği horluğu düşünüp her gün bir kat eriyip gidiyorum... Eğer kendi keyfinizden vazgeçerseniz iyi bilin ki bir değil iki canı azaptan kurtarmış olursunuz, anneciğim! — dedi.

Özbek Ayım oğlunun bu kadar kesin gitmesini beklemiyordu ve böyle sert bir muameleyi de Otabek'ten ilk kez görüyordu. Söz döndürmeye yer bulamadı mı yoksa kavganın büyümesinden mi korktu, her neyse epeyce alayla bakıp durduktan sonra «aklını yemişsin, yavrum» dedi de misafirhaneden çıktı.

Otabek misafirhanede yalnız yatıp gün geçirmekle de kalmadı. Geceleri bir yerlere gidip kaybolma âdetleri de çıkardı ve bir iki kez fazlasıyla sarhoş hâlde dönüp Hasanali'yi tamamen hayrette bıraktı. O Otabek'e öğüt vermeyi de bilmiyor ve bu sırrı birine söylemek için de şaşkındı. Bir gece o yeni âdeti üzere bir yerlere gitmişti. Hasanali'nin gönlü bugün de bir işe şahitlik ediyor gibi olup içeride yatası gelmedi; yatağını misafirhaneye serip kapıyı zincirleyip geldi. Eğer bugün de o hâlde dönerse bir şey diyecek, yani elinden geldiği öğüdü verecekti. Uyumadan bekleyip oturdu. Ama gece saat on bir olsa da gelmiyor, on ikide de haber yoktu. Sonunda bekleye bekleye uykusu sıkıştırınca yatağına uzanıp kirpiğini kirpiğine ekleyip yattı ve uyuduğunu kendisi de fark etmedi. Aradan bilinmeyen bir süre geçip kapının usulsüz vurulmasından ürküp uyandı ve dehlize koştu. Karanlıkta zinciri yoklarken «kim?» diye sordu ve cevabına «bbbben» diye sarhoş bir ses duydu. Bu ses onun yüreğini uyuşturuvermiş ve «bugün de böyle» sözünü gönlünden geçirmişti. Zinciri indirip kapının bir kanadını açar açmaz bu kanada yaslanıp duran Otabek Hasanali'nin ayaklarının dibine yıkılıp düştü. Hasanali bugünkü sarhoşluğun aşırı gittiğini fark etmiş, dehlizi kaplayan içki kokusundan kusmak üzereydi. Otabek'i destekleyip misafirhaneye getirirken iki gözü iç avlunun kapısındaydı; çünkü Yusufbek Hacı'nın gece dışarı çıkma âdetinin bu vakte denk gelmesinden yüreği hop hop ediyordu. Otabek'i soyarken rızasız bir ahenkle dedi:

— Oğlum, size bu şeytani işin ne gereği var?

Otabek sarhoşça güldü:

— Bbbana gereği olmazsa kkkime var?!

— Ne olursa olsun ben bu işinizden razı değilim, — dedi Hasanali ve ne cevap duyacağını bekleyip durdu. Otabek yatağına yatınca kuvvetlice bir üfledi. Hasanali ondan cevap beklerken biraz sonra cevap yerine horultu sesi duydu...

Otabek'in beklenmedik şekilde böyle kötü sokaklara girip gitmesine hiçbir türlü mana veremeyip başı karışsa da, onun gözünün önünden iğneye zorla geçirilmiş iplik öteye gitmiyordu. Ondan sonra iki aydan beri Margilan'ı ağzına almaması onu biraz şüpheye düşürüp «aralarından bir soğukluk mu geçti acaba» diye de gönlünden geçirdi. Otabek ile birlikte çay içmek maksadıyla sabah Oybodok'un demlediği çaya gitmeyip Otabek'in uyanmasını bekleyip dolaştı. Otabek öğleye yakın uyanınca Hasanali çay hazırladı. Sofra serip kendisini bekleyip oturan Hasanali'nin yanına büzülüp çekinerek Otabek geldi. Geceki hâli aklına gelmiş olsa gerek, başını yerden kaldırıp Hasanali'ye bakmıyor ve bir ağız da olsa söz söylemiyordu. Otabek'in bu hâli Hasanali'nin ince yüreğine şiddetle etki etmiş ve düşünüp koyduğu öğütleri unutup beyzadeyi bu ağır hâlden kurtarma fikrine düşmüştü.

— Gençlik — başıboşluk, demiş meşayih, — diye gülüverdi Hasanali ve: — ev içinden biri sezer de diye pek endişe ettim... Her neyse kimse fark etmemiş, — dedi. Otabek teşekkür eder gibi Hasanali'ye gülerek baktı ve kendi bu gidişinden hoşnutsuzluk bildiren biri gibi iç çekip nefes aldı. Hasanali söz açıp Otabek'i kendi hâline bırakmıyordu. Olur olmaz konuşup sonunda bu olur olmazın sonuna şu soruyu da ekleyiverdi:

— Bu kez Margilan'a gecikmediniz mi?

Biz yukarıda da değinip geçmiştik ki Otabek ne Yusufbek Hacı'ya, ne Özbek Ayım'a ve ne de Hasanali'ye Margilan'dan çabuk dönüp gelmesinin sebebini söylememiş, Margilan ile kesin olarak ilişkisinin kesildiğini çıt çıkarıp söylememiş; sorulmayan söze cevap verilmez kabilinden sessizce acısını içkiden alarak dolaşıyordu. İki aydan beri ilk kez Margilan hakkında sorulan soru da yalnız bu Hasanali'nin son sözü olup sırrı açmaya uygun gelmiş gibiydi. Ama cevap tamamen gerçeğe aykırı ve insanı hayrete düşürecek şekilde oldu:

— Bugün yola çıkmak istiyorum, — dedi.

Hasanali'nin şüphesi boşa çıktı. Çaydan sonra o kendi sözünü fiilen gösterip babasından da izin aldı ve öğleden sonra yola çıkmak için hazırlık da görmeye başladı. Onun sırrını bilen ve «Artık Margilan'da ne yapacaksın?» diye soran arada olmadığı gibi, o bu soruyu kendi kendine de sorup bakmamıştı. Sanki eskisi gibi Margilan yoluna can atarak hazırlanıyordu...

Yirmi gün geçer geçmez Margilan'dan dönüp geldi. Bu gidişten bir iş çıkarabildi mi çıkaramadı mı, bunu biz gelecek bölümlerin birinden öğreniriz.

Gelip Taşkent'te bir hafta kadar durdu, sonra yanına Hasanali'yi alıp Akmescit şehrine gitti. O iki yıldan beri durup kalmış tüccarlık işini yeniden başlatmak istiyordu...$kitap$, 436) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 33, $kitap$33. Bizde Kim Çok Ağlar$kitap$, $kitap$Gayrimeşru boşama mektubu geleli altı ay kadar zaman geçip gitmişti. Kumuş'un güzellik tarifini gıyaben duyup ağzının suyu akan evli ve bekâr hevesliler «yatıp kalana kadar, atıp kal!» sözüne uyup Kutidar'ın evine görücüleri turna katarı gibi göndermeye başlamışlardı.

Elbette bunda şüphe yoktur ki Kumuş'un kocasından ayrıldığı haberini Kumuş'un kendisinden de önce anlayan ve Otabek'ten de önce sezen Hamid'in görücüsü öteki görücülerin öncüsü, yaz başında gelecek kırlangıçların kılavuzuydu. Hamid'in görücüsü bir kez gelmekle yetinmedi; üç dört kez tekrar gelip Kutidar'a Hamid'in güvey oğul olma niyetinde olduğunu arz ve niyaz etmeye başladı. Sonuçta Hamid Bay'ın görücüsüne verilen cevap şu oldu: «Biz Hamid Bay'ı kendimize güvey oğul yapmakta hiçbir engel görmeyiz. Ama kızımız bundan sonra koca edinmemekte şiddetle ısrar ediyor. Buna göre Hamid Bay bizi bağışlasın». Öteki görücülere de cevap buydu. Kutidar ile Oftob Ayım'ın bu cevapları kendilerine göre değil, belki Kumuş'un gönlüne bakarak veriliyordu. Fakat Kumuşbibi'nin «Ben artık koca edinip bitirdim, bundan sonra kocaya ihtiyacım yok» kesin cevabına onlar uzun süre kulak verip duramadılar; çünkü onun bu ısrarını «dayanamayanın sözü» diye anlıyor ve düzgün bir yer çıkınca kocaya vermeye de hesapları yok değildi. Buna göre gelen görücülerin kendilerine hoş gelmemesinde bütün günahı Kumuş'un boynuna devirip cevap veriyor, ama öte yandan düzgünce bir yeri gözlüyorlardı.

Beklenmedik bir yerden şehrin en önde gelen eşraf ve servet sahiplerinden olan Selim Şerbetdar denen adamın Kâmilbek adlı oğlundan görücüler gelip çıktı.

Anne babanın beklediği böyle aslı esası olan bir güvey olduğu için ilk kez görücüleri güzel sözler ve bol yağlı yemeklerle gönderip ikinci gelişlerine danışıp cevap verecek oldular. Karı koca uzun uzun danışıp durmadan (çünkü danışılacak yer değildi) görücünün ikinci gelişinde cevap vermeye karar verdiler. Kumuş'un karşı çıkması hakkında elbette onların şüpheleri yoktu. Bununla birlikte anne babanın sözünü yerde bırakır diye de düşünmüyorlardı.

Güz günlerinin sonu ve kış günlerinin başıydı. Ağaçlardaki sarı yapraklar dökülüp bitmiş, yeryüzü kendi kışlık sarı giysisini giymişti. Dört bir yanının çevrili olmasının gölgesinde yapraklarını dökülmekten koruyup kalan bu kiraz ağaçları da bugün gecenin kara ayazına dayanamayıp rüzgârın azıcık hareketiyle bile yapraklarını şırt şırt koparıp atıyorlardı. Hava açık olup güneş epeyce yükselmiş; ama onun kendisinin de bugün pek etkisi yok, bugünkü kara ayaz güneşin gücünü de kesmişti.

Orta kapıdan Kumuşbibi göründü. Eski dolgunluğu gidip zayıflamış; ama bu zayıflık onun güzelliğine eksiklik vermeyip bilakis yükseltmişti. Yay kaşları fazlasıyla dalgalanıp kendini göstermiş, biraz çukura batan ela gözler daha da kapkara, daha da nurlu bir hâl kazanmışlardı. Bugünkü soğuğa karşı giyiverdiği sansar kürkünün yakası insanın hasedini artırıp zarif gerdanı öpüp yatıyordu. Fakat onda bir eksiklik var gibi görünüyordu: ela gözler eskisi gibi oynayıp durmuyor ve son derecede bir ağırlıkla hareket ediyordu. Bir yandan bakılınca bu ağırlık da ona bir yücelik, ululuk bağışlamış gibi. Gelip eyvanın köşesine oturdu da gözlerini ağırca hareket ettirerek art arda pıt pıt dökülmekte olan hazanlara baktı ve her bir yaprağı yukarıdan izleyip yere bırakıp gitti. O yere düşen her yaprakta kendi hayat hikâyesini okuyor, kendini de yerinden ayrılıp hiçe çıkıp duran bu hazanlardan ayıramıyordu. Ayıramadı da latif göğsünü dört parmak kaldırıp nefes aldı ve gözleri sel gibi yaşla doldu. Yen içinden birbirine geçirilmiş iki elini birlikte kaldırıp gözyaşını silerken iç avludan Oftob Ayım çıkıp geliyordu. O yan gözle kızına göz ucu atıp misafirhane kapısını açmaya koyuldu. Oftob Ayım'ın arkasından Ayşe Nine de göründü; gelip Kumuş'un yanında durup sordu:

— Ne diye dışarıda oturuyorsun?

— Öylesine, — dedi Kumuş kaşlarını çatarak ve yüzünü kenara çevirdi.

— Misafirhaneye girsene, seninle iki ağız danışmamız vardı.

— Ne danışmanız var?

— Önce gir, yavrum, — dedi kocakarı ve Kumuş'un omzuna vurup kaldırdı. Onlar içerideki görücü kadınları yalnız bırakıp Kumuş'un sözünü almak için dışarı çıkmışlardı. Ama Kumuş ise görücülerin yanından rızasızlığını anlatır gibi bir gösteriyle gitmişti. O misafirhaneye girdikten sonra da surat asıp raflardan bir şey arıyormuş gibi dolanmaya başladı.

— Rafta senin aradığın şey yok; gelip yanımıza otur, — dedi Oftob Ayım.

— Oturmamdan size bir pullu fayda yok; görücünüze kendi bildiğiniz cevabı verin!

Ayşe Nine kızına manalı manalı bir baktı:

— Yavrum, hele önce iki ağız söz dinlesene! — dedi.

Kumuş oturmayınca Oftob Ayım kızıştı.

— Kızım, senin bu karşı çıkmandan maksadın ne?!

— Size ile babama maksadımı kaç kez söyledim ya: bundan sonra bu işi istemiyorum.

— Dünyadan yalnız mı geçeceksin?

— Yalnız mı geçerim geçmez miyim, bunu Tanrı bilir.

— Ben senin hâlâ o utanmaz kocandan gönül ayıramadığını biliyorum. Senin bu boş umudunun kaynağı çocukluğundur. Sen iyi bil ki bundan sonra baban o utanmaza kendi evinden yer vermediği gibi utanmazın kendisi de kesin olarak seni bırakmıştır. Eğer sözüme inanmazsan işte bunu okuyup bak, — dedi de Kumuş'a bir kâğıt uzattı ve devam etti. — Biz bunu sen ona mektup yazdıktan sonra cevap yerine almıştık. Fakat o sırada bu utanmazın ilk boşama mektubu da sana yetip artığı için bunu senden saklamıştık. Hâlâ da senin ümidin kesilmediği için bu mektubu da göstermek istedim! — dedi.

Kumuş kâğıdı annesinden aldı: «Boşadığım Kumuşbibi'ye. Benim ilk mektubumla sizin bana yapacağınız nazlara bir son konmuş gibiydi. Ama bunu anlamamışsınız mı yoksa anlamak istememişsiniz mi, her neyse yine de eski nazlarınızı terk etmemişsiniz. Mektubunuzu okuyor ve kendimi gülmekten alıkoyamıyordum. Arzuya ayıp yok, derler. Haddi aşarak yaptığınız saldırılarınız eski dostluğunuz adına bağışlanır. Artık size benim gibi vefasız ve hilekâr olmayan yeni bir koca bulunsa diyerek, eda eden Yusufbek Hacı oğlu Otabek, 26 cevza, 1265 yılı, Taşkent».

Mektup onun yürek yarasını yeniden tırmalayıp açmıştı. Gözyaşını şır şır döküp mektubu kendi katına koydu ve kendisinden cevap bekleyip duran ninesi ile annesine dedi:

— Ben bu utanmaz yırtıcıyla barışmak için ümit beslemiyorum; bununla birlikte koca da edinmem!

— Niye? — diye sordu annesi.

— Niye mi? — dedi Kumuş ve ağladığı hâlde cevap vermeye başladı: — Çünkü ben kendi sevdiğim ve muhabbet bağladığım kocamdan bu kadar utanmazlık, böyle vefasızlık gördüm. Şimdi koca dediğin bu mu olmuş? Bundan ise dünyadan yalnız geçmek daha iyi, yalnız dolaşmak daha huzurludur. Bu yüzden kızınıza koca adından söz etmeyin de yaprak gibi titreyen yüreğine dehşet de salmayın!

Bu sözden sonra Oftob Ayım'ın analık gönlü eriyip gitmiş, içeride cevap bekleyip oturan görücülere ne bahane bulup gireceğini de düşünmeye yetişememişti:

— Ağlama, — dedi. Kumuş'u misafirhanede bırakıp annesiyle çıktı.

Selim Şerbetdar'ınkiler Kutidar'a son derece uygun gelmişti. Bu yüzden karısı ve kızından sorup durmadan bir gün dükkânından erkek görücülerle anlaşıp da geldi ve karısına «ben bugün fatiha okuyup geldim; ne olursa olsun artık kızını razı etmesen olmaz» dedi. Ama Oftob Ayım'ın koca adını duyunca titremeye başlayan kızıyla karşılaşmaya hiç takati yok; kocasının bu sözünü duyunca tamamen kendini kaybetmişti. O kızını razı etmek için Kutidar'a söz verirken kendi hâlini iki yandan doğrultulmuş hançer arasında kalana benzetiyor, hangi tarafa kımıldasa da ölümcül yara alacağını kesin biliyordu. Bu günden sonra zavallı ananın ağır günleri başladı. Kocasına verdiği sözü hiç yerine getiremiyor, bu konuda kızına ağız açıp konuşamıyordu. Her gün çarşıdan dönüp gelip ilk sözü «razı ettin mi?» olan kocasından gece boyu azar işitiyor ve gündüzleri Kumuş'a ağız açmaya yüreği yetmeyip azap çekiyordu.

Birkaç gün sonra Kutidar da artık kendi hatasını anlamıştı; çünkü hemen her gün Selim Şerbetdar'ınkilerden gelip düğün gününü soran kişiye türlü türlü bahaneler söyleye söyleye bıkmış ve utancından dükkâna inmeyi de terk etme fikrine gelmek üzereydi. Bir gün dükkândan son derece öfkelenip döndü ve Oftob Ayım'ı ömründe duymadığı sövgülerle sövdü: «Kızın yüzünden şehirde baş kaldırıp dolaşamaz oldum. Razı edersen et, yoksa benden ümidini kes; ben artık sizin elinizden şehirden kaçıp gitmezsem olmayacak dereceye geldim!» dedi. Ertesi gün zavallı ana kızına uğursuz konudan söz açmaya mecbur oldu. Kızının yanına oturup konuşmak yerine hüngür hüngür ağlamaya başladı. Kumuş ise annesini bu hâle sokan sırdan haberdar; bu yüzden ağlamanın sebebini sorup durmadan o da gözyaşıyla yüzünü yıkamaya koyuldu. Ana kız uzun uzun ağlaştılar, gözyaşları bitene kadar inlediler.

— Bu günlerden ise dünyaya gelmemiş olsaydım. Bu dirilikten ise ölüp gitmiş olsaydım! — dedi sonunda Oftob Ayım.

— Yanlış konuşuyorsunuz, anneciğim! — dedi Kumuş ve: — Siz dünyada durmaya layıktınız; ama sizin dünyadan bıkmanıza ve kan kan ağlamanıza sebep ben oldum. Ben kara bahtlı dünyaya gelmemiş olsaydım, size bu kadar külfetler, bu kadar kederler de yoktu. Bu yüzden siz Tanrı'dan isteyin ki çabucak ben uğursuzu yok edip size üç dört gün huzur versin, anneciğim! Sizi bu hâlde görmeye ve kendi dileğim yolunda sizi kurban etmeye artık takatim bitti. Terk edilmiş bu kızınız, elden ele dolaşan bu oyuncak kızınız kim, sizin gibi bir merhametli anayı kan ağlatmak kim? Ağlamayın, ana. Sizin döküp geldiğiniz gözyaşlarınızın bir damlasına bile bu terk edilmiş kızınız değmez; siz babama benim rızamı endişelenmeden bildiriverin. O da insanlar önünde bu bahtsız kızının ta'nına kalmasın. Siz benim yüzüme ezilerek bakmayın; düşünmeden taşınmadan rızamı bildiriverin! — dedi ve yüzüne dağılıp düşen saçını düzelttikten sonra devam etti:

— Eğer siz bana fazla acırsanız, rızamın bir şartı olarak düğünün gelecek güze yapılmasını söyleyip rica edin; eğer babam bahtsız kızının bu dileğini kabul ederse etsin, yoksa benim bu dileğim de sizin bir damla gözyaşınıza değmez, anneciğim; sizin sevinciniz yolunda her ağırlığa bu kara bahtlı kızınız razıdır, anneciğim!

Oftob Ayım Kumuş'un bu sözlerine dayanıp duramayıp kızını bağrına basıp kucakladı; ana kız yine şiddetli bir şekilde gözyaşına gömüldüler...

Oftob Ayım'ın kesin ısrarı üzerine Kutidar da kızının şartını kabul etmiş. Dünürler de gelecek güze kadar beklemeye razı olmuşlardı. Demek ki gelecek güze Kutidar Selim Şerbetdar gibi bir kişiyle dünür olduğu gibi Kumuşbibi de Otabek'in yerine Kâmilbek'i değiştiriyordu.$kitap$, 604) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 34, $kitap$34. «Neva» Ezgisi$kitap$, $kitap$Halkımızın deyişince bu zamanlar «Müslümanabat» olsa da, fakat bu şatafatlı deyişi bozacak işler de yok değildi. Han Müslüman, bey Müslüman, halk Müslüman; bunun üstüne gidiş duruş da Müslümanca, hükümler de şeriatça idi. Hırsızlık ettiği için el kesilir ya da darağacına asılır. Zina eden erkeklerle kadınlar da taç kapıdan atılırlar, içki içtiği için kırk değnek vurulur. Reis efendi muhafızlarına kırbaç kaldırtıp namazsızları teftiş eder, farz-ı ayn bilmeyenleri dövdürürdü. İş bu kadar nazik olduğu hâlde bile hırsızlar kendi geçimlerinin peşinden kalmazlar. Eş Ağa ile Taş Ağa'nın evleri arkasından delinip malları çalınıp durur; taç kapıdan çuvala boğulup atılmak için fahişeler de yetişip dururlar.

Bütün ömründe alnı secde görmeyenler de çok; ama farz-ı aynın baş tarafından dört beş cümleyi herkes zorlanmadan şakıyabilirdi. Çok kişinin evlerinde şıralar ile bozalar küp küp kaynayıp dururken, öte yandan resmî olarak içki satarak geçinenler de yok değildi. Taşkent'in Çukur Köy denen yerinde Kazaklar tarafından açılmış ve her zaman Rüstem misali adamlarla gürleyip duran bozahaneler de yok değildi.

Beş ay Akmescit seferinde dolaşıp gittikten sonra Otabek dosdoğru bu Çukur Köy bozahanelerinden birine gelip inmiş gibi oldu. Onu gündüz günleri bozahanede bulmak mümkün olmasa da bozahaneye gelmediği gecesi pek azdı. Bozacı Otabek'in kimin oğlu olduğunu iyi bildiği için her işi onun isteğine bakarak yapar; o geldi mi sıradan bozacıların yanına oturtmadan kendi özel hücresine götürür, başkalarına verilen bulanık bozadan vermeyip bozanın çiçeğiyle ağırlardı.

Şimdi de o bu bozahanedeydi. Üçüncü testiyi bitirip dördüncüyü çağırmıştı. Bozacı girdi:

— Boza vereyim mi, bey? — diye sordu.

— Verin, — dedi ve: — sazcınızı da sokun!

Vakit gece yarısından da geçmiş, gündüzden beri içip yorulan müşteriler bağrışıp çağrışıp dağılmışlardı. Bozahane sakinleşmişti. Elden ele dolaşıp yorulan sazcı da boşalıp Otabek'ten büyük büyük bahşişler gördüğü için vaktin geçliğine de aldırmadan girmişti. Sazcı Otabek'in sarhoş elinden bir kâse bozayı içtikten sonra dutarını tıngırdatıp sordu:

— Hangi ezgiyi çalayım, bey ağabey?

Otabek sarhoş bir sesle ciddice cevap verdi:

— Biliyorsanız kovulma ezgisini çalın, ayrılık ezgisini çalın!

Sazcı şaşırmıştı:

— Dünyada böyle ezgilerin olduğunu ömrümde ilk kez duyuyorum, bey ağabey!

— Dünyada böyle ezgi yok mu sanıyorsunuz? Siz duymadıysanız benim duyduğum var... Bilmiyorsanız bildiğiniz ezgiyi çalın!

Sazcı dutarını akort ederken yine sordu:

— Bu ezgiler yeni mi çıktı?

— Yeni çıktı.

— Nerede duydunuz?

Otabek'in sarhoşluğu dağılmış gibi olup sazcıya baktı:

— Bu ezgileri Fergana'nın Margilan'ında duydum... — dedi.

Dutarı akort etmek için ufak tefek ezgilerden çalıp duran sazcı Otabek'in beklemediği yerde «Neva»dan başlayıverdi. Ezginin başlamasıyla onun vücudu zırr diye titremiş gibi olup son kâsesini boşalttı ve istemeden dutarın hüzünlü sesine kapıldı. Dutarın sesi sanki kendi bir hasretini söylüyor, hikâye ediyor gibi duyuluyordu. Hayır, bu hasreti o kendi dilinden söylemiyordu — Otabek'in dilinden söylüyordu... Otabek'in gözünün önünden geçmiş günleri birer birer geçmeye başladılar da sonunda «o» hatıraları, «o» sohbetleri de görünüp geçtiler... Hayır, geçmediler... onun gözünün önünde gelip durdular da öylece duruverdiler... Dutar bu manzarayı onun gözünün önüne getirip durdurunca bu faciaya kendisi de dayanamamış gibi ağlamaya başladı... Dutar kuru kuru ağlamıyordu, belki bütün kâinatı zırr diye titretip ve hasta yürekleri tir tir sarsarak ağlıyordu... Otabek artık dayanamadı da mendiliyle gözünü gizleyip ağlamaya koyuldu... O gözyaşlarını durdurmak istiyordu. Fakat şimdiki irade kendisinde değildi — bütün irade dutarın hazin «Neva»sında, takatsiz ağlayışındaydı... Dutarın ince tellerinden, tılsımlı yüreklerinden çıkan «Neva» ezgisi kendi feryadını anlayan Otabek gibi delikanlılara pek muhtaçtı. Kendi derdini anlayan bu delikanlıya gittikçe derdini açıp söylüyor, ağlayıp inleyerek söylüyordu... Dinleyen ise dünyasını unutup ağlıyor, gücünü toplayıp ağlıyor ve hasret ü elemini gözyaşıyla döküp ağlıyordu...

Sonunda «Neva» ezgisi onun bütün tenindeki suları gözünden döktürdü de feleğin ters dönüşünden şikâyet ediverdi ve dünyada yalnızca hasret olmadığını bildirir gibi kendi «savt» ezgisini yeryüzüne sevinç ve neşe yağdırarak arz etmeye başladı. «Neva»nın sihirli «savt»ı Otabek'in gözyaşlarını kuruttu da bir hafiflik bağışladı. «Neva» ile yıkanıp giden onun ümit gül bahçesinde yeni çiçekler bitip çıktı...

Bu oturuştan sonra o bir ay bozahaneye gelmeden gitti. Margilan'dan dönüp gelince yine eski âdetine devam etmeye başladı...

Otabek'in o olaydan sonraki Margilan'a gidip gelmeleri yalnızca sonuçsuz, kupkuru bir gidip gelmeydi. Bu gidip gelmelerin her birinde Usta Alim'in evine iner; ama hâlâ ondan kendi sırrını gizleyip Andican'dan dönüp geldiğini ya da gittiğini ve yol üstünden görüp gitmek için girdiğini söyleyip Usta Alim'i minnettar ederdi. O Margilan'da çok durmaz, bir gün, uzarsa iki üç gün durup dönerdi; bazen yol üstünden «Hoca Maaz» türbesinde de geceleyip giderdi. Onun on günlük yol zahmetini üstüne alıp Margilan'da yapacağı iş bu zahmetlere karşılık değer miydi, değmez miydi, okuyucu bunu aşağıdan anlar:

Margilan'dan sonuçsuz, tamamen boşa dönüp Taşkent'e gelince Kumuş'u unutmuş gibi olup üç dört gün şununla bununla avunup dolaşır, sonra bir hafta, on gün sonra yine Margilan hakkında düşünmeye başlar; düşünüp düşüncesinin dibine yetişemeyince kendini nereye vuracağını bilmeyip kalır; ondan sonra bütün acısını Çukur Köy'e havale edip on on beş gün ağır ağır içtikten sonra içkiden de lezzet almaz olur ve bunun yanında onun gönlü bir şeyin kokusunu almış gibi hisseder; sanki Margilan'a giderse bir şey olacakmış gibi, gitmeden kalırsa sonradan kendisi pişman olacakmış gibi... Bundan sonra birden Margilan yoluna düşüverir; yolda giderken kendisini dört gözle bekliyormuş gibi hissedilen Margilan'a her ne olursa olsun bir saat önce varmak için can atardı. Ama... ama Margilan kapısından girmesiyle onun hâli değişmeye başlar, yüreği kınından çıkacak derecede oynamaya koyulur; bilhassa pabuççular çarşısına yaklaşınca onun bu ıstırabı şiddetlenir; pabuççular çarşısının yakınında bu kadar değişikliğe düşen Otabek çarşının kendisinde ne hâle düşeceğini hayal etmekten aciz kalır ve çarşı göründü mü atının başını sola çeviriverir ve arkasından birinin «...gidin, kapımın yanında durmayın... utanmaz!» sesi duyuluyormuş gibi olurdu... Kendi kendine «gerçekten ben utanmazım» deyiverir ve bununla bütün beklenen, gözetilen sözler, beş günlük yol zahmetleri havaya gider; hatta hayalde değil, gerçekte düşünüp koyduğu kayınpederi ile karısını şeriata çağırma fikri de unutulur ve kaybolur; «hilekârın yüzünü kadı huzurunda mı göreyim, kendisi de kurusun, yüzü de!» der de atını dosdoğru Usta Alim'in evine doğru salardı.

Otabek Usta Alim'i pek yüksek bir dereceye koyduğu gibi onun meclisiyle de epeyce hafifler; on yıllardan beri Usta Alim'in yüreğinde saklanan ve mezara da birlikte gitmesi beklenen aşk hikâyesini tekrar tekrar dinleyesi gelir; Usta Alim de kendi ölmüş Saadet'i hakkındaki ipinden iğnesine kadar olan hatıralarını tekrar tekrar anlatıp hikâyesinin sonunda: «Alnıma sığmadı da öldü» deyiverir; bu söz Otabek'in de yüreğine soğuk su serpmiş etkisi yapıp o da gönlünden: «Benim de alnıma sığmadı da diri diri öldü» sözünü geçirirdi. Bu hâlde iki üç gün Usta Alim'in evinde durunca en son kez Margilan ile vedalaşıyormuş gibi şehrin her bir şeyine elveda nazarıyla bakar ve başı nereye eğilirse oraya gidiyormuş gibi Margilan'ın denk gelen kapısına doğru yol alırdı. Hokand'da bir iki gün, Kirovçi'de üç dört gün, Kurama, Telov ve bunun gibi köylerde de birkaç gün konaklaya konaklaya sonunda Taşkent'e gelip ulaşır yine... yine...

Otabek'in Margilan'a gidip gelmesi bu şekildeydi. Onun sırrı kendisinden başka hiç kimseye malum olmadığından, arada onun hâline gülen ve ondan hesap soran biri de yok; yalnızca o bütün hesabı kendi yüreğinden alıp kendi yüreğine veriyordu. Bu şekilde huzursuzluk ve perişanlık içinde onun ayları günleri geçip gidiyordu.$kitap$, 454) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 35, $kitap$35. Can Yakan Bir Haber ve Korkunç Bir Gece$kitap$, $kitap$Eğer tuttuğumuz hesap doğru çıkarsa, bu kez onun Margilan'a boş yere gidip gelmesinin yedinci seferiydi. 1267 yılının güzü — bu olayın üzerinden on sekiz, on dokuz ay geçip gitmişti.

Sabah çayından sonra Usta Alim kayınbiraderiyle mutfağının yanına yeni yaptığı dokuma tezgâhlarının yanında ipeğe kola vermekle uğraşıyordu. Ama o ise tezgâh odasının direğine yaslanmış hâlde bir düşünceyle meşgul gibi görünüyor, ustanın Taşkent hakkında sorduğu sorulara «öyle, evet, hayır, elbette» gibi kısa cevaplarla karşılık veriyordu. O bu hâlde yarım saat kadar bir sessizliğin sonunda sözsüzce sokak kapısına doğru çıkıp gitmeye başladı; Usta Alim gözünü işinden ayırıp sordu:

— Yolunuz nereye, Şakirbek?

Otabek dehlizin yanından cevap verdi:

— Şehri bir dolaşıp gelmek istiyorum.

— Pek iyi, — dedi usta ve: — ama öğleden sonraya kalmayın; ben pilavı demleyip sizi bekleyip otururum, olur mu?

— Olur, — dedi Otabek ve dehlizden geçip kapının önüne — sokağa çıktı. Çıkar çıkmaz öbür kapıdan Sadık da görünüverdi de Otabek ile karşılaştı. Sadık aldırmazca ona bir bakıverdikten sonra acele acele sağdaki dar sokağa yürüyüp gitti. Otabek ise dosdoğru, büyük sokağa doğru yürüdü. Hava bulutluydu. Ak bulutlar olduğundan güneşin ışığı pek kesilmemiş; güneş tül örtü içinde oturan gelinler gibi yeryüzüne süzülerek bakıyordu. Bulutların ağır ağır gidişinden sezilir sezilmez hafif bir rüzgâr esip hafifçe bir ayaz da yüze gelip çarpıyor; bu ayaz insana pek rahatsızlık vermese de bir yerlerde kızdırılmakta olan keten yağının acı kokusunu burna getirip vurmasından insanda bir huzursuzluk oluyordu. Otabek yolun ayrıldığı yere varıp durmuştu. Yüzünden tereddüt hâli seziliyordu. Bu hâl iki yol üstünde olduğundan anlaşılması kolay; çünkü bir tarafta pabuççular çarşısının yolu, öbür yanda düz sokak vardı. Uzun süre durmadan sağlam ve güçlü adımlarla pabuççular çarşısına yürüdü. Gerçi bu sokak onun yüzüne kızarıp ağarma ve bozarıp sararma renkleri veriyordu, yine de her hâlde o kararlı adımlıydı; o olaydan sonra, anaların deyişiyle «yılan çıkmış» bu sokağa ilk girişi, ilk cesaretiydi. Sokağın dönemecinde yine biraz onun adımları yavaşlasa da ilerlemeyi bırakmadan gidiverdi. Uzaktan Kutidar'ın tılsımlı kapısı görünüp duruyordu... Kapının yanındaki uğursuz söğüt ağacı da hayırsız bir işe şahitlik etmiş gibi oluyordu. Bütün gücünü sinir merkezine toplayıp bir kez daha kapıya baktı. Bu bakışında bütün geçmiş günlerini bir kez daha hatırlamış gibi oldu ve titreyişler arasında üfleyiverdi. Görünen kiraz ağaçlarının altında bir zamanlar biri onu karşılardı; şimdi ya... Şimdi kimi bekliyormuş? — sorusu beynini süpürüp geçti... O Kumuş'u tamamen kendi muhabbetinde baki biliyor ve babasının zulmüne mahkûm diye anlıyordu. Bu yüzden görünen kiraz ağacının güzle sararmış yaprağı gibi Kumuş'un zaferan yüzünü gördü; kendisi için değil, onun kalbi parçalanmış gibi oldu. Şimdi o beklenmedik bir cesarete sahip olmuş gibiydi. Gireyim mi, diye düşündü; doğrudan kendisiyle anlaşayım mı, diye cesaretlendi... Ama... ama kapının karşısındaki uğursuz söğüt ağacı ona bakıp gülüyor gibi oluyordu:

«Gidin, kapımın yanında durmayın, arsız...»

O kapıya yaklaşmak üzereydi ki bir şeyden ürküp kenara döndü. Çünkü kapıdan çıkıveren iki kişiyi görüp bunların birinin kayınpederi çıkmasından ürkmüştü. Her neyse çıkanlar yabancı adamlar olup öne doğru yürümeye başladılar. Demincek «...arsız» cümlesiyle onun girme fikri tamamen sönmüştü. Ama «birileri» hakkında ne olursa olsun bir söz duyma hevesi doğmuştu. Bu çıkanlar gerçi Kutidar'ın iti hakkında da olsa bir bilgi verirler ya, diye düşündü ve onlara yetişmek için adımlarını genişletti. Onlardan üç dört adım beride gidiyordu. Bahta karşı onlar çıt çıkarmadan gidiyorlardı. Sonunda yüz adım kadar gittikten sonra onlardan söz duymak nasip oldu; biri ötekine dedi:

— Düğün ile nikâhı bugüne yapmamız iyi oldu.

— Ne o, dula da düğün ayrı, nikâh ayrı mı olurmuş? Topu topu bir dul kızı var ya; buna düğünü ayrı, nikâhı ayrı yaparız demesine şaşıyorum.

— Sonunda Kutidar da itibarlı adam ya, — dedi ilk adam.

Can yakan bu haberi duyan Otabek'in aklı başından uçmuş gibi oldu da adım attığı yerde çivilenmiş gibi donup kaldı. Sanki üstüne bir kova kaynar su devirmişlerdi de bütün derisi ayağına sıyrılıp düşmüştü... Beş dakika kadar yol üstünde şaşkın, baygın hâlde donup durduktan sonra makine gibi birden yürüyüp gitti... «İnsanın karısını boşamadan geri al da bugün kocaya ver» dedi ve deli gibi nedense gülüverdi; kendi kendine söylenerek Margilan sokaklarında deliler gibi koşmaya başladı. Onun bugünkü hâline bakmak yürekleri yardığı gibi tasvirine de kalem gücü acizdir...

Ayın on beşi olsa da havanın bulutluluğuyla ay görünmüyor; gerçek manasıyla karanlık güzün karanlık bir gecesiydi. Birkaç yüz yıldan beri yaşayıp olağanüstü büyümüş «Hoca Maaz» türbesinin çalılığı bu karanlığa bir kaynak gibiydi. Güçlü bir rüzgâr çıkmış, bir işe hazırlanmış gibi dört bir yana koşup dolaşıyordu. Türbe çalılığının bir köşesinde tüten kütüğün yanında saçları uzayıp sakalına karışmış bir divane bu korkunç karanlığa karşı savaşır gibi gulhanı yakmaya çabalıyor, gulhanın çevresinde dolaşarak elindeki değneğiyle dört yanından eşeliyordu. Rüzgâr gittikçe güçlendi; çalılık düzensiz bir hâle girip gitti; tek tük dökülmeden kalan yapraklar hışır hışır dökülmeye başladılar; kargalar ve küçük kargalar tam uyku zamanında rahatsız edildikleri için rüzgâra karşı gösteri yapıyormuş gibi gak guk diye çalılığın üstünde dönmeye başladılar. Rüzgâr şiddetlendikçe şiddetleniyor ve bu nispette türbenin içi de bir kat daha korkunç bir hâle giriyordu; rüzgâr art arda böğürüyor, buna dayanamayan dallar budaklar kırt kırt kırılıyor, yaşlı ağaçlar gıcır gıcır yalvarma sesi çıkarıyorlardı. Rüzgâr fazlasıyla bir öfke üstündeydi; yeryüzündeki dikilmiş şeyi bükmek ezmek istiyormuş gibi homurdanıyordu. Çınarlardan birini yeri titreterek yıktı; divanenin gulhanını da kütüğüyle mütüğüyle kaldırıp çalılığın içine attı. Bütün türbe içini ateş kıvılcımıyla doldurup yine görünüşe başka bir renk verdi. Türbeyi bu hâle soktuktan sonra sanki bunun için gayret etmiş gibi biraz azaldı; aç kalmış aslan gibi homurdanıp böğürmeleri yatışmış gibi oldu. Yarım saat kadar can havliyle uçup dolaşmaya mecbur olan kargalar rüzgârın öfkesinin yatıştığını birbirlerine haber verir gibi gak gukla eski yerlerine konmaya başladılar. Göğü sarmış kara bulutlar da yer yer bölünüp ay da kara perde içinden yarım yüzünü açıp yeryüzüne bakıverdi. Kubbenin karşısındaki iki yaşlı çınarın iskelet gibi kuru dallarına rüzgârla bir yerlere uçup giden baykuş sürüsü de gelip konmaya başladılar. Ay parçalanmış kara bulutlarla saklambaç oynuyormuş gibi bir görünüp bir saklanıyordu. O yeryüzüne gülerek baktığında türbenin çalılık kısmına söylenecek bir değişiklik veremese de mezarlık kısmındaki tümsek mezarları ve onların üstündeki mermer mezar taşlarını derin bir sessizlik içinde imişler gibi takdim ediyordu. Baykuşların yuvası olan iki çınarın karşısında kubbeye karşı yapılmış eyvan-ziyaretgâh var; ama ay dik yükseldiğinden ziyaretgâhın içi kapkaranlıktı. Çınar dalları tespih gibi dizilmiş baykuşlarla dolu. Onlar ay ışığından pek hoşnut değiller; çünkü ay yeryüzüne gülerek bakmaya başlarsa onlar başlarını avuçları içine alıp yusyuvarlak olup büzülüveriyorlar. Ay bulutların altına girerse onlar rahatlamış gibi çık çık çık, ki ki ki diye ötüveriyorlar da. Bu sırada bu baykuşların ötüşü içinden inilti gibi bir ses de duyuluyor gibi oluyor.

Mescit minaresinden ruhaniyet yağdıran hüzünlü ezan sesi duyuldu da uyku kucağında yatan tabiat uyanıp cevap veriyormuş gibi çınlayıverdi. «Allahu ekber»in son tekrarında Otabek ziyaretgâh eyvanından indi de şırıldayarak akan arkın yanında abdest almaya oturdu...$kitap$, 437) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 36, $kitap$36. Gelip Bakmayan Baht$kitap$, $kitap$Artık onun ümidi fazlasıyla kesilmiş olsa da yüreğinin yanması dinecek gibi değildi. Yılan sokmuş kişi gibi şaşkın ve perişan gözleriyle çevreye tedirgin tedirgin bakışlar atıyordu. «Sonunda babası kendi muradına erdi; kızını yeni güveye teslim edip rahatladı; dün gece o...» diyor da bundan sonraki zehirli gerçeği hiçbir şekilde kendine sindiremiyor ve bunu düşünmemeye çabalayıp kendini oyalamak için çevresine tedirgin tedirgin bakışlar atıyordu.

Artık Margilan'a gidip gelmelere son verilmiş gibi ve Margilan da ondan «daha benden ne umudun var?» diye soruyormuş gibi oluyordu. O «Hoca Maaz»dan çıkıp dosdoğru Usta Alim'in evine doğru gidiyordu ve oradan atını binip ömürlük Margilan ile vedalaşmak istiyordu; ama tanıdık biri onun gözünün önüne görünüyormuş ve yabancı merhametsiz bir delikanlının kucağından kurtulmak için ondan imdat istiyormuş gibi oluyordu. Usta Alim'in kapısına yetişmek üzereydi. Tam bir hüzün içinde başını aşağı salmıştı; geçip gidenleri fark etmiyor, kor ateş gibi yanıp duran yürek ateşiyle sarhoş gibiydi. Karşıdaki Sadık'ın kapısından çıkanı da fark etmedi ve bir bakıverse de tanımamıştı. Otabek Usta Alim'in evine gelip girince Sadık'ınkinden çıkan Hamid onun arkasından bakıp yol üstünde donup kaldı...

Şakirbek'in dün sabah çıktığından beri habersiz gitmesine endişelenip oturan Usta Alim onu dehlizde görür görmez sordu:

— Eyyy, aferin size, Şakirbek, nerelerde kalıp gittiniz? Pek endişelendim ya kendim... Niye bir günde kendinizi bu kadar zayıflattınız?

Gerçekten de o kendini tanınmayacak derecede zayıflatmış, veba değmiş kişiler gibi gözleri içine çökmüştü. Çökük gözüne güçle gülüş rengi verdi.

— «Hoca Maaz»a gitmiştim...

— Ne için?

— Geceyi geçirmeye.

Usta Alim şaşkınlık içinde yine bir kez onu süzüp çıktı:

— Geceyi mi geçirdiniz?..

Otabek eyvanın önüne otururken ustayı şüphede bırakmamak için dedi:

— Çoktan beri bir gece geçireyim, diye bir hayalim vardı.

— Ermişten isteyeceğiniz dilekleriniz varmış demek, — dedi Usta Alim ve güldü. O sırada ikisi de dehlizde yürüyüp gelen ayak sesine baktılar. Kaba bir şekilde başına sarık sarmış, ustaya benzer, rengi solukça bir delikanlı girip geliyordu. Usta Alim gelenin karşılanması için yerinden kalktı: «Eyy, Usta Farfi, gelin gelin, var mısınız!» dedi. Usta Farfi selam verip Usta Alim ile görüştü. Otabek görüşmeye hazırlanmamıştı bile; ama gelenin kendisi el uzattı da «esen misiniz, misafir» diye görüşüverdi. Eyvana oturunca fatiha okundu. Usta Alim geleni hoş geldin ederken:

— Siz de gelir miymişsiniz, Usta Farfi, — diye iğneli söz atıverdi. Sağlık esenlik sorulup bittikten sonra Usta Farfi karşıdaki yeni yapılmış dokuma tezgâhlarına işaret edip dedi:

— İşler büyük ya, usta. Tezgâhları da kurup vermişsiniz.

— Tezgâhı kurduğumuza artık on beş gün kadar oldu. Fatiha okumaya gelir misiniz diye bekledim; şu vakte kadar haberiniz olmadı.

— Kendi başınızdan geçmiş, usta, — dedi; — birinin kefaletini aldıktan sonra işi bırakıp çıkmak zor; cumanın şerefiyle dostlara ahbaplara gidilmezse başka çaresi yok; sonunda kendi başınızdan da geçmiş ya.

— Hayır hayır, — diye güldü Usta Alim, — ben sizin gibi tezgâhın üstünde hiç kuluçkaya yatmış değilim; atkı ipliğini gözüm kıymıyor deseniz, ben inanırdım.

— Bu sözünüz doğru, — dedi gülerek Usta Farfi, — civcivleri kahrolasıcalar yıldan yıla çoğalıp gidiyorlar; kazanı suya attığımız gün kavga.

Usta Alim sofra sermek için hücresine girince Usta Farfi Otabek'e baktı.

— Nerelisiniz, misafir?

— Taşkent'ten.

— Pek iyi; haydi yukarı çıkın, misafir, — dedi. Otabek teşekkür edip yerinden kımıldamadı. Usta Farfi onu bir kez daha gözden geçirdikten sonra diz çöküşünü bozup bağdaş kurdu. Sofra serilip sabah kahvaltısı için demlenip konmuş çay getirildi. Usta Alim Şakirbek'i yukarı çıkmaya sıkıştırsa da o pabuçlarını çıkarmadan eskisi gibi oturup durdu. Şundan bundan konuşarak çay içmeye başladılar.

Usta Alim ile Usta Farfi'nin sözlerinden önceden bir usta başında çalıştıkları, bundan yirmi gün kadar önce Usta Alim'in usta başıyla nedense kavga ettiği ve bundan sonra kendi evine tezgâh kurup kendi başına çalışmaya başladığı anlaşılıyordu. Usta Farfi ondan öfkelenmenin sebebini sorsa da o tatmin edici cevap vermiyor, yalnızca «kötü adammış, domuz» ile yetiniyordu. O sırada Otabek elindeki kâsesini boşalttı da Usta Alim'e dedi:

— Artık bana izin verin, usta. Ben gidiyorum.

Usta Alim şaşırarak ona baktı ve:

— Niye yine gitmek istiyorsunuz? Üç dört gün kalmak istemiyor muydunuz? — diye sordu.

— Margilan'daki işlerim bitiverdi, kendim de sıkılmaya başladım...

— Öyleyse çay bitsin, ondan sonra size izin, — dedi Usta Alim ve bir kâse çay doldurup verdi. Otabek'in izin istemesiyle bölünen sorusunu Usta Farfi devam ettirdi:

— Doğrusunu söyleyin bakalım, usta; niye usta başıyla öfkeleştiniz?

— O size açıkça söylemedi mi?

— Söylemedi. Sorsam sözü başka tarafa saptırıyor.

— İmansız, söylemeye utanmış, — dedi Usta Alim ve birinden tiksinip bakar gibi büzülüverdi.

— Her neyse sizinle öfkeleşmesinin sebebini sorsam sözü kenara çeviriyor.

Usta Alim elindeki kâsesini lık diye boşalttı da usta başıyla öfkeleşmenin sebebini anlatıverdi:

— Ben Hamid'in kayınbiraderim Seyfi'ye kötü gözle bakıp dolaştığını az çok sezip dolaşıyordum... Kavga ettiğimiz günün sabahında Seyfi'yi önce işe gönderdim de kendim bir şeyle uğraşıp geç kalıp gittim. Kapıdan girer girmez atölyenin içinden birinin ağlayıp yalvaran sesini duyup şaşırdım ve atölyenin kapısını açıp girdim ki, imansız Hamid kayınbiraderime zorbalık edip duruyormuş. Kapı açılınca ürküp Seyfi'yi bıraktı da bana baktı. Ben öfkemden ne diyeceğimi bilemeyip kalmıştım. Domuz atölyeden çıkmaya başlamıştı: «Sen ile babana yirmi yıl hizmet edip sonunda senden gördüğüm iyilik bu mu oldu?» dedim. Çıt çıkarmadan çıkıp gitti. Nedense siz, Kerim ve Artık Baylar da atölyeye gelmemişsiniz. Domuz vakitten faydalanıp Seyfi'ye yapışmış. İşte aramızdan geçen bu. Onun arkasından ben de Seyfi'yi alıp çıkıp geldim de bir daha karşılaşmadan eve tezgâh kurma işine düştüm, — dedi. Usta Farfi de usta başının bu tavrından tiksinmişti:

— Vay babası lanetlik, demek böyle bir iş yaptı ha? Kendisi adam değil; daha bu onun marifetlerinin en pespayesi, — dedi ve sesini alçaltıp devam etti: — bedbaht, akılların inanmayacağı derecede olan her türlü kötülükleri yaparmış da biz bilmezmişiz.

Otabek Usta Alim'in hikâyesini dikkatle dinlemişti. Bu yüzden ondan sordu:

— Bu nasıl bir Hamid, kara çiçek bozuğu biri değil mi? Ben demin onu komşunuzun evinden çıkarken görmüştüm.

Usta Alim şaşırarak Otabek'e baktı:

— O o; siz onu nereden tanıyorsunuz?

— Onunla bir yerde konuştuğum olmuştu.

Usta Farfi Otabek'e gülüş karışık bakıverip dedi:

— Öyleyse onun pis sözlerinden iyice zevk almışsınızdır.

Otabek manalı manalı sırıttı. Onların sözü buraya gelince mendile bağlanmış bir şey taşıdığı hâlde Seyfi girip geldi; selamdan sonra Usta Farfi ile görüştü ve Otabek'e bakıp dedi:

— Dün sizi bekleye bekleye pilavımız soğuyup kaldı, bey ağabey.

— Ben bugüne mi sanmışım, — dedi gülerek Otabek.

Seyfi heyecanla bir şey söylemeye hazırlanıyordu:

— Bu gece hamamın ahırında birini öldürüp gitmişler, — dedi.

— Kimi? — diye sordu Usta Alim.

— Kim olduğunu bilmedim.

Usta Farfi cevap verdi:

— Gelişimde korbaşılar başta olmak üzere ölüyü arabaya yüklüyorlardı; öldürülen Selim Şerbetdar'ın oğlu zavallı Kâmilbek.

— Tövbe, — deyiverdi Usta Alim ve sordu: — öldüren yakalanmış mı?

— Yakalanmak nerede; ölünün kendisini ara ara güçbela gece yarısında bulmuşlar, — dedi Usta Farfi. Otabek bu haberi soğukça dinleyip oturuyordu ve fatiha okuyup kalkmaya hazırlanıyordu.

— Şüpheli var mı? — dedi usta.

— Şüpheli yok ya; ama zavallının ölümünün pek tuhaf bir güne denk gelmesi acayip, — dedi Usta Farfi ve devam etti: — Dün Kâmilbek'in Mirzakerim Ağa'nın kızıyla nikâhları olacakmış. Zavallı nikâhtan iki saat kadar önce yanına bir arkadaşını alıp hamama gitmiş ve bir anda hamamın içinden kaybolmuş; hatta onun yanındaki kişi de nereye gittiğini fark etmeden kalmış. Kızın evinde bütün şatafatı hazırlayıp Kâmilbek'in babasından tutun da nikâh kıyacak kadılara varana kadar güveyi bekleyip oturuyorlarmış. Bir sırada o birlikte hamama giren delikanlı telaşla kızın evine gelmiş; güvey bekleyip oturanlar güveyden haber sorunca o onlardan güveyi sormuş ve olayı anlatıp hamamda giysilerini de bırakıp bir anda kaybolduğunu haber vermiş. Bundan sonra nikâh nikâhta, pilav pilavda kalıp güveyi aramaya gitmişler. Sonunda gece yarısında hamamın abdesthanesinin yanındaki bir ahırın yemliğinden kanına bulanmış hâlde yatarken bulmuşlar. Zavallı abdest için ahıra girince ses çıkarmayacağı yerine hançer vurup yemliğe tıkıp gitmişler. Pek tuhaf iş... Kim öldürdü ve ne için öldürüldü, hiç kimse bilmiyor, — dedi.

Otabek tamamen anlaşılmaz bir hâlde kalmıştı. Bu haberden sevinmeyi de bilmiyor, üzülmeye de yol bulamıyordu. Rakibin öldürülmesi onun tamamen sönüp bitmiş ümidini yine geri getirmiş gibi olsa da nedense o bu işten kendine huzur kazanamamış, aksine huzursuzlanmaya başlamıştı. Bu faciadan fazlasıyla etkilenen Usta Alim «vay zavallı, zavallı» diyordu.

— Bir düşmanı olduğu belli ya sonunda? — diye soruverdi.

— Elbette vardır, — dedi Usta Farfi ve Otabek'e bakıverdi. Bu bakıştan Otabek var mı yok mu hâline girmişti. Usta Farfi devam etti: — Dünyada nasıl adam yok sanıyorsunuz; insanın rızkına tükürenler, ahiretini düşünmeyenler her yerde dolup yatıyor, — dedi ve yine Otabek'e bakıverdi... Otabek patlama derecesine varıp döndü... Usta Farfi'nin bu son bakışını Usta Alim fark etmişti ve Usta Farfi'nin bu konuda bir şey bilip de söylemekte Otabek'ten çekinip mi durdu diye düşünmüştü:

— Anlatın, Farfi Bay, bu kişi bizdendir, — dedi.

— Neyi anlatayım?

— Kâmilbek'in düşmanı hakkında bildiğinizi.

— Ben size bir şey biliyorum dedim mi? — dedi ve gülerek Otabek'e baktı: — bu adamın lafı ağzından almaya çalışmasına bakın ha?

Bu sözle Otabek biraz hafifledi.

— Bana bir iki kez bakıverdiğiniz için, bilseniz de söylemeye benden mi çekindiniz diye usta düşündüler galiba, — dedi Otabek.

— Doğrusunu söylersem, siz bu konuda bir şey biliyorsunuz; ama söylemeye Şakirbek'ten ürkerek duruyorsunuz, — dedi usta.

— Kuru iftirayı bırakın bakalım, — dedi Usta Farfi.

— Kuru iftira değil, bilerek iftira, — dedi usta ve: — Şakirbek sizin düşündüğünüz kişilerden değil; hiç çekinmeden anlatın, — dedi.

— Estağfurullah, — diye gülüverdi Usta Farfi ve biraz düşündükten sonra dedi: — Siz ile bana bu şeyin ne gereği var, usta!

— Önce söylemeyecek olduktan sonra üfürüp ima etmek gerekmez; dilden ilişince bize gereği olmasa da bileni söylemek gerek, — dedi Usta Alim.

Bilhassa ustadan da çok Otabek sabırsızlanmaya başlamıştı. Demin düşünüp durduğu gitme meselesi de onun aklından çıkmıştı; çünkü rakibinin katilinin kim olduğunu öğrenmek her şeyden çok ona ilginç ve önemliydi.

Usta Farfi artık söylemese olmayacağını anladı; bu yüzden Seyfi'ye güvenmezmiş gibi baktı:

— Yeğen, sen daha küçüksün, senin ağzına güven yok, — dedi ve: — biraz dükkânına gidip dur, öfken gelse de.

Usta Alim de kayınbiraderine kalkmasını işaret etti ve kilerden havuç alıp doğramasını emretti. Çocuk gidince Usta Farfi usulca dedi:

— Eğer şüphem doğruysa Kâmilbek'in katili Hamid'dir.

Bu söz Otabek'i şaşırtmış gibi Usta Alim'e de garip gelmişti.

— Hamid mi diyorsunuz?! — diye sordu Usta Alim.

— Hamid, — dedi ve yine usulca Usta Alim'den sordu: — siz Ömerbek'in Hamid'e yakın dost olduğunu bilirsiniz elbette?

— Bilirim; her zaman gidişi duruşu onunlaydı.

— Aferin, — dedi Usta Farfi, — o Ömerbek ile aralarına yakında bir soğukluk düştü de bundan on gün kadar önce Hamid'in korkunç bir vahşeti hakkında Ömerbek'ten bir sır duydum. Hamid Kâmilbek'i öldürürken başında olmasam da, ama o duyduğum sırrın delaletine bakarak elbette Kâmilbek'in katili Hamid fikrine düştüm... Siz bundan üç yıl kadar önce Margilan'a gelip Mirzakerim Ağa'nın kızıyla evlenen Otabek adlı Taşkentli bir delikanlıyı o kayınpeder olan Mirzakerim Ağa ile hapsedip asılmaya mahkûm ettiklerinde darağacının altından kurtarılma olaylarını hatırlıyor musunuz?.. Elbette aklınızdadır; hani biz Sarıbay'ın dükkânında çay içip oturuyorduk ya, aklınıza geldi mi?

— Aklımda var, aklımda var, — dedi Usta Alim ve Otabek'ten sordu, — belki siz tanırsınız; Taşkent'te meşhur olan Yusufbek Hacı denen adamın oğlu.

— Tanıyorum, — dedi Otabek ve hikâyeyi bu kadar uzaktan getirmesi ve kendi üstünde söz yürütmesi yüzünden derin bir şaşkınlık içinde Usta Farfi'nin ağzına bakıp donmuştu.

Usta Farfi yarım yamalak bir sesle devam etti:

— İşte bu delikanlının aldığı karısı pek nazenin bir kız olup bu kıza bizim Hamid de talipmiş. O Otabek kızla evleniverince bizim Hamid dikene yuvarlanıp aradan Otabek ile Mirzakerim Ağa'yı kaldırma fikrine düşmüş ve olmayan gammazlıklarla onları darağacının altına kadar sürüklemeyi başarmış... (Söz buraya gelince Otabek belli etmeden bir iç çekiverdi.) Usta Farfi devam edip dedi: — Ama Allah'ın hakkı nahak etmemesi sayesinde bir mektup sebebiyle beklenmedik bir yerde darağacının altından kurtuluşa çıkmışlar. Bunlar aklanınca Hamid'in kendisi hapsedilecek olmuş; ama korbaşının yardımıyla Hokand'a kaçıp kurtulmuş ve orada da rahat durmayıp Utabbay Kuşbegi'yi rüşvetçilikle suçlayarak Müslüman Topal'a dilekçe vermiş, — dedi ve sözünü burada durdurup ustadan sordu: — Kendiniz de biliyorsunuzdur; Hamid bir gece kaybolup üç ay habersiz gitmiş ve onu korbaşı delikanlıları arayıp dolaşmışlardı.

Usta Alim onaylama işareti verip:

— Anlatın siz, — dedi. Ama Otabek bu dehşetli gerçeği duymakta olan kulaklarına inanmıyor ve kendini güç bela tutup duruyordu.

— Hamid'in Müslüman Topal'a verdiği dilekçeden sonra Otabek ile Utabbay Kuşbegi Hokand'a çağrılıyorlar da sorgudan sonra yine aklanıyorlar. Ama Hamid üç ay Margilan'a gelemeden dolaşınca sonunda yine korbaşının yardımıyla gelmeyi de başarıyor. Fakat Hamid hâlâ rahat duramıyor. Fırsatı gelir gelmez yine bir kötülük yapmayı, Kutidar'ın kızını kendisinin etmeyi düşünüp dolaşıyor. Domuzun bahtına bu fırsat da denk gelip yine kötülüğe yüz koyuyor. Şöyle ki, Otabek'in Taşkent'ten de evlendiğini öğrenip onun ağzından bir boşama mektubu yazdırıyor da Mirzakerim Ağa'nın evine sokuyor.

Otabek kendini ne kadar bastırıp tutup gelmişse de artık içinden kaynayıp taşan hislerini bastıramadı — «vicdansız, domuz!» dedi de istemeden yerinden kalkıverdi. Usta Alim de kendini sakin tutamadı; «Bedbaht, kâfir!» deyiverdi. Otabek'in değişmesinden Usta Farfi şüpheye düşmek üzere olsa da, Usta Alim'in de ona katılması onu düşündürüp durmadı; Otabek dönüp yerine oturunca o devam etti:

— Bu sahte boşama mektubu hakkında Otabek'in ne yaptığı Hamid'e de malum olmuyor. Ama iş Hamid'in düşündüğü gibi sonuçlanıp bir süre sonra Mirzakerim Ağa'nın kızının boşandığı haberi çıkıveriyor. Aradan üç dört ayı geçirip bizim Hamid Mirzakerim Ağa'nın evine görücü sokuyor. Ama Mirzakerim Ağa onun görücülerini boş çeviriyor. Bir süre sonra Hamid'in sahte boşama mektubuyla kocasından ayrılan kız Kâmilbek'e veriliyor ve nedense düğünleri bir süre gecikip kalıyor da aradan bir yılı geçirip sonunda dün onların düğün ve nikâh günleriymiş ki Kâmilbek'in hamamda öldürüldüğü haberini duyup duruyoruz. İşte ben yukarıdaki sebeplere dayanarak Kâmilbek'i öldüren kesin Hamid diye düşünüyorum, — dedi.

Usta Alim başını sallayıp:

— Bundan şüphe yok, tam Hamid'in kendisi, — dedi ve kendi kendine: — Eh, yazık Müslümanlığa; bu kadar da insafsızlık olur mu; kendinin bir değil iki karın varken bir de bir delikanlının helaline göz dikmek... Hem kendi boyunun yetmeyeceğini bile bile iki arada bir günahsızın kanını dökmek — eh, şeytan evladı! — deyiverdi.

— Bu bir it! — dedi Usta Farfi; — damdaki lokmayı kendisi de yiyemiyor, başkasına da yedirmiyor; tam itin kendisi!

Otabek kendi hayatındaki faciaların kaynağı olan bir habisi sonunda ilk kez tanıyordu. Bu pis düşmana karşı kendinde kabaran bitmez tükenmez nefret ve öfke hislerini sırrının açığa çıkmasından korkup içine yutmaya mecburdu. Öyle olsa da içte kaynayan hisler kendi gölgesini onun yüzüne açıkça atıp duruyor, gözü ateş gibi yanıyor ve yüzü yüz türlü renge giriyordu.

Aradan epeyce söz kesilip kaldıktan sonra Usta Farfi dedi:

— Siz ile ben bu vakte kadar Hamid'in böyle işleri olduğundan habersiz dolaştığımıza şaşıp kalıyorum.

— Şaşıp kalmaya yer yok, — dedi Usta Alim; — siz ya yakında girip çalışmaya başladınız. Ama ben yirmi yıl onun evinde kalıp hiç de Hamid'in içindekini anlayamazdım ve her zaman gözüme ağzı kapatılmış karanlık bir çukur gibi korkunç görünürdü, — dedi ve biraz durduktan sonra bir şey bulmuş gibi bir hareket yaptı. — Bu işlerin baş etkeni elbette Hamid olsa da, ama bunda onun başka yardımcıları da var görünüyor; aklınızda mı, çoğu zaman pörtlek gözlü bir delikanlı atölyemize onu sormaya gelirdi?

— Biliyorum; bugün de Hamid ile çok görüşüyor; adı Sadık olup sizin komşunuz değil mi?

— Babana rahmet! İşte bu delikanlı ile onun annesi bu işte Hamid'in en güvenilir yardımcıları olsa gerek ki, o iki yıldan beri bu komşumun evine hep gidip gelir olmuştu. Sadıklar kendi yemeklerini de çıkaramayacak hâlde fakirlik içinde yaşayıp yıldan yıla bana azar azar yerlerinden satarak geçinirlerdi. Bir yıl kadar oldu, birden su aldılar ve Sadık evleniverdi de. Ben her neyse zavallı yolunu buldu galiba diye dolaşıyordum. Şimdi anlıyorum ki Sadık'ı evlendiren de bu Hamid'miş, — dedi ve Otabek'ten sordu: — Siz demin Hamid'in komşumun evinden çıkıp gittiğini söylemiştiniz, değil mi?

Otabek onaylama işareti verince nedense bir iç çekiverdi. Gerçekten de Usta Alim'in bu son sorusu onu iç çektirecek gibiydi. Geçmiş günlerini zehirle bulayıp gelen bu korkunç düşmanına hangi şekilde karşılık verme yollarını arayıp durduğu sırada bu soru sorulup Hamid ile demincek karşılaşmasını ona hatırlatmış ve şimdi de gülerek bakmayan bahtına lanet okutmuştu. O kendi şimdiki hayatının da büyük bir tehlike altında olduğunu ve bu tehlikenin geçmiştekilere bakınca tamamen başka bir dehşette olacağını anlıyordu.

Usta Alim mutfağa gidip pilav yapma işine girişmişti. Otabek'in birden gitme hazırlığına düştüğünü görünce:

— Bey, bunca oturduğunuzun sırasında bir yarım saate daha tahammül ederseniz pilavı yiyip yola düşersiniz. İşte ben havucu da bastım, — dedi.

Otabek dönüp oturmadı ve avlunun ortasından durup özür diledi:

— Sağ olun, usta; ben bugün acele edip sabah yola çıkan yüklerin ardından yetişmezsem olmaz.

— Pilavı bırakıp giderseniz üzülürüm; kırka dayanan kırk birine de dayanabilir.

— Oturun oturun, misafir, — dedi Usta Farfi. — Pilava havuç basıldı — pişti!

— Ben ustanın pilavını ilk kez yiyip yatıyor değilim; eğer tüccarlık esen olursa her on beş günde bir gelip ustanın canına da okurum, — dedi Otabek ve bahçeye doğru yürüyüverdi.

Usta Alim pilava havuç basmakla meşguldü:

— Ben sizi zorlamam; ama yol üstünde karnınız acıkırsa kendinize gücenin, — dedi.

Otabek meydanda atını süpürüp eyerlerken meydanın batısındaki harabe evin duvarından bir baş kalkıp buna doğru bakıp duruyordu. Bundan onun haberi var mıydı, yok muydu; ama o bu tarafa bakmadan atını eyerlemekle meşguldü. O eyerlenip biten atını avluya doğru çekmeye başladığında avluya doğru bakan baş da duvardan aşağı inip kayboldu. O atını avlunun ortasına bağlayıp eyvandaki heybe ve kürkünü alırken Usta Farfi ile vedalaştı. Atı Seyfi yedeğe aldığı hâlde Usta Alim Otabek'i sokağa uğurlayıp çıktı ve onun koltuğundan tutup ata bindirirken sitem ahengiyle dedi:

— Pilavı bırakıp gittiğinizi unutmayın, bey.

Otabek eyere oturunca sordu:

— Üzüldünüz mü?

— Niye üzüleyim; ama yolda acıkıp kalacağınız için size acıyorum.

— Hazır pilavı bırakıp gidip yolda açlıktan zorlanacağımı kendim de anlıyorum, usta, — dedi Otabek ve, — fakat devecilerle Andican'da bugün buluşmak için sözleşmiştim; onlara yetişip yol masrafları için biraz akçe vermezsem, yani kendi rahatımı gözetip sizin pilavınızı bekleyip kalırsam, beş kişiyi bile bile aç bırakmış olurum.

Usta Alim atın dizgininden elini çekip sordu:

— Andican'a geçtiğiniz sıralarda yol üstünden girip uğramaya söz veriyor musunuz?

— Elbette, — dedi Otabek; — bu on beş gün içinde sekiz arşın atlastan en az iki top hazırlayıp koyun; unutmayın!

— Aklımda var, içiniz rahat olsun!

— Hoşça kalın!

— İyi kal, Seyfi!

Kula rahvan yola düştü; kasığına âdet dışı bir iki kez inen acı kamçı darbesiyle bir anda gözden kaybolup gitti. Otabek'i uzaklaştırıp Usta Alim eve girmişti ki Cennet Abla'nın kapısı açıldı da Sadık at yedekte çıkıp geldi. O ata binerken kapının içinde görünen Hamid — «çabuk!» — emrini verdi. Sadık da Otabek'in izince atını sürüverdi...

Usta Alim Otabek'i uğurlayıp gelip eyvanın önüne otururken:

— Tabiatı pek tuhaf bir delikanlı ya, — deyiverdi.

Usta Farfi sordu:

— Bu delikanlıyla nasıl bir dostluğunuz var?

— Ben size evvelki yıl bir delikanlının Hamid'in kapısında yolunu şaşırıp dolaştığını ve benimle birlikte avluya gelip bir gün yatıp gittiğini anlatmıştım galiba?

— Ha, ha; demek o delikanlı bu mu?

— Bu. O vakitten beri her Margilan'a gelişinde ve Andican'a geçişinde benim yanıma girmeden gitmiyor. Kendisi pek ağırbaşlı ve akıllı bir delikanlı; bunun üstüne tuhaf bir tabiatı da var, — dedi.

— Tuhaflığı nasıl? — diye sordu Usta Farfi.

— Pek tuhaf, — dedi usta ve dünkü olayı anlatıp çıktı. — Dün sabah şehri bir dolaşıp geleyim diye çıkıp gitmiş ve öğle pilavına yetişip gelmek için söz de vermişti. Ben söz vaktinde pilavı demleyip oturdum oturdum; hiç gelse ya! Sonunda sizden biraz önce gelip duruyordu. Sorsam: «Hoca Maaz»da geceleyip kaldım, diyor. Gözü uykusuzluktan bir karış içine çökmüş. Pek tabiatı tuhaf bir delikanlı.

— İyi bir delikanlıymış, — deyiverdi Usta Farfi.

Pilavı yiyip bitirdiklerinde oradan buradan cuma sesi gelmeye başlamıştı. Bu yüzden çay içip oturmak nasip olmayıp Usta Farfi Usta Alim'den önce cuma namazına kalktı ve kapıdan çıkar çıkmaz kendi evinden geliyormuş gibi görünen Hamid'e rastladı.

— Ha, Usta Farfi, nasılsın? — dedi Hamid.

— Usta Alim'e gelmiştim.

— Öyleyse ziyafet bolmuş ya!

— Bol! — dedi gülerek Usta Farfi; — Usta Alim kendi evine tezgâh kurmuş, gücenip dolaşmasın diye fatihaya gelmiştim.

— Öyle mi! — deyiverdi Hamid. Birlikte gitmeye başladılar.

— Demek Usta Alim kendi evine tezgâh kurmuş, öyle mi!

— Tezgâh kurmuş.

— Ruhlar pirine adak vermeden mi?

— Kışın ruhlar pirine adağı yapıp vermek istiyor! — dedi Usta Farfi. Yine birkaç dakika aradan söz kesilip kaldı.

— Pilav yapıp vermiştir?

— Elbette.

— Başka misafir de var mıymış? — diye soruverdi Hamid. Usta Farfi Otabek'in Hamid ile karşılaştığını hatırlamıştı.

— Taşkentli bir tüccar misafiri de varmış, — dedi. Mescide yaklaşmışlardı. Hamid daha bir şey sormak istese de Usta Farfi aceleyle mescide döndü.$kitap$, 1347) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 37, $kitap$37. Rakibin İzinde$kitap$, $kitap$On altı on yedi günlük ay ak bulutun içinden süzülerek görünüyordu. Herkes yatsı namazına girip gitmiş, sokaklar su dökülmüş gibi sessizdi. Sokağın bu sessiz anından faydalanmış gibi Usta Alim'in kapısının yanına gelip duran kimsenin kim olduğunu bilmek için ay ışığına karşı düşen saçak engel oluyordu. Saçak gölgesinde ve kapı halkasında dikilip bir süre bir şeyi bekleyip duran bu kişi sonunda dikkatlice kapıyı açıp kendini dehlize attı. Yine epeyce kapının iç tarafında durduktan sonra açışındaki dikkatle kapıyı kapattı.

Ay ışığı üç köşe şeklinde dehlize düşüp duruyordu. Bu meçhul kimse ayak ucuyla yürüyüp geldi de gözetleyerek eyvana baktı. Eyvanın rafında şam yanıyor, Seyfi yatak sermekle uğraşıyordu. Meçhul kimse dehlizin karanlık kısmına kendini çekip gözünü Seyfi'den ayırmadan durmaya başladı. Seyfi yatağını serip bitirince eyvanın önünde serili duran sofra ile tabağı kaldırıp hücreye girdi. Dehlizdeki meçhul kişi sanki bunu bekliyormuş gibi ayak ucunu ara sıra atarak kendini meydanın içine çekti...

Yaprağı dökülüp kuru dallarıyla kalan meydanın içi sisli bir aydınlık; meçhul kişi yüzünü ay ışığına verip harabe evin altında dikilip durduğundan onun kim olduğunu tanımak kolaydı. Bu acı görmüş, zulüm görmüş yüz en son mücadeleye hazırlanmış bir delikanlıydı... Otabek harabe evin duvarının yanında son derece bir dikkatle içeriye kulak veriyordu. İçeriden odun yarıp ocağa ateş yakma hareketleri duyuluyor, ara sıra kadın sesi de gelip gidiyordu. O bir iki kez yavaş adımlarla harabe evlerin o başıyla bu başına gidip geldi; yani içeri atlamak için uygunca bir yer kolluyordu. Harabe binaların orta bir yerindeki gedikten atlayıp inmek daha uygun olduğu için onun altına sinip oturdu. Oturur oturmaz bir yerden ayak sesi duymuş gibi oldu da yavaşça oturduğu yere, yere sinmiş gibi yatıverdi. Ayak sesi durup öbür taraftan Usta Alim'in sesi geldi. Usta Alim'in yatsıdan dönüp geldiğini anladı ve onun meydana girme ihtimali olduğundan bu hâlde yatıp durdu.

Vakit pek yavaş ilerliyordu. O kendi her yürek atışını sayar gibi geçiriyordu. Güzün tatsız rüzgârı ciğeri kaşındırıp öksürüğü sıkıştırıyor; o sırtüstü yattığı hâlde ağzını sıkıca kapatıp yardım bekler gibi göğe gözünü dikmişti.

Aradan bir bir buçuk saat kadar vakit geçip gitti. Çevreden «cennet kuşları»nın ilk sesi bağırılıp geçti; o sırada harabe avlu tarafından birkaç ayak sesi duyuldu da o yerinden kalkıp kulak vermeye mecbur oldu. Bir süre anlaşılmaz konuşma sesleri gelip durduktan sonra pencerenin gıcırdayarak açılmasından sonra bu sesler daha da uzaklaştılar. Otabek duvara atıldı ve yavaşça yukarı yükseldi. Yıkık odanın penceresinden öbür sıradaki eyvan ve oradaki ocakta yanıp duran ateş göründü. Ama açıkça oda içinden insan sesi geliyordu. O yıkılmadan duvarın üstüne bindi ve kolayca harabe odanın içine kendini attı. Çünkü oda damı çöküp altına bastığından odanın zemini pek sığdı. Dikkatle üç dört adım bastı da odanın yıkık penceresinin yanına gelip durdu ve gözetleyerek avlunun yüzüne baktı. Karşıdaki odanın her iki penceresi de kapalı; ama aralıklarından şam ışığı görünüyor ve demincekine göre daha alçak bir sesle mırıl mırıl konuşma duyuluyordu. Aradan on beş dakika kadar zaman geçip sesler biraz yükselip gelmeye başladı. Bu arada odadan eline tabak tutmuş bir kadın çıktı da kazandan tabağa bir şey koymaya başladı. Otabek sanki bunu bekliyormuş gibi uzun bir nefes aldı ve kendini kenara çekti. Kadın tabakla odaya girip gidince içinden takılı hançerini kınından çekip aldı da ağzını ay ışığına tutup baktı ve hançerinin ucunu böğründen arkasına geçirip tuttu; yine odayı bekleyip durdu. Kadın yine çıkmış ve kâselere çorba koymaya başlamıştı. Odaya bir iki kez gidip gelip konan çorbaları taşıyıp bitirince odanın kapısını kapattı da girip gitti.

Otabek avlunun ortasına, dut ağacının yanına gelip durmuş ve güneyde kimse yok mu diye etrafı kolluyordu. O bu konuda bir kanaate varınca adım adım basarak insanların bulunduğu odanın dehliz tarafındaki penceresinin yanına yetişti ve kendini son derece sakınarak pencerenin altına oturdu. Oturur oturmaz burnuna içki ile çorba kokusu gelip vurdu. Odadakilerin sözlerini değil, hatta lokma çiğneyişlerini de duymak mümkündü.

İçeriden biri şap şap çiğneyerek diyordu:

— Artık bana verme, Sadık; Mutal Pehlivan'a veriver!

Otabek bu sesin kimin olduğunu bilmişti.

— Hep bana mı vereceksiniz; araya Cennet Ablama da veriver, ha-ha-ha!

— Bizim kocakarıya versen geri çevirmeden içip durur!

— Verirse içerim, hık... kendim kadın olsam da Mutal Pehlivanların onunu kaçırırım, hık...

Bu sözden sonra oda içini güçlü bir gülüş sesi kapladı. Gülüş yatışınca söz başladı:

— Şimdi bunu içeceksiniz, Hamid Ağabey!

— Hayır, Sadık Bay kardeşim; ben pek fazla oldum, kendisi de pek sert çıkmış.

— İçmezseniz bırakmam, vallahi...

— Mutal Pehlivan'a ver! Siz alın bakalım bunu!

— Kesin içmiyor musunuz? Kumuş Ablamın sağlığına da içmez misiniz?

Bu sözü duyan Otabek istemeden yerinden kalkıverdi. Cennet Abla'nın hi-hi-hi diye gülen sesi duyuldu.

— Araya nazik bir isim getirip koymasaydın, Allah hakkı için içmezdim. Haydi öyleyse ver bakalım; Kumuş ablanın sağlığı herkesten çok bana gerektir.

— Ha-ha-ha, nazik yerden tuttum mu?

Otabek bu sözleri duyarken güçbela kendini pencereye saldırmaktan alıkoymuştu. Arada bir hayli ufak tefek söz söylendikten sonra birinin üff diye üflediği duyuldu.

— Daha ne oldu, Hamid Ağabey?

— Bugünkü olay beni pek ürkütüverdi ya, Sadık Bay!

— Benim sözüme niye inanmıyorsunuz, sonunda! Yüz kez size söylüyorum ya, alçağı kapıdan çıkardım, daha ne kadar arkasından gidip kervanlara katılıp gidene kadar bekledim, sonra dönüp geldim, diye. Eğer o gidişiyse bugün tam Hokand'a varmıştır.

— Ey, sen bilmezsin, kardeşim!

— Vallahi bana kalırsa bu işten korkulacak hiçbir şey yok; ustayla tanışıklığı varsa onun evine misafir olmuştur; tüccarlığı varsa Margilan'a gelmiştir; sonunda giderken söylediği sözü kendi kulağınızla duydunuz ya!

— Bu düşüncen doğru ya; fakat benimle öfkeleşen bir kişinin evinde misafir olması başı karıştırıyor; hem de sizin avlunuzun yanında...

— Eğer sırrınızdan Usta Alim'in haberi varsa o zaman korksanız da değer. Ama bana kalırsa o alçak (Otabek'i söylüyor) Margilan'da karısı olduğunu da unutup gitmiş, diye düşünüyorum.

— Benim bu sırrımı sizden başka hiç kimse bilmiyor. Ömerbek ile biraz bozuşmuştuk; her neyse yine arayı açıverdik.

— Öyleyse daha neden korkuyorsunuz?

— Ben onun Taşkent'e gitmesini göz boyamak için yapılmış bir hile mi diye korkuyorum.

— Hayırdır, gitmemiş olsun da: o hâlde kendinizin dediği gibi dosdoğru yarın Selim Şerbetdar'ın yanına giderim de oğlunu Mirzakerim Ağa'nın önceki Taşkentli güveyi öldürdü, ben kendi gözümle gördüm, derim. İşte ondan sonra alçağın hâline maymunlar ağlasın! Eğer o sırrınızı bilmiş olsaydı bile çoktan gelecek işi anlayıp Margilan'dan kuyruğunu sırık etti, desenize!

— Hık... Sadık'ın sözü yerinde, — deyiverdi Cennet Abla.

Otabek bu sözün dehşetinden titreyip gitmişti. Sadık devam etti:

— Şimdi olacak işi düşünmek gerek; sizin korkaklığınızı görüp işte Mutal Pehlivan da uyumaya başlamış.

— Uyuduğum yok, hey, zıkkımından doldur bakalım!

— Mutal Bay arkadaş, — dedi Hamid, — biz birinin iyiliğini unutacak kişiler değiliz. Arkadaşınız Sadık Bay benimle birlikte eksiklik görmedi; önce Allah, sonra da ben onu evlendiriverdim... Ben biriyle dostluk edersem, hatta ondan canımı da esirgemeden gönlünü almaya çabalarım.

Sadık:

— Mutal Bay sizi pek iyi biliyor, Hamid Ağabey! Sizin nasıl bir hizmetiniz olduğuna da kanmış... Ama onun sizden bir ricası varmış.

Hamid:

— Ne ricanız var, Mutal Bay?

Mutal (sarhoş):

— Bi-bi-bir tek yarım yamalak üç dört t-t-tenge b-b-borçlarım vardı, Hamid Ağabey.

Hamid:

— Dostluk denen şey üç dört tengeyle bağlanamaz, Mutal Bay! Ben size demin söyledim: benim dostluğum dosttan canı da esirgememekle olur. Üç dört tenge değil, muhtaç olursanız otuz kırk tenge de isteyin!

Cennet Abla:

— İlahi Hamid Bay muradına maksadına ersin, hık. Dosttan ahbaptan dünyayı esirgemiyor!

Bir süre tenge sesi duyulup durduktan sonra Hamid'in sesi geldi:

— İşte, Mutal Pehlivan, şimdilik az olsa da bunu alıp durursunuz; ama hizmet hakkınız kendi yoluna olur.

Sarhoş:

— S-sağ olun, H-Hamid Ağabey; siz canı esirgemezseniz b-ben de yolunuza başımı koydum, Cemşid'in ruhu hakkı için!

Sadık:

— Bizim Mutal Bay da boş delikanlı değildir!

Hamid:

— Sofrayı toplayın bakalım, Cennet Abla!

Tabak çanağın birbirine değen sesi duyulup Otabek kendini yavaşça dehlize çekti. Ocak başında bir iki dakika kadar tabak kaşık ve ayak sesi duyulup durduktan sonra Cennet Abla avluya inip geldi ve elindeki sofra bezini dutun altında silkeleyip gitti. Otabek dönüp gelip pencerenin altına oturmuştu ki Hamid'in şu sözünü duyuverdi:

— Kapının zincirine bir bakıp gelin bakalım, imanlı Cennet Abla!

Sadık:

— Korkuyorsunuz ya, Hamid Ağabey; kapıyı kendim zincirledim.

Hamid:

— Sen daha gençsin, kardeşim Sadık Bay; siz çıkıverin, Cennet Abla!

Otabek için vakit fazlasıyla dar ve korkunçtu. Harabe odaya gideyim dese Cennet Abla'nın görmesi kesindi. Kapıyı açıp çıkıp gideyim dese oturuşun maksadı daha açılmamış olup bütün zahmeti rüzgâra gidecekti. Canı boğazına tıkanıp çevresine bakındı ve dehlizden biraz ötede Usta Alim'in duvarına dayalı duran zenbile gözü düştü. Zenbilin altına saklanmak pek tehlikeliydi; ama oturuşun maksadına kanmadan gitmek ondan da tehlikeliydi. Sır açığa çıkıverirse üç düşmana birden saldırmayı boynuna aldı. Oda kapısı açılmaya başladığında zenbilin altına girivermişti. Kendini ne kadar sıkıp büzmüş olsa da bir bakışla zenbilin altında insan olduğunu anlamak pek zor değildi. Zenbilin altında hançerini sıkıca tutup sanki fareyi gözleyen kedi gibi saldırıya hazırlanıp yatıyordu.

Cennet Abla dehlize doğru yürüyüp geldi de zenbilin altındakini fark etmeden dehlize döndü. Ay ışığından kapının zincirli olduğu açıkça görünüp duruyordu. Bu yüzden kapının yanına gidip durmadan dehlizin yarısından döndü. Döner dönmez yukarıdan uçup geçen bir iki serçenin cik cik cik sesini duyup göğe baktı. Kuzeydoğuya doğru atılıp ok gibi uçup giden serçelere bakarak dehlizden oda tarafına döndüğünü kendisi de fark etmedi. Cennet Abla eyvana çıktığında Otabek'in üstündeki zenbil dört parmak yukarı kalkmış, yine yavaşça onu basıp inmişti. Cennet Abla kapıyı açıp odaya girince o yavaşça zenbilin altından çıktı; onun yürek atışı hâlâ şiddetliydi. Pencerenin yanına yürüyüp geldi de hâlâ saldırıya hazırlanmış gibi içeriye kulak verip durdu. Cennet Abla'nın «kapı zincirli» sesini duyunca rahat bir nefes aldı ve pencerenin yanına çömeldi.

Hamid:

— Öyleyse pazartesi gecesine olsun!

Sadık:

— Biz hangi güne derseniz hazırız!

Mutal:

— Bana kalırsa şu anda gitsek diyorum!

Hamid:

— En iyisi pazartesi; ondan öteye geçmesi de yaramaz, berisi de faydasız olur; çünkü bir iki gün buna hazırlık da gerek.

Sadık:

— Daha ne hazırlığı var?

Hamid:

— Kaçırıp çıkardıktan sonra onu Margilan içinde tutup durmak olmaz: ram edene kadar bir köye göndermek gerekir. Kaçırıp çıkarmamızın pazartesi gecesinin hangi vaktine denk geleceğini de şimdiden söylemek olmaz. Kaçırıp çıkardığımız an Margilan'dan çıkarılıp gönderilmezse gündüz çıkarmak daha tehlikeli. Gece malum, Margilan kapıları kapalı olur. Bu yüzden bir kapıcıyı ele almamız elbette gerek...

Sadık:

— İyi danışma; Kutidar'ın evine nasıl gireceğiz?

Hamid:

— Meselenin bu yanını da daha düşünmemiz gerekiyormuş!

Sadık:

— En iyisi kapısından girmek!

Mutal:

— Kapısından girmek olmazsa damından aşıp ineriz!

Sadık:

— Ha-ha-ha, aferin, Mutal Efendim!

Mutal:

— Gülüşünü yersiz yapma, hey Abdikerim! Sen daha dünyaya gelip ne gördün ki sana gülmek düştü! Bu baş dünyaya gelip neler görmedi ha? Böyle kaçırma işlerini şimdi mi yapıyor sanıyorsun? Eyha-h-h, Mutal ağan neler yapmadı? Ha-ha-ha... Müslümansın, babanın ruhu için, Hamid Ağabey! Bir gece Hatem Töre'nin evine girmek gerekti; yanımda Kalender Pehlivan vardı. Gece yarısını edip Hatem Töre'nin avlusuna geldik. İşin yolunu arayıp baksak pek çetin; duvar — taş ki taş! Aşıp inmenin hiç imkânı yok. Bu müşkülü gören Kalender'in karpuzu koltuğundan düştü. Benim de biraz öyle keyfim yüksekçeydi; hançerciğimi kınından çektim de dosdoğru Hatem Töre'nin kapısına gidip çağırmaya başladım. Bu işimden ödü kopan Kalender yanıma gelip dürtmeye başladı: «Hey, Mutal, sana ne oldu?» Ben Hatem Töre'yi çağırıp durarak «sesini çıkarma, karıya benzeyen delikanlı» dedim. Kalender yanımda duramadı, beni yalnız bırakıp kaçıp gitti. Bir sırada o Hatem Töre kapının arkasına gelip «kim» dedi. Ben sesime acele eden bir renk verip «Ben, ben, çabuk açın!» dedim. Zavallı saf töre kapıyı açıverdi mi, lip diye kendimi içeri attım ve Hatem Töre'yi elinden tutup avluya götürdüm. Zavallı artık beni tanımış, niyetimin bozukluğunu da fark etmişti. Gırtlağına hançerimi dayayıp: «Canından ümidin var mı, yok mu, insafsız!» dedim. Alçağın dili pek şişip kalmıştı — «bav bav» diye mırıldanarak cevap veriyordu... Hasılı önce dehşet verip sonra güzel sözlerle onları inandırıp işimi görüp çıktım...

Bahtıma o gün tek bir zaptiye bile rastlamadı. Ey-y, Sadıkçık, sen daha ne gördün ki neyine güvendin; dana boğazlar gibi bir ikisini kesmekle adam oldun bitti mi? Sözle uğraşıp lanet olası keyif de dağılıp gitti; haydi, doldur bakalım bir ikisini!

Hamid:

— Size hayranım, Mutal Pehlivan; sizin böyle işlerinizi bilip dolaştığım için buraya çağırtıp getirdim ya!

Mutal:

— Bunu bildiyseniz yeter; bu işi bana teslim ediverin!

Hamid:

— Sadık'ın dediği gibi kapıdan girmeyi istemiyorum; çünkü zaptiyelerin ayak üstü.

Mutal:

— Öyleyse avlunun arkasından ineriz!

Hamid:

— Arkası avlu mudur?

Cennet Abla:

— Hık, o adı kurusun... Melik Bay'ın meydanı ya!

Hamid:

— Pek iyiymiş. Öyleyse damına merdiven yeter mi acaba?

Cennet Abla:

— Hık, pek yüksek.

Mutal:

— Yüksekse zararı yok; kolayı odanın dibinden delmek, koyarız!

Hamid:

— Zor olmaz mı acaba?

Mutal:

— Hepsinden de kolayı delmek; hedefini iyi alsak yeter.

Hamid:

— Bir iki saatte onu delip bitirir miydi?

Mutal:

— Kendisi meydan mı, sonunda?

Cennet:

— Meydan, hık.

Mutal:

— Yakınında adam yok mu?

Cennet:

— Yok, hık.

Mutal:

— Aferin; hedefi alıp verirseniz yarından itibaren kazmış olayım.

Hamid, Sadık:

— Aferin, sağ ol, pehlivan!

Meclisin sözü buraya gelince Otabek yerinden kalkıp dehlize geldi. Kapının zincirine elini götürdüğü hâlde düşünüp durdu ve kapıyı açmadan geri döndü. Harabe ev aracılığıyla Usta Alim'inkine çıkıp eyvanın yanında durdu; onların horultu ve hırıltılarına kanaat getirince ayak ucuyla dehlize geçti ve kapıyı açıp çıktı...

Kendi ağzından duyduğumuz gibi Sadık onu, Hamid'in talimatınca Hokand kapısından çıkarıp kervanlara katılana kadar takip edip gitmişti. Otabek bu takibi pek iyi sezdiğinden Sadık yolda kaldıktan sonra da yine bir konak ileri gitmiş ve ikinci konaktan yolu şaşırtıp Taşlak kapısından yine dönüp Margilan'a girmişti.

Usta Farfi'nin Hamid ve kendisi hakkındaki korkunç hikâyesini duyunca Margilan'da kalıp kayınpederinin evine gidip anlaşmak yerine pek aceleyle Margilan'dan çıkıp gitmiş görünmesi elbette yersiz değildi. Çünkü Kâmilbek'in öldürüldüğü bir günde Hamid'in gözü önünde kalması, bile bile kendi kendine mezar kazmak, mezar değil yalnız namusu berbat etmek ve katillik adını alıp halk önünde rezil olmak olurdu; nitekim biz yukarıda Sadık'ın ağzından duyduğumuz gibi Hamid bu iftiradan da dönmez ve kendi iftirasını mahkeme önünde mantıklı bir şekilde ispat da edebilirdi. İşte o bu korkunç, başa düşmesi kesin olan helakin defi için Margilan'dan aceleyle çıkıp gitmişti. Arkasından yapılan takibi fark etmesi ise önce bu onun bir düşüncesi olmuştu; ikincisi, atını eyerlerken duvardan kendisine bakan başla bu düşüncesinin gerçek çıktığını anlamıştı. Üçüncüsü, sokakta Usta Alim ile vedalaşırken komşunun dehlizinde görünen kişi gölgesi yine takip edileceğini pekiştirmişti.

Margilan'dan ikinci konağa inip çayhanede bir iki çaydanlık çay içip uzun uzun düşünmüş ve Margilan'a dönmenin kuru iftiraya kalmakla farksız olduğunu bir kat daha anlamış olsa da, Hamid'i meydanda muzaffer hâlde bırakıp gitmeyi hiçbir şekilde yüreğine sığdıramamış; gayriresmî olarak gizlenerek de olsa Margilan'da durmaya ve durup Hamid'in bundan sonraki planlarını öğrenmeye ve buna göre mücadele başlatmaya karar vermiş, akşam ile ikindi arasında Margilan'a girmişti.

Gelip ilk gelişinde indiği kervansaraya yerleşmiş ve yerleşip rahat edememiş; yani takibini bugünden başlatmaya karar vermişti. Hamid'in kötülük atölyesi Usta Alim'in komşusunun evinde olduğu için hiçbir tereddüt etmeden yolu doğrultup Sadık'ınkine salmıştı ki biz bundan sonraki işleri yukarıda görüp geçtik. Usta Alim'in kapısını açıp çıkınca Sadık'ın dehlizine kulak verip mırıl mırıl gelen sesi duydu ve yavaş yavaş yola düştü.

Düşmanla yüz yüze karşılaşma günü belirlendiğinden kendisinin bugünkü beklenmedik başarısı hakkında hiçbir şaşkınlık duymuyor, yalnızca pazartesi gecesiyle beyni meşguldü. Pazartesi gecesi bir değil, üç düşmanla mücadele hakkında düşünüyordu. Bu bire üç meselesi biraz onun beynini karıştırmış; adam tutmak, hükümete bildirmek, Kutidar'ı haberdar edivermek düşüncelerine kadar gelip varmışsa da izzetinefsi bu korkaklığa tamamen karşı duruyordu. Gide gide bu düşüncesini tamamen gönlünden çıkarıp attı; ne adam tutacak, ne hükümete bildirecek, ne de Kutidar'ı haberdar edecek oldu. Çünkü rakiple sevgilinin evinin arkasında tek başına dövüşmek, yarin ayakları altında kanlı toprağa karışmak — onun için pek lezzetli ve şairane gelmeye başlamıştı. Kervansaraya girerken kendi kendine:

— Tatlı ölüm, — deyiverdi.

Gerçi dünkü gece «Hoca Maaz»da geceleyip uykusuz kalmıştı; ama uzun süre bugünkü olayları düşünüp yattı. O uykuya dalarken kendini bazen kana bulanıp yatan hâlde, bazen Kumuş'u okşayıp duran hâlde görüyordu.$kitap$, 1027) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 38, $kitap$38. Pazartesi Gecesi$kitap$, $kitap$Bugünkü akşam Otabek ile Hamid'in ölüm kalım meselelerini kendi kara kucağına almış karanlık bir geceydi ve bunlardan hangisinin son saatlerinin geldiği bu karanlık gece gibi karanlıktı. Otabek bu iki hâlden tabii birini bu saat kendi gözünün önünde görüyor ve buna hazırlanıyordu; ama Hamid'in hayali yalnızca gül kokluyor, gül seyrine can atıyordu...

Altı karış genişlikte upuzun dar bir sokak, dar sokağın başında küçücük bir kapıcık vardı. Akşam ile yatsı arasında bu sokağın başına bir delikanlı gelip durdu da çevresine kimseye belli etmeden göz gezdirdi. Sokakta hiç kimse kalmamış, yolun ayağı kesilmişti; ama o epeyce karşısındaki kapı içlerini, dam üstlerini, duvar gediklerini gözetledi ve kanaat getirip dar sokağa yavaş yavaş yol aldı. Dar sokağın yarısına varınca birden arkasına dönüp baktı... Onun hareketi bir şeyden şüphelenip değil, ama arkadan düşman takibi olmasın diyeydi. Küçücük kapıcığın yanına varınca yine demincek gibi arkasına bakıverdi. Biraz düşünüp durduktan sonra kapının sağ tarafındaki duvarın yıkık yerinden yavaşça yükselip meydana göz attı. Kapının kilidi ve zinciri olmayıp yüzüne kapalı hâlde dursa da o kapıya ilişmedi, zahmetle duvara bindi. Ay batıp iyice karanlık çökmüş olsa da meydan içinin ağaçsızlığı yüzünden dikilmiş bir çöp bile seçilecek gibiydi. Meydanı insandan boş bulunca yavaşça duvardan kendini meydana attı. Meydan iki tanap genişlikte olup güneyi Kutidar ile komşusunun binalarının arkasından ve öbür üç yanı da buna benzer binalardan ibaretti. Meydana yazın bir şey ekilmiş, derin derin karıklar çekilmiş ve toprak yağmurla ıslanıp şişip ayak kaldırıp basmaya imkân vermiyor, her ayak kaldırışta üç çeyrek çamur da birlikte kalkıyordu. Zorlana zorlana meydanın güneyine geçti. Onun sol eli tarafında bir odanın arka duvarı bir hasır eni kesilip düşürülmüş olup kararıp görünüyordu. O bu kesilen yeri dün gece gelip görüp gittiği için yeniden bakıp durmadıysa da, ama onun bu binaya aldırmazca bakması mümkün değildi. Bu dibi kesilen bina Kumuş'un kendi odası olup bu oda içinde Otabek'in saadetli günlerinin tatlı hatıraları saklanıyor ve şu dakikada da onun hayat dayanağı olan Kumuşbibi oturuyordu. Otabek gözünü doldurup binaya baktı; sanki bu bakışta o dünya meleğiyle vedalaşıyordu. Epeyce binaya baktıktan sonra koynuna el atıp bir kâğıt aldı; hayal içinde kâğıdın katlarını düzeltti de geri yine koynuna soktu. Bundan sonra binaya bir kez daha göz atınca meydanın batısına yürüyüp on beş adım kadar o yerden uzaklaştı. Dam sıvası için çamur alınmış bir hendek gibi yeri dünkü gelişinde saklanmak için belirleyip gitmişti; gelip buna indi de elini şakağına koyup yanı üstü yatıverdi. Gerçi dibi kesilen bina ile Otabek'in inip yattığı çamurluk birbirine karşı karşıyaydı. Ama binaların gölgesi ve gecenin epey karanlığı yüzünden çamurlukta insan olduğunu fark etmek zordu.

Gece yarısı olup erken yatanlar artık bir uyku almışlardı. Meydan kapısı açıldı. Biri ötekinin arkasından yürüyüp iki gölge meydana girdi. Bunu fark eden Otabek hançerini kınından çıkarıp eline tutunca yüzüstü yere uzandı... İki gölge sözsüzce dibi kesilen binanın yanına gelip durdular. Gelenlerin biri Sadık ve öbürü Mutal'dı. Burnunu yere dayayıp yatan kedi gibi olup Otabek onları gözetliyordu.

Durunca fısıldayarak Sadık sordu:

— Delinmek üzere mi acaba?

— Azıcık kalmıştır diye düşünüyorum; çünkü duvarın eninden bir arşın kadar yer açılmış!

Mutal sesini yüksek yüksek çıkararak konuşuyordu; bu yüzden Sadık dedi:

— Sesini biraz alçak çıkarsana!

Mutal belinden keserini alırken ona cevap verdi:

— Daha bundan da mı korkuyorsun; belki daha türkümü de söyleyiveririm!

— Deliliğini bırak, Mutal Ağabey! Ben de yanında durayım mı?

— Durur musun, durmaz mısın — irade kendinde!

Mutal oyuğa girip kazmaya koyuldu.

— Keseri sert vurma, — dedi Sadık.

— Bana öğretme, kendim bilirim.

Sadık Mutal'ın dikkatsizliğinden korktu galiba; biraz Mutal'ın işine bakıp durduktan sonra dedi:

— Öyleyse ben kapının yanına gidip durayım; delindi mi ıslık çal.

— Olur; daha Hamid güveyin nerede kaldı?

— Sokağın başında gözetleyip oturuyordur. Islığını duyunca onu da çağırayım mı?

— Çağır, — dedi Mutal ve hışır hışır kesek düşürüp durdu.

Sadık kapıdan çıkmıştı ki Otabek yavaşça başını kaldırdı da Mutal'a doğru sürünmeye başladı. Mutal ise yıkılıp düşen kesekleri dışarı itmekle uğraşıyordu... O sırada onun koltuğunun altından uzatılan el gırtlağından kerpeten gibi sıkıverdi... Mutal güçlüydü; ama Otabek ondan da güçlüydü. Sıçrayıp gırtlağını kurtarmak için yaptığı Mutal'ın ilk hareketi boşa gitti de sol böğrüne keskin hançer şak diye saplandı... Ama o hâlâ kurtulmaya zorlanıyordu ve güçlü el daha beter onu sıkıyordu. Üç dakikalık bir mücadeleden sonra Mutal gevşedi, önceki zorlanmalardan kaldı ve bir iki kez kıvranıp sessizce can verdi. Otabek kapı tarafından gözünü ayırmadığı hâlde Mutal'ı sürükleyip kendi saklandığı çamurluğa götürdü ve korkarak gırtlaktan elini çekti. Mutal'ın başı şılk diye çamurluğa düştü de ebedî uykuya gittiği belli oldu... Otabek adım adım delinen binanın yanına gelip kapı tarafına ıslık çaldı; cevap ıslığı duyulunca deliğin içine girip oturdu. Deliğin yukarısından biraz pencere açılmış olduğu için içeriden kulağa hafifçe hırıltı duyuluyordu... Sadık yakına gelmişti; kesikten uzakça durup fısıldadı:

— Deldin mi, Mutal?

— Deldim, bu yana gel.

Sadık kesiğin yanına gelip eğildi. Eğilir eğilmez el gırtlağa denk gelmiş ve hançer karnına saplanmıştı... Sadık elindeki hançerini bir iki kez vurup baksa da değdirmek için kesiğin alçaklığı engel oldu; ama kendisi çeviktir. Otabek sıçrayıp kesikten çıktı ve bütün gücüyle Sadık'ı basıp düştü... Basıp düşer düşmez bir yeri yanmış gibi hissetti... Sol eli Sadık'ın gırtlağında, hançerli eli Sadık'ın hançerli elindeydi... Biraz gücünü toplayınca gırtlağı bütün gücüyle sıkmaya başladı. Sadık hırıldıyor, öyle olsa da elindeki hançeri bırakmıyordu. Kapı tarafından Hamid de görünüverdi... Vakit daralmıştı... Sadık'ın göğsünü kaçırıp hançerli elini kurtardı ve Sadık'ın göğsüne sapladı. Sadık'ın hançeri bir iki kez onun sırtına güçsüz güçsüz gelip değmişti. Hançerini ikinci vuruşta Sadık gevşedi ve elinden hançeri düştü.

— Hamid ağabeyine pek şefkatliymişsin, Sadık! — dedi basıp yattığı yerden Otabek. — Canını da ona kurban ettin!

Sadık inleyiverdi.

— Kim hırıldıyor? — dedi yaklaşıp gelen Hamid.

— Çabuk gelin, Hamid Ağabey, Otabek'i öldürdük! — dedi aceleyle Otabek.

— Ah! — diye yürüyüp geldi Hamid.

Otabek Sadık'ı bırakıp Hamid'in hançerli elini tutuverdi:

— Mutal öldü. Sadık da ölüm kıyısında. Şimdi siz ile ikimiz kaldık!

Hamid elini kurtarmaya çabalarken Otabek ağır ağır dedi:

— Fazla acele etmeyin, Hamid Bay; ben sizin hançerli elinizi şimdi bırakacağım; ama o vakte kadar sizinle iki ağız sözüm var!

Hamid hâlâ elini kurtarmaya zorlanıyordu.

— Zorlanmayın, Hamid Bay!

— Mert delikanlıysan elimi bırak!

— Acele etme, bırakacağım, — dedi Otabek. O sırada ayak altında yatan Sadık kalkıp kalkıp kendini atıyordu. Otabek Sadık'tan öteye Hamid'i götürdü. Hamid zorla sürüklendi. Hançerli eliyle pencereye işaret edip Otabek söze başladı:

— Siz benden de iyi bilirsiniz ki bu odada sizi bir hayli zahmetlere sokan, sınırsız can düşmanlıkları yaptıran ve hesapsız altınlar döktüren, sonunda bu dakikaya getirip durduran biri uyuyor. Eğer sizin benim ağzımdan yazıp verdiğiniz boşama mektubunuz geçerli sayılmazsa bu uyuyan benim helal eşim olup iki yıldan beri ben de onun yolunda sersemim. Demek ki siz ile benim aramızda bu biri için mücadele gidiyor. Ama siz bu vakte kadar benim üstümden başarı kazanıp geldiniz: kara çapanlı diye darağacının altlarına kadar götürdünüz, Müslümankul'un eline teslim ettiniz; bu işleriniz faydasız çıkınca adımdan boşama mektubu yazıp iki yıl eşimden ayırıp tutmayı başardınız; bu arada günahsız bir delikanlıyı da öldürdünüz. Sonunda hırsızlık yoluna düşüp iki delikanlınızı benim elimde helak ettiniz... Şimdi bana cevap verin bakalım: bu kötülüklerinizde siz haklı mıydınız?

— Haklıydım! — dedi Hamid ve silkerek hançerli elini kurtarıp sırtüstü yıkıldı. O elini kurtardığı anda Otabek işini görmüş, yani Hamid'in karnını şırt diye yarıvermişti. Hamid takatsizleşip yatarken onu beş adım öteden gözetleyip dimdik duran Otabek zehirli bir gülüş içinde «haklı mıydın?» diye sordu. Zorlanarak «haklıydım!» dedi Hamid ve elindeki hançeri Otabek'e attı; hançer Otabek'in yanına gelip düştü...

Otabek kesimhane yerinden kapıya doğru kımıldamıştı ki Hamid'den beş altı adım ötede yatan Sadık'ın «hımmm» diyen sesi duyuldu. Otabek'in gönlü bir tuhaf olmuş hâlde meydandan çıktı...$kitap$, 496) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 39, $kitap$39. Kendini Tanıtma$kitap$, $kitap$Ertesi gün hemen hemen bütün Margilan Melik Bay'ın meydanında olan işe pek şaşkındı:

— Mutal ile Sadık ise şehrin dam delen delikanlılarından; onlar Kutidar'ın evine hırsızlık için gittilerse gitmişlerdir... Ama şehrin büyük zenginlerinden sayılan Hamid'in işi tuhaf. Hayırdır, Hamid'in hırsızlık sanatı da olsun; bunları kim öldürdü? Kutidar ise sabah uykudan kalkınca bu olayı öğrenmiş; pek acayip!

Kuşluk vakti gelince Otabek kervansaray kapısından çıktı. O kendi sol elini tülbentle sarıp bağlamış ve göğsüne kaldırıp tutuyordu. Dün gece Hamid hançerli elini silkip çektiğinde hançer onun baş parmağının arasını kemiğe kadar sıyırıp geçmişti. Onun ayak atışında da biraz aksama seziliyordu.

Kervansaraydan epeyce uzaklaşmıştı ki karşıdan kendisine doğru gelen Rahmet'i gördü ve çaresiz hâl hatır sormak gerekti:

— Ha, Molla Rahmet, esen misiniz?

Rahmet aceleyle onunla görüştü:

— Ne zaman geldiniz, bey ağabey?

— Geleli bir iki gün oldu... Niye üzgün görünüyorsunuz, Molla Rahmet?

Rahmet üfleyiverdi:

— Eyyy, bey ağabey, bizim başa düşeni düşmanınıza da göstermesin!

Otabek şaşırma rengi göstererek sordu:

— Ne oldu, ev halkınızla esen misiniz?

— Kendiniz bilirsiniz, geçen yıl merhum babam vefat etmişti; bugün yine başımıza ölüm düşecek gibi oldu; dayım Hamid'i birileri deşip gitmişler.

Otabek gözlerini dönerek:

— Nerede, kimler, yarası korkunç değil mi? — dedi.

Rahmet olayın nerede olduğunu anlatıp durmadı:

— Yarası kötü; baygın hâlde hıçkırıp yatıyor. Karnını diktirmek istemiştim; cerrah olmaz, dedi.

— Deşeni söylemedi mi?

— Dil olsa söyler ya, — dedi Rahmet; — o yıkılıp yattığı yerde iki delikanlının daha ölüsü varmış... Bunlardan darbe almış mı diye düşünüyorum.

— Allah şifa versin! — dedi Otabek.

Ayrıldılar.

Otabek Usta Alim'in sokağına dönünce Sadık'ın kapısında üç dört bel bağlamış kişiyi tabut yapmakla meşgul görüp huzursuzlanıverdi. Usta Alim'in dehlizine girerken Cennet Abla ile bir başka kadının ağlama seslerini duydu... Cenazeye abdest almak için ibriğin yanına oturan Usta Alim Taşkent'e gidip giden Şakirbek'in aradan üç dört gün geçmeden dönüp gelmesine şaşırmıştı:

— Gelin gelin, Şakirbek... Taşkent'e gitmemiş miydiniz?!

Otabek eyvanın önüne otururken güldü:

— Taşkent'e gidip geldim...

Usta Alim onun şakasını anladı da abdest ala ala tuhaf bir olaydan söz açtı:

— Margilan'dan gitmediyseniz kendiniz de duymuşsunuzdur, Şakirbek; siz ile bana hayat hikâyeleri malum olan Hamid ile Sadık'ı ve bir de Mutal denen bir delikanlıyı Mirzakerim Ağa'nın avlusunun arkasında öldürüp gitmişler. Kötüler kendi cezalarını bulmuşlar.

— Duydum, — dedi Otabek ve yine gülüverdi.

Usta Alim onun bu gülüşüne dikkat etmemişti; sözüne devam edip sordu:

— Siz bunları kim öldürdü diye düşünüyorsunuz?

— Siz ya? — dedi Otabek ve yine sırıtıverdi.

— Bana kalırsa, — dedi Usta Alim, — öldüren elbette Mirzakerim Ağa'nın güveyi Otabek'tir... ne iş yapmış ama, ben ona hayranım. Ben onun Utabbay Kuşbegi'ye yaptığı muameleyi duyup yüreğine aferin demiştim... ne delikanlıymış ama!

Otabek tedirgin olup gitti. Usta Alim yüzünü gözünü silip Otabek'in elini alıp görüşmek istemişti ki gözü sarılmış tülbende düştü:

— Elinize ne oldu, Şakirbek?

— Bıçak kesip geçti...

— Kötü mü kesti?

— Biraz.

Usta Alim Otabek'in yanına oturdu ve:

— Niye Taşkent'e gitmediniz, bir engel mi çıkıverdi? — diye sordu.

— Engel çıkıverdi...

— Ne engeli? — dedi usta.

— Engel mi? — dedi Otabek ve gülümseyerek: — Ben size büyük bir günah işleyip gitmiştim... Yolda giderken günahıma pişman oldum da size tövbe etmek için Hokand'dan döndüm... Eğer siz günahımı bağışlarsanız ben şu dakikada Taşkent'e giderim.

Usta Alim şaşırarak Otabek'e baktı:

— Şaka ediyorsunuz...

— Şaka etmiyorum; eğer siz bağışlayacaksanız günahımı da şimdi itiraf ederim.

Usta Alim gülümseyerek sordu:

— Haydi itiraf edin öyleyse.

— Önceden bağışlamaya söz verin.

— Bana kalırsa sizin hiç günahınız yok... Bana bilinmeyen günahınız varsa bağışladım.

— Sağ olun, — dedi Otabek ve sordu: — ben kimim?

— Siz mi? Siz Şakirbek!

Otabek utanç karışık gülüverip dedi:

— İşte usta, benim bütün günahım sizin bugüne kadar beni Şakirbek diye bilmenizde!

— Öyleyse siz kimsiniz?

— Günahımı bağışladınız ya?

— Bağışladım.

— Ben sizin bildiğiniz Şakirbek değilim; Taşkentli Yusufbek Hacı'nın oğlu ve Margilanlı Mirzakerim Ağa'nın güveyi — Otabek!

Usta Alim biraz kendini geriye attı ve gözüne sel gibi yaş geldi.

— Siz mi? — dedi. Gelip Otabek'i kucakladı... Bu olağanüstü hâli anlayamayan Seyfi işini durdurup tezgâh odasından bakıp duruyordu. Usta ağlar hâlde Otabek'i kucaklayıp öptü de eyvana minder sermeye başladı.

— Ne yapmak istiyorsunuz, usta? — diye Otabek sordu.

— Ben kendi yeni misafirimi mindere oturtmak istiyorum, — dedi gülerek Usta Alim.

— Ben sizin minderinize çok oturdum; artık bana fazla tekellüfünüzün gereği yok.

— Doğru söylemiyorsunuz, Otabek; bugüne kadar benim minderimde oturup dolaşan Şakirbek adlı bir delikanlıydı. Şimdi ben kendi yeni misafirim olan Otabek'i ağırlamak istiyorum... Haydi Otabek, mindere çıkın!

Otabek ustanın nüktesine güldü de mindere çıkıp oturdu. O sırada Cennet Abla'nın «şehit olan yavrum» diye ağlayan sesi duyuldu da Otabek günahkâr bir yüzle Usta Alim'e baktı. O ise Otabek'in bu bakışındaki manayı sezmişti:

— Ne iş yapmışsınız, Otabek, — dedi usta, — kötülerin cezası böyle olur... Yanınızda adamlarınız var mıydı?

— Hayır.

Usta Alim Otabek'i anlayamayıp bakıp durduktan sonra sordu:

— Üç düşmana karşı tek başınıza mı?

— Tek başıma! Allah kötüye ceza verecekse böyle olurmuş.

Usta Alim tamamen şaşkınlıkta kalmıştı:

— Sübhanallah! Nasıl bir yüreğiniz varmış, Otabek! Elinizden başka yerinizde yara yok mu?

— Yok. Kalçamın üstüne biraz hançer ucu değip geçtiyse de önemsiz.

— Allah'a şükür, Otabek! Sizin bu işinizden kayınpederinizin haberi var mıydı?

— Yoktu. Bu işi şimdiye kadar bir ben ve bir Tanrı bildi. Şimdi bu sırrı bilenlerin üçüncüsü siz oldunuz!

— Estağfurullah! — deyiverdi Usta Alim; — rakibiniz Hamid'i ilk kez Usta Farfi aracılığıyla mı tanıdınız?

— İlk tanıyışım, — dedi üfleyerek Otabek; — buna da sizinle olan dostluğum yardım ettiğinden size minnettarlık etmekten acizim.

— Sizin akılların inanmayacağı kahramanlığınıza yüreğim kınından çıkacak dereceye geldi! Otabek, Hamid'in bu son planını nereden öğrendiniz?

Otabek güldü.

— Allah'a şükürler olsun ki benim çektiğim ahları boşa göndermeyip beklemediğim yerden sırrı bildirdi. Ben size hikâyemi başından anlatayım mı yoksa Hamid'in planını öğrenişimi mi?

— Başından anlatın, Otabek! — dedi heyecanla Usta Alim ve dokuma dokumakla meşgul Seyfi'ye havuç doğramasını emretti. Usta Alim'i hikâye dinlemek için hazırlanmış görünce Otabek dedi:

— Abdestin sebebi aklınızdan çıktı galiba!

— Çıkmadı, Otabek; kötünün cenazesinden iyinin hikâyesi faydalı görünüyor... Haydi, sözden gelin!

Otabek kendi gerçek dostuna ilk kez Margilan'a gelişinden tutarak hikâyesini anlatıp gitti. Onun üç yıl içinde başından geçenleri bir saatlik vakte uzayıp Seyfi pilavı tabağa koyup geldiğinde yolda rastladığı Rahmet ile hikâyesini bitirdi. Usta Alim Otabek'in omzuna vurup diyordu:

— Sizde gerçek yürek var, dostum. Bu yüreğinizle hiçbir zaman dertli kalmazsınız, Otabek! Ama benden gerçek adınızı gizleyip geldiğiniz için sizi suçlayamam. Fakat cuma gecesi Hamid'in izinden benim avluma girip bana kendinizi bildirmeden gittiğinize üzülüyorum; Allah göstermesin bir felaket olsaydı ne olurdu?

Pilavdan sonra Usta Alim şöyle bir fatiha okudu:

— Düşmanlarınızın yok olmaları gerçek olsun; sevdiğinizle artık mesut yaşayın!

Otabek teşekkür etti. Biraz daha çay içip konuştuktan sonra Otabek defterinden iki mektup çıkarıp dedi:

— Size ağır gelmezse bir hizmet vermek istiyorum, usta!

— Buyurun!

Otabek elindeki mektupları uzatıp:

— Ben bu saat içinde Taşkent'e gitmeye mecburum. Bu yüzden siz bu mektupları kayınpederimin evine kendi elinizle götürüp verirsiniz.

Usta onun bu sözünü anlayamayıp kaldı:

— Niye şimdi Taşkent'e gidiyorsunuz; kendiniz...

— Kendime mümkün değil, çünkü... iki tarafa da münasip değil. Ben şimdi gitmeye mecburum; belki kendiniz de anlarsınız.

— Anladım, — dedi usta ve: — dedikodular yatışınca gelmek ister misiniz?

— Belki... — diye durdu Otabek; — mektupların biri kayınpederime, ikincisi ona, — dedi.

— Peki.

— Kayınpederime yazdığım kısa olduğu için siz ona benden duyduklarınızı anlatıp tatmin edersiniz. Kutidar ile işinizi bitirip dönüşünüzde onun mektubunu verirsiniz, olur mu?

— Makul.

— Görüşmeniz hakkında bana bilgi yazarsanız yine minnettar ederdiniz...

— Baş üstüne.

Bundan sonra ikisi kucaklaşıp görüşünce vedalaştılar.

Otabek kapıdan çıktığında Sadık'ı gömüp gelen kişiler Kur'an okuyup dağılıyorlardı.$kitap$, 504) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 40, $kitap$40. İyiliksever Katil$kitap$, $kitap$Zaptiyeler tarafından korbaşı mahkemesine sorguya götürülen Kutidar dönüp dehlizden girer girmez bin türlü endişe içinde oturan Oftob Ayım ile Kumuş'a yeniden can girmiş gibi oldu. Kumuş babasının yanına kanat açmış gibi koşup onun sakalını okşarken sordu:

— Size zarar vermediler mi, babacığım?

— Hayır, kızım.

Oftob Ayım kocasının bu sözünü duyar duymaz Hoca Bahaeddin yoluna adayıp koyduğu yedi tenge parasını Toybeke'ye verip hemen işanın evine gönderdi ve bundan sonra kocasından sordu:

— Size suç koyamadılar mı?

— Allah'a şükür, aklandım, — dedi Kutidar. — Gerçekten de bende ne suç olsun ki, kendimiz de bu olayı uykudan kalkıp fark ettiysek. Evimizin altını kötüler delmiş olsalar da ama insan sığmayacak olması beni aklığa çıkardı. Ama insan sığacak kadar delinmiş olsaydı da beni suçlayamazlardı; zira evimizin altını delen alçaklar elbette iyi niyetle delmemiş olup malımızın ve canımızın kastında oldukları belliydi. Farz edelim katil ben görünseydim de malım ve canım uğrunda hırsızları öldürdüğüm için yine günahkâr olmazdım. Her hâlde bu facia bize zararsız olup geçti ki bunun için Hak Teâlâ'ya ne kadar şükretsek azdır, — dedi ve eyvana çıkıp tandıra oturunca Kumuş'tan sordu: — ninen gelmedi mi?

Oftob Ayım cevap verdi:

— Şiddetli hastalanmış, — ve sordu: — kimlerin öldürüp gittiğini öğrenemediniz mi?

Kutidar şaşırarak karısına baktı:

— Tuhaf söz söylüyorsun ha! — dedi. — Bu işe bütün şehir şaşkın. Kılı kırk yaran bilgeler bile bir şey dokuyamıyorlar... Ama benim gönlüme gelen şu ki, bizim malımıza göz diken hırsızlar beş altı kişi olup evi delmek üzereyken aralarına anlaşmazlık düşüp birbirleriyle bıçaklaşmış olsalar gerek.

Kumuş babasının bu keşfine karşı çıktı.

— Bu sözünüz doğru değil, baba, — dedi.

— Niye doğru değil?

— Çünkü birbirlerini öldürüp bize zarar vermeden kuru kuru gitmezlerdi.

— Tan ağarmıştır ya da onlar da takatten düşmüşlerdir, — diye cevap verdi Kutidar.

— Bu arada Hamid ne yapıp dolaşıyormuş; kendisi düzgünce zengin biri değil miydi? — dedi Oftob Ayım; o sırada Kumuş usulca annesine bakıvermişti.

— Hamid yaradılışı bozuk bir delikanlıydı, — diye cevap verdi Kutidar. — Belki onun bulduğu servet hırsızlık sayesindedir; insanın servetine bakıp hüküm yürütmek zor.

— Allah'ıma kurban olayım ki, — dedi Kumuş soluyarak ve dehşete düşerek, — kötülerin cezasını kendisi vermiş. Hırsızlar delip önüme çıktıklarında ben ne yapardım? Ah, babacığım! Ben ecelimden beş gün önce ölürdüm. Kızınızdan ayrılırdınız!.. Beni gaflet uykusu basmadıysa niye bir arşınlık duvarı kesiyorlarmış ve başımdan pencere açıyorlarmış da ben hiçbir şey sezmiyormuşum.

Oftob Ayım başını sallayıp:

— Onu söyle, kızım! — dedi.

Kutidar:

— Allah'ın ne hikmetleri var ki bu gece gündüzlerde bizim çevremizde kanlı olaylar görülmeye başladı: geçende nikâh dediğimizde Kâmilbek'i hamamda öldürüp gittiler (Kumuşbibi'nin yüzünde bir hafiflik görüldü), dün evimizin arkasında bir değil üç kişi öldürüldüler. Allah sonunu hayırlı etsin artık...

— İnşallah işin sonu hayırlıdır, babacığım, — dedi Kumuş, — çünkü bizim malımıza göz dikip kötü niyetle evimizin arkasını delenleri yerle bir ettirmesi geleceğimizin hayırlı fallarındandır, babacığım!

— Doğru söylüyorsun, kızım, — dedi Kutidar.

Kumuş kendi çıngırak gibi sesiyle devam etti:

— Bu maktuller kim olursa olsun, bizim evimizin arkasına iyi niyetle gelen kişiler değil ve bunları toprağa karıştıran da bize iyilik isteyen bir katil ya da katillerdir... Bize bu kadar iyilik eden kişi kim olursa olsun Allah ecrini versin! — dedi.

Kutidar kızının sözünü güçlendirdi.

— Bize kötü niyetle baktılarsa Allah cezalarını verdi. Bize iyilik isteyenlerin de hayırlı karşılığını verir, — dedi.

Kumuşbibi bu korkunç odada yatamayacağını bildirdiği için Oftob Ayım Toybeke'ye Kumuş'un eşyalarını ikinci odaya taşıtmaya başladı. Kutidar ise bütün gün misafirhanesine gelip giden, gönül soran dostları, yarenleri ile uğraştı.

Akşamdan sonra Kutidar daha yeni misafirlerden boşalıp içeri girmişti ki misafirhaneyi toplayıp kalan Toybeke Kutidar'ın yanına gelip dedi:

— Sizi biri çağırıyor.

— Nasıl biri, tanıdın mı?

— Tanımadım.

Kutidar üşenerek dışarı çıktı da misafirhanede oturan tanıdık olmayan biriyle soğukça görüşüp sordu:

— Hizmet?

Usta Alim Kutidar'a gülümsedikten sonra:

— İzinsiz misafirhanenize girdiğim için bağışlayın, — dedi.

— Kusuru yok, molla, — dedi Kutidar ve karşı karşıya oturdular.

— Kötülerin suikastından sağ salim kurtulmanız mübarek olsun!

— Tanrı'ya şükür olsun! — dedi Kutidar. Misafirhane kararıp gittiği için avlu süpürüp duran Toybeke'ye pencereden emretti: — Şam yakıp getir, Toybeke!

Şamın gelmesini bekler gibi Usta Alim başını aşağı salıp oturuyordu. Kutidar «bende ne işin var» der gibi ona soru nazarıyla göz atıyor ve Kur'an dinleyen kişi gibi oturan meçhul kişiye şaşırıyordu. Sonunda şam gelip rafa konunca Usta Alim murakabeden başını kaldırıp Kutidar'a baktı: — Bana şaştınız, — dedi ve koynundan mektupları çıkarıp birini Kutidar'a uzattı; — benden de bu mektup daha acayiptir, — diye güldü. Kutidar mektubun üstüne göz gezdirdikten sonra Usta Alim'in dediği gibi şaşkınlık içinde mektubu açtı... Okuyup bitirince o dehşet ve şaşkınlık içinde taş gibi donup kalmıştı... Eğer onun yanında Usta Alim olmasaydı belki o ne vakitlere kadar donup kalırdı.

— Canınızın ve ailenizin düşmanı olan bir bedbaht artık kendi yaptığının cezasını gördü; kardeşim Otabek onların tadını iyice yerine getirdi, — dedi Usta Alim ve devam etti: — bununla sizin necip aileniz dehşetli facia devirlerini geçirip artık mesut günlerin arifesine erişti. Mektubu okuyup sizin dehşete düşmeniz değil, sevinmeniz, düşmanınızı yüzüstü ettiği için Hak Teâlâ'ya şükretmeniz gerekir!

Kutidar aklını başına toplamak üzereydi ve üfleyip nefes alınca heyecan içinde sordu:

— Benimle Otabek'i hapsettiren ve darağacının altlarına gönderen Hamid mi?

— Hamid.

— Boşama mektubunu yazan Otabek değil mi?

— Hâşâ ve kellâ; Otabek böyle bir sözden habersiz. Onun adından boşama mektubu yazan da bu bedbaht Hamid.

Bundan sonra Kutidar kalkıp içeri koştu; yarı yoldan tandırda oturan Oftob Ayım ile Kumuş'a bağırdı:

— Sır açıldı!

İkisi de sıçrayıp Kutidar'a baktılar da birden sordular:

— Ne, ne sırrı?

Kutidar tandıra gidip oturmadı da eyvanın önünden durup elindeki mektubu yüksek sesle okuyup çıktı:

«Muhterem kayınpederimize! Siz ile beni karanlık zindanlara düşürüp darağacının altlarına kadar çeken, bununla kendi vahşice dileğine erişemeyince benim ağzımdan sahte boşama mektubu yazıp kapı yanından kovdurmayı başaran ve bir günahsızı şehit eden Hamid adlı bir domuzu sonunda iki yıllık sersemliğimin sonunda yardımcılarıyla toprağa karıştırmayı başardım... Sizin şanlı avlunuzun yanında olan bu mücadele elbette sizi ve ev halkınızı, hem de dostlarınızı epeyce huzursuz etmiştir. Ne çare ki kötülere sizin avlunuzun arkasında eşimin kastında oldukları sırada rastlamak gerekti ve ben bu işe mecbur kaldım. Bunun için elbette beni bağışlarsınız ümidindeyim. Yalnız sizin huzursuzlanmanız ve halkın aşağı yukarı sözü olmazsa size başka zarar olur diye düşünemiyorum. Sizden bu büyük günahım için af dileyerek, kovulmuş oğlunuz Otabek, Yusufbek Hacı oğlu».

Ama Kutidar «kovulmuş» sözünü atlayarak okudu. Mektup okunup bitince Oftob Ayım, bilhassa Kumuş Kutidar'ın demincek hâline düşmüşlerdi. Kumuş'un bu dakikadaki hâlini kalemle çizip göstermek elbette mümkün değildi. O titriyordu, morarıyordu, kıvranıyordu... Şimdiki en güçlü hissini, hissin en yüce ifadecisi olan yaşla döküyordu.

Kutidar kendi tarafından da açıklama yapıp çıktı:

— Benimle Otabek'i hapsettirip darağacının altına gönderen, Otabek'in ağzından sahte boşama mektubu yazıp birbirimizden ayıran, Kâmilbek'i öldüren, evimizin arkasını delip Kumuş'un kastında olan — hepsi de bu kötü Hamid'miş... Ama bedbahtı iki adamıyla toprağa karıştırıp giden Otabek'miş!

Oftob Ayım titreyen bir sesle:

— Utanmaz Hamid, — dedi.

Kumuşbibi:

— Zavallı beyim, — deyiverdi.

Üçü de yüreklerini durdurup toplamak için epey sessiz kaldılar.

— Kendisi esen mi acaba? — diye sordu sonunda Kumuş.

— Mektubuna bakılırsa sağ, — dedi Kutidar.

Oftob Ayım sordu:

— Kendisi neredeymiş; mektubu size kim getirdi?

Bu sorudan Kutidar'ın aklına misafirhanede oturan Usta Alim gelmişti. Yerinden fırlayıp kalktı da karısına cevap vermeden dışarı çıktı. O Usta Alim'in karşısına oturduğunda misafirhanenin yukarı penceresinin altına Oftob Ayım ile Kumuş mektubu getirenin sözünü duymak için gelip durmuşlardı.

Kutidar özür diledi:

— Getirdiğiniz haberin etkisiyle sizi unutmak üzereymişim...

— Ben bunu fark ettim, — dedi Usta Alim gülerek; — bu şekilde hilekâr Hamid'in iblisçe dessasları bir aileyi tamamen işten çıkarmak üzereydi ki bu konuda bilhassa size anlatmak fazladır. Ama aslan yürekli Otabek de bedbahtı öyle ezip attı ki bu pek az kişinin elinden gelecek iştir.

— Hırsızları öldürdüğünde Otabek'in yanında kaç adamı vardı? — diye sordu Kutidar.

Usta güldü:

— Otabek'in tek başına! — dedi.

— Üç kişiye tek başına mı? — Kutidar inanmamıştı.

— Yiğidin tek başına! — diye Usta Alim önceki sözünü tekrarladı.

— Estağfurullah... Niye bana bu konuda haber vermemiş?

— Size haber verip durmayı delikanlılık adına yakıştıramayıp hatta bana da bir şey sezdirmemiş. Ben demin bu kusuru için suçlasam: «Ben kendi azılı düşmanımla tek başına dövüşüp ya can vermeye ya can almaya karar vermiştim. Bu yüzden hiç kimseye de bildirmedim» diyor.

Kutidar bir yandan dehşete düşse, öbür yandan Otabek'in yiğit yüreğine şaşıp kalıyordu.

— Kendisi yara almamış mı? — diye sordu Kutidar.

— Kalçasından ve elinden yaralanmışsa da zararsızdır.

Usta Alim Kutidar'ın bazı itirazlarına karşı Otabek'in Kutidar tarafından kovulmasından tutun da o vakitten beri Margilan'a yedi sekiz kez gelip gittiğini, her gelişinde kendi evine gelip indiğini ve kalın dost olduklarını, öyle olsa da Otabek'in kendisinden gerçek adını gizleyip dolaştığını, cuma günü Usta Farfi'den ilk kez kendi rakibini tanıdığını, sonunda bugün ona gerçek adını açtığını anlatıp çıktı.

— Boşama mektubu sahteymiş ya, — dedi Kutidar; — niye bize bir gelişiyle bir daha gelmedi acaba?

— Çünkü onun sözüne bakılırsa siz onu ağırca bir şekilde kapınızın yanından göndermişsiniz, — diye açıkladı usta. — Taşkent'ten evlenmesinde sizin bizzat baş koymanızı yalnızca kızınızı ondan geri almak için kurulmuş bir hile sanıp bir daha kapınıza ayak basmamış; hatta karısını kadıya çağırmak hakkında fikri olsa da sizinle karşılaşmaktan kaçıp bu fikrinden de dönmüş; yani sizin kızınız olduğu için sevdiği karısından da vazgeçmeye karar vermiş.

Kutidar hâlâ Otabek'in ruhunu anlayamamıştı:

— Benden darıldıysa araya adam koysa da olurdu.

— Öyle yapsa da olurdu, — dedi gülerek Usta Alim; — ben demin ondan böyle diye sorsam, «Bana inanmayan kişi adam sözüne girer miydi, diye düşündüm» diyor. Güveyinizin tuhaf tabiatını şundan da iyice anlayabilirsiniz ki bu vakte kadar anne babası da bu faciadan habersizmiş.

— Tuhaf delikanlı, — dedi Kutidar; — benden de büyük cahillik geçmiş.

— Hepsi de kaderin işi, amca; bu arada siz ile benim hiçbir irademiz yok.

— Elbette yok, — dedi Kutidar ve sordu: — kendisi sizde mi?

— Bugün öğlende Taşkent'e gidip gitti.

Kutidar anlayamamıştı:

— Niye, niye? — diye sordu.

— Niye... sebebini ben de iyi anlayamadım.

— Dönüp geleceği vakti söylemiştir?

— Bunu sormuştum; belirsizce cevap verdi, — dedi usta ve cebini karıştırıp mektubu aldı. — Bu mektup kerimenize olsa gerek; artık bana izin, — dedi ve fatiha okuyup yerinden kımıldadı.

— Ben size sofra serdirmeyi de unutmuşum; kımıldamayın!

— Sağ olun amca, şimdilik beni bağışlarsınız; ama ileride daha büyük ziyafeti unutmazsınız, — diye güldü Usta Alim. Kutidar onu sokağa kadar uğurlayıp çıktı.

Kumuşbibi pencere arkasından bütün sözleri duymuş ve hislerini hüngür hüngür ağlayarak geçirmişti.

Oftob Ayım Kumuş ile birlikte içeri girerken sordu:

— Hamid'in kötülüğünü bize ulaştırıp dolaşan basık burunlu kadının uğursuzluğu kendi başına yetip ölenlerin biri onun oğluymuş; bildin mi?

— Ölmesinden bana ne fayda, — dedi Kumuş.

Oftob Ayım kızına şaşırmıştı.

— Faydasını görüp duruyorsun ya, sonunda.

— Faydası Taşkent'e gidip kalması mı?

— Gidip kaldıysa yine bir gün gelir.

— Gelmez, — dedi içi burkularak Kumuş; — onun bütün hareketi düşmanından öcünü almak içinmiş.

— Kim söyledi sana?

— Mektup getirenin sözünden sezdim.

Oftob Ayım güldü:

— Kocan seni bırakıp gitmez, korkma kızım, — dedi; — senin başına dikilen bu belaları kendi tatlı canından geçip def eden Otabek seni asla unutmaz; sana yazdığı mektubu babandan alıp okuyup bak bakalım önce.

Kumuşbibi ağlamaktan kızarmış gözünü büyük açıp sordu:

— Bana mektup mu yazmış?

— O adam sana diye babana bir mektup verdi ya, bilmedin mi?

— Bilmedim, — dedi. Çünkü o Usta Alim'in «belirsiz cevap verdi» sözünü duyunca tamamen kendini unutup verilen mektubu fark etmeden kalmıştı.

İki yıldan beri suretini gözünün önünden geçiremediği Otabek'in yüzünü göremese, sözünü duyamasa da yazdığı mektubu okuyup duymak Kumuş için büyük bir kıymete sahipti. Babasının dehlizden girmesiyle latif göğsü güçlü bir nefes alışla kalkıp indi de sanki Otabek ile buluşacakmış gibi yüreği oynamaya başladı. Kutidar gelip tandıra oturunca kendisine «emaneti teslim edin» der gibi bakıp duran Kumuş'a mektubu uzattı:

— Sana mektup.

Kumuşbibi utanıp durmadı ve kimden diye de sorup durmadı; hemen rafta yanıp duran şamın yanına gidip mektubu açmaya başladı. Şamın karşısında kızarmış ela gözleri, yaşla kırılmış kıvırcık kirpikleri, çatılmış kunduz gibi kara kaşları onu bir tuhaf hâle koymuşlardı. Kaşının üstüne dağılıp düşen saçlarını düzeltip mektubu okudu:

«Ay yüzlü eşim, kunduz kaşlı maşukam Kumuş Hanım'a!

Şeytanın ustası olan Hamid'in benim adımdan size yazdığı boşama mektubuyla bana karşı yanıp tutuşan yüreğinizin nefret ateşi belki artık sönmeye başlamıştır. Sahte boşama mektubunu aldıktan sonra bana hitap ederek yazdığınız fikirlerinizden belki artık dönmek üzeresinizdir... Bu mektubu yazarken muhabbetinizle dolu olan yüreğim korkunç bir gerçeğin ihtimalinden yaprak gibi titriyor ve kendi dolup taşan hasretlerini, feryatlarını ifade etmekten şaşırıyordu... Size açıkça söyleyeyim, güzel eşim: sanki benim bu mektubum sizin Kâmilbek için hasretli yaşlar döktüğünüz, ateşli ahlar çektiğiniz sırada erişir de unutulmuş, eskimiş bir yüreğin arzını dinleyemezsiniz ve yanıp duran yürek ateşinizle yakarsınız...

Ama mektubumu okumasanız da ve merhumunuz için çektiğiniz ahınızın ateşinde yaksanız da benim için farksızdır. Niye mi diyorsunuz? Çünkü siz benim şerî eşimsiniz — iyilikle de kötülükle de ben bunu ispat etmeye hazırım! Evinizin arkasında yaptığım edepsizlikler, kan dökücülükler için beni bağışlayın... Çünkü ben bu vahşiliği yapmakta iradesizdim: hayatınızın, namusunuzun korunması bunu gerektiriyordu... Elbette ben inanıyorum ki siz benim bu iyiliğim için minnettarlık edersiniz. Ama ben bu minnettarlığa kendimi layık sayamam.

Ben o gece düşmanlardan birini öldürdüm de son derecede zayıfladım; ikinci düşmandan yenileceğimi ve yolunuzda can vereceğimi kesin bilip rahatlayıp gittim... Benim için yolunuzda ve ayağınızın ucunda can vermek pek tatlıydı ve çoktan beri gayemdi. Bu yüzden size daha yakın ölmek için, ölürken son dakikamda bir kez daha kokunuzu alıp ölmek için düşman tarafından odanıza açılan pencereciğe girdim. Girdim de sizin kokunuzu aldım; hafif nefes aldığınızdaki latif uyuyan sesinizi duydum... O sırada sübhanallah... kendimde beklenmedik bir güç hissetmiştim; iki değil, iki yüz düşmana karşı durmaya kendimde kudret görmüştüm... Ben kendime bağışlanan güç kaynağını pek iyi anlıyordum; bendeki bu değişikliğin kaynağı oda içinde uyuyan bir melekti... Sizdiniz!»

Kumuşbibi mektubun bu yerine gelince kızarıp biraz okumaktan durdu ve devam etti:

«Bundan sonra ikinci düşmanın işini pencereden çıkmadan bitirdim. Bizim faciamızın asıl etkeni olan Hamid ise sanki benim elimde kedi gibi oyuncak olmuş; onu gülerek, oynayarak dilimlemiştim...

Aklınızda mı, beni darağacının altından kurtarıp bana yeni hayat bağışladığınız? Bu gece de bu ikinci ölümden kurtaran ve ikinci kez bana hayat bağışlayan yine siz oldunuz! Bu yüzden minnettarlık edecek olan siz değil, ben olmam gerekir!

Sizden değil, babanızdan bir sitemim var: sahte boşama mektubunun benim kendi elim olup olmadığını ayırt edememiş. Sanırım bu sahte mektup size de gösterilmemişe benziyor; çünkü bilhassa sizin gözünüzün önünden bu gerçek kurtulamazdı... Her hâlde kaderin bu kadar oyunları dönüp dururken biz ne de yapabilirdik? Bu konuda benden de geçen yerler vardır ki sizin ilk kez bana yazdığınız mektubun manasından dehşetli bir şekilde kendimi gaflete salmış ve mektup getireni soruşturmadan cevap mektubu verip göndermiştim. Bununla sizi de, kendimi de Hamid'in elinde oyuncak olmamıza büyük yol açmıştım. Bazı ihtimallere karşı sizinle görüşmek bana nasip olmadı. Ömrümde ilk kez gönül arzusuna karşı gittim. Çünkü bence aradaki kara diken süpürülmüştü. Bundan sonra her zaman benimsiniz. Ben Taşkent'te dolaşırım; ama gözümün önünde sizin heykeliniz! Acaba bu olmadan bana mümkün mü?! Kocanız Otabek».

Kumuşbibi mektubu okuyup bitirdi de koşar adım odasına girip gitti. Onun bu hareketinden Kutidar ile Oftob Ayım şaşırıp birbirlerine bakmışlardı. Kumuşbibi elinde ikinci bir mektup taşıyarak odadan çıktı da şamın yanında iki mektubu birbirine karşılaştırıp baktı. Bu mektup Hamid'in Otabek ağzından yazdığı boşama mektubuydu. Bu iki mektup ilk bakışta iki kişi tarafından yazıldıklarını kendi ağızlarından söyleyip duruyorlardı.

Kumuşbibi iki mektubu yan yana tutup babasına gösterdi:

— Bunlara bakın, baba! Bizi ne kadar gaflet basmış, — dedi.

Kutidar kızının maksadını anlayıp iki türlü eli hemen fark etti:

— Vicdansız, iblis, imansız, kâfir, — deyiverdi.

Kumuşbibi Otabek'in mektubunu katlayıp cebine koydu da sahte mektubu şama tutup yakarken babasından sordu:

— Bu olaydan sonra güveyiniz gerçekten gelmiş miydi?

— Gelmişti, kızım.

— Zavallıyı niye kovdunuz da niye beni, hiç değilse annemi bu gelişten haberdar etmediniz?

— Ben onun gelişini başka söze yorup size bildirmemiştim...

— Kızımızı boşamış bir kişinin Taşkent denen yerden kapınıza gelmesi size tuhaf gelmemiş miydi? — diye yine sordu Kumuş.

Kutidar utanma ve pişmanlık arasında:

— Cehalet gelince akıl kaçar, kızım, — deyiverdi.

Oftob Ayım ile Kutidar Hamid'in iblisçe işlerine «tövbe tövbe» diye karşılık verseler de, Otabek'in olağanüstü yüreğini söz arasında «bereket bulası, ömrün uzun olası» ile karşılıyorlardı. Kumuşbibi ise büsbütün başka bir kederdeydi. Karı kocanın sözleri Otabek'in Taşkent'e gidip kalması hakkına gelip dayandı da Oftob Ayım Kumuş'tan sordu:

— Sana gelişinden söz etmiş mi?

Kumuşbibi silkinme nazarıyla onlara baktı ve keskin bir ahenkle cevap verdi:

— Etmemiş!

Karı koca manalı manalı birbirlerine baktıktan sonra arada uzunca bir sessizlik başladı. Kumuş Kutidar'a soru nazarıyla bir iki kez bakıverdi de.

— Gelirse iyi, — dedi sonunda Kutidar; — gelmezse Taşkent'e kendimiz ineriz ya, — diye karısına baktı.

Bu söz Oftob Ayım'a hoş gelmediğinden yüzünü kenara çevirdi. Ama Kumuş babasından razı kalıp annesine baktı.

— Kızın her nerede olursa olsun sağ olsun, — dedi karısına Kutidar. — Kocasına teslim edip seninle benim rahatça dua edip oturmamız makul görünüyor.

— Şimdi kızınızın bir eksiği kuma belası mıydı? — dedi sıçrayarak Oftob Ayım.

Kutidar karısına gülerek baktı:

— Kocası iyi olursa kuma belası ne demek?

— Kocası bin iyi olsun, yine de kuma kumalığını yapıp durur. Meşayih bilmeden «kuma» dememişler.

Kutidar kızına bakıp güldü ve karısını avuttu:

— Her zamana değil, korkma.

— Bana kalırsa bir günü bile çok görürüm; kumayla geçirilen gün — gün mü?

— Güveyinin bunca yaptığı canbazlığı unuttun mu?

— Niye unutayım, — dedi Oftob Ayım. — Gelsin. İşte baş üstüne, evladım bir değil iki. O başka ki kızımı kuma üstüne göndermeye dişimle tırnağımla karşıyım.

— Beş altı güne de mi?

— Kaç güne?

— Bana kalırsa bir iki çocuk sahibi olana kadar dursun derdim. Sen buna razı olmazsan bir iki ay durup gelsin, hiç değilse. Bir delikanlı kızın için iki yıl sersem olunca kızını iki aylık kuma azabından esirgemek pek ayıp ya, sonunda!

Kutidar «bir iki çocuk sahibi» sözünü söyleyince Kumuş kızarıp yere bakmıştı.

Oftob Ayım kocasının son sözüyle epeyce yumuşadı:

— Bir aydan fazlasına ben razı değilim; o da güveyimin iyiliği için, — dedi.

— İşte şimdi kendine geldin, hanım.

— Kendime gelsem de gelmesem de şartım o; o da kendim birlikte gidip gelirim.

— Elbette kendin birlikte gidersin; dünürlerinle tanışman da gerekli.

— Ne zaman göndermek istiyorsunuz şimdi? — diye sordu Oftob Ayım. Kutidar biraz düşündükten sonra Kumuş'a bakıp cevap verdi.

— Otabek ile art arda koşuşmamız da pek makul görünmüyor. Ondan sonra kış günü araba yolculuğu da uygun iş değil. Bu yüzden aradaki üç ay kışı geçirip yola çıkarız, — dedi. Kumuş'un üç ay müddeti duyunca pek kabarıp gittiği için olsa gerek, — belki kendisi de bir ay içinde gelip çıkar, — sözünü de ekleyiverdi.

İkinci Kısmın Sonu$kitap$, 1230) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 41, $kitap$41. Müslümankul İstibdadına Son$kitap$, $kitap$Müslümankul'un halk üstündeki cebir ve zulmü haddini aştı. Onun istibdadı başka şehirlere pek hissedilmese de, ama merkez — Hokand halkını pek bıktırdı. Onun kendi keyfince ayda değil, haftada koyup durduğu vergiler halkın derisini yüzerken, değersiz sebeplerle kara çapanlı beyleri astırıp kestirip durması has kişileri de şaşırttı. Adıyla han olup oturan Hudayar da astırma, kestirme ve bağışlama kendi iradesinde olan Müslümankul meydandan kaldırılmadıkça kendisinin kukla gibi dolaşıp duracağını anladı. Çoktan beri ona yüreğinde kin besleyip geliyordu; ama ne şekilde kurtuluşa çıkacağını bilmedi. Çünkü onun dayanacağı Hokand beylerinin «işte» denenleri Müslümankul ve adamları (Kıpçaklar) tarafından asılıp kesilmişler, kalanları ses çıkarmaya mecalsizdiler. Çevre şehir ve köy beyleri de çoğunlukla Kıpçaklardan, yani Müslümankul'un kendi adamlarından; onlardan bir iş beklemek yine mümkün değil.

Şehir halkının hemen her tabakası Müslümankul'un tokadını yiyip gelmiş; ancak ulema takımı ondan pek razı; zira Müslümankul'un ilk dayanağı kendi Kıpçakları ise ikincisi ulemaydı. O ulema aracılığıyla kendi zulmünü meşru bir renge koymuş, kendisi için zararlı unsurları yok ederken bu ulemadan «ülülemre isyan» denen fetvayı almayı unutmamıştı. Ulemanın böyle bir istibdadı «isyan» rengiyle boyayıp vermesinin mükâfatı için Hokand ve Andican gibi şehirlere malum medreseleri yaptırmış ve bu medreselere hizmetiyle tanınan ulemadan müderrisler tayin etmişti. Ama Müslümankul'a yaklaşamayan, yani onun hizmet ve merhametinden dışarıda kalan «yarım yamalak» ulema da yok değildi.

Can ü gönülden Müslümankul'un atalığından kurtulmayı ve bağımsız olarak hükümran olmayı arzulayan Hudayar sonunda kayınpederiyle mücadelede kendine ilk dayanak olarak bu son sınıf ulemayı aldı. Müslümankul belasından kurtulduktan sonra Hudayar'ın onlara yapacağı ihsan ve bağışlar, vereceği makamların peşin gibi vaadi bereketiyle bu son tabaka — Hokand mollaları harekete geçtiler.

Müslümankul taraftarı ulema onun siyasetini şeriata ne kadar uygun gösterip geldiyse, bu sonrakiler de o kadar şeriata aykırı olduğunu ispata giriştiler. Başta bu hareket elbette «yen içinde» oldu ve bu hareketin başında Hudayar'ın kendisi durdu. İlk olarak gizlice Taşkent, Andican, Margilan ve başka şehirlerin güvenilir ulema ve beylerine Müslümankul istibdadından kurtulmakta yardım etmek için başvuru mektupları yollandı. Bu mektuplarda Müslümankul'un gayrimeşru işleri, Hokand halkına yaptığı cebir ve zulümler sayılmış; son zamanlarda hanın kendisinin de bu zulümler karşısında dayanamaz hâle geldiği söylenmiş; eğer başka şehir ulema ve eşrafından yardım olursa fiilen Müslümankul'a karşı ayaklanmaya hazır olunduğu bildirilmişti. İkinci olarak Hokand askerlerinin Kıpçaktan başka kısmına gizlice, genel olarak ötekilere karşı propaganda yürütülmeye başlanmıştı.

Andican, Margilan, Namangan gibi şehirlerden «han bu işi uygun görürlerse biz yardıma hazırız» diye kuru vaatler gelip, ama Taşkent'teki Yusufbek Hacı takımından fiilî tedbirleri de gösterilerek yazılmış bir cevap mektubu alınmıştı.

Mektupta deniyordu:

«Siz Hokand'ın kerim ulemasının Müslümankul'un kan dökücülüğünden feryada gelip ve Mustafa'nın şeriatını araya vasıta ederek yazdıkları gizli mektuplarını aldık. Biz Taşkent ulema ve eşrafından Molla Salihbek Ahund, Molla Yusufbek Hacı, serdarlardan Kasım ve Niyaz Kuşbegiler, Kerimkul ve Muhammedrecep Korbaşı hem de Kamber Şerbetdarlar bir araya oturup gerçekten de Müslümankul'un zulüm ve tecavüzünün Hokand halkı ve aynı zamanda başka şehir ve köy, kasaba ahalisi üstüne de son derece aşıp gittiğini müzakere ve mükâleme ettik. Biz fakirleri de Müslümankul'un beyhude hareketini şeriata aykırı, yurt ve il için zararlı, halkın huzuru ve ömür geçirişi yolunda halel bildik. Bu manaya o taç sahibi emirülmüminin muvafakat gösterirlerse o perhizsiz taht ve saltanat gaspçısının kovulması evladır ve yine Taşkent halkı bu konuda hakikat tarafında sebat etmeye söz verişiriz. Farz edelim siz kerimler o perhizsiz zalimi binbaşılık vazifesinden kovmaya can ü gönülden bel bağladıysanız, biz fakirlerin kısa aklımıza bir düşünce gelir. Şöyle ki, Taşkent Hokand hükümetinden yüz çevirmiş olup kendi nefsine bağımsızlık ilan etsin. Bu takdirde itaatten baş çeviren Taşkent üstüne elbette zalim Müslümankul ordu çeker. Bu ordu arasına siz kerimler kendi adamlarınızı daha çok sokmaya çaba gösterip ve yine cenab-ı taç sahibi de birlikte gelsinler. Ordu Taşkent'e varınca biz dışarıdan ve siz içeriden olup Müslümankul'u aradan kaldırırız. Bu danışma fakirlerin kısa akıllarımıza çok tefekkürlerden sonra gelip, yine doğru görüş kendilerindedir. Ama bu takdirde kan dökülmeden maksat hâsıl olur mu diye düşünürüz. Yine gizli kalmasın ki Taşkent beyi olan zat hakkında endişe gerekmez; zira o kişi halkın huzuru yolunda canbazlık eden kişidir. Biz danışma için ne desek o boyun büktürmez. İnşallah bu düşüncemiz kerimlere uygun gelirse cenab-ı taç sahibinin rızalarını almak ve imkânı olursa o cenabın şerif adlarından bizlere bir onay mektubu yazmak ricamızdır. Ta ki biz güvenle maksada başlayalım».

Bu mektup Hudayar'ın eline geçtikten sonra mektupta gösterilen tedbiri pek uygun buldu ve çabucak kendi adından teşekkür ve onay mektubu yolladı. Onayı aldıktan sonra yukarıda anılan Taşkent eşrafı bir meclis kurup oturmaya Nurmuhammed Kuşbegi'yi (Taşkent hâkimini) de çağırdılar. Mecliste handan ve ulemadan alınan başvuru mektubunu okuyup Nurmuhammed Kuşbegi'ye dinlettiler. Meclise toplananlardan Yusufbek Hacı ve Molla Salihbek Ahund kuşbeginin pir diye itibar ettiği kişiler oldukları için ilin huzuru ve memleketin bayındırlığı adına bu teklifi, yani Hokand'a karşı isyan etmiş gibi durmayı o kendi boynuna aldı. Bundan anlaşılıyor ki Nurmuhammed Kuşbegi de kendi velinimeti olan Müslümankul'un tuttuğu siyaseti yurt menfaatine aykırı bilmiş. Çok geçmeden Nurmuhammed Kuşbegi Hokand'dan baş çevirip kendi önüne bağımsız hükümet ilan etmiş oldu ve Yusufbek Hacıların düşündüğü tedbirler tam beklenen sonuçları vermeye başladı. İtaatten baş çeviren Taşkent'e karşı Müslümankul'un tepe saçı dikilip edep verme niyetiyle sefer hazırlığını kurdu. Taşkent'e karşı bilhassa öfkelenmiş görünen Hudayar da bu seferin hazırlığını birlikte gördü ve Müslümankul ile birlikte Taşkent üstüne çıktılar. Yol üstünde de Taşkent ile gizlice söz alışıp hareket çizip durdular. Müslümankul'un öncüsü Çırçık kıyısına gelip varınca kuşbegi başta olmak üzere Taşkent delikanlıları da suyun beri yüzünde düşman bekleyip duruyorlardı. Öğle vakti iki düşman birbirine karşı geldiler. Hokandlılar soluk vermeden Taşkent ordusunun tüfeklerine ateş verdi. Müslümankul'un beklemediği yerde ordusundan bir bölüğü kendi üstüne saldırı başlattı ve bir fırkası Taşkent delikanlıları tarafına kaçıp geçti. Müslümankul'un kendi delikanlıları (Kıpçaklar) şaşkınlıkta kalıp Müslümankul'un savunmasını da kaçmayı da bilmeden kaldılar. Kendi üstüne sığırcık gibi saldırıp gelmekte olan Hokandlı ve Taşkentlilere karşı kendinde güç olmadığını bilen Müslümankul bir at ve bir kamçı güçbela ordudan çıkıp kaçtı ve bir hayli yola kadar kovalandı. Başının arkasından kaçmak isteyen Kıpçak delikanlılarına tellal nida etti:

— Kıpçak kardeşler! Bizim bütün düşmanlığımız Müslümankul'aydı! Siz kardeşler önceden hanın yanında nasıl hizmetteydiyseniz şimdi de o vazifede kalırsınız; ama Müslümankul'a taraftarınız varsa sessizce ordudan çıkıp gitsin!

Kıpçak delikanlıları da bir yere toplanıp kendi taraflarından tellal koydular:

— Biz Müslümankul'u tanımayız! Bizim başımız Hudayar Han'dır!

Bundan sonra Kıpçak ve Özbek birlikte karışıp gitti; sanki bütün düşmanlık Müslümankul ile birlikte gitmiş gibi olup iki halk birbiriyle görüştü. On binlerce halk yeniden Hudayar'a itaat izhar edip gerçek hanlıkla onu kutladılar.

Taşkent halkı izzet ikram altında hanı ve Hokand askerini şehre indirip ordada üç gün ziyafet verdiler. Ziyafet sırasında birliğin faydaları, dağınıklığın zararları söylendi. Kuşbegi ve Yusufbek Hacıların teklifiyle Müslümankul'un yerine Utabbay Kuşbegi (Margilan hâkimi) binbaşı belirlenip dördüncü gün Hudayar Han ordusuyla Hokand'a döndü.

Kış çıkmak üzereydi. Müslümankul olayından yirmi gün kadar sonraydı. Muhammed Recep Korbaşı'nın evinden iki üç kez tekrar tekrar adam gelince Yusufbek Hacı çaresiz kalıp gitmeye mecbur oldu.

Toplantıda Muhammedniyaz Kuşbegi, Kasım Binbaşı, Kamber Şerbetdar, Kerimkul Pençyüzbaşı'dan tutarak Taşkent'in olgun eşraf ve ileri gelenlerinden on beş kadar kişi vardı. Misafirler için meyve çerez, bol yağlı yemekler çekildi. Ziyafet boldu. Yemek sırasında Niyaz Kuşbegi konuşup toplantının maksadıyla meclis ehlini tanıştırıp gitti:

— Ağalar, kardeşler! Belli oldu ki kardeşler bir ten, bir can olurlarsa Kıpçak uğursuzluğundan kurtulmak pek zor düşmezmiş. Bundan bir ay önce biz ne hâldeydik? Müslümankul'un amansız kılıcı kardeşin boğazındaydı. Allah Hacı ağamızın ömrünü uzun edip çoluk çocuğunun sahipliğini göstersin ki önce onun akıllı tedbiri, ondan sonra kardeşin bir yakadan baş çıkarması sayesinde Müslümankul belasından kolayca kurtulduk. Ama bu kurtuluşu gerçek kurtuluş saymak olmaz. Niye derseniz, ak it olmazsa kara it tabağa kaşığa değmekte. Daha biz çöl Kıpçak ilinden kesin olarak kurtulmuş değiliz. O Müslümankul olmazsa başka bir Alimkul'un baş kaldırması kesin, — dedi kuşbegi ve sofradan çekinip devam etti. — Nurmuhammed'in görüşü için, bütün irade kendi elimizdeyken Utabbay'ı binbaşı belirleyip gönderdik... Bu da kendimizin en büyük hatalarındandır. Ben o günden beri kendi kendime boğulup dolaşıyorum: Müslümankul'un iti olmasa kendimizden binbaşı olacak adam kurudu mu, diyorum. Hayır ağalar, demiri tavında dövmek gerek! Ne zamana kadar biz bu çöl itleriyle sen ben diye dolaşacağız? En iyisi şu ki bu baş ağrılarını bir seferde aradan kaldırıp rahatlayalım. Biz buradaki kardeşlerle danışıp bir söze karar verip koyduk. Ama bu danışmanın Hacı ağamıza da uygun gelmesinden şüphe etmiyoruz. Bu düşüncemize han da bir şey demese gerek. Hokand, Margilan, Andican, Oş ve başka yerlerin kardeşleri de bu sözden baş çevirmezler. Niye derseniz, Kıpçak denen pislik herkesi canından bezdirdi, — dedi ve enfiye kabağını vura vura bir tutamını dilinin altına attı.

Yusufbek Hacı o söz söylenirken elindeki kâsesini çalkalayıp ağır bir hâl geçirmiş ve derin bir sessizliğe dalmıştı. Ötekiler ise Niyaz Kuşbegi'nin sözünden sonra hemen hepsi bir gözle Hacı'nın yüzüne dikilmişlerdi. Hacı çıt çıkarmadan oturup durunca Kamber Şerbetdar kendi ince sesiyle kuşbeginin sözünü güçlendirdi:

— Sözünüz pek doğru, kuşbegi, — dedi; — sizin dediğiniz gibi bize iki yol var: Kıpçağı kırıp yok etmek ya da büsbütün Kıpçak elinde kalıp gitmek.

Yusufbek Hacı başını kaldırıp Kamber Şerbetdar'a baktı ve meclisi yan gözle süzüp çıkıp yine sessiz kaldı.

Kerimkul Pençyüzbaşı Hacı'yı dürtmek maksadıyla:

— Danışılan iş dağılmaz, demişler. Hacı ağamız düşünüp cevap versinler bakalım, sonunda, — deyiverdi.

— Bilmiyorum... — dedi sonunda Hacı; — sizlerin maksadınızı mı anlamadım yoksa anlasam da bana mı uygun gelmedi, şaşkınım.

Niyaz Kuşbegi başını kaşıyıverdi:

— Neye şaşkınsınız, Hacı!

— Maksadınız Kamberbek'in dediği gibi Kıpçağı kesmek mi?

Kuşbegi tereddütsüz cevap verdi:

— Kesmek!

— Sizleri, — diye alayla güldü Hacı, — bu işe ne ve kim mecbur ediyor?

Kuşbegi yarenlerine bakıverdi:

— Sorunuz tuhaf, — dedi; — sebebi bizlerden de çok size malum olsa gerek ya.

— Doğru söylüyorsunuz, — dedi Hacı başındaki sarığını alıp; — Müslümankul'u kovmaya mecbur olmuştuk — kovduk. Bütün kötülük onun başıyla birlikte gitmiş gibi Kıpçak kardeşlerle barıştık; Kıpçakların eski düşmanlıkları bitti... Öyleyse bize daha ne gerek?

Hacı'nın bu sözü meclisi birbirine baktırıverdi. Ama kuşbegi sırrı kaptırmamak için çabalar gibi güldü:

— Müslümankul artık rahat durur mu sanıyorsunuz?

— Elbette sanmıyorum; ama Müslümankul rahat durmaz diye yaşlı kuru Kıpçağa kılıç çekmek hiçbir akla sığacak söz değil. Kendiniz söyleyin bakalım kuşbegi, biz bugüne kadar kötülüğü kimden gördük? Kıpçak adlı halktan mı yoksa onun sayılı birkaç kişisinden mi?

— Hakikati söylersek, biz Kıpçak denenin her birinden tokat yiyip geliyoruz.

— Sözünüzde yanlışlık var, kuşbegi! Eğer siz hakikate bakarsanız iki halkı birbirine soğuk gösterip düşmanlık tohumu saçıp gelen birkaç kişi var... Bana kalırsa memleketi huzura kavuşturmak için bunlar hakkında düşünmek gerek; yoksa dört alçak yüzünden bütün bir halka saldırmak değil!

— Sizin dediğiniz gibi kötü dört tane değil, Hacı! Çölden gelen her Kıpçak bizim omzumuza binmek istiyor; bizim tabağımıza burnunu sokmak istiyor — buna gelince işi biraz hafif düşünüyorsunuz, Hacı ağa!

Kasım Binbaşı:

— Hacı ağamın bütün sözleri yalnız merhametten söyleniyor, — dedi; — ama düşünmek gerek ki Kıpçak bugüne kadar az mı kardeşin kanını döktü? Geçen gün Marecepbek ile hesaplaşıp baksak, Hokand'ın kendisinden iki yıl içinde yetmiş sekiz bey öldürülmüş. Daha bu hesaba halktan öldürülen zavallılar girmiyor.

— Ben bu hakikatlerden dönüp durmuyorum, binbaşı. Ama biz sana sen diye cevap vermesek, bizimki akıl ve insaf dairesinden çıkmasa diyorum...

Aradan biri Hacı'nın sözünü kesti:

— Akıl, insafla iş yapa yapa artık pek bıktık.

Hacı sustu; kendi bunca sözlerinin havaya gidip durduğunu, meclisin Niyaz Kuşbegi ruhunda gittiğini iyi sezdi. Bundan başka Niyaz Kuşbegi'yi böyle bir fikre gelmesi için neyin mecbur ettiğini — bunu da açıkça anladı. Niyaz Kuşbegi'nin bütün kininin Utabbay'ın binbaşı belirlendiği günden başladığı, «benim durduğum yerde Kıpçak binbaşı olsun mu!» kini arasında bu fikrin yalnızca onun tarafından meydana çıkarıldığı Yusufbek Hacı'nın düşüncesinden geçti. Meclisin öteki üyelerine ise işsizlikten iş çıkarmaya talip boş gezenler diye baktı.

Elbette il faydasından çok kendi menfaatini öne süren bu çıkarcı beylere karşı Hacı'nın soğukkanlılığını koruyabilmesi ve sinirlenmemesi mümkün değildi.

— Beyler, — dedi, — benim bütün düşüncem yurt, il menfaati noktasından durarak söyleniyor. Ben hiçbir zaman inkâr edemem ki yalnız kendi garezi yolunda iş yapan pis kişiler Kıpçaklar arasında olduğu gibi bizde de yok değil... Belki ötekilerde onlarca ise bizde yüzlerce var. Kendisi bizim gözümüze it gibi soğuk görünen Kıpçak oğlu Nurmuhammed'in il için yapıp durduğu doğru hizmeti ben kendi ömrümdeki Taşkent beyleri arasında ilk kez görüyorum. Bunu siz iyiler de inkâr edemezsiniz. Öyleyse kabahat Kıpçakta değil, belki onun şahsi menfaati yolunda iş gören başlarında; ve Kıpçakların düşündüğü gibi günah kara çapanlılarda olmayıp belki onun üç dört manasız beyinde!.. Kardeşler! Rus kendi içimizden çıkacak fitne fesadı bekleyip kapımızın dibinde silah dökmüş yatıyor. Böyle mahşer gibi bir günde biz gerçek düşmana vereceğimiz gücümüzü kendi elimizle öldürsek, sen falan diye kırılışsak hâlimiz ne olur? Bu konuda da düşünenimiz var mı? Günümüzün kâfir eline kalması hakkında da düşünüyor muyuz yoksa buna karşı hazırlık görüp koyduk mu?!

Hacı kendini tutamayıp gözyaşını ak sakalına dökerek devam etti:

— İşte, kardeşler! Siz kendi Kıpçağınız için mezar kazdığınız fırsatta size başkaları tabut yontuyor. Biz Kıpçağa kılıç kaldırdığımızda Rus bize top dolduruyor. Siz dünyada kendinizin tek düşmanınız olarak Kıpçağı görürseniz, ben başka düşmanı her zaman kendi yakınıma yetişmiş görüyorum! — dedi ve mendiliyle gözyaşını silip yerinden kalktı. — Eğer dünyadan göçmek üzere olan bir yaşlınızın danışmasına kulak verirseniz bu fikrinizden dönün, kardeşler! Yoksa Yusufbek'i ölmüşe çıkarıp bu uğursuz işinizden beni dışarıda sayın! — dedi ve meclisin oturun, durun sözüne kulak vermeden oturuşu bırakıp çıktı.

Hacı kapıdan çıkmamıştı bile ki Niyaz Kuşbegi kahkaha atıverdi:

— Vay korkusu kurusun, Hacı'nın! Bugün haşhaş içmiş galiba! — dedi.

Baştan gülmeye izin verilince ötekiler de gülüşüp arada gürültü başladı.

— Hayır, — dedi Kamber Şerbetdar, — Hacı ağanın yaşı dönüp gönlü pek gevşeyip gitmiş!

— Vay be Hacı, — dedi Niyaz Kuşbegi, — önündeki avı görmeyip uzaktaki düşmanı görüyor!

— Tıpkı tıpkı!

Muhammed Recep Korbaşı başını sallayıp Niyaz Kuşbegi'ye baktı:

— Ben size söylemiştim ya, kuşbegi, — dedi, — Hacı'yı her şeye razı etseniz de bu söze razı edemezsiniz, diye.

— Ben onun gelmeyip uğraştırmasından da fark etmiştim.

— Dün biraz bozulmuştu, — dedi Kerimkul Pençyüzbaşı.

— İş bozuldu ya, — deyiverdi Muhammed Recep Korbaşı.

— Niye bozulsun? — diye sordu kuşbegi.

— Sırrımız açıldı; elbette Hacı rahat durmaz.

— Sırrımız daha açılmış değil, — dedi güvenle kuşbegi; — eğer biz bu oturan kardeşler demincek sözde sebat edersek sırrımızı yine gizleyip gitmek mümkün.

— Mesela? — diye sordu Kamber Şerbetdar.

— O sözümüz söz, birliğimiz birlik mi?

Meclis onay işareti verip:

— Elbette elbette! — dediler.

— Söz bir olacaksa, — dedi kuşbegi, — Hacı'nın işi pek kolay; biz şimdi sözü bir yere ulaştırırız da birimiz Hacı'nın yanına gidip danışmanızı uygun gördük, biz yanılmışız, deriz. Elbette Hacı inanır da hiç kimseye söylemeden bırakır. Biz ise yen içinde hazırlık görüp dururuz; işte o kadar.

— Makul söz, doğru danışma!

— Makullükte makul, — dedi kuşbegi; — ama söz burada ki, biz kesin işe bel bağlıyor muyuz?

— Bağlıyoruz, bağlıyoruz!

— Aferin, — dedi kuşbegi; — belli oluyor ki hepimiz de bir gönülmüşüz; artık başka söze geçsek de olur.

— Hanı razı etmek olur mu acaba? — diye sordu Kasım Binbaşı.

Kuşbegi güldü:

— Han razı olmuş sayılır, — dedi.

Bu söz meclise pek anlaşılmadı galiba; şaşırıp birbirlerine baktılar.

— Açıklama, kuşbegi, açıklama!

Kuşbegi açıklama verdi:

— Ben hanı Taşkent'ten uğurlamadan önce onun yalnız vaktini bulup bu fikrimi bir derece arz edip geçmiştim, — dedi; — bu fikrim hana pek uygun gelmiş olsa gerek, sözümü dikkatle dinleyip durdu ve cevabında: «İyi. Danışıp tedbirleriyle bana fikrinizi yazın, ben de düşünüp bakarım» dedi. Bana kalırsa bu konuda bizden haber bekleyip hanın uykusu da gelmeden yatıyordur: bize yalnızca işin uygun yolunu bulup handan onaylatmak kalmış.

— Han hazırmış öyleyse, — dedi gülümseyerek Kamber Şerbetdar.

— Hazırmış, hazırmış!

Bundan sonra işin uygun yolu hakkında müzakere ve münakaşa başladı. Herkes bir türlü fikir beyan edip uzun uzun baş ağrıttılar ve sonuçta hana aşağıdaki mektup yazıldı:

«Müslümanların taç sahibi, hakan oğlu hakan, genç şehinşah, mutluların başının tacı yüce hümayun huzurlarına kulluk arzını eda ettikten sonra biz fakir ve hakir, sadakat meslekli eşsiz kullarından kulluk arzı şudur ki, kulları her zaman o cenaba perhizsiz Kıpçak halkından bir zarar ulaşır mı diye korku içindeyiz. Ve yine o haramzade çöllülerin yeryüzünden kazınmadıkça o yüce cenabın emniyetlerinin teminatı da biz kullarınca çok korku ve tehlike altında olur gibi tahmin ediliyor. Bu düşünce ve endişelerden sonra biz Taşkent kullarından birkaçımız bir yere toplanıp uzun uzun tefekkür ve hayretlerin sonunda, o şehinşahın uzun zamanlar başımıza gölgelik olmaları ümidiyle, her hâlde o taç sahibinin güzel kokulu hatırının derya gibi ölçülerine uygun gelip kabul buyururlarsa, bir manayı iyi ve sadakat maksatlarına sevimli bildik. Şöyle ki, o kasap halkı on beş yaşından büyük ve yetmiş yaşından aşağı her bir erkek soyunu acımadan topluca kılıçtan geçirmek kullarınca layıktır; yoksa o mürtetlerden beter zalim ve akılsızlardan cenab-ı taç sahibine her gün, belki her saat korku vardır. Ama bu yazıyı o belirli toplu öldürme saati gelmedikçe her akılsız ve isyankâr olması yakın meçhul kişilerden gizli tutmak ricamızdır. Ve fakat o taç sahibi bir mutlu muzaffer saati belirleyip ülkelerindeki bütün şehir ve beldelerin, köy ve kasabaların sadakati zahir ve kalbi temiz kullarına gizli mektuplar gönderip it yavrularının topluca öldürülmesine yüce emirlerini esirgemesinler. Ama cennet misali Hokand'ın kendisinde o şekavet meslekliler haddi hesabı olmayan nüfuza sahip oldukları için biz Taşkent kullarının yardımı şüphesiz vaciptir. Siz şehinşah o muzaffer saati tayin edip biz kullarınıza haber gönderirseniz, burada gereken adamımızı bırakıp ve yine her birimize ait yüz, iki yüz ve beş yüz delikanlımızı alıp halkın gözünde sanki cenab-ı taç sahibinin Müslümankul felaketinden kurtulup bağımsız taç sahibi olmalarını kutlamak için gidiyormuş gibi olup yardımlarına yetişiriz ve kapıdan girdiğimiz an ansızın o it sürüsüne saldırı başlatıp toplu öldürmeye kılıç çekeriz. Ve yine gizli kalmasın ki Taşkent'in şu anda beylik makamında oturan Kıpçak Nurmuhammed hakkında nasıl ferman verirler; bu manada da işaretlerini esirgemezlerse kullarını endişeden kurtarmış olurlar. Bu yukarıda anılan sırf sadakat meyvesi kısa akıllarımızın ürünü sonucunu biz kullarına bu mektubun ulağının elinden doğru ve yanlış, ret ve kabul, beğeni ve beğenmeme cevabını gönderirlerse ve yine kendi isabetli fikirlerini ekleyip kusur ve hatalarımızı ikaz ederlerse, biz cevhersiz ve sadakatli, ferasetsiz kullarını dünya dünya şad ve hurrem edip o merhamet gölgeliği ve şefkatli merhametlinin hizmetlerine hizmet kemerini sıkıca bağlatmış olurlar; Allah'tır yardım istenen. Sadakatinizin meclisine toplanan kullarınız (imzalar)».

Bu mektup ertesi gün hana gönderilecek olup bunun için özel bir kişi belirlendi. Meclisin korkusu Yusufbek Hacı'dan olduğu için ona sahte kararı duyurmak üzere Muhammed Niyaz Kuşbegi'nin kendisi doğrudan meclisten çıkıp gitti. Bununla bu meclis dağıldı.$kitap$, 1194) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 42, $kitap$42. Karanlık Günler$kitap$, $kitap$Otabek Margilan'dan dönüp geldikten sonra on gün kadar geçirip Usta Alim'den bir mektup almıştı. Usta Alim mektubunda Kutidar ile görüştüğünü bütün ufak tefek ayrıntılarına kadar yazıp söylüyordu: «Siz ihaneti fark edene kadar kayınpederinize nasıl kin besleyip geldiyseniz o da size öyle kinliymiş. Beni ve ailemi tahkir etti diye bu hakareti ömür boyu unutamayacağını anlayıp ateş içinde dolaşıyormuş. Benden gerçek durumu anlayınca pek telaşa düştü; hatta aklı başından uçtu. İçeriden kesin bilgi veremesem de ama onların da kayınpederinizin hâline düştüklerini düşündüm. Kayınpederiniz sizin geçmiş hâlinizin ağırlığını hayal edemediği gibi düşmanlarınıza verdiğiniz cevabı takdir etmek için de söz bulamıyordu. Her hâlde aranızdaki kinin düşmanınızla birlikte süpürüldüğüne şüphe yok».

Mektubun bir başka yerinde: «Sizin nerede olduğunuzu sormuştu; ben bildiğimi söyledim. Gelir mi acaba demişti; buna da sizin o belirsiz cevabınızı verdim. Fikrimce kışın olmasa da bahara çıkınca kendileri Taşkent'e inerler diye düşünüyorum».

Mektubun sonunda: «Sizden bir gün sonra Hamid öldü. Her neyse bir ağız söz söylemeden domuz geberdi. Ben ölürken de size bir iftira dokur mu diye korkmuştum. Kutidar'a hiçbir ceza yüklememişler. Maktullerin sahipleri hiç kimseyi tutup gösteremedikleri için mahkemeler de işi incelemeden bıraktılar. Düşünceme göre hiç kimse bilmese de sırrı ölen Sadık'ın annesi bilse gerekti. Ama onun da sesi içinde; soranlara Allah'tan gördüm diye cevap veriyormuş. Bu kadının elinden her iş gelir diye düşünüp geçen gün kayınpederinize söyledim: yabancı kadını evinize yanaştırmasınlar ve dışarıdan gelen yemeği yemesinler diye. Her hâlde kötüden sakınmak gerekir» diye yazıyordu.

Bu mektuptan sonra Margilan'dan çıt çıkaran haber olmadı ve aradan iki ay kadar zaman geçip gitti. Bu yüzden Otabek'in günleri güneş batıp doğdukça bir anlaşılmazlığa, karanlığa girip gidiyor; her saat acılığı ya da tatlılığı bilinmeyen bir hâl geçirmeye başlıyordu. Bazı zamanlarda o ümit kucağında telaşa düşüyor, başka bir vakitte de kötü — kara hayallerle soluyordu.

Ümitlendiği zamanlarda:

— Ay pencereden aşağıda; bugün olmasa yarın — yüz peçesi elinde, peçesi üstünde, sarı mı kara mı atlas entarisi sırtında kapıdan girip geliyor ve gücenmiş gibi...

Başka bir vakitte birinin şu sözünü duyuyordu:

— O kendi düşmanlarını öldürmek için Margilan'a gidip gelip dolaşıyormuş; hesabını bitirdi de habersiz gitti, kaldı. Düzgünce bir yer çıkarsa verelim Kumuş'u... ömrü de geçip gidiyor.

İşte bu kara hayal onu gerçekten yanıp duran bir ateş içine atıyor ve o sırada kendini muhasebeye başlıyordu: «Ben niye iki yıl sersem olup dolaştım da bu sersemliğin sonucuna vardığımda böyle ahmaklığa düştüm?» diyor ve Margilan yolunu gözlüyordu. Ama artık ona Margilan'a gitmenin yolu hiç gelmiyordu: «Ben niye geldim de şimdi niye gideyim ve ne diyerek gideyim? Kızınızı Taşkent'e getirirsiniz diye gitmiştim... Siz getirmeyince kendim dönüp geldim mi diyeyim?» Otabek işte böyle tatsız tuzsuz azaplar içinde son günlerini geçirmeye başladı. Ay dolmadan Margilan'a gidip gelen oğlunun şimdi üç ay kımıldamadan kalmasına Özbek Ayım eskisi gibi yine sevinip gitti. «Son yaptırdığım sıcak soğuk işe yaradı galiba; bir seferde Margilan'ı ağzına almaz oldu. Şimdi karısına ısınıp misafirhanede yatmaya da son verse... her nasılsa duadan kalmayalım» diyerek Zeynep'i hocanın evine sıkıştırıyordu.

Otabek son zamanlarda ticarete gitmeyi terk ettiği için Hasanali işsiz kalmış; uzun gün evde boş durup sıkıldığından Hacı'ya söyleyip bir hayli sermayeyle çarşıdan bakkal dükkânı açmıştı. Otabek çoğunlukla misafirhanesindeki kütüphaneden şunu bunu okuyup oturuyor, okumaktan sıkıldığı zamanlarda Hasanali'nin dükkânına çıkıyor ve çarşıdan da sıkılınca başı nereye eğilirse o yanlara, Salar kıyılarına kadar gidiyor ve ara sıra Çukur Köy taraflarına da iniyordu. Ama inse de eskisi gibi içmiyor; iki üç, aşırı giderse dört kâse ile yetiniyor; gözlerinin önü azıcık karıncalanmış, türlü hayalleri bir hayli dağılmış hâlde dönüyordu; ama Hasanali de onun bu keyfini pek seyrek sezebiliyordu. Geçen gün Çukur Köy'e inmişti. İkindi vakitlerinde dönüp çarşıya geldi de hayal içinde Hasanali'nin dükkânına oturdu. Atlı, yaya gelip geçenler dört bir yana gidip geliyordu; onun bugünkü keyfi biraz aşırı gitmiş olsa gerek, onları bulanık bulanık göze ilişir gibi bakıyor.

Hasanali onu bir iki kez gözetledikten sonra sordu:

— Margilan'a niye gitmeden dolaşıyorsunuz?

Bu sorudan onun keyfi dağılmış gibi olup gözleri maş tanesi gibi açıldı.

— Heves yok...

— Kayınpederiniz razı olsa, ev barkınızı alıp getirseniz de gidip gelip dolaşmaktan iyiydi...

— Bilmem...

Önceden böyle sorular sırasında kendi yalan cevaplarından pek üzülür, Hasanali'ye geçen olayları birer birer anlatıp vermek ve «benim evlenmeme sen sebep olmuştun, şimdi onu benden ayırdılar» diye ondan kendi derdine deva istemek isterdi. Şimdi kendinden üzüntü, tedirginlik hissetmese de başına «kendim gidemesem de Hasanali'yi göndermem ve fırsatını bulup geçen olayları babaya hikâye etmem gerekirdi» fikri geldi. Gide gide bu fikir onun başına ciddi olarak yerleşti; bu konuda gerçekten düşünüp gidip keyfi de dağılmak üzereydi. Dükkânı kapatıp Hasanali ile birlikte gitti — yolda, misafirhanede birlikte oturup pilav yedi; sofra üstünde onun düşündüğü yalnızca bu oldu. Fakat bu fikir karar rengine girip gidemedi; dakika dakika dağılıp giden keyfi gibi türlü engellere rastlamaya başladı: — Daha Margilan'da işler nasıl acaba? Onlar yine caymamışlar mıdır acaba? Margilan'dan bir şey sezmeden insanı uğraştırmaya değer mi acaba?..

Bugün güneş açık havada gezinmek için pırıl pırıl parlayıp yeryüzüne gülerek baktı. İki günden beri güneşin yüzünü kaplayıp türlü yerlere can suyu serpmekle yorulan bahar bulutları köşe bucak dağılıp gidiyorlardı. Yuvalarından çıkar çıkmaz serçeler cıvıldaşıp kumrular kukuladılar. Şu ak kavağa yuva yapmayı düşünen bir çift kırlangıç da cıvıl cıvıl edip meclis açtılar. Çobanın sesini duyup kıra koşan anasının ardından alnı akıtmalı buzağı da böğürüverdi. Dişisine sataştığı için damdaki güvercin de kursağını şişirip rakibinin çevresinde kanat açmaya başladı... Kısacası bugün uyanır uyanmaz bütün kâinatın iyi rüya görüp durduğu seziliyordu.

Baharın bugünkü sihirli günü Otabek'i de gıdıkladı. Çayını alelacele bitirip Hasanali'nin ardından çarşıya çıktı. O çarşıya çıktığında Hasanali'nin komşusu olan Ali üşenerek dükkân kepengini indiriyordu. Otabek'i görür görmez dükkân açmayı durdurdu:

— Bugün boş musunuz, bey ağabey?

— Boşum.

— Boşsanız Bin Erik'e — kımıza giderdik, — dedi Ali. — Tole Kazak kısraklarını yaylaya salmış.

— Dükkânınız ya?

Ali indirdiği kepengi yeniden yerine koyuverdi:

— Dünyanın işi biter mi ki, bey ağabey. Peki derseniz dükkânı kapatırım.

Otabek parıldayıp çıkıp gelen güneşe baktı:

— Kapatın öyleyse, — dedi.

Otabek Hasanali'nin dükkânı vasıtasıyla Ali ile yakında tanışmıştı. O içi temiz, güler yüzlü, açık bir delikanlı olup beyle sanki çok yıllardan beri olan tanışlar gibi muamele ediyordu.

Beye bu tesadüf pek uygun geldi. Çünkü evden çıkar çıkmaz onun kastı bugünü kırda geçirmekti. Et aldılar da yaya olarak Bin Erik'e gittiler. «Bin Erik» mevkii adından da belli; burada bin kadar kayısı ağacı bittiği için olup Şibli'nin suyundan başlayarak ta Salar arkına kadar sıra sıra kayısılardı. Salar'ın öbür yanı dümdüz tepe, yeni yeni yemyeşil ot halısı bitip çıkmıştı. Bin Erik'in eteği olan Salar kıyısınca üç dört Kazak otağı kurulmuştu. İkisi Salar kıyısına varıp Tole Kazak'ın gelinine eti çorba yapmak için verdiler. Ali otaktan keçe alıp Salar kıyısına serdi. Gelin yastık, minder getirip verdi; Otabek yorgunluk çıkarıp yaslandı.

Güneş incitmeden ısıtıyordu. Hafifçe esen rüzgâr burna türlü çimen kokularını getirip vuruyordu. Birkaç kırlangıç Salar'ın akışı boyunca uçuyor ve uçtukları hâlde «velfecri» okuyorlardı. Uçsuz bucaksız tepenin aşağı yukarı yerleri tek renk yeşillik ve gözün ilişmediği uzaklıkları sislenmiş gibi bir görünüş veriyorlardı. Kuşların, böceklerin ötüşü tabii bir saz hizmeti görüp insana ifadesi zor bir duygu salıyorlardı. Otabek tabiatın bu güzel ve latif görünüşüne meftun olup biraz yattıktan sonra «o da olsaydı» diye düşündü ve uzun bir nefes alıverdi.

Bu günün güzelliğinden aldığı etkiyi Ali içine sığdıramadı:

— Ne güzel gün ama! — dedi.

Otabek de bu güzelliği kendine tattırmayıp duran derdinden şikâyet etti:

— Böyle günlerde eksiğin gediğin olmasa...

— Sizin de eksiğiniz gediğiniz var mı? — diye Ali gülümsedi.

— Yok mu sanıyorsunuz?

— Herkeste olsa da sizde yok diye bilirim.

— Mesela?

— Mesela mı, — dedi gülerek Ali, — sizin ile babanızın itibarı kuşbegide bile yok; servet hakkında ise acıkacak yerde değilsiniz... İki papağan gibi karınız bey ağabeyim için saçını tarayıp oturuyor... daha ne eksik gedik?

İnsanın bahtını yüzeysel görüp hüküm veren Ali ona tuhaf göründü ve gülerek:

— Doğru söylediniz! — dedi.

— Şükretmek gerek, bey ağabey, — dedi Ali ve kendi bahtsızlığından, bulduğunu evden artıramayıp bugüne kadar evlenemeden gelmesinden dert yanıp gitti. Otabek onun derdini dikkatle dinledi; hayatın darbesinin herkese kendi derecesine göre ama istisnasız olduğunu anladı.

— Dünyanın işi böyleymiş, Molla Ali, — diye onu avutuverdi. İkisi de bir süre sessiz kaldılar.

— Margilanlı karınızdan çocuğunuz vardır?

— Yok...

— Olsa da yaşamadı mı; evleneli epey yıl olmuş galiba?

— Yaşamadı.

Ali Otabek'in eksiğini gediğini bu çocuksuzluktan diye düşünmüştü:

— Çocuksuzluk için üzülmek gerekmez, daha gençsiniz, bey ağabey!

Otabek cevap vermedi. Kazanda kımız geldi. Bey bir iki kâseyi içtikten sonra yayılıp göğe bakarak yatıverdi. Ali bütün sesini koyup türkü söyledi:

Gözlerim yol üstünde, gelmedi yar,

Şu geniş dünya gözüme oldu dar.

Hangi haydut kesti yarimin yolunu,

Buradaki bahtsız delikanlı yol üstünde zar...

— Katılmaz mısınız, bey ağabey?

— Kendiniz iyi söylüyorsunuz, durmayın!

Ali bütün sesiyle bütün hünerini kullanıp gazel bitene kadar türküyü söyleyip gitti.

— İyi mi, bey ağabey?

— İyi türkücüymüşsünüz!

— Öyleyse üstüne bunu içiverin, — dedi gülerek ve bir kâse kımız uzattı.

Bey kımızı bir yudumda boşalttı da soluyarak uzak tepeye baktı; uzun uzun bakıp durdu da yukarıdaki beyti okuyup ağız içinden mırıldandı:

Gözlerim yol üstünde, gelmedi yar,

Hangi haydut kesti yarimin yolunu...

— Hokand'a giden askerlerden haber duydunuz mu, bey ağabey?

Otabek'in hayali bölünüp Ali'ye baktı:

— Duymadım.

— Benim ağabeyim de gitmişti... Ay doğup sağ salim gelsinler bari!

— Ağabeyiniz delikanlı mıydı?

— Hayır, avcıydı. Hokand'a giden arkadaşlarına imrenip gitme diyene razı olmadı. Savaş ihtimali yok mu; sadece fatiha için gitmişlerdir, değil mi?

— Kim bilir, — dedi bey ve biraz düşünüp kaldıktan sonra, — olmaz, — deyiverdi.

Kazandaki kımız bitip çorba da içildi. Sofrayı toplayan geline oğul dileyerek dua edildikten sonra eline otuz bozukluk sürme parası verdiler ve tepeyi dolaşmak, menekşe toplamak için kalkıp gittiler.$kitap$, 629) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 43, $kitap$43. Kıpçağa Kırım$kitap$, $kitap$Akşam saat dört sularında Koymas kapısından dönüp şehre girdiler de kapıdan on adım ötede başı gövdesinden alınmış üç kişinin cesedine rastladılar. Otabek bu hâli anlamadı; çünkü ara sıra asılan günahkâr Eski Namazgâh darağacına götürülürdü. Buna göre kapıcıyı hücresinden çağırıp sordu:

— Bunlar nasıl günahkârlarmış?

Kapıcı beyi tanıyıp el bağladı:

— Efendim, Kıpçaklar.

— Günahları neymiş?

Kapıcı yatan cesetlere bakıverdi ve beyin yakınına geldi:

— Kendileri bilirler ya, efendimin... beyime söylenecek bir şeyi yok...

— Günahları ne, sonunda?

— Sonunda Kıpçaklar ya, efendim.

Otabek dikkat kesildi:

— Kıpçaklar olduğunu anladım; ama günahları ne diye sizden soruyorum!

Kapıcı el bağlamış hâlde Otabek'e şaşırarak baktı:

— Kesin haberleri yok mu efendimin? — diye yine sordu.

— Yok!

— Vay vay efendim; bugün sabahtan beri görünen Kıpçağı kesip dolaştılar ya. Günahları soruşturulmadı, efendim, — dedi ve ölülerin yanına yürüyüp gelerek açıklama verdi, — şunu evinden çıkarıp kestiler; şu benim yanımda duran kapıcıydı — rahmetli. Şunu tanımıyorum; ama kendisi Kıpçak olsa gerek.

Otabek dehşete düşüp yanındaki Ali'ye baktı; Ali ise yatan cansız cesetlere bakıp dudağını ısırıp duruyordu.

— Kimler öldürdü? — diye Otabek dehşet içinde kapıcıdan sordu.

— Buraya gelenler yirmi kadardı; kendi Taşkent delikanlılarımızdan da var, Hokandlılar da görünüyor. Kendileri de Kıpçağı arayıp durup her yeri tam elek gibi delik deşik ettiler ya, efendim... Hokand'a giden beylerden mi, handan mı, her neyse öyle bir emir gelmiş ya, efendim... Biz hizmetkâr adam — ne bilelim, efendim!

Otabek meseleyi anlamış gibi oldu ve dehşet içinde Ali ile yola düştü. Otuz adım atmadan yine iki ölüye rastladılar. On adımda bir cansız ceset... Artık Ali sormadan dayanamadı:

— Euzubillah, bu ne demek, bey ağabey?!

— Sormayın!

— Yok ya, — dedi Ali, — sonunda hepsi de günahkâr mıdır acaba?

— Günahkâr!.. — diye zehirli bir gülüşle güldü bey; — Müslümankul'u bilirsiniz elbette?

— Niye bilmeyeyim; iki ay önce kaçışını da gördüm...

— Bilirseniz, — dedi bey, — bunların hepsi onun günahı yüzünden öldürülmüşe benziyor!

— Bu da söz mü, Allah'ım tövbe!

Adım başı bir ölüye rastlıyorlardı. Ali sayıp geliyordu; çarşıya varınca sayı yetmişi geçti. Daha bu tek bir düz sokağın hesabı olup geniş Taşkent'in öteki sokaklarını da hesaba katınca feci bir sayı tuttuğu belli. Çarşının içine girdiklerinde sıra sıra dizilmiş kırk kadar ölüyü gördüler...

Gün ikindiden geçip akşama yakın; bu yüzden çarşıdaki dükkânlardan açık olanı üç dört tane; bu arada Hasanali de yarı açık dükkânının önünde oturuyordu.

— Sağ geldiniz mi, bey! Biz burada yüz türlü vesveseye düşüp endişe çektik, — dedi Hasanali.

Otabek başka hayaldeydi. Hasanali'nin sözünü sanki duymamış gibi sordu:

— Bugün babam neredeydi?

— Sizden sonra ordaya gitmişti. Bir saat sonra aceleyle dönüp geldi de sizi sordu; bundan sonra nereye gittiğini bilemedim.

— Ne zamandan başlayıp Kıpçağı kestiler?

— Babanızın gelişiyle birlikte, — dedi Hasanali ve soluyarak faciayı anlattı. — Ey... bey, merhametsizlik böyle olurmuş... Tıpkı kıyamet oldu! Zavallılar ne günah işlediler acaba? Evinde helal işini yapıp oturanlara kadar tutup kestiler... Ey zavallılar, ne günahları varmış?! Delikanlılar tutup getirip duruyorlar, cellat baş kesip gidiyor. Bu ansızın gelen ecelden akılları çıkıp giden zavallılar ağlaşıyorlar... Bilhassa bir boyacı... tıpkı küpün yanından tutup getirmişler — eli boya... Ey Allah, ben ne günah işledim, diye ağlıyor... Dayanılmadı; dükkânımı kapatıp kaçtım, çokları da kaçtılar... daha bir...

— Yeter, — dedi Otabek. Hasanali hikâyeden durdu; çünkü beyin yüreği ezilip akacak dereceye gelmişti; Ali ise Baba ile vedalaşmadan kaçmıştı...

Eve gidip akşam pilavını da yemedi ve babasıyla da karşılaşmadı; sanki bu yırtıcılar dünyasından saklanıyormuş gibi gün ışığında yatağına yatıp yorganına bürünüverdi. Onun bu hâlini ev halkı anladıkları için ne yaptı diye sormadılar ve yanına da gelmediler...

Yusufbek Hacı sabah çayı Otabek ile birlikte içmek için misafirhaneye çıktı. Otabek surat asmış hâlde gelip çaya oturdu; babasına selam vermedi. Çünkü o kendi babasını Kıpçak kırımının baş etkenlerinden diye karar vermişti. Çay yarılanmak üzereydi. Aradan çıt eden söz çıkmadı.

Sonunda oğluna hafiflik vermek niyetiyle Hacı dile geldi:

— Üzülme, oğlum.

— Sizler gibi, — dedi alayla, — sevineyim mi?

Hacı oğlunun nasıl bir fikirde olduğunu ve niye surat astığını anladı.

— Yanılıyorsun, oğlum.

— Recepbek'lerdeki mecliste, — dedi zehirli bir gülüşle, — bu yırtıcıların planlayıcısı kimdi?

Hacı soluyakaldı ve:

— Recepbek'lerde olan meclisi sen biliyor musun?.. — diye sordu.

— Biliyorum.

— Biliyorsan, — dedi Hacı, — benim üstüme böyle iftira yüklemekten utan, çocuk!

— Recepbek'lerde bu danışma olmadı mı?

— Olmuştu.

— Olduysa niye yine kendinizi temize çıkarıyorsunuz?

Yusufbek Hacı çocuğa güler gibi sırıttı.

— Bazı hafif muhakemelerin annenden kalmıyor, Otabek! — dedi. — Meclisten haberin varsa kimin hangi fikirde kaldığını da bilirsin?

— Hayır.

— Mecliste neden bahsedildiğini ya?

— Mecliste ne müzakere edildiğini de bilmiyorum; ama o meclisin yalnız Kıpçakları topluca öldürmek için toplandığına dün inandım. Meclisinizin üyelerinden sizden başkası niye delikanlı toplayıp Hokand'a gittiler ve onlar Hokand'a varmadan niye bu vahşet başladı?

— Bu muhakemen doğru. Ama babanı da bu canavarlar arasına katıp oturman kısalığındır, — dedi. Gözüne yaş geldi. — Kendin düşünüp bak oğlum, kendi elimizle kendimizinkini kesmemizden memleket için ne fayda var? Farz edelim ben bu vahşete katıldıysam, hangi aklı ve ne menfaati gözetip katılmış olurum? Eğer benim yurt yönetmeye ve bu vasıtayla zenginlik artırmaya arzum olsa, başkalarından da çok kendi oğluma — sana malum olmaz mıydı? Niye her şeye yeten aklın buna gelince aksıyor? Niye yanan yüreğime bir de sen zehir saçıyorsun?!

Titreyerek ve dalgalanarak söylenen bu sözler Otabek'i pişman etti; ölünün üstüne çıkıp tekmelemek kabilinden olan kendi saldırısının haksız olduğunu anladı. Yusufbek Hacı adım adım yavaş yavaş meclis hakkında anlatıp kendisinin karşı çıktığını ve onlara anlatamayınca meclisi bırakıp çıkıp gittiğini söyleyip gelerek dedi:

— Bir saat kadar sonra arkamdan Niyaz Kuşbegi gelip benden af diledi ve meclisin o fikirden döndüğünü, kendilerinin hataya gittiklerini söyledi. Ben sevinip bu işin zararını yine ispat edip çıktım. Niyaz benimle vedalaşırken: «Can Hacı Ağa, artık söz burada kalsın; tek tük biri duyacak olursa biz yere bakacak hâle düşmeyelim; oturuşun büyük ricası sizden bu» dedi. Ben bu iblisçe aldatmacaya kanıp bu konuda ne sana ne de Nurmuhammed Kuşbegi'ye ağız açtım ve onların Hokand'a fatiha için kımıldamalarından hiçbir şüphelenmedim... Eh, şeytanlar!

Hacı biraz durup devam etti:

— Dün sabah ordaya gitmiştim. Avlunun yüzünde üç dört yüz silahlı delikanlıyı birini bekler hâlde gördüm ve aldırmadan kuşbegi mahkemesine girdim. Girdim ki Hokand'a giden Kayyum Pençyüzbaşı üç dört delikanlısıyla kuşbeginin karşısında duruyor. Kuşbegi elinde bir kâğıt tutup sanki aklını kaybetmiş gibi donup oturuyor. Beni kapıdan görüp sözsüz sessiz elindeki kâğıdı bana uzattı ve başını sallayıverdi. Ben bir şey anlamamış hâlde gidip kâğıdı aldım... Okudum okudum da benim aklım başımdan uçup kuşbeginin hâline düştüm. Bu kâğıt hanın yarlığıydı ve bunda aşağı yukarı şöyle sözler vardı:

«Biz Türkistan memleketinin hanı kendi ülkemiz ve saltanatımız için Kıpçak taifesini zararlı bildik. Bu şekildeki hükmümüzü kendi ülkemizde bulunan bütün beylerimize, hâkim ve korbaşı ve onbaşılarımıza bildirip buyururuz ki, bu fermanımızı aldıkları an derhâl on beş yaştan yetmiş yaşa kadar olan Kıpçak erkek soyunu kılıçtan geçirsinler ve hiçbir akrabalık bağını vasıta etmesinler. Bu hükmümüzü yerine getirmekte gevşeklik eden makam sahibi bize itaatten baş çeviren sayılıp en ağır cezamıza mahkûm edilir. Bu hükmümüzü yerine getirecek Taşkent hâkimi Nurmuhammed Kuşbegi'ye şahane merhametimiz şudur ki, gerçi sizin Kıpçak kavmine mensubiyetiniz varsa da Müslümankul'u kovmakta bize unutulmaz iyilikler ve hizmetler gösterdiniz; bu sebeple siz bu cezadan muafsınız ve sadakatinizde baki kalıp emrimizi yerine getirmenizden şüphe etmiyoruz!»

Kuşbegiye baktım; o da benim ağzıma bakıp duruyordu. «Emri ne zaman aldınız?» diye sordum. O cevap yerine Kayyum Pençyüzbaşı'ya işaret etti.

«— Ben getirdim», — dedi Kayyum Pençyüzbaşı.

«— Siz Hokand'dan mı getirdiniz?» — diye sordum. Çünkü senin dediğin gibi beş altı günde Hokand'a gidip gelmek hiç akla sığmazdı.

«— Biz beylerle Hokand yolundaydık, — dedi Kayyum, — yol üstünde handan bu yarlık geliverdi. Niyaz Kuşbegi bana delikanlı katıp bu hükümnameyi yerine getirmede yardım etmek için gönderdi».

Bu söz bana bütün şeytanlığı açıp verdi ve kendimin iblisler tarafından aldatıldığımı anladım:

«— Yarından itibaren hükmü yerine getirsek nasıl olur acaba?» — diye kuşbegiye baktım.

«— Ben de bunu düşünüp duruyordum...» — dedi kuşbegi ve Kayyum'a baktı.

Kayyum'un üstatları işi geriye savuşturacağımızı önceden görüp koymuşlar:

«— Yarına bırakmak olmaz!» — dedi Kayyum.

«— Niye?» — dedim.

«— Çünkü yarına kadar Kıpçaklar kaçıp biterler».

Ben Kayyum'un sözüne kulak vermedim de kuşbegiden yarının danışmasını sorar gibi yaptım. Bu hâlden öfkelenen Kayyum yanıma gelip oturdu.

«— Uğraşmayın, Hacı Ağa», — dedi.

Onun bu hareketinden öfkem sıkıştırdı:

«— Sizin ile benim bu işe karışmaya hakkımız yok!» — dedim.

«— Sizinki yoksa doğru; ama benimki var!» — dedi Kayyum.

«— Emir kimin adına?» — dedim.

«— Kuşbeginin!»

«— Öyleyse siz ile ben ancak o yardım istediğinde kazma kaldırırız; başka dahlimiz yok!» — dedim.

Kayyum zehirli bir gülüşle cebini karıştırıp ikinci bir emir çıkardı ve bana verip:

«— Okuyun!» — dedi. Okudum.

«— Öyleyse ilk emri siz almışsınız; niye yine kuşbegiden fatiha bekleyip oturuyorsunuz?!» — dedim ateş içinde.

«— Her ne olursa olsun büyüğümüz diye ağırlayıp duruyordum...» — dedi Kayyum.

«— Sahibini ağırlayan itine kemik atar, yapmak istiyorsunuz ha, aferin!» — dedim. «— Gidin, üstatlarınızın vasiyetini yerine getirin!»

«— Üzülmeyin, Hacı Ağa!» — dedi Kayyum ve elimden kâğıdı alıp kuşbegiden sordu: «— Şimdi ne diyorsunuz, bey?»

«— Benim danışmama girerseniz yarından başlayalım!» — dedi kuşbegi.

«— Hiç çaresi yok, kuşbegi! Çünkü bütün şehir ve beldelere de yalnız bu — bugüne diye buyurmuş!» — dedi Kayyum.

Kuşbegi ile ben sanki dağ altında ezilmiş gibiydik. Başımıza hiçbir söz gelmiyordu. Kayyum yerinden kalkmış hâlde kuşbegiden cevap bekliyordu. Kuşbegi uzun süre donup oturduktan sonra Kayyum'a eliyle çıkmasını işaret edip: «— Bildiğinizi yapıverin», — dedi. Kayyum yanındaki delikanlılarıyla mahkemeden çıktı.

Onun çıkmasıyla kuşbegiye dedim:

«— Şimdi ne yapacağız?»

«— Ne yapacağız?»

«— Sonunda bakıp mı kalacağız; vakit dar! Karşıya biz de delikanlı çıkaralım!»

«— Bırakın, Hacı!»

«— Zavallı günahsızlar kesilip dursunlar mı?!»

«— Kesilip dursunlar!» — dedi kuşbegi. Ben ıstırap içinde onu anlayamayıp kalmıştım. O ağlama içinde dile geldi:

«— Memleketin huzuru Kıpçakları kesmekle hâsıl olacaksa, olsun, kessinler! Yurdun bayındırlığı günahsız Kıpçağın kırmızı kanına kaldıysa olsun, öldürsünler! Eğer kurtuluşumuz Kıpçak tohumunu kurutmaktaysa — beni de assınlar! Bu pislerin merhametine ben de muhtaç değilim!»

Şimdi inadın yeri olmadığını ne kadar anlatmak istediysem de razı olmadı. Çaresiz, tek başıma çıkıp elimden geldiğince Kıpçakları kaçırmaya çalıştım; çevreye adamlar yolladım. Ama dört yüz cellada karşı çıkan bir kişinin gücü elbette bir kişilikti. Alçaklar çok zavallının yastığını kurutmayı başardılar, — dedi Hacı. — İşte, Otabek, gerçek bu; insan anlamadan birine iftira dokumaz.

Otabek kendi yersiz sözünden utanmış gibi yere baktı ve bir süre düşünceye dalıp oturduktan sonra sordu:

— Yırtıcıların bu kırımdan ne maksatları hâsıl olur acaba?

— Maksatları pek açık, — dedi Hacı, — biri binbaşı olmak istiyor, ikincisi Nurmuhammed'in yerine binmek istiyor, üçüncüsü bir şehri daha kendine bağlamak istiyor. Han ise Müslümankul'a olan düşmanlığını Kıpçağı kırıp acısını çıkarmak istiyor. Bana kalırsa ortada bundan başka hiçbir şey yok, oğlum, — dedi ve biraz durup devam etti:

— Ben çok ömrümü bu yurdun huzuru ve halkın rahatı için harcayıp kendime azaptan başka hiçbir kanaat kazanamadım. Birliğin ne olduğunu bilmeyen, yalnız kendi şahsi menfaati yolunda birbirini yiyip içen makamperest, dünyaperest ve şöhretperest alçaklar Türkistan toprağından yok olmadıkça bizim adam olmamıza aklım yetmez oldu. Biz bu hâlde gideceksek, birbirimizin dibine su dökeceksek yakındır ki Rus istibdadı kendi pis ayağıyla Türkistan'ımızı kirletir ve biz ise kendi elimizle gelecek neslimizin boynuna Rus boyunduruğunu geçirmiş oluruz. Kendi neslini kendi eliyle kâfir eline tutsak edip teslim eden — biz kör ve akılsız babalara Allah'ın laneti elbette iner, oğlum! Ataların mukaddes cesetlerinin gömülü olduğu Türkistan'ımızı domuz ahırı yapmaya hazırlanmış biz itler Yaradan'ın kahrına elbette uğrarız! Timur Gürgân gibi dâhilerin, Mirza Babür gibi fatihlerin, Farabi, Uluğbey ve İbn-i Sina gibi âlimlerin yetişip büyüdüğü ve neşvünema bulduğu bir ülkeyi helak çukuruna doğru sürükleyen elbette Tanrı'nın kahrına layıktır, oğlum! Günahsız zavallıları boğazlayıp çocukları, yetimhaneleri yıkan zalimler — kurtların ve kuşların, yerden bitip çıkan otların bedduasına hedeftir, oğlum!..$kitap$, 771) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 44, $kitap$44. Ay Etekle Örtülmez$kitap$, $kitap$Çay bitmişti. Otabek fatiha okuyup yerinden kalkmak istedi.

— Kalkma!

Yusufbek Hacı tarafından verilen emirane buyruk Otabek'i yeniden oturup kalmaya mecbur etti ve babasına «ne hizmetiniz var?» der gibi baktı. Yusufbek Hacı bir söz demeden sarığını alıp dizine koydu; başını kaşıyıp yine sarığını giydi. Babasının sarık alıp baş kaşımasının ardından çoğunlukla kendini bir sorgu altında görürdü. Bu yüzden yine bir kez babasına bakıverdi.

Gerçekten de Hacı'nın yüzündeki demincek hasret ve keder belirtileri kaybolup onların yerini doğulu babalık tavrı aldı.

— Margilan'da ne işler yaptın?

Beklenmedik bu soruya Otabek ne diyeceğini bilemeyip kaldı. Cevap yerine tehlikeli tarafa baktı.

— Sana soruyorum, Otabek.

— Size haber veren ne işler yaptığımı da söylemiştir...

— Basit adamlar sırasında adam öldürüp dolaştım, de? — Otabek'in yüzünde gülümseme belirdi.

— Basit adamlar sırasında değil, — dedi, — mecburlar sırasında, zorlananlar sırasında...

Hacı oğlunun imasını anlamadı:

— Adam öldürmek için seni kim zorlayıp mecbur etti?

— Daha bilmiyor musunuz?

— Bilmiyorum, — dedi Hacı; — söylediklerine bakılırsa seni hiç kimse mecbur etmemiş.

— Beni zorlamış ve mecbur etmişlerdi, baba, — dedi zehirli bir gülüşle. — Yoksa sizin oğlunuz olan bir delikanlının şanına elbette adam öldürmek ayıp ve namussuzluktur.

— Kim seni mecbur etti, sonunda?

— Siz, annem!

— Aklın başında mı, delikanlı?

— Başımda, — dedi oğul; — siz kendi arzu hevesiniz yolunda beni mecbur ettiniz ve düşmanlarıma yolu ardına kadar açıp verdiniz; ben bu canavarlığı ister istemez yapmaya mecbur kaldım.

— Öyle mi, — dedi Hacı kendi günahı ölçüsüne düşmüş hâlde, — öyleyse bizi bağışla, oğlum.

— Sizi günahkâr etmeye ve günahınızı bağışlamaya benim hakkım yok, baba. Ama günahsız olduğum hâlde yine sorgu altına düştüğüm için kendimi savunmaya mecburum...

Hacı dudağını ısırıp başını salladı.

— Ham süt emmiş kuluz, — dedi; — hayırdır, bu ayıbı bizim boynumuza koyarsın; doğrusu koymaya hakkın da vardır... Ama aranıza kötüler girmişse bunca müddetten beri niye beni haberdar etmedin? Yoksa bunda da biri seni susmaya mecbur mu etti?

— Hiç kimse mecbur etmedi, — dedi; — ama beni bu girdaba atan dostlarımdan... yardım istemek de makul görünmedi...

Hacı başını aşağı saldı. Oğlunun son sözü ona pek tesir etmişti... Ne yapsın ki Otabek doğru sözü söylüyordu...

— Biz seni Taşkent'ten evlendirsek de, — dedi sonunda Hacı, — büyük karından ayırmak fikrinde değildik. Eğer sen bu hayalle bizden sırrını gizleyip geldiysen büyük ahmaklık etmişsin, yavrum.

Otabek babasının bu son sözüne karşı hiçbir şey demedi; sanki bütün acısını yukarıdaki iki cümleyle çıkarıp atmış gibi sessizce dinleyici derecesine düştü. Ama sonucu çabucak duymak için onun yüreği kaynayan pilav gibi köpürüyordu.

Hacı devam etti:

— İnsanın başına bir iş düşünce hemen birinden danışma ve yardım ister. Hatta anne babasından da sır saklayan bir delikanlının kendi oğlum çıkması bana tuhaf görünüyor. Kayınpederin bana bir mektup yazmış; okuyup okuyup manasını anlayamadan şaşıp kalıyorum. Ay başı Margilan'a gidip duruyordu ya, diye düşünüyorum. Mektubu iki üç kez okuyup çıktıktan sonra anladım ki gerçek buymuş... Mirzakerim'in yazdığına bakılırsa bir hayli yanlışlık ondan da geçmiş görünüyor; ama senin çocukluğunun yanında onunki helvadır... İyi ki bu akılsızlığın başkalarının başına görünmüş... Kendin söyle; eğer bana bu hastalığını bir ağız bildirseydin, ben kayınpederine mektup yazmaz mıydım, Hasanali'yi gönderip gerçeği açmaz mıydım ve bu takdirde adam öldürüp dolaşmalara ne gerek kalırdı?

Otabek'in başına bu sözlerin bir harfi bile yerleşmiyor ve kendi beklediği sonuca varmak için zorlanıyordu.

— Bu kadar işleri yapıp niye sonunda kayınpederine görünmeden geldin?

— Buna mecburdum.

— Margilan'a şimdi ne zaman gideceksin?

Otabek düşünüp kaldı. Çünkü bu «ne zaman gitme» meselesini iyice çözmek gerekiyordu ve onu çözmek de zordu; uzun uzun düşündükten sonra:

— Belli değil, — dedi.

Gerçi beyin yüreği şu anda olsa da Margilan'a doğru uçmaya hazırdı. Fakat onun yüreğinden de güçlü olan başka bir şey bu «gitme» meselesini karıştırıp «belli değil» bir hâle koymuştu.

— Kayınpederin gelin kızı alıp bu hafta içinde yola çıkmak istiyormuş, — dedi Hacı; — tarihine bakılırsa mektubun yazılmasına on gün kadar var; belki yarın öbür gün gelip çıkarlarsa başköşedeki odayı boşaltıp kilim sermek gerekirdi...

O bu sözü duyarken var mı yok mu — her neyse bir tuhaf tuhaf hâl geçirdi. Sıcak bir şey bedenine değip geçmiş gibi ürküverdi ve «sonunda, şimdi mi?» der gibi soluyakaldı. Gözünün önünden birinin sureti geçip sarhoş oldu ve dille anlatılamayacak bir özlem dayanılmazlığı içinde bu karmakarışık hâlden sersemleyip gözünü açtı. Gözünü açtı, fakat kendisine «ne diyorsun?» diye bakıp duran babasına uygun cevap vermeyi bilemedi. Yusufbek Hacı ise oğlunun bu gevşekliğe benzer görünen hâlini kötüye yordu. Margilan denen şehirdeki büyükken kendini küçük tutup kızıyla gelen Mirzakerim Ağa'ya oğlunun horluk getirmesinden ürktü. Buna dayanarak Otabek'i yola getirmek için ona gülünç gelen bir hayli öğüt çizdi:

— Oğlum, — dedi, — ağırlayanı ağırlamak gerek; şimdi sana değersizleşmiş olsalar da ama bizim yanımızda onların kadir kıymetleri yüksek; Kutidar göz açıp gördüğümüz dünürümüz, karın ise baş gelinimiz. Eğer sen beni babam diyorsan bunların gönlünü almaya çabala. Kayınpederinden beni kovdu diye gönlün kırılmasın; çünkü o zavallı da bir şeytanın vesvesesiyle bu hataya düşmüş. Her hâlde hürmetlerini yerine getir; Margilan denen şehirden senin yüzünü diye geliyorlar.

Babasının bu sözleri sanki onun geleceği için iyi teminatlar veriyor; o ise sanki mecburiyet altında baba öğüdünü kulağa alıyormuş gibi boyun eğip oturuyordu.

— Eğer onların geliş günlerini kesin bilsek, — dedi Hacı, — sen yoldan karşılayıp girerdin.

Otabek cevap vermedi.

— Her hâlde öbür gün tahmin; sen çıkmasan da Hasanali çıksın yola.

— Olur, çıksın, — dedi Otabek.$kitap$, 351) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 45, $kitap$45. Mektup$kitap$, $kitap$Hacı bundan sonra oğlundan bir derece hoşnut oldu ve çaya fatiha okuyup yerinden kalkarken cebinden bir mektup çıkarıp uzattı:

— Mektubun içinden çıktı. Gelinden — sana olsa gerek, — dedi.

Otabek mektubu alıp babasının gitmesini bekleyip kaldı. Mektup sekiz katlanıp kırmızı ipekle bir iki yerinden dikilmiş ve Otabek'e yazılmıştı. Babasının uzaklaşmasını beklerken yüreği ürkmüş at gibi tepiniyordu. Dikilmiş ipekleri söktü ve mektubu açıp aç gözünü işe koydu:

«Yusuf sevdasında karar bulmayan Züleyha adından, Mecnun aşkında ağlayan Leyla adından — size başımdaki saçlarımın kılları sayısınca sonsuz selam. — Benden — haddi hesabı olmayan günah, sizden — bağışlamak. Geçmiş işe salavat. Çünkü bu iki yıl içinde geçirdiğim kara günleri anmak benim için o günleri yeniden baştan geçirmek gibi; o günleri siz unutun ya da unutmayın, ama ben unuttum. Bu yüzden sözümü kendimin son ve gerçek baht kokuları kokan tarihimden başlatıyorum.

Siz — kaçaksınız; şöyle böyle dil ucunda bana bir şey yazmış gibi olup kaçmışsınız; iki yıl Margilan'a gelip dolaşmalarınızı ben kendimce çözdüm, ama bulup çözdüm: sizin bütün zahmetleriniz — düşmanlarınızdan öç almak için olduğunu anladım. Yoksa beni görürdünüz; görmek istemeseniz de başkaları sizi görür, doyarlardı... Benim gibi bahtsız, benim gibi derdi çok biri sizi bıktırıp candan bezdirdiyse acayip değil ki kaçmaya başlamışsınız... Kaçarsanız kaçıp görün; ama ben bugünden itibaren birini kovalamaya bel bağladım: babam ile annemin refakatinde hizmetinize — cariyeliğinize yarın öbür gün yola çıkıyorum; sevdiğiniz kumamın yanında kadir kıymetimin ne olacağını da biliyorum... Siz yüce gönüllüsünüz: eski dostluk hürmetine gönül için gülerek bakarsınız... Hiç değilse bununla bile bahtsızı mesut edersiniz. Ama... sevdiğinizin — küçük karınızın azarlamalarından, bedduasından sonsuz korkuyorum, kendimde olmadan korkuyorum. Bu yakın arada onunla olacak mesut dakikalarınızda Allah rızası için söz alın — beni incitmesin, rakibem geldi diye düşünmesin. Sonunda maksadım iki dosta bir cariyelik ve bu vesileyle birini görüp dolaşmak...

Mektubumun sonunda şunu da söyleyivereyim: öç dönüp ben de sokaktan kovulmasam, diye korku her zaman gönlümde. Eğer Allah bağışlayıp kapınızda yerleşiversem, o yanını kendim bilirdim...

Yarın öbür gün gözüme yol görünür,

Yol yürümek gönle bir ömür görünür...

3 hamel, Margilan; Kumuş'unuz yazdı».

Otabek'in sevinci içine sığmıyor, kendini kaybetmiş hâlde sırıtıyordu. Mektubu ikinci kez okuyup çıkıp yine sevinmeye başlamıştı ki dünkü manzaralar ona görünüyor gibi oldular. O ürperdi; gözünün önünden dünkü mazlum cesetler birer birer geçip o aceleyle mektubu katladı ve onlardan saklar gibi cebine soktu; fırlayıp yerinden kalkıp gitti...

Sokağı bir dolaşıp geldikten sonra demincek manzaralardan biraz kurtulmuş gibi olup yine mektup aklına geldi. Misafirhanenin penceresine yan durmuş hâlde mektubu yine okuyup çıktı. Ama bu kez de mektup demincek gibi sevinç değil, dünkü mazlumlara yas tutar gibi ağır bir mana verdi: «Ama... sevdiğinizin — azarlamalarından, bedduasından sonsuz korkuyorum...» Demin niye sevindiğine kendi kendine şaşmaya başladı. Gerçekten de mektubun bu kadar aktarılan cümlesi, düşünüp bakınca, hiçbir sevince yol vermeyecek derecede kara manalıydı. Bu cümle gelecekteki anlaşılıp bitmemiş, ama olacağı kesine benzeyen kötü ve huzursuz bir hayatın sanki mukaddimesiydi...

Otabek Kumuş'un dediği gibi kumadan, yani Zeynep'ten pek korkmasa da, ama derdin en devasızı olan annesi hakkında yüreği titredi. Ömrünün en kıymetli günlerini zehirleyen, iki yıl boyunca devasız derde müptela eden, kötü ve güvensiz yollarda sürtmesine sebep olan kendi annesi değil miydi? Ve rakiplere, düşmanlara yol açıp veren bu annenin arzusu değil miydi?

Bütün şehri altüst edip güzel kız arayan, sonunda güzellikte tek, akıllılıkta eşsiz bulup düğünler, eğlenceler, arzu ve heveslerle oğluna «kadın böyle olur!» iftiharı ve gururuyla takdim eden sevgili gelininin üstüne sanki inat eder gibi gelecek olan Margilan perisine ne ve nasıl bir muamele yapardı? Kumuş kumanın azarlamalarından ürktüyse Otabek bu ürkmeyi kendi gölgesinde bırakacak olan annesi hakkında tamamen aklını kaybetti.$kitap$, 233) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 46, $kitap$46. Özbek Ayım — Yüz Çeviren Zeynep'in Derdi$kitap$, $kitap$Yusufbek Hacı yarım yamalak tabiatlı karısının huyunu suyunu iyi bildiği için geçen olayları, yani Otabek'in sırlarını ona açmamaya karar vermiş olsa da ama Margilanlı gelin ve dünürlerin gelişlerinden haber vermeyi gerekli buldu. Çünkü karısının Margilanlı geline olan düşmanlığını Otabek'ten de iyi biliyor ve onun «Oğlunuz Margilan'dan evlenmedi, bir beladan evlendi!» diye yaptığı şikâyetleri her zaman duyuyor, daima sıcak soğukçu hoca, şeyh evlerinde baş ağrıtıp dolaştığını da biliyordu. Bu yüzden kendi tarafından kahrolası Özbek Ayım'ı iyice yola getirmek, yüz kızartacak işlere karşı tedbirler almak fikrine düştü.

Karı kocanın her oturuşunda söz Özbek Ayım tarafından başladı mı, elbette hayırsız oğul ile Margilanlı «andı» gelin üstünde olur ve onun için en önemli mesele yalnızca bu gibi görünürdü.

Başka zamanlarda kocakarının bu konudaki feryadını hasretini gülerek ve az hevesle dinlese de, ama bu kez Özbek Ayım'ın o eski türküsünü fazlasıyla bir sabırsızlık arasında bekliyordu. «Kocakarının derdi pamukta, farenin gözü taneli küpte» dedikleri gibi bizim Özbek Ayım'ın da derdi bozadaydı. Söz açıldı, sözden söz çıktı; sonunda Hacı'nın beklediği gibi oğul hasreti de başladı:

— Ahmağınız biraz aklını toplamış görünüyor, — dedi Özbek Ayım; — her neyse üç aydan beri Margilan'ı aklından çıkarıverdi.

Hacı güldü:

— Sıcak soğuğun işe yaramıştır...

— Bilmiyorum... Her nasılsa su dökülmüş gibi oldu, kaldı. İlahi ilacı tutmuş olsun...

— İlahi ilacı tutsun, — diye güldü Hacı.

Özbek Ayım kocasının alayını anlayıverdi ve dudağı dudağına değmeden havlamaya koyuldu:

— Niye gülüyorsunuz? — diye tepindi; — bugüne kadar güle güle oğlunuzdan ayrılmak üzereydiniz. Şimdi niye siz de... Allah'ım tövbe ettim...

— Yersiz zorlanma bel kırar.

— İlahi Tacikçeniz kurusun! — dedi Özbek Ayım; — ben doğrusunu söylersem bu işlerin hepsine siz sebep oluyorsunuz, koca. Hep gülmek, hep gülüş! Bundan ise oğul kız büyütmeye beceriksizim, deyin!

Hacı yine güldü:

— Evet, beceriksizim, hanımcık!

— Gülün e, gülün! Allah ölüm versin gülmeye! — dedi Özbek Ayım ve öfkeyle yüzünü kenara çevirdi.

— Bana bak, hanım, — dedi Hacı ciddi bir tavırla. Özbek Ayım baktı. — Yersiz zorlanırsan belin kırılır, der Tacikler. Buna benzer olarak kendin yersiz zorlandığın gibi beni de kendi yanına çekmek istiyorsun.

— Öyleyse benim bütün hareketlerim yersizmiş, ha?

— Yersiz.

— Niye yersiz olurmuş?

— Senin maksadın, — dedi Hacı, — Margilanlı gelini oğlundan ayırıp atmak ve bu gelininle bırakmak — öyle mi?

— Elbette öyle!

— İşte bu hareketine yersiz zorlanma derler. Niye dersen, farz edelim oğlunu önüne alıp ondan sorsan: «hangi karınla olmak istersin? İstemediğini bırak» diye. İşte o sırada oğlun ne derdi? Ne diyeceğini kendin de iyi biliyorsundur, hanım!

— Biliyorum, — dedi Özbek Ayım; — Margilanlının hocası güçlü. Zavallı oğlumun başını döndürüp gönlünü sıkıca kendine bağlamış.

Yusufbek Hacı kendini gülmekten yine alıkoyamadı:

— İyi, — dedi; — sen de üç yıldan beri Taşkent'teki bütün hoca şeyhlerin kapısına birer birer girip çıktın. Öyleyse sen de niye oğlunun gönlünü Zeynep'e sıkıca bağlayamadın?

Özbek Ayım kocasının bu sorusundan şaşıp durmadı:

— Margilanlının hocası sihirci Hintliydi. Ben ise buradan Hintli hoca bulamadım.

Hacı artık gülmedi. Çünkü karısının hâline acımaya başlamıştı.

— Böyle akılsız işleri bırakalım, hanım, — diye yumuşakça konuşup gitti; — biraz akla yan verip iş yapan kişi hiçbir zaman dert çekmez. Mademki ikimizin tek güvencesi bu oğlumuzmuş ve onun sağlığı, sevinci bizim hayatımızın dayanağıymış; öyleyse bize gereken onun sevinci neyle olursa onu aramaktır. Ben iyi biliyorum ki sen bu işleri yalnız oğluna acıdığından yaparsın ve sende bundan başka hiçbir maksat yok; bu taraftan bakınca seni de suçlayıp oturmak kolay değil... Şunu iyi bil ki oğlunun ay başı Margilan'a gidip gelmesi seni üzdüyse beni de senden beter öfkelendirir, hatta bazı zamanlarda sövüp sayma derecelerine kadar gidip dönerdim. Ama senin öfkeni çıkarıp gülmem ise yalnızca «ölümüme gülerim, yüzümü yere sürerim» kabilinden olup buna sen anlamazdın. Sonunda senin dediğin gibi canım boğazıma geldi de oğlunu bu sefer Margilan'a gitme diye yoldan döndürüp kalan da ben — kendim oldum...

Özbek Ayım başını sallayarak sözü dinleyip geliyordu. Bu son sözü duyunca başını göğsüne kadar indirip «aferin, sağ ol» der gibi yapıverdi.

Hacı devam etti:

— Benim bu durdurup göndermeyişimden habersizliğin yüzünden olsa gerek, gönlün hoca şeyhin duasına gidip kaldı ve ben senin sözüne güldüm. Çünkü gerçekte bunun sebebi kendimdim...

Özbek Ayım kocasına sitem etti:

— Niye sonunda beni haberdar etmiyorsunuz?

— Bu konuda bende de kusur var, — dedi Hacı; — seninle kendimin maksatlarımız bir diye düşündüğüm için Otabek'i azarlayıp durdurduktan sonra sana danışmadan dünürlerine bir mektup yazmış ve gelin kızı Taşkent'e getirmelerini istemiştim. Her neyse sözümü yerde bırakmamış gibiler; bugün dünürden bir cevap mektubu aldım. Akıllı kişilerin sadakası olsan da değer: «Bu vakte kadar sizlere söyletmeden ziyaretinize gelmemiz gerekirdi. Mektubunuzu okuyup son derece mahcup olduk; bilhassa gelin kızınız bey hanıma hangi yüzle bakarım diye yüzünü yoldu. Bu edepsizliğini vardıktan sonra elbette yüzüne vurmazlar diye inanıyoruz» diyor...

Özbek Ayım kocasına ağzı açık bakıp duruyordu. Gerçekten de Hacı'nın ustalığı Özbek Ayım gibi yarım yamalak tabiatlı kadınları sersemletecek gibiydi.

O karısının cevabını beklemeden dam üstüne dam örtüp gitti:

— Hangi odayı boşaltsak acaba? — diye sordu ve cevap beklemeden, — dünürlerini neyle karşılayacağını ise kendin bilirsin; deve kesip çağırsan da gelmeyecek kişiler, — dedi.

Özbek Ayım'ın beyni mi bozuldu yoksa kendi dediği sihirci Hintlinin duası mı etki etti, her nasılsa üç yıllık düşmanlıklar ve kin kederler hepsi de bir yerlere doğru uçup gittiler ve onların yerini «iki gelinli olma» meselesi gelip aldı. Uzak yakın kadınların «Hey, Özbek Ayım'ın Margilanlı gelini de gelmiş; tıpkı papağan yavrusuymuş. Yürüyün, bir görelim» sözleri duyuluyor gibi oldu. Bu vakte kadar Zeynep'e yalvarıp dalkavukluk ederek gün geçirip geldiyse, bundan sonra bir çift gelini kendi ayakları altında yalvarıp dolaşır hâlde gördü.

— Ne olursa olsun aslı nazik, — dedi Ayım, — izzeti için bu odamızı boşaltıp verelim mi?

— Kendin bilirsin.

— Biz başköşedeki odaya taşınsak da olur. Sonunda aslı nazik.

Üç yıllık kin ve düşmanlık yerine son derece yüce bir merhamet ve şefkat gelip oturmuştu. Üç yıllık değil, üç dakikalık değişiklikten Özbek Ayım'ın yüzü kızarmıyor ve kızarmayı da bilmiyor; hatta oğul kız büyütmeyi bilmeyen Yusufbek Hacı'dan bir hayli yükseklerde dolaşıyordu. Yusufbek Hacı ise karısındaki bu gülünç değişiklik için şaşırmadı ve gülmedi; çünkü bu gülünç tabiata sahip olan kadınla artık otuz beş yıldır birlikte yaşıyordu.

Özbek Ayım'ı bu hâle getirdikten sonra ondan soruverdi:

— Zeynep'e de bu haberi yumuşakça söyleyiverelim mi?

— Siz ile ben bir işi uygun gördükten sonra Zeynep ne olacak, — dedi Özbek Ayım. Bundan üç dakika önce saadeti için çabalanan arzulu Zeynep'in sonu da bu olup kalmıştı.

— Mesele onda değil, — dedi Hacı; — ömür, uyuşma denen şeyler var; bilhassa kumalık işi zor; kâse kâseye değince dırdır sözler çoğalırsa bize değil, oğluna da tatsız gelir.

— Çağır mı diyorsunuz?

— Çağır.

Özbek Ayım Zeynep ile Otabek'in beklenmedik şekilde açılıp konuşup oturdukları sırada üstlerine çıktı.

— Oğul kızın danışması mı?

Otabek gülümseyerek Zeynep'e baktı; Zeynep ise toparlanıp yerinden kalktı ve kayınvalidesine yer gösterip:

— Öyleye benziyor, anne. Oğul kızın danışması tam bugüne toplanıvermiş, — dedi ve gülümseyerek kocasına baktı.

Özbek Ayım oturmadı ve şunu bunu soruşturup düşünüp durmadı:

— İkisine birer takım entarilik al! Birini aşağı, birini yüksek tutma; bu karın olunca o da göz açıp gördüğün... Zeynep, sen benimle gelsene; Hacı baban çağırıyor, — dedi.

Damdan odun düşer gibi söylenen yukarıdaki sözleri başta ikisi de anlamadı. Ama biraz sonra Otabek söylenen ters yüz sözlerin manasını anladı; annesinin ne olursa olsun Margilan tarafına yöneldiğini ve kendisinin güçlü bir düşmandan kurtulmak üzere olduğunu bilip Zeynep'in niçin çağrıldığını da fark etti. Zeynep ise bir şey anlamamış hâlde kayınvalidesiyle çıktı.

Kayınvalide ve gelin karşısına gelip oturduktan sonra Hacı Zeynep'e baktı.

— Yavrum Zeynep, — dedi, — biz Margilan'daki ablanın ev barkını getirmek istedik... Sen buna ne dersin?

Zeynep birden kayınvalidesine baktı; çünkü Özbek Ayım'ın demincek sözü şimdi ona anlaşılmıştı. Dostu düşmanın yanında görüp belli belirsiz soluyakaldı.

— Ben ne diyeyim...

— Mesele ne diyip ne demeyeceğinde değil, hanımcık! — dedi Hacı; — mesele şu ki o geldiğinde abla kardeş gibi olup gidebilir misin diye sormak istiyorum.

— Olup gideriz...

— Abla kardeş olup gidersiniz, değil mi? — diye tekrar sordu kayınpeder.

— Bilmiyorum...

— Niye yine bilmez oldun?

Zeynep bir süre düşünüp kaldı.

— El iki elden çıkar, — dedi Zeynep; — ben iyi olsam da ablam kötü olursa şimdi verdiğim sözden ne fayda olsun.

— Pek doğru konuştun, yavrum; senden aldığımız sözü ondan da alırız.

Zeynep sustu.

— Zeynep sizin düşündüğünüz gelinlerden değil, — dedi Özbek Ayım; — Allah'a şükür, aklı başında.

— Başka sözleri gönlüne getirme, kızım. Margilanlı gelin ile senin bize hiçbir farkınız yok; ikiniz de evladımızın eşi — evladımızsınız!

Zeynep başını sallayıverdi. Yusufbek Hacı'nın duasından sonra Zeynep Otabek'in yanına girdi.

Otabek Zeynep'in yüzündeki hüznü ilk görüşte sezdi. Biraz sessizce karşı karşıya oturdular; ikisine de söz söylemek tedirgin edici ve bir şey engel gibiydi.

— Niye çağırmışlar? — diye sonunda Otabek soruverdi.

— Bile bile mi soruyorsunuz? — dedi Zeynep zorla gülerek.

— Neyi bile bile?

— Margilan'dan gelecek kişinizi.

Otabek zor bir hâlde kaldı ve ağzına şu söz geldi:

— Bunda benim irademe yok... bütün işi babam yapıyor.

— Babanız yapsa da sizin gönlünüze göre.

— Ne gönlüme göre?

— Sevdiğinizle bir seferde kavuşuvermek elbette sizin gönlünüze göre...

— Ben onu seviyor muyum?..

— Elbette seviyorsunuz...

Otabek kendini sakin tuttuğu hâlde:

— Yanılıyorsunuz! — dedi.

— Hiç yanılmıyorum, — dedi Zeynep; — siz evlenirken onu severek almışsınız; beni ise... ben: anne babanızın arzularınca, — dedi ve gözüne sel gibi yaş geldi.

Otabek ağır bir hâle düştü; bu doğru söz onu tamamen şaşırttı ve bu gerçeğe karşı gitmek, yani yalan söylemek yine ağırdı. Öyle olsa da yalan söylemekten başka çaresi olmadı:

— Başta... severek evlendiğim sizin dediğiniz gibi doğru; ama şimdi öyle değil, — dedi.

— İnanmıyorum.

— Niye inanmıyorsunuz, inanın...

Zeynep biraz ona bakıp durduktan sonra:

— İnanmamamın sebebi var, — dedi.

Otabek huzursuzlandı:

— Sebebini... söyleyin...

— Benimle evleneli ne kadar oldu?

— İki...

— Bu iki yıldan beri bana olan ilişkiniz bir zerre bile değişmiş değil, — dedi Zeynep; — beni kadın yerinde görmüyorsunuz!

— Boş söz...

— Boş söz değil, canım, — dedi Zeynep kızışmış hâlde. — Margilan'dan döndükten sonraki günlerinizi misafirhanede geçirip gelmenizi elbette inkâr edemezsiniz. Bu da ümitle bir yastığa baş koymuştu diye benim hakkımda düşünüp bakmamanızın sebebi de kendinize...

Zeynep sözünü bitiremedi; kenara bakıp gözyaşını döktü. Otabek sanki dağ altında kalmıştı.

— Siz tamamen başka anlamışsınız...

— Öyleyse bu işlerin sebebi ne?

— Sebebi pek açık, — dedi Otabek. Ama neyi sebep olarak göstereceğini kendisi de bilmiyordu.

— Söyleyin sonunda?

— Kendiniz de bilirsiniz diye düşünüyorum.

— Ben hiçbir şey bilmiyorum.

— Biliyorsunuz!

— Allah hakkı için bilmiyorum.

— Bilmiyorsanız... — dedi bey, — bilmemeniz iyi. Size kendi ağzımla itiraf etmeye utanıyorum...

— Benden mi, karınızdan mı utanıyorsunuz?

— Utanmayayım mı?

— Utanmayın.

— Utanmazsam... bünyem zayıf...

Zeynep inanır inanmaz ona baktı.

— Doğru söylemediniz...

— İnanmazsanız kendiniz bilin; ama gerçek söz bu; sizden uzakta dolaşmamın sebebi de bunda.

— İnansam bile bu hâl dışarıda yatıp dolaşmanız için büyük sebep olamaz. Çünkü ben yalnız bunun için sizden gücenmiyorum, — dedi ve gözünü doldurup Otabek'e baktı. — Bana sizin bünyeniz gerekmez... Kendiniz!.. — dedi ve ağlayıp yalvarır hâlde Otabek'in kucağına kendini attı. Otabek Zeynep'in bu kadar yürek derdi olduğunu ilk kez öğreniyordu. Zavallı Zeynep cansız bir heykeli öpüp kucaklıyor ve yalvarıyordu.$kitap$, 735) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 47, $kitap$47. Dünürleri Karşılama$kitap$, $kitap$Dün giren tüccarlardan dünürlerin bugün kesin gireceği haberini öğrenmişlerdi. Biraz öteden karşılayıp getirmek için Hasanali yol üstüne gitmiş; Yusufbek Hacı'nın kendisi iş başında durup Oybodok'a dış avluyu temizletiyordu. İçeride ise Özbek Ayım komşu kadınlardan birkaçını imeceye çağırıp herkesi yerli yerine koydurmuş, avlunun yüzünü de yağ düşse yalanacak hâle getirmişti. Ama kendi odasını boşaltıp halı serdireli artık üç gün kadar oluyor; dünürlerin ziyafeti için gereken her şeyi de hazırlatmış, onlar gelip indi mi boğazlatmak için diye iki yaşında bir koyunu ahırın direğine bağlatıp koymuştu.

Kumuş ile Zeynep'e diye alınan han atlaslarına gönlü dolmayıp «her nasılsa aslı nazik; bu ise artık çok giydi; atlasın yanına bir de Çin kumaşı alın» diyerek Margilanlının entarisini bir çift yaptırmış; tek bir Çin kadife cepkeni az görüp yanına kendi kıymetli sırmalı cepkenini ve iki başörtüsüyle de yetinmeyip kendi gelinliğinden saramadan kalan Kalmuk başörtüsünü katmıştı. Zeynep de pek üzgün görünmüyor, kayınvalidesinin emirlerini eskisi gibi yerine getirip dolaşıyor ve şimdi odaya girip misafirler gelip indi mi önlerine sermek için sofra hazırlatıyordu.

Özbek Ayım imececi kadınlardan birine tandıra ateş yakmasını emretti de kendisi Zeynep'in yanına geldi:

— Sofran bitti mi, yavrum? — diye sordu.

— Bitti. Dışarının balı az gibi.

— Azsa hemen ambardan gerektiği kadar alıp çıkar; ondan sonra hamuruna kendin bak; Oybodok'un eli değmesin, hamur fazla kabarmış, — dedi ve pencereden yükselip sofraları gözetledi; — sofran iyi; yufkayı unutma, — dedi ve orta dehlizde görünen Yusufbek Hacı'ya işaret etti. — Bu yana gelin.

Yusufbek Hacı başında ak takkesi ve sırtında ak alaca kaftanıyla üstünden belini bağlamıştı. Özbek Ayım'ın yanına yavaş yavaş yürüyüp geldi:

— Ne oldu?

— Sofralarımıza bir bakıverin bakalım?

Hacı aldırmazca bakar gibi yaptı:

— Kendine beğenirsen yeter, — dedi.

— Kasaba söylediniz mi? Sonra onlar gelince telaşa düşmeyelim.

— Kasap hazır; şimdi boğazlatsak olmaz mı?

— Hayır, — dedi Özbek Ayım, — yemek sahibiyle tatlı. Ha, sahi, dünürünüzün evine gönderdiğiniz adam geldi mi?

Bal için aceleyle giden Zeynep durup kayınpederinin ağzına baktı.

— Gidip geldi, — dedi Hacı; — Alimbek tarlasına gitmiş; kadın dünürler gelecekmiş.

Zeynep bala gitti. Hacı Özbek Ayım'ın yanına yürüyüp geldi ve yavaşça sordu:

— Zeynep üzgün değil mi?

— Neye üzülecek.

— Sonunda soruyorum ya.

— Gayet iyi, — dedi Özbek Ayım; — dışarınızdan Oybodok kurtulmak üzere mi?

— Kurtuldu. Mahalleden de üç dört kişi çağırdım; pilavı daha çok yapmak gerek.

— Peki.

Hacı oraya buraya bakındıktan sonra sordu:

— Oğlun nerede, görünmüyor mu?

— Dışarıdaydı ya.

— Demin bu tarafa girmiş gibi olmuştu.

— Çarşıya marşıya çıkmıştır, — dedi Özbek Ayım.

Oybodok dışarıyı toplayıp girdi. Hacı misafirhaneye çıkıp gitti. Özbek Ayım'ın emrince Oybodok, Zeynep ve imececi kadınlar çörek yapmaya oturdular. Gün öğleden dönünce her şey düzene sokulmuştu. Özbek Ayım düğüne gidecek kadınlar gibi süslenmiş; sırtında sade han atlası entari, başında ak ipek başörtüsü, gözünde sürme vardı. Özbek Ayım'ın «Gelini hor tutuyormuş demesinler; sen de kendini düzelt» dediği için Zeynep de tamamen ipeklere gömülüp süslenmiş, dün kocaya varan yeni gelinlerin kılığına girmişti.

Zeynep'in annesi — Mahira Ayım, ablası — Hoşruybibi ve yengesi Hanifanisalar da geldiler. Özbek Ayım'ın gönlüne yakın komşularından Kerime Otin, Şerafet Terzi ve Mahinabanular da süslenip püslenip çıktılar. On kadar kadın olup soğuk yemek sofrasına oturdular. Özbek Ayım meclise — Margilanlı dünürün insanlığı bilmesinden, Otabek'i Taşkent'ten evlendirmeye karşı lam mim demeden, aksine kendisi güveyiyle birlikte gelip düğünü yapıp gittiğinden, Margilan'daki itibarından ve servetinden bahsedip söylüyordu:

— Zavallının topu topu alnındaki çocuğu bu bizim gelinimiz. Otabek'i kendi çocuğundan da çok sevip «Oğlum olsa böyle olurdu ya; benden sonra bütün servetim onun; ilahi esen olsun» dermiş.

Mahira Ayım bir tuhaf olmuş hâlde cevap veriyordu:

— Ha, kurban olayım dünür, el iki elden çıkar demişler... Buzağı iyi olursa iki anayı da emermiş...

Güneşin ısıtmasından tozu kalkmış avluya su serpip duran Oybodok dışarıdaki gürültüyü duydu ve koşup misafirlerin oturduğu odanın penceresinin yanına geldi: «Gelmişe benziyorlar» dedi. Özbek Ayım söyleyip durduğu sözünü yarı yolda bırakıp yerinden kalktı ve misafirler de ona uydular. Zeynep bozarmış hâlde odasına koşup gitti. Özbek Ayım başta olmak üzere kadınlar avlunun yüzüne indiler. Mahira Ayım kızı Hoşruy'un kulağına bir şey fısıldayıp gülüverdi. Özbek Ayım orta kapıya varmamıştı bile ki öbür taraftan komşunun çocuğu koşup girdi.

— Müjde verin, bey nine; yengem geldiler!

Özbek Ayım cebine elini atıp beş on pul alıp verdi. Çocuğun ardından Hasanali göründü:

— Haydi anne, görümlüğü verin bakalım; ben sizin kaçak gelininizi tutup getirdim! — dedi ve dehlize bakıp: — Durun, durun; önce ben müjdemi alayım.

Dehlizden Oftob Ayım göründü. Peçesi başında, yüz peçesi elindeydi. Hasanali Özbek Ayım ile tanıştırdı:

— Bu kişi dünür hanımınız — Oftob Ayım olurlar.

Özbek Ayım Oftob Ayım ile selamlaşıp kucaklaşmaya koyuldular. Özbek Ayım'dan sonra öteki kadınlar onunla görüşüp çıktılar. Herkesin gözü fıldır fıldır döndü. Kumuş'u arıyorlardı. Kumuş daha içeri girmiş değil. Özbek Ayım'ın iki gözü dehlizde; Hasanali bir dehlize, bir Özbek Ayım'a bakıp nedense göz kırpıveriyordu. Kadınlarla görüşüp kenarda duran Oftob Ayım dünürünün yanına geldi: «Utanıp duruyordur» diye güldü. Özbek Ayım gülümseyerek dehliz tarafına:

— Hey, sultan gelin! — dedi; — biz bekleyip kaldık ha; utanma yavrum! Hasanali'nin görümlüğü ise hazır!

Hasanali dehlize doğru işaret etti. Kıpkırmızı hâlde Kumuş göründü: peçesi elinde, kara atlas entari sırtında, yeşil kumaş cepken üstünde, ak ipek başörtüsü başındaydı. Ela gözleri gülümsemeye yakın hâlde utangaçtılar.

Hasanali tanıttı:

— İşte bu kişi kayınvalideniz — bey hanım olurlar.

Kumuş selam verdi ve elindeki peçesini yere attı; koşup gelip kendini Özbek Ayım'ın kucağına attı. Özbek Ayım da onu sıkıca sıkıp kucaklamış; yüzünden şap şap öpüp dönüp dolaşıyor, kurban oluyor ve dikkatle dikkatle bakıp nedense ağlıyordu... Bekleyip duran kadınlar, Mahira Ayım, Hoşruy ve Hanifeler Kumuş'u gördükleri an birbirlerine bakışıp dudaklarını ısırdılar...

Kayınvalide gelin bir dakika kadar görüşüp kaldılar. Sonra Kumuş ötekilerle birer birer görüşüp çıktı. Özbek Ayım her kadının kim olduğunu ona tanıtıp gitti. En son arkadan Zeynep göründü. Çünkü o odadan yeni çıkıp gelmişti. Özbek Ayım gülerek Kumuş'a baktı.

— Haydi, kendin tanı bakalım; kimmiş bu?

Kumuş şaşırıp kalmadı... İpekler içine gark olmuş Zeynep'e bakıp ona doğru adım attı:

— Zeynep ablam! — dedi. Zeynep de gülümser hâlde Kumuş'a yaklaşıp geldi... İki kuma «esen misiniz, sağ mısınız, esen sağ dolaşıyor musunuz...» sözleriyle incitmeden birbirinin omzuna ve koltuk altına el gönderdiler. Onlar görüşüp dururken dehlizden Yusufbek Hacı görünüp kaçacak kadınlar kendilerini kenara çektiler. Hacı onların önüne — yüzeye çıkınca Oftob Ayım selam verip başörtüsüyle boğaz altlarını sarıverdi. Hacı dünür hanımıyla hâl hatır sorup:

— Aferin, kardeşim! Her neyse yorulmadan geldiniz mi; ben sizleri uğraştırdım galiba, — diye özür dileyip güldü ve utanıp giden dünür hanımına hafiflik vermiş oldu.

— Haydi, bey babası, görümlüğü verin bakalım! — dedi Özbek Ayım Kumuş'u işaret edip. Kumuş utanarak güçbela selam verdi ve Yusufbek Hacı'nın yakınına gelip boyun eğdi. Hacı eliyle Kumuş'un omzuna vurup okşadı ve Kumuş'un alnına değdiriverdiği kendi elini öptü:

— Bizim Margilan'da da böyle bir gelinimiz varmış ya; biz bilmeden dolaşıyormuşuz, — diye çevresine bakıp gülümsedi ve elini duaya açtı. — Bizi bu kadar ağırlayıp gelmişsiniz; bu iyiliklerinizin karşılığı bizden dönmezse Allah'tan dönsün. Allah Teâlâ gençlere huzurlu ve bereketli ömür versin. İlahi, dua kabul...

Herkes duaya yüz sıvazladı. Sonra Yusufbek Hacı Kumuş ile Zeynep'e baktı:

— Ben sizlerin görüşüp durduğunuzu görüp pek sevindim, — dedi. — Bundan sonra da bu şekilde birbirinize abla kardeş gibi olmanızı dilerim, — dedi ve Özbek Ayım'a:

— Haydi, misafirleri içeri alın, — deyip kendisi dışarıya döndü.$kitap$, 477) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 48, $kitap$48. Gizli Düşmanlık$kitap$, $kitap$Bundan sonra Özbek Ayım öne düşüp dünürüyle Kumuş'u odaya götürdü. Onların ardından öteki misafirler yürüdüler. Özbek Ayım yol üstünden Oybodok'a:

— Çabuk çayına bak; zavallıların arabada bağırsakları kopmuştur, — dedi ve Oftob Ayım ile Kumuş'a, — ben sizlerden pek darıldım, — deyiverdi.

Oftob Ayım Kumuş'a bakıp cevap verdi:

— Söyleseniz de söylemeseniz de biz pek ayıplı olmuşuz.

Odanın dehlizine girdiler. Özbek Ayım onları başköşeye davet etti:

— Haydi, yukarı! — dedi.

Oftob Ayım başköşeye davransa da Kumuş öteki misafirlerden utanıp durdu; Özbek Ayım onu sıkıştırıp indi:

— Çekinme, Kumuş Otin; bugün yarın bize yeni gelinsin; üçüncü günden itibaren sen kurnazın başında değirmen döndürmeyi kendim iyi bilirim! — dedi. Oftob Ayım ve arkadakiler güldüler. — Daha sen benim sabunumla çamaşır yıkayıp görmedin! — deyiverdi. Bu kez Kumuş da gülümseyiverdi. Başköşeye Oftob Ayım ve Mahira dünür hanımlar oturdular. Oftob Ayım'ın soluna Kumuş, Kumuş'un yanına Hoşruy; Mahira Ayım'ın sağına Hanife, ondan sonra Kerime Otin, Şerafet Terzi ve Mahinabanular sıra sıra dizildiler. En ayak tarafta Özbek Ayım'ın kendisi oturdu.

Kerime Otin el açıp dua ettikten sonra Özbek Ayım «Hoş geldiniz» etti. Bundan sonra herkesin gözü sözleşmiş gibi Kumuş'a düştü. Kumuş utanıp yere baktı.

Bir süre sessiz kaldıktan sonra Mahira Ayım Oftob Ayım'dan sordu:

— Margilan'dan gelene kadar pek bir yorulmuşsunuzdur?

— Pek yorulmadık, — dedi Oftob Ayım; — kendisi Margilan'dan Taşkent'e araba yolu on günlükmüş; biz yorulmayalım diye yavaş yavaş on iki günde geldik.

— Yol çamur mu? — diye sordu Mahinabanu.

— Çamur değil, — dedi Oftob Ayım, — yol pek iyiymiş — iki yanda yemyeşil çimen, tepelerde laleler; yolun pek seyirlik vaktiymiş.

Söz sırası Özbek Ayım'a geldi:

— Gelmeseydiniz Otabek'i artık hiç göndermemeye karar vermiştim, — dedi; — be hey Allah, oğlum, üç yıldan beri ay başı Margilan'a gidip gelip bıkmadın mı; artık onlar da gelsin sonunda, diye yoldan durdurmuştum.

Kumuş Otabek adını duyunca yavaşça doğruluverdi. Oftob Ayım Hasanali'den bütün sırrı öğrenmişti; bu yüzden Özbek Ayım'ın şaşkınlığını anladı:

— Yüzümüze vurmasanız da pek ayıplı olmuşuz, — dedi.

Zeynep sofra taşıyıp girdi ve misafirlere «Hoş geldiniz» dedikten sonra sofrayı serdi. Dehlizden — Oybodok'un elinden süslenmiş tepsileri alırken bir iki kez yan gözle Kumuş'a göz attı ve Kumuş'un gözü de onun son bakışında çarpışıverdi. Tepsiler konup bitti. Oybodok dört çaydanlık çayı bakır tepsiyle içeri sokup verdi. Zeynep çaydanlıkların yanına misafirlere çay koymak için oturdu. Özbek Ayım çıkıp giden Oybodok'u durdurup sordu:

— Kasap gelmiş mi?

— Demin gelmişti. Hanımlardan fatiha alıp verirseniz koyunu çıkarıp verirdim.

Özbek Ayım dünür hanımına baktı:

— Fatiha verir misiniz, dünür!

Oftob Ayım Mahira Ayım'a baktı.

— Fatiha verin, anne!

— Koyun size adanmış, — dedi Mahira Ayım. — Fatiha vermek sizin hakkınız; biz ise fatihayı çok verdik...

Özbek Ayım da «siz verin» der gibi Oftob Ayım'a işaret etti. Oftob Ayım biraz utanarak fatiha verdi. Oybodok çıktıktan sonra sofraya baktılar ve «alın alın» ile birbirlerini sıkıştırmaya başladılar. Demincek gibi çoğunluğun gözü Kumuş'taydı. Bilhassa Özbek Ayım hayranlıkla ona bakıyor ve yemeğe sıkıştırıyordu:

— Al yavrum, al! Ben yemekten utanan kişiyi sevmem. Yoksa kapıdan girer girmez sen diye hitap etmeye başladığım için darıldın mı?

— Darılmak değil, sevindim, — dedi Kumuş ve sofradan çekindi.

Oftob Ayım:

— Sen diye hitap etmeniz üç yıldan beri Kumuş'u evladım diye dolaştığınızı bize açıkça anlattı. Bilhassa ben bunun için size minnettarım.

Kerime Otin:

— İnsan kendi evladına sen der; yabancıya da sen desin bakalım.

Zeynep:

— Bana da gerdekten çıkar çıkmaz sen demişlerdi...

Özbek Ayım:

— Ben yakın gördüğüm kişime siz diyemem, — diye övünür gibi oluverdi; — hey Kumuş, al; hiç değilse şu yufkadan bir iki tane ye; yüreğin kopmuştur.

Kumuş özür diledi:

— Yoruldum galiba, — dedi, — iştahım kapanmışa benziyor...

Özbek Ayım güldü:

— İştahın kapandıysa yorulmandan değil, kocanı özlemendendir, — dedi. Birden herkes gülüverdi. Zeynep de gülmeye katıldı... Ama Kumuş yüzünü kenara çevirmişti. Belki kayınvalidesinin zekâsına içinden aferin okuyordu.

Özbek Ayım Oftob ve Mahira dünürleri sofraya sıkıştırdı:

— Alın dünür, siz gençleri bırakıverin; bunları delikanlı korur, siz ile beni boğaz korur.

Yine gülüş başladı. Oftob Ayım kendini tutamadan gülüyordu. Kumuş da açıkça gülüp gülüş arasında Zeynep'e bakıverdi — Zeynep de gülüyordu...

Gülüş yatışınca Zeynep'in yengesi Kumuş'tan sordu:

— Beyinizle görüşmeyeli ne kadar oldu?

Kumuş dehşete düşüp annesine baktı. Oftob Ayım cevap verdi:

— Üç ay galiba.

Hoşruy kendi zalim gözünü oynattı:

— Ha, öyleyse teyzemin dediği gibi iştahınızın kapanması ondanmış.

— Doğru, doğru! — dediler kadınlar.

— Ben kendim bilirim, — dedi Özbek Ayım, — kasten Otabek'i üç ay durdurdum ya, sonunda!

Kumuş'un gönlünden geçti: «Kesin bilirsiniz; kasten durdurdunuz!»

Oftob Ayım gülerek cevap verdi:

— Pek onunki olmasa gerek. Benim de iştahım kapanmış gibi...

Özbek Ayım'ın aklına Otabek gelmişti.

— Hey, sahi, Otabek'i gördünüz mü? — diye Oftob Ayım'dan sordu.

— Hayır.

Özbek Ayım Zeynep'e baktı:

— Dışarıda mıdır acaba?

— Yoklarmış... — dedi Zeynep.

Özbek Ayım şaştı:

— Demin baban da sormuştu... — dedi; — nereye gitmiş acaba, akılsız... Sabah sana hiçbir şey dememiş miydi?

Kumuş Zeynep'in ağzına dikildi; Zeynep de ona bakıverdi:

— Sabah benden üst kaftanlarını istemişlerdi, — dedi; — ben kaftanı verip nereye gideceklerini sorduğumda, bir yerde işim var, demişlerdi...

Zeynep gizlice Kumuş'u sokuverdi. Kumuş çamur gibi gevşeyip Oftob Ayım da ağırlaştı. Zeynep'in akrabaları güler gibi birbirlerine bakışıverdiler. Özbek Ayım aradan geçen sırrı fark etti: «Gerekli bir işi çıkmıştır» dedi. O sırada pencereden Hasanali göründü; elinde bir tulum kımız taşımıştı; pencereden durup misafirleri «Hoş geldiniz» etti ve kımızı uzatıp Oftob Ayım'a bakıp güldü:

— Kımızı güveyiniz size soktu.

Oftob Ayım'ın aklı başına gelip Kumuş'un yüzüne kan yürüdü. Ötekiler ise şimdi bunların hâline düşüp bozardılar.

Kımızla hafifleyen Özbek Ayım Hasanali'den sordu:

— Ne zaman geldi?

— Şimdi.

— Nereye kaybolmuş, ahmak?

Hasanali açıklama verdi:

— Dün Hacı ona iş buyurmuş. Bilmiyorum, dün neyle uğraşıp hizmeti unutmuş ve bugün sabah aklına gelip misafirler gelene kadar gidip gelirim diye ona gitmiş. Gideceği yeri uzakça olup gecikmiş ve yoldan gelirken bu günahına iki tulum kımız almış... Demin kımızı bana verip: «Girip söyleyin; pek ayıplı oldum, bağışlasınlar» diyor, — dedi ve güldü.

Kerime Otin:

— Bağışlanmaz; kımız da ne demek, — dedi.

Oftob Ayım misafirlere baktıktan sonra Hasanali'ye gülerek cevap verdi.

— Kendimiz pek susayıp gelmiştik; bu yüzden bağışladık.

— Aferin aferin! — dedi Hasanali; — ben bağışladığınızı çıkıp söylerim.

— Çıkıp söyleyin, — dedi Oftob Ayım.

— Ya siz? — diye sordu Hasanali Kumuş'tan.

Kumuş kurbağa gibi donup oturan Zeynep'e baktı ve biraz utanarak cevap verdi:

— Ben de bağışladım...

— Sizin iki baştan bağışlayacağınızı kendim de biliyordum, — dedi Hasanali.

Bütün oda halkını gülüş bastı.

Gülüşten sonra Özbek Ayım:

— Niye kendisi girmedi? — diye sordu.

— Kayınpederiyle konuşup oturuyor...

Hasanali gidince Özbek Ayım Oybodok'a kımızı bakır leğene boşaltmasını emretti. Koyun kesilip hazır olmuştu. Özbek Ayım dünür hanımının görüşünü sordu:

— Ne buyurursunuz?

— Benden sorup durmayın; misafirler neyi isterlerse biz de ona varız.

Özbek Ayım yemek buyurmak için avluya indi. Zeynep bakır leğene devrilen kımızı kepçeleyip kâselere koyarak misafirlere tuttu.$kitap$, 452) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 49, $kitap$49. Hacı Etek Silkti$kitap$, $kitap$Başköşede Kutidar, onun yanında mahallenin imamı Yunus Muhammed Ahund, yurt ağası Pirnazar Cellat ve Satıbaldı Atalık ile bir başka yaşlı oturuyorlardı. Pirnazar Cellat'ın yanında Otabek ve Satıbaldı Ağa'nın sırasında Yusufbek Hacı vardı. Ayak tarafta Hasanali tulumdan kımız koyuyordu.

Söz dördüncü gün olup geçen Kıpçak kırımı üstünde gidip Yusufbek Hacı bu konuda konuşuyordu.

— Ben bizim halkın adam olmasından tamamen ümidimi kestim... Aklımı bildim bileli makam demeden, mevki demeden yalnızca bu Müslümanların menfaatini gözetip geldim; sonunda kendini kuşbegi, binbaşı sayan üç dört menfaatperestten sanki küçük çocuk gibi aldandım... Ülülemr olan kişi de bu menfaatperestlerin harap fikirlerine kulak verip bizim gibi adamlardan bu konuda bir ağız danışma istemeyi unuttu. Hâlbuki Müslümankul belasından onu kurtuluşa çıkaranların biri bizdik. Sonuçta ise sözü söz, danışması danışma olanlar bu üç dört kafa bozan olup bizim gibilerin derecemiz küçük çocuk gibi aldanmakmış...

Yunus Muhammed Ahund onun sözünü kesti:

— Ey Hacı, — dedi, — bütün fesat ülülemrde; eğer ülülemr düzgün adam olsa üç dört alçağın kötülüğü hiçbir yere varmaz ve bunca günahsız zavallının kanı yersiz dökülmezdi. Cenab-ı Peygamber-i Hüda hadis-i şeriflerinde buyururlar ki: «Bismillahirrahmanirrahim; kale'n-nebiyyü aleyhisselam: İza vüsside'l-emru ila gayri ehlihi fe'ntazırı's-saa»; yani o kâinatın efendisi buyururlar ki, eğer bir kavmin işi ehil olmayan adama teslim edilmişse, öyleyse o kavmin kıyametini yakın bil, yani helakini bekle. Öyleyse bizim işlerimiz de çok zamanlardan beri ehil olmayan adamların eline kalıp ve her zaman o hayırsızlar bizim başımıza türlü külfetleri salıyorlar. İlahi kötü işleri kendi başlarıyla def olsun.

— Sadakte ya Resulallah, — dedi Hacı ve hadisi tekrarladı: — «İza vüsside'l-emru ila gayri ehlihi fe'ntazırı's-saa» — vay olsun biz bedbahtların hâline, — dedi. Biraz hüzünlenip durdu ve hoca tarafından bölünen sözünü şu sözlerle tamamladı:

— Bu vakte kadar olmayanlara katılmak isteyip ömrümün sonuna geldim, — dedi. Sakalını avuçladı. — Bu sakal bu ilin kederinde ağardı. Bu gönül bu menfaatperestlerin etkisinde karardı. Yaşım altmış beşe varıp bir kez olsun ibadetimi Cenab-ı Hakk'a doğrudan yönelttiğimi ve gönül gözüm açılıp yaptığım secdemi hatırlayamıyorum. Bu aldanışım ise Hak tarafından bir ihtar, olmayanlara katılmak istediğim için bir kinayedir. Artık bundan sonraki beş günlük ömrüm dünya kavgalarından etek silkip ahiret azığının hazırlığını yapmam için ganimet görünüyor.

Bu söz meclise bir hüzün verdi. Uzun süre hepsi sessiz kaldılar. Hacı'nın sözü bilhassa Pirnazar Ağa'ya etki etmişti. O kendi sanatı ruhunda düşüncesini söyledi:

— Kötüleri birer birer, seçe seçe baş kesmeden ili huzura kavuşturmak zor, — dedi.

Bu sözden sonra meclis ehli Hacı'nın ağzına baktılar. Hacı gülüverdi; biraz sonra:

— Doğru söylediniz, cellat, — dedi; — bu takdirde yanınızda oturan bizim oğlanı da yardımınıza çağırabilirsiniz...

Herkes gülüverdi. Kutidar yan gözle Otabek'e gülümseyerek baktı. Otabek babasının imasını anlayıp kıpkırmızı pancar gibi oldu. İyi ki Kutidar ve Hasanali'den başka hiç kimse bu imayı anlamıyordu.

Pirnazar Ağa ciddice Otabek'e baktı.

— Otabek benim gibi cellat değil, emir-i leşker olabilir. Siz fatiha verirseniz ve Otabek emir verirse ben Allah hakkı için kötünün başını almaktan dönersem, — dedi.

— Bizim büyüğümüzün küçüğümüzün, — dedi Hacı, — bulduğu bildiği yalnız baş almak... Biz düşünürüz ki sanki baş almakla âlem huzura kavuşur ve biz kendi istediğimizi yapabiliriz. Doğru, cellatın dediği gibi kötünün başını almaya ben de karşı değilim; ama bunun nazik şartları var: önce şahsi menfaatinden geçip yalnız il bahtı için baş koyanlar topluluğu gerek ve bu topluluğun kendi meslek yolunda gözettiği belli bir hedefi olması gerekli. İşte bundan sonra o hedefe doğru atılırken ayak altına dolanan çöpleri süpürüp gitmek gerekir. İşte ancak bunda dökülen kanlar yerinde ve meşru, verilen başlar gerçek kurban sayılırlar. Yoksa sizin baş almanız da ötekilerin kırımından farklı olamaz, — dedi ve biraz durduktan sonra yazıklandı, — bu yaşa gelip bu halk arasında o topluluğu üç dört kişiden fazla bulamadım, yazık.

Daha bir hayli söz geçtikten sonra hepsi mescide çıkıp öğleyi kılıp girmek için kımıldadılar. Otabek de çoğunlukla birlikte kımıldamıştı ki Hasanali onu durdurdu:

— Siz durun, Otabek, — dedi. Kişiler avlunun yüzüne indikten sonra, — içeriye bir girip çıkmazsanız ayıp olur... Demincek işinizi ise güçbela yalan dolanla onların gönlünden çıkardım.

Otabek son derece gevşemiş hâlde dönüp yerine oturdu:

— Olur, öyleyse... — dedi.$kitap$, 265) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 50, $kitap$50. Hasanali'nin Hilesi$kitap$, $kitap$İnsan fazlasıyla korktuğunda sersemleyip uzuvları hareketsiz ve hasta bir hâle düşer ki elbette bunu biz şiddetle korktuğundan biliriz. Gerçekten de bizim karşımıza kaplan çıksa biz şiddetle korkarız; çünkü bizi ölüm bekler; insan için dünyada ölümden korkunç şey yok. Bu sebeple biz buradaki korkuyu tabii sayarız. Ama tuhafı şu ki bizi dünya bahtı beklediğinde, bize saadet müjdesi verildiğinde niye biz ölüm beklediğimizdeki hâle düşeriz ve uzvi yapımız (organizmamız) birincideki hâli geçirir?

Otabek de şimdi bu son hâle düşmüştü. Sabahtan beri başlayan bu hâl Hasanali'nin son sözüyle tamamen bir dehşet kazandı ve baygınlar gibi oturup kaldı.

Hasanali girdikten sonra yapılacak muameleyi öğretti:

— Anneniz ile Zeynep o maceralarınızdan habersizler; bunu kayınvalideniz ile geline de anlatıverdim. Onlarla hâl hatır sorup konuşurken sanki üç aydan beri görüşmemişler gibi olun.

Otabek bozarıp soluyakaldı:

— O kolay ya... — dedi.

— Zoru hangisi?

— Bu vakte kadar anlamadınız mı?

Hasanali Otabek'in yüzüne uzun uzun dikilip kaldı...

— Delikanlı değil misiniz, ey aferin.

— Delikanlılıkla yüreği durdurmak...

Hasanali de düşünüp kaldı. Gerçekten de Otabek'in şimdiki hâli nazikti. Hasanali birkaç kez baş kaşıyıp ve sakal avuçlayıp düşündü. Sonunda kendi kendine gülümsedi:

— Durun öyleyse, — dedi, — ben bir iş yapayım ki...

— Ne iş yapmak istiyorsunuz?

— Siz şimdi sormayın; ama bu dakikadan itibaren iradenizi bana teslim edin.

Otabek zorla güldü:

— Ne, sonunda? — diye yine sordu.

— Sormayın, — dedi Hasanali; — siz sakince abdestinizi alıp namazınızı kılıverin.

Hasanali bu sözü söyleyip misafirhaneden çıktı. Otabek Hasanali tarafından teskin edilmiş gibi kalkıp abdest aldı ve misafirhaneye girip namaza başladı... Aradan yarım saat kadar vakit geçmişti ki Hasanali içeriden çıkıp geldi. Otabek ise hâlâ rükûda, secdedeydi.

— Kılıp bitirmediniz mi? — diye sordu pencereden.

Otabek selam vermeden ona baktı. Bu hâle Hasanali'nin gülmesi sıkıştırıp gelse de kendini güçbela tuttu:

— Haydi, benimle yürüyün.

— Nereye yürüyeceğim?

— İçeriye.

— Yine mi?

Hasanali güldü:

— Şimdi girerseniz bir kez olur, — dedi. — Siz... şimdi orta dehlizden yavaşça benim odama girersiniz... Kadınlar namaz kılıp yatıyorlar; sizi hiç kimse görmez. Siz girdikten sonra ben kapıyı üstünüzden kapatırım da biraz sonra yanınıza gelinin yalnız kendisini sokarım... olur mu?

— Olur...

— Haydi, kalkın çabuk!

Otabek kalktı. Buluşmaya daha epey vakit var; bu yüzden onun yüreği sakin gibiydi. Orta dehlize girdiler. Önde giden Hasanali durdu ve odanın kapısını gösterip «geçin!» dedi. Otabek onun dediği gibi yapıp kendini odaya attı. Hasanali Otabek'i odaya soktuktan sonra gelip kapıyı yarı yarıya kapattı ve pencereyi öbür odadan bakınca insan görünmeyecek şekilde yan açtı. Bundan sonra o kendi kendine bir şeye gülümseyerek kadınların yanına gitti.

Otabek'in sokulduğu Hasanali'nin odası Oybodok Ana tarafından tertemiz toplanmış, orta hâlli kişilerin odası gibi eşya, döşemeyle süslenmişti. Duvarlar alçılanmış, tavanlar cilalanmış, ayak altı al çiçekli keçeyle döşenmiş ve yüklüğe yüklük örtüsü asılmıştı. Otabek pabuçlarını dehlize çıkardı da oda boyunca bir iki kez dolaştı ve soluyarak nefes aldı. O sırada yüklüğe asılan örtü kendiliğinden kımıldar gibi oldu. Bu kımıldamayı Otabek fark etmedi. O kımıldayan örtü birden açılıverip Otabek ürktü... Biri yüklükten ona bakıp gülümsüyordu. Otabek titriyordu... Biraz sonra ikisi de kendilerini bir hayli durdurdular da birbirlerine doğru yürüyüp geldiler ve sözsüzce kucaklaştılar... Otabek sünbül kokulu saçlardan ruh alıyor, Kumuş sanki onun bağrına sinip gitmişti. Bu hâl bir dakika kadar sürdükten sonra biraz ayrılmış hâlde odanın ayak tarafına yürüyüp gittiler ve diz dize oturdular... İkisi de konuşamıyor, yalnızca birbirlerine bakışıyorlardı. Birkaç dakikaya kadar bu hâlde kaldılar. Sonunda Kumuş'un gözüne gülüş karışık yaş geldi.

— Siz... kaçaksınız, — dedi.

— Siz...

— Ben mi?

— Siz kovalayıcısınız.

— Acayip yaparım, — dedi Kumuş ve avucuyla kocasının yüzüne usulca vuruverdi.

— Bu yana da...

— O yana Zeynep vursun.

— Zeynep'in... vurmaya hakkı yok.

Kumuş'un gözünde şimdiye kadar görülmemiş bir sevinç oynadı:

— Doğru mu söylüyorsunuz?

— Doğru söylüyorum!

— İşte öyleyse, — dedi Kumuş. Otabek'in öbür yanağını da okşar gibi yapıverdi. Yine gülümseşip birbirlerine bakakaldılar...

— Birinin gamında yanıp kocadım, — dedi Kumuş.

— Boş söylüyorsunuz... Beni söylerseniz doğru.

— Sizi mi? — dedi Kumuş. — Siz artık serpilip gürbüzleşmişsiniz!

— Doğru söylemediniz.

— Doğru söyledim.

— Ama siz...

— Ben mi?

— Sonra söylerim...

Kumuş sitem etti:

— Söyleyin şimdi, — dedi ve büyülü gözünü bir tuhaf hâle koydu. Otabek cevap yerine Kumuş'un yanağından öptü... Kumuş kendini kurtarıp yerinden kalktı.

— İyi kalın şimdi.

Otabek anlayamayıp ona baktı:

— Size ne oldu, nereye gidiyorsunuz?

— Margilan'a...

— Bugün geç oldu; yarın gidersiniz.

Kumuş gülüp Otabek'in yüzüne vurdu:

— Bizim tenhada görüştüğümüzü, — dedi, — annem ve Hasanali Baba'dan başka hiç kimse bilmiyor; bilhassa Zeynep'iniz bilirse iyi değil.

— Bilirse ne yapar?

— Hiçbir şey yapmaz... İyi değil ya, — dedi; — biraz sonra çıkıp annemle hâl hatır sorun; girmediğiniz için kayınvalideleriniz sevinişip ölüyorlar.

Kumuş bir kez daha gülüp baktıktan sonra odadan çıktı. Otabek artık tamamen kendini toparlamış; şimdiki yürek atışı yalnızca o melek tarafına can atmaktandı. Yalnız kalınca nedense sırıttı ve Hasanali'ye öncekinden de koyu bir sevgi hissetti. Bu dakikadan itibaren geçireceği mesut günleri hayal etmekten aciz ve Zeynep hakkında düşünüp bakmıyor, başka söz aklına da gelmiyordu. Aradan Kumuş'un odaya girip yerleşmesine yetecek zaman geçtikten sonra odadan çıktı ve umursamazca misafirlerin oturduğu odaya gitti. Onun gelişini kendi odasından gören Zeynep koşarak Otabek'in arkasından misafirlerin yanına girdi. Odadakiler Otabek'i görünce yerlerinden kalktılar; yalnız Özbek Ayım «hap» diye oturuyordu. Otabek Oftob Ayım ile görüştü... Oftob Ayım onu kucaklayıp yüzünden öptü ve gözüne yaş geldi... Sonra küçük kayınvalidesiyle, Zeynep'in ablası ve ötekilerle hâl hatır sorup çıktı ve gülümsemiş hâlde Kumuş'a «esen misiniz...» deyiverdi. Kumuş da «şükür» diye gülümsedi. Hâl hatır sorma bitince oturdular. Otabek annesinin yanına, Zeynep onun yanına oturdu. Kumuş Zeynep'in bu tavrına kızıp bir iki kez yan gözle ona göz attı.

Fatiha okunup güvey kayınvalideye özür diledi:

— Önce sizler gelene kadar dönerim diye sabah bir günah işledim. Ondan sonra misafirhaneden kımıldayamayıp ikinci ayıba kaldım...

Oftob Ayım:

— Evladımızın kusuru yok.

Özbek Ayım:

— Kımız sokup kayınvalidenin ağzını ıslatmasaydın tam belaya kalmıştın, yavrum.

Gülüştüler. Kerime Otin:

— Kumuşay ise sen kocamı sakladın diye Zeynep'in çenesini çıkardı.

Yine gülüş birbirine karıştı. Zeynep'in demincek işine Kumuş'un canının sıkıldığını söylemezsek, şimdi o da pek açılmış; gülüyor ve yan gözle Otabek'e göz ucu atıyor, Zeynep ise Kumuş'u takip ediyordu. Meclise biraz sessizlik girdikten sonra Otabek de kendi tarafından bir şaka dokumak isteyip Zeynep ile Kumuş'a bakıverdi:

— Ben bir işe şaşıyorum, — dedi.

— Neye? — diye sordu Mahira Ayım.

— Niye Zeynep şişman da Kumuş zayıf?!

Özbek Ayım cevap verdi:

— Bunun hikmetini benden sor, yavrum, — dedi; — Kumuş'un kendine benzer düşünceli görünüyor; Zeynep ise bana benzer neşeli.

Otabek'i kendisine benzettiği için Kumuş kayınvalidesinden razı oldu. Ama Zeynep kendisini Otabek'ten kenara ittiği için Özbek Ayım'a kızdı.

Özbek Ayım'ın bu fikrine Kerime Otin karşı çıktı:

— Yanıldınız, anne, — dedi; — buradaki farkı Yusuf ile Züleyha kıssalarını okuyan kişi bilir... Üç ay denen müddet az vakit değil; Kumuş Hanım'ın zayıflaması özlemindir!

Kerime Otin kaş yapayım derken göz çıkarmak üzereydi. Yani Otabek ile Kumuş'u Yusuf ile Züleyha'ya benzetip Zeynep ve akrabalarını ateş içine atmıştı.

— Özbek Ayım'ınki doğru, — dedi Mahira Ayım; — Zeynep neşeli, Kumuşnisa da benim gözüme düşünceliye benzer görünüyorlar...

— Doğru doğru, — dedi Hoşruy.

Kumuş ile Oftob Ayım aradan geçen sırrı anlayıp sessiz oturuyorlardı. Kumuş yan gözle Otabek'e rızasızca göz attı.

— Durun bakalım, — dedi Otabek; herkes ona baktı; — hiçbiriniz de bulamadınız.

— Bulamadıysak kendiniz söyleyin! — dedi Şerafet Terzi.

— Kendiniz bulamadıktan sonra ben söyleyip ne yapayım?

— Ben buldum, hah şeytan! — dedi Kerime Otin; — kırmızı gülün de kendine göre, ak gülün de kendine göre kokusu var, demek istiyor!

Herkes birden gülüşüp:

— Tıpkı tıpkı! — dediler.

Otabek gülüp yerinden kalktı ve «bulamadınız, bulamadınız» diyerek odadan çıktı. Kumuş ile Oftob Ayım'ın gönülleri bir olsa da bu keşiften sonra Zeynep ile Mahira Ayım epeyce hafiflediler. Bu gürültünün ardından misafirlere bol yağlı yemekler verildi.$kitap$, 513) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 51, $kitap$51. Kumuş'un Söz Oyunu$kitap$, $kitap$Akşama yakın misafirler dağıldılar. Misafirhanede Hacı, Kutidar, Hasanali ve Otabek kalmışlardı.

İçeride Özbek Ayım misafirleri uğurlayıp bitirip Kumuş ile annesinden hesap soruyordu.

— Ben sizlerden pek darılmıştım. Sizleri çürük paçavraya bağlayıp rafa atma derecesine gelmiştim. Gerçekten üç yıl olsun da bir kerecik kendi bildiğinizce gelmeyesiniz. Oğlum zavallı ay geçmeden bez dokuyucunun mekiği gibi gidip gelip dursa... Sonunda benim de kendime göre itibarım var. Taşkent'te kim olursan ol, Yusufbek Hacı denenin ev bark sahibiyim. Hudayar Han da bir gece gelip bize misafir oldular... Kuşbeginin ev halkı ise bir işi benim danışmam olmadan yapmazlar... Bu kadar itibar görmüş bir kişi gele gele gerçekten kendi dünüründen ve gelininden bu kadar itibarsızlık görsün... Şehirdeki büyükten küçüğe sabah akşam kulağımı beynimi yer ki, hey, Margilanlı geliniz geldiler mi, niye öyle bir geliniz varken Margilan'a bırakıp koydunuz? Ben ise hiç söz bulamadığımdan söylüyorum: — Gelinimin annesi hastaymış... Başka bir vakitte: — Gelinim zavallı mahzun... diyorum. Şimdi görüyorum ki tüfeğin kurşunu gibi, pembe gülün koyusu gibi gelinim varmış... Ben bu edepsize bir de kendi oturduğum odamı boşaltıp vermişim ha, — diyordu.

Özbek Ayım'ın şakacı deliliğinden Oftob Ayım ve Kumuş ona pek ısınmışlar; onun sözüne bazen gülüp bazen özür diliyorlardı. Şimdi odada Otabek olmadığı için mi, neden olursa olsun her nasılsa Zeynep kendi odasında oyalanıp yatıyor ve misafirleri Özbek Ayım'ın tek başına bırakmıştı.

Raflara şamlar yakılıp vakit yatsıya yaklaşınca odaya Otabek girdi. O girdikten sonra Oftob Ayım ile Özbek Ayım onların yanında oturmayı yakıştırmadılar da sırlaşmak için başka odaya çıkıp gittiler. Onların çıkıp gitmesini bekliyormuş gibi elinde bir çaydanlık çay taşıdığı hâlde Zeynep girdi ve Otabek'ten çay içip içmeyeceğini sordu. Otabek içmem diye cevap vermişti ki Kumuş araya girdi.

— Ben içerim; kendiniz de oturun.

Zeynep pek sıkıştırtmadı; oturup Kumuş'a çay koyup vermeye başladı. Kumuş onu söze sokup sordu:

— Benim bela kaza gibi yetişip gelmem için darılmışsınızdır?

Zeynep Otabek'e bakıverdi:

— Niye darılayım, — dedi; — siz gelmeseniz de kendileri giderlerdi...

— Gitmezlerdi! — dedi Kumuş; — benimle kavga edip gelmişlerdi...

Otabek Kumuş'a yan gözle gülerek baktı; Kumuş da gülerek cevap verdi.

— Bu kişi biriyle kavga eder mi? — dedi Zeynep; — iki yıldan beri bana bir ağız sert söz söylediklerini bilmiyorum...

— Doğru söylüyorsunuz, — dedi Kumuş; — bu kişi değil, ben kavga etmiştim... Bu kişide hiç günah yok ve küslüğümüze bir domuz sebep olmuştu.

— Kim belaymış o? — dedi Zeynep.

— Bizim şehrin en kötüsü, — dedi Kumuş ve Otabek'ten sordu, — siz duydunuz mu, yakında onu bir bey öldürmüş?

Otabek gülümsedi:

— Duydum...

— O beyin hakkına duyduğum günden beri dua edip geliyorum...

Zeynep sordu:

— Sizlerde ne düşmanlığı varmış?

Otabek «şimdi ne diyeceksin» der gibi Kumuş'a baktı. Kumuş ise umursamazca cevap verdi:

— O domuz evlenmek isteyip benim bir arkadaşıma görücü koyup dolaşıyordu... Ben ise arkadaşımı ona varmaktan caydırmıştım. Caydırmam o domuzun kulağına yetişip beni bu kişiye gammazlamış. Bu kişi ise niye birinin arasına girersin diye benden darıldılar...

«Bu kişi» Kumuş'un yalan uydurmasına güldü; Zeynep ise kocasını akladı:

— Kusur sizdeymiş, — dedi; — siz de niye birinin arasına giriyorsunuz?

— Kusurlukta kusur bende, — dedi Kumuş ve Otabek'e baktı. — Hakikate bakılırsa kusur bizim aramıza çöp olup düşen teyzemin kızı Zeynep'te, öyle değil mi? — diye sordu.

Otabek sıçrayıp Kumuş'a yüz çevirdi:

— Bu araya Zeynep'i niye getirip sokuyorsunuz şimdi?

Kumuş güldü ve eski hâlini bozmadı:

— Siz telaşlanmayın, bey, — dedi; — geçen gün teyzemlere gitmiştim; teyzem kızı Zeynep'ten şikâyet edip bütün sözü Hamid domuzun kulağına ulaştıranın kendi kızı Zeynep ahmağı olduğunu birer birer anlattı; bildiniz mi?

Otabek güçbela kahkaha atmaktan kendini tutup kaldı:

— Ne olursa olsun kusur sizde; niye başta kendiniz bu işe karıştınız, sonunda? — dedi.

Zeynep:

— Kendinizin karışması yanlış ya, — deyiverdi.

Kumuş ciddi bir tavır aldı:

— Sizin dediğiniz gibi Zeynep ahmakta da kusur yok; bana kalırsa bütün günah bey babam ile han anamda, — dedi. — Arzu hevesli yer aramadan kızlarını bir kişiye veriverselerdi elbette bu sevdalar yoktu... Gerçekten iki yıldan beri kaç zavallıyı tir tir gidip getirip uğraştırsınlar; Taşkent köyü ile Margilan'ın arası az yol mu, sonunda?

Otabek kahkaha atıverdi:

— Hâlâ kusuru kendi boynunuza almıyorsunuz; estağfurullah...

Zeynep Kumuş'tan:

— Bey babanız ile han ananız kim?

— Demin benim söylediğim arkadaşımın anne babası... Arzu heves arayıp zavallı kızlarını kocattılar.

— Niye siz hazır güveyden arkadaşınızı caydırdınız?

— Serveti olsa da kendisi deri gösteriş idi... İnsan servet için kocaya varacağına yere girsin...

— Elbette, — dedi Zeynep.

Otabek Kumuş'un söz oyununa şaşıyor ve hey şeytan der gibi ona bakıyordu.

Kumuş yine rahat edemedi:

— Bizim kavga etmemizde Kerim Sandıkçı'nın da dahli var, — dedi.

Otabek kasten sordu:

— Ne dahli olsun. Size kalırsa bütün şehir dahilmiş ha?

— Durun canım, — dedi Kumuş; — niye düşünmeden taşınmadan kapısına baş vurup gelen bir delikanlıyı kovup salıyor?

— Estağfurullah... onun kovulmasına da Hamid sebep olmuş. Hamid'in kötülüğüne ise siz sebep olmuşsunuz...

Zeynep bir şey sormak istemişti ki Kumuş ona yol vermedi.

— O da değil, bu da değil, — dedi; — hepsi Allah'ın takdiri.

Otabek:

— İşte şimdi doğru söylediniz.

Kumuş:

— İki arada kuyruk arayıp kulaktan da olan basık burunlu teyzenin hâli de Allah'ın takdiri!

Otabek güldü. Zeynep son sözleri anlayamamıştı; buna göre Kumuş'tan açıklamalar almak istiyordu. Kumuş ona açıklamalar uydurmak istemediğinden sözü kenara saptırıverdi:

— Kaç yaşına girdiniz, Zeynep abla?

— On dokuza galiba.

— Daha siz çocukmuşsunuz, — dedi Kumuş.

— Siz kaça girdiniz?

— Beni sormayın; ben artık kocadım...

Zeynep ona haset ederek baktı ve zorlanarak söyledi:

— Daha gence benziyorsunuz ya.

— Kaç yaşına girmiş sanıyorsunuz?

Zeynep Kumuş'un dolgunlaşıp yetişmemiş vücuduna ve toz değmemiş güzelliğine şaşıp kalıp düşüncesini söylemekten korktu. Zeynep'e kalırsa belki Kumuş kendisinden de genç çıkardı.

— Ben nereden bileyim...

— Yirmiye girdim.

— Benden bir yaş büyükmüşsünüz.

— Sizden elbette büyüğüm, — dedi Kumuş.

Kumuş'un «elbette büyüğüm» sözünü Otabek içinden onayladı; onun yalnız güzellikte değil, akılda ve başka şeyde de Zeynep'ten kaç kat yukarıda olduğunu düşündü. Araya birkaç dakikalık bir sözsüzlük girdi. Otabek yan gözle Kumuş'a bakış atıyor, Zeynep halının püskülünü burup bir şeyin hayalini sürüyor, Kumuş ise hiç kimseye bakmadan uyukluyor gibi oturuyordu. Kumuş'u bu hâlde görüp Otabek'in yüreği acıdı...

— Yolda yorulmuş görünüyorsunuz, Kumuş.

Zeynep halıdan gözünü aldı; Kumuş uyuklamaktan ürktü...

— Bilmem...

— Biz gidelim; siz rahatça uyuyun, — dedi Otabek.

— Olur... Yatsıyı da kılamayacağa benziyorum.

— Zararı yok, — dedi; — yalnız korkmaz mısınız... Yanınızda Zeynep yatsın mı?

— Zeynepnisa sizinle yatsın... Ben yalnızlığa alıştım...

— Annenizi çağırıp verelim öyleyse.

— Sağ olun.

— Yalnız yatıp kaldığınızı bilhassa annem duyarsa...

— Siz ile Zeynepnisa yalnız yatıp kaldığımı söylemezseniz hiç kimse bilmez... Yatak bu mu?

Zeynep nedense pek sevinip gitti. Bu yüzden olsa gerek, Kumuş'u yatak sermeye bırakmadan kendisi kuş tüyü döşeği alıp yere serdi. Kumuş uyuklar hâlde Zeynep'e teşekkür edip başköşedeki köşeye oturuverdi. Otabek beri köşeden durup onu eliyle tehdit ediyor ve gülümseyerek kaş çatıyordu. Kumuş uyuklar hâlde, süzülmüş hâlde sırıtarak cevap veriyordu...

Yatağını serip bitirince Zeynep hoşnut olup odadan çıkmak istemişti ki onu Kumuş durdurdu:

— Zeynepnisa, — dedi; Zeynep baktı; — bu kişiyi dışarı çıkıp yatmaya bırakmayın, olur mu?

— Niye?

— Niyesi şu ki babamın gönlüne bir şey gelir.

— Peki, — dedi Zeynep ve duydun mu der gibi kocasına baktıktan sonra odadan çıktı. Onun ardından Kumuş Otabek'e sertçe söyledi:

— Haydi, siz de odanıza!..

Zeynep tamamen inanmış hâlde kendi odasına varıp yetişti.

— Gerçekten söylüyorum; duyuyor musunuz?

Otabek kendini gaflete salıp Kumuş'un yanına gitti:

— Siz...

— Ben mi?

— Siz kurnazsınız...

— Ben kurnaz değilim, — dedi gülerek Kumuş; — ben daha kavgalı hâldeyim; barışmış değilim.

— Demin neler söylediniz; sır açılır mı diye canım boğazıma geldi.

— Niye sır açılsın? — dedi; — ben sizinle geçen işler hakkında konuşmak isteyip duruyordum — kendisi kasten girip geldi. Ben de sözümü durdurmadan kasten başka yolda söyleyip çıktım. Ne o, bir şey mi fark etti?

— Fark etmedi ya... Öyle olsa da ben pek korktum.

— Daha bu yüreğinizle üç kişiyi mi öldürdünüz; ben inanmıyorum, — dedi Kumuş ve Otabek'in hançer değen elinin çizgisine gözü düştü. — Bıçak kötü kesmiş... Serçe mi kestiniz? Haydi çıkın, ben yatacağım.

— Yatıverin.

— Sizin önünüzde mi soyunayım?

— Utanırsanız ben yüzümü çevirip durayım, — dedi ve yüzünü kenara çevirdi.

— Bakmayın öyleyse, — dedi Kumuş soyunurken; «olmadı daha, olmadı daha» sözünü beş altı kez tekrarladı ve yatağa girdikten sonra da «olmadı daha, olmadı daha» diye gülüyordu.

Otabek sonu gelmeyen «olmadı daha»dan bıkıp baktı:

— Aldatıcı.

— Bu aldatmalar — aldatma değil; siz daha bakıp durun, kaçak.

— Kesin korkmaz mısınız yalnız?

— Niye korkayım; iki yıl yalnız yatıp artık pek alıştım... Belki siz yalnızlıktan korkarsınız.

— İmanız...

— Bu ima değil, doğru sözüm, — dedi Kumuş; — ben bu hâlde yalnız da değilim...

— Bu ne demek sözünüz yine?

— Yani yol arkadaşım var, demem — benden korkmayın, demem...

Otabek yine anlamadı...

— Yol arkadaşınız...

— Yol arkadaşım mı? — dedi Kumuş; — yol arkadaşım birinin hayali, birinin fikri. Öyleyse bundan iyi refik var mı? Bazı zamanlarda bu yoldaş uykudan da tatlı.

Otabek «yol arkadaşı»nı anladı ve yatıp Kumuş'un yanağından öptü:

— Ama ben bu sözünüze inanmıyorum.

— Niye inanmıyorsunuz?

— Çünkü siz o... gece yol arkadaşsızdınız... Mışıl mışıl uyuyordunuz...

Kumuş Otabek'in omzuna elini attı:

— O vakitlerde yol arkadaşsız uyuduğum doğru, — dedi; — çünkü birinden büsbütün ümidim kesilmişti; yol arkadaşım bana her zaman yalnızca ümitsizlik veriyor, dehşetimi artırıyordu. Ama o günlerde uyku bana pek tatlı bir şey olmuştu; ben yalnız uykuda birini görüyor ve gündüzleri de uyku arıyordum. Şimdi ise yine yoldaşım hayal... Daha ne diyorsunuz?

— Hiçbir şey demiyorum... Ama siz iki yıl önceki Kumuş değilsiniz.

Kumuş yorgana büründü:

— Çıkın... uykum geldi.

Otabek güçbela yerinden kalktı... O uzaklaştıktan sonra Kumuş yavaşça yüzünden yorganı aldı ve uykulu gözleriyle Otabek'e gülümseyerek baktı. Otabek avludaki ayak sesini duyup raftaki şamlardan üçünü söndürmüştü ki pencereden Zeynep göründü: «Hâlâ burada mısınız; ben sizi dışarı çıktınız diye düşünmüşüm...» dedi. Otabek cevap vermeden kalan şamları söndürdü. Zeynep'in «hâlâ burada...» sözüyle Kumuş'un gözü uykudan açılıvermişti... Otabek kapıyı kapatıp çıktı.$kitap$, 658) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 52, $kitap$52. Kuma Kumadır$kitap$, $kitap$Kumuş kayınpederi ile kayınvalidesine üç dört gün içinde kendini gösteriverdi; tatlı ve akıllı muameleleriyle onları kendine hayran etti. Yusufbek Hacı «bu insan evladı değil — melek» diyor, arada Zeynep olmasa «melek» diye adlandırmaya da hazırdı. Özbek Ayım ise eski kin ve düşmanlıkları geri gelmez dünyasına gönderdi. Çevreden Margilanlı gelini görmek için gelen kadınlara muameleyi daha da yukarıdan yapmaya başladı. Kumuş'a hayranlıkla bakıp «geliniz acayip mi?» diyen her kadına «Benim gerçek gelinim Margilan'daymış ya!» diyordu. Bazen Özbek Ayım'ın kendisi de Kumuş'un güzelliğine ve muamelesine şaşmaya başlıyor, Hacı'yı tenhaca bir yerde yakalarsa «elhazer, oğlunuzdan — evlendiği karıya bakın» deyiveriyor; Hacı ise «senin bildiğin sihirci Hintli senin de başını döndürmüş...» diye sırıtınca Özbek Ayım «doğru, bu gelinin güzelliğinden başka bir de ayrı bir hasiyeti var gibi!» diye gülüyordu. Kumuş kendisini görmeye gelen kadınlardan fazla alkış alırsa (elbette açıkça değil), kadınlar gider gitmez hemen Özbek Ayım Oybodok'a üzerlik tütsüsü yaktırıp önce Kumuş'a, ondan sonra gönlü kalmasın diye Zeynep'e tüttürüyor; eğer Otabek görünüverirse onu da boş bırakmıyordu. Sahibini ağırlayan itine kemik atar kabilinden kızları sayesinde Kutidar ve Oftob Ayımlar da pek iyi izzet görüyorlardı. Kutidar geldiğinden beri bir saat bile evde boş kalmadan her gün Yusufbek Hacı'nın hayranlarından birinin evinde misafir ve Hacı'nın sohbetinden memnundu. Oftob Ayım'ı ise Özbek Ayım oturtmaya yer bulamıyor; dünür sözü yerine — kardeşim diye hitap ediyor, pilavı da onun görüşünü sormadan buyurmuyordu.

Gelişlerinin on beşinci gününe kadar şehrin kim kim kadınlarını kabul edip geçirdiler. Yani Oftob Ayım Taşkent'in yüzbaşı hanımından tutun da pençyüzbaşı, korbaşı ta orda hanımlarına kadar tanıştı ve onların her birinden beklenmedik derecede izzet, hürmet gördü. Bu hanımların her birinden «elbette bize misafir olmadan gitmezsiniz, abla» diye davetler de hesapsızdı. Özbek Ayım'ın uygun bulduğunca bu davetlerden yalnızca on kadarı kabul edilecek olup ilk kez Nurmuhammed Kuşbegi'nin karısı Sarabek Ayım'ın evine, yani ordaya gidilecekti.

On altıncı gün misafir ayağı seyrekleşince Özbek Ayım Sarabek Ayım'a kendilerinin gidişlerinden haber gönderdi ve Hasanali'ye arabayı koşmasını emretti. Orda hanımlarının yaşayışını görmediği için Kumuş'un da onlarla birlikte gidesi geldi ve sabah çay üstünde Zeynep'i dile getirip «Zeynep'iniz de gidiyor mu?» diye sorduğunda, Özbek Ayım: «Zeynep bir kez gitmekse gitti» diye cevap verdi.

— Ya ben?

— Sen de gitmiyorsun.

Kumuş'un hüzünlenip yaptığı susuştan sonra Özbek Ayım şöyle açıklama verip çıktı:

— Sen Taşkent'teki Yusufbek Hacı'nın gelinisin, yavrum! Çağrılmadığın yere gitmek için senin pabucun sokakta kalmış değil, — dedi.

Otabek bir yerlere at binip gitmişti. Yusufbek Hacı ile Kutidar Salihbek Ahund'un Kökeldaş'taki hücresine misafir olarak gitmişler. Yalnız bugün evde kalacaklar — Kumuş, Zeynep ve Oybodok'tu.

Özbek Ayım dehlize kadar uğurlayıp çıkan Kumuş ile Zeynep'e bakıp arabanın yanından güldü:

— İki kuma evi boş bulup yine saç saça yolmayın! Oybodok, sen kumalardan habersiz kalma!

Oftob Ayım arabaya binerken:

— Allah korusun, anne! Şükür, ikisinin de aklı başında! — dedi.

— Bunlar kuma değil — abla kardeş ya! — dedi atın dizgininden tutup Hasanali.

— Beni bırakıp gittiğinizin acısını Zeynep'ten almazsam kimden alayım, — dedi gülerek Kumuş ve kapının halkasıyla oynarken: — ha, saç saça yolalım mı? — diye Zeynep'ten sordu. Zeynep cevap vermedi.

Özbek Ayım Oybodok'a bazı talimatlar verdikten sonra gelinlerine:

— Öğlen sıcak yemeksiz kalmayın! — dedi. Araba kımıldadı.

Zeynep önce, Kumuş sonra içeri dönüp girdiler. Kumasının sözsüz sessiz kendi odasına girip gitmesine düşünüp biraz avlunun yüzünde durdu; sonra bu da kendi odasına döndü.

Günden güne Zeynep'in soğuyup kendisine yabancılaşıp gittiğini o iyi anlıyordu. Bugün ise şakayla söylediği söz cevapsız da bırakılıp bu hâl yine onun beynini karıştırdı. Gönlünde bir bulanıklıkla gidip pencerenin yanına oturdu. Zeynep'in hasedini kışkırtmamak için Otabek ile muamelede gösterdiği dikkatlerin zerre kadar fayda vermediğine şaşkın, şimdi hangi şekilde uyuşmayı düzeltme yollarını düşünüyordu. On beş gün içinde bu kadar keskinleşen Zeynep'in iç düşmanlığının bir ayda hangi derecelere varacağını düşünüyor ve uyuşma bu hâlde giderse bu evde uzun kalamayacağını anlıyordu. Ama bu evden çıkıp gitmeyi, bir iki ay Otabek'i Zeynep'in eline teslim edivermeyi yine uygun görmüyordu; yani Kumuş'ta da bir kıskançlık duygusu uyanmıştı... Fikri buraya gelince hangi günündeyse Otabek'in Zeynep'e başka türlü gülerek baktığı ve Zeynep'in o sıradaki ay gibi cazibeli dolgun yüzü görünür gibi oldu... Bu görüntüden sonra o sıçrayıp yerinden kalktı da raftaki aynayı aldı ve kendine baktı...

Malumdur ki insan aynaya baktığında ne kadar kusursuz olsa da kendini bir eksikliği aracılığıyla görür. Buna benzer bir bakışta Kumuş da kendi kendinden razı kalmadı. Ela gözler, uzun kıvırcık kirpikler, kunduz kaş ve kara benler ve öteki latifelikler kendisine beğenilir olmadılar... Kendini Zeynep'e bakınca sıska, genç, çocuksu gördü... Aynayı rafa koyup Zeynep'e gerçekten haset etmiş hâlde gelip demincek yerine oturdu. Epeyce düşünüp oturduktan sonra gönlüne «o beni severse yeter ya» sözü geldi... Kendi bu hükmüne razı olmadı; sanki kendisinin sevilmesi birkaç aylığa benziyor, Zeynep'in dolunay gibi yüzü bu sevilmeye bu beş on gün içinde son verecekmiş gibi görünüyordu. Bu görüntü arasında Zeynep'i yine kendi gözünden iyice geçirmeye ve onun güzellik gücünü denemeye karar verip yerinden kalktı...

Kumuş girdiğinde Zeynep pencerenin yanında takke dikip oturuyordu.

— Annemin dediği gibi, — dedi gülerek Kumuş, — sizinle saç saça yolmaya geldim.

Zeynep takkesini koyup yerinden kalktı:

— Ben de yanınıza çıkayım mı diye duruyordum...

Kumuş alayla güldü:

— Takke dikip oturuyorsunuz ya; benim yanıma mı çıkacaktınız; aferin size, — dedi.

Zeynep bir sebep gösteremeden tedirgin hâlde kaldı. Gerçekten de onun bu işi açıktan açığa çocukça gitmişti. Kumuş onu tedirgin hâlden çıkarmak için dikilen takkeyi yerden alıp bakar gibi yaptı.

— Dikişi iyi dikiyormuşsunuz; kime?

— Birine diye yapmadım; sonunda biri giyer... Oturun.

İki kuma karşı karşıya oturdular. Kumuş ona dikkatle dikkatle bakıyordu... Zeynep demincek tedirginlikten daha çıkıp bitmemiş, kızarıp yere bakmıştı.

Bir iki dakikayı sözsüz geçirdiler.

— Çıkmadığımı da gönlünüze almışsınız ya, — dedi sonunda Zeynep.

— Niye gönlüme alayım; ben küçük çocuk muyum, — dedi; — geleli on beş gün olmadan kendinizi kenara çekmeye başladınız... Ben sizinle abla kardeş oluruz diye düşünmüştüm...

— Daha ne olduk ki... Değersiz sözü de gönlünüze alıverirseniz...

— Bu değersiz söz mü? — dedi Kumuş; — evde hiç kimse olmadığını bile bile kendinizi kenara çekiyorsunuz... Bu da yüzünü görmeye takatim yok demeniz olur.

— Bırakın bakalım... Kendiniz her şeyi de gönlünüze alıverirmişsiniz... ben öyle değilim...

Başlangıçta öylesine şakaya benzer görünen bu kin söylemesi beklenmedik bir yerde bir renk alıp gitti. Kumuş on beş günden beri birikip gelen öfkesini bir seferde döküp saldı:

— Ben gönlüme alırsam değeceğini bilip alırım, — dedi.

— Yanınıza çıkmadığımın yüzünüzü görmemek için olduğunu siz nereden bildiniz; benim içime girip çıkmadınız ya, sonunda?

Zeynep de epeyce kızıştı. Kumuş ondan da aşıp düştü:

— Bilmek için içinize girip çıkmam şart değil... Bazı işleriniz içinizdekini bana açıkça söylüyor.

— Hangi işlerim?

— Sormayın...

— Bilmediysem bildiriverin, sonunda.

— Söylersem yine öfkeniz sıkıştırır...

— Doğru söz olursa öfkem hiç sıkıştırmaz...

Yakınlarda iş yapıp dolaşan Oybodok duymasın diye alçakça bir sesle:

— Sıkıştırmazsa söyleyeyim, — dedi Kumuş; — kocanız benim yanıma girerse niye işiniz olsun olmasın girip oturuverirsiniz de yalnız kaldığımda girmiyorsunuz?

— Böyle diyeceğinizi bekleyip duruyordum kendim de, — dedi Zeynep; — girmemi de gönlünüze aldıysanız artık bundan sonra girmemiş olayım.

— Hani, doğru söze öfkenizin sıkıştırmaması?

— Sonunda, kocanızla yalnız oturduğunuzda bundan sonra girmeyeyim diyorum ya.

— Eğriye almayın, Zeynep, — dedi Kumuş; — ben bu sözü yanımda kocam olduğunda girme diye söylemedim; belki demincek sözümün ispatı için söyledim...

Bu yerde ikisi de sustular. Oybodok pencereye gelmişti:

— Öğle yemeği vakti oldu mu; ne yemek yapsam acaba?

Kumuş Zeynep'e baktı:

— Ne yemek buyuralım?

— Sizden soruyor...

— Zeynepnisa'nın sevdiği yemeği yapın, — dedi Kumuş.

— Lağman yapayım mı? — diye Oybodok Zeynep'e baktı.

— Yemeğe iştahım yok; kendi bildiğiniz gibi yapıverin.

Oybodok gitti. Onun ardından Zeynep «tövbe» deyiverdi.

— Tövbe demeyin, Zeynep... Bu sözler bilhassa siz ile bana yakışmasa da sırf beni yalnız bırakıverdiğiniz için söyledim... ben sizin evinize bütün ömre gelmiş değilim... Topu topu üç dört gün kayınpeder, kayınvalidelerimi görüp gitmek için geldim. Bu kadarcık için birbirimizden uzaklaşıp somurtup dolaşmamız insana ağır gelirmiş.

Kumuş'un «üç dört gün...» sözüyle Zeynep aydınlanıp gitmiş gibi oldu:

— Vay öleyim, Kumuş abla, — dedi Zeynep gevşemiş bir ahenkle; — gerçekten de gönlünüze almışsınız diyorum. Gönlümde darı tanesi kadar kötülüğüm olsa yarına kadar ulaşmayayım.

«Gitme» sözünü duyup yemin etmeye başlayan Zeynep'e Kumuş içten güldü ve «şimdi ölsem de gitmem; sen bakıp dur!» diye tehdit etti.

Bundan sonra aradan söz kesilmiş gibi oldu. Kumuş dizini kucaklayıp bir şeyin hayalinde, Zeynep ise ipliğini uzun çekip takkesini dikiyordu. Epeyce bu hâlde iplik çektikten sonra Zeynep yavaşça karşısındaki gayriresmî düşmana düşmanca baktı. Uzun uzun bakıp durduktan sonra kendine de sezdirmeden soluyakaldı; yine üç dört iplik çekti...

— Siz bu kadar korkmasanız da olurdu...

Kumuş biraz cevapsız kaldı ve kayıp duvara yaslandı:

— Neden de korkmasam olurdu?

— Sonunda... kıskanmasanız da... diyorum ya...

— Ben kimi kıskanmışım?

— Bilirsiniz ya, kimi...

— Ayıp, Zeynep!

— Sizinki de ayıp!

Yine iki kuma saldırıya hazırlanmış horozlar gibi birbirlerinin üstüne kabardılar.

— Neyim ayıp? — diye sordu Kumuş.

— Ben kocamla otururken üstüme girme demeniz elbette ayıp.

— Önce ben bu sözü sizin demincek tavrınıza karşı söyledim. Eğer siz bunu gerçek saydıysanız ben de sizden gerçekten sorayım: siz kocanızla otururken ben üstünüze girdim mi?

Zeynep bu sorunun cevabına gelince biraz tutuldu. Çünkü Otabek Zeynep'in yanında olduğunda Kumuş'un girdiğini hatırlayamadı.

— Siz girseniz elbette göğsünüzden itmezdim, — dedi Zeynep. — Kendiniz kıskandığınız için beni de kendiniz gibi sanıp girmiyorsunuz.

— İnsanı boğuyorsunuz, Zeynep! Söze demircilik iyi değil!

— Söze demircilikten Allah korusun; atam babam demirci geçmiş değil.

— Kim size — baban demirci diyor?

— Sonunda sözünüzün sırası buna geliyor ya...

— Tövbe, — diye güldü Kumuş, — kıskanıyorsun diye bir söylüyorsunuz, kendin gibi sanıyorsun diye koparıp ekliyorsunuz, sen korkmasan da olur diye yine iğne sokuyorsunuz... İşte buna söze demircilik derler.

— Doğru ya sonunda, siz korkmasanız da...

— Söyleyin siz.

— Sonunda...

Zeynep kendi hatasını anlayıp konuşamadan mırıldandı. Kumuş ise bunu sezip Zeynep'i kendi ağzından itiraf ettirme yoluna düştü.

— Ben anladım, — dedi; — sen korkmasan da olur, kocan seni seviyor, demek istiyorsunuz.

Zeynep işini durdurup bozarmış hâlde Kumuş'a bakakaldı... Bu hatasını düzeltmek için aklına hiçbir söz gelmiyordu:

— Sonunda... bana benzer sizi de inandırmışlardır.

— Sizi neye inandırmışlar?

— Sonunda... Ben sensiz duramam diye size de söylemişlerdir...

— Hiç.

— Size söylemedilerse... bana yüz kez söylerler... O kişiyi size de öyledirler diye düşünmüşüm...

Kendisinin asla inanmadığı bu kadar yalan sözleri demincek şaşkınlık hâlinde ilham gibi dokuyuverdi. Onun bu şaşkın sözleri zafer kazanmak isteyen Kumuş'u şaşırttı; demincek ayna yanında doğan şüphesi gerçek çıkmış gibi oldu ve muhakeme özelliğini kaybetti. Zeynep doğru söylüyor diye düşündü; eğer onu sevmeseydi Taşkent'e gelmemi bekleyip oturur muydu?.. Zeynep bu yalanının sonucundan korkup ters düz işine yapıştı. Kumuş maddi hayatından ayrılmış bir canlı gibi gevşedi. Oybodok Ana tarafından iki kumanın arasına konan öğle yemeği bir süre soğuyup yattı. Zeynep'in korka korka «alın, abla»sından sonra iki taraf da tabaktan çimdikler gibi yaptılar da birer birer elleri sofranın kenarına sildiler...

Bundan bir saat kadar sonra Otabek dönüp Zeynep tarafından karşılandı. Üst kaftanını çıkarıp Zeynep'e verdikten sonra hangi odaya gireceği hakkında avlunun yüzünde biraz tereddüt edip kaldı. Çevresinde fırıl fırıl dönen Zeynep'in odasına giriverecek olsa Kumuş'u düşünüyor, Kumuş'un yanına girecek olsa Zeynep'i düşünüyordu. Kumuş odada görünmedi; buna göre «uyumuştur» diye düşünüp Zeynep ile girdi. Zeynep ayağı altı, eli yedi olmuş hâlde kocasını dört kat minder üstüne oturtup yanına üç kuş tüyü yastık yığdı. Kocasının mestini silmeye yardım edip yelpazelemek için izin istedi. Otabek özür dileyip bu kadar şefkatin manasından ürküverdi.

Atla gelmiş olsa da günün sıcaklığından bir kâse çaya muhtaçtı. Çay sözü ağzından çıkar çıkmaz Zeynep ocak başına koşup gitti. Onun ardından Kumuş'un odasına baktı. Kapı ve pencereler açık olsalar da odada kimse görünmedi.

Kumuş geldiğinden beri Otabek her gün kendini daha dar bir daireye girip gittiğini hissediyordu. Adımını sayarak basmak, bir gagalayıp sekiz yana bakmak gibi dikkatlere talimatsız alışıvermiş; bunun üstüne bir tür tedirginliği de yok değildi... Onun geçmiş günleri, yani Kumuş'a Margilan'da yaptığı muamele ve ilişkisi Zeynep'e karanlık; bu karanlıktan faydalanıp Zeynep ile muamelesi kendi istediği gibi. Ama şimdi o hâli devam ettirmek mümkün değildi. Kumuş'a gülerek bakarsa Zeynep'e de öyle yapmaya, ona nasıl muamele ederse buna da öyle yapmaya mecburdu. Fakat bunun birincisi yürekten, ikincisi... Birincisini tasvir edip göstermek niyetiyle biz bu yere kadar çok kâğıtları karalayıp geliyoruz, okuyucuyu da bıktırmadan ardımızdan sürüklüyor gibi oluyoruz; çünkü Otabek ve Kumuş aşklarında samimiyet, daha doğrusu şiir vardı. İkinci meselenin üstüne geçip tahlil etmek istersek Otabek'te mecburiyetten başka hiçbir şey bulamayız; bulsak da okuyucuya ilginç bir şey çıkmaz. Kahramanımızın şimdiki «mecburiyeti»nin sebeplerini muhterem okuyucular iyi hissetseler de yine biz bir derece kendi tarafımızdan onları sayıp gösteririz:

Din adalete buyurur ve anne babanın hürmetleri karşıda; mecburiyetin en güçlüsü hem de nazik olanı — bundan birkaç hafta önce Zeynep ilk kez yürek derdini gözyaşları içinde açıp verdi. Hepsinden de işte bu sonuncusu Otabek'i sıkıp ezmişti. Bu dert bilhassa Otabek'e üç yıldan beri tanıdık; o bu derdin acısını tatlısını üç yıl boyunca tadıp geliyor ve bu yüzden de demincek ağırlığı kendi üstüne almaya mecburdu...

Zeynep ona iki kâse çay içirdikten sonra sordu:

— Sizi geç dönersiniz diye pilav bırakmamıştık; soğukça olsa da biraz alıp koymuştum... yer misiniz?

Otabek acıkıp gelmişti; «olur, verin» dedi. Demincek sözle yenmeyen lağman Otabek'in önüne geldi. Üstündeki kıymasıyla tabağın bozulmadığını görüp Otabek sordu:

— Kendiniz yemediniz mi?

— Yedik. Kumuş abla da buradaydılar... Lağmanı pek sevmezlermiş galiba, iyi yemediler... O kişi yemeyince ben de yiyip oturmaya çekindim...

— Yemediyseniz siz de alışın, — dedi bey.

Zeynep kocasından çekinmeden katıldı.

Yemek arasında Otabek Zeynep'ten sorup Kumuş'un uyuyup yattığını öğrendi. Yemekten sonra Otabek de biraz uyumak için yattı. Gözü uykuya varınca yalnızca bunu bekleyip oturan Zeynep elinde yelpazesiyle yastığın yanına geldi. Kocası iyice uyuyup gidince yelpazelemeye başladı... Yelpazelerken Zeynep'in gözü Kumuş'un odasındaydı...

Zeynep kendi bu tesadüfi başarısını kumanın nazarından geçirmek ve demincek iddiasını bir derece fiilen de göstermek istiyordu.

Zeynep bu hâlde uzun süre kocasını yelpazeledi ve sonuçta malum gösteriyi âdet dışı bir başarı içinde kumanın nazarından geçirdi: bir iş için odadan çıkan Kumuş Otabek'in yastığının yanında elinde yelpaze tutan Zeynep'e göz ucu atıp geçti.

Bir saat kadar sonra Otabek uyandı. Zeynep de kuma yüreğini un eden yel değirmenini durdurmaya mecbur oldu.

Otabek odaya girdiğinde yastığın yüzünü düzensiz saç örgüleriyle sarıp Kumuş uyuyordu. Otabek birkaç dakika onun uykulu hâline bakakaldı ve ona rahatsızlık vermemek için yavaşça geri döndü. Oda kapısından çıkarken yine bir bakıverdi... Şimdi uykulu göz açılmıştı.

— Rahat uyuyun siz; ben gidiyorum.

Kumuş göz yumacağı yerde yastıktan başını kaldırdı ve yere düşen başörtüsünü sarıp oturdu. Onun gözü uykusuz kalan kişilerin gözü gibi kızarmıştı. Otabek dönüp girdi.

— Niye kımıldadınız, uyuyun, — dedi. Kumuş cevap vermedi; kaşları çatıktı. — Gözünüz kızarıp gitmiş; uyuyamadınız mı?

— Rahatsızım...

— Allah korusun, — dedi bey ve Kumuş'un yanına oturdu; — neresi ağrıyor?

— Bilmiyorum, — dedi. Gözü raftaki bir şeylerdeydi.

Otabek bu ters cevabı şaka sanıp güldü ve Kumuş'un alnına elini değdirdi:

— Niye bilmiyorsunuz?

— Elinizi çekin.

— Niye çekeyim?

— Benden sakınmak gerek...

— Sizden sakınmam...

Kumuş'un gözünde bir tür sinsi parıltı vardı:

— Ya Zeynep'ten? — diye sordu.

Otabek birden cevap veremeyip avlu tarafına bakıverdi:

— Bunu... benden de siz iyi bilirsiniz.

Otabek'in bakınarak cevap vermesi Zeynep'in demincek iddiasını gerçek çıkarmış gibi olup Kumuş pek kaftanını ters giydi ve yüzünü kenara çevirdi:

— Yaltaklanmayı bırakın.

Otabek bu hâli anlayamadan Kumuş'un gözüne sel gibi dolan yaş yine onu telaşlandırdı. Öyle olsa da gülümseyerek:

— Uykudan sol yanınızla kalkmışsınız, — dedi.

— Çünkü beni sağ yanımla kaldıracak kişim yok...

— Düşmanlık bunun için mi daha? — dedi bey ve gülüverdi.

Kumuş gözyaşını sildi:

— Evet, bunun için.

— Bunun içinse değmez...

Kumuş kabarıp gitti:

— İki yüzlülüğünüz ve dil altında dil sakladığınız da mı değmez?

— Anlamıyorum...

— Elbette anlamazsınız ve anlamayı da istemezsiniz.

O Kumuş'tan böyle ters sözleri ömründe ilk kez duyuyordu. Bir anda kaç türlü ihtimali düşünüp çıktı:

— Zeynep size bir şey mi dedi?

— Dedi; «Sensiz duramam» diye söylediğiniz sözleri de dedi.

Ona ne olursa olsun iki kuma arasından epey sözler geçtiği bir derece belli olup Zeynep'in yalan dolan sözlerle Kumuş'un yüreğine ateş yaktığını fark etti. Ama demincek yarı ciddi tavrını bozmadan sordu.

— Zeynep'in sözüne siz inandınız mı?

— İnanılmayacak söz mü?

— İyi, ben ona öyle söylemiş de olayım; ama öyle olsa da sizin üzülmeniz bana tuhaf geliyor. Bilhassa sizden bu söz...

Kumuş ses çıkarmadı. Otabek onun arka saçından tutup yavaşça yere bastırdı:

— Haydi söyleyin bakalım bana; aranızdan bir söz mü geçti? — diye sordu.

— Evet, geçti, — dedi Kumuş ve kenara bakıp gülümsedi.

— On beş gün olmadan?

— Benden başka kadın olsa Zeynep'inizle ilk günden küsüşürdü...

— Allah hayrınızı versin...

— İğnelemeyin.

— İğnelemezsem söyleyin.

Kumuş'un rekabet ateşi biraz sönmüştü; üç dört günlük kavgadan güzelce bir dert açıldı. Otabek derdi yarı ciddi dinleyip gitti. Zeynep'in son sözü ve son yelpazeleme faciaları da dert kalıbına birer birer girip çıktı. Dert bitince Otabek'in yüzündeki demincek yarı ciddilik gidip onun yerini düşüncelilik aldı. O bu hâlde epeyce sözsüz kaldı ve sonunda kendisinden sonuç bekleyip oturan Kumuş'a bakıp gülüverdi.

— Niye gülüyorsunuz?

— Çünkü ağlamaya değmez.

Kumuş'un kaşları çatıldı:

— Zeynep'inizin bu tavrına ben dayanamam.

— Dayanıp dayanmamayı şimdilik bir tarafa koyup duralım, — dedi Otabek; — ama her şeyden önce sizden soruyorum: bana güveniniz var mı?

— Var, hem yok, — dedi Kumuş ve gülümseyerek biraz düşündü; — Zeynep'in o gibi sözleri insanı şüpheye salarmış...

— Ama sizi şüpheden çıkaracak belgeleriniz elbette yok değildi.

Kumuş utanmış gibi yüzünü kenara çevirdi; Otabek sesini alçaltıp devam etti:

— Geçen gün sizden «Taşkent'te kalır mısınız, kalmaz mısınız?» diye sormam da yalnızca buna benzer sözlerle siz üzülmeyin diye söylenmişti. Eğer siz sıkılıyorsanız hâlâ da Taşkent'te kalmamanız bana uygun görünüyor. Çünkü ben sizin bunun gibi yersiz eziyet çekmenizi istemiyorum.

— Siz kovmazsanız ben Margilan'a gitmem.

Otabek güldü.

— Eğer siz buna benzer değersiz sözler için benim üstüme saldırıp durursanız elbette kovarım.

Kumuş bir tür sitemli bakışla:

— Size güvensem olur mu? — diye sordu.

— Yüreğinize sorun.

— Yüreğim... Yüreğim güvenme diyor.

— Öyleyse bu yürek sözü değil.

— Elbette yürek sözü.

— Yüreğinizin güvenme demesine bir sebebi vardır?

— Var.

— Varsa söyleyin.

— Yüreğim: kovulmaya kim layık, diye sizden soruyor... Siz kendi yüreğinizden alıp cevap verin.

Otabek maksadı anladı; birden cevap vermeye şaşırıp kaldı. Gerçekten de Kumuş en nazik yerden tutmuştu.

Kumuş Otabek'ten cevap bekleyip oturmadan yine dedi:

— Başkalarının yüreğini denemeye kudretim yetmese de benim yüreğim iki şeyi kendi içine sığdıramaz...

— Senin yüreğin iki şeyi kendi içine sığdırır, demek istiyorsunuz.

— Demek istemiyorum, — dedi Kumuş; — çünkü hiçbir zaman olacak söz değil...

Kumuş hâlâ yukarıda söylenen bir manayı ifade etmek istiyordu. Ama Otabek Kumuş'un birden değişip giden karakter kesinliğine ve bir günde bu kadar mesafeyi geçen keskinliğine pek şaşkın; karşısındakinin suretinde değil, siretinde tuhaf bir değişiklik görüyordu.

— Maksadınızı iyi anlıyorum, — dedi sonunda; — her yönden bakılınca da siz bu konuda haklısınız. Ama o vakte kadar... belki bunu kendiniz hissedersiniz diye düşünüyorum...

Kumuş ses çıkarmadan bıraktı. Belki o son mesele hakkında kocasının fikrini öğrenivermek istiyordu...$kitap$, 1242) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 53, $kitap$53. Esen Olursak Görüşürüz$kitap$, $kitap$Taşkent'e gelişin yirminci gününden Kutidar Margilan'a dönme fikrine düştü. Hacı ve Otabekler birkaç hafta daha kalmaya sıkıştırsalar da olmayıp özür diledi: «Ev yalnız, yalnızca Toybeke ile Ayşe Nine; hâlleri ne geçti, ne koydu belli değil. Öte yandan kendi ticaret işlerim de yarım yamalak; bu kadar misafir olduk. Öyleyse yaptığınız izzet ve ikramlarınız için sağ olun» dedi. Hacı'nın: «Şimdi gelin kızı göndermeyiz ya» diye gülmesine — «Benim evladım değil — sizin; ora da bura da kendi evi; zatıâliniz neyi uygun görürlerse bana da makulü o» dedi. Hacı bir hayli söz dolaştırıp «Ortadan o sözler geçmemiş olsaydı elbette burada alıkoymaz, zira sizin bağrınızı boş bırakmak insaftan olmazdı. Eğer size ağır gelmezse yurttaki dedikodu yatışana kadar bir yıl kadar Taşkent'te dursun, sonra Margilan'a gitsin derdim» dedi. Kutidar'a da bu düşünce pek uygun gelip «bu düşünceleri ölçüsüzce doğru; elbette burada bir yıl kadar durması gerekli ve elzem!» diye cevap verdi.

Kumuş'un Taşkent'te kalmasına babası böyle uysalca baktı; bu konuda Oftob Ayım'ın fikri ve rızasıyla hesaplaşmak değil, hatta onu gönlüne de getirip bakmadı. Hâlbuki Margilan'dan çıkarken Oftob Ayım'ın «Kumuş'u Taşkent'te bırakmayacaksınız!» diye koyduğu ilk şarta tekrar tekrar imza atan bu Kutidar'dı. Sözü uzatmaya gerek yok: erkeklerimizin Oftob Ayımlara bakışı her zaman bundan başka değil.

Dönüş haberi Oftob Ayım'ın kulağına yetişince onun ilk görüşmesi kızıyla oldu. Çünkü kocasına bakınca da daha çok iradenin kızında olduğunu iyi biliyordu.

Bu haberi Hasanali'den duyar duymaz dosdoğru Kumuş'un yanına girdi:

— Kumuş, — dedi gülümseyerek, — dönüyormuşuz; baban söyledi.

Kumuş elinde bir şey dikip oturuyordu. Gözünü işten almadı:

— Dönerseniz, hoşça kalın.

Zavallı ana kızının bu umursamaz sözünden gevşeyip gitti ve ne şekilde oturduğunu bilmedi:

— Ne diyorsun?

Kumuş sırıtıp annesine bakıverdi; yine işini dikip durdu:

— Giderseniz hoşça kalın.

— Ya sen?

— Ben kalıyorum.

Oftob Ayım anlayamadan kızına bir süre dikilip durdu. Kumuş ona bakmadan iğne batırıyordu.

— Şakanı bırak.

— Şakam değil — gerçeğim.

— Ayıp değil mi?

Kumuş güldü:

— Niye ayıp olsun?

— Bırak bakalım!

— Kalırsam kendi kocamın evinde, — dedi Kumuş; — yabancı değil ki ayıp olsun...

Oftob Ayım ateş içinde kalmış gibi kıvrandı:

— Biri kal demese de kalıverecek misin?

Kumuş işini yanına koyup şimdi annesine baktı:

— Önce burada kalmama sizden başka hiç kimse karşı değil. Zeynep sizin yanınıza geçse de fakat onun isteğinin bana önemi yok.

— Aklın başında mı, çocuk?

— Başımda, — dedi gülerek; — ben sizin kızınız Kumuş... Şimdi Taşkent'te kendi kocamın evinde oturuyorum...

— Kocam diye doğuran anandan mı vazgeçiyorsun, yüzsüz?

— Hayır, vazgeçmiyorum; yalnızca bir süre özleyip dolaşırım.

Oftob Ayım kızının bu sözünü duyup ağlayıverdi:

— Ananın o özleme takati yok, — dedi; — ben seni kumalı eve emanet edemem...

— Kumam bir tane ise dostlarım sekiz tane.

Oftob Ayım gözyaşını sildi:

— Kumayla şaka oynama, kızım.

Kumuş sanki Zeynep'in üstüne saldırı yapacakmış gibi kabardı:

— O kuma olunca ben kuma değil miyim?

— Bin yapsan da, — dedi annesi, — sen gerçek kuma olamazsın.

— Niye?

— Çünkü kocan senin tarafında; gerçek kumalık ve gerçek düşmanlık Zeynep tarafında.

Kumuş gülümseyerek annesinin kulağına fısıldadı:

— Bu konuda içiniz rahat olsun.

— Ne için içim rahat olsun?

— Eğer Zeynep bana kumalık edip durursa güveyiniz onun cevabını vermek istiyor... Bu yüzden de benim burada kalmam makul.

— Cevabını verirse geri gelmek kaçmaz...

— Ben gidersem, — dedi Kumuş, — hiçbir zaman Zeynep'e cevap vermez.

— Niye vermez?

— Çünkü dünür hanımınız gelinsiz kalırım diye araya girer; ama ben burada olursam elbette diline sopa gelir.

Oftob Ayım hâlâ inadını bırakmadı; kızına yalvarıp baktı:

— Genç canın var, kızım, — dedi; — birine kötülük dileme; benimle birlikte git; ne yaparlarsa kendi kendilerine yapsınlar... Zeynep de ümitle bir yastığa baş koymuş.

— Siz anlamıyorsunuz, — dedi Kumuş ve kapıdan ayak sesini sezip sözü burada durdurdu. Özbek Ayım söylenerek girdi:

— Niye bu kadar acele; düşman mı kovaladı; hiç değilse bir ay olsun... Margilan denen yurttan at atlayıp deve bağlayıp gel de bir ay bile durmadan git, ha! — Oftob Ayım ile Kumuş onun hürmetine yerlerinden kalktılar. Özbek Ayım otururken sordu.

— Demin duydunuz mu?

— Duyduk, — dedi Oftob Ayım; — biz de onun kavgasındaydık.

— Sonunda bu da söz mü; tıpkı birilerine benzer.

Oftob Ayım özür diledi:

— Evimiz yalnız; bu kadar sizleri eziyet çektirdik... Yabancı birinin evinde de yirmi gün duralım bakalım... Tıpkı kendi evimiz gibi ferahlayıp yeşerdik; şerefleriniz gölgesinde çok kişilerle tanıştık; izzet ikramlarınızın tarifinden aciziz... Artık sıra sizlerin de bizim şehirlere gelmenize geldi.

— Boş söz, — dedi Özbek Ayım; — daha dünürlerimizi istediğimiz gibi ağırlayamadık; bu hâlde göndersek bizim şanımıza iyi değil... Ben dünürümün yanına çıkıyorum; bize namus getirmek istiyorsa yarın gidiversin.

Oftob Ayım tekrar özür diledi:

— Bizi utandırmak istiyorsanız olur, çıkın; eğer sevincimize bakarsanız bırakın. Kumuş'unuz da; bu kadar durduğumuz yeter; artık Zeynep'i alıp hanımın kendileri bize gelsinler, diyor...

Gidiş arasına Kumuş da getirilip sıkıştırılınca Özbek Ayım'ın demincek insanlıkları sonraki sıraya kaldı.

— Demek Kumuş da gitmek istiyor mu?

Kumuş gülümseyerek annesine baktı. Oftob Ayım özür diledi:

— Şükür, sizin yanınızda Zeynepnisa var. Benim ise kanadım kuyruğum bu Kumuş. Bilhassa Kumuş'unuza izin vermezseniz olmaz, anne.

Özbek Ayım Kumuş'a kaşlarını çattı:

— Hayır hayır, Oftobbanu, — dedi; — sizlere izin versem de Kumuş'a yok.

— Bu seferlik izin verirsiniz; ben sizden istiyorum.

— Sözünüz yerde kalır, Oftob bacı; biraz düşünce de gerekli, — dedi ve Kumuş'a yüzünü çevirdi; — ayıp değil mi, gelin? Dün geldin sürünüp, bugün git dönüp.

— Bende irade yok, anneciğim, — dedi Kumuş; — sizler neyi uygun görürseniz bana fark etmez.

Özbek Ayım başıyla geline rıza bildirip «aferin» deyiverdi. Oftob Ayım kızına biraz kızgınca yan gözle baktı:

— Elbette Kumuş ne de desin? — dedi; — Kumuş'un da demincek gibi kalamaması yalnızca beni gözü kıymadığı için... yoksa elbette gitmezdi.

Özbek Ayım bir sözden dönmeden: «Gitmek ayıp; Otabek üç yıl gidip geldiyse kızınız bir yılcık Taşkent'te dursa ne olmuş...» gibi sözleri değişmeden bir makamda söyleyip durduktan sonra Oftob Ayım başka yol tutmak isteyip Kumuş'u odadan çıkıp durmaya buyurdu. Kumuş çıkınca:

— Kızını bana bırakmaya kıymıyor demeyin, anne, — deyiverdi; — burada başka düşünceler de yok değil...

— Söyleyin.

— Söylersem şu ki, — dedi zavallı ana, — Kumuş'unuzun huyu suyu kendime malum: nazlı büyümüş, dili çabuk, kumalığa dayanacak hâli yok; her gün Zeynep'inizle dırdır edip sizi zorlar mı diye düşünüyorum... Bir gün geldiğinde annesi kahrolası bir ağız söylememişti diye benden incinir misiniz diye düşünüyorum... Dana buzağının sureti doğuranına damga dedikleri gibi elbette bana aydın... küsen derseniz de bu, içi kara derseniz de bu...

Bunca dokumadan Özbek Ayım'ın yüzünde hiçbir değişiklik sezilmedi:

— Elbette öyle şey herkeste de olur, — dedi; — şükür, ben ile Hacı babanız sağ oldukça öyle sözlere yol vermeyiz. Zeynep ise Allah'ın yarattığı mahluk; kavga ve küslük denen şeyi bilmez.

— Zeynep'inizin huyu elbette size malummuş; ama ben Kumuş'u size iyi diye söyleyemem.

— Kendi evladını kötüleyeni, — dedi gülerek Özbek Ayım, — ben kendi ömrümde ilk kez gördüm... Bundan ise evladımı sana emanet etmem, deyin.

— Niye emanet etmeyeyim; yalnızca kazanımdakini size koyup verdim...

— Ne olursa olsun Kumuş'a izin yok.

— Peki kalsın, — dedi Oftob Ayım; canı yanıp sinirlenmişti; — Kumuş'tan her ne kötülük görürseniz benden sitem etmeyin.

— Kızınıza kötülüğü kendiniz öğretip gitmezseniz sizden sitemim yok.

İki dünür avlunun yüzüne indiklerinde Kumuş avlu boyunca dolaşıp duruyordu. Onlar dosdoğru Zeynep'in odasına girdiler. Zeynep onları karşılayıp oturttu ve acıma ahengiyle Oftob Ayım'a dedi:

— Dönüyormuşsunuz diye duydum. Bir ay bile durmazmışsınız ya.

— Epey durduk, kurban olayım, Zeynep bacı, — dedi Oftob Ayım; — artık sıra sizlerin gelmenize kaldı.

Üçüncü sözü Özbek Ayım aldı:

— Bu kadar söyledim — olmadı; düşman mı kovalıyor bilmiyorum. Ak annene kalırsa Kumuş ablanı da birlikte götürmek istiyor.

Zeynep bir tuhaf hâle düştü. Zorlanır gibi:

— Onlar niye gitsinler! — dedi.

Oftob Ayım dünürüne bakıverdi:

— Gitmese olmaz, Zeynep bacı. Bir yandan sizin aklınız yerinde; benim Kumuş ablanızdan başka hiç kimsem yok; kalırsa olsun ya, fakat beni Kumuş'suz öldü deyin. Buna gelince kayınvalideniz biraz anlamadan duruyorlar.

Zeynep yan gözle kayınvalidesine göz attı. Özbek Ayım hâlâ direnip yatan dünürüne karşı kızıştı:

— Bırakın bakalım, — dedi; — beş altı gün kızsız duran kişiye bir şey mi olmuş?!

— Siz anlamıyorsunuz anne... daha bir de babası bilir.

— Ben sana söyleyeyim, Zeynep, — dedi Özbek Ayım ve şimdi dünürünün sözüne kulak vermez oldu; — ak annenin bütün düşüncesi senden gibi. Zeynep sıkılmaz mı acaba, iki araya soğukluk girmez mi acaba diye korkuyor. Ben: Zeynep sizin düşündüğünüz gelinlerden değil; aslı esası olan, asilzade; Kumuş'u ağırlamasa da bizi ağırlar, — desem de kabul etmiyor...

— Beni Allah mı çarptı, — dedi Zeynep.

Oftob Ayım dünürünün son sözünden epeyce sıkıldı. Sanki kendisi Kumuş'u bırakmaya taraftar olsa da yalnızca Zeynep'in kumalık etmesinden korkup duruyormuş gibi gösterilmişti.

— Yanılıyorsunuz, anne.

— Yanılsam da yanılmasam da Kumuş bu evden kımıldamaz.

Oftob Ayım boğulup faydasız çekişip oturmayı terk etti. Şimdi bu konuda kocasına başvurmak istiyordu...

Margilan'a kadar arabayı Hasanali sürecek oldu. Çünkü Margilan'dan arabaya binip gelen kiralanmış biri olup Taşkent'e gelişin ertesi günü hesabını almıştı. Dünürlerin dönüşü gerçeğe dönünce yol hazırlığı başladı. Özbek Ayım pişi kızartmak, kavut dövdürmek, çörek pişirtmekle meşgul oldu. Oftob Ayım kocasından da elini yıkayıp koltuğuna vurmuştu. «Hacı efendi bir yıl kadar dursun dedi. Şimdi bir yılı kendimize göre görmezsek olmaz. İki ayağımızı bir çizmeye sokmamız ayıba benziyor» demesi ve söze kulak da vermeden — «misafirhanede Hacı var; seninle dehlizde ezilip oturamam, namus!» diye dönüp gitmesi zavallıyı pek şaşırttı. Sonunda Otabek'e de başvurup baktı. Ondan da asıl maksadını hâsıl edemeyip yalnızca onlarınkinden daha yerinde bir özür duydu. Otabek kayınvalidesinin fikrine kısmen katılıp «Ne olursa olsun beş on gün ağırlığı benim için kendi üstünüze alırsınız. Eğer ben sizin talebinizi uygun bulacak olursam bilhassa kızınızın gönlüne şüphe gelir... Size söylenecek bir şeyi yok; bu konuya benim karışmam iyi olmaz. Kuma düşmanlığı hakkındaki fikirleriniz doğru; ama iş o derecelere varmaz diye düşünüyorum... Pek olmazsa Kumuş'un kendisini yanınıza gönderirim; içiniz rahat olsun!» dedi.

Oftob Ayım bu şekilde her taraftan ümitsizleşip sersemleyip kaldı. Kumuş'u gördükçe bir tuhaf yüreği acıyor, ayrılık günlerini hiç hayal edemiyordu. Kumuş ise annesinin şimdiki hâline acımış gibi ona yaklaşmadan kenardan dolaşıyor ve öte yandan Zeynep'in bir buçuk karış sarkıp giden kaşına dudağına alayla bakıyordu.

Yol hazırlıkları bitip Özbek Ayım'ın Ayşe kocakarıya diye diktirdiği hediyelik giysiler de bitti. Bugün misafirlerin en son geceleriydi. Özbek Ayım gece yarılarına kadar dünür hanımıyla konuşup oturdu.

Sonra Oftob Ayım ile Kumuş'u yalnız bırakıp kendi odasına yatmaya çıktı. Ana kız bu geceyi birlikte geçirmek istiyorlardı. Oftob Ayım dünürünün ardından kızına sitem etti.

— Ananı ayrılık ateşinde yakmaktan utanmadın, kızım.

— Niye yanacakmışsınız...

— Niye yanmayayım sonunda; dünyaya gelip senden başka avuntum yoksa... Eğer elimden gelse acıyıp yanıp duran yüreğimi sana açıp gösterirdim... Keşke bir şehircikte olsaydın.

Kumuş annesinin yüreğindeki ateşi şimdi denemeden de hissetmişti; çünkü yirmi yıl kendi kucağında büyüten anadan ayrılmak onun kendisine de ağır gelmeye başlamıştı.

— Beş altı ay... hiçbir şey olmaz, anne. Esen olursak yine görüşürüz.

Oftob Ayım gözyaşını şır şır döküverdi. Kendini ne kadar sıkı tutmuş olan Kumuş da sırrını gizleyemedi... Ana kız bir süre ağlama içinde boğuldular.

— Kalmaya kaldın, — dedi sonunda ana; — ama kayınpeder ve kayınvalidene hizmet et, iyiliği elinden bırakma; bilhassa kumana kötülük dileme; iyilik midir, kötülük müdür, her ne ise kendileri yapsınlar; sakın sen karışma.

— Benim ne işim var...

— Elbette işin olmaz... Öyle olsa da ben dünkü sözünden ürkmüştüm. Kumanın görünüşü zavallıya benzese de, ama kendisi sinsiymiş... Böyle insandan elbette sakınmak gerek. Eğer aranıza soğukluk düşecek olursa sen inatlaşıp dolaşma; en iyisi kayınpederine özrünü söyleyip bu evden gitme yolunu ara. Ben bu konuda kocanla da konuşup koydum, olur mu?

— Olur.

— Allah'a şükür, elinde yazın var; ölünün üstüne çıkıp tekmeler gibi haber vermeden bırakma. Her on beş günde bir mektup yazıp kocana ver.

— Elbette; siz de unutmayın.

Biraz sessiz kaldılar... Oftob Ayım soluyup ağır nefes aldı ve hüzünle Kumuş'a baktı. Kumuş yersizce annesine bakıp sırıttı. Bu yersiz işten Oftob Ayım öfkelendi:

— Benim hâlim sana gülünç mü, kızım?

— Hayır, — diye yine gülümsedi Kumuş; — bir iki günden beri sizin söylediğiniz...

— Ne benim söylediğim?

— Sonunda... — diye kızardı Kumuş, — gönlüm bulanırdı, diye söylerdiniz ya...

Oftob Ayım'ın da yüzünde bir gülümseme göründü:

— Doğru mu?

— Bilmiyorum... — dedi, yere bakıp kızardı; — geçen günden beri gönlüm bulanır gibi oluyor... Bilhassa pilav kokusundan gönlüm gidiyor... Ekşi şeyler yiyesim geliyor...

— Mübarek olsun, — dedi Oftob Ayım; güldü. Kumuş ürperip kendi kendine bir şeyler söylendi. Oftob Ayım eğilip Kumuş'un kulağına fısıldadı: — bu sırrı kocandan başka hiç kimseye bildirme; kayınvalidenin de dili hafif; bilhassa kuman sezmesin.

Kumuş tamam işareti verdi. Ana kız bir yatak serip yattılar. Uzun süre Oftob Ayım'ın fısıltısı torun hakkında olup kaldı. Gözüne uyku gelmeden «bunu da görecek gün olur mu acaba?» demişti.

Seher vakti kalkıp çay içtiler. Sabah namazını kılıp araba koşuldu. Arabaya çıkacak ufak tefek taşınıp bitti. Atın dizgininde Hasanali, arabanın yanında Kutidar ve Hacı konuşup duruyorlardı. Otabek arabanın arkasına merdivencik çıkarıp koydu. Kadınlar hepsi dehlize toplanıp Oftob Ayım uğurlayan kadınlarla birer birer görüşüp çıktı. En son Kumuş'u bağrına basıp ağlayıverdi. Kumuş da kendini tutup duramadı. Ötekiler de ağlamaktan nasipsiz kalmadılar.

— Allah'a emanet ettim, Kumuş; kazam yetip göremeden ölürsem benden razı ol!

— Siz de, anne!..

Kutidar da sokaktan dehlize girip kızının alnından öptü:

— Görüşene kadar, kızım.

— Hoşça kalın, babacığım.

Dehlize Yusufbek Hacı yüzlenip toplu duaya el kaldırıldı. Duadan sonra Otabek doru rahvanı çıkarıp Kutidar'a tuttu. Oftob Ayım bir kez daha kızıyla kucaklaşınca Otabek'in yardımıyla ağlar hâlde merdivencikten arabaya bindi ve gölgelik aracılığıyla öne geçti. Kutidar Yusufbek Hacı ile selamlaşıp kucaklaştıktan sonra Otabek'in koltuklamasıyla ata bindi. Otabek de arabaya, Oftob Ayım'ın yanına çıkıp oturunca toplu «Allahu ekber!»den sonra Hasanali atı yola saldı.

Kumuş kapının yanına çıkmıştı:

— Hoşça kalın, anneciğim! Benim için ninemi kucaklayıverin. Arkadaşlarıma selam söyleyin!

— Allah'a emanet ettim, Kumuş; iyi kalın, dünür!

— İyi gidin, Oftob bacı!

— İyi kalın, Zeynep bacı!

— İyi gidin, ak anne!

Araba sokaktan dönene kadar «iyi kalın, iyi gidin, selam söyleyin» sözleri tekrarlanıp durdu. Araba büyük sokaktan dönüp gözden kaybolunca en son kalıp ağlar hâlde Kumuş içeri girdi. Otabek birkaç konağa kadar misafirleri uğurlayıp gidip sonra dönmek istiyordu.$kitap$, 928) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 54, $kitap$54. Hoşruybibi ve Zeynep$kitap$, $kitap$Hoşruybibi Zeynep'in ablasıdır. Mahirabanu'dan iki oğul ve iki kız dünyaya gelip ilki Azimbek, ondan sonraki Hoşruy (küçüklüğünde Hoşruy yerine Hoşra derlerdi), üçüncüsü Kerimbek ve dördüncüsü bizim Zeynep'ti. Zeynep ablası Hoşruy'dan yedi yaş kadar küçüktü. Gerçi bu iki abla kardeş bir karından didişerek düşmüş olsalar da, seciye — karakterde tanınmayacak derecede birbirlerinden farklıydılar. Yalnız seciyede değil, suret ve sima yönünden de büyük farklılıkları vardı.

Hoşruy uzun boylu, kuruca ve sarı tenliydi. Zeynep kısa boylu, etli ve ak tenliydi. Hoşruy'un hareketi hafif ve dili çabuktu. Zeynep ağır ve on söze güçbela bir cevap verirdi. Hoşruy'un gözü oynar, her saniyede on yana bakınırdı. Kardeşi ise biriyle yüz yüze gelip konuştuğunda bile gözünü her zaman bir noktadan ayırmazdı. Hoşruy'a çocukluğunda ev halkı ve konu komşu «şiddetli» diye ad vermişler; çünkü o kim olursa olsun, dediğini yaptırmadan bırakmaz; eğer bir iş onun dileğine ters giderse gürültüyü patırtıyı tıpkı başına giyiverirdi. Bu yüzden Hoşruy'un görüşünü bilmeden kazan asılmaz, ona hoş gelmeyen söze ağız açılmaz, o bulunan yerde adım da sayılarak basılırdı.

Zeynep ablasının aksine kendi yakınlarından «sinsi» diye ad almış; annesi ise öfkesi çıktığında «somurtkan ölesice» diye ona beddua ederdi. Bilhassa aşağıda anacağımız hâl bu iki abla kardeşin karakterindeki farkları açıp göstermek için yeter:

Mahira Ayım her bayramdan bir ay kadar önce kocasına söyleyip çocuklarına giyimlik aldırırdı. Aldırdığı giyimlik Hoşruy'a hoş gelmezse hemen yaramadığını söyleyip değiştirip vermeye babasını mecbur eder ve gönlündekini elde edip rahatlardı. Ama Zeynep ise kendisine gelen giyimliğe karşı başta bir şey demez; giyimlik biçilip dikilip de arife günleri gelip yetişince kabarıp hiç kimseyle konuşmaz olurdu. Mahira Ayım kızının bir işten hoşnutsuzluğunu fark edip «Somurtkan, sinsi ölesice, yine ne cin çarptı seni?» diye sorduğunda, Zeynep kaşını dudağını sarkıtıp bir ağız da cevap vermezdi. Sonunda yarın bayram dediği gün Zeynep'in kabarması ağlamayla değişir ve ağlama arasında maksat açılsa da çoğunlukla sonuçsuz kalırdı. Bir yere misafirliğe gidecek olsalar Hoşruy herkesten önce ilan ederdi: «Ben de gideceğim!» Elbette onu bırakıp gitmek için şimdi hiç kimsede had yok. Başka bir vakitte: «Ben gitmeyeceğim!» Bu takdirde onu bir adım kımıldatın bakalım! Ama Zeynep annesi ile yengesi Hanife bir yere hazırlanacak olsalar «gideceğim, gitmeyeceğim» demez; onlar da ağlamayan çocuğa süt verilmez kabilinden ses çıkarmadan misafirliğe giderlerdi. Akşam dönüp gelseler bir köşede Zeynep ağlayıp oturuyor:

— Niye ağlıyorsun?

— Niye beni birlikte götürmediniz...

Zeynep'in bu huyu erginliğe erişip kocaya vardıktan sonra da değişmedi.

Otabek'in Zeynep'e olan ilişkisini okuyucuya elbette söylemeye gerek yok. Kocası ona aylarca, yıllarca bakmaz olduğunda bile o ıh diye ses çıkarmadı.

Otabek'in bu hâline karşı çıkan ve Zeynep'i yol yordama sokan yine yalnızca Özbek Ayım'dı ki bunun sebebi de izzetli okuyucumuza bir derece malum olsa gerek. Sütle giren canla çıkar dedikleri gibi, Özbek Ayım'ın o vakitlerdeki teşvikleri de onun tarafından yalnızca «gelinlik» mecburiyeti altında kabul ediliyordu; mesela kayınvalide — «falan hocaya gidip böyle yap, Zeynep» diye buyurmadıkça yerinden kımıldamaz ve bununla birlikte kocasının bırakıvermesi hakkında annesine, ablasına ve başka yakınlarına çıt çıkarıp ağız açmazdı. Zeynep'in bu hâline hükmen — «kocasının bakması bakmaması onun için farksızdı» demek elbette doğru olmaz. Çünkü kumasının Taşkent'e geliş haberini duyan Zeynep'i biz yukarıda Otabek'in kucağına kendini atmış hâlde görmüştük. Hülasa, Zeynep'in çocukluk vakti ile şimdiki hâlini karşılaştırıp baksak görürüz: küçük Zeynep bir ay önce dikilip konan giysinin kendisine beğenilmediğini ancak arife günü söyleyip ağlar; bugünkü Zeynep kendi muhabbetini kocasına ancak kuması gelip yetişmeden önce ilan eder.

Biz yukarıda küçük Hoşruy ile okuyucuyu bir derecede tanıştırmıştık. Şimdi onun aile hayatıyla da tanıştırmaya mecburuz:

Hoşruy'un kocaya varması da kendisine benzer olağanüstü olmuştu. Mesela çoğu kızlarımız anne baba kimi uygun görürse ona varmaya mecburdurlar. Ama Hoşruy'unki böyle olmadı. Hoşruy on sekiz yaşına varınca ona görücüler gelmeye başlarlar. Tabii Hoşruy'un huyunu iyi bilen anne baba onun görüşünü almadan bir iş yapmaktan korkarlar. Alim Pençyüzbaşı'ya uygun gelen kaç delikanlı, Mahira Ayım'a hoş gelen kaç aslı esası olan hane Hoşruy tarafından reddedilip gider. «Falancanın oğlu mu?» diye sorar Hoşruy ve annesinden cevap beklemeden: «Allah kaldırsın kocayı. Ona varacağıma kara yere girmem iyi!» der. Bir süre bu şekilde Hoşruy'un görüşüne bakarak karı koca bıkarlar da kendilerine göre bir yere dünür olmak isterler. Onların düşüncesini bilen Hoşruy başta buna karşı bir şey demez. Ama kesin olarak fatiha okuyup dünür olmak için evlerine gelen görücü ve dünür kadınların önlerine gelip yüzlerine söyler: «Daha ben kocaya hevesli olmadım; fatiha okuyup endişe çekmeden evlerinize gidiverin». Mahira Ayım bu yüzsüzlükten yer yarılsa yere girecek gibi olur. Görücüler ise böyle utanmaz kızdan elhazer okuyup giderler. Elbette anne babanın buna karşı tedbirleri beddua ve incinmekten öteye geçemez. Ağabeyi Azimbek'in Hoşruy'un üstüne kaldırdığı yumruk da «niye beni dövüyorsunuz, ben falanlık mı yaptım?» diyen haklı sözle dermansızlaşır.

Bu olaydan sonra görücülerin ayağı kesilir. Hoşruy için hiç kimse ağız açmaz olur. Çünkü o görücüler bu olağanüstü muameleyi rastgele herkese destan gibi okurlar. Mahira Ayım ta'na dil açar: «Artık dünyadan kocasız geçeceksin, kızım!» Ama Hoşruy hâlâ pineğini bozmaz: «Koca kuruyup gitmiş değil; istersem yarın kocaya varabilirim» der.

Aradan bir süre geçip Azimbek'in arkadaşlarından olan Nusretbek adlı bir beyin evinden, karısı üstüne görücüler gelir. Mahira Ayım kocasından fikir soracak yerde kızına arz eder ve Hoşruy buna gelince kulak oynatmaz. Bu rızayı duyup babası ve ağabeyi pek sevinişirler. Zira Nusretbek beyler içinde itibarlıca bir kişinin oğlu ve şimdi tutup durduğu iş de epey şanlıdır. Bu yüzden onun evli olma eksikliği de dikkate alınmaz. Fatihanın ikinci haftası düğün nikâhları olup Hoşruy'un Nusretbek ile gerdekte yaptığı ilk muameleden dil birliği edip kocaya vardığı kadınlara malum olur.

Hoşruy gerdekten çıkmadan çay taşıyıp hizmet edip dolaşan kumasına iğneli sözle saldırı başlatır. İkinci ve üçüncü günlerde dosdoğru kuma üstüne sıçrar. Bir hafta, on gün geçmeden kocasını kendi tarafına meylettirip kumasının yanına sokmaz olur. İkinci ve üçüncü haftalarda ocak başını kendi eline alıp kumasını iki küçük çocuğuyla yemek yönünden de sıkıştırmaya başlar. Nusretbek ise sokağa çıkınca beylik iddiası eder; evine girince Hoşruy Hanım'a itaatkâr. Zavallı büyük karı Hoşruy'un daimî saldırısına mahkûm kalıp kocasından hiç değilse iki bebeğinin yüzü için olsun merhamet görmeden azap çeker. İkinci aylardan itibaren Hoşruy kumasını boğup dövme âdetini çıkarır ve örgü örgü kuma saçını ot gibi yolup almaktan da çekinmez.

Tamamen canından bıkan zavallı kuma üçüncü aya dayanıp gidemeyip kocasından boşanma ister. Çaresiz Nusretbek de ona izin vermeye mecbur olur. Acı çekmiş zavallı iki bebeği kocasına bırakıp gitmek istediğinde Hoşruy'dan açıkça şu sözü duyar: «İtten olan kurbanlığa yaramaz! Çocuklarından ümidini kestiysen it yavrularını bu evde bırak!» Hoşruy'un ağzından çıkan bu tehdit zavallı ananın yüreğini uyuşturur. Gerçekten de Hoşruy'un bu işten de dönmeyeceğini kesin bilip ağlaya ağlaya çocuklarını kendisiyle birlikte götürür.

Hoşruy üç ay içinde damar salmış bir aileyi kökünden söküp atıp rahatlar. Bundan başka Nusretbek gibi bir adamı da kendi işaretine bağlar.

Şimdi yedi sekiz yıldır o kendi keyfince yaşayıp gelir. Her şeyden de memnun, fakat... Bunca müddetten beri ana olamadığından üzgün; bütün keder hasreti işte bu doğurmamazlıkta. Bundan iki yıl kadar önce kocası Nusretbek: «Altı yıldan beri doğurmuyorsun; göstermediğin üfürükçü kalmadı. Şimdi ne yapacağız?» diye gülmüştü; Hoşruy kocasının maksadının ne olduğunu fark edip: «Çocuksuz kişi dünyada duramayacaksa biraz zehri önce size veririm, ondan sonra kendim yerim!» dedi. Bundan sonra Nusretbek böyle sözü ikinci kez konuşmaz oldu. Gerçekten de Hoşruy'un bu sözünü şaka saymak olmazdı.$kitap$, 464) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 55, $kitap$55. Aklını Başına Getirdi$kitap$, $kitap$«Kumalı evde günde kavga» demişler. Elbette bunu söyleyen kişi düşünmeden ve bilmeden söylememiştir. Hiç olmazsa her gün kavga olmasa da haftada, on günde bir gürültü çıkmazsa elbette kumaya kuma demek olmaz. Niye derseniz, bizim bazı kumasız, sorunsuz ailelerimizde de iki üç günde bir tabak kaşık kırılıp leğen yenilendiğini her birimiz biliriz; öyleyse şimdi kumalı ailelerimize gelince ya; elbette yukarıdaki — «kumalı evde günde kavga» atasözünü doğruya, gerçeğe çıkarmaktan başka çare yok.

Ben — yazar, «Geçmiş Günler» hikâyelerini merhum babamdan kaç kez dinlesem de bıkmazdım; yalnız bir yeri beni bıktırırdı. Bugün ben bu «Geçmiş Günler»i kaleme aldığımda da o beni bıktıran bölümünü atlayıp geçmeye mecbur oldum. Gerçekten de kendi aramızda kuma kavgasını kim bilmesin? Değersiz söz üstünde dünyayı yıkan kuma gürültüleri kimin kulağına hoş gelsin? Okuyucunun kıymetli vaktini esirgediğim gibi kalemi de bu dırdırdan kurtarmayı uygun gördüm. Beni bağışlasınlar.

Zeynep üzüntüsü arttığı zamanlarda akrabalarının evine gidip içindeki düğümü çözerdi. Üç dört ay içinde iki kez ablası Hoşruy'un evinde de misafir olup gitti. Ama şimdiki üçüncü kez gelişiydi.

— Nasıl Allah bağışladı! — diye Hoşruy kardeşini karşıladı. Sünbüle ayının ılımlı havasına bakmadan Zeynep boncuk boncuk terlemişti.

— Niye bu kadar kendini zayıflattın, Zeynep! Evinden huzurlu musun, kocan esen sağ dolaşıyor mu?

— Kuruyup gitsin, — dedi Zeynep ve gözüne yaş geldi. Hoşruy acıyacağı yerde güldü.

— Gel, eyvana çık, — dedi; — annemlerde miydin?

— Hayır.

— Evinden mi geldin?

— Evet.

Hoşruy kardeşini oturtup cariyesine çay buyurdu. Fatihadan sonra «eniştem esen sağ mı?» diye soran kardeşine:

— Enişten ölsün! — dedi öfkelenerek Hoşruy; — Necmeddinbek denenin tarlasına gitmişti. Dört günden beri haber yok; öldü mü, kaldı mı — bilmiyorum.

Zeynep üç dört ay içinde insan tanınmayacak hâle düşmüştü. Önceki dolgunluğunun yarısını kaybettiği gibi rengine yaşlılık girmiş, göz hareketinde de bir perişanlık zahir ve bunların üstüne her zaman onda görülen «ağırlık» yerine sinirliliğe yakın bir tavır oturmuş gibiydi. Zeynep ablasının demincek sözüne hoşnutsuzluk bildirdi:

— Nankörmüşsünüz, abla, — dedi; — eniştemden yakınmanız iyi değil; sizin de başınıza benim günümü salsa ne yapardınız?

— Ben de Zeynep olsam elbette salardı, — diye güldü Hoşruy; — bana kalırsa herkes kendi nefsine iyiliği ya da kötülüğü kendisi hazırlar...

— Tövbe deyin, abla.

— Ben bu vakte kadar, — dedi Hoşruy, — kula baş eğmeyi ve kul önünde tövbe etmeyi ar bildim ve arlanmam sayesinde herkesin üstünde dolaştım...

— Büyük konuşmayın.

— Büyük konuşsam da konuşmasam da, — dedi Hoşruy, — benim huyum herkese malum ve hepsinden de sana açık... Bırak bakalım bu sözleri; kendin huzurlu musun?

— Huzurum kurusun...

— Söylesen de söylemesen de, — dedi ablası, — elbette huzurun kurumuş.

— Kurutan kurusun...

— Senin huzurunu hiç kimse kurutmuş değil, Zeynep! Bütün zulmü kendin kendine yapıyorsun!

— Her zaman bu sözü söyleyip duruyorsunuz, — diye sitem etti Zeynep; — dünyada kim kendine zulüm ister?

— Sen ve senin gibiler.

— Allah çarpar...

— Söylesen de söylemesen de Allah çarpıvermiş.

— Böyle günlere ben kalayım dedim mi?

— Dedin!

Zeynep ablasının alaylı yüzüne baktı ve onun ne demek istediğini anlayamadı:

— Dediysem söyleyin...

— Sen benim nasıl kocaya vardığımı biliyor musun?

— Biliyorum...

— Biliyorsan bildiğin gibi dur, — dedi Hoşruy; — şimdi gelelim senin kocaya varmana: elbette inkâr edemezsin; senin koca edinmekte darı tanesi kadar iraden ve rızan yoktu; belki irade ne, arzu ne kendin de fark etmezdin. Belki iradelerin ve arzuların da olmuştur — fakat onu hiç kimse meydanda görmezdi. Bu yüzden dizginin annen ile babanın elinde; başka bir deyişle onların deveye yüklediği yük; kime satsa, nereye gönderse iradesizdin... Aklında mı, nikâh günüm ben gülüp şakalaşarak arabaya bindim; sen ise evden ağlayarak çıktın ve kocanın evine ağlayarak gittin... İyi, kocan sana hoş geldi; ama kocanın yalnız sana hoş gelmesiyle iş bitmeyeceğini yine hatırına getirmedin. Kocan seni bıraktı; sen çıt çıkarmadın, geleceğin hakkında düşünmedin... Ancak kalbur sudan kalktıktan sonra sen kendini her tarafa atmaya başladın... Ama artık bin kıvransan da sonuç kendi huyuna göre — bir: senin için her gün bir ölüm ya da o evden başını alıp çıkmak.

Hoşruy'un merhametsiz muhakemesinden akan bu gerçekler Zeynep'i ağlattı.

— Ben böyle olur diye düşünmemiştim...

— Sen düşünmeyi bilir miydin? — diye güldü Hoşruy.

— Biri öleyim diyor, siz gülüyorsunuz!

— Ben ağlamayı bilmem! İnsanlar ağladığında benim gülmem sıkıştırır.

— Benim yerimde olsanız siz de ağlamaktan baş kaldırmazdınız...

— Senin yerinde olsam biliyor musun ne yapardım, Zeynep, — dedi Hoşruy; — dünyasını altüst ederdim; bir damla yaşımı yüz damla zehirle karıştırıp atardım.

Zeynep son sözle ablasının yüzüne başını kaldırıp baktı ve Hoşruy'un yüzünde zalimce bir alay gördü.

— İyi, — dedi Zeynep bir tür kırık sesle; — bütün dostlarınız size düşman olsun; üç yıldan beri sizin sözünüzü söyleyip yanınızda gelen kayınvalideniz de düşmanınızın yanına geçsin; hatta sizi doğuran anne babanız da «sabret, yavrum!» diye kuru söz söyleyip otursunlar... Öyleyse bu hâlde siz ağlamadan ne yapardınız?

Hoşruy pineğini bozmadan yine güldü:

— Düşman da ne demek söz? — dedi; — ben sana demin de söyledim: insanın dünyada dostu yok, meğer nefsine kendisi dost; insanın dünyada düşmanı yok, meğer nefsine kendisi düşman! Mesela sen kendin: babana, annene dostum diye inandın; ama onlardan ne iyilik gördün? Bugün onların «sabret, yavrum!» diye verdikleri öğütler senin yarana merhem olur mu? Elbette olmaz. Baştan kocan sana bakmaz oldu. Ama sen kayınvalidenin sözüne ve daha bir şeylerine inandın... Kendin düşün; çocuğu ana doğurur; ama ona muhabbeti de ana doğurup verir mi? Elbette bu mümkün değil. Sen zavallı buna da inandın. Şimdi söz ne? Baban sana sabır yediriyor, kayınvalidense kumanın duasında... sen ise ağlamanın kucağında...

— Sizden kendimi soktırmaya gelmiş değilim! — dedi ağlar hâlde Zeynep; — kendi evimde de dokunmadan sokan zehirli böceklerim var... Siz de benim yanmış canıma ateş yakmayın da eğer elinizden gelirse bu yanıp tutuşan kardeşinizi rahatlatın.

— Sen hiç rahatlayamazsın...

— Her şeye aklınız yeter... Hiç değilse bu bahtsız kardeşiniz için bir kerecik baş ağrıtsanız ya... Üstüme bu bela geldiğinden beri kapınıza kaç kez gelip boş döndüm; şimdi de siz...

Hoşruy biraz Zeynep'in yüzüne bakıp durduktan sonra:

— Benim öğüdüme uyar mısın? — diye sordu.

— Yerindeyse niye uymayayım.

— Uyarsan, — dedi Hoşruy, — boşan kocandan.

Zeynep hıçkırıverdi:

— Kendim de böyle dersiniz diye bekliyordum...

Hoşruy:

— Çünkü senin derdinin devası, bana kalırsa yalnız bu.

— Nasıl boşanayım, sonunda...

— Kocadan boşananlar nasıl yaparsa sen de öyle yaparsın!

Zeynep cevap vermedi. Cariye kadın ortaya sofra serip çay getirdi; Hoşruy hizmetçiyi ocak başı işlerine buyurup çayı kendisi koydu.

— Sofraya bak, Zeynep!

— İştahım kapandı...

— Benim dediğimi yaparsan iştahın da açılır.

— Kocam... kocama gözüm nasıl kıysın.

— İzin istersen, — dedi gülerek Hoşruy, — seni boşamak için kocanın gözü kıyar mı?

— Bilmiyorum...

— Elbette iyi bilirsin, kıyar! Ama sen ahmaksın; yorganına bakıp ayak uzatmayı, el iki elden çıktığını bilmiyorsun!

— Eteğini silkip gidiver mi diyorsunuz?

— Çünkü bundan başka çaren yok!

— Sen hasrette öl, kuman ferahlayıp yeşersin; maksadınız bu mu?

— Şimdi hasrette değil misin; kuman ferahlamıyor mu?

— Doğru, — dedi Zeynep; — ama her adımda onun huzurunu bozarım; bir gagalatıp on döndürürüm.

Hoşruy güldü:

— Bundan ne çıkar?

— Her neyse o gelmeyi rahat bırakmam.

— Sen rahat bırakmazsan, — dedi Hoşruy, — başkaları seni rahat bırakır...

— O ne demeniz?

— Yani rahatını bozup durursan kocan seni bırakır?..

Zeynep bu gerçek karşısında düşünüp kaldı. Hoşruy kendi vahşi gözleriyle kardeşine bakıp gülümsüyordu. Bu gülümseme arası «elinden ne gelir?» der gibi oluyordu. Zeynep'in rengi şu vakte kadar görülmemiş bir şekilde değişip gitti. Nedense durmadan akıp duran gözyaşı da kurudu ve sesinde de hâlâ duyulmamış keskin bir ahenk vardı:

— Aklımı başıma getirdiniz, abla, — dedi; — sağ olun.

— Teşekkürünü bana söyleme, — dedi Hoşruy; — inanırsan yüreğine söylersin...$kitap$, 502) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 56, $kitap$56. Günü Yakındı$kitap$, $kitap$Kumuş'un günü yakındı. Torun sahibi olacak Özbek Ayım'ın işi başından aşmış; Kumuş'un ayı dolmadan o beşik yaptırmakla meşguldü. Ebe kim, akikaya kaç koyun gerek, kaçıncı günde düğün yapılır, kaç erkek, kaç kadın çağrılır ve kimler? İşte bunun gibi meselelerle Özbek Ayım'ın beyni pek şişmişti. Kumuş'ta görülen bazı belirtilere dayanarak torununun oğlan olacağından şüphe etmiyor — «oğlan doğuracaksın, Kumuş; ben de Otabek'i senin gibi hafif taşımıştım» diyordu. Kumuş'un hizmetten muaf tutulup bazı ocak başı işlerinin Zeynep'in idaresine teslim edilmesine artık bir ay kadar oluyordu.

Özbek Ayım torun meselesinde ne kadar sevinçliyse Otabek o kadar üzgündü; çünkü Kumuş'u gördükçe Usta Alim faciasını hatırlıyordu. Yusufbek Hacı malum aldanışından sonra yurt işinden el yıkamış; çok vaktini misafirhanede «Kur'an» ve «Delâil» okuyarak geçiriyor; kuma arası bozulup ortadan söz çıktığını ara sıra duyarsa iki gelini kendi yanına çağırtıp onları yan yana oturturdu. Önce Kumuş'tan sitem edip: «Hanımcık, her ne olsa siz büyüksünüz, Zeynep küçük; büyükten küçüğe şefkat gerekir; böyle iyi değil!» ve Zeynep'e bakıp: «Yavrum Zeynep Otin! Sizden daha gençlik gururu gitmemiş; ama benim evladım olduğunuzu siz de unutmayın!» der ve bunun gibi yumuşak sözlerden sonra ikisine dua edip birbirine selam verdirir — «işte, böyle olsun, ak kızlarım!» diye gitmeye izin verirdi. Onlar gittikten sonra elbette Özbek Ayım kocasının yanına girer; Hacı ise karısına siz diye hitap ederek: «Siz iki gelin tutmayı bilmemişsiniz; Zeynep'e zulmetmiş görünüyorsunuz; bilhassa Zeynep'in gönlüne bakmanız gerek; Otabek'e de öğüdünüz gerekli!» derdi. Özbek Ayım böyle zamanlarda Kumuş'un tarafını tutup «Zeynep'i Allah kaldırsın; kabahat kendisinde...» demeye başlarsa Hacı onun ağzını güçbela durdururdu: «Yavaş yavaş, ayıp! Kayınvalide denenin adil durması gerekir. Zeynep sizin ile benim arzu hevesimiz değil miydi?»

Ama torun meselesindeki Özbek Ayım'ın bazı kuskun dışı hareketlerini de bastıran yine Hacı'ydı: «Zeynep var, Zeynep'i unuttunuz mu? Kendi geliniz Zeynep'i!»

Bundan on beş gün kadar önce Kumuş annesine bir mektup yazmıştı ki önemine göre biz bu yerde aktarıyoruz:

«Anneciğim, güveyinizin yazdıklarından başka ben size bununla altıncı mektup yazdım. Ama sizden üç ve babamdan iki mektup aldım. Bilhassa babamın son mektubundaki kara haberle dünya gözüme daraldı. Ölüm hak; ama zavallı ninem can verirken yanında durup duasını alamadığım için çok hasret çektim. Bilhassa gurbetliğim kötü etki etti. Gözyaşlarımla yüzümü yıkadım. Bugün beşinci günden beri rahmetli ninemin ruhuna diye Kur'an'a başladım; hatim edip bağışlayacağım. Allah rahmetine gark etsin, size sabır versin. Artık gurbetteki kızınızın bahtına siz ölmeyin, amin.

Bundan sonra malum olsun ki, elhamdülillah güveyiniz ve dünürleriniz sağ salimdirler ve onların gölgelerinde ben kızınız da oynayıp gülüp dolaşıyorum. Sizi ve babamı pek özledim; eğer ağır ayaklı olmasaydım kış olmasına bakmadan Margilan'a giderdim. Dünürünüz — kayınvalidemin sözüne bakılırsa gelecek ay gözüm aydın olacakmış. Dünürünüz beni ne yere ne göğe emanet ediyor; on beş günden beri elimi soğuk suya bile vurdurmaz oldu. Kendisi sanki düğüne hazırlanıyormuş gibi beşik yaptırıp giysi diktirip dolaşıyor... Benim ise nedense yüreğimde bir korku var... Geçen mektuplarımda kumamla uyuşmamızın geçinmediğini gülünç bir şekilde yazmıştım. Hakikatte ise aramız pek bozulmuş; ben de o vakitlerde gerçek kumalık kaftanını giymiştim. Zeynep'in bitmez husumeti ise galiba benim iki katlı olduğumun açığa çıktığı günden başladı. Sizin başınızdan kumalık sevdası geçmemiş olsa da anlarsınız: biz ikimiz eğer bıraksalar sanki birbirimizi yiyip içmek istiyorduk... O günlerdeki hâlimden kendime şimdi hesap vermeye de utanıyorum... İyi ki bizim kavgalarımızdan kayınpederim pek seyrek haberdar oldu.

Öyle de olsa bu kavgalar ara sıra onun kulağına yetişiverir ve biz iki düşman onun yanına çağrılıp öğüdünü dinler; ama yine kötülüğümüzden geri kalmazdık. Siz incinseniz de söyleyeyim: kayınpederimi kendi babamdan da çok seviyorum. Bu sevmem güveyinizin babası olduğu için değil, belki onun nur içine dalmış gibi görünen simasını, hanımcık diye hitap ettiğindeki yumuşak, incitmeyen ve etkili sözünü seviyorum. O öğüt için ağız açınca vücudum eriyip gitmiş gibi ve bir türlü uyuyup huzur bulmuş gibi. Kısacası Zeynep ile kavga etmenin kendisi bir huzur ve kavgadan boşalınca kayınpederimin karşısına oturup öğüt dinlemek ondan da iyi bir huzur... Siz benim deli sözlerimden öfkelenmeyin. Eğer bu sözümün doğruluğunu bilmek isterseniz Taşkent'e geldiğinizde kayınpederimin öğüdünü kendi kulağınızla dinleyin de ondan sonra sözüme kıymet verin.

Bu şekilde Zeynep ile utanmazca çok dövüştük; bu it kedilikten biz bıkmasak da güveyinizi canından bezdirmek üzereydik. Bundan bir hayli önce o biz iki kumanın yüzümüze: «Eğer bu hâlde devam edip durursanız ikinize de birlikte izin verip kurtulurum!» dedi. Onun bu tehdidi ikimize değil, belki birimize hastı. Ben bu tehditten elbette korkmadım; ama «Zeynep anlamasa iyi olurdu» diye korktum. Gerçekten de sonuç benim korktuğum gibi oldu. Zeynep bu tehditten sonra annesinin evine küsmüş gibi gidip kaldı. Onlardan da güzelce azar yemiş olsa gerek, birkaç gün sonra uysalca dönüp geldi. Şimdi bu olaya iki ay kadar zaman geçti; ama aramızdan kavga çıkmadı. Ben kasten bazı sözleri tersliğe alıp baksam da o çıt çıkarmıyor. Onun bu hâli ise benim için iyi değil; o yine çok zaman bizim aramızda diken olmak istiyor...

Gelecek aydan pek yüreğim uyuşuyor... Geceleri göğe bakıp gelecek ay bu günlerde aydınlık dünyada var mıyım, yok muyum diyorum... Ayşe ninem merhum olmasaydı bu ay içinde kendiniz Taşkent'e gelip yetişirdiniz. Yas her zaman bulunur derseniz, kızınızın gönlü için hâlâ da gelmeniz iyi. Babama benim arzımı söylerseniz elbette geri çevirmez. Benden babama sonsuz selam. Gelecek aydan korkuyorum... Görüşemezsek benden razı olun; babam ve öteki yâr ü dostlar da. Kumuş yazdım. Taşkent, 1269 yılı, kavs ayının 1'i».

Kumuş kendi mektubunda yazdığı gibi gerçekten de Zeynep bu son günlerde uysallaşmış; on ağza bir ağız söz döndürmüyor; sakince, yumuşacık, yani bundan bir yıl önceki gibiydi. Kayınvalide tarafından «Ablanın gözü aydın olma vakti geldi; ocak başı işlerini artık kendi eline al!» diye yapılan teklifi memnuniyetle kabul edip hatta Oybodok Ana'yı da ocak başı işinden kurtarmak üzereydi; ona yalnız avlu süpürmek, oda toplamak ve buna benzer ufak işleri bırakmıştı. Zeynep'teki bu değişiklik yalnız o tarafla kalmayıp kocası hakkında da öyleydi. Otabek kendi yanına girerse — girdin mi demez ve girmezse — girmedin demezdi. Kocasının bazı samimiyeti karanlıkça muamelelerine karşı Zeynep de belirsizce gülüverirdi.

Ay doğup tahmin yakına geldi. Margilan'dan da Oftob Ayım'ın yola çıkış haberi geldi. Ama Kumuş'ta malum sancı başlamıştı. Sancının ilk günü Kumuş hiç kimseye sezdirmeden dolaştı. Ama ikinci gün bunu önce Otabek, ondan sonra Özbek Ayım sezdi. Otabek malum korku altında bu sırdan kimseye ağız açmak için kendinde mecal bulamasa da Özbek Ayım hemen Hasanali'yi bundan altı ay önce belirlenip konan ebe kadına koşturdu.

Ebe gelince iç avlu erkek soyundan temizlendi. Kumuş'u ara ara sancı tutmakta, ebe kadın ve Özbek Ayım ona kendi bildikleri usullerle yardım etmekteydiler. Akşama doğru sancı pek şiddetlenip gitti; ara ara durmadan art arda değişti. Dışarıda Otabek yoktu. Hasanali kapı ile misafirhane arasında ellerini birbirine sürterek dolaşıp duruyor ve tekrar tekrar ahıra girip doru rahvanın orasını burasını süpürüyordu. Hacı ise sevinci ve üzüntüsü bilinmeyen bir kılıkta «Delâil» okuyor; her beş dakikada iç tarafa kulak verip duruyor; ara sıra pencereden Hasanali'yi çağırıp «hayırdır» diye soruyordu.

Onlar mescitten akşamı kılıp girince içeriden Oybodok akşam yemeği getirip çıktı. Ondan ne Hasanali ne de Hacı ağız açıp hâl sordular. Yemek üstünde Otabek'in yokluğu da hissedilmedi. Konuşmadan tabaktan bir hayli gagalar gibi yaptılar da el sildiler.

— Yatsı okundu mu? — diye sordu Hacı.

— Duymadım... Çıkıversek de olur, — dedi Hasanali. O sırada içeriden kadınların olağanüstü çığlık sesleri duyulup ikisinin de kulakları dikildi ve korka korka birbirlerine baktılar. Çığlık arasından zayıf bir ağlama sesi de gelip gitti... İkisi bir hayli gülümsediler; ama öyle olsa da yine çıt çıkarıp ağız açmadılar. Aradan çok vakit geçmedi; içeriden Oybodok koşup çıktı ve pencereden durup «müjde!» dedi. Hacı cebini karıştırarak «elhamdülillah» deyiverdi. Hasanali de sırıtıp cebini karıştırmaya koyuldu ve:

— Oğlan mı, helva mı? — diye karısından sordu.

— Oğlan!

— Aferin.

Hacı gülümseyerek elindeki üç dört gümüş tenge ile bir altını Oybodok'a uzattı — «Tengeleri kendin al, altını ebeye ver!» dedi. Hasanali müjdesini teslim ettikten sonra duaya el açtı: «Allah Teâlâ ömrüyle vermiş olsun». Bundan sonra içi rahat etmiş hâlde yatsıya gittiler.

Otabek misafirhaneye yaklaşır yaklaşmaz bebek ağlamasını duyup istemeden iç avluya doğru döndü ve dehlizde annesine rastladı. Karanlık olsa da Özbek Ayım'ın yüzündeki sevinç belirtileri açıkça görünüp duruyordu:

— Oğlun mübarek olsun, yavrum!

— Kendisi iyi mi?

— İyi!

— Yanına gireyim mi?

— Hayır, — dedi Özbek Ayım, — kırklı odaya gece sokaktan gelip girmek iyi değil... İçeri girersen dosdoğru Zeynep'in yanına git. Baban burada mı?

— Kendisi?..

— Kendisi iyi; için rahat olsun, — dedi Özbek Ayım ve geri döndü. Otabek ardına dönüp dış dehlizden giren babası ile Hasanali'nin gölgesini fark etti ve düşünüp durdu. Bilhassa şu sırada babasıyla karşılaşmak onun için biraz tedirgin edici gelmişti. Bu şekilde bir süre dehlizde durup sonra içeriye doğru yürüdü. Zeynep'in odasına geçerken birkaç kez Kumuş'un yattığı oda tarafına bakıverdi.

— Oğlunuz mübarek olsun!

Zeynep kocasını bu sözle gülerek karşıladı; Otabek de gülümseyerek «kutlu olsun!» deyiverdi. Oturduktan sonra Zeynep kendi kendine gülümsedi:

— Şey... — dedi. «Şey»den sonra söyleyeceği cümleyi unuttu mu yoksa düşünüp mü kaldı, her neyse söyleyemedi. Otabek onun ağzını gülümser hâlde biraz bekleyip «eee, şey...?» diye sordu.

— Şey...

— O yanı?

— Adı kurusun... ha, sahi, pilavınızı yer misiniz?

— Yerim.

— Soğumadıysa — bu.

Otabek sabahtan beri hiçbir şey yememişti.

— Nasıl olursa olsun, — dedi.

Şimdi Zeynep'in yüzü açıkça görünse de, ama bu açık yüzün altında onu ciddice meşgul eden bir söz daha var gibi; yani görünüşte telaş ya da buna benzer bir hâl onun bu açık yüzünün altına gizlenmiş gibiydi. Zeynep'in on beş dakikalık muamelesinde Otabek yukarıdaki gibi «unutma» hâline birkaç kez rastladı ve sonunda sormaya mecbur oldu:

— Niye hâliniz perişan?

Zeynep güldü:

— Niye perişan olsun.

— Benim gözüme perişan görünüyorsunuz.

— Doğru, — dedi Zeynep, — korktum...

— Neden korktunuz?

— Doğumdan...

— Zorlandı mı?

— Zorlanmak da söz mü, — dedi Zeynep; — kendi gözünüzle görmediğiniz için inanmazsınız.

— Annem böyle dememişti ya?

— Sizden saklamışlar.

Otabek'in yüreği pek uyuşup gitti. Hatta kumasını perişan eden bu sözün Otabek'e nasıl etki edeceği çok açıklamaya muhtaç değil. Bu konuda Zeynep'e yine soru atıp ayrıntı almaktan korktu; hem uzun oturamadı. Çayını alelacele içip yatağını serdirip yattı. Zeynep şamı söndürdü. Daha yatmaya vakit erkendi — Zeynep Kumuş'un odasına — kadınların yanına çıkıp gitti.

Otabek uyumak için yatmış olsa da o söz onu göz yumdurmaz oldu; sağ, sol, sırtüstü yatıp bakıyordu. Ama Zeynep'in «zorlanmak da söz mü?» cümlesi kulağının dibinden gitmiyordu... Kumuş'un odasından ardı arası kesilmeden gelip duran kadınların mırıltısı da onun uykusuna engel oluyor ve ara sıra bebeğin ağlayan sesi de duyuluyordu. Bu masum sese karşı onda bir tür yakınlık — babalık duygusu kabarmış gibi olsa da, ama başka kara hayaller içinde çabucak kayboluyordu. Bu şekilde karmakarışık, acı ve tatlı bir hâl içinde uyuyup gitti. Bir iki gün arasındaki yaşantılar türlü renklerle onun uykulu beyninde yansımaya başladılar... Ürküp uyandı... Yanında Kumuş... Zeynep yoktu. Uykulu gözüyle öbür odaya kulak verdi; hâlâ demincek sesi duydu ve sağ yanını basıp yorgana büründü; bundan sonra rahat uyuyup gitti...

Rüya görüyordu: «Çimenlikte güller açılmış... Bu gül bahçesi onun kendisininmiş... O rengârenk çiçeklerden gözünü alamıyormuş. Çevreye gelen düşmandan tehlike varmış... Hançerini tutup düşmana karşı çıkmış... Düşman kaçmış... Düşman arasında annesi de var, babası da görünüyormuş... Dönüp çimenliğe girse bir inek gülü basıp ezip otlayıp dolaşıyormuş... Bu hâlden kendini unutmuş ve elindeki hançeriyle ineğe koşmuş... İnek değil — sarı saçlı bir albastıymış... Dermansızlaşmış ve hançeri elinden düşmüş... Dünyayı karanlık basmış...» Ürküp uyandı ve kendi yanında uyuyup yatan Zeynep'i gördü. O kâbustan yüreği güp güp vuruyor ve vücudunu ter basmıştı. Yavaşça sağ yanına dönüp avlu tarafına bakarak yattı. Onun dönmesiyle Zeynep'in gözü usulca açılıp yine kapandı.

Vakit sehere yakın; çevredeki horozlar art arda ötüyorlardı. Yakındaki su dinginin tokmağının darbesi yeri sarsa sarsa dalga veriyordu. Öbür odada yanıp yatan şam ışığı pencere aralığından pırıl pırıl göze ilişiyor; ama çıt eden ses duyulmuyordu. O dönüp uyuyamadı. Kumuş'un dünkü zorlanması hakkında hayallere dalıp gitti. Sabah ezanı okunup yavaş yavaş tan yarılıp gitti; mahalle mescidinden de ezan sesi gelince o abdest almak için kımıldadı.

Kumuş'un yanına girmek kolay olsun diye kahvaltıyı Zeynep'in odasında yaptı. Özbek Ayım tarafından girmek için izin verilmişti. Çaydan sonra ebe Kumuş'un yanından biraz vakit için çıkıp durdu. Başköşeye Kumuş yatırılmış, onun ayak tarafında Özbek Ayım bebeği kucaklayıp oturuyordu. Otabek girdiğinde kendi çökmüş yüzü, içeri batmış gözüyle Kumuş sırıtıp ona baktı. Otabek kekeleyerek «mübarek olsun!» dedi. Kumuş cevap yerine utanıp yüzünü yorgana gizledi. Özbek Ayım:

— Verene şükür olsun; otur, — dedi.

Otabek Kumuş'un baş tarafına oturdu. Özbek Ayım fatiha okudu. Sonra bebeği Otabek'e yaklaştırıp: — taycığımın görümlüğünü çıkar, babası. — Otabek kızarıp çocuğa baktı; Kumuş yüzünü yine yorgana saklayıverdi.

— Kendiniz iyi misiniz?

— Şükür...

— Zorlanmışsınız diye duydum...

— Doğurmak şaka mı sana, — dedi Özbek Ayım.

Kumuş Otabek'i kendine işaret etti ve kulağına fısıldadı: «sizin günahınıza...»

— Yemek yediniz mi?

Özbek Ayım:

— Dünden beri içine sıcak girmedi. Zeynep'e söyleyeyim, sütlü bulamaç yapıp versin, — dedi.

— Elbette! — dedi Otabek ve annesine bir altın müjde verdikten sonra içi rahat olarak odadan çıktı.

Öğle yemeğinden sonra Otabek misafirhanede kitap okuyor, dehlizde Hasanali kopan at takımlarını ekleyip dikiyor; Hacı mescide mi, başka yere mi gitmişti. O sırada içeriden Oybodok çıkıp Otabek'in yanına geldi:

— Bey, siz odaya girip çıkacakmışsınız, — dedi.

Otabek kitabı işaretleyip kapadı:

— Hayırdır?

— Hayır... hemen girin bakalım!

Otabek Oybodok ile art arda içeri girdi. Zeynep rengi atmış hâlde Kumuş'un odasından çıkıp geliyordu.

— Ne oldu? — diye ondan sordu Otabek.

— Bilmiyorum, — dedi; — ablamın gönülleri bulanıp kusuyorlar...

Otabek kapının yanına gelince odadan birkaç kadın peçe örtüp çıktılar da o odaya girdi. Özbek Ayım leğen tutmuş, Kumuş leğene öğürüp kusuyordu.

— Ne oldu?

Kumuş cevap veremedi.

— Bilmiyorum... demin beri durmadan kusuyor, — dedi Özbek Ayım. Kusup yorulan Kumuş takatsizleşip başını yastığa attı. Öğürüp yaşaran gözleriyle kocasına bakıverdi.

— Dokunacak bir yemek vermişsiniz.

— Dokunacak hiçbir şey yemedi, — dedi annesi; — o bulamaçtan başka yemek yemedi. Ondan da yarım kâsecik içti. Kalanı işte rafta...

Özbek Ayım'ın sözü bitmeden Kumuş yine leğene atıldı. Otabek onun başını tuttu.

— Tabip çağırtayım mı?

— Çağırt. Benim de gönlüme bu gelip duruyordu.

Otabek Kumuş'un kusması bitene kadar durdu da sonra koşup dışarı çıktı. Hasanali hâlâ demincek işteydi.

— Baba, siz koşup tabibe gidin bakalım!

Hasanali işini bıraktı:

— Ne oldu?

— Geliniz demin beri kusuyormuş.

Hasanali tabibe koştu. Otabek dönüp odaya girdi. Bebeği Zeynep kucaklamış, Kumuş hâlâ kusmakta... Kumuş takatsizleşip kendini yastığa aldı. Göz kapaklarının altı morarmış; yanına gelen Otabek'e de bakmaya mecalsizdi.

— İyi misiniz?

— Gönlüm.

Otabek'in bütün bedeni titreyip gitti; öyle olsa da kendini sıkı tuttu:

— Ayran içirip baktınız mı? — dedi annesine.

— Hayır.

— Ayran buyurun!

Oybodok ayran getirene kadar Kumuş yine leğene atıldı. Bir iki öğürüp kustuktan sonra Otabek'in elindeki suyla ağzını çalkaladı ve kâsedeki ayrandan bir iki yudumlayıp kendini yastığa attı. Ateşi şiddetli, yürek atışı olağanüstü hızlıydı. Otabek onun alnını eliyle bastırıp tutunca biraz sakinleşmiş gibi oldu. Özbek Ayım köşede çocuk kucaklayıp oturan Zeynep'ten bebeği alıp onu leğeni döküp gelmeye buyurdu. Otabek'in alnında duran eli ısınıp öbür elini değiştirmeye mecbur oldu. Alnında soğukluk hissedip Kumuş gözünü açtı.

— Gönlünüz yatıştı mı?

Kumuş cevap yerine yastıktan kımıldadı. Leğen yoktu. Otabek aceleyle raftaki Çin porselen tabağı aldı. Kumuş kustu. Bu kez kusmuk demincek ayran karışık yeşilimsi ve sarımsı şeylerdi. Ağzını çalkaladıktan sonra Otabek ayranı teklif etmişti; içmedi ve kendini yastığa attı...

Tabip geldi haberini duyup Otabek canlanmış gibi oldu. Oda kapısına leğen taşıyıp gelen Zeynep geri döndü. Özbek Ayım da bebeği kucaklayıp odadan çıktı. Otabek tabibin hürmetine kalkmayı unutup Kumuş'un alnını bastırmış hâlde oturuyordu. Tabip Otabek'ten olayı sorup öğrendikten sonra Kumuş'un nabzını görüp dudağını ısırıp kaldı ve tabaktaki kusmuğu koklayıp baktı:

— Bugün ne yemek yemiş?

— Bulamaç.

— O yemekten biraz kalanı var mı acaba?

— Var! — dedi Otabek ve demin annesinin gösterdiği yerden kâseyi alıp tabibin eline verdi. Tabip kâseden parmağına biraz bulaştırıp yaladı ve hemen tükürüp attı.

— Zehir içmiş!

Otabek sıçradı; rengi korkunç bir hâle girmişti...

— Boş söz!

Tabip Otabek'in şimdiki hâlinden dehşete geldi...

— Ben şimdi defi için ilaç gönderiyorum, — dedi ve kımıldadı. Otabek de onunla birlikte yerinden kalktı:

— Zehri kim verir?

Ne diyeceğine şaşkın tabip:

— Ben... ben... kendiniz düşünüp bakın bakalım... Ben hemen ilaç göndereyim; hemen içirin, olur mu? — dedi.

— Bildim, bildim! — dedi zavallı Otabek. — Zeynep, Zeynep, Zeynep... Kahpe! Gönderin, gönderin, hemen gönderin!

Tabip gitti; Otabek deliler gibi koşup Kumuş'un başına geldi; yüzünü açıp alnını bastı ve öptü... Kumuş gözünü açıp güçle sol elini kocasının omzuna attı... Elinde bebekle Özbek Ayım girdi.

— Zeynep'i çağır, Zeynep'i!

Özbek Ayım tabibin sözünden haberdardı:

— Zeynep! Zeynep!

Zeynep koşup odaya girdi. Rengi ölü gibi ağarmıştı. Otabek Kumuş'u bırakıp yerdeki bulamacı aldı:

— İç bunu, iç kahpe!

Zeynep geriye çekildi... Otabek kâseyi ona attı... Zeynep'in giysisi bulamaçla bulandı. Bunun üstüne dehlizden Yusufbek Hacı göründü.

— Git kahpe, git! Boşsun, boş!

«Boş» sözünü duyan Kumuş'un gözü parıl diye açılıp yine yumuldu... Hacı olayı tabipten duymuş; bu yüzden şimdiki facia sahnesinden şaşıp durmadı.

— Çık, Zeynep, çık! — dedi o da; — lanet senin gibi kadına!

Zeynep kenara çekilip odadan çıktı... Hacı Kumuş'un başına gelip oturdu. Otabek ve annesi ayak üstündeydiler; Kumuş'un gözü yumuk, saçları yüzü üstünde perişandı. Hacı kendi eliyle saçları düzeltip Kumuş'un morumsu parlayan yüzünü gördü ve alnını bastı...

— Hanımcık... Hanımcık!.. — dedi Hacı. Kumuş gözünü açıp perişanca ona baktı ve tanıyıp... kımıldamak istedi.

— Kımıldamayın, hanımcık... kımıldamayın!

Kumuş'un gözyaşı şakağından akıp düştü... Hacı da kendini tutamayıp Kumuş'un yaşını silip başını okşadı:

— Allah şifa verir, yavrum!

Kumuş leğene kımıldadı; Otabek gelip koltukladı, Hacı da onun başını tuttu... Bu kez kusmuk kana dönmüştü; burnundan da birkaç damla kan aktı... Kusup yatınca gözü parıl parıl açılıp gitti ve çevresine sabırsızca bakındı:

— Anne... baba... — sonra, — beyim, — diye inledi... Kocasının yüzünü yüzüne koydu; utanmış gibi gözünü yumdu...

Ertesi gün defin merasimi oldu. Cenazeye Taşkent'in hemen her mahallesinden insanlar katıldı. Yalnızca maktulenin en yakınları bu törene yetişip gelemediler.

Zavallı ana, zavallı baba!..

Üçüncü gün onlar da gelip yetiştiler... Onların şimdiki hâlini tasvir etmek mümkün mü?! Yedinci gün hatm-i Kur'an yapılıp halka pilav verildi ve bu münasebetle bebeğe «Yadigârbek» diye ad kondu.

Kumuş'un yakınları değil yalnız, belki faciadan haberdar olan şehrin büyüğü küçüğü Zeynep'e verilecek cezayı sabah akşam bekliyordu. Fakat facianın onuncu günlerinde Zeynep'in delirip açık saçık hâlde sokakta dolaştığı haberi ve ağabeyi tarafından tutulup zincire vurulduğu olay duyuldu. Zeynep'in deliliği kadılar ve tabipler tarafından da onaylanınca onun üstündeki ceza kaldırıldı. Gerçekten de akıldan çıkıp sokaklarda açık saçık dolaşmak ve zincire düşmenin kendisi de Zeynep için küçük ceza sayılmazdı.

Facianın yirminci gününde yine hatm-i Kur'an yapılıp bütün yurda pilav verildikten sonra zavallı kolu kanadı kırılanlar Margilan'a dönme hazırlığına düştüler. Yadigârbek de Oftob Ayım'ın kucağında gidecek; onun götürülmesine karşı hiç kimse yoktu.

En son vedalaşma günü geldi. Otabek, Kutidar ve Oftob Ayım (...) mezarlığının iki kurumuş çınar ağacı arasına dikilmiş yeni tuğla sağananın karşısında durdular. Sağananın sağ başındaki taştan oyulup yapılmış levha göze parlayıp duruyordu:

Lâ ilâhe illallah Muhammedün Resulullah

Hâzihi'l-merkadü'l-münevveretü li'l-mazlûmeti'l-meşhûdeti'l-mağfûre.

Kumuşbibi binti Mirzakerim Margînânî, doğum tarihi 1248.

Vefatı hicrî 1269 yılı, cemaziyelevvel.

Bu levha bir yürek parçasından güzellik putuna yadigârdır.

Burada gömülü olan kuma belasının apaçık bir kurbanıdır.

Ey felek, ettin fazla zulüm bünyad,

Gözüm yaşlı, dilimde kaldı feryat.

Hayatımın lalezarından ayırdın,

Yakıp canımı, külümü göğe savurdun.

Zavallı ana dayanamadı; mezarı kucaklayıp feryat etti. Otabek de mezarın yanına diz çöküp gözyaşıyla toprağı çamur edip durdu... Kutidar levhanın karşısındaydı. Levhayı okuyup çıktıktan sonra o da hıçkıra hıçkıra ağlayıverdi. Yarım saat kadar bu hâlde kaldılar.

Kur'an okumaya hiç kimsede mecal yoktu.

Karşıdaki binaya Yusufbek Hacı tarafından konan hafız bunların hâlini anladı. Yavaş yavaş hafızhaneden çıkıp geldi ve ötede oturup Kur'an okudu. Oftob Ayım'ın iniltisi yatışsa da gözyaşı dinmedi. Yalnız o değil, ötekiler de bu hâldeydi. Fatiha çekildikten sonra Kutidar ve Oftob Ayım hafıza para verdiler. Hafız gittikten sonra her biri kendini toparlayıp ayrı ayrı Kur'an okuyup bağışladılar; sonra yavaş yavaş yol alıp mezarla vedalaştılar. Sanki Kumuş «benden razı olun!..» diye annesine hitap ediyor; Oftob Ayım arkasına baka baka ağlayarak geliyordu... Otabek onları eve bırakıp mezarın yanına geldi ve bütün gece orada kaldı. Sabahleyin Hasanali arabayı koşup hazırlamış; ufak tefek arabaya taşınıyordu. En son Oftob Ayım Kumuş'un giysileri ve Yadigârbek'i kucaklayıp çıktı; sonra Yusufbek Hacı ile Kutidar göründüler. Kutidar vedalaşıp arabaya çıktığında sokak tarafından Otabek gelip durdu; gelip atın dizginini tuttu ve atın üstüne binmiş Hasanali'ye — «inin attan!» dedi. Hasanali attan indi. Otabek sıçrayıp ata bindi ve Kutidar'dan sordu:

— Atı süreyim mi?

Kutidar ile Hacı anlaşamayıp birbirlerine baktılar. Dehlizde duran Özbek Ayım kapıdan gözetleyiverdi. Kutidar ses çıkarmadığı için Otabek kendi kendine atı sürüverdi.

— Hoşça kalın!

— Hayırlı olsun!

Margilan'a gidecek olan Hasanali sersemleyip sokağın ortasından Hacı'ya baktı. Hacı dehlizdeki Ayım'a yan gözle göz ucu attı... Otabek arkasına bakmadan arabayı sürüyordu...$kitap$, 1349) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otkan-kunlar', 'tr', 57, $kitap$57. Son$kitap$, $kitap$Bir yıl sonra Otabek Usta Alim ile birlikte Taşkent'e geldi. Hacı ve Özbek Ayım ağız açıp ondan incinemediler. O misafirler gibiydi. Ne babasıyla ne de annesiyle açılıp konuştu. Usta Alim ile bir hafta kadar Taşkent'te durup en son akşam yapayalnız Kumuş'un mezarının yanında oldu. Gece mehtaplı, mezarlık sessiz mi sessiz; uzaktan Kur'an sesi duyuluyordu. İki çınar dallarına konup oturan üç dört baykuş, mezarın yanına diz çökmüş Otabek ve aşağı yukarı tümsek tümsek mezarlar bu tilavete dinleyici gibiydiler. Kur'an ayetleri mezarlık içine ağır bir ahenkle akıyordu. Mezarın yanına diz çöken delikanlının gözyaşları da Kur'an ayetlerine karışıp akıyordu.

Bir saat kadar sonra tilavet durdu. Otabek takatsizleşip ayağa kalktı ve arkasındaki yarı çıplak gölgeyi görüp birkaç adım mezar tarafına geriledi... Gölge yalvarır gibi ona yakın yürüyüp geldi...

— Kim bu?

— Ben Kumuş!..

Otabek ses sahibini tanıdı. Bu deli Zeynep'ti.

— Git buradan!

— Ben Kumuş! — dedi yine Zeynep; ama gitmekten başka çaresi kalmadı. Zira dünyadaki en yakın kişisi ona «git!» emrini vermişti. Zeynep arkasına baka baka Otabek'ten uzaklaştı. Otabek dönüp ona bakmadı; mezarın yanına diz çöktü... Ertesi gün Özbek Ayım ağlaya ağlaya Yadigârbek için diktirdiği giysileri oğluna teslim etti. Otabek Usta Alim ile birlikte Margilan'a gitti. Bundan sonra Otabek Taşkent'e dönüp gelmedi; birkaç kez Özbek Ayım'ın kendisi Margilan'a gidip geldi. 1277 yılının güz sıralarında olsa gerek, Yusufbek Hacı Kanaatşah'tan bir mektup aldı. Kanaatşah Evliya Ata'dan yazıyordu:

«Oğlunuz Otabek bir kişiyle daha bizim ordudaydı. Almaata üstündeki Rus ile çarpışmamızda ilk safımızı bu iki delikanlı aldı ve kahramanca savaşıp şehit oldu. Ben kendi elimle ikisini defnettim...»

Yusufbek Hacı hatm-i Kur'an yapıp yurda pilav verdi; Özbek Ayım kara giyip yas açtı.

Bitti

YAZARDAN

Son Margilan'a gidişimde yakın arkadaşlardan Yadigârbek hakkında soruşturup öğrendim: Yadigârbek bu asrın on dokuz ve yirminci kıtlık yılları arasında vefat edip ondan iki oğul kalmış. Oğullarından biri bugün Margilan'ın sorumlu işçilerinden olup ikincisi Fergana basmacıları arasındaymış. Bugün namı nişanı yok; ölüsü dirisi belli değil, diyorlar.$kitap$, 126) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
