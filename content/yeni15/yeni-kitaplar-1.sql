-- 15 yeni kitap (5 Türkçe, 5 Özbekçe, 5 İngilizce; hepsi kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/5 — dosyaları SIRAYLA çalıştır. Bu dosyada: degirmen, kagni, yeni-dunya, sirca-kosk
begin;
-- degirmen (16 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('degirmen', $kitap$Sabahattin Ali$kitap$, array['oyku', 'klasik']::text[], '#4A3424', '#F4E8D6', null, $kitap${"tr": "Sabahattin Ali'nin ilk öykü kitabı (1935): bir Çingenenin aşkını anlatan Değirmen'den Kanal'a, Candarma Bekir'den Komikişehir'e Anadolu'nun yoksul insanları.", "en": "Sabahattin Ali's first story collection (1935): from \"The Mill\", a Roma man's tale of love, to \"The Canal\" and \"Gendarme Bekir\", the poor people of Anatolia.", "uz": "Sabahattin Alining birinchi hikoyalar toʻplami (1935): lo‘lining muhabbati haqidagi «Tegirmon»dan «Kanal» va «Jandarm Bekir»gacha — Anadoluning kambag‘al odamlari."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('degirmen', 'tr', $kitap$Değirmen$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'degirmen' and lang = 'tr' and idx >= 16;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 0, $kitap$Değirmen$kitap$, $kitap$Hiç sen bir su değirmeninin içini dolaştın mı adaşım?..

Görülecek şeydir o... Yamulmuş duvarlar, tavana yakın ufacık pencereler ve kalın kalasların üstünde simsiyah bir çatı... Sonra bir sürü çarklar, kocaman taşlar, miller, sıçraya sıçraya dönen tozlu kayışlar... Ve bir köşede birbiri üstüne yığılmış buğday, mısır, çavdar, her çeşitten ekin çuvalları. Karşıda beyaz torbalara doldurulmuş unlar...

Taşların yanında, duman halinde, sıcak ve ince zerreler uçuşur. Halbuki döşemedeki küçük kapağı kaldırınca aşağıdan doğru sis halinde soğuk su damlaları insanın yüzüne yayılır...

Ya o seslere ne dersin adaşım, her köşeden ayrı ayrı makamlarda çıkıp da kulağa hep birlikte kocaman bir dalga halinde dolan seslere?.. Yukarıdaki tahta oluktan inen sular, kavak ağaçlarında esen kış rüzgârı gibi uğuldar, taşların kâh yükselen, kâh alçalan ağlamaklı sesleri kayışların tokat gibi şaklayışına karışır... Ve mütemadiyen dönen tahtadan çarklar gıcırdar, gıcırdar...

Ben çok eskiden böyle bir değirmen görmüştüm adaşım, ama bir daha görmek istemem.

* * *

Sen aşkın ne olduğunu bilir misin adaşım, sen hiç sevdin mi?..

Çoook desene! Sevgilin güzel miydi bari? Belki de seni seviyordu... Ve onu herhalde çok kucakladın... Geceleri buluşur ve öperdin değil mi? Bir kadını öpmek hoş şeydir, hele adam genç olursa...

Yahut sevgilin seni sevmiyordu... O zaman ne yaptın? Geceleri ağladın mı?.. Ona sararmış yüzünü göstermek için geçeceği yolda bekledin, ona uzun ve acındırıcı mektuplar yazdın değil mi?..

Fakat herhalde ikinci bir aşka atlamak senin için o kadar güç olmamıştır. İnsan evvela kendi kendisinden utanır gibi olur, ama bilir misin, bizim en büyük maharetimiz nefsimizden beraat kararı almaktır. Vicdan azabı dedikleri şey, ancak bir hafta sürer. Ondan sonra en aşağılık katil bile yaptığı iş için kâfi mazeretler tedarik etmiştir.

Ha, sonra bir üçüncü, bir dördüncüyü sevdin ve bu böyle gidiyor.

Peki ama, bu sevmek midir be adaşım, bir kadını öpmek, onu istemek sevmek midir?..

Çırçıplak soyunarak şehrin sokaklarında koşabiliyor musun?..

Bir bıçak alarak kolundaki ve bacağındaki adalelere saplamak ve böylece bir nehre atılarak yüzmek elinden geliyor mu?

Bir şehrin adamlarını öldürmek cesareti sende var mı? Bir minareye çıkarak bütün dünyaya işittirecek kadar kuvvetle bağırabilir misin?

Aşk sana bunları yaptırabilir mi? İşte o zaman sana seviyorsun derim...

Sen sevgiline ne verebilirsin sanki? Kalbini mi? Pekâlâ, ikincisine? Gene mi o? Üçüncü ve dördüncüye de mi o?.. Atma be adaşım, kaç tane kalbin var senin?.. Hem biliyor musun, bu aptalca bir laftır: Kalbin olduğu yerde duruyor ve sen onu filana veya falana veriyorsun... Göğsünü yararak o eti oradan çıkarır ve sevgilinin önüne atarsan o zaman kalbini vermiş olursun...

Siz sevemezsiniz adaşım, siz şehirde yaşayanlar ve köyde yaşayanlar; siz, birisine itaat eden ve birisine emredenler; siz, birisinden korkan ve birisini tehdit edenler... Siz sevemezsiniz. Sevmeyi yalnız bizler biliriz... Bizler: Batı rüzgârı kadar serbest dolaşan ve kendimizden başka Allah tanımayan biz Çingeneler.

Dinle adaşım, sana bir Çingenenin aşkını anlatayım...

* * *

Bir gün —karların erimeye başladığı mevsimdeydi— bütün çergi,! —otuza yakın kadın, erkek ve çocuk, dört beygir ve iki defa o kadar da eşek- Edremit tarafına doğru göçüyorduk.

Can sıkan ve bize hiç uymayan bir kıştan sonra ısıtıcı güneş ve yeni belirmeye başlayan yeşillikler hepimize tuhaf bir oynaklık vermişti. Sırtlarında beyaz ve kısa bir gömlekten başka bir şeyleri olmayan küçük çocuklar hiç durmadan koşuyorlar, bağırıyorlar ve şose yolunun kenarındaki hendeklerde yuvarlanıyorlardı.

Delikanlılar keman ve klarnet çalarak yürüyorlar, genç kızlar parlak sesleriyle su gibi türküler söylüyorlardı.

Ben de etrafı gözden geçirerek bir köy, bir çiftlik, yanında kalabileceğimiz bir yer araştırıyordum.

İkindiye doğru siyah zeytin ağaçlarının arasında yükselen açık renkli çınar ve kavaklar gözüme ilişti. Burası küçük bir değirmendi. Suyu bol bir çay küçük söğüt ağaçlarının arasından geçtikten sonra dar ve taş bir mecraya giriyor, oradan da dört tane tahta oluğa taksim oluyordu.

İhtiyar çınarlar çukura gömülen eski değirmenin siyah kiremitli çatısını örtüyorlar ve ön tarafındaki geniş meydanı gölgeliyorlardı.

Ağaçların hışırtısını bastıran bir gürültüyle değirmenin altından fıkırdayıp çıkan köpüklü sular iki sıra taze kavağın ortasından geçip ilerideki sazlıkta kayboluyordu.

Burada çergilemek hiç de fena değildi. Yüklü eşeklerle sık sık gelip giden köylülerden, değirmenin işlek olduğu anlaşıliyordu. Ve bir kurşun atımı ötede beyaz minaresiyle bir köy görünüyordu.

Daha çadırları kurmadan Atmaca, klarnetini alarak, kanatlarının biri açık duran kocaman kapıya yanaştı, çalmaya başladı.

İçeride sesi duyan köylüler, oraya birikerek dinliyorlardı. Değirmenci de bunların arasındaydı, beyaz sakalını karıştırarak lakayt gözlerle bakıyordu.

Bilir misin adaşım, bu köylüler tavuk ve oğlak çaldığımızı söyleyerek bizden şikâyet ettikleri halde bizi gene severler.

Aralarında bir kileye yakın buğday toplayarak Atmaca'ya verdiler. Ve değirmenci buna iki çömlek de yoğurt ilave etti.

Biz bu güzel kabulden cesaret alarak, biraz ötedeki zeytin ağaçlarının arasında çadırlarımızı kurduk.

* * *

İşler iyi gidiyordu. Kadınlar taze söğütlerden yaptıkları sepetleri yakın köylerde satmakta güçlük çekmiyorlardı. Çalgıcılarımız yarım gün uzaktaki köylerden bile düğüne çağırılıyorlardı.

Atmaca tabii en baştaydı...

Sen bu Atmaca gibisine daha rastlamamışsındır.

Bir kere heybetli delikanlıydı: Yağız derisi, yüzüne delice dökülen simsiyah saçları ve koyu gözleri...

Sonra burnu... Uzun, sivri, ucu biraz aşağı kıvrık burnu...

Bunun için biz ona Atmaca derdik...

Başı, geniş omuzlarının üstünde bir Arap atındaki gibi dik dururdu ve bir Arapatı ondan daha çevik değildi...

Bütün çergilerde onun cesareti, onun güzelliği, onun çalgısı söylenirdi.

Başka Çingeneler gibi çalmazdı o, adaşım: Bir kere nota bilirdi. Şehir mektebini okumuş, bitirmişti; sonra içliydi...

Sanırdın ki, klarneti çalarken, havayı ciğerlerinden değil, doğrudan doğruya yüreğinden veriyor.

Geceleri tek başına bir ağacın dibine çekilirdi. Biz de çadırların önüne çıkıp yüzükoyun yatar, çenemizi toprağa dayayarak onu dinlerdik.

Hiçbir sevgilisi yoktu. Ne geçtiğimiz Türkmen köylerindeki al yanaklı güzeller, ne de ince dudaklı Çingene kızları onun bakışlarını bir andan fazla üzerlerinde alıkoyabilirlerdi...

Halbuki çalgı çalarken büyük gözlerinde oradaki kivilcımları söndürmek ister gibi- bir nem belirdiğini, esmer yanaklarında —bir ateşe rastgelmiş gibi derhal kuruyan- birkaç ufak damlacığın yuvarlanmak istediğini hep görmüştük.

Çok konuşmaz, konuştuğu zaman da içindekilerden bize bir şey sezdirmezdi. Neler hisseder, neler düşünürdü? Onu bu dünyaya bağlayan şey neydi? Hiçbirimiz bilmezdik. Acaba birisini sevdiği için mi, yoksa hiç kimseyi sevemediği için mi, bu kadar yanık, bu kadar derinden çalıyordu?..

Ara sıra uzun müddet kaybolur, başka çergilerde dolaştığı, şehirlere inip büyük beylerin meclisine girdiği söylenirdi.

Kasabadaki efendiler ona akran muamelesi ederlerdi, fakat o davarlardan bizimle beraber koyun uğrular,? düğünlerde bizimle beraber çalgı çalardı.

* * *

Hemen her akşam değirmenin önündeki meydanlıkta toplanıp ahenk yapıyorduk. Şimdilik bir şey anaforlamadıımız için değirmenci de memnundu. Kızıyla beraber büyük çınarın altına bir hasır atıyor, bağdaş kurup oturarak bizi dinliyordu.

Değirmencinin kızı tam bir köy güzeliydi.

Yuvarlak bir yüzü, kalın dudakları, kalçalarına kadar uzanan ince örgülü saçları vardı.

* * *

Ama yüzü hep soluktu. Etrafındaki şeylere, kendisiyle alışverişi yokmuş gibi, dümdüz bir bakışı ve dudaklarının kenarından dökülüyormuş gibi, isteksiz bir gülüşü vardı.

Bu kızcağız sakattı adaşım, küçükken sağ kolunu değirmenin çarklarından birine kaptırmıştı.

Şimdi onun yerinde şalvarının beline iliştirilen boş bir yen sallanıyordu.

Ve bu onu insanlardan ayırıyordu.

Düşünebilir misin, güzel bir kızın bir kolu olmazsa bu ne demektir? Derenin üst başında çıpıl çıpıl yıkanan genç kızlara karışamıyordu. Vücudunu ve ondaki ayıbı her zaman örtmeye mecburdu...

Geceleri birbirlerinin evinde toplanıp cümbüş yapan kızlarla da birleşemezdi, çünkü ne tef çalmak, ne de parmaklarının arasına tahta kaşıklar alarak oynamak elinden gelirdi...

Belli ki onun bütün çocukluğu bitmez tükenmez bir hasretle geçmiş; belli ki zeytin dallarına sincap gibi tırmanan, birbiriyle alt alta, üst üste güreşen, değirmenin önünde erkek çocuklarla su fışkırtmaca oynayan akranlarına bir duvara yaslanarak istek dolu gözlerle bakmıştı.

Şimdi bütün bunlara alışmış görünüyordu. Başka insanların yaptığı birçok şeyleri yapmak hakkının kendisinde olmadığını biliyor ve hiçbir şey istemiyordu.

Değirmenin kapısı yanındaki taş sedire saatlerce oturup meydanda eşelenen tavuklara, yahut kocaman çınarın kıpırdayan yapraklarına yarı yumuk gözlerle bir bakışı vardı ki, adamı ağlamaklı ederdi.

Geceleri babasıyla beraber gelir, onun yanında diz çöküp oturarak bize bakardı...

* * *

Sözü kısa keselim adaşım, bizim mağrur ve insafsız Atmacamız, değirmencinin bu sakat kızına vuruldu.

Tavuslara, sülünlere bakmaya tenezzül etmeyen yabani kuş, kanadı kırık bir çulluğun şikarı” oldu.

Eyvah bana ki meselenin çok geç farkına vardım. Ben anladığım zaman alev saçağa sarmıştı... Yoksa çoktan çergiyi toplar, başka yere göçerdim...

Atmaca hiç kimseyle konuşmuyor, düğünlere gitmiyor, zeytinlerin altında tek başına çalıyordu. Ama geceleri çınarın altında adamakıllı coşar, gözlerini kıza diker, üfler, üflerdi...

Ve biz titrediğimizi, bağırmak, konuşmak yahut yerlere atılıp ağlamak istediğimizi hissederdik...

Onun çalışında, bir ateş yığını etrafında haykıran ateşe tapanların, yahut batmakta olan bir gemiye çarpan dalgaların feryadı ve inleyişi vardı.

Atmaca'nın kanatları düşmüştü adaşım. Sarardıkça sararıyordu. Değirmencinin köye indiği günler kapının yanındaki taş sedirde kızla beraber oturduğunu ve tırnaklarını parçalamak ister gibi, iki tarafındaki sert kayada gezdirdiğini görünce, bu işin böyle gitmeyeceğini anladım...

Bir gece onu çağırdım, derenin alt başına gittik, kavak fidanlarının arasına oturduk.

Çakıllarda acele acele seken sulardan ve uzaklardan gelen bir kurbağa sesinden başka hiçbir şey duyulmuyordu.

Atmaca önüne bakıyor, niçin çağırdığımı, ne söyleyecegimi sormuyordu.

Elimi omuzuna koydum, gözlerini bana kaldırdı:

“Seviyorsun!..” dedim.

“Öyle...” dedi.

“Ne yapacaksın?..”

Bu sualin cevabını bulmak ister gibi gözlerini yukarıya, yıldızlı göğe çevirdi; uzun uzun baktı, birdenbire:

“Sen bizim çeribaşımızsın” dedi, “gezdiğin yerler benden çok, tecrübelerin fazla, aklın, dirayetin bütün Çingenelerden üstündür. Sana açılmalıyım...”

* * *

Gözlerini hiç indirmeden, sanki yıldızlara anlatıyormuş gibi söylemeye başladı:

“Onu seviyorum, ne yapacağımı da hiç düşünmedim. Sen benim sevmemin nasıl olacağını bilirsin... Ben ki arkamdan uşaklarını koşturan konak sahibi hanımlara başımı çevirmedim, yedi köye hükmeden eşraf bana gelip “Kızım senin için yataklara düştü, Çingene olduğunu unutup seni evlat gibi sineme basacağım, yalnız gel, gel de kızımızı kurtar!..’ diye yalvardılar da, gene cevap vermeden yoluma gittim; işte şimdi bu bir kolu olmayan kızı seviyorum.

“Onu alamam, onu kaçıramam... Halbuki o da beni seviyor. Bunu bana evvelisi gün ağlayarak söyledi. “Gel” dedim, “beraber kaçalım.” Acı acı güldü, “Ağam” dedi, “ben senden noksanım, bana sadaka mı veriyorsun?..” Onu nasıl sevdiğimi anlattım: Bana kolunun yerine kalbini veriyorsun, dedim, bir kalp bir koldan daha mı az değerlidir?

“Tekrar gözyaşları boşandı. “Olmaz” dedi, “düşün ki her karşına çıktığımda senden utanacağım, başım yerde olacak, beni böyle zelil etmek ister misin? Bırak beni, ne olduğumu bilerek ihtiyar babamın yanında kalayım, sen de bir daha buralara uğrama. Bana sakatlığımı unutturarak deli deli rüyalar gördürdün, seni ömrümün sonuna kadar unutamam, ama olmayacak şeylere beni inandırmaya kalkma, eğer sa- аер beni seviyorsan hemen buralardan git!..’”

Atmaca burada bir nefes aldı ve gözlerini yere indirdi:

“Düşünüyorum, birleşirsek bu ikimiz için de sahiden azap olacak. Aramızda anlaşılmaz, boğucu bir havanın dolaştığını hissedeceğiz. Eğer o bana açılamaz, bana naz edemez, bana içinden geldiği gibi sarılamazsa, gözleri her zaman “Ne diye gençliğini benim için nara yaktin,’ sana yazık değil mi?” demek isterse, ben ne yaparım? Her sözümden, her tavrımdan alınır, kızsam ona dokunur, sevsem ona acıyormuş gibi gelir, kucaklasam boş olan kolunun yerinde bir sızı duyar ve bunlar hep böyle sürüp gider...

“Ne yapacağımı, bu halin beni nereye götüreceğini sorma, bende artık kuvvet yok, akıl yok, düşünce yok, yalnız aşk var. Mavzer kurşunu gibi çarptığını yere seren bir aşk... Senin Atmacan artık kanatlarını kımıldatacak halde değill..”

Sustu, son sözler öyle acınacak bir tavırla ağzından dökülmüştü ki, fazla bir şey sormaya, hatta teselli etmeye kalkışmadım, ona bu halde ne söz söylenebilir, ne de o söyleneni duyardı.

Koluna girip çadıra kadar götürdüm.

İşler gittikçe sarpa sarmıştı adaşım, Atmaca'nın hali beni korkutuyordu. Fakat yapılacak hiçbir şey yoktu. Şimdilik işi oluruna bırakmaya karar vererek yattım. Bütün gece, büyük çınarın altında kollarını açarak sabırsızca bekleyen Atmaca'yı ve dudaklarının kenarında geniş bir sevinç, soluk yanaklarında görülmemiş bir pembelikle ona doğru koşan değirmencinin kızını gördüm. Fakat birbirinin kucağına atılacakları zaman şekli belli olmayan tuhaf bir cisim ikisinin arasına giriyor, bir çark gibi fırıl fırıl dönerek ve gittikçe büyüyerek onları ayırıyordu.

* * *

Günler, kuvvetli bir rüzgârın sürüklediği beyaz bulut kümecikleri gibi birbiri arkasına geçip gidiyorlardı. Ve biz, bunların sonunda muhakkak bir fırtına kopacağını seziyorduk. Herkes müthiş bir şeyden korkuyor gibiydi. Bütün çergiyi ağır bir durgunluk kaplamıştı.

İhtiyar ve tecrübeli Çingene karıları bildikleri afsunları okuyorlar, bütün iyi ve fena ruhları zavallı Atmaca'nın imdadına çağırıyorlardı. O, gittikçe çöken yanakları, nereye baktığı belli olmayan şaşkın gözleriyle geçerken delikanlılar başlarını yere eğiyorlar, genç kızlar ölü gibi sararan benizleri ve titreyen dudaklarıyla arkasından bakıyorlardı.

Kadın, erkek, genç, ihtiyar hiçbir şeye karar veremeyerek bekliyorduk. Sanki serseri bir rüzgâr kafalarımızdan her düşünceyi silip süpürüyor, bizi şaşkın ve meyus buralarda bırakıyordu.

* * *

Bir gün Atmaca yanıma sokuldu.

“Bu akşam değirmende ahenk yapacağım, ben ihtiyarla konuştuml..” dedi.

Hafif yağmur çiseliyordu. Akşama kuvvetli bir yaz sağanağı gelmesi çok mümkündü. Bunu ona da söyledim.

“Değirmenin içinde çalacağıml” dedi.

“Değirmen geceleri de işliyor, o gürültüde mi?”

Tuhaf tuhaf güldü:

“Korkmal” dedi, “klarneti o gürültüde de size duyururum. Nefesim daha o kadar kuvvetten düşmedi.”

Yağmur akşama doğru sahiden arttı. Karşı tepedeki palamut ormanına birbiri arkasına yıldırımlar düşüyor, iri damlalar zeytin ağaçlarının siyah yapraklarını garip tıpırtılarla oynatıyordu.

* * *

Hepimiz değirmenin içine dolduk. Tavanda sallanan iki tane gaz lambası etrafa yarım bir aydınlık serpiyordu ve çarklar, taşlar, tozlu kayışlar dönüyorlar, dönüyorlardı.

Hepsinin birden çıkardığı yırtıcı gürültü yağmurun alçak tavandaki kesik hıçkırığına karışıyor, birbirini kovalayan gök gürültüleri bu korkunç ahengi tamamlıyordu.

Değirmenci ve kızı duvarın dibindeki sedire oturmuşlardı. Sallanan lambalar genç kızın yüzünde acayip gölgeler oynatıyordu.

Bütün gürültüleri bastıran ince bir ses birdenbire yükseldi: Kendisini değirmenin karanlık bir köşesine çeken Atmaca çalmaya başlamıştı.

Adaşım, ben o gece dinlediğim şeyleri öldükten sonra bile unutamam.

Dışarıda fırtına gittikçe artıyor ve rüzgâr ıslak kamçısını kerpiç duvarlarda gezdiriyordu. Yükselen sular tahta oluklardan taşıyor, haykıra haykıra yerlere dökülüyordu.

İçeride taşlar nihayetsiz bir coşkunlukla homurdanıyor; çılgın gibi dönen kayışlar şaklıyor; birbirine geçen tahta çarkların dişleri ağlar gibi gıcırdıyordu. Ve bunların hepsini bastıran deli bir ses kâh yalvarıyor, kâh hiddetle kıvranıyor, susacak gibi olduktan sonra tekrar yükseliyordu.

Alacakaranlıkta Atmaca'nın siyah ve parlak gözleri hiç kıpırdamadan genç kıza bakıyorlardı, genç kızın acınacak bir perişanlıkla çırpınan büyümüş gözlerine...

Ve öyle şeyler çalıyordu ki adaşım, onları anlatmaya bizim kullandığımız kelimelerin takati yoktur...

Bazen okşayan, ısıtan bir sabah güneşiydi... Fakat derhal yüzümüzü yırtan, gözümüzü kör eden, içindeki ateşleri kum tanesi gibi etrafa saçan bir çöl fırtınası oluyor, yahut bağrımıza işleyen bir bıçak haline geliyordu.

Son ve keskin bir çığlıktan sonra Atmaca'nın ayağa kalktığını gördüm. İki üç adım ilerledi ve klarneti bir köşeye fırlattı.

Herkes doğrulmuştu. Üzüntülü gözlerle ona bakıyorlardı. O, yüzüne büsbütün dökülen kara saçlarını eliyle geriye attı. Birdenbire çukura gitmiş gibi görünen gözlerle etrafını araştırdıktan sonra onları değirmencinin kızına dikti, uzun uzun baktı...

O dakikayı ömrümde unutamam adaşım; dışarıda fırtına arttıkça artmıştı, duvarlar sarsılıyor, tepemizdeki kiremitler uçuyordu. Ve değirmen, azgın bir hayvan, homurduyor ve dönüyordu. Ve o, lambanın sönük ışığında, olduğundan daha büyük, adeta bir gölge gibi duruyordu. Gözleri genç kızın üzerindeydi. Tahammül edilmez bir acı yüzünün şeklini tanınmayacak hallere sokmuştu. Kâh esmer derisini şişiren bir kan gözlerinin kenarına kadar fırlıyor, kâh dişlerinin arasında ezilen dudakları bile bembeyaz oluyordu. O dudaklar ki, bir şey söylemek ister gibi kıpırdıyorlardı ve kenarları ağlayacak gibi aşağıya çekiliyordu.

Bu bakış ancak bir an kadar sürdü. Sonra gözkapakları yavaşça düştüler ve o, yere yıkılacak gibi sallandı. Fakat hemen kendisini topladı. Bir kere daha etrafına bakındı. Sanki bir imdat bekliyor gibiydi: Kendisini bu kahredici, bu parçalayıcı ağrılardan kurtaracak bir imdat... Nihayet kafasına bir şey vurulmuş gibi inledi. Gerisingeriye dönerek değirmenin öbür başına, çarkların ve kayışların kudurmuşçasına döndükleri köşeye doğru atıldı.

Bir nefes alımı kadar hepimiz olduğumuz yerde kaldık, sonra delice bağırarak arkasından koştuk...

Heyhat adaşım, çok geçti. Atmaca yerinden fırlayan ve “iş işten geçti” demek isteyen gözlerle bize doğru geliyordu.

Sağ kolu yerinde değildi ve oradan oluk gibi kan fışkırıyordu. Birkaç adımdan sonra sendeledi, ayaklarımızın dibine yıkıldı.

* * *

İşte adaşım, sana seven bir Çingenenin hikâyesi.

Çiçeklerin açtığı mevsimde, senin kollarına yaslanan ve çiçekler kadar güzel kokan bir vücutla uzak su kenarlarında oturmak ve öpüşmek, yoruluncaya kadar öpüşmek hoş şeydir...

Seni gördüğü zaman zalimce başını çeviren mağrur bir dilberin kapısı önünde ve ay ışığı altında sabaha kadar dolaşmak, bunu candan arkadaşlara ağlayarak anlatmak —söz aramızda— gene hoş şeydir.

Fakat sevgili bir vücutta bulunmayan bir şeyi kendisinde taşımaya tahammül etmeyerek onu koparıp atabilmek, işte adaşım, yalnız bu sevmektir.$kitap$, 1654) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 1, $kitap$Kurtarılamayan Şaheser$kitap$, $kitap$Genç şair siyah meşin ciltli ufak kitabı havaya kaldırarak bağırdı:

“Bundan daha yükseğinin bulunduğunu söyleyemez, sevgilim benim eserimden daha güzelini okuduğunu iddia edemez ya.”

Gözlerinde, erimiş bir madenin oynak parlaklığı ve yanık yüzünde bir ekmek kabuğunun kırmızımtırak donukluğu vardı.

Yer ayaklarının altından itiyormuş, yahut gökyüzü kendisini çekiyormuş gibi yukarıya uzanıyor; vücudunu insanlıktan ayıran bir buğu, hareketlerine gökyüzündekilere mahsus sarhoşluğu veriyordu. Çimenler üzerinde uçuşan beyaz kâğıtlar, ki bunlar elindeki şaheserin müsveddeleriydi, yüzüne sisten yaratılmış küçük kuşlar gibi dokunup geçiyorlar ve sonra bahçedeki beyaz güllerin, kan rengi karanfillerin, bıçak gibi keskin kokulu sardunyaların, yaşmaklı bir kadına benzeyen zambakların, ince sapları üzerinde alevli bir meşaleyi hatırlatan lalelerin ve renkli maskeleriyle eski Yunan aktörlerini andıran hercaimenekşelerin üstüne konuyorlardı.

Ve genç şair gülüyordu, yüzünün hiçbir çizgisini değiştirmeyen fakat bir nehir coşkunluğuyla dökülen bir gülüş esmer yanaklarına yayılıyordu.

Çünkü o bugün şaheserini bitirmişti.

Siyah meşin ciltli kitabın sahifelerine bakarak haykırdı:

“Artık hiç kimse benden yüksek değildir; Homeros veya başkası! Ben bunlara da tepeden bakıyorum. Ve sevgilim benden daha iyi yazanları gösteremeyecek. Ancak herkesten yüksek şeyler yaratırsam beni seveceğini söylemişti. İşte, benden evvel gelenlerin ve benden sonra gelecek olanların yetişemeyecekleri yüksekliğe çıktım. Ve yalnız kendisi için yazdığım bu kitabı ona verdiğim zaman o da benim için sakladığı kalbini verecek...”

Kitabın sahifelerinden gözlerini ayırmayarak yürüdü. Islak çimenleri çiğneyerek ve ayağının altında ezilen menekşelere dikkat etmeyerek, iki tarafı mermer direkli bir kapıdan evine girdi.

Ve şaheserini sevgilisine yolladı.

* * *

Tam sekiz sene evveldi ve o zaman genç şairin şakaklarında şimdiki gibi beyaz teller, gözlerinin kenarlarında yorgunluk çizgileri yoktu. Yüzünün derisi beyaz bir güle, dudakları kırmızı bir güle benzerdi. Ve memleketin kadınları onun şiirlerini sonsuz bir baygınlık ve şehvetle okurlardı. Bu esnada gözlerinin önüne mısraları gibi tatlı ve ince endamıyla genç şair gelirdi.

Fakat güzelliğinin derecesi insan güzelliği hudutlarını aşan bir genç kız vardı ki bunlara istihfafla? dudaklarını bükmek acayipliğinde bulunuyordu.

Ve genç şair, yazıları karşısında kendinden geçmeyen bu fevkalade kızı seviyordu...

“Sevgilim” dedi, “mısralarım ki Hind'in ipeklileri kadar ince dokunmuş ve İran'ın kıymetli halıları gibi hünerli renklerle süslenmiştir, niçin senin kalbini heyecana getiremiyorlar? Geceyi terennüm eden şarkılarım sana kendi gözlerini, gün doğuşunu anlatan şarkılarım sana dudaklarının rengini hatırlatmıyor mu? Dalgalara ait şiirlerimde dağınık saçlarının tellerine rast gelmiyor musun?”

“Belki böyle olabilir...” diye genç kız cevap verirdi, “belki böyle olabilir genç şair, fakat benim seni sevmem için daha başka şeyler yazabilmen lazımdır. Bana tanımadığım şeylerden, saklı güzellikler ve hakikatlerden bahsedebilir misin? Ve bunları herkesten daha güzel olarak yazacak kudreti kendinde buluyor musun?

“Güzel yazıyorsun ey şair, derin ve azametlisin, fakat Fuzüli daha derin, Goethe daha azametli değil miydi?

“Söyle, ihtiras ve çılgınlıkta Shakespeare’i, istihza ve ıstırapta Dante'yi geçebilir misin?”

Ve genç şair anlıyordu ki, bu büsbütün başka bir mahluktur. Kadınları hayran eden, çeken şeylerin buna tesiri yok. Çünkü bu kızın gözleri baktığı şeyleri görüyordu ve sinirlerinde hissetmek, kafasında düşünmek kabiliyeti vardı...

Ve genç şair cevap verirdi:

“İçimdeki ateş, herkesin ısınmak için bana sokulmasına kâfiydi. Ben de onu üfleyip çoğaltmak, orada bir yangın yapmak ihtiyacını duymuyordum... Lakin, ey sevgilim, görüyorum ki bu, kıvılcımlarını senin kalbine sıçratamayacak kadar fersizmiş. Fakat bunu yanardağ yapacak kudret bile bende var. Sana söylediklerini aratmayacak eserleri getireceğim, sevgilim ve o zaman kalbini bana vereceksin...”

“Ve o zaman kalbimi sen alacaksınl..”

Ve genç şair bir ay şehrin etrafındaki ormanları dolaştı, ki orada yerlere kadar uzanan dalların pembe dudaklı çapkın gelinciklerden, sarışın ve hayalci papatyalardan aldığı gürültüsüz öpücüklere, yalnız sinsi sinsi yürüyen yabankedileriyle, daima koşan ürkek karacalar mâni oluyorlardı.

Ve bir ay geniş nehirlerin üzerinde kayıkla dolaştı ki, orada, boyalı teknelerinde ağlarını temizleyen ihtiyarlar, tatlı sesli su perilerinin toy balıkçıları bataklık sazlarının içine nasıl çektiklerine dair acıklı türküler söylüyorlar ve geceleri küçük balıklar, ayın nehre avuç avuç serptiği gümüş kırıntılarını toplamak için, suyun üstünde sıçrıyorlardı.

Ve bir ay, geceleri şehrin içinde gezerek, birbirinin göğsünde uyuyan çiftleri, sokaklarda bir tek gölge halinde dolaşan sevdalıları gördü. Korulardaki sık ağaçların altını ve alçak duvarlı bahçelerde ay ışığının giremediği karanlık köşeleri gözetleyerek sonsuz veda monologlarını veya kıskanç âşıkların yeis!! dolu şikâyetlerini dinledi.

Ve üç ay sonra, gümüş bir kalemle gümüş ciltli bir def-

Fakat bu defter, zehirli dikenlerle yazılmış gibi acı satırları taşıyan bir cevapla geri geldi. Genç kız:

“Heyhat, zavallı şairim” diyordu, “şiirlerin ihtiyar ve zengin çiftlik sahibinin kızını ağlatacak ve valinin mağrur yeğenine önünde diz çöktürecek kadar güzeldir. Sokaktan geçtiğin zaman kadınlar pencerelerden eskisinden daha çok sarkacaklar, ihtimal minimini ipek mendillerini de -tabii dalgınlıkla— ayaklarının dibine düşüreceklerdir. Fakat bütün bunlar beni sana yaklaştırmaya kâfi değil...

“Gerçi gördüğün ve yazdığın şeyler fevkaladedir. Lakin ben de seninle beraber olsaydım onları aynı şekilde görecek değil miydim? Hangi şey bana bilmediklerimden bahsetti? Belki şiirlerin bizzat hayat kadar tesirli ve tatlı yazılmıştı, saf ve iyilikle doluydular, fakat söyle, Horatius senden kat kat tesirli ve tatlı değil miydi? Vergilius, ilahi Vergilius kadar temiz ve hayır isteyici olmak elinden geliyor mu?”

Genç şair tükenmez hıçkırıklarla minderlerin üstüne atıldı. Yüzükoyun kapanarak ağlıyor, ağlıyordu. Hayatlarında hiç sevmemiş olanların tahayyül edemeyecekleri bir acı onu boğuyor, sanki gür alevli bir meşale göğsünün içerisinde dolaşarak kaburgalarını yalıyormuş gibi kıvranıyordu.

Kendisini tutmak isteyerek, beyaz dişlerini mor kadife yastıklara geçirdi... Göğsünü saran bir sesle kesik kesik, “Yazacağım sevgilim” dedi, “sana istediklerini yazacağım! ..”

* * *

Ve genç şair altı ay memleketin bütün büyük filozoflarını, şairlerini dolaştı. Şehrin birinde, uzun siyah sakallı, tepeleri çıplak filozoflar, eskimiş cüppelerinin geniş kollarını sallayarak ona Aristoteles’ten, Epikür’den veya İbni Rüşd’den bahsettiler.

Ve gözlerinde, başka bir âleme bakmaktan doğan, hürmete layık bir mahmurlukla -ki genç şair bunu evvela açlıktan zannetmişti- ruhun ölmezliğinden ve değişmelerinden; fani olan eşyanın ebedi olan hayata ve fani olan hayatın ebedi olan eşyaya karşı vaziyetlerinden ve -kendilerinin buldukları— ebedi hakikate varmak felsefesinden; ezeli ve felsefi hayatın lezzet ve feragatiyle dünya hayatının ve zevklerinin süfliliğinden -ta belediye reisinin verdiği mükellef ziyafete geç kalmamak için bu asil konuşmayı kesinceye kadar- coşkunca bahsettiler.

Ve diğer bir şehirde, gür beyaz kaşlı, damarlı elli meşhur biyoloji âlimleri genç şaire karıncaların öğleden sonraki yaşayışları hakkında yeni nazariye ve tahminleri ihtiva eden yirmi muazzam ciltlik kitaplarını hediye ettiler.

Ve çalımsız bir evde, şatafatsız bir masanın başında toplanan beyaz ve nazik elli, ince yüzlü, parlak ve uzun saçlı, sihirli sözlü şairler, -muhayyilenin genişlemesine pek ziyade yardım eden- bir kâğıt oyunuyla meşgul olurlarken şiirden, sanattan ve bilhassa estetikten bahsettiler. Ve ona daha fazla alaka göstermek isteyerek önlerindeki küçük para kümesini bitiriveren bu kamil ölmezlerden bazıları, eve hülyalı bir loşluk veren sönük kandilin ışığında, derin ve binbir renkli şiirlerini okudular.

Ve keskin kokulu portakal bahçelerinde, erguvan renkli güller arasında, ay ışığının renklerini aksettiren firuze yüzükler, opal taşından küpelerle dolaşan ve küçük bir kuşa benzeyen başlarını şairin ipek harmanisinin arasına saklayan sevgilileri veya büyük bir gece şenliğine Lahur” şalından sarıkları, zebercet saplı asalarıyla, gümüş bilezikli zenci köleler arasında gelen ve Firdevsi'yi imrendirecek ilahi cenk kasidelerini gülümseyerek dinleyen uzun bıyıklı, heybetli sultanları onun taze muhayyilesinde yaşattılar.

Ve genç şair altı ay memleketin velut* ve bakir sanatkârları arasında seyahat etti. Köyün birinde, geniş yapraklı çınarların altında, rutubet kokan hasırlara oturarak, tepelerindeki saçları kazınmış buruşuk yüzlü ihtiyar saz şairlerini dinledi. Ve onlar buna öyle kahramanları terennüm ettiler" ki, zürafalar gibi koşan beyaz atlarıyla bir akbaba sürüsü halinde şehre iniyorlar ve korkudan ovalara kaçan ahali arasından ince vücutlu, pembe topuklu kızları beygirlerinin üstüne alarak kaçırıyorlardı.

Ve öyle babayiğitlerden bahsettiler ki, ormanlarda bir kaplan gibi hüküm sürüyorlar ve kendilerine uykuda baskın veren yirmi tane düşmana, hiçbir silahın işlemediği dev gibi vücutlarıyla saldırarak onları sansarın önündeki civcivler gibi dağıtıyorlardı.

Ve başka bir köyde, deniz kenarındaki isli bir kayıkçı kahvesinde küçük boylu, seyrek bıyıklı bir âşık, elindeki minimini kemençeyle binbir türlü korkunç ve hayret verici deniz maceralarını haykırıyordu.

Ve genç şairin gözünün önünde, tek yelkenli bir taka ile muazzam kalyonlara hücum eden, sahildeki kasabaları dehşet içinde bırakan iri palalı, çıplak kollu kabadayılar veya alçak küpeşteli alamanalar,” aykırı seren cırnıklarla"” açık denizlere uzanarak mücevher ve esir yüklü tüccar gemilerini soyan gözü yılmaz korsanlar geçit resmi yapıyorlardı.

Ve o, bu basit çalgıların belki cırıltıdan fark edilemeyecek olan nağmelerinde herhalde derin bir şeyler bulunması lazım geldiğini hissediyordu.

Ve genç şair altı ay memleketin bütün şehirlerini dolaştı ve orada ağlayanları ve gülenleri gördü.

Büyük bir konağın geniş salonunda raks ve kahkahadan yorulup terleyenler serin şerbetlere, buzlu yemişlere koşarlarken, kristal pencerelerden dışarı süzülen ışıkta, soğuktan donan ayaklarını avuç avuç karla ovmaya çalışan ihtiyarları gördü.

Kucağında taşıdığı aç çocuğu yaşatmak için sarhoşların arkasından koşan kadınları ve karnında taşıdığı günahsız çocuğu öldürmek için hekimlerin cebine beyaz alevli inci salkımları koyan kadınları gördü.

Kardan ve rüzgârdan koruyan bir dükkân kepengi altında, başını bir köpeğin sırtına dayayarak uyuyanları ve güzel ısınmış odalarda, Çin ipeği örtülü yataklarda, nakris'® ağrılarıyla kıvranarak uyuyamayanları gördü.

Aptalların tahakkümüne, günahsızların cezalanmasına; faziletin susmasına ve ihtirasların gürültüsüne, hikmet ehlinin tahrik edildiğine ve nadanların” alkışlandığına şahit oldu.

Ve tam bir buçuk sene sonra, altın bir kalemle altın ciltli

* * *

Fakat bu defter, Ыг Arap hançeriyle yazılmış gibi keskin satırları taşıyan bir cevapla geri geldi.

“Hayret, ey genç şair!” diyordu, “öyle güzel şeyler yazıyorsun ki, yüzyıllardan beri sahipsiz duran sanatkârlık tacı senin başını süslemek için herhalde acele edecektir. Ve hükümdarlar, sana bitip tükenmez şereflerin erguvan renkli maşlahını giydirmek için saraylarının geniş bahçelerinde muhteşem ziyafetler hazırlayacaklardır.

“Halbuki ben gene senden uzak kalacağım...

“Felsefelerini, ey şair, en ele avuca sığmaz kafaları bağlayacak kadar kuvvetli ve güzel laflarla dolu olan felsefelerini senden evvel Eflatun ve daha birçokları kandırıcı bir belagatle ve fazlasıyla tekrar etmediler mi?

“Kabadayılık ve savaş destanların o kadar tesirlidir ki, Çin'in hiç durmadan uyuyan afyonkeşleriyle, Hind'in yıllardan beri kımıldamayan fakirlerini, Priyamus'un kahraman milleti veya Rüstem'in korkusuz arkadaşları gibi azgın dövüşlere, şanlı yiğitliklere sürükleyebilir.

“Fakat bu yolda Homeros'un senden daha coşkun, Firdevsi'nin daha usta olduğunu inkâr edebilir misin?

“Gezdiğin yabancı yerlerin büyüleyici kokusunu ruhlarımıza benzersiz bir ustalıkla üflüyorsun, fakat şüphesiz Byron da seyahatlerini anlatırken güzellik ve ustalıkça senden daha aşağı değildi.”

Ve genç şair ipek minderlere ateş gibi gözyaşları dökerek düştü. O kadar çok seviyordu ve şimdiki ıstırabı o kadar büyüktü ki artık hiçbir şey onu yatıştıramaz sanılırdı. Evvela iki yumruğunu dişleriyle ısırarak ve ayaklarının ucuyla kadife sediri parçalayarak hıçkırıyordu. Fakat biraz sonra birdenbire fırladı, susmuştu. Gözlerinde yaş yerine alelacayip bir parıltı vardı. Yavaş yavaş loş bir karanlığa dalan odaya alnından, gerilen ve birdenbire daha genişlemiş görünen alnından, beyazımtırak bir ışık yayılıyordu. Odanın aynı koyu lacivert tülle örtülmeye başlayan renkli eşyası ortasında fildişinden bir Buda heykeline benzeyen vücudu gittikçe büyüyor ve uzuyor gibiydi.

Geriye atılmış başından lülelerle saçlar çıplak omuzlarına dökülüyor, bir şeyi kucaklamak ister gibi yumuşak bir hareketle ileri ve biraz yukarı uzanan kolları bir mayıs gecesindeki hilali andırıyordu. Gökyüzünün en uzak yerindeki birer yıldız gibi kırpışan gözlerinin önünde kapkaranlık bir saha uzanıyordu; siyah, gözleri kamaştıracak kadar siyah bir boşluk... Ve bunun ortasında ince bir yol vardı, kendi gözlerinden çıkan ve uzak, görünmez yerleri dolaştıktan sonra yine oraya dönen ince, adeta bir bıçakla çizilmiş gibi keskin ve beyaz bir yol, bir çizgi...

Ve anladı ki, ihtişam ve büyüklüğe, gizli hakikatlere ve ölmez güzelliğe giden yol bu...

Oraya koşmak ister gibi atılırken, üzerlerindeki gözyaşı hâlâ kurumayan yastıklara düştü.

* * *

Ve genç şair tam iki sene hiçbir insanın giremediği hudutsuz kum çöllerinde dolaştı.

Ayrı, her şeyden, herkesten ayrı ve uzak kalmak, yalnız kendisini dinlemek, yalnız kendi düşünebileceği gibi düşünmek istiyordu. Sakız gibi çiğnenmiş güzelliklerden, bir dua kadar çok tekrar edilmiş yeni fikirlerden eser bulunmayan bu çölde hiçlik ve... güzellik hüküm sürüyordu: Ne canlı kumları güneşin ve ayın bakışlarından saklayan münasebetsiz bir ağaç, ne durmadan sızan bir yara gibi etrafını kirleten bir su, ne de üzerinde şairlerin zevzeklik edebilecekleri bir çiçek görülüyordu.

Ve işte burası güzeldi.

Çünkü burada yalnız güneş, ay ve kum vardı... Bir de rüzgâr.

Ve bunlar büyük, güzel ve sarihtiler.

Evet, büyüklüklerine rağmen sarih... Ne bir nebattaki?! karmakarışık, anlaşılmaz değişmeler, ne bir hayvandaki içinden çıkılmaz ve dehşetli yaşayış hareketleri, ne bir dimağdaki kökü bilinmez hisler ve düşünceler... Burada insan ruhunun en çok susadığı ve muhtaç olduğu bir vuzuh” vardı ve bunu şairin vücudundan başka hiçbir şey bozamıyordu.

Bu vuzuh, korkunç bir karışıklığın görmek kudretinden mahrum olan gözlerimizdeki tecellisi de olabilirdi, buna rağmen herhangi çelimsiz bir mahlukun mütecessis?” kafalarımızda sıraladığı mızmız sorguları tekrar etmiyorlardı.

Ve o, zihni hiçbir sorgu çengeline takılmadan düşünebiliyordu. İşte böylece bu mutlak güzelliğin içinde yıkandı, yıkandı... Geceleri ayın ışığı altında insana kımıldıyormuş gibi gelen kumlara yüzükoyun yatarak başını bu minimini zerrelere gömüyor ve onlar her nefes alışında ağzına, burnuna dolmak isterlerken, o gözlerini içine çevirerek kendine bakıyordu. Anlıyordu ki yazılacak şeyler, güzel ve hakiki şeyler yalnız orada var...

Fakat o burada maddi elemlerin en acılarını tattı. Çünkü gündüzün çöl bir maden eritme ocağına dönerdi. Birer kıvılcım olan kumlar, derisini yırtarlar, güneşten su halinde akan alevler sırtını yalar ve ensesini delerek beynine kadar dökülürlerdi.

Ara sıra bir hurma ağacı aramak ve su tulumunu doldurmak için çölün kimsesizliginden ayrılırken —ki nihayet o da bir insandı ve yaşamaya mecburdu- ayaklarının altında kımıldayan, kayan ve çöken bir zemin hissederdi. Ve bazen dizleri dermansızlıktan kırılarak bu dikenli yatağa uzanır ve midesinin dimağına kalkıp ilerlemek, uzuvlarına böylece uzanıp kalmak için verdiği birbirine zıt emirlerin feci mücadelesine şahit olurdu.

Fakat o bunların bağırmalarını susturduktan sonra yine çöle, büyüklük ve tenhalık ülkesine dönmekte acele ederdi.

Hiçbir zaman susmayı bilmeyen kalbi hemen her gün sevgilisini, evini, bütün bıraktığı yerleri yavaş fakat keskin bir sesle fısıldar ve o, göğsünün içinde birbirine тиуа212* birçok bıçakların hep beraber hareket ettiklerini hissederdi.

Fakat iki sene sonra, sertleşen ve kararan bir deri, gözlerinin kenarında derinleşen çizgilerle burayı terk ettiği zaman, büyüklük ve güzelliği, acıyı ve hasreti yüz yüze tanıyordu.

Ve genç şair iki sene engin denizleri ve şimalin buz sahralarını dolaştı.

Deniz... İşte bu da muazzam ve nefis bir şeydi... Kendisini gezdiren geminin güvertesine uzanarak uzaklara, ta uzaklara bakar ve kesik kesik nefes alan sulardan başka hiçbir şey görmezdi.

Çöl ve deniz hemen hemen aynı şeylerdi: Her ikisinde de aynı büyüklük, aynı ağırbaşlı sessizlik veya aynı heybetli ve derin bağırmalar.. Ve denizde de, küçük, minimini, sinirlendirici teferruat yoktu. İnsan orada yalnız renkten renge giren su damlaları ve devlere benzeyen bir mahlukun yavruları gibi birbirleriyle oynaşan hoyrat dalgalar görebilirdi... Sonra bitmez tükenmez bir genişlikle karanlık ve sıkı bir derinlik... Ve bütün bunlar onu manasız bir tecessüse” değil, düşünmeye sevk ederlerdi.

Ve sonra buz sahraları...

Beyaz, temiz, günlerce uzanan bu yerlerde gösterişsiz bir kibarlık ve incelik vardı. Sade, şatafatsız, fakat güzel ve tatlı olmanın sırrını ancak bu şekilsiz kar tepeleri keşfedebilmişlerdi.

Her şeyi hayattan uzaklaştıran, hiçbir zaman yenilmeyen dehşetli bir kudretleri olduğu halde, mütevazı ve kibardılar. Ne gururdan doğan bir süs, ne kendini beğenmeyi gösteren bir ses...

Ve işte genç şair fırtınalı denizlerden, soğuk buz sahralarından ayrılırken, dünya hudutlarını aşan bir genişlik ve derinliği, necip?” kalplere mahsus olan bir kibarlığı ve esaslı kıymetlerin bir tek elbisesi olan tevazuu içinde taşıyordu...

Ve genç şair iki sene dünyayı rastgele dolaştı. Bu sefer gördüğü şeyler onu hayretten hayrete düşürüyordu. Halbuki değişen hiçbir şey değil, sadece kendi görüşüydü.

Evvelce fazilet diye baktığı şeylerin birer merasim ve gösterişten ibaret olduğunu ve asıl iyiliğe yalnız ahlak münakaşalarında veya akıllı nasihatlarda rastlanabildiğini, namuslu olabilmek için başkalarının namusuna dil uzatmanın, kirlenmeden yükselebilmek için temiz alınlara basarak çıkmanın yeter olduğunu ve daha buna benzer birçok şeyleri gördükçe şaşkınlığı büsbütün artıyordu. Fakat o, böylece ahmaklık ve aciz isimli mahluklarla, bunların çocukları, küstahlık ve riya adlı iki zavallıyı tanımış oldu.

Ve ayrılırken kalbinde yalnız ufuksuz bir merhamet, yeis veya hiddeti manasız bulan bir rikkat hissetti...

İşte genç şair şaheserini bilinmeyen ve bulunmayan kumaşlardan dokumak için yaptığı bu seyahatten dönüşünde, içinde Allah'la boy ölçüşen bir kuvvet kımıldıyordu. Çünkü şimdiye kadar yazanların ancak var olduğunu bildirdikleri şeye o bizzat erişmişti.

Üç ay uğraşarak derin manalı, renkli kelimelerden bir elbise giydirdiği şaheserinin her sahifesi onun çölde kavrulan ve kutuplarda gerilen mustarip derisinin bir parçasıydı ve bir sevinci bağırmak, bir elemi ağlamak veya bulutlardan yüksek bir fikre ulaşmak için durmadan kımıldayan satırlar coşkun sinirlerinden örülmüştü. Ve o bu satırlardaki kelimeleri -vakit vakit bir sabahyıldızının belirsiz ışığı gibi ince, felaketin gözleri kadar keskin, yalanın dudakları kadar yumuşak ve bir çocuk rüyası kadar tatlı sesler veren kelimeleri— gözlerinin kenarındaki derin çizgilerden işledi.

Lazım gelen yüksek ve temiz asilliği eserine büsbütün verebilmek için de, onu yazdığı müddetçe insanların arasına karışmadı. Ve siyah bir kalemle, siyah meşin ciltli bir deftere yazdığı şiirleri sevgilisine yolladı... ği

Bu sefer genç kız, gözlerinde gurur ve hayretin parıltısı, hareketlerinde hasret ve isteğin acelesi olduğu halde bizzat geldi. Boynuna atılarak onu öptükten sonra böyle haykırdı:

“Genç şair, genç şair, ey benim sevgilim! Artık hiç... hiç kimse seni aşamayacak; sen peygamberleri gıptaya düşürecek şeyleri yarattın, sen insanları yaşamaya veya öldürmeye sürükleyebilecek şeyleri yazdın. Güneş senden daha sıcak, gökyüzü daha geniş, ilkbahar rüzgârları daha canayakın değildir.

“Ve sen bunları yalnız benim için yaptın.

“Ey genç şair, ey benim sevgilim!

“Artık hiçbir kadının benimle bir olmadığını hissediyorum. Artık Leylâ benim yanımda minimini ve Jülyet pek zavallıdır, ben Beatrice'ye bile gururla bakıyorum ve bundan sonra Süleyman'ın sevgilileri de benimle boy ölçüşemeyeceklerdir. Ebediliğe senin kolların arasında süzüleceğim sevgilim ve yüksekte, en yüksekte uçacağız.

“Ey sevgilim, yalnız benim sevgilim!

“Şimdiye kadar hep sana koşmak için çırpındığı halde yenilmez bir gururun emirlerini dinlemeye mecbur olan kalbim bak, içindekileri anlatmak için acele ediyor. O gururum ki, fanilerden birine meyli olduğu için gönlümü bir ısırgan demeti gibi dalamıştı, şimdi sana bunları söylemekte bir haz buluyor.

“Mademki uzun senelerin hasreti içimizde yaramaz bir çocuk gibi tepinmektedir, gel, birbirimizin olalım ve sen bana aşkın da ebedilik kadar tatlı ve güzel olduğunu anlat... Gel, beni kollarının arasında sık...”

Fakat genç şair onu kollarının arasında sıkmadı... Çünkü hiçbir şey işitmemişti.

Sevgilisinin, sedirlerden birinin üzerine bıraktığı şaheseri parmaklarıyla karıştırırken sihirli satırlar onun gözlerini, elinde olmayarak, çekmişler ve o, derin bir hayret içinde kendinden geçerek, bunları okumaya başlamıştı.

Yarattıkları o kadar güzeldi ve şairi o kadar kuvvetle çekiyorlardı ki, sevgilisinin, “Beni işitmedin mi şair!” diye bağırdığını bile duymadı.

Ve ancak genç kız onu omuzlarından yakalayınca kendine geldi. Kızın gözleri, kafasının içindeki herhangi bir ateşten kaçarak dışarı fırlamak istiyormuş gibi yanıyordu. Dudakları titreyerek tekrar etti:

“Beni dinlemedin mi şair? Sana söylediklerimi işitmedin mi?”

“Ne söyledin sevgilim?” diye cevap verdi, “beni affet, biliyorum ki tamiri kabil olmayan bir şey yaptım. Ama bunun sebebi senin için yazdıklarımın yine sana benzeyen güzellikleriydi. Aşkın sesinden uzak kalan kalpleri hasretin ne hallere koyduğundan bahseden satırlarım, beni seslerin en cana yakınını dinlemekten alıkoydu. Tekrar et sevgilim, söylediklerini benim için tekrar et...”

Genç kız biraz düşündü. Yüzü beyaz, bir kuğunun tüyleri kadar beyaz olmuştu. Başını ağır ağır kaldırarak sordu:

“Hiç, hiçbir şey duymadın mı?”

“Hiçbir şey sevgilim, fakat tekrar et!”

O zaman boğuk ve yeisini örtmek isteyen bir sesle tekrar başladı:

“Kitabını okudum genç şair, yalnız harikuladeliklerle, yalnız insanı saran güzelliklerle doluydu. Ve senin herkes gibi olmadığını haykırıyordu.

“Senden daha fazla uzak kalmak istemem ey şair!..”

Burada dudaklarını yakıcı bir gülüşle ısırdı; gözleri, donuk ve karanlık, şaire dikildiler, dimdik baktılar. O bir kadın, baştan aşağı bir kadındı... Dişlerini sıktı, onların arasından, keskin, ağır bir sesle:

“Yalnız...” dedi, “yalnız bu kitap dehanı ve kudretini bana gösterdikten sonra aramızda lüzumsuz olmaya başlıyor... Ve görüyorum ki o seni hemen hemen benim kadar alakadar edecek...

“Hiç buna imkân var mı şair? Senin kafanda, ruhunda, hatta en ufak bir hüceyrende” bile benden başkasının yer almasına tahammül edebilir miyim?

“Şu halde büsbütün senin olmam için bu engelin ortadan kalkması lazım. Ve sen benim için yazdığın bu kitabı yine benim için yok etmekte eminim ki tereddüt etmeyeceksin, hatta bunu ben yapacağım.”

Ve genç şairin elinden çekip aldığı şaheseri, orada, mercan alevlerle yanan ocağa fırlattı.

Ve bir feryat, duvarları sarsan, havayı karıştıran, yüzyıllık ağaçların fırtınada devrildikleri zaman yaptıkları gürültüye, ormana bir yıldırım düştüğü zaman vahşi hayvanların kopardıkları çığlıklara, ateş saçan bir yanardağın geniş çatlaklarından fırlayan boğuk ve yırtıcı ıslıklara benzeyen bir feryat genç şairin göğsünden fırladı...

Ve o, kendisini oraya, minimini alevlerin kitabın meşin cildini ağlayışlı bir çıtırtıyla büktükleri ocağa doğru attı.

Fakat genç kız daha evvel koşarak ocağın önünü vücuduyla kapatmıştı. Vahşi bir gülüşle: “Çekil!” dedi.

Erkek, ki o zamana kadar gözlerinde sonsuz bir tatlılık ve ilahilikten başka bir şey bulunmazdı ve hareketleri devamlı bir çekingenliğin ağırlığını taşırdı; birdenbire buğulanan bakışlar, pençe haline giren kollarla oraya hücum etti ve her iki ağızdan birden fırladı: “Çekill..” ve hiçbirisi çekilmedi...

O zaman aralarında öyle korkunç bir mücadele başladı ki, köpüren ağızlardan feci soluklar ve hırıltılar çıkıyor, duvarlara şiddetle çarpan kafalar orada kanlı saç demetleri bırakıyordu. Birdenbire erkek, genç kızı -gittikçe artan dermansızlığına ve erkeğin. yüzünü parçalarken dökülen tırnaklarına rağmen vücudunu ocağın önünden ayırmayan genç kizi— boğazından yakaladı; kendininkilere korkunç bir sebatla bakan büyük ve kanlı gözler hareketsiz kalıncaya kadar sıktı.

Sonra, kollarının arasında yavaş yavaş gevşeyen, kanla bulaşık olmayan yerleri ezik bir sarılık alan vücudu yere birakarak ocağa eğildi, gittikçe hafifleyen alevlerin arasından meşin kaplı kitabı aldı.

Kavrulan, şeklini kaybeden bu ateşten cildi açtığı zaman yere ancak bir avuç mavimtırak kül döküldü... Ve bunu gören şair oraya, boylu boyunca yatan ölünün üstüne —bir kadının elinden kurtaramadığı şaheseriyle beraber— cansız yıkılıverdi...$kitap$, 2215) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 2, $kitap$Kırlangıçlar$kitap$, $kitap$Şehrin kıyısında, ufacık bir derenin kenarında, dalları suya sarkan ihtiyar bir söğüt ağacı vardır. İlkbaharın başlangıçlarında bu söğüdün dallarına bir dişi kırlangıç gelip kondu; derenin bir başından bir başına yıldırım gibi uçan, beyaz göğüslerini suya dokundurarak şeffaf kanatlı küçük böcekleri yakalayan diğer kırlangıçlara bakmaya başladı. Başını hafif hafif sallıyordu. Derin düşüncelere daldığı belliydi.

Söğüdün dalları hışırdadı. Bir erkek kırlangıç geldi, dişinin karşısındaki dala kondu.

Kırlangıçlar arasında pek teklif yoktur. Uzun uzadıya takdim filan edilmeden konuşmaya başladılar ve pek az sonra da ahbap oldular.

Evvela havadan sudan bahsedildi. (İki kişi birbirlerini yeni tanıdıkları zaman havadan sudan bahsetmek âdettir.) Fakat biraz sonra erkek bir iki dal ileri geldi, dişi daha az çekingen bir hal aldı.

Muhabbeti kaynattılar.

“Olur ya!” demeyin, iki kırlangıcın ilkbaharda, herkes dört tarafa koşup çalışırken bir söğüt dalında oturup yârenlik etmeleri gündelik işlerden değildir.

Bizim kırlangıçların ikisi de antika mahluklardı, yani öteki kırlangıçlara benzemiyorlardı. (Başkalarına benzemeyenlere antika derler.) Evvela dişi kırlangıç lafı derin tarafından açtı:

“Siz niçin çalışmıyorsunuz?”

Başka bir kırlangıç olsaydı hemen “Ya siz neden burada oturuyorsunuz?” diye ikinci bir sorguya kalkışırdı. Fakat bizimki derin derin içini çekti ve sustu.

Ve dişi onun söylemediği şeyleri anlıyormuş gibi başını salladı ve gözlerini aşağıda şıpırtıyla akan suya dikti.

Bir müddet daha sustular. Erkek birdenbire gözlerini dişiye dikerek söze başladı:

“Bakınız şunlara...” Ve aşağıda birbirini çaprazlayarak uçan ve dokuma tezgahının mekiklerine benzeyen kırlangıçları gösterdi.

“Bakınız şunlara... Sabah akşam demeden, yaz kış demeden çalışıyorlar. Ben bunlara çok kere sordum: Neden böyle durmadan uğraşıyorsunuz, dedim, cevap vermediler. Omuzlarını silkip yanımdan uzaklaştılar.”

Dişi:

“Birbirimize sen diye hitap etsek nasıl olur?” dedi. Erkek, okkalı sözlerine cevap olmayan bu lafı beklememekle beraber, bu tekliften hoşlandı ve tekrar başladı:

“Adeta utanıyorum...” dedi, “bütün kuşları sıraya dizseler biz herhalde sonuncu gelmeyiz. Kılığımız, kıyafetimiz düzgündür. Aklımız, şu sabahtan akşama kadar avaz avaz bağıran bülbülden herhalde üstündür. Kanadımızı bir vursak en hızlı güvercinden daha çok yol alırız. Halbuki bütün kuşların en zavallısı bizmişiz gibi hiç durmadan didiniyoruz. Şu budala serçe bile üç günlük ömrünü keyifle geçiriyor da, biz, arasından uçtuğumuz ağaçları bile fark etmiyoruz.”

Biraz durdu, dişiye doğru yandan bir göz attı:

“Yarın öldüğümüz zaman birisi bize sorsa, “Dünyada neler gördünüz?” dese herhalde verecek cevap bulamayız. Koşmaktan görmeye vaktimiz olmuyor ki...”

Dişi, gözlerinin içi buğulanarak:

“Ah” dedi, “tıpkı benim gibi düşünüyorsun.”

Erkek cevap verdi:

“Zaten seni burada tek başına görünce benim gibi düşündüğünü anlamıştım. Doğru değil mi ama? Şu dünyayı adamakıllı görmeden, dünyanın ne olduğunu adamakıllı anlamadan buradan gidecek olduktan sonra ne diye buraya geldik sanki? Yaşadığımızın farkına varmayacak olduktan sonra ne diye yaşıyoruz?”

Dişi tasdik eder gibi başını salladı:

“Etrafımıza göz gezdirince” dedi, “ben de senin gibi, dört tarafa koşan kırlangıçlardan başka bir şey görmüyorum. Ben de bunlardan mıyım, diyorum, sonra da bunlardan değilim galiba, diyorum. Onlar da beni pek istemiyorlar. Ne yapayım, burada oturup etrafa bakıyorum. Siz de, şey, sen de gelmesen böyle yapayalnız bu yazı geçirecektim.”

Akşama doğru lafları daha derinleştirdiler... Sonra ayrıldılar. Ve her gün buluşmaya başladılar.

Aman yarabbi, neler konuşmuyorlardı!.. Eğer kırlangıçlarda kitap yazmak âdet olsaydı, bunların yazacakları kitaplar muhakkak ki üniversitelerde okutulurdu.

Gitgide birbirlerine daha çok alıştılar. Çok kere dişi daha evvel gelir, gözlerini suya dikerek erkeği beklerdi.

Bir gün çiçeklerden, bir gün yıldızlardan, bir gün öteki kırlangıçlardan bahsederlerdi. Hep düşünceleri birbirine uygundu.

Yalnız her ikisinin de içinde gizliden gizliye büyüyen bir korku vardı: Bir gün gelip ayrılmak korkusu.

Hiçbirisi bu korkusunu ötekine söylemeye cesaret edemiyordu. Kim bilir, belki öbürünün yanlış anlayacağından çekiniyordu. (Çünkü içten duyulan şeyler hep yanlış anlaşılır.)

İçlerinde bu ayrılık korkusu büyüdükçe bunu münasip bir şekilde diğerine söylemek için düşünmeye başladılar.

Mesela:

“Hiç ayrılmayalım, olmaz mı?” demek vardı, fakat bu pek geniş manalı ve müphemdi. Nasıl ayrılmayalım?..

“Bir yuva kuralım!” deseler, bu da pek bayağı kaçacaktı. Hem o zaman başka kırlangıçlara benzeyeceklerini sanıyorlardı.

Dünyanın geçiciliğinden, gökyüzünün sonsuzluğundan, sulardan ve diğer kuşların yaşayışlarından bahsederlerken, gözleri birbirine hasretle bakar ve “Birbirimizden nasıl ayrılacağız?” demek isterlerdi.

Tesadüfün pek merhametli olmadığını ve birbirine böyle yakın olanları bir ikinci defa karşı karşıya getirmediğini biliyorlardı. Fakat konuştukları dil, diğer kırlangıçların diliydi ve bu dilde, söylemek istedikleri şeyleri söylemekten utanıyorlardı. Bu dil, onların içindeki şeylere uygun değildi.

Yavaş yavaş gözlerine ve bakışlarına bir gamlılık çöktü. Dostluktan filan bahsederken, sesleri titriyor gibiydi, yahut onlar böyle zannediyorlardı. Fakat böyle zamanlarda hemen birinden biri, bir kahkaha atar ve işi alaya bozardı: İçi burkulduğu halde... Nihayet günün birinde ikisi de bunun böyle sürüp gidemeyeceğini anladılar. İkisi de birbirlerine açılmaya karar verdiler.

Sabahleyin karşı karşıya gelince dişi söylemek istediği şeyleri gözleriyle anlatmak istedi. Tam bu sırada, üzerinde oturdukları söğütten sarı bir yaprak koptu, iki tarafa sallanarak aralarından geçti ve dişinin en manalı baktığı zamanda gözlerinin önünü kapattı.

Erkek bu bakışı göremedi.

Fakat her ikisi de sarı yaprağı gördüler.

Erkek ağzını açtı:

“Senden hiç ayrılmak istemiyorum...” demek üzereydi ki, buvvv diye soğuk bir rüzgâr esti...

Dişi, erkeğin sözlerini işitemedi.

Fakat her ikisi soğuk rüzgârın sesini duydular.

Birbirlerinin gözlerine baktılar; artık yuva kurmak zamanının geçtiğini, sonbaharın geldiğini, ayrılacaklarını anladılar.

İkisi de içini çekti.

Tepelerinden birçok kırlangıçlar geçti: Sıcak yerlere dönüyorlardı.

Ayrıldılar... Ve bir daha birbirlerini görmediler.

Fakat ikisi de küçük derenin kenarındaki söğüdü ve orada geçirdikleri güzel ilkbaharı ve yazı unutmadılar.

Ve ikisi de, böyle bir yaz geçirmemiş olan diğer kırlangıçlara tepeden baktılar... (Çünkü azlıkta kalanlar çok olanlara nedense tepeden bakarlar.)$kitap$, 571) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 3, $kitap$Viyolonsel$kitap$, $kitap$Güneş, yüzüne yeşil yelpaze tutan mahcup bir kadın gibi iri yapraklı ağaçların arkasına saklanırken, muhtelif milletlere mensup bir seyyah kafilesi -sarı otlardan yapılmış evleri arı kovanına benzeyen- bir zenci köyüne girdiler.

Kabile reisi, yirmi seneden beri Afrika'nın bu sapa köşesine uğramayan beyazları güzel karşılayabilmek için bütün boncuklarını, fildişinden yapılmış ziynetlerini taktı, eline, üzerine işlemeli büyük yayını alarak maiyetiyle beraber köyün ortasındaki meydanda bekledi.

Birtakım şatafatlı merasimden sonra seyyahlar, reisin kulübesinde istirahat etmekteydiler ki, köyü dolaşmaya çıkmış olan melez tercüman koşarak geldi, elli adım kadar ötede bir Avrupalı tarafından yapılmış olması pek muhtemel olan tahta bir kulübe gördüğünü söyledi.

Golf pantolonlarının altına çoraplarını tekrar giymeye vakit bulamayarak hep birden oraya koşuştular. Tercüman doğru söylüyordu. Bu, intizamsız kerestelerden yapılmış bir yerdi ve önünde vahşi orman çiçeklerinden vücuda getirilmiş bahçemsi bir meydanlık vardı.

Yanlarına gelen reis, binanın iki seneden beri aralarında yaşayan bir beyaza ait olduğunu söyledi.

Tercümana sordular:

“Neredeymiş kendisi?”

“Belli olmaz,” dedi reis, “o, buradan çalgısını alır çıkar ve ne zaman isterse o zaman gelir!”

“Ne çalgısı?”

“Büyük... adeta bir timsah yavrusuna benzeyen bir çalgı...”

Seyyahlar birbirlerine sordular:

“Belki bir harp?..”

Reis:

“Bir değneğe gerilen at kıllarıyla çalınıyor!” dedi.

“Öyleyse bir kontrbas...”

“ Yahut bir viyolonsel...”

“Evet, evet... Herhalde bir viyolonsel.”

Seyyahlar, reise tekrar sordular:

“O, bu çalgıyı nerede çalıyor?”

Elini uzatarak gösterdi:

“Ormanda!”

“Peki, bizi oraya götürür müsünüz?”

“Olmaz, o çalgısını çalarken hiç kimseyi istemez...”

Seyyahlar:

“Biz uzakta dururuz, kendisinin haberi olmaz!” dediler ve ısrar ettiler.

Reis razı oldu. Alacakaranlıkta köyden çıkarak ormana doğru yürüdüler. Yaklaştıkları zaman, kulaklarına tok bir viyolonsel sesi geldi. Alman seyyah biraz dinledikten sonra:

“Sonbahar Şarkısı!..” dedi.

Rus ilave etti:

“Çaykovski'nin.”

Ormana girince reis durdu ve on adım kadar ileride, geniş gövdeli baobap ağaçlarının altındaki karaltıyı gösterdi: İşte!..

Dikkatle baktılar ve dinlediler. Gölge hiç kımıldamadan, büyük bir maharetle aynı parçayı çalıyordu.

Sesler, birbirine giren yaprakları titreterek dağılırken İngiliz seyyah:

“Bu adamın ne olması mümkündür?” diye söylendi.

Fransız seyyah:

“Bir sanatkâr...” dedi, “ümidi kırılmış bir sanatkâr... Hakiki sanatın takdir edilmediğini görerek insanlardan kaçan bir talihsiz.”

Rus:

“Hayır, bu belki cemiyetin haksızlıklarından kurtulmak için buraya gelen birisi ki, sanatı kendisine teselli vasıtası yapmış...” diye mütalaasını yürüttü.

Alman:

“Bana kalırsa” diye fikrini söyledi, “bu geniş arazide rahat ve dertsiz yaşamayı, bu basit refahı, medeniyet dünyasının didişmelerine tercih eden bir akıllı.”

“Zannediyorum ki” dedi İngiliz, “vahşilerin hükümdarlığını eline geçirmek için kendisine göre bir plan yapan, onu sabırla tatbik eden bir açıkgözdür bu ve belki de tehlikelidir.”

Gece olmuş ve ay çıkmıştı. Ay ışığı ormanın içindeki ufak bir meydanlığı aydınlatınca, etrafına taşlar dizilen bir toprak yığınına dayadığı viyolonseli gözlerini kapayarak çalan adamı daha iyi gördüler... Siyah, kıvırcık sakallarının çerçevelediği yüzünde, nerede başlayıp nerede bittiği belli olmayan çizgiler vardı. Alnına doğru dökülen dağınık saçları soluk yanaklarını gölgeliyordu.

Seyyahlar sordular:

“Hep burada mı çalar?”

“Ve o toprak yığını nedir?”

“Burada çalar” dedi reis, “karısının başucunda...”

“Karısı da var mıydı?”

“Vardı ve öldü.”

Sustular.

“Gidelim!” dediler. “Köye döndüğü zaman anlarız...”

Fakat ertesi sabah geri dönen adam, onlara kendi hayatı hakkında hemen hemen hiçbir şey söylemedi.

“Bir vapur kazasından sonra buraya düştüm, karım da burada öldü... Ve ben başka yere gitmek istemem?” dedi.

Seyyahlar yollarına devam etmek için bu garip münzeviyi terk ettiler. Her biri jurnalına* başka başka şeyler yazdı, fakat hiçbirisi o adamın asıl hikâyesine temas etmedi.

İşte o adamın hikâyesi:

Akdeniz'in yalı şehirlerinden birinde öyle bir genç vardı ki, kendisine rast geldikleri zaman mahcubiyetle başlarını eğen kadınlar, onu çok kere rüyalarında görürlerdi.

Ve zerdeva*! tüyleri gibi yumuşak olan kumral bıyıkları genç kızların minimini kalplerini gıcıklamaktan geri kalmazdı.

Fakat bu gencin, dalgalı saçlarından, lacivert gözlerinden ve bir şark kamçısı gibi kıvrılan çevik vücudundan daha kıymetli bir şeyi vardı:

Güzel nişanlısı...

Bir zamanlar bütün şehir delikanlılarının hayalini dolduran bu genç kızın, daima düşünüyormuş gibi gergin duran alnı artık bir kardeş busesi için en münasip yerdi. Çünkü o delikanlılar biliyorlardı ki, doğunun donuk pembeliğini taşıyan dudaklar başkasına nasip olmuştur. Ve menevişlerindeki manayı kimsenin okuyamadığı kahverengi gözler yalnız bir kişinin önünde kıvılcımlanacaktır.

Bu kiz aynı zamanda şehrin en iyi viyolonsel çalanıydı.

Oturduğu iskemlede bir ayağını geri uzatıp dolgun göğsünü çalgısına dayadığı zaman, öyle sesler çıkarırdı ki, memleketin ihtiyar ve üstat musikişinasları bile başlarını arkaya çevirerek gözlerini kurulamaya mecbur olurlardı.

Genç kız, nişanlısıyla beraber olmadığı zamanlar yalnız viyolonseliyle konuşurdu ve ona, nişanlısından dinlemek istediği şeyleri söyletirdi.

Lakin gafil genç bunu bilmiyor, onun, çalgısını kendisi kadar çok sevmesini kıskanıyordu.

Ve bir gün:

“Ey sevgilim” dedi, “ey narin vücudunun, ipek saçlarının, donuk pembe dudaklarının değil, bütün ihtiras ve iptilalarının da bana ait olmasını istediğim sevgilim, artık viyolonseli bırak, yalnız beni dinle, yalnız benim kalbimin tellerinde nağmeler bulmaya çalış.»

—Aşk ne kadar hodbindir?-

Genç kız:

“Mademki sen istemiyorsun sevgilim” dedi, “ben artık viyolonsel çalmayacağım... Nağmelerimi yalnız senin sözlerinde arayacağım.”

Gözlerinde, sahibi için, yaşadığı ormanı bırakan bir ceylanın garip mahzunluğu vardı. Sanat, ilahi sanat aşka yenilmişti.

—Ve aşk ne kadar kudretlidir!—

“Lakin sevgilim!” dedi genç kız ve bunu söylerken elleri delikanlının avuçlarındaydı. “Elbet bir gün ihtiyarlayacağız ve ölüm bizi alacak. Eğer o, bana senden evvel gelirse, bil ki tek isteğim, gözlerim hayata kapanırken başucumda bir viyolonsel dinlemektir; bunu bana vaat ediyor musun?”

“Evet” diye cevap verdi, “senden sonra yaşamak gibi bir ceza bana mukadderse, kahverengi gözlerinin üstüne yemin ederim ki, başucunda en yüksek sanatkâra, en güzel besteyi çaldıracağım.”

Bunun üzerine başlar geriye doğru uzandı. Söylediklerini tekit etmek” isteyen dudaklar birleşti.

* * *

Heyhat, saadet dedikleri el, insanları okşamakta pek hasistir. Yalnız gülümsemek ve sevişmek için yaratıldıklarını sanan bu gençler de o elin mukadder tokadını yemekte geç kalmadılar.

Evlenmişler, birbirlerinin olmuşlardı. Bahtiyardılar. Bahtiyarlıklarını bulundukları yerde hapsetmek istemediler. Onu her tarafa gösterebilmek için, bir gün, şehrin rıhtımında duran gemilerden birine binerek seyahate çıktılar.

Gezdikleri yerde her gördükleri şeyin kendilerini sevindirmek için yaratıldığını sanıyorlardı. Deniz onlara bir aşk masalı, ormanlar bir vefakârlık hikâyesi anlatıyordu.

Bilhassa engini çok seviyorlardı. Bazı yerlerde erkeğin gözleri gibi lacivertleşen sular, bazı yerlerde her ikisinin kalpleri kadar berrak ve şeffaf oluyordu... Ve dalgaların kıvrımlarındaki köpükler, sulara sürünerek uçan beyaz kuşlar gibiydi.

Lakin bir gün, ufuklar karardı. Bir fırtına başladı. Öyle bir fırtına ki, tasvirini ancak herkesin kendi muhayyilesi yapabilir.

Geminin kaburgaları çatırdamaya başladığı zaman, birbirlerine sarıldılar. Gözlerini kapadılar...

Ancak ertesi gün —kendilerini sahilin kumlarına uzanmı bularak yabani otlarla tedaviye çalışan zencilerin arasında— gözlerini açtılar.

Ve uzak kayalarda parçalanan enkazdan başka canlı bir şey göremediler.

Zencilerin sahilden epey içeride olan köylerinde birkaç ay oturup, onların dillerini öğrenmeye başlayınca anladılar ki, burası Afrika'nın en kimsesiz yerlerindendir ve on sekiz seneden beri hiçbir beyaz adam uğramamıştır.

Ara sıra sahilde balık tutmaya giden kafileler tekrar söylediler ki, o denizde şimdiye kadar uzaktan geçen bir gemi bile gözlerine ilişmemiştir. Ve artık hissettiler ki -fırtına kendilerini baygın olarak kıyıya attığı zaman— vahşileri orada bulunduran tesadüfe minnettar olmaktan başka yapılacak şey yoktur.

Erkek:

“Mademki beraberiz” dedi “ve birbirimizi seviyoruz, yaşayışımızın herhangi bir yerde olması bizim saadetimizi bozmamalıl”

Fakat kadın hastaydı...

* * *

Evet, kadın hastaydı. Günden güne eriyor, sararıyordu. Nasıl bazı ağaçlar yerleri değiştirildiği zaman —usta bir bahçıvan elinde bile olsalar- yaşayamazlarsa, genç kadın da burada yaşayamayacaktı. Erkek bütün kudretiyle çalıştığı, vasıtasızlık içinde bütün çarelere başvurduğu halde, bunun önüne geçemeyeceğini anlıyordu.

Onu, sert kokular dağıtan ağaçlar arasında, berrak sulu nehirlerin kenarında gezdiriyor, geceleri, yalnız Afrika'ya mahsus olan parlak ayışığı altında onun, mavimtırak damarlarıyla bir istiridye kabuğuna benzeyen kulaklarına, yasamay tatlı gösterecek şarkılar söylüyordu. Fakat hepsi neticesizdi ve kadının bir sene daha ömrü olmadığı muhakkaktı.

O zaman, bu kısa müddette kadına saadet verebilmek için çareler düşündü, aklına viyolonsel geldi. Belki çalgısı olsaydı o, bu kadar üzülmeyecekti.

Ve bir gün, maun ağacından haftalarca uğraşarak yaptığı viyolonselle geldi.

“Sevgilim” dedi, “hayatımız çok yalnız geçiyor. Bak, sana bir arkadaş daha getirdim. Seni bir zamanlar bunu çalmaktan men ettiğim için ne kadar bedbaht olduğumu bilsen...” Sonra sıkılarak ilave etti: “Hem bana da öğretmeni rica edeceğim.”

* * *

Öğrenmeye başladıktan pek az sonra, ufak parçaları çalabiliyordu. Kadın, hayvan derileri üzerine yazdığı notaları buna meşk ettiriyor; bu da onları alarak yabani ormanda saatlerce çalışıyordu.

Öğrendiği parçayı akşamüzerleri latif üstadına tekrar ederken onun ağzından çıkacak bir takdir sayhas1** kendisine en büyük iç genişliğini verirdi.

Kadın da ara sıra çalıyordu. Ve o zaman bu şekilsiz alet, bu at kıllarından yapılan yay, başka bir dünyanın seslerini genç erkeğin kulaklarına, oradan ruhuna götürürdü. Bir gün kadın:

“Bak, bu “Sonbahar Şarkısı'dır” dedi.

Ve nağmeleri insanın içine görünmez mayiler?” halinde akan bir besteyi bitirdikten sonra:

“İşte” dedi, “ölürken senden bunu isteyeceğim.”

Erkek:

“Ver” dedi, “çalışayım...”

“Hayır, bunu son günümün yaklaştığını hissettiğim zaman vereceğim...”

Ve başka bir notayı uzattı.

Bazen üzüntülerin uzattığı, bazen yalancı bir sevincin kısalttığı günler çok çabuk geçti. Ve kadın artık ayakta duramayacak kadar eridi. Gözlerinin esmerleşen kenarlarında, beyaz dudaklarında ölümün tayf halinde dolaştığını genç erkek görüyordu.

Belki, evet, belki iki üç günlük ömrü vardı. Fakat hâlâ “Sonbahar Şarkısı'nı vermemişti.

Birkaç defa, üzerlerinde nota yazılı olan derileri karıştırirken eline geçen bu şarkıyı bir türlü öğretmiyordu. Ölümün bu kadar yakınında dolaştığından ihtimal ki haberi yoktu.

Genç adam onun son isteğini yerine getirememekten korkuyordu: Ya kadın birdenbire ölüverirse?

O zaman bu şarkıyı çalamayacaktı.

Ve göğsünün üst tarafında pürüzlü bir cismin ağır ağır gezindiğini hissediyordu.

Notayı istemek imkânsızdı. Bu, hastaya ömrünün sonuna geldiğini belli etmek olacaktı.

Bir tek isteği onun son günlerinin müsterih geçmesi olduğu halde, bu nasıl yapılabilirdi?

Nihayet bir gün, gene başka bir besteyi uzatırken, kadının başı kucağına sessizce düşüverdi: Bayılmıştı... Erkek etrafa koştu. Bir toprak çanaktan yüzüne sular serpti. O, gözlerini açar açmaz kuru otlardan ibaret olan yastığının altından “Sonbahar Şarkısı'nı çekerek:

“Al” dedi “ve çabuk öğren. Korkuyorum ki vakit az kaldı!”

Erkek yabani ormana koştu, deriyi bir baobap ağacının gövdesine iliştirerek çalışmaya başladı.

Saatler geçti. Akşam oldu. Elinde viyolonsel ve nota ile kulübeye koşan erkek ağlıyordu, içinde sönmez bir acı vardı. Ya öldüyse, diyordu, ya yetişemediysem!

Kulübeden içeri girince, yatakta, gözlerini kapıya dikerek kendisini bekleyen genç kadının yüzünde bir gülümseme dolaştı, elini uzattı...

Elini uzattı ve erkek o eli yakalayıp sakallarından süzülen yaşlara sürerek öperken, kadının gözleri tekrar kapandı.

Kadın ölmüştü.

Ve erkek bunu hissetti.

O zaman deli gibi viyolonsele sarılarak çalmaya başladı. “Sonbahar Şarkısı'nı ona duyurmak istiyordu.

Dikkatle baktı, kadının gözleri açılacak mı diye baktı. Hayır, açılmıyordu.

Sevgilisinin son isteğini yerine getirememekten doğan bir yeisle yayına daha şiddetle bastı ve parmakları daha içten oynadı. Onun kulübenin civarından uzaklaşmadığını zannettiği ruhuna bu sesi yetiştirebilmek için hırsla çalıyordu.

Gözleri, yatakta gülümseyerek yatan ölüye dikilmişti. “İşitmiyor musun, bak, ne kadar aşkla çalıyorum, ne kadar güzel çalıyorum, işitmiyor musun?” demek istiyordu.

O zamana kadar bu kulübede çalınan viyolonsel vahşileri alakadar etmezdi. Fakat şimdi bu şarkı, genç adamın kalbinden ıstırap ve hıçkırık halinde viyolonselin tellerine dökülen bu beste, onları da şaşırttı, donuk hassasiyetlerine kadar işledi ve hepsi koşarak kulübenin etrafına toplandılar.

Şimdi kapıda birbirinin üstüne çıkarak çalgıyı dinleyen zenciler, siyah bir üzüm salkımını andırıyordu. Annelerinin yapraktan eteklerine sarılan küçük çocuklar bile susmuşlardı. Ve kulübenin önü ağlayan zencilerle —evet, bu bir mucizeydi ve hepsi birden ağlıyorlardı— bir arı kovanının ağzına benziyordu.

Genç adam, çalgısıyla beraber toprağın üstüne baygın yuvarlanıncaya kadar çaldı.

İki gün sonra ayılınca, vahşiler, kendisini ormana, her zaman viyolonsel çaldığı bir ağacın altına götürdüler.

Burada taze bir mezar vardı.

* * *

İşte bu genç adam, sağlığında dinletemediği parçayı karısının ruhuna duyurabilmek için, bu yabani ormanda ve bu mezarın başında, senelerden beri viyolonselini çalar.$kitap$, 1213) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 4, $kitap$Birdenbire Sönen Kandilin Hikâyesi$kitap$, $kitap$Hasta sinirlerim için tavsiye ettikleri bu kimsesiz ve gürültüsüz yerlerde, uzun bir akşam gezintisinden dönüyordum.

Sıcak bir sonbahar gününün sonuydu. Gecenin yaklaştığını gören tabiat, serin bir nefes almak için kımıldanıyordu.

Biçilmiş tarlaların ortasında ıslak bir halat gibi parlayarak uzanan patikaya giderken, karşı tepelerin birinde yüksek bir taş bina gözüme ilişti.

Perdesiz pencerelerine vuran güneş, ona kırmızı gözlü bir canavar şekli veriyordu. Ve yıkık duvarlı bir bahçenin ortasında, harap bir kaleyi veya boş bırakılmış bir konağı andıran hazin bir ihtişamı vardı.

Vaktin daha erken olduğunu düşünerek bu binayı yakından görmek isteğine kapıldım.

Kurumuş tarlaların üzerinde yürüdükten, hafif bir sırtı tırmandıktan sonra, yarısına kadar açık duran paslı bir demir kapıyı geçtim, aralarından otlar fışkıran çakıl döşeli bir yoldan yürümeye başladım... İki tarafımda vahşileşmiş ağaçlar ve artık tümsek halini almış eski çiçek tarhları vardı... Kuru bir havuzun kenarında devrilmiş mermer saksılar duruyordu. Ve onların arasında nasılsa kalmış olan beyaz bir kasımpatı, buraları örten siyah perdenin üzerinde geçmişi görmek için bırakılmış bir delik gibiydi.

Yanına yaklaştıkça insana sebepsiz bir ürkeklik veren binanın hiçbir mimariye uymayan acayip bir tarzı vardı: Çapı on iki metreyi geçmeyen bir silindir şeklinde epeyce yükseldikten sonra birdenbire daralıyor ve böylece kule gibi bir parça daha uzanarak üzeri camekânlı bir kubbeyle bitiyordu. Alt tarafını kalın bir taş çember kuşak gibi sarmaktaydı ve bütün bina bu haliyle eski bir yağ kandilini andırıyordu. Tam kapının üstündeki odanın dışarıya doğru cumba şeklinde yaptığı bir çıkıntı da bu kandilin kulpuydu.

Binanın niçin bu şekilde yapıldığını ve sonra hangi cehennem nefesinin buralarda estiğini kestirmek imkânsızdı. Keskin bir bıçakla açılmış hissini veren ince uzun pencereler korkutucu bir karanlıktan başka hiçbir şeyi açığa vurmuyorlardı.

Taş çemberin üzerinde oyulmuş birkaç ayak merdiveni çıkarak paslı çivili, büyük kapıya geldim. Senelerden beri insan eli dokunmamış gibi duran, çürümeye yüz tutmuş tahtalara yaslandım. Yarı yerine kadar batan güneşin sararmış çayırlara, küçük bulut kümelerine bir yılan dili gibi kıvırarak uzattığı son kırmızı ışıkları uzun uzun seyrettim.

Etrafımda hiçbir hareket yoktu. Kertenkeleler bile yosunlu taşların üzerinde, akşamın alacakaranlığına bakarak, yavaşça ilerliyorlardı. Yalnız ıslak tahtaların güneşte çıkardıkları sese benzeyen bazı çıtırtılar vakit vakit duyulmaktaydı.

Gittikçe koyulaşan sessizliğin içinde, derin bir kuyuya muntazam aralıklarla taşlar atılıyormuş gibi boğuk sesler işittim. Evvela istikametini kestiremediğim bu gürültünün, biraz sonra, evin içinden geldiğini anladım. Sesler, aynı muntazam aralıklarla durmadan yaklaşmaktaydı. En sonra büsbütün açılarak taş merdivenlerden ağır ağır inen adımlar haline girdiler ve dayanmakta olduğum kapının arkasında durdular. Doğrulmuş, korku, merak ve hayretten ibaret bir halita* halinde kaskatı kesilmiştim. Başımı arkaya çeviremiyordum, fakat —ufak bir gıcırtı bile yapmadığı halde- kapının yavaşça açıldığını ve soğuk, buz gibi bir nefesin ensemi yalayarak dağıldığını hissettim.

Şiddetle döndüm ve o zaman, akşamın çabucak artan karanlığı arasında, bu taş kulenin esrarlı adamıyla karşılaştım:

Bu, büyük bir baştan, —iskelet halinde bir vücudun üstüne konmuş- büyük ve kırmızı bir kafadan ibaretti. Bir cehennem nebatının liflerine benzeyen kıpkızıl saç ve sakallarının arasında beyaz, fakat saçların renginde çillerle kaplı bir deri görünüyordu. Ve bunların hepsini, çürümüş bir meyvenin donuk rengi, bir toz tabakası halinde, örtmekteydi.

Ve sonra gözleri... Kırmızı çilli kapaklar arasında, bir granit yosununa benzeyen soluk yeşil gözleri vardı. Derin ve karanlık çukurların sonunda birer mahzen kapağını hatırlatan bu gözler hiç, ama hiçbir şey ifade etmiyorlardı.

Sırtında siyah, harap olmuş bir elbise, ayağında eskimiş rugan potinler vardı. İnsan onu, bir cenaze dönüşünden sonra hiç soyunmayarak senelerce aynı halde kalmış sanabilirdi. Ve şimdi kuru vücuduna bol gelen bu siyah elbiseler ona bir korkuluk kılığı veriyorlardı.

Elini bana doğru uzattı. —Ah, bu, dünyada gördüğüm şeylerin belki en korkuncudur.— Bu da aynı kırmızı çilli, çürük beyaz deriyle kaplıydı ve bir insanınkinden ziyade ince bir eldiven giydirilmiş bir iskeletin eline benziyordu. O kadar zayıf, o kadar hayattan uzaktı. Ve gecenin karanlığından pek fark edilmeyen siyah bir ceketin kolundan fırladığı için, üzerime boşlukta asılıymış gibi geliyordu.

Omzuma bir gece kuşu gibi konduğu zaman korkuyla bağırdım ve silkindim:

“Ah... Ne istiyorsunuz?”

Fakat bu el, bu kemik el oraya bir yengeç kıskacı gibi yapışmıştı. Ve o, sükünetle eğildi, göğsünden değil, yalnız ağzının içinden gelen hafif bir sesle bana sordu:

“Siz birdenbire sönen kandilin hikâyesini biliyor musunuz?”

“Hayır!” dedim. “Oh... Hayır...»

“Öyleyse geliniz!”

Dediğini yapmamak mümkün değildi, parmaklarını omzuma batırarak çekiyor ve âcıtıyor, acıtıyordu...

Ayaklarımızın altından kayan bir zemini geçtik, minarelerin esrarlı merdivenlerini andıran dar ve taş bir merdivene tırmanmaya başladık. Korkuyu şimdiye kadar içimde böyle madde halinde hissetmemiştim. Karanlık, bir gece kuşu kanadı gibi yüzüme sürünen, kokusu beynime kadar işleyen bir karanlık vardı. Etrafımızdaki duvarlardan biz yürüdükçe dökülen sıvaların gürültüsü, adımlarımızın boğuk sesine karışıyordu.

Ve ben, bütün korkuma rağmen, nerede ve nasıl biteceğini bilmediğim bu merdiveni kıvrıla kıvrıla çıkıyordum. Sanki onun parmaklarından benim omzuma geçen bir irade beni yediyor,” ayaklarımı daracık basamaklar üzerinde, ona yetiştirmek için, çabuk çabuk hareket ettiriyordu.

Her kata yaklaştığımızda, beni sürükleyen adamın, evvela karışık saçlı başı belli oluyor, sonra hafif bir aydınlık yavaş yavaş bütün vücuduna yayılıyordu. Eyvah... Gece bu merdivenlerden çok aydınlıktı...

Her katta, yarısına kadar açılmış oda kapıları vardı. Bomboş odalara açılan kapılar... Ve dar pencerelerden nur halinde giren gece bu kapılardan bize kadar uzanıyordu. Ve pencerelerin dışında siluet halinde ağaçlar, karışık şekilli dağlar, hayat ve ışık dünyası vardı... Ben bu yarım aydınlığın verdiği cesaretle ona soruyordum:

“Nereye gidiyoruz? Niçin gidiyoruz?”

Eğiliyor, buz gibi nefesi yüzümde dolaşarak yavaşça tekrar ediyordu:

“Siz, birdenbire sönen kandilin hikâyesini okudunuz mu?”

“Hayır!”

“Pekâlâ, yürüsenize!”

Parmaklar etlerime büsbütün geçiyordu; bir külçe halinde tekrar sürükleniyordum.

Bu sefer de merdivende evvela başı kayboluyor, önümde, siyah ve geniş pantolonun içinde kuru bir dal gibi duran ve basamakları çabuk çabuk atlayan iki ayak kalıyordu. Sonra gene o mayi halindeki karanlık, gene kopup düşen sıvaların haykırışı... Ayak seslerimiz ve hepsinin birden, toprak altından gelen bir bağırış halinde yaptıkları korkunç uğultu...

Sonra ikinci ve üçüncü bir kat geliyor, kapıları yarı açık boş odalar, bıçak yarası gibi ince uzun pencereleri ve artık tepelerindeki birkaç yaprağı fark edilen siyah ağaçları tekrar görüyordum. Her katta, daha kuvvetsiz olarak, dudaklarım kımıldardı:

“Nereye gidiyoruz, niçin gidiyoruz?”

Fakat cevap hep aynıydı:

“Siz, birdenbire sönen kandilin ne olduğunu biliyor musunuz? O halde yürüyünüz!”

Ve korkunç çıkış tekrar başlıyordu.

Nihayet, nerede olduğumu, ne kadar zamandır bu yükselişin sürdüğünü, hatta kendimi bile büsbütün unuttuğum bir zamanda birdenbire durduk. Önümdeki adam eliyle bir kapağı kaldırdı. Oradan girdik. Kapağı tekrar kapamak için omzumu bıraktığı zaman, derin bir rüyadan uyanıyormuş gibi oldum ve etrafıma baktım.

Burası yuvarlak bir odaydı. Kulenin en tepesinde oldugunu tavandaki camekânlı, küçük kubbeden anlıyordum. Oda, ötekilerin büsbütün aksine olarak, çok güzel döşenmişti. Karanlık duvar kenarlarında muhteşem koltukların gölgeleri belli oluyordu.

Tam camekânlı kubbenin altında, yani odanın ortasında, yuvarlak bir masa ve üzerinde hareket etmeyen bir alevle hafif hafif yanan bir yağ kandili vardı: Aynen içinde bulunduğumuz binanın şeklinde bir kandil...

Uzaktaki köşede, içerisinde biri yatıyormuş gibi kabarık duran bir yatak vardı, bana nazaran eğri olduğu için, kimin yattığını göremiyordum. Dayanılmaz bir merakın dürtmesiyle yaklaştım ve orada yatanı gördüm. Gördüm... Ve bogazına şişler sokulan bir hayvan gibi acı bir çığlık kopardım: Orada bir iskelet yatıyordu. Kurumuş ve siyahlaşmış etleri yanak kemiklerine yapışmış ve sarı saçları çürük bir yastığa küme küme yığılmış bir kadın iskeleti...

Bu anda, kırılan bir camın şangırtısını andıran bir kahkaha kulaklarımın dibinde patladı, siyah elbiseli adam:

“Pek mi korktun?” diyordu. “Niçin, niçin korkuyorsun? Senden, yani hayattan büsbütün ayrı bir şey diye mi? Fakat bu aptallıktır. Onun bizden farkı, bizim ondan farkımız nedir ki? Hiç... Bak, eğil de bak... Bu dişler yok mu, bu muntazam dişler, onların arasından, şimdi bizim konuştuğumuz şeylere benzemeyen ne tatlı sözler çıkardı bilsen... Düşünüyor musun ki, bakmaya tiksindiğin bu dişleri görebilmek için onun tebessüm etmesi nasıl sabırsızlıkla beklenirdi! .. Tahmin edebilir misin ki, boğazına dolanarak seni boğacakmış gibi korktugun bu saçların güneş altında ne hayat dolu parlayışları vardı.

“Hem bu kadın benimdi. Şu ellerim, şu sana laf söyleyen ağzım nasıl benimse, o da öyle benimdi. Fakat biliyor musun, kollarımın arasından sıyrılıvermesi ne kolay oldu... Onunla aramızda hiçbir mesafe yoktur. Bizim onun haline geçivermemiz için bir sebep bile lazım değil ve bu iskelet bize o kadar yakındır ki, ondan korkmak için ancak bir insan kadar kör ve düşüncesiz olmalıdır.”

Şimdi sesi pirinç bir havan gibi ötüyordu. Sanki bu adamın boğazında bir perde vardı ve bazen içinden gelen şiddetli sesler bunu kaldırarak kulakları çınlatıyor, sonra şiddet azalınca perde tekrar düşerek sesler, bir duvar arkasından söyleniyormuş gibi kısılıyordu.

Verecek cevap bulamamaktan doğan bir ürkeklikle sordum:

“Sizi bu kadar sarsan, fakat hakikate yaklaştıran bu ölümün sebebi neydi?” dedim. “Nesi vardı?”

“Hiç!” diye cevap verdi. “Hiçbir şeyi yoktu. Senin kadar hayata bağlı, bu taş bina kadar sağlam —eliyle camekân kubbeyi işaret etti— ve şu yıldızlar kadar nurlu ve zarifti.

“Saadeti aramızda bir alev gibi hissediyor, bu alevden ısınıyor ve aydınlanıyorduk... Fakat...”

Ses yine uzaktan geliyormuş gibi yavaşladı:

“Fakat biliyor musun, o kuvvet ki hiçbir şeyi eksik olmayan yağ kandillerinin alevini gelip alarak onları birdenbire karartır!”

Ne demek istediğini anlamayarak yüzüne baktım.

“Gel” dedi, “seninle birdenbire sönen kandilin hikâyesini okuyalım. O zaman bu kadını hangi ölünün götürdüğünü anlayacaksın.”

Orta yerdeki masaya doğru yürüyerek orada, kandilin önünde açık duran siyah kadife kaplı ince bir kitabı aldı.

“Bunu, yanımızdaki kadının yüzlerce sene evvelki cetlerinden biri yazmış” dedi.

Geniş bir kanepeyi masanın kenarına sürükledi. Üzerine yan yana oturduk. Ve ben, kurumuş yapraklar rengindeki sarı ve kalın sahifelerde eski, fakat keskin bir el yazısını, gözlerimi ara sıra uzaktaki iskelete çevirerek ve yanımda, başına vuran kırmızı ışıkla akşamı seyreden bir sfenks gibi duran adama bakarak merak ve sonra hayretle okudum:

“Yüzlerce eser yazdım. Her eserime kalbimin veya dimagimin bir parçasını koyuyordum. Ve bunlar, hakikate çok yakın şeylerdi. Fakat hiçbir yazımda bizzat hakikatin bulunmadığını biliyordum. Her güzel yazan gibiydim: Konuştuğum şeyler benden evvel yüzlerce defa tekrar edilen lafların değiştirilmiş şekliydi. Halbuki ben, kulaklara bilmedikleri şeyleri söylemek, göz hudutlarının arkasına geçmek istiyordum. Ve bunun için çenemi avuçlarıma ve kollarımı dizlerime dayar, gözümü yere veya ufka çevirerek gördüklerimin daha ötesindeki şeyleri de bilmek isterdim. Fakat toprağın alaycı bir susuşu, ufkun lakayt bir kaçışı vardı. Bana, “Senin gözlerin”, diyorlardı, “açık bıraktığımız şeyleri görmek için bile çok küçük ve zayıftırlar. Sakladığımız hakikatleri nasıl bir cesaretle anlatmak istiyorsun?..” Fakat ben arıyor, mütemadiyen arıyordum.

“Yine bir gün odamda, masamın başında çenemi defterlerime dayamıştım, beyaz kâğıdın üzerine yayılan sakallarımın kıvırcıklarına bakıyordum. İstiyordum ki, bu beyaz tellerin her biri ince bir kalem olup bu yaprakları bütün bilmediğim şeylerle doldursunlar ve ben onları hiç durmadan okuyayım, okuyayım...

“Fakat birdenbire kâğıtlar ve sakallarım görünmez oldu. Odam ansızın kararıvermişti. Başımı kaldırınca, önümde senelerden beri aynı intizamla yanan kandilimin sönmüş oldugunu gördüm. Hiçbir rüzgâr veya hareket olmadığına göre, yağının bitmiş olması lazımdı. Lakin elime alıp bakınca, yağının dolu, fitilinin kusursuz olduğunu gördüm; haznesinde bir delik, boğazında bir sakatlık yoktu.

“Benim farkına varamadigim bir rüzgâra hamlederek** tekrar yakmak istedim... Fakat hayret: Yanmıyordu. Yaklaştırdığım ateşler yalnız fitili kızartıyor ve oradan hoş olmayan kokular çıkarıyordu. Alev, senelerden beri devam eden kırmızımtırak alev artık yoktu.

“Hangi sebebin bu ihtiyar şamdanı kararttığını düşünürken, kaybolan aleve benzeyen bir ışığın kafamın içinde parlamaya başladığını hissettim. Ve karşımdaki kandilin arkasında, ona benzeyen sayısı bellisiz kandiller sıralandığını gördüm. Kimisi benimki gibi sönmüştü ve kimisi hâlâ kırmızı ve değişmez bir alevle parlıyordu. Fakat ara sıra bunlardan biri, hiçbir rüzgar, hiçbir üfleyen olmadığı halde, yavaşça kararıveriyordu. Ve bu sönük kandillerin bir daha aydınlanması da mümkün değildi.

“Silkindim, bunu kendime bir ihtar telakki ettim. Artık bulmak istediğim hakikati burada arayacaktım:

“Yağları çok, fitilleri kusursuz ve her şeyleri tamam olan kandillerin sebepsiz yere niçin söndüklerini ve kaybolan alevlerin nereye çekilip gittiklerini bulmalıydım.

“Bunun için, aynen kandilimin şeklinde bir bina yaptırarak oraya yerleştim. Etrafımda dolaştığını hissettiğim büyük hakikate burada kavuşacağımı biliyordum. Şimdi, en yakınlarımı bile sokmadığım bu odada, gözlerimi tepedeki camlardan geçirerek yukarılara bakıyor, orada birdenbire sönen kandillerin alevlerini arıyorum...”

Kitabın intizamsız aralıklarla yazılan diğer kısımları, bir kazana hapsedilen buhar gibi kenarlarını sıkıştıran bir kafanın, görünmeyen, işitilmeyen ve dokunulmayan bir hayaleti takip ediyormuş gibi etrafına nasıl hamleler yaptığını gösteriyordu.

Bataklık kenarlarındaki çürük sazların rutubetli ve ekşi kokusunu dağıtan kalın yapraklar parmaklarımın altından bahtiyar bir günün saatleri gibi çabucak geçiyorlardı.

Ve sebepsiz yere sönen yağ kandillerinin hazin hikâyelerini, bir İbrani peygamber gibi, içim sarsılarak okuyordum:

“Beraber yanmak için yapılmış iki tane kandil vardı. Alevlerini, birleşmek istiyor gibi, birbirlerine eğerlerdi ve birisinin yetişemediği yeri öteki aydınlatırdı...

“Aralarında ipek kumaşlar gibi kıvrılan ve parlayan ışık huzmeleri gidip gelirdi... O kadar benzer ışıklarla yanarlardı ki, etrafa dağıttıkları aydınlığın ayrı yerlerden geldiğine ihtimal vermek mümkün değildi... Fakat bir gün, yağı çok, fitili yolunda, haznesi sağlam olan bu kandillerin biri, en beklenmedik zamanda, yavaşça kararıverdi. Titrek bir ışıkla yas tutmak isteyen diğeri ise onun arkasında gitmekte gecikmedi.

“Ve ben, dört beş tanesi bir arada birçok kandiller daha gördüm. İçlerinde savaştan çıkmış bir kılıç gibi parlayan yenileri olduğu gibi, mahzenlerdeki yosunlu küplere benzeyen eskileri de vardı. Ve büyük kandillerin yanında civciv gibi duran küçükler, oynak alevlerle kıpırdıyorlardı. Ve bunlar, adeta ses çıkaran bir şetaretle beraberce yanarlarken aynı hissedilmeyen rüzgâr, hiçbir benzerlik sırasına bakmayarak, hepsini birer birer söndürüverdi.

“Yağları daha bitmemişti yarabbi, daha uzun müddet yanabilirlerdi. Ben, artık anlamak istiyorum, bu alevleri alıp götüren hangi sarsılmaz kudret, hangi dayanılmaz sebep, hangi yaradılış mantığıdır?..

“Ve ben, altından yapılmış yeni ve çok güzel bir kandil gördüm. Usta bir kuyumcu elinden çıktığı, kenarlarını süsleyen göz alıcı ziynetlerden belliydi.

“O kadar tatlı bir ışığı vardı ki, kandilin parlak madenine su halinde akan bu ışık, çıplak omuzlara dökülen kumral saçları andırıyordu.

“Ve alevi o kadar beyaz, o kadar hayat doluydu ki, yanacağı müddeti sonsuzlukla ifade etmek, onun ömrünü kısaltmak olurdu.

“Fakat bu da gözkapakları açıldığı zaman kaybolan bir rüya gibi, kendisine iştiyakla” bakanların önünden çekiliverdi.

“Ah... Yanmak isteyen kandilleri sebepsiz yere ve birdenbire söndüren kuvvetin, bu alevi saklayacak kadar güzel yerleri var mıydı acaba?..”

Artık sonlarına yaklaştığım kitabı avuçlarımın arasında sıkıyor, isyandan ve kızmaktan vazgeçerek bir iman ve tevekkül ifade etmeye başlayan satırları kandilin kızıl ışığına tutarak okuyordum:

“İsteklerime varabilmek için dış dünya ile bağlarımı azaltmak lazım geldiğini seziyordum. Vücudumdaki her yıkılış, kafamda yeni bir parlaklığa yol açıyor. Ellerimin titremesi arttı, fakat ben baktığım şeyleri daha sebatlı ve intizamlı görmeye başladım. Ah, ey peşinde koştuğum hakikat, nihayet seni yakalayacağım.”

Diğer sahifeler gittikçe karışan bir yazıyla şöyle devam ediyordu:

“Görüyorum... Parlak alevlerin üzerine uzanarak onları alıp götüren siyah eli artık fark etmeye başladım. Yazdığım yazıları seçmekte güçlük çeken gözlerim, bu alevleri çok uzaklara kadar kovalayabiliyor. Belki yakında onların nereye saklandıklarını söyleyebileceğim. Hiçbir şeyleri eksik olmadığı halde, birdenbire sönüveren kandilleri hangi kuvvetin kararttığını ve alevlerin nereye gittiklerini öğrenmek üzereyim. Ey her tarafımdan yavaş yavaş çekilen hayat, yalnız kafama ve gözlerime birik!”

Son sahifeye gelmiştim. Burada yazı artık okunmaz bir şekil alıyordu. Deliliğe yakın bir merakla gözlerimi büsbütün yaklaştırdım ve devam ettim:

“Gerçi ellerim kımıldamakta güçlük çekiyor ve gözlerim yazdıklarımı görmüyor, fakat ne ehemmiyeti var? Artık hakikatin pek yakınındayım.

“Konacağı dalın etrafında uçan bir kuş gibi başımın üzerinde kanat çırpışlarını duyuyorum.

“Önümde sıralanmış birçok kandiller var... Parlak ışıkları birdenbire yok olan zavallı kandiller...

“Onların üstüne doğru uzanan siyah ve büyük bir hayalet görüyorum. Ve alevler titreşerek hep bu istikamete uçuyorlar. Fakat nereye gidiyorlar, Yarabbi: Ve o hayaletin aslı nedir?

“Bazen açılır gibi olduğu halde gözlerimin üzerine tekrar düşen bu perde ne zaman büsbütün kalkacak?

“Lakin artık bir hakikat dünyasını görmek üzere oldugum muhakkak. Gittikçe kuvveti artan bir ışık, bana yaklaşıyor, yaklaşıyor... Etrafım gittikçe daha aydınlandı... Ah... İşte... İşte o kandilleri birdenbire söndüren kuvvet...”

Eyvah... Kitap burada bitmişti. Okuduğum müddetçe hiç ses çıkarmadan yanımda oturan adama çılgın gibi sarıldım:

“Söyleyiniz” dedim, “kitap niçin burada bitiverdi? Söyleyiniz, kandilleri birdenbire söndüren hangi kuvvettir? .. Söyleyiniz, bu adam niçin yazmamış, niçin devam etmemiş?..”

Siyah elbiseli adam yavaşça ayağa kalktı, hafiften gelen sesiyle:

“Bir gün” dedi, “onu elinde kalemiyle bu masada ve bu kitabın başında ölü bulmuşlar...”

Birdenbire tepemizdeki camları sarsan bir kahkaha attı:

“Fakat” dedi, “yağları çok, fitilleri mükemmel, hazneleri kusursuz olan kandilleri birdenbire ve sebepsiz yere söndüren kuvvet, o adaletli ve şefkatli kuvvet, bu adamın emeklerine acıdı, ancak son dakikada bulduğu, fakat ifade edemediği büyük sırrın kaybolup gitmesini istemeyerek, bu hakikati onun çocuklarında hiç şaşmadan devam ettirdil”

Kolumdan tutarak yatağa doğru yürüdü. Orada, yarım kalmış bir şikayete devam etmek istiyormuş gibi, ağzı aralık duran iskeleti gösterdi. Sonra, kurumuş dalların rüzgârda çıkardıkları iniltiye benzeyen bir sesle:

“İşte” dedi, “o zamandan beri, bu adamın neslinden gelen herkes, hiçbir sebep olmadan, en parlak zamanlarında, böylece sönüverdiler...”

İskelet halindeki başının neresinden çıktığına şaştığım iki damla yaş, gözlerinin derin çukurlarından aşağıya doğru yuvarlanıyordu... Kemikten ibaret kolunu onları silmek için kaldırırken oda birdenbire karardı.

Masanın üzerindeki kandilin kırmızı alevi, hiç küçülmeden ve titremeden, yavaşça yok oluvermişti. 1929$kitap$, 1749) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 5, $kitap$Bir Delikanlının Hikâyesi$kitap$, $kitap$Öyle zamanlarım olur ki, beni sessizce bekleyen odama giderken, bu her akşamki yürüyüş beni sıkar, boğar ve ben caddeyi örten kalın kar tabakasının üstüne uzanarak orayı nefesimle eritmek, ta toprağa kadar bir delik açmak isterim. Evin kapısını her akşamki gibi anahtarla açmak, sonra kapamak, karanlık koridorda yavaşça ilerlemek, merdiven basamaklarını ayaklarımın ucuyla aramak, —ki onları saymış ve ezberlemiştim ve dönemeç yerlerinin kaçıncı ayaktan sonra geldiğini gayet iyi bilirdim— nihayet odama girmek... Bütün bunlar beni deli eder. Bir kere de başka şeyler yapabilmek için mesela balkona tırmanmak, pencerenin camlarını kırarak içeri girmek ihtirasını duyarım.

Odamda beni kitaplarım bekler. Bu yegâne tesellidir. Her eşyasını ayrı ayrı ve gayet iyi tanıdığım bu odada yalnız onlar her zaman için yeni bir koku taşırlar. Her zaman söyleyecek birçok lafları vardır. Mesela, masanın kenarındaki ucu kırık mermer tütün tablasını belki yüz defa üstten, alttan, sağdan, soldan tetkik etmiş, elime alarak saatlerce kırık yerdeki ince damarları ve pürüzleri seyretmişimdir. O bana artık kendi sesim kadar bildiktir. Halbuki en çok okuduğum bir kitabın en çok okuduğum bir satırı bile bana bazen başka şeyler söyleyebilir. Yalnız onların böyle en mahrem taraflarını bile görebilmek için uzun bir beraberlik lazımdır. Kitaplar yeni tanıdıklarına karşı çok ketum olurlar. Bir kere de onlarla laubali oldunuz mu size malik“! oldukları her şeyi verirler ve onlar bizim isteyebileceğimiz her şeye fazlasıyla maliktirler. Kitapları bir kadın gibi sevenler, yalnız bekâr odalarının azabını daha az duyarlar. Ellerinde bir kitapla beraber yattıkları, başuçlarındaki lambayı yaktıkları zaman, bahtiyar bir evlilik hayatının daima tekrar edilen saadetini hissederler. Kitaplarla zifafa girmesini bilen adam, beşerliğinden kurtulmaya başlamıştır. Ve biz daima, daima beşeriz.

Kadını hiçbir zaman inkâr etmedim. Hatta geceleri beni odama o kadar karışık bir halde yollayan, ekseriye bir kadın muvaffakiyetsizliğidir. Ve ben, bilmiyorum neden, hiçbir kadından âşıkça iltifat görmüş değilimdir. Kadınlar benden hoşlanıyorlar, fakat beni sevmiyorlar. Ben onlarda herhalde ya pek çocuk, ya pek ukala bir tesir yapıyorum. Gayet iyi bilirim ki, en münevver ve zeki kadın bile, mesela bir “Balzac romanlarının kıymeti” bahsini ancak yirmi dakika dinleyebilir. Halbuki ben, en güzel bir kadını bile bir “Balzac romanlarının kıymeti” musahabesine* feda edebilirim. Ve bende, onların asıl bayıldıkları gurur ve teenniden,* ağırlıktan eser yoktur.

Bütün bunlara rağmen kadın gene benim en zayıf tarafımdır. Fena bir zamanımda bana her haltı ettirebilir. Kadın benim etimin, kemiğimin, kanımın ve muhayyilemin müthiş bir ihtiyacıdır. Buna mağlup olmak bir hayvanlık, bunu inkâr etmek daha büyük bir hayvanlıktır. Onlarla beraber olduğum zaman donuk, ihtirassız, adeta cinsi hislerimden uzaklaşmış bir adam oluyorum. Ve kadın muvaffakiyetsizliklerimin en büyük sebebi de, zannediyorum ki budur. Bilmem bunun sebebi bir utanma veya bir korku mu? Fakat dimağımın, içimde kabarmak isteyen bu ihtiyacı bana adi, pis ve gülünç göstererek beni susturduğunu biliyorum. Ama yalnız ve kadından uzak kaldığım zamanlar... O zaman dimağım da beni yalnız bırakıyor: Yahut bana hükmünü geçiremiyor ve ben feci bir hırs ve imkânsızlık içinde çırpınıyorum. Öyle zamanlarım olur ki, -bunun için de mesela bir kitabın çok masum bir cümlesi veya sokaktan gelen bir kadın sesi kâfidir— o zaman benim için yalnız kadın vardır. İliklerimin içinden bile “Kadın!” diye bağıran sesler işitirim. Ve o zaman benim için yalnız bir tek kadın vardır. Yani, bütün kadınlar benim için birdir. O zaman genç, ihtiyar, güzel, çirkin, herhalde bir kadına malik olmak, benim için su içmek gibi bir şeydir. Hatta bu ihtiyacın derece ve şiddetini anlamak için muhayyilemde kabaran kadın hayallerini gittikçe çirkinleştirir, kötüleştiririm. Nihayet öyle bir an olur ki, bu hayal pis ve korkunç bir acuzeye kadar iner. Ve ben, ben onu da isterim. Böyle zamanlarımda kadınları yalnız bir tek hissimle severim, hatta anamı bile... Her gelişinde boğmaya mecbur olduğum bu hislere gitgide daha çok esir oluyorum.

Bir gün haftalık bir mecmuadaki bir çorap reklamı şiddetle gözlerimi buğulandırdı ve damarlarımda, kadın isteyen acayip bir kanın dörtnala dolaştığını hissettim. Koltuğun kenarlarını yakaladım. Sonra ayağa kalkarak odanın bir başından bir başına hızlı hızlı yürümeye başladım. Nihayet daha fazla duramayarak sokağa fırladım. Caddeye çıkınca bu kadın kalabalığı içinde şaşırdım. Geliyorlar, gidiyorlar, gülüyorlar ve konuşuyorlardı. Hepsinin yüzüne sanki bir tanıdığı arıyormuş gibi ısrarla bakıyordum. Gözlerimi vücutlarında gezdiriyor, kalçalarda uzun müddet kalıyor, bacaklara indiğim zaman tıkandığımı, boğulur gibi olduğumu, avaz avaz bağırmak istediğimi hissediyordum. Ve her şeyden evvel, kendilerini soyuyordum: Çırçıplak... Sonra bu çıplak vücutları yakalıyor, eziyor, kıvırıyor, boyunlarını, enselerini ve kollarını öpüyordum. Hiçbir zaman kendimi kaybetmiş değildim. Hatta yürüyüşümdeki, bakışımdaki tabiilik ve sükünetin içimdeki vukuatla yaptığı tezada, kendime bile hissettirmeden, kıs kıs gülüyordum. Akşamüzeriydi ve kadınlar daha çok birbirlerine benzemeye başlamışlardı. O kadar ki, boyları ve vücutlarının şekli bile gitgide aynı oluyordu. Ve ben onların başka başka kadınlar olduğunu yalnız değişen kokularından fark ediyordum...

Simsiyah bir şekle çarptım ve durdum. Başı ancak göğsümün hizasına gelebilen bir kadındı. Biraz öne doğru eğilerek özür diledim. Bu, onun homurtusunu ve başlamış olduğu fena bir kelimeyi yarım bıraktırdı. Yüzüne baktığım zaman, gözlerinin etrafının şiddetle karartılmış olduğunu gördüm. Siyah bir tülle sımsıkı sardığı başının iki kenarından açık sarı saçlar fırlıyordu. Yakası ve kolları siyah kadifeli düz bir mantosu vardı. Ve hayret! Dudaklarının kenarlarındaki buruşukluklara, pişkin gülüşüne rağmen, on altı yaşlarından hiç de fazla görünmüyordu. Bulunduğumuz yer bir köşe başıydı ve sağımızda loş ve kimsesiz bir sokak uzanıyordu. Kolundan tuttum, o tarafa doğru çektim. Mukavemet edecek oldu; gözlerimi yumdum ve başımla gelmesini işaret ettim. Şaşırmış gibiydi. “Olmaz!” diye kolunu çekiyor, fakat sahiden vazgeçeceğimden korkarak, cesaret vermek isteyen bir gülüşle yüzüme bakıyordu. Bundan istifade etmek için kolumu gevşettim. O zaman biraz yaklaşarak sordu:

“Evin uzakta mı?”

“Hayır, şurada!..” diye cevap verdim. Kendisini serbest bıraktım ve yan yana yürümeye başladık.

Yukarıdan aşağı bir süzdüm: Yürüyüşü muntazamdı, fakat küçük ve biraz şaşkın adımlar atıyordu. Kalçaları pek yoktu. Gözüm yanında sallanan eline ilişti. Durakladım. Bu küçük, temiz ve ümidimin üstünde güzel bir eldi. Parmaklarını biraz içeri doğru kıvırmıştı. Büzülmüş minimini bir kuşa benziyordu. Hemen yakalayacaktım, fakat kendi kendime, “Hepsini odaya saklayalım!” dedim. Merdivenleri çıkarken bacaklarına dikkat ettim. İnce, gergin ve ahenktardılar. Eski ve siyah çorabın altından bile pembe ve tatlı bir deri görünüyor gibiydi. Sakin olmak için bir elimle merdiven tırabzanlarına sarıldım, öbürüyle de boyunbağımı sımsıkı yakaladım. Niçin, mesela ceketimin kenarını değil de, boyunbağımı yakaladım, bilmiyorum.

Oda kapısını anahtarla açmaya uğraşırken içimde sevince benzeyen bir şey, sabırsızlık ve hırs vardı. Ellerim titriyordu. Ve bu küçük an, bana bütün geldiğimiz yoldan uzun görünüyordu. Fakat içeriye girince hiç beklemediğim, çok tuhaf birtakım vakalar cereyan etti. Hatta o akşamdan sonra uzun müddet kendimi toplayamadım, acayip bir hava içinde yaşadım, bütün bunlar sırasıyla aşağıdaki şekilde oldu:

Odadan içeri girip kapıyı kapayınca, hiçbir şey söylemeden, hatta yüz yüze bile bakışmadan, derhal kendisini yakaladım; yarı kucağımda ve yarı sürükleyerek duvar kenarındaki kanepeye götürdüm. Kız bir kere “Ah!..” dedi ve galiba başka şeyler de söyledi. Fakat ben aldırış etmedim. Gözlerim sımsıkı kapalı, onu rastgele öpmeye başladım. Dudaklarımın altında sıcak ve ince bir deri duyuyordum. Sonra kollarını yakalayarak yüzünü, çenesini ve dudaklarını öpmek istedim. O, dudaklarını içeriye doğru sıkmıştı; çırpınıyor, tokatlıyor, kapalı ağzından kesik iniltiler çıkarıyordu. Ateş gibi yanan yanaklarına ağzımı götürdüğüm zaman ШК bir yaşlık hissettim, gözlerimi açtım ve onun ağladığını gördüm. Şaşkın, kararsız, doğrulmuştum. Anlamayarak bakıyordum. O da doğrulmuş, kanepenin köşesine büzülmüş, yüzü, ellerinin, titrediği uzaktan bile fark edilen küçük ellerinin içinde, omuzları şiddetle sarsılarak ağlıyordu. Bir müddet öyle durdum. İhtimal birkaç dakika geçti, birdenbire büyük bir hiddetin kafama doğru çıktığını fark ettim. Orta yerdeki masanın üstüne sıçrayarak oturdum. Ellerimle iki yanımı yakaladım. Biraz da böyle bekledikten sonra bağırmaya başladım:

“Bu da ne? Yeni moda mı bunlar? Bana bak! Sahiden anlamıyorum ne demek istiyorsun?.. Sen buraya neden geldin kızım? Başka şey mi bekliyordun? Yoksa böyle birdenbire başlayışım namusuna mı dokundu? Yanına oturmalı, evvela elini yakalamalı, bakışıp gülüşmeli, yarım saat cilveleşmeliydi, değil mi? Yook yavrum, ben iş güç sahibi adamım, şu kitapları görüyor musun, okuyacak adam bekliyorlar. Ben her zaman en kısa yoldan giderim... İşte bu kadar...”

Biraz durdum, aklıma bir şey gelmişti. Parmağımı şaklattım ve devam ettim:

“Yoksa bunlar hep komedi mi?.. Öyle ya, hep komedi... Söyle, ne yapmak istiyorsun bu komediyle? Ahha, şimdi an- İlyorum. Bari bu usulü çok tatbik ettin mi? Sen kârın yolunu tutmuşsun be kızım!.. Bu dünyada merhamet ehli çoktur, seni herhalde istediğinden ziyade memnun ederler. Fakat bu iyi usul... Sizin gibi kadınların namuslu rolüne çıkması, bu gayet iyi usul... Sukut etmiş" masume... Allah Allah... Altı yüz sahifelik roman... Beybaban miralaydı... Komşunun oğlu... Söylesene?.. Yoksa başka türlü mü? Baba şehit, anne aç... Kardeşler var... Hem de mektebe gidiyorlar. Derhal kendini feda ediyorsun, değil mi? Ne müthiş şey be! Söylesene, senin hikâyen hangisi? Belki de sen adamına göre başka şeyler anlatıyorsun. Bu da senin zekânı gösterir. O kadar güç bir şey de olmasa gerek, sen kitap okur musun? Ha? Öyleyse hiç korkma... Bir kişiye üç dört hikâyeyi birleştirip anlatsan sermayen gene tükenmez... Bizim memleketin büyük muharrirleri* her gün yenisini yazıyorlar. Fakat ne yaman usul be... Bunu hepiniz yapıyor musunuz şimdi? Vay haline cümlemizin... Biraz gözyaşı, biraz çarpıntı, dinleyeni de söyleyen gibi ağlatan feci bir hikâye: Ah, hayat, hayat, lanet ѕапа!.. Sonra da burun kanamadan, üç dört kişiden alamayacağın bir para... İhtimal daha fazla verenler de vardır. Artık o sizin ustalığınıza, adamın hassaslığına bağlı. Ve sonra kalpsiz herifin biri çıkıp da muhakkak ısrar ederse kaybedilen bir şey yok ya... Biz alışkınız değil mi?”

Masadan indim. Karşısına geçip ellerim pantolonun cebinde biraz durdum. İnsafsız ve hain, devam ettim:

“Fakat iki gözümün bebeği, bu sefer yanlış kapı çaldın. Sen bu usulü daha ziyade kırkını geçmiş memurlarla lise talebesine tatbik edecektin. Onların yürekleri daha yufkadır. Bana vız gelir... Şu kitapları görüyor musun? Yarısından çoğu hep seninkine benzeyen masallarla dolu. Ve senden yüz kat akıllı ve usta adamlar anlattıkları halde, gene beni kandıramıyorlar. Görüyorsun ya, söktüremedin. A canım, ben de vakit bıraktım mı ya? Kapıdan girer girmez... Hah hah hah...”

Gülüyordum. Ellerini yüzünden çekti. Yaşlar gözlerinin kenarındaki siyahlığı, hatta bütün yüzünü yıkamışlardı. Dudaklarının kenarında o, sokaktayken gördüğüm, pişkin çizgiler yoktu. Bu, on beş yaşında, hatta daha küçük bir kız çehresiydi. Şikâyet dolu bir sesle, dudakları titreyerek sordu:

“Niçin bana böyle şeyler söylüyorsunuz?.. Niçin siz...”

Bu çocuk sesi, bu kalınlaşmamış, bu yalvaran çocuk sesi... Yanına yaklaştım. Yüzüne dikkatle baktım:

“Yoksa... Yoksa sen sahiden mi ağladın?”

Odanın bir başından bir başına iki üç kere gidip geldim.

Pencerenin yanında durdum. Karanlık caddeye uzun uzun baktım. Kafamın içi bomboştu. Topuğumun üzerinde hızla geriye döndüm. O, tekrar ellerini yüzüne kapamış, ağlıyordu. Birkaç kere daha gidip geldim. Ara sıra durup ellerimle havada işaretler yapıyor ve onun sarsılan başına bakıyordum. (Siyah tül düşmüştü, biraz uzunca olan sarı saçları omuzlarına dökülüyordu.) Ya... hımm... ya... diye karmakarışık ve manasız heceler mırıldanıyor, meseleyi kavramaya çalışıyordum. Fakat galiba bundan biraz korkuyordum da... İçimde utanmaya benzer ağır bir şey vardı ve bu sonra nedamete benzer bir şey oldu. Bu çocuğu fena yaralamıştım. Gözlerime bir yaşın çıkmak istediğini hissettim ve alt duda- біти ısırarak bunları geri gönderdim.

“Peki ama, a çocuğum” dedim, “niçin hemen söylemedin? Niçin sahiden ağladığını hemen söylemedin? Vakit bıraktım mı desene... Dinleyecek halde miydim? Ahhh...”

Yanına gittim, bir elimle çenesini tutarak başını yukarıya kaldırdım. Hiç mukavemet etmeden gözlerimin içine baktı.

“Ne kadar çok ağlamışsın sen” dedim, “ne kadar çok.”

Yanına oturdum. Elimi omzuna koydum. Her şeyi tamir etmek istiyor, fakat rabıtasız birçok laflar söylemekten başka bir şey yapamıyordum.

“Artık sus ama... Susacaksın değil mi? Vah yavrum, vah benim çocuğum... Seni ne kadar korkuttum kim bilir? Sen envai türlü adamların keyiflerine uymuş, türlü sarhoşların türlü kepazeliklerini görmüşsündür. Bu hayatta hepsi olur, buna rağmen, bu hiç beklenilmedik vaziyet senin hala çocuk olan kalbini kim bilir nasıl ürküttü? Her şeyi unutarak minimini bir kızcağız gibi ağlamaya başladın. Vah sana... Ben ne hayvandım yarabbi... Ama artık sus... Hâlâ kızıyor musun? Benden çok nefret ediyorsun, değil mi? Belki de hiç kızmadın da yalnız şaşırdın... Baksana bana... Aman yarabbi, ne güzel gözlerin var senin... Mavi değil mi onlar? Fakat bebekleri odanın alacakaranlığında o kadar büyüyorlar ki, uzaktan siyah gibi görünüyorlar. Ben hiç böyle göz görmemiştim: Gündüzün açık mavi, geceleri siyah... Hâlâ omuzların titriyor, korkuyorsun! Sen bir yabani ördek kadar ürkeksin... Ve o kadar da güzel... Nasıl oldu da sen bu yollara düştün be kızım?”

Parmaklarımı saçlarında gezdiriyordum, sonra minimini ellerini avucuma aldım:

“Bak şu ellere... Küçük bir sultanın elleri gibi... Bunlar hiç de kahır çekmişe benzemiyor. Sen daha pek yeni yuvarlandın galiba kızım?.. O sokaktaki halin de ufak bir sarsıntıyla hemen kayboluverdi... Sen kendine dönmek için bir işarete bakıyormuşsun. Daha bu kadar acemisisin bu işlerin. Başını omzuma dayıyorsun... Artık barıştık değil mi? Benden artık nefret etmiyorsun, korkmuyorsun... Zaten sen kimseye kızamazsın ki... Daha o kadar çocuksun. Fakat söylesene kızım, nasıl oldu bu? Nasıl oluyor da sen... Bu kadar ince, bu kadar temiz... Anlatsana bana hepsini!.. Koy başını göğsüme, böylece, ellerin avuçlarımın içinde bana anlat. İstersen ağlaya ağlaya anlat... Yahut dur, niçin anlatacaksın? Sen söylemeden de ben bilmiyor muyum sanki? Ben seni böyle de anlamıyor muyum? Hem belki daha iyi anlıyorum. Hiçbir şey söyleme, söyleyeceklerini baştan aşağı biliyorum. Seninki de bütün diğerleri gibi değil mi? Bütün diğer hikâyeler gibi... Hiç farkı yok... Ve işte bunun için güzel, bunun için büyük... Kendisine benzeyen binlerce hikâyeden hiç farkı olmadığı için büyük... Zaten bu hikâyeler, bu birbirine çok benzeyen hikâyeler en asil olanlarıdır.”

Başını göğsüme yatırmıştı. İki eli minimini bir yumak gibi avucumun içinde duruyordu. Ve ben, öne doğru eğilmiş, yüzüm onun sarı saçlarına karışmış, kulağına yavaş sesle birçok şeyler söylüyordum: Başı ve sonu olmayan ve neye dair olduğunu kendimin de bilmediğim karmakarışık sözler. O, ara sıra başını büsbütün göğsüme bastırıyor, bana doğru sokuluyordu. Ben de avucumun içindeki yumruklarını sıkıyor, elimi saçlarında usulca gezdiriyordum. Ve ikimiz de esrarlı bir musikiye uyuyormuşuz gibi ağır ağır sallanıyorduk...

“Bu oda karanlık” diyordum, “bu oda yalnız bugün değil, her zaman böyle karanlık... Burada kitaplarımla ben yaşarız ve bize aydınlık getirecek kimsemiz yok... Ben burada yalnızlığı bardak bardak içiyorum. Ve ihtiyar kanepelerle konuşmak istediğim zaman, onlar artık bana anlatacak yeni bir şey bulamıyorlar... Sen bu odaya hiç görülmemiş bir şey gibi geldin... Bu sarı duvarlar, bu yıllanmış eşya seni bir daha unutamazlar. Bana her gün senden bahsedeceklerdir. Onlar da benimle beraber seni arayacaklar, buraya her girişimde sorucu gözlerle bakarak “Nerede o?..” diyeceklerdir. Tahmin etmiyorum ki senin bulunduğun yerler buradan daha aydınlık olsun. Buraya gelmek, tekrar başını göğsüme koymak, ellerini böyle yumruk yaparak avucuma vermek istediğin anlar olacaktır. O zaman hiç düşünmeden gel; beni kitaplarımın temiz arkadaşlığından ayıracağından korkma... Ve bu eve girerken içinden hiçbir tereddüt geçmesin: bu odanın eşiğine bilmem şimdiye kadar senden daha temiz biri ayak bastı mı?”

Sonra elimi yanağında gezdirerek sordum:

“Geleceksin, değil mi?”

“Ya... Geleceğim!” dedi. Başını bana doğru çevirdi. Ağlamaktan kızaran gözleri gülümsüyordu. Onu tekrar göğsüme bastım.

“Ben artık gideyim!” dedi. Doğruldu. Yanıma oturdu; üstünü başını düzeltmeye başladı, ara sıra yüzüme bakıp tekrar gülümsüyordu.

Hazırlanıp ayağa kalktı, sordum:

“Niçin bu kadar erken?”

Çok hafif bir sesle cevap verdi:

“Caddeler büsbütün tenhalaşmadan...”

Sustum. Gözleri mahzunlaşmış, dudaklarındaki gülümseme silinivermişti. Kadife yakalı siyah mantosunu giydirdim. Başını hafifçe sağa bükerek:

“Allahaısmarladık...” dedi ve ellerini uzattı. Onları alarak dudaklarıma götürdüm. İçimde müthiş bir ağlamak ihtiyacı vardı, kendimi tuttum.

Ellerini çekti ve ayaklarını sürüyerek ağır ağır kapıya kadar gitti. Orada bir an durdu. Arkasına dönerek yüzüme baktı. Ve birdenbire bana doğru koştu. Kollarını boynuma attı; yüzümü tekrar tekrar ve kısa aralıklarla delice öpmeye başladı. Dudakları ateş gibiydi ve vücudu titriyordu. Kendimi toplayıp onu tutmaya vakit kalmadan sıyrıldı, gözyaşlarını silmeye çalışarak kapıya koştu. Bir saniye sonra merdivenlerde kayboldu.

Bulunduğum yerden kımıldayamıyordum. Tahta merdivenleri koşarak inen ayak sesleri çabucak uzaklaştılar, işitilmez oldular. Ben daha uzun müddet, belki yarım saat, belki daha fazla, aynı vaziyette kaldım ve dinledim. Sonra uyanıyormuş gibi silkindim. Kanepeye gidip oturarak masanın üstünden bir kitap aldım.$kitap$, 1585) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 6, $kitap$Bir Gemici Hikâyesi$kitap$, $kitap$Şapdenizi'nde* dolaşan gemilerin ateşçilerine kazanların önü güverteden daha serin gelir.

İşte bunun için başaltındaki kamaradan çıkarak ocak vardiyasına giden genç bir ateşçi, gözlerini kapayıp öne doğru eğilerek koşuyor, gemiyi yalayıp duran sıcak rüzgârdan kaçmak istiyordu. Fakat fırtınanın önündeki gemi cezbeli*7 bir derviş gibi kendini dört tarafa çarpıyor ve makine dairesine doğru koşmaya çalışan genç ateşçi düşmemek için bazen küpeşteye, bazen kaptan kamarasının açık duran kapısına sarılıyordu. Biraz sonra ufak kapıya yetişti. Daracık demir merdivenleri koşarak indi.

Bu genç ateşçi daha on dokuz yaşındaydı. Tercümeiha- 114 gayet kısadır: Babası yüzbaşıydı. Tekaüt* olunca oğlunu okutamadı. Zaten çocuğun dilindeki kekemelik, okumasına engeldi. Onun için mektebi dördüncü sınıfta bıraktı. On dört yaşından on sekiz yaşına kadar yalnız boş gezdi. Babasının evinde yiyip içerek ve sokakta kavga ederek geçen bu günler, babası kalp sektesinden ölünceye kadar devam etti. Oğlunun haylazlıklarının, oldukça güngörmüş olan babanın ölümünde fazlaca tesiri olduğu da söylenebilir. Yalnız bu ölümden sonra sert bir “ekmek kazanmak” devresi başladı. Babasından kalan maaş, anasıyla küçük kız kardeşine bile yetmiyordu. İhtimal, deniz kenarı bir şehirde olmaları, gemilere girmesine sebep oldu. Bunda katiyen bir tercih falan yoktu. Aynı ihtimalle şoför ve bakkal çırağı da olabilirdi. Fakat şimdi bir senelik deniz hayatı onu başka şey olmak istemekten vazgeçirmişti. Eski serseriliği de kalmamıştı. Uzun seyahatlerin ve karanlık bir istikbalin verdiği tabii bir filozofluk, haddinden fazla çalışmanın verdiği lakayt bir dürüstlük ve ahlaklılık, onun hayatını idare ediyordu. Düşündüğü için değil, vakti olmadığı için fenalık yapmıyordu.

Dili onu biraz da münzevi yapmıştı, insanlara pek güç meram anlatıyordu; yarım saat uğraşarak bir kelime çıkarabiliyor, etrafındakileri güldürmese bile sıkıyor, daha fazla da kendisi sıkılıyordu. Deniz ona oldukça mükemmel bir arkadaştı. Başaltındaki kirli yatağında, geminin burnuna çarpan dalgaların uğultusunu dinler, onları uykusunda bile duyardı. Zaten sıkmadan uzun uzun anlatmasını bilen yegâne geveze, denizdir. Ömürlerinin dörtte üçünü denizde geçiren ihtiyarların arasında bile, suların sesini sıkıcı, yeknesak bulan, bu sesten bıkan birine tesadüf edilmemiştir.

Diğer bütün tayfalar gibi kaçakçılık yapar, Rusya'ya ruble, Mısır'a esrar götürerek kazandığı paraların birazını anasına gönderir, üst tarafını İskenderiye'de Habeş, İstanbul'da Rum, Sivastopol'da Rus kadınlarına yedirirdi. İçki içmediği ve geveze olmadığı için, kadınların ona hususi bir teveccühleri vardı. İri vücudu, kuvvetli kolları, siyah, güzel yüzü arkadaşlarını da kendisine bağlamıştı. Ve hiçbirisi okumak yazmak bilmeyen bu adamların arasında, dört senelik tahsil ve yatağının başucundaki birkaç kitap, ona başka bir mevki veriyordu.

Bu gemiye gireli daha bir ay olmamıştı. Hangi şeytan onu bu Allah belasını veresice tekneye sokmuştu yarabbi? Gemi değil, bir cehennemdi bu... Altmış sene evvel İtalya'da yapılmış, kocaman, dört direkli, yelkenli ve tek kazanlı bir vapurdu. Bir Ermeniden daha çok tebaa değiştirmiş, Yunan veliahdına yatlık, Danimarka hükümetine mektep gemiliği, bir Rus tüccarına posta vapurluğu yapmıştı. Ve şimdiki sahibi İstanbullu bir Yahudi, bu hurdayı Aden ile İstanbul arasında şilep olarak işletiyordu.

Yelkenler artık kullanılmaz bir haldeydi, direklerden bile korkulurdu. Ve tek kazan, bu timsah ölüsüne benzeyen yıgıntıyı yürütebilmek için, patlayacak derecelere geliyordu. Yalnız bu kadar da değildi: İş ağır, yemekler fena, kaptan sarhoş ve edepsizdi. Sabahtan akşama kadar içer ve söverdi. İsmi Fıçı Kaptan'dı. Bu isim kendisine şöyle verilmiş:

Bu adam vaktiyle gene böyle hem buharlı, hem yelkenli bir gemide süvariyken, kamarasında fitilli bir barut fıçısı dururmuş. Tayfanın yarı aylıklarını iç ettiği yahut başka bir münasebetsizlik yaptığı zaman, millet ayaklanır, herifi denize atmak isterlermiş. O zaman kaptan, dudağından hiç düşmeyen cıgara ile fıçıya yaklaşır, “Eğer yanıma sokulursanız, hep beraber uçarız!” der, tabii tayfa da sokulamaz, dağılırmış. Sonra açıkgöz bir miço, geceleyin herifi gözetleyerek, fıçının arka tarafındaki musluktan bardak bardak şarap doldurup içtiğini görmüş ve iş meydana çıkmış. Kendisine o zamandan beri Fıçı Kaptan diyorlarmış... Mal sahiplerine yaranacağım diye, bütün tayfanın canını çıkarıyordu. Elinden gelse yemek bile vermeyerek kumanyayı olduğu gibi geri getirecekti. Zaten verdiği yemek de sade suya bakladan ibaretti. Öğle ve akşam bakla.

İşte bizim on dokuz yaşındaki genç ateşçimizin sıcak rüzgârdan boğulmamak için eğilerek koştuğu ve bu sırada düşmemek için küpeşteye ve ambar kapağındaki kahve çuvallarına sarıldığı gün, bu sade suya bakla bütün tayfanın canına tak demişti ve herkes ilk iskelede vapuru bırakıp kaçmayı düşünüyordu.

Genç ateşçi, söylediğimiz gibi, demir merdivenleri koşarak indi. İşine başladı. Vardiyayı kendisine teslim eden arkadaşı dev gibi bir adamdı, yumrukları hemen hemen bir çocuk kafasından büyüktü. Yeni gelene sordu:

“Ne yediniz?”

“Bakla!”

İri adam müthiş bir küfür savurdu. Vapura girdi gireli bir kere bile karnı doymamıştı. Söylenerek ve tehditler savurarak yukarı çıktı.

Genç ateşçi süngüyü alarak ocağı karıştırmaya başladı. Kapak açılır açılmaz insanın yüzüne rüzgâra benzeyen bir ateş çarpıyor, deri kavrulur gibi oluyordu. Ocağın içi hayret edilecek kadar beyazdı. İnsan bunu adeta eritilmiş bir maden zannedecekti. Ve bir tenceredeki kaynar su gibi fıkırdıyor, aynen onun gibi buhara benzeyen beyaz dumanlar saçıyordu.

Genç ateşçi beş dakikada bir sırsıklam olan beyaz gömleğini çıkarıyor, sıkıyor, vücudunu kuruluyor, tekrar sıkıyor ve sonra giyiyordu. Islak saçları kıvrılmış ve kordon kordon terli alnına düşmüştü. Kabarık ve kırmızı pazılarından birbiri arkasına beyaz damlalar yuvarlanıyordu. Ateşin keskin keskin parlattığı, cilalandırdığı bu ıslak vücut insanda diz çökmek ve gözleri kapamak isteğini uyandırıyordu.

Genç ateşçi ara sıra süngüsüne dayanıyor, bir an için kapadığı siyah kapağa gözlerini dikerek düşünüyordu:

Üç dört sene sonra ne yapacaktı? Bu öyle bir işti ki, en sağlam adamı birkaç senede tamamlardı. Ondan sonra makine yağcılığına, vinççiliğe, hatta hamallığa geçmek, yarı sakat ve çürük bir vücudu birkaç gün daha yaşatabilmek için uğraşmak icap edecekti. Ve daha sonra? Allah bilir...

Alt dudağının sol tarafını dişlerinin arasına alarak başıyla kısa bir hareket yaptı. Bir şey düşünmek istemediği zaman böyle yapardı. Ve bu sefer bunları düşünmek istemiyordu. Sonra düşünmek istemediği için birdenbire kendi kendine kızdı. Gerçi bu ona bir yaranın üstünde parmakla oynuyormuş gibi bir ıstırap veriyordu, fakat mademki elinde olan bir tek imkân buydu; kendisinden her şeyi almışlar, bir bunu alamamışlardı, artık bundan da istifade edemezse ayıptı.

Peki, kendisinden her şeyi niçin almışlardı? Birçok yerlerde birçok adamların konuşmalarına kulak vermiş, onlardan daha az akıllı olmadığına kanaat getirmişti. Kuvveti de yerindeydi; şu halde sırf bir tesadüf onu böyle, ötekileri öyle yapmıştı ha? O zaman birdenbire farkına vardı ki, kendisini ve arkadaşlarını, hatta bütün kendisine benzeyenleri bir hareketten, bir kabarıştan men eden, bu “tesadüfe inanma” dır. Çünkü öyle anlar olur ki, insan, çok cüretli denebilecek şeylere bile kalkar, hiç akranı olmayanlara bile hücum eder, fakat hücum edeceği şeyin yalnız bir fikir, görünmez bir kuvvet, bir “tesadüf” olması, onu yerinde oturmaya mecbur eder... Halbuki, mademki eninde sonunda hep birdi ve hiçbir zaman şimdi olduklarından daha fena olmaları mümkün değildi, niçin “tesadüf'e de hücum etmekten çekinmeliydi?

Evet, hep tesadüf... Onun sırtına giyeceği yoktu ve mal sahibi seksen kat üst üste giyebilirdi. Bu tesadüftü... Fakat, eğer mal sahibi bunlara ayda yirmişer lira fazla verse, -bunu yapmak onu hiç de sarsmazdı— o zaman bunların da birer kat, ikişer kat elbiseleri, çamaşırları olur ve “tesadüf” böyle olmazdı...

Tesadüfün bu kadar kolay değişebileceği hiç de aklına gelmemişti.

Birdenbire karnında bir gurultu başladı. Biraz evvel yediği yemek boğazına kadar çıktı ve orayı ateş gibi yakarak tekrar geri döndü. Ne berbat yağdı bu be!..

Ve genç ateşçinin başı dönmeye başladı. Hem kazan başına vuruyor, hem de midesi bulantı yapıyordu.

Biraz evvel buraya doğru koşarken kaptanın açık kapısından dışarı vuran et kokusu burnuna geldi. Ve dimağı bir anda şu konuşmayı yaptı:

“O neden et yiyor, o sarhoş?”

“Çünkü o, kaptan!”

“Fakat o, bir öküzden daha budaladir!”

“Fakat o, senden çok okumuştur!”

“Beni de okutsalar ben de okurdum...”

“Ne yapalım, senin baban çabuk öldü, senin diline baktırılmadı ve sen okuyamadın... Tesadüfün cilvesi bul..”

Genç ateşçi birdenbire küreği ve süngüyü fırlattı, demir merdivenlerden yukarı tırmanmaya başladı.

Başaltı kamarasında uyuklayan, türkü söyleyen tayfalar, vardiyasını bırakıp gelen ateşçiyi görünce bir kaza falan oldu sanarak korktular; fakat o bağırdı:

“Hadi be, ne duruyorsunuz, kaptana gidip et isteyecegiz. Vermezse zorla alacağız... Kuru baklayla ateş yakamayız biz!..”

O zamana kadar böyle bir şey yapmayı hiçbirisi aklına bile getirmemişti. Fakat sanki her zaman ve her vapurda yaptıkları bir şeymiş gibi bu sözler onlara gayet tabii geldi. Cıgaralarını atıp ökçeleriyle söndürerek arkasından yürüdüler. İriyarı ateşçi hâlâ homurdanıyordu. Birtakımı da ellerine silah falan almışlardı. Lostromo ile ahçının, kaptanın adamı olduğunu düşünerek ihtiyatlı hareket ediyorlardı.

Gemi müthiş sallanıyordu; o yakıcı rüzgâr tayfanın derilerini pul pul ediyordu. Mamafih, iş korktukları kadar uzun ve güç olmadı. Kaptan zaten telaşla odasından fırlamış, bunlara doğru geliyordu. Aşağıda kimse olmadığı için, istim düşmüş, vapur yavaşlamış ve gittikçe dönmeye, fırtınaya yanını vermeye başlamıştı. Vaziyet tehlikeliydi. Kaptan ahçıya kilerdeki yarım koyunun derhal bunlara verilmesini söyledi. Tabanca elinde, kaptanı müdafaaya hazırlanan lostromo, onu söylenerek cebine koydu; fakat isyan eden tayfanın lombar direğine çekildiği eski günleri düşünerek içini çekti.

Yarım koyun bir işe yaramadı: Acele ile yaptıkları pirzolayı sıcaktan yiyemediler ve denize attılar.

Ve kaptan, genç ateşçiyi hemen Port Said'de, diğerlerini İstanbul'da vapurdan attı.

Fakat bunlar, “Kuru baklayla ateş yakamayız!” demesini ve kaptanın yarım koyununu almasını 6grenmistiler...$kitap$, 902) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 7, $kitap$Bir Orman Hikâyesi$kitap$, $kitap$“Orman bizim her şeyimizdir delikanlı, anamız, babamız, evimiz...” diye, yanımda oturan ihtiyar anlatmaya başladı. Alacakaranlık gittikçe artıyordu. Güneş, aşağılarda uzanan ovadan tamamen çekilmişti. Yalnız arkamızdaki büyük ormanda, ağaçların üstüne atılmış kırmızı bir çuha gibi rüzgârla hafif hafif kıpırdıyordu. Biraz sonra büsbütün kayboldu. Ve o anda her şey değişiverdi. Şimdiye kadar yaşayan, kımıldayan, ses çıkaran ova artık ölüydü ve beyaz, ince bir sisle örtülmeye başlamıştı. Buna karşılık orman canlanıyordu. Sabahtan beri ancak mırıltıları duyulabilen ağaçlar konuşuyorlar, bağırıyorlar, sallanıyor ve ellerini birbirine uzatıyorlardı. Yalnız ağaçlar değil, yerdeki otlar, kuru yapraklar, çalılar, ağaçların gövdesine sarılan sarmaşık soyundan nebatlar, hatta kahverengi mantarlarla koyu yeşil yosunlar bile canlanmıştı. Gürültülü bir kımıldama, bir ses kargaşalığı ormanın kenarlarından dışarı dökülüyordu. Arkamızda büyük bir şehir gerinerek uyanıyor zannediyordum. Birden bir işaret almışlar gibi bu ahenge hayvanlar da karışıverdiler. Kuş haykırışları, ulumalar, acele koşan ayakların altında kırılan dalların sesi birbirini kovalıyordu. Ara sıra ovaya kadar uzanarak oradaki mutlak sessizliği bile yırtan acı ve keskin bir feryat, arkasından bir boğuşma gürültüsü ve uzun hırıltılar, bu karanlıkla beraber canlanan şehre korkunç bir mahiyet veriyordu.

Biraz ileride ön ayağıyla hırçın hırçın eşelenen atım kişnedi ve başını bana doğru çevirerek inler gibi sesler çıkardı. Sonra tekrar otlamaya başladı.

Yanımdaki ihtiyar, dirseklerini dizlerine dayamış oturuyor ve cıgara içiyordu. Buruşuk dudaklarının bir kenarından aşağı doğru sallanan bu küçük ateş, sakallarına tuhaf bir kırmızılık veriyordu. Sıkarak ufalttığı gözlerini ayaklarının ucuna yahut yüzüme dikerek kırpıştırıyordu.

“Her şeyimiz, delikanlı, varımız yoğumuz ormandır bizim...” diye devam etti. “Ormanı evimizden iyi tanırız, her ağaç bizim kahrımızı anamızdan çok çekmiştir. Köyümüz bir ormanın ortasındaydı, etrafını ağaçlar bir duvar gibi sarmıştı. Biz onun dışında da dünya olduğunu bilmezdik bile. Çocukken değneklerden yaptığımız kağnılara kuru yaprak doldurur, arabacılık oynardık. Daha sonraları babalarımıza yardım etmeye özenir, kaybolan deve torumlarını"9 aramak için en sık yerlere dalardık. Orada kaybolmamız mümkün değildi. Hiç bilmediğimiz yerlerde bile sıkıntı çekmeden yolumuzu bulurduk. Kırık dallar, devrilmiş kütükler bize yol gösterirdi. Hem insan kendi evinde kaybolur mu? Büyüdükçe ormanın, bizim için daha başka şeyler olduğunu da anladık: Sırtımızı o giydiriyor, karnımızı o doyuruyor, evimizin kerestesini o veriyordu. Ormansız yaşamak!.. Bunu aklımıza getirmiyorduk bile...”

İhtiyar, kolumu tuttu. Elleri titriyordu. Kendisine bir şey olmuş gibiydi. Küçük, dermansız gözleri yaş doluydu. Buruşuk yüzünde birçok çizgiler daha belirmişti. Bir şey söylemek istiyor, fakat tıkanır gibi oluyordu. Yüzünden, ağzının kenarlarından, gözlerinden, hatta vücudunun her sarsıntısından dökülen bir acı beni sarıyor, kucaklıyordu. Nihayet, boğazını tıkayan bir şey varmış da onu fırlatmaya muvaffak olmuş gibi birdenbire ve bir haykırışa benzeyen bir sesle:

“Delikanlı, bizim elimizden ormanımızı aldılar, bizi ormansız bıraktılar... Bizi bir tek ağaçsız biraktilar!..” diye bağırdı.

Sonra elini başına götürdü. Kasketini geri iterek seyrek beyaz saçlarını yakaladı. Böylece bir müddet kaldı. Ben onun içerisindeki vukuatı takip ediyor ve kurulması biten bir duvar saatinin rakkası gibi nasıl yavaş yavaş sükünete geldiğini görüyordum.

Dudaklarını yakmaya başlayan cıgarayı attı. Sakalından külleri silkti ve yüzüme bakmadan, oldukça sakin bir sesle, şöyle anlattı:

“Babalarımız dedelerimizden, biz de babalarımızdan ne gördükse onu yapıyor, tıpkı onlar gibi yaşıyorduk. Bundan memnunduk. Zaten yeryüzünde başka bir şeyin de olabileceğini bilmiyorduk ki memnun olmayalım. Bütün vazifemiz, bize verilen emanetleri oğullarımıza vermek, onlara da böyle yapmalarını söylemek zannediyorduk. Dışarıdan gelecek bir elin bunların hepsini altüst edeceğini düşünmüyorduk bile...

“Ve bir gün hükümetin bir şirkete ormanın öbür başında işlemek müsaadesi verdiğini duyunca, ihtimal bunun ne demek olduğunu pek bilmediğimizden, hiç aldırış etmedik...

“Fakat çok geçmeden ormanın öbür ucunda birbiri arkasına devrilen ağaçları, gittikçe büyüyen meydanları görünce nasıl bir tehlikenin yanaştığını fark eder gibi olduk; bu tehlikeyi gücümüzün yettiği kadar kendimizden uzak tutmaya çabaladık. Fakat ormana düşen bu yara, yavaş yavaş yayıldı, kötüleşti. En eski, en büyük ağaçlar, önünde bilmeden ürperdiğimiz, ceddimizmiş gibi çekindiğimiz ihtiyar gövdeler birbiri arkasına devriliyor, çıplak meydanlar gün günden artıyordu. Çocukluğumuzda güçbela aralarından geçebildiğimiz, güneşin bile giremediği kuytu, sıkı yerlerde şimdi kel birer meydan vardı. Üzerlerinde yalnız ezilmiş otlar, ufak yongalar görülen bir meydan... Sonra bu yara, işleyerek, büyüyerek bizim köyün baltalıklarına kadar dayandı. Biz buraya yabancı bir baltanın girmemesi için hep birden karşı koyduk. Ne para, ne tehdit bizden ağaçlarımızı alamayacaktı. Fakat şirket öyle dalavereler, dolaplar çevirdi ki, nihayet odunumuzu satamaz olduk. Kerestemiz elimizde kaldı, yok pahasına gene şirkete verdik. Hatta işsizlikten bazı gençler şirkete baltacı girecek oldular, hepimiz olmaz dedik. Fakat nihayet ormanımızı parça parça elimizden almalarına razı geldik.

“Delikanlı, biz köylü adamlarız. Aklımız çok ilerisine ermez. Şirket bize, bu ormanları son sistem işleteceğim, dedi. Ormancılığın usulü budur, dedi. Siz beceremiyorsunuz, dedi. Belki doğru söylüyordu. Fakat bu işteki geriliğimizden istifade ederek bizi eli böğründe bırakmak revayı hak mıydı?! O bizim cahilliğimizi, zavallılığımızı kesesini doldurmak için bahane yaptı. Kendisiyle at yarıştıramayacağımızı biliyordu. Hiç insaf etmeden hepimizin canına okudu.

“Artık çocukluğumuzun, delikanlılığımızın geçtiği yerlerde yüreğimiz sızlamadan dolaşamıyorduk. Gençliğimde kız kaçırdığım zaman arkasına sığınıp dört kişiyle dövüştüğüm bir ağaç vardı. Gövdesinde o zamandan kalma kurşun yaraları dururdu. Onu devirirlerken uzakta durup baktım. Bir bacağımı, bir kolumu kesiyorlarmış gibi oluyordum. Ne gelir elden delikanlı? Gözümün yaşını silip ayaklarımı kuru otlarda sürüyerek uzaklaştım.

“Her şey, her şey bitmişti artık... Hiçbirimizin yüzünde gülmek takati kalmamıştı... Köy bile artık eski köy değildi. Biz ihtiyarlar, onu tanımakta güçlük çekiyorduk. Etrafını ağaçtan duvarların çevirdiği, dünyadan uzak köy değildi bu... Şimdi kasaba yolunun kenarında, bir kulübede, yabancı biri şirketin amelesine yiyecek ve içecek satıyordu. Bunlar da köy sokaklarında yıkılarak dolaşıyorlardı.

“Fakat beş altı yüz ağaçlık bir parça, bir koru vardı ki, bütün köy, ölse burasını satmamaya, kaptırmamaya karar verdi. Artık bununla geçinmeye çalışacaktık. Çocuklar, babalarının anlattığı eski, büyük ve esrarlı ormanı burada bulmaya çalışacaklardı. Bu, köye eski günlerinin bir yadigârıydı. Hiçbirimiz, ama hiçbirimiz buraya el sürdürmek istemiyorduk. Şirket de, galiba ileri gitmekten korktuğu, bizi darıltmayı da menfaatine uygun bulmadığı için, burayı elde etmeye pek hevesli görünmüyordu. Fakat bunun uzun sürmeyeceğinden korkuyorduk. Nitekim öyle oldu, onların ağaçlarına son günlerde kurt düştüğünü, büyük ziyanlar verdiğini duymuştuk. Şirket, bunun altından kalkmak isteyecekti. Bir sabah, bizim koruya baltacıların girdiği haberi köyü dolaştı. Herkes evinden çıkıyor, gene giriyor, komşuya koşuyor, sokaklarda şaşkın, acele gidip geliyordu. Fakat bu şaşkınlık çok az sürdü. Herkesi bir ağırlık, ümitsiz kararlar verdikleri zaman insanlara gelen bir ağırlık kaplayıverdi. Hepimiz, bulunduğu siperde son kurşunu atacağını, sonra orada muhakkak öleceğini bilen bir nefer gibi sakindik. Tıpkı o nefer gibi, dudaklarımızın kenarında acı bir istihza vardı. Sansarın ağzındaki bir pilicin yahut kesilmek üzere olan bir koyunun son çırpınışlarıydı bunlar, delikanlı... Onlar da bunun faydası olmadığını belki çok iyi bilirler ama...”

İhtiyar biraz durdu. Sert bir rüzgâr çıkmıştı. Ormanın bütün dalları, bütün yaprakları ötüyor, haykırıyordu. Bu sesler fırtınalı bir denizin gürültüsüne benziyordu; ağaçlar büyük dalgalar gibi iniyor ve çıkıyorlardı. Ormanın üzerimize devrileceğini zannediyordum. Zaman zaman yükselip alçalan, mütemadiyen makamını değiştiren bu muazzam uğultu, ihtiyarın kelimelerini büyütüyor, kıvırıyor ve kendisiyle karıştırıyordu. Onun sözlerini, orkestra içindeki bir flütün diğer aletlerin sesinden ayırt edilemeyen sesi gibi karışık duyuyordum. İhtiyar devam etti:

“Ta ne zamanlardan beri sesimizi çıkarmayıp içimize attığımız şeyler, hep birden uyandı; hepsinin acısını birden duyduk. Bu acı, gençleri, ihtiyarları, kadınları ve çocukları hep birden bir kurt sürüsü haline koymaya kâfi geldi. Elimizde baltalar, sopalarla ormana daldık. İşçiler daha yeni başlıyorlardı. Bir tek ağaca el sürerlerse analarını belleyecegimizi söyledik; durdular. Azlıktılar ve böyle bir şey beklemiyorlardı. Derhal eşyalarını toplayarak ormanın kenarına çekildiler. Biz de ağaçların altına, onlara karşı oturduk. İçimizden birini kasabaya, hükümetin bu işlere karışan memuruna yollayıp bekledik. Bu bekleyiş akşama kadar sürdü. Biz akşama kadar ağzımızı açıp konuşmadık. Hükümetin memuru geç vakit, yanında şirketin bir memuruyla beraber geldi. Bizim yanımızdan geçip gittiler, amelenin başındaki adamla konuştular.

“Sonra hükümetin memuru yanındaki iki candarmaya bizi göstererek:

“Sürün bunları ormandan dışarı” dedi.

Şirketin memuru, ameleye:

“İşinize bakın siz!.” dedi.

“O zaman köylü, kadın erkek bütün köylü, hiçbir işaret almadan, hiç kavilleşmeden,> sanki bir elden idare ediliyormuş gibi, o anda yerlerinden fırladılar. Gözleri kapalı, karşılarında duranların hepsine saldırdılar. Odunlar, balta sapları inip kalkmaya başladı. Ormanın akşamla koyulaşan alacakaranlığında gölge gibi cisimlerin birbirinin üstüne atıldığı görülüyordu. Kapalı ağızlarda hapsedilen kısık ve iniltiye benzeyen seslerden başka bir şey duymak mümkün değildi. Çok sürmeden şirketin işçileri teker teker kayboluverdiler. Geri kalanlar da selameti kaçmakta buldular. Fakat hükümetin göbekli memuru ancak köye kadar koşabildi, orada köy odasına saklanarak kapıyı arkadan sürmeledi.

“Biz de artık her şeyin bittiğini, bunu bizim yanımıza birakmayacaklarını pekâlâ biliyorduk; artık yapacak bir şeyimiz yoktu. Biz işimizi bitirmiştik. Şimdi bekleyebilirdik.

“Her şey beklediğimiz gibi oldu:

“Ertesi gün imdat alıp gelen candarmalar, çocuklar ve kocakarılardan başka, kadın erkek bütün köy halkını iplerle bağlayarak kasabaya götürdüler ve memuru kurtardılar.

“Sonra duydum ki, delikanlılarla kadınlar onun bulunduğu odayı sabaha kadar durmadan taşlamışlar. Bir şey yapamamaktan, bir şey yapamayacağını bilmekten doğan bir şaşkınlıkla taşlamışlar. Tıpkı şeytan taşlar gibi... İçlerindeki hırsı böylece söndürmeye çabalamışlar... Zavallılar.”

İhtiyar sustu. Rüzgâr durmuştu. Ormandan hafif sesler geliyordu. Ağaçların üzerinde, uzun ve atlas bir etek dolaşıyormuş gibi fışıltılar vardı. Yapraklar, içerisinde piyano bulunan bir odada bağırıldığı zaman piyano tellerinin çıkardığı hafif, ince uğultuya benzeyen karışık, birbirinden ayrılmaz, acayip mırıltılarla kımıldıyorlardı. Orman dev büyüklüğünde bir çocuk gibi mışıl mışıl uyuyordu ve bu sesler onun nefesleriydi.

İhtiyar yeni bir cıgara yakarak kalktı. Bilmediğim bir tarafa doğru ağır ağır yürüdü. Ben de atıma binerek bu uyuyan ormanın Zifiri karanlığına doğru yavaşça süzüldüm.$kitap$, 1004) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 8, $kitap$Kazlar$kitap$, $kitap$Dudu, elinde mektupla hızlı hızlı öğretmenin evine gitti:

“Şunu okur musunuz?” dedi, “Seyit’ten geliyor!”

Köyde bekârlıktan canı çıkan öğretmen, Dudu'nun çenesinin altından doğru görünen göğsüne yandan bir göz atti. Kadının esmer teninde elbiselerinin hafifçe gölgeledigi bir yol, öğretmeni bir iki kere yutkundurdu. Sonra elini uzatarak:

“Ver bakalım” dedi.

Dudu'nun kocası üç sene evvel düğün yerinde birisini vurmuş, on sene yemişti. Gerçi ölene kurşun atanlar sekiz kişiydi ve rastlayan kurşunun kimin silahından çıktığı belli değildi, fakat Seyit’le arkadaşı Durmuştan gayrisi kazadaki müstantiğe” para yedirip men-i muhakeme” kararı almışlardı. Vilayet ağır cezası da bu ikisine onar seneyi dayamıştı. Öğretmen mektubu okudu:

Evvela selam edip karısının hatırı şerifini sual ettikten sonra, kendisinin pek o kadar iyi olmadığından, koğuştaki yerinin pisliğinden ve bitten şikâyet ediyor, Dudu gelirken bir iki kaz getirirse başgardiyanla müdüre vererek yerini degiştirteceğini, koğuşun baş taraflarında, biti az, temizce bir yere geçeceğini söylüyordu.

Dudu mektubu öğretmenin elinden çekip aldı. Koynuna iyice yerleştirdi. Bu esnada öğretmen Dudu'nun göğsündeki gölgeli yolu biraz daha aşağılara kadar takip etmek imkânını buldu.

Dudu okulun kenarındaki gübrelikte yuvarlanan oğlu Hüsnü'yü elinden tutarak düşünceli düşünceli evine döndü; ne yapacağını bilmiyordu.

Topu topu bir kazı vardı; onun da yumurtalarını bakkal İlyas Efendi'ye bağlamıştı. Kaz her gün yumurtlarsa, geçenlerde Hüsnü'ye içlik yapmak için aldığı bezin parasını bir ayda ödeyecekti. Şimdi kazı şehre iletirse İlyas Efendi evinde yorgan döşek koymaz, alır götürürdü.

Hem sonra bir kaz... Halbuki Seyit iki tane istiyordu...

Eltisinin evine gitti; bu, Seyit'in ağasının karısıydı. Kocasını daha on beş gün kadar evvel maktulün akrabaları avda vurmuşlardı. Dudu Seyit'e götürmek için bir kaz isteyince yeni dul bağırdı:

“Git şuradan, git! O Seyit olacak gidinin yüzünden kocamı elimden aldılar. Damlarda sürünsün de çıkamasın inşallah...” Ve ağlamaya başladı.

Dudu kapıdan döndü ve korkusundan başka akrabalarına gidemedi... Gece gözünü kapayamadı. Evde dört yaşındaki oğlundan başka kimsesi yoktu. Bu gece korkuyordu. Seyit'in düşmanları kocasına yardım etmemesi için onu mütemadiyen tehdit ediyorlardı. Seyit'in ağasını bile, kardeşine ara sıra yardım ettiği için vurmuşlardı. Köyde kime gitse kovulacaktı.

Halbuki Seyit iki tane kaz istiyordu. Hem de kendisi için değil.

Yavaşça yataktan kalktı, avluya indi. Kümesten kazı yakalayarak ayaklarını bağladı. Kaz bağırmaya başladı. Komşu bahçedeki çitin arkasından başka kazlar cevap verdiler.

Dudu biraz düşündü. Sonra çitin bozuk yerine doğru yürüdü. Öteki bahçeye geçti. Birbirlerini itip kakalayarak köşeye sinmeye çalışan kazlardan bir tanesini yakaladı.

Köpek, tanıdığı için sesini çıkarmıyordu.

Dudu, Hüsnü'yü sırtına bağladı. Kazları ayaklarından tutarak bir eline aldı. Öteki eline de bir torba bulgur yüklendi.

Hüsnü'nün eline de ufak bir çömlekle pekmez verdi. Ara sıra ayağı taşa çarpınca pekmezler arkasına dökülüyordu.

Gecenin serinliğinde şehre doğru yürümeye başladı.

Şehirle köyün arası yayan dokuz saatti.

* * *

Seyit aşağı yukarı üç aydan beri hastaydı, hapishane doktoru hastanede yatmasına lüzum gösteriyor, birkaç gün yatıyor, daha ağır bir hasta gelince taburcu ediliyordu.

En nihayet hiç kabul etmeyiverdiler:

Tedavisi kabil olmayacak kadar ilerlemiş olan veremleri hastaneler kabul etmiyorlardı. Nizamnameleri böyleydi.

Böyle hastaların cezalarının tecili ve tahliyeleri icap ederdi. Fakat Seyit, hastalığının ne olduğunu bilmiyordu.

Hapishanelerin bu gibi dalaverelerini bilen açıkgöz ve pişkin mahpusların da onunla meşgul oldukları yoktu. Çünkü çok fakirdi.

Evrakı ve raporları müddeiumumilik”” kaleminde duruyor, takip eden olmadığı için sıra bekliyordu.

Koğuşun en fena tarafında, aptesliğin yanında yatıyordu. Hem de yarı aç.

Hasta olduğu için çalışamıyor, kimseye hizmet edemiyor, su falan taşıyamıyor ve bir tayınla"6 kalıyordu.

Bu bir tayını da üç günde yiyor, kalan ikisini satarak katık yapmak istiyordu.

Ve bütün gün, hiç kalkmadan yatardı.

Biraz ilerideki pencereden bir avuç kadar gökyüzü görünürdü: Masmavi...

Gözlerini oraya diker, hiç konuşmadan beklerdi.

Köye mektup yazdırdıktan sonra uzun müddet yollayamadı. Çift sürme zamanıdır, işler yarım kalır diye tereddüt ediyordu.

Daha fazla bekleyemeyeceğini anlayınca, iki bükülü mektubu kuşağının arasından aldı. Görüşme gününde nizamiye kapısına giden bir mahpusa:

“Şunu bizim gelip giden köylülerden birine ver!” dedi.

Ve daha sabırsızlıkla beklemeye başladı.

Mektubu götürecek olan köylünün bir sürü mahkemeleri vardı, on gün kadar şehirde kaldı ve Seyit hep bekledi.

Gözleri, avuç içi kadar mavi göğe dikilmiş, yattı. Yalnız akşamüzerleri, yattığı yerde biraz kuru tayınla biraz pekmez yiyor, sonra uyumaya çalışıyordu.

Dudu gelirse nasıl kalkıp kapıya gideceğini düşünüyor, “sürüne sürüne bile olsa gene giderim!” diyordu.

Evlendikten bir ay sonra askere gitmiş, tezkere aldıktan yirmi gün sonra hapsedilmişti. Ve Dudu'ya hiç doymamış gibiydi. O da nedense hâlâ gelmiyordu.

Artık bekleyemeyecekti galiba.

* * *

Dudu hapishaneye geldi. Kapının önü tenhaydı. Sokulduğu zaman candarma itti ve “geri git!” diye bağırdı.

Kapıda duran gardiyan, kazları ve torbayı görünce onu çağırmak için elini kaldırdı. Fakat tam bu sırada birkaç hapis bir sedye çıkardıkları için o tarafa gitti.

Hapishane kâtibi:

“Musallaya götürün, ben kaydına işaret veririm!” diye bağırarak odasına giriyordu.

Başgardiyan da elindeki bir kâğıdı gardiyanlara ve bazı mahkümlara imzalatıyordu. Bu, ölünün bir yorganı, bir bakır kabı ve bir çift eski kundurası kaldığına dair müzekkereydi.”7

Sedye kapıdan çıkarken gardiyan biraz ötede duran Dudu'ya sordu:

“Kimi istedin?”

“Opruklu Seyit’i.”

Gardiyan yüzünü buruşturdu. Eliyle, kapıdan biraz evvel çıkan ve bir gardiyanla hafif cezalı iki mahküm tarafından musalla camiine götürülen sedyeyi göstermek üzereyken, gözleri tekrar kazlara ve torbaya ilişti.

Elini uzattı:

“İçerde ama, bugün görüşme günü değil. Ver onları da sen haftaya gel!”

Torbayı, kazları, pekmez çömleğini aldı, duvarın kenarına koydu, hâlâ daha kapının dibinde oturan Dudu’ya:

“Haftaya gel, dedik ya... Biz bunları kendisine veririz. Hadi bakalım, bekleme!..” diye bağırdı.

Dudu şehirde bir hafta kalabilir mi hiç?

Hüsnü'yü kolundan tutup çekerek yürümeye başladı. Çocuk dönüp dönüp arkaya bakıyor:

“Hani ya babam?.. Nerde ya babam?..” diye vızıldanıyordu.

Dudu çocuğu hızla bir çekti:

“Ne diye bağırırsın?” dedi, “göstermediler işte!”

Sonra biraz yumuşadı:

“Harmanda geldiğimizde görürüzl..”

Köye döndüler.

* * *

Köye gelir gelmez Dudu'yu candarmalar yakaladı. Kaz çaldığı için kasabada muhakeme edildi ve üç aya mahküm oldu. Yalnız, cezasını kaza hapishanesinde yattığı için, harman zamanına kadar, Seyit'in ölümünden haberi olmadı.$kitap$, 600) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 9, $kitap$Bir Firar$kitap$, $kitap$İki candarma İdris” aralarına almış götürüyorlardı.

İdris ayaklarına basamayacak haldeydi. Candarmalar çok dövmüşlerdi, fakat seke seke yürümeye çalışıyordu.

Bayram namazında İmamköy Camii'ni bastığını ve orada namaz kılanları soyduğunu en nihayet itiraf etmişti.

Halbuki böyle bir şeyden haberi bile yoktu...

Ne çare?.. Dayak bu... Her şeyi söyletir.

En aşağı yedi sene yiyecekti.

Seke seke yürüyor, ara sıra ayağı bir taşa takılıp sendeledikçe candarmaların birisi koluna yapışıyordu.

Biraz yürüdükten sonra kendisine bir de cıgara verdiler...

Bunlar da aslında fena adamlar değildi... Fakat ne yapsınlar, vazife... Takibe çıkarken, “Faili bulmadan gelirseniz gözüme görünmeyinl” diye yüzbaşı sıkı sıkı emirler vermişti. Köyü soyan çoktan kirişi kırmış olacağı için, ne yapıp yapıp fail bulmak lazımdı.

İdris de zaten kaç senedir buralarda serseri serseri dolaşıyor, binbir türlü dalaverelere girip çıkıyordu.

Birkaç kere de cıgara kâğıdı ve çakmaktaşı satarken yakalanmıştı.

Asıl mühimi, köylü kendisinden şikâyetçiydi. İlk zamanlarda rahmetli babasının -babası köyün imamıydı— hatırını sayanlar bile onun bu hallerini görünce kaybolmasını istemeye başladılar.

İdris köyde kaldıkça candarmanın ayağı kesilmeyecekti.

Bunun için candarmalar İdris'i yakalayınca, muhtarla köy bakkalı, İdris'i vakadan bir gün evvel İmamköy tarafına giderken gördüklerini söylediler...

Bu kadarı yeterdi. Üst tarafını candarmalar söylettiler...

İdris İmamköy Camii'ni bayram namazında nasıl soydugunu anlattı...

Şimdi İmamköyü'ne gidiyorlardı.

İdris düşünüyordu; adamakıllı dalmıştı.

Bu dakikada aklında, ne yediği dayak ne de yiyeceği yedi sene vardı. Onun zihnini büsbütün başka bir şey, başka bir düşünce dolduruyordu.

Bu düşünce ona dayaktan ve hapisten daha acı geliyordu.

Fazla işlemeye alışmamış olan kafası bir çare arıyor, bulamıyor, sıkıntısını, dışarıya fırlayan gözlerinde, yüzünün birbirine karışan sinirlerinde gösteriyordu.

Düşündüğü şey şuydu:

İdris dayak yerken, köyü soyduğunu söylemişti. İş bu kadarla bitmiyordu. Deliller de lazımdı. Bunun için paraları ve gümüş saatleri nereye koyduğunu söylemek icap ediyordu.

Ne parası? Ne gümüş saati... Hatta ne soygunu?.. Fakat söylemek lazımdı... Sopa, dipçik ve tekme dayanılır gibi degildi. Beyni kafasından fırlayacak gibi oluyordu: Ne söylesin?

“İmamköyü'nü ben soydum!” demek kolay... Fakat paralarla gümüş saatleri meydana çıkarmak zor...

Hem çok zor...

Değnekler, tekmeler, dipçikler kalkıp iniyordu. Bayılacak gibi oldu. Gözleri karardı. Elini hafifçe kaldırdı:

“Diyivereceğim!” dedi.

Candarmalar bıraktılar. Yüzüne su serptiler. Bir cıgara verdiler. O zaman İdris ilk aklına gelen ismi söyledi:

“Paralar İmamköyü'nde kahveci Süleyman Ağa'da!” dedi.

Dayak kesilmişti. İdris'in de o zaman düşündüğü yalnız buydu. Fakat İmamköyü'ne doğru yola çıkınca büsbütün başka şeyler düşünmeye başladı. “Yandı garip а Ağa!” dedi.

Süleyman Ağa, kendi köyünde olsun, İmamköyü” nde olsun, ona hâlâ yardım eden bir tek kişiydi. Kahvesinde yatacak yer verir, ona nasihat falan ederdi.

Nereden aklına evvela bu zavallının ismi gelmişti?..

Şimdi candarmalar, hiçbir şeyden haberi olmayan ihtiyarı yatıracaklar ve döveceklerdi. Gebertinceye kadar döveceklerdi.

Süleyman Ağa “Bilmiyorum!” diyecek, binbir türlü yemin edecek, fakat dayağı yiyecekti. Titrek sesiyle yalvaracak, anlatmak isteyecek, kıvrım kıvrım kıvranacak, fakat dayağı yiyecekti.

Ak sakallı ihtiyarın, sakallarından yaşlar akarak ağladığını görür gibi oldu. İhtiyarın iki kat olmuş beline tekmelerin, dipçiklerin indiğini görür gibi oldu. Beyaz, gür kaşların altında, feri kaçıp dışarı fırlayan iki gözün kendisine dikildiğini, “Beğendin mi ettiğini, İdris!” demek isteyerek baktığını görür gibi oldu.

Beline tekrar bir dipçik yemiş gibi inledi.

Candarmaların biri ona yandan bir göz attı... Sonra bir cıgara daha çıkarıp verdi...

İdris cıgarayı göbeğinin üzerinde sallanan kelepçeli elleriyle yakalayarak ağzına götürdü. Sıkı sıkı bir iki nefes çekti.

Beş on adım daha gittiler...

Cıgara İdris'in ağzından düştü...

Aah... Bunu yapamayacaktı...

Karşıdan İmamköy görünmüştü... Evvela bir iki uyuz ağaç, sonra birkaç kerpiç ev... Beş on çıplak çocuk...

Yüz adım daha... Sonra köye geleceklerdi... Ve Süleyman Ağa...

İdris etrafına bir bakındı... Şosenin sağ tarafı fundalıktı. Candarmalara baktı: Silahları ellerinde gidiyorlardı.

Bir sıçradı, hendeğin öbür tarafına atladı, düştü, tekrar kalkarak fundalıkta koşmaya başladı. Candarmalar “şırrak” diye mekanizmaları açıp kapadılar, ondan sonra iki tok ses... Havada kısa ve keskin bir vınlama oldu, İdris olduğu yere yıkıldı.

Candarmalar yanına koştular. Ağzından ince bir çizgi halinde kan geliyordu. Gözlerini açtı:

“Süleyman Ağa'nın bir şeyden haberi yok...” dedi. Başı yana düştü. Ağzından tekrar ve çok kan geldi. Tekrar gözlerini açarak:

“Benim de...” dedi.

Gözlerini bir daha kapayamadan hafifçe gerildi. Olduğu yerde dimdik kaldı.$kitap$, 429) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 10, $kitap$Kanal$kitap$, $kitap$Çumra Kanalı'nın suları Beyşehir Gölü'nden çıkarken su rengindedir, Konya Ovası'nda kan renginde...

Siz buna, ovanın kırmızı toprağının rengidir diyeceksiniz; ben, Dedemköylü Mehmet'le kardeşinin kanlarının rengidir diyeceğim.

Konya Ovası'nın ufukları mavi değil, sarıdır, sapsarıdır...

Siz bunun, rüzgârın kaldırdığı tozlardan böyle olduğunu söyleyeceksiniz, ben, Konya hapishanesinde yatan Zağar Mehmerin benzinin sarılığından diyeceğim.

* * *

Bozkırlardan mahsul tırnakla kazıyarak alınır. Sapan işlemez topraklar devedikeninden ve iki santimlik otlardan başka bir şeyi üzerlerinde yaşatmak istemezler, susuzluktan yanan göğüslerini, çırçıplak gökyüzüne açmak isterler.

İnsan ellerinin açtığı kanal, bu ovaların yalnız susuzluğunu artırır. Bulanık ve tembel, sanki buraya geldiklerine kızıyorlarmış gibi yüzlerini buruşturarak ağır ağır akan sular, biraz ötede çatlaklarını “su!” diye bir karış açan toprakları doyurmak değil, buğuları ve serinlikleriyle olsun avutmazlar. Bir zeytinyağı ırmağı gibi koyu, sıkıntılı bir akışla sallana sallana geçip giderler.

Bu ovadaki uyuz ağaçlı, kül yığınına benzeyen köylerde insanlar parça parça elleri, yanık derili yüzleri, kenarları çok kırışık gözleriyle çalışarak inatçı topraktan bir lokma ekmek söküp almaya uğraşırlar.

Dedemköy, kanalın yakınındadır. Yalnız, sular Beyşehir Gölü'nden gelinceye kadar öyle azalır ki, değil dönüm dönüm tarlaları, üç karışlık bir bostanı bile doyuramazlar.

Yağmur yıllarında gülen yüzler, parlayan gözler kurak senelerde buruşur, kanalın sarı sularına dikilir, faydası olmayacağını bildiği halde bundan medet umar; yağmur yılları da ancak beş senede bir kendini gösterir.

* * *

Dedemköylü Mehmet'le Zağar Mehmet kapı bir komşuydular. Aralarında yaş farkı da yoktu. Küçükken köyün harman yerinde beraber emeklemişler; sokağın gübreli tozlarında beraber yuvarlanmışlar; sıska inekleri, ellerinde boylarından büyük bir değnekle, köyün kıyısından geçen sığırtmaca beraber götürmüşler; kanalda beraber kurbağa taşlamışlardı...

Biraz daha büyüyünce analarıyla beraber pazara yağ ve yoğurt satmaya giderler, yedi saat ötedeki dağdan eşekle odun getirirler, hatta bunları beraber satarlar ve bazen acemi ve yabancı bir memurdan beş on kuruş fazla koparırlarsa, bir örnek mintanlık zifir” alırlardı.

Delikanlılıklarında beraber düğünlere gitmişler, avrat oynatmışlar, kadın kaldırmışlardı. Bütün Orta Anadolu insanlarında olduğu gibi bunlarda da lakırdı haline gelmeyen bir dostluk vardı. Bu dostluk pek delikanlı zamanlarında, yan yana giderken birbirlerinin elini tutup sallamak şeklinde görünürdü. Biraz sonra topraktan ekmeği dişiyle sökenlere mahsus ciddilik onları da ağırlaştırdı. Ev yükü üstlerine çökünce, daha az buluşur oldular, Zağar Mehmet evlenmişti, Dedemköylü Mehmet'in babası öldüğü için anası, bacısı, bir de on sekiz yaşında oğlan kardeşi onun başına kalmıştı.

s Dokumabez. 98

İki eski arkadaş bazen, akşamüzerleri caminin duvarları dibinde yan yana çömelerek köye dönen sığırlara bakarlar, yarım saat kadar konuşmadan dururlar, sonra birbirlerine bakıp, yalnız ağızlarının kenarında kalan bir gülüşle sırıtarak evlerine giderlerdi.

Nihayet, evin içindeki çalışan elleri artırmak için Dedemköylü Mehmet'le kardeşi Mustafa aynı günde evlendiler. Yaşları yirmiyi geçmeyen iki tane gelin kerpiç kulübenin birer köşesine yerleştiler.

Ve hayat, yüzyıllardan beri devam ettiği gibi, katı topraktan bir lokma bir şey sökmek için, sessiz bir dövüş halinde ilerlemeye başladı.

Dostluklar, hovardalıklar, kabadayılıklar, yalnız ekmek düşünenlerde yavaş yavaş yok olmaya başlayan bu hisler ve hareketler, bir hatıra bile olamayacak kadar kafalarda sislendi.

* * *

Bir gün Zağar Mehmet, tarlasını kanaldan sularken, arkın yavaş yavaş boşaldığını, meydana sarı bir çamur tabakası çıktığını gördü. Başını kaldırıp evvela kanala, sonra biraz yukarıdaki Dedemköylü Mehmet'in tarlasına baktı. Suyu orada önlediklerini ve kendi tarlalarını suladıklarını gördü.

Altı yaşındaki oğlunu oraya yolladı. Çocuk çıplak ayaklarıyla tezeklerin üstünden koşarak Dedemköylü Mehmet'in tarlasına gitti ve:

“Babam suyu koyuversinler diyor!” diye bağırdı.

Mehmet hiç cevap vermedi. Çocuk biraz daha bekledikten sonra gene koşarak kendi tarlasına döndü.

O zaman iki Mehmetler, aralarında yüz elli adım mesafe olduğu halde, birbirlerine şöyle bakıştılar.

Bu bakış birçok şeyler ve her şeyden evvel, o günden itibaren aralarında barışması olmayan bir dövüş başladığını söylüyordu. Bu bakışta kin yoktu, çünkü aralarında kin doğuracak bir şey geçmemişti. Bu bakışta yalnız toprak ve su kavgasının gölgeleri, insanların içini kapkaranlık yapan gölgeleri vardı. Hatta ihtimal biraz da teessür vardı: Yaşayabilmek, şu bir avuç kireçli, çorak toprağa sarılıp kalabilmek, bu çatlak tarladan bir avuç ekin çıkarabilmek için birbirleriyle ölüme kadar dövüşmeleri lazım geldiğini bilmekten doğan bir teessür.

Çünkü birbirlerine başkaca kinleri yoktu.

Zağar Mehmet iki erkek kardeşle başa çıkamazdı. Bunun için evvela sulh olmak istedi. Böyle bir şeyin mümkün olamayacağını, suyun iki adamı kandıracak kadar çok olmadığını biliyordu. Nitekim Dedemköylü Mehmet onun gönderdiği habere cevap bile vermedi.

Zağar Mehmet gene bekledi. Tarlasına gitti, dibindeki çamurlar kuruyup çatlayan su yollarına, sonra yukarı taraftaki tarlada dolaşan Mehmet'e uzun uzun baktı ve bekledi. Gökyüzüne baktı, bir bulut aradı ve bekledi...

Ve ekinler, sıska ekinler, yavaş yavaş bir karış kadar oldular.

Ondan sonra güneş bu bir karış yeşilliği kurutmak için işini gücünü bırakıp bozkırların bu köşeciğine dökülmeye başladı. İnce yapraklar güneşin altında, sıcaktan soluyan bir köpeğin dili gibi titreşiyorlardı.

Bir karıştan fazla büyüyemiyorlardı... Zavallı ekinler...

Dedemköylü Mehmet'in tarlası diz boyu oldu. Zağar Mehmet'inki hâlâ bir karış... Ve güneş, görünmeyen bir borudan yalnız Zağar Mehmet'in tarlasına akıyordu. Yapraklar daha bir karışken sararıyorlardı.

Çumra'da sulama idaresi vardı, bu idarenin müdürü, muhasebecileri, memurları vardı, fakat kanal Dedemköylü Mehmet'in tarlasından öteye bir damla yaşlık bile geçirmiyordu. `

Zağar Mehmet, bir karışken sararan ekinlerle beraber karısının, akşamlara kadar elinde çapa ile iki kat çalışan altmışlık anasının ve altı yaşındaki oğlunun da sarardıklarını görüyor, düşünüyor ve bekliyordu. Bozkır köylüsünün ne düşündüğünü ve ne beklediğini kimse bilmez.

* * *

Bir gün sabahleyin erkenden, mavzerini alıp tarlaya gitti. Kuru suyolunun içine yattı. Dedemköylü Mehmet'le kardeşi tarlada göründükleri zaman beş el ateş etti.

Bu ölü toprakların üstünde hiçbir şey ölmek ve öldürmek kadar kolay değildir.

Zağar Mehmet koşup gelen karısına, kanalı açmasını, tarlayı sulamasını, bundan sonra kanalın suyunu kimseye kestirmemelerini, çünkü yukarı tarlanın artık erkeği kalmadığını söyledi.

Karısı kanalı açmaya giderken arkasından seslendi, oğlunu zebil etmemesini, ara sıra hapishaneye beraber getirmesini, kocakarıya da hakaret etmemelerini tembih etti.

Sonra tarlanın kenarına oturdu. Kanalı açan karısına baktı, baktı ve uzaktan doğru gelen muhtarla candarmayı bekledi.

* * *

Dedemköy kanalının suları kıpkırmızıdır: Mehmet'le kardeşinin kanları gibi. Konya Ovası'nın ufukları sapsarıdır: Zağar Mehmet'in benzi gibi... Ve hapishanede, ağasından yıllığını almadan gitmediği için davar çaldı diye iftiraya uğrayarak iki seneye mahküm olan Dedemköylü bir çoban, Zağar Mehmet'in koğuşundan uzak bir yerde, etrafına toplanan hapislere, gözlerini kapayıp başını biraz arkaya atarak, Dedemköylülerin şarkısını söyler:

Ecel gelir kapımızı dolaşır,

Kara haberimiz köye ulaşır,

Çifte gelin kuzu gibi meleşir.

Yuma hocam, yuma, kanımız aksın, Dostumuz ağlasın, düşmanlar baksın...

Ve Zağar Mehmet'in bu şarkıyı dinlemeye yüreği dayanmadığı için, kendisi uzaktan görününce hemen susar. 1934$kitap$, 679) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 11, $kitap$Candarma Bekir$kitap$, $kitap$Hapishanede Çallı Halil Efe'ye hep sorardım:

“Sana ne diye yüz bir sene verdiler? Ne haltlar karıştırdın?”

“Asmadıklarına şükür, efendil” diye cevap verir, sinsi sinsi gülerdi. Birkaç kere, vukuatını öğrenmek için, sıkı sıkı sordum, nihayet başından savar gibi:

“Devlet benden iki başıbozuk, bir candarma, bir mavzer, iki at soruyor” dedi.

Devletin sorduklarını o kadar çabuk sayıverdi ki, ağzım açık yüzüne bakakaldım:

“Ne diye bunları senden soruyorlar?” dedim.

“Kayıpmışlar da, gördün mü diye soruyorlar!” dedi. Tepeden bir gülüşle yüzüme baktı. Efendi olduğum için hapishanede ilk önce bana pek itibar etmezlerdi. Zaman geçtikçe isindik; Halil Efe’yle de ahbaplığı ilerlettik, o zaman yaptığı vukuatları kısım kısım anlattı.

Bunların her biri ayrı ayrı hikâyelere mevzu olabilirler; ben şimdilik yalnız bir candarma, bir at ve bir mavzeri niçin Halil Efe'den sorduklarını anlatacağım.

* * *

“Çal'da Süleyman'ı vurduktan sonra İzmir'e kaçtığımı, orada yakayı ele verince beni Denizli Hapishanesi'ne gönderdiklerini sana anlatmıştım. Mahkememizi bekler dururken, günün birinde beni hapishane müdürünün odasına çağırdılar, “Çal Müddeiumumisi seni istedi, tahkikatı genişletecekmiş, Çal'a gideceksin!” dediler. İzmir'den gelirken tabanlarımda açılan yarıklar yeni iyi olmuştu, yüreğim cız dedi. Sen bilmezsin, karakoldan karakola yayan sevk olmak ne demektir. Hele bu yakaların candarmaları beni hep tanırlardı, dostum olan vardı, düşmanım olan vardı. Müdüre yalvardım: “Aman etmeyin, beni kaza müddeiumumisine göndermeyin! dedim. “Emir çıktı bir kere, gitmemenin yolu yok!’ dedi. Ne yapalım, devlet kuvvetine güç yetmez ki. Hapishanede birisini yaralayıp hakkımda tahkikat açtırsam, iki üç ay daha kalırdım, ama asıl mahkemem görülmemişti. Reis kötü tanırsa encamım” iyi olmaz diye düşündüm. Hemşeriler sağ olsunlar, birkaç tayın topladılar, biraz keş peyniri, biraz da kuru soğan verdiler, hepsini çıkın yaptım, postalları ayağıma sicimle bağladım, nizamiye kapısının altında merkezden gelecek candarmayı bekledim. Kapıcı gardiyan Necip Efendi benden hiç hazzetmezdi. Hem efe, hem fakir olduğuma mı kızardı kim bilir... Candarma gelince bir kenara çekti, biraz konuştular, ondan sonra candarma kelepçeyi ille arkadan vuracağım diye tutturdu. “Aman, ocağına düştüm, uzun yol gideceğiz, insaf etl” dedim. Dinlemedi bile, kollarımı arkaya kanırtıp kelepçeyi vurdu. Düzüldük yola. Denizli'den Çal az yol değildir. Temmuz ortasıydı. Sıcakta yedi sekiz saat yol alıyorduk. O yanlarda karakollar birbirine yakındır, günde iki candarma değiştiği olurdu; uyuya uyuya fıstığa dönmüş candarmaya üç beş saat yol koyar mı? Çabucak öbür karakola ulaştırıp geri döneyim diye beni koşturur, “Aman, bir kıyıda biraz oturalım, hiç dermanım kalmadı” deyince dipçiği basardı. En kötüsü, güneş ortalığı kavurduğu zamanlar yanından geçtiğimiz harmanlara uğrar, göğsüne bağrına döke döke ayran bakracını başına diker, köylüler verse bile bana bir yudum içirmezdi.

“Üçüncü günü akşama doğru Baklan Ovası'nda tren boyunda Kaklık Köyü'ne geldik. Artık Çal uzak değildir diye içim ferahlamıştı. Bir de karakolda kimi görsem: Bizim Kara Murat'ın Bekir'i. Candarma olmuş. Beni görünce bir güldü. “Yandın garip Halil'im, yandın” dedi. Bir mahalleliydik, ama küçükten beri hiç aramız barışmamıştı. Birbirimize diyivermesek bile, içten içe hasım gibiydik. Ben, şu bildiğin karı meselesinden Süleyman'ı vurunca, Bekir büsbütün kanıma yürür oldu. Süleyman'la pek arkadaştılar. Bacısını da galiba rahmetliye vermek niyetindeydi. Ben eşkıya olup dağa çıkınca köyde rahat oturamaz oldu. İki kere de yataklarımı ihbarladı. O zaman, “Eceline susamadıysa edebiyle otursun. Çallı HaliPin gözüne gayrı dünya görünmüyor!” diye haber saldım... Sesi çıkmaz olduydu. Şimdi karşımda namlı şanlı candarma olmuş, yüzüme bakıp bakıp sırıtıyordu. Sonra yanıma sokuldu, elini omzuma vurdu: “Gel bakalım hemşerim, geçmiş olsun, kasavet etme, zeybek kısmı dayanıklı olur” dedi. “Allah Allah, oğlan halimize acıdıl” dedim; ama o yıvışık sırıtması hiç durmuyor, gitgide zihnimi karıştırıyordu. Beni aldı, kendi yattığı odaya bitişik olan köyün misafir odasına götürdü, kelepçeyi çözmeden içeri bıraktı: “Yat uyu bakalım da, yarın sabaha kuvvetli bulun? dedi. Gene öyle kötü kötü sırıttı. Ben toprak sedirdeki hasirin üstüne uzandım. Bekir'in bu gülüşleri netameli, ama Allah hayır verir inşallah dedim, uyudum.

“Sabahleyin şafakla beraber uyandım. Odanın iki duvarındaki ufak pencerelerin önünde kalabalık vardı. Ne oluyor ki diye doğrulacak oldum, Bekir içeriye girdi; hep akşamki gibi gülüyordu. Yanıma sokuldu: “Kalk bakalım Halil Efe, seninle eski hesapları temizleyelim. Bak ne kadar dostun varsa topladım geldim” dedi. Kendi kendime bir daha: “Yandın garip Halil Efe, yandın!” dedim. Gözlerimi şöyle bir pencerelere, kapının aralığına doğru gezdirdim. Amanın ne göreyim! Yedi köyün âyanı, muhtarı burada... Bekir gitmiş, bana düşman ne kadar köy varsa hepsinin ihtiyarlarını toplamış gelmiş. Hiç renk vermedim. Bekir yanıma sokuldu. Kelepçeye yapışıp bir asıldı, hemen doğruldum. Çeke çeke odanın ortalık yerindeki direğe götürdü, bir ip çıkardı, beni oraya sımsıkı bağladı. Ondan sonra bastı sopayı...

“Mahpuslukta adam dayak yemekten yılmaz. Eğer Bekir yalnız dayak atsa, bunu da tenha bir yerde yapsa, hiç ağırıma gitmezdi. Candarma değil mi, helbet dövecek; ama böyle yedi köyün muhtarını başına toplayıp da envai türlü hakaret etmesi bana pek dokundu. Beş on değnek vurduktan sonra gidiyor, kapıdan yalak gibi ağzını açıp bakan muhtarlarla, oraya biriken köylülerle konuşuyor, sonra dönüp yanıma gelerek soyuma sopuma sövmeye, suratıma tükürmeye, ötemi berimi tekmelemeye başlıyordu. O tükürünce ben elimi yüzüme götürmek istiyordum. O zaman bağlar bileğimi acıtıyordu... Yüzümü acıdan buruşturunca, bakanların hepsi katıla katıla gülüyorlardı...

“Bizim Bekir bir saatten ziyade benimle eğlendi; her yanımı dayaktan çürüttü, uyuz ite yapılmayacak hakareti yaptı... Ama ben de ağzımı açıp bir of demedim. Onun meramı beni zebun“ edip yalvartmaktı. O kadar adamın karşısında ölüm serilse bunu yapamazdım, yine de yapmadım.

“Bekir yorulunca yakamı bıraktı, köylülerle beraber yemek yemeye gitti. Ben içimden, “Ulen Bekir, sen bir elime düşmeyesinl” dedim. Ben Çallı Halil Efe olduktan sonra kimsenin ettiğini yanına komazdım.

“Az sonra Bekir göründü. Hiç sesini çıkarmadan bağlarımı çözdü, dışarı çıkardı, atına bindi, beni önüne kattı, Çal'a doğru yürümeye başladık. Denizli'den beri hiç atlı candarma ile yürümemiştim, bu da kaderde yazılıymış dedim.

“Şöyle böyle iki saat kadar yürüdük. Ovanın ortasındaydık. Bekir atını ağır ağır sürüyordu, ben de dizime kadar çıkan otların içinde bir yürüyüp bir koşarak sol yanında gidiyordum: Bir aralık baktım, kelepçenin ortasındaki vida sallanıyor. Ellerimi yavaşça iki yana çevirdim, kuvvetli kuvvetli bastım, paslı kelepçenin vidası çıt dedi, düştü. Hiç sesimi çıkarmadan daha bir yarım saat gittik. Ondan sonra Bekir'e döndüm, ellerimi uzattım: “Bekir Efe” dedim, “bu kelepçenin vidası düşmüş.” Bekir aklınca kabadayı adamdı. Elinde mavzeri, altında atı olduktan sonra ben nereye kaçabilirdim ki? Hiç istifini bozmadı. “Çıkar kelepçeyi, koy cebine!’ dedi... Dediğini yaptım; biraz daha yürüdük, o zaman kuşağımdan gümüş tabakayı çıkardım, Bekir'e uzattım: “Al bakalım Bekir Efe, sar bir арага!” dedim, “Ben Çallı Halil, sen Çallı Bekir olduktan sonra, biz daha çok rakılar içeriz, çok kadehler tokuştururuz...”

“Yüzüme bir baktı. Durdu, durdu, ondan sonra elini uzatıp tabakayı aldı. Elinde tuttuğu mavzeri dizlerinin üstüne yatırdı, dirseklerini onun üstüne dayadı, tabakayı açıp cıgarayı sarmaya başladı... Şöyle yandan bir göz attım. Hem cıgarayı sarıyor, hem de dirseklerini sıkı sıkı mavzere basıyordu. Silahın namlusu benden yana olduğu için hiç umut yoktu. Ülen Bekir, bunu da caktin!’ diye içimden söyledim. Tam bu sırada Bekir cıgarayı, ıslatıp yapıştırmak için, dudaklarına götürdü. Dirsekleri mavzerin üstünden şöyle bir nefes alımı kalktı.

“O, daha ne olduğunu anlamadan ben mavzeri kapınca yirmi adım öteye fırlamıştım. Oradan bağırdım:

“İn bakalım Bekir çavuş, şimdi de biz hesap görelim” Bekir hemen indi, gülerek yanıma sokulmak istedi. “Olduğun yerde kal” diye bağırdım, “Kelime-i şahadet getir, seni vuracağıml”

“Bey, Bekir'in bu sözleri dediğim zamanki halini bir görmeliydin. Yüzü sararıverdi, melil melil yüzüme bakmaya başladı:

““Aman Halil Efe, dedi, “yavuklum var, bir garip anam var, canıma kıyma da ne yaparsan yap.”

“Yüreğim acımadı değil, ne kadar aramız açık olsa, yine hemşerilik vardı. Bir mahalle delikanlısıydık. Ama onun ettiği hakareti kandan başka bir şey temizlemezdi. Bekir sağ kaldıkça insan içine çıkamazdım.

““Vuracağım seni Bekir, başka yolu yok; bir vasiyetin varsa söyle! dedim.“

“Bunu dedim, mavzeri de doğrulttum. O zaman Bekir kurtuluş olmadığını anladı. Garip garip bana baktı, sonra başını çevirdi, öte yanda yularını sürüyüp otlayan atını bir süzdü. Sonra başını kaldırıp gökyüzüne de bir göz attı. Tekrar bana döndü, ağzını açtı, tam bir şey söyleyecekti, tetiğe dokandım.

“Bekirceğiz oraya yıkılıverdi.

“Ama sana bir şey söyleyeyim mi efendi, sen istersen gene inanma, benim tetiğe dokanmamla, Bekir'in yere düşmesi bir oldu. Allah bilir ya, garip oğlan kurşundan değil, korkudan öldü. Benim kurşun ona diriyken değil, ölüp yere yıkılırken değdi.”$kitap$, 811) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 12, $kitap$Sarhoş$kitap$, $kitap$Kanuni Kâmil, bahçe sahibinden yevmiyesini aldıktan sonra bir saat kadar daha orada kaldı. Hanende Muhsine adamakıllı sarhoştu, tam balta olacak sıraydı. Zaten Kâmil de burnunun ucunu görmüyordu.

Garsonlar yavaş yavaş radyom lambalarını söndürüyorlardı. Bir bekçiyle iki polis, kenardaki salkımsöğüdün altına yıkılıp kalan bir kunduracı çırağını kaldırmışlar, dışarı çıkarmaya çalışıyorlardı. Gazino sahibi o tarafa koşup hesap isteyince, sarhoş çırak bir daha yıkılır gibi oldu. Ağzını bir tarafa eğerek anlaşılmaz laflar mırıldandı. Fakat gazinocu pek dolma yutar soyundan değildi. Yakasına yapışıp başından kasketini alınca oğlan ayılır gibi oldu. Pantolon cebinde bir hayli arandıktan sonra parayı verdi, polislerin kolunda, çıkıp gitti.

Gazinocu büfeye döndü. Kamil’le Muhsine büfeden vuran aydınlığa bir masa çekmişler, karşı karşıya oturuyorlardı. Önlerinde ufak bir şişe rakı vardı. Kâmil önüne bakıyor, kız kendi kendine hafif şarkılar mırıldanıyor ve sonra durup dururken gülüyordu. Bu, daha ziyade yüz sinirlerinin acayip bir gerilmesine benzeyen bir gülüştü.

Kâmil düşünüyordu:

Gazinocu, Muhsine'yi alıp otele kadar götürmeden defolmuyor; ne yapmalı da bu akşam beraber gitmeli? Sonra asıl mühimi: Bizimkini ne yapmalı?.. Geceyarısı sokaklara fırlar, karakolları ayağa kaldırır. Ne şirrettir o... Sıska, sarı yüzüyle karısı gözünün önüne geldi: Şimdi otelde oturmuş, pencereden sokağa bakıyor, beni bekliyordur, diye düşündü. Ürktü ve elini yüzüne götürüp gezdirerek şaşkın bir hareket yaptı.

Bu sırada gazinocu geldi. Muhsine'ye:

“Hadi bakalım!” dedi. Muhsine kalktı. Kâmil de beraber... Bahçede yürüdüler. Yollar kumluydu ve gıcırdıyordu. Kâmil kolunun altında sıkı tutmaya çalıştığı siyah kılıflı kanununu birkaç defa ağaca çarptı, yıkılacak gibi sallandı.

Yolda beş on adım gittikten sonra bir araba geçti. Gazinocu eliyle işaret etti, araba durdu; evvela Muhsine bindi, gazinocu, kızın arkasından binmek isteyen Каті]! eliyle iterek içeri atladı ve araba yürüdü.

Kâmil yolun ortasında bir müddet sallanıp durarak düşündü. Hemen hemen her akşam bu böyle olduğu için kızdığı falan yoktu. Yalnız, her akşam böyle arabaya ayağını atarken itilip sokakta yalnız kalınca bir müddet düşünmek âdetiydi. Sonra sallanarak kendi oteline doğru yürüdü.

Dört katlı otelin en üst penceresinden beyaz bir gölge sarkıyordu.

Kâmil ürperdi.

Yukarıdan kısık bir ses bağırdı:

“Çingenel.. Alçak Çingenel.. Bahçe dağılalı bir saat oluyor. Gene o Muhsine dedikleri kaltağın peşindeydin değil mi?”

Kamil başını yukarı kaldırdı, muvazenesini® kaybederek yere yuvarlanıyordu, kanunu destek gibi kullandı ve ayakta kaldı.

“Ne bağırıyorsun gece yarısı be!.. Hesap görüyorduk...”

“Hesap mı? Arabanın peşinde köpek gibi dolaştın, görmedim mi sanıyorsun? Dinsiz, imansız Çingene! .”

Yukarıdan doğru ağlayan bir çocuk sesi duyuldu. Kâmil okkalı bir küfür savurdu. Fakat kendini tutamadı, yere yuvarlandı. Siyah torbalı kanunu yerden kaldırıp koltuğunun altına sıkıştırırken yukarıda bütün sokağı çınlatan bir feryat koptu.

“Gelme buralara alçak... Sokmam seni içeri... Gelmel..”

Beyaz baş içeri çekilmek istedi, fakat hızla çekilirken pencereye çarptı, pencerenin kenarındaki değnek düştü. Ağır çerçeve bütün yüküyle kadının başına indi. Kâmil yalnız bir cam şangırtısı işitti.

Merdivenleri hızlı hızlı çıktı, otel hizmetçisi, alışkın olduğu için, fazla ehemmiyet vermedi. Don gömlekle yatağından kalkıp kapıyı açmıştı, tekrar yerine koştu.

Kâmil söylene söylene odaya geldi. Kanunu bir duvar kenarına dayadı. j

Ortada, karyolanin ayak ucundaki demirle pencere arasinda, bir salincak sallaniyordu.

İki yaşlarında kadar bir çocuk salıncakta oturmuş katılırcasına ağlıyordu.

Kâmil cam şangırtısını unuttu. Çocuğun yanına gitti.

“Sus iki gözüm, sus anam babam!”

Salıncağın yanına diz çökerek çocuğu sallamaya başladı, bu sırada yayvan yayvan ninni söylüyor, karmakarışık şeyler mırıldanıyordu:

“Ah о anan olacak karı... Ah... Nereden başıma sardım bu sıska kaltağı... Senin de başının derdi, benim de... Eeee... Uyu bakayım... Hadi uyusana... Ninni... Ninni...”

Sonra makamla söylemeye başladı:

Bir gün İstanbul'a gitsek, niitinni... Şu karıyı başımızdan savsak, nittinni, O zaman sen de kurtulursun ben de, niiiinni.

Birdenbire durdu; odadaki sessizlik onu şaşırttı. Karısı bağırmıyor, gelip saçını başını yolmuyordu... Garip bir korkuyla yerinden doğruldu... Odada gözlerini gezdirdi. Çocuk da susmuştu... Karısı hâlâ pencereden dışarı bakıyordu. Kâmil bunu görünce kısık bir kahkaha attı:

“Ne bakıyorsun be?..” dedi. “Ne var dışarda?.. Mahalleyi nasıl ayağa kaldırdığını mı seyrediyorsun?”

Yarı kapalı gözlerini açmaya çalışarak bir kahkaha daha attı. Fakat bunu yarıda kesti. Gözleri büsbütün açıldı. Bir adım kadar ilerledi.

Karısı pencerenin önünde diz çökmüş, başı dışarıda, duruyordu. Kâmil kırılan ve aşağı düşen camın farkına varmadı. Fakat yerde biriken kanları gördü. Bu kanlar pencerenin kenarından başlıyor ve duvarda bir nehir gibi kıvrıntılar yaparak iniyordu. Kâmil hiç sesini çıkarmadı; yavaş yavaş geri çekildi, içinde kirli çamaşırlar bulunan bir sepetin üstüne oturarak o tarafa doğru uzun uzun baktı... Sabaha kadar öyle oturdu ve baktı...$kitap$, 450) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 13, $kitap$Bir Cinayetin Sebebi$kitap$, $kitap$Ağır ceza muhakeme salonunun önü hıncahınç kalabalikti,

Efendi kılıklı adamlar, külhanbeyler, hukuk fakültesi müdavimleri, lise talebesi hanımlar, kahvede tavla oynamaktansa burada muhakeme seyretmeyi ekonomiye daha muvafık bulan geçkin işsizler koridorlarda geziniyorlardı. Salon dolmuştu, iğne atacak yer yoktu. Zaten dışarıda dolaşanlar da içeride yer bulamayanlardı. Hiç olmazsa girerken, çıkarken suçluyu görürüz, neticeyi de öğreniriz diye bekliyorlardı.

Kızının nafaka davası için ikinci hukuka gelen ihtiyarca bir kadın, bir orta mektep talebesine sordu:

“Evladım, burası neden kalabalık?”

“Hüsameddin'in muhakemesi de ondan!..”

“Ne yapmış bu Hüsameddin?”

Çocuk, kadının cahilliğine güldü:

“Adam öldürmüş, adaml..”

Ve izah etti:

“Bu sene muallim çıkmış, Anadolu'ya tayin etmişler, harcırahını şurada burada yemiş, sonra da yol parası için, tanıdığı bir komisyoncuyu tabancayla öldürmüş...”

“Genç desene!”

“Öyle, daha çocuk bile... Dört defadır da bir bahaneyle muhakemesini talik ettiriyor,”” bakalım bu sefer...”

Sözü yarım kaldı. Halk harekete gelmişti. Başlar birbirinin omzundan merakla uzanıyordu:

“Geliyor!”

“Geliyor!”

“Hani yahu?”

“Kör müsün be! Elleri kelepçeli, başını önüne eğmiş...”

Siyah şapkasının altında sararmış yüzü bir kat daha zayıf görünen ince, orta boylu bir genç iki candarmanın arasında hızlı, dolaşık adımlarla geçti. Üzerine dikilen gözlerin tesirinden kurtulmak için etrafına bakmıyordu.

Salonun yanındaki ufak aralıkta ellerinden kelepçeyi çıkardılar. Kendisini pencerenin yanına attı. Ayasofya'nın önündeki ağaçlara, aşağıdaki ayran, kuru poğaça, simit satan adamlara baktı. Gözünü etrafta bir gezdirdi. Bu açık göklere, bu gri kaldırımlara hasret çektiği besbelliydi.

Pos bıyıklı mübaşir çağırınca şapkasını eline alarak içeri girdi. Yerine oturuncaya kadar dinleyici sıralarını süzdü. Kendisine bakan gözlerden azap duyduğu görülüyordu. Nefsini zorlayarak yukarı locaları, sıraları falan bir daha gözden geçirdi, aradığını bulamadığı anlaşılıyordu. Yumrukları sıkıldı, yüzü buruştu, çenesi titredi. Az daha ağlayacaktı. Sonra büyük bir gayret sarf ederek başını çevirdi ve yerine oturdu.

* * *

Reis bey, müsaade ederseniz artık her şeyi, bütün hakikati söyleyeceğim! Ben, reis bey, komisyoncu Nuri Efendi'yi sizin bildiğiniz, şimdiye kadar da benim söylediğim gibi, para için öldürmedim. Ben onu, kendisiyle münasebeti bile olmayan bir mesele yüzünden, bir aşk, bir gönül meselesi yüzünden öldürdüm. Bunu size başlangıcından anlatayım:

Bir gün, arkadaşlarım, İstanbul liselerinden birinden bu sene mezun olan bir hanımın benimle tanışmak istediğini söylediler. Peki dedim, fakat pek o kadar da alakadar olmadım. Çünkü bilirsiniz ki erkekle kadın arasında daimi bir arz ve talep vardır: Birincisi kadın, ikincisi erkek tarafından; eğer talep kadın tarafından olursa o kadar hoş olmuyor.

Neyse, tanıştık... Görünüşte alelade bir kızdı. Beni bizim mektebin müsamerelerinde görmüş, rollerimi beğenmiş, onun için konuşmak istiyormuş.

İlk günlerde o beni arıyor, ben çekingen durdukça üstüme düşüyordu. Elimde olmayarak alaka gösterdim. Uzun uzun her mevzudan konuştuk. O zaman anladım ki bu kız göründüğü gibi değil: Çok zeki, her şeyi kavrıyor, her şeye aklı eriyor.

Zeki kimseler çok hoşuma gider. Ben de onu aramaya başladım. Ve bu sefer de gördüm ki reis bey, bu kız bana çok benziyor. Huyları, düşünüşleri, hayata karşı telakkileri, itiyatları,”” hatta yüzü bile... Görenler bizi kardeş sanıyorlardı.

Bu defa da ben onun üstüne düştüm... Ve münasebetimizi arkadaşlık hududunun dışına çıkarmak istedim... O zaman aramızda birbirimize hissettirmeden bir mücadele başladı... Bu mücadelede ikimiz de bütün zekâmızı kullanıyorduk. Ben bu gibi şeylerde pek acemiydim reis bey, onun için her miibahaseden® yenilerek çıkıyordum. O serseri ruhluydu, birleşmeyi, bir bağla —velev manevi olsun— bağlanmayı havsalası almıyordu. Ben kapalı olarak onu ne kadar iknaya çalıştımsa olmadı. Ne cepheden hücum etmek istesem daha evvel anlıyor, cevabını veriyordu. O çok zekiydi: İnsanın söyleyeceği şeyleri değil, söylemek isteyebileceği şeyleri bile hissediyordu. Bir gün dedim ki:

“İki kişi mücadele ederken birisi mağlubiyeti kabul ederek diğerine dehalet etmek”” istese ötekisi ne yapar?”

“Muhtariyet® verir!” dedi.

Benim dehaletimi bile kabul etmiyordu.

Düşünün efendim, bu kadar alıştıktan, onu bu kadar tanıdıktan, kendime bu kadar yakın bulduktan sonra ondan nasıl ayrılabilirdim? Bunun imkânı yoktu reis bey. Ben de artık her şeyi bırakarak yalnız ona sahip olmak gayesine kendimi verdim... O yavaş yavaş kendini çekti. Benimle konuşmamak için bahaneler buluyor, bana elinden geldiği kadar az rastlamaya çalışıyordu. Şimdi başka arkadaşları,

> başka ahbapları vardı.

Ah, reis bey, sevmek, hele benim gibi sevmek berbat bir şeydir. Hayatımda yalnız o vardı. Gözümü kapadığım zaman onu, açtığım zaman onu, uyuduğum zaman onu, uyandığım zaman onu görüyordum.

Halbuki ben onun için bir hiçtim; gelmiş ve geçmiş birisi... Nasıl anlatayım efendim, çorabının yırtığı, şapkasının kurdelesi kadar benimle alakadar olmuyor, evlerindeki kedi kadar bile beni sevmiyordu.

(Dinleyiciler arasında iki üç kişi güldü. O, müfrit jestler yaparak, ellerini göğsüne vurarak devam etti.)

Ne yaptımsa, reis bey, fayda etmedi. Üstüne düştükçe benden kaçtı. Her şeyi açıkça söylemek istiyor, fakat cesaret edemiyordum.

Hatta bir akşam, arkadaşların tertip ettiği bir vapur gezintisinde, ona bir kelime, “Seni seviyorum!” kelimesini söyleyebilmek için, içtim, yıkılıncaya kadar içtim.

Beni dinlemedi bile... Yanına gittiğim zaman kaçtı, en sonra da “Sarhoş olduğun zaman çok müziç” oluyorsun!” dedi. Artık birbirimize karşı son derece soğuk ve resmiydik.

* * *

Gelelim asıl vakaya reis bey:

Bir gün buna birkaç arkadaşıyla beraber yolda tesadüf ettim. “Adliyeye gidiyoruz” dediler, “Necmi'nin muhakemesine. Haydi bize yer bul!..”

Döndüm, ona hizmet etmek bile tatlıydı. İçeride yer bulamadık. Fevkalade üzüldüler. Adeta büyük bir fırsatı kaçırmış gibi telaş ediyorlar, “Ne diye az daha erken gelmedikl..” diyorlardı.

Bir han bekçisini para için keserle parçalayan bir katilin muhakemesine bu kadar alaka göstermek bana garip geldi; bu alelade bir merak falan değil, bir hırstı.

Uğraşa uğraşa onları yerleştirdim, kendim de aşağıda katili beklemeye başladım. Ben de elimde olmayarak merak ediyordum. Biraz sonra hasır şapkasıyla göründü. Yirmi beşlik, çilli yüzlü, basit, hatta bayağı tavırlı, aşağılık bir tenasiibii”! olan birisiydi.

O da tıpkı demin benim geldiğim gibi elleri kelepçeli, iki tarafı candarmalı olarak geçti. Bir sirk gibi buraya toplanan halk onu görmek için de birbirinin omzuna çıkıyordu.

Muhakeme bittikten sonra kızların yanına gittim. Necmi'nin mübahasesiydi. Şaşırdım: Aman yarabbi, sokakta görseler başlarını bile çevirmeyecekleri bu adam katil olunca gözlerinde bir ehemmiyet almıştı. Bir kahraman gibi ondan bahsediyorlar, ağzını açışında, söz söyleyişinde, elini kaldırışında, her hareketinde bir güzellik, bir kibarlık buluyorlardı.

Bunlar lisede okumuş, liseyi bitirmiş kızlardı. Bilhassa o en baştaydı.

“Ah” dedi, “hiç adam öldürecek kıyafet var mı onda! Yazık vallahi...”

“Yahu” dedim, “katil olacak surat olmasa katil olmazdı.”

O zaman hepsi birden itiraz ettiler. Erkeklerin zaten birbirlerini beğenmediklerini, birbirlerini kıskandıklarını söylediler.

Kendimi araştırınca Necmi'yi sahiden kıskandığımı hissettim: Güzelliğini, tavırlarını değil, katilliğini...

Çünkü onun bu kadar beğenilmesine sebep, yalnız katil olmasıydı. Adam öldürünce bunların gözünde yükselmişti...

Düşündüm: O bana bu kadar alaka gösterse ben neler yapmazdım?.. gul olurlar mı?

Düşündükçe bu fikir beynimi sarmaya başladı.

Gözümün önüne, bu salonda muhakeme olunurken onun alaka ile beni dinlemesi geldi. Kaşlarını kaldırmış, zeki, afacan gözlerini açmış, bana bakıyor, şimdiye kadar görmediği güzellikler keşfediyordu.

Adam öldürmek ve mahkemeye düşmek bende değişmez bir fikir oldu.

Halbuki hoca olmuş, harcırahımı almıştım. Düşündüm, aklıma bir fikir geldi: Bu parayı barlarda falan yer, yol parası için de birisini öldürürdüm.

Öyle yaptım.

Kumar falan bilmiyordum. Elimdeki yüz lirayı iki gecede yemek için çekmediğim kalmadı. Onu bitirir bitirmez, bir gece, eskiden tanıdığım komisyoncu Nuri Bey'in evine gittim.

Hiçbir şeyden haberi olmayan zavallı adamı üç dört kurşunda yere serdim...

Hapishanede, reis bey, muhakeme gününün heyecanıyla yaşadım. Seyirciler arasında onun ince uzun yüzünü görüyordum. Halbuki ilk muhakemede gelmedi. Belki haberi yoktu, dedim, yahut işi çıkmıştır. İkincide gene yoktu. Gözlerimi bütün localar ve sıralarda gezdirdimse de onu bulamadım. Bilseniz reis bey, üzerinize garip bir hayvana bakar gibi merakla dikilen yüzlerce göze bakmak ne zor şey... Ben üçüncü muhakemede, dördüncü muhakemede hep baktım, gelmemişti. Her bulamayışımda, muhakkak gelecek sefere gelir, diyordum. Onun nazarında bu kadar hiç olacağımı tahayyül edemiyordum.

Hele bu sefer, evvelden gelen bir his onu herhalde içeride bulacağımı söyledi. Dışarıda da birkaç arkadaşı gözüme ilişince, muhakkak, dedim, gelmiştir.

Aman Allahım, reis bey!.. Ben onun için, yalnız onun için adam öldürmüşken, bu sefer de gelmedi reis bey, bu sefer de gelmedi...$kitap$, 802) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 14, $kitap$Bir Siyah Fanila İçin$kitap$, $kitap$Kadıköy vapuru bir lodos dalgası gibi şiddetle çarparak köprüye yanaştı. Evvela bir iki cesaretli kendini iskeleye fırlattı. Arkasından, sarsıntıyla çözülüp içindekiler dağılan bir kırpıntı bohçası gibi alacalı bulacalı bir kalabalık söküldü.

Kısa lacivert etek, beyaz bere giymiş, uzun burunlu, gözlüklü, elindeki çantasından mektepli, hatta darülfünunlu” olduğu anlaşılan bir hanım kız İstanbul tarafına yürüdü. Tam Ada İskelesi'nin yanından geçerken kulağının dibinde birisi bağırdı:

“Boyyalıum!.. Ayna gibi... Küçükhanım tozunu ala- İıml..”

Mektepli kız tozdan beyazlaşan iskarpinlerine baktı, o tarafa yürüdü, sildirdi.

Sandığın üstüne bir yüzlük atıp giderken boyacı arkasından seslendi:

“Güzin Hanım!.. Beni tanımadınız mi?..”

Güzin Hanım hayretle döndü. Bu eski püskü elbiseli, siyah fanilalı, ince kumral bıyıklı külhanbeyini süzdü. Evet, gözleri yabancı değildi, ama ne münasebet! Şiddetle başını salladı:

“Hayır!”

Öteki güldü:

“Azıcık gelir misiniz?..” dedi.

Güzin Hanım istemeyerek yaklaştı:

“Tanıyamadım dedim ya!”

“Düşünün bakalım!.. O kadar uzak değil canım... Şöyle bir sene evvel... Ömer... Mülkiyeli Ömerl..”

“Ömerl.. Sahi sen misin?..”

“ Ha bileydin şunul..”

“Fakat bu ne hal?..”

“İşte böyle Güzin abla, boyacılık yapryoruz!..”

Öteki hâlâ inanamıyor gibiydi.

“Hani seni bir yere kaymakam yapmışlardı ya?.. Neydi oranın ismi? .. Tuhaf bir şey canım... Adana mıydı?..”

“Adana kaymakamlık değildirl..”

“Peki, nasıl oldu bu? Anlatsanal..”

“Tuhafsın be Güzinl.. Burada olur mu?.. Dur yahut, gel şuraya gireliml..”

Beraber yürüdüler, Ada İskelesi'nin ikinci mevki bekleme salonuna girdiler... Tahta kanepelerden birine yan yana oturdular. Ara sıra kapıdan uzanıp bakanlar, sandığını yanına koymuş genç bir boyacıyla gözlüklü bir mektepli kızın hararetle konuştuğunu görüyorlar, acayip acayip başlarını sallayarak çekiliyorlardı.

* * *

Erenköyü'ne gidiyormuş kadar basit ve üzüntüsüz, İstanbul'dan ayrıldım. Öyle Pendik'i geçince içime bir gariplik falan da çökmedi; gittiğim kazayı, staj gördüğüm vilayetin ufak bir numunesi gibi tahayyül ediyor, “İki sene oturmaktan ne çıkar? .” diyordum, “İnsan pişkinleşir, hayatı anlar!”

Kasaba, istasyona üç saat uzaktaydı. Ancak gece yarısı gelebilen köhne Ford'a binerken şoför:

“Yollar bozukçadır beyim” dedi, “birkaç yerde inecegiz!”

Bu laf biraz zihnimi bulandırdı.

Yarım saat ancak gitmiştik, birden durduk.

“Yolu kaybettik!..” dediler.

“Şose yok mu?..”

“Var ama tamir ediliyor, otomobil geçmez!..”

“Ne yapacağız?..”

“Yolu arayacağızl..”

Gece zindan gibiydi. Otomobil karanlık bir odaya kapatılmış bir kedi gibi alevden gözleriyle dört tarafa atılıyor, duruyor, geriye dönerek tekrar koşuyordu. Ova düzdü. Zulmet”? göz alabildiği kadar uzuyordu. Tam iki saat böyle kah otomobille, kah inerek fenerle dolaştık. Nihayet yol dedikleri birkaç araba izini bulabildik.

Sallana sallana yarım saat daha gitmiştik, arabamız gene durdu:

“İneceksiniz beyiml..”

İndik, önümüzde yaya çıkılması bile güç bir yokuş vardı. Kısa fakat dik bir yokuş. Otomobil evvela geriledi. Sonra avına atılan bir tazı gibi şiddetle fırladı. Bu hız onu ancak yarıya kadar çıkarabildi. Artık canlı bir mahluk gibi soluyor, homurdanıyor, lakin bir adım ileri gidemiyordu. Döndü, yokuşa arkasını verdi, böyle çıkmak istedi... Ama yalnız bir iki adım fazla yürüdü. Şoför kan ter içinde iniyor, artık isyan eden motörün kolunu çeviriyor, arkadan dayanıyor, bu esnada küfürlerin de binini bir paraya savuruyordu. Nihayet bizim de yardımımızla makine yokuşun başını buldu.

Bu şekilde birkaç kere daha inip bindikten sonra hızlı hızlı sarsılmamızdan kasabanın kaldırımlarına geldiğimizi anladım.

Güneş uzaktaki dağların arkasında kollarını gererek uyanırken ben belediye reisinin evinde yumuşak bir yer yatağında uykuya sarılıyordum...

* * *

Birkaç hafta zarfında şehri ve civarını gezdim. Ahalisini gözden geçirdim.

Hayatımda bu kadar sükütuhayale uğrayacağımı tasavvur edemezdim.

Memleketin bende bıraktığı yegâne intiba basitlik oldu. Burada tabiat basit, muhit basit, halk basit, hülasa her şey basitti...

Benim gibi karmakarışık ruhlu bir adamın böyle yerlerde ne hale gireceğini tasavvur et.

Ahali manasız ve fesattı.

Bilir misin Güzin, bambu bastonlar olur, ben onları çok severim; çünkü bünyelerinde değişiklik vardır, düz değildirler...

Bir de hezaren bastonlar vardır. Bunlar düz olmakla beraber ağaçları asildir, temizdir, onun için iyidirler.

Bazen kavak ağacından da baston yaparlar... Düşün ne berbat şeydir bunlar!.. Düz, basit, sonra da nevileri adi.

Hadi bunlara da saf oldukları için tahammül edilebileceğini farz et!.. Ya içleri de kurtlu olursa?..

İşte burada halk adi, alelade ve çürük ruhluydu.

Anadolu'da işsizliğin doğurduğu yegâne iş olan dedikodu, almış yürümüştü. Mektep muallimi muhasebeihususiye memurunu, tapucu müddeiumumiyi, malmüdürü şube reisini çekiştirir, on dakika sonra da kahvede beraberce tavla oynayıp garson kızlara sarkıntılık etmekten sıkılmazdı.

İlkmektep müdürü müfettiş olmak için çalışırdı, çünkü alacağı harcırahlarla, çalgılı kahve kızları uğruna girdiği borçları ödeyecekti...

Belediye reisi mebus olmak için faaliyet gösterirdi, çünkü şimdi diş geçiremediklerinin o zaman tepesine binecek, ahbaplarına caka satacaktı..

* * *

Tabiatta da hiç değişiklik yoktu... Oh... O birbiri arkasına uzanan nihayetsiz sıra dağlar!.. Gerçi kasabanın karşısında -herkesin ilk vesilede methini yaptigi— bir çamlık vardı, güzeldi, ama buraya yakışmıyordu. Bu esmer dağların ortasında, kirli bir bakkal önlüğüne yamanmış yeşil kadifeyi andırıyordu.

Dağların üstünde ne bir ağaç, ne iri bir kaya vardı. Yalnız ufak ufak çakıllar... Hani şose yollarına dökerler, en büyügü yumruk kadar taşlar olur ya, sanki onları almışlar, avuç avuç serpmişler... Neye benziyordu biliyor musun? .. Zımpara kâğıdına; ömrümüzü, zevklerimizi törpüleyecek bir zımpara kâğıdına...

Köyler, bilmem neden, dağ köşelerine, çukur vadilere yapılmıştı. Kireçli, beyaz dağların dibine sığınan bu mamureler” insana cibinlik köşelerindeki tahtakurusu yuvalarını hatırlatıyordu.

“Konuşacak, dert yanacak bir adam!..” diye kendi kendime haykırdım...

Yoktu... Malumat sahibi, derin, muğlak bir kimseye rast gelmek mümkün değildi.

Müthiş surette yalnız kaldığımı hissettim. Ah!.. Bilhassa bu kadar kalabalığın içinde yalnızlık ne acı oluyor yarabbi!..

İstanbul hasreti beni fena halde sardı. Evleri, sokakları, denizleri, insanları gözümden gitmiyordu. Aksaray'da karpuz satan bir külhanbeyi, bana bu Orta Anadolu kazasının en yüksek memurundan daha cana yakın, daha tabii, daha konuşulur geliyordu.

Bir gün İstanbul'a gönderilen bir tahriratı”” imzalatmaya getirdikleri zaman:

“Ah!..” dedim, “şu mübarek yerin ismini yazmak bile tatlıl..”

Yerli katibin yanında yaptığım bu hafifliğe sonra kendim de kızdım.

Her şeyi bırakarak buraya gelmek isteyince, karşıma istikbal hülyalarım, mektepte muhayyilemin süsleyip püsleyerek kafama yerleştirdiği tasavvurlarım çıkıyordu. Ama öyle bir hale geldim ki, çıldıracaktım. Düşünüyordum: Gidersem istikbalimi kaybedecektim, fakat durursam aklımı... Yalnız kaldığım günlerde benim yegâne dostum olan aklımı... Her şeyden fazla sevip beğendiğim akılcağızımı!

Ne kuvvetliymişim ki, bir siyah fanila bana oradan ayrılmak çılgınlığını yaptıracak tahassüsleri”” verinceye kadar tahammül ettim.

* * *

Kış gelmiş, kar, yerli tabirle, güdük devenin kuyruğuna çıkmıştı. İstanbul'unki onun yanında konfetidir. Orada kar her yerdeki gibi yumuşak, tatlı değil, dolu gibi iri, yerleri tekmeler gibi sert yağar, biraz sonra da rüzgâr onları alarak çöl kumları gibi yüzünüze fırlatırdı... Güneşi bulutların arasından alay eder gibi dilini çıkardığı zaman görebilirdik...

Bir sabah uyanınca gene kar yağmakta olduğunu gördüm. Hava bazen önümüzdeki camiyi göstermeyecek kadar bulanıyor, bazen de ta uzaklardaki dağlar bile görünüyordu. Sanki tabiat büyük bir sinema makinesini net yapmaktaydı... Karşımızdaki çamlığa yakın karlar, aktörlerin beyazlatmak için saçlarına serptikleri pudraları andırıyordu.

Titreye titreye kalktım. Ceketi omuzuma atarak yüzümü yıkamaya gittim...

Gelip aynanın karşısına geçince, tanımadığım birisi bana baktı... Şaşırdım. Aynada ince bıyıklı, siyah fanilalı, ceketi omzunda bir külhanbeyi duruyordu. Bu... Bu... Bendim, yeni bırakmaya başladığım bıyıklarım, dağınık saçlarım, aba ceketimle bendim... Ama sırtımdaki siyah fanila? Nereden gelmişti bu?.. Bu bıçkın fanilasını ne zaman giymiştim?..

Zihnimde bir şimşek çaktı: Dün bir kutu fanila alarak eve yollamıştım, demek içlerinde bir tane de siyah varmış; ben de gece çamaşır değiştirirken farkında olmadan giymişim!..

Birden değiştiğimi hissettim... O kadar süratle değişmiştim ki, eski benliğimle yeni benliğim arasındaki ayırıcı çizgiyi elimle tutabileceğimi zannediyordum...

Aynadaki adam gözleriyle bana şöyle diyordu:

“Gafil!.. Burada seni sıkan halk, muhit değil kendi mevkiindir; sen efendi olmak kabiliyetinde değilsin... Sen nizam, kanun gibi kayıtlara tabi olamayacak kadar serserisin... Muayyen bir daire, muayyen bir ikametgâh seni sıkar, sana her gün değişen bir iş, her gece değişen bir yatak lazımdır... Ne yazık ki bunları daha şimdi anlayabiliyorsun... Artık yapacağın, mukadderin olan yaşayışa avdettir. Bunun için de evvela başından melon şapkayı, sırtından kolalı gömleği çıkarmalı, siyah fanilanla tam bir uçarı olmalısın... Göreceksin ki hayatın zevki değişikliktedir... Ama öyle elbise değiştirir kadar basit olanlarında değil, hayatına yeni bir istikamet verecek kadar büyük tenevvülerde...”

“Bundan sonra aç kalmayı spor, dayak yemeyi eğlence bilecek, kendinden kuvvetli olanlara aktör, kendinden zayıf olanlara hakim, enayilere karşı insafsız olacaksın... Bilmelisin ki, yaptıkların zekânın hamakate’® galebesinden ibarettir... Artık hayatının sahifelerinden yeisi, bedbinliği, kederi sil, çünkü kuvvetli bir kafanın sevince çeviremeyeceği ıstırap yoktur... Hadi... Düşünme... İstanbul'a dön... Kendi hayatına dön!..”

Aynadaki adam sustu. Dikkat ettim, eski kaymakama hiç benzemiyordu. Vücudunda bir kıvraklık, gözlerinde hayatı anlayan bir parıltı vardı...

Bu adam saçlarını tarar, kollarını gerdiği zaman fanilasının altında şişkin memeleri belirirse çok güzel olacaktı... Siyah elbiselerine aykırı düşen bıyıkları bile, şimdi dudaklarını tatlı tatlı gölgelendirmeye başlamıştı.

İki gün sonra İstanbul'daydım. Tasavvur ettiğim hayata kavuştum. Bana vatanperverlikten, oraların tenvire” ihtiyacından bahsetme! Söyleyeceklerin doğrudur, lakin -burada sesini alçalttı— lakin bizim için, yani benim içinde yetiştiğim gençlik için, memleket muhabbeti bir fantezi, feragat lügatten silinen bir kelime, hodbinlik en makul seciyedir.

Benim başkalarından farkım, samimiyetim, düşüncelerimi açıkça söyleyip yapmamdır.

Adaaam sen de, işte aç kaldığım yok. Ara sıra ahbaplara da rastlıyorum, beni davet ediyorlar, gülüp eğleniyoruz. Ama bazıları yol göstermeye, nasihat etmeye kalkıyorlar ki, gece yarısı evlerini bırakıp kaçtığım oluyor.

* * *

Yavaşça ellerini uzatarak sandığın kayışını yakaladı.

“Uzun konuştuk, Güzin!” dedi. “Canını sıktım. Ara sıra geçerken uğrarsan hem boyarız, hem de bir iki laf atarız... Bana müsaade...”

Kutusunu afili bir tavırla omzuna vurarak yürüdü. Güzin Hanım arkasından baktı, baktı, sonra dudaklarını bükerek o da yürümeye başladı. Ve bir parça uzaklaştıktan sonra yavaşça mırıldandı:

“Kaçık!”$kitap$, 987) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('degirmen', 'tr', 15, $kitap$Komikişehir$kitap$, $kitap$“Yeni bir tiyatro kumpanyası gelmiş! ..”

Bu haber kasabaya seferberlik havadisleri kadar çabuk yayıldı.

Akşamüzeri bir elinde çıngırak, öteki elinde kocaman bir levha ile eşeğe binerek sokakları dolaşan boyalı cüce, arkasında şalvarlı çocuklardan, kahveci çıraklarından bir kuyruk sürükledi.

Çınarlı çeşmede su dolduran kadınlar, testilerin üstüne oturarak, biri gitmeden biri gelen bu tiyatrolara beddua ettiler.

Miiddeiumumi, mugayiri ar ve hayâ! danslara, oyunlara karşı ne gibi tedbirler alınacağını düşündü...

Kopuklar, Kör Veysel'in meyhanesinde kafa kafaya vererek daha yüzlerini görmedikleri kızların güzellikleri hakkında iddialar yaptılar.

Münevver gençler, meydan yerindeki eczanenin önüne iskemle atıp bu heyetin “kıymetli sanatkâranesine” dair münakaşada bulundular.

vavangdıLın ALL Á

Kırtasiyeci, dekor yapmak için mukavva alıp parasını vermeden giden öteki kumpanyayı düşünerek birkaç küfür savurdu...

Herkes boştu, herkese iş lazımdı, herkes az çok alakadar oldu.

* * *

Candarma kaymakamlığından?? mütekait"” belediye mimarının eseri olan taş tiyatro binası daha tamamlanmamıştı. Fakat içinde oyun verilebiliyordu. Memleket büyükleri erkenden locaları doldurmuşlardı.

Birinci loca kaymakamın...

Bu, mülkiyeden yeni çıkmış, İşkodralı"" bir gençtir... Emsalinde bulunan her şey kendisinde var: Ukala, kendini beğenmiş, kötücül...

Sokakta başını ileri uzatarak, bastonunu kaldırımlara sert sert vurarak bir yürüyüşü var ki...

Akıl itibariyle herkesten üstün olduğuna kanaat etmiştir... Kazanın doktorlarıyla bile, ders anlatan bir müderris tavrıyla konuşur...

Hayatta namuslu adam tasavvur edemez: Ona göre bütün kadınlar orospu, bütün erkekler buna benzer illetlerle malul, yahut hırsızdır...

Yanında oturan da candarma kumandanı. Kaymakamın hemşerisi... Bilseniz ne habistir... Memlekete yeni gelen memurlara her türlü kolaylığı gösterir... Sırf onlarla ahbap olarak gece toplanmaları yapmak, böylece aile kadınlarıyla çeşmiçerez”” geçinmek için...

Büyük bir hırsı da -iki kelimeyi bir araya getiremediği halde- içtimalarda nutuk söylemektir. Her milli bayramda hükümet meydanında masanın üstüne çıkar:

“Evet arkadaşlar... Evet... Bu memleket, evet...” diye saatlerce öter...

Nedense kaymakamla da pek anlaştılar.

Öteki loca müddeiumuminin...

Bu da Manastırın Ohri kazasından bir Amavuttur. Domuz itlafındaki hizmetinden dolayı nasıl takdirname aldığını anlatan ziraat müdürünü dinliyor, ara sıra:

“Dil mi fendim? . Sayani ayret!” diye kafasını sallıyor...

Diğer localar da boş değil.

Hususi muhasebe memuru, harcırahları eksik tahakkuk ettirmekteki maharetiyle meşhurdur. Şişman göbeğini locanın kenarına dayayarak aşağıya, iki polis refakatinde umumhaneden gelen sermayelere bakıyor.

Gazete müdürü, yanındakilere, devlet ricaliyle nasıl içli dışlı olduğunu, mebusların çoğunu nasıl isimleriyle çağırdığını anlatmakla meşgul.

Belediye azaları ara sıra koridora çıkıyor, biraz sonra bıyıklarını silip ağızlarına leblebi atarak giriyorlar... Bu kasabanın kaçak rakıları pek enfestir...

Eşraf kızlarına süzgün süzgün bakan genç zabitler, arkadaşlarının ensesine vurarak kibar şakalar yapan muallimler de bu localardadır.

Aşağıda ise herkes sarhoş, kafayı çeken gelmiş... Kimisi bol keseden kabak çekirdeği ısmarlıyor, kimisi yanındakinin yakasından tutmuş, dili dolaşarak:

“Söyle... Yakarız değil mi... Ha?.. Ha?.. Söylesene, yakarız... Değil mi?..” diye bağırıyor. Öteki onu dışarı çıkararak hava aldırmaya çalışıyor.

Perde açıldı...

Alakadarları birkaç kişiden ibaret olan kantolar oynandı.

Son açılışta herkes karşısında çarlistoncu Suzan'ı buldu. 133

Bir alkış koptu. Klarnet, ud, trampetten ibaret olan cazbantla beraber dans başladı. Belli ki çok oynamış, fakat üstünden çiftetelli edasını atamamıştı. Ayakları yumurta çalkalamak için kullandıkları teller gibi birbirine dolaşıyor, gözlerine inen oksijenli saçlar, kibar bir el vuruşuyla geriye atılıyordu.

El şakırtıları, tekmeler, ıslıkların gayretiyle bu numara birkaç kere tekrar edildi.

Perde kapandığı zaman herkes coşkundu, müddeiumumi ziraat müdürüne eğildi:

“Akiki zenatkar... Dil mi fendim?..” dedi, mutadı#“ üzere başını bir daha salladı...

Bir sürü düettolar, kuvarettolar oynandı, yırtık sesli kız, karşısındaki pazen şalvarlı cücenin karnına vurarak,

İnandın mı bey budala hah bab ba... Turp sıkayım aklına bab hah ba...

dedikçe, hususi muhasebe memurunun karnı, gülmekten locanın kenarını yıkacak gibi sarsılıyordu...

Bunlar da bitti...

On beş dakika istirahatten sonra feci dramlar, kahkahalı komediler başlayacaktı...

* * *

Komikişehir Rahmi, sahnenin arka kapısından dışarı bakarak söylendi:

“Of... be, ne kar bu?..”

Sonra arkasında duran aktris Viktor'a döndü:

“Amma berbat memleket ha!..” dedi, “üç gün evvelki hava neydi, şimdiki hava nel..”

Yavaş yavaş kapıları kapadı, etrafına bakındı... Kimse yoktu... Viktor'u elinden tutarak kendine çekti, kucakladı...

Dört seneden beri beraberdiler... Rahmi bir mızıka binbaşısının Harbiyeyi yarıda bırakarak tuluatçılığa heves eden oğlu, Viktor İzmirli bir Yahudi zenginin kızıydı...

Babası galiba bir para meselesi yüzünden intihar edince —herkesin kolayca tasavvur edebileceği birtakım safhalardan sonra- bu seyyar tiyatro kumpanyalarına girmiş, Garbi Anadolu'yu senelerce dolaşmıştı...

Bir gün, Edremit'te, yarım yamalak bir heyetle oyunlar veren Rahmi'ye tesadüf etti...

Bu kızıl saçlı, yeşil gözlü, güzel ve biraz da delişmen komik kendisini yanına aldı...

Seviştiler, fakat bu aşkları, nedense kumpanya değiştikçe değişen aktris sevdalarından biri olmadı...

Rahmi artık onu kantoya falan çıkarmadı, piyeslerde, komedilerde ufak tefek roller verdi.

Böyle olduğu halde, Viktor, boyalı aktrislerin yanında çok göze çarpıyordu. Hatta birkaç akşam evvel birisi altın saatini,

“Var ol be!..” diye bağırarak dramın en heyecanlı yerinde sahneye fırlatmıştı...

Rahmi onu bir dakika yanından ayırmıyordu... Öteki aktörlerle konuşmasına bile razı değildi... Kendisinden başkasının onun sarı saçlarına, güzel yüzüne bakmasına dayanamazdı...

Dolgun vücudunu kucakladığı zaman, mavi damarları belli olacak kadar şeffaf yüzüne bakıyor, sevincinden ağlamak istiyordu. Biliyordu ki, yaşadıkları yaşamak değildir... Fakat bu tuluatçılık öyle bir şeydir ki, bir kere yakalanan yakasını kolay kolay sıyıramaz... Kumar gibi, cıgara gibi bir şeydir. Aç kalır, soğuk han odalarında geceler, herkesten istihfaf ve tahkir görür, lakin onu gene bırakamazlar...

En iyi sanatlar, en kazançlı işler onun bir nüktesine, bir sahne irticaline®’ feda edilir...

* * *

Rahmi sahneye girdi:

“E...” dedi, “hazırlandınız mı bakalım?..”

Tiran rollerini yapan Münir yanına sokuldu:

“Hazırızl..” Sonra kulağına eğilerek:

“Biliyor musun Rahmi?” dedi, “birkaç akşamdan beri ön tarafa oturup mariz çıkaran, patırtı yapan külhanbeyler yok mu?..”

“Bu akşam yoklar değil mi?.. Ben göremedim...”

“Tabii göremezsin... İki üç tanesi dışarıda dolaşıyor, ötekiler de içeride kuytu köşelere sinmişler... Bir gidip gelmeler falan var ama... Hani biraz tetik olsak fena olmaz...”

“Dağ başında mıyız yavrum?..”

Ayrıldılar, Rahmi kuşkulandı... Fakat ehemmiyet vermemeye çalıştı... Aldırmadı...

“Evhamlı çocuk...” diye güldü.

Oyun başladı...

Oyun epeyce ilerledi...

Rahmi sahnedeydi...

Viktor, Rahmi'nin boynuna sarılmıştı...

Piyes Namık Kemal'in “Zavallı Çocuk'uydu...

Viktor söylüyordu:

“Muhabbet, Atacığım... Muhabbet...”

Birden ortalık karıştı...

Birbiri arkasına tabancalar patladı... Salondaki ve sahnedeki lüks lambaları söndü; korkanlar, üzerlerine lambaların sıcak gazları dökülenler bağırışıyorlardı...

Herkes birbirini çiğneyerek kaçıştı...

Rahmi paltosunun cebinde elektrik fenerini ararken bir tabanca kabzası yedi...

Aklı başına geldiği zaman sahne polisler, candarmalarla dolmuştu... Ayağa kalkar kalkmaz bağırdı:

“Viktor... Nerede Viktor?..”

Müddeiumumi ifadesini almak için susturdu:

“Anlatmanız lazımdır nasıl oldu mesele... Dil mi fendim?..”

* * *

O gece sabaha kadar uyuyamadı... Ortadan kaybolanlar Viktor'la Suzan dı...

Halbuki Suzan biraz sonra geldi... Çok çabalandığı için herifler bırakmışlardı:

“Timaklarimla yüzlerini parçaladım” diyordu. Viktor'un baygın ve Çömlekçizade'nin kucağında olduğunu söyledi...

Rahmi sabahı zor yaptı... Şafakla beraber candarma kumandanının dairesine gitti... Ortalığı süpüren bir neferden başka kimse yoktu...

Dışarıda, kar altında dolaştı... Kahvelere girdi çıktı... Vakit geçmiyordu.

Meydan yerindeki büyük saat dokuzu vurdu...

Rahmi topuklarına kadar kara gömülerek dolaştı...

Saat buçuğu çaldı...

Saat onu çaldı...

Candarma kumandanı gocuğuna bürünmüş, çizmelerini çekmiş, elinde dikenli bastonuyla göründü.

Rahmi koştu. Fakat öteki bunu görür görmez:

“Gördünüz mü akşam yaptığınızı?.. Başımıza iş açtınız diye azarladı.

“Biz mi beyim?..”

“Elbet siz... Hep kendi ihtiyatsızlığınız!”

“Niçin efendim?.. Ne yapabilirdik ki?..”

Cevap vermedi... Rahmi sordu:

“Yalnız... Bir takip falan çıkmadı mı daha?..”

Yürüye yürüye odaya gelmişlerdi. Dik dik baktı:

“Ne takibi?.. Bu havada mı?..”

* * *

Şaşırdı:

“Nasıl... Onları bırakacak mısınız?..”

“Getirirler..”

“Ne zaman?.. İstediklerini yaptıktan sonra, değil mi?.. Neye yarar?..”

Öteki, çizmelerini sobada kurutarak, cevap verdi:

“Pencereden dışarı bak bakalım... Bu havada sen gider misin?..”

“Giderim... Yanıma iki candarma verin, gideriml..”

“Hadi be sersem...” diye mırıldandı.

Rahmi coştu... Çıldıracaktı... Bağırdı:

“Peki ama, siz bu memleketin inzibatını temine memur değil misiniz?.. Herkes canını ve namusunu size emanet etmedi mi?.. Mesul olacağınızı düşünmez misiniz?.. Bu yaptığınızın korkaklık olduğunu düşünmez misiniz?”

“Posta!”

Bir nefer girdi.

“At şunu dışarı.”

“Baş üstüne beyim!” Rahmi'ye döndü:

“Buyurun!”

O zaman:

“Yapmayın yüzbaşım!” diye yalvardı, “Allah aşkına yapmayın... Bir tek candarma... Ben yayan yürüyeyim... Yalnız bir tek süvari candarma verin. Beraber gidelim.”

“At dışarı!”

Nefer kolundan tuttu.

O, sallana sallana çıktı.

* * *

Rüyada gibiydi... Ne yapacaktı?.. Kime gidebilirdi bu yabancı yerde?..

Hükümet yok muydu?.. Başlarında kendilerinin hür, namuslarının emniyette olduğunu söyleyen bir hükümet yok muydu?..

“Oh!” dedi, “sahi... kaymakama çıkmadım. Ona söylerim, yalvarırım, hatta tehdit ederim.”

Yürüdü... Hükümet konağına girdi:

“Beyim... Akşam siz de vardınız... Kadınlanmızdan birisini kaçırdılar... Bir takip çıkarsanız.”

“Hay hay... Şimdi candarma kumandanına yazarım.”

“Efendim, ben ona gittim. Beni dışarı attı. Bu havada takip olmaz, dedi. Yalvardım... Bağırdım... Dinlemedi...”

* * *

Düşündü... Herhalde kumandanın istemeyişinde bir sebep vardı... Pencereden baktı... Hakikaten kar çılgın gibi savruluyordu.

“Peki... Siz gidin, ben çaresine bakarım.”

“Çok teşekkür ederim beyim.”

Rahmi çıktı. Söz almış demekti... Handa biraz oturdu...

Öğleden sonra hükümete uğradı. Kaymakamın yanına girdi:

“Beyim... Takip çıktı mı?..”

“Haaa... Bak unutmuştum!”

“Oh... beyim, nasıl olur ya?..”

“Hem biliyor musun... Boşuna külfet... Nasıl olsa birkaç güne kadar getirirler.”

“Fakat bu birkaç günde... Buna nasıl tahammül edilir?..”

“Canım herhalde kadının da gönlü vardı. Bak... Öteki nasıl kurtulup gelmiş...”

“Baygınmış efendim..”

“Lath.”

“Beyefendi... Boş şeyler konuşuyoruz... Vakit рес̧есеК!..”

Öteki kızdı... Kendisine, kazanın kaymakamına bu laf söylenir miydi?..

“Boş şeyler mi konuşuyoruz?.. Biliyor musun ne dediğini?.. Bir orospu için başımıza iş mi açacaksın?”

Bu sefer Rahmi kızdı:

“Orospu... Orospu ha... Kaymakam bey... O, sizin namuslu geçinenlerinizden bile namusludur!..”

Bu lafa da kızmak lazım geldiğini hissetti:

“Edepsiz... Takip çıkarmıyoruml..”

Nasıl?.. Takip çıkarmıyor muydu?..

Niçin kendisine hâkim olamamıştı, niçin böyle münasebetsiz laflar söylemişti?.. Bunu tamir etmeliydi:

“Beyim...” dedi, “beyciğim... Kusuruma bakmayın... Pek perişan oldum... Aklım başımda değil... O benim için her şeydir beyim... Ben onsuz yapamam... Siz de gençsiniz, siz de sevmek nedir bilirsiniz... Şimdi onun ne halde olduğunu düşünmek bile beni çıldırtıyor... Yalvarırım kaymakam bey... Emredin de iki candarma olsun çıkarsınlar...”

“Havalar açılsın da o zamana kadar gelmezse karakollara sordururuz...”

“Bekleyemem... O kadar bekleyemem... Muhakkak deli olurum...”

Ellerini uzatarak yalvardı:

“Oh beyim... Onu buldurunuz, onu buldurursanız size ne kadar dua edeceğiz... Sizi ne kadar seveceğiz... İnsanlardan büsbütün yüksek bir kimse olarak tanıyacağız, -sözlerine bir dram edası verdi- siz bizim aşkımızın yegâne mabu- ац olacaksınız... Siz bizim...”

“Amma yapışkan şeysin bel” diye bağırdı, “odacıyı çağıracağım şimdi...”

Bu adamı rikkate getirmeye çalışmak neticesizdi... Gözyaşlarını avuçlarına silerek çıktı...

Kaymakam, koltuğunun arkasına yaslanarak derin bir oh çekti:

“İyi ki candarma kumandanına sordum... Çömlekçizadelerle uğraşıp dertsiz başıma dert mi açacaktım?..” diye söylendi.

* * *

Rahmi akşama kadar dolaştı ve bedelinin yarısını vererek birkaç gün için bir at kiraladı... Tek başına Viktor'u aramaya gidecekti... Atı alır almaz sabahı falan beklemeden yola çıktı...

Şehirden uzaklaşınca gece olmuştu. Hayvanını onların gittiği söylenen Türkmen köylerine doğru sürdü. Kar kesilmiş, bulutlar hafiflemişti, ay bunların arkasında kurşuni abajurlu bir elektrik ampulü gibi hafif hafif parlıyordu... Yalnız soğuk bir rüzgâr vardı. Nihayetsiz ovaların karlarını yalayıp gelen bu rüzgâr sanki her mesamesine” kızdırılmış bir iğne sokuyordu... Muşambasına daha iyi sarıldı, fakat ayakları fena halde üşüdüğü için attan indi, dizginleri koluna geçirerek hızlı hızlı yürümeye başladı...

Karlar ayaklarının altında, ağızda kauçuk çiğneniyormuş gibi sesler çıkarıyordu... En ufak bir hareket bile yoktu... Ara sıra durarak etrafı dinlediği zaman, cebindeki saatin tıkırtısından başka şey duyulmuyordu...

Kağnı tekerleklerinin siyah izlerini taşıyan yollar, beyaz kar sahralarının ortasında, bir ölü elinin mor damarları gibi kıvrıntılar yaparak uzuyordu...

“Ne bitmez yollar yarabbi!..” diye söylendi... Üç gün, tam üç gün yürüdü... Hastalıklı köylülerden ekmek istedi. Tezek alevinde ısınan çocuklara bir kerpicin üstüne oturarak ders anlatmaya çalışan köy muallimlerinden yol ve haber sordu...

Üçüncü gündü. Öğleye doğru büyük bir çam ormanından eli tabancasında, kurt sesleri dinleyerek geçerken, uzaklarda at nallarının sesini duydu...

Biraz sonra tepeden dört beş süvari göründü. O, kenara çekilerek bekledi, yaklaştıkları zaman gördü ki bunlar aradıklarıdır ve birisinin kucağında Viktor yatıyor. Hemen önlerine çıktı... Onlar bunu görür görmez filintalarını doğrultarak:

“Depreşmel..” diye bağırdılar... Yaklaşınca kendi aralarında müzakereler oldu. Sonra birisi inerek Rahmi'nin üstünden silahlarını aldı, tekrar atına atladı. Kucaklarında baygın duran kadını karların üstüne bırakarak gerisingeriye dörtnala uzaklaştılar...

Siyah yamçılarının eteklerini savurarak beyaz çam dalları arkasında gözden kayboldukları vakit Rahmi ne yapacağını düşündü...

“Dönmelil..” dedi.

Viktor'u kucağına alarak hayvana atladı... Ağır ağır yürüdü... Soğuk yoktu... Hele ormandan çıktıkları zaman güneş bile görünmeye başlamıştı. Kış günlerinin bu tatlı öğle güneşi bulutların arasından ovaya, karların üstüne uzandıkça insan kendisini altın sütunlu bir kubbenin altında ve bir mermer sarayda zannediyordu.

* * *

Dört gün sonra, bir gece yarısı kasabaya girdiler... Zayıflamışlar, sararmışlar, boğazlarına kadar çamura batmışlardı... Karlar eridikçe balçıklaşan yollar, zamklı kâğıtlara yapışan sinekler gibi onları çabalandırmıştı...

Handa, Rahmi Viktor'u kendi eliyle soydu, yatağa yatırdı... Onun rutubetten sızlayan ayaklarını avuçlarıyla ovarak 161001...

Sac sobalı ufak odaya bütün kumpanya efradı birikmiş:

“Aşk olsun be” diyorlardı, “biz seni gürültüye gitti sanmıştık...”

O anlattı... Heriflerin Viktor'u şehre kadar getirmek zahmetine bile katlanmayarak karların ortasında nasıl bıraktıklarını, dönüşte kalmak istedikleri köylerin kendilerini nasıl istemeyerek kabul ettiklerini anlattı...

Kaymakamla candarma kumandanının kendisine neler yaptığını anlattı: “Hemen gidelim!” dedi, “bu berbat yerde durmaya gelmez.”

* * *

İki gün sonraydı, öğle üzeri Rahmi yol tedarikleri yapmak için çarşıya gitmişti. Bir candarma geldi:

“Viktor Hanım'ı kaymakam bey istiyor, bazı şeyler soracakmışl” dedi...

Başını cama dayayarak uzak dağlara bakan Viktor, duygusuz bir makine gibi hazırlandı. Çünkü komiserlerin, candarma kumandanlarının, kaymakamların çağırmasına alışkındı... Bu vukuatı eksik olmayan hayatta kaç kere istintaklar” geçirmiş, kaç kere toprak zeminli tevkifhanelerde yatmıştı...

* * *

Kaymakam odada yalnızdı... Viktor girince:

“Geçmiş olsun” dedi, “inşallah hepsi cezalarını bulacaklar...”

Evvelce bir takip bile çıkarmayan adam şimdi alakadar oluyor, ince ince sualler soruyordu. Bunun tek sebebi işgüzarlıktı. Bazı kötü niyetlilerin, “Meseleyi örtbas etti!” demelerine meydan vermemek için, hazır kadın da bulunmuşken, bir faaliyet göstermeliydi. Nasıl olsa işin gürültülü patırtılı kısmı geçmişti...

Yalnız konuşma ilerledikçe tuhaf tuhaf bir şeyler oldugunu hissetti... Gözlerini Viktor'un beyaz, solgun yüzünden, koyu mavi gözlerinden ayıramıyordu. İçinden, “Amma enfes şey be!..” diye söylendi.

Bu kadına karşı zapt edilemez bir hırs duyuyordu...

Koltuğundan kalkarak kızın yanındaki iskemleye oturdu. Elleri iradesini dinlemeyerek, onun aşağıya doğru mecalsizlikle sallanan uzun kollarını yakalamak istiyordu.

Niçin çekiniyordu sanki?.. Bu sapa kazanın kralı demek değil miydi o?.. Kim hesap sorabilirdi kendisinden?.. Bilhassa böyle bir tiyatrocu kız için!..

Yüzü kıpkırmızı olmuştu. Damarlarında dolaşan kan değil, yanardağ lavlarıydı sanki. Her uzvu geriliyor, titriyor, dudakları, farkında olmadan, dişleri arasında parçalanıyordu. Ne söylediğini şaşırmıştı:

“Senin bu kadar güzel olduğunu bilseydim takibe kendim çıkardım!” diyor, müfrit hareketlerden men etmeye çalıştığı elleriyle onun omuzlarına dokunuyordu.

Nihayet kaynayan bir çaydanlık gibi taştı... Viktor'un kollarını sımsıkı yakaladı:

“Gel!” dedi, “gel!.. Bitirdin benil..”

Genç azalarının kuvvetiyle onu kucakladı... Bazen solan, bazen kırmızılaşan titrek dudaklarını kadının gerdanına yapıştırdı...

Viktor serbest kalan bir eliyle onun başını itmeye çalışıyor:

“Ne yapıyorsunuz?.. Çıldırdınız mı?.. Ne yapıyorsunuz?..” diye bağırıyordu...

Odanın öteki başındaki kanepeye götürmek için kucakladığı esnada kadın silkindi... Kollarını kurtardı, o zaman kaymakamın aklına bile getirmediği bir şey oldu:

Beyaz, zayıf bir kol kalktı... Kaymakamın suratına şiddetle indi.

Kaymakam ince parmakların tombul yanağında bıraktığı izleri ovuşturarak masanın yanına sıçradı.

Aç bir köpek iştahla sarıldığı bir et parçası ağzından kapıldığı zaman, nasıl kızar ve vahşileşirse, kaymakam da öylece kızdı, vahşileşti ve kudurdu...””

Öyle adamlar vardır ki, haysiyet, şeref gibi kayıtlara aşina olmadıkları halde, gurur ve nahvetlerine” dokunulur, acizleri yüzlerine çarpılırsa kendilerini kaybedecek kadar hiddetlenirler.

Bu da, her ne kadar sakin olmaya, itidalini”” muhafazaya çalışıyorsa da, gözleri bir noktaya dikilmiş, bu tokada mükemmel bir mukabelede bulunabilmek için düşünüyordu.

Masanın üstündeki kalemi şiddetle aldı... Titreyen elleriyle beş altı satır yazdı.

Kapının önündeki hademeye karakol kumandanını acele çağırmasını söyledi, o gelince kâğıdı uzatarak:

“Bu kadını al...” dedi. “Fahişelik yapıyormuş; Çömlekçizadelerle dağa falan kaçmış, evvela hükümet doktoruna, sonra da umumhaneye götürürsünüz...”

Birbiri arkasına gelen bu vakaların aptallaştırmış olduğu Viktor'u kolundan tutarak götüren karakol kumandanına:

“Dikkat edin ha... Mesul ederim!” diye bağırdı.

Biraz sonra odaya gelen candarma kumandanına vakayı anlattı ve hiddetle mırıldandı:

“Görsün kaymakam tokatlamayı!..”

Dişlerini çıkararak sırıttı... Islık gibi bir sesle:

“Hem ne zaman olsa elimizde demektir,” dedi, “yalnız arası biraz soğusunl..”

* * *

Bu son vaka Rahmi'yi fena halde sarstı, muvazenesi bozuldu. Bir meczup gibi sokaklarda dolaşıyor, her gördüğü adamın yanına sokularak derdini anlatıyor, muavenet,” merhamet dileniyordu.

Kaç gece kaymakamın kapısı önünde bir köpek gibi uluyarak ağladı... Kaç kere candarma kumandanının yolunu bekleyerek onun eteklerine sarıldı... Kaç gece umumhaneye girmek isteyerek nöbetçi candarmadan azar ve tekme yedi.

Kumpanya efradı da artık dağılmaya başlamışlardı. Yalnız eski patronlarını bu halde bırakıp gitmeye gönülleri razı olmayan dört beş kişi, onu kandırmaya, buradan götürmeye çalışıyordu...

Gene bir akşamdı, alacakaranlıkta evine giden kaymakam yolda Rahmi'ye tesadüf etti:

“Gene mi sen?..”

“Viktor'u bana ver!” dedi. “Viktor'u bana ver, bir saat bile beklemeden buradan gideceğim.”

Beklenmedik bir cesaretle kaymakamın yakasından tuttu:

“Eğer vermezsen... O zaman... Biliyor musun... O zaman seni öldürürüm... Bu elimle... Boğazını sıkarım... Seni zevkle... Kahkahayla öldürürüm... Bilsen seni öldürmek ne tatlı olur... Yarın dairene geleceğim... Onu orada bulurum değil mi?.. Yoksa!..”

Ellerini uzatarak korkunç işaretler yaptı... Hızlı adımlarla dolaşık sokaklarda kayboldu...

Kaymakam şaşırmıştı, bu gözlerin sahibi dediğini yapacağa benziyordu... Bu adam bir deliydi... Öyle ya... Adamakıllı deli.

Sonra bu vaziyet, halk arasında ufak tefek mırıltılar çıkmasına da sebep oluyordu...

Bir çare... Bütün bunları toptan temizleyecek bir çare lazımdı...

Güldü... Bir fabrika gibi şeytani fikirler yapan kafası, bu çareyi de bulmuştu:

Ertesi gün, Komikişehir Rahmi Bey kumpanyası, birçok vukuata, memleket inzibatını ihlal edecek ahvale sebebiyet verdiklerinden, bir yaylıya doldurularak, idareten kaza hududu haricine -iki candarma refakatiyle- çıkarılıyordu...

* * *

Yaylı, çamurlu yollarda acı, boğuk sesler çıkararak ilerliyordu... Hava kapanık ve sıkıntılıydı... Üzerinde yer yer su birikintileri duran ova, kirli bir sofra muşambasını andırıyordu... Alçak bir tavan gibi, ıslak yerlere yaklaşan bulutlarla, ufkun manzarası münasebetsiz ve çirkindi. Tepelerinde beyaz kar yığınları duran kırmızı topraklı dağlar, Rahmi'nin gözüne, iltihaplı kan çıbanları gibi görünüyordu...

Öğleye doğru Üzümcü Deresi'nin çağıltısı işitildi... Arabacı:

“Ç ay taşmış diyorlardı... Galiba köprü korkuluklarını da sel götürmüş... Su çoksa geçemeyiz...” dedi. Geldikleri zaman suyun epeyce alçalmış olduğunu gördüler... Araba, tekerlekler dokundukça yerinden oynayan kalasların üzerinde sarsılarak yürüdü. Dere, aşağıda, çağlayan şiddetiyle akıyordu. Çamurlu, asabi sular bazı büyük taşlara çarparak köpürüyorlar, sonra beyaz bir sakal gibi uzayarak kayboluyorlardı... Köprünün ortasına gelmişlerdi... Birdenbire atlar şaha kalktı... Başlarını kaldırıyorlar, tepine tepine köprünün kenarına yaklaşıyorlardı. İçeride feryatlar koptu... Nasıl oldu bilinemez, araba -birbiriyle konuşarak yanından giden iki candarmayı da sürükleyerek— aşağıya uçtu. Kahverengi sulara gömüldü...

* * *

Bir gün odasında:

“Teverrüm ettiği melfuf tabip raporuyla de teeyyüd eden umumhane sermayelerinden Viktor'un hastaneye sevki...””” hakkındaki evrakı okuyan kaymakamın yanına topal birisi girdi ki bu, mahut vakadan -sakat olarak— kurtulabilen yegâne adam, candarmalardan biriydi...

Hastaneden yeni çıktığı için dermansızdı, bir kanepenin ucuna ilişti:

“Beyefendil.. İçime dert olacak da...” diye başlayarak birçok şeyler söyledi.

Bilhassa, o vakanın, söylendiği gibi kaza olmadığını, çünkü köprünün üstünde giderken arabanın içindekilerden kızıl saçlı bir adamın atılıp dizginleri yakaladığını, şiddetle asılarak arabacının ve hayvanların mukavemetine rağmen dereye sürüklendiklerini anlattı...

Fakat kaymakam kendisine, “herhalde korkuyla hayalet görmüş olduğunu, böyle zırva lafları bırakmasını, sonra el âlemin alay edeceğini, hatta mesuliyeti bile olduğunu, hülasa çenesini kapatmasını” söyledi...

* * *

İkinci ve üçüncü kısımdaki “Bir Orman”, “Kazlar”, “Bir Firar”, “Candarma Bekir”, “Bir Siyah Fanila İçin”, “Komikişehir” adlı hikâyelerin Osmanlı İmparatorluğu zamanındaki Anadolu'yu anlattığı okunduğu zaman anlaşılmakta ise de bunu burada ayrıca tavzihe lüzum gördüm.$kitap$, 2097) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- kagni (13 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('kagni', $kitap$Sabahattin Ali$kitap$, array['oyku', 'klasik']::text[], '#5A4428', '#F6EBD6', null, $kitap${"tr": "Oğlunun katilini kağnısıyla kasabaya götüren yaşlı bir ananın sessiz intikamı ve Sabahattin Ali'nin 1936 tarihli kitabındaki diğer öyküler: Kamyon, Arap Hayri, Duvar, Bir Skandal.", "en": "An old mother's silent revenge as she carries her son's killer to town on her ox-cart, and the other stories of Sabahattin Ali's 1936 collection.", "uz": "O‘g‘lining qotilini aravasida shaharga olib borayotgan keksa onaning jimjit qasosi va Sabahattin Alining 1936-yilgi toʻplamidagi boshqa hikoyalar."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('kagni', 'tr', $kitap$Kağnı$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'kagni' and lang = 'tr' and idx >= 13;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 0, $kitap$Kağnı$kitap$, $kitap$Bir tarla meselesi yüzünden Savrukların Hüseyin, Arkbaşı'nda Sarı Mehmet'i vurdu.

Otuz evli köy birbirine girdi. Şaşırdılar. Herkes korku içinde candarmaların gelmesini bekliyordu. Halbuki karakol buraya altı saat uzaktaydı; köyden kimse cinayet haberini götürmedikçe on beş gün bile uğramazlardı. Bu, köylünün aklına en geç geldi; ondan sonra köyün ihtiyarları kahvede Hüseyin'in babası Mevlüt Ağa'nın etrafına toplandılar. Sarı Mehmet'in bir tek ihtiyar anasından gayri kimsesi yoktu. Onu karşılarına aldılar; davacı olmaması için kendisine nasihat etmeye başladılar. İmam:

“Ülen kocakarı” diyordu. “Dava edersen ne kazanacaksın? Kim gider de Mevlüt Ağa'nın oğlu adam vurdu diye şahitlik eder? Etse bile sen ayda bir iki defa kasabaya gidip her seferde dört beş gününü gâvur edersen tarlanı kim eker, işine kim bakar? Kasaba iki günlük yol, gidersin, şahitlerin gelmedi, haftaya uğra derler, mahkemen talik olur. Sen gününü şaşırıp gidemezsin, candarma seni alır götürür, gayrı kendin istesen bile yakanı sıyıramazsın, evin barkın yıkılır. İşte bir kazadır oldu. Cenabı Hak böyle istemiş, Allah'ın emrine mahkeme ile mi karşı koyacaksın? Ne yapsan oğlun geri gelmez. Gel bu işi kapatalım. Sarı Mehmet'in sana zaten bir faydası yoktu ki, düğünde seyranda gezer, sattığın iki şinik! ekinin parasını avratlara yedirirdi. Bak Mevlüt Ağa bundan sonra seni hep kollayacağını söylüyor. Ne dersin?”

Bütün bu sözleri oturduğu yerde başını sallayarak dinleyen ve çapaklı, ağlamaktan kızarmış gözlerini, budaklı bir dala benzeyen iri mafsallı, çatlak derili elleriyle silen kocakarı, imam lafını bitirdikten sonra da hep aynı şekilde sallanmakta devam ediyordu. Bir demet kuru ot gibi başındaki yamalı ve kirli örtünün altından fırlayan kınası solmuş kır saçlarını yüzünden ve ıslak yanaklarından çekti. Anlaşılmaz şeyler mırıldandı.

Orada oturanlardan birkaçı daha kocakarının karşısına geçip çömelerek yarı kandırır, yarı tehdit eder şekilde uzun uzun söylendiler: “Öyle değil mi, ha? Diyiversene, ha! Aklın yattı mı? Diyiversene!” diye diller döktüler.

Bu sırada ölü dışarıda, kahvenin bahçesindeki peykede bir hasırın üstünde yatıyordu. Üstüne eski ve pis bir keçe örtmüşlerdi. Başucunda iki üç sinek dolaşıyor, vınlıyordu. Biraz ötede, güneşten gözlerini kırpıştıran bir sürü ufak çocuk, ellerinde boylarından büyük değneklerle ve hiç seslerini çıkarmadan bu üstü örtülü ölünün, keçenin alt ucundan fırlayan ayaklarına bakıyorlardı. Tabanları ve topuğu, tamamen delik kalın bir yün çorabın içinde donuk bir sarılık alan bu hareketsiz ayaklar ve bunların üzerinde uçan ve kalkıp inerken güneşe rastlayınca yemyeşil parlayan sinekler onları eğlendiriyordu. Ara sıra içlerinden biri uzaklardan kendisini çağıran anasının sesine koşuyor, biraz sonra yine koşup gelerek eski yerini ve kımıldamayan tavrını alıyordu.

Kahvedekiler yavaş yavaş çıktılar. Kocakarı oğlunun başucuna gidip oturdu. Bir eliyle sinekleri kovmaya, öteki eliyle ihtiyarlıktan ve hastalıktan bir nohut kadar ufalmış olan gözlerini silmeye başladı. Bir hastanın başını bekliyor gibiydi. Elini ağır ağır sallayarak sinekleri kovalıyordu. Bir ihtiyar, kısık sesiyle bağırarak çocukları evlerine gönderdi. Diğerleri de yavaş yavaş dağıldılar. Birkaç delikanlı cenazeyi alıp evine götürdüler. Akşama doğru her şey eski haline gelmişti. Sanki uzun bir hastalıktan sonra eceliyle ölmüş kadar sükünetle ölü yıkandı ve gömüldü. Mevlüt Ağa, ezandan evvel Sarı Mehmet'in anasına iki tane sütlü keçi ile bir torba un ve bir kesekâğıdı şeker yolladı.

Bir ay kadar sonraydı, köye iki süvari candarma geldi. Kahvenin önünde indiler. Bunları görünce muhtarın yüreği “hop” dedi, çünkü bunlar karakolun candarmaları değildi, herhalde vilayetten geliyorlardı. Candarmaların biri kahvede hemen kâğıt kalem çıkardı, muhtardan başlayarak herkesin ifadelerini almaya koyuldu. Öbür candarma köyün meydanında aşağı yukarı dolaşıyordu.

Mesele derhal köye yayıldı. Savrukların Hüseyin'le kavgalı olan ve kasabada pabuççuluk yapan Garip Mehmet, köylülerden duyduğu cinayet işini hemen hükümete bildirmişti. Müddejumumi evvela kendisi doktoru da alıp gelecekti. Sonra ağustosun bu sıcağında at üstünde günlerce yolculuğu pek gözüne kestiremedi; işi tahkik etmelerini söyleyerek açık göz iki candarma yolladı. Doktor, daha ihtiyatlı bulunmak için, eğer bir cinayet varsa cesedi çıkarıp kasabaya getirmelerini candarmalara sıkı sıkı tembih etti.

Sarı Mehmet'in anası ifadesinde hiçbir şey söylemedi. Yalnız:

“Ben kimseden davacı değilim!” dedi.

“Oğlun eceliyle mi öldü, vuruldu mu?” sorgusuna bile aynı cümleyle mukabele ediyordu.? Oğlunun acısı daha içinden çıkmamıştı, fakat hükümet kapısına düşmek ona oğlunun ölümünden çok daha korkunç geliyordu. Otuz sene evvel bir kere kasabanın pazarında köylülerden biri bir torba bulgur çaldırmış ve bunu şahit göstermişti. O zaman tam altı ay mahkemeye gidip geldiğini ve tarlaların yüzüstü kaldığını düşünüyordu. Halbuki o zaman daha gençti de...

Sonra Mehmet geri gelecek değildi, Mevlüt Ağa'yı düşman etmekten de hayır çıkmazdı, sonra köyde açlıktan ölürdü. Onun için hep inkar etti.

İkindiüstü candarmalar mezarlığa gidip köylülere Mehmet'in ölüsünü mezardan çıkarttılar. Ancak yarım metre kadar toprağın altında olan ceset, şiddetle taaffün! ediyordu? Herkes beş on adım geri çekildi. Candarmalar Mehmet'in anasını çağırarak:

“Koş bakalım kağnıyı! Oğlunu kasabaya götüreceksin... Doktor muayene edecek!” dediler.

Kadın, “Yavrumu mezarında bile rahat komadılar!” diye iki yanını dövüyor ve bütün Anadolu kadınları gibi ses çıkarmadan ve pek az hıçkırarak ve çömelerek ağlıyordu. Mütemadiyen sallanmakta ve çatlak, kuru yumruklarını ağzına ve gözlerine götürmekteydi. Candarmanın biri ayağıyla hafifçe arkasından dokundu:

“Kalk bakalım!” dedi.

Kadın kağnısını koştu, oğlunun kurtlanmış ölüsünü parça parça olmuş bir yorgana sardı, eski bir şilteyi kağnıya serdi, ölüyü onun üzerine yatırarak hepsini birden bağladı. Bunları yaparken ikide birde duruyor ve bir müddet ağlayıp kendi kendine söylendikten sonra tekrar başlıyordu. Gece olduktan sonra yalnızca yola düzüldü. Candarmalar daha evvel muhtarı, imamı, Savrukların Hüseyin'i birbirine bağlayarak önlerine katmışlar ve yollanmışlardı.

İhtiyar kadın, iki sıska ve küçük, birer eşek kadar küçük öküzün çektiği kağnının arkasında çıplak ayakları taşlara takılarak; elinde değnek, ağlamaktan kısılmış sesiyle öküzlere bağırmaya çalışarak, yürüyordu. Yaz gecelerinin parlak ay ışığı altında çakalların sesini bastıran bir gıcırtı ile ağır ağır ilerleyen bu kağnı, hiç de bir ölü taşıra benzemiyordu: Öküzler sırtlarına vuran aydınlık altında canlı ve gürbüz; yamalı yorgan ve köhne kağnı fevkalade kıymetli bir madenden yapılmış gibi güzel ve yeni görünüyorlardı. Kadının gölgesi, elindeki değnekle beraber, beyaz taşların, çalıların üzerinden atlayarak metrelerce uzanıyor, rakseder gibi sıçrıyordu.

Halbuki altmışlık kadın, kağnıdan yayılan ağır koku ile sersemlemiş, sendeleye sendeleye yürüyor, bazen birdenbire hızlanan öküzlerin yanında gitmeye çabalıyordu. Yavaş yavaş ayakları sürüklenmeye, ağlamaktan, içine akıta akıta ağlamaktan daralan göğsü nefes alamamaya başladı.

Kağnının kenarına tutunarak biraz daha yürüdü. Ayakları birbirine dolaşıyordu. Öküzlere “oooha” diye bağırmak istedi, sesi boğazından çıkmadı; elleri kağnıdan kurtuldu, yere yuvarlandı, tozların içinde tekrar ayağa kalkarak koştu. Karşıdan doğru yeni çıkan serin bir rüzgâr üçetekli entarisini ve şalvarının paçalarını uçuruyor, yırtık yazma başörtüsünü siyah bir bayrak gibi dalgalandırıyordu. Kağnıya yetişemeden tekrar düştü, yüzü yolun beyaz ve kül gibi ince tozlarına gömüldü.

Kağnı, taşlara çarptıkça, üzerinde bağlı ölüyü iki tarafa fırlatarak ve yükselip alçalan uzun, yanık gıcırtılar çıkararak ve ay ışığının altında ve gecenin sessizliği içinde arkasında hafif bir toz bulutu bırakarak, ağır ağır kendi bildiğine ilerliyordu.$kitap$, 684) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 1, $kitap$Kamyon$kitap$, $kitap$Kamyon, Zincirli Han'ın dar ve basık kapisindan, yan duvarlara sürtünüp sıvaları dökerek ve üzerine bağlanmış sepetlerle çuvalları dört tarafa fırlatarak ıkına sikina çıktı. Şoför bir eliyle direksiyona yapışmış, dört metre genişliğindeki sokağın karşı tarafındaki berber dükkânlarına girmeden sola manevra yapabilmeye uğraşıyor, öteki eliyle de ağzına peynirli pide tıkıyordu. Toz, çamur, benzin, makine yağı tabakalarının altında elbisesinin ve yüzünün rengi pek belli olmayan şoför yamağı arka tarafta durmuş, iki yana koşarak şoföre:

“İleri!.. Geri!.. Yana!..” diye işaretler veriyor, bir taraftan da soğan ekmek tıkınıyordu. Kamyon, içindeki yirmi iki müşterisiyle beraber sokağa çıkıp biraz ilerledikten sonra durdu. Uzaktan doğru koşup gelen bir çocukla, otomobilde heybesini bacaklarının arasına almış değirmi sakallı birisi fiskos edip konuşmaya başladılar. Ara sıra duyulan “Buğday, veresiye defteri, şinik, sekiz metre kara dimi...” gibi sözlerden, İzmir'e giden manifaturacının, oğluna, dükkân idaresi ve köylülerle veresiye muamelesinin şekli hakkında son talimatı verdiği anlaşılıyordu. İkide birde sabırsızlıkla arkasına dönüp bakan şoföre şöyle bir başını çevirip:

“Dur azıcık... patlamadın a!..” diyor; sonra gözlerini müşterilerde de gezdirerek sözünün yalnız şoföre değil, başka sabırsızlananlar varsa onlara da dokunur olduğunu anlatmak istiyordu.

Bu sırada, sırtında eski bir heybe ile çok genç bir köylü otomobile yaklaştı, tereddüt eder gibi bir müddet şoföre baktıktan sonra:

“İzmir'e mi?” diye sordu.

“Orayal..”

“Beni de alır mısınız?”

“Yer yok!..”

Delikanlı hemen arkasını döndü, uzaklaşmaya başladı. Fakat şoförün penceresine dayanarak ona birtakım şeyler havale eden esmer, uzun boylu, sırım gibi incelmiş boyunbağlı birisi arkasından bağırdı:

“Gel buraya! Hey... Delikanlıl..”

Köylü döndü. Esmer, uzun boylu adam şoföre:

“Ne diye yer yokmuş, arkada bir yere sıkıştır!..” dedi.

Bu adam kamyonun sahibiydi. Şoför yüzünü buruşturarak indi. Delikanlıdan yarım lira peşin aldı. Sonra arabanın arka kapağını gevşeterek eğri bir şekle koyan ve üzerine çullarını seren öteki köylüleri sıkıştırıp, yeni gelene bir yer açtı. Zaten dizleri üzerine çömelerek ancak sığışabilen yolcular hem, “olmaz, buraya nasıl sığarl” diye söyleniyorlar, hem de her setre pantollunun emrine itaate alışık bir tavırla birbirlerini iterek yer açıyorlardı. Genç köylü bir kıyıya çömeldi, heybesini altına aldı ve kamyon, hızla bir sarsıldıktan sonra yürüdü.

Şoförün yanında oturan siyah elbiseli, gümüş çerçeveli gözlük takmış, yaşlıca, sünepe tavırlı bir adam —Beysehir taraflarına dava toplamaya giden bir avukat- başını arkaya çevirerek:

“Uğurlar olsun cümlenizel” diye bağırdı. İçerdekiler hepsi birden aynı sözü tekrarladılar. Konya'dan çıkıp Beyşehir'e giden yolun başlangıcındaki dik yokuşu tırmanmaya başlayınca, herkes yanındaki ile veya çaprazlama ta öbür baştaki biriyle lafa koyuldu; birkaç kişi yalnız cigara içip dumanını savuruyordu. Birbiri arkasına dizili tahta sıralarda oturmayıp yarım lira eksiğine en arkada yere çömelen ve kamyonun şiddetle sarsılan bu kısmında ikide birde, başlamak üzere olan uykularından fırlatılan köylüler, cıgara da içmeyerek boş gözlerle bakışıyorlardı.

* * *

Sonradan gelen genç köylü ilk defa otomobile biniyordu. Benzi sapsarıydı. Bunun yarısı alışmadığı bir şeyde hızlı hizh götürülmenin verdiği heyecan ve korkudan, yarısı da başka bir şeyden geliyordu.

Konya’ya bir saat ötedeki bir köyden olan bu delikanlı otomobile binmişti, İzmir'e gidecekti. Araba İzmir'e gelince şoför yolcuları selametlemeden evvel nedense yol parasının üstünü toplamak âdetindeydi. Bunu genç köylü de biliyordu, fakat yazık ki şoförün bu isteğini yerine getirecek vaziyette değildi. Yanında beş parası bile yoktu.

Mahsuller para etmeyince, vergiler ödenmez hale gelince, evde tuz, gaz tükenip yerine yenisini koyamayınca oğul babasını bir kenara çekmiş:

“Baba, ben gidip şehirlerde çalışayım. Bak, köyün yarısı gitti, İzmir'de çok iş varmış. Fabrikalarda adamına göre yarım lira yevmiye bile veriyorlarmış. Kışın burada kalıp yük olacağıma, gidip ekmeğimi ararım, harman zamanında gene gelir, tarlada çalışırım...” demişti. İhtiyar babası aklı ermediği ve fakirlikten söz söyleyemez, fikir ortaya atamaz hale geldiği için peki dedi. Ve on sekiz yaşındaki delikanlı, bundan evvel İzmir'e gidip gelenlerden akıl danışmaya gitti.

İzmir'e gitmek için evvela Konya'dan otobüse binmek lazımdı. Beyşehir, Karaağaç, Ödemiş üzerinden iki üç günde varılıyordu. Yol parası beş liraydı. İzmir'e varınca hemşerileri bulup, ötesini onlardan öğrenmek lazımdı.

Delikanlı bunun üzerine yol parası tedarikine çıktı. Fakat evindeki eski bir çifteye bir liradan fazla veren bulunmadı.

Beş lira gibi mühim bir parayı köyde bir araya getirebilmek, bir hafta uğraştığı halde, mümkün olmadı. Ne yapacağını şaşırmış bir haldeyken bakkalin oğluna rastladi. Bu çocuk bir zamanlar babasının yanından kaçıp şoför muavinliği yapmıştı. Kendisine akıl öğretti:

“Ülen, sen deli misin? Otomobile de para mı verilirmiş?..” dedi ve ona, şoföre yarım lirayı peşin verdikten sonra bir daha beş para vermemesini, İzmir'e yaklaştıkları zaman usulca arkadan atlayarak tüymesini ve İzmir'e yayan girmesini söyledi. Yalnız şunu da ilave etti:

“Amanın tetik ol, İzmir'e girmeden otomobili durdurup yol parasını toplarlar. Sen daha evvel atlamazsan yandığın gündür. Şoförler seni yatırıp suyunu çıkarana kadar döverler, üstelik de don gömlekten gayri neyin varsa alırlar...”

İşte bu on sekiz yaşındaki köylü delikanlısı, cebindeki elli kuruşu peşin verdikten sonra, böylece on parasız otomobile binmiş, İzmir'e ameleliğe gidiyordu.

* * *

Yolculuğun ikinci günü akşamına doğru genç köylü olduğu yerde rahat oturamamaya başladı. Yola çıkalıdan beri açtı. Köyden beraber aldığı azıcık yufkayı daha biner binmez yemişti. Yanı başında kuru ve siyah bir ekmeği ağır ağır geveleyen köylülere yutkunarak bakıyor, sanki başı dönüyormuş gibi gözlerini kapayarak kafasını kamyonun sarsılan tahtalarına dayıyordu. Sonra birdenbire irkiliyor, yerinden azıcık doğrularak öne, şoföre doğru bakıyor, tekrar sıkıştığı yere büzülüyordu. İçinde, otomobil ilerledikçe büyüyen bir korku ona ara sıra açlığını unutturuyor, yahut açlıkla karışarak onu sersemletiyordu. İzmir'e yaklaştıklarını yolcuların konuşmalarından anlamıştı. Fakat ne kadar yaklaştılar? Atlayacak, kaçacak zaman geldi mi? Eğer daha çok varsa bu Allah'ın dağlarında gece yarısı yolu nasıl bulacak, buralarda nasıl geceleyecek? Ya candarmaların eline düşerse?.. Ya şoför parayı vermeden atlayıp kaçtığını karakola haber verirse?.. O zaman candarmalar kendisini dövmezler miydi? Acaba candarmaların dayağı mı daha kötüydü, şoförün dayağı mı? Belki otomobildeki müşterilerden bir merhametli çıkar da bunu dövdürmezdi. Fakat bu kadar adamın içinde rezil olmak vardı. Üstelik don gömlekle kalacaktı. Bu kılıkta İzmir'e nasıl girer, hemşerilerini nasıl arardı? Atlamaktan başka çare yoktu...

Fakat atlamayı nasıl becerecekti? Kamyon, arkasında atılmış pamuk gibi bir toz yığını bırakarak koşuyor, dar dönemeçlerde, içindekileri bir yandan bir yana fırlatarak, kıvrıntılar yapıyordu. Birçok defa gördüğü halde hiç içine binmediği bu acayip şey, çıkardığı gürültü ve insanı sersem eden hızıyla, ciğerlere ve beyne dolan sıcak benzin kokusu ile birdenbire korkunç bir kılık alan bu makine ona anlaşılmaz bir ürkeklik veriyordu. Bu toz, gürültü ve sürat kargaşalığı içinde dumanlanan kafasından, bozuk bir rüya şeridi gibi, köyü, kendisine anlatılan İzmir'in hayalinde yarattığı vuzuhsuz şekilleri, şoförün benzin kokulu yüzü, Beyşehir'de inen gözlüklü avukatın siyah ceketinden fırlayan sıska ensesi geçiyordu.

Ara sıra otomobil herhangi bir sebeple yavaşlar gibi olunca delikanlı yüzünde zapt edemediği bir dehşet ifadesiyle yerinden fırlıyor, “Acaba duracak mı? Para toplamaya mı başlayacak?” diyor; araba tekrar hızlanınca derin bir nefes alarak yerine çekiliyor ve atlamak için kati kararını veriyordu. Fakat nasıl atlayacak? Bu kamyon, bu gitgide gözünde büyüyen, bütün hislerine alışamadığı ve ezici tesirler yapan korku makinesi kendisini bir kıskaç gibi yakalamıştı. Buradan kurtulmasına imkân olmadığını sanıyordu. Gözleri alev alev olmuş, dört tarafına bakınıyor, etrafındaki köylülerin, ön sıralarda oturan efendilerin hep kendisine baktıklarını, biraz kımıldasa yakasına yapışacaklarını zannediyordu. Alnından yanaklarına doğru terler akıyor ve şakaklarındaki ayva tüylerini ıslatıyordu.

Otomobil birdenbire yavaşladı. Yolun sol tarafı sarp bir kesmeydi ve sağ tarafta, iki minare boyunda bir yar, esner gibi ağzını açmıştı. Yol birdenbire darlaşıyordu. Motörün hafifleyen gürültüsü arasında aşağıdan doğru gelen bir su şırıltısı duyuluyordu. Henüz taş bile döşenmemiş olan şosenin bu kısmında çökme ve kayma tehlikesi bulunduğu için yolcular burada yayan yürür ve otomobiller yavaş yavaş ilerlerdi. Bunun için otomobili tamamen durdurmadan şoför başını arkaya doğru çevirdi ve:

“Haydi beylerl” dedi.

Birdenbire arka tarafta bir hareket oldu: Delikanlı, gözleri dönmüş, korkudan titreyerek, kendini dışarıya, yolun üstüne fırlattı. Fakat daha durmamış olan otomobilden bu tersine atlayış ona muvazenesini kaybettirdi, olduğu yerde birkaç kere döndükten sonra ayağı boşa gitti ve eliyle çalılara tutunmaya çabalayarak, kafası sivri taşlara çarpa çarpa ve arkasından acı bir hışırtı ile akan topraklar ve ufak taşlarla birlikte, yardan aşağıya, şimdi şırıltısı daha çok duyulan dereye doğru yuvarlandı.$kitap$, 823) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 2, $kitap$Kafakâğıdı$kitap$, $kitap$Akşamüzeri hapishaneye bir sürü adam getirdiler. Hepsi elli kadar vardı. Bu kadar kalabalığı süngü takmamış iki candarmanın arasında görünce yol parası borcundan buraya geldiklerini anladık.

Nizamiye kapısından girince avluda sıra oldular. Bir gardiyan elindeki kâğıda bakarak yoklama yaptı. Ondan sonra duvar kenarına dizilerek çömeldiler, konuşmadan bekleşmeye başladılar.

Kılıkları pek perişandı. Poturları parça parça sarkıyordu ve çoğunun ayağında kunduraya benzer bir şey bile yoktu.

Sırtlarında devetüyü çuldan kısa ve gene parça parça cepkenler, bunun altında solmuş, lime lime yıpranmış ve yamadan görünmez olmuş mintanlar vardı. Siperini sağ veya sol yanaklarının üstüne getirdikleri kasketleri yağ içindeydi ve yırtık siperden koyu sarı mukavvalar fırlıyordu.

Yanlarına koydukları çul heybelerin yan yatan ağızlarından birkaç somun kara ekmek, birkaç dürüm yufka ve bazılarınınkinden birkaç taze soğan yaprağı görünüyordu.

Hangi koğuşa gideceklerini ve ne yapacaklarını söyleyen olmadığı için uzun zaman beklediler. Aralarında ara sıra bir şeyler fısıldaşıyorlardı. Kendi köylerinden birkaç mahpus yanlarına sokulunca isteksiz ve çekingen tavırlarla onun suallerine cevap veriyorlar, ara sıra başlarını başka tarafa çevirip uzaklara bakarak bu konuşmaya devam etmekten pek hoşlanmadıklarını anlatıyorlardı.

Hakikaten, tanımadıkları mahpuslardan ziyade hemşerilerinden utanıyor gibiydiler. Katilden veya başka ağır cürümlerden yatan kendi köylülerinin karşısında, yol parası veremedikleri için hapse düşmüş olmak onlara pek ağır geliyordu.

İçlerinde bir de ihtiyar vardı. Görünüşte altmışı çoktan aşmış olan bu adamın artık yol parası vesaire ile alakası olmasa gerekti. Mavi damarları fırlamış ve kütükleşmiş ellerinde tuttuğu eğri ve kalın bir sopaya dayanarak kalkabiliyor ve iki kat olmuş belini hemen bir yere yaslamak için duvarın yanına gidiyordu.

Kupkuru ve uzun çenesinde birkaç tel sallanmakta, dökülerek adamakıllı seyrekleşen ak saçlarının altında lekeli ve pul pul olmuş bir deri parlamaktaydı.

Üstü başı ötekiler kadar, hatta daha fazla perişandı. Belindeki meşin silahlık, belki altmış senenin kahrını çekmiş olduğu için, tüylenmiş, çatlamış, taban astarı gibi incelmişti.

Yanına yaklaştım. İhtiyarlıktan ufalmış gözlerle bana baktı. Geçeceğimi sanarak başını gene başka tarafa çevirdi.

Yanına diz çöktüm:

“Merhaba, dede!” dedim.

Dönüp baktı. Gözlerinde ufak bir hayret parladı ve döndü.

“Eyvallah!”

Her yeni gelene söylenen beylik cümleyi söyledim:

“Geçmiş olsun!”

“Sagol!”

Tekrar önüne baktı. Bir cıgara çıkarıp verdim. Titrek elleriyle aldı, sonra silahlığından teneke bir tabaka çıkararak açtı. İçinde bir tutamdan az tütün tozu ve bir fitilli çakmak vardı. Bunun seferberlikten kalma olduğu besbelliydi. Avcunun içi ile hızlı hızlı çaktı, sonra fitili düzeltip birkaç kere daha denedi. Bir türlü yanmıyordu. Bu sırada benim yakıp uzattığım kibritle cıgarasını ateşledi ve ağır ağır, derin derin çekti.

Ben gene sordum:

“Vukuatın ne, dede?”

“Ne vukuatı oğul, susa yolu parası veremedik!”

“Kaç yaşındasın?”

“Ne bileyim? Seksen olmalıl..”

“Nasıl olur? Altmışını geçenlerden yol parası istemezler...”

“Benden istiyorlar...”

“Bir yanlışlık olacak.”

“Yanlışlık değil oğul!” dedi ve anlattı:

“Dört oğlum vardı, birisi katilden hapse düştü, sekiz sene yattıktan sonra öldü; ikisi seferberlikte gitti; biri de candarma idi, eşkıya takibinde vuruldu, topal kaldı, şimdi köyde oturur, benim elime bakar. Öbür oğullarımın çocukları yoktu. Bunun da bir tek oğlu oldu, o da sekiz yaşında sıtmadan öldü. Öleli yirmi yılı aşkındır. O zamandan beri topal oğlumla otururuz. Benim kocakarı ile topalın karısı tarlayı sürer ekerler, ben de harmana yardım ederim, topal da çardakta oturup bostanı bekler, kıt kanaat geçiniriz. Üç sene evvel bizim ağa dere boyundaki ufak tarlamıza sahip çıkar oldu. Bağırdık çağırdık, fayda etmedi. Oğlan sakat, bende de derman yok, hakkımızı kendimiz arayamadık. Mecbur olduk hükümet kapısına düşmeye. İki sene mahkememiz sürdü. Bizim tapumuz filan yoktu, ama bütün köylü o tarlanın bize dededen kaldığını bilirdi. Bunu soran olmadı, ağa yalancı şahit dinletti, mahkemeyi kazandı. Mahkeme sürerken benden kafakâğıdımı istediler, nereden bulayım? Askerden döneli devlet kapısına işim düşmemişti; aradım aradım yok... Sonra mushafın arasında bizim topalın ölen oğlunun kafakâğıdını buldum. Onun da adı Mehmet'ti. Kafakâğıdı değil mi, hep bir, dedim, vilayete kaydını gördürdüm, yeniden adres verdim.

“Mahkemede bir şey çıkmadı. Vilayete gelip giderken öbür tarlayı yüzüstü koyduğumuzla kaldık. Altı ay sonraydı, köye tahsildarlar geldi. Yol parası vereceklerin arasında muhtar beni de okudu. Yanlış olacak diye kulak asmadım. Birkaç kere gelip gittiler, aldırmadım. Yirmi senedir yol parasından muaftım.

“Bu sefer tahsildarlar candarmayla beraber geldiler. Yol parası vermeyenlerle beraber beni de aldılar, ben seksen yaşındayım dedim ama dinleyen olmadı. Nüfusa geldik, defteri açıp baktılar, daha yirmi dokuz yaşındasın dediler. Amanın etmeyin, halime bakın dedim, olmaz, tevellüdün işte burada, adresin de belli, diye dayattılar. Cebimdeki nüfusu çıkarıp verdim, orada da 29 gösteriyormuş, o zaman aklım erdi ama, neyleyim?

“Daha çok kurcalarsan başına iş açılır, dediler. Ben de sesimi çıkarmadım. Altı lirayı bir denkleştirebilsem verir kurtulurdum, ama bu zamanda altı liranın yolu nerde? Kaderde yazılıymış dedik, geldik buraya...”

Gülmeye başlamıştım:

“Ama babacığım, hiç insan torununun nüfus kağıdını alır mı?” dedim. .

Bikkin bir tavirla elini salladı ve:

“Ne olurmuş sanki?” diye mırıldandı, “hepsi devletin kağıdı değil mi?”$kitap$, 488) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 3, $kitap$Gramofon Avrat$kitap$, $kitap$Azime bu kızı eline geçireli bir sene bile yoktu. Fakat adi şimdiden bütün Konya hovardalarının arasında yayılmış, bunun sayesinde Azime'nin çıkınına yeşil yeşil bangonotlar dolmaya başlamıştı.

Yaşı daha yirmi sularındaydı. On beş senelik oturak avratlarından güzel oyun oynuyor, bütün türküleri, en zorlarını bile, gözünü kırpmadan söylüyordu. Bir yanık sesi vardı ki... Bu ses için ismi Gramofon Avrat olmuştu. Asıl adı pek malum değildi. Nereden geldiğini de bilenler azdı. Dilinin epeyce düzgün olduğuna bakılırsa herhalde şehirde bir efendi yanında evlatlık kalmış olacaktı. İki sene evvel ilk defa olarak Dereköylü bir delikanlının yanında Meram'da bir oturağa gelmiş, ondan sonra bir iki ay bu çocukla dolaşmıştı. Dereköylü bir gece kavga arasında vurulup ölünce bütün öteki kimsesiz ve efesiz oturak kadınları gibi Azime'nin eline düştü. Azime ne tükenmez hazine yakaladığını bilmez değildi. Kızı evvela terzi Mürüvvet'e götürüp hanımlar gibi giydirdi, ayağına tokalı pabuçlar aldı, bir hafta, on gün istirahat ettirdi. Ondan sonra bir geceliğine oturağa göndermek için otuz, kırk, yerine göre yüz lira alarak ve sürüyüp götürmesinler diye yanına kendi adamlarından bir silahlıyı “Efesidir, yalnız göndermez” diye katarak kızı çalıştırmaya başladı.

Anasının beşibiryerdelerini, babasından kalan iki dönüm tarlayı, Araplar Mahallesi'ndeki eski evi satan her delikanlı paralarını kuşağına basıp Azime'ye geliyor ve bir gececik oynatmak için Gramofon Avrat'ı istiyordu.

Öteki avratlar hep yaşlı kadınlardı. Oyundan anlayan hovardaların beğenebileceği bir oyun, ancak on beş yirmi senede öğrenilebiliyor ve bu müddet içinde yüzler, kalın düzgün tabakaları altında saklanacak kadar çöküyordu. Az ışıklı çıraların veya sönük lambaların ziyasında oynayan bu kadınların yüzlerinden çok ayaklarına ve türlü türlü ahenklerle kıvrılan vücutlarına bakıldığı için yüzlerinin ve yaşlarının pek ehemmiyeti yoktu.

Fakat bu Gramofon Avrat... Daha bu yaşta, yıllanmış kadınlardan güzel ve ustaca oynayan, en kıvrak şarkıları konuşuverir gibi kolayca söyleyen, rakı verirken adamın gözlerinin içine bakıp gülen bu yaman kadın öbürlerine benzemiyordu. Bu kız için millet birbirini kırıyordu. Azime kızı oynatacak olanların akıllı uslu olmalarına ne kadar dikkat ederse etsin, her oturakta muhakkak kavga çıkıyor, silah atılıyor, adam vuruluyordu. Fakat şeytan kız, bunların hepsinden yakayı kurtarmasını biliyordu. Tam kavga alevlenip kendi yüzünden dövüşenler kendisini unutunca usulcacık sıvışıyor, onu getiren ve asla kavgaya karışmayan adamla beraber, kapının önünde bekleyen arabaya atlayıp bağlar arasından dolaşarak “ Azime yengesine” geliyordu.

Gramofon Avrat'ın acayip bir huyu vardı: Bir gördüğünü bir daha hiç hatırlamıyordu. Uğruna evini barkını harcayanları bile ikinci görüşünde tanımamazlıktan geliyor, daha doğrusu sahiden tanımıyordu. Çünkü karşısındaki kendisini ona hatırlatmak için:

“Nasıl bilmezsin canım, Silleli'nin bağına gittik ya... Orada Küçük Ali beni bıçakladı da dört ay hastanede yattım ya!..” dedikçe öyle masum bir tavırla:

“Bilemedim hay efendiciğim, bilemedim iştel” derdi ki, yalan yaptığını söylemek insafsızlık olurdu.

Kendisini alıp götüren ve oynatanların, hatta bir iki gece yanlarında alıkoyanların ne zengin ne de “aslan gibi delikanlı” olmaları, bunların Gramofon Avrat'ın kafasında yer bırakmalarına yetmiyordu. Yalnız bir kişiyi ve uzun zaman unutmadı:

Azime'nin eski dostlarından Rumelili bir Hüseyin Ağa vardı. Konya’dan istasyondan çıkınca insanın karşısına dizilen bir sürü çift atlı paytonların belki dörtte biri bu adamındı. Azime'ye araba lazım oldu mu, buna haber salar, Hüseyin Ağa da işin sonunda bazen vukuat da çıkabileceği için en genç ve kuvvetli arabacısı Murat'ı yollardı.

Bu delikanlı, hiç konuşmadan, hiç arkasına bakmadan kendisine söylenen yere atları sürer, hangi bağa gidilirse, kapısının önünde bekler, çağırılsa bile içeri girmez ve sabaha karşı oturak bitince yahut bir vukuat çıkıp silah sesleri ve bağırışlar arasında Gramofon Avrat bağdan dışarı fırlayınca hemen atların torbalarını alır, dörtnala şehre dönerdi.

Ne kadın ona, ne o kadına bir laf söylemiş değildiler. Aylardan beri onun doru atları ve hafif arabası kadını birçok yerlere götürdüğü, birçok yerlerden, bazen arkalarından atılan kurşunlara rağmen, selametle evine getirdiği halde, belki bir kere adamakıllı birbirlerinin yüzüne bakmamışlardı.

Fakat bir gece Murat hastalanıp yerine başka arabacı gelince Gramofon Avrat bindiği arabadan atladı ve gitmem diye dayattı; ne yalvarmak, ne bağırmak fayda vermedi. Azime pohpohlamak için birkaç gün sonra bunu oğlana söyleyince o, aldırış etmezmiş gibi, omuzlarını silkti.

Bir gün Meram'ın ta öbür başında bir oturağa gittiler. İçerde sazlar çalınıp şarkılar titreşen dut yapraklarında dolaşırken, dönen ve oynayan kadınların kaşık sesleri taşlı bir yolda dörtnala koşan at nalları gibi geceye yayılırken, her zamanki şey oldu: Bağırmalar, sövüşmeler başladı. Birkaç silah sesi duyuldu. Murat başını çevirerek bağın tenha kapısına baktı, neredeyse bu kapıdan çıkıp arabaya atlayacak olan kadını ve “efesini” gözledi. Fakat bunun yerine içerden keskin bir kadın sesi çınladı:

“Amanın Murat yetiş, beni vurdular!”

Oğlan yerinden sıçrayarak bahçe kapısını omuzladı. İçerde hala boğuşanlar vardı. Birkaç kişi kadını kucaklayıp bağ evine sokmaya çalışıyorlardı. Kadın Murat'ı görünce ellerini ona doğru uzattı ve ilk defa olarak ona, hem de çok şeyler söyleyen gözlerle baktı. Murat yavaşça ceketinin.cebinden iri nagantını çıkararak oradakilere doğru sıktı; onlar, nereden geldiğini anlamadıkları bu ateşten şaşırdıkları sırada çabucak kadını yakalayıp dışarı fırladı ve arabaya atlayarak şehrin aksi tarafına, dağlara doğru sürdü.

Fakat buraları iyi tanımadığı ve sığınacak kimsesi olmadığı için birkaç gün sonra candarmaların eline düştü, kendisini hapishaneye, kadını hastaneye kaldırdılar. Gramofon Avrat hastaneden çıkınca ilk işi Murat'ı sormak oldu. Tabanca attığı zaman yaralananların biri öldüğü için, delikanlı, esbabı muhaffefesi filan çıktıktan sonra, tam on iki buçuk sene yemişti.

Bugünden sonra kadın ne bir oturağa gitti, ne eline kaşık alıp oynadı, ne de güzel ve yanık sesini duyan oldu. Evvela yaşlıca birinin yanına kapatma girdi. O kendisini kapı dışarı edince de umumhaneye düştü. Fakat her salı günü muhakkak hapishaneye gidip Murat’: görür, ya birkaç kuruş para, yahut da yağ, bulgur, cıgara gibi bir şey bırakırdı. Aralarında bir iki kelime bile konuşmadıkları halde kendi uğruna hiç düşünmeden adam vuran bu çocuğu, vücudunu satıp kazandığı paralarla besliyor, belki de artık yalnız bunun için çalışıyordu.

Mektep kitaplarındaki haritalarda bir insan eli kadar küçük görünen Anadolu, çeşit çeşit birbirine benzemez insanlarla doludur. Öbek öbek kasabacıklar, kendi içlerine kapanmış birer küçük dünyadır. Gerçi, bozkırları altmış kilometre ile geçen trenin ara sıra durduğu tenha istasyonlardan veya tenezzüh otomobillerinin yarım saat için mola verdiği ağaçlı hükümet meydanlarından bu dünyayı görebilmek kolay, hatta mümkün değildir, fakat yirmi beş yolcu taşıyan bir Şevrole kamyonla buralara gelip üç dört gece kıraathanenin üstündeki otel kilikli yerde yahut avlusu çamur ve benzin kokan handa kalanlar, eğer gözleri kör değilse, hayatın akışına sessizce uyup giden, başlı başına bir dünya görürler. Fakat bu da görmek değildir. Oralarda uzun zaman oturmak, akışa kapılarak yaşamak lazımdır. Birkaç büyük şehrimizi dolduran ve dünyayı oradan ibaret sananlar bu kasabalara geldikleri zaman, ne kadar ayrı bir âlemin insanları olduklarını anlarlar. Kendileri için ehemmiyetli olan birtakım şeylerin buralarda adının bile anılmadığını, senelerin burada ancak resmi birkaç binada ve kahvenin mermer masasının üzerinde çay lekeleriyle yatan bir iki gazetede yürüdüğünü, yaylı arabanın yerini tutan otomobilin, küçük bir daire üzerinde ağır ağır dönen hayatta bir değişiklik yapmadığını fark edince şaşırır ve hemen kaçmak isterler.

Bilmezler ki bu donmuş sanılan hayatın da büyük dalgaları, şehirlerdekine nazaran daha az aktörce, daha çıplak ve içten ihtirasları, daha sarsıcı maceraları vardır. Bu maceralar büyük bir olağanlık içinde geçip gittiğinden roman veya piyes haline konulmazlar, pek seyrek olarak bazı gazetelerde bir taşra muhabirinin mektubu olarak çıkar ve unutulurlar.

Bizim burada anlatacağımız vaka bu nevidendir, fakat şimdiye kadar hiçbir gazetede çıkmamıştır.

* * *

Beyşehir'in en mühim ve lüzumlu adamı, muhakkak ki boyacı Arap Hayri’ydi. Berberin kapısının kenarında küçük sandığına ayaklarını, çamur sıvalı duvara sırtını dayayarak uyuklarken onun bu ehemmiyetinin farkına varılmazdı. Diz boyu toz içinde yüzen bu kasabada herkes kundura boyatmanın saçmalığını biliyor ve böyle bir lüksü bayramlara saklıyordu. Hatta bunun için Hayri yalnız Beysehir’i değil, dört beş saatlik yerlerdeki Seydişehir'le Akseki’yi de idare ediyordu. Konya'dan bir kamyon gelince hemen şoförün yanına gider, onun makine yağı içindeki postallarını temizleyip boyar ve makine Seydişehir'e doğru kalkıp giderken kutusuyla beraber çamurluğa yapışırdı.

Hayri'nin kıymeti muayyen günlerde ve birdenbire anlaşılırdı. Valinin, kolordu kumandanının veya bunlara yakin mertebede başka bir devletlinin otomobili, Beyşehir Gölü'nün üst tarafından doğru, iki yanı bağlar ve ağaçlarla sarılı şoseyi toza bulayarak sökün etti mi, derhal kasabayı bir telaş kaplar, gelen ile “teşerrüf” edecek olan veya bunu ümit eden ne kadar memur ve eşraf varsa birer adam göndererek Hayri'yi çağırtırlardı. Kendisine kimsenin muhtaç olmadığı zamanlarda bile ağır bir istiğnayı her haliyle belli eden bu boyacı, kendisine Arap ismini verdiren ve koyu kahverengi bir köseleye benzeyen yüzünün derisini hafifçe$kitap$, 843) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 4, $kitap$Arap Hayri$kitap$, $kitap$buruşturur, koşup gelenleri, gülümsemeye benzeyen bir ifadeyle karşılardı. l

Hakimin gönderdiği mübaşir, kaymakamın gönderdiği candarma, istihkam taburu kumandanının gönderdiği odacı birbiriyle Hayri’yi paylaşamazlar ve çekişmeye başlarlardı. O zaman Hayri çamur sıvalı duvara dayadığı başını ve arkaya doğru kaykılan vücudunu azıcık bile kımıldatmadan dik gözlerle, önünde bağırıp çağıranları süzer ve nihayet sabrı tükenen kaymakamın candarması ötekileri hızla itip:

“Kalk ülen! Basarım tokadı ha!” diye bağırınca ağır ağır sandığını yakalayarak candarmanın önüne düşerdi.

Bazen bu arayıcılar onu her zamanki yerinde bulamazlar, soruşturmaya başlarlardı. O zaman, gölgeli dükkânında bir başçavuşun veya bir köy mualliminin bıyıklarını kırpan berber başını çevirmeden bağırırdı:

“Akseki'de, Akseki'de, Агар” aradınızsa Akseki’de!..”

Ve üç dört gün sonra Beyşehir'e dönerek kendi yoklugunda arandığı haberini duyan Hayri, eski yerine oturur, önünden geçen kaymakamın tozlu ve burunları yukarı kıvrık sarı iskarpinlerine gülerek bakardı.

Hayri'nin kıymeti bir de kasabaya tuluat kumpanyaları gelince anlaşılıyordu. Para vaziyetleri yüzünden bir arada beş altı kişiden fazla seyahat edemeyen bu kumpanyalar, ikinci derecedeki aktörlerini indikleri yerin garsonlarından, çıraklarından ve boşta gezenlerinden seçmek âdetindeydiler ve onların Beyşehir'deki gediklileri bu Hayri’ydi. Bir oyuncu kumpanyası gelir gelmez Hayri’nin yüzü büsbütün tuhaf bir ciddilik alır, tavırları daha bir kurumlu olurdu. Sandığını kahve ocağına saklatır, heyetin adeta vekilharçlığı, rehberliği, hatta bir dereceye kadar direktörlüğü vazifesini üstüne alırdı... Kahvenin üstündeki otelde ancak bir tek çıplak oda tutabilen bu “Genç Türk” veya “Asri Temsil” heyetinin gıdasını tedarik için kolunda sepetle alışverişe çıkan ihtiyar kantocu Şaziment'le beraber zerzevatçı ve kasapları dolaşır, beraber pazarlık eder, paranın üstünü kendisi sayıp alır, elleri dolu olan kantocunun çantasını açıp bunları oraya attıktan sonra, öteberinin de yarısını kendisi yüklenirdi.

Temsillerde esas vazifesi perdecilik olmakla beraber rollere çıktığı, hatta bazen birkaç laf ettiği de olurdu. Onu görünce seyircilerin hepsi kahkahayı bastığı halde Hayri gülmez, hatta kizgin ve istihfaf eden bir bakışla aşağıyı süzerdi.

Kasabaya son gelen kumpanya, “Sahir Süha'nın “Sanatkar Gençler” temsil heyetiydi. Hanay Kahve dedikleri iki katlı gazinonun üst katında, daha geldikleri akşam, elbiselerinde otomobil yolculuğundan kalma tozlarla oyun vermeye başlamışlardı.

Bu gelenlerin arasında, Sahir Süha'nın karısı olduğu söylenen Adalet isminde bir genç kadın vardı. İlk akşamdan itibaren derhal göze çarptı. Zayıf ve ufak tefek olduğu için, güzelliğine rağmen, bu gözü ette olan seyircilere hoş görünmeyebilirdi, fakat çok güzel oyunlar oynuyor, nefis halk şarkıları söylüyordu. Birçok oturak âlemi kadınlarının, Meram bağlarında bir gençlik bıraktıktan sonra, ancak otuz beş kırk yaşında erişebildikleri bir ustalık ve hünerle kıvrılan, koşan ve dönen bu genç kadına bakarken insan, etrafı kerpiç duvarlı bir bağda, kötü fener ışıkları arasında, uçar gibi raks eden ve hareketlerinin görülmemiş güzelliği ve ahengi içinde yüzlerinin buruşukları ve boyaları silinen o oyuncu kadınlardan birini gördüğünü sanıyordu. Bu aktris Adalet, ayaklarının ve ellerinin hareketine köy oyunlarının güzelliğini ve sadeliğini, oturak oyunlarının sarhoş edici kıvrıntılarını koymasını bilmişti. Bu yüzden, köylü, efendi, esnaf, bütün seyirciler hep birden kendisine tutuldular. Onun küçük avuçlarının arasında tahta kaşıklar kırıldıkça oturanların göğsünden iniltiler fırlıyordu. Sesi insanın gözlerini yaşartacak kadar yanıktı ve söylediği şarkıları o kadar benimseyerek söylüyordu ki,

Uzun uzun kavaklar, Dökülüyor yapraklar; Ben yârime doymadım, Doysun kara topraklar...

derken gözlerin önünde, sarı yapraklarını hafif bir rüzgâra kaptıran ince uzun kavaklar ve bunların dibinde küçük bir tümsek belirir gibi oluyordu. Perde açıldığı zaman gazino, tekmeler ve alkışlardan yıkılacak gibi sarsılıyor ve herkes kendine göre tutkunluğunu gösteriyordu. Sarhoş bir saraç! çırağı ağlıyor; bir nüfuzlu zat otelci ile hususi konuşmalara girişiyor; istihkâm taburunda ihtiyat zabitliği yapan bir edebiyat muallimi gözlüğü buğulanarak başka dünyaları dolaşıyor ve kulağından kafasına bir şurup gibi akan bu halk şarkılarına kalbinin avuçlarını uzatıyordu. Fakat sahnede, perdelerin büzülüp toplandığı sağ köşenin arkasında oturan ve elinde perde iplerini tutarak gözlerini oyuncu kadına diken Hayri bu tutkunların en sahicisiydi. Çok kere kadının oyunu bittiği halde o dalgın dalgın bakmakta devam eder, seyircilerin gürültüleri ve alaycı kahkahaları başlayınca kendine gelerek silkinir ve iplere asılırdı.

Öteki kadınların oyununu, bulunduğu yerde, arkalıksız bir iskemleye oturarak seyrederdi ve galiba müşterilerden ayrı olmamak için iskemlesini biraz sahneye sürerek başını perdenin kenarından çıkarır, herkesin baktığı taraftan sahneye bakmak isterdi.

Fakat Adalet ortaya gelince derhal iskemlesini içeri çeker, seyrederken kimse tarafından görülmek istemezdi.

Ancak genç kadın kendisini adamakıllı oyunun humması içine atınca Hayri de yavaş yavaş kendini unutur gibi olur, adım adım ilerler ve kenara toplanan perdenin arkasından evvela öne doğru uzanmış başı, sonra eski elbiselerinin içinde titriyormuş gibi görünen gövdesi meydana çıkardı.

Oyundan başka zamanlarda da Adalet’in yanından ayrılmıyor ve göl kıyısına gezmeye giderlerken olsun, kahvede oturup hesaplaşırlarken olsun, hep hazır bulunuyor ve emir bekliyordu. Sahir Süha böyle bir adamları olduğu için adeta iftihar duymaktaydı ve aklına bir şey gelmesine de imkân yoktu. Nitekim bütün kasabada da hiç kimsenin aklına ciddi olarak Hayri'nin Adalet'e tutulacağı gelmezdi. Yalnız Adalet bunun farkına varmış görünüyordu. Bu çok pişmiş ve ruhu muhakkak ki çok kazınmış kadında zavallı Hayriye karşı adeta acımaya benzer hisler belirmişti. Ona bir şey sipariş ederken sesine okşamak isteyen tonlar karışıyordu. Hayri'nin gözleri kadının yüzüne, binlerce defa onun uğruna ölebilecek bir bağlılıkla dikilirken, Adalet tatlı bir gülümseme ile çocuğa isteyebileceği şeylerin hepsini birden vermiş oluyordu.

* * *

Kumpanyanın gidecegi günün gecesi kasabanın ileri gelen memurlarından birkaçı, istihkâm taburunun göldeki tombazlarıyla bir göl ve ay ışığı safası tertip ettiler. Dört tombaz yan yana getirildi ve üzerine kalaslar kondu, masalar yerleştirildi, rakılar ve yemekler kenarlara dizildi, aktris Adalet ile kocası denilen Sahir Süha da bu eğlentiyi şereflendirdiler. Arap Hayri ve birkaç neferle bir iki odacı sofralara hizmet ediyorlardı. Hayri pek sessiz ve durgundu. Hizmet ettiği masalardan kendisine rakı uzatıyorlardı; o bunları alıp bir nefeste dikiyor, fakat hiç değişmeden işine bakıyordu. Gitgide herkes суса. Adalet fitil gibi oldu ve Sahir Süha bir kenarda sızdı. Göğsü bağrı çıplak genç kadın birkaç ayık hovardanın kucağında dolaşıyordu. İki neferden başka ayakta hiç kimse yoktu. Arap Hayri diz çökmüş, yaşlıca bir adamın kucağında yatan ve gözleri kendisine rastlayınca yüzünü “anlarsın ya!” demek isteyen bir sarhoş gülüşü kaplayan Adalet'e bakıyordu. Sal gölün orta yerlerinde hafif hafif sallanıyor ve demir teknelere çarpan minimini dalgalar cıvıldar gibi sesler çıkarıyordu. Aşağıların rüzgârsızlığına karşı gökteki küçük bulutlar o kadar çabuk koşuyorlardı ki, ay, bunların birinden çıkıp ötekine girerken, kalasların üzerine serilen bu sarhoş yığınının üstünde bin bir türlü gölge oyunları yaratıyordu.

Hayri, koyu meşin yüzü ay ışığından ve gözleri kendinden parlayarak, hep diz üstü çökmüş ve elleri dizlerinin üzerinde, Adalet’e bakıyordu. Hem yaşlı adam hem de kadın uyumuşlardı. Adaletin gerdanı açıktı. Ay onun yükselip alçalan beyaz göğsüne yeşilimtırak bir ışık gönderiyordu.

Sal yavaş yavaş sallanmaya başlamıştı, neferler ön tarafta sahile doğru kürek çekiyorlardı. Yüz metre kadar ötede, gölün kıyısında siyah ve bodur söğütler görünüyordu. Hayri hafifçe eğildi, yaşlı memurun uzun ve pis tırnaklı ellerini genç kadının göğsünden çözdü ve onun zaten küçücük olan vücudunu kucaklayarak tombazın kıyısına sürükledi; orada, ayın birdenbire bulutlardan kurtularak dökmeye başladığı serin ışık altında, kadının yüzüne uzun uzun baktı; ince ve rengi kaçmış dudaklar hafif hafif kıpırdıyor ve dağınık siyah kaşların altındaki gözkapakları bir nabız gibi atıyordu.

Hayri uyuyan kadını kalasların üzerine yatırdıktan sonra kendisi kenara tutunarak yavaşça aşağıya, göle doğru süzüldü, ay ışığı altında göğsü kabarıp inen kadını gürültüsüzce kendine doğru çekti; bir eliyle kenarı tutuyor, ötekiyle onu kucaklıyordu. Hayri'nin kucağından aşağı doğru uzanan ayakları suya dokununca kadın gözlerini açar gibi oldu; fakat bu sırada çocuk salın kenarını bıraktığı için birdenbire ve gürültü çıkarmadan ikisi de suya gömüldüler.

Ay sarhoşların yağlı ve şiş gözlerine vurarak parlıyordu. Neferler hiçbir şeyin farkında olmadan, gözleri kıyıdaki karanlık söğütlerde, suları şıpırdatarak kürek çekiyorlardı. Tombazların demir gövdelerine vuran sular kuş cıvıldamalarına benzeyen sesler çıkarıyordu. 1936$kitap$, 795) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 5, $kitap$Bir Şaka$kitap$, $kitap$Konya Hapishanesi'ne ilk girdiğim gün Cavit Bey'le tanıştım. Beni ihtilattan men ederek başgardiyanın yattığı odaya kapamışlardı. Gece olunca nöbetçi gardiyan kapımı açarak beni yukarıya, “yüze gelen mahpuslar” koğuşuna götürdü.

Gaz lambalarının asılı durduğu duvarların kenarlarındaki minderlere oturarak yavaş yavaş konuşan, mangalları karıştıran, fasulye ayıklayan, Kuran okuyan mahpusların arasından geçerken hepsi süratle yerlerinden kalkıyorlar, “Geçmiş olsun beyiml” diye mırıldanıyorlardı.

Gardiyanla beraber ufak bir odaya girdik. Burada dört beş kişi vardı. Kapı açılınca “şırrak!” diye bir tavla kapandı. Fakat oyuncular gelenin köse gardiyan, yani ahbap olduğunu görünce tavlayı telaşsızca bir kenara koydular. Ötekiler duvar kenarında yığılı duran ve üstleri birer halı ile örtülen yataklara yaslanmışlardı. Gözleri yarı kapalı, düşünüyorlar veya düşünmüyorlardı. Köşede, bir mangalın başında, saçları makineyle kesilmiş, çok zayıf bir adam oturuyor, çay demliyordu. Gözleri küllü ateşte, hafif hafif sallanırken dudakları da kımıldıyor gibiydi. Yaşı otuz beş sularında olabilirdi. Bizi görünce odadakilerin hepsi ayağa kalktılar:

“Geçmiş olsun, buyurun şöyle...” diyerek yer gösterdiler. Kim olduğumu söylemeye hacet yoktu. Hepsi haber almışlardı.

Çay demleyen adamın yanına oturduk. Bu adam Cavit Bey'di.

* * *

Bu Cavit Bey Adapazarı taraflarında bir yerde muhasebe-i hususiye memuruyken bacanağını vurmuş. Neden vurduğu pek belli değil. Sinirli bir adam olduğu için ihtimal birden bir parlama neticesinde bunu yapmış. Galiba karısını bacanağından kıskanıyormuş. Aradan sekiz sene geçtiği ve Cavit Bey Konya'ya gönderileli ancak altı ay olduğu için işin esasını öğrenmek kolay değildi. Yalnız dışarıdayken pek huysuz, kavgacı, rakıya düşkün olduğunu söyleyenler vardı. O zaman on beş sene vermişler. Karısı ve şimdi on dört yaşlarında olması icap eden bir oğlu, o vakadan sonra kendisiyle bütün alakayı kesmişler.

Cavit Bey bunlardan hiç bahsetmezdi. Hatta onun hapishanenin dışında da yaşamış olduğunu tahmin etmek güçtü. O burada hapishanenin taşlardan, demir parmaklıklardan, candarmaların mavzerlerinden ayrı olan maneviyatını, ruhunu yaşatıyordu. Doğrudan doğruya hapishanenin manevi tarafıydı.

İlk günlerde bana başucundaki rafımsı yerden aldığı el yazması bir kitaptan Tur Dagy’na,? Hallac-ı Mansur’a,? Miinker-Nekir’e* dair yerler okurdu. Kitabın koyu vişneçürüğü ile kahverengi arasındaki meşin cildi kurt yeniği içinde ve dökülmek üzereydi. Kabın iç sayfalarında acemi yazılar, içi esrarlı çizgilerle dolu daireler, vezni bozuk beyitler vardı.

Onun eski hayatı hakkında duyulanlara inanmak güçtü. Akşamları az ateşli mangalın başında hafif hafif sallanan, gayet yavaş sesle konuşan, kendisine bir şey söylendiği za-

з Zındıklıkla suçlanarak 922'de Abbasi halifesinin emriyle öldürülen mutasavvıf.

man ilk önce anlamayarak insanın yüzüne saf bir gülümsemeyle bakan, sonra bir cevap verebilmek için gözlerinin kenarını buruşturup alnını gererek kendini zorlayan bu adamı başka türlü, mesela rakı masası başında tasavvur etmek elden gelmiyordu.

Mahpuslar yalnız paralılara ve zorbalara itibar ettikleri halde Cavit Bey'e merhametle karışık bir hürmetleri vardı. Bazen istidalarını ona yazdırıp beş on kuruş verirlerdi. Hiçbir yerden on parası gelmeyen ve devletin verdiği bir tayına kalan bu adama hali vakti yerinde mahkümlar para, erzak vererek yardım ederlerdi.

Bu da onlara, akşamları gene o hafif sesiyle dini ve mistik dersler verirdi. Ve onlar bu karmakarışık ve içine Arapça cümleler serpiştirilmiş sözleri hiçbir şey anlamadan derin bir alaka ile dinlerlerdi.

Cavit Bey de söylediklerini pek anlamış değildi. Birçok birbirine benzeyen ve birbirine zıt bilgiler ve fikirler kafasında, tıpkı hafif rüzgârlı bir havaya serpilmiş kuş tüyleri gibi, uçuşup duruyorlardı. Bu, onlardan hangisini yakalayabilirse, eline hangisi gelir, yüzüne hangisi sürünüp geçerse onu söylüyordu. Bunun için kendisiyle konuşmak zor, sözlerini anlamak imkânsızdı. Birçok grameri düzgün cümleler ağzından yavaş yavaş dökülür, fakat bu cümleler, hatta bu cümlelerin içindeki kelimeler birbirine manaca bağlanamazdı.

Bir gün doğduğum günü sordu. İçi takvim gibi çizgiler, münhani işaretlerle dolu bir defteri karıştırdı; zayiçeme baktı ve bana burcumu ve huylarımı söyledi. Bugünde doğanlar halim selim ve felaketleri hafif ve devamsız olur, dedi. (Birinci noktayı bilmem fakat ikincide galiba yanılıyordu.) Ben, felaket içinde olan her adam gibi, kolay inanır olmuştum. Beraat edeceksin diye verdiği teminatı dinliyor ve ümitlere düşüyordum. Mahküm olduktan sonra da evrakımın temyizden bozuk geleceğini, rüyalarımı tabir ederek, haber verirdi.

* * *

Cavit Bey asıl Havzalı'ydı. Galiba oralarda akrabaları da vardı. Konya gibi gurbet elde hapislik ona çok ağır geliyordu. İstida vererek Samsun Hapishanesi’ne naklini istemisti. İstidasında sıhhi vaziyetini öne sürdüğü için hastaneye, heyet muayenesine gönderildi. Ondan sonra heyecan içinde neticeyi beklemeye başladı. Ve ben bugünlerde ömrümün en büyük münasebetsizliğini yaptım.

Hapishanenin hareketsizliği, vukuatsızlığı, yeknesaklığı içinde hayatın ufak hadiseleri bile o kadar ehemmiyet alır, o kadar büyür ki, mesela mahpuslarin bir köpeğinin ölmesi insan ruhları üzerinde, dışardayken ancak bir yangının, bir zelzelenin yapabileceği tesiri bırakır. Bir akşam komşu kogusa gitmek için gardiyanlardan izin istemek, açıktaki bir memurun devletten iş istemesi kadar mühim bir şeydir. Çok küçük başlayan bir vaka bile, her türlü meşguliyetten uzaklaştırılmış ve ufak bir odaya hapsedilmiş olan bu kafalarda yavaş yavaş büyür, bir ehemmiyet alır, hatta bir zaman için hayatın tek hedefi olur.

Sonra bir hapishaneden ötekine gönderilmek dışardan bakınca ehemmiyetsiz, hatta kelepçeli yolculuğun zorlukları düşünülünce, fena gibi görünürse de, bildik yerler, tanıdık muhitler hiçbir yerde hapishanede olduğu kadar şiddetle aranılmaz. Görüşme günleri kapıya kimsesi gelmeyenler, mahkümlar arasında en zavallı sayılırlar. Bunun için gurbet hapishanesine düşenler hep memleketlerine nakil için uğraşırlar.

Ben bunları o zaman bilmediğim, düşünmediğim için Cavit Bey’in bu nakil işine bu kadar ehemmiyet verişini gülünç buluyordum. Samsun da hapishane, burası da hapishaneydi. Bunun için ufak bir şaka yaparak hep beraber biraz gülmekte bir fenalık görmedim.

Cavit Bey’in hastanedeki rapor işini, bir hafta kadar evvel tahliye edilmiş bir malmüdürü takip ediyordu. İki üç günde bir kapıya gelerek havadis verir, hakikatte bir hiçten ibaret olan bu havadisler Cavit Beyi o gece uykudan mahrum ederdi.

Bir gün, akşamüstü bu malmüdürünün ağzından bir tezkere yazdım: “Vakit geç olduğu için sizi göremedim, sıhhatiniz yalnız naklinize değil, cezanızın teciline sebep olacak kadar sarsılmış göründüğünden heyeti sıhhiye tahliyeniz hakkında rapor yazıyor. Müteessir olmayınız. Çıktıktan sonra nasıl olsa kesbi afiyet edersiniz!” dedim. Bu ufak kâğıdı o gün izinden gelen bir gardiyana vererek kendine gönderdim, kâğıdı dışarda malmüdüründen aldığını söylemesini de tembih ettim... Bu işten birkaç mahkümun daha haberi vardı. Gardiyan gülerek tezkereyi aldı ve yukarı götürdü.

Nedense o anda Cavit Bey'in bu şakaya inanıvermesi ihtimalini düşündüm ve yaptığıma birdenbire pişman oldum...

Cavit Bey sahiden inandı. Yukarıdan kıs kıs gülerek inen mahkümlardan biri, onun, elinde tezkere ile odadan odaya koştuğunu, herkese müjde verdiğini söyledi.

İçim cız dedi; ne yapacağımı bilemeyerek şaşırdım kaldım. Herkes katıla katıla gülüyordu. Ben gitgide daha azaplı bir nedamet içine düşüyordum. Nihayet işi düzeltmek için koşarak yukarı çıktım. Tam merdiven başında kendisiyle karşılaştım. Beni kolumdan tuttu, sesi titreyerek:

“Çıkıyorum!” dedi ve tezkereyi uzattı.

Aldım. Okuyormuş gibi yaptım. Sonra kaşlarımı çatarak:

“Ama niçin seviniyorsunuz? Hasta olduğunuzu yazıyor!” dedim.

Bu ehemmiyetsiz şey üzerinde durduğuma şaşıyormuş gibi yüzüme baktı:

“Bir kere çıkayım da, sonrası kolay. Ölsem ne olur?”

dedi.

Benim sözlerimi dinlemeden, heyecanla, fakat gene o yavaş sesiyle anlatmaya devam etti:

“Ben zaten bunu dün akşam gördüm. Havza’daki evde oturuyormuşuz, ablamın küçük bir oğlu vardı, pek severdim, altı yaşındayken ölmüştü. O geldi kolumdan tuttu: “Gel dayı, bahçeye çıkalım” dedi. İşte bak... Çıkıyorum!”

Kolumu bıraktı, ufak adımlarla koşarak gitti.

Ona bu coşkunluğu, bu hudutsuz saadeti içinde hakikati söyleyebilecek cesareti kendimde bulamadım.

Cavit Bey, bütün koğuşa, çıkınca nerelere gideceğini, nasıl iş tutacağını anlatıyordu. O zamana kadar hiç ağzına almadığı halde bu akşam birdenbire karısından ve çocugundan bahsetmeye de başlamıştı. Oğlu için “Büyümüştür kerata...” diyor ve karısının ismini söylemeyerek sadece “bizimki” diyordu. Ve bu “bizimki”, bütün mülkiyetiyle “benimki!”. demek istiyordu. Etrafındakilerin yüzündeki alayı fark etmeyecek kadar kendini hülyalarına kaptırmıştı...

Herkes yattıktan sonra da Cavit Bey'in sabahlara kadar- Kuran okuduğunu, dualar ettiğini, hatta uzun uzun ağladığını ertesi sabah mahkümlardan duydum.

Ömrümün en acı saatlerini yaşadım.

Öğleye doğru Cavit Bey işi sezer gibi oldu. Birkaç mahkümun pek açık alayları onun kulağını bükmüştü. Acı hakikatin tesiri, saadetindeki kadar büyük oldu. Yıldırım çarpmış gibi bahçedeki kütüklerden birinin dibine çöktü. Sonra kalktı, sarhoş gibi sallanarak yukarıya, odasına çıktı. Hiç kimse yanına gitmeye cesaret edemiyordu. Felaket, nedense, başkalarında olduğu zaman bile bizi yanından kaçırıyor.

Cavit Bey iki üç gün kendini toparlayamadı. Benim için, “Ondan böyle şey beklemezdim!” dediğini haber aldım, fakat kendimde gidip özür dileyecek kuvveti bile bulamadım.

Li Bu hikâye burada biter. Fakat ben, bununla münasebeti olan başka bir vakayı da şuracığa koymaktan kendimi alamıyorum:

Rapor şakasından bir hafta kadar sonra hapishane müdürlüğüne benim hakkımda bir kâğıt geldi:

“İstanbul müddeiumumiliğine teslim edilmek üzere candarmaya teslimi” deniliyordu.

Sevindim. İstanbul ne kadar olsa daha alışkın olduğum bir yerdi. Arkadaşlarım çoktu. Gelenim, gidenim fazla olurdu. Gerçi Konya’da da yalnız değildim, fakat bu nakil bir değişiklikti ve bana fena gelmedi. Hemen eşyalarımı topladım. Kitaplarımı bir sandığa yerleştirdim, vakit geç olduğu için herhalde yarın gidecektim. O akşam koğuş koğuş dolaşarak tanıdıklara, tanımadıklara, “Hoşça kalın, Allah kurtarsin!..” dedim. Cavit Bey’in odasına gittiğim zaman o hemen yerinden kalktı ve yanıma gelerek elimi sıktı, hiçbir şey olmamış gibi konuşmaya başladı. Dargın ayrılmak istememişti. Bir müddet beraber oturduk. Kendisi İstanbul Hapishanesi'nden buraya geldiği için oradaki bazı nüfuzlu mahpuslara tavsiyeler yazdı, biraz serbest olmak, rahat edebilmek için lazım olan hususi malumatı verdi.

* * *

Ertesi gün akşama doğru candarmalar nizamiye kapısına geldiler. Ben kitap sandığımı evvelce yollamıştım. Kolumda paltomla bahçedeki mahpusların arasından geçtim. Fakirler yavaşça yanıma sokularak beş on kuruş istiyorlardı. Hepsine biraz bir şey uzattım. Ancak tahliye edilenlerin yaptıkları bu cömertlik bana onlarınkine benzer tatlı bir zevk veriyordu. En sonra Cavit Bey'i gördüm. Tekrar elimi sıktı ve ben ona da iki lira verdim... Tahliye edilen mahkümların birçoğu gibi...

Fakat ben tahliye edilmiyordum. Ve trene bindikten sonra candarmanın elindeki sevk kâğıdına bakınca gördüm ki, İstanbul müddeiumumiliğine, Sinop Hapishanesi'ne gönderilmek üzere teslim edilecektim. Bunu okuyunca çöker gibi oldum. Bir deniz kenarında yapyalnız duran bir hapishane gözlerimde canlandı ve içinde bir tek bile tanıdığım olmayan o yalı şehrini düşündüm... “Gurbet hapishanesi!” dedim...

Zorlukları, azapları anlatmakla tükenmeyecek bir yolculuktan sonra Sinop'a geldim... Hapishane ve şehir o kadar fena görünmedi bana... Mahpus her şeye çabuk alışır, mahpus kalender olur...

Fakat geldiğimden on gün kadar sonra Konya'dan aldığım bir mektup beni hem güldürdü, hem de uzun uzun düşüncelere daldırdı.

Mektup Cavit Bey'dendi. İstanbul'a değil Sinop'a gönderildiğimi öğrenince bütün arkadaşların çok üzüldüklerini söylüyor ve şöyle devam ediyordu:

“Kardeşim, size yaptığım büyük fenalığı vicdanıma mazur gösterebilmek için beni affettiğinizi söylemeniz lazım. Size karşı olan hatam büyüktür. Bir müddet için hiddetime yenilmiş, bana yaptığınız o şakadan sonra geceleyin temiz kalple Allah'a dua ederek: “O da bana yaptığı gibi bir şeye uğrasınl..” demiştim. Duamın bu kadar çabuk kabul edileceği ve size bu kadar ağır dokunacağı aklıma gelemezdi... Yaptığım bu kötülüğü bana bağışlayınızl..”$kitap$, 1089) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 6, $kitap$Duvar$kitap$, $kitap$Uzun zamanlar deniz kenarında ve surlar içindeki bir hapishanede kaldım. Kalın duvarlara vuran suların sesi taş odalarda çınlar ve uzak yolculuklara çağırırdı. Tüylerinden sular damlayarak surların arkasından yükseliveren deniz kuşları demir parmaklıklara hayretle gözlerini kırparak bakarlar ve hemen uzaklaşırlardı.

Bir mahpusu dünya ile hiç alakası olmayan bir zindana kapamak ona en büyük iyiliği yapmaktır. Onu en çok yere vuran şey, hürriyetin elle tutulacak kadar yakınında bulunmak, aynı zamanda ondan ne kadar uzak olduğunu bilmektir. On adım ötede en büyük hürriyetlere götüren denizi dinlemek ve sonra aradaki kalın kale duvarlarına gözleri dikerek bakmaya, denizi yalnız muhayyilede görmeye mecbur kalmak az azap mıdır? Bahçede insanın ayakucuna inerek ekmek kırıntılarını toplayan ve aynı hürriyetsiz topraklarda sağa sola adım atan bir kuşun bir kanat vuruşuyla bu duvarları aşarak serbestliklerle kucaklaşmaya gittiğini görmektense, nefes almaktan başka hürriyeti hatırlatacak hiçbir şey bulunmayan bir yerde kapanmak daha iyi değil midir?

Fakat benim kaldığım hapishanede her şey, her ses, hürriyeti gözlerin önüne kadar getirmek, sonra birdenbire çekip götürmek için yapılmış gibiydi. Surların üstünde büyüyen ufak ağaçlar, yosunlu taşlardan aşağı sarkan sarı çiçekler bir bahar havası içinde eli kolu bağlı olmanın bütün acılarını içime dökerdi. Uçsuz bucaksız gökte bir kuğu gibi ağır ağır yüzen küçük beyaz bulutlar benden bir tek teselliyi, unutmayı alırlardı.

Ve burada konuşulan şeyler hep eskiye, dışarıya ait şeylerdi. Sanki hiç kimse buraya girdikten sonra yaşamıyor, yahut hafızası bunu zapt etmiyordu. Buradaki hayattan bahsetmek lazım gelince de o kadar isteksiz anlatılırdı ki, insanda, söyleyene azap veren bu şeyleri susturmak arzusu uyanırdı.

Yalnız kır saçlı bir mahpus bana hapishaneye ilk geldiği senelere ait bir vaka anlattı. Belki bunu ona sıkılmadan anlattıran, içeriden ziyade dışarıya ait olmasıydı. Bu, yarı kalmış bir firar hikâyesiydi.

Yalnız daha evvel hapishanenin duvarlarından bahsedelim:

Avlunun dört tarafını çeviren surlar kara tarafında kalın ve birbiri arkasına birkaç taneydiler. Bir zamanlar burası şehrin iç sarayıymış ve şimdi sarı yüzlü, sakallı ve dünyadan uzak zavallıların dolaştığı bu bahçede asırlarca önce genç cariyeler, belki aynı hürriyet aşkıyla gözlerini yukarı çevirip denizi dinleyerek, dolaşırlarmış. Bu kalın surlar onları hem yabancı gözlerden, hem de düşmandan korumak için yapılmış.

Şimdi yer yer çöken ve üzerlerinde biten bin türlü ot altında taşları görünmez olan bu duvarların garp köşesindeki kısmının yıktırılmasına başlanmıştı. Buraya yeni münferit daireler yaptırılacağı söyleniyordu.

Bir gün yukarıda söylediğim kır saçlı mahpusla birlikte bu yıktırılan duvarı seyrediyor, kazmayı vurdukça parça parça aşağı dökülen harçlara bakıyorduk. Sekiz metre kadar geniş olan surun yıktırılması epey uzun sürüyordu ve dış bahçenin bu tarafına gelmelerine müsaade olunan emniyetli yahut eski mahpuslar, uzun seneler içinde pek bol olarak görülmeyen bu “eğlenceyi” sabahtan akşama kadar oturup seyrediyorlardı.

Duvar yarı yarıya yıkılmıştı ki, benim yanımda sesini çıkarmadan duran kır saçlı mahpus yavaşça kulağıma eğildi:

“Bir zamanlar ben bu duvardan kaçacaktıml” dedi.

Merakla yüzüne baktım. O, bahçenin bir kenarındaki kuru ayva ağacına doğru yürüdü. Yan yana çömeldik, gözlerini parça parça aşağı düşen duvardan ayırmadan anlattı:

“Dokuz sene evvel, yeni hapse düştüğümün birinci senesinde bu duvarların dibinde ahşap dükkânlar vardı. Bazı mahpuslar orada marangozluk, oymacılık, kuyumculuk yapar ve çıkardıkları işleri dışarıdaki komisyonculara vererek limana gelen vapurlarda sattırırlardı. Biz de, cürüm arkadaşımla birlikte, evimizden beş on kuruş getirterek şu şimdi yıkılan duvarın önündeki bir dükkânda çalışmaya başladık. Sessiz insanlar olduğumuz için müdür bizi koruyordu. Biz de kârımızdan ona üç beş kuruş ayırıyorduk. Fakat ne bu iş, ne de kazanç bize dışarısını unutturamıyordu. Düşün! İkimiz de yirmi iki yaşındaydık. Dışarıda ele avuca sığar şey değildik. Bir orospu kadın yüzünden vukuat yapıp içeri düştüğümüz zaman, burada birkaç günden fazla kalacağımızı aklımız kesmiyordu. Fakat cezamız tasdik olup on beş sene yüklendikten sonra aklımız başımıza geldi. Daha doğrusu aklımız başımızdan gitti. Ama ne yaparsın? Dört taraf dört duvar. Belki af çıkar; cezasını sonuna kadar yatan kaç kişi var ki?.. diye kendimizi avutmaya çalıştık.

“Bir gün dükkânın bir köşesinde tutkal kaynatıyorduk. Çanağın altına sürdüğüm odun, duvarın taşına çarptı. Bana, taş yerinden oynar gibi geldi. Hemen ateşi ve çanağı oradan kaldırdım, taşın soğumasını beklemeden yapıştım. Azıcık kireç döküldükten sonra, koca bir tepsi ekmeği kadar büyük olan taş yere düştü. Eğilerek içeri baktım. Gözlerime inanamayacaktım: Uzakta, ta ileride dar bir ışık görünüyordu. Hemen arkadaşımı çağırdım. O da yere yatarak bakmaya başladı. Sonra bana dönüp:

““Bu delikten dışarı çıkmak zor olmasa gerek, hemen kaçalım!” dedi.

“Ben kendisine “düşünelim” diye cevap verdim. Acemilik etmeye gelmezdi. Akşama kadar iş göremedik, bir içeri, bir dışarı dolaştık.

“Bazı geceler, iş çok olursa, gardiyana beş on kuruş vererek dükkânda kalmak mümkündü. Gardiyan, koğuş yoklamasında bizi mevcut gösterirdi. O akşam düdük çalıp herkes koğuşlarına giderken Arap gardiyanın eline bir yirmi beş kuruşlukla bir tutam esrar sıkıştırdık. O da, “Hapishaneden banker olup çıkacaksınız ellaleml” diye yârenlik ederek gitti. Gece oluncaya kadar ceviz takozlarını keserle yontup sözüm ona sedefli nalın yaparak vakit geçirdik.

“Yatsıdan sonra lambayı köşeye çekerek taşı oradan aldım, arkadaş pencereden nöbetçi gardiyanı gözlüyordu. Kâfir Arap her sefer esrarı çekince bir köşede uyur kalırdı, ama bu sefer domuzuna dolaşacağı tutmuştu. Ben delikten içeri süzüldüm. Gözüm öbür baştaki delikteydi. Ay ışığı olmadığı için orası şimdi koyu yeşil bir fener gibi parlıyordu. Biraz daha sürünerek ilerledim. Sırtım taşlara dokunuyor, enseme kireçler dökülüyordu. İki adam boyu kadar gittikten sonra birden ferahladım. Elimle iki yanımı, üstümü yoklayınca geniş bir yerde olduğumu anladım, yine yoklaya yoklaya doğruldum.

“Burası üç adım eninde, üç adım boyunda bir yerdi. Başımı eğerek ayakta durabiliyordum. Duvara dayanarak solumaya başladım. Sürünürken oldukça yorulmuştum. Böylece biraz bekledikten sonra dükkân tarafında bir patırtı oldu ve delik karardı. Önce korktum, sonra baktım bizim oğlan geliyor. Sanki bu yerin dibindeki delikte bizi duyacaklarmış gibi, yavaş sesle:

““Arap gardiyan uyudu mu ki?” diye sordum. Yattığı yerde ilerlemeye çalışarak:

“Öyle olmalı, yarım saatten beri dolaşmaz oldu!” dedi. O benden daha zor sürünebiliyordu. Nihayet benim durduğum yere geldi, hemen:

““Burası ne biçim yer?” diye sordu. Sonra ellerini duvarda gezdirerek söylendi:

““Viyy, her yanlar da yaşl”

“Elimle onu aradım, parmaklarıma meşin bir torba dokundu. O zaman ne diye zor zoruna sürüklenebildiğimi anladim.

“Gündüzün acele ile bu torbayı bulmuş, belli etmemek için yalnız kendi tayınlarımızı içine koyarak saklamıştık. Belki bir gün, iki gün insan yüzü göremeyecektik...

“Ben bunu unutmuştum bile, arkadaş unutmamış ve beraber getirmiş. O da biraz dinlendikten sonra:

““Haydi bakalım, dayan! dedim. Bu sefer o öne düşerek şimdi daha yakına gelen deliğe doğru ilerlemeye başladı. Ben de yere uzanarak arkasından gitmeye hazırlandım. Önümdeki, birdenbire durdu:

““Buradan geçilmez!” dedi. Başı deliğe yaklaştığı için, dışarıda, kalenin üstünde dolaşan candarmanın duymasından korkuyor ve yavaş konuşuyorduk. Sonra, sesi taşların ve kendi elbiselerinin arasında boğulmaktaydı. Ben kalktım; o geri geri sürünerek geldi.

““Delik birdenbire darlaştı. Bir taş var, onu söktürmek lazım. Ondan sonrası yine ferahl” dedi.

“O sıkıntılı yolu bir daha geçerek dükkâna döndüm. Bahçeyi bir güzel dinledim: Ne ayak sesi, ne de Arap'ın öksürüğü duyulmuyordu. Lambayı biraz açtım. Sandığın içinden bir keski ile bir çekiç alarak geri döndüm.

“Ondan sonra sırayla deliğe girip çalışmaya başladık. Ses çıkarmamak için çekici hiç kullanmıyor, yalnız keskiyle taşın etrafındaki harçları dökmeye, taşı oynatmaya çabalıyorduk. Bizi dışarı atacak olan deliğe yarım adım bile yoktu. “Bir şu taş düşse” diyordum.

“Gözüm karanlığa alıştığı için dışarısını seçebiliyordum. Karşımda öteki surun taşları vardı. Fakat bu surlar pek harap olduğu için aralarından geçmek kolaydı. Kasabadaki oğlanlar bile kuzularını alıp burada yayarlardı. Bu vakadan sonra hepsini tamir ettirdiler.

“Böylece her birimiz üç dört kere girip çıktık. En son ben girmiştim. Yarım saat kadar uğraştıktan sonra taş, bir sürü sıva ile beraber, önüme yuvarlanıverdi. Sevincimden deli gibi oldum. Arkada sesleri duyan arkadaşım da sabırsızlanıyordu. Ellerimle sımsıkı sarılarak taşı geri geri getirdim. Onu bir kenara iter itmez deliğe doğru atıldım.

“Fakat ben bu işle uğraşırken hiç dışarı doğru göz atmamıştım; deliğe yaklaşınca ne bakayım: Şafak sökmüş bile.

“Başımı yavaşça uzattım ve elli adım kadar ötedeki kalede nöbetçi candarmanın gölgesini gördüm.

“Tere gömülüvermiştim. Ağır ağır geriye döndüm ve:

““Yazık, kaçamayızl..” dedim.

“Arkadaşım evvela güldü ve deliğe kendisi girdi. Fakat biraz sonra o da geldi. Karşı karşıya durduk, artık gözlerimiz birbirimizi seçiyordu.

““Bu akşam geçti, başka bir akşam inşallahl” dedim.

“Fakat bu kadar yaklaştıktan, hatta serbestliğin içine böyle başını uzatıp baktıktan sonra insana geri dönmek pek zor geliyor. Arkadaş başını salladı:

“Baska akşamı falan yok, bu akşam gideriz!” dedi.

““Artik bu akşam kalmadı, bugün diye konuşl”

““Peki, bugün gideriz”

“İlkönce ben de geri dönmeyi ister değildim, fakat bunun lazım olduğunu ona anlatırken onu değil kendimi kandırdım. En sonunda sözlerime o kadar inanmış ve kendimi o kadar korkutmuştum ki:

“Sen istersen git, ben kalırım, candarma kurşunuyla geberecek halim yok!” diye bağırdım, hızla geriye dönüp dükkâna doğru sürünmeye başladım. O arkamdan bağırdı:

““Ülen gitme! Candarmanın gözünü avlar, daha ortalık adamakıllı aydınlanmadan otların arasına sine sine gideriz”

dedi.

“Fakat benim yüreğim, kör olası bir korku, bir can korkusu ile öyle yaman atmaya başlamıştı ki, üstümü başımı yırta yırta kendimi dükköna zor fırlattım ve taşı eski yerine kapatarak sabahı ve koğuşların açılmasını bekledim.

“O gün kuşluk vakti iş meydana çıktı. Gardiyanlar, candarmalar dükkâna doluverdiler. Ben yarı korkudan, yarı şaşkınlıktan aptala dönmüştüm. Taşı çektiler, delik meydana çıktı. Eğilip bakınca öbür baştaki delik, bu sefer kocaman olarak görünüyordu. Yol bomboştu... Bir candarma mavzerini uzatarak iki sıkı attı. Kurşunların karşı surlara vurdukları duyuldu. Hemen, bütün dükkânları boşalttılar. Duvarlar muayene edildi, bizim arkadaşın kaçtığı delik iki yandan ördürüldü ve bir daha böyle dükkân açmak falan yasak edildi.

“Ben çok dayak yemedim. Kendim kaçmadığım için hapishane müdürü, karakol kumandanı, hatta müddeiumumi halime acıdılar. Fakat keşke dayaktan öldürselerdil..”

Kır saçlı mahpus bir müddet sustu. Yarı kapalı gözleri bir hayali kovalıyor gibiydi. Başını bana çevirmeden, küfrediyormuş gibi keskin keskin:

“Ah... ne enayilik ettim!” dedi, “ne enayilik ettim! Bir candarma kurşunu on beş seneden daha mı kötü sanki? Bir korku yüzünden gençliğimi yok ettim.”

“Halbuki o... kim bilir şimdi nerelerdedir? Bir daha buralarda görünmedi. Herhalde uzak bir memlekette, kendisini tanımayanlar arasında yerleşti, akıllı uslu adam oldu... Belki çoluk çocuğa da karışmıştır. İstesem ben de onunla beraber olabilirdim. Fakat bir dakikalık korku... O kahrolası korku...”

Çenesinin adaleleri gerilmişti. Hayatımda kendisini bu kadar istihkar" eden, kendisine bu kadar kızan insan görmedim, her gün üst üste yığılarak müthiş bir kin halini alan bu nefret dudaklarından çıkarak bir tükürük halinde kendi korkaklığının yüzüne fırlatılıyordu.

Karşıda ameleler duvarı iyice alçaltmışlardı, ikimiz de ayağa kalkarak o tarafa yürüdük. Tam bu sırada gürültüyle birkaç taşın yuvarlandığı duyuldu.

Ameleler geri fırladılar. Yanımdaki gülümsemeye çalışarak:

“O benim söylediğim boşluğa geldiler galiba, duvarın tam orta yerindeki boşluğa... Ben o zamandan beri çok düşündüm, ama bunun ne diye yapıldığını bulamadım. Kim bilir, eski zamanlarda burada duvar içinde yollar, kapılar mı vardı?” dedi.

Ameleler bu sefer taşların düştüğü deliğe yaklaşmışlar, içeri doğru bakıyorlardı. Birkaç taşı daha ellerine alıp bir kenara koyduktan sonra birdenbire, yüzlerinde elle tutulabilecek bir dehşet ifadesiyle, doğruldular...

Etrafta bulunanlar ve bunların arasında kir saçlı mahpusla ben, o tarafa yürüdük; artık bir metreye kadar inmiş olan duvara tırmanarak deliğe yaklaştık. Herkes halka olmuş, ses çıkarmadan, aşağı bakıyordu. Bunları aralayarak biz de sokulduk ve gözlerimizi oraya çevirdik...

Elime birisinin yapıştığını, sımsıkı tuttuğunu ve sinirli sinirli titrediğini hissettim.

Orada, binlerce seneden beri güneş görmemiş olan rutubetli taşların üstünde bembeyaz bir insan iskeleti uzanıyordu.

Çoğu birbirinden ayrılmış olan kemiklerin ayak ucunda bir çift eski kundura, yanı başında meşin bir torba vardı.

Başımı kaldırarak yanımdakine baktım. O hala elimi tutuyor ve sinirli sinirli sıkmakta devam ediyordu.

Yüzü sapsarıydı ve bu yüzde, henüz ölümden kurtulanlarda görülen şaşkın bir hayata sarılış vardı...

Tekaiit olduktan sonra karisinin memleketi olan Ege Denizi kıyılarındaki bu kasabada ufak bir dükkân açıp tuhafiyecilik yapmak istedi. Pek becerikliydi. Balkan Harbi'nde yaralandıktan sonra da bir kere istifa ederek askerlikten ayrılmış, Üsküdar'da Uncular Sokağı'nda ufak bir yağ ve sabun dükkânı açmıştı. O zaman üç ayda işini o kadar ilerletti ki, karşı sırada daha büyük bir mağaza tutarak oraya taşındı. Fakat seferberlik çıkınca işler karıştı, tekrar askere istediler. Bir hastalık bahane ederek gitmemenin imkânını bulmak üzereydi; karısı tutturdu, “İlle beli kılıçlı zabit isterim, ben yağcı karısı olayım diye sana varmadım!” dedi. O da sesini çıkarmadı. On sene, Çanakkale'den Afyonkarahisar'a kadar birçok yerlerde, cephe gerisi hizmetinde olsa bile, epeyce yıprandı. Bu sefer tekaüt olduğu zaman saçları adamakıllı beyazlanmıştı.

Elindeki birkaç yüz lira ile açtığı tuhafiyeci dükkânı ilk zamanlar oldukça iyi işliyor, yani kendisini, karısını ve iki çocuğunu geçindiriyordu. Mahalle arasında ufak bir meydana bakan ve adı tuhafiyeci dükkânı olmasına rağmen içinde kınadan gazyağına, çorap ipliğinden defter ve kaleme kadar her şey bulunan bu basık yerin önü, akşamları, topukları aşınmış takunyalı ve saçları otuz örgülü kızlarla, elinde bir gaz şişesiyle bekleyen ve birbiriyle kavga eden yalınayak oğlan çocuklarıyla dolardı. Yüzer paralık, beşer kuruşluk alışverişlerini ettikten sonra yollarda yarım saat eğlenerek evlerine giden bu çocukların akını bitince, dükkânın önüne iskemlesini atar, çeşmeden dönen ve testiyi taktıkları kollarının mukabil tarafına 45 derecelik bir zaviye ile meyleden biraz daha büyük çocukları ve camiye akşam namazına giden ihtiyarları seyrederdi. Bu mahallede oturan bir iki memur, geçerken onunla birkaç laf atarlar ve o, dükkânını kapayarak bunların en sonuncusuyla beraber evine yollanırdı.

Fakat çocukları yavaş yavaş büyümeye başlamışlardı ve basık tavanlı dükkânın kazancı onları biraz güç geçindiriyordu. Mesela iki seneden beri kendi sırtına bir elbise yaptıramamış, yüzbaşılığından kalma üniformalarını bozdurarak giymişti. Gene bozdurarak ilkmektebin son sınıfına giden oğluna palto yaptırdığı kurşuni pelerinini, bir zamanlar, ağarmamış saçlarının altında ve dik omuzlarında dalgalanır gibi kıvrılan bu şimdi havı dökülmüş kumaşı, sıska oğlunun sırtında gördükçe gözleri yaşarır gibi oluyordu. Balkan Harbi'nden sonra ticarete atılan o eski ve becerikli adam bu değilmiş gibi, vaziyeti bozuldukça çekingen ve şaşkın bir hal alıyordu.

Nihayet kirayı da veremeyerek dükkânı kapattı. İçindekileri eve taşıdı, sonra iki gaz sandığı alarak pazarcılığa başladı.

“Kasabaya birer saat uzaklıkta iki ufak kasabacık daha vardı; birinde salı, birinde perşembe günleri pazar kurulurdu. Kendi kasabalarının pazarı da cumartesiydi. Haftanın bu üç gününde dükkândan kalan ufak tefek mallara, şube reisligi yaptığı zamanlar yanında yazıcı olarak bulunmuş olan ve buranın büyükçe tüccarlarından sayılan bir gençten veresiye aldığı şeyleri de katarak bir köşede ufak bir sergi açıyor;$kitap$, 1423) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 7, $kitap$Pazarcı$kitap$, $kitap$heybelerini bir kenara bırakan ve çekişe çekişe pazarlık eden köylü kadınlara hafif ve hala tatlı sesiyle beğendirmeye çalışarak, makara, sakız, düğme, gelin teli satıyordu. Öbür kasabalara gitmek için, yalnız o günlere mahsus olarak kiraladığı bir eşeğe, içerisine bütün o çorap kutularını, iplik çilelerini, kına torbalarını doldurduğu iki gaz sandığını yükler, güneş doğmadan yola çıkarak erkenden, pazarı olan kasabaya varirdi. Orada kendisine pek hürmet eden bir helvacıdan genişçe bir kapı kanadı alarak kaldırıma yatırır, kapının dışarıda boşta kalan kısmını taşlarla besler, sonra onun üzerine çeşit çeşit kutuları açardı. Kışın yağmur bastırıp bunları yarı ıslak toplayarak bir dükkâna sığındığı, yazın göğsü bağrı açık, ak saçları ter içinde, yanı başında bir kâğıtta duran kirazlardan ağzına birkaç tane atıp serinlemeye çalıştığı olurdu.

Akşama doğru köylüler “aksata'yı bitirip eşeklerini öne katarak yola düzüldükleri ve güneş fersiz ve eğri ışıklarıyla gözleri kamaştırır olduğu zaman, o, yarı kapalı gözlerle en tatlı meşguliyetine; hatıralarıyla oynamaya başlardı. O zaman ta mektep sıralarından, Harbiye'nin arka duvarından atlayıp kaçarak Beyoğlu'nda çapkınlık etmekten başlayan ve Anadolu ve Rumeli'nin küçüklü büyüklü birçok şehirlerinde, köylerinde dopdolu geçirilen bir hayat, gözlerinin önünde inanılmayacak kadar canlı bir resmi geçit yapardı.

Halinden şikâyetçi olan ve bulunduğu vaziyete asla alışamayan bütün insanlarda olduğu gibi onun da muhayyilesi, kendisini bile şaşırtan bir mükemmellikle işliyordu. Kafasının içinde, kâh Arnavutluk'ta sarp bir kayanın üzerindeki kaleden bulanık vadinin görünüşü; kâh Yalvaç'ta nişanlanıp sonra dedikodu yüzünden ayrıldığı ve bu yüzden uzun zaman içkiye vurduğu tüfekçi ustasının kızı; kâh İstanbul'un o zamanki levantenlere mahsus eğlence yerlerinden birinde Rum kızları ve kendisi gibi izinli arkadaşlarla geçirdiği bir âlem; kâh bir azgın yağız at; bir muharebe meydanı; hülasa elli senelik ömrünün her safhasından, bazen pek ehemmiyetsiz, bazen hayatının gidişini değiştirmiş bir parça diriliyor, hem de dün olmuş gibi canlı, vuzuh içinde ve tesirli olarak yeniden yaşıyordu.

Eşeğini önüne katıp, alışverişin bıraktığı on beş yirmi lirayı cebine atarak sarp ve büyük bir tabiatın bütün güzelliğini toplayan yollardan kendi kasabasına dönerken bile, bu hatıralardan ayrılmazdı. O kadar bugünden uzak, o kadar eski hayatının içinde yaşıyordu. Yanı başında onunla beraber eşeklerini önlerine katan ve harıl harıl alışveriş lafı eden Alanyalılar, önünde yırtık pabuçlarını sürüye sürüye giden ve toplayabildikleri sadakaları torbalarına doldurup sırtlarına vuran profesyonel dilenciler, daha birçok köylüler, naneyağcılar, bir yaylı araba ile geçen manifaturacılar, ortalığı toza bulayan bir otomobille yoldakileri iki yana fırlatan zeytinyağı fabrikatörleri ona, tanımadığı, yeryüzünde bulunduğunu bile bilmediği bir memleketin adamları gibi yabancı, uzak, sis içinde görünüyorlardı.

Bir gün, bir vaka onu bugünden alarak eski hayatının ta ortasına, bütün romantikliği ve acayipliği ile muhayyilesinin dünyasına götürdü. Böylece hayatının son ve güzel hadisesini yaşadı, fakat bu, aynı zamanda onun her şeyinin sonu oldu:

Gene böyle grup halinde pazardan dönerlerken, dar bir boğazda, fundalıkların arasından üç silahlı göründü. Etrafındakilerin şiddetli korku nöbetleri geçirdiklerinin, telaşla kaçacak yer aradiklarinin farkına bile varmayan eski zabit, “Soyununl” diye bağıran boğukça bir sesle kendine geldi. Derhal eli ceketinin iç cebine gitti. Pazardaki alışverişin bıraktığı yirmi iki lira buradaydı ve bu bütün sermayesinin yarısından fazlasıydı.

Birkaç haftadan beri ağızlarda, karı meselesi yüzünden dağa çıkan ve birkaç köy basan bir eşkıyanın lafı dolaşıyordu; fakat bu sıkı zamanlarda onun böyle yol kesecek kadar ileri gideceği, her şeyden kuşkulanan Aksekili aktarların bile aklına gelmemişti. Üzerlerine dikilen silahların karşısında herkes süratle soyunuyor ve çeşit çeşit elbiseli adamların yerinde beyaz çamaşırlı ve titreşen şekiller kalıyordu. Eşkıyalardan biri uzakta ve silahı elinde bekledi, öteki ikisi yolcuların yanına gelerek yerdeki elbiseleri karıştırdılar, bütün paraları ve saatleri aldıktan ve elbiselerden de kendilerine üç takım seçtikten sonra, bir köşeye birikmiş bekleyen pazarcıların yanına giderek ağızlarının içini, avuçlarını muayene ettiler ve parmaklarından gümüş yüzükleri söküp aldılar.

Akşamın alacakaranlığında, ağaçların yukarıdan doğru gelen uğultusuyla derenin aşağıdan gelen şarıltısı arasında bu beyazlar yığını ve onların arasında, çamaşırlarından daha beyaz kalmış kolları ve seyrek beyaz saçlarıyla eski zabit hiç de gülünç olmayan bir manzaraydı. Dudaklarının kenarı acı acı bükülmüştü, kâh eşkıyaların karıştırdıkları gaz sandıklarının altında öteye beriye dönen eşeğe, kâh gözleri patlayacakmış gibi dışarı fırlayan Alanyalı manifaturacıya bakıyordu.

Eşkıyalar işlerini bitirdikten sonra bunlara üstlerini giymelerini söylediler. Ondan sonra silahlarını doğrultarak:

“Hadi bakalım, marş!” diye bağırdılar. Herkes ağır ağır ve adeta ayakları gitmek istemeyerek yürüyordu. Geride durup bekleyen eşkıyanın, çete başının önünden geçerken hepsi korkudan önlerine bakıyorlardı. Kafilenin en sonunda giden eski zabit başını kaldırarak orada, yarı adam boyu yüksekliğinde bir taşın üstünde silahına dayanmış duran adama uzun uzun baktı, merakla baktı ve sonra gözlerini ileri çevirerek yürümeye başladı. Fakat eşkıya birdenbire bulunduğu taştan atlayıp onu kolundan yakaladı, kendine çevirerek, gitgide koyulaşan akşamın içinde hayretle baştan aşağı süzdü. Sonra, elleri yanına çekilmiş, gözleri hüzün içinde:

“Beni tanımadın mı bey?” dedi.

O baktı, bu zayıf, sinirli, kırmızımtırak gözlü yüze dikkatle baktı, sonra omzundan tutarak yavaş sesle:

“Tanıdım, sen şey değil misin?” dedi ve onun ismini söyledi. Bu karşısındaki, kendisi bir zamanlar Çanakkale'de divanıharp azasıyken, askerden kaçan, sonra bir gece yarısı kapıya gelip:

“Aman bey, beni kurşuna dizdirme, ben teslim olacagim!” diye yalvaran, bu taraflı bir neferdi. O zaman divanıharpte onu kurtarmış, sonra da bir ay kadar yanına emirber! almıştı. Namuslu bir çocuk olduğu halde çok sinirli ve ataktı. Ufak bir laf için arkadaşları ile boğaz boğaza girerdi. Bu yüzden yanında fazla alıkoyamayarak karargaha göndermiş ve o zamandan beri bir daha adını bile duymamıştı.

Öteki hemen arkadaşlarını çağırarak eski zabiti onlara tanıttı, elini öptürdü. Aldıkları parasını geriye verdikten sonra, onun birkaç misli daha da para verdiler. Eski neferin:

“Vah beyim, siz bu hallere mi geldiniz!” derken gözleri yaşarıyor gibiydi. Kendisinden bahsederken:

“Ne yapalım beyim, bir namus meselesi yüzünden başımıza bu işler geldi. Eh, aç da durulmuyor, Allah taksiratımızı affetsin!” dedi. Zabiti en çok sarsan şey, eski neferinin tavırlarıydı. Hiçbir zaman kendisine karşı eski muamelesini değiştirmiyor, elleri yanında, adeta bir iş buyurmasını bekliyordu. Öteki iki kişi de biraz geride ve elleri göbeklerinde bekliyorlardı. Biraz daha konuştuktan sonra:

“Hadi beyim, geç kaldın, bizi gönülden çıkarma, duanı bekleriz!” diyerek onu gönderdiler.

Eski zabit, ormanın yukarısından gelen uğultusu ile derenin aşağıdan gelen şarıltısı arasında, gözleri karşı yardan doğru çıkan ayın ilk ışıklarında, ağır ağır yürüyordu. İçerisi bu dereden çok daha büyük birtakım nehirlerle dolup boşalyor, kâh gülüyor, kâh gözleri yaşarıyordu.

Fakat kasabaya gelenler hemen meseleyi karakola haber vermişlerdi. İçlerinden biri bunun geriye kalıp eşkıyalarla uzun boylu görüştüğünü de saklanıp seyretmiş ve candarmalara bildirmişti. Şehre girerken yakalayıp ifadesini almaya götürdüler. Üzeri arandığı zaman çıkan paralar ve biraz perişan gözleri, şüpheleri büsbütün arttırdı. Eşkıyalarla sözlü olduğu, onlara habercilik ettiği iddiasıyla tevkif edildi. Tahkikat ilerleyince meselenin meydana çıkacağı muhakkaktı, fakat buna vakit kalmadan o, tevkifinin yirminci günü, ömrünün o belki en geniş gününü kovalayan bu dar günlere tahammül edemeyerek hapishanede öldü.

Sivri damın üzerinde, keskin bir koku dağıtan yaş tahtalara keseri vuruyor, bir taraftan da batıya doğru inmeye başlayan güneşi gözlüyordu. Ağustosun sonuna yaklaştıkları için mal sahibi çatının çabuk örtülmesini istemişti. Yağmurlar başlar diye korkuyordu. Bunun için sekiz kişi iki gündür hep çatıda uğraşıyorlardı.

Öğleyin şöyle on dakika dinlenip biraz ekmekle yarım karpuz yemiş, hemen işe başlamıştı. Böyle yüksekte (apartman beş katlıydı) ve yarı yatmış, yarı ayakta durarak yaş tahtalara abanmak ve mütemadiyen başının üst tarafında keser sallamak insana sersemlik, hatta baş dönmesine benzer bir şey veriyordu.

Bir akşam olsa, bir eve gitse, bir arkaüstü yatsa ve karısıyla küçük kızına şöyle göğsünü kabarta kabarta bir bağırip çağırsa!..

Mal sahibi karşı apartmanda oturuyordu (orası da kendi malıydı). Onun için burada bağırmak değil, hızlı bile konuşamıyorlardı. Herif bazen pencereyi açıp göbeğini kenara dayayarak saatlerce baktığı ve ara sıra, “Orasını iyi kapat!” yahut, “Lakırdıyı bırakalım!” diye emirler verdiği için işçilere, o olmadığı zaman da devam eden bir çekingenlik gelmişti. Sessiz sessiz çalışıyorlardı.

Birdenbire irkildi. Etrafına bakınırken ilerideki sokak başında küçük bir küfecinin iki kat olmuş geldiğini gördü.

İçi, safrası kabarmış gibi allak bullak oldu. Eliyle yarı çivilenmiş tahtalardan birine yapıştı, aşağıya doğru dikkatle bakmaya başladı.

Küfeye yükletilen eşyanın altında, ayakları sokağın bozuk taşlarına yapışıkmış gibi adımlar atarak ilerlemeye çalışan küçük hamal kendi oğluydu.

Bir gün iş bulup on gün bulamadığı sıralarda, onu, zaten sebebini anlamadan iş olsun diye gönderdiği mektepten almış, bir daha göndermemişti.

Bir karısı ve bu oğlundan başka iki de kız çocuğu vardı. Ayın en çok on gününde aldığı en çok altmışar kuruşla bunları doyuramıyordu. Küçük oğlan ufaktan çalışmaya başlamalıydı.

Ucuzca bir eski küfe aldıktan sonra onu pazarlara gönderdi ve çocuk gününe göre yirmi yirmi beş kuruşa kadar kazanıp getirmeye başladı. Büyüdükçe belki beş on kuruş daha fazla da çıkarabilirdi.

Fakat bu sefer fena yüklemişlerdi. Alnına güneş vurdukça terlerin parıldadığını o buradan görebiliyordu. Çocuğun yanında giden uşak kilikli bir adam ara sıra ona durup bir şeyler söylüyor, galiba “Yürüsene bel” filan diyordu.

Yaklaştıkları zaman küfenin içinde neler olduğunu da seçmeye başladı. Bir sürü şişelerin arasında irili ufaklı konserve kutuları vardı, renkli kâğıt kuşaklara sarılmış teneke kutular. Ve sonra şişeler, uzun, kısa, tıknaz, fıçı biçiminde, huni biçiminde, dar boğazlı, şiş gerdanlı ve içinde beyaz, yeşil, vişne rengi ve kan rengi sular bulunan birçok şişeler. Çocuk bu ağır yüklerin altında yıkılacak gibi yürüyordu.

Çocuğun yanında yürüyen adamı tanıdı: Apartman sahibinin uşağıydı. Herhalde bu akşam karşıda ziyafet olacaktı. Bu içkiler, bu çeşit çeşit balık ve konserve kutuları bunu gösteriyordu.

Küfeci ve uşak karşı apartmanın kapısına geldiler. Çocuk ufacık elleriyle duvara tutunarak bir ayağını merdivene attı.$kitap$, 960) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 8, $kitap$Apartman$kitap$, $kitap$Babası yukarıdan bu ayağın pazılarının nasıl titreye titreye gerildiğini gördü. Fakat çocuk öteki ayağını bir türlü kaldıramıyordu. Yük herhalde çok ağır olacaktı. Uşak canı sıkılmış bir tavırla ve eli arkada seyrediyordu. Çocuk bir hamle daha yaparak o basamağı ve aynı güçlükle öteki üç basamağı çıktı, kapıdan içeri girdi.

Babası yukarıda adeta nefes bile almayarak bekliyordu. Ustabaşı damın öbür ucundan:

“Hey... durma!” diye bağırdı. Silkinerek, keseri başının üzerindeki tahtalara vurmaya başladı. Fakat aklı hep arkada, karşı apartmandaydı. Ara sıra gene durarak dinliyor, fakat kalbinin gümbürtüsünden başka bir şey duymuyordu. Biraz sonra, keser seslerinin arasında, kulağına şangırtıya benzeyen bir ses geldi. Durdu, geriye ve aşağıya doğru eğilerek dinlemeye başladı. Karşı apartmanın içinde kalın bir ses bağırıyordu. Fakat söylenen sözleri anlamak mümkün değildi. Ara sıra ince bir vızıldanma kulağına gelir gibi oluyordu. Biraz sonra sesler kapıya yaklaştı.

Yukarıdaki adam büsbütün eğilerek bakmaya başladı. Kapıdan, önce oğlu çıktı. Hıçkıra hıçkıra ağlıyor ve bir eliyle küfesini ipinden tutup sürüklüyor, öteki eliyle de sağ dizini ovuşturuyordu. Bu ayağı kan içindeydi.

Arkasından uşak göründü. Çok kızgındı:

“Haydi bakalım, çek arabanı!” diye çocuğa bağırdı.

Çocuk büsbütün ağlamaya başladı. Bu arada anlaşılmaz bir şeyler söylüyordu. Öteki hızla bağırdı:

“Defol ulan! Senin yüzünden ben de laf işittim! Taşıyamayacaktın da ne diye yüklendin...”

Çocuk yine bir şeyler mırıldandı. Uşak:

“Pamuk yükletecek değildik yal..” dedi.

Çocuk gözlerini silmeye başlayarak:

“O kadar yerler dolaştırdınız, paramı verin hiç olmazsal” diye yalvardı.

Öteki omuzlarını silkti:

“İki şarap şişesi kırıldı, yüz ellişerden üç lira... Bir de para mı istiyorsun?” diyerek apartmanın köşesindeki ufak kapıdan içeri girdi. Çocuk hala orada duruyor ve uuuf, uuuf... diye ağlıyordu. Ayağından sızan kanlar apartmanın önündeki beyaz parkeleri kırmızıya boyamıştı.

Babası yukarıdan donmuş gibi bakıyor, bir şey söyleyemiyordu. İşe karışır ve çocuğun kendi oğlu olduğu anlaşılırsa mal sahibinin kendisini kovacağını zannediyordu. Öyle ya, “Çocuğu niçin ağlattınız?” yahut, “Çocuğun parasını verinl..” demeye kalksa derhal defedilirdi. İşinden ayrılıp aşağıya da gidemezdi. Zaten bunları bu anda hiç düşünmüyordu. Yalnız aptal gözlerle aşağıya bakıyor ve göğsünü parçalayacakmış gibi çarpan kalbini tutuyordu.

Birdenbire karşı pencere açıldı, apartman sahibinin evvela büyük göbeği, sonra kırmızı başı göründü. Dışarı uzanmaya çalışarak gürler gibi bağırdı:

“Heyl.. Zırlamasına pencerenin önündel.. Defolup gitsenel..”

Uşak hemen girdiği kapıdan fırladı.

Küfesinin üstüne oturarak ve yaralı dizine baka baka ağlayan çocuğu omzundan tutarak kaldırmak istedi.

Çocuk bağırıyordu:

“Görmüyor musun bel.. Cam kırıkları dolmuş içine... Uuuf...”

“Haydi git başka yerde ağlal..”

“Beş kuruşumu verinl..”

Penceredeki adam hırsından kıpkırmızı kesilerek bağırdı:

“At şu piçi şuradan be!..”

Uşak, küfeciyi kolundan yakalayarak sürüklemeye başladı. O, küfesini bir eliyle tutuyor ve hıçkıra hıçkıra ağlıyordu. Kalktığı yerde parkeler kıpkırmızıydı ve güneş orasını donuk donuk parlatıyordu.

Çatının üstündeki adam hiç kımıldamadan aşağıya bakıyordu. Gözlerinin içi yanıyor ve beyni karıncalanıyordu.

Yakası boğazına dar geliyormuş gibi bir hisle elini boynuna götürdü.

Çocuk gitmek istemiyordu. Şimdi para filan istediğinden değil, ayağının acısından olduğu yerde kalıyordu. Gözleri penceredeki adama ilişen uşak çocuğu hızla itti, o, küfesiyle beraber yüzükoyun yuvarlandı. Artık ağladığı bile duyulmuyordu.

Çatıdaki adam gözlerinin büsbütün karardığını ve güneş vurmuş gibi beyninin içinde gürültüler olduğunu hissetti. Çatının kenarına dayanan ayakları titriyordu. Yavaş yavaş dizlerinin gevşemeye ve bükülmeye başladığını fark ederek elleriyle başının üst tarafındaki tahtalara tutunmak istedi. Fakat parmakları da gevşemişti ve hiçbir şeye sıkıca yapışamıyordu. Vücudu yaş tahtaların üstünde hafif bir gıcırtı çıkararak ağır ağır kaydı. Çatının kenarına kadar gelip orada bir an takılır gibi olduktan sonra, aşağıya, sokağın ortasına, içi toprak dolu bir çuval gibi boğuk bir ses çıkararak düştü.

Çocuğu kaldırmaya uğraşan uşak onu bırakarak beri tarafa koştu ve penceredeki adam bir şeyden tiksiniyormuş gibi yüzünü buruşturduktan sonra, kanatları hızla vurarak içeri çekildi.$kitap$, 381) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 9, $kitap$Arabalar Beş Kuruşa$kitap$, $kitap$Akşam, caddelerin kalabalık zamanında, köşe başına bir kadınla bir çocuk gelirdi. Siyah bir çarşafa bürünen kadın elleriyle çarşafını yüzüne kapatır, yalnız iki siyah göz, sokağın yarı aydınlığında, parıltısız, önüne bakardı. Çocuk yanında ayakta dururken o çömelir, küçük bir çuvaldan birtakım oyuncaklar çıkarırdı: Bunlar bir değneğin ucuna takılmış bir çift tahta tekerlekti. Tekerleklerin üzerinde, iki yuvarlak tahtanın arasına çivilenmiş dört çubuktan ibaret kameriye gibi bir şey duruyor ve tekerlekler yerde yürütülünce bu kameriye fırıl fırıl dönüyordu.

Oyuncaklar kadının önünde dizilince çocuk bir tanesini eline alıyor, kaldırımda ileri geri götürerek incecik sesiyle bağırmaya başlıyordu:

“Arabalar beş kuruşa... Beş kuruşa... Arabalar beş kuruşal..”

Ve sokaklar tenhalaşıncaya kadar, belki üç dört saat, burada duruyorlardı.

Çocuk sekiz yaşında vardı, fakat ilk görüşte altı yaşından fazla denilemezdi. Zayıf ve miniminiydi. Sonra, hiç durmadan bağıran sesi küçük bir kizin sesi gibi ince ve titrekti. “Beş kuruşa!” derken “ş'lere basıyor ve dudaklarının arasından onları ezerek çıkarıyordu.

Kendisi de annesi gibi hep önüne bakar ve başını kaldırmazdı.

* * *

Bulundukları köşenin biraz ötesinde parlak vitrinli bir tuhafiye mağazası vardı. Büyük kristallerin arkasında türlü göz alıcı renklerde boyunbağları, şık tokalı kemerler, yün kazaklar, eldivenler ve daha birçok, insanlara lazım olan ve olmayan şeyler, geçenlerin yüzüne gülüyordu. Ana oğul bunların önünden geçerken, geçtikten sonra köşelerine yerleşirken, başlarını hiç çevirmemeye gayret ederlerdi. Eger sokağın çamurlu kaldırımlarına akseden ve orayı yer yer parlatan ışıklar da olmasa belki böyle bir mağazanın bulunduğunu bile fark etmeyeceklerdi.

Halbuki gelip geçenlerin çoğu, bilhassa çocuklar, bu parlak camekanların önünde durup, orada bir köşeye, ustaca bir karmakarışıklık içinde yığılmış oyuncaklara gözlerini dikiyorlar, sonra, mahzun bir tavırla yollarına koyulunca karşılarına çıkıveren tahta tekerlekli arabalara dudaklarını kıvırarak ve adeta hayallerinde vitrinden kalan güzel şekilleri bozuyormuş gibi canları sıkılarak bakıyorlardı. Fakat küçük satıcı onların bu isteksizliklerini fark etmez, önüne bakarak kısa aralıklarla bağırırdı:

“Beş kuruşa, arabalar beş kuruşa...”

* * *

Büyücek bir otomobil, mağazanın önünde durdu; içinden süslü ve şişmanca bir kadınla sekiz dokuz yaşlarında, beyaz bereli ve tozluklu, yumuşak lacivert paltolu bir çocuk indi. Beraberce mağazaya girdiler.

Biraz sonra çocuk iç vitrinleri seyrede ede dışarı çıktı, sokağa indi ve oyuncakların olduğu köşeye bakmaya başladı. Tam bu sırada küçük satıcının sesi işitildi.

Başını çevirip baktı, sonra koşarak o tarafa gitti, siyah çarşaflı kadının yanındaki çocuğun elini tutarak:

“Aaal” dedi, “sen burada araba mı satıyorsun?”

Satıcı başını kaldırıp baktı. Hemen yüzü güldü, o da “Aaa” dedi ve ilave etti:

“Annem yalnız gelemiyor, sonra bağıramıyor da... Onun için ben de geliyorum!..”

Beyaz tozluklu çocuk, yün eldivenli ellerini paltosunun cebine sokarak küçük bir kesekâğıdı çıkardı, içinden bir badem ezmesi alıp ağzına attı, bir tane de arkadaşına verdi. Ağzını şişirerek sordu:

“Derslere ne zaman çalışıyorsun?”

“Mektepten çıkınca... İki saat filan çalışıyorum, dersleri yapıyorum. Ondan sonra buraya geliyoruz. Hem gece zaten çalışamam ki. Gaz masrafı çok oluyor.”

“Bizim öğretmeni gördün mi? Şimdi buradan geçtil..”

“O benim araba sattığımı biliyor!”

Ve ileride birkaç çocukla bir kadının geldiğini görünce sözünü keserek bağırdı:

İkisi de el ele tutuşmuşlardı. Çarşaflı kadın hazin gözlerle bunları süzüyordu. Beyaz tozluklu çocuk hesap vazifesini yapıp yapmadığını sordu:

“Ben demin evde uğraştım, yapamadım, gece beybabama soracağım!” dedi. Öteki:

“Nesini soracaksın, çok kolay...” dedi ve anlattı.

Adamakıllı lakırdıya dalmışlardı. Hatta küçük satıcı artık “arabalar beş kuruşa” diye bağırmayı bile unutmuştu.

Öteki, arkadaşının kolunu sarstı ve:

“Hişt!” dedi, “benim yanımdaki çocuğun ağzı kokuyor, ben söyleyeceğim de senin yanında oturacağım... Hem daha iyi çalışırız!..”

“Benim yanımdaki kalkmaz ki; hem ben söyleyemem. Mahalle komşumuzdur... O da bizim gibi fıkaradır...”

Sözüne devam etmedi. “Onu kaldırdı da yerine zengin çocuğu oturttu derler...” diyecekti, vazgeçti.

Başka şeylerden bahsetmeye başladılar.

Fakat tam bu sırada beyaz bereli, yumuşak lacivert paltolu, beyaz tozluklu çocuğun annesi mağazadan çıktı, iki tarafına bakındı. Ellerinde paketler vardı. Şoför koşarak onları aldı ve kendi yanına yerleştirdi. Kadın köşeye doğru bakınca çocuğunu gördü ve aldığı şeylerin keyfi ile gülümseyen yüzü birdenbire sertleşti. Hızlı adımlarla o tarafa yürüdü. Çocuk, annesinin böyle hiddetle kendisine doğru geldiğini görünce hemen susmuş, şaşkın, fakat gülümseyen bir bakışla gözlerini ona dikmişti. Bir an hepsi birden kımıldamadan durdular.

Küçük satıcının annesi başını kaldırmış, yuvarlanır gibi gelen bu kürk mantolu ve yılan derisi iskarpinli kadına bakıyordu.

Kadın yaklaşınca, hâlâ şaşkın şaşkın gülümseyen oğlunu bileğinden yakaladı:

“Bu ne hal?” diye bağırdı. “Kimlerle konuşuyorsun?”

Ve öteki elindeki şemsiyeyi, elini hâlâ unutarak arkadaşının avucunda bırakan küçük satıcının omzuna vurdu. Sonra haykırdı:

“Pis, baksana, senin konuşabileceğin insan mı bu?”

Çocukların kolları birbirinden ayrılıp aşağı sallanıverdi. Siyah çarşaflı kadın duvarın dibine büzülmüştü ve küçük satıcının gözleri kolunun acısından yaşla dolmuştu.

Arkadaşının gözündeki yaşları gören çocuk, henüz birçok şeyleri öğrenmediği için, ruhundan fışkıran bir isyanla:

“Anneciğim”, dedi, “o benim mektep arkadaşım!”

Kadın, yüzü kıpkırmızı kesilerek, oğlunun sözünü kesti:

“Ben yarın mektebinize de telefon edeceğim. Seni kendi seviyende olmayanlarla temas ettirmeyi gösteririm!..”

Oğlunu kolundan çekti. Geride kalan küçük satıcı ile anasına, yerin dibine geçirmek ister gibi tahkir edici ve ezici bakışlar atarak yürümeye başladı. Oğlu hâlâ dönüp geri bakıyor ve yaşlı gözlerini başka taraflara çeviren arkadaşını görünce kendinin de gözleri yaşarıyordu. Küçük satıcı, o titrek ve ince sesiyle bağırıyordu: “Beş kuruşa... Arabalar beş kuruşal..” 1935$kitap$, 536) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 10, $kitap$Fikir Arkadaşı$kitap$, $kitap$Gel, şurada birkaç tane atalim!.. Canım efendim, yarım saat oturmakla evde sopa yemezsin. Evli değiliz, ama böyle şeylerden anlarız. Burada enfes meze veriyorlar, hem de ucuz. Bu kadar görüşmüşlüğümüz var, bir rakımızı iç bari...

Yavrum... Hey, garson!.. Getir bakalım bir şeylerl..

Otur iki gözüm. Seninle ahbaplığımız o kadar eski değil, ama nedense pek sevindim. Ben arkadaş canlısıyım. Bilhassa fikir arkadaşı olabilecek insanlara bayılırım. Değil mi kardeşim, şu memlekette beş on entelektüeliz, birbirimizi tanıyıp tutmazsak halimiz ne olur? “Şimdi menfaat dünyası, hasbi! arkadaşlık yokl..” diyorlar, ama ben bu fikirde değilim. Biz adi halk gibi düşünebilir miyiz hiç? Ne tahsilimiz, ne karakterimiz, ne de fikirlerimiz buna müsait değildir. Seni bilmem, fakat ben maddelerin fevkinde bir manevi bağa, insanları birbirine yaklaştıran bir hisse inanıyorum. Düşün, dünyada birbirini sevmek, birbirine yakın olmak hisleri de olmasa yaşamanın manası kalır mı? Bizi kütlenin fevkine yükselten yalnız bunlardır. Fakat biz entelektüeller arasında da muayyen birtakım fikir bağları yok, herkes kendi havasında ve menfaat peşinde... Onun için candan bir arkadaş bulunca dört elle sarılıyorum. Burası ufak yer. İnsan boğulacak, her münevverin hayat hakkında, insanlar hakkında birçok düşünceleri, ne diyeyim, kendine göre felsefesi var. Bunu anlayacak, mukabil fikirlerini dinletecek bir dosta hepimiz muhtacız. Dedim ya, yok... yok... Bizim dairede on kişi kadar varız... Hep münevver, tahsilleri yerinde, zeki adamlar, fakat hiçbirisiyle kafa dengi olamıyorum. Halbuki şöyle candan, kardeş gibi bir arkadaşlığa dünyalar feda... Koca dairede bir bizim şu oğlan vardı. Hani canım, başına bir felaket geldi... İşte o... Galiba avukatlığını da sen almışsın... Çok insan çocuktu doğrusu, pırlanta gibi bir kalbi vardı. Samimi arkadaş diye bir onu tanıdım. Ne yaparsın? İnsanlar böyle işte... Bir iftira, haydi kodese... Hani hiç kabahati de yok değildi, çenesini tutmaz, ileri geri söylenirdi. Kaç kere dedim: Oğlum, devir o devir değil, dünyayı sen mi ıslah edeceksin? Al üç buçuk kuruş maaşını, otur bir köşede... Değil mi efendim? Biz de fikir sahibiyiz... Ben kendi nefsime ondan çok daha ileriyim... Evet, bu dünya böyle yürümez, fakat her şeyin sırası var... Bak, ben ağzımı açıyor muyum? İnsan karda yürüyüp izini belli etmemeli... Fakat cahil çocuk, dinlemezdi ki... Hep burnunun doğrusuna giderdi. Sanki tek başına dünyanın mihverini değiştirecek... Oğlum, garson!.. Bize birer rakı daha getir bakalım!.. Okur okur, kitaplarda yazılan şeyleri hakikat zannederek kafasına yerleştirirdi. Hayata bakmalı, hayata; kitaplarda bir şey yok... Kim bilir, belki biz de evimizde okuyoruz... Fakat hayat büsbütün başka... Etrafı ve zamanı kollamalı... Vakti geldiği zaman ben ondan daha fedakârca ortaya atılim... Kafamdaki bir fikir uğruna kanımı son damlasına kadar akıtmazsam namerdim. Ama dedim ya, zamanı var. Ah, ah... Yaktı kendisini oğlan, yaktı... Burası ufak yer... Her şey hemen büyütülür... Sessiz sedasız bir köşeye çekilip yaşamak lazım. Halbuki o önüne gelene çatardı. Memleket büyüklerinin hepsini darılttı. En sonra da o mahut' heriflerle tutuştu. O zaman kendisini çağırdım: Yavrum, dedim, bunlarda din, iman yoktur, insana en sonra yapılacağı en önce yaparlar... Fakat dinletemedim. Öbürleri iki yalancı şahit bulunca bastılar iftirayı... Oğlan da girdi içeri...

İnanmazsın, o gün akşama kadar deli gibi dört yana dolaştım. Aklıma geldikçe gözlerim yaşarıyordu. Evet, ağladıml İstersen inanma kardeşim; dedim ya, ben arkadaş canlısıyım; hele böyle sevdiğim birisi için canım feda... Hilafsız söylüyorum, ciğerim kopmuş gibi oldum. Ne parası var, ne kimsesi var... Anası, kardeşleri onun eline bakıyorlar. Felaket, hem de ne felaket... Kendi param yok ki vereyim... Olsa, dedim ya, canım feda... Fakat malum... Biz maaş ehliyiz... Sonra kimseye gidip bir şey de söyleyemezsin... Cürüm fena... İnsanı hemen lekeleyiverirler. Alemin on parmağında on kara... Hapishaneye de gidip göremedim. Biliyor musun? Yüzü soğuktur şu menhusi yerin... Fakat elimden gelen her şeyi bu çocuk için yapmak isterim... Dedim ya, arkadaş için canım feda...

Seni avukat tuttuğunu duyunca çok memnun oldum: Çünkü nazik mesele... Her avukatın becerebileceği iş değil... Genç olmak, ateşli olmak, davanın ruhunu duymak lazım. Hakikaten yanılmamışım... İlk celsede yaptığın müdafaayı anlattilar (şey, ben o gün biraz rahatsızdım da kendim mahkemeye gelememiştim, arkadaşlardan tafsilatını dinledim), yaman bir müdafaa yapmışsın... Hani neredeyse birkaç celsede oğlanı kurtaracaksın...

Garson... Gel bakalım, şu mezeleri değiştir...

İç kardeşim içl.. Vallahi şunu kederden içiyorum. Yüregim nasıl yanıyor bilsen... On sene arasam böyle kafa dengi bir arkadaş bulamazdım. Onu da talih elimden aldı. Düşünüyorum da, biz burada kafayı çekerken o, taş odalarda kim bilir ne yapıyor?.. Hey gidi dünyal..

Ama biliyor musun?.. Bu belki onun için bir derstir. Bir müddet yatsa hiç de fena olmayacak... Ona böyle bir sille lazımdı, değil mi? Ha?!.. Ne dersin? Gitgide azıtıyordu. Maazallah tuttuğu yol ipe kadar varabilirdi. Gene hafif atlattı... Yatsa yatsa bir iki sene yatar, bu da ona lazım... İstikbali, hayatı, ömrünün süküneti namına lazım... Mefküremiz! namına lazım... Anladın mı, mefküremiz namına lazım... İki gözüm kardeşim, sen de onu seviyorsan müdafaa etme... Ona iyilik etmek istiyorsan bırak biraz burnu sürtsün...

Mussolini ne demiş? Adam olmak için şu kadar sene hapis yatmak gerek, demiş, değil mi? Yaman herif şu Mussolini vesselam... Cemiyetin bu feci halinde bir entelektüel için hapis yatmak elzem. Olgunlaşmak, hayatı anlamak için başka çare yok. Bizimki de belki bu sayede biraz kitaplardan başını kaldırır da etrafını görür, körü körüne atılganlıktan vazgeçer.

Dedim ya, onu seviyorsan müdafaanı gevşek tut. Her şeyin altını o kadar kurcalama... Mahkemede pek ateşli olduğunu duyunca hem memnun oldum, hem de oğlanın hesabına üzüldüm. Seni buraya çağırışım da bunu görüşmek içindi. Zaten kendisi sinirlidir, ileri geri laflarıyla nasıl olsa hakimleri kizdiracak, işi büsbütün berbat edecek, cezayı da yiyecek... Hah... Hah... Bir senecik yatar... Ne diye başını sallıyorsun?.. Avukatlık ücreti alacaksın, vicdansızlık mı olur diyorsun?.. Bu ona fenalık değil ki, doğrudan doğruya iyilik... İstersen bu parayı alma! Bir arkadaş için fedakârlık et de alma... Hem kaç lira verecekti? Yirmi beş lira değil mi? Ben otuz lira veririm; sen yalnız onu mahküm ettir!.. Görüyorsun ya, ben onun iyiliği için hiçbir fedakârlıktan kaçınmıyorum. Yalnız bu kadar mı? Böyle candan bir dosttan, böyle bir fikir arkadaşından mahrum olmaya da katlanacağım...

Ne? Otuz lirayı nereden mi bulacakmışım?.. Şey, bizim oğlan hapse girince yeri açık kaldı tabii... İşlerine vekâleten ben bakıyorum. Bu aydan itibaren maaşıma ilave olarak kırk lira kadar da ücretalacağım...

Garson!.. Birer rakı daha!..$kitap$, 599) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 11, $kitap$Düşman$kitap$, $kitap$Gece, hafif yağmur çiseliyordu.

Asfalt yolda yürürken yeni rugan iskarpinleri nemli nemli parlıyor ve siyah, çizgili pantolonu bunların üzerine tatlı bir akışla dökülüyordu. Paltosunun geniş yakasını kaldırmış, kalın eldivenli ellerini arkasına bağlamıştı.

Dalgın dalgın yürüyor ve boş gözlerle ayaklarına, ıslak asfalttan biraz yukarıya doğru kalkıp sonra kolayca ileri uzanan ve yine ıslak asfalta dokunan iskarpinlerine bakıyordu. “Hayat bu rugan iskarpinlere ne kadar benziyor!” dedi, “Tıpkı bunlar gibi biz de günler geçtikçe aşınmaya, bir tarafa kaykılmaya, çirkinleşmeye ve nihayet işe yaramamaya başlayacağız...”

Sonra bu düşünceleri istediği kadar ince ve zekice bulmadığı için dudaklarını büktü. Biraz evvel bir arkadaşının evinde oynadığı pokeri aklına getirdi. Otuz lira kazanmıştı.

“Yanıma o karı oturmasaydı daha çok kazanabilirdimi” diye söylendi, “Kadın hem kocasının parasına güvenerek cesur oynuyor, hem de eğilip kâğıtlarıma bakıyordu.”

Ağır, fakat tatlı bir pudra, esans ve saç kokusu burnuna gelir gibi oldu, yutkundu.

Hayat ne güzel, fakat ne can sıkıcı şeydi!.. Gündüz daire... Hafif bir iş, bol para... Akşamüzerleri güzel bir yemek, bazen sinema... Çay... Poker... Sonra uyku... Bunların hepsi güzeldi, fakat bütün günü dolduran bu eğlendirici işlerin içinde insan bir boşluk hissi duymaktan kurtulamıyordu. Bir şey eksik gibiydi, bütün ömrünce işlemeyen bir yeri varmış gibiydi.

Şimdi evine dönerken gene bu boşluğun farkına vardı. Gününü güzel geçirdiğini, hatta otuz lira da kazandığını düşünüyor ve içinde gene doyurulmamış bir yer kalmasına şaşıyordu. “Belki bu hayat, sık sık uykusuzluk sinirleri bozuyor!” dedi.

Evinin önüne gelmişti. Aralık duran bahçe kapısını ayağıyla itti. İki tarafı çiçekli, çakıl yolda yürümeye başladı. Geceleri eve hep arka taraftaki küçük kapıdan girerdi. Salona ve ön kapıya yakın bir yerde yatan hizmetçiyi uyandırmak istemediği ve yatak odası bu kapıya daha yakın olduğu için farkına varmadan kendini buna alıştırmıştı.

Başı yukarıda yürüyordu. Kapıya yaklaşınca elini cebine götürüp anahtarı çıkardı ve ileriye baktı.

Şiddetle ürkerek olduğu yerde kaldı: Bir karaltı kapının hafif girintisine büzülmüş, kımıldamadan duruyordu.

Elini cebine götürdü. Tabancasını almamıştı. Karaltı birdenbire kımıldadı.

Genç adam bağırmak ve kaçmak ister gibi bir tavır aldı, fakat karaltı parmağını ağzına götürerek yavaşça “Suss!” dedi.

Bunu o kadar tabii, o kadar emirden uzak, fakat hâkim bir sesle söyledi ki, öteki, elinde olmayarak durdu ve merakla o tarafa baktı.

Karaltı yaklaştı:

“Şurada biraz uyumuş kalmışım. Bir fenalık için geldim sanmayınız... Yatacak yerim yok!” dedi.

O zaman ev sahibi yabancıyı dikkatle süzdü ve hayret etti: Bu, ne bir dilenciye, ne de bir serseriye benziyordu. Kılığı oldukça düzgün, boyunbağlı, adeta efendi soyundan bir şeydi.

Lakayt görünmeye çalışarak yabancının yanından geçti ve elindeki anahtarı kapıya soktu.

Sonra birdenbire korkarak durdu. Bu herife pek çabuk inandığını düşündü ve bir an, kafasina bir şey inmesini bekledi.

Öteki, ayaklarını sürükleyerek birkaç adım gitmiş, sonra durup yüzünü tekrar genç adama donmiistii:

“Bu gece bahçenin bir köşesinde yatmama müsaade etmeyecek misiniz?”

Bunu söyleyerek ufak bir leylak ağacının altına doğru bir adım attı.

Evin sahibi geriye dönerek yabancıya baktı. Yüzünü dallar ve yapraklar gölgelediği için pek göremiyordu. Yalnız sesi o kadar emniyet vericiydi ki, bütün korkularını ve tereddütlerini silip götürüyordu.

Kafasında bir ışık parlayıp söner gibi oldu. Bu sesin emniyet vericiliğinin bir tanışıklıktan geldiğini zannetti. Şimdi bu sesin dimagindakiakisleri ona bir ahbabın sesi gibi geliyordu.

Birkaç adım daha ilerledi. Yağmur durmuş, bulutlar birbirlerini kovalamaya başlamıştı. Gece yarısından sonra çıkan yarım bir ay dalların arasından geçerek yabancının yüzünü yer yer aydınlatıyordu.

“Müsaade etmiyorsanız gideyiml” dedi ve etrafına bakind.

Fakat genç adam onun ne söylediğini anlamadı. Dallarin arasından geçen ışık, yabancının ağzını ve çenesini aydınlatmisti. Bu dişleri, söz söylerken iki kenarı aşağı doğru çekilen bu dudakları tanır gibi oldu.

Eğilip karşısındakinin yüzüne bakmak istedi, o geri çekildi.

O zaman sordu:

“Siz şey değil misiniz?..”

Öteki, elini ağzına götürdü:

“Sus... Oyum!.. Ben seni görür görmez tanıdım. Fakat beni hatırlayacağını sanmamıştım...”

Ev sahibi karşısındakini bileğinden tuttu, kendine doğru, ay ışığının altına çekti.

“Pek az değişmişsin,” dedi... Sonra ilave etti:

“Hayır... Çok değişmişsin... Gerçi yüzünün hatları değişmemiş gibi ve ağzın, burnun hep aynı... Hele ağzın... Fakat nasıl söyleyeyim, ihtiyarlamış gibisin; ama bu ihtiyarlık da değil, benden daha genç duruyorsun... Hülasa bir başka türlü olmuşsun. Yüzünün dışı değil, içi değişmiş gibi. Aman canım... Anlatamadım işte...”

Öteki hafif bir gülüşle dinliyordu. Sadece:

“Sen de biraz değişmişsin!..” dedi.

Kapıya yaklaşmışlardı, ev sahibi yanındakine döndü:

“Dışarısı serin değil mi? İçeri girelim!”

Öteki büsbütün güldü ve mırıldandı:

“Beni evinin içine sokmak tehlikelidir!”

Genç adam birdenbire durdu. İlk şüpheleri tekrar kafasına gelmişti. Onun bu duraklayışının farkına varan arkadaşı:

“Yok canım” dedi, “evini filan soymam. Fakat polis tarafından aranıyorum...”

Ev sahibi arkadaşına dikkatle baktı. Sonra gülerek:

“Kim bilir ne işler karıştırdın!.. Gel bakalım!..” dedi.

Karanlık koridordan geçtiler, bir merdiven çıktılar ve bir salona girdiler.

Ev sahibi elektriği açtı.

Misafir dudaklarında hep o hafif gülümseme ile etrafına bakmaya başladı:

Oldukça iyi döşenmiş, bilhassa fazla süsten kaçılmış olan oda biraz dağınıkçaydı. Sahibinin bekâr olduğunu, yazıhaneye benzer bir masanın üstündeki perişan kâğıtlar gösteriyor ve hizmetçinin bu oda ile meşgul olmaktan men edildiği anlaşılıyordu. Yerde küçük bir halı, alçak sigara iskemleleri, rahat iki koltuk ve köşede bir sedir vardı. Pencereleri krem renginde tül perdeler kapatıyordu.

Ev sahibi:

“On iki sene oluyor, değil mi?” dedi.

“Evet, mektepten çıktığımızdan beri görüşmedik!”

“Ne yaptın da seni polis arıyor? Ben bir zamanlar tehlikeli fikirlere saplandığını ve işinden çıkarıldığını duymuştuml”

“Tahmin edebileceğin şeyler!”

“Dünyayı değiştireceğini mi sanıyorsun?”

“Siz dünyanın değişmez olduğuna inanmaya mecbursunuz!”

Bir müddet sustular. Her biri birer koltuğa oturdu ve ev sahibi sağ tarafındaki radyoyu karıştırmaya başladı. Biraz sonra uzaklardan gelir gibi hafif bir müzik duyuldu.

İkisi de ses çıkarmadan dinlemeye koyuldular. Bir operanın son kısımları çalınıyordu. Gürültülü aletlerin derinden gelen sesleri yavaşlayınca kavala benzer tatlı nağmeler işitiliyor ve her ikisinin de yüzlerinde yumuşak, ılık bir hava dolaşır gibi oluyordu.

Misafir gözlerini yerdeki halıya dikmişti. Yüzünde yine bir gülümseme vardı, fakat bu seferki gülüşü, biraz evvel dudaklarının kenarına yerleşip, sahibinin etrafına bir duvar çekilmiş gibi, yaklaşmak isteyenleri uzaklaştıran bir gülüş degildi. Bir çocuğun tebessümü kadar içten ve yaklaştırıcıydı.

Başını yavaşça kaldırdı. Arkadaşına döndü:

“Ne güzel değil mi?” dedi, sonra ilave etti: “Dört senedir müzik dinlemedim

“Neden?”

“Fırsat düşmedi.”

Radyodan uzun ve sürekli alkışlar geldi. Arkasından Almanca sözler başladı ve ev sahibi elini uzatarak düğmeyi çevirdi.

Odayı birdenbire bir sessizlik kapladı.

İkisi de birbirlerinin yüzüne baktılar ve gülüştüler. İçlerinde bir saniye için on iki sene evvelde yaşıyorlarmış hissi uyandı. Bakışları o kadar arkadaşçaydı.

* * *

Ev sahibi kalktı, ötekinin yanına geldi, elini omuzuna koyarak:

“Anlat!” dedi.

“Sen anlat!”

“Görüyorsun... Normal yollarda yürüdüm ve eh, bir parça bir şeyler olduml”

“Normal yollarda yürüdüğüne bu kadar emin misin?”

“Neden?.. Çalıştım, faydalı oldum ve ilerledimi”

“Yürüyüşünü bilmem... Normal olabilir... Fakat üzerinde yürüdüğün yola bu kadar inanıyor musun? Hele faydalı olduğuna...”

Cevap vermedi, öteki tekrar sordu:

“Ne demek istediğimi anlıyorsun, değil mi?”

“Birazl”

“Yaptığın ve faydalı olduğunu söylediğin şeyleri, sana gelinceye kadar geçirdikleri merhalelerde ve senden sonra aldıkları yollarda takip ettin mi? Kimlere ve ne kadar faydalı olduğuna baktın mı?”

Ev sahibi üzüntülü bir tavırla elini salladı ve gülmeye çalışarak:

“Bırak şu derin lafları canım!” dedi.

O zaman misafir de ayağa kalktı:

“Hiç derin laflar değil” dedi. “Bir kere görebildikten sonra o kadar açık ve elle tutulur şeyler ki... Fakat doğru, bırakalım... Çünkü insanın kafası bir kere bunları düşünmeye başlarsa bu rahat koltuklarda bu kadar rahat oturmak mümkün olmaz sanıyorum.”

“Seni böyle düşüncelere götüren sakın bu rahat koltuklara erişemediğinin kızgınlığı olmasın...”

Bu sözler üzerine arkadaşının yüzü birdenbire değişti. Dudaklarının ucundaki yumuşak gülümsemenin yerine acı ve yukarıdan bakan bir sırıtma geldi:

“Kafama düşünmeyi, gözlerime görmeyi yasak edebilsem, senin çıktığını zannettiğin yere varmanın bana güç gelmeyeceğini bilirsin...”

“Bilmem... Mektepte en ilerimizdin!”

“Şimdi?..”

“Şimdi en ayrımızl..”

Bu lafı rastgele söylemişti. Fakat söyledikten sonra ağzından çıkanın nasıl çıplak bir hakikat olduğunu anladı. Karşısındaki ile eski arkadaşı arasında hiçbir münasebet yoktu. Eski uysal, laf söylemekten utanan, iştirak etmediği fikirleri bile itiraz etmeden dikkatle dinleyen çalışkan ve dürüst çocugun yerinde, inattan ve sabit fikirlerden yapılmış gibi tırmalayıcı bir adam vardı. Eskiden hep yumuşak ve tatlı bakan ve insana yanına sokulmak hissini veren bol kirpikli siyah gözleri, şimdi vakit vakit donuk bir parıltı ile karşısındakine çevriliyor ve onu tepesinden basarak küçültür gibi oluyordu. Bu bakışların altında ezilerek başını başka taraflara çevirdi. Sonra misafirinin yüzüne bakmaya çalışarak:

“Yorgunsun, sana yatacak yer göstereyim!..” dedi.

“Demek beni evinde yatırmaya cesaret edeceksin!”

“Niçin bana hakaret etmek istiyorsun?”

Cevap vermedi, yavaşça ayağa kalktı.

Başka bir şey konuşmadan salondan çıkarak merdiveni indiler, biraz evvel girdikleri kapının yanındaki odayı açan ev sahibi:

“Burada yat... Benim odamdır. Ben yukarıda sedire uza- пгт!” dedi.

Misafir ses çıkarmadan içeri girdi.

“Rahat uykular...” diyerek elini kapıya götürürken durdu, arkadaşına döndü:

“Gel seni bir kere kucaklayayım. Belki bir daha görüşemeyizl..” dedi.

“Neden? Yarın burada değil misin?”

“Ben erkenden kalkar ve usulca giderim. Evinde kaldığımın duyulması iyi olmaz. Gel, seni öpeyim, bilirsin ki eskiden seni çok severdim...”

Öteki “Şimdi?..” diye sormak cesaretini kendinde bulamadı.

Birbirlerini kucakladılar. Öpüştüler, ikisinin de gözleri yaşarmıştı. Misafir tekrar:

“Rahat uykular!” dedi.

“Rahat uykular!”

Kapı yavaşça kapandı.

Ağır ağır merdiven basamaklarını çıkarken, içinde, bir azası yerini degistirmis, bir yeri boşalmış yahut bir yerine fazla bir şey dolmuş gibi hisler duydu.

“Söylediği şeylerde bir hakikat bulunabilir mi ki?..” diye düşündü. “Zannetmem... Bütün dünya budala mı?.. İnsan acayip mahluk... Kafası bir kere bir şeye saplanıverince en akıllısından böyle bir mecnun doğuyorl..”

Tekrar salona girince radyoyu karıştırdı. Birkaç İngiliz istasyonu, senelerden beri nevileri değişmeyen dans havaları çalıyordu. Düğmeyi sağa sola çevirdi; Leningrad'ın verdiği bir İngilizce konferanstan başka bir şey bulamadı. Masasının başına geçip oturdu.

Bir türlü uykusu gelmiyordu. Dışarı çıkıp bir dolaptan bir battaniye getirdi. Sedirin üzerine bıraktı. Uzun ve yorucu bir mükâlemeden çıkmış gibi kafası yorgun ve dağınıktı. Halbuki bir şey de konuşmuş sayılmazlardı.

Arkadaşının tepeden bakan gülüşü ve söz söylerken, “Bu en açık hakikatleri de bana ne diye söyletirsin sanki?..” demek isteyen kendinden emin ve isteksiz tavrı gözünün önünden gitmiyordu.

Ona kızar gibi oldu. Ruhunun durgun suyuna attığı bir taşla onu böyle rahatsız eden, iyi kurulmuş bir makine gibi senelerden beri hiç aksamadan muayyen birkaç formül içinde işleyen maneviyatını birden sarsan bu küstah eski dostun buna hiç hakkı olmadığını düşündü.

“Gidip onu kaldırayım ve münakaşa edeyiml..” dedi.

Aşağı indiği zaman arkadaşının uykuya dalmış olduğunu gördü. Elektriği yaktığı halde uyanmamıştı. Yüzü kendisini hayrete düşürdü: Bu çehre, sanki demin yukarıda ona karşı buzlanıveren gergin, sinirli yüz degildi. Burada, kendi yatağında, çocuk gülümsemeleri ile mışıl mışıl bir delikanlı uyuyordu. Bu uyuyanın polisten kaçan bir sergüzeştçi,! cemiyete diş bileyen bir adam olmasına imkân var mıydı? Şu anda muhakkak ki aşk rüyaları görüyordu.

Onu uyandırmaya kıyamadı. Tekrar odasına döndü. Sonra düşündü ki, birkaç müphem manalı ve keskin cümleden başka aralarında bir şey konuşulmuş değildi. Kendisi zihninde bu mükâlemeleri devam ettirmiş ve bir çıkmaza girmişti. Fakat bunu düşününce titredi. Demek ki aşağıda uyuyanın dediği doğruydu: Farkında olmadan bile biraz düşününce insanın rahatı kaçacaktı.

Masanın üzerindeki gazeteleri karıştırmaya başladı ve üçüncü sayfada gözü bir yere ilişti, dikkatle okudu:

Arkadaşının ismi geçiyor ve polis tarafından şiddetle arandığı, fakat artık yakalanacağı, çünkü zabıtanın iz üzerinde bulunduğu yazılıyordu.

Birkaç satırla da, şimdiye kadar yaptığı cürümlerden bahsediliyor; bu adamın iyi bir tahsil görmüş olmasına ve bir zamanlar memlekete faydalı olacağı ümitlerini vermesine rağmen bugün sosyal nizam için bir tehlike haline geldiği ve cemiyetin sarih bir düşmanı olduğu anlatılıyordu.

Uzun zaman bu satırlara baktı. Sonra ağır ağır mırıldandı: “Düşman!”

O zaman gözünün önüne geldi ki, arkadaşı ona hakikaten bir düşmandan başka bir gözle bakmamıştır.

Yüzü uzaklaştırıcı bir hava ile sarılan ve eski günleri hatırlayınca yumuşar gibi olsa bile, bugüne döner dönmez bir kale gibi kapanıveren ve ancak hücum için açılan bu adam bir “düşman” dı...

“Bir gün o ve onun gibiler hakim olursa...” dedi ve ürperdi. O zaman onunla karşı karşıya gelmeyi düşünmekten bile korkuyordu.

Sonra, aşağıda, polisten kaçan ve kendi evine sığınan bir zavallının kendisini bu kadar korkuttuğuna kızdı.

“Aptall” dedi, “kuvvetin kendilerinde olmadığını bilmiyorl..”

Evet, kuvvet kendisindeydi ve bütün bir devlet, polisleri, candarmaları, mahkemeleri, hatta bankaları, mektepleri ve gazeteleri ile kendisini koruyordu.

Bir an içinde bütün bu müesseselerle olan yakınlığı ve arkadaşının kendisinden hızla uzaklaşıp sisler, karanlıklar içinde kaybolduğunu hissetti.

Kendisine daha çok emniyet vermek için pencereye gidip sokağa baktı. Ta ilerideki köşede bir polis dolaşıyordu. Hemen pencereyi açıp onu çağırmak istedi, çünkü aşağıdaki orada kaldıkça burada rahat uyuyamayacaktı. Fakat bağırsa sesinin onu uyandırabileceğini düşündü ve geri döndü. Gazeteyi tekrar karıştırdı. Demin bulduğu yeri bir daha okudu ve söylendi:

“Polis izi üzerindeymiş... Ya benim evimde bulunursa?..”

O zaman gözünün önünden karakollar, hapishaneler, mahkemeler geçiverdi. Etrafına bakındı... Bu sıcak odadan, bu alıştığı eşyalardan ayrılmayı düşündü ve bunun korkusuyla bütün etrafındaki şeylere adeta yapıştı.

Hayır, daha fazla duramazdı. Bir eli yavaşça telefona gitti; öbür eliyle de rehberi karıştırıp numarayı bulduktan sonra telefonu açtı.

Karşısına gelen nöbetçi komisere meseleyi anlatıp telefonu kapayınca bir rüyadan uyanır gibi oldu. Elleriyle başını tutarak, odada dolaşmaya başladı.

Birçok fikirler birbirini kovalayıp başının içinden geçiyorlardı. Kâh “En büyük alçaklığı yaptın, evine sığınan birini ele verdin!” diyor, kâh “Bir düşmanı elimle saklamak beni koruyan kuvvetlere hıyanet etmektir...” diye düşünüyordu.

Dakikalar geçtikçe büsbütün yerinde duramaz oldu. Demin onun kendisini nasıl kardeşçe, nasıl içten ve nasıl inanarak öptüğü aklına geldi. Yanakları tutuştu. Nihayet daha fazla dayanamadı, aşağı inerek onu kaldırmaya, “Kaç, geliyorlar!” demeye karar verdi.

Merdivenleri hizla atlayarak alt kata vardı. Arkadaşının yattığı odanın kapısını acti: “Kalk!” diye bağıracaktı, sesi boğazında kaldı.

Bir anda zihninden geçen bir düşünce onu durdurdu:

Şimdi bir çocuk gibi uyuyan bu adam, doğrulur doğrulmaz işi anlayacak, o insanı ezen gülüşüyle, o çelik gibi parlayan gözleriyle kendisine bakacak ve bu onun karşısında küçülecek, küçülecek, kaybolacakti.

Bu manzarayı gözlerinin önüne getirince ürperdi. Üzerinde arkadaşının korkusuz, alaycı, kendine güvenen bakışı dolaşıyormuş gibi silkindi. Onun karşısında bu perişan halde görünmek, onu bütün sözlerinde tasdik etmekten başka bir şey değildi.

Dakikalar geçiyordu.

İki birbirine zıt his arasında ne yapacağını şaşıran genç adam kapıda durmuş, yatağın üstüne elbiseleri ile uzanarak kaygusuz bir serseri uykusuna dalan arkadaşına bakıyor, ara sıra onu uyandırmak için bir adım atar gibi olduğu halde, uyanınca onun nasıl bu güç vaziyette bile derhal kuvvetli olacağını ve kendisinin, bütün büyük yardımcılarına rağmen nasıl küçülüp zayıf kalacağını düşünerek duruyor ve terliyordu.

Dışarıda ayak sesleri duyar gibi oldu ve her şeye rağmen kararını verdi, birkaç adım ilerleyerek elini uykudakinin omuzuna koydu.

Tam bu anda sokak kapısına yavaşça vuruldu. Hemen oraya koşarak kapıyı açtı. Bunlar, ikisi sivil, ikisi resmi dört polisti. Sessizce içeri girdiler.

Genç adam, girenlere, yarı aralık duran oda kapısını gösterdikten sonra, acele adımlarla, gürültü çıkarmadan merdivenlere doğru yürüdü, koşarak yukarı çıktı.$kitap$, 1502) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kagni', 'tr', 12, $kitap$Bir Skandal$kitap$, $kitap$Muallim olarak geldiğim şehir Orta Anadolu'nun bozkırlarında bir cilt yarası gibi intizamsız, karışık ve kirli uzanıyor, yayılıyordu.

Sıtma benizli kerpiç evlerden, yapraksız dallarını iri örümcek ayakları gibi geren ağaçlardan ve nasıl dolaşıp hareket ettiklerine hayrette kaldığım, hayatla alakası olmayan insanlardan başka bu şehrin hususiyetleri yoktu.

Şehre bir türlü ısınamadım, çünkü ısınmak niyetinde değildim. İçimde gizli bir hiddetle buraya gelmiştim, sebebi basit:

Şiddetle âşıktım ve bana âşık olmayı aklından bile geçirmeyen sevgilimi İstanbul'da bırakmıştım.

Yakıcı, kavurucu bir aşktı bu; beni deliye çeviren, ir sabahlara kadar sokaklarda dolaştıran bir aşk. Fakat onu bu hale sokan biraz da bendim. Aşkla tehlikeli bir oyuncak gibi oynamak istiyordum... Lise ve üniversitedeki deliliklerimin bu en delicesiydi... Zavallı kızcağız benimle ahbap olmak istemişti. Halbuki daha iki kere konuşmadan ben kendisine abayı yakmış ve herkese ilan etmiştim. Kız neye uğradığını bilemedi, şaşırdı. Ben ona herkesin karşısında aşkımı ilan ettim. Yolda kendisini gördüğüm zaman koltuğumun altından kitaplarımı düşürdüm ve fenalık geçirir gibi duvarlara yaslandım. Adım adım onu takip ettim ve baygın baygın yüzüne baktım, hülasa beni sevmemesi için ne icap ettiyse yaptım. Ve kizin artik hakikaten bu münasebetsizliklerden sıkıldığını, benden sinirlendiğini anladığım gün ona sahiden aşık olduğumun da farkına vardım. İşte geceleri sokakları dolaşmak, eşi dostu kandırıp içerek, onlara dert yanmak gibi şiddetli aşk tezahürleri bundan sonra başladı. Ne çare, artık iş işten geçmiş, kızı ciddiyetime inandırmak imkansız olmuştu.

Bazı gün evinin etrafında dolaşıp komşuların dikkatini, daima pencere kenarında oturan kötürüm halasının hiddetini, kendisinin de nefret ve asabiyetini üstüme çekiyor, bazı gün onun ismini ağızlarına alan bir sürü arkadaşla dövüşerek yüzümü gözümü mosmor ediyor, bazı gün de bir kahve köşesine çekilerek aruz vezni ile işıkane şiirler yazıyordum.

Sevgilime değil, aşka, beni sarsan, serseri yapan, vukuat çıkartan bir aşka âşıktım, içimde boş durmayı hiç istemeyen, mütemadiyen kımıldayan bir şeytan vardı ve bu şeytan, eskiden beri, iş bulamadığı ve beni mektepten attıracak veya karakolda geceletecek bir vakaya sevk edemediği zamanlar hiç olmazsa birisine âşık ederdi... Ama kime olursa olsun...

Deli gibi yaşıyordum o zamanlar... Ve başka türlü yaşamak aklıma gelmiyordu. Etrafımdakileri hayrete düşüren bir zekânın imtiyazlarından istifade etmekten başka bir şey istemiyordum.

Belli başlı fikirlerim de yoktu.

En büyük zevklerimden biri, mütefekkir geçinen birçok adamları, saçmalığını kendimin de bildiğim fikirlerle susturmaktı. Onlar bu doğru görünen, fakat manasızlığını aklıselimin derhal anlaması mümkün olan lakırdı kalabalığı karşısında hayret ve takdirle ağızlarını açarken ben deli bir kahkaha sağanağını zor zapt eder, biraz evvelkinin tamamen zıddı yeni birtakım mütalaalar beyanına başlardım. Bunlar bana zekânın en tabii hakları gibi geliyordu. Kendi kendime:

“Budalalarla alay etmeyecek olduktan sonra niçin zeki oldum?” diyordum. Ve etrafımdaki insanlar arasında bir parçacık olsun budala olmayanlar nadirdi. Aklıma eseni yapıyordum, çünkü etrafım her yaptığımı hoş görmüş, beni hareketlerime gem vurmamaya alıştırmıştı. Başkaları için ayıp olan şeyler bende affediliyordu. Gerçi hareketlerimin iyi veya fena olanlarını ayırmakta güçlük çekmiyordum, fakat etrafımın bana verdiği bu fazla nefis itimadı en kötü vaziyetlerden bile kurtulmamın kabil olduğuna beni inandırmıştı.

Hiç düşünmeden yaşıyor, her şeyi kaprislerime bırakıyor ve bol bol âşık oluyordum; hem de deli gibi âşık... En ilerlemiş vaziyetlerde bile derhal toplanacağımdan emindim ve kalbim aklımın itaatli bir uşağıydı. Eger istediği gibi at oynatıyorsa bu, kafamın bu işte bir mahzur görmeyerek bunlara müsaade etmesiyle oluyordu. i

Zekânın bazen kendisinde söz söylemek iktidarı görmeyerek susabileceğinden ve dünyanın en kuvvetli adamının bile bazen eli ayağı bağlanmış gibi acze düşebileceğinden habersizdim. İrademizin ve dimağımızın karışamadigi meçhul kuvvetlere dair, içimizdeki namiitenahi' gizli yanardağlara dair bir fikrim bile yoktu. Etrafımda yalnız aciz ve hamakat gördüğüm için kendimi olduğumdan çok kuvvetli sanıyordum. “Budala'lar beni haddinden fazla şımartmışlardı.

* * *

Bu şehre geldiğim zaman işte vaziyetim bu merkezdeydi. İlk olarak şehrin münevver sınıfı ile temasa geldim; ama ne temas, ne münevver sınıf!

Bir gece, galiba geldiğimin ikinci gecesiydi, bizim mektebin muallimlerinden biriyle kulüp kılıklı bir yere gittik. Beş on kişi toplanmış, güya radyo dinliyorlardı. Ben girdiğim zaman hararetli bir münakaşa vardı; biraz dinleyince alaturkaalafranga musiki münakaşası olduğunu anladım. İşin tuhafı, bu münakaşa bizde mutat olduğu üzere, “Alafranga bizim ruhumuza uygun değildir, kuru gürültüdür!” veya “Hayır, alaturka basittir, monotondur, ruhları uyuşturur” gibi, meşhur musikişinaslarımızın makalelerinden alınma cümlelerle değil, gayet orijinal bir tarzda cereyan ediyordu: Münakaşacılardan biri ötekinin Anadolu'nun bir köşesinde bulunan memleketini zikrederek orada alafranga musikiyi öğrenmek ve anlamak değil, duymak bile mümkün olmadığını söylüyor, diğeri ise çocukluğundan beri alafranga ile kulağı dolu olduğunu, memleketindeki bir komşularının mükemmel bir gramofonu bulunduğunu ve daha yedi yaşındayken “Tuna Dalgaları'nı ıslıkla çalacak kadar ruhunun alafrangaya ısındığını ileri sürüyordu. Bizdeki gibi beş on kişiyi değil, milyonlarca adamı iki dakikada ağlatmak veya güldürmek ve neşelendirmek iktidarında olan bir musikinin hararetle müdafaasını yapıyor, büyük bestekârlardan ve onların hayatlarından, pek de münasebeti olmayarak misaller getiriyordu. Yalnız bu sırada bazı sinema artisti isimlerini musikişinas isimleri diye yutturduğu nazarı dikkatime çarptı. Sinema gibi pek de ciddi olmayan bahislerdeki cahilliklerinden istifade ederek karşısındakileri mağlup etmeye çalışan bu genç sinirime dokundu ve hemen söze karıştım:

“Aman birader, bu isimde bir artist vardır, ama bestekar var mı bilmiyoruml”

Öteki hiç tereddüt etmeden cevap verdi:

“Şey canım, yanlış söyledim, şey diyecektim...”

Bu sefer de İstanbul'a gelen Macar takımı kalecisinin ismini attı, ben de bu delikanlının musikide değilse bile sinema ve spor hususunda epeyce malumatlı olduğunu tespit ettim.

Bana fikrim sorulduğu zaman, “Vallahi pek aklım ermezl” diyerek sustum.

Bahis biraz sonra daha ciddi meselelere, siyasiyata intikal etti:

“Buhran fena, halimiz ne olacak bilmem!”

“Ah bir harp çıksa!”

“Deli misin be!”

“Neden? Biz harbe karışmayız. Umumi harpte tecrübesini gördük... Bu sefer bitaraf kaldık mı, sat harp eden milletlere yumurtayı, sat tavuğu, sat buğdayı, bak buhran filan kalıyor mu?”

Hakikaten ben bu usulü düşünmemiştim, yalnız pek az bir zaman sonra daimi encümen azasından biri bu sene kuraklık yüzünden mahsul olmadığını ve hariçten buğday ithal edilmesi lazım geldiğini söyledi. Bu fikri biraz evvel musip mütalaa ile bir türlü telif edemedim.

Bir mühendis uzun müddet edebiyattan, bir doktor bahçesinde yetiştirdiği çiçeklerden bahsetti ve bir lise muallimi belediyenin yeni yaptırdığı şehir planını tenkit etti. Nihayet bu ciddi bahislerden yorulan münevverler sözü havaiyata döktüler; ben de bu “havaiyat” bahsi esnasında, bir ilk mektep hocasının karısından boşanma davası açtığını, eczacı Nahit Bey'in bir eğlencede fena halde dayak yedigini, bazı mektep talebesinin kötü şöhretli bir kahveye devam ettiklerini ve oldukça büyük memurlardan birinin dün akşam bütün maaşını pokere verdiği için iki gecedir evine gidemediğini öğrendim. Bu laflar da bittikten sonra birkaç kişi gerine gerine esnedi ve herkes yavaş yavaş şapkasını, bastonunu alarak evine dağıldı.

Yaman şeydi bu bizim memleketin münevverleri vesselam...

* * *

Bazı aileler kendi aralarında toplanarak ресе eğlentileri yapıyorlardı.

Bu toplantılarda tombala oynanıyor, dedikodu yapılıyor, bazen de ufak poker partileri çevriliyordu. Şehrin yüksek sosyetesine mensup kimselerin devam ettiği bu meclislere ben de bir vesile ile girmek imkânını buldum: Çünkü bir bekârın böyle aile kadınlarının bulunduğu bir meclise girebilmesi, mebus intihap’ edilmesinden daha güçtü.

Bu muhit, şehrin bu en güzide muhiti fikri hayat itibarıyla merhamete şayandı. Bilhassa o kadınların cehaleti, küstahlığı ve benlik davası. Ve bilhassa o erkeklerin basitliği...

Bundan evvelki hayatımda sergüzeşt ve maceralarımdan başka bir şey düşünmediğim ve kendi hayatımdan başkasını görmediğim için bizim içtimai hayatımızın pek aşinası degildim. Burada iş güç olmadığı için etrafıma dikkat ettim ve dehşet içinde kaldım.

Erkekler belki mühendis, belki doktor, belki avukat veya muallim olmuşlardı, fakat bunu bir fikir ihtiyacı olarak degil, iyi karnını doyurmak, iyi giyinmek, güzel karı alabilmek için yapmışlardı. Yani dimağ gibi en asil bir uzuvlarını midelerine ve tenasül cihazlarına uşak olarak kullanıyorlardı. Yalnız ekmek parası düşünen ve asıl vazifelerini, tefekkür kabiliyetlerini tamamıyla unutarak basit birer makine haline giren bu kafalarda akıl, saf ve maddiyatın dışına çıkabilmiş akıl, artık lüzumsuz bir şeydi. Münevverlerimizde dimağların rolü körbağırsağınkinden daha fazla değildi.

Dünyaya, millete, devlete, vatana dair muayyen ve ezberlenmiş fikirleri vardı ve bunların suya sabuna dokunmamasına azami derecede dikkat ediliyordu. Bu vatanperverlerle ilk çatışmamız da böyle bir vesile ile oldu.

Yine bir aile toplantısında kadınlar bir kenara çekilmiş, fiskos ediyorlar ve erkekler şundan bundan konuşuyorlardı. Bir aralık söz, köylüye, köylünün dertlerine intikal etti, kuraklıktan, kıtlıktan bahsolundu ve gözü mebuslukta olan Vassaf Bey isminde muhteremce bir zat:

“Fakat ne de olsa köylü bizim efendimizdir,” dedi.

Ben derhal lafa karıştım; geldim geleli hiç bu kabil münakaşalara girişmemiş olduğum için herkes sustu ve kulak verdi, ben sordum:

“Niçin?”

Öteki, sualime hayret eder gibi yüzüme baktı:

“Niçin mi? Bizi besleyen, bizi ve memleketi doyuran odur da ondan!”

“Yalnız bir şey söyleyeceğim: Efendi diye başkasını çalıştıran ve ona hükmünü geçirene derler; çalışıp çabalayıp en sonunda elindekini bir hiç mukabilinde verenlere değil...”

Herkes şaşkın gibi yüzüme bakıyordu. Ben bir kere kendimi unutmuştum. Eski pervasızlığım, heyecanımla devam ediyordum:

“Rica ederim, biraz hakikatlere bakalım, mesela biz şehirliler de hükümete vergi veririz değil mi? Buna mukabil hiç olmazsa sokağımızda bozuk bir kaldırım, yollarda sönük bir lamba, evlerimizin ve şahsımızın selameti için mevcut oldugu söylenen bir zabıta vardır; çocuklarımızı hiç olmazsa boş gezmekten kurtaracak bir mektep buluyoruz. Fakat sorarım size: Köylü verdiğine mukabil ne alır? Yolunu kendi yapmaya mecburdur, sokakları zavallı talihinden daha karanlıktır ve mektep, yüz köyün birinde bile yoktur. Candarma oralara asayişten ziyade vergi tahsilini temin için gider. Kendimizi aldatmayalım, köylü mütemadiyen vermiş, buna mukabil hiçbir şey, kelimenin bütün manasıyla hiçbir şey almamıştır. Bunları itiraf etmek belki, eğer bir parça vicdanımız varsa, yediğimiz bir lokma ekmeğin boğazımızda kalmasına sebep olacaktır ve ihtimal vicdanımızın sadasını duymamak için,

“Köylü efendimizdir!” gibi cümleler güzel birer morfindir. Fakat hiçbir cümle hakikati değiştirmek iktidarında değildir.”

Sustum, etrafımdakilerin yüzüne baktığım zaman şaşırdım, muhterem zat da dahil olduğu halde hepsinin çehresinde bir şaşkınlık, bir korku vardı.

Aynı zamanda bana kızgın nazarlarla bakıyorlardı. Kadınlar da lakırdılarını bırakıp etrafımıza gelmişlerdi, hiçbir şeyin farkında olmayarak onlar da umumi korkuya ve şaşkınlığa iştirak ediyorlar, bana kocaları gibi hiddetli hiddetli bakıyorlardı. Yalnız bu şişman, pudralı ve hususiyetsiz çehreler arasında bir genç kız gözüme çarptı. Temiz bir yüzü vardı ve çok güzeldi; o kadar ki, başka tarafa bakarsam göreceğim her şeyin bu çehrenin kafamdaki aksini bulandıracağını zannediyor, gözlerimi yüzünden ayıramıyordum. O da olan bitenden bir şey anlamış değildi, yalnız bana herkes gibi hiddetle bakmadığını gördüm. Bu genç kız nedense hiçbir şey anlamadan benimle beraberdi.

Herkesi bir soğukluk kapladı ve ben, beni buraya getiren arkadaşımla beraber çıktım. Bu arkadaş kendisini müşkül mevkide bıraktığım için bana fena içerlemiş, beni getirdiğine de, getireceğine de pişman olmuştu, çıkar çıkmaz:

“Gördün mü ettiğin haltı?” dedi.

“Ne olmuş?”

“Daha ne olacak, sen bu küçük şehir hayatını bilmezsin; yarın rivayetleri seyret. Sözlerinin nasıl değiştiğine sen bile şaşacaksın.”

“Ne söyledim canım?”

“Açıktan açığa muhalefet yaptın ayol!”

“Allah Allah... Abdülhamit zamanında değiliz ya, tabii düşündüğüm ve doğru bulduğum şeyleri açıkça söyleyecegim; söylediklerim yalan mıydı, sen ondan bahset.”

“Yalan değil, değil ama...”

“O halde kes lakırdıyı. Hem ben ne söyledim Allah aşkına? Köylüyü müdafaa etmedim mi? Yasak mı bu?”

O mırıldandı: “Köylüyü müdafaanın filan ne lüzumu var efendim?” “Sus, böyle söyleme, köylü bizim efendimizdirl..”

* * *

Bir gün şehrin gezinti yeri makamında olan bir tepede otururken karşıdan beş altı kadından ibaret bir grup sökün etti. Yanımdan geçerken birisini gözüm ısırdı. Bunu muhakkak bir yerden tanıyacaktım. Sonra aklıma geldi: O münakaşa akşamı bana dost gözlerle bakan genç kızdı. Bu sefer de baktı. Öyle manalı filan bakmadı, fakat baktı ve ben nedense bu bakıştan lüzumundan fazla memnun oldum.

Derhal kendi kendime şu muhakemeleri yürütmeye başladım:

“Bu kizin bakışından memnun oldum ve heyecanlandım, bu muhakkak. Neden? Galiba Selmin'e benziyordu da ondan (Selmin, İstanbul'da bıraktığım sevgilimin ismiydi). Ama oğlum, kendini aldatma. Bu hanım kızın Selmin'e benzer tarafı yoktu...

“Şu halde ne olabilir? Âşık değilim, buna imkân yok. Çünkü ben daima ilk görüşte âşık olurum. Halbuki iki gün evvel gördüğüm bu kızı neredeyse bugün tanıyamayacaktım. Demek ki âşık olmak şöyle dursun, çehresini hafızamda güç zapt etmiştim...

“İyi, ama neydi o deminki heyecan? Bak, hâlâ kalbim çarpıyor... İnsan anlaşılmaz mahluk vesselam... Adaaam sen del..”

Ve başka şeyler düşünmeye başladım.

Uzun müddet tek başıma dolaştım. Ortalık kararınca evin yolunu tuttum. Deminki genç kız yine aklıma geldi:

“Ne tuhaf yiizii var! İnsana garip bir çekingenlik veriyor. Güzel kadınlara karşı şimdiye kadar duyduğum şeyleri bu kızcağıza karşı duymadım. Mesela ben güzel bir kadın gördüğüm zaman muhakkak en evvel öpmek arzusu duyarım: Kucaklamak, öpmek ve sonra... bırakmak. Şimdiye kadar kadınlara karşı olan hissiyatımda daima biraz da istihfaf ve hâkimiyet karışıktı. İlk defa bu çok güzel kızı öpmek arzusu duymuyorum. İlk defa olarak bu genç kıza karşı içimde hürmete benzeyen şeyler beliriyor. Galiba Anadolu, insanı romantik yapıyor da ondan... Gülünç şey...”

Tekrar başka şeyler düşünmeye başladım: Taaa yatıncaya kadar. Yatakta hiç farkında olmayarak yine aklıma geldi. Kendi kendime güldüm. Fakat hayalimdeki çehreyi çıkarıp atmak cesaretini kendimde bulamadım. Daha doğrusu bunu istemedim. Bu kızı düşünmek bana tuhaf bir zevk vermeye başlamıştı. Düşüncelerimde devam ettim:

“Evet, bu kız şimdiye kadar duymadığım birtakım hislerin bende uyanmasına sebep oldu.

Bunların aşk olmasına ihtimal yok. Çünkü kendisine malik olmak arzusunda değilim. O halde bu bilmediğim hislerin manası nedir? Kendisini gözümün önüne getirince yalnız bu güzel çehre ile karşı karşıya oturmak, onu uzun uzun seyretmek istiyorum. O zaman adeta bir yorgunluktan dinleniyormuş gibi olacağım. Hatta şimdi bunları düşünmek bile bana tatlı bir sükünet hissi veriyor: Âşık olduğum zaman duyduğum ıstıraplı ve yakıcı heyecanlara hiç benzemeyen bir sükünet hissi. Fakat bu kızın benim üzerimde yaptığı bu tesir nedir? Kendisini on dakika bile devamlı görmediğim halde bütün gün onu düşündüml..”

Bir türlü uyuyamıyordum. Dimağım şimdiye kadar bende tesadüf etmediği bu acayip hislerin menşeini bulmadan rahat etmek niyetinde değildi.

Birdenbire, hiç farkında olmadan dudaklarımın arasından şu sözler döküldü:

“Ah, böyle bir kardeşim olsal”

Derhal doğruldum. İçimde büyük bir hafiflik vardı, ancak çok tatlı ve güzel rüyalarda görülen bir hafiflik. Kendi kendime tekrar ettim:

“Ah, böyle bir kardeşim olsal”

İnsan kendini ne kolay aldatıyor. Kafam hemen rehavetle yastıklara doğru kaydı. Güzel ve şefkatli bir hemşirenin kollarındaymış gibi tatlı bir uykuya daldım.

* * *

Bu şehir, bu şehrin insanları sahiden canımı sıkmaya başladı. Açık saçık iki laf söylemeye imkân yok, derhal çehreler değişiyor ve birisi kulağıma eğilerek:

“Bırak bu lafları Allah aşkına, ortalığı düzeltmek sana mı kaldı?” diyor.

Ortalığı düzeltmek bana kalmadı, ama memleket ahvaliyle alakadar olmaktan bu kadar sersemce bir çekingenlikle kaçan bu adamlar artık bende nefret uyandırmaya başladı. Bilhassa, “Hakkın var, var, ama bunları söylemenin sırası değil!” diye beni candan ikaz etmek isteyenlere müthiş sinirleniyorum. Fikirlerime itiraz etse, nihayet düşündüğünü söylüyordur ve fikirler bir dereceye kadar hürmete layıktır.

Fakat bana, “Doğru düşünüyorsun ama bunları söyleme!” diyen adam adeta namussuzluk tavsiye ediyor demektir ve bu sersemler bunun farkında değil. Başkalarının malına, canına, karısına hürmet etmeyi bilen bu adamlar —tabii yalnız sözde- bunların hepsinden daha kuvvetli ve mühim olan fikirlere, kanaatlere hürmet etmeyi bilmiyorlar. Bunu lüzumsuz, manasız buluyorlar. Hatta birçokları için bir fikir ve kanaat sahibi olmak yalnız lüzumsuz ve manasız değil, aynı zamanda tehlikeli ve ayıp bir şey, muayyen fikirleri olan, yani kendisine düşünmek için bir kafa verilmiş olduğunu unutmayan bir adama cemiyetin sükünetine bomba koymaya gelmiş bir anarşist nazarıyla bakıyorlar.

Kendileriyle daha fazla temas beni sıkmaya, sinirlendirmeye başladığı için yavaş yavaş kendimi çektim. Şimdi bütün şehirdeki en iyi ahbabım, kitaplarım için bir dolap yaptırdığım marangoz Fâzıl. Her gün mektepten çıkınca dükkânına gidiyor, hem onu çalışırken seyrediyor, hem konuşuyorum.

Bizim arkadaşlar arasında tabii bu iyi tesirler bırakmıyor: “Kendi ayarımda olmayan” adamlarla düşüp kalktığım için beni ayıplıyorlar. Hatta bir gün mektep müdürü bile bunu hafifçe çıtlatacak oldu. Mühim bir şey söyleyecekmiş gibi beni yanına çağırdı:

“Nurullah Bey, daha gençsiniz, tecrübesizsiniz, ateşlisiniz. Ben sizin ağabeyiniz sayılırım, hani aklınıza bir şey gelmesin, fakat biraz daha ağır davranınız, her yerde açılmamanızı sizden rica edeceğim; yok, bir şey olduğundan filan değil; fakat malum, dedikodulu muhit!..”

“Ne yapmışım müdür bey?”

“Canım, bir şey yaptığınızdan değil. Fakat burada hiç yoktan adamın aleyhinde cereyan uyandırmayı meslek tutmuş olan kimseler vardır, hakkınızda söylenenleri bir duysanızl”

“Ne diyorlar?”

“Dehşetli bir muhalif, hükümete filan atıp tutuyor diyorlar!”

“Yalan!”

“Yalan olduğunu ben de biliyorum, sizden böyle hafiflikler tabii beklenmez, ama gelin de bunu anlatın...”

“Ne halt ederlerse etsinler, vız gelir bana!”

“Böyle deme Nurullah Bey, siz buraları tanımıyorsunuz!”

“Allah aşkına müdür bey, bu cümleyi ikide bir elbirliği etmiş gibi bana tekrarlayıp durmayınız. Ben Merih yıldızından gelmedim. Ben de bu memleketin çocuğuyum, buraları ben de sizin kadar, belki sizden iyi tanırım.”

Müdür acı acı güldü, içinden bana “zavallı” dediği muhakkaktı.

“Vallahi siz bilirsiniz!” dedi. “Ben sizi kardeşçe ikaz etmek istedim. Sonra sizin kendi seviyenizde olmayan insanlarla fazla düşüp kalktığınız da söyleniyor, bilmem ki...”

Derhal atıldım:

“Konuştuğum adamlar bu memleketin namuslu hemşerileridir müdür bey, ekmeklerini içtimai dalaverelerle değil, alınlarının teriyle kazanan hemşeriler.”

“Fakat sizin fikri seviyenizde olmadıkları için fazla temasınız nazarı dikkati celbediyor.”

Hanginiz bir fikri seviyedesiniz, hatta hanginizin bir fikri var ki sizinle konuşayım, diye bağırmaktan kendimi güç zapt ettim. Yalnız:

“Müdür bey,” dedim, “onlar kendi seviyelerini bilen, bunun haricine çıkmayı akıllarına bile getirmeyen adamlardır; bilmedikleri şeylere burunlarını sokmazlar; bildikleri şeyleri oldukça iyi bilirler. İhtirasları mahdut ve kabiliyetleriyle mütenasiptir. Hülasa benim seviyemde olan adamların tamamen zıddı. Bunlarla olan münasebetim beni tatmin etmese bile hiç olmazsa sinirlendirmiyor. Bırakın beni kendi halime...”

Müdür:

“Siz bilirsiniz,” diye mırıldandı; fakat “Sen görürsün!” demek istediği besbelliydi.

* * *

Nihayet günün birinde o kizla daha yakindan tanışmak mümkün oldu.

Ailesinin ve bir sürü kötüsü çok insanın yanında göze batmadan uzun uzun konuşmaya imkân yoktu. Mektebine, derslerine dair birkaç sual sordum; başını yere eğerek ve ayaklarının ucuna bakarak kısa cevaplar verdi. İsmi Beria idi, mektebi geçen sene bitirmişti, bir seneden beri de derslere dair aklında bir şey kalmamıştı. Neleri mi seviyordu? Ara sıra sinemaya gitmeyi, roman okumayı filan. Tabii canı sıkılıyordu, ama ne yapılır başka bu şehirde?

Söylediği buna benzer şeylerdi. Fakat bu basit laflar onun minimini ağzından çıkarken öyle tatlı ve cazip bir ahenk alıyordu ki insan asla sıkılmıyordu.

Çehresinin her uzvu yakından bakıldığı zaman ayrı ayrı güzel olmamakla beraber hep birden nadir ve fevkalade bir ahenk teşkil ediyorlardı. İnce, beyaz, çok mütenasip bir boynu, narin bir vücudu, omuzlarına dökülen koyu kumral kıvircik saçları vardı.

Ben onu dinliyordum. Hayret! En zeki ve güzel kızları bile dinlemekten sıkılan, kadınlarla yalnız âşıkdaşlık etmekten hoşlanan ben, ciddi konuşan kadınlara için için gülen ve onları baştan çıkarmak için planlar yapan ben, bu genç kızın basit sözlerini samimi bir alaka ile ve akıllı uslu dinliyordum.

Zaman geçtikçe birçok kereler daha görüştük. Tabii gayet ciddi. Hiçbir şey istemiyor, yalnız onu görebilmek, onun sesini işitebilmek arzusunu duyuyordum. Bir zamanlar bana yabancı gelen bu arzuları gülünç bulmaktan da vazgeçmiştim. Fikirlerim birdenbire değişmişti: Artık zekâyı her şeyin fevkinde bulmuyor, hayatta ondan çok daha kuvvetli, çok daha hürmete layık şeyler bulunduğunu seziyordum.

Budala bir adam olmadığım için kendi kendimi aldatmaya devam etmiyor, bu tahavvüllerde! Beria'nın büyük rolü olduğunu itiraf ediyordum. Hayatımda ilk defa olarak başka birisinin tesiri altında kalmıştım. Tuhaf değil mi, bundan hiç müteessir olmuyordum: Tesiri altında kaldığım kimsenin benden zayıf olduğunu bildiğim halde...

Hem de niçin o benden zayıf olsun? Zekâyı ve aklı en büyük kuvvet farz ediyoruz. Fakat bakalım bazı akıllıların kendilerine göre verdikleri bu kıymet hükümleri doğru mu?

Eşyaya kendi dimağımızın mikyasları ile kıymetler veriyor, bunlara körü körüne inanıyoruz. Halbuki tabiatın, asıl idare eden kuvvetin verdiği kıymet hükümleri bizimkilerden kim bilir ne kadar ayrıdır.

İşte ben de, kuvvetli olduğunu sandığım ve bana daima böyle olduğu tekrar edilen zekânın, şimdiye kadar hiç tesadüf etmediğim, hatta mevcudiyetinden bile haberdar olmadığım kuvvetler karşısında eli kolu bağlandığını görüyor, şaşırıyordum.

Hiçbir telkin, hiçbir nasihat beni biraz olsun sükünete getiremezdi. En akıllıların sözlerinde bile zayıf ve alay edilecek taraflar bulmakta büyük bir maharet sahibiydim. Halbuki bu genç kız, bana bir tek kelime ile böyle bir şey teklif etmediği, bir tek tavrıyla benden böyle bir şey istemediği halde onun mevcudiyeti beni sakinleştirmiş, ağırlaştırmıştı. Beni asla anlamadığı muhakkaktı; ben de onu pek anlamış değildim. Birbirimizi anlayan bir tarafımız herhalde vardı. Fakat bu, biz farkında olmadan işini yürütüyordu. Yani şuurumuzun haricindeki bir kuvvet, bir amil, bizi ve bizim aklımızı hiçe sayarak istediği gibi hareket ediyordu ve biz bilmediğimiz, anlamadığımız kuvvetlere itirazsız itaat, inkıyat mecburiyetinde olduğumuzu görüyorduk.

Muhakkak ki o da aynı halde, fakat tabii daha şaşkın ve bihaber vaziyetteydi. Bazen etrafından çekindiği, belki de ne yapacağında mütereddit kaldığı ve muhakkak bir hareket tarzı seçmek istediği için bana soğuk davranır, suallerime kısa ve susturucu cevaplar verirdi. Fakat ben bu şekil hareketten muğber olduğumu anlatacak bir tarzda yanından uzaklaşmak isteyince derhal manasız ve çabuk bulunmuş bir sual ile beni durdurur, dargın gitmemin bu şekilde önüne geçmek isterdi. Bir zamanlar bunları dünyanın en gülünç, en soğuk ve çocukça hareketleri telakki ederdim, şimdi ise gayet tabii, korkunç derecede tabii buluyordum. Beni elinde tutan kuvvet yalnız itaat değil, aynı zamanda hürmet ettirmesini ve inandırmasını da biliyordu.

Hayatımın bir dönüm noktasında olduğumu fark ediyordum. Boş yere çabalamamak ve akıllıca teslim olmak için kararımı kati olarak verdim: Bu genç kızla hayatımı birleştirecektim.

* * *

Bu kararı verdikten sonra yavaş yavaş daha düşünceli hareket etmeye, etrafı da kollamaya başladım. Eski pervasızlığımı şimdi lüzumsuz buluyor, eski sergüzeştlerime istihfafla değilse bile lakayt gözlerle bakıyordum, içimde müthiş bir yorgunluk hissi vardı. Tıpkı bir nöbetten sonra gelen rehavet gibi... Yalnız dinlenmek, mutlak bir sükün içinde dinlenmek istiyordum. Nasıl bir fırtına bittikten sonra bile dalgalar bir müddet yorgun kımıldamalarla harekette devam ederlerse, bende de herhalde bazı ufak tefek taşkınlıklar eksik olmuyordu; fakat bunların da zamanla geçeceği tabii idi.

İşte tam bu sıralarda bütün hayatıma tesir eden tesadüf vukua geldi.

Buranın muallimler birliği ara sıra eğlenceler vermeye özeniyordu. Bu eğlenceler ekseriya perşembe akşamları ve muallimleri bir araya toplayabilmek için yapılıyordu. Fakat manzara bazen çok tuhaftı:

Kadınlar bir kenara çekilip kendi aralarında konuşuyorlar, erkekler de başka bir kenarda kahkahalı musahabeler!

yapıyorlardı. Bu hal bazen dağılıncaya kadar devam ediyor, bazen de birlik reisinin ve muallimlerden birkaçı tarafından vücuda getirilen cazbandın gayretiyle sonlara doğru hakikaten bir eğlence çehresi alıyordu.

Böyle bir perşembe akşamı, yeni gelen bir muallim kadınla tanıştım. Kız mekteplerinden birinde resim hocasıydı ve diğer meslektaşlarına hiç benzemeyen bir serbestliği, bir şuhluğu vardı. Derhal ahbap olduk, hem adamakıllı... Bana İstanbul'dan, oradaki akrabalarından uzun uzun bahsetti. Sempatisini saklamayacak kadar serbest ve açıktı. Güzel olmamasına rağmen hoşa giden bir yüzü, mat ve güzel bir teni vardı, fakat bilhassa nerede bulunduğunu bilmiyor zannettirecek kadar etrafına ehemmiyet vermeyişi beni hayrete düşürüyordu.

Ya hakikaten muhite ehemmiyet vermeyecek kadar kendisini kuvvetli ve emin hissediyordu, yahut da ne yaptığının farkında olmayacak kadar çocuk ve düşüncesizdi. Fakat benimle her zaman görüşmek istediğini söylediği zaman memnun oldum ve hakikaten bundan sonra kendisini sık sık görmeye başladım.

Hayatımın şeklini değiştirmek üzere olduğum bu zamanlarda bu genç kadın bana eski günleri hatırlatan bir şey gibiydi. Bunda da Selmin'e ve diğer bir sürü sevgililerime benzeyen taraflar vardı ve ben eski Nurullah olsaydım kendisine muhakkak delice âşık olurdum. Şimdi ise basit ve bana hoş gelen bir arkadaştan başka bir şey düşünmüyordum. İçerimde hâlâ eski Nurullah'tan kalma bir şeyler vardı ve ben onlara hiç olmazsa bu kadarcık bir tatmini çok görmüyordum.

Aklıma başka herhangi bir ihtimal gelmediği için çok açık ve samimi davranmaktan da çekinmiyordum.

Bir gün anlatıp duruyordu:

“Vallahi Nurullah, hiç arkadaşlığa filan itimadım kalmadı.”

“Ne münasebet?”

“Kiminle samimi bir arkadaşlık tesis etmek istediysem olmadı... Ne kadar fenadir şu erkekler: Bir sene güzel güzel konuşuyorlar da en sonunda ilanı aşk ediyorlar...”

“Allah Allah!” dedim, “bir sene nasıl sabrederlermiş?..”

Katıla katıla güldü...

Bir gün de:

“Ben çok fakir bir kocaya varmak istiyorum. On parasız bir kocayal..” diyordu. Cevap verdim:

“Kızım, bu sözünü bir izdivaç teklifi gibi telakki ediyor, şiddetle reddediyoruml..”

Bir kahkaha daha... Ve böyle devam ediyordu...

Sözlerimi mütemadiyen tartmak, her hareketimde etrafıma dikkat etmek mecburiyetinde olduğum bu şehirde kendisiyle endişesiz ve serbest iki laf atabildiğim bu kadın zararsız bir arkadaştı benim için... Fakat fazla bir şey değildi ve olmasına da ihtimal yoktu...

* * *

Fakat bu arkadaşlık hiç beklemediğim neticeler aldı ve bunları değiştirmek benim elimde değildi. Bütün vukuat hayret verecek bir süratle cereyan etmiş, ben başımın üstünde dönen bu hadiselere, şaşkın bakakalmıştım.

Bir gün yolda Şüküfe'ye rastladım (Şüküfe yeni arkadaşımın ismiydi). Beni uzaktan görünce acayip bir tavır aldı, yolunu değiştirmek ister gibi yaptı. Ben anlamayarak ona doğru bakarken yanıma yaklaşmış bulundu. Kendisinde şimdiye kadar görmediğim sert ve ciddi bir tavırla:

“Nurullah Bey”, dedi, “bundan sonra sizinle görüşmeyeceğim, size çok dargınım...”

Afalladım ve sordum:

“Ne oldu yahu?”

“Siz gayet iyi bilirsiniz!”

“Vallahi bir şeyin farkında degilim!”

“Öyleyse öğrenirsinizl”

“Söyleyin şimdi canim!”

“Olur mu böyle sokak ortasında?”

“Peki, ben mektebe gelir sizi görürüm

Cevap vermeden yürüdü. Olduğum yerde bir müddet kaldım. Olan bitenden bir şey anlamış değildim. Şaşkın şaşkın gülümsemeye çalışıyor, fakat beceremiyordum. Bu haddi zatında çok gülünç hadisenin muhakkak ki adamakıllı ciddi tarafları vardı.

Düşündükçe içerlemeye başladım; şimdiye kadar hiçbir kadın bana karşı bu şekilde davranmak cesaretinde bulunmamıştı. Evvela, buna meydan verecek şeylerden kaçınır ve herkese tahammül edebileceği şekilde muamele ederdim. Sonra hepsi, böyle lüzumsuz ve fazla “kadınca” tezahürlerin bende şiddetli aksülameller yaptığını bilirlerdi.

Şimdiye kadar olan münasebetlerimde, arkadaşlığımızın lüzumsuz olmaya başladığını ilk söyleyen daima bendim ve hiçbir hanım bunu kendisi yapmaya kalkışamazdı. Sebebi çok basitti: Bütün münasebetlerimde, taşkınlığıma ve pervasızlığıma rağmen, azami bir nezaheti muhafazaya dikkat eder, böylece, benden hiç beklemedikleri bir tarz-ı hareketle onları şaşırtır, üzerlerinde nüfuz sahibi olurdum. Her temiz olanın başkaları üzerinde nüfuzu olduğu gibi.

Beni hakikaten birazcık anlayanların bana mutlak surette itimat etmelerine alışmıştım. Herkes bilirdi ki benim sözlerimin daima bir tek manası vardır ve her sözüm dinleyenin anlayabileceği kadar sarih söylenmiştir. Bende dalavere olmadığını ve olmayacağını bilmeyenler yalnız uzaktan bakıp hükümlerini veren kısa görüşlülerdi...

Halbuki bu kadınla birbirimizi anlayacak kadar konuşmuştuk. O, ne denirse densin ve ne duyarsa duysun, hatta ne düşünürse düşünsün, bana biraz evvel söylediği sözleri söylemeyecekti, söylememesi lazımdı. Benim bir kadına bunları söyletecek hiçbir harekette bulunmayacağımı bilmeliydi. En kuvvetli olduğunu bildiğim tarafıma hücum edilmesinden doğan bir hiddet duyuyor, aynı zamanda bu kıza karşı bu hisleri duyduğum için kendi kendimi insafsız buluyordum. Belki hakkı vardı. Belki bir hafiflik yapmıştım. Fakat ne yapsam yine bu sözleri söyletecek, “Bundan sonra sizinle konuşmayacagim!” dedirtecek şeyler yapamazdım. Bu kadın haddini bilmemiş, çok ileri gitmişti. Hiddetimden adeta çırpınıyordum.

Kaç gündür ne rahattım. Nereden tanışırsın böyle sersem mahluklarla? Sana hayatı tatlılaştıran, munis bakışlarıyla seni hakikatlerden uzaklaştıracak kadar kendinden geçiren bir Beria var. Hani eski Nurullah artık ölecekti? Seni böyle münasebetsizliklere yuvarlasın diye onun hiç olmazsa bir kısmını içinde sağ bıraktın değil mi?

Beria aklıma gelir gelmez hiddetim bir parça geçti. Onu yalnız düşünmek bile başkalarına kızmaktan alıkoyacak kadar beni yumuşatıyordu.

Mamafih münasip bir zamanda Şüküfe'yi görüp o sözlerin manasını sormaya karar verdim.

Ne kadar kendime hâkim olsam içerimde böyle şeylere tahammül edemeyen bir yer vardı ve insan herhalde beş on günde değişik başka bir adam oluvermiyor.

Şüküfe'yi görmek için mekteplerine gittiğim zaman bir talebeye bir şeyler anlatmakla meşguldü ve beni adeta görmemezliğe geldi. Talebe çıkıncaya kadar ayakta bekledim, talebe de mümkün olduğu kadar geç çıkmaya niyet etmiş gibiydi. Şüküfe benim odada mevcudiyetimden haberdar değilmiş gibi davranıyordu.

Hiçbir şeye karar veremeyerek bekliyordum. Vaziyet benim için çok azaplıydı. Şaşırmıştım, çünkü o zamana kadar böyle şeylere rastlamış değildim. Çıkıp gitmek mi lazım, yoksa bekleyip vaziyetin tavazzuhuna çalışmak mı? Fakat bence ortada bir vaziyet de yoktu. Ne olmuş? Bu hanım benimle görüşmek istemiyormuş! Pekâlâ, görüşmesin, ne çıkar bundan. Bu hanım benim için nedir? Ve gayet samimi cevap veriyorum: Hiç!.. Şu halde neden geldim buraya?..

Can sıkıntısı, işsizlik ve bir şey yapmak ihtiyacı... Belki de bir izzetinefis meselesi... Budalalık...

Tam bırakıp çıkmak üzereyken talebe odayı terk etti ve biz yalnız kaldık.

“Niçin geldiniz?..” dedi.

Hay Allah belasını versin. İlk suali ben sorsaydım, hâkim vaziyette ben olacaktım. Onun çabuk davranması beni küçülttü. Adeta buraya özür dilemeye gelmiş vaziyetine düştüm. Bunu bilmek beni deli edecekti, Ne yapmak istiyordu bu kadın? Ne demek istiyordu?

“Sormaya geldiml” dedim.

“Siz bilmiyor musunuz?”

“Hiçbir şey bilmiyorum!”

Birdenbire ve samimiye çok benzeyen bir infialle söylemeye başladı:

“Sizden hiç ümit etmezdim, Nurullah. Ben size hiçbir erkek arkadaşa göstermediğim samimiyeti gösterdim, sizin bunu bu kadar fena tefsir edeceğiniz aklıma bile gelmezdil”

“Şüküfe, anlamiyorum!”

“Ben şimdiye kadar kimsenin olmadım Nurullah, olsam bile şurası muhakkak ki, sana şurada burada “Şüküfe artık benim oldu demektir’ dedirtecek en ufak bir harekette bulunmadim.”

“Neee!..” dedim. Ağzım açık kaldi. Söz söylemek şimdi bana dehşetli güç geliyordu. Her söz bir inkar ve bir müdafaa olacaktı. Bu kadar aşağılık bir şeyde kendimi müdafaa değil, bir kelime ile “hayır” demek bile bana ağır geliyordu.

Bir dükkândan yirmi beş kuruşluk bir çorap aşırmakla itham edilsem bu kadar şaşırmaz ve kendimi küçülmüş hissetmezdim.

Bu kiz hiç beklemediğim, yapabileceğine ihtimal vermediğim hareketlerle beni şaşırtıyor, budalaya çeviriyordu. Ne istiyordu? Bunu anlayamıyordum. Sahiden benim böyle bir şey söyleyeceğime inanacak kadar budala mıydı? Benimle konuşurken gözlerini kapayarak mı konuşmuştu? Buna inanmıyordum: şu halde neydi bütün bu sözlerin manası?

“Şüküfe,” dedim, “en aşağılık bir külhanbeyi bile mahallede yaptığı çapkınlıkları söylemeyecek kadar asalete maliktir ve kadını düşünür. Kaldı ki ortada söylenecek bir çapkınlık yoktur ve ben herhalde bir külhanbeyi kadar ruhi asalete malikimdir. Sen bana yalnız yapmadığım muhakkak olan meselelerden değil, yapmama bilâkaydü şart imkân olmayan şeylerden bahsediyorsun. Benim tabiatım bunları yapmaya, istesem de müsait değildir! Bunları söylemek bile bana tasavvur edemeyeceğin kadar azap veriyor. Bunlara inanmanın bana doğrudan doğruya hakaret demek olduğunu anlamıyor musun?”

“İnanmak istemedim Nurullah ama... Ben çok sinirli bir kızım. Bakın, açık söylüyorum, bana bu sözleri söyledikleri gün sizi görseydim çok fena kavga edecektim!”

Çocuk muydu bu kız sahiden? Bazen insana çok kuvvetli olarak bu hissi veriyordu.

“Arkadaşlarım bilirler” diyordu, “sizi ne kadar beğendiğimi. Sizinle arkadaş olmayı çok istemiştim...”

“Benimle arkadaş olsanız ziyan etmezdiniz!” dedim.

Güldü, ben de güldüm:

“Barıştık mı?” dedim.

“Evet!” dedi.

Ellerimizi sıktık. Ayrıldım. Hâlâ olan bitenden bir şey anlamış değildim. Yalnız hiç istemediğim ve aklıma bile gelmeyen şeylerin olduğunu biliyordum, içerimde bu karışmanın verdiği bir üzüntü vardı. Neden bilmem.

* * *

Bu vakadan sonra kendisini belki bir ay görmedim.

Beria'yı her gün görüyordum. HAlA aramızda ciddi ve kalplerimize temas eden iki kelime bile teati edilmiş değildi. Yalnız onun yüzünü görmek, böyle bir mükâlemeye ihtiyaç bırakmayacak kadar beni tatmin ediyordu. Gözlerinden, bakışından her zaman için benimle beraber olduğunu, başkasıyla beraber olmasına imkan bulunmadığını anlıyordum. Bu da bana kâfiydi. Dehşetle romantik olduğumun farkında, fakat bundan şikâyetçi değildim.

Beria'yı görmediğim zamanlarda boyuna kitap okuyordum. Kadınlar, erkekler, münevverler vesaire bana yalnız can sıkıntısı veriyordu ve bende artık bunları bağıra bağıra söylemek, etrafa raştgele hücumlarda bulunmak hevesi kalmamıştı. Daha ağır, daha sakin, fakat daha düşünceli ve emin adımlarla ilerlemek lazım geldiği kanaatindeydim. Şimdiye kadar etrafa yaptığım hücum ve tenkitlerin bana zarar vermekten başka bir neticesi olmamıştı. Bu herifler kendileri gibi iki elli, iki ayaklı bir adamın sözlerini dinlemeyi nedense haysiyetlerine yediremiyorlardı. Bunları yola getirebilmek, bunlara bir şey yaptırabilmek için, iptidai kavimlerde oldugu gibi, fevkalbeşer zannolunan kuvvetler lazımdı. Ben de kafa itibariyle, onların yetişmelerine değil, anlamalarına bile imkân olmayan bir seviyeye çıkararak, gözlerine bir heyula, bir dimağ heyulası gibi görünmeye karar verdim. Kendi basit dillerinde söylenen sözlere'metelik vermeyen bu adamlara ancak peygamber yalanları tesir edebilirdi.

Okuyordum. Etrafla alakamı kesmiş gibiydim. Birkaç aklı başında arkadaştan başka kimseyle mektuplaştığım bile yoktu. Şehirde konuştuklarım mahduttu. Nadiren aile toplantılarına, ara sıra sinemaya veya muallimlerin haftalık eğlentilerine gidiyordum. Marangoz FazıPla bazı akşamlar buluşur, şehrin yanından geçen demiryolu hizasında dolaşır, yahut tenha bir yere çekilip iki üç kadeh atardık. Doğru dürüst maksadını ifadeye bile muktedir olmadığı halde sohbeti beni sıkmıyordu. Bunda derecesini bilen ve sınıfına uyan bir hal vardı. “Münevverler'de olduğu gibi derecesi ve mevkii üzerinden eğreti elbise gibi akmıyordu. Aynı zamanda teminata lüzum göstermeyen bir dostluğu gözlerinden okumak kabildi, bunu ima edecek bir tek kelime bile söylemekten çekindiği halde...

“Ne var ne yok, Fâzıl?”

“Ne olsun beyefendi?”

“Yine mi beyefendi?”

“Canım, dilim alışmış işte, üstüne alınmasana sen!”

“Bu da pek fena oldu Fâzıl...”

“Daha iyisi elimden gelmiyor...”

“Biraz gezelim mi?”

“Sen beni aylakçılığa alıştıracaksınl..”

“Sanki iş görüyormuş gibi... Yürü şöyle tren yoluna kadar gidelim!”

“Beyimin ayakları yorulmasın?”

Ve sonra ciddi ciddi işten, güçten bahsederdik... Kibarlara pek içerliyordu. Hele bir avukat yeni evi için yaptırdığı panjurları “karım beğenmedi” diye dört defa geri göndermişti. Fazıl görse herifin boğazına atılacaktı. “Bari karı da bir karı olsa!” diye merhametle dudak büküyordu.

Böylece hayatım, hiç aklıma bile gelmeyen bir şekil almıştı ve ben bundan memnundum.

* * *

Beria'ya Aşık olmadan onunla hayatımı birleştirmek kararı verdim ve bu kararı verdikten sonra ona âşık oldum, yahut önceden de âşıktım da bunu ancak bu karardan sonra kendime itiraf ettim.

Muhakkak olan, bu askin şimdiye kadarkilere hiç benzemediğiydi. Şimdiye kadar olanlar bir kasırga, dalları budakları kiran, ortalığı birbirine karıştıran ve bir müddet sonra çekilip giden bir kasırga gibiydiler. Halbuki bu seferki aşkım bir mevsim gibi sakin, ağır, belirsiz adımlarla gelmişti. Ve nasıl bir mevsim bu belirsiz gelişine rağmen ortalıkta hayret verecek bir değişiklik yaparsa bu aşk da beni bu tanınmayacak hallere sokmuştu ve artık çekilip gideceğe hiç benzemiyordu.

Dünyada hiçbir aşkın ebedi, hatta uzun ömürlü olmadığı muhakkaktır. Bunun aksini düşünenler başkalarını veya kendilerini aldatmaya çalışan divanelerdir.

Dünyada en tahammül edilemeyecek şey de artık öşık olmadığımız birisiyle beraber yaşamak mecburiyetidir. Şu halde aşık olduğumuz birisiyle hayatımızı birleştirmek, en hafif tabiriyle, düşüncesizliktir.

Eger ben bu kizla buna rağmen hayatımı birleştirmek istiyorsam, bu sebepsiz değildi. Ben bu kızı gördüğüm zaman ona malik olmak, onu öpmek arzuları duymuş değildim. Yalnız bir beraberlik, hiç bitmeyecek bir beraberlik istiyordum, başka bir şey değil. Ve çok samimi olarak daha evvel de söylediğim gibi, kendisine karşı olan hissiyatımda biraz da, hatta birçok da kardeşlik vardı. Bir sevkıtabii bizim birbirimize herkesten daha yakın olduğumuzu bana fısıldıyordu. Bilmediğimiz bir kuvvet her ikimizin içine müşterek bir şey koymuştu. Bunun ne olduğunu bilmiyorduk, fakat cinsi arzuların üstünde bir şey olduğu şüphesizdi.

Biliyordum ki, bu herkesinkine benzeyen aşk az bir zaman sonra yok olunca arkasında bir boşluk değil, bizi asıl birbirimize bağlayan bu ebedi anlaşmayı bırakacaktır. Biliyordum ki, biz birbirimizi bu aşk geçtikten sonra nihayetsiz bir sükün içinde ve hiç yorulmadan daha çok sevecegiz.

Hatta bazen çok menfi düşünür, dünyevi ve adi birtakım sebeplerin (çok kere hayatımıza asıl istikameti veren bu hiç ehemmiyet vermediğimiz adi ve küçük şeylerdir) bizi birleştirmekten men edebileceğini tasavvur ederdim. Hayatın hiç mantığı olmayan cereyanı bizi başka başka istikametlere sürükleyebilirdi ve biz, bu kadar birbirimize yaklaştığımız halde, tekrar ve her zaman için ayrılabilirdik. Fakat bu bizim hayatımızdaki iştirak noktasını yok edemezdi. Mademki bir kere birbirimizi görmüştük, ne vaziyette ve nerede olursak olalım, artık unutamazdık. Artık bundan sonraki hayatımız, tekrar birbirimizi bulmak için sessiz, fakat ebedi bir didinme olurdu. Biri diğerinin yaşayabilmesi için elzem olan iki mahluktuk biz, bunu istesek de istemesek de...

Acaba Beria bunların farkında mıydı? Hayatın, irademizle alakası olmayan bu kanunlarına ve hükümlerine pek de vâkıf olacağını zannetmiyordum. İhtimal, o, birbirimiz için ne kadar lazım olduğumuzu bilmiyor, masum ve daha çocuk olan ruhuyla benden yalnız hoşlandığını zannediyordu. Ayrılmadığımız takdirde böyle zannetmekte devam edecekti. Fakat herhangi bir kuvvet bizi ayırırsa o zaman her şeyi anlayacak, bir çölün ortasına bırakılmış küçük bir kuş yavrusu gibi kendini yalnız bulacak ve çırpınacaktı. Hayat bir kere verdiği hükümleri biz farkında olsak da olmasak da tatbik eder ve onlara itaatle boyun eğmek lazımdır.

* * *

Şüküfe'yi bir ay kadar görmemiştim. Bir gün aklıma esti, mekteplerine gittim.

“Niçin geldiniz Nurullah Bey, bir şey mi söyleyecektiniz?” dedi.

Suratıma bir kamçı yemiş gibi oldum. Evvelce de söylediğim gibi, bu kız en ümit edilmeyen hareketleri yaparak insanı şaşırtmak istiyordu; niçin bilmem.

“Konuşmaya geldim yahu!” dedim.

“Ben size, gelmeyiniz, dedikodu yapıyorlar, sık sık görüşmemiz doğru değil dememiş miydim? Niçin geldiniz?”

Bu kız ya tamamen kaçık yahut haddinden fazla pişkindi.

Bir kere bana artık seyrek görüşelim manasına gelebilecek bir kelime bile söylemiş değildi, ikincisi bir aydan beri kendisini ilk defa görüyordum. Beni budala yerine mi koyuyordu acaba? Yoksa kendisine herkesin inanacağı ve asla itiraz edemeyeceği kanaatinde miydi?

“Darılmayın sakın Nurullah Bey,” diye tekrar başladı. “Muhiti biliyorsunuz. Bütün kabahat onda. Yoksa sizinle arkadaşlık etmek beni her zaman memnun eder. Bana gücenmenizi asla istemem.”

Kirpiklerimin ucuna kadar kıpkırmızı kesildiğimi fark ediyordum. Ağzımın içi kurumuştu ve bir tek kelime söyleyemiyordum... Niçin bu karşımdaki mahluk bir erkek değildi ve niçin ben onu tokatlayamıyordum?

Bu şaşkınlığımı nasıl tefsir edeceğini tahmin ettiğim için bütün bütün kızıyordum. Fakat mademki ona bu yaptıklarının cezasını vermeye, hatta bunları yüzüne çarpmaya muktedir değildim ve mademki karşımdaki bir kadındı, şu halde, susmak, hazmetmek, aldırış etmemek lazımdı.

Gülümsemeye çalıştım. Hala kıpkırmızı olduğumu, yüzümün yanışından anlıyordum. Kim bilir ne kadar komik vaziyetteydim ve bu vaziyet karşımdakini kim bilir ne kadar eğlendiriyordu.

Tekrar gülmeye çalıştım. Bir türlü çekilip gidemiyordum.

Ben bu vaziyette sahneyi terk edecek adam değildim. Fakat başka ne vardı yapılacak?

Ne talep etmiştim bu kizdan ki onu reddediyordu?

Bana yalnız kendi kafasının içinde yaşayan roller veriyor, sonra bu hakikatmiş gibi tavırlar alıyordu. Bunlardan korunmak kudretinde bile değildim, çünkü bu acayip genç kız bütün bunları şaşırtıcı bir cüretle yapıyordu. İşi öyle şekillere döküyordu ki, yapılacak herhangi bir hareket, menfi bile olsa, onun istediği manada tefsir edilebilecekti, hatta süküt bile.

Nihayet:

“Öyleyse gideyiml” dedim, sözler ağzımdan ben farkında olmadan dökülmüştü.

“Darılmadınız değil mi?” dedi. “Yine her zamanki gibi arkadaşız?..”

Tebessüm ettim. İri ve biraz kabaca olan elini uzattı, sıktım ve ayrıldım.

Çıkar çıkmaz kendi kendime çatmaya başladım:

“Ne gidersin a salakl Bu kadının kendisine macera, hiç olmazsa eğlence aradığını anlayamadın mı? Bak, beğenmediğin bu kadın Nurullah'ı parmağında çevirdiğini söyleyecektir ve bunda hakkı da var. Bütün bunlar kendine fazla güvenmenin neticeleri, Neydi o mektep talebesi gibi kızarmalar. Sen diyeceksin ki, bu kadar küstahça bir cüret görülmüş şey değildir ve ben öyle şeylere mukabele etmeyecek kadar mağrurum. Fakat a sersem, senin bu gururunun nasıl anlaşılacağını hiç düşündün mü? Bu sükütu, bu mukabele etmeyişi zillet zannedecekler ve o, senin gibi bir erkeği neredeyse ayaklarına kapanacak hallere getirdiğini düşünerek iftihar edecek. Gülüyorsun ve inanmak istemiyorsun. İnsanların bazen ne kadar budala ve aşağılık olduğunu bilmiyor gibisin be Nurullah!”

İçimde dehşetli bir can sıkıntısı ve üzüntü vardı: Kötü şeyler yapabilecek kadar kızdığımı, hiç zedelenmeye gelmeyen bir tarafıma dokunulduğunu hissediyordum.

Bu genç kız, ihtimal kudretini denemek, kadınlık gururunu beslemek için birisiyle oynamak istemişti. Fakat bunun için beni seçmekle büyük bir hataya düşmüştü.

* * *

Beria da benim Şüküfe ile olan ahbaplığımı duymuştu. Fakat bundan haberdar olduğunu herhangi bir şekilde ihsas etmeyecek kadar mağrur ve asildi. Halbuki dedikodular pek edepsizce olduğu için müteessir olmaması imkânsızdı.

Bunları tashihe, kendisine izahat vermeye imkân yoktu. Gözlerinden okuduğum dargınlık bana günlerimi zehir ediyordu. Ve halkın dâhi kafası her gün yeni bir rivayet çıkarmakta devam etmekteydi.

Bilhassa bu rivayetlerin bir kısmının Şüküfe'den çıktığını hissediyordum. Mesela onların mektebine de giden bir musiki muallimi bir gün,

“Yahu, Allah versin,” dedi. “Şüküfe'nin peşini bırakmıyormuşsun.”

“Ne münasebet?”

“Hadi canım, ağız yapma, aranızda evlenmekten bile bahis geçmiş. Ne inkâr ediyorsun, bilmeyen mi var? Neyse, Allah iyi etsin...”

Bu adamın da ne demek istediğini anlamadım; dilini bilmediğim bir memlekette gibiydim bu şehirde.

Anladığım yegâne şey, hiç istemediğim, bana adeta bulantıya benzer hisler veren birtakım işlerin, etrafımda dönüp durduğuydu.

Ne istiyorlardı benden hep beraber bu adamlar ve bu karılar? Filanca filan yerde benim lehimde söylemiş! Ne münasebet! Hepsi birden yerin dibine geçsin!

Hiç başka işleri yok muydu bu heriflerin? Benden bahsetmeye onları sevk eden neydi? Kendilerine doğrudan doğruya ne bir fenaligim, ne bir iyiligim dokunmustu. Onlarla hiçbir zaman ve hiçbir suretle alakadar olmuş değildim. Buna rağmen tanımadığım bir sürü herif şurada burada beni çekiştirmek veya müdafaa etmekle meşguldü. Anlamıyordum; bu adamları, bunları yapmaya sevk eden saikler nedir? Bu hareketlerinin mekanizmasını anlayamıyordum. O zamanlar insanların çok cahiliydim ve bazı adamların dimağlarında, sırf fenalık yapmak için konulmuş, hususi bir cihaz bulunduğunu bilmiyordum. O zamana kadar birisine fenalık yapmak için muhakkak bir sebep lazım geldiği kanaatindeydim. Fisebilillah kötülük yapan adamlar bulunacağını, kötülüğün bazı insanlara hususi zevkler verebileceğini tasavvur edemiyordum.

Güliver'in cüceler memleketine düştüğü zamankinden daha çok hayret içindeydim. Ve bana tiksinti veren bu ruh cüceleri beni de her tarafımdan sımsıkı bağlamışlardı. Kıpırdanmaya imkân yoktu.

Niçin bu adamlara mağlup oluyordum? Gayet basit. İlk zamanlarda onların silahlarını bilmiyordum. Bana o zamana kadar bilmediğim şekillerde hücum ediyorlardı. Mesela ben aklıselimi en büyük hakem tanıdığım halde, onlar bunu herhangi bir dalavereye feda etmekte tereddüt etmiyorlardı. Ve ancak menfaatlerini haleldar etmediği müddetçe namusluydular. İcap ettiği zaman yüzünüze karşı en hayâsızca yalanları söylemekten, en namussuzca hareketleri yapmaktan çekinmeyen bu adamlar, on dakika sonra size akılların almadığı bir küstahlık ve pişkinlikle namustan, faziletten bahsederlerdi. Ve bunu gayet samimi ve tabii olarak yaparlardı. Ben bu hareketler karşısında eli kolu bağlı, hayret ve dehşetten ağzı açık bir vaziyette bakakalıyordum.

Onların bütün hareketlerinin ve muvaffakiyetlerinin içyüzünü öğrendiğim zaman bana öyle bir iğrenme hissi geldi ki, aynı silahlarla mukabele değil, kendimi müdafaa etmek bile istemedim, bu bile bana ağır göründü.

Yalnız bir gün dayanamayıp patlayacağımdan korkuyordum.

* * *

Ve nihayet günün birinde korktuğum şey oldu. Nihayet benim sabrım da tükendi, her şeyi unuttum ve o zamana kadar gizli gizli benimle uğraşanların açıktan açığa hücumlarına, av arkasında koşan bir köpek sürüsü gibi peşime düşmelerine sebep oldum. Hem de ne manasız bir vesile ile yarabbil

Yine muallimlerin toplandığı bir geceydi ve Şüküfe de oradaydı. Yalnız bir kere selamlaştık. Niyetim biraz durup gitmekti. Yanına oturduğum arkadaşlardan biri bermutat! Şüküfeyi ima ederek manalı sözler söylemeye başladı. Nedense bu akşam içimde böyle şeylere tahammül kabiliyeti yoktu, derhal surat astım ve “Susl” dedim, “bana bunlardan bahsetme, sinirleniyorum...”

“Hadi be,” dedi, “kızın neredeyse yolunu kesecekmişsinl”

“Yaaa!!!” dedim, gidip bir kere de bütün bunları kendisinden sormak istedim.

O esnada galiba bir fokstrot çalmaya başlamıştı, gittim, Şüküfe'yi davet ettim.

“Allah aşkına, şimdi yorgunum, biraz sonra!” dedi.

Bir dakika durakladım, fakat ısrar etmek beni daha feci vaziyete düşürebilirdi.

Çekildim.

Fakat kararımı vermiştim, ona bu akşam ne pahasına olursa olsun her şeyi söyleyecektim.

Bunu takip eden dansta ben daha gitmeye vakit bulamadan, başka birisiyle kalktı. Etrafımda birkaç kişinin alaycı gözlerini üzerimde hissettim.

Kati karar verenlere mahsus bir sükünetle bekledim ve biraz sonra kendisini yine dansa davet ettim.

“Biraz sonra dedim ya Nurullah Beyl” dedi, “bundan sonraki dansı yapalıml”

Bir müddet sabit nazarlarla yüzüne baktım, gözlerini benden çevirdi. Sallanarak uzaklaştım. Kafama şiddetli iki yumruk yemiş gibiydim. Etrafımdaki müstehzi bakışlar gitgide çoğalıyordu.

Bir müddet bir köşede oturdum, dışarı çıkıp dolaştım, tekrar içeri girerken kapıda ona rastladım. Gülmeye çalışarak:

“Hani ne oldu bizim dans?” dedim. Hâlâ mağlubiyeti kabul etmek istemiyordum.

“Ben bu akşam sizinle dans etmeyeceğim Nurullah Bey,” dedi.

Derhal kafamın içinin allak bullak olduğunu hissettim.

“Bunu ilk geldiğim zaman söyleyemez miydin?” dedim. “Maksadın beni kepaze etmek mi burada? Senin için bilmem, fakat bunun benim için hiç hoş bir şey olmadığını anlamıyor musun?”

Daha ileri gitmekten kendimi men etmek için süratle döndüm ve yerime oturdum.

Hiçbir şey görmüyor, işitmiyordum. Bir aralık kulağıma Şüküfe'nin sesi geldi; biraz ötede birkaç arkadaşıyla beraber oturmuş, gözleriyle beni işaret ederek:

“Efendim, zorla mı kalkacağız, bir boğazıma sarılıp sürüklemediği kaldıt..” diye söyleniyordu. Ağır ağır iskemlemden kalktım. Kendimin de tanıyamadığım bir sesle ve parmağımla göstererek:

“Susturun şu kadını!” dedim. “Söyleyin şu kadına çenesini kapasın yoksa fena şeyler yapabilecek bir haldeyim.”

Ağır adımlarla çıktım, koridorda dolaşmaya başladım.

Az bir müddet sonra yanıma birisi geldi. Koluma girerek beni küçük bir odaya götürdü:

“Beyim,” dedi, “giderken iade ederiz, fakat şimdilik tabancanızı bize verinizl..”

“Ne tabancası?”

“Israr etmeyiniz, içerde bir hanıma tabanca çekmişsiniz. Bütün aileler telaş içinde. Yakışır mı bu?..”

Vaziyet müsait olsa gülecektim. Yalnız:

“Hadi efendi, hadi,” dedim, “ben jilet bıçağı bile taşımam; kaçırdınız mı siz?..”

Bu esnada odaya birçok kimseler daha dolmuşlardı.

Odanın önü de kalabalıktı. Birtakım hanımlar vestiyerden eşyalarını alıp gidiyorlardı.

Odaya girenlerin bir kısmı yakamdan tutarak bana yaptığımın doğru olup olmadığını soruyorlar, bir kısmı ise beni himaye etmek isteyerek diğerlerini teskine çalışıyorlardı. Bütün bunlara dilim tutulmuş gibi aptal aptal bakıyordum. Nihayet ortalık sükünet bulur gibi oldu. Davetlilerin bir kısmı söylenerek salonu terk etmişlerdi. Benim müdafilerden biri de beni koluna alarak tekrar içeri götürdü, bir iskemleye oturttu. Bir müddet sessiz sessiz oturdum, arkadaşımın yanımdan uzaklaştığı bir sırada yavaşça çıkarak vestiyerden şapkamı aldım ve savuştum.

* * *

Ertesi gün beni her gören:

“Yahu ne olmuş dün akşam?”

“Yahu ne yapmışsın dün akşam?” diye soruyordu.

Sanki gece eğlentiden çıkan herkes kapı kapı dolaşarak hadiseyi ilan etmişti.

Kulağıma öyle rivayetler geliyordu ki, gülmek mi lazım, ağlamak mı, ben de şaşırıyordum. Kimisi o akşam Şüküfe'yi dövdüğümü, kimi ise benim dayak yiyerek sokağa atıldığımı söylüyordu.

Bütün şehir bu vakanın hikâyesiyle çalkalanıyordu, sokakta dolaşmak imkânsızdı. Yoldan geçen kadınlar bile beni birbirlerine gösteriyorlar, arkamdan bakıyorlardı.

Yerin dibine geçiyordum. Çırılçıplak soyularak şehrin ortasına, herkesin gözü önüne bırakılmış gibi öldürücü bir hicap duyuyordum. Çok kere ağlayacak derecelere geldim. Ne yapmıştım ben bu kadına? Ne istemişti benden? Ufak bir kaprisi için beni rezil etmekte tereddüt etmemisti. Ne kadar insanlıktan uzak mahluklardı bu kadınlar. Onları anlamaya asla imkin yoktu. Çünkü anlaşılacak tarafları yoktu. Onlar kendileri de ne yaptıklarının farkında degillerdi ve sevkitabiilerine tabi olarak akıllarına eseni yapıyorlardı. Onların hareketlerinde sebep ve şuur arayan bizler, böyle bir şey bulamayınca, “kadın anlaşılmaz ve derin bir mahluktur!” diyoruz; şeytani bir kuvvetle bizim üzerimizde hüküm yürüten bu mahlukun boş, manasız ve basit bir “yarı hayvan” olduğunu kendimize itiraf etmek istemediğimiz için...

Tabii bunların da müstesnaları olacaktı: Mesela Beria... Beria'yı bu umumi tasnife dahil etmeye bir türlü gönlüm razı olmuyordu. O başka bir mahluktu; o bu toprağın malı degildi; o başka bir alemden tesadüfen buraya düşmüş gibiydi. Etrafına o kadar az benziyordu ve onların o kadar üstündeydi ki, onu bu zavallı mahluklarla bir tutmak günahtı.

Muhakkak ki, o da benim gibi bu dünyaya yabancıydı. Fakat daha bunları düşünüp hükmünü veremeyecek kadar küçüktü.

Ve beni korkutan da buydu. Ya ona hakikati anlatamazsaml Ya o da bütün bu söylenenlere inanır, kendi hakiki benliğinin değil, etrafın verdiği eğreti benliğin hükümlerine kulak verirse? Ne yapardım ben o zaman? Bundan ötesini düşünmek bile bana korkunç geliyordu. Beria'nın da beni itham edebileceğini tasavvur etmek aklımı başımdan alıyordu. Odamda kendi kendime onunla konuşuyor, yalvarıyordum:

“Beria, oh Beria, sen bunlara inanmıyorsun değil mi? Sen bana, yalnız bana inanıyorsun! Ben sana bir tek kelime bile söylemeden bana inanıyorsun değil mi? Eğer bugünlerimde beni sen de yalnız bırakırsan ne yaparım ben o zaman? Nereye tutunabilirim? Ben etrafa ve sana gösterilmek istendiği gibi değilim. Beni bari sen anla Berial..”

Yatağın üzerine kapanıyor, kuru gözlerle ağlıyordum... Ayağa kalkıyor, odada aşağı yukarı dolaşıyor ve mütemadiyen onun ismini tekrar ediyordum.

* * *

Niçin onu gidip göremiyor, ona her şeyi anlatamıyordum? Birbirimize bu kadar yakın olduğumuz halde niçin bir aile meclisinde ve bir sürü gözün altında ancak birbirimizi anladığımızı söyleyen bakışlar ve havadan sudan sözlerle iktifaya mecburduk? Niçin ben onun ellerine sarılıp ağlayarak bütün içimi dökemiyordum? Ve niçin o, ince parmaklarını yüzümde gezdirerek bana, yalnız bana inandığını söyleyemiyordu? Gözleri, yardımsızlık içinde çırpınan güzel gözleri etrafa inanmak istemediğini bana söylüyordu. Fakat ne de olsa o daha bir çocuktu ve etraf çok kuvvetliydi. Susmak bilmeyen cehennemi bir makine gibi onun masum kulaklarının dibinde uğulduyor ve benim yaptıklarımı sayıp döküyordu. O ne kadar inanmak istemese, inanmak ona ne kadar azap verse, günün birinde çelimsiz mukavemetinin kırılacağı muhakkaktı. Ve ben, onu hemen her gün gördüğüm halde kendisine asıl bize, bizim ikimize ve bizim ikimizin hayatlarına taalluk! eden meselelerden bahsedemezdim, buna “muhit müsait degildi!!” Etrafın keskin ve hain gözü bizim üzerimizdeydi. `

Çenelerin yorulmak bilmeyen insafsız makinesi hiç durmadan işliyor ve bana bulunduğum yeri cehennem ediyordu. Bir köpek sürüsü tarafından kovalanarak bir köşeye sıkıştırılmış ve etrafı sarılmış bir geyik gibi şaşkın, meyus, fakat mağrur ve çetin, kendimi müdafaaya çalışıyordum. Uzaktan yaptıkları hücumlarla iktifa etmeyerek bana daha çok sokulmak isteyen ve dişlerini gösterenleri şiddetli, fakat ümitsiz darbelerle kendimden uzaklaştırıyordum. Lakin onlar biraz sonra tekrar ve daha kuvvetli hücuma geçiyorlardı.

Şüküfe'nin evine sık sık devam eden birtakım nüfuzlu ve yüksek zevat bile işe burunlarını sokarak daha yüksek makamlara kadar bu meselenin aksctmesine sebep oldular. Tomar tomar kağıtlar gitti, geldi. Bana resmen sualler soruldu. Raporlar verildi ve fezlekeler yapıldı. “Mumaileyhin tabanca çektiği tespit edilememişse de, nahoş bir hadiseye sebebiyet verdiği muhakkak olduğundan...” gibi cümlelerle devam eden evrak kaleme alındı. Ve bütün bunlar dakikası dakikasına şehre yayıldı.

Bu kadar gürültünün arkasından hiçbir şey çıkmayacağını biliyordum, bu işgüzarlıklar, bu yaranmalar, bu “kerataya haddini bildirmelil'ler herhalde döne dolaşa aklı başında bir yere de uğrayacak ve orada anlayışlı bir tebessüm doğurduktan sonra kapanıp gidecekti. Birdenbire ortaya çıkan siyasi cürümlerimin de pek ipe sapa gelir tarafı yoktu. O zamana kadar söylediğim laflarda, bütün gayretlerine rağmen, kanuni bir cürüm bulamıyorlardı. Fakat tekrar elde edilmesi mümkün olmayan bir şeyi kaybetmiştim: En nihayet Beria'yı, Beria'nın kalbini benden uzaklaştırmışlardı. Şimdi kendisini gördüğüm zaman başını çeviriyor, suallerime soğuk ve kısa cevaplar veriyordu. Birkaç kere bunu tekrar düzeltebilmek için mümkün olan şeyleri yaptım. Şaka edecek oldum, daima soğuk ve hareketsiz kaldı. Anladım ki, artık onun gözünde de ben maceraperest bir serseriydim. Ve bu darbe, bana hepsinden daha ağır geldi. Kendimi buna tahammül edebilecek kadar kuvvetli bulmadım. Dimağım o zamana kadar görmediğim bir perişanlığa, bir atalete düşmüştü. Ağlamak bile elimden gelmiyordu. Aptal bakışlarla ve ne istediğimi bilmeyerek dolaşıyordum. Bir gün odamda aynaya baktığım zaman tanınmayacak kadar değişmiş olduğumu gördüm: Gözlerim içeri kaçmış, derim sarı ve kirli bir renk almış, sakallarım uzamıştı. Aynadaki hayalime karşı acı acı güldüm, o da bana güldü.

Birkaç gün sonra eşyamı marangoz Fazıl'a, kitaplarımı mektebe hediye ederek İstanbul'a hareket ettim. İstasyona yalnız Fâzıl gelmişti, tren kalkıncaya kadar bir tek kelime konuşmadık; yalnız son kampana çaldığı zaman, birbirimizin boynuna sarıldık. Ayrılınca Fazıl'ın gözlerinin yaş içinde olduğunu gördüm. Demek ki bu şehirde beni seven hiç olmazsa bir kişi vardı...$kitap$, 5089) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- yeni-dunya (13 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('yeni-dunya', $kitap$Sabahattin Ali$kitap$, array['oyku', 'klasik']::text[], '#2E4A3E', '#ECF3EC', null, $kitap${"tr": "Bir köy öğretmeninin notlarından Asfalt Yol, Hanende Melek, Ayran, Sulfata ve Hasanboğuldu: Sabahattin Ali'nin 1943'te yayımlanan öyküleri.", "en": "\"The Asphalt Road\", from a village teacher's notes, \"Melek the Singer\", \"Ayran\" and more: Sabahattin Ali's stories published in 1943.", "uz": "Qishloq o‘qituvchisining qaydlaridan «Asfalt yo‘l», «Xonanda Malak», «Ayron» va boshqalar: Sabahattin Alining 1943-yilda chop etilgan hikoyalari."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('yeni-dunya', 'tr', $kitap$Yeni Dünya$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'yeni-dunya' and lang = 'tr' and idx >= 13;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 0, $kitap$Asfalt Yol$kitap$, $kitap$mühim işler bunun yapılmasını bu kadar geri bırakmış. Ben, hem bizim köyden, hem de başka köylerden vilayete müracaat ettirdim; yolun yaptırılmasının ne kadar lazım olduğunu dilim döndüğü kadar anlattım. Uzun istidaları" hükümet memurları pek okumazlar diye, her fikrimi ayrı bir istidaya yazarak bunları ayrı ayrı köylerden verdirdim. Böylece hepsi okunmuş olacak. Yolun yapılmasında köylünün nasıl yardımı olacağına dair de birçok fikirler ileri sürdüm.

Geçenlerde şehre gittiğim zaman maarif müdürü bana biraz tuhaf muamele etti. Kızıyor da kızdığını belli etmeyip alay etmeyi tercih ediyor gibiydi. Neden diye merak ettim. Sonra laf arasında:

“Siz okul dışındaki işlerle de uğraşacak vakit bulabiliyorsunuz galiba, talebeniz pek mi az?” dedi.

“Az değil ama o da vazifem değil mi?” diye cevap verdim. Alaycı gözlerini üstümde gezdirdi. Bir şey söylemedi. Sonra dışarıda, kahvede arkadaşlardan duydum. Maarif müdürü bana kızgınmış. Ben köylülere Teşkilâtı Esasiye Kanunu'nu okumuş, anlatmıştım. Kadastro'da işi olan bir köylü bir istida vermiş, bir müddet sonra da cevap istemiş. Ne cevabı, denince: “Basbayağı cevap vereceksiniz! Mecbursunuz! Kanun var!” diye dayatmış. Sormuşlar, araştırmışlar, kanunu benden öğrendiğini anlayınca maarif müdürüne şikâyet etmişler.

Hele bu yol işiyle bu kadar uğraştığıma kızanlar pek çok. Bir alakaları olduğundan değil, iş olsun diye kızıyorlar. Benim öğretmen olduğum köyde oldukça zengin bir Rüstem Ağa var. Şehirde arabacı dükkânı işletiyor, yaylıları, kağnıları tamir ediyor. Bunun istida veren köylere gidip benim aleyhime sözler söylediğini duydum. Pek şaşmadım. Bütün teşebbüslerden henüz bir şey çıkmadı. Ara sıra bu işin arkasını bırakacak oluyorum. (Çünkü hükümetteki, hele Nafıa'daki”

memurlar benimle açıktan açığa alay ediyorlar.) Fakat akşamları köyde, istasyondan dönen arabaların, kağnıların ve zavallı hayvanların halini görünce içim acıyor. Kendi kendime, “Başladığın işi yarıda bırakma iki gözüm, sana yakışmaz!” diyorum.

Ne de uzun muameleleri varmış böyle şeylerin. Vilayet konağında bizim istidaların girip çıkmadığı oda kalmadı. Köylüler bile benim bu gayretime şaşıyorlar. Onlarda da bu işin sonu çıkacağına dair bir ümit yok.

* * *

Hâlâ bir şey çıkmadı... Galiba bu yolu yapmayacaklar. Köylü de bana yardım etmiyor. Pek ölü mahluklar... Belki de pek akıllı mahluklar da, boşuna yere uğraşmak istemiyorlar, içimde hiç şevk kalmadı. İnsana birkaç kelime ile cevap verseler yine neyse, fakat ne evet, ne hayır!... Sanki bu istidaları ses vermez bir derin kuyuya atmışız...

Akşamları köyün yanı başındaki sırta çıkarak uzakta tozlara bulanıp uzanan yolu seyrediyorum. Bazen tozdan bembeyaz olmuş ve üstüne sepetlerle denkler sarılmış bir kamyon görünüyor, bir bataklıkta dizlerini kaldırıp indirerek yürüyen bir insan gibi ileri geri sallanarak, yıkılacak gibi olarak, ağır ağır ilerliyor. Bu o kadar üzücü bir manzara ki, tekniğin en son ifadelerinden biri olan bu makine ile dünyanın bu en iptidai yolunun mücadelesini görmemek için insan gözlerini kapıyor. Bazen koşup yolu avuçlarımla düzeltmek, orada hiç olmazsa beş on metrelik bir yeri bir “yol” haline koyarak kendi hisseme düşen vazifeyi yapmış olmak istiyorum.

Bizim iş birdenbire canlandı. Geçenlerde şehre büyüklerimizden biri gelmiş. Otomobili ne kadar rahat da olsa bu yol yine kendini hissettirmiş olacak ki, bir laf arasında valiye bundan bahsetmiş, vali de hemen atılarak: “İlk düşündügümüz şeylerden biri de budur, hemen bu sene yaptırmak istiyoruz, projeleri hazırlanıyor. Hatta asfalt yaptırmayı bile düşünüyoruz... Acaba bu yol asfalt olsa şehrimizi sık sık şereflendirir misiniz?” demiş.

O büyük zat da:

“Gelirim tabii...” diye cevap vermiş.

Bunun üzerine asfalt meselesi aldı yürüdü. Ben meğer uykudaymışım, vali projelerden bahsediyor... Demek zannettiğim kadar bu işe lakayt değillermiş, yalnız gürültüsüz, şatafatsız bir şekilde halka hizmet etmeyi daha uygun buluyorlarmış.

Fakat bu sessizliğin aksine olarak bu sefer de iş pek yaygaraya verildi. Vilayetin, yemek listesi büyüklüğünde haftalık gazetesinin yarısını asfalt şose havadisleri dolduruyor. Köyde de itibarım artar gibi oldu. Bizim köylülerin insana muamele edişleri zaten barometre gibi.

Bence bu yolu asfalt yapmaya şimdilik hiç lüzum yoktu. Üç dört misli fazla masraf edileceğine, bu para daha lüzumlu yerlere harcanabilir ve buraya, kendimize göre bir yol, temiz bir şose yeterdi. Fakat belki başka bir düşündükleri var. Belki her şeyin son derece mükemmel olmasını istiyorlar. Bu kadar büyük işlere aklım ermez. Bir yol olsun da, paramız varsa isterse halı da döşetilsin...

Vali Ankara'ya gitmiş. Tetkikat yapan mühendisler yolun yarım milyona çıkacağını söylemişler, halbuki vilayet bütçesi üç yüz elli bin lira... Bu parayı bulmak için bankalara müracaat edilmiş, onlar da Maliye Vekâleti'nin kefaleti olmadan para vermemişler, Maliye Vekâleti de Meclis'ten izin almadan kefil olamazmış, hülasa karışık işler vesselam. Vali bütün bunları yoluna koymak için gitmiş... Adamcağız bu yol meselesini kendine iş edindi. Meclisi Umumi'den tahsisat almak için bir nutuk vermiş, vilayet gazetesinde okudum. Bir belagat numunesi. Kendisini bu yol işine dört elle sarılmaya sevk eden, o büyük zatın işareti olduğunu söylüyor ve onun yol yapıldıktan sonra daima geleceğini vaat ettiğini hatırlatıyor. Hakikaten büyüklerimiz her şeyi görüyorlar ve bir işaretleriyle uyuyanları uyandırıyorlar. Yalnız vali bu yol için halkın da birçok müracaatları olduğundan hiç bahsetmiyor, yolun köylüye ne kadar faydası olacağını da söylemiyor. Belki bunlar herkesin bildiği şeyler de onun için. Her ne ise, bu yol işinde bir damlacık tesirim olduysa ne mutlu bana...

* * *

Yolun yapılmasına başlandı bile. Bankalardan borç alınmış, bilmem kaç senede ödenecekmiş. Borç taksitlerine karşılık olmak üzere hastane tahsisatından biraz kırpılmış ve önümüzdeki sene maarif kadrosu biraz kısılacakmış. İşin buraya varacağını hiç düşünmemiştim. Fakat daha ortada bir şey yok. Vakitsiz telaş etmeyelim. Para bulmak isteyince maariften önce akla gelecek çok şeyler var. Mesela vali çok alakadar olduğu bu yol meselesi için şimdilik vali konağı yaptırmaktan vazgeçebilir...

Yol ilerliyor, bizim köye ayrılan köşede de hararetli çalışmalar var. Silindirler gelip gidiyor ve alacalı bulacalı bir sürü köylü amele karıncalar gibi çalışıyor. Bu çalışma akşam geç vakte kadar sürüyor, sonra kenardaki çadırlara çekilip yatıyorlar. Amelenin çoğu açıkta yatıyor. Müteahhit çadır yetiştirememiş. Şafakla beraber tekrar faaliyet başlıyor. Bizim köyden de amele yazılanlar var. Beş on kuruş kazanıp vergi borcunu ödeyecekler. Bunlar geceleri köye dönüyorlar; ama pek bitkin bir halde. Müteahhidin başlarına diktiği memur ekmek yemek için bile on dakika zor izin veriyormuş.

Bizim köylü önceleri pek lakayttı, fakat taş döşenip asfalt işi başlayınca hepsini bir merak sardı. Kocaman kazanlarda kaynatılıp sonra yerlere dökülen bu kara şeyin üzerinde yürünebileceğini, hele kamyonların ve arabaların geçeceğini pek kabul edemiyorlar. Tarlaları bu tarafta olanlar akşamları dönerken yolun kenarındaki hendeğe çömelip sigaralarını tüttürerek silindirin ileri geri gidişine bakıyorlar ve tanıdıkları amelelerle aldıkları yevmiyeler hakkında konuşuyorlar.

* * *

Yol bitti. Birkaç gün sonra açılış töreni olacak. Köyün yanındaki tepeye çıkıp bakınca, uzakta kara bir yılan gibi parlıyor. İki tarafına ağaç da dikeceklermiş. Enfes bir şey doğrusu. Bütün vilayet halkının buradan nasıl akın akın geçeceğini, nasıl kolaylıkla, kayar gibi istasyona varacağını düşündükçe içimde bir şey hopluyor. Yolun sağlamlığı hakkında dedikodular var... Müteahhit adamakıllı vurdu diyorlar. Fakat herhalde dedikodudan ibaret. Bu dehşetli güzel manzaranın karşısında insana nasıl fena düşünceler gelebilir, şaşıyorum.

* * *

Bugün ömrümün en mesut günüydü. Şehrin kenarında taklar kurulmuştu, bütün memurlar resmi elbiselerini giyip gelmişler. Hususi muhasebe müdürü bile, bej pardösüsünün üstüne silindir şapkayı oturtmuş, “1,55” boyu ile ön tarafta yer almış. Ben de bir kat elbisemi silip ütüledim ve öyle geldim. Maarif müdürü ters ters bakıyor, ama ne derse desin, bir gün köyden ayrılmakla kıyamet kopmaz ya... Bu yol bir parça benim eserim demektir... Halk ve köylü uzaktan seyrediyorlardı, yanlarına gittim, konuştum, sevincimden herkesi kucaklayacağım geliyor. Yerime döndükten sonra aklıma geldi, köylülere, yakına gelmeleri için işaret ettim. Bu yol herkesten evvel onların demektir. Birkaç tanesi ilerleyecek oldu, candarmalar bırakmadı, ben de sesimi çıkarmadım ama neşemin yarısı kaçtı.

Vali uzunca bir nutuk verdi, sesi pek gür olmadığı için iyi işitemedim, yalnız kulağıma, “Cumhuriyet, bayındırlık... Rehberlerimiz... Her şey halk için...” sözleri geldi. Birkaç kişi daha, kısa sözler söylediler. Kordele kesildi, önde valininki olmak üzere, bir otomobil kafilesi hızla ileri atıldı. Arkasından memurlar beş on adım yürüdüler, herkes ayağını asfalta alıştırır gibiydi. Köylüler belki acemiliklerinden, belki de bir şey söylerler diye çekindikleri için, asfalta basmaya cesaret edemeyerek yolun iki kenarındaki toprak kısımda yürüyorlar ve büyük gözlerle ortaya, üzerinde taze otomobil lastiği izleri ıslak ıslak parlayan asfalta bakıyorlardı.

Her şeye rağmen köye muzaffer bir kumandan gibi döndüm.

* * *

Yolun açılışının onuncu günü Nafıa'nın fen memurları vilayete bir rapor vermişler. Kağnıların ve öküz arabalarının, hatta diğer arabaların da asfaltı şiddetle tahrip ettiğini bildirmişler. Bunda yolun pek sağlam olmamasının de tesiri olacağını hiç ağızlarına almamışlar, halbuki yalnız kağnıların değil, biraz yüklüce kamyonların geçtiği yerlerde bile çukurlar kalıyor ve yer yer bozukluklar görülüyordu.

Vilayette telaşa düşmüşler. Daha parası ödenmeyen yolun, o büyük zat şehri bir kere bile şereflendirmeden on beş gün içinde eski haline dönmesi tehlikesi karşısında hemen toplanmışlar ve lastik tekerlekli olmayan nakil vasıtalarının asfalt yoldan geçmelerini men etmeye karar vermişler.

Köyde bu havadise kimse inanmak istemedi, fakat birkaç köylü candarmalar tarafından durdurulup kağnılarını yoldan çıkarmaya, çamurlu tarlalardan geri dönmeye mecbur edilince, herkes işin ciddi olduğunu anladı.

Bu yasak pek ağırdı. Yol iki dağ arasındaki bir boğazdan geçtiği için, şimdi istasyona gitmek isteyenler bu dağı dolaşacaklar ve tam altı saat ziyan edeceklerdi. Bir yere toplanıp bir çare düşündüler, fakat ne candarmalara karşı koymaya, ne de kağnılara lastik tekerlek taktırmaya, şimdilik imkân yoktu.

Altı saat daha fazla süren ve eskisinden birkaç defa daha berbat olan bir yoldan gidecekler, dağın arkasından dolaşacaklardı...

Hiçbirisi artık benimle konuşmuyor, hepsi bana düşman gözlerle bakıyordu. Bir gün akşamüstü muhtar geldi:

“Oğlum” dedi, “biz senden şikâyetçi değildik, ama bu yol meselesi işi değiştirdi. Köylü başımıza gelen bu derdi senden biliyor ve söz dinlemiyor. Birkaç keredir seni dövmeye, hatta daha ileri gitmeye kalktılar, ben önüne zor geçtim... Başka köylerde de senin düşmanların çoğalıyor. Bir gün başına bir iş gelir. İyisi mi, güzellikle buradan git. Darılma, gücenme, hakkını helal et!”

Ben de bunu düşünmüyor değildim. Köylünün bana karşı aldığı tavırdan hayırlı mana çıkaramazdım. Birkaç parça eşyamı çantama doldurdum, artanını bir bohça yaptım; bu köye geldiğim gibi yine bir akşam vakti, güneş sarı otlara uzanır ve rüzgâr bunları kızıl bir deniz gibi dalgalandırırken, keskin gübre kokularını ve tezek dumanlarını arkamda bırakarak, çıktım yürüdüm.$kitap$, 998) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 1, $kitap$Hanende Melek$kitap$, $kitap$Kahve ocağına giden kapının yanında, üst kısmı küçük bir halı ve etekleri eski bir kilimle örtülü, kürsü kılıklı bir kerevet vardı. Üç kişiden ibaret saz heyeti, yerli hasır iskemlelerin üzerine, göze batan bir ciddilikle oturmuşlardı. İçlerinden biri inmek isteyince, bir metreye yakın bir yerden atlamaya mecburdu. Hanende Melek böyle zamanlarda küçük garson Hamdi'yi çağırarak yardımını ister, bir eliyle onun omuzuna dayanıp ötekiyle eteğini tutarak ince bacaklarını aşağı uzatırdı. Bu anlar o civarda oturmuş hovarda müşteriler için mühim fırsatlardı. Baygın, fakat istek dolu gözler derhal o tarafa çevrilir, tatlı bir şey yenmiş gibi posbıyıklar alt dudakla yalanırdı.

Sigara dumanlarıyla nefes buğularından kahvenin pencereleri o kadar sislenmişti ki, dışarda şarıl şarıl yağan yağmurun ancak sesi işitiliyor, camlardan süzülen damlalar içerden görünmüyordu.

Ortada dolaşan iki garson, tıka basa dolu olan salonda kendilerine güçlükle yol açabiliyorlardı. Çamurlu ayakkabıların tebahhurundan hasıl olan ağır bir koku, yarısından çoğu sarhoş olan müşterileri büsbütün sersemletiyor, zaman zaman sazı bastıracak kadar yükselen bir gürültü, sık sık açılıp kapanan kapıdan sokağa vuruyordu.

Yeni gelenler, iskemlelerin arkasına asılmış duran paltoları düşürerek ve her geçtikleri yerde bir kaynaşma doğurarak uzun müddet dolaştıktan sonra bir yer bulup oturuyorlar ve ıslak kasketlerini çıkarıp başlarını kaşımaya başlıyorlardı.

Keman, ud ve Melek zaman zaman hamle eder gibi seslerini yükseltiyorlardı. Bu sırada gürültü ile saz arasında birkaç dakika devam eden hakiki bir mücadele oluyor, bazen gürültü galip gelerek saz mahcup bir eda ile vızıltısına devam ediyor, bazen de bir hayat kavgası kadar canla başla yaptığı mücadelenin sonunda kalabalığın biraz susar gibi olduğunu görünce, sevinçle sesini yükseltiyordu. Böyle dakikalarda Melek'in ince, biraz kısık, fakat tesirli sesi salonu doldurur, kendisine çevrilen gözlerde biraz da alaka belirirdi.

* * *

Camlı kapı ağır ağır açılarak içeri davavekili Hüseyin Avni girdi. Siyah paltosunun yakasını kaldırmış, aynı renkteki şapkasını önüne indirmişti. Hastalıklı gözlerini vapur dumanı bir gözlük örttüğü için yüzünün ancak pek az bir kısmı, sakalları uzamış çenesi görünüyordu. Ucundan yağmur suları süzülen harap bir şemsiyeyi koluna takmıştı. Korkak adımlarla, yıkılmamak için iskemle arkalarına tutunarak ilerledi, saza yakın bir yere geldi. Etrafta oturacak boş iskemle yoktu. Gözleriyle arandı. O civara yerleşmiş bulunan memurlar, bekâr öğretmenler onun bakışlarıyla karşılaşıp kendisini masalarına çağırmaya mecbur olmamak için başlarını önlerine eğmişler veya derin lakırdılarına dalmışlardı.

Bir masanın etrafında oturan ve esrar sigaralarını avuçlarının içinde saklayan üç kasap Hüseyin Avni'yi masalarına davet ettiler. Hem ihtiyar sarhoşla alay etmek, hem de masalarına efendi adam oturduğunu hanendeye göstererek itibar kazanmak istiyorlardı.

Hüseyin Avni, siyah gözlüklerinin buğusunu ceketinin kolu ile sildi, paltosunun yakasını indirdi. Şapkasını çıkardı. Adamakıllı seyrekleşmiş olan beyaz saçları kafasının çatlak ve lekeli derisine yapışmıştı. Oturduğu alçak arkalıklı yerli hasır sandalyede rahatlaştıktan sonra başını saza çevirerek gülümsedi. Bu sırada uzun, seyrek dişleri, donuk pembe diş etleriyle beraber dışarı fırlıyor, dudaklarının kenarından tükürükler sızıyordu.

Keman çalan uzun kafalı, esmer delikanlı eğilerek davavekilinin selamını iade etti. Melek başıyla belli belirsiz bir işaret yaptı; kucağındaki udun üzerine abanarak avaz avaz bağıran ihtiyar sanatkâr ise dünyanın farkında olmadığı için, şarkısına devam ediyordu.

* * *

Melek içinden, “Aman yarabbi, bu heriften kurtulamayacak mıyım?” dedi. Ömründe bu derece iğrendiği bir adama rast gelmemişti. Beş seneden beri hayatını sesiyle kazanıyor, sıkıştıkça vücudunu bu sese yardımcı yapmak mecburiyetinde de kalıyordu. Bu meslekte adam seçmek pek âdet değildi ama bunun da bir haddi vardı. Zaten bu tiksinmesinde Hüseyin Avni'nin suratının pek rolü yoktu. Melek'e asıl korkunç gelen onun yapışkan bir ifade taşıyan hareketleri ve siyah gözlüklerinin arkasında kirli bir paçavra gibi sallanan bakışlarıydı.

Diğer tutkunlarının ısmarladığı bir çayı bile hakir görmeyen ve bu eli açık hovardayı bir gülümseme ile tediye eden genç kadın, Hüseyin Avni'nin, evinden kim bilir ne sahnelerden sonra alıp kendisine hediye ettiği birkaç altın bileziği bir türlü koluna takamıyordu.

Kahvecinin söylediğine göre bu adam evvelce hukuk mahkemesi azasından imiş, sarhoşluğu yüzünden çıkarmışlar, çok az bir tekaüt maaşı alıyor ve üç çocuğu ile karısını davavekilliği ederek geçindiriyormuş. Hukuk mezunu olmayıp zabıt kâtipliğinden yetiştiği ve işine gücüne karşı hiç alakası olmadığı için yazıhanesine günde birkaç köylüden başka uğrayan olmazmış. Kahveci:

“Metelik yoktur herifte, nesine yüz verirsiniz?” diyordu. “Günde iki köylüye iki istida yazıp yarım kâğıt alır, onu da lokantacı Mahir'de rakıya yatırır, evde çoluk çocuk aç beklesin. Yaşından da utanmaz, ak sakalına da bakmaz, yazıhanesine uğrayan altmışlık köylü karılarına saldırır. Dayak yemediği gün yoktur. Şu kahvemize gelen efendilerin hiçbirinin ona yüz verdiğini gördünüz mü? Çamur gibi adamdır!”

Melek bu kasabaya geleli iki ay olmuştu ve Hüseyin Avni bir gece bile kahveye gelmemezlik etmemişti. Her akşamüzeri, yazıhanede mi olur, lokantada mı olur, bir miktar rakısını içer, daha ikinci kadehte titremeye başlayan adımlarla kahvenin yolunu tutardı. Bu genç, sıska ve esmer kadıncağızın biraz çatlak fakat yanık sesi onu çıldırtıyordu. Fakat onun bir kadına ısrarla yapışması için böyle bir sebebe de hacet yoktu. Bütün kadınlardan, en güzelinden en çirkinine, en küçüğünden en yaşlısına kadar öyle bir hava intişar ediyordu ki, çeşit çeşit olmasına rağmen müşterek bir hususiyeti haber veren bu kâh latif, kâh baş ağrıtacak kadar sakil kokular onun hurdalaşmış vücudunda ıstıraplı bir sarsıntı bırakarak yayılıyorlar, zavallıyı uykudan, hatta düşünmekten mahrum ediyorlardı.

Çürük dimağının nasıl imal ettiği insanı şaşırtan binbir türlü dalaverelerle karısını kandırıyor, bir sandık köşesinde, bir çıkın dibinde nasılsa kalmış olan kıymetli birkaç parça eşyayı aldığı gibi sazlı kahveye gidiyor ve birkaç şarkı isteyip çaldırdıktan sonra, getirdiği şeyleri küçük çırak Hamdi ile Melek'e yolluyordu.

Kemancıyı birkaç kere yazıhanesine çağırıp kuru zeytin ile rakı ikram etmişti. Bir efendiye masa arkadaşlığı etmekten gurur duyan genç Çingenenin Melek üzerinde lehinde tesir yapacağını ümit ediyordu.

Fakat artık sabrı tükenmişti. Yarım yamalak selamlardan ve pek kıstırdığı zamanlarda genç kadının ağzından dökülen “Nasılsınız efendim?” yollu bir hatır sormadan başka bir şey gördüğü yoktu. Halbuki ihtiyar etlerini seyrek fasılalarla kamçılayan ihtiras nöbetleri tahammül edilmez hale gelmişti. Oturduğu yerden Melek'e doğru bakarken, derhal fırlayıp saldırmak isteyen vahşi bir hisse kapılıyordu.

Birkaç akşam evvel kemancı vasıtasıyla kadını yazıhanesine davet ettiği halde bu teklifi, patron razı değil diye reddedilmiş, kemancıdan cevap bekleyerek geçirdiği yirmi dört saat, kız isteyip cevap bekleyen delikanlılara taş çıkartacak bir ümit ve yeis silsilesi halinde geçmişti. İki günden beri sabahtan akşama kadar içiyor ve binbir türlü planlar kuruyordu.

Aynı masada oturduğu kasaplar, kahvede içki yasak olduğu için çay fincanlarına koydurup getirttikleri konyakları içiyorlar ve ona da ikram ediyorlardı. Esrar sigaralarının dumanı Hüseyin Avni'nin kırmızı kapaklı gözlerini ve kuru genzini yakıyordu. Melek ihtiyar udinin sesini bastırarak:

Gece kapladı her yeri, Keder sardı dereleri, Esmerim vay vay. Düşman değil, sevda açtı Sinemdeki yareleri.

diye bağırdıkça Hüseyin Avni öne doğru eğiliyor, yere düşecek gibi oluyordu.

Bu şarkının bestesinde, sözlerinde ve Melek'in ağlar gibi bir ifade alan söyleyişinde garip bir zavallılık, bir yalvarma vardı. İhtiyar adam ağzının içinde bir şeyler mırıldanıyor, fakat ancak gırtlağını yırtar gibi dışarı fırlayan bir “Ah!” duyulabiliyordu. Bir aralık ufak ve buruşuk bir kâğıda bir şeyler karalayarak kemancıya gönderdi, biraz sonra saz eski bir şarkıya başladı:

Bir dâme düşürdü beni ki bahtı siyahım, Billahi bu sevdada benim yoktur günahım!

Bunu, kısa fasılalarla diğer kâğıtlar ve ihtiyarın haline uygun diğer şarkılar takip etti.

Kahvenin kapısı aralanarak içeri sekiz on yaşlarında bir kız başı uzandı. Kıvırcık saçları ıslak bir pösteki gibi ensesine yapışmıştı. Gözleriyle, şaşkın ve kararsız, etrafı süzdükten sonra oralarda dolaşan Hamdi'yi çağırdı, bir şeyler söyledi.

Hamdi, tek tük evlerine yollanmaya başlayan müşterilerin arasından sıyrılarak Hüseyin Avni'nin yanına geldi ve kara gözlüklerini düzeltmeye çalışan ihtiyara:

“Beybaba! Senin küçük kız gelmiş, evden istiyorlarmış!” dedi.

Sarhoşun yağlı yüzünün gerildiği ve seyrek sakallarının dimdik olduğu görüldü. Bir kedi gibi yerinden fırlayarak:

“Defolsun, beni burada bari rahat bıraksınlar!” diye homurdandı ve yumruğunu kapıya doğru uzattı.

Aralık kapı hemen kapandı, Hüseyin Avni tekrar iskemlesine çöktü.

Kahve adamakıllı tenhalaşmıştı. Kalanlar başladıkları partiyi herhalde bitirmek isteyen birkaç tiryaki oyuncudan ibaretti.

Biraz sonra saz da bitti. Ud torbaya, keman kutuya kondu. Udi, hiç konuşmayan ve etrafına bakınmayan bir ihtiyar, önündeki çay fincanını son bir defa diktikten sonra kahveciden gündeliğini alıp gitti. Kemancı, Hüseyin Avni'nin yanına gelerek:

“Nasılsın beybaba!” dedi, başıyla da “Ne idelim, bir türlü olmuyor işte!” der gibi bir işaret yaptı.

Sarhoş ihtiyar:

“E... Bu ne kadar sürecek ya? Bizde hal kaldı mı ya?” diye mırıldandı.

Melek patrondan parasını almış, kendisini hana kadar götürecek garsonun hazırlanmasını bekliyordu. Astragan taklidi eski bir mantonun içinde vücudu titriyor gibiydi. Siyah dekolte iskarpinleri çamurlanmış ve silinmemişti.

Hüseyin Avni yerinden fırladı. Genç kadına doğru yürüyerek onun koluna yapıştı:

“Ben götüreyim seni, ruhum!” dedi.

Melek vücudunun sıcak bir köşesine ıslak bir el dokunmuş gibi ürperdi.

“Teşekkür ederim... Hacet yok!” diye mırıldandı.

“Hacet yok olur mu ya? Bize de bu kadar cevretmek! reva mı ya? İnsanda tahammül bırakmıyorsun vallahi!”

Bu sözlerle beraber kadının zayıf kolunu daha çok sıktı. Melek hızla silkindi. Muvazenesini kaybeden davavekili dizlerinin üstüne düşerek alnını iskemlelerden birine vurdu.

Kalktığı zaman, sağ kaşının üst tarafında kırmızı bir şiş görünüyordu.

Bir eliyle gözlüğünü düzelterek:

“Nedemek istiyorsun yani?” dedi, sesi hırıltı gibi çıkıyordu.

Başını kemancıya çevirerek:

“Ulan!” dedi, “Nedir bu yaptığınız? Bu cilve biraz uzun kaçıyor!”

Kemancı kahve ocağı tarafında kayboldu.

Hüseyin Avni tekrar Melek'in koluna sarılmak isteyerek, bir adım attı. Genç kadın korkak gözlerle etrafına bakınıyordu.

Kahvede oyun oynayanlar ayağa kalkmışlardı. Bir kısmı kasketini alıp gidiyor, bir kısmı ihtiyar avukatla Melek'in etrafına toplanıyordu.

Esrar çeken kasaplar başlarını birbirlerine yaklaştırmışlar, susuyorlardı.

Tavandaki lüks lambaları parlayıp sönerek ömürlerinin azaldığını bildiriyorlardı.

Patron kemancının hesabını kesmiş, o da kalabalığa doğru sokulmuştu.

Hüseyin Avni etrafının farkında değildi. Genç kadının tekrar eline geçirdiği kolunu titrek parmaklarıyla sıkarak, “Sen geliyor musun şimdi?” dedi.

Melek kısaca:

“Hayır!” diye cevap verdi. Fakat ne yapacağını kestiremeyerek olduğu yerde kaldı ve sağa sola bakındı.

Bu anda, birdenbire sol yanağı üzerinde sarhoşun terli elini hissetti. Birisi saçlarını çeker gibi oldu ve müthiş bir acı duydu.

Başka birisi onu yakaladığı gibi birkaç adım öteye götürdü, bir iskemleye oturttu; bu, kendisini hana götürecek olan garsondu.

Kahveci ile iki çırağı birkaç adım ilerde, yere eski bir çul gibi yığılmış olan avukatı tekmeliyorlar, kafasına gözüne yumruk vuruyorlardı. Biraz sonra çıraklar çamurlara bulanan sarhoşu bacaklarından ve kollarından yakalayıp kahvenin önüne, yağmurun altına bıraktılar.

Melek birkaç dakika iskemlede ses çıkarmadan oturduktan sonra çırağa:

“Haydi gidelim!” dedi.

Dışarı çıktıkları zaman, kahvenin üç ayak taş merdiveninin dibinde Hüseyin Avni'nin hâlâ yattığını ve yağmurdan iliklerine kadar ıslanan küçük kızının onu kaldırmak için şurasından burasından çekelediğini gördü. Onları birkaç adım geçtiler, kızcağız çıkanları fark etmemişti.

“Babacığım, ne olursun babacığım, hadi gidelim!” diye ağlıyordu.

Nezleli sesi, artık biraz hafiflemiş olan yağmurun şıpırtılarına karışıyordu.

Melek yanındaki garsona:

“Şu adamı kaldırıversene!” dedi.

Beraber geri döndüler. Küçük kız hâlâ babasının etrafında dolaşıyor, hıçkırıklarla kesilen bir sesle, kendi kendine söylenir gibi, yalvarıyordu:

“Babacığım, hadi gidelim. Annem söz verdi, içtin diye kavga etmeyecek... Bir şey getirmedin diye de kavga etmeyecek... Hiç kavga etmeyecek...” Bir müddet susuyor, sanki cevap bekliyor, sonra:

“Hadi kalksana, ne olursun!” diye tekrar ağlamaya baş- İlyordu.

Yanına gelenlerin yüzüne baktı. O nezleli sesiyle, ehemmiyetsiz bir yardım ister gibi:

“Kaldırıversenize, ne olur!” dedi. “İki gündür eve uğramıyor, hepimiz açız. O gelmeyince annem büsbütün sinirlenip bizi dövüyor, gidin getirin diyor!”

Melek ve garson, Hüseyin Avni'nin kollarına yapıştılar. Sarhoş sızmıştı. Yerinden güç oynuyordu. Islak paltosu sıska vücudundan daha ağırdı. Ayaklarını yerde sürüyerek birkaç adım götürdüler. Biraz gevşek bırakınca olduğu yere çöküyordu. Hiçbir şey söylemeden onu sürüklemeye devam ettiler. Küçük kız önlerine düşmüş, yol gösteriyordu.

Zifiri karanlık sokaklarda Melek dizlerine kadar çamura battığını hissetti. Her adımda bir çukur vardı. Epeyce uzun bir müddet yürüdükten sonra alçak bir bahçe duvarının önünde durdular. Kız alışkın bir elle iki kanatlı kapının demir halkalarını bulup takırdattı. Biraz sonra içerde bir kapı gıcırdadı, çamurlu bahçede takunyalı ayakların sesi duyuldu, kapının bir kanadı açıldı ve elinde titrek ışıklı bir idare lambasıyla sıska bir kadın vücudu göründü.

Gözleri evvela lakayt bir bakışla sarhoşu, sonra büsbütün manasız bir ifade ile genç kadını süzdü. Küçük kızın nezleli sesine pek benzeyen boğuk bir sesle:

“Demek şimdiki de sensin ha?” dedi.

Melek hiçbir şey söylemedi. İki kadın bir müddet bakıştılar. Garson sarhoşu kapının iç tarafına, duvarın dibine bıraktı. Küçük kız kapının bir kenarında hâlâ ağlıyor ve ara sıra burnunu çekiyordu.

Damların kenarından tek tük damlalar düşüyor ve boguk sesler çıkararak sokağın çamurlarına gömülüyordu. Melek yavaşça elindeki çantayı açtı, içinden dört beş altın bilezikle bir çift küpe aldı. Kendisine hayretle bakan sıska kadına uzatarak:

“Alın bunları... Bunlar sizin galiba...” dedi. Sonra başını azıcık önüne eğerek:

“Bana bunları boşuna vermişti...” diye ilave etti.

Gitmek için döndü. Kapının kenarına dayanmış duran küçük kızı gördü. Kendini tutamayarak onu kolundan yakaladı ve çekti, sırsıklam saçlarından tuttuğu başını göğsüne bastırdı. Sonra eğildi, şaşkın şaşkın kendine bakan kızın yaşlardan ve yağmurdan ıslanmış yüzünü sıkı sıkı öptü.

Bir kabahat işliyormuş gibi çabuk ve sinirli hareketlerle çantasını tekrar açtı, biraz evvel aldığı bir buçuk lira yevmiye ile dünden kalan yirmi otuz kuruş parayı kızın avucuna sıkıştırdı.

Sonra hiç arkasına bakmadan, yanı başında sessizce yürüyen garsonla beraber, çamurlu yollardan geriye, kendisini bekleyen han odasına döndü.$kitap$, 1335) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 2, $kitap$Çaydanlık$kitap$, $kitap$Hastanenin bodrum katındaki küçük ve pencereleri demir parmaklıklı odada beş kişi yatıyorduk.

Hapishanenin doktoru ve reviri olmadığı için hasta mahpuslar ağırlaşıncaya kadar koğuşlarında kalırlar ve araba parası tedarik edebilirlerse belediye doktorunu getirtirlerdi. Ak saçlarını pek itina ile ortadan ikiye ayıran bu ihtiyar ve zayıf adamcağız, yüzünde besbelli bir tiksinmeyle, ellerini sürmeden hastalara bakar ve mevcut olmayan bir mesuliyetten korkarak, ekserisini hastaneye havale ederdi.

Fakat hastanede mahpuslara ayrılan koğuş beş kişiden fazla almadığı için, mütehassıs tarafından —asla yaptırılamayacak olan- bir reçete ile birlikte geri gönderilen mahpusların, yol kenarlarında oturup dinlenerek ve kelepçeli ellerine jandarmaların sıkıştırdığı bir sigarayı hırsla çekerek hapishane yolunu tuttukları her zaman görülürdü.

Ben bir kulak sancısı yüzünden yatıyordum. Bir bardak sıcak suya damlatılan buğuyu bir kesekülah vasıtasıyla sabah akşam burnuma çeker, nadiren kitap okur ve çok zaman gözlerimi beyaz sıvalı tavana dikerek uzanırdım.

Yanımdaki yatakta, esrarkeşlikten dolayı altı ay hastanede tedaviye mahküm edilen bir bakkal vardı. Hemen hemen hiç odada durmaz, koridorda jandarmalarla ahbaplık ederdi. Hasta olmadığı ve uzun zamandır burada yattığı için hademeler ve jandarmalarla arası pek iyiydi ve günlük esrarını tedarikte hiç sıkıntı çekmiyordu.

Onun ötesinde, rüşvet ve irtikâptan iki buçuk seneye mahküm eski icra memuru Süleyman Efendi yatıyordu. Hastalığı zatürreeydi, fakat ihtiyarlığına rağmen tehlikeyi atlatmış görünüyordu. Genç dahiliye mütehassısı sabahları vizitede gülerek sırtını okşuyor ve:

“ Yakayı kurtarıyorsun, Beybaba!” diyordu.

Diğer iki hasta, adam vurmaktan on beşer seneye mahküm iki köylüydü. Biri hasmını, öteki su meselesinden tarla komşusunu öldürmüştü. Her ikisi de bir türlü iyi olmayan bir bağırsak hastalığı çekiyorlardı. Müthiş zayıflıkları ve sapsarı yüzleri, onları, insanı şaşırtacak kadar birbirine benzetiyordu.

Odadakilerin içinde Süleyman Efendi'den başka konuşan yok gibiydi.

Esrarkeş bakkal yatağında bulunduğu zamanlar, bağdaş kurup oturur ve gözlerini beyaz boyalı karyolanın ayakucuna dikerek saatlerce susardı.

İki köylüden biri yataktan kalkamayacak kadar halsizdi. Bütün gün başını duvardan tarafa çevirip yatar, hiç kımıldamazdı.

İsmi Satılmış olan diğer köylü bir parça daha dermanlıydı. Ara sıra konuştuğu da olurdu. Hatta bir kere ormanda nasıl pusu kurup babasını vuran adamı devirdiğini bile anlattı.

Fakat Süleyman Efendi, halsizliğine ve nefes almakta çektiği güçlüklere rağmen bütün gün hiç durmadan söylenirdi.

Sabahleyin erkenden yatakları düzeltmeye gelen hademelere çatmaktan başlayarak, kahvaltı getiren hastabakıcıya, hatır soran hemşireye, vizite yapan doktora boyuna dırlanırdı. Kendisini memnun etmeye imkân yoktu. Karşısına kimi alırsa derhal ötekilerden şikâyete başlıyordu. O kadar ki, esrarkeş bakkal hakkında ağzına geleni söyleyip, benim dinleyip dinlemediğime bakmadan:

“Nasıl, dediğim gibi değil mi?” diye sorarken, bakkal içeri girince, onu yatağının kenarına oturtur, bana da duyuracak bir sesle benden bahsederdi:

“Aptal mıdır nedir? Boyuna kitap okuyup düşünür. Biz de çok okuduk ama faydası olmadı. Neyine kibirlenir acaba? Biz de efendiyiz ama kimseye kem baktığımız yok...”

Karşısındaki, bazen bir bahane bulmaya bile lüzum görmeden kaçıncaya kadar o devam ederdi. Ara sıra yorgunluktan gözlerini kapayıp başını yastığa koyarak dinlenir, yahut öksürük nöbetine tutularak gözleri yerinden fırlar, fakat biraz kendine gelir gibi olunca yeniden söylenmeye başlardı.

“Aman!.. Doktor mu bunlar... Ben onlardan iyi anlarım bu işlerden... Bacak kadar çocuk gelmiş de bana akıl öğretecek. Hardal lapası neyse, onu biz de yaparız. Zaten doktora da ben söyledim... Ama o iğneleri lüzumsuz yere vuruyor... Satlıcana iğne kâr eder mi? Sonra tutmuş “çay içme” diyor. Allah Allah... Çaydan da zarar geldiği görülmüş mü?..”

Sözünün burasında bağırırdı:

“Satılmış... Getir çaydanlığıl..”

Satılmış, uzandığı yataktan fırlar, eski ve kocaman hastane terliklerini sıska ve topukları balmumu gibi sararmış ayaklarına geçirir, kızgın sac sobanın üzerinden çaydanlığı ve pencereden çay fincanını alarak “Beybaba'nın yanına varırdı.

Süleyman Efendi, Satılmış”, fikrini almaya lüzum görmeden kendisine hizmetçi seçmişti. O kadar salahiyet ve tabiilikle emirler veriyordu ki, itaat etmemek oğlanın aklından bile geçmiyordu.

“Satılmış, oğlum, uzat şu tükrük hokkasını”, yahut “Satılmış, candarmaya seslen, şu çeyreği de ver, bana şeker alsın!..” dediği zaman, sıska delikanlı değnek gibi parmaklarıyla karyola demirlerine tutunur ve söyleneni yapardı. İhtiyarın tahakkümü karşısında candarmalar bile itiraz edemiyorlar, ardı arası kesilmeyen angaryalara, ara sıra söylenerek de olsa tahammül ediyorlardı.

Satılmış çay bardağını doldurup Süleyman Efendi'ye uzatınca ihtiyar doğrulup sırtını duvara dayar, tepesindeki saçları dökülmüş kocaman başını ağır ağır sallar, ağzına dökülen gür bıyıklarını sıvazlayarak içmeye hazırlanırdı. Onu bu vaziyette gören hemşireler birkaç kere sırtını duvara vermemesini, yorgandan çıkmamasını söyledilerse de o arkalarından istihfaf! dolu bir gülüşle baktı ve bildiğini yapmaya devam etti.

Çayını içtikten sonra Satılmış'tan çaydanlığı tekrar ister, kopuk kapağı kaldırarak içine bakar, sonra bir çiftlik bağış- İlyormuş kadar ehemmiyetli bir velinimet tavrıyla:

“Bunu da sen iç!” diyerek ona bir şeker uzatırdı.

Çay içini biraz ısıtıp öksürük nöbetlerinin arası uzayınca çenesi büsbütün açılıyordu. Odada herhangi birimiz herhangi bir meseleden bahsedecek olsak derhal lafı yarıda kestiriyor:

“O senin bildiğin gibi değil!..” diye kendisi söze başlıyordu. Herkesin bir kusurunu bulur, herkese bir şey, hatta birçok şey öğretmeye kalkardı. Zavallı Satılmış nasıl vukuat işlediğini anlatırken bile Süleyman Efendi'nin müdahalesinden kurtulamamış, kendi başından geçen vakanın doğrusunu ihtiyardan öğrenmek mecburiyetinde kalmıştı. İhtiyar adam öksüre öksüre:

“Yok, yok... Senin bildiğin gibi değil... Sen orada yatarsan adam değil kuş bile vuramazsın... Pusuyu nereye kurduğunu bile bilmiyorsun...” diyerek cinayet mahalline dair uzun tafsilata girişiyor ve asıl fail bu izahatı hayret, hatta biraz da hürmetle dinliyordu. Bu ihtiyar efendinin dedikleri gerçi hakikate uygun değildi, ama öyle bir akıllıca sayıp döküyordu ki, herhalde doğru olacaktı.

Mevsim ilkbahar başlangıcıydı. Odanın küçük sac sobası hiç durmadan yanıyordu. Akşam serinliği basınca koridorda üşüyen candarmalar da iskemlelerini alıp içeri giriyorlardı.

Sönük ampulün ışığı altında, silahlarını kucaklarına dayayıp bekleşiyorlar, ara sıra esrarkeş bakkalla yârenlik ediyorlardı.

Akşamları ateşi yükseldiği halde Süleyman Efendi de onlara laf yetiştirmekten geri kalmıyordu. Jandarmalara kâh nasihat verir, kâh onları azarlar veya ateşi biraz daha yükselirse, abuk sabuk söylenip bağırmaya başlardı.

Son günlerde hastalığı tekrar ağırlaşmıştı. Bunda hem geceleri arkasına hardal lapası korken sırtını yarım saat açık bırakıp üşüten hastabakıcıların, hem de kendisinin kabahati vardı. Odanın sık sık bozulan havasını değiştirmek için pencereyi açtığımız zaman, yorganına iyice sarılmasını söylediğimiz halde, o dinlemez, göğsünü açıp pencereden gelen rüzgâra vererek:

“Bu rüzgâr adama dokunmaz... Sizin bildiğiniz gibi degil... Bu rüzgâr Takkeli Dağ'dan geliyor. İnsana şifa getirir...” diye mart rüzgârını hasta ciğerlerine çekerdi.

Satılmış günde bir bardak az şekerli çay mukabilinde ona hizmetkârlık etmeye devam ediyordu. Aylardan beri perhiz eden midesi doktordan gizli içtiği bu birkaç yudum sıcak mayii' belki de hasretle bekliyordu. Yalnız Süleyman Efendi artık çaylarını sırtını duvara dayayarak içemiyordu. Satılmış yardım etmezse üstüne döktüğü bile oluyordu. Elleri titremeye, gözleri adamakıllı çökmeye başlamıştı. Köylü delikanlısını esrarkeş bakkalın yatağına oturtup:

“Senin bildiğin gibi değil... Öyle adam öldürülmez... Bak ben sana anlatayım...” derken birdenbire sözü sapıtıyor:

“Başkâtip çaldığı paralarla iki ev aldı da yine kolunu sallaya sallaya geziyor. Hapislik bize düştü” diye, başka zaman hiç ağzına almadığı mahkümiyetinden bahse başlıyordu. Cezasının bitmesine bir buçuk ay kalmıştı. Bunun için haftada bir iki kere uğrayan oğluna dışardaki işleri hakkında talimat veriyor ve on sekiz yaşında kadar göründüğü halde gözleri beş yaşında bir çocuk şaşkınlığı ile odada dolaşan biraz aptalca oğlu, bu sözleri hiç cevap vermeden, tasdik makamında başını sallaya sallaya dinliyordu.

Birkaç gün içinde ihtiyar büsbütün fenalaştı. Yüzünün kemikleri fırlayıvermiş, gözleri garip bir parlaklıkla daha çukura gömülmüştü. Günün ekseri saatlerinde kendinden geçmiş olarak yatıyor ve sayıklıyordu. Geceleri çırpınıyor, boğulacak gibi öksürüyor ve durmadan inleyerek hiçbirimizi uyutmuyordu. Esrarkeş bakkal iki gece uykusuzluktan sonra:

“Hâlâ geberemedi yahu!..” diye söylenmeye başlamıştı. Yalnız Satılmış hizmetinde kusur etmiyor, ihtiyarın her sayıklayışında yastığından başını doğrultarak:

“Bir şey mi istedin, Beybaba!” diye soruyordu.

Nihayet bir gece sabaha karşı ses kesildi. Son günlerde sık sık bizim odaya uğrayan nöbetçi hemşireler derhal bir sedye getirterek ölüyü kaldırdılar. Yatakları dışarı çıkardılar. Daha onların işi bitmeden dördümüz de derin bir uykuya dalmış bulunuyorduk.

Hemen sabah vizitesinden sonra bizim odanın önündeki koridorda ayak sesleri ve konuşmalar peyda oldu. Candarmalardan biri başını kapıdan uzatarak:

“Beybaba'nın soyu sopu buraya toplandı!” dedi.

Biraz sonra ölenin aptal oğlu içeri girdi. Babasının çıplak yatağına oldukça büyük bir bohça sererek pencere içlerinde ve yatak altlarında ölüden kalan ne varsa onun içine doldurmaya başladı. Birkaç kere bakkalın eşyasına da el attı, fakat o hemen müdahale etti:

“Bırak o saati... Babanın öyle saati var mıydı? Açıkgözlük etmel..”

Oğlan ne bulduysa derleyip toplayarak dışarı çıktı, Bu sırada kapının aralığından koridorun bir parçası göründü. Dışarıda birkaç kadınla bir sürü çocuk vardı. Bütün akraba gelmişe benziyordu. Bunların arasındaki şişmanca ve yaşlıca bir kadın, oğlanın dışa çıkardığı bohçayı yere serdirip açtırdı. İçindekileri birer birer saydı. Sonra telaşla oğlana dönüp bir şeyler söyledi. Tekrar içeri giren çocuk etrafına bakınarak:

“Bizim çaydanlık nerede?” diye sordu.

Dört beş günden beri çay pişirilmediği için bu kapağı kopuk, sırları dökülmüş küçük emaye çaydanlık ortadan kalkmıştı. Herhalde Satılmış bir yere koymuş olacaktı. Kendisini biraz evvel midesinden su almak için laboratuvara götürmüşlerdi.

Esrarkeş bakkal:

“Telaş etme bulunur!” dedi.

Bu söz üzerine kapıdan içeri şişman ve kıpkırmızı bir kadın başı uzanarak:

“O da ne demekmiş? Helbet bulunacak!..” dedi, sonra oğluna dönerek, sertçe:

“Sen bunlara bakma, aramana bak Vecihi, belki başka şeyler de kalmıştır...”

Fakat çaydanlık ortada yoktu. Satılmış'ın karyolasının başucunda sallanan ve zavallının varını yoğunu içinde taşıyan Amerikan bezinden bir torbayı dışından adamakıllı sıkıştırıp yokladılar; içinde çaydanlığa benzer bir şey yoktu.

Kadın kapının önünde söylenip duruyordu. Oradan geçen bir hemşireyle bir hastabakıcıyı durdurdu, onları da alıp içeri girerek hep beraber etrafı aramaya başladılar.

Daracık odada birbirlerini itip kakarak yatakların altını, soba odunlarının yığılı durduğu köşeyi, hastaların torba ve bavullarını karıştırıyorlardı. Ben yüzümü duvara çevirmiş, sessiz yatıyordum. Ölenin karısı arkamdan dürterek, “Hişt, görmedin mi çaydanlık nereye gitti?” dedi. Hemşire atıldı:

“Hastaları rahatsız etmeyin, sonra bulunur!” Fakat kadın bunu bekliyormuş gibi bağırmaya başladı:

“Ne demekmiş sonra bulunur!.. Şimdi bulunmazsa gitti gider, dahi gider... Hanım, burası neresi? Mahpus koğuşu, hırsız yatağı. Adamın gözünden sürmeyi çalarlar. Uğurlu adamın burda işi ne..” Sonra bize dönerek tehdit eder gibi:

“Söyleyin bakayım, nerede?.. Hanginizdeyse çıkarsın!..” dedi ve gözlerini teker teker hepimizin üzerinde gezdirdi.

Hemşire onu kolundan tutarak yavaşça dışarı aldı, fakat karı bir türlü susmuyor:

“Müdüre çıkacağım, başhekime gideceğim...” diye koridorları çınlatıyor ve candarmaların koluna yapışıp:

“Haydi evladım, siz bilirsiniz usulünü, şunları söyletiverin de nereye koydularsa çıkarsınlar!” diyordu.

Bu aralık iki hademenin kolunda Satılmış içeri girdi. Çektiği azaptan sonra bitkin bir haldeydi. Daha kapıdayken bakkal kendisine sordu:

“Ulan Satılmış, ihtiyarın çaydanlığını gördün mü?”

Köylü, hademelerin yardımıyla yatağına yatarken, başıyla evet diye işaret etti, sonra hademelerden birine:

“Getiriver!” dedi. Başını bize çevirdi:

“Akşam Beybaba ağırlaşıverdi...” dedi. “Baktım vakti gelmişe benzer, başında candan adamı yok, ağzına bir yudum su akıtacak oldum. Çaydanlığı hademe İsmail'e verip mutfağa saldım. Ilıkça su getirsin dedim... Su gelmeden rahmetli can teslim etti. Nasip değilmiş. Kısmeti bu kadarmış...”

Hademe İsmail çaydanlığı getirip kadına verdi. Ana-oğul bohçayı yeniden bağladılar.

Bu aralık hastanenin idare müdürü oraya geldi ve kadına bir şeyler söyledi. Kadın, yüzü tekrar kıpkırmızı olarak:

“Ne demekmiş 0?... Devlet elinde can verdi, ölüsünü de devlet kaldırır. Elimi sürmem. On para da vermem. Ahir vaktinde kocamı hapishane köşelerinde öldürdünüz de ölüsünü bana mı kaldırtacaksınız... İstemem. Ne yaparsanız yapın...”

Bohçayı oğlunun koluna takarak:

“Ne duruyorsun, yürü..” dedi. “Az daha dursak bizi soymaya kalkacaklar...” Oradaki diğer kadınlara ve çocuklara döndü: “Hadisenize siz de!”

On yaşlarında kadar bir oğlan:

“Amcamı bir görmeyecek miyiz?” dedi.

“İstemem... Göremem... Yüreğim kaldırmaz. Aslan gibi ayalimi kim bilir ne hallere koydular. Amanın çocuklar... Yürekler dayanır mı... Yandım!”

Avaz avaz bağırarak ağlıyordu. Kocasının meziyetlerini, haksız yere damlarda öldüğünü sayıyor, ruhunun bütün rikkatiyle hıçkırıyordu.

Bu sefer oğlu onu itmeye başladı. Çoluk çocuk ağlaşarak koridorun öbür ucuna doğru uzaklaştılar.

Bu sırada içeri giren hademe İsmail'e köylü Satılmış:

“Şu torbayı çözüver!..” dedi.

Amerikan bezi torbanın ağzını açtı, içinden bir çift yün çorapla bir iki çevre ve bir kat çamaşır, en sonra da küçük bir kese çıkardı. İçini önüne boşalttı. Beyaz yatak örtüsünün üzerine üç tane on kuruşluk yuvarlandı. Satılmış bunlardan ikisini İsmail'e uzatarak:

“Al şunu da, sevaptır, bir testi alıver. Rahmetliyi mezarda kefensiz yatıracaklar, hiç olmazsa toprağına iki testi su döküver...” dedi.

Torbasını tekrar toplayıp başucuna astı, halsiz başını yastığa koyarak gözlerini bembeyaz tavana dikti...$kitap$, 1265) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 3, $kitap$Ayran$kitap$, $kitap$Köyden istasyona giden yol, eriyen karlarla diz boyu çamurdu. İki mızrak boyu yükselen güneş, tarlaları hâlâ örten karların üzerinde pırıltılarla ve göz kamaştırarak yanıyor, fakat yoldaki pis su birikintilerine vurunca donuk sarı bir renk alıp boğuluyordu.

Kocaman ve altı çivili kunduralarını çıplak ayaklarına geçirmiş olan küçük Hasan, sağ koluna aldığı güğümü, ara sıra dinlenerek sürüklemeye çalışmaktaydı. Bazen sol elindeki çinko maşrapayı yere bırakarak ağır yükünü vücuduna daha az ağrı verecek bir şekilde kavramak istiyordu. Ağzına kadar ayranla dolu olan güğümün alt kenarı her adım atışında dizlerine vurmakta ve dirseğine kadar geçirdiği sapı, kolundan kurtulup önüne yuvarlanmak ister gibi, ileri hamleler yapmaktaydı. Kunduralarının arka tarafı o kadar dışarı doğru eğilmişti ki, çocuğun topukları ayakkabının ökçesine değil, doğrudan doğruya çamura basıyordu.

Yaz kış, her gün gitmeye mecbur olduğu bu iki saatlik yol bu sefer daha uzamışgibiydi. Tam yarı yolda bulunan küçük ve kuru söğüt ağacı henüz ufukta ve sisler içindeydi.

Küçük Hasan senelerden beri gördüğü şeylere alakasız gözlerle bakıyordu. Kuru sazların arasında çorak ovayı oyarak geçen ve ta yanına gelmeden farkına varılmayan dört adım genişliğindeki küçük derenin, yan yana uzatılmış üç kalastan ibaret köprüsü artık çökecek kadar sallanmaya başlamıştı.

Biraz daha yukarda, küçük bir sırta dayanarak ovaya bakan değirmenin uğultusu duyulmuyordu. Bu kış günlerinde üç gün işlerse beş gün işlemiyor, kapısının önündeki, yaprakları dökülmüş üç söğütle tamamen terk edilmiş bir viraneyi andırıyordu.

Küçük Hasan hiçbir şey düşünmeden ilerliyordu. Ne evde kendisinin dönmesini bekleyen iki küçük kardeşi, ne de dört saat uzaktaki nahiye merkezinde hizmetçilik yapan anası bu anda aklında değildi. Ayranını satıp satamayacağını da düşünmüyordu. Kafasında yalnız bir şey vardı: Bu yolu tekrar yürümek, geri dönmek mecburiyeti...

Uzun bir ağlamanın sonundaymış gibi içini çekti. Maşrapayı tuttuğu sol elinin çatlaklarla örtülü üst tarafı ile burnunu sildi. Gözlerini ileri çevirince istasyona yaklaştığını gördü.

İki tarafı çıplak dağlarla çevrilen bu upuzun ovanın tam orta yerinde yapayalnız duran ve etrafındaki yapraksız akasyalarla daha zavallı görünen bu soğuk bina, oraya rastgele atılmış bir taş parçasını andırıyordu. Günde iki defa geçen posta treni bile, ne diye bu manasız yerde duruyorum diye hayret eder gibiydi ve birkaç dakika durduktan sonra kalkarken çaldığı düdükte keyifli bir ıslık edası vardı.

Küçük Hasan, istasyonun tahta parmaklıkla ayrılan hududuna gelince biraz dinlendi, sonra yine tahta parmaklıklı kapıyı aralayarak içeri süzüldü.

İstasyon binasıyla raylar arasında kalan dört beş adım genişliğindeki yerde, heybelerinin üstünde oturan iki köylüyle kaputunun içinde büzülmüş gibi duvara dayanan bir candarmadan başka kimse yoktu. Burası öyle tren zamanı çeşit çeşit kebapçılar, gazozcular, yemişçilerle dolan büyük istasyonlardan değildi. Ancak yazın civar köylerden kara üzüm, kavun, karpuz getiren beş on köylü burasını canlandırırdı. Kışın ise küçük Hasan'la, üç dört günde bir küçük bir küfe kış armudu getiren topal ve ihtiyar bir köylüden başka kimse ortalıkta görünmezdi. Tren geldikçe rahatsız edilmiş bir suratla ortaya çıkan istasyon memuru, işi biter bitmez derhal odasına çekilir, bütün gününü, on senelik akümülatörlü radyosundan bir ses çıkarabilmek için asla yeis getirmeden uğraşmakla geçirirdi.

Bugün kış armudu satan köylü de ortada yoktu. Küçük Hasan güğümü yerin ıslak kumları üzerine bırakarak rayları seyre daldı. Her gün yüzlerce adamı bilmediği bir yerden alıp bilmediği bir yere götüren bu upuzun ve sonu olmayan demirlerin arasında, gelip geçen lokomotiflerin bıraktığı siyah yağ lekeleri görülüyordu.

Keskin bir düdük sesiyle irkildi. İstasyona gelen tren, kendini haber veriyordu. Lokomotif tam yağ lekelerinin üstüne geldi ve durdu.

Küçük Hasan, kurulu bir makine gibi, güğümü ve maşrapayı yakalayarak trenin boyunca koşmaya ve başını pencerelere kaldırarak:

“Ayran, ayran, temiz ayran!” diye bağırmaya başladı.

Yazın “buz gibi!” diye bağırırdı; şimdi, bu soğuk havada, sanki her ayran kelimesinin başında hâlâ o “buz gibi” sıfatı vardı. Kimse başını çevirip bakmıyordu bile. Trenin hemen hemen bütün camları kapalıydı, açık olan bir iki tanesinde de boyalı saçlı, yün bluzlu kadınlar duruyordu.

Küçük Hasan'ın gözleri, delecekmiş gibi, kapalı camlara dikiliyor ve bunların arkasında teneke maşrapadan ayran içebilecek insanlar; hali vakti yerinde köylüler, boyunbağsız esnaflar, izinli giden askerler, hasılı susamış kimseler arıyordu.

Bir baştan bir başa üç kere koştu. Güğümün keskin kenarlı dibi ince bacaklarına çarpıp acıtıyor, fakat o, azıcık yüzünü buruşturarak:

“Ayran, temiz ayran!..” demeye devam ediyordu.

Dört bardak, hiç olmazsa dört bardak satabilseydi. Buna mukabil alacağı on kuruşla eve bir kara ekmek götürebilirdi.

Onun gelmesini, aç bir uyuşukluk içinde dört gözle bekleyen iki küçük kardeşinin hayali gözünden şimşek gibi gelip geçiyor ve o hep bağırıyordu:

“Temiz ayran... Temiz...”

Annesi hizmetçi bulunduğu yerden haftada bir kere, birkaç saat için geliyor, yanında biraz yufka, birkaç soğan, bazen de yarım testi pekmez getiriyordu. Fakat bunlar, üç tane aç mideye iki gün bile yetmiyordu... Ondan sonra iki kardeşi beslemek vazifesi küçük Hasan'a düşüyordu. Biri iki, öteki beş yaşında olan bu sıska çocukların bütün işleri, basık tavanlı bir damdan ibaret olan evde ellerine ne geçerse yemekten ibaret gibiydi. Küçük Hasan her gün yoğurt çalmak için kendisine lazım olan mayayı onların yetişemeyeceği ve bulamayacağı bir yere —tavan direklerinin duvarla birleştiği köşeye— saklamaya mecbur oluyor ve her gün, istasyonda bulunduğu sırada, bu iki aç midenin, kendileriyle aynı çatı altında aynı açlığı çeken ihtiyar keçiyi bile yiyeceklerinden korkuyordu.

Çok akşamlar, koltuğunun altında getirdiği ekmeği ortaya koyarak ayran boşaltmak için bir toprak çanak getirmek üzere ocağın yanındaki köşeye gider, sofra başına döndüğü zaman o balçık gibi ekmekten ortada bir şey kalmadığını dehşetle görürdü. O zaman kendisi bir çanak ayran içer, açlığa alışmış olan midesinin hafif ezilmelerine kulak asmadan, eski bir pösteki üzerinde yatan kardeşlerinin yanına, delik deşik ve yağlı bir yorganın altına sokulurdu.

Onu asıl dehşete düşüren, kardeşlerinin bu kuyu gibi daima yutan ve hiç doymayan mideleri değildi; eli boş olarak eve döndüğü zaman, bu iki sıska mahlukun kendisine nasıl parlak ve büyümüş gözlerle ve nasıl sonsuz bir kinle baktığını hatırlayınca tüyleri ürperiyordu. Şimdi de bu korkuyla avazı çıktığı kadar bağırdı:

“Ayran... Ayran!..”

Trenin üçüncü mevki vagonlarından birinin penceresi indirildi. Uzun boyunlu, kasketli, kır bıyıklı bir baş uzanarak:

“Ver bakalım bir tane!” diye seslendi.

Küçük Hasan maşrapayı titreyerek uzattı. Adam minimini gözlerini maşrapanın içine dikerek sindire sindire içiyor ve sulu ayranı bıyıklarının ucundan yakalıksız gömleğine damlatıyordu.

Maşrapayı uzatarak:

“Doldur bir daha!..” dedi.

Onu da içtikten sonra yeleğinin cebinden bir onluk alıp aşağı attı:

“Ver beş kuruşl..”

Küçük Hasan:

“Yok kil” dedi ve etrafına bakındı. Ortalıkta istasyon memurundan başka kimse kalmamıştı. O da, hafiften kar çiselemeye başladığı için, boynunu içeri çekmiş, trenin kalkmasını bekliyordu. Çocuk güğümünü olduğu yerde bırakarak ona koştu, parayı uzattı:

“Şunu iki çeyrek yapsana!..” dedi.

Memur cevap vermeden arkasını döndü ve hareket kampanasını çaldı.

Trenin penceresindeki uzun boyunlu adam eliyle işaret ediyor:

“Gelsene ulan!” diye bağırıyordu. Küçük Hasan o tarafa koştu. Penceredeki:

“Ver on kuruşul..” dedi.

Çocuk derhal parayı uzattı. Tren yavaşça harekete geçmişti. Adam parayı yine yeleğinin cebine koyduktan sonra, çaresiz bir eda ile:

“Yok çeyreğim, ne yapalım!” dedi.

Vagon küçük Hasan'dan beş altı adım uzaklaşmıştı. Uzun boyunlu adam, pencereden sarkarak:

“Hey, çocuk, hakkını helal et!” diye bağırdı. Küçük Hasan hiçbir şey anlamıyormuş gibi bakakalmıştı. Tren hızlanıp uzaklaşıyordu. Tekerleklerin gürültüsü arasında adamın sesi tekrar duyuldu:

“Helal et bakayım, helal et!.. Hadi!”

Küçük Hasan bir şeyler mırıldandı. Sonra güğümünü alarak istasyon duvarının kar tutmayan bir kenarına çömeldi.

Kar adamakıllı serpiştirmeye başlamıştı. Küçük Hasan eve eli boş dönmektense akşam trenine kadar beklemeye karar verdi.

Soğuktan donan ellerini ovuşturuyor ve annesinin keçi kırptıkları makasla kestiği kertikli saçlarını kaşıyordu. Rüzgârdan gözleri yaşarıyor ve mavi gözlerini saran kirpikleri çapaklanıyordu.

Akşama kadar bu köşede bekledi. Ara sıra ayağa kalkıp dizlerini ovuşturuyor, sonra tekrar çömelerek kafasının içindeki sisli boşluğa gözlerini çeviriyordu. Düşünmesi ve tahayyül etmesi kendisine hoş gelecek hiçbir şey mevcut olmadığı için, bu boşluk ona bir dinlenme gibi geliyordu. Birkaç kere anası aklına geldi. Onun ağlamaklı yüzünü görür gibi oldu. Üç küçük çocuğunu toprak bir damda bırakarak başka köylerde ve el yanında birkaçlokma için didinen bu kadına karşı garip bir merhamet duyuyordu. Bunda, biraz da, kardeşlerine karşı anasıyla aynı vaziyette bulunmasının tesiri vardı. Evdeki iki aç mahluk haftada bir gelen zavallı kadını da hep o kin dolu bakışlarla karşılarlardı. Kadıncağız, getirdiği bulgurdan yağsız bir çorba yaparken, kuru kuru hıçkırıklarla iktifa eder, evi bir parça düzeltmeye çalışır, akşama kadar kaldıktan sonra, bazen bir kelime bile konuşmadan çıkar giderdi. Küçük Hasan onun ağzından babasına veya herhangi bir akrabaya dair bir kelime bile duymamıştı. Zaten kendini bildiğinden beri bir an bile bunları merak etmiş değildi. Hayatı istasyonda ayran satmaktan ve küçük kardeşlerini beslemekten ibaret sanıyordu. Bunun için de bir tek korkusu vardı: Ya anam yine günün birinde eve gelip birkaç gün yatar, iniltiler içinde ve kendi kendine bir çocuk daha doğurur, beş on gün sonra onu da başıma bırakarak giderse, diyordu...

Bu yeni misafiri de doyurmak kendisine düşecekti. Köylü de onların evinden nedense uzak kalmayı tercih ediyordu. Kapılarını bir gün bir insanın açtığı görülmemişti. Hayat eskisinden daha feci olarak devam edecek ve Hasan, günden güne sütü azalan ihtiyar keçinin yardımıyla bu müthiş mücadeleyi başarmaya çalışacaktı. Gününün boş zamanlarını keçiyi otlatmak, karlı havalarda ise dere boyunda, bir karıştan kısa, kuru otlar bulup hayvana getirmekle geçirecekti.

Yazın işleri o kadar fena değildi. Sabahleyin serinde yola çıkarsa istasyona yorulmadan varıyor, hemen hemen bütün güğümü satıyordu. Cebine doldurduğu ufak paralar kadar, belki de daha fazla onu sevindiren bir şey de, köye dönerken yükünün hafif olacağı düşüncesiydi.

Sabah treninde bütün ayranı satamasa bile, akşam trenine kalıyor, fakat istasyona ekin getiren köylüler öğleyin ekmek yerken çok kere bütün güğümü haklıyordu.

Akşam treni saat dört buçukta geldiği için yazın ortalık kararmadan köye dönebiliyordu. Fakat bugün daha trene yarım saat kala istasyon korkutucu bir alacakaranlığa gömülmüştü. Ayazda ve karanlıkta kalkıp geri döneceğini düşünerek titredi ve hemen gitmek istedi. Fakat bu sırada odasından dışarı çıkan istasyon memuru trenin yakın oldugunu anlattı.

Trenin istasyonda durmasıyla kalkması bir oldu. Küçük Hasan kapalı ve puslu pencerelerin arkasında hayal meyal belli olan insan şekillerine bakarak trenin bir başından öbür başına koştu ve “Ayran, temiz ayran!” diye bağırdı, kocaman kunduraları ıslak kumlarda gıcırtılar yapıyor, karlar bağırmak için açtığı ağzına doluyordu.

Vagonların pencerelerinden dökülüp yerdeki su birikintilerine yayılan soluk mustatil ışıklar sıçraya sıçraya uzaklaşırken küçük Hasan güğümünü kavradı ve tahta parmaklıklı kapıyı iterek köyün yolunu tuttu.

Henüz karanlığa alışmayan gözlerine kar parçaları vuruyordu. Güğümün içindeki ayran her adımda çalkalanıyor ve garip sesler çıkarıyordu. Yavaş yavaş sırtından içeri işleyen rutubet onu titretmeye başlamıştı.

Hiçbir şey düşünmeden, hiçbir şey hissetmeden ve bir hayvan gibi yolunu alışkanlıkla bularak yürüyordu. Ovanın içerisine doğru daldıkça pabuçlarının ve güğümdeki ayranın sesine başka sesler de karıştı. Uzaklarda birtakım hayvanlar bağrışıyordu.

Müthiş bir korkuyla zangır zangır titremeye başladı. Adımlarını daha hızlı atmaya çalışıyor, fakat ayakları birbirine dolaşıyordu. Soğuktan uyuşan bacaklarında, güğümün her çarptığı yer dakikalarca sızlıyordu.

Karanlıktan, yüzünü kamçılayan kar ve rüzgârdan, dizlerine sıçrayan çamurdan ve duyduğu seslerden korkuyordu. Açlığı, sıska kardeşlerinin korkunç gözlerini, yorgunluğunu unutmuştu. Bir an evvel köye varmak, ocakta küllenen bir odun parçasıyla aydınlanan toprak dama girmek ve bir köşede saklanmak istiyordu. Ne yatmak, ne dinlenmek, sadece bir dört duvar arasında bulunmak... Bu geniş karanlıktan, bu seslerden kaçmak...

Ayakkabıları çamurda saplanıp kalmiştı. Yalınayak koşuyordu. Savrulan güğümden üstüne başına ve yerlere ayranlar saçılıyordu. Birbirine vuran dişlerinin arasından manasız korku sesleri fırlıyordu.

Uzaklardaki hayvan sesleri gitgide yaklaşıyor gibiydi. Halbuki yarı yoldaki kuru söğüt ağacını daha yeni geçmişti. Çapaklı gözlerini karanlığı delmek ister gibi açarak ilerilere baktı. Hiçbir şeyler göremedi. Havanın güzel olduğu gecelerde bile ışıkları ta kenarına gelmedikçe görünmeyen köy ona, varılması imkânı olmayan bir yer gibi geldi. Bir yere sıkıştırıldığını ve kaçacak yer olmadığını anlayan bir hayvan gibi vahşi ve nihayetsiz bir korku duydu. Elinden ayran güğümünü ve maşrapayı fırlatarak koşmaya ve gırtlağından anlaşılmaz sesler fırlatmaya başladı. Bunlar bazen “Ana... Ana!” der gibi oluyor, bazende “A... A...Aaah”, “A...A... Aaah” halinde karanlığa yayılıyordu.

Hayvan sesleri daha yakınlaşmış, yolun ilerisinde, karların arasında, birtakım karaltılar belirip tekrar kaybolmaya başlamıştı. Küçük Hasan dizlerinin artık kendisini taşıyamayacağını hissetti. Korku her tarafını bağlamıştı. Çıplak ayaklarının cıvık çamura her basışında çıkardığı ezik ses, sırtına bir kamçı gibi iniyor ve korkusunu birkaç misli artırıyordu. Boğazına bir şeyler tıkanmıştı. Çatlak elleriyle gözlerini silerek ileri bakmak isterken dizlerinin üstüne yuvarlandı. Kalktı, fakat beş altı adım sonra tekrar düştü. Boğazından fırlayan sesler daha vahşi bir şekil almıştı.

“Ana...Ana!” derken sesi, gitgide yaklaşan ve kar üzerinde kayıyormuş gibi süratli adımlarla etrafında daireler çizen hayvanların bağırışından farksız oluyordu.

Büzülmüş bir halde yolun çamurları üzerine uzanan vücudunu kar örtmeye çalışırken o hâlâ birbirine vuran dişlerinin arasından:

“Ana... Anacığım... Ana!” diye mırıldanmaya çalışıyordu. Bu sırada, birkaç yüz metre ötede, evlerinin tahta kapısı arkasında rüzgârın sesini dinleyerek küçük Hasan'ı bekleyen iki kardeş, onunkine pek benzeyen bir korku ile titriyorlar ve köyün etrafında dolaşan kurtların sesini duydukça, birbirlerine sokularak ağlaşıyorlardı.$kitap$, 1293) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 4, $kitap$Isıtmak İçin$kitap$, $kitap$Konya'da Küllükbaşı dedikleri bir çöplüğün civarında, bir Ermeni kadının evinde oturuyordum. “Mobilyalı” ismi altında kiraya verilen odamda eşya namına bir siyah demir karyola, bir eski ve çekmeceli masa, iki de portatif demir iskemle vardı. Kış adamakıllı başlayınca küçük bir sac soba bunlara katıldı.

Ev sahibim elli beşlik, ufak tefek, daima siyah ve yere kadar uzun bir etek giyen ve siyah yünden örülmüş eski bir atkıyı asla omuzlarından eksik etmeyen bir kadındı. Az konuşur, odama ben gittikten sonra yatağı düzeltmek, akşamları da erken gelir ve çalışmak istersem, soba yakmak için girerdi.

Her gün, muntazaman, lambamdan gaz ve bodrumdan bana ait olan odunları çalıyordu. Akşamları birer saat bile yakmadığım beş numara lambanın iki günde yarım kilo gaz harcadığına beni inandırmaya çalışıyor, yine akşamları birer kere yanan sobanın beş yüz kilo odunu iki ayda bitirip beni kış ortasında iki misli fiyatla yeniden odun almaya mecbur etmesini gayet tabii buluyordu.

Bunlara ses çıkardığım yoktu. Sabahları yüzümü yıkamak için odama bıraktığı yarım gaz tenekesi suyun içinde, bütün ricalarıma rağmen, yine saç parçaları ve saman çöpleri yüzmekte devam ederdi. Buna da katlanıyordum.

Nedense hayatta hiçbir şey bana yer değiştirmek kadar güç gelmemiştir. Dolaşmayı çok sevdiğim halde, bir evden başka bir eve, sırf hoşuma gitmediği için taşınmak, beni her zaman ürkütmüştür. Odanın bir köşesine yığdığım kitapları taşımak derdi kadar, bunda manasız bir hicabın da tesiri vardı. “Madam, senin evinde rahat edemiyorum, üzülüyorum, çıkacağım!” demeye utanıyordum. Bazen, geceleri yatağıma uzanıp, sobanın gürültüsünü dinleyerek okumaya dalardım. Vücudumu tatlı bir rehavet sarmaya başladığı sıralarda madam kapıyı vurarak içeri girer, bir elinde kocaman bir kürek, öbür elinin tersiyle daima çapaklı gözlerini silerek:

“Beyim, müsaaden olursa bir tava ateş alayım” der, benim evet makamında başımı sallamamı bile beklemeden sobayı açarak içinde ne varsa küreğine doldurur ve götürürdü.

İnsan ne garip şeydir! Bu anda içimden, ona avaz avaz bağırarak beni rahat bırakmasını söylemek, hatta kalkıp sobanın kenarındaki odunlardan birini kafasına indirmek ve her akşam, aynı saatte tekrar eden bu sahneye bir son vermek geçerken yüzüm onun:

“Allah rahatlık versin, beyim” sözüne sinirli bir tebüssümle mukabele ederdi.

Hayatım tasavvur edilemeyecek kadar manasız ve boş geçiyordu. Sabahları erkenden işime gider, öğle ve akşam yemeklerini küçük bir aşçı dükkânında veresiye yer ve akşamları, eğer kahvede kâğıt oynayanları aptalca seyre dalmazsam, erkenden eve dönerdim. Ruhum kütleşmişti, gazeteleri merak etmez, konuşmaktan hoşlanmaz, basık tavanlı bir meyhanede bir arkadaşla birkaç kadeh içip gevezelik etmekten zevk almaz olmuştum. Sokakta, pek nadir olarak geçen, güzelce kadınlara genç gözlerim yapışıp kalmıyor, muhayyilem başka türlü, daha canlı, daha manalı, daha dolu bir hayat bulunduğunu hatırlatıp sinirlerimi kamçılamıyordu. En boşaldığım zamanlarda bile benim için ehemmiyetlerini kaybetmeyen kitaplarıma, sadece alışkanlık yüzünden ve biraz da nefsimden utandığım için el uzatıyordum. Ama artık onlarda da beni heyecana düşürecek, düşüncelere daldıracak, harekete sürükleyecek ateşin kalmadığını, hiç üzüntü duymadan tespit ediyordum. Hayat sanki sadece gözlerimin eriştiği yerlerden, içinde yaşadığım zamandan ibaretti. Sanki dünyada, beni işime götüren tozlu veya çamurlu yoldan, kerpiç duvarlardan ve ne söylediklerini yarım saat sonra bile hatırlamaya imkân olmayan birkaç iyi kalpli arkadaştan başka bir şey mevcut değildi...

Bu sıralarda bir hadise beni, derin uykulara dalan bir adamı korkunç bir feryat nasıl yerinden fırlatırsa, manevi miskinliğimden öylece çekip ayırdı.

On beş yirmi günde bir gelip çamaşırlarımı yıkayan yaşlıca bir kadın vardı. Yaşlılık daha ziyade onun görünüşündeydi. Hakikatte çok daha genç, otuz otuz beş olabilirdi, fakat kavrulup büzülmüş hissini veren minimini vücudu, örümcek ayakları gibi uzun, ince, sarı elleri, bir ölününki gibi derinlere kaçmış kara gözleriyle ihtiyar, yaşı sayılamayacak kadar ihtiyar bir insan tesiri yapıyordu. Ağzında hiç dişi yoktu. Dudakları bir torba ağzı gibi buruşuklar içindeydi. Kahverengi yeldirmesinin altından fırlayan değnek gibi iki bacak, iri ve bağları kopmuş bir çift erkek ayakkabısının içinde kayboluyordu.

Onu bana ev sahibi madam buluvermişti. Beş on parçadan ibaret çamaşırımı yirmi beş kuruşa yıkıyordu. Bir gün, akşamüzeri, eve gelince onun hâlâ işini bitirmemiş olduğunu gördüm. Hava kapalı olduğu için çamaşırları sofaya gerilen iplere seriyordu. Bunların arasında bana ait olmayan birtakım yatak çarşafları, entariler de vardı. Kadına sorduğum zaman madamın kendi çamaşırlarını da benimkilerin arasına katıp ona yıkattığını öğrendim. İlk duyduğum his biraz tiksinme oldu. Canım sıkıldı. Benim yüzümden haksızlığa uğrayan zavallı kadını odama çağırıp gönlünü almak aklımdan geçti. Sonra kendi kendime: “Herhalde aralarında anlaşmışlardır. Zorla getirmiyoruz ya” dedim. Cebimden bir yirmi beş kuruşluk çıkardım. Biraz tereddütten sonra buna bir de on kuruşluk kattım, ona verdim. Odama girerek kapıyı arkamdan kapadım.

Ertesi gün madama bu çamaşırcı kadının kim olduğunu sordum. Dağlar gibi çamaşırını ona bedava yıkatmaktan çekinmeyen yufka yürekli ev sahibim gözleri yaşararak:

“Pek fıkaradır, pek!” dedi. Uzun uzadıya anlattı, fakat ben bu laflardan çamaşırcı kadının “pek fıkara” olduğundan ve bu civarda şuna buna çamaşıra geldiğinden başka bir şey öğrenemedim. Dört beş günde bir iş bulup alacağı yirmi otuz kuruşla nasıl yaşıyordu? Kimi kimsesi var mıydı? Nereliydi? Birdenbire bütün bu ve buna benzer sualler kafamda belirdi. İnsanlara karşı kaybolmaya başlayan alakam sanki bu kadını düşünürken yeniden canlanıyordu. Onun, soğuktan daima mosmor olan sivri burnunu, çamaşır leğeninin başında sabahtan akşama kadar iki kat bükülen vücudunu, buruşuk dudaklarının arasından nefes gibi ve titreyerek çıkan sesini hatırladım.

İki gün sonra akşamüzeri eve dönerken kapının önünde ona rastladım. Soğuktan yakamı kaldırdığım için gözlüklerim buğulanmıştı. Eşiğin bir kenarına büzülen kadını ancak kilide anahtarı sokarken fark ettim.

“Ne o? Ne arıyorsun?” diye sordum.

Saatlerce koştuktan sonra nefes almakta güçlük çeken bir insanın sesiyle, çabuk çabuk, kesik kesik:

“Hiç... Hiç!” dedi. Sonra mırıldanır gibi ilave etti: “Mahalleyi dolaştım. Bir işe çağıran olur mu diye!..” Tavrında pek saklayamadığı bir telaş, sesinde neredeyse ağlayacakmış gibi bir titreme vardı. Ağzını birkaç kere bir şey söylemek istiyormuş gibi açtı, sonra tekrar kapadı.

“Sen nerede oturuyorsun?” diye sordum.

Çenesiyle işaret ederek:

“Tee ötede, Araplar Mahallesi'nde!” dedi.

“Kimsen var mı?”

Kısaca içini çekti. Gözlerini birçok defalar kırptı, önüne bakarak:

“Bir kızcağızım var...” dedi. “Evde yatar durur!”

“Hasta mı?”

“Hasta ya... Hasta... Çok hasta...

Kapının önündeki donmuş sular ayaklarını üşütüyordu. Sokağın kirli karlarını süpürüp yüzüme çarpan bir rüzgâr gözlerimi acıttı. Soğuk, merakımı yenmek üzereydi.

“Kaç yaşında?” diye sordum ve anahtarı çevirdim. Kapı hafifçe aralandı. Kadın tekrar acele bir şey söyleyecekmiş gibi başını uzattı, sonra eski haline dönerek:

“Sekiz on yaşında var!” dedi.

Bu saatte benim kapımın önünde beklemesinde herhalde bir maksadı olacaktı. Fakat soğukta daha fazla durmak ve onu söyletmek bana güç geldi.

İçimde, kendime de izah edemediğim karışık ve üzücü birtakım hisler belirmişti. Onun söyleyeceklerinin hoş şeyler olmayacağını, belki de beni utandıracağını tahmin eder gibiydim. Körleşen ruhum, rahatının ve muvazenesinin bozulmasından korkuyordu. İnsanlığımın üzerini kaplayan miskinlik ve alakasızlık kabuğu parçalanmak tehlikesindeydi. Hodbin bir kuvvet beni içeri çekti. Buna mukavemet etmek itiyadını kaybettiğim için kapıyı açıp taşlığa girdim.

Kadın her uğradığı yerde gördüğünden farklı olmayan bu kaçışı hayretle değil, fakat yüzünde birdenbire müthiş bir ifade alan tasvir edilmez bir yeisle karşıladı. Bütün uzuvları dehşet içinde titriyor gibiydi. Köşe başındaki elektrik lambasının sönük ışığı onun sokağın loşluğuna serilen gölgesiyle birlikte titriyordu.

“Beyefendi!” diye mırıldandı: “Beyefendi... Yıkatacak çamaşırın yok mu?”

“Yok!” dedim.

Şu anda kaçmaktan, odama gitmekten başka bir şey düşünmüyordum. Onun için kadının bu sualine dikkat bile etmeden “yok!” cevabını vermiştim. Kadın arkasını döndü, ben kapıyı kapamak üzereyken, hiç düşünmeden ona seslendim:

“Teyze... Sen yarından sonra bir uğra... Galiba gömleğim kalmamış. Ne varsa yıkarsınl..”

O aynı hafif sesiyle, başını bile çevirmeden “Olur, olur!” diyerek uzaklaştı. Ben iki üç ayak merdiveni çıkarak odama girdim.

Derhal yatağın üzerine oturarak yüzümü ellerimle kapadım. Düşünceler kafama bir sel gibi hücum ediyordu:

Bu kadın kapıya bir şey söylemek için gelmişti. Müthiş ayazda belki saatlerce beklemişti... İki gün evvel çamaşırımı yıkadığı halde bana çamaşırım olup olmadığını sordu... Maksadı meydandaydı. Kadını böyle açıkça dilenecek hale getirdiğim halde aptal gibi hiçbir şey anlamamıştım. Daha doğrusu kafamı bir şey anlamaktan men etmiştim. Rahatımın kaçacağından korkarak bir sersemlik zırhının içine saklanmıştım. Artık kendi kendimden utanıyordum. Birkaç kere ayağa kalktım. Aynaya bakmak, orada göreceğim zavallı çehreye tükürmek istedim. Bu kadarına cesaret edemedim. Kendi kendime: “Ne yapabilirdim? Elimden ne gelirdi? Ben kimim ki?” diyor, fakat yine kendim: “Hiç olmazsa kaçmazdın... Hiç olmazsa dinlerdin. Kim olursan ol... Dünyada kendisi için hiçbir şeyi olmayan bir insanın bile başkalarına yardım edecek bir şeyi vardır... Hiç olmazsa bir tek sözü...” diye cevap veriyordum.

Bütün gün kafam böyle şeylerle uğraştı. Kadından ve çocuğundan ziyade kendi zavallılığımla meşguldüm. Aylardan beri içinde boğulduğum rahat alakasızlık bir anda süpürülüp gitmişti. Bütün insanlar gibi ıstıraba karşı zayıf olan bir insandım; merhamet, aciz ve korkudan mürekkep bir insan...

Soğuk odamdaki karyolada sabaha karşı soyunmadan uyuyakalmışım...

Bu vakadan iki gün sonra madama çamaşırcı kadının geleceğini söyledim. “Sakın beni görmeden gitmesin!” dedim. Birkaç parçadan ibaret çamaşırları kapının arkasına yığdım. Madam “Daha kaç gün oldu ki?” diye soracak oldu, “Lazım, lazım...” diye sözünü kestim.

Akşam işten çıkar çıkmaz eve döndüm. Madam gülümseyerek:

“ Çamaşırcı gelmedi beyim!” dedi.

Belki günü yanlış anlamıştı... Belki başka yerde bir iş çıkmıştı. “Gelir elbette!” diye mırıldandım. Fakat içimde sebepsiz bir endişe vardı. Onu sabırsızlıkla bekliyordum. Kendisini kapımın önünden eli boş çevirdiğim akşamın kefaretini vermek, ruhumu ağır bir yükten kurtarmak için onu bekliyordum. Halbuki ertesi gün de gelmedi. O zaman kararımı verdim. Gidip arayacaktım. Madam evini bilmiyordu:

“Gazyağı aldığımız bakkalın çırağı onun komşusudur, mahalleli, lazım oldukça onunla haber salar!” dedi.

Çırağı bulup evi tarif ettirdim, sonra çarşıya giderek kahvedeki arkadaşlardan birinden iki lira borç aldım. Araplar Mahallesi'nin yolunu tuttum.

Daha akşama yarım saat kadar vardı.

İki tarafında yüksek bahçe duvarları uzanıp giden dar, tozlu yollarda epeyce ilerledikten sonra şehrin kenarına geldim.

Bir adam boyunu pek aşmayan alçak evleriyle Araplar Mahallesi başlamıştı. Mısırlı İbrahim Paşa ordusundan Konya'da kalanların kurduğu bu köy artık şehirle birleşmiş ve en fıkaraların oturduğu semt olmuştu. Bozkırın rüzgârlarına tamamen açık olan sokaklarında kıvrıla kıvrıla dolaşan dondurucu bir hava yerin tozlarını, zerreler halinde donmuş olan karlarla karıştırarak, gökyüzüne kadar savuruyordu.

* Sırtımdaki paltoya ve içimdeki yün fanilalara rağmen titriyordum. Alacakaranlık bastırdığı için sokaklarda kimse kalmamıştı. Ara sıra sıska bir köpek yolun bir kenarından öbür kenarına geçerek kendine daha kuytu bir yer arıyordu.

Evi sorduğum çırak bana bu civardaki bir bakkalı tarif etmiş ve “Ona sor, gösterir?” demişti.

Biraz ilerdeki köşede, yarı kapalı kepenklerin arasında hafif bir ışık vardı. Yaklaştığım zaman, arkasında birkaç sucuk demeti, iki kalıp sabun, kavanoz içinde halka şekeri ve leblebi şekeri bulunan bir camekân gördüm. Kapıyı itip içeri girince, teneke mangaldaki birkaç ateşi kurcalayan seyrek sakallı bir adam hayretle başını kaldırıp yüzüme baktı. Dükkânda camekânda gördüklerimden başka bir şey yok gibiydi. Bir kenarda duran musluklu bir gaz tenekesiyle birkaç ölçü, kurumuş ve tozlanmıştı.

Homurdanır gibi bir sesle:

“Ne istedin?” dedi.

Evi sordum. Yerinden kalkmadan birkaç kelime ile tarif etti. Aynı homurtulu sesiyle:

“Çamaşır mı yıkattın? Bir şeyini mi çaldı?” diye sordu.

“Hayır” dedim, “çamaşıra gelecekti, gelmedi. Merak ettim!”

İnanmadığını gösterir bir tavırla omuzlarını silkti.

“Ortalıkta göründüğü yok!” dedi. Sonra daha ziyade kendi kendine söyleniyormuş gibi ilave etti: “Zaten bu mahallede kimsenin kimseyi gördüğü yok ya!..”

Dükkândan çıktım. Üç beş adım ötede ve karşı sıradaki evin kapısını yumruğumla çaldım. Açan olmadı. Biraz bekledim. İyice akşam olmuş, ufukta ay yükselmeye başlamıştı. Biraz ilerdeki küçük pencereye giderek içeri baktım. Hiçbir şey görünmüyordu. Eni ve boyu iki karış kadar olan pencerenin camına parmağımla vurdum. İçerde bir kıpırdama oldu. Tekrar kapıya döndüm. Biraz sonra taşların üzerinde çıplak ayak sesleri duyuldu ve küçük kapı hafifçe aralandı.

Ayın ışığı, kapı arasında duran kadının yüzüne vurmuş ve yarısını aydınlatmıştı. Her tarafım titremeye başladı. Karşımda kımıldamadan duran bu çehrenin bir ölüden farkı yoktu. Çukurdaki gözleri büsbütün kaybolmuş, dişsiz ağzının etrafındaki dudakları daha çok incelmiş ve buruşmuştu. Aklımdan derhal iki lirayı eline sıkıştırarak oradan kaçmak geçti. Kaçmak, her zamanki gibi, her şeyden kaçmak... Görmekten, duymaktan ve beraber ıstırap çekmekten kaçmak.

İçimde buna isyan eden bir şey vardı. Başımı kadına doğru uzatarak:

“Niçin gelmedin? Merak ettim! Çocuğun nasıl?” dedim.

Kadın belki soğuktan, belki başka bir şeyden titriyordu. Çıplak ayakları, benim kunduralarımdan içeri işleyerek parmaklarımı donduran soğuk taşlar üzerindeydi.

Bir şey söylemek için birkaç kere ağzını açtı, fakat çenesi korkunç bir titremeyle tekrar kapandı.

“Üşüyorsun, haydi içeri girelim!” dedim.

Önüme düştü, dört adım genişliğindeki taş döşeli bahçeyi geçerek soldaki kapıdan girdik.

Biraz evvel çaldığım pencereden odanın ortasına dört köşe ve soluk bir ışık düşüyordu.

Kapıyı arkamdan kapadım. Bir müddet ikimiz de kımıldamadan bekleştik. Gözlerim karanlığa alışınca odanın bir kenarında yatak kılıklı bir şey gördüm. Parça parça olduğu fark edilen bir yorgan, bir kenara yığılmış gibi duruyordu.

Hasta çocuğu uyandırmaktan korkuyormuş gibi yavaş bir sesle tekrar sordum:

“Çocuk nasıl?”

Önümde ayakta duran kadin aynı yavaş sesle, yalvarır gibi:

“Kusura bakma... Gelemedim” dedi. “Çok ağladı. Zaten aylardan beri durmaz ağlardı ya, bu sefer çok ağladı. Eskisi gibi açlıktan değil, bu sefer soğuktan ağladı. Anacığım üşüyorum! diye arkamdan bağırdıkça divaneye dönerdim. Odunun okkası doksan para, nereden alayım? Haftada bir çamaşıra, temizliğe gidip yirmi beş kuruş alsam onu da yağa, pirince verir, bir sıcak çorba yapayım da yüreğine can gelsin derdim. Oduna para verecek halimiz mi var?”

Soğuktan mı, başka şeyden mi olduğunu fark edemediğim titreme, sesini tekrar kaplamıştı. İyice göremediğim gözlerinden yanaklarına doğru yaşlar süzüldüğünü zannediyordum.

“Ama bir haftadır boğazından çorba da geçmez oldu” diye devam etti. “Donuyorum anacığım, donuyorum! diye söylendikçe dört yana saldım. Çırpı toplayıp ocakta ateşledim, bir parlayıp bir söndü, kızımın gözünü bile ısıtmadı. Beş on okka odun parası bulayım diye her bir yanı dolaştım, Allah rızkımızı kapamış, kapısını açan olmadı. Eve geldim ki kızım hâlâ seslenir: Ana nerede kaldın, elim kolum dondu, gayrı soğuk yüreğime varıyor! diye yalvarır. Sesi de artık çıkmaz olmuştu. Hani yavru kedi gibi vızlanırdı. Girdim yanına yattım. Dünyada varıp halimi dökecek kimsem yoktu, kimselerden bir umudum kalmamıştı. Elim ayağımla kızcağızımı sardım. Bir daha yanından çıkmadım. Yavrumun her yanı buz olmuştu. Ben ona sokuldukça: Aman ana, daha sarıl, daha sarıl, içim çekiliyor, diye yalvardı. Isıtacak yeri kalmamıştı ki, her bir tarafı kuru kemikti. Ama ne de olsa biraz sesi kesildi. Birkaç kere uyur gibi oldu. Ondan sonra aralıkta uyanıp: Aman ana, ısıt beni! dedi, hemen uykuya daldı. Ne yiyecek istedi, ne içecek istedi; uyudu, uyandı, ısıt beni dedi. Ben ondan kuru, nesini ısıtayım ki... Ama kızım rahat etti. Artık bilemiyorum, üç gün mü oldu, dört gün mü, hep sarılıp yattık. O gözünü açtıkça ben sarıldım. Başcağızını bağrıma bastım, ayaklarını bacaklarımın arasına aldım, onu gene uyuttum. Bugün öğleye doğru bir daha gözlerini açar gibi oldu. Garip garip yüzüme baktı... Bir daha da gözlerini kapamadı.”

Kadın olduğu gibi oraya çöküverdi. Şimdi odanın ortasında dizlerinin üzerine oturmuş sallanıyor, duyulur duyulmaz hıçkırıklarla ağlıyordu.

“Ne diyelim... Allah ona daha çok çektirmedi... Bana ne diye çektirir bilmem...” dedi. “Ne edeceğimi ben de şaşırdım gayrı... Kime varayım, kimden akıl danışayım... Vah kızım vah...”

Deli gibi olmuştum. Kafamın içi uğultular, zonklamalarla doluydu. Yatağın bir kenarına yığılmış duran yorganı çekerek orada yatan çocuğu kucağıma almak ve öpmek; önümde dizleri üzerinde sallanan kadının boynuna sarılarak beraber ağlamak istiyordum.

Sonra aklımı başıma toplamaya çalıştım. Boğazımda düğümlenen bir sesle:

“Sen burada bekle, ben lazım gelenlere haber verir ve yine gelirim!” dedim. Evden dışarı fırladım. Biraz daha yükselen ayın yarı aydınlattığı sokaklarda bütün kuvvetimle koşuyordum. Gözlerimden süzülen yaşlar rüzgârın yüzüme savurduğu tozlarla karışarak çamur oluyor ve yanaklarımda donuyordu. Ben, içimde dayanılmaz bir acı ile ve önüme çıkacak bütün insanları yakalarından tutup oraya götürmek arzusuyla, artık uyumaya hazırlanan şehrin ortasına doğru koşuyordum.$kitap$, 1556) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 5, $kitap$Uyku$kitap$, $kitap$İki arkadaş Yıldızeli'nden Sıvas'a gitmek için şosenin kenarında otomobil bekliyorduk. Akşam olmaya başlamıştı. Akıllının biri, gece yarısı gelen treni beklemektense sık sık geçen kamyonlardan birine atlamamızı tavsiye etmişti ve biz bir buçuk saatten beri, yolun kaybolduğu taraflarda beliren her toz bulutuna ümitle bakarak bu “sık sık” tabirinden kaçar saatlik fasılaların kastedildiğini düşünmeye dalmıştık. Nihayet, ortalık adamakıllı karardıktan sonra iki projektör, toz bulutlarını aydınlatarak bulunduğumuz yere yaklaştı. Biz, yangından veya selden kaçan insanlar gibi, kollarımızı imdat işaretlerine benzeyen hareketlerle havaya kaldırıp bağrışarak yolun ortasına atıldık. Makine hemen önümüzde durdu. Kısa bir pazarlıktan sonra ellişer kuruşa şoförün yanına binmek hususunda mutabık kaldık.

Harekete geçer geçmez, münevver adamlara yakışır bir tecessüs ve cahillikle ve birbirimizin sözünü keserek sıraladığımız suallerden çıkan neticeye göre, orta yaşlı bir yük beygiri kadar mazisi olan emektar kamyon, üç gün evvel Erbaa'dan kalkıp Turhal'a yük getirmiş ve orada Sıvas'a gelecek şeker hamulesi bularak yolunu buraya kadar uzatıvermiş. Başımı çevirip ensemin üst kısmında heybetle yatan çuvallara bakınca içlerinde beyaz kristalleri görür gibi oldum ve otomobilin sarsıntısından mıdır nedir, içime tuhaf bir bulantı geldi.

Şoföre:

“Başka müşterin var mı?” diye sordum.

Birkaç dakikalık bir süküttan sonra başını hafifçe arkaya doğru atarak:

“Üç kadın var... Çuvalların üstünde yatıyorlar!” dedi.

Bu sırada başucumdaki çuvallardan şoför muavininin tamamlayıcı izahatı geldi:

“Yolda rastladık... Ne mal oldukları belli değil... Parayı peşin verdikleri için aldık!”

Kendisiyle aynı çuvalların üzerinde uzanan ve belki bacakları birbirine dokunan kadınların bu sözlerden alınabileceklerini asla düşünmeden konuşuyor, yılışık ve yorgun bir sesle onların kılık ve kıyafetleri, şekil ve suratları hakkında malumat veriyordu.

Bu sırada otomobil birkaç hızlı sarsıntı geçirdi ve muavin gevezeliği bırakarak gürler gibi bir sesle:

“Usta!” diye bağırdı.

Gözlerimiz hemen şoföre döndü. Onun telaşla yerinden kımıldadığını ve bir eliyle gözlerini ovuştururken ötekiyle sımsıkı direksiyonu kavradığını gördük.

İki arkadaş bir şey anlamadan birbirimize baktık. Muavin yine izahat verdi.

“Bir şey değil, merak etmeyin... İki gecedir uykusuz, bu akşam üçüncü gece olacak... Ara sıra kendinden geçiveriyor.”

Sonra, bahsettiği kimsenin duyup duymadığına ehemmiyet vermeyen o pervasız edasıyla ilave etti:

“Başımıza bir iş açmasın... Anafordan gümleriz vallahi! Pek dalarsa siz dürtükleyiverin.”

Bu sefer yine birbirimize baktık, fakat bir şey anlamadan değil, lüzumundan fazla şeyler anlayarak...

Otomobil birdenbire durdu. Fenerler birkaç metre ileride, yolun solundaki bir çeşmeyi aydınlatıyordu. Şoför yayvan, uyku sersemi bir sesle bağırdı:

“Rahmi!”

“Buyur usta!”

“Koş, makineye su koy.”

Arkada bir hareket oldu. Bir teneke sesi geldi. Sonra deminden beri sesini işittiğimiz muavini ilk defa gördük. Hakikatte kendisini değil, yolculuğun ve mesleğinin ona verdiği maskeyi görmek mümkündü. Pudralı gibi beyaz kirpikleri ve saçları muhakkak ki daimi değildi ve ter, makine yağı, benzin ve tozdan ibaret bir çamurla sıvanan yüzü herhalde aslında büsbütün başka şekil ve renkte olacaktı.

Tenekeyi çeşmeden doldurduktan sonra radyatöre boşalttı. Şoförün oturduğu yere yaklaşarak:

“Oldu usta!” dedi.

Açık ela gözlerinde yorgun, fakat hiçbir sebeple kaybolmayacakmış hissini veren keyifli bir ifade vardı. Bu aralık direksiyonun üzerine kapanarak bir müddet kestirdiği anlaşılan şoför yerinden sıçradı:

“Ha? Oldu mu?.. Kapağı iyice kapadın mı?” dedi.

Muavinin gözlerindeki neşeli ifade daha canlandı: “Hepsitamam usta!”

“Bir daha bak!”

Şoför başını tekrar direksiyona koydu. Muavin radyatör kapağını bir daha yokladıktan sonra, insafsız bir gülümseme ile:

“Tamam usta, tamam!” diye bağırdı.

Şoför kurtuluş olmadığını anlayarak homurdandı ve başını kaldırdı. Kamyon, efendisinin homurtusunu biraz daha gürültülü bir şekilde tekrar ettikten sonra yola koyuldu.

Gece ilerledikçe şoförün uyku ile mücadelesi artıyordu. Ben doğrudan doğruya bir şey söylemeyerek:

“Bu yolda sık sık kaza olur mu?” yolunda kinayelere başvurdum.

Şoför anlaşılmaz bir cevap verdi, fakat muavinin yılışık sesi tepemizden duyuldu:

“Her zaman olmazl..”

O zamana kadar mevcudiyetlerini hiçbir vesile ile belli etmeyen kadınlardan biri, ince, çatlak bir ses ve temizliğini kaybetmeye başlamış bir Orta Anadolu şivesiyle sordu:

“Geçen gün malmüdürünün karısı nerede öldüydü?”

Muavin:

“ Geçtik galiba!” dedi.

Şoför, uykusunun arasında tashih etti:

“Daha gelmedik ulan...”

Merakla sordum:

“Ne oldu? Bir kadın mı öldü?”

Bu suallerle şoförü alakalandırarak uykusunu açmak istiyordum.

Kesik cümlelerle vakayı anlattı. Ara sıra muavin, “Hayır, öyle değil, şöyleydi!” diye düzeltmeye kalkıyor ve yolcu kadınların da iştirak ettiği bir münakaşa alevleniyordu.

Şoför:

“Karı zaten sinirlinin biriydi... Başına böyle bir iş geleceği belliydi!” dedi.

Muavin atıldı:

“Kocası da karıdan yangınmış... Şoförlere “Şunu bir hendeğe yuvarlayıp beni kurtaramadınızl” dermiş.”

Şoför omuzlarını silkti:

“Onu bilmem... Bir kere alıp Sıvas'a götürdüm. O zaman tenezzüh kullanıyordum. Yolda kırk defa arabayı durdurdu. Yüz adım gideriz, bağırır: Şoför dur! Mantomu çıkaracağım. Şoför dur! Pudra çalacağım. Şoför dur! Çok sarsılıyorum, başım döndü; azıcık bekleyelim... Bir daha tövbe ettim arabama almaya...”

“Canım, kaza nasıl olmuş?” diye söze karıştım. Muavin:

“Kamyonla Sıvas'tan dönüyorlarmış” dedi, “Kocası da berabermiş. Kamyon bizim Köse'nin arabası... On bir yaşında... Bir gün evvel yolda sağ tekerleğin rondu fırlamış, telle bağlamışlar... Sıvas'ta tamir ettirmeden yolcu alıp geri dönmüşler...”

“Belediye, arabaları muayene etmez mi?” dedim.

Muavin cevap vermedi. Şoför yan gözle beni süzerek:

“Belediye maaş verecek parası kalmayınca, ceza yazmak için şoförlere yapışır... Başka zaman rahat bırakır!”

Bir müddet sustuk. Şoför kendisini tekrar yakalamak isteyen uykudan silkinmeye çalıştı, fakat muvaffak olamadı ve muavin hikâyesine devam etti:

“Karının yine siniri tutmuş. Yolda makineyi birkaç kere durdurmuş. Galiba işte bir sakatlık olduğu bu sefer fıkaraya malum oluvermiş. Neyse, kocasıyla beraber şoförün yanında oturuyorlarmış. İşte böyle sizin gibi!”

Arkadaşımın ve benim bu tatsız teşbihten tüylerimiz ürperdi.

“Karı kapının yanındaymış. Makine ufak bir gürültü yapsa, aman şoför dur! diye bağırırmış. Bu sefer sahiden arkada bir çatırtı olmuş ve kadın kapıyı açtığı gibi kendini aşağı atmış...”

“Tekerleklerin altına mı gitmiş?” diye bağırdım.

“Hayır!” dedi, “daha beter... Arka tekerleğin rondu sahiden fırlamış. Araba yüklü olduğu için bu sefer lastik de patlamış. Karı makinenin yanında nereye kaçacağını bilmeyip dururken araba sağa kaymış, karıyı çamurluğuna takıp hendeğe atmış, kendi de üstüne devrilmiş...”

Sonra, hazin olmak isteyen bir ifade ile devam etti:

“Dakikasında gitmiş... Tutacak yeri kalmamış!”

Bir müddet evvel sesi duyulan kadın tekrar söze karıştı:

“Kocası üstüne ceketini örtmüş de durmadan ağlarmış. Köylüler diyiverdiler!”

Muavin itiraz etti:

“Yok canım... Ertesi günü herifi parkta gördüm. Kafayı çekmiş, gülüp duruyordu!»

Şoför, anlayışlı bir tavırla başını salladı:

“Olsun... Hem ağlar, hem güler... Karı bu... Öldüğüne ağlarsın, yakanı kurtardığına sevinirsin!”

Uzun zaman hiçbirimiz ağzımızı açmadık. Otomobil çalkalana çalkalana ilerliyordu. Bir aralık karşımızda uzanıp kaybolan yolun kırk elli adım ilerde kesilip karanlığa karıştığını fark ettim. Araba, o zamana kadar farkına varmadığımız bir süratle bu karanlığa doğru gidiyordu. Bir anda kendimizi bu karanlığın tam dibine gelmiş bulduk.

“Aman!” diye bağırarak direksiyona sarıldım ve sola kırdım...

Şoför:

“Ha!” diyerek uykusundan uyandı ve fren yaptı. Sonra:

“Viraja gelmişiz be!” diye homurdandı.

Projektörler kısa otlarla örtülü bir tarlayı ve hemen önümüzdeki derince bir hendeği aydınlatıyordu. Beyaz tozlarıyla parlak ve kirli bir kordele gibi uzanan şose solumuza doğru kıvrılıp gidiyordu.

Kendimi tutamayarak:

“Kendine gel yahu!.. Arabayı devirecektin!” diye bağırdım.

Şoför, kabahatini bildiği için hafif ve özür dileyen bir sesle: “Bir şey olmaz!” dedi.

Muavin, o garip bir alay gizleyen sesiyle:

“Devrilmezdik...” dedi. “Ön tekerlekler hendeğe beraber girerdi. Zınk der dururduk...” Sonra daha keyifli bir sesle ilave etti:

“Yalnız araba sarsılıp arka tekerlekler havaya kalkınca şeker çuvalları ensenize inerdil..”

Başımı çevirip ters bakışlarla bu münasebetsize haddini bildirmek istedim, fakat karanlıktan ve üzeri damgalı birkaç çuvaldan başka bir şey görmedim.

Bundan sonra uyku, şoför ve makine arasında müthiş bir mücadele başladı... Zavallı adam üçüncü uykusuz geceyi de yarılamak üzereydi ve direksiyondaki elleri titriyordu.

Birkaç kere kendisini tutup uyandırmak icap etti. O zaman yalvaran gözlerle yüzümüze bakarak:

“Müsaade edin, şurada durup on dakika uyuyayım... sonra gideriz!” dedi.

Ben razı oldum. Arkadaşım daha tecrübeliydi:

“Olmaz” dedi. “Bir uyursa yarın öğleden evvel uyanmaz, zorla uyandırırsak büsbütün sersemler ve başımıza iş açar... Uyutmayız ve yolumuza giderizl..”

Makine birdenbire durdu ve şoförün sesi duyuldu:

“Rahmi... Makineye su koy!”

Hakikaten kenarda sicim gibi akan bir çeşme vardı. Gecenin sessizliğine ince ve ürpertici bir şırıltı yayılıyordu. Şoförün başı direksiyona düşmüş ve hareketsiz kalmıştı.

Aynı şey iki üç kilometrede bir tekrara başladı. Adamın uykusuz ve yarı kapalı gözleri yolun sağında veya solundaki en küçük bir çeşmeyi bile kaçırmıyordu. Makine zınk diye duruyor ve o sarhoş ses benzin kokusuna ve toz bulutlarına karışarak:

“Rahmi...” diye gecenin duvarlarına çarpıyor, akisler yapıyordu.

Şoför kendisini her uyandırışımızda o yalvaran bakışla-. rıyla, “Müsaade edin, beş dakika uyuyuvereyim!” cümlesini tekrar ediyordu.

Bir aralık yine durduk. İki tarafıma dikkatle baktığım halde çeşme falan göremedim. Buna rağmen meçhul bir istikametten gayet hafif bir su şırıltısı geliyordu.

“Rahmi... Makineye su koy!”

“Demin koyduk ya usta!”

“Sus be... yol fena... motör kızıyor!”

Yol birçok şoförlerin “çok güzel” dedikleri virajsız, yokuşsuz, sadece çakılları fırlamış bir şoseydi ve uykusuz adam iki üç dakika kestirebilmek için bu basit yalana başvuracak kadar harap haldeydi.

Rahmi tenekesiyle beraber inip yolun kenarında çeşme aramaya başladı. Ortada böyle bir şey yoktu. Nihayet sol taraftaki bayırdan ve kuru otların arasındaki çamurlu bir mecradan aşağıya, şosenin hendeğine süzülen zavallı bir su akıntısını keşfetti. Kocaman tekneyi buradan doldurmak imkânsızdı, fakat maksadın radyatöre su koymak değil, birkaç dakika durmak olduğunu anlamışa benzeyen Rahmi, avuçlarını doldurup tenekeye boşalttı, makinenin etrafında bir takırdadı ve artık kendisini de sarmaya başlayan bir yorgunlukla, uyuşmuş bacaklarının üzerinde sallanarak o insafsız cümlesini haykırdı:

“Tamam usta!..”

Şoför bu sefer uyanacağa benzemiyordu. Kasketinin altından fırlayan, tozdan bembeyaz olmuş saçları direksiyonun üzerine serilmişti. Kafasına odun yemiş biri gibi, tamamıyla kendinden geçmiş bulunuyordu. Muavin tekrar etti:

“Hadi usta, tamam!”

Bunun da fayda etmediğini görünce ben işe karıştım, şoförü dürttüm:

“Hadi bakalım... uyan... az kaldı!”

Ne kadar kaldığını kendim de bilmiyor, sadece zavallıya biraz gayret vermek istiyordum.

Şoförün başı kalktı:

“Gidemeyeceğim beyim!” dedi ve tekrar önüne düştü.

Arkadaşıma baktım. Yüzünde hiçinsaf yoktu. Sert bir sesle:

“Gidemeyeceğim olmaz... Kalk, yüzüne biraz su vur, açılırsın!”

Şoför kımıldadı, yanındaki kapıyı açtı. Uykunun, her uzvuna nasıl ağır taşlar halinde çöktüğü bütün hareketlerinde görülüyordu. Ayakları mevcut olmayan taşlara takılarak hendeğin kenarına kadar sendeledi. Orada biraz durdu. Karşısındaki suya kadar gitmek kendisine herhalde pek mühim ve güç bir yolculuk gibi görünüyordu. Nihayet yavaşça olduğu yere çöktü, eliyle bize doğru bir işaret yaparak:

“Müsaade buyurun beyim... beş dakika uyuyayım!” dedi ve oraya, tozların içine boylu boyuna uzandı.

Çaresizlik içinde arkadaşımla birbirimize bakıştık. Beş dakika, on dakika, yirmi dakika bekledik. Rahmi tenekesini yerine koyup çuvalların üstüne çıkmıştı. Ne onun, ne yolcu kadınların sesi duyulmuyordu. Sadece kuru otların ve çamurların arasından süzülüp hendeğe akan ve orada, kireçli topraklardan bozkırın kuru bağrına sızan suyun mırıltısı vardı. Ne kadar süreceğini bilemediğimiz bu bekleyişten bizi, karşı tepelerden birdenbire beliren iki projektörle bir motör gürültüsü kurtardı.

Daldığı uykudan top seslerinin bile uyandıramayacağı sanılan şoför hemen yerinden fırladı, gözlerini ovuşturarak yerine geçip oturdu. Hayretle sordum:

“Ne oldu?”

“Makineyi kenara alayım, karşıdan araba geliyor!”

“Nasıl farkına vardın?”

“Dünya yıkılsa haberim olmaz, ama motörün sesini cenazem bile duyar!”

Projektörleri görünen araba bizi müthiş bir toz bulutu içinde bırakarak yanımızdan geçip gitti. Yolumuza devam ediyorduk. Yuttuğumuz benzin buharı ile toz bizi de sersem etmişti. İki saat sürdüğü söylenen yolu, altı saatten beri bitiremiyorduk. Vakit gece yarısını geçmişti. Uyumaktan ve böylece şoförü başıboş bırakmaktan korkuyorduk.

Oldukça dik bir yokuşu çıkıp bir müddet ilerledikten sonra şoförün dalmak üzere olduğu uykudan silkinip gözlerini ovuşturduğunu fark ettim. İleri doğru bakıyordu, ben de gözlerimi kısarak baktım, tozlu camdan başka bir şey göremedim.

Araba tekrar durmuştu. Eskisinden daha harap, ancak duyulabilir bir sesle şoför:

“Rahmi!” dedi.

Arkadaşım elini sırtımdan uzatarak şoförü dürttü:

“Bırak... Bu çeşmenin suyu yoktur, boşuna oğlanı indirme...”

Sonra bana döndü:

“Haydi, Sıvas göründü. Başımıza bir iş gelmeden inip yayan gidelim!”

Kapıyı açtı, aşağıya atladık. Projektörün ışığında cebimden bir lira çıkardım. Bu sırada tekrar önüne kapanmış bulunan şoföre:

“Al paranı!” dedim.

Ses yoktu. Dürttüm:

“Alsana yahu... Parayı vermeden giderim ha!”

Başını zahmetle kaldıran şoförün üzerinde bu tehdit hiçbir tesir göstermişe benzemiyordu. Yüzlerce kiloluk bir ağırlik taşıyormuş gibi aşağıya çekilen elini uzatarak:

“Siz sağ olun beyim!” dedi.

Başını tekrar direksiyona yerleştirirken avucundaki yeşil banknotun ayaklarının ucuna düştüğünü gördüm. Yavaşça kapıyı kapadım.

Kamyonun arka tarafına dolanarak şeker çuvallarının üzerindeki karanlığa baktım. Birisini uyandırmaktan korkuyormuş gibi hafif bir sesle:

“Rahmi!” dedim.

Cevap veren olmadı. Ortalıkta en ufak bir hareket ve ses yoktu. Otomobil, taşıdığı canlı mahluklar, şeker dolu çuvallar ve her tarafına yapışan tozlarla birlikte derin bir uykuya dalmıştı. Yalnız soğumakta olan motörden, yapraklar üzerinde dolaşan böceklerin ayak sesine benzeyen çıtırtılar yayılıyordu. Projektörlerin ışığı, yolun üzerine dağılmış gibi duran taş parçalarına boylarının iki üç misli gölgeler veriyor ve kesik kesik nefes alıyormuş gibi titriyordu. Arkadaşımla kol kola girerek uzaktan tek tük pırıltıları görünen şehrin yolunu tutunca bu ışık sırtımıza yapıştı, gölgemizi uçsuz bucaksız karanlıklara kadar uzattı ve biz ensemizde hissettiğimiz bu yapışkan elden kurtulmak için adımlarımızı hızlandırdık.$kitap$, 1324) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 6, $kitap$Selam$kitap$, $kitap$Yatağın içinde dönerek güneşin yüzüme vurmayacağı bir köşeye kaçtım. Faydasız! Birkaç dakika sonra keskin bir ışık beni olduğum yerde buluyor ve yüzümü, ensemi yapışkan bir tere boğuyordu. Bu sırada yattığım otelin altındaki kahvenin gramofonu da uykuya devam yolundaki son irademi kırdı. Boğuk sesli bir hanende avaz avaz:

Gözlerine sürme çek, Kına yak parmağına!

diye bağırıyordu.

Kalktım, giyindim ve beni bu küçük kasabada alıkoyan serseriliğe için için güldüm.

Bursa'da bir ahbabı görmek ve bir müddet edebiyattan başka mevzularda konuşmak için yola çıkmıştım. Yalova'da oldukça rahat bir kamyona yerleşmiş ve bir sürü tehlikeli ve güzel kıvrımlardan sonra Orhangazi “namı diğer Pazarköy'e gelmiştim. Bu küçük kasabaya inerken uzaktan gördüğüm İznik Gölü beni garip bir cazibe ile kendine çekti. Hiç sebep yokken otobüsü kaçırdım ve burada kaldım. Muayyen kaide ve mantıklara tabi olarak geçen hayatımda bu güya mühim bir kahramanlıktı.

Fakat, menfaatlerin, ince hesapların emir kulu olmaktan kurtulmanın ve aklıma eseni yapıvermenin verdiği rahatlık ve gururun ömrü uzun sürmedi. Daha uğrunda yolumdan kaldığım İznik Gölü'ne giderken canım sıkılmaya başladı. Göle yaklaşınca yolu şaşırarak sazlıklar, bataklıklar arasında kayboldum. Güç hal ile ulaştığım sahil de bana fevkalade bir manzara arz etmedi. Her büyük su kıyısı gibi bir miktar kum, bir miktar çakıl ve rüzgârın şiddetine göre dalgalanan manasız bir satıh! Yegâne yenilik, bu suyun tuzsuz olduğunu bilmekten ibaretti.

Tekrar yolu kaybetmekten korkarak acele kasabaya döndüm. Ortalık kararmış, birkaç dükkânda sönük petrol lambaları ve konduğum otelin altındaki kıraathanede, ziyası yükselip alçalan bir lüks yakılmıştı. Önünden geçtiğim bir aşçı dükkânının camekânı iştahımı kapamaya kâfi geldiği için kahveye oturup bir çay ısmarladım ve bir miktar peynirle biraz üzüm getirttim. Bu sırada kendi kendime:

“Bende sahiden akıl yok...” diyordum. “Uzaktan erimiş kurşun gibi parladığını gördüğüm bu su beni yolumdan alıkoyuyor. Düşünmüyorum ki, o su, ancak uzaktan çok güzeldir. Onunla yakından temas etmek, bir sürü küçük, fakat yekünu büyük münasebetsizliklere katlanmaya mecbur olmak demektir. Yaşım otuzu geçti. Bu manasız heveslere oyuncak olmanın bir macera telakki edileceği yaş değildir. Küçük şeyler için büyük fedakârlıklarda bulunmayı kabadayılık telakki edecek değilim ya?”

Gece ilerledikçe canımın sıkıntısı daha çok artıyordu. İçimde, bir alışverişte aldatılmış olmanın ezgisi vardı. Mermer masaların üzerinde, yıpranmış bir halde, o günün gazeteleri yatıyordu. Sabahtan beri iskelede, vapurda, Yalova'da, hatta otobüste evirip çevirerek gözden geçirdiğim sahifeleri bir kere daha karıştırdım. Uzak köşelerden birinde kâğıt oynayan üç memura gözlerimi dikerek yüzlerinden karakterlerini okumaya ve hiç olmazsa bu şekilde istifadeli bir iş yapmaya çalıştım. Fakat yaptığım işin onların ruhlarını okumak değil, kendi basit muhayyilemin uydurduğu şeyleri o şahıslara yamamak olduğunu pek çabuk fark ettim. Kalkıp odama çıktım.

Sabahleyin beni uyandıran güneş, daha evvel bütün odayı dolaşmış ve her köşeyi ayrı ayrı kızdırmışa benziyordu. Derhal yataktan atlayarak giyindim. Çantamı kapattım ve sokağa fırladım. Ortalıkta, zaman zaman esen rüzgârın kaldırdığı tozlardan başka hareket yoktu. Yıkık bir caminin nasılsa ayakta kalmış olan bir minaresi duvarlar üzerinde çıkan bir yabani incir ağacıyla sarmaş dolaştı. Bir eskici, örsünün üstünde uyukluyor, yan sokaklardan birinde iki çocuk, pis bir su yolunun önünde topraktan bentler yaparak oynuyordu. Kahvenin gramofonunda, zavallı bir kadının sesi:

“Çıkmam Allah etmesin meybaneden”

diye yırtınıyordu. Bursa'ya geçecek otobüslerin gelmesine daha bir saatten fazla vakit vardı... ve ben, ruhu olmayan bu kasabadan kaçmak için can atıyordum.

Bu sırada karşıma çıkan bir berber dükkânı, istemeden elimi yanaklarımda dolaştırdı. Epeyce sakallıydım. İstanbul'dan gelecek olan zarif otobüs yolcularının arasına bu kılıkla binmek istemezdim. Benim buradan değil, kendilerinden olduğumu bir bakışta anlamalıydılar. Otele tekrar girip çantamı açmak, sıcak su isteyip tıraş olmak, sonra takımları yıkayıp yerleştirmek bana o kadar güç geldi ki, istemeye istemeye bu dükkâna yöneldim.

Berber:

“Buyurun” dedi ve fazla iltifat etmeden bir çekmeceden peşkir çıkarmaya, bir musluktan sıcak su almaya koyuldu.

Önümdeki uzun mermer masanın üzerinde, sinek pislemesine engel olmak için pudra ile damgalanmış yaldızlı çerçeveli büyük bir ayna vardı. Aynanın camı üzerinde istedikleri gibi faaliyet göstermelerine müsaade edilmeyen sinekler bu yaldızlı çerçeveye o nispette fazla kıymışlardı. Aynanın önünde ve masanın mermeri üzerinde, aynı şekilde sineklerin taarruzuna uğramış, çoban kolonyası şişeleri ve üzerlerinde Almanya İmparatoru palabıyıklı Wilhelm ile melaike yüzlü karısının resimleri bulunan iri pudra kutuları duruyordu. Duvarlarda, mahut sineklerin tahribinden kurtulamamış renkli resimler vardı. Bunlar, yeldeğirmenleri ve kanallarıyla bir Hollanda ovasını, mağmumf yüzlü ve ağır yürüyüşlü ziyaretçileriyle bir orman kilisesini ve general Trikopis'in kılıcını teslim edişini gösteriyorlardı.

Berber kır saçlı, hafif çiçekbozuğu, seyrek bıyıklarının arasından temiz dişleri görünen, kırk kırk beş yaşlarında uzun boylu ve zayıf bir adamdı. Uzun boynunu ikide birde sağa sola büküyor, daima bir şeye hayret ediyormuş gibi kaşlarını kalkık tutuyordu. Bu yüzden alnı hep buruşuk duruyor ve çehresi daima mühim meseleleri düşünüp halleden bir devlet adamı ifadesi alıyordu.

Önüne oturup yüzümü ellerine bıraktım. İki avucunun bütün genişliğiyle yanaklarımı ovalamaya başlamıştı ki, dükkânın kapısı önünde dokuz yaşlarında bir kız çocuğu peyda oldu.

Kapının eşiğine gelip sırtını duvara dayadığını ve hiçbir şey söylemeden beklediğini pudralı aynada görmüştüm. Sarı saçlı başını önüne eğmişti. Ayağındaki nalının kayışından, biraz kirli, fakat muntazam parmaklar çıkıyordu.

Berber masanın çekmecelerinden birini açarak içinden bir miktar para aldı ve çocuğa verdi.

“Al kızım, Feride, kardeşlerin nasıl? Validen iyi mi?” dedi.

Kız bütün bu suallere evet makamında başını sallayarak cevap verdi ve hemen uzaklaştı; berber işine devam etti.

Ben merak etmeye başlamıştım. Evvela kendi kızı zannettiğim bu çocuğun çekingen ve durgun hali bana garip geldi. Berberin tavrı sormaya cesaret vermediği için muhtelif ihtimalleri düşünerek kendim bir neticeye varmak istiyordum. Evvela, herhalde kendi çocuğu, fakat karısından ayrılmış olacak, dedim. Sonra akrabası olması ihtimalini hatırladım. Nihayet düşünmekten vazgeçtim.

Fakat pek az sonra kızın, başı önünde, sessiz bekleyişi tekrar kafamda canlanıyor ve beni rahat bırakmıyordu.

Usturayı yüzümden uzaklaştırdığı bir sırada:

“Kızın mıydı?” diye soruverdim.

“Hayır!”

Süküt.

Berber yüzüme yetişmek için adamakıllı eğiliyor ve uzun kollarıyla havada büyük hareketler yapıyordu. Yüzümü yıkamak için pirinç leğeni sıcak suyla doldurmaya gitti. Sırtına doğru tekrar sordum:

“Dilenciye benzemiyordu!”

Çocuğa verdiği paranın, bir dilenciye verilen cinsten olmadığını, otuz kırk kuruşa yakın bulunduğunu görmüştüm.

Leğeni getirip gırtlağıma dayarken:

“Dilenci değil!” dedi.

Bir çekmeceden bir havlu çıkararak yüzümü kurulamaya başladı.

İşini bitirip bana “Saatler olsun” dedikten sonra:

“Bizim berber Yusuf'un kızıydı ol” diye ilave etti...

Bunu söylerken kaşlarını kaldırdığı için berber Yusuf'un mühim bir adam olduğuna hükmettim.

“Kim bu berber Yusuf?”

Karşı tarafta, kepenkleri kapalı küçük bir dükkân gösterdi:

“Şurada dükkânı vardı!”

“Ne oldu?”

“Sorma!”

Cevap verirken işine devam ediyor, havluları devşiriyor, leğenin suyunu köşedeki bir gaz tenekesine boşaltıyordu.

Pek hakiki olmayan bir merakla ve can sıkıcı bir hikâye dinlemekten korkarak:

“Öldü mü” dedim, “bu berber Yusuf?”

“Yok canım, aldı başını gitti!”

Ev kavgası, komşu kavgası, tarla kavgası... Bir sürü ihtimal kafamdan geçti ve “Eyvah!” dedim. “Hikâye galiba zannettiğimden daha manasız!”

Elimi cebime atarak para vermeye ve çıkmaya hazırlandım. Berber:

“Otobüslere daha vakit var. Otur da sana şu Yusuf'un meselesini anlatayım. Allah insanın aklını başından almasın, yoksa!” dedi.

Adeta emreder gibi söylemişti ve yüzünün hâkim tavrı, alnının buruşukları beni itaate sevk etti. Otobüs beklediğimi nereden bildiğine de ayrıca hayret ettim.

“Kırk yaşında adamın aklı başında oturmazsa işte böyle olur” diye başladı. “Üç çocuğunu da gözü görmedi, gül gibi ailesini de gözü görmedi, yirmi beş senedir ekmek yediği dükkânın kapısını çekti gitti.”

Sözlerinin beni pek fazla meraklandırmadığını görünce biraz canı sıkılmış gibi devam etti:

“Aşağı yukarı bu zanaata beraber başladık, ikimiz de çıraklığımızı Bursa'da yaptık. Elimiz usturaya, makasa yatınca gelip burda birer dükkân açtık. Hamdolsun, geçinip gidiyorduk. Memleketi gâvur aldı, kasabayı yaktı, biz kaçtık, şurda burda süründük, yine geldik, işimize başladık. Hepsi bir varmış, bir yokmuş. İyi gün de, kötü gün de düş gibi geçip gidiyor. Ben evlenmedim, kısmet değilmiş. Artık hovardalık yapacak halimiz de kalmadı. Yusuf evlendi. Şurdan, Büyükköy'den bir Çerkez kızı aldı. Üç tane de çocuğu oldu.”

Karşımda bir iskemleye oturup bacaklarını birbirinin üzerine atmış ve sonra düğüm yapar gibi dolaştırmıştı.

“Büyük kızını gördün: Tam anası... Ötekiler oğlan. Allah bağışlasın. Kıymetini bilen için dünyaya bedel... Velakin, bizim Yusuf'un aklı yerinden gitmeye bahane ararmış. Hiç de umulmazdı. İşinden gücünden başka şeye baktığı yoktu.

Baksa da ne görecek? Dün akşamdan beri sen buradasın, bakındın bakındın da ne gördün? İşte efendim, böylece geçip gidiyorduk. Derken iki üç ay evvel buraya bir kumpanya geldi. Kahvenin camlarını kara perdelerle örtüp orada oyunlar vermeye başladı. Bizim gibi adamın orada ne işi var? Yalnız kızlar iki üç günde bir gelip saçlarına maşa vurdururlardı. Allah bereket versin, beş on kuruşları nasip olurdu. Günün birinde baktım, kızlardan biri işini bitirince çekip gideceğine Yusufun dükkânında oturup yârenlik ediyor. Allah Allah! dedim. Yusuf'un da konuşacak lafı olur mu ki? Kız da ona söyleyecek ne bulur? Benim gibi biri... Üstelik tepesinde saçı da kalmamış. Bir gün, iki gün, kız öğlen demiyor, akşam demiyor, Yusuf'la oturup bakışıyor. Bir gün ne göreyim, Yusuf evden sazını getirmiş. Güzel çalardı ha, delikanlılığımızda az mı ahenkler yapmıştık, hovardalıkta az mı saz paralamıştık! Ama senelerden beri eline aldığı yoktu. Dediğim gibi, bir gün dükkâna getirmiş, tıngırdatmaya başladı. Bir gün, iki gün, arkası gelmez. Baktım kız da yavaş sesle okuyor. Ahenk yolunda. Burada ne müşteri olacak? Akşama sabaha birkaç memur, pazardan pazara birkaç köylü... İş yok, vakit çok. İnsan bundan azarmış zaten. Bir gün Yusuf'u çektim yanıma. Ülen, dedim, ne olacak senin halin? Ne var ki, dedi. Daha ne olsun?.. Güpegündüz koynuna alacak değilsin ya? Halinden utan! Yusuf bir kızardı. Aman, emmioğlu, ağzına aldığın lafa bak. Şart olsun eli elime değmedi. Yârenliğimden hoşlanıyor herhalde... Bir iki de köy deyişi çalıyorum, gülüp, “Sağ ol Yusuf Ağa” diyor. O kadar... Böyleleri bize bakar mı?.. Ama bunu derken içi de kan ağlıyordu. Neyse ki umudu yoktu. Ara sıra kız dükkâna uğramayıverirdi. Hani gece oyundan sonra efendiler ahenge götürürlerdi de sabaha kadar kızlara içirip oynatırlardı, ondan. Böyle zamanlarda Yusufun hali pek perişan olurdu. Melül melül önüne bakar, sazına dokunur, müşteriye itibar etmezdi. Birinin yüzünü kesiverecek de başına dert alacak diye korkardım. Arada benim dükkâna bir uğrardı. Ne haber senin avrattan deyince: Bırak şu kahpeyil diye celâllenir, amma akşama doğru kız gelince sazını kucağına alıp boynunu büke büke çalardı. Her hallerini görürdüm; dükkânı ayna gibi karşımda... Yusuf yavru kuzu gibi karıya baktıkça domuzun kızı da sırıtıp oynaşırdı. Ama Yusuf'un dediğine bakılırsa pek halden anlarmış. Onun babası da berbermiş. Altı aynalı dükkânı varmış. Sekiz kardeş oldukları için bunlara bakmazmış. Kız da ekmeğini bu yolda aramış. Nasip buymuş.

“İlle günün birinde işler bozuluverdi. Bizim deli Yusuf bir akşam duramamış, kafayı çektiği gibi tiyatroya dayanmış. Geçmiş en öne kasılmış. Karı onu orada görünce bir şaşırmış. Sonra gözünün ucuyla bir selam çakmış. Yusuf kendini tutamayıp “Aaaah” diye bir bağırmış. Kız bunun üzerine şöyle bir daha başka türlü göz atmış. Yusuf büsbütün kendini kaptırıp, “Kurban olayım” diye çığırmış. Kaymakam köşeden işaret edince Yusuf'un kolundan tutup dışarı atmışlar.

“O günden sonra kız bir daha Yusufun dükkânına gelmedi. Herhalde rezillikten korktu. Kart adamın sevdalısı tatsız olur, yapıştıkça yapışır... Öyle yal.. Zaten çok da kalmadılar, üç beş gün sonra çekip Bursa'ya gittiler. Yusuf o geceden sonra kendini bıraktı, adamakıllı zebun oldu. Halinden korkmaya başladım. Kızı para istemeye dükkânın kapısına gelince bir bağırır, yedi mahalleye duyururdu. Kızcağız da, hani şu az evvel buraya gelen, gözünü silip eve kaçardı. Ama çok sürmedi. Beş on günde Yusuf kendine gelir gibi oldu. Bir gün dükkâna uğradı: “Bizdeki de akıl mı ya? dedi, “öyleleri bize bakar mı? Gönül eğledi gitti... Yalnız dilleri pek hoştu. Dargın kaldığıma yanarım!” dedi. Durdu, durdu: “Kim bilir şimdi nerdedir, kimlere tatlı dil döküyordur? diye içini çekti. “Yusuf, aklını başına topla, evine, ailene mukayyet ol; dedim. Allah bilir ya, yürekten söylemedim. Biz de gönül hali nedir biliriz. Sevdalıya pent vermesi kolaydır. Gel de sevdayı çekene sor... Ama dediğim gibi, Yusuf kendini çabuk topladı. Çoluğuna çocuğuna bağırmaz oldu. Kızın lafını etmedi. Bir gün baktım, sazını da evine götürmüş...

“Eh, artık bu da geçti diyordum. Bir gün Yusufla benim dükkânda oturup konuşuyorduk. “Bana bak Yusuf” dedim, “insan hali işte böyle. On beş günlük ömrü on beş seneye sığdıramazsın da, on beş senelik ömrü on beş günde yaşayıverirsin! Aldırma, Allah ömür verir de sakalımız ağarır, belimiz bükülürse karşı karşıya oturur, bugünleri anıp söyleşiriz. İnsanın iyi günü de, kötü günü de geçer, elverir ki bugünlerden anacak bir şey kalsın!” Yusuf başını sallar, içini çekerdi. Lâkin gönlünün derdi kalmamıştı, her halinden belliydi. İşte o sırada içeri bizim Kara Hakkı girdi. “Hoş geldin Hakkı, işler nasıl?” dedim. “Ortalarda görünmedin, deliğe girdin sandık...» Kara Hakkı pek köyde durmaz, Bursa, Balıkesir, İzmir'e kadar dolaşır, keyif satardı. Senin anlayacağın esrar götürürdü. Bizim buranın kendirinden çok âlâ esrar çıkar ha! Hakkı, “Aleykümselam” dedi. Yusuf'u görünce, “Aman üstümde kalmasın, Yusuf Ağa, sana selam getirdim!” dedi. Yusuf bir sarardı. İçine doğmuş garibin... Kimden?” dedi. Hakkı güldü. “Malın gözü imişsin ya, Yusuf Ağa, hiç senden ummazdım. Hiç de fena karı değill” dedi. Sonra anlattı. Balıkesir'den gelirken Susurluk'ta bir handa kahve içiyorlarmış. Bursa'dan Balıkesir'e giden bir kumpanyaya rastlamışlar. Şundan bundan konuşurlarken Hakkrnın Orhangazili olduğunu, şimdi de oraya gittiğini duyan bir karı “Aman, orda berber Yusuf vardır, tanır mısın?” demiş. Hakkı, “Yusuf'u kim bilmez?” deyince, “Yusuf'a benden çok selam et!” demiş. Adını da söylemeyip, “sen selamımı diyiver, o bilir? demiş. Hakkı işin alayında, hem anlatıyor, hem gülüyordu. İkide bir Yusuf'un dizine vurup, “Yaman adammışsın Yusuf Ağa, karı durdu durdu sana selam etti. Kamyona binip tozun toprağın içinde kaçarken bile kafasını camdan uzatıp, aman Yusuf'a selamımı unutma! diye bağırdı” diyordu.

“Yusuf sesini çıkarmadı. Ben Hakkı'nın tıraşını bitirinceye kadar bir yeryüzüne, bir gökyüzüne bakıp oturdu. Hakkı'nın arkasından, bir söz bile demeden çıktı, dükkânına gidip kepenkleri indirdi, kapıyı kilitledi. Tekrar benim dükkânıma geldi. Anahtarı uzatıp, “Al Emmioğlu, bu sende kalsın. Selamını aldım, gayrı buralarda duramam. Herhalde onu bulmalıyım!” dedi. Aman Yusuf, etme Yusuf demeye vakit kalmadan çekti gitti. İşte o gidiş.”

Birbirine doladığı uzun ve ince bacaklarını açtı, bana doğru uzattı. Kocaman ve ökçeleri basık ayakkaplarının burnu adeta diz kapaklarıma kadar geliyordu. Düşünceli bir tavırla başını sallayarak:

“Çoluğu çocuğu ortada kaldı” dedi. “Bu kadar sene karşıbekarşı esnaflık ettik. Aynı zanaatın ekmeğini yedik. Onlara bakmak bize düştü artık!”

Sonra, gözlerini karşı dükkâna dikti. Biraz düşündü. Hakikatleri olduğu gibi görmekten ve söylemekten hiçbir korkusu olmayan insanlara mahsus bir açıklıkla ilave etti:

“Hem Yusuf dükkânını kapatıp gidince onun müşterisi de bana kaldı. Çocuklarının nasibi bana devroldu. Onların nafakası boynumuza borçtur.”

Söyleyecek bir söz bulamayarak etrafıma bakındım. Otelin önünden gelen motör sesleri otobüslerin geçmeye başladığını haber veriyordu. Acele tıraş parasını vererek sokağa fırladım. İçimde tuhaf bir utanma vardı. Güzel bir manzara için bir günlük itiyadımı değiştirmek, bir gecelik rahatımı feda etmek, bana kaybedilmiş bir alışveriş gibi gelirken, bir kuru selamın arkasından başını alıp giden Yusuf'u ve onun, içinde kim bilir ne dünyalar yaşayan, saçsız başını düşünüyordum.

Dört elle sarıldığımız birçok kıymetlerin; uğrunda, sahici bir insan gibi kalbimiz ve kafamızla yaşamayı feda ettiğimiz binlerce sözde mühim şeylerin ne kadar kolay fırlatılıp atılabileceğini bana öğreten Yusuf! Benden de sana selam olsun...$kitap$, 1490) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 7, $kitap$Bir Mesleğin Başlangıcı$kitap$, $kitap$Gece yarısından iki saat kadar sonra trenimiz Sıvas'a geldi. Ankara ile Kayseri arasında bizi adamakıllı bunaltan sıcağa mukabil Sıvas'a yaklaştıkça ve gece ilerledikçe hatırı sayılır derecede sert bir soğukla karşılaşmıştık. Arkadaşımla birlikte ceketlerimizin yakasını kaldırarak, istasyon büfesine girdik, birer çay istedik. İçerisi nefesten ve sigara dumanından buğulanmıştı. Bütün masalar doluydu. Başlarını masanın muşambasına koyup uyuyanlar veya bizim gibi yer bulamayıp ayakta zeytinyağlı biber dolması yiyenler vardı... Ankara, Samsun, Diyarbakır ve Erzincan'dan gelen ve bu istikametlere giden trenlerin hareket ve muvasalat zamanları gece yarısından sonra saat bir ile üç arasına tesadüf ettiği için bu saatlerde Sıvas istasyonu, binanın dışını kaplayan derin sükünetle büyük bir tezat halindeydi. Arabacılar, kaybettikleri müşterilerini, tren kalkıverir de paramı alamam korkusuyla, peronun dört tarafına koşup arıyorlar, askeri mektep talebeleri başörtülü anneleriyle vedalaşıyorlar, yer yer dizilmiş bavulların kenarında, atkılara sarılmış küçük çocuklar uyukluyor veya vızıldıyorlar, istasyonun henüz parke döşenmemiş, toprak ve karanlık kısmında köylüler heybelerinin ve sepetlerinin arasında çömelip oturuyorlardı.

İstasyonun önü karanlıktı. Atlarının renk ve şeklini, arabacısının yüzünü görmeden bir faytona atladık. Şimdi ismini hatırlayamadığım, fakat herhalde “Palas'lıkla alakası olan han bozması bir otelin önünde durduk. Bize gösterilen odada, verilen kati teminata ve insanı sersem eden filit kokusuna rağmen tahtakurularından uyumak mümkün olamayacağını tecrübelerimle biliyordum. Bir tek ümidim, ayakta duramayacak kadar yorgun oluşumdu.

Arkadaşım halkiyat tetkikleri yapmak, hikâye ve şiir toplamak için seyahate çıkmış genç bir âlimdi. Kayseri'den trene binmiş, artık sıkılmaya başladığım yalnız yolculuğun hiç olmazsa bir kısmına iştirak edeceği için beni pek sevindirmişti. Gözlüklerinin arkasından biraz mahcup bir hal ile etrafı süzen gözleri, tesadüf ettikleri cansız eşyadan bile rivayet toplamak istiyormuş gibi meraklı ve sorucuydu. Bize muslukların yerini gösteren, yastıkların kirli tarafını el çabukluğu ile alta çevirip, meydana çıkan tarafın daha berbat olduğunu görünce pişkin bir gülüşle yüzümüze bakan otel hizmetkârını derhal sorguya çekti, âşık kahvelerinin yerlerini, meşhur saz şairleri bulunan köylerin isimlerini öğrendi. Hatta bir aralık uyku sersemi adamı oturtup Bey Böyrek? veya Köroğlu masallarının Sıvas rivayetini söyletmeye kalkacak diye korktum, bir bahane ile delikanlıyı savdım.

Uyandığımız zaman güneş basma perdelere vurmuştu. Derhal pencereye koştum. Gecenin karanlığında girip kirli yatağına yattığım bu Anadolu otel odalarının penceresinden baktığım zaman tesadüf edeceğim meçhul manzaranın merakını daha yatmadan duymaya başlarım. Önüme bazen kavak ve erik ağaçlarıyla dolu bir bahçe, bazen yıkılmak üzere bulunan kerpiç bir duvarla çevrilmiş bir mezbele, bazen de heykelli ve minimini ağaçlı bir hükümet meydanı çıkar.

Bu sefer gördüğüm, vitrininde birkaç bayat patlıcan, yeşil biber ve büyük bir buzdolabı teşhir edilen “lüks” bir lokantaydı. Hemen perdeleri kapattım. Sokağa çıkar çıkmaz arkadaşımdan ayrıldım. O, âşık kahvelerini dolaşmaya ve Sıvas'ta halkiyatla meşgul birkaç meraklıyı aramaya gitti, ben şehri gezdim. Akşamüzeri kenar mahallelerden birinde karşılaştık. Yanında yerli bir zat ile acele acele gidiyordu.

“Koca Recep isminde biri varmış, onu arıyoruz!” dedi.

“Saz şairi mi?”

“Hayır!”

“Ne yapacaksınız?”

“Bize karı buluverecek.”

Biraz hayretle, fakat daha ziyade inanmayan bir gülüşle yüzüne baktım. O da gülümsüyordu. Bu taraklarda hiç bezi olmayan arkadaşımın birdenbire hovardalığa kalkmış olmasına ihtimal verilemezdi. Nitekim izah etti:

“Düğünlerde ve bazı eğlencelerde kadınlar tarafından söylenen şarkıları bir türlü toplayamıyorum. Aile kadınlarını çağırıp söyletmeye imkân yok. Ötekilerin de yolunu ben bilmiyorum. Arkadaş bu Koca Recep'i salık verdi. Birkaç sesi güzel ve çok şarkı bilen kadın buldurmak istiyoruz.”

“Eh. Bu bahane” dedim. “Şunun doğrusunu söylesene, düpedüz avrat oynatacaksınız. İçki falan da var mı?”

Sıvaslı zat:

“Onsuz olur mu canım?” dedi.

İşin ilmi tarafından ziyade bu cihetin onu alakalandırdığı belliydi.

Koca Recep'i bulup kadınları temin ettikten sonra beni gelip otelden almayı kararlaştırdılar. Ayrıldık. Otelin altındaki kahvede bir düzineye yakın çay ve gazoz içerek ve üç gün evvelki gazeteleri karıştırarak iki saat bekledim. Nihayet arkadaşım geldi:

“Hadi, hadi, kadınlar bekliyorlar, çabuk!” dedi. Dışarı çıktık. Sokakta kimseler yoktu.

“Hani?”

“Burada olur mu yahu? Şehrin dışında, arabalarda!”

Tereddüt ettim:

“Nereye gidiyoruz?”

“Paşa fabrikasına. Orası ağaçlık ve sulakmış. Güzel bir yer olduğunu söylüyorlar.” Güldüm:

“Görüyorum ki manzaranın letafetiyle de alakadarsın. Bu iş yalnız ilmi bir tetkike benzemiyor. Allah versin... Kadınlar nasıl?”

“Görürsün!”

Bu sözü adeta tehdit eder gibi söylemişti.

Şehrin dışında, karanlıkta birkaç arabanın beklediğini fark ettim. En arkadakine atladık, yola düzüldük. Arabada benden ve arkadaşımdan başka iki kişi daha vardı, biri akşamüzeri gördüğüm yerli zat, diğeri kır sakallı, ellilik bir adamdı. Elini göğsüne koyarak derin bir sesle “Merhaba!” dedi. Ve bir daha bizimle meşgul olmadı. Karanlıkta güçlükle seçtiğim hatları, ciddi, düşünceli bir çehreyi ifşa ediyordu. Sakalı muntazam ve kısa kesilmişti. Bol yakalı ve sedef düğmeli mintanı ve büyük aba ceketiyle daha ziyade bir mahalle imamına benzeyen bu adamın böyle bir eğlenceye iştirak etmesini garip buldum. Sıvaslı zatın bir aralık ona “Koca Recep” diye hitap ettiğini duyunca hayretim büsbütün arttı. Anadolu'nun muhtelif şehirlerinde, oturak âlemi yapmak isteyenlere avrat buluveren, gizli umumi kadınların tellallığını yapan birçok adamlar tanımıştım, fakat şu karşımda bir halk filozofu, bir köy muhtarı vakarıyla oturan nur yüzlü adam bunlardan biri olabilir miydi? Karşımda oturan ihtiyarı yakından tetkik etmek için eğildim. Fakat önümüzdeki arabaların çıkardığı toz bulutları karanlıkla birleştiği için hiçbir şey göremedim. Gittiğimiz yerde derhal rakı sofrası kuruldu. Kadınlar arkadaşımın “görürsün” dediği kadar da varmış. Yaşlı ve harap çehreleri, gümüş mecidiye büyüklüğünde kırmızı damgalı yanakları, rastıklı çatık kaşları, katmer katmer buruşuk boyunlarıyla zavallı bir manzara arz ediyorlardı. Fakat sazlarla beraber şarkı söylemeye başlayınca, seslerindeki garip bir hüzün, Orta Anadolu havalarına daha cana yakın bir eda veren o tatlı çatlaklık, suratlarının korkunç mahiyetini gözlerimden sildi.

Koca Recep bir kenarda oturmuş, etrafla hiç alakası yokmuş gibi önüne bakarak ağır ağır rakı içiyordu. Etrafındakilerin ona karşı gösterdikleri hürmete benzeyen bir çekingenlik, büsbütün merakımı artırdı. Bütün gece gözlerimi kendisinden ayıramadım. Zaman zaman kalkıp etrafında dolaştım, yanına oturdum, fakat bir türlü söz açamadım. Kadınlar bile rakıyı ilk defa ona uzatıyorlar, karşısında başlarını öne eğerek bekliyorlardı. Nihayet, belki de içkinin verdiği bir cesaretle, tam yanı başına oturarak:

“Eh, nasılsın bakalım Recep Ağa?” dedim.

Yüzüme bakmadan cevap verdi.

“Çok şükür.”

Bir müddet durdum, sonra saçmaladım:

“Bu kadınlar da pek kart şeyler...” Sonra derhal tashih ettim: “Fakat sesleri fena değil... Ustaca okuyorlar...”

Gözlerini bana çevirdi. Uzun, kır kaşlarının altındaki açık kahverengi gözleri sakin ve lakayttı.

“Ustadırlar...” dedi. “Bilmedikleri hava yoktur. Efendi yazacakmış dediler de onun için bunları getirdim!”

Kadınların burnunun dibine sokulup gözlerinin içine bakarak defterini dolduran, ara sıra onlardan birini kenara çekip yavaş sesle yazdıklarını kontrol eden arkadaşımı gösterdi. Sonra tekrar yüzüme baktı:

“Genç avratlar da var... İstersen bir akşam da onları getiririz. Kendileri de güzeldir, oyunları da...” dedi.

Bir türlü sormak istediğim şeyi soramıyor, kekeliyordum. Nihayet dudaklarımdan manasız bir söz daha fırladı:

“Sen ne iş yaparsın Recep Ağa?” dedim.

Hayretle beni süzdü. “Aptal mı bu herif?” demek istediği belliydi.

“Görmüyor musun ne iş yaptığımı?” dedi. “İlle bunun adını mı söylemeli?” Mahcup mahcup önüme baktım. Başımı kaldırdığım zaman Recep'in beni hâlâ süzmekte oldugunu gördüm. Bu sefer bakışlarında benim merakımı, hayretimi iyice anlayan bir gülümseme görür gibi oldum. Hakikaten bu gülüş biraz sonra bütün yüzüne yayıldı, ona hem masum, hem kurnaz bir çocuk çehresi gibi tatlı bir hal verdi.

“Bu işi bana yakıştıramadın değil mi?” diye sordu.

Başımı tasdik makamında öyle süratle salladım ki, adam tekrar ve daha çok güldü. Sonra ciddileşerek uzun zaman önüne baktı. Ben de bir şey soramıyor, sarhoş oldukları için arak istenilen şarkıyı söylemeyen ve keyiflerine göre bağırıp oyuna kalkan kadınlara bakıyordum. Arkadaşım da yazmaktan yorulmuş, sırtını bir ağaca verip ayaklarını uzatarak gözlüklerinin arkasından etrafı seyre dalmıştı; serin bir rüzgâr etrafımızdaki birçok derelerin ve şelalelerin sesini, iri ağaçların yaprak hışırtısıyla karıştırıyor ve uzaklara götürüyordu. Karanlık fakat berrak gökyüzünde yıldızların sayısı beş on misli artmış ve gök kubbesi üstümüze doğru bir hayli alçalmış görünüyordu.

Bir aralık Recep ile tekrar göz göze geldik. O, birkaç saniye evvel kesilmiş bir mükâlemeye! devam eder gibi:

“Biz bu işe kabadayılık yüzünden başladık!” dedi.

Ne demek istediğini iyi anlayamadığım için yüzüne baktım.

“Allah inandırsın böyle...” dedi. Sonra, ikide birde sessiz gülüşlerle sözünü keserek, kısaca anlattı:

“Gençliğimde ben bu yakaların en kabadayı, en gözü pek hovardasıydım. Hatırımı saymayan delikanlı yoktu. Babamdan kalma beş on kuruş da vardı, kimseye muhtaç değildim. Arkadaşlar sağ olsun, hiçbir eğlenceyi bensiz yapmak istemezlerdi, sen olmayınca tadı çıkmıyor derlerdi. Sonra ortalığı yıldırmış olduğum için, şurda burda saklı kanlan bensiz alıp getiremezlerdi. Zorlu bir efenin yanındaki avradı sürüyüp almak için hep beraber gider, lüzum olursa tabancaya, bıçağa sarılır, evvel Allah boş dönmezdik. Sonraları namımız öyle bir yayıldı ki, hangi avradın kapısına dayansam, gelmem demez oldu. Ama yalnız bana... İşte oğlum, meğer bu kabadayılık bizim işin başlangıcıymış. Benim haberim yoktu... Şimdi şimdi anlıyorum... Bir eğlence yapsak, bir avrat oynatmaya kalksak hemen arkadaşlar bana gelirler: “Aman Recep, kurbanın olalım, bu kahpeyi senden başkası sürüyemez... derlerdi. Bu laftan gönlüme de hiçbir kötülük gelmezdi ha, ne olacak, arkadaş hatırı için olduktan sonra... Ama yavaş yavaş bizim babadan kalma mallar da hovardalıkta eriyip gitmeye başladı. Arkadaşlardan gizlimiz yok ki, bir gün bana: “Aman Recep, dediler, bu iş böyle gitmez, aklına bir kötülük gelmesin ama, senin yaptığın doğru değil, hem yoruluyorsun hem de araba parasını, getirdiğin avradın masrafını sen çekiyorsun. Hiç olmazsa araba parasını biz verelim...” Eh, bunda ne var, pekâlâ, dedim. Bir zaman böyle gitti. Bizde geçinecek kadar bir mal kalmadı... Avrat oynatmaya falan gitmez oldum... Arkadaşlar yine geldiler, sen olmadan bu iş olmuyor, senden daha zorlu kabadayı aramızda yok, bizi boşlama... dediler. Fakat bu sefer avradın masrafını da bize verdirmez oldular. Yavaş yavaş eğlencenin masrafını görürken de benden para almadılar. Ben de, aman, ille masrafa katışacağıml diyecek halde değildim... Derken günün birinde işi açığa vurdular. “Uzun etme Koca Recep” dediler, “sen olmazsan biz avrat bulamayacağız, arkadaşlık namına sen bu işi yapıyorsun, ama kendi işinden gücünden oluyorsun, bak malını mülkünü bu yolda yedin, al şunu bakalım, aramızda topladık..” Bunu deyip elime birkaç kayme sıkıştırdılar. Ama bundan sonra da halleri tavırları bir değişiverdi. Artık üç beş kâğıdı cebine koyan, Koca Recep, bana falan avradı getiriver, diye yanaşmaya başladı. İşte böyle...”

Birdenbire sustu, hikâyesini yarıda bırakmış gibi bir hali vardı. Önüne bakıyordu.

“Peki, sonra?” dedim.

Yüzüme tekrar dalgın dalgın baktı:

“Ne sonrası?” dedi. “Sonrası işte gördüğün gibi oldukl..”

Arkadaşım yerinden kalkmış bana doğru geliyordu. Birkaç kişi, her biri bir yanda sızıp kalmış olan karıları arabalara yüklemeye çalışıyordu. Hava adamakıllı serinlemişti. Biz de doğrulduk. Recep Ağa sakalını karıştırarak önden gidiyordu. Arabada da hiç konuşmadık. Yalnız şehrin kenarında inip birbirimizden ayrıldığımız sırada yanıma geldi, tavrı o kadar ciddi ve düşünceliydi ki, hikâyesine devam edecek sandım ve bekledim. Fakat o:

“Lüzumum olacak olursa beni İsmail'in kahvesinde ararsın!” dedi ve omuzları dik, başı önde, evinin yolunu tuttu.$kitap$, 1089) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 8, $kitap$Bir Konferans$kitap$, $kitap$Büyük şehirlerimizden birine yakın bir köyde yeni bir yatılı okul açılıyordu. Açış törenine maarif müdürü, müfettişler, şehrin mühimce adamları ve “köycü'ler, bir kafile halinde otomobillerle gittiler. Köy halkı, bu golf pantolonlu, kasketli, kara gözlüklü, boyunları fotoğraf makineli kalabalığı, yolun iki yanına dizilerek, derin bir sükütla karşıladı. Gelenler derhal yeni yapılan okulun önündeki meydanda toplandılar. Henüz kapatılmamış kireç kuyularının, inşaattan sökülmüş tahtaların, kum ve çakıl yığınlarının etrafında geniş bir halka oldular. Bunların arkasında, herhalde tahsil çağında oldukları için, köyün küçük yaşlı sakinleri birikmişti. Asıl köylüden, civar damlardan bakan birkaç kadından başka, kimse görünmüyordu. Gelenler birbiri arkasına birçok nutuklar verdiler, atılan dev adımlardan, köylerin nurlanmasından bahsettiler ve alkışlandılar. Sıra okulun gezilmesine geldi. Misafirler, henüz badana kokan binanın içini dolaştılar. Maarif müdürü davetlilere, binanın şurasında burasında görülen sıva dökükleri, çatlaklar hakkında izahat verdi; henüz kati tesellümün yapılmadığını, bütün bu kusurların müteahhide tamir ettirilmesine çalışıldığını söyledi. “Efendim!” diyordu, “Nafıa mühendislerine meram anlatamıyoruz... Bakın, koridorlara döşenen parkeler daha okul açılmadan yerinden oynamaya başladı. Kontrole gelen mühendisler, amele fazla gezindiği için böyle olmuştur, müteahhidin kabahati yoktur, diye rapor verdiler... Yarın talebe bunların üzerinden uçarak gidecek değil ya, onlar da gezinecek, koşacak... Bu müteahhitlerle başa çıkamıyoruz efendim...”

Misafirler köy ve civarını da beş on dakika içinde iyice gezip dolaştılar. “Köycü'ler yolda ve kahvede rastladıkları bazı köylülerle lafa girişmek teşebbüsünde bulundular. Aralarında, köycülük tahsili için Paraguay'a gidip senelerce kalmış biri vardı, sesini tatlılaştırıp yumuşatarak türlü şeyler soruyor, hiçbir şey ifade etmeyen kısa cevaplar alıyordu. Bütün gayretlere rağmen, konuşmalar birkaç sual ve cevaptan ileri gidemedi. Soran karşısındakinin acaba ne diye bu kadar her şeyden habersiz, vurdumduymaz olduğunu, sorulan ise ötekinin neden böyle ipe sapa gelmez şeyler sorduğunu düşünerek birbirlerinden ayrıldılar.

Bu aralık, şehirden gelenlerin arasında bulunan bir “iktisatçı”, köylüye daha faydalı olmak isteğiyle, kooperatifçilik alanındaki bilgilerini kullanmayı akıl etti. Maarif müdürüne ve köye beraber gelmiş olan nahiye müdürüne, “Tam fırsattır, şunlara kooperatifçilik hakkında bir konferans vereyim!” dedi. Kendisi, memleketi sadece bu nevi şirketlerin yükselteceğine inanmıştı. Böyle bir teklifi kabul etmemeye imkân yoktu. Herkes, “Pek güzel olur... Biz de istifade ederiz!” diye samimi fikrini beyan etti.

Yalnız, konferansı asıl dinleyecek olanların mütalaası alınmadı. Köyde adam dolaştırılarak halk yeni okulun boş sınıflarından birine toplandı. Hatip duvarın dibinde yerini alarak boynunu ileri geri uzattı; mendilini çıkarıp gözlüğünün camları arkasındaki çipil gözlerini sildi. Köylüler henüz pek kurumamış olan çimento döşemenin üzerine oturmuşlar, şehirliler de sağ ve soldaki duvarların kenarına dizilmişlerdi.

“İktisatçı” sözüne başlamadan evvel dinleyicilere, üst üste birkaç defa, “Aman, sözlerimde anlamadığınız bir yer olursa hemen sorun!” diye ihtar etti. Ondan sonra kooperatifçiliğin kısa bir tarihçesini yaptı ve tam kırk beş dakika, hiç durmadan sözüne devam etti. Ara sıra dinleyicilerin yüzüne şüpheyle bakarak “Nasıl, anlıyor musunuz?” diye soruyor, köylülerin evet makamında başlarını salladıklarını, bazılarının “anladık, anladık!” dediklerini görüp işitince emniyetle sözüne devam ediyordu. Karşısındakilere ancak bir kısmını verebildiği büyük ilim denizine dalmıştı. “İstihsal kooperatiflerine gelince...”, “İstihlak kooperatiflerine gelince...”, “Kooperatifçiliğin memleketin ekonomik bünyesi üzerinde yapacağı şifakâr tesirlere gelince...” diyerek meseleyi her tarafından ele alıyor, tüketmeden bırakmıyordu.

Nihayet, ağzı kurumuş, fakat gözleri kendi sözlerinin heyecanıyla yaşarmış bir halde ve “Söyleyin bakalım, şimdi aklınız yattı mı? Beni iyice anladınız mı?” sorusuyla konferansını bitirdi.

Bütün köylü dinleyiciler, derin bir uykudan uyanır gibi kımıldadılar.

“Çok doğru dedin!.. Hepimiz anladık!” diyerek hatibi müköfatlandırdılar, sonra hep birden yerlerinden kalkıp bir kenara çekilerek misafirlere yol verdiler.

Herkes çıktıktan sonra içerde beş on köylü ile nahiye müdürü, bir de şehirden gelenler arasında bulunan eski bir köy öğretmeni kalmıştı. Bu sonuncusu, şüpheyle dolu gözlerini, kabahatli gibi hepsi önlerine bakan köylülere çevirdi:

“Ülen, ne anladınız o efendinin dediklerinden?” diye sordu.

Köylüler cevap vermeden birbirlerinin yüzüne baktılar. Nahiye müdürü, öğretmenden cesaret almış gibi, gülümseyerek:

“Hadi canım, doğrusunu söyleyin... Ben bile bir şey anlamadım da, siz ne anlayacaksınız?” dedi.

Bunun üzerine köylülerin birkaçının yüzünde hafif bir gülümseme dolaştı. Nihayet içlerinden orta yaşlı biri genç nahiye müdürünün ve yaşlıca öğretmenin yanına sokuldu:

“Aslını ararsan biz de bir şey anlamadık amma, müdür bey...” dedi, “ne idelim, dinledik iştel..”

Öğretmen, bir talebesini paylar gibi:

“Peki, ne diye anlamadık demediniz öyleyse? Adamcağız kaç defa sordu da!..” dedi.

Köylü, içinden gelen bir gülüşü zapt etmek istiyormuş sandıracak kadar ciddi bir çehreyle:

“Aman beyim!” dedi, “Anlamadık diyelim de bir daha baştan mı anlatsın?”$kitap$, 471) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 9, $kitap$Yeni Dünya$kitap$, $kitap$Bu civarda kendilerine “Abdal” denilen Türkmenlerden iki davulcu, bembeyaz ve uzun şalvarlarını uçurup davullarını havada savurarak, toprak damlardan birinin üzerinde oynuyordu. Biri yaşlı, biri gençti. Baba oğul oldukları ilk bakışta anlaşılacak kadar birbirlerine benziyorlardı. Yaşlısı, esmer yüzlü, kırçıl sakallı, orta boylu bir adamdı. Halinden umulmadık bir çeviklikle sıçrıyor, dönüyor, davulunu fırlatıp yeniden tutuyor, tokmağını havada çeviriyor, bu sırada hiç aralık vermeden boyuna çalıyordu. Genci biraz daha uzun boylu, zayıf ve adamakıllı güzeldi. Babasına göre daha ağır davranıyor, arada sırada dönüp hoplasa bile, daha çok olduğu yerde davuluyla beraber eğilip doğrularak ve başını ikide birde geriye fırlatıp, kasketinin altından yüzüne dökülen simsiyah saçlarını yana atarak, babasını aşka getirmek ister gibi, bütün kuvvetiyle çalıyordu. Köy bir sırtın üzerine set set sıralanmış evlerden ibaretti ve alt taraftaki evin damı üst taraftakinin önünden geçen sokaktı. Bütün bu damların üstü genç, ihtiyar kadınlarla dolmuştu. Bir kısmı öbek öbek olmuş konuşuyor, bir kısmı kucağındaki yahut yanındaki bebeklerle uğraşıyor, onları emziriyor, bir kısmı da aşağıda davulcuların etrafında itişip kakışan biraz daha büyükçe çocuklara bağırıyordu.

Erkekler düğün evindeki bir odaya tıkılmışlardı. Kapıdan başka hiçbir yerden ışık almayan, toprak tabanlı odanın bir kenarında, alçak bir sekinin üstünde şehirden getirdiği iki misafiriyle hancı Yakup Ağa oturmuştu. Düğün sahibi —güveyin büyük kardeşi— dört yana koşup ortalığı idare, misafirlere ikram ediyor, kapıya yakın bir yerde pinekleyip duran ihtiyar bir âşığa, “Ne duruyorsun; çalsana!” diye sesleniyordu. Yirmi beş otuz kişi kadar insan küçük odanın kenarlarına sıkışıp oturmuşlar ve ortada ancak bir buçuk adım eninde ve boyunda bir yeri açık bırakmışlardı. Âşık sazını eline alıp gayet tatsız ve bozuk düzen bir hava çalmaya başlayınca, köşelerden birinde yarı karanlığa gömülmüş duran bir kadın ortaya çıktı, kaşıklarını avucuna yerleştirerek daracık yerde dönüp oynamaya kalktı. Fakat odadakilerin hiçbiri ne kadına, ne saza kulak asmıyorlar, önlerine bakmakta, yahut birbirleriyle fısıldaşmakta devam ediyorlardı. Yalnız şehirden gelen misafirler mühim bir şey görüyorlarmış gibi boyunlarını uzatıyorlar, birbirlerine ve hancı Yakup Ağa'ya manalı gözlerle bakıp gülümsüyorlardı. Saz, cılız bir sesle, oyun havasına benzer bir şey çalıyor, ortadaki kadın ise etrafındakilere küfretmeye hazırlanır gibi suratını buruşturup kaşlarını çatarak, iki yanına döner gibi yapıyor, bir sağ ayağını, bir sol ayağını yerden kesiyor, arada sırada da kendisinden beklenen küfrü söyler gibi hırçın bir tavırla kaşıkları şıkırdatıyordu.

Bu sırada, genç efendilerin oturduğu sekinin karanlık bir köşesinden kalın ve hâkim bir ses:

“Hüseyin!” diye bağırdı.

Saz ve oyun durdu. Düğün sahibi sesin geldiği yere segirtti:

“Buyur ağam!”

“Ülen, bu kötü avradı nereden buldunuz? Düğününüze yakıştıramadım...”

Hancı Yakup Ağa, kocaman eliyle ortada oynayan karıyı gösteriyor ve dik sesiyle söyleniyordu. Kadın oyunu bırakıp bu tarafa kulak vermeye başlamıştı. Etrafta oturanlar da

Yakup Ağa'nın fikrine katılıyorlar, düğünde oynatmak için getirilen kadının sıskalığını, suratsızlığını ileri sürüyorlar, elleriyle göstererek:

“Baksana ülen Hüseyin, marazın biri...” diyorlardı. Kadın, onların bu sözünü tasdik eder gibi kesik kesik öksürerek:

“Neyim varmış ki?.. Oyna dersiniz oynarım... daha ne istersiniz ki?.. Bana buralarda ünlü Yeni Dünya derler” diye söze karıştı. Fakat onu dinleyen yoktu.

Güveyin kardeşi Hüseyin, Yakup Ağa'nın yanına sokularak kulağına eğilmiş, özür dileyen bir sesle mırıldanıyordu:

“Kusura kalma ağam, şehre ben gidemedim... Düğün telaşesi işte... Bizim oğlanlar da bunu bulup gelmişler, başka yokmuş hani de...”

Yakup Ağa, “İş size kalırsa tabii böyle olur!” diyen bir edayla başını salladı; sonra kalın sesiyle “Birini bizim hana yollayın, kâtibe söylesin, Deli Emine'yi çığırsınl” dedi.

Hüseyin derhal dışarı fırlayıp iki saat uzaktaki şehre birini yolladı. Yakup Ağa'nın itibarı köyde çok büyüktü. Şehre inen herkes onun hanında kalır, ekinini, yününü satmakta onun aracılığından faydalanır, sıkışınca ondan para alır, hükümette işi olsa, yahut bir vukuat yapıp mahkemeye düşse ondan medet umardı. Bir kötü avrat için hatırını kırmak doğru olmayacaktı. Zaten Yeni Dünya dedikleri bu karının da yüzüne bakılır hali kalmamıştı. Üç beş sene evvel ortaya çıkıp gençliği sayesinde biraz nam kazanmış, fakat çabuk kötülemişti.

Hüseyin tekrar içeri girdiği zaman kadını, bir kenara oturmuş, etrafındakilerle münakaşa eder buldu:

“Deli Emine gelip de ne olacak? Bir düğüne bir avrat yetmez mi?”

Yanındakilerden biri:

“Sen de kendini avrat mı sayıyon?..”

“Böyle düğüne çok bile...”

Sekide oturan ve ilk defa bir köye gelmişe benzeyen şehirli efendiler pek eğlenceli buldukları bu konuşmaya fıkır fıkır gülüyorlardı. Kadın boyalı ve dağınık saçlarını sinirli sinirli toplamaya çalışıyor ve sapsarı dişlerini göstererek, her ağzını açana laf yetiştiriyordu. Yüzü, yanaklarındaki şekilsiz ve morumsu allıkları görünmez edecek kadar kızarmıştı. Gözlerinin altındaki buruşuk deri ikide birde ürperiyor, sıska çehresinde ifadesiz birer nokta gibi duran siyah ve biraz kanlı gözleri zaman zaman parlayıveriyordu. Öksürüğü de artmış gibiydi ve her öksürüşünde yanakları daha çok kızarıyordu. Nihayet etrafına laf yetiştirmekten yorulmuş gibi başını duvara dayadı, altı yamalı ipek çorapları ortaya uzatarak gözlerini kapadı.

Odada bulunanlar teker teker dışarı çıkıp, davul çalan Abdalları seyre gittiler. Yakup Ağa da şehirden gelenleri aldı, köyü gezdirmeye götürdü.

Sokaklarda bir sürü çocuk vardı. Ya birbirlerini, yahut tavukları kovalıyorlar, yahut da evlerde apteshane olmadığı için, bir duvar kenarına çömelip aptes ediyorlardı. On iki yaşlarında kadar görünen sarsak bir oğlan bir kapının eşiğine oturmuş, ağzından salyalar akarak, geçenlere sırıtıyordu. Köye gelirken uzun bir seyahate çıkıyormuş gibi ayaklarına çizme, başlarına spor kasket ve gözlerine siyah gözlük geçiren efendiler, yanlarında yerli bir hükümdar azametiyle yürüyen Yakup Ağa'ya, ecnebi seyyahlar gibi ardı ardına sualler soruyorlar, bazen de birbirlerine yabancı bir dilde bir şeyler söylüyorlardı. Köye dair her öğrendikleri şeyden sonra yüzleri, bunu eskiden biliyorlarmış da yalnız bir kere daha duymak istemişler gibi, bilgiç bir ifade almaya çalışıyor, kaşları düşünceli bir kıvrıntı ile geriliyor ve başları, “Tabii, tabii, malum” der gibi sallanıyordu.

Mevsim mart başlarıydı. Karlar erimiş, köyün yolları, bazı çukur ve gün görmez yerlerde, pis kokulu bir çamur yığını haline gelmişti. Dört yana koşuşan tavuklarla çocukların saçtığı çamur, efendilerin ütülü külotlarına sıçramış ve yüzlerini buruşturmuştu. Tekrar düğün evine döndüler, şimdi boşalmış olan yarı karanlık odada oturup köylerimizin medenileşmesi çarelerini bulmaya başladılar. Fakat on dakikadan fazla bu mevzuda duramadılar, şehir dedikodularına, maaş, ücret, barem meselelerine geçtiler ve biraz sonra da uyuyuverdiler.

Deli Emine akşama doğru, yüzü keyifli bir gülüşle parlayarak köye geldi. İşte onun kıymeti böyle eninde sonunda anlaşılır ve şöhretine kapılıp “Yeni Dünya'yı çağıranlar, nihayet ona muhtaç olurlardı. Arkasında bir sürü meraklı ile beraber odaya girince, evvela oturanların kibar kibar ellerini sıktı, bir köşede kendisine hiç saklamadan düşmanca bakan “Yeni Dünya'ya tepeden bir “boncur” fırlattı, sonra bir kenara oturarak acele hareketlerle oyuna hazırlanmaya başladı. Tombul vücuduna ve kırka yaklaştığı açıkça görülen yaşına rağmen çok hareketli, pek çevik, adeta sabırsız bir hali vardı. Ayağından mestlerini, kalın bir yün çorabı, bunun altından da kısa bir erkek çorabını çıkardı. En altta meydana çıkan müslin çoraplı ayağına, yanına açtığı bohçadan aldığı, arkası kırmızı meşin, burun tarafı rugandan, yüksek ökçeli iskarpinlerini geçirdi. Sırtından mantosunu, hırkasını ve pazen entarisini sıyırdı; bu sırada, alttaki pembe ipek entarinin, biraz yukarı kalkarak etli ve esmer butlarından dört beş parmak boyunda bir kısmı meydanda bırakmasını temin etti. Başından örtüsünü attı ve ince belik! saçlarını arkasına döktü, kaşıkları eline aldığı gibi ortaya fırlayarak saza işaret etti.

Odanın toprak tabanına serilen kilimlerden bulut bulut tozlar kaldırarak oynuyordu. Yorulmak bilmez bir hali vardı. Kınalı ellerindeki kaşıkları kıyasıya çarpıyor, göbek atarken arkaya yatıp başını kenardakilerden birinin kucağına uzatıyor, iri dişlerini gösterip sürmeli gözlerini süzerek baygın baygın gülüyordu. Nihayet orada bulunanları kâfi derecede füsununa bağladığına kanaat getirince, her imtihana hazır bir güvenişle, Yeni Dünya'ya döndü:

“Ne oturup duruyorsun? Kalksana, beraber oynayalım!» dedi.

Sıska kadın bir an tereddüt etti. Karşısındakini, etraftaki seyircileri kin dolu fakat halsiz bakışlarla süzdü, sonra yavaşça doğrularak ortaya çıktı ve oyuna katıldı. Evvela vücudu hiç hareket etmiyor gibiydi; göğsünün hizasına kadar kalkan kolları kasılmış gibi dimdik duruyordu. Yüzünde usanmış bir ifade vardı. Etrafında top gibi sıçrayan Deli Emine'ye şaşkın şaşkın bakıyor ve o ikide birde kendisine çarptıkça düşecek gibi sallanıyor, etraftakileri güldürüyordu.

Deli Emine'nin oyununu daha serbest seyretmek isteyen, Yeni Dünya'nınsa ortada sadece kalabalık ettiğini gören birkaç kişi:

“Otursun şu karı yerine canım!” diye homurdanmaya başladılar; biraz sonra seslerini daha yükselterek:

“Ne dinelip duruyon orda? Oynayacaksan oyna, yoksa çekil otur!” diye bağırdılar.

Yeni Dünya önce ne söylendiğini anlamamış gibi yüzünü buruşturup sesin geldiği tarafa döndü, kırmızı gözlerini büzerek karanlığa bir müddet baktı. Sonra, sahiden yerine oturmak ister gibi ellerini yanlarına salıverdi. Fakat bir an tereddüt ettiği görüldü. Bu anda kafasından neler geçtiği, içinde nelerin olup bittiği bilinemezdi, ama senelerden beri savaştığı meydanı bu kadar kolay bırakıp çekilmek istemediği belliydi. Yüzünü yeniden bir allık kapladı. Yanakları birkaç kere ürperdi. Birinin üstüne atılmak istiyormuş gibi gözlerini orada bulunanlarda hırsla dolaştırdı ve kapının yanında oturan ihtiyar âşığı görünce haykırdı:

“Doğru dürüst çalsana be! Nerden bulmuşlar senin gibi sersemi? Ninni mi çalıyorsun?”

İhtiyar birdenbire durakladı; fakat bu hücumu pek de yersiz bulmamış olacak ki, cevap vermeden ve etrafına bakmadan çabucak sazını kucağına iyice yerleştirdi, tezenesini parmakları arasında çevirdi, var kuvvetiyle saza vurarak oynak bir havayı, bozuk düzen, fakat mümkün olduğu kadar çok gürültüyle çalmaya başladı.

Bu sırada Yeni Dünya'nın incecik vücudu ortada, gerilmiş bir yay gibi hareketsiz duruyor ve bekliyordu. Sazın ilk vuruşlarıyla birlikte bu vücut, kendisinden beklenmeyen bir çeviklikle harekete geçti. Boyalı saçlarını savurup yüzüne dökerek ve başını bir göğsüne, bir arkaya atarak, ortada fırıl fırıl dönmeye başladı. Şimdi Deli Emine ona yetişemiyordu. Ellerini başının üstünde birleştirip kaşıkları, dışarıda kalan sapları görünmeyecek kadar hızla birbirine vuran, kısa, fakat yine görünmeyecek kadar hızlı adımlar atan Yeni Dünya'ya çarptıkça bu sefer o sendeliyordu.

Kenarda oturan ve dünyanın hiçbir hadisesiyle ilgilenmelerine imkân olmadığını sandıracak kadar ruhları kütleşmiş görünen köylülerin bile yüzünü memnun bir gülümseme kaplamıştı. “Avratlar kızıştı ha!” diye birbirlerini dürtüyorlar ve daha rahat oturmak için yanlarındakileri iteliyorlardı.

Kadınlar yorulmak bilmiyorlardı. İhtiyar âşık ara sıra durup parmaklarını uyuşmuş gibi havada gerdikçe onlar sabırsız adımlarla geziniyorlar ve zavallı adamın dinlenmesine meydan vermeden hemen başka bir hava çaldırmaya başlıyorlardı. Yeni Dünya her an yeni bir maharetini ortaya döküyordu. Kâh bacaklarının arasında, kâh ensesinde kaşık çalıyor, belini arkaya büke büke başını topuklarına değdirecek gibi oluyor, bu vaziyette kollarını havada yılan gibi kıvırarak, kaşıklardan bazen baygın, bazen kesik, bazen de birdenbire hızlanıveren sesler çıkarıyordu. Kendisini seyredenleri unutmuş gibiydi. Hiç kimseyi görmeden sadece oynuyor, oynuyordu. Şakaklarından oluk gibi terler süzülüyor, gözleri kor gibi yanıyor, saçları savruluyor ve durmadan oynuyordu.

Deli Emine bu sıska karıdan geri kalmamak için bütün gayretini harcıyor, aynı hünerleri gösteremese bile, kendine mahsus birtakım inceliklerle etrafındakilerin, bilhassa sekide oturanların kalbini avlamaya çalışıyordu. Göbek atarken, önünde oynadığı adamın kucağına yaslanır gibi oluyor, saçlarını onun yüzüne savuruyor, pembe ipekli entarisini daha sık yukarı kaldırıp butlarını gösteriyordu. Oda adamakıllı kararmıştı. Kapının kenarında oturan âşığın bile yüzü belli olmuyordu. Nihayet ihtiyar adam birdenbire çalmayı kesip, sazı yanına bıraktı:

“Bittim gayrı, bende hal kalmadı” diye homurdandı.

Kapının yanında ayakta duran düğün sahibi, misafirleri ve odada bulunanları yemeğe çağırdı. Kadınları alıp götürdü. Dışarı çıkarken Yeni Dünya'nın da, Deli Emine'nin de bacakları, hatta bütün vücutları titriyor gibiydi.

Gece yemekten sonra bir kısım delikanlılar davulcularla birlikte köyün kıyısında sinsin oynarlarken, asıl hovardalar, daha da genişçe olan köy odasında toplanıp orada âlem yapmaya başladılar. İhtiyar âşığın yanına bu sefer komşu köyden gelen genç bir oğlan da katılmıştı. Küçücük curasını göğsüne dayayıp ince sesiyle türkü söyleyerek çalıyordu. Kadınlar ortada dolaşıp etrafa rakı ve büyük bir bakır sahandan salata veriyorlardı. Ara sıra oynasalar bile, birinin kadehinin boşaldığını görünce hemen oyunu bırakıp o tarafa koşuyorlar, gözlerini süzüp rakıyı dolduruyorlar, sonra bir kadeh de kendi ağızlarına atıyorlardı. Gece ilerleyip hava serinledikçe sinsin oynayanlar da birer birer gelmeye başladılar. Karşılıklı iki duvara asılan gaz lambalarının sarı ışığı altında birer kenara çöktüler. Kendilerine verilen rakıyı yüzlerini buruşturmadan bir nefeste içip yeniden dolan kadehi karşılarındaki kadına uzattılar. İki kadında da yorgunluk alameti yoktu. Hele Yeni Dünya büsbütün canlanmış, tazeleşmiş görünüyordu. Yüzünü yeniden boyamış, gözlerine kıyasıya sürme çekmişti.

Halinde de eski terslik kalmamıştı. Kendisine her laf atana gülerek cevap veriyor, hiçbir dokunaklı sözün altında kalmıyor, hatta önlerine bakıp mahcup mahcup oturan bazı toy delikanlılara kendisi musallat olup takılıyordu. Hakkındaki kanaati değiştirmiş gibiydi. Kadehleri birbiri arkasına, gözünü bile kırpmadan diktiğini görenler:

“Yaman karıymış be!.. Dehşetmiş!” diyorlar, boyuna rakı uzatıyorlardı. Hancı Yakup Ağa'yla beraber itibarlı bir köşeye kurulan efendiler de rakı içmekte başkalarından geri kalmamaya gayret ediyorlardı. Onlar da âdet böyleymiş diyerek kadehleri bir defada deviriyorlar ve her defasında kadehlerini, yanlarına oturup düğüne şeref veren karakol komutanıyla tokuşturuyorlardı. Yeni Dünya daha çok bu tarafa itibar ediyor, gündüzün olup bitenleri unutarak Yakup Ağa'yla şakalaşıyor, rakının yarısını onun iri göbeğine dökerek:

“Fıkaranın hakkı kalmasın!” diye nükte yapıyordu.

Gündüzki oyun müsabakası bu gece bir rakı içme müsabakası haline gelmişti. Koca şişeler boşalınca düğün sahibi Hüseyin, etrafında dolaşan akrabasından bir çocuğu çağırıp kulağına bir şeyler söylüyor, birkaç dakika sonra yeni şişeler gelip açılıyordu. Hüseyin'in hali yorgun ve benzi sarıydı. Fakat sırıtmaya çalışıyor ve misafirlere karşı bir kusur işlemekten korkan gözleri sanki herkesten bir işaret, bir emir bekliyordu.

Köy odasındaki toplantı gece yarılarına kadar sürdü. Kadınlar ortalığı birbirine katarak oynadılar, göğüslerini bağırlarını açtılar. Avazları çıktığı kadar kahkahalar atarak rakı dağıttılar. Yakup Ağa dayandığı yerde horul horul uyumaya başladı. Şehirli efendiler sarhoş olup kustular, sonra Hüseyin'le akrabası olan çocuğun kollarına asılıp sallana sallana ve geğire geğire misafir edildikleri eve gittiler. Karakol komutanı birkaç köylüyü laf olsun diye payladı ve kime olduğu pek anlaşılmayan küfürler savurdu. Delikanlılardan bir kısmı olduğu yere yuvarlanıp sızmış, bir kısmı dağılmıştı. Fakat hâlâ dimdik duranlar ve içenler vardı.

Bir aralık duvarlarda karşılıklı yanan lambaların karardığı görüldü. Hüseyin bu sefer de gaza adam saldı, fakat giden eli boş geldi. Bütün köyü altüst etmiş, gaz bulamamıştı.

Yavaş yavaş dağıldılar. Hüseyin, ayakta duramayacak kadar sarhoş olan karıları eliyle götürüp emniyetli bir yere yatırdı.

Ertesi gün erkenden arabalar koşuldu, birkaç delikanlı atlarını eyerleyip köyün sokaklarında koşturdu ve etrafa çamur saçtı. Bu mevsimde tarla işi olmadığı için, gelin getirmeye gidenler epey kalabalıktı. Tek ve çift atlı on beş kadar arabayla, on on iki atlı, köyün alt başındaki çeşmenin yanında toplandılar. Kadınlar evvela çocuklarını, sonra kendilerini yerleştirmeye uğraşıyorlar, bir türlü de yerleşemiyorlardı. Şehirli efendiler ise bindikleri arabaya çizmeleriyle bağdaş kurmaya çalışıp duruyorlardı.

Genç davulcu eyersiz bir doru ata, babası da kara bir eşeğe binmişti. Halkı çabuk harekete getirmek ister gibi boyuna çalıyorlardı. Köyün bütün çocukları arabaların toplandığı yere birikmişti. Bir kısmı beraber gidemediği için ağlıyor, bir kısmı çeşmenin ayağından meydana gelen geniş çamur deryasında şu yana, bu yana koşuyor, köyün bütün ormanını teşkil eden oradaki üç dört yapraksız söğütten atlılara değnek koparıyordu. Gelini bindirmek için şehirden bir fayton getirmişlerdi; buna, güveyin ablası iki çocuğuyla binmiş, hancı Yakup Ağa'nın karısını da yanına almıştı. Nihayet Yeni Dünya ile Deli Emine de göründü. Hüseyin onları, daha sabahtan kafayı çekmeye başlayan delikanlıların bulunduğu bir arabaya yerleştirdi. Emine tekrar seyahat kıyafetine girmiş, ayağına yün çoraplarla mest lastikleri, sırtına pazen entarisi ile hırkasını ve mantosunu giymişti. Yeni Dünya ise incecik entarisinin üstüne geçirdiği hazır yün hırkanın içinde titrer gibiydi. İkisinin de yüzlerini yıkamadan geldikleri, birbirine karışmış boyalarından anlaşılıyordu. Yeni Dünya'nın dünkü canlılığından eser kalmamışa benziyordu, çabuk çabuk nefes alıyor, eliyle ağzını kapatarak sık sık öksürüyordu. Gelinin köyüne kaç saatte gidileceğini sordu, “Dokuz saatte” cevabını alınca:

“Amanın, ben o kadar yola dayanamam ki!” diye söylenecek oldu, fakat bu itirazı duyan, yahut aldırış eden bulunmadı.

Hava kapalı ve serindi. Kafile nihayet yola düzülünce hafiften bir yağmur da başladı. Bazı yerlerde sadece bir araba izinden ibaret olan yollar bozuk, taşlık ve yer yer çamurluydu. Ara sıra arabanın biri çamura saplanınca ötekiler de durup elbirliğiyle kurtarıyorlar, fakat biraz sonra koşum kayışı kopan, yahut atları huysuzluk eden bir araba yüzünden tekrar bir müddet beklemeye mecbur oluyorlardı. Delikanlıların bindiği küçücük sıska atlar da, köyde birkaç adım koştuktan sonra bütün cevherlerini tüketmişe benziyorlar ve mazlum eşekler gibi başlarını önlerine sarkıtıp ağır ağır yol alıyorlardı. Arabaları idare edenler her arızada sunturlu küfürler savuruyorlar, atları kamçılayıp büsbütün huysuzlaştırıyorlar, karılarını ve çocuklarını tersliyorlardı. Yalnız erkeklerin bindiği birkaç arabada rakı şişeleri açılmıştı. Deli Emine elindeki yarım kiloluk bir şişeyi bir sağına, bir soluna, bir karşısına uzatıyor, sonra da kendi dikiyordu. Yeni Dünya birkaç saat yolculuktan soma fenalaştığını söyledi, arabanın kenarından eğilerek kustu, bir köşeye sıkışıp yattı. Fakat boyuna vızıldanıyor ve dünkü mağlubiyetin acısını iğneli sözlerle çıkarmak isteyen Deli Emine'ye fırsat veriyordu. Emine:

“Madem yapamayacaktın, bu zanaata girmeseydin!” Yahut:

“Bizim zanaata giren insan iki kadeh rakı içip iki oyna- yıverince böyle yıkılmaz!” diye ona merhametle bakıyor, sonra bir kolunu yanındaki on beş on altı yaşlarındaki delikanlının boynuna dolayıp, öteki eliyle şişeyi çocuğun ağzına dayıyordu.

Bütün bu gürültü patırtı ile hiçbir alakaları yokmuş gibi yüzlerinde sarsılmaz bir sükün ile yollarına giden iki kişi, baba ile oğul davulcuydu. Arabalardan kendilerine uzatılan şişeleri alıp birer yudum içiyorlar, ara sıra bir köye yaklaşınca davulları çalmaya başlıyorlardı. Genci çıplak atının üstünde davulu havaya fırlatıp çalarak türlü hünerler yapıyor, fakat ne o, ne babası, bir an bile yüzünün sükün dolu ifadesini değiştirmiyordu.

İki üç saatte bir azıcık mola veren arabalar, sabahtan beri, çıplak ve çakıllı bir sırttan inip çıplak ve çakıllı bir sırta tırmanıyorlar, bomboş, bir tek ağaçsız, kirli ve soğuk tabiatın ortasında, arkalarında çamura çizilmiş bir sürü araba izi ve yer yer hayvan pisliği bırakarak, ilerliyorlardı. Ara sıra bir araba duruyor, içinden bir çocuk, yahut bir kadın inerek bir taşın arkasında kayboluyor, sonra atlar kafileye yetişmek için bir müddet dörtnala kalkıyor, araba iri taşlara çarparak sağa sola savruluyor, içindekiler bağrışıyordu. Arabacıları da sarhoş olan bazı arabalar birden hızlanıp devrilecek gibi yana yatıyor, öteki arabacılar, kendi hayvanları da ürkecek diye kızıp küfür savuruyor, Yeni Dünya, benzi ölü gibi sararmış, bütün vücudu titreyerek belki dördüncü defa kusuyor, Deli Emine hâlâ yanındaki oğlanın boynuna sarılıyor, şehirli efendilerin ikisi de arabada boylu boyuna uzanmış uyuyordu.

Ancak akşam karanlığı çökmeye başladığı sırada gelinin köyüne yaklaştılar. Arabalar durdu, herkes inip üstünü başını düzeltti. Atlılar bir araya toplandı. Davulcular alabildiğine çalmaya başladılar. İleride, köyün kenarında, “hak almaya” gelen erkek tarafını karşılamak için kız köyünün delikanlıları toplanmıştı. Onların arasında da atlılar vardı. Bunlar, gelenleri geri çevirmek ister gibi bağrışarak bu yana at sürdüler, iki taraf karşılaştı. Sonra erkek tarafının delikanlıları seymen düzdüler. Gelinin köyüne oynaya oynaya girmek lazımdı. Deli Emine tekrar soyunmuş, yüksek ökçeli iskarpinlerini giymiş, yere atlamıştı. Hâlâ arabada bitkin bir halde yatan Yeni Dünya'ya:

“Kalksana kız! Madem bu zanaata girdin, oynayacaksın!” deyip duruyordu. Yeni Dünya büyük bir gayret sarf ederek kendini toplamaya çalıştı. Ayakta durmakta zorluk çektiği görülüyordu. Kısa, yeşil ve incecik yün hırkası, gitgide artan yağmurda ıslanmış, sahibine sıska bir kedi hali vermişti. Eliyle ağzını kapayıp, “Ohhü, öhhü!” diyerek seymenlerin önüne geçti, katar ağır ağır ilerlemeye başladı. Davullar alabildiğine çalıyor, Deli Emine, naralar atıp yıkılarak oynayan seymenlerin önünde sıçrıyor, halkalar çiziyor ve ellerini güç hal ile kaldırıp kaşıkları çalmaya çalışan, iki adımda bir boğulacakmış gibi öksüren Yeni Dünya'ya:

“Hadisene!.. Bu halin vardı da ne girdin bu zanaata diye laf yetiştirmekten geri kalmıyordu.

Yeni Dünya, köyün kenarına kadar olan birkaç yüz adımlık yeri, yuvarlanmadan sonuna vardırabilmek için bütün gayretini sarf ediyordu. İçinde hayat namına ne kalmışsa hepsini kamçılayıp mesleğinin haysiyetini kurtarmak, gelinin köyüne:

“Oğlan tarafı da amma kan bulmuş ha!” dedirmemek lazımdı. Bu “zanaata” girmiş birisi için bundan daha büyük ayıp olamazdı.

Fakat öksürükler bırakmıyordu. Tam kendini davula uydurup döneceği, yahut kaşıkları hünerle şıkırdatacağı sırada boğazına bir gıcık gelip dayanıyor, onu boğacak gibi oluyordu.

Buna rağmen, kız tarafının pek gözüne batmadan, çamurlara yuvarlanıp kalmadan köyün kenarına kadar oynaya oynaya geldi. Orada düğün sahibi Hüseyin'e giderek:

“Aman Hüseyin Ağa... Öldüm ben... Beni bir yere götür yatır!” dedi.

Gece yeniden düğün başladı. Delikanlılar yine içiyorlar ve köyün kenarında sinsin oynuyorlardı. Deli Emine, erkekleri bırakıp gelin evine, gelin evini bırakıp erkeklerin yanına koşuyor; yolda kimsenin gözüne çarpmadığı halde burada sanki birdenbire meydana çıkıveren ihtiyar âşık yine kapının yakınında oturup sazını çalıyor, şehirli efendiler misafiri oldukları evin sahibinden köyün sosyal ve ekonomik vaziyetini öğreniyor, Yakup Ağa biraz rakı içtikten sonra köşesinde horul horul uyuyor, civar karakollardan düğüne gelen iki candarma bedava rakıyı bardak bardak dikiyor, davulcu baba oğul, yüzlerindeki sarsılmaz sükün ve ciddiliği hiç kaybetmeden ve yorulmak nedir bilmeden çalıyor ve bu sırada Yeni Dünya, kendisini bıraktıkları, ihtiyar bir kadının karanlık ve soğuk odacığında, bir kilimin üstünde, çarşafsız, parça parça bir yorganın altında, kâh titriyor, kâh cayır cayır yanıyordu. İhtiyar kadının pişirdiği çorbadan ve bulgur aşından bir yudum alamamıştı. Şimdi kadın onu bırakıp düğün evine tu. Yeni Dünya ara sıra inliyor, “Anacığım, anacığım” diye söyleniyor, sonra birdenbire bir öksürük geliyor ve kadın, boğulmamak için, yatakta yüzükoyun dönüp dirseklerinin üstünde biraz doğrularak dakikalarca bekliyordu. Bu sırada dışardan derin derin davulların sesi, sarhoşların narası duyuluyordu. Ara sıra birkaç el tabanca atılıyor ve kendinden geçer gibi olan kadını yerinden sıçratıyordu.

Ev sahibi gece yarısına doğru geldi, bir köşeye büzülüp yattı. Yeni Dünya sabaha kadar inledi, “Anacığım” dedi, bir yandan bir yana döndü, cayır cayır yandı, tir tir titredi.

Ertesi sabah, köyün ıslak damlarını ve taze ekilmiş tarlaları buğulandıran bir güneş altında, arabalar yeniden koşuldu, atlar yeniden eyerlendi, şehirden getirilen fayton, gelin evinin önüne çekildi. Yüzünü örten kalın duvağın altında boyuna gözlerini silen kısa boylu bir kızcağız, iki tarafa tutulan çarşafların arasından hızla geçerek faytona, Yakup Ağa'nın şişman karısı ile görümcesinin arasına oturdu. Gelin arabasının, başlarına çevreler bağlanmış atları davuldan ürkerek tepindi. Bir sürü çocuk, yalınayak, birçoğunun elinde birer kara ekmek, gelini görmek için arabanın etrafına yığıldılar. Şehirli efendiler kendilerine rahat bir araba ve altlarına yumuşak minderler seçtiler, Deli Emine dünkü delikanlıları bulup ortalarına oturdu; düğün sahibi Hüseyin, dünkünden daha yorgun ve üzgün, şuraya buraya koştu. Nihayet arabalar ve atlılar yola düzüldüler. Kafile köyün dışına çıkmış, bir hayli de ilerlemişti ki, bir çocuk koşa koşa arkalarından yetişti. Yeni Dünya'yı bıraktıkları evin sahibi olan ihtiyar kadın da daha arkadan, bağıra bağıra geliyordu. Sondaki birkaç araba durdu. Yeni Dünya'nın bu köyde unutulup yola çıkıldığı kimsenin aklına gelmemişti. Çocuk ellerini savura savura bir şey söylüyor, fakat ne dediği anlaşılmıyordu. Biraz nefes aldıktan sonra:

“Hani o avrat... Ninemin evinde koyup gittiğiniz avrat... İşte o avrat...” diye çabuk çabuk konuşmaya başladı, ama bir türlü sonunu getiremedi. Bu sırada kocakarı yaklaşmıştı. O da ellerini savuruyor, dişsiz ağzıyla geveleye geveleye bir şeyler söylüyordu.

Hüseyin yanına sokuldu. O zaman kocakarı durup bağırmaya başladı:

“Bakın şunlara... Allahtan korkmazlar. Hasta karıyı başıma sardıkları yetmedi de, şimdi ölüsünü üstüme yıkıp gidiyorlar. Getirdiğiniz gibi alın götürünl..”

Hüseyin şaşırdı:

“Öldü mü ki?”

“Öldü dedim ya... Sabaha kadar ah dedi, of dedi, beni uyutmadı. Ortalık ağarırken içim geçivermiş; deminden uyandım baktım sesi çıkmaz, yorganı çektiydim, amanın ne göreyim: Ağzından kan boşanmış da yatağı yastığı belemiş! Çenesi düşüvermiş de gözleri belerivermiş...”

Cenazenin başına kalması ihtimalini tekrar hatırlamış gibi telaşla bağırmaya başladı:

“Sizin köyün hıyanet olduğunu kim bilmez ki!.. Dört gelin verdik de birini sağ komadınız... Alın karıyı, geldiği yere götürün. Benim gibi kocakarı o cenazeyi nasıl kaldırır?”

Hüseyin daha fazla dinlemedi. İhtiyara arkasını dönüp orada bekleyen arabalara doğru yürüdü. Herkes yerine yerleştiği, önden giden arabalar da epey uzaklaştığı için, ölüyü koyacak yer bulmak bir hayli zor oldu. Hüseyin, içinde onla on beş yaş arasında yedi çocuk bulunan bir arabayı güç halle geri çevirdi. Yeni Dünya'yı, gelin evinden getirtilen eski bir kilime sarıp, arabanın bir kenarına uzattılar. Arabacı atları sürdü, öndekilere yetişti. Kafile tekrar yoluna koyuldu.

En önde, başları çevreli atlarıyla gelin faytonu, en arkada da Yeni Dünya'yı taşıyan araba gidiyordu. Bir sürü çocuğun arasında, birkaç avuç kuru otun üstünde uzanan ölünün, sarsıntıyla kilimden dışarı fırlayan başı, tekerlekler taşlara çarptıkça arabanın yan tahtalarına vuruyor, saçları kuru otlara ve samanlara karışıyordu.$kitap$, 2434) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 10, $kitap$İki Kadın$kitap$, $kitap$Kerim Ağa iki günden beri yataktan çıkamıyordu. Zaten on beş günden beri ayakta duracak hali yoktu, ama tez canlı olduğu için evde oturamıyor, ya kahveye kadar gidip peykenin üstünde bağdaş kurarak sallanıp inliyor, yahut da eşeğe binip bağa kadar uzanıyor, henüz koruk halinde bulunan salkımların arasından çürük taneleri, vişne ağaçlarından sararmış yapraklarla kurumuş dalları ayıklıyor, akşamüzeri de, daha yorulmuş, hastalığı daha artmış olarak geriye dönüyordu. Yolda ateş bastığı için gözleri kararıyor, eşeğin üstünde daha yuvarlanır gibi oluyor ve hayvanın boynuna sarılıp zor tutunuyordu. Bu sefer bu ishal yakasını bir türlü bırakmamıştı. İlk günler sürgünü keser diye hemen koruk ezip içmiş, faydası olmayınca, bu pahalı zamanda yarım fincan kurukahveyi koruk suyuyla kararak yemiş, yine bu netameli dertten kurtulamamıştı. Senelerden beri tesirini tecrübe ettiği ilaçların hiçbiri kâr etmiyordu. Buruktur, bağırsakları sıkar diye avuç avuç vişne, beş altı tane ham ekşi elma yedi, ama her tedbir hastalığını daha çok artırdı. Nihayet iki gün evvel, “karnımın suyunu alır!” diye istemeye istemeye midesine indirdiği leblebilerden sonra aşağısı büsbütün tutmaz oldu. Kahvede altına kaçırıp eve gelince karıları kendisini zorla yatırdılar.

Pencerelerinin tahta kanatları sımsıkı kapalı olduğu için, yalnız kapıdan ışık alan odanın ortasında, incecik bir döşekte arkaüstü uzanmış, gözlerini tavandaki direklerle bunların arasından görünen hasıra dikmiş, kâh dalıp kâh kendine gelerek bekliyordu. Pek zayıfladığı için, yufka yatakta kemikleri ağrımaya başlamıştı. Odanın bir köşesinde yığılı duran yün şiltelere hasretle bakıyor, bunlarda ne kadar rahat yatılacağını düşünüyordu. Karılarının bütün ısrarına rağmen, kirletirim diye onları serdirmemişti. Şimdi kendisini böyle zar gibi yatakta hapseden pis hastalığa sövüp sayıyordu. Kırk beş seneden ber” beraber yaşadığı ilk karısı Hacer:

“İki döşek serelim, Kerim Ağa... İhtiyar halinde rahat et... Yün döşekleri kabire beraber mi götüreceksin?” dediği zaman neden razı olmadığına kızar gibi oldu. Fakat bu zamanda böyle bir yatağın otuz kırk liradan aşağı olmadığını düşününce yine kendine hak verdi.

Hacer kadın bugün yaprak yolmaya bağa gitmiş, genç karısı Esma da üç yaşındaki çocuğunu alıp yunağa çamaşır götürmüştü. Kerim Ağa evde yapayalnızdı. Fakat çocuk değildi ya, Esma'nın sözüne uyup komşu dul Makbuleyi başında bekletmeye razı olsa gönlü hiç rahat etmeyecekti. Ara sıra içi geçiverince karı evi dolaşıp bir şey aşırır, kimsenin haberi olmazdı, bunu yapmasa bile, beklemek için istediği haftada yarım şinik ekin verilir şey değildi.

Kerim Ağa, bir aralık “Acaba vadem geldi mi ki?” diye düşündü. İnsan bunu bilse işini ona göre yoluna kor, tedarikini görür, parasının yerini haber verir, gönül rahatıyla ölürdü.

Birdenbire karnına bir sancı girdi. Dışarı çıkmak için kalkmak istedi, fakat hiç dermanı kalmamıştı, kemikli elleriyle iki yanına tutunarak, ancak oturacak kadar doğrulabildi, yüzü acıdan gerildi, acele acele soluyarak tekrar arkaüstü yıkıldı ve daldı.

Sokak kapısına hızlı hızlı vurulduğu sırada, tekrar uyandı. Aşağıdan sesler geliyordu.

“Kim var orada?” diye homurdandı.

Sesi pek hafif çıktığı halde, karısı Esma cevap verdi:

“Kahveci Rıza Çavuş'un kızı gelmiş, bir sepet vişne istiyor!” Kerim Ağa yerinde doğrulmaya çalışarak, kısık sesiyle: “Yirmi kuruştan ver!” dedi.

Aşağıda tekrar konuşmalar oldu, Esma bağırdı:

“On beş kuruş getirmiş!”

“Olmaz, yirmi kuruş!”

Sonra hızlı hızlı soluyarak:

“Sepeti getir bakayım!” dedi.

Esma, Rıza Çavuş'un kızının getirdiği sepeti alarak yukarı çıktı. Kerim Ağa sepetin ağzından biraz aşağıdaki bir yeri gösterdi:

“Buraya kadar doldur da ver” dedi.

Kapı kapanıp kız gittikten sonra Esma'nın getirdiği on beş kuruşu yastığın altındaki keseye koydu.

Hacer kadın da gelmiş, aşağıya eşeği bağlıyordu.

Kapalı kanatlı pencerelerin arkasındaki sokaktan ineklerin geçtiği ve çocukların bağrıştığı duyuluyordu.

Hacer kadın bağdan getirdiği yaprakları yukarı çıkardı, kocasına gösterdi. Kerim Ağa, gözleriyle bir tarttıktan sonra:

“Yarın kasabaya pazara götür. İki bangonottan aşağıya verme!” dedi.

Sonra Esma'ya döndü:

“Aman, pek yandım... Bana ekşi pekmezden bir şerbet yap da gel.”

Esma aşağıya indi, biraz sonra tekrar yukarı çıkarak:

“Testide ekşi pekmez kalmamış, anahtarı ver de dolaptan alayım!” dedi.

“Ne de çabuk bitirdiniz? Su yerine mi içersiniz ne? Tatlı pekmezden yap!”

“Tatlı pekmez de kalmamış. Anahtarı versene!”

“Eliniz kurusun, istemem!”

Kadınlar, Kerim Ağa'nın altını temizledikten sonra aşağı indiler. Karanlıkta oturup birer parça bazlama ile üç gün evvelden kalmış birazcık yoğurdu yediler. Esma'nın oğlu küçük Necati doymadım deyince, yukardakinden habersiz, çocuğun önüne bir avuç vişne koydular.

Kerim Ağa'nın yanına çıktıkları zaman, ihtiyarın tekrar kendini kaybettiğini, yatakta sıçrayıp inlediğini gördüler. Esma korktu. Hacer:

“Ne korkuyorsun?” dedi. “Altı senedir koynuna girersin! Tut da altını temizleyelim!”

Hastayı bir sağına, bir soluna devirip temizlediler. Her tarafı ateş gibi yanıyordu. Kalça kemikleri sipsivri dışarı fırlamıştı.

Esma:

“Ölür mü ki?” dedi.

Hacer kuru elleriyle hastanın yorganını örterek cevap verdi:

“Helbet ölecek... Kaç yaşında ki!”

“Yetmiş var mı?”

“Var olmalı... Beni almadan ölen karısı iki oğul bırakmıştı, biri seferberlikte kaldı, birisi hapiste... Benim ilkim sağ olsaydı, şimdi kırkında olacaktı.”

Esma bu hesaptan pek bir şey anlamadı, sustu.

Necati minderin üstünde uyumuştu. Oda adamakıllı karardığı için Esma, ocağın üstündeki gaz lambasını yaktı. Hiç ses çıkarmadan bir müddet oturup bekleştiler, sonra lambayı söndürüp birer köşeye kıvrıldılar.

Gece yarısına doğru odanın ortasındaki yatakta bir hırıltı başladı. Evvela Hacer uyandı, sürüne sürüne gidip Esma'yı bularak:

“Kalk kız, kalk... Can teslim ediyor!” dedi.

Fakat Esma, yirmi dört yaşın derin uykusundan kolay kolay uyanamıyordu. Hacer sesini yükselterek:

“Kalksana kız!.. Kalk da çırayı yak... Kerim Ağa kötüledi olmalı!” diye bağırdı.

Esma'dan evvel küçük Necati uyanarak ağlamaya başladı. Hastanın hırıltısı devam ediyordu.

Genç kadın:

“Ne var ki?.. Çocuğa bir şey mi oldu?” diye doğruldu. “Çocuğa değil kız... Koca adama bir şeyler oluyor!”

Esma gerine gerine kalktı; lambayı almak için ocağa doğru yürüdü; ayağı hastanın yatağına takılarak sendeledi ve korku ile bağırdı.

Kibriti bulmak için eliyle aranırken odanın sessizliğinden ürktü: Necati tekrar uyumuş, hastanın da hırıltısı kesilmişti.

“Öldü mü ki ne, Hacer kadın?”

“Ne bileyim kız? Sen ışığı yak!”

Esma elleri titreye titreye kibriti buldu; lambanın soluk kırmızı ışığı aşağıdan doğru vurarak genç kadının çenesini, uyku sersemi gözlerini aydınlattı; başının gölgesini, pek fazla büyüterek, tavandaki direklere ve hasırlara dağıttı; odadaki her şeyi, bu arada yatağında oturup gözlerini ovuşturan Hacer kadının bir tutamlık dağınık, ak saçlarını turuncuya boyadı. Necati çamurlu ayaklarını gerip uzatmış, yarı açık ağzıyla nefes alarak uyuyordu.

Ortadaki yatakta Kerim Ağa hiç kımıldamadan yatıyordu. Yüzü o kadar beyazdı ki, gaz lambasının ışığı bile bu beyazlığı örtemiyordu. Hele aralık duran gözlerinin akı, loş odada, birer sedef düğme gibi donuk donuk parlıyordu. Seyrek sakallı çenesi biraz sola ve göğsüne doğru düşmüş, deliklerinden ağarmış kıllar fırlayan burnunun ucu sivrilivermişti.

Esma korkudan bir feryat kopardı; oda kapısına doğru koştu. Fakat Hacer kadın hemen yerinden fırlayıp onu eteğinden tuttu:

“Sus kız! Ne bağırıyon? Ölmüş işte! Gel çenesini bağlayalım.”

“Bilmem ki Hacer ablacığıml..”

“Hadi, sağken üstüme kuma gelip koynuna girmesini bildin de şimdi ölüsüne dokunmaktan mı korkuyon!”

Genç kadın sebebini anlayamadığı büyük bir korkuya düşerek ortağına yalvardı:

“Ben isteye isteye sana kuma gelmedim ki Hacer ablacığım, babam zorla verdi...”

Biraz durup cevap bekledi. İhtiyar kadının hiç aldırış etmeden ölüyle uğraştığını görünce:

“Komşulara haber vereliml” dedi.

“Komşular ne yapacaklarl.. Gece vakti el alemi uyandırınca Kerim Ağa'nın canı geri gelecek değil al”

Kocasının yanına çömelip çenesini bağladı, ölünün kıvrılıp karnına doğru çekilen zayıf bacakları bir türlü dümdüz uzanmıyordu; Hacer kadın iki eliyle diz kapaklarına basıyor, fakat ellerini çeker çekmez dizler tekrar yukarı fırlıyordu.

Esma, Hacer kadının karşısında yere çömelmiş, iri gözlerle bir ona, bir kocasına bakıyordu. Yirmi dört yaşında olduğu halde, bugüne kadar hiç böyle yakından ölü görmemişti.

Hacer kadın, Kerim Ağa'nın belini yokladı, bir şey aradı,

“Burdaymış!” diye mırıldandı.

“Ne aradın?”

Cevap vermedi. Ölünün donunun uçkurunu elinde tutuyor, bunun ucundaki bir düğümü dişleriyle çözmeye uğraşıyordu. Biraz sonra uçkuru Esma'ya uzatarak:

“Sen sök, benim dişim kalmamış” dedi.

Esma düğümü çözünce, yatağın kenarına birbirine bağlı iki anahtar düştü. İhtiyar kadın bunları yerden alarak doğruldu, kapıya doğru yürüdü, sonra arkasına döndü:

“Hadi gel, kız!” dedi. “Sandığını açıp bakalım, nesi var? Yarın hapisteki oğlunun karısı gelirse bize bir şeycikler komaz.”

Esma birdenbire canlandı:

“Nasıl komazmış?” ve eliyle minderdeki Necati'yi gösterdi: “Bu çocuk onun değil mi?.. Onun hakkını kimsecikler alamaz.”

Hacer kadın merhametle güldü:

“Senin de dünyadan haberin yok ya” dedi. “Sen benim üstüme kuma geldin... Hükümet nikâhı olmadın... Necati'nin mirasını kimse tanımaz.”

Esma inanmadı:

“Çocuk kimin çocuğu? Dünya âlem biliyor... Piç değil a!”

Fakat onun da içine bir şüphe girmişti. Hacer kadının arkasından yürüdü. Alt kattaki sandığı açtılar. İçinden birkaç gömlek, bir çuha yelek, birkaç yün çorap, bir gümüş tabaka, bir çakmaklı tabanca, bir bağ bıçağı çıktı. Eşyayı iki üç kere karıştırdıkları halde para bulamadılar.

Hacer kadın:

“Gömmüş olacak!” dedi.

“Ya!.. Gömmüş olacak!”

“Nereye gömdü ki?”

“Kim bilsin?”

“Kız sana bir şeyler dimedi mi?”

“Ne gezer? Hiçbir şeyler dimedi!”

“Yazık... Gençliğin de var... Ne diye bir gece gömünün yerini söyletemedin?”

Esma kızarıp önüne baktı. Hacer kadın:

“Yukarı gidip urubalarını arayalım!..” dedi.

Kerim Ağa'nın elbiselerinden iki mendil, bir gümüş köstekli bafun saat, on yedi lira kadar da para çıktı.

Hacer kadın, aradığını bulamadığına kızmışa benziyordu:

“Kırk sene kahrını çektim... Üstüme kuma getirdi, ağzımı açmadım da, giderken paralarının yerini diyivermeden gitti... Boyu devrilesil..”

“Devrildi ya, Hacer abla

“Mezarında rahat yatamıyası... Gayrı ölesiye kadar gene böyle tarlada bağda çalışacağız hal.. Gel kız şu parayı üleşelimi”

On yedi lirayı bir sana bir bana Esma ile paylaştı, fakat karşısındakine sekiz verip kendisi dokuz aldı. Ayrıca gümüş köstekli saati de çıkısına koydu.

Ondan sonra tekrar ortalığı araştırmaya başladılar. Minderlerin altına, tavandaki direklerin arasına baktılar, bir şey bulamadılar.

Esma ter ve toz içinde, aramaktan vazgeçerek:

“Hacer abla... Parası yok muydu ola?” dedi.

“Ölüsünü çakallar yiyesi, olmaz olur mu? Vardığımdan beri ırgat gibi çalıştım, kendi de çalıştı, altı yıldır sen de çalıştın, ortada ne var ki?.. Her yıl en aşağı yedi sekiz yüz bangonot ekin satıp alırdı, vişnesi, üzümü de başka.”

Fakat artık o da aramaktan yorulmuştu. Ölünün uçkurundan çıkan anahtarların büyüğünü eline aldı, biraz düşündü:

“Hadi, aşağı gidelim de kilitli odayı açalım, aş pişirelim, bazlama yapalım...” dedi. Sonra, daha çok kendi kendine söyler gibi devam etti:

“Rahat yatamıyası... Kırk yıl evinde oturdum, koca öküz gibi çalıştım, bir gün doyunca yemek yemedim... Gene de sesimi çıkarmadım... Nasıl olsa bir gün ölür de, her şeyler bana kalır dedim... Allahtan korkmadan paralarını yanına alıp gitti.”

Tekrar Esma'ya döndü:

“Ne yüzüme bakıyon kız? Gençliğin var diye mi güveniyon? Kucağında piçinle seni kim alır? .. İl orağına gidince aklını başına devşirirsin!.. Hadi, durma... Gidelim de ne varsa çıkaralım, doyasıya bir yemek yiyelim...”

Kiler işini gören odayı açtılar, un, yağ, tarhana, pekmez, daha ellerine ne geldiyse dışarı taşıdılar, ocağı yaktılar; çıtırdayarak yukarıya doğru uzanan alevlerin ışığında birbiri arkasına, hiç durmadan, hamur yoğurdular, yufka açtılar, çorba kaynattılar, pekmez şerbeti yaptılar, bazlamalarına bulama sürdüler; yemekten tıkanır gibi olunca bir müddet durup konuştular. Kerim Ağaya ilendiler, sonra tekrar bir şeyler pişirip, hazırlayıp yemeye başladılar.

Ortalık ağardığı zaman ikisi de yerlerinden kımıldayamayacak hale gelmişlerdi; fakat kapının önünden ilk geçen sığırların gürültüsü, daha fazla beklenemeyeceğini, felaketlerini köylüye haber vermenin tam zamanı olduğunu onlara hatırlattı.

Yukarı çıktılar, Hacer kadın başına bir çaput örttü, Esma horul horul uyuyan Necatisini kucakladı. Ortada yatan ölüye bir göz bile atmadan aşağıya inip kapının önüne fırladılar. Bütün yakın evleri, hatta sokakları kaplayan yanık bir sesle bağırıp ağlaşmaya başladılar. Hacer kadın:

“Amanın komşular!.. Gitti... Dünyasına doymadan gitti!..” diye ağlarken, Esma da uykudan birdenbire uyandırıldığı ve ne olduğunu anlayamadığı için avaz avaz bağıran çocuğunu kucağında sallıyor:

“Vay benim üç yaşında yetim kalan Necatim!..” diye köyün havasını çınlatıyordu.$kitap$, 1141) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 11, $kitap$Sulfata$kitap$, $kitap$Bulunduğum kasabanın hemen arkasındaki ormanlık bir dağa çıktım. Önce fundalıklar, sonra çamlar arasında, uzun uzun, hedefsiz ve maksatsız dolaştım. Dağın en yüksek yerinde saatlerce kalıp, güzel işlenmiş, çiçekli bir bahçe gibi önümde uzanan ovaya; dağın eteğinde, siyah kiremitli damları, beyaz minareleri, kırmızı tuğladan uzun fabrika bacalarıyla kabartma gibi duran kasabaya; gümüşi yapraklı kavak ağaçları arasında kaybolan köylere ve güneşin altında mor bir sise gömülen karşı dağlara baktım.

Bir türlü buradan ayrılmak istemiyordum. Fakat sabahtan beri gezip dolaştığım yerlerde su bulamamış, adamakıllı yanmaya başlamıştım. Dudaklarım kuruyup çatlıyor, dilim yapışkan bir hal alıyordu. Dağın yollarını bilmeden rastgele yürüdüğüm için, belki buz gibi bir pınarın beş on adım yanından geçiyor, fark etmiyordum. Mümkün olduğu kadar çabuk ovaya varıp kana kana su içmek arzusuyla, daha kısa olduğunu göz kararıyla kestirdiğim bir taraftan, acele acele inmeye koyuldum. Fakat ben hızlandıkça ayağımın altındaki sararmış çam pürleri kayıyor; eğreti duran toprak parçaları, taşlar, kozalaklar yuvarlanıyor, düşmemek için çabalanırken susuzluğum büsbütün artıyordu.

Bir aralık yolu da kaybettim; iki yamacın arasındaki bir boğazda, fundalıklar arasında sıkışıp kaldım.

Yabani zeytinler, ardıçlar, mazılar ve daha birçok dikenli dikensiz çalılar arasından kendime zorla bir yol açmaya çalıştım. Pek güç ilerleyebiliyor ve çok yoruluyordum. Elbisem her adımda bir yere takılıyor, şapkam düşüyor, gerilip gerilip kurtulan bir dal suratıma çarpıyor ve gözlüğümü alıp gidiyordu. Çalılar boyumu aştıkları için ne tarafa gittiğimi bilmeden ilerliyordum. Yaprakların arasından baktıkça iki yanımda dimdik iki sırt, önümde ve arkamda fundalıklar görüyor, bu geceyi burada susuz nasıl geçireceğimi düşünmeye başlıyordum.

Bir hayli daha çabalayıp bir parça daha ilerleyince, üç dört yüz adım ilerde, kazılmış bir toprak parçasıyla zeytin dikmeleri gördüm. Orada ya bir insan, yahut hiç değilse bir yol bulunacaktı. Aşılanıp tımar edilen ve altı çapalanan bu zeytin fidanları, tabiatın bu dokunulmamış yerlerine bir insan elinin uzandığını gösteriyordu. Körpe dikmeler susuz yetişmeyeceğine göre, yakınlarda içecek bir şey de olmalıydı... Vücudum gerildi, bütün gayretimle o tarafa atıldım. Ayaklarımın altında ve iki yanımda dallar hışırtılar çıkararak kırılıyor, dikenler eteğimden çekiyor, çalılar yüzümü tırmalıyor, fakat hiçbir şey beni yolumdan alıkoyamıyordu. Bir saat kadar sonra zeytin fidanlarının bulunduğu kazılmış yere çıktığım zaman ellerim kanamış, yüzüm sıyrılmış, her tarafım tere gömülmüştü... Yüzümden çıkan duman gözlüğümün camlarını buğulandırdığı için bir şey görmüyor, iri tezekli toprakta tökezleyerek yürüyordum. Dinlenmeden yoluma devam edemeyeceğimi anladım, rastgele bir yere oturup gözlerimi kapadım, biraz dinlendikten sonra gözlerimi açınca etrafıma bakındım. Boğaz burada genişlemiş, açılmıştı. İlerde, ağaçsız bir bayırda, yeni biçilmiş bir tarla ile bunun aşağı tarafında, çukurda, mısır ekili küçük bir bahçe, yanında bir kuyu, biraz ötede kerpiç bir kulübe vardı.

Birdenbire susuzluğumu hatırladım, yerimden fırlayıp koştum. Kuyunun başına gelince dört yanıma bakınarak birinin görünmesini bekledim. Kimsecikler yoktu. Kulübeye doğru yürüyerek:

“Hemşerim... Kimse yok mu?” diye bağırdım. Cevap veren olmadı. Üstüne dallar örtülüp toprak atılmış kerpiç kulübenin kapısı aralıktı. Başımı uzatıp baktım. Bir köşede dürülmüş küçük bir yatak, ocağın kenarında birkaç toprak kap vardı.

Etrafta kimseler görünmüyordu. Tekrar kuyunun başına geldim, bir kova su çektim ve yarısına kadar içtim. Sonra oraları dolaştım. Bahçecikte mısır fidanlarının arasında tek tük bostan kökleri, birer sırığa sarılmış birkaç fasulye vardı.

“Herhalde buranın sahipleri yakın bir yere gitmiş olacaklar!” diye düşündüm. Bahçede ve kulübede uzun zamandan beri bırakılmış bir hal yoktu, fakat bir taraftan da insanın gözü apaçık bir bozulmayla karşılaşıyordu: Mısırların altı günlerden beri sulanmamış, yapraklar sararmaya yüz tutmuştu. Adamakıllı kemale geldiği görülen bostanlar ve fasulyeler toplanmamıştı. Kulübedeki ocak haftalardır yakılmamışa benziyordu.

Kapının toprak eşiğine oturup biraz dinlenmek istedim. Güneş epeyden beri arkadaki bayırın arkasına girmiş, karşıdaki sırtların eteklerinden tepesine doğru yükselmeye başlamıştı. Boğazın benim geldiğim tarafından doğru çam kokulu bir rüzgâr esiyordu. Biraz ilerde, biçilmiş tarlada cırcırböcekleri ötüyor, çekirgeler sıçrıyordu. Boğazın alt ucunda ancak küçük bir parçası görünen ova, yandan vuran güneşin ışıkları altında parlıyor, ağaçlar arasında uzayıp giden yollardan köylerine dönenlerin kaldırdığı toz bulutları dalga dalga yükselip, ovaya sisli bir sabah manzarası veriyordu.

Bu sırada gözlerim, boğazın alt başından, ova tarafından bulunduğum yere doğru ağır ağır gelen bir şeye takıldı. Biraz yaklaşınca, bunun, sırtında ağır bir yük bulunan biri oldugunu fark ettim. Herhalde, bu kuş uçmaz, kervan geçmez yerin sahibi olacaktı. Yerimden kalkarak o tarafa doğru yürüdüm. Ne biçim bir insan olduğunu ve benim burada bulunuşumu nasıl karşılayacağını bilmediğim için, ona yolda rastlamak istemiştim.

Çalılar arasındaki patikada bir müddet gözümden kayboldu. Birkaç yüz adım yürüdükten sonra yavaşladım. Buralarda karşılaşacağımızı kestiriyordum. Fakat uzun zaman yürüdüğüm halde kimseye rastlamadım. Ovaya iyice yaklaşmıştım ki, yolun kenarında bir karaltı gördüm. Akşam iyice çökmüştü. Bir şey seçemiyordum. Daha yaklaştım, o zaman yerde birinin yattığını, başka birinin de onun başı ucunda diz çöküp oturmuş olduğunu gördüm.

“Merhaba hemşerim!” diye seslendim.

Genç, fakat karanlık bir ses, mırıldanır gibi cevap verdi:

“Merhaba!”

Yanına sokulduğum zaman, yerde yatanın bir kadın olduğunu anladım. Yamalı bir pazen şalvardan çıplak ayakları fırlıyordu.

Delikanlıya sordum:

“Hastan mı var?”

“Öyle...”

Bir zaman sustum, sonra ben de yanına çömeldim:

“Şu yukardaki bahçeyle dikmeler senin mi?”

“Benim!”

“Dikmelere iyi bakmışsın maşallah... Bir iki seneye kadar zeytin verir.”

Dudaklarını büktü:

“Beş altı sene ister daha!”

Yüzünün, sesinden daha genç olduğunu görüp şaştım. Hiç de on yedi on sekizden yukarı göstermiyordu.

Kadını işaret ederek:

“Kardeşin mi?” dedim.

Başını salladı:

“Yok... Ailem!”

Gülmeye çalışarak:

“Pek erken evlenmişsin!” dedim.

“Öyle oldu...”

“Hastalığı ne?”

“Sıtma!”

“Sulfata veriyor musun?”

“Bırak efendi, Allahını seversen, sulfata nerde?”

“Sıtma Mücadelesi'ne gitmedin mi?”

“Ordan geliyoruz!”

“Ne dediler?”

“Bir şeysi yok dediler!”

“Deme canım!”

“Öyle dediler!”

Deminden beri her sözüme kısa kısa cevaplar veren ve sanki her cevaptan sonra benim hemen kalkıp yoluma gitmemi bekleyen delikanlı birdenbire içini dökmek isteğini duymuş gibi, yüzüme baktı. Yanı başında, toprağın üstünde, yan üstü yatıp yaman bir nöbetle tir tir titreyen kadını gösterdi:

“Şunun haline bak, efendil..” dedi. “Allah'tan korkmadan bir şeysi yok deyip savdılar!”

Olduğum yerde doğrulup hastaya bir göz attım, ona bir kadın demek de tuhaftı, hummanın tesiriyle büzülen vücudu minimini görünüyordu. Alacakaranlıkta terden parlayan yüzü de daha pek çocuktu.

Delikanlıya döndüm:

“Sen meramını anlatamamışsın herhalde, oğlum!” dedim.

“Meram anlamayana nasıl anlatırsın, beyiml” diye yüzüme baktı. Sonra gözlerini önüne çevirerek devam etti:

“Bak başından anlatayım... Hilafım varsa, yerimden sağ kalkmayayım... Aliye sıtmayı bizim köyde almış. Ben askerdeydim, gelince öğrendim...”

Sözünü kestim:

“Kaç yaşındasın?”

“İki sene evvel askerden döndüml”

“Ne zamandan beri evlisin?”

“Kuram çıkmadan üç ay evvel Aliye bana kaçtıydı. Yaşı küçük diye kasabada nikâh etmediler. Babası da laf dinlemez bir koca Yörüktü. Kızını ovalıya vermek istemedi. Allah razı olsun, bizim köyün imamı duamızı okuyuverdi de bizi birleştirdi. Gelgelelim ben askerdeyken, bizim peder, kızcağıza etmediği hakaret komamış... “Kocan askerde, ben sana bakamam, git kendi baban baksın, Kızılbaş dölü!” demiş; kız ortada kalıvermiş, komşuların yanında çalışmış, orağa, çifte gitmiş... Şükür Allah'a çocuğu yoktu... Ben tezkereyi alıp gelince babamla zorlu kavga ettim. “Malın da, tarlan da senin olsun... Neyin varsa, kızlarınla eloğlu damatların alsın. Ben gayrı senin ocağını tüttürmem!? dedim, rahmetli anamdan kalan bir tek tarlayı sattım. “Gel kız Aliye, kısmetimizi dağda taşta arayalım!” dedim, aldım karıyı buraya geldim. Tarlanın parası bizi bir sene idare etti. Burada çalıları söktüm, ikimiz yüklendik, kasabada sattık; kalan odunlarla kömür yaktık, daha çok para etti. Açılan yerlere ekin ektik, ekmeğimiz çıktı. Dört el bir olunca ne olmaz ki... Çalıları kökledik, deli zeytinlere aşı vurduk, kuyu açıp dikmelerimizi suladık. Kerpiç kesip bir odacık kurduk. Kimseye de muhtaçlık etmedik. O yandan geliyorsun, görmüşsündür: Bahçe yapıp yeşillik bile ektik. Geçen yıl kasabada devlet nikâhı kıydırdık, bu yıl da iki keçi ile beş on yumurtlar tavuk alacaktık. Ama Aliye'nin sıtması tepti. Dedim ya, ben askerdeyken bizim köyde almış. Onlar obalıdır. Dağlık yerde sıtma olmaz, ama bizim köy sulak yer... Bu meret de öyle yerlerden hoşlanırmış... 'Tam orak zamanıydı. Yağmur bastırır filan demedim, hemen alıp kasabaya indirdim. Sıtma Mücadelesi'ne götürdüm. Ne de olsa askerlik ettik, bu yolları biliriz. Doktor, tüyü bozuk bir oğlandı. Kaytan bıyık bırakmış, kocaman bir gözlük takmıştı, yüzümüze bile bakmadı, ak gömlekli bir hademeye: “Al şunun kanını!” dedi, bizi de “İki gün sonra gelin! diye savdı. İki gün sonra Aliyeyi yalnız gönderdim. Ben ekini biçiyordum... Doktor, kıza “Senin kanına baktık, bir şeyin yok!” demiş. Kız, “Aman derim, doktor, bak şu halime, benzimde kan kalmadı... Ben bu derdi eskiden de çektim, kurban olayım, azıcık sulfata ver!” deyince yüzüne bağırıvermiş: “Senin hastalığın sıtma değil dedik yal” demiş. “Başka derdin varsa git belediye doktoruna” Aliye, belediye doktoruna gitmiş, adam kadının yüzüne bir bakınca, “Kızım, ne buraya geldin? Senin sıtman var, Mücadele'ye git!” diye savmış. Aliye döndü geldi ama perişandı. Üç gün yattı. Ardıç ezip suyunu içirdim... Ne bileyim ben... Şaşkınlık işte... Kâr etmedi, büsbütün yüreğini döndürdü. Üçüncü günü biraz canlandı, aldım yanıma, yeniden kasabaya indirdim. Mücadele doktoru bizi tanıdı, “Ne diye geldiniz sulfatacılar?” dedi. “Aman bey” dedim, “sen bir şey yok dedin ama, bacın üç gündür başını kaldırmadı, kurban olayım, bir muayene et de derdine derman ol!” Doktor başını bile çevirmedi: “Biz kan muayenesine bakarız... Kanı temiz çıktı, üst yanına karışmam? dedi. O zaman, Allah bilir ya, bir yalan attım: “Belediye doktoru baktı, dalağını yokladı, ille de sıtması var diye sana yolladı!” dedim. Doktor, ters ters yüzüme baktı: “Öyleyse ateşi geldiği zaman getir de bir daha kanını alalıml..” dedi. Ayağına düştüm: “Üç saatlik dağda otururuz” dedim, “Yangını olunca yattığı yerden başını doğrultamıyor, buraya nasıl gelir?” Yerinden kalktı, üstümüze yürüdü, tepine tepine bağırdı: “Ne laf anlamaz hödük şeylersiniz siz!” dedi. “Kanun var, nizam var, size yol gösteriyoruz, daha da kafa tutuyorsunuz. Defolun şurdanl..” Ak gömlekli hademeyi çağırdı: “At şu miskinleri dışarı!” dedi. Dışarı çıkınca: “Kız Aliye” dedim. “Yat şu kapının dibine. Domuzun sıtması nerdeyse gelir... Hemen içeri varır, kanını aldırırız. Duvarın dibine çöktük, akşamacak bekledik. Daha ortalık kararmadan doktor çıktı. Hademe kapıyı kitlerken: “Hemşeri, doktorun evi nerdedir?” diye sordum, adam, ne yapışkan şeylermiş bunlar, diye bir yüzümüze baktı: “Doktorun evi yok, bekârdır; gece yatmaya buraya gelir!” dedi. Daha iyi ya, dedim, biz de bekleriz. Gün kavuşurken Aliye'nin sıtması bastırdı. Yanıyom, Mustafa, yanıyoml diye inledi. Hemen oraya, taşların üstüne yatırdım, başını dizime aldım. Bekledim de bekledim. Gâvurun doktoru gelemedi. Kız yandı, tere battı, yeniden yandı, doktor yatmaya gelmedi. Ta gece yarısı iki yanına devrile devrile yolun başından söküldü. Amanın, sarhoş olmuş, kan alırken kızın bir yanını kesmeye ola! diye aklımdan geçti. Şeytan dedi ki, şu sarhoş halinde vur başına odunu, gebersin!.. Ama ne edersin, Aliye'nin dermanı onun elinde. Kapıya gelince, bir türlü anahtar deliğini bulamadı. Seğirttim, kapıyı açtım. Önünde selam durdum: “Doktor bey, hastam kapının önünde... Sıtmadan yanıyor... Hadi şunun kanını alıverl” dedim. Gök gözlerini üstüme dikti, yüzüme doğru bir geğirdi, ondan sonra aman anam bir bağırmaya başladı, mahalleli uyanıp pencerelerden dışarı sarktı. “Yine mi siz?.. Gece yarısı bile sizden rahat yok mu? Allahın gündüzünü gözünüz görmüyor mu? İş zamanında sizinle uğraştığımız yetmiyor mu?.. Nankör herifler... Saygısız herifler. > diye ortalığı ayağa kaldırdı, içeri girip kapıyı yüzüme kapayıverdi. Öte yandan gürültüye gelen bir bekçi de bizi oradan kovdu. Aliye'yi sırtlayıp kasabanın dışına getirdim, zeytinliklerden birinin altına, kırağılı otların üstüne bırakıverdim... Eh, bey, artık bundan sonra o doktorun yanına varmadım dersin ya... Çünkü insan olan bir daha oraya gitmez... Ama ben gittim... Bak, fukara kızcağız gün günden eridi. Ölüp gidiverecek... Bu gittikten sonra ben tarlayı, zeytini n'ideyim? Ahdim olsun, evi kazmayla yıkar, bahçeyi dağıtır, kuyuyu yeniden doldurur, dikmeleri birer birer söker, başımı alıp giderim... Uzatmayalım... Beş on gün bunu evde yatırdım. Kasabadan tanesi on kuruşa beş on tane sulfata aldım, içirdim, hani faydasını da gördü. Ben de bu aralık ekini kaldırdım, bahçeyi belledim, ama sulfatalar tükenince sıtma geri geldi. Bende her gün otuz kırk kuruş verip sulfata alacak hal var mı? Olsa da aradığın zaman bulunmuyor ki... Neyse, bir gün Aliye bana dedi ki: “Mustafa, bugünlerde sıtma bana öğlenleri geliyor, sabahtan kasabaya inelim, ateş basınca orda oluruz” İşte bu sabah kalktık gittik... Mücadele'nin kapısına varıp oturduk. Akşamacak bekledik... Ama domuzun sıtması gelmedi... O da bize düşman... Zaten dost olsa bizi gelip bulur muydu?.. Doktor şapkasını giyip gidene kadar ateşi gelmedi... Kalktık gerisingeriye dönerken yolda, şu bayırın altında yakaladı. Eve varmamızı bile beklemedi... Sırtıma alıp çıkarayım dedim, buraya kadar getirdim... Kuş gibi çocuk, ama yol çetin, dermanım kalmadı...”

Mustafa sustu ve önüne baktı. Ortalık büsbütün kararmış, yıldızlar gökyüzünü doldurmuştu. Fakat ben, yerde yatan kadının çıplak ayaklarının titrediğini fark ediyordum. Zavallı, yabancı bir erkeğe duyurmamak için inlemesini bile zapt etmeye çalışıyor, açık ağzından ıslık gibi sesler çıkararak hızlı hızlı soluyordu.

“Hadi sana yardım edeyim de eve kadar götürelim!” dedim.

“Zahmet etme, bey... ben dinlendim, kendim götürürüm, ne kaldı ki...”

Ona herhangi bir yardımda bulunmak için düşünüyor, bir şey bulamıyordum. Bu kasabada gelir geçer olarak oturduğum için doktoru tanımıyordum. Bir şey yapamamanın verdiği acılıkla yerimden kalktım... Birdenbire aklıma bir çare geldi:

“Bana bak, Mustafa!” dedim. “Sen şimdi bir yerden küçük bir cam parçası bul... İyice temizle... Sonra karına nöbet geldiği zaman bir topluiğneyle şahadet parmağının ucunu azıcık del... Çıkan kanı camın üstüne sür, onu doktora götür...”

Mustafa, inanmayan gözlerle beni süzdü:

“Olur mu ki?”

“Neden olmasın? Sıtmalı kanda herhalde mikrop bulunur, bunu görünce de sana sulfata verirler!”

Mustafa:

“Baş üstüne beyim...” dedi. Fakat ben onun sesinden, bakalım, bir kere de senin dediğini deneyelim, demek istediğini anladım.

Kasabaya üç saatlik yolum vardı. Daha geç kalmak istemiyordum. Onları bulundukları yerde bırakarak bayır aşağı yürüdüm.

İki gün sonra akşamüzeri Mustafa'ya kasabanın çarşısında rastladım. Ağır ağır yürüyor, dalgın gözlerle elindeki bir şeye bakıyordu. Yanına sokuldum:

“Ne oldu Mustafa?” dedim.

Evvela tanıyamadı, uzun uzun süzdü, sonra hatırlar gibi oldu:

“Sen o dağda gördüğümüz beysin, tanıdım!” dedi.

“Ne yaptın?”

“Dediğini yaptım beyim!” diye acı acı güldü. “Doktora camı götürdüm. Sıtması üstündeyken parmağını delip kanını bulaştırdığımı söyledim. Yerinden kalktı, üstüme yürüdü: “Ulan kim bilir hangi sıtmalının kanını aldınız da bana yutturmak istiyorsunuz!.. Benden dalavereyle sulfata koparmaya kalkıyorsun, ha! Çabuk arabanı çek, yoksa şimdi seni polise teslim ederim!” diye bağırdı. Ak gömlekli hademe de beni kolumdan tuttuğu gibi dışarı attı...”

Elindeki camı hızla yere çaldı, kırıklarının üzerine çıplak ayaklarıyla basarak, başka bir tek kelime bile söylemeden ve yüzüme bakmadan yürüdü gitti.

Gözlerim uzun zaman onun sırtına takılıp kaldı. Sonra dönüp yoluma devam ettim. Sıtma Mücadelesi'nin önünden geçerken, sarışın, mavi gözlü, ince bıyıklı ve iri gözlüklü genç doktorun, dispanserin kapısını kilitleyen hademeye sinirli sinirli homurdandığını duydum:

“Sana kaç defadır söylüyorum” diyordu. “Sokma bu herifleri benim yanıma!.. Dışarda kininin pahalı satıldığını duyunca hepsi sıtmalı kesiliyorlar... Ben bilirim bu köylülerin ne yalancı mahluklar olduğunu...”$kitap$, 1466) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yeni-dunya', 'tr', 12, $kitap$Hasanboğuldu$kitap$, $kitap$Kazdağı'nın Adalar Denizi'ne bakan yamaçlarından birindeki bir Yörük obasına gidip dört beş gün kalacaktım.

Edremit pazarına çıra ve bal satmaya geldiği zamanlar ahbap olduğum ve devlet kapısında birkaç ufak işine yardım ettiğim uzun boylu, ak sakallı bir Yörük beni davet etmiş:

“Çadırda yatmayı gözün tutarsa buyur! Taze bal yersin, kana kana acı su içersin!” demişti.

Ben ona, bir daha kasabaya indiği zaman yanına katılıp geleceğimi söylediğim halde, sıcak, rüzgârsız bir günün sabahında, aklıma esiverince, yalnız başıma yola düzülmüştüm. Yerini aşağı yukarı bildiğim obaya, uğradığım köylerde sora sora, öğleye kadar varacağımı umuyordum.

Yüzlerce, belki binlerce senelik zeytin ağaçlarının arasında uzanan, çukur, iki yanı böğürtlen ve hayıtlarla örülü yolda ağır ağır yürüyordum. Arkamdan yükselen güneş, gölgemi araba izlerinin kıvrımları üzerine serip uzaklara kadar götürüyor; deniz tarafından yüzüme doğru esen hafif, fakat serin bir bahar rüzgârı, kasabadan uzaklaştığımı hatırlatıyordu. Kırağı yemiş toprak ve taze çimen kokusu etrafı kaplamıştı. Tarlakuşlarıyla serçeler, ötüşe ötüşe ağaçtan ağaca sıçrıyor, güneşin vurduğu yerlerden dalgalı bir buğu yükseliyordu.

Kazdağı'nın eteklerindeki Zeytinli Köyü'nün, bahçesi salkım söğütlerle gölgelenmiş havuzlu kahvesinde bir çay içip, Yüksekoba'nın yolunu sordum. Kahveci:

“Hiç oraya varmadım, ama bildiğime göre, Beyobası'nı geçtikten sonra Kızılkeçili Deresi boyunca dağa vuracaksın; patlakların yanına gelince soldaki bayıra tırmanıp yaylada bir kurşun atımı gideceksin!” dedi.

Ne Beyobası'ndan, ne de patlaklardan haberim olmadığı için adamcağızın yüzüne garip garip bakmış olmalıyım ki, güldü ve ilave etti:

“ Yabancı adamın tek başına gideceği yer değil orası efendi. Dağlarda, ormanlarda yolunu sapıtıverirsin!”

“Yok canım, sora sora bulurum!”

“Kime soracaksın?.. Beyobası'nı geçtikten sonra insan göremezsin ki!”

Cevap vermedim. Kahveci fincanı götürdü. Ben, “Acaba Edremit'e dönsem de bizim koca sakallı İsmail Baba'yı beklesem mi?” derken tekrar geldi:

“İşin rast gidiyor efendi!” dedi. “Yüksekoba'ya giden var, sen de yanına katıl!”

Hemen kalktım. Kahvenin önünde, yüzü güneşten yanmış, ince saç örgüleri sırtına dökülmüş, kanarya sarısı üçetekli giymiş bir Yörük karısı vardı. Kahveci:

“Hacer kız, efendi sizin obada Koca İsmail Baba'ya misafir gidecekmiş, götürüver!” dedi.

Kadın yüzüme üstünkörü bir göz attıktan sonra:

“Hadi yürü!” emrini verdi.

Yüzünü bana çevirdiği sırada, bu Yörük karısının henüz on sekiz yirmi yaşlarında bir kız olduğunu fark edip şaştım.

O daima birkaç adım önde, ben arkasından yetişmeye çalışarak yola koyulduk. Kahveci gülümseyerek arkamızdan bakıyordu.

Köyün dışına çıkıp zeytinlikler arasına dalınca Hacer sarı entarisinin eteklerini toplayıp beline soktu; alçak topuklu, kalın rugan ayakkabılarını çıkarıp heybesine koydu; toprak üzerinde çıplak tabanlarının izini bırakarak yürümeye başladı. Başındaki ince oyalı yazmanın altında küçük bir bal kutusu gibi kabaran altınlı fesi, her adımda hafifçe titriyor; uzun boyu, heybenin ağırlığı ile azıcık öne eğiliyordu.

Hiçbir şey konuşmadan bir saat kadar yürüdük. Birkaç meyve ağacının arasına serpilmiş beş on evden ibaret Beyobası'nı, biraz sonra da, ulu bir çınarın gölgesinde yıkılıp dağılmaya bırakılmış boş bir su değirmenini geçtik. Artık zeytinler bitmiş, çam ormanları başlamıştı. Gün ışığı vurmayan, gölgeli, loş bir boğaza iniyorduk. Karşımızda alabildiğine dik bir dağ yükseliyor, onun henüz gözümüzden saklı bulunan eteklerinden doğru, coşkun akan bir derenin uğultusu geliyordu.

Hacer kız bir aralık başını çevirdi:

“Dere boyundan gideceğiz. Suyu fazladır, bastığın yere mukayyet ol!” dedi.

Kayalar arasındaki dik ve dar bir patikadan inince Kızılkeçili Deres'yle karşılaştık. İki sırtın birleştiği dar boğazda kayadan kayaya atlayarak köpüren sular, kulakları dolduran büyük bir gürültü çıkarıyorlardı. Suyun kenarındaki dar yolda, çok kere taştan taşa atlayarak yürümeye başladık. Kâh derenin kıyısına kadar iniyor, kâh tekrar sırta tırmanarak beyaz köpüklü çağlayanlara yüksekten bakıyorduk. Boğaz gittikçe darlaşıyor, iki yanda dimdik yükselen kayaların yarıkları arasından fırlayan kocaman çam ağaçları, yan yatmış bir halde, boşluğa uzanıyordu. Suların yalayıp parlattığı taşlarda çıplak ayaklarıyla seken Hacer'e yetişmek için güçlük çekiyordum. Dağdan yuvarlanıp derenin yolunu kapayan ev büyüklüğünde kayalar, yahut bir kayanın beri tarafındaki yumuşak toprağı oyan sular, dere boyunca yer yer büyük ve derin havuzlar meydana getirmişlerdi. Bir kararda durmayan aynalarına etraflarındaki iri çam veya çınar ağaçlarının gölgesi vuran ve suları içlerine çok kere birkaç adam boyu yüksekliğinde bir kayadan köpük köpük dökülen bu havuzlara her rastlayışımızda önümdeki kız başını çevirmeden:

“Buna Deli Büvet derler!”

Yahut:

“Buna Kunduzlu Büvet derler!” diye izahat veriyordu.

Boğazın biraz genişlediği bir yere yaklaştığımız zaman, kulaklarımı müthiş bir gürültü doldurmaya başladı. Hacer:

“Sutüven'e geldik!” dedi.

İki iki buçuk metre çapında bir borudan fırlıyormuş gibi bol ve coşkun akan sular, bembeyaz bir kayaya varınca birdenbire boşlukla karşılaşıyorlar, bir an, bir küçük an sanki duralıyorlar, sonra geldiklerinden daha müthiş bir hızla derin bir çukura, sade köpük halinde dökülüyorlardı. Orada bir müddet kaynaşıyorlar ve çalkalana çalkalana sağa kıvrılıp, beyaz taşlar üzerinde sekerek, yollarına devam ediyorlardı. Kenara kadar sokulup aşağıya bakınca insanın yüzünü serin bir buğu sarıyor, ardı arası kesilmeyen bir gök gürültüsü iki yanda yükselen kayalık dağlarda uğultulu akisler bırakıyordu. Bu çağlayandan bahseden bir şiirin ilk satırları hep dudaklarımdaydı:

Bir kayadan duman duman, On yedi metre atlayan Dağ kokusiyle yüklü su...

Akması tel tel ince saç, Düştüğü yerde üç kulaç, Mavi su, ak köpüklü su!..!

Bir kenarda çömelip gözlerini bir bana, bir Sutüven'e çeviren kız, heybesini tekrar sırtladı. Dere boyunca, iki dağın gittikçe sıkışan yamaçları arasında, yeniden çıkmaya başladık. Membaa yaklaştıkça dere artık akmıyor, çağlayanlar şeridi halinde, bir kayadan bir kayaya sıçrıyordu. Suyu aralarına alan kayalar bir yerde daralıp birbirlerine iki adım kadar yaklaşmışlardı; olanca hızlarıyla gelip bu cendereye giren sular, beş altı metre uzunluğundaki dar boğazdan görülmedik bir hırs ve süratle ve simsiyah bir renk alarak geçiyorlar, kurtulduktan sonra da kumlu ve çakıllı yataklarına serilip, beyaz kabarcıkta kahkahalar atarak fıkırdıyorlardı.

Yolun adamakıllı çetinleştiği, iki taraftaki taşlara, çalılara, çam fidanlarına tutunmadan yürümenin güçleştiği bir yerde önümüze koskocaman bir büvet çıktı. Bir başından bir başı on beş adım vardı. Üç adam boyu kadar derin olan suyu yüksekçe bir kayadan dökülüyordu. Gövdesini dört kişinin zor kucaklayacağı bir çınar havuza doğru eğilmiş, kalınlı inceli dallarını suyun üstüne uzatmıştı. Şimdi boğazın alt başı hizasına gelen güneş, iri yapraklar arasından geçerek büvetin dibindeki süt gibi beyaz çakılları, iri kumları ışıldatıyordu. Döküldükleri kayanın dibinden başlayarak yer yer anaforlar yapıp kenarları dolaşan sular, havuzun alt başına gelince, birdenbire yollarını bulmuşlar gibi, geniş bir kayanın üstünden hızla geçerek akıp gidiyorlardı.

Hacer kız burada hiç durmadan yoluna devam etti. Ben onun ardından yetişmeye uğraşırken, dönüp dönüp bu görülmemiş güzelliğe bakmaktan kendimi alamıyordum. Suların gürültüsünü bastırmak için bağırarak sordum:

“Bu büvetin adı yok mu?”

“Ne dedin?”

“Kim Hasan?”

“Zeytinli'den... Bahçıvan Hasan!”

“Ne zaman boğulmuş?..”

“Çok olmuş... Kırk elli sene var...”

“Nasıl boğulmuş?”

* * *

Kız durdu, geri dönüp, şimdi bulunduğumuz yüksek yerden aşağıya, güneşin ışığıyla balık karnı gibi parlayan sulara ve bunların üstünü yer yer örten çınara baktı: “Yaylaya varalım da, azıcık oturur dinleniriz, o zaman anlatırım!” dedi.

Tekrar yola koyulduk, bir hayli daha çıktık. Dönüp bogazın geldiğimiz taraflarına baktığım zaman, ovayı epeyce aşağılarda, adamakıllı küçülmüş olarak görüyordum. Zeytin ve kavak ağaçlarının arasında kırmızı kiremitleri ve beyaz minareleri görünen köyler birer oyuncak gibiydi.

Hacer:

“Patlaklara geldik; buradan dağa vuracağız!” dedi.

İleriye dönüp baktım. Derenin iki yanında, sudan hemen birkaç karış yukarıda, birbirlerinden ancak birer ikişer adım uzaklıkta, yan yana belki yirmi tane pınar vardı. Kimi irice bir taşın altından, kimi kumlu bir topraktan fırlıyor, binlerce kuşun bir arada çıkardığı sesi andıran bir şırıltı ile dereye karışıyordu. Koşup yüzükoyun yattım ve bunlardan birinin dayanılmayacak kadar soğuk suyunu dinlene dinlene içtim. Hacer de çömelmiş, avucuyla su alarak yüzüne ve şakaklarındaki saçlara sürüyordu.

Vücudumdan terler boşanarak dağa tırmanmaya başladım. Dere sağımızda ve aşağıda kalmıştı. Üzeri kuru çam pürleriyle örtülü keçiyolunda kayıp yuvarlanmamak için bazen diz üstü çöküp bir ardıç dalını yakalıyor, bazen de tutar tutmaz köküyle beraber elimde kalan bir kekiğe yapışıyordum. Nihayet bayır mülayimleşti, biraz sonra da önümüz açıldı. Seyrek çamların arasından ilerideki denizi gördüm. Birkaç adım daha yürüyüp gölgeli bir yere oturduk.

Hacer kız heybesini karıştırarak:

“Yanında yiyeceğin yok herhalde!” dedi. “Sokul da ekmek yiyelim!”

Ben üç dört saatte obaya varacağımı sandığım için yanıma bir şey almamıştım. Ne kadar acıktığımı şimdi birdenbire anlıyordum. O, bu sırada önüme bir tutam yufka koymuş, yere serdiği kırmızı yazma mendilin üstüne bir topak tu- İumpeyniri ile birkaç taze soğan bırakmıştı. Hem yiyor, hem etrafıma bakıyordum. Bulunduğumuz yer, denizden bin beş yüz metre kadar yüksekteydi. Akçay iskelesinin önünde duran kayıklar, ağaçların arasındaki seyrek binalar iğne topuzu kadar ufaktı. Karşıda, Burhaniye'nin arkasında yatan Madra Dağları şekilsiz bir yığından ibaretti. Güneşin altında göz kamaştırıcı pırıltılarla yanan deniz, ta uzaklarda açıklı koyulu gölgelere bürünen Midilli Adası'na kadar uzanıyor, bunun sağ yanından geçerek ufukta, sisler içinde gökle birleşiyordu. Kazdağı'nın körfeze kadar yaklaşan eteklerini sayılamayacak kadar çok, her biri başka renk ve biçimde, irili ufaklı dağlar ve tepeler çeviriyordu. Arkamızda Sarıkız, bu dağların en yüksek tepesi, ağaçsız başını beyaz bulutlara uzatıyordu.

Yanımdaki kız, ortada kalan yufkalarla peyniri mendile sarıp heybesine yerleştirdi; ben, hemen kalkmayı asla düşünmediğimi belli etmek ister gibi arkamdaki çama yaslanarak:

“Hani şu Hasan'ın nasıl boğulduğunu anlatacaktın!” dedim.

“Nasıl boğulduğunu gören yok ki... Yalnız orada boğulduğunu söylüyorlar!”

“İyi ya, neden boğulmuş?”

“Obaya varınca kime sorsan diyiverir... Hadi yolumuza gidelim!”

“Yok canım!” dedim. “Yemek üstüne hemen yola çıkmak iyi değildir. Sonra obada İsmail Baba'yla konuşacak çok lafımız var... Sen bildiğin kadarını söyleyiver!”

Hacer heybeyi tekrar yanına bırakarak azıcık düşündü. Bir aralık gözlerini üstümde gezdirerek hikâyesini ne dereceye kadar alakayla dinleyeceğimi, ne kadar anlayabileceğimi keşfetmek ister gibi beni süzdü. Genç yüzünde büyük bir ciddilik, iri, siyah gözlerinde dalgın bir hal vardı.

“Bu Hasan Zeytinli'de bahçıvanmış...” diye başladı. Anlatırken önüne ve ara sıra ovaya bakıyor, güzel bir delikanlı eline benzeyen irice elinin şahadetparmağıyla toprağı karıştırıyordu.

“Bu Hasan Zeytinli'de bahçıvanmış... Ufacık bir bahçesi varmış; yazın bostan, yeşillik eker, kışın el zeytini silkmeye gider, koca anasıyla yaşar dururmuş. Daha da pek genç imiş; hani bıyığı yeni terlemiş. Anasından başka kadına göz kaldırıp bakmaz, düğünde, bayramda öbür delikanlılar gibi rakıya, oyuna katılmaz, kız gibi bir oğlanmış... Pazarlara gidip bostan ne satınca da parasını getirir, anasına teslim edermiş. Bizim obadan onu bilenler var da onlar söylüyorlar... Anam daha şuncağız çocukmuş... İşte o zamanlar bizim Yüksekoba'dan Emine, Edremit pazarında bu Hasan'ı görmüş... Anam Emine'yi bilirdi; sekiz yük balları varmış; babası ağaç devirip kereste yapar, anasıyla Emine de arılara bakarmış. Dağ gibi bir kızmış. Danaları, inekleri boynuzundan tutunca şu yana savuruverirmiş. Bu geldiğimiz yolu iki saatte iner, üç saatte çıkarmış. Çocuklarla da pek oynar, obanın kızlarını ardına takınca ormanda koşturup terletir, sonra da hepsini bicik bicik yanaklarından öpermiş... İşte bu Emine, Edremit pazarında Hasan'dan bostan almış; hani dağlık yerde pek kavun karpuz olmaz da onun için... Hasan bostanları Emine'nin heybesine doldururken:

““Yörük kızı!? demiş, “Yükün ağır oldu. Kazdağı'nın yolu çetindir, nasıl çıkacaksın?” Emine onun yüzüne gülüvermiş de:

““Ne sandın düz ovalı!” demiş, “Biz dağlıyız, sizin boş çıkamadığınız bayıra biz kırk okka yükle çıkarızl..”

“Hasan önüne bakmış, Emine yoluna gitmiş, ama ertesi pazar yine onun sergisine varmış:

““Bostanların iyi çıktı, sarı oğlan, al sana bal getirdim” demiş; omzundan bal teknesini indirip bir gömeç almış, Hasan'a vermiş. Hasan'ın yüzü yine al al olmuş:

““Ne zahmet ettin, Yörük kızı!? demiş, ama Emine cevap vermeden gülüp yürümüş.

“İkindi vakti Hasan eşeğini önüne katıp köye dönerken, Kadıköy Mezarlığı'nın önüne varınca, bakmış Emine heybesi sırtında ileriden gidiyor. Önce dili tutulmuş, hiç tınmadan ardından yürümüş, sonra bir yüreklenmiş, eşeğini sürüp Emine'nin yanına varmış:

““Uğurlar olsun, Yörük kızı! Sen hangi obadansın? diye sormuş. Emine, Hasan'ı görünce:

““Sana da uğurlar olsun, sarı oğlan! Ben Yüksekobalıyım, sen nerelisin?” demiş.

““Ben Zeytinli'denim... Köye kadar yolumuz bir... Heybeni eşeğin üstüne at da rahat gitl..”

““Olmazl Ovada heybeyi eşeğe taşıtırsam, koca dağa bu yük ile nasıl çıkarım?”

“Zeytinl'ye gelene kadar yan yana yürümüşler; az konuşmuşlar, çok bakışmışlar, ama ikisinin de gönlü birbirini sevmiş. Ondan sonra her pazardan beraber dönmüşler... Emine arada bir Hasan'ın, Zeytinli'nin alt başındaki bahçesine uğrayıp ona süt, peynir, bal götürmüş, Hasan, Fmine'ye dut silkivermiş, kiraz, vişne toplamış. Bahçenin ortasındaki ayvanın dibinde yan yana çömelip konuşurlarken görenler çok olmuş. Ama Hasan'ın anası bakmış ki bu iş böyle sürüp gidesi değil... Oğlunu önüne oturtup:

““Oğlum, Hasanl” demiş. “Baban öleli beri evin erkeği sensin... Ben bugün varsam yarın yoğum... Evine bir kadın lazım. Sana bizim köyden bir kız almak isterdim, ama yine sen bilirsin... Eğer gönlün bu Yörük kızını pek sevdiyse bu ihtiyar halimde obasına gidip isteyeyim... Güz yaklaştı, zeytinden sonra düğününüzü yaparız...”

“Hasan da hep bunu düşünürmüş ama bir türlü içini dökemezmiş. Bakmış artık beklemenin yolu yok, Emine obadan indiği bir gün onu bahçede yanına oturtmuş:

““Emine” demiş, “bahar geçti, yaz geçti; leylekler yerine göçtül Kış gelip dağları yolları kar örtmeden ya sen bana gel, ya ben sana geleyiml”

“Emine'nin yüzü sapsarı olmuş:

““Ah, Hasan?” demiş, “Kışın derdi senden evvel benim içime çöktü, ayrılık günleri geldi çattı. Ne ben senin köyünde edebilirim, ne sen benim obamda... Bu yaz büyük günah işledik... Artık sen beni unut, ben de seni unutayım...”

“Bunu duyunca Hasan'ın aklı başından çıkmış, Emine'nin eline sarılmış:

““Aman Yörük kızı, aman biricik Emmeml” demiş, “Senin tatlı dilini duyan, güler yüzünü gören bir daha seni nasıl unutur? Böyle deme, burada kal. Sen bahçeye bakarsın, ben zeytine giderim, kimseye muhtaç olmayız...”

“Emine acı acı gülmüş de demiş ki:

““İnsan nereye giderse rızkı da beraber gidermiş; bunu düşündüğüm yok. Ama ben dağlıyım, bu çukur ovalarda kalamam. Köyünüzün eli kınalı kızlarına katışamam, senin içine dert olur... Kızılbaş kızı geldi de Hasan'ı elimizden aldı derler, benim içime dert olur... Yörük kızı dağdan köye, çadırdan eve inmemeli... Ben seni görmemeliydim... Gördüm, sözüne uymamalıydım... Ama neyleyim, senin de tatlı sözünle güler yüzün etti bunları... Hadi benim Sarı Hasanım, tut ki birbirimizi düşte görmüş de uyanmışız... Bırak beni dağıma gideyim!”

“Yanından kalkıp kuş gibi uçmuş. Hasan arkasından bakmış kalmış...”

Hacer toprakla oynayan parmağını eteğine silerek, önce bana, sonra ileriye, boşluğa baktı. Ben gözlerimi onun yandan görünen yüzüne dikmiştim. Bakışının hâlâ tesiri altındaydım. İnsan ruhlarının ince ve derin kıvrıntılarını bütün karmakarışıkığı ile anlayan ve şaşılacak bir kolaylıkla anlatan bu genç Yörük kızı sanki birdenbire büyüyüvermişti. Gözlerini çevirmiş, aşağıya, yeni yeşeren ağaçları, taze ekinleri, koyu yapraklı zeytinleri, yer yer görünüp tekrar kaybolan dereleriyle pırıl pırıl yanan ovaya bakıyordu.

Dağınık siyah kaşların altında düşünceli duran gözleri, sımsıkı kapalı ince dudakları, tozlu ve hâlâ biraz terli yanakları çam dalları arasından sızan güneşte parlıyor; çocuk çizgilerini henüz kaybetmemiş olan yüzü garip bir olgunluk ifadesi alıyordu.

Aşağılarda kalan derenin uğultusu rüzgârın esişine göre azalıp çoğalarak bize kadar geliyor, çamların mırıltısına karışıyordu. Baygın bir kekik ve çam kokusu ortalığı doldurmuştu. Hacer kız elini yanına uzatarak yerden kuru bir kozalak aldı; parmaklarıyla onun dişlerini büküp kırmaya başladı. Sonra başını bana çevirdi, elinde ufaladığı kozalağın çıtırtılarına karışan hafif bir sesle yeniden anlatmaya başladı:

“O günden sonra Hasan'ın yüzü gülmemiş, rengi yerine gelmemiş. Gönlünü bir yerde eğlemez, ağzını açıp dünya kelamı eylemez olmuş. Pazarlara ayva, nar satmaya gider, ne alıp ne verdiğini bilmeden geri dönermiş. En sonunda bir gün dayanamamış; Edremit pazarı günü, akşam vakti Zeytinli'nin üst başında, Yüksekoba'ya giden yolun kıyısında oturup Emineyi beklemiş. O gün kızın pazara indiğini kestirirmiş. Az sonra Emine yolun alt başında görünmüş. Onun da yüzü sarı, hali perişanmış. Hasan'ı görünce yüreği yanmış, ama hiç tınmadan oradan geçip gidecek olmuş. Hasan yolunu kesmiş:

““Eminel” demiş, “Bu dünyada gönlüne karşı gelen babayiğit çıkmamış. Ocağına düştüm! Deli gönlün bizim çukur köyümüze sığmazsa al beni obana götür! Ananı ana, babanı baba bileyim; ineğini sağıp davarını güdeyim; babanla tahta biçip keresteyi dağdan sırtımda indireyim. Tek beni buralarda garip koyup gitmel..”

“Emine durmuş, Hasan'ın yanına çökmüş, gözlerini koluna silmiş:

““Hasan” demiş, “yüreğimi deldin! Ne çare ki dediğin olacak iş değil. Ovada büyüyen dağda yapamaz... Dağın suları serindir, ama yolları sarptır, kışı çetindir... Kar altında odun kesmek, bahçeye bostan ekmeye benzemez. Benim erim diye götürdüğüm adamı obamızın yiğitleri kınamamalı!.. Ben seni bildim, artık gözüme hiçbir yiğit görünmüyor; ama anamın, babamın, akranımın yanında seni küçük düşüremem. Sal beni gideyiml..”

“Hasan ayak diremiş: “Her işi yaparım; obanızın yiğitlerini kardeş bilip işlerine koşarım; eğer of dersem kov beni köyüme gönder” demiş.

“Emine'nin aklı yatmamış, ama yüreği yumuşamış: “Haftaya burada bekle de cevabımı al? demiş.

“Hafta sekiz gün, Hasan anasının boynuna sarılmış; hak alıp hak vermiş; gelmiş yolun başına, Emine'yi beklemiş... Çok geçmeden Yörük kızı görünmüş... Sırtında koca bir çuval varmış, içi pamuk doluymuş gibi onu beli bükülmeden taşırmış. Hasan'ın yanına gelince:

““Hasanl” demiş, “anamla, babamla danıştım; onlar da emmilerimle danıştılar. Ovalıya varanın, ovalıdan kız alanın onduğunu gören yok. Deli kız, deli kız! dediler. Yüksekoba'da gönlünü verecek yiğit mi bulamadın? Ben de: Herkesin yiğidi kendi gönlüne göreymiş! dedim. Peki öyleyse dediler, bir sına bakalım, senin yiğidin Kazdağı'ndaki Yörük Emine'ye er olacak adam mı? Konuşup kavil ettik: Zeytinli'den kırk has okka tuz aldım; bunu sırtına vurup bir yerde durup dinlenmeden benimle Yüksekoba'ya çıkabilirsen haftaya düğünümüz olacak. Kırk okka yükle dört saatlik dağa çıkan adama eğri bakacak babayiğit bizim obamızda yoktur. Çıkamazsan, kaderimiz böyleymiş?”

“Hasan bir söz söylemeden çuvalı sırtlamış. Emine'nin önüne düşüp yürümüş. Ayakları kuş gibi uçarmış. Beyobası'nı geçmişler, bayır aşağı dereye inerken Emine bir bakmış, Hasan'ın yüzünden, ellerinden su gibi ter boşanıyor... Az önce genişleyen yüreği daralmış:

““Kendine yazık etme, Hasan? demiş. “Ver çuvalı bana, ben gideyim! Sen bahçene dön”

“Hasan soluk soluğa:

““Buraya gelirken ant içtim: Geri dönersem sağ dönmeyeceğim!” deyip yürümüş. Emine'nin yüreği daha da daralmış, ama çaresi yok. Eski değirmeni geçmişler, Sutüven'in yanına gelince Hasan durmuş:

““Eminel” demiş, “Bana ettiğin zulümdürl Tuzlar sırtımı yaktı... Dur bir soluk alayım!”

“Emine:

““Kavlimizde durup dinlenmek yok?” deyip yürümüş. Hasan bir taştan bir taşa atlayıp ardından yetişmiş. Az daha gitmişler; Hasan yine durup yalvarmış:

““Emine, zalim anana babana uyup beni çok ağır sınadın! Bu kadarı yeter, hadi köye dönelim!”

“Emine'nin yüreği dilim dilim olmuş da içindekini yine dışarı vurmamış:

““Ben sana dedim Hasan, bu dağlar sana göre değil! Ver çuvalı ben gideyim? demiş.

“Hasan gayretlenmiş, biraz daha yürümüş. Demin yanından geçerken Hasanboğuldu dedim ya, eskiden oraya Gök Büvet derlermiş. Hasan oraya geldiğinde dizleri bükülüvermiş, olduğu yere çökmüş:

““Ah, Emine!” demiş, “beni boş yere yaktın. Ben bu dağlara çıkamayacağım, gel köye dönelim!”

“Emine ağzını açıp bir söz demeden Hasan'ın sırtından düşen çuvalı yüklenmiş, tek başına, gerisine bakmadan yürümüş. Çalıların ardında kaybolup giderken, Hasan anasız kalmış yavru kuş gibi bağırmış:

““Emine, obana gelemem, köyüme dönemem, beni buralarda bırakıp gitme”

Emine durmuş, durmuş, sonra başını çevirmeden yine yoluna düzülmüş. Ta patlakların yanına gelinceye kadar Hasan'ın bağırdığını duymuş. Garip oğlan suyun gürültüsünü bastırıp:

““Emine, ben senin ardından gelemedim, sen benim ardımdan gel!” diye seslenirmiş.

“Emine bir yerde durup soluk almadan, bir kere dönüp ardına bakmadan kırk okka tuzla obaya varmış. Anası babası onu görünce her şeyleri anlamışlar. Kız çuvalı oraya atıp yere yıkılmış, kendinden geçmiş; ama daha ortalık kararmadan yerinden fırlamış:

““Duydunuz mu? Hasan beni çığırıyor!? demiş.

“Anası babası sormuşlar:

““Hasan'ı nerde bıraktın?”

““Gök Büvet'in orda”

“Kız sen deli mi oldun? İki saatlik yerden buraya ses gelir mi?”

“Emine kimsecikleri görmez, kimseciklerin sözüne bakmaz, durup dinler, sonra:

““Anacığıml Bak nasıl çığırıyor! Yazık oldu... Dur bir varıp bakayıml..” dermiş.

“O gece zor tutmuşlar. Obanın yanındaki ormanlarda sabahacak dolaşmış. Gün ağarırken Gök Büvet'e inmiş. Bakmış oralarda kimsecikler yok... Suyun yanından geçip gidermiş, bir de ne görsün: Hasan'ın dallı çevresi, koca çınarın su içindeki dallarından birine takılmış, yüzüp duruyor... Onu oradan aldığı gibi koynuna sokmuş... Dere boyunda bir aşağı, bir yukarı koşup:

““Hasanıml Ses ver de yanına varayıml” diye bağırmaya başlamış. Her defasında dağlar taşlar ses verir:

““Emine, ben senin ardından gelemedim, sen benim ardımdan geleceksin!” dermiş.

“Yemeden, içmeden üç gün dağlarda, ormanlarda, dere boylarında dolaşıp Hasan'ı aramış. Zeytinli'ye inip anasından sormuş. Kocakarı saçını başını yolar, ağlarmış.

“Köylüler Hasan'ın Gök Büvet'te boğulduğuna gayıl! olmuşlar: “Güz yağmurlarından derenin suyu coştu. Ölüsü kim bilir hangi kovuğa girip kaldı? Belki de sular aldı denize götürdü” derlermiş. Emine bunu duyunca:

““Yalanl” demiş, “Hasan ölmedi ki! Beni çığırıp duruyor, ama yerini diyivermiyor. Araya araya bulurum helbet”

“Anası babası ardına düşmüşler, alıp kapamışlar. O bir yolunu bulur, dere boyuna iner, Hasan'a seslenirmiş. Gök Büvet'in yanındaki kayalara oturur, koşmalar düzer, söylermiş. Bir gün anasına:

““Hasan bana yine seslendi; bugün beni Gök Büvet'te bekleyecek. Bu sefer sağlam kavilleştik, gayrı kavuşacağız” demiş. Anası:

““Amanın kızım, neler oldu sana?” diye ağlayıp dövünmüş. Kız bir yolunu bulup ortadan kaybolmuş. Akşamüstü oradan geçenler Emine'yi Gök Büvet'in yanındaki koca çınarın dalında, Hasan'ın çevresiyle asılı bulmuşlar.”

Hacer kız kara gözlerini yüzüme dikerek:

“İşte Gök Büvet'e o zamandan beri Hasanboğuldu diyorlar; koca çınara da Emine Çınarı derler. Hadi, geç olmadan yolumuza gidelim!..”

Akşam yaklaştığı için aşağıdan doğru derenin uğultusu daha çok duyuluyordu. Kalkıp yürümeye başladık. Güneş Sarıkız'ın arkasına girmiş, bulunduğumuz yeri birdenbire artan serin rüzgârlara bırakmıştı. Eteklerine kadar çam, oradan denize kadar zeytin ormanlarıyla örtülü olan Kazdağı'nın bu yamacında saatlerce süren bir akşam başlamıştı. Güneş bin yedi yüz metrelik dağın arkasına adeta vaktinden evvel saklanmakla, günün bu en güzel zamanını sanki isteye isteye uzatıyordu. Midilli tarafından esen bir rüzgâr körfezin girinti ve çıkıntılarında kırılarak boyuna yolunu değiştiriyor, suların üzerinde ayrı ayrı taraflara koşuşan dalgacıklar meydana getiriyordu. Güneşin, Madra Dağları'nın üstündeki bulutlara vurarak onları kızıllaştıran ve oradan tekrar denize akseden son ışıkları, başka başka istikametlerde kırışan sularda türlü renkler yaratıyordu. Dağın eteklerine sıralanan ve bazen hemen önümüze kadar yükselen tepeler, birbiri üstüne yığılmış karanlık bulut kümeleri gibi görünüyordu. Daha uzaklarda, Ayvalık'ın karşısındaki Cunda Adası'nın alçak tepeleri, Kazdağı oralara siper olmadığı için, hâlâ güneşin kırmızı ışıkları içinde yanıyor; biraz daha arkada, Midilli'nin o taraflara kadar uzanan kollarına karışıyordu. Rüzgâr çamların dallarında uğulduyor, önümde giden Hacer kızın etekleri ve ince örülü saçlarını öne doğru savuruyordu. Saatlerce beraber geldiğimiz bu kızın ne kadar güzel, ne kadar ahenkli bir yürüyüşü olduğunu ilk defa fark ediyordum: Olgun bir buğday tarlasında ilerliyormuş gibi hafifçe dizlerini kaldırarak ve başını ileri geri sallayarak adım atıyor; çimenlerin ve renk renk çiçeklerin üstüne çıplak ayaklarıyla basarken vücudunun ağırlığı olmadığı hissini veriyordu.

Yanına sokuldum:

“Hacer kız” dedim, “Emine'nin Gök Büvette oturup söylediği koşmalardan bildiğin var mı? Obaya varmadan bana bir tanesini söyleyiver!”

Durdu. Gözleri, etrafımızı saran manzaranın ve biraz evvel anlattığı hikâyenin içinde kaybolmuş gibi büyük ve dalgındı. Şakaklarında, tozlarla karışıp sonra kalın çizgiler halinde kuruyan terlerin izleri vardı. Derin derin nefes alıyordu. Bu anda onu, etrafını saran tabiattan ayırmaya imkân yoktu. Akşamın loşluğu içinde topraktan, çiçeklerin arasından fırlayıp büyüyüvermiş bir mahluk gibiydi. Yavaşça dudaklarını oynattı:

“Sana Emine'nin bir koşmasını okuyuvereyim!” dedi. “Hasan'ına kavuşmadan az önce bunu söylemiş derlerl..”

Biraz düşündü; gözleri kapalı ilave etti:

“Kim bilir...”

Sonra arkasındaki çam ağacına sırtını dayadı, heybesini sağ omzundan yere düşürdü, gözlerini yere dikti, hafif, fakat tüyleri ürpertecek kadar içli bir sesle şu koşmayı okudu:

Uzaklardan sesin aldım; Çevreni derede buldum, Nereye gittiğin bildim, Hasanım ardından geldim.

Sarı kâbküllü, dal boylum; Saz benizli, ayva tüylüm;

Tatlı sözlü, melek buylum, Hasanım ardından geldim.

Köyden, obadan koğulan, Duru sularda boğulan, Toz köpük olup dağılan Hasanım ardından geldim.

Sarp dağlara getirdiğim, Kavuşmadan yitirdiğim, Ak kefensiz yatırdığım Hasanım ardından geldim.

Emine'yi yaslı eden, Kerem olup Aslı eden, Dağı taşı sesli eden Hasanım ardından geldim.$kitap$, 2343) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- sirca-kosk (17 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('sirca-kosk', $kitap$Sabahattin Ali$kitap$, array['oyku', 'klasik']::text[], '#3A3050', '#EFEAF6', null, $kitap${"tr": "Sabahattin Ali'nin son kitabı (1947): toplatılan masalı Sırça Köşk ile Portakal, Böbrek, Çirkince, Kurtla Kuzu ve diğer öyküler, masallar.", "en": "Sabahattin Ali's last book (1947): the banned fable \"The Glass Palace\" alongside \"Orange\", \"Kidney\", \"The Wolf and the Lamb\" and other stories.", "uz": "Sabahattin Alining so‘nggi kitobi (1947): taqiqlangan «Billur ko‘shk» ertagi hamda «Apelsin», «Bo‘yrak», «Bo‘ri va qo‘zi» kabi hikoyalar."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('sirca-kosk', 'tr', $kitap$Sırça Köşk$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'sirca-kosk' and lang = 'tr' and idx >= 17;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 0, $kitap$Portakal$kitap$, $kitap$Vapur Doğu Akdeniz limanlarından birine yaklaştığı zaman ortalık kararmaya başlamıştı. Güneşin biraz evvel battığı, denizle bulutların birbirine karıştığı yerde katmer katmer turuncu yığınlar, bunun karşısında, Toroslar'ın üzerinde ise karlı tepeleri saran al al tüller vardı. Vapur kısa, kalın bir şeydi. Kıçı pek suya batmış, burnu pek havaya kalkmış gibi yürüyordu. Elli beş yaşındaki makine, kendisiyle aynı yaşta olan tekneyi, sıtmaya tutulmuş gibi zangır zangır titretiyordu.

Yarım asırdan beri fırçalanıp silinmekten yarı yarıya incelmiş ve aralarındaki zifti dökülmüş olan güverte tahtaları, sıcakta yan yatıp, hızlı hızlı soluk alan sıska bir köpeğin kaburgaları gibi, kımıldayıp duruyordu.

Bir saatten beri dümen vardiyası tutan vinççi İsmail, bacakları bir arşın kadar birbirinden ayrı, çıplak ayakları deve tabanı gibi sımsıkı güverteye, elleri dümene, gözleri limana yapışmış, hiç kımıldamadan duruyordu. Görenler onun sanki nefesi kesilmiş bir halde çok mühim bir hadiseyi, mesela karşıda taş evlerinin camları parlayan şehrin bir infilakla uçuvermesini, yahut denizden büyük bir canavar çıkıp gemiyi birden yutuvermesini beklediğini sanırlardı.

Halbuki hiç de böyle büyük şeyler düşündüğü yoktu. O İstanbul'da, Beşiktaş'ın arka mahallelerinden birinde bıraktığı minimini bir şeyi, on beş gün evvel, bu son sefere çıkacakları gün doğan oğlunu düşünüyordu. Ona, geçen sene Şile taraflarından İstanbul'a motörle mangal kömürü getirirken boğulan babası Musa Kaptan'ın adını koymuştu. Şimdi kendi kendine, ağzını kımıldatmadan mırıldanıyordu:

“ Musa Denizer!.. Musa Denizer!”

Çocuğunun hem adını, hem soyadını birlikte söyledikçe oğlan gözünde büyüyordu. Limanın önünde yamyassı yatan ve üzerinde harap bir kale bulunan adacığa yaklaşmışlardı, burada dümeni sancak tarafına kırarken:

“Okutacağım keratanın oğlunu!” diye söylendi.

Kendisi okumamıştı, ama tütünden aldığı karısı “tahsilli *ydi. Hem birkaç sene mektebe gitmiş, hem de öteki işçi kızlarla beraber okuyup yazmaya merak sardırmıştı. İsmail her seferden dönüşte bir Köroğlu alır, eve gidip yıkandıktan sonra onu karısına uzatır, kendisi mindere kurularak, dinlerdi. Karısı Hayriye hiç kekelemeden, hafızlar gibi başını sallayarak, önce resim altlarını, sonra destanları, sonra makaleleri, haberleri, tefrika romanları, acayip, hatta biraz yanık bir makamla okur, bu sırada İsmail de dudaklarının kenarında müphem bir çizgi, anlasın, anlamasın, arada bir kahkaha atarak dinler, harp vaziyetine ait yerleri tekrarlatır, vapurda güverte yolcularından, yahut izinden dönen neferlerden dinlediği mütalaaları, birbirine karıştırıp anlatır, “Gidişat iyi değil gibi Hayriye!” der, susardı. Bu süküt, “Artık yemek yiyelim” manasınaydı ve karısı hemen yerinden fırlar, sofrayı hazırlamaya başlardı.

İsmail hiç kımıldamayan gözlerini artık iyice yaklaştıkları limana dikmiş dururken, arkasından ayak sesleri duydu. Kalın, cızırtılı bir ses:

“Ben göremedim yahu!” diyordu. Bu, gemi süvarisiydi.

İkinci kaptanın ince, titrek sesi:

“Dürbünle iyi bakın! Bana var gibi geliyor!” dedi.

1 1928-1949 yılları arasında haftada iki gün çıkan siyasi mizah gazetesi. 4

İkisi de kumanda köprüsünün ön tarafına geldiler, dürbünlerini gözlerine yerleştirerek limanı ve orada sıra sıra dizili duran kara mavnaları uzun uzadıya araştırdılar. Kısa boylu, kırmızı yüzlü, kır saçlı, küt burunlu biri olan süvari, tam kitapların tarif ettiği bir deniz kurduydu. Sesi, ayazda kalmış gibi yırtık yırtık çıkıyor, gözlerinin uçlarından yanaklarına doğru yaşlar süzülüyordu. Gözlerinin altı da, içi su dolu kesecikler gibi şişmiş ve yanaklarına doğru sarkmıştı. İkinci kaptan ise inadına uzun, sarı, sıska bir şeydi. Kasketini kulaklarına kadar geçirmiş, şubat ayında buralarda hava pek soğuk olmadığı halde, kaputunun yakasını kaldırmıştı.

Süvari:

“Göremiyorum be!” diye söylendi.

“Biraz daha yaklaşalım, görürsünüz!”

“Biz yaklaştıkça da hava kararıyor...” _

Sonra, somurtkan yüzünü hiç değiştirmeden kesik kesik güldü, eliyle ikinci kaptanın böğrünü dürttü:

“Patlama yahu!.. Limana varınca anlarız! Eğer bir şey varsa, acenteden evvel gelirler!..”

Konuşarak İsmail'in önünden uzaklaştılar. Delikanlı arkalarından bir göz attı. “İnşallah aradığınız çıkmaz!” diye söylendi. Bugün bu üçüncü vardiyasıydı. Halbuki onun asıl işi vinççilik olduğu için, gemi bir limandan ayrılınca, öteki limana varıncaya kadar başaltı kamarasında yatıp uyumalıydı. Ama bu sefer tayfalardan üçünü birden sıtma tutmuş, kaptan da İskenderun'da başka tayfa almaya lüzum görmemisti. İsmail bunun suçunu süvaride buluyor, “Birazdan demir atınca geç vincin başına, artık gece yarısına kadar mı, sabaha kadar mı, Vira!.. Mayna!.. Vira!.. Maynal.. Çek Allah'ın emrini!..” diye homurdanıyordu.

Ortalık adamakıllı kararmış, gemi de limana iyice yanaşmıştı. Rıhtımda tek tük ışıklar yanıyordu. İkinci kaptan tekrar kumanda köprüsünün ön tarafına gelerek demirin başında duran tayfalara emirler verdi. Demirin zinciri, istim seslerine karışan büyük bir gürültüyle, sıçraya sıçraya geminin burnuna doğru gidip, delikten geçerek sulara gömülüyordu.

Vapur makinelerini istop edip olduğu yerde, suların akışına kapılarak ağır ağır dönerken, bir sürü kayık, sanki bir anda peyda oluvermişler gibi, geminin etrafını sardı. Fakat aşağıya uzatılan iskeleye yanaşmıyorlar, biraz açıkta duruyorlardı. Yalnız içinde bir polisle bir sivilin ayakta durduğu Sahil Sıhhiye İdaresi'nin kayığı ile acenteyi getiren kayık, küçücük bayraklarıyla kendilerine bir yol açmışlar, vapura yanaşmışlardı. Hemen bunların arkasından başka bir sandal daha geldi; pek şişman ve kırmızı yüzlü biri acele, fakat alışkın hareketlerle iskelenin iplerine yapıştı, yuvarlanır gibi yukarı çıkmaya başladı. Kasketini gür kaşlarının üstüne eğerek aşağıyı seyreden süvari, koluyla İkinci'yi dürterek:

“Geldi!” dedi. “Sen burada kal!.. Buraya bırakılacak yirmi beş parça eşya var... Ben salona gidiyorum.”

Birinci mevki kamaraların kırmızı kadifeli küçücük salonu bir sürü insanla dolmuştu. Acente önündeki dar masaya eğilmiş, yolculara bilet kesiyor, vapurun kâtibiyle konşimentoları, ordinoları, birtakım başka listeleri elden geçiriyor, kamarota kahve söylüyordu. Vapura herhangi bir iş için gelenler, aradıklarıyla baş başa vermiş, konuşuyorlar; yüzleri yolculuktan kirlenmiş kamara müşterisi şık hanımlarla arsız çocukları etrafa meraklı gözlerle bakıyorlardı.

Salonun daracık kapısında yan dönüp şunu bunu iteleyerek güç halle içeri girebilen şişman, kırmızı yüzlü adam, süvariyi bir köşede yalnız başına oturmuş, pencereden dışarıyı süzer görünce biraz duraladı, demin onu kumanda köprüsünde görmüş, el sallamış, ama öteki görmemezlikten gelmişti. Kendisi daracık yerlerden, yatak denkleri, sandıklar, girip çıkarken bir aralıkta sıkışıp kalan yolcular arasından yol bulup gelinceye kadar, kaptanın salona inip köşeye yerleştiğini görünce:

“Tuzagi kurmus bekliyor, domuz herif!” diye homurdandi; sonra iri dudağını yalayıp ıslattı, yüzüne tatlı bir ifade vererek o tarafa yürüdü:

“Nasılsın Süvari Bey?”

Süvari hiç beklemediği eski bir dostuyla karşılaşmış gibi:

“Ooo!.. Merhaba Osman Yiğit... Ne var ne yok? Geç otur bakalım!” dedi.

Osman Yiğit kalbi hızla çarparak yaklaştı, kor üstüne oturuyormuş gibi, döner iskemleye şöyle bir ilişti, yutkundu, derin bir nefes aldıktan sonra:

“Ocağına düştük kaptan” diye boşandı, “üç bin sandık portakalım var! Bir haftadır yolunu gözleriz!”

Kaptan altı şiş gözlerini yarı kapayarak salondakileri süzdü, dudaklarının arasından, “İskenderun'da fazla mal çıktı, iki gün bekledik... Ama gemi de yükünü aldı...” dedi.

Karşısındaki, cümlenin son kısmını duymamazlıktan geldi:

“Neyse selametle geldiniz ya!”

“Öyle, inşallah selametle de gideriz!”

“İnşallah, inşallah... Şu bizim üç bin sandığa da...”

Kaptan bu sözleri hiç duymamış gibi:

“Hep de havaleli mallar yükledik... Bakalım İstanbul'u nasıl bulacağız... Denizlerin kötü zamanı...” diye devam etti, sonra, daha ziyade kendi kendine mırıldanıyormuş gibi:

“Gemi de gemi değil ki... Hacı Davut vapuru... Dört seneden beri havuzlanmad....? Allah çoluğumuza çocuğumuza acıyor herhalde...”

Osman Yiğit, yüzü büsbütün kızararak:

“Şu bizim portakallar...” diyecek oldu. Kaptan birden doğrularak:

“İnşallah gelecek sefere...” dedi.

“Aman Süvari Bey... Şaka etme Allahını seversen! Portakallar sandığa gireli on beş gün oluyor. On gündür de rıhtımda bekliyor, bu sabah mavnaya yüklettim, nerdeyse gemiye yanagmıstır!”

Süvari Bey gözlerinin kenarından süzülen yaşları elinin tersiyle sildi, yüzünü uzun uzun kaşıdı, sonra:

“Osman Yiğit” dedi, “hatırın için birkaç yüz sandık alırım, ama sintineye koyarım; başka yerim yok!”

“Yapma be kaptan, sintinede portakal gider mi? Sabaha varmadan çürür!”

“Orasına ben karışmam!”

Süvari bunları söyleyerek kalktı, salondan çıktı, yukarıya, kamarasına gitti.

Osman Yiğit başını iki yana sallayarak biraz bekledi, sonra o da acele adımlarla, dışarı fırladı, kumanda köprüsünün merdivenini ıkına sıkına tırmandı. Yukarı varınca ikinci kaptanı orada dolaşır buldu. Onu bir kenara çekerek meseleyi anlattı:

“Hadi kurbanın olayım, şu işi bir düzenine koy... Beni yakmasın...” diye sırtını sıvazladı.

İkinci kaptan:

“Vallahi, ne bileyim!.. Bakalım bir kere...” diye süvarinin kamarasına girdi.

Ondan sonra belki yarım saat süren bir pazarlık başladı. İkinci kaptan bir içeri, bir dışarı gidip gelerek bu hayırlı işi yoluna koymaya uğraştı, nihayet navlunu altı kuruş olan portakal sandıklarının yetmişer kuruştan gemiye alınması kararlaştı. Osman Yiğit aşağıya inip acente ve vapur kâtibi ile muameleyi tamamladıktan sonra, sandık başına navlun farkı olan altmış dört kuruştan üç bin sandığın tutarı bin dokuz yüz yirmi lirayı İkinci'ye teslim etti.

Bu aralık mavna yanaşıp portakal sandıklarını gemiye vermeye başlamıştı. Vinç sabaha kadar işledi. Tayfa İsmail Denizer, yorgunlukla, İstanbullu olan karısından öğrendiği güzel konuşmayı bir yana bırakıp, halis Rize şivesiyle etrafina küfürler ediyordu. Kumanda köprüsündeki genç miilazım kaptan, ne yapacağını bilemiyor, denize yuvarlanan iki sandık portakal için aşağıda kıyametler koparan Osman Yiğit'e şaşkın gözle bakıyordu. Sabahın kırağısı üzerlerine yağan güverte yolcuları, ıslak paltolarının yahut yorganlarının altında kımıldıyorlar, öksürüyorlardı. Bir nefer, kaputunu omzuna atmış, yağlı tahtalar üzerine uzanmış yatan bu erkekli, kadınlı, çocuklu kalabalığın üstünden aşarak ayakyoluna varabilmek için uğraşıyor, ak sakallı, sıska bir herif, yorganını sırtına sarmış cıgara içiyordu.

Ön tarafta bir gidip gelme oldu. Bir kampana çaldı, gemi demir alıyordu. Biraz sonra makineler homurdana homurdana işlemeye, bütün tekneyi o garip sıtma nöbetiyle titretmeye başladılar. Vapurun bir gün evvel pek havaya kalkmış gibi duran burnu, bu sefer iyiden iyiye sulara gömülerek, cenup batıya doğru yöneldi. Kısa kalın bacadan çıkan kara dumanlar, güneşin doğmak üzere olduğu tarafa doğru kıvrım kıvrım uzanıyordu.

* * *

О gün öğleden sonra süvari ile ikinci kaptan, ellerinde dürbünleriyle, ikide birde ufukları seyretmeye başladılar. Bu hal ertesi gün, daha ertesi gün de devam etti. Ara sıra çarkçıbaşı da geliyor, o da cenup batıya, cenuba bakıyordu. Hep birden bir şey arıyor, bir şey bekliyor gibiydiler. İki üç kelimelik cümlelerle konuşuyorlardı:

“Bir şey var mı?”

“Görünmüyor!”

“Günbatısı karanlık, bir imbat çıkacak gibi!”

“Zannetmem... Bugünlerde lodos beklenir!”

“Olsun da ne olursa olsun!”

“Ya adamakıllı kötü bir deniz yaparsa?”

“Eh, kısmette ne yazılı ise o olur!”

“Hadi hayırlısı!”

Üçüncü gün, ikindi vakti cenup tarafı karardı. Çarkçıbaşı yine üst güvertedeydi. Hemen kaptanın yanına koştu:

“Hele şükür, lodos geliyor.. Allah vere de fazla sert olmasa!” dedi. Bunları söylerken gülümsüyor, yüzünün kalın derisi, kısa kesilmiş kır saçlarının dibine kadar kırışıyordu. Yarım saat kadar sonra, deniz oynamaya, ılık, fakat şiddetli bir rüzgâr direklerde ıslık çalmaya başladı. Geminin iskele tarafına vuran dalgalar yükselip güverte yolcularını ıslatıyordu. Ellerinde yastıkları, kilimleri, sepetleri, bavullarıyla kuytu bir yer bulmaya uğraşan kalabalık, şuraya buraya koşuyordu. Bütün aralıklar ve ambarlar portakal sandıklarıyla dolduğu için yolcuların üstü örtülü bir yer bulabilmeleri pek zordu. Herkes, rüzgârdan, dalgalardan korunabilmek için aksi tarafa yığılıyor, bu yüzden gemi daha çok sancağa yatıyordu. Ortalık adamakıllı karanlıktı. Bir köşede kusan kadınlar, ağlayan çocuklar vardı. Kamara yolcuları da yemeklerini sofrada bırakmışlar, köşelerine çekilmişlerdi. Ara sıra koridorlarda iki tarafa tutuna tutuna sarhoş gibi yürüyen dağınık saçlı kadınlar görülüyordu.

Çarkçıbaşıyla ikinci kaptan, birinci mevki salonuna gelmişler, yolculara telaşla tavsiyelerde bulunuyorlar, güya kendi kendilerine söyleniyorlarmış gibi:

“Vaziyet fena... Ne halt edeceğiz bilmem... Gemi gemi değil ki!.. Yük de fazla... Hep havaleli şeyler...» diyerek adeta panik havası yaratıyorlardı.

İkinci kaptan bir aralık:

“Çarkçı Bey!.. Avarya yapmazsak, vaziyet tehlikeli galiba!” dedi. Çarkçıbaşı:

“Vallahi bilmem, kaptan... Ama bizim makine dairesinde bile ayakta durulmuyor.. Süvari Bey'le avarya için konuşalım!”

Yolcuların yanında yapılan bu münakaşadan sonra ikisi beraber yukarıya, süvariye çıktılar. En havaleli mal olan portakallarin denize atilmasina karar verildi. Ikinci kaptanın nezareti altında iki yüz elli sandık bordadan aşağıya fırlatıldı, sonra gemi kâtibi avarya evrakını usulü dairesinde tanzim etti. Tüccar Osman Yiğit'in sigortadan üç bin sandık portakalın parasını alabilmesi için bu evrakın düzgün olması lazımdı.

Ertesi gün öğleye doğru hava sertliğini kaybetti, akşamüstü büsbütün sakinledi. Birkaç gün daha gürültüsüz, patırtısız bir yolculuktan sonra, gece saat sekiz sularında, vapur İstanbul'a vardı. Sirkeci rıhtımına yanaştı. Boşalan yolcuların, telaşlı gidip gelmeleri arasında, tayfalar koşuşuyorlar, ambarları açıyorlardı. Bu aralık ufak tefek, çil yüzlü, incecik burunlu, yakası kürklü paltolu bir adam, dar merdivenden inmeye çalışanları itip arkalarına baktırarak vapura girdi, süvarinin kamarasına çıktı. İkinci kaptanla vapur kâtibi de oradalardı.

Çil yüzlü adam:

“Geçmiş olsun Süvari Bey!” diye söze başladı. “Acenteden öğrendim, Osman Yiğit'in portakalları avarya olmuş. Neyse sağlık olsun... Muamele tamam mı?”

Kâtip:

“Bizimki tamam!” diyerek bir deste kâğıt gösterdi. “ Yarın acenteye gider, üst tarafını tamamlarız!”

Süvari, o kalın ve cızırtılı sesiyle:

“Halil Eginli!” dedi. “Nasılsın? Senin malların ziyan olmasına canım sıkıldı doğrusu, ama ne yaparsın, başka tüccarın malını atamazdım. En sonra Osman Yiğit'in portakallarını almıştım, en üstte onlar duruyordu. Şimdi sen portakalsız kaldın. Gelecek partiyi beklersin artık!”

Halil Eğinli:

“Gemide başka portakal da var mı?” diye sordu.

“Birkaç bin sandık da Dörtyol malı var. İskenderun'dan aldık...”

Öteki, kurnaz kurnaz gülerek:

“Canım başka, başka... Onu sormuyorum. Bizim için bir şey var mı diyorum!”

Kaptan, yine yüzü hiç değişmeden, o kesik, kısa kahkahalarından birini attı:

“Kolay canım, senin vasıtan hazır mı?”

“Yanaştı bile!”

Kamaranın kapısını iyice kapattıktan sonra içerde esaslı bir pazarlık daha başladı. Denize atılmış göründüğü halde geminin deniz suyundan uzak yerlerinde rahat rahat bekleyen iki bin yedi yüz elli sandık portakal, Halil Eginli’ye yeni baştan satıldı. İçinde seksen portakal bulunan sandıklardan her biri üç liradan hesap edildi. Aslında, ambalaj masrafı ile beraber tanesi doksan paraya mal olan portakalların sandığı, yüklendiği iskelede yüz seksen kuruş, meşru olan ve olmayan navlunla beraber İstanbul'da maliyeti iki yüz elli kuruştu. Ama böyle ufak farklar üzerinde fazla durulmadı. İki bin yedi yüz elli sandığın tutarı olan sekiz bin iki yüz elli lira Halil Eginli’den peşin peşin alındı. Bir aya yakın süren bu seferin bütün geliri Osman Yiğit'in navlun farkı olarak verdiği bin dokuz yüz yirmi lira ile birlikte, on bin yüz yetmiş lira tutuyordu. Eh, lostromosuna, serdümenine kadar pay verilecek olduktan sonra, bu rakam pek göz kamaştıracak bir şey sayılmazdı.

Halil Eğinli gittikten sonra, ikinci kaptan, çarkçıbaşı, gemi kâtibi, baş kamarot, bir de bu aralık vapura gelmiş olan acente memuru, süvarinin kamarasında toplandılar.

* * *

İsmail Denizer, sefere çıkacakları gün çocuğu olduğunu ileri sürerek, vapur limana girer girmez İkinci'den izin almıştı. Onun için şimdi Osman Yiğit'in denize atılmış görünüp Halil Eğinli'ye satılan portakallarını o boşaltmıyordu. Vincin başında daha çocuk denecek kadar küçük bir tayfa vardı.

Fakat İsmail Denizer de bir türlü gemiyi bırakıp gidemiyor, kâtibin yolunu gözlüyordu. Geçen sefer doğum masrafları için avans aldığından, artık para istemeye ne hakkı, ne yüzü vardı ama, eve de böyle büsbütün eli boş dönemezdi. Hiç olmazsa bir iki buçuk liralık koparmalıydı.

Kâtip de nedense ortalıkta görünmüyordu. Belki bir saate yakın bekledi, odasının kapısını açıp açıp içeri baktı, kimsecikler yoktu. Nihayet oradan geçen kamarotlardan birine sordu. Beyaz ceketli delikanlı:

“Süvarinin kamarasında, ama yanına giremezsin, işleri var!” dedi. İsmail yarım saat kadar daha bekledi. Sonra korkak adımlarla yukarıya çıktı. Her merdivenden sonra beş on dakika bekliyor, daha ileri gitmeye cesaret edemiyordu. Nihayet kaptan köprüsüne kadar çıktı. Hemen merdiven başında, telgrafın yanında kazık gibi durdu kaldı. Süvarinin beş altı adım ilerideki kamarasından sesler geliyordu. İkinci kaptanın ince, titrek sesi, süvarinin boğuk, yırtık bağırışlarına karışıyordu; içeride oldukça ateşli bir münakaşa vardı. Ara sıra birisi masaya vuruyor, kapı aralanıyor, birisi dışarı çıkmak istiyor, sonra kolundan yakalanıp içeri çekiliyordu. İsmail biraz durduktan sonra, bir korkuya kapıldı, hemen geldiği gibi dönüp gitmek için merdivene ayağını attı. Fakat bu sırada kamaranın kapısı arkasına kadar açıldı. Geriden vuran sarı ışıkta kaptanın kısa, tıknaz vücudu göründü, İsmail bir ayağı merdivende, korkudan taş kesilmiş gibi kaldı. Kaptan ön tarafa, ona doğru yürüyordu. Birkaç adım daha atınca yanına geldi. Hırsla soluyor, homurdanıyordu. Islak gözleri karanlıkta daha küçülmüş gibiydi. Orada birisinin durduğunu görünce, kim olduğunu tanımadan koluna yapıştı. Boğulur gibi kısık bir sesle:

“Görmüyor musun köpoğlularını... Beni kafeslemeye bakıyorlar!” diye söylendi.

Bu aralık kapıda ikinci kaptanın sarı başı göründü:

“Süvari Bey, bir dakika teşrif buyurun!” diyordu.

Süvari o tarafa dönüp bağırdı:

“Bırak efendim, ne halt ederseniz edin, ben yokum bu işte!”

Sonra tekrar İsmail'e döndü, yumruğuyla göğsünü döverek: “Bütün mesuliyet benim... Hapse ben gireceğim... Benim çoluğum çocuğum sürünecek... Benim şerefim mevzubahis... Yine de doyuramıyorum gözlerini pezevenklerin...”

İkinci kaptan o tarafa geldi, süvariyi yumuşak bir hareketle kolundan tutarak:

“Asabileşme kaptanım, senin dediğin olsun!” diye kamaraya sürüklemeye çalıştı. Sonra orada duran İsmaili görerek:

“Sen ne arıyorsun burada ulan!” diye bağırdı. Tokatlamak için üstüne yürürken birdenbire kendini topladı, elini cebine sokup bir on liralık çıkardı, tayfanın eline sıkıştırdı:

“Haydi çek arabanı!” diye payladı.

İsmail çabuk çabuk merdivenden aşağı inerken, süvari tekrar kamarasına girmiş, kapı kapanmıştı.

* * *

İsmail yolda bir hayli düşündü: Eve ne götürebilirdi? Cebindeki on lira ona bir hayli cesaret, cömertlik veriyordu.

Biraz daha yürüdükten sonra, Bahçekapı taraflarındaki manavların önünde yavaşladı. Portakallara uzun uzun baktı. Lohusa karısına en iyi hediye portakal olacaktı, bu mevsimde Akdeniz seferine çıkan gemilerin tayfaları uğradıkları limanlardan ucuz ucuz portakal alır getirirlerdi. Fakat kendisi vinç başından ayrılamadığı, yanında da on parası olmadığı için bir şey alamamıştı.

Bir manavın önünde durdu, en irilerinden tanesi yirmişer kuruşa on tane portakal aldı, mendiline koyup bağladı, oradan geçen bir gazeteciden de bir Köroğlu istedi, katlayıp cebine yerleştirdi, sonra biraz ilerideki bekleme yerine giderek Beşiktaş tramvayını gözlemeye başladı.$kitap$, 1737) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 1, $kitap$Beyaz Bir Gemi$kitap$, $kitap$Ressam Tevfik Aravurgun, bir elinde sehpası, öbür elinde boya kutusu ile rıhtımda sağına soluna bakındı. Dün akşam Haliç üzerinde batmakta olan güneşin, arkadan vurarak yelkenlerini sırmalı gibi parlattığı yassı ve alçak kömür kayıkları şimdi kuşluk vaktinin göz kamaştırıcı aydınlığı içinde pek kirli suratlı, hırpani, asıl vaziyetlerine pek yakın bir görünüş alıvermişlerdi. Ressam Tevfik, dün akşam rıhtımda gezerken tasarladığı “Fındıklı'da kömür: kayıkları” tablosunun, bütün cazibesini kaybettiğini ve “yelkenlerinde kızıl hareler oynaşan, gölgelerinde karanlık ummanların ruhu buğulanan” —Tevfik bir hayli de şairdi— bu taka bozması motörlerin, yüzüne vuran ustalıklı projektör ışıkları kesildiği, vücudunu tatlı bir sır gibi saklayan tül sırtından çekildiği zaman sarkmış etleri ve sarı yeşil çehresiyle perişan bir hal alıveren bir eski dansöz gibi, karpuz kabuklarıyla kedi ölülerinin arasında ağır ağır çalkalandıklarını görünce, yüzünü buruşturdu. Bugün bir resim yapmaya karar vermişti, bir şeyler bulmalıydı. Ama öyle rastgele bir şey değil. Aslında çirkin ve iğrenç de olsa, güzelleştirebileceği bir şey... Çünkü sanat, yeryüzünde ve insanların içinde olup bitenleri, çöplükle sarayı aynı hakikatten uzak ve güzelleştirici örtüye bürüyen ay ışığı gibi, tatlı bir yalan bulutunun arkasından göstermeye mecburdu. Sanat eserinden faydalanabilecek durumda olanlar, her şeyden önce avunmak, oyalanmak istiyorlardı; sanatkârın ekmeği de işte bu tatlı rüya meraklılarına bağlıydı, yoksa kömür kayığında yüzükoyun yatan yırtık zıpkalı! Bartın uşağına değil.

Ressam Tevfik Aravurgun alakasız ve bıkkın bakışlarını denizin kırışıksız çalkalanan yeşil yüzünde gezdirirken, tam karşısında, birkaç yüz metre ilerde, beyaz bir gemi gördü. Arkaya doğru yatık bacasından hafif dumanlar çıkan ve maden kısımları güneşte sapsarı parlayan bu ince uzun gemi, keman baş pruvasının zarif bastonunu Sarayburnu'na doğru uzatmış, kımıldamadan duruyor, bayrağını Kizkulesi’nin önünde dalgalandırıyor, bu haliyle, gagasını ileri doğru uzatıp kuyruğunu çırparak suların üstünde dinlenen beyaz bir martıya benziyordu. Ressam gözlerini kırpıştırarak o tarafa doğru baktı, sonra kararını vermiş gibi başını sallayıp sehpasını kurdu, boya kutusunu açtı, paletiyle fırçalarını eline aldı, pek öyle acele etmeden, sanki bu işi yarıda bırakacakmış gibi duraklaya duraklaya, beyaz geminin resmini yapmaya başladı.

Tepesine doğru yükselen güneş minimini gözlerini kamaştırıyor, henüz otuzuna gelmediği halde, esmer derisi, bumburuşuk olan yüzünü büsbütün kırıştırıyordu. Kısacık boyu sehpanın arkasında kayboluyor, ara sıra gemiye bakmak için başını çevirince boynunun derisi kıvrılıp katlanıyordu.

Bir saat kadar sonra resmi tamamladı, daha doğrusu, kendi kendine, “Eh, yeter artık!” diye işi bıraktı. Elinin tersiyle alnının terlerini silerek bir iki adım geri çekildi. Hiç de fena olmamıştı. Günün resim yapmaya en uygunsuz olan bir saatinde çabucak çırpıştırdığı bu tablo bile, onun epeyce kabiliyetli bir sanatkâr olduğunu gösteriyordu. Yaptığı resme baktıkça bunu kendisi de fark eden Tevfik, “Ah, Fransa'da birkaç sene daha kalabilseydim, insan altı ayda ne görür, ne öğrenir ki?” diye zihninden geçirdi, eğilerek takımlarını toplamaya başladı, bu aralık yine kendi kendine söyleniyordu: “İstediğin kadar güzel resim yap... Anlayan, kıymetini bilen olmadıktan sonra...” Biraz durdu, kapalı dudaklarını birer çizgi gibi incelten garip bir gülümseme yüzünün buruşuklarını artırdı, o düşünmeye devam etti: “Neyse, buna da şükür... Sekiz sene Anadolu'da ortamekteplerle öğretmen okullarında resim hocalığı etmekten anamız ağladı, bir yolunu bulup buraya kapağı atmasaydık, daha da ağlayacaktı...”

Gözü karşıdaki beyaz gemiye takıldı ve düşünceleri hemen o tarafa kaydı: “Kim bilir hangi gävurun yatidir?.. Yaşamasını biliyor hergeleler... Elbette, dünyada her şey parayla olur, para da onlarda... Sanatın kıymetini de onlar biliyor. Acaba bu geminin sahibi ne milletten? Ya İngiliz, ya Amerikalidir. İngilizse boş ver, pinti oluyor herifler... Ama Amerikalıysa yaşadık...”

Tevfik ilerden geçen bir sandala ellerini sallayarak seslendi. Kendisi de farkında olmadan birtakım kararlar vermiş olduğunu görünce gülümsedi... Eni iki, boyu üç karış büyüklüğündeki bu tabloyu geminin sahibine götürüp lütfen bu hediyeyi kabul etmesini isteyince, adam herhalde pek mütehassis olacak, hele ressamın karşıdaki Akademi'nin hocalarından olduğunu öğrenince, muhakkak kesenin ağzını açacaktı. Öyle ya, keyfi için hususi yatla seyahate çıkan zengin bir ecnebi için, gemisinin eşsiz İstanbul dekoru içinde yapılmış güzel bir tablosunu salonuna asmaktan ve dostlarına bu resmin yerli bir profesör tarafından yapıldığını söylemekten daha zevkli ne olabilirdi? Yapacak işleri olmadığı için dünyayı dolaşmaya çıkan aylakçı zenginlerin, memleketlerinin herhangi bir köşeciğinde saklanmayıp, sahilden her tarafı gezdiklerini ispat etmek ister gibi, her uğradıkları yerden vesika mahiyetinde bazı şeyler tedarik etmek âdetinde olduklarını biliyordu. Ama bu düşüncelere dalmış bir halde gemiye yaklaşıp bayrağın İngiliz olduğunu görünce, biraz ümitleri kırıldı. Deli gibi para yiyenlerin asıl Amerikalılar olduğu malumdu. “Neyse, kalbini sağlam tut Tevfik!” diyerek elinde tablosuyla beyaz geminin merdivenini çıkmaya başladı. Kendisini yukarda genç, güleryüzlü, lacivert elbiseli biri karşıladı, kırk yıllık ahbap gibi ona elini uzatarak, tuhaf bir Fransızcayla:

“Buyurun” dedi, “deminden beri size bakıyordum, bizim yata geldiğinizi anladım. Dürbünle bakınca tablonuzu bile gördüm. Galiba bizim geminin resmini yapmışsınız, öyle değil mi?” Hem konuşuyor, hem de ressamı geminin kırmızı kadife takımlı salonuna götürüyordu. Altı ayda öğrendiği yarım yamalak Fransızcayla karşısındakinin sözlerinin ancak bir kısmını anlayabilen Tevfik, buruşuk yüzünde anlayışlı görünmek isteyen şaşkın bir tebessümle, genç kaptanın arkasından gidiyordu. Öteki sözüne devam ederek:

“Lord Cenapları pek müteessir olacaklar. Gemide bulunup sizi kendileri kabul etmeyi herhalde pek isteyeceklerdi. Sanatınızı bizzat takdir etmek fırsatını kaçırdıklarına sahiden çok üzülecekler” diyordu.

Ressam Tevfik Aravurgun'un yüreği birdenbire hızlı atmaya başladı, fena ihtimaller zihnini dolduruvermişti. “Hapı yuttuk!” diye düşünüyordu. “Herifin nezaketine bakılırsa, Lord Cenapları gemide yoklar bahanesiyle atlatılacağız. Ne yaman adamlar yahu... Beni daha uzaktan dürbünle dikiz edip atlatma planları hazırlamışlar. Ne yapalım, kısmet.”

Bol bol hayaller kurup bunların her zaman boşa çıktığını görmeye alışmış bütün insanlar gibi, ressam Tevfik de kaderine çabuk boyun eğenlerdendi. Bunun için, genç kaptan tabloyu eline alıp takdirkâr bakışlarla uzun uzun seyrettikten sonra: “Ah, ne güzel, ne güzel... Bizimle bir öğle yemeği yemek lütfunda bulunursunuz, değil mi?” deyince, adeta sevindi, kaç günden beri doğru dürüst bir yemek yemediğini hesaplamaya çalışarak, “Neyse, buna da şükür!”

dedi. Hele geminin bol, güzel yemekleri ile karnı iyice doyup, biraz fazlaca kaçırdığı tatlı şarabın tesiriyle mahmur, koltuğun arkasına yaslanınca, bu alışverişten memnun bile olmaya başladı. Böyle lüks bir gemide bu kadar nazik bir ecnebiyle karşı karşıya ve sindire sindire yenen bu nefis yemek, küçük bir mukavva parçası üzerine bir saatte yapılan bir resme değerdi; imzasının bir İngiliz lordunun yatında dünyayı dolaşması da caba...

Genç kaptanla İstanbul'un güzellikleri, resim sanatının incelikleri üzerinde biraz konuştuktan sonra -kaptan da pek o kadar iyi Fransızca bilmediği için, gitgide daha kolay anlaşmışlardı— Tevfik gitmek için doğruldu. Kaptan, “Bir dakika!” diyerek salondan çıktı, tekrar içeri gelince, yüzü hafif kızararak, “Lord Cenapları hakikaten bedbaht olacaklar, bu centilmence alakanızı kendileri değerlendirmeyi muhakkak çok isterlerdi, kusura bakmayın, benim tarafımdan şunu kabul edin!” dedi ve ressama bir zarf uzattı. Kekeleyerek teşekkür kelimeleri mırıldanmaya çalışan Tevfik, kendisini merdiven başına kadar geçiren ve karaya dönebilmesi için geminin sandallarından birini veren kaptanın hararetle elini sıktı.

Kayıkta elini cebinden çıkarmıyor, parmaklarının arasında hışırdayan zarfı okşuyordu. Bunun içinde ne kadar para bulunduğunu hemen görmek için yanıp tutuştuğu halde, karşısında kendisine hiç bakmadan hızlı hızlı kürek çeken İngiliz gemiciden utanıyor, sonradan inkisara uğramamak için de, herhangi bir tahminde bulunmaktan kaçıyordu. Rıhtıma yanaşıp kendini karaya atar atmaz, koşarak binanın köşesini döndü, elleri titreyerek zarfı çıkardı ve içini boşalttı. Bunlar beş tane irice banknottu. Bir hayli evirip çevirdikten, yazıları söktürmeye çalıştıktan sonra, üzerindeki 5 rakamına bakarak bunların beşer İngiliz lirası olduğuna hükmetti; ama yine de bir anlayanına sormaya karar verdi.

* * *

Кеѕѕат Tevfik Aravurgun’un yaptigi yat resmi ile buna karşılık aldığı 25 İngiliz lirasının hikâyesi birkaç saat içinde bütün Akademi'ye yayıldı, hatta bazı çabuk tesirler göstermekte de gecikmedi.

Mesela gencinden yaşlısından üç beş ressam hemen rıhtıma inerek aynı beyaz geminin, başka başka yerlerde ve birbirlerine göstermeden resmini yapmaya koyuldular. Ama daha başlangıçta, bütün ümitleri suya düştü: Ufak bir motor, beyaz gemiye yanaştı, gemi bacasından koyu dumanlar çıkardı, biraz sonra da burnunu Marmara'ya çevirerek aldı başını gitti.

Bugünden sonra birçok ressamların rahatı, hatta bazılarının uykusu kaçtı. Hepsi beyaz bir yat bekliyorlar, onun güzel bir resmini yapabilmek için yanıp tutuşuyorlardı. Gündüzleri kâh atölyelerinin kocaman pencerelerine yaklaşarak, kâh rıhtıma inip güya biraz hava almak, başını dinlemek ister gibi dalgın dolaşarak hep ufku gözetliyorlar, kendilerine kimsenin bakmadığına emniyet getirince durup ellerini kaşlarının üstüne koyuyorlar ve engin denizde kara arayan kaybolmuş gemiciler gibi denizin yüzünde bir şeyler seçmeye çalışıyorlardı. Birçokları rüyalarında her çeşitten beyaz gemiler görüyorlardı. Bunlar, ister kocaman yolcu vapuru, ister alçacık taka olsunlar, kaptanları ister bahriyeli kantosuna çıkmış bir kadın, ister Hint racaları gibi giyinmiş kara sakallı bir adam kılığında bulunsunlar, nedense hep beyaz renkteydiler. Ama sahiden beyaz bir gemi İstanbul limanına girmeye tövbe etmiş gibiydi. Haftalar, aylar geçti, yata benzer bir şeyin Marmara'nın, yahut Boğaz'ın mavi suları üzerinden süzülüp geldiği görülmedi. İkinci Dünya Harbi'nden az önceki sıralarda olduğu için, belki lordlarda pek gezip dolaşma hevesi yoktu. Ama buna rağmen, bazı tuttuğunu koparır, sebatlı ressamlar ümitlerini kesmiyorlar, giiniin birinde herhalde beyaz bir yatin Sarayburnu’nu dönerek Kızkulesi'nin önüne demirleyecegine inanıyorlardı. Beklemekten bıkıp yorulan, o gün bu fırsatı kaçıracak, fakat sabredip ümit kesmeyen kazanacaktı. Ressam Tevfik Aravurgun bu sonunculardandı. Ne olursa olsun sonuna kadar dayanacak ve kendi bulduğu hazineyi kimseye kaptırmayacaktı. Ötekileri en mukaddes haklarına göz diken haydutlar gibi kinli bakışlarla süzüyor, “Hele bir tane gelsin, size zor kaptırırım!” diye kendi kendine söyleniyor, ara sıra da yumuşuyor ve arkadaşlarına gidip bir anlaşma şekli bulmak, mesela “ilk gelen benim, ikincisi senin, üçüncüsü de filancanın olsun” diyerek hiç olmazsa en tehlikeli birkaç rakiple uyuşmak istiyordu. Ama beyaz bir gemi, bir yat gelmiyor, gelmiyordu.

Bir eylül sabahı üç ressam rıhtımda birbirleriyle göz göze gelmekten kaçınarak dolaşıyorlardı. Tevfik bakışlarını bir denize, bir arkadaşlarına kaydırarak çabuk adımlar atıyor, nefsine küfür üstüne küfür yağdırıyordu. “Ne vardı liraları önüne gelene gösterecek? Sen İngiliz lirası görmedin de onlar pek mi gördüler sanki? İşte hiçbirisi kaç paralık banknot olduğunu bilemedi, sen sırrını meydana vurduğunla kaldın...”

Tam bu anda üç ressamdan biri, iki defa üst üste sergide mükâfat kazanmış sarışın bir genç, olduğu yerde mıhlanmış gibi durup gözlerini ileriye dikerek kendi kendine söylendi: “Yata bak ulan!”

Ortalık pek sessiz olduğu için mi, yoksa mırıldandığını sanan genç ressam heyecanından bağırıverdiği için mi bilinmez, bu cümleyi ötekiler de duydular ve taş kesilmiş gibi oldukları yerde durarak, gözlerini genç ressamın baktığı yere diktiler. Evet, beyaz bir gemi, bir yat, şurada birkaç yüz metre önlerinde duruyor, sağından solundan geçen şirket vapurlarının dalgasıyla hafif hafif sallanıyordu. Ne zaman gelmişti, ne zaman demir atmıştı, nasıl olup da farkına varmamışlardı? Hiçbiri bunlara cevap verecek halde değildi. Ama işte ortada bir gerçek vardı: Gemi, beyaz gemi, aylardan beri bekledikleri gemi karşıdaydı. Şaşkınlıkları geçer geçmez üçü de kuş olup atölyelerine uçmak istedikleri halde güya birbirlerine belli etmemek için ağır ağır içeri girdiler, merdivenleri teker teker, fakat sabırsızlıktan boğulacak gibi kalpleri çarparak çıktılar. Bir dakika sonra üçü de sehpalarının karşısına geçmişler, boyalarını ellerine almışlardı.

Bu işi başarmadaki sırrın, resmin güzelliğinden ziyade çabuk bitirilmesine bağlı bulunduğunu üçü de biliyorlardı. Bunun için Tevfik ilk olarak ve yarım saatten az bir zamanda tablosunu bitirdi. Zaten her üçünün de atölyesinde Kızkulesi’yle Sarayburnu arasındaki manzarayı gösteren birer resim hazır duruyordu; yapılacak iş, bunun orta yerindeki boşluğa yatın tasvirini konduruvermekten ibaretti. Tevfik Aravurgun tablosunu yakaladığı gibi cadde tarafındaki kapıdan çıktı, biraz ilerden bir kayığa atladı ve bütün kuvvetiyle karşıdaki beyaz gemiye çekmesini söyledi. Daha kıyıdan otuz adım ayrılmamıştı ki, öteki iki ressamın da ayrı ayrı yerlerden sandala binip var hızlarıyla gemiye yaklaştıklarını gördü. Kayıkçıya, “Dayan amca, dayan!” diye gayret verecek oldu, fakat bu manasız yarışın ne demek olduğunu anlamayan adamcağızın ters bir bakışı lafını ağzına tıkadı. Öteki kayıklar gitgide yaklaşıyorlardı. Her ikisi de tablolarını tamamlamamış olacaklardı ki, şimdi kayıkta bile, dizlerinin üstüne koydukları mukavvalara fırçalarıyla bir şeyler ilave ediyorlar, şuralarını buralarını düzeltiyorlardı.

Geminin merdivenine üçü de hemen hemen aynı zamanda vardılar, kayıktan kayığa atlayarak, Tevfik önde olmak üzere, birbiri arkasından merdiveni çıktılar. Karşılarına ilk gelen oldukça temiz kıyafetli, mavi gözlü ve uzun burunlu tayfa, Fransızca, yahut İngilizce yerine tatlı bir Laz şivesiyle “Ne isteysunuz?” diye sorunca bir an duraladılar, fakat bundan bir mana çıkarmaya uğraşmadan nezaketle bazı şeyler öğrenmek istediler. Birinin sözünü öteki ağzından alarak:

“Yatın sahibi nerede efendim? Kendilerini görmek istiyoruz” dediler, sonra daha çekingen devam ettiler: “Gemilerinin resmini yaptık da, kendilerine hediye edecektik!”

Daha konuşacaklardı, fakat tam tepelerinden gelen boguk, buna rağmen kuvvetli bir ses onları ürküttü, başlarını o tarafa çevirince, kaptan köprüsünün kenarına dayanmış, sarı dişli, en aşağı bir haftalık tıraşlı bir adamın iri gözlerini döndüre döndüre kendilerine bağırdığını gördüler:

“Ne yatı ulan? Serseri misiniz nesiniz? Buraya alaya mı geldiniz? Şimdi o resimlerinizi başınıza geçiririm!” Sonra orada kımıldamadan duran uzun burunlu tayfaya döndü:

“Ne bekliyorsun be? Atsana bunları dışarı!” dedi.

Kendisine meseleyi anlatmak isteyen ressamların yüzüne bile bakmadan kamarasına girdi, kapıyı vurdu.

Mavi gözlü tayfa yumuşak, fakat itiraz götürmez bir hareketle ressamları merdivene doğru sürüklerken: “İyi etmedunuz” dedi, “bizim kaptan asabidur, şakadan hazzetmez. Haydi güle güle.”

Ressam Tevfik Aravurgun son bir gayretle, sanki hiçbir şeyi denemeden bırakmamak için, tayfaya sordu:

“Peki, bu yat kimin?”

Tayfanın yüzü kızardı, o da kızmaya başlamıştı, uzun burnunun ucu titreyerek:

“Bırak gevezeliği” dedi, “işiniz yok mu sizin? Bu gemi kimsenin değil, devletin. Yatı nerden çıkardınız? Tahlisiye! gemisi bu. On gündür vazifedeydik, İstanbul'a gelir gelmez nerden çıktunuz? Haydi bakalum.”

Her üç ressam da kayıklarına binip döndüler. Biraz açılınca başlarını çevirip beyaz gemiye baktılar. Bunun sahiden yata benzer tarafı yoktu. Alçacık kıçı, sudan dimdik fırlayan yüksek burnuyla daha çok büyücek bir römorköre benziyordu. Beyaz boyası yer yer kirlenmiş, sıyrılmıştı.

Ressamlar, arkadaşlarının alayına uğramamak için bugün başlarından geçeni gizli tutmaya karar verdiler. Ama çok düşündükleri ve aradan yıllar geçtiği halde, biçimsiz bir tahlisiye gemisini o gün kendilerine zarif, beyaz bir yat gibi gösteren şeyin ne olduğunu bir türlü anlayamadılar.$kitap$, 1424) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 2, $kitap$Katil Osman$kitap$, $kitap$Hapishanenin dış avlusunda, Abaza Kemâlin kahve ocağının dibinde oturmuş, birbiri üstüne cıgara içiyordum. Yüksek kale duvarlarının dışından, limandan gelen sesler içime gariplik çöktürmüştü. Düdüğünü daha uzaklarda yanık yanık öttüren bir gemi şimdi yaklaşmış, demir atıyordu. Zincir gürültüsü arasında kavga eden kayıkçıların sesini duyar gibi oluyordum. Gönlüm dışardaydı. Başka zaman beni avutan şeylere bakmıyordum bile. Gardiyan Arif'in tavugu, etrafında bir haftalık civcivleriyle, ayaklarımın altında dolaşıyor, yanımdaki sur duvarının ortasından fırlayan ve büyüyüp aşağıya doğru uzandıkça çiçek üstüne çiçek açan papatya dalı hafif rüzgârda sallanıyor, esrarkeş Tayyar Baba biraz ilerde sırtını duvara dayayıp başını karnına sarkıtmış, Bayburt türküleri mırıldanıyordu. Ama ben bu candan ahbaplarımda teselli arayacak halde değildim. Gözüm sekiz arşın kalınlığındaki taş duvarları aşıyor, güverte kenarında eteklerini uçurarak vincin işlemesini seyreden kızları, merdivenden kocaman yatak denkleri indirmeye çalışan hamalları görüyordu. Yerimden fırlamak, gardiyanları, jandarmaları şöyle elimin tersiyle iterek çıkıp yürümek, bir sandala atlayıp gemiye varmak ve kaptana “Çek!” demek istiyordum. Gözümde tüten ne şehirler, ne insanlar, ne de kırlar ve ormanlardı. Açık denizleri, etrafında duvar olmayan, uçsuz bucaksız yerleri arıyordum. Ama ruhumuz böyle gökyüzlerinde uçup dururken birdenbire yere inip insan küçüklüğü ile karşılaşmak ne tuhaf oluyor.

Mürteci! Yakup Hoca yanıma sokuldu, altına demir iskemlelerden birini çekerek “Nasılsınız bakalım?” diye sordu. Ben onun ne maksatla geldiğini tahmin ettiğim için hemen kahve ocağına seslendim: “Kemâl, Hoca'ya bir çay demle.”

Zavallı, Balıkesir taraflarında burnunu soktuğu bir tarikat meselesi yüzünden “miirtecidir” diye on sene yemisti. Menemen hadisesinden ürken devlet, böylelerine karşı o sıralarda pek sert davranıyordu. Dışardayken hali vakti yerinde, iki karılı olduğunu söylediği halde, senelerden beri kendisini arayan, soran yoktu. Şunun bunun yardımı, hapishane müdürünün himayesi, ara sıra yazdığı muskalar sayesinde şöyle böyle geçiniyor, fakat mahpuslar arasında laf taşıdığı, müdüre ispiyonculuk ettiği için herkesten hakaret görüyordu. Bunları fenalık olsun diye değil, hem çok meraklı, hem de çok geveze olduğu için yaptığını sanıyorum. Çünkü onun nasıl bir an bile yalnız kalmaya dayanamayıp hemen birilerinin yanına sokulduğunu, söylenecek meraklı, mühim bir şey bulup etrafın alakasını kendi üzerine çekmek için, o minimini, bal rengigözlerini kırpıştırarak nasıl kafasını patlatırcasına gayretler sarf ettiğini görmüştüm. Merakla dinleneceğine hükmettikten sonra, babasını ipe gönderecek sırları bile ortaya atmaktan kendini alamazdı. Yaz kış sırtından çıkarmadığı soluk pembe pardösüsünün eteklerini savura savura bahçenin bir yanından bir yanına koşar, şurda üç kişiden beş laf, burda beş kişiden üç laf alıp vererek gününü doldururdu. Kendisini benimle yarı buçuk hemşeri saydığı için sık sık yanıma gelir, memleketteki tanıdıkların sözünü açar, Balyalı olan ikinci karısından bahseder, en sonunda taze bir çaya fit olur giderdi. Bugün halinde yapma bir ağırlık vardı. Sağ elinde çay fincanı, sol elinde dumanını suratıma üflediği köylü cigarasi, “işte bu insanların hali böyledir!” demek isteyen manalı baş sallamaları ile ikide bir içini çekiyordu. Gülümseyerek sordum:

“Hayrola Hoca, ne havadislerin var bakalım?”

“Bizim Katil Osman yine dün akşam haltlar karıştırmış. Bu sefer iş ciddi. Berber Hüsamettin'i bıçaklamış. Diye diye en sonunda katil olacak.”

Bu Katil Osman'ın kim olduğunu önce birdenbire hatırlayamadım. Biraz düşündükten sonra:

“Şu iki ay kadar önce tahliye edilen delikanlı mı? Hani Koca Reis yol kesmekten ceza verecekti az kalsın!” diye sordum.

“Keşke verseydi. En çoğu yedi sene alır, teşebbüs halinde kaldığı için iner, birkaç seneyle yakayı kurtarırdı. Bu işler de başına gelmezdi. Berber Hüsamettin ölürse on beş sene garanti. Berber de kurtulacağa benzemez, bıçağı karnından yemiş.”

Katil Osman'ı iyice hatırladım. Yirmi beş yaşlarında olduğu halde on yediden fazla göstermeyen, soluk, ince yüzlü, bembeyaz elli ve uzun parmaklı bir çocuktu. Yanıma hep ceketini toparlayıp ellerini göbeğinin üstünde kavuşturarak sokulur, bir şey söyleyecek olsam, “Buyur ağabey!” diye başını uzatırdı. Memleketin şimdi hapiste bulunan namlı kabadayılarının yanında ağzını bile açmaz, hocasının bir sözünü kaçırmak istemeyen numunelik bir talebe gibi gözlerini dikip hep dinlerdi. Onun dışardaki hayatı hakkında duyduklarıma inanmak çok güçtü, ama herkes aynı şeyi söylüyor, ziyaret günleri gelen ihtiyar anası bile oğlunu uzaktan görünce, “Ocağımızı batırdın Osman, tez günde boyların devrilsin!” diye acı acı beddua ediyordu.

Anlattıklarına göre, bu yaşa gelen ve babası genç öldüğü için halleri hiç de iyi olmayan Osman, şimdiye kadar bir iş tutmuş değildi. Hangi ustanın yanına verdilerse üç beş gün durup kaçmış, terzilikte ilik açmaktan, kunduracılıkta iplik mumlamaktan ileri gidememisti. On yaşında mahalledeki memur çocuklarını dövmekten başlayarak, on ikisinde anasının üstüne yürümüş, on beşinde dayısına bıçak çekmiş, on altısından sonra da hiç olmazsa haftada bir karakolu, ayda bir hapishaneyi boylar olmuştu. Babadan kalma bir bağın baharda yaprağını, güzde üzümünü, kışın kökünü satıp rakıya yatırmış, anasının başını soktuğu iki göz evle arkasındaki bir buçuk dönüm bahçeyi de aynı yere yollamak için çok uğraşmış, fakat ihtiyar kadının “Cenazem çıkmadan bu eve başkası girmez!” diye müthiş bir inatla direnmesi ve tapuları Osman'ın dayısına verip saklatması yüzünden bu işi becerememisti. İhtiyar kadıncağızın küçücük bahçede yaz kış durmadan uğraşarak yetiştirdiği sebzelerle beş on erik, vişne ağacının meyvesi Osman'ın ne boğazına, ne üstüne başına yetmediği için delikanlı işi haraççılığa vurmuştu: Nazı geçen, daha doğrusu şerrinden yılan esnafa musallat oluyor, bazen bir pabuççunun, bazen bir zerzevatçının yanına, kendisini isteyen olmadığı halde, çırak gibi girip beş on gün çalışıyor, kefal tutup balık yumurtası çıkaran balıkçılara güya yardım ediyor, böylece yerine göre bir çift yemeni, yahut birkaç lira para alıyordu. Karadeniz'den bıldırcın akını başladı mı, o da avcılarla beraber gider, yağmurlu günlerde çocukların bile eğilip yerden kuş topladığı bu ava katılırdı. Akşamları herhangi bir meyhaneye dalıp bir ahbap sofrasında kendine içki, yemek ısmarlatır, olmazsa, aşçıya “Borcum olsun!” der, savuşurdu. Birçokları başlarını belaya sokmaktansa ona arada bir yemek yedirmek, pek asılırsa yarım lira borç vermekle yakalarını kurtarmaya bakıyorlardı. Çünkü bir yapıştığı insanı kolay kolay bırakmıyor, en olmayacak yerde suluca laf atarak, şakalar yaparak, azıcık ters muamele görse hemen parlayıp kavga çıkararak karşısındakini iyice bezdiriyordu. Hiçbir düğünden, hiçbir toplantıdan eksik olmaz, kapısını açık bulduğu yere babasının evi gibi girer, üç kadehte sapıtır, ondan sonra, ya terbiyesi, yahut zavallılığı yüzünden kendisine mukabele edemeyecek birini seçer, balta olurdu. Kasabanın en kabadayıları bile onunla hır çıkarmaktan çekinirlerdi. Böyle bir çamura uymanın ayıplığı bir tarafa, Osman kavgada alt olacağını anlayınca işi hemen yaygaraya vurur, avaz avaz bağırır, ağlar, yedi mahalleyi başına toplardı. Her yerde, her vesileyle kavga çıkardığı, en küçük nizalarda bile elini bıçağına atıp, “Yakarım ulan, kanını içerim ulan, beni katil etme ulan!..” diye bağırıp palavralar savurduğu için, daha bir kişiyi bile yaralamadan adı Katil Osman olmuştu.

Ama yukarda da söylediğim gibi, benim hapishanede gördüğüm mahcup oğlanla bu azılı serseriyi birleştirmek zordu. Halbuki o zaman da yine böyle bir edepsizlikten içeri düşmüştü: Bir akşam üzeri yolda evine giden bir mahallelisini çevirmiş, “Hadi gidelim de bana rakı ısmarla!” demiş, öteki “İşim var!” deyince, “Öyleyse iki lira borç ver!” diye tutturmuş, adamdan yine yüz bulamayınca bıçağa sarılmış. Etraftan koşup gelenler polise teslim etmişler. Onu sık sık karşısında görmekten bıkan ağır ceza reisi bu sefer Osman'a iyi bir ders vermek istemiş, “Gece vakti silahla yol kesmek” suçundan onu şöyle dört beş sene için içeri tıkmaya niyetlenmiş. Ama Osman o taş yürekli Koca Reis'in karşısında da o masum, mahcup haliyle terbiyeli terbiyeli ağlayıp kendine acındırmış olacak ki, birkaç ayla yakayı kurtardı ve aldığı cezayı yatmışına saydıkları için hemen çıktı.

Yakup Hoca hep buna hayıflanıyor, “Reis, oğlana iyilik etmedi. Osman şu Yusuf makamında üç senecik yatsaydı aklını başına devşirip çıkardı. Şimdi berber ölürse on beşi yiyecek. Tuh...” diye söyleniyordu.

Vakit ikindiyi geçmişti. Hoca kollarını sıvayıp aptes almaya hazırlanıyordu. İlerdeki hızarcılar, biçtikleri ceviz kütüğünün arkasında namaza durmuşlardı. Sur duvarlarının üstünde jandarmalar nöbet değiştiriyorlardı. Limandaki geminin vinç sesleri, denizde gidip gelen motörlerin gürültüsü kafamın uzak yerlerinde uğuldayıp duruyordu. Arka tarafımdaki demir parmaklıklı kapı gıcırdadı, başımı çevirince, Hopalı gardiyan Ali Faik’le beraber Katil Osman'ın avluya girdiklerini gördüm.

Osman'ın yüzü kâğıt gibiydi. Gözleri ufalmış ve kanlanmıştı, çenesiyle şakaklarındaki seyrek tüyler büyümüş gibiydi. Uzayıp incelmiş hissini veren çehresi, sivri burnu, yarı açık ağzında görünen ufak sarı dişleri ve etrafa şaşkın şaşkın bakan gözleriyle kedinin ağzına düşmüş canlı bir fareye benziyordu.

“Geçmiş olsun Osman, gel şöyle otur bakalım!” diye seslendim. “Ali Faik, gel sen de bir kahve iç.”

Osman, himayesine sığınacak birini bulmuş gibi, çabuk adımlarla sokuldu, Yakup Hoca'nın yanına bir iskemle çekip ilişti, ellerini masanın üstüne koyarak, korkak gözlerini yüzüme dikti. İnce parmaklı beyaz elleri titriyordu.

“Nasıl oldu, Osman?” diye sordum.

“Sorma ağabey, bir kazadır oldu işte.”

Kırık dökük kelimelerle vukuatını anlattı. İşine geldiği gibi değiştirdiğini fark ediyor, fakat ses çıkarmıyordum. Sanki Koca Reis'in karşısındaymış da yüreğini yumuşatmak istiyormuş gibi ağlamaklı bir sesle ve başını sağ omzuna düşürerek vızıldıyordu: “Vallahi şaka olsun diye yaptım ağabey, bıçağın ucuyla şöyle dokunuverdim, karnı boşmuş, girivermiş!”

Bu sırada Yakup Hoca, gardiyan Ali Faik’le konusuyor, onu sorguya çekiyordu. Osman'nınkine pek uymayan hikâyesini tamamladıktan sonra gardiyan doğruldu, kahve fincanındaki son yudumu dikerek:

“Sen bu masalları bu sefer Koca Reise dinletemezsin, başka laflar düşün, hadi bakalım, koğuşa gidelim” dedi.

Osman da kalktı, uzaklaşırken yanındakine, “Vallahi billahi benim dediğim gibi oldu, Ali Faik!” diye izahat veriyordu.

Hemen o akşam birçoklarından dinledigime göre, Osman'ın bu vukuatı da incir çekirdeği doldurmaz bir meseleden çıkmış: Kendisi gibi kopuk bir arkadaşıyla beş kadeh attıktan sonra kahveye gidip altmış altı oynarlarken berber Hüsamettin yanlarına gelmiş, oyuncuların kâğıtlarına bakarak, “Koz çek, yirmiyi söyle” diye karışmaya başlamış. Osman da “Ulan o kadar iyi biliyorsan gel sen de oyna, üç kol yapalım!” demiş, Hüsamettin istememiş, oynarsın, oynamazsın derken Osman, Bursa işi söğüt yaprağını çektiği gibi saplayıvermiş. Anlatanlar:

“Osman'da adam vuracak hal ne gezer, herhalde sarhoşlukla elinin kararını bilemedi, fazla soktu. Bıçak bir karış girmiş” diyorlardı. Osman yanında konuşulan bu sözleri ağzını açmadan dinliyor, ürkek gözlerini, koğuşta bağdaş kurup oturmuş olan eski mahpusların ayaklarında gezdiriyordu.

Bundan sonraki günlerde Osman'ın hali hiç değişmedi. Bahçede çabuk adımlarla volta vuruyor, ikide bir kapıya koşup hastanedeki Hüsamettin'den haber soruyordu. Berber on iki gün yaşadı. Yarası pek ağır olmadığı için belki kurtulabilecekti. Fakat bu küçük vilayet merkezinin iki doktorlu hastanesinde buz makinesi yoktu. Hademelerin saatte bir kuyudan çektikleri suya batırarak hastanın karnına konan soğuk bezler nedense kâr etmedi, oğlan bıçağı yediğinin on ikinci günü karın zarı iltihabından gitti.

Bu haberi duyduğu zaman Osman'ın benzi büsbütün sarardı. Şaşkın şaşkın etrafındakilerin yüzüne baktı, hızlı nefesler alarak uzaklaştı, bir duvar dibine çöktü ve düşünmelere daldı.

Ama bugünden sonra Osman birdenbire değişti. Hep sinirli ve heyecanlıydı. O sessiz, ürkek hali kaybolmuş, bana, hatta eskiden pek saydığı kabadayılara karşı tavırlarına bir aldırmazlık, bir sertlik gelmişti. Olur olmaz lafa karışıyor, terslenince cevap vermeye kalkışıyordu. Koğuş arkadaşlarıyla, yatak yeri, yahut tayın bölüştürme meselesinden ufak tefek nizalar çıkarmaya başlamış, görüşme günü kapıya gelen anasıyla para yüzünden, gardiyanların araya girmesine sebep olacak kadar büyük bir kavga etmişti. Başına gelen felaketi göz önünde tutunca onun bu hırçınlığını anlamak zor değildi. Kendisiyle oturup dertleşen, halini soran yoktu. Çocukluğundan beri elinden tutanı olmayan delikanlıyı bir gün karşıma alıp dilince konuşmaya başladım. Dışardaki hayatından, içki âlemlerinden, mahalle kavgalarından, denizden ve bıldırcın avından bahsettik. Söz döndü dolaştı, son vukuata dayandı. O zaman ben, Osman'ın ruhuna çöken büyük sıkıntıyı biraz hafifletmek için uzun teselli cümleleri sıraladım. Sesimde garip bir tevekkül edasıyla:

“Aldırma Osman” dedim, “bunlar hep insan başına gelir. Bak, şu hapishanede yatan yedi yüz kişinin en az beş yüzünün boynunda can vebali var. Pişman olur, kendini ıslah edersen her şey unutulur.”

Bunları dinlerken Osman'ın yüzünü kaplayan sıkıntı ifadesi beni şaşırtmadı. Onun buz tutmuş insanlığını ısıtıp yumuşatmak kolay olmayacaktı elbette. Ama benim daha fazla şeyler söylememe meydan vermeden, Osman bir el işaretiyle sözümü kesti. Kimsenin duymasını istemiyormuş gibi ağzını yüzüme yanaştırarak:

“Bırak boş konuşmaları, ağabey!” dedi. “Bu kadar sene hiç yoktan adımız katil diye söylendi; artık önüne gelen benimle dalga geçiyordu. Gözüm kızıp birinin üstüne yürüsem, herifin kılı bile kıpırdamıyor, “senin gibi lafla adam öldürenleri çok gördük” diyordu. Memleketin bir kabadayısının yüzüne bakacak halim kalmamıştı. Allah rahmet etsin, Hiisamettin’le görülecek bir hesabım yoktu, ama bu vukuat bana lazımdı.”

Osman, benim şaşkınlığıma aldırış bile etmeden yerinden kalktı, omzundan ağır bir yükü fırlatıp atmış bir adam gibi hafif adımlarla uzaklaştı.

Konuşmanın sonuna doğru usulca yanımıza sokulup bizi dinlemiş olan Yakup Hoca, öğrendiği şeylerden memnun, elini omzuma koydu ve filozofça mırıldandı:

“Bu dünya böyledir işte, kimi adam öldürdüğü için katil diye anılır, kimi adı katile çıktı diye adam öldürür.”$kitap$, 1254) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 3, $kitap$Böbrek$kitap$, $kitap$Nigde eski niifus memuru Avni Akbulut, elinde yiyecek sepeti, arkasında hammal, Sirkeci’deki “Güzel Nevşehir” otelinin daracık kapısından girdi. Burayı daha da darlaştırmak ister gibi bir kenara dizilmiş olan mermer masalarda taşra esnafı kılıklı birkaç adam çay içiyorlardı. Avni Akbulut, köşedeki camekânlı yere sokuldu, “Kâtip nerde?” diye, bitkin, yarı duyulur bir sesle sordu. İçine bir kişinin güç halle sığabildiği camekinda kocaman bir defterin üstüne eğilmiş çıplak kafalı, gözlüklü, orta yaşlı bir adam, “Buyurun, hoş geldiniz!” diye doğruldu. Avni Akbulut, oradaki bir iskemlenin üstüne dermansız bir halde oturmuş, alnından boncuk boncuk dökülen terleri siliyordu. Kilitleri tutmadığı, kayışları koptuğu için urganla sarılmış olan körüklü bavulu sırtından indirmeye çalışan hammal da ter içindeydi. Kâtip, karşısındakinin bitkin halini fark edince alakalandı.

“Geçmiş olsun, rahatsız mısınız?”

“Evet, dermanım yok... Yol da az değil... İstanbul'un sıcağı da yamanmış ha!”

Kâtip biraz düşündü, önünde hızlı hızlı soluyan adamı süzdü, sonra:

“Size tek yataklı oda vermeliydi, ama hepsi dolu. Dur bakayım, on iki numarada bir yatak boş, yanınızda yatacak olan çok ağırbaşlı, Müslüman bir adamdır. Sabah çıktığını, geceleyin gelip yattığını bile duymazsınız. Yatak fiyatı da tabii ikramlidir.”

Hasta hasta iki gün yolculuktan sonra şöyle bir uzanıp dinlenmekten başka şey düşünmeyen Avni:

“Neresi olursa olsun, sen bana odayı göster!” dedi, hammalla hesabı kestikten, nüfus kâğıdını teslim ettikten sonra kâtibin arkasından merdivenleri çıkmaya başladı. Bereket oda birinci kattaydı. Siyah eteklikli, topukları yırtık siyah çoraplı, şipidik terlikli şişman bir kadın yerleri siliyordu. Kâtibin emri üzerine ellerini üstüne kurulayarak on iki numaranın kapısını açtı, yorganın ucunu kaldırıp bakarak, “Daha temiz, buyurun!” dedi. Arkadan bavulu getiren bir garson, üstü mermerli komodinden sürahiyi alarak suyunu değiştirdi, sonra her üçü, “Hoş geldiniz, istirahat buyurun!” diyerek çekildiler.

Kendini elbisesiyle yatağın üstüne atan Avni Akbulut hemen uyudu. Birtakım tıkırtılarla uyandığı zaman ilk gözüne çarpan şey, tavanda sönük bir ışıkla yanan, sinek pisliği içindeki elektrik lambasıydı. “Desene, akşam olmuş” diye düşünerek başını yana çevirdi. Elli yaşlarında, kısa değirmi sakallı, kıyafetine bakılırsa Anadolulu bir adamın pabuçlarını çıkarıp, somyası gıcır gıcır eden karyolaya yerleştiğini gördü. Kendisi de biraz doğruldu. Onun uyandığını fark eden karşı yataktaki, sakalını sıvazlayarak:

“Safa geldiniz, yabancısınız herhalde?” diye sordu.

“Safa bulduk, Niğdeliyim.”

“Dimeyin! Ben de Borluyum.”

“Çok güzel, kimlerdensiniz?”

Hemen ahbap oluverdiler. Değirmi sakallı sık sık Niğde'ye gidip geldiğini, orada birçok bildikleri olduğunu söyledi. Hatta kızını Niğdeli birine verdiğini anlatırken, “Nikâh için nüfus kayıtları çıkarttığımda sizi görmüş olacağım, bana hiç yabancı değilsiniz!” diye tanıdık bile çıktı. Ayak esnaflığı yapar, memleketten elma kurusu, fasulye, nohut getirir, buradan oraya da kıl çuval, kösele, mıh, nalça gönderirmiş. Elhamdülillah işi fena değilmiş, ama, geçenlerde memleketten birkaç hısımı hasta olup İstanbul'a gelmişler, onları doktor doktor gezdirmekten işleri yüzüstü kalmış. Eloğlu birbirinin elinden ekmeğini almak için kurt gibi bekliyormuş. Doktorun da iyisini, helal süt emmişini buluncaya kadar hayli dolaşmışlar, hayli masarife girmişler.

Maazallah insan bir soysuzunun eline düşerse malına mı, canına mı yanacağını bilemezmiş.

Lakırdı hastalık ve doktor meselesine dökülünce Avni Akbulut'un da dili açıldı. O da İstanbul'a derdine derman aramaya gelmişti. Üç seneden beri çektiği böbrek sancısından kurtulmak için almadığı ilaç kalmamış, bir yıl önce Kayseri Hastanesi'ne varmış, röntgen yaptırmış, doktor böbrekteki taşı çıkarmadan olmaz, çok büyümüş, ilaçla düşecek gibi değil, demiş, Avni de çoluk çocuğuyla helalleşip bıçağın altına yatmış. Beş altı ay rahat etmiş, ama hastalık bu sefer öteki böbrekte tepmiş. Yeniden röntgen yaptırınca, sağ böbrekte hem de iki taş birden görmüşler. Artık Kayseri doktorlarına inanamaz olmuş, İstanbul'a gelmiş.

“Bakalım şunların hocaları ne biçimmiş? Kayseri'nin operatörü kötü değildi, ama işini sıkı tutsa öbür böbrekte yeniden tepmezdi. Demek hastalığın kökünü bulup çıkaramamış. Perhiz et diye tutturdu. Yemeden, içmeden vazgeçecek olduktan sonra karnımı deştirir miydim? Ağzına et koymayacaksın, dedi. Et girmeyen yemekte tat olur mu? Uzatmayalım, bizim hükümet doktoru buradaki hocasına mektup verdi, git kendini göster, lüzum ise o seni ameliyat da eder, hastalığı kökünden alır, dedi. Biz de evimizin nafakasını kestik, buraya geldik. Ne yaparsın, can her şeyden üstün. Bu gideceğim doktor da profesörmüş.”

Deminden beri karşısındakinin sözlerini, “Bilirim bunların hepsini” demek isteyen bir gülümseme ile dinleyen değirmi sakallı, profesör kelimesini duyunca adeta hiddetlenmiş gibi kaşlarını çattı.

“Adi neymiş o profesörün?” diye sertçe sordu.

“Dirim Yurdu'nun sahibi Osman Bey.”

Öteki korkunç bir şey görüyormuş gibi gözleri büyümüş, yerinden fırladı:

“Tatlı canına acıman yok mu senin?” diye bağırmaya başladı. “Kim verdi sana o kasabın adını. Herhalde ortak olmalılar. Yanımda adını anma, içim fena oluyor. Daha bir buçuk ay önce aslanlar gibi kardeşimi öldürdü. Bıçağının altına yatanın sağ kalktığı görülmüş mü? Üstelik de soyguncunun başta gideni. Bin liranın yüzünü görmeden kan çıbanı bile desmiyor.”

Avni onun sözünü kesecek oldu:

“Bizde o kadar para ne gezer, devletin hastanesine gideceğim, bu profesörün asıl vazifesi oradaymış.”

Öteki, cahil, tecrübesiz bir çocuğu düşüncesizce atacağı adımdan alıkoymak isteyen şefkatli bir baba gibi biraz üzüntülü, biraz hükmedici bir tavırla Avni'nin yanına sokuldu:

“Daha beter ya” dedi, “adamın iflahı işte o hastane dediğin yerde kesilir. Belli, senin bu doktor milletinden habarın yok... Aslan kardeşim, orada hastaya bakmazlar, acamı doktorlara ders gösterirler. Ellerine bir düştün mü yakanı kurtarabilirsen aşkolsun. Kesip biçecek insan lazım onlara... Adamın karnını bir yardılar mı, yandı fıkara gayrı... Hasta olan yerini de deşerler, hasta olmayan yerini de... Oranın usulü öyle... Yeni yetişen doktorlar bakacaklar, afat olan yer ile sağlam yeri ayırt etmesini öğrenecekler. O profesör dediğin, hastaya elini bile değmez, başına kum gibi üşüşen parmak kadar oğlanlara, kızlara “Kes şurayı, kes burayı!” der, o zibidiler de çalarlar bıçağı. Allah yardımcın olsun. Dedim ya, sana o mektubu veren doktor dostun.degilmis. Hadi, diyelim o eloğlu, senin kendi canına acıman da yok mu?”

Avni Akbulut dili tutulmuş gibi karşısındakinin yüzüne baktı kaldı. Birkaç kere yutkundu, fakat müthiş bir korku, gurbet ellerde çoluğun çocuğun bıçağıyla doğranmak korkusu, bütün vücudunu bir ter ve titreme halinde sarmıştı. Boğazından ses çıkmıyordu. Değirmi sakallı yatak komşusu clini yavaşça omzuna koyarak:

“Üzülme canım” dedi, “ama üzülme demek de boş laf, can pazarı bu. Velakin her şeyin çaresi bulunur. Doktorun da helal süt emmişi vardır elbette... Dedim ya, çok gezdik, dolaştık, çok masarif ettik, ama şu doktorların iyisini, kötüsünü bilir olduk.”

Bir parça kendini toparlamaya çalışan Avni, acele bir yardım bekler gibi iki elini birden uzatarak:

“Kurbanın olayım, bildiğin bir insaniyetli doktor var mı? Hani şu böbrek işinden de anlayan bir doktor...”

Öteki, merhametli bir gülümsemeyle başını sallayarak cevap verdi:

“Üzülme dedim ya! Müslümanın Müslümana yardım etmek borcu. Bu hasta halinde İstanbul gibi yere derman aramaya gelmişsin, seni yüzüstü bırakmak hemserilige sığar mı? Bak dinle beni: Şu koskoca şehirde bir tane esaslı doktor gördüm, o da Sağlık Yurdu'nun sahibi İrfan Bey. Bıçağının dokunduğu yerde illet kalmıyor. Eli pek hafif. Dört yerinden karnını deştiği adamlar bir hafta sonra Haydarpaşa'ya, trene yürüye yürüye gidiyorlar. Hele böbrek, ciğer, yürek ameliyatında Avrupa'da bile üstüne yok diyorlar. Bir muayenehanesi var, içindeki aletleri İstanbul'un bir hastanesinde göremezsin, Alamanya'dan hususi gelmiş. O röntgenler, o aynalar, o camekân içindeki pırıl pırıl gümüş makaslar, bıçaklar, o süt gibi beyaz ameliyat masaları, canım, anlatmakla tükenecek gibi değil ki... Hastanesi deniz kenarında, padişah saraylarının bitişiğinde. Yatağından başını kaldırıp baksan selatin camilerinden yedisini birden görürsün, limana giren bütün ecnebi vapurları ayağının altında. Dedim ya, tarifi mümkünsüz.”

Avni Akbulut önce can kulağıyla dinlerken sonlara dogru mahzun bir tavırla başını sallamaya başlamıştı; karşısındaki belki de bunu fark ederek susunca, ümitsiz bir sesle mırıldandı:

“Oraların fiyatı da ona göredir. Böyle lüküs yerler bizim için değil!”

Sağlık Yurdu ile sahibini fazlaca övdüğünü anlayan adam, üst dudağından ön dişleri dökülmüş ağzına doğru uzanan kır bıyıklarını sağa sola sıvazladı, külrengi gözlerini bir an küçültüp düşündükten sonra:

“Yok canım” dedi, “sana söyledim ya, helal süt emmis adam! Ondaki insaniyeti kimsede bulamazsın. Halden anlar, paran çıkışmazsa derdini ameliyatsız da sağaltır. Bir de tatlı konuşmaları var, hani insanın illetini diliyle çekip alıyor desem hilafsız...”

Avni şüpheyle başını salladı:

“Benim derdim öyle tatlı dille ameliyatsız iyi olacak soyundan değil, bir böbrekte iki taş bu, bıçağı yimeden çıkar mı?”

Öteki güldü:

“Tabii çıkar. İlaçla eritiverince aşağıdan dökülür gider. Bu doktorda öyle ilaçlar var ki, İstanbul'un bir hastanesinde bulamazsın, Alamanya'dan hususi gelmiş!”

Avni hâlâ tereddüt eder gibiydi, fakat öteki durmadan doktorların vicdansızlığını, bunlar arasında operatör İrfan'ın nasıl bir inci olduğunu, “Allah doktorları günahkâr kullarını cezalandırmaya yollamış, ama günahsız kullarını da yüzüstü komamış!” diyerek anlattı. “Tatlı canına acıman yok mu senin?” diye boyuna tekrarladı. Ertesi gün işini gücünü bırakıp onunla birlikte bu “helal süt emmiş” adama gitmeye de razı oldu. Gündüzki uykusuna rağmen hâlâ yol yorgunluğunu atamamış ve bu heyecanlı konuşmadan büsbütün harap düşmüş olan hasta, “Hayırlısı neyse o olsun” diyerek yatağına uzandı, sabaha kadar inleyip oflayarak, hatta bazen birdenbire gelen keskin sancıların tesiriyle bağırıp yerinden fırlayarak döndü durdu.

Kuşluk vaktine doğru beraberce yola düzülüp operatör İrfan'ın muayenehanesine gittiler. Bu doktorun resmi işi olmadığı için öğleden önceleri de yerinde bulunuyordu. Değirmi sakallı hayır sahibi: “Yanında kaç paran var? Malum ya, yorganına göre ayağını uzat demişler. Paramız belli olunca tedaviyi, ilacı da ona göre tutarız, işin fantaziyesine kagmayız.”

Avni Akbulut bir taraftan “Hastalığın ve tedavinin fantaziyesi nasıl oluyor acaba?” diye düşünürken, bir taraftan da cebindeki paranın hesabını yaptı. Öyle göründüğü kadar da meteliksiz değildi. Nüfus memurluğunu bıraktıktan sonraelindeki bir bağ, bir de elma bahçesi ile gül gibi geçiniyor, ikisi de evli olan büyük oğullarının yardımı ile küçük oğlu Süleyman'ı ve bir tanecik kızı Feride'yi ortaokula gönderiyordu. Hastalığı için Niğde ve Kayseri'de ettiği masrafların topu yüz lirayı bulmazdı. Ama şimdi İstanbul'a bu derdi kökünden aldırmak için gelirken ihtiyatlı davranmış, yol parasından ayrı cebine altı yüz liracık koymuştu. Yanındakine:

“Yüz elli liram var, yol parası ile otel parası da içinde!” dedi.

Öteki birdenbire olduğu yerde, sokağın ortasında durdu:

“Ciddi mi söylüyorsun?” dedi. “Bu para ile İstanbul'da yarana pansuman bile yapmazlar. Gittiğimiz doktor ne kadar da gözü tok olsa, gene masarifini alacak, çoluğu çocuğu bu yüzden ekmek yiyor, keseden veremez ya! O röntgen makinesi adamın içini dışını göstermek için ne kadar elektrik yakıyor, biliyor musun? Üstelik film de bulunmuyor. Ben rahmetli kardeşim için ne kadar aradım. Karaborsadan ateş pahasına alacaksın. Vazgeçelim bu işten de sen yol paranı yimeden Niğde'ye dön.”

İşin şakaya gelmeyeceğini anlayan Avni:

“Yok canım” dedi, “tanıdık hemşerilerden beş on kuruş daha buluruz. Şu dertten bir kurtulalım da...”

Doktor onları pek bekletmeden kabul etti. Muayenehanesi sahiden pırıl pırıl aletlerle doluydu. Avni artık alıştığı, fakat bir türlü sevemediği o acayip ilaç kokusunu yine duyunca hemen orada bıçak altına yatırmışlar gibi titremeye başladı. İçinden, “Gene düştük bu lanetlerin eline” diye söyleniyor, bu andan itibaren artık hiçbir şeyin kendi elinde olmadığını, onlar ne derse itiraz etmeden yapmaya mecbur kalacağını biliyordu.

Kendisini beyaz örtülü, yüksekçe bir sedire yatırıp karnını iteleyen adama baktı: Bu kısa, kalın, yassı biriydi. Her an bir kalp durmasından ölüverecekmiş hissini veren kırmızı, şişkin, iri mesameli yüzü yağlı gibi parlıyordu. Dehşetli canı sıkılmış gibi bir hali vardı. Hastanın karnını, göğsünü, sırtını, ağzını, burnunu muayene ettikten ve Kayseri'de çekilen röntgen filmlerini gözden geçirdikten sonra:

“Sizi kliniğe kaldırıp müşahede altına alalım, icap ederse ameliyat ederiz. Bünyenizin böbrekte taş yapmak temayülü var. Sıkı rejim, kuvvetli ilaçlar lazım” dedi.

Değirmi sakallı Borlu, “Müsaade buyur!” diye doktoru bir kenara çekerek, Avni'nin de duyabileceği bir sesle, hastanın bu masarifi kaldıramayacağını, kendisini sıkıca bir muayeneden geçirip Almanya'dan gelen ilaçlarla derdine derman olmasını rica ettiğini söyledi. Avni söze karışıp, “Bilmem olur mu ki? Bana Kayseri'de bu taşlar ameliyatsız düşmez dedilerdi” diyecek oldu, fakat doktorun sert bir el hareketi onu susturdu:

“Düşmez ne demek? Taşın cinsine bağlı. İlaçla eriyen taş var, erimeyen var. Önce iyi bir tahlil yaptırıp bunu anlamalı, bünyenin hususiyetlerini her bakımdan incelemeli, tedaviyi buna göre tayin etmeli. Operatif müdahale en sonra düşünülecek şeydir. Öyle her karnı ağrıyana ameliyat diyen doktorlara pek güvenme. Bugün tababetin esası kimyadır. Cerrahlık yavaş yavaş maziye karışacak.”

Bu ilmi mülahazaları pek iyi kavrayamayan ve doktorun yüzündeki can sıkıntısı ifadesinin artmakta olduğunu fark eden Avni, “Siz nasıl münasip görürseniz öyle yapalım, doktor!” diyerek razı oldu.

Bundan sonra yirmi gün kadar süren muayene ve tedavisinde Borlu hemşerisi Avni’yi hemen hiç yalnız bırakmadı. ilinden gelen her yardımı, her kolaylığı gösterdi. Ara sıra işlerinin yüzüstü kaldığından bahsetse bile, Avni'nin “Siz artık zahmet etmeyin, ben kendim gider gelirim” yollu tekliflerini asla kabul etmiyor, onunla birlikte karaborsada röntgen filmi arıyor, bulunca pazarlığını kendisi ediveriyor, Avni'nin bünyesini iyice anlamak için her birine birkaç defa gittikleri bakteriyologlar, dahiliyeciler, mide mütehassısları, asabiyeciler, kalpçiler, gözcüler, kulakçılarla o konuşuyor, çeşit çeşidi yapılan kan ve idrar tahlilleri için çeşit çeşit laboratuvarlara girip çıkıyor, raporları okuyup, tecrübelerine dayanarak izah ediyor, nihayet Doktor İrfan'ın reçetelerinde yazılı olup piyasadan kalkmış bulunan şifalı Alaman ilaçlarının el altından satıldığı yerleri o meydana çıkarıyor ve biraz pahalı da olsa, elde edilmesini sağlıyordu.

Bu gidip gelmeler üç hafta kadar sürdükten ve Avni Akbulut, hemşerilerden tedarik ettim diye diye cebindeki paranın dört yüz liradan fazlasını doktor vizitelerine, tahlillere, filmlere ve ilaçlara yatırdıktan sonra, bir gün Borlu hayır sahibi ortadan kayboldu. Otel kâtibine sorunca, “Nüfus kâğıdını alıp gitti” yollu kısa bir cevapla karşılaştı. Bir on lirayı daha gözden çıkarıp tekrar başvurduğu doktor İrfan, yüzünde o korkunç can sıkıntısı ifadesiyle, ilaçlara devam etmesini ve birkaç ay sonra bir daha gelmesini söyledi.

Nasıl bir tuzağa düştüğünü yavaşyavaşanlayan Avni, büsbütün halsiz ve perişan, yatağına uzanıp düşüncelere daldı:

“Ülen Allah'ın sersem kulu, nasıl oldu da basiretin bağlandı? Borlunun kır sakalına mı kandın, tatlı diline mi? Sen böyle dolaplara girecek adam mıydın! Gelgelelim şu kör olası hastalık insana göz açtırmıyor. Aman anam, bu sancılar böyle gelip gittikçe karşıma Azrail çıksa medet ya melaike deyip eline sarılacağım. İlaçların da bir faydasını görmedik! İnsaniyetine kurban olduğum doktorun bir kere yüzünün güldüğüne rastlamadım. Ne gidersin bilmediğin adama? Niğde doktorunun verdiği mektubu nerelere tıktık acaba? Koskoca profesörü bırakıp soyguncuların elinde kaz gibi yolundun, Avni Akbulut, senin ettiğini parmak kadar çocuklar etmez.”

İnleye inleye karyoladan inip bavulunu karıştırdı, ikiye katlanmış mektubunu bulunca cebine yerleştirdi. Sonra iskemlenin kenarına ilişerek komodinin mermerinde parasını hesapladı: Oda kirasını haftadan haftaya ödemiş, perhiz yemekleri pişirttiği şişman hizmetçiye masrafları günü gününe vermişti. Şimdi yanında, yol parası içinde, yüz yirmi beş lirası vardı. Böbreğinde iki taşla kolunu sallaya sallaya Niğde'ye dönmeli miydi, yoksa şu profesörü bir denemek daha mı akıl kârıydı? Borlunun hastaneler için söylediklerini şimdi şüphe ile karşılıyor, “Devletin hastanesinde adamı çoluğa çocuğa doğratırlar mı? Attı köpoğlu köpek!” diye kendine cesaret veriyordu.

Hemen ertesi gün hastanenin yolunu tuttu. Elindeki mektubu önce kapıcıya, sonra koridorlarda rastladığı, doktor mudur, hademe mi belli olmayan beyaz gömlekli birkaç kişiye gösterdi. Nihayet “Bevliye” kliniğinin önünde sıra bekleyenlerin arasına karıştı. Etrafında şehirli, köylü; kadın, erkek; yaşlı, genç birçok insanlar; ellerinde birer kâğıtla başka servislerden gönderilmiş dar ve kısa pijamalı hastalar; koridorun bir başından öbür başına apış apış gidip gelen delikanlılar vardı. Öğleye kadar bir kenarda durdu. Doktoru yalnız görüp mektubu vermek istediği için ortalığın tenhalaşmasını beklemeyi muvafık bulmuştu. Kapının önündekileri teker teker içeri bırakan hademeye birkaç kere sokulup, doktorun yanı kalabalık mı diye soracak oldu, fakat öteki cevap olarak “Numara aldın mı?” deyince elindeki mektubu gösterdi, “Hususi konuşacağım!” dedi. Hademe, Avni

Akbulut'un bütün ümidini bağladığı mektuba bir göz bile atmadan eliyle kenara itti:

“Bekle öyleyse, çıkarken yanına sokulabilirsen verirsin

Orada durdukça bazı beyaz gömlekli asistan ve doktorların, sıraya filan bakmadan, hastalardan tanıdıkları herhangi birini arkasına takıp içeri soktuklarını gören Avni, açıkgözlük ederek bunlardan birinin peşine takıldı. İçerde on beş, yirmi kadar delikanlı ile iki kız vardı. İkisi de gözlüklü ve kısa boylu olan kızlar, orta yerde bir hastayı muayene eden, küçücük, sıska, buruşuk yüzlü, kır bıyıklı bir adamın etrafında dönüp ağzının içine bakıyorlar, delikanlılar kendi aralarında konuşup gülüşüyorlardı. Profesör olduğu anlaşılan ortadaki sıska adam, camları parladığı için gözlerini göstermeyen kocaman gözlüklerini bu gençlere dikerek:

“Bakınız hanımlar...” diyordu. “Zahmet olmazsa siz de bakınız efendiler... Bu hasta bayan, bir müddet evvel lohusalık sıralarında... Nasıl efendim? Doğumdan önce mi başlamıstı?.. Evet efendim, şu halde hamileliğin sonlarına doğru, oldukça ağır bir eklampsi, yani havale geçirmiştir. Bu hastalığın böbreklerdeki komplikasyonlarını biliyorsunuz. Yani böbrek ensüfisyansı... Yani ademi kifayesi... Evet efendim... Ama aradan bu kadar aylar geçtikten sonra... Nasıl efendim? Üç hafta mı? Evet, üç hafta geçtikten sonra bu şekilde egü bir üremi halinde tezahürü tıp literatüründe pek ender görülür. İnzarı ekseriyetle vahimdir. Nasıl efendim? Zevci misiniz efendim? Merak etmeyiniz, geçecek efendim. Hastayı kaldirsinlar.”

İki hademe, yukardaki nisaiye' koğuşundan sedye ile indirdikleri hasta kadını tekrar alıp götürdüler. Kocası asistanlara ve talebeye sokularak, “inzarı vahim” tabirinin ne demek olduğunu öğrenmeye çalışıyor, fakat hepsinden kaçamaklı cevaplar alınca telaşı büsbütün artıyordu. Nihayet profesöre başvurdu.

“Olecek mi!”

Öteki, gözlüklerinin arkasında kaybolan gözlerini karşısındakine dikerek yumuşak bir sesle:

“Biz doktorlar hiçbir hastadan ümidi kesmeyiz efendim!” dedi.

Hasta kadının kocası, bu cevabın derinliğini kavramak istiyormuş gibi düşünceli ve şaşkın, dışarı çıktı.

Profesörün gözleri bu anda önünde beliriveren Avni Akbulut’a ilişince, bir şeye hayret ediyormuş gibi kaşları yukarı kalktı, alnı buruştu, o yumuşak, fakat her şeyden uzak sesiyle sordu:

“Sizin neyiniz var efendim?”

Avni bir şey söylemeden Niğde hükümet doktorunun mektubunu uzattı. Profesör, hep kaşları kalkık ve alnı kırışık zarfı açtı ve içindeki kâğıda şöyle bir göz gezdirdi. Altındaki imzayı hatırlamak ister gibi biraz düşündü, sonra başını salladı ve Avni’ye dönerek:

“Peki ne istiyorsunuz?” dedi.

Hasta hemen derdini anlatmaya başladı. Cebinden raporları, tahlil neticelerini, koltuğunun altından, sayısı onu geçen röntgen filmlerini çıkardı. İlk defa nasıl ameliyat olduğunu, sonra hastalığın nasıl yeniden teptiğini saydı döktü.

Bu sırada doktor muslukta ellerini yıkıyor, ispirto ile ovuşturuyor, beyaz bir havluya kuruluyordu. Onun kendisini pek can kulağıyla dinlemediğini fark eden Avni, şimdi asistanlara, talebelere dönmüş, hikâyesine devam ediyordu. Sözünü tamamladığı zaman doktor da gömleğini çıkarmış, beyaz sadakor ceketini giymişti. Başasistana dönerek sordu:

“Neymiş?”

Öteki, birkaç doktorca kelime mırıldandı ve filmlerden birini uzattı. Profesör az önce yıkadığı ellerini kirletmemek için filme dokunmadı, asistanına tutturarak gözlerini büzdü ve dikkatle baktı. Sonra Avni’ye döndü:

“Böbreğinizde taş var.”

“Biliyorum efendim.”

“ Aldırmanız lazım.”

“Bas üstüne efendim.”

“Ama hemen ameliyat olmalısınız. Her geçen gün sizin için tehlikelidir.”

“Hemen olsun efendim. Emredin bugünden yatayım.”

Profesör, karşısındakinin ne demek istediğini ilk anda anlayamamış gibi başını arkaya atarak bir an düşündü, sonra başasistana dönerek:

“Bizim serviste boş yatağımız var mı?” diye sordu.

“Hiç yok efendim.”

Avni atıldı:

“Birkaç gün beklerim, belki o zamana kadar boşalır.”

Asistan cevap verdi:

“Zannetmiyorum, yakında çıkacak hastamız yok. Sonra birçok da sıra bekleyen var.”

Profesör kapıya doğru yürüyerek ilave etti:

“Siz bilirsiniz, fakat hastalığınızın beklemeye tahammülü yok. Hemen bir hastaneye yatıp taşları aldirmalisiniz.”

Bunları söylerken kapıdan çıkmıştı, Avni'nin cevabını beklemeden koridorda hızla yürüdü gitti. Talebelerle asistanlar da arkasından odayı boşalttılar. Avni elinde raporları, filmleri ile orta yerde kalıverdi. Bu sırada içeri gelip ortalığı düzeltmeye koyulan o kapıdaki hademe, onun hâlâ odada dikildiğini görünce:

“Ne bekliyorsun?” diye sordu. Avni dertleşecek kafa dengi birini bulmuş gibi ona Kayseri'den başlayarak böbreginin hikâyesini anlatmaya kalkınca, hademe eliyle sözünü kesti:

“Doktor Osman Bey'in burada bunları dinleyecek vakti yok. Görmedin mi, işi başından aşkın. Burası fakir fukara yeri. Sen efendi adamsın, git derdini muayenehanesinde anlat. Dirim Yurdu'nun sahibidir, saat dörtten sonra hep orada bulunur. Al istersen adresini vereyim.”

Gömleğinin cebinden çıkardığı irice bir kartı hastanın eline tutuşturdu, işine koyuldu. Kafasının içinde hep o acayip, bütün iradesini elinden alan ilaç kokusuyla hastaneden ayrılan Avni, ağır ağır yürüyerek otele geldi, perhiz yemeğini bile yiyemeyerek sadece bir çay içti ve bir saat kadar dinlendikten sonra, hemen kapının önünde duran tramvaylardan birine atlayarak Dirim Yurdu'nun yolunu tuttu.

Profesör Osman, onu hastanedekinin tersine büyük bir alaka ile muayene etti, hatta tatlı dilini Borlu o kadar övdüğü halde suratı hep canı sıkılmış gibi duran Doktor İrfan'ın aksine, Doktor Osman sahiden tatlı dilli, güler yüzlüydü. Bütün filmleri, raporları teker teker gözden geçirdi, birçok şeyler sorup soruşturdu, nihayet, aralarında tam bir itimat bağı kurulduğuna kanaat getirince, ellerini Avni'nin omuzlarına dayayarak:

“Bak kardeşim” dedi, “sana hastalığının mahiyetini iyice anlattım, cahil bir insan değilsin, hayatını, aileni düşünmeye mecbursun, kararını ver. Tek çare ameliyattır. Taşı çıkarırız, birkaç ay da sıkı perhiz eder, vereceğim ilaçları alırsın, Allah'ın izniyle bir şeyciğin kalmaz.”

“Hastanede de söyledim ya doktor, emrin ne ise öyle ederim. Beni hastaneye yatırıver.”

“Fakülte hastanesine yatıramam; hem yer yok, hem de hastalığın öyle fevkaladeden yatırılmanı icap ettirecek mahiyette bir şey değil. Basit bir böbrek taşı. Yer açılmasını beklemek ister de sıraya girersen aylar sürer, halbuki hastalığının buna tahammülü yok. Bak düşün, taşın. İstersen benim kliniğe yatırayım, ama senin için biraz masraflı olur.”

Avni, doktorun gözlüklerinin içine bakarak:

“Yani ne kadar olur doktor bey?” dedi. Burnunu, kafasını yine o uğursuz ilaç kokusu dolduruvermişti. Gözleri kararıyordu. Doktorun zayıf yüzünün hafif bir gülümsemeyle buruştuğunu hayal meyal fark etti ve uğuldayan kulakları onun yumuşak, cana yakın sesini uzaklardan gelir gibi işitti:

“Yatak parası ve ameliyat için bin lirayı göze almalısın.”

Avni'nin kafasını saran bulut bir an için açılır gibi oldu. Boğuk bir sesle:

“Aman doktor!” dedi. Profesör hep o tatlı gülümsemesiyle sözünü kesti:

“Söyledim ya, biraz masraflı olur. İstersen tekrar Kayseri 1 lastanesi'ne başvur. Ama vilayet hastaneleri ve doktorları... Sen daha iyi bilirsin ya, başından geçti...”

“İyi ama doktor, bin liranın yolu nerde?”

Öteki bütün yüzünü kaplayan tatlı bir gülüşle:

“Bunu bana mı soruyorsun? Bilsem vallahi söylerdim” dedi. Şakaya katılacak halde olmayan Avni eliyle kulağının arkasını kaşıyarak kendi kendine mırıldandı: “Çoluk çocuğa yazıp bağla bahçeden birini sattırmalı mıydı? Can her şeyden üstün.” Sonra doktora döndü: “Bana biraz ikram edemez misin, bak sana talebenden mektup da getirdim.”

“Ha, kim o çocuk? İsmi yabancı değil ama, bir türlü hatırlayamadım. Neyse, şimdi seninle bakkal pazarlığı yapacak değiliz; dedim ya, düşün taşın, kararını ver. Ben her gün öğleden sonra burdayım.”

İlaç kokusu, yorgunluk, açlık, geceleri sancılar yüzünden uyuyamamak hastayı öyle bir hale getirmişti ki, kafasında şu anda “Ne olacaksa hemen olsun” düşüncesinden başka bir şey yoktu. Tekrar doktor doktor dolaşmak, röntgenlerde soyunmak, iğnelerle kan aldırmak, şişelere işemek, bekleme odalarında saatlerce, günlerce pineklemek, artık bunların hiçbirine dayanamayacaktı. Sönük gözlerini ağır ağır Profesör Osman'a çevirerek:

“Niğde'ye mektup yazalım da bizim elma bahçesini satsınlar bakalım. Şimdi mahsul mevsimidir, herhalde para eder” dedi.

“İstersen bir telgraf yaz, ben hemen gönderteyim. Sen de git, otelden eşyalarını al, buraya naklet. Para gelir gelmez ameliyatı yaparız.”

Bu işler o gün tamamlandı. Avni, hastane için hususi satın aldığı mavi yollu tisör pijamayla beyaz karyolasının kenarına oturarak Niğde'den para gözledi. Her geçen gün hesabını hiç yoktan on beş lira artırıyor ve hasta bazen, “Bu mevsimde bir bahçe satmak bu kadar sürdürülür mü? Kendi soyumuzda bile halden anlayan olmadıktan sonra...” diye söylenerek Nigde’dekilere kızıyor, bazen de “Ne diye para gelesiye kadar otelde kalmadım da doktorun sözüne uyup buraya taşındım ki? Otelin gecesi bir buçuk liraydı. Bu hastalık bende akıl komamış, belli” diye kendi kendine içerliyordu. Kliniğe yattığının on birinci günü telgraf havalesiyle bin iki yüz lira geldi, hemen ertesi gün, ikindi vaktine doğru, ameliyat masasına yattı.

Henüz narkozun tesiriyle sersem bir halde gözlerini aralayınca ilk gördüğü şey doktor Osman'ın gülümseyen yüzü oldu.

“Nasılsınız? İyisiniz ya!” diyordu, “On beş güne varmaz kalkarsınız. Çıkardığım taşı görmek ister misin? Fındık kadar... Bak!”

Avni daha iyice açamadığı dumanlı gözleriyle doktorun elindeki yuvarlak şeye baktı, sonra biraz geride duran asistanla hemşireyi de süzerek güçlükle mırıldandı:

“Teşekkür ederim doktor... Öbür taş da böyle kocaman mı?”

Profesör Osman karşısındakinin ne dediğini anlamayarak iri camlı gözlüklerini arkasındakilere çevirdi. Genç asistan yatağa yaklaştı:

“Hangi taş?”

O zaman hastanın gözleri büyük bir korkuyla açıldı, karşısındaki üç beyaz gömlekliyi birer birer dolaştı, hırıltılı bir sesle sordu:

“İki taş olacaktı, doktor! Ocağına düştüm, birini içerde mi kodun yoksa?”

“Kim söyledi iki taş diye?”

“Kayseri'de söylediler. Röntgen öyle gösteriyormuş.”

Profesör ve asistanı filmlerin bulunduğu zarfı açtılar, pencerenin yanına gidip uzun uzun baktılar; biri baktıktan sonra elindekini ötekine veriyor, yeni aldığını gözden geçiriyordu. Odada çıt yoktu. Ara sıra iki doktor birbirlerine filmde bir şey gösteriyorlar, fakat tek söz söylemiyorlar. Nihayet Profesör Osman hastaya yaklaştı:

“Zannetmiyorum!” dedi, “Gerçi filmin orası biraz bulanik, ama Kayseri Hastanesi'nin röntgenine pek güvenilmez, bu taşın gölgesi düşmüş olacak. Belki sen de film çekilirken biraz kımıldadın... Ben böbrekte başka bir taşa rastlamadım. Hiç merak etme.”

Bundan sonraki günler, hatta haftalar, hatta aylar Avni Akbulut için yarı rüya halinde geçtiler. Sanki ameliyat gününde yapılan narkozdan hâlâ kurtulamamıştı. Doktorlar o gün filmleri alıp götürmüşler ve bir daha ortaya çıkarmamışlardı. Her gün birkaç kere yanına geliyorlar, “Nasılsın? Bir şikâyetin var mı?” diye soruyorlar, bazen hemşire pansuman yaparken bulunuyorlar, fakat ikinci taş meselesini hiç açmıyorlardı. Bu halde bir ay kadar yattıktan sonra —dikişler alınalı daha sekiz gün olmuştu— Avni'de tekrar sancılar başladı. Yeniden röntgenler, idrar tahlilleri, konsültasyonlar yapıldı. Profesör, “Senin bünyen taş yapmaya çok müsait, böbrekte gene kilsi bir teşekkül ihtimali var. Esaslı bir müdahale daha icap edecek galiba!” dedi.

Niğde'ye tekrar acele telgraflar çekildi, satılan bağın parası bu sefer yirmi günde geldi. İkinci ameliyat için Avni'yi masaya yatırdıkları zaman, eski nüfus memuru bir deri bir kemik kalmıştı. Gözleri bir şey seçemiyor, kulakları ugulduyor, sesi fısıltı halinde çıkıyordu. Yüzüne maskeyi koydukları zaman bu uykudan bir daha uyanamayacağını sanıyor, ama buna o kadar üzülmüyordu.

Ameliyat bir saate yakın sürdü. Doktor hem yarayı kesiyor, derinlere gidiyor, hemşirenin uzattığı makası, bıçağı, pensi alıyor, eğiliyor, doğruluyor, hem de bu aralık asistanıyla konuşuyordu:

“Bizim şu Ada’daki köşkün banyosuna ne renk fayans koydurayım, bir türlü karar veremedim. Mavi kasvetli olacak, pembe de yatak odasına uymuyor... En güzeli filizi ama, piyasada iyisi yok. Ne halt etmeli bilmem!”

Nihayet böbrekten leblebi kadar bir taş daha çıktı, fakat iki ay gibi kısa bir zamanda iki defa üst üste bıçak yiyen bu ufacık et parçası da artık canından bezmiş gibiydi: Taşı aldıkları yerde beliren ince bir kan sızıntısı bir türlü durmuyordu. Profesör Osman: “Ne yapacağız?” der gibi gözlüklerini asistanıyla hemşireye çevirdi. Beş dakikadan fazla beklediler, kan ne azalıyor ne çoğalıyor, hep aynı şekilde, hafif hafif sızıyordu. Hastanın zayıf vücudunda kımıldamalar başlamıştı. Birkaç dakika daha beklediler. Böbreği böyle kanar halde bırakarak yarayı kapamak, hastanın yüzde yüz ölümü demekti. Profesör, asistanıyla birkaç kelime konuştuktan sonra tekrar makaslarını, bıçaklarını eline aldı, böbreği etrafına bağlayan çeşit çeşit etleri, sinirleri kesti, inceli kalınlı damarları düğümledi, bir anda pörsümüş gibi gevşeyen bu morumsu et parçasını beyaz bir küvetin içine bıraktı, sonra yorgun bir sesle asistanına yarayı kapatıp dikmesini söyledi, alnında beliren terleri gömleğinin koluna silerek musluğa, ellerini yıkamaya gitti.

Avni Akbulut yatağında kendine gelip, ölmediğini, yalnız böbreğinin çıkarıldığını, artık bir tek, o da ameliyatlı böbrekle kaldığını öğrenince pek şaşırmadı, başını öte tarafa çevirip gözlerini kapadı. Haftalarca bu halde yattı. Artık iki günde bir uğrayan doktora, her gün pansumana gelen asistana da bir şey söylemiyor, bir şey sormuyordu. Yalnız günün birinde Profesör Osman yatağının kenarına oturup yalancıktan gülmeye çalışan bir yüzle, artık hastalığının tamamen iyi olmuş sayılabileceğini, tek böbrekle kalmanın öyle pek korkulacak bir şey olmadığını, çünkü insan bünyesinin böyle hallerde bütün dikkatini, bütün gayretini öteki böbreğe vererek onu adamakıllı kuvvetlendirdiğini ve artık

Avni için Niğde'ye dönüp istirahat etmekten ve hâlâ akmakta olan yarasını haftada iki defa doktora, hatta bir sıhhat memuruna pansuman ettirmekten başka bir iş kalmadığını söyleyince, hasta o fersiz gözlerini karşısındakinin yüzüne dikti, ağır ağır, fakat sarsılmaz bir sesle:

“Yok doktor” dedi, “beni bu halimle sokağa atamazsın. Gayrı sattırıp parasını getirtecek bağ, bahçe kalmadı, ama gene de beni bu halimde sokağa atamazsın. Ben bu halimde memlekete dönecek olursam, bana sokaktaki itler bile güler. Ya bu yara kapanır, dermanım yerine gelir, yürüye yürüye trene giderim, ya bu karyolada ölürüm. Çoluğun çocuğun başına bela olmam. Kolumdan tutup atsan bile kapının önünden bir adım gitmem, geleni geçeni başıma toplarım. İşte, kendin düşün artık.”

Bu sözlerden sonra hastanın gözlerini kapayıp başını öteye çevirdiğini gören doktor, sesini çıkarmadan odadan çıktı, gitti. Avni bir hafta kadar bekledi, her kapı açılışında yüreği oynuyor, “Acaba sokağa atarlar mı ki? Bu halde Niğde'ye, çoluğun çocuğun yanına nasıl varırım?” diye düşünüyor, pansumana gelen asistanla hemşirenin yüzlerine dikkat ve korkuyla bakıyordu. Ama onların kendisine karşı muameleleri değişmemişti. Hep aynı nazik dalgınlıkla sargılarını çözüyorlar, “Nasılsınız?” diye sorduktan sonra hep aynı şekilde, cevap beklemeden birbirleriyle konuşuyor ve odadan çıkıyorlardı...

Bir gün Profesör Osman, o zorla gülen yüzüyle odaya girdi. Hemşireyle asistan da arkasındaydı. Kırışık alnını yatağa doğru eğerek hastayı sıkı bir muayeneden geçirdi, birçok şeyler sordu, hâlâ kapanmayan yarayı kendi eliyle açtı, tabelayı ve ameliyattan sonra çekilen röntgen filmlerini asistanıyla birlikte bir daha gözden geçirdi, sonra Avni Akbulut'a dönerek:

“Hastalığın bu safhası talebe için çok enteresandır, sizi yarın fakülte hastanesine kaldıracağız!” dedi.$kitap$, 2914) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 4, $kitap$Cigara$kitap$, $kitap$Civik, yağmurlu bir havada Beyoğlu'nda yürüyordum. Vakit gece yarısına yaklaşmıştı. Sokaklarda sarhoşlar, barların önünde otomobiller vardı. Birkaç saçı boyalı kadın sık sık arkalarına bakarak çabuk adımlarla yürüyor, bir bekçiyle bir polis sokağın başında münakaşa ediyordu. Elektrikli ilanların önünden bir an aydınlanıp geçen iri, seyrek yağmur damlaları yere birer tükürük gibi düşüp yayılıyor, çamurlu asfaltı daha yapışkan bir hale getiriyordu.

Bir dörtyol ağzındaki genişçe bir meydanın kenarında dört beş çocuğun kavga ettiğini gördüm. Anaya avrada söven ince seslerin arasına acı bir vızıldama karışıyor, arada sırada keskin bir çığlık, boz renkli gökyüzüne doğru yükseliyordu. Biraz yaklaşınca, yalınayak, yırtık gömlekli, en büyüğü on yaşında kadar dört çocuğun, epeyden beri sürdüğü anlaşılan bir kavgayı bitirmek üzere olduklarını anladım. Biraz irice yapılı, fırlak dişli, kırmızı saçlı, çokbilmiş bakışh bir oğlan, kendisini kolundan tutup sürüklemeye çalışan bir çocukla birlikte uzaklaşıyor, bu arada ikide bir arkasına dönüp bakıyordu. Duvarın dibinde, kaldırımın çamurlarına düşüp dağılmış beş on gazetenin yanında duran korkunç derecede sarı yüzlü, ufak, kalkık burunlu bir çocuk, burnunu elinin tersine silerek ağlıyor ve yanında kalıp yerdeki gazeteleri toplamak isteyen arkadaşının:

“Haydi, sen de topla da, artık gidelim Kemal!” diye ısrar edişine kulak asmadan, suratına dökülen açık kahverengi saçlarını eliyle iterek, beş on adım kadar uzaklaşmış olan kırmızı saçlının arkasından, “Ben sana gösteririm, orospu evladı!” diye bağırıyordu. Kırmızı saçlı bunu duyunca kolundaki arkadaşını silkelediği gibi geri koştu, kor- Кидап büyümüş gözlerle kaçmak isteyen Kemali daha üç adım atmadan yakaladı, hiç telaş etmeden, sadece dişlerini sıkıp küfürler mırıldanarak, rastgele tokatlamaya başladı. Kurtulmak için çırpınan oğlan avaz avaz bağırıyor, yerden topladığı gazeteleri tekrar çamura fırlatan arkadaşı araya girip:

“Sen ona uyma, Esad ağabey, ben onu eve götürürüm!” diye kırmızı saçlıyı teskine uğraşıyor, Esad'ın arkadaşı ise canı sıkılmış bir halde ellerini pantolonunun ceplerine sokmuş, iki üç adım uzaktan seyrediyordu.

Sokaktan, yanlarında birer karı ile geçen insanlar bu gürültüye başlarını çevirip bakıyorlar, sonra gülüşerek yollarına gidiyorlardı. Yalnız, meyhanelerde çiçek satan topal bir Rus karısı bir dükkân camekânına dayanmış, iri gözlerle çocuklara bakıyordu. Yüzünde hem dehşet, hem meraka benzeyen garip bir gerilme vardı. Ben birkaç adım ilerleyerek çocukların arasına girdim, ikisini de yakalarından tutup ayırdım, sonra kırmızı saçlıya:

“Hadi bakalım, çek arabanı, utanmıyor musun?” diye sertçe söyledim. Esad beni bir an dikkatle süzdü. Yüzüme doğru kaçamak bir göz attı. Nedense gözüne kestirememiş olacak ki, ağır ve gururlu bir eda ile yavaş yavaş uzaklaştı, fakat dört beş adım gittikten sonra başını çevirerek:

“Söyleyin o piçe de ağzını tutsun!” dedi. Yeniden küfürlere başlamak üzere olan Kemal'i susturdum. Her tarafı 1slanmış olan gazeteleri toplamak için yere eğilen arkadaşına:

“Bırak çocuğum, artık onlar bir işe yaramaz. Kaç para ise ben vereyim!” dedim. Küçük Kemal benim bu teklifime en küçük bir alaka bile göstermedi. Sadece vizildayarak aglıyor, anlaşılmaz küfürler mırıldanıyordu.

“Gazeteler senin mi?” diye sordum.

İlk defa olarak yüzüme baktı, ama hiç görmeyen gözlerle baktığını ve bu sırada kafasının çok başka şeylerle dolu olduğunu derhal fark ettim. Sorduğumu tekrarlayınca başıyla “Evet!” diye işaret etti, hafifçe silkinerek yakasını elimden kurtardı, kenardaki dükkânın çıkıntılı köşesine dayanarak sessizce bekledi. Öteki çocuk yerdeki gazeteleri sayıyor; ikide birde gözlerini kaldırıp beni süzüyordu. Meydan tenhalaşmıştı. Yan sokaktaki bardan hafif bir dans müziği işitiliyor, Kemal ara sıra burnunu çekiyordu. Öteki doğruldu, inanmaz gözlerle yüzüme bakarak:

“Yedi gazete amuca, kırk iki kuruş eder!” dedi. Sonra, sanki cevabımdan korkarmış gibi başını arkadaşına çevirdi:

“Hadi Kemal, gidelim artık!” dedi.

Cebimden bir elli kuruş çıkarıp uzattım. “Kardeş misiniz?” diye sordum.

“Hayır, bir mahalleliyiz!”

“Nerede oturuyorsunuz?”

“Tophane'de!”

Parayı Kemal'in cebine koydu:

“Hadi be Kemal, aldık parayı işte... gidelim artık!..” diye ötekinin kolundan tuttu. Fakat Kemal şiddetle elini çekti, aynı vaziyette kaldı.

“Ne diye kavga ettiler? Gazete satmaktan mı?”

“Yok canım, Sulbiye yüzünden!”

“Sulbiye de kim?”

“Bizim mahallede. Önce Esad'ı dost tutuyordu. Sonra Kemal’e döndü. Öteki boyna kıza dayak atıyordu. Üç gün, beş gün, en sonunda kız Kemal'e kaçtı...”

“Esad buna mı kızdı?”

“Geçen akşam sinemanın arkasındaki arsada üst üste yakalamış. Kızın ağzını yüzünü paçavraya çevirdi, ama Kemal kaçmış. O günden beri arkasını kovalıyordu. Bir daha konuştuklarını görürsem bıçaklarım, diyor!”

Duvara dayanıp gözlerini sokağın çamuruna, sarı ışıkların aksettiği ve iri damlaların düşüp noktaladığı pis sulara diken Kemale baktım, kulağının dibinde anlatılanları hiç duymamış gibi hareketsiz duruyordu. Arkadaşı onu tekrar çekelemeye başladı:

“Hadisene be Kemal... ne bekliyorsun be! Gidelim be!” Kemal onu eliyle itti:

“Sen gideceksen git ulan! Bana karışma!”

Öteki bir an düşündü, sonra omuzlarını silkerek:

“Canın isterse!” dedi, yürüdü. Barın önünden geçerek yokuştan aşağıya doğru uzaklaştı.

Ben Kemal'e sokuldum, bir elli kuruş daha uzatarak:

“Hadi Kemal, bunu da al da git evine yat artık!” dedim.

O, parayı cebine koyduktan sonra tereddütle birkaç adım attı. Sonra kaldırımın kenarında aynı şekilde dalgın, durup beklemeye başladı.

Vakit gece yarısını çoktan geçmişti. Yağmurda adamakıllı ıslanmıştım. Çocuğun yanından uzaklaştım, karşı kaldırıma vardığım zaman, yan sokaktan gelen dans müziği sesleri kuvvetlendi. Başımı çevirince, barın ışıklı kapısı açılıp dışarıya iki sarhoş delikanlının çıktığını gördüm, birbirlerine yaslanarak sallana sallana caddeye doğru yürüdüler.

Kemal hâlâ köşede duruyor, fakat barın kapısına dikkatle bakıyordu. Sarhoşlar uzaklaşır uzaklaşmaz oraya koştu, yere eğildi, biraz evvel çıkanların attığı bir cıgara izmaritini alıp eliyle çamurunu temizleyerek ağzına götürdü, sıkı sıkı birkaç nefes çekti, gözlerinin parladığını uzaktan görüyordum. Hızlı adımlarla benim tarafıma yürüyor, ama benim oradan kendisine baktığımı herhalde görmüyordu. Önümden geçerken eğildim, yavaşça kolunu tutarak:

“Ne o, Kemal?” dedim. “Bu yaşta cıgara mı içiyorsun?”

Yüzüme şöyle yandan bir baktı, kolunu kurtardı, sonra beni şiddetle bir kenara itip:

“Hastir ulan!” dedi, hızlı hızlı çektiği cıgaranın dumanını sert sert üfledi; gergin, çabuk adımlarla ve çıplak tabanlarının izini kaldırımın çamurlu asfaltında bırakarak, Beyoğlu'nun ışıklı, tenha sokaklarından birine daldı, kayboldu.$kitap$, 585) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 5, $kitap$Millet Yutmuyor$kitap$, $kitap$Büyük şehirlerimizden birinin parkında her sene kurulan bir panayırda çeşit çeşit eğlence yerlerinin arasında geziyordum. Koskocaman dönme dolaplar, atlı karıncalar, esrarlı mağaralar, motosikletle dolaşılan ölüm silindirleri, bira, şarap büfeleri, nişan atma yerleri, türlü türlü piyangolar, vücutsuz başlar, elli santimlik cüceler, görülmemiş varyeteler, altı ayaklı danalar, burnuna kadar bütün vücudu kıllı yaradılış cilveleri, güldüren aynalar insanı önlerinde durmaya, içeri girmeye zorluyordu. Her salaşın önünde, kâh iskemle üstünde, kâh kerevete çıkarak bağıran sırmalı fistanlı, kafkas elbiseli, sarıklı, silindir şapkalı, kalpaklı, fesli kadınlar, erkekler, çocuklar cırlak sesleriyle sanki yolu kapıyordu.

Meşin bir topa vurarak pazı kuvveti denenen bir yerde durmuş, gerile gerile yumruk savuran, sonra sırıtarak ibrenin kaça kadar çıktığına bakan delikanlıları seyrediyordum. Arkamdan doğru kalın, çatlak, hatta biraz da bıkkın bir sesin durmadan homurdandığını fark ettim:

“Haydi bayanlar, baylar!.. Görülmemiş numaralar burada. Bu panayırın en büyük hünerleri içerde. Milli oyunlar, modern danslar, ağlatıcı dramlar, güldürücü komediler... İspiritizma, manyatizma, illüzyonizma numaraları... Dünyanın en büyük kadın ve erkek artistleri içerde... Görmeden geçmeyin!”

Başımı çevirip bakınca, birkaç akşam evvel uğradığım külüstür bir salaş tiyatrosunun önünde olduğumu fark ettim. İçerden yorgun bir davulla cızırtılı bir klarnetin birbirine uymayan gürültüsü geliyordu. Salaşın önündeki kocaman bir levhada, lüzumundan fazla acemice çizilip boyanmış yarı çıplak bir kadın resmi, tek ayağının başparmağı üstünde güya dans ediyordu.

Geçen gün gittiğim için içerdeki harika numaraların ne olduğunu biliyordum: Öksürüklü, sıska bir kız, parçalanmış mantar ayakkabılarını tozlu tahtalara vurup boyalı saçlarını uçurarak aklınca Lakonga yapıyor, arkasından kırk yaşlarında altın dişli bir orospu eskisi Sepetçioğlu oyununu kepaze ediyor, daha sonra da şivesi bozuk, ayağı yemenili, pantolonu dizlerinden ve kıçından yamalı geveze bir adam, siyah bir gözlük takarak, hokkabazlık numaraları diye, ucuz eğlence kitaplarına geçmiş iplik yutma, yumurta saklama hünerleri gösteriyordu. Kırılacakmış gibi sallanıp gıcırdayan tahta iskemlelerin üzerinde bu zavallı marifetleri gördükten sonra insan, verdiği paraya bile acıyamayarak dışarı çıkıyor, bir daha buranın önünden geçerken yüzünü isteksiz bir gülüşle buruşturuyordu.

Gişede oturup bir türlü gelmeyen müşterileri bekleyen patron başını dışarı uzattı, bir an sesini keser gibi olan çığırtkana:

“Bağırsana bel” diye ihtar etti.

Öteki, gişedekine yandan bir göz attı.

“Millet artık yutmuyor!” dedi, fakat sonra avazı çıktığı kadar haykırarak:

“Haydi baylar, bayanlar! Böylesini başka yerde göremezsiniz! Panayırın tek incisi, görülmemiş harikalar meşheri...”

Sonra yarı kendisine, yarı gişedekine hitap eder gibi yavaş bir sesle devam etti:

“Sahiden böylesini başka yerde göremezler... Bir giren bir daha kapıya bile sokulmuyor. Çıkarken bizi sopayla dövmediklerine şükür!”

Tekrar yüksek sesle:

“Estetik danslar... İlmin sırrına eremediği en son keşif hokkabazlıklar... Eşine rastlanmayan Şark oyunları... Türk sazının bayıltıcı nağmeleriyle süslenen, ses kraliçelerinin okuduğu şarkılarla bezenen, firavunlar diyarı, ehramlar ülkesi, harikalar dünyasından Şark'a koşan sonsuz aşkların yakıcı güneşinin cehenneme çevirdiği, heyecandan azamet, sevgiden ıstırap, inkisardan azap toplayan büyük memleket dram komedisi... Buyurun, bir bakin, beğenmeyenin parası geri verilecek.”

Yoldan geçenler bu gürültüye sırıtarak bakıyorlar, ama hiç duraklamadan yürüyüp gidiyorlardı. Bütün gayretinin, gırtlağını yırtarcasına bağırmalarının, geçenlerin yakasına sarılacakmış gibi ellerini uzatmalarının bir fayda vermediğini gören çığırtkan, bitkin bir halde gişedeki patrona dönerek:

“Yutmuyorlar usta, yutmuyorlar!..” diye homurdandı. “Pılıyı pırtıyı toplayıp dükkânı kapatmaktan başka çare yok!”

Öteki bir an gözlerini dikip düşündü, sonra:

“Ulan o zaman ne halt ederiz?.. Topumuz sürünürüz be... Bir ümidimiz bu panayırdaydı! Ne diye başka yerlere gidiyorlar da bize gelmiyorlar?.. Sen bağır!” dedi.

“Başka yerlerde görülecek şey var da ondan, usta... Millet avanak değil...”

“Kızlardan birini dışarı çağır da kendini göstersin bari!”

“Aman usta, bu modası geçmiş mallarla adam kandıramayız. O kaknemleri bir gören bir kurşun atımı uzağa kaçar... İçerde ne olduğunu bilmeden giren olursa ne nimet...”

Davulla klarnet, birdenbire gırtlaklarına basılmış gibi, seslerini yükseltiler, müthiş bir gürültü kapıdaki basma ı (Erm.) Sıska, kuru, yaşlı kadın. 63 perdenin arkasından, sanki etraftaki satıcıların, salaşçıların bağırışlarını boğmak ister gibi son ve ümitsiz bir gayretle, sokağa yayıldı.

Kapıdaki çığırtkan ise ne söylerse söylesin, ne yalan atarsa atsın, ne kadar çırpınırsa çırpınsın bir faydası olmayacağını, bu oyunu bir kere gafletle seyredenlerin bir daha aynı tuzağa düşmeyeceğini, bütün panayır halkının bu hileyi öğrenmesine yetecek kadar zaman geçtiği için artık hiçbir ümit kalmadığını bildiği halde nankör işine devam ediyor; bir kere başlanmış olan bu çıkmaz oyunu, binde bir ümitle de olsa devam ettirmenin, yarıda kesip karanlık bir boşluğa doğru yürümekten daha ehven olduğunu düşünerek, dermansız, boğuk sesine yeni bir hız vermeye çalışıyor:

“Başka yerlerin reklamına aldanmayın... Sanatın, ilmin, hünerin göklere çıktığı yer burası! Baylar, bayanlar, teşrif buyurun!..” diye sağına soluna yalvarıyordu.$kitap$, 478) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 6, $kitap$Bahtiyar Köpek$kitap$, $kitap$Niçin hep acı şeyler yazayım? Dostlar, yufka yürekli dostlar bundan hoşlanmıyorlar. “Hep kötü, sakat şeyleri mi göreceksin?” diyorlar. “Hep açlardan, çıplaklardan, dertlilerden mi bahsedeceksin? Geceleri gazete satıp izmarit toplayan serseri çocuklardan; bir karış toprak, bir bakraç su için birbirlerini öldürenlerden; cezaevlerinde ruhları kemirile kemirile eriyip gidenlerden; doktor bulamayanlardan; hakkını alamayanlardan başka yazacak şeyler, iyi, güzel şeyler kalmadı mı? Niçin yazılarındaki bütün insanların benzi soluk, yüreği kederli? Bu memlekette yüzü gülen, bahtiyar insan yok mu?”

Hiç olmaz olur mu? Arayıp, bulup görmek lazım. Bunun için de kenarı köşeyi araştırmak istemez. Her şey apaçık ortada, göz önünde. Sade güler yüzlü, bahtiyar insanlar değil, bahtiyar köpekler bile var. Ben de karar verdim, bu sefer açlıktan, ıstıraptan, nefretten değil... rahattan, tokluktan, sevgiden bahsedeceğim.

Oturduğum semtin sokakları geniş ve asfalt. Her biri bir fakir çocuğun liseyi bitirinceye kadar okumasına yetecek masraflarla yetiştirilen bodur çamlar, caddeye gölge vermese bile güzellik veriyor. Sabahları yaya kaldırımında şık giyinmiş genç anneler, renk renk çocuk arabalarında al yanaklı, gürbüz, iyi beslenmekten yüzlerine bön bir rahatlık ifadesi gelmiş çocukları gezdirirler. Çeşitli oyuncaklarını ipekli örtülerinin üstüne seren, bir eliyle çıngırağını sallarken ötekiyle uzun bir düdüğü ağzına götüren bebeklerin yanında, bukleli saçlarını savura savura annelerine bir şeyler anlatan biraz daha büyücek çocuklar yürür. Ara sıra genç annelerin birkaçı yan yana gelir, tatlı tatlı konuşur ve çocuklara bakalak olmak işini, dört beş adım gerilerden gelen temiz kıyafetli beslemeye bırakırlar. Yolun kenarındaki küçük parkın kum bahçesinde miniminiler kovaları, kürekleri ile saraylar, nehirler halk eder sonra bir yumrukta yıkarlar. Bir kenardaki kanepede beyaz başlıklı bir mürebbiye yabancı dille bir kitap okur. Başörtülü bir hanım, ağlayan torununu avutur, başka bir kanepede üç dört şirin anne yün örüp ahbap çekiştirir. Her şey aydınlık, her şey rahattır. Yalnız hepsinin yüzünde garip bir can sıkıntısı ifadesi vardır. Elle tutulamayacak kadar ince, asla yırtılmayacak kadar sağlam bir ağ halinde onları saran bu can sıkıntısı, biraz dikkat edince, kahkahalarda boş bir çınlama, gözlerde soğuk bir alakasızlık halinde kendini gösterir. Söyleyen de, dinleyen de o anda başka bir şey düşünüyor gibidir, halbuki hiçbir şey düşünmezler. Ama bundan şikâyetçi değildirler, hatta canları sıkıldığının bile farkında değildirler. Boş da olsa gülerler ve hallerinden memnun olmasalar da, hayatlarında bir değişiklik istemezler.

Yakası kapalı kahverengi çuha elbisesinden bir odacı, bir kavas,? yahut kibar bir evde uşak olduğu anlaşılan genç, iriyarı, yakışıklı bir adam bu caddede her sabah küçük bir köpek gezdirir. Açık kahverengi tüyleriyle uzun kulakları yerlere kadar sarkan ve yüksekliği bir karıştan fazla olmayan köpek, meşin tasmasına bağlı yine meşinden örme bir yuların arkasından tıpış tıpış gider. Adam yürüyüşünü köpeğinkine uydurmuştur. O biraz duraklayacak olsa kendisi de bekler. Köpeğin keyfi yerine gelip tekrar yürümeye başlayınca o da yürür.

Serince havalarda köpeğin üzerinde kenarları lacivert şeritli kahverengi çuhadan güzel bir hırka vardır. Hayvanın dört bacağından geçip karnında düğmelenen ve sırtında kalip gibi yapışmasına bakınca usta bir terzi elinden çıktığı anlaşılan bu hırka pırıl pırıl fırçalanmıştır. Köpeğin tüyleri de güneşte tertemiz parlar.

Hayvan, masum bir ihtiyacını gidermek için yolun kenarındaki ağaçlardan birinin dibine sokulunca, on dönüm tarlayı bir günde yorulmadan çapalayacak kadar kuvvetli görünen uşak, yahut odacı, yahut kavas, efendisinin köpeği işini bitirinceye kadar hürmetle bekler. Sonra yine ağır ağır yollarına giderler. Bu hırkalı köpek, yoldan geçen başka köpeklerin hırlamasına cevap vermez; hatta sahibi tarafından tasması çözülmüş irice bir köpek dövüşmek için bağıra bağıra yanına sokulsa, üstüne atılmaya kalksa bile, o aldırmadan yoluna gider. Onun yerine uşak işe karışır: Bağırır, tekme savurur. Saldıran köpekler birkaç tane olursa efendisinin köpeğini kucağına alır, hırkasında, tüylerinde tozlanmış, kirlenmiş yerleri siler. Bu sırada gözlerinde hiç saklayamadığı bir korku vardır: Köpek her tehlikeden uzak olduğuna emin, aşağıya doğru bakar, yalanır, uzun tüylü kuyruğunu oynatırken, uşak acaba hayvana bir şey oldu mu diye telaş içinde onun her tarafını yoklar.

Köpeği gezdiren bu adamı bir gün kasapta gördüm. Sıra sıra asılmış kuzuların içine bakıyordu. Nihayet bir ciğer takımı beğendi:

“Şunu tart!” dedi. Parayı sayarken kasapla ahbaplığa başladı: “Ne diye kuzunun karaciğerini ayrı satmazsınız, aklim ermez. Bizim köpek akciğer, yürek filan yemiyor. Karaciğeri de güzelce pişiririz de ondan sonra önüne koruz. İçine bir lokma akciğer katsak ağzını sürmez, olduğu gibi bırakır. Midesine dokunuyormuş. Geçende muayeneye gelen baytar söyledi... Hayvan, ama aklı eriyor, köftesine biraz sığır eti karışsa onu bile anlıyor. Allah'ın işine akıl ermez ki...”

Sonra bütün takımı sarmak üzere olan çırağa döndü:

“Duymadın mı be! Hepsini sarma. Karaciğeri ayır, ver... Öbürlerini at bir kenara!”

Paketini alıp çıktı...

Başka bir gün bu uşağı geniş, çiçekli bir bahçenin kapısı önünde, kucağında sıcak, yumuşak bir battaniye tutarken gördüm. Kocaman bir otomobile binmek üzereydi. Kucağındaki şeyin kımıldadığını, içinden sesler geldiğini fark edince dayanamadım, sokulup sordum:

“Ne o? Köpeğe bir şey mi oldu?”

Uşak beni şöyle bir süzdü:

“Yok, elhamdülillah bir şeysi yok!.. Bugün üç beş kere öksürdü. Baharları hep olur, ama hanım telaş etti. Hayvan hastanesine götürüp bir baktıracağım” dedi.

Sonra hayvanı bir yere çarptırmamak için dikkat ederek otomobile bindi. Koskocaman araba hızla uzaklaştı...

Geçen gün bu uşağı aynı geniş bahçeye girerken gördüm. Bu sefer ince burunlu, beyaz tüylü bir köpeğin ipini tutmuştu. Yanında kıyafeti kendine benzeyen başka biri daha vardı. Yine merak ettim:

“Ne oldu?.. Köpeği değiştirdiniz mi?” diye sordum.

Adam beni süzdü; geçenlerde köpeğin hastalığını soran meraklı olduğumu hatırlamadı, ama cevapsız bırakmadı:

“Hiç değiştirilir mi?” dedi. “İçerde, kulübesinde, bak sesi geliyor!”

Büyük köşkün biraz ötesinde, bahçıvan odası büyüklügünde, filizi boyalı şık bir kulübeden sahiden kesik kesik havlamalar geliyordu.

“Nasıl oldu” dedim, “sizin köpek havlamazdı

“Eh, şimdi kızgınlık zamanı... Dişi istiyor!” diye cevap verdi. Sonra yanındakinin yüzüne bakıp gülümsedi: “Nefis bu, isteyince hayvan da olsa kendine hükmedemiyor. İyice huysuzlandı. Hanımefendi hemen otomobili baytara koşturdu. Ama dedim ya, derdi buymuş... Hani bizimkine layığı- nı bulmak da kolay olmadı. Hanımefendi soysuz köpekle istemem, huyu bozulur, dedi. Bütün köşkleri dolaştım, ona göresini buluncaya kadar canım çıktı...” İpini elinde tuttubu uzun beyaz tüylü, ince burunlu köpeği yanına çekerek devam etti: “Ama bak! Kendisine layık, soylu bir hayvan. Duruşu bile kibar. Bizim beyefendi, arkadaşın beyefendisiyle konuştular, münasip gördüler. Bir ben oraya götüreceğim, bir o bize getirecek.”

Parmaklıklı bahçe kapısını dirseğiyle itti, arkadaşına:

“Gel bakalım, birbirlerinden hazzedecekler mi?” dedi. Nazlı bir gelin gibi süzüle süzüle yürüyen saçaklı, beyaz köpekle beraber içeri girdiler.

Ah, ben hayvanları çok severim. Bütün canlı mahlukları, hayatı, güzelliği, saadeti severim. Bahtiyar bir köpek bile benim içimi sevinçle dolduruyor. Ben karanlık şeylerden bahsetmek için dünyaya gelmemişim. İçim tatlı, sıcak, neşeli şeyler anlatmak isteğiyle yanıyor.

Hele cümle âlem bu köpeğin onda biri kadar rahata kavuşsun, bakın ben bir daha acı şeylerden söz açar mıyım!$kitap$, 670) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 7, $kitap$Çilli$kitap$, $kitap$Sıcak ve boğucu bir gündü. Kan ter içinde gece yarılarına kadar boş laf dinlediğim bir ahbabın evinden çıkmış, ağır ağır Kordon'da yürüyordum. İzmir'in gündüzlerinden beter olan bu yapışkan, ıslak gecelerinde deniz, serinlik değil, sadece buğu halinde etrafa yayılan bir yosun ve pislik kokusu verir. Yol tenhaydı. Birbirinin içine girmiş gibi karmakarışık, sahile yaslanan irili ufaklı yelken gemilerinin direkleri kuru ağaç dalları gibi hafif hafif kımıldıyor, teknelerin içinden ara sıra Giritli kayıkçıların Rumca konuşmaları duyuluyordu. Biraz daha ilerde vapur iskelesinin yakınlarında tek tük hammallar ile arabacıları yerlerinde uyuyan bir iki fayton vardı. Bunların ötesinde bir binanın ikinci kat pencerelerinden sokağın kaldırımlarına parlak ışıklar ve kötü bir dans müziği dökülüyordu. Bu rıhtımda dört beş tanesi sıra sıra dizilmiş olan barlardan birinin önündeyiz. Belki bu saate kadar kaldığım evdeki ipe sapa gelmez gevezeliklerin uyuşturucu tesirinden kurtulmak, bir şeyler, kirli veya temiz, ama herhalde hareketli bir şeyler görmek için, fakat kendi kendime, “Bu sıcakta soğuk bir şey içeyim” bahanesini ileri sürerek, bu gemici barının dar, taş merdiveninden yukarı çıkmaya başladım.

Bütün masalar dolu değildi. Ama dört beş yerde öbek öbek kalabalık gruplar vardı. Cazın bulunduğu yere yakın bir masada beş altı tane, tuvaletleri de yüzlerinin yorgun ifadesi kadar pörsümüş kız oturuyordu. Müşteriler birbirlerine hiç uymayan çeşittendi. Direklerin arkasında loş bir köşeye çekilmiş olan birkaç genç, herhalde ellerine nasılsa biraz para geçmiş birkaç bekâr memur, iki kişiye bir bira içip, dans başlayınca kadınların bulunduğu masaya doğru koşmakla bu gece müthiş hovardalık ettiklerini sanıyorlardı. Daha ortalama bir masada dört beş Marmarisli gemici, süngercilikten kazandıkları parayla aldıkları motörün son seferinde ellerine geçeni, biri Rum, biri Türk iki şişman kadına üst üste bool’! ismarlayarak tüketmeye uğraşıyorlardı. Yukarı kat localarından birinde kır saçlı eski bir hovarda, bar sahibi ile ahbaplığına dayanarak üç kadını birden etrafına oturtmuş, az masrafla son çağlarının esaslı bir zevk gecesini yaratmaya uğraşıyordu. Smokininin kolları yıpranmış kirli gömlekli ve kirli tırnaklı bir garson, masama yaslanarak ne istediğimi sordu. Bir bira söyledim ve bu sırada başlamış olan dansı seyre koyuldum.

Okumuş yazmış olanla kara cahili, kibar terbiye görmüş olanla ömrünü ekmek parası ardında ve denizde harcarken terbiyeye vakti kalmamış olanı, iyi ile kötüyü aynı hale, aynı tek biçime sokan sarhoşluğun o ilerlemiş haddi, bütün erkeklerin suratında yılışık, şehvetli, ama tamamen ruhsuz bir maske halinde sırıtıyordu. Sarhoş olsun olmasın bütün kadınların yüzlerinde, hareketlerinde ise “Aman Yarabbi, ne zaman bitecek!” diyen bir ifade vardı ve bununla bu geceyi değil, bu hayatlarını da değil, her şeyi, ama her şeyi kastettikleri besbelliydi. Bu akşam mümkün olduğu kadar çok para bıraktırmak vazifesini üstüne aldığı erkeğin yüzüne meslek icabı, fakat lüzumsuz bir gülüşle bakan kadın, adamın biraz fazlaca sarılması, yahut sakalları fırlamış terli suratını yanağına yapıştırmak istemesi üzerine, derhal kuyruğu çekilmiş bir kedi halini alıyor, herifi iki eliyle birden itiyor, sonra fazla kızdırıp müşteri kaybetmemek için de hemen sırnaşmaya başlıyordu. Bütün bu değişmeler o kadar çabuk oluyor, o kadar keskin hatlarla birbirinden ayrılabiliyordu ki, bunlarda insan hislerinin değişmelerini aramak saçmaydı.

İçimde tuhaf bir ezilmeyle başımı başka taraflara çevirdigim zaman; bar kadınlarının masasında tek başına oturan, siyah kadife tuvaletli, bütün sırtı, omuzları ve aşağı yukarı bütün göğsü açık sarışın bir kızın dikkatle bana baktığını gördüm. Yüzü o anda bana pek yabancı gelmedi. Fakat buralardaki kadınlar zamanla o kadar birbirlerine benzer oluyorlar ki, ben de “Herhalde bir yerde görmüş olacağım, yahut benzetiyorum!” dedim ve bunun üzerinde fazla durmadım. Yalnız dans etmek için sıra bekleyen bu kadar delikanlı varken onun masada oturması tuhafıma gitti. Öyle pek çirkin değildi, sonra gecenin bu saatinde erkekler sarılıp ortada dönecekleri kadınların yüzlerine bakmıyorlar, sadece ellerinin dokunacağı bir çıplak et ve burunlarını dolduracak keskin bir kadın kokusu arıyorlardı. Kadının gözlerini hiç çevirmeden bana bakmasından adeta rahatsız oldum. Başımı tekrar dans edenlere çevirince, düz siyah saçları yüzüne dökülmüş, gözleri sarhoşluktan yarı kapalı, zayıf bir kadınla kırk yaşlarında ciğer gibi kırmızı suratlı bir gemicinin tokatlaştıklarını gördüm. Adamın usturayla kazınmış başının derisi ve bir tarafı uzun, bir tarafı kısa olan, sigaradan sararmış kır bıyıkları bile hırsından titriyordu. Bir garson onları ayırmaya uğraşırken yanımda başka bir garson belirdi. Kulağıma doğru ahbapça eğilerek kaşlarıyla tek başına masada oturan kadını işaret etti:

“Bayan masanıza gelmek istiyor” dedi.

“Aman aslanım, benim öyle yağlı müşterilerden olmadıgımı bilirsin!”

“Hayır, sizinle bir şey konuşacakmış!”

“Allah Allah, buyursun!”

Garson o tarafa bakıp, başıyla kadını çağırdı. Ben de yüzüme, buna razı olduğumu anlatmak isteyen bir ifade vermeye çalışarak o tarafa baktım. Kadın yerinden kalktı, o zaman çok sarhoş olduğunu anladım. Masalara, iskemlelere ve salonda bir baştan bir başa sıralanmış olan direklere tutunarak yürüyor ve güçlükle ayakta duruyordu. Garsonun çektiği iskemleye yığıldı. Başı önünde, biraz durduktan sonra gözlerini bana çevirdi, dikkatle baktı. Bu bakışlarda, çok sarhoş bir insanın bir parça olsun aklını başına toplayabilmek için sarf ettiği o müthiş gayretten başka bir şey görmedim. Yalnız, yüzüne yakından baktığım zaman, onun bu biraz yukarıya kalkık burnunu, çekik ve Tatarımsı gözlerini, hele o burnuyla gözlerinin altına doğru yayılan kırmızımtırak çilleri muhakkak tanıdığımı anladım. Ama nereden tanıyorum, diye yine kendimi zorlamadım. Kadın susuyor, hep ofaydasız gayretle yüzünün adalelerini oynatıyordu. Bir şey söylemiş olmak için:

“Niçin dans etmiyorsunuz?” dedim.

Eliyle “Haydi be!” der gibi bir işaret yaptı, sonra birdenbire ayağa kalkmak ister gibi toparlandı. Sarhoşluğu hiç belli olmayan bir sesle:

“Beni tanımadın mı Hoca?” dedi.

O zaman birdenbire bir tuhaf olduğumu hissettim. Sırtımdan sıtma titremesine benzeyen bir ürperme geçti.

“Kız” dedim. “Kız... sen...”

“Evet. Ben! Ben...” dedi. “Nigâr... Aydın'da...”

Çok pencereli, çok aydınlık bir sınıf. Çok aydınlık yüzlü çocuklar ve orta sıraların en önünde oturan iki örgü saçlı, çilli bir küçük kız çocuğu gözlerimin önünde birdenbire canlanıverdi. Ben onlara Almanca okutuyordum. Eskişehirli bir tren memurunun çocuğu olan bu haşarı kız, bu yabancı kelimeleri ve kaideleri herkesten önce kavrıyor, ezberliyor, ayağa kalktığı zaman, “Ah, bunlar da bir şey mi sanki! Ben daha neler öğrenebilirim!” diyen yarı alaycı bir gülüşle insanın yüzüne bakıyordu. Zil çalar çalmaz yerinden fırlayıp beni elimden tutar, “Hoca, haydi voleybol oynayalım” diye bahçeye sürükler ve o kısacık boyuyla topu ok gibi filenin öbür tarafına fırlatırdı. On iki yaşlarında ya var ya yoktu. Ateş gibi, her hareketinden hayat fışkıran bir çocuktu. Bütün bunlar kaç sene önceydi? Şöyle bir hesapladım. On dört sene olmuş. Ama onun yüzüne baktıkça artık o güçlükle kendini toparlayan sarhoş kadını değil, benim olduğu kadar bütün mektebin, hocaların ve arkadaşlarının sevgilisi olan küçük “Cilli” yi görüyordum. Sanki hiç değişmemişti. O burun, o gözler, o altın sarısı saçlar ve o kızıl çiller.

Akla ilk gelen o boş, o yersiz şeyi sormamak, “Kızım, nasıl oldu da buralara düştün?” dememek için kendimi zorladım. Aydınlık sınıfımızda olduğu gibi, gülmemek için kaşlarımı çatmaya çalışarak, yüzüne baktım ve bekledim. O zaman o, benim farkında olmadan beklediğim şeyi söyledi:

“Hoca, hiç değişmemişsiniz! Bana hep eskisi gibi bakıyorsunuz!” dedi.

“Öylesin Nigâr!”

“Değilim Hoca!”

Bunu der demez sahiden yüzü değişti. Bizi bir anda on dört sene önceye götüren o yakınlığın yavaş yavaş kaybolduğunu hissettim ve çok üzüldüm. Nigâr çıplak kolunu masaya, başını omzuma dayayarak mırıldandı:

“Başınızı ağrıtacak değilim Hoca, sizi görünce hemen tanıdım. Ama bir derdim olmasaydı size kendimi tanıtmazdım. Mademki yüzüme baktığınız halde Cilli’yi tanımadınız...”

Başını omzumdan çekti, göğsüyle masaya yaslandı. Damdan düşer gibi:

“Bir çocuğum var da ondan size geldiml” dedi.

Ne demek istediğini iyice anlamadığım halde, pek anlayışlı görünmek isteyen bir tebessümle, “Devam etl” der gibi başımı salladım.

Çilli, “Bakın size anlatayım...” diye kopuk kopuk ciimleler, yarısı ağzından çıkmadan dağılan kelimelerle ve adeta başka birinin hayatından bahsediyormuş kadar kayıtsız, şunları söyledi:

Babası onu ortamektebi bitirir bitirmez, daha on beş yaşındayken, istasyonda şef muavini olan kırk beşlik birine vermiş. Nigâr: “Ne yapayım, oturacaktım herifle! Bu kadar sene de oturdum zaten. Ama adam ellisinden sonra rakıya vurdu. Başkalarının da sarhoş kocaları var diyeceksin. Ama çocukları da var. Onlarla avunuyorlar. Bizimkindeyse çocuk yapacak hal de yoktu. Üstelik bir de kıskanç! Bizim sınıftan Buldanlı bir Kemal vardı ya, o, o zaman tıbbiyede okuyordu. Şimdi doktor. Eşek. Hani güzel bir çocuktu. Mektepteyken beni bisikletine bindirir gezdirirdi. İşte o, tatilde Aydın'a gelmiş, parkta gördüm. Mektebi hatırladım. Ayol bize gelsene, dedim. Evi de tarif ettim. Hemen bizim ihtiyara yetiştirmişler. Meyhaneden kalkıp benimle kavga etmeye eve gelmiş. Hiç de bu kadar erken sökün etmezdi diye şaştım kaldım. Ben daha ağız açmadan bir küfürdür başladı: “Parklarda delikanlılarla konuşmuşsun! Benim bu memlekette namusum var, kaltak!” diye üstüme yürüdü. Bende de artık sabır taşmış. “Herif senin neyin var bilmem, ama neyin yok pek iyi biliyorum. Yeter artık sünepe kahrı çektiğim! deyivermişim.

“Sen misin diyen! Herif kapı arkasından şemsiyesini kaptığı gibi başıma gözüme vurmaya başladı. Bu sırada Kemal de gelmez mi? Halimizi görünce hemen gitmeye kalktı. Ben arkasından bağırdım. Ne bileyim ben, cahillik işte: “Gitme Kemal” dedim, “senin yüzünden başıma bunlar geldi,” Bizim ihtiyar işte bu lafa yapıştı. Beni bütün Aydın'a rüsva etti. Kemal'le bir geçmişimiz olmadığına kimseyi inandıramadım. Aman Hoca, siz bilirsiniz, ben delibozuk bir kızım. O herifle yedi sene nasıl oturdum, şaşıyorum. Dedim ya, cahillik. Bu da cahillik. Kan başıma çıkıverdi. Kapıyı suratına kapadığım gibi çıktım gittim. Ama ortada ne Kemal var ne bir şey. Ben arkasından bağırırken o sıvışmış. Akşam da Buldan'a gitmiş. Bu halde baba evine de gidemem. Zaten laftan bıkmıştım. Orda da oturup gık dediğim bu muameleleri yeni baştan görecek değilim. O gece bir ahbap evinde yattım. Ertesi gün evden eşyalarımı aldırdım, bileziklerimi sattım, İzmir'e geldim. Sizin anlayacağınız İzmir'den de üç beş gün sonra buraya geldim. Ama bu üç sene evvelki gelişim. O zaman altı ay çalıştım. Her şeye boş verdim. Ne olacak? Bir can değil mi? İnsan evde de yaşar, barda da yaşar. Ama günün birinde bizim Kemal bir sürü arkadaşıyla beraber bara gelmez mi? Beni görür görmez bir masama koşsun, bir ağlasın, bir dövünsün! “Ah, sen benim yüzümden buralara düştün. Bu mesuliyet beni mahvediyor falan, hep sarhoş ağzı. Ama insanın canı inanmak istiyor işte. “Ben seni burada bırakmam, yürü gideceğiz, beraber yaşayacağız. Nikâh edeceğim!” deyince kandım. Bar sahibiyle hesabımı kestim. Zaten alacaklıydım. Hepsini bağışladım. Hır çıkarmadan bıraktılar. İstanbul'a gittik. Beş altı ay oturduk. Babamdan izin çıkarsa nikâh edeceğim!” deyip dururdu. Canım, keyfine kalmış bir şey, ister etsin ister etmesin, viz gelir. Ama günün birinde baktım gebeyim. “Hemen çocuğu aldır! dedi. “Ne lüzumu var’ diyecek oldum. “Olmaz, olmaz! Nikâhsızken çocuk istemem” dedi. Baktım asıl korkusu, çocuk olursa balta olurum diye. Bana namus numarası yapıyor. Bir gözümden düştü, bir gözümden düştü! Böyle budala yerine koymuyorlar mı, işte insana asıl o dokunuyor. Peki!” dedim. “Sen üzülme! Ben İzmir'e giderim, tanıdık doktor var, masrafsız, gürültüsüz aldırırım!’ Bindim vapura geldim. Hemen bara yerleştim. Beş on kuruş kazandım. Sekiz ay oluyor çocuğu doğurdum. Görme, nurtopu gibi bir oğlan, Hoca. Bir kadın tuttum, o bakıyor. Süt veriyor, biz burda her akşam sarhoşuz. Sarhoş sütü çocuğa yaramazmış. Elin bakması ana gibi olmuyor, ama ne yaparsın. Kemal adresimi bilmiyor. Mektebi var gelemiyor da. Gelmek istediği de şüpheli ya zaten.

“Ne diyecektim? Cocuk bu yaslarda otellerde sefil oluyor. Sizi görünce aklıma geldi. Ankara'da bildiğiniz çoktur. Orada bir çocuk yuvası varmış. Oraya yerleştiremez misiniz? İki yaşına gelsin, alırım. İsteseler bırakmam! Ama böyle kucak çocuğu olmaktan bir çıksın!”

“Elimden geleni yaparım çocuğum!” dedim. “Ama babasına neden haber vermiyorsun?”

Belki de anlattığı şeylerin tesiriyle sarhoşluğu bir hayli azalmış olan Çilli, gözlerini adeta hiddetle üstüme dikti:

“Ne münasebet?” dedi. “Çocuğunu istemeyene ne diye haber verecekmişim? Onu ben doğurdum, ben büyütecegim. Haberi bile olmayacak budalanin.”

Yorulmuş gibiydi. Ama gözlerinde çocuğundan bahseden her ananın gözündeki o biraz vahşi parıltı vardı.

“Yaparsın işimi değil mi, Hoca?” dedi. “Bilirim siz beni çok seversiniz. Rahatsız etmeyeyim!”

Kalktı, elleriyle masaya dayandı, yüzüme doğru eğilerek fısıldar gibi:

“Göreceksin Hoca” dedi, “yemeyeceğim, içmeyeceğim, oğlumu büyütüp adam edeceğim. Sonra günün birinde oğlumla yolda giderken babasına rast geleceğim. Oğluma, “Sen yürü” diyeceğim. Ondan sonra babasının yakasına yapışıp: “Bak pezevenk? diyeceğim, “doğmadı sandığın oğlun büyüdü, aslan gibi oldu. Ama seni bilmeyecek, sana baba demeyecek.’”

Arkasını döndü, biraz önceki sarhoşluğu tekrar geri gelmiş gibi sallana sallana, masalara ve direklere tutunarak masasına gitti, oturdu. 1947$kitap$, 1192) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 8, $kitap$Dekolman$kitap$, $kitap$Yine işsiz dolaştığım günlerdeydi. Ankara'da hususi bir hastane sahibi olan bir akrabamın yanında sığıntı gibi yaşıyordum. Hastanenin üst katını kaplayan eve çekine çekine girer, bir köşede kitap okumaya uğraşır, evin şımarık çocuklarının beni içerletmeyi hedef tutan hallerini, akrabamın “Siz dejenereler...” diye başlayan nasihatlerini bazen gülümseyerek, bazen dalgın görünerek karşılamaya çalışırdım.

Evinde yedikten, içtikten, yattıktan ve çamaşırım yıkandıktan sonra, üstelik bir de harçlık isteyemezdim. Ama hiç olmazsa tıraş bıçağı ve ara sıra bir mecmua alacak kadar paraya da ihtiyacım vardı. Bunun için hastaneye gelip giden doktorlara, lazım oldukça ufak tefek tercümeler yapıyordum. Bazen, o günlerde bir dış gebelik ameliyatı yapacak olan doktor, bana Kadının Fizyolojisi ve Patolojisi adlı yirmi ciltlik Almanca eserden beş on sahifelik bir makale verir, satırı bir kuruştan tercüme ettirirdi. Koskocaman bir lügat büyüklüğündeki kitabın sahifesini böylece kırk sekiz kuruşa Türkçeye çevirmiş olurdum. Bazen de herhangi bir tıp mecmuasındaki yedi sekiz sahifelik makaleyi götürü olarak iki buçuk liraya tercüme ederdim. Daha o zamanlar vizitelerine beş lira, on lira alan doktorlar, benim bilmediğim tıp terimlerini bulmak için beş altı lügat karıştırarak üç günde yaptığım bir tercümeye verdikleri bu iki buçuk lirayı bile çok görürler, eksiltmeye çalışırlardı. Ama bir gün onlardan bunun acısını çıkardım. Daha doğrusu kendime göre acısını çıkardım ve bir an olsun onların karşısında kendi zaferimi hissettim. Hayır, öyle de değil, ben bir köşeden onların nasıl küçüldüklerini seyrettim; halbuki onlar biraz şaşırmışlar, ama küçüldüklerini yine fark etmemişlerdi. Neyse, biz asıl hikâyeye geçelim.

Osıralarda büyük zatlardan birinin gözleri hastalanmıştı. Ankara'nın çeşitli göz mütehassısları baktılar, İstanbul'dan profesörler geldiler. Bu mühim zatın gözlerinde dekolman dedikleri mühim hastalığın bulunduğunu tespit ettiler. Göz yuvarlağının içinde, sarı noktanın yanlarında bir tabaka çatlamış, yerinden ayrılmış imiş. Pek tehlikeli olduğu söylenen bu hastalığın yakın zamanlara kadar tedavisi mümkün degilmis. Ancak beş altı sene evvel çok ince bir ameliyatla bu derde deva bulmaya uğraşmışlar, söylendiğine göre muvaffak da olmuşlar. Bizim memlekette şimdiye kadar hiç yapılmamış olan bu çok ince ve tehlikeli ameliyatı, hele böyle pek mühim bir zatın üzerinde tecrübe etmeyi bizim doktorlardan hiçbiri gözüne kestiremiyordu. Bunun için İstanbul'da bulunan Alman Yahudisi bir profesörün çağrılması münasip görüldü. Adam, Almanya'da bu ameliyatı birçok kereler yaptığını söyleyerek bu mühim zatı da derdinden kurtarmayı kabul etti. Bizim mütehassıslar ve profesörler bu yabancı hekimin işi tamamen üzerine aldığına ve bütün mesuliyeti yüklendiğine emin olduktan sonra pek ustalıklı bir şekilde onun aleyhinde bulunmayı da ihmal etmediler. Bizim hastanenin başhekim odasına toplandıkları zaman ara sıra ben de yanlarında bulunuyordum. Hiçbir kararın değişmeyeceğini iyice bildikleri için, çekinmeden söyleniyorlardı:

“Efendim, ne demek? Bu memlekette bu ameliyatı yapacak adam yok mu?”

“Olmaz olur mu efendim? Türkiye'de dekolman ameliyatı yapılmamış... Olabilir! Ama hepimiz Avrupa'da bulundugumuz sıralarda müteaddit defalar bu ameliyatı yaptık. Literatürü de günü gününe takip ediyoruz.”

“Bu memleket bu aşağılık duygusundan ne zaman kurtulacak bilmem? Gâvur olsun da kim olursa olsun. Hemen baş tacı ederiz.”

“Bu profesör iyi gözcüdür. Almanya'dan tanırım. Âlim adamdır. Ama nazariyatçıdır. Bilhassa göz teşrihi marazisi! mütehassısıdır. Operasyonları hakkında bir fikrim yok.”

“Efendim, ecnebilerin ilmi kıymetlerini inkâr etmek aklımızdan geçmez. Fakat, sahalarını hudutlandırmak ve onları her şeyin bilgini saymamak şartıyla. Mesela, falanca (burada başka bir Alman Yahudisi profesörün ismi söylendi) dünyaca tanınmış bir operatördür. Ama göğüs cerrahisinde, laparatomiye (yani karın açmaya) gelince herif herhangi bir asistanımız kadar muvaffak olamıyor.”

“Zannetmem! Bu zat hakikaten her sahada büyük operatördür. Fakat, başından geçen o felaket bu adamı mahvetti. Yoksa üstüne operatör gösterilemez. Sauerbruch'la aynı ayardadır. Üstelik de genç.”

“Hangi felaket yahu?”

“Bilmiyor musunuz? Zavallı, umumi harpte, siperde askeri doktormuş. Yanlarına bir mermi düşmüş ve bunlar beş altı arkadaş toprak altında kalmışlar. Ötekilerin hepsi ölmüş, yalnız bunu kurtarabilmişler. O zamandan beri kendisine sık sık krizler geliyor. Mesela, ameliyatın ortasında makasları, bıçakları, pensleri hastanın açık karnına fırlattığı gibi çıkıp gidiyor.”

Ben bu sözleri söyleyen iyi yürekli adamın yüzüne şaşkın şaşkın baktım ve bu çok hünerli profesör operatörün bu krizini öğrendikten sonra bıçağının altına yatacak kahraman hasta bulunabilir mi, diye düşündüm.

Gözleri hasta olan büyük adamın o çok mühim ameliyatından bir gün önce, İstanbul'daki Alman Yahudisi profesör

Ankara'ya gelmişti. Öğleden sonra Ankara'nın iki üç göz doktoru ile daha evvel İstanbul'dan gelmiş olan iki profesör, hastanenin başhekim odasında konuşuyorlardı:

“Gördün mü kendini beğenmiş herifi? Sabahleyin trenden çıktı, hâlâ gelip bizimle bir konuşmak, istişarelerde bulunmak lüzumunu duymuyor.”

“Onlar gâvur, iki gözüm. Trenden çıkınca otelde bir banyo almadan, nazik vücudunu dinlendirmeden gelir mi hiç?”

“Ondan değil azizim. Bizi adam yerine koymadığı için.”

Onlar böyle tatlı tatlı konuşurlarken ben bir köşede oturmuş, Almanca tıp mecmualarını rastgele karıştırıyordum. Haftalık Tıp Gazetesi adlı bir dergide dört buçuk sahife kadar tutan bir yazı dikkatimi çekti. Bu, “Dekolman Ameliyatında Bir İki Yenilik” adlı bir makaleydi. Şöyle bir dikkatlice okumaya başladım. Anlayabildiğime göre, birtakım teknik şeylerden, ameliyat şeklinde yapılması gereken bazı değişikliklerden bahsediyor, mesela, “Göze önce falan noktadan değil de filan noktadan girmeli. Falanca tabakayı kaldırmak için şu numaralı pensi değil de bu numaralı pensi kullanmalı” diyordu.

Dergiyi elime alıp gülümseyerek doktorlara yaklaştım:

“Bakın beyler” dedim. “Burda bir makale var, belki sizi alakadar eder.”

Hemen mecmuayı elimden aldılar, başlarını bir araya toplayıp yazıyı söktürmeye çalıştılar. Üçer beşer aylık seyahatleri sırasında öğrendikleri Almancayla bu yazıyı anlayamadılarsa da, mahiyeti hakkında bir fikir edinmiş ve ehemmiyetine hükmetmiş olacaklar ki, içlerinden biri bana dönüp:

“Haydi, bu akşama kadar şunu bize tercüme et!” dedi.

“Çalışırım, ama iki yüz liranızı alırım.”

Bu çeşit yazıların en kabadayısını bana haydi haydi beş liraya çevirtmeye alışmış olan bir doktor, şaka mı ediyorum diye yüzüme baktı. Ciddi olduğumu anlayınca:

“Budala mısın be!” dedi.

“Hakkın var, şimdiye kadar çok budalalık ettim. Müsaade buyurun da böyle sıkışık olduğunuz bir zamanda acısını çıkarayım.”

Sonra pazarlığı kızıştırmak ister gibi, mecmuayı elime alıp onlara makaleden bazı parçalar okudum. Üstünkörü manalarını söyledim, “Yarın ameliyata gireceksiniz, bunları bilmeniz herhalde faydalı olur!” dedim. Benimle bu mesele üzerinde daha fazla konuşmaya lüzum bile görmeden tekrar dördü beşi birden yazının üstüne eğildiler. Birbirlerine yardım ede ede okuyup bir şeyler anlamaya çalıştılar. Fakat ben o hain tebessümümle, her çıkardıkları mananın yanlış ve ters olduğunu kendilerine izah edince, tekrar pazarlığa giriştiler. Hastane sahibi olan akrabamın da doktorlardan yana müdahalesi sonunda, bu makaleyi yüz lira mukabilinde akşama kadar tercüme etmeye razı oldum. Elli lirasını peşin aldım, yukarı kattaki odama çıktığım gibi, işe koyuldum.

Her zaman olduğu gibi, bes altı lügat yardımıyla, çok kere tıp terimlerinin önce Fransızcasını, sonra Türkçesini araya araya, gece saat ona doğru tercümeyi bitirdim. Doktorlar salonda bezik oynuyorlardı. Yanlarına gidince merakla makalenin tercümesini dinlemeye başladılar. Bazı kelime ve tabirleri, doktorluk dili üzere tashih ettiler. Sonra hep bir araya toplanıp cümle cümle okumaya ve aralarında münakaşaya koyuldular.

Makalenin sahiden ehemmiyetli olduğu konuşmalarından anlaşılıyordu. Hatta birisi:

“Yahu bu yazıyı profesöre de verelim de, yarın bir halt karıştırmasın!” dedi.

Fakat iri burnu alt dudağına kadar uzayan karayağız bir profesör, boğuk sesiye:

“Ne münasebet yahu!” dedi. “Koskoca profesör bunları bilmez olur mu? Bilmesi lazım. Yarın hünerini göstersin de görelim bakalım.”

Ötekiler anlayışlı gözlerle birbirlerine baktılar. Biraz daha konuştuktan sonra dağıldılar.

Ertesi sabah yine başhekimin odasında toplanmışlardı. Bu sefer Yahudi profesör de aralarındaydı. Kısa boylu, zayıf, ürkek bakışlı bir adamdı. Her hareketinde, hatta ağzını her açışında, etrafını darıltmaktan korkan bir hali vardı. Herhangi bir asistan kendisine herhangi manasız bir şey soracak olsa bile, yüzüne tatlı bir ifade vermeye çalışarak ona dönüyor, adeta yalvarır hissini veren bir sesle ve ellerini mahcup mahcup ovuşturarak uzun uzun konuşuyordu.

Ameliyat öğleden sonra yapılacaktı. Bütün konuşmaların mevzuu dekolman hastalığının incelikleri ve ameliyatın güçlüğü üzerindeydi. Doktorun kıt Türkçesi ve bizim doktorların daha kıt Almanca ve Fransızcaları benim tercüman olarak sık sık söze karışmamı gerektiriyordu. Uzun burunlu, karayağız profesör, artık sırası geldiğine hükmetmiş olacak ki, o dik ve boğuk sesiyle:

“Eee, Herr Professor” dedi, “sol göze müdahale edeceğimize göre, hangi nahiyeden gireceksiniz?”

Ondan sonra bir garip münakaşadır başladı; bizim doktorlar dün akşam okuyup ezberledikleri makaleye dayanarak keskin sualler soruyorlardı. Yahudi profesör ise şimdiye kadar dekolman ameliyatında tutulmuş olan klasik yolu anlatıyor, fakat her defasında bizim doktorların yine o makaleden edinilmiş itirazları ile karşılaşıyordu.

Kim bilir ne yaman korkular atlattıktan sonra, evini barkını bırakıp buraya sığınmış ve hâlâ içinde o korkunun izlerini taşıdığı belli olan zavallı adam, o minimini, ihtiyar vücudundan umulmaz bir çeviklikle etrafındakilerin birinden öbürüne dönüyor, “Aman darılmayın, nasıl münasip görürseniz öyle cevap vereyim” demek isteyen, fakat bu kadar fazlası insanı yadırgatan bir nezaketle herkesi cevaplandırmaya çalışıyordu. Bizim doktorlardan biri, “Nasıl olur doktor? O tabakayı o pensle tutmanın şu mahzurları vardır, falan numara pens daha doğru olmaz mı?” dediği zaman, ihtiyar profesör hızlı hızlı başını sallayarak, “Evet, evet, çok doğru!” diye tasdik ediyordu.

Fakat bu şekildeki konuşma ilerledikçe adamın şaşkınlığı artıp canı sıkılacağına yüzüne memnun bir tebessümün yayılmakta olduğu gözümden kaçmadı; bizimkilerin on, on beş saat önce edindikleri ilme dayanarak adamı böyle sıkıştırmaya başlamaları canımı sıktığı için bir kenara çekilmiştim, merakla yine yanlarına sokuldum. Alman profesör şimdi etrafındakilerin itirazlarını apaçık bir memnunlukla tasdik ediyordu. Nihayet bir aralık elini, kendisini en insafsızca sigaya çeken şişman, mavi gözlü, genç yaşta saçları dökülmüş bir doktorun omzuna koyarak:

“Ah, dekolman ameliyatında bu neticelere varmış olmanızdan ne kadar sevinç duyduğumu tasavvur edemezsiniz. Çok zor olduğunu herkesin tasdik ettiği bu tehlikeli ameliyatta şimdiye kadar takip edilen usuller maalesef her zaman muvaffakiyete götürmüyordu. Yeni şekiller bulunması lazımdı. Çok doğru, çok doğru” dedi. Sonra sesini alçaltıp gözünü etrafındakilerin üzerinde teker teker gezdirerek:

“İşte görüyorsunuz ki, bir mesele üzerinde ciddi olarak çalışılınca aynı doğru neticelere varılıyor. Ben de uzun tecrübelerden sonra dekolman ameliyatında birtakım değişiklikler yapılması gerektiği neticesine vardım. Hatta bugünkü ameliyatta tamamen bu yoldan yürüyeceğim.”

Bizim doktorlar gözlerinde zafer pırıltıları ile dünya çapında şöhreti olan bu sözde bilginin prensipsizliğine şaşmış gibi, birbirlerinin yüzüne bakarken o, aynı ürkek, çekingen haliyle ve daha yavaş bir sesle ilave etti:

“Ben bütün bunları son çıkan Haftalık Tıp Gazetesi'nde yazdım. Fakat biliyorsunuz, Yahudi olduğumuz için imzamızı koyamıyoruz!” dedi.$kitap$, 1038) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 9, $kitap$Hakkımızı Yedirmeyiz$kitap$, $kitap$Namuslu adam kalmamış bu dünyada iki gözüm. Miisliimandır, namazında, orucundadır, hakkımızı yemez diyorduk, ama biz onun hatırını saydıkça o bizim tepemize bindi. Eh, artık çocuk değiliz, yemiyoruz bu numaraları, değil mi ya?..

Bak, anlatayım sana başından da, bana hak ver. Mektebi bitiremedik. Peder ne kadar gayret ettiyse olmadı işte. Binbaşıydı kendisi... Süvariydi ama avantanın yolunu bulurdu. Anadolu'yu gezdik, dolaştık, her yerde paşa çocuğu gibi yaşadık. Hangi okulda olsa, imtihana yakın peder, öğretmenlerle bir konuşur, meseleyi yoluna kordu. Askerlikle ilgili olmayan hoca var mı? Neyse efendim, İstanbul'a naklolduk. Güya pedere lütfetmişler... Arada bizim tahsil yandı. Pederin öğretmenlere sözü geçmez oldu. İstanbul'da binbaşıya kim bakar? Paşalar bile ürkütmeden sayılmıyor. Ne demiş hani: “Kim ipler Yalova kaymakamını!” Değil mi ya... İki sene üst üste çaktık. Belgeli olduk. Hususi liseye devam edecektim, peder emekliye ayrıldı. Ertesi sene de sizlere ömür. Bize de Üsküdar'da, Toptaşı'na yakın ahşap bir ev bıraktı. Arkasından hemşire bir bobstil koca buldu, aldı başını gitti. Biz kaldık mı valdeyle... Evin masrafı var, bizim giyimimiz var; kahveye çıkıyoruz, birkaç arkadaş saza, plaja gidecek oluyoruz. Babamın zamanındaki pokerlerden vazgeçtim. Hani kahvede birer çayına tavla bile oynayamaz olduk. Pederin Malatya Şube Reisliği zamanında valdeye aldığı bilezikler, Siirt kilimleri, Avanos halıları birer birer yürüdü. Kocakarı dır dır eder, “Oğlum, bir iş tutmayacak mısın, halimiz ne olacak?” diye. Pistonumuz yok ki iş tutalım. Hamallık, amelelik edecek değilim ya... Arkası olan arkadaşlar ofise, milli korunma kontrolörlüğüne yapışmışlar, gecede yüz elli papel eziyorlar. Bizim de haysiyetimiz var. Ailemizin şerefine uygun bir yer bulursam girmemezlik eder miyim? İnsan dünyada ne için yaşar? Şerefi için değil mi ya!.. Valdeye meram anlatamadık; baktı benden hayır yok, konuya komşuya asıldı, pederin eski ahbaplarına gitti, günün birinde akşamüzeri eve dönünce baktım, yüzü gülüyor:

“Haydi aslan yavrum benim, yüzümü kara çıkarma. Sarıkamış'tayken babanın taburunda ihtiyat bir doktor teğmeni vardı ya, bak, o tüysüz çocuk, şu bizim arkamızdaki hastaneye röntgen mütehassısı olmuş. Başhekimle de arası iyiymiş, sana hastanede iş verdirecek. Yarın git gör...” dedi.

Ben evvela boş verdim, herifi gidip görmedim. Fakat valde arkasını bırakmadı. Kahvede arkadaşlara açınca, onlar da:

“Ulan enayi misin? Hastane bu. Anaforu boldur. Kazan kaynayan yerden korkma, beş aile geçindirir. Eczanesi var, ilacı var... Tabii doktorlar gibi olmaz, ama gene de bey gibi yaşarsın!” dediler. Hülasa, uzatmayalım, bu hastaneye ambar kâtibi olarak girdik. Yetmiş lira aylık... Yaza da yeter kışa da... Durmaya hiç gönlüm yoktu. Hele bir idare müdürü vardı ki, barut mu barut... Hastanede başhekim de o, kıç hekim de o, muhasebeci de o, ambarcı da o... Bir elli boyunda, altmışlık, kırçılsakallı bir adam. Hacı Lütfü Bey diyorlar. Tam dört defa hacca gitmiş. Tanımadığı yok. Vekiller, mebuslar hep dostu. Aksaray'da oturur, bir tramvay, bir vapur, yirmi dakika da yayan yol, saat yedi buçukta hastanededir. Sabah namazına kalktıktan sonra bir daha yatmaz, yola düzülürmüş. Hele sen dokuzu beş dakika geçir de gör dünyanın kaç bucak oldugunu. Titiz mi titiz. Eline biraz pamuk alıp ispirtoya batırır, karyolaların köşesine bucağına sürer... Hele bir kir, bir pislik görsün, koridorda hemşirelere, hademelere bir ezan okur ki, ölümlük hastalar bile yataktan fırlar. Kendi kendime, “Ulan” dedim, “bu herif bize zor anafor yaptırır. Ayda yetmiş liraya sabahtan akşama kadar defter doldur... Bu benim işim degil...” Bir bahanesini bulup kirişi kırmak niyetindeydim, sade valdenin dırıltısından çekiniyordum. Ah birader, bir bilsen, okumaya başladı mı plak değiştirmeden altı saat söyler.. Yirmi gün filan çalıştım. Vaziyeti kritik ediyordum. Hacı Bey'in bir oğlu kolejde, bir oğlu tıbbiyedeymiş. Eh, onun maaşı da pek yüksek değil... Mal mülk sahibine de benzemez. Var bu işte bir dalga, ama nedir acaba, diye beni bir merak sardı. Herif vuruyor da, bize koklatmıyorsa kıyak doğrusu. Ambar benim üzerimde, defterler benim elimde... Herif erzak tartarken dirhem sektirmiyor. Bu dalganın sırrına eremedim gitti. Nihayet bir gün kendisi açıldı. Hiç unutmam, seccadesini sermiş, namaz kılıyordu. Ben de masamda irsaliye kesiyordum. O bir aralık, hem de namazın ortasında, iki dizi üstünde oturup başını sağına soluna çevirdikten sonra, bana baktı:

“Evladım, bizim ambar fazlası iki teneke peynirimiz var, değil mi?” diye sordu:

“Evet efendim, var.”

“Tam iki teneke mi?”

“Yakın efendim!”

“Ehemmiyeti yok... Ben şimdi yirmi teneke peynir için bir teslim makbuzu keserim, sen Karakaş'a benden selam söyler, on sekiz teneke yüklersin. Aradaki farkı ben yarın uğradığımda alırım. Tabii senin de payın ayrılır.”

Sonra yine dalgın dalgın tespih çekmesine devam etti. Ben kendi kendime:

“Vay namazına kurban olduğum Hacı Bey vayl” dedim. “Eyi yutturdun bana kendini... Ama bundan sonra hakkımı isterim...”

Hacı Bey bana bir kere açıldıktan sonra, ambar islerini ortaklaşa yapmaya başladık. Aman iki gözüm, tasavvur edemezsin herif ne kurt. Dünyanın müfettişleri gelse dalgasını çakamazlar. Defterler tamam, tartılar tamam, kayıtlar noksansız. Herif, müfettişler Hamburg usulü bilmezler diye defterleri Hamburg usulü tutuyor. Gel de içinden çık. Ayda birkaç yüz yalnız benim payıma düşmeye başladı. Onun vurduğu hesapsız... Belki bini de aşar. Çünkü yalnız ambardan değil, her işten para çıkarmasını biliyor. Hiç yoktan inşaat icat eder. Vekâletteki ahbaplarına yazar, çizer, muhakkak tahsisat koparır.

Doktora gider, “Aman beyefendi!” der, “sizin bu odaya muhakkak büyük bir dolap lazım... Şu köşe pek boş. Derhal yaptıralım... Ben tahsisatı getirtirim!” Hem de getirtir azizim, getirtir... Ondan sonra vurur avantayı... Düşün yahu, iki senede dört defa hastanenin otomobilini boyattı. Üç ayda bir badana... Karyola tamiri... Yatak pamuklarını attırmak... Bunların hepsi para, iki gözüm, paral.. Dalaveresine uyduramayacağı hiçbir iş yok vallahi. İki ölüyü bir kefenle gömdürür, öteki kefeni evine yollar. Mis gibi İtalyan patiskası. Harpten önce alınmış... Daha neler neler. Bir gün yeni yatak, yorgan yüzleri, hastalara pijama diktirmek için burnu kesik bir kadın getirdi, üstünkörü bir pazarlıktan sonra kendisine bir oda açtılar, önüne bir dikiş makinesi koydular. Dört ay çalıştı. Parça hesabıyla iki bin yedi yüz lira aldı. Bizim Hacı Bey de bu burnu kesik karının faturalarını bir gün sektirmez, senetleri kendisi tanzim eder, her kolaylığı gösterirdi. Neyse, iş bitti... Aradan aylar geçti. Bir gün bir iş için Hacı Bey'in evine uğramıştım, bana kapıyı o burnu kesik karı açmaz mı? Meğer karısıymış. Daha nişanlıyken incir ağacından düşmüş, burnunu çöp tenekesi kesmiş. Dogancilar’daki iki evin hatırı için Hacı Bey gene de almış.

Diyeceğim o değil... Herif eline fırsat geçirmiş, vuruyor. Vuracak tabii. Bu dünya menfaat dünyası. Menfaatini düşünmeyen insan olur mu? Eline fırsat geçirip de çalmayan bir kişi göstersene bana!.. Ha? Bir kişi!.. Kör olayım yoktur. Yalnız bizim Hacı Bey yoluyla yapıyor. Bu kadar ustası olduktan sonra hakkıdır alimallah... Ama bana kazık oynamamalı... Ambarın bütün mesuliyeti bende... Kendisi müteahhitlerle işi halleder, parayı alır... Bizim payımızı vermeye gelince anamdan emdiğim sütü burnumdan getirir. Kalabalıkta söyleyemezsin. Odada biri varken kulağına fısıldayıp beş lira istesen feryadı basar, it azarlar gibi adamı kovar... Ulan beraber çalışıyoruz işte... Bana dümen yapmaya nelüzum var, değil mi ya? Hayır kardeşim, adamı kepaze eder billahi. Ancak kenefe gittiği zamanlar peşinden fırlar, abdestane aralığında sıkıştırıp üç beş lira alırım. Müteahhit Karakaş'tan üç yüz mü gelecek? Yüz ellisi benim elbette... Ne zaman isteyecek olsam, “Daha almadım... Atlatıyor pe- zevenk!” der, elime beş on lira sıkıştırır... Ben ne alırsam defterime geçiriyorum tabii. Eninde sonunda hesaplaşıyoruz. Fakat o zaman da kazik atıyor. Katiyen dairede hesaplaşmaz. İki üç haftada bir, akşamüzeri çıkar, bu küçük meyhaneye geliriz. Bu akşam da öyle yaptik. O acti defterini, ben açtım defterimi... Karşılaştırdık.

“Kaç para istiyorsun evladım?” dedi. “İki yüz mü? Öyle, hakkın var. Herif dört yüz verecekti... Fakat vermedi hergele! Namussuz herifler bunlar! Vallahi vermedi. Bak, evlatlarımın hayrını görmeyeyim, şu ekmek beni çarpsın, üç yüz yirmi lirayı zor kurtardım. Ne yaparsın? Kavga edemem ki... Biz de onun karşısında gebeyiz. Üç yüz yirmi... Yarısı ne eder? Yüz altmış... Sen şimdiye kadar benden ne almıştın? Yüz on beş... Tamam... Şimdi ne istersin? Kırk beş mi? Bak evladım, sen bekâr adamsın... Bir anan var, kendi evinizde oturuyorsunuz... Ben halbuki kira evlerinde sürünüyor, üstelik iki çocuk da okutuyorum... Kolejin seneliği iki bine çıktı... Maksat sırf memlekete hayırlı bir evlat yetiştirmek... Haydi, al şu yirmi beşi de, bu hesabı kapayalım... Haydi, uzun etme... Sen mert, dürüst bir çocuksun... Al bakalım. Bana da müsaade. Bugün cumartesi, çocuklar evde beklerler... Ta Aksaray'a gideceğim...”

Yerinden fırladığı gibi gitti. Bizim yirmi papel de yandı tabii... Hadi, hepsi neyse, ama kapıdan çıkarken:

“Hesabı sen görüver, yanımda ufaklık yok!” diye seslenmesine ne dersin? Tepem attı vallahi. Utanmasam arkasından fırlayacaktım. Hacıdır, hocadır; hürmet, riayet borcumuzdur, ama böyle göz göre göre de hakkımızı yedirmeyiz, değil mi ya...$kitap$, 820) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 10, $kitap$Cankurtaran$kitap$, $kitap$Asiye'nin sancıları ikindi vakti başladı, düveni bırakıp hemen eve döndü. İbrahim akşam karanlığında harmandan gelip öküzleri dama koyarken, evin önünde bir sürü çocuğun toplandığını gördü. Damın kapısını örtmeden eve koştu, fakat kadınlar bırakmadılar. Alçak tavanlı oda, kapının önüne kadar, köyün bütün kadınlarıyla dolmuştu. Onu daha dışarda göğüsleyen Makbule yenge:

“Hadi, sen git... Bu erkek işi değil!..” dedi. İbrahim arkasını dönüp, kararsız bir halde duraklarken, kadın sözüne devam etti: “Kurtulması kolay olmayacak ellâlem!.. Köprüköy'ün ebesine de haber saldık...”

İbrahim yüzünü kadına çevirdi; ihtiyarın gözlerinin içine baktı; bir şey söylemeden bir şeyler sorar gibiydi.

Kadın onun ne demek istediğini düşünmeden, kendi kendine mırıldandı:

“On beş yaşında, parmak kadar kızı kaçırdın, aldın... Allahın emriymiş... Amma senesine varmadan gebe komanın sırası mıydı? Hadi sen de var Köprüköy'e de ebeyi al gel... Bizim oğlan gitti ama belki onun sözüyle gelmez.”

İbrahim, bu sıkışık dakikada Asiye için kendisine de yapacak bir iş düştüğüne memnun, koşar gibi köyden çıktı. Daha Köprüköy'ün harmanlarına varmadan, elindeki değneğini yere vurup tozuta tozuta gelen ihtiyar ebe ile yanında seğirten oğlanı gördü. Bir kabahat işlemiş gibi yüzü kıpkırmızı, gözleri yerde, onların yolunu bekledi. Ebe de onu görmüştü. Yirmi otuz adım uzaktan, dişsiz ağzını alabildiğine açarak, bir şeyler bağırıp duruyordu. Yaklaşınca sopasıyla İbrahim'in karnına dokundu:

“Allahın izniyle hemen alırım... Elimin hafif olduğunu cümle âlem bilir. Anan da seni zor doğurmuştu, ama bak büyüdün de tosunlar gibi oldun” dedi. Sonra küçük çocuğa döndü:

“Kos, tuzlu su hazırlasınlar!” dedi.

İbrahim hiç konuşmadan, kadının biraz ilerisinden yürüyordu. Yüzü hep kırmızıydı. Daha on dokuzunu bile tamamlamadığı için, askerliğini bitirip dönen ve köye ilk vardıkları akşam kafayı çekip kavga çıkaran öbür köylü delikanlılarının pişkinliği henüz onda yoktu. Geçen yıl Asiye'yi nasıl kaçırdığına bile şimdi düşündükçe şaşıyordu. Daha çok Asiye ona asılmıştı, ama “karı sözüne uyup bir halt işledim!” dememek için bunu aklına getirmek istemiyordu. Babası, İbrahim küçükken rahmetlik olmuş, anası da bir sene evvel ölünce, kendini pek yalnız hissetmişti. Üç beş dönüm tarlada birlikte çalışacak, bulgur aşını birlikte yiyecek, sabahları ineği sağıp yoğurt çalacak biri lazımdı. Tam bu sıralarda komşuları Kara Halillerin öksüzü Asiye de, gelip geçtiğinde ona güler olmuştu. İstemeye kalksa, dünyanın masrafı. “Kaçırıvereyim gitsin!” dedi; öyle de yaptı. Bir seneden beri halinden şikâyeti yoktu. Yalnız Asiye'nin böyle tam harman zamanında doğuracağı tutmamalıydı.

Köprüköy'ün ebesi odaya girdikten sonra Asiye'nin çığırmaları büsbütün arttı. Hani nerdeyse harman yerlerinden duyulacaktı. Kapının dibindeki bir taşa çöküp elinde ebenin kalın sopasıyla yerleri eşeleyen İbrahim, Asiye'nin her bağırışında bir kere sıçrıyor, fakat ne yapacağını bilmediği için tekrar oturuyordu. Hırsından yere eğilip bir taş aldı, etrafında kaynaşan çocuklara fırlattı:

“Dağılın şurdan, kahbe enikleri!” diye bağırdı.

Vakti iyi hesaplayamiyordu, ama yatsıyı filan çoktan geçmişti. Asiye'nin epeydir sesi duyulmuyordu. Bir aralık Köprüköy'ün ebesi, sopası olmadığı için, Makbule yengenin omzuna dayanarak çıktı. İbrahim yerinden fırlayıp onlara doğru bir adım attı. Ebe bu sefer elini onun omzuna dayayarak:

“Kurtulamıyor tosunum!” dedi. “Bir türlü kurtulamıyor. Çocuk büyük, kıç küçük. Arabaya koyalım da şehire götür. Başka yolu yok...” dedi.

İbrahim yine hiçbir şey düşünmeden, yine kendisine yapacak bir iş çıktığından adeta memnun, damdan öküzleri aldı, kağnıya koştu; kadınlar Asiye'yi yatağıyla birlikte getirdiler, yerleştirdiler.

İbrahim öküzlere dah demeden önce, her zamanki gibi yüzü kızarıp önüne bakarak ebeye sordu:

“Çocuk öldü mü ki?”

“Yok, Allah esirgesin. Ama ne bileyim, bir Cenabı Hakka malum. Sancılar kesildi, gayrı hakkından doktor gelecek.”

Yola düzüldüler. Üç saat kadar gittiler. Şehir göründüğü zaman şafak da sökmeye başlamıştı. Asiye'nin hiç sesi çıkmıyor, yalnız, biraz çukura kaçan kapkara gözleri, gökyüzünde bir şey arıyormuş gibi fıldır fıldır dönüyordu.

Şehrin göbeğinden geçen büyük çayın üzerindeki köprüyü aşıp hastanenin kapısına vardıkları zaman ortalık epeyce ağarmıştı, fakat sokaklarda kimsecikler yoktu. İbrahim arabayı bir kenara çekti, kapıyı çalmaya cesaret edemediği için, kendiliğinden açılacağı zamanı bekledi. Yavaş yavaş başka köylü hastalar da sökün etti. Kimi at, kimi eşek üstünde, kimi bir arabaya uzanmış, yanlarında karıları, kocaları, anaları, oğulları, kimi baygın, kimi inlemekte, sokağı doldurdular. Hiç ses çıkarmadan, hatta kendi aralarında bile konuşmadan beklediler.

Kapı açıldığı zaman hep birden içeri sokulmak istediler. İbrahim de aralarına karıştı, bir saat kadar da doktorun kapisinda bekledi. Kimsenin sira mira dinledigi yoktu. On beg seneden beri bu hastanenin bashekimi olan kirk beslik, Tatar yüzlü operatör, muayene odasının kapısını kendisi aralıyor, dışardakileri gözden geçiriyor, sanki yardımına o anda en çok muhtaç olanı arıyor, sonra eliyle bir işaret edip onu içeri alıyordu. İbrahim'e sıra geldiği zaman dışarda kimse kalmamıştı. Tatar yüzlü operatör yorgun bir halde iskemlesine çökerken:

“Senin neyin var oğlum!” diye sordu. Bu hastanenin her türlü hastalığının mütehassısı oydu. Çünkü kadroda başka müstakil hekim yoktu. Ufak ücretler mukabilinde hükümet doktoru dahiliyeye, asker hastanesinden iki mütehassıs kulak ve göz hastalıklarına bakıyorlardı, ama ay başından başka günlerde keyifleri istediği zaman gelirler, başhekimle merhabalaşıp giderlerdi. Ehemmiyetli bir hasta çıkar da yatırmaya, sonra da her gün viziteye gelmeye mecbur oluruz korkusuyla poliklinik filan yaptıkları yoktu.

Her sabah kapının önüne biriken ve bazen sayısı yüze varan dertlileri hep başhekim muayene eder, uzun senelerin ve çaresizliklerin verdiği tecrübelere dayanarak her hastalıga deva bulmaya uğraşır, sırasına göre, trahom tedavisinden ebeliğe kadar her işi üstüne alırdı. Bekâr olduğu için hastanede yatıyor, bütün gecelerini koğuşları dolaşmak, tıp dergileri okumak ve Almancaya çalışmakla geçiriyordu. Başka doktorlara benzememek, kitaplarda okuduğu, “insanlara hizmet eden” soydan bir hekim olmak, onda bir inat haline gelmişti. Fakat bütün diğer meslektaşlarından bu şekilde ayrılması, kendi hakkında birçok tezvirler yapılmasına sebep olurdu. Bekâr yaşadığı için, dedikodu olmasın diye, hastaneye elli yaşından küçük hademe ve hemşire almazdı, fakat bu yüzden şehirde adı oğlancıya çıkarılmıştı. Hiçbir hastayı kapıdan çevirmek istemediği için, doktorlar arasında, bilmediği işlere burnunu sokan gösteriş meraklısı bir ı Dedikodu, yalan. 96 ukala diye şöhret almıştı. Hastanenin küçük bir odasında, içkisiz, cıgarasız, pek az bir masrafla yaşar, maaşının bir kısmını yabancı dillerdeki kitap ve dergilere, bir kısmını da hastane tahsisatıyla alınmasına imkân olmayan bazı ilaçlara sarf ederdi. Bu yüzden pintiliği dillere destan edilmiş, hırsızlığı bile söylenmişti. Bankada seksen, yüz bin lirası olduğu herkesçe muhakkak sayılırdı.

Doktor bütün bunları duyar, en iyi konuştuğu ve işin içyüzünü bilen kimseler tarafından bile budala yerine kondugunu bilir, fakat, dediğimiz gibi, garip bir inatla eskisi gibi işine devam ederdi. Bütün bunları, büyük bir ideal sahibi olduğundan, yahut insanlar için derin bir sevgi beslediğinden değil, başka türlü olanlara karşı, adeta hastalık halinde, bir tiksinti duyduğundan yapıyordu. En çok şefkat gösterdigi hastalarına muamele edişinde bile, “Sizin de elinize fırsat geçse ötekiler gibi namussuz olursunuz... Ben bunu pekâlâ biliyorum, fakat ben sizin gibi olmadığım için işte sana karşı da bütün vazifelerimi fazlasıyla yapıyorum!” demek isteyen, insanlara inancını kaybetmiş, acı bir hal vardı.

“Senin neyin var, oğlum?” dedikten sonra, çekik gözlerini İbrahim'e dikerek bekledi. Delikanlı:

“Bir şeyciğim yok doktor bey... Yalnız bizim aile... doguramadi da... aşağıya getirdim. Kapıda, arabanın içinde... Ocağına düştük...” dedi.

Doktor, bacak kemiğinin keskin tarafına bir demirle vurulmuş gibi yerinden fırladı. Korku içinde ona bakan İbrahim, karşısındakinin köşemsi yüzünün donuk sarı bir renk aldığını gördü. Sesi titreyerek:

“Hani ya doktor bey... İki ebe uğraştı... Hem bizim köyün, hem Köprüköy'ün ebesi... Kurtaramadılar... Ondan sonra sana getirdim... Bizi kapından çevirme!” dedi.

Doktor kendini toparlamıştı, sarı yüzünde zehir gibi bir gülümsemeyle:

“Yazık ki sizi kapımdan çevireceğim, oğlum!” dedi.

“Amanın doktor, Asiye aşağıda. Köye varmadan arabada ölür.”

“Belki öyle olur. Ama sizi kapımdan çevireceğim.”

“Dabanının altını öpeyim doktor...”

“Taban öpe öpe bu hale geldiniz ya!”

Doktorun yüzünden çekilmeyen o zehir gibi gülümseme İbrahim'i büsbütün şaşırtıyordu.

“Ne ideyim ben şincik, doktor bey?”

“Karını alır, İstasyon Caddesi'ndeki hususi doğumevine götürürsün! Paran varsa çocuğun doğar, yoksa doğumevinin yanındaki arsaya arabanı çekersin. Karın ya bağıra bağıra orda kendiliğinden doğurur, yahut da köye dönerken arabada doğurur. Doğuramazsa ölür. Anladın mı?”

İbrahim, köylüler arasında adı “Baba” diye anılan hekim sahiden bu mu acaba, diye hayretle karşısındakine baktı. Bunu fark eden doktor:

“Ne şaştın?” dedi. “Sana her şeyi dosdoğru söylüyorum. Benim bu hastaneye kadın hastalığı olanları almam yasak edildi. İyi anladın mı? Ben yalnız operatörüm, kol, bacak keserim. Başka şeyden anlamam!”

Bunları söylerken, gergin derili sarı yüzüne hiç yakışmayan o tebessüm, daha doğrusu o gerilme, dudaklarının kenarını aşağıya doğru çekiyordu. Senelerden beri yüzlerce kadının karnını kesip çocuğunu almıştı. Fakat şimdi, üstüne vazife olmayan işlere karıştığı ileri sürülüyor, hastanede kadın hastalıkları doktoru bulunmadığı halde, ihtisası dışındaki vakalara müdahale ederek halkın canını tehlikeye düşürdüğü iddia ediliyordu. Şehirde yeni açılan doğumevinin sahibi Doktor Mutena Cankurtaran, vatandaşların sağlığını korumak için bütün bunları valiye söylemiş, dinletemeyince Sağlık Bakanlığı'na bildirmiş, ayrıca da Ankara'da “tay'lı bir yerde başkan olan kaynatasına yazmıştı. Bu kaynata ise eskiden bilmem nere valisiyken yanında sıhhat müdürlüğü etmiş olan sağlık bakanıyla görüşmüş, bakan da halkı bu gibi tehlikelerden esirgemek maksadıyla, başhekime bir ihtarda bulunmayı münasip görmüştü.

Bunları zihninden geçirirken itidalini bir an kaybetmek üzere olduğuna canı sıkılan doktor:

“Yani evladım” dedi, “senin karının derdine derman olacak doktorumuz yok. Onun için hastanı al, doğumevine götür. Doktor Mutena Cankurtaran'a rica et, belki az bir para ile işini görür.”

Sonra arkasını döndü, pencereden gökyüzüne bakmaya başladı. Fakat İbrahim yakasını bırakmadı:

“Sen varsın ya, doktor bey... Bana başkası lazım değil... Kurbanın olayım!”

Kendini zor tutan doktor döndü:

“İmkânı yok dedim ya, çocuğum!” diye sertçe söylendi, kapıyı hızla vurarak dışarı çıktı, kendi odasına kapandı.

İbrahim aralık kapıdan ağır ağır koridora süzüldü. Kendisine akıl öğretecek bir insan arar gibi sağa sola bakındı. Bahçe tarafındaki pencerelerin camlarına vınlaya vınlaya kafalarını çarpan sineklerden başka canlı bir şey göremedi.

Doktor Mutena Cankurtaran otuz beşlik, sarı kıvırcık saçlı, altın gözlüklü, kibar halli biriydi. Tok ve tatlı bir sesi vardı. Asiye'yi sokakta, arabanın üstünde muayene etti, sonra İbrahim'e:

“Hasta burada kalsın, sen benimle gel!” diyerek içeri girdi. Masanın arkasında, koltuğuna iyice yaslanıp gök gözlerini pencereye dikerek hesaplara daldı, sonra:

“Dört yüz liraya çocuğunu alırım kardeşim” dedi. “Güç ve mesuliyetli bir ameliyat yapacağım. Bunu her doktor kıvıramaz. Bak, düşün taşın, bana cevap getir.”

İbrahim şaşırdı. Odadan çıktığı gibi Asiye'nin yanına koştu. Öküzlere “dah!” dedi. Tam bu sırada, belki sancılar yeniden başladığından, belki de geriye dönmenin kendisi için ölüm olduğunu anlayarak büyük bir korkuya kapıldıgindan, Asiye avaz avaz bağırmaya başladı. Yoldan geçenler etraflarına toplanıyorlardı. İbrahim arabayı çevirip doğumevinin yanındaki arsaya sürdü, hiçbir şey söylemeden sol öküzü boyunduruktan çıkardı, yularından asıla asıla çarşıya götürdü, yeni handa yüz otuz liraya sattı; nefes nefese doğumevine döndü, Asiye'nin yanına bile uğramadan doktorun odasına çıktı, parayı olduğu gibi masanın üstüne bırakarak:

“Hadi, dabanının altını öpeyim... Asiye'de bekleyecek hal kalmadı. Çocuğu da bir şey olmadan ne ideceksen et!” dedi.

Cankurtaran, parayı teker teker saydıktan sonra eliyle itti.

“Çocuk musun yahu?.. Yüz otuz liraya sezaryen yapılır mı? Al paranı da bir ebeye git!”

“Ebelerden hayır yok, doktor bey... Bir öküz sattım, bu kadar verdiler.”

Bu aralık arsadaki Asiye'nin bağırışları, doktorun açık penceresinden içeri girdi. İbrahim'in yüzünde bir korku, Cankurtaran’ın dudaklarında tuhaf bir kıvrıntı belirdi:

“Öteki öküzle arabayı da sat, belki dört yüzü tamamlarsin.”

“Ne istersen vireyim doktor. Hepsi senin olsun... Hadi sen Asiye’yi daha cok bagirtma...”

“Dur canım... Ya öküzlerle araba dört yüz etmezse?.. Sen bana daha iki yüz yetmiş liralık bir senet imzala bakayım... Ben karını ameliyat ederken sen de gider parayı tedarik edersin. Haydi, durma!”

Acele bir senet yazdı, İbrahim'e parmak bastırdı.

Asiye'yi baygın bir halde ameliyat odasına taşırlarken, İbrahim, tek öküzün sürüdüğü arabayı, üzerindeki yatak, yorganla birlikte tekrar yeni hana götürdü. Fakat bu sefer hepsine birden yüz elli liradan fazla veren çıkmadı. Sağ öküz zaten ihtiyar ve zayıftı. Alıcılar şöyle bir sağrısını yoklamaya bile lüzum görmeden, “Kocamış gayrı, yüz kayme bile etmez!” diyorlardı. İbrahim buna da razı oldu. Yüz elli lirayı avucunda sımsıkı tutarak dogumevine döndü. Bir hastabakıcı kendisine karısının kurtulduğunu müjdeledi. Doktor onunla koridorda karşılaştı. İbrahim hemen elindeki paraları uzattı:

“Fazla etmedi doktor. Hakkını helal et!”

“Ne demek o? Burası imaret değill .. Bak, alın teri döktük.

Ameliyat bir saate yakın sürdü, karının da canı kurtuldu.”

“Ya çocuk?”

“Çocuk ölmüş. Zaten birkaç saat daha müdahale edilmeseydi, annesi de yolcuydu.”

“Çocuk ölmüş ha! Erkek miymiş?”

“Erkekmiş... Ne olacak?.. Yenisine sağlık. İkiniz de gençsiniz. Hadi, sen durma, köyüne git, dört yüzü tamamla... Daha yüz yirmi getireceksin

“Nereden bulayım doktor bey!.. Mümkünü yok.”

Mutena Cankurtaran'ın tok ve tatlı sesi birden sertleşti:

“Ne demek o? Adam dolandırmaya mı çıktınız? Çok laf istemem. Beş gün sonra karın taburcudur. Yüz yirmiyi geti- rir, karını alırsın. Para gelmezse çıkarmam, her fazla kaldığı gün için da ayrıca on beş lira alirim!”

İbrahim yüz yirmi lirayı denkleştiremedi. Cankurtaran da kadını sahiden vermedi. Bir hafta sonra tekrar doğumevine gelen delikanlıya:

“Şimdi borcun yüz altmış beş liradır. Yarın yüz seksen, öbür gün yüz doksan beş lira. Parayı getirmedikçe karını alamazsın. Haydi, çek arabanıl” diye bağırdı, bir kerecik olsun Asiye’yi görmesine de müsaade etmedi.

Asiye'nin analığı, Makbule yenge ile danıştı, gidip kızı zorla almaya kalktılar, fakat hastabakıcılarla başhemşire bunları kapı dışarı etti, merdivene kadar inen Asiye'yi de, iki tokat vurup yatağa yatırdılar, bir daha böyle şeyler olmaması için elbiselerini alıp kilitlediler.

İbrahim, kaldırılması geç kalan harmanı bir gün daha boşlayarak tekrar Cankurtaran'a başvurdu:

“Doktor Bey!” dedi. “Bütün ekinimi satsam da kışın aç otursak, gene elli lira bile denkleştiremem... Kurbanın olayım, ver Asiye'yi de gidelim.”

“Çok konuşuyorsun. Siz köylüler zaten hepiniz dolandırıcısınız... Sizin Allah bir dediğinize inanmamalı. İki yüz yirmi beş lira getirmeden karını alamazsın!”

“Doktor Bey, çocuk da ölü çıktı zaten... Dört yüz lira nesine bunun?”

“Elimde senedin var. Fazla yattığı günler için de on beş lira... Bu işin yalanı, dolanı yok... Haydi, çek arabanı!”

İbrahim yine Asiye'yi göremeden köye döndü.

Ameliyattan beri on beş gün kadar geçmişti. Cankurtaran'ın hiç kimseyi bedavadan beslemeye niyeti yoktu. İbrahim'in para bulup getirebileceğinden de ümidini kesmeye başlamıştı. Doğumevinin kadın hademelerinden birine yol verdi, onun yerine Asiye'yi çalıştırmaya başladı. Hâlâ kendini toparlayamamış olan kızcağız, Amerikan bezinden, paçaları bağlı bir donla kısa kollu bir gömlekten başka sırtında hiçbir şey olmadan, sabahtan akşama kadar yerleri siliyor, çöpleri taşıyor, tükürük hokkalarını temizliyordu.

Birkaç gün sonra analığıyla Makbule yenge Asiye'yi kaçırmak için yeni bir teşebbüste bulundular. Doğumevine gidip güya konuşuyormuş gibi yaparak, peştemallarının altına sakladıkları şalvarları Asiye’ye verdiler. Genç kadın abdestane aralığında giyindi, başını örttü, hep beraber çıkarlarken hademelerden biri işi çaktı, tam sokak kapısında Asiye'nin koluna yapıştı. Bunun üzerine hayli zorlu bir çekişme başladı. İki tarafın arasında kalan ve kolları kopasıya zorlanan genç kadın avaz avaz bağırıyordu. Bu sırada yetişen bir hemşire, hemen Asiye'nin başından peştemalını çekti, bunun üzerine ihtiyar kadınlar daha fazla zorlamaktan vazgeçip, yüksek sesle ilenerek uzaklaştılar.

Ertesi gün İbrahim erken erken doğumevine geldi. Doktorun karşısına dikildi. O zamana kadar kendisinde hiç görülmeyen bir tavırla:

“Doktor Bey” dedi, “harmanım yüzüstü kaldı, evim perişan oldu. Sen bizim karıyı veriyon mu, vermiyon mu?”

Onun bu halinden kuşkulanan, fakat renk vermek istemeyen Cankurtaran, önündeki bazı kağıtları karıştırarak, başını kaldırmadan:

“İki yüz elli lira getirir, karını alırsınl Fazla istemeyeceğim” dedi.

“Yani sen şimdi Asiye'yi vermiyon mu?”

Cankurtaran daha yumuşak bir sesle:

“Söyledim ya kardeşim, parayı getirmeden verememl”

“Al öyleyse senin olsun. Köyde karı yok değil al Hayrını gor!”

Kapıyı vurduğu gibi çıktı. İki adım ötede, duvarın dibine sinmiş bekleyen Asiye'yi görmeden merdivenlerden indi gitti.

* * *

Asiye'nin işleri gece yarısına doğru bitti. Abdestaneleri, mutfağı silip temizledikten sonra, koridorun bir köşesinde bir perdeyle ayrılmış küçük aralığa girdi. Yere serili duran yatağına uzanarak, kirli, çarşafsız yorganı üstüne çekti. Koridorun sönük gece ampulü perdenin içine de loş bir ışık veriyordu... Kapkara gözleri, tıpkı karnında ölü çocuğuyla gelirken arabada olduğu gibi fıldır fıldır dönüyor, sanki beyaz tavanda bir şeyler arıyordu...

Birdenbire fırladı. Başucundaki küçük pencereyi açarak aşağıya baktı. Bir buçuk adam boyu vardı. Amerikan bezinden donuyla gömleğinin üstüne bir şey almayı bile düşünmeden, yalınayak, aşağıya, bahçeye atladı... ve o anda dudaklarından fırlamak isteyen feryadı yumruğuyla zor zapt etti. Müthiş bir ağrı, bıçak sokulmuş gibi karnından baldırlarına ve omuzlarına yayılan bir sancı, gözlerini kararttı. Eliyle kasıklarını tutarak yürüdü, sokağa çıktı, ağır ağır köyün yolunu tuttu. Şehrin dışında yol büyük çayın kenarindan gidiyordu. Karanlık söğütlerin arasından, kıyıdaki otlara sürtüne sürtüne, yılan gibi sesler çıkararak akan suların uğultusu, şehirden uzaklaştıkça kuvvetleniyordu. Hele çayın dönemeç yerlerinde bu uğultular, bir insan kalabalığının karmakarışık sesleri gibi yükseliyor, alçalıyordu. Asiye yürüdükçe karnında artan sancıyı elleriyle bastırıp boğmaya muvaffak olamayınca iki kat kıvrılıyor, öyle yürüyor ve çaydan gelen seslere uyarak, “Ya... Köyde karı yok değil a!..” diye mırıldanıyordu. Karnında tuttuğu parmaklarının arasından Amerikan bezi donunu ıslatarak sızan ılık, siyah bir yaşlık bacaklarına doğru süzülüyordu. Bunu fark edince daha hızlandı. Koşar gibi önüne eğilerek ilerliyor, gittikçe yükselen ve sağdaki çayın uğultusuna karışarak söğütlerin tepelerine, sol taraftaki bayırın kayalarına kadar yayılan bir sesle, “Köyde karı yok değil a!..” diye haykırıyordu. Patlayan yarasından sızan kanlar ayaklarını ıslattığı için tabanlarına kumlar yapışıyor ve yerde kara noktalar halinde izler kalıyordu.

Köyün kıyısına geldiği zaman, kıvrıla kıvrıla başı dizlerine yaklaşmıştı. Böyle olduğu halde, vahşi bir hayvan gibi, “Köyde karı yok değil a!..” diye bağırışı ortalığı çınlatıyordu. Bu sesi duyanlar evlerinden firladilar. Yanına vardıkları zaman Asiye yere yuvarlanmış, debeleniyordu. Hemen kucaklayıp götürdüler. Fakat sabaha çıkmadı.$kitap$, 1749) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sirca-kosk', 'tr', 11, $kitap$Çirkince$kitap$, $kitap$Gece yarısını bir saat geçe Alsancak’tan kalkıp Ankara'ya gidecek olan tren için birkaç gün önce bilet almıştım. Nedense aklıma esti, son günü İzmir'de kalıp dolaşmaktansa sabah treniyle Selçuk'a gider, Efesos harabelerini gezer, akşamı ederim; gece yarısı, nasıl olsa oradan geçecek olan Ankara trenine biner, yoluma koyulurum, dedim. Öyle de yaptım.

Selçuk'a gelince, çantamı, önünü kebapçılarla üzümcülerin doldurduğu istasyon kahvesine emanet ederek, hemen yola düzüldüm. Güneş iyice yakmaya başlamadan bu kırk beş dakikalık yolu almak, ölü şehrin harabelerinde akşama kadar dolaşmak istiyordum. Fakat daha Erkekler Gimnazyumu'nun kapısındayken içime bir gariplik çöktü. Her İzmir'e gelişimde muhakkak bir kere uğradığım bu harabeler, sanki seneden seneye daha harap oluyor, binlerce yıl önce aralarında bazı insanların insanlar gibi yaşadığı mermerler bile, kendilerini asırlarca örtüp koruyan anlayışlı toprağın altından çıkarıldıklarına küsmüşçesine, kararıp kirleniyordu. İçinde vücutları ve ruhları güzel insanların yetiştirildiği Gimnazyum’un mozaikleri, şimdi birbirini kovalayan keçilerin tırnakları altında dağılmaktaydı. Coşkun bayramların, spor oyunlarının kutlandığı Hipodrom'un göbeğine muhacirler tütün ekmişler, kenardaki kuru yapraklı bir çardağın altında sıtmadan titreşerek yatıyorlardı. Sayısı bir zamanlar bin üç yüzü geçen ve bugün elimize ancak elli kadarı gelebilen o harikulade tragedya ve komedyaların oynandığı tiyatronun geniş ve serin artist gardropları şimdi tek tük gelen seyyahlarla, buraya yerleşmiş olan birkaç aileye ve keçi çobanlarına kenef vazifesini görüyordu. Sokakların mermer kaldırımları arasından fırlayan böğürtlenlerin kalınlaşan kökleri, binlerce yılın boğamadığı bu beyaz taşları çatlatıp parçalıyor; yelkenleri pırıl pırıl gemilerle dolu limanı şehre bağlayan iki yanı heykelli, geniş Arkadya caddesi, şimdi bütün ovayı kaplayan bataklığın iki adam boyundaki sazları arasına dalıp kayboluyordu. Sokaklarının ortasındaki mermer satış tezgâhları hâlâ sapasağlam duran, bol çeşmeli Agora'nın dükkânları toprakla dolmuş, içlerinde yabani incir ağaçları, mersinler, zakkumlar, böğürtlenler türemişti. Raflarındaki on binlerce papirüsle kafalara aydınlık düşünceler dolduran kütüphanenin pek bozulmamış merdivenlerinden çıkıp, kurucusunun çıra isleriyle kararmış mezarına girmek isteyince, karanlık uykularından uyandırılan yarasalar hırsla insanın yüzüne çarpıyorlardı. Daha yapıldığı günlerde bir zelzele ile yıkılan mabedin kalın sütunları, insafsız bir tanrının hışmından korkup secdeye kapanmış gibi, hep aynı istikamete uzanmış ve parçalanmışlardı. Küçük ve zarif Odeon tiyatrosunu örten sararmış otların arasında kertenkeleler dolaşıyor, Kızlar Gimnazyumu'ndan tek ayakta kalan şey, yarı yıkılmış büyük bir kapı, “Girmeyin, aglarsiniz!” der gibi dudaklarını büküyordu.

Harabelerin bulunduğu tepeyi, gittikçe hızlanan adımlarla dolaştım, Eshâbıkehf mağaralarının önünde bir an durup düşündüm. Bembeyaz bir şehrin arka yamacındaki bu kapkara dag içi mezarlarında yüzlerce yıl uyudukları rivayet edilen yedi Hıristiyan'ın hikâyesi, bana bu anda, dünyanın bir daha eşini görmediği aydınlık eski Yunan medeniyeti üzerine çekilen karanlık örtünün bir timsali gibi geldi. Ogle sıcağı bastırmıştı. Çatlak ve ağdalı meyvelerini iri yapraklar arasında gizleyen incirlerin gölgesine girince karnımın iyice acıkmış olduğunu fark ettim. Birkaç yemiş koparıp ağzıma attım; içim daha çok bayıldı. Bir an önce karnımı doyurmak niyetiyle, sürülmüş incir bahçelerinin tezekleri arasında ikide bir tökezleyerek, kasabanın yolunu tuttum. Duvarları yıkılmaya başlamış parkımsı bir yerle ilkokulun arasından geçen ağaçlı caddenin sonunda çarşı başlıyordu. Dükkân kılıklı postanenin karşısında ve biraz ilerisinde, yeni yapıldığı zevksizliğinden belli beton bir binanın önünde, üzerlerine damalı örtüler serilmiş birkaç masa vardı. Oturup yemek istedim, kalmadı dediler; bira istedim, çorba gibi çıktı. Güç halle bir peynirli yumurta yaptırdım, rüzgârın süpürüp getirdiği gübreli tozlarla biberlenen bu yemekten birkaç lokma aldıktan sonra pis pis düşünmeye başladım: Daha saat iki bile değildi. Bineceğim trene demek ki daha on iki saatten fazla vardı. Akşama kadar ne yapacaktım? Haydi, kaleyi, İsa Bey Camii'ni filan gezdim, akşamı ettim diyelim. Ondan sonra ne halt edecek, nerede oturacaktım? Bir meyhane bulup kafayı çeksem, sonra bir kahveye girip pineklesem bile, bu küçük kasabada 22:45 ajansından sonra her yerin kapandığını tecrübelerimle biliyordum. Düşündükçe önümde duran bu on iki saat, bana sonu gelmez bir hapislik gibi korkunç görünmeye başladı. Hırsımdan yerimde duramadım, kalkıp istasyona doğru yürüdüm. Yüksek Roma kemerlerinin yanındaki külüstür kamyonları, şerbetçileri seyrederken gözüm karşı taraftaki sırtlara ilişti. Kendi kendime adeta haykırdım: “Çirkince'ye giderim yahu!”

Evet, en iyi çare buydu. Şimdi bir at tedarik edip Çirkince Köyü'ne gider, akşama kadar kalır, gece mehtapta ağır ağır dönerdim. Hatırladığıma göre yol bir buçuk iki saat çekiyordu. Gece onda yola düzülsem, on iki sıralarında gelirdim ki, geri kalan birkaç saat de nasıl olsa geçerdi.

Selçuk, eski adıyla Ayasulug kasabasının şimal tarafındaki sırtların arkasına düşen bu güzel köye, otuz sene önce, dokuz on yaşında bir çocukken gelip birkaç gün kalmıştım. Annem ve beş yaşındaki erkek kardeşimle beraber, Çanakkale'de asker olan babamın yanından, Civril’de asker olan dedemin yanına gidiyorduk. Babam bizi bir gambotla? Bandırma'ya kadar getirmiş, trene bindirmiş, İzmir'deki bir arkadaşına yazdığı mektubu annemin eline verip dönmüştü. Babamın bu arkadaşı bizi İzmir'de iki üç gün evinde misafir ettikten sonra, Punta'dan? Aydın trenine bindirmişti. Şimdi düşünüyorum da, o karmakarışık devirde, o berbat yolculuk şartları içinde annem gibi beceriksiz bir kadının iki küçük çocukla bu kadar uzun yolculuğa nasıl çıktığına hâlâ şaşıyorum. Neyse, bulursa kömürle, fakat daha çok odunla işleyen Aydın treni bizi yirmi dört saatte Selçuk İstasyonu'na getirdi. Fakat orada trenin artık gidemeyeceği, lokomotifin bozulduğu bildirildi. İstasyondaki bir yüzbaşı, yolumuza ancak dört beş gün sonra devam edebileceğimizi söyledi, vaziyetimizi öğrenince bize alaka gösterdi. Cephelerde her gün yüzlerce subayın öldüğü, yüzlerce subay ailesinin memleket içinde perişan kaldığı o günlerde, “silah arkadaşları” arasında, birbirlerinin ailelerini korumak hususunda, yazılmamış hatta konuşulmamış bir mukavele var gibiydi. İstasyondaki yüzbaşı da bir parça işinden baş alınca yanımıza sokuldu:

“Dinar ve Çivril cihetine tren kaldırıncaya kadar bekleyeceksiniz. Fakat burası sıtmalı, berbat bir yerdir. Çocuklar sıcaktan perişan olur. Otel filan bulmaya da imkân yok. Sizi Çirkince'ye götüreyim. Bizim çocuklar da orada. Ben de vakit buldukça ata atlayıp gidiyorum. Rahatsız olursanız da kusura bakmazsınız!”

Annem biraz mırın kırın ettikten sonra, açık bir asker arabasına yüklendik. Yanımıza iki sakat nefer takıldı, ağır ağır Çirkince'nin yolunu tuttuk.

Orada kaldığımız bir hafta, çocukluğumun en unutulmaz günleridir. Ovayı aşıp dağ yoluna tırmanmaya başlar başlamaz, incir ağaçlarının yerini zeytinler ve çamlar alıyordu. Yükseldikçe manzara güzelleşiyor, sıcaktan bunalan Selçuk Ovası, sıtma yuvası Cellat Bataklığı bile, taze boyalarla çizilmiş parlak bir tablo halinde iki yanımıza seriliyordu. Küçük Menderes, bir cıva şeridi gibi, kızgın güneşin altında buğulanarak, ta uzaklara, sislere gömülen denize uzanıyordu.

Hele Çirkince... Hele bu yedi, sekiz yüz hanelik dağ köyü... Daha uzaktan, çamların ve zeytinliklerin arkasından, hafif çivitli beyaz evlerinin camları parıldayan, meydanlarını iri çınarların gölgelediği küçük Rum kasabası... Bu kadar güzel bir yere nasıl olup da “Çirkince” adını verdiklerine çocukluğumdan beri şaşar dururdum. Muntazam kaldırımlı tertemiz sokaklarında, bizi misafir eden yüzbaşının kızları ve mahallenin Rum çocuklarıyla nasıl koşuşmuş, iğde ve ayva dallarından yaptığımız kağnıları katırtırnaklarıyla nasıl süslemiş, çam kabuğundan kayıkları her köşe başında şarıl şarıl akan çeşmelerin yalaklarında nasıl yüzdürmüş, karaağaçlara tırmanıp kopardığımız yaprakları kuzulara nasıl yedirmiş ve sık çalılar arasında topladığımız kuzukulaklarını dişlerimiz kamaşıncaya kadar nasıl yemiş ve doymamıştık. Selçuk'un sıcağından ve sıtmasından kaçmış birkaç subay ve memur ailesiyle senelerden beri buraya yerleşmiş Giritli bir kahveciden başka, köyün bütün halkı Rumdu. Hepsinin ovada incir bahçeleri, dağın sırtlarında zeytinlikleri vardı. Yazın sabahın erkeninde, kadınlı erkekli, bütün köy halkı atlara binip ovaya iniyor, incirlerini işliyor, akşam serinliğinde tekrar uzun bir süvari kolu halinde güle oynaşa köye dönüyorlardı. Kışa doğru zeytin mahsulünü de böyle kaldırırlarmış. Ova köylerindeki sarı benizli, şiş karınlı insanları burada görmek mümkün değildi. Gündüzleri köy boşalınca geride kalan iki büklüm ihtiyarların bile yanakları al aldı. Akşam yemeklerini yedikten sonra hep sokağa dökülürler, mandolin çalan delikanlılarla yumuşak sesli kızlar, şarkılar söyleyerek kalabalık gruplar halinde dolaşırlardı. Koskocaman bir kiliseleri, dört tane ilkokulları, bir tane de gimnazları vardı. Pazarları çınarlı meydandaki gazinoların bahçeleri tertemiz giyinmiş insanlarla dolar taşar, karı koca zarif bir karafadan rakılarını içerlerken etraflarında çocuklar oynaşır, ihtiyar kadınlar siyah yünden atkı örerlerdi. Çoğu Sakız biçimi tek katlı evlerin her zaman açık duran kapılarından içeri bakınca, güzel döşenmiş bir sofanın ortasında, üzeri dantel örtülü ceviz masalar, kenarında oyma çerçeveli konsol aynaları görünürdü. Civardaki Türk köyleriyle araları pek iyiydi. Etrafa kendilerini o kadar sevdirmişlerdi ki, seferberlikte diğer mıntıkaların Rumları gibi Anadolu'nun içlerine sürülmemişler, yerlerinde kalmışlardı.

Bütün bunlar şimdi gözlerimin önünde canlanıvermişti. Ufacık bir çocukken orada dinlediklerimi, ayrıldıktan sonra orası hakkında evde konuşulan ve anlatılanları hatırladıkça, tekrar oraya gitmek isteği içimde mukavemet edilmez bir hal aldı. Hatta geç kalıp treni kaçırmak pahasına da olsa, çocukluğumun bu sihirli köyüne muhakkak gidecektim.

Mesele at bulmaktaydı. İstasyon şefine sordum, sanki Türkçe anlamıyormuş gibi şaşkın şaşkın yüzüme baktı. Bavulları bıraktığım kahveciye başvurdum, beni öyle bir sorguya çekti ki, casus diye şüphelendiğini fark edip lafı kısa kestim. Tam bu sırada yanımda sakallı, kasketli, bir elinde eğri bir baston, öbüründe cam tespih ile ihtiyar bir adam belirdi. Yüzü yabancı değildi:

“Zatıâlinizle üç sene evvel Efes harabelerinde teşerrüf etmiştik!” diye kendini tanıttı. O zaman hatırladım. Emekli bir ilkokul öğretmeniydi. Senelerden beri buraya yerleşmiş, birkaç incir bahçesi edinmiş, kızlarını burada evlendirmisti. Lügatlı konuşmaya, sözleri arasına divan edebiyatından beyitler karıştırmaya ve eski Yunan tarihine meraklı bir zat olacaktı. Galiba beraber rakı da içmiştik. Ve o, bir sırasını getirip başvekilden kaza kaymakamına kadar, birçok makam sahipleri hakkında yazdığı, esprisi orta, fakat vezinleri düzgün hicviyelerini birer birer okumuştu.

“Safa geldiniz! Buyurunuz bir kahve içelim!” diyerek, yanıbaşındaki iskemleye çöktü. Ben, günümün geri kalan kısmını, onun hicviyelerini ikinci defa dinlemeye hasretmek korkusuyla bir türlü oturamayarak:

“Teşekkür ederim, fakat ben bir at bulup Çirkince'ye kadar gitmek istiyordum” diye mırıldandım.

“Çirkince'ye mi... Önce teşrif buyrulmuş muydu?”

“Çocukluğumda bir kere gitmiştim. Hafızamda çok güzel bir köy olarak yer etmiş; şimdi hatırlayınca muhakkak gitmek arzusu duydum. Fakat vasıta bulamıyorum!”

“Merak etmeyin, şimdi bizim damada haber yollarız, bir at hazırlar gönderir. Siz istirahat buyurun!”

Biraz durup, kendi kendine söylenirmiş gibi dudaklarını kıpırdatarak tespihini çektikten sonra yüzüme baktı:

“Mamafih Çirkince'ye gitmenizi tavsiye etmem. Şimdi orda birkaç muhacir ailesinden başka kimse yok. Sıcakta boşuna yorulacaksınız!”

“Ehemmiyeti yok!”

“Gene de siz bilirsiniz... Mademki bir kere azmettiniz... Kendiniz görüp hükmünüzü veriniz!”

Bu son sözleri söylerken, ak sakallarıyla cıgaradan sararmış bıyıklarının arasında tuhaf bir gülümseme geçer gibi oldu. Fakat ben bunun üzerinde durmaya vakit bulamadan, o,önümüzden geçen bir çocuğu çağırarak at getirtmek üzere damadına koşturdu. Sonra bana döndü:

“Harabeleri teşrif buyurdunuz herhalde. Ayağınızın tozundan belli... Nasıl buldunuz?”

“Evvelce de gezmistim.”

“Ben de evvelce gezdiginize nazaran nasil buldugunuzu sormak istedim!”

“Çok bakımsız... Her tarafı ot ve çalı bürümüş. Korkarım birkaç sene sonra şehir yeniden örtünüp kaybolacak. Ve gelecek nesiller yeniden araştırmaya ve kazı yapmaya mecbur kalacaklar!”

Hafifçe güldü, kaşlarını kaldırdı:

“Biz harabı tahripte bile üstadız, mamuru tahripte neyiz? Kıyas buyurun!”

Sol eliyle bıyıklarını yana, sakalını aşağıya doğru sıvazladı:

“Hele Çirkince'ye gidin gelin de görüşürüz. Ben ajans vaktine kadar bu kahvedeyim. Hatıralarınızın mezarını ziyaretiniz uzun sürmeyecektir, tebşir edebilirim.”

İsmini hatırlayamadığım ihtiyar öğretmenin lügatlı konuşmalarını daha fazla dinlemeye fırsat kalmadan eski bir Çerkez eyeri kapatılmış doru bir kısrak önümüze çekildi. Atladığım gibi Çirkince'nin yolunu tuttum.

Ovada atı süratliye kaldırdım. İki yanımda, incirlerin altında, hasırlar üzerine yemişler serilmişti. Yol kenarında, kirli beyaz gömlekli, donsuz çocuklar, ellerinde birer çomakla, hayvanın nallarından kalkan tozda kayboluverdiler. Bayıra tırmanmaya başlayınca otuz sene evvel geçtiğim yolu çok güzel hatırladım. Fakat o eski taş döşeli yol, şimdi bozulmuş, yer yer diz boyu çukurlarla dolmuştu. İki yanımızda uzanan zeytinlikler yıllardan beri sürülmediği için her tarafı ot sarmıştı. Dağa doğru yükseldikçe başlayan çamlıkların bir hayli seyrekleştiğini, taze kesilmiş, dört beş yaşında çam fidanlarının körpe yaralarında reçinelerin pıhtılaştığını fark ettim. Uzaktan ve yukarıdan bakınca Selçuk Ovası, Küçük Menderes yine eskisi gibi parlak renklerle uzanıyor, Cellat Gölü'nün yerinde şimdi tütün tarlaları ve kanallar görünüyordu. Fakat beş on sene önce açılan bu kanalların, sular bastıkça kenarlarındaki tarlaları kemirdikleri, köşelerinden bucaklarından birer parça alıp tekrar bataklığa çevirdikleri, şekillerinin bozulmaya başlamasından ve yer yer görünen sazlıklardan belliydi.

İçime, Efesos'un perişan hali karşısında duyduğum acıya benzer bir gariplik çöktü. Kim bilir Çirkince'yi de ne halde bulacaktım. Hatta bir aralık atı çevirip gerisingeriye dönmeyi bile düşündüm. Fakat tam bu sırada, bir dönemeci kıvrılır kıvrılmaz, çivitli beyaz evleri, iri çınarlarıyla köyü karşımda buldum.

Yıllarca görmediğim bir hasretime kavuşmuş gibi yüregim hopladı. Sabahtan beri gördüklerimin ve duyduklarımın tesiriyle, artık Çirkince'yi de yerinde bulamayacağımdan korkmaya başlamıştım. Halbuki işte Çirkince, tıpkı otuz sene önceki gibi, güler yüzüyle orada duruyordu.

Boynundan ve sağrısından sicim sicim terler süzülen atın karnına dokundum, öne doğru eğilip gözlerimi kapayarak, geçmiş zamanın ve pırıl pırıl hatıralarımın içine doğru dörtnala atıldım. Gözlerimin önünde annemin, kardeşimin, beraber oynadığımız arkadaşlarımın, sokakları dolduran insanların hep birden gülümseyen aydınlık yüzleri; kulaklarımda mermer çeşme yalaklarına akan berrak suların, şarkı söyleyen kızların, rüzgârda atlas gibi hışırdayan karaağaç yapraklarınin:ve sabahın ilk güneşiyle doğrulmaya çalışan çiy düşmüş tarlaların sesi; burnumda, fırından yeni çıkmış tepsi ekmeklerinin, taze kesilmiş çayırların ve tepedeki çamların arasından süzülüp akan rüzgârın kokusu vardı. Altımdaki attan daha hızlı soluyarak doğruldum ve gözlerimi açtım.

Dizginleri o kadar şiddetle çekmişim ki, hayvan başını hızla geriye attı ve göğsüme çarptı. Bunun acısıyla mı, yoksa gördüğüm manzaranın tesiriyle mi bilmiyorum, birdenbire başım döndü, sersemledim, aşağı yuvarlanmamak için hemen indim ve alnımı eyere dayayarak bir müddet bekledim.

Biraz kendime gelince, dizginleri dirseğime geçirerek yavaş yavaş köyün içine girdim.

Burası benim otuz sene önce gördüğüm, içinde en güzel günlerimi geçirdiğim yer değildi. Şu sağ tarafımda kapısız, penceresiz, çatısız yükselen dört duvar, bir zamanlar bahçesinde yüzlerce çocuğun oynadığı mektep olamazdı. Şu önümdeki ulu çınarın dibinde, böyle bataklık ortasında bir taş yığını değil, dört gözlü bir mermer çeşme olacaktı.

Köyü baştan başa dolaştım. Bu sekiz yüz evli küçük kasabada, şimdi belki elli aile bile oturmuyordu. Buraya miibadil olarak yerleştirilen muhacirler, tütüncü oldukları için incirlerini, zeytinliklerini yok pahasına satmışlar, hatta birçok ağaçları kışın kesip yakmışlar, sonra her biri bir tarafa dağılmışlardı. Ortalıkta insan görünmüyordu. Belki yirmi seneden beri el sürülmemiş gübre ve süprüntü ile kaldırımları görünmez hale gelen sokaklarda, bazen gözlerinin rengi bile anlaşılmayacak kadar kirli bir çocuk peyda oluyor, bir yabancının geçtiğini fark eder etmez, arkasından çekmeye çalıştıkları keçinin ipini bıraktığı gibi kayboluyordu. Yıllardır boş duran evlerin ne kapıları, ne pencereleri, hatta ne de döşemeleri kalmıştı. Sekiz on odalı koskoca evlerin sahipleri bile, pencerelerine tahta çiviledikleri bir yer odasına dolmuşlar, öteki odaların dolap kapılarına ve çerçevelerine kadar bütün tahta kısımları kışın söküp yakmışlardı. Onları, karlı havada birkaç yüz metre ötedeki çam ormanlarına gitmekten alıkoyan mukaddes tembellik karşısında garip bir ürperti duyarak dolaşmama devam ettim. İçinde insan bulunan bazı evlerin kapıları arkasından, yahut pencerelerdeki tahtaların arasından, ürkek gözlerin beni seyrettiğini fark ediyor ve her an biri yakama yapışıp:

“Ne işin var burada?” diye soracakmış gibi kuşkulu yürüyordum.

Bir zamanlar bizi misafir eden yüzbaşının evini buldum. Kapı merdiveninde ihtiyar bir adam çömelmişti. Sordum:

“Burada siz mi oturuyorsunuz?”

Uzun uzun yüzüme baktıktan sonra, “evet” makamında başını salladı ve:

“Ha!” dedi.

“Seferberlikte biz de burada oturmuştuk. İçeri girip gezebilir miyim?”

Tekrar yüzüme baktı, baştan aşağı bir süzdü:

“Gez, ne olacak!” dedi. Yerinden kalktı, birinci katta, sağdaki odanın kapısını örttükten sonra önüme düştü.

Evin eski eşyasından ortada bir tek şey, büyük bir konsol aynası kalmıştı. Onun da çerçevesi kırılıp dağılmış, yer yer sırları dökülmüştü. Yukarı kata çıkan merdivenin trabzanları sökülmüştü. İhtiyar:

“Yukarıda bir şey yok. Nesine bakacaksın?” diyerek birinci basamakta durdu.

“Olsun... Çocukluğum bu evde geçti attım.

* * *

diye bir yalan “Sen bilirsinl”

Yukarı kattaki odaların da bütün kapıları, pencereleri sökülmüştü. Henüz döşemelere dokunulmamıştı ama bütün duvarlar, hatta tavanlar bile, sanki kazma vurularak yikilmış, delinmişti. Yanımdaki ihtiyara şaşkın şaşkın bakarak:

“Ne olmuş buralara?” diye sordum.

“Bizden evvel gelenler para aramışlar... Namussuz gâvurların paralarını nereye sakladıkları bilinmez ki...”

Yerler keçi, koyun pislikleriyle doluydu. İhtiyar, bunu da izah etti:

“Kış günü yukarı katlar soğuk oluyor, biz aşağıda oturur, hayvanları buraya kaparız. Pencerelere de birer çuval asariz... Ne yapacaksın, fikaralik...”

“Sizin zeytininiz, inciriniz yok mu?”

“Ne gezer... Bu köyde değil, Selçuk'ta bile ağacı olan kaç kişi var ki... Fıkaralık... Biz sattık, üç dört beyin elinde toplandı... Biz onlara işçi gideriz...”

Pencereden bahçeye bakacak oldum, gözlerim kendiliğinden kapanıverdi. Eskiden kayısı, erik ağaçlarının sıra sıra dizildiği, ortasında bir duvar gibi dümdüz şimşir fidanlarının uzandığı, beyaz güllerin asma gibi evin duvarını sardığı, yolları çakıl döşeli bahçede şimdi bir köşeye yaslanmış ve eski kapılardan yapılmış bir tavuk kümesinden başka hiçbir şey yoktu.

İhtiyara üstünkörü bir “eyvallah” savurarak merdivenleri ikişer ikişer indim ve sokağa fırladım. Ben geçerken, kadınların kapandığı odanın kapısı azıcık aralandı, dört beş yaşlarında, beyaza yakın sarı saçlı, kırmızı yüzlü, kara dişli bir çocuk, üst dudağında tozlanmış ve kurumaya yüz tutmuş iki sümük çizgisiyle, sırıtır gibi beni süzdü, sonra içeri kaçtı.

Sanki bütün bugünün yorgunluğu şu anda üzerime çöküvermişti. Dizlerim titriyor, sırtıma varıncaya kadar her tarafım sızlıyor, kafamın içi uğulduyordu. Dizginleri koluma geçirerek yürüdüm. Yollarda, tavuklar da dahil olmak üzere, her türlü hayvan pisliğinden, karpuz kavun kabuğundan, çeşit çeşit süprüntüden adım atacak yer yoktu. Evlerin su yolları, çukurları dolmuş, tıkanmış olacak ki, çirkefler kapıların altında açılmış deliklerden sokağa akıyor, orada buldugu pisliklerin altında kaybolarak ortalığa keskin ve yapışkan bir koku yayıyordu.

Eskiden dört beş gazinonun süslediği geniş, çınarlı meydanın bir köşesinde küçük bir kahve ile önünde iki teneke masa gözüme ilişti. Yarım saat olsun dinlenmek üzere oraya gittim, hayvanı bir ağaca bağlayarak arkalıksız tahta iskemlelerden birine oturdum.

Uzun boylu, uzun kır bıyıklı, ihtiyarlıktan hafif kamburlaşmış bir adam, karanlık kahveden dışarı çıktı. Beni baştan aşağı süzdükten sonra, kocaman yumruklarını, “Burada ne işin var?” der gibi masaya dayayarak sordu:

“Kahve mi?”

“Evet, sade olsun!”

İri pabuçlarını sürüyerek gitti, biraz sonra iki fincan kahve ile birlikte geldi. Kendisi de bir iskemle çekip karşıma oturdu:

“Hayır ola? İş için mi geldiniz?”

O zaman bu adamı hatırlar gibi oldum, sorduğuna cevap vereceğim yerde, adeta yerimden fırlayarak:

“Siz ne zamandan beri bu köydesiniz?” dedim.

“Elli sene oluyor herhalde... Babam bu köye yerleştiğinde ben on beş yaşında vardım... Öyle ya... elli sene olacak.”

Şimdi onu iyice hatırlamıştım. Otuz sene önce bu köyde oturan tek Müslüman, bu Giritli kahveciydi. O da bizim misafir kaldığımız yüzbaşıyı, çocuklarını, hatta beni ve kardeşimi hatırladı. Buraya hangi hayalin peşine takılarak geldiğimi öğrenince gözlerini yüzüme dikti, hiçbir şey söylemeden, o da aynı hayalleri arayıp bulmak istiyormuş gibi daldı.

Sevgili bir ölünün başında bekleşen iki acılı insan gibi, konuşmaktan çekinerek, bir saat kadar karşı karşıya oturduk. Üç dört adım ötedeki hayvan kımıldadıkça nalların kaldırım taşlarından çıkardığı donuk, tok seslerden, bir de ulu çınarların yüksek dallarındaki hafif uğultudan başka ortalıkta çıt yoktu.

Gitmek için doğrulurken dayanamadım, daha çok kendi kendime söyler gibi mırıldandım:

“Bizim elimize geçen her yer böyle mi olacak!”

Karşımdaki, bir hakarete uğramış gibi yüzüme sert bir bakış fırlatarak adeta bağırdı:

“Bizim ne kabahatimiz var be?”

Eliyle kalktığım iskemleyi işaret etti, kabahatli bir çocuk gibi hemen oturdum. O, gözlerinin sert, fakat aynı zamanda dalgın bakışını hep üstümde tutarak, devam etti:

“Buraya getirip oturttukları mübadillerin de kabahati yoktu. İskeçe'nin, Kavala'nın tütüncüleri... zeytinden, incirden ne anlasınlar? Ağaç dediğin bakım ister, masraf ister... Kıymetini bilmeyene nimetini verir mi? Muhacirler iki sene üst üste mahsul alamayınca ya kestiler, ya sattılar... Cahillikle fakirlik bir olmuş, Sultan Süleyman'ın mülkü dağılmış... Zaten tefviz işleri de seneler sürdü. Dünyanın dalavereleri döndü. Gelenlerin çoğu meteliksizdi. Para yedirip işlerini gördüremeyince hepsi bir yana dağıldı... Ne olacak? Rumeli'nde koca çiftlik bırakan adama yüz ağaç zeytin düşmedi de, köyünde bir baskısı olan burda üç fabrikaya sahip çıktı. Senin anlayacağın, hakkı olan alamadı, hakkı olmayan binlerce aldı. Ama onlara yaradı mı? Ne gezer!.. Anafor malın kıymetini bilmediler, yok fiyatına elden çıkardılar. Buraların eskiden kalma bir iki derebeyi vardı. Kimi İzmir'de, kimi Ankara'da oturur... hepsini onlar kapattı... Emvali metrukeden,? ağacı on kuruşa, on beş kuruşa zeytin, incir bahçesi satın aldılar... “Malımı satmam!? diye inat edenler de en sonunda boyun eğdi. Ne yapsın?.. Para da, devlet de ağaların elinde. Bunlarla baş olur mu?.. Patronlar istemedikçe, kimse ağacının meyvesini toplatacak işçi bulamaz. Çoluk çocuk kendisi toplasa, yağını çıkartacak fabrika bulamaz. Evvela dört senelik mahsulünü, sonra kökünü satar, alır başını gider.”

Önündeki teneke masayı ezmek ister gibi yumruğunu bastı, gözlerini uzun müddet etrafta gezdirdi, sonra devam etti:

“Burası eskiden neydi, şimdi ne oldu!.. Ama sebebi var. Eskiden burada oturan herkesin kendine göre malı vardı. İncirden, zeytinden ne alırsa burda yer, burda bırakırdı. Bütün bu gördüğün dağların, ovaların nimeti hep burda kalırdı. Şimdi buraların sahibi olan beyler, ne alıyorlarsa başka yere götürüyorlar. Apartman dikiyor, köşk alıyorlar. Otomobillere, karılara yatırıyorlar. İşçilik diye burada bıraktıkları, aldıklarının binde birini tutmaz. Kalanlar da bununla işte bu kadar geçinebilir... O senin bildiğin Çirkince de işte bu hale gelir... Cennet gibi yerler virane oldu diye gâvurda keramet,

Müslüman’da kabahat arama!.. Eskiden buraların sahipleri burada yaşar, burada işlerdi. Sen sahipli memleketi sahipsiz eden beylerin yakasına yapış... Bir daha da öyle demin konuştuğun gibi konuşma... Bizim elimize geçen her yer neden böyle olsun? Burası bizim elimize geçti mi ki? Merak etme, milletin eline bir şey geçmedi; ovalar, dağlar üç beş fırsat düşkününün elinde toplandı... İşte o kadar...”

Yerinden kalktı, önüne bakarak biraz durdu, sonra:

“Haydi sana güle güle!” diyerek kahveye girdi:

Bağladığım yerde huysuzlanmaya başlayan atı çözdüm, eski Çerkez eyerine atlayarak geldiğim yoldan geri döndüm. Gözlerimi hayvanın iki kulağı arasından ayırmamaya gayret ediyordum. Ovaya ininceye kadar neler düşündüm, hatırlamıyorum. Hayatımda kafamın içini bu derece bomboş bulduğum bir an yoktur. Selçuk'a varmadan önce ovada, tozlu yollarda, sağa, sola saatlerce dolaştım. Atı bazen kendi haline bıraktım, bazen çılgın gibi sürdüm. Nihayet, bütün vücudum sızlar bir halde, istasyona döndüm... Vakit epeyce ilerlemiş olacaktı. İstasyon kahvesinde iki üç kişi oturmuş, domino oynuyorlardı. İhtiyar öğretmen bir köşede, çenesini bastonuna dayamış, uyukluyor gibiydi. Atın nal seslerini duyunca doğrulup bana doğru birkaç adım geldi. Ben yere atlayınca dizginleri elimden aldı, kahveci çırağına teslim etti:

“Biraz gezdir de, kaşansın...! Sonra eve götürürsün! Ocağa seslen de bize iki sade kahve yapsınlar...”

Masanın başında bir müddet hiç konuşmadan oturduk. Sükütu ilk bozan o oldu:

“Nasıl? Çirkince'yi gördünüz mü?”

“Evet, gördüm!”

Bu sözlerin ağzımdan bir küfür gibi çıktığını fark ettim, adamcağızı kırmış olmayayım diye yüzüne baktım. Bana, “Kendiniz görüp hükmünüzü veriniz” dediği zamanki gibi garip bir gülümseyisi vardı. Ağır ağır doğruldu:

“Bendenize müsaade... Yaş ilerledi, uyku bastırıveriyor. Kahveci de ışıkları söndürdü. Bundan istiskal" çıkar... Mamafih siz yolcusunuz, tren vaktine kadar beklersiniz, zaten bir şey kalmadı.”

Gitmek üzereyken durdu, tekrar bana döndü.

“Müsaade buyurursanız” dedi, “zatıâlinizi haddim olmayarak bir hususta tenvir edeyim. Teşrif buyurduğunuz köye hâlâ Çirkince diyorsunuz. Halbuki orası artık Çirkince tesmiye edilmiyor. Kaza kaymakamı ile parti erkânı, devri cumhuriyette böyle güzel bir vatan köşesinin adını Çirkince olarak bırakmayı muvafık bulmadılar, Dahiliye Vekâleti'ne müracaat ederek değiştirttiler. Şimdi oranın ismi Sirince’dir... Ya... Şirince...”

Tekrar arkasını döndü, beni, bütün lambaları sönmüş olan istasyonda tek başıma bırakarak, bastonunu sürüye sürüye uzaklaştı.$kitap$, 2370) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
